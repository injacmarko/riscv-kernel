
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00004117          	auipc	sp,0x4
    80000004:	27813103          	ld	sp,632(sp) # 80004278 <_GLOBAL_OFFSET_TABLE_+0x8>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	530010ef          	jal	ra,8000154c <start>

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
    80001090:	b5428293          	addi	t0,t0,-1196 # 80001be0 <kernelvec>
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
    if (tf->scause >> 63 == 0) {
    80001128:	00053783          	ld	a5,0(a0) # 1000 <_entry-0x7ffff000>
    8000112c:	0807c863          	bltz	a5,800011bc <trap_dispatch+0x94>
void trap_dispatch(struct trap_frame* tf) {
    80001130:	fe010113          	addi	sp,sp,-32
    80001134:	00113c23          	sd	ra,24(sp)
    80001138:	00813823          	sd	s0,16(sp)
    8000113c:	00913423          	sd	s1,8(sp)
    80001140:	02010413          	addi	s0,sp,32
    80001144:	00050493          	mv	s1,a0
        uint64 cause = tf->scause & 0x7FFFFFFF;
    80001148:	80000737          	lui	a4,0x80000
    8000114c:	fff74713          	not	a4,a4
    80001150:	00e7f7b3          	and	a5,a5,a4
        switch (cause) {
    80001154:	ff878793          	addi	a5,a5,-8
    80001158:	00100713          	li	a4,1
    8000115c:	00f77c63          	bgeu	a4,a5,80001174 <trap_dispatch+0x4c>
                break;
        }
    } else {

    }
    80001160:	01813083          	ld	ra,24(sp)
    80001164:	01013403          	ld	s0,16(sp)
    80001168:	00813483          	ld	s1,8(sp)
    8000116c:	02010113          	addi	sp,sp,32
    80001170:	00008067          	ret
                switch (tf->a0) {
    80001174:	00853783          	ld	a5,8(a0)
    80001178:	00e78e63          	beq	a5,a4,80001194 <trap_dispatch+0x6c>
    8000117c:	00200713          	li	a4,2
    80001180:	02e78463          	beq	a5,a4,800011a8 <trap_dispatch+0x80>
                asm volatile("csrr %0, sepc" : "=r" (sepc));
    80001184:	141027f3          	csrr	a5,sepc
                sepc += 4;
    80001188:	00478793          	addi	a5,a5,4
                asm volatile("csrw sepc, %0" : : "r" (sepc));
    8000118c:	14179073          	csrw	sepc,a5
    80001190:	fd1ff06f          	j	80001160 <trap_dispatch+0x38>
                        tf->a0 = (uint64)sys_mem_alloc(tf->a1);
    80001194:	01053503          	ld	a0,16(a0)
    80001198:	00000097          	auipc	ra,0x0
    8000119c:	0a0080e7          	jalr	160(ra) # 80001238 <sys_mem_alloc>
    800011a0:	00a4b423          	sd	a0,8(s1)
                        break;
    800011a4:	fe1ff06f          	j	80001184 <trap_dispatch+0x5c>
                        tf->a0 = (uint64)sys_mem_free((void*)tf->a1);
    800011a8:	01053503          	ld	a0,16(a0)
    800011ac:	00000097          	auipc	ra,0x0
    800011b0:	1a8080e7          	jalr	424(ra) # 80001354 <sys_mem_free>
    800011b4:	00a4b423          	sd	a0,8(s1)
                        break;
    800011b8:	fcdff06f          	j	80001184 <trap_dispatch+0x5c>
    800011bc:	00008067          	ret

00000000800011c0 <init_fm>:
#include "../../h/ABI/memory.h"
#include "../../lib/console.h"

void* fm_head = 0;

void init_fm() {
    800011c0:	ff010113          	addi	sp,sp,-16
    800011c4:	00813423          	sd	s0,8(sp)
    800011c8:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    800011cc:	00003797          	auipc	a5,0x3
    800011d0:	09c7b783          	ld	a5,156(a5) # 80004268 <HEAP_START_ADDR>
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    800011d4:	00003717          	auipc	a4,0x3
    800011d8:	08c73703          	ld	a4,140(a4) # 80004260 <HEAP_END_ADDR>
    800011dc:	40f70733          	sub	a4,a4,a5
    800011e0:	00e7b023          	sd	a4,0(a5)
    fm_head = fm;
    800011e4:	00003717          	auipc	a4,0x3
    800011e8:	0af73623          	sd	a5,172(a4) # 80004290 <fm_head>
}
    800011ec:	00813403          	ld	s0,8(sp)
    800011f0:	01010113          	addi	sp,sp,16
    800011f4:	00008067          	ret

00000000800011f8 <try_merge>:

void try_merge(FreeMem* fm1, FreeMem* fm2) {
    800011f8:	ff010113          	addi	sp,sp,-16
    800011fc:	00813423          	sd	s0,8(sp)
    80001200:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    80001204:	02050463          	beqz	a0,8000122c <try_merge+0x34>
    80001208:	02058263          	beqz	a1,8000122c <try_merge+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    8000120c:	00053783          	ld	a5,0(a0)
    80001210:	00a78733          	add	a4,a5,a0
    80001214:	00b71c63          	bne	a4,a1,8000122c <try_merge+0x34>

    fm1->next = fm2->next;
    80001218:	0085b703          	ld	a4,8(a1)
    8000121c:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    80001220:	0005b703          	ld	a4,0(a1)
    80001224:	00e787b3          	add	a5,a5,a4
    80001228:	00f53023          	sd	a5,0(a0)
}
    8000122c:	00813403          	ld	s0,8(sp)
    80001230:	01010113          	addi	sp,sp,16
    80001234:	00008067          	ret

0000000080001238 <sys_mem_alloc>:

void* sys_mem_alloc(size_t size) {
    80001238:	fd010113          	addi	sp,sp,-48
    8000123c:	02113423          	sd	ra,40(sp)
    80001240:	02813023          	sd	s0,32(sp)
    80001244:	00913c23          	sd	s1,24(sp)
    80001248:	01213823          	sd	s2,16(sp)
    8000124c:	01313423          	sd	s3,8(sp)
    80001250:	03010413          	addi	s0,sp,48
    if (size == 0) return 0;
    80001254:	0e050c63          	beqz	a0,8000134c <sys_mem_alloc+0x114>
    size_t bsize = size*MEM_BLOCK_SIZE;
    80001258:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = (FreeMem*)fm_head;
    8000125c:	00003797          	auipc	a5,0x3
    80001260:	0347b783          	ld	a5,52(a5) # 80004290 <fm_head>
    FreeMem* fm_prev = 0;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001264:	00003697          	auipc	a3,0x3
    80001268:	ffc6b683          	ld	a3,-4(a3) # 80004260 <HEAP_END_ADDR>
    8000126c:	00003717          	auipc	a4,0x3
    80001270:	ffc73703          	ld	a4,-4(a4) # 80004268 <HEAP_START_ADDR>
    80001274:	40e686b3          	sub	a3,a3,a4
    80001278:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = 0;
    FreeMem* bf_prev = 0;
    8000127c:	00000513          	li	a0,0
    FreeMem* best_fit = 0;
    80001280:	00000913          	li	s2,0
    FreeMem* fm_prev = 0;
    80001284:	00000613          	li	a2,0
    while (fm) {
    80001288:	00c0006f          	j	80001294 <sys_mem_alloc+0x5c>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    8000128c:	00078613          	mv	a2,a5
        fm = fm->next;
    80001290:	0087b783          	ld	a5,8(a5)
    while (fm) {
    80001294:	02078263          	beqz	a5,800012b8 <sys_mem_alloc+0x80>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    80001298:	0007b703          	ld	a4,0(a5)
    8000129c:	fe9768e3          	bltu	a4,s1,8000128c <sys_mem_alloc+0x54>
    800012a0:	40970733          	sub	a4,a4,s1
    800012a4:	fed774e3          	bgeu	a4,a3,8000128c <sys_mem_alloc+0x54>
            bf_prev = fm_prev;
    800012a8:	00060513          	mv	a0,a2
            best_fit = fm;
    800012ac:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    800012b0:	00070693          	mv	a3,a4
    800012b4:	fd9ff06f          	j	8000128c <sys_mem_alloc+0x54>
    }

    if (!best_fit) return 0;
    800012b8:	06090463          	beqz	s2,80001320 <sys_mem_alloc+0xe8>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    800012bc:	00f00793          	li	a5,15
    800012c0:	02d7e263          	bltu	a5,a3,800012e4 <sys_mem_alloc+0xac>
        if (bf_prev) bf_prev->next = best_fit->next;
    800012c4:	00050863          	beqz	a0,800012d4 <sys_mem_alloc+0x9c>
    800012c8:	00893783          	ld	a5,8(s2)
    800012cc:	00f53423          	sd	a5,8(a0)
    800012d0:	0480006f          	j	80001318 <sys_mem_alloc+0xe0>
        else fm_head = best_fit->next;
    800012d4:	00893783          	ld	a5,8(s2)
    800012d8:	00003717          	auipc	a4,0x3
    800012dc:	faf73c23          	sd	a5,-72(a4) # 80004290 <fm_head>
    800012e0:	0380006f          	j	80001318 <sys_mem_alloc+0xe0>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    800012e4:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    800012e8:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    800012ec:	04050a63          	beqz	a0,80001340 <sys_mem_alloc+0x108>
    800012f0:	01353423          	sd	s3,8(a0)
        else fm_head = remainder;
        remainder->next = best_fit->next;
    800012f4:	00893783          	ld	a5,8(s2)
    800012f8:	00f9b423          	sd	a5,8(s3)

        try_merge(bf_prev, remainder);
    800012fc:	00098593          	mv	a1,s3
    80001300:	00000097          	auipc	ra,0x0
    80001304:	ef8080e7          	jalr	-264(ra) # 800011f8 <try_merge>
        try_merge(remainder, remainder->next);
    80001308:	0089b583          	ld	a1,8(s3)
    8000130c:	00098513          	mv	a0,s3
    80001310:	00000097          	auipc	ra,0x0
    80001314:	ee8080e7          	jalr	-280(ra) # 800011f8 <try_merge>
    }
    *(size_t*)alloc = bsize;
    80001318:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 1;
    8000131c:	00890913          	addi	s2,s2,8
    return alloc;
}
    80001320:	00090513          	mv	a0,s2
    80001324:	02813083          	ld	ra,40(sp)
    80001328:	02013403          	ld	s0,32(sp)
    8000132c:	01813483          	ld	s1,24(sp)
    80001330:	01013903          	ld	s2,16(sp)
    80001334:	00813983          	ld	s3,8(sp)
    80001338:	03010113          	addi	sp,sp,48
    8000133c:	00008067          	ret
        else fm_head = remainder;
    80001340:	00003797          	auipc	a5,0x3
    80001344:	f537b823          	sd	s3,-176(a5) # 80004290 <fm_head>
    80001348:	fadff06f          	j	800012f4 <sys_mem_alloc+0xbc>
    if (size == 0) return 0;
    8000134c:	00000913          	li	s2,0
    80001350:	fd1ff06f          	j	80001320 <sys_mem_alloc+0xe8>

0000000080001354 <sys_mem_free>:

int sys_mem_free(void* start) {
    if (!start) return -1;
    80001354:	0a050663          	beqz	a0,80001400 <sys_mem_free+0xac>
int sys_mem_free(void* start) {
    80001358:	fe010113          	addi	sp,sp,-32
    8000135c:	00113c23          	sd	ra,24(sp)
    80001360:	00813823          	sd	s0,16(sp)
    80001364:	00913423          	sd	s1,8(sp)
    80001368:	01213023          	sd	s2,0(sp)
    8000136c:	02010413          	addi	s0,sp,32
    80001370:	00050793          	mv	a5,a0
    start = (size_t*)start - 1;
    80001374:	ff850913          	addi	s2,a0,-8
    size_t size = *(size_t*)start;
    80001378:	ff853703          	ld	a4,-8(a0)

    FreeMem* fm = (FreeMem*)fm_head;
    8000137c:	00003497          	auipc	s1,0x3
    80001380:	f144b483          	ld	s1,-236(s1) # 80004290 <fm_head>
    FreeMem* fm_prev = 0;
    80001384:	00000513          	li	a0,0

    while (fm && (size_t)fm < (size_t)start) {
    80001388:	00048a63          	beqz	s1,8000139c <sys_mem_free+0x48>
    8000138c:	0124f863          	bgeu	s1,s2,8000139c <sys_mem_free+0x48>
        fm_prev = fm;
    80001390:	00048513          	mv	a0,s1
        fm = fm->next;
    80001394:	0084b483          	ld	s1,8(s1)
    80001398:	ff1ff06f          	j	80001388 <sys_mem_free+0x34>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -2;
    8000139c:	00e90733          	add	a4,s2,a4
    800013a0:	00003697          	auipc	a3,0x3
    800013a4:	ec06b683          	ld	a3,-320(a3) # 80004260 <HEAP_END_ADDR>
    800013a8:	06e6e063          	bltu	a3,a4,80001408 <sys_mem_free+0xb4>
    800013ac:	06e4e263          	bltu	s1,a4,80001410 <sys_mem_free+0xbc>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    800013b0:	04050263          	beqz	a0,800013f4 <sys_mem_free+0xa0>
    800013b4:	01253423          	sd	s2,8(a0)
    else fm_head = new_fm;
    new_fm->next = fm;
    800013b8:	0097b023          	sd	s1,0(a5)

    try_merge(fm_prev, new_fm);
    800013bc:	00090593          	mv	a1,s2
    800013c0:	00000097          	auipc	ra,0x0
    800013c4:	e38080e7          	jalr	-456(ra) # 800011f8 <try_merge>
    try_merge(new_fm, fm);
    800013c8:	00048593          	mv	a1,s1
    800013cc:	00090513          	mv	a0,s2
    800013d0:	00000097          	auipc	ra,0x0
    800013d4:	e28080e7          	jalr	-472(ra) # 800011f8 <try_merge>

    return 0;
    800013d8:	00000513          	li	a0,0
    800013dc:	01813083          	ld	ra,24(sp)
    800013e0:	01013403          	ld	s0,16(sp)
    800013e4:	00813483          	ld	s1,8(sp)
    800013e8:	00013903          	ld	s2,0(sp)
    800013ec:	02010113          	addi	sp,sp,32
    800013f0:	00008067          	ret
    else fm_head = new_fm;
    800013f4:	00003717          	auipc	a4,0x3
    800013f8:	e9273e23          	sd	s2,-356(a4) # 80004290 <fm_head>
    800013fc:	fbdff06f          	j	800013b8 <sys_mem_free+0x64>
    if (!start) return -1;
    80001400:	fff00513          	li	a0,-1
    80001404:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -2;
    80001408:	ffe00513          	li	a0,-2
    8000140c:	fd1ff06f          	j	800013dc <sys_mem_free+0x88>
    80001410:	ffe00513          	li	a0,-2
    80001414:	fc9ff06f          	j	800013dc <sys_mem_free+0x88>

0000000080001418 <_Z8userMainv>:
    80001418:	ff010113          	addi	sp,sp,-16
    8000141c:	00113423          	sd	ra,8(sp)
    80001420:	00813023          	sd	s0,0(sp)
    80001424:	01010413          	addi	s0,sp,16
    80001428:	06800513          	li	a0,104
    8000142c:	00002097          	auipc	ra,0x2
    80001430:	1e0080e7          	jalr	480(ra) # 8000360c <__putc>
    80001434:	06900513          	li	a0,105
    80001438:	00002097          	auipc	ra,0x2
    8000143c:	1d4080e7          	jalr	468(ra) # 8000360c <__putc>
    80001440:	00a00513          	li	a0,10
    80001444:	00002097          	auipc	ra,0x2
    80001448:	1c8080e7          	jalr	456(ra) # 8000360c <__putc>
    8000144c:	00813083          	ld	ra,8(sp)
    80001450:	00013403          	ld	s0,0(sp)
    80001454:	01010113          	addi	sp,sp,16
    80001458:	00008067          	ret

000000008000145c <userMain>:
#include "../lib/console.h"

void userMain() {
    8000145c:	ff010113          	addi	sp,sp,-16
    80001460:	00113423          	sd	ra,8(sp)
    80001464:	00813023          	sd	s0,0(sp)
    80001468:	01010413          	addi	s0,sp,16
    __putc('h');
    8000146c:	06800513          	li	a0,104
    80001470:	00002097          	auipc	ra,0x2
    80001474:	19c080e7          	jalr	412(ra) # 8000360c <__putc>
    __putc('i');
    80001478:	06900513          	li	a0,105
    8000147c:	00002097          	auipc	ra,0x2
    80001480:	190080e7          	jalr	400(ra) # 8000360c <__putc>
    __putc('\n');
    80001484:	00a00513          	li	a0,10
    80001488:	00002097          	auipc	ra,0x2
    8000148c:	184080e7          	jalr	388(ra) # 8000360c <__putc>
    80001490:	00813083          	ld	ra,8(sp)
    80001494:	00013403          	ld	s0,0(sp)
    80001498:	01010113          	addi	sp,sp,16
    8000149c:	00008067          	ret

00000000800014a0 <main>:
#include "../lib/hw.h"
#include "../lib/console.h"
#include "../h/ABI/memory.h"
#include "userMain.c"

void main() {
    800014a0:	ff010113          	addi	sp,sp,-16
    800014a4:	00113423          	sd	ra,8(sp)
    800014a8:	00813023          	sd	s0,0(sp)
    800014ac:	01010413          	addi	s0,sp,16
    init_fm();
    800014b0:	00000097          	auipc	ra,0x0
    800014b4:	d10080e7          	jalr	-752(ra) # 800011c0 <init_fm>

    asm volatile("la t0, trap_handler");
    800014b8:	00000297          	auipc	t0,0x0
    800014bc:	b4828293          	addi	t0,t0,-1208 # 80001000 <trap_handler>
    asm volatile("csrw stvec, t0");
    800014c0:	10529073          	csrw	stvec,t0
    asm volatile("la t0, userMain");
    800014c4:	00000297          	auipc	t0,0x0
    800014c8:	f9828293          	addi	t0,t0,-104 # 8000145c <userMain>
    asm volatile("csrw sepc, t0");
    800014cc:	14129073          	csrw	sepc,t0
    uint64 sstatus;
    asm volatile("csrr %0, sstatus" : "=r"(sstatus));
    800014d0:	100027f3          	csrr	a5,sstatus
    //sstatus &= ~(1 << 8);
    sstatus |= 1 << 8;
    sstatus |= 1 << 5;
    800014d4:	1207e793          	ori	a5,a5,288
    asm volatile("csrw sstatus, %0" : : "r"(sstatus));
    800014d8:	10079073          	csrw	sstatus,a5
    asm volatile("sret");
    800014dc:	10200073          	sret
    800014e0:	00813083          	ld	ra,8(sp)
    800014e4:	00013403          	ld	s0,0(sp)
    800014e8:	01010113          	addi	sp,sp,16
    800014ec:	00008067          	ret

00000000800014f0 <mem_alloc>:
#include "../h/syscall_c.h"

void* mem_alloc(size_t size) {
    800014f0:	ff010113          	addi	sp,sp,-16
    800014f4:	00813423          	sd	s0,8(sp)
    800014f8:	01010413          	addi	s0,sp,16
    size += 8; // dodaje se 8 bajtova za header
    800014fc:	00850513          	addi	a0,a0,8
    size /= MEM_BLOCK_SIZE;
    80001500:	00655513          	srli	a0,a0,0x6

    asm volatile("li a0, 1");
    80001504:	00100513          	li	a0,1
    asm volatile("mv a1, %0" : : "r"(size));
    80001508:	00050593          	mv	a1,a0
    asm volatile("ecall");
    8000150c:	00000073          	ecall
    void* ret;
    asm volatile("mv %0, a0" : "=r"(ret));
    80001510:	00050513          	mv	a0,a0

    return ret;
}
    80001514:	00813403          	ld	s0,8(sp)
    80001518:	01010113          	addi	sp,sp,16
    8000151c:	00008067          	ret

0000000080001520 <mem_free>:

int mem_free(void* start) {
    80001520:	ff010113          	addi	sp,sp,-16
    80001524:	00813423          	sd	s0,8(sp)
    80001528:	01010413          	addi	s0,sp,16
    asm volatile("li a0, 2");
    8000152c:	00200513          	li	a0,2
    asm volatile("mv a1, %0" : : "r"(start));
    80001530:	00050593          	mv	a1,a0
    asm volatile("ecall");
    80001534:	00000073          	ecall
    int ret;
    asm volatile("mv %0, a0" : "=r"(ret));
    80001538:	00050513          	mv	a0,a0

    return ret;
    8000153c:	0005051b          	sext.w	a0,a0
    80001540:	00813403          	ld	s0,8(sp)
    80001544:	01010113          	addi	sp,sp,16
    80001548:	00008067          	ret

000000008000154c <start>:
    8000154c:	ff010113          	addi	sp,sp,-16
    80001550:	00813423          	sd	s0,8(sp)
    80001554:	01010413          	addi	s0,sp,16
    80001558:	300027f3          	csrr	a5,mstatus
    8000155c:	ffffe737          	lui	a4,0xffffe
    80001560:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff92ef>
    80001564:	00e7f7b3          	and	a5,a5,a4
    80001568:	00001737          	lui	a4,0x1
    8000156c:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80001570:	00e7e7b3          	or	a5,a5,a4
    80001574:	30079073          	csrw	mstatus,a5
    80001578:	00000797          	auipc	a5,0x0
    8000157c:	16078793          	addi	a5,a5,352 # 800016d8 <system_main>
    80001580:	34179073          	csrw	mepc,a5
    80001584:	00000793          	li	a5,0
    80001588:	18079073          	csrw	satp,a5
    8000158c:	000107b7          	lui	a5,0x10
    80001590:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80001594:	30279073          	csrw	medeleg,a5
    80001598:	30379073          	csrw	mideleg,a5
    8000159c:	104027f3          	csrr	a5,sie
    800015a0:	2227e793          	ori	a5,a5,546
    800015a4:	10479073          	csrw	sie,a5
    800015a8:	fff00793          	li	a5,-1
    800015ac:	00a7d793          	srli	a5,a5,0xa
    800015b0:	3b079073          	csrw	pmpaddr0,a5
    800015b4:	00f00793          	li	a5,15
    800015b8:	3a079073          	csrw	pmpcfg0,a5
    800015bc:	f14027f3          	csrr	a5,mhartid
    800015c0:	0200c737          	lui	a4,0x200c
    800015c4:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800015c8:	0007869b          	sext.w	a3,a5
    800015cc:	00269713          	slli	a4,a3,0x2
    800015d0:	000f4637          	lui	a2,0xf4
    800015d4:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800015d8:	00d70733          	add	a4,a4,a3
    800015dc:	0037979b          	slliw	a5,a5,0x3
    800015e0:	020046b7          	lui	a3,0x2004
    800015e4:	00d787b3          	add	a5,a5,a3
    800015e8:	00c585b3          	add	a1,a1,a2
    800015ec:	00371693          	slli	a3,a4,0x3
    800015f0:	00003717          	auipc	a4,0x3
    800015f4:	cd070713          	addi	a4,a4,-816 # 800042c0 <timer_scratch>
    800015f8:	00b7b023          	sd	a1,0(a5)
    800015fc:	00d70733          	add	a4,a4,a3
    80001600:	00f73c23          	sd	a5,24(a4)
    80001604:	02c73023          	sd	a2,32(a4)
    80001608:	34071073          	csrw	mscratch,a4
    8000160c:	00000797          	auipc	a5,0x0
    80001610:	6e478793          	addi	a5,a5,1764 # 80001cf0 <timervec>
    80001614:	30579073          	csrw	mtvec,a5
    80001618:	300027f3          	csrr	a5,mstatus
    8000161c:	0087e793          	ori	a5,a5,8
    80001620:	30079073          	csrw	mstatus,a5
    80001624:	304027f3          	csrr	a5,mie
    80001628:	0807e793          	ori	a5,a5,128
    8000162c:	30479073          	csrw	mie,a5
    80001630:	f14027f3          	csrr	a5,mhartid
    80001634:	0007879b          	sext.w	a5,a5
    80001638:	00078213          	mv	tp,a5
    8000163c:	30200073          	mret
    80001640:	00813403          	ld	s0,8(sp)
    80001644:	01010113          	addi	sp,sp,16
    80001648:	00008067          	ret

000000008000164c <timerinit>:
    8000164c:	ff010113          	addi	sp,sp,-16
    80001650:	00813423          	sd	s0,8(sp)
    80001654:	01010413          	addi	s0,sp,16
    80001658:	f14027f3          	csrr	a5,mhartid
    8000165c:	0200c737          	lui	a4,0x200c
    80001660:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001664:	0007869b          	sext.w	a3,a5
    80001668:	00269713          	slli	a4,a3,0x2
    8000166c:	000f4637          	lui	a2,0xf4
    80001670:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001674:	00d70733          	add	a4,a4,a3
    80001678:	0037979b          	slliw	a5,a5,0x3
    8000167c:	020046b7          	lui	a3,0x2004
    80001680:	00d787b3          	add	a5,a5,a3
    80001684:	00c585b3          	add	a1,a1,a2
    80001688:	00371693          	slli	a3,a4,0x3
    8000168c:	00003717          	auipc	a4,0x3
    80001690:	c3470713          	addi	a4,a4,-972 # 800042c0 <timer_scratch>
    80001694:	00b7b023          	sd	a1,0(a5)
    80001698:	00d70733          	add	a4,a4,a3
    8000169c:	00f73c23          	sd	a5,24(a4)
    800016a0:	02c73023          	sd	a2,32(a4)
    800016a4:	34071073          	csrw	mscratch,a4
    800016a8:	00000797          	auipc	a5,0x0
    800016ac:	64878793          	addi	a5,a5,1608 # 80001cf0 <timervec>
    800016b0:	30579073          	csrw	mtvec,a5
    800016b4:	300027f3          	csrr	a5,mstatus
    800016b8:	0087e793          	ori	a5,a5,8
    800016bc:	30079073          	csrw	mstatus,a5
    800016c0:	304027f3          	csrr	a5,mie
    800016c4:	0807e793          	ori	a5,a5,128
    800016c8:	30479073          	csrw	mie,a5
    800016cc:	00813403          	ld	s0,8(sp)
    800016d0:	01010113          	addi	sp,sp,16
    800016d4:	00008067          	ret

00000000800016d8 <system_main>:
    800016d8:	fe010113          	addi	sp,sp,-32
    800016dc:	00813823          	sd	s0,16(sp)
    800016e0:	00913423          	sd	s1,8(sp)
    800016e4:	00113c23          	sd	ra,24(sp)
    800016e8:	02010413          	addi	s0,sp,32
    800016ec:	00000097          	auipc	ra,0x0
    800016f0:	0c4080e7          	jalr	196(ra) # 800017b0 <cpuid>
    800016f4:	00003497          	auipc	s1,0x3
    800016f8:	ba448493          	addi	s1,s1,-1116 # 80004298 <started>
    800016fc:	02050263          	beqz	a0,80001720 <system_main+0x48>
    80001700:	0004a783          	lw	a5,0(s1)
    80001704:	0007879b          	sext.w	a5,a5
    80001708:	fe078ce3          	beqz	a5,80001700 <system_main+0x28>
    8000170c:	0ff0000f          	fence
    80001710:	00003517          	auipc	a0,0x3
    80001714:	94050513          	addi	a0,a0,-1728 # 80004050 <CONSOLE_STATUS+0x40>
    80001718:	00001097          	auipc	ra,0x1
    8000171c:	a74080e7          	jalr	-1420(ra) # 8000218c <panic>
    80001720:	00001097          	auipc	ra,0x1
    80001724:	9c8080e7          	jalr	-1592(ra) # 800020e8 <consoleinit>
    80001728:	00001097          	auipc	ra,0x1
    8000172c:	154080e7          	jalr	340(ra) # 8000287c <printfinit>
    80001730:	00003517          	auipc	a0,0x3
    80001734:	a0050513          	addi	a0,a0,-1536 # 80004130 <CONSOLE_STATUS+0x120>
    80001738:	00001097          	auipc	ra,0x1
    8000173c:	ab0080e7          	jalr	-1360(ra) # 800021e8 <__printf>
    80001740:	00003517          	auipc	a0,0x3
    80001744:	8e050513          	addi	a0,a0,-1824 # 80004020 <CONSOLE_STATUS+0x10>
    80001748:	00001097          	auipc	ra,0x1
    8000174c:	aa0080e7          	jalr	-1376(ra) # 800021e8 <__printf>
    80001750:	00003517          	auipc	a0,0x3
    80001754:	9e050513          	addi	a0,a0,-1568 # 80004130 <CONSOLE_STATUS+0x120>
    80001758:	00001097          	auipc	ra,0x1
    8000175c:	a90080e7          	jalr	-1392(ra) # 800021e8 <__printf>
    80001760:	00001097          	auipc	ra,0x1
    80001764:	4a8080e7          	jalr	1192(ra) # 80002c08 <kinit>
    80001768:	00000097          	auipc	ra,0x0
    8000176c:	148080e7          	jalr	328(ra) # 800018b0 <trapinit>
    80001770:	00000097          	auipc	ra,0x0
    80001774:	16c080e7          	jalr	364(ra) # 800018dc <trapinithart>
    80001778:	00000097          	auipc	ra,0x0
    8000177c:	5b8080e7          	jalr	1464(ra) # 80001d30 <plicinit>
    80001780:	00000097          	auipc	ra,0x0
    80001784:	5d8080e7          	jalr	1496(ra) # 80001d58 <plicinithart>
    80001788:	00000097          	auipc	ra,0x0
    8000178c:	078080e7          	jalr	120(ra) # 80001800 <userinit>
    80001790:	0ff0000f          	fence
    80001794:	00100793          	li	a5,1
    80001798:	00003517          	auipc	a0,0x3
    8000179c:	8a050513          	addi	a0,a0,-1888 # 80004038 <CONSOLE_STATUS+0x28>
    800017a0:	00f4a023          	sw	a5,0(s1)
    800017a4:	00001097          	auipc	ra,0x1
    800017a8:	a44080e7          	jalr	-1468(ra) # 800021e8 <__printf>
    800017ac:	0000006f          	j	800017ac <system_main+0xd4>

00000000800017b0 <cpuid>:
    800017b0:	ff010113          	addi	sp,sp,-16
    800017b4:	00813423          	sd	s0,8(sp)
    800017b8:	01010413          	addi	s0,sp,16
    800017bc:	00020513          	mv	a0,tp
    800017c0:	00813403          	ld	s0,8(sp)
    800017c4:	0005051b          	sext.w	a0,a0
    800017c8:	01010113          	addi	sp,sp,16
    800017cc:	00008067          	ret

00000000800017d0 <mycpu>:
    800017d0:	ff010113          	addi	sp,sp,-16
    800017d4:	00813423          	sd	s0,8(sp)
    800017d8:	01010413          	addi	s0,sp,16
    800017dc:	00020793          	mv	a5,tp
    800017e0:	00813403          	ld	s0,8(sp)
    800017e4:	0007879b          	sext.w	a5,a5
    800017e8:	00779793          	slli	a5,a5,0x7
    800017ec:	00004517          	auipc	a0,0x4
    800017f0:	b0450513          	addi	a0,a0,-1276 # 800052f0 <cpus>
    800017f4:	00f50533          	add	a0,a0,a5
    800017f8:	01010113          	addi	sp,sp,16
    800017fc:	00008067          	ret

0000000080001800 <userinit>:
    80001800:	ff010113          	addi	sp,sp,-16
    80001804:	00813423          	sd	s0,8(sp)
    80001808:	01010413          	addi	s0,sp,16
    8000180c:	00813403          	ld	s0,8(sp)
    80001810:	01010113          	addi	sp,sp,16
    80001814:	00000317          	auipc	t1,0x0
    80001818:	c8c30067          	jr	-884(t1) # 800014a0 <main>

000000008000181c <either_copyout>:
    8000181c:	ff010113          	addi	sp,sp,-16
    80001820:	00813023          	sd	s0,0(sp)
    80001824:	00113423          	sd	ra,8(sp)
    80001828:	01010413          	addi	s0,sp,16
    8000182c:	02051663          	bnez	a0,80001858 <either_copyout+0x3c>
    80001830:	00058513          	mv	a0,a1
    80001834:	00060593          	mv	a1,a2
    80001838:	0006861b          	sext.w	a2,a3
    8000183c:	00002097          	auipc	ra,0x2
    80001840:	c58080e7          	jalr	-936(ra) # 80003494 <__memmove>
    80001844:	00813083          	ld	ra,8(sp)
    80001848:	00013403          	ld	s0,0(sp)
    8000184c:	00000513          	li	a0,0
    80001850:	01010113          	addi	sp,sp,16
    80001854:	00008067          	ret
    80001858:	00003517          	auipc	a0,0x3
    8000185c:	82050513          	addi	a0,a0,-2016 # 80004078 <CONSOLE_STATUS+0x68>
    80001860:	00001097          	auipc	ra,0x1
    80001864:	92c080e7          	jalr	-1748(ra) # 8000218c <panic>

0000000080001868 <either_copyin>:
    80001868:	ff010113          	addi	sp,sp,-16
    8000186c:	00813023          	sd	s0,0(sp)
    80001870:	00113423          	sd	ra,8(sp)
    80001874:	01010413          	addi	s0,sp,16
    80001878:	02059463          	bnez	a1,800018a0 <either_copyin+0x38>
    8000187c:	00060593          	mv	a1,a2
    80001880:	0006861b          	sext.w	a2,a3
    80001884:	00002097          	auipc	ra,0x2
    80001888:	c10080e7          	jalr	-1008(ra) # 80003494 <__memmove>
    8000188c:	00813083          	ld	ra,8(sp)
    80001890:	00013403          	ld	s0,0(sp)
    80001894:	00000513          	li	a0,0
    80001898:	01010113          	addi	sp,sp,16
    8000189c:	00008067          	ret
    800018a0:	00003517          	auipc	a0,0x3
    800018a4:	80050513          	addi	a0,a0,-2048 # 800040a0 <CONSOLE_STATUS+0x90>
    800018a8:	00001097          	auipc	ra,0x1
    800018ac:	8e4080e7          	jalr	-1820(ra) # 8000218c <panic>

00000000800018b0 <trapinit>:
    800018b0:	ff010113          	addi	sp,sp,-16
    800018b4:	00813423          	sd	s0,8(sp)
    800018b8:	01010413          	addi	s0,sp,16
    800018bc:	00813403          	ld	s0,8(sp)
    800018c0:	00003597          	auipc	a1,0x3
    800018c4:	80858593          	addi	a1,a1,-2040 # 800040c8 <CONSOLE_STATUS+0xb8>
    800018c8:	00004517          	auipc	a0,0x4
    800018cc:	aa850513          	addi	a0,a0,-1368 # 80005370 <tickslock>
    800018d0:	01010113          	addi	sp,sp,16
    800018d4:	00001317          	auipc	t1,0x1
    800018d8:	5c430067          	jr	1476(t1) # 80002e98 <initlock>

00000000800018dc <trapinithart>:
    800018dc:	ff010113          	addi	sp,sp,-16
    800018e0:	00813423          	sd	s0,8(sp)
    800018e4:	01010413          	addi	s0,sp,16
    800018e8:	00000797          	auipc	a5,0x0
    800018ec:	2f878793          	addi	a5,a5,760 # 80001be0 <kernelvec>
    800018f0:	10579073          	csrw	stvec,a5
    800018f4:	00813403          	ld	s0,8(sp)
    800018f8:	01010113          	addi	sp,sp,16
    800018fc:	00008067          	ret

0000000080001900 <usertrap>:
    80001900:	ff010113          	addi	sp,sp,-16
    80001904:	00813423          	sd	s0,8(sp)
    80001908:	01010413          	addi	s0,sp,16
    8000190c:	00813403          	ld	s0,8(sp)
    80001910:	01010113          	addi	sp,sp,16
    80001914:	00008067          	ret

0000000080001918 <usertrapret>:
    80001918:	ff010113          	addi	sp,sp,-16
    8000191c:	00813423          	sd	s0,8(sp)
    80001920:	01010413          	addi	s0,sp,16
    80001924:	00813403          	ld	s0,8(sp)
    80001928:	01010113          	addi	sp,sp,16
    8000192c:	00008067          	ret

0000000080001930 <kerneltrap>:
    80001930:	fe010113          	addi	sp,sp,-32
    80001934:	00813823          	sd	s0,16(sp)
    80001938:	00113c23          	sd	ra,24(sp)
    8000193c:	00913423          	sd	s1,8(sp)
    80001940:	02010413          	addi	s0,sp,32
    80001944:	142025f3          	csrr	a1,scause
    80001948:	100027f3          	csrr	a5,sstatus
    8000194c:	0027f793          	andi	a5,a5,2
    80001950:	10079c63          	bnez	a5,80001a68 <kerneltrap+0x138>
    80001954:	142027f3          	csrr	a5,scause
    80001958:	0207ce63          	bltz	a5,80001994 <kerneltrap+0x64>
    8000195c:	00002517          	auipc	a0,0x2
    80001960:	7b450513          	addi	a0,a0,1972 # 80004110 <CONSOLE_STATUS+0x100>
    80001964:	00001097          	auipc	ra,0x1
    80001968:	884080e7          	jalr	-1916(ra) # 800021e8 <__printf>
    8000196c:	141025f3          	csrr	a1,sepc
    80001970:	14302673          	csrr	a2,stval
    80001974:	00002517          	auipc	a0,0x2
    80001978:	7ac50513          	addi	a0,a0,1964 # 80004120 <CONSOLE_STATUS+0x110>
    8000197c:	00001097          	auipc	ra,0x1
    80001980:	86c080e7          	jalr	-1940(ra) # 800021e8 <__printf>
    80001984:	00002517          	auipc	a0,0x2
    80001988:	7b450513          	addi	a0,a0,1972 # 80004138 <CONSOLE_STATUS+0x128>
    8000198c:	00001097          	auipc	ra,0x1
    80001990:	800080e7          	jalr	-2048(ra) # 8000218c <panic>
    80001994:	0ff7f713          	andi	a4,a5,255
    80001998:	00900693          	li	a3,9
    8000199c:	04d70063          	beq	a4,a3,800019dc <kerneltrap+0xac>
    800019a0:	fff00713          	li	a4,-1
    800019a4:	03f71713          	slli	a4,a4,0x3f
    800019a8:	00170713          	addi	a4,a4,1
    800019ac:	fae798e3          	bne	a5,a4,8000195c <kerneltrap+0x2c>
    800019b0:	00000097          	auipc	ra,0x0
    800019b4:	e00080e7          	jalr	-512(ra) # 800017b0 <cpuid>
    800019b8:	06050663          	beqz	a0,80001a24 <kerneltrap+0xf4>
    800019bc:	144027f3          	csrr	a5,sip
    800019c0:	ffd7f793          	andi	a5,a5,-3
    800019c4:	14479073          	csrw	sip,a5
    800019c8:	01813083          	ld	ra,24(sp)
    800019cc:	01013403          	ld	s0,16(sp)
    800019d0:	00813483          	ld	s1,8(sp)
    800019d4:	02010113          	addi	sp,sp,32
    800019d8:	00008067          	ret
    800019dc:	00000097          	auipc	ra,0x0
    800019e0:	3c8080e7          	jalr	968(ra) # 80001da4 <plic_claim>
    800019e4:	00a00793          	li	a5,10
    800019e8:	00050493          	mv	s1,a0
    800019ec:	06f50863          	beq	a0,a5,80001a5c <kerneltrap+0x12c>
    800019f0:	fc050ce3          	beqz	a0,800019c8 <kerneltrap+0x98>
    800019f4:	00050593          	mv	a1,a0
    800019f8:	00002517          	auipc	a0,0x2
    800019fc:	6f850513          	addi	a0,a0,1784 # 800040f0 <CONSOLE_STATUS+0xe0>
    80001a00:	00000097          	auipc	ra,0x0
    80001a04:	7e8080e7          	jalr	2024(ra) # 800021e8 <__printf>
    80001a08:	01013403          	ld	s0,16(sp)
    80001a0c:	01813083          	ld	ra,24(sp)
    80001a10:	00048513          	mv	a0,s1
    80001a14:	00813483          	ld	s1,8(sp)
    80001a18:	02010113          	addi	sp,sp,32
    80001a1c:	00000317          	auipc	t1,0x0
    80001a20:	3c030067          	jr	960(t1) # 80001ddc <plic_complete>
    80001a24:	00004517          	auipc	a0,0x4
    80001a28:	94c50513          	addi	a0,a0,-1716 # 80005370 <tickslock>
    80001a2c:	00001097          	auipc	ra,0x1
    80001a30:	490080e7          	jalr	1168(ra) # 80002ebc <acquire>
    80001a34:	00003717          	auipc	a4,0x3
    80001a38:	86870713          	addi	a4,a4,-1944 # 8000429c <ticks>
    80001a3c:	00072783          	lw	a5,0(a4)
    80001a40:	00004517          	auipc	a0,0x4
    80001a44:	93050513          	addi	a0,a0,-1744 # 80005370 <tickslock>
    80001a48:	0017879b          	addiw	a5,a5,1
    80001a4c:	00f72023          	sw	a5,0(a4)
    80001a50:	00001097          	auipc	ra,0x1
    80001a54:	538080e7          	jalr	1336(ra) # 80002f88 <release>
    80001a58:	f65ff06f          	j	800019bc <kerneltrap+0x8c>
    80001a5c:	00001097          	auipc	ra,0x1
    80001a60:	094080e7          	jalr	148(ra) # 80002af0 <uartintr>
    80001a64:	fa5ff06f          	j	80001a08 <kerneltrap+0xd8>
    80001a68:	00002517          	auipc	a0,0x2
    80001a6c:	66850513          	addi	a0,a0,1640 # 800040d0 <CONSOLE_STATUS+0xc0>
    80001a70:	00000097          	auipc	ra,0x0
    80001a74:	71c080e7          	jalr	1820(ra) # 8000218c <panic>

0000000080001a78 <clockintr>:
    80001a78:	fe010113          	addi	sp,sp,-32
    80001a7c:	00813823          	sd	s0,16(sp)
    80001a80:	00913423          	sd	s1,8(sp)
    80001a84:	00113c23          	sd	ra,24(sp)
    80001a88:	02010413          	addi	s0,sp,32
    80001a8c:	00004497          	auipc	s1,0x4
    80001a90:	8e448493          	addi	s1,s1,-1820 # 80005370 <tickslock>
    80001a94:	00048513          	mv	a0,s1
    80001a98:	00001097          	auipc	ra,0x1
    80001a9c:	424080e7          	jalr	1060(ra) # 80002ebc <acquire>
    80001aa0:	00002717          	auipc	a4,0x2
    80001aa4:	7fc70713          	addi	a4,a4,2044 # 8000429c <ticks>
    80001aa8:	00072783          	lw	a5,0(a4)
    80001aac:	01013403          	ld	s0,16(sp)
    80001ab0:	01813083          	ld	ra,24(sp)
    80001ab4:	00048513          	mv	a0,s1
    80001ab8:	0017879b          	addiw	a5,a5,1
    80001abc:	00813483          	ld	s1,8(sp)
    80001ac0:	00f72023          	sw	a5,0(a4)
    80001ac4:	02010113          	addi	sp,sp,32
    80001ac8:	00001317          	auipc	t1,0x1
    80001acc:	4c030067          	jr	1216(t1) # 80002f88 <release>

0000000080001ad0 <devintr>:
    80001ad0:	142027f3          	csrr	a5,scause
    80001ad4:	00000513          	li	a0,0
    80001ad8:	0007c463          	bltz	a5,80001ae0 <devintr+0x10>
    80001adc:	00008067          	ret
    80001ae0:	fe010113          	addi	sp,sp,-32
    80001ae4:	00813823          	sd	s0,16(sp)
    80001ae8:	00113c23          	sd	ra,24(sp)
    80001aec:	00913423          	sd	s1,8(sp)
    80001af0:	02010413          	addi	s0,sp,32
    80001af4:	0ff7f713          	andi	a4,a5,255
    80001af8:	00900693          	li	a3,9
    80001afc:	04d70c63          	beq	a4,a3,80001b54 <devintr+0x84>
    80001b00:	fff00713          	li	a4,-1
    80001b04:	03f71713          	slli	a4,a4,0x3f
    80001b08:	00170713          	addi	a4,a4,1
    80001b0c:	00e78c63          	beq	a5,a4,80001b24 <devintr+0x54>
    80001b10:	01813083          	ld	ra,24(sp)
    80001b14:	01013403          	ld	s0,16(sp)
    80001b18:	00813483          	ld	s1,8(sp)
    80001b1c:	02010113          	addi	sp,sp,32
    80001b20:	00008067          	ret
    80001b24:	00000097          	auipc	ra,0x0
    80001b28:	c8c080e7          	jalr	-884(ra) # 800017b0 <cpuid>
    80001b2c:	06050663          	beqz	a0,80001b98 <devintr+0xc8>
    80001b30:	144027f3          	csrr	a5,sip
    80001b34:	ffd7f793          	andi	a5,a5,-3
    80001b38:	14479073          	csrw	sip,a5
    80001b3c:	01813083          	ld	ra,24(sp)
    80001b40:	01013403          	ld	s0,16(sp)
    80001b44:	00813483          	ld	s1,8(sp)
    80001b48:	00200513          	li	a0,2
    80001b4c:	02010113          	addi	sp,sp,32
    80001b50:	00008067          	ret
    80001b54:	00000097          	auipc	ra,0x0
    80001b58:	250080e7          	jalr	592(ra) # 80001da4 <plic_claim>
    80001b5c:	00a00793          	li	a5,10
    80001b60:	00050493          	mv	s1,a0
    80001b64:	06f50663          	beq	a0,a5,80001bd0 <devintr+0x100>
    80001b68:	00100513          	li	a0,1
    80001b6c:	fa0482e3          	beqz	s1,80001b10 <devintr+0x40>
    80001b70:	00048593          	mv	a1,s1
    80001b74:	00002517          	auipc	a0,0x2
    80001b78:	57c50513          	addi	a0,a0,1404 # 800040f0 <CONSOLE_STATUS+0xe0>
    80001b7c:	00000097          	auipc	ra,0x0
    80001b80:	66c080e7          	jalr	1644(ra) # 800021e8 <__printf>
    80001b84:	00048513          	mv	a0,s1
    80001b88:	00000097          	auipc	ra,0x0
    80001b8c:	254080e7          	jalr	596(ra) # 80001ddc <plic_complete>
    80001b90:	00100513          	li	a0,1
    80001b94:	f7dff06f          	j	80001b10 <devintr+0x40>
    80001b98:	00003517          	auipc	a0,0x3
    80001b9c:	7d850513          	addi	a0,a0,2008 # 80005370 <tickslock>
    80001ba0:	00001097          	auipc	ra,0x1
    80001ba4:	31c080e7          	jalr	796(ra) # 80002ebc <acquire>
    80001ba8:	00002717          	auipc	a4,0x2
    80001bac:	6f470713          	addi	a4,a4,1780 # 8000429c <ticks>
    80001bb0:	00072783          	lw	a5,0(a4)
    80001bb4:	00003517          	auipc	a0,0x3
    80001bb8:	7bc50513          	addi	a0,a0,1980 # 80005370 <tickslock>
    80001bbc:	0017879b          	addiw	a5,a5,1
    80001bc0:	00f72023          	sw	a5,0(a4)
    80001bc4:	00001097          	auipc	ra,0x1
    80001bc8:	3c4080e7          	jalr	964(ra) # 80002f88 <release>
    80001bcc:	f65ff06f          	j	80001b30 <devintr+0x60>
    80001bd0:	00001097          	auipc	ra,0x1
    80001bd4:	f20080e7          	jalr	-224(ra) # 80002af0 <uartintr>
    80001bd8:	fadff06f          	j	80001b84 <devintr+0xb4>
    80001bdc:	0000                	unimp
	...

0000000080001be0 <kernelvec>:
    80001be0:	f0010113          	addi	sp,sp,-256
    80001be4:	00113023          	sd	ra,0(sp)
    80001be8:	00213423          	sd	sp,8(sp)
    80001bec:	00313823          	sd	gp,16(sp)
    80001bf0:	00413c23          	sd	tp,24(sp)
    80001bf4:	02513023          	sd	t0,32(sp)
    80001bf8:	02613423          	sd	t1,40(sp)
    80001bfc:	02713823          	sd	t2,48(sp)
    80001c00:	02813c23          	sd	s0,56(sp)
    80001c04:	04913023          	sd	s1,64(sp)
    80001c08:	04a13423          	sd	a0,72(sp)
    80001c0c:	04b13823          	sd	a1,80(sp)
    80001c10:	04c13c23          	sd	a2,88(sp)
    80001c14:	06d13023          	sd	a3,96(sp)
    80001c18:	06e13423          	sd	a4,104(sp)
    80001c1c:	06f13823          	sd	a5,112(sp)
    80001c20:	07013c23          	sd	a6,120(sp)
    80001c24:	09113023          	sd	a7,128(sp)
    80001c28:	09213423          	sd	s2,136(sp)
    80001c2c:	09313823          	sd	s3,144(sp)
    80001c30:	09413c23          	sd	s4,152(sp)
    80001c34:	0b513023          	sd	s5,160(sp)
    80001c38:	0b613423          	sd	s6,168(sp)
    80001c3c:	0b713823          	sd	s7,176(sp)
    80001c40:	0b813c23          	sd	s8,184(sp)
    80001c44:	0d913023          	sd	s9,192(sp)
    80001c48:	0da13423          	sd	s10,200(sp)
    80001c4c:	0db13823          	sd	s11,208(sp)
    80001c50:	0dc13c23          	sd	t3,216(sp)
    80001c54:	0fd13023          	sd	t4,224(sp)
    80001c58:	0fe13423          	sd	t5,232(sp)
    80001c5c:	0ff13823          	sd	t6,240(sp)
    80001c60:	cd1ff0ef          	jal	ra,80001930 <kerneltrap>
    80001c64:	00013083          	ld	ra,0(sp)
    80001c68:	00813103          	ld	sp,8(sp)
    80001c6c:	01013183          	ld	gp,16(sp)
    80001c70:	02013283          	ld	t0,32(sp)
    80001c74:	02813303          	ld	t1,40(sp)
    80001c78:	03013383          	ld	t2,48(sp)
    80001c7c:	03813403          	ld	s0,56(sp)
    80001c80:	04013483          	ld	s1,64(sp)
    80001c84:	04813503          	ld	a0,72(sp)
    80001c88:	05013583          	ld	a1,80(sp)
    80001c8c:	05813603          	ld	a2,88(sp)
    80001c90:	06013683          	ld	a3,96(sp)
    80001c94:	06813703          	ld	a4,104(sp)
    80001c98:	07013783          	ld	a5,112(sp)
    80001c9c:	07813803          	ld	a6,120(sp)
    80001ca0:	08013883          	ld	a7,128(sp)
    80001ca4:	08813903          	ld	s2,136(sp)
    80001ca8:	09013983          	ld	s3,144(sp)
    80001cac:	09813a03          	ld	s4,152(sp)
    80001cb0:	0a013a83          	ld	s5,160(sp)
    80001cb4:	0a813b03          	ld	s6,168(sp)
    80001cb8:	0b013b83          	ld	s7,176(sp)
    80001cbc:	0b813c03          	ld	s8,184(sp)
    80001cc0:	0c013c83          	ld	s9,192(sp)
    80001cc4:	0c813d03          	ld	s10,200(sp)
    80001cc8:	0d013d83          	ld	s11,208(sp)
    80001ccc:	0d813e03          	ld	t3,216(sp)
    80001cd0:	0e013e83          	ld	t4,224(sp)
    80001cd4:	0e813f03          	ld	t5,232(sp)
    80001cd8:	0f013f83          	ld	t6,240(sp)
    80001cdc:	10010113          	addi	sp,sp,256
    80001ce0:	10200073          	sret
    80001ce4:	00000013          	nop
    80001ce8:	00000013          	nop
    80001cec:	00000013          	nop

0000000080001cf0 <timervec>:
    80001cf0:	34051573          	csrrw	a0,mscratch,a0
    80001cf4:	00b53023          	sd	a1,0(a0)
    80001cf8:	00c53423          	sd	a2,8(a0)
    80001cfc:	00d53823          	sd	a3,16(a0)
    80001d00:	01853583          	ld	a1,24(a0)
    80001d04:	02053603          	ld	a2,32(a0)
    80001d08:	0005b683          	ld	a3,0(a1)
    80001d0c:	00c686b3          	add	a3,a3,a2
    80001d10:	00d5b023          	sd	a3,0(a1)
    80001d14:	00200593          	li	a1,2
    80001d18:	14459073          	csrw	sip,a1
    80001d1c:	01053683          	ld	a3,16(a0)
    80001d20:	00853603          	ld	a2,8(a0)
    80001d24:	00053583          	ld	a1,0(a0)
    80001d28:	34051573          	csrrw	a0,mscratch,a0
    80001d2c:	30200073          	mret

0000000080001d30 <plicinit>:
    80001d30:	ff010113          	addi	sp,sp,-16
    80001d34:	00813423          	sd	s0,8(sp)
    80001d38:	01010413          	addi	s0,sp,16
    80001d3c:	00813403          	ld	s0,8(sp)
    80001d40:	0c0007b7          	lui	a5,0xc000
    80001d44:	00100713          	li	a4,1
    80001d48:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80001d4c:	00e7a223          	sw	a4,4(a5)
    80001d50:	01010113          	addi	sp,sp,16
    80001d54:	00008067          	ret

0000000080001d58 <plicinithart>:
    80001d58:	ff010113          	addi	sp,sp,-16
    80001d5c:	00813023          	sd	s0,0(sp)
    80001d60:	00113423          	sd	ra,8(sp)
    80001d64:	01010413          	addi	s0,sp,16
    80001d68:	00000097          	auipc	ra,0x0
    80001d6c:	a48080e7          	jalr	-1464(ra) # 800017b0 <cpuid>
    80001d70:	0085171b          	slliw	a4,a0,0x8
    80001d74:	0c0027b7          	lui	a5,0xc002
    80001d78:	00e787b3          	add	a5,a5,a4
    80001d7c:	40200713          	li	a4,1026
    80001d80:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80001d84:	00813083          	ld	ra,8(sp)
    80001d88:	00013403          	ld	s0,0(sp)
    80001d8c:	00d5151b          	slliw	a0,a0,0xd
    80001d90:	0c2017b7          	lui	a5,0xc201
    80001d94:	00a78533          	add	a0,a5,a0
    80001d98:	00052023          	sw	zero,0(a0)
    80001d9c:	01010113          	addi	sp,sp,16
    80001da0:	00008067          	ret

0000000080001da4 <plic_claim>:
    80001da4:	ff010113          	addi	sp,sp,-16
    80001da8:	00813023          	sd	s0,0(sp)
    80001dac:	00113423          	sd	ra,8(sp)
    80001db0:	01010413          	addi	s0,sp,16
    80001db4:	00000097          	auipc	ra,0x0
    80001db8:	9fc080e7          	jalr	-1540(ra) # 800017b0 <cpuid>
    80001dbc:	00813083          	ld	ra,8(sp)
    80001dc0:	00013403          	ld	s0,0(sp)
    80001dc4:	00d5151b          	slliw	a0,a0,0xd
    80001dc8:	0c2017b7          	lui	a5,0xc201
    80001dcc:	00a78533          	add	a0,a5,a0
    80001dd0:	00452503          	lw	a0,4(a0)
    80001dd4:	01010113          	addi	sp,sp,16
    80001dd8:	00008067          	ret

0000000080001ddc <plic_complete>:
    80001ddc:	fe010113          	addi	sp,sp,-32
    80001de0:	00813823          	sd	s0,16(sp)
    80001de4:	00913423          	sd	s1,8(sp)
    80001de8:	00113c23          	sd	ra,24(sp)
    80001dec:	02010413          	addi	s0,sp,32
    80001df0:	00050493          	mv	s1,a0
    80001df4:	00000097          	auipc	ra,0x0
    80001df8:	9bc080e7          	jalr	-1604(ra) # 800017b0 <cpuid>
    80001dfc:	01813083          	ld	ra,24(sp)
    80001e00:	01013403          	ld	s0,16(sp)
    80001e04:	00d5179b          	slliw	a5,a0,0xd
    80001e08:	0c201737          	lui	a4,0xc201
    80001e0c:	00f707b3          	add	a5,a4,a5
    80001e10:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80001e14:	00813483          	ld	s1,8(sp)
    80001e18:	02010113          	addi	sp,sp,32
    80001e1c:	00008067          	ret

0000000080001e20 <consolewrite>:
    80001e20:	fb010113          	addi	sp,sp,-80
    80001e24:	04813023          	sd	s0,64(sp)
    80001e28:	04113423          	sd	ra,72(sp)
    80001e2c:	02913c23          	sd	s1,56(sp)
    80001e30:	03213823          	sd	s2,48(sp)
    80001e34:	03313423          	sd	s3,40(sp)
    80001e38:	03413023          	sd	s4,32(sp)
    80001e3c:	01513c23          	sd	s5,24(sp)
    80001e40:	05010413          	addi	s0,sp,80
    80001e44:	06c05c63          	blez	a2,80001ebc <consolewrite+0x9c>
    80001e48:	00060993          	mv	s3,a2
    80001e4c:	00050a13          	mv	s4,a0
    80001e50:	00058493          	mv	s1,a1
    80001e54:	00000913          	li	s2,0
    80001e58:	fff00a93          	li	s5,-1
    80001e5c:	01c0006f          	j	80001e78 <consolewrite+0x58>
    80001e60:	fbf44503          	lbu	a0,-65(s0)
    80001e64:	0019091b          	addiw	s2,s2,1
    80001e68:	00148493          	addi	s1,s1,1
    80001e6c:	00001097          	auipc	ra,0x1
    80001e70:	a9c080e7          	jalr	-1380(ra) # 80002908 <uartputc>
    80001e74:	03298063          	beq	s3,s2,80001e94 <consolewrite+0x74>
    80001e78:	00048613          	mv	a2,s1
    80001e7c:	00100693          	li	a3,1
    80001e80:	000a0593          	mv	a1,s4
    80001e84:	fbf40513          	addi	a0,s0,-65
    80001e88:	00000097          	auipc	ra,0x0
    80001e8c:	9e0080e7          	jalr	-1568(ra) # 80001868 <either_copyin>
    80001e90:	fd5518e3          	bne	a0,s5,80001e60 <consolewrite+0x40>
    80001e94:	04813083          	ld	ra,72(sp)
    80001e98:	04013403          	ld	s0,64(sp)
    80001e9c:	03813483          	ld	s1,56(sp)
    80001ea0:	02813983          	ld	s3,40(sp)
    80001ea4:	02013a03          	ld	s4,32(sp)
    80001ea8:	01813a83          	ld	s5,24(sp)
    80001eac:	00090513          	mv	a0,s2
    80001eb0:	03013903          	ld	s2,48(sp)
    80001eb4:	05010113          	addi	sp,sp,80
    80001eb8:	00008067          	ret
    80001ebc:	00000913          	li	s2,0
    80001ec0:	fd5ff06f          	j	80001e94 <consolewrite+0x74>

0000000080001ec4 <consoleread>:
    80001ec4:	f9010113          	addi	sp,sp,-112
    80001ec8:	06813023          	sd	s0,96(sp)
    80001ecc:	04913c23          	sd	s1,88(sp)
    80001ed0:	05213823          	sd	s2,80(sp)
    80001ed4:	05313423          	sd	s3,72(sp)
    80001ed8:	05413023          	sd	s4,64(sp)
    80001edc:	03513c23          	sd	s5,56(sp)
    80001ee0:	03613823          	sd	s6,48(sp)
    80001ee4:	03713423          	sd	s7,40(sp)
    80001ee8:	03813023          	sd	s8,32(sp)
    80001eec:	06113423          	sd	ra,104(sp)
    80001ef0:	01913c23          	sd	s9,24(sp)
    80001ef4:	07010413          	addi	s0,sp,112
    80001ef8:	00060b93          	mv	s7,a2
    80001efc:	00050913          	mv	s2,a0
    80001f00:	00058c13          	mv	s8,a1
    80001f04:	00060b1b          	sext.w	s6,a2
    80001f08:	00003497          	auipc	s1,0x3
    80001f0c:	48048493          	addi	s1,s1,1152 # 80005388 <cons>
    80001f10:	00400993          	li	s3,4
    80001f14:	fff00a13          	li	s4,-1
    80001f18:	00a00a93          	li	s5,10
    80001f1c:	05705e63          	blez	s7,80001f78 <consoleread+0xb4>
    80001f20:	09c4a703          	lw	a4,156(s1)
    80001f24:	0984a783          	lw	a5,152(s1)
    80001f28:	0007071b          	sext.w	a4,a4
    80001f2c:	08e78463          	beq	a5,a4,80001fb4 <consoleread+0xf0>
    80001f30:	07f7f713          	andi	a4,a5,127
    80001f34:	00e48733          	add	a4,s1,a4
    80001f38:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80001f3c:	0017869b          	addiw	a3,a5,1
    80001f40:	08d4ac23          	sw	a3,152(s1)
    80001f44:	00070c9b          	sext.w	s9,a4
    80001f48:	0b370663          	beq	a4,s3,80001ff4 <consoleread+0x130>
    80001f4c:	00100693          	li	a3,1
    80001f50:	f9f40613          	addi	a2,s0,-97
    80001f54:	000c0593          	mv	a1,s8
    80001f58:	00090513          	mv	a0,s2
    80001f5c:	f8e40fa3          	sb	a4,-97(s0)
    80001f60:	00000097          	auipc	ra,0x0
    80001f64:	8bc080e7          	jalr	-1860(ra) # 8000181c <either_copyout>
    80001f68:	01450863          	beq	a0,s4,80001f78 <consoleread+0xb4>
    80001f6c:	001c0c13          	addi	s8,s8,1
    80001f70:	fffb8b9b          	addiw	s7,s7,-1
    80001f74:	fb5c94e3          	bne	s9,s5,80001f1c <consoleread+0x58>
    80001f78:	000b851b          	sext.w	a0,s7
    80001f7c:	06813083          	ld	ra,104(sp)
    80001f80:	06013403          	ld	s0,96(sp)
    80001f84:	05813483          	ld	s1,88(sp)
    80001f88:	05013903          	ld	s2,80(sp)
    80001f8c:	04813983          	ld	s3,72(sp)
    80001f90:	04013a03          	ld	s4,64(sp)
    80001f94:	03813a83          	ld	s5,56(sp)
    80001f98:	02813b83          	ld	s7,40(sp)
    80001f9c:	02013c03          	ld	s8,32(sp)
    80001fa0:	01813c83          	ld	s9,24(sp)
    80001fa4:	40ab053b          	subw	a0,s6,a0
    80001fa8:	03013b03          	ld	s6,48(sp)
    80001fac:	07010113          	addi	sp,sp,112
    80001fb0:	00008067          	ret
    80001fb4:	00001097          	auipc	ra,0x1
    80001fb8:	1d8080e7          	jalr	472(ra) # 8000318c <push_on>
    80001fbc:	0984a703          	lw	a4,152(s1)
    80001fc0:	09c4a783          	lw	a5,156(s1)
    80001fc4:	0007879b          	sext.w	a5,a5
    80001fc8:	fef70ce3          	beq	a4,a5,80001fc0 <consoleread+0xfc>
    80001fcc:	00001097          	auipc	ra,0x1
    80001fd0:	234080e7          	jalr	564(ra) # 80003200 <pop_on>
    80001fd4:	0984a783          	lw	a5,152(s1)
    80001fd8:	07f7f713          	andi	a4,a5,127
    80001fdc:	00e48733          	add	a4,s1,a4
    80001fe0:	01874703          	lbu	a4,24(a4)
    80001fe4:	0017869b          	addiw	a3,a5,1
    80001fe8:	08d4ac23          	sw	a3,152(s1)
    80001fec:	00070c9b          	sext.w	s9,a4
    80001ff0:	f5371ee3          	bne	a4,s3,80001f4c <consoleread+0x88>
    80001ff4:	000b851b          	sext.w	a0,s7
    80001ff8:	f96bf2e3          	bgeu	s7,s6,80001f7c <consoleread+0xb8>
    80001ffc:	08f4ac23          	sw	a5,152(s1)
    80002000:	f7dff06f          	j	80001f7c <consoleread+0xb8>

0000000080002004 <consputc>:
    80002004:	10000793          	li	a5,256
    80002008:	00f50663          	beq	a0,a5,80002014 <consputc+0x10>
    8000200c:	00001317          	auipc	t1,0x1
    80002010:	9f430067          	jr	-1548(t1) # 80002a00 <uartputc_sync>
    80002014:	ff010113          	addi	sp,sp,-16
    80002018:	00113423          	sd	ra,8(sp)
    8000201c:	00813023          	sd	s0,0(sp)
    80002020:	01010413          	addi	s0,sp,16
    80002024:	00800513          	li	a0,8
    80002028:	00001097          	auipc	ra,0x1
    8000202c:	9d8080e7          	jalr	-1576(ra) # 80002a00 <uartputc_sync>
    80002030:	02000513          	li	a0,32
    80002034:	00001097          	auipc	ra,0x1
    80002038:	9cc080e7          	jalr	-1588(ra) # 80002a00 <uartputc_sync>
    8000203c:	00013403          	ld	s0,0(sp)
    80002040:	00813083          	ld	ra,8(sp)
    80002044:	00800513          	li	a0,8
    80002048:	01010113          	addi	sp,sp,16
    8000204c:	00001317          	auipc	t1,0x1
    80002050:	9b430067          	jr	-1612(t1) # 80002a00 <uartputc_sync>

0000000080002054 <consoleintr>:
    80002054:	fe010113          	addi	sp,sp,-32
    80002058:	00813823          	sd	s0,16(sp)
    8000205c:	00913423          	sd	s1,8(sp)
    80002060:	01213023          	sd	s2,0(sp)
    80002064:	00113c23          	sd	ra,24(sp)
    80002068:	02010413          	addi	s0,sp,32
    8000206c:	00003917          	auipc	s2,0x3
    80002070:	31c90913          	addi	s2,s2,796 # 80005388 <cons>
    80002074:	00050493          	mv	s1,a0
    80002078:	00090513          	mv	a0,s2
    8000207c:	00001097          	auipc	ra,0x1
    80002080:	e40080e7          	jalr	-448(ra) # 80002ebc <acquire>
    80002084:	02048c63          	beqz	s1,800020bc <consoleintr+0x68>
    80002088:	0a092783          	lw	a5,160(s2)
    8000208c:	09892703          	lw	a4,152(s2)
    80002090:	07f00693          	li	a3,127
    80002094:	40e7873b          	subw	a4,a5,a4
    80002098:	02e6e263          	bltu	a3,a4,800020bc <consoleintr+0x68>
    8000209c:	00d00713          	li	a4,13
    800020a0:	04e48063          	beq	s1,a4,800020e0 <consoleintr+0x8c>
    800020a4:	07f7f713          	andi	a4,a5,127
    800020a8:	00e90733          	add	a4,s2,a4
    800020ac:	0017879b          	addiw	a5,a5,1
    800020b0:	0af92023          	sw	a5,160(s2)
    800020b4:	00970c23          	sb	s1,24(a4)
    800020b8:	08f92e23          	sw	a5,156(s2)
    800020bc:	01013403          	ld	s0,16(sp)
    800020c0:	01813083          	ld	ra,24(sp)
    800020c4:	00813483          	ld	s1,8(sp)
    800020c8:	00013903          	ld	s2,0(sp)
    800020cc:	00003517          	auipc	a0,0x3
    800020d0:	2bc50513          	addi	a0,a0,700 # 80005388 <cons>
    800020d4:	02010113          	addi	sp,sp,32
    800020d8:	00001317          	auipc	t1,0x1
    800020dc:	eb030067          	jr	-336(t1) # 80002f88 <release>
    800020e0:	00a00493          	li	s1,10
    800020e4:	fc1ff06f          	j	800020a4 <consoleintr+0x50>

00000000800020e8 <consoleinit>:
    800020e8:	fe010113          	addi	sp,sp,-32
    800020ec:	00113c23          	sd	ra,24(sp)
    800020f0:	00813823          	sd	s0,16(sp)
    800020f4:	00913423          	sd	s1,8(sp)
    800020f8:	02010413          	addi	s0,sp,32
    800020fc:	00003497          	auipc	s1,0x3
    80002100:	28c48493          	addi	s1,s1,652 # 80005388 <cons>
    80002104:	00048513          	mv	a0,s1
    80002108:	00002597          	auipc	a1,0x2
    8000210c:	04058593          	addi	a1,a1,64 # 80004148 <CONSOLE_STATUS+0x138>
    80002110:	00001097          	auipc	ra,0x1
    80002114:	d88080e7          	jalr	-632(ra) # 80002e98 <initlock>
    80002118:	00000097          	auipc	ra,0x0
    8000211c:	7ac080e7          	jalr	1964(ra) # 800028c4 <uartinit>
    80002120:	01813083          	ld	ra,24(sp)
    80002124:	01013403          	ld	s0,16(sp)
    80002128:	00000797          	auipc	a5,0x0
    8000212c:	d9c78793          	addi	a5,a5,-612 # 80001ec4 <consoleread>
    80002130:	0af4bc23          	sd	a5,184(s1)
    80002134:	00000797          	auipc	a5,0x0
    80002138:	cec78793          	addi	a5,a5,-788 # 80001e20 <consolewrite>
    8000213c:	0cf4b023          	sd	a5,192(s1)
    80002140:	00813483          	ld	s1,8(sp)
    80002144:	02010113          	addi	sp,sp,32
    80002148:	00008067          	ret

000000008000214c <console_read>:
    8000214c:	ff010113          	addi	sp,sp,-16
    80002150:	00813423          	sd	s0,8(sp)
    80002154:	01010413          	addi	s0,sp,16
    80002158:	00813403          	ld	s0,8(sp)
    8000215c:	00003317          	auipc	t1,0x3
    80002160:	2e433303          	ld	t1,740(t1) # 80005440 <devsw+0x10>
    80002164:	01010113          	addi	sp,sp,16
    80002168:	00030067          	jr	t1

000000008000216c <console_write>:
    8000216c:	ff010113          	addi	sp,sp,-16
    80002170:	00813423          	sd	s0,8(sp)
    80002174:	01010413          	addi	s0,sp,16
    80002178:	00813403          	ld	s0,8(sp)
    8000217c:	00003317          	auipc	t1,0x3
    80002180:	2cc33303          	ld	t1,716(t1) # 80005448 <devsw+0x18>
    80002184:	01010113          	addi	sp,sp,16
    80002188:	00030067          	jr	t1

000000008000218c <panic>:
    8000218c:	fe010113          	addi	sp,sp,-32
    80002190:	00113c23          	sd	ra,24(sp)
    80002194:	00813823          	sd	s0,16(sp)
    80002198:	00913423          	sd	s1,8(sp)
    8000219c:	02010413          	addi	s0,sp,32
    800021a0:	00050493          	mv	s1,a0
    800021a4:	00002517          	auipc	a0,0x2
    800021a8:	fac50513          	addi	a0,a0,-84 # 80004150 <CONSOLE_STATUS+0x140>
    800021ac:	00003797          	auipc	a5,0x3
    800021b0:	3207ae23          	sw	zero,828(a5) # 800054e8 <pr+0x18>
    800021b4:	00000097          	auipc	ra,0x0
    800021b8:	034080e7          	jalr	52(ra) # 800021e8 <__printf>
    800021bc:	00048513          	mv	a0,s1
    800021c0:	00000097          	auipc	ra,0x0
    800021c4:	028080e7          	jalr	40(ra) # 800021e8 <__printf>
    800021c8:	00002517          	auipc	a0,0x2
    800021cc:	f6850513          	addi	a0,a0,-152 # 80004130 <CONSOLE_STATUS+0x120>
    800021d0:	00000097          	auipc	ra,0x0
    800021d4:	018080e7          	jalr	24(ra) # 800021e8 <__printf>
    800021d8:	00100793          	li	a5,1
    800021dc:	00002717          	auipc	a4,0x2
    800021e0:	0cf72223          	sw	a5,196(a4) # 800042a0 <panicked>
    800021e4:	0000006f          	j	800021e4 <panic+0x58>

00000000800021e8 <__printf>:
    800021e8:	f3010113          	addi	sp,sp,-208
    800021ec:	08813023          	sd	s0,128(sp)
    800021f0:	07313423          	sd	s3,104(sp)
    800021f4:	09010413          	addi	s0,sp,144
    800021f8:	05813023          	sd	s8,64(sp)
    800021fc:	08113423          	sd	ra,136(sp)
    80002200:	06913c23          	sd	s1,120(sp)
    80002204:	07213823          	sd	s2,112(sp)
    80002208:	07413023          	sd	s4,96(sp)
    8000220c:	05513c23          	sd	s5,88(sp)
    80002210:	05613823          	sd	s6,80(sp)
    80002214:	05713423          	sd	s7,72(sp)
    80002218:	03913c23          	sd	s9,56(sp)
    8000221c:	03a13823          	sd	s10,48(sp)
    80002220:	03b13423          	sd	s11,40(sp)
    80002224:	00003317          	auipc	t1,0x3
    80002228:	2ac30313          	addi	t1,t1,684 # 800054d0 <pr>
    8000222c:	01832c03          	lw	s8,24(t1)
    80002230:	00b43423          	sd	a1,8(s0)
    80002234:	00c43823          	sd	a2,16(s0)
    80002238:	00d43c23          	sd	a3,24(s0)
    8000223c:	02e43023          	sd	a4,32(s0)
    80002240:	02f43423          	sd	a5,40(s0)
    80002244:	03043823          	sd	a6,48(s0)
    80002248:	03143c23          	sd	a7,56(s0)
    8000224c:	00050993          	mv	s3,a0
    80002250:	4a0c1663          	bnez	s8,800026fc <__printf+0x514>
    80002254:	60098c63          	beqz	s3,8000286c <__printf+0x684>
    80002258:	0009c503          	lbu	a0,0(s3)
    8000225c:	00840793          	addi	a5,s0,8
    80002260:	f6f43c23          	sd	a5,-136(s0)
    80002264:	00000493          	li	s1,0
    80002268:	22050063          	beqz	a0,80002488 <__printf+0x2a0>
    8000226c:	00002a37          	lui	s4,0x2
    80002270:	00018ab7          	lui	s5,0x18
    80002274:	000f4b37          	lui	s6,0xf4
    80002278:	00989bb7          	lui	s7,0x989
    8000227c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80002280:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80002284:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80002288:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000228c:	00148c9b          	addiw	s9,s1,1
    80002290:	02500793          	li	a5,37
    80002294:	01998933          	add	s2,s3,s9
    80002298:	38f51263          	bne	a0,a5,8000261c <__printf+0x434>
    8000229c:	00094783          	lbu	a5,0(s2)
    800022a0:	00078c9b          	sext.w	s9,a5
    800022a4:	1e078263          	beqz	a5,80002488 <__printf+0x2a0>
    800022a8:	0024849b          	addiw	s1,s1,2
    800022ac:	07000713          	li	a4,112
    800022b0:	00998933          	add	s2,s3,s1
    800022b4:	38e78a63          	beq	a5,a4,80002648 <__printf+0x460>
    800022b8:	20f76863          	bltu	a4,a5,800024c8 <__printf+0x2e0>
    800022bc:	42a78863          	beq	a5,a0,800026ec <__printf+0x504>
    800022c0:	06400713          	li	a4,100
    800022c4:	40e79663          	bne	a5,a4,800026d0 <__printf+0x4e8>
    800022c8:	f7843783          	ld	a5,-136(s0)
    800022cc:	0007a603          	lw	a2,0(a5)
    800022d0:	00878793          	addi	a5,a5,8
    800022d4:	f6f43c23          	sd	a5,-136(s0)
    800022d8:	42064a63          	bltz	a2,8000270c <__printf+0x524>
    800022dc:	00a00713          	li	a4,10
    800022e0:	02e677bb          	remuw	a5,a2,a4
    800022e4:	00002d97          	auipc	s11,0x2
    800022e8:	e94d8d93          	addi	s11,s11,-364 # 80004178 <digits>
    800022ec:	00900593          	li	a1,9
    800022f0:	0006051b          	sext.w	a0,a2
    800022f4:	00000c93          	li	s9,0
    800022f8:	02079793          	slli	a5,a5,0x20
    800022fc:	0207d793          	srli	a5,a5,0x20
    80002300:	00fd87b3          	add	a5,s11,a5
    80002304:	0007c783          	lbu	a5,0(a5)
    80002308:	02e656bb          	divuw	a3,a2,a4
    8000230c:	f8f40023          	sb	a5,-128(s0)
    80002310:	14c5d863          	bge	a1,a2,80002460 <__printf+0x278>
    80002314:	06300593          	li	a1,99
    80002318:	00100c93          	li	s9,1
    8000231c:	02e6f7bb          	remuw	a5,a3,a4
    80002320:	02079793          	slli	a5,a5,0x20
    80002324:	0207d793          	srli	a5,a5,0x20
    80002328:	00fd87b3          	add	a5,s11,a5
    8000232c:	0007c783          	lbu	a5,0(a5)
    80002330:	02e6d73b          	divuw	a4,a3,a4
    80002334:	f8f400a3          	sb	a5,-127(s0)
    80002338:	12a5f463          	bgeu	a1,a0,80002460 <__printf+0x278>
    8000233c:	00a00693          	li	a3,10
    80002340:	00900593          	li	a1,9
    80002344:	02d777bb          	remuw	a5,a4,a3
    80002348:	02079793          	slli	a5,a5,0x20
    8000234c:	0207d793          	srli	a5,a5,0x20
    80002350:	00fd87b3          	add	a5,s11,a5
    80002354:	0007c503          	lbu	a0,0(a5)
    80002358:	02d757bb          	divuw	a5,a4,a3
    8000235c:	f8a40123          	sb	a0,-126(s0)
    80002360:	48e5f263          	bgeu	a1,a4,800027e4 <__printf+0x5fc>
    80002364:	06300513          	li	a0,99
    80002368:	02d7f5bb          	remuw	a1,a5,a3
    8000236c:	02059593          	slli	a1,a1,0x20
    80002370:	0205d593          	srli	a1,a1,0x20
    80002374:	00bd85b3          	add	a1,s11,a1
    80002378:	0005c583          	lbu	a1,0(a1)
    8000237c:	02d7d7bb          	divuw	a5,a5,a3
    80002380:	f8b401a3          	sb	a1,-125(s0)
    80002384:	48e57263          	bgeu	a0,a4,80002808 <__printf+0x620>
    80002388:	3e700513          	li	a0,999
    8000238c:	02d7f5bb          	remuw	a1,a5,a3
    80002390:	02059593          	slli	a1,a1,0x20
    80002394:	0205d593          	srli	a1,a1,0x20
    80002398:	00bd85b3          	add	a1,s11,a1
    8000239c:	0005c583          	lbu	a1,0(a1)
    800023a0:	02d7d7bb          	divuw	a5,a5,a3
    800023a4:	f8b40223          	sb	a1,-124(s0)
    800023a8:	46e57663          	bgeu	a0,a4,80002814 <__printf+0x62c>
    800023ac:	02d7f5bb          	remuw	a1,a5,a3
    800023b0:	02059593          	slli	a1,a1,0x20
    800023b4:	0205d593          	srli	a1,a1,0x20
    800023b8:	00bd85b3          	add	a1,s11,a1
    800023bc:	0005c583          	lbu	a1,0(a1)
    800023c0:	02d7d7bb          	divuw	a5,a5,a3
    800023c4:	f8b402a3          	sb	a1,-123(s0)
    800023c8:	46ea7863          	bgeu	s4,a4,80002838 <__printf+0x650>
    800023cc:	02d7f5bb          	remuw	a1,a5,a3
    800023d0:	02059593          	slli	a1,a1,0x20
    800023d4:	0205d593          	srli	a1,a1,0x20
    800023d8:	00bd85b3          	add	a1,s11,a1
    800023dc:	0005c583          	lbu	a1,0(a1)
    800023e0:	02d7d7bb          	divuw	a5,a5,a3
    800023e4:	f8b40323          	sb	a1,-122(s0)
    800023e8:	3eeaf863          	bgeu	s5,a4,800027d8 <__printf+0x5f0>
    800023ec:	02d7f5bb          	remuw	a1,a5,a3
    800023f0:	02059593          	slli	a1,a1,0x20
    800023f4:	0205d593          	srli	a1,a1,0x20
    800023f8:	00bd85b3          	add	a1,s11,a1
    800023fc:	0005c583          	lbu	a1,0(a1)
    80002400:	02d7d7bb          	divuw	a5,a5,a3
    80002404:	f8b403a3          	sb	a1,-121(s0)
    80002408:	42eb7e63          	bgeu	s6,a4,80002844 <__printf+0x65c>
    8000240c:	02d7f5bb          	remuw	a1,a5,a3
    80002410:	02059593          	slli	a1,a1,0x20
    80002414:	0205d593          	srli	a1,a1,0x20
    80002418:	00bd85b3          	add	a1,s11,a1
    8000241c:	0005c583          	lbu	a1,0(a1)
    80002420:	02d7d7bb          	divuw	a5,a5,a3
    80002424:	f8b40423          	sb	a1,-120(s0)
    80002428:	42ebfc63          	bgeu	s7,a4,80002860 <__printf+0x678>
    8000242c:	02079793          	slli	a5,a5,0x20
    80002430:	0207d793          	srli	a5,a5,0x20
    80002434:	00fd8db3          	add	s11,s11,a5
    80002438:	000dc703          	lbu	a4,0(s11)
    8000243c:	00a00793          	li	a5,10
    80002440:	00900c93          	li	s9,9
    80002444:	f8e404a3          	sb	a4,-119(s0)
    80002448:	00065c63          	bgez	a2,80002460 <__printf+0x278>
    8000244c:	f9040713          	addi	a4,s0,-112
    80002450:	00f70733          	add	a4,a4,a5
    80002454:	02d00693          	li	a3,45
    80002458:	fed70823          	sb	a3,-16(a4)
    8000245c:	00078c93          	mv	s9,a5
    80002460:	f8040793          	addi	a5,s0,-128
    80002464:	01978cb3          	add	s9,a5,s9
    80002468:	f7f40d13          	addi	s10,s0,-129
    8000246c:	000cc503          	lbu	a0,0(s9)
    80002470:	fffc8c93          	addi	s9,s9,-1
    80002474:	00000097          	auipc	ra,0x0
    80002478:	b90080e7          	jalr	-1136(ra) # 80002004 <consputc>
    8000247c:	ffac98e3          	bne	s9,s10,8000246c <__printf+0x284>
    80002480:	00094503          	lbu	a0,0(s2)
    80002484:	e00514e3          	bnez	a0,8000228c <__printf+0xa4>
    80002488:	1a0c1663          	bnez	s8,80002634 <__printf+0x44c>
    8000248c:	08813083          	ld	ra,136(sp)
    80002490:	08013403          	ld	s0,128(sp)
    80002494:	07813483          	ld	s1,120(sp)
    80002498:	07013903          	ld	s2,112(sp)
    8000249c:	06813983          	ld	s3,104(sp)
    800024a0:	06013a03          	ld	s4,96(sp)
    800024a4:	05813a83          	ld	s5,88(sp)
    800024a8:	05013b03          	ld	s6,80(sp)
    800024ac:	04813b83          	ld	s7,72(sp)
    800024b0:	04013c03          	ld	s8,64(sp)
    800024b4:	03813c83          	ld	s9,56(sp)
    800024b8:	03013d03          	ld	s10,48(sp)
    800024bc:	02813d83          	ld	s11,40(sp)
    800024c0:	0d010113          	addi	sp,sp,208
    800024c4:	00008067          	ret
    800024c8:	07300713          	li	a4,115
    800024cc:	1ce78a63          	beq	a5,a4,800026a0 <__printf+0x4b8>
    800024d0:	07800713          	li	a4,120
    800024d4:	1ee79e63          	bne	a5,a4,800026d0 <__printf+0x4e8>
    800024d8:	f7843783          	ld	a5,-136(s0)
    800024dc:	0007a703          	lw	a4,0(a5)
    800024e0:	00878793          	addi	a5,a5,8
    800024e4:	f6f43c23          	sd	a5,-136(s0)
    800024e8:	28074263          	bltz	a4,8000276c <__printf+0x584>
    800024ec:	00002d97          	auipc	s11,0x2
    800024f0:	c8cd8d93          	addi	s11,s11,-884 # 80004178 <digits>
    800024f4:	00f77793          	andi	a5,a4,15
    800024f8:	00fd87b3          	add	a5,s11,a5
    800024fc:	0007c683          	lbu	a3,0(a5)
    80002500:	00f00613          	li	a2,15
    80002504:	0007079b          	sext.w	a5,a4
    80002508:	f8d40023          	sb	a3,-128(s0)
    8000250c:	0047559b          	srliw	a1,a4,0x4
    80002510:	0047569b          	srliw	a3,a4,0x4
    80002514:	00000c93          	li	s9,0
    80002518:	0ee65063          	bge	a2,a4,800025f8 <__printf+0x410>
    8000251c:	00f6f693          	andi	a3,a3,15
    80002520:	00dd86b3          	add	a3,s11,a3
    80002524:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80002528:	0087d79b          	srliw	a5,a5,0x8
    8000252c:	00100c93          	li	s9,1
    80002530:	f8d400a3          	sb	a3,-127(s0)
    80002534:	0cb67263          	bgeu	a2,a1,800025f8 <__printf+0x410>
    80002538:	00f7f693          	andi	a3,a5,15
    8000253c:	00dd86b3          	add	a3,s11,a3
    80002540:	0006c583          	lbu	a1,0(a3)
    80002544:	00f00613          	li	a2,15
    80002548:	0047d69b          	srliw	a3,a5,0x4
    8000254c:	f8b40123          	sb	a1,-126(s0)
    80002550:	0047d593          	srli	a1,a5,0x4
    80002554:	28f67e63          	bgeu	a2,a5,800027f0 <__printf+0x608>
    80002558:	00f6f693          	andi	a3,a3,15
    8000255c:	00dd86b3          	add	a3,s11,a3
    80002560:	0006c503          	lbu	a0,0(a3)
    80002564:	0087d813          	srli	a6,a5,0x8
    80002568:	0087d69b          	srliw	a3,a5,0x8
    8000256c:	f8a401a3          	sb	a0,-125(s0)
    80002570:	28b67663          	bgeu	a2,a1,800027fc <__printf+0x614>
    80002574:	00f6f693          	andi	a3,a3,15
    80002578:	00dd86b3          	add	a3,s11,a3
    8000257c:	0006c583          	lbu	a1,0(a3)
    80002580:	00c7d513          	srli	a0,a5,0xc
    80002584:	00c7d69b          	srliw	a3,a5,0xc
    80002588:	f8b40223          	sb	a1,-124(s0)
    8000258c:	29067a63          	bgeu	a2,a6,80002820 <__printf+0x638>
    80002590:	00f6f693          	andi	a3,a3,15
    80002594:	00dd86b3          	add	a3,s11,a3
    80002598:	0006c583          	lbu	a1,0(a3)
    8000259c:	0107d813          	srli	a6,a5,0x10
    800025a0:	0107d69b          	srliw	a3,a5,0x10
    800025a4:	f8b402a3          	sb	a1,-123(s0)
    800025a8:	28a67263          	bgeu	a2,a0,8000282c <__printf+0x644>
    800025ac:	00f6f693          	andi	a3,a3,15
    800025b0:	00dd86b3          	add	a3,s11,a3
    800025b4:	0006c683          	lbu	a3,0(a3)
    800025b8:	0147d79b          	srliw	a5,a5,0x14
    800025bc:	f8d40323          	sb	a3,-122(s0)
    800025c0:	21067663          	bgeu	a2,a6,800027cc <__printf+0x5e4>
    800025c4:	02079793          	slli	a5,a5,0x20
    800025c8:	0207d793          	srli	a5,a5,0x20
    800025cc:	00fd8db3          	add	s11,s11,a5
    800025d0:	000dc683          	lbu	a3,0(s11)
    800025d4:	00800793          	li	a5,8
    800025d8:	00700c93          	li	s9,7
    800025dc:	f8d403a3          	sb	a3,-121(s0)
    800025e0:	00075c63          	bgez	a4,800025f8 <__printf+0x410>
    800025e4:	f9040713          	addi	a4,s0,-112
    800025e8:	00f70733          	add	a4,a4,a5
    800025ec:	02d00693          	li	a3,45
    800025f0:	fed70823          	sb	a3,-16(a4)
    800025f4:	00078c93          	mv	s9,a5
    800025f8:	f8040793          	addi	a5,s0,-128
    800025fc:	01978cb3          	add	s9,a5,s9
    80002600:	f7f40d13          	addi	s10,s0,-129
    80002604:	000cc503          	lbu	a0,0(s9)
    80002608:	fffc8c93          	addi	s9,s9,-1
    8000260c:	00000097          	auipc	ra,0x0
    80002610:	9f8080e7          	jalr	-1544(ra) # 80002004 <consputc>
    80002614:	ff9d18e3          	bne	s10,s9,80002604 <__printf+0x41c>
    80002618:	0100006f          	j	80002628 <__printf+0x440>
    8000261c:	00000097          	auipc	ra,0x0
    80002620:	9e8080e7          	jalr	-1560(ra) # 80002004 <consputc>
    80002624:	000c8493          	mv	s1,s9
    80002628:	00094503          	lbu	a0,0(s2)
    8000262c:	c60510e3          	bnez	a0,8000228c <__printf+0xa4>
    80002630:	e40c0ee3          	beqz	s8,8000248c <__printf+0x2a4>
    80002634:	00003517          	auipc	a0,0x3
    80002638:	e9c50513          	addi	a0,a0,-356 # 800054d0 <pr>
    8000263c:	00001097          	auipc	ra,0x1
    80002640:	94c080e7          	jalr	-1716(ra) # 80002f88 <release>
    80002644:	e49ff06f          	j	8000248c <__printf+0x2a4>
    80002648:	f7843783          	ld	a5,-136(s0)
    8000264c:	03000513          	li	a0,48
    80002650:	01000d13          	li	s10,16
    80002654:	00878713          	addi	a4,a5,8
    80002658:	0007bc83          	ld	s9,0(a5)
    8000265c:	f6e43c23          	sd	a4,-136(s0)
    80002660:	00000097          	auipc	ra,0x0
    80002664:	9a4080e7          	jalr	-1628(ra) # 80002004 <consputc>
    80002668:	07800513          	li	a0,120
    8000266c:	00000097          	auipc	ra,0x0
    80002670:	998080e7          	jalr	-1640(ra) # 80002004 <consputc>
    80002674:	00002d97          	auipc	s11,0x2
    80002678:	b04d8d93          	addi	s11,s11,-1276 # 80004178 <digits>
    8000267c:	03ccd793          	srli	a5,s9,0x3c
    80002680:	00fd87b3          	add	a5,s11,a5
    80002684:	0007c503          	lbu	a0,0(a5)
    80002688:	fffd0d1b          	addiw	s10,s10,-1
    8000268c:	004c9c93          	slli	s9,s9,0x4
    80002690:	00000097          	auipc	ra,0x0
    80002694:	974080e7          	jalr	-1676(ra) # 80002004 <consputc>
    80002698:	fe0d12e3          	bnez	s10,8000267c <__printf+0x494>
    8000269c:	f8dff06f          	j	80002628 <__printf+0x440>
    800026a0:	f7843783          	ld	a5,-136(s0)
    800026a4:	0007bc83          	ld	s9,0(a5)
    800026a8:	00878793          	addi	a5,a5,8
    800026ac:	f6f43c23          	sd	a5,-136(s0)
    800026b0:	000c9a63          	bnez	s9,800026c4 <__printf+0x4dc>
    800026b4:	1080006f          	j	800027bc <__printf+0x5d4>
    800026b8:	001c8c93          	addi	s9,s9,1
    800026bc:	00000097          	auipc	ra,0x0
    800026c0:	948080e7          	jalr	-1720(ra) # 80002004 <consputc>
    800026c4:	000cc503          	lbu	a0,0(s9)
    800026c8:	fe0518e3          	bnez	a0,800026b8 <__printf+0x4d0>
    800026cc:	f5dff06f          	j	80002628 <__printf+0x440>
    800026d0:	02500513          	li	a0,37
    800026d4:	00000097          	auipc	ra,0x0
    800026d8:	930080e7          	jalr	-1744(ra) # 80002004 <consputc>
    800026dc:	000c8513          	mv	a0,s9
    800026e0:	00000097          	auipc	ra,0x0
    800026e4:	924080e7          	jalr	-1756(ra) # 80002004 <consputc>
    800026e8:	f41ff06f          	j	80002628 <__printf+0x440>
    800026ec:	02500513          	li	a0,37
    800026f0:	00000097          	auipc	ra,0x0
    800026f4:	914080e7          	jalr	-1772(ra) # 80002004 <consputc>
    800026f8:	f31ff06f          	j	80002628 <__printf+0x440>
    800026fc:	00030513          	mv	a0,t1
    80002700:	00000097          	auipc	ra,0x0
    80002704:	7bc080e7          	jalr	1980(ra) # 80002ebc <acquire>
    80002708:	b4dff06f          	j	80002254 <__printf+0x6c>
    8000270c:	40c0053b          	negw	a0,a2
    80002710:	00a00713          	li	a4,10
    80002714:	02e576bb          	remuw	a3,a0,a4
    80002718:	00002d97          	auipc	s11,0x2
    8000271c:	a60d8d93          	addi	s11,s11,-1440 # 80004178 <digits>
    80002720:	ff700593          	li	a1,-9
    80002724:	02069693          	slli	a3,a3,0x20
    80002728:	0206d693          	srli	a3,a3,0x20
    8000272c:	00dd86b3          	add	a3,s11,a3
    80002730:	0006c683          	lbu	a3,0(a3)
    80002734:	02e557bb          	divuw	a5,a0,a4
    80002738:	f8d40023          	sb	a3,-128(s0)
    8000273c:	10b65e63          	bge	a2,a1,80002858 <__printf+0x670>
    80002740:	06300593          	li	a1,99
    80002744:	02e7f6bb          	remuw	a3,a5,a4
    80002748:	02069693          	slli	a3,a3,0x20
    8000274c:	0206d693          	srli	a3,a3,0x20
    80002750:	00dd86b3          	add	a3,s11,a3
    80002754:	0006c683          	lbu	a3,0(a3)
    80002758:	02e7d73b          	divuw	a4,a5,a4
    8000275c:	00200793          	li	a5,2
    80002760:	f8d400a3          	sb	a3,-127(s0)
    80002764:	bca5ece3          	bltu	a1,a0,8000233c <__printf+0x154>
    80002768:	ce5ff06f          	j	8000244c <__printf+0x264>
    8000276c:	40e007bb          	negw	a5,a4
    80002770:	00002d97          	auipc	s11,0x2
    80002774:	a08d8d93          	addi	s11,s11,-1528 # 80004178 <digits>
    80002778:	00f7f693          	andi	a3,a5,15
    8000277c:	00dd86b3          	add	a3,s11,a3
    80002780:	0006c583          	lbu	a1,0(a3)
    80002784:	ff100613          	li	a2,-15
    80002788:	0047d69b          	srliw	a3,a5,0x4
    8000278c:	f8b40023          	sb	a1,-128(s0)
    80002790:	0047d59b          	srliw	a1,a5,0x4
    80002794:	0ac75e63          	bge	a4,a2,80002850 <__printf+0x668>
    80002798:	00f6f693          	andi	a3,a3,15
    8000279c:	00dd86b3          	add	a3,s11,a3
    800027a0:	0006c603          	lbu	a2,0(a3)
    800027a4:	00f00693          	li	a3,15
    800027a8:	0087d79b          	srliw	a5,a5,0x8
    800027ac:	f8c400a3          	sb	a2,-127(s0)
    800027b0:	d8b6e4e3          	bltu	a3,a1,80002538 <__printf+0x350>
    800027b4:	00200793          	li	a5,2
    800027b8:	e2dff06f          	j	800025e4 <__printf+0x3fc>
    800027bc:	00002c97          	auipc	s9,0x2
    800027c0:	99cc8c93          	addi	s9,s9,-1636 # 80004158 <CONSOLE_STATUS+0x148>
    800027c4:	02800513          	li	a0,40
    800027c8:	ef1ff06f          	j	800026b8 <__printf+0x4d0>
    800027cc:	00700793          	li	a5,7
    800027d0:	00600c93          	li	s9,6
    800027d4:	e0dff06f          	j	800025e0 <__printf+0x3f8>
    800027d8:	00700793          	li	a5,7
    800027dc:	00600c93          	li	s9,6
    800027e0:	c69ff06f          	j	80002448 <__printf+0x260>
    800027e4:	00300793          	li	a5,3
    800027e8:	00200c93          	li	s9,2
    800027ec:	c5dff06f          	j	80002448 <__printf+0x260>
    800027f0:	00300793          	li	a5,3
    800027f4:	00200c93          	li	s9,2
    800027f8:	de9ff06f          	j	800025e0 <__printf+0x3f8>
    800027fc:	00400793          	li	a5,4
    80002800:	00300c93          	li	s9,3
    80002804:	dddff06f          	j	800025e0 <__printf+0x3f8>
    80002808:	00400793          	li	a5,4
    8000280c:	00300c93          	li	s9,3
    80002810:	c39ff06f          	j	80002448 <__printf+0x260>
    80002814:	00500793          	li	a5,5
    80002818:	00400c93          	li	s9,4
    8000281c:	c2dff06f          	j	80002448 <__printf+0x260>
    80002820:	00500793          	li	a5,5
    80002824:	00400c93          	li	s9,4
    80002828:	db9ff06f          	j	800025e0 <__printf+0x3f8>
    8000282c:	00600793          	li	a5,6
    80002830:	00500c93          	li	s9,5
    80002834:	dadff06f          	j	800025e0 <__printf+0x3f8>
    80002838:	00600793          	li	a5,6
    8000283c:	00500c93          	li	s9,5
    80002840:	c09ff06f          	j	80002448 <__printf+0x260>
    80002844:	00800793          	li	a5,8
    80002848:	00700c93          	li	s9,7
    8000284c:	bfdff06f          	j	80002448 <__printf+0x260>
    80002850:	00100793          	li	a5,1
    80002854:	d91ff06f          	j	800025e4 <__printf+0x3fc>
    80002858:	00100793          	li	a5,1
    8000285c:	bf1ff06f          	j	8000244c <__printf+0x264>
    80002860:	00900793          	li	a5,9
    80002864:	00800c93          	li	s9,8
    80002868:	be1ff06f          	j	80002448 <__printf+0x260>
    8000286c:	00002517          	auipc	a0,0x2
    80002870:	8f450513          	addi	a0,a0,-1804 # 80004160 <CONSOLE_STATUS+0x150>
    80002874:	00000097          	auipc	ra,0x0
    80002878:	918080e7          	jalr	-1768(ra) # 8000218c <panic>

000000008000287c <printfinit>:
    8000287c:	fe010113          	addi	sp,sp,-32
    80002880:	00813823          	sd	s0,16(sp)
    80002884:	00913423          	sd	s1,8(sp)
    80002888:	00113c23          	sd	ra,24(sp)
    8000288c:	02010413          	addi	s0,sp,32
    80002890:	00003497          	auipc	s1,0x3
    80002894:	c4048493          	addi	s1,s1,-960 # 800054d0 <pr>
    80002898:	00048513          	mv	a0,s1
    8000289c:	00002597          	auipc	a1,0x2
    800028a0:	8d458593          	addi	a1,a1,-1836 # 80004170 <CONSOLE_STATUS+0x160>
    800028a4:	00000097          	auipc	ra,0x0
    800028a8:	5f4080e7          	jalr	1524(ra) # 80002e98 <initlock>
    800028ac:	01813083          	ld	ra,24(sp)
    800028b0:	01013403          	ld	s0,16(sp)
    800028b4:	0004ac23          	sw	zero,24(s1)
    800028b8:	00813483          	ld	s1,8(sp)
    800028bc:	02010113          	addi	sp,sp,32
    800028c0:	00008067          	ret

00000000800028c4 <uartinit>:
    800028c4:	ff010113          	addi	sp,sp,-16
    800028c8:	00813423          	sd	s0,8(sp)
    800028cc:	01010413          	addi	s0,sp,16
    800028d0:	100007b7          	lui	a5,0x10000
    800028d4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    800028d8:	f8000713          	li	a4,-128
    800028dc:	00e781a3          	sb	a4,3(a5)
    800028e0:	00300713          	li	a4,3
    800028e4:	00e78023          	sb	a4,0(a5)
    800028e8:	000780a3          	sb	zero,1(a5)
    800028ec:	00e781a3          	sb	a4,3(a5)
    800028f0:	00700693          	li	a3,7
    800028f4:	00d78123          	sb	a3,2(a5)
    800028f8:	00e780a3          	sb	a4,1(a5)
    800028fc:	00813403          	ld	s0,8(sp)
    80002900:	01010113          	addi	sp,sp,16
    80002904:	00008067          	ret

0000000080002908 <uartputc>:
    80002908:	00002797          	auipc	a5,0x2
    8000290c:	9987a783          	lw	a5,-1640(a5) # 800042a0 <panicked>
    80002910:	00078463          	beqz	a5,80002918 <uartputc+0x10>
    80002914:	0000006f          	j	80002914 <uartputc+0xc>
    80002918:	fd010113          	addi	sp,sp,-48
    8000291c:	02813023          	sd	s0,32(sp)
    80002920:	00913c23          	sd	s1,24(sp)
    80002924:	01213823          	sd	s2,16(sp)
    80002928:	01313423          	sd	s3,8(sp)
    8000292c:	02113423          	sd	ra,40(sp)
    80002930:	03010413          	addi	s0,sp,48
    80002934:	00002917          	auipc	s2,0x2
    80002938:	97490913          	addi	s2,s2,-1676 # 800042a8 <uart_tx_r>
    8000293c:	00093783          	ld	a5,0(s2)
    80002940:	00002497          	auipc	s1,0x2
    80002944:	97048493          	addi	s1,s1,-1680 # 800042b0 <uart_tx_w>
    80002948:	0004b703          	ld	a4,0(s1)
    8000294c:	02078693          	addi	a3,a5,32
    80002950:	00050993          	mv	s3,a0
    80002954:	02e69c63          	bne	a3,a4,8000298c <uartputc+0x84>
    80002958:	00001097          	auipc	ra,0x1
    8000295c:	834080e7          	jalr	-1996(ra) # 8000318c <push_on>
    80002960:	00093783          	ld	a5,0(s2)
    80002964:	0004b703          	ld	a4,0(s1)
    80002968:	02078793          	addi	a5,a5,32
    8000296c:	00e79463          	bne	a5,a4,80002974 <uartputc+0x6c>
    80002970:	0000006f          	j	80002970 <uartputc+0x68>
    80002974:	00001097          	auipc	ra,0x1
    80002978:	88c080e7          	jalr	-1908(ra) # 80003200 <pop_on>
    8000297c:	00093783          	ld	a5,0(s2)
    80002980:	0004b703          	ld	a4,0(s1)
    80002984:	02078693          	addi	a3,a5,32
    80002988:	fce688e3          	beq	a3,a4,80002958 <uartputc+0x50>
    8000298c:	01f77693          	andi	a3,a4,31
    80002990:	00003597          	auipc	a1,0x3
    80002994:	b6058593          	addi	a1,a1,-1184 # 800054f0 <uart_tx_buf>
    80002998:	00d586b3          	add	a3,a1,a3
    8000299c:	00170713          	addi	a4,a4,1
    800029a0:	01368023          	sb	s3,0(a3)
    800029a4:	00e4b023          	sd	a4,0(s1)
    800029a8:	10000637          	lui	a2,0x10000
    800029ac:	02f71063          	bne	a4,a5,800029cc <uartputc+0xc4>
    800029b0:	0340006f          	j	800029e4 <uartputc+0xdc>
    800029b4:	00074703          	lbu	a4,0(a4)
    800029b8:	00f93023          	sd	a5,0(s2)
    800029bc:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    800029c0:	00093783          	ld	a5,0(s2)
    800029c4:	0004b703          	ld	a4,0(s1)
    800029c8:	00f70e63          	beq	a4,a5,800029e4 <uartputc+0xdc>
    800029cc:	00564683          	lbu	a3,5(a2)
    800029d0:	01f7f713          	andi	a4,a5,31
    800029d4:	00e58733          	add	a4,a1,a4
    800029d8:	0206f693          	andi	a3,a3,32
    800029dc:	00178793          	addi	a5,a5,1
    800029e0:	fc069ae3          	bnez	a3,800029b4 <uartputc+0xac>
    800029e4:	02813083          	ld	ra,40(sp)
    800029e8:	02013403          	ld	s0,32(sp)
    800029ec:	01813483          	ld	s1,24(sp)
    800029f0:	01013903          	ld	s2,16(sp)
    800029f4:	00813983          	ld	s3,8(sp)
    800029f8:	03010113          	addi	sp,sp,48
    800029fc:	00008067          	ret

0000000080002a00 <uartputc_sync>:
    80002a00:	ff010113          	addi	sp,sp,-16
    80002a04:	00813423          	sd	s0,8(sp)
    80002a08:	01010413          	addi	s0,sp,16
    80002a0c:	00002717          	auipc	a4,0x2
    80002a10:	89472703          	lw	a4,-1900(a4) # 800042a0 <panicked>
    80002a14:	02071663          	bnez	a4,80002a40 <uartputc_sync+0x40>
    80002a18:	00050793          	mv	a5,a0
    80002a1c:	100006b7          	lui	a3,0x10000
    80002a20:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80002a24:	02077713          	andi	a4,a4,32
    80002a28:	fe070ce3          	beqz	a4,80002a20 <uartputc_sync+0x20>
    80002a2c:	0ff7f793          	andi	a5,a5,255
    80002a30:	00f68023          	sb	a5,0(a3)
    80002a34:	00813403          	ld	s0,8(sp)
    80002a38:	01010113          	addi	sp,sp,16
    80002a3c:	00008067          	ret
    80002a40:	0000006f          	j	80002a40 <uartputc_sync+0x40>

0000000080002a44 <uartstart>:
    80002a44:	ff010113          	addi	sp,sp,-16
    80002a48:	00813423          	sd	s0,8(sp)
    80002a4c:	01010413          	addi	s0,sp,16
    80002a50:	00002617          	auipc	a2,0x2
    80002a54:	85860613          	addi	a2,a2,-1960 # 800042a8 <uart_tx_r>
    80002a58:	00002517          	auipc	a0,0x2
    80002a5c:	85850513          	addi	a0,a0,-1960 # 800042b0 <uart_tx_w>
    80002a60:	00063783          	ld	a5,0(a2)
    80002a64:	00053703          	ld	a4,0(a0)
    80002a68:	04f70263          	beq	a4,a5,80002aac <uartstart+0x68>
    80002a6c:	100005b7          	lui	a1,0x10000
    80002a70:	00003817          	auipc	a6,0x3
    80002a74:	a8080813          	addi	a6,a6,-1408 # 800054f0 <uart_tx_buf>
    80002a78:	01c0006f          	j	80002a94 <uartstart+0x50>
    80002a7c:	0006c703          	lbu	a4,0(a3)
    80002a80:	00f63023          	sd	a5,0(a2)
    80002a84:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002a88:	00063783          	ld	a5,0(a2)
    80002a8c:	00053703          	ld	a4,0(a0)
    80002a90:	00f70e63          	beq	a4,a5,80002aac <uartstart+0x68>
    80002a94:	01f7f713          	andi	a4,a5,31
    80002a98:	00e806b3          	add	a3,a6,a4
    80002a9c:	0055c703          	lbu	a4,5(a1)
    80002aa0:	00178793          	addi	a5,a5,1
    80002aa4:	02077713          	andi	a4,a4,32
    80002aa8:	fc071ae3          	bnez	a4,80002a7c <uartstart+0x38>
    80002aac:	00813403          	ld	s0,8(sp)
    80002ab0:	01010113          	addi	sp,sp,16
    80002ab4:	00008067          	ret

0000000080002ab8 <uartgetc>:
    80002ab8:	ff010113          	addi	sp,sp,-16
    80002abc:	00813423          	sd	s0,8(sp)
    80002ac0:	01010413          	addi	s0,sp,16
    80002ac4:	10000737          	lui	a4,0x10000
    80002ac8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80002acc:	0017f793          	andi	a5,a5,1
    80002ad0:	00078c63          	beqz	a5,80002ae8 <uartgetc+0x30>
    80002ad4:	00074503          	lbu	a0,0(a4)
    80002ad8:	0ff57513          	andi	a0,a0,255
    80002adc:	00813403          	ld	s0,8(sp)
    80002ae0:	01010113          	addi	sp,sp,16
    80002ae4:	00008067          	ret
    80002ae8:	fff00513          	li	a0,-1
    80002aec:	ff1ff06f          	j	80002adc <uartgetc+0x24>

0000000080002af0 <uartintr>:
    80002af0:	100007b7          	lui	a5,0x10000
    80002af4:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80002af8:	0017f793          	andi	a5,a5,1
    80002afc:	0a078463          	beqz	a5,80002ba4 <uartintr+0xb4>
    80002b00:	fe010113          	addi	sp,sp,-32
    80002b04:	00813823          	sd	s0,16(sp)
    80002b08:	00913423          	sd	s1,8(sp)
    80002b0c:	00113c23          	sd	ra,24(sp)
    80002b10:	02010413          	addi	s0,sp,32
    80002b14:	100004b7          	lui	s1,0x10000
    80002b18:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80002b1c:	0ff57513          	andi	a0,a0,255
    80002b20:	fffff097          	auipc	ra,0xfffff
    80002b24:	534080e7          	jalr	1332(ra) # 80002054 <consoleintr>
    80002b28:	0054c783          	lbu	a5,5(s1)
    80002b2c:	0017f793          	andi	a5,a5,1
    80002b30:	fe0794e3          	bnez	a5,80002b18 <uartintr+0x28>
    80002b34:	00001617          	auipc	a2,0x1
    80002b38:	77460613          	addi	a2,a2,1908 # 800042a8 <uart_tx_r>
    80002b3c:	00001517          	auipc	a0,0x1
    80002b40:	77450513          	addi	a0,a0,1908 # 800042b0 <uart_tx_w>
    80002b44:	00063783          	ld	a5,0(a2)
    80002b48:	00053703          	ld	a4,0(a0)
    80002b4c:	04f70263          	beq	a4,a5,80002b90 <uartintr+0xa0>
    80002b50:	100005b7          	lui	a1,0x10000
    80002b54:	00003817          	auipc	a6,0x3
    80002b58:	99c80813          	addi	a6,a6,-1636 # 800054f0 <uart_tx_buf>
    80002b5c:	01c0006f          	j	80002b78 <uartintr+0x88>
    80002b60:	0006c703          	lbu	a4,0(a3)
    80002b64:	00f63023          	sd	a5,0(a2)
    80002b68:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002b6c:	00063783          	ld	a5,0(a2)
    80002b70:	00053703          	ld	a4,0(a0)
    80002b74:	00f70e63          	beq	a4,a5,80002b90 <uartintr+0xa0>
    80002b78:	01f7f713          	andi	a4,a5,31
    80002b7c:	00e806b3          	add	a3,a6,a4
    80002b80:	0055c703          	lbu	a4,5(a1)
    80002b84:	00178793          	addi	a5,a5,1
    80002b88:	02077713          	andi	a4,a4,32
    80002b8c:	fc071ae3          	bnez	a4,80002b60 <uartintr+0x70>
    80002b90:	01813083          	ld	ra,24(sp)
    80002b94:	01013403          	ld	s0,16(sp)
    80002b98:	00813483          	ld	s1,8(sp)
    80002b9c:	02010113          	addi	sp,sp,32
    80002ba0:	00008067          	ret
    80002ba4:	00001617          	auipc	a2,0x1
    80002ba8:	70460613          	addi	a2,a2,1796 # 800042a8 <uart_tx_r>
    80002bac:	00001517          	auipc	a0,0x1
    80002bb0:	70450513          	addi	a0,a0,1796 # 800042b0 <uart_tx_w>
    80002bb4:	00063783          	ld	a5,0(a2)
    80002bb8:	00053703          	ld	a4,0(a0)
    80002bbc:	04f70263          	beq	a4,a5,80002c00 <uartintr+0x110>
    80002bc0:	100005b7          	lui	a1,0x10000
    80002bc4:	00003817          	auipc	a6,0x3
    80002bc8:	92c80813          	addi	a6,a6,-1748 # 800054f0 <uart_tx_buf>
    80002bcc:	01c0006f          	j	80002be8 <uartintr+0xf8>
    80002bd0:	0006c703          	lbu	a4,0(a3)
    80002bd4:	00f63023          	sd	a5,0(a2)
    80002bd8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002bdc:	00063783          	ld	a5,0(a2)
    80002be0:	00053703          	ld	a4,0(a0)
    80002be4:	02f70063          	beq	a4,a5,80002c04 <uartintr+0x114>
    80002be8:	01f7f713          	andi	a4,a5,31
    80002bec:	00e806b3          	add	a3,a6,a4
    80002bf0:	0055c703          	lbu	a4,5(a1)
    80002bf4:	00178793          	addi	a5,a5,1
    80002bf8:	02077713          	andi	a4,a4,32
    80002bfc:	fc071ae3          	bnez	a4,80002bd0 <uartintr+0xe0>
    80002c00:	00008067          	ret
    80002c04:	00008067          	ret

0000000080002c08 <kinit>:
    80002c08:	fc010113          	addi	sp,sp,-64
    80002c0c:	02913423          	sd	s1,40(sp)
    80002c10:	fffff7b7          	lui	a5,0xfffff
    80002c14:	00004497          	auipc	s1,0x4
    80002c18:	8fb48493          	addi	s1,s1,-1797 # 8000650f <end+0xfff>
    80002c1c:	02813823          	sd	s0,48(sp)
    80002c20:	01313c23          	sd	s3,24(sp)
    80002c24:	00f4f4b3          	and	s1,s1,a5
    80002c28:	02113c23          	sd	ra,56(sp)
    80002c2c:	03213023          	sd	s2,32(sp)
    80002c30:	01413823          	sd	s4,16(sp)
    80002c34:	01513423          	sd	s5,8(sp)
    80002c38:	04010413          	addi	s0,sp,64
    80002c3c:	000017b7          	lui	a5,0x1
    80002c40:	01100993          	li	s3,17
    80002c44:	00f487b3          	add	a5,s1,a5
    80002c48:	01b99993          	slli	s3,s3,0x1b
    80002c4c:	06f9e063          	bltu	s3,a5,80002cac <kinit+0xa4>
    80002c50:	00003a97          	auipc	s5,0x3
    80002c54:	8c0a8a93          	addi	s5,s5,-1856 # 80005510 <end>
    80002c58:	0754ec63          	bltu	s1,s5,80002cd0 <kinit+0xc8>
    80002c5c:	0734fa63          	bgeu	s1,s3,80002cd0 <kinit+0xc8>
    80002c60:	00088a37          	lui	s4,0x88
    80002c64:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80002c68:	00001917          	auipc	s2,0x1
    80002c6c:	65090913          	addi	s2,s2,1616 # 800042b8 <kmem>
    80002c70:	00ca1a13          	slli	s4,s4,0xc
    80002c74:	0140006f          	j	80002c88 <kinit+0x80>
    80002c78:	000017b7          	lui	a5,0x1
    80002c7c:	00f484b3          	add	s1,s1,a5
    80002c80:	0554e863          	bltu	s1,s5,80002cd0 <kinit+0xc8>
    80002c84:	0534f663          	bgeu	s1,s3,80002cd0 <kinit+0xc8>
    80002c88:	00001637          	lui	a2,0x1
    80002c8c:	00100593          	li	a1,1
    80002c90:	00048513          	mv	a0,s1
    80002c94:	00000097          	auipc	ra,0x0
    80002c98:	5e4080e7          	jalr	1508(ra) # 80003278 <__memset>
    80002c9c:	00093783          	ld	a5,0(s2)
    80002ca0:	00f4b023          	sd	a5,0(s1)
    80002ca4:	00993023          	sd	s1,0(s2)
    80002ca8:	fd4498e3          	bne	s1,s4,80002c78 <kinit+0x70>
    80002cac:	03813083          	ld	ra,56(sp)
    80002cb0:	03013403          	ld	s0,48(sp)
    80002cb4:	02813483          	ld	s1,40(sp)
    80002cb8:	02013903          	ld	s2,32(sp)
    80002cbc:	01813983          	ld	s3,24(sp)
    80002cc0:	01013a03          	ld	s4,16(sp)
    80002cc4:	00813a83          	ld	s5,8(sp)
    80002cc8:	04010113          	addi	sp,sp,64
    80002ccc:	00008067          	ret
    80002cd0:	00001517          	auipc	a0,0x1
    80002cd4:	4c050513          	addi	a0,a0,1216 # 80004190 <digits+0x18>
    80002cd8:	fffff097          	auipc	ra,0xfffff
    80002cdc:	4b4080e7          	jalr	1204(ra) # 8000218c <panic>

0000000080002ce0 <freerange>:
    80002ce0:	fc010113          	addi	sp,sp,-64
    80002ce4:	000017b7          	lui	a5,0x1
    80002ce8:	02913423          	sd	s1,40(sp)
    80002cec:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80002cf0:	009504b3          	add	s1,a0,s1
    80002cf4:	fffff537          	lui	a0,0xfffff
    80002cf8:	02813823          	sd	s0,48(sp)
    80002cfc:	02113c23          	sd	ra,56(sp)
    80002d00:	03213023          	sd	s2,32(sp)
    80002d04:	01313c23          	sd	s3,24(sp)
    80002d08:	01413823          	sd	s4,16(sp)
    80002d0c:	01513423          	sd	s5,8(sp)
    80002d10:	01613023          	sd	s6,0(sp)
    80002d14:	04010413          	addi	s0,sp,64
    80002d18:	00a4f4b3          	and	s1,s1,a0
    80002d1c:	00f487b3          	add	a5,s1,a5
    80002d20:	06f5e463          	bltu	a1,a5,80002d88 <freerange+0xa8>
    80002d24:	00002a97          	auipc	s5,0x2
    80002d28:	7eca8a93          	addi	s5,s5,2028 # 80005510 <end>
    80002d2c:	0954e263          	bltu	s1,s5,80002db0 <freerange+0xd0>
    80002d30:	01100993          	li	s3,17
    80002d34:	01b99993          	slli	s3,s3,0x1b
    80002d38:	0734fc63          	bgeu	s1,s3,80002db0 <freerange+0xd0>
    80002d3c:	00058a13          	mv	s4,a1
    80002d40:	00001917          	auipc	s2,0x1
    80002d44:	57890913          	addi	s2,s2,1400 # 800042b8 <kmem>
    80002d48:	00002b37          	lui	s6,0x2
    80002d4c:	0140006f          	j	80002d60 <freerange+0x80>
    80002d50:	000017b7          	lui	a5,0x1
    80002d54:	00f484b3          	add	s1,s1,a5
    80002d58:	0554ec63          	bltu	s1,s5,80002db0 <freerange+0xd0>
    80002d5c:	0534fa63          	bgeu	s1,s3,80002db0 <freerange+0xd0>
    80002d60:	00001637          	lui	a2,0x1
    80002d64:	00100593          	li	a1,1
    80002d68:	00048513          	mv	a0,s1
    80002d6c:	00000097          	auipc	ra,0x0
    80002d70:	50c080e7          	jalr	1292(ra) # 80003278 <__memset>
    80002d74:	00093703          	ld	a4,0(s2)
    80002d78:	016487b3          	add	a5,s1,s6
    80002d7c:	00e4b023          	sd	a4,0(s1)
    80002d80:	00993023          	sd	s1,0(s2)
    80002d84:	fcfa76e3          	bgeu	s4,a5,80002d50 <freerange+0x70>
    80002d88:	03813083          	ld	ra,56(sp)
    80002d8c:	03013403          	ld	s0,48(sp)
    80002d90:	02813483          	ld	s1,40(sp)
    80002d94:	02013903          	ld	s2,32(sp)
    80002d98:	01813983          	ld	s3,24(sp)
    80002d9c:	01013a03          	ld	s4,16(sp)
    80002da0:	00813a83          	ld	s5,8(sp)
    80002da4:	00013b03          	ld	s6,0(sp)
    80002da8:	04010113          	addi	sp,sp,64
    80002dac:	00008067          	ret
    80002db0:	00001517          	auipc	a0,0x1
    80002db4:	3e050513          	addi	a0,a0,992 # 80004190 <digits+0x18>
    80002db8:	fffff097          	auipc	ra,0xfffff
    80002dbc:	3d4080e7          	jalr	980(ra) # 8000218c <panic>

0000000080002dc0 <kfree>:
    80002dc0:	fe010113          	addi	sp,sp,-32
    80002dc4:	00813823          	sd	s0,16(sp)
    80002dc8:	00113c23          	sd	ra,24(sp)
    80002dcc:	00913423          	sd	s1,8(sp)
    80002dd0:	02010413          	addi	s0,sp,32
    80002dd4:	03451793          	slli	a5,a0,0x34
    80002dd8:	04079c63          	bnez	a5,80002e30 <kfree+0x70>
    80002ddc:	00002797          	auipc	a5,0x2
    80002de0:	73478793          	addi	a5,a5,1844 # 80005510 <end>
    80002de4:	00050493          	mv	s1,a0
    80002de8:	04f56463          	bltu	a0,a5,80002e30 <kfree+0x70>
    80002dec:	01100793          	li	a5,17
    80002df0:	01b79793          	slli	a5,a5,0x1b
    80002df4:	02f57e63          	bgeu	a0,a5,80002e30 <kfree+0x70>
    80002df8:	00001637          	lui	a2,0x1
    80002dfc:	00100593          	li	a1,1
    80002e00:	00000097          	auipc	ra,0x0
    80002e04:	478080e7          	jalr	1144(ra) # 80003278 <__memset>
    80002e08:	00001797          	auipc	a5,0x1
    80002e0c:	4b078793          	addi	a5,a5,1200 # 800042b8 <kmem>
    80002e10:	0007b703          	ld	a4,0(a5)
    80002e14:	01813083          	ld	ra,24(sp)
    80002e18:	01013403          	ld	s0,16(sp)
    80002e1c:	00e4b023          	sd	a4,0(s1)
    80002e20:	0097b023          	sd	s1,0(a5)
    80002e24:	00813483          	ld	s1,8(sp)
    80002e28:	02010113          	addi	sp,sp,32
    80002e2c:	00008067          	ret
    80002e30:	00001517          	auipc	a0,0x1
    80002e34:	36050513          	addi	a0,a0,864 # 80004190 <digits+0x18>
    80002e38:	fffff097          	auipc	ra,0xfffff
    80002e3c:	354080e7          	jalr	852(ra) # 8000218c <panic>

0000000080002e40 <kalloc>:
    80002e40:	fe010113          	addi	sp,sp,-32
    80002e44:	00813823          	sd	s0,16(sp)
    80002e48:	00913423          	sd	s1,8(sp)
    80002e4c:	00113c23          	sd	ra,24(sp)
    80002e50:	02010413          	addi	s0,sp,32
    80002e54:	00001797          	auipc	a5,0x1
    80002e58:	46478793          	addi	a5,a5,1124 # 800042b8 <kmem>
    80002e5c:	0007b483          	ld	s1,0(a5)
    80002e60:	02048063          	beqz	s1,80002e80 <kalloc+0x40>
    80002e64:	0004b703          	ld	a4,0(s1)
    80002e68:	00001637          	lui	a2,0x1
    80002e6c:	00500593          	li	a1,5
    80002e70:	00048513          	mv	a0,s1
    80002e74:	00e7b023          	sd	a4,0(a5)
    80002e78:	00000097          	auipc	ra,0x0
    80002e7c:	400080e7          	jalr	1024(ra) # 80003278 <__memset>
    80002e80:	01813083          	ld	ra,24(sp)
    80002e84:	01013403          	ld	s0,16(sp)
    80002e88:	00048513          	mv	a0,s1
    80002e8c:	00813483          	ld	s1,8(sp)
    80002e90:	02010113          	addi	sp,sp,32
    80002e94:	00008067          	ret

0000000080002e98 <initlock>:
    80002e98:	ff010113          	addi	sp,sp,-16
    80002e9c:	00813423          	sd	s0,8(sp)
    80002ea0:	01010413          	addi	s0,sp,16
    80002ea4:	00813403          	ld	s0,8(sp)
    80002ea8:	00b53423          	sd	a1,8(a0)
    80002eac:	00052023          	sw	zero,0(a0)
    80002eb0:	00053823          	sd	zero,16(a0)
    80002eb4:	01010113          	addi	sp,sp,16
    80002eb8:	00008067          	ret

0000000080002ebc <acquire>:
    80002ebc:	fe010113          	addi	sp,sp,-32
    80002ec0:	00813823          	sd	s0,16(sp)
    80002ec4:	00913423          	sd	s1,8(sp)
    80002ec8:	00113c23          	sd	ra,24(sp)
    80002ecc:	01213023          	sd	s2,0(sp)
    80002ed0:	02010413          	addi	s0,sp,32
    80002ed4:	00050493          	mv	s1,a0
    80002ed8:	10002973          	csrr	s2,sstatus
    80002edc:	100027f3          	csrr	a5,sstatus
    80002ee0:	ffd7f793          	andi	a5,a5,-3
    80002ee4:	10079073          	csrw	sstatus,a5
    80002ee8:	fffff097          	auipc	ra,0xfffff
    80002eec:	8e8080e7          	jalr	-1816(ra) # 800017d0 <mycpu>
    80002ef0:	07852783          	lw	a5,120(a0)
    80002ef4:	06078e63          	beqz	a5,80002f70 <acquire+0xb4>
    80002ef8:	fffff097          	auipc	ra,0xfffff
    80002efc:	8d8080e7          	jalr	-1832(ra) # 800017d0 <mycpu>
    80002f00:	07852783          	lw	a5,120(a0)
    80002f04:	0004a703          	lw	a4,0(s1)
    80002f08:	0017879b          	addiw	a5,a5,1
    80002f0c:	06f52c23          	sw	a5,120(a0)
    80002f10:	04071063          	bnez	a4,80002f50 <acquire+0x94>
    80002f14:	00100713          	li	a4,1
    80002f18:	00070793          	mv	a5,a4
    80002f1c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80002f20:	0007879b          	sext.w	a5,a5
    80002f24:	fe079ae3          	bnez	a5,80002f18 <acquire+0x5c>
    80002f28:	0ff0000f          	fence
    80002f2c:	fffff097          	auipc	ra,0xfffff
    80002f30:	8a4080e7          	jalr	-1884(ra) # 800017d0 <mycpu>
    80002f34:	01813083          	ld	ra,24(sp)
    80002f38:	01013403          	ld	s0,16(sp)
    80002f3c:	00a4b823          	sd	a0,16(s1)
    80002f40:	00013903          	ld	s2,0(sp)
    80002f44:	00813483          	ld	s1,8(sp)
    80002f48:	02010113          	addi	sp,sp,32
    80002f4c:	00008067          	ret
    80002f50:	0104b903          	ld	s2,16(s1)
    80002f54:	fffff097          	auipc	ra,0xfffff
    80002f58:	87c080e7          	jalr	-1924(ra) # 800017d0 <mycpu>
    80002f5c:	faa91ce3          	bne	s2,a0,80002f14 <acquire+0x58>
    80002f60:	00001517          	auipc	a0,0x1
    80002f64:	23850513          	addi	a0,a0,568 # 80004198 <digits+0x20>
    80002f68:	fffff097          	auipc	ra,0xfffff
    80002f6c:	224080e7          	jalr	548(ra) # 8000218c <panic>
    80002f70:	00195913          	srli	s2,s2,0x1
    80002f74:	fffff097          	auipc	ra,0xfffff
    80002f78:	85c080e7          	jalr	-1956(ra) # 800017d0 <mycpu>
    80002f7c:	00197913          	andi	s2,s2,1
    80002f80:	07252e23          	sw	s2,124(a0)
    80002f84:	f75ff06f          	j	80002ef8 <acquire+0x3c>

0000000080002f88 <release>:
    80002f88:	fe010113          	addi	sp,sp,-32
    80002f8c:	00813823          	sd	s0,16(sp)
    80002f90:	00113c23          	sd	ra,24(sp)
    80002f94:	00913423          	sd	s1,8(sp)
    80002f98:	01213023          	sd	s2,0(sp)
    80002f9c:	02010413          	addi	s0,sp,32
    80002fa0:	00052783          	lw	a5,0(a0)
    80002fa4:	00079a63          	bnez	a5,80002fb8 <release+0x30>
    80002fa8:	00001517          	auipc	a0,0x1
    80002fac:	1f850513          	addi	a0,a0,504 # 800041a0 <digits+0x28>
    80002fb0:	fffff097          	auipc	ra,0xfffff
    80002fb4:	1dc080e7          	jalr	476(ra) # 8000218c <panic>
    80002fb8:	01053903          	ld	s2,16(a0)
    80002fbc:	00050493          	mv	s1,a0
    80002fc0:	fffff097          	auipc	ra,0xfffff
    80002fc4:	810080e7          	jalr	-2032(ra) # 800017d0 <mycpu>
    80002fc8:	fea910e3          	bne	s2,a0,80002fa8 <release+0x20>
    80002fcc:	0004b823          	sd	zero,16(s1)
    80002fd0:	0ff0000f          	fence
    80002fd4:	0f50000f          	fence	iorw,ow
    80002fd8:	0804a02f          	amoswap.w	zero,zero,(s1)
    80002fdc:	ffffe097          	auipc	ra,0xffffe
    80002fe0:	7f4080e7          	jalr	2036(ra) # 800017d0 <mycpu>
    80002fe4:	100027f3          	csrr	a5,sstatus
    80002fe8:	0027f793          	andi	a5,a5,2
    80002fec:	04079a63          	bnez	a5,80003040 <release+0xb8>
    80002ff0:	07852783          	lw	a5,120(a0)
    80002ff4:	02f05e63          	blez	a5,80003030 <release+0xa8>
    80002ff8:	fff7871b          	addiw	a4,a5,-1
    80002ffc:	06e52c23          	sw	a4,120(a0)
    80003000:	00071c63          	bnez	a4,80003018 <release+0x90>
    80003004:	07c52783          	lw	a5,124(a0)
    80003008:	00078863          	beqz	a5,80003018 <release+0x90>
    8000300c:	100027f3          	csrr	a5,sstatus
    80003010:	0027e793          	ori	a5,a5,2
    80003014:	10079073          	csrw	sstatus,a5
    80003018:	01813083          	ld	ra,24(sp)
    8000301c:	01013403          	ld	s0,16(sp)
    80003020:	00813483          	ld	s1,8(sp)
    80003024:	00013903          	ld	s2,0(sp)
    80003028:	02010113          	addi	sp,sp,32
    8000302c:	00008067          	ret
    80003030:	00001517          	auipc	a0,0x1
    80003034:	19050513          	addi	a0,a0,400 # 800041c0 <digits+0x48>
    80003038:	fffff097          	auipc	ra,0xfffff
    8000303c:	154080e7          	jalr	340(ra) # 8000218c <panic>
    80003040:	00001517          	auipc	a0,0x1
    80003044:	16850513          	addi	a0,a0,360 # 800041a8 <digits+0x30>
    80003048:	fffff097          	auipc	ra,0xfffff
    8000304c:	144080e7          	jalr	324(ra) # 8000218c <panic>

0000000080003050 <holding>:
    80003050:	00052783          	lw	a5,0(a0)
    80003054:	00079663          	bnez	a5,80003060 <holding+0x10>
    80003058:	00000513          	li	a0,0
    8000305c:	00008067          	ret
    80003060:	fe010113          	addi	sp,sp,-32
    80003064:	00813823          	sd	s0,16(sp)
    80003068:	00913423          	sd	s1,8(sp)
    8000306c:	00113c23          	sd	ra,24(sp)
    80003070:	02010413          	addi	s0,sp,32
    80003074:	01053483          	ld	s1,16(a0)
    80003078:	ffffe097          	auipc	ra,0xffffe
    8000307c:	758080e7          	jalr	1880(ra) # 800017d0 <mycpu>
    80003080:	01813083          	ld	ra,24(sp)
    80003084:	01013403          	ld	s0,16(sp)
    80003088:	40a48533          	sub	a0,s1,a0
    8000308c:	00153513          	seqz	a0,a0
    80003090:	00813483          	ld	s1,8(sp)
    80003094:	02010113          	addi	sp,sp,32
    80003098:	00008067          	ret

000000008000309c <push_off>:
    8000309c:	fe010113          	addi	sp,sp,-32
    800030a0:	00813823          	sd	s0,16(sp)
    800030a4:	00113c23          	sd	ra,24(sp)
    800030a8:	00913423          	sd	s1,8(sp)
    800030ac:	02010413          	addi	s0,sp,32
    800030b0:	100024f3          	csrr	s1,sstatus
    800030b4:	100027f3          	csrr	a5,sstatus
    800030b8:	ffd7f793          	andi	a5,a5,-3
    800030bc:	10079073          	csrw	sstatus,a5
    800030c0:	ffffe097          	auipc	ra,0xffffe
    800030c4:	710080e7          	jalr	1808(ra) # 800017d0 <mycpu>
    800030c8:	07852783          	lw	a5,120(a0)
    800030cc:	02078663          	beqz	a5,800030f8 <push_off+0x5c>
    800030d0:	ffffe097          	auipc	ra,0xffffe
    800030d4:	700080e7          	jalr	1792(ra) # 800017d0 <mycpu>
    800030d8:	07852783          	lw	a5,120(a0)
    800030dc:	01813083          	ld	ra,24(sp)
    800030e0:	01013403          	ld	s0,16(sp)
    800030e4:	0017879b          	addiw	a5,a5,1
    800030e8:	06f52c23          	sw	a5,120(a0)
    800030ec:	00813483          	ld	s1,8(sp)
    800030f0:	02010113          	addi	sp,sp,32
    800030f4:	00008067          	ret
    800030f8:	0014d493          	srli	s1,s1,0x1
    800030fc:	ffffe097          	auipc	ra,0xffffe
    80003100:	6d4080e7          	jalr	1748(ra) # 800017d0 <mycpu>
    80003104:	0014f493          	andi	s1,s1,1
    80003108:	06952e23          	sw	s1,124(a0)
    8000310c:	fc5ff06f          	j	800030d0 <push_off+0x34>

0000000080003110 <pop_off>:
    80003110:	ff010113          	addi	sp,sp,-16
    80003114:	00813023          	sd	s0,0(sp)
    80003118:	00113423          	sd	ra,8(sp)
    8000311c:	01010413          	addi	s0,sp,16
    80003120:	ffffe097          	auipc	ra,0xffffe
    80003124:	6b0080e7          	jalr	1712(ra) # 800017d0 <mycpu>
    80003128:	100027f3          	csrr	a5,sstatus
    8000312c:	0027f793          	andi	a5,a5,2
    80003130:	04079663          	bnez	a5,8000317c <pop_off+0x6c>
    80003134:	07852783          	lw	a5,120(a0)
    80003138:	02f05a63          	blez	a5,8000316c <pop_off+0x5c>
    8000313c:	fff7871b          	addiw	a4,a5,-1
    80003140:	06e52c23          	sw	a4,120(a0)
    80003144:	00071c63          	bnez	a4,8000315c <pop_off+0x4c>
    80003148:	07c52783          	lw	a5,124(a0)
    8000314c:	00078863          	beqz	a5,8000315c <pop_off+0x4c>
    80003150:	100027f3          	csrr	a5,sstatus
    80003154:	0027e793          	ori	a5,a5,2
    80003158:	10079073          	csrw	sstatus,a5
    8000315c:	00813083          	ld	ra,8(sp)
    80003160:	00013403          	ld	s0,0(sp)
    80003164:	01010113          	addi	sp,sp,16
    80003168:	00008067          	ret
    8000316c:	00001517          	auipc	a0,0x1
    80003170:	05450513          	addi	a0,a0,84 # 800041c0 <digits+0x48>
    80003174:	fffff097          	auipc	ra,0xfffff
    80003178:	018080e7          	jalr	24(ra) # 8000218c <panic>
    8000317c:	00001517          	auipc	a0,0x1
    80003180:	02c50513          	addi	a0,a0,44 # 800041a8 <digits+0x30>
    80003184:	fffff097          	auipc	ra,0xfffff
    80003188:	008080e7          	jalr	8(ra) # 8000218c <panic>

000000008000318c <push_on>:
    8000318c:	fe010113          	addi	sp,sp,-32
    80003190:	00813823          	sd	s0,16(sp)
    80003194:	00113c23          	sd	ra,24(sp)
    80003198:	00913423          	sd	s1,8(sp)
    8000319c:	02010413          	addi	s0,sp,32
    800031a0:	100024f3          	csrr	s1,sstatus
    800031a4:	100027f3          	csrr	a5,sstatus
    800031a8:	0027e793          	ori	a5,a5,2
    800031ac:	10079073          	csrw	sstatus,a5
    800031b0:	ffffe097          	auipc	ra,0xffffe
    800031b4:	620080e7          	jalr	1568(ra) # 800017d0 <mycpu>
    800031b8:	07852783          	lw	a5,120(a0)
    800031bc:	02078663          	beqz	a5,800031e8 <push_on+0x5c>
    800031c0:	ffffe097          	auipc	ra,0xffffe
    800031c4:	610080e7          	jalr	1552(ra) # 800017d0 <mycpu>
    800031c8:	07852783          	lw	a5,120(a0)
    800031cc:	01813083          	ld	ra,24(sp)
    800031d0:	01013403          	ld	s0,16(sp)
    800031d4:	0017879b          	addiw	a5,a5,1
    800031d8:	06f52c23          	sw	a5,120(a0)
    800031dc:	00813483          	ld	s1,8(sp)
    800031e0:	02010113          	addi	sp,sp,32
    800031e4:	00008067          	ret
    800031e8:	0014d493          	srli	s1,s1,0x1
    800031ec:	ffffe097          	auipc	ra,0xffffe
    800031f0:	5e4080e7          	jalr	1508(ra) # 800017d0 <mycpu>
    800031f4:	0014f493          	andi	s1,s1,1
    800031f8:	06952e23          	sw	s1,124(a0)
    800031fc:	fc5ff06f          	j	800031c0 <push_on+0x34>

0000000080003200 <pop_on>:
    80003200:	ff010113          	addi	sp,sp,-16
    80003204:	00813023          	sd	s0,0(sp)
    80003208:	00113423          	sd	ra,8(sp)
    8000320c:	01010413          	addi	s0,sp,16
    80003210:	ffffe097          	auipc	ra,0xffffe
    80003214:	5c0080e7          	jalr	1472(ra) # 800017d0 <mycpu>
    80003218:	100027f3          	csrr	a5,sstatus
    8000321c:	0027f793          	andi	a5,a5,2
    80003220:	04078463          	beqz	a5,80003268 <pop_on+0x68>
    80003224:	07852783          	lw	a5,120(a0)
    80003228:	02f05863          	blez	a5,80003258 <pop_on+0x58>
    8000322c:	fff7879b          	addiw	a5,a5,-1
    80003230:	06f52c23          	sw	a5,120(a0)
    80003234:	07853783          	ld	a5,120(a0)
    80003238:	00079863          	bnez	a5,80003248 <pop_on+0x48>
    8000323c:	100027f3          	csrr	a5,sstatus
    80003240:	ffd7f793          	andi	a5,a5,-3
    80003244:	10079073          	csrw	sstatus,a5
    80003248:	00813083          	ld	ra,8(sp)
    8000324c:	00013403          	ld	s0,0(sp)
    80003250:	01010113          	addi	sp,sp,16
    80003254:	00008067          	ret
    80003258:	00001517          	auipc	a0,0x1
    8000325c:	f9050513          	addi	a0,a0,-112 # 800041e8 <digits+0x70>
    80003260:	fffff097          	auipc	ra,0xfffff
    80003264:	f2c080e7          	jalr	-212(ra) # 8000218c <panic>
    80003268:	00001517          	auipc	a0,0x1
    8000326c:	f6050513          	addi	a0,a0,-160 # 800041c8 <digits+0x50>
    80003270:	fffff097          	auipc	ra,0xfffff
    80003274:	f1c080e7          	jalr	-228(ra) # 8000218c <panic>

0000000080003278 <__memset>:
    80003278:	ff010113          	addi	sp,sp,-16
    8000327c:	00813423          	sd	s0,8(sp)
    80003280:	01010413          	addi	s0,sp,16
    80003284:	1a060e63          	beqz	a2,80003440 <__memset+0x1c8>
    80003288:	40a007b3          	neg	a5,a0
    8000328c:	0077f793          	andi	a5,a5,7
    80003290:	00778693          	addi	a3,a5,7
    80003294:	00b00813          	li	a6,11
    80003298:	0ff5f593          	andi	a1,a1,255
    8000329c:	fff6071b          	addiw	a4,a2,-1
    800032a0:	1b06e663          	bltu	a3,a6,8000344c <__memset+0x1d4>
    800032a4:	1cd76463          	bltu	a4,a3,8000346c <__memset+0x1f4>
    800032a8:	1a078e63          	beqz	a5,80003464 <__memset+0x1ec>
    800032ac:	00b50023          	sb	a1,0(a0)
    800032b0:	00100713          	li	a4,1
    800032b4:	1ae78463          	beq	a5,a4,8000345c <__memset+0x1e4>
    800032b8:	00b500a3          	sb	a1,1(a0)
    800032bc:	00200713          	li	a4,2
    800032c0:	1ae78a63          	beq	a5,a4,80003474 <__memset+0x1fc>
    800032c4:	00b50123          	sb	a1,2(a0)
    800032c8:	00300713          	li	a4,3
    800032cc:	18e78463          	beq	a5,a4,80003454 <__memset+0x1dc>
    800032d0:	00b501a3          	sb	a1,3(a0)
    800032d4:	00400713          	li	a4,4
    800032d8:	1ae78263          	beq	a5,a4,8000347c <__memset+0x204>
    800032dc:	00b50223          	sb	a1,4(a0)
    800032e0:	00500713          	li	a4,5
    800032e4:	1ae78063          	beq	a5,a4,80003484 <__memset+0x20c>
    800032e8:	00b502a3          	sb	a1,5(a0)
    800032ec:	00700713          	li	a4,7
    800032f0:	18e79e63          	bne	a5,a4,8000348c <__memset+0x214>
    800032f4:	00b50323          	sb	a1,6(a0)
    800032f8:	00700e93          	li	t4,7
    800032fc:	00859713          	slli	a4,a1,0x8
    80003300:	00e5e733          	or	a4,a1,a4
    80003304:	01059e13          	slli	t3,a1,0x10
    80003308:	01c76e33          	or	t3,a4,t3
    8000330c:	01859313          	slli	t1,a1,0x18
    80003310:	006e6333          	or	t1,t3,t1
    80003314:	02059893          	slli	a7,a1,0x20
    80003318:	40f60e3b          	subw	t3,a2,a5
    8000331c:	011368b3          	or	a7,t1,a7
    80003320:	02859813          	slli	a6,a1,0x28
    80003324:	0108e833          	or	a6,a7,a6
    80003328:	03059693          	slli	a3,a1,0x30
    8000332c:	003e589b          	srliw	a7,t3,0x3
    80003330:	00d866b3          	or	a3,a6,a3
    80003334:	03859713          	slli	a4,a1,0x38
    80003338:	00389813          	slli	a6,a7,0x3
    8000333c:	00f507b3          	add	a5,a0,a5
    80003340:	00e6e733          	or	a4,a3,a4
    80003344:	000e089b          	sext.w	a7,t3
    80003348:	00f806b3          	add	a3,a6,a5
    8000334c:	00e7b023          	sd	a4,0(a5)
    80003350:	00878793          	addi	a5,a5,8
    80003354:	fed79ce3          	bne	a5,a3,8000334c <__memset+0xd4>
    80003358:	ff8e7793          	andi	a5,t3,-8
    8000335c:	0007871b          	sext.w	a4,a5
    80003360:	01d787bb          	addw	a5,a5,t4
    80003364:	0ce88e63          	beq	a7,a4,80003440 <__memset+0x1c8>
    80003368:	00f50733          	add	a4,a0,a5
    8000336c:	00b70023          	sb	a1,0(a4)
    80003370:	0017871b          	addiw	a4,a5,1
    80003374:	0cc77663          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    80003378:	00e50733          	add	a4,a0,a4
    8000337c:	00b70023          	sb	a1,0(a4)
    80003380:	0027871b          	addiw	a4,a5,2
    80003384:	0ac77e63          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    80003388:	00e50733          	add	a4,a0,a4
    8000338c:	00b70023          	sb	a1,0(a4)
    80003390:	0037871b          	addiw	a4,a5,3
    80003394:	0ac77663          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    80003398:	00e50733          	add	a4,a0,a4
    8000339c:	00b70023          	sb	a1,0(a4)
    800033a0:	0047871b          	addiw	a4,a5,4
    800033a4:	08c77e63          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    800033a8:	00e50733          	add	a4,a0,a4
    800033ac:	00b70023          	sb	a1,0(a4)
    800033b0:	0057871b          	addiw	a4,a5,5
    800033b4:	08c77663          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    800033b8:	00e50733          	add	a4,a0,a4
    800033bc:	00b70023          	sb	a1,0(a4)
    800033c0:	0067871b          	addiw	a4,a5,6
    800033c4:	06c77e63          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    800033c8:	00e50733          	add	a4,a0,a4
    800033cc:	00b70023          	sb	a1,0(a4)
    800033d0:	0077871b          	addiw	a4,a5,7
    800033d4:	06c77663          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    800033d8:	00e50733          	add	a4,a0,a4
    800033dc:	00b70023          	sb	a1,0(a4)
    800033e0:	0087871b          	addiw	a4,a5,8
    800033e4:	04c77e63          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    800033e8:	00e50733          	add	a4,a0,a4
    800033ec:	00b70023          	sb	a1,0(a4)
    800033f0:	0097871b          	addiw	a4,a5,9
    800033f4:	04c77663          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    800033f8:	00e50733          	add	a4,a0,a4
    800033fc:	00b70023          	sb	a1,0(a4)
    80003400:	00a7871b          	addiw	a4,a5,10
    80003404:	02c77e63          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    80003408:	00e50733          	add	a4,a0,a4
    8000340c:	00b70023          	sb	a1,0(a4)
    80003410:	00b7871b          	addiw	a4,a5,11
    80003414:	02c77663          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    80003418:	00e50733          	add	a4,a0,a4
    8000341c:	00b70023          	sb	a1,0(a4)
    80003420:	00c7871b          	addiw	a4,a5,12
    80003424:	00c77e63          	bgeu	a4,a2,80003440 <__memset+0x1c8>
    80003428:	00e50733          	add	a4,a0,a4
    8000342c:	00b70023          	sb	a1,0(a4)
    80003430:	00d7879b          	addiw	a5,a5,13
    80003434:	00c7f663          	bgeu	a5,a2,80003440 <__memset+0x1c8>
    80003438:	00f507b3          	add	a5,a0,a5
    8000343c:	00b78023          	sb	a1,0(a5)
    80003440:	00813403          	ld	s0,8(sp)
    80003444:	01010113          	addi	sp,sp,16
    80003448:	00008067          	ret
    8000344c:	00b00693          	li	a3,11
    80003450:	e55ff06f          	j	800032a4 <__memset+0x2c>
    80003454:	00300e93          	li	t4,3
    80003458:	ea5ff06f          	j	800032fc <__memset+0x84>
    8000345c:	00100e93          	li	t4,1
    80003460:	e9dff06f          	j	800032fc <__memset+0x84>
    80003464:	00000e93          	li	t4,0
    80003468:	e95ff06f          	j	800032fc <__memset+0x84>
    8000346c:	00000793          	li	a5,0
    80003470:	ef9ff06f          	j	80003368 <__memset+0xf0>
    80003474:	00200e93          	li	t4,2
    80003478:	e85ff06f          	j	800032fc <__memset+0x84>
    8000347c:	00400e93          	li	t4,4
    80003480:	e7dff06f          	j	800032fc <__memset+0x84>
    80003484:	00500e93          	li	t4,5
    80003488:	e75ff06f          	j	800032fc <__memset+0x84>
    8000348c:	00600e93          	li	t4,6
    80003490:	e6dff06f          	j	800032fc <__memset+0x84>

0000000080003494 <__memmove>:
    80003494:	ff010113          	addi	sp,sp,-16
    80003498:	00813423          	sd	s0,8(sp)
    8000349c:	01010413          	addi	s0,sp,16
    800034a0:	0e060863          	beqz	a2,80003590 <__memmove+0xfc>
    800034a4:	fff6069b          	addiw	a3,a2,-1
    800034a8:	0006881b          	sext.w	a6,a3
    800034ac:	0ea5e863          	bltu	a1,a0,8000359c <__memmove+0x108>
    800034b0:	00758713          	addi	a4,a1,7
    800034b4:	00a5e7b3          	or	a5,a1,a0
    800034b8:	40a70733          	sub	a4,a4,a0
    800034bc:	0077f793          	andi	a5,a5,7
    800034c0:	00f73713          	sltiu	a4,a4,15
    800034c4:	00174713          	xori	a4,a4,1
    800034c8:	0017b793          	seqz	a5,a5
    800034cc:	00e7f7b3          	and	a5,a5,a4
    800034d0:	10078863          	beqz	a5,800035e0 <__memmove+0x14c>
    800034d4:	00900793          	li	a5,9
    800034d8:	1107f463          	bgeu	a5,a6,800035e0 <__memmove+0x14c>
    800034dc:	0036581b          	srliw	a6,a2,0x3
    800034e0:	fff8081b          	addiw	a6,a6,-1
    800034e4:	02081813          	slli	a6,a6,0x20
    800034e8:	01d85893          	srli	a7,a6,0x1d
    800034ec:	00858813          	addi	a6,a1,8
    800034f0:	00058793          	mv	a5,a1
    800034f4:	00050713          	mv	a4,a0
    800034f8:	01088833          	add	a6,a7,a6
    800034fc:	0007b883          	ld	a7,0(a5)
    80003500:	00878793          	addi	a5,a5,8
    80003504:	00870713          	addi	a4,a4,8
    80003508:	ff173c23          	sd	a7,-8(a4)
    8000350c:	ff0798e3          	bne	a5,a6,800034fc <__memmove+0x68>
    80003510:	ff867713          	andi	a4,a2,-8
    80003514:	02071793          	slli	a5,a4,0x20
    80003518:	0207d793          	srli	a5,a5,0x20
    8000351c:	00f585b3          	add	a1,a1,a5
    80003520:	40e686bb          	subw	a3,a3,a4
    80003524:	00f507b3          	add	a5,a0,a5
    80003528:	06e60463          	beq	a2,a4,80003590 <__memmove+0xfc>
    8000352c:	0005c703          	lbu	a4,0(a1)
    80003530:	00e78023          	sb	a4,0(a5)
    80003534:	04068e63          	beqz	a3,80003590 <__memmove+0xfc>
    80003538:	0015c603          	lbu	a2,1(a1)
    8000353c:	00100713          	li	a4,1
    80003540:	00c780a3          	sb	a2,1(a5)
    80003544:	04e68663          	beq	a3,a4,80003590 <__memmove+0xfc>
    80003548:	0025c603          	lbu	a2,2(a1)
    8000354c:	00200713          	li	a4,2
    80003550:	00c78123          	sb	a2,2(a5)
    80003554:	02e68e63          	beq	a3,a4,80003590 <__memmove+0xfc>
    80003558:	0035c603          	lbu	a2,3(a1)
    8000355c:	00300713          	li	a4,3
    80003560:	00c781a3          	sb	a2,3(a5)
    80003564:	02e68663          	beq	a3,a4,80003590 <__memmove+0xfc>
    80003568:	0045c603          	lbu	a2,4(a1)
    8000356c:	00400713          	li	a4,4
    80003570:	00c78223          	sb	a2,4(a5)
    80003574:	00e68e63          	beq	a3,a4,80003590 <__memmove+0xfc>
    80003578:	0055c603          	lbu	a2,5(a1)
    8000357c:	00500713          	li	a4,5
    80003580:	00c782a3          	sb	a2,5(a5)
    80003584:	00e68663          	beq	a3,a4,80003590 <__memmove+0xfc>
    80003588:	0065c703          	lbu	a4,6(a1)
    8000358c:	00e78323          	sb	a4,6(a5)
    80003590:	00813403          	ld	s0,8(sp)
    80003594:	01010113          	addi	sp,sp,16
    80003598:	00008067          	ret
    8000359c:	02061713          	slli	a4,a2,0x20
    800035a0:	02075713          	srli	a4,a4,0x20
    800035a4:	00e587b3          	add	a5,a1,a4
    800035a8:	f0f574e3          	bgeu	a0,a5,800034b0 <__memmove+0x1c>
    800035ac:	02069613          	slli	a2,a3,0x20
    800035b0:	02065613          	srli	a2,a2,0x20
    800035b4:	fff64613          	not	a2,a2
    800035b8:	00e50733          	add	a4,a0,a4
    800035bc:	00c78633          	add	a2,a5,a2
    800035c0:	fff7c683          	lbu	a3,-1(a5)
    800035c4:	fff78793          	addi	a5,a5,-1
    800035c8:	fff70713          	addi	a4,a4,-1
    800035cc:	00d70023          	sb	a3,0(a4)
    800035d0:	fec798e3          	bne	a5,a2,800035c0 <__memmove+0x12c>
    800035d4:	00813403          	ld	s0,8(sp)
    800035d8:	01010113          	addi	sp,sp,16
    800035dc:	00008067          	ret
    800035e0:	02069713          	slli	a4,a3,0x20
    800035e4:	02075713          	srli	a4,a4,0x20
    800035e8:	00170713          	addi	a4,a4,1
    800035ec:	00e50733          	add	a4,a0,a4
    800035f0:	00050793          	mv	a5,a0
    800035f4:	0005c683          	lbu	a3,0(a1)
    800035f8:	00178793          	addi	a5,a5,1
    800035fc:	00158593          	addi	a1,a1,1
    80003600:	fed78fa3          	sb	a3,-1(a5)
    80003604:	fee798e3          	bne	a5,a4,800035f4 <__memmove+0x160>
    80003608:	f89ff06f          	j	80003590 <__memmove+0xfc>

000000008000360c <__putc>:
    8000360c:	fe010113          	addi	sp,sp,-32
    80003610:	00813823          	sd	s0,16(sp)
    80003614:	00113c23          	sd	ra,24(sp)
    80003618:	02010413          	addi	s0,sp,32
    8000361c:	00050793          	mv	a5,a0
    80003620:	fef40593          	addi	a1,s0,-17
    80003624:	00100613          	li	a2,1
    80003628:	00000513          	li	a0,0
    8000362c:	fef407a3          	sb	a5,-17(s0)
    80003630:	fffff097          	auipc	ra,0xfffff
    80003634:	b3c080e7          	jalr	-1220(ra) # 8000216c <console_write>
    80003638:	01813083          	ld	ra,24(sp)
    8000363c:	01013403          	ld	s0,16(sp)
    80003640:	02010113          	addi	sp,sp,32
    80003644:	00008067          	ret

0000000080003648 <__getc>:
    80003648:	fe010113          	addi	sp,sp,-32
    8000364c:	00813823          	sd	s0,16(sp)
    80003650:	00113c23          	sd	ra,24(sp)
    80003654:	02010413          	addi	s0,sp,32
    80003658:	fe840593          	addi	a1,s0,-24
    8000365c:	00100613          	li	a2,1
    80003660:	00000513          	li	a0,0
    80003664:	fffff097          	auipc	ra,0xfffff
    80003668:	ae8080e7          	jalr	-1304(ra) # 8000214c <console_read>
    8000366c:	fe844503          	lbu	a0,-24(s0)
    80003670:	01813083          	ld	ra,24(sp)
    80003674:	01013403          	ld	s0,16(sp)
    80003678:	02010113          	addi	sp,sp,32
    8000367c:	00008067          	ret

0000000080003680 <console_handler>:
    80003680:	fe010113          	addi	sp,sp,-32
    80003684:	00813823          	sd	s0,16(sp)
    80003688:	00113c23          	sd	ra,24(sp)
    8000368c:	00913423          	sd	s1,8(sp)
    80003690:	02010413          	addi	s0,sp,32
    80003694:	14202773          	csrr	a4,scause
    80003698:	100027f3          	csrr	a5,sstatus
    8000369c:	0027f793          	andi	a5,a5,2
    800036a0:	06079e63          	bnez	a5,8000371c <console_handler+0x9c>
    800036a4:	00074c63          	bltz	a4,800036bc <console_handler+0x3c>
    800036a8:	01813083          	ld	ra,24(sp)
    800036ac:	01013403          	ld	s0,16(sp)
    800036b0:	00813483          	ld	s1,8(sp)
    800036b4:	02010113          	addi	sp,sp,32
    800036b8:	00008067          	ret
    800036bc:	0ff77713          	andi	a4,a4,255
    800036c0:	00900793          	li	a5,9
    800036c4:	fef712e3          	bne	a4,a5,800036a8 <console_handler+0x28>
    800036c8:	ffffe097          	auipc	ra,0xffffe
    800036cc:	6dc080e7          	jalr	1756(ra) # 80001da4 <plic_claim>
    800036d0:	00a00793          	li	a5,10
    800036d4:	00050493          	mv	s1,a0
    800036d8:	02f50c63          	beq	a0,a5,80003710 <console_handler+0x90>
    800036dc:	fc0506e3          	beqz	a0,800036a8 <console_handler+0x28>
    800036e0:	00050593          	mv	a1,a0
    800036e4:	00001517          	auipc	a0,0x1
    800036e8:	a0c50513          	addi	a0,a0,-1524 # 800040f0 <CONSOLE_STATUS+0xe0>
    800036ec:	fffff097          	auipc	ra,0xfffff
    800036f0:	afc080e7          	jalr	-1284(ra) # 800021e8 <__printf>
    800036f4:	01013403          	ld	s0,16(sp)
    800036f8:	01813083          	ld	ra,24(sp)
    800036fc:	00048513          	mv	a0,s1
    80003700:	00813483          	ld	s1,8(sp)
    80003704:	02010113          	addi	sp,sp,32
    80003708:	ffffe317          	auipc	t1,0xffffe
    8000370c:	6d430067          	jr	1748(t1) # 80001ddc <plic_complete>
    80003710:	fffff097          	auipc	ra,0xfffff
    80003714:	3e0080e7          	jalr	992(ra) # 80002af0 <uartintr>
    80003718:	fddff06f          	j	800036f4 <console_handler+0x74>
    8000371c:	00001517          	auipc	a0,0x1
    80003720:	ad450513          	addi	a0,a0,-1324 # 800041f0 <digits+0x78>
    80003724:	fffff097          	auipc	ra,0xfffff
    80003728:	a68080e7          	jalr	-1432(ra) # 8000218c <panic>
	...
