
riscv_workspace/experiments/programs/trackmaker_atax:     file format elf64-littleriscv


Disassembly of section .text:

0000000000010120 <exit>:
   10120:	1101                	addi	sp,sp,-32
   10122:	e42a                	sd	a0,8(sp)
   10124:	ec06                	sd	ra,24(sp)
   10126:	704000ef          	jal	ra,1082a <__funcs_on_exit>
   1012a:	702000ef          	jal	ra,1082c <__libc_exit_fini>
   1012e:	00009317          	auipc	t1,0x9
   10132:	10a33303          	ld	t1,266(t1) # 19238 <_GLOBAL_OFFSET_TABLE_+0x40>
   10136:	9302                	jalr	t1
   10138:	6522                	ld	a0,8(sp)
   1013a:	49d030ef          	jal	ra,13dd6 <_Exit>
	...

0000000000010140 <main>:

}


int main(int argc, char** argv)
{
   10140:	fa010113          	addi	sp,sp,-96
   10144:	05213023          	sd	s2,64(sp)
   10148:	00050913          	mv	s2,a0
  /* Retrieve problem size. */
  int nx = NX;
  int ny = NY;

  /* Variable declaration/allocation. */
  POLYBENCH_2D_ARRAY_DECL(A, DATA_TYPE, NX, NY, nx, ny);
   1014c:	00f42537          	lui	a0,0xf42
{
   10150:	03313c23          	sd	s3,56(sp)
  POLYBENCH_2D_ARRAY_DECL(A, DATA_TYPE, NX, NY, nx, ny);
   10154:	40050513          	addi	a0,a0,1024 # f42400 <__BSS_END__+0xf286f8>
{
   10158:	00058993          	mv	s3,a1
  POLYBENCH_2D_ARRAY_DECL(A, DATA_TYPE, NX, NY, nx, ny);
   1015c:	00800593          	li	a1,8
{
   10160:	04113c23          	sd	ra,88(sp)
   10164:	04813823          	sd	s0,80(sp)
   10168:	04913423          	sd	s1,72(sp)
   1016c:	03413823          	sd	s4,48(sp)
   10170:	03513423          	sd	s5,40(sp)
  POLYBENCH_1D_ARRAY_DECL(x, DATA_TYPE, NY, ny);
   10174:	00001a37          	lui	s4,0x1
{
   10178:	03613023          	sd	s6,32(sp)
   1017c:	01713c23          	sd	s7,24(sp)
   10180:	01813823          	sd	s8,16(sp)
   10184:	01913423          	sd	s9,8(sp)
  POLYBENCH_2D_ARRAY_DECL(A, DATA_TYPE, NX, NY, nx, ny);
   10188:	454000ef          	jal	ra,105dc <polybench_alloc_data>
  POLYBENCH_1D_ARRAY_DECL(x, DATA_TYPE, NY, ny);
   1018c:	00800593          	li	a1,8
  POLYBENCH_2D_ARRAY_DECL(A, DATA_TYPE, NX, NY, nx, ny);
   10190:	00050413          	mv	s0,a0
  POLYBENCH_1D_ARRAY_DECL(x, DATA_TYPE, NY, ny);
   10194:	fa0a0513          	addi	a0,s4,-96 # fa0 <exit-0xf180>
   10198:	444000ef          	jal	ra,105dc <polybench_alloc_data>
   1019c:	00050b13          	mv	s6,a0
  POLYBENCH_1D_ARRAY_DECL(y, DATA_TYPE, NY, ny);
   101a0:	00800593          	li	a1,8
   101a4:	fa0a0513          	addi	a0,s4,-96
   101a8:	434000ef          	jal	ra,105dc <polybench_alloc_data>
   101ac:	00050a93          	mv	s5,a0
  POLYBENCH_1D_ARRAY_DECL(tmp, DATA_TYPE, NX, nx);
   101b0:	00800593          	li	a1,8
   101b4:	fa0a0513          	addi	a0,s4,-96
   101b8:	424000ef          	jal	ra,105dc <polybench_alloc_data>
      x[i] = i * M_PI;
   101bc:	a701b707          	fld	fa4,-1424(gp) # 19270 <__SDATA_BEGIN__+0x8>
  POLYBENCH_1D_ARRAY_DECL(tmp, DATA_TYPE, NX, nx);
   101c0:	00050493          	mv	s1,a0
   101c4:	000b0713          	mv	a4,s6
  for (i = 0; i < ny; i++)
   101c8:	00000793          	li	a5,0
   101cc:	fa0a0693          	addi	a3,s4,-96
      x[i] = i * M_PI;
   101d0:	d20787d3          	fcvt.d.w	fa5,a5
  for (i = 0; i < ny; i++)
   101d4:	00870713          	addi	a4,a4,8
   101d8:	0017879b          	addiw	a5,a5,1
      x[i] = i * M_PI;
   101dc:	12e7f7d3          	fmul.d	fa5,fa5,fa4
   101e0:	fef73c27          	fsd	fa5,-8(a4)
  for (i = 0; i < ny; i++)
   101e4:	fed796e3          	bne	a5,a3,101d0 <main+0x90>
      A[i][j] = ((DATA_TYPE) i*(j+1)) / nx;
   101e8:	a781b687          	fld	fa3,-1416(gp) # 19278 <__SDATA_BEGIN__+0x10>
    for (j = 0; j < ny; j++)
   101ec:	000016b7          	lui	a3,0x1
  for (i = 0; i < nx; i++)
   101f0:	00008bb7          	lui	s7,0x8
   101f4:	00040a13          	mv	s4,s0
  for (i = 0; i < ny; i++)
   101f8:	00040593          	mv	a1,s0
  for (i = 0; i < nx; i++)
   101fc:	00000613          	li	a2,0
    for (j = 0; j < ny; j++)
   10200:	fa068693          	addi	a3,a3,-96 # fa0 <exit-0xf180>
  for (i = 0; i < nx; i++)
   10204:	d00b8b93          	addi	s7,s7,-768 # 7d00 <exit-0x8420>
      A[i][j] = ((DATA_TYPE) i*(j+1)) / nx;
   10208:	d2060753          	fcvt.d.w	fa4,a2
   1020c:	00058713          	mv	a4,a1
    for (j = 0; j < ny; j++)
   10210:	00000793          	li	a5,0
      A[i][j] = ((DATA_TYPE) i*(j+1)) / nx;
   10214:	0017879b          	addiw	a5,a5,1
   10218:	d20787d3          	fcvt.d.w	fa5,a5
    for (j = 0; j < ny; j++)
   1021c:	00870713          	addi	a4,a4,8
      A[i][j] = ((DATA_TYPE) i*(j+1)) / nx;
   10220:	12e7f7d3          	fmul.d	fa5,fa5,fa4
   10224:	1ad7f7d3          	fdiv.d	fa5,fa5,fa3
   10228:	fef73c27          	fsd	fa5,-8(a4)
    for (j = 0; j < ny; j++)
   1022c:	fed794e3          	bne	a5,a3,10214 <main+0xd4>
  for (i = 0; i < nx; i++)
   10230:	0016061b          	addiw	a2,a2,1
   10234:	017585b3          	add	a1,a1,s7
   10238:	fcf618e3          	bne	a2,a5,10208 <main+0xc8>
    y[i] = 0;
   1023c:	000b8613          	mv	a2,s7
   10240:	00000593          	li	a1,0
   10244:	000a8513          	mv	a0,s5
   10248:	72a030ef          	jal	ra,13972 <memset>
   1024c:	07a1a537          	lui	a0,0x7a1a
   10250:	d0050513          	addi	a0,a0,-768 # 7a19d00 <__BSS_END__+0x79ffff8>
   10254:	ffff8837          	lui	a6,0xffff8
   10258:	00048693          	mv	a3,s1
   1025c:	01740633          	add	a2,s0,s7
   10260:	00a40533          	add	a0,s0,a0
   10264:	008a8893          	addi	a7,s5,8
   10268:	30880813          	addi	a6,a6,776 # ffffffffffff8308 <__BSS_END__+0xfffffffffffde600>
   1026c:	017a85b3          	add	a1,s5,s7
      tmp[i] = 0;
   10270:	f20007d3          	fmv.d.x	fa5,zero
   10274:	000b0713          	mv	a4,s6
   10278:	000a0793          	mv	a5,s4
   1027c:	00f6b027          	fsd	fa5,0(a3)
	tmp[i] = tmp[i] + A[i][j] * x[j];
   10280:	0007b687          	fld	fa3,0(a5)
   10284:	00073707          	fld	fa4,0(a4)
      for (j = 0; j < _PB_NY; j++)
   10288:	00878793          	addi	a5,a5,8
   1028c:	00870713          	addi	a4,a4,8
	tmp[i] = tmp[i] + A[i][j] * x[j];
   10290:	7ae6f7c3          	fmadd.d	fa5,fa3,fa4,fa5
   10294:	00f6b027          	fsd	fa5,0(a3)
      for (j = 0; j < _PB_NY; j++)
   10298:	fef614e3          	bne	a2,a5,10280 <main+0x140>
	y[j] = y[j] + A[i][j] * tmp[i];
   1029c:	000a3687          	fld	fa3,0(s4)
   102a0:	000ab707          	fld	fa4,0(s5)
   102a4:	00088793          	mv	a5,a7
   102a8:	01060733          	add	a4,a2,a6
   102ac:	72d7f7c3          	fmadd.d	fa5,fa5,fa3,fa4
   102b0:	000a8c13          	mv	s8,s5
   102b4:	00fab027          	fsd	fa5,0(s5)
   102b8:	00073787          	fld	fa5,0(a4)
   102bc:	0007b707          	fld	fa4,0(a5)
   102c0:	0006b687          	fld	fa3,0(a3)
      for (j = 0; j < _PB_NY; j++)
   102c4:	00878793          	addi	a5,a5,8
   102c8:	00870713          	addi	a4,a4,8
	y[j] = y[j] + A[i][j] * tmp[i];
   102cc:	72d7f7c3          	fmadd.d	fa5,fa5,fa3,fa4
   102d0:	fef7bc27          	fsd	fa5,-8(a5)
      for (j = 0; j < _PB_NY; j++)
   102d4:	feb792e3          	bne	a5,a1,102b8 <main+0x178>
  for (i = 0; i < _PB_NX; i++)
   102d8:	01760633          	add	a2,a2,s7
   102dc:	00868693          	addi	a3,a3,8
   102e0:	017a0a33          	add	s4,s4,s7
   102e4:	f8a616e3          	bne	a2,a0,10270 <main+0x130>
  polybench_stop_instruments;
  polybench_print_instruments;

  /* Prevent dead-code elimination. All live-out data must be printed
     by the function call in argument. */
  polybench_prevent_dce(print_array(nx, POLYBENCH_ARRAY(y)));
   102e8:	02a00793          	li	a5,42
   102ec:	0127d863          	bge	a5,s2,102fc <main+0x1bc>
   102f0:	0009b783          	ld	a5,0(s3)
   102f4:	0007c783          	lbu	a5,0(a5)
   102f8:	04078e63          	beqz	a5,10354 <main+0x214>

  /* Be clean. */
  POLYBENCH_FREE_ARRAY(A);
   102fc:	00040513          	mv	a0,s0
   10300:	616000ef          	jal	ra,10916 <free>
  POLYBENCH_FREE_ARRAY(x);
   10304:	000b0513          	mv	a0,s6
   10308:	60e000ef          	jal	ra,10916 <free>
  POLYBENCH_FREE_ARRAY(y);
   1030c:	000a8513          	mv	a0,s5
   10310:	606000ef          	jal	ra,10916 <free>
  POLYBENCH_FREE_ARRAY(tmp);
   10314:	00048513          	mv	a0,s1
   10318:	5fe000ef          	jal	ra,10916 <free>

  return 0;
}
   1031c:	05813083          	ld	ra,88(sp)
   10320:	05013403          	ld	s0,80(sp)
   10324:	04813483          	ld	s1,72(sp)
   10328:	04013903          	ld	s2,64(sp)
   1032c:	03813983          	ld	s3,56(sp)
   10330:	03013a03          	ld	s4,48(sp)
   10334:	02813a83          	ld	s5,40(sp)
   10338:	02013b03          	ld	s6,32(sp)
   1033c:	01813b83          	ld	s7,24(sp)
   10340:	01013c03          	ld	s8,16(sp)
   10344:	00813c83          	ld	s9,8(sp)
   10348:	00000513          	li	a0,0
   1034c:	06010113          	addi	sp,sp,96
   10350:	00008067          	ret
    fprintf (stderr, DATA_PRINTF_MODIFIER, y[i]);
   10354:	000197b7          	lui	a5,0x19
   10358:	fe87b983          	ld	s3,-24(a5) # 18fe8 <stderr>
  for (i = 0; i < nx; i++) {
   1035c:	00001a37          	lui	s4,0x1
   10360:	00000913          	li	s2,0
   10364:	00016cb7          	lui	s9,0x16
    fprintf (stderr, DATA_PRINTF_MODIFIER, y[i]);
   10368:	01400b93          	li	s7,20
  for (i = 0; i < nx; i++) {
   1036c:	fa0a0a13          	addi	s4,s4,-96 # fa0 <exit-0xf180>
    fprintf (stderr, DATA_PRINTF_MODIFIER, y[i]);
   10370:	000c3603          	ld	a2,0(s8)
   10374:	630c8593          	addi	a1,s9,1584 # 16630 <__func__.0+0x18>
   10378:	00098513          	mv	a0,s3
   1037c:	22d010ef          	jal	ra,11da8 <fprintf>
    if (i % 20 == 0) fprintf (stderr, "\n");
   10380:	037967bb          	remw	a5,s2,s7
  for (i = 0; i < nx; i++) {
   10384:	008c0c13          	addi	s8,s8,8
   10388:	0019091b          	addiw	s2,s2,1
    if (i % 20 == 0) fprintf (stderr, "\n");
   1038c:	00078c63          	beqz	a5,103a4 <main+0x264>
  for (i = 0; i < nx; i++) {
   10390:	ff4910e3          	bne	s2,s4,10370 <main+0x230>
  fprintf (stderr, "\n");
   10394:	00098593          	mv	a1,s3
   10398:	00a00513          	li	a0,10
   1039c:	2d9010ef          	jal	ra,11e74 <fputc>
}
   103a0:	f5dff06f          	j	102fc <main+0x1bc>
    if (i % 20 == 0) fprintf (stderr, "\n");
   103a4:	00098593          	mv	a1,s3
   103a8:	00a00513          	li	a0,10
   103ac:	2c9010ef          	jal	ra,11e74 <fputc>
   103b0:	fe1ff06f          	j	10390 <main+0x250>

00000000000103b4 <_start>:
   103b4:	00009197          	auipc	gp,0x9
   103b8:	44c18193          	addi	gp,gp,1100 # 19800 <__global_pointer$>
   103bc:	850a                	mv	a0,sp
   103be:	00000593          	li	a1,0
   103c2:	ff017113          	andi	sp,sp,-16
   103c6:	a009                	j	103c8 <_start_c>

00000000000103c8 <_start_c>:
   103c8:	410c                	lw	a1,0(a0)
   103ca:	00850613          	addi	a2,a0,8
   103ce:	4781                	li	a5,0
   103d0:	00009717          	auipc	a4,0x9
   103d4:	e7873703          	ld	a4,-392(a4) # 19248 <_GLOBAL_OFFSET_TABLE_+0x50>
   103d8:	00009697          	auipc	a3,0x9
   103dc:	e406b683          	ld	a3,-448(a3) # 19218 <_GLOBAL_OFFSET_TABLE_+0x20>
   103e0:	00009517          	auipc	a0,0x9
   103e4:	e5053503          	ld	a0,-432(a0) # 19230 <_GLOBAL_OFFSET_TABLE_+0x38>
   103e8:	a6ed                	j	107d2 <__libc_start_main>

00000000000103ea <deregister_tm_clones>:
   103ea:	9e818793          	addi	a5,gp,-1560 # 191e8 <__TMC_END__>
   103ee:	9e818713          	addi	a4,gp,-1560 # 191e8 <__TMC_END__>
   103f2:	00f70863          	beq	a4,a5,10402 <deregister_tm_clones+0x18>
   103f6:	00000793          	li	a5,0
   103fa:	c781                	beqz	a5,10402 <deregister_tm_clones+0x18>
   103fc:	9e818513          	addi	a0,gp,-1560 # 191e8 <__TMC_END__>
   10400:	8782                	jr	a5
   10402:	8082                	ret

0000000000010404 <register_tm_clones>:
   10404:	9e818793          	addi	a5,gp,-1560 # 191e8 <__TMC_END__>
   10408:	9e818593          	addi	a1,gp,-1560 # 191e8 <__TMC_END__>
   1040c:	8d9d                	sub	a1,a1,a5
   1040e:	4035d793          	srai	a5,a1,0x3
   10412:	91fd                	srli	a1,a1,0x3f
   10414:	95be                	add	a1,a1,a5
   10416:	8585                	srai	a1,a1,0x1
   10418:	c599                	beqz	a1,10426 <register_tm_clones+0x22>
   1041a:	00000793          	li	a5,0
   1041e:	c781                	beqz	a5,10426 <register_tm_clones+0x22>
   10420:	9e818513          	addi	a0,gp,-1560 # 191e8 <__TMC_END__>
   10424:	8782                	jr	a5
   10426:	8082                	ret

0000000000010428 <__do_global_dtors_aux>:
   10428:	1141                	addi	sp,sp,-16
   1042a:	e022                	sd	s0,0(sp)
   1042c:	ab81c783          	lbu	a5,-1352(gp) # 192b8 <completed.1>
   10430:	e406                	sd	ra,8(sp)
   10432:	e385                	bnez	a5,10452 <__do_global_dtors_aux+0x2a>
   10434:	fb7ff0ef          	jal	ra,103ea <deregister_tm_clones>
   10438:	00000793          	li	a5,0
   1043c:	cb81                	beqz	a5,1044c <__do_global_dtors_aux+0x24>
   1043e:	655d                	lui	a0,0x17
   10440:	48850513          	addi	a0,a0,1160 # 17488 <__FRAME_END__>
   10444:	00000097          	auipc	ra,0x0
   10448:	000000e7          	jalr	zero # 0 <exit-0x10120>
   1044c:	4785                	li	a5,1
   1044e:	aaf18c23          	sb	a5,-1352(gp) # 192b8 <completed.1>
   10452:	60a2                	ld	ra,8(sp)
   10454:	6402                	ld	s0,0(sp)
   10456:	0141                	addi	sp,sp,16
   10458:	8082                	ret

000000000001045a <frame_dummy>:
   1045a:	00000793          	li	a5,0
   1045e:	cf99                	beqz	a5,1047c <frame_dummy+0x22>
   10460:	655d                	lui	a0,0x17
   10462:	1141                	addi	sp,sp,-16
   10464:	ac018593          	addi	a1,gp,-1344 # 192c0 <object.0>
   10468:	48850513          	addi	a0,a0,1160 # 17488 <__FRAME_END__>
   1046c:	e406                	sd	ra,8(sp)
   1046e:	00000097          	auipc	ra,0x0
   10472:	000000e7          	jalr	zero # 0 <exit-0x10120>
   10476:	60a2                	ld	ra,8(sp)
   10478:	0141                	addi	sp,sp,16
   1047a:	b769                	j	10404 <register_tm_clones>
   1047c:	b761                	j	10404 <register_tm_clones>
	...

0000000000010480 <polybench_flush_cache.part.0>:
#ifdef _OPENMP
#pragma omp parallel for
#endif
  for (i = 0; i < cs; i++)
    tmp += flush[i];
  assert (tmp <= 10.0);
   10480:	000166b7          	lui	a3,0x16
   10484:	000165b7          	lui	a1,0x16
   10488:	00016537          	lui	a0,0x16
void polybench_flush_cache()
   1048c:	ff010113          	addi	sp,sp,-16
  assert (tmp <= 10.0);
   10490:	61868693          	addi	a3,a3,1560 # 16618 <__func__.0>
   10494:	06000613          	li	a2,96
   10498:	56058593          	addi	a1,a1,1376 # 16560 <__clzdi2+0x4e>
   1049c:	5c850513          	addi	a0,a0,1480 # 165c8 <__clzdi2+0xb6>
void polybench_flush_cache()
   104a0:	00113423          	sd	ra,8(sp)
  assert (tmp <= 10.0);
   104a4:	362000ef          	jal	ra,10806 <__assert_fail>

00000000000104a8 <polybench_flush_cache>:
  double* flush = (double*) calloc (cs, sizeof(double));
   104a8:	00400537          	lui	a0,0x400
{
   104ac:	ff010113          	addi	sp,sp,-16
  double* flush = (double*) calloc (cs, sizeof(double));
   104b0:	00800593          	li	a1,8
   104b4:	10050513          	addi	a0,a0,256 # 400100 <__BSS_END__+0x3e63f8>
{
   104b8:	00113423          	sd	ra,8(sp)
  double* flush = (double*) calloc (cs, sizeof(double));
   104bc:	3ac000ef          	jal	ra,10868 <calloc>
   104c0:	02001737          	lui	a4,0x2001
  double tmp = 0.0;
   104c4:	f20007d3          	fmv.d.x	fa5,zero
  for (i = 0; i < cs; i++)
   104c8:	80070713          	addi	a4,a4,-2048 # 2000800 <__BSS_END__+0x1fe6af8>
   104cc:	00050793          	mv	a5,a0
   104d0:	00e50733          	add	a4,a0,a4
    tmp += flush[i];
   104d4:	0007b707          	fld	fa4,0(a5)
  for (i = 0; i < cs; i++)
   104d8:	00878793          	addi	a5,a5,8
    tmp += flush[i];
   104dc:	02e7f7d3          	fadd.d	fa5,fa5,fa4
  for (i = 0; i < cs; i++)
   104e0:	fef71ae3          	bne	a4,a5,104d4 <polybench_flush_cache+0x2c>
  assert (tmp <= 10.0);
   104e4:	a681b707          	fld	fa4,-1432(gp) # 19268 <__SDATA_BEGIN__>
   104e8:	a2e787d3          	fle.d	a5,fa5,fa4
   104ec:	00078863          	beqz	a5,104fc <polybench_flush_cache+0x54>
  free (flush);
}
   104f0:	00813083          	ld	ra,8(sp)
   104f4:	01010113          	addi	sp,sp,16
  free (flush);
   104f8:	41e0006f          	j	10916 <free>
   104fc:	f85ff0ef          	jal	ra,10480 <polybench_flush_cache.part.0>

0000000000010500 <polybench_prepare_instruments>:
  double* flush = (double*) calloc (cs, sizeof(double));
   10500:	00400537          	lui	a0,0x400

#endif
/* ! POLYBENCH_PAPI */

void polybench_prepare_instruments()
{
   10504:	ff010113          	addi	sp,sp,-16
  double* flush = (double*) calloc (cs, sizeof(double));
   10508:	00800593          	li	a1,8
   1050c:	10050513          	addi	a0,a0,256 # 400100 <__BSS_END__+0x3e63f8>
{
   10510:	00113423          	sd	ra,8(sp)
  double* flush = (double*) calloc (cs, sizeof(double));
   10514:	354000ef          	jal	ra,10868 <calloc>
   10518:	02001737          	lui	a4,0x2001
  double tmp = 0.0;
   1051c:	f20007d3          	fmv.d.x	fa5,zero
  for (i = 0; i < cs; i++)
   10520:	80070713          	addi	a4,a4,-2048 # 2000800 <__BSS_END__+0x1fe6af8>
   10524:	00050793          	mv	a5,a0
   10528:	00e50733          	add	a4,a0,a4
    tmp += flush[i];
   1052c:	0007b707          	fld	fa4,0(a5)
  for (i = 0; i < cs; i++)
   10530:	00878793          	addi	a5,a5,8
    tmp += flush[i];
   10534:	02e7f7d3          	fadd.d	fa5,fa5,fa4
  for (i = 0; i < cs; i++)
   10538:	fef71ae3          	bne	a4,a5,1052c <polybench_prepare_instruments+0x2c>
  assert (tmp <= 10.0);
   1053c:	a681b707          	fld	fa4,-1432(gp) # 19268 <__SDATA_BEGIN__>
   10540:	a2e787d3          	fle.d	a5,fa5,fa4
   10544:	00078863          	beqz	a5,10554 <polybench_prepare_instruments+0x54>
  polybench_flush_cache ();
#endif
#ifdef POLYBENCH_LINUX_FIFO_SCHEDULER
  polybench_linux_fifo_scheduler ();
#endif
}
   10548:	00813083          	ld	ra,8(sp)
   1054c:	01010113          	addi	sp,sp,16
  free (flush);
   10550:	3c60006f          	j	10916 <free>
   10554:	f2dff0ef          	jal	ra,10480 <polybench_flush_cache.part.0>

0000000000010558 <polybench_timer_start>:
  double* flush = (double*) calloc (cs, sizeof(double));
   10558:	00400537          	lui	a0,0x400


void polybench_timer_start()
{
   1055c:	ff010113          	addi	sp,sp,-16
  double* flush = (double*) calloc (cs, sizeof(double));
   10560:	00800593          	li	a1,8
   10564:	10050513          	addi	a0,a0,256 # 400100 <__BSS_END__+0x3e63f8>
{
   10568:	00113423          	sd	ra,8(sp)
  double* flush = (double*) calloc (cs, sizeof(double));
   1056c:	2fc000ef          	jal	ra,10868 <calloc>
   10570:	02001737          	lui	a4,0x2001
  double tmp = 0.0;
   10574:	f20007d3          	fmv.d.x	fa5,zero
  for (i = 0; i < cs; i++)
   10578:	80070713          	addi	a4,a4,-2048 # 2000800 <__BSS_END__+0x1fe6af8>
   1057c:	00050793          	mv	a5,a0
   10580:	00e50733          	add	a4,a0,a4
    tmp += flush[i];
   10584:	0007b707          	fld	fa4,0(a5)
  for (i = 0; i < cs; i++)
   10588:	00878793          	addi	a5,a5,8
    tmp += flush[i];
   1058c:	02e7f7d3          	fadd.d	fa5,fa5,fa4
  for (i = 0; i < cs; i++)
   10590:	fef71ae3          	bne	a4,a5,10584 <polybench_timer_start+0x2c>
  assert (tmp <= 10.0);
   10594:	a681b707          	fld	fa4,-1432(gp) # 19268 <__SDATA_BEGIN__>
   10598:	a2e787d3          	fle.d	a5,fa5,fa4
   1059c:	00078c63          	beqz	a5,105b4 <polybench_timer_start+0x5c>
  free (flush);
   105a0:	376000ef          	jal	ra,10916 <free>
#ifndef POLYBENCH_CYCLE_ACCURATE_TIMER
  polybench_t_start = rtclock ();
#else
  polybench_c_start = rdtsc ();
#endif
}
   105a4:	00813083          	ld	ra,8(sp)
  polybench_t_start = rtclock ();
   105a8:	aa01b023          	sd	zero,-1376(gp) # 192a0 <polybench_t_start>
}
   105ac:	01010113          	addi	sp,sp,16
   105b0:	00008067          	ret
   105b4:	ecdff0ef          	jal	ra,10480 <polybench_flush_cache.part.0>

00000000000105b8 <polybench_timer_stop>:


void polybench_timer_stop()
{
#ifndef POLYBENCH_CYCLE_ACCURATE_TIMER
  polybench_t_end = rtclock ();
   105b8:	a801bc23          	sd	zero,-1384(gp) # 19298 <polybench_t_end>
  polybench_c_end = rdtsc ();
#endif
#ifdef POLYBENCH_LINUX_FIFO_SCHEDULER
  polybench_linux_standard_scheduler ();
#endif
}
   105bc:	00008067          	ret

00000000000105c0 <polybench_timer_print>:
	printf ("%0.2lf\n",
		(__polybench_program_total_flops /
		 (double)(polybench_t_end - polybench_t_start)) / 1000000000);
#else
# ifndef POLYBENCH_CYCLE_ACCURATE_TIMER
      printf ("%0.6f\n", polybench_t_end - polybench_t_start);
   105c0:	a981b707          	fld	fa4,-1384(gp) # 19298 <polybench_t_end>
   105c4:	aa01b787          	fld	fa5,-1376(gp) # 192a0 <polybench_t_start>
   105c8:	00016537          	lui	a0,0x16
   105cc:	5d850513          	addi	a0,a0,1496 # 165d8 <__clzdi2+0xc6>
   105d0:	0af777d3          	fsub.d	fa5,fa4,fa5
   105d4:	e20785d3          	fmv.x.d	a1,fa5
   105d8:	1eb0106f          	j	11fc2 <printf>

00000000000105dc <polybench_alloc_data>:
static
void *
xmalloc (size_t num)
{
  void* new = NULL;
  int ret = posix_memalign (&new, 32, num);
   105dc:	02a58633          	mul	a2,a1,a0
  return new;
}


void* polybench_alloc_data(unsigned long long int n, int elt_size)
{
   105e0:	fe010113          	addi	sp,sp,-32
  int ret = posix_memalign (&new, 32, num);
   105e4:	02000593          	li	a1,32
   105e8:	00810513          	addi	a0,sp,8
{
   105ec:	00113c23          	sd	ra,24(sp)
  int ret = posix_memalign (&new, 32, num);
   105f0:	692010ef          	jal	ra,11c82 <posix_memalign>
   105f4:	00051c63          	bnez	a0,1060c <polybench_alloc_data+0x30>
   105f8:	00813503          	ld	a0,8(sp)
  if (! new || ret)
   105fc:	00050863          	beqz	a0,1060c <polybench_alloc_data+0x30>
  size_t val = n;
  val *= elt_size;
  void* ret = xmalloc (val);

  return ret;
}
   10600:	01813083          	ld	ra,24(sp)
   10604:	02010113          	addi	sp,sp,32
   10608:	00008067          	ret
      fprintf (stderr, "[PolyBench] posix_memalign: cannot allocate memory");
   1060c:	000197b7          	lui	a5,0x19
   10610:	fe87b683          	ld	a3,-24(a5) # 18fe8 <stderr>
   10614:	00016537          	lui	a0,0x16
   10618:	03200613          	li	a2,50
   1061c:	00100593          	li	a1,1
   10620:	5e050513          	addi	a0,a0,1504 # 165e0 <__clzdi2+0xce>
   10624:	13b010ef          	jal	ra,11f5e <fwrite>
      exit (1);
   10628:	00100513          	li	a0,1
   1062c:	af5ff0ef          	jal	ra,10120 <exit>

0000000000010630 <_init>:
   10630:	8082                	ret

0000000000010632 <__init_ssp>:
   10632:	8082                	ret

0000000000010634 <__init_libc>:
   10634:	7109                	addi	sp,sp,-384
   10636:	f2ca                	sd	s2,352(sp)
   10638:	03010913          	addi	s2,sp,48
   1063c:	faa2                	sd	s0,368(sp)
   1063e:	f6a6                	sd	s1,360(sp)
   10640:	842e                	mv	s0,a1
   10642:	84aa                	mv	s1,a0
   10644:	13000613          	li	a2,304
   10648:	4581                	li	a1,0
   1064a:	854a                	mv	a0,s2
   1064c:	fe86                	sd	ra,376(sp)
   1064e:	324030ef          	jal	ra,13972 <memset>
   10652:	00009797          	auipc	a5,0x9
   10656:	bbe7b783          	ld	a5,-1090(a5) # 19210 <_GLOBAL_OFFSET_TABLE_+0x18>
   1065a:	e384                	sd	s1,0(a5)
   1065c:	4701                	li	a4,0
   1065e:	00371793          	slli	a5,a4,0x3
   10662:	00f486b3          	add	a3,s1,a5
   10666:	6294                	ld	a3,0(a3)
   10668:	0705                	addi	a4,a4,1
   1066a:	faf5                	bnez	a3,1065e <__init_libc+0x2a>
   1066c:	07a1                	addi	a5,a5,8
   1066e:	00f48533          	add	a0,s1,a5
   10672:	b0018493          	addi	s1,gp,-1280 # 19300 <__libc>
   10676:	e488                	sd	a0,8(s1)
   10678:	02500713          	li	a4,37
   1067c:	611c                	ld	a5,0(a0)
   1067e:	efd5                	bnez	a5,1073a <__init_libc+0x106>
   10680:	77ca                	ld	a5,176(sp)
   10682:	aef1bc23          	sd	a5,-1288(gp) # 192f8 <__hwcap>
   10686:	77d2                	ld	a5,304(sp)
   10688:	c399                	beqz	a5,1068e <__init_libc+0x5a>
   1068a:	aef1b823          	sd	a5,-1296(gp) # 192f0 <__sysinfo>
   1068e:	7786                	ld	a5,96(sp)
   10690:	f89c                	sd	a5,48(s1)
   10692:	e801                	bnez	s0,106a2 <__init_libc+0x6e>
   10694:	77b2                	ld	a5,296(sp)
   10696:	00006417          	auipc	s0,0x6
   1069a:	fa240413          	addi	s0,s0,-94 # 16638 <__func__.0+0x20>
   1069e:	c391                	beqz	a5,106a2 <__init_libc+0x6e>
   106a0:	843e                	mv	s0,a5
   106a2:	00009797          	auipc	a5,0x9
   106a6:	bbe7b783          	ld	a5,-1090(a5) # 19260 <_GLOBAL_OFFSET_TABLE_+0x68>
   106aa:	00009717          	auipc	a4,0x9
   106ae:	b7673703          	ld	a4,-1162(a4) # 19220 <_GLOBAL_OFFSET_TABLE_+0x28>
   106b2:	e380                	sd	s0,0(a5)
   106b4:	e300                	sd	s0,0(a4)
   106b6:	02f00693          	li	a3,47
   106ba:	0405                	addi	s0,s0,1
   106bc:	fff44783          	lbu	a5,-1(s0)
   106c0:	ebc1                	bnez	a5,10750 <__init_libc+0x11c>
   106c2:	854a                	mv	a0,s2
   106c4:	5b6030ef          	jal	ra,13c7a <__init_tls>
   106c8:	756e                	ld	a0,248(sp)
   106ca:	f69ff0ef          	jal	ra,10632 <__init_ssp>
   106ce:	672a                	ld	a4,136(sp)
   106d0:	67ca                	ld	a5,144(sp)
   106d2:	00f71863          	bne	a4,a5,106e2 <__init_libc+0xae>
   106d6:	676a                	ld	a4,152(sp)
   106d8:	778a                	ld	a5,160(sp)
   106da:	00f71463          	bne	a4,a5,106e2 <__init_libc+0xae>
   106de:	77ae                	ld	a5,232(sp)
   106e0:	c3d9                	beqz	a5,10766 <__init_libc+0x132>
   106e2:	f002                	sd	zero,32(sp)
   106e4:	4785                	li	a5,1
   106e6:	f402                	sd	zero,40(sp)
   106e8:	d03e                	sw	a5,32(sp)
   106ea:	4789                	li	a5,2
   106ec:	d43e                	sw	a5,40(sp)
   106ee:	083c                	addi	a5,sp,24
   106f0:	ec02                	sd	zero,24(sp)
   106f2:	e402                	sd	zero,8(sp)
   106f4:	e802                	sd	zero,16(sp)
   106f6:	04900893          	li	a7,73
   106fa:	853e                	mv	a0,a5
   106fc:	458d                	li	a1,3
   106fe:	0030                	addi	a2,sp,8
   10700:	4681                	li	a3,0
   10702:	4721                	li	a4,8
   10704:	00000073          	ecall
   10708:	2501                	sext.w	a0,a0
   1070a:	02054563          	bltz	a0,10734 <__init_libc+0x100>
   1070e:	6621                	lui	a2,0x8
   10710:	00006597          	auipc	a1,0x6
   10714:	f3058593          	addi	a1,a1,-208 # 16640 <__func__.0+0x28>
   10718:	0609                	addi	a2,a2,2
   1071a:	0067d703          	lhu	a4,6(a5)
   1071e:	02077713          	andi	a4,a4,32
   10722:	cf05                	beqz	a4,1075a <__init_libc+0x126>
   10724:	03800893          	li	a7,56
   10728:	f9c00513          	li	a0,-100
   1072c:	00000073          	ecall
   10730:	02055563          	bgez	a0,1075a <__init_libc+0x126>
   10734:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10738:	9002                	ebreak
   1073a:	00f76963          	bltu	a4,a5,1074c <__init_libc+0x118>
   1073e:	6514                	ld	a3,8(a0)
   10740:	078e                	slli	a5,a5,0x3
   10742:	16078793          	addi	a5,a5,352
   10746:	978a                	add	a5,a5,sp
   10748:	ecd7b823          	sd	a3,-304(a5)
   1074c:	0541                	addi	a0,a0,16
   1074e:	b73d                	j	1067c <__init_libc+0x48>
   10750:	00d79363          	bne	a5,a3,10756 <__init_libc+0x122>
   10754:	e300                	sd	s0,0(a4)
   10756:	0405                	addi	s0,s0,1
   10758:	b795                	j	106bc <__init_libc+0x88>
   1075a:	07a1                	addi	a5,a5,8
   1075c:	faf91fe3          	bne	s2,a5,1071a <__init_libc+0xe6>
   10760:	4785                	li	a5,1
   10762:	00f48123          	sb	a5,2(s1)
   10766:	70f6                	ld	ra,376(sp)
   10768:	7456                	ld	s0,368(sp)
   1076a:	74b6                	ld	s1,360(sp)
   1076c:	7916                	ld	s2,352(sp)
   1076e:	6119                	addi	sp,sp,384
   10770:	8082                	ret

0000000000010772 <__libc_start_init>:
   10772:	1101                	addi	sp,sp,-32
   10774:	00009317          	auipc	t1,0x9
   10778:	aa433303          	ld	t1,-1372(t1) # 19218 <_GLOBAL_OFFSET_TABLE_+0x20>
   1077c:	e822                	sd	s0,16(sp)
   1077e:	e426                	sd	s1,8(sp)
   10780:	ec06                	sd	ra,24(sp)
   10782:	00009417          	auipc	s0,0x9
   10786:	ad643403          	ld	s0,-1322(s0) # 19258 <_GLOBAL_OFFSET_TABLE_+0x60>
   1078a:	9302                	jalr	t1
   1078c:	00009497          	auipc	s1,0x9
   10790:	ab44b483          	ld	s1,-1356(s1) # 19240 <_GLOBAL_OFFSET_TABLE_+0x48>
   10794:	00946763          	bltu	s0,s1,107a2 <__libc_start_init+0x30>
   10798:	60e2                	ld	ra,24(sp)
   1079a:	6442                	ld	s0,16(sp)
   1079c:	64a2                	ld	s1,8(sp)
   1079e:	6105                	addi	sp,sp,32
   107a0:	8082                	ret
   107a2:	601c                	ld	a5,0(s0)
   107a4:	0421                	addi	s0,s0,8
   107a6:	9782                	jalr	a5
   107a8:	b7f5                	j	10794 <__libc_start_init+0x22>

00000000000107aa <libc_start_main_stage2>:
   107aa:	7179                	addi	sp,sp,-48
   107ac:	f022                	sd	s0,32(sp)
   107ae:	00158413          	addi	s0,a1,1
   107b2:	040e                	slli	s0,s0,0x3
   107b4:	f406                	sd	ra,40(sp)
   107b6:	ec26                	sd	s1,24(sp)
   107b8:	e84a                	sd	s2,16(sp)
   107ba:	84ae                	mv	s1,a1
   107bc:	892a                	mv	s2,a0
   107be:	9432                	add	s0,s0,a2
   107c0:	e432                	sd	a2,8(sp)
   107c2:	fb1ff0ef          	jal	ra,10772 <__libc_start_init>
   107c6:	65a2                	ld	a1,8(sp)
   107c8:	8622                	mv	a2,s0
   107ca:	8526                	mv	a0,s1
   107cc:	9902                	jalr	s2
   107ce:	953ff0ef          	jal	ra,10120 <exit>

00000000000107d2 <__libc_start_main>:
   107d2:	7179                	addi	sp,sp,-48
   107d4:	f022                	sd	s0,32(sp)
   107d6:	ec26                	sd	s1,24(sp)
   107d8:	842e                	mv	s0,a1
   107da:	84aa                	mv	s1,a0
   107dc:	00158513          	addi	a0,a1,1
   107e0:	620c                	ld	a1,0(a2)
   107e2:	050e                	slli	a0,a0,0x3
   107e4:	9532                	add	a0,a0,a2
   107e6:	f406                	sd	ra,40(sp)
   107e8:	e432                	sd	a2,8(sp)
   107ea:	e4bff0ef          	jal	ra,10634 <__init_libc>
   107ee:	00000797          	auipc	a5,0x0
   107f2:	fbc78793          	addi	a5,a5,-68 # 107aa <libc_start_main_stage2>
   107f6:	85a2                	mv	a1,s0
   107f8:	7402                	ld	s0,32(sp)
   107fa:	6622                	ld	a2,8(sp)
   107fc:	70a2                	ld	ra,40(sp)
   107fe:	8526                	mv	a0,s1
   10800:	64e2                	ld	s1,24(sp)
   10802:	6145                	addi	sp,sp,48
   10804:	8782                	jr	a5

0000000000010806 <__assert_fail>:
   10806:	1141                	addi	sp,sp,-16
   10808:	87b2                	mv	a5,a2
   1080a:	8736                	mv	a4,a3
   1080c:	862a                	mv	a2,a0
   1080e:	86ae                	mv	a3,a1
   10810:	00008517          	auipc	a0,0x8
   10814:	7f050513          	addi	a0,a0,2032 # 19000 <__stderr_FILE>
   10818:	00006597          	auipc	a1,0x6
   1081c:	e3858593          	addi	a1,a1,-456 # 16650 <__func__.0+0x38>
   10820:	e406                	sd	ra,8(sp)
   10822:	586010ef          	jal	ra,11da8 <fprintf>
   10826:	5c2030ef          	jal	ra,13de8 <abort>

000000000001082a <__funcs_on_exit>:
   1082a:	8082                	ret

000000000001082c <__libc_exit_fini>:
   1082c:	1101                	addi	sp,sp,-32
   1082e:	e822                	sd	s0,16(sp)
   10830:	e426                	sd	s1,8(sp)
   10832:	ec06                	sd	ra,24(sp)
   10834:	00009417          	auipc	s0,0x9
   10838:	9d443403          	ld	s0,-1580(s0) # 19208 <_GLOBAL_OFFSET_TABLE_+0x10>
   1083c:	00009497          	auipc	s1,0x9
   10840:	9ec4b483          	ld	s1,-1556(s1) # 19228 <_GLOBAL_OFFSET_TABLE_+0x30>
   10844:	0084eb63          	bltu	s1,s0,1085a <__libc_exit_fini+0x2e>
   10848:	6442                	ld	s0,16(sp)
   1084a:	60e2                	ld	ra,24(sp)
   1084c:	64a2                	ld	s1,8(sp)
   1084e:	00009317          	auipc	t1,0x9
   10852:	9fa33303          	ld	t1,-1542(t1) # 19248 <_GLOBAL_OFFSET_TABLE_+0x50>
   10856:	6105                	addi	sp,sp,32
   10858:	8302                	jr	t1
   1085a:	ff843783          	ld	a5,-8(s0)
   1085e:	1461                	addi	s0,s0,-8
   10860:	9782                	jalr	a5
   10862:	b7cd                	j	10844 <__libc_exit_fini+0x18>

0000000000010864 <allzerop>:
   10864:	4501                	li	a0,0
   10866:	8082                	ret

0000000000010868 <calloc>:
   10868:	1101                	addi	sp,sp,-32
   1086a:	ec06                	sd	ra,24(sp)
   1086c:	e822                	sd	s0,16(sp)
   1086e:	e426                	sd	s1,8(sp)
   10870:	e04a                	sd	s2,0(sp)
   10872:	c581                	beqz	a1,1087a <calloc+0x12>
   10874:	02b537b3          	mulhu	a5,a0,a1
   10878:	e3d9                	bnez	a5,108fe <calloc+0x96>
   1087a:	02a58433          	mul	s0,a1,a0
   1087e:	8522                	mv	a0,s0
   10880:	2e0000ef          	jal	ra,10b60 <malloc>
   10884:	892a                	mv	s2,a0
   10886:	c149                	beqz	a0,10908 <calloc+0xa0>
   10888:	f401a783          	lw	a5,-192(gp) # 19740 <__malloc_replaced>
   1088c:	e781                	bnez	a5,10894 <calloc+0x2c>
   1088e:	2c2010ef          	jal	ra,11b50 <__malloc_allzerop>
   10892:	e93d                	bnez	a0,10908 <calloc+0xa0>
   10894:	6705                	lui	a4,0x1
   10896:	04e46a63          	bltu	s0,a4,108ea <calloc+0x82>
   1089a:	944a                	add	s0,s0,s2
   1089c:	177d                	addi	a4,a4,-1
   1089e:	00e47633          	and	a2,s0,a4
   108a2:	6485                	lui	s1,0x1
   108a4:	40c40533          	sub	a0,s0,a2
   108a8:	4581                	li	a1,0
   108aa:	0c8030ef          	jal	ra,13972 <memset>
   108ae:	41250433          	sub	s0,a0,s2
   108b2:	02946c63          	bltu	s0,s1,108ea <calloc+0x82>
   108b6:	842a                	mv	s0,a0
   108b8:	409505b3          	sub	a1,a0,s1
   108bc:	40a48833          	sub	a6,s1,a0
   108c0:	ff843703          	ld	a4,-8(s0)
   108c4:	ff043683          	ld	a3,-16(s0)
   108c8:	01040633          	add	a2,s0,a6
   108cc:	8f55                	or	a4,a4,a3
   108ce:	fb79                	bnez	a4,108a4 <calloc+0x3c>
   108d0:	1441                	addi	s0,s0,-16
   108d2:	fe8597e3          	bne	a1,s0,108c0 <calloc+0x58>
   108d6:	4601                	li	a2,0
   108d8:	40c40533          	sub	a0,s0,a2
   108dc:	4581                	li	a1,0
   108de:	094030ef          	jal	ra,13972 <memset>
   108e2:	41250433          	sub	s0,a0,s2
   108e6:	fc9478e3          	bgeu	s0,s1,108b6 <calloc+0x4e>
   108ea:	8622                	mv	a2,s0
   108ec:	6442                	ld	s0,16(sp)
   108ee:	60e2                	ld	ra,24(sp)
   108f0:	64a2                	ld	s1,8(sp)
   108f2:	854a                	mv	a0,s2
   108f4:	6902                	ld	s2,0(sp)
   108f6:	4581                	li	a1,0
   108f8:	6105                	addi	sp,sp,32
   108fa:	0780306f          	j	13972 <memset>
   108fe:	4a0030ef          	jal	ra,13d9e <__errno_location>
   10902:	47b1                	li	a5,12
   10904:	c11c                	sw	a5,0(a0)
   10906:	4901                	li	s2,0
   10908:	60e2                	ld	ra,24(sp)
   1090a:	6442                	ld	s0,16(sp)
   1090c:	64a2                	ld	s1,8(sp)
   1090e:	854a                	mv	a0,s2
   10910:	6902                	ld	s2,0(sp)
   10912:	6105                	addi	sp,sp,32
   10914:	8082                	ret

0000000000010916 <free>:
   10916:	a501                	j	10f16 <__libc_free>

0000000000010918 <__simple_malloc>:
   10918:	715d                	addi	sp,sp,-80
   1091a:	e486                	sd	ra,72(sp)
   1091c:	e0a2                	sd	s0,64(sp)
   1091e:	fc26                	sd	s1,56(sp)
   10920:	f84a                	sd	s2,48(sp)
   10922:	f44e                	sd	s3,40(sp)
   10924:	1e054063          	bltz	a0,10b04 <__simple_malloc+0x1ec>
   10928:	842a                	mv	s0,a0
   1092a:	c961                	beqz	a0,109fa <__simple_malloc+0xe2>
   1092c:	4785                	li	a5,1
   1092e:	20a7f763          	bgeu	a5,a0,10b3c <__simple_malloc+0x224>
   10932:	4789                	li	a5,2
   10934:	20a7f663          	bgeu	a5,a0,10b40 <__simple_malloc+0x228>
   10938:	4791                	li	a5,4
   1093a:	20a7f663          	bgeu	a5,a0,10b46 <__simple_malloc+0x22e>
   1093e:	47a1                	li	a5,8
   10940:	20a7f663          	bgeu	a5,a0,10b4c <__simple_malloc+0x234>
   10944:	47c1                	li	a5,16
   10946:	44bd                	li	s1,15
   10948:	20a7f563          	bgeu	a5,a0,10b52 <__simple_malloc+0x23a>
   1094c:	b9018513          	addi	a0,gp,-1136 # 19390 <lock>
   10950:	120030ef          	jal	ra,13a70 <__lock>
   10954:	b8018913          	addi	s2,gp,-1152 # 19380 <cur.0>
   10958:	00093703          	ld	a4,0(s2)
   1095c:	b8818993          	addi	s3,gp,-1144 # 19388 <end.1>
   10960:	0009b803          	ld	a6,0(s3)
   10964:	40e007b3          	neg	a5,a4
   10968:	8fe5                	and	a5,a5,s1
   1096a:	97ba                	add	a5,a5,a4
   1096c:	00f93023          	sd	a5,0(s2)
   10970:	40f80733          	sub	a4,a6,a5
   10974:	12877b63          	bgeu	a4,s0,10aaa <__simple_malloc+0x192>
   10978:	b0018313          	addi	t1,gp,-1280 # 19300 <__libc>
   1097c:	03033683          	ld	a3,48(t1)
   10980:	fff68593          	addi	a1,a3,-1
   10984:	40d00e33          	neg	t3,a3
   10988:	cbbd                	beqz	a5,109fe <__simple_malloc+0xe6>
   1098a:	b7818e93          	addi	t4,gp,-1160 # 19378 <brk.2>
   1098e:	000eb603          	ld	a2,0(t4)
   10992:	1cc80363          	beq	a6,a2,10b58 <__simple_malloc+0x240>
   10996:	95a2                	add	a1,a1,s0
   10998:	01c5f5b3          	and	a1,a1,t3
   1099c:	40858733          	sub	a4,a1,s0
   109a0:	0035d793          	srli	a5,a1,0x3
   109a4:	02e7f363          	bgeu	a5,a4,109ca <__simple_malloc+0xb2>
   109a8:	b9418613          	addi	a2,gp,-1132 # 19394 <mmap_step.3>
   109ac:	4218                	lw	a4,0(a2)
   109ae:	0009b783          	ld	a5,0(s3)
   109b2:	00093803          	ld	a6,0(s2)
   109b6:	0017551b          	srliw	a0,a4,0x1
   109ba:	00a696b3          	sll	a3,a3,a0
   109be:	40868533          	sub	a0,a3,s0
   109c2:	410787b3          	sub	a5,a5,a6
   109c6:	10a7e263          	bltu	a5,a0,10aca <__simple_malloc+0x1b2>
   109ca:	4781                	li	a5,0
   109cc:	577d                	li	a4,-1
   109ce:	02200693          	li	a3,34
   109d2:	460d                	li	a2,3
   109d4:	4501                	li	a0,0
   109d6:	2fe010ef          	jal	ra,11cd4 <__mmap>
   109da:	57fd                	li	a5,-1
   109dc:	84aa                	mv	s1,a0
   109de:	14f50063          	beq	a0,a5,10b1e <__simple_malloc+0x206>
   109e2:	b9018513          	addi	a0,gp,-1136 # 19390 <lock>
   109e6:	154030ef          	jal	ra,13b3a <__unlock>
   109ea:	60a6                	ld	ra,72(sp)
   109ec:	6406                	ld	s0,64(sp)
   109ee:	7942                	ld	s2,48(sp)
   109f0:	79a2                	ld	s3,40(sp)
   109f2:	8526                	mv	a0,s1
   109f4:	74e2                	ld	s1,56(sp)
   109f6:	6161                	addi	sp,sp,80
   109f8:	8082                	ret
   109fa:	4405                	li	s0,1
   109fc:	bf05                	j	1092c <__simple_malloc+0x14>
   109fe:	0d600893          	li	a7,214
   10a02:	4501                	li	a0,0
   10a04:	00000073          	ecall
   10a08:	03033683          	ld	a3,48(t1)
   10a0c:	40a00633          	neg	a2,a0
   10a10:	b7818e93          	addi	t4,gp,-1160 # 19378 <brk.2>
   10a14:	fff68893          	addi	a7,a3,-1
   10a18:	01167633          	and	a2,a2,a7
   10a1c:	962a                	add	a2,a2,a0
   10a1e:	00ceb023          	sd	a2,0(t4)
   10a22:	00c9b023          	sd	a2,0(s3)
   10a26:	00c93023          	sd	a2,0(s2)
   10a2a:	41058733          	sub	a4,a1,a6
   10a2e:	9722                	add	a4,a4,s0
   10a30:	973e                	add	a4,a4,a5
   10a32:	01c77733          	and	a4,a4,t3
   10a36:	fff64793          	not	a5,a2
   10a3a:	0cf77163          	bgeu	a4,a5,10afc <__simple_malloc+0x1e4>
   10a3e:	00833683          	ld	a3,8(t1)
   10a42:	008005b7          	lui	a1,0x800
   10a46:	00c70533          	add	a0,a4,a2
   10a4a:	87b6                	mv	a5,a3
   10a4c:	0cb6ef63          	bltu	a3,a1,10b2a <__simple_malloc+0x212>
   10a50:	ff8005b7          	lui	a1,0xff800
   10a54:	97ae                	add	a5,a5,a1
   10a56:	00a7f463          	bgeu	a5,a0,10a5e <__simple_malloc+0x146>
   10a5a:	02d66863          	bltu	a2,a3,10a8a <__simple_malloc+0x172>
   10a5e:	0834                	addi	a3,sp,24
   10a60:	008005b7          	lui	a1,0x800
   10a64:	87b6                	mv	a5,a3
   10a66:	0cb6e563          	bltu	a3,a1,10b30 <__simple_malloc+0x218>
   10a6a:	ff8005b7          	lui	a1,0xff800
   10a6e:	97ae                	add	a5,a5,a1
   10a70:	00a7f463          	bgeu	a5,a0,10a78 <__simple_malloc+0x160>
   10a74:	00d66b63          	bltu	a2,a3,10a8a <__simple_malloc+0x172>
   10a78:	0d600893          	li	a7,214
   10a7c:	00000073          	ecall
   10a80:	000eb783          	ld	a5,0(t4)
   10a84:	97ba                	add	a5,a5,a4
   10a86:	00f50963          	beq	a0,a5,10a98 <__simple_malloc+0x180>
   10a8a:	03033683          	ld	a3,48(t1)
   10a8e:	fff68593          	addi	a1,a3,-1
   10a92:	40d00e33          	neg	t3,a3
   10a96:	b701                	j	10996 <__simple_malloc+0x7e>
   10a98:	0009b683          	ld	a3,0(s3)
   10a9c:	00093783          	ld	a5,0(s2)
   10aa0:	9736                	add	a4,a4,a3
   10aa2:	00e9b023          	sd	a4,0(s3)
   10aa6:	00eeb023          	sd	a4,0(t4)
   10aaa:	84be                	mv	s1,a5
   10aac:	97a2                	add	a5,a5,s0
   10aae:	b9018513          	addi	a0,gp,-1136 # 19390 <lock>
   10ab2:	00f93023          	sd	a5,0(s2)
   10ab6:	084030ef          	jal	ra,13b3a <__unlock>
   10aba:	60a6                	ld	ra,72(sp)
   10abc:	6406                	ld	s0,64(sp)
   10abe:	7942                	ld	s2,48(sp)
   10ac0:	79a2                	ld	s3,40(sp)
   10ac2:	8526                	mv	a0,s1
   10ac4:	74e2                	ld	s1,56(sp)
   10ac6:	6161                	addi	sp,sp,80
   10ac8:	8082                	ret
   10aca:	00d5f663          	bgeu	a1,a3,10ad6 <__simple_malloc+0x1be>
   10ace:	47ad                	li	a5,11
   10ad0:	85b6                	mv	a1,a3
   10ad2:	06e7f263          	bgeu	a5,a4,10b36 <__simple_malloc+0x21e>
   10ad6:	4781                	li	a5,0
   10ad8:	577d                	li	a4,-1
   10ada:	02200693          	li	a3,34
   10ade:	460d                	li	a2,3
   10ae0:	4501                	li	a0,0
   10ae2:	e42e                	sd	a1,8(sp)
   10ae4:	1f0010ef          	jal	ra,11cd4 <__mmap>
   10ae8:	57fd                	li	a5,-1
   10aea:	65a2                	ld	a1,8(sp)
   10aec:	84aa                	mv	s1,a0
   10aee:	02f50863          	beq	a0,a5,10b1e <__simple_malloc+0x206>
   10af2:	95a6                	add	a1,a1,s1
   10af4:	87a6                	mv	a5,s1
   10af6:	00b9b023          	sd	a1,0(s3)
   10afa:	bf4d                	j	10aac <__simple_malloc+0x194>
   10afc:	40d00e33          	neg	t3,a3
   10b00:	85c6                	mv	a1,a7
   10b02:	bd51                	j	10996 <__simple_malloc+0x7e>
   10b04:	29a030ef          	jal	ra,13d9e <__errno_location>
   10b08:	60a6                	ld	ra,72(sp)
   10b0a:	6406                	ld	s0,64(sp)
   10b0c:	47b1                	li	a5,12
   10b0e:	c11c                	sw	a5,0(a0)
   10b10:	4481                	li	s1,0
   10b12:	7942                	ld	s2,48(sp)
   10b14:	79a2                	ld	s3,40(sp)
   10b16:	8526                	mv	a0,s1
   10b18:	74e2                	ld	s1,56(sp)
   10b1a:	6161                	addi	sp,sp,80
   10b1c:	8082                	ret
   10b1e:	b9018513          	addi	a0,gp,-1136 # 19390 <lock>
   10b22:	018030ef          	jal	ra,13b3a <__unlock>
   10b26:	4481                	li	s1,0
   10b28:	b5c9                	j	109ea <__simple_malloc+0xd2>
   10b2a:	008007b7          	lui	a5,0x800
   10b2e:	b70d                	j	10a50 <__simple_malloc+0x138>
   10b30:	008007b7          	lui	a5,0x800
   10b34:	bf1d                	j	10a6a <__simple_malloc+0x152>
   10b36:	2705                	addiw	a4,a4,1
   10b38:	c218                	sw	a4,0(a2)
   10b3a:	bf71                	j	10ad6 <__simple_malloc+0x1be>
   10b3c:	4481                	li	s1,0
   10b3e:	b539                	j	1094c <__simple_malloc+0x34>
   10b40:	4489                	li	s1,2
   10b42:	14fd                	addi	s1,s1,-1
   10b44:	b521                	j	1094c <__simple_malloc+0x34>
   10b46:	4491                	li	s1,4
   10b48:	14fd                	addi	s1,s1,-1
   10b4a:	b509                	j	1094c <__simple_malloc+0x34>
   10b4c:	44a1                	li	s1,8
   10b4e:	14fd                	addi	s1,s1,-1
   10b50:	bbf5                	j	1094c <__simple_malloc+0x34>
   10b52:	44c1                	li	s1,16
   10b54:	14fd                	addi	s1,s1,-1
   10b56:	bbdd                	j	1094c <__simple_malloc+0x34>
   10b58:	88ae                	mv	a7,a1
   10b5a:	bdc1                	j	10a2a <__simple_malloc+0x112>

0000000000010b5c <__libc_malloc>:
   10b5c:	6530006f          	j	119ae <__libc_malloc_impl>

0000000000010b60 <malloc>:
   10b60:	64f0006f          	j	119ae <__libc_malloc_impl>

0000000000010b64 <queue>:
   10b64:	659c                	ld	a5,8(a1)
   10b66:	c781                	beqz	a5,10b6e <queue+0xa>
   10b68:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b6c:	9002                	ebreak
   10b6e:	619c                	ld	a5,0(a1)
   10b70:	ffe5                	bnez	a5,10b68 <queue+0x4>
   10b72:	611c                	ld	a5,0(a0)
   10b74:	cb81                	beqz	a5,10b84 <queue+0x20>
   10b76:	e59c                	sd	a5,8(a1)
   10b78:	639c                	ld	a5,0(a5)
   10b7a:	e19c                	sd	a5,0(a1)
   10b7c:	e78c                	sd	a1,8(a5)
   10b7e:	659c                	ld	a5,8(a1)
   10b80:	e38c                	sd	a1,0(a5)
   10b82:	8082                	ret
   10b84:	e58c                	sd	a1,8(a1)
   10b86:	e18c                	sd	a1,0(a1)
   10b88:	e10c                	sd	a1,0(a0)
   10b8a:	8082                	ret

0000000000010b8c <get_meta>:
   10b8c:	00f57793          	andi	a5,a0,15
   10b90:	c781                	beqz	a5,10b98 <get_meta+0xc>
   10b92:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b96:	9002                	ebreak
   10b98:	ffd54683          	lbu	a3,-3(a0)
   10b9c:	ffc54783          	lbu	a5,-4(a0)
   10ba0:	ffe55703          	lhu	a4,-2(a0)
   10ba4:	01f6f593          	andi	a1,a3,31
   10ba8:	8afd                	andi	a3,a3,31
   10baa:	c799                	beqz	a5,10bb8 <get_meta+0x2c>
   10bac:	f37d                	bnez	a4,10b92 <get_meta+0x6>
   10bae:	ff852703          	lw	a4,-8(a0)
   10bb2:	67c1                	lui	a5,0x10
   10bb4:	fcf74fe3          	blt	a4,a5,10b92 <get_meta+0x6>
   10bb8:	0047179b          	slliw	a5,a4,0x4
   10bbc:	8d1d                	sub	a0,a0,a5
   10bbe:	ff050793          	addi	a5,a0,-16
   10bc2:	6388                	ld	a0,0(a5)
   10bc4:	6910                	ld	a2,16(a0)
   10bc6:	fcf616e3          	bne	a2,a5,10b92 <get_meta+0x6>
   10bca:	711c                	ld	a5,32(a0)
   10bcc:	01f7f613          	andi	a2,a5,31
   10bd0:	fcd641e3          	blt	a2,a3,10b92 <get_meta+0x6>
   10bd4:	4d10                	lw	a2,24(a0)
   10bd6:	00d6563b          	srlw	a2,a2,a3
   10bda:	8a05                	andi	a2,a2,1
   10bdc:	fa5d                	bnez	a2,10b92 <get_meta+0x6>
   10bde:	4d50                	lw	a2,28(a0)
   10be0:	00d656bb          	srlw	a3,a2,a3
   10be4:	8a85                	andi	a3,a3,1
   10be6:	f6d5                	bnez	a3,10b92 <get_meta+0x6>
   10be8:	76fd                	lui	a3,0xfffff
   10bea:	8ee9                	and	a3,a3,a0
   10bec:	6290                	ld	a2,0(a3)
   10bee:	00008697          	auipc	a3,0x8
   10bf2:	7aa6b683          	ld	a3,1962(a3) # 19398 <__malloc_context>
   10bf6:	f8d61ee3          	bne	a2,a3,10b92 <get_meta+0x6>
   10bfa:	0067d693          	srli	a3,a5,0x6
   10bfe:	03f6f693          	andi	a3,a3,63
   10c02:	02f00613          	li	a2,47
   10c06:	02d66a63          	bltu	a2,a3,10c3a <get_meta+0xae>
   10c0a:	0686                	slli	a3,a3,0x1
   10c0c:	00006617          	auipc	a2,0x6
   10c10:	a6c60613          	addi	a2,a2,-1428 # 16678 <__malloc_size_classes>
   10c14:	96b2                	add	a3,a3,a2
   10c16:	0006d683          	lhu	a3,0(a3)
   10c1a:	02b685bb          	mulw	a1,a3,a1
   10c1e:	f6b74ae3          	blt	a4,a1,10b92 <get_meta+0x6>
   10c22:	9ead                	addw	a3,a3,a1
   10c24:	f6d757e3          	bge	a4,a3,10b92 <get_meta+0x6>
   10c28:	76fd                	lui	a3,0xfffff
   10c2a:	8efd                	and	a3,a3,a5
   10c2c:	c691                	beqz	a3,10c38 <get_meta+0xac>
   10c2e:	83b1                	srli	a5,a5,0xc
   10c30:	07a2                	slli	a5,a5,0x8
   10c32:	17fd                	addi	a5,a5,-1
   10c34:	f4e7efe3          	bltu	a5,a4,10b92 <get_meta+0x6>
   10c38:	8082                	ret
   10c3a:	6685                	lui	a3,0x1
   10c3c:	fc068693          	addi	a3,a3,-64 # fc0 <exit-0xf160>
   10c40:	00d7f633          	and	a2,a5,a3
   10c44:	f4d617e3          	bne	a2,a3,10b92 <get_meta+0x6>
   10c48:	b7c5                	j	10c28 <get_meta+0x9c>

0000000000010c4a <get_stride>:
   10c4a:	7108                	ld	a0,32(a0)
   10c4c:	01f57793          	andi	a5,a0,31
   10c50:	eb81                	bnez	a5,10c60 <get_stride+0x16>
   10c52:	77fd                	lui	a5,0xfffff
   10c54:	8fe9                	and	a5,a5,a0
   10c56:	c789                	beqz	a5,10c60 <get_stride+0x16>
   10c58:	8131                	srli	a0,a0,0xc
   10c5a:	0532                	slli	a0,a0,0xc
   10c5c:	1541                	addi	a0,a0,-16
   10c5e:	8082                	ret
   10c60:	8115                	srli	a0,a0,0x5
   10c62:	07e57513          	andi	a0,a0,126
   10c66:	00006797          	auipc	a5,0x6
   10c6a:	a1278793          	addi	a5,a5,-1518 # 16678 <__malloc_size_classes>
   10c6e:	97aa                	add	a5,a5,a0
   10c70:	0007d503          	lhu	a0,0(a5)
   10c74:	0045151b          	slliw	a0,a0,0x4
   10c78:	8082                	ret

0000000000010c7a <nontrivial_free>:
   10c7a:	7159                	addi	sp,sp,-112
   10c7c:	fc56                	sd	s5,56(sp)
   10c7e:	01c52a83          	lw	s5,28(a0)
   10c82:	4d1c                	lw	a5,24(a0)
   10c84:	e8ca                	sd	s2,80(sp)
   10c86:	02053903          	ld	s2,32(a0)
   10c8a:	00faeab3          	or	s5,s5,a5
   10c8e:	e4ce                	sd	s3,72(sp)
   10c90:	4789                	li	a5,2
   10c92:	4985                	li	s3,1
   10c94:	eca6                	sd	s1,88(sp)
   10c96:	00b999bb          	sllw	s3,s3,a1
   10c9a:	00695493          	srli	s1,s2,0x6
   10c9e:	012797bb          	sllw	a5,a5,s2
   10ca2:	f0a2                	sd	s0,96(sp)
   10ca4:	f45e                	sd	s7,40(sp)
   10ca6:	f486                	sd	ra,104(sp)
   10ca8:	03f4fb93          	andi	s7,s1,63
   10cac:	e0d2                	sd	s4,64(sp)
   10cae:	f85a                	sd	s6,48(sp)
   10cb0:	0159873b          	addw	a4,s3,s5
   10cb4:	37fd                	addiw	a5,a5,-1
   10cb6:	842a                	mv	s0,a0
   10cb8:	84de                	mv	s1,s7
   10cba:	1ef71f63          	bne	a4,a5,10eb8 <nontrivial_free+0x23e>
   10cbe:	02097793          	andi	a5,s2,32
   10cc2:	1e078b63          	beqz	a5,10eb8 <nontrivial_free+0x23e>
   10cc6:	02f00793          	li	a5,47
   10cca:	00853a03          	ld	s4,8(a0)
   10cce:	1b77c863          	blt	a5,s7,10e7e <nontrivial_free+0x204>
   10cd2:	f79ff0ef          	jal	ra,10c4a <get_stride>
   10cd6:	001b9713          	slli	a4,s7,0x1
   10cda:	00006797          	auipc	a5,0x6
   10cde:	99e78793          	addi	a5,a5,-1634 # 16678 <__malloc_size_classes>
   10ce2:	97ba                	add	a5,a5,a4
   10ce4:	0007d783          	lhu	a5,0(a5)
   10ce8:	0047979b          	slliw	a5,a5,0x4
   10cec:	18f56963          	bltu	a0,a5,10e7e <nontrivial_free+0x204>
   10cf0:	77fd                	lui	a5,0xfffff
   10cf2:	01f97b13          	andi	s6,s2,31
   10cf6:	00f97933          	and	s2,s2,a5
   10cfa:	18090263          	beqz	s2,10e7e <nontrivial_free+0x204>
   10cfe:	19441063          	bne	s0,s4,10e7e <nontrivial_free+0x204>
   10d02:	3be5                	addiw	s7,s7,-7
   10d04:	47fd                	li	a5,31
   10d06:	0377ee63          	bltu	a5,s7,10d42 <nontrivial_free+0xc8>
   10d0a:	00008717          	auipc	a4,0x8
   10d0e:	68e70713          	addi	a4,a4,1678 # 19398 <__malloc_context>
   10d12:	ff94879b          	addiw	a5,s1,-7
   10d16:	97ba                	add	a5,a5,a4
   10d18:	3707c683          	lbu	a3,880(a5) # fffffffffffff370 <__BSS_END__+0xfffffffffffe5668>
   10d1c:	06300793          	li	a5,99
   10d20:	02d7f163          	bgeu	a5,a3,10d42 <nontrivial_free+0xc8>
   10d24:	03a48693          	addi	a3,s1,58 # 103a <exit-0xf0e6>
   10d28:	068e                	slli	a3,a3,0x3
   10d2a:	9736                	add	a4,a4,a3
   10d2c:	001b079b          	addiw	a5,s6,1
   10d30:	46a5                	li	a3,9
   10d32:	02d786b3          	mul	a3,a5,a3
   10d36:	6318                	ld	a4,0(a4)
   10d38:	1cd76c63          	bltu	a4,a3,10f10 <nontrivial_free+0x296>
   10d3c:	474d                	li	a4,19
   10d3e:	1cf74963          	blt	a4,a5,10f10 <nontrivial_free+0x296>
   10d42:	04a9                	addi	s1,s1,10
   10d44:	00008717          	auipc	a4,0x8
   10d48:	65470713          	addi	a4,a4,1620 # 19398 <__malloc_context>
   10d4c:	00349793          	slli	a5,s1,0x3
   10d50:	97ba                	add	a5,a5,a4
   10d52:	6390                	ld	a2,0(a5)
   10d54:	13440e63          	beq	s0,s4,10e90 <nontrivial_free+0x216>
   10d58:	6014                	ld	a3,0(s0)
   10d5a:	0146b423          	sd	s4,8(a3)
   10d5e:	00da3023          	sd	a3,0(s4)
   10d62:	6394                	ld	a3,0(a5)
   10d64:	00d41463          	bne	s0,a3,10d6c <nontrivial_free+0xf2>
   10d68:	0147b023          	sd	s4,0(a5)
   10d6c:	00043423          	sd	zero,8(s0)
   10d70:	00043023          	sd	zero,0(s0)
   10d74:	04861a63          	bne	a2,s0,10dc8 <nontrivial_free+0x14e>
   10d78:	048e                	slli	s1,s1,0x3
   10d7a:	9726                	add	a4,a4,s1
   10d7c:	6318                	ld	a4,0(a4)
   10d7e:	c729                	beqz	a4,10dc8 <nontrivial_free+0x14e>
   10d80:	4f1c                	lw	a5,24(a4)
   10d82:	10079463          	bnez	a5,10e8a <nontrivial_free+0x210>
   10d86:	6b1c                	ld	a5,16(a4)
   10d88:	01c70813          	addi	a6,a4,28
   10d8c:	6794                	ld	a3,8(a5)
   10d8e:	4789                	li	a5,2
   10d90:	00d797bb          	sllw	a5,a5,a3
   10d94:	fff7861b          	addiw	a2,a5,-1
   10d98:	40f006bb          	negw	a3,a5
   10d9c:	4f5c                	lw	a5,28(a4)
   10d9e:	0007851b          	sext.w	a0,a5
   10da2:	88be                	mv	a7,a5
   10da4:	8ff5                	and	a5,a5,a3
   10da6:	2781                	sext.w	a5,a5
   10da8:	160825af          	lr.w.aqrl	a1,(a6)
   10dac:	00a59663          	bne	a1,a0,10db8 <nontrivial_free+0x13e>
   10db0:	1ef8232f          	sc.w.aqrl	t1,a5,(a6)
   10db4:	fe031ae3          	bnez	t1,10da8 <nontrivial_free+0x12e>
   10db8:	0005879b          	sext.w	a5,a1
   10dbc:	fef510e3          	bne	a0,a5,10d9c <nontrivial_free+0x122>
   10dc0:	011677b3          	and	a5,a2,a7
   10dc4:	2781                	sext.w	a5,a5
   10dc6:	cf1c                	sw	a5,24(a4)
   10dc8:	7014                	ld	a3,32(s0)
   10dca:	02f00793          	li	a5,47
   10dce:	0066d713          	srli	a4,a3,0x6
   10dd2:	03f77613          	andi	a2,a4,63
   10dd6:	8732                	mv	a4,a2
   10dd8:	02c7c063          	blt	a5,a2,10df8 <nontrivial_free+0x17e>
   10ddc:	03a60593          	addi	a1,a2,58
   10de0:	058e                	slli	a1,a1,0x3
   10de2:	00008797          	auipc	a5,0x8
   10de6:	5b678793          	addi	a5,a5,1462 # 19398 <__malloc_context>
   10dea:	97ae                	add	a5,a5,a1
   10dec:	638c                	ld	a1,0(a5)
   10dee:	01f6f513          	andi	a0,a3,31
   10df2:	2505                	addiw	a0,a0,1
   10df4:	8d89                	sub	a1,a1,a0
   10df6:	e38c                	sd	a1,0(a5)
   10df8:	77fd                	lui	a5,0xfffff
   10dfa:	8ff5                	and	a5,a5,a3
   10dfc:	01043903          	ld	s2,16(s0)
   10e00:	cfd9                	beqz	a5,10e9e <nontrivial_free+0x224>
   10e02:	00008697          	auipc	a3,0x8
   10e06:	59668693          	addi	a3,a3,1430 # 19398 <__malloc_context>
   10e0a:	3906c783          	lbu	a5,912(a3)
   10e0e:	0ff00593          	li	a1,255
   10e12:	08b79263          	bne	a5,a1,10e96 <nontrivial_free+0x21c>
   10e16:	87b6                	mv	a5,a3
   10e18:	bb818593          	addi	a1,gp,-1096 # 193b8 <__malloc_context+0x20>
   10e1c:	34078823          	sb	zero,848(a5) # fffffffffffff350 <__BSS_END__+0xfffffffffffe5648>
   10e20:	0785                	addi	a5,a5,1
   10e22:	feb79de3          	bne	a5,a1,10e1c <nontrivial_free+0x1a2>
   10e26:	4785                	li	a5,1
   10e28:	38f68823          	sb	a5,912(a3)
   10e2c:	3665                	addiw	a2,a2,-7
   10e2e:	45fd                	li	a1,31
   10e30:	00c5e663          	bltu	a1,a2,10e3c <nontrivial_free+0x1c2>
   10e34:	3765                	addiw	a4,a4,-7
   10e36:	96ba                	add	a3,a3,a4
   10e38:	34f68823          	sb	a5,848(a3)
   10e3c:	7004                	ld	s1,32(s0)
   10e3e:	80b1                	srli	s1,s1,0xc
   10e40:	04b2                	slli	s1,s1,0xc
   10e42:	00043023          	sd	zero,0(s0)
   10e46:	00043423          	sd	zero,8(s0)
   10e4a:	00043823          	sd	zero,16(s0)
   10e4e:	00043c23          	sd	zero,24(s0)
   10e52:	02043023          	sd	zero,32(s0)
   10e56:	85a2                	mv	a1,s0
   10e58:	ba818513          	addi	a0,gp,-1112 # 193a8 <__malloc_context+0x10>
   10e5c:	d09ff0ef          	jal	ra,10b64 <queue>
   10e60:	e04a                	sd	s2,0(sp)
   10e62:	e426                	sd	s1,8(sp)
   10e64:	70a6                	ld	ra,104(sp)
   10e66:	7406                	ld	s0,96(sp)
   10e68:	6502                	ld	a0,0(sp)
   10e6a:	65a2                	ld	a1,8(sp)
   10e6c:	64e6                	ld	s1,88(sp)
   10e6e:	6946                	ld	s2,80(sp)
   10e70:	69a6                	ld	s3,72(sp)
   10e72:	6a06                	ld	s4,64(sp)
   10e74:	7ae2                	ld	s5,56(sp)
   10e76:	7b42                	ld	s6,48(sp)
   10e78:	7ba2                	ld	s7,40(sp)
   10e7a:	6165                	addi	sp,sp,112
   10e7c:	8082                	ret
   10e7e:	f40a05e3          	beqz	s4,10dc8 <nontrivial_free+0x14e>
   10e82:	02f00793          	li	a5,47
   10e86:	ea97dee3          	bge	a5,s1,10d42 <nontrivial_free+0xc8>
   10e8a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10e8e:	9002                	ebreak
   10e90:	0007b023          	sd	zero,0(a5)
   10e94:	bde1                	j	10d6c <nontrivial_free+0xf2>
   10e96:	2785                	addiw	a5,a5,1
   10e98:	0ff7f793          	zext.b	a5,a5
   10e9c:	b771                	j	10e28 <nontrivial_free+0x1ae>
   10e9e:	854a                	mv	a0,s2
   10ea0:	cedff0ef          	jal	ra,10b8c <get_meta>
   10ea4:	ffd94583          	lbu	a1,-3(s2)
   10ea8:	00093023          	sd	zero,0(s2)
   10eac:	89fd                	andi	a1,a1,31
   10eae:	dcdff0ef          	jal	ra,10c7a <nontrivial_free>
   10eb2:	892a                	mv	s2,a0
   10eb4:	84ae                	mv	s1,a1
   10eb6:	b771                	j	10e42 <nontrivial_free+0x1c8>
   10eb8:	020a9763          	bnez	s5,10ee6 <nontrivial_free+0x26c>
   10ebc:	02f00793          	li	a5,47
   10ec0:	fc97c5e3          	blt	a5,s1,10e8a <nontrivial_free+0x210>
   10ec4:	00a48793          	addi	a5,s1,10
   10ec8:	00008517          	auipc	a0,0x8
   10ecc:	4d050513          	addi	a0,a0,1232 # 19398 <__malloc_context>
   10ed0:	078e                	slli	a5,a5,0x3
   10ed2:	97aa                	add	a5,a5,a0
   10ed4:	639c                	ld	a5,0(a5)
   10ed6:	00878863          	beq	a5,s0,10ee6 <nontrivial_free+0x26c>
   10eda:	04a9                	addi	s1,s1,10
   10edc:	048e                	slli	s1,s1,0x3
   10ede:	85a2                	mv	a1,s0
   10ee0:	9526                	add	a0,a0,s1
   10ee2:	c83ff0ef          	jal	ra,10b64 <queue>
   10ee6:	01c40613          	addi	a2,s0,28
   10eea:	4c5c                	lw	a5,28(s0)
   10eec:	0007869b          	sext.w	a3,a5
   10ef0:	00f9e7b3          	or	a5,s3,a5
   10ef4:	1606272f          	lr.w.aqrl	a4,(a2)
   10ef8:	00d71563          	bne	a4,a3,10f02 <nontrivial_free+0x288>
   10efc:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10f00:	f9f5                	bnez	a1,10ef4 <nontrivial_free+0x27a>
   10f02:	0007079b          	sext.w	a5,a4
   10f06:	fef692e3          	bne	a3,a5,10eea <nontrivial_free+0x270>
   10f0a:	e002                	sd	zero,0(sp)
   10f0c:	e402                	sd	zero,8(sp)
   10f0e:	bf99                	j	10e64 <nontrivial_free+0x1ea>
   10f10:	fa0a8ae3          	beqz	s5,10ec4 <nontrivial_free+0x24a>
   10f14:	bfc9                	j	10ee6 <nontrivial_free+0x26c>

0000000000010f16 <__libc_free>:
   10f16:	1a050263          	beqz	a0,110ba <__libc_free+0x1a4>
   10f1a:	7159                	addi	sp,sp,-112
   10f1c:	eca6                	sd	s1,88(sp)
   10f1e:	84aa                	mv	s1,a0
   10f20:	f486                	sd	ra,104(sp)
   10f22:	f0a2                	sd	s0,96(sp)
   10f24:	e8ca                	sd	s2,80(sp)
   10f26:	e4ce                	sd	s3,72(sp)
   10f28:	e0d2                	sd	s4,64(sp)
   10f2a:	fc56                	sd	s5,56(sp)
   10f2c:	f85a                	sd	s6,48(sp)
   10f2e:	f45e                	sd	s7,40(sp)
   10f30:	f062                	sd	s8,32(sp)
   10f32:	c5bff0ef          	jal	ra,10b8c <get_meta>
   10f36:	ffd4c903          	lbu	s2,-3(s1)
   10f3a:	842a                	mv	s0,a0
   10f3c:	d0fff0ef          	jal	ra,10c4a <get_stride>
   10f40:	01f97a93          	andi	s5,s2,31
   10f44:	89d6                	mv	s3,s5
   10f46:	02aa8ab3          	mul	s5,s5,a0
   10f4a:	01043a03          	ld	s4,16(s0)
   10f4e:	ffc50593          	addi	a1,a0,-4
   10f52:	00595913          	srli	s2,s2,0x5
   10f56:	0a41                	addi	s4,s4,16
   10f58:	4691                	li	a3,4
   10f5a:	874a                	mv	a4,s2
   10f5c:	9a56                	add	s4,s4,s5
   10f5e:	00ba07b3          	add	a5,s4,a1
   10f62:	0326f563          	bgeu	a3,s2,10f8c <__libc_free+0x76>
   10f66:	4715                	li	a4,5
   10f68:	00e90563          	beq	s2,a4,10f72 <__libc_free+0x5c>
   10f6c:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10f70:	9002                	ebreak
   10f72:	ffc7e703          	lwu	a4,-4(a5)
   10f76:	00e6e563          	bltu	a3,a4,10f80 <__libc_free+0x6a>
   10f7a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10f7e:	9002                	ebreak
   10f80:	ffb7c683          	lbu	a3,-5(a5)
   10f84:	c681                	beqz	a3,10f8c <__libc_free+0x76>
   10f86:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10f8a:	9002                	ebreak
   10f8c:	409786b3          	sub	a3,a5,s1
   10f90:	00e6f563          	bgeu	a3,a4,10f9a <__libc_free+0x84>
   10f94:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10f98:	9002                	ebreak
   10f9a:	40e78733          	sub	a4,a5,a4
   10f9e:	00074703          	lbu	a4,0(a4)
   10fa2:	c701                	beqz	a4,10faa <__libc_free+0x94>
   10fa4:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10fa8:	9002                	ebreak
   10faa:	0007c703          	lbu	a4,0(a5)
   10fae:	c701                	beqz	a4,10fb6 <__libc_free+0xa0>
   10fb0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10fb4:	9002                	ebreak
   10fb6:	7018                	ld	a4,32(s0)
   10fb8:	4b09                	li	s6,2
   10fba:	b0018b93          	addi	s7,gp,-1280 # 19300 <__libc>
   10fbe:	00eb1b3b          	sllw	s6,s6,a4
   10fc2:	577d                	li	a4,-1
   10fc4:	fee48ea3          	sb	a4,-3(s1)
   10fc8:	030bb703          	ld	a4,48(s7)
   10fcc:	fffa0693          	addi	a3,s4,-1
   10fd0:	4a85                	li	s5,1
   10fd2:	8fb5                	xor	a5,a5,a3
   10fd4:	fe049f23          	sh	zero,-2(s1)
   10fd8:	00171693          	slli	a3,a4,0x1
   10fdc:	013a9abb          	sllw	s5,s5,s3
   10fe0:	3b7d                	addiw	s6,s6,-1
   10fe2:	02d7ed63          	bltu	a5,a3,1101c <__libc_free+0x106>
   10fe6:	701c                	ld	a5,32(s0)
   10fe8:	8bfd                	andi	a5,a5,31
   10fea:	cb8d                	beqz	a5,1101c <__libc_free+0x106>
   10fec:	fff70793          	addi	a5,a4,-1
   10ff0:	414004b3          	neg	s1,s4
   10ff4:	8cfd                	and	s1,s1,a5
   10ff6:	8d85                	sub	a1,a1,s1
   10ff8:	40e00733          	neg	a4,a4
   10ffc:	8df9                	and	a1,a1,a4
   10ffe:	cd99                	beqz	a1,1101c <__libc_free+0x106>
   11000:	e42e                	sd	a1,8(sp)
   11002:	59d020ef          	jal	ra,13d9e <__errno_location>
   11006:	00052c03          	lw	s8,0(a0)
   1100a:	65a2                	ld	a1,8(sp)
   1100c:	892a                	mv	s2,a0
   1100e:	4621                	li	a2,8
   11010:	009a0533          	add	a0,s4,s1
   11014:	4a7000ef          	jal	ra,11cba <__madvise>
   11018:	01892023          	sw	s8,0(s2)
   1101c:	01c40613          	addi	a2,s0,28
   11020:	4c5c                	lw	a5,28(s0)
   11022:	4c18                	lw	a4,24(s0)
   11024:	0007869b          	sext.w	a3,a5
   11028:	8f5d                	or	a4,a4,a5
   1102a:	00eaf5b3          	and	a1,s5,a4
   1102e:	c581                	beqz	a1,11036 <__libc_free+0x120>
   11030:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11034:	9002                	ebreak
   11036:	c3b9                	beqz	a5,1107c <__libc_free+0x166>
   11038:	00ea873b          	addw	a4,s5,a4
   1103c:	05670063          	beq	a4,s6,1107c <__libc_free+0x166>
   11040:	003bc703          	lbu	a4,3(s7)
   11044:	00fa87bb          	addw	a5,s5,a5
   11048:	ef11                	bnez	a4,11064 <__libc_free+0x14e>
   1104a:	cc5c                	sw	a5,28(s0)
   1104c:	70a6                	ld	ra,104(sp)
   1104e:	7406                	ld	s0,96(sp)
   11050:	64e6                	ld	s1,88(sp)
   11052:	6946                	ld	s2,80(sp)
   11054:	69a6                	ld	s3,72(sp)
   11056:	6a06                	ld	s4,64(sp)
   11058:	7ae2                	ld	s5,56(sp)
   1105a:	7b42                	ld	s6,48(sp)
   1105c:	7ba2                	ld	s7,40(sp)
   1105e:	7c02                	ld	s8,32(sp)
   11060:	6165                	addi	sp,sp,112
   11062:	8082                	ret
   11064:	1606272f          	lr.w.aqrl	a4,(a2)
   11068:	00d71563          	bne	a4,a3,11072 <__libc_free+0x15c>
   1106c:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   11070:	f9f5                	bnez	a1,11064 <__libc_free+0x14e>
   11072:	0007079b          	sext.w	a5,a4
   11076:	fcf68be3          	beq	a3,a5,1104c <__libc_free+0x136>
   1107a:	b75d                	j	11020 <__libc_free+0x10a>
   1107c:	003bc783          	lbu	a5,3(s7)
   11080:	c789                	beqz	a5,1108a <__libc_free+0x174>
   11082:	f3818513          	addi	a0,gp,-200 # 19738 <__malloc_lock>
   11086:	1eb020ef          	jal	ra,13a70 <__lock>
   1108a:	8522                	mv	a0,s0
   1108c:	85ce                	mv	a1,s3
   1108e:	bedff0ef          	jal	ra,10c7a <nontrivial_free>
   11092:	842e                	mv	s0,a1
   11094:	e82a                	sd	a0,16(sp)
   11096:	f3818513          	addi	a0,gp,-200 # 19738 <__malloc_lock>
   1109a:	ec2e                	sd	a1,24(sp)
   1109c:	29f020ef          	jal	ra,13b3a <__unlock>
   110a0:	d455                	beqz	s0,1104c <__libc_free+0x136>
   110a2:	4fd020ef          	jal	ra,13d9e <__errno_location>
   110a6:	00052903          	lw	s2,0(a0)
   110aa:	84aa                	mv	s1,a0
   110ac:	6542                	ld	a0,16(sp)
   110ae:	85a2                	mv	a1,s0
   110b0:	4d5000ef          	jal	ra,11d84 <__munmap>
   110b4:	0124a023          	sw	s2,0(s1)
   110b8:	bf51                	j	1104c <__libc_free+0x136>
   110ba:	8082                	ret

00000000000110bc <queue>:
   110bc:	659c                	ld	a5,8(a1)
   110be:	c781                	beqz	a5,110c6 <queue+0xa>
   110c0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   110c4:	9002                	ebreak
   110c6:	619c                	ld	a5,0(a1)
   110c8:	ffe5                	bnez	a5,110c0 <queue+0x4>
   110ca:	611c                	ld	a5,0(a0)
   110cc:	cb81                	beqz	a5,110dc <queue+0x20>
   110ce:	e59c                	sd	a5,8(a1)
   110d0:	639c                	ld	a5,0(a5)
   110d2:	e19c                	sd	a5,0(a1)
   110d4:	e78c                	sd	a1,8(a5)
   110d6:	659c                	ld	a5,8(a1)
   110d8:	e38c                	sd	a1,0(a5)
   110da:	8082                	ret
   110dc:	e58c                	sd	a1,8(a1)
   110de:	e18c                	sd	a1,0(a1)
   110e0:	e10c                	sd	a1,0(a0)
   110e2:	8082                	ret

00000000000110e4 <get_stride>:
   110e4:	7108                	ld	a0,32(a0)
   110e6:	01f57793          	andi	a5,a0,31
   110ea:	eb81                	bnez	a5,110fa <get_stride+0x16>
   110ec:	77fd                	lui	a5,0xfffff
   110ee:	8fe9                	and	a5,a5,a0
   110f0:	c789                	beqz	a5,110fa <get_stride+0x16>
   110f2:	8131                	srli	a0,a0,0xc
   110f4:	0532                	slli	a0,a0,0xc
   110f6:	1541                	addi	a0,a0,-16
   110f8:	8082                	ret
   110fa:	8115                	srli	a0,a0,0x5
   110fc:	07e57513          	andi	a0,a0,126
   11100:	00005797          	auipc	a5,0x5
   11104:	57878793          	addi	a5,a5,1400 # 16678 <__malloc_size_classes>
   11108:	97aa                	add	a5,a5,a0
   1110a:	0007d503          	lhu	a0,0(a5)
   1110e:	0045151b          	slliw	a0,a0,0x4
   11112:	8082                	ret

0000000000011114 <enframe>:
   11114:	7179                	addi	sp,sp,-48
   11116:	f022                	sd	s0,32(sp)
   11118:	ec26                	sd	s1,24(sp)
   1111a:	8436                	mv	s0,a3
   1111c:	84b2                	mv	s1,a2
   1111e:	e84a                	sd	s2,16(sp)
   11120:	e44e                	sd	s3,8(sp)
   11122:	892e                	mv	s2,a1
   11124:	89aa                	mv	s3,a0
   11126:	f406                	sd	ra,40(sp)
   11128:	fbdff0ef          	jal	ra,110e4 <get_stride>
   1112c:	87aa                	mv	a5,a0
   1112e:	02f906b3          	mul	a3,s2,a5
   11132:	40950733          	sub	a4,a0,s1
   11136:	0109b503          	ld	a0,16(s3)
   1113a:	1771                	addi	a4,a4,-4
   1113c:	17f1                	addi	a5,a5,-4
   1113e:	0541                	addi	a0,a0,16
   11140:	00475613          	srli	a2,a4,0x4
   11144:	9536                	add	a0,a0,a3
   11146:	ffd54583          	lbu	a1,-3(a0)
   1114a:	97aa                	add	a5,a5,a0
   1114c:	0ff47693          	zext.b	a3,s0
   11150:	c591                	beqz	a1,1115c <enframe+0x48>
   11152:	ffe55683          	lhu	a3,-2(a0)
   11156:	2685                	addiw	a3,a3,1
   11158:	0ff6f693          	zext.b	a3,a3
   1115c:	ffc54583          	lbu	a1,-4(a0)
   11160:	c581                	beqz	a1,11168 <enframe+0x54>
   11162:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11166:	9002                	ebreak
   11168:	02d67263          	bgeu	a2,a3,1118c <enframe+0x78>
   1116c:	8315                	srli	a4,a4,0x5
   1116e:	8f51                	or	a4,a4,a2
   11170:	00275593          	srli	a1,a4,0x2
   11174:	8f4d                	or	a4,a4,a1
   11176:	00475593          	srli	a1,a4,0x4
   1117a:	8f4d                	or	a4,a4,a1
   1117c:	8ef9                	and	a3,a3,a4
   1117e:	2681                	sext.w	a3,a3
   11180:	00d67663          	bgeu	a2,a3,1118c <enframe+0x78>
   11184:	9e91                	subw	a3,a3,a2
   11186:	36fd                	addiw	a3,a3,-1
   11188:	fcd66de3          	bltu	a2,a3,11162 <enframe+0x4e>
   1118c:	ca99                	beqz	a3,111a2 <enframe+0x8e>
   1118e:	fed51f23          	sh	a3,-2(a0)
   11192:	5701                	li	a4,-32
   11194:	0046969b          	slliw	a3,a3,0x4
   11198:	fee50ea3          	sb	a4,-3(a0)
   1119c:	9536                	add	a0,a0,a3
   1119e:	fe050e23          	sb	zero,-4(a0)
   111a2:	0109b703          	ld	a4,16(s3)
   111a6:	ff250ea3          	sb	s2,-3(a0)
   111aa:	0741                	addi	a4,a4,16
   111ac:	40e50733          	sub	a4,a0,a4
   111b0:	8311                	srli	a4,a4,0x4
   111b2:	fee51f23          	sh	a4,-2(a0)
   111b6:	40a78733          	sub	a4,a5,a0
   111ba:	9f05                	subw	a4,a4,s1
   111bc:	cf11                	beqz	a4,111d8 <enframe+0xc4>
   111be:	40e006bb          	negw	a3,a4
   111c2:	96be                	add	a3,a3,a5
   111c4:	00068023          	sb	zero,0(a3)
   111c8:	4691                	li	a3,4
   111ca:	00e6d763          	bge	a3,a4,111d8 <enframe+0xc4>
   111ce:	fee7ae23          	sw	a4,-4(a5)
   111d2:	fe078da3          	sb	zero,-5(a5)
   111d6:	4715                	li	a4,5
   111d8:	ffd54783          	lbu	a5,-3(a0)
   111dc:	0057171b          	slliw	a4,a4,0x5
   111e0:	8bfd                	andi	a5,a5,31
   111e2:	9f3d                	addw	a4,a4,a5
   111e4:	fee50ea3          	sb	a4,-3(a0)
   111e8:	70a2                	ld	ra,40(sp)
   111ea:	7402                	ld	s0,32(sp)
   111ec:	64e2                	ld	s1,24(sp)
   111ee:	6942                	ld	s2,16(sp)
   111f0:	69a2                	ld	s3,8(sp)
   111f2:	6145                	addi	sp,sp,48
   111f4:	8082                	ret

00000000000111f6 <size_to_class>:
   111f6:	050d                	addi	a0,a0,3
   111f8:	8111                	srli	a0,a0,0x4
   111fa:	47a5                	li	a5,9
   111fc:	00a7e463          	bltu	a5,a0,11204 <size_to_class+0xe>
   11200:	2501                	sext.w	a0,a0
   11202:	8082                	ret
   11204:	00150693          	addi	a3,a0,1
   11208:	0016d79b          	srliw	a5,a3,0x1
   1120c:	0026d71b          	srliw	a4,a3,0x2
   11210:	8f5d                	or	a4,a4,a5
   11212:	0007079b          	sext.w	a5,a4
   11216:	0027571b          	srliw	a4,a4,0x2
   1121a:	8fd9                	or	a5,a5,a4
   1121c:	0007871b          	sext.w	a4,a5
   11220:	0047d79b          	srliw	a5,a5,0x4
   11224:	8f5d                	or	a4,a4,a5
   11226:	0007079b          	sext.w	a5,a4
   1122a:	0087571b          	srliw	a4,a4,0x8
   1122e:	8fd9                	or	a5,a5,a4
   11230:	0007871b          	sext.w	a4,a5
   11234:	0107d79b          	srliw	a5,a5,0x10
   11238:	8f5d                	or	a4,a4,a5
   1123a:	0007079b          	sext.w	a5,a4
   1123e:	fff7c793          	not	a5,a5
   11242:	2705                	addiw	a4,a4,1
   11244:	8ff9                	and	a5,a5,a4
   11246:	076be737          	lui	a4,0x76be
   1124a:	6297071b          	addiw	a4,a4,1577
   1124e:	02e787bb          	mulw	a5,a5,a4
   11252:	00005717          	auipc	a4,0x5
   11256:	48670713          	addi	a4,a4,1158 # 166d8 <debruijn32.0>
   1125a:	00005617          	auipc	a2,0x5
   1125e:	41e60613          	addi	a2,a2,1054 # 16678 <__malloc_size_classes>
   11262:	01b7d79b          	srliw	a5,a5,0x1b
   11266:	97ba                	add	a5,a5,a4
   11268:	0007c783          	lbu	a5,0(a5)
   1126c:	37fd                	addiw	a5,a5,-1
   1126e:	0027951b          	slliw	a0,a5,0x2
   11272:	0015071b          	addiw	a4,a0,1
   11276:	0706                	slli	a4,a4,0x1
   11278:	9732                	add	a4,a4,a2
   1127a:	00075703          	lhu	a4,0(a4)
   1127e:	00d77363          	bgeu	a4,a3,11284 <size_to_class+0x8e>
   11282:	2509                	addiw	a0,a0,2
   11284:	00151793          	slli	a5,a0,0x1
   11288:	963e                	add	a2,a2,a5
   1128a:	00065783          	lhu	a5,0(a2)
   1128e:	00d7f363          	bgeu	a5,a3,11294 <size_to_class+0x9e>
   11292:	2505                	addiw	a0,a0,1
   11294:	8082                	ret

0000000000011296 <rdlock>:
   11296:	b0318783          	lb	a5,-1277(gp) # 19303 <__libc+0x3>
   1129a:	c789                	beqz	a5,112a4 <rdlock+0xe>
   1129c:	f3818513          	addi	a0,gp,-200 # 19738 <__malloc_lock>
   112a0:	7d00206f          	j	13a70 <__lock>
   112a4:	8082                	ret

00000000000112a6 <step_seq>:
   112a6:	b9818713          	addi	a4,gp,-1128 # 19398 <__malloc_context>
   112aa:	39074783          	lbu	a5,912(a4)
   112ae:	0ff00693          	li	a3,255
   112b2:	00d79e63          	bne	a5,a3,112ce <step_seq+0x28>
   112b6:	87ba                	mv	a5,a4
   112b8:	bb818693          	addi	a3,gp,-1096 # 193b8 <__malloc_context+0x20>
   112bc:	34078823          	sb	zero,848(a5)
   112c0:	0785                	addi	a5,a5,1
   112c2:	fed79de3          	bne	a5,a3,112bc <step_seq+0x16>
   112c6:	4785                	li	a5,1
   112c8:	38f70823          	sb	a5,912(a4)
   112cc:	8082                	ret
   112ce:	2785                	addiw	a5,a5,1
   112d0:	0ff7f793          	zext.b	a5,a5
   112d4:	bfd5                	j	112c8 <step_seq+0x22>

00000000000112d6 <__malloc_atfork>:
   112d6:	00055363          	bgez	a0,112dc <__malloc_atfork+0x6>
   112da:	bf75                	j	11296 <rdlock>
   112dc:	c501                	beqz	a0,112e4 <__malloc_atfork+0xe>
   112de:	f201ac23          	sw	zero,-200(gp) # 19738 <__malloc_lock>
   112e2:	8082                	ret
   112e4:	f3818513          	addi	a0,gp,-200 # 19738 <__malloc_lock>
   112e8:	0530206f          	j	13b3a <__unlock>

00000000000112ec <__malloc_alloc_meta>:
   112ec:	7139                	addi	sp,sp,-64
   112ee:	f822                	sd	s0,48(sp)
   112f0:	b9818413          	addi	s0,gp,-1128 # 19398 <__malloc_context>
   112f4:	441c                	lw	a5,8(s0)
   112f6:	f04a                	sd	s2,32(sp)
   112f8:	fc06                	sd	ra,56(sp)
   112fa:	f426                	sd	s1,40(sp)
   112fc:	ec4e                	sd	s3,24(sp)
   112fe:	e852                	sd	s4,16(sp)
   11300:	b0018913          	addi	s2,gp,-1280 # 19300 <__libc>
   11304:	e78d                	bnez	a5,1132e <__malloc_alloc_meta+0x42>
   11306:	41c657b7          	lui	a5,0x41c65
   1130a:	00810993          	addi	s3,sp,8
   1130e:	e6d78793          	addi	a5,a5,-403 # 41c64e6d <__BSS_END__+0x41c4b165>
   11312:	02f987b3          	mul	a5,s3,a5
   11316:	4481                	li	s1,0
   11318:	4a65                	li	s4,25
   1131a:	e43e                	sd	a5,8(sp)
   1131c:	00893783          	ld	a5,8(s2)
   11320:	97a6                	add	a5,a5,s1
   11322:	6398                	ld	a4,0(a5)
   11324:	ef05                	bnez	a4,1135c <__malloc_alloc_meta+0x70>
   11326:	67a2                	ld	a5,8(sp)
   11328:	e01c                	sd	a5,0(s0)
   1132a:	4785                	li	a5,1
   1132c:	c41c                	sw	a5,8(s0)
   1132e:	01043983          	ld	s3,16(s0)
   11332:	03093483          	ld	s1,48(s2)
   11336:	0e098863          	beqz	s3,11426 <__malloc_alloc_meta+0x13a>
   1133a:	0089b783          	ld	a5,8(s3)
   1133e:	02f98963          	beq	s3,a5,11370 <__malloc_alloc_meta+0x84>
   11342:	0009b703          	ld	a4,0(s3)
   11346:	e71c                	sd	a5,8(a4)
   11348:	e398                	sd	a4,0(a5)
   1134a:	6818                	ld	a4,16(s0)
   1134c:	00e99363          	bne	s3,a4,11352 <__malloc_alloc_meta+0x66>
   11350:	e81c                	sd	a5,16(s0)
   11352:	0009b423          	sd	zero,8(s3)
   11356:	0009b023          	sd	zero,0(s3)
   1135a:	a069                	j	113e4 <__malloc_alloc_meta+0xf8>
   1135c:	01471863          	bne	a4,s4,1136c <__malloc_alloc_meta+0x80>
   11360:	678c                	ld	a1,8(a5)
   11362:	4621                	li	a2,8
   11364:	854e                	mv	a0,s3
   11366:	05a1                	addi	a1,a1,8
   11368:	1ba020ef          	jal	ra,13522 <memcpy>
   1136c:	04c1                	addi	s1,s1,16
   1136e:	b77d                	j	1131c <__malloc_alloc_meta+0x30>
   11370:	ba01b423          	sd	zero,-1112(gp) # 193a8 <__malloc_context+0x10>
   11374:	bff9                	j	11352 <__malloc_alloc_meta+0x66>
   11376:	0d600893          	li	a7,214
   1137a:	4501                	li	a0,0
   1137c:	00000073          	ecall
   11380:	40a007b3          	neg	a5,a0
   11384:	fff48713          	addi	a4,s1,-1
   11388:	8ff9                	and	a5,a5,a4
   1138a:	953e                	add	a0,a0,a5
   1138c:	00149913          	slli	s2,s1,0x1
   11390:	38a43c23          	sd	a0,920(s0)
   11394:	992a                	add	s2,s2,a0
   11396:	4785                	li	a5,1
   11398:	a84d                	j	1144a <__malloc_alloc_meta+0x15e>
   1139a:	cb99                	beqz	a5,113b0 <__malloc_alloc_meta+0xc4>
   1139c:	39843503          	ld	a0,920(s0)
   113a0:	4781                	li	a5,0
   113a2:	577d                	li	a4,-1
   113a4:	03200693          	li	a3,50
   113a8:	4601                	li	a2,0
   113aa:	85a6                	mv	a1,s1
   113ac:	129000ef          	jal	ra,11cd4 <__mmap>
   113b0:	39243c23          	sd	s2,920(s0)
   113b4:	00c4d793          	srli	a5,s1,0xc
   113b8:	40990933          	sub	s2,s2,s1
   113bc:	05243423          	sd	s2,72(s0)
   113c0:	f41c                	sd	a5,40(s0)
   113c2:	4a01                	li	s4,0
   113c4:	a871                	j	11460 <__malloc_alloc_meta+0x174>
   113c6:	0e0a0363          	beqz	s4,114ac <__malloc_alloc_meta+0x1c0>
   113ca:	460d                	li	a2,3
   113cc:	85a6                	mv	a1,s1
   113ce:	854a                	mv	a0,s2
   113d0:	183000ef          	jal	ra,11d52 <__mprotect>
   113d4:	cd61                	beqz	a0,114ac <__malloc_alloc_meta+0x1c0>
   113d6:	1c9020ef          	jal	ra,13d9e <__errno_location>
   113da:	4118                	lw	a4,0(a0)
   113dc:	02600793          	li	a5,38
   113e0:	0cf70663          	beq	a4,a5,114ac <__malloc_alloc_meta+0x1c0>
   113e4:	70e2                	ld	ra,56(sp)
   113e6:	7442                	ld	s0,48(sp)
   113e8:	74a2                	ld	s1,40(sp)
   113ea:	7902                	ld	s2,32(sp)
   113ec:	6a42                	ld	s4,16(sp)
   113ee:	854e                	mv	a0,s3
   113f0:	69e2                	ld	s3,24(sp)
   113f2:	6121                	addi	sp,sp,64
   113f4:	8082                	ret
   113f6:	0127b423          	sd	s2,8(a5)
   113fa:	601c                	ld	a5,0(s0)
   113fc:	05243023          	sd	s2,64(s0)
   11400:	0961                	addi	s2,s2,24
   11402:	fef93423          	sd	a5,-24(s2)
   11406:	06500793          	li	a5,101
   1140a:	fef92c23          	sw	a5,-8(s2)
   1140e:	f01c                	sd	a5,32(s0)
   11410:	01243c23          	sd	s2,24(s0)
   11414:	701c                	ld	a5,32(s0)
   11416:	01843983          	ld	s3,24(s0)
   1141a:	17fd                	addi	a5,a5,-1
   1141c:	f01c                	sd	a5,32(s0)
   1141e:	02898793          	addi	a5,s3,40
   11422:	ec1c                	sd	a5,24(s0)
   11424:	b73d                	j	11352 <__malloc_alloc_meta+0x66>
   11426:	701c                	ld	a5,32(s0)
   11428:	f7f5                	bnez	a5,11414 <__malloc_alloc_meta+0x128>
   1142a:	6785                	lui	a5,0x1
   1142c:	00f4f363          	bgeu	s1,a5,11432 <__malloc_alloc_meta+0x146>
   11430:	6485                	lui	s1,0x1
   11432:	741c                	ld	a5,40(s0)
   11434:	4a05                	li	s4,1
   11436:	e78d                	bnez	a5,11460 <__malloc_alloc_meta+0x174>
   11438:	39843903          	ld	s2,920(s0)
   1143c:	57fd                	li	a5,-1
   1143e:	02f90163          	beq	s2,a5,11460 <__malloc_alloc_meta+0x174>
   11442:	f2090ae3          	beqz	s2,11376 <__malloc_alloc_meta+0x8a>
   11446:	9926                	add	s2,s2,s1
   11448:	4781                	li	a5,0
   1144a:	0d600893          	li	a7,214
   1144e:	854a                	mv	a0,s2
   11450:	00000073          	ecall
   11454:	f4a903e3          	beq	s2,a0,1139a <__malloc_alloc_meta+0xae>
   11458:	57fd                	li	a5,-1
   1145a:	38f43c23          	sd	a5,920(s0)
   1145e:	4a05                	li	s4,1
   11460:	741c                	ld	a5,40(s0)
   11462:	ef95                	bnez	a5,1149e <__malloc_alloc_meta+0x1b2>
   11464:	781c                	ld	a5,48(s0)
   11466:	4909                	li	s2,2
   11468:	577d                	li	a4,-1
   1146a:	00f91933          	sll	s2,s2,a5
   1146e:	032485b3          	mul	a1,s1,s2
   11472:	4781                	li	a5,0
   11474:	02200693          	li	a3,34
   11478:	4601                	li	a2,0
   1147a:	4501                	li	a0,0
   1147c:	059000ef          	jal	ra,11cd4 <__mmap>
   11480:	57fd                	li	a5,-1
   11482:	f6f501e3          	beq	a0,a5,113e4 <__malloc_alloc_meta+0xf8>
   11486:	00c4d793          	srli	a5,s1,0xc
   1148a:	197d                	addi	s2,s2,-1
   1148c:	02f90933          	mul	s2,s2,a5
   11490:	781c                	ld	a5,48(s0)
   11492:	9526                	add	a0,a0,s1
   11494:	e428                	sd	a0,72(s0)
   11496:	0785                	addi	a5,a5,1
   11498:	f81c                	sd	a5,48(s0)
   1149a:	03243423          	sd	s2,40(s0)
   1149e:	04843903          	ld	s2,72(s0)
   114a2:	fff48793          	addi	a5,s1,-1 # fff <exit-0xf121>
   114a6:	00f977b3          	and	a5,s2,a5
   114aa:	df91                	beqz	a5,113c6 <__malloc_alloc_meta+0xda>
   114ac:	741c                	ld	a5,40(s0)
   114ae:	17fd                	addi	a5,a5,-1
   114b0:	f41c                	sd	a5,40(s0)
   114b2:	6785                	lui	a5,0x1
   114b4:	97ca                	add	a5,a5,s2
   114b6:	e43c                	sd	a5,72(s0)
   114b8:	603c                	ld	a5,64(s0)
   114ba:	ff95                	bnez	a5,113f6 <__malloc_alloc_meta+0x10a>
   114bc:	03243c23          	sd	s2,56(s0)
   114c0:	bf2d                	j	113fa <__malloc_alloc_meta+0x10e>

00000000000114c2 <alloc_slot>:
   114c2:	7119                	addi	sp,sp,-128
   114c4:	ecce                	sd	s3,88(sp)
   114c6:	00a50993          	addi	s3,a0,10
   114ca:	e8d2                	sd	s4,80(sp)
   114cc:	00399713          	slli	a4,s3,0x3
   114d0:	b9818a13          	addi	s4,gp,-1128 # 19398 <__malloc_context>
   114d4:	9752                	add	a4,a4,s4
   114d6:	631c                	ld	a5,0(a4)
   114d8:	f0ca                	sd	s2,96(sp)
   114da:	e0da                	sd	s6,64(sp)
   114dc:	fc86                	sd	ra,120(sp)
   114de:	f8a2                	sd	s0,112(sp)
   114e0:	f4a6                	sd	s1,104(sp)
   114e2:	e4d6                	sd	s5,72(sp)
   114e4:	fc5e                	sd	s7,56(sp)
   114e6:	f862                	sd	s8,48(sp)
   114e8:	f466                	sd	s9,40(sp)
   114ea:	f06a                	sd	s10,32(sp)
   114ec:	ec6e                	sd	s11,24(sp)
   114ee:	892a                	mv	s2,a0
   114f0:	8b2e                	mv	s6,a1
   114f2:	cb9d                	beqz	a5,11528 <alloc_slot+0x66>
   114f4:	4f94                	lw	a3,24(a5)
   114f6:	2e069363          	bnez	a3,117dc <alloc_slot+0x31a>
   114fa:	4fd0                	lw	a2,28(a5)
   114fc:	6794                	ld	a3,8(a5)
   114fe:	1c061263          	bnez	a2,116c2 <alloc_slot+0x200>
   11502:	1ad78d63          	beq	a5,a3,116bc <alloc_slot+0x1fa>
   11506:	6390                	ld	a2,0(a5)
   11508:	e614                	sd	a3,8(a2)
   1150a:	e290                	sd	a2,0(a3)
   1150c:	6310                	ld	a2,0(a4)
   1150e:	00c79363          	bne	a5,a2,11514 <alloc_slot+0x52>
   11512:	e314                	sd	a3,0(a4)
   11514:	0007b023          	sd	zero,0(a5) # 1000 <exit-0xf120>
   11518:	0007b423          	sd	zero,8(a5)
   1151c:	00399793          	slli	a5,s3,0x3
   11520:	97d2                	add	a5,a5,s4
   11522:	639c                	ld	a5,0(a5)
   11524:	1a079163          	bnez	a5,116c6 <alloc_slot+0x204>
   11528:	00005c97          	auipc	s9,0x5
   1152c:	150c8c93          	addi	s9,s9,336 # 16678 <__malloc_size_classes>
   11530:	00191793          	slli	a5,s2,0x1
   11534:	97e6                	add	a5,a5,s9
   11536:	0007dc03          	lhu	s8,0(a5)
   1153a:	db3ff0ef          	jal	ra,112ec <__malloc_alloc_meta>
   1153e:	84aa                	mv	s1,a0
   11540:	004c1c1b          	slliw	s8,s8,0x4
   11544:	557d                	li	a0,-1
   11546:	2c048663          	beqz	s1,11812 <alloc_slot+0x350>
   1154a:	03a90b93          	addi	s7,s2,58
   1154e:	003b9793          	slli	a5,s7,0x3
   11552:	97d2                	add	a5,a5,s4
   11554:	0007bd83          	ld	s11,0(a5)
   11558:	47a1                	li	a5,8
   1155a:	b301bd03          	ld	s10,-1232(gp) # 19330 <__libc+0x30>
   1155e:	2d27c963          	blt	a5,s2,11830 <alloc_slot+0x36e>
   11562:	468d                	li	a3,3
   11564:	02d906b3          	mul	a3,s2,a3
   11568:	00005717          	auipc	a4,0x5
   1156c:	19870713          	addi	a4,a4,408 # 16700 <small_cnt_tab>
   11570:	4781                	li	a5,0
   11572:	96ba                	add	a3,a3,a4
   11574:	0006c603          	lbu	a2,0(a3)
   11578:	0026161b          	slliw	a2,a2,0x2
   1157c:	00cdf963          	bgeu	s11,a2,1158e <alloc_slot+0xcc>
   11580:	0016c783          	lbu	a5,1(a3)
   11584:	0027979b          	slliw	a5,a5,0x2
   11588:	00fdb7b3          	sltu	a5,s11,a5
   1158c:	0785                	addi	a5,a5,1
   1158e:	468d                	li	a3,3
   11590:	02d906b3          	mul	a3,s2,a3
   11594:	9736                	add	a4,a4,a3
   11596:	973e                	add	a4,a4,a5
   11598:	00074403          	lbu	s0,0(a4)
   1159c:	4705                	li	a4,1
   1159e:	001d5793          	srli	a5,s10,0x1
   115a2:	00e41763          	bne	s0,a4,115b0 <alloc_slot+0xee>
   115a6:	010c0713          	addi	a4,s8,16
   115aa:	00e7e363          	bltu	a5,a4,115b0 <alloc_slot+0xee>
   115ae:	4409                	li	s0,2
   115b0:	03840ab3          	mul	s5,s0,s8
   115b4:	010a8713          	addi	a4,s5,16
   115b8:	38e7f663          	bgeu	a5,a4,11944 <alloc_slot+0x482>
   115bc:	ff99079b          	addiw	a5,s2,-7
   115c0:	477d                	li	a4,31
   115c2:	4c81                	li	s9,0
   115c4:	02f76a63          	bltu	a4,a5,115f8 <alloc_slot+0x136>
   115c8:	97d2                	add	a5,a5,s4
   115ca:	3707c703          	lbu	a4,880(a5)
   115ce:	3507c683          	lbu	a3,848(a5)
   115d2:	06300c93          	li	s9,99
   115d6:	00ecbcb3          	sltu	s9,s9,a4
   115da:	8636                	mv	a2,a3
   115dc:	ce91                	beqz	a3,115f8 <alloc_slot+0x136>
   115de:	390a4683          	lbu	a3,912(s4)
   115e2:	9e91                	subw	a3,a3,a2
   115e4:	4625                	li	a2,9
   115e6:	00d64963          	blt	a2,a3,115f8 <alloc_slot+0x136>
   115ea:	06200693          	li	a3,98
   115ee:	26e6ec63          	bltu	a3,a4,11866 <alloc_slot+0x3a4>
   115f2:	2705                	addiw	a4,a4,1
   115f4:	36e78823          	sb	a4,880(a5)
   115f8:	cafff0ef          	jal	ra,112a6 <step_seq>
   115fc:	00197793          	andi	a5,s2,1
   11600:	ef81                	bnez	a5,11618 <alloc_slot+0x156>
   11602:	47fd                	li	a5,31
   11604:	0127ca63          	blt	a5,s2,11618 <alloc_slot+0x156>
   11608:	0019079b          	addiw	a5,s2,1
   1160c:	03a78793          	addi	a5,a5,58
   11610:	078e                	slli	a5,a5,0x3
   11612:	97d2                	add	a5,a5,s4
   11614:	639c                	ld	a5,0(a5)
   11616:	9dbe                	add	s11,s11,a5
   11618:	0024179b          	slliw	a5,s0,0x2
   1161c:	00fdfd63          	bgeu	s11,a5,11636 <alloc_slot+0x174>
   11620:	000c9b63          	bnez	s9,11636 <alloc_slot+0x174>
   11624:	00397793          	andi	a5,s2,3
   11628:	4705                	li	a4,1
   1162a:	24e79163          	bne	a5,a4,1186c <alloc_slot+0x3aa>
   1162e:	003d1793          	slli	a5,s10,0x3
   11632:	2757e263          	bltu	a5,s5,11896 <alloc_slot+0x3d4>
   11636:	038407b3          	mul	a5,s0,s8
   1163a:	5ac1                	li	s5,-16
   1163c:	fffd0713          	addi	a4,s10,-1
   11640:	40fa8ab3          	sub	s5,s5,a5
   11644:	01078693          	addi	a3,a5,16
   11648:	00eafab3          	and	s5,s5,a4
   1164c:	9ab6                	add	s5,s5,a3
   1164e:	020c9a63          	bnez	s9,11682 <alloc_slot+0x1c0>
   11652:	479d                	li	a5,7
   11654:	0287c763          	blt	a5,s0,11682 <alloc_slot+0x1c0>
   11658:	57b1                	li	a5,-20
   1165a:	416787b3          	sub	a5,a5,s6
   1165e:	8ff9                	and	a5,a5,a4
   11660:	014b0693          	addi	a3,s6,20
   11664:	97b6                	add	a5,a5,a3
   11666:	010c0713          	addi	a4,s8,16
   1166a:	00e7ea63          	bltu	a5,a4,1167e <alloc_slot+0x1bc>
   1166e:	002d1713          	slli	a4,s10,0x2
   11672:	00e7e863          	bltu	a5,a4,11682 <alloc_slot+0x1c0>
   11676:	00141713          	slli	a4,s0,0x1
   1167a:	00edf463          	bgeu	s11,a4,11682 <alloc_slot+0x1c0>
   1167e:	8abe                	mv	s5,a5
   11680:	4405                	li	s0,1
   11682:	4781                	li	a5,0
   11684:	577d                	li	a4,-1
   11686:	02200693          	li	a3,34
   1168a:	460d                	li	a2,3
   1168c:	85d6                	mv	a1,s5
   1168e:	4501                	li	a0,0
   11690:	644000ef          	jal	ra,11cd4 <__mmap>
   11694:	57fd                	li	a5,-1
   11696:	20f51263          	bne	a0,a5,1189a <alloc_slot+0x3d8>
   1169a:	ba818513          	addi	a0,gp,-1112 # 193a8 <__malloc_context+0x10>
   1169e:	0004b023          	sd	zero,0(s1)
   116a2:	0004b423          	sd	zero,8(s1)
   116a6:	0004b823          	sd	zero,16(s1)
   116aa:	0004bc23          	sd	zero,24(s1)
   116ae:	0204b023          	sd	zero,32(s1)
   116b2:	85a6                	mv	a1,s1
   116b4:	a09ff0ef          	jal	ra,110bc <queue>
   116b8:	557d                	li	a0,-1
   116ba:	aaa1                	j	11812 <alloc_slot+0x350>
   116bc:	00073023          	sd	zero,0(a4)
   116c0:	bd91                	j	11514 <alloc_slot+0x52>
   116c2:	e314                	sd	a3,0(a4)
   116c4:	87b6                	mv	a5,a3
   116c6:	7390                	ld	a2,32(a5)
   116c8:	4709                	li	a4,2
   116ca:	4fd4                	lw	a3,28(a5)
   116cc:	00c7173b          	sllw	a4,a4,a2
   116d0:	377d                	addiw	a4,a4,-1
   116d2:	00d71b63          	bne	a4,a3,116e8 <alloc_slot+0x226>
   116d6:	02067613          	andi	a2,a2,32
   116da:	c619                	beqz	a2,116e8 <alloc_slot+0x226>
   116dc:	679c                	ld	a5,8(a5)
   116de:	00399713          	slli	a4,s3,0x3
   116e2:	9752                	add	a4,a4,s4
   116e4:	4fd4                	lw	a3,28(a5)
   116e6:	e31c                	sd	a5,0(a4)
   116e8:	6b8c                	ld	a1,16(a5)
   116ea:	4609                	li	a2,2
   116ec:	6588                	ld	a0,8(a1)
   116ee:	00a6163b          	sllw	a2,a2,a0
   116f2:	367d                	addiw	a2,a2,-1
   116f4:	8ef1                	and	a3,a3,a2
   116f6:	2681                	sext.w	a3,a3
   116f8:	01f57713          	andi	a4,a0,31
   116fc:	ea89                	bnez	a3,1170e <alloc_slot+0x24c>
   116fe:	6794                	ld	a3,8(a5)
   11700:	00d78c63          	beq	a5,a3,11718 <alloc_slot+0x256>
   11704:	00399793          	slli	a5,s3,0x3
   11708:	97d2                	add	a5,a5,s4
   1170a:	e394                	sd	a3,0(a5)
   1170c:	87b6                	mv	a5,a3
   1170e:	4f98                	lw	a4,24(a5)
   11710:	c725                	beqz	a4,11778 <alloc_slot+0x2b6>
   11712:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11716:	9002                	ebreak
   11718:	0027061b          	addiw	a2,a4,2
   1171c:	7298                	ld	a4,32(a3)
   1171e:	00005517          	auipc	a0,0x5
   11722:	f5a50513          	addi	a0,a0,-166 # 16678 <__malloc_size_classes>
   11726:	00575813          	srli	a6,a4,0x5
   1172a:	07e87813          	andi	a6,a6,126
   1172e:	9542                	add	a0,a0,a6
   11730:	00055503          	lhu	a0,0(a0)
   11734:	6805                	lui	a6,0x1
   11736:	0045131b          	slliw	t1,a0,0x4
   1173a:	026607bb          	mulw	a5,a2,t1
   1173e:	27c1                	addiw	a5,a5,16
   11740:	00f308bb          	addw	a7,t1,a5
   11744:	fff8851b          	addiw	a0,a7,-1
   11748:	8fa9                	xor	a5,a5,a0
   1174a:	2781                	sext.w	a5,a5
   1174c:	0307c363          	blt	a5,a6,11772 <alloc_slot+0x2b0>
   11750:	01f77793          	andi	a5,a4,31
   11754:	0017871b          	addiw	a4,a5,1
   11758:	87ba                	mv	a5,a4
   1175a:	00e65363          	bge	a2,a4,11760 <alloc_slot+0x29e>
   1175e:	87b2                	mv	a5,a2
   11760:	0085c703          	lbu	a4,8(a1) # ffffffffff800008 <__BSS_END__+0xffffffffff7e6300>
   11764:	37fd                	addiw	a5,a5,-1
   11766:	8bfd                	andi	a5,a5,31
   11768:	9b01                	andi	a4,a4,-32
   1176a:	8fd9                	or	a5,a5,a4
   1176c:	00f58423          	sb	a5,8(a1)
   11770:	bf71                	j	1170c <alloc_slot+0x24a>
   11772:	2605                	addiw	a2,a2,1
   11774:	87c6                	mv	a5,a7
   11776:	b7e9                	j	11740 <alloc_slot+0x27e>
   11778:	6b98                	ld	a4,16(a5)
   1177a:	01c78813          	addi	a6,a5,28
   1177e:	6714                	ld	a3,8(a4)
   11780:	4709                	li	a4,2
   11782:	00d7173b          	sllw	a4,a4,a3
   11786:	fff7069b          	addiw	a3,a4,-1
   1178a:	40e0063b          	negw	a2,a4
   1178e:	4fd8                	lw	a4,28(a5)
   11790:	0007051b          	sext.w	a0,a4
   11794:	88ba                	mv	a7,a4
   11796:	8f71                	and	a4,a4,a2
   11798:	2701                	sext.w	a4,a4
   1179a:	160825af          	lr.w.aqrl	a1,(a6)
   1179e:	00a59663          	bne	a1,a0,117aa <alloc_slot+0x2e8>
   117a2:	1ee8232f          	sc.w.aqrl	t1,a4,(a6)
   117a6:	fe031ae3          	bnez	t1,1179a <alloc_slot+0x2d8>
   117aa:	0005871b          	sext.w	a4,a1
   117ae:	fee510e3          	bne	a0,a4,1178e <alloc_slot+0x2cc>
   117b2:	0116f733          	and	a4,a3,a7
   117b6:	0007069b          	sext.w	a3,a4
   117ba:	cf94                	sw	a3,24(a5)
   117bc:	dab9                	beqz	a3,11712 <alloc_slot+0x250>
   117be:	7398                	ld	a4,32(a5)
   117c0:	467d                	li	a2,31
   117c2:	8319                	srli	a4,a4,0x6
   117c4:	03f77713          	andi	a4,a4,63
   117c8:	3765                	addiw	a4,a4,-7
   117ca:	00e66963          	bltu	a2,a4,117dc <alloc_slot+0x31a>
   117ce:	9752                	add	a4,a4,s4
   117d0:	37074603          	lbu	a2,880(a4)
   117d4:	c601                	beqz	a2,117dc <alloc_slot+0x31a>
   117d6:	367d                	addiw	a2,a2,-1
   117d8:	36c70823          	sb	a2,880(a4)
   117dc:	40d0063b          	negw	a2,a3
   117e0:	8e75                	and	a2,a2,a3
   117e2:	9e91                	subw	a3,a3,a2
   117e4:	0006071b          	sext.w	a4,a2
   117e8:	cf94                	sw	a3,24(a5)
   117ea:	d2070fe3          	beqz	a4,11528 <alloc_slot+0x66>
   117ee:	40e007bb          	negw	a5,a4
   117f2:	8f7d                	and	a4,a4,a5
   117f4:	076be7b7          	lui	a5,0x76be
   117f8:	6297879b          	addiw	a5,a5,1577
   117fc:	02f7073b          	mulw	a4,a4,a5
   11800:	00005797          	auipc	a5,0x5
   11804:	ed878793          	addi	a5,a5,-296 # 166d8 <debruijn32.0>
   11808:	01b7571b          	srliw	a4,a4,0x1b
   1180c:	97ba                	add	a5,a5,a4
   1180e:	0007c503          	lbu	a0,0(a5)
   11812:	70e6                	ld	ra,120(sp)
   11814:	7446                	ld	s0,112(sp)
   11816:	74a6                	ld	s1,104(sp)
   11818:	7906                	ld	s2,96(sp)
   1181a:	69e6                	ld	s3,88(sp)
   1181c:	6a46                	ld	s4,80(sp)
   1181e:	6aa6                	ld	s5,72(sp)
   11820:	6b06                	ld	s6,64(sp)
   11822:	7be2                	ld	s7,56(sp)
   11824:	7c42                	ld	s8,48(sp)
   11826:	7ca2                	ld	s9,40(sp)
   11828:	7d02                	ld	s10,32(sp)
   1182a:	6de2                	ld	s11,24(sp)
   1182c:	6109                	addi	sp,sp,128
   1182e:	8082                	ret
   11830:	00397713          	andi	a4,s2,3
   11834:	00005797          	auipc	a5,0x5
   11838:	ec478793          	addi	a5,a5,-316 # 166f8 <med_cnt_tab>
   1183c:	97ba                	add	a5,a5,a4
   1183e:	0007c403          	lbu	s0,0(a5)
   11842:	00147793          	andi	a5,s0,1
   11846:	e789                	bnez	a5,11850 <alloc_slot+0x38e>
   11848:	0024179b          	slliw	a5,s0,0x2
   1184c:	00fde563          	bltu	s11,a5,11856 <alloc_slot+0x394>
   11850:	001007b7          	lui	a5,0x100
   11854:	a021                	j	1185c <alloc_slot+0x39a>
   11856:	8405                	srai	s0,s0,0x1
   11858:	b7ed                	j	11842 <alloc_slot+0x380>
   1185a:	8405                	srai	s0,s0,0x1
   1185c:	03840733          	mul	a4,s0,s8
   11860:	fef77de3          	bgeu	a4,a5,1185a <alloc_slot+0x398>
   11864:	bb25                	j	1159c <alloc_slot+0xda>
   11866:	f9600713          	li	a4,-106
   1186a:	b369                	j	115f4 <alloc_slot+0x132>
   1186c:	4709                	li	a4,2
   1186e:	00e79863          	bne	a5,a4,1187e <alloc_slot+0x3bc>
   11872:	002d1793          	slli	a5,s10,0x2
   11876:	dd57f0e3          	bgeu	a5,s5,11636 <alloc_slot+0x174>
   1187a:	440d                	li	s0,3
   1187c:	bb6d                	j	11636 <alloc_slot+0x174>
   1187e:	da079ce3          	bnez	a5,11636 <alloc_slot+0x174>
   11882:	003d1793          	slli	a5,s10,0x3
   11886:	ff57eae3          	bltu	a5,s5,1187a <alloc_slot+0x3b8>
   1188a:	001d1793          	slli	a5,s10,0x1
   1188e:	db57f4e3          	bgeu	a5,s5,11636 <alloc_slot+0x174>
   11892:	4415                	li	s0,5
   11894:	b34d                	j	11636 <alloc_slot+0x174>
   11896:	4409                	li	s0,2
   11898:	bb79                	j	11636 <alloc_slot+0x174>
   1189a:	6785                	lui	a5,0x1
   1189c:	fff78693          	addi	a3,a5,-1 # fff <exit-0xf121>
   118a0:	17c1                	addi	a5,a5,-16
   118a2:	0387d7b3          	divu	a5,a5,s8
   118a6:	7098                	ld	a4,32(s1)
   118a8:	00cada93          	srli	s5,s5,0xc
   118ac:	0ab2                	slli	s5,s5,0xc
   118ae:	8f75                	and	a4,a4,a3
   118b0:	01576733          	or	a4,a4,s5
   118b4:	f098                	sd	a4,32(s1)
   118b6:	00ca2703          	lw	a4,12(s4)
   118ba:	2705                	addiw	a4,a4,1
   118bc:	00ea2623          	sw	a4,12(s4)
   118c0:	37fd                	addiw	a5,a5,-1
   118c2:	0087c463          	blt	a5,s0,118ca <alloc_slot+0x408>
   118c6:	fff4079b          	addiw	a5,s0,-1
   118ca:	873e                	mv	a4,a5
   118cc:	0007d363          	bgez	a5,118d2 <alloc_slot+0x410>
   118d0:	4701                	li	a4,0
   118d2:	0007079b          	sext.w	a5,a4
   118d6:	0b8e                	slli	s7,s7,0x3
   118d8:	9bd2                	add	s7,s7,s4
   118da:	000bb703          	ld	a4,0(s7)
   118de:	03f97913          	andi	s2,s2,63
   118e2:	091a                	slli	s2,s2,0x6
   118e4:	9722                	add	a4,a4,s0
   118e6:	00ebb023          	sd	a4,0(s7)
   118ea:	4709                	li	a4,2
   118ec:	00f716bb          	sllw	a3,a4,a5
   118f0:	36fd                	addiw	a3,a3,-1
   118f2:	cc94                	sw	a3,24(s1)
   118f4:	4c94                	lw	a3,24(s1)
   118f6:	347d                	addiw	s0,s0,-1
   118f8:	0087173b          	sllw	a4,a4,s0
   118fc:	9f15                	subw	a4,a4,a3
   118fe:	377d                	addiw	a4,a4,-1
   11900:	ccd8                	sw	a4,28(s1)
   11902:	00854703          	lbu	a4,8(a0)
   11906:	8bfd                	andi	a5,a5,31
   11908:	e888                	sd	a0,16(s1)
   1190a:	9b01                	andi	a4,a4,-32
   1190c:	8fd9                	or	a5,a5,a4
   1190e:	00f50423          	sb	a5,8(a0)
   11912:	0204d783          	lhu	a5,32(s1)
   11916:	887d                	andi	s0,s0,31
   11918:	777d                	lui	a4,0xfffff
   1191a:	02046413          	ori	s0,s0,32
   1191e:	8ff9                	and	a5,a5,a4
   11920:	00896933          	or	s2,s2,s0
   11924:	00f96933          	or	s2,s2,a5
   11928:	4c9c                	lw	a5,24(s1)
   1192a:	e104                	sd	s1,0(a0)
   1192c:	00399513          	slli	a0,s3,0x3
   11930:	37fd                	addiw	a5,a5,-1
   11932:	9552                	add	a0,a0,s4
   11934:	03249023          	sh	s2,32(s1)
   11938:	cc9c                	sw	a5,24(s1)
   1193a:	85a6                	mv	a1,s1
   1193c:	f80ff0ef          	jal	ra,110bc <queue>
   11940:	4501                	li	a0,0
   11942:	bdc1                	j	11812 <alloc_slot+0x350>
   11944:	00ca8593          	addi	a1,s5,12
   11948:	852e                	mv	a0,a1
   1194a:	e42e                	sd	a1,8(sp)
   1194c:	8abff0ef          	jal	ra,111f6 <size_to_class>
   11950:	65a2                	ld	a1,8(sp)
   11952:	8aaa                	mv	s5,a0
   11954:	b6fff0ef          	jal	ra,114c2 <alloc_slot>
   11958:	85aa                	mv	a1,a0
   1195a:	d40540e3          	bltz	a0,1169a <alloc_slot+0x1d8>
   1195e:	001a9793          	slli	a5,s5,0x1
   11962:	9cbe                	add	s9,s9,a5
   11964:	0aa9                	addi	s5,s5,10
   11966:	000cd603          	lhu	a2,0(s9)
   1196a:	0a8e                	slli	s5,s5,0x3
   1196c:	9ad2                	add	s5,s5,s4
   1196e:	00ca2683          	lw	a3,12(s4)
   11972:	000ab503          	ld	a0,0(s5)
   11976:	0046161b          	slliw	a2,a2,0x4
   1197a:	3671                	addiw	a2,a2,-4
   1197c:	f98ff0ef          	jal	ra,11114 <enframe>
   11980:	709c                	ld	a5,32(s1)
   11982:	00c50713          	addi	a4,a0,12
   11986:	17d2                	slli	a5,a5,0x34
   11988:	93d1                	srli	a5,a5,0x34
   1198a:	f09c                	sd	a5,32(s1)
   1198c:	ffd54783          	lbu	a5,-3(a0)
   11990:	8bfd                	andi	a5,a5,31
   11992:	fc07e793          	ori	a5,a5,-64
   11996:	fef50ea3          	sb	a5,-3(a0)
   1199a:	4781                	li	a5,0
   1199c:	00070023          	sb	zero,0(a4) # fffffffffffff000 <__BSS_END__+0xfffffffffffe52f8>
   119a0:	2785                	addiw	a5,a5,1
   119a2:	9762                	add	a4,a4,s8
   119a4:	fef45ce3          	bge	s0,a5,1199c <alloc_slot+0x4da>
   119a8:	fff4079b          	addiw	a5,s0,-1
   119ac:	b72d                	j	118d6 <alloc_slot+0x414>

00000000000119ae <__libc_malloc_impl>:
   119ae:	77f9                	lui	a5,0xffffe
   119b0:	7139                	addi	sp,sp,-64
   119b2:	17f5                	addi	a5,a5,-3
   119b4:	fc06                	sd	ra,56(sp)
   119b6:	f822                	sd	s0,48(sp)
   119b8:	f426                	sd	s1,40(sp)
   119ba:	f04a                	sd	s2,32(sp)
   119bc:	ec4e                	sd	s3,24(sp)
   119be:	8385                	srli	a5,a5,0x1
   119c0:	0ca7e163          	bltu	a5,a0,11a82 <__libc_malloc_impl+0xd4>
   119c4:	000207b7          	lui	a5,0x20
   119c8:	17ad                	addi	a5,a5,-21
   119ca:	892a                	mv	s2,a0
   119cc:	0ca7e763          	bltu	a5,a0,11a9a <__libc_malloc_impl+0xec>
   119d0:	827ff0ef          	jal	ra,111f6 <size_to_class>
   119d4:	84aa                	mv	s1,a0
   119d6:	8c1ff0ef          	jal	ra,11296 <rdlock>
   119da:	00a48793          	addi	a5,s1,10
   119de:	b9818993          	addi	s3,gp,-1128 # 19398 <__malloc_context>
   119e2:	078e                	slli	a5,a5,0x3
   119e4:	97ce                	add	a5,a5,s3
   119e6:	6380                	ld	s0,0(a5)
   119e8:	e02d                	bnez	s0,11a4a <__libc_malloc_impl+0x9c>
   119ea:	ffc4879b          	addiw	a5,s1,-4
   119ee:	46ed                	li	a3,27
   119f0:	4701                	li	a4,0
   119f2:	04f6ed63          	bltu	a3,a5,11a4c <__libc_malloc_impl+0x9e>
   119f6:	4799                	li	a5,6
   119f8:	04f48a63          	beq	s1,a5,11a4c <__libc_malloc_impl+0x9e>
   119fc:	0014f793          	andi	a5,s1,1
   11a00:	e7b1                	bnez	a5,11a4c <__libc_malloc_impl+0x9e>
   11a02:	03a48793          	addi	a5,s1,58
   11a06:	078e                	slli	a5,a5,0x3
   11a08:	97ce                	add	a5,a5,s3
   11a0a:	639c                	ld	a5,0(a5)
   11a0c:	e3a1                	bnez	a5,11a4c <__libc_malloc_impl+0x9e>
   11a0e:	0014e793          	ori	a5,s1,1
   11a12:	2781                	sext.w	a5,a5
   11a14:	03a78713          	addi	a4,a5,58 # 2003a <__BSS_END__+0x6332>
   11a18:	070e                	slli	a4,a4,0x3
   11a1a:	974e                	add	a4,a4,s3
   11a1c:	6314                	ld	a3,0(a4)
   11a1e:	00a78713          	addi	a4,a5,10
   11a22:	070e                	slli	a4,a4,0x3
   11a24:	974e                	add	a4,a4,s3
   11a26:	6318                	ld	a4,0(a4)
   11a28:	c709                	beqz	a4,11a32 <__libc_malloc_impl+0x84>
   11a2a:	4f10                	lw	a2,24(a4)
   11a2c:	e601                	bnez	a2,11a34 <__libc_malloc_impl+0x86>
   11a2e:	4f58                	lw	a4,28(a4)
   11a30:	e311                	bnez	a4,11a34 <__libc_malloc_impl+0x86>
   11a32:	068d                	addi	a3,a3,3
   11a34:	4731                	li	a4,12
   11a36:	00d76363          	bltu	a4,a3,11a3c <__libc_malloc_impl+0x8e>
   11a3a:	84be                	mv	s1,a5
   11a3c:	00a48793          	addi	a5,s1,10
   11a40:	078e                	slli	a5,a5,0x3
   11a42:	97ce                	add	a5,a5,s3
   11a44:	6380                	ld	s0,0(a5)
   11a46:	4701                	li	a4,0
   11a48:	c011                	beqz	s0,11a4c <__libc_malloc_impl+0x9e>
   11a4a:	4c18                	lw	a4,24(s0)
   11a4c:	40e007bb          	negw	a5,a4
   11a50:	8ff9                	and	a5,a5,a4
   11a52:	2781                	sext.w	a5,a5
   11a54:	0c078c63          	beqz	a5,11b2c <__libc_malloc_impl+0x17e>
   11a58:	9f1d                	subw	a4,a4,a5
   11a5a:	cc18                	sw	a4,24(s0)
   11a5c:	40f0073b          	negw	a4,a5
   11a60:	8ff9                	and	a5,a5,a4
   11a62:	076be737          	lui	a4,0x76be
   11a66:	6297071b          	addiw	a4,a4,1577
   11a6a:	02e787bb          	mulw	a5,a5,a4
   11a6e:	00005717          	auipc	a4,0x5
   11a72:	c6a70713          	addi	a4,a4,-918 # 166d8 <debruijn32.0>
   11a76:	01b7d79b          	srliw	a5,a5,0x1b
   11a7a:	97ba                	add	a5,a5,a4
   11a7c:	0007c583          	lbu	a1,0(a5)
   11a80:	a051                	j	11b04 <__libc_malloc_impl+0x156>
   11a82:	31c020ef          	jal	ra,13d9e <__errno_location>
   11a86:	47b1                	li	a5,12
   11a88:	c11c                	sw	a5,0(a0)
   11a8a:	70e2                	ld	ra,56(sp)
   11a8c:	7442                	ld	s0,48(sp)
   11a8e:	74a2                	ld	s1,40(sp)
   11a90:	7902                	ld	s2,32(sp)
   11a92:	69e2                	ld	s3,24(sp)
   11a94:	4501                	li	a0,0
   11a96:	6121                	addi	sp,sp,64
   11a98:	8082                	ret
   11a9a:	01450993          	addi	s3,a0,20
   11a9e:	4781                	li	a5,0
   11aa0:	577d                	li	a4,-1
   11aa2:	02200693          	li	a3,34
   11aa6:	460d                	li	a2,3
   11aa8:	85ce                	mv	a1,s3
   11aaa:	4501                	li	a0,0
   11aac:	228000ef          	jal	ra,11cd4 <__mmap>
   11ab0:	57fd                	li	a5,-1
   11ab2:	84aa                	mv	s1,a0
   11ab4:	fcf50be3          	beq	a0,a5,11a8a <__libc_malloc_impl+0xdc>
   11ab8:	fdeff0ef          	jal	ra,11296 <rdlock>
   11abc:	feaff0ef          	jal	ra,112a6 <step_seq>
   11ac0:	82dff0ef          	jal	ra,112ec <__malloc_alloc_meta>
   11ac4:	842a                	mv	s0,a0
   11ac6:	e911                	bnez	a0,11ada <__libc_malloc_impl+0x12c>
   11ac8:	f3818513          	addi	a0,gp,-200 # 19738 <__malloc_lock>
   11acc:	06e020ef          	jal	ra,13b3a <__unlock>
   11ad0:	85ce                	mv	a1,s3
   11ad2:	8526                	mv	a0,s1
   11ad4:	2b0000ef          	jal	ra,11d84 <__munmap>
   11ad8:	bf4d                	j	11a8a <__libc_malloc_impl+0xdc>
   11ada:	6705                	lui	a4,0x1
   11adc:	01370793          	addi	a5,a4,19 # 1013 <exit-0xf10d>
   11ae0:	97ca                	add	a5,a5,s2
   11ae2:	83b1                	srli	a5,a5,0xc
   11ae4:	1701                	addi	a4,a4,-32
   11ae6:	e904                	sd	s1,16(a0)
   11ae8:	07b2                	slli	a5,a5,0xc
   11aea:	e088                	sd	a0,0(s1)
   11aec:	8fd9                	or	a5,a5,a4
   11aee:	b9818713          	addi	a4,gp,-1128 # 19398 <__malloc_context>
   11af2:	f11c                	sd	a5,32(a0)
   11af4:	475c                	lw	a5,12(a4)
   11af6:	00052e23          	sw	zero,28(a0)
   11afa:	00052c23          	sw	zero,24(a0)
   11afe:	2785                	addiw	a5,a5,1
   11b00:	c75c                	sw	a5,12(a4)
   11b02:	4581                	li	a1,0
   11b04:	ba41a683          	lw	a3,-1116(gp) # 193a4 <__malloc_context+0xc>
   11b08:	f3818513          	addi	a0,gp,-200 # 19738 <__malloc_lock>
   11b0c:	e42e                	sd	a1,8(sp)
   11b0e:	e036                	sd	a3,0(sp)
   11b10:	02a020ef          	jal	ra,13b3a <__unlock>
   11b14:	8522                	mv	a0,s0
   11b16:	7442                	ld	s0,48(sp)
   11b18:	6682                	ld	a3,0(sp)
   11b1a:	65a2                	ld	a1,8(sp)
   11b1c:	70e2                	ld	ra,56(sp)
   11b1e:	74a2                	ld	s1,40(sp)
   11b20:	69e2                	ld	s3,24(sp)
   11b22:	864a                	mv	a2,s2
   11b24:	7902                	ld	s2,32(sp)
   11b26:	6121                	addi	sp,sp,64
   11b28:	decff06f          	j	11114 <enframe>
   11b2c:	85ca                	mv	a1,s2
   11b2e:	8526                	mv	a0,s1
   11b30:	993ff0ef          	jal	ra,114c2 <alloc_slot>
   11b34:	85aa                	mv	a1,a0
   11b36:	00055763          	bgez	a0,11b44 <__libc_malloc_impl+0x196>
   11b3a:	f3818513          	addi	a0,gp,-200 # 19738 <__malloc_lock>
   11b3e:	7fd010ef          	jal	ra,13b3a <__unlock>
   11b42:	b7a1                	j	11a8a <__libc_malloc_impl+0xdc>
   11b44:	04a9                	addi	s1,s1,10
   11b46:	048e                	slli	s1,s1,0x3
   11b48:	99a6                	add	s3,s3,s1
   11b4a:	0009b403          	ld	s0,0(s3)
   11b4e:	bf5d                	j	11b04 <__libc_malloc_impl+0x156>

0000000000011b50 <__malloc_allzerop>:
   11b50:	00f57793          	andi	a5,a0,15
   11b54:	c781                	beqz	a5,11b5c <__malloc_allzerop+0xc>
   11b56:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11b5a:	9002                	ebreak
   11b5c:	ffd54603          	lbu	a2,-3(a0)
   11b60:	ffc54783          	lbu	a5,-4(a0)
   11b64:	ffe55703          	lhu	a4,-2(a0)
   11b68:	01f67813          	andi	a6,a2,31
   11b6c:	8a7d                	andi	a2,a2,31
   11b6e:	cf89                	beqz	a5,11b88 <__malloc_allzerop+0x38>
   11b70:	c701                	beqz	a4,11b78 <__malloc_allzerop+0x28>
   11b72:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11b76:	9002                	ebreak
   11b78:	ff852703          	lw	a4,-8(a0)
   11b7c:	67c1                	lui	a5,0x10
   11b7e:	00f75563          	bge	a4,a5,11b88 <__malloc_allzerop+0x38>
   11b82:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11b86:	9002                	ebreak
   11b88:	0047179b          	slliw	a5,a4,0x4
   11b8c:	8d1d                	sub	a0,a0,a5
   11b8e:	ff053683          	ld	a3,-16(a0)
   11b92:	ff050793          	addi	a5,a0,-16
   11b96:	6a8c                	ld	a1,16(a3)
   11b98:	00b78563          	beq	a5,a1,11ba2 <__malloc_allzerop+0x52>
   11b9c:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11ba0:	9002                	ebreak
   11ba2:	729c                	ld	a5,32(a3)
   11ba4:	01f7f593          	andi	a1,a5,31
   11ba8:	00c5d563          	bge	a1,a2,11bb2 <__malloc_allzerop+0x62>
   11bac:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11bb0:	9002                	ebreak
   11bb2:	4e8c                	lw	a1,24(a3)
   11bb4:	00c5d5bb          	srlw	a1,a1,a2
   11bb8:	8985                	andi	a1,a1,1
   11bba:	c581                	beqz	a1,11bc2 <__malloc_allzerop+0x72>
   11bbc:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11bc0:	9002                	ebreak
   11bc2:	4ecc                	lw	a1,28(a3)
   11bc4:	00c5d63b          	srlw	a2,a1,a2
   11bc8:	8a05                	andi	a2,a2,1
   11bca:	c601                	beqz	a2,11bd2 <__malloc_allzerop+0x82>
   11bcc:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11bd0:	9002                	ebreak
   11bd2:	767d                	lui	a2,0xfffff
   11bd4:	8e75                	and	a2,a2,a3
   11bd6:	620c                	ld	a1,0(a2)
   11bd8:	b981b603          	ld	a2,-1128(gp) # 19398 <__malloc_context>
   11bdc:	00c58563          	beq	a1,a2,11be6 <__malloc_allzerop+0x96>
   11be0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11be4:	9002                	ebreak
   11be6:	1141                	addi	sp,sp,-16
   11be8:	e022                	sd	s0,0(sp)
   11bea:	0067d413          	srli	s0,a5,0x6
   11bee:	e406                	sd	ra,8(sp)
   11bf0:	03f47413          	andi	s0,s0,63
   11bf4:	02f00613          	li	a2,47
   11bf8:	02866863          	bltu	a2,s0,11c28 <__malloc_allzerop+0xd8>
   11bfc:	00141593          	slli	a1,s0,0x1
   11c00:	00005617          	auipc	a2,0x5
   11c04:	a7860613          	addi	a2,a2,-1416 # 16678 <__malloc_size_classes>
   11c08:	962e                	add	a2,a2,a1
   11c0a:	00065603          	lhu	a2,0(a2)
   11c0e:	02c8053b          	mulw	a0,a6,a2
   11c12:	00a75563          	bge	a4,a0,11c1c <__malloc_allzerop+0xcc>
   11c16:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c1a:	9002                	ebreak
   11c1c:	9e29                	addw	a2,a2,a0
   11c1e:	00c74f63          	blt	a4,a2,11c3c <__malloc_allzerop+0xec>
   11c22:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c26:	9002                	ebreak
   11c28:	6605                	lui	a2,0x1
   11c2a:	fc060613          	addi	a2,a2,-64 # fc0 <exit-0xf160>
   11c2e:	00c7f5b3          	and	a1,a5,a2
   11c32:	00c58563          	beq	a1,a2,11c3c <__malloc_allzerop+0xec>
   11c36:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c3a:	9002                	ebreak
   11c3c:	767d                	lui	a2,0xfffff
   11c3e:	8e7d                	and	a2,a2,a5
   11c40:	ca09                	beqz	a2,11c52 <__malloc_allzerop+0x102>
   11c42:	83b1                	srli	a5,a5,0xc
   11c44:	07a2                	slli	a5,a5,0x8
   11c46:	17fd                	addi	a5,a5,-1
   11c48:	00e7f563          	bgeu	a5,a4,11c52 <__malloc_allzerop+0x102>
   11c4c:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c50:	9002                	ebreak
   11c52:	02f00793          	li	a5,47
   11c56:	4505                	li	a0,1
   11c58:	0287e163          	bltu	a5,s0,11c7a <__malloc_allzerop+0x12a>
   11c5c:	8536                	mv	a0,a3
   11c5e:	c86ff0ef          	jal	ra,110e4 <get_stride>
   11c62:	0406                	slli	s0,s0,0x1
   11c64:	00005797          	auipc	a5,0x5
   11c68:	a1478793          	addi	a5,a5,-1516 # 16678 <__malloc_size_classes>
   11c6c:	97a2                	add	a5,a5,s0
   11c6e:	0007d783          	lhu	a5,0(a5)
   11c72:	0047979b          	slliw	a5,a5,0x4
   11c76:	00f53533          	sltu	a0,a0,a5
   11c7a:	60a2                	ld	ra,8(sp)
   11c7c:	6402                	ld	s0,0(sp)
   11c7e:	0141                	addi	sp,sp,16
   11c80:	8082                	ret

0000000000011c82 <posix_memalign>:
   11c82:	471d                	li	a4,7
   11c84:	87ae                	mv	a5,a1
   11c86:	02b77163          	bgeu	a4,a1,11ca8 <posix_memalign+0x26>
   11c8a:	1141                	addi	sp,sp,-16
   11c8c:	e022                	sd	s0,0(sp)
   11c8e:	85b2                	mv	a1,a2
   11c90:	842a                	mv	s0,a0
   11c92:	853e                	mv	a0,a5
   11c94:	e406                	sd	ra,8(sp)
   11c96:	210020ef          	jal	ra,13ea6 <aligned_alloc>
   11c9a:	c909                	beqz	a0,11cac <posix_memalign+0x2a>
   11c9c:	e008                	sd	a0,0(s0)
   11c9e:	60a2                	ld	ra,8(sp)
   11ca0:	6402                	ld	s0,0(sp)
   11ca2:	4501                	li	a0,0
   11ca4:	0141                	addi	sp,sp,16
   11ca6:	8082                	ret
   11ca8:	4559                	li	a0,22
   11caa:	8082                	ret
   11cac:	0f2020ef          	jal	ra,13d9e <__errno_location>
   11cb0:	60a2                	ld	ra,8(sp)
   11cb2:	6402                	ld	s0,0(sp)
   11cb4:	4108                	lw	a0,0(a0)
   11cb6:	0141                	addi	sp,sp,16
   11cb8:	8082                	ret

0000000000011cba <__madvise>:
   11cba:	1141                	addi	sp,sp,-16
   11cbc:	e406                	sd	ra,8(sp)
   11cbe:	0e900893          	li	a7,233
   11cc2:	00000073          	ecall
   11cc6:	17a020ef          	jal	ra,13e40 <__syscall_ret>
   11cca:	60a2                	ld	ra,8(sp)
   11ccc:	2501                	sext.w	a0,a0
   11cce:	0141                	addi	sp,sp,16
   11cd0:	8082                	ret

0000000000011cd2 <__vm_wait>:
   11cd2:	8082                	ret

0000000000011cd4 <__mmap>:
   11cd4:	7139                	addi	sp,sp,-64
   11cd6:	f822                	sd	s0,48(sp)
   11cd8:	fc06                	sd	ra,56(sp)
   11cda:	8436                	mv	s0,a3
   11cdc:	f426                	sd	s1,40(sp)
   11cde:	03479693          	slli	a3,a5,0x34
   11ce2:	ca99                	beqz	a3,11cf8 <__mmap+0x24>
   11ce4:	0ba020ef          	jal	ra,13d9e <__errno_location>
   11ce8:	47d9                	li	a5,22
   11cea:	70e2                	ld	ra,56(sp)
   11cec:	7442                	ld	s0,48(sp)
   11cee:	c11c                	sw	a5,0(a0)
   11cf0:	74a2                	ld	s1,40(sp)
   11cf2:	557d                	li	a0,-1
   11cf4:	6121                	addi	sp,sp,64
   11cf6:	8082                	ret
   11cf8:	56f5                	li	a3,-3
   11cfa:	8285                	srli	a3,a3,0x1
   11cfc:	00b6f663          	bgeu	a3,a1,11d08 <__mmap+0x34>
   11d00:	09e020ef          	jal	ra,13d9e <__errno_location>
   11d04:	47b1                	li	a5,12
   11d06:	b7d5                	j	11cea <__mmap+0x16>
   11d08:	01047693          	andi	a3,s0,16
   11d0c:	84aa                	mv	s1,a0
   11d0e:	ca99                	beqz	a3,11d24 <__mmap+0x50>
   11d10:	ec3e                	sd	a5,24(sp)
   11d12:	e83a                	sd	a4,16(sp)
   11d14:	e432                	sd	a2,8(sp)
   11d16:	e02e                	sd	a1,0(sp)
   11d18:	fbbff0ef          	jal	ra,11cd2 <__vm_wait>
   11d1c:	67e2                	ld	a5,24(sp)
   11d1e:	6742                	ld	a4,16(sp)
   11d20:	6622                	ld	a2,8(sp)
   11d22:	6582                	ld	a1,0(sp)
   11d24:	0de00893          	li	a7,222
   11d28:	8526                	mv	a0,s1
   11d2a:	86a2                	mv	a3,s0
   11d2c:	00000073          	ecall
   11d30:	57fd                	li	a5,-1
   11d32:	00f51a63          	bne	a0,a5,11d46 <__mmap+0x72>
   11d36:	e881                	bnez	s1,11d46 <__mmap+0x72>
   11d38:	03047413          	andi	s0,s0,48
   11d3c:	02000793          	li	a5,32
   11d40:	00f41363          	bne	s0,a5,11d46 <__mmap+0x72>
   11d44:	5551                	li	a0,-12
   11d46:	7442                	ld	s0,48(sp)
   11d48:	70e2                	ld	ra,56(sp)
   11d4a:	74a2                	ld	s1,40(sp)
   11d4c:	6121                	addi	sp,sp,64
   11d4e:	0f20206f          	j	13e40 <__syscall_ret>

0000000000011d52 <__mprotect>:
   11d52:	b301b703          	ld	a4,-1232(gp) # 19330 <__libc+0x30>
   11d56:	40e006b3          	neg	a3,a4
   11d5a:	177d                	addi	a4,a4,-1
   11d5c:	87aa                	mv	a5,a0
   11d5e:	972e                	add	a4,a4,a1
   11d60:	00e785b3          	add	a1,a5,a4
   11d64:	1141                	addi	sp,sp,-16
   11d66:	8d75                	and	a0,a0,a3
   11d68:	8df5                	and	a1,a1,a3
   11d6a:	e406                	sd	ra,8(sp)
   11d6c:	0e200893          	li	a7,226
   11d70:	8d89                	sub	a1,a1,a0
   11d72:	00000073          	ecall
   11d76:	0ca020ef          	jal	ra,13e40 <__syscall_ret>
   11d7a:	60a2                	ld	ra,8(sp)
   11d7c:	2501                	sext.w	a0,a0
   11d7e:	0141                	addi	sp,sp,16
   11d80:	8082                	ret

0000000000011d82 <dummy>:
   11d82:	8082                	ret

0000000000011d84 <__munmap>:
   11d84:	1101                	addi	sp,sp,-32
   11d86:	ec06                	sd	ra,24(sp)
   11d88:	e42a                	sd	a0,8(sp)
   11d8a:	e02e                	sd	a1,0(sp)
   11d8c:	f47ff0ef          	jal	ra,11cd2 <__vm_wait>
   11d90:	6522                	ld	a0,8(sp)
   11d92:	6582                	ld	a1,0(sp)
   11d94:	0d700893          	li	a7,215
   11d98:	00000073          	ecall
   11d9c:	0a4020ef          	jal	ra,13e40 <__syscall_ret>
   11da0:	60e2                	ld	ra,24(sp)
   11da2:	2501                	sext.w	a0,a0
   11da4:	6105                	addi	sp,sp,32
   11da6:	8082                	ret

0000000000011da8 <fprintf>:
   11da8:	715d                	addi	sp,sp,-80
   11daa:	f032                	sd	a2,32(sp)
   11dac:	1010                	addi	a2,sp,32
   11dae:	ec06                	sd	ra,24(sp)
   11db0:	f436                	sd	a3,40(sp)
   11db2:	f83a                	sd	a4,48(sp)
   11db4:	fc3e                	sd	a5,56(sp)
   11db6:	e0c2                	sd	a6,64(sp)
   11db8:	e4c6                	sd	a7,72(sp)
   11dba:	e432                	sd	a2,8(sp)
   11dbc:	65c010ef          	jal	ra,13418 <vfprintf>
   11dc0:	60e2                	ld	ra,24(sp)
   11dc2:	6161                	addi	sp,sp,80
   11dc4:	8082                	ret

0000000000011dc6 <locking_putc>:
   11dc6:	1101                	addi	sp,sp,-32
   11dc8:	400007b7          	lui	a5,0x40000
   11dcc:	e822                	sd	s0,16(sp)
   11dce:	e426                	sd	s1,8(sp)
   11dd0:	e04a                	sd	s2,0(sp)
   11dd2:	ec06                	sd	ra,24(sp)
   11dd4:	892a                	mv	s2,a0
   11dd6:	842e                	mv	s0,a1
   11dd8:	08c58493          	addi	s1,a1,140
   11ddc:	4681                	li	a3,0
   11dde:	17fd                	addi	a5,a5,-1
   11de0:	1604a72f          	lr.w.aqrl	a4,(s1)
   11de4:	00d71563          	bne	a4,a3,11dee <locking_putc+0x28>
   11de8:	1ef4a62f          	sc.w.aqrl	a2,a5,(s1)
   11dec:	fa75                	bnez	a2,11de0 <locking_putc+0x1a>
   11dee:	0007079b          	sext.w	a5,a4
   11df2:	c781                	beqz	a5,11dfa <locking_putc+0x34>
   11df4:	852e                	mv	a0,a1
   11df6:	3d8020ef          	jal	ra,141ce <__lockfile>
   11dfa:	09042783          	lw	a5,144(s0)
   11dfe:	0ff97713          	zext.b	a4,s2
   11e02:	06e78363          	beq	a5,a4,11e68 <locking_putc+0xa2>
   11e06:	741c                	ld	a5,40(s0)
   11e08:	7014                	ld	a3,32(s0)
   11e0a:	04d78f63          	beq	a5,a3,11e68 <locking_putc+0xa2>
   11e0e:	00178693          	addi	a3,a5,1 # 40000001 <__BSS_END__+0x3ffe62f9>
   11e12:	f414                	sd	a3,40(s0)
   11e14:	01278023          	sb	s2,0(a5)
   11e18:	4601                	li	a2,0
   11e1a:	08c42783          	lw	a5,140(s0)
   11e1e:	2781                	sext.w	a5,a5
   11e20:	1604a6af          	lr.w.aqrl	a3,(s1)
   11e24:	00f69563          	bne	a3,a5,11e2e <locking_putc+0x68>
   11e28:	1ec4a5af          	sc.w.aqrl	a1,a2,(s1)
   11e2c:	f9f5                	bnez	a1,11e20 <locking_putc+0x5a>
   11e2e:	2681                	sext.w	a3,a3
   11e30:	fed795e3          	bne	a5,a3,11e1a <locking_putc+0x54>
   11e34:	83f9                	srli	a5,a5,0x1e
   11e36:	8b85                	andi	a5,a5,1
   11e38:	c38d                	beqz	a5,11e5a <locking_putc+0x94>
   11e3a:	06200893          	li	a7,98
   11e3e:	8526                	mv	a0,s1
   11e40:	08100593          	li	a1,129
   11e44:	4605                	li	a2,1
   11e46:	00000073          	ecall
   11e4a:	fda00793          	li	a5,-38
   11e4e:	00f51663          	bne	a0,a5,11e5a <locking_putc+0x94>
   11e52:	8526                	mv	a0,s1
   11e54:	4585                	li	a1,1
   11e56:	00000073          	ecall
   11e5a:	60e2                	ld	ra,24(sp)
   11e5c:	6442                	ld	s0,16(sp)
   11e5e:	64a2                	ld	s1,8(sp)
   11e60:	6902                	ld	s2,0(sp)
   11e62:	853a                	mv	a0,a4
   11e64:	6105                	addi	sp,sp,32
   11e66:	8082                	ret
   11e68:	85ba                	mv	a1,a4
   11e6a:	8522                	mv	a0,s0
   11e6c:	446020ef          	jal	ra,142b2 <__overflow>
   11e70:	872a                	mv	a4,a0
   11e72:	b75d                	j	11e18 <locking_putc+0x52>

0000000000011e74 <fputc>:
   11e74:	08c5a683          	lw	a3,140(a1)
   11e78:	87ae                	mv	a5,a1
   11e7a:	0006871b          	sext.w	a4,a3
   11e7e:	0006cc63          	bltz	a3,11e96 <fputc+0x22>
   11e82:	c71d                	beqz	a4,11eb0 <fputc+0x3c>
   11e84:	8692                	mv	a3,tp
   11e86:	f586a603          	lw	a2,-168(a3)
   11e8a:	c00006b7          	lui	a3,0xc0000
   11e8e:	16fd                	addi	a3,a3,-1
   11e90:	8f75                	and	a4,a4,a3
   11e92:	00e61f63          	bne	a2,a4,11eb0 <fputc+0x3c>
   11e96:	0907a703          	lw	a4,144(a5)
   11e9a:	0ff57593          	zext.b	a1,a0
   11e9e:	00b70663          	beq	a4,a1,11eaa <fputc+0x36>
   11ea2:	7798                	ld	a4,40(a5)
   11ea4:	7394                	ld	a3,32(a5)
   11ea6:	00d71763          	bne	a4,a3,11eb4 <fputc+0x40>
   11eaa:	853e                	mv	a0,a5
   11eac:	4060206f          	j	142b2 <__overflow>
   11eb0:	85be                	mv	a1,a5
   11eb2:	bf11                	j	11dc6 <locking_putc>
   11eb4:	00170693          	addi	a3,a4,1
   11eb8:	f794                	sd	a3,40(a5)
   11eba:	00a70023          	sb	a0,0(a4)
   11ebe:	852e                	mv	a0,a1
   11ec0:	8082                	ret

0000000000011ec2 <__fwritex>:
   11ec2:	721c                	ld	a5,32(a2)
   11ec4:	7179                	addi	sp,sp,-48
   11ec6:	f022                	sd	s0,32(sp)
   11ec8:	e84a                	sd	s2,16(sp)
   11eca:	e44e                	sd	s3,8(sp)
   11ecc:	f406                	sd	ra,40(sp)
   11ece:	ec26                	sd	s1,24(sp)
   11ed0:	89aa                	mv	s3,a0
   11ed2:	892e                	mv	s2,a1
   11ed4:	8432                	mv	s0,a2
   11ed6:	c38d                	beqz	a5,11ef8 <__fwritex+0x36>
   11ed8:	701c                	ld	a5,32(s0)
   11eda:	7418                	ld	a4,40(s0)
   11edc:	8f99                	sub	a5,a5,a4
   11ede:	0327f363          	bgeu	a5,s2,11f04 <__fwritex+0x42>
   11ee2:	643c                	ld	a5,72(s0)
   11ee4:	8522                	mv	a0,s0
   11ee6:	7402                	ld	s0,32(sp)
   11ee8:	70a2                	ld	ra,40(sp)
   11eea:	64e2                	ld	s1,24(sp)
   11eec:	864a                	mv	a2,s2
   11eee:	85ce                	mv	a1,s3
   11ef0:	6942                	ld	s2,16(sp)
   11ef2:	69a2                	ld	s3,8(sp)
   11ef4:	6145                	addi	sp,sp,48
   11ef6:	8782                	jr	a5
   11ef8:	8532                	mv	a0,a2
   11efa:	522020ef          	jal	ra,1441c <__towrite>
   11efe:	dd69                	beqz	a0,11ed8 <__fwritex+0x16>
   11f00:	4501                	li	a0,0
   11f02:	a005                	j	11f22 <__fwritex+0x60>
   11f04:	09042783          	lw	a5,144(s0)
   11f08:	84ca                	mv	s1,s2
   11f0a:	4729                	li	a4,10
   11f0c:	0207d363          	bgez	a5,11f32 <__fwritex+0x70>
   11f10:	7408                	ld	a0,40(s0)
   11f12:	8626                	mv	a2,s1
   11f14:	85ce                	mv	a1,s3
   11f16:	60c010ef          	jal	ra,13522 <memcpy>
   11f1a:	741c                	ld	a5,40(s0)
   11f1c:	854a                	mv	a0,s2
   11f1e:	97a6                	add	a5,a5,s1
   11f20:	f41c                	sd	a5,40(s0)
   11f22:	70a2                	ld	ra,40(sp)
   11f24:	7402                	ld	s0,32(sp)
   11f26:	64e2                	ld	s1,24(sp)
   11f28:	6942                	ld	s2,16(sp)
   11f2a:	69a2                	ld	s3,8(sp)
   11f2c:	6145                	addi	sp,sp,48
   11f2e:	8082                	ret
   11f30:	84be                	mv	s1,a5
   11f32:	c485                	beqz	s1,11f5a <__fwritex+0x98>
   11f34:	fff48793          	addi	a5,s1,-1
   11f38:	00f986b3          	add	a3,s3,a5
   11f3c:	0006c683          	lbu	a3,0(a3) # ffffffffc0000000 <__BSS_END__+0xffffffffbffe62f8>
   11f40:	fee698e3          	bne	a3,a4,11f30 <__fwritex+0x6e>
   11f44:	643c                	ld	a5,72(s0)
   11f46:	8626                	mv	a2,s1
   11f48:	85ce                	mv	a1,s3
   11f4a:	8522                	mv	a0,s0
   11f4c:	9782                	jalr	a5
   11f4e:	fc956ae3          	bltu	a0,s1,11f22 <__fwritex+0x60>
   11f52:	99a6                	add	s3,s3,s1
   11f54:	409904b3          	sub	s1,s2,s1
   11f58:	bf65                	j	11f10 <__fwritex+0x4e>
   11f5a:	84ca                	mv	s1,s2
   11f5c:	bf55                	j	11f10 <__fwritex+0x4e>

0000000000011f5e <fwrite>:
   11f5e:	7139                	addi	sp,sp,-64
   11f60:	f822                	sd	s0,48(sp)
   11f62:	f426                	sd	s1,40(sp)
   11f64:	f04a                	sd	s2,32(sp)
   11f66:	ec4e                	sd	s3,24(sp)
   11f68:	e456                	sd	s5,8(sp)
   11f6a:	fc06                	sd	ra,56(sp)
   11f6c:	e852                	sd	s4,16(sp)
   11f6e:	02c58ab3          	mul	s5,a1,a2
   11f72:	89aa                	mv	s3,a0
   11f74:	892e                	mv	s2,a1
   11f76:	84b6                	mv	s1,a3
   11f78:	4401                	li	s0,0
   11f7a:	c191                	beqz	a1,11f7e <fwrite+0x20>
   11f7c:	8432                	mv	s0,a2
   11f7e:	08c4a783          	lw	a5,140(s1)
   11f82:	4a01                	li	s4,0
   11f84:	0007c663          	bltz	a5,11f90 <fwrite+0x32>
   11f88:	8526                	mv	a0,s1
   11f8a:	244020ef          	jal	ra,141ce <__lockfile>
   11f8e:	8a2a                	mv	s4,a0
   11f90:	854e                	mv	a0,s3
   11f92:	8626                	mv	a2,s1
   11f94:	85d6                	mv	a1,s5
   11f96:	f2dff0ef          	jal	ra,11ec2 <__fwritex>
   11f9a:	89aa                	mv	s3,a0
   11f9c:	000a0563          	beqz	s4,11fa6 <fwrite+0x48>
   11fa0:	8526                	mv	a0,s1
   11fa2:	2c8020ef          	jal	ra,1426a <__unlockfile>
   11fa6:	013a8463          	beq	s5,s3,11fae <fwrite+0x50>
   11faa:	0329d433          	divu	s0,s3,s2
   11fae:	70e2                	ld	ra,56(sp)
   11fb0:	8522                	mv	a0,s0
   11fb2:	7442                	ld	s0,48(sp)
   11fb4:	74a2                	ld	s1,40(sp)
   11fb6:	7902                	ld	s2,32(sp)
   11fb8:	69e2                	ld	s3,24(sp)
   11fba:	6a42                	ld	s4,16(sp)
   11fbc:	6aa2                	ld	s5,8(sp)
   11fbe:	6121                	addi	sp,sp,64
   11fc0:	8082                	ret

0000000000011fc2 <printf>:
   11fc2:	711d                	addi	sp,sp,-96
   11fc4:	f42e                	sd	a1,40(sp)
   11fc6:	f832                	sd	a2,48(sp)
   11fc8:	85aa                	mv	a1,a0
   11fca:	1030                	addi	a2,sp,40
   11fcc:	00007517          	auipc	a0,0x7
   11fd0:	12450513          	addi	a0,a0,292 # 190f0 <__stdout_FILE>
   11fd4:	ec06                	sd	ra,24(sp)
   11fd6:	fc36                	sd	a3,56(sp)
   11fd8:	e0ba                	sd	a4,64(sp)
   11fda:	e4be                	sd	a5,72(sp)
   11fdc:	e8c2                	sd	a6,80(sp)
   11fde:	ecc6                	sd	a7,88(sp)
   11fe0:	e432                	sd	a2,8(sp)
   11fe2:	436010ef          	jal	ra,13418 <vfprintf>
   11fe6:	60e2                	ld	ra,24(sp)
   11fe8:	6125                	addi	sp,sp,96
   11fea:	8082                	ret

0000000000011fec <pop_arg>:
   11fec:	35dd                	addiw	a1,a1,-9
   11fee:	0005871b          	sext.w	a4,a1
   11ff2:	47c5                	li	a5,17
   11ff4:	0ae7e263          	bltu	a5,a4,12098 <pop_arg+0xac>
   11ff8:	02059793          	slli	a5,a1,0x20
   11ffc:	01e7d593          	srli	a1,a5,0x1e
   12000:	00004797          	auipc	a5,0x4
   12004:	71c78793          	addi	a5,a5,1820 # 1671c <small_cnt_tab+0x1c>
   12008:	95be                	add	a1,a1,a5
   1200a:	4198                	lw	a4,0(a1)
   1200c:	1141                	addi	sp,sp,-16
   1200e:	e022                	sd	s0,0(sp)
   12010:	973e                	add	a4,a4,a5
   12012:	e406                	sd	ra,8(sp)
   12014:	621c                	ld	a5,0(a2)
   12016:	842a                	mv	s0,a0
   12018:	8702                	jr	a4
   1201a:	00878713          	addi	a4,a5,8
   1201e:	439c                	lw	a5,0(a5)
   12020:	e218                	sd	a4,0(a2)
   12022:	e01c                	sd	a5,0(s0)
   12024:	60a2                	ld	ra,8(sp)
   12026:	6402                	ld	s0,0(sp)
   12028:	0141                	addi	sp,sp,16
   1202a:	8082                	ret
   1202c:	00878713          	addi	a4,a5,8
   12030:	e218                	sd	a4,0(a2)
   12032:	0007e783          	lwu	a5,0(a5)
   12036:	b7f5                	j	12022 <pop_arg+0x36>
   12038:	00878713          	addi	a4,a5,8
   1203c:	e218                	sd	a4,0(a2)
   1203e:	00079783          	lh	a5,0(a5)
   12042:	b7c5                	j	12022 <pop_arg+0x36>
   12044:	00878713          	addi	a4,a5,8
   12048:	e218                	sd	a4,0(a2)
   1204a:	0007d783          	lhu	a5,0(a5)
   1204e:	bfd1                	j	12022 <pop_arg+0x36>
   12050:	00878713          	addi	a4,a5,8
   12054:	e218                	sd	a4,0(a2)
   12056:	00078783          	lb	a5,0(a5)
   1205a:	b7e1                	j	12022 <pop_arg+0x36>
   1205c:	00878713          	addi	a4,a5,8
   12060:	e218                	sd	a4,0(a2)
   12062:	0007c783          	lbu	a5,0(a5)
   12066:	bf75                	j	12022 <pop_arg+0x36>
   12068:	00878713          	addi	a4,a5,8
   1206c:	e218                	sd	a4,0(a2)
   1206e:	639c                	ld	a5,0(a5)
   12070:	bf4d                	j	12022 <pop_arg+0x36>
   12072:	2388                	fld	fa0,0(a5)
   12074:	00878713          	addi	a4,a5,8
   12078:	e218                	sd	a4,0(a2)
   1207a:	3ae040ef          	jal	ra,16428 <__extenddftf2>
   1207e:	e008                	sd	a0,0(s0)
   12080:	e40c                	sd	a1,8(s0)
   12082:	b74d                	j	12024 <pop_arg+0x38>
   12084:	07bd                	addi	a5,a5,15
   12086:	9bc1                	andi	a5,a5,-16
   12088:	01078713          	addi	a4,a5,16
   1208c:	e218                	sd	a4,0(a2)
   1208e:	6398                	ld	a4,0(a5)
   12090:	679c                	ld	a5,8(a5)
   12092:	e118                	sd	a4,0(a0)
   12094:	e51c                	sd	a5,8(a0)
   12096:	b779                	j	12024 <pop_arg+0x38>
   12098:	8082                	ret

000000000001209a <fmt_u>:
   1209a:	87aa                	mv	a5,a0
   1209c:	46a9                	li	a3,10
   1209e:	852e                	mv	a0,a1
   120a0:	e391                	bnez	a5,120a4 <fmt_u+0xa>
   120a2:	8082                	ret
   120a4:	02d7f733          	remu	a4,a5,a3
   120a8:	157d                	addi	a0,a0,-1
   120aa:	0307071b          	addiw	a4,a4,48
   120ae:	02d7d7b3          	divu	a5,a5,a3
   120b2:	00e50023          	sb	a4,0(a0)
   120b6:	b7ed                	j	120a0 <fmt_u+0x6>

00000000000120b8 <getint>:
   120b8:	0cccd637          	lui	a2,0xcccd
   120bc:	800005b7          	lui	a1,0x80000
   120c0:	86aa                	mv	a3,a0
   120c2:	4325                	li	t1,9
   120c4:	4501                	li	a0,0
   120c6:	ccc60613          	addi	a2,a2,-820 # ccccccc <__BSS_END__+0xccb2fc4>
   120ca:	5e59                	li	t3,-10
   120cc:	fff5c593          	not	a1,a1
   120d0:	6298                	ld	a4,0(a3)
   120d2:	00074783          	lbu	a5,0(a4)
   120d6:	fd07881b          	addiw	a6,a5,-48
   120da:	87c2                	mv	a5,a6
   120dc:	01037363          	bgeu	t1,a6,120e2 <getint+0x2a>
   120e0:	8082                	ret
   120e2:	00a66e63          	bltu	a2,a0,120fe <getint+0x46>
   120e6:	02ae08bb          	mulw	a7,t3,a0
   120ea:	557d                	li	a0,-1
   120ec:	00b88ebb          	addw	t4,a7,a1
   120f0:	010ec463          	blt	t4,a6,120f8 <getint+0x40>
   120f4:	4117853b          	subw	a0,a5,a7
   120f8:	0705                	addi	a4,a4,1
   120fa:	e298                	sd	a4,0(a3)
   120fc:	bfd1                	j	120d0 <getint+0x18>
   120fe:	557d                	li	a0,-1
   12100:	bfe5                	j	120f8 <getint+0x40>

0000000000012102 <out>:
   12102:	87aa                	mv	a5,a0
   12104:	4398                	lw	a4,0(a5)
   12106:	852e                	mv	a0,a1
   12108:	85b2                	mv	a1,a2
   1210a:	02077713          	andi	a4,a4,32
   1210e:	e319                	bnez	a4,12114 <out+0x12>
   12110:	863e                	mv	a2,a5
   12112:	bb45                	j	11ec2 <__fwritex>
   12114:	8082                	ret

0000000000012116 <pad>:
   12116:	67c9                	lui	a5,0x12
   12118:	8f7d                	and	a4,a4,a5
   1211a:	eb35                	bnez	a4,1218e <pad+0x78>
   1211c:	06c6d963          	bge	a3,a2,1218e <pad+0x78>
   12120:	7169                	addi	sp,sp,-304
   12122:	f222                	sd	s0,288(sp)
   12124:	ee26                	sd	s1,280(sp)
   12126:	ea4a                	sd	s2,272(sp)
   12128:	40d604bb          	subw	s1,a2,a3
   1212c:	f606                	sd	ra,296(sp)
   1212e:	e64e                	sd	s3,264(sp)
   12130:	e252                	sd	s4,256(sp)
   12132:	10000793          	li	a5,256
   12136:	892a                	mv	s2,a0
   12138:	8426                	mv	s0,s1
   1213a:	0004861b          	sext.w	a2,s1
   1213e:	0097d463          	bge	a5,s1,12146 <pad+0x30>
   12142:	10000613          	li	a2,256
   12146:	898a                	mv	s3,sp
   12148:	854e                	mv	a0,s3
   1214a:	029010ef          	jal	ra,13972 <memset>
   1214e:	0ff00a13          	li	s4,255
   12152:	029a4563          	blt	s4,s1,1217c <pad+0x66>
   12156:	0084561b          	srliw	a2,s0,0x8
   1215a:	f0000793          	li	a5,-256
   1215e:	02f6063b          	mulw	a2,a2,a5
   12162:	85ce                	mv	a1,s3
   12164:	854a                	mv	a0,s2
   12166:	9e21                	addw	a2,a2,s0
   12168:	f9bff0ef          	jal	ra,12102 <out>
   1216c:	70b2                	ld	ra,296(sp)
   1216e:	7412                	ld	s0,288(sp)
   12170:	64f2                	ld	s1,280(sp)
   12172:	6952                	ld	s2,272(sp)
   12174:	69b2                	ld	s3,264(sp)
   12176:	6a12                	ld	s4,256(sp)
   12178:	6155                	addi	sp,sp,304
   1217a:	8082                	ret
   1217c:	10000613          	li	a2,256
   12180:	85ce                	mv	a1,s3
   12182:	854a                	mv	a0,s2
   12184:	f7fff0ef          	jal	ra,12102 <out>
   12188:	f004849b          	addiw	s1,s1,-256
   1218c:	b7d9                	j	12152 <pad+0x3c>
   1218e:	8082                	ret

0000000000012190 <fmt_fp>:
   12190:	7119                	addi	sp,sp,-128
   12192:	72f9                	lui	t0,0xffffe
   12194:	f8a2                	sd	s0,112(sp)
   12196:	2c028293          	addi	t0,t0,704 # ffffffffffffe2c0 <__BSS_END__+0xfffffffffffe45b8>
   1219a:	843a                	mv	s0,a4
   1219c:	6709                	lui	a4,0x2
   1219e:	f4a6                	sd	s1,104(sp)
   121a0:	f0ca                	sd	s2,96(sp)
   121a2:	ecce                	sd	s3,88(sp)
   121a4:	e0da                	sd	s6,64(sp)
   121a6:	f862                	sd	s8,48(sp)
   121a8:	f466                	sd	s9,40(sp)
   121aa:	fc86                	sd	ra,120(sp)
   121ac:	e8d2                	sd	s4,80(sp)
   121ae:	e4d6                	sd	s5,72(sp)
   121b0:	fc5e                	sd	s7,56(sp)
   121b2:	f06a                	sd	s10,32(sp)
   121b4:	ec6e                	sd	s11,24(sp)
   121b6:	89be                	mv	s3,a5
   121b8:	9116                	add	sp,sp,t0
   121ba:	77f9                	lui	a5,0xffffe
   121bc:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   121c0:	973e                	add	a4,a4,a5
   121c2:	009c                	addi	a5,sp,64
   121c4:	84aa                	mv	s1,a0
   121c6:	8cae                	mv	s9,a1
   121c8:	97ba                	add	a5,a5,a4
   121ca:	852e                	mv	a0,a1
   121cc:	85b2                	mv	a1,a2
   121ce:	8c32                	mv	s8,a2
   121d0:	8936                	mv	s2,a3
   121d2:	8b42                	mv	s6,a6
   121d4:	2e07ae23          	sw	zero,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45f4>
   121d8:	6cd010ef          	jal	ra,140a4 <__signbitl>
   121dc:	c961                	beqz	a0,122ac <fmt_fp+0x11c>
   121de:	57fd                	li	a5,-1
   121e0:	17fe                	slli	a5,a5,0x3f
   121e2:	00fc4c33          	xor	s8,s8,a5
   121e6:	4a05                	li	s4,1
   121e8:	00004a97          	auipc	s5,0x4
   121ec:	580a8a93          	addi	s5,s5,1408 # 16768 <small_cnt_tab+0x68>
   121f0:	8566                	mv	a0,s9
   121f2:	85e2                	mv	a1,s8
   121f4:	687010ef          	jal	ra,1407a <__fpclassifyl>
   121f8:	4785                	li	a5,1
   121fa:	0ea7c363          	blt	a5,a0,122e0 <fmt_fp+0x150>
   121fe:	020b7b13          	andi	s6,s6,32
   12202:	00004b97          	auipc	s7,0x4
   12206:	57eb8b93          	addi	s7,s7,1406 # 16780 <small_cnt_tab+0x80>
   1220a:	000b1663          	bnez	s6,12216 <fmt_fp+0x86>
   1220e:	00004b97          	auipc	s7,0x4
   12212:	57ab8b93          	addi	s7,s7,1402 # 16788 <small_cnt_tab+0x88>
   12216:	8666                	mv	a2,s9
   12218:	86e2                	mv	a3,s8
   1221a:	8566                	mv	a0,s9
   1221c:	85e2                	mv	a1,s8
   1221e:	687020ef          	jal	ra,150a4 <__eqtf2>
   12222:	c919                	beqz	a0,12238 <fmt_fp+0xa8>
   12224:	00004b97          	auipc	s7,0x4
   12228:	574b8b93          	addi	s7,s7,1396 # 16798 <small_cnt_tab+0x98>
   1222c:	000b1663          	bnez	s6,12238 <fmt_fp+0xa8>
   12230:	00004b97          	auipc	s7,0x4
   12234:	560b8b93          	addi	s7,s7,1376 # 16790 <small_cnt_tab+0x90>
   12238:	7741                	lui	a4,0xffff0
   1223a:	003a0b1b          	addiw	s6,s4,3
   1223e:	177d                	addi	a4,a4,-1
   12240:	00e9f733          	and	a4,s3,a4
   12244:	86da                	mv	a3,s6
   12246:	864a                	mv	a2,s2
   12248:	02000593          	li	a1,32
   1224c:	8526                	mv	a0,s1
   1224e:	ec9ff0ef          	jal	ra,12116 <pad>
   12252:	8652                	mv	a2,s4
   12254:	85d6                	mv	a1,s5
   12256:	8526                	mv	a0,s1
   12258:	eabff0ef          	jal	ra,12102 <out>
   1225c:	460d                	li	a2,3
   1225e:	85de                	mv	a1,s7
   12260:	8526                	mv	a0,s1
   12262:	ea1ff0ef          	jal	ra,12102 <out>
   12266:	6709                	lui	a4,0x2
   12268:	00e9c733          	xor	a4,s3,a4
   1226c:	86da                	mv	a3,s6
   1226e:	864a                	mv	a2,s2
   12270:	02000593          	li	a1,32
   12274:	8526                	mv	a0,s1
   12276:	845a                	mv	s0,s6
   12278:	e9fff0ef          	jal	ra,12116 <pad>
   1227c:	012b5363          	bge	s6,s2,12282 <fmt_fp+0xf2>
   12280:	844a                	mv	s0,s2
   12282:	0004051b          	sext.w	a0,s0
   12286:	6289                	lui	t0,0x2
   12288:	d4028293          	addi	t0,t0,-704 # 1d40 <exit-0xe3e0>
   1228c:	9116                	add	sp,sp,t0
   1228e:	70e6                	ld	ra,120(sp)
   12290:	7446                	ld	s0,112(sp)
   12292:	74a6                	ld	s1,104(sp)
   12294:	7906                	ld	s2,96(sp)
   12296:	69e6                	ld	s3,88(sp)
   12298:	6a46                	ld	s4,80(sp)
   1229a:	6aa6                	ld	s5,72(sp)
   1229c:	6b06                	ld	s6,64(sp)
   1229e:	7be2                	ld	s7,56(sp)
   122a0:	7c42                	ld	s8,48(sp)
   122a2:	7ca2                	ld	s9,40(sp)
   122a4:	7d02                	ld	s10,32(sp)
   122a6:	6de2                	ld	s11,24(sp)
   122a8:	6109                	addi	sp,sp,128
   122aa:	8082                	ret
   122ac:	00b9d713          	srli	a4,s3,0xb
   122b0:	8b05                	andi	a4,a4,1
   122b2:	0009879b          	sext.w	a5,s3
   122b6:	eb09                	bnez	a4,122c8 <fmt_fp+0x138>
   122b8:	8b85                	andi	a5,a5,1
   122ba:	ef89                	bnez	a5,122d4 <fmt_fp+0x144>
   122bc:	8a2a                	mv	s4,a0
   122be:	00004a97          	auipc	s5,0x4
   122c2:	4aba8a93          	addi	s5,s5,1195 # 16769 <small_cnt_tab+0x69>
   122c6:	b72d                	j	121f0 <fmt_fp+0x60>
   122c8:	4a05                	li	s4,1
   122ca:	00004a97          	auipc	s5,0x4
   122ce:	4a1a8a93          	addi	s5,s5,1185 # 1676b <small_cnt_tab+0x6b>
   122d2:	bf39                	j	121f0 <fmt_fp+0x60>
   122d4:	4a05                	li	s4,1
   122d6:	00004a97          	auipc	s5,0x4
   122da:	498a8a93          	addi	s5,s5,1176 # 1676e <small_cnt_tab+0x6e>
   122de:	bf09                	j	121f0 <fmt_fp+0x60>
   122e0:	7d79                	lui	s10,0xffffe
   122e2:	6b89                	lui	s7,0x2
   122e4:	2fcd0613          	addi	a2,s10,764 # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45f4>
   122e8:	d10b8793          	addi	a5,s7,-752 # 1d10 <exit-0xe410>
   122ec:	97b2                	add	a5,a5,a2
   122ee:	0098                	addi	a4,sp,64
   122f0:	00e78633          	add	a2,a5,a4
   122f4:	8566                	mv	a0,s9
   122f6:	85e2                	mv	a1,s8
   122f8:	5b3010ef          	jal	ra,140aa <frexpl>
   122fc:	862a                	mv	a2,a0
   122fe:	86ae                	mv	a3,a1
   12300:	388020ef          	jal	ra,14688 <__addtf3>
   12304:	4601                	li	a2,0
   12306:	4681                	li	a3,0
   12308:	8caa                	mv	s9,a0
   1230a:	8c2e                	mv	s8,a1
   1230c:	e82a                	sd	a0,16(sp)
   1230e:	e02e                	sd	a1,0(sp)
   12310:	595020ef          	jal	ra,150a4 <__eqtf2>
   12314:	87e2                	mv	a5,s8
   12316:	8766                	mv	a4,s9
   12318:	cd01                	beqz	a0,12330 <fmt_fp+0x1a0>
   1231a:	d10b8693          	addi	a3,s7,-752
   1231e:	96ea                	add	a3,a3,s10
   12320:	0090                	addi	a2,sp,64
   12322:	00c68d33          	add	s10,a3,a2
   12326:	2fcd2683          	lw	a3,764(s10)
   1232a:	36fd                	addiw	a3,a3,-1
   1232c:	2edd2e23          	sw	a3,764(s10)
   12330:	020b6693          	ori	a3,s6,32
   12334:	e036                	sd	a3,0(sp)
   12336:	020b6613          	ori	a2,s6,32
   1233a:	06100693          	li	a3,97
   1233e:	2cd61263          	bne	a2,a3,12602 <fmt_fp+0x472>
   12342:	020b7693          	andi	a3,s6,32
   12346:	e836                	sd	a3,16(sp)
   12348:	c291                	beqz	a3,1234c <fmt_fp+0x1bc>
   1234a:	0aa5                	addi	s5,s5,9
   1234c:	0004069b          	sext.w	a3,s0
   12350:	002a0d1b          	addiw	s10,s4,2
   12354:	e436                	sd	a3,8(sp)
   12356:	46e9                	li	a3,26
   12358:	8a6a                	mv	s4,s10
   1235a:	00004d97          	auipc	s11,0x4
   1235e:	566d8d93          	addi	s11,s11,1382 # 168c0 <small_cnt_tab+0x1c0>
   12362:	0486e463          	bltu	a3,s0,123aa <fmt_fp+0x21a>
   12366:	000dbc83          	ld	s9,0(s11)
   1236a:	008dbc03          	ld	s8,8(s11)
   1236e:	4bed                	li	s7,27
   12370:	408b8bbb          	subw	s7,s7,s0
   12374:	587d                	li	a6,-1
   12376:	3bfd                	addiw	s7,s7,-1
   12378:	190b9563          	bne	s7,a6,12502 <fmt_fp+0x372>
   1237c:	000ac603          	lbu	a2,0(s5)
   12380:	02d00693          	li	a3,45
   12384:	18d61e63          	bne	a2,a3,12520 <fmt_fp+0x390>
   12388:	1bfe                	slli	s7,s7,0x3f
   1238a:	8666                	mv	a2,s9
   1238c:	86e2                	mv	a3,s8
   1238e:	853a                	mv	a0,a4
   12390:	0177c5b3          	xor	a1,a5,s7
   12394:	4d0030ef          	jal	ra,15864 <__subtf3>
   12398:	862a                	mv	a2,a0
   1239a:	86ae                	mv	a3,a1
   1239c:	8566                	mv	a0,s9
   1239e:	85e2                	mv	a1,s8
   123a0:	2e8020ef          	jal	ra,14688 <__addtf3>
   123a4:	8caa                	mv	s9,a0
   123a6:	0175cc33          	xor	s8,a1,s7
   123aa:	7bf9                	lui	s7,0xffffe
   123ac:	6689                	lui	a3,0x2
   123ae:	300b8793          	addi	a5,s7,768 # ffffffffffffe300 <__BSS_END__+0xfffffffffffe45f8>
   123b2:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   123b6:	973e                	add	a4,a4,a5
   123b8:	009c                	addi	a5,sp,64
   123ba:	97ba                	add	a5,a5,a4
   123bc:	00c78593          	addi	a1,a5,12
   123c0:	ec3e                	sd	a5,24(sp)
   123c2:	d1068793          	addi	a5,a3,-752
   123c6:	97de                	add	a5,a5,s7
   123c8:	0098                	addi	a4,sp,64
   123ca:	00e78bb3          	add	s7,a5,a4
   123ce:	2fcba703          	lw	a4,764(s7)
   123d2:	e02e                	sd	a1,0(sp)
   123d4:	41f7551b          	sraiw	a0,a4,0x1f
   123d8:	8f29                	xor	a4,a4,a0
   123da:	40a7053b          	subw	a0,a4,a0
   123de:	cbdff0ef          	jal	ra,1209a <fmt_u>
   123e2:	6582                	ld	a1,0(sp)
   123e4:	67e2                	ld	a5,24(sp)
   123e6:	00b51863          	bne	a0,a1,123f6 <fmt_fp+0x266>
   123ea:	03000713          	li	a4,48
   123ee:	30eb85a3          	sb	a4,779(s7)
   123f2:	00b78513          	addi	a0,a5,11
   123f6:	6709                	lui	a4,0x2
   123f8:	77f9                	lui	a5,0xffffe
   123fa:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   123fe:	973e                	add	a4,a4,a5
   12400:	009c                	addi	a5,sp,64
   12402:	97ba                	add	a5,a5,a4
   12404:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45f4>
   12408:	02d00793          	li	a5,45
   1240c:	00074463          	bltz	a4,12414 <fmt_fp+0x284>
   12410:	02b00793          	li	a5,43
   12414:	fef50fa3          	sb	a5,-1(a0)
   12418:	ffe50793          	addi	a5,a0,-2
   1241c:	e03e                	sd	a5,0(sp)
   1241e:	6709                	lui	a4,0x2
   12420:	77f9                	lui	a5,0xffffe
   12422:	31078793          	addi	a5,a5,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe4608>
   12426:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   1242a:	973e                	add	a4,a4,a5
   1242c:	009c                	addi	a5,sp,64
   1242e:	00f70bb3          	add	s7,a4,a5
   12432:	000db783          	ld	a5,0(s11)
   12436:	2b3d                	addiw	s6,s6,15
   12438:	ff650f23          	sb	s6,-2(a0)
   1243c:	f03e                	sd	a5,32(sp)
   1243e:	008db783          	ld	a5,8(s11)
   12442:	ec5e                	sd	s7,24(sp)
   12444:	0089fd93          	andi	s11,s3,8
   12448:	f43e                	sd	a5,40(sp)
   1244a:	85e2                	mv	a1,s8
   1244c:	8566                	mv	a0,s9
   1244e:	615030ef          	jal	ra,16262 <__fixtfsi>
   12452:	2501                	sext.w	a0,a0
   12454:	00004797          	auipc	a5,0x4
   12458:	6bc78793          	addi	a5,a5,1724 # 16b10 <xdigits>
   1245c:	00a78733          	add	a4,a5,a0
   12460:	00074703          	lbu	a4,0(a4)
   12464:	67c2                	ld	a5,16(sp)
   12466:	001b8b13          	addi	s6,s7,1
   1246a:	8f5d                	or	a4,a4,a5
   1246c:	00eb8023          	sb	a4,0(s7)
   12470:	709030ef          	jal	ra,16378 <__floatsitf>
   12474:	862a                	mv	a2,a0
   12476:	86ae                	mv	a3,a1
   12478:	8566                	mv	a0,s9
   1247a:	85e2                	mv	a1,s8
   1247c:	3e8030ef          	jal	ra,15864 <__subtf3>
   12480:	76a2                	ld	a3,40(sp)
   12482:	7602                	ld	a2,32(sp)
   12484:	4af020ef          	jal	ra,15132 <__multf3>
   12488:	67e2                	ld	a5,24(sp)
   1248a:	882a                	mv	a6,a0
   1248c:	872e                	mv	a4,a1
   1248e:	40fb06b3          	sub	a3,s6,a5
   12492:	4785                	li	a5,1
   12494:	8caa                	mv	s9,a0
   12496:	8c2e                	mv	s8,a1
   12498:	02f69563          	bne	a3,a5,124c2 <fmt_fp+0x332>
   1249c:	4601                	li	a2,0
   1249e:	4681                	li	a3,0
   124a0:	fc2e                	sd	a1,56(sp)
   124a2:	f82a                	sd	a0,48(sp)
   124a4:	401020ef          	jal	ra,150a4 <__eqtf2>
   124a8:	8866                	mv	a6,s9
   124aa:	8762                	mv	a4,s8
   124ac:	e509                	bnez	a0,124b6 <fmt_fp+0x326>
   124ae:	00804463          	bgtz	s0,124b6 <fmt_fp+0x326>
   124b2:	000d8f63          	beqz	s11,124d0 <fmt_fp+0x340>
   124b6:	02e00793          	li	a5,46
   124ba:	002b8b13          	addi	s6,s7,2
   124be:	00fb80a3          	sb	a5,1(s7)
   124c2:	4601                	li	a2,0
   124c4:	4681                	li	a3,0
   124c6:	8542                	mv	a0,a6
   124c8:	85ba                	mv	a1,a4
   124ca:	3db020ef          	jal	ra,150a4 <__eqtf2>
   124ce:	e535                	bnez	a0,1253a <fmt_fp+0x3aa>
   124d0:	6789                	lui	a5,0x2
   124d2:	7779                	lui	a4,0xffffe
   124d4:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   124d8:	97ba                	add	a5,a5,a4
   124da:	0094                	addi	a3,sp,64
   124dc:	00d78c33          	add	s8,a5,a3
   124e0:	6782                	ld	a5,0(sp)
   124e2:	30cc0c13          	addi	s8,s8,780
   124e6:	40fc0c33          	sub	s8,s8,a5
   124ea:	800007b7          	lui	a5,0x80000
   124ee:	ffd7c793          	xori	a5,a5,-3
   124f2:	418787b3          	sub	a5,a5,s8
   124f6:	41a787b3          	sub	a5,a5,s10
   124fa:	0487d263          	bge	a5,s0,1253e <fmt_fp+0x3ae>
   124fe:	557d                	li	a0,-1
   12500:	b359                	j	12286 <fmt_fp+0xf6>
   12502:	000db603          	ld	a2,0(s11)
   12506:	008db683          	ld	a3,8(s11)
   1250a:	8566                	mv	a0,s9
   1250c:	85e2                	mv	a1,s8
   1250e:	ec3e                	sd	a5,24(sp)
   12510:	e03a                	sd	a4,0(sp)
   12512:	421020ef          	jal	ra,15132 <__multf3>
   12516:	67e2                	ld	a5,24(sp)
   12518:	6702                	ld	a4,0(sp)
   1251a:	8caa                	mv	s9,a0
   1251c:	8c2e                	mv	s8,a1
   1251e:	bd99                	j	12374 <fmt_fp+0x1e4>
   12520:	863a                	mv	a2,a4
   12522:	86be                	mv	a3,a5
   12524:	8566                	mv	a0,s9
   12526:	85e2                	mv	a1,s8
   12528:	160020ef          	jal	ra,14688 <__addtf3>
   1252c:	8666                	mv	a2,s9
   1252e:	86e2                	mv	a3,s8
   12530:	334030ef          	jal	ra,15864 <__subtf3>
   12534:	8caa                	mv	s9,a0
   12536:	8c2e                	mv	s8,a1
   12538:	bd8d                	j	123aa <fmt_fp+0x21a>
   1253a:	8bda                	mv	s7,s6
   1253c:	b739                	j	1244a <fmt_fp+0x2ba>
   1253e:	6789                	lui	a5,0x2
   12540:	31070713          	addi	a4,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe4608>
   12544:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12548:	97ba                	add	a5,a5,a4
   1254a:	0098                	addi	a4,sp,64
   1254c:	973e                	add	a4,a4,a5
   1254e:	40eb0b33          	sub	s6,s6,a4
   12552:	000c079b          	sext.w	a5,s8
   12556:	016c0dbb          	addw	s11,s8,s6
   1255a:	c04d                	beqz	s0,125fc <fmt_fp+0x46c>
   1255c:	fffb0713          	addi	a4,s6,-1
   12560:	08e44e63          	blt	s0,a4,125fc <fmt_fp+0x46c>
   12564:	6722                	ld	a4,8(sp)
   12566:	0027041b          	addiw	s0,a4,2
   1256a:	9c3d                	addw	s0,s0,a5
   1256c:	01440cbb          	addw	s9,s0,s4
   12570:	874e                	mv	a4,s3
   12572:	86e6                	mv	a3,s9
   12574:	864a                	mv	a2,s2
   12576:	02000593          	li	a1,32
   1257a:	8526                	mv	a0,s1
   1257c:	b9bff0ef          	jal	ra,12116 <pad>
   12580:	85d6                	mv	a1,s5
   12582:	866a                	mv	a2,s10
   12584:	8526                	mv	a0,s1
   12586:	b7dff0ef          	jal	ra,12102 <out>
   1258a:	6741                	lui	a4,0x10
   1258c:	86e6                	mv	a3,s9
   1258e:	00e9c733          	xor	a4,s3,a4
   12592:	864a                	mv	a2,s2
   12594:	03000593          	li	a1,48
   12598:	8526                	mv	a0,s1
   1259a:	b7dff0ef          	jal	ra,12116 <pad>
   1259e:	75f9                	lui	a1,0xffffe
   125a0:	6789                	lui	a5,0x2
   125a2:	31058593          	addi	a1,a1,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe4608>
   125a6:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   125aa:	97ae                	add	a5,a5,a1
   125ac:	0098                	addi	a4,sp,64
   125ae:	00e785b3          	add	a1,a5,a4
   125b2:	865a                	mv	a2,s6
   125b4:	8526                	mv	a0,s1
   125b6:	b4dff0ef          	jal	ra,12102 <out>
   125ba:	4701                	li	a4,0
   125bc:	4681                	li	a3,0
   125be:	41b4063b          	subw	a2,s0,s11
   125c2:	03000593          	li	a1,48
   125c6:	8526                	mv	a0,s1
   125c8:	b4fff0ef          	jal	ra,12116 <pad>
   125cc:	6582                	ld	a1,0(sp)
   125ce:	8662                	mv	a2,s8
   125d0:	8526                	mv	a0,s1
   125d2:	b31ff0ef          	jal	ra,12102 <out>
   125d6:	00098a9b          	sext.w	s5,s3
   125da:	6709                	lui	a4,0x2
   125dc:	00eac733          	xor	a4,s5,a4
   125e0:	86e6                	mv	a3,s9
   125e2:	864a                	mv	a2,s2
   125e4:	02000593          	li	a1,32
   125e8:	8526                	mv	a0,s1
   125ea:	8a66                	mv	s4,s9
   125ec:	b2bff0ef          	jal	ra,12116 <pad>
   125f0:	012cd363          	bge	s9,s2,125f6 <fmt_fp+0x466>
   125f4:	8a4a                	mv	s4,s2
   125f6:	000a051b          	sext.w	a0,s4
   125fa:	b171                	j	12286 <fmt_fp+0xf6>
   125fc:	000d841b          	sext.w	s0,s11
   12600:	b7b5                	j	1256c <fmt_fp+0x3dc>
   12602:	00045363          	bgez	s0,12608 <fmt_fp+0x478>
   12606:	4419                	li	s0,6
   12608:	4601                	li	a2,0
   1260a:	4681                	li	a3,0
   1260c:	853a                	mv	a0,a4
   1260e:	85be                	mv	a1,a5
   12610:	ec3a                	sd	a4,24(sp)
   12612:	e83e                	sd	a5,16(sp)
   12614:	291020ef          	jal	ra,150a4 <__eqtf2>
   12618:	c91d                	beqz	a0,1264e <fmt_fp+0x4be>
   1261a:	6762                	ld	a4,24(sp)
   1261c:	67c2                	ld	a5,16(sp)
   1261e:	00004697          	auipc	a3,0x4
   12622:	30268693          	addi	a3,a3,770 # 16920 <small_cnt_tab+0x220>
   12626:	6290                	ld	a2,0(a3)
   12628:	6694                	ld	a3,8(a3)
   1262a:	853a                	mv	a0,a4
   1262c:	85be                	mv	a1,a5
   1262e:	305020ef          	jal	ra,15132 <__multf3>
   12632:	6709                	lui	a4,0x2
   12634:	77f9                	lui	a5,0xffffe
   12636:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   1263a:	973e                	add	a4,a4,a5
   1263c:	009c                	addi	a5,sp,64
   1263e:	97ba                	add	a5,a5,a4
   12640:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45f4>
   12644:	8caa                	mv	s9,a0
   12646:	8c2e                	mv	s8,a1
   12648:	3711                	addiw	a4,a4,-28
   1264a:	2ee7ae23          	sw	a4,764(a5)
   1264e:	6689                	lui	a3,0x2
   12650:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   12654:	77f9                	lui	a5,0xffffe
   12656:	973e                	add	a4,a4,a5
   12658:	0090                	addi	a2,sp,64
   1265a:	9732                	add	a4,a4,a2
   1265c:	2fc72303          	lw	t1,764(a4)
   12660:	8736                	mv	a4,a3
   12662:	b8868693          	addi	a3,a3,-1144
   12666:	002688b3          	add	a7,a3,sp
   1266a:	00035963          	bgez	t1,1267c <fmt_fp+0x4ec>
   1266e:	33878793          	addi	a5,a5,824 # ffffffffffffe338 <__BSS_END__+0xfffffffffffe4630>
   12672:	d1070713          	addi	a4,a4,-752
   12676:	973e                	add	a4,a4,a5
   12678:	00c708b3          	add	a7,a4,a2
   1267c:	00004717          	auipc	a4,0x4
   12680:	2b470713          	addi	a4,a4,692 # 16930 <small_cnt_tab+0x230>
   12684:	00073d83          	ld	s11,0(a4)
   12688:	00873b83          	ld	s7,8(a4)
   1268c:	8d46                	mv	s10,a7
   1268e:	85e2                	mv	a1,s8
   12690:	8566                	mv	a0,s9
   12692:	ec46                	sd	a7,24(sp)
   12694:	e81a                	sd	t1,16(sp)
   12696:	46b030ef          	jal	ra,16300 <__fixunstfsi>
   1269a:	00ad2023          	sw	a0,0(s10)
   1269e:	2501                	sext.w	a0,a0
   126a0:	53b030ef          	jal	ra,163da <__floatunsitf>
   126a4:	862a                	mv	a2,a0
   126a6:	86ae                	mv	a3,a1
   126a8:	8566                	mv	a0,s9
   126aa:	85e2                	mv	a1,s8
   126ac:	1b8030ef          	jal	ra,15864 <__subtf3>
   126b0:	866e                	mv	a2,s11
   126b2:	86de                	mv	a3,s7
   126b4:	27f020ef          	jal	ra,15132 <__multf3>
   126b8:	4601                	li	a2,0
   126ba:	4681                	li	a3,0
   126bc:	8caa                	mv	s9,a0
   126be:	8c2e                	mv	s8,a1
   126c0:	1e5020ef          	jal	ra,150a4 <__eqtf2>
   126c4:	6342                	ld	t1,16(sp)
   126c6:	68e2                	ld	a7,24(sp)
   126c8:	0d11                	addi	s10,s10,4
   126ca:	f171                	bnez	a0,1268e <fmt_fp+0x4fe>
   126cc:	3b9ad537          	lui	a0,0x3b9ad
   126d0:	8bc6                	mv	s7,a7
   126d2:	4701                	li	a4,0
   126d4:	4e75                	li	t3,29
   126d6:	a0050513          	addi	a0,a0,-1536 # 3b9aca00 <__BSS_END__+0x3b992cf8>
   126da:	14604263          	bgtz	t1,1281e <fmt_fp+0x68e>
   126de:	cb11                	beqz	a4,126f2 <fmt_fp+0x562>
   126e0:	6789                	lui	a5,0x2
   126e2:	7779                	lui	a4,0xffffe
   126e4:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   126e8:	97ba                	add	a5,a5,a4
   126ea:	0098                	addi	a4,sp,64
   126ec:	973e                	add	a4,a4,a5
   126ee:	2e672e23          	sw	t1,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45f4>
   126f2:	46a5                	li	a3,9
   126f4:	02d4071b          	addiw	a4,s0,45
   126f8:	02d7573b          	divuw	a4,a4,a3
   126fc:	6789                	lui	a5,0x2
   126fe:	76f9                	lui	a3,0xffffe
   12700:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12704:	97b6                	add	a5,a5,a3
   12706:	0094                	addi	a3,sp,64
   12708:	96be                	add	a3,a3,a5
   1270a:	3b9ade37          	lui	t3,0x3b9ad
   1270e:	2fc6a603          	lw	a2,764(a3) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45f4>
   12712:	5f5d                	li	t5,-9
   12714:	4681                	li	a3,0
   12716:	4f85                	li	t6,1
   12718:	a00e0e1b          	addiw	t3,t3,-1536
   1271c:	06600293          	li	t0,102
   12720:	2705                	addiw	a4,a4,1
   12722:	1702                	slli	a4,a4,0x20
   12724:	9301                	srli	a4,a4,0x20
   12726:	00271e93          	slli	t4,a4,0x2
   1272a:	14064363          	bltz	a2,12870 <fmt_fp+0x6e0>
   1272e:	ca91                	beqz	a3,12742 <fmt_fp+0x5b2>
   12730:	6789                	lui	a5,0x2
   12732:	7779                	lui	a4,0xffffe
   12734:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12738:	97ba                	add	a5,a5,a4
   1273a:	0098                	addi	a4,sp,64
   1273c:	973e                	add	a4,a4,a5
   1273e:	2ec72e23          	sw	a2,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45f4>
   12742:	4301                	li	t1,0
   12744:	01abfe63          	bgeu	s7,s10,12760 <fmt_fp+0x5d0>
   12748:	41788733          	sub	a4,a7,s7
   1274c:	000ba683          	lw	a3,0(s7)
   12750:	8709                	srai	a4,a4,0x2
   12752:	4325                	li	t1,9
   12754:	02e3033b          	mulw	t1,t1,a4
   12758:	4629                	li	a2,10
   1275a:	4729                	li	a4,10
   1275c:	16e6fc63          	bgeu	a3,a4,128d4 <fmt_fp+0x744>
   12760:	6782                	ld	a5,0(sp)
   12762:	06700613          	li	a2,103
   12766:	4701                	li	a4,0
   12768:	f9a78693          	addi	a3,a5,-102
   1276c:	00d036b3          	snez	a3,a3
   12770:	026686bb          	mulw	a3,a3,t1
   12774:	40d406bb          	subw	a3,s0,a3
   12778:	00c79463          	bne	a5,a2,12780 <fmt_fp+0x5f0>
   1277c:	00803733          	snez	a4,s0
   12780:	40e6863b          	subw	a2,a3,a4
   12784:	411d0733          	sub	a4,s10,a7
   12788:	8709                	srai	a4,a4,0x2
   1278a:	177d                	addi	a4,a4,-1
   1278c:	45a5                	li	a1,9
   1278e:	02b70733          	mul	a4,a4,a1
   12792:	1ae65b63          	bge	a2,a4,12948 <fmt_fp+0x7b8>
   12796:	00024737          	lui	a4,0x24
   1279a:	9f31                	addw	a4,a4,a2
   1279c:	4625                	li	a2,9
   1279e:	02c74c3b          	divw	s8,a4,a2
   127a2:	76c1                	lui	a3,0xffff0
   127a4:	0691                	addi	a3,a3,4
   127a6:	45a9                	li	a1,10
   127a8:	02c7673b          	remw	a4,a4,a2
   127ac:	0c0a                	slli	s8,s8,0x2
   127ae:	9c36                	add	s8,s8,a3
   127b0:	9c46                	add	s8,s8,a7
   127b2:	46a9                	li	a3,10
   127b4:	4625                	li	a2,9
   127b6:	2705                	addiw	a4,a4,1
   127b8:	12c71263          	bne	a4,a2,128dc <fmt_fp+0x74c>
   127bc:	000c2d83          	lw	s11,0(s8)
   127c0:	00068e1b          	sext.w	t3,a3
   127c4:	02ddf63b          	remuw	a2,s11,a3
   127c8:	8532                	mv	a0,a2
   127ca:	e609                	bnez	a2,127d4 <fmt_fp+0x644>
   127cc:	004c0713          	addi	a4,s8,4
   127d0:	16ed0863          	beq	s10,a4,12940 <fmt_fp+0x7b0>
   127d4:	03cdd73b          	divuw	a4,s11,t3
   127d8:	8b05                	andi	a4,a4,1
   127da:	ef09                	bnez	a4,127f4 <fmt_fp+0x664>
   127dc:	3b9ad737          	lui	a4,0x3b9ad
   127e0:	a0070713          	addi	a4,a4,-1536 # 3b9aca00 <__BSS_END__+0x3b992cf8>
   127e4:	10e69063          	bne	a3,a4,128e4 <fmt_fp+0x754>
   127e8:	0f8bfe63          	bgeu	s7,s8,128e4 <fmt_fp+0x754>
   127ec:	ffcc2703          	lw	a4,-4(s8)
   127f0:	8b05                	andi	a4,a4,1
   127f2:	cb6d                	beqz	a4,128e4 <fmt_fp+0x754>
   127f4:	00004597          	auipc	a1,0x4
   127f8:	0dc58593          	addi	a1,a1,220 # 168d0 <small_cnt_tab+0x1d0>
   127fc:	8685                	srai	a3,a3,0x1
   127fe:	6198                	ld	a4,0(a1)
   12800:	0085bc83          	ld	s9,8(a1)
   12804:	0ed66563          	bltu	a2,a3,128ee <fmt_fp+0x75e>
   12808:	00c69663          	bne	a3,a2,12814 <fmt_fp+0x684>
   1280c:	004c0693          	addi	a3,s8,4
   12810:	2add0f63          	beq	s10,a3,12ace <fmt_fp+0x93e>
   12814:	00004697          	auipc	a3,0x4
   12818:	0fc68693          	addi	a3,a3,252 # 16910 <small_cnt_tab+0x210>
   1281c:	a8e9                	j	128f6 <fmt_fp+0x766>
   1281e:	0003061b          	sext.w	a2,t1
   12822:	006e5363          	bge	t3,t1,12828 <fmt_fp+0x698>
   12826:	4675                	li	a2,29
   12828:	ffcd0593          	addi	a1,s10,-4
   1282c:	4681                	li	a3,0
   1282e:	0175ff63          	bgeu	a1,s7,1284c <fmt_fp+0x6bc>
   12832:	c681                	beqz	a3,1283a <fmt_fp+0x6aa>
   12834:	fedbae23          	sw	a3,-4(s7)
   12838:	1bf1                	addi	s7,s7,-4
   1283a:	01abf563          	bgeu	s7,s10,12844 <fmt_fp+0x6b4>
   1283e:	ffcd2703          	lw	a4,-4(s10)
   12842:	c70d                	beqz	a4,1286c <fmt_fp+0x6dc>
   12844:	40c3033b          	subw	t1,t1,a2
   12848:	4705                	li	a4,1
   1284a:	bd41                	j	126da <fmt_fp+0x54a>
   1284c:	0005e703          	lwu	a4,0(a1)
   12850:	1682                	slli	a3,a3,0x20
   12852:	9281                	srli	a3,a3,0x20
   12854:	00c71733          	sll	a4,a4,a2
   12858:	9736                	add	a4,a4,a3
   1285a:	02a776b3          	remu	a3,a4,a0
   1285e:	15f1                	addi	a1,a1,-4
   12860:	02a75733          	divu	a4,a4,a0
   12864:	c1d4                	sw	a3,4(a1)
   12866:	0007069b          	sext.w	a3,a4
   1286a:	b7d1                	j	1282e <fmt_fp+0x69e>
   1286c:	1d71                	addi	s10,s10,-4
   1286e:	b7f1                	j	1283a <fmt_fp+0x6aa>
   12870:	45a5                	li	a1,9
   12872:	01e64463          	blt	a2,t5,1287a <fmt_fp+0x6ea>
   12876:	40c005bb          	negw	a1,a2
   1287a:	00bf93bb          	sllw	t2,t6,a1
   1287e:	33fd                	addiw	t2,t2,-1
   12880:	40be5c3b          	sraw	s8,t3,a1
   12884:	86de                	mv	a3,s7
   12886:	4501                	li	a0,0
   12888:	03a6e963          	bltu	a3,s10,128ba <fmt_fp+0x72a>
   1288c:	000ba683          	lw	a3,0(s7)
   12890:	e291                	bnez	a3,12894 <fmt_fp+0x704>
   12892:	0b91                	addi	s7,s7,4
   12894:	c501                	beqz	a0,1289c <fmt_fp+0x70c>
   12896:	00ad2023          	sw	a0,0(s10)
   1289a:	0d11                	addi	s10,s10,4
   1289c:	6782                	ld	a5,0(sp)
   1289e:	86c6                	mv	a3,a7
   128a0:	00578363          	beq	a5,t0,128a6 <fmt_fp+0x716>
   128a4:	86de                	mv	a3,s7
   128a6:	40dd0533          	sub	a0,s10,a3
   128aa:	8509                	srai	a0,a0,0x2
   128ac:	00a75463          	bge	a4,a0,128b4 <fmt_fp+0x724>
   128b0:	01d68d33          	add	s10,a3,t4
   128b4:	9e2d                	addw	a2,a2,a1
   128b6:	4685                	li	a3,1
   128b8:	bd8d                	j	1272a <fmt_fp+0x59a>
   128ba:	0006a303          	lw	t1,0(a3)
   128be:	00b35cbb          	srlw	s9,t1,a1
   128c2:	00ac853b          	addw	a0,s9,a0
   128c6:	00737333          	and	t1,t1,t2
   128ca:	c288                	sw	a0,0(a3)
   128cc:	0383053b          	mulw	a0,t1,s8
   128d0:	0691                	addi	a3,a3,4
   128d2:	bf5d                	j	12888 <fmt_fp+0x6f8>
   128d4:	02e6073b          	mulw	a4,a2,a4
   128d8:	2305                	addiw	t1,t1,1
   128da:	b549                	j	1275c <fmt_fp+0x5cc>
   128dc:	02d586bb          	mulw	a3,a1,a3
   128e0:	2705                	addiw	a4,a4,1
   128e2:	bdd9                	j	127b8 <fmt_fp+0x628>
   128e4:	00004597          	auipc	a1,0x4
   128e8:	ffc58593          	addi	a1,a1,-4 # 168e0 <small_cnt_tab+0x1e0>
   128ec:	bf01                	j	127fc <fmt_fp+0x66c>
   128ee:	00004697          	auipc	a3,0x4
   128f2:	00268693          	addi	a3,a3,2 # 168f0 <small_cnt_tab+0x1f0>
   128f6:	6290                	ld	a2,0(a3)
   128f8:	6694                	ld	a3,8(a3)
   128fa:	000a0d63          	beqz	s4,12914 <fmt_fp+0x784>
   128fe:	000ace83          	lbu	t4,0(s5)
   12902:	02d00593          	li	a1,45
   12906:	00be9763          	bne	t4,a1,12914 <fmt_fp+0x784>
   1290a:	55fd                	li	a1,-1
   1290c:	15fe                	slli	a1,a1,0x3f
   1290e:	00bcccb3          	xor	s9,s9,a1
   12912:	8ead                	xor	a3,a3,a1
   12914:	40ad8dbb          	subw	s11,s11,a0
   12918:	85e6                	mv	a1,s9
   1291a:	853a                	mv	a0,a4
   1291c:	f446                	sd	a7,40(sp)
   1291e:	ec72                	sd	t3,24(sp)
   12920:	f01a                	sd	t1,32(sp)
   12922:	e83a                	sd	a4,16(sp)
   12924:	565010ef          	jal	ra,14688 <__addtf3>
   12928:	6742                	ld	a4,16(sp)
   1292a:	86e6                	mv	a3,s9
   1292c:	863a                	mv	a2,a4
   1292e:	776020ef          	jal	ra,150a4 <__eqtf2>
   12932:	6e62                	ld	t3,24(sp)
   12934:	78a2                	ld	a7,40(sp)
   12936:	1a051163          	bnez	a0,12ad8 <fmt_fp+0x948>
   1293a:	7302                	ld	t1,32(sp)
   1293c:	01bc2023          	sw	s11,0(s8)
   12940:	0c11                	addi	s8,s8,4
   12942:	01ac7363          	bgeu	s8,s10,12948 <fmt_fp+0x7b8>
   12946:	8d62                	mv	s10,s8
   12948:	01abf663          	bgeu	s7,s10,12954 <fmt_fp+0x7c4>
   1294c:	ffcd2703          	lw	a4,-4(s10)
   12950:	1c070e63          	beqz	a4,12b2c <fmt_fp+0x99c>
   12954:	6782                	ld	a5,0(sp)
   12956:	06700713          	li	a4,103
   1295a:	04e79d63          	bne	a5,a4,129b4 <fmt_fp+0x824>
   1295e:	e011                	bnez	s0,12962 <fmt_fp+0x7d2>
   12960:	4405                	li	s0,1
   12962:	1c835763          	bge	t1,s0,12b30 <fmt_fp+0x9a0>
   12966:	5771                	li	a4,-4
   12968:	1ce34463          	blt	t1,a4,12b30 <fmt_fp+0x9a0>
   1296c:	0013071b          	addiw	a4,t1,1
   12970:	3b7d                	addiw	s6,s6,-1
   12972:	9c19                	subw	s0,s0,a4
   12974:	0089f713          	andi	a4,s3,8
   12978:	ef15                	bnez	a4,129b4 <fmt_fp+0x824>
   1297a:	46a5                	li	a3,9
   1297c:	01abf663          	bgeu	s7,s10,12988 <fmt_fp+0x7f8>
   12980:	ffcd2603          	lw	a2,-4(s10)
   12984:	1c061063          	bnez	a2,12b44 <fmt_fp+0x9b4>
   12988:	411d0733          	sub	a4,s10,a7
   1298c:	8709                	srai	a4,a4,0x2
   1298e:	4625                	li	a2,9
   12990:	177d                	addi	a4,a4,-1
   12992:	02c70733          	mul	a4,a4,a2
   12996:	06600593          	li	a1,102
   1299a:	020b6613          	ori	a2,s6,32
   1299e:	1ab61763          	bne	a2,a1,12b4c <fmt_fp+0x9bc>
   129a2:	8f15                	sub	a4,a4,a3
   129a4:	00075363          	bgez	a4,129aa <fmt_fp+0x81a>
   129a8:	4701                	li	a4,0
   129aa:	00e45363          	bge	s0,a4,129b0 <fmt_fp+0x820>
   129ae:	8722                	mv	a4,s0
   129b0:	0007041b          	sext.w	s0,a4
   129b4:	80000737          	lui	a4,0x80000
   129b8:	ffd74713          	xori	a4,a4,-3
   129bc:	b48741e3          	blt	a4,s0,124fe <fmt_fp+0x36e>
   129c0:	0089fc93          	andi	s9,s3,8
   129c4:	01946c33          	or	s8,s0,s9
   129c8:	0009879b          	sext.w	a5,s3
   129cc:	018036b3          	snez	a3,s8
   129d0:	0014071b          	addiw	a4,s0,1
   129d4:	80000637          	lui	a2,0x80000
   129d8:	9f35                	addw	a4,a4,a3
   129da:	fff64613          	not	a2,a2
   129de:	e03e                	sd	a5,0(sp)
   129e0:	020b6d93          	ori	s11,s6,32
   129e4:	06600593          	li	a1,102
   129e8:	9e19                	subw	a2,a2,a4
   129ea:	16bd9363          	bne	s11,a1,12b50 <fmt_fp+0x9c0>
   129ee:	b06648e3          	blt	a2,t1,124fe <fmt_fp+0x36e>
   129f2:	00605463          	blez	t1,129fa <fmt_fp+0x86a>
   129f6:	0067073b          	addw	a4,a4,t1
   129fa:	800006b7          	lui	a3,0x80000
   129fe:	1c0a1b63          	bnez	s4,12bd4 <fmt_fp+0xa44>
   12a02:	fff6c693          	not	a3,a3
   12a06:	ec46                	sd	a7,24(sp)
   12a08:	2681                	sext.w	a3,a3
   12a0a:	aee6cae3          	blt	a3,a4,124fe <fmt_fp+0x36e>
   12a0e:	01470b3b          	addw	s6,a4,s4
   12a12:	86da                	mv	a3,s6
   12a14:	874e                	mv	a4,s3
   12a16:	864a                	mv	a2,s2
   12a18:	02000593          	li	a1,32
   12a1c:	8526                	mv	a0,s1
   12a1e:	c85a                	sw	s6,16(sp)
   12a20:	ef6ff0ef          	jal	ra,12116 <pad>
   12a24:	8652                	mv	a2,s4
   12a26:	85d6                	mv	a1,s5
   12a28:	8526                	mv	a0,s1
   12a2a:	ed8ff0ef          	jal	ra,12102 <out>
   12a2e:	6782                	ld	a5,0(sp)
   12a30:	6741                	lui	a4,0x10
   12a32:	86da                	mv	a3,s6
   12a34:	8f3d                	xor	a4,a4,a5
   12a36:	864a                	mv	a2,s2
   12a38:	03000593          	li	a1,48
   12a3c:	8526                	mv	a0,s1
   12a3e:	ed8ff0ef          	jal	ra,12116 <pad>
   12a42:	06600713          	li	a4,102
   12a46:	68e2                	ld	a7,24(sp)
   12a48:	24ed9b63          	bne	s11,a4,12c9e <fmt_fp+0xb0e>
   12a4c:	89c6                	mv	s3,a7
   12a4e:	011bf363          	bgeu	s7,a7,12a54 <fmt_fp+0x8c4>
   12a52:	89de                	mv	s3,s7
   12a54:	7a79                	lui	s4,0xffffe
   12a56:	6709                	lui	a4,0x2
   12a58:	310a0b93          	addi	s7,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe4608>
   12a5c:	d1070793          	addi	a5,a4,-752 # 1d10 <exit-0xe410>
   12a60:	97de                	add	a5,a5,s7
   12a62:	0094                	addi	a3,sp,64
   12a64:	00d78bb3          	add	s7,a5,a3
   12a68:	d1070793          	addi	a5,a4,-752
   12a6c:	97d2                	add	a5,a5,s4
   12a6e:	8cce                	mv	s9,s3
   12a70:	009b8d93          	addi	s11,s7,9
   12a74:	03000a93          	li	s5,48
   12a78:	00d78a33          	add	s4,a5,a3
   12a7c:	1598ff63          	bgeu	a7,s9,12bda <fmt_fp+0xa4a>
   12a80:	00188693          	addi	a3,a7,1
   12a84:	ffd98713          	addi	a4,s3,-3
   12a88:	4601                	li	a2,0
   12a8a:	00e6e763          	bltu	a3,a4,12a98 <fmt_fp+0x908>
   12a8e:	0891                	addi	a7,a7,4
   12a90:	413888b3          	sub	a7,a7,s3
   12a94:	ffc8f613          	andi	a2,a7,-4
   12a98:	99b2                	add	s3,s3,a2
   12a9a:	200c0063          	beqz	s8,12c9a <fmt_fp+0xb0a>
   12a9e:	4605                	li	a2,1
   12aa0:	00004597          	auipc	a1,0x4
   12aa4:	d0058593          	addi	a1,a1,-768 # 167a0 <small_cnt_tab+0xa0>
   12aa8:	8526                	mv	a0,s1
   12aaa:	e58ff0ef          	jal	ra,12102 <out>
   12aae:	7a79                	lui	s4,0xffffe
   12ab0:	6789                	lui	a5,0x2
   12ab2:	310a0a13          	addi	s4,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe4608>
   12ab6:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12aba:	97d2                	add	a5,a5,s4
   12abc:	0098                	addi	a4,sp,64
   12abe:	00e78a33          	add	s4,a5,a4
   12ac2:	009a0a93          	addi	s5,s4,9
   12ac6:	03000b93          	li	s7,48
   12aca:	4ca5                	li	s9,9
   12acc:	a269                	j	12c56 <fmt_fp+0xac6>
   12ace:	00004697          	auipc	a3,0x4
   12ad2:	e3268693          	addi	a3,a3,-462 # 16900 <small_cnt_tab+0x200>
   12ad6:	b505                	j	128f6 <fmt_fp+0x766>
   12ad8:	01be0e3b          	addw	t3,t3,s11
   12adc:	3b9ad737          	lui	a4,0x3b9ad
   12ae0:	01cc2023          	sw	t3,0(s8)
   12ae4:	9ff70713          	addi	a4,a4,-1537 # 3b9ac9ff <__BSS_END__+0x3b992cf7>
   12ae8:	000c2683          	lw	a3,0(s8)
   12aec:	02d76263          	bltu	a4,a3,12b10 <fmt_fp+0x980>
   12af0:	41788733          	sub	a4,a7,s7
   12af4:	000ba683          	lw	a3,0(s7)
   12af8:	8709                	srai	a4,a4,0x2
   12afa:	4325                	li	t1,9
   12afc:	02e3033b          	mulw	t1,t1,a4
   12b00:	4629                	li	a2,10
   12b02:	4729                	li	a4,10
   12b04:	e2e6eee3          	bltu	a3,a4,12940 <fmt_fp+0x7b0>
   12b08:	2305                	addiw	t1,t1,1
   12b0a:	02e6073b          	mulw	a4,a2,a4
   12b0e:	bfdd                	j	12b04 <fmt_fp+0x974>
   12b10:	1c71                	addi	s8,s8,-4
   12b12:	000c2223          	sw	zero,4(s8)
   12b16:	017c7563          	bgeu	s8,s7,12b20 <fmt_fp+0x990>
   12b1a:	fe0bae23          	sw	zero,-4(s7)
   12b1e:	1bf1                	addi	s7,s7,-4
   12b20:	000c2683          	lw	a3,0(s8)
   12b24:	2685                	addiw	a3,a3,1
   12b26:	00dc2023          	sw	a3,0(s8)
   12b2a:	bf7d                	j	12ae8 <fmt_fp+0x958>
   12b2c:	1d71                	addi	s10,s10,-4
   12b2e:	bd29                	j	12948 <fmt_fp+0x7b8>
   12b30:	3b79                	addiw	s6,s6,-2
   12b32:	347d                	addiw	s0,s0,-1
   12b34:	b581                	j	12974 <fmt_fp+0x7e4>
   12b36:	02e5073b          	mulw	a4,a0,a4
   12b3a:	2685                	addiw	a3,a3,1
   12b3c:	02e675bb          	remuw	a1,a2,a4
   12b40:	d9fd                	beqz	a1,12b36 <fmt_fp+0x9a6>
   12b42:	b599                	j	12988 <fmt_fp+0x7f8>
   12b44:	4681                	li	a3,0
   12b46:	4729                	li	a4,10
   12b48:	4529                	li	a0,10
   12b4a:	bfcd                	j	12b3c <fmt_fp+0x9ac>
   12b4c:	971a                	add	a4,a4,t1
   12b4e:	bd91                	j	129a2 <fmt_fp+0x812>
   12b50:	d43a                	sw	a4,40(sp)
   12b52:	6709                	lui	a4,0x2
   12b54:	77f9                	lui	a5,0xffffe
   12b56:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   12b5a:	973e                	add	a4,a4,a5
   12b5c:	009c                	addi	a5,sp,64
   12b5e:	97ba                	add	a5,a5,a4
   12b60:	41f3571b          	sraiw	a4,t1,0x1f
   12b64:	30c78793          	addi	a5,a5,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe4604>
   12b68:	00e34533          	xor	a0,t1,a4
   12b6c:	85be                	mv	a1,a5
   12b6e:	9d19                	subw	a0,a0,a4
   12b70:	f032                	sd	a2,32(sp)
   12b72:	ec46                	sd	a7,24(sp)
   12b74:	e81a                	sd	t1,16(sp)
   12b76:	e43e                	sd	a5,8(sp)
   12b78:	d22ff0ef          	jal	ra,1209a <fmt_u>
   12b7c:	67a2                	ld	a5,8(sp)
   12b7e:	6342                	ld	t1,16(sp)
   12b80:	68e2                	ld	a7,24(sp)
   12b82:	7602                	ld	a2,32(sp)
   12b84:	56a2                	lw	a3,40(sp)
   12b86:	4705                	li	a4,1
   12b88:	03000e13          	li	t3,48
   12b8c:	40a785b3          	sub	a1,a5,a0
   12b90:	02b75e63          	bge	a4,a1,12bcc <fmt_fp+0xa3c>
   12b94:	02d00713          	li	a4,45
   12b98:	00034463          	bltz	t1,12ba0 <fmt_fp+0xa10>
   12b9c:	02b00713          	li	a4,43
   12ba0:	ffe50793          	addi	a5,a0,-2
   12ba4:	e43e                	sd	a5,8(sp)
   12ba6:	6789                	lui	a5,0x2
   12ba8:	fee50fa3          	sb	a4,-1(a0)
   12bac:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12bb0:	7779                	lui	a4,0xffffe
   12bb2:	97ba                	add	a5,a5,a4
   12bb4:	0098                	addi	a4,sp,64
   12bb6:	973e                	add	a4,a4,a5
   12bb8:	67a2                	ld	a5,8(sp)
   12bba:	30c70713          	addi	a4,a4,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe4604>
   12bbe:	ff650f23          	sb	s6,-2(a0)
   12bc2:	8f1d                	sub	a4,a4,a5
   12bc4:	92e64de3          	blt	a2,a4,124fe <fmt_fp+0x36e>
   12bc8:	9f35                	addw	a4,a4,a3
   12bca:	bd05                	j	129fa <fmt_fp+0x86a>
   12bcc:	157d                	addi	a0,a0,-1
   12bce:	01c50023          	sb	t3,0(a0)
   12bd2:	bf6d                	j	12b8c <fmt_fp+0x9fc>
   12bd4:	ffe6c693          	xori	a3,a3,-2
   12bd8:	b53d                	j	12a06 <fmt_fp+0x876>
   12bda:	000ce503          	lwu	a0,0(s9)
   12bde:	85ee                	mv	a1,s11
   12be0:	e446                	sd	a7,8(sp)
   12be2:	cb8ff0ef          	jal	ra,1209a <fmt_u>
   12be6:	68a2                	ld	a7,8(sp)
   12be8:	85aa                	mv	a1,a0
   12bea:	872a                	mv	a4,a0
   12bec:	013c9c63          	bne	s9,s3,12c04 <fmt_fp+0xa74>
   12bf0:	03b51263          	bne	a0,s11,12c14 <fmt_fp+0xa84>
   12bf4:	315a0c23          	sb	s5,792(s4)
   12bf8:	008b8593          	addi	a1,s7,8
   12bfc:	a821                	j	12c14 <fmt_fp+0xa84>
   12bfe:	177d                	addi	a4,a4,-1
   12c00:	01570023          	sb	s5,0(a4)
   12c04:	feebede3          	bltu	s7,a4,12bfe <fmt_fp+0xa6e>
   12c08:	4701                	li	a4,0
   12c0a:	0175e463          	bltu	a1,s7,12c12 <fmt_fp+0xa82>
   12c0e:	40bb8733          	sub	a4,s7,a1
   12c12:	95ba                	add	a1,a1,a4
   12c14:	40bd8633          	sub	a2,s11,a1
   12c18:	8526                	mv	a0,s1
   12c1a:	e446                	sd	a7,8(sp)
   12c1c:	ce6ff0ef          	jal	ra,12102 <out>
   12c20:	68a2                	ld	a7,8(sp)
   12c22:	0c91                	addi	s9,s9,4
   12c24:	bda1                	j	12a7c <fmt_fp+0x8ec>
   12c26:	0009e503          	lwu	a0,0(s3)
   12c2a:	85d6                	mv	a1,s5
   12c2c:	c6eff0ef          	jal	ra,1209a <fmt_u>
   12c30:	872a                	mv	a4,a0
   12c32:	06ea6063          	bltu	s4,a4,12c92 <fmt_fp+0xb02>
   12c36:	4581                	li	a1,0
   12c38:	01456463          	bltu	a0,s4,12c40 <fmt_fp+0xab0>
   12c3c:	40aa05b3          	sub	a1,s4,a0
   12c40:	0004061b          	sext.w	a2,s0
   12c44:	008cd363          	bge	s9,s0,12c4a <fmt_fp+0xaba>
   12c48:	4625                	li	a2,9
   12c4a:	95aa                	add	a1,a1,a0
   12c4c:	8526                	mv	a0,s1
   12c4e:	cb4ff0ef          	jal	ra,12102 <out>
   12c52:	0991                	addi	s3,s3,4
   12c54:	345d                	addiw	s0,s0,-9
   12c56:	01a9f463          	bgeu	s3,s10,12c5e <fmt_fp+0xace>
   12c5a:	fc8046e3          	bgtz	s0,12c26 <fmt_fp+0xa96>
   12c5e:	4701                	li	a4,0
   12c60:	46a5                	li	a3,9
   12c62:	0094061b          	addiw	a2,s0,9
   12c66:	03000593          	li	a1,48
   12c6a:	8526                	mv	a0,s1
   12c6c:	caaff0ef          	jal	ra,12116 <pad>
   12c70:	6782                	ld	a5,0(sp)
   12c72:	6709                	lui	a4,0x2
   12c74:	8526                	mv	a0,s1
   12c76:	8f3d                	xor	a4,a4,a5
   12c78:	86da                	mv	a3,s6
   12c7a:	864a                	mv	a2,s2
   12c7c:	02000593          	li	a1,32
   12c80:	c96ff0ef          	jal	ra,12116 <pad>
   12c84:	4542                	lw	a0,16(sp)
   12c86:	012b5363          	bge	s6,s2,12c8c <fmt_fp+0xafc>
   12c8a:	854a                	mv	a0,s2
   12c8c:	2501                	sext.w	a0,a0
   12c8e:	df8ff06f          	j	12286 <fmt_fp+0xf6>
   12c92:	177d                	addi	a4,a4,-1
   12c94:	01770023          	sb	s7,0(a4) # 2000 <exit-0xe120>
   12c98:	bf69                	j	12c32 <fmt_fp+0xaa2>
   12c9a:	4401                	li	s0,0
   12c9c:	bd09                	j	12aae <fmt_fp+0x91e>
   12c9e:	01abe463          	bltu	s7,s10,12ca6 <fmt_fp+0xb16>
   12ca2:	004b8d13          	addi	s10,s7,4
   12ca6:	7779                	lui	a4,0xffffe
   12ca8:	6689                	lui	a3,0x2
   12caa:	31070993          	addi	s3,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe4608>
   12cae:	d1068793          	addi	a5,a3,-752 # 1d10 <exit-0xe410>
   12cb2:	97ce                	add	a5,a5,s3
   12cb4:	0090                	addi	a2,sp,64
   12cb6:	00c789b3          	add	s3,a5,a2
   12cba:	d1068793          	addi	a5,a3,-752
   12cbe:	97ba                	add	a5,a5,a4
   12cc0:	97b2                	add	a5,a5,a2
   12cc2:	ec3e                	sd	a5,24(sp)
   12cc4:	00898793          	addi	a5,s3,8
   12cc8:	8a5e                	mv	s4,s7
   12cca:	00998a93          	addi	s5,s3,9
   12cce:	f03e                	sd	a5,32(sp)
   12cd0:	01aa7463          	bgeu	s4,s10,12cd8 <fmt_fp+0xb48>
   12cd4:	02045c63          	bgez	s0,12d0c <fmt_fp+0xb7c>
   12cd8:	0124061b          	addiw	a2,s0,18
   12cdc:	8526                	mv	a0,s1
   12cde:	4701                	li	a4,0
   12ce0:	46c9                	li	a3,18
   12ce2:	03000593          	li	a1,48
   12ce6:	c30ff0ef          	jal	ra,12116 <pad>
   12cea:	6789                	lui	a5,0x2
   12cec:	7679                	lui	a2,0xffffe
   12cee:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12cf2:	97b2                	add	a5,a5,a2
   12cf4:	0098                	addi	a4,sp,64
   12cf6:	00e78633          	add	a2,a5,a4
   12cfa:	67a2                	ld	a5,8(sp)
   12cfc:	30c60613          	addi	a2,a2,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe4604>
   12d00:	8526                	mv	a0,s1
   12d02:	8e1d                	sub	a2,a2,a5
   12d04:	85be                	mv	a1,a5
   12d06:	bfcff0ef          	jal	ra,12102 <out>
   12d0a:	b79d                	j	12c70 <fmt_fp+0xae0>
   12d0c:	000a6503          	lwu	a0,0(s4)
   12d10:	85d6                	mv	a1,s5
   12d12:	b88ff0ef          	jal	ra,1209a <fmt_u>
   12d16:	85aa                	mv	a1,a0
   12d18:	01551863          	bne	a0,s5,12d28 <fmt_fp+0xb98>
   12d1c:	67e2                	ld	a5,24(sp)
   12d1e:	7582                	ld	a1,32(sp)
   12d20:	03000713          	li	a4,48
   12d24:	30e78c23          	sb	a4,792(a5)
   12d28:	00040d9b          	sext.w	s11,s0
   12d2c:	872e                	mv	a4,a1
   12d2e:	037a1963          	bne	s4,s7,12d60 <fmt_fp+0xbd0>
   12d32:	4605                	li	a2,1
   12d34:	8526                	mv	a0,s1
   12d36:	00158c13          	addi	s8,a1,1
   12d3a:	bc8ff0ef          	jal	ra,12102 <out>
   12d3e:	01bce6b3          	or	a3,s9,s11
   12d42:	ca85                	beqz	a3,12d72 <fmt_fp+0xbe2>
   12d44:	4605                	li	a2,1
   12d46:	00004597          	auipc	a1,0x4
   12d4a:	a5a58593          	addi	a1,a1,-1446 # 167a0 <small_cnt_tab+0xa0>
   12d4e:	8526                	mv	a0,s1
   12d50:	bb2ff0ef          	jal	ra,12102 <out>
   12d54:	a839                	j	12d72 <fmt_fp+0xbe2>
   12d56:	177d                	addi	a4,a4,-1
   12d58:	03000793          	li	a5,48
   12d5c:	00f70023          	sb	a5,0(a4)
   12d60:	fee9ebe3          	bltu	s3,a4,12d56 <fmt_fp+0xbc6>
   12d64:	4701                	li	a4,0
   12d66:	0135e463          	bltu	a1,s3,12d6e <fmt_fp+0xbde>
   12d6a:	40b98733          	sub	a4,s3,a1
   12d6e:	00e58c33          	add	s8,a1,a4
   12d72:	418a86b3          	sub	a3,s5,s8
   12d76:	8622                	mv	a2,s0
   12d78:	0086d363          	bge	a3,s0,12d7e <fmt_fp+0xbee>
   12d7c:	8636                	mv	a2,a3
   12d7e:	85e2                	mv	a1,s8
   12d80:	8526                	mv	a0,s1
   12d82:	f436                	sd	a3,40(sp)
   12d84:	b7eff0ef          	jal	ra,12102 <out>
   12d88:	76a2                	ld	a3,40(sp)
   12d8a:	0a11                	addi	s4,s4,4
   12d8c:	40dd843b          	subw	s0,s11,a3
   12d90:	b781                	j	12cd0 <fmt_fp+0xb40>

0000000000012d92 <printf_core>:
   12d92:	800007b7          	lui	a5,0x80000
   12d96:	716d                	addi	sp,sp,-272
   12d98:	fff7c793          	not	a5,a5
   12d9c:	cc3e                	sw	a5,24(sp)
   12d9e:	67cd                	lui	a5,0x13
   12da0:	8897879b          	addiw	a5,a5,-1911
   12da4:	e222                	sd	s0,256(sp)
   12da6:	f9ca                	sd	s2,240(sp)
   12da8:	f5ce                	sd	s3,232(sp)
   12daa:	f1d2                	sd	s4,224(sp)
   12dac:	edd6                	sd	s5,216(sp)
   12dae:	e5de                	sd	s7,200(sp)
   12db0:	f56e                	sd	s11,168(sp)
   12db2:	e606                	sd	ra,264(sp)
   12db4:	fda6                	sd	s1,248(sp)
   12db6:	e9da                	sd	s6,208(sp)
   12db8:	e1e2                	sd	s8,192(sp)
   12dba:	fd66                	sd	s9,184(sp)
   12dbc:	f96a                	sd	s10,176(sp)
   12dbe:	842a                	mv	s0,a0
   12dc0:	8a32                	mv	s4,a2
   12dc2:	e036                	sd	a3,0(sp)
   12dc4:	8aba                	mv	s5,a4
   12dc6:	e0ae                	sd	a1,64(sp)
   12dc8:	4d81                	li	s11,0
   12dca:	4901                	li	s2,0
   12dcc:	4b81                	li	s7,0
   12dce:	ce3e                	sw	a5,28(sp)
   12dd0:	00004997          	auipc	s3,0x4
   12dd4:	9d898993          	addi	s3,s3,-1576 # 167a8 <small_cnt_tab+0xa8>
   12dd8:	6d06                	ld	s10,64(sp)
   12dda:	012d893b          	addw	s2,s11,s2
   12dde:	8c4a                	mv	s8,s2
   12de0:	000d4783          	lbu	a5,0(s10)
   12de4:	5e078863          	beqz	a5,133d4 <printf_core+0x642>
   12de8:	02500713          	li	a4,37
   12dec:	6d86                	ld	s11,64(sp)
   12dee:	000dc783          	lbu	a5,0(s11)
   12df2:	c399                	beqz	a5,12df8 <printf_core+0x66>
   12df4:	00e79563          	bne	a5,a4,12dfe <printf_core+0x6c>
   12df8:	02500713          	li	a4,37
   12dfc:	a039                	j	12e0a <printf_core+0x78>
   12dfe:	0d85                	addi	s11,s11,1
   12e00:	e0ee                	sd	s11,64(sp)
   12e02:	b7ed                	j	12dec <printf_core+0x5a>
   12e04:	0789                	addi	a5,a5,2
   12e06:	0d85                	addi	s11,s11,1
   12e08:	e0be                	sd	a5,64(sp)
   12e0a:	6786                	ld	a5,64(sp)
   12e0c:	0007c683          	lbu	a3,0(a5) # 13000 <printf_core+0x26e>
   12e10:	00e69663          	bne	a3,a4,12e1c <printf_core+0x8a>
   12e14:	0017c683          	lbu	a3,1(a5)
   12e18:	fee686e3          	beq	a3,a4,12e04 <printf_core+0x72>
   12e1c:	47e2                	lw	a5,24(sp)
   12e1e:	41ad8db3          	sub	s11,s11,s10
   12e22:	418787bb          	subw	a5,a5,s8
   12e26:	e43e                	sd	a5,8(sp)
   12e28:	55b7c963          	blt	a5,s11,1337a <printf_core+0x5e8>
   12e2c:	2d81                	sext.w	s11,s11
   12e2e:	c411                	beqz	s0,12e3a <printf_core+0xa8>
   12e30:	866e                	mv	a2,s11
   12e32:	85ea                	mv	a1,s10
   12e34:	8522                	mv	a0,s0
   12e36:	accff0ef          	jal	ra,12102 <out>
   12e3a:	520d9d63          	bnez	s11,13374 <printf_core+0x5e2>
   12e3e:	6706                	ld	a4,64(sp)
   12e40:	47a5                	li	a5,9
   12e42:	00174683          	lbu	a3,1(a4)
   12e46:	fd06869b          	addiw	a3,a3,-48
   12e4a:	12d7ed63          	bltu	a5,a3,12f84 <printf_core+0x1f2>
   12e4e:	00274603          	lbu	a2,2(a4)
   12e52:	02400793          	li	a5,36
   12e56:	12f61763          	bne	a2,a5,12f84 <printf_core+0x1f2>
   12e5a:	070d                	addi	a4,a4,3
   12e5c:	4b85                	li	s7,1
   12e5e:	4b01                	li	s6,0
   12e60:	487d                	li	a6,31
   12e62:	4305                	li	t1,1
   12e64:	e0ba                	sd	a4,64(sp)
   12e66:	00074503          	lbu	a0,0(a4)
   12e6a:	fe05061b          	addiw	a2,a0,-32
   12e6e:	00c86863          	bltu	a6,a2,12e7e <printf_core+0xec>
   12e72:	47f2                	lw	a5,28(sp)
   12e74:	00c7d5bb          	srlw	a1,a5,a2
   12e78:	8985                	andi	a1,a1,1
   12e7a:	10059863          	bnez	a1,12f8a <printf_core+0x1f8>
   12e7e:	02a00613          	li	a2,42
   12e82:	12c51f63          	bne	a0,a2,12fc0 <printf_core+0x22e>
   12e86:	00174603          	lbu	a2,1(a4)
   12e8a:	45a5                	li	a1,9
   12e8c:	fd06051b          	addiw	a0,a2,-48
   12e90:	10a5e563          	bltu	a1,a0,12f9a <printf_core+0x208>
   12e94:	00274503          	lbu	a0,2(a4)
   12e98:	02400593          	li	a1,36
   12e9c:	0eb51f63          	bne	a0,a1,12f9a <printf_core+0x208>
   12ea0:	060a                	slli	a2,a2,0x2
   12ea2:	9656                	add	a2,a2,s5
   12ea4:	45a9                	li	a1,10
   12ea6:	f4b62023          	sw	a1,-192(a2)
   12eaa:	00174603          	lbu	a2,1(a4)
   12eae:	6782                	ld	a5,0(sp)
   12eb0:	070d                	addi	a4,a4,3
   12eb2:	0612                	slli	a2,a2,0x4
   12eb4:	963e                	add	a2,a2,a5
   12eb6:	d0062483          	lw	s1,-768(a2)
   12eba:	4b85                	li	s7,1
   12ebc:	e0ba                	sd	a4,64(sp)
   12ebe:	0004d763          	bgez	s1,12ecc <printf_core+0x13a>
   12ec2:	6709                	lui	a4,0x2
   12ec4:	00eb6b33          	or	s6,s6,a4
   12ec8:	409004bb          	negw	s1,s1
   12ecc:	6706                	ld	a4,64(sp)
   12ece:	02e00613          	li	a2,46
   12ed2:	00074583          	lbu	a1,0(a4) # 2000 <exit-0xe120>
   12ed6:	12c59663          	bne	a1,a2,13002 <printf_core+0x270>
   12eda:	00174583          	lbu	a1,1(a4)
   12ede:	02a00613          	li	a2,42
   12ee2:	10c59663          	bne	a1,a2,12fee <printf_core+0x25c>
   12ee6:	00274603          	lbu	a2,2(a4)
   12eea:	45a5                	li	a1,9
   12eec:	fd06051b          	addiw	a0,a2,-48
   12ef0:	0ea5e163          	bltu	a1,a0,12fd2 <printf_core+0x240>
   12ef4:	00374503          	lbu	a0,3(a4)
   12ef8:	02400593          	li	a1,36
   12efc:	0cb51b63          	bne	a0,a1,12fd2 <printf_core+0x240>
   12f00:	060a                	slli	a2,a2,0x2
   12f02:	9656                	add	a2,a2,s5
   12f04:	45a9                	li	a1,10
   12f06:	f4b62023          	sw	a1,-192(a2)
   12f0a:	00274603          	lbu	a2,2(a4)
   12f0e:	6782                	ld	a5,0(sp)
   12f10:	0711                	addi	a4,a4,4
   12f12:	0612                	slli	a2,a2,0x4
   12f14:	963e                	add	a2,a2,a5
   12f16:	d0062c83          	lw	s9,-768(a2)
   12f1a:	fffcce13          	not	t3,s9
   12f1e:	e0ba                	sd	a4,64(sp)
   12f20:	01fe5e1b          	srliw	t3,t3,0x1f
   12f24:	4701                	li	a4,0
   12f26:	03900e93          	li	t4,57
   12f2a:	03a00313          	li	t1,58
   12f2e:	451d                	li	a0,7
   12f30:	6806                	ld	a6,64(sp)
   12f32:	00084603          	lbu	a2,0(a6) # 1000 <exit-0xf120>
   12f36:	fbf6061b          	addiw	a2,a2,-65
   12f3a:	06cee263          	bltu	t4,a2,12f9e <printf_core+0x20c>
   12f3e:	00180613          	addi	a2,a6,1
   12f42:	e0b2                	sd	a2,64(sp)
   12f44:	02071613          	slli	a2,a4,0x20
   12f48:	9201                	srli	a2,a2,0x20
   12f4a:	02660633          	mul	a2,a2,t1
   12f4e:	00084583          	lbu	a1,0(a6)
   12f52:	00004797          	auipc	a5,0x4
   12f56:	9ee78793          	addi	a5,a5,-1554 # 16940 <states>
   12f5a:	fbf5859b          	addiw	a1,a1,-65
   12f5e:	963e                	add	a2,a2,a5
   12f60:	962e                	add	a2,a2,a1
   12f62:	00064f03          	lbu	t5,0(a2)
   12f66:	ffff061b          	addiw	a2,t5,-1
   12f6a:	000f059b          	sext.w	a1,t5
   12f6e:	08c57d63          	bgeu	a0,a2,13008 <printf_core+0x276>
   12f72:	c595                	beqz	a1,12f9e <printf_core+0x20c>
   12f74:	466d                	li	a2,27
   12f76:	08c59b63          	bne	a1,a2,1300c <printf_core+0x27a>
   12f7a:	567d                	li	a2,-1
   12f7c:	02c69163          	bne	a3,a2,12f9e <printf_core+0x20c>
   12f80:	e075                	bnez	s0,13064 <printf_core+0x2d2>
   12f82:	bd99                	j	12dd8 <printf_core+0x46>
   12f84:	0705                	addi	a4,a4,1
   12f86:	56fd                	li	a3,-1
   12f88:	bdd9                	j	12e5e <printf_core+0xcc>
   12f8a:	00c3163b          	sllw	a2,t1,a2
   12f8e:	00cb6633          	or	a2,s6,a2
   12f92:	00060b1b          	sext.w	s6,a2
   12f96:	0705                	addi	a4,a4,1
   12f98:	b5f1                	j	12e64 <printf_core+0xd2>
   12f9a:	000b8863          	beqz	s7,12faa <printf_core+0x218>
   12f9e:	601000ef          	jal	ra,13d9e <__errno_location>
   12fa2:	47d9                	li	a5,22
   12fa4:	c11c                	sw	a5,0(a0)
   12fa6:	597d                	li	s2,-1
   12fa8:	a061                	j	13030 <printf_core+0x29e>
   12faa:	4481                	li	s1,0
   12fac:	c801                	beqz	s0,12fbc <printf_core+0x22a>
   12fae:	000a3603          	ld	a2,0(s4)
   12fb2:	4204                	lw	s1,0(a2)
   12fb4:	00860593          	addi	a1,a2,8
   12fb8:	00ba3023          	sd	a1,0(s4)
   12fbc:	0705                	addi	a4,a4,1
   12fbe:	bdfd                	j	12ebc <printf_core+0x12a>
   12fc0:	0088                	addi	a0,sp,64
   12fc2:	e836                	sd	a3,16(sp)
   12fc4:	8f4ff0ef          	jal	ra,120b8 <getint>
   12fc8:	66c2                	ld	a3,16(sp)
   12fca:	84aa                	mv	s1,a0
   12fcc:	f00550e3          	bgez	a0,12ecc <printf_core+0x13a>
   12fd0:	a66d                	j	1337a <printf_core+0x5e8>
   12fd2:	fc0b96e3          	bnez	s7,12f9e <printf_core+0x20c>
   12fd6:	4c81                	li	s9,0
   12fd8:	c809                	beqz	s0,12fea <printf_core+0x258>
   12fda:	000a3603          	ld	a2,0(s4)
   12fde:	00062c83          	lw	s9,0(a2)
   12fe2:	00860593          	addi	a1,a2,8
   12fe6:	00ba3023          	sd	a1,0(s4)
   12fea:	0709                	addi	a4,a4,2
   12fec:	b73d                	j	12f1a <printf_core+0x188>
   12fee:	0705                	addi	a4,a4,1
   12ff0:	0088                	addi	a0,sp,64
   12ff2:	e836                	sd	a3,16(sp)
   12ff4:	e0ba                	sd	a4,64(sp)
   12ff6:	8c2ff0ef          	jal	ra,120b8 <getint>
   12ffa:	66c2                	ld	a3,16(sp)
   12ffc:	8caa                	mv	s9,a0
   12ffe:	4e05                	li	t3,1
   13000:	b715                	j	12f24 <printf_core+0x192>
   13002:	4e01                	li	t3,0
   13004:	5cfd                	li	s9,-1
   13006:	bf39                	j	12f24 <printf_core+0x192>
   13008:	872e                	mv	a4,a1
   1300a:	b71d                	j	12f30 <printf_core+0x19e>
   1300c:	567d                	li	a2,-1
   1300e:	00c68f63          	beq	a3,a2,1302c <printf_core+0x29a>
   13012:	6782                	ld	a5,0(sp)
   13014:	00269613          	slli	a2,a3,0x2
   13018:	0692                	slli	a3,a3,0x4
   1301a:	9656                	add	a2,a2,s5
   1301c:	96be                	add	a3,a3,a5
   1301e:	01e62023          	sw	t5,0(a2)
   13022:	6290                	ld	a2,0(a3)
   13024:	6694                	ld	a3,8(a3)
   13026:	e8b2                	sd	a2,80(sp)
   13028:	ecb6                	sd	a3,88(sp)
   1302a:	bf99                	j	12f80 <printf_core+0x1ee>
   1302c:	e015                	bnez	s0,13050 <printf_core+0x2be>
   1302e:	4901                	li	s2,0
   13030:	60b2                	ld	ra,264(sp)
   13032:	6412                	ld	s0,256(sp)
   13034:	74ee                	ld	s1,248(sp)
   13036:	79ae                	ld	s3,232(sp)
   13038:	7a0e                	ld	s4,224(sp)
   1303a:	6aee                	ld	s5,216(sp)
   1303c:	6b4e                	ld	s6,208(sp)
   1303e:	6bae                	ld	s7,200(sp)
   13040:	6c0e                	ld	s8,192(sp)
   13042:	7cea                	ld	s9,184(sp)
   13044:	7d4a                	ld	s10,176(sp)
   13046:	7daa                	ld	s11,168(sp)
   13048:	854a                	mv	a0,s2
   1304a:	794e                	ld	s2,240(sp)
   1304c:	6151                	addi	sp,sp,272
   1304e:	8082                	ret
   13050:	8652                	mv	a2,s4
   13052:	0888                	addi	a0,sp,80
   13054:	f43a                	sd	a4,40(sp)
   13056:	f072                	sd	t3,32(sp)
   13058:	e842                	sd	a6,16(sp)
   1305a:	f93fe0ef          	jal	ra,11fec <pop_arg>
   1305e:	6842                	ld	a6,16(sp)
   13060:	7e02                	ld	t3,32(sp)
   13062:	7722                	ld	a4,40(sp)
   13064:	00084683          	lbu	a3,0(a6)
   13068:	0006881b          	sext.w	a6,a3
   1306c:	c719                	beqz	a4,1307a <printf_core+0x2e8>
   1306e:	8abd                	andi	a3,a3,15
   13070:	460d                	li	a2,3
   13072:	00c69463          	bne	a3,a2,1307a <printf_core+0x2e8>
   13076:	0df87813          	andi	a6,a6,223
   1307a:	00db5693          	srli	a3,s6,0xd
   1307e:	8a85                	andi	a3,a3,1
   13080:	c689                	beqz	a3,1308a <printf_core+0x2f8>
   13082:	76c1                	lui	a3,0xffff0
   13084:	16fd                	addi	a3,a3,-1
   13086:	00db7b33          	and	s6,s6,a3
   1308a:	fbf8069b          	addiw	a3,a6,-65
   1308e:	0006859b          	sext.w	a1,a3
   13092:	03700613          	li	a2,55
   13096:	32b66963          	bltu	a2,a1,133c8 <printf_core+0x636>
   1309a:	02069613          	slli	a2,a3,0x20
   1309e:	01e65693          	srli	a3,a2,0x1e
   130a2:	00003617          	auipc	a2,0x3
   130a6:	71e60613          	addi	a2,a2,1822 # 167c0 <small_cnt_tab+0xc0>
   130aa:	96b2                	add	a3,a3,a2
   130ac:	4294                	lw	a3,0(a3)
   130ae:	96b2                	add	a3,a3,a2
   130b0:	8682                	jr	a3
   130b2:	479d                	li	a5,7
   130b4:	2ce7e063          	bltu	a5,a4,13374 <printf_core+0x5e2>
   130b8:	00003697          	auipc	a3,0x3
   130bc:	7e868693          	addi	a3,a3,2024 # 168a0 <small_cnt_tab+0x1a0>
   130c0:	070a                	slli	a4,a4,0x2
   130c2:	9736                	add	a4,a4,a3
   130c4:	431c                	lw	a5,0(a4)
   130c6:	97b6                	add	a5,a5,a3
   130c8:	8782                	jr	a5
   130ca:	67c6                	ld	a5,80(sp)
   130cc:	0187a023          	sw	s8,0(a5)
   130d0:	b321                	j	12dd8 <printf_core+0x46>
   130d2:	67c6                	ld	a5,80(sp)
   130d4:	01279023          	sh	s2,0(a5)
   130d8:	b301                	j	12dd8 <printf_core+0x46>
   130da:	67c6                	ld	a5,80(sp)
   130dc:	01278023          	sb	s2,0(a5)
   130e0:	b9e5                	j	12dd8 <printf_core+0x46>
   130e2:	67c6                	ld	a5,80(sp)
   130e4:	0127b023          	sd	s2,0(a5)
   130e8:	b9c5                	j	12dd8 <printf_core+0x46>
   130ea:	8766                	mv	a4,s9
   130ec:	46c1                	li	a3,16
   130ee:	2c81                	sext.w	s9,s9
   130f0:	00dcf363          	bgeu	s9,a3,130f6 <printf_core+0x364>
   130f4:	4741                	li	a4,16
   130f6:	00070c9b          	sext.w	s9,a4
   130fa:	008b6b13          	ori	s6,s6,8
   130fe:	07800813          	li	a6,120
   13102:	6646                	ld	a2,80(sp)
   13104:	02087593          	andi	a1,a6,32
   13108:	09f10d13          	addi	s10,sp,159
   1310c:	8732                	mv	a4,a2
   1310e:	00004517          	auipc	a0,0x4
   13112:	a0250513          	addi	a0,a0,-1534 # 16b10 <xdigits>
   13116:	ef79                	bnez	a4,131f4 <printf_core+0x462>
   13118:	834e                	mv	t1,s3
   1311a:	ca09                	beqz	a2,1312c <printf_core+0x39a>
   1311c:	008b7713          	andi	a4,s6,8
   13120:	c711                	beqz	a4,1312c <printf_core+0x39a>
   13122:	00485813          	srli	a6,a6,0x4
   13126:	01098333          	add	t1,s3,a6
   1312a:	4d89                	li	s11,2
   1312c:	000e0863          	beqz	t3,1313c <printf_core+0x3aa>
   13130:	240cc563          	bltz	s9,1337a <printf_core+0x5e8>
   13134:	7741                	lui	a4,0xffff0
   13136:	177d                	addi	a4,a4,-1
   13138:	00eb7b33          	and	s6,s6,a4
   1313c:	66c6                	ld	a3,80(sp)
   1313e:	09f10613          	addi	a2,sp,159
   13142:	e299                	bnez	a3,13148 <printf_core+0x3b6>
   13144:	280c8663          	beqz	s9,133d0 <printf_core+0x63e>
   13148:	41a60733          	sub	a4,a2,s10
   1314c:	0016b693          	seqz	a3,a3
   13150:	9736                	add	a4,a4,a3
   13152:	01975363          	bge	a4,s9,13158 <printf_core+0x3c6>
   13156:	8766                	mv	a4,s9
   13158:	00070c9b          	sext.w	s9,a4
   1315c:	41a60c33          	sub	s8,a2,s10
   13160:	018cd463          	bge	s9,s8,13168 <printf_core+0x3d6>
   13164:	000c0c9b          	sext.w	s9,s8
   13168:	47e2                	lw	a5,24(sp)
   1316a:	41b7873b          	subw	a4,a5,s11
   1316e:	21974663          	blt	a4,s9,1337a <printf_core+0x5e8>
   13172:	01bc87bb          	addw	a5,s9,s11
   13176:	873e                	mv	a4,a5
   13178:	0097d363          	bge	a5,s1,1317e <printf_core+0x3ec>
   1317c:	8726                	mv	a4,s1
   1317e:	0007049b          	sext.w	s1,a4
   13182:	6722                	ld	a4,8(sp)
   13184:	e81a                	sd	t1,16(sp)
   13186:	1e974a63          	blt	a4,s1,1337a <printf_core+0x5e8>
   1318a:	86be                	mv	a3,a5
   1318c:	875a                	mv	a4,s6
   1318e:	8626                	mv	a2,s1
   13190:	02000593          	li	a1,32
   13194:	8522                	mv	a0,s0
   13196:	e43e                	sd	a5,8(sp)
   13198:	f7ffe0ef          	jal	ra,12116 <pad>
   1319c:	6342                	ld	t1,16(sp)
   1319e:	866e                	mv	a2,s11
   131a0:	8522                	mv	a0,s0
   131a2:	859a                	mv	a1,t1
   131a4:	f5ffe0ef          	jal	ra,12102 <out>
   131a8:	67a2                	ld	a5,8(sp)
   131aa:	6741                	lui	a4,0x10
   131ac:	00eb4733          	xor	a4,s6,a4
   131b0:	86be                	mv	a3,a5
   131b2:	8626                	mv	a2,s1
   131b4:	03000593          	li	a1,48
   131b8:	8522                	mv	a0,s0
   131ba:	f5dfe0ef          	jal	ra,12116 <pad>
   131be:	4701                	li	a4,0
   131c0:	000c069b          	sext.w	a3,s8
   131c4:	8666                	mv	a2,s9
   131c6:	03000593          	li	a1,48
   131ca:	8522                	mv	a0,s0
   131cc:	f4bfe0ef          	jal	ra,12116 <pad>
   131d0:	8662                	mv	a2,s8
   131d2:	85ea                	mv	a1,s10
   131d4:	8522                	mv	a0,s0
   131d6:	f2dfe0ef          	jal	ra,12102 <out>
   131da:	67a2                	ld	a5,8(sp)
   131dc:	6709                	lui	a4,0x2
   131de:	00eb4733          	xor	a4,s6,a4
   131e2:	86be                	mv	a3,a5
   131e4:	8626                	mv	a2,s1
   131e6:	02000593          	li	a1,32
   131ea:	8522                	mv	a0,s0
   131ec:	f2bfe0ef          	jal	ra,12116 <pad>
   131f0:	8da6                	mv	s11,s1
   131f2:	b6dd                	j	12dd8 <printf_core+0x46>
   131f4:	00f77693          	andi	a3,a4,15
   131f8:	96aa                	add	a3,a3,a0
   131fa:	0006c683          	lbu	a3,0(a3)
   131fe:	1d7d                	addi	s10,s10,-1
   13200:	8311                	srli	a4,a4,0x4
   13202:	8ecd                	or	a3,a3,a1
   13204:	00dd0023          	sb	a3,0(s10)
   13208:	b739                	j	13116 <printf_core+0x384>
   1320a:	66c6                	ld	a3,80(sp)
   1320c:	09f10d13          	addi	s10,sp,159
   13210:	876a                	mv	a4,s10
   13212:	ee89                	bnez	a3,1322c <printf_core+0x49a>
   13214:	008b7693          	andi	a3,s6,8
   13218:	834e                	mv	t1,s3
   1321a:	f00689e3          	beqz	a3,1312c <printf_core+0x39a>
   1321e:	41a70733          	sub	a4,a4,s10
   13222:	f19745e3          	blt	a4,s9,1312c <printf_core+0x39a>
   13226:	00170c9b          	addiw	s9,a4,1
   1322a:	b709                	j	1312c <printf_core+0x39a>
   1322c:	0076f613          	andi	a2,a3,7
   13230:	1d7d                	addi	s10,s10,-1
   13232:	0306061b          	addiw	a2,a2,48
   13236:	00cd0023          	sb	a2,0(s10)
   1323a:	828d                	srli	a3,a3,0x3
   1323c:	bfd9                	j	13212 <printf_core+0x480>
   1323e:	6746                	ld	a4,80(sp)
   13240:	02075263          	bgez	a4,13264 <printf_core+0x4d2>
   13244:	40e00733          	neg	a4,a4
   13248:	e8ba                	sd	a4,80(sp)
   1324a:	4d85                	li	s11,1
   1324c:	834e                	mv	t1,s3
   1324e:	6546                	ld	a0,80(sp)
   13250:	09f10593          	addi	a1,sp,159
   13254:	f01a                	sd	t1,32(sp)
   13256:	e872                	sd	t3,16(sp)
   13258:	e43fe0ef          	jal	ra,1209a <fmt_u>
   1325c:	7302                	ld	t1,32(sp)
   1325e:	6e42                	ld	t3,16(sp)
   13260:	8d2a                	mv	s10,a0
   13262:	b5e9                	j	1312c <printf_core+0x39a>
   13264:	00bb5713          	srli	a4,s6,0xb
   13268:	8b05                	andi	a4,a4,1
   1326a:	eb11                	bnez	a4,1327e <printf_core+0x4ec>
   1326c:	001b7713          	andi	a4,s6,1
   13270:	df71                	beqz	a4,1324c <printf_core+0x4ba>
   13272:	4d85                	li	s11,1
   13274:	00003317          	auipc	t1,0x3
   13278:	53630313          	addi	t1,t1,1334 # 167aa <small_cnt_tab+0xaa>
   1327c:	bfc9                	j	1324e <printf_core+0x4bc>
   1327e:	4d85                	li	s11,1
   13280:	00003317          	auipc	t1,0x3
   13284:	52930313          	addi	t1,t1,1321 # 167a9 <small_cnt_tab+0xa9>
   13288:	b7d9                	j	1324e <printf_core+0x4bc>
   1328a:	6746                	ld	a4,80(sp)
   1328c:	834e                	mv	t1,s3
   1328e:	4c85                	li	s9,1
   13290:	08e10f23          	sb	a4,158(sp)
   13294:	7741                	lui	a4,0xffff0
   13296:	177d                	addi	a4,a4,-1
   13298:	00eb7b33          	and	s6,s6,a4
   1329c:	09f10613          	addi	a2,sp,159
   132a0:	09e10d13          	addi	s10,sp,158
   132a4:	bd65                	j	1315c <printf_core+0x3ca>
   132a6:	2f9000ef          	jal	ra,13d9e <__errno_location>
   132aa:	4108                	lw	a0,0(a0)
   132ac:	323000ef          	jal	ra,13dce <strerror>
   132b0:	8d2a                	mv	s10,a0
   132b2:	85e6                	mv	a1,s9
   132b4:	000cd663          	bgez	s9,132c0 <printf_core+0x52e>
   132b8:	800005b7          	lui	a1,0x80000
   132bc:	fff5c593          	not	a1,a1
   132c0:	856a                	mv	a0,s10
   132c2:	780000ef          	jal	ra,13a42 <strnlen>
   132c6:	00ad0633          	add	a2,s10,a0
   132ca:	000cd563          	bgez	s9,132d4 <printf_core+0x542>
   132ce:	00064703          	lbu	a4,0(a2)
   132d2:	e745                	bnez	a4,1337a <printf_core+0x5e8>
   132d4:	7741                	lui	a4,0xffff0
   132d6:	177d                	addi	a4,a4,-1
   132d8:	00050c9b          	sext.w	s9,a0
   132dc:	00eb7b33          	and	s6,s6,a4
   132e0:	834e                	mv	t1,s3
   132e2:	bdad                	j	1315c <printf_core+0x3ca>
   132e4:	6d46                	ld	s10,80(sp)
   132e6:	fc0d16e3          	bnez	s10,132b2 <printf_core+0x520>
   132ea:	00003d17          	auipc	s10,0x3
   132ee:	4ced0d13          	addi	s10,s10,1230 # 167b8 <small_cnt_tab+0xb8>
   132f2:	b7c1                	j	132b2 <printf_core+0x520>
   132f4:	6746                	ld	a4,80(sp)
   132f6:	c682                	sw	zero,76(sp)
   132f8:	5cfd                	li	s9,-1
   132fa:	c4ba                	sw	a4,72(sp)
   132fc:	00b8                	addi	a4,sp,72
   132fe:	e8ba                	sd	a4,80(sp)
   13300:	6c46                	ld	s8,80(sp)
   13302:	4d01                	li	s10,0
   13304:	1834                	addi	a3,sp,56
   13306:	8de2                	mv	s11,s8
   13308:	039d7163          	bgeu	s10,s9,1332a <printf_core+0x598>
   1330c:	000da583          	lw	a1,0(s11)
   13310:	cd89                	beqz	a1,1332a <printf_core+0x598>
   13312:	8536                	mv	a0,a3
   13314:	0d91                	addi	s11,s11,4
   13316:	e836                	sd	a3,16(sp)
   13318:	621000ef          	jal	ra,14138 <wctomb>
   1331c:	c80545e3          	bltz	a0,12fa6 <printf_core+0x214>
   13320:	41ac8733          	sub	a4,s9,s10
   13324:	66c2                	ld	a3,16(sp)
   13326:	04a77f63          	bgeu	a4,a0,13384 <printf_core+0x5f2>
   1332a:	80000737          	lui	a4,0x80000
   1332e:	fff74713          	not	a4,a4
   13332:	05a76463          	bltu	a4,s10,1337a <printf_core+0x5e8>
   13336:	000d0c9b          	sext.w	s9,s10
   1333a:	875a                	mv	a4,s6
   1333c:	86e6                	mv	a3,s9
   1333e:	8626                	mv	a2,s1
   13340:	02000593          	li	a1,32
   13344:	8522                	mv	a0,s0
   13346:	dd1fe0ef          	jal	ra,12116 <pad>
   1334a:	183c                	addi	a5,sp,56
   1334c:	4d81                	li	s11,0
   1334e:	e83e                	sd	a5,16(sp)
   13350:	03adec63          	bltu	s11,s10,13388 <printf_core+0x5f6>
   13354:	6709                	lui	a4,0x2
   13356:	00eb4733          	xor	a4,s6,a4
   1335a:	86e6                	mv	a3,s9
   1335c:	8626                	mv	a2,s1
   1335e:	02000593          	li	a1,32
   13362:	8522                	mv	a0,s0
   13364:	db3fe0ef          	jal	ra,12116 <pad>
   13368:	00048d9b          	sext.w	s11,s1
   1336c:	0194d463          	bge	s1,s9,13374 <printf_core+0x5e2>
   13370:	000c8d9b          	sext.w	s11,s9
   13374:	67a2                	ld	a5,8(sp)
   13376:	a7b7d1e3          	bge	a5,s11,12dd8 <printf_core+0x46>
   1337a:	225000ef          	jal	ra,13d9e <__errno_location>
   1337e:	04b00793          	li	a5,75
   13382:	b10d                	j	12fa4 <printf_core+0x212>
   13384:	9d2a                	add	s10,s10,a0
   13386:	b749                	j	13308 <printf_core+0x576>
   13388:	000c2583          	lw	a1,0(s8)
   1338c:	d5e1                	beqz	a1,13354 <printf_core+0x5c2>
   1338e:	6542                	ld	a0,16(sp)
   13390:	0c11                	addi	s8,s8,4
   13392:	5a7000ef          	jal	ra,14138 <wctomb>
   13396:	9daa                	add	s11,s11,a0
   13398:	862a                	mv	a2,a0
   1339a:	fbbd6de3          	bltu	s10,s11,13354 <printf_core+0x5c2>
   1339e:	65c2                	ld	a1,16(sp)
   133a0:	8522                	mv	a0,s0
   133a2:	d61fe0ef          	jal	ra,12102 <out>
   133a6:	b76d                	j	13350 <printf_core+0x5be>
   133a8:	000e0463          	beqz	t3,133b0 <printf_core+0x61e>
   133ac:	fc0cc7e3          	bltz	s9,1337a <printf_core+0x5e8>
   133b0:	65c6                	ld	a1,80(sp)
   133b2:	6666                	ld	a2,88(sp)
   133b4:	87da                	mv	a5,s6
   133b6:	8766                	mv	a4,s9
   133b8:	86a6                	mv	a3,s1
   133ba:	8522                	mv	a0,s0
   133bc:	dd5fe0ef          	jal	ra,12190 <fmt_fp>
   133c0:	8daa                	mv	s11,a0
   133c2:	fa0559e3          	bgez	a0,13374 <printf_core+0x5e2>
   133c6:	bf55                	j	1337a <printf_core+0x5e8>
   133c8:	834e                	mv	t1,s3
   133ca:	09f10613          	addi	a2,sp,159
   133ce:	b379                	j	1315c <printf_core+0x3ca>
   133d0:	8d32                	mv	s10,a2
   133d2:	b369                	j	1315c <printf_core+0x3ca>
   133d4:	c4041ee3          	bnez	s0,13030 <printf_core+0x29e>
   133d8:	c40b8be3          	beqz	s7,1302e <printf_core+0x29c>
   133dc:	4405                	li	s0,1
   133de:	44a9                	li	s1,10
   133e0:	00241793          	slli	a5,s0,0x2
   133e4:	97d6                	add	a5,a5,s5
   133e6:	438c                	lw	a1,0(a5)
   133e8:	ed81                	bnez	a1,13400 <printf_core+0x66e>
   133ea:	4729                	li	a4,10
   133ec:	00241793          	slli	a5,s0,0x2
   133f0:	97d6                	add	a5,a5,s5
   133f2:	439c                	lw	a5,0(a5)
   133f4:	ba0795e3          	bnez	a5,12f9e <printf_core+0x20c>
   133f8:	0405                	addi	s0,s0,1
   133fa:	fee419e3          	bne	s0,a4,133ec <printf_core+0x65a>
   133fe:	a819                	j	13414 <printf_core+0x682>
   13400:	6782                	ld	a5,0(sp)
   13402:	00441513          	slli	a0,s0,0x4
   13406:	8652                	mv	a2,s4
   13408:	953e                	add	a0,a0,a5
   1340a:	0405                	addi	s0,s0,1
   1340c:	be1fe0ef          	jal	ra,11fec <pop_arg>
   13410:	fc9418e3          	bne	s0,s1,133e0 <printf_core+0x64e>
   13414:	4905                	li	s2,1
   13416:	b929                	j	13030 <printf_core+0x29e>

0000000000013418 <vfprintf>:
   13418:	7149                	addi	sp,sp,-368
   1341a:	fa5a                	sd	s6,304(sp)
   1341c:	f65e                	sd	s7,296(sp)
   1341e:	f262                	sd	s8,288(sp)
   13420:	08010b93          	addi	s7,sp,128
   13424:	00810c13          	addi	s8,sp,8
   13428:	8b0a                	mv	s6,sp
   1342a:	f2a2                	sd	s0,352(sp)
   1342c:	e032                	sd	a2,0(sp)
   1342e:	842a                	mv	s0,a0
   13430:	8762                	mv	a4,s8
   13432:	86de                	mv	a3,s7
   13434:	865a                	mv	a2,s6
   13436:	4501                	li	a0,0
   13438:	eea6                	sd	s1,344(sp)
   1343a:	fe56                	sd	s5,312(sp)
   1343c:	f686                	sd	ra,360(sp)
   1343e:	eaca                	sd	s2,336(sp)
   13440:	e6ce                	sd	s3,328(sp)
   13442:	e2d2                	sd	s4,320(sp)
   13444:	8aae                	mv	s5,a1
   13446:	e402                	sd	zero,8(sp)
   13448:	e802                	sd	zero,16(sp)
   1344a:	ec02                	sd	zero,24(sp)
   1344c:	f002                	sd	zero,32(sp)
   1344e:	f402                	sd	zero,40(sp)
   13450:	943ff0ef          	jal	ra,12d92 <printf_core>
   13454:	54fd                	li	s1,-1
   13456:	0a054363          	bltz	a0,134fc <vfprintf+0xe4>
   1345a:	08c42783          	lw	a5,140(s0)
   1345e:	4981                	li	s3,0
   13460:	0007c663          	bltz	a5,1346c <vfprintf+0x54>
   13464:	8522                	mv	a0,s0
   13466:	569000ef          	jal	ra,141ce <__lockfile>
   1346a:	89aa                	mv	s3,a0
   1346c:	401c                	lw	a5,0(s0)
   1346e:	08842703          	lw	a4,136(s0)
   13472:	0207fa13          	andi	s4,a5,32
   13476:	00e04563          	bgtz	a4,13480 <vfprintf+0x68>
   1347a:	fdf7f793          	andi	a5,a5,-33
   1347e:	c01c                	sw	a5,0(s0)
   13480:	703c                	ld	a5,96(s0)
   13482:	ebd1                	bnez	a5,13516 <vfprintf+0xfe>
   13484:	181c                	addi	a5,sp,48
   13486:	05843903          	ld	s2,88(s0)
   1348a:	ec3c                	sd	a5,88(s0)
   1348c:	05000793          	li	a5,80
   13490:	f03c                	sd	a5,96(s0)
   13492:	02043023          	sd	zero,32(s0)
   13496:	02043c23          	sd	zero,56(s0)
   1349a:	02043423          	sd	zero,40(s0)
   1349e:	8522                	mv	a0,s0
   134a0:	77d000ef          	jal	ra,1441c <__towrite>
   134a4:	54fd                	li	s1,-1
   134a6:	e909                	bnez	a0,134b8 <vfprintf+0xa0>
   134a8:	8762                	mv	a4,s8
   134aa:	86de                	mv	a3,s7
   134ac:	865a                	mv	a2,s6
   134ae:	85d6                	mv	a1,s5
   134b0:	8522                	mv	a0,s0
   134b2:	8e1ff0ef          	jal	ra,12d92 <printf_core>
   134b6:	84aa                	mv	s1,a0
   134b8:	02090463          	beqz	s2,134e0 <vfprintf+0xc8>
   134bc:	643c                	ld	a5,72(s0)
   134be:	4601                	li	a2,0
   134c0:	4581                	li	a1,0
   134c2:	8522                	mv	a0,s0
   134c4:	9782                	jalr	a5
   134c6:	741c                	ld	a5,40(s0)
   134c8:	e391                	bnez	a5,134cc <vfprintf+0xb4>
   134ca:	54fd                	li	s1,-1
   134cc:	05243c23          	sd	s2,88(s0)
   134d0:	06043023          	sd	zero,96(s0)
   134d4:	02043023          	sd	zero,32(s0)
   134d8:	02043c23          	sd	zero,56(s0)
   134dc:	02043423          	sd	zero,40(s0)
   134e0:	401c                	lw	a5,0(s0)
   134e2:	0207f713          	andi	a4,a5,32
   134e6:	c311                	beqz	a4,134ea <vfprintf+0xd2>
   134e8:	54fd                	li	s1,-1
   134ea:	00fa6a33          	or	s4,s4,a5
   134ee:	01442023          	sw	s4,0(s0)
   134f2:	00098563          	beqz	s3,134fc <vfprintf+0xe4>
   134f6:	8522                	mv	a0,s0
   134f8:	573000ef          	jal	ra,1426a <__unlockfile>
   134fc:	70b6                	ld	ra,360(sp)
   134fe:	7416                	ld	s0,352(sp)
   13500:	6956                	ld	s2,336(sp)
   13502:	69b6                	ld	s3,328(sp)
   13504:	6a16                	ld	s4,320(sp)
   13506:	7af2                	ld	s5,312(sp)
   13508:	7b52                	ld	s6,304(sp)
   1350a:	7bb2                	ld	s7,296(sp)
   1350c:	7c12                	ld	s8,288(sp)
   1350e:	8526                	mv	a0,s1
   13510:	64f6                	ld	s1,344(sp)
   13512:	6175                	addi	sp,sp,368
   13514:	8082                	ret
   13516:	02043903          	ld	s2,32(s0)
   1351a:	f80902e3          	beqz	s2,1349e <vfprintf+0x86>
   1351e:	4901                	li	s2,0
   13520:	b761                	j	134a8 <vfprintf+0x90>

0000000000013522 <memcpy>:
   13522:	0035f793          	andi	a5,a1,3
   13526:	40078363          	beqz	a5,1392c <memcpy+0x40a>
   1352a:	22060b63          	beqz	a2,13760 <memcpy+0x23e>
   1352e:	8e2a                	mv	t3,a0
   13530:	a019                	j	13536 <memcpy+0x14>
   13532:	22060663          	beqz	a2,1375e <memcpy+0x23c>
   13536:	0005c703          	lbu	a4,0(a1) # ffffffff80000000 <__BSS_END__+0xffffffff7ffe62f8>
   1353a:	0585                	addi	a1,a1,1
   1353c:	0035f793          	andi	a5,a1,3
   13540:	00ee0023          	sb	a4,0(t3) # 3b9ad000 <__BSS_END__+0x3b9932f8>
   13544:	167d                	addi	a2,a2,-1
   13546:	0e05                	addi	t3,t3,1
   13548:	f7ed                	bnez	a5,13532 <memcpy+0x10>
   1354a:	003e7693          	andi	a3,t3,3
   1354e:	87f2                	mv	a5,t3
   13550:	20068963          	beqz	a3,13762 <memcpy+0x240>
   13554:	7139                	addi	sp,sp,-64
   13556:	fc22                	sd	s0,56(sp)
   13558:	f826                	sd	s1,48(sp)
   1355a:	f44a                	sd	s2,40(sp)
   1355c:	f04e                	sd	s3,32(sp)
   1355e:	ec52                	sd	s4,24(sp)
   13560:	e856                	sd	s5,16(sp)
   13562:	e45a                	sd	s6,8(sp)
   13564:	e05e                	sd	s7,0(sp)
   13566:	47fd                	li	a5,31
   13568:	0ac7f763          	bgeu	a5,a2,13616 <memcpy+0xf4>
   1356c:	4709                	li	a4,2
   1356e:	0005c803          	lbu	a6,0(a1)
   13572:	419c                	lw	a5,0(a1)
   13574:	30e68f63          	beq	a3,a4,13892 <memcpy+0x370>
   13578:	470d                	li	a4,3
   1357a:	28e68863          	beq	a3,a4,1380a <memcpy+0x2e8>
   1357e:	0015c883          	lbu	a7,1(a1)
   13582:	0025c683          	lbu	a3,2(a1)
   13586:	fec60713          	addi	a4,a2,-20
   1358a:	ff077393          	andi	t2,a4,-16
   1358e:	058d                	addi	a1,a1,3
   13590:	003e0413          	addi	s0,t3,3
   13594:	01338913          	addi	s2,t2,19
   13598:	00475493          	srli	s1,a4,0x4
   1359c:	010e0023          	sb	a6,0(t3)
   135a0:	011e00a3          	sb	a7,1(t3)
   135a4:	00de0123          	sb	a3,2(t3)
   135a8:	9972                	add	s2,s2,t3
   135aa:	832e                	mv	t1,a1
   135ac:	8722                	mv	a4,s0
   135ae:	00132883          	lw	a7,1(t1)
   135b2:	00532803          	lw	a6,5(t1)
   135b6:	00932683          	lw	a3,9(t1)
   135ba:	0187de1b          	srliw	t3,a5,0x18
   135be:	00d32783          	lw	a5,13(t1)
   135c2:	0088929b          	slliw	t0,a7,0x8
   135c6:	00881f9b          	slliw	t6,a6,0x8
   135ca:	00869f1b          	slliw	t5,a3,0x8
   135ce:	0188d89b          	srliw	a7,a7,0x18
   135d2:	0188581b          	srliw	a6,a6,0x18
   135d6:	0186d69b          	srliw	a3,a3,0x18
   135da:	00879e9b          	slliw	t4,a5,0x8
   135de:	005e6e33          	or	t3,t3,t0
   135e2:	01f8e8b3          	or	a7,a7,t6
   135e6:	01e86833          	or	a6,a6,t5
   135ea:	01d6e6b3          	or	a3,a3,t4
   135ee:	01c72023          	sw	t3,0(a4) # 2000 <exit-0xe120>
   135f2:	01172223          	sw	a7,4(a4)
   135f6:	01072423          	sw	a6,8(a4)
   135fa:	c754                	sw	a3,12(a4)
   135fc:	0741                	addi	a4,a4,16
   135fe:	0341                	addi	t1,t1,16
   13600:	fb2717e3          	bne	a4,s2,135ae <memcpy+0x8c>
   13604:	00148793          	addi	a5,s1,1
   13608:	0792                	slli	a5,a5,0x4
   1360a:	1635                	addi	a2,a2,-19
   1360c:	40760633          	sub	a2,a2,t2
   13610:	00f40e33          	add	t3,s0,a5
   13614:	95be                	add	a1,a1,a5
   13616:	01067793          	andi	a5,a2,16
   1361a:	00867713          	andi	a4,a2,8
   1361e:	00467813          	andi	a6,a2,4
   13622:	00267693          	andi	a3,a2,2
   13626:	8a05                	andi	a2,a2,1
   13628:	34078163          	beqz	a5,1396a <memcpy+0x448>
   1362c:	00e5c783          	lbu	a5,14(a1)
   13630:	0005cb83          	lbu	s7,0(a1)
   13634:	0015cb03          	lbu	s6,1(a1)
   13638:	0025ca83          	lbu	s5,2(a1)
   1363c:	0035ca03          	lbu	s4,3(a1)
   13640:	0045c983          	lbu	s3,4(a1)
   13644:	0055c903          	lbu	s2,5(a1)
   13648:	0065c483          	lbu	s1,6(a1)
   1364c:	0075c403          	lbu	s0,7(a1)
   13650:	0085c383          	lbu	t2,8(a1)
   13654:	0095c283          	lbu	t0,9(a1)
   13658:	00a5cf83          	lbu	t6,10(a1)
   1365c:	00b5cf03          	lbu	t5,11(a1)
   13660:	00c5ce83          	lbu	t4,12(a1)
   13664:	00d5c303          	lbu	t1,13(a1)
   13668:	00f5c883          	lbu	a7,15(a1)
   1366c:	00fe0723          	sb	a5,14(t3)
   13670:	017e0023          	sb	s7,0(t3)
   13674:	016e00a3          	sb	s6,1(t3)
   13678:	015e0123          	sb	s5,2(t3)
   1367c:	014e01a3          	sb	s4,3(t3)
   13680:	013e0223          	sb	s3,4(t3)
   13684:	012e02a3          	sb	s2,5(t3)
   13688:	009e0323          	sb	s1,6(t3)
   1368c:	008e03a3          	sb	s0,7(t3)
   13690:	007e0423          	sb	t2,8(t3)
   13694:	005e04a3          	sb	t0,9(t3)
   13698:	01fe0523          	sb	t6,10(t3)
   1369c:	01ee05a3          	sb	t5,11(t3)
   136a0:	01de0623          	sb	t4,12(t3)
   136a4:	006e06a3          	sb	t1,13(t3)
   136a8:	05c1                	addi	a1,a1,16
   136aa:	010e0793          	addi	a5,t3,16
   136ae:	011e07a3          	sb	a7,15(t3)
   136b2:	26070b63          	beqz	a4,13928 <memcpy+0x406>
   136b6:	0065c703          	lbu	a4,6(a1)
   136ba:	0005c283          	lbu	t0,0(a1)
   136be:	0015cf83          	lbu	t6,1(a1)
   136c2:	0025cf03          	lbu	t5,2(a1)
   136c6:	0035ce83          	lbu	t4,3(a1)
   136ca:	0045ce03          	lbu	t3,4(a1)
   136ce:	0055c303          	lbu	t1,5(a1)
   136d2:	0075c883          	lbu	a7,7(a1)
   136d6:	00e78323          	sb	a4,6(a5)
   136da:	00578023          	sb	t0,0(a5)
   136de:	01f780a3          	sb	t6,1(a5)
   136e2:	01e78123          	sb	t5,2(a5)
   136e6:	01d781a3          	sb	t4,3(a5)
   136ea:	01c78223          	sb	t3,4(a5)
   136ee:	006782a3          	sb	t1,5(a5)
   136f2:	05a1                	addi	a1,a1,8
   136f4:	00878713          	addi	a4,a5,8
   136f8:	011783a3          	sb	a7,7(a5)
   136fc:	26080563          	beqz	a6,13966 <memcpy+0x444>
   13700:	0025c783          	lbu	a5,2(a1)
   13704:	0005c303          	lbu	t1,0(a1)
   13708:	0015c883          	lbu	a7,1(a1)
   1370c:	0035c803          	lbu	a6,3(a1)
   13710:	00f70123          	sb	a5,2(a4)
   13714:	00670023          	sb	t1,0(a4)
   13718:	011700a3          	sb	a7,1(a4)
   1371c:	0591                	addi	a1,a1,4
   1371e:	00470793          	addi	a5,a4,4
   13722:	010701a3          	sb	a6,3(a4)
   13726:	1e068f63          	beqz	a3,13924 <memcpy+0x402>
   1372a:	0005c703          	lbu	a4,0(a1)
   1372e:	0015c683          	lbu	a3,1(a1)
   13732:	0589                	addi	a1,a1,2
   13734:	00e78023          	sb	a4,0(a5)
   13738:	00d780a3          	sb	a3,1(a5)
   1373c:	00278713          	addi	a4,a5,2
   13740:	c609                	beqz	a2,1374a <memcpy+0x228>
   13742:	0005c783          	lbu	a5,0(a1)
   13746:	00f70023          	sb	a5,0(a4)
   1374a:	7462                	ld	s0,56(sp)
   1374c:	74c2                	ld	s1,48(sp)
   1374e:	7922                	ld	s2,40(sp)
   13750:	7982                	ld	s3,32(sp)
   13752:	6a62                	ld	s4,24(sp)
   13754:	6ac2                	ld	s5,16(sp)
   13756:	6b22                	ld	s6,8(sp)
   13758:	6b82                	ld	s7,0(sp)
   1375a:	6121                	addi	sp,sp,64
   1375c:	8082                	ret
   1375e:	8082                	ret
   13760:	8082                	ret
   13762:	473d                	li	a4,15
   13764:	04c77963          	bgeu	a4,a2,137b6 <memcpy+0x294>
   13768:	01c5e733          	or	a4,a1,t3
   1376c:	8b1d                	andi	a4,a4,7
   1376e:	ff060e93          	addi	t4,a2,-16
   13772:	1a071f63          	bnez	a4,13930 <memcpy+0x40e>
   13776:	010eb713          	sltiu	a4,t4,16
   1377a:	00174713          	xori	a4,a4,1
   1377e:	0ff77713          	zext.b	a4,a4
   13782:	1a070763          	beqz	a4,13930 <memcpy+0x40e>
   13786:	004ede93          	srli	t4,t4,0x4
   1378a:	001e8313          	addi	t1,t4,1
   1378e:	872e                	mv	a4,a1
   13790:	00873883          	ld	a7,8(a4)
   13794:	00073803          	ld	a6,0(a4)
   13798:	0685                	addi	a3,a3,1
   1379a:	0117b423          	sd	a7,8(a5)
   1379e:	0107b023          	sd	a6,0(a5)
   137a2:	0741                	addi	a4,a4,16
   137a4:	07c1                	addi	a5,a5,16
   137a6:	fe66e5e3          	bltu	a3,t1,13790 <memcpy+0x26e>
   137aa:	001e8793          	addi	a5,t4,1
   137ae:	0792                	slli	a5,a5,0x4
   137b0:	8a3d                	andi	a2,a2,15
   137b2:	9e3e                	add	t3,t3,a5
   137b4:	95be                	add	a1,a1,a5
   137b6:	00867693          	andi	a3,a2,8
   137ba:	00467713          	andi	a4,a2,4
   137be:	00267793          	andi	a5,a2,2
   137c2:	8a05                	andi	a2,a2,1
   137c4:	ca91                	beqz	a3,137d8 <memcpy+0x2b6>
   137c6:	0005a803          	lw	a6,0(a1)
   137ca:	41d4                	lw	a3,4(a1)
   137cc:	0e21                	addi	t3,t3,8
   137ce:	05a1                	addi	a1,a1,8
   137d0:	ff0e2c23          	sw	a6,-8(t3)
   137d4:	fede2e23          	sw	a3,-4(t3)
   137d8:	c711                	beqz	a4,137e4 <memcpy+0x2c2>
   137da:	4198                	lw	a4,0(a1)
   137dc:	0e11                	addi	t3,t3,4
   137de:	0591                	addi	a1,a1,4
   137e0:	feee2e23          	sw	a4,-4(t3)
   137e4:	18078563          	beqz	a5,1396e <memcpy+0x44c>
   137e8:	0005c783          	lbu	a5,0(a1)
   137ec:	0015c703          	lbu	a4,1(a1)
   137f0:	0589                	addi	a1,a1,2
   137f2:	00fe0023          	sb	a5,0(t3)
   137f6:	00ee00a3          	sb	a4,1(t3)
   137fa:	002e0793          	addi	a5,t3,2
   137fe:	d22d                	beqz	a2,13760 <memcpy+0x23e>
   13800:	0005c703          	lbu	a4,0(a1)
   13804:	00e78023          	sb	a4,0(a5)
   13808:	8082                	ret
   1380a:	fec60713          	addi	a4,a2,-20
   1380e:	ff077413          	andi	s0,a4,-16
   13812:	0585                	addi	a1,a1,1
   13814:	001e0493          	addi	s1,t3,1
   13818:	01140393          	addi	t2,s0,17
   1381c:	00475913          	srli	s2,a4,0x4
   13820:	010e0023          	sb	a6,0(t3)
   13824:	93f2                	add	t2,t2,t3
   13826:	832e                	mv	t1,a1
   13828:	8726                	mv	a4,s1
   1382a:	00332883          	lw	a7,3(t1)
   1382e:	00732803          	lw	a6,7(t1)
   13832:	00b32683          	lw	a3,11(t1)
   13836:	0087de1b          	srliw	t3,a5,0x8
   1383a:	00f32783          	lw	a5,15(t1)
   1383e:	0188929b          	slliw	t0,a7,0x18
   13842:	01881f9b          	slliw	t6,a6,0x18
   13846:	01869f1b          	slliw	t5,a3,0x18
   1384a:	0088d89b          	srliw	a7,a7,0x8
   1384e:	0088581b          	srliw	a6,a6,0x8
   13852:	0086d69b          	srliw	a3,a3,0x8
   13856:	01879e9b          	slliw	t4,a5,0x18
   1385a:	005e6e33          	or	t3,t3,t0
   1385e:	01f8e8b3          	or	a7,a7,t6
   13862:	01e86833          	or	a6,a6,t5
   13866:	01d6e6b3          	or	a3,a3,t4
   1386a:	01c72023          	sw	t3,0(a4)
   1386e:	01172223          	sw	a7,4(a4)
   13872:	01072423          	sw	a6,8(a4)
   13876:	c754                	sw	a3,12(a4)
   13878:	0741                	addi	a4,a4,16
   1387a:	0341                	addi	t1,t1,16
   1387c:	fa7717e3          	bne	a4,t2,1382a <memcpy+0x308>
   13880:	00190793          	addi	a5,s2,1
   13884:	0792                	slli	a5,a5,0x4
   13886:	163d                	addi	a2,a2,-17
   13888:	8e01                	sub	a2,a2,s0
   1388a:	00f48e33          	add	t3,s1,a5
   1388e:	95be                	add	a1,a1,a5
   13890:	b359                	j	13616 <memcpy+0xf4>
   13892:	0015c683          	lbu	a3,1(a1)
   13896:	fec60713          	addi	a4,a2,-20
   1389a:	ff077393          	andi	t2,a4,-16
   1389e:	0589                	addi	a1,a1,2
   138a0:	002e0413          	addi	s0,t3,2
   138a4:	01238913          	addi	s2,t2,18
   138a8:	00475493          	srli	s1,a4,0x4
   138ac:	010e0023          	sb	a6,0(t3)
   138b0:	00de00a3          	sb	a3,1(t3)
   138b4:	9972                	add	s2,s2,t3
   138b6:	832e                	mv	t1,a1
   138b8:	8722                	mv	a4,s0
   138ba:	00232883          	lw	a7,2(t1)
   138be:	00632803          	lw	a6,6(t1)
   138c2:	00a32683          	lw	a3,10(t1)
   138c6:	0107de1b          	srliw	t3,a5,0x10
   138ca:	00e32783          	lw	a5,14(t1)
   138ce:	0108929b          	slliw	t0,a7,0x10
   138d2:	01081f9b          	slliw	t6,a6,0x10
   138d6:	01069f1b          	slliw	t5,a3,0x10
   138da:	0108d89b          	srliw	a7,a7,0x10
   138de:	0108581b          	srliw	a6,a6,0x10
   138e2:	0106d69b          	srliw	a3,a3,0x10
   138e6:	01079e9b          	slliw	t4,a5,0x10
   138ea:	005e6e33          	or	t3,t3,t0
   138ee:	01f8e8b3          	or	a7,a7,t6
   138f2:	01e86833          	or	a6,a6,t5
   138f6:	01d6e6b3          	or	a3,a3,t4
   138fa:	01c72023          	sw	t3,0(a4)
   138fe:	01172223          	sw	a7,4(a4)
   13902:	01072423          	sw	a6,8(a4)
   13906:	c754                	sw	a3,12(a4)
   13908:	0741                	addi	a4,a4,16
   1390a:	0341                	addi	t1,t1,16
   1390c:	fb2717e3          	bne	a4,s2,138ba <memcpy+0x398>
   13910:	00148793          	addi	a5,s1,1
   13914:	0792                	slli	a5,a5,0x4
   13916:	1639                	addi	a2,a2,-18
   13918:	40760633          	sub	a2,a2,t2
   1391c:	00f40e33          	add	t3,s0,a5
   13920:	95be                	add	a1,a1,a5
   13922:	b9d5                	j	13616 <memcpy+0xf4>
   13924:	873e                	mv	a4,a5
   13926:	bd29                	j	13740 <memcpy+0x21e>
   13928:	873e                	mv	a4,a5
   1392a:	bbc9                	j	136fc <memcpy+0x1da>
   1392c:	8e2a                	mv	t3,a0
   1392e:	b931                	j	1354a <memcpy+0x28>
   13930:	004ede93          	srli	t4,t4,0x4
   13934:	001e8f13          	addi	t5,t4,1
   13938:	0f12                	slli	t5,t5,0x4
   1393a:	9f2e                	add	t5,t5,a1
   1393c:	87ae                	mv	a5,a1
   1393e:	8772                	mv	a4,t3
   13940:	0007a303          	lw	t1,0(a5)
   13944:	0047a883          	lw	a7,4(a5)
   13948:	0087a803          	lw	a6,8(a5)
   1394c:	47d4                	lw	a3,12(a5)
   1394e:	00672023          	sw	t1,0(a4)
   13952:	01172223          	sw	a7,4(a4)
   13956:	01072423          	sw	a6,8(a4)
   1395a:	c754                	sw	a3,12(a4)
   1395c:	07c1                	addi	a5,a5,16
   1395e:	0741                	addi	a4,a4,16
   13960:	feff10e3          	bne	t5,a5,13940 <memcpy+0x41e>
   13964:	b599                	j	137aa <memcpy+0x288>
   13966:	87ba                	mv	a5,a4
   13968:	bb7d                	j	13726 <memcpy+0x204>
   1396a:	87f2                	mv	a5,t3
   1396c:	b399                	j	136b2 <memcpy+0x190>
   1396e:	87f2                	mv	a5,t3
   13970:	b579                	j	137fe <memcpy+0x2dc>

0000000000013972 <memset>:
   13972:	c679                	beqz	a2,13a40 <memset+0xce>
   13974:	0ff5f793          	zext.b	a5,a1
   13978:	00f50023          	sb	a5,0(a0)
   1397c:	00c50733          	add	a4,a0,a2
   13980:	fef70fa3          	sb	a5,-1(a4)
   13984:	4689                	li	a3,2
   13986:	0ac6fd63          	bgeu	a3,a2,13a40 <memset+0xce>
   1398a:	00f500a3          	sb	a5,1(a0)
   1398e:	00f50123          	sb	a5,2(a0)
   13992:	fef70f23          	sb	a5,-2(a4)
   13996:	fef70ea3          	sb	a5,-3(a4)
   1399a:	4699                	li	a3,6
   1399c:	0ac6f263          	bgeu	a3,a2,13a40 <memset+0xce>
   139a0:	00f501a3          	sb	a5,3(a0)
   139a4:	fef70e23          	sb	a5,-4(a4)
   139a8:	46a1                	li	a3,8
   139aa:	08c6fb63          	bgeu	a3,a2,13a40 <memset+0xce>
   139ae:	0ff5f593          	zext.b	a1,a1
   139b2:	0085979b          	slliw	a5,a1,0x8
   139b6:	40a00733          	neg	a4,a0
   139ba:	8b0d                	andi	a4,a4,3
   139bc:	9fad                	addw	a5,a5,a1
   139be:	8e19                	sub	a2,a2,a4
   139c0:	0107959b          	slliw	a1,a5,0x10
   139c4:	9fad                	addw	a5,a5,a1
   139c6:	972a                	add	a4,a4,a0
   139c8:	9a71                	andi	a2,a2,-4
   139ca:	c31c                	sw	a5,0(a4)
   139cc:	00c705b3          	add	a1,a4,a2
   139d0:	fef5ae23          	sw	a5,-4(a1)
   139d4:	06c6f663          	bgeu	a3,a2,13a40 <memset+0xce>
   139d8:	c35c                	sw	a5,4(a4)
   139da:	c71c                	sw	a5,8(a4)
   139dc:	fef5aa23          	sw	a5,-12(a1)
   139e0:	fef5ac23          	sw	a5,-8(a1)
   139e4:	46e1                	li	a3,24
   139e6:	04c6fd63          	bgeu	a3,a2,13a40 <memset+0xce>
   139ea:	00477813          	andi	a6,a4,4
   139ee:	c75c                	sw	a5,12(a4)
   139f0:	cb1c                	sw	a5,16(a4)
   139f2:	cb5c                	sw	a5,20(a4)
   139f4:	cf1c                	sw	a5,24(a4)
   139f6:	0861                	addi	a6,a6,24
   139f8:	02079893          	slli	a7,a5,0x20
   139fc:	02079693          	slli	a3,a5,0x20
   13a00:	0208d893          	srli	a7,a7,0x20
   13a04:	fef5a223          	sw	a5,-28(a1)
   13a08:	fef5a423          	sw	a5,-24(a1)
   13a0c:	fef5a623          	sw	a5,-20(a1)
   13a10:	fef5a823          	sw	a5,-16(a1)
   13a14:	41060633          	sub	a2,a2,a6
   13a18:	47fd                	li	a5,31
   13a1a:	9742                	add	a4,a4,a6
   13a1c:	0116e6b3          	or	a3,a3,a7
   13a20:	02c7f063          	bgeu	a5,a2,13a40 <memset+0xce>
   13a24:	1601                	addi	a2,a2,-32
   13a26:	fe067793          	andi	a5,a2,-32
   13a2a:	02078793          	addi	a5,a5,32
   13a2e:	97ba                	add	a5,a5,a4
   13a30:	e314                	sd	a3,0(a4)
   13a32:	e714                	sd	a3,8(a4)
   13a34:	eb14                	sd	a3,16(a4)
   13a36:	ef14                	sd	a3,24(a4)
   13a38:	02070713          	addi	a4,a4,32
   13a3c:	fef71ae3          	bne	a4,a5,13a30 <memset+0xbe>
   13a40:	8082                	ret

0000000000013a42 <strnlen>:
   13a42:	1101                	addi	sp,sp,-32
   13a44:	e822                	sd	s0,16(sp)
   13a46:	862e                	mv	a2,a1
   13a48:	842e                	mv	s0,a1
   13a4a:	4581                	li	a1,0
   13a4c:	e426                	sd	s1,8(sp)
   13a4e:	ec06                	sd	ra,24(sp)
   13a50:	84aa                	mv	s1,a0
   13a52:	205000ef          	jal	ra,14456 <memchr>
   13a56:	c519                	beqz	a0,13a64 <strnlen+0x22>
   13a58:	60e2                	ld	ra,24(sp)
   13a5a:	6442                	ld	s0,16(sp)
   13a5c:	8d05                	sub	a0,a0,s1
   13a5e:	64a2                	ld	s1,8(sp)
   13a60:	6105                	addi	sp,sp,32
   13a62:	8082                	ret
   13a64:	60e2                	ld	ra,24(sp)
   13a66:	8522                	mv	a0,s0
   13a68:	6442                	ld	s0,16(sp)
   13a6a:	64a2                	ld	s1,8(sp)
   13a6c:	6105                	addi	sp,sp,32
   13a6e:	8082                	ret

0000000000013a70 <__lock>:
   13a70:	b0318603          	lb	a2,-1277(gp) # 19303 <__libc+0x3>
   13a74:	872a                	mv	a4,a0
   13a76:	c269                	beqz	a2,13b38 <__lock+0xc8>
   13a78:	800006b7          	lui	a3,0x80000
   13a7c:	4581                	li	a1,0
   13a7e:	0685                	addi	a3,a3,1
   13a80:	160727af          	lr.w.aqrl	a5,(a4)
   13a84:	00b79563          	bne	a5,a1,13a8e <__lock+0x1e>
   13a88:	1ed7252f          	sc.w.aqrl	a0,a3,(a4)
   13a8c:	f975                	bnez	a0,13a80 <__lock+0x10>
   13a8e:	2781                	sext.w	a5,a5
   13a90:	00065463          	bgez	a2,13a98 <__lock+0x28>
   13a94:	b00181a3          	sb	zero,-1277(gp) # 19303 <__libc+0x3>
   13a98:	c3c5                	beqz	a5,13b38 <__lock+0xc8>
   13a9a:	800006b7          	lui	a3,0x80000
   13a9e:	45a9                	li	a1,10
   13aa0:	fff6c813          	not	a6,a3
   13aa4:	0016861b          	addiw	a2,a3,1
   13aa8:	86be                	mv	a3,a5
   13aaa:	0007d463          	bgez	a5,13ab2 <__lock+0x42>
   13aae:	00f806bb          	addw	a3,a6,a5
   13ab2:	00d6053b          	addw	a0,a2,a3
   13ab6:	160727af          	lr.w.aqrl	a5,(a4)
   13aba:	00d79663          	bne	a5,a3,13ac6 <__lock+0x56>
   13abe:	1ea728af          	sc.w.aqrl	a7,a0,(a4)
   13ac2:	fe089ae3          	bnez	a7,13ab6 <__lock+0x46>
   13ac6:	2781                	sext.w	a5,a5
   13ac8:	06f68863          	beq	a3,a5,13b38 <__lock+0xc8>
   13acc:	35fd                	addiw	a1,a1,-1
   13ace:	fde9                	bnez	a1,13aa8 <__lock+0x38>
   13ad0:	431c                	lw	a5,0(a4)
   13ad2:	0007861b          	sext.w	a2,a5
   13ad6:	2785                	addiw	a5,a5,1
   13ad8:	160726af          	lr.w.aqrl	a3,(a4)
   13adc:	00c69563          	bne	a3,a2,13ae6 <__lock+0x76>
   13ae0:	1ef725af          	sc.w.aqrl	a1,a5,(a4)
   13ae4:	f9f5                	bnez	a1,13ad8 <__lock+0x68>
   13ae6:	2681                	sext.w	a3,a3
   13ae8:	fed614e3          	bne	a2,a3,13ad0 <__lock+0x60>
   13aec:	80000837          	lui	a6,0x80000
   13af0:	fda00313          	li	t1,-38
   13af4:	fff84e13          	not	t3,a6
   13af8:	86be                	mv	a3,a5
   13afa:	0207d363          	bgez	a5,13b20 <__lock+0xb0>
   13afe:	06200893          	li	a7,98
   13b02:	853a                	mv	a0,a4
   13b04:	08000593          	li	a1,128
   13b08:	863e                	mv	a2,a5
   13b0a:	4681                	li	a3,0
   13b0c:	00000073          	ecall
   13b10:	00651663          	bne	a0,t1,13b1c <__lock+0xac>
   13b14:	853a                	mv	a0,a4
   13b16:	4581                	li	a1,0
   13b18:	00000073          	ecall
   13b1c:	00fe06bb          	addw	a3,t3,a5
   13b20:	00d8063b          	addw	a2,a6,a3
   13b24:	160727af          	lr.w.aqrl	a5,(a4)
   13b28:	00d79563          	bne	a5,a3,13b32 <__lock+0xc2>
   13b2c:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   13b30:	f9f5                	bnez	a1,13b24 <__lock+0xb4>
   13b32:	2781                	sext.w	a5,a5
   13b34:	fcf692e3          	bne	a3,a5,13af8 <__lock+0x88>
   13b38:	8082                	ret

0000000000013b3a <__unlock>:
   13b3a:	4118                	lw	a4,0(a0)
   13b3c:	87aa                	mv	a5,a0
   13b3e:	04075a63          	bgez	a4,13b92 <__unlock+0x58>
   13b42:	800005b7          	lui	a1,0x80000
   13b46:	fff5c593          	not	a1,a1
   13b4a:	4398                	lw	a4,0(a5)
   13b4c:	0007069b          	sext.w	a3,a4
   13b50:	9f2d                	addw	a4,a4,a1
   13b52:	1607a62f          	lr.w.aqrl	a2,(a5)
   13b56:	00d61563          	bne	a2,a3,13b60 <__unlock+0x26>
   13b5a:	1ee7a52f          	sc.w.aqrl	a0,a4,(a5)
   13b5e:	f975                	bnez	a0,13b52 <__unlock+0x18>
   13b60:	0006071b          	sext.w	a4,a2
   13b64:	fee693e3          	bne	a3,a4,13b4a <__unlock+0x10>
   13b68:	80000737          	lui	a4,0x80000
   13b6c:	0705                	addi	a4,a4,1
   13b6e:	02e68263          	beq	a3,a4,13b92 <__unlock+0x58>
   13b72:	06200893          	li	a7,98
   13b76:	853e                	mv	a0,a5
   13b78:	08100593          	li	a1,129
   13b7c:	4605                	li	a2,1
   13b7e:	00000073          	ecall
   13b82:	fda00713          	li	a4,-38
   13b86:	00e51663          	bne	a0,a4,13b92 <__unlock+0x58>
   13b8a:	853e                	mv	a0,a5
   13b8c:	4585                	li	a1,1
   13b8e:	00000073          	ecall
   13b92:	8082                	ret

0000000000013b94 <__init_tp>:
   13b94:	1141                	addi	sp,sp,-16
   13b96:	e022                	sd	s0,0(sp)
   13b98:	e406                	sd	ra,8(sp)
   13b9a:	842a                	mv	s0,a0
   13b9c:	e108                	sd	a0,0(a0)
   13b9e:	0c850513          	addi	a0,a0,200
   13ba2:	143000ef          	jal	ra,144e4 <__set_thread_area>
   13ba6:	02054f63          	bltz	a0,13be4 <__init_tp+0x50>
   13baa:	e501                	bnez	a0,13bb2 <__init_tp+0x1e>
   13bac:	4785                	li	a5,1
   13bae:	b0f18023          	sb	a5,-1280(gp) # 19300 <__libc>
   13bb2:	4789                	li	a5,2
   13bb4:	d41c                	sw	a5,40(s0)
   13bb6:	06000893          	li	a7,96
   13bba:	36018513          	addi	a0,gp,864 # 19b60 <__thread_list_lock>
   13bbe:	00000073          	ecall
   13bc2:	b3818793          	addi	a5,gp,-1224 # 19338 <__libc+0x38>
   13bc6:	ec5c                	sd	a5,152(s0)
   13bc8:	07840793          	addi	a5,s0,120
   13bcc:	fc3c                	sd	a5,120(s0)
   13bce:	af01b783          	ld	a5,-1296(gp) # 192f0 <__sysinfo>
   13bd2:	d008                	sw	a0,32(s0)
   13bd4:	ec1c                	sd	a5,24(s0)
   13bd6:	e400                	sd	s0,8(s0)
   13bd8:	e800                	sd	s0,16(s0)
   13bda:	4501                	li	a0,0
   13bdc:	60a2                	ld	ra,8(sp)
   13bde:	6402                	ld	s0,0(sp)
   13be0:	0141                	addi	sp,sp,16
   13be2:	8082                	ret
   13be4:	557d                	li	a0,-1
   13be6:	bfdd                	j	13bdc <__init_tp+0x48>

0000000000013be8 <__copy_tls>:
   13be8:	7139                	addi	sp,sp,-64
   13bea:	ec4e                	sd	s3,24(sp)
   13bec:	b0018993          	addi	s3,gp,-1280 # 19300 <__libc>
   13bf0:	0289b783          	ld	a5,40(s3)
   13bf4:	f426                	sd	s1,40(sp)
   13bf6:	0189b483          	ld	s1,24(s3)
   13bfa:	078e                	slli	a5,a5,0x3
   13bfc:	f3800713          	li	a4,-200
   13c00:	14e1                	addi	s1,s1,-8
   13c02:	8c9d                	sub	s1,s1,a5
   13c04:	0209b783          	ld	a5,32(s3)
   13c08:	8f09                	sub	a4,a4,a0
   13c0a:	f04a                	sd	s2,32(sp)
   13c0c:	17fd                	addi	a5,a5,-1
   13c0e:	8ff9                	and	a5,a5,a4
   13c10:	0109b903          	ld	s2,16(s3)
   13c14:	f822                	sd	s0,48(sp)
   13c16:	e456                	sd	s5,8(sp)
   13c18:	94aa                	add	s1,s1,a0
   13c1a:	00f50433          	add	s0,a0,a5
   13c1e:	6a85                	lui	s5,0x1
   13c20:	e852                	sd	s4,16(sp)
   13c22:	e05a                	sd	s6,0(sp)
   13c24:	fc06                	sd	ra,56(sp)
   13c26:	0c840b13          	addi	s6,s0,200
   13c2a:	00848a13          	addi	s4,s1,8
   13c2e:	800a8a93          	addi	s5,s5,-2048 # 800 <exit-0xf920>
   13c32:	02091163          	bnez	s2,13c54 <__copy_tls+0x6c>
   13c36:	0289b783          	ld	a5,40(s3)
   13c3a:	70e2                	ld	ra,56(sp)
   13c3c:	8522                	mv	a0,s0
   13c3e:	e09c                	sd	a5,0(s1)
   13c40:	e064                	sd	s1,192(s0)
   13c42:	7442                	ld	s0,48(sp)
   13c44:	74a2                	ld	s1,40(sp)
   13c46:	7902                	ld	s2,32(sp)
   13c48:	69e2                	ld	s3,24(sp)
   13c4a:	6a42                	ld	s4,16(sp)
   13c4c:	6aa2                	ld	s5,8(sp)
   13c4e:	6b02                	ld	s6,0(sp)
   13c50:	6121                	addi	sp,sp,64
   13c52:	8082                	ret
   13c54:	02893783          	ld	a5,40(s2)
   13c58:	00893583          	ld	a1,8(s2)
   13c5c:	0a21                	addi	s4,s4,8
   13c5e:	97da                	add	a5,a5,s6
   13c60:	97d6                	add	a5,a5,s5
   13c62:	fefa3c23          	sd	a5,-8(s4)
   13c66:	02893503          	ld	a0,40(s2)
   13c6a:	01093603          	ld	a2,16(s2)
   13c6e:	955a                	add	a0,a0,s6
   13c70:	8b3ff0ef          	jal	ra,13522 <memcpy>
   13c74:	00093903          	ld	s2,0(s2)
   13c78:	bf6d                	j	13c32 <__copy_tls+0x4a>

0000000000013c7a <__init_tls>:
   13c7a:	01853e83          	ld	t4,24(a0)
   13c7e:	9e418313          	addi	t1,gp,-1564 # 191e4 <__default_stacksize>
   13c82:	02853803          	ld	a6,40(a0)
   13c86:	00032583          	lw	a1,0(t1)
   13c8a:	1141                	addi	sp,sp,-16
   13c8c:	6474e8b7          	lui	a7,0x6474e
   13c90:	e406                	sd	ra,8(sp)
   13c92:	e022                	sd	s0,0(sp)
   13c94:	87f6                	mv	a5,t4
   13c96:	4e01                	li	t3,0
   13c98:	4701                	li	a4,0
   13c9a:	4681                	li	a3,0
   13c9c:	4f99                	li	t6,6
   13c9e:	4289                	li	t0,2
   13ca0:	00005f17          	auipc	t5,0x5
   13ca4:	560f3f03          	ld	t5,1376(t5) # 19200 <_GLOBAL_OFFSET_TABLE_+0x8>
   13ca8:	439d                	li	t2,7
   13caa:	55188893          	addi	a7,a7,1361 # 6474e551 <__BSS_END__+0x64734849>
   13cae:	008000b7          	lui	ra,0x800
   13cb2:	08081c63          	bnez	a6,13d4a <__init_tls+0xd0>
   13cb6:	000e0463          	beqz	t3,13cbe <__init_tls+0x44>
   13cba:	00b32023          	sw	a1,0(t1)
   13cbe:	4b818793          	addi	a5,gp,1208 # 19cb8 <main_tls>
   13cc2:	b0018613          	addi	a2,gp,-1280 # 19300 <__libc>
   13cc6:	ce89                	beqz	a3,13ce0 <__init_tls+0x66>
   13cc8:	6a8c                	ld	a1,16(a3)
   13cca:	ea1c                	sd	a5,16(a2)
   13ccc:	972e                	add	a4,a4,a1
   13cce:	e798                	sd	a4,8(a5)
   13cd0:	7298                	ld	a4,32(a3)
   13cd2:	eb98                	sd	a4,16(a5)
   13cd4:	7698                	ld	a4,40(a3)
   13cd6:	ef98                	sd	a4,24(a5)
   13cd8:	7a98                	ld	a4,48(a3)
   13cda:	f398                	sd	a4,32(a5)
   13cdc:	4705                	li	a4,1
   13cde:	f618                	sd	a4,40(a2)
   13ce0:	0187b803          	ld	a6,24(a5)
   13ce4:	6794                	ld	a3,8(a5)
   13ce6:	738c                	ld	a1,32(a5)
   13ce8:	00d80733          	add	a4,a6,a3
   13cec:	fff58513          	addi	a0,a1,-1 # ffffffff7fffffff <__BSS_END__+0xffffffff7ffe62f7>
   13cf0:	40e00733          	neg	a4,a4
   13cf4:	8f69                	and	a4,a4,a0
   13cf6:	8ee9                	and	a3,a3,a0
   13cf8:	9742                	add	a4,a4,a6
   13cfa:	ef98                	sd	a4,24(a5)
   13cfc:	f794                	sd	a3,40(a5)
   13cfe:	451d                	li	a0,7
   13d00:	00b56463          	bltu	a0,a1,13d08 <__init_tls+0x8e>
   13d04:	45a1                	li	a1,8
   13d06:	f38c                	sd	a1,32(a5)
   13d08:	739c                	ld	a5,32(a5)
   13d0a:	36818513          	addi	a0,gp,872 # 19b68 <builtin_tls>
   13d0e:	0df78593          	addi	a1,a5,223
   13d12:	95b6                	add	a1,a1,a3
   13d14:	95ba                	add	a1,a1,a4
   13d16:	99e1                	andi	a1,a1,-8
   13d18:	f21c                	sd	a5,32(a2)
   13d1a:	ee0c                	sd	a1,24(a2)
   13d1c:	15000793          	li	a5,336
   13d20:	00b7fc63          	bgeu	a5,a1,13d38 <__init_tls+0xbe>
   13d24:	0de00893          	li	a7,222
   13d28:	4501                	li	a0,0
   13d2a:	460d                	li	a2,3
   13d2c:	02200693          	li	a3,34
   13d30:	577d                	li	a4,-1
   13d32:	4781                	li	a5,0
   13d34:	00000073          	ecall
   13d38:	eb1ff0ef          	jal	ra,13be8 <__copy_tls>
   13d3c:	e59ff0ef          	jal	ra,13b94 <__init_tp>
   13d40:	04055b63          	bgez	a0,13d96 <__init_tls+0x11c>
   13d44:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   13d48:	9002                	ebreak
   13d4a:	4390                	lw	a2,0(a5)
   13d4c:	01f61963          	bne	a2,t6,13d5e <__init_tls+0xe4>
   13d50:	6b98                	ld	a4,16(a5)
   13d52:	40ee8733          	sub	a4,t4,a4
   13d56:	7110                	ld	a2,32(a0)
   13d58:	187d                	addi	a6,a6,-1
   13d5a:	97b2                	add	a5,a5,a2
   13d5c:	bf99                	j	13cb2 <__init_tls+0x38>
   13d5e:	02560463          	beq	a2,t0,13d86 <__init_tls+0x10c>
   13d62:	02760863          	beq	a2,t2,13d92 <__init_tls+0x118>
   13d66:	ff1618e3          	bne	a2,a7,13d56 <__init_tls+0xdc>
   13d6a:	7790                	ld	a2,40(a5)
   13d6c:	02059413          	slli	s0,a1,0x20
   13d70:	9001                	srli	s0,s0,0x20
   13d72:	fec472e3          	bgeu	s0,a2,13d56 <__init_tls+0xdc>
   13d76:	00c0f463          	bgeu	ra,a2,13d7e <__init_tls+0x104>
   13d7a:	00800637          	lui	a2,0x800
   13d7e:	0006059b          	sext.w	a1,a2
   13d82:	4e05                	li	t3,1
   13d84:	bfc9                	j	13d56 <__init_tls+0xdc>
   13d86:	fc0f08e3          	beqz	t5,13d56 <__init_tls+0xdc>
   13d8a:	6b98                	ld	a4,16(a5)
   13d8c:	40ef0733          	sub	a4,t5,a4
   13d90:	b7d9                	j	13d56 <__init_tls+0xdc>
   13d92:	86be                	mv	a3,a5
   13d94:	b7c9                	j	13d56 <__init_tls+0xdc>
   13d96:	60a2                	ld	ra,8(sp)
   13d98:	6402                	ld	s0,0(sp)
   13d9a:	0141                	addi	sp,sp,16
   13d9c:	8082                	ret

0000000000013d9e <__errno_location>:
   13d9e:	8512                	mv	a0,tp
   13da0:	f5c50513          	addi	a0,a0,-164
   13da4:	8082                	ret

0000000000013da6 <__strerror_l>:
   13da6:	08300793          	li	a5,131
   13daa:	00a7f363          	bgeu	a5,a0,13db0 <__strerror_l+0xa>
   13dae:	4501                	li	a0,0
   13db0:	0506                	slli	a0,a0,0x1
   13db2:	00003797          	auipc	a5,0x3
   13db6:	d6e78793          	addi	a5,a5,-658 # 16b20 <errmsgidx>
   13dba:	97aa                	add	a5,a5,a0
   13dbc:	0007d783          	lhu	a5,0(a5)
   13dc0:	758c                	ld	a1,40(a1)
   13dc2:	00003517          	auipc	a0,0x3
   13dc6:	e6650513          	addi	a0,a0,-410 # 16c28 <errmsgstr>
   13dca:	953e                	add	a0,a0,a5
   13dcc:	a869                	j	13e66 <__lctrans>

0000000000013dce <strerror>:
   13dce:	8792                	mv	a5,tp
   13dd0:	fd07b583          	ld	a1,-48(a5)
   13dd4:	bfc9                	j	13da6 <__strerror_l>

0000000000013dd6 <_Exit>:
   13dd6:	87aa                	mv	a5,a0
   13dd8:	05e00893          	li	a7,94
   13ddc:	00000073          	ecall
   13de0:	05d00893          	li	a7,93
   13de4:	853e                	mv	a0,a5
   13de6:	bfdd                	j	13ddc <_Exit+0x6>

0000000000013de8 <abort>:
   13de8:	7139                	addi	sp,sp,-64
   13dea:	4519                	li	a0,6
   13dec:	fc06                	sd	ra,56(sp)
   13dee:	3a4000ef          	jal	ra,14192 <raise>
   13df2:	4501                	li	a0,0
   13df4:	35c000ef          	jal	ra,14150 <__block_all_sigs>
   13df8:	4e818513          	addi	a0,gp,1256 # 19ce8 <__abort_lock>
   13dfc:	c75ff0ef          	jal	ra,13a70 <__lock>
   13e00:	08600893          	li	a7,134
   13e04:	e802                	sd	zero,16(sp)
   13e06:	ec02                	sd	zero,24(sp)
   13e08:	f002                	sd	zero,32(sp)
   13e0a:	f402                	sd	zero,40(sp)
   13e0c:	4519                	li	a0,6
   13e0e:	080c                	addi	a1,sp,16
   13e10:	4601                	li	a2,0
   13e12:	46a1                	li	a3,8
   13e14:	00000073          	ecall
   13e18:	8792                	mv	a5,tp
   13e1a:	08200893          	li	a7,130
   13e1e:	f587a503          	lw	a0,-168(a5)
   13e22:	4599                	li	a1,6
   13e24:	00000073          	ecall
   13e28:	02000793          	li	a5,32
   13e2c:	e43e                	sd	a5,8(sp)
   13e2e:	08700893          	li	a7,135
   13e32:	4505                	li	a0,1
   13e34:	002c                	addi	a1,sp,8
   13e36:	00000073          	ecall
   13e3a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   13e3e:	9002                	ebreak

0000000000013e40 <__syscall_ret>:
   13e40:	1141                	addi	sp,sp,-16
   13e42:	e022                	sd	s0,0(sp)
   13e44:	e406                	sd	ra,8(sp)
   13e46:	77fd                	lui	a5,0xfffff
   13e48:	842a                	mv	s0,a0
   13e4a:	00a7e663          	bltu	a5,a0,13e56 <__syscall_ret+0x16>
   13e4e:	60a2                	ld	ra,8(sp)
   13e50:	6402                	ld	s0,0(sp)
   13e52:	0141                	addi	sp,sp,16
   13e54:	8082                	ret
   13e56:	f49ff0ef          	jal	ra,13d9e <__errno_location>
   13e5a:	4080043b          	negw	s0,s0
   13e5e:	c100                	sw	s0,0(a0)
   13e60:	557d                	li	a0,-1
   13e62:	b7f5                	j	13e4e <__syscall_ret+0xe>

0000000000013e64 <__lctrans_impl>:
   13e64:	8082                	ret

0000000000013e66 <__lctrans>:
   13e66:	bffd                	j	13e64 <__lctrans_impl>

0000000000013e68 <__lctrans_cur>:
   13e68:	8792                	mv	a5,tp
   13e6a:	fd07b783          	ld	a5,-48(a5) # ffffffffffffefd0 <__BSS_END__+0xfffffffffffe52c8>
   13e6e:	778c                	ld	a1,40(a5)
   13e70:	bfd5                	j	13e64 <__lctrans_impl>

0000000000013e72 <set_size>:
   13e72:	40a587b3          	sub	a5,a1,a0
   13e76:	9f91                	subw	a5,a5,a2
   13e78:	cf91                	beqz	a5,13e94 <set_size+0x22>
   13e7a:	40f0073b          	negw	a4,a5
   13e7e:	972e                	add	a4,a4,a1
   13e80:	00070023          	sb	zero,0(a4) # ffffffff80000000 <__BSS_END__+0xffffffff7ffe62f8>
   13e84:	4711                	li	a4,4
   13e86:	00f75763          	bge	a4,a5,13e94 <set_size+0x22>
   13e8a:	fef5ae23          	sw	a5,-4(a1)
   13e8e:	fe058da3          	sb	zero,-5(a1)
   13e92:	4795                	li	a5,5
   13e94:	ffd54703          	lbu	a4,-3(a0)
   13e98:	0057979b          	slliw	a5,a5,0x5
   13e9c:	8b7d                	andi	a4,a4,31
   13e9e:	9fb9                	addw	a5,a5,a4
   13ea0:	fef50ea3          	sb	a5,-3(a0)
   13ea4:	8082                	ret

0000000000013ea6 <aligned_alloc>:
   13ea6:	7179                	addi	sp,sp,-48
   13ea8:	40a007b3          	neg	a5,a0
   13eac:	f406                	sd	ra,40(sp)
   13eae:	f022                	sd	s0,32(sp)
   13eb0:	ec26                	sd	s1,24(sp)
   13eb2:	8fe9                	and	a5,a5,a0
   13eb4:	00a78c63          	beq	a5,a0,13ecc <aligned_alloc+0x26>
   13eb8:	ee7ff0ef          	jal	ra,13d9e <__errno_location>
   13ebc:	47d9                	li	a5,22
   13ebe:	c11c                	sw	a5,0(a0)
   13ec0:	4501                	li	a0,0
   13ec2:	70a2                	ld	ra,40(sp)
   13ec4:	7402                	ld	s0,32(sp)
   13ec6:	64e2                	ld	s1,24(sp)
   13ec8:	6145                	addi	sp,sp,48
   13eca:	8082                	ret
   13ecc:	fff7c713          	not	a4,a5
   13ed0:	862e                	mv	a2,a1
   13ed2:	00b76663          	bltu	a4,a1,13ede <aligned_alloc+0x38>
   13ed6:	577d                	li	a4,-1
   13ed8:	8375                	srli	a4,a4,0x1d
   13eda:	00f77663          	bgeu	a4,a5,13ee6 <aligned_alloc+0x40>
   13ede:	ec1ff0ef          	jal	ra,13d9e <__errno_location>
   13ee2:	47b1                	li	a5,12
   13ee4:	bfe9                	j	13ebe <aligned_alloc+0x18>
   13ee6:	f401a783          	lw	a5,-192(gp) # 19740 <__malloc_replaced>
   13eea:	842a                	mv	s0,a0
   13eec:	c781                	beqz	a5,13ef4 <aligned_alloc+0x4e>
   13eee:	f3c1a783          	lw	a5,-196(gp) # 1973c <__aligned_alloc_replaced>
   13ef2:	d7f5                	beqz	a5,13ede <aligned_alloc+0x38>
   13ef4:	47c1                	li	a5,16
   13ef6:	00f47363          	bgeu	s0,a5,13efc <aligned_alloc+0x56>
   13efa:	4441                	li	s0,16
   13efc:	ff060513          	addi	a0,a2,-16 # 7ffff0 <__BSS_END__+0x7e62e8>
   13f00:	9522                	add	a0,a0,s0
   13f02:	e432                	sd	a2,8(sp)
   13f04:	aabfd0ef          	jal	ra,119ae <__libc_malloc_impl>
   13f08:	dd4d                	beqz	a0,13ec2 <aligned_alloc+0x1c>
   13f0a:	00f57793          	andi	a5,a0,15
   13f0e:	6622                	ld	a2,8(sp)
   13f10:	c781                	beqz	a5,13f18 <aligned_alloc+0x72>
   13f12:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   13f16:	9002                	ebreak
   13f18:	ffd54683          	lbu	a3,-3(a0)
   13f1c:	ffc54783          	lbu	a5,-4(a0)
   13f20:	ffe55883          	lhu	a7,-2(a0)
   13f24:	01f6f313          	andi	t1,a3,31
   13f28:	869a                	mv	a3,t1
   13f2a:	cb81                	beqz	a5,13f3a <aligned_alloc+0x94>
   13f2c:	fe0893e3          	bnez	a7,13f12 <aligned_alloc+0x6c>
   13f30:	ff852883          	lw	a7,-8(a0)
   13f34:	67c1                	lui	a5,0x10
   13f36:	fcf8cee3          	blt	a7,a5,13f12 <aligned_alloc+0x6c>
   13f3a:	0048979b          	slliw	a5,a7,0x4
   13f3e:	40f507b3          	sub	a5,a0,a5
   13f42:	ff07b583          	ld	a1,-16(a5) # fff0 <exit-0x130>
   13f46:	17c1                	addi	a5,a5,-16
   13f48:	6998                	ld	a4,16(a1)
   13f4a:	fce794e3          	bne	a5,a4,13f12 <aligned_alloc+0x6c>
   13f4e:	719c                	ld	a5,32(a1)
   13f50:	01f7f813          	andi	a6,a5,31
   13f54:	fad84fe3          	blt	a6,a3,13f12 <aligned_alloc+0x6c>
   13f58:	0185a803          	lw	a6,24(a1)
   13f5c:	00d8583b          	srlw	a6,a6,a3
   13f60:	00187813          	andi	a6,a6,1
   13f64:	fa0817e3          	bnez	a6,13f12 <aligned_alloc+0x6c>
   13f68:	01c5a803          	lw	a6,28(a1)
   13f6c:	00d8583b          	srlw	a6,a6,a3
   13f70:	00187813          	andi	a6,a6,1
   13f74:	f8081fe3          	bnez	a6,13f12 <aligned_alloc+0x6c>
   13f78:	787d                	lui	a6,0xfffff
   13f7a:	0105f5b3          	and	a1,a1,a6
   13f7e:	0005b803          	ld	a6,0(a1)
   13f82:	00005597          	auipc	a1,0x5
   13f86:	4165b583          	ld	a1,1046(a1) # 19398 <__malloc_context>
   13f8a:	f8b814e3          	bne	a6,a1,13f12 <aligned_alloc+0x6c>
   13f8e:	0067d813          	srli	a6,a5,0x6
   13f92:	03f87813          	andi	a6,a6,63
   13f96:	02f00593          	li	a1,47
   13f9a:	0705ea63          	bltu	a1,a6,1400e <aligned_alloc+0x168>
   13f9e:	00181e13          	slli	t3,a6,0x1
   13fa2:	00002597          	auipc	a1,0x2
   13fa6:	6d658593          	addi	a1,a1,1750 # 16678 <__malloc_size_classes>
   13faa:	95f2                	add	a1,a1,t3
   13fac:	0005d583          	lhu	a1,0(a1)
   13fb0:	02b68e3b          	mulw	t3,a3,a1
   13fb4:	f5c8cfe3          	blt	a7,t3,13f12 <aligned_alloc+0x6c>
   13fb8:	01c585bb          	addw	a1,a1,t3
   13fbc:	f4b8dbe3          	bge	a7,a1,13f12 <aligned_alloc+0x6c>
   13fc0:	75fd                	lui	a1,0xfffff
   13fc2:	8dfd                	and	a1,a1,a5
   13fc4:	c599                	beqz	a1,13fd2 <aligned_alloc+0x12c>
   13fc6:	00c7d693          	srli	a3,a5,0xc
   13fca:	06a2                	slli	a3,a3,0x8
   13fcc:	16fd                	addi	a3,a3,-1
   13fce:	f516e2e3          	bltu	a3,a7,13f12 <aligned_alloc+0x6c>
   13fd2:	01f7f693          	andi	a3,a5,31
   13fd6:	e6a1                	bnez	a3,1401e <aligned_alloc+0x178>
   13fd8:	c1b9                	beqz	a1,1401e <aligned_alloc+0x178>
   13fda:	83b1                	srli	a5,a5,0xc
   13fdc:	07b2                	slli	a5,a5,0xc
   13fde:	17c1                	addi	a5,a5,-16
   13fe0:	00130693          	addi	a3,t1,1
   13fe4:	02f304b3          	mul	s1,t1,a5
   13fe8:	0741                	addi	a4,a4,16
   13fea:	02f687b3          	mul	a5,a3,a5
   13fee:	fff40693          	addi	a3,s0,-1
   13ff2:	94ba                	add	s1,s1,a4
   13ff4:	17f1                	addi	a5,a5,-4
   13ff6:	00f705b3          	add	a1,a4,a5
   13ffa:	40a007b3          	neg	a5,a0
   13ffe:	00d7f433          	and	s0,a5,a3
   14002:	e80d                	bnez	s0,14034 <aligned_alloc+0x18e>
   14004:	e42a                	sd	a0,8(sp)
   14006:	e6dff0ef          	jal	ra,13e72 <set_size>
   1400a:	6522                	ld	a0,8(sp)
   1400c:	bd5d                	j	13ec2 <aligned_alloc+0x1c>
   1400e:	6685                	lui	a3,0x1
   14010:	fc068693          	addi	a3,a3,-64 # fc0 <exit-0xf160>
   14014:	00d7f5b3          	and	a1,a5,a3
   14018:	eed59de3          	bne	a1,a3,13f12 <aligned_alloc+0x6c>
   1401c:	b755                	j	13fc0 <aligned_alloc+0x11a>
   1401e:	0806                	slli	a6,a6,0x1
   14020:	00002797          	auipc	a5,0x2
   14024:	65878793          	addi	a5,a5,1624 # 16678 <__malloc_size_classes>
   14028:	97c2                	add	a5,a5,a6
   1402a:	0007d783          	lhu	a5,0(a5)
   1402e:	0047979b          	slliw	a5,a5,0x4
   14032:	b77d                	j	13fe0 <aligned_alloc+0x13a>
   14034:	9522                	add	a0,a0,s0
   14036:	40e50733          	sub	a4,a0,a4
   1403a:	8311                	srli	a4,a4,0x4
   1403c:	0007079b          	sext.w	a5,a4
   14040:	66c1                	lui	a3,0x10
   14042:	02d7f663          	bgeu	a5,a3,1406e <aligned_alloc+0x1c8>
   14046:	fee51f23          	sh	a4,-2(a0)
   1404a:	4781                	li	a5,0
   1404c:	fef50e23          	sb	a5,-4(a0)
   14050:	fe650ea3          	sb	t1,-3(a0)
   14054:	e42a                	sd	a0,8(sp)
   14056:	e1dff0ef          	jal	ra,13e72 <set_size>
   1405a:	6522                	ld	a0,8(sp)
   1405c:	409507b3          	sub	a5,a0,s1
   14060:	8391                	srli	a5,a5,0x4
   14062:	fef49f23          	sh	a5,-2(s1)
   14066:	5781                	li	a5,-32
   14068:	fef48ea3          	sb	a5,-3(s1)
   1406c:	bd99                	j	13ec2 <aligned_alloc+0x1c>
   1406e:	fef52c23          	sw	a5,-8(a0)
   14072:	fe051f23          	sh	zero,-2(a0)
   14076:	4785                	li	a5,1
   14078:	bfd1                	j	1404c <aligned_alloc+0x1a6>

000000000001407a <__fpclassifyl>:
   1407a:	6721                	lui	a4,0x8
   1407c:	0305d693          	srli	a3,a1,0x30
   14080:	177d                	addi	a4,a4,-1
   14082:	05c2                	slli	a1,a1,0x10
   14084:	8ef9                	and	a3,a3,a4
   14086:	87aa                	mv	a5,a0
   14088:	81c1                	srli	a1,a1,0x10
   1408a:	e691                	bnez	a3,14096 <__fpclassifyl+0x1c>
   1408c:	8dc9                	or	a1,a1,a0
   1408e:	00b03533          	snez	a0,a1
   14092:	0509                	addi	a0,a0,2
   14094:	8082                	ret
   14096:	4511                	li	a0,4
   14098:	00e69563          	bne	a3,a4,140a2 <__fpclassifyl+0x28>
   1409c:	8ddd                	or	a1,a1,a5
   1409e:	0015b513          	seqz	a0,a1
   140a2:	8082                	ret

00000000000140a4 <__signbitl>:
   140a4:	03f5d513          	srli	a0,a1,0x3f
   140a8:	8082                	ret

00000000000140aa <frexpl>:
   140aa:	6721                	lui	a4,0x8
   140ac:	1101                	addi	sp,sp,-32
   140ae:	0305d793          	srli	a5,a1,0x30
   140b2:	177d                	addi	a4,a4,-1
   140b4:	e822                	sd	s0,16(sp)
   140b6:	e426                	sd	s1,8(sp)
   140b8:	e04a                	sd	s2,0(sp)
   140ba:	ec06                	sd	ra,24(sp)
   140bc:	8932                	mv	s2,a2
   140be:	00e7f633          	and	a2,a5,a4
   140c2:	84aa                	mv	s1,a0
   140c4:	842e                	mv	s0,a1
   140c6:	e629                	bnez	a2,14110 <frexpl+0x66>
   140c8:	4681                	li	a3,0
   140ca:	7db000ef          	jal	ra,150a4 <__eqtf2>
   140ce:	cd15                	beqz	a0,1410a <frexpl+0x60>
   140d0:	00003797          	auipc	a5,0x3
   140d4:	28078793          	addi	a5,a5,640 # 17350 <errmsgstr+0x728>
   140d8:	6390                	ld	a2,0(a5)
   140da:	6794                	ld	a3,8(a5)
   140dc:	8526                	mv	a0,s1
   140de:	85a2                	mv	a1,s0
   140e0:	052010ef          	jal	ra,15132 <__multf3>
   140e4:	864a                	mv	a2,s2
   140e6:	fc5ff0ef          	jal	ra,140aa <frexpl>
   140ea:	00092783          	lw	a5,0(s2)
   140ee:	84aa                	mv	s1,a0
   140f0:	842e                	mv	s0,a1
   140f2:	f887879b          	addiw	a5,a5,-120
   140f6:	00f92023          	sw	a5,0(s2)
   140fa:	60e2                	ld	ra,24(sp)
   140fc:	85a2                	mv	a1,s0
   140fe:	6442                	ld	s0,16(sp)
   14100:	6902                	ld	s2,0(sp)
   14102:	8526                	mv	a0,s1
   14104:	64a2                	ld	s1,8(sp)
   14106:	6105                	addi	sp,sp,32
   14108:	8082                	ret
   1410a:	00092023          	sw	zero,0(s2)
   1410e:	b7f5                	j	140fa <frexpl+0x50>
   14110:	0006069b          	sext.w	a3,a2
   14114:	fee603e3          	beq	a2,a4,140fa <frexpl+0x50>
   14118:	7771                	lui	a4,0xffffc
   1411a:	2709                	addiw	a4,a4,2
   1411c:	9f35                	addw	a4,a4,a3
   1411e:	00e92023          	sw	a4,0(s2)
   14122:	7761                	lui	a4,0xffff8
   14124:	8ff9                	and	a5,a5,a4
   14126:	6711                	lui	a4,0x4
   14128:	1779                	addi	a4,a4,-2
   1412a:	8fd9                	or	a5,a5,a4
   1412c:	01059413          	slli	s0,a1,0x10
   14130:	17c2                	slli	a5,a5,0x30
   14132:	8041                	srli	s0,s0,0x10
   14134:	8c5d                	or	s0,s0,a5
   14136:	b7d1                	j	140fa <frexpl+0x50>

0000000000014138 <wctomb>:
   14138:	c911                	beqz	a0,1414c <wctomb+0x14>
   1413a:	1141                	addi	sp,sp,-16
   1413c:	4601                	li	a2,0
   1413e:	e406                	sd	ra,8(sp)
   14140:	3b6000ef          	jal	ra,144f6 <wcrtomb>
   14144:	60a2                	ld	ra,8(sp)
   14146:	2501                	sext.w	a0,a0
   14148:	0141                	addi	sp,sp,16
   1414a:	8082                	ret
   1414c:	4501                	li	a0,0
   1414e:	8082                	ret

0000000000014150 <__block_all_sigs>:
   14150:	862a                	mv	a2,a0
   14152:	08700893          	li	a7,135
   14156:	4501                	li	a0,0
   14158:	00003597          	auipc	a1,0x3
   1415c:	20858593          	addi	a1,a1,520 # 17360 <all_mask>
   14160:	46a1                	li	a3,8
   14162:	00000073          	ecall
   14166:	8082                	ret

0000000000014168 <__block_app_sigs>:
   14168:	862a                	mv	a2,a0
   1416a:	08700893          	li	a7,135
   1416e:	4501                	li	a0,0
   14170:	00003597          	auipc	a1,0x3
   14174:	1f858593          	addi	a1,a1,504 # 17368 <app_mask>
   14178:	46a1                	li	a3,8
   1417a:	00000073          	ecall
   1417e:	8082                	ret

0000000000014180 <__restore_sigs>:
   14180:	85aa                	mv	a1,a0
   14182:	08700893          	li	a7,135
   14186:	4509                	li	a0,2
   14188:	4601                	li	a2,0
   1418a:	46a1                	li	a3,8
   1418c:	00000073          	ecall
   14190:	8082                	ret

0000000000014192 <raise>:
   14192:	7171                	addi	sp,sp,-176
   14194:	ed26                	sd	s1,152(sp)
   14196:	0804                	addi	s1,sp,16
   14198:	e42a                	sd	a0,8(sp)
   1419a:	8526                	mv	a0,s1
   1419c:	f506                	sd	ra,168(sp)
   1419e:	f122                	sd	s0,160(sp)
   141a0:	fc9ff0ef          	jal	ra,14168 <__block_app_sigs>
   141a4:	8792                	mv	a5,tp
   141a6:	08200893          	li	a7,130
   141aa:	f587a503          	lw	a0,-168(a5)
   141ae:	65a2                	ld	a1,8(sp)
   141b0:	00000073          	ecall
   141b4:	c8dff0ef          	jal	ra,13e40 <__syscall_ret>
   141b8:	842a                	mv	s0,a0
   141ba:	8526                	mv	a0,s1
   141bc:	fc5ff0ef          	jal	ra,14180 <__restore_sigs>
   141c0:	70aa                	ld	ra,168(sp)
   141c2:	0004051b          	sext.w	a0,s0
   141c6:	740a                	ld	s0,160(sp)
   141c8:	64ea                	ld	s1,152(sp)
   141ca:	614d                	addi	sp,sp,176
   141cc:	8082                	ret

00000000000141ce <__lockfile>:
   141ce:	08c52783          	lw	a5,140(a0)
   141d2:	2781                	sext.w	a5,a5
   141d4:	8712                	mv	a4,tp
   141d6:	c00006b7          	lui	a3,0xc0000
   141da:	f5872703          	lw	a4,-168(a4) # 3f58 <exit-0xc1c8>
   141de:	16fd                	addi	a3,a3,-1
   141e0:	8ff5                	and	a5,a5,a3
   141e2:	08e78263          	beq	a5,a4,14266 <__lockfile+0x98>
   141e6:	08c50793          	addi	a5,a0,140
   141ea:	4601                	li	a2,0
   141ec:	1607a6af          	lr.w.aqrl	a3,(a5)
   141f0:	00c69563          	bne	a3,a2,141fa <__lockfile+0x2c>
   141f4:	1ee7a5af          	sc.w.aqrl	a1,a4,(a5)
   141f8:	f9f5                	bnez	a1,141ec <__lockfile+0x1e>
   141fa:	2681                	sext.w	a3,a3
   141fc:	c295                	beqz	a3,14220 <__lockfile+0x52>
   141fe:	40000837          	lui	a6,0x40000
   14202:	01076733          	or	a4,a4,a6
   14206:	4301                	li	t1,0
   14208:	2701                	sext.w	a4,a4
   1420a:	fda00e13          	li	t3,-38
   1420e:	1607a6af          	lr.w.aqrl	a3,(a5)
   14212:	00669563          	bne	a3,t1,1421c <__lockfile+0x4e>
   14216:	1ee7a62f          	sc.w.aqrl	a2,a4,(a5)
   1421a:	fa75                	bnez	a2,1420e <__lockfile+0x40>
   1421c:	2681                	sext.w	a3,a3
   1421e:	e299                	bnez	a3,14224 <__lockfile+0x56>
   14220:	4505                	li	a0,1
   14222:	8082                	ret
   14224:	0106f5b3          	and	a1,a3,a6
   14228:	0106e633          	or	a2,a3,a6
   1422c:	2581                	sext.w	a1,a1
   1422e:	2601                	sext.w	a2,a2
   14230:	c185                	beqz	a1,14250 <__lockfile+0x82>
   14232:	06200893          	li	a7,98
   14236:	853e                	mv	a0,a5
   14238:	08000593          	li	a1,128
   1423c:	4681                	li	a3,0
   1423e:	00000073          	ecall
   14242:	fdc516e3          	bne	a0,t3,1420e <__lockfile+0x40>
   14246:	853e                	mv	a0,a5
   14248:	4581                	li	a1,0
   1424a:	00000073          	ecall
   1424e:	b7c1                	j	1420e <__lockfile+0x40>
   14250:	1607a5af          	lr.w.aqrl	a1,(a5)
   14254:	00d59563          	bne	a1,a3,1425e <__lockfile+0x90>
   14258:	1ec7a52f          	sc.w.aqrl	a0,a2,(a5)
   1425c:	f975                	bnez	a0,14250 <__lockfile+0x82>
   1425e:	2581                	sext.w	a1,a1
   14260:	fad597e3          	bne	a1,a3,1420e <__lockfile+0x40>
   14264:	b7f9                	j	14232 <__lockfile+0x64>
   14266:	4501                	li	a0,0
   14268:	8082                	ret

000000000001426a <__unlockfile>:
   1426a:	08c50713          	addi	a4,a0,140
   1426e:	4601                	li	a2,0
   14270:	08c52783          	lw	a5,140(a0)
   14274:	2781                	sext.w	a5,a5
   14276:	160726af          	lr.w.aqrl	a3,(a4)
   1427a:	00f69563          	bne	a3,a5,14284 <__unlockfile+0x1a>
   1427e:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   14282:	f9f5                	bnez	a1,14276 <__unlockfile+0xc>
   14284:	2681                	sext.w	a3,a3
   14286:	fed795e3          	bne	a5,a3,14270 <__unlockfile+0x6>
   1428a:	83f9                	srli	a5,a5,0x1e
   1428c:	8b85                	andi	a5,a5,1
   1428e:	c38d                	beqz	a5,142b0 <__unlockfile+0x46>
   14290:	06200893          	li	a7,98
   14294:	853a                	mv	a0,a4
   14296:	08100593          	li	a1,129
   1429a:	4605                	li	a2,1
   1429c:	00000073          	ecall
   142a0:	fda00793          	li	a5,-38
   142a4:	00f51663          	bne	a0,a5,142b0 <__unlockfile+0x46>
   142a8:	853a                	mv	a0,a4
   142aa:	4585                	li	a1,1
   142ac:	00000073          	ecall
   142b0:	8082                	ret

00000000000142b2 <__overflow>:
   142b2:	711c                	ld	a5,32(a0)
   142b4:	1101                	addi	sp,sp,-32
   142b6:	e822                	sd	s0,16(sp)
   142b8:	ec06                	sd	ra,24(sp)
   142ba:	00b107a3          	sb	a1,15(sp)
   142be:	842a                	mv	s0,a0
   142c0:	c38d                	beqz	a5,142e2 <__overflow+0x30>
   142c2:	741c                	ld	a5,40(s0)
   142c4:	7018                	ld	a4,32(s0)
   142c6:	02e79663          	bne	a5,a4,142f2 <__overflow+0x40>
   142ca:	643c                	ld	a5,72(s0)
   142cc:	4605                	li	a2,1
   142ce:	00f10593          	addi	a1,sp,15
   142d2:	8522                	mv	a0,s0
   142d4:	9782                	jalr	a5
   142d6:	4785                	li	a5,1
   142d8:	00f51863          	bne	a0,a5,142e8 <__overflow+0x36>
   142dc:	00f14503          	lbu	a0,15(sp)
   142e0:	a029                	j	142ea <__overflow+0x38>
   142e2:	13a000ef          	jal	ra,1441c <__towrite>
   142e6:	dd71                	beqz	a0,142c2 <__overflow+0x10>
   142e8:	557d                	li	a0,-1
   142ea:	60e2                	ld	ra,24(sp)
   142ec:	6442                	ld	s0,16(sp)
   142ee:	6105                	addi	sp,sp,32
   142f0:	8082                	ret
   142f2:	00f14703          	lbu	a4,15(sp)
   142f6:	09042683          	lw	a3,144(s0)
   142fa:	0007051b          	sext.w	a0,a4
   142fe:	fce686e3          	beq	a3,a4,142ca <__overflow+0x18>
   14302:	00178693          	addi	a3,a5,1
   14306:	f414                	sd	a3,40(s0)
   14308:	00e78023          	sb	a4,0(a5)
   1430c:	bff9                	j	142ea <__overflow+0x38>

000000000001430e <__aio_close>:
   1430e:	8082                	ret

0000000000014310 <__stdio_close>:
   14310:	5d28                	lw	a0,120(a0)
   14312:	1141                	addi	sp,sp,-16
   14314:	e406                	sd	ra,8(sp)
   14316:	ff9ff0ef          	jal	ra,1430e <__aio_close>
   1431a:	03900893          	li	a7,57
   1431e:	00000073          	ecall
   14322:	b1fff0ef          	jal	ra,13e40 <__syscall_ret>
   14326:	60a2                	ld	ra,8(sp)
   14328:	2501                	sext.w	a0,a0
   1432a:	0141                	addi	sp,sp,16
   1432c:	8082                	ret

000000000001432e <__stdio_seek>:
   1432e:	5d28                	lw	a0,120(a0)
   14330:	aa6d                	j	144ea <__lseek>

0000000000014332 <__stdio_write>:
   14332:	715d                	addi	sp,sp,-80
   14334:	7d1c                	ld	a5,56(a0)
   14336:	f44e                	sd	s3,40(sp)
   14338:	02853983          	ld	s3,40(a0)
   1433c:	e0a2                	sd	s0,64(sp)
   1433e:	fc26                	sd	s1,56(sp)
   14340:	40f989b3          	sub	s3,s3,a5
   14344:	f84a                	sd	s2,48(sp)
   14346:	f052                	sd	s4,32(sp)
   14348:	e44e                	sd	s3,8(sp)
   1434a:	e486                	sd	ra,72(sp)
   1434c:	842a                	mv	s0,a0
   1434e:	8932                	mv	s2,a2
   14350:	e03e                	sd	a5,0(sp)
   14352:	e82e                	sd	a1,16(sp)
   14354:	ec32                	sd	a2,24(sp)
   14356:	99b2                	add	s3,s3,a2
   14358:	4a09                	li	s4,2
   1435a:	848a                	mv	s1,sp
   1435c:	5c28                	lw	a0,120(s0)
   1435e:	04200893          	li	a7,66
   14362:	85a6                	mv	a1,s1
   14364:	8652                	mv	a2,s4
   14366:	00000073          	ecall
   1436a:	ad7ff0ef          	jal	ra,13e40 <__syscall_ret>
   1436e:	02a99163          	bne	s3,a0,14390 <__stdio_write+0x5e>
   14372:	6c3c                	ld	a5,88(s0)
   14374:	7038                	ld	a4,96(s0)
   14376:	fc1c                	sd	a5,56(s0)
   14378:	973e                	add	a4,a4,a5
   1437a:	f018                	sd	a4,32(s0)
   1437c:	f41c                	sd	a5,40(s0)
   1437e:	60a6                	ld	ra,72(sp)
   14380:	6406                	ld	s0,64(sp)
   14382:	74e2                	ld	s1,56(sp)
   14384:	79a2                	ld	s3,40(sp)
   14386:	7a02                	ld	s4,32(sp)
   14388:	854a                	mv	a0,s2
   1438a:	7942                	ld	s2,48(sp)
   1438c:	6161                	addi	sp,sp,80
   1438e:	8082                	ret
   14390:	02055363          	bgez	a0,143b6 <__stdio_write+0x84>
   14394:	401c                	lw	a5,0(s0)
   14396:	02043023          	sd	zero,32(s0)
   1439a:	02043c23          	sd	zero,56(s0)
   1439e:	0207e793          	ori	a5,a5,32
   143a2:	c01c                	sw	a5,0(s0)
   143a4:	02043423          	sd	zero,40(s0)
   143a8:	4789                	li	a5,2
   143aa:	02fa0563          	beq	s4,a5,143d4 <__stdio_write+0xa2>
   143ae:	649c                	ld	a5,8(s1)
   143b0:	40f90933          	sub	s2,s2,a5
   143b4:	b7e9                	j	1437e <__stdio_write+0x4c>
   143b6:	649c                	ld	a5,8(s1)
   143b8:	40a989b3          	sub	s3,s3,a0
   143bc:	00a7f563          	bgeu	a5,a0,143c6 <__stdio_write+0x94>
   143c0:	8d1d                	sub	a0,a0,a5
   143c2:	04c1                	addi	s1,s1,16
   143c4:	3a7d                	addiw	s4,s4,-1
   143c6:	609c                	ld	a5,0(s1)
   143c8:	97aa                	add	a5,a5,a0
   143ca:	e09c                	sd	a5,0(s1)
   143cc:	649c                	ld	a5,8(s1)
   143ce:	8f89                	sub	a5,a5,a0
   143d0:	e49c                	sd	a5,8(s1)
   143d2:	b769                	j	1435c <__stdio_write+0x2a>
   143d4:	4901                	li	s2,0
   143d6:	b765                	j	1437e <__stdio_write+0x4c>

00000000000143d8 <__stdout_write>:
   143d8:	1101                	addi	sp,sp,-32
   143da:	ec06                	sd	ra,24(sp)
   143dc:	86b2                	mv	a3,a2
   143de:	00000617          	auipc	a2,0x0
   143e2:	f5460613          	addi	a2,a2,-172 # 14332 <__stdio_write>
   143e6:	e530                	sd	a2,72(a0)
   143e8:	4110                	lw	a2,0(a0)
   143ea:	87aa                	mv	a5,a0
   143ec:	872e                	mv	a4,a1
   143ee:	04067613          	andi	a2,a2,64
   143f2:	ee09                	bnez	a2,1440c <__stdout_write+0x34>
   143f4:	6595                	lui	a1,0x5
   143f6:	5d28                	lw	a0,120(a0)
   143f8:	48f5                	li	a7,29
   143fa:	41358593          	addi	a1,a1,1043 # 5413 <exit-0xad0d>
   143fe:	0030                	addi	a2,sp,8
   14400:	00000073          	ecall
   14404:	c501                	beqz	a0,1440c <__stdout_write+0x34>
   14406:	567d                	li	a2,-1
   14408:	08c7a823          	sw	a2,144(a5)
   1440c:	8636                	mv	a2,a3
   1440e:	85ba                	mv	a1,a4
   14410:	853e                	mv	a0,a5
   14412:	f21ff0ef          	jal	ra,14332 <__stdio_write>
   14416:	60e2                	ld	ra,24(sp)
   14418:	6105                	addi	sp,sp,32
   1441a:	8082                	ret

000000000001441c <__towrite>:
   1441c:	08852783          	lw	a5,136(a0)
   14420:	fff7871b          	addiw	a4,a5,-1
   14424:	8fd9                	or	a5,a5,a4
   14426:	08f52423          	sw	a5,136(a0)
   1442a:	411c                	lw	a5,0(a0)
   1442c:	0087f713          	andi	a4,a5,8
   14430:	c711                	beqz	a4,1443c <__towrite+0x20>
   14432:	0207e793          	ori	a5,a5,32
   14436:	c11c                	sw	a5,0(a0)
   14438:	557d                	li	a0,-1
   1443a:	8082                	ret
   1443c:	6d3c                	ld	a5,88(a0)
   1443e:	7138                	ld	a4,96(a0)
   14440:	00053823          	sd	zero,16(a0)
   14444:	fd1c                	sd	a5,56(a0)
   14446:	f51c                	sd	a5,40(a0)
   14448:	97ba                	add	a5,a5,a4
   1444a:	00053423          	sd	zero,8(a0)
   1444e:	f11c                	sd	a5,32(a0)
   14450:	4501                	li	a0,0
   14452:	8082                	ret

0000000000014454 <__towrite_needs_stdio_exit>:
   14454:	a2cd                	j	14636 <__stdio_exit_needed>

0000000000014456 <memchr>:
   14456:	00757713          	andi	a4,a0,7
   1445a:	87aa                	mv	a5,a0
   1445c:	0ff5f593          	zext.b	a1,a1
   14460:	cb19                	beqz	a4,14476 <memchr+0x20>
   14462:	ce25                	beqz	a2,144da <memchr+0x84>
   14464:	0007c703          	lbu	a4,0(a5)
   14468:	04b70e63          	beq	a4,a1,144c4 <memchr+0x6e>
   1446c:	0785                	addi	a5,a5,1
   1446e:	0077f713          	andi	a4,a5,7
   14472:	167d                	addi	a2,a2,-1
   14474:	f77d                	bnez	a4,14462 <memchr+0xc>
   14476:	4501                	li	a0,0
   14478:	c235                	beqz	a2,144dc <memchr+0x86>
   1447a:	0007c703          	lbu	a4,0(a5)
   1447e:	04b70363          	beq	a4,a1,144c4 <memchr+0x6e>
   14482:	00003517          	auipc	a0,0x3
   14486:	eee53503          	ld	a0,-274(a0) # 17370 <app_mask+0x8>
   1448a:	471d                	li	a4,7
   1448c:	02a58533          	mul	a0,a1,a0
   14490:	02c77a63          	bgeu	a4,a2,144c4 <memchr+0x6e>
   14494:	00003897          	auipc	a7,0x3
   14498:	ee48b883          	ld	a7,-284(a7) # 17378 <app_mask+0x10>
   1449c:	00003817          	auipc	a6,0x3
   144a0:	ee483803          	ld	a6,-284(a6) # 17380 <app_mask+0x18>
   144a4:	431d                	li	t1,7
   144a6:	a029                	j	144b0 <memchr+0x5a>
   144a8:	1661                	addi	a2,a2,-8
   144aa:	07a1                	addi	a5,a5,8
   144ac:	02c37963          	bgeu	t1,a2,144de <memchr+0x88>
   144b0:	6398                	ld	a4,0(a5)
   144b2:	8f29                	xor	a4,a4,a0
   144b4:	011706b3          	add	a3,a4,a7
   144b8:	fff74713          	not	a4,a4
   144bc:	8f75                	and	a4,a4,a3
   144be:	01077733          	and	a4,a4,a6
   144c2:	d37d                	beqz	a4,144a8 <memchr+0x52>
   144c4:	853e                	mv	a0,a5
   144c6:	97b2                	add	a5,a5,a2
   144c8:	a021                	j	144d0 <memchr+0x7a>
   144ca:	0505                	addi	a0,a0,1
   144cc:	00f50763          	beq	a0,a5,144da <memchr+0x84>
   144d0:	00054703          	lbu	a4,0(a0)
   144d4:	feb71be3          	bne	a4,a1,144ca <memchr+0x74>
   144d8:	8082                	ret
   144da:	4501                	li	a0,0
   144dc:	8082                	ret
   144de:	4501                	li	a0,0
   144e0:	f275                	bnez	a2,144c4 <memchr+0x6e>
   144e2:	8082                	ret

00000000000144e4 <__set_thread_area>:
   144e4:	822a                	mv	tp,a0
   144e6:	4501                	li	a0,0
   144e8:	8082                	ret

00000000000144ea <__lseek>:
   144ea:	03e00893          	li	a7,62
   144ee:	00000073          	ecall
   144f2:	94fff06f          	j	13e40 <__syscall_ret>

00000000000144f6 <wcrtomb>:
   144f6:	c909                	beqz	a0,14508 <wcrtomb+0x12>
   144f8:	07f00693          	li	a3,127
   144fc:	0005879b          	sext.w	a5,a1
   14500:	00b6ec63          	bltu	a3,a1,14518 <wcrtomb+0x22>
   14504:	00b50023          	sb	a1,0(a0)
   14508:	4505                	li	a0,1
   1450a:	8082                	ret
   1450c:	00b50023          	sb	a1,0(a0)
   14510:	4505                	li	a0,1
   14512:	60a2                	ld	ra,8(sp)
   14514:	0141                	addi	sp,sp,16
   14516:	8082                	ret
   14518:	1141                	addi	sp,sp,-16
   1451a:	e406                	sd	ra,8(sp)
   1451c:	8712                	mv	a4,tp
   1451e:	fd073703          	ld	a4,-48(a4)
   14522:	6318                	ld	a4,0(a4)
   14524:	ef11                	bnez	a4,14540 <wcrtomb+0x4a>
   14526:	7749                	lui	a4,0xffff2
   14528:	0807071b          	addiw	a4,a4,128
   1452c:	9fb9                	addw	a5,a5,a4
   1452e:	fcf6ffe3          	bgeu	a3,a5,1450c <wcrtomb+0x16>
   14532:	86dff0ef          	jal	ra,13d9e <__errno_location>
   14536:	05400793          	li	a5,84
   1453a:	c11c                	sw	a5,0(a0)
   1453c:	557d                	li	a0,-1
   1453e:	bfd1                	j	14512 <wcrtomb+0x1c>
   14540:	7ff00713          	li	a4,2047
   14544:	02f76063          	bltu	a4,a5,14564 <wcrtomb+0x6e>
   14548:	4065d79b          	sraiw	a5,a1,0x6
   1454c:	03f5f593          	andi	a1,a1,63
   14550:	fc07e793          	ori	a5,a5,-64
   14554:	f805e593          	ori	a1,a1,-128
   14558:	00f50023          	sb	a5,0(a0)
   1455c:	00b500a3          	sb	a1,1(a0)
   14560:	4509                	li	a0,2
   14562:	bf45                	j	14512 <wcrtomb+0x1c>
   14564:	6735                	lui	a4,0xd
   14566:	7ff70713          	addi	a4,a4,2047 # d7ff <exit-0x2921>
   1456a:	00f77763          	bgeu	a4,a5,14578 <wcrtomb+0x82>
   1456e:	7749                	lui	a4,0xffff2
   14570:	9f3d                	addw	a4,a4,a5
   14572:	6689                	lui	a3,0x2
   14574:	02d77863          	bgeu	a4,a3,145a4 <wcrtomb+0xae>
   14578:	40c5d79b          	sraiw	a5,a1,0xc
   1457c:	fe07e793          	ori	a5,a5,-32
   14580:	00f50023          	sb	a5,0(a0)
   14584:	4065d79b          	sraiw	a5,a1,0x6
   14588:	03f7f793          	andi	a5,a5,63
   1458c:	03f5f593          	andi	a1,a1,63
   14590:	f807e793          	ori	a5,a5,-128
   14594:	f805e593          	ori	a1,a1,-128
   14598:	00f500a3          	sb	a5,1(a0)
   1459c:	00b50123          	sb	a1,2(a0)
   145a0:	450d                	li	a0,3
   145a2:	bf85                	j	14512 <wcrtomb+0x1c>
   145a4:	7741                	lui	a4,0xffff0
   145a6:	9fb9                	addw	a5,a5,a4
   145a8:	00100737          	lui	a4,0x100
   145ac:	f8e7f3e3          	bgeu	a5,a4,14532 <wcrtomb+0x3c>
   145b0:	4125d79b          	sraiw	a5,a1,0x12
   145b4:	ff07e793          	ori	a5,a5,-16
   145b8:	00f50023          	sb	a5,0(a0)
   145bc:	40c5d79b          	sraiw	a5,a1,0xc
   145c0:	03f7f793          	andi	a5,a5,63
   145c4:	f807e793          	ori	a5,a5,-128
   145c8:	00f500a3          	sb	a5,1(a0)
   145cc:	4065d79b          	sraiw	a5,a1,0x6
   145d0:	03f7f793          	andi	a5,a5,63
   145d4:	03f5f593          	andi	a1,a1,63
   145d8:	f807e793          	ori	a5,a5,-128
   145dc:	f805e593          	ori	a1,a1,-128
   145e0:	00f50123          	sb	a5,2(a0)
   145e4:	00b501a3          	sb	a1,3(a0)
   145e8:	4511                	li	a0,4
   145ea:	b725                	j	14512 <wcrtomb+0x1c>

00000000000145ec <close_file>:
   145ec:	c521                	beqz	a0,14634 <close_file+0x48>
   145ee:	08c52783          	lw	a5,140(a0)
   145f2:	1141                	addi	sp,sp,-16
   145f4:	e022                	sd	s0,0(sp)
   145f6:	e406                	sd	ra,8(sp)
   145f8:	842a                	mv	s0,a0
   145fa:	0007c463          	bltz	a5,14602 <close_file+0x16>
   145fe:	bd1ff0ef          	jal	ra,141ce <__lockfile>
   14602:	7418                	ld	a4,40(s0)
   14604:	7c1c                	ld	a5,56(s0)
   14606:	00f70763          	beq	a4,a5,14614 <close_file+0x28>
   1460a:	643c                	ld	a5,72(s0)
   1460c:	4601                	li	a2,0
   1460e:	4581                	li	a1,0
   14610:	8522                	mv	a0,s0
   14612:	9782                	jalr	a5
   14614:	640c                	ld	a1,8(s0)
   14616:	681c                	ld	a5,16(s0)
   14618:	00f58a63          	beq	a1,a5,1462c <close_file+0x40>
   1461c:	6838                	ld	a4,80(s0)
   1461e:	8522                	mv	a0,s0
   14620:	6402                	ld	s0,0(sp)
   14622:	60a2                	ld	ra,8(sp)
   14624:	4605                	li	a2,1
   14626:	8d9d                	sub	a1,a1,a5
   14628:	0141                	addi	sp,sp,16
   1462a:	8702                	jr	a4
   1462c:	60a2                	ld	ra,8(sp)
   1462e:	6402                	ld	s0,0(sp)
   14630:	0141                	addi	sp,sp,16
   14632:	8082                	ret
   14634:	8082                	ret

0000000000014636 <__stdio_exit_needed>:
   14636:	1141                	addi	sp,sp,-16
   14638:	e022                	sd	s0,0(sp)
   1463a:	e406                	sd	ra,8(sp)
   1463c:	02e000ef          	jal	ra,1466a <__ofl_lock>
   14640:	6100                	ld	s0,0(a0)
   14642:	ec19                	bnez	s0,14660 <__stdio_exit_needed+0x2a>
   14644:	4f01b503          	ld	a0,1264(gp) # 19cf0 <__stdin_used>
   14648:	fa5ff0ef          	jal	ra,145ec <close_file>
   1464c:	9d81b503          	ld	a0,-1576(gp) # 191d8 <__stdout_used>
   14650:	f9dff0ef          	jal	ra,145ec <close_file>
   14654:	6402                	ld	s0,0(sp)
   14656:	60a2                	ld	ra,8(sp)
   14658:	8e81b503          	ld	a0,-1816(gp) # 190e8 <__stderr_used>
   1465c:	0141                	addi	sp,sp,16
   1465e:	b779                	j	145ec <close_file>
   14660:	8522                	mv	a0,s0
   14662:	f8bff0ef          	jal	ra,145ec <close_file>
   14666:	7820                	ld	s0,112(s0)
   14668:	bfe9                	j	14642 <__stdio_exit_needed+0xc>

000000000001466a <__ofl_lock>:
   1466a:	1141                	addi	sp,sp,-16
   1466c:	50018513          	addi	a0,gp,1280 # 19d00 <ofl_lock>
   14670:	e406                	sd	ra,8(sp)
   14672:	bfeff0ef          	jal	ra,13a70 <__lock>
   14676:	60a2                	ld	ra,8(sp)
   14678:	4f818513          	addi	a0,gp,1272 # 19cf8 <ofl_head>
   1467c:	0141                	addi	sp,sp,16
   1467e:	8082                	ret

0000000000014680 <__ofl_unlock>:
   14680:	50018513          	addi	a0,gp,1280 # 19d00 <ofl_lock>
   14684:	cb6ff06f          	j	13b3a <__unlock>

0000000000014688 <__addtf3>:
   14688:	7179                	addi	sp,sp,-48
   1468a:	f406                	sd	ra,40(sp)
   1468c:	f022                	sd	s0,32(sp)
   1468e:	ec26                	sd	s1,24(sp)
   14690:	e84a                	sd	s2,16(sp)
   14692:	e44e                	sd	s3,8(sp)
   14694:	e052                	sd	s4,0(sp)
   14696:	002029f3          	frrm	s3
   1469a:	58fd                	li	a7,-1
   1469c:	0108d793          	srli	a5,a7,0x10
   146a0:	00f5f833          	and	a6,a1,a5
   146a4:	62a1                	lui	t0,0x8
   146a6:	8ff5                	and	a5,a5,a3
   146a8:	fff28f13          	addi	t5,t0,-1 # 7fff <exit-0x8121>
   146ac:	0305d713          	srli	a4,a1,0x30
   146b0:	0306d313          	srli	t1,a3,0x30
   146b4:	03d65e13          	srli	t3,a2,0x3d
   146b8:	080e                	slli	a6,a6,0x3
   146ba:	03d55e93          	srli	t4,a0,0x3d
   146be:	078e                	slli	a5,a5,0x3
   146c0:	03f5d413          	srli	s0,a1,0x3f
   146c4:	92fd                	srli	a3,a3,0x3f
   146c6:	01e774b3          	and	s1,a4,t5
   146ca:	2981                	sext.w	s3,s3
   146cc:	00fe6733          	or	a4,t3,a5
   146d0:	010ee833          	or	a6,t4,a6
   146d4:	00351f93          	slli	t6,a0,0x3
   146d8:	01e37333          	and	t1,t1,t5
   146dc:	00361e13          	slli	t3,a2,0x3
   146e0:	1cd40e63          	beq	s0,a3,148bc <__addtf3+0x234>
   146e4:	40648ebb          	subw	t4,s1,t1
   146e8:	000e879b          	sext.w	a5,t4
   146ec:	16f05d63          	blez	a5,14866 <__addtf3+0x1de>
   146f0:	22030063          	beqz	t1,14910 <__addtf3+0x288>
   146f4:	23e48863          	beq	s1,t5,14924 <__addtf3+0x29c>
   146f8:	4685                	li	a3,1
   146fa:	16ce                	slli	a3,a3,0x33
   146fc:	8f55                	or	a4,a4,a3
   146fe:	07400693          	li	a3,116
   14702:	3ef6c763          	blt	a3,a5,14af0 <__addtf3+0x468>
   14706:	03f00693          	li	a3,63
   1470a:	56f6ca63          	blt	a3,a5,14c7e <__addtf3+0x5f6>
   1470e:	04000693          	li	a3,64
   14712:	9e9d                	subw	a3,a3,a5
   14714:	00d71933          	sll	s2,a4,a3
   14718:	00fe5633          	srl	a2,t3,a5
   1471c:	00de16b3          	sll	a3,t3,a3
   14720:	00c96933          	or	s2,s2,a2
   14724:	00d036b3          	snez	a3,a3
   14728:	00f75733          	srl	a4,a4,a5
   1472c:	00d96933          	or	s2,s2,a3
   14730:	40e80833          	sub	a6,a6,a4
   14734:	412f8933          	sub	s2,t6,s2
   14738:	012fbfb3          	sltu	t6,t6,s2
   1473c:	41f80833          	sub	a6,a6,t6
   14740:	03385793          	srli	a5,a6,0x33
   14744:	8b85                	andi	a5,a5,1
   14746:	2c078563          	beqz	a5,14a10 <__addtf3+0x388>
   1474a:	00d81a13          	slli	s4,a6,0xd
   1474e:	00da5a13          	srli	s4,s4,0xd
   14752:	2e0a0f63          	beqz	s4,14a50 <__addtf3+0x3c8>
   14756:	8552                	mv	a0,s4
   14758:	5bb010ef          	jal	ra,16512 <__clzdi2>
   1475c:	3551                	addiw	a0,a0,-12
   1475e:	04000813          	li	a6,64
   14762:	40a8083b          	subw	a6,a6,a0
   14766:	00aa1a33          	sll	s4,s4,a0
   1476a:	01095833          	srl	a6,s2,a6
   1476e:	01486833          	or	a6,a6,s4
   14772:	00a91a33          	sll	s4,s2,a0
   14776:	28954663          	blt	a0,s1,14a02 <__addtf3+0x37a>
   1477a:	9d05                	subw	a0,a0,s1
   1477c:	0015071b          	addiw	a4,a0,1
   14780:	03f00793          	li	a5,63
   14784:	4ce7c763          	blt	a5,a4,14c52 <__addtf3+0x5ca>
   14788:	04000793          	li	a5,64
   1478c:	9f99                	subw	a5,a5,a4
   1478e:	00f81933          	sll	s2,a6,a5
   14792:	00ea56b3          	srl	a3,s4,a4
   14796:	00fa17b3          	sll	a5,s4,a5
   1479a:	00d96933          	or	s2,s2,a3
   1479e:	00f037b3          	snez	a5,a5
   147a2:	00f96933          	or	s2,s2,a5
   147a6:	00e85833          	srl	a6,a6,a4
   147aa:	010965b3          	or	a1,s2,a6
   147ae:	1e058063          	beqz	a1,1498e <__addtf3+0x306>
   147b2:	00797593          	andi	a1,s2,7
   147b6:	00191693          	slli	a3,s2,0x1
   147ba:	03f95793          	srli	a5,s2,0x3f
   147be:	00181713          	slli	a4,a6,0x1
   147c2:	0076f613          	andi	a2,a3,7
   147c6:	973e                	add	a4,a4,a5
   147c8:	4781                	li	a5,0
   147ca:	ca11                	beqz	a2,147de <__addtf3+0x156>
   147cc:	4789                	li	a5,2
   147ce:	6af98063          	beq	s3,a5,14e6e <__addtf3+0x7e6>
   147d2:	478d                	li	a5,3
   147d4:	68f98263          	beq	s3,a5,14e58 <__addtf3+0x7d0>
   147d8:	4785                	li	a5,1
   147da:	66098263          	beqz	s3,14e3e <__addtf3+0x7b6>
   147de:	4685                	li	a3,1
   147e0:	03469613          	slli	a2,a3,0x34
   147e4:	8f71                	and	a4,a4,a2
   147e6:	00173613          	seqz	a2,a4
   147ea:	4481                	li	s1,0
   147ec:	6a058563          	beqz	a1,14e96 <__addtf3+0x80e>
   147f0:	4789                	li	a5,2
   147f2:	2cf98963          	beq	s3,a5,14ac4 <__addtf3+0x43c>
   147f6:	478d                	li	a5,3
   147f8:	2ef98263          	beq	s3,a5,14adc <__addtf3+0x454>
   147fc:	4785                	li	a5,1
   147fe:	1e098463          	beqz	s3,149e6 <__addtf3+0x35e>
   14802:	c219                	beqz	a2,14808 <__addtf3+0x180>
   14804:	0027e793          	ori	a5,a5,2
   14808:	4685                	li	a3,1
   1480a:	16ce                	slli	a3,a3,0x33
   1480c:	00d876b3          	and	a3,a6,a3
   14810:	1a068f63          	beqz	a3,149ce <__addtf3+0x346>
   14814:	66a1                	lui	a3,0x8
   14816:	00148713          	addi	a4,s1,1
   1481a:	fff68613          	addi	a2,a3,-1 # 7fff <exit-0x8121>
   1481e:	20c70863          	beq	a4,a2,14a2e <__addtf3+0x3a6>
   14822:	56fd                	li	a3,-1
   14824:	03369593          	slli	a1,a3,0x33
   14828:	15fd                	addi	a1,a1,-1
   1482a:	00b875b3          	and	a1,a6,a1
   1482e:	8f71                	and	a4,a4,a2
   14830:	03d59513          	slli	a0,a1,0x3d
   14834:	00395913          	srli	s2,s2,0x3
   14838:	818d                	srli	a1,a1,0x3
   1483a:	82c1                	srli	a3,a3,0x10
   1483c:	1742                	slli	a4,a4,0x30
   1483e:	01256533          	or	a0,a0,s2
   14842:	8df5                	and	a1,a1,a3
   14844:	9341                	srli	a4,a4,0x30
   14846:	043e                	slli	s0,s0,0xf
   14848:	05c2                	slli	a1,a1,0x10
   1484a:	8c59                	or	s0,s0,a4
   1484c:	1442                	slli	s0,s0,0x30
   1484e:	81c1                	srli	a1,a1,0x10
   14850:	8dc1                	or	a1,a1,s0
   14852:	2c079163          	bnez	a5,14b14 <__addtf3+0x48c>
   14856:	70a2                	ld	ra,40(sp)
   14858:	7402                	ld	s0,32(sp)
   1485a:	64e2                	ld	s1,24(sp)
   1485c:	6942                	ld	s2,16(sp)
   1485e:	69a2                	ld	s3,8(sp)
   14860:	6a02                	ld	s4,0(sp)
   14862:	6145                	addi	sp,sp,48
   14864:	8082                	ret
   14866:	cbe9                	beqz	a5,14938 <__addtf3+0x2b0>
   14868:	32049f63          	bnez	s1,14ba6 <__addtf3+0x51e>
   1486c:	01f867b3          	or	a5,a6,t6
   14870:	50078563          	beqz	a5,14d7a <__addtf3+0x6f2>
   14874:	fffece93          	not	t4,t4
   14878:	2e81                	sext.w	t4,t4
   1487a:	6a0e8763          	beqz	t4,14f28 <__addtf3+0x8a0>
   1487e:	33e31c63          	bne	t1,t5,14bb6 <__addtf3+0x52e>
   14882:	01c76e33          	or	t3,a4,t3
   14886:	6a0e0d63          	beqz	t3,14f40 <__addtf3+0x8b8>
   1488a:	03275793          	srli	a5,a4,0x32
   1488e:	0038d513          	srli	a0,a7,0x3
   14892:	0017c793          	xori	a5,a5,1
   14896:	03d71593          	slli	a1,a4,0x3d
   1489a:	8b85                	andi	a5,a5,1
   1489c:	8e69                	and	a2,a2,a0
   1489e:	00b66533          	or	a0,a2,a1
   148a2:	0792                	slli	a5,a5,0x4
   148a4:	00375593          	srli	a1,a4,0x3
   148a8:	8436                	mv	s0,a3
   148aa:	8d4d                	or	a0,a0,a1
   148ac:	c149                	beqz	a0,1492e <__addtf3+0x2a6>
   148ae:	6721                	lui	a4,0x8
   148b0:	4585                	li	a1,1
   148b2:	4401                	li	s0,0
   148b4:	177d                	addi	a4,a4,-1
   148b6:	15be                	slli	a1,a1,0x2f
   148b8:	4501                	li	a0,0
   148ba:	b771                	j	14846 <__addtf3+0x1be>
   148bc:	406486bb          	subw	a3,s1,t1
   148c0:	0006879b          	sext.w	a5,a3
   148c4:	1af05463          	blez	a5,14a6c <__addtf3+0x3e4>
   148c8:	0c030c63          	beqz	t1,149a0 <__addtf3+0x318>
   148cc:	5de48f63          	beq	s1,t5,14eaa <__addtf3+0x822>
   148d0:	4685                	li	a3,1
   148d2:	16ce                	slli	a3,a3,0x33
   148d4:	8f55                	or	a4,a4,a3
   148d6:	07400693          	li	a3,116
   148da:	32f6c663          	blt	a3,a5,14c06 <__addtf3+0x57e>
   148de:	03f00693          	li	a3,63
   148e2:	44f6d763          	bge	a3,a5,14d30 <__addtf3+0x6a8>
   148e6:	fc07869b          	addiw	a3,a5,-64
   148ea:	04000613          	li	a2,64
   148ee:	00d756b3          	srl	a3,a4,a3
   148f2:	00c78a63          	beq	a5,a2,14906 <__addtf3+0x27e>
   148f6:	08000613          	li	a2,128
   148fa:	40f607bb          	subw	a5,a2,a5
   148fe:	00f717b3          	sll	a5,a4,a5
   14902:	00fe6e33          	or	t3,t3,a5
   14906:	01c03933          	snez	s2,t3
   1490a:	00d96933          	or	s2,s2,a3
   1490e:	a601                	j	14c0e <__addtf3+0x586>
   14910:	01c767b3          	or	a5,a4,t3
   14914:	2c078e63          	beqz	a5,14bf0 <__addtf3+0x568>
   14918:	fffe879b          	addiw	a5,t4,-1
   1491c:	4e078363          	beqz	a5,14e02 <__addtf3+0x77a>
   14920:	dde49fe3          	bne	s1,t5,146fe <__addtf3+0x76>
   14924:	01f86fb3          	or	t6,a6,t6
   14928:	3c0f9b63          	bnez	t6,14cfe <__addtf3+0x676>
   1492c:	4781                	li	a5,0
   1492e:	6721                	lui	a4,0x8
   14930:	177d                	addi	a4,a4,-1
   14932:	4581                	li	a1,0
   14934:	4501                	li	a0,0
   14936:	bf01                	j	14846 <__addtf3+0x1be>
   14938:	00148893          	addi	a7,s1,1
   1493c:	ffe28593          	addi	a1,t0,-2
   14940:	00b8f5b3          	and	a1,a7,a1
   14944:	22059a63          	bnez	a1,14b78 <__addtf3+0x4f0>
   14948:	01f868b3          	or	a7,a6,t6
   1494c:	01c765b3          	or	a1,a4,t3
   14950:	1a049563          	bnez	s1,14afa <__addtf3+0x472>
   14954:	4c088063          	beqz	a7,14e14 <__addtf3+0x78c>
   14958:	4c058463          	beqz	a1,14e20 <__addtf3+0x798>
   1495c:	41cf8533          	sub	a0,t6,t3
   14960:	00afb5b3          	sltu	a1,t6,a0
   14964:	40e80633          	sub	a2,a6,a4
   14968:	8e0d                	sub	a2,a2,a1
   1496a:	03365593          	srli	a1,a2,0x33
   1496e:	8985                	andi	a1,a1,1
   14970:	68058f63          	beqz	a1,1500e <__addtf3+0x986>
   14974:	41fe0933          	sub	s2,t3,t6
   14978:	41070733          	sub	a4,a4,a6
   1497c:	012e3e33          	sltu	t3,t3,s2
   14980:	41c70833          	sub	a6,a4,t3
   14984:	010965b3          	or	a1,s2,a6
   14988:	8436                	mv	s0,a3
   1498a:	e20594e3          	bnez	a1,147b2 <__addtf3+0x12a>
   1498e:	4501                	li	a0,0
   14990:	4481                	li	s1,0
   14992:	4781                	li	a5,0
   14994:	05c2                	slli	a1,a1,0x10
   14996:	03149713          	slli	a4,s1,0x31
   1499a:	81c1                	srli	a1,a1,0x10
   1499c:	9345                	srli	a4,a4,0x31
   1499e:	b565                	j	14846 <__addtf3+0x1be>
   149a0:	01c767b3          	or	a5,a4,t3
   149a4:	48078063          	beqz	a5,14e24 <__addtf3+0x79c>
   149a8:	fff6879b          	addiw	a5,a3,-1
   149ac:	3e078863          	beqz	a5,14d9c <__addtf3+0x714>
   149b0:	f3e493e3          	bne	s1,t5,148d6 <__addtf3+0x24e>
   149b4:	01f867b3          	or	a5,a6,t6
   149b8:	dbb5                	beqz	a5,1492c <__addtf3+0x2a4>
   149ba:	03285793          	srli	a5,a6,0x32
   149be:	0017c793          	xori	a5,a5,1
   149c2:	8b85                	andi	a5,a5,1
   149c4:	0792                	slli	a5,a5,0x4
   149c6:	6721                	lui	a4,0x8
   149c8:	897e                	mv	s2,t6
   149ca:	fff70493          	addi	s1,a4,-1 # 7fff <exit-0x8121>
   149ce:	6721                	lui	a4,0x8
   149d0:	00395513          	srli	a0,s2,0x3
   149d4:	03d81693          	slli	a3,a6,0x3d
   149d8:	177d                	addi	a4,a4,-1
   149da:	8d55                	or	a0,a0,a3
   149dc:	00385593          	srli	a1,a6,0x3
   149e0:	ece485e3          	beq	s1,a4,148aa <__addtf3+0x222>
   149e4:	bf45                	j	14994 <__addtf3+0x30c>
   149e6:	00f97713          	andi	a4,s2,15
   149ea:	4691                	li	a3,4
   149ec:	e0d70be3          	beq	a4,a3,14802 <__addtf3+0x17a>
   149f0:	00490713          	addi	a4,s2,4
   149f4:	01273933          	sltu	s2,a4,s2
   149f8:	984a                	add	a6,a6,s2
   149fa:	893a                	mv	s2,a4
   149fc:	e00614e3          	bnez	a2,14804 <__addtf3+0x17c>
   14a00:	b521                	j	14808 <__addtf3+0x180>
   14a02:	57fd                	li	a5,-1
   14a04:	17ce                	slli	a5,a5,0x33
   14a06:	17fd                	addi	a5,a5,-1
   14a08:	8c89                	sub	s1,s1,a0
   14a0a:	00f87833          	and	a6,a6,a5
   14a0e:	8952                	mv	s2,s4
   14a10:	010965b3          	or	a1,s2,a6
   14a14:	00797793          	andi	a5,s2,7
   14a18:	d8048be3          	beqz	s1,147ae <__addtf3+0x126>
   14a1c:	4601                	li	a2,0
   14a1e:	dc0799e3          	bnez	a5,147f0 <__addtf3+0x168>
   14a22:	4685                	li	a3,1
   14a24:	16ce                	slli	a3,a3,0x33
   14a26:	00d876b3          	and	a3,a6,a3
   14a2a:	4781                	li	a5,0
   14a2c:	b3d5                	j	14810 <__addtf3+0x188>
   14a2e:	0a098e63          	beqz	s3,14aea <__addtf3+0x462>
   14a32:	470d                	li	a4,3
   14a34:	2ee98463          	beq	s3,a4,14d1c <__addtf3+0x694>
   14a38:	4709                	li	a4,2
   14a3a:	0ae98663          	beq	s3,a4,14ae6 <__addtf3+0x45e>
   14a3e:	557d                	li	a0,-1
   14a40:	6721                	lui	a4,0x8
   14a42:	0057e793          	ori	a5,a5,5
   14a46:	00355593          	srli	a1,a0,0x3
   14a4a:	ffe70493          	addi	s1,a4,-2 # 7ffe <exit-0x8122>
   14a4e:	b799                	j	14994 <__addtf3+0x30c>
   14a50:	854a                	mv	a0,s2
   14a52:	2c1010ef          	jal	ra,16512 <__clzdi2>
   14a56:	ff45081b          	addiw	a6,a0,-12
   14a5a:	03f00793          	li	a5,63
   14a5e:	0345051b          	addiw	a0,a0,52
   14a62:	01091833          	sll	a6,s2,a6
   14a66:	d0a7c8e3          	blt	a5,a0,14776 <__addtf3+0xee>
   14a6a:	b9d5                	j	1475e <__addtf3+0xd6>
   14a6c:	cfd5                	beqz	a5,14b28 <__addtf3+0x4a0>
   14a6e:	24048a63          	beqz	s1,14cc2 <__addtf3+0x63a>
   14a72:	5be30863          	beq	t1,t5,15022 <__addtf3+0x99a>
   14a76:	4785                	li	a5,1
   14a78:	17ce                	slli	a5,a5,0x33
   14a7a:	40d006bb          	negw	a3,a3
   14a7e:	00f86833          	or	a6,a6,a5
   14a82:	07400793          	li	a5,116
   14a86:	44d7c663          	blt	a5,a3,14ed2 <__addtf3+0x84a>
   14a8a:	03f00793          	li	a5,63
   14a8e:	4cd7c963          	blt	a5,a3,14f60 <__addtf3+0x8d8>
   14a92:	04000793          	li	a5,64
   14a96:	9f95                	subw	a5,a5,a3
   14a98:	00f81933          	sll	s2,a6,a5
   14a9c:	00dfd633          	srl	a2,t6,a3
   14aa0:	00ff97b3          	sll	a5,t6,a5
   14aa4:	00c96933          	or	s2,s2,a2
   14aa8:	00f037b3          	snez	a5,a5
   14aac:	00d856b3          	srl	a3,a6,a3
   14ab0:	00f96933          	or	s2,s2,a5
   14ab4:	9736                	add	a4,a4,a3
   14ab6:	9972                	add	s2,s2,t3
   14ab8:	01c93e33          	sltu	t3,s2,t3
   14abc:	00ee0833          	add	a6,t3,a4
   14ac0:	849a                	mv	s1,t1
   14ac2:	aa91                	j	14c16 <__addtf3+0x58e>
   14ac4:	4785                	li	a5,1
   14ac6:	d2040ee3          	beqz	s0,14802 <__addtf3+0x17a>
   14aca:	00890713          	addi	a4,s2,8
   14ace:	01273933          	sltu	s2,a4,s2
   14ad2:	984a                	add	a6,a6,s2
   14ad4:	893a                	mv	s2,a4
   14ad6:	d20617e3          	bnez	a2,14804 <__addtf3+0x17c>
   14ada:	b33d                	j	14808 <__addtf3+0x180>
   14adc:	4785                	li	a5,1
   14ade:	d475                	beqz	s0,14aca <__addtf3+0x442>
   14ae0:	d20612e3          	bnez	a2,14804 <__addtf3+0x17c>
   14ae4:	b315                	j	14808 <__addtf3+0x180>
   14ae6:	22040d63          	beqz	s0,14d20 <__addtf3+0x698>
   14aea:	0057e793          	ori	a5,a5,5
   14aee:	b581                	j	1492e <__addtf3+0x2a6>
   14af0:	01c76933          	or	s2,a4,t3
   14af4:	01203933          	snez	s2,s2
   14af8:	b935                	j	14734 <__addtf3+0xac>
   14afa:	2be48963          	beq	s1,t5,14dac <__addtf3+0x724>
   14afe:	2de30f63          	beq	t1,t5,14ddc <__addtf3+0x754>
   14b02:	2a089f63          	bnez	a7,14dc0 <__addtf3+0x738>
   14b06:	2e059463          	bnez	a1,14dee <__addtf3+0x766>
   14b0a:	0ffff5b7          	lui	a1,0xffff
   14b0e:	4501                	li	a0,0
   14b10:	158e                	slli	a1,a1,0x23
   14b12:	47c1                	li	a5,16
   14b14:	0017a073          	csrs	fflags,a5
   14b18:	70a2                	ld	ra,40(sp)
   14b1a:	7402                	ld	s0,32(sp)
   14b1c:	64e2                	ld	s1,24(sp)
   14b1e:	6942                	ld	s2,16(sp)
   14b20:	69a2                	ld	s3,8(sp)
   14b22:	6a02                	ld	s4,0(sp)
   14b24:	6145                	addi	sp,sp,48
   14b26:	8082                	ret
   14b28:	00148693          	addi	a3,s1,1
   14b2c:	ffe28593          	addi	a1,t0,-2
   14b30:	00b6feb3          	and	t4,a3,a1
   14b34:	220e9163          	bnez	t4,14d56 <__addtf3+0x6ce>
   14b38:	01f866b3          	or	a3,a6,t6
   14b3c:	3c049563          	bnez	s1,14f06 <__addtf3+0x87e>
   14b40:	01c765b3          	or	a1,a4,t3
   14b44:	40068b63          	beqz	a3,14f5a <__addtf3+0x8d2>
   14b48:	2c058c63          	beqz	a1,14e20 <__addtf3+0x798>
   14b4c:	01cf8933          	add	s2,t6,t3
   14b50:	9742                	add	a4,a4,a6
   14b52:	01f93fb3          	sltu	t6,s2,t6
   14b56:	01f70833          	add	a6,a4,t6
   14b5a:	03385793          	srli	a5,a6,0x33
   14b5e:	8b85                	andi	a5,a5,1
   14b60:	c40785e3          	beqz	a5,147aa <__addtf3+0x122>
   14b64:	03389513          	slli	a0,a7,0x33
   14b68:	fff50793          	addi	a5,a0,-1
   14b6c:	00f87833          	and	a6,a6,a5
   14b70:	4485                	li	s1,1
   14b72:	00797793          	andi	a5,s2,7
   14b76:	b55d                	j	14a1c <__addtf3+0x394>
   14b78:	41cf8933          	sub	s2,t6,t3
   14b7c:	012fb633          	sltu	a2,t6,s2
   14b80:	40e80a33          	sub	s4,a6,a4
   14b84:	40ca0a33          	sub	s4,s4,a2
   14b88:	033a5613          	srli	a2,s4,0x33
   14b8c:	8a05                	andi	a2,a2,1
   14b8e:	1e061d63          	bnez	a2,14d88 <__addtf3+0x700>
   14b92:	014965b3          	or	a1,s2,s4
   14b96:	ba059ee3          	bnez	a1,14752 <__addtf3+0xca>
   14b9a:	19f9                	addi	s3,s3,-2
   14b9c:	0019b413          	seqz	s0,s3
   14ba0:	4501                	li	a0,0
   14ba2:	4481                	li	s1,0
   14ba4:	bbc5                	j	14994 <__addtf3+0x30c>
   14ba6:	cde30ee3          	beq	t1,t5,14882 <__addtf3+0x1fa>
   14baa:	4785                	li	a5,1
   14bac:	17ce                	slli	a5,a5,0x33
   14bae:	41d00ebb          	negw	t4,t4
   14bb2:	00f86833          	or	a6,a6,a5
   14bb6:	07400793          	li	a5,116
   14bba:	0fd7c763          	blt	a5,t4,14ca8 <__addtf3+0x620>
   14bbe:	03f00793          	li	a5,63
   14bc2:	31d7cd63          	blt	a5,t4,14edc <__addtf3+0x854>
   14bc6:	04000793          	li	a5,64
   14bca:	41d787bb          	subw	a5,a5,t4
   14bce:	00f81933          	sll	s2,a6,a5
   14bd2:	01dfd633          	srl	a2,t6,t4
   14bd6:	00ff97b3          	sll	a5,t6,a5
   14bda:	00c96933          	or	s2,s2,a2
   14bde:	00f037b3          	snez	a5,a5
   14be2:	01d85eb3          	srl	t4,a6,t4
   14be6:	00f96933          	or	s2,s2,a5
   14bea:	41d70733          	sub	a4,a4,t4
   14bee:	a0c9                	j	14cb0 <__addtf3+0x628>
   14bf0:	897e                	mv	s2,t6
   14bf2:	e1e49fe3          	bne	s1,t5,14a10 <__addtf3+0x388>
   14bf6:	01f867b3          	or	a5,a6,t6
   14bfa:	dc0790e3          	bnez	a5,149ba <__addtf3+0x332>
   14bfe:	4501                	li	a0,0
   14c00:	4581                	li	a1,0
   14c02:	4781                	li	a5,0
   14c04:	b15d                	j	148aa <__addtf3+0x222>
   14c06:	01c76933          	or	s2,a4,t3
   14c0a:	01203933          	snez	s2,s2
   14c0e:	997e                	add	s2,s2,t6
   14c10:	01f93fb3          	sltu	t6,s2,t6
   14c14:	987e                	add	a6,a6,t6
   14c16:	03385793          	srli	a5,a6,0x33
   14c1a:	8b85                	andi	a5,a5,1
   14c1c:	de078ae3          	beqz	a5,14a10 <__addtf3+0x388>
   14c20:	6721                	lui	a4,0x8
   14c22:	0485                	addi	s1,s1,1
   14c24:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   14c28:	24f48763          	beq	s1,a5,14e76 <__addtf3+0x7ee>
   14c2c:	577d                	li	a4,-1
   14c2e:	174e                	slli	a4,a4,0x33
   14c30:	177d                	addi	a4,a4,-1
   14c32:	00e87733          	and	a4,a6,a4
   14c36:	00195793          	srli	a5,s2,0x1
   14c3a:	00197913          	andi	s2,s2,1
   14c3e:	0127e7b3          	or	a5,a5,s2
   14c42:	03f71913          	slli	s2,a4,0x3f
   14c46:	00f96933          	or	s2,s2,a5
   14c4a:	00175813          	srli	a6,a4,0x1
   14c4e:	8b9d                	andi	a5,a5,7
   14c50:	b3f1                	j	14a1c <__addtf3+0x394>
   14c52:	fc15051b          	addiw	a0,a0,-63
   14c56:	04000793          	li	a5,64
   14c5a:	00a855b3          	srl	a1,a6,a0
   14c5e:	00f70963          	beq	a4,a5,14c70 <__addtf3+0x5e8>
   14c62:	08000793          	li	a5,128
   14c66:	9f99                	subw	a5,a5,a4
   14c68:	00f81833          	sll	a6,a6,a5
   14c6c:	010a6a33          	or	s4,s4,a6
   14c70:	01403a33          	snez	s4,s4
   14c74:	00ba65b3          	or	a1,s4,a1
   14c78:	892e                	mv	s2,a1
   14c7a:	4801                	li	a6,0
   14c7c:	be0d                	j	147ae <__addtf3+0x126>
   14c7e:	fc07869b          	addiw	a3,a5,-64
   14c82:	04000613          	li	a2,64
   14c86:	00d756b3          	srl	a3,a4,a3
   14c8a:	00c78a63          	beq	a5,a2,14c9e <__addtf3+0x616>
   14c8e:	08000613          	li	a2,128
   14c92:	40f607bb          	subw	a5,a2,a5
   14c96:	00f717b3          	sll	a5,a4,a5
   14c9a:	00fe6e33          	or	t3,t3,a5
   14c9e:	01c03933          	snez	s2,t3
   14ca2:	00d96933          	or	s2,s2,a3
   14ca6:	b479                	j	14734 <__addtf3+0xac>
   14ca8:	01f86933          	or	s2,a6,t6
   14cac:	01203933          	snez	s2,s2
   14cb0:	412e0933          	sub	s2,t3,s2
   14cb4:	012e3e33          	sltu	t3,t3,s2
   14cb8:	41c70833          	sub	a6,a4,t3
   14cbc:	849a                	mv	s1,t1
   14cbe:	8436                	mv	s0,a3
   14cc0:	b441                	j	14740 <__addtf3+0xb8>
   14cc2:	01f867b3          	or	a5,a6,t6
   14cc6:	26078f63          	beqz	a5,14f44 <__addtf3+0x8bc>
   14cca:	fff6c693          	not	a3,a3
   14cce:	2681                	sext.w	a3,a3
   14cd0:	2e068963          	beqz	a3,14fc2 <__addtf3+0x93a>
   14cd4:	dbe317e3          	bne	t1,t5,14a82 <__addtf3+0x3fa>
   14cd8:	01c76e33          	or	t3,a4,t3
   14cdc:	c40e08e3          	beqz	t3,1492c <__addtf3+0x2a4>
   14ce0:	03275793          	srli	a5,a4,0x32
   14ce4:	0017c793          	xori	a5,a5,1
   14ce8:	0038d693          	srli	a3,a7,0x3
   14cec:	8b85                	andi	a5,a5,1
   14cee:	03d71513          	slli	a0,a4,0x3d
   14cf2:	8ef1                	and	a3,a3,a2
   14cf4:	0792                	slli	a5,a5,0x4
   14cf6:	8d55                	or	a0,a0,a3
   14cf8:	00375593          	srli	a1,a4,0x3
   14cfc:	b67d                	j	148aa <__addtf3+0x222>
   14cfe:	03285793          	srli	a5,a6,0x32
   14d02:	0038d713          	srli	a4,a7,0x3
   14d06:	0017c793          	xori	a5,a5,1
   14d0a:	8d79                	and	a0,a0,a4
   14d0c:	8b85                	andi	a5,a5,1
   14d0e:	03d81713          	slli	a4,a6,0x3d
   14d12:	0792                	slli	a5,a5,0x4
   14d14:	8d59                	or	a0,a0,a4
   14d16:	00385593          	srli	a1,a6,0x3
   14d1a:	be41                	j	148aa <__addtf3+0x222>
   14d1c:	dc0407e3          	beqz	s0,14aea <__addtf3+0x462>
   14d20:	557d                	li	a0,-1
   14d22:	0057e793          	ori	a5,a5,5
   14d26:	00355593          	srli	a1,a0,0x3
   14d2a:	ffe68493          	addi	s1,a3,-2
   14d2e:	b19d                	j	14994 <__addtf3+0x30c>
   14d30:	04000693          	li	a3,64
   14d34:	9e9d                	subw	a3,a3,a5
   14d36:	00d71933          	sll	s2,a4,a3
   14d3a:	00fe5633          	srl	a2,t3,a5
   14d3e:	00de16b3          	sll	a3,t3,a3
   14d42:	00c96933          	or	s2,s2,a2
   14d46:	00d036b3          	snez	a3,a3
   14d4a:	00f75733          	srl	a4,a4,a5
   14d4e:	00d96933          	or	s2,s2,a3
   14d52:	983a                	add	a6,a6,a4
   14d54:	bd6d                	j	14c0e <__addtf3+0x586>
   14d56:	23e68a63          	beq	a3,t5,14f8a <__addtf3+0x902>
   14d5a:	01cf87b3          	add	a5,t6,t3
   14d5e:	9742                	add	a4,a4,a6
   14d60:	01f7bfb3          	sltu	t6,a5,t6
   14d64:	977e                	add	a4,a4,t6
   14d66:	8385                	srli	a5,a5,0x1
   14d68:	03f71913          	slli	s2,a4,0x3f
   14d6c:	00f96933          	or	s2,s2,a5
   14d70:	00175813          	srli	a6,a4,0x1
   14d74:	8b9d                	andi	a5,a5,7
   14d76:	84b6                	mv	s1,a3
   14d78:	b155                	j	14a1c <__addtf3+0x394>
   14d7a:	23e30763          	beq	t1,t5,14fa8 <__addtf3+0x920>
   14d7e:	883a                	mv	a6,a4
   14d80:	8972                	mv	s2,t3
   14d82:	849a                	mv	s1,t1
   14d84:	8436                	mv	s0,a3
   14d86:	b169                	j	14a10 <__addtf3+0x388>
   14d88:	41fe0933          	sub	s2,t3,t6
   14d8c:	41070a33          	sub	s4,a4,a6
   14d90:	012e3e33          	sltu	t3,t3,s2
   14d94:	41ca0a33          	sub	s4,s4,t3
   14d98:	8436                	mv	s0,a3
   14d9a:	ba65                	j	14752 <__addtf3+0xca>
   14d9c:	01cf8933          	add	s2,t6,t3
   14da0:	9742                	add	a4,a4,a6
   14da2:	01f93fb3          	sltu	t6,s2,t6
   14da6:	01f70833          	add	a6,a4,t6
   14daa:	b5b5                	j	14c16 <__addtf3+0x58e>
   14dac:	02088663          	beqz	a7,14dd8 <__addtf3+0x750>
   14db0:	03285793          	srli	a5,a6,0x32
   14db4:	0017c793          	xori	a5,a5,1
   14db8:	8b85                	andi	a5,a5,1
   14dba:	0792                	slli	a5,a5,0x4
   14dbc:	02930063          	beq	t1,s1,14ddc <__addtf3+0x754>
   14dc0:	ae0597e3          	bnez	a1,148ae <__addtf3+0x226>
   14dc4:	00351693          	slli	a3,a0,0x3
   14dc8:	03d81713          	slli	a4,a6,0x3d
   14dcc:	828d                	srli	a3,a3,0x3
   14dce:	00d76533          	or	a0,a4,a3
   14dd2:	00385593          	srli	a1,a6,0x3
   14dd6:	bcd1                	j	148aa <__addtf3+0x222>
   14dd8:	d29317e3          	bne	t1,s1,14b06 <__addtf3+0x47e>
   14ddc:	d20583e3          	beqz	a1,14b02 <__addtf3+0x47a>
   14de0:	03275593          	srli	a1,a4,0x32
   14de4:	8985                	andi	a1,a1,1
   14de6:	e191                	bnez	a1,14dea <__addtf3+0x762>
   14de8:	47c1                	li	a5,16
   14dea:	ac0892e3          	bnez	a7,148ae <__addtf3+0x226>
   14dee:	060e                	slli	a2,a2,0x3
   14df0:	03d71593          	slli	a1,a4,0x3d
   14df4:	820d                	srli	a2,a2,0x3
   14df6:	00b66533          	or	a0,a2,a1
   14dfa:	8436                	mv	s0,a3
   14dfc:	00375593          	srli	a1,a4,0x3
   14e00:	b46d                	j	148aa <__addtf3+0x222>
   14e02:	41cf8933          	sub	s2,t6,t3
   14e06:	40e80733          	sub	a4,a6,a4
   14e0a:	012fbfb3          	sltu	t6,t6,s2
   14e0e:	41f70833          	sub	a6,a4,t6
   14e12:	b23d                	j	14740 <__addtf3+0xb8>
   14e14:	12058e63          	beqz	a1,14f50 <__addtf3+0x8c8>
   14e18:	4581                	li	a1,0
   14e1a:	883a                	mv	a6,a4
   14e1c:	8ff2                	mv	t6,t3
   14e1e:	8436                	mv	s0,a3
   14e20:	897e                	mv	s2,t6
   14e22:	ba51                	j	147b6 <__addtf3+0x12e>
   14e24:	897e                	mv	s2,t6
   14e26:	bfe495e3          	bne	s1,t5,14a10 <__addtf3+0x388>
   14e2a:	01f867b3          	or	a5,a6,t6
   14e2e:	dc0788e3          	beqz	a5,14bfe <__addtf3+0x576>
   14e32:	03285793          	srli	a5,a6,0x32
   14e36:	0017c793          	xori	a5,a5,1
   14e3a:	0792                	slli	a5,a5,0x4
   14e3c:	b669                	j	149c6 <__addtf3+0x33e>
   14e3e:	00f6f613          	andi	a2,a3,15
   14e42:	4511                	li	a0,4
   14e44:	98a60de3          	beq	a2,a0,147de <__addtf3+0x156>
   14e48:	ffc6b693          	sltiu	a3,a3,-4
   14e4c:	0016c693          	xori	a3,a3,1
   14e50:	1682                	slli	a3,a3,0x20
   14e52:	9281                	srli	a3,a3,0x20
   14e54:	9736                	add	a4,a4,a3
   14e56:	b261                	j	147de <__addtf3+0x156>
   14e58:	4785                	li	a5,1
   14e5a:	980412e3          	bnez	s0,147de <__addtf3+0x156>
   14e5e:	ff86b693          	sltiu	a3,a3,-8
   14e62:	0016c693          	xori	a3,a3,1
   14e66:	1682                	slli	a3,a3,0x20
   14e68:	9281                	srli	a3,a3,0x20
   14e6a:	9736                	add	a4,a4,a3
   14e6c:	ba8d                	j	147de <__addtf3+0x156>
   14e6e:	4785                	li	a5,1
   14e70:	960407e3          	beqz	s0,147de <__addtf3+0x156>
   14e74:	b7ed                	j	14e5e <__addtf3+0x7d6>
   14e76:	02098863          	beqz	s3,14ea6 <__addtf3+0x81e>
   14e7a:	478d                	li	a5,3
   14e7c:	1cf98763          	beq	s3,a5,1504a <__addtf3+0x9c2>
   14e80:	4689                	li	a3,2
   14e82:	4795                	li	a5,5
   14e84:	bad99de3          	bne	s3,a3,14a3e <__addtf3+0x3b6>
   14e88:	aa0413e3          	bnez	s0,1492e <__addtf3+0x2a6>
   14e8c:	587d                	li	a6,-1
   14e8e:	597d                	li	s2,-1
   14e90:	ffe70493          	addi	s1,a4,-2
   14e94:	ba95                	j	14808 <__addtf3+0x180>
   14e96:	16ce                	slli	a3,a3,0x33
   14e98:	00d876b3          	and	a3,a6,a3
   14e9c:	96071ae3          	bnez	a4,14810 <__addtf3+0x188>
   14ea0:	960788e3          	beqz	a5,14810 <__addtf3+0x188>
   14ea4:	b285                	j	14804 <__addtf3+0x17c>
   14ea6:	4795                	li	a5,5
   14ea8:	b459                	j	1492e <__addtf3+0x2a6>
   14eaa:	01f86fb3          	or	t6,a6,t6
   14eae:	a60f8fe3          	beqz	t6,1492c <__addtf3+0x2a4>
   14eb2:	03285793          	srli	a5,a6,0x32
   14eb6:	0017c793          	xori	a5,a5,1
   14eba:	0038d693          	srli	a3,a7,0x3
   14ebe:	8b85                	andi	a5,a5,1
   14ec0:	03d81713          	slli	a4,a6,0x3d
   14ec4:	8ee9                	and	a3,a3,a0
   14ec6:	0792                	slli	a5,a5,0x4
   14ec8:	00d76533          	or	a0,a4,a3
   14ecc:	00385593          	srli	a1,a6,0x3
   14ed0:	bae9                	j	148aa <__addtf3+0x222>
   14ed2:	01f86933          	or	s2,a6,t6
   14ed6:	01203933          	snez	s2,s2
   14eda:	bef1                	j	14ab6 <__addtf3+0x42e>
   14edc:	fc0e879b          	addiw	a5,t4,-64
   14ee0:	04000613          	li	a2,64
   14ee4:	00f857b3          	srl	a5,a6,a5
   14ee8:	00ce8a63          	beq	t4,a2,14efc <__addtf3+0x874>
   14eec:	08000613          	li	a2,128
   14ef0:	41d6063b          	subw	a2,a2,t4
   14ef4:	00c81633          	sll	a2,a6,a2
   14ef8:	00cfefb3          	or	t6,t6,a2
   14efc:	01f03933          	snez	s2,t6
   14f00:	00f96933          	or	s2,s2,a5
   14f04:	b375                	j	14cb0 <__addtf3+0x628>
   14f06:	0de48763          	beq	s1,t5,14fd4 <__addtf3+0x94c>
   14f0a:	17e30863          	beq	t1,t5,1507a <__addtf3+0x9f2>
   14f0e:	c6fd                	beqz	a3,14ffc <__addtf3+0x974>
   14f10:	01c76e33          	or	t3,a4,t3
   14f14:	980e1de3          	bnez	t3,148ae <__addtf3+0x226>
   14f18:	050e                	slli	a0,a0,0x3
   14f1a:	810d                	srli	a0,a0,0x3
   14f1c:	03d81713          	slli	a4,a6,0x3d
   14f20:	8d59                	or	a0,a0,a4
   14f22:	00385593          	srli	a1,a6,0x3
   14f26:	b251                	j	148aa <__addtf3+0x222>
   14f28:	41fe0933          	sub	s2,t3,t6
   14f2c:	41070733          	sub	a4,a4,a6
   14f30:	012e3e33          	sltu	t3,t3,s2
   14f34:	41c70833          	sub	a6,a4,t3
   14f38:	849a                	mv	s1,t1
   14f3a:	8436                	mv	s0,a3
   14f3c:	805ff06f          	j	14740 <__addtf3+0xb8>
   14f40:	8436                	mv	s0,a3
   14f42:	b2ed                	j	1492c <__addtf3+0x2a4>
   14f44:	11e30c63          	beq	t1,t5,1505c <__addtf3+0x9d4>
   14f48:	883a                	mv	a6,a4
   14f4a:	8972                	mv	s2,t3
   14f4c:	849a                	mv	s1,t1
   14f4e:	b4c9                	j	14a10 <__addtf3+0x388>
   14f50:	19f9                	addi	s3,s3,-2
   14f52:	0019b413          	seqz	s0,s3
   14f56:	4501                	li	a0,0
   14f58:	bc35                	j	14994 <__addtf3+0x30c>
   14f5a:	883a                	mv	a6,a4
   14f5c:	8972                	mv	s2,t3
   14f5e:	b881                	j	147ae <__addtf3+0x126>
   14f60:	fc06879b          	addiw	a5,a3,-64
   14f64:	04000613          	li	a2,64
   14f68:	00f857b3          	srl	a5,a6,a5
   14f6c:	00c68a63          	beq	a3,a2,14f80 <__addtf3+0x8f8>
   14f70:	08000613          	li	a2,128
   14f74:	40d606bb          	subw	a3,a2,a3
   14f78:	00d816b3          	sll	a3,a6,a3
   14f7c:	00dfefb3          	or	t6,t6,a3
   14f80:	01f03933          	snez	s2,t6
   14f84:	00f96933          	or	s2,s2,a5
   14f88:	b63d                	j	14ab6 <__addtf3+0x42e>
   14f8a:	f0098ee3          	beqz	s3,14ea6 <__addtf3+0x81e>
   14f8e:	478d                	li	a5,3
   14f90:	10f98263          	beq	s3,a5,15094 <__addtf3+0xa0c>
   14f94:	4709                	li	a4,2
   14f96:	4795                	li	a5,5
   14f98:	aae993e3          	bne	s3,a4,14a3e <__addtf3+0x3b6>
   14f9c:	980419e3          	bnez	s0,1492e <__addtf3+0x2a6>
   14fa0:	587d                	li	a6,-1
   14fa2:	597d                	li	s2,-1
   14fa4:	84ae                	mv	s1,a1
   14fa6:	b08d                	j	14808 <__addtf3+0x180>
   14fa8:	01c767b3          	or	a5,a4,t3
   14fac:	c7e9                	beqz	a5,15076 <__addtf3+0x9ee>
   14fae:	03275793          	srli	a5,a4,0x32
   14fb2:	0017c793          	xori	a5,a5,1
   14fb6:	8b85                	andi	a5,a5,1
   14fb8:	0792                	slli	a5,a5,0x4
   14fba:	883a                	mv	a6,a4
   14fbc:	8ff2                	mv	t6,t3
   14fbe:	8436                	mv	s0,a3
   14fc0:	b419                	j	149c6 <__addtf3+0x33e>
   14fc2:	01cf8933          	add	s2,t6,t3
   14fc6:	9742                	add	a4,a4,a6
   14fc8:	01c93e33          	sltu	t3,s2,t3
   14fcc:	01c70833          	add	a6,a4,t3
   14fd0:	849a                	mv	s1,t1
   14fd2:	b191                	j	14c16 <__addtf3+0x58e>
   14fd4:	cacd                	beqz	a3,15086 <__addtf3+0x9fe>
   14fd6:	03285793          	srli	a5,a6,0x32
   14fda:	0017c793          	xori	a5,a5,1
   14fde:	8b85                	andi	a5,a5,1
   14fe0:	0792                	slli	a5,a5,0x4
   14fe2:	f29317e3          	bne	t1,s1,14f10 <__addtf3+0x888>
   14fe6:	01c76e33          	or	t3,a4,t3
   14fea:	f20e07e3          	beqz	t3,14f18 <__addtf3+0x890>
   14fee:	03275593          	srli	a1,a4,0x32
   14ff2:	8985                	andi	a1,a1,1
   14ff4:	e191                	bnez	a1,14ff8 <__addtf3+0x970>
   14ff6:	47c1                	li	a5,16
   14ff8:	8a069be3          	bnez	a3,148ae <__addtf3+0x226>
   14ffc:	060e                	slli	a2,a2,0x3
   14ffe:	820d                	srli	a2,a2,0x3
   15000:	03d71693          	slli	a3,a4,0x3d
   15004:	00d66533          	or	a0,a2,a3
   15008:	00375593          	srli	a1,a4,0x3
   1500c:	b879                	j	148aa <__addtf3+0x222>
   1500e:	00c565b3          	or	a1,a0,a2
   15012:	dd9d                	beqz	a1,14f50 <__addtf3+0x8c8>
   15014:	8faa                	mv	t6,a0
   15016:	00757593          	andi	a1,a0,7
   1501a:	8832                	mv	a6,a2
   1501c:	897e                	mv	s2,t6
   1501e:	f98ff06f          	j	147b6 <__addtf3+0x12e>
   15022:	01c76e33          	or	t3,a4,t3
   15026:	900e03e3          	beqz	t3,1492c <__addtf3+0x2a4>
   1502a:	03275793          	srli	a5,a4,0x32
   1502e:	0038d513          	srli	a0,a7,0x3
   15032:	0017c793          	xori	a5,a5,1
   15036:	8b85                	andi	a5,a5,1
   15038:	8e69                	and	a2,a2,a0
   1503a:	03d71693          	slli	a3,a4,0x3d
   1503e:	0792                	slli	a5,a5,0x4
   15040:	00d66533          	or	a0,a2,a3
   15044:	00375593          	srli	a1,a4,0x3
   15048:	b08d                	j	148aa <__addtf3+0x222>
   1504a:	e4040ee3          	beqz	s0,14ea6 <__addtf3+0x81e>
   1504e:	ffe70493          	addi	s1,a4,-2
   15052:	4795                	li	a5,5
   15054:	587d                	li	a6,-1
   15056:	597d                	li	s2,-1
   15058:	fb0ff06f          	j	14808 <__addtf3+0x180>
   1505c:	01c767b3          	or	a5,a4,t3
   15060:	b8078fe3          	beqz	a5,14bfe <__addtf3+0x576>
   15064:	03275793          	srli	a5,a4,0x32
   15068:	0017c793          	xori	a5,a5,1
   1506c:	8b85                	andi	a5,a5,1
   1506e:	0792                	slli	a5,a5,0x4
   15070:	883a                	mv	a6,a4
   15072:	8ff2                	mv	t6,t3
   15074:	ba89                	j	149c6 <__addtf3+0x33e>
   15076:	8436                	mv	s0,a3
   15078:	b659                	j	14bfe <__addtf3+0x576>
   1507a:	01c76e33          	or	t3,a4,t3
   1507e:	f60e18e3          	bnez	t3,14fee <__addtf3+0x966>
   15082:	dead                	beqz	a3,14ffc <__addtf3+0x974>
   15084:	bd51                	j	14f18 <__addtf3+0x890>
   15086:	f6931be3          	bne	t1,s1,14ffc <__addtf3+0x974>
   1508a:	01c76e33          	or	t3,a4,t3
   1508e:	f60e10e3          	bnez	t3,14fee <__addtf3+0x966>
   15092:	b7ad                	j	14ffc <__addtf3+0x974>
   15094:	e00409e3          	beqz	s0,14ea6 <__addtf3+0x81e>
   15098:	84ae                	mv	s1,a1
   1509a:	4795                	li	a5,5
   1509c:	587d                	li	a6,-1
   1509e:	597d                	li	s2,-1
   150a0:	f68ff06f          	j	14808 <__addtf3+0x180>

00000000000150a4 <__eqtf2>:
   150a4:	832a                	mv	t1,a0
   150a6:	002027f3          	frrm	a5
   150aa:	6721                	lui	a4,0x8
   150ac:	177d                	addi	a4,a4,-1
   150ae:	0305d813          	srli	a6,a1,0x30
   150b2:	57fd                	li	a5,-1
   150b4:	83c1                	srli	a5,a5,0x10
   150b6:	0306d893          	srli	a7,a3,0x30
   150ba:	00e87833          	and	a6,a6,a4
   150be:	00f5fe33          	and	t3,a1,a5
   150c2:	00e8f8b3          	and	a7,a7,a4
   150c6:	8ff5                	and	a5,a5,a3
   150c8:	91fd                	srli	a1,a1,0x3f
   150ca:	92fd                	srli	a3,a3,0x3f
   150cc:	02e80063          	beq	a6,a4,150ec <__eqtf2+0x48>
   150d0:	00e88663          	beq	a7,a4,150dc <__eqtf2+0x38>
   150d4:	4505                	li	a0,1
   150d6:	03180463          	beq	a6,a7,150fe <__eqtf2+0x5a>
   150da:	8082                	ret
   150dc:	8e5d                	or	a2,a2,a5
   150de:	c609                	beqz	a2,150e8 <__eqtf2+0x44>
   150e0:	93bd                	srli	a5,a5,0x2f
   150e2:	e399                	bnez	a5,150e8 <__eqtf2+0x44>
   150e4:	00186073          	csrsi	fflags,16
   150e8:	4505                	li	a0,1
   150ea:	8082                	ret
   150ec:	00ae6733          	or	a4,t3,a0
   150f0:	e71d                	bnez	a4,1511e <__eqtf2+0x7a>
   150f2:	4505                	li	a0,1
   150f4:	ff0893e3          	bne	a7,a6,150da <__eqtf2+0x36>
   150f8:	00c7e733          	or	a4,a5,a2
   150fc:	f375                	bnez	a4,150e0 <__eqtf2+0x3c>
   150fe:	4505                	li	a0,1
   15100:	fcfe1de3          	bne	t3,a5,150da <__eqtf2+0x36>
   15104:	fcc31be3          	bne	t1,a2,150da <__eqtf2+0x36>
   15108:	4501                	li	a0,0
   1510a:	fcd588e3          	beq	a1,a3,150da <__eqtf2+0x36>
   1510e:	4505                	li	a0,1
   15110:	fc0815e3          	bnez	a6,150da <__eqtf2+0x36>
   15114:	006e6e33          	or	t3,t3,t1
   15118:	01c03533          	snez	a0,t3
   1511c:	8082                	ret
   1511e:	02fe5e13          	srli	t3,t3,0x2f
   15122:	fc0e01e3          	beqz	t3,150e4 <__eqtf2+0x40>
   15126:	4505                	li	a0,1
   15128:	fb0899e3          	bne	a7,a6,150da <__eqtf2+0x36>
   1512c:	8e5d                	or	a2,a2,a5
   1512e:	fa4d                	bnez	a2,150e0 <__eqtf2+0x3c>
   15130:	8082                	ret

0000000000015132 <__multf3>:
   15132:	7159                	addi	sp,sp,-112
   15134:	f0a2                	sd	s0,96(sp)
   15136:	e8ca                	sd	s2,80(sp)
   15138:	ec66                	sd	s9,24(sp)
   1513a:	f486                	sd	ra,104(sp)
   1513c:	eca6                	sd	s1,88(sp)
   1513e:	e4ce                	sd	s3,72(sp)
   15140:	e0d2                	sd	s4,64(sp)
   15142:	fc56                	sd	s5,56(sp)
   15144:	f85a                	sd	s6,48(sp)
   15146:	f45e                	sd	s7,40(sp)
   15148:	f062                	sd	s8,32(sp)
   1514a:	e86a                	sd	s10,16(sp)
   1514c:	e46e                	sd	s11,8(sp)
   1514e:	842a                	mv	s0,a0
   15150:	8cb2                	mv	s9,a2
   15152:	8936                	mv	s2,a3
   15154:	00202a73          	frrm	s4
   15158:	6721                	lui	a4,0x8
   1515a:	0305d793          	srli	a5,a1,0x30
   1515e:	177d                	addi	a4,a4,-1
   15160:	01059a93          	slli	s5,a1,0x10
   15164:	8ff9                	and	a5,a5,a4
   15166:	2a01                	sext.w	s4,s4
   15168:	010ada93          	srli	s5,s5,0x10
   1516c:	03f5dc13          	srli	s8,a1,0x3f
   15170:	38078063          	beqz	a5,154f0 <__multf3+0x3be>
   15174:	0007881b          	sext.w	a6,a5
   15178:	30e78a63          	beq	a5,a4,1548c <__multf3+0x35a>
   1517c:	0a8e                	slli	s5,s5,0x3
   1517e:	03d55713          	srli	a4,a0,0x3d
   15182:	01576733          	or	a4,a4,s5
   15186:	7871                	lui	a6,0xffffc
   15188:	4a85                	li	s5,1
   1518a:	1ace                	slli	s5,s5,0x33
   1518c:	0805                	addi	a6,a6,1
   1518e:	01576ab3          	or	s5,a4,s5
   15192:	00351b93          	slli	s7,a0,0x3
   15196:	01078db3          	add	s11,a5,a6
   1519a:	4481                	li	s1,0
   1519c:	4d01                	li	s10,0
   1519e:	4981                	li	s3,0
   151a0:	6721                	lui	a4,0x8
   151a2:	03095693          	srli	a3,s2,0x30
   151a6:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   151aa:	01091413          	slli	s0,s2,0x10
   151ae:	8efd                	and	a3,a3,a5
   151b0:	8b66                	mv	s6,s9
   151b2:	8041                	srli	s0,s0,0x10
   151b4:	03f95913          	srli	s2,s2,0x3f
   151b8:	2e068463          	beqz	a3,154a0 <__multf3+0x36e>
   151bc:	0006851b          	sext.w	a0,a3
   151c0:	04f68163          	beq	a3,a5,15202 <__multf3+0xd0>
   151c4:	040e                	slli	s0,s0,0x3
   151c6:	03dcd793          	srli	a5,s9,0x3d
   151ca:	7571                	lui	a0,0xffffc
   151cc:	8fc1                	or	a5,a5,s0
   151ce:	0505                	addi	a0,a0,1
   151d0:	4405                	li	s0,1
   151d2:	9536                	add	a0,a0,a3
   151d4:	144e                	slli	s0,s0,0x33
   151d6:	8c5d                	or	s0,s0,a5
   151d8:	956e                	add	a0,a0,s11
   151da:	012c47b3          	xor	a5,s8,s2
   151de:	4729                	li	a4,10
   151e0:	003c9b13          	slli	s6,s9,0x3
   151e4:	4581                	li	a1,0
   151e6:	863e                	mv	a2,a5
   151e8:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe22f9>
   151ec:	02975c63          	bge	a4,s1,15224 <__multf3+0xf2>
   151f0:	47ad                	li	a5,11
   151f2:	8662                	mv	a2,s8
   151f4:	0af49763          	bne	s1,a5,152a2 <__multf3+0x170>
   151f8:	864a                	mv	a2,s2
   151fa:	8aa2                	mv	s5,s0
   151fc:	8bda                	mv	s7,s6
   151fe:	8d2e                	mv	s10,a1
   15200:	a04d                	j	152a2 <__multf3+0x170>
   15202:	008ce7b3          	or	a5,s9,s0
   15206:	956e                	add	a0,a0,s11
   15208:	e7b5                	bnez	a5,15274 <__multf3+0x142>
   1520a:	012c47b3          	xor	a5,s8,s2
   1520e:	0024e493          	ori	s1,s1,2
   15212:	45a9                	li	a1,10
   15214:	863e                	mv	a2,a5
   15216:	00ed8833          	add	a6,s11,a4
   1521a:	4401                	li	s0,0
   1521c:	4b01                	li	s6,0
   1521e:	3a95cd63          	blt	a1,s1,155d8 <__multf3+0x4a6>
   15222:	4589                	li	a1,2
   15224:	4709                	li	a4,2
   15226:	06974863          	blt	a4,s1,15296 <__multf3+0x164>
   1522a:	14fd                	addi	s1,s1,-1
   1522c:	4685                	li	a3,1
   1522e:	0896ee63          	bltu	a3,s1,152ca <__multf3+0x198>
   15232:	24e58763          	beq	a1,a4,15480 <__multf3+0x34e>
   15236:	4785                	li	a5,1
   15238:	2ef59f63          	bne	a1,a5,15536 <__multf3+0x404>
   1523c:	87b2                	mv	a5,a2
   1523e:	4681                	li	a3,0
   15240:	4401                	li	s0,0
   15242:	4501                	li	a0,0
   15244:	07be                	slli	a5,a5,0xf
   15246:	01041593          	slli	a1,s0,0x10
   1524a:	8fd5                	or	a5,a5,a3
   1524c:	17c2                	slli	a5,a5,0x30
   1524e:	81c1                	srli	a1,a1,0x10
   15250:	8ddd                	or	a1,a1,a5
   15252:	44099963          	bnez	s3,156a4 <__multf3+0x572>
   15256:	70a6                	ld	ra,104(sp)
   15258:	7406                	ld	s0,96(sp)
   1525a:	64e6                	ld	s1,88(sp)
   1525c:	6946                	ld	s2,80(sp)
   1525e:	69a6                	ld	s3,72(sp)
   15260:	6a06                	ld	s4,64(sp)
   15262:	7ae2                	ld	s5,56(sp)
   15264:	7b42                	ld	s6,48(sp)
   15266:	7ba2                	ld	s7,40(sp)
   15268:	7c02                	ld	s8,32(sp)
   1526a:	6ce2                	ld	s9,24(sp)
   1526c:	6d42                	ld	s10,16(sp)
   1526e:	6da2                	ld	s11,8(sp)
   15270:	6165                	addi	sp,sp,112
   15272:	8082                	ret
   15274:	02f45793          	srli	a5,s0,0x2f
   15278:	8b85                	andi	a5,a5,1
   1527a:	0034e493          	ori	s1,s1,3
   1527e:	e391                	bnez	a5,15282 <__multf3+0x150>
   15280:	49c1                	li	s3,16
   15282:	65a1                	lui	a1,0x8
   15284:	012c47b3          	xor	a5,s8,s2
   15288:	4729                	li	a4,10
   1528a:	00bd8833          	add	a6,s11,a1
   1528e:	863e                	mv	a2,a5
   15290:	458d                	li	a1,3
   15292:	34974463          	blt	a4,s1,155da <__multf3+0x4a8>
   15296:	4705                	li	a4,1
   15298:	00971733          	sll	a4,a4,s1
   1529c:	53077693          	andi	a3,a4,1328
   152a0:	ce91                	beqz	a3,152bc <__multf3+0x18a>
   152a2:	4789                	li	a5,2
   152a4:	1cfd0e63          	beq	s10,a5,15480 <__multf3+0x34e>
   152a8:	478d                	li	a5,3
   152aa:	4efd0f63          	beq	s10,a5,157a8 <__multf3+0x676>
   152ae:	85ea                	mv	a1,s10
   152b0:	4785                	li	a5,1
   152b2:	8456                	mv	s0,s5
   152b4:	8b5e                	mv	s6,s7
   152b6:	f8f583e3          	beq	a1,a5,1523c <__multf3+0x10a>
   152ba:	acb5                	j	15536 <__multf3+0x404>
   152bc:	24077693          	andi	a3,a4,576
   152c0:	48069b63          	bnez	a3,15756 <__multf3+0x624>
   152c4:	08877713          	andi	a4,a4,136
   152c8:	fb05                	bnez	a4,151f8 <__multf3+0xc6>
   152ca:	577d                	li	a4,-1
   152cc:	9301                	srli	a4,a4,0x20
   152ce:	00ebf6b3          	and	a3,s7,a4
   152d2:	020bd493          	srli	s1,s7,0x20
   152d6:	020b5313          	srli	t1,s6,0x20
   152da:	00eb7733          	and	a4,s6,a4
   152de:	02d703b3          	mul	t2,a4,a3
   152e2:	017a8eb3          	add	t4,s5,s7
   152e6:	016408b3          	add	a7,s0,s6
   152ea:	017ebf33          	sltu	t5,t4,s7
   152ee:	0168bfb3          	sltu	t6,a7,s6
   152f2:	8bfa                	mv	s7,t5
   152f4:	8b7e                	mv	s6,t6
   152f6:	02e48733          	mul	a4,s1,a4
   152fa:	0203d593          	srli	a1,t2,0x20
   152fe:	02d306b3          	mul	a3,t1,a3
   15302:	96ba                	add	a3,a3,a4
   15304:	95b6                	add	a1,a1,a3
   15306:	026484b3          	mul	s1,s1,t1
   1530a:	00e5f563          	bgeu	a1,a4,15314 <__multf3+0x1e2>
   1530e:	4705                	li	a4,1
   15310:	1702                	slli	a4,a4,0x20
   15312:	94ba                	add	s1,s1,a4
   15314:	577d                	li	a4,-1
   15316:	9301                	srli	a4,a4,0x20
   15318:	00eef6b3          	and	a3,t4,a4
   1531c:	00e8f333          	and	t1,a7,a4
   15320:	020ed913          	srli	s2,t4,0x20
   15324:	0208d293          	srli	t0,a7,0x20
   15328:	02d30c33          	mul	s8,t1,a3
   1532c:	00e5fe33          	and	t3,a1,a4
   15330:	1e02                	slli	t3,t3,0x20
   15332:	00e3f733          	and	a4,t2,a4
   15336:	9e3a                	add	t3,t3,a4
   15338:	9181                	srli	a1,a1,0x20
   1533a:	95a6                	add	a1,a1,s1
   1533c:	02690333          	mul	t1,s2,t1
   15340:	020c5713          	srli	a4,s8,0x20
   15344:	02d286b3          	mul	a3,t0,a3
   15348:	969a                	add	a3,a3,t1
   1534a:	9736                	add	a4,a4,a3
   1534c:	02590933          	mul	s2,s2,t0
   15350:	00677563          	bgeu	a4,t1,1535a <__multf3+0x228>
   15354:	4685                	li	a3,1
   15356:	1682                	slli	a3,a3,0x20
   15358:	9936                	add	s2,s2,a3
   1535a:	56fd                	li	a3,-1
   1535c:	9281                	srli	a3,a3,0x20
   1535e:	020ad493          	srli	s1,s5,0x20
   15362:	02045c93          	srli	s9,s0,0x20
   15366:	00dafab3          	and	s5,s5,a3
   1536a:	8c75                	and	s0,s0,a3
   1536c:	028a83b3          	mul	t2,s5,s0
   15370:	00d772b3          	and	t0,a4,a3
   15374:	1282                	slli	t0,t0,0x20
   15376:	00dc7c33          	and	s8,s8,a3
   1537a:	9301                	srli	a4,a4,0x20
   1537c:	92e2                	add	t0,t0,s8
   1537e:	02848433          	mul	s0,s1,s0
   15382:	0203d313          	srli	t1,t2,0x20
   15386:	035c8ab3          	mul	s5,s9,s5
   1538a:	9aa2                	add	s5,s5,s0
   1538c:	9356                	add	t1,t1,s5
   1538e:	039484b3          	mul	s1,s1,s9
   15392:	00837563          	bgeu	t1,s0,1539c <__multf3+0x26a>
   15396:	4685                	li	a3,1
   15398:	1682                	slli	a3,a3,0x20
   1539a:	94b6                	add	s1,s1,a3
   1539c:	92ae                	add	t0,t0,a1
   1539e:	00b2b6b3          	sltu	a3,t0,a1
   153a2:	9736                	add	a4,a4,a3
   153a4:	41600b33          	neg	s6,s6
   153a8:	01270433          	add	s0,a4,s2
   153ac:	01db7b33          	and	s6,s6,t4
   153b0:	41700bb3          	neg	s7,s7
   153b4:	5efd                	li	t4,-1
   153b6:	9b22                	add	s6,s6,s0
   153b8:	020ede93          	srli	t4,t4,0x20
   153bc:	01ff7f33          	and	t5,t5,t6
   153c0:	011bfbb3          	and	s7,s7,a7
   153c4:	00d436b3          	sltu	a3,s0,a3
   153c8:	9bda                	add	s7,s7,s6
   153ca:	01d37733          	and	a4,t1,t4
   153ce:	96fa                	add	a3,a3,t5
   153d0:	41c28fb3          	sub	t6,t0,t3
   153d4:	008b3f33          	sltu	t5,s6,s0
   153d8:	01d3f3b3          	and	t2,t2,t4
   153dc:	40bb88b3          	sub	a7,s7,a1
   153e0:	96fa                	add	a3,a3,t5
   153e2:	02035313          	srli	t1,t1,0x20
   153e6:	1702                	slli	a4,a4,0x20
   153e8:	016bbeb3          	sltu	t4,s7,s6
   153ec:	01f2bf33          	sltu	t5,t0,t6
   153f0:	971e                	add	a4,a4,t2
   153f2:	9326                	add	t1,t1,s1
   153f4:	011bb3b3          	sltu	t2,s7,a7
   153f8:	96f6                	add	a3,a3,t4
   153fa:	41e888b3          	sub	a7,a7,t5
   153fe:	01f2f463          	bgeu	t0,t6,15406 <__multf3+0x2d4>
   15402:	3b758163          	beq	a1,s7,157a4 <__multf3+0x672>
   15406:	40ef8f33          	sub	t5,t6,a4
   1540a:	406885b3          	sub	a1,a7,t1
   1540e:	01efbeb3          	sltu	t4,t6,t5
   15412:	969a                	add	a3,a3,t1
   15414:	00b8b8b3          	sltu	a7,a7,a1
   15418:	41d70333          	sub	t1,a4,t4
   1541c:	01eff663          	bgeu	t6,t5,15428 <__multf3+0x2f6>
   15420:	0015be93          	seqz	t4,a1
   15424:	011ee8b3          	or	a7,t4,a7
   15428:	959a                	add	a1,a1,t1
   1542a:	00e5b433          	sltu	s0,a1,a4
   1542e:	9436                	add	s0,s0,a3
   15430:	40740433          	sub	s0,s0,t2
   15434:	41140433          	sub	s0,s0,a7
   15438:	00df1b13          	slli	s6,t5,0xd
   1543c:	0436                	slli	s0,s0,0xd
   1543e:	01cb6b33          	or	s6,s6,t3
   15442:	033f5713          	srli	a4,t5,0x33
   15446:	03445693          	srli	a3,s0,0x34
   1544a:	01603b33          	snez	s6,s6
   1544e:	0335d893          	srli	a7,a1,0x33
   15452:	00eb6b33          	or	s6,s6,a4
   15456:	05b6                	slli	a1,a1,0xd
   15458:	0016f713          	andi	a4,a3,1
   1545c:	01146433          	or	s0,s0,a7
   15460:	00bb6b33          	or	s6,s6,a1
   15464:	cb79                	beqz	a4,1553a <__multf3+0x408>
   15466:	001b5713          	srli	a4,s6,0x1
   1546a:	001b7b13          	andi	s6,s6,1
   1546e:	03f41693          	slli	a3,s0,0x3f
   15472:	01676733          	or	a4,a4,s6
   15476:	00d76b33          	or	s6,a4,a3
   1547a:	8005                	srli	s0,s0,0x1
   1547c:	8542                	mv	a0,a6
   1547e:	a875                	j	1553a <__multf3+0x408>
   15480:	66a1                	lui	a3,0x8
   15482:	87b2                	mv	a5,a2
   15484:	16fd                	addi	a3,a3,-1
   15486:	4401                	li	s0,0
   15488:	4501                	li	a0,0
   1548a:	bb6d                	j	15244 <__multf3+0x112>
   1548c:	00aaebb3          	or	s7,s5,a0
   15490:	100b9363          	bnez	s7,15596 <__multf3+0x464>
   15494:	4a81                	li	s5,0
   15496:	44a1                	li	s1,8
   15498:	8dc2                	mv	s11,a6
   1549a:	4d09                	li	s10,2
   1549c:	4981                	li	s3,0
   1549e:	b309                	j	151a0 <__multf3+0x6e>
   154a0:	008ce7b3          	or	a5,s9,s0
   154a4:	10078b63          	beqz	a5,155ba <__multf3+0x488>
   154a8:	22040363          	beqz	s0,156ce <__multf3+0x59c>
   154ac:	8522                	mv	a0,s0
   154ae:	064010ef          	jal	ra,16512 <__clzdi2>
   154b2:	0005071b          	sext.w	a4,a0
   154b6:	ff15079b          	addiw	a5,a0,-15
   154ba:	03d00693          	li	a3,61
   154be:	00378b1b          	addiw	s6,a5,3
   154c2:	40f687bb          	subw	a5,a3,a5
   154c6:	01641433          	sll	s0,s0,s6
   154ca:	00fcd7b3          	srl	a5,s9,a5
   154ce:	8c5d                	or	s0,s0,a5
   154d0:	016c9b33          	sll	s6,s9,s6
   154d4:	7571                	lui	a0,0xffffc
   154d6:	0545                	addi	a0,a0,17
   154d8:	8d19                	sub	a0,a0,a4
   154da:	956e                	add	a0,a0,s11
   154dc:	012c47b3          	xor	a5,s8,s2
   154e0:	4729                	li	a4,10
   154e2:	4581                	li	a1,0
   154e4:	863e                	mv	a2,a5
   154e6:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe22f9>
   154ea:	d09743e3          	blt	a4,s1,151f0 <__multf3+0xbe>
   154ee:	bb1d                	j	15224 <__multf3+0xf2>
   154f0:	00aaebb3          	or	s7,s5,a0
   154f4:	0a0b8d63          	beqz	s7,155ae <__multf3+0x47c>
   154f8:	1a0a8963          	beqz	s5,156aa <__multf3+0x578>
   154fc:	8556                	mv	a0,s5
   154fe:	014010ef          	jal	ra,16512 <__clzdi2>
   15502:	0005071b          	sext.w	a4,a0
   15506:	ff15079b          	addiw	a5,a0,-15
   1550a:	03d00693          	li	a3,61
   1550e:	00378b9b          	addiw	s7,a5,3
   15512:	40f687bb          	subw	a5,a3,a5
   15516:	017a9ab3          	sll	s5,s5,s7
   1551a:	00f457b3          	srl	a5,s0,a5
   1551e:	0157eab3          	or	s5,a5,s5
   15522:	01741bb3          	sll	s7,s0,s7
   15526:	7871                	lui	a6,0xffffc
   15528:	0845                	addi	a6,a6,17
   1552a:	40e80db3          	sub	s11,a6,a4
   1552e:	4481                	li	s1,0
   15530:	4d01                	li	s10,0
   15532:	4981                	li	s3,0
   15534:	b1b5                	j	151a0 <__multf3+0x6e>
   15536:	87b2                	mv	a5,a2
   15538:	8542                	mv	a0,a6
   1553a:	6711                	lui	a4,0x4
   1553c:	177d                	addi	a4,a4,-1
   1553e:	972a                	add	a4,a4,a0
   15540:	0ae05563          	blez	a4,155ea <__multf3+0x4b8>
   15544:	007b7693          	andi	a3,s6,7
   15548:	ca99                	beqz	a3,1555e <__multf3+0x42c>
   1554a:	4689                	li	a3,2
   1554c:	0019e993          	ori	s3,s3,1
   15550:	2ada0263          	beq	s4,a3,157f4 <__multf3+0x6c2>
   15554:	468d                	li	a3,3
   15556:	22da0e63          	beq	s4,a3,15792 <__multf3+0x660>
   1555a:	220a0063          	beqz	s4,1577a <__multf3+0x648>
   1555e:	03445693          	srli	a3,s0,0x34
   15562:	8a85                	andi	a3,a3,1
   15564:	c699                	beqz	a3,15572 <__multf3+0x440>
   15566:	577d                	li	a4,-1
   15568:	1752                	slli	a4,a4,0x34
   1556a:	177d                	addi	a4,a4,-1
   1556c:	8c79                	and	s0,s0,a4
   1556e:	6711                	lui	a4,0x4
   15570:	972a                	add	a4,a4,a0
   15572:	66a1                	lui	a3,0x8
   15574:	ffe68593          	addi	a1,a3,-2 # 7ffe <exit-0x8122>
   15578:	1ce5c063          	blt	a1,a4,15738 <__multf3+0x606>
   1557c:	16fd                	addi	a3,a3,-1
   1557e:	8ef9                	and	a3,a3,a4
   15580:	03d41513          	slli	a0,s0,0x3d
   15584:	003b5b13          	srli	s6,s6,0x3
   15588:	0436                	slli	s0,s0,0xd
   1558a:	16c2                	slli	a3,a3,0x30
   1558c:	01656533          	or	a0,a0,s6
   15590:	8041                	srli	s0,s0,0x10
   15592:	92c1                	srli	a3,a3,0x30
   15594:	b945                	j	15244 <__multf3+0x112>
   15596:	02fad993          	srli	s3,s5,0x2f
   1559a:	0019c993          	xori	s3,s3,1
   1559e:	0019f993          	andi	s3,s3,1
   155a2:	0992                	slli	s3,s3,0x4
   155a4:	8baa                	mv	s7,a0
   155a6:	44b1                	li	s1,12
   155a8:	8dc2                	mv	s11,a6
   155aa:	4d0d                	li	s10,3
   155ac:	bed5                	j	151a0 <__multf3+0x6e>
   155ae:	4a81                	li	s5,0
   155b0:	4491                	li	s1,4
   155b2:	4d81                	li	s11,0
   155b4:	4d05                	li	s10,1
   155b6:	4981                	li	s3,0
   155b8:	b6e5                	j	151a0 <__multf3+0x6e>
   155ba:	856e                	mv	a0,s11
   155bc:	012c47b3          	xor	a5,s8,s2
   155c0:	0014e493          	ori	s1,s1,1
   155c4:	4729                	li	a4,10
   155c6:	4401                	li	s0,0
   155c8:	4b01                	li	s6,0
   155ca:	4585                	li	a1,1
   155cc:	863e                	mv	a2,a5
   155ce:	00150813          	addi	a6,a0,1
   155d2:	c0974fe3          	blt	a4,s1,151f0 <__multf3+0xbe>
   155d6:	b1b9                	j	15224 <__multf3+0xf2>
   155d8:	4589                	li	a1,2
   155da:	47bd                	li	a5,15
   155dc:	c0f49ae3          	bne	s1,a5,151f0 <__multf3+0xbe>
   155e0:	4405                	li	s0,1
   155e2:	4781                	li	a5,0
   155e4:	143e                	slli	s0,s0,0x2f
   155e6:	4501                	li	a0,0
   155e8:	b9b1                	j	15244 <__multf3+0x112>
   155ea:	4685                	li	a3,1
   155ec:	40e685b3          	sub	a1,a3,a4
   155f0:	10071363          	bnez	a4,156f6 <__multf3+0x5c4>
   155f4:	007b7693          	andi	a3,s6,7
   155f8:	8722                	mv	a4,s0
   155fa:	c69d                	beqz	a3,15628 <__multf3+0x4f6>
   155fc:	4689                	li	a3,2
   155fe:	0019e993          	ori	s3,s3,1
   15602:	24da0063          	beq	s4,a3,15842 <__multf3+0x710>
   15606:	468d                	li	a3,3
   15608:	22da0363          	beq	s4,a3,1582e <__multf3+0x6fc>
   1560c:	000a1e63          	bnez	s4,15628 <__multf3+0x4f6>
   15610:	00fb7693          	andi	a3,s6,15
   15614:	4511                	li	a0,4
   15616:	00a68963          	beq	a3,a0,15628 <__multf3+0x4f6>
   1561a:	ffcb3713          	sltiu	a4,s6,-4
   1561e:	00174713          	xori	a4,a4,1
   15622:	1702                	slli	a4,a4,0x20
   15624:	9301                	srli	a4,a4,0x20
   15626:	9722                	add	a4,a4,s0
   15628:	9351                	srli	a4,a4,0x34
   1562a:	00174713          	xori	a4,a4,1
   1562e:	8b05                	andi	a4,a4,1
   15630:	0005869b          	sext.w	a3,a1
   15634:	04000593          	li	a1,64
   15638:	9d95                	subw	a1,a1,a3
   1563a:	00b41533          	sll	a0,s0,a1
   1563e:	00db5833          	srl	a6,s6,a3
   15642:	00bb15b3          	sll	a1,s6,a1
   15646:	00b035b3          	snez	a1,a1
   1564a:	01056533          	or	a0,a0,a6
   1564e:	8d4d                	or	a0,a0,a1
   15650:	00757593          	andi	a1,a0,7
   15654:	00d456b3          	srl	a3,s0,a3
   15658:	c595                	beqz	a1,15684 <__multf3+0x552>
   1565a:	4589                	li	a1,2
   1565c:	0019e993          	ori	s3,s3,1
   15660:	1eba0d63          	beq	s4,a1,1585a <__multf3+0x728>
   15664:	458d                	li	a1,3
   15666:	1eba0163          	beq	s4,a1,15848 <__multf3+0x716>
   1566a:	000a1d63          	bnez	s4,15684 <__multf3+0x552>
   1566e:	00f57613          	andi	a2,a0,15
   15672:	4591                	li	a1,4
   15674:	00b60863          	beq	a2,a1,15684 <__multf3+0x552>
   15678:	00450613          	addi	a2,a0,4
   1567c:	00a63533          	sltu	a0,a2,a0
   15680:	96aa                	add	a3,a3,a0
   15682:	8532                	mv	a0,a2
   15684:	4805                	li	a6,1
   15686:	03381613          	slli	a2,a6,0x33
   1568a:	8e75                	and	a2,a2,a3
   1568c:	18060863          	beqz	a2,1581c <__multf3+0x6ea>
   15690:	0019e993          	ori	s3,s3,1
   15694:	16071e63          	bnez	a4,15810 <__multf3+0x6de>
   15698:	03f79593          	slli	a1,a5,0x3f
   1569c:	1842                	slli	a6,a6,0x30
   1569e:	4501                	li	a0,0
   156a0:	0105e5b3          	or	a1,a1,a6
   156a4:	0019a073          	csrs	fflags,s3
   156a8:	b67d                	j	15256 <__multf3+0x124>
   156aa:	669000ef          	jal	ra,16512 <__clzdi2>
   156ae:	0405071b          	addiw	a4,a0,64
   156b2:	ff170693          	addi	a3,a4,-15 # 3ff1 <exit-0xc12f>
   156b6:	03c00613          	li	a2,60
   156ba:	0006879b          	sext.w	a5,a3
   156be:	e4d656e3          	bge	a2,a3,1550a <__multf3+0x3d8>
   156c2:	fc37879b          	addiw	a5,a5,-61
   156c6:	4b81                	li	s7,0
   156c8:	00f41ab3          	sll	s5,s0,a5
   156cc:	bda9                	j	15526 <__multf3+0x3f4>
   156ce:	8566                	mv	a0,s9
   156d0:	643000ef          	jal	ra,16512 <__clzdi2>
   156d4:	0405071b          	addiw	a4,a0,64
   156d8:	ff170693          	addi	a3,a4,-15
   156dc:	03c00613          	li	a2,60
   156e0:	0006879b          	sext.w	a5,a3
   156e4:	dcd65be3          	bge	a2,a3,154ba <__multf3+0x388>
   156e8:	fc37879b          	addiw	a5,a5,-61
   156ec:	00fc97b3          	sll	a5,s9,a5
   156f0:	843e                	mv	s0,a5
   156f2:	4b01                	li	s6,0
   156f4:	b3c5                	j	154d4 <__multf3+0x3a2>
   156f6:	07400713          	li	a4,116
   156fa:	0ab75e63          	bge	a4,a1,157b6 <__multf3+0x684>
   156fe:	008b6533          	or	a0,s6,s0
   15702:	cd09                	beqz	a0,1571c <__multf3+0x5ea>
   15704:	4709                	li	a4,2
   15706:	0019e993          	ori	s3,s3,1
   1570a:	8532                	mv	a0,a2
   1570c:	00ea0863          	beq	s4,a4,1571c <__multf3+0x5ea>
   15710:	470d                	li	a4,3
   15712:	4501                	li	a0,0
   15714:	00ea1463          	bne	s4,a4,1571c <__multf3+0x5ea>
   15718:	40c68533          	sub	a0,a3,a2
   1571c:	0029e993          	ori	s3,s3,2
   15720:	4701                	li	a4,0
   15722:	4401                	li	s0,0
   15724:	01041593          	slli	a1,s0,0x10
   15728:	1742                	slli	a4,a4,0x30
   1572a:	81c1                	srli	a1,a1,0x10
   1572c:	17fe                	slli	a5,a5,0x3f
   1572e:	8dd9                	or	a1,a1,a4
   15730:	8ddd                	or	a1,a1,a5
   15732:	0019a073          	csrs	fflags,s3
   15736:	b605                	j	15256 <__multf3+0x124>
   15738:	4709                	li	a4,2
   1573a:	02ea0663          	beq	s4,a4,15766 <__multf3+0x634>
   1573e:	470d                	li	a4,3
   15740:	02ea0b63          	beq	s4,a4,15776 <__multf3+0x644>
   15744:	020a0263          	beqz	s4,15768 <__multf3+0x636>
   15748:	547d                	li	s0,-1
   1574a:	872e                	mv	a4,a1
   1574c:	8041                	srli	s0,s0,0x10
   1574e:	557d                	li	a0,-1
   15750:	0059e993          	ori	s3,s3,5
   15754:	bfc1                	j	15724 <__multf3+0x5f2>
   15756:	0ffff5b7          	lui	a1,0xffff
   1575a:	4501                	li	a0,0
   1575c:	158e                	slli	a1,a1,0x23
   1575e:	49c1                	li	s3,16
   15760:	0019a073          	csrs	fflags,s3
   15764:	bccd                	j	15256 <__multf3+0x124>
   15766:	d26d                	beqz	a2,15748 <__multf3+0x616>
   15768:	fff68713          	addi	a4,a3,-1
   1576c:	4401                	li	s0,0
   1576e:	4501                	li	a0,0
   15770:	0059e993          	ori	s3,s3,5
   15774:	bf45                	j	15724 <__multf3+0x5f2>
   15776:	fa69                	bnez	a2,15748 <__multf3+0x616>
   15778:	bfc5                	j	15768 <__multf3+0x636>
   1577a:	00fb7693          	andi	a3,s6,15
   1577e:	4591                	li	a1,4
   15780:	dcb68fe3          	beq	a3,a1,1555e <__multf3+0x42c>
   15784:	004b0693          	addi	a3,s6,4
   15788:	0166bb33          	sltu	s6,a3,s6
   1578c:	945a                	add	s0,s0,s6
   1578e:	8b36                	mv	s6,a3
   15790:	b3f9                	j	1555e <__multf3+0x42c>
   15792:	dc0616e3          	bnez	a2,1555e <__multf3+0x42c>
   15796:	008b0693          	addi	a3,s6,8
   1579a:	0166bb33          	sltu	s6,a3,s6
   1579e:	945a                	add	s0,s0,s6
   157a0:	8b36                	mv	s6,a3
   157a2:	bb75                	j	1555e <__multf3+0x42c>
   157a4:	4385                	li	t2,1
   157a6:	b185                	j	15406 <__multf3+0x2d4>
   157a8:	66a1                	lui	a3,0x8
   157aa:	4405                	li	s0,1
   157ac:	4781                	li	a5,0
   157ae:	16fd                	addi	a3,a3,-1
   157b0:	143e                	slli	s0,s0,0x2f
   157b2:	4501                	li	a0,0
   157b4:	bc41                	j	15244 <__multf3+0x112>
   157b6:	03f00713          	li	a4,63
   157ba:	0005869b          	sext.w	a3,a1
   157be:	0ab75163          	bge	a4,a1,15860 <__multf3+0x72e>
   157c2:	fc06871b          	addiw	a4,a3,-64
   157c6:	04000513          	li	a0,64
   157ca:	00e45733          	srl	a4,s0,a4
   157ce:	00a58a63          	beq	a1,a0,157e2 <__multf3+0x6b0>
   157d2:	08000593          	li	a1,128
   157d6:	40d586bb          	subw	a3,a1,a3
   157da:	00d416b3          	sll	a3,s0,a3
   157de:	00db6b33          	or	s6,s6,a3
   157e2:	01603533          	snez	a0,s6
   157e6:	8d59                	or	a0,a0,a4
   157e8:	00757713          	andi	a4,a0,7
   157ec:	c719                	beqz	a4,157fa <__multf3+0x6c8>
   157ee:	4705                	li	a4,1
   157f0:	4681                	li	a3,0
   157f2:	b5a5                	j	1565a <__multf3+0x528>
   157f4:	d60605e3          	beqz	a2,1555e <__multf3+0x42c>
   157f8:	bf79                	j	15796 <__multf3+0x664>
   157fa:	810d                	srli	a0,a0,0x3
   157fc:	4401                	li	s0,0
   157fe:	0019f713          	andi	a4,s3,1
   15802:	4681                	li	a3,0
   15804:	a40700e3          	beqz	a4,15244 <__multf3+0x112>
   15808:	4701                	li	a4,0
   1580a:	0029e993          	ori	s3,s3,2
   1580e:	bf19                	j	15724 <__multf3+0x5f2>
   15810:	4705                	li	a4,1
   15812:	4401                	li	s0,0
   15814:	4501                	li	a0,0
   15816:	0029e993          	ori	s3,s3,2
   1581a:	b729                	j	15724 <__multf3+0x5f2>
   1581c:	00d69413          	slli	s0,a3,0xd
   15820:	810d                	srli	a0,a0,0x3
   15822:	16f6                	slli	a3,a3,0x3d
   15824:	8041                	srli	s0,s0,0x10
   15826:	8d55                	or	a0,a0,a3
   15828:	fb79                	bnez	a4,157fe <__multf3+0x6cc>
   1582a:	4681                	li	a3,0
   1582c:	bc21                	j	15244 <__multf3+0x112>
   1582e:	de061de3          	bnez	a2,15628 <__multf3+0x4f6>
   15832:	ff8b3713          	sltiu	a4,s6,-8
   15836:	00174713          	xori	a4,a4,1
   1583a:	1702                	slli	a4,a4,0x20
   1583c:	9301                	srli	a4,a4,0x20
   1583e:	9722                	add	a4,a4,s0
   15840:	b3e5                	j	15628 <__multf3+0x4f6>
   15842:	de0603e3          	beqz	a2,15628 <__multf3+0x4f6>
   15846:	b7f5                	j	15832 <__multf3+0x700>
   15848:	e2061ee3          	bnez	a2,15684 <__multf3+0x552>
   1584c:	00850613          	addi	a2,a0,8
   15850:	00a63533          	sltu	a0,a2,a0
   15854:	96aa                	add	a3,a3,a0
   15856:	8532                	mv	a0,a2
   15858:	b535                	j	15684 <__multf3+0x552>
   1585a:	e20605e3          	beqz	a2,15684 <__multf3+0x552>
   1585e:	b7fd                	j	1584c <__multf3+0x71a>
   15860:	4705                	li	a4,1
   15862:	bbc9                	j	15634 <__multf3+0x502>

0000000000015864 <__subtf3>:
   15864:	7179                	addi	sp,sp,-48
   15866:	f406                	sd	ra,40(sp)
   15868:	f022                	sd	s0,32(sp)
   1586a:	ec26                	sd	s1,24(sp)
   1586c:	e84a                	sd	s2,16(sp)
   1586e:	e44e                	sd	s3,8(sp)
   15870:	e052                	sd	s4,0(sp)
   15872:	002029f3          	frrm	s3
   15876:	5efd                	li	t4,-1
   15878:	010ed813          	srli	a6,t4,0x10
   1587c:	68a1                	lui	a7,0x8
   1587e:	0105f7b3          	and	a5,a1,a6
   15882:	18fd                	addi	a7,a7,-1
   15884:	0306d713          	srli	a4,a3,0x30
   15888:	0106f833          	and	a6,a3,a6
   1588c:	0305d413          	srli	s0,a1,0x30
   15890:	03d55e13          	srli	t3,a0,0x3d
   15894:	03d65313          	srli	t1,a2,0x3d
   15898:	078e                	slli	a5,a5,0x3
   1589a:	080e                	slli	a6,a6,0x3
   1589c:	01177733          	and	a4,a4,a7
   158a0:	03f5d913          	srli	s2,a1,0x3f
   158a4:	2981                	sext.w	s3,s3
   158a6:	00fe65b3          	or	a1,t3,a5
   158aa:	01147433          	and	s0,s0,a7
   158ae:	01036e33          	or	t3,t1,a6
   158b2:	00351f13          	slli	t5,a0,0x3
   158b6:	92fd                	srli	a3,a3,0x3f
   158b8:	00361313          	slli	t1,a2,0x3
   158bc:	1d170b63          	beq	a4,a7,15a92 <__subtf3+0x22e>
   158c0:	0016c693          	xori	a3,a3,1
   158c4:	16d90f63          	beq	s2,a3,15a42 <__subtf3+0x1de>
   158c8:	40e4083b          	subw	a6,s0,a4
   158cc:	1d005c63          	blez	a6,15aa4 <__subtf3+0x240>
   158d0:	22070763          	beqz	a4,15afe <__subtf3+0x29a>
   158d4:	67a1                	lui	a5,0x8
   158d6:	17fd                	addi	a5,a5,-1
   158d8:	22f40e63          	beq	s0,a5,15b14 <__subtf3+0x2b0>
   158dc:	4785                	li	a5,1
   158de:	17ce                	slli	a5,a5,0x33
   158e0:	00fe6e33          	or	t3,t3,a5
   158e4:	07400793          	li	a5,116
   158e8:	4107c663          	blt	a5,a6,15cf4 <__subtf3+0x490>
   158ec:	03f00793          	li	a5,63
   158f0:	5907c763          	blt	a5,a6,15e7e <__subtf3+0x61a>
   158f4:	04000793          	li	a5,64
   158f8:	410787bb          	subw	a5,a5,a6
   158fc:	00fe14b3          	sll	s1,t3,a5
   15900:	01035733          	srl	a4,t1,a6
   15904:	00f317b3          	sll	a5,t1,a5
   15908:	8cd9                	or	s1,s1,a4
   1590a:	00f037b3          	snez	a5,a5
   1590e:	010e5333          	srl	t1,t3,a6
   15912:	8cdd                	or	s1,s1,a5
   15914:	406585b3          	sub	a1,a1,t1
   15918:	409f04b3          	sub	s1,t5,s1
   1591c:	009f3f33          	sltu	t5,t5,s1
   15920:	41e585b3          	sub	a1,a1,t5
   15924:	0335d793          	srli	a5,a1,0x33
   15928:	8b85                	andi	a5,a5,1
   1592a:	32078363          	beqz	a5,15c50 <__subtf3+0x3ec>
   1592e:	00d59a13          	slli	s4,a1,0xd
   15932:	00da5a13          	srli	s4,s4,0xd
   15936:	340a0b63          	beqz	s4,15c8c <__subtf3+0x428>
   1593a:	8552                	mv	a0,s4
   1593c:	3d7000ef          	jal	ra,16512 <__clzdi2>
   15940:	3551                	addiw	a0,a0,-12
   15942:	04000593          	li	a1,64
   15946:	9d89                	subw	a1,a1,a0
   15948:	00aa1a33          	sll	s4,s4,a0
   1594c:	00b4d5b3          	srl	a1,s1,a1
   15950:	0145e5b3          	or	a1,a1,s4
   15954:	00a49a33          	sll	s4,s1,a0
   15958:	2e854663          	blt	a0,s0,15c44 <__subtf3+0x3e0>
   1595c:	9d01                	subw	a0,a0,s0
   1595e:	0015071b          	addiw	a4,a0,1
   15962:	03f00793          	li	a5,63
   15966:	86ba                	mv	a3,a4
   15968:	4ee7c563          	blt	a5,a4,15e52 <__subtf3+0x5ee>
   1596c:	04000793          	li	a5,64
   15970:	9f99                	subw	a5,a5,a4
   15972:	00f594b3          	sll	s1,a1,a5
   15976:	00ea56b3          	srl	a3,s4,a4
   1597a:	00fa17b3          	sll	a5,s4,a5
   1597e:	8cd5                	or	s1,s1,a3
   15980:	00f037b3          	snez	a5,a5
   15984:	8cdd                	or	s1,s1,a5
   15986:	00e5d5b3          	srl	a1,a1,a4
   1598a:	00b4e7b3          	or	a5,s1,a1
   1598e:	26078063          	beqz	a5,15bee <__subtf3+0x38a>
   15992:	0074f793          	andi	a5,s1,7
   15996:	00149613          	slli	a2,s1,0x1
   1599a:	00159693          	slli	a3,a1,0x1
   1599e:	03f4d713          	srli	a4,s1,0x3f
   159a2:	00767513          	andi	a0,a2,7
   159a6:	96ba                	add	a3,a3,a4
   159a8:	4801                	li	a6,0
   159aa:	c911                	beqz	a0,159be <__subtf3+0x15a>
   159ac:	4709                	li	a4,2
   159ae:	66e98d63          	beq	s3,a4,16028 <__subtf3+0x7c4>
   159b2:	470d                	li	a4,3
   159b4:	4805                	li	a6,1
   159b6:	6ae98163          	beq	s3,a4,16058 <__subtf3+0x7f4>
   159ba:	68098263          	beqz	s3,1603e <__subtf3+0x7da>
   159be:	4705                	li	a4,1
   159c0:	03471613          	slli	a2,a4,0x34
   159c4:	8ef1                	and	a3,a3,a2
   159c6:	0016b613          	seqz	a2,a3
   159ca:	4401                	li	s0,0
   159cc:	6a078963          	beqz	a5,1607e <__subtf3+0x81a>
   159d0:	4789                	li	a5,2
   159d2:	2ef98d63          	beq	s3,a5,15ccc <__subtf3+0x468>
   159d6:	478d                	li	a5,3
   159d8:	2ef98f63          	beq	s3,a5,15cd6 <__subtf3+0x472>
   159dc:	2c098663          	beqz	s3,15ca8 <__subtf3+0x444>
   159e0:	4785                	li	a5,1
   159e2:	17ce                	slli	a5,a5,0x33
   159e4:	8fed                	and	a5,a5,a1
   159e6:	4805                	li	a6,1
   159e8:	c219                	beqz	a2,159ee <__subtf3+0x18a>
   159ea:	00286813          	ori	a6,a6,2
   159ee:	24078063          	beqz	a5,15c2e <__subtf3+0x3ca>
   159f2:	6721                	lui	a4,0x8
   159f4:	0405                	addi	s0,s0,1
   159f6:	177d                	addi	a4,a4,-1
   159f8:	26e40a63          	beq	s0,a4,15c6c <__subtf3+0x408>
   159fc:	56fd                	li	a3,-1
   159fe:	03369793          	slli	a5,a3,0x33
   15a02:	17fd                	addi	a5,a5,-1
   15a04:	8fed                	and	a5,a5,a1
   15a06:	8c79                	and	s0,s0,a4
   15a08:	03d79513          	slli	a0,a5,0x3d
   15a0c:	808d                	srli	s1,s1,0x3
   15a0e:	838d                	srli	a5,a5,0x3
   15a10:	82c1                	srli	a3,a3,0x10
   15a12:	1442                	slli	s0,s0,0x30
   15a14:	8d45                	or	a0,a0,s1
   15a16:	8ff5                	and	a5,a5,a3
   15a18:	9041                	srli	s0,s0,0x30
   15a1a:	00197713          	andi	a4,s2,1
   15a1e:	073e                	slli	a4,a4,0xf
   15a20:	01079593          	slli	a1,a5,0x10
   15a24:	008767b3          	or	a5,a4,s0
   15a28:	17c2                	slli	a5,a5,0x30
   15a2a:	81c1                	srli	a1,a1,0x10
   15a2c:	8ddd                	or	a1,a1,a5
   15a2e:	2e081663          	bnez	a6,15d1a <__subtf3+0x4b6>
   15a32:	70a2                	ld	ra,40(sp)
   15a34:	7402                	ld	s0,32(sp)
   15a36:	64e2                	ld	s1,24(sp)
   15a38:	6942                	ld	s2,16(sp)
   15a3a:	69a2                	ld	s3,8(sp)
   15a3c:	6a02                	ld	s4,0(sp)
   15a3e:	6145                	addi	sp,sp,48
   15a40:	8082                	ret
   15a42:	40e4083b          	subw	a6,s0,a4
   15a46:	0f005b63          	blez	a6,15b3c <__subtf3+0x2d8>
   15a4a:	1a070c63          	beqz	a4,15c02 <__subtf3+0x39e>
   15a4e:	65140263          	beq	s0,a7,16092 <__subtf3+0x82e>
   15a52:	4785                	li	a5,1
   15a54:	17ce                	slli	a5,a5,0x33
   15a56:	00fe6e33          	or	t3,t3,a5
   15a5a:	07400793          	li	a5,116
   15a5e:	3b07c863          	blt	a5,a6,15e0e <__subtf3+0x5aa>
   15a62:	03f00793          	li	a5,63
   15a66:	4b07dc63          	bge	a5,a6,15f1e <__subtf3+0x6ba>
   15a6a:	fc08079b          	addiw	a5,a6,-64
   15a6e:	04000713          	li	a4,64
   15a72:	00fe57b3          	srl	a5,t3,a5
   15a76:	00e80a63          	beq	a6,a4,15a8a <__subtf3+0x226>
   15a7a:	08000713          	li	a4,128
   15a7e:	4107073b          	subw	a4,a4,a6
   15a82:	00ee1733          	sll	a4,t3,a4
   15a86:	00e36333          	or	t1,t1,a4
   15a8a:	006034b3          	snez	s1,t1
   15a8e:	8cdd                	or	s1,s1,a5
   15a90:	a659                	j	15e16 <__subtf3+0x5b2>
   15a92:	006e67b3          	or	a5,t3,t1
   15a96:	cbd9                	beqz	a5,15b2c <__subtf3+0x2c8>
   15a98:	08d90e63          	beq	s2,a3,15b34 <__subtf3+0x2d0>
   15a9c:	7861                	lui	a6,0xffff8
   15a9e:	2805                	addiw	a6,a6,1
   15aa0:	0088083b          	addw	a6,a6,s0
   15aa4:	0e080963          	beqz	a6,15b96 <__subtf3+0x332>
   15aa8:	30041263          	bnez	s0,15dac <__subtf3+0x548>
   15aac:	01e5e7b3          	or	a5,a1,t5
   15ab0:	4c078663          	beqz	a5,15f7c <__subtf3+0x718>
   15ab4:	fff84813          	not	a6,a6
   15ab8:	64080763          	beqz	a6,16106 <__subtf3+0x8a2>
   15abc:	67a1                	lui	a5,0x8
   15abe:	17fd                	addi	a5,a5,-1
   15ac0:	2ef71f63          	bne	a4,a5,15dbe <__subtf3+0x55a>
   15ac4:	006e6333          	or	t1,t3,t1
   15ac8:	64030a63          	beqz	t1,1611c <__subtf3+0x8b8>
   15acc:	032e5813          	srli	a6,t3,0x32
   15ad0:	00184813          	xori	a6,a6,1
   15ad4:	00361793          	slli	a5,a2,0x3
   15ad8:	838d                	srli	a5,a5,0x3
   15ada:	00187813          	andi	a6,a6,1
   15ade:	03de1513          	slli	a0,t3,0x3d
   15ae2:	8d5d                	or	a0,a0,a5
   15ae4:	0812                	slli	a6,a6,0x4
   15ae6:	003e5793          	srli	a5,t3,0x3
   15aea:	8936                	mv	s2,a3
   15aec:	8d5d                	or	a0,a0,a5
   15aee:	c905                	beqz	a0,15b1e <__subtf3+0x2ba>
   15af0:	6421                	lui	s0,0x8
   15af2:	4785                	li	a5,1
   15af4:	4701                	li	a4,0
   15af6:	147d                	addi	s0,s0,-1
   15af8:	17be                	slli	a5,a5,0x2f
   15afa:	4501                	li	a0,0
   15afc:	b70d                	j	15a1e <__subtf3+0x1ba>
   15afe:	006e6733          	or	a4,t3,t1
   15b02:	2e070963          	beqz	a4,15df4 <__subtf3+0x590>
   15b06:	387d                	addiw	a6,a6,-1
   15b08:	4e080b63          	beqz	a6,15ffe <__subtf3+0x79a>
   15b0c:	67a1                	lui	a5,0x8
   15b0e:	17fd                	addi	a5,a5,-1
   15b10:	dcf41ae3          	bne	s0,a5,158e4 <__subtf3+0x80>
   15b14:	01e5ef33          	or	t5,a1,t5
   15b18:	3e0f1463          	bnez	t5,15f00 <__subtf3+0x69c>
   15b1c:	4801                	li	a6,0
   15b1e:	6421                	lui	s0,0x8
   15b20:	00197713          	andi	a4,s2,1
   15b24:	147d                	addi	s0,s0,-1
   15b26:	4781                	li	a5,0
   15b28:	4501                	li	a0,0
   15b2a:	bdd5                	j	15a1e <__subtf3+0x1ba>
   15b2c:	0016c693          	xori	a3,a3,1
   15b30:	d8d91ce3          	bne	s2,a3,158c8 <__subtf3+0x64>
   15b34:	7861                	lui	a6,0xffff8
   15b36:	2805                	addiw	a6,a6,1
   15b38:	0088083b          	addw	a6,a6,s0
   15b3c:	1e080963          	beqz	a6,15d2e <__subtf3+0x4ca>
   15b40:	38040063          	beqz	s0,15ec0 <__subtf3+0x65c>
   15b44:	67a1                	lui	a5,0x8
   15b46:	17fd                	addi	a5,a5,-1
   15b48:	38f70863          	beq	a4,a5,15ed8 <__subtf3+0x674>
   15b4c:	4785                	li	a5,1
   15b4e:	17ce                	slli	a5,a5,0x33
   15b50:	4100083b          	negw	a6,a6
   15b54:	8ddd                	or	a1,a1,a5
   15b56:	07400793          	li	a5,116
   15b5a:	5707c263          	blt	a5,a6,160be <__subtf3+0x85a>
   15b5e:	03f00793          	li	a5,63
   15b62:	5d07cf63          	blt	a5,a6,16140 <__subtf3+0x8dc>
   15b66:	04000793          	li	a5,64
   15b6a:	410787bb          	subw	a5,a5,a6
   15b6e:	00f594b3          	sll	s1,a1,a5
   15b72:	010f56b3          	srl	a3,t5,a6
   15b76:	00ff17b3          	sll	a5,t5,a5
   15b7a:	8cd5                	or	s1,s1,a3
   15b7c:	00f037b3          	snez	a5,a5
   15b80:	0105d833          	srl	a6,a1,a6
   15b84:	8cdd                	or	s1,s1,a5
   15b86:	9e42                	add	t3,t3,a6
   15b88:	949a                	add	s1,s1,t1
   15b8a:	0064b333          	sltu	t1,s1,t1
   15b8e:	01c305b3          	add	a1,t1,t3
   15b92:	843a                	mv	s0,a4
   15b94:	a469                	j	15e1e <__subtf3+0x5ba>
   15b96:	68a1                	lui	a7,0x8
   15b98:	00140793          	addi	a5,s0,1 # 8001 <exit-0x811f>
   15b9c:	ffe88e93          	addi	t4,a7,-2 # 7ffe <exit-0x8122>
   15ba0:	01d7f7b3          	and	a5,a5,t4
   15ba4:	1c079d63          	bnez	a5,15d7e <__subtf3+0x51a>
   15ba8:	006e67b3          	or	a5,t3,t1
   15bac:	01e5eeb3          	or	t4,a1,t5
   15bb0:	14041763          	bnez	s0,15cfe <__subtf3+0x49a>
   15bb4:	440e8e63          	beqz	t4,16010 <__subtf3+0x7ac>
   15bb8:	46078263          	beqz	a5,1601c <__subtf3+0x7b8>
   15bbc:	406f0633          	sub	a2,t5,t1
   15bc0:	00cf37b3          	sltu	a5,t5,a2
   15bc4:	41c58733          	sub	a4,a1,t3
   15bc8:	8f1d                	sub	a4,a4,a5
   15bca:	03375793          	srli	a5,a4,0x33
   15bce:	8b85                	andi	a5,a5,1
   15bd0:	62078063          	beqz	a5,161f0 <__subtf3+0x98c>
   15bd4:	41e304b3          	sub	s1,t1,t5
   15bd8:	009337b3          	sltu	a5,t1,s1
   15bdc:	40be0e33          	sub	t3,t3,a1
   15be0:	40fe05b3          	sub	a1,t3,a5
   15be4:	00b4e7b3          	or	a5,s1,a1
   15be8:	8936                	mv	s2,a3
   15bea:	da0794e3          	bnez	a5,15992 <__subtf3+0x12e>
   15bee:	4501                	li	a0,0
   15bf0:	4401                	li	s0,0
   15bf2:	4801                	li	a6,0
   15bf4:	07c2                	slli	a5,a5,0x10
   15bf6:	1446                	slli	s0,s0,0x31
   15bf8:	83c1                	srli	a5,a5,0x10
   15bfa:	9045                	srli	s0,s0,0x31
   15bfc:	00197713          	andi	a4,s2,1
   15c00:	bd39                	j	15a1e <__subtf3+0x1ba>
   15c02:	006e6733          	or	a4,t3,t1
   15c06:	40070d63          	beqz	a4,16020 <__subtf3+0x7bc>
   15c0a:	387d                	addiw	a6,a6,-1
   15c0c:	38080163          	beqz	a6,15f8e <__subtf3+0x72a>
   15c10:	e51415e3          	bne	s0,a7,15a5a <__subtf3+0x1f6>
   15c14:	01e5e7b3          	or	a5,a1,t5
   15c18:	d391                	beqz	a5,15b1c <__subtf3+0x2b8>
   15c1a:	0325d813          	srli	a6,a1,0x32
   15c1e:	00184813          	xori	a6,a6,1
   15c22:	00187813          	andi	a6,a6,1
   15c26:	0812                	slli	a6,a6,0x4
   15c28:	6421                	lui	s0,0x8
   15c2a:	84fa                	mv	s1,t5
   15c2c:	147d                	addi	s0,s0,-1
   15c2e:	6721                	lui	a4,0x8
   15c30:	03d59513          	slli	a0,a1,0x3d
   15c34:	808d                	srli	s1,s1,0x3
   15c36:	177d                	addi	a4,a4,-1
   15c38:	8d45                	or	a0,a0,s1
   15c3a:	0035d793          	srli	a5,a1,0x3
   15c3e:	eae407e3          	beq	s0,a4,15aec <__subtf3+0x288>
   15c42:	bf4d                	j	15bf4 <__subtf3+0x390>
   15c44:	57fd                	li	a5,-1
   15c46:	17ce                	slli	a5,a5,0x33
   15c48:	17fd                	addi	a5,a5,-1
   15c4a:	8c09                	sub	s0,s0,a0
   15c4c:	8dfd                	and	a1,a1,a5
   15c4e:	84d2                	mv	s1,s4
   15c50:	00b4e7b3          	or	a5,s1,a1
   15c54:	d2040de3          	beqz	s0,1598e <__subtf3+0x12a>
   15c58:	0074f793          	andi	a5,s1,7
   15c5c:	4601                	li	a2,0
   15c5e:	d60799e3          	bnez	a5,159d0 <__subtf3+0x16c>
   15c62:	4785                	li	a5,1
   15c64:	17ce                	slli	a5,a5,0x33
   15c66:	8fed                	and	a5,a5,a1
   15c68:	4801                	li	a6,0
   15c6a:	b351                	j	159ee <__subtf3+0x18a>
   15c6c:	08098163          	beqz	s3,15cee <__subtf3+0x48a>
   15c70:	478d                	li	a5,3
   15c72:	06f98c63          	beq	s3,a5,15cea <__subtf3+0x486>
   15c76:	4789                	li	a5,2
   15c78:	32f98463          	beq	s3,a5,15fa0 <__subtf3+0x73c>
   15c7c:	557d                	li	a0,-1
   15c7e:	6421                	lui	s0,0x8
   15c80:	00586813          	ori	a6,a6,5
   15c84:	00355793          	srli	a5,a0,0x3
   15c88:	1479                	addi	s0,s0,-2
   15c8a:	b7ad                	j	15bf4 <__subtf3+0x390>
   15c8c:	8526                	mv	a0,s1
   15c8e:	085000ef          	jal	ra,16512 <__clzdi2>
   15c92:	ff45059b          	addiw	a1,a0,-12
   15c96:	03f00793          	li	a5,63
   15c9a:	0345051b          	addiw	a0,a0,52
   15c9e:	00b495b3          	sll	a1,s1,a1
   15ca2:	caa7cbe3          	blt	a5,a0,15958 <__subtf3+0xf4>
   15ca6:	b971                	j	15942 <__subtf3+0xde>
   15ca8:	00f4f793          	andi	a5,s1,15
   15cac:	4711                	li	a4,4
   15cae:	d2e789e3          	beq	a5,a4,159e0 <__subtf3+0x17c>
   15cb2:	00448713          	addi	a4,s1,4
   15cb6:	009734b3          	sltu	s1,a4,s1
   15cba:	4785                	li	a5,1
   15cbc:	95a6                	add	a1,a1,s1
   15cbe:	17ce                	slli	a5,a5,0x33
   15cc0:	8fed                	and	a5,a5,a1
   15cc2:	84ba                	mv	s1,a4
   15cc4:	4805                	li	a6,1
   15cc6:	d20612e3          	bnez	a2,159ea <__subtf3+0x186>
   15cca:	b315                	j	159ee <__subtf3+0x18a>
   15ccc:	d0090ae3          	beqz	s2,159e0 <__subtf3+0x17c>
   15cd0:	00848713          	addi	a4,s1,8
   15cd4:	b7cd                	j	15cb6 <__subtf3+0x452>
   15cd6:	fe090de3          	beqz	s2,15cd0 <__subtf3+0x46c>
   15cda:	4805                	li	a6,1
   15cdc:	4785                	li	a5,1
   15cde:	17ce                	slli	a5,a5,0x33
   15ce0:	8fed                	and	a5,a5,a1
   15ce2:	4905                	li	s2,1
   15ce4:	d00613e3          	bnez	a2,159ea <__subtf3+0x186>
   15ce8:	b319                	j	159ee <__subtf3+0x18a>
   15cea:	f80919e3          	bnez	s2,15c7c <__subtf3+0x418>
   15cee:	00586813          	ori	a6,a6,5
   15cf2:	b535                	j	15b1e <__subtf3+0x2ba>
   15cf4:	006e64b3          	or	s1,t3,t1
   15cf8:	009034b3          	snez	s1,s1
   15cfc:	b931                	j	15918 <__subtf3+0xb4>
   15cfe:	18fd                	addi	a7,a7,-1
   15d00:	2b140363          	beq	s0,a7,15fa6 <__subtf3+0x742>
   15d04:	2d170a63          	beq	a4,a7,15fd8 <__subtf3+0x774>
   15d08:	2a0e9a63          	bnez	t4,15fbc <__subtf3+0x758>
   15d0c:	2c079f63          	bnez	a5,15fea <__subtf3+0x786>
   15d10:	0ffff5b7          	lui	a1,0xffff
   15d14:	4501                	li	a0,0
   15d16:	158e                	slli	a1,a1,0x23
   15d18:	4841                	li	a6,16
   15d1a:	00182073          	csrs	fflags,a6
   15d1e:	70a2                	ld	ra,40(sp)
   15d20:	7402                	ld	s0,32(sp)
   15d22:	64e2                	ld	s1,24(sp)
   15d24:	6942                	ld	s2,16(sp)
   15d26:	69a2                	ld	s3,8(sp)
   15d28:	6a02                	ld	s4,0(sp)
   15d2a:	6145                	addi	sp,sp,48
   15d2c:	8082                	ret
   15d2e:	67a1                	lui	a5,0x8
   15d30:	00140693          	addi	a3,s0,1 # 8001 <exit-0x811f>
   15d34:	ffe78893          	addi	a7,a5,-2 # 7ffe <exit-0x8122>
   15d38:	0116feb3          	and	t4,a3,a7
   15d3c:	200e9363          	bnez	t4,15f42 <__subtf3+0x6de>
   15d40:	01e5e6b3          	or	a3,a1,t5
   15d44:	3a041663          	bnez	s0,160f0 <__subtf3+0x88c>
   15d48:	006e67b3          	or	a5,t3,t1
   15d4c:	3e068763          	beqz	a3,1613a <__subtf3+0x8d6>
   15d50:	2c078663          	beqz	a5,1601c <__subtf3+0x7b8>
   15d54:	006f04b3          	add	s1,t5,t1
   15d58:	01e4bf33          	sltu	t5,s1,t5
   15d5c:	01c58333          	add	t1,a1,t3
   15d60:	01e305b3          	add	a1,t1,t5
   15d64:	0335d793          	srli	a5,a1,0x33
   15d68:	8b85                	andi	a5,a5,1
   15d6a:	c20780e3          	beqz	a5,1598a <__subtf3+0x126>
   15d6e:	57fd                	li	a5,-1
   15d70:	17ce                	slli	a5,a5,0x33
   15d72:	17fd                	addi	a5,a5,-1
   15d74:	8dfd                	and	a1,a1,a5
   15d76:	4405                	li	s0,1
   15d78:	0074f793          	andi	a5,s1,7
   15d7c:	b5c5                	j	15c5c <__subtf3+0x3f8>
   15d7e:	406f04b3          	sub	s1,t5,t1
   15d82:	009f37b3          	sltu	a5,t5,s1
   15d86:	41c58a33          	sub	s4,a1,t3
   15d8a:	40fa0a33          	sub	s4,s4,a5
   15d8e:	033a5793          	srli	a5,s4,0x33
   15d92:	8b85                	andi	a5,a5,1
   15d94:	1c079a63          	bnez	a5,15f68 <__subtf3+0x704>
   15d98:	0144e7b3          	or	a5,s1,s4
   15d9c:	b8079de3          	bnez	a5,15936 <__subtf3+0xd2>
   15da0:	19f9                	addi	s3,s3,-2
   15da2:	0019b913          	seqz	s2,s3
   15da6:	4501                	li	a0,0
   15da8:	4401                	li	s0,0
   15daa:	b5a9                	j	15bf4 <__subtf3+0x390>
   15dac:	67a1                	lui	a5,0x8
   15dae:	17fd                	addi	a5,a5,-1
   15db0:	d0f70ae3          	beq	a4,a5,15ac4 <__subtf3+0x260>
   15db4:	4785                	li	a5,1
   15db6:	17ce                	slli	a5,a5,0x33
   15db8:	4100083b          	negw	a6,a6
   15dbc:	8ddd                	or	a1,a1,a5
   15dbe:	07400793          	li	a5,116
   15dc2:	0f07c263          	blt	a5,a6,15ea6 <__subtf3+0x642>
   15dc6:	03f00793          	li	a5,63
   15dca:	2f07cf63          	blt	a5,a6,160c8 <__subtf3+0x864>
   15dce:	04000793          	li	a5,64
   15dd2:	410787bb          	subw	a5,a5,a6
   15dd6:	00f594b3          	sll	s1,a1,a5
   15dda:	010f5633          	srl	a2,t5,a6
   15dde:	00ff17b3          	sll	a5,t5,a5
   15de2:	8cd1                	or	s1,s1,a2
   15de4:	00f037b3          	snez	a5,a5
   15de8:	0105d833          	srl	a6,a1,a6
   15dec:	8cdd                	or	s1,s1,a5
   15dee:	410e0e33          	sub	t3,t3,a6
   15df2:	a875                	j	15eae <__subtf3+0x64a>
   15df4:	67a1                	lui	a5,0x8
   15df6:	17fd                	addi	a5,a5,-1
   15df8:	84fa                	mv	s1,t5
   15dfa:	e4f41be3          	bne	s0,a5,15c50 <__subtf3+0x3ec>
   15dfe:	01e5e7b3          	or	a5,a1,t5
   15e02:	e0079ce3          	bnez	a5,15c1a <__subtf3+0x3b6>
   15e06:	4501                	li	a0,0
   15e08:	4781                	li	a5,0
   15e0a:	4801                	li	a6,0
   15e0c:	b1c5                	j	15aec <__subtf3+0x288>
   15e0e:	006e64b3          	or	s1,t3,t1
   15e12:	009034b3          	snez	s1,s1
   15e16:	94fa                	add	s1,s1,t5
   15e18:	01e4bf33          	sltu	t5,s1,t5
   15e1c:	95fa                	add	a1,a1,t5
   15e1e:	0335d793          	srli	a5,a1,0x33
   15e22:	8b85                	andi	a5,a5,1
   15e24:	e20786e3          	beqz	a5,15c50 <__subtf3+0x3ec>
   15e28:	67a1                	lui	a5,0x8
   15e2a:	0405                	addi	s0,s0,1
   15e2c:	fff78713          	addi	a4,a5,-1 # 7fff <exit-0x8121>
   15e30:	22e40763          	beq	s0,a4,1605e <__subtf3+0x7fa>
   15e34:	577d                	li	a4,-1
   15e36:	174e                	slli	a4,a4,0x33
   15e38:	177d                	addi	a4,a4,-1
   15e3a:	8f6d                	and	a4,a4,a1
   15e3c:	0014d793          	srli	a5,s1,0x1
   15e40:	8885                	andi	s1,s1,1
   15e42:	8fc5                	or	a5,a5,s1
   15e44:	03f71493          	slli	s1,a4,0x3f
   15e48:	8cdd                	or	s1,s1,a5
   15e4a:	00175593          	srli	a1,a4,0x1
   15e4e:	8b9d                	andi	a5,a5,7
   15e50:	b531                	j	15c5c <__subtf3+0x3f8>
   15e52:	fc15051b          	addiw	a0,a0,-63
   15e56:	04000613          	li	a2,64
   15e5a:	00a5d7b3          	srl	a5,a1,a0
   15e5e:	00c70963          	beq	a4,a2,15e70 <__subtf3+0x60c>
   15e62:	08000713          	li	a4,128
   15e66:	9f15                	subw	a4,a4,a3
   15e68:	00e595b3          	sll	a1,a1,a4
   15e6c:	00ba6a33          	or	s4,s4,a1
   15e70:	01403a33          	snez	s4,s4
   15e74:	00fa67b3          	or	a5,s4,a5
   15e78:	84be                	mv	s1,a5
   15e7a:	4581                	li	a1,0
   15e7c:	be09                	j	1598e <__subtf3+0x12a>
   15e7e:	fc08079b          	addiw	a5,a6,-64
   15e82:	04000713          	li	a4,64
   15e86:	00fe57b3          	srl	a5,t3,a5
   15e8a:	00e80a63          	beq	a6,a4,15e9e <__subtf3+0x63a>
   15e8e:	08000713          	li	a4,128
   15e92:	4107073b          	subw	a4,a4,a6
   15e96:	00ee1733          	sll	a4,t3,a4
   15e9a:	00e36333          	or	t1,t1,a4
   15e9e:	006034b3          	snez	s1,t1
   15ea2:	8cdd                	or	s1,s1,a5
   15ea4:	bc95                	j	15918 <__subtf3+0xb4>
   15ea6:	01e5e4b3          	or	s1,a1,t5
   15eaa:	009034b3          	snez	s1,s1
   15eae:	409304b3          	sub	s1,t1,s1
   15eb2:	00933333          	sltu	t1,t1,s1
   15eb6:	406e05b3          	sub	a1,t3,t1
   15eba:	843a                	mv	s0,a4
   15ebc:	8936                	mv	s2,a3
   15ebe:	b49d                	j	15924 <__subtf3+0xc0>
   15ec0:	01e5e7b3          	or	a5,a1,t5
   15ec4:	24078e63          	beqz	a5,16120 <__subtf3+0x8bc>
   15ec8:	fff84813          	not	a6,a6
   15ecc:	30080963          	beqz	a6,161de <__subtf3+0x97a>
   15ed0:	67a1                	lui	a5,0x8
   15ed2:	17fd                	addi	a5,a5,-1
   15ed4:	c8f711e3          	bne	a4,a5,15b56 <__subtf3+0x2f2>
   15ed8:	006e6333          	or	t1,t3,t1
   15edc:	c40300e3          	beqz	t1,15b1c <__subtf3+0x2b8>
   15ee0:	032e5813          	srli	a6,t3,0x32
   15ee4:	00184813          	xori	a6,a6,1
   15ee8:	060e                	slli	a2,a2,0x3
   15eea:	03de1793          	slli	a5,t3,0x3d
   15eee:	00187813          	andi	a6,a6,1
   15ef2:	820d                	srli	a2,a2,0x3
   15ef4:	00f66533          	or	a0,a2,a5
   15ef8:	0812                	slli	a6,a6,0x4
   15efa:	003e5793          	srli	a5,t3,0x3
   15efe:	b6fd                	j	15aec <__subtf3+0x288>
   15f00:	0325d813          	srli	a6,a1,0x32
   15f04:	00184813          	xori	a6,a6,1
   15f08:	050e                	slli	a0,a0,0x3
   15f0a:	03d59793          	slli	a5,a1,0x3d
   15f0e:	00187813          	andi	a6,a6,1
   15f12:	810d                	srli	a0,a0,0x3
   15f14:	8d5d                	or	a0,a0,a5
   15f16:	0812                	slli	a6,a6,0x4
   15f18:	0035d793          	srli	a5,a1,0x3
   15f1c:	bec1                	j	15aec <__subtf3+0x288>
   15f1e:	04000793          	li	a5,64
   15f22:	410787bb          	subw	a5,a5,a6
   15f26:	00fe14b3          	sll	s1,t3,a5
   15f2a:	01035733          	srl	a4,t1,a6
   15f2e:	00f317b3          	sll	a5,t1,a5
   15f32:	8cd9                	or	s1,s1,a4
   15f34:	00f037b3          	snez	a5,a5
   15f38:	010e5333          	srl	t1,t3,a6
   15f3c:	8cdd                	or	s1,s1,a5
   15f3e:	959a                	add	a1,a1,t1
   15f40:	bdd9                	j	15e16 <__subtf3+0x5b2>
   15f42:	17fd                	addi	a5,a5,-1
   15f44:	22f68263          	beq	a3,a5,16168 <__subtf3+0x904>
   15f48:	006f07b3          	add	a5,t5,t1
   15f4c:	01c58733          	add	a4,a1,t3
   15f50:	01e7bf33          	sltu	t5,a5,t5
   15f54:	977a                	add	a4,a4,t5
   15f56:	8385                	srli	a5,a5,0x1
   15f58:	03f71493          	slli	s1,a4,0x3f
   15f5c:	8cdd                	or	s1,s1,a5
   15f5e:	00175593          	srli	a1,a4,0x1
   15f62:	8b9d                	andi	a5,a5,7
   15f64:	8436                	mv	s0,a3
   15f66:	b9dd                	j	15c5c <__subtf3+0x3f8>
   15f68:	41e304b3          	sub	s1,t1,t5
   15f6c:	40be0a33          	sub	s4,t3,a1
   15f70:	00933333          	sltu	t1,t1,s1
   15f74:	406a0a33          	sub	s4,s4,t1
   15f78:	8936                	mv	s2,a3
   15f7a:	ba75                	j	15936 <__subtf3+0xd2>
   15f7c:	67a1                	lui	a5,0x8
   15f7e:	17fd                	addi	a5,a5,-1
   15f80:	20f70363          	beq	a4,a5,16186 <__subtf3+0x922>
   15f84:	85f2                	mv	a1,t3
   15f86:	849a                	mv	s1,t1
   15f88:	843a                	mv	s0,a4
   15f8a:	8936                	mv	s2,a3
   15f8c:	b1d1                	j	15c50 <__subtf3+0x3ec>
   15f8e:	006f04b3          	add	s1,t5,t1
   15f92:	01e4bf33          	sltu	t5,s1,t5
   15f96:	01c58333          	add	t1,a1,t3
   15f9a:	01e305b3          	add	a1,t1,t5
   15f9e:	b541                	j	15e1e <__subtf3+0x5ba>
   15fa0:	cc090ee3          	beqz	s2,15c7c <__subtf3+0x418>
   15fa4:	b3a9                	j	15cee <__subtf3+0x48a>
   15fa6:	020e8763          	beqz	t4,15fd4 <__subtf3+0x770>
   15faa:	0325d813          	srli	a6,a1,0x32
   15fae:	00184813          	xori	a6,a6,1
   15fb2:	00187813          	andi	a6,a6,1
   15fb6:	0812                	slli	a6,a6,0x4
   15fb8:	02870063          	beq	a4,s0,15fd8 <__subtf3+0x774>
   15fbc:	b2079ae3          	bnez	a5,15af0 <__subtf3+0x28c>
   15fc0:	00351713          	slli	a4,a0,0x3
   15fc4:	03d59793          	slli	a5,a1,0x3d
   15fc8:	830d                	srli	a4,a4,0x3
   15fca:	00e7e533          	or	a0,a5,a4
   15fce:	0035d793          	srli	a5,a1,0x3
   15fd2:	be29                	j	15aec <__subtf3+0x288>
   15fd4:	d2871ce3          	bne	a4,s0,15d0c <__subtf3+0x4a8>
   15fd8:	d20788e3          	beqz	a5,15d08 <__subtf3+0x4a4>
   15fdc:	032e5793          	srli	a5,t3,0x32
   15fe0:	8b85                	andi	a5,a5,1
   15fe2:	e391                	bnez	a5,15fe6 <__subtf3+0x782>
   15fe4:	4841                	li	a6,16
   15fe6:	b00e95e3          	bnez	t4,15af0 <__subtf3+0x28c>
   15fea:	00361793          	slli	a5,a2,0x3
   15fee:	838d                	srli	a5,a5,0x3
   15ff0:	03de1513          	slli	a0,t3,0x3d
   15ff4:	8d5d                	or	a0,a0,a5
   15ff6:	8936                	mv	s2,a3
   15ff8:	003e5793          	srli	a5,t3,0x3
   15ffc:	bcc5                	j	15aec <__subtf3+0x288>
   15ffe:	406f04b3          	sub	s1,t5,t1
   16002:	009f3f33          	sltu	t5,t5,s1
   16006:	41c58333          	sub	t1,a1,t3
   1600a:	41e305b3          	sub	a1,t1,t5
   1600e:	ba19                	j	15924 <__subtf3+0xc0>
   16010:	12078063          	beqz	a5,16130 <__subtf3+0x8cc>
   16014:	4781                	li	a5,0
   16016:	85f2                	mv	a1,t3
   16018:	8f1a                	mv	t5,t1
   1601a:	8936                	mv	s2,a3
   1601c:	84fa                	mv	s1,t5
   1601e:	baa5                	j	15996 <__subtf3+0x132>
   16020:	84fa                	mv	s1,t5
   16022:	c31417e3          	bne	s0,a7,15c50 <__subtf3+0x3ec>
   16026:	bbe1                	j	15dfe <__subtf3+0x59a>
   16028:	4805                	li	a6,1
   1602a:	98090ae3          	beqz	s2,159be <__subtf3+0x15a>
   1602e:	ff863713          	sltiu	a4,a2,-8
   16032:	00174713          	xori	a4,a4,1
   16036:	1702                	slli	a4,a4,0x20
   16038:	9301                	srli	a4,a4,0x20
   1603a:	96ba                	add	a3,a3,a4
   1603c:	b249                	j	159be <__subtf3+0x15a>
   1603e:	00f67713          	andi	a4,a2,15
   16042:	4511                	li	a0,4
   16044:	96a70de3          	beq	a4,a0,159be <__subtf3+0x15a>
   16048:	ffc63713          	sltiu	a4,a2,-4
   1604c:	00174713          	xori	a4,a4,1
   16050:	1702                	slli	a4,a4,0x20
   16052:	9301                	srli	a4,a4,0x20
   16054:	96ba                	add	a3,a3,a4
   16056:	b2a5                	j	159be <__subtf3+0x15a>
   16058:	960913e3          	bnez	s2,159be <__subtf3+0x15a>
   1605c:	bfc9                	j	1602e <__subtf3+0x7ca>
   1605e:	04098e63          	beqz	s3,160ba <__subtf3+0x856>
   16062:	470d                	li	a4,3
   16064:	1ae98063          	beq	s3,a4,16204 <__subtf3+0x9a0>
   16068:	4709                	li	a4,2
   1606a:	4815                	li	a6,5
   1606c:	c0e992e3          	bne	s3,a4,15c70 <__subtf3+0x40c>
   16070:	aa0917e3          	bnez	s2,15b1e <__subtf3+0x2ba>
   16074:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   16078:	55fd                	li	a1,-1
   1607a:	54fd                	li	s1,-1
   1607c:	ba9d                	j	159f2 <__subtf3+0x18e>
   1607e:	03371793          	slli	a5,a4,0x33
   16082:	8fed                	and	a5,a5,a1
   16084:	960695e3          	bnez	a3,159ee <__subtf3+0x18a>
   16088:	960803e3          	beqz	a6,159ee <__subtf3+0x18a>
   1608c:	00286813          	ori	a6,a6,2
   16090:	bab9                	j	159ee <__subtf3+0x18a>
   16092:	01e5ef33          	or	t5,a1,t5
   16096:	a80f03e3          	beqz	t5,15b1c <__subtf3+0x2b8>
   1609a:	0325d813          	srli	a6,a1,0x32
   1609e:	00184813          	xori	a6,a6,1
   160a2:	003ed713          	srli	a4,t4,0x3
   160a6:	03d59793          	slli	a5,a1,0x3d
   160aa:	00187813          	andi	a6,a6,1
   160ae:	8d79                	and	a0,a0,a4
   160b0:	8d5d                	or	a0,a0,a5
   160b2:	0812                	slli	a6,a6,0x4
   160b4:	0035d793          	srli	a5,a1,0x3
   160b8:	bc15                	j	15aec <__subtf3+0x288>
   160ba:	4815                	li	a6,5
   160bc:	b48d                	j	15b1e <__subtf3+0x2ba>
   160be:	01e5e4b3          	or	s1,a1,t5
   160c2:	009034b3          	snez	s1,s1
   160c6:	b4c9                	j	15b88 <__subtf3+0x324>
   160c8:	fc08079b          	addiw	a5,a6,-64
   160cc:	04000613          	li	a2,64
   160d0:	00f5d7b3          	srl	a5,a1,a5
   160d4:	00c80a63          	beq	a6,a2,160e8 <__subtf3+0x884>
   160d8:	08000613          	li	a2,128
   160dc:	4106063b          	subw	a2,a2,a6
   160e0:	00c59633          	sll	a2,a1,a2
   160e4:	00cf6f33          	or	t5,t5,a2
   160e8:	01e034b3          	snez	s1,t5
   160ec:	8cdd                	or	s1,s1,a5
   160ee:	b3c1                	j	15eae <__subtf3+0x64a>
   160f0:	17fd                	addi	a5,a5,-1
   160f2:	0af40863          	beq	s0,a5,161a2 <__subtf3+0x93e>
   160f6:	14f70063          	beq	a4,a5,16236 <__subtf3+0x9d2>
   160fa:	cae9                	beqz	a3,161cc <__subtf3+0x968>
   160fc:	006e6333          	or	t1,t3,t1
   16100:	9e0318e3          	bnez	t1,15af0 <__subtf3+0x28c>
   16104:	bd75                	j	15fc0 <__subtf3+0x75c>
   16106:	41e304b3          	sub	s1,t1,t5
   1610a:	40be0e33          	sub	t3,t3,a1
   1610e:	009337b3          	sltu	a5,t1,s1
   16112:	40fe05b3          	sub	a1,t3,a5
   16116:	843a                	mv	s0,a4
   16118:	8936                	mv	s2,a3
   1611a:	b029                	j	15924 <__subtf3+0xc0>
   1611c:	8936                	mv	s2,a3
   1611e:	bafd                	j	15b1c <__subtf3+0x2b8>
   16120:	67a1                	lui	a5,0x8
   16122:	17fd                	addi	a5,a5,-1
   16124:	0ef70963          	beq	a4,a5,16216 <__subtf3+0x9b2>
   16128:	85f2                	mv	a1,t3
   1612a:	849a                	mv	s1,t1
   1612c:	843a                	mv	s0,a4
   1612e:	b60d                	j	15c50 <__subtf3+0x3ec>
   16130:	19f9                	addi	s3,s3,-2
   16132:	0019b913          	seqz	s2,s3
   16136:	4501                	li	a0,0
   16138:	bc75                	j	15bf4 <__subtf3+0x390>
   1613a:	85f2                	mv	a1,t3
   1613c:	849a                	mv	s1,t1
   1613e:	b881                	j	1598e <__subtf3+0x12a>
   16140:	fc08079b          	addiw	a5,a6,-64
   16144:	04000693          	li	a3,64
   16148:	00f5d7b3          	srl	a5,a1,a5
   1614c:	00d80a63          	beq	a6,a3,16160 <__subtf3+0x8fc>
   16150:	08000693          	li	a3,128
   16154:	410686bb          	subw	a3,a3,a6
   16158:	00d596b3          	sll	a3,a1,a3
   1615c:	00df6f33          	or	t5,t5,a3
   16160:	01e034b3          	snez	s1,t5
   16164:	8cdd                	or	s1,s1,a5
   16166:	b40d                	j	15b88 <__subtf3+0x324>
   16168:	f40989e3          	beqz	s3,160ba <__subtf3+0x856>
   1616c:	478d                	li	a5,3
   1616e:	0ef98263          	beq	s3,a5,16252 <__subtf3+0x9ee>
   16172:	4789                	li	a5,2
   16174:	4815                	li	a6,5
   16176:	b0f993e3          	bne	s3,a5,15c7c <__subtf3+0x418>
   1617a:	9a0912e3          	bnez	s2,15b1e <__subtf3+0x2ba>
   1617e:	8446                	mv	s0,a7
   16180:	55fd                	li	a1,-1
   16182:	54fd                	li	s1,-1
   16184:	b0bd                	j	159f2 <__subtf3+0x18e>
   16186:	006e67b3          	or	a5,t3,t1
   1618a:	c7c5                	beqz	a5,16232 <__subtf3+0x9ce>
   1618c:	032e5813          	srli	a6,t3,0x32
   16190:	00184813          	xori	a6,a6,1
   16194:	00187813          	andi	a6,a6,1
   16198:	0812                	slli	a6,a6,0x4
   1619a:	85f2                	mv	a1,t3
   1619c:	8f1a                	mv	t5,t1
   1619e:	8936                	mv	s2,a3
   161a0:	b461                	j	15c28 <__subtf3+0x3c4>
   161a2:	c2cd                	beqz	a3,16244 <__subtf3+0x9e0>
   161a4:	0325d813          	srli	a6,a1,0x32
   161a8:	00184813          	xori	a6,a6,1
   161ac:	00187813          	andi	a6,a6,1
   161b0:	0812                	slli	a6,a6,0x4
   161b2:	f48715e3          	bne	a4,s0,160fc <__subtf3+0x898>
   161b6:	006e6333          	or	t1,t3,t1
   161ba:	e00303e3          	beqz	t1,15fc0 <__subtf3+0x75c>
   161be:	032e5793          	srli	a5,t3,0x32
   161c2:	8b85                	andi	a5,a5,1
   161c4:	e391                	bnez	a5,161c8 <__subtf3+0x964>
   161c6:	4841                	li	a6,16
   161c8:	920694e3          	bnez	a3,15af0 <__subtf3+0x28c>
   161cc:	00361793          	slli	a5,a2,0x3
   161d0:	838d                	srli	a5,a5,0x3
   161d2:	03de1513          	slli	a0,t3,0x3d
   161d6:	8d5d                	or	a0,a0,a5
   161d8:	003e5793          	srli	a5,t3,0x3
   161dc:	ba01                	j	15aec <__subtf3+0x288>
   161de:	006f04b3          	add	s1,t5,t1
   161e2:	9e2e                	add	t3,t3,a1
   161e4:	0064b7b3          	sltu	a5,s1,t1
   161e8:	00fe05b3          	add	a1,t3,a5
   161ec:	843a                	mv	s0,a4
   161ee:	b905                	j	15e1e <__subtf3+0x5ba>
   161f0:	00e667b3          	or	a5,a2,a4
   161f4:	df95                	beqz	a5,16130 <__subtf3+0x8cc>
   161f6:	8f32                	mv	t5,a2
   161f8:	00767793          	andi	a5,a2,7
   161fc:	85ba                	mv	a1,a4
   161fe:	84fa                	mv	s1,t5
   16200:	f96ff06f          	j	15996 <__subtf3+0x132>
   16204:	4815                	li	a6,5
   16206:	90090ce3          	beqz	s2,15b1e <__subtf3+0x2ba>
   1620a:	54fd                	li	s1,-1
   1620c:	55fd                	li	a1,-1
   1620e:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   16212:	4601                	li	a2,0
   16214:	b4e1                	j	15cdc <__subtf3+0x478>
   16216:	006e67b3          	or	a5,t3,t1
   1621a:	be0786e3          	beqz	a5,15e06 <__subtf3+0x5a2>
   1621e:	032e5813          	srli	a6,t3,0x32
   16222:	00184813          	xori	a6,a6,1
   16226:	00187813          	andi	a6,a6,1
   1622a:	0812                	slli	a6,a6,0x4
   1622c:	85f2                	mv	a1,t3
   1622e:	8f1a                	mv	t5,t1
   16230:	bae5                	j	15c28 <__subtf3+0x3c4>
   16232:	8936                	mv	s2,a3
   16234:	bec9                	j	15e06 <__subtf3+0x5a2>
   16236:	006e6333          	or	t1,t3,t1
   1623a:	f80312e3          	bnez	t1,161be <__subtf3+0x95a>
   1623e:	d80691e3          	bnez	a3,15fc0 <__subtf3+0x75c>
   16242:	b769                	j	161cc <__subtf3+0x968>
   16244:	f88714e3          	bne	a4,s0,161cc <__subtf3+0x968>
   16248:	006e6333          	or	t1,t3,t1
   1624c:	f60319e3          	bnez	t1,161be <__subtf3+0x95a>
   16250:	bfb5                	j	161cc <__subtf3+0x968>
   16252:	e60904e3          	beqz	s2,160ba <__subtf3+0x856>
   16256:	4601                	li	a2,0
   16258:	4815                	li	a6,5
   1625a:	54fd                	li	s1,-1
   1625c:	55fd                	li	a1,-1
   1625e:	8446                	mv	s0,a7
   16260:	bcb5                	j	15cdc <__subtf3+0x478>

0000000000016262 <__fixtfsi>:
   16262:	882a                	mv	a6,a0
   16264:	002027f3          	frrm	a5
   16268:	6611                	lui	a2,0x4
   1626a:	00159793          	slli	a5,a1,0x1
   1626e:	01059713          	slli	a4,a1,0x10
   16272:	93c5                	srli	a5,a5,0x31
   16274:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   16278:	8341                	srli	a4,a4,0x10
   1627a:	91fd                	srli	a1,a1,0x3f
   1627c:	00f6c863          	blt	a3,a5,1628c <__fixtfsi+0x2a>
   16280:	cbad                	beqz	a5,162f2 <__fixtfsi+0x90>
   16282:	4501                	li	a0,0
   16284:	4685                	li	a3,1
   16286:	0016a073          	csrs	fflags,a3
   1628a:	8082                	ret
   1628c:	01d60693          	addi	a3,a2,29
   16290:	02f6d563          	bge	a3,a5,162ba <__fixtfsi+0x58>
   16294:	800006b7          	lui	a3,0x80000
   16298:	fff6c693          	not	a3,a3
   1629c:	00b6853b          	addw	a0,a3,a1
   162a0:	cdb1                	beqz	a1,162fc <__fixtfsi+0x9a>
   162a2:	0679                	addi	a2,a2,30
   162a4:	46c1                	li	a3,16
   162a6:	fec790e3          	bne	a5,a2,16286 <__fixtfsi+0x24>
   162aa:	01175793          	srli	a5,a4,0x11
   162ae:	ffe1                	bnez	a5,16286 <__fixtfsi+0x24>
   162b0:	173e                	slli	a4,a4,0x2f
   162b2:	01076733          	or	a4,a4,a6
   162b6:	eb15                	bnez	a4,162ea <__fixtfsi+0x88>
   162b8:	8082                	ret
   162ba:	4685                	li	a3,1
   162bc:	16c2                	slli	a3,a3,0x30
   162be:	8f55                	or	a4,a4,a3
   162c0:	6611                	lui	a2,0x4
   162c2:	76f1                	lui	a3,0xffffc
   162c4:	26c5                	addiw	a3,a3,17
   162c6:	02f6061b          	addiw	a2,a2,47
   162ca:	9ebd                	addw	a3,a3,a5
   162cc:	40f607bb          	subw	a5,a2,a5
   162d0:	00d716b3          	sll	a3,a4,a3
   162d4:	00f75733          	srl	a4,a4,a5
   162d8:	8ec9                	or	a3,a3,a0
   162da:	0007079b          	sext.w	a5,a4
   162de:	c199                	beqz	a1,162e4 <__fixtfsi+0x82>
   162e0:	40f007bb          	negw	a5,a5
   162e4:	0007851b          	sext.w	a0,a5
   162e8:	ca89                	beqz	a3,162fa <__fixtfsi+0x98>
   162ea:	4685                	li	a3,1
   162ec:	0016a073          	csrs	fflags,a3
   162f0:	8082                	ret
   162f2:	8f49                	or	a4,a4,a0
   162f4:	4501                	li	a0,0
   162f6:	fb75                	bnez	a4,162ea <__fixtfsi+0x88>
   162f8:	8082                	ret
   162fa:	8082                	ret
   162fc:	46c1                	li	a3,16
   162fe:	b761                	j	16286 <__fixtfsi+0x24>

0000000000016300 <__fixunstfsi>:
   16300:	002027f3          	frrm	a5
   16304:	6611                	lui	a2,0x4
   16306:	00159793          	slli	a5,a1,0x1
   1630a:	01059713          	slli	a4,a1,0x10
   1630e:	93c5                	srli	a5,a5,0x31
   16310:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   16314:	8341                	srli	a4,a4,0x10
   16316:	91fd                	srli	a1,a1,0x3f
   16318:	00f6c863          	blt	a3,a5,16328 <__fixunstfsi+0x28>
   1631c:	c395                	beqz	a5,16340 <__fixunstfsi+0x40>
   1631e:	4501                	li	a0,0
   16320:	4785                	li	a5,1
   16322:	0017a073          	csrs	fflags,a5
   16326:	8082                	ret
   16328:	0015b693          	seqz	a3,a1
   1632c:	96b2                	add	a3,a3,a2
   1632e:	06f9                	addi	a3,a3,30
   16330:	00d7cb63          	blt	a5,a3,16346 <__fixunstfsi+0x46>
   16334:	fff5851b          	addiw	a0,a1,-1
   16338:	47c1                	li	a5,16
   1633a:	0017a073          	csrs	fflags,a5
   1633e:	8082                	ret
   16340:	8d59                	or	a0,a0,a4
   16342:	fd71                	bnez	a0,1631e <__fixunstfsi+0x1e>
   16344:	8082                	ret
   16346:	e585                	bnez	a1,1636e <__fixunstfsi+0x6e>
   16348:	4685                	li	a3,1
   1634a:	16c2                	slli	a3,a3,0x30
   1634c:	8f55                	or	a4,a4,a3
   1634e:	76f1                	lui	a3,0xffffc
   16350:	26c5                	addiw	a3,a3,17
   16352:	6611                	lui	a2,0x4
   16354:	9ebd                	addw	a3,a3,a5
   16356:	02f6061b          	addiw	a2,a2,47
   1635a:	9e1d                	subw	a2,a2,a5
   1635c:	00d717b3          	sll	a5,a4,a3
   16360:	8fc9                	or	a5,a5,a0
   16362:	00c75733          	srl	a4,a4,a2
   16366:	0007051b          	sext.w	a0,a4
   1636a:	e789                	bnez	a5,16374 <__fixunstfsi+0x74>
   1636c:	8082                	ret
   1636e:	4501                	li	a0,0
   16370:	47c1                	li	a5,16
   16372:	bf45                	j	16322 <__fixunstfsi+0x22>
   16374:	4785                	li	a5,1
   16376:	b775                	j	16322 <__fixunstfsi+0x22>

0000000000016378 <__floatsitf>:
   16378:	1101                	addi	sp,sp,-32
   1637a:	ec06                	sd	ra,24(sp)
   1637c:	e822                	sd	s0,16(sp)
   1637e:	e426                	sd	s1,8(sp)
   16380:	c531                	beqz	a0,163cc <__floatsitf+0x54>
   16382:	0005079b          	sext.w	a5,a0
   16386:	01f5549b          	srliw	s1,a0,0x1f
   1638a:	04054563          	bltz	a0,163d4 <__floatsitf+0x5c>
   1638e:	02079413          	slli	s0,a5,0x20
   16392:	9001                	srli	s0,s0,0x20
   16394:	8522                	mv	a0,s0
   16396:	17c000ef          	jal	ra,16512 <__clzdi2>
   1639a:	6711                	lui	a4,0x4
   1639c:	ff15079b          	addiw	a5,a0,-15
   163a0:	03e7071b          	addiw	a4,a4,62
   163a4:	00f417b3          	sll	a5,s0,a5
   163a8:	9f09                	subw	a4,a4,a0
   163aa:	07c2                	slli	a5,a5,0x10
   163ac:	1746                	slli	a4,a4,0x31
   163ae:	83c1                	srli	a5,a5,0x10
   163b0:	9345                	srli	a4,a4,0x31
   163b2:	60e2                	ld	ra,24(sp)
   163b4:	6442                	ld	s0,16(sp)
   163b6:	00f49593          	slli	a1,s1,0xf
   163ba:	07c2                	slli	a5,a5,0x10
   163bc:	8dd9                	or	a1,a1,a4
   163be:	15c2                	slli	a1,a1,0x30
   163c0:	83c1                	srli	a5,a5,0x10
   163c2:	64a2                	ld	s1,8(sp)
   163c4:	4501                	li	a0,0
   163c6:	8ddd                	or	a1,a1,a5
   163c8:	6105                	addi	sp,sp,32
   163ca:	8082                	ret
   163cc:	4481                	li	s1,0
   163ce:	4701                	li	a4,0
   163d0:	4781                	li	a5,0
   163d2:	b7c5                	j	163b2 <__floatsitf+0x3a>
   163d4:	40f007bb          	negw	a5,a5
   163d8:	bf5d                	j	1638e <__floatsitf+0x16>

00000000000163da <__floatunsitf>:
   163da:	cd1d                	beqz	a0,16418 <__floatunsitf+0x3e>
   163dc:	1141                	addi	sp,sp,-16
   163de:	e022                	sd	s0,0(sp)
   163e0:	02051413          	slli	s0,a0,0x20
   163e4:	9001                	srli	s0,s0,0x20
   163e6:	8522                	mv	a0,s0
   163e8:	e406                	sd	ra,8(sp)
   163ea:	128000ef          	jal	ra,16512 <__clzdi2>
   163ee:	ff15079b          	addiw	a5,a0,-15
   163f2:	6591                	lui	a1,0x4
   163f4:	00f417b3          	sll	a5,s0,a5
   163f8:	03e5859b          	addiw	a1,a1,62
   163fc:	9d89                	subw	a1,a1,a0
   163fe:	07c2                	slli	a5,a5,0x10
   16400:	60a2                	ld	ra,8(sp)
   16402:	6402                	ld	s0,0(sp)
   16404:	15c6                	slli	a1,a1,0x31
   16406:	83c1                	srli	a5,a5,0x10
   16408:	91c5                	srli	a1,a1,0x31
   1640a:	07c2                	slli	a5,a5,0x10
   1640c:	15c2                	slli	a1,a1,0x30
   1640e:	83c1                	srli	a5,a5,0x10
   16410:	4501                	li	a0,0
   16412:	8ddd                	or	a1,a1,a5
   16414:	0141                	addi	sp,sp,16
   16416:	8082                	ret
   16418:	4781                	li	a5,0
   1641a:	4581                	li	a1,0
   1641c:	07c2                	slli	a5,a5,0x10
   1641e:	83c1                	srli	a5,a5,0x10
   16420:	15c2                	slli	a1,a1,0x30
   16422:	4501                	li	a0,0
   16424:	8ddd                	or	a1,a1,a5
   16426:	8082                	ret

0000000000016428 <__extenddftf2>:
   16428:	1101                	addi	sp,sp,-32
   1642a:	e2050753          	fmv.x.d	a4,fa0
   1642e:	ec06                	sd	ra,24(sp)
   16430:	e822                	sd	s0,16(sp)
   16432:	e426                	sd	s1,8(sp)
   16434:	002027f3          	frrm	a5
   16438:	03475793          	srli	a5,a4,0x34
   1643c:	7ff7f793          	andi	a5,a5,2047
   16440:	567d                	li	a2,-1
   16442:	00178693          	addi	a3,a5,1
   16446:	00c65513          	srli	a0,a2,0xc
   1644a:	7fe6f693          	andi	a3,a3,2046
   1644e:	00e57433          	and	s0,a0,a4
   16452:	03f75493          	srli	s1,a4,0x3f
   16456:	c695                	beqz	a3,16482 <__extenddftf2+0x5a>
   16458:	6711                	lui	a4,0x4
   1645a:	c0070713          	addi	a4,a4,-1024 # 3c00 <exit-0xc520>
   1645e:	97ba                	add	a5,a5,a4
   16460:	17c6                	slli	a5,a5,0x31
   16462:	00445593          	srli	a1,s0,0x4
   16466:	93c5                	srli	a5,a5,0x31
   16468:	1472                	slli	s0,s0,0x3c
   1646a:	17c6                	slli	a5,a5,0x31
   1646c:	8385                	srli	a5,a5,0x1
   1646e:	03f49713          	slli	a4,s1,0x3f
   16472:	8ddd                	or	a1,a1,a5
   16474:	8522                	mv	a0,s0
   16476:	8dd9                	or	a1,a1,a4
   16478:	60e2                	ld	ra,24(sp)
   1647a:	6442                	ld	s0,16(sp)
   1647c:	64a2                	ld	s1,8(sp)
   1647e:	6105                	addi	sp,sp,32
   16480:	8082                	ret
   16482:	eb9d                	bnez	a5,164b8 <__extenddftf2+0x90>
   16484:	c835                	beqz	s0,164f8 <__extenddftf2+0xd0>
   16486:	8522                	mv	a0,s0
   16488:	08a000ef          	jal	ra,16512 <__clzdi2>
   1648c:	0005071b          	sext.w	a4,a0
   16490:	47b9                	li	a5,14
   16492:	06e7ca63          	blt	a5,a4,16506 <__extenddftf2+0xde>
   16496:	45bd                	li	a1,15
   16498:	9d89                	subw	a1,a1,a0
   1649a:	0315079b          	addiw	a5,a0,49
   1649e:	00b455b3          	srl	a1,s0,a1
   164a2:	00f41433          	sll	s0,s0,a5
   164a6:	6791                	lui	a5,0x4
   164a8:	c0c7879b          	addiw	a5,a5,-1012
   164ac:	9f89                	subw	a5,a5,a0
   164ae:	05c2                	slli	a1,a1,0x10
   164b0:	17c6                	slli	a5,a5,0x31
   164b2:	81c1                	srli	a1,a1,0x10
   164b4:	93c5                	srli	a5,a5,0x31
   164b6:	bf55                	j	1646a <__extenddftf2+0x42>
   164b8:	c039                	beqz	s0,164fe <__extenddftf2+0xd6>
   164ba:	4705                	li	a4,1
   164bc:	173e                	slli	a4,a4,0x2f
   164be:	00445593          	srli	a1,s0,0x4
   164c2:	8dd9                	or	a1,a1,a4
   164c4:	03345793          	srli	a5,s0,0x33
   164c8:	8241                	srli	a2,a2,0x10
   164ca:	07fff6b7          	lui	a3,0x7fff
   164ce:	1692                	slli	a3,a3,0x24
   164d0:	0017c793          	xori	a5,a5,1
   164d4:	8df1                	and	a1,a1,a2
   164d6:	8dd5                	or	a1,a1,a3
   164d8:	8b85                	andi	a5,a5,1
   164da:	03f49713          	slli	a4,s1,0x3f
   164de:	0047969b          	slliw	a3,a5,0x4
   164e2:	03c41513          	slli	a0,s0,0x3c
   164e6:	8dd9                	or	a1,a1,a4
   164e8:	dbc1                	beqz	a5,16478 <__extenddftf2+0x50>
   164ea:	0016a073          	csrs	fflags,a3
   164ee:	60e2                	ld	ra,24(sp)
   164f0:	6442                	ld	s0,16(sp)
   164f2:	64a2                	ld	s1,8(sp)
   164f4:	6105                	addi	sp,sp,32
   164f6:	8082                	ret
   164f8:	4781                	li	a5,0
   164fa:	4581                	li	a1,0
   164fc:	b7bd                	j	1646a <__extenddftf2+0x42>
   164fe:	67a1                	lui	a5,0x8
   16500:	17fd                	addi	a5,a5,-1
   16502:	4581                	li	a1,0
   16504:	b79d                	j	1646a <__extenddftf2+0x42>
   16506:	ff15059b          	addiw	a1,a0,-15
   1650a:	00b415b3          	sll	a1,s0,a1
   1650e:	4401                	li	s0,0
   16510:	bf59                	j	164a6 <__extenddftf2+0x7e>

0000000000016512 <__clzdi2>:
   16512:	03800793          	li	a5,56
   16516:	00f55733          	srl	a4,a0,a5
   1651a:	0ff77693          	zext.b	a3,a4
   1651e:	ee99                	bnez	a3,1653c <__clzdi2+0x2a>
   16520:	17e1                	addi	a5,a5,-8
   16522:	fbf5                	bnez	a5,16516 <__clzdi2+0x4>
   16524:	00003797          	auipc	a5,0x3
   16528:	d2c7b783          	ld	a5,-724(a5) # 19250 <_GLOBAL_OFFSET_TABLE_+0x58>
   1652c:	97aa                	add	a5,a5,a0
   1652e:	0007c503          	lbu	a0,0(a5)
   16532:	04000693          	li	a3,64
   16536:	40a6853b          	subw	a0,a3,a0
   1653a:	8082                	ret
   1653c:	04000693          	li	a3,64
   16540:	8e9d                	sub	a3,a3,a5
   16542:	853a                	mv	a0,a4
   16544:	00003797          	auipc	a5,0x3
   16548:	d0c7b783          	ld	a5,-756(a5) # 19250 <_GLOBAL_OFFSET_TABLE_+0x58>
   1654c:	97aa                	add	a5,a5,a0
   1654e:	0007c503          	lbu	a0,0(a5)
   16552:	40a6853b          	subw	a0,a3,a0
   16556:	8082                	ret
