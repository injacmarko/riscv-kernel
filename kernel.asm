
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
    8000001c:	300010ef          	jal	ra,8000131c <start>

0000000080000020 <spin>:
    80000020:	0000006f          	j	80000020 <spin>
	...

0000000080001000 <trap_handler>:
.globl trap_handler
.globl trap_dispatch

trap_handler:
    #save context
    sd sp, -8(sp)
    80001000:	fe213c23          	sd	sp,-8(sp)
    addi sp, sp, -256
    80001004:	f0010113          	addi	sp,sp,-256
    sd tp, 240(sp)
    80001008:	0e413823          	sd	tp,240(sp)
    sd gp, 232(sp)
    8000100c:	0e313423          	sd	gp,232(sp)
    sd ra, 224(sp)
    80001010:	0e113023          	sd	ra,224(sp)
    sd s11, 216(sp)
    80001014:	0db13c23          	sd	s11,216(sp)
    sd s10, 208(sp)
    80001018:	0da13823          	sd	s10,208(sp)
    sd s9, 200(sp)
    8000101c:	0d913423          	sd	s9,200(sp)
    sd s8, 192(sp)
    80001020:	0d813023          	sd	s8,192(sp)
    sd s7, 184(sp)
    80001024:	0b713c23          	sd	s7,184(sp)
    sd s6, 176(sp)
    80001028:	0b613823          	sd	s6,176(sp)
    sd s5, 168(sp)
    8000102c:	0b513423          	sd	s5,168(sp)
    sd s4, 160(sp)
    80001030:	0b413023          	sd	s4,160(sp)
    sd s3, 152(sp)
    80001034:	09313c23          	sd	s3,152(sp)
    sd s2, 144(sp)
    80001038:	09213823          	sd	s2,144(sp)
    sd s1, 136(sp)
    8000103c:	08913423          	sd	s1,136(sp)
    sd s0, 128(sp)
    80001040:	08813023          	sd	s0,128(sp)
    sd t6, 120(sp)
    80001044:	07f13c23          	sd	t6,120(sp)
    sd t5, 112(sp)
    80001048:	07e13823          	sd	t5,112(sp)
    sd t4, 104(sp)
    8000104c:	07d13423          	sd	t4,104(sp)
    sd t3, 96(sp)
    80001050:	07c13023          	sd	t3,96(sp)
    sd t2, 88(sp)
    80001054:	04713c23          	sd	t2,88(sp)
    sd t1, 80(sp)
    80001058:	04613823          	sd	t1,80(sp)
    sd t0, 72(sp)
    8000105c:	04513423          	sd	t0,72(sp)
    sd a7, 64(sp)
    80001060:	05113023          	sd	a7,64(sp)
    sd a6, 56(sp)
    80001064:	03013c23          	sd	a6,56(sp)
    sd a5, 48(sp)
    80001068:	02f13823          	sd	a5,48(sp)
    sd a4, 40(sp)
    8000106c:	02e13423          	sd	a4,40(sp)
    sd a3, 32(sp)
    80001070:	02d13023          	sd	a3,32(sp)
    sd a2, 24(sp)
    80001074:	00c13c23          	sd	a2,24(sp)
    sd a1, 16(sp)
    80001078:	00b13823          	sd	a1,16(sp)
    sd a0, 8(sp)
    8000107c:	00a13423          	sd	a0,8(sp)
    csrr t0, scause
    80001080:	142022f3          	csrr	t0,scause
    sd t0, (sp)
    80001084:	00513023          	sd	t0,0(sp)
    mv a0, sp
    80001088:	00010513          	mv	a0,sp

    la t0, kernelvec
    8000108c:	00001297          	auipc	t0,0x1
    80001090:	92428293          	addi	t0,t0,-1756 # 800019b0 <kernelvec>
    csrw stvec, t0
    80001094:	10529073          	csrw	stvec,t0

    call trap_dispatch
    80001098:	090000ef          	jal	ra,80001128 <trap_dispatch>

    la t0, trap_handler
    8000109c:	00000297          	auipc	t0,0x0
    800010a0:	f6428293          	addi	t0,t0,-156 # 80001000 <trap_handler>
    csrw stvec, t0
    800010a4:	10529073          	csrw	stvec,t0

    #load context
    ld tp, 240(sp)
    800010a8:	0f013203          	ld	tp,240(sp)
    ld gp, 232(sp)
    800010ac:	0e813183          	ld	gp,232(sp)
    ld ra, 224(sp)
    800010b0:	0e013083          	ld	ra,224(sp)
    ld s11, 216(sp)
    800010b4:	0d813d83          	ld	s11,216(sp)
    ld s10, 208(sp)
    800010b8:	0d013d03          	ld	s10,208(sp)
    ld s9, 200(sp)
    800010bc:	0c813c83          	ld	s9,200(sp)
    ld s8, 192(sp)
    800010c0:	0c013c03          	ld	s8,192(sp)
    ld s7, 184(sp)
    800010c4:	0b813b83          	ld	s7,184(sp)
    ld s6, 176(sp)
    800010c8:	0b013b03          	ld	s6,176(sp)
    ld s5, 168(sp)
    800010cc:	0a813a83          	ld	s5,168(sp)
    ld s4, 160(sp)
    800010d0:	0a013a03          	ld	s4,160(sp)
    ld s3, 152(sp)
    800010d4:	09813983          	ld	s3,152(sp)
    ld s2, 144(sp)
    800010d8:	09013903          	ld	s2,144(sp)
    ld s1, 136(sp)
    800010dc:	08813483          	ld	s1,136(sp)
    ld s0, 128(sp)
    800010e0:	08013403          	ld	s0,128(sp)
    ld t6, 120(sp)
    800010e4:	07813f83          	ld	t6,120(sp)
    ld t5, 112(sp)
    800010e8:	07013f03          	ld	t5,112(sp)
    ld t4, 104(sp)
    800010ec:	06813e83          	ld	t4,104(sp)
    ld t3, 96(sp)
    800010f0:	06013e03          	ld	t3,96(sp)
    ld t2, 88(sp)
    800010f4:	05813383          	ld	t2,88(sp)
    ld t1, 80(sp)
    800010f8:	05013303          	ld	t1,80(sp)
    ld t0, 72(sp)
    800010fc:	04813283          	ld	t0,72(sp)
    ld a7, 64(sp)
    80001100:	04013883          	ld	a7,64(sp)
    ld a6, 56(sp)
    80001104:	03813803          	ld	a6,56(sp)
    ld a5, 48(sp)
    80001108:	03013783          	ld	a5,48(sp)
    ld a4, 40(sp)
    8000110c:	02813703          	ld	a4,40(sp)
    ld a3, 32(sp)
    80001110:	02013683          	ld	a3,32(sp)
    ld a2, 24(sp)
    80001114:	01813603          	ld	a2,24(sp)
    ld a1, 16(sp)
    80001118:	01013583          	ld	a1,16(sp)
    ld a0, 8(sp)
    8000111c:	00813503          	ld	a0,8(sp)
    ld sp, 248(sp)
    80001120:	0f813103          	ld	sp,248(sp)
    80001124:	10200073          	sret

0000000080001128 <trap_dispatch>:
    uint64 a6;
    uint64 a7;
};

