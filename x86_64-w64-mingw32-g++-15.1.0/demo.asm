
x86_64-w64-mingw32-g++-15.1.0/demo.o:     file format pe-x86-64


Disassembly of section .text:

0000000000000000 <bar2(double __vector(4), double __vector(4))>:
   0:	c5 fd 28 02          	vmovapd ymm0,YMMWORD PTR [rdx]
   4:	c5 fd 59 01          	vmulpd ymm0,ymm0,YMMWORD PTR [rcx]
   8:	c5 f8 77             	vzeroupper
   b:	c3                   	ret
   c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000000010 <foo2(double, double)>:
  10:	48 83 ec 68          	sub    rsp,0x68
  14:	c5 fb 58 d1          	vaddsd xmm2,xmm0,xmm1
  18:	c5 fb 5c c1          	vsubsd xmm0,xmm0,xmm1
  1c:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
  21:	48 8d 4c 24 40       	lea    rcx,[rsp+0x40]
  26:	c4 e2 7d 19 ca       	vbroadcastsd ymm1,xmm2
  2b:	c4 e2 7d 19 c0       	vbroadcastsd ymm0,xmm0
  30:	c5 fd 29 4c 24 40    	vmovapd YMMWORD PTR [rsp+0x40],ymm1
  36:	c5 fd 29 44 24 20    	vmovapd YMMWORD PTR [rsp+0x20],ymm0
  3c:	c5 f8 77             	vzeroupper
  3f:	e8 bc ff ff ff       	call   0 <bar2(double __vector(4), double __vector(4))>
  44:	48 83 c4 68          	add    rsp,0x68
  48:	c3                   	ret
  49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000000050 <caller1(double, double)>:
  50:	c5 fb 58 05 00 00 00 	vaddsd xmm0,xmm0,QWORD PTR [rip+0x0]        # 58 <caller1(double, double)+0x8>
  57:	00 
  58:	eb b6                	jmp    10 <foo2(double, double)>
  5a:	90                   	nop
  5b:	90                   	nop
  5c:	90                   	nop
  5d:	90                   	nop
  5e:	90                   	nop
  5f:	90                   	nop

Disassembly of section .text.startup:

0000000000000000 <main>:
   0:	48 83 ec 28          	sub    rsp,0x28
   4:	e8 00 00 00 00       	call   9 <main+0x9>
   9:	c5 fb 10 0d 08 00 00 	vmovsd xmm1,QWORD PTR [rip+0x8]        # 19 <main+0x19>
  10:	00 
  11:	c5 fb 10 05 10 00 00 	vmovsd xmm0,QWORD PTR [rip+0x10]        # 29 <main+0x29>
  18:	00 
  19:	e8 50 00 00 00       	call   6e <caller1(double, double)+0x1e>
  1e:	c5 fb 2c c0          	vcvttsd2si eax,xmm0
  22:	48 83 c4 28          	add    rsp,0x28
  26:	c3                   	ret
  27:	90                   	nop
  28:	90                   	nop
  29:	90                   	nop
  2a:	90                   	nop
  2b:	90                   	nop
  2c:	90                   	nop
  2d:	90                   	nop
  2e:	90                   	nop
  2f:	90                   	nop
