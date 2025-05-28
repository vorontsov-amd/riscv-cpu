
fib:     file format elf32-littleriscv


Disassembly of section .text:

00010094 <main>:
   10094:	ff010113          	addi	x2,x2,-16
   10098:	00112623          	sw	x1,12(x2)
   1009c:	00812423          	sw	x8,8(x2)
   100a0:	01010413          	addi	x8,x2,16
   100a4:	00700513          	addi	x10,x0,7
   100a8:	01c000ef          	jal	x1,100c4 <fibonacci_recursive>
   100ac:	00050793          	addi	x15,x10,0
   100b0:	00078513          	addi	x10,x15,0
   100b4:	00c12083          	lw	x1,12(x2)
   100b8:	00812403          	lw	x8,8(x2)
   100bc:	01010113          	addi	x2,x2,16
   100c0:	00008067          	jalr	x0,0(x1)

000100c4 <fibonacci_recursive>:
   100c4:	fe010113          	addi	x2,x2,-32
   100c8:	00112e23          	sw	x1,28(x2)
   100cc:	00812c23          	sw	x8,24(x2)
   100d0:	00912a23          	sw	x9,20(x2)
   100d4:	02010413          	addi	x8,x2,32
   100d8:	fea42623          	sw	x10,-20(x8)
   100dc:	fec42703          	lw	x14,-20(x8)
   100e0:	00100793          	addi	x15,x0,1
   100e4:	00e7c663          	blt	x15,x14,100f0 <fibonacci_recursive+0x2c>
   100e8:	00100793          	addi	x15,x0,1
   100ec:	0300006f          	jal	x0,1011c <fibonacci_recursive+0x58>
   100f0:	fec42783          	lw	x15,-20(x8)
   100f4:	fff78793          	addi	x15,x15,-1
   100f8:	00078513          	addi	x10,x15,0
   100fc:	fc9ff0ef          	jal	x1,100c4 <fibonacci_recursive>
   10100:	00050493          	addi	x9,x10,0
   10104:	fec42783          	lw	x15,-20(x8)
   10108:	ffe78793          	addi	x15,x15,-2
   1010c:	00078513          	addi	x10,x15,0
   10110:	fb5ff0ef          	jal	x1,100c4 <fibonacci_recursive>
   10114:	00050793          	addi	x15,x10,0
   10118:	00f487b3          	add	x15,x9,x15
   1011c:	00078513          	addi	x10,x15,0
   10120:	01c12083          	lw	x1,28(x2)
   10124:	01812403          	lw	x8,24(x2)
   10128:	01412483          	lw	x9,20(x2)
   1012c:	02010113          	addi	x2,x2,32
   10130:	00000713          	addi	x14,x0,0
   10134:	00000793          	addi	x15,x0,0
   10138:	00008067          	jalr	x0,0(x1)
