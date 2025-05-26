
fib:     file format elf32-littleriscv


Disassembly of section .text:

00010094 <fibonacci_recursive>:
   10094:	fe010113          	addi	x2,x2,-32
   10098:	00112e23          	sw	x1,28(x2)
   1009c:	00812c23          	sw	x8,24(x2)
   100a0:	00912a23          	sw	x9,20(x2)
   100a4:	02010413          	addi	x8,x2,32
   100a8:	fea42623          	sw	x10,-20(x8)
   100ac:	fec42703          	lw	x14,-20(x8)
   100b0:	00100793          	addi	x15,x0,1
   100b4:	00e7c663          	blt	x15,x14,100c0 <fibonacci_recursive+0x2c>
   100b8:	00100793          	addi	x15,x0,1
   100bc:	0300006f          	jal	x0,100ec <fibonacci_recursive+0x58>
   100c0:	fec42783          	lw	x15,-20(x8)
   100c4:	fff78793          	addi	x15,x15,-1
   100c8:	00078513          	addi	x10,x15,0
   100cc:	fc9ff0ef          	jal	x1,10094 <fibonacci_recursive>
   100d0:	00050493          	addi	x9,x10,0
   100d4:	fec42783          	lw	x15,-20(x8)
   100d8:	ffe78793          	addi	x15,x15,-2
   100dc:	00078513          	addi	x10,x15,0
   100e0:	fb5ff0ef          	jal	x1,10094 <fibonacci_recursive>
   100e4:	00050793          	addi	x15,x10,0
   100e8:	00f487b3          	add	x15,x9,x15
   100ec:	00078513          	addi	x10,x15,0
   100f0:	01c12083          	lw	x1,28(x2)
   100f4:	01812403          	lw	x8,24(x2)
   100f8:	01412483          	lw	x9,20(x2)
   100fc:	02010113          	addi	x2,x2,32
   10100:	00000713          	addi	x14,x0,0
   10104:	00000793          	addi	x15,x0,0
   10108:	00008067          	jalr	x0,0(x1)

0001010c <main>:
   1010c:	ff010113          	addi	x2,x2,-16
   10110:	00112623          	sw	x1,12(x2)
   10114:	00812423          	sw	x8,8(x2)
   10118:	01010413          	addi	x8,x2,16
   1011c:	00700513          	addi	x10,x0,7
   10120:	f75ff0ef          	jal	x1,10094 <fibonacci_recursive>
   10124:	00050793          	addi	x15,x10,0
   10128:	00078513          	addi	x10,x15,0
   1012c:	00c12083          	lw	x1,12(x2)
   10130:	00812403          	lw	x8,8(x2)
   10134:	01010113          	addi	x2,x2,16
   10138:	00008067          	jalr	x0,0(x1)
