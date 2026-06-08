
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00004117          	auipc	sp,0x4
    80000004:	23813103          	ld	sp,568(sp) # 80004238 <_GLOBAL_OFFSET_TABLE_+0x8>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	1d0010ef          	jal	ra,800011ec <start>

0000000080000020 <spin>:
    80000020:	0000006f          	j	80000020 <spin>
	...

0000000080001000 <int_handler>:
.globl int_handler
.globl int_dispatch

int_handler:
    #save context
    call int_dispatch
    80001000:	014000ef          	jal	ra,80001014 <int_dispatch>
    csrr t0, sepc
    80001004:	141022f3          	csrr	t0,sepc
    addi t0, t0, 4
    80001008:	00428293          	addi	t0,t0,4
    csrw sepc, t0
    8000100c:	14129073          	csrw	sepc,t0
    #load context
    80001010:	10200073          	sret

0000000080001014 <int_dispatch>:
#include "../lib/hw.h"

void int_dispatch() {
    80001014:	ff010113          	addi	sp,sp,-16
    80001018:	00813423          	sd	s0,8(sp)
    8000101c:	01010413          	addi	s0,sp,16
    asm volatile("addi sp, sp, -8");
    80001020:	ff810113          	addi	sp,sp,-8
    asm volatile("sd ra, (sp)");
    80001024:	00113023          	sd	ra,0(sp)
    int a;
    asm volatile("mv %0, a0" : "=r" (a));
    80001028:	00050793          	mv	a5,a0
    8000102c:	0007879b          	sext.w	a5,a5
    switch (a) {
    80001030:	00100713          	li	a4,1
    80001034:	00e78c63          	beq	a5,a4,8000104c <int_dispatch+0x38>
        case 0x1:
            asm volatile("mv a0, a1");
            asm volatile("call sys_mem_alloc");
            break;
    }
    asm volatile("ld ra, (sp)");
    80001038:	00013083          	ld	ra,0(sp)
    asm volatile("addi sp, sp, 8");
    8000103c:	00810113          	addi	sp,sp,8
    80001040:	00813403          	ld	s0,8(sp)
    80001044:	01010113          	addi	sp,sp,16
    80001048:	00008067          	ret
            asm volatile("mv a0, a1");
    8000104c:	00058513          	mv	a0,a1
            asm volatile("call sys_mem_alloc");
    80001050:	00000097          	auipc	ra,0x0
    80001054:	044080e7          	jalr	68(ra) # 80001094 <sys_mem_alloc>
            break;
    80001058:	fe1ff06f          	j	80001038 <int_dispatch+0x24>

000000008000105c <init_fm>:
#include "../h/syscall_kernel.h"
#include "../lib/console.h"

void* fm_head = 0;

void init_fm() {
    8000105c:	ff010113          	addi	sp,sp,-16
    80001060:	00813423          	sd	s0,8(sp)
    80001064:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    80001068:	00003797          	auipc	a5,0x3
    8000106c:	1c07b783          	ld	a5,448(a5) # 80004228 <HEAP_START_ADDR>
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    80001070:	00003717          	auipc	a4,0x3
    80001074:	1b073703          	ld	a4,432(a4) # 80004220 <HEAP_END_ADDR>
    80001078:	40f70733          	sub	a4,a4,a5
    8000107c:	00e7b023          	sd	a4,0(a5)
    fm_head = fm;
    80001080:	00003717          	auipc	a4,0x3
    80001084:	1cf73823          	sd	a5,464(a4) # 80004250 <fm_head>
}
    80001088:	00813403          	ld	s0,8(sp)
    8000108c:	01010113          	addi	sp,sp,16
    80001090:	00008067          	ret

0000000080001094 <sys_mem_alloc>:

void* sys_mem_alloc(size_t size) {
    80001094:	ff010113          	addi	sp,sp,-16
    80001098:	00813423          	sd	s0,8(sp)
    8000109c:	01010413          	addi	s0,sp,16
    size_t bsize = size*MEM_BLOCK_SIZE;
    800010a0:	00651613          	slli	a2,a0,0x6
    FreeMem* fm = (FreeMem*)fm_head;
    800010a4:	00003797          	auipc	a5,0x3
    800010a8:	1ac7b783          	ld	a5,428(a5) # 80004250 <fm_head>
    FreeMem* fm_prev = 0;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    800010ac:	00003597          	auipc	a1,0x3
    800010b0:	1745b583          	ld	a1,372(a1) # 80004220 <HEAP_END_ADDR>
    800010b4:	00003717          	auipc	a4,0x3
    800010b8:	17473703          	ld	a4,372(a4) # 80004228 <HEAP_START_ADDR>
    800010bc:	40e585b3          	sub	a1,a1,a4
    800010c0:	00158593          	addi	a1,a1,1
    FreeMem* best_fit = 0;
    FreeMem* bf_prev = 0;
    800010c4:	00000893          	li	a7,0
    FreeMem* best_fit = 0;
    800010c8:	00000513          	li	a0,0
    FreeMem* fm_prev = 0;
    800010cc:	00000813          	li	a6,0
    while (fm) {
    800010d0:	00c0006f          	j	800010dc <sys_mem_alloc+0x48>
        if (fm->size - bsize < diff && fm->size >= bsize) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    800010d4:	00078813          	mv	a6,a5
        fm = fm->next;
    800010d8:	0087b783          	ld	a5,8(a5)
    while (fm) {
    800010dc:	02078263          	beqz	a5,80001100 <sys_mem_alloc+0x6c>
        if (fm->size - bsize < diff && fm->size >= bsize) {
    800010e0:	0007b703          	ld	a4,0(a5)
    800010e4:	40c706b3          	sub	a3,a4,a2
    800010e8:	feb6f6e3          	bgeu	a3,a1,800010d4 <sys_mem_alloc+0x40>
    800010ec:	fec764e3          	bltu	a4,a2,800010d4 <sys_mem_alloc+0x40>
            bf_prev = fm_prev;
    800010f0:	00080893          	mv	a7,a6
            best_fit = fm;
    800010f4:	00078513          	mv	a0,a5
            diff = fm->size - bsize;
    800010f8:	00068593          	mv	a1,a3
    800010fc:	fd9ff06f          	j	800010d4 <sys_mem_alloc+0x40>
    }

    if (!best_fit) return 0;
    80001100:	00050c63          	beqz	a0,80001118 <sys_mem_alloc+0x84>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    80001104:	00f00793          	li	a5,15
    80001108:	02b7e663          	bltu	a5,a1,80001134 <sys_mem_alloc+0xa0>
        if (bf_prev) bf_prev->next = best_fit->next;
    8000110c:	00088c63          	beqz	a7,80001124 <sys_mem_alloc+0x90>
    80001110:	00853783          	ld	a5,8(a0) # 1008 <_entry-0x7fffeff8>
    80001114:	00f8b423          	sd	a5,8(a7)
        remainder->next = best_fit->next;
        if (bf_prev) bf_prev->next = remainder;
        else fm_head = remainder;
    }
    return alloc;
    80001118:	00813403          	ld	s0,8(sp)
    8000111c:	01010113          	addi	sp,sp,16
    80001120:	00008067          	ret
        else fm_head = best_fit->next;
    80001124:	00853783          	ld	a5,8(a0)
    80001128:	00003717          	auipc	a4,0x3
    8000112c:	12f73423          	sd	a5,296(a4) # 80004250 <fm_head>
    80001130:	fe9ff06f          	j	80001118 <sys_mem_alloc+0x84>
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    80001134:	00c50633          	add	a2,a0,a2
        remainder->size = diff;
    80001138:	00b63023          	sd	a1,0(a2)
        remainder->next = best_fit->next;
    8000113c:	00853783          	ld	a5,8(a0)
    80001140:	00f63423          	sd	a5,8(a2)
        if (bf_prev) bf_prev->next = remainder;
    80001144:	00088663          	beqz	a7,80001150 <sys_mem_alloc+0xbc>
    80001148:	00c8b423          	sd	a2,8(a7)
    8000114c:	fcdff06f          	j	80001118 <sys_mem_alloc+0x84>
        else fm_head = remainder;
    80001150:	00003797          	auipc	a5,0x3
    80001154:	10c7b023          	sd	a2,256(a5) # 80004250 <fm_head>
    80001158:	fc1ff06f          	j	80001118 <sys_mem_alloc+0x84>

000000008000115c <main>:
#include "../lib/hw.h"
#include "../lib/console.h"
#include "../h/syscall_kernel.h"

void main() {
    8000115c:	ff010113          	addi	sp,sp,-16
    80001160:	00113423          	sd	ra,8(sp)
    80001164:	00813023          	sd	s0,0(sp)
    80001168:	01010413          	addi	s0,sp,16
    init_fm();
    8000116c:	00000097          	auipc	ra,0x0
    80001170:	ef0080e7          	jalr	-272(ra) # 8000105c <init_fm>

    asm volatile("la t0, int_handler");
    80001174:	00000297          	auipc	t0,0x0
    80001178:	e8c28293          	addi	t0,t0,-372 # 80001000 <int_handler>
    asm volatile("csrw stvec, t0");
    8000117c:	10529073          	csrw	stvec,t0
    asm volatile("addi a0, zero, 0x1");
    80001180:	00100513          	li	a0,1
    asm volatile("addi a1, zero, 2");
    80001184:	00200593          	li	a1,2
    asm volatile("ecall");
    80001188:	00000073          	ecall
    void* r;
    asm volatile("mv %0, a0": "=r" (r));
    8000118c:	00050793          	mv	a5,a0
    __putc((r == HEAP_START_ADDR)+48);
    80001190:	00003717          	auipc	a4,0x3
    80001194:	09873703          	ld	a4,152(a4) # 80004228 <HEAP_START_ADDR>
    80001198:	04f70263          	beq	a4,a5,800011dc <main+0x80>
    8000119c:	03000513          	li	a0,48
    800011a0:	00002097          	auipc	ra,0x2
    800011a4:	10c080e7          	jalr	268(ra) # 800032ac <__putc>
    __putc((fm_head == (void*)((size_t)HEAP_START_ADDR+2*MEM_BLOCK_SIZE))+48);
    800011a8:	00003797          	auipc	a5,0x3
    800011ac:	0807b783          	ld	a5,128(a5) # 80004228 <HEAP_START_ADDR>
    800011b0:	08078793          	addi	a5,a5,128
    800011b4:	00003717          	auipc	a4,0x3
    800011b8:	09c73703          	ld	a4,156(a4) # 80004250 <fm_head>
    800011bc:	02e78463          	beq	a5,a4,800011e4 <main+0x88>
    800011c0:	03000513          	li	a0,48
    800011c4:	00002097          	auipc	ra,0x2
    800011c8:	0e8080e7          	jalr	232(ra) # 800032ac <__putc>
    800011cc:	00813083          	ld	ra,8(sp)
    800011d0:	00013403          	ld	s0,0(sp)
    800011d4:	01010113          	addi	sp,sp,16
    800011d8:	00008067          	ret
    __putc((r == HEAP_START_ADDR)+48);
    800011dc:	03100513          	li	a0,49
    800011e0:	fc1ff06f          	j	800011a0 <main+0x44>
    __putc((fm_head == (void*)((size_t)HEAP_START_ADDR+2*MEM_BLOCK_SIZE))+48);
    800011e4:	03100513          	li	a0,49
    800011e8:	fddff06f          	j	800011c4 <main+0x68>

00000000800011ec <start>:
    800011ec:	ff010113          	addi	sp,sp,-16
    800011f0:	00813423          	sd	s0,8(sp)
    800011f4:	01010413          	addi	s0,sp,16
    800011f8:	300027f3          	csrr	a5,mstatus
    800011fc:	ffffe737          	lui	a4,0xffffe
    80001200:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff932f>
    80001204:	00e7f7b3          	and	a5,a5,a4
    80001208:	00001737          	lui	a4,0x1
    8000120c:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80001210:	00e7e7b3          	or	a5,a5,a4
    80001214:	30079073          	csrw	mstatus,a5
    80001218:	00000797          	auipc	a5,0x0
    8000121c:	16078793          	addi	a5,a5,352 # 80001378 <system_main>
    80001220:	34179073          	csrw	mepc,a5
    80001224:	00000793          	li	a5,0
    80001228:	18079073          	csrw	satp,a5
    8000122c:	000107b7          	lui	a5,0x10
    80001230:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80001234:	30279073          	csrw	medeleg,a5
    80001238:	30379073          	csrw	mideleg,a5
    8000123c:	104027f3          	csrr	a5,sie
    80001240:	2227e793          	ori	a5,a5,546
    80001244:	10479073          	csrw	sie,a5
    80001248:	fff00793          	li	a5,-1
    8000124c:	00a7d793          	srli	a5,a5,0xa
    80001250:	3b079073          	csrw	pmpaddr0,a5
    80001254:	00f00793          	li	a5,15
    80001258:	3a079073          	csrw	pmpcfg0,a5
    8000125c:	f14027f3          	csrr	a5,mhartid
    80001260:	0200c737          	lui	a4,0x200c
    80001264:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001268:	0007869b          	sext.w	a3,a5
    8000126c:	00269713          	slli	a4,a3,0x2
    80001270:	000f4637          	lui	a2,0xf4
    80001274:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001278:	00d70733          	add	a4,a4,a3
    8000127c:	0037979b          	slliw	a5,a5,0x3
    80001280:	020046b7          	lui	a3,0x2004
    80001284:	00d787b3          	add	a5,a5,a3
    80001288:	00c585b3          	add	a1,a1,a2
    8000128c:	00371693          	slli	a3,a4,0x3
    80001290:	00003717          	auipc	a4,0x3
    80001294:	ff070713          	addi	a4,a4,-16 # 80004280 <timer_scratch>
    80001298:	00b7b023          	sd	a1,0(a5)
    8000129c:	00d70733          	add	a4,a4,a3
    800012a0:	00f73c23          	sd	a5,24(a4)
    800012a4:	02c73023          	sd	a2,32(a4)
    800012a8:	34071073          	csrw	mscratch,a4
    800012ac:	00000797          	auipc	a5,0x0
    800012b0:	6e478793          	addi	a5,a5,1764 # 80001990 <timervec>
    800012b4:	30579073          	csrw	mtvec,a5
    800012b8:	300027f3          	csrr	a5,mstatus
    800012bc:	0087e793          	ori	a5,a5,8
    800012c0:	30079073          	csrw	mstatus,a5
    800012c4:	304027f3          	csrr	a5,mie
    800012c8:	0807e793          	ori	a5,a5,128
    800012cc:	30479073          	csrw	mie,a5
    800012d0:	f14027f3          	csrr	a5,mhartid
    800012d4:	0007879b          	sext.w	a5,a5
    800012d8:	00078213          	mv	tp,a5
    800012dc:	30200073          	mret
    800012e0:	00813403          	ld	s0,8(sp)
    800012e4:	01010113          	addi	sp,sp,16
    800012e8:	00008067          	ret

00000000800012ec <timerinit>:
    800012ec:	ff010113          	addi	sp,sp,-16
    800012f0:	00813423          	sd	s0,8(sp)
    800012f4:	01010413          	addi	s0,sp,16
    800012f8:	f14027f3          	csrr	a5,mhartid
    800012fc:	0200c737          	lui	a4,0x200c
    80001300:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001304:	0007869b          	sext.w	a3,a5
    80001308:	00269713          	slli	a4,a3,0x2
    8000130c:	000f4637          	lui	a2,0xf4
    80001310:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001314:	00d70733          	add	a4,a4,a3
    80001318:	0037979b          	slliw	a5,a5,0x3
    8000131c:	020046b7          	lui	a3,0x2004
    80001320:	00d787b3          	add	a5,a5,a3
    80001324:	00c585b3          	add	a1,a1,a2
    80001328:	00371693          	slli	a3,a4,0x3
    8000132c:	00003717          	auipc	a4,0x3
    80001330:	f5470713          	addi	a4,a4,-172 # 80004280 <timer_scratch>
    80001334:	00b7b023          	sd	a1,0(a5)
    80001338:	00d70733          	add	a4,a4,a3
    8000133c:	00f73c23          	sd	a5,24(a4)
    80001340:	02c73023          	sd	a2,32(a4)
    80001344:	34071073          	csrw	mscratch,a4
    80001348:	00000797          	auipc	a5,0x0
    8000134c:	64878793          	addi	a5,a5,1608 # 80001990 <timervec>
    80001350:	30579073          	csrw	mtvec,a5
    80001354:	300027f3          	csrr	a5,mstatus
    80001358:	0087e793          	ori	a5,a5,8
    8000135c:	30079073          	csrw	mstatus,a5
    80001360:	304027f3          	csrr	a5,mie
    80001364:	0807e793          	ori	a5,a5,128
    80001368:	30479073          	csrw	mie,a5
    8000136c:	00813403          	ld	s0,8(sp)
    80001370:	01010113          	addi	sp,sp,16
    80001374:	00008067          	ret

0000000080001378 <system_main>:
    80001378:	fe010113          	addi	sp,sp,-32
    8000137c:	00813823          	sd	s0,16(sp)
    80001380:	00913423          	sd	s1,8(sp)
    80001384:	00113c23          	sd	ra,24(sp)
    80001388:	02010413          	addi	s0,sp,32
    8000138c:	00000097          	auipc	ra,0x0
    80001390:	0c4080e7          	jalr	196(ra) # 80001450 <cpuid>
    80001394:	00003497          	auipc	s1,0x3
    80001398:	ec448493          	addi	s1,s1,-316 # 80004258 <started>
    8000139c:	02050263          	beqz	a0,800013c0 <system_main+0x48>
    800013a0:	0004a783          	lw	a5,0(s1)
    800013a4:	0007879b          	sext.w	a5,a5
    800013a8:	fe078ce3          	beqz	a5,800013a0 <system_main+0x28>
    800013ac:	0ff0000f          	fence
    800013b0:	00003517          	auipc	a0,0x3
    800013b4:	ca050513          	addi	a0,a0,-864 # 80004050 <CONSOLE_STATUS+0x40>
    800013b8:	00001097          	auipc	ra,0x1
    800013bc:	a74080e7          	jalr	-1420(ra) # 80001e2c <panic>
    800013c0:	00001097          	auipc	ra,0x1
    800013c4:	9c8080e7          	jalr	-1592(ra) # 80001d88 <consoleinit>
    800013c8:	00001097          	auipc	ra,0x1
    800013cc:	154080e7          	jalr	340(ra) # 8000251c <printfinit>
    800013d0:	00003517          	auipc	a0,0x3
    800013d4:	d6050513          	addi	a0,a0,-672 # 80004130 <CONSOLE_STATUS+0x120>
    800013d8:	00001097          	auipc	ra,0x1
    800013dc:	ab0080e7          	jalr	-1360(ra) # 80001e88 <__printf>
    800013e0:	00003517          	auipc	a0,0x3
    800013e4:	c4050513          	addi	a0,a0,-960 # 80004020 <CONSOLE_STATUS+0x10>
    800013e8:	00001097          	auipc	ra,0x1
    800013ec:	aa0080e7          	jalr	-1376(ra) # 80001e88 <__printf>
    800013f0:	00003517          	auipc	a0,0x3
    800013f4:	d4050513          	addi	a0,a0,-704 # 80004130 <CONSOLE_STATUS+0x120>
    800013f8:	00001097          	auipc	ra,0x1
    800013fc:	a90080e7          	jalr	-1392(ra) # 80001e88 <__printf>
    80001400:	00001097          	auipc	ra,0x1
    80001404:	4a8080e7          	jalr	1192(ra) # 800028a8 <kinit>
    80001408:	00000097          	auipc	ra,0x0
    8000140c:	148080e7          	jalr	328(ra) # 80001550 <trapinit>
    80001410:	00000097          	auipc	ra,0x0
    80001414:	16c080e7          	jalr	364(ra) # 8000157c <trapinithart>
    80001418:	00000097          	auipc	ra,0x0
    8000141c:	5b8080e7          	jalr	1464(ra) # 800019d0 <plicinit>
    80001420:	00000097          	auipc	ra,0x0
    80001424:	5d8080e7          	jalr	1496(ra) # 800019f8 <plicinithart>
    80001428:	00000097          	auipc	ra,0x0
    8000142c:	078080e7          	jalr	120(ra) # 800014a0 <userinit>
    80001430:	0ff0000f          	fence
    80001434:	00100793          	li	a5,1
    80001438:	00003517          	auipc	a0,0x3
    8000143c:	c0050513          	addi	a0,a0,-1024 # 80004038 <CONSOLE_STATUS+0x28>
    80001440:	00f4a023          	sw	a5,0(s1)
    80001444:	00001097          	auipc	ra,0x1
    80001448:	a44080e7          	jalr	-1468(ra) # 80001e88 <__printf>
    8000144c:	0000006f          	j	8000144c <system_main+0xd4>

0000000080001450 <cpuid>:
    80001450:	ff010113          	addi	sp,sp,-16
    80001454:	00813423          	sd	s0,8(sp)
    80001458:	01010413          	addi	s0,sp,16
    8000145c:	00020513          	mv	a0,tp
    80001460:	00813403          	ld	s0,8(sp)
    80001464:	0005051b          	sext.w	a0,a0
    80001468:	01010113          	addi	sp,sp,16
    8000146c:	00008067          	ret

0000000080001470 <mycpu>:
    80001470:	ff010113          	addi	sp,sp,-16
    80001474:	00813423          	sd	s0,8(sp)
    80001478:	01010413          	addi	s0,sp,16
    8000147c:	00020793          	mv	a5,tp
    80001480:	00813403          	ld	s0,8(sp)
    80001484:	0007879b          	sext.w	a5,a5
    80001488:	00779793          	slli	a5,a5,0x7
    8000148c:	00004517          	auipc	a0,0x4
    80001490:	e2450513          	addi	a0,a0,-476 # 800052b0 <cpus>
    80001494:	00f50533          	add	a0,a0,a5
    80001498:	01010113          	addi	sp,sp,16
    8000149c:	00008067          	ret

00000000800014a0 <userinit>:
    800014a0:	ff010113          	addi	sp,sp,-16
    800014a4:	00813423          	sd	s0,8(sp)
    800014a8:	01010413          	addi	s0,sp,16
    800014ac:	00813403          	ld	s0,8(sp)
    800014b0:	01010113          	addi	sp,sp,16
    800014b4:	00000317          	auipc	t1,0x0
    800014b8:	ca830067          	jr	-856(t1) # 8000115c <main>

00000000800014bc <either_copyout>:
    800014bc:	ff010113          	addi	sp,sp,-16
    800014c0:	00813023          	sd	s0,0(sp)
    800014c4:	00113423          	sd	ra,8(sp)
    800014c8:	01010413          	addi	s0,sp,16
    800014cc:	02051663          	bnez	a0,800014f8 <either_copyout+0x3c>
    800014d0:	00058513          	mv	a0,a1
    800014d4:	00060593          	mv	a1,a2
    800014d8:	0006861b          	sext.w	a2,a3
    800014dc:	00002097          	auipc	ra,0x2
    800014e0:	c58080e7          	jalr	-936(ra) # 80003134 <__memmove>
    800014e4:	00813083          	ld	ra,8(sp)
    800014e8:	00013403          	ld	s0,0(sp)
    800014ec:	00000513          	li	a0,0
    800014f0:	01010113          	addi	sp,sp,16
    800014f4:	00008067          	ret
    800014f8:	00003517          	auipc	a0,0x3
    800014fc:	b8050513          	addi	a0,a0,-1152 # 80004078 <CONSOLE_STATUS+0x68>
    80001500:	00001097          	auipc	ra,0x1
    80001504:	92c080e7          	jalr	-1748(ra) # 80001e2c <panic>

0000000080001508 <either_copyin>:
    80001508:	ff010113          	addi	sp,sp,-16
    8000150c:	00813023          	sd	s0,0(sp)
    80001510:	00113423          	sd	ra,8(sp)
    80001514:	01010413          	addi	s0,sp,16
    80001518:	02059463          	bnez	a1,80001540 <either_copyin+0x38>
    8000151c:	00060593          	mv	a1,a2
    80001520:	0006861b          	sext.w	a2,a3
    80001524:	00002097          	auipc	ra,0x2
    80001528:	c10080e7          	jalr	-1008(ra) # 80003134 <__memmove>
    8000152c:	00813083          	ld	ra,8(sp)
    80001530:	00013403          	ld	s0,0(sp)
    80001534:	00000513          	li	a0,0
    80001538:	01010113          	addi	sp,sp,16
    8000153c:	00008067          	ret
    80001540:	00003517          	auipc	a0,0x3
    80001544:	b6050513          	addi	a0,a0,-1184 # 800040a0 <CONSOLE_STATUS+0x90>
    80001548:	00001097          	auipc	ra,0x1
    8000154c:	8e4080e7          	jalr	-1820(ra) # 80001e2c <panic>

0000000080001550 <trapinit>:
    80001550:	ff010113          	addi	sp,sp,-16
    80001554:	00813423          	sd	s0,8(sp)
    80001558:	01010413          	addi	s0,sp,16
    8000155c:	00813403          	ld	s0,8(sp)
    80001560:	00003597          	auipc	a1,0x3
    80001564:	b6858593          	addi	a1,a1,-1176 # 800040c8 <CONSOLE_STATUS+0xb8>
    80001568:	00004517          	auipc	a0,0x4
    8000156c:	dc850513          	addi	a0,a0,-568 # 80005330 <tickslock>
    80001570:	01010113          	addi	sp,sp,16
    80001574:	00001317          	auipc	t1,0x1
    80001578:	5c430067          	jr	1476(t1) # 80002b38 <initlock>

000000008000157c <trapinithart>:
    8000157c:	ff010113          	addi	sp,sp,-16
    80001580:	00813423          	sd	s0,8(sp)
    80001584:	01010413          	addi	s0,sp,16
    80001588:	00000797          	auipc	a5,0x0
    8000158c:	2f878793          	addi	a5,a5,760 # 80001880 <kernelvec>
    80001590:	10579073          	csrw	stvec,a5
    80001594:	00813403          	ld	s0,8(sp)
    80001598:	01010113          	addi	sp,sp,16
    8000159c:	00008067          	ret

00000000800015a0 <usertrap>:
    800015a0:	ff010113          	addi	sp,sp,-16
    800015a4:	00813423          	sd	s0,8(sp)
    800015a8:	01010413          	addi	s0,sp,16
    800015ac:	00813403          	ld	s0,8(sp)
    800015b0:	01010113          	addi	sp,sp,16
    800015b4:	00008067          	ret

00000000800015b8 <usertrapret>:
    800015b8:	ff010113          	addi	sp,sp,-16
    800015bc:	00813423          	sd	s0,8(sp)
    800015c0:	01010413          	addi	s0,sp,16
    800015c4:	00813403          	ld	s0,8(sp)
    800015c8:	01010113          	addi	sp,sp,16
    800015cc:	00008067          	ret

00000000800015d0 <kerneltrap>:
    800015d0:	fe010113          	addi	sp,sp,-32
    800015d4:	00813823          	sd	s0,16(sp)
    800015d8:	00113c23          	sd	ra,24(sp)
    800015dc:	00913423          	sd	s1,8(sp)
    800015e0:	02010413          	addi	s0,sp,32
    800015e4:	142025f3          	csrr	a1,scause
    800015e8:	100027f3          	csrr	a5,sstatus
    800015ec:	0027f793          	andi	a5,a5,2
    800015f0:	10079c63          	bnez	a5,80001708 <kerneltrap+0x138>
    800015f4:	142027f3          	csrr	a5,scause
    800015f8:	0207ce63          	bltz	a5,80001634 <kerneltrap+0x64>
    800015fc:	00003517          	auipc	a0,0x3
    80001600:	b1450513          	addi	a0,a0,-1260 # 80004110 <CONSOLE_STATUS+0x100>
    80001604:	00001097          	auipc	ra,0x1
    80001608:	884080e7          	jalr	-1916(ra) # 80001e88 <__printf>
    8000160c:	141025f3          	csrr	a1,sepc
    80001610:	14302673          	csrr	a2,stval
    80001614:	00003517          	auipc	a0,0x3
    80001618:	b0c50513          	addi	a0,a0,-1268 # 80004120 <CONSOLE_STATUS+0x110>
    8000161c:	00001097          	auipc	ra,0x1
    80001620:	86c080e7          	jalr	-1940(ra) # 80001e88 <__printf>
    80001624:	00003517          	auipc	a0,0x3
    80001628:	b1450513          	addi	a0,a0,-1260 # 80004138 <CONSOLE_STATUS+0x128>
    8000162c:	00001097          	auipc	ra,0x1
    80001630:	800080e7          	jalr	-2048(ra) # 80001e2c <panic>
    80001634:	0ff7f713          	andi	a4,a5,255
    80001638:	00900693          	li	a3,9
    8000163c:	04d70063          	beq	a4,a3,8000167c <kerneltrap+0xac>
    80001640:	fff00713          	li	a4,-1
    80001644:	03f71713          	slli	a4,a4,0x3f
    80001648:	00170713          	addi	a4,a4,1
    8000164c:	fae798e3          	bne	a5,a4,800015fc <kerneltrap+0x2c>
    80001650:	00000097          	auipc	ra,0x0
    80001654:	e00080e7          	jalr	-512(ra) # 80001450 <cpuid>
    80001658:	06050663          	beqz	a0,800016c4 <kerneltrap+0xf4>
    8000165c:	144027f3          	csrr	a5,sip
    80001660:	ffd7f793          	andi	a5,a5,-3
    80001664:	14479073          	csrw	sip,a5
    80001668:	01813083          	ld	ra,24(sp)
    8000166c:	01013403          	ld	s0,16(sp)
    80001670:	00813483          	ld	s1,8(sp)
    80001674:	02010113          	addi	sp,sp,32
    80001678:	00008067          	ret
    8000167c:	00000097          	auipc	ra,0x0
    80001680:	3c8080e7          	jalr	968(ra) # 80001a44 <plic_claim>
    80001684:	00a00793          	li	a5,10
    80001688:	00050493          	mv	s1,a0
    8000168c:	06f50863          	beq	a0,a5,800016fc <kerneltrap+0x12c>
    80001690:	fc050ce3          	beqz	a0,80001668 <kerneltrap+0x98>
    80001694:	00050593          	mv	a1,a0
    80001698:	00003517          	auipc	a0,0x3
    8000169c:	a5850513          	addi	a0,a0,-1448 # 800040f0 <CONSOLE_STATUS+0xe0>
    800016a0:	00000097          	auipc	ra,0x0
    800016a4:	7e8080e7          	jalr	2024(ra) # 80001e88 <__printf>
    800016a8:	01013403          	ld	s0,16(sp)
    800016ac:	01813083          	ld	ra,24(sp)
    800016b0:	00048513          	mv	a0,s1
    800016b4:	00813483          	ld	s1,8(sp)
    800016b8:	02010113          	addi	sp,sp,32
    800016bc:	00000317          	auipc	t1,0x0
    800016c0:	3c030067          	jr	960(t1) # 80001a7c <plic_complete>
    800016c4:	00004517          	auipc	a0,0x4
    800016c8:	c6c50513          	addi	a0,a0,-916 # 80005330 <tickslock>
    800016cc:	00001097          	auipc	ra,0x1
    800016d0:	490080e7          	jalr	1168(ra) # 80002b5c <acquire>
    800016d4:	00003717          	auipc	a4,0x3
    800016d8:	b8870713          	addi	a4,a4,-1144 # 8000425c <ticks>
    800016dc:	00072783          	lw	a5,0(a4)
    800016e0:	00004517          	auipc	a0,0x4
    800016e4:	c5050513          	addi	a0,a0,-944 # 80005330 <tickslock>
    800016e8:	0017879b          	addiw	a5,a5,1
    800016ec:	00f72023          	sw	a5,0(a4)
    800016f0:	00001097          	auipc	ra,0x1
    800016f4:	538080e7          	jalr	1336(ra) # 80002c28 <release>
    800016f8:	f65ff06f          	j	8000165c <kerneltrap+0x8c>
    800016fc:	00001097          	auipc	ra,0x1
    80001700:	094080e7          	jalr	148(ra) # 80002790 <uartintr>
    80001704:	fa5ff06f          	j	800016a8 <kerneltrap+0xd8>
    80001708:	00003517          	auipc	a0,0x3
    8000170c:	9c850513          	addi	a0,a0,-1592 # 800040d0 <CONSOLE_STATUS+0xc0>
    80001710:	00000097          	auipc	ra,0x0
    80001714:	71c080e7          	jalr	1820(ra) # 80001e2c <panic>

0000000080001718 <clockintr>:
    80001718:	fe010113          	addi	sp,sp,-32
    8000171c:	00813823          	sd	s0,16(sp)
    80001720:	00913423          	sd	s1,8(sp)
    80001724:	00113c23          	sd	ra,24(sp)
    80001728:	02010413          	addi	s0,sp,32
    8000172c:	00004497          	auipc	s1,0x4
    80001730:	c0448493          	addi	s1,s1,-1020 # 80005330 <tickslock>
    80001734:	00048513          	mv	a0,s1
    80001738:	00001097          	auipc	ra,0x1
    8000173c:	424080e7          	jalr	1060(ra) # 80002b5c <acquire>
    80001740:	00003717          	auipc	a4,0x3
    80001744:	b1c70713          	addi	a4,a4,-1252 # 8000425c <ticks>
    80001748:	00072783          	lw	a5,0(a4)
    8000174c:	01013403          	ld	s0,16(sp)
    80001750:	01813083          	ld	ra,24(sp)
    80001754:	00048513          	mv	a0,s1
    80001758:	0017879b          	addiw	a5,a5,1
    8000175c:	00813483          	ld	s1,8(sp)
    80001760:	00f72023          	sw	a5,0(a4)
    80001764:	02010113          	addi	sp,sp,32
    80001768:	00001317          	auipc	t1,0x1
    8000176c:	4c030067          	jr	1216(t1) # 80002c28 <release>

0000000080001770 <devintr>:
    80001770:	142027f3          	csrr	a5,scause
    80001774:	00000513          	li	a0,0
    80001778:	0007c463          	bltz	a5,80001780 <devintr+0x10>
    8000177c:	00008067          	ret
    80001780:	fe010113          	addi	sp,sp,-32
    80001784:	00813823          	sd	s0,16(sp)
    80001788:	00113c23          	sd	ra,24(sp)
    8000178c:	00913423          	sd	s1,8(sp)
    80001790:	02010413          	addi	s0,sp,32
    80001794:	0ff7f713          	andi	a4,a5,255
    80001798:	00900693          	li	a3,9
    8000179c:	04d70c63          	beq	a4,a3,800017f4 <devintr+0x84>
    800017a0:	fff00713          	li	a4,-1
    800017a4:	03f71713          	slli	a4,a4,0x3f
    800017a8:	00170713          	addi	a4,a4,1
    800017ac:	00e78c63          	beq	a5,a4,800017c4 <devintr+0x54>
    800017b0:	01813083          	ld	ra,24(sp)
    800017b4:	01013403          	ld	s0,16(sp)
    800017b8:	00813483          	ld	s1,8(sp)
    800017bc:	02010113          	addi	sp,sp,32
    800017c0:	00008067          	ret
    800017c4:	00000097          	auipc	ra,0x0
    800017c8:	c8c080e7          	jalr	-884(ra) # 80001450 <cpuid>
    800017cc:	06050663          	beqz	a0,80001838 <devintr+0xc8>
    800017d0:	144027f3          	csrr	a5,sip
    800017d4:	ffd7f793          	andi	a5,a5,-3
    800017d8:	14479073          	csrw	sip,a5
    800017dc:	01813083          	ld	ra,24(sp)
    800017e0:	01013403          	ld	s0,16(sp)
    800017e4:	00813483          	ld	s1,8(sp)
    800017e8:	00200513          	li	a0,2
    800017ec:	02010113          	addi	sp,sp,32
    800017f0:	00008067          	ret
    800017f4:	00000097          	auipc	ra,0x0
    800017f8:	250080e7          	jalr	592(ra) # 80001a44 <plic_claim>
    800017fc:	00a00793          	li	a5,10
    80001800:	00050493          	mv	s1,a0
    80001804:	06f50663          	beq	a0,a5,80001870 <devintr+0x100>
    80001808:	00100513          	li	a0,1
    8000180c:	fa0482e3          	beqz	s1,800017b0 <devintr+0x40>
    80001810:	00048593          	mv	a1,s1
    80001814:	00003517          	auipc	a0,0x3
    80001818:	8dc50513          	addi	a0,a0,-1828 # 800040f0 <CONSOLE_STATUS+0xe0>
    8000181c:	00000097          	auipc	ra,0x0
    80001820:	66c080e7          	jalr	1644(ra) # 80001e88 <__printf>
    80001824:	00048513          	mv	a0,s1
    80001828:	00000097          	auipc	ra,0x0
    8000182c:	254080e7          	jalr	596(ra) # 80001a7c <plic_complete>
    80001830:	00100513          	li	a0,1
    80001834:	f7dff06f          	j	800017b0 <devintr+0x40>
    80001838:	00004517          	auipc	a0,0x4
    8000183c:	af850513          	addi	a0,a0,-1288 # 80005330 <tickslock>
    80001840:	00001097          	auipc	ra,0x1
    80001844:	31c080e7          	jalr	796(ra) # 80002b5c <acquire>
    80001848:	00003717          	auipc	a4,0x3
    8000184c:	a1470713          	addi	a4,a4,-1516 # 8000425c <ticks>
    80001850:	00072783          	lw	a5,0(a4)
    80001854:	00004517          	auipc	a0,0x4
    80001858:	adc50513          	addi	a0,a0,-1316 # 80005330 <tickslock>
    8000185c:	0017879b          	addiw	a5,a5,1
    80001860:	00f72023          	sw	a5,0(a4)
    80001864:	00001097          	auipc	ra,0x1
    80001868:	3c4080e7          	jalr	964(ra) # 80002c28 <release>
    8000186c:	f65ff06f          	j	800017d0 <devintr+0x60>
    80001870:	00001097          	auipc	ra,0x1
    80001874:	f20080e7          	jalr	-224(ra) # 80002790 <uartintr>
    80001878:	fadff06f          	j	80001824 <devintr+0xb4>
    8000187c:	0000                	unimp
	...

0000000080001880 <kernelvec>:
    80001880:	f0010113          	addi	sp,sp,-256
    80001884:	00113023          	sd	ra,0(sp)
    80001888:	00213423          	sd	sp,8(sp)
    8000188c:	00313823          	sd	gp,16(sp)
    80001890:	00413c23          	sd	tp,24(sp)
    80001894:	02513023          	sd	t0,32(sp)
    80001898:	02613423          	sd	t1,40(sp)
    8000189c:	02713823          	sd	t2,48(sp)
    800018a0:	02813c23          	sd	s0,56(sp)
    800018a4:	04913023          	sd	s1,64(sp)
    800018a8:	04a13423          	sd	a0,72(sp)
    800018ac:	04b13823          	sd	a1,80(sp)
    800018b0:	04c13c23          	sd	a2,88(sp)
    800018b4:	06d13023          	sd	a3,96(sp)
    800018b8:	06e13423          	sd	a4,104(sp)
    800018bc:	06f13823          	sd	a5,112(sp)
    800018c0:	07013c23          	sd	a6,120(sp)
    800018c4:	09113023          	sd	a7,128(sp)
    800018c8:	09213423          	sd	s2,136(sp)
    800018cc:	09313823          	sd	s3,144(sp)
    800018d0:	09413c23          	sd	s4,152(sp)
    800018d4:	0b513023          	sd	s5,160(sp)
    800018d8:	0b613423          	sd	s6,168(sp)
    800018dc:	0b713823          	sd	s7,176(sp)
    800018e0:	0b813c23          	sd	s8,184(sp)
    800018e4:	0d913023          	sd	s9,192(sp)
    800018e8:	0da13423          	sd	s10,200(sp)
    800018ec:	0db13823          	sd	s11,208(sp)
    800018f0:	0dc13c23          	sd	t3,216(sp)
    800018f4:	0fd13023          	sd	t4,224(sp)
    800018f8:	0fe13423          	sd	t5,232(sp)
    800018fc:	0ff13823          	sd	t6,240(sp)
    80001900:	cd1ff0ef          	jal	ra,800015d0 <kerneltrap>
    80001904:	00013083          	ld	ra,0(sp)
    80001908:	00813103          	ld	sp,8(sp)
    8000190c:	01013183          	ld	gp,16(sp)
    80001910:	02013283          	ld	t0,32(sp)
    80001914:	02813303          	ld	t1,40(sp)
    80001918:	03013383          	ld	t2,48(sp)
    8000191c:	03813403          	ld	s0,56(sp)
    80001920:	04013483          	ld	s1,64(sp)
    80001924:	04813503          	ld	a0,72(sp)
    80001928:	05013583          	ld	a1,80(sp)
    8000192c:	05813603          	ld	a2,88(sp)
    80001930:	06013683          	ld	a3,96(sp)
    80001934:	06813703          	ld	a4,104(sp)
    80001938:	07013783          	ld	a5,112(sp)
    8000193c:	07813803          	ld	a6,120(sp)
    80001940:	08013883          	ld	a7,128(sp)
    80001944:	08813903          	ld	s2,136(sp)
    80001948:	09013983          	ld	s3,144(sp)
    8000194c:	09813a03          	ld	s4,152(sp)
    80001950:	0a013a83          	ld	s5,160(sp)
    80001954:	0a813b03          	ld	s6,168(sp)
    80001958:	0b013b83          	ld	s7,176(sp)
    8000195c:	0b813c03          	ld	s8,184(sp)
    80001960:	0c013c83          	ld	s9,192(sp)
    80001964:	0c813d03          	ld	s10,200(sp)
    80001968:	0d013d83          	ld	s11,208(sp)
    8000196c:	0d813e03          	ld	t3,216(sp)
    80001970:	0e013e83          	ld	t4,224(sp)
    80001974:	0e813f03          	ld	t5,232(sp)
    80001978:	0f013f83          	ld	t6,240(sp)
    8000197c:	10010113          	addi	sp,sp,256
    80001980:	10200073          	sret
    80001984:	00000013          	nop
    80001988:	00000013          	nop
    8000198c:	00000013          	nop

0000000080001990 <timervec>:
    80001990:	34051573          	csrrw	a0,mscratch,a0
    80001994:	00b53023          	sd	a1,0(a0)
    80001998:	00c53423          	sd	a2,8(a0)
    8000199c:	00d53823          	sd	a3,16(a0)
    800019a0:	01853583          	ld	a1,24(a0)
    800019a4:	02053603          	ld	a2,32(a0)
    800019a8:	0005b683          	ld	a3,0(a1)
    800019ac:	00c686b3          	add	a3,a3,a2
    800019b0:	00d5b023          	sd	a3,0(a1)
    800019b4:	00200593          	li	a1,2
    800019b8:	14459073          	csrw	sip,a1
    800019bc:	01053683          	ld	a3,16(a0)
    800019c0:	00853603          	ld	a2,8(a0)
    800019c4:	00053583          	ld	a1,0(a0)
    800019c8:	34051573          	csrrw	a0,mscratch,a0
    800019cc:	30200073          	mret

00000000800019d0 <plicinit>:
    800019d0:	ff010113          	addi	sp,sp,-16
    800019d4:	00813423          	sd	s0,8(sp)
    800019d8:	01010413          	addi	s0,sp,16
    800019dc:	00813403          	ld	s0,8(sp)
    800019e0:	0c0007b7          	lui	a5,0xc000
    800019e4:	00100713          	li	a4,1
    800019e8:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    800019ec:	00e7a223          	sw	a4,4(a5)
    800019f0:	01010113          	addi	sp,sp,16
    800019f4:	00008067          	ret

00000000800019f8 <plicinithart>:
    800019f8:	ff010113          	addi	sp,sp,-16
    800019fc:	00813023          	sd	s0,0(sp)
    80001a00:	00113423          	sd	ra,8(sp)
    80001a04:	01010413          	addi	s0,sp,16
    80001a08:	00000097          	auipc	ra,0x0
    80001a0c:	a48080e7          	jalr	-1464(ra) # 80001450 <cpuid>
    80001a10:	0085171b          	slliw	a4,a0,0x8
    80001a14:	0c0027b7          	lui	a5,0xc002
    80001a18:	00e787b3          	add	a5,a5,a4
    80001a1c:	40200713          	li	a4,1026
    80001a20:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80001a24:	00813083          	ld	ra,8(sp)
    80001a28:	00013403          	ld	s0,0(sp)
    80001a2c:	00d5151b          	slliw	a0,a0,0xd
    80001a30:	0c2017b7          	lui	a5,0xc201
    80001a34:	00a78533          	add	a0,a5,a0
    80001a38:	00052023          	sw	zero,0(a0)
    80001a3c:	01010113          	addi	sp,sp,16
    80001a40:	00008067          	ret

0000000080001a44 <plic_claim>:
    80001a44:	ff010113          	addi	sp,sp,-16
    80001a48:	00813023          	sd	s0,0(sp)
    80001a4c:	00113423          	sd	ra,8(sp)
    80001a50:	01010413          	addi	s0,sp,16
    80001a54:	00000097          	auipc	ra,0x0
    80001a58:	9fc080e7          	jalr	-1540(ra) # 80001450 <cpuid>
    80001a5c:	00813083          	ld	ra,8(sp)
    80001a60:	00013403          	ld	s0,0(sp)
    80001a64:	00d5151b          	slliw	a0,a0,0xd
    80001a68:	0c2017b7          	lui	a5,0xc201
    80001a6c:	00a78533          	add	a0,a5,a0
    80001a70:	00452503          	lw	a0,4(a0)
    80001a74:	01010113          	addi	sp,sp,16
    80001a78:	00008067          	ret

0000000080001a7c <plic_complete>:
    80001a7c:	fe010113          	addi	sp,sp,-32
    80001a80:	00813823          	sd	s0,16(sp)
    80001a84:	00913423          	sd	s1,8(sp)
    80001a88:	00113c23          	sd	ra,24(sp)
    80001a8c:	02010413          	addi	s0,sp,32
    80001a90:	00050493          	mv	s1,a0
    80001a94:	00000097          	auipc	ra,0x0
    80001a98:	9bc080e7          	jalr	-1604(ra) # 80001450 <cpuid>
    80001a9c:	01813083          	ld	ra,24(sp)
    80001aa0:	01013403          	ld	s0,16(sp)
    80001aa4:	00d5179b          	slliw	a5,a0,0xd
    80001aa8:	0c201737          	lui	a4,0xc201
    80001aac:	00f707b3          	add	a5,a4,a5
    80001ab0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80001ab4:	00813483          	ld	s1,8(sp)
    80001ab8:	02010113          	addi	sp,sp,32
    80001abc:	00008067          	ret

0000000080001ac0 <consolewrite>:
    80001ac0:	fb010113          	addi	sp,sp,-80
    80001ac4:	04813023          	sd	s0,64(sp)
    80001ac8:	04113423          	sd	ra,72(sp)
    80001acc:	02913c23          	sd	s1,56(sp)
    80001ad0:	03213823          	sd	s2,48(sp)
    80001ad4:	03313423          	sd	s3,40(sp)
    80001ad8:	03413023          	sd	s4,32(sp)
    80001adc:	01513c23          	sd	s5,24(sp)
    80001ae0:	05010413          	addi	s0,sp,80
    80001ae4:	06c05c63          	blez	a2,80001b5c <consolewrite+0x9c>
    80001ae8:	00060993          	mv	s3,a2
    80001aec:	00050a13          	mv	s4,a0
    80001af0:	00058493          	mv	s1,a1
    80001af4:	00000913          	li	s2,0
    80001af8:	fff00a93          	li	s5,-1
    80001afc:	01c0006f          	j	80001b18 <consolewrite+0x58>
    80001b00:	fbf44503          	lbu	a0,-65(s0)
    80001b04:	0019091b          	addiw	s2,s2,1
    80001b08:	00148493          	addi	s1,s1,1
    80001b0c:	00001097          	auipc	ra,0x1
    80001b10:	a9c080e7          	jalr	-1380(ra) # 800025a8 <uartputc>
    80001b14:	03298063          	beq	s3,s2,80001b34 <consolewrite+0x74>
    80001b18:	00048613          	mv	a2,s1
    80001b1c:	00100693          	li	a3,1
    80001b20:	000a0593          	mv	a1,s4
    80001b24:	fbf40513          	addi	a0,s0,-65
    80001b28:	00000097          	auipc	ra,0x0
    80001b2c:	9e0080e7          	jalr	-1568(ra) # 80001508 <either_copyin>
    80001b30:	fd5518e3          	bne	a0,s5,80001b00 <consolewrite+0x40>
    80001b34:	04813083          	ld	ra,72(sp)
    80001b38:	04013403          	ld	s0,64(sp)
    80001b3c:	03813483          	ld	s1,56(sp)
    80001b40:	02813983          	ld	s3,40(sp)
    80001b44:	02013a03          	ld	s4,32(sp)
    80001b48:	01813a83          	ld	s5,24(sp)
    80001b4c:	00090513          	mv	a0,s2
    80001b50:	03013903          	ld	s2,48(sp)
    80001b54:	05010113          	addi	sp,sp,80
    80001b58:	00008067          	ret
    80001b5c:	00000913          	li	s2,0
    80001b60:	fd5ff06f          	j	80001b34 <consolewrite+0x74>

0000000080001b64 <consoleread>:
    80001b64:	f9010113          	addi	sp,sp,-112
    80001b68:	06813023          	sd	s0,96(sp)
    80001b6c:	04913c23          	sd	s1,88(sp)
    80001b70:	05213823          	sd	s2,80(sp)
    80001b74:	05313423          	sd	s3,72(sp)
    80001b78:	05413023          	sd	s4,64(sp)
    80001b7c:	03513c23          	sd	s5,56(sp)
    80001b80:	03613823          	sd	s6,48(sp)
    80001b84:	03713423          	sd	s7,40(sp)
    80001b88:	03813023          	sd	s8,32(sp)
    80001b8c:	06113423          	sd	ra,104(sp)
    80001b90:	01913c23          	sd	s9,24(sp)
    80001b94:	07010413          	addi	s0,sp,112
    80001b98:	00060b93          	mv	s7,a2
    80001b9c:	00050913          	mv	s2,a0
    80001ba0:	00058c13          	mv	s8,a1
    80001ba4:	00060b1b          	sext.w	s6,a2
    80001ba8:	00003497          	auipc	s1,0x3
    80001bac:	7a048493          	addi	s1,s1,1952 # 80005348 <cons>
    80001bb0:	00400993          	li	s3,4
    80001bb4:	fff00a13          	li	s4,-1
    80001bb8:	00a00a93          	li	s5,10
    80001bbc:	05705e63          	blez	s7,80001c18 <consoleread+0xb4>
    80001bc0:	09c4a703          	lw	a4,156(s1)
    80001bc4:	0984a783          	lw	a5,152(s1)
    80001bc8:	0007071b          	sext.w	a4,a4
    80001bcc:	08e78463          	beq	a5,a4,80001c54 <consoleread+0xf0>
    80001bd0:	07f7f713          	andi	a4,a5,127
    80001bd4:	00e48733          	add	a4,s1,a4
    80001bd8:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80001bdc:	0017869b          	addiw	a3,a5,1
    80001be0:	08d4ac23          	sw	a3,152(s1)
    80001be4:	00070c9b          	sext.w	s9,a4
    80001be8:	0b370663          	beq	a4,s3,80001c94 <consoleread+0x130>
    80001bec:	00100693          	li	a3,1
    80001bf0:	f9f40613          	addi	a2,s0,-97
    80001bf4:	000c0593          	mv	a1,s8
    80001bf8:	00090513          	mv	a0,s2
    80001bfc:	f8e40fa3          	sb	a4,-97(s0)
    80001c00:	00000097          	auipc	ra,0x0
    80001c04:	8bc080e7          	jalr	-1860(ra) # 800014bc <either_copyout>
    80001c08:	01450863          	beq	a0,s4,80001c18 <consoleread+0xb4>
    80001c0c:	001c0c13          	addi	s8,s8,1
    80001c10:	fffb8b9b          	addiw	s7,s7,-1
    80001c14:	fb5c94e3          	bne	s9,s5,80001bbc <consoleread+0x58>
    80001c18:	000b851b          	sext.w	a0,s7
    80001c1c:	06813083          	ld	ra,104(sp)
    80001c20:	06013403          	ld	s0,96(sp)
    80001c24:	05813483          	ld	s1,88(sp)
    80001c28:	05013903          	ld	s2,80(sp)
    80001c2c:	04813983          	ld	s3,72(sp)
    80001c30:	04013a03          	ld	s4,64(sp)
    80001c34:	03813a83          	ld	s5,56(sp)
    80001c38:	02813b83          	ld	s7,40(sp)
    80001c3c:	02013c03          	ld	s8,32(sp)
    80001c40:	01813c83          	ld	s9,24(sp)
    80001c44:	40ab053b          	subw	a0,s6,a0
    80001c48:	03013b03          	ld	s6,48(sp)
    80001c4c:	07010113          	addi	sp,sp,112
    80001c50:	00008067          	ret
    80001c54:	00001097          	auipc	ra,0x1
    80001c58:	1d8080e7          	jalr	472(ra) # 80002e2c <push_on>
    80001c5c:	0984a703          	lw	a4,152(s1)
    80001c60:	09c4a783          	lw	a5,156(s1)
    80001c64:	0007879b          	sext.w	a5,a5
    80001c68:	fef70ce3          	beq	a4,a5,80001c60 <consoleread+0xfc>
    80001c6c:	00001097          	auipc	ra,0x1
    80001c70:	234080e7          	jalr	564(ra) # 80002ea0 <pop_on>
    80001c74:	0984a783          	lw	a5,152(s1)
    80001c78:	07f7f713          	andi	a4,a5,127
    80001c7c:	00e48733          	add	a4,s1,a4
    80001c80:	01874703          	lbu	a4,24(a4)
    80001c84:	0017869b          	addiw	a3,a5,1
    80001c88:	08d4ac23          	sw	a3,152(s1)
    80001c8c:	00070c9b          	sext.w	s9,a4
    80001c90:	f5371ee3          	bne	a4,s3,80001bec <consoleread+0x88>
    80001c94:	000b851b          	sext.w	a0,s7
    80001c98:	f96bf2e3          	bgeu	s7,s6,80001c1c <consoleread+0xb8>
    80001c9c:	08f4ac23          	sw	a5,152(s1)
    80001ca0:	f7dff06f          	j	80001c1c <consoleread+0xb8>

0000000080001ca4 <consputc>:
    80001ca4:	10000793          	li	a5,256
    80001ca8:	00f50663          	beq	a0,a5,80001cb4 <consputc+0x10>
    80001cac:	00001317          	auipc	t1,0x1
    80001cb0:	9f430067          	jr	-1548(t1) # 800026a0 <uartputc_sync>
    80001cb4:	ff010113          	addi	sp,sp,-16
    80001cb8:	00113423          	sd	ra,8(sp)
    80001cbc:	00813023          	sd	s0,0(sp)
    80001cc0:	01010413          	addi	s0,sp,16
    80001cc4:	00800513          	li	a0,8
    80001cc8:	00001097          	auipc	ra,0x1
    80001ccc:	9d8080e7          	jalr	-1576(ra) # 800026a0 <uartputc_sync>
    80001cd0:	02000513          	li	a0,32
    80001cd4:	00001097          	auipc	ra,0x1
    80001cd8:	9cc080e7          	jalr	-1588(ra) # 800026a0 <uartputc_sync>
    80001cdc:	00013403          	ld	s0,0(sp)
    80001ce0:	00813083          	ld	ra,8(sp)
    80001ce4:	00800513          	li	a0,8
    80001ce8:	01010113          	addi	sp,sp,16
    80001cec:	00001317          	auipc	t1,0x1
    80001cf0:	9b430067          	jr	-1612(t1) # 800026a0 <uartputc_sync>

0000000080001cf4 <consoleintr>:
    80001cf4:	fe010113          	addi	sp,sp,-32
    80001cf8:	00813823          	sd	s0,16(sp)
    80001cfc:	00913423          	sd	s1,8(sp)
    80001d00:	01213023          	sd	s2,0(sp)
    80001d04:	00113c23          	sd	ra,24(sp)
    80001d08:	02010413          	addi	s0,sp,32
    80001d0c:	00003917          	auipc	s2,0x3
    80001d10:	63c90913          	addi	s2,s2,1596 # 80005348 <cons>
    80001d14:	00050493          	mv	s1,a0
    80001d18:	00090513          	mv	a0,s2
    80001d1c:	00001097          	auipc	ra,0x1
    80001d20:	e40080e7          	jalr	-448(ra) # 80002b5c <acquire>
    80001d24:	02048c63          	beqz	s1,80001d5c <consoleintr+0x68>
    80001d28:	0a092783          	lw	a5,160(s2)
    80001d2c:	09892703          	lw	a4,152(s2)
    80001d30:	07f00693          	li	a3,127
    80001d34:	40e7873b          	subw	a4,a5,a4
    80001d38:	02e6e263          	bltu	a3,a4,80001d5c <consoleintr+0x68>
    80001d3c:	00d00713          	li	a4,13
    80001d40:	04e48063          	beq	s1,a4,80001d80 <consoleintr+0x8c>
    80001d44:	07f7f713          	andi	a4,a5,127
    80001d48:	00e90733          	add	a4,s2,a4
    80001d4c:	0017879b          	addiw	a5,a5,1
    80001d50:	0af92023          	sw	a5,160(s2)
    80001d54:	00970c23          	sb	s1,24(a4)
    80001d58:	08f92e23          	sw	a5,156(s2)
    80001d5c:	01013403          	ld	s0,16(sp)
    80001d60:	01813083          	ld	ra,24(sp)
    80001d64:	00813483          	ld	s1,8(sp)
    80001d68:	00013903          	ld	s2,0(sp)
    80001d6c:	00003517          	auipc	a0,0x3
    80001d70:	5dc50513          	addi	a0,a0,1500 # 80005348 <cons>
    80001d74:	02010113          	addi	sp,sp,32
    80001d78:	00001317          	auipc	t1,0x1
    80001d7c:	eb030067          	jr	-336(t1) # 80002c28 <release>
    80001d80:	00a00493          	li	s1,10
    80001d84:	fc1ff06f          	j	80001d44 <consoleintr+0x50>

0000000080001d88 <consoleinit>:
    80001d88:	fe010113          	addi	sp,sp,-32
    80001d8c:	00113c23          	sd	ra,24(sp)
    80001d90:	00813823          	sd	s0,16(sp)
    80001d94:	00913423          	sd	s1,8(sp)
    80001d98:	02010413          	addi	s0,sp,32
    80001d9c:	00003497          	auipc	s1,0x3
    80001da0:	5ac48493          	addi	s1,s1,1452 # 80005348 <cons>
    80001da4:	00048513          	mv	a0,s1
    80001da8:	00002597          	auipc	a1,0x2
    80001dac:	3a058593          	addi	a1,a1,928 # 80004148 <CONSOLE_STATUS+0x138>
    80001db0:	00001097          	auipc	ra,0x1
    80001db4:	d88080e7          	jalr	-632(ra) # 80002b38 <initlock>
    80001db8:	00000097          	auipc	ra,0x0
    80001dbc:	7ac080e7          	jalr	1964(ra) # 80002564 <uartinit>
    80001dc0:	01813083          	ld	ra,24(sp)
    80001dc4:	01013403          	ld	s0,16(sp)
    80001dc8:	00000797          	auipc	a5,0x0
    80001dcc:	d9c78793          	addi	a5,a5,-612 # 80001b64 <consoleread>
    80001dd0:	0af4bc23          	sd	a5,184(s1)
    80001dd4:	00000797          	auipc	a5,0x0
    80001dd8:	cec78793          	addi	a5,a5,-788 # 80001ac0 <consolewrite>
    80001ddc:	0cf4b023          	sd	a5,192(s1)
    80001de0:	00813483          	ld	s1,8(sp)
    80001de4:	02010113          	addi	sp,sp,32
    80001de8:	00008067          	ret

0000000080001dec <console_read>:
    80001dec:	ff010113          	addi	sp,sp,-16
    80001df0:	00813423          	sd	s0,8(sp)
    80001df4:	01010413          	addi	s0,sp,16
    80001df8:	00813403          	ld	s0,8(sp)
    80001dfc:	00003317          	auipc	t1,0x3
    80001e00:	60433303          	ld	t1,1540(t1) # 80005400 <devsw+0x10>
    80001e04:	01010113          	addi	sp,sp,16
    80001e08:	00030067          	jr	t1

0000000080001e0c <console_write>:
    80001e0c:	ff010113          	addi	sp,sp,-16
    80001e10:	00813423          	sd	s0,8(sp)
    80001e14:	01010413          	addi	s0,sp,16
    80001e18:	00813403          	ld	s0,8(sp)
    80001e1c:	00003317          	auipc	t1,0x3
    80001e20:	5ec33303          	ld	t1,1516(t1) # 80005408 <devsw+0x18>
    80001e24:	01010113          	addi	sp,sp,16
    80001e28:	00030067          	jr	t1

0000000080001e2c <panic>:
    80001e2c:	fe010113          	addi	sp,sp,-32
    80001e30:	00113c23          	sd	ra,24(sp)
    80001e34:	00813823          	sd	s0,16(sp)
    80001e38:	00913423          	sd	s1,8(sp)
    80001e3c:	02010413          	addi	s0,sp,32
    80001e40:	00050493          	mv	s1,a0
    80001e44:	00002517          	auipc	a0,0x2
    80001e48:	30c50513          	addi	a0,a0,780 # 80004150 <CONSOLE_STATUS+0x140>
    80001e4c:	00003797          	auipc	a5,0x3
    80001e50:	6407ae23          	sw	zero,1628(a5) # 800054a8 <pr+0x18>
    80001e54:	00000097          	auipc	ra,0x0
    80001e58:	034080e7          	jalr	52(ra) # 80001e88 <__printf>
    80001e5c:	00048513          	mv	a0,s1
    80001e60:	00000097          	auipc	ra,0x0
    80001e64:	028080e7          	jalr	40(ra) # 80001e88 <__printf>
    80001e68:	00002517          	auipc	a0,0x2
    80001e6c:	2c850513          	addi	a0,a0,712 # 80004130 <CONSOLE_STATUS+0x120>
    80001e70:	00000097          	auipc	ra,0x0
    80001e74:	018080e7          	jalr	24(ra) # 80001e88 <__printf>
    80001e78:	00100793          	li	a5,1
    80001e7c:	00002717          	auipc	a4,0x2
    80001e80:	3ef72223          	sw	a5,996(a4) # 80004260 <panicked>
    80001e84:	0000006f          	j	80001e84 <panic+0x58>

0000000080001e88 <__printf>:
    80001e88:	f3010113          	addi	sp,sp,-208
    80001e8c:	08813023          	sd	s0,128(sp)
    80001e90:	07313423          	sd	s3,104(sp)
    80001e94:	09010413          	addi	s0,sp,144
    80001e98:	05813023          	sd	s8,64(sp)
    80001e9c:	08113423          	sd	ra,136(sp)
    80001ea0:	06913c23          	sd	s1,120(sp)
    80001ea4:	07213823          	sd	s2,112(sp)
    80001ea8:	07413023          	sd	s4,96(sp)
    80001eac:	05513c23          	sd	s5,88(sp)
    80001eb0:	05613823          	sd	s6,80(sp)
    80001eb4:	05713423          	sd	s7,72(sp)
    80001eb8:	03913c23          	sd	s9,56(sp)
    80001ebc:	03a13823          	sd	s10,48(sp)
    80001ec0:	03b13423          	sd	s11,40(sp)
    80001ec4:	00003317          	auipc	t1,0x3
    80001ec8:	5cc30313          	addi	t1,t1,1484 # 80005490 <pr>
    80001ecc:	01832c03          	lw	s8,24(t1)
    80001ed0:	00b43423          	sd	a1,8(s0)
    80001ed4:	00c43823          	sd	a2,16(s0)
    80001ed8:	00d43c23          	sd	a3,24(s0)
    80001edc:	02e43023          	sd	a4,32(s0)
    80001ee0:	02f43423          	sd	a5,40(s0)
    80001ee4:	03043823          	sd	a6,48(s0)
    80001ee8:	03143c23          	sd	a7,56(s0)
    80001eec:	00050993          	mv	s3,a0
    80001ef0:	4a0c1663          	bnez	s8,8000239c <__printf+0x514>
    80001ef4:	60098c63          	beqz	s3,8000250c <__printf+0x684>
    80001ef8:	0009c503          	lbu	a0,0(s3)
    80001efc:	00840793          	addi	a5,s0,8
    80001f00:	f6f43c23          	sd	a5,-136(s0)
    80001f04:	00000493          	li	s1,0
    80001f08:	22050063          	beqz	a0,80002128 <__printf+0x2a0>
    80001f0c:	00002a37          	lui	s4,0x2
    80001f10:	00018ab7          	lui	s5,0x18
    80001f14:	000f4b37          	lui	s6,0xf4
    80001f18:	00989bb7          	lui	s7,0x989
    80001f1c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80001f20:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80001f24:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80001f28:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    80001f2c:	00148c9b          	addiw	s9,s1,1
    80001f30:	02500793          	li	a5,37
    80001f34:	01998933          	add	s2,s3,s9
    80001f38:	38f51263          	bne	a0,a5,800022bc <__printf+0x434>
    80001f3c:	00094783          	lbu	a5,0(s2)
    80001f40:	00078c9b          	sext.w	s9,a5
    80001f44:	1e078263          	beqz	a5,80002128 <__printf+0x2a0>
    80001f48:	0024849b          	addiw	s1,s1,2
    80001f4c:	07000713          	li	a4,112
    80001f50:	00998933          	add	s2,s3,s1
    80001f54:	38e78a63          	beq	a5,a4,800022e8 <__printf+0x460>
    80001f58:	20f76863          	bltu	a4,a5,80002168 <__printf+0x2e0>
    80001f5c:	42a78863          	beq	a5,a0,8000238c <__printf+0x504>
    80001f60:	06400713          	li	a4,100
    80001f64:	40e79663          	bne	a5,a4,80002370 <__printf+0x4e8>
    80001f68:	f7843783          	ld	a5,-136(s0)
    80001f6c:	0007a603          	lw	a2,0(a5)
    80001f70:	00878793          	addi	a5,a5,8
    80001f74:	f6f43c23          	sd	a5,-136(s0)
    80001f78:	42064a63          	bltz	a2,800023ac <__printf+0x524>
    80001f7c:	00a00713          	li	a4,10
    80001f80:	02e677bb          	remuw	a5,a2,a4
    80001f84:	00002d97          	auipc	s11,0x2
    80001f88:	1f4d8d93          	addi	s11,s11,500 # 80004178 <digits>
    80001f8c:	00900593          	li	a1,9
    80001f90:	0006051b          	sext.w	a0,a2
    80001f94:	00000c93          	li	s9,0
    80001f98:	02079793          	slli	a5,a5,0x20
    80001f9c:	0207d793          	srli	a5,a5,0x20
    80001fa0:	00fd87b3          	add	a5,s11,a5
    80001fa4:	0007c783          	lbu	a5,0(a5)
    80001fa8:	02e656bb          	divuw	a3,a2,a4
    80001fac:	f8f40023          	sb	a5,-128(s0)
    80001fb0:	14c5d863          	bge	a1,a2,80002100 <__printf+0x278>
    80001fb4:	06300593          	li	a1,99
    80001fb8:	00100c93          	li	s9,1
    80001fbc:	02e6f7bb          	remuw	a5,a3,a4
    80001fc0:	02079793          	slli	a5,a5,0x20
    80001fc4:	0207d793          	srli	a5,a5,0x20
    80001fc8:	00fd87b3          	add	a5,s11,a5
    80001fcc:	0007c783          	lbu	a5,0(a5)
    80001fd0:	02e6d73b          	divuw	a4,a3,a4
    80001fd4:	f8f400a3          	sb	a5,-127(s0)
    80001fd8:	12a5f463          	bgeu	a1,a0,80002100 <__printf+0x278>
    80001fdc:	00a00693          	li	a3,10
    80001fe0:	00900593          	li	a1,9
    80001fe4:	02d777bb          	remuw	a5,a4,a3
    80001fe8:	02079793          	slli	a5,a5,0x20
    80001fec:	0207d793          	srli	a5,a5,0x20
    80001ff0:	00fd87b3          	add	a5,s11,a5
    80001ff4:	0007c503          	lbu	a0,0(a5)
    80001ff8:	02d757bb          	divuw	a5,a4,a3
    80001ffc:	f8a40123          	sb	a0,-126(s0)
    80002000:	48e5f263          	bgeu	a1,a4,80002484 <__printf+0x5fc>
    80002004:	06300513          	li	a0,99
    80002008:	02d7f5bb          	remuw	a1,a5,a3
    8000200c:	02059593          	slli	a1,a1,0x20
    80002010:	0205d593          	srli	a1,a1,0x20
    80002014:	00bd85b3          	add	a1,s11,a1
    80002018:	0005c583          	lbu	a1,0(a1)
    8000201c:	02d7d7bb          	divuw	a5,a5,a3
    80002020:	f8b401a3          	sb	a1,-125(s0)
    80002024:	48e57263          	bgeu	a0,a4,800024a8 <__printf+0x620>
    80002028:	3e700513          	li	a0,999
    8000202c:	02d7f5bb          	remuw	a1,a5,a3
    80002030:	02059593          	slli	a1,a1,0x20
    80002034:	0205d593          	srli	a1,a1,0x20
    80002038:	00bd85b3          	add	a1,s11,a1
    8000203c:	0005c583          	lbu	a1,0(a1)
    80002040:	02d7d7bb          	divuw	a5,a5,a3
    80002044:	f8b40223          	sb	a1,-124(s0)
    80002048:	46e57663          	bgeu	a0,a4,800024b4 <__printf+0x62c>
    8000204c:	02d7f5bb          	remuw	a1,a5,a3
    80002050:	02059593          	slli	a1,a1,0x20
    80002054:	0205d593          	srli	a1,a1,0x20
    80002058:	00bd85b3          	add	a1,s11,a1
    8000205c:	0005c583          	lbu	a1,0(a1)
    80002060:	02d7d7bb          	divuw	a5,a5,a3
    80002064:	f8b402a3          	sb	a1,-123(s0)
    80002068:	46ea7863          	bgeu	s4,a4,800024d8 <__printf+0x650>
    8000206c:	02d7f5bb          	remuw	a1,a5,a3
    80002070:	02059593          	slli	a1,a1,0x20
    80002074:	0205d593          	srli	a1,a1,0x20
    80002078:	00bd85b3          	add	a1,s11,a1
    8000207c:	0005c583          	lbu	a1,0(a1)
    80002080:	02d7d7bb          	divuw	a5,a5,a3
    80002084:	f8b40323          	sb	a1,-122(s0)
    80002088:	3eeaf863          	bgeu	s5,a4,80002478 <__printf+0x5f0>
    8000208c:	02d7f5bb          	remuw	a1,a5,a3
    80002090:	02059593          	slli	a1,a1,0x20
    80002094:	0205d593          	srli	a1,a1,0x20
    80002098:	00bd85b3          	add	a1,s11,a1
    8000209c:	0005c583          	lbu	a1,0(a1)
    800020a0:	02d7d7bb          	divuw	a5,a5,a3
    800020a4:	f8b403a3          	sb	a1,-121(s0)
    800020a8:	42eb7e63          	bgeu	s6,a4,800024e4 <__printf+0x65c>
    800020ac:	02d7f5bb          	remuw	a1,a5,a3
    800020b0:	02059593          	slli	a1,a1,0x20
    800020b4:	0205d593          	srli	a1,a1,0x20
    800020b8:	00bd85b3          	add	a1,s11,a1
    800020bc:	0005c583          	lbu	a1,0(a1)
    800020c0:	02d7d7bb          	divuw	a5,a5,a3
    800020c4:	f8b40423          	sb	a1,-120(s0)
    800020c8:	42ebfc63          	bgeu	s7,a4,80002500 <__printf+0x678>
    800020cc:	02079793          	slli	a5,a5,0x20
    800020d0:	0207d793          	srli	a5,a5,0x20
    800020d4:	00fd8db3          	add	s11,s11,a5
    800020d8:	000dc703          	lbu	a4,0(s11)
    800020dc:	00a00793          	li	a5,10
    800020e0:	00900c93          	li	s9,9
    800020e4:	f8e404a3          	sb	a4,-119(s0)
    800020e8:	00065c63          	bgez	a2,80002100 <__printf+0x278>
    800020ec:	f9040713          	addi	a4,s0,-112
    800020f0:	00f70733          	add	a4,a4,a5
    800020f4:	02d00693          	li	a3,45
    800020f8:	fed70823          	sb	a3,-16(a4)
    800020fc:	00078c93          	mv	s9,a5
    80002100:	f8040793          	addi	a5,s0,-128
    80002104:	01978cb3          	add	s9,a5,s9
    80002108:	f7f40d13          	addi	s10,s0,-129
    8000210c:	000cc503          	lbu	a0,0(s9)
    80002110:	fffc8c93          	addi	s9,s9,-1
    80002114:	00000097          	auipc	ra,0x0
    80002118:	b90080e7          	jalr	-1136(ra) # 80001ca4 <consputc>
    8000211c:	ffac98e3          	bne	s9,s10,8000210c <__printf+0x284>
    80002120:	00094503          	lbu	a0,0(s2)
    80002124:	e00514e3          	bnez	a0,80001f2c <__printf+0xa4>
    80002128:	1a0c1663          	bnez	s8,800022d4 <__printf+0x44c>
    8000212c:	08813083          	ld	ra,136(sp)
    80002130:	08013403          	ld	s0,128(sp)
    80002134:	07813483          	ld	s1,120(sp)
    80002138:	07013903          	ld	s2,112(sp)
    8000213c:	06813983          	ld	s3,104(sp)
    80002140:	06013a03          	ld	s4,96(sp)
    80002144:	05813a83          	ld	s5,88(sp)
    80002148:	05013b03          	ld	s6,80(sp)
    8000214c:	04813b83          	ld	s7,72(sp)
    80002150:	04013c03          	ld	s8,64(sp)
    80002154:	03813c83          	ld	s9,56(sp)
    80002158:	03013d03          	ld	s10,48(sp)
    8000215c:	02813d83          	ld	s11,40(sp)
    80002160:	0d010113          	addi	sp,sp,208
    80002164:	00008067          	ret
    80002168:	07300713          	li	a4,115
    8000216c:	1ce78a63          	beq	a5,a4,80002340 <__printf+0x4b8>
    80002170:	07800713          	li	a4,120
    80002174:	1ee79e63          	bne	a5,a4,80002370 <__printf+0x4e8>
    80002178:	f7843783          	ld	a5,-136(s0)
    8000217c:	0007a703          	lw	a4,0(a5)
    80002180:	00878793          	addi	a5,a5,8
    80002184:	f6f43c23          	sd	a5,-136(s0)
    80002188:	28074263          	bltz	a4,8000240c <__printf+0x584>
    8000218c:	00002d97          	auipc	s11,0x2
    80002190:	fecd8d93          	addi	s11,s11,-20 # 80004178 <digits>
    80002194:	00f77793          	andi	a5,a4,15
    80002198:	00fd87b3          	add	a5,s11,a5
    8000219c:	0007c683          	lbu	a3,0(a5)
    800021a0:	00f00613          	li	a2,15
    800021a4:	0007079b          	sext.w	a5,a4
    800021a8:	f8d40023          	sb	a3,-128(s0)
    800021ac:	0047559b          	srliw	a1,a4,0x4
    800021b0:	0047569b          	srliw	a3,a4,0x4
    800021b4:	00000c93          	li	s9,0
    800021b8:	0ee65063          	bge	a2,a4,80002298 <__printf+0x410>
    800021bc:	00f6f693          	andi	a3,a3,15
    800021c0:	00dd86b3          	add	a3,s11,a3
    800021c4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    800021c8:	0087d79b          	srliw	a5,a5,0x8
    800021cc:	00100c93          	li	s9,1
    800021d0:	f8d400a3          	sb	a3,-127(s0)
    800021d4:	0cb67263          	bgeu	a2,a1,80002298 <__printf+0x410>
    800021d8:	00f7f693          	andi	a3,a5,15
    800021dc:	00dd86b3          	add	a3,s11,a3
    800021e0:	0006c583          	lbu	a1,0(a3)
    800021e4:	00f00613          	li	a2,15
    800021e8:	0047d69b          	srliw	a3,a5,0x4
    800021ec:	f8b40123          	sb	a1,-126(s0)
    800021f0:	0047d593          	srli	a1,a5,0x4
    800021f4:	28f67e63          	bgeu	a2,a5,80002490 <__printf+0x608>
    800021f8:	00f6f693          	andi	a3,a3,15
    800021fc:	00dd86b3          	add	a3,s11,a3
    80002200:	0006c503          	lbu	a0,0(a3)
    80002204:	0087d813          	srli	a6,a5,0x8
    80002208:	0087d69b          	srliw	a3,a5,0x8
    8000220c:	f8a401a3          	sb	a0,-125(s0)
    80002210:	28b67663          	bgeu	a2,a1,8000249c <__printf+0x614>
    80002214:	00f6f693          	andi	a3,a3,15
    80002218:	00dd86b3          	add	a3,s11,a3
    8000221c:	0006c583          	lbu	a1,0(a3)
    80002220:	00c7d513          	srli	a0,a5,0xc
    80002224:	00c7d69b          	srliw	a3,a5,0xc
    80002228:	f8b40223          	sb	a1,-124(s0)
    8000222c:	29067a63          	bgeu	a2,a6,800024c0 <__printf+0x638>
    80002230:	00f6f693          	andi	a3,a3,15
    80002234:	00dd86b3          	add	a3,s11,a3
    80002238:	0006c583          	lbu	a1,0(a3)
    8000223c:	0107d813          	srli	a6,a5,0x10
    80002240:	0107d69b          	srliw	a3,a5,0x10
    80002244:	f8b402a3          	sb	a1,-123(s0)
    80002248:	28a67263          	bgeu	a2,a0,800024cc <__printf+0x644>
    8000224c:	00f6f693          	andi	a3,a3,15
    80002250:	00dd86b3          	add	a3,s11,a3
    80002254:	0006c683          	lbu	a3,0(a3)
    80002258:	0147d79b          	srliw	a5,a5,0x14
    8000225c:	f8d40323          	sb	a3,-122(s0)
    80002260:	21067663          	bgeu	a2,a6,8000246c <__printf+0x5e4>
    80002264:	02079793          	slli	a5,a5,0x20
    80002268:	0207d793          	srli	a5,a5,0x20
    8000226c:	00fd8db3          	add	s11,s11,a5
    80002270:	000dc683          	lbu	a3,0(s11)
    80002274:	00800793          	li	a5,8
    80002278:	00700c93          	li	s9,7
    8000227c:	f8d403a3          	sb	a3,-121(s0)
    80002280:	00075c63          	bgez	a4,80002298 <__printf+0x410>
    80002284:	f9040713          	addi	a4,s0,-112
    80002288:	00f70733          	add	a4,a4,a5
    8000228c:	02d00693          	li	a3,45
    80002290:	fed70823          	sb	a3,-16(a4)
    80002294:	00078c93          	mv	s9,a5
    80002298:	f8040793          	addi	a5,s0,-128
    8000229c:	01978cb3          	add	s9,a5,s9
    800022a0:	f7f40d13          	addi	s10,s0,-129
    800022a4:	000cc503          	lbu	a0,0(s9)
    800022a8:	fffc8c93          	addi	s9,s9,-1
    800022ac:	00000097          	auipc	ra,0x0
    800022b0:	9f8080e7          	jalr	-1544(ra) # 80001ca4 <consputc>
    800022b4:	ff9d18e3          	bne	s10,s9,800022a4 <__printf+0x41c>
    800022b8:	0100006f          	j	800022c8 <__printf+0x440>
    800022bc:	00000097          	auipc	ra,0x0
    800022c0:	9e8080e7          	jalr	-1560(ra) # 80001ca4 <consputc>
    800022c4:	000c8493          	mv	s1,s9
    800022c8:	00094503          	lbu	a0,0(s2)
    800022cc:	c60510e3          	bnez	a0,80001f2c <__printf+0xa4>
    800022d0:	e40c0ee3          	beqz	s8,8000212c <__printf+0x2a4>
    800022d4:	00003517          	auipc	a0,0x3
    800022d8:	1bc50513          	addi	a0,a0,444 # 80005490 <pr>
    800022dc:	00001097          	auipc	ra,0x1
    800022e0:	94c080e7          	jalr	-1716(ra) # 80002c28 <release>
    800022e4:	e49ff06f          	j	8000212c <__printf+0x2a4>
    800022e8:	f7843783          	ld	a5,-136(s0)
    800022ec:	03000513          	li	a0,48
    800022f0:	01000d13          	li	s10,16
    800022f4:	00878713          	addi	a4,a5,8
    800022f8:	0007bc83          	ld	s9,0(a5)
    800022fc:	f6e43c23          	sd	a4,-136(s0)
    80002300:	00000097          	auipc	ra,0x0
    80002304:	9a4080e7          	jalr	-1628(ra) # 80001ca4 <consputc>
    80002308:	07800513          	li	a0,120
    8000230c:	00000097          	auipc	ra,0x0
    80002310:	998080e7          	jalr	-1640(ra) # 80001ca4 <consputc>
    80002314:	00002d97          	auipc	s11,0x2
    80002318:	e64d8d93          	addi	s11,s11,-412 # 80004178 <digits>
    8000231c:	03ccd793          	srli	a5,s9,0x3c
    80002320:	00fd87b3          	add	a5,s11,a5
    80002324:	0007c503          	lbu	a0,0(a5)
    80002328:	fffd0d1b          	addiw	s10,s10,-1
    8000232c:	004c9c93          	slli	s9,s9,0x4
    80002330:	00000097          	auipc	ra,0x0
    80002334:	974080e7          	jalr	-1676(ra) # 80001ca4 <consputc>
    80002338:	fe0d12e3          	bnez	s10,8000231c <__printf+0x494>
    8000233c:	f8dff06f          	j	800022c8 <__printf+0x440>
    80002340:	f7843783          	ld	a5,-136(s0)
    80002344:	0007bc83          	ld	s9,0(a5)
    80002348:	00878793          	addi	a5,a5,8
    8000234c:	f6f43c23          	sd	a5,-136(s0)
    80002350:	000c9a63          	bnez	s9,80002364 <__printf+0x4dc>
    80002354:	1080006f          	j	8000245c <__printf+0x5d4>
    80002358:	001c8c93          	addi	s9,s9,1
    8000235c:	00000097          	auipc	ra,0x0
    80002360:	948080e7          	jalr	-1720(ra) # 80001ca4 <consputc>
    80002364:	000cc503          	lbu	a0,0(s9)
    80002368:	fe0518e3          	bnez	a0,80002358 <__printf+0x4d0>
    8000236c:	f5dff06f          	j	800022c8 <__printf+0x440>
    80002370:	02500513          	li	a0,37
    80002374:	00000097          	auipc	ra,0x0
    80002378:	930080e7          	jalr	-1744(ra) # 80001ca4 <consputc>
    8000237c:	000c8513          	mv	a0,s9
    80002380:	00000097          	auipc	ra,0x0
    80002384:	924080e7          	jalr	-1756(ra) # 80001ca4 <consputc>
    80002388:	f41ff06f          	j	800022c8 <__printf+0x440>
    8000238c:	02500513          	li	a0,37
    80002390:	00000097          	auipc	ra,0x0
    80002394:	914080e7          	jalr	-1772(ra) # 80001ca4 <consputc>
    80002398:	f31ff06f          	j	800022c8 <__printf+0x440>
    8000239c:	00030513          	mv	a0,t1
    800023a0:	00000097          	auipc	ra,0x0
    800023a4:	7bc080e7          	jalr	1980(ra) # 80002b5c <acquire>
    800023a8:	b4dff06f          	j	80001ef4 <__printf+0x6c>
    800023ac:	40c0053b          	negw	a0,a2
    800023b0:	00a00713          	li	a4,10
    800023b4:	02e576bb          	remuw	a3,a0,a4
    800023b8:	00002d97          	auipc	s11,0x2
    800023bc:	dc0d8d93          	addi	s11,s11,-576 # 80004178 <digits>
    800023c0:	ff700593          	li	a1,-9
    800023c4:	02069693          	slli	a3,a3,0x20
    800023c8:	0206d693          	srli	a3,a3,0x20
    800023cc:	00dd86b3          	add	a3,s11,a3
    800023d0:	0006c683          	lbu	a3,0(a3)
    800023d4:	02e557bb          	divuw	a5,a0,a4
    800023d8:	f8d40023          	sb	a3,-128(s0)
    800023dc:	10b65e63          	bge	a2,a1,800024f8 <__printf+0x670>
    800023e0:	06300593          	li	a1,99
    800023e4:	02e7f6bb          	remuw	a3,a5,a4
    800023e8:	02069693          	slli	a3,a3,0x20
    800023ec:	0206d693          	srli	a3,a3,0x20
    800023f0:	00dd86b3          	add	a3,s11,a3
    800023f4:	0006c683          	lbu	a3,0(a3)
    800023f8:	02e7d73b          	divuw	a4,a5,a4
    800023fc:	00200793          	li	a5,2
    80002400:	f8d400a3          	sb	a3,-127(s0)
    80002404:	bca5ece3          	bltu	a1,a0,80001fdc <__printf+0x154>
    80002408:	ce5ff06f          	j	800020ec <__printf+0x264>
    8000240c:	40e007bb          	negw	a5,a4
    80002410:	00002d97          	auipc	s11,0x2
    80002414:	d68d8d93          	addi	s11,s11,-664 # 80004178 <digits>
    80002418:	00f7f693          	andi	a3,a5,15
    8000241c:	00dd86b3          	add	a3,s11,a3
    80002420:	0006c583          	lbu	a1,0(a3)
    80002424:	ff100613          	li	a2,-15
    80002428:	0047d69b          	srliw	a3,a5,0x4
    8000242c:	f8b40023          	sb	a1,-128(s0)
    80002430:	0047d59b          	srliw	a1,a5,0x4
    80002434:	0ac75e63          	bge	a4,a2,800024f0 <__printf+0x668>
    80002438:	00f6f693          	andi	a3,a3,15
    8000243c:	00dd86b3          	add	a3,s11,a3
    80002440:	0006c603          	lbu	a2,0(a3)
    80002444:	00f00693          	li	a3,15
    80002448:	0087d79b          	srliw	a5,a5,0x8
    8000244c:	f8c400a3          	sb	a2,-127(s0)
    80002450:	d8b6e4e3          	bltu	a3,a1,800021d8 <__printf+0x350>
    80002454:	00200793          	li	a5,2
    80002458:	e2dff06f          	j	80002284 <__printf+0x3fc>
    8000245c:	00002c97          	auipc	s9,0x2
    80002460:	cfcc8c93          	addi	s9,s9,-772 # 80004158 <CONSOLE_STATUS+0x148>
    80002464:	02800513          	li	a0,40
    80002468:	ef1ff06f          	j	80002358 <__printf+0x4d0>
    8000246c:	00700793          	li	a5,7
    80002470:	00600c93          	li	s9,6
    80002474:	e0dff06f          	j	80002280 <__printf+0x3f8>
    80002478:	00700793          	li	a5,7
    8000247c:	00600c93          	li	s9,6
    80002480:	c69ff06f          	j	800020e8 <__printf+0x260>
    80002484:	00300793          	li	a5,3
    80002488:	00200c93          	li	s9,2
    8000248c:	c5dff06f          	j	800020e8 <__printf+0x260>
    80002490:	00300793          	li	a5,3
    80002494:	00200c93          	li	s9,2
    80002498:	de9ff06f          	j	80002280 <__printf+0x3f8>
    8000249c:	00400793          	li	a5,4
    800024a0:	00300c93          	li	s9,3
    800024a4:	dddff06f          	j	80002280 <__printf+0x3f8>
    800024a8:	00400793          	li	a5,4
    800024ac:	00300c93          	li	s9,3
    800024b0:	c39ff06f          	j	800020e8 <__printf+0x260>
    800024b4:	00500793          	li	a5,5
    800024b8:	00400c93          	li	s9,4
    800024bc:	c2dff06f          	j	800020e8 <__printf+0x260>
    800024c0:	00500793          	li	a5,5
    800024c4:	00400c93          	li	s9,4
    800024c8:	db9ff06f          	j	80002280 <__printf+0x3f8>
    800024cc:	00600793          	li	a5,6
    800024d0:	00500c93          	li	s9,5
    800024d4:	dadff06f          	j	80002280 <__printf+0x3f8>
    800024d8:	00600793          	li	a5,6
    800024dc:	00500c93          	li	s9,5
    800024e0:	c09ff06f          	j	800020e8 <__printf+0x260>
    800024e4:	00800793          	li	a5,8
    800024e8:	00700c93          	li	s9,7
    800024ec:	bfdff06f          	j	800020e8 <__printf+0x260>
    800024f0:	00100793          	li	a5,1
    800024f4:	d91ff06f          	j	80002284 <__printf+0x3fc>
    800024f8:	00100793          	li	a5,1
    800024fc:	bf1ff06f          	j	800020ec <__printf+0x264>
    80002500:	00900793          	li	a5,9
    80002504:	00800c93          	li	s9,8
    80002508:	be1ff06f          	j	800020e8 <__printf+0x260>
    8000250c:	00002517          	auipc	a0,0x2
    80002510:	c5450513          	addi	a0,a0,-940 # 80004160 <CONSOLE_STATUS+0x150>
    80002514:	00000097          	auipc	ra,0x0
    80002518:	918080e7          	jalr	-1768(ra) # 80001e2c <panic>

000000008000251c <printfinit>:
    8000251c:	fe010113          	addi	sp,sp,-32
    80002520:	00813823          	sd	s0,16(sp)
    80002524:	00913423          	sd	s1,8(sp)
    80002528:	00113c23          	sd	ra,24(sp)
    8000252c:	02010413          	addi	s0,sp,32
    80002530:	00003497          	auipc	s1,0x3
    80002534:	f6048493          	addi	s1,s1,-160 # 80005490 <pr>
    80002538:	00048513          	mv	a0,s1
    8000253c:	00002597          	auipc	a1,0x2
    80002540:	c3458593          	addi	a1,a1,-972 # 80004170 <CONSOLE_STATUS+0x160>
    80002544:	00000097          	auipc	ra,0x0
    80002548:	5f4080e7          	jalr	1524(ra) # 80002b38 <initlock>
    8000254c:	01813083          	ld	ra,24(sp)
    80002550:	01013403          	ld	s0,16(sp)
    80002554:	0004ac23          	sw	zero,24(s1)
    80002558:	00813483          	ld	s1,8(sp)
    8000255c:	02010113          	addi	sp,sp,32
    80002560:	00008067          	ret

0000000080002564 <uartinit>:
    80002564:	ff010113          	addi	sp,sp,-16
    80002568:	00813423          	sd	s0,8(sp)
    8000256c:	01010413          	addi	s0,sp,16
    80002570:	100007b7          	lui	a5,0x10000
    80002574:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80002578:	f8000713          	li	a4,-128
    8000257c:	00e781a3          	sb	a4,3(a5)
    80002580:	00300713          	li	a4,3
    80002584:	00e78023          	sb	a4,0(a5)
    80002588:	000780a3          	sb	zero,1(a5)
    8000258c:	00e781a3          	sb	a4,3(a5)
    80002590:	00700693          	li	a3,7
    80002594:	00d78123          	sb	a3,2(a5)
    80002598:	00e780a3          	sb	a4,1(a5)
    8000259c:	00813403          	ld	s0,8(sp)
    800025a0:	01010113          	addi	sp,sp,16
    800025a4:	00008067          	ret

00000000800025a8 <uartputc>:
    800025a8:	00002797          	auipc	a5,0x2
    800025ac:	cb87a783          	lw	a5,-840(a5) # 80004260 <panicked>
    800025b0:	00078463          	beqz	a5,800025b8 <uartputc+0x10>
    800025b4:	0000006f          	j	800025b4 <uartputc+0xc>
    800025b8:	fd010113          	addi	sp,sp,-48
    800025bc:	02813023          	sd	s0,32(sp)
    800025c0:	00913c23          	sd	s1,24(sp)
    800025c4:	01213823          	sd	s2,16(sp)
    800025c8:	01313423          	sd	s3,8(sp)
    800025cc:	02113423          	sd	ra,40(sp)
    800025d0:	03010413          	addi	s0,sp,48
    800025d4:	00002917          	auipc	s2,0x2
    800025d8:	c9490913          	addi	s2,s2,-876 # 80004268 <uart_tx_r>
    800025dc:	00093783          	ld	a5,0(s2)
    800025e0:	00002497          	auipc	s1,0x2
    800025e4:	c9048493          	addi	s1,s1,-880 # 80004270 <uart_tx_w>
    800025e8:	0004b703          	ld	a4,0(s1)
    800025ec:	02078693          	addi	a3,a5,32
    800025f0:	00050993          	mv	s3,a0
    800025f4:	02e69c63          	bne	a3,a4,8000262c <uartputc+0x84>
    800025f8:	00001097          	auipc	ra,0x1
    800025fc:	834080e7          	jalr	-1996(ra) # 80002e2c <push_on>
    80002600:	00093783          	ld	a5,0(s2)
    80002604:	0004b703          	ld	a4,0(s1)
    80002608:	02078793          	addi	a5,a5,32
    8000260c:	00e79463          	bne	a5,a4,80002614 <uartputc+0x6c>
    80002610:	0000006f          	j	80002610 <uartputc+0x68>
    80002614:	00001097          	auipc	ra,0x1
    80002618:	88c080e7          	jalr	-1908(ra) # 80002ea0 <pop_on>
    8000261c:	00093783          	ld	a5,0(s2)
    80002620:	0004b703          	ld	a4,0(s1)
    80002624:	02078693          	addi	a3,a5,32
    80002628:	fce688e3          	beq	a3,a4,800025f8 <uartputc+0x50>
    8000262c:	01f77693          	andi	a3,a4,31
    80002630:	00003597          	auipc	a1,0x3
    80002634:	e8058593          	addi	a1,a1,-384 # 800054b0 <uart_tx_buf>
    80002638:	00d586b3          	add	a3,a1,a3
    8000263c:	00170713          	addi	a4,a4,1
    80002640:	01368023          	sb	s3,0(a3)
    80002644:	00e4b023          	sd	a4,0(s1)
    80002648:	10000637          	lui	a2,0x10000
    8000264c:	02f71063          	bne	a4,a5,8000266c <uartputc+0xc4>
    80002650:	0340006f          	j	80002684 <uartputc+0xdc>
    80002654:	00074703          	lbu	a4,0(a4)
    80002658:	00f93023          	sd	a5,0(s2)
    8000265c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80002660:	00093783          	ld	a5,0(s2)
    80002664:	0004b703          	ld	a4,0(s1)
    80002668:	00f70e63          	beq	a4,a5,80002684 <uartputc+0xdc>
    8000266c:	00564683          	lbu	a3,5(a2)
    80002670:	01f7f713          	andi	a4,a5,31
    80002674:	00e58733          	add	a4,a1,a4
    80002678:	0206f693          	andi	a3,a3,32
    8000267c:	00178793          	addi	a5,a5,1
    80002680:	fc069ae3          	bnez	a3,80002654 <uartputc+0xac>
    80002684:	02813083          	ld	ra,40(sp)
    80002688:	02013403          	ld	s0,32(sp)
    8000268c:	01813483          	ld	s1,24(sp)
    80002690:	01013903          	ld	s2,16(sp)
    80002694:	00813983          	ld	s3,8(sp)
    80002698:	03010113          	addi	sp,sp,48
    8000269c:	00008067          	ret

00000000800026a0 <uartputc_sync>:
    800026a0:	ff010113          	addi	sp,sp,-16
    800026a4:	00813423          	sd	s0,8(sp)
    800026a8:	01010413          	addi	s0,sp,16
    800026ac:	00002717          	auipc	a4,0x2
    800026b0:	bb472703          	lw	a4,-1100(a4) # 80004260 <panicked>
    800026b4:	02071663          	bnez	a4,800026e0 <uartputc_sync+0x40>
    800026b8:	00050793          	mv	a5,a0
    800026bc:	100006b7          	lui	a3,0x10000
    800026c0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    800026c4:	02077713          	andi	a4,a4,32
    800026c8:	fe070ce3          	beqz	a4,800026c0 <uartputc_sync+0x20>
    800026cc:	0ff7f793          	andi	a5,a5,255
    800026d0:	00f68023          	sb	a5,0(a3)
    800026d4:	00813403          	ld	s0,8(sp)
    800026d8:	01010113          	addi	sp,sp,16
    800026dc:	00008067          	ret
    800026e0:	0000006f          	j	800026e0 <uartputc_sync+0x40>

00000000800026e4 <uartstart>:
    800026e4:	ff010113          	addi	sp,sp,-16
    800026e8:	00813423          	sd	s0,8(sp)
    800026ec:	01010413          	addi	s0,sp,16
    800026f0:	00002617          	auipc	a2,0x2
    800026f4:	b7860613          	addi	a2,a2,-1160 # 80004268 <uart_tx_r>
    800026f8:	00002517          	auipc	a0,0x2
    800026fc:	b7850513          	addi	a0,a0,-1160 # 80004270 <uart_tx_w>
    80002700:	00063783          	ld	a5,0(a2)
    80002704:	00053703          	ld	a4,0(a0)
    80002708:	04f70263          	beq	a4,a5,8000274c <uartstart+0x68>
    8000270c:	100005b7          	lui	a1,0x10000
    80002710:	00003817          	auipc	a6,0x3
    80002714:	da080813          	addi	a6,a6,-608 # 800054b0 <uart_tx_buf>
    80002718:	01c0006f          	j	80002734 <uartstart+0x50>
    8000271c:	0006c703          	lbu	a4,0(a3)
    80002720:	00f63023          	sd	a5,0(a2)
    80002724:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002728:	00063783          	ld	a5,0(a2)
    8000272c:	00053703          	ld	a4,0(a0)
    80002730:	00f70e63          	beq	a4,a5,8000274c <uartstart+0x68>
    80002734:	01f7f713          	andi	a4,a5,31
    80002738:	00e806b3          	add	a3,a6,a4
    8000273c:	0055c703          	lbu	a4,5(a1)
    80002740:	00178793          	addi	a5,a5,1
    80002744:	02077713          	andi	a4,a4,32
    80002748:	fc071ae3          	bnez	a4,8000271c <uartstart+0x38>
    8000274c:	00813403          	ld	s0,8(sp)
    80002750:	01010113          	addi	sp,sp,16
    80002754:	00008067          	ret

0000000080002758 <uartgetc>:
    80002758:	ff010113          	addi	sp,sp,-16
    8000275c:	00813423          	sd	s0,8(sp)
    80002760:	01010413          	addi	s0,sp,16
    80002764:	10000737          	lui	a4,0x10000
    80002768:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000276c:	0017f793          	andi	a5,a5,1
    80002770:	00078c63          	beqz	a5,80002788 <uartgetc+0x30>
    80002774:	00074503          	lbu	a0,0(a4)
    80002778:	0ff57513          	andi	a0,a0,255
    8000277c:	00813403          	ld	s0,8(sp)
    80002780:	01010113          	addi	sp,sp,16
    80002784:	00008067          	ret
    80002788:	fff00513          	li	a0,-1
    8000278c:	ff1ff06f          	j	8000277c <uartgetc+0x24>

0000000080002790 <uartintr>:
    80002790:	100007b7          	lui	a5,0x10000
    80002794:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80002798:	0017f793          	andi	a5,a5,1
    8000279c:	0a078463          	beqz	a5,80002844 <uartintr+0xb4>
    800027a0:	fe010113          	addi	sp,sp,-32
    800027a4:	00813823          	sd	s0,16(sp)
    800027a8:	00913423          	sd	s1,8(sp)
    800027ac:	00113c23          	sd	ra,24(sp)
    800027b0:	02010413          	addi	s0,sp,32
    800027b4:	100004b7          	lui	s1,0x10000
    800027b8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    800027bc:	0ff57513          	andi	a0,a0,255
    800027c0:	fffff097          	auipc	ra,0xfffff
    800027c4:	534080e7          	jalr	1332(ra) # 80001cf4 <consoleintr>
    800027c8:	0054c783          	lbu	a5,5(s1)
    800027cc:	0017f793          	andi	a5,a5,1
    800027d0:	fe0794e3          	bnez	a5,800027b8 <uartintr+0x28>
    800027d4:	00002617          	auipc	a2,0x2
    800027d8:	a9460613          	addi	a2,a2,-1388 # 80004268 <uart_tx_r>
    800027dc:	00002517          	auipc	a0,0x2
    800027e0:	a9450513          	addi	a0,a0,-1388 # 80004270 <uart_tx_w>
    800027e4:	00063783          	ld	a5,0(a2)
    800027e8:	00053703          	ld	a4,0(a0)
    800027ec:	04f70263          	beq	a4,a5,80002830 <uartintr+0xa0>
    800027f0:	100005b7          	lui	a1,0x10000
    800027f4:	00003817          	auipc	a6,0x3
    800027f8:	cbc80813          	addi	a6,a6,-836 # 800054b0 <uart_tx_buf>
    800027fc:	01c0006f          	j	80002818 <uartintr+0x88>
    80002800:	0006c703          	lbu	a4,0(a3)
    80002804:	00f63023          	sd	a5,0(a2)
    80002808:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000280c:	00063783          	ld	a5,0(a2)
    80002810:	00053703          	ld	a4,0(a0)
    80002814:	00f70e63          	beq	a4,a5,80002830 <uartintr+0xa0>
    80002818:	01f7f713          	andi	a4,a5,31
    8000281c:	00e806b3          	add	a3,a6,a4
    80002820:	0055c703          	lbu	a4,5(a1)
    80002824:	00178793          	addi	a5,a5,1
    80002828:	02077713          	andi	a4,a4,32
    8000282c:	fc071ae3          	bnez	a4,80002800 <uartintr+0x70>
    80002830:	01813083          	ld	ra,24(sp)
    80002834:	01013403          	ld	s0,16(sp)
    80002838:	00813483          	ld	s1,8(sp)
    8000283c:	02010113          	addi	sp,sp,32
    80002840:	00008067          	ret
    80002844:	00002617          	auipc	a2,0x2
    80002848:	a2460613          	addi	a2,a2,-1500 # 80004268 <uart_tx_r>
    8000284c:	00002517          	auipc	a0,0x2
    80002850:	a2450513          	addi	a0,a0,-1500 # 80004270 <uart_tx_w>
    80002854:	00063783          	ld	a5,0(a2)
    80002858:	00053703          	ld	a4,0(a0)
    8000285c:	04f70263          	beq	a4,a5,800028a0 <uartintr+0x110>
    80002860:	100005b7          	lui	a1,0x10000
    80002864:	00003817          	auipc	a6,0x3
    80002868:	c4c80813          	addi	a6,a6,-948 # 800054b0 <uart_tx_buf>
    8000286c:	01c0006f          	j	80002888 <uartintr+0xf8>
    80002870:	0006c703          	lbu	a4,0(a3)
    80002874:	00f63023          	sd	a5,0(a2)
    80002878:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000287c:	00063783          	ld	a5,0(a2)
    80002880:	00053703          	ld	a4,0(a0)
    80002884:	02f70063          	beq	a4,a5,800028a4 <uartintr+0x114>
    80002888:	01f7f713          	andi	a4,a5,31
    8000288c:	00e806b3          	add	a3,a6,a4
    80002890:	0055c703          	lbu	a4,5(a1)
    80002894:	00178793          	addi	a5,a5,1
    80002898:	02077713          	andi	a4,a4,32
    8000289c:	fc071ae3          	bnez	a4,80002870 <uartintr+0xe0>
    800028a0:	00008067          	ret
    800028a4:	00008067          	ret

00000000800028a8 <kinit>:
    800028a8:	fc010113          	addi	sp,sp,-64
    800028ac:	02913423          	sd	s1,40(sp)
    800028b0:	fffff7b7          	lui	a5,0xfffff
    800028b4:	00004497          	auipc	s1,0x4
    800028b8:	c1b48493          	addi	s1,s1,-997 # 800064cf <end+0xfff>
    800028bc:	02813823          	sd	s0,48(sp)
    800028c0:	01313c23          	sd	s3,24(sp)
    800028c4:	00f4f4b3          	and	s1,s1,a5
    800028c8:	02113c23          	sd	ra,56(sp)
    800028cc:	03213023          	sd	s2,32(sp)
    800028d0:	01413823          	sd	s4,16(sp)
    800028d4:	01513423          	sd	s5,8(sp)
    800028d8:	04010413          	addi	s0,sp,64
    800028dc:	000017b7          	lui	a5,0x1
    800028e0:	01100993          	li	s3,17
    800028e4:	00f487b3          	add	a5,s1,a5
    800028e8:	01b99993          	slli	s3,s3,0x1b
    800028ec:	06f9e063          	bltu	s3,a5,8000294c <kinit+0xa4>
    800028f0:	00003a97          	auipc	s5,0x3
    800028f4:	be0a8a93          	addi	s5,s5,-1056 # 800054d0 <end>
    800028f8:	0754ec63          	bltu	s1,s5,80002970 <kinit+0xc8>
    800028fc:	0734fa63          	bgeu	s1,s3,80002970 <kinit+0xc8>
    80002900:	00088a37          	lui	s4,0x88
    80002904:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80002908:	00002917          	auipc	s2,0x2
    8000290c:	97090913          	addi	s2,s2,-1680 # 80004278 <kmem>
    80002910:	00ca1a13          	slli	s4,s4,0xc
    80002914:	0140006f          	j	80002928 <kinit+0x80>
    80002918:	000017b7          	lui	a5,0x1
    8000291c:	00f484b3          	add	s1,s1,a5
    80002920:	0554e863          	bltu	s1,s5,80002970 <kinit+0xc8>
    80002924:	0534f663          	bgeu	s1,s3,80002970 <kinit+0xc8>
    80002928:	00001637          	lui	a2,0x1
    8000292c:	00100593          	li	a1,1
    80002930:	00048513          	mv	a0,s1
    80002934:	00000097          	auipc	ra,0x0
    80002938:	5e4080e7          	jalr	1508(ra) # 80002f18 <__memset>
    8000293c:	00093783          	ld	a5,0(s2)
    80002940:	00f4b023          	sd	a5,0(s1)
    80002944:	00993023          	sd	s1,0(s2)
    80002948:	fd4498e3          	bne	s1,s4,80002918 <kinit+0x70>
    8000294c:	03813083          	ld	ra,56(sp)
    80002950:	03013403          	ld	s0,48(sp)
    80002954:	02813483          	ld	s1,40(sp)
    80002958:	02013903          	ld	s2,32(sp)
    8000295c:	01813983          	ld	s3,24(sp)
    80002960:	01013a03          	ld	s4,16(sp)
    80002964:	00813a83          	ld	s5,8(sp)
    80002968:	04010113          	addi	sp,sp,64
    8000296c:	00008067          	ret
    80002970:	00002517          	auipc	a0,0x2
    80002974:	82050513          	addi	a0,a0,-2016 # 80004190 <digits+0x18>
    80002978:	fffff097          	auipc	ra,0xfffff
    8000297c:	4b4080e7          	jalr	1204(ra) # 80001e2c <panic>

0000000080002980 <freerange>:
    80002980:	fc010113          	addi	sp,sp,-64
    80002984:	000017b7          	lui	a5,0x1
    80002988:	02913423          	sd	s1,40(sp)
    8000298c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80002990:	009504b3          	add	s1,a0,s1
    80002994:	fffff537          	lui	a0,0xfffff
    80002998:	02813823          	sd	s0,48(sp)
    8000299c:	02113c23          	sd	ra,56(sp)
    800029a0:	03213023          	sd	s2,32(sp)
    800029a4:	01313c23          	sd	s3,24(sp)
    800029a8:	01413823          	sd	s4,16(sp)
    800029ac:	01513423          	sd	s5,8(sp)
    800029b0:	01613023          	sd	s6,0(sp)
    800029b4:	04010413          	addi	s0,sp,64
    800029b8:	00a4f4b3          	and	s1,s1,a0
    800029bc:	00f487b3          	add	a5,s1,a5
    800029c0:	06f5e463          	bltu	a1,a5,80002a28 <freerange+0xa8>
    800029c4:	00003a97          	auipc	s5,0x3
    800029c8:	b0ca8a93          	addi	s5,s5,-1268 # 800054d0 <end>
    800029cc:	0954e263          	bltu	s1,s5,80002a50 <freerange+0xd0>
    800029d0:	01100993          	li	s3,17
    800029d4:	01b99993          	slli	s3,s3,0x1b
    800029d8:	0734fc63          	bgeu	s1,s3,80002a50 <freerange+0xd0>
    800029dc:	00058a13          	mv	s4,a1
    800029e0:	00002917          	auipc	s2,0x2
    800029e4:	89890913          	addi	s2,s2,-1896 # 80004278 <kmem>
    800029e8:	00002b37          	lui	s6,0x2
    800029ec:	0140006f          	j	80002a00 <freerange+0x80>
    800029f0:	000017b7          	lui	a5,0x1
    800029f4:	00f484b3          	add	s1,s1,a5
    800029f8:	0554ec63          	bltu	s1,s5,80002a50 <freerange+0xd0>
    800029fc:	0534fa63          	bgeu	s1,s3,80002a50 <freerange+0xd0>
    80002a00:	00001637          	lui	a2,0x1
    80002a04:	00100593          	li	a1,1
    80002a08:	00048513          	mv	a0,s1
    80002a0c:	00000097          	auipc	ra,0x0
    80002a10:	50c080e7          	jalr	1292(ra) # 80002f18 <__memset>
    80002a14:	00093703          	ld	a4,0(s2)
    80002a18:	016487b3          	add	a5,s1,s6
    80002a1c:	00e4b023          	sd	a4,0(s1)
    80002a20:	00993023          	sd	s1,0(s2)
    80002a24:	fcfa76e3          	bgeu	s4,a5,800029f0 <freerange+0x70>
    80002a28:	03813083          	ld	ra,56(sp)
    80002a2c:	03013403          	ld	s0,48(sp)
    80002a30:	02813483          	ld	s1,40(sp)
    80002a34:	02013903          	ld	s2,32(sp)
    80002a38:	01813983          	ld	s3,24(sp)
    80002a3c:	01013a03          	ld	s4,16(sp)
    80002a40:	00813a83          	ld	s5,8(sp)
    80002a44:	00013b03          	ld	s6,0(sp)
    80002a48:	04010113          	addi	sp,sp,64
    80002a4c:	00008067          	ret
    80002a50:	00001517          	auipc	a0,0x1
    80002a54:	74050513          	addi	a0,a0,1856 # 80004190 <digits+0x18>
    80002a58:	fffff097          	auipc	ra,0xfffff
    80002a5c:	3d4080e7          	jalr	980(ra) # 80001e2c <panic>

0000000080002a60 <kfree>:
    80002a60:	fe010113          	addi	sp,sp,-32
    80002a64:	00813823          	sd	s0,16(sp)
    80002a68:	00113c23          	sd	ra,24(sp)
    80002a6c:	00913423          	sd	s1,8(sp)
    80002a70:	02010413          	addi	s0,sp,32
    80002a74:	03451793          	slli	a5,a0,0x34
    80002a78:	04079c63          	bnez	a5,80002ad0 <kfree+0x70>
    80002a7c:	00003797          	auipc	a5,0x3
    80002a80:	a5478793          	addi	a5,a5,-1452 # 800054d0 <end>
    80002a84:	00050493          	mv	s1,a0
    80002a88:	04f56463          	bltu	a0,a5,80002ad0 <kfree+0x70>
    80002a8c:	01100793          	li	a5,17
    80002a90:	01b79793          	slli	a5,a5,0x1b
    80002a94:	02f57e63          	bgeu	a0,a5,80002ad0 <kfree+0x70>
    80002a98:	00001637          	lui	a2,0x1
    80002a9c:	00100593          	li	a1,1
    80002aa0:	00000097          	auipc	ra,0x0
    80002aa4:	478080e7          	jalr	1144(ra) # 80002f18 <__memset>
    80002aa8:	00001797          	auipc	a5,0x1
    80002aac:	7d078793          	addi	a5,a5,2000 # 80004278 <kmem>
    80002ab0:	0007b703          	ld	a4,0(a5)
    80002ab4:	01813083          	ld	ra,24(sp)
    80002ab8:	01013403          	ld	s0,16(sp)
    80002abc:	00e4b023          	sd	a4,0(s1)
    80002ac0:	0097b023          	sd	s1,0(a5)
    80002ac4:	00813483          	ld	s1,8(sp)
    80002ac8:	02010113          	addi	sp,sp,32
    80002acc:	00008067          	ret
    80002ad0:	00001517          	auipc	a0,0x1
    80002ad4:	6c050513          	addi	a0,a0,1728 # 80004190 <digits+0x18>
    80002ad8:	fffff097          	auipc	ra,0xfffff
    80002adc:	354080e7          	jalr	852(ra) # 80001e2c <panic>

0000000080002ae0 <kalloc>:
    80002ae0:	fe010113          	addi	sp,sp,-32
    80002ae4:	00813823          	sd	s0,16(sp)
    80002ae8:	00913423          	sd	s1,8(sp)
    80002aec:	00113c23          	sd	ra,24(sp)
    80002af0:	02010413          	addi	s0,sp,32
    80002af4:	00001797          	auipc	a5,0x1
    80002af8:	78478793          	addi	a5,a5,1924 # 80004278 <kmem>
    80002afc:	0007b483          	ld	s1,0(a5)
    80002b00:	02048063          	beqz	s1,80002b20 <kalloc+0x40>
    80002b04:	0004b703          	ld	a4,0(s1)
    80002b08:	00001637          	lui	a2,0x1
    80002b0c:	00500593          	li	a1,5
    80002b10:	00048513          	mv	a0,s1
    80002b14:	00e7b023          	sd	a4,0(a5)
    80002b18:	00000097          	auipc	ra,0x0
    80002b1c:	400080e7          	jalr	1024(ra) # 80002f18 <__memset>
    80002b20:	01813083          	ld	ra,24(sp)
    80002b24:	01013403          	ld	s0,16(sp)
    80002b28:	00048513          	mv	a0,s1
    80002b2c:	00813483          	ld	s1,8(sp)
    80002b30:	02010113          	addi	sp,sp,32
    80002b34:	00008067          	ret

0000000080002b38 <initlock>:
    80002b38:	ff010113          	addi	sp,sp,-16
    80002b3c:	00813423          	sd	s0,8(sp)
    80002b40:	01010413          	addi	s0,sp,16
    80002b44:	00813403          	ld	s0,8(sp)
    80002b48:	00b53423          	sd	a1,8(a0)
    80002b4c:	00052023          	sw	zero,0(a0)
    80002b50:	00053823          	sd	zero,16(a0)
    80002b54:	01010113          	addi	sp,sp,16
    80002b58:	00008067          	ret

0000000080002b5c <acquire>:
    80002b5c:	fe010113          	addi	sp,sp,-32
    80002b60:	00813823          	sd	s0,16(sp)
    80002b64:	00913423          	sd	s1,8(sp)
    80002b68:	00113c23          	sd	ra,24(sp)
    80002b6c:	01213023          	sd	s2,0(sp)
    80002b70:	02010413          	addi	s0,sp,32
    80002b74:	00050493          	mv	s1,a0
    80002b78:	10002973          	csrr	s2,sstatus
    80002b7c:	100027f3          	csrr	a5,sstatus
    80002b80:	ffd7f793          	andi	a5,a5,-3
    80002b84:	10079073          	csrw	sstatus,a5
    80002b88:	fffff097          	auipc	ra,0xfffff
    80002b8c:	8e8080e7          	jalr	-1816(ra) # 80001470 <mycpu>
    80002b90:	07852783          	lw	a5,120(a0)
    80002b94:	06078e63          	beqz	a5,80002c10 <acquire+0xb4>
    80002b98:	fffff097          	auipc	ra,0xfffff
    80002b9c:	8d8080e7          	jalr	-1832(ra) # 80001470 <mycpu>
    80002ba0:	07852783          	lw	a5,120(a0)
    80002ba4:	0004a703          	lw	a4,0(s1)
    80002ba8:	0017879b          	addiw	a5,a5,1
    80002bac:	06f52c23          	sw	a5,120(a0)
    80002bb0:	04071063          	bnez	a4,80002bf0 <acquire+0x94>
    80002bb4:	00100713          	li	a4,1
    80002bb8:	00070793          	mv	a5,a4
    80002bbc:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80002bc0:	0007879b          	sext.w	a5,a5
    80002bc4:	fe079ae3          	bnez	a5,80002bb8 <acquire+0x5c>
    80002bc8:	0ff0000f          	fence
    80002bcc:	fffff097          	auipc	ra,0xfffff
    80002bd0:	8a4080e7          	jalr	-1884(ra) # 80001470 <mycpu>
    80002bd4:	01813083          	ld	ra,24(sp)
    80002bd8:	01013403          	ld	s0,16(sp)
    80002bdc:	00a4b823          	sd	a0,16(s1)
    80002be0:	00013903          	ld	s2,0(sp)
    80002be4:	00813483          	ld	s1,8(sp)
    80002be8:	02010113          	addi	sp,sp,32
    80002bec:	00008067          	ret
    80002bf0:	0104b903          	ld	s2,16(s1)
    80002bf4:	fffff097          	auipc	ra,0xfffff
    80002bf8:	87c080e7          	jalr	-1924(ra) # 80001470 <mycpu>
    80002bfc:	faa91ce3          	bne	s2,a0,80002bb4 <acquire+0x58>
    80002c00:	00001517          	auipc	a0,0x1
    80002c04:	59850513          	addi	a0,a0,1432 # 80004198 <digits+0x20>
    80002c08:	fffff097          	auipc	ra,0xfffff
    80002c0c:	224080e7          	jalr	548(ra) # 80001e2c <panic>
    80002c10:	00195913          	srli	s2,s2,0x1
    80002c14:	fffff097          	auipc	ra,0xfffff
    80002c18:	85c080e7          	jalr	-1956(ra) # 80001470 <mycpu>
    80002c1c:	00197913          	andi	s2,s2,1
    80002c20:	07252e23          	sw	s2,124(a0)
    80002c24:	f75ff06f          	j	80002b98 <acquire+0x3c>

0000000080002c28 <release>:
    80002c28:	fe010113          	addi	sp,sp,-32
    80002c2c:	00813823          	sd	s0,16(sp)
    80002c30:	00113c23          	sd	ra,24(sp)
    80002c34:	00913423          	sd	s1,8(sp)
    80002c38:	01213023          	sd	s2,0(sp)
    80002c3c:	02010413          	addi	s0,sp,32
    80002c40:	00052783          	lw	a5,0(a0)
    80002c44:	00079a63          	bnez	a5,80002c58 <release+0x30>
    80002c48:	00001517          	auipc	a0,0x1
    80002c4c:	55850513          	addi	a0,a0,1368 # 800041a0 <digits+0x28>
    80002c50:	fffff097          	auipc	ra,0xfffff
    80002c54:	1dc080e7          	jalr	476(ra) # 80001e2c <panic>
    80002c58:	01053903          	ld	s2,16(a0)
    80002c5c:	00050493          	mv	s1,a0
    80002c60:	fffff097          	auipc	ra,0xfffff
    80002c64:	810080e7          	jalr	-2032(ra) # 80001470 <mycpu>
    80002c68:	fea910e3          	bne	s2,a0,80002c48 <release+0x20>
    80002c6c:	0004b823          	sd	zero,16(s1)
    80002c70:	0ff0000f          	fence
    80002c74:	0f50000f          	fence	iorw,ow
    80002c78:	0804a02f          	amoswap.w	zero,zero,(s1)
    80002c7c:	ffffe097          	auipc	ra,0xffffe
    80002c80:	7f4080e7          	jalr	2036(ra) # 80001470 <mycpu>
    80002c84:	100027f3          	csrr	a5,sstatus
    80002c88:	0027f793          	andi	a5,a5,2
    80002c8c:	04079a63          	bnez	a5,80002ce0 <release+0xb8>
    80002c90:	07852783          	lw	a5,120(a0)
    80002c94:	02f05e63          	blez	a5,80002cd0 <release+0xa8>
    80002c98:	fff7871b          	addiw	a4,a5,-1
    80002c9c:	06e52c23          	sw	a4,120(a0)
    80002ca0:	00071c63          	bnez	a4,80002cb8 <release+0x90>
    80002ca4:	07c52783          	lw	a5,124(a0)
    80002ca8:	00078863          	beqz	a5,80002cb8 <release+0x90>
    80002cac:	100027f3          	csrr	a5,sstatus
    80002cb0:	0027e793          	ori	a5,a5,2
    80002cb4:	10079073          	csrw	sstatus,a5
    80002cb8:	01813083          	ld	ra,24(sp)
    80002cbc:	01013403          	ld	s0,16(sp)
    80002cc0:	00813483          	ld	s1,8(sp)
    80002cc4:	00013903          	ld	s2,0(sp)
    80002cc8:	02010113          	addi	sp,sp,32
    80002ccc:	00008067          	ret
    80002cd0:	00001517          	auipc	a0,0x1
    80002cd4:	4f050513          	addi	a0,a0,1264 # 800041c0 <digits+0x48>
    80002cd8:	fffff097          	auipc	ra,0xfffff
    80002cdc:	154080e7          	jalr	340(ra) # 80001e2c <panic>
    80002ce0:	00001517          	auipc	a0,0x1
    80002ce4:	4c850513          	addi	a0,a0,1224 # 800041a8 <digits+0x30>
    80002ce8:	fffff097          	auipc	ra,0xfffff
    80002cec:	144080e7          	jalr	324(ra) # 80001e2c <panic>

0000000080002cf0 <holding>:
    80002cf0:	00052783          	lw	a5,0(a0)
    80002cf4:	00079663          	bnez	a5,80002d00 <holding+0x10>
    80002cf8:	00000513          	li	a0,0
    80002cfc:	00008067          	ret
    80002d00:	fe010113          	addi	sp,sp,-32
    80002d04:	00813823          	sd	s0,16(sp)
    80002d08:	00913423          	sd	s1,8(sp)
    80002d0c:	00113c23          	sd	ra,24(sp)
    80002d10:	02010413          	addi	s0,sp,32
    80002d14:	01053483          	ld	s1,16(a0)
    80002d18:	ffffe097          	auipc	ra,0xffffe
    80002d1c:	758080e7          	jalr	1880(ra) # 80001470 <mycpu>
    80002d20:	01813083          	ld	ra,24(sp)
    80002d24:	01013403          	ld	s0,16(sp)
    80002d28:	40a48533          	sub	a0,s1,a0
    80002d2c:	00153513          	seqz	a0,a0
    80002d30:	00813483          	ld	s1,8(sp)
    80002d34:	02010113          	addi	sp,sp,32
    80002d38:	00008067          	ret

0000000080002d3c <push_off>:
    80002d3c:	fe010113          	addi	sp,sp,-32
    80002d40:	00813823          	sd	s0,16(sp)
    80002d44:	00113c23          	sd	ra,24(sp)
    80002d48:	00913423          	sd	s1,8(sp)
    80002d4c:	02010413          	addi	s0,sp,32
    80002d50:	100024f3          	csrr	s1,sstatus
    80002d54:	100027f3          	csrr	a5,sstatus
    80002d58:	ffd7f793          	andi	a5,a5,-3
    80002d5c:	10079073          	csrw	sstatus,a5
    80002d60:	ffffe097          	auipc	ra,0xffffe
    80002d64:	710080e7          	jalr	1808(ra) # 80001470 <mycpu>
    80002d68:	07852783          	lw	a5,120(a0)
    80002d6c:	02078663          	beqz	a5,80002d98 <push_off+0x5c>
    80002d70:	ffffe097          	auipc	ra,0xffffe
    80002d74:	700080e7          	jalr	1792(ra) # 80001470 <mycpu>
    80002d78:	07852783          	lw	a5,120(a0)
    80002d7c:	01813083          	ld	ra,24(sp)
    80002d80:	01013403          	ld	s0,16(sp)
    80002d84:	0017879b          	addiw	a5,a5,1
    80002d88:	06f52c23          	sw	a5,120(a0)
    80002d8c:	00813483          	ld	s1,8(sp)
    80002d90:	02010113          	addi	sp,sp,32
    80002d94:	00008067          	ret
    80002d98:	0014d493          	srli	s1,s1,0x1
    80002d9c:	ffffe097          	auipc	ra,0xffffe
    80002da0:	6d4080e7          	jalr	1748(ra) # 80001470 <mycpu>
    80002da4:	0014f493          	andi	s1,s1,1
    80002da8:	06952e23          	sw	s1,124(a0)
    80002dac:	fc5ff06f          	j	80002d70 <push_off+0x34>

0000000080002db0 <pop_off>:
    80002db0:	ff010113          	addi	sp,sp,-16
    80002db4:	00813023          	sd	s0,0(sp)
    80002db8:	00113423          	sd	ra,8(sp)
    80002dbc:	01010413          	addi	s0,sp,16
    80002dc0:	ffffe097          	auipc	ra,0xffffe
    80002dc4:	6b0080e7          	jalr	1712(ra) # 80001470 <mycpu>
    80002dc8:	100027f3          	csrr	a5,sstatus
    80002dcc:	0027f793          	andi	a5,a5,2
    80002dd0:	04079663          	bnez	a5,80002e1c <pop_off+0x6c>
    80002dd4:	07852783          	lw	a5,120(a0)
    80002dd8:	02f05a63          	blez	a5,80002e0c <pop_off+0x5c>
    80002ddc:	fff7871b          	addiw	a4,a5,-1
    80002de0:	06e52c23          	sw	a4,120(a0)
    80002de4:	00071c63          	bnez	a4,80002dfc <pop_off+0x4c>
    80002de8:	07c52783          	lw	a5,124(a0)
    80002dec:	00078863          	beqz	a5,80002dfc <pop_off+0x4c>
    80002df0:	100027f3          	csrr	a5,sstatus
    80002df4:	0027e793          	ori	a5,a5,2
    80002df8:	10079073          	csrw	sstatus,a5
    80002dfc:	00813083          	ld	ra,8(sp)
    80002e00:	00013403          	ld	s0,0(sp)
    80002e04:	01010113          	addi	sp,sp,16
    80002e08:	00008067          	ret
    80002e0c:	00001517          	auipc	a0,0x1
    80002e10:	3b450513          	addi	a0,a0,948 # 800041c0 <digits+0x48>
    80002e14:	fffff097          	auipc	ra,0xfffff
    80002e18:	018080e7          	jalr	24(ra) # 80001e2c <panic>
    80002e1c:	00001517          	auipc	a0,0x1
    80002e20:	38c50513          	addi	a0,a0,908 # 800041a8 <digits+0x30>
    80002e24:	fffff097          	auipc	ra,0xfffff
    80002e28:	008080e7          	jalr	8(ra) # 80001e2c <panic>

0000000080002e2c <push_on>:
    80002e2c:	fe010113          	addi	sp,sp,-32
    80002e30:	00813823          	sd	s0,16(sp)
    80002e34:	00113c23          	sd	ra,24(sp)
    80002e38:	00913423          	sd	s1,8(sp)
    80002e3c:	02010413          	addi	s0,sp,32
    80002e40:	100024f3          	csrr	s1,sstatus
    80002e44:	100027f3          	csrr	a5,sstatus
    80002e48:	0027e793          	ori	a5,a5,2
    80002e4c:	10079073          	csrw	sstatus,a5
    80002e50:	ffffe097          	auipc	ra,0xffffe
    80002e54:	620080e7          	jalr	1568(ra) # 80001470 <mycpu>
    80002e58:	07852783          	lw	a5,120(a0)
    80002e5c:	02078663          	beqz	a5,80002e88 <push_on+0x5c>
    80002e60:	ffffe097          	auipc	ra,0xffffe
    80002e64:	610080e7          	jalr	1552(ra) # 80001470 <mycpu>
    80002e68:	07852783          	lw	a5,120(a0)
    80002e6c:	01813083          	ld	ra,24(sp)
    80002e70:	01013403          	ld	s0,16(sp)
    80002e74:	0017879b          	addiw	a5,a5,1
    80002e78:	06f52c23          	sw	a5,120(a0)
    80002e7c:	00813483          	ld	s1,8(sp)
    80002e80:	02010113          	addi	sp,sp,32
    80002e84:	00008067          	ret
    80002e88:	0014d493          	srli	s1,s1,0x1
    80002e8c:	ffffe097          	auipc	ra,0xffffe
    80002e90:	5e4080e7          	jalr	1508(ra) # 80001470 <mycpu>
    80002e94:	0014f493          	andi	s1,s1,1
    80002e98:	06952e23          	sw	s1,124(a0)
    80002e9c:	fc5ff06f          	j	80002e60 <push_on+0x34>

0000000080002ea0 <pop_on>:
    80002ea0:	ff010113          	addi	sp,sp,-16
    80002ea4:	00813023          	sd	s0,0(sp)
    80002ea8:	00113423          	sd	ra,8(sp)
    80002eac:	01010413          	addi	s0,sp,16
    80002eb0:	ffffe097          	auipc	ra,0xffffe
    80002eb4:	5c0080e7          	jalr	1472(ra) # 80001470 <mycpu>
    80002eb8:	100027f3          	csrr	a5,sstatus
    80002ebc:	0027f793          	andi	a5,a5,2
    80002ec0:	04078463          	beqz	a5,80002f08 <pop_on+0x68>
    80002ec4:	07852783          	lw	a5,120(a0)
    80002ec8:	02f05863          	blez	a5,80002ef8 <pop_on+0x58>
    80002ecc:	fff7879b          	addiw	a5,a5,-1
    80002ed0:	06f52c23          	sw	a5,120(a0)
    80002ed4:	07853783          	ld	a5,120(a0)
    80002ed8:	00079863          	bnez	a5,80002ee8 <pop_on+0x48>
    80002edc:	100027f3          	csrr	a5,sstatus
    80002ee0:	ffd7f793          	andi	a5,a5,-3
    80002ee4:	10079073          	csrw	sstatus,a5
    80002ee8:	00813083          	ld	ra,8(sp)
    80002eec:	00013403          	ld	s0,0(sp)
    80002ef0:	01010113          	addi	sp,sp,16
    80002ef4:	00008067          	ret
    80002ef8:	00001517          	auipc	a0,0x1
    80002efc:	2f050513          	addi	a0,a0,752 # 800041e8 <digits+0x70>
    80002f00:	fffff097          	auipc	ra,0xfffff
    80002f04:	f2c080e7          	jalr	-212(ra) # 80001e2c <panic>
    80002f08:	00001517          	auipc	a0,0x1
    80002f0c:	2c050513          	addi	a0,a0,704 # 800041c8 <digits+0x50>
    80002f10:	fffff097          	auipc	ra,0xfffff
    80002f14:	f1c080e7          	jalr	-228(ra) # 80001e2c <panic>

0000000080002f18 <__memset>:
    80002f18:	ff010113          	addi	sp,sp,-16
    80002f1c:	00813423          	sd	s0,8(sp)
    80002f20:	01010413          	addi	s0,sp,16
    80002f24:	1a060e63          	beqz	a2,800030e0 <__memset+0x1c8>
    80002f28:	40a007b3          	neg	a5,a0
    80002f2c:	0077f793          	andi	a5,a5,7
    80002f30:	00778693          	addi	a3,a5,7
    80002f34:	00b00813          	li	a6,11
    80002f38:	0ff5f593          	andi	a1,a1,255
    80002f3c:	fff6071b          	addiw	a4,a2,-1
    80002f40:	1b06e663          	bltu	a3,a6,800030ec <__memset+0x1d4>
    80002f44:	1cd76463          	bltu	a4,a3,8000310c <__memset+0x1f4>
    80002f48:	1a078e63          	beqz	a5,80003104 <__memset+0x1ec>
    80002f4c:	00b50023          	sb	a1,0(a0)
    80002f50:	00100713          	li	a4,1
    80002f54:	1ae78463          	beq	a5,a4,800030fc <__memset+0x1e4>
    80002f58:	00b500a3          	sb	a1,1(a0)
    80002f5c:	00200713          	li	a4,2
    80002f60:	1ae78a63          	beq	a5,a4,80003114 <__memset+0x1fc>
    80002f64:	00b50123          	sb	a1,2(a0)
    80002f68:	00300713          	li	a4,3
    80002f6c:	18e78463          	beq	a5,a4,800030f4 <__memset+0x1dc>
    80002f70:	00b501a3          	sb	a1,3(a0)
    80002f74:	00400713          	li	a4,4
    80002f78:	1ae78263          	beq	a5,a4,8000311c <__memset+0x204>
    80002f7c:	00b50223          	sb	a1,4(a0)
    80002f80:	00500713          	li	a4,5
    80002f84:	1ae78063          	beq	a5,a4,80003124 <__memset+0x20c>
    80002f88:	00b502a3          	sb	a1,5(a0)
    80002f8c:	00700713          	li	a4,7
    80002f90:	18e79e63          	bne	a5,a4,8000312c <__memset+0x214>
    80002f94:	00b50323          	sb	a1,6(a0)
    80002f98:	00700e93          	li	t4,7
    80002f9c:	00859713          	slli	a4,a1,0x8
    80002fa0:	00e5e733          	or	a4,a1,a4
    80002fa4:	01059e13          	slli	t3,a1,0x10
    80002fa8:	01c76e33          	or	t3,a4,t3
    80002fac:	01859313          	slli	t1,a1,0x18
    80002fb0:	006e6333          	or	t1,t3,t1
    80002fb4:	02059893          	slli	a7,a1,0x20
    80002fb8:	40f60e3b          	subw	t3,a2,a5
    80002fbc:	011368b3          	or	a7,t1,a7
    80002fc0:	02859813          	slli	a6,a1,0x28
    80002fc4:	0108e833          	or	a6,a7,a6
    80002fc8:	03059693          	slli	a3,a1,0x30
    80002fcc:	003e589b          	srliw	a7,t3,0x3
    80002fd0:	00d866b3          	or	a3,a6,a3
    80002fd4:	03859713          	slli	a4,a1,0x38
    80002fd8:	00389813          	slli	a6,a7,0x3
    80002fdc:	00f507b3          	add	a5,a0,a5
    80002fe0:	00e6e733          	or	a4,a3,a4
    80002fe4:	000e089b          	sext.w	a7,t3
    80002fe8:	00f806b3          	add	a3,a6,a5
    80002fec:	00e7b023          	sd	a4,0(a5)
    80002ff0:	00878793          	addi	a5,a5,8
    80002ff4:	fed79ce3          	bne	a5,a3,80002fec <__memset+0xd4>
    80002ff8:	ff8e7793          	andi	a5,t3,-8
    80002ffc:	0007871b          	sext.w	a4,a5
    80003000:	01d787bb          	addw	a5,a5,t4
    80003004:	0ce88e63          	beq	a7,a4,800030e0 <__memset+0x1c8>
    80003008:	00f50733          	add	a4,a0,a5
    8000300c:	00b70023          	sb	a1,0(a4)
    80003010:	0017871b          	addiw	a4,a5,1
    80003014:	0cc77663          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    80003018:	00e50733          	add	a4,a0,a4
    8000301c:	00b70023          	sb	a1,0(a4)
    80003020:	0027871b          	addiw	a4,a5,2
    80003024:	0ac77e63          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    80003028:	00e50733          	add	a4,a0,a4
    8000302c:	00b70023          	sb	a1,0(a4)
    80003030:	0037871b          	addiw	a4,a5,3
    80003034:	0ac77663          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    80003038:	00e50733          	add	a4,a0,a4
    8000303c:	00b70023          	sb	a1,0(a4)
    80003040:	0047871b          	addiw	a4,a5,4
    80003044:	08c77e63          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    80003048:	00e50733          	add	a4,a0,a4
    8000304c:	00b70023          	sb	a1,0(a4)
    80003050:	0057871b          	addiw	a4,a5,5
    80003054:	08c77663          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    80003058:	00e50733          	add	a4,a0,a4
    8000305c:	00b70023          	sb	a1,0(a4)
    80003060:	0067871b          	addiw	a4,a5,6
    80003064:	06c77e63          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    80003068:	00e50733          	add	a4,a0,a4
    8000306c:	00b70023          	sb	a1,0(a4)
    80003070:	0077871b          	addiw	a4,a5,7
    80003074:	06c77663          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    80003078:	00e50733          	add	a4,a0,a4
    8000307c:	00b70023          	sb	a1,0(a4)
    80003080:	0087871b          	addiw	a4,a5,8
    80003084:	04c77e63          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    80003088:	00e50733          	add	a4,a0,a4
    8000308c:	00b70023          	sb	a1,0(a4)
    80003090:	0097871b          	addiw	a4,a5,9
    80003094:	04c77663          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    80003098:	00e50733          	add	a4,a0,a4
    8000309c:	00b70023          	sb	a1,0(a4)
    800030a0:	00a7871b          	addiw	a4,a5,10
    800030a4:	02c77e63          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    800030a8:	00e50733          	add	a4,a0,a4
    800030ac:	00b70023          	sb	a1,0(a4)
    800030b0:	00b7871b          	addiw	a4,a5,11
    800030b4:	02c77663          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    800030b8:	00e50733          	add	a4,a0,a4
    800030bc:	00b70023          	sb	a1,0(a4)
    800030c0:	00c7871b          	addiw	a4,a5,12
    800030c4:	00c77e63          	bgeu	a4,a2,800030e0 <__memset+0x1c8>
    800030c8:	00e50733          	add	a4,a0,a4
    800030cc:	00b70023          	sb	a1,0(a4)
    800030d0:	00d7879b          	addiw	a5,a5,13
    800030d4:	00c7f663          	bgeu	a5,a2,800030e0 <__memset+0x1c8>
    800030d8:	00f507b3          	add	a5,a0,a5
    800030dc:	00b78023          	sb	a1,0(a5)
    800030e0:	00813403          	ld	s0,8(sp)
    800030e4:	01010113          	addi	sp,sp,16
    800030e8:	00008067          	ret
    800030ec:	00b00693          	li	a3,11
    800030f0:	e55ff06f          	j	80002f44 <__memset+0x2c>
    800030f4:	00300e93          	li	t4,3
    800030f8:	ea5ff06f          	j	80002f9c <__memset+0x84>
    800030fc:	00100e93          	li	t4,1
    80003100:	e9dff06f          	j	80002f9c <__memset+0x84>
    80003104:	00000e93          	li	t4,0
    80003108:	e95ff06f          	j	80002f9c <__memset+0x84>
    8000310c:	00000793          	li	a5,0
    80003110:	ef9ff06f          	j	80003008 <__memset+0xf0>
    80003114:	00200e93          	li	t4,2
    80003118:	e85ff06f          	j	80002f9c <__memset+0x84>
    8000311c:	00400e93          	li	t4,4
    80003120:	e7dff06f          	j	80002f9c <__memset+0x84>
    80003124:	00500e93          	li	t4,5
    80003128:	e75ff06f          	j	80002f9c <__memset+0x84>
    8000312c:	00600e93          	li	t4,6
    80003130:	e6dff06f          	j	80002f9c <__memset+0x84>

0000000080003134 <__memmove>:
    80003134:	ff010113          	addi	sp,sp,-16
    80003138:	00813423          	sd	s0,8(sp)
    8000313c:	01010413          	addi	s0,sp,16
    80003140:	0e060863          	beqz	a2,80003230 <__memmove+0xfc>
    80003144:	fff6069b          	addiw	a3,a2,-1
    80003148:	0006881b          	sext.w	a6,a3
    8000314c:	0ea5e863          	bltu	a1,a0,8000323c <__memmove+0x108>
    80003150:	00758713          	addi	a4,a1,7
    80003154:	00a5e7b3          	or	a5,a1,a0
    80003158:	40a70733          	sub	a4,a4,a0
    8000315c:	0077f793          	andi	a5,a5,7
    80003160:	00f73713          	sltiu	a4,a4,15
    80003164:	00174713          	xori	a4,a4,1
    80003168:	0017b793          	seqz	a5,a5
    8000316c:	00e7f7b3          	and	a5,a5,a4
    80003170:	10078863          	beqz	a5,80003280 <__memmove+0x14c>
    80003174:	00900793          	li	a5,9
    80003178:	1107f463          	bgeu	a5,a6,80003280 <__memmove+0x14c>
    8000317c:	0036581b          	srliw	a6,a2,0x3
    80003180:	fff8081b          	addiw	a6,a6,-1
    80003184:	02081813          	slli	a6,a6,0x20
    80003188:	01d85893          	srli	a7,a6,0x1d
    8000318c:	00858813          	addi	a6,a1,8
    80003190:	00058793          	mv	a5,a1
    80003194:	00050713          	mv	a4,a0
    80003198:	01088833          	add	a6,a7,a6
    8000319c:	0007b883          	ld	a7,0(a5)
    800031a0:	00878793          	addi	a5,a5,8
    800031a4:	00870713          	addi	a4,a4,8
    800031a8:	ff173c23          	sd	a7,-8(a4)
    800031ac:	ff0798e3          	bne	a5,a6,8000319c <__memmove+0x68>
    800031b0:	ff867713          	andi	a4,a2,-8
    800031b4:	02071793          	slli	a5,a4,0x20
    800031b8:	0207d793          	srli	a5,a5,0x20
    800031bc:	00f585b3          	add	a1,a1,a5
    800031c0:	40e686bb          	subw	a3,a3,a4
    800031c4:	00f507b3          	add	a5,a0,a5
    800031c8:	06e60463          	beq	a2,a4,80003230 <__memmove+0xfc>
    800031cc:	0005c703          	lbu	a4,0(a1)
    800031d0:	00e78023          	sb	a4,0(a5)
    800031d4:	04068e63          	beqz	a3,80003230 <__memmove+0xfc>
    800031d8:	0015c603          	lbu	a2,1(a1)
    800031dc:	00100713          	li	a4,1
    800031e0:	00c780a3          	sb	a2,1(a5)
    800031e4:	04e68663          	beq	a3,a4,80003230 <__memmove+0xfc>
    800031e8:	0025c603          	lbu	a2,2(a1)
    800031ec:	00200713          	li	a4,2
    800031f0:	00c78123          	sb	a2,2(a5)
    800031f4:	02e68e63          	beq	a3,a4,80003230 <__memmove+0xfc>
    800031f8:	0035c603          	lbu	a2,3(a1)
    800031fc:	00300713          	li	a4,3
    80003200:	00c781a3          	sb	a2,3(a5)
    80003204:	02e68663          	beq	a3,a4,80003230 <__memmove+0xfc>
    80003208:	0045c603          	lbu	a2,4(a1)
    8000320c:	00400713          	li	a4,4
    80003210:	00c78223          	sb	a2,4(a5)
    80003214:	00e68e63          	beq	a3,a4,80003230 <__memmove+0xfc>
    80003218:	0055c603          	lbu	a2,5(a1)
    8000321c:	00500713          	li	a4,5
    80003220:	00c782a3          	sb	a2,5(a5)
    80003224:	00e68663          	beq	a3,a4,80003230 <__memmove+0xfc>
    80003228:	0065c703          	lbu	a4,6(a1)
    8000322c:	00e78323          	sb	a4,6(a5)
    80003230:	00813403          	ld	s0,8(sp)
    80003234:	01010113          	addi	sp,sp,16
    80003238:	00008067          	ret
    8000323c:	02061713          	slli	a4,a2,0x20
    80003240:	02075713          	srli	a4,a4,0x20
    80003244:	00e587b3          	add	a5,a1,a4
    80003248:	f0f574e3          	bgeu	a0,a5,80003150 <__memmove+0x1c>
    8000324c:	02069613          	slli	a2,a3,0x20
    80003250:	02065613          	srli	a2,a2,0x20
    80003254:	fff64613          	not	a2,a2
    80003258:	00e50733          	add	a4,a0,a4
    8000325c:	00c78633          	add	a2,a5,a2
    80003260:	fff7c683          	lbu	a3,-1(a5)
    80003264:	fff78793          	addi	a5,a5,-1
    80003268:	fff70713          	addi	a4,a4,-1
    8000326c:	00d70023          	sb	a3,0(a4)
    80003270:	fec798e3          	bne	a5,a2,80003260 <__memmove+0x12c>
    80003274:	00813403          	ld	s0,8(sp)
    80003278:	01010113          	addi	sp,sp,16
    8000327c:	00008067          	ret
    80003280:	02069713          	slli	a4,a3,0x20
    80003284:	02075713          	srli	a4,a4,0x20
    80003288:	00170713          	addi	a4,a4,1
    8000328c:	00e50733          	add	a4,a0,a4
    80003290:	00050793          	mv	a5,a0
    80003294:	0005c683          	lbu	a3,0(a1)
    80003298:	00178793          	addi	a5,a5,1
    8000329c:	00158593          	addi	a1,a1,1
    800032a0:	fed78fa3          	sb	a3,-1(a5)
    800032a4:	fee798e3          	bne	a5,a4,80003294 <__memmove+0x160>
    800032a8:	f89ff06f          	j	80003230 <__memmove+0xfc>

00000000800032ac <__putc>:
    800032ac:	fe010113          	addi	sp,sp,-32
    800032b0:	00813823          	sd	s0,16(sp)
    800032b4:	00113c23          	sd	ra,24(sp)
    800032b8:	02010413          	addi	s0,sp,32
    800032bc:	00050793          	mv	a5,a0
    800032c0:	fef40593          	addi	a1,s0,-17
    800032c4:	00100613          	li	a2,1
    800032c8:	00000513          	li	a0,0
    800032cc:	fef407a3          	sb	a5,-17(s0)
    800032d0:	fffff097          	auipc	ra,0xfffff
    800032d4:	b3c080e7          	jalr	-1220(ra) # 80001e0c <console_write>
    800032d8:	01813083          	ld	ra,24(sp)
    800032dc:	01013403          	ld	s0,16(sp)
    800032e0:	02010113          	addi	sp,sp,32
    800032e4:	00008067          	ret

00000000800032e8 <__getc>:
    800032e8:	fe010113          	addi	sp,sp,-32
    800032ec:	00813823          	sd	s0,16(sp)
    800032f0:	00113c23          	sd	ra,24(sp)
    800032f4:	02010413          	addi	s0,sp,32
    800032f8:	fe840593          	addi	a1,s0,-24
    800032fc:	00100613          	li	a2,1
    80003300:	00000513          	li	a0,0
    80003304:	fffff097          	auipc	ra,0xfffff
    80003308:	ae8080e7          	jalr	-1304(ra) # 80001dec <console_read>
    8000330c:	fe844503          	lbu	a0,-24(s0)
    80003310:	01813083          	ld	ra,24(sp)
    80003314:	01013403          	ld	s0,16(sp)
    80003318:	02010113          	addi	sp,sp,32
    8000331c:	00008067          	ret

0000000080003320 <console_handler>:
    80003320:	fe010113          	addi	sp,sp,-32
    80003324:	00813823          	sd	s0,16(sp)
    80003328:	00113c23          	sd	ra,24(sp)
    8000332c:	00913423          	sd	s1,8(sp)
    80003330:	02010413          	addi	s0,sp,32
    80003334:	14202773          	csrr	a4,scause
    80003338:	100027f3          	csrr	a5,sstatus
    8000333c:	0027f793          	andi	a5,a5,2
    80003340:	06079e63          	bnez	a5,800033bc <console_handler+0x9c>
    80003344:	00074c63          	bltz	a4,8000335c <console_handler+0x3c>
    80003348:	01813083          	ld	ra,24(sp)
    8000334c:	01013403          	ld	s0,16(sp)
    80003350:	00813483          	ld	s1,8(sp)
    80003354:	02010113          	addi	sp,sp,32
    80003358:	00008067          	ret
    8000335c:	0ff77713          	andi	a4,a4,255
    80003360:	00900793          	li	a5,9
    80003364:	fef712e3          	bne	a4,a5,80003348 <console_handler+0x28>
    80003368:	ffffe097          	auipc	ra,0xffffe
    8000336c:	6dc080e7          	jalr	1756(ra) # 80001a44 <plic_claim>
    80003370:	00a00793          	li	a5,10
    80003374:	00050493          	mv	s1,a0
    80003378:	02f50c63          	beq	a0,a5,800033b0 <console_handler+0x90>
    8000337c:	fc0506e3          	beqz	a0,80003348 <console_handler+0x28>
    80003380:	00050593          	mv	a1,a0
    80003384:	00001517          	auipc	a0,0x1
    80003388:	d6c50513          	addi	a0,a0,-660 # 800040f0 <CONSOLE_STATUS+0xe0>
    8000338c:	fffff097          	auipc	ra,0xfffff
    80003390:	afc080e7          	jalr	-1284(ra) # 80001e88 <__printf>
    80003394:	01013403          	ld	s0,16(sp)
    80003398:	01813083          	ld	ra,24(sp)
    8000339c:	00048513          	mv	a0,s1
    800033a0:	00813483          	ld	s1,8(sp)
    800033a4:	02010113          	addi	sp,sp,32
    800033a8:	ffffe317          	auipc	t1,0xffffe
    800033ac:	6d430067          	jr	1748(t1) # 80001a7c <plic_complete>
    800033b0:	fffff097          	auipc	ra,0xfffff
    800033b4:	3e0080e7          	jalr	992(ra) # 80002790 <uartintr>
    800033b8:	fddff06f          	j	80003394 <console_handler+0x74>
    800033bc:	00001517          	auipc	a0,0x1
    800033c0:	e3450513          	addi	a0,a0,-460 # 800041f0 <digits+0x78>
    800033c4:	fffff097          	auipc	ra,0xfffff
    800033c8:	a68080e7          	jalr	-1432(ra) # 80001e2c <panic>
	...