void trap_dispatch(struct trap_frame* tf) {
    switch (tf->a0) {
    80001128:	00853703          	ld	a4,8(a0) # 1008 <_entry-0x7fffeff8>
    8000112c:	00100793          	li	a5,1
    80001130:	00f70a63          	beq	a4,a5,80001144 <trap_dispatch+0x1c>
            tf->a0 = (uint64)sys_mem_alloc(tf->a1);
            break;
    }

    uint64 sepc;
    asm volatile("csrr %0, sepc" : "=r" (sepc));
    80001134:	141027f3          	csrr	a5,sepc
    sepc += 4;
    80001138:	00478793          	addi	a5,a5,4
    asm volatile("csrw sepc, %0" : : "r" (sepc));
    8000113c:	14179073          	csrw	sepc,a5
    80001140:	00008067          	ret
void trap_dispatch(struct trap_frame* tf) {
    80001144:	fe010113          	addi	sp,sp,-32
    80001148:	00113c23          	sd	ra,24(sp)
    8000114c:	00813823          	sd	s0,16(sp)
    80001150:	00913423          	sd	s1,8(sp)
    80001154:	02010413          	addi	s0,sp,32
    80001158:	00050493          	mv	s1,a0
            tf->a0 = (uint64)sys_mem_alloc(tf->a1);
    8000115c:	01053503          	ld	a0,16(a0)
    80001160:	00000097          	auipc	ra,0x0
    80001164:	064080e7          	jalr	100(ra) # 800011c4 <sys_mem_alloc>
    80001168:	00a4b423          	sd	a0,8(s1)
    asm volatile("csrr %0, sepc" : "=r" (sepc));
    8000116c:	141027f3          	csrr	a5,sepc
    sepc += 4;
    80001170:	00478793          	addi	a5,a5,4
    asm volatile("csrw sepc, %0" : : "r" (sepc));
    80001174:	14179073          	csrw	sepc,a5
    80001178:	01813083          	ld	ra,24(sp)
    8000117c:	01013403          	ld	s0,16(sp)
    80001180:	00813483          	ld	s1,8(sp)
    80001184:	02010113          	addi	sp,sp,32
    80001188:	00008067          	ret

000000008000118c <init_fm>:
#include "../h/syscall_kernel.h"
#include "../lib/console.h"

void* fm_head = 0;

void init_fm() {
    8000118c:	ff010113          	addi	sp,sp,-16
    80001190:	00813423          	sd	s0,8(sp)
    80001194:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    80001198:	00003797          	auipc	a5,0x3
    8000119c:	0907b783          	ld	a5,144(a5) # 80004228 <HEAP_START_ADDR>
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    800011a0:	00003717          	auipc	a4,0x3
    800011a4:	08073703          	ld	a4,128(a4) # 80004220 <HEAP_END_ADDR>
    800011a8:	40f70733          	sub	a4,a4,a5
    800011ac:	00e7b023          	sd	a4,0(a5)
    fm_head = fm;
    800011b0:	00003717          	auipc	a4,0x3
    800011b4:	0af73023          	sd	a5,160(a4) # 80004250 <fm_head>
}
    800011b8:	00813403          	ld	s0,8(sp)
    800011bc:	01010113          	addi	sp,sp,16
    800011c0:	00008067          	ret

00000000800011c4 <sys_mem_alloc>:

void* sys_mem_alloc(size_t size) {
    800011c4:	ff010113          	addi	sp,sp,-16
    800011c8:	00813423          	sd	s0,8(sp)
    800011cc:	01010413          	addi	s0,sp,16
    size_t bsize = size*MEM_BLOCK_SIZE;
    800011d0:	00651613          	slli	a2,a0,0x6
    FreeMem* fm = (FreeMem*)fm_head;
    800011d4:	00003797          	auipc	a5,0x3
    800011d8:	07c7b783          	ld	a5,124(a5) # 80004250 <fm_head>
    FreeMem* fm_prev = 0;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    800011dc:	00003597          	auipc	a1,0x3
    800011e0:	0445b583          	ld	a1,68(a1) # 80004220 <HEAP_END_ADDR>
    800011e4:	00003717          	auipc	a4,0x3
    800011e8:	04473703          	ld	a4,68(a4) # 80004228 <HEAP_START_ADDR>
    800011ec:	40e585b3          	sub	a1,a1,a4
    800011f0:	00158593          	addi	a1,a1,1
    FreeMem* best_fit = 0;
    FreeMem* bf_prev = 0;
    800011f4:	00000893          	li	a7,0
    FreeMem* best_fit = 0;
    800011f8:	00000513          	li	a0,0
    FreeMem* fm_prev = 0;
    800011fc:	00000813          	li	a6,0
    while (fm) {
    80001200:	00c0006f          	j	8000120c <sys_mem_alloc+0x48>
        if (fm->size - bsize < diff && fm->size >= bsize) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001204:	00078813          	mv	a6,a5
        fm = fm->next;
    80001208:	0087b783          	ld	a5,8(a5)
    while (fm) {
    8000120c:	02078263          	beqz	a5,80001230 <sys_mem_alloc+0x6c>
        if (fm->size - bsize < diff && fm->size >= bsize) {
    80001210:	0007b703          	ld	a4,0(a5)
    80001214:	40c706b3          	sub	a3,a4,a2
    80001218:	feb6f6e3          	bgeu	a3,a1,80001204 <sys_mem_alloc+0x40>
    8000121c:	fec764e3          	bltu	a4,a2,80001204 <sys_mem_alloc+0x40>
            bf_prev = fm_prev;
    80001220:	00080893          	mv	a7,a6
            best_fit = fm;
    80001224:	00078513          	mv	a0,a5
            diff = fm->size - bsize;
    80001228:	00068593          	mv	a1,a3
    8000122c:	fd9ff06f          	j	80001204 <sys_mem_alloc+0x40>
    }

    if (!best_fit) return 0;
    80001230:	00050c63          	beqz	a0,80001248 <sys_mem_alloc+0x84>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    80001234:	00f00793          	li	a5,15
    80001238:	02b7e663          	bltu	a5,a1,80001264 <sys_mem_alloc+0xa0>
        if (bf_prev) bf_prev->next = best_fit->next;
    8000123c:	00088c63          	beqz	a7,80001254 <sys_mem_alloc+0x90>
    80001240:	00853783          	ld	a5,8(a0)
    80001244:	00f8b423          	sd	a5,8(a7)
        remainder->next = best_fit->next;
        if (bf_prev) bf_prev->next = remainder;
        else fm_head = remainder;
    }
    return alloc;
    80001248:	00813403          	ld	s0,8(sp)
    8000124c:	01010113          	addi	sp,sp,16
    80001250:	00008067          	ret
        else fm_head = best_fit->next;
    80001254:	00853783          	ld	a5,8(a0)
    80001258:	00003717          	auipc	a4,0x3
    8000125c:	fef73c23          	sd	a5,-8(a4) # 80004250 <fm_head>
    80001260:	fe9ff06f          	j	80001248 <sys_mem_alloc+0x84>
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    80001264:	00c50633          	add	a2,a0,a2
        remainder->size = diff;
    80001268:	00b63023          	sd	a1,0(a2)
        remainder->next = best_fit->next;
    8000126c:	00853783          	ld	a5,8(a0)
    80001270:	00f63423          	sd	a5,8(a2)
        if (bf_prev) bf_prev->next = remainder;
    80001274:	00088663          	beqz	a7,80001280 <sys_mem_alloc+0xbc>
    80001278:	00c8b423          	sd	a2,8(a7)
    8000127c:	fcdff06f          	j	80001248 <sys_mem_alloc+0x84>
        else fm_head = remainder;
    80001280:	00003797          	auipc	a5,0x3
    80001284:	fcc7b823          	sd	a2,-48(a5) # 80004250 <fm_head>
    80001288:	fc1ff06f          	j	80001248 <sys_mem_alloc+0x84>

000000008000128c <main>:
#include "../lib/hw.h"
#include "../lib/console.h"
#include "../h/syscall_kernel.h"

void main() {
    8000128c:	ff010113          	addi	sp,sp,-16
    80001290:	00113423          	sd	ra,8(sp)
    80001294:	00813023          	sd	s0,0(sp)
    80001298:	01010413          	addi	s0,sp,16
    init_fm();
    8000129c:	00000097          	auipc	ra,0x0
    800012a0:	ef0080e7          	jalr	-272(ra) # 8000118c <init_fm>

    asm volatile("la t0, trap_handler");
    800012a4:	00000297          	auipc	t0,0x0
    800012a8:	d5c28293          	addi	t0,t0,-676 # 80001000 <trap_handler>
    asm volatile("csrw stvec, t0");
    800012ac:	10529073          	csrw	stvec,t0
    asm volatile("addi a0, zero, 0x1");
    800012b0:	00100513          	li	a0,1
    asm volatile("addi a1, zero, 2");
    800012b4:	00200593          	li	a1,2
    asm volatile("ecall");
    800012b8:	00000073          	ecall
    void* r;
    asm volatile("mv %0, a0": "=r" (r));
    800012bc:	00050793          	mv	a5,a0
    __putc((r == HEAP_START_ADDR)+48);
    800012c0:	00003717          	auipc	a4,0x3
    800012c4:	f6873703          	ld	a4,-152(a4) # 80004228 <HEAP_START_ADDR>
    800012c8:	04f70263          	beq	a4,a5,8000130c <main+0x80>
    800012cc:	03000513          	li	a0,48
    800012d0:	00002097          	auipc	ra,0x2
    800012d4:	10c080e7          	jalr	268(ra) # 800033dc <__putc>
    __putc((fm_head == (void*)((size_t)HEAP_START_ADDR+2*MEM_BLOCK_SIZE))+48);
    800012d8:	00003797          	auipc	a5,0x3
    800012dc:	f507b783          	ld	a5,-176(a5) # 80004228 <HEAP_START_ADDR>
    800012e0:	08078793          	addi	a5,a5,128
    800012e4:	00003717          	auipc	a4,0x3
    800012e8:	f6c73703          	ld	a4,-148(a4) # 80004250 <fm_head>
    800012ec:	02e78463          	beq	a5,a4,80001314 <main+0x88>
    800012f0:	03000513          	li	a0,48
    800012f4:	00002097          	auipc	ra,0x2
    800012f8:	0e8080e7          	jalr	232(ra) # 800033dc <__putc>
    800012fc:	00813083          	ld	ra,8(sp)
    80001300:	00013403          	ld	s0,0(sp)
    80001304:	01010113          	addi	sp,sp,16
    80001308:	00008067          	ret
    __putc((r == HEAP_START_ADDR)+48);
    8000130c:	03100513          	li	a0,49
    80001310:	fc1ff06f          	j	800012d0 <main+0x44>
    __putc((fm_head == (void*)((size_t)HEAP_START_ADDR+2*MEM_BLOCK_SIZE))+48);
    80001314:	03100513          	li	a0,49
    80001318:	fddff06f          	j	800012f4 <main+0x68>

000000008000131c <start>:
    8000131c:	ff010113          	addi	sp,sp,-16
    80001320:	00813423          	sd	s0,8(sp)
    80001324:	01010413          	addi	s0,sp,16
    80001328:	300027f3          	csrr	a5,mstatus
    8000132c:	ffffe737          	lui	a4,0xffffe
    80001330:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff932f>
    80001334:	00e7f7b3          	and	a5,a5,a4
    80001338:	00001737          	lui	a4,0x1
    8000133c:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80001340:	00e7e7b3          	or	a5,a5,a4
    80001344:	30079073          	csrw	mstatus,a5
    80001348:	00000797          	auipc	a5,0x0
    8000134c:	16078793          	addi	a5,a5,352 # 800014a8 <system_main>
    80001350:	34179073          	csrw	mepc,a5
    80001354:	00000793          	li	a5,0
    80001358:	18079073          	csrw	satp,a5
    8000135c:	000107b7          	lui	a5,0x10
    80001360:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80001364:	30279073          	csrw	medeleg,a5
    80001368:	30379073          	csrw	mideleg,a5
    8000136c:	104027f3          	csrr	a5,sie
    80001370:	2227e793          	ori	a5,a5,546
    80001374:	10479073          	csrw	sie,a5
    80001378:	fff00793          	li	a5,-1
    8000137c:	00a7d793          	srli	a5,a5,0xa
    80001380:	3b079073          	csrw	pmpaddr0,a5
    80001384:	00f00793          	li	a5,15
    80001388:	3a079073          	csrw	pmpcfg0,a5
    8000138c:	f14027f3          	csrr	a5,mhartid
    80001390:	0200c737          	lui	a4,0x200c
    80001394:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001398:	0007869b          	sext.w	a3,a5
    8000139c:	00269713          	slli	a4,a3,0x2
    800013a0:	000f4637          	lui	a2,0xf4
    800013a4:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800013a8:	00d70733          	add	a4,a4,a3
    800013ac:	0037979b          	slliw	a5,a5,0x3
    800013b0:	020046b7          	lui	a3,0x2004
    800013b4:	00d787b3          	add	a5,a5,a3
    800013b8:	00c585b3          	add	a1,a1,a2
    800013bc:	00371693          	slli	a3,a4,0x3
    800013c0:	00003717          	auipc	a4,0x3
    800013c4:	ec070713          	addi	a4,a4,-320 # 80004280 <timer_scratch>
    800013c8:	00b7b023          	sd	a1,0(a5)
    800013cc:	00d70733          	add	a4,a4,a3
    800013d0:	00f73c23          	sd	a5,24(a4)
    800013d4:	02c73023          	sd	a2,32(a4)
    800013d8:	34071073          	csrw	mscratch,a4
    800013dc:	00000797          	auipc	a5,0x0
    800013e0:	6e478793          	addi	a5,a5,1764 # 80001ac0 <timervec>
    800013e4:	30579073          	csrw	mtvec,a5
    800013e8:	300027f3          	csrr	a5,mstatus
    800013ec:	0087e793          	ori	a5,a5,8
    800013f0:	30079073          	csrw	mstatus,a5
    800013f4:	304027f3          	csrr	a5,mie
    800013f8:	0807e793          	ori	a5,a5,128
    800013fc:	30479073          	csrw	mie,a5
    80001400:	f14027f3          	csrr	a5,mhartid
    80001404:	0007879b          	sext.w	a5,a5
    80001408:	00078213          	mv	tp,a5
    8000140c:	30200073          	mret
    80001410:	00813403          	ld	s0,8(sp)
    80001414:	01010113          	addi	sp,sp,16
    80001418:	00008067          	ret

000000008000141c <timerinit>:
    8000141c:	ff010113          	addi	sp,sp,-16
    80001420:	00813423          	sd	s0,8(sp)
    80001424:	01010413          	addi	s0,sp,16
    80001428:	f14027f3          	csrr	a5,mhartid
    8000142c:	0200c737          	lui	a4,0x200c
    80001430:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001434:	0007869b          	sext.w	a3,a5
    80001438:	00269713          	slli	a4,a3,0x2
    8000143c:	000f4637          	lui	a2,0xf4
    80001440:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001444:	00d70733          	add	a4,a4,a3
    80001448:	0037979b          	slliw	a5,a5,0x3
    8000144c:	020046b7          	lui	a3,0x2004
    80001450:	00d787b3          	add	a5,a5,a3
    80001454:	00c585b3          	add	a1,a1,a2
    80001458:	00371693          	slli	a3,a4,0x3
    8000145c:	00003717          	auipc	a4,0x3
    80001460:	e2470713          	addi	a4,a4,-476 # 80004280 <timer_scratch>
    80001464:	00b7b023          	sd	a1,0(a5)
    80001468:	00d70733          	add	a4,a4,a3
    8000146c:	00f73c23          	sd	a5,24(a4)
    80001470:	02c73023          	sd	a2,32(a4)
    80001474:	34071073          	csrw	mscratch,a4
    80001478:	00000797          	auipc	a5,0x0
    8000147c:	64878793          	addi	a5,a5,1608 # 80001ac0 <timervec>
    80001480:	30579073          	csrw	mtvec,a5
    80001484:	300027f3          	csrr	a5,mstatus
    80001488:	0087e793          	ori	a5,a5,8
    8000148c:	30079073          	csrw	mstatus,a5
    80001490:	304027f3          	csrr	a5,mie
    80001494:	0807e793          	ori	a5,a5,128
    80001498:	30479073          	csrw	mie,a5
    8000149c:	00813403          	ld	s0,8(sp)
    800014a0:	01010113          	addi	sp,sp,16
    800014a4:	00008067          	ret

00000000800014a8 <system_main>:
    800014a8:	fe010113          	addi	sp,sp,-32
    800014ac:	00813823          	sd	s0,16(sp)
    800014b0:	00913423          	sd	s1,8(sp)
    800014b4:	00113c23          	sd	ra,24(sp)
    800014b8:	02010413          	addi	s0,sp,32
    800014bc:	00000097          	auipc	ra,0x0
    800014c0:	0c4080e7          	jalr	196(ra) # 80001580 <cpuid>
    800014c4:	00003497          	auipc	s1,0x3
    800014c8:	d9448493          	addi	s1,s1,-620 # 80004258 <started>
    800014cc:	02050263          	beqz	a0,800014f0 <system_main+0x48>
    800014d0:	0004a783          	lw	a5,0(s1)
    800014d4:	0007879b          	sext.w	a5,a5
    800014d8:	fe078ce3          	beqz	a5,800014d0 <system_main+0x28>
    800014dc:	0ff0000f          	fence
    800014e0:	00003517          	auipc	a0,0x3
    800014e4:	b7050513          	addi	a0,a0,-1168 # 80004050 <CONSOLE_STATUS+0x40>
    800014e8:	00001097          	auipc	ra,0x1
    800014ec:	a74080e7          	jalr	-1420(ra) # 80001f5c <panic>
    800014f0:	00001097          	auipc	ra,0x1
    800014f4:	9c8080e7          	jalr	-1592(ra) # 80001eb8 <consoleinit>
    800014f8:	00001097          	auipc	ra,0x1
    800014fc:	154080e7          	jalr	340(ra) # 8000264c <printfinit>
    80001500:	00003517          	auipc	a0,0x3
    80001504:	c3050513          	addi	a0,a0,-976 # 80004130 <CONSOLE_STATUS+0x120>
    80001508:	00001097          	auipc	ra,0x1
    8000150c:	ab0080e7          	jalr	-1360(ra) # 80001fb8 <__printf>
    80001510:	00003517          	auipc	a0,0x3
    80001514:	b1050513          	addi	a0,a0,-1264 # 80004020 <CONSOLE_STATUS+0x10>
    80001518:	00001097          	auipc	ra,0x1
    8000151c:	aa0080e7          	jalr	-1376(ra) # 80001fb8 <__printf>
    80001520:	00003517          	auipc	a0,0x3
    80001524:	c1050513          	addi	a0,a0,-1008 # 80004130 <CONSOLE_STATUS+0x120>
    80001528:	00001097          	auipc	ra,0x1
    8000152c:	a90080e7          	jalr	-1392(ra) # 80001fb8 <__printf>
    80001530:	00001097          	auipc	ra,0x1
    80001534:	4a8080e7          	jalr	1192(ra) # 800029d8 <kinit>
    80001538:	00000097          	auipc	ra,0x0
    8000153c:	148080e7          	jalr	328(ra) # 80001680 <trapinit>
    80001540:	00000097          	auipc	ra,0x0
    80001544:	16c080e7          	jalr	364(ra) # 800016ac <trapinithart>
    80001548:	00000097          	auipc	ra,0x0
    8000154c:	5b8080e7          	jalr	1464(ra) # 80001b00 <plicinit>
    80001550:	00000097          	auipc	ra,0x0
    80001554:	5d8080e7          	jalr	1496(ra) # 80001b28 <plicinithart>
    80001558:	00000097          	auipc	ra,0x0
    8000155c:	078080e7          	jalr	120(ra) # 800015d0 <userinit>
    80001560:	0ff0000f          	fence
    80001564:	00100793          	li	a5,1
    80001568:	00003517          	auipc	a0,0x3
    8000156c:	ad050513          	addi	a0,a0,-1328 # 80004038 <CONSOLE_STATUS+0x28>
    80001570:	00f4a023          	sw	a5,0(s1)
    80001574:	00001097          	auipc	ra,0x1
    80001578:	a44080e7          	jalr	-1468(ra) # 80001fb8 <__printf>
    8000157c:	0000006f          	j	8000157c <system_main+0xd4>

0000000080001580 <cpuid>:
    80001580:	ff010113          	addi	sp,sp,-16
    80001584:	00813423          	sd	s0,8(sp)
    80001588:	01010413          	addi	s0,sp,16
    8000158c:	00020513          	mv	a0,tp
    80001590:	00813403          	ld	s0,8(sp)
    80001594:	0005051b          	sext.w	a0,a0
    80001598:	01010113          	addi	sp,sp,16
    8000159c:	00008067          	ret

00000000800015a0 <mycpu>:
    800015a0:	ff010113          	addi	sp,sp,-16
    800015a4:	00813423          	sd	s0,8(sp)
    800015a8:	01010413          	addi	s0,sp,16
    800015ac:	00020793          	mv	a5,tp
    800015b0:	00813403          	ld	s0,8(sp)
    800015b4:	0007879b          	sext.w	a5,a5
    800015b8:	00779793          	slli	a5,a5,0x7
    800015bc:	00004517          	auipc	a0,0x4
    800015c0:	cf450513          	addi	a0,a0,-780 # 800052b0 <cpus>
    800015c4:	00f50533          	add	a0,a0,a5
    800015c8:	01010113          	addi	sp,sp,16
    800015cc:	00008067          	ret

00000000800015d0 <userinit>:
    800015d0:	ff010113          	addi	sp,sp,-16
    800015d4:	00813423          	sd	s0,8(sp)
    800015d8:	01010413          	addi	s0,sp,16
    800015dc:	00813403          	ld	s0,8(sp)
    800015e0:	01010113          	addi	sp,sp,16
    800015e4:	00000317          	auipc	t1,0x0
    800015e8:	ca830067          	jr	-856(t1) # 8000128c <main>

00000000800015ec <either_copyout>:
    800015ec:	ff010113          	addi	sp,sp,-16
    800015f0:	00813023          	sd	s0,0(sp)
    800015f4:	00113423          	sd	ra,8(sp)
    800015f8:	01010413          	addi	s0,sp,16
    800015fc:	02051663          	bnez	a0,80001628 <either_copyout+0x3c>
    80001600:	00058513          	mv	a0,a1
    80001604:	00060593          	mv	a1,a2
    80001608:	0006861b          	sext.w	a2,a3
    8000160c:	00002097          	auipc	ra,0x2
    80001610:	c58080e7          	jalr	-936(ra) # 80003264 <__memmove>
    80001614:	00813083          	ld	ra,8(sp)
    80001618:	00013403          	ld	s0,0(sp)
    8000161c:	00000513          	li	a0,0
    80001620:	01010113          	addi	sp,sp,16
    80001624:	00008067          	ret
    80001628:	00003517          	auipc	a0,0x3
    8000162c:	a5050513          	addi	a0,a0,-1456 # 80004078 <CONSOLE_STATUS+0x68>
    80001630:	00001097          	auipc	ra,0x1
    80001634:	92c080e7          	jalr	-1748(ra) # 80001f5c <panic>

0000000080001638 <either_copyin>:
    80001638:	ff010113          	addi	sp,sp,-16
    8000163c:	00813023          	sd	s0,0(sp)
    80001640:	00113423          	sd	ra,8(sp)
    80001644:	01010413          	addi	s0,sp,16
    80001648:	02059463          	bnez	a1,80001670 <either_copyin+0x38>
    8000164c:	00060593          	mv	a1,a2
    80001650:	0006861b          	sext.w	a2,a3
    80001654:	00002097          	auipc	ra,0x2
    80001658:	c10080e7          	jalr	-1008(ra) # 80003264 <__memmove>
    8000165c:	00813083          	ld	ra,8(sp)
    80001660:	00013403          	ld	s0,0(sp)
    80001664:	00000513          	li	a0,0
    80001668:	01010113          	addi	sp,sp,16
    8000166c:	00008067          	ret
    80001670:	00003517          	auipc	a0,0x3
    80001674:	a3050513          	addi	a0,a0,-1488 # 800040a0 <CONSOLE_STATUS+0x90>
    80001678:	00001097          	auipc	ra,0x1
    8000167c:	8e4080e7          	jalr	-1820(ra) # 80001f5c <panic>

0000000080001680 <trapinit>:
    80001680:	ff010113          	addi	sp,sp,-16
    80001684:	00813423          	sd	s0,8(sp)
    80001688:	01010413          	addi	s0,sp,16
    8000168c:	00813403          	ld	s0,8(sp)
    80001690:	00003597          	auipc	a1,0x3
    80001694:	a3858593          	addi	a1,a1,-1480 # 800040c8 <CONSOLE_STATUS+0xb8>
    80001698:	00004517          	auipc	a0,0x4
    8000169c:	c9850513          	addi	a0,a0,-872 # 80005330 <tickslock>
    800016a0:	01010113          	addi	sp,sp,16
    800016a4:	00001317          	auipc	t1,0x1
    800016a8:	5c430067          	jr	1476(t1) # 80002c68 <initlock>

00000000800016ac <trapinithart>:
    800016ac:	ff010113          	addi	sp,sp,-16
    800016b0:	00813423          	sd	s0,8(sp)
    800016b4:	01010413          	addi	s0,sp,16
    800016b8:	00000797          	auipc	a5,0x0
    800016bc:	2f878793          	addi	a5,a5,760 # 800019b0 <kernelvec>
    800016c0:	10579073          	csrw	stvec,a5
    800016c4:	00813403          	ld	s0,8(sp)
    800016c8:	01010113          	addi	sp,sp,16
    800016cc:	00008067          	ret

00000000800016d0 <usertrap>:
    800016d0:	ff010113          	addi	sp,sp,-16
    800016d4:	00813423          	sd	s0,8(sp)
    800016d8:	01010413          	addi	s0,sp,16
    800016dc:	00813403          	ld	s0,8(sp)
    800016e0:	01010113          	addi	sp,sp,16
    800016e4:	00008067          	ret

00000000800016e8 <usertrapret>:
    800016e8:	ff010113          	addi	sp,sp,-16
    800016ec:	00813423          	sd	s0,8(sp)
    800016f0:	01010413          	addi	s0,sp,16
    800016f4:	00813403          	ld	s0,8(sp)
    800016f8:	01010113          	addi	sp,sp,16
    800016fc:	00008067          	ret

0000000080001700 <kerneltrap>:
    80001700:	fe010113          	addi	sp,sp,-32
    80001704:	00813823          	sd	s0,16(sp)
    80001708:	00113c23          	sd	ra,24(sp)
    8000170c:	00913423          	sd	s1,8(sp)
    80001710:	02010413          	addi	s0,sp,32
    80001714:	142025f3          	csrr	a1,scause
    80001718:	100027f3          	csrr	a5,sstatus
    8000171c:	0027f793          	andi	a5,a5,2
    80001720:	10079c63          	bnez	a5,80001838 <kerneltrap+0x138>
    80001724:	142027f3          	csrr	a5,scause
    80001728:	0207ce63          	bltz	a5,80001764 <kerneltrap+0x64>
    8000172c:	00003517          	auipc	a0,0x3
    80001730:	9e450513          	addi	a0,a0,-1564 # 80004110 <CONSOLE_STATUS+0x100>
    80001734:	00001097          	auipc	ra,0x1
    80001738:	884080e7          	jalr	-1916(ra) # 80001fb8 <__printf>
    8000173c:	141025f3          	csrr	a1,sepc
    80001740:	14302673          	csrr	a2,stval
    80001744:	00003517          	auipc	a0,0x3
    80001748:	9dc50513          	addi	a0,a0,-1572 # 80004120 <CONSOLE_STATUS+0x110>
    8000174c:	00001097          	auipc	ra,0x1
    80001750:	86c080e7          	jalr	-1940(ra) # 80001fb8 <__printf>
    80001754:	00003517          	auipc	a0,0x3
    80001758:	9e450513          	addi	a0,a0,-1564 # 80004138 <CONSOLE_STATUS+0x128>
    8000175c:	00001097          	auipc	ra,0x1
    80001760:	800080e7          	jalr	-2048(ra) # 80001f5c <panic>
    80001764:	0ff7f713          	andi	a4,a5,255
    80001768:	00900693          	li	a3,9
    8000176c:	04d70063          	beq	a4,a3,800017ac <kerneltrap+0xac>
    80001770:	fff00713          	li	a4,-1
    80001774:	03f71713          	slli	a4,a4,0x3f
    80001778:	00170713          	addi	a4,a4,1
    8000177c:	fae798e3          	bne	a5,a4,8000172c <kerneltrap+0x2c>
    80001780:	00000097          	auipc	ra,0x0
    80001784:	e00080e7          	jalr	-512(ra) # 80001580 <cpuid>
    80001788:	06050663          	beqz	a0,800017f4 <kerneltrap+0xf4>
    8000178c:	144027f3          	csrr	a5,sip
    80001790:	ffd7f793          	andi	a5,a5,-3
    80001794:	14479073          	csrw	sip,a5
    80001798:	01813083          	ld	ra,24(sp)
    8000179c:	01013403          	ld	s0,16(sp)
    800017a0:	00813483          	ld	s1,8(sp)
    800017a4:	02010113          	addi	sp,sp,32
    800017a8:	00008067          	ret
    800017ac:	00000097          	auipc	ra,0x0
    800017b0:	3c8080e7          	jalr	968(ra) # 80001b74 <plic_claim>
    800017b4:	00a00793          	li	a5,10
    800017b8:	00050493          	mv	s1,a0
    800017bc:	06f50863          	beq	a0,a5,8000182c <kerneltrap+0x12c>
    800017c0:	fc050ce3          	beqz	a0,80001798 <kerneltrap+0x98>
    800017c4:	00050593          	mv	a1,a0
    800017c8:	00003517          	auipc	a0,0x3
    800017cc:	92850513          	addi	a0,a0,-1752 # 800040f0 <CONSOLE_STATUS+0xe0>
    800017d0:	00000097          	auipc	ra,0x0
    800017d4:	7e8080e7          	jalr	2024(ra) # 80001fb8 <__printf>
    800017d8:	01013403          	ld	s0,16(sp)
    800017dc:	01813083          	ld	ra,24(sp)
    800017e0:	00048513          	mv	a0,s1
    800017e4:	00813483          	ld	s1,8(sp)
    800017e8:	02010113          	addi	sp,sp,32
    800017ec:	00000317          	auipc	t1,0x0
    800017f0:	3c030067          	jr	960(t1) # 80001bac <plic_complete>
    800017f4:	00004517          	auipc	a0,0x4
    800017f8:	b3c50513          	addi	a0,a0,-1220 # 80005330 <tickslock>
    800017fc:	00001097          	auipc	ra,0x1
    80001800:	490080e7          	jalr	1168(ra) # 80002c8c <acquire>
    80001804:	00003717          	auipc	a4,0x3
    80001808:	a5870713          	addi	a4,a4,-1448 # 8000425c <ticks>
    8000180c:	00072783          	lw	a5,0(a4)
    80001810:	00004517          	auipc	a0,0x4
    80001814:	b2050513          	addi	a0,a0,-1248 # 80005330 <tickslock>
    80001818:	0017879b          	addiw	a5,a5,1
    8000181c:	00f72023          	sw	a5,0(a4)
    80001820:	00001097          	auipc	ra,0x1
    80001824:	538080e7          	jalr	1336(ra) # 80002d58 <release>
    80001828:	f65ff06f          	j	8000178c <kerneltrap+0x8c>
    8000182c:	00001097          	auipc	ra,0x1
    80001830:	094080e7          	jalr	148(ra) # 800028c0 <uartintr>
    80001834:	fa5ff06f          	j	800017d8 <kerneltrap+0xd8>
    80001838:	00003517          	auipc	a0,0x3
    8000183c:	89850513          	addi	a0,a0,-1896 # 800040d0 <CONSOLE_STATUS+0xc0>
    80001840:	00000097          	auipc	ra,0x0
    80001844:	71c080e7          	jalr	1820(ra) # 80001f5c <panic>

0000000080001848 <clockintr>:
    80001848:	fe010113          	addi	sp,sp,-32
    8000184c:	00813823          	sd	s0,16(sp)
    80001850:	00913423          	sd	s1,8(sp)
    80001854:	00113c23          	sd	ra,24(sp)
    80001858:	02010413          	addi	s0,sp,32
    8000185c:	00004497          	auipc	s1,0x4
    80001860:	ad448493          	addi	s1,s1,-1324 # 80005330 <tickslock>
    80001864:	00048513          	mv	a0,s1
    80001868:	00001097          	auipc	ra,0x1
    8000186c:	424080e7          	jalr	1060(ra) # 80002c8c <acquire>
    80001870:	00003717          	auipc	a4,0x3
    80001874:	9ec70713          	addi	a4,a4,-1556 # 8000425c <ticks>
    80001878:	00072783          	lw	a5,0(a4)
    8000187c:	01013403          	ld	s0,16(sp)
    80001880:	01813083          	ld	ra,24(sp)
    80001884:	00048513          	mv	a0,s1
    80001888:	0017879b          	addiw	a5,a5,1
    8000188c:	00813483          	ld	s1,8(sp)
    80001890:	00f72023          	sw	a5,0(a4)
    80001894:	02010113          	addi	sp,sp,32
    80001898:	00001317          	auipc	t1,0x1
    8000189c:	4c030067          	jr	1216(t1) # 80002d58 <release>

00000000800018a0 <devintr>:
    800018a0:	142027f3          	csrr	a5,scause
    800018a4:	00000513          	li	a0,0
    800018a8:	0007c463          	bltz	a5,800018b0 <devintr+0x10>
    800018ac:	00008067          	ret
    800018b0:	fe010113          	addi	sp,sp,-32
    800018b4:	00813823          	sd	s0,16(sp)
    800018b8:	00113c23          	sd	ra,24(sp)
    800018bc:	00913423          	sd	s1,8(sp)
    800018c0:	02010413          	addi	s0,sp,32
    800018c4:	0ff7f713          	andi	a4,a5,255
    800018c8:	00900693          	li	a3,9
    800018cc:	04d70c63          	beq	a4,a3,80001924 <devintr+0x84>
    800018d0:	fff00713          	li	a4,-1
    800018d4:	03f71713          	slli	a4,a4,0x3f
    800018d8:	00170713          	addi	a4,a4,1
    800018dc:	00e78c63          	beq	a5,a4,800018f4 <devintr+0x54>
    800018e0:	01813083          	ld	ra,24(sp)
    800018e4:	01013403          	ld	s0,16(sp)
    800018e8:	00813483          	ld	s1,8(sp)
    800018ec:	02010113          	addi	sp,sp,32
    800018f0:	00008067          	ret
    800018f4:	00000097          	auipc	ra,0x0
    800018f8:	c8c080e7          	jalr	-884(ra) # 80001580 <cpuid>
    800018fc:	06050663          	beqz	a0,80001968 <devintr+0xc8>
    80001900:	144027f3          	csrr	a5,sip
    80001904:	ffd7f793          	andi	a5,a5,-3
    80001908:	14479073          	csrw	sip,a5
    8000190c:	01813083          	ld	ra,24(sp)
    80001910:	01013403          	ld	s0,16(sp)
    80001914:	00813483          	ld	s1,8(sp)
    80001918:	00200513          	li	a0,2
    8000191c:	02010113          	addi	sp,sp,32
    80001920:	00008067          	ret
    80001924:	00000097          	auipc	ra,0x0
    80001928:	250080e7          	jalr	592(ra) # 80001b74 <plic_claim>
    8000192c:	00a00793          	li	a5,10
    80001930:	00050493          	mv	s1,a0
    80001934:	06f50663          	beq	a0,a5,800019a0 <devintr+0x100>
    80001938:	00100513          	li	a0,1
    8000193c:	fa0482e3          	beqz	s1,800018e0 <devintr+0x40>
    80001940:	00048593          	mv	a1,s1
    80001944:	00002517          	auipc	a0,0x2
    80001948:	7ac50513          	addi	a0,a0,1964 # 800040f0 <CONSOLE_STATUS+0xe0>
    8000194c:	00000097          	auipc	ra,0x0
    80001950:	66c080e7          	jalr	1644(ra) # 80001fb8 <__printf>
    80001954:	00048513          	mv	a0,s1
    80001958:	00000097          	auipc	ra,0x0
    8000195c:	254080e7          	jalr	596(ra) # 80001bac <plic_complete>
    80001960:	00100513          	li	a0,1
    80001964:	f7dff06f          	j	800018e0 <devintr+0x40>
    80001968:	00004517          	auipc	a0,0x4
    8000196c:	9c850513          	addi	a0,a0,-1592 # 80005330 <tickslock>
    80001970:	00001097          	auipc	ra,0x1
    80001974:	31c080e7          	jalr	796(ra) # 80002c8c <acquire>
    80001978:	00003717          	auipc	a4,0x3
    8000197c:	8e470713          	addi	a4,a4,-1820 # 8000425c <ticks>
    80001980:	00072783          	lw	a5,0(a4)
    80001984:	00004517          	auipc	a0,0x4
    80001988:	9ac50513          	addi	a0,a0,-1620 # 80005330 <tickslock>
    8000198c:	0017879b          	addiw	a5,a5,1
    80001990:	00f72023          	sw	a5,0(a4)
    80001994:	00001097          	auipc	ra,0x1
    80001998:	3c4080e7          	jalr	964(ra) # 80002d58 <release>
    8000199c:	f65ff06f          	j	80001900 <devintr+0x60>
    800019a0:	00001097          	auipc	ra,0x1
    800019a4:	f20080e7          	jalr	-224(ra) # 800028c0 <uartintr>
    800019a8:	fadff06f          	j	80001954 <devintr+0xb4>
    800019ac:	0000                	unimp
	...

00000000800019b0 <kernelvec>:
    800019b0:	f0010113          	addi	sp,sp,-256
    800019b4:	00113023          	sd	ra,0(sp)
    800019b8:	00213423          	sd	sp,8(sp)
    800019bc:	00313823          	sd	gp,16(sp)
    800019c0:	00413c23          	sd	tp,24(sp)
    800019c4:	02513023          	sd	t0,32(sp)
    800019c8:	02613423          	sd	t1,40(sp)
    800019cc:	02713823          	sd	t2,48(sp)
    800019d0:	02813c23          	sd	s0,56(sp)
    800019d4:	04913023          	sd	s1,64(sp)
    800019d8:	04a13423          	sd	a0,72(sp)
    800019dc:	04b13823          	sd	a1,80(sp)
    800019e0:	04c13c23          	sd	a2,88(sp)
    800019e4:	06d13023          	sd	a3,96(sp)
    800019e8:	06e13423          	sd	a4,104(sp)
    800019ec:	06f13823          	sd	a5,112(sp)
    800019f0:	07013c23          	sd	a6,120(sp)
    800019f4:	09113023          	sd	a7,128(sp)
    800019f8:	09213423          	sd	s2,136(sp)
    800019fc:	09313823          	sd	s3,144(sp)
    80001a00:	09413c23          	sd	s4,152(sp)
    80001a04:	0b513023          	sd	s5,160(sp)
    80001a08:	0b613423          	sd	s6,168(sp)
    80001a0c:	0b713823          	sd	s7,176(sp)
    80001a10:	0b813c23          	sd	s8,184(sp)
    80001a14:	0d913023          	sd	s9,192(sp)
    80001a18:	0da13423          	sd	s10,200(sp)
    80001a1c:	0db13823          	sd	s11,208(sp)
    80001a20:	0dc13c23          	sd	t3,216(sp)
    80001a24:	0fd13023          	sd	t4,224(sp)
    80001a28:	0fe13423          	sd	t5,232(sp)
    80001a2c:	0ff13823          	sd	t6,240(sp)
    80001a30:	cd1ff0ef          	jal	ra,80001700 <kerneltrap>
    80001a34:	00013083          	ld	ra,0(sp)
    80001a38:	00813103          	ld	sp,8(sp)
    80001a3c:	01013183          	ld	gp,16(sp)
    80001a40:	02013283          	ld	t0,32(sp)
    80001a44:	02813303          	ld	t1,40(sp)
    80001a48:	03013383          	ld	t2,48(sp)
    80001a4c:	03813403          	ld	s0,56(sp)
    80001a50:	04013483          	ld	s1,64(sp)
    80001a54:	04813503          	ld	a0,72(sp)
    80001a58:	05013583          	ld	a1,80(sp)
    80001a5c:	05813603          	ld	a2,88(sp)
    80001a60:	06013683          	ld	a3,96(sp)
    80001a64:	06813703          	ld	a4,104(sp)
    80001a68:	07013783          	ld	a5,112(sp)
    80001a6c:	07813803          	ld	a6,120(sp)
    80001a70:	08013883          	ld	a7,128(sp)
    80001a74:	08813903          	ld	s2,136(sp)
    80001a78:	09013983          	ld	s3,144(sp)
    80001a7c:	09813a03          	ld	s4,152(sp)
    80001a80:	0a013a83          	ld	s5,160(sp)
    80001a84:	0a813b03          	ld	s6,168(sp)
    80001a88:	0b013b83          	ld	s7,176(sp)
    80001a8c:	0b813c03          	ld	s8,184(sp)
    80001a90:	0c013c83          	ld	s9,192(sp)
    80001a94:	0c813d03          	ld	s10,200(sp)
    80001a98:	0d013d83          	ld	s11,208(sp)
    80001a9c:	0d813e03          	ld	t3,216(sp)
    80001aa0:	0e013e83          	ld	t4,224(sp)
    80001aa4:	0e813f03          	ld	t5,232(sp)
    80001aa8:	0f013f83          	ld	t6,240(sp)
    80001aac:	10010113          	addi	sp,sp,256
    80001ab0:	10200073          	sret
    80001ab4:	00000013          	nop
    80001ab8:	00000013          	nop
    80001abc:	00000013          	nop

0000000080001ac0 <timervec>:
    80001ac0:	34051573          	csrrw	a0,mscratch,a0
    80001ac4:	00b53023          	sd	a1,0(a0)
    80001ac8:	00c53423          	sd	a2,8(a0)
    80001acc:	00d53823          	sd	a3,16(a0)
    80001ad0:	01853583          	ld	a1,24(a0)
    80001ad4:	02053603          	ld	a2,32(a0)
    80001ad8:	0005b683          	ld	a3,0(a1)
    80001adc:	00c686b3          	add	a3,a3,a2
    80001ae0:	00d5b023          	sd	a3,0(a1)
    80001ae4:	00200593          	li	a1,2
    80001ae8:	14459073          	csrw	sip,a1
    80001aec:	01053683          	ld	a3,16(a0)
    80001af0:	00853603          	ld	a2,8(a0)
    80001af4:	00053583          	ld	a1,0(a0)
    80001af8:	34051573          	csrrw	a0,mscratch,a0
    80001afc:	30200073          	mret

0000000080001b00 <plicinit>:
    80001b00:	ff010113          	addi	sp,sp,-16
    80001b04:	00813423          	sd	s0,8(sp)
    80001b08:	01010413          	addi	s0,sp,16
    80001b0c:	00813403          	ld	s0,8(sp)
    80001b10:	0c0007b7          	lui	a5,0xc000
    80001b14:	00100713          	li	a4,1
    80001b18:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80001b1c:	00e7a223          	sw	a4,4(a5)
    80001b20:	01010113          	addi	sp,sp,16
    80001b24:	00008067          	ret

0000000080001b28 <plicinithart>:
    80001b28:	ff010113          	addi	sp,sp,-16
    80001b2c:	00813023          	sd	s0,0(sp)
    80001b30:	00113423          	sd	ra,8(sp)
    80001b34:	01010413          	addi	s0,sp,16
    80001b38:	00000097          	auipc	ra,0x0
    80001b3c:	a48080e7          	jalr	-1464(ra) # 80001580 <cpuid>
    80001b40:	0085171b          	slliw	a4,a0,0x8
    80001b44:	0c0027b7          	lui	a5,0xc002
    80001b48:	00e787b3          	add	a5,a5,a4
    80001b4c:	40200713          	li	a4,1026
    80001b50:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80001b54:	00813083          	ld	ra,8(sp)
    80001b58:	00013403          	ld	s0,0(sp)
    80001b5c:	00d5151b          	slliw	a0,a0,0xd
    80001b60:	0c2017b7          	lui	a5,0xc201
    80001b64:	00a78533          	add	a0,a5,a0
    80001b68:	00052023          	sw	zero,0(a0)
    80001b6c:	01010113          	addi	sp,sp,16
    80001b70:	00008067          	ret

0000000080001b74 <plic_claim>:
    80001b74:	ff010113          	addi	sp,sp,-16
    80001b78:	00813023          	sd	s0,0(sp)
    80001b7c:	00113423          	sd	ra,8(sp)
    80001b80:	01010413          	addi	s0,sp,16
    80001b84:	00000097          	auipc	ra,0x0
    80001b88:	9fc080e7          	jalr	-1540(ra) # 80001580 <cpuid>
    80001b8c:	00813083          	ld	ra,8(sp)
    80001b90:	00013403          	ld	s0,0(sp)
    80001b94:	00d5151b          	slliw	a0,a0,0xd
    80001b98:	0c2017b7          	lui	a5,0xc201
    80001b9c:	00a78533          	add	a0,a5,a0
    80001ba0:	00452503          	lw	a0,4(a0)
    80001ba4:	01010113          	addi	sp,sp,16
    80001ba8:	00008067          	ret

0000000080001bac <plic_complete>:
    80001bac:	fe010113          	addi	sp,sp,-32
    80001bb0:	00813823          	sd	s0,16(sp)
    80001bb4:	00913423          	sd	s1,8(sp)
    80001bb8:	00113c23          	sd	ra,24(sp)
    80001bbc:	02010413          	addi	s0,sp,32
    80001bc0:	00050493          	mv	s1,a0
    80001bc4:	00000097          	auipc	ra,0x0
    80001bc8:	9bc080e7          	jalr	-1604(ra) # 80001580 <cpuid>
    80001bcc:	01813083          	ld	ra,24(sp)
    80001bd0:	01013403          	ld	s0,16(sp)
    80001bd4:	00d5179b          	slliw	a5,a0,0xd
    80001bd8:	0c201737          	lui	a4,0xc201
    80001bdc:	00f707b3          	add	a5,a4,a5
    80001be0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80001be4:	00813483          	ld	s1,8(sp)
    80001be8:	02010113          	addi	sp,sp,32
    80001bec:	00008067          	ret

0000000080001bf0 <consolewrite>:
    80001bf0:	fb010113          	addi	sp,sp,-80
    80001bf4:	04813023          	sd	s0,64(sp)
    80001bf8:	04113423          	sd	ra,72(sp)
    80001bfc:	02913c23          	sd	s1,56(sp)
    80001c00:	03213823          	sd	s2,48(sp)
    80001c04:	03313423          	sd	s3,40(sp)
    80001c08:	03413023          	sd	s4,32(sp)
    80001c0c:	01513c23          	sd	s5,24(sp)
    80001c10:	05010413          	addi	s0,sp,80
    80001c14:	06c05c63          	blez	a2,80001c8c <consolewrite+0x9c>
    80001c18:	00060993          	mv	s3,a2
    80001c1c:	00050a13          	mv	s4,a0
    80001c20:	00058493          	mv	s1,a1
    80001c24:	00000913          	li	s2,0
    80001c28:	fff00a93          	li	s5,-1
    80001c2c:	01c0006f          	j	80001c48 <consolewrite+0x58>
    80001c30:	fbf44503          	lbu	a0,-65(s0)
    80001c34:	0019091b          	addiw	s2,s2,1
    80001c38:	00148493          	addi	s1,s1,1
    80001c3c:	00001097          	auipc	ra,0x1
    80001c40:	a9c080e7          	jalr	-1380(ra) # 800026d8 <uartputc>
    80001c44:	03298063          	beq	s3,s2,80001c64 <consolewrite+0x74>
    80001c48:	00048613          	mv	a2,s1
    80001c4c:	00100693          	li	a3,1
    80001c50:	000a0593          	mv	a1,s4
    80001c54:	fbf40513          	addi	a0,s0,-65
    80001c58:	00000097          	auipc	ra,0x0
    80001c5c:	9e0080e7          	jalr	-1568(ra) # 80001638 <either_copyin>
    80001c60:	fd5518e3          	bne	a0,s5,80001c30 <consolewrite+0x40>
    80001c64:	04813083          	ld	ra,72(sp)
    80001c68:	04013403          	ld	s0,64(sp)
    80001c6c:	03813483          	ld	s1,56(sp)
    80001c70:	02813983          	ld	s3,40(sp)
    80001c74:	02013a03          	ld	s4,32(sp)
    80001c78:	01813a83          	ld	s5,24(sp)
    80001c7c:	00090513          	mv	a0,s2
    80001c80:	03013903          	ld	s2,48(sp)
    80001c84:	05010113          	addi	sp,sp,80
    80001c88:	00008067          	ret
    80001c8c:	00000913          	li	s2,0
    80001c90:	fd5ff06f          	j	80001c64 <consolewrite+0x74>

0000000080001c94 <consoleread>:
    80001c94:	f9010113          	addi	sp,sp,-112
    80001c98:	06813023          	sd	s0,96(sp)
    80001c9c:	04913c23          	sd	s1,88(sp)
    80001ca0:	05213823          	sd	s2,80(sp)
    80001ca4:	05313423          	sd	s3,72(sp)
    80001ca8:	05413023          	sd	s4,64(sp)
    80001cac:	03513c23          	sd	s5,56(sp)
    80001cb0:	03613823          	sd	s6,48(sp)
    80001cb4:	03713423          	sd	s7,40(sp)
    80001cb8:	03813023          	sd	s8,32(sp)
    80001cbc:	06113423          	sd	ra,104(sp)
    80001cc0:	01913c23          	sd	s9,24(sp)
    80001cc4:	07010413          	addi	s0,sp,112
    80001cc8:	00060b93          	mv	s7,a2
    80001ccc:	00050913          	mv	s2,a0
    80001cd0:	00058c13          	mv	s8,a1
    80001cd4:	00060b1b          	sext.w	s6,a2
    80001cd8:	00003497          	auipc	s1,0x3
    80001cdc:	67048493          	addi	s1,s1,1648 # 80005348 <cons>
    80001ce0:	00400993          	li	s3,4
    80001ce4:	fff00a13          	li	s4,-1
    80001ce8:	00a00a93          	li	s5,10
    80001cec:	05705e63          	blez	s7,80001d48 <consoleread+0xb4>
    80001cf0:	09c4a703          	lw	a4,156(s1)
    80001cf4:	0984a783          	lw	a5,152(s1)
    80001cf8:	0007071b          	sext.w	a4,a4
    80001cfc:	08e78463          	beq	a5,a4,80001d84 <consoleread+0xf0>
    80001d00:	07f7f713          	andi	a4,a5,127
    80001d04:	00e48733          	add	a4,s1,a4
    80001d08:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80001d0c:	0017869b          	addiw	a3,a5,1
    80001d10:	08d4ac23          	sw	a3,152(s1)
    80001d14:	00070c9b          	sext.w	s9,a4
    80001d18:	0b370663          	beq	a4,s3,80001dc4 <consoleread+0x130>
    80001d1c:	00100693          	li	a3,1
    80001d20:	f9f40613          	addi	a2,s0,-97
    80001d24:	000c0593          	mv	a1,s8
    80001d28:	00090513          	mv	a0,s2
    80001d2c:	f8e40fa3          	sb	a4,-97(s0)
    80001d30:	00000097          	auipc	ra,0x0
    80001d34:	8bc080e7          	jalr	-1860(ra) # 800015ec <either_copyout>
    80001d38:	01450863          	beq	a0,s4,80001d48 <consoleread+0xb4>
    80001d3c:	001c0c13          	addi	s8,s8,1
    80001d40:	fffb8b9b          	addiw	s7,s7,-1
    80001d44:	fb5c94e3          	bne	s9,s5,80001cec <consoleread+0x58>
    80001d48:	000b851b          	sext.w	a0,s7
    80001d4c:	06813083          	ld	ra,104(sp)
    80001d50:	06013403          	ld	s0,96(sp)
    80001d54:	05813483          	ld	s1,88(sp)
    80001d58:	05013903          	ld	s2,80(sp)
    80001d5c:	04813983          	ld	s3,72(sp)
    80001d60:	04013a03          	ld	s4,64(sp)
    80001d64:	03813a83          	ld	s5,56(sp)
    80001d68:	02813b83          	ld	s7,40(sp)
    80001d6c:	02013c03          	ld	s8,32(sp)
    80001d70:	01813c83          	ld	s9,24(sp)
    80001d74:	40ab053b          	subw	a0,s6,a0
    80001d78:	03013b03          	ld	s6,48(sp)
    80001d7c:	07010113          	addi	sp,sp,112
    80001d80:	00008067          	ret
    80001d84:	00001097          	auipc	ra,0x1
    80001d88:	1d8080e7          	jalr	472(ra) # 80002f5c <push_on>
    80001d8c:	0984a703          	lw	a4,152(s1)
    80001d90:	09c4a783          	lw	a5,156(s1)
    80001d94:	0007879b          	sext.w	a5,a5
    80001d98:	fef70ce3          	beq	a4,a5,80001d90 <consoleread+0xfc>
    80001d9c:	00001097          	auipc	ra,0x1
    80001da0:	234080e7          	jalr	564(ra) # 80002fd0 <pop_on>
    80001da4:	0984a783          	lw	a5,152(s1)
    80001da8:	07f7f713          	andi	a4,a5,127
    80001dac:	00e48733          	add	a4,s1,a4
    80001db0:	01874703          	lbu	a4,24(a4)
    80001db4:	0017869b          	addiw	a3,a5,1
    80001db8:	08d4ac23          	sw	a3,152(s1)
    80001dbc:	00070c9b          	sext.w	s9,a4
    80001dc0:	f5371ee3          	bne	a4,s3,80001d1c <consoleread+0x88>
    80001dc4:	000b851b          	sext.w	a0,s7
    80001dc8:	f96bf2e3          	bgeu	s7,s6,80001d4c <consoleread+0xb8>
    80001dcc:	08f4ac23          	sw	a5,152(s1)
    80001dd0:	f7dff06f          	j	80001d4c <consoleread+0xb8>

0000000080001dd4 <consputc>:
    80001dd4:	10000793          	li	a5,256
    80001dd8:	00f50663          	beq	a0,a5,80001de4 <consputc+0x10>
    80001ddc:	00001317          	auipc	t1,0x1
    80001de0:	9f430067          	jr	-1548(t1) # 800027d0 <uartputc_sync>
    80001de4:	ff010113          	addi	sp,sp,-16
    80001de8:	00113423          	sd	ra,8(sp)
    80001dec:	00813023          	sd	s0,0(sp)
    80001df0:	01010413          	addi	s0,sp,16
    80001df4:	00800513          	li	a0,8
    80001df8:	00001097          	auipc	ra,0x1
    80001dfc:	9d8080e7          	jalr	-1576(ra) # 800027d0 <uartputc_sync>
    80001e00:	02000513          	li	a0,32
    80001e04:	00001097          	auipc	ra,0x1
    80001e08:	9cc080e7          	jalr	-1588(ra) # 800027d0 <uartputc_sync>
    80001e0c:	00013403          	ld	s0,0(sp)
    80001e10:	00813083          	ld	ra,8(sp)
    80001e14:	00800513          	li	a0,8
    80001e18:	01010113          	addi	sp,sp,16
    80001e1c:	00001317          	auipc	t1,0x1
    80001e20:	9b430067          	jr	-1612(t1) # 800027d0 <uartputc_sync>

0000000080001e24 <consoleintr>:
    80001e24:	fe010113          	addi	sp,sp,-32
    80001e28:	00813823          	sd	s0,16(sp)
    80001e2c:	00913423          	sd	s1,8(sp)
    80001e30:	01213023          	sd	s2,0(sp)
    80001e34:	00113c23          	sd	ra,24(sp)
    80001e38:	02010413          	addi	s0,sp,32
    80001e3c:	00003917          	auipc	s2,0x3
    80001e40:	50c90913          	addi	s2,s2,1292 # 80005348 <cons>
    80001e44:	00050493          	mv	s1,a0
    80001e48:	00090513          	mv	a0,s2
    80001e4c:	00001097          	auipc	ra,0x1
    80001e50:	e40080e7          	jalr	-448(ra) # 80002c8c <acquire>
    80001e54:	02048c63          	beqz	s1,80001e8c <consoleintr+0x68>
    80001e58:	0a092783          	lw	a5,160(s2)
    80001e5c:	09892703          	lw	a4,152(s2)
    80001e60:	07f00693          	li	a3,127
    80001e64:	40e7873b          	subw	a4,a5,a4
    80001e68:	02e6e263          	bltu	a3,a4,80001e8c <consoleintr+0x68>
    80001e6c:	00d00713          	li	a4,13
    80001e70:	04e48063          	beq	s1,a4,80001eb0 <consoleintr+0x8c>
    80001e74:	07f7f713          	andi	a4,a5,127
    80001e78:	00e90733          	add	a4,s2,a4
    80001e7c:	0017879b          	addiw	a5,a5,1
    80001e80:	0af92023          	sw	a5,160(s2)
    80001e84:	00970c23          	sb	s1,24(a4)
    80001e88:	08f92e23          	sw	a5,156(s2)
    80001e8c:	01013403          	ld	s0,16(sp)
    80001e90:	01813083          	ld	ra,24(sp)
    80001e94:	00813483          	ld	s1,8(sp)
    80001e98:	00013903          	ld	s2,0(sp)
    80001e9c:	00003517          	auipc	a0,0x3
    80001ea0:	4ac50513          	addi	a0,a0,1196 # 80005348 <cons>
    80001ea4:	02010113          	addi	sp,sp,32
    80001ea8:	00001317          	auipc	t1,0x1
    80001eac:	eb030067          	jr	-336(t1) # 80002d58 <release>
    80001eb0:	00a00493          	li	s1,10
    80001eb4:	fc1ff06f          	j	80001e74 <consoleintr+0x50>

0000000080001eb8 <consoleinit>:
    80001eb8:	fe010113          	addi	sp,sp,-32
    80001ebc:	00113c23          	sd	ra,24(sp)
    80001ec0:	00813823          	sd	s0,16(sp)
    80001ec4:	00913423          	sd	s1,8(sp)
    80001ec8:	02010413          	addi	s0,sp,32
    80001ecc:	00003497          	auipc	s1,0x3
    80001ed0:	47c48493          	addi	s1,s1,1148 # 80005348 <cons>
    80001ed4:	00048513          	mv	a0,s1
    80001ed8:	00002597          	auipc	a1,0x2
    80001edc:	27058593          	addi	a1,a1,624 # 80004148 <CONSOLE_STATUS+0x138>
    80001ee0:	00001097          	auipc	ra,0x1
    80001ee4:	d88080e7          	jalr	-632(ra) # 80002c68 <initlock>
    80001ee8:	00000097          	auipc	ra,0x0
    80001eec:	7ac080e7          	jalr	1964(ra) # 80002694 <uartinit>
    80001ef0:	01813083          	ld	ra,24(sp)
    80001ef4:	01013403          	ld	s0,16(sp)
    80001ef8:	00000797          	auipc	a5,0x0
    80001efc:	d9c78793          	addi	a5,a5,-612 # 80001c94 <consoleread>
    80001f00:	0af4bc23          	sd	a5,184(s1)
    80001f04:	00000797          	auipc	a5,0x0
    80001f08:	cec78793          	addi	a5,a5,-788 # 80001bf0 <consolewrite>
    80001f0c:	0cf4b023          	sd	a5,192(s1)
    80001f10:	00813483          	ld	s1,8(sp)
    80001f14:	02010113          	addi	sp,sp,32
    80001f18:	00008067          	ret

0000000080001f1c <console_read>:
    80001f1c:	ff010113          	addi	sp,sp,-16
    80001f20:	00813423          	sd	s0,8(sp)
    80001f24:	01010413          	addi	s0,sp,16
    80001f28:	00813403          	ld	s0,8(sp)
    80001f2c:	00003317          	auipc	t1,0x3
    80001f30:	4d433303          	ld	t1,1236(t1) # 80005400 <devsw+0x10>
    80001f34:	01010113          	addi	sp,sp,16
    80001f38:	00030067          	jr	t1

0000000080001f3c <console_write>:
    80001f3c:	ff010113          	addi	sp,sp,-16
    80001f40:	00813423          	sd	s0,8(sp)
    80001f44:	01010413          	addi	s0,sp,16
    80001f48:	00813403          	ld	s0,8(sp)
    80001f4c:	00003317          	auipc	t1,0x3
    80001f50:	4bc33303          	ld	t1,1212(t1) # 80005408 <devsw+0x18>
    80001f54:	01010113          	addi	sp,sp,16
    80001f58:	00030067          	jr	t1

0000000080001f5c <panic>:
    80001f5c:	fe010113          	addi	sp,sp,-32
    80001f60:	00113c23          	sd	ra,24(sp)
    80001f64:	00813823          	sd	s0,16(sp)
    80001f68:	00913423          	sd	s1,8(sp)
    80001f6c:	02010413          	addi	s0,sp,32
    80001f70:	00050493          	mv	s1,a0
    80001f74:	00002517          	auipc	a0,0x2
    80001f78:	1dc50513          	addi	a0,a0,476 # 80004150 <CONSOLE_STATUS+0x140>
    80001f7c:	00003797          	auipc	a5,0x3
    80001f80:	5207a623          	sw	zero,1324(a5) # 800054a8 <pr+0x18>
    80001f84:	00000097          	auipc	ra,0x0
    80001f88:	034080e7          	jalr	52(ra) # 80001fb8 <__printf>
    80001f8c:	00048513          	mv	a0,s1
    80001f90:	00000097          	auipc	ra,0x0
    80001f94:	028080e7          	jalr	40(ra) # 80001fb8 <__printf>
    80001f98:	00002517          	auipc	a0,0x2
    80001f9c:	19850513          	addi	a0,a0,408 # 80004130 <CONSOLE_STATUS+0x120>
    80001fa0:	00000097          	auipc	ra,0x0
    80001fa4:	018080e7          	jalr	24(ra) # 80001fb8 <__printf>
    80001fa8:	00100793          	li	a5,1
    80001fac:	00002717          	auipc	a4,0x2
    80001fb0:	2af72a23          	sw	a5,692(a4) # 80004260 <panicked>
    80001fb4:	0000006f          	j	80001fb4 <panic+0x58>

0000000080001fb8 <__printf>:
    80001fb8:	f3010113          	addi	sp,sp,-208
    80001fbc:	08813023          	sd	s0,128(sp)
    80001fc0:	07313423          	sd	s3,104(sp)
    80001fc4:	09010413          	addi	s0,sp,144
    80001fc8:	05813023          	sd	s8,64(sp)
    80001fcc:	08113423          	sd	ra,136(sp)
    80001fd0:	06913c23          	sd	s1,120(sp)
    80001fd4:	07213823          	sd	s2,112(sp)
    80001fd8:	07413023          	sd	s4,96(sp)
    80001fdc:	05513c23          	sd	s5,88(sp)
    80001fe0:	05613823          	sd	s6,80(sp)
    80001fe4:	05713423          	sd	s7,72(sp)
    80001fe8:	03913c23          	sd	s9,56(sp)
    80001fec:	03a13823          	sd	s10,48(sp)
    80001ff0:	03b13423          	sd	s11,40(sp)
    80001ff4:	00003317          	auipc	t1,0x3
    80001ff8:	49c30313          	addi	t1,t1,1180 # 80005490 <pr>
    80001ffc:	01832c03          	lw	s8,24(t1)
    80002000:	00b43423          	sd	a1,8(s0)
    80002004:	00c43823          	sd	a2,16(s0)
    80002008:	00d43c23          	sd	a3,24(s0)
    8000200c:	02e43023          	sd	a4,32(s0)
    80002010:	02f43423          	sd	a5,40(s0)
    80002014:	03043823          	sd	a6,48(s0)
    80002018:	03143c23          	sd	a7,56(s0)
    8000201c:	00050993          	mv	s3,a0
    80002020:	4a0c1663          	bnez	s8,800024cc <__printf+0x514>
    80002024:	60098c63          	beqz	s3,8000263c <__printf+0x684>
    80002028:	0009c503          	lbu	a0,0(s3)
    8000202c:	00840793          	addi	a5,s0,8
    80002030:	f6f43c23          	sd	a5,-136(s0)
    80002034:	00000493          	li	s1,0
    80002038:	22050063          	beqz	a0,80002258 <__printf+0x2a0>
    8000203c:	00002a37          	lui	s4,0x2
    80002040:	00018ab7          	lui	s5,0x18
    80002044:	000f4b37          	lui	s6,0xf4
    80002048:	00989bb7          	lui	s7,0x989
    8000204c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80002050:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80002054:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80002058:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000205c:	00148c9b          	addiw	s9,s1,1
    80002060:	02500793          	li	a5,37
    80002064:	01998933          	add	s2,s3,s9
    80002068:	38f51263          	bne	a0,a5,800023ec <__printf+0x434>
    8000206c:	00094783          	lbu	a5,0(s2)
    80002070:	00078c9b          	sext.w	s9,a5
    80002074:	1e078263          	beqz	a5,80002258 <__printf+0x2a0>
    80002078:	0024849b          	addiw	s1,s1,2
    8000207c:	07000713          	li	a4,112
    80002080:	00998933          	add	s2,s3,s1
    80002084:	38e78a63          	beq	a5,a4,80002418 <__printf+0x460>
    80002088:	20f76863          	bltu	a4,a5,80002298 <__printf+0x2e0>
    8000208c:	42a78863          	beq	a5,a0,800024bc <__printf+0x504>
    80002090:	06400713          	li	a4,100
    80002094:	40e79663          	bne	a5,a4,800024a0 <__printf+0x4e8>
    80002098:	f7843783          	ld	a5,-136(s0)
    8000209c:	0007a603          	lw	a2,0(a5)
    800020a0:	00878793          	addi	a5,a5,8
    800020a4:	f6f43c23          	sd	a5,-136(s0)
    800020a8:	42064a63          	bltz	a2,800024dc <__printf+0x524>
    800020ac:	00a00713          	li	a4,10
    800020b0:	02e677bb          	remuw	a5,a2,a4
    800020b4:	00002d97          	auipc	s11,0x2
    800020b8:	0c4d8d93          	addi	s11,s11,196 # 80004178 <digits>
    800020bc:	00900593          	li	a1,9
    800020c0:	0006051b          	sext.w	a0,a2
    800020c4:	00000c93          	li	s9,0
    800020c8:	02079793          	slli	a5,a5,0x20
    800020cc:	0207d793          	srli	a5,a5,0x20
    800020d0:	00fd87b3          	add	a5,s11,a5
    800020d4:	0007c783          	lbu	a5,0(a5)
    800020d8:	02e656bb          	divuw	a3,a2,a4
    800020dc:	f8f40023          	sb	a5,-128(s0)
    800020e0:	14c5d863          	bge	a1,a2,80002230 <__printf+0x278>
    800020e4:	06300593          	li	a1,99
    800020e8:	00100c93          	li	s9,1
    800020ec:	02e6f7bb          	remuw	a5,a3,a4
    800020f0:	02079793          	slli	a5,a5,0x20
    800020f4:	0207d793          	srli	a5,a5,0x20
    800020f8:	00fd87b3          	add	a5,s11,a5
    800020fc:	0007c783          	lbu	a5,0(a5)
    80002100:	02e6d73b          	divuw	a4,a3,a4
    80002104:	f8f400a3          	sb	a5,-127(s0)
    80002108:	12a5f463          	bgeu	a1,a0,80002230 <__printf+0x278>
    8000210c:	00a00693          	li	a3,10
    80002110:	00900593          	li	a1,9
    80002114:	02d777bb          	remuw	a5,a4,a3
    80002118:	02079793          	slli	a5,a5,0x20
    8000211c:	0207d793          	srli	a5,a5,0x20
    80002120:	00fd87b3          	add	a5,s11,a5
    80002124:	0007c503          	lbu	a0,0(a5)
    80002128:	02d757bb          	divuw	a5,a4,a3
    8000212c:	f8a40123          	sb	a0,-126(s0)
    80002130:	48e5f263          	bgeu	a1,a4,800025b4 <__printf+0x5fc>
    80002134:	06300513          	li	a0,99
    80002138:	02d7f5bb          	remuw	a1,a5,a3
    8000213c:	02059593          	slli	a1,a1,0x20
    80002140:	0205d593          	srli	a1,a1,0x20
    80002144:	00bd85b3          	add	a1,s11,a1
    80002148:	0005c583          	lbu	a1,0(a1)
    8000214c:	02d7d7bb          	divuw	a5,a5,a3
    80002150:	f8b401a3          	sb	a1,-125(s0)
    80002154:	48e57263          	bgeu	a0,a4,800025d8 <__printf+0x620>
    80002158:	3e700513          	li	a0,999
    8000215c:	02d7f5bb          	remuw	a1,a5,a3
    80002160:	02059593          	slli	a1,a1,0x20
    80002164:	0205d593          	srli	a1,a1,0x20
    80002168:	00bd85b3          	add	a1,s11,a1
    8000216c:	0005c583          	lbu	a1,0(a1)
    80002170:	02d7d7bb          	divuw	a5,a5,a3
    80002174:	f8b40223          	sb	a1,-124(s0)
    80002178:	46e57663          	bgeu	a0,a4,800025e4 <__printf+0x62c>
    8000217c:	02d7f5bb          	remuw	a1,a5,a3
    80002180:	02059593          	slli	a1,a1,0x20
    80002184:	0205d593          	srli	a1,a1,0x20
    80002188:	00bd85b3          	add	a1,s11,a1
    8000218c:	0005c583          	lbu	a1,0(a1)
    80002190:	02d7d7bb          	divuw	a5,a5,a3
    80002194:	f8b402a3          	sb	a1,-123(s0)
    80002198:	46ea7863          	bgeu	s4,a4,80002608 <__printf+0x650>
    8000219c:	02d7f5bb          	remuw	a1,a5,a3
    800021a0:	02059593          	slli	a1,a1,0x20
    800021a4:	0205d593          	srli	a1,a1,0x20
    800021a8:	00bd85b3          	add	a1,s11,a1
    800021ac:	0005c583          	lbu	a1,0(a1)
    800021b0:	02d7d7bb          	divuw	a5,a5,a3
    800021b4:	f8b40323          	sb	a1,-122(s0)
    800021b8:	3eeaf863          	bgeu	s5,a4,800025a8 <__printf+0x5f0>
    800021bc:	02d7f5bb          	remuw	a1,a5,a3
    800021c0:	02059593          	slli	a1,a1,0x20
    800021c4:	0205d593          	srli	a1,a1,0x20
    800021c8:	00bd85b3          	add	a1,s11,a1
    800021cc:	0005c583          	lbu	a1,0(a1)
    800021d0:	02d7d7bb          	divuw	a5,a5,a3
    800021d4:	f8b403a3          	sb	a1,-121(s0)
    800021d8:	42eb7e63          	bgeu	s6,a4,80002614 <__printf+0x65c>
    800021dc:	02d7f5bb          	remuw	a1,a5,a3
    800021e0:	02059593          	slli	a1,a1,0x20
    800021e4:	0205d593          	srli	a1,a1,0x20
    800021e8:	00bd85b3          	add	a1,s11,a1
    800021ec:	0005c583          	lbu	a1,0(a1)
    800021f0:	02d7d7bb          	divuw	a5,a5,a3
    800021f4:	f8b40423          	sb	a1,-120(s0)
    800021f8:	42ebfc63          	bgeu	s7,a4,80002630 <__printf+0x678>
    800021fc:	02079793          	slli	a5,a5,0x20
    80002200:	0207d793          	srli	a5,a5,0x20
    80002204:	00fd8db3          	add	s11,s11,a5
    80002208:	000dc703          	lbu	a4,0(s11)
    8000220c:	00a00793          	li	a5,10
    80002210:	00900c93          	li	s9,9
    80002214:	f8e404a3          	sb	a4,-119(s0)
    80002218:	00065c63          	bgez	a2,80002230 <__printf+0x278>
    8000221c:	f9040713          	addi	a4,s0,-112
    80002220:	00f70733          	add	a4,a4,a5
    80002224:	02d00693          	li	a3,45
    80002228:	fed70823          	sb	a3,-16(a4)
    8000222c:	00078c93          	mv	s9,a5
    80002230:	f8040793          	addi	a5,s0,-128
    80002234:	01978cb3          	add	s9,a5,s9
    80002238:	f7f40d13          	addi	s10,s0,-129
    8000223c:	000cc503          	lbu	a0,0(s9)
    80002240:	fffc8c93          	addi	s9,s9,-1
    80002244:	00000097          	auipc	ra,0x0
    80002248:	b90080e7          	jalr	-1136(ra) # 80001dd4 <consputc>
    8000224c:	ffac98e3          	bne	s9,s10,8000223c <__printf+0x284>
    80002250:	00094503          	lbu	a0,0(s2)
    80002254:	e00514e3          	bnez	a0,8000205c <__printf+0xa4>
    80002258:	1a0c1663          	bnez	s8,80002404 <__printf+0x44c>
    8000225c:	08813083          	ld	ra,136(sp)
    80002260:	08013403          	ld	s0,128(sp)
    80002264:	07813483          	ld	s1,120(sp)
    80002268:	07013903          	ld	s2,112(sp)
    8000226c:	06813983          	ld	s3,104(sp)
    80002270:	06013a03          	ld	s4,96(sp)
    80002274:	05813a83          	ld	s5,88(sp)
    80002278:	05013b03          	ld	s6,80(sp)
    8000227c:	04813b83          	ld	s7,72(sp)
    80002280:	04013c03          	ld	s8,64(sp)
    80002284:	03813c83          	ld	s9,56(sp)
    80002288:	03013d03          	ld	s10,48(sp)
    8000228c:	02813d83          	ld	s11,40(sp)
    80002290:	0d010113          	addi	sp,sp,208
    80002294:	00008067          	ret
    80002298:	07300713          	li	a4,115
    8000229c:	1ce78a63          	beq	a5,a4,80002470 <__printf+0x4b8>
    800022a0:	07800713          	li	a4,120
    800022a4:	1ee79e63          	bne	a5,a4,800024a0 <__printf+0x4e8>
    800022a8:	f7843783          	ld	a5,-136(s0)
    800022ac:	0007a703          	lw	a4,0(a5)
    800022b0:	00878793          	addi	a5,a5,8
    800022b4:	f6f43c23          	sd	a5,-136(s0)
    800022b8:	28074263          	bltz	a4,8000253c <__printf+0x584>
    800022bc:	00002d97          	auipc	s11,0x2
    800022c0:	ebcd8d93          	addi	s11,s11,-324 # 80004178 <digits>
    800022c4:	00f77793          	andi	a5,a4,15
    800022c8:	00fd87b3          	add	a5,s11,a5
    800022cc:	0007c683          	lbu	a3,0(a5)
    800022d0:	00f00613          	li	a2,15
    800022d4:	0007079b          	sext.w	a5,a4
    800022d8:	f8d40023          	sb	a3,-128(s0)
    800022dc:	0047559b          	srliw	a1,a4,0x4
    800022e0:	0047569b          	srliw	a3,a4,0x4
    800022e4:	00000c93          	li	s9,0
    800022e8:	0ee65063          	bge	a2,a4,800023c8 <__printf+0x410>
    800022ec:	00f6f693          	andi	a3,a3,15
    800022f0:	00dd86b3          	add	a3,s11,a3
    800022f4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    800022f8:	0087d79b          	srliw	a5,a5,0x8
    800022fc:	00100c93          	li	s9,1
    80002300:	f8d400a3          	sb	a3,-127(s0)
    80002304:	0cb67263          	bgeu	a2,a1,800023c8 <__printf+0x410>
    80002308:	00f7f693          	andi	a3,a5,15
    8000230c:	00dd86b3          	add	a3,s11,a3
    80002310:	0006c583          	lbu	a1,0(a3)
    80002314:	00f00613          	li	a2,15
    80002318:	0047d69b          	srliw	a3,a5,0x4
    8000231c:	f8b40123          	sb	a1,-126(s0)
    80002320:	0047d593          	srli	a1,a5,0x4
    80002324:	28f67e63          	bgeu	a2,a5,800025c0 <__printf+0x608>
    80002328:	00f6f693          	andi	a3,a3,15
    8000232c:	00dd86b3          	add	a3,s11,a3
    80002330:	0006c503          	lbu	a0,0(a3)
    80002334:	0087d813          	srli	a6,a5,0x8
    80002338:	0087d69b          	srliw	a3,a5,0x8
    8000233c:	f8a401a3          	sb	a0,-125(s0)
    80002340:	28b67663          	bgeu	a2,a1,800025cc <__printf+0x614>
    80002344:	00f6f693          	andi	a3,a3,15
    80002348:	00dd86b3          	add	a3,s11,a3
    8000234c:	0006c583          	lbu	a1,0(a3)
    80002350:	00c7d513          	srli	a0,a5,0xc
    80002354:	00c7d69b          	srliw	a3,a5,0xc
    80002358:	f8b40223          	sb	a1,-124(s0)
    8000235c:	29067a63          	bgeu	a2,a6,800025f0 <__printf+0x638>
    80002360:	00f6f693          	andi	a3,a3,15
    80002364:	00dd86b3          	add	a3,s11,a3
    80002368:	0006c583          	lbu	a1,0(a3)
    8000236c:	0107d813          	srli	a6,a5,0x10
    80002370:	0107d69b          	srliw	a3,a5,0x10
    80002374:	f8b402a3          	sb	a1,-123(s0)
    80002378:	28a67263          	bgeu	a2,a0,800025fc <__printf+0x644>
    8000237c:	00f6f693          	andi	a3,a3,15
    80002380:	00dd86b3          	add	a3,s11,a3
    80002384:	0006c683          	lbu	a3,0(a3)
    80002388:	0147d79b          	srliw	a5,a5,0x14
    8000238c:	f8d40323          	sb	a3,-122(s0)
    80002390:	21067663          	bgeu	a2,a6,8000259c <__printf+0x5e4>
    80002394:	02079793          	slli	a5,a5,0x20
    80002398:	0207d793          	srli	a5,a5,0x20
    8000239c:	00fd8db3          	add	s11,s11,a5
    800023a0:	000dc683          	lbu	a3,0(s11)
    800023a4:	00800793          	li	a5,8
    800023a8:	00700c93          	li	s9,7
    800023ac:	f8d403a3          	sb	a3,-121(s0)
    800023b0:	00075c63          	bgez	a4,800023c8 <__printf+0x410>
    800023b4:	f9040713          	addi	a4,s0,-112
    800023b8:	00f70733          	add	a4,a4,a5
    800023bc:	02d00693          	li	a3,45
    800023c0:	fed70823          	sb	a3,-16(a4)
    800023c4:	00078c93          	mv	s9,a5
    800023c8:	f8040793          	addi	a5,s0,-128
    800023cc:	01978cb3          	add	s9,a5,s9
    800023d0:	f7f40d13          	addi	s10,s0,-129
    800023d4:	000cc503          	lbu	a0,0(s9)
    800023d8:	fffc8c93          	addi	s9,s9,-1
    800023dc:	00000097          	auipc	ra,0x0
    800023e0:	9f8080e7          	jalr	-1544(ra) # 80001dd4 <consputc>
    800023e4:	ff9d18e3          	bne	s10,s9,800023d4 <__printf+0x41c>
    800023e8:	0100006f          	j	800023f8 <__printf+0x440>
    800023ec:	00000097          	auipc	ra,0x0
    800023f0:	9e8080e7          	jalr	-1560(ra) # 80001dd4 <consputc>
    800023f4:	000c8493          	mv	s1,s9
    800023f8:	00094503          	lbu	a0,0(s2)
    800023fc:	c60510e3          	bnez	a0,8000205c <__printf+0xa4>
    80002400:	e40c0ee3          	beqz	s8,8000225c <__printf+0x2a4>
    80002404:	00003517          	auipc	a0,0x3
    80002408:	08c50513          	addi	a0,a0,140 # 80005490 <pr>
    8000240c:	00001097          	auipc	ra,0x1
    80002410:	94c080e7          	jalr	-1716(ra) # 80002d58 <release>
    80002414:	e49ff06f          	j	8000225c <__printf+0x2a4>
    80002418:	f7843783          	ld	a5,-136(s0)
    8000241c:	03000513          	li	a0,48
    80002420:	01000d13          	li	s10,16
    80002424:	00878713          	addi	a4,a5,8
    80002428:	0007bc83          	ld	s9,0(a5)
    8000242c:	f6e43c23          	sd	a4,-136(s0)
    80002430:	00000097          	auipc	ra,0x0
    80002434:	9a4080e7          	jalr	-1628(ra) # 80001dd4 <consputc>
    80002438:	07800513          	li	a0,120
    8000243c:	00000097          	auipc	ra,0x0
    80002440:	998080e7          	jalr	-1640(ra) # 80001dd4 <consputc>
    80002444:	00002d97          	auipc	s11,0x2
    80002448:	d34d8d93          	addi	s11,s11,-716 # 80004178 <digits>
    8000244c:	03ccd793          	srli	a5,s9,0x3c
    80002450:	00fd87b3          	add	a5,s11,a5
    80002454:	0007c503          	lbu	a0,0(a5)
    80002458:	fffd0d1b          	addiw	s10,s10,-1
    8000245c:	004c9c93          	slli	s9,s9,0x4
    80002460:	00000097          	auipc	ra,0x0
    80002464:	974080e7          	jalr	-1676(ra) # 80001dd4 <consputc>
    80002468:	fe0d12e3          	bnez	s10,8000244c <__printf+0x494>
    8000246c:	f8dff06f          	j	800023f8 <__printf+0x440>
    80002470:	f7843783          	ld	a5,-136(s0)
    80002474:	0007bc83          	ld	s9,0(a5)
    80002478:	00878793          	addi	a5,a5,8
    8000247c:	f6f43c23          	sd	a5,-136(s0)
    80002480:	000c9a63          	bnez	s9,80002494 <__printf+0x4dc>
    80002484:	1080006f          	j	8000258c <__printf+0x5d4>
    80002488:	001c8c93          	addi	s9,s9,1
    8000248c:	00000097          	auipc	ra,0x0
    80002490:	948080e7          	jalr	-1720(ra) # 80001dd4 <consputc>
    80002494:	000cc503          	lbu	a0,0(s9)
    80002498:	fe0518e3          	bnez	a0,80002488 <__printf+0x4d0>
    8000249c:	f5dff06f          	j	800023f8 <__printf+0x440>
    800024a0:	02500513          	li	a0,37
    800024a4:	00000097          	auipc	ra,0x0
    800024a8:	930080e7          	jalr	-1744(ra) # 80001dd4 <consputc>
    800024ac:	000c8513          	mv	a0,s9
    800024b0:	00000097          	auipc	ra,0x0
    800024b4:	924080e7          	jalr	-1756(ra) # 80001dd4 <consputc>
    800024b8:	f41ff06f          	j	800023f8 <__printf+0x440>
    800024bc:	02500513          	li	a0,37
    800024c0:	00000097          	auipc	ra,0x0
    800024c4:	914080e7          	jalr	-1772(ra) # 80001dd4 <consputc>
    800024c8:	f31ff06f          	j	800023f8 <__printf+0x440>
    800024cc:	00030513          	mv	a0,t1
    800024d0:	00000097          	auipc	ra,0x0
    800024d4:	7bc080e7          	jalr	1980(ra) # 80002c8c <acquire>
    800024d8:	b4dff06f          	j	80002024 <__printf+0x6c>
    800024dc:	40c0053b          	negw	a0,a2
    800024e0:	00a00713          	li	a4,10
    800024e4:	02e576bb          	remuw	a3,a0,a4
    800024e8:	00002d97          	auipc	s11,0x2
    800024ec:	c90d8d93          	addi	s11,s11,-880 # 80004178 <digits>
    800024f0:	ff700593          	li	a1,-9
    800024f4:	02069693          	slli	a3,a3,0x20
    800024f8:	0206d693          	srli	a3,a3,0x20
    800024fc:	00dd86b3          	add	a3,s11,a3
    80002500:	0006c683          	lbu	a3,0(a3)
    80002504:	02e557bb          	divuw	a5,a0,a4
    80002508:	f8d40023          	sb	a3,-128(s0)
    8000250c:	10b65e63          	bge	a2,a1,80002628 <__printf+0x670>
    80002510:	06300593          	li	a1,99
    80002514:	02e7f6bb          	remuw	a3,a5,a4
    80002518:	02069693          	slli	a3,a3,0x20
    8000251c:	0206d693          	srli	a3,a3,0x20
    80002520:	00dd86b3          	add	a3,s11,a3
    80002524:	0006c683          	lbu	a3,0(a3)
    80002528:	02e7d73b          	divuw	a4,a5,a4
    8000252c:	00200793          	li	a5,2
    80002530:	f8d400a3          	sb	a3,-127(s0)
    80002534:	bca5ece3          	bltu	a1,a0,8000210c <__printf+0x154>
    80002538:	ce5ff06f          	j	8000221c <__printf+0x264>
    8000253c:	40e007bb          	negw	a5,a4
    80002540:	00002d97          	auipc	s11,0x2
    80002544:	c38d8d93          	addi	s11,s11,-968 # 80004178 <digits>
    80002548:	00f7f693          	andi	a3,a5,15
    8000254c:	00dd86b3          	add	a3,s11,a3
    80002550:	0006c583          	lbu	a1,0(a3)
    80002554:	ff100613          	li	a2,-15
    80002558:	0047d69b          	srliw	a3,a5,0x4
    8000255c:	f8b40023          	sb	a1,-128(s0)
    80002560:	0047d59b          	srliw	a1,a5,0x4
    80002564:	0ac75e63          	bge	a4,a2,80002620 <__printf+0x668>
    80002568:	00f6f693          	andi	a3,a3,15
    8000256c:	00dd86b3          	add	a3,s11,a3
    80002570:	0006c603          	lbu	a2,0(a3)
    80002574:	00f00693          	li	a3,15
    80002578:	0087d79b          	srliw	a5,a5,0x8
    8000257c:	f8c400a3          	sb	a2,-127(s0)
    80002580:	d8b6e4e3          	bltu	a3,a1,80002308 <__printf+0x350>
    80002584:	00200793          	li	a5,2
    80002588:	e2dff06f          	j	800023b4 <__printf+0x3fc>
    8000258c:	00002c97          	auipc	s9,0x2
    80002590:	bccc8c93          	addi	s9,s9,-1076 # 80004158 <CONSOLE_STATUS+0x148>
    80002594:	02800513          	li	a0,40
    80002598:	ef1ff06f          	j	80002488 <__printf+0x4d0>
    8000259c:	00700793          	li	a5,7
    800025a0:	00600c93          	li	s9,6
    800025a4:	e0dff06f          	j	800023b0 <__printf+0x3f8>
    800025a8:	00700793          	li	a5,7
    800025ac:	00600c93          	li	s9,6
    800025b0:	c69ff06f          	j	80002218 <__printf+0x260>
    800025b4:	00300793          	li	a5,3
    800025b8:	00200c93          	li	s9,2
    800025bc:	c5dff06f          	j	80002218 <__printf+0x260>
    800025c0:	00300793          	li	a5,3
    800025c4:	00200c93          	li	s9,2
    800025c8:	de9ff06f          	j	800023b0 <__printf+0x3f8>
    800025cc:	00400793          	li	a5,4
    800025d0:	00300c93          	li	s9,3
    800025d4:	dddff06f          	j	800023b0 <__printf+0x3f8>
    800025d8:	00400793          	li	a5,4
    800025dc:	00300c93          	li	s9,3
    800025e0:	c39ff06f          	j	80002218 <__printf+0x260>
    800025e4:	00500793          	li	a5,5
    800025e8:	00400c93          	li	s9,4
    800025ec:	c2dff06f          	j	80002218 <__printf+0x260>
    800025f0:	00500793          	li	a5,5
    800025f4:	00400c93          	li	s9,4
    800025f8:	db9ff06f          	j	800023b0 <__printf+0x3f8>
    800025fc:	00600793          	li	a5,6
    80002600:	00500c93          	li	s9,5
    80002604:	dadff06f          	j	800023b0 <__printf+0x3f8>
    80002608:	00600793          	li	a5,6
    8000260c:	00500c93          	li	s9,5
    80002610:	c09ff06f          	j	80002218 <__printf+0x260>
    80002614:	00800793          	li	a5,8
    80002618:	00700c93          	li	s9,7
    8000261c:	bfdff06f          	j	80002218 <__printf+0x260>
    80002620:	00100793          	li	a5,1
    80002624:	d91ff06f          	j	800023b4 <__printf+0x3fc>
    80002628:	00100793          	li	a5,1
    8000262c:	bf1ff06f          	j	8000221c <__printf+0x264>
    80002630:	00900793          	li	a5,9
    80002634:	00800c93          	li	s9,8
    80002638:	be1ff06f          	j	80002218 <__printf+0x260>
    8000263c:	00002517          	auipc	a0,0x2
    80002640:	b2450513          	addi	a0,a0,-1244 # 80004160 <CONSOLE_STATUS+0x150>
    80002644:	00000097          	auipc	ra,0x0
    80002648:	918080e7          	jalr	-1768(ra) # 80001f5c <panic>

000000008000264c <printfinit>:
    8000264c:	fe010113          	addi	sp,sp,-32
    80002650:	00813823          	sd	s0,16(sp)
    80002654:	00913423          	sd	s1,8(sp)
    80002658:	00113c23          	sd	ra,24(sp)
    8000265c:	02010413          	addi	s0,sp,32
    80002660:	00003497          	auipc	s1,0x3
    80002664:	e3048493          	addi	s1,s1,-464 # 80005490 <pr>
    80002668:	00048513          	mv	a0,s1
    8000266c:	00002597          	auipc	a1,0x2
    80002670:	b0458593          	addi	a1,a1,-1276 # 80004170 <CONSOLE_STATUS+0x160>
    80002674:	00000097          	auipc	ra,0x0
    80002678:	5f4080e7          	jalr	1524(ra) # 80002c68 <initlock>
    8000267c:	01813083          	ld	ra,24(sp)
    80002680:	01013403          	ld	s0,16(sp)
    80002684:	0004ac23          	sw	zero,24(s1)
    80002688:	00813483          	ld	s1,8(sp)
    8000268c:	02010113          	addi	sp,sp,32
    80002690:	00008067          	ret

0000000080002694 <uartinit>:
    80002694:	ff010113          	addi	sp,sp,-16
    80002698:	00813423          	sd	s0,8(sp)
    8000269c:	01010413          	addi	s0,sp,16
    800026a0:	100007b7          	lui	a5,0x10000
    800026a4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    800026a8:	f8000713          	li	a4,-128
    800026ac:	00e781a3          	sb	a4,3(a5)
    800026b0:	00300713          	li	a4,3
    800026b4:	00e78023          	sb	a4,0(a5)
    800026b8:	000780a3          	sb	zero,1(a5)
    800026bc:	00e781a3          	sb	a4,3(a5)
    800026c0:	00700693          	li	a3,7
    800026c4:	00d78123          	sb	a3,2(a5)
    800026c8:	00e780a3          	sb	a4,1(a5)
    800026cc:	00813403          	ld	s0,8(sp)
    800026d0:	01010113          	addi	sp,sp,16
    800026d4:	00008067          	ret

00000000800026d8 <uartputc>:
    800026d8:	00002797          	auipc	a5,0x2
    800026dc:	b887a783          	lw	a5,-1144(a5) # 80004260 <panicked>
    800026e0:	00078463          	beqz	a5,800026e8 <uartputc+0x10>
    800026e4:	0000006f          	j	800026e4 <uartputc+0xc>
    800026e8:	fd010113          	addi	sp,sp,-48
    800026ec:	02813023          	sd	s0,32(sp)
    800026f0:	00913c23          	sd	s1,24(sp)
    800026f4:	01213823          	sd	s2,16(sp)
    800026f8:	01313423          	sd	s3,8(sp)
    800026fc:	02113423          	sd	ra,40(sp)
    80002700:	03010413          	addi	s0,sp,48
    80002704:	00002917          	auipc	s2,0x2
    80002708:	b6490913          	addi	s2,s2,-1180 # 80004268 <uart_tx_r>
    8000270c:	00093783          	ld	a5,0(s2)
    80002710:	00002497          	auipc	s1,0x2
    80002714:	b6048493          	addi	s1,s1,-1184 # 80004270 <uart_tx_w>
    80002718:	0004b703          	ld	a4,0(s1)
    8000271c:	02078693          	addi	a3,a5,32
    80002720:	00050993          	mv	s3,a0
    80002724:	02e69c63          	bne	a3,a4,8000275c <uartputc+0x84>
    80002728:	00001097          	auipc	ra,0x1
    8000272c:	834080e7          	jalr	-1996(ra) # 80002f5c <push_on>
    80002730:	00093783          	ld	a5,0(s2)
    80002734:	0004b703          	ld	a4,0(s1)
    80002738:	02078793          	addi	a5,a5,32
    8000273c:	00e79463          	bne	a5,a4,80002744 <uartputc+0x6c>
    80002740:	0000006f          	j	80002740 <uartputc+0x68>
    80002744:	00001097          	auipc	ra,0x1
    80002748:	88c080e7          	jalr	-1908(ra) # 80002fd0 <pop_on>
    8000274c:	00093783          	ld	a5,0(s2)
    80002750:	0004b703          	ld	a4,0(s1)
    80002754:	02078693          	addi	a3,a5,32
    80002758:	fce688e3          	beq	a3,a4,80002728 <uartputc+0x50>
    8000275c:	01f77693          	andi	a3,a4,31
    80002760:	00003597          	auipc	a1,0x3
    80002764:	d5058593          	addi	a1,a1,-688 # 800054b0 <uart_tx_buf>
    80002768:	00d586b3          	add	a3,a1,a3
    8000276c:	00170713          	addi	a4,a4,1
    80002770:	01368023          	sb	s3,0(a3)
    80002774:	00e4b023          	sd	a4,0(s1)
    80002778:	10000637          	lui	a2,0x10000
    8000277c:	02f71063          	bne	a4,a5,8000279c <uartputc+0xc4>
    80002780:	0340006f          	j	800027b4 <uartputc+0xdc>
    80002784:	00074703          	lbu	a4,0(a4)
    80002788:	00f93023          	sd	a5,0(s2)
    8000278c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80002790:	00093783          	ld	a5,0(s2)
    80002794:	0004b703          	ld	a4,0(s1)
    80002798:	00f70e63          	beq	a4,a5,800027b4 <uartputc+0xdc>
    8000279c:	00564683          	lbu	a3,5(a2)
    800027a0:	01f7f713          	andi	a4,a5,31
    800027a4:	00e58733          	add	a4,a1,a4
    800027a8:	0206f693          	andi	a3,a3,32
    800027ac:	00178793          	addi	a5,a5,1
    800027b0:	fc069ae3          	bnez	a3,80002784 <uartputc+0xac>
    800027b4:	02813083          	ld	ra,40(sp)
    800027b8:	02013403          	ld	s0,32(sp)
    800027bc:	01813483          	ld	s1,24(sp)
    800027c0:	01013903          	ld	s2,16(sp)
    800027c4:	00813983          	ld	s3,8(sp)
    800027c8:	03010113          	addi	sp,sp,48
    800027cc:	00008067          	ret

00000000800027d0 <uartputc_sync>:
    800027d0:	ff010113          	addi	sp,sp,-16
    800027d4:	00813423          	sd	s0,8(sp)
    800027d8:	01010413          	addi	s0,sp,16
    800027dc:	00002717          	auipc	a4,0x2
    800027e0:	a8472703          	lw	a4,-1404(a4) # 80004260 <panicked>
    800027e4:	02071663          	bnez	a4,80002810 <uartputc_sync+0x40>
    800027e8:	00050793          	mv	a5,a0
    800027ec:	100006b7          	lui	a3,0x10000
    800027f0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    800027f4:	02077713          	andi	a4,a4,32
    800027f8:	fe070ce3          	beqz	a4,800027f0 <uartputc_sync+0x20>
    800027fc:	0ff7f793          	andi	a5,a5,255
    80002800:	00f68023          	sb	a5,0(a3)
    80002804:	00813403          	ld	s0,8(sp)
    80002808:	01010113          	addi	sp,sp,16
    8000280c:	00008067          	ret
    80002810:	0000006f          	j	80002810 <uartputc_sync+0x40>

0000000080002814 <uartstart>:
    80002814:	ff010113          	addi	sp,sp,-16
    80002818:	00813423          	sd	s0,8(sp)
    8000281c:	01010413          	addi	s0,sp,16
    80002820:	00002617          	auipc	a2,0x2
    80002824:	a4860613          	addi	a2,a2,-1464 # 80004268 <uart_tx_r>
    80002828:	00002517          	auipc	a0,0x2
    8000282c:	a4850513          	addi	a0,a0,-1464 # 80004270 <uart_tx_w>
    80002830:	00063783          	ld	a5,0(a2)
    80002834:	00053703          	ld	a4,0(a0)
    80002838:	04f70263          	beq	a4,a5,8000287c <uartstart+0x68>
    8000283c:	100005b7          	lui	a1,0x10000
    80002840:	00003817          	auipc	a6,0x3
    80002844:	c7080813          	addi	a6,a6,-912 # 800054b0 <uart_tx_buf>
    80002848:	01c0006f          	j	80002864 <uartstart+0x50>
    8000284c:	0006c703          	lbu	a4,0(a3)
    80002850:	00f63023          	sd	a5,0(a2)
    80002854:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002858:	00063783          	ld	a5,0(a2)
    8000285c:	00053703          	ld	a4,0(a0)
    80002860:	00f70e63          	beq	a4,a5,8000287c <uartstart+0x68>
    80002864:	01f7f713          	andi	a4,a5,31
    80002868:	00e806b3          	add	a3,a6,a4
    8000286c:	0055c703          	lbu	a4,5(a1)
    80002870:	00178793          	addi	a5,a5,1
    80002874:	02077713          	andi	a4,a4,32
    80002878:	fc071ae3          	bnez	a4,8000284c <uartstart+0x38>
    8000287c:	00813403          	ld	s0,8(sp)
    80002880:	01010113          	addi	sp,sp,16
    80002884:	00008067          	ret

0000000080002888 <uartgetc>:
    80002888:	ff010113          	addi	sp,sp,-16
    8000288c:	00813423          	sd	s0,8(sp)
    80002890:	01010413          	addi	s0,sp,16
    80002894:	10000737          	lui	a4,0x10000
    80002898:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000289c:	0017f793          	andi	a5,a5,1
    800028a0:	00078c63          	beqz	a5,800028b8 <uartgetc+0x30>
    800028a4:	00074503          	lbu	a0,0(a4)
    800028a8:	0ff57513          	andi	a0,a0,255
    800028ac:	00813403          	ld	s0,8(sp)
    800028b0:	01010113          	addi	sp,sp,16
    800028b4:	00008067          	ret
    800028b8:	fff00513          	li	a0,-1
    800028bc:	ff1ff06f          	j	800028ac <uartgetc+0x24>

00000000800028c0 <uartintr>:
    800028c0:	100007b7          	lui	a5,0x10000
    800028c4:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    800028c8:	0017f793          	andi	a5,a5,1
    800028cc:	0a078463          	beqz	a5,80002974 <uartintr+0xb4>
    800028d0:	fe010113          	addi	sp,sp,-32
    800028d4:	00813823          	sd	s0,16(sp)
    800028d8:	00913423          	sd	s1,8(sp)
    800028dc:	00113c23          	sd	ra,24(sp)
    800028e0:	02010413          	addi	s0,sp,32
    800028e4:	100004b7          	lui	s1,0x10000
    800028e8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    800028ec:	0ff57513          	andi	a0,a0,255
    800028f0:	fffff097          	auipc	ra,0xfffff
    800028f4:	534080e7          	jalr	1332(ra) # 80001e24 <consoleintr>
    800028f8:	0054c783          	lbu	a5,5(s1)
    800028fc:	0017f793          	andi	a5,a5,1
    80002900:	fe0794e3          	bnez	a5,800028e8 <uartintr+0x28>
    80002904:	00002617          	auipc	a2,0x2
    80002908:	96460613          	addi	a2,a2,-1692 # 80004268 <uart_tx_r>
    8000290c:	00002517          	auipc	a0,0x2
    80002910:	96450513          	addi	a0,a0,-1692 # 80004270 <uart_tx_w>
    80002914:	00063783          	ld	a5,0(a2)
    80002918:	00053703          	ld	a4,0(a0)
    8000291c:	04f70263          	beq	a4,a5,80002960 <uartintr+0xa0>
    80002920:	100005b7          	lui	a1,0x10000
    80002924:	00003817          	auipc	a6,0x3
    80002928:	b8c80813          	addi	a6,a6,-1140 # 800054b0 <uart_tx_buf>
    8000292c:	01c0006f          	j	80002948 <uartintr+0x88>
    80002930:	0006c703          	lbu	a4,0(a3)
    80002934:	00f63023          	sd	a5,0(a2)
    80002938:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000293c:	00063783          	ld	a5,0(a2)
    80002940:	00053703          	ld	a4,0(a0)
    80002944:	00f70e63          	beq	a4,a5,80002960 <uartintr+0xa0>
    80002948:	01f7f713          	andi	a4,a5,31
    8000294c:	00e806b3          	add	a3,a6,a4
    80002950:	0055c703          	lbu	a4,5(a1)
    80002954:	00178793          	addi	a5,a5,1
    80002958:	02077713          	andi	a4,a4,32
    8000295c:	fc071ae3          	bnez	a4,80002930 <uartintr+0x70>
    80002960:	01813083          	ld	ra,24(sp)
    80002964:	01013403          	ld	s0,16(sp)
    80002968:	00813483          	ld	s1,8(sp)
    8000296c:	02010113          	addi	sp,sp,32
    80002970:	00008067          	ret
    80002974:	00002617          	auipc	a2,0x2
    80002978:	8f460613          	addi	a2,a2,-1804 # 80004268 <uart_tx_r>
    8000297c:	00002517          	auipc	a0,0x2
    80002980:	8f450513          	addi	a0,a0,-1804 # 80004270 <uart_tx_w>
    80002984:	00063783          	ld	a5,0(a2)
    80002988:	00053703          	ld	a4,0(a0)
    8000298c:	04f70263          	beq	a4,a5,800029d0 <uartintr+0x110>
    80002990:	100005b7          	lui	a1,0x10000
    80002994:	00003817          	auipc	a6,0x3
    80002998:	b1c80813          	addi	a6,a6,-1252 # 800054b0 <uart_tx_buf>
    8000299c:	01c0006f          	j	800029b8 <uartintr+0xf8>
    800029a0:	0006c703          	lbu	a4,0(a3)
    800029a4:	00f63023          	sd	a5,0(a2)
    800029a8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800029ac:	00063783          	ld	a5,0(a2)
    800029b0:	00053703          	ld	a4,0(a0)
    800029b4:	02f70063          	beq	a4,a5,800029d4 <uartintr+0x114>
    800029b8:	01f7f713          	andi	a4,a5,31
    800029bc:	00e806b3          	add	a3,a6,a4
    800029c0:	0055c703          	lbu	a4,5(a1)
    800029c4:	00178793          	addi	a5,a5,1
    800029c8:	02077713          	andi	a4,a4,32
    800029cc:	fc071ae3          	bnez	a4,800029a0 <uartintr+0xe0>
    800029d0:	00008067          	ret
    800029d4:	00008067          	ret

00000000800029d8 <kinit>:
    800029d8:	fc010113          	addi	sp,sp,-64
    800029dc:	02913423          	sd	s1,40(sp)
    800029e0:	fffff7b7          	lui	a5,0xfffff
    800029e4:	00004497          	auipc	s1,0x4
    800029e8:	aeb48493          	addi	s1,s1,-1301 # 800064cf <end+0xfff>
    800029ec:	02813823          	sd	s0,48(sp)
    800029f0:	01313c23          	sd	s3,24(sp)
    800029f4:	00f4f4b3          	and	s1,s1,a5
    800029f8:	02113c23          	sd	ra,56(sp)
    800029fc:	03213023          	sd	s2,32(sp)
    80002a00:	01413823          	sd	s4,16(sp)
    80002a04:	01513423          	sd	s5,8(sp)
    80002a08:	04010413          	addi	s0,sp,64
    80002a0c:	000017b7          	lui	a5,0x1
    80002a10:	01100993          	li	s3,17
    80002a14:	00f487b3          	add	a5,s1,a5
    80002a18:	01b99993          	slli	s3,s3,0x1b
    80002a1c:	06f9e063          	bltu	s3,a5,80002a7c <kinit+0xa4>
    80002a20:	00003a97          	auipc	s5,0x3
    80002a24:	ab0a8a93          	addi	s5,s5,-1360 # 800054d0 <end>
    80002a28:	0754ec63          	bltu	s1,s5,80002aa0 <kinit+0xc8>
    80002a2c:	0734fa63          	bgeu	s1,s3,80002aa0 <kinit+0xc8>
    80002a30:	00088a37          	lui	s4,0x88
    80002a34:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80002a38:	00002917          	auipc	s2,0x2
    80002a3c:	84090913          	addi	s2,s2,-1984 # 80004278 <kmem>
    80002a40:	00ca1a13          	slli	s4,s4,0xc
    80002a44:	0140006f          	j	80002a58 <kinit+0x80>
    80002a48:	000017b7          	lui	a5,0x1
    80002a4c:	00f484b3          	add	s1,s1,a5
    80002a50:	0554e863          	bltu	s1,s5,80002aa0 <kinit+0xc8>
    80002a54:	0534f663          	bgeu	s1,s3,80002aa0 <kinit+0xc8>
    80002a58:	00001637          	lui	a2,0x1
    80002a5c:	00100593          	li	a1,1
    80002a60:	00048513          	mv	a0,s1
    80002a64:	00000097          	auipc	ra,0x0
    80002a68:	5e4080e7          	jalr	1508(ra) # 80003048 <__memset>
    80002a6c:	00093783          	ld	a5,0(s2)
    80002a70:	00f4b023          	sd	a5,0(s1)
    80002a74:	00993023          	sd	s1,0(s2)
    80002a78:	fd4498e3          	bne	s1,s4,80002a48 <kinit+0x70>
    80002a7c:	03813083          	ld	ra,56(sp)
    80002a80:	03013403          	ld	s0,48(sp)
    80002a84:	02813483          	ld	s1,40(sp)
    80002a88:	02013903          	ld	s2,32(sp)
    80002a8c:	01813983          	ld	s3,24(sp)
    80002a90:	01013a03          	ld	s4,16(sp)
    80002a94:	00813a83          	ld	s5,8(sp)
    80002a98:	04010113          	addi	sp,sp,64
    80002a9c:	00008067          	ret
    80002aa0:	00001517          	auipc	a0,0x1
    80002aa4:	6f050513          	addi	a0,a0,1776 # 80004190 <digits+0x18>
    80002aa8:	fffff097          	auipc	ra,0xfffff
    80002aac:	4b4080e7          	jalr	1204(ra) # 80001f5c <panic>

0000000080002ab0 <freerange>:
    80002ab0:	fc010113          	addi	sp,sp,-64
    80002ab4:	000017b7          	lui	a5,0x1
    80002ab8:	02913423          	sd	s1,40(sp)
    80002abc:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80002ac0:	009504b3          	add	s1,a0,s1
    80002ac4:	fffff537          	lui	a0,0xfffff
    80002ac8:	02813823          	sd	s0,48(sp)
    80002acc:	02113c23          	sd	ra,56(sp)
    80002ad0:	03213023          	sd	s2,32(sp)
    80002ad4:	01313c23          	sd	s3,24(sp)
    80002ad8:	01413823          	sd	s4,16(sp)
    80002adc:	01513423          	sd	s5,8(sp)
    80002ae0:	01613023          	sd	s6,0(sp)
    80002ae4:	04010413          	addi	s0,sp,64
    80002ae8:	00a4f4b3          	and	s1,s1,a0
    80002aec:	00f487b3          	add	a5,s1,a5
    80002af0:	06f5e463          	bltu	a1,a5,80002b58 <freerange+0xa8>
    80002af4:	00003a97          	auipc	s5,0x3
    80002af8:	9dca8a93          	addi	s5,s5,-1572 # 800054d0 <end>
    80002afc:	0954e263          	bltu	s1,s5,80002b80 <freerange+0xd0>
    80002b00:	01100993          	li	s3,17
    80002b04:	01b99993          	slli	s3,s3,0x1b
    80002b08:	0734fc63          	bgeu	s1,s3,80002b80 <freerange+0xd0>
    80002b0c:	00058a13          	mv	s4,a1
    80002b10:	00001917          	auipc	s2,0x1
    80002b14:	76890913          	addi	s2,s2,1896 # 80004278 <kmem>
    80002b18:	00002b37          	lui	s6,0x2
    80002b1c:	0140006f          	j	80002b30 <freerange+0x80>
    80002b20:	000017b7          	lui	a5,0x1
    80002b24:	00f484b3          	add	s1,s1,a5
    80002b28:	0554ec63          	bltu	s1,s5,80002b80 <freerange+0xd0>
    80002b2c:	0534fa63          	bgeu	s1,s3,80002b80 <freerange+0xd0>
    80002b30:	00001637          	lui	a2,0x1
    80002b34:	00100593          	li	a1,1
    80002b38:	00048513          	mv	a0,s1
    80002b3c:	00000097          	auipc	ra,0x0
    80002b40:	50c080e7          	jalr	1292(ra) # 80003048 <__memset>
    80002b44:	00093703          	ld	a4,0(s2)
    80002b48:	016487b3          	add	a5,s1,s6
    80002b4c:	00e4b023          	sd	a4,0(s1)
    80002b50:	00993023          	sd	s1,0(s2)
    80002b54:	fcfa76e3          	bgeu	s4,a5,80002b20 <freerange+0x70>
    80002b58:	03813083          	ld	ra,56(sp)
    80002b5c:	03013403          	ld	s0,48(sp)
    80002b60:	02813483          	ld	s1,40(sp)
    80002b64:	02013903          	ld	s2,32(sp)
    80002b68:	01813983          	ld	s3,24(sp)
    80002b6c:	01013a03          	ld	s4,16(sp)
    80002b70:	00813a83          	ld	s5,8(sp)
    80002b74:	00013b03          	ld	s6,0(sp)
    80002b78:	04010113          	addi	sp,sp,64
    80002b7c:	00008067          	ret
    80002b80:	00001517          	auipc	a0,0x1
    80002b84:	61050513          	addi	a0,a0,1552 # 80004190 <digits+0x18>
    80002b88:	fffff097          	auipc	ra,0xfffff
    80002b8c:	3d4080e7          	jalr	980(ra) # 80001f5c <panic>

0000000080002b90 <kfree>:
    80002b90:	fe010113          	addi	sp,sp,-32
    80002b94:	00813823          	sd	s0,16(sp)
    80002b98:	00113c23          	sd	ra,24(sp)
    80002b9c:	00913423          	sd	s1,8(sp)
    80002ba0:	02010413          	addi	s0,sp,32
    80002ba4:	03451793          	slli	a5,a0,0x34
    80002ba8:	04079c63          	bnez	a5,80002c00 <kfree+0x70>
    80002bac:	00003797          	auipc	a5,0x3
    80002bb0:	92478793          	addi	a5,a5,-1756 # 800054d0 <end>
    80002bb4:	00050493          	mv	s1,a0
    80002bb8:	04f56463          	bltu	a0,a5,80002c00 <kfree+0x70>
    80002bbc:	01100793          	li	a5,17
    80002bc0:	01b79793          	slli	a5,a5,0x1b
    80002bc4:	02f57e63          	bgeu	a0,a5,80002c00 <kfree+0x70>
    80002bc8:	00001637          	lui	a2,0x1
    80002bcc:	00100593          	li	a1,1
    80002bd0:	00000097          	auipc	ra,0x0
    80002bd4:	478080e7          	jalr	1144(ra) # 80003048 <__memset>
    80002bd8:	00001797          	auipc	a5,0x1
    80002bdc:	6a078793          	addi	a5,a5,1696 # 80004278 <kmem>
    80002be0:	0007b703          	ld	a4,0(a5)
    80002be4:	01813083          	ld	ra,24(sp)
    80002be8:	01013403          	ld	s0,16(sp)
    80002bec:	00e4b023          	sd	a4,0(s1)
    80002bf0:	0097b023          	sd	s1,0(a5)
    80002bf4:	00813483          	ld	s1,8(sp)
    80002bf8:	02010113          	addi	sp,sp,32
    80002bfc:	00008067          	ret
    80002c00:	00001517          	auipc	a0,0x1
    80002c04:	59050513          	addi	a0,a0,1424 # 80004190 <digits+0x18>
    80002c08:	fffff097          	auipc	ra,0xfffff
    80002c0c:	354080e7          	jalr	852(ra) # 80001f5c <panic>

0000000080002c10 <kalloc>:
    80002c10:	fe010113          	addi	sp,sp,-32
    80002c14:	00813823          	sd	s0,16(sp)
    80002c18:	00913423          	sd	s1,8(sp)
    80002c1c:	00113c23          	sd	ra,24(sp)
    80002c20:	02010413          	addi	s0,sp,32
    80002c24:	00001797          	auipc	a5,0x1
    80002c28:	65478793          	addi	a5,a5,1620 # 80004278 <kmem>
    80002c2c:	0007b483          	ld	s1,0(a5)
    80002c30:	02048063          	beqz	s1,80002c50 <kalloc+0x40>
    80002c34:	0004b703          	ld	a4,0(s1)
    80002c38:	00001637          	lui	a2,0x1
    80002c3c:	00500593          	li	a1,5
    80002c40:	00048513          	mv	a0,s1
    80002c44:	00e7b023          	sd	a4,0(a5)
    80002c48:	00000097          	auipc	ra,0x0
    80002c4c:	400080e7          	jalr	1024(ra) # 80003048 <__memset>
    80002c50:	01813083          	ld	ra,24(sp)
    80002c54:	01013403          	ld	s0,16(sp)
    80002c58:	00048513          	mv	a0,s1
    80002c5c:	00813483          	ld	s1,8(sp)
    80002c60:	02010113          	addi	sp,sp,32
    80002c64:	00008067          	ret

0000000080002c68 <initlock>:
    80002c68:	ff010113          	addi	sp,sp,-16
    80002c6c:	00813423          	sd	s0,8(sp)
    80002c70:	01010413          	addi	s0,sp,16
    80002c74:	00813403          	ld	s0,8(sp)
    80002c78:	00b53423          	sd	a1,8(a0)
    80002c7c:	00052023          	sw	zero,0(a0)
    80002c80:	00053823          	sd	zero,16(a0)
    80002c84:	01010113          	addi	sp,sp,16
    80002c88:	00008067          	ret

0000000080002c8c <acquire>:
    80002c8c:	fe010113          	addi	sp,sp,-32
    80002c90:	00813823          	sd	s0,16(sp)
    80002c94:	00913423          	sd	s1,8(sp)
    80002c98:	00113c23          	sd	ra,24(sp)
    80002c9c:	01213023          	sd	s2,0(sp)
    80002ca0:	02010413          	addi	s0,sp,32
    80002ca4:	00050493          	mv	s1,a0
    80002ca8:	10002973          	csrr	s2,sstatus
    80002cac:	100027f3          	csrr	a5,sstatus
    80002cb0:	ffd7f793          	andi	a5,a5,-3
    80002cb4:	10079073          	csrw	sstatus,a5
    80002cb8:	fffff097          	auipc	ra,0xfffff
    80002cbc:	8e8080e7          	jalr	-1816(ra) # 800015a0 <mycpu>
    80002cc0:	07852783          	lw	a5,120(a0)
    80002cc4:	06078e63          	beqz	a5,80002d40 <acquire+0xb4>
    80002cc8:	fffff097          	auipc	ra,0xfffff
    80002ccc:	8d8080e7          	jalr	-1832(ra) # 800015a0 <mycpu>
    80002cd0:	07852783          	lw	a5,120(a0)
    80002cd4:	0004a703          	lw	a4,0(s1)
    80002cd8:	0017879b          	addiw	a5,a5,1
    80002cdc:	06f52c23          	sw	a5,120(a0)
    80002ce0:	04071063          	bnez	a4,80002d20 <acquire+0x94>
    80002ce4:	00100713          	li	a4,1
    80002ce8:	00070793          	mv	a5,a4
    80002cec:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80002cf0:	0007879b          	sext.w	a5,a5
    80002cf4:	fe079ae3          	bnez	a5,80002ce8 <acquire+0x5c>
    80002cf8:	0ff0000f          	fence
    80002cfc:	fffff097          	auipc	ra,0xfffff
    80002d00:	8a4080e7          	jalr	-1884(ra) # 800015a0 <mycpu>
    80002d04:	01813083          	ld	ra,24(sp)
    80002d08:	01013403          	ld	s0,16(sp)
    80002d0c:	00a4b823          	sd	a0,16(s1)
    80002d10:	00013903          	ld	s2,0(sp)
    80002d14:	00813483          	ld	s1,8(sp)
    80002d18:	02010113          	addi	sp,sp,32
    80002d1c:	00008067          	ret
    80002d20:	0104b903          	ld	s2,16(s1)
    80002d24:	fffff097          	auipc	ra,0xfffff
    80002d28:	87c080e7          	jalr	-1924(ra) # 800015a0 <mycpu>
    80002d2c:	faa91ce3          	bne	s2,a0,80002ce4 <acquire+0x58>
    80002d30:	00001517          	auipc	a0,0x1
    80002d34:	46850513          	addi	a0,a0,1128 # 80004198 <digits+0x20>
    80002d38:	fffff097          	auipc	ra,0xfffff
    80002d3c:	224080e7          	jalr	548(ra) # 80001f5c <panic>
    80002d40:	00195913          	srli	s2,s2,0x1
    80002d44:	fffff097          	auipc	ra,0xfffff
    80002d48:	85c080e7          	jalr	-1956(ra) # 800015a0 <mycpu>
    80002d4c:	00197913          	andi	s2,s2,1
    80002d50:	07252e23          	sw	s2,124(a0)
    80002d54:	f75ff06f          	j	80002cc8 <acquire+0x3c>

0000000080002d58 <release>:
    80002d58:	fe010113          	addi	sp,sp,-32
    80002d5c:	00813823          	sd	s0,16(sp)
    80002d60:	00113c23          	sd	ra,24(sp)
    80002d64:	00913423          	sd	s1,8(sp)
    80002d68:	01213023          	sd	s2,0(sp)
    80002d6c:	02010413          	addi	s0,sp,32
    80002d70:	00052783          	lw	a5,0(a0)
    80002d74:	00079a63          	bnez	a5,80002d88 <release+0x30>
    80002d78:	00001517          	auipc	a0,0x1
    80002d7c:	42850513          	addi	a0,a0,1064 # 800041a0 <digits+0x28>
    80002d80:	fffff097          	auipc	ra,0xfffff
    80002d84:	1dc080e7          	jalr	476(ra) # 80001f5c <panic>
    80002d88:	01053903          	ld	s2,16(a0)
    80002d8c:	00050493          	mv	s1,a0
    80002d90:	fffff097          	auipc	ra,0xfffff
    80002d94:	810080e7          	jalr	-2032(ra) # 800015a0 <mycpu>
    80002d98:	fea910e3          	bne	s2,a0,80002d78 <release+0x20>
    80002d9c:	0004b823          	sd	zero,16(s1)
    80002da0:	0ff0000f          	fence
    80002da4:	0f50000f          	fence	iorw,ow
    80002da8:	0804a02f          	amoswap.w	zero,zero,(s1)
    80002dac:	ffffe097          	auipc	ra,0xffffe
    80002db0:	7f4080e7          	jalr	2036(ra) # 800015a0 <mycpu>
    80002db4:	100027f3          	csrr	a5,sstatus
    80002db8:	0027f793          	andi	a5,a5,2
    80002dbc:	04079a63          	bnez	a5,80002e10 <release+0xb8>
    80002dc0:	07852783          	lw	a5,120(a0)
    80002dc4:	02f05e63          	blez	a5,80002e00 <release+0xa8>
    80002dc8:	fff7871b          	addiw	a4,a5,-1
    80002dcc:	06e52c23          	sw	a4,120(a0)
    80002dd0:	00071c63          	bnez	a4,80002de8 <release+0x90>
    80002dd4:	07c52783          	lw	a5,124(a0)
    80002dd8:	00078863          	beqz	a5,80002de8 <release+0x90>
    80002ddc:	100027f3          	csrr	a5,sstatus
    80002de0:	0027e793          	ori	a5,a5,2
    80002de4:	10079073          	csrw	sstatus,a5
    80002de8:	01813083          	ld	ra,24(sp)
    80002dec:	01013403          	ld	s0,16(sp)
    80002df0:	00813483          	ld	s1,8(sp)
    80002df4:	00013903          	ld	s2,0(sp)
    80002df8:	02010113          	addi	sp,sp,32
    80002dfc:	00008067          	ret
    80002e00:	00001517          	auipc	a0,0x1
    80002e04:	3c050513          	addi	a0,a0,960 # 800041c0 <digits+0x48>
    80002e08:	fffff097          	auipc	ra,0xfffff
    80002e0c:	154080e7          	jalr	340(ra) # 80001f5c <panic>
    80002e10:	00001517          	auipc	a0,0x1
    80002e14:	39850513          	addi	a0,a0,920 # 800041a8 <digits+0x30>
    80002e18:	fffff097          	auipc	ra,0xfffff
    80002e1c:	144080e7          	jalr	324(ra) # 80001f5c <panic>

0000000080002e20 <holding>:
    80002e20:	00052783          	lw	a5,0(a0)
    80002e24:	00079663          	bnez	a5,80002e30 <holding+0x10>
    80002e28:	00000513          	li	a0,0
    80002e2c:	00008067          	ret
    80002e30:	fe010113          	addi	sp,sp,-32
    80002e34:	00813823          	sd	s0,16(sp)
    80002e38:	00913423          	sd	s1,8(sp)
    80002e3c:	00113c23          	sd	ra,24(sp)
    80002e40:	02010413          	addi	s0,sp,32
    80002e44:	01053483          	ld	s1,16(a0)
    80002e48:	ffffe097          	auipc	ra,0xffffe
    80002e4c:	758080e7          	jalr	1880(ra) # 800015a0 <mycpu>
    80002e50:	01813083          	ld	ra,24(sp)
    80002e54:	01013403          	ld	s0,16(sp)
    80002e58:	40a48533          	sub	a0,s1,a0
    80002e5c:	00153513          	seqz	a0,a0
    80002e60:	00813483          	ld	s1,8(sp)
    80002e64:	02010113          	addi	sp,sp,32
    80002e68:	00008067          	ret

0000000080002e6c <push_off>:
    80002e6c:	fe010113          	addi	sp,sp,-32
    80002e70:	00813823          	sd	s0,16(sp)
    80002e74:	00113c23          	sd	ra,24(sp)
    80002e78:	00913423          	sd	s1,8(sp)
    80002e7c:	02010413          	addi	s0,sp,32
    80002e80:	100024f3          	csrr	s1,sstatus
    80002e84:	100027f3          	csrr	a5,sstatus
    80002e88:	ffd7f793          	andi	a5,a5,-3
    80002e8c:	10079073          	csrw	sstatus,a5
    80002e90:	ffffe097          	auipc	ra,0xffffe
    80002e94:	710080e7          	jalr	1808(ra) # 800015a0 <mycpu>
    80002e98:	07852783          	lw	a5,120(a0)
    80002e9c:	02078663          	beqz	a5,80002ec8 <push_off+0x5c>
    80002ea0:	ffffe097          	auipc	ra,0xffffe
    80002ea4:	700080e7          	jalr	1792(ra) # 800015a0 <mycpu>
    80002ea8:	07852783          	lw	a5,120(a0)
    80002eac:	01813083          	ld	ra,24(sp)
    80002eb0:	01013403          	ld	s0,16(sp)
    80002eb4:	0017879b          	addiw	a5,a5,1
    80002eb8:	06f52c23          	sw	a5,120(a0)
    80002ebc:	00813483          	ld	s1,8(sp)
    80002ec0:	02010113          	addi	sp,sp,32
    80002ec4:	00008067          	ret
    80002ec8:	0014d493          	srli	s1,s1,0x1
    80002ecc:	ffffe097          	auipc	ra,0xffffe
    80002ed0:	6d4080e7          	jalr	1748(ra) # 800015a0 <mycpu>
    80002ed4:	0014f493          	andi	s1,s1,1
    80002ed8:	06952e23          	sw	s1,124(a0)
    80002edc:	fc5ff06f          	j	80002ea0 <push_off+0x34>

0000000080002ee0 <pop_off>:
    80002ee0:	ff010113          	addi	sp,sp,-16
    80002ee4:	00813023          	sd	s0,0(sp)
    80002ee8:	00113423          	sd	ra,8(sp)
    80002eec:	01010413          	addi	s0,sp,16
    80002ef0:	ffffe097          	auipc	ra,0xffffe
    80002ef4:	6b0080e7          	jalr	1712(ra) # 800015a0 <mycpu>
    80002ef8:	100027f3          	csrr	a5,sstatus
    80002efc:	0027f793          	andi	a5,a5,2
    80002f00:	04079663          	bnez	a5,80002f4c <pop_off+0x6c>
    80002f04:	07852783          	lw	a5,120(a0)
    80002f08:	02f05a63          	blez	a5,80002f3c <pop_off+0x5c>
    80002f0c:	fff7871b          	addiw	a4,a5,-1
    80002f10:	06e52c23          	sw	a4,120(a0)
    80002f14:	00071c63          	bnez	a4,80002f2c <pop_off+0x4c>
    80002f18:	07c52783          	lw	a5,124(a0)
    80002f1c:	00078863          	beqz	a5,80002f2c <pop_off+0x4c>
    80002f20:	100027f3          	csrr	a5,sstatus
    80002f24:	0027e793          	ori	a5,a5,2
    80002f28:	10079073          	csrw	sstatus,a5
    80002f2c:	00813083          	ld	ra,8(sp)
    80002f30:	00013403          	ld	s0,0(sp)
    80002f34:	01010113          	addi	sp,sp,16
    80002f38:	00008067          	ret
    80002f3c:	00001517          	auipc	a0,0x1
    80002f40:	28450513          	addi	a0,a0,644 # 800041c0 <digits+0x48>
    80002f44:	fffff097          	auipc	ra,0xfffff
    80002f48:	018080e7          	jalr	24(ra) # 80001f5c <panic>
    80002f4c:	00001517          	auipc	a0,0x1
    80002f50:	25c50513          	addi	a0,a0,604 # 800041a8 <digits+0x30>
    80002f54:	fffff097          	auipc	ra,0xfffff
    80002f58:	008080e7          	jalr	8(ra) # 80001f5c <panic>

0000000080002f5c <push_on>:
    80002f5c:	fe010113          	addi	sp,sp,-32
    80002f60:	00813823          	sd	s0,16(sp)
    80002f64:	00113c23          	sd	ra,24(sp)
    80002f68:	00913423          	sd	s1,8(sp)
    80002f6c:	02010413          	addi	s0,sp,32
    80002f70:	100024f3          	csrr	s1,sstatus
    80002f74:	100027f3          	csrr	a5,sstatus
    80002f78:	0027e793          	ori	a5,a5,2
    80002f7c:	10079073          	csrw	sstatus,a5
    80002f80:	ffffe097          	auipc	ra,0xffffe
    80002f84:	620080e7          	jalr	1568(ra) # 800015a0 <mycpu>
    80002f88:	07852783          	lw	a5,120(a0)
    80002f8c:	02078663          	beqz	a5,80002fb8 <push_on+0x5c>
    80002f90:	ffffe097          	auipc	ra,0xffffe
    80002f94:	610080e7          	jalr	1552(ra) # 800015a0 <mycpu>
    80002f98:	07852783          	lw	a5,120(a0)
    80002f9c:	01813083          	ld	ra,24(sp)
    80002fa0:	01013403          	ld	s0,16(sp)
    80002fa4:	0017879b          	addiw	a5,a5,1
    80002fa8:	06f52c23          	sw	a5,120(a0)
    80002fac:	00813483          	ld	s1,8(sp)
    80002fb0:	02010113          	addi	sp,sp,32
    80002fb4:	00008067          	ret
    80002fb8:	0014d493          	srli	s1,s1,0x1
    80002fbc:	ffffe097          	auipc	ra,0xffffe
    80002fc0:	5e4080e7          	jalr	1508(ra) # 800015a0 <mycpu>
    80002fc4:	0014f493          	andi	s1,s1,1
    80002fc8:	06952e23          	sw	s1,124(a0)
    80002fcc:	fc5ff06f          	j	80002f90 <push_on+0x34>

0000000080002fd0 <pop_on>:
    80002fd0:	ff010113          	addi	sp,sp,-16
    80002fd4:	00813023          	sd	s0,0(sp)
    80002fd8:	00113423          	sd	ra,8(sp)
    80002fdc:	01010413          	addi	s0,sp,16
    80002fe0:	ffffe097          	auipc	ra,0xffffe
    80002fe4:	5c0080e7          	jalr	1472(ra) # 800015a0 <mycpu>
    80002fe8:	100027f3          	csrr	a5,sstatus
    80002fec:	0027f793          	andi	a5,a5,2
    80002ff0:	04078463          	beqz	a5,80003038 <pop_on+0x68>
    80002ff4:	07852783          	lw	a5,120(a0)
    80002ff8:	02f05863          	blez	a5,80003028 <pop_on+0x58>
    80002ffc:	fff7879b          	addiw	a5,a5,-1
    80003000:	06f52c23          	sw	a5,120(a0)
    80003004:	07853783          	ld	a5,120(a0)
    80003008:	00079863          	bnez	a5,80003018 <pop_on+0x48>
    8000300c:	100027f3          	csrr	a5,sstatus
    80003010:	ffd7f793          	andi	a5,a5,-3
    80003014:	10079073          	csrw	sstatus,a5
    80003018:	00813083          	ld	ra,8(sp)
    8000301c:	00013403          	ld	s0,0(sp)
    80003020:	01010113          	addi	sp,sp,16
    80003024:	00008067          	ret
    80003028:	00001517          	auipc	a0,0x1
    8000302c:	1c050513          	addi	a0,a0,448 # 800041e8 <digits+0x70>
    80003030:	fffff097          	auipc	ra,0xfffff
    80003034:	f2c080e7          	jalr	-212(ra) # 80001f5c <panic>
    80003038:	00001517          	auipc	a0,0x1
    8000303c:	19050513          	addi	a0,a0,400 # 800041c8 <digits+0x50>
    80003040:	fffff097          	auipc	ra,0xfffff
    80003044:	f1c080e7          	jalr	-228(ra) # 80001f5c <panic>

0000000080003048 <__memset>:
    80003048:	ff010113          	addi	sp,sp,-16
    8000304c:	00813423          	sd	s0,8(sp)
    80003050:	01010413          	addi	s0,sp,16
    80003054:	1a060e63          	beqz	a2,80003210 <__memset+0x1c8>
    80003058:	40a007b3          	neg	a5,a0
    8000305c:	0077f793          	andi	a5,a5,7
    80003060:	00778693          	addi	a3,a5,7
    80003064:	00b00813          	li	a6,11
    80003068:	0ff5f593          	andi	a1,a1,255
    8000306c:	fff6071b          	addiw	a4,a2,-1
    80003070:	1b06e663          	bltu	a3,a6,8000321c <__memset+0x1d4>
    80003074:	1cd76463          	bltu	a4,a3,8000323c <__memset+0x1f4>
    80003078:	1a078e63          	beqz	a5,80003234 <__memset+0x1ec>
    8000307c:	00b50023          	sb	a1,0(a0)
    80003080:	00100713          	li	a4,1
    80003084:	1ae78463          	beq	a5,a4,8000322c <__memset+0x1e4>
    80003088:	00b500a3          	sb	a1,1(a0)
    8000308c:	00200713          	li	a4,2
    80003090:	1ae78a63          	beq	a5,a4,80003244 <__memset+0x1fc>
    80003094:	00b50123          	sb	a1,2(a0)
    80003098:	00300713          	li	a4,3
    8000309c:	18e78463          	beq	a5,a4,80003224 <__memset+0x1dc>
    800030a0:	00b501a3          	sb	a1,3(a0)
    800030a4:	00400713          	li	a4,4
    800030a8:	1ae78263          	beq	a5,a4,8000324c <__memset+0x204>
    800030ac:	00b50223          	sb	a1,4(a0)
    800030b0:	00500713          	li	a4,5
    800030b4:	1ae78063          	beq	a5,a4,80003254 <__memset+0x20c>
    800030b8:	00b502a3          	sb	a1,5(a0)
    800030bc:	00700713          	li	a4,7
    800030c0:	18e79e63          	bne	a5,a4,8000325c <__memset+0x214>
    800030c4:	00b50323          	sb	a1,6(a0)
    800030c8:	00700e93          	li	t4,7
    800030cc:	00859713          	slli	a4,a1,0x8
    800030d0:	00e5e733          	or	a4,a1,a4
    800030d4:	01059e13          	slli	t3,a1,0x10
    800030d8:	01c76e33          	or	t3,a4,t3
    800030dc:	01859313          	slli	t1,a1,0x18
    800030e0:	006e6333          	or	t1,t3,t1
    800030e4:	02059893          	slli	a7,a1,0x20
    800030e8:	40f60e3b          	subw	t3,a2,a5
    800030ec:	011368b3          	or	a7,t1,a7
    800030f0:	02859813          	slli	a6,a1,0x28
    800030f4:	0108e833          	or	a6,a7,a6
    800030f8:	03059693          	slli	a3,a1,0x30
    800030fc:	003e589b          	srliw	a7,t3,0x3
    80003100:	00d866b3          	or	a3,a6,a3
    80003104:	03859713          	slli	a4,a1,0x38
    80003108:	00389813          	slli	a6,a7,0x3
    8000310c:	00f507b3          	add	a5,a0,a5
    80003110:	00e6e733          	or	a4,a3,a4
    80003114:	000e089b          	sext.w	a7,t3
    80003118:	00f806b3          	add	a3,a6,a5
    8000311c:	00e7b023          	sd	a4,0(a5)
    80003120:	00878793          	addi	a5,a5,8
    80003124:	fed79ce3          	bne	a5,a3,8000311c <__memset+0xd4>
    80003128:	ff8e7793          	andi	a5,t3,-8
    8000312c:	0007871b          	sext.w	a4,a5
    80003130:	01d787bb          	addw	a5,a5,t4
    80003134:	0ce88e63          	beq	a7,a4,80003210 <__memset+0x1c8>
    80003138:	00f50733          	add	a4,a0,a5
    8000313c:	00b70023          	sb	a1,0(a4)
    80003140:	0017871b          	addiw	a4,a5,1
    80003144:	0cc77663          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    80003148:	00e50733          	add	a4,a0,a4
    8000314c:	00b70023          	sb	a1,0(a4)
    80003150:	0027871b          	addiw	a4,a5,2
    80003154:	0ac77e63          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    80003158:	00e50733          	add	a4,a0,a4
    8000315c:	00b70023          	sb	a1,0(a4)
    80003160:	0037871b          	addiw	a4,a5,3
    80003164:	0ac77663          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    80003168:	00e50733          	add	a4,a0,a4
    8000316c:	00b70023          	sb	a1,0(a4)
    80003170:	0047871b          	addiw	a4,a5,4
    80003174:	08c77e63          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    80003178:	00e50733          	add	a4,a0,a4
    8000317c:	00b70023          	sb	a1,0(a4)
    80003180:	0057871b          	addiw	a4,a5,5
    80003184:	08c77663          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    80003188:	00e50733          	add	a4,a0,a4
    8000318c:	00b70023          	sb	a1,0(a4)
    80003190:	0067871b          	addiw	a4,a5,6
    80003194:	06c77e63          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    80003198:	00e50733          	add	a4,a0,a4
    8000319c:	00b70023          	sb	a1,0(a4)
    800031a0:	0077871b          	addiw	a4,a5,7
    800031a4:	06c77663          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    800031a8:	00e50733          	add	a4,a0,a4
    800031ac:	00b70023          	sb	a1,0(a4)
    800031b0:	0087871b          	addiw	a4,a5,8
    800031b4:	04c77e63          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    800031b8:	00e50733          	add	a4,a0,a4
    800031bc:	00b70023          	sb	a1,0(a4)
    800031c0:	0097871b          	addiw	a4,a5,9
    800031c4:	04c77663          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    800031c8:	00e50733          	add	a4,a0,a4
    800031cc:	00b70023          	sb	a1,0(a4)
    800031d0:	00a7871b          	addiw	a4,a5,10
    800031d4:	02c77e63          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    800031d8:	00e50733          	add	a4,a0,a4
    800031dc:	00b70023          	sb	a1,0(a4)
    800031e0:	00b7871b          	addiw	a4,a5,11
    800031e4:	02c77663          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    800031e8:	00e50733          	add	a4,a0,a4
    800031ec:	00b70023          	sb	a1,0(a4)
    800031f0:	00c7871b          	addiw	a4,a5,12
    800031f4:	00c77e63          	bgeu	a4,a2,80003210 <__memset+0x1c8>
    800031f8:	00e50733          	add	a4,a0,a4
    800031fc:	00b70023          	sb	a1,0(a4)
    80003200:	00d7879b          	addiw	a5,a5,13
    80003204:	00c7f663          	bgeu	a5,a2,80003210 <__memset+0x1c8>
    80003208:	00f507b3          	add	a5,a0,a5
    8000320c:	00b78023          	sb	a1,0(a5)
    80003210:	00813403          	ld	s0,8(sp)
    80003214:	01010113          	addi	sp,sp,16
    80003218:	00008067          	ret
    8000321c:	00b00693          	li	a3,11
    80003220:	e55ff06f          	j	80003074 <__memset+0x2c>
    80003224:	00300e93          	li	t4,3
    80003228:	ea5ff06f          	j	800030cc <__memset+0x84>
    8000322c:	00100e93          	li	t4,1
    80003230:	e9dff06f          	j	800030cc <__memset+0x84>
    80003234:	00000e93          	li	t4,0
    80003238:	e95ff06f          	j	800030cc <__memset+0x84>
    8000323c:	00000793          	li	a5,0
    80003240:	ef9ff06f          	j	80003138 <__memset+0xf0>
    80003244:	00200e93          	li	t4,2
    80003248:	e85ff06f          	j	800030cc <__memset+0x84>
    8000324c:	00400e93          	li	t4,4
    80003250:	e7dff06f          	j	800030cc <__memset+0x84>
    80003254:	00500e93          	li	t4,5
    80003258:	e75ff06f          	j	800030cc <__memset+0x84>
    8000325c:	00600e93          	li	t4,6
    80003260:	e6dff06f          	j	800030cc <__memset+0x84>

0000000080003264 <__memmove>:
    80003264:	ff010113          	addi	sp,sp,-16
    80003268:	00813423          	sd	s0,8(sp)
    8000326c:	01010413          	addi	s0,sp,16
    80003270:	0e060863          	beqz	a2,80003360 <__memmove+0xfc>
    80003274:	fff6069b          	addiw	a3,a2,-1
    80003278:	0006881b          	sext.w	a6,a3
    8000327c:	0ea5e863          	bltu	a1,a0,8000336c <__memmove+0x108>
    80003280:	00758713          	addi	a4,a1,7
    80003284:	00a5e7b3          	or	a5,a1,a0
    80003288:	40a70733          	sub	a4,a4,a0
    8000328c:	0077f793          	andi	a5,a5,7
    80003290:	00f73713          	sltiu	a4,a4,15
    80003294:	00174713          	xori	a4,a4,1
    80003298:	0017b793          	seqz	a5,a5
    8000329c:	00e7f7b3          	and	a5,a5,a4
    800032a0:	10078863          	beqz	a5,800033b0 <__memmove+0x14c>
    800032a4:	00900793          	li	a5,9
    800032a8:	1107f463          	bgeu	a5,a6,800033b0 <__memmove+0x14c>
    800032ac:	0036581b          	srliw	a6,a2,0x3
    800032b0:	fff8081b          	addiw	a6,a6,-1
    800032b4:	02081813          	slli	a6,a6,0x20
    800032b8:	01d85893          	srli	a7,a6,0x1d
    800032bc:	00858813          	addi	a6,a1,8
    800032c0:	00058793          	mv	a5,a1
    800032c4:	00050713          	mv	a4,a0
    800032c8:	01088833          	add	a6,a7,a6
    800032cc:	0007b883          	ld	a7,0(a5)
    800032d0:	00878793          	addi	a5,a5,8
    800032d4:	00870713          	addi	a4,a4,8
    800032d8:	ff173c23          	sd	a7,-8(a4)
    800032dc:	ff0798e3          	bne	a5,a6,800032cc <__memmove+0x68>
    800032e0:	ff867713          	andi	a4,a2,-8
    800032e4:	02071793          	slli	a5,a4,0x20
    800032e8:	0207d793          	srli	a5,a5,0x20
    800032ec:	00f585b3          	add	a1,a1,a5
    800032f0:	40e686bb          	subw	a3,a3,a4
    800032f4:	00f507b3          	add	a5,a0,a5
    800032f8:	06e60463          	beq	a2,a4,80003360 <__memmove+0xfc>
    800032fc:	0005c703          	lbu	a4,0(a1)
    80003300:	00e78023          	sb	a4,0(a5)
    80003304:	04068e63          	beqz	a3,80003360 <__memmove+0xfc>
    80003308:	0015c603          	lbu	a2,1(a1)
    8000330c:	00100713          	li	a4,1
    80003310:	00c780a3          	sb	a2,1(a5)
    80003314:	04e68663          	beq	a3,a4,80003360 <__memmove+0xfc>
    80003318:	0025c603          	lbu	a2,2(a1)
    8000331c:	00200713          	li	a4,2
    80003320:	00c78123          	sb	a2,2(a5)
    80003324:	02e68e63          	beq	a3,a4,80003360 <__memmove+0xfc>
    80003328:	0035c603          	lbu	a2,3(a1)
    8000332c:	00300713          	li	a4,3
    80003330:	00c781a3          	sb	a2,3(a5)
    80003334:	02e68663          	beq	a3,a4,80003360 <__memmove+0xfc>
    80003338:	0045c603          	lbu	a2,4(a1)
    8000333c:	00400713          	li	a4,4
    80003340:	00c78223          	sb	a2,4(a5)
    80003344:	00e68e63          	beq	a3,a4,80003360 <__memmove+0xfc>
    80003348:	0055c603          	lbu	a2,5(a1)
    8000334c:	00500713          	li	a4,5
    80003350:	00c782a3          	sb	a2,5(a5)
    80003354:	00e68663          	beq	a3,a4,80003360 <__memmove+0xfc>
    80003358:	0065c703          	lbu	a4,6(a1)
    8000335c:	00e78323          	sb	a4,6(a5)
    80003360:	00813403          	ld	s0,8(sp)
    80003364:	01010113          	addi	sp,sp,16
    80003368:	00008067          	ret
    8000336c:	02061713          	slli	a4,a2,0x20
    80003370:	02075713          	srli	a4,a4,0x20
    80003374:	00e587b3          	add	a5,a1,a4
    80003378:	f0f574e3          	bgeu	a0,a5,80003280 <__memmove+0x1c>
    8000337c:	02069613          	slli	a2,a3,0x20
    80003380:	02065613          	srli	a2,a2,0x20
    80003384:	fff64613          	not	a2,a2
    80003388:	00e50733          	add	a4,a0,a4
    8000338c:	00c78633          	add	a2,a5,a2
    80003390:	fff7c683          	lbu	a3,-1(a5)
    80003394:	fff78793          	addi	a5,a5,-1
    80003398:	fff70713          	addi	a4,a4,-1
    8000339c:	00d70023          	sb	a3,0(a4)
    800033a0:	fec798e3          	bne	a5,a2,80003390 <__memmove+0x12c>
    800033a4:	00813403          	ld	s0,8(sp)
    800033a8:	01010113          	addi	sp,sp,16
    800033ac:	00008067          	ret
    800033b0:	02069713          	slli	a4,a3,0x20
    800033b4:	02075713          	srli	a4,a4,0x20
    800033b8:	00170713          	addi	a4,a4,1
    800033bc:	00e50733          	add	a4,a0,a4
    800033c0:	00050793          	mv	a5,a0
    800033c4:	0005c683          	lbu	a3,0(a1)
    800033c8:	00178793          	addi	a5,a5,1
    800033cc:	00158593          	addi	a1,a1,1
    800033d0:	fed78fa3          	sb	a3,-1(a5)
    800033d4:	fee798e3          	bne	a5,a4,800033c4 <__memmove+0x160>
    800033d8:	f89ff06f          	j	80003360 <__memmove+0xfc>

00000000800033dc <__putc>:
    800033dc:	fe010113          	addi	sp,sp,-32
    800033e0:	00813823          	sd	s0,16(sp)
    800033e4:	00113c23          	sd	ra,24(sp)
    800033e8:	02010413          	addi	s0,sp,32
    800033ec:	00050793          	mv	a5,a0
    800033f0:	fef40593          	addi	a1,s0,-17
    800033f4:	00100613          	li	a2,1
    800033f8:	00000513          	li	a0,0
    800033fc:	fef407a3          	sb	a5,-17(s0)
    80003400:	fffff097          	auipc	ra,0xfffff
    80003404:	b3c080e7          	jalr	-1220(ra) # 80001f3c <console_write>
    80003408:	01813083          	ld	ra,24(sp)
    8000340c:	01013403          	ld	s0,16(sp)
    80003410:	02010113          	addi	sp,sp,32
    80003414:	00008067          	ret

0000000080003418 <__getc>:
    80003418:	fe010113          	addi	sp,sp,-32
    8000341c:	00813823          	sd	s0,16(sp)
    80003420:	00113c23          	sd	ra,24(sp)
    80003424:	02010413          	addi	s0,sp,32
    80003428:	fe840593          	addi	a1,s0,-24
    8000342c:	00100613          	li	a2,1
    80003430:	00000513          	li	a0,0
    80003434:	fffff097          	auipc	ra,0xfffff
    80003438:	ae8080e7          	jalr	-1304(ra) # 80001f1c <console_read>
    8000343c:	fe844503          	lbu	a0,-24(s0)
    80003440:	01813083          	ld	ra,24(sp)
    80003444:	01013403          	ld	s0,16(sp)
    80003448:	02010113          	addi	sp,sp,32
    8000344c:	00008067          	ret

0000000080003450 <console_handler>:
    80003450:	fe010113          	addi	sp,sp,-32
    80003454:	00813823          	sd	s0,16(sp)
    80003458:	00113c23          	sd	ra,24(sp)
    8000345c:	00913423          	sd	s1,8(sp)
    80003460:	02010413          	addi	s0,sp,32
    80003464:	14202773          	csrr	a4,scause
    80003468:	100027f3          	csrr	a5,sstatus
    8000346c:	0027f793          	andi	a5,a5,2
    80003470:	06079e63          	bnez	a5,800034ec <console_handler+0x9c>
    80003474:	00074c63          	bltz	a4,8000348c <console_handler+0x3c>
    80003478:	01813083          	ld	ra,24(sp)
    8000347c:	01013403          	ld	s0,16(sp)
    80003480:	00813483          	ld	s1,8(sp)
    80003484:	02010113          	addi	sp,sp,32
    80003488:	00008067          	ret
    8000348c:	0ff77713          	andi	a4,a4,255
    80003490:	00900793          	li	a5,9
    80003494:	fef712e3          	bne	a4,a5,80003478 <console_handler+0x28>
    80003498:	ffffe097          	auipc	ra,0xffffe
    8000349c:	6dc080e7          	jalr	1756(ra) # 80001b74 <plic_claim>
    800034a0:	00a00793          	li	a5,10
    800034a4:	00050493          	mv	s1,a0
    800034a8:	02f50c63          	beq	a0,a5,800034e0 <console_handler+0x90>
    800034ac:	fc0506e3          	beqz	a0,80003478 <console_handler+0x28>
    800034b0:	00050593          	mv	a1,a0
    800034b4:	00001517          	auipc	a0,0x1
    800034b8:	c3c50513          	addi	a0,a0,-964 # 800040f0 <CONSOLE_STATUS+0xe0>
    800034bc:	fffff097          	auipc	ra,0xfffff
    800034c0:	afc080e7          	jalr	-1284(ra) # 80001fb8 <__printf>
    800034c4:	01013403          	ld	s0,16(sp)
    800034c8:	01813083          	ld	ra,24(sp)
    800034cc:	00048513          	mv	a0,s1
    800034d0:	00813483          	ld	s1,8(sp)
    800034d4:	02010113          	addi	sp,sp,32
    800034d8:	ffffe317          	auipc	t1,0xffffe
    800034dc:	6d430067          	jr	1748(t1) # 80001bac <plic_complete>
    800034e0:	fffff097          	auipc	ra,0xfffff
    800034e4:	3e0080e7          	jalr	992(ra) # 800028c0 <uartintr>
    800034e8:	fddff06f          	j	800034c4 <console_handler+0x74>
    800034ec:	00001517          	auipc	a0,0x1
    800034f0:	d0450513          	addi	a0,a0,-764 # 800041f0 <digits+0x78>
    800034f4:	fffff097          	auipc	ra,0xfffff
    800034f8:	a68080e7          	jalr	-1432(ra) # 80001f5c <panic>
	...
