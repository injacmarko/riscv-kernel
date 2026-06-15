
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
    8000001c:	588010ef          	jal	ra,800015a4 <start>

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
    80001090:	bb428293          	addi	t0,t0,-1100 # 80001c40 <kernelvec>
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
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

void trap_dispatch(struct trap_frame* tf) {
    80001128:	fe010113          	addi	sp,sp,-32
    8000112c:	00113c23          	sd	ra,24(sp)
    80001130:	00813823          	sd	s0,16(sp)
    80001134:	00913423          	sd	s1,8(sp)
    80001138:	01213023          	sd	s2,0(sp)
    8000113c:	02010413          	addi	s0,sp,32
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    80001140:	00053783          	ld	a5,0(a0) # 1000 <_entry-0x7ffff000>
    80001144:	fff00713          	li	a4,-1
    80001148:	00175713          	srli	a4,a4,0x1
    8000114c:	00e7f7b3          	and	a5,a5,a4
    uint64 sip;
    asm volatile("csrr %0, sip" : "=r" (sip));
    80001150:	14402973          	csrr	s2,sip
    asm volatile("csrw sip, zero");
    80001154:	14401073          	csrw	sip,zero

    if (tf->scause >> 63 == 0) {
    80001158:	00053703          	ld	a4,0(a0)
    8000115c:	0c074063          	bltz	a4,8000121c <trap_dispatch+0xf4>
    80001160:	00050493          	mv	s1,a0
        sip &= ~(1 << 1);
    80001164:	ffd97913          	andi	s2,s2,-3
        switch (cause) {
    80001168:	00700713          	li	a4,7
    8000116c:	00e78c63          	beq	a5,a4,80001184 <trap_dispatch+0x5c>
    80001170:	02f76263          	bltu	a4,a5,80001194 <trap_dispatch+0x6c>
    80001174:	00200713          	li	a4,2
    80001178:	06e78063          	beq	a5,a4,800011d8 <trap_dispatch+0xb0>
    8000117c:	00500713          	li	a4,5
    80001180:	08e79663          	bne	a5,a4,8000120c <trap_dispatch+0xe4>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80001184:	06e00513          	li	a0,110
    80001188:	00002097          	auipc	ra,0x2
    8000118c:	4e4080e7          	jalr	1252(ra) # 8000366c <__putc>
                break;
    80001190:	0540006f          	j	800011e4 <trap_dispatch+0xbc>
        switch (cause) {
    80001194:	ff878793          	addi	a5,a5,-8
    80001198:	00100713          	li	a4,1
    8000119c:	06f76863          	bltu	a4,a5,8000120c <trap_dispatch+0xe4>
                switch (tf->a0) {
    800011a0:	00853783          	ld	a5,8(a0)
    800011a4:	02e78063          	beq	a5,a4,800011c4 <trap_dispatch+0x9c>
    800011a8:	00200713          	li	a4,2
    800011ac:	02e79c63          	bne	a5,a4,800011e4 <trap_dispatch+0xbc>
                        tf->a0 = (uint64)sys_mem_free((void*)tf->a1);
    800011b0:	01053503          	ld	a0,16(a0)
    800011b4:	00000097          	auipc	ra,0x0
    800011b8:	228080e7          	jalr	552(ra) # 800013dc <sys_mem_free>
    800011bc:	00a4b423          	sd	a0,8(s1)
                        break;
    800011c0:	0240006f          	j	800011e4 <trap_dispatch+0xbc>
                        tf->a0 = (uint64)sys_mem_alloc(tf->a1);
    800011c4:	01053503          	ld	a0,16(a0)
    800011c8:	00000097          	auipc	ra,0x0
    800011cc:	0f8080e7          	jalr	248(ra) # 800012c0 <sys_mem_alloc>
    800011d0:	00a4b423          	sd	a0,8(s1)
                        break;
    800011d4:	0100006f          	j	800011e4 <trap_dispatch+0xbc>
                __putc('f');
    800011d8:	06600513          	li	a0,102
    800011dc:	00002097          	auipc	ra,0x2
    800011e0:	490080e7          	jalr	1168(ra) # 8000366c <__putc>
            default:
                __putc('d');
        }

        uint64 sepc;
        asm volatile("csrr %0, sepc" : "=r" (sepc));
    800011e4:	141027f3          	csrr	a5,sepc
        sepc += 4;
    800011e8:	00478793          	addi	a5,a5,4
        asm volatile("csrw sepc, %0" : : "r" (sepc));
    800011ec:	14179073          	csrw	sepc,a5
            __putc('s');
            sip &= ~(1 << 9);
        }
    }

    asm volatile("csrw sip, %0" : : "r" (sip));
    800011f0:	14491073          	csrw	sip,s2
    800011f4:	01813083          	ld	ra,24(sp)
    800011f8:	01013403          	ld	s0,16(sp)
    800011fc:	00813483          	ld	s1,8(sp)
    80001200:	00013903          	ld	s2,0(sp)
    80001204:	02010113          	addi	sp,sp,32
    80001208:	00008067          	ret
                __putc('d');
    8000120c:	06400513          	li	a0,100
    80001210:	00002097          	auipc	ra,0x2
    80001214:	45c080e7          	jalr	1116(ra) # 8000366c <__putc>
    80001218:	fcdff06f          	j	800011e4 <trap_dispatch+0xbc>
        if (cause == 1) {
    8000121c:	00100713          	li	a4,1
    80001220:	02e78063          	beq	a5,a4,80001240 <trap_dispatch+0x118>
        if (cause == 2) {
    80001224:	00200713          	li	a4,2
    80001228:	fce794e3          	bne	a5,a4,800011f0 <trap_dispatch+0xc8>
            __putc('s');
    8000122c:	07300513          	li	a0,115
    80001230:	00002097          	auipc	ra,0x2
    80001234:	43c080e7          	jalr	1084(ra) # 8000366c <__putc>
            sip &= ~(1 << 9);
    80001238:	dff97913          	andi	s2,s2,-513
    8000123c:	fb5ff06f          	j	800011f0 <trap_dispatch+0xc8>
            sip &= ~(1 << 1);
    80001240:	ffd97913          	andi	s2,s2,-3
    80001244:	fe1ff06f          	j	80001224 <trap_dispatch+0xfc>

0000000080001248 <init_fm>:
#include "../../h/ABI/memory.h"
#include "../../lib/console.h"

void* fm_head = 0;

void init_fm() {
    80001248:	ff010113          	addi	sp,sp,-16
    8000124c:	00813423          	sd	s0,8(sp)
    80001250:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    80001254:	00003797          	auipc	a5,0x3
    80001258:	fd47b783          	ld	a5,-44(a5) # 80004228 <HEAP_START_ADDR>
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    8000125c:	00003717          	auipc	a4,0x3
    80001260:	fc473703          	ld	a4,-60(a4) # 80004220 <HEAP_END_ADDR>
    80001264:	40f70733          	sub	a4,a4,a5
    80001268:	00e7b023          	sd	a4,0(a5)
    fm_head = fm;
    8000126c:	00003717          	auipc	a4,0x3
    80001270:	fef73223          	sd	a5,-28(a4) # 80004250 <fm_head>
}
    80001274:	00813403          	ld	s0,8(sp)
    80001278:	01010113          	addi	sp,sp,16
    8000127c:	00008067          	ret

0000000080001280 <try_merge>:

void try_merge(FreeMem* fm1, FreeMem* fm2) {
    80001280:	ff010113          	addi	sp,sp,-16
    80001284:	00813423          	sd	s0,8(sp)
    80001288:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    8000128c:	02050463          	beqz	a0,800012b4 <try_merge+0x34>
    80001290:	02058263          	beqz	a1,800012b4 <try_merge+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    80001294:	00053783          	ld	a5,0(a0)
    80001298:	00a78733          	add	a4,a5,a0
    8000129c:	00b71c63          	bne	a4,a1,800012b4 <try_merge+0x34>

    fm1->next = fm2->next;
    800012a0:	0085b703          	ld	a4,8(a1)
    800012a4:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    800012a8:	0005b703          	ld	a4,0(a1)
    800012ac:	00e787b3          	add	a5,a5,a4
    800012b0:	00f53023          	sd	a5,0(a0)
}
    800012b4:	00813403          	ld	s0,8(sp)
    800012b8:	01010113          	addi	sp,sp,16
    800012bc:	00008067          	ret

00000000800012c0 <sys_mem_alloc>:

void* sys_mem_alloc(size_t size) {
    800012c0:	fd010113          	addi	sp,sp,-48
    800012c4:	02113423          	sd	ra,40(sp)
    800012c8:	02813023          	sd	s0,32(sp)
    800012cc:	00913c23          	sd	s1,24(sp)
    800012d0:	01213823          	sd	s2,16(sp)
    800012d4:	01313423          	sd	s3,8(sp)
    800012d8:	03010413          	addi	s0,sp,48
    if (size == 0) return 0;
    800012dc:	0e050c63          	beqz	a0,800013d4 <sys_mem_alloc+0x114>
    size_t bsize = size*MEM_BLOCK_SIZE;
    800012e0:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = (FreeMem*)fm_head;
    800012e4:	00003797          	auipc	a5,0x3
    800012e8:	f6c7b783          	ld	a5,-148(a5) # 80004250 <fm_head>
    FreeMem* fm_prev = 0;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    800012ec:	00003697          	auipc	a3,0x3
    800012f0:	f346b683          	ld	a3,-204(a3) # 80004220 <HEAP_END_ADDR>
    800012f4:	00003717          	auipc	a4,0x3
    800012f8:	f3473703          	ld	a4,-204(a4) # 80004228 <HEAP_START_ADDR>
    800012fc:	40e686b3          	sub	a3,a3,a4
    80001300:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = 0;
    FreeMem* bf_prev = 0;
    80001304:	00000513          	li	a0,0
    FreeMem* best_fit = 0;
    80001308:	00000913          	li	s2,0
    FreeMem* fm_prev = 0;
    8000130c:	00000613          	li	a2,0
    while (fm) {
    80001310:	00c0006f          	j	8000131c <sys_mem_alloc+0x5c>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001314:	00078613          	mv	a2,a5
        fm = fm->next;
    80001318:	0087b783          	ld	a5,8(a5)
    while (fm) {
    8000131c:	02078263          	beqz	a5,80001340 <sys_mem_alloc+0x80>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    80001320:	0007b703          	ld	a4,0(a5)
    80001324:	fe9768e3          	bltu	a4,s1,80001314 <sys_mem_alloc+0x54>
    80001328:	40970733          	sub	a4,a4,s1
    8000132c:	fed774e3          	bgeu	a4,a3,80001314 <sys_mem_alloc+0x54>
            bf_prev = fm_prev;
    80001330:	00060513          	mv	a0,a2
            best_fit = fm;
    80001334:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    80001338:	00070693          	mv	a3,a4
    8000133c:	fd9ff06f          	j	80001314 <sys_mem_alloc+0x54>
    }

    if (!best_fit) return 0;
    80001340:	06090463          	beqz	s2,800013a8 <sys_mem_alloc+0xe8>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    80001344:	00f00793          	li	a5,15
    80001348:	02d7e263          	bltu	a5,a3,8000136c <sys_mem_alloc+0xac>
        if (bf_prev) bf_prev->next = best_fit->next;
    8000134c:	00050863          	beqz	a0,8000135c <sys_mem_alloc+0x9c>
    80001350:	00893783          	ld	a5,8(s2)
    80001354:	00f53423          	sd	a5,8(a0)
    80001358:	0480006f          	j	800013a0 <sys_mem_alloc+0xe0>
        else fm_head = best_fit->next;
    8000135c:	00893783          	ld	a5,8(s2)
    80001360:	00003717          	auipc	a4,0x3
    80001364:	eef73823          	sd	a5,-272(a4) # 80004250 <fm_head>
    80001368:	0380006f          	j	800013a0 <sys_mem_alloc+0xe0>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    8000136c:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    80001370:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    80001374:	04050a63          	beqz	a0,800013c8 <sys_mem_alloc+0x108>
    80001378:	01353423          	sd	s3,8(a0)
        else fm_head = remainder;
        remainder->next = best_fit->next;
    8000137c:	00893783          	ld	a5,8(s2)
    80001380:	00f9b423          	sd	a5,8(s3)

        try_merge(bf_prev, remainder);
    80001384:	00098593          	mv	a1,s3
    80001388:	00000097          	auipc	ra,0x0
    8000138c:	ef8080e7          	jalr	-264(ra) # 80001280 <try_merge>
        try_merge(remainder, remainder->next);
    80001390:	0089b583          	ld	a1,8(s3)
    80001394:	00098513          	mv	a0,s3
    80001398:	00000097          	auipc	ra,0x0
    8000139c:	ee8080e7          	jalr	-280(ra) # 80001280 <try_merge>
    }
    *(size_t*)alloc = bsize;
    800013a0:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 1;
    800013a4:	00890913          	addi	s2,s2,8
    return alloc;
}
    800013a8:	00090513          	mv	a0,s2
    800013ac:	02813083          	ld	ra,40(sp)
    800013b0:	02013403          	ld	s0,32(sp)
    800013b4:	01813483          	ld	s1,24(sp)
    800013b8:	01013903          	ld	s2,16(sp)
    800013bc:	00813983          	ld	s3,8(sp)
    800013c0:	03010113          	addi	sp,sp,48
    800013c4:	00008067          	ret
        else fm_head = remainder;
    800013c8:	00003797          	auipc	a5,0x3
    800013cc:	e937b423          	sd	s3,-376(a5) # 80004250 <fm_head>
    800013d0:	fadff06f          	j	8000137c <sys_mem_alloc+0xbc>
    if (size == 0) return 0;
    800013d4:	00000913          	li	s2,0
    800013d8:	fd1ff06f          	j	800013a8 <sys_mem_alloc+0xe8>

00000000800013dc <sys_mem_free>:

int sys_mem_free(void* start) {
    if (!start) return -1;
    800013dc:	0a050663          	beqz	a0,80001488 <sys_mem_free+0xac>
int sys_mem_free(void* start) {
    800013e0:	fe010113          	addi	sp,sp,-32
    800013e4:	00113c23          	sd	ra,24(sp)
    800013e8:	00813823          	sd	s0,16(sp)
    800013ec:	00913423          	sd	s1,8(sp)
    800013f0:	01213023          	sd	s2,0(sp)
    800013f4:	02010413          	addi	s0,sp,32
    800013f8:	00050793          	mv	a5,a0
    start = (size_t*)start - 1;
    800013fc:	ff850913          	addi	s2,a0,-8
    size_t size = *(size_t*)start;
    80001400:	ff853703          	ld	a4,-8(a0)

    FreeMem* fm = (FreeMem*)fm_head;
    80001404:	00003497          	auipc	s1,0x3
    80001408:	e4c4b483          	ld	s1,-436(s1) # 80004250 <fm_head>
    FreeMem* fm_prev = 0;
    8000140c:	00000513          	li	a0,0

    while (fm && (size_t)fm < (size_t)start) {
    80001410:	00048a63          	beqz	s1,80001424 <sys_mem_free+0x48>
    80001414:	0124f863          	bgeu	s1,s2,80001424 <sys_mem_free+0x48>
        fm_prev = fm;
    80001418:	00048513          	mv	a0,s1
        fm = fm->next;
    8000141c:	0084b483          	ld	s1,8(s1)
    80001420:	ff1ff06f          	j	80001410 <sys_mem_free+0x34>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -2;
    80001424:	00e90733          	add	a4,s2,a4
    80001428:	00003697          	auipc	a3,0x3
    8000142c:	df86b683          	ld	a3,-520(a3) # 80004220 <HEAP_END_ADDR>
    80001430:	06e6e063          	bltu	a3,a4,80001490 <sys_mem_free+0xb4>
    80001434:	06e4e263          	bltu	s1,a4,80001498 <sys_mem_free+0xbc>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    80001438:	04050263          	beqz	a0,8000147c <sys_mem_free+0xa0>
    8000143c:	01253423          	sd	s2,8(a0)
    else fm_head = new_fm;
    new_fm->next = fm;
    80001440:	0097b023          	sd	s1,0(a5)

    try_merge(fm_prev, new_fm);
    80001444:	00090593          	mv	a1,s2
    80001448:	00000097          	auipc	ra,0x0
    8000144c:	e38080e7          	jalr	-456(ra) # 80001280 <try_merge>
    try_merge(new_fm, fm);
    80001450:	00048593          	mv	a1,s1
    80001454:	00090513          	mv	a0,s2
    80001458:	00000097          	auipc	ra,0x0
    8000145c:	e28080e7          	jalr	-472(ra) # 80001280 <try_merge>

    return 0;
    80001460:	00000513          	li	a0,0
    80001464:	01813083          	ld	ra,24(sp)
    80001468:	01013403          	ld	s0,16(sp)
    8000146c:	00813483          	ld	s1,8(sp)
    80001470:	00013903          	ld	s2,0(sp)
    80001474:	02010113          	addi	sp,sp,32
    80001478:	00008067          	ret
    else fm_head = new_fm;
    8000147c:	00003717          	auipc	a4,0x3
    80001480:	dd273a23          	sd	s2,-556(a4) # 80004250 <fm_head>
    80001484:	fbdff06f          	j	80001440 <sys_mem_free+0x64>
    if (!start) return -1;
    80001488:	fff00513          	li	a0,-1
    8000148c:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -2;
    80001490:	ffe00513          	li	a0,-2
    80001494:	fd1ff06f          	j	80001464 <sys_mem_free+0x88>
    80001498:	ffe00513          	li	a0,-2
    8000149c:	fc9ff06f          	j	80001464 <sys_mem_free+0x88>

00000000800014a0 <main>:
#include "../h/syscall_c.h"
#include "../lib/hw.h"
#include "../lib/console.h"
#include "../h/ABI/memory.h"

void main() {
    800014a0:	ff010113          	addi	sp,sp,-16
    800014a4:	00113423          	sd	ra,8(sp)
    800014a8:	00813023          	sd	s0,0(sp)
    800014ac:	01010413          	addi	s0,sp,16
    init_fm();
    800014b0:	00000097          	auipc	ra,0x0
    800014b4:	d98080e7          	jalr	-616(ra) # 80001248 <init_fm>

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    800014b8:	00000297          	auipc	t0,0x0
    800014bc:	b4828293          	addi	t0,t0,-1208 # 80001000 <trap_handler>
    asm volatile("csrw stvec, t0");
    800014c0:	10529073          	csrw	stvec,t0

    // prelazenje u korisnicki rezim
    void* stack = mem_alloc(DEFAULT_STACK_SIZE);
    800014c4:	00001537          	lui	a0,0x1
    800014c8:	00000097          	auipc	ra,0x0
    800014cc:	080080e7          	jalr	128(ra) # 80001548 <mem_alloc>
    stack = (char*)stack + DEFAULT_STACK_SIZE;
    800014d0:	000017b7          	lui	a5,0x1
    800014d4:	00f50533          	add	a0,a0,a5
    stack = (void*)(((uint64)stack/16) * 16);
    800014d8:	ff057513          	andi	a0,a0,-16
    asm volatile("mv sp, %0" : : "r"(stack));
    800014dc:	00050113          	mv	sp,a0

    asm volatile("la t0, userMain");
    800014e0:	00000297          	auipc	t0,0x0
    800014e4:	03028293          	addi	t0,t0,48 # 80001510 <userMain>
    asm volatile("csrw sepc, t0");
    800014e8:	14129073          	csrw	sepc,t0
    uint64 sstatus;
    asm volatile("csrr %0, sstatus" : "=r"(sstatus));
    800014ec:	100027f3          	csrr	a5,sstatus
    sstatus &= ~(1 << 8);
    800014f0:	eff7f793          	andi	a5,a5,-257
    //sstatus |= 1 << 8;
    sstatus |= 1 << 5;
    800014f4:	0207e793          	ori	a5,a5,32
    //sstatus &= ~(1 << 5);
    asm volatile("csrw sstatus, %0" : : "r"(sstatus));
    800014f8:	10079073          	csrw	sstatus,a5
    //asm volatile("auipc ra, 0x0");
    //asm volatile("addi ra, ra, 12");
    //asm volatile("csrw sie, zero");
    asm volatile("sret");
    800014fc:	10200073          	sret
}
    80001500:	00813083          	ld	ra,8(sp)
    80001504:	00013403          	ld	s0,0(sp)
    80001508:	01010113          	addi	sp,sp,16
    8000150c:	00008067          	ret

0000000080001510 <userMain>:

void userMain() {
    80001510:	ff010113          	addi	sp,sp,-16
    80001514:	00113423          	sd	ra,8(sp)
    80001518:	00813023          	sd	s0,0(sp)
    8000151c:	01010413          	addi	s0,sp,16
    __putc('h');
    80001520:	06800513          	li	a0,104
    80001524:	00002097          	auipc	ra,0x2
    80001528:	148080e7          	jalr	328(ra) # 8000366c <__putc>
    __putc('i');
    8000152c:	06900513          	li	a0,105
    80001530:	00002097          	auipc	ra,0x2
    80001534:	13c080e7          	jalr	316(ra) # 8000366c <__putc>
    __putc('\n');
    80001538:	00a00513          	li	a0,10
    8000153c:	00002097          	auipc	ra,0x2
    80001540:	130080e7          	jalr	304(ra) # 8000366c <__putc>

    while (1);
    80001544:	0000006f          	j	80001544 <userMain+0x34>

0000000080001548 <mem_alloc>:
#include "../h/syscall_c.h"

void* mem_alloc(size_t size) {
    80001548:	ff010113          	addi	sp,sp,-16
    8000154c:	00813423          	sd	s0,8(sp)
    80001550:	01010413          	addi	s0,sp,16
    size += 8; // dodaje se 8 bajtova za header
    80001554:	00850513          	addi	a0,a0,8 # 1008 <_entry-0x7fffeff8>
    size /= MEM_BLOCK_SIZE;
    80001558:	00655513          	srli	a0,a0,0x6

    asm volatile("li a0, 1");
    8000155c:	00100513          	li	a0,1
    asm volatile("mv a1, %0" : : "r"(size));
    80001560:	00050593          	mv	a1,a0
    asm volatile("ecall");
    80001564:	00000073          	ecall
    void* ret;
    asm volatile("mv %0, a0" : "=r"(ret));
    80001568:	00050513          	mv	a0,a0

    return ret;
}
    8000156c:	00813403          	ld	s0,8(sp)
    80001570:	01010113          	addi	sp,sp,16
    80001574:	00008067          	ret

0000000080001578 <mem_free>:

int mem_free(void* start) {
    80001578:	ff010113          	addi	sp,sp,-16
    8000157c:	00813423          	sd	s0,8(sp)
    80001580:	01010413          	addi	s0,sp,16
    asm volatile("li a0, 2");
    80001584:	00200513          	li	a0,2
    asm volatile("mv a1, %0" : : "r"(start));
    80001588:	00050593          	mv	a1,a0
    asm volatile("ecall");
    8000158c:	00000073          	ecall
    int ret;
    asm volatile("mv %0, a0" : "=r"(ret));
    80001590:	00050513          	mv	a0,a0

    return ret;
    80001594:	0005051b          	sext.w	a0,a0
    80001598:	00813403          	ld	s0,8(sp)
    8000159c:	01010113          	addi	sp,sp,16
    800015a0:	00008067          	ret

00000000800015a4 <start>:
    800015a4:	ff010113          	addi	sp,sp,-16
    800015a8:	00813423          	sd	s0,8(sp)
    800015ac:	01010413          	addi	s0,sp,16
    800015b0:	300027f3          	csrr	a5,mstatus
    800015b4:	ffffe737          	lui	a4,0xffffe
    800015b8:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff932f>
    800015bc:	00e7f7b3          	and	a5,a5,a4
    800015c0:	00001737          	lui	a4,0x1
    800015c4:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    800015c8:	00e7e7b3          	or	a5,a5,a4
    800015cc:	30079073          	csrw	mstatus,a5
    800015d0:	00000797          	auipc	a5,0x0
    800015d4:	16078793          	addi	a5,a5,352 # 80001730 <system_main>
    800015d8:	34179073          	csrw	mepc,a5
    800015dc:	00000793          	li	a5,0
    800015e0:	18079073          	csrw	satp,a5
    800015e4:	000107b7          	lui	a5,0x10
    800015e8:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    800015ec:	30279073          	csrw	medeleg,a5
    800015f0:	30379073          	csrw	mideleg,a5
    800015f4:	104027f3          	csrr	a5,sie
    800015f8:	2227e793          	ori	a5,a5,546
    800015fc:	10479073          	csrw	sie,a5
    80001600:	fff00793          	li	a5,-1
    80001604:	00a7d793          	srli	a5,a5,0xa
    80001608:	3b079073          	csrw	pmpaddr0,a5
    8000160c:	00f00793          	li	a5,15
    80001610:	3a079073          	csrw	pmpcfg0,a5
    80001614:	f14027f3          	csrr	a5,mhartid
    80001618:	0200c737          	lui	a4,0x200c
    8000161c:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80001620:	0007869b          	sext.w	a3,a5
    80001624:	00269713          	slli	a4,a3,0x2
    80001628:	000f4637          	lui	a2,0xf4
    8000162c:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80001630:	00d70733          	add	a4,a4,a3
    80001634:	0037979b          	slliw	a5,a5,0x3
    80001638:	020046b7          	lui	a3,0x2004
    8000163c:	00d787b3          	add	a5,a5,a3
    80001640:	00c585b3          	add	a1,a1,a2
    80001644:	00371693          	slli	a3,a4,0x3
    80001648:	00003717          	auipc	a4,0x3
    8000164c:	c3870713          	addi	a4,a4,-968 # 80004280 <timer_scratch>
    80001650:	00b7b023          	sd	a1,0(a5)
    80001654:	00d70733          	add	a4,a4,a3
    80001658:	00f73c23          	sd	a5,24(a4)
    8000165c:	02c73023          	sd	a2,32(a4)
    80001660:	34071073          	csrw	mscratch,a4
    80001664:	00000797          	auipc	a5,0x0
    80001668:	6ec78793          	addi	a5,a5,1772 # 80001d50 <timervec>
    8000166c:	30579073          	csrw	mtvec,a5
    80001670:	300027f3          	csrr	a5,mstatus
    80001674:	0087e793          	ori	a5,a5,8
    80001678:	30079073          	csrw	mstatus,a5
    8000167c:	304027f3          	csrr	a5,mie
    80001680:	0807e793          	ori	a5,a5,128
    80001684:	30479073          	csrw	mie,a5
    80001688:	f14027f3          	csrr	a5,mhartid
    8000168c:	0007879b          	sext.w	a5,a5
    80001690:	00078213          	mv	tp,a5
    80001694:	30200073          	mret
    80001698:	00813403          	ld	s0,8(sp)
    8000169c:	01010113          	addi	sp,sp,16
    800016a0:	00008067          	ret

00000000800016a4 <timerinit>:
    800016a4:	ff010113          	addi	sp,sp,-16
    800016a8:	00813423          	sd	s0,8(sp)
    800016ac:	01010413          	addi	s0,sp,16
    800016b0:	f14027f3          	csrr	a5,mhartid
    800016b4:	0200c737          	lui	a4,0x200c
    800016b8:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800016bc:	0007869b          	sext.w	a3,a5
    800016c0:	00269713          	slli	a4,a3,0x2
    800016c4:	000f4637          	lui	a2,0xf4
    800016c8:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800016cc:	00d70733          	add	a4,a4,a3
    800016d0:	0037979b          	slliw	a5,a5,0x3
    800016d4:	020046b7          	lui	a3,0x2004
    800016d8:	00d787b3          	add	a5,a5,a3
    800016dc:	00c585b3          	add	a1,a1,a2
    800016e0:	00371693          	slli	a3,a4,0x3
    800016e4:	00003717          	auipc	a4,0x3
    800016e8:	b9c70713          	addi	a4,a4,-1124 # 80004280 <timer_scratch>
    800016ec:	00b7b023          	sd	a1,0(a5)
    800016f0:	00d70733          	add	a4,a4,a3
    800016f4:	00f73c23          	sd	a5,24(a4)
    800016f8:	02c73023          	sd	a2,32(a4)
    800016fc:	34071073          	csrw	mscratch,a4
    80001700:	00000797          	auipc	a5,0x0
    80001704:	65078793          	addi	a5,a5,1616 # 80001d50 <timervec>
    80001708:	30579073          	csrw	mtvec,a5
    8000170c:	300027f3          	csrr	a5,mstatus
    80001710:	0087e793          	ori	a5,a5,8
    80001714:	30079073          	csrw	mstatus,a5
    80001718:	304027f3          	csrr	a5,mie
    8000171c:	0807e793          	ori	a5,a5,128
    80001720:	30479073          	csrw	mie,a5
    80001724:	00813403          	ld	s0,8(sp)
    80001728:	01010113          	addi	sp,sp,16
    8000172c:	00008067          	ret

0000000080001730 <system_main>:
    80001730:	fe010113          	addi	sp,sp,-32
    80001734:	00813823          	sd	s0,16(sp)
    80001738:	00913423          	sd	s1,8(sp)
    8000173c:	00113c23          	sd	ra,24(sp)
    80001740:	02010413          	addi	s0,sp,32
    80001744:	00000097          	auipc	ra,0x0
    80001748:	0c4080e7          	jalr	196(ra) # 80001808 <cpuid>
    8000174c:	00003497          	auipc	s1,0x3
    80001750:	b0c48493          	addi	s1,s1,-1268 # 80004258 <started>
    80001754:	02050263          	beqz	a0,80001778 <system_main+0x48>
    80001758:	0004a783          	lw	a5,0(s1)
    8000175c:	0007879b          	sext.w	a5,a5
    80001760:	fe078ce3          	beqz	a5,80001758 <system_main+0x28>
    80001764:	0ff0000f          	fence
    80001768:	00003517          	auipc	a0,0x3
    8000176c:	8e850513          	addi	a0,a0,-1816 # 80004050 <CONSOLE_STATUS+0x40>
    80001770:	00001097          	auipc	ra,0x1
    80001774:	a7c080e7          	jalr	-1412(ra) # 800021ec <panic>
    80001778:	00001097          	auipc	ra,0x1
    8000177c:	9d0080e7          	jalr	-1584(ra) # 80002148 <consoleinit>
    80001780:	00001097          	auipc	ra,0x1
    80001784:	15c080e7          	jalr	348(ra) # 800028dc <printfinit>
    80001788:	00003517          	auipc	a0,0x3
    8000178c:	9a850513          	addi	a0,a0,-1624 # 80004130 <CONSOLE_STATUS+0x120>
    80001790:	00001097          	auipc	ra,0x1
    80001794:	ab8080e7          	jalr	-1352(ra) # 80002248 <__printf>
    80001798:	00003517          	auipc	a0,0x3
    8000179c:	88850513          	addi	a0,a0,-1912 # 80004020 <CONSOLE_STATUS+0x10>
    800017a0:	00001097          	auipc	ra,0x1
    800017a4:	aa8080e7          	jalr	-1368(ra) # 80002248 <__printf>
    800017a8:	00003517          	auipc	a0,0x3
    800017ac:	98850513          	addi	a0,a0,-1656 # 80004130 <CONSOLE_STATUS+0x120>
    800017b0:	00001097          	auipc	ra,0x1
    800017b4:	a98080e7          	jalr	-1384(ra) # 80002248 <__printf>
    800017b8:	00001097          	auipc	ra,0x1
    800017bc:	4b0080e7          	jalr	1200(ra) # 80002c68 <kinit>
    800017c0:	00000097          	auipc	ra,0x0
    800017c4:	148080e7          	jalr	328(ra) # 80001908 <trapinit>
    800017c8:	00000097          	auipc	ra,0x0
    800017cc:	16c080e7          	jalr	364(ra) # 80001934 <trapinithart>
    800017d0:	00000097          	auipc	ra,0x0
    800017d4:	5c0080e7          	jalr	1472(ra) # 80001d90 <plicinit>
    800017d8:	00000097          	auipc	ra,0x0
    800017dc:	5e0080e7          	jalr	1504(ra) # 80001db8 <plicinithart>
    800017e0:	00000097          	auipc	ra,0x0
    800017e4:	078080e7          	jalr	120(ra) # 80001858 <userinit>
    800017e8:	0ff0000f          	fence
    800017ec:	00100793          	li	a5,1
    800017f0:	00003517          	auipc	a0,0x3
    800017f4:	84850513          	addi	a0,a0,-1976 # 80004038 <CONSOLE_STATUS+0x28>
    800017f8:	00f4a023          	sw	a5,0(s1)
    800017fc:	00001097          	auipc	ra,0x1
    80001800:	a4c080e7          	jalr	-1460(ra) # 80002248 <__printf>
    80001804:	0000006f          	j	80001804 <system_main+0xd4>

0000000080001808 <cpuid>:
    80001808:	ff010113          	addi	sp,sp,-16
    8000180c:	00813423          	sd	s0,8(sp)
    80001810:	01010413          	addi	s0,sp,16
    80001814:	00020513          	mv	a0,tp
    80001818:	00813403          	ld	s0,8(sp)
    8000181c:	0005051b          	sext.w	a0,a0
    80001820:	01010113          	addi	sp,sp,16
    80001824:	00008067          	ret

0000000080001828 <mycpu>:
    80001828:	ff010113          	addi	sp,sp,-16
    8000182c:	00813423          	sd	s0,8(sp)
    80001830:	01010413          	addi	s0,sp,16
    80001834:	00020793          	mv	a5,tp
    80001838:	00813403          	ld	s0,8(sp)
    8000183c:	0007879b          	sext.w	a5,a5
    80001840:	00779793          	slli	a5,a5,0x7
    80001844:	00004517          	auipc	a0,0x4
    80001848:	a6c50513          	addi	a0,a0,-1428 # 800052b0 <cpus>
    8000184c:	00f50533          	add	a0,a0,a5
    80001850:	01010113          	addi	sp,sp,16
    80001854:	00008067          	ret

0000000080001858 <userinit>:
    80001858:	ff010113          	addi	sp,sp,-16
    8000185c:	00813423          	sd	s0,8(sp)
    80001860:	01010413          	addi	s0,sp,16
    80001864:	00813403          	ld	s0,8(sp)
    80001868:	01010113          	addi	sp,sp,16
    8000186c:	00000317          	auipc	t1,0x0
    80001870:	c3430067          	jr	-972(t1) # 800014a0 <main>

0000000080001874 <either_copyout>:
    80001874:	ff010113          	addi	sp,sp,-16
    80001878:	00813023          	sd	s0,0(sp)
    8000187c:	00113423          	sd	ra,8(sp)
    80001880:	01010413          	addi	s0,sp,16
    80001884:	02051663          	bnez	a0,800018b0 <either_copyout+0x3c>
    80001888:	00058513          	mv	a0,a1
    8000188c:	00060593          	mv	a1,a2
    80001890:	0006861b          	sext.w	a2,a3
    80001894:	00002097          	auipc	ra,0x2
    80001898:	c60080e7          	jalr	-928(ra) # 800034f4 <__memmove>
    8000189c:	00813083          	ld	ra,8(sp)
    800018a0:	00013403          	ld	s0,0(sp)
    800018a4:	00000513          	li	a0,0
    800018a8:	01010113          	addi	sp,sp,16
    800018ac:	00008067          	ret
    800018b0:	00002517          	auipc	a0,0x2
    800018b4:	7c850513          	addi	a0,a0,1992 # 80004078 <CONSOLE_STATUS+0x68>
    800018b8:	00001097          	auipc	ra,0x1
    800018bc:	934080e7          	jalr	-1740(ra) # 800021ec <panic>

00000000800018c0 <either_copyin>:
    800018c0:	ff010113          	addi	sp,sp,-16
    800018c4:	00813023          	sd	s0,0(sp)
    800018c8:	00113423          	sd	ra,8(sp)
    800018cc:	01010413          	addi	s0,sp,16
    800018d0:	02059463          	bnez	a1,800018f8 <either_copyin+0x38>
    800018d4:	00060593          	mv	a1,a2
    800018d8:	0006861b          	sext.w	a2,a3
    800018dc:	00002097          	auipc	ra,0x2
    800018e0:	c18080e7          	jalr	-1000(ra) # 800034f4 <__memmove>
    800018e4:	00813083          	ld	ra,8(sp)
    800018e8:	00013403          	ld	s0,0(sp)
    800018ec:	00000513          	li	a0,0
    800018f0:	01010113          	addi	sp,sp,16
    800018f4:	00008067          	ret
    800018f8:	00002517          	auipc	a0,0x2
    800018fc:	7a850513          	addi	a0,a0,1960 # 800040a0 <CONSOLE_STATUS+0x90>
    80001900:	00001097          	auipc	ra,0x1
    80001904:	8ec080e7          	jalr	-1812(ra) # 800021ec <panic>

0000000080001908 <trapinit>:
    80001908:	ff010113          	addi	sp,sp,-16
    8000190c:	00813423          	sd	s0,8(sp)
    80001910:	01010413          	addi	s0,sp,16
    80001914:	00813403          	ld	s0,8(sp)
    80001918:	00002597          	auipc	a1,0x2
    8000191c:	7b058593          	addi	a1,a1,1968 # 800040c8 <CONSOLE_STATUS+0xb8>
    80001920:	00004517          	auipc	a0,0x4
    80001924:	a1050513          	addi	a0,a0,-1520 # 80005330 <tickslock>
    80001928:	01010113          	addi	sp,sp,16
    8000192c:	00001317          	auipc	t1,0x1
    80001930:	5cc30067          	jr	1484(t1) # 80002ef8 <initlock>

0000000080001934 <trapinithart>:
    80001934:	ff010113          	addi	sp,sp,-16
    80001938:	00813423          	sd	s0,8(sp)
    8000193c:	01010413          	addi	s0,sp,16
    80001940:	00000797          	auipc	a5,0x0
    80001944:	30078793          	addi	a5,a5,768 # 80001c40 <kernelvec>
    80001948:	10579073          	csrw	stvec,a5
    8000194c:	00813403          	ld	s0,8(sp)
    80001950:	01010113          	addi	sp,sp,16
    80001954:	00008067          	ret

0000000080001958 <usertrap>:
    80001958:	ff010113          	addi	sp,sp,-16
    8000195c:	00813423          	sd	s0,8(sp)
    80001960:	01010413          	addi	s0,sp,16
    80001964:	00813403          	ld	s0,8(sp)
    80001968:	01010113          	addi	sp,sp,16
    8000196c:	00008067          	ret

0000000080001970 <usertrapret>:
    80001970:	ff010113          	addi	sp,sp,-16
    80001974:	00813423          	sd	s0,8(sp)
    80001978:	01010413          	addi	s0,sp,16
    8000197c:	00813403          	ld	s0,8(sp)
    80001980:	01010113          	addi	sp,sp,16
    80001984:	00008067          	ret

0000000080001988 <kerneltrap>:
    80001988:	fe010113          	addi	sp,sp,-32
    8000198c:	00813823          	sd	s0,16(sp)
    80001990:	00113c23          	sd	ra,24(sp)
    80001994:	00913423          	sd	s1,8(sp)
    80001998:	02010413          	addi	s0,sp,32
    8000199c:	142025f3          	csrr	a1,scause
    800019a0:	100027f3          	csrr	a5,sstatus
    800019a4:	0027f793          	andi	a5,a5,2
    800019a8:	10079c63          	bnez	a5,80001ac0 <kerneltrap+0x138>
    800019ac:	142027f3          	csrr	a5,scause
    800019b0:	0207ce63          	bltz	a5,800019ec <kerneltrap+0x64>
    800019b4:	00002517          	auipc	a0,0x2
    800019b8:	75c50513          	addi	a0,a0,1884 # 80004110 <CONSOLE_STATUS+0x100>
    800019bc:	00001097          	auipc	ra,0x1
    800019c0:	88c080e7          	jalr	-1908(ra) # 80002248 <__printf>
    800019c4:	141025f3          	csrr	a1,sepc
    800019c8:	14302673          	csrr	a2,stval
    800019cc:	00002517          	auipc	a0,0x2
    800019d0:	75450513          	addi	a0,a0,1876 # 80004120 <CONSOLE_STATUS+0x110>
    800019d4:	00001097          	auipc	ra,0x1
    800019d8:	874080e7          	jalr	-1932(ra) # 80002248 <__printf>
    800019dc:	00002517          	auipc	a0,0x2
    800019e0:	75c50513          	addi	a0,a0,1884 # 80004138 <CONSOLE_STATUS+0x128>
    800019e4:	00001097          	auipc	ra,0x1
    800019e8:	808080e7          	jalr	-2040(ra) # 800021ec <panic>
    800019ec:	0ff7f713          	andi	a4,a5,255
    800019f0:	00900693          	li	a3,9
    800019f4:	04d70063          	beq	a4,a3,80001a34 <kerneltrap+0xac>
    800019f8:	fff00713          	li	a4,-1
    800019fc:	03f71713          	slli	a4,a4,0x3f
    80001a00:	00170713          	addi	a4,a4,1
    80001a04:	fae798e3          	bne	a5,a4,800019b4 <kerneltrap+0x2c>
    80001a08:	00000097          	auipc	ra,0x0
    80001a0c:	e00080e7          	jalr	-512(ra) # 80001808 <cpuid>
    80001a10:	06050663          	beqz	a0,80001a7c <kerneltrap+0xf4>
    80001a14:	144027f3          	csrr	a5,sip
    80001a18:	ffd7f793          	andi	a5,a5,-3
    80001a1c:	14479073          	csrw	sip,a5
    80001a20:	01813083          	ld	ra,24(sp)
    80001a24:	01013403          	ld	s0,16(sp)
    80001a28:	00813483          	ld	s1,8(sp)
    80001a2c:	02010113          	addi	sp,sp,32
    80001a30:	00008067          	ret
    80001a34:	00000097          	auipc	ra,0x0
    80001a38:	3d0080e7          	jalr	976(ra) # 80001e04 <plic_claim>
    80001a3c:	00a00793          	li	a5,10
    80001a40:	00050493          	mv	s1,a0
    80001a44:	06f50863          	beq	a0,a5,80001ab4 <kerneltrap+0x12c>
    80001a48:	fc050ce3          	beqz	a0,80001a20 <kerneltrap+0x98>
    80001a4c:	00050593          	mv	a1,a0
    80001a50:	00002517          	auipc	a0,0x2
    80001a54:	6a050513          	addi	a0,a0,1696 # 800040f0 <CONSOLE_STATUS+0xe0>
    80001a58:	00000097          	auipc	ra,0x0
    80001a5c:	7f0080e7          	jalr	2032(ra) # 80002248 <__printf>
    80001a60:	01013403          	ld	s0,16(sp)
    80001a64:	01813083          	ld	ra,24(sp)
    80001a68:	00048513          	mv	a0,s1
    80001a6c:	00813483          	ld	s1,8(sp)
    80001a70:	02010113          	addi	sp,sp,32
    80001a74:	00000317          	auipc	t1,0x0
    80001a78:	3c830067          	jr	968(t1) # 80001e3c <plic_complete>
    80001a7c:	00004517          	auipc	a0,0x4
    80001a80:	8b450513          	addi	a0,a0,-1868 # 80005330 <tickslock>
    80001a84:	00001097          	auipc	ra,0x1
    80001a88:	498080e7          	jalr	1176(ra) # 80002f1c <acquire>
    80001a8c:	00002717          	auipc	a4,0x2
    80001a90:	7d070713          	addi	a4,a4,2000 # 8000425c <ticks>
    80001a94:	00072783          	lw	a5,0(a4)
    80001a98:	00004517          	auipc	a0,0x4
    80001a9c:	89850513          	addi	a0,a0,-1896 # 80005330 <tickslock>
    80001aa0:	0017879b          	addiw	a5,a5,1
    80001aa4:	00f72023          	sw	a5,0(a4)
    80001aa8:	00001097          	auipc	ra,0x1
    80001aac:	540080e7          	jalr	1344(ra) # 80002fe8 <release>
    80001ab0:	f65ff06f          	j	80001a14 <kerneltrap+0x8c>
    80001ab4:	00001097          	auipc	ra,0x1
    80001ab8:	09c080e7          	jalr	156(ra) # 80002b50 <uartintr>
    80001abc:	fa5ff06f          	j	80001a60 <kerneltrap+0xd8>
    80001ac0:	00002517          	auipc	a0,0x2
    80001ac4:	61050513          	addi	a0,a0,1552 # 800040d0 <CONSOLE_STATUS+0xc0>
    80001ac8:	00000097          	auipc	ra,0x0
    80001acc:	724080e7          	jalr	1828(ra) # 800021ec <panic>

0000000080001ad0 <clockintr>:
    80001ad0:	fe010113          	addi	sp,sp,-32
    80001ad4:	00813823          	sd	s0,16(sp)
    80001ad8:	00913423          	sd	s1,8(sp)
    80001adc:	00113c23          	sd	ra,24(sp)
    80001ae0:	02010413          	addi	s0,sp,32
    80001ae4:	00004497          	auipc	s1,0x4
    80001ae8:	84c48493          	addi	s1,s1,-1972 # 80005330 <tickslock>
    80001aec:	00048513          	mv	a0,s1
    80001af0:	00001097          	auipc	ra,0x1
    80001af4:	42c080e7          	jalr	1068(ra) # 80002f1c <acquire>
    80001af8:	00002717          	auipc	a4,0x2
    80001afc:	76470713          	addi	a4,a4,1892 # 8000425c <ticks>
    80001b00:	00072783          	lw	a5,0(a4)
    80001b04:	01013403          	ld	s0,16(sp)
    80001b08:	01813083          	ld	ra,24(sp)
    80001b0c:	00048513          	mv	a0,s1
    80001b10:	0017879b          	addiw	a5,a5,1
    80001b14:	00813483          	ld	s1,8(sp)
    80001b18:	00f72023          	sw	a5,0(a4)
    80001b1c:	02010113          	addi	sp,sp,32
    80001b20:	00001317          	auipc	t1,0x1
    80001b24:	4c830067          	jr	1224(t1) # 80002fe8 <release>

0000000080001b28 <devintr>:
    80001b28:	142027f3          	csrr	a5,scause
    80001b2c:	00000513          	li	a0,0
    80001b30:	0007c463          	bltz	a5,80001b38 <devintr+0x10>
    80001b34:	00008067          	ret
    80001b38:	fe010113          	addi	sp,sp,-32
    80001b3c:	00813823          	sd	s0,16(sp)
    80001b40:	00113c23          	sd	ra,24(sp)
    80001b44:	00913423          	sd	s1,8(sp)
    80001b48:	02010413          	addi	s0,sp,32
    80001b4c:	0ff7f713          	andi	a4,a5,255
    80001b50:	00900693          	li	a3,9
    80001b54:	04d70c63          	beq	a4,a3,80001bac <devintr+0x84>
    80001b58:	fff00713          	li	a4,-1
    80001b5c:	03f71713          	slli	a4,a4,0x3f
    80001b60:	00170713          	addi	a4,a4,1
    80001b64:	00e78c63          	beq	a5,a4,80001b7c <devintr+0x54>
    80001b68:	01813083          	ld	ra,24(sp)
    80001b6c:	01013403          	ld	s0,16(sp)
    80001b70:	00813483          	ld	s1,8(sp)
    80001b74:	02010113          	addi	sp,sp,32
    80001b78:	00008067          	ret
    80001b7c:	00000097          	auipc	ra,0x0
    80001b80:	c8c080e7          	jalr	-884(ra) # 80001808 <cpuid>
    80001b84:	06050663          	beqz	a0,80001bf0 <devintr+0xc8>
    80001b88:	144027f3          	csrr	a5,sip
    80001b8c:	ffd7f793          	andi	a5,a5,-3
    80001b90:	14479073          	csrw	sip,a5
    80001b94:	01813083          	ld	ra,24(sp)
    80001b98:	01013403          	ld	s0,16(sp)
    80001b9c:	00813483          	ld	s1,8(sp)
    80001ba0:	00200513          	li	a0,2
    80001ba4:	02010113          	addi	sp,sp,32
    80001ba8:	00008067          	ret
    80001bac:	00000097          	auipc	ra,0x0
    80001bb0:	258080e7          	jalr	600(ra) # 80001e04 <plic_claim>
    80001bb4:	00a00793          	li	a5,10
    80001bb8:	00050493          	mv	s1,a0
    80001bbc:	06f50663          	beq	a0,a5,80001c28 <devintr+0x100>
    80001bc0:	00100513          	li	a0,1
    80001bc4:	fa0482e3          	beqz	s1,80001b68 <devintr+0x40>
    80001bc8:	00048593          	mv	a1,s1
    80001bcc:	00002517          	auipc	a0,0x2
    80001bd0:	52450513          	addi	a0,a0,1316 # 800040f0 <CONSOLE_STATUS+0xe0>
    80001bd4:	00000097          	auipc	ra,0x0
    80001bd8:	674080e7          	jalr	1652(ra) # 80002248 <__printf>
    80001bdc:	00048513          	mv	a0,s1
    80001be0:	00000097          	auipc	ra,0x0
    80001be4:	25c080e7          	jalr	604(ra) # 80001e3c <plic_complete>
    80001be8:	00100513          	li	a0,1
    80001bec:	f7dff06f          	j	80001b68 <devintr+0x40>
    80001bf0:	00003517          	auipc	a0,0x3
    80001bf4:	74050513          	addi	a0,a0,1856 # 80005330 <tickslock>
    80001bf8:	00001097          	auipc	ra,0x1
    80001bfc:	324080e7          	jalr	804(ra) # 80002f1c <acquire>
    80001c00:	00002717          	auipc	a4,0x2
    80001c04:	65c70713          	addi	a4,a4,1628 # 8000425c <ticks>
    80001c08:	00072783          	lw	a5,0(a4)
    80001c0c:	00003517          	auipc	a0,0x3
    80001c10:	72450513          	addi	a0,a0,1828 # 80005330 <tickslock>
    80001c14:	0017879b          	addiw	a5,a5,1
    80001c18:	00f72023          	sw	a5,0(a4)
    80001c1c:	00001097          	auipc	ra,0x1
    80001c20:	3cc080e7          	jalr	972(ra) # 80002fe8 <release>
    80001c24:	f65ff06f          	j	80001b88 <devintr+0x60>
    80001c28:	00001097          	auipc	ra,0x1
    80001c2c:	f28080e7          	jalr	-216(ra) # 80002b50 <uartintr>
    80001c30:	fadff06f          	j	80001bdc <devintr+0xb4>
	...

0000000080001c40 <kernelvec>:
    80001c40:	f0010113          	addi	sp,sp,-256
    80001c44:	00113023          	sd	ra,0(sp)
    80001c48:	00213423          	sd	sp,8(sp)
    80001c4c:	00313823          	sd	gp,16(sp)
    80001c50:	00413c23          	sd	tp,24(sp)
    80001c54:	02513023          	sd	t0,32(sp)
    80001c58:	02613423          	sd	t1,40(sp)
    80001c5c:	02713823          	sd	t2,48(sp)
    80001c60:	02813c23          	sd	s0,56(sp)
    80001c64:	04913023          	sd	s1,64(sp)
    80001c68:	04a13423          	sd	a0,72(sp)
    80001c6c:	04b13823          	sd	a1,80(sp)
    80001c70:	04c13c23          	sd	a2,88(sp)
    80001c74:	06d13023          	sd	a3,96(sp)
    80001c78:	06e13423          	sd	a4,104(sp)
    80001c7c:	06f13823          	sd	a5,112(sp)
    80001c80:	07013c23          	sd	a6,120(sp)
    80001c84:	09113023          	sd	a7,128(sp)
    80001c88:	09213423          	sd	s2,136(sp)
    80001c8c:	09313823          	sd	s3,144(sp)
    80001c90:	09413c23          	sd	s4,152(sp)
    80001c94:	0b513023          	sd	s5,160(sp)
    80001c98:	0b613423          	sd	s6,168(sp)
    80001c9c:	0b713823          	sd	s7,176(sp)
    80001ca0:	0b813c23          	sd	s8,184(sp)
    80001ca4:	0d913023          	sd	s9,192(sp)
    80001ca8:	0da13423          	sd	s10,200(sp)
    80001cac:	0db13823          	sd	s11,208(sp)
    80001cb0:	0dc13c23          	sd	t3,216(sp)
    80001cb4:	0fd13023          	sd	t4,224(sp)
    80001cb8:	0fe13423          	sd	t5,232(sp)
    80001cbc:	0ff13823          	sd	t6,240(sp)
    80001cc0:	cc9ff0ef          	jal	ra,80001988 <kerneltrap>
    80001cc4:	00013083          	ld	ra,0(sp)
    80001cc8:	00813103          	ld	sp,8(sp)
    80001ccc:	01013183          	ld	gp,16(sp)
    80001cd0:	02013283          	ld	t0,32(sp)
    80001cd4:	02813303          	ld	t1,40(sp)
    80001cd8:	03013383          	ld	t2,48(sp)
    80001cdc:	03813403          	ld	s0,56(sp)
    80001ce0:	04013483          	ld	s1,64(sp)
    80001ce4:	04813503          	ld	a0,72(sp)
    80001ce8:	05013583          	ld	a1,80(sp)
    80001cec:	05813603          	ld	a2,88(sp)
    80001cf0:	06013683          	ld	a3,96(sp)
    80001cf4:	06813703          	ld	a4,104(sp)
    80001cf8:	07013783          	ld	a5,112(sp)
    80001cfc:	07813803          	ld	a6,120(sp)
    80001d00:	08013883          	ld	a7,128(sp)
    80001d04:	08813903          	ld	s2,136(sp)
    80001d08:	09013983          	ld	s3,144(sp)
    80001d0c:	09813a03          	ld	s4,152(sp)
    80001d10:	0a013a83          	ld	s5,160(sp)
    80001d14:	0a813b03          	ld	s6,168(sp)
    80001d18:	0b013b83          	ld	s7,176(sp)
    80001d1c:	0b813c03          	ld	s8,184(sp)
    80001d20:	0c013c83          	ld	s9,192(sp)
    80001d24:	0c813d03          	ld	s10,200(sp)
    80001d28:	0d013d83          	ld	s11,208(sp)
    80001d2c:	0d813e03          	ld	t3,216(sp)
    80001d30:	0e013e83          	ld	t4,224(sp)
    80001d34:	0e813f03          	ld	t5,232(sp)
    80001d38:	0f013f83          	ld	t6,240(sp)
    80001d3c:	10010113          	addi	sp,sp,256
    80001d40:	10200073          	sret
    80001d44:	00000013          	nop
    80001d48:	00000013          	nop
    80001d4c:	00000013          	nop

0000000080001d50 <timervec>:
    80001d50:	34051573          	csrrw	a0,mscratch,a0
    80001d54:	00b53023          	sd	a1,0(a0)
    80001d58:	00c53423          	sd	a2,8(a0)
    80001d5c:	00d53823          	sd	a3,16(a0)
    80001d60:	01853583          	ld	a1,24(a0)
    80001d64:	02053603          	ld	a2,32(a0)
    80001d68:	0005b683          	ld	a3,0(a1)
    80001d6c:	00c686b3          	add	a3,a3,a2
    80001d70:	00d5b023          	sd	a3,0(a1)
    80001d74:	00200593          	li	a1,2
    80001d78:	14459073          	csrw	sip,a1
    80001d7c:	01053683          	ld	a3,16(a0)
    80001d80:	00853603          	ld	a2,8(a0)
    80001d84:	00053583          	ld	a1,0(a0)
    80001d88:	34051573          	csrrw	a0,mscratch,a0
    80001d8c:	30200073          	mret

0000000080001d90 <plicinit>:
    80001d90:	ff010113          	addi	sp,sp,-16
    80001d94:	00813423          	sd	s0,8(sp)
    80001d98:	01010413          	addi	s0,sp,16
    80001d9c:	00813403          	ld	s0,8(sp)
    80001da0:	0c0007b7          	lui	a5,0xc000
    80001da4:	00100713          	li	a4,1
    80001da8:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80001dac:	00e7a223          	sw	a4,4(a5)
    80001db0:	01010113          	addi	sp,sp,16
    80001db4:	00008067          	ret

0000000080001db8 <plicinithart>:
    80001db8:	ff010113          	addi	sp,sp,-16
    80001dbc:	00813023          	sd	s0,0(sp)
    80001dc0:	00113423          	sd	ra,8(sp)
    80001dc4:	01010413          	addi	s0,sp,16
    80001dc8:	00000097          	auipc	ra,0x0
    80001dcc:	a40080e7          	jalr	-1472(ra) # 80001808 <cpuid>
    80001dd0:	0085171b          	slliw	a4,a0,0x8
    80001dd4:	0c0027b7          	lui	a5,0xc002
    80001dd8:	00e787b3          	add	a5,a5,a4
    80001ddc:	40200713          	li	a4,1026
    80001de0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80001de4:	00813083          	ld	ra,8(sp)
    80001de8:	00013403          	ld	s0,0(sp)
    80001dec:	00d5151b          	slliw	a0,a0,0xd
    80001df0:	0c2017b7          	lui	a5,0xc201
    80001df4:	00a78533          	add	a0,a5,a0
    80001df8:	00052023          	sw	zero,0(a0)
    80001dfc:	01010113          	addi	sp,sp,16
    80001e00:	00008067          	ret

0000000080001e04 <plic_claim>:
    80001e04:	ff010113          	addi	sp,sp,-16
    80001e08:	00813023          	sd	s0,0(sp)
    80001e0c:	00113423          	sd	ra,8(sp)
    80001e10:	01010413          	addi	s0,sp,16
    80001e14:	00000097          	auipc	ra,0x0
    80001e18:	9f4080e7          	jalr	-1548(ra) # 80001808 <cpuid>
    80001e1c:	00813083          	ld	ra,8(sp)
    80001e20:	00013403          	ld	s0,0(sp)
    80001e24:	00d5151b          	slliw	a0,a0,0xd
    80001e28:	0c2017b7          	lui	a5,0xc201
    80001e2c:	00a78533          	add	a0,a5,a0
    80001e30:	00452503          	lw	a0,4(a0)
    80001e34:	01010113          	addi	sp,sp,16
    80001e38:	00008067          	ret

0000000080001e3c <plic_complete>:
    80001e3c:	fe010113          	addi	sp,sp,-32
    80001e40:	00813823          	sd	s0,16(sp)
    80001e44:	00913423          	sd	s1,8(sp)
    80001e48:	00113c23          	sd	ra,24(sp)
    80001e4c:	02010413          	addi	s0,sp,32
    80001e50:	00050493          	mv	s1,a0
    80001e54:	00000097          	auipc	ra,0x0
    80001e58:	9b4080e7          	jalr	-1612(ra) # 80001808 <cpuid>
    80001e5c:	01813083          	ld	ra,24(sp)
    80001e60:	01013403          	ld	s0,16(sp)
    80001e64:	00d5179b          	slliw	a5,a0,0xd
    80001e68:	0c201737          	lui	a4,0xc201
    80001e6c:	00f707b3          	add	a5,a4,a5
    80001e70:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80001e74:	00813483          	ld	s1,8(sp)
    80001e78:	02010113          	addi	sp,sp,32
    80001e7c:	00008067          	ret

0000000080001e80 <consolewrite>:
    80001e80:	fb010113          	addi	sp,sp,-80
    80001e84:	04813023          	sd	s0,64(sp)
    80001e88:	04113423          	sd	ra,72(sp)
    80001e8c:	02913c23          	sd	s1,56(sp)
    80001e90:	03213823          	sd	s2,48(sp)
    80001e94:	03313423          	sd	s3,40(sp)
    80001e98:	03413023          	sd	s4,32(sp)
    80001e9c:	01513c23          	sd	s5,24(sp)
    80001ea0:	05010413          	addi	s0,sp,80
    80001ea4:	06c05c63          	blez	a2,80001f1c <consolewrite+0x9c>
    80001ea8:	00060993          	mv	s3,a2
    80001eac:	00050a13          	mv	s4,a0
    80001eb0:	00058493          	mv	s1,a1
    80001eb4:	00000913          	li	s2,0
    80001eb8:	fff00a93          	li	s5,-1
    80001ebc:	01c0006f          	j	80001ed8 <consolewrite+0x58>
    80001ec0:	fbf44503          	lbu	a0,-65(s0)
    80001ec4:	0019091b          	addiw	s2,s2,1
    80001ec8:	00148493          	addi	s1,s1,1
    80001ecc:	00001097          	auipc	ra,0x1
    80001ed0:	a9c080e7          	jalr	-1380(ra) # 80002968 <uartputc>
    80001ed4:	03298063          	beq	s3,s2,80001ef4 <consolewrite+0x74>
    80001ed8:	00048613          	mv	a2,s1
    80001edc:	00100693          	li	a3,1
    80001ee0:	000a0593          	mv	a1,s4
    80001ee4:	fbf40513          	addi	a0,s0,-65
    80001ee8:	00000097          	auipc	ra,0x0
    80001eec:	9d8080e7          	jalr	-1576(ra) # 800018c0 <either_copyin>
    80001ef0:	fd5518e3          	bne	a0,s5,80001ec0 <consolewrite+0x40>
    80001ef4:	04813083          	ld	ra,72(sp)
    80001ef8:	04013403          	ld	s0,64(sp)
    80001efc:	03813483          	ld	s1,56(sp)
    80001f00:	02813983          	ld	s3,40(sp)
    80001f04:	02013a03          	ld	s4,32(sp)
    80001f08:	01813a83          	ld	s5,24(sp)
    80001f0c:	00090513          	mv	a0,s2
    80001f10:	03013903          	ld	s2,48(sp)
    80001f14:	05010113          	addi	sp,sp,80
    80001f18:	00008067          	ret
    80001f1c:	00000913          	li	s2,0
    80001f20:	fd5ff06f          	j	80001ef4 <consolewrite+0x74>

0000000080001f24 <consoleread>:
    80001f24:	f9010113          	addi	sp,sp,-112
    80001f28:	06813023          	sd	s0,96(sp)
    80001f2c:	04913c23          	sd	s1,88(sp)
    80001f30:	05213823          	sd	s2,80(sp)
    80001f34:	05313423          	sd	s3,72(sp)
    80001f38:	05413023          	sd	s4,64(sp)
    80001f3c:	03513c23          	sd	s5,56(sp)
    80001f40:	03613823          	sd	s6,48(sp)
    80001f44:	03713423          	sd	s7,40(sp)
    80001f48:	03813023          	sd	s8,32(sp)
    80001f4c:	06113423          	sd	ra,104(sp)
    80001f50:	01913c23          	sd	s9,24(sp)
    80001f54:	07010413          	addi	s0,sp,112
    80001f58:	00060b93          	mv	s7,a2
    80001f5c:	00050913          	mv	s2,a0
    80001f60:	00058c13          	mv	s8,a1
    80001f64:	00060b1b          	sext.w	s6,a2
    80001f68:	00003497          	auipc	s1,0x3
    80001f6c:	3e048493          	addi	s1,s1,992 # 80005348 <cons>
    80001f70:	00400993          	li	s3,4
    80001f74:	fff00a13          	li	s4,-1
    80001f78:	00a00a93          	li	s5,10
    80001f7c:	05705e63          	blez	s7,80001fd8 <consoleread+0xb4>
    80001f80:	09c4a703          	lw	a4,156(s1)
    80001f84:	0984a783          	lw	a5,152(s1)
    80001f88:	0007071b          	sext.w	a4,a4
    80001f8c:	08e78463          	beq	a5,a4,80002014 <consoleread+0xf0>
    80001f90:	07f7f713          	andi	a4,a5,127
    80001f94:	00e48733          	add	a4,s1,a4
    80001f98:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80001f9c:	0017869b          	addiw	a3,a5,1
    80001fa0:	08d4ac23          	sw	a3,152(s1)
    80001fa4:	00070c9b          	sext.w	s9,a4
    80001fa8:	0b370663          	beq	a4,s3,80002054 <consoleread+0x130>
    80001fac:	00100693          	li	a3,1
    80001fb0:	f9f40613          	addi	a2,s0,-97
    80001fb4:	000c0593          	mv	a1,s8
    80001fb8:	00090513          	mv	a0,s2
    80001fbc:	f8e40fa3          	sb	a4,-97(s0)
    80001fc0:	00000097          	auipc	ra,0x0
    80001fc4:	8b4080e7          	jalr	-1868(ra) # 80001874 <either_copyout>
    80001fc8:	01450863          	beq	a0,s4,80001fd8 <consoleread+0xb4>
    80001fcc:	001c0c13          	addi	s8,s8,1
    80001fd0:	fffb8b9b          	addiw	s7,s7,-1
    80001fd4:	fb5c94e3          	bne	s9,s5,80001f7c <consoleread+0x58>
    80001fd8:	000b851b          	sext.w	a0,s7
    80001fdc:	06813083          	ld	ra,104(sp)
    80001fe0:	06013403          	ld	s0,96(sp)
    80001fe4:	05813483          	ld	s1,88(sp)
    80001fe8:	05013903          	ld	s2,80(sp)
    80001fec:	04813983          	ld	s3,72(sp)
    80001ff0:	04013a03          	ld	s4,64(sp)
    80001ff4:	03813a83          	ld	s5,56(sp)
    80001ff8:	02813b83          	ld	s7,40(sp)
    80001ffc:	02013c03          	ld	s8,32(sp)
    80002000:	01813c83          	ld	s9,24(sp)
    80002004:	40ab053b          	subw	a0,s6,a0
    80002008:	03013b03          	ld	s6,48(sp)
    8000200c:	07010113          	addi	sp,sp,112
    80002010:	00008067          	ret
    80002014:	00001097          	auipc	ra,0x1
    80002018:	1d8080e7          	jalr	472(ra) # 800031ec <push_on>
    8000201c:	0984a703          	lw	a4,152(s1)
    80002020:	09c4a783          	lw	a5,156(s1)
    80002024:	0007879b          	sext.w	a5,a5
    80002028:	fef70ce3          	beq	a4,a5,80002020 <consoleread+0xfc>
    8000202c:	00001097          	auipc	ra,0x1
    80002030:	234080e7          	jalr	564(ra) # 80003260 <pop_on>
    80002034:	0984a783          	lw	a5,152(s1)
    80002038:	07f7f713          	andi	a4,a5,127
    8000203c:	00e48733          	add	a4,s1,a4
    80002040:	01874703          	lbu	a4,24(a4)
    80002044:	0017869b          	addiw	a3,a5,1
    80002048:	08d4ac23          	sw	a3,152(s1)
    8000204c:	00070c9b          	sext.w	s9,a4
    80002050:	f5371ee3          	bne	a4,s3,80001fac <consoleread+0x88>
    80002054:	000b851b          	sext.w	a0,s7
    80002058:	f96bf2e3          	bgeu	s7,s6,80001fdc <consoleread+0xb8>
    8000205c:	08f4ac23          	sw	a5,152(s1)
    80002060:	f7dff06f          	j	80001fdc <consoleread+0xb8>

0000000080002064 <consputc>:
    80002064:	10000793          	li	a5,256
    80002068:	00f50663          	beq	a0,a5,80002074 <consputc+0x10>
    8000206c:	00001317          	auipc	t1,0x1
    80002070:	9f430067          	jr	-1548(t1) # 80002a60 <uartputc_sync>
    80002074:	ff010113          	addi	sp,sp,-16
    80002078:	00113423          	sd	ra,8(sp)
    8000207c:	00813023          	sd	s0,0(sp)
    80002080:	01010413          	addi	s0,sp,16
    80002084:	00800513          	li	a0,8
    80002088:	00001097          	auipc	ra,0x1
    8000208c:	9d8080e7          	jalr	-1576(ra) # 80002a60 <uartputc_sync>
    80002090:	02000513          	li	a0,32
    80002094:	00001097          	auipc	ra,0x1
    80002098:	9cc080e7          	jalr	-1588(ra) # 80002a60 <uartputc_sync>
    8000209c:	00013403          	ld	s0,0(sp)
    800020a0:	00813083          	ld	ra,8(sp)
    800020a4:	00800513          	li	a0,8
    800020a8:	01010113          	addi	sp,sp,16
    800020ac:	00001317          	auipc	t1,0x1
    800020b0:	9b430067          	jr	-1612(t1) # 80002a60 <uartputc_sync>

00000000800020b4 <consoleintr>:
    800020b4:	fe010113          	addi	sp,sp,-32
    800020b8:	00813823          	sd	s0,16(sp)
    800020bc:	00913423          	sd	s1,8(sp)
    800020c0:	01213023          	sd	s2,0(sp)
    800020c4:	00113c23          	sd	ra,24(sp)
    800020c8:	02010413          	addi	s0,sp,32
    800020cc:	00003917          	auipc	s2,0x3
    800020d0:	27c90913          	addi	s2,s2,636 # 80005348 <cons>
    800020d4:	00050493          	mv	s1,a0
    800020d8:	00090513          	mv	a0,s2
    800020dc:	00001097          	auipc	ra,0x1
    800020e0:	e40080e7          	jalr	-448(ra) # 80002f1c <acquire>
    800020e4:	02048c63          	beqz	s1,8000211c <consoleintr+0x68>
    800020e8:	0a092783          	lw	a5,160(s2)
    800020ec:	09892703          	lw	a4,152(s2)
    800020f0:	07f00693          	li	a3,127
    800020f4:	40e7873b          	subw	a4,a5,a4
    800020f8:	02e6e263          	bltu	a3,a4,8000211c <consoleintr+0x68>
    800020fc:	00d00713          	li	a4,13
    80002100:	04e48063          	beq	s1,a4,80002140 <consoleintr+0x8c>
    80002104:	07f7f713          	andi	a4,a5,127
    80002108:	00e90733          	add	a4,s2,a4
    8000210c:	0017879b          	addiw	a5,a5,1
    80002110:	0af92023          	sw	a5,160(s2)
    80002114:	00970c23          	sb	s1,24(a4)
    80002118:	08f92e23          	sw	a5,156(s2)
    8000211c:	01013403          	ld	s0,16(sp)
    80002120:	01813083          	ld	ra,24(sp)
    80002124:	00813483          	ld	s1,8(sp)
    80002128:	00013903          	ld	s2,0(sp)
    8000212c:	00003517          	auipc	a0,0x3
    80002130:	21c50513          	addi	a0,a0,540 # 80005348 <cons>
    80002134:	02010113          	addi	sp,sp,32
    80002138:	00001317          	auipc	t1,0x1
    8000213c:	eb030067          	jr	-336(t1) # 80002fe8 <release>
    80002140:	00a00493          	li	s1,10
    80002144:	fc1ff06f          	j	80002104 <consoleintr+0x50>

0000000080002148 <consoleinit>:
    80002148:	fe010113          	addi	sp,sp,-32
    8000214c:	00113c23          	sd	ra,24(sp)
    80002150:	00813823          	sd	s0,16(sp)
    80002154:	00913423          	sd	s1,8(sp)
    80002158:	02010413          	addi	s0,sp,32
    8000215c:	00003497          	auipc	s1,0x3
    80002160:	1ec48493          	addi	s1,s1,492 # 80005348 <cons>
    80002164:	00048513          	mv	a0,s1
    80002168:	00002597          	auipc	a1,0x2
    8000216c:	fe058593          	addi	a1,a1,-32 # 80004148 <CONSOLE_STATUS+0x138>
    80002170:	00001097          	auipc	ra,0x1
    80002174:	d88080e7          	jalr	-632(ra) # 80002ef8 <initlock>
    80002178:	00000097          	auipc	ra,0x0
    8000217c:	7ac080e7          	jalr	1964(ra) # 80002924 <uartinit>
    80002180:	01813083          	ld	ra,24(sp)
    80002184:	01013403          	ld	s0,16(sp)
    80002188:	00000797          	auipc	a5,0x0
    8000218c:	d9c78793          	addi	a5,a5,-612 # 80001f24 <consoleread>
    80002190:	0af4bc23          	sd	a5,184(s1)
    80002194:	00000797          	auipc	a5,0x0
    80002198:	cec78793          	addi	a5,a5,-788 # 80001e80 <consolewrite>
    8000219c:	0cf4b023          	sd	a5,192(s1)
    800021a0:	00813483          	ld	s1,8(sp)
    800021a4:	02010113          	addi	sp,sp,32
    800021a8:	00008067          	ret

00000000800021ac <console_read>:
    800021ac:	ff010113          	addi	sp,sp,-16
    800021b0:	00813423          	sd	s0,8(sp)
    800021b4:	01010413          	addi	s0,sp,16
    800021b8:	00813403          	ld	s0,8(sp)
    800021bc:	00003317          	auipc	t1,0x3
    800021c0:	24433303          	ld	t1,580(t1) # 80005400 <devsw+0x10>
    800021c4:	01010113          	addi	sp,sp,16
    800021c8:	00030067          	jr	t1

00000000800021cc <console_write>:
    800021cc:	ff010113          	addi	sp,sp,-16
    800021d0:	00813423          	sd	s0,8(sp)
    800021d4:	01010413          	addi	s0,sp,16
    800021d8:	00813403          	ld	s0,8(sp)
    800021dc:	00003317          	auipc	t1,0x3
    800021e0:	22c33303          	ld	t1,556(t1) # 80005408 <devsw+0x18>
    800021e4:	01010113          	addi	sp,sp,16
    800021e8:	00030067          	jr	t1

00000000800021ec <panic>:
    800021ec:	fe010113          	addi	sp,sp,-32
    800021f0:	00113c23          	sd	ra,24(sp)
    800021f4:	00813823          	sd	s0,16(sp)
    800021f8:	00913423          	sd	s1,8(sp)
    800021fc:	02010413          	addi	s0,sp,32
    80002200:	00050493          	mv	s1,a0
    80002204:	00002517          	auipc	a0,0x2
    80002208:	f4c50513          	addi	a0,a0,-180 # 80004150 <CONSOLE_STATUS+0x140>
    8000220c:	00003797          	auipc	a5,0x3
    80002210:	2807ae23          	sw	zero,668(a5) # 800054a8 <pr+0x18>
    80002214:	00000097          	auipc	ra,0x0
    80002218:	034080e7          	jalr	52(ra) # 80002248 <__printf>
    8000221c:	00048513          	mv	a0,s1
    80002220:	00000097          	auipc	ra,0x0
    80002224:	028080e7          	jalr	40(ra) # 80002248 <__printf>
    80002228:	00002517          	auipc	a0,0x2
    8000222c:	f0850513          	addi	a0,a0,-248 # 80004130 <CONSOLE_STATUS+0x120>
    80002230:	00000097          	auipc	ra,0x0
    80002234:	018080e7          	jalr	24(ra) # 80002248 <__printf>
    80002238:	00100793          	li	a5,1
    8000223c:	00002717          	auipc	a4,0x2
    80002240:	02f72223          	sw	a5,36(a4) # 80004260 <panicked>
    80002244:	0000006f          	j	80002244 <panic+0x58>

0000000080002248 <__printf>:
    80002248:	f3010113          	addi	sp,sp,-208
    8000224c:	08813023          	sd	s0,128(sp)
    80002250:	07313423          	sd	s3,104(sp)
    80002254:	09010413          	addi	s0,sp,144
    80002258:	05813023          	sd	s8,64(sp)
    8000225c:	08113423          	sd	ra,136(sp)
    80002260:	06913c23          	sd	s1,120(sp)
    80002264:	07213823          	sd	s2,112(sp)
    80002268:	07413023          	sd	s4,96(sp)
    8000226c:	05513c23          	sd	s5,88(sp)
    80002270:	05613823          	sd	s6,80(sp)
    80002274:	05713423          	sd	s7,72(sp)
    80002278:	03913c23          	sd	s9,56(sp)
    8000227c:	03a13823          	sd	s10,48(sp)
    80002280:	03b13423          	sd	s11,40(sp)
    80002284:	00003317          	auipc	t1,0x3
    80002288:	20c30313          	addi	t1,t1,524 # 80005490 <pr>
    8000228c:	01832c03          	lw	s8,24(t1)
    80002290:	00b43423          	sd	a1,8(s0)
    80002294:	00c43823          	sd	a2,16(s0)
    80002298:	00d43c23          	sd	a3,24(s0)
    8000229c:	02e43023          	sd	a4,32(s0)
    800022a0:	02f43423          	sd	a5,40(s0)
    800022a4:	03043823          	sd	a6,48(s0)
    800022a8:	03143c23          	sd	a7,56(s0)
    800022ac:	00050993          	mv	s3,a0
    800022b0:	4a0c1663          	bnez	s8,8000275c <__printf+0x514>
    800022b4:	60098c63          	beqz	s3,800028cc <__printf+0x684>
    800022b8:	0009c503          	lbu	a0,0(s3)
    800022bc:	00840793          	addi	a5,s0,8
    800022c0:	f6f43c23          	sd	a5,-136(s0)
    800022c4:	00000493          	li	s1,0
    800022c8:	22050063          	beqz	a0,800024e8 <__printf+0x2a0>
    800022cc:	00002a37          	lui	s4,0x2
    800022d0:	00018ab7          	lui	s5,0x18
    800022d4:	000f4b37          	lui	s6,0xf4
    800022d8:	00989bb7          	lui	s7,0x989
    800022dc:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    800022e0:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    800022e4:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    800022e8:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    800022ec:	00148c9b          	addiw	s9,s1,1
    800022f0:	02500793          	li	a5,37
    800022f4:	01998933          	add	s2,s3,s9
    800022f8:	38f51263          	bne	a0,a5,8000267c <__printf+0x434>
    800022fc:	00094783          	lbu	a5,0(s2)
    80002300:	00078c9b          	sext.w	s9,a5
    80002304:	1e078263          	beqz	a5,800024e8 <__printf+0x2a0>
    80002308:	0024849b          	addiw	s1,s1,2
    8000230c:	07000713          	li	a4,112
    80002310:	00998933          	add	s2,s3,s1
    80002314:	38e78a63          	beq	a5,a4,800026a8 <__printf+0x460>
    80002318:	20f76863          	bltu	a4,a5,80002528 <__printf+0x2e0>
    8000231c:	42a78863          	beq	a5,a0,8000274c <__printf+0x504>
    80002320:	06400713          	li	a4,100
    80002324:	40e79663          	bne	a5,a4,80002730 <__printf+0x4e8>
    80002328:	f7843783          	ld	a5,-136(s0)
    8000232c:	0007a603          	lw	a2,0(a5)
    80002330:	00878793          	addi	a5,a5,8
    80002334:	f6f43c23          	sd	a5,-136(s0)
    80002338:	42064a63          	bltz	a2,8000276c <__printf+0x524>
    8000233c:	00a00713          	li	a4,10
    80002340:	02e677bb          	remuw	a5,a2,a4
    80002344:	00002d97          	auipc	s11,0x2
    80002348:	e34d8d93          	addi	s11,s11,-460 # 80004178 <digits>
    8000234c:	00900593          	li	a1,9
    80002350:	0006051b          	sext.w	a0,a2
    80002354:	00000c93          	li	s9,0
    80002358:	02079793          	slli	a5,a5,0x20
    8000235c:	0207d793          	srli	a5,a5,0x20
    80002360:	00fd87b3          	add	a5,s11,a5
    80002364:	0007c783          	lbu	a5,0(a5)
    80002368:	02e656bb          	divuw	a3,a2,a4
    8000236c:	f8f40023          	sb	a5,-128(s0)
    80002370:	14c5d863          	bge	a1,a2,800024c0 <__printf+0x278>
    80002374:	06300593          	li	a1,99
    80002378:	00100c93          	li	s9,1
    8000237c:	02e6f7bb          	remuw	a5,a3,a4
    80002380:	02079793          	slli	a5,a5,0x20
    80002384:	0207d793          	srli	a5,a5,0x20
    80002388:	00fd87b3          	add	a5,s11,a5
    8000238c:	0007c783          	lbu	a5,0(a5)
    80002390:	02e6d73b          	divuw	a4,a3,a4
    80002394:	f8f400a3          	sb	a5,-127(s0)
    80002398:	12a5f463          	bgeu	a1,a0,800024c0 <__printf+0x278>
    8000239c:	00a00693          	li	a3,10
    800023a0:	00900593          	li	a1,9
    800023a4:	02d777bb          	remuw	a5,a4,a3
    800023a8:	02079793          	slli	a5,a5,0x20
    800023ac:	0207d793          	srli	a5,a5,0x20
    800023b0:	00fd87b3          	add	a5,s11,a5
    800023b4:	0007c503          	lbu	a0,0(a5)
    800023b8:	02d757bb          	divuw	a5,a4,a3
    800023bc:	f8a40123          	sb	a0,-126(s0)
    800023c0:	48e5f263          	bgeu	a1,a4,80002844 <__printf+0x5fc>
    800023c4:	06300513          	li	a0,99
    800023c8:	02d7f5bb          	remuw	a1,a5,a3
    800023cc:	02059593          	slli	a1,a1,0x20
    800023d0:	0205d593          	srli	a1,a1,0x20
    800023d4:	00bd85b3          	add	a1,s11,a1
    800023d8:	0005c583          	lbu	a1,0(a1)
    800023dc:	02d7d7bb          	divuw	a5,a5,a3
    800023e0:	f8b401a3          	sb	a1,-125(s0)
    800023e4:	48e57263          	bgeu	a0,a4,80002868 <__printf+0x620>
    800023e8:	3e700513          	li	a0,999
    800023ec:	02d7f5bb          	remuw	a1,a5,a3
    800023f0:	02059593          	slli	a1,a1,0x20
    800023f4:	0205d593          	srli	a1,a1,0x20
    800023f8:	00bd85b3          	add	a1,s11,a1
    800023fc:	0005c583          	lbu	a1,0(a1)
    80002400:	02d7d7bb          	divuw	a5,a5,a3
    80002404:	f8b40223          	sb	a1,-124(s0)
    80002408:	46e57663          	bgeu	a0,a4,80002874 <__printf+0x62c>
    8000240c:	02d7f5bb          	remuw	a1,a5,a3
    80002410:	02059593          	slli	a1,a1,0x20
    80002414:	0205d593          	srli	a1,a1,0x20
    80002418:	00bd85b3          	add	a1,s11,a1
    8000241c:	0005c583          	lbu	a1,0(a1)
    80002420:	02d7d7bb          	divuw	a5,a5,a3
    80002424:	f8b402a3          	sb	a1,-123(s0)
    80002428:	46ea7863          	bgeu	s4,a4,80002898 <__printf+0x650>
    8000242c:	02d7f5bb          	remuw	a1,a5,a3
    80002430:	02059593          	slli	a1,a1,0x20
    80002434:	0205d593          	srli	a1,a1,0x20
    80002438:	00bd85b3          	add	a1,s11,a1
    8000243c:	0005c583          	lbu	a1,0(a1)
    80002440:	02d7d7bb          	divuw	a5,a5,a3
    80002444:	f8b40323          	sb	a1,-122(s0)
    80002448:	3eeaf863          	bgeu	s5,a4,80002838 <__printf+0x5f0>
    8000244c:	02d7f5bb          	remuw	a1,a5,a3
    80002450:	02059593          	slli	a1,a1,0x20
    80002454:	0205d593          	srli	a1,a1,0x20
    80002458:	00bd85b3          	add	a1,s11,a1
    8000245c:	0005c583          	lbu	a1,0(a1)
    80002460:	02d7d7bb          	divuw	a5,a5,a3
    80002464:	f8b403a3          	sb	a1,-121(s0)
    80002468:	42eb7e63          	bgeu	s6,a4,800028a4 <__printf+0x65c>
    8000246c:	02d7f5bb          	remuw	a1,a5,a3
    80002470:	02059593          	slli	a1,a1,0x20
    80002474:	0205d593          	srli	a1,a1,0x20
    80002478:	00bd85b3          	add	a1,s11,a1
    8000247c:	0005c583          	lbu	a1,0(a1)
    80002480:	02d7d7bb          	divuw	a5,a5,a3
    80002484:	f8b40423          	sb	a1,-120(s0)
    80002488:	42ebfc63          	bgeu	s7,a4,800028c0 <__printf+0x678>
    8000248c:	02079793          	slli	a5,a5,0x20
    80002490:	0207d793          	srli	a5,a5,0x20
    80002494:	00fd8db3          	add	s11,s11,a5
    80002498:	000dc703          	lbu	a4,0(s11)
    8000249c:	00a00793          	li	a5,10
    800024a0:	00900c93          	li	s9,9
    800024a4:	f8e404a3          	sb	a4,-119(s0)
    800024a8:	00065c63          	bgez	a2,800024c0 <__printf+0x278>
    800024ac:	f9040713          	addi	a4,s0,-112
    800024b0:	00f70733          	add	a4,a4,a5
    800024b4:	02d00693          	li	a3,45
    800024b8:	fed70823          	sb	a3,-16(a4)
    800024bc:	00078c93          	mv	s9,a5
    800024c0:	f8040793          	addi	a5,s0,-128
    800024c4:	01978cb3          	add	s9,a5,s9
    800024c8:	f7f40d13          	addi	s10,s0,-129
    800024cc:	000cc503          	lbu	a0,0(s9)
    800024d0:	fffc8c93          	addi	s9,s9,-1
    800024d4:	00000097          	auipc	ra,0x0
    800024d8:	b90080e7          	jalr	-1136(ra) # 80002064 <consputc>
    800024dc:	ffac98e3          	bne	s9,s10,800024cc <__printf+0x284>
    800024e0:	00094503          	lbu	a0,0(s2)
    800024e4:	e00514e3          	bnez	a0,800022ec <__printf+0xa4>
    800024e8:	1a0c1663          	bnez	s8,80002694 <__printf+0x44c>
    800024ec:	08813083          	ld	ra,136(sp)
    800024f0:	08013403          	ld	s0,128(sp)
    800024f4:	07813483          	ld	s1,120(sp)
    800024f8:	07013903          	ld	s2,112(sp)
    800024fc:	06813983          	ld	s3,104(sp)
    80002500:	06013a03          	ld	s4,96(sp)
    80002504:	05813a83          	ld	s5,88(sp)
    80002508:	05013b03          	ld	s6,80(sp)
    8000250c:	04813b83          	ld	s7,72(sp)
    80002510:	04013c03          	ld	s8,64(sp)
    80002514:	03813c83          	ld	s9,56(sp)
    80002518:	03013d03          	ld	s10,48(sp)
    8000251c:	02813d83          	ld	s11,40(sp)
    80002520:	0d010113          	addi	sp,sp,208
    80002524:	00008067          	ret
    80002528:	07300713          	li	a4,115
    8000252c:	1ce78a63          	beq	a5,a4,80002700 <__printf+0x4b8>
    80002530:	07800713          	li	a4,120
    80002534:	1ee79e63          	bne	a5,a4,80002730 <__printf+0x4e8>
    80002538:	f7843783          	ld	a5,-136(s0)
    8000253c:	0007a703          	lw	a4,0(a5)
    80002540:	00878793          	addi	a5,a5,8
    80002544:	f6f43c23          	sd	a5,-136(s0)
    80002548:	28074263          	bltz	a4,800027cc <__printf+0x584>
    8000254c:	00002d97          	auipc	s11,0x2
    80002550:	c2cd8d93          	addi	s11,s11,-980 # 80004178 <digits>
    80002554:	00f77793          	andi	a5,a4,15
    80002558:	00fd87b3          	add	a5,s11,a5
    8000255c:	0007c683          	lbu	a3,0(a5)
    80002560:	00f00613          	li	a2,15
    80002564:	0007079b          	sext.w	a5,a4
    80002568:	f8d40023          	sb	a3,-128(s0)
    8000256c:	0047559b          	srliw	a1,a4,0x4
    80002570:	0047569b          	srliw	a3,a4,0x4
    80002574:	00000c93          	li	s9,0
    80002578:	0ee65063          	bge	a2,a4,80002658 <__printf+0x410>
    8000257c:	00f6f693          	andi	a3,a3,15
    80002580:	00dd86b3          	add	a3,s11,a3
    80002584:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80002588:	0087d79b          	srliw	a5,a5,0x8
    8000258c:	00100c93          	li	s9,1
    80002590:	f8d400a3          	sb	a3,-127(s0)
    80002594:	0cb67263          	bgeu	a2,a1,80002658 <__printf+0x410>
    80002598:	00f7f693          	andi	a3,a5,15
    8000259c:	00dd86b3          	add	a3,s11,a3
    800025a0:	0006c583          	lbu	a1,0(a3)
    800025a4:	00f00613          	li	a2,15
    800025a8:	0047d69b          	srliw	a3,a5,0x4
    800025ac:	f8b40123          	sb	a1,-126(s0)
    800025b0:	0047d593          	srli	a1,a5,0x4
    800025b4:	28f67e63          	bgeu	a2,a5,80002850 <__printf+0x608>
    800025b8:	00f6f693          	andi	a3,a3,15
    800025bc:	00dd86b3          	add	a3,s11,a3
    800025c0:	0006c503          	lbu	a0,0(a3)
    800025c4:	0087d813          	srli	a6,a5,0x8
    800025c8:	0087d69b          	srliw	a3,a5,0x8
    800025cc:	f8a401a3          	sb	a0,-125(s0)
    800025d0:	28b67663          	bgeu	a2,a1,8000285c <__printf+0x614>
    800025d4:	00f6f693          	andi	a3,a3,15
    800025d8:	00dd86b3          	add	a3,s11,a3
    800025dc:	0006c583          	lbu	a1,0(a3)
    800025e0:	00c7d513          	srli	a0,a5,0xc
    800025e4:	00c7d69b          	srliw	a3,a5,0xc
    800025e8:	f8b40223          	sb	a1,-124(s0)
    800025ec:	29067a63          	bgeu	a2,a6,80002880 <__printf+0x638>
    800025f0:	00f6f693          	andi	a3,a3,15
    800025f4:	00dd86b3          	add	a3,s11,a3
    800025f8:	0006c583          	lbu	a1,0(a3)
    800025fc:	0107d813          	srli	a6,a5,0x10
    80002600:	0107d69b          	srliw	a3,a5,0x10
    80002604:	f8b402a3          	sb	a1,-123(s0)
    80002608:	28a67263          	bgeu	a2,a0,8000288c <__printf+0x644>
    8000260c:	00f6f693          	andi	a3,a3,15
    80002610:	00dd86b3          	add	a3,s11,a3
    80002614:	0006c683          	lbu	a3,0(a3)
    80002618:	0147d79b          	srliw	a5,a5,0x14
    8000261c:	f8d40323          	sb	a3,-122(s0)
    80002620:	21067663          	bgeu	a2,a6,8000282c <__printf+0x5e4>
    80002624:	02079793          	slli	a5,a5,0x20
    80002628:	0207d793          	srli	a5,a5,0x20
    8000262c:	00fd8db3          	add	s11,s11,a5
    80002630:	000dc683          	lbu	a3,0(s11)
    80002634:	00800793          	li	a5,8
    80002638:	00700c93          	li	s9,7
    8000263c:	f8d403a3          	sb	a3,-121(s0)
    80002640:	00075c63          	bgez	a4,80002658 <__printf+0x410>
    80002644:	f9040713          	addi	a4,s0,-112
    80002648:	00f70733          	add	a4,a4,a5
    8000264c:	02d00693          	li	a3,45
    80002650:	fed70823          	sb	a3,-16(a4)
    80002654:	00078c93          	mv	s9,a5
    80002658:	f8040793          	addi	a5,s0,-128
    8000265c:	01978cb3          	add	s9,a5,s9
    80002660:	f7f40d13          	addi	s10,s0,-129
    80002664:	000cc503          	lbu	a0,0(s9)
    80002668:	fffc8c93          	addi	s9,s9,-1
    8000266c:	00000097          	auipc	ra,0x0
    80002670:	9f8080e7          	jalr	-1544(ra) # 80002064 <consputc>
    80002674:	ff9d18e3          	bne	s10,s9,80002664 <__printf+0x41c>
    80002678:	0100006f          	j	80002688 <__printf+0x440>
    8000267c:	00000097          	auipc	ra,0x0
    80002680:	9e8080e7          	jalr	-1560(ra) # 80002064 <consputc>
    80002684:	000c8493          	mv	s1,s9
    80002688:	00094503          	lbu	a0,0(s2)
    8000268c:	c60510e3          	bnez	a0,800022ec <__printf+0xa4>
    80002690:	e40c0ee3          	beqz	s8,800024ec <__printf+0x2a4>
    80002694:	00003517          	auipc	a0,0x3
    80002698:	dfc50513          	addi	a0,a0,-516 # 80005490 <pr>
    8000269c:	00001097          	auipc	ra,0x1
    800026a0:	94c080e7          	jalr	-1716(ra) # 80002fe8 <release>
    800026a4:	e49ff06f          	j	800024ec <__printf+0x2a4>
    800026a8:	f7843783          	ld	a5,-136(s0)
    800026ac:	03000513          	li	a0,48
    800026b0:	01000d13          	li	s10,16
    800026b4:	00878713          	addi	a4,a5,8
    800026b8:	0007bc83          	ld	s9,0(a5)
    800026bc:	f6e43c23          	sd	a4,-136(s0)
    800026c0:	00000097          	auipc	ra,0x0
    800026c4:	9a4080e7          	jalr	-1628(ra) # 80002064 <consputc>
    800026c8:	07800513          	li	a0,120
    800026cc:	00000097          	auipc	ra,0x0
    800026d0:	998080e7          	jalr	-1640(ra) # 80002064 <consputc>
    800026d4:	00002d97          	auipc	s11,0x2
    800026d8:	aa4d8d93          	addi	s11,s11,-1372 # 80004178 <digits>
    800026dc:	03ccd793          	srli	a5,s9,0x3c
    800026e0:	00fd87b3          	add	a5,s11,a5
    800026e4:	0007c503          	lbu	a0,0(a5)
    800026e8:	fffd0d1b          	addiw	s10,s10,-1
    800026ec:	004c9c93          	slli	s9,s9,0x4
    800026f0:	00000097          	auipc	ra,0x0
    800026f4:	974080e7          	jalr	-1676(ra) # 80002064 <consputc>
    800026f8:	fe0d12e3          	bnez	s10,800026dc <__printf+0x494>
    800026fc:	f8dff06f          	j	80002688 <__printf+0x440>
    80002700:	f7843783          	ld	a5,-136(s0)
    80002704:	0007bc83          	ld	s9,0(a5)
    80002708:	00878793          	addi	a5,a5,8
    8000270c:	f6f43c23          	sd	a5,-136(s0)
    80002710:	000c9a63          	bnez	s9,80002724 <__printf+0x4dc>
    80002714:	1080006f          	j	8000281c <__printf+0x5d4>
    80002718:	001c8c93          	addi	s9,s9,1
    8000271c:	00000097          	auipc	ra,0x0
    80002720:	948080e7          	jalr	-1720(ra) # 80002064 <consputc>
    80002724:	000cc503          	lbu	a0,0(s9)
    80002728:	fe0518e3          	bnez	a0,80002718 <__printf+0x4d0>
    8000272c:	f5dff06f          	j	80002688 <__printf+0x440>
    80002730:	02500513          	li	a0,37
    80002734:	00000097          	auipc	ra,0x0
    80002738:	930080e7          	jalr	-1744(ra) # 80002064 <consputc>
    8000273c:	000c8513          	mv	a0,s9
    80002740:	00000097          	auipc	ra,0x0
    80002744:	924080e7          	jalr	-1756(ra) # 80002064 <consputc>
    80002748:	f41ff06f          	j	80002688 <__printf+0x440>
    8000274c:	02500513          	li	a0,37
    80002750:	00000097          	auipc	ra,0x0
    80002754:	914080e7          	jalr	-1772(ra) # 80002064 <consputc>
    80002758:	f31ff06f          	j	80002688 <__printf+0x440>
    8000275c:	00030513          	mv	a0,t1
    80002760:	00000097          	auipc	ra,0x0
    80002764:	7bc080e7          	jalr	1980(ra) # 80002f1c <acquire>
    80002768:	b4dff06f          	j	800022b4 <__printf+0x6c>
    8000276c:	40c0053b          	negw	a0,a2
    80002770:	00a00713          	li	a4,10
    80002774:	02e576bb          	remuw	a3,a0,a4
    80002778:	00002d97          	auipc	s11,0x2
    8000277c:	a00d8d93          	addi	s11,s11,-1536 # 80004178 <digits>
    80002780:	ff700593          	li	a1,-9
    80002784:	02069693          	slli	a3,a3,0x20
    80002788:	0206d693          	srli	a3,a3,0x20
    8000278c:	00dd86b3          	add	a3,s11,a3
    80002790:	0006c683          	lbu	a3,0(a3)
    80002794:	02e557bb          	divuw	a5,a0,a4
    80002798:	f8d40023          	sb	a3,-128(s0)
    8000279c:	10b65e63          	bge	a2,a1,800028b8 <__printf+0x670>
    800027a0:	06300593          	li	a1,99
    800027a4:	02e7f6bb          	remuw	a3,a5,a4
    800027a8:	02069693          	slli	a3,a3,0x20
    800027ac:	0206d693          	srli	a3,a3,0x20
    800027b0:	00dd86b3          	add	a3,s11,a3
    800027b4:	0006c683          	lbu	a3,0(a3)
    800027b8:	02e7d73b          	divuw	a4,a5,a4
    800027bc:	00200793          	li	a5,2
    800027c0:	f8d400a3          	sb	a3,-127(s0)
    800027c4:	bca5ece3          	bltu	a1,a0,8000239c <__printf+0x154>
    800027c8:	ce5ff06f          	j	800024ac <__printf+0x264>
    800027cc:	40e007bb          	negw	a5,a4
    800027d0:	00002d97          	auipc	s11,0x2
    800027d4:	9a8d8d93          	addi	s11,s11,-1624 # 80004178 <digits>
    800027d8:	00f7f693          	andi	a3,a5,15
    800027dc:	00dd86b3          	add	a3,s11,a3
    800027e0:	0006c583          	lbu	a1,0(a3)
    800027e4:	ff100613          	li	a2,-15
    800027e8:	0047d69b          	srliw	a3,a5,0x4
    800027ec:	f8b40023          	sb	a1,-128(s0)
    800027f0:	0047d59b          	srliw	a1,a5,0x4
    800027f4:	0ac75e63          	bge	a4,a2,800028b0 <__printf+0x668>
    800027f8:	00f6f693          	andi	a3,a3,15
    800027fc:	00dd86b3          	add	a3,s11,a3
    80002800:	0006c603          	lbu	a2,0(a3)
    80002804:	00f00693          	li	a3,15
    80002808:	0087d79b          	srliw	a5,a5,0x8
    8000280c:	f8c400a3          	sb	a2,-127(s0)
    80002810:	d8b6e4e3          	bltu	a3,a1,80002598 <__printf+0x350>
    80002814:	00200793          	li	a5,2
    80002818:	e2dff06f          	j	80002644 <__printf+0x3fc>
    8000281c:	00002c97          	auipc	s9,0x2
    80002820:	93cc8c93          	addi	s9,s9,-1732 # 80004158 <CONSOLE_STATUS+0x148>
    80002824:	02800513          	li	a0,40
    80002828:	ef1ff06f          	j	80002718 <__printf+0x4d0>
    8000282c:	00700793          	li	a5,7
    80002830:	00600c93          	li	s9,6
    80002834:	e0dff06f          	j	80002640 <__printf+0x3f8>
    80002838:	00700793          	li	a5,7
    8000283c:	00600c93          	li	s9,6
    80002840:	c69ff06f          	j	800024a8 <__printf+0x260>
    80002844:	00300793          	li	a5,3
    80002848:	00200c93          	li	s9,2
    8000284c:	c5dff06f          	j	800024a8 <__printf+0x260>
    80002850:	00300793          	li	a5,3
    80002854:	00200c93          	li	s9,2
    80002858:	de9ff06f          	j	80002640 <__printf+0x3f8>
    8000285c:	00400793          	li	a5,4
    80002860:	00300c93          	li	s9,3
    80002864:	dddff06f          	j	80002640 <__printf+0x3f8>
    80002868:	00400793          	li	a5,4
    8000286c:	00300c93          	li	s9,3
    80002870:	c39ff06f          	j	800024a8 <__printf+0x260>
    80002874:	00500793          	li	a5,5
    80002878:	00400c93          	li	s9,4
    8000287c:	c2dff06f          	j	800024a8 <__printf+0x260>
    80002880:	00500793          	li	a5,5
    80002884:	00400c93          	li	s9,4
    80002888:	db9ff06f          	j	80002640 <__printf+0x3f8>
    8000288c:	00600793          	li	a5,6
    80002890:	00500c93          	li	s9,5
    80002894:	dadff06f          	j	80002640 <__printf+0x3f8>
    80002898:	00600793          	li	a5,6
    8000289c:	00500c93          	li	s9,5
    800028a0:	c09ff06f          	j	800024a8 <__printf+0x260>
    800028a4:	00800793          	li	a5,8
    800028a8:	00700c93          	li	s9,7
    800028ac:	bfdff06f          	j	800024a8 <__printf+0x260>
    800028b0:	00100793          	li	a5,1
    800028b4:	d91ff06f          	j	80002644 <__printf+0x3fc>
    800028b8:	00100793          	li	a5,1
    800028bc:	bf1ff06f          	j	800024ac <__printf+0x264>
    800028c0:	00900793          	li	a5,9
    800028c4:	00800c93          	li	s9,8
    800028c8:	be1ff06f          	j	800024a8 <__printf+0x260>
    800028cc:	00002517          	auipc	a0,0x2
    800028d0:	89450513          	addi	a0,a0,-1900 # 80004160 <CONSOLE_STATUS+0x150>
    800028d4:	00000097          	auipc	ra,0x0
    800028d8:	918080e7          	jalr	-1768(ra) # 800021ec <panic>

00000000800028dc <printfinit>:
    800028dc:	fe010113          	addi	sp,sp,-32
    800028e0:	00813823          	sd	s0,16(sp)
    800028e4:	00913423          	sd	s1,8(sp)
    800028e8:	00113c23          	sd	ra,24(sp)
    800028ec:	02010413          	addi	s0,sp,32
    800028f0:	00003497          	auipc	s1,0x3
    800028f4:	ba048493          	addi	s1,s1,-1120 # 80005490 <pr>
    800028f8:	00048513          	mv	a0,s1
    800028fc:	00002597          	auipc	a1,0x2
    80002900:	87458593          	addi	a1,a1,-1932 # 80004170 <CONSOLE_STATUS+0x160>
    80002904:	00000097          	auipc	ra,0x0
    80002908:	5f4080e7          	jalr	1524(ra) # 80002ef8 <initlock>
    8000290c:	01813083          	ld	ra,24(sp)
    80002910:	01013403          	ld	s0,16(sp)
    80002914:	0004ac23          	sw	zero,24(s1)
    80002918:	00813483          	ld	s1,8(sp)
    8000291c:	02010113          	addi	sp,sp,32
    80002920:	00008067          	ret

0000000080002924 <uartinit>:
    80002924:	ff010113          	addi	sp,sp,-16
    80002928:	00813423          	sd	s0,8(sp)
    8000292c:	01010413          	addi	s0,sp,16
    80002930:	100007b7          	lui	a5,0x10000
    80002934:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80002938:	f8000713          	li	a4,-128
    8000293c:	00e781a3          	sb	a4,3(a5)
    80002940:	00300713          	li	a4,3
    80002944:	00e78023          	sb	a4,0(a5)
    80002948:	000780a3          	sb	zero,1(a5)
    8000294c:	00e781a3          	sb	a4,3(a5)
    80002950:	00700693          	li	a3,7
    80002954:	00d78123          	sb	a3,2(a5)
    80002958:	00e780a3          	sb	a4,1(a5)
    8000295c:	00813403          	ld	s0,8(sp)
    80002960:	01010113          	addi	sp,sp,16
    80002964:	00008067          	ret

0000000080002968 <uartputc>:
    80002968:	00002797          	auipc	a5,0x2
    8000296c:	8f87a783          	lw	a5,-1800(a5) # 80004260 <panicked>
    80002970:	00078463          	beqz	a5,80002978 <uartputc+0x10>
    80002974:	0000006f          	j	80002974 <uartputc+0xc>
    80002978:	fd010113          	addi	sp,sp,-48
    8000297c:	02813023          	sd	s0,32(sp)
    80002980:	00913c23          	sd	s1,24(sp)
    80002984:	01213823          	sd	s2,16(sp)
    80002988:	01313423          	sd	s3,8(sp)
    8000298c:	02113423          	sd	ra,40(sp)
    80002990:	03010413          	addi	s0,sp,48
    80002994:	00002917          	auipc	s2,0x2
    80002998:	8d490913          	addi	s2,s2,-1836 # 80004268 <uart_tx_r>
    8000299c:	00093783          	ld	a5,0(s2)
    800029a0:	00002497          	auipc	s1,0x2
    800029a4:	8d048493          	addi	s1,s1,-1840 # 80004270 <uart_tx_w>
    800029a8:	0004b703          	ld	a4,0(s1)
    800029ac:	02078693          	addi	a3,a5,32
    800029b0:	00050993          	mv	s3,a0
    800029b4:	02e69c63          	bne	a3,a4,800029ec <uartputc+0x84>
    800029b8:	00001097          	auipc	ra,0x1
    800029bc:	834080e7          	jalr	-1996(ra) # 800031ec <push_on>
    800029c0:	00093783          	ld	a5,0(s2)
    800029c4:	0004b703          	ld	a4,0(s1)
    800029c8:	02078793          	addi	a5,a5,32
    800029cc:	00e79463          	bne	a5,a4,800029d4 <uartputc+0x6c>
    800029d0:	0000006f          	j	800029d0 <uartputc+0x68>
    800029d4:	00001097          	auipc	ra,0x1
    800029d8:	88c080e7          	jalr	-1908(ra) # 80003260 <pop_on>
    800029dc:	00093783          	ld	a5,0(s2)
    800029e0:	0004b703          	ld	a4,0(s1)
    800029e4:	02078693          	addi	a3,a5,32
    800029e8:	fce688e3          	beq	a3,a4,800029b8 <uartputc+0x50>
    800029ec:	01f77693          	andi	a3,a4,31
    800029f0:	00003597          	auipc	a1,0x3
    800029f4:	ac058593          	addi	a1,a1,-1344 # 800054b0 <uart_tx_buf>
    800029f8:	00d586b3          	add	a3,a1,a3
    800029fc:	00170713          	addi	a4,a4,1
    80002a00:	01368023          	sb	s3,0(a3)
    80002a04:	00e4b023          	sd	a4,0(s1)
    80002a08:	10000637          	lui	a2,0x10000
    80002a0c:	02f71063          	bne	a4,a5,80002a2c <uartputc+0xc4>
    80002a10:	0340006f          	j	80002a44 <uartputc+0xdc>
    80002a14:	00074703          	lbu	a4,0(a4)
    80002a18:	00f93023          	sd	a5,0(s2)
    80002a1c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80002a20:	00093783          	ld	a5,0(s2)
    80002a24:	0004b703          	ld	a4,0(s1)
    80002a28:	00f70e63          	beq	a4,a5,80002a44 <uartputc+0xdc>
    80002a2c:	00564683          	lbu	a3,5(a2)
    80002a30:	01f7f713          	andi	a4,a5,31
    80002a34:	00e58733          	add	a4,a1,a4
    80002a38:	0206f693          	andi	a3,a3,32
    80002a3c:	00178793          	addi	a5,a5,1
    80002a40:	fc069ae3          	bnez	a3,80002a14 <uartputc+0xac>
    80002a44:	02813083          	ld	ra,40(sp)
    80002a48:	02013403          	ld	s0,32(sp)
    80002a4c:	01813483          	ld	s1,24(sp)
    80002a50:	01013903          	ld	s2,16(sp)
    80002a54:	00813983          	ld	s3,8(sp)
    80002a58:	03010113          	addi	sp,sp,48
    80002a5c:	00008067          	ret

0000000080002a60 <uartputc_sync>:
    80002a60:	ff010113          	addi	sp,sp,-16
    80002a64:	00813423          	sd	s0,8(sp)
    80002a68:	01010413          	addi	s0,sp,16
    80002a6c:	00001717          	auipc	a4,0x1
    80002a70:	7f472703          	lw	a4,2036(a4) # 80004260 <panicked>
    80002a74:	02071663          	bnez	a4,80002aa0 <uartputc_sync+0x40>
    80002a78:	00050793          	mv	a5,a0
    80002a7c:	100006b7          	lui	a3,0x10000
    80002a80:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80002a84:	02077713          	andi	a4,a4,32
    80002a88:	fe070ce3          	beqz	a4,80002a80 <uartputc_sync+0x20>
    80002a8c:	0ff7f793          	andi	a5,a5,255
    80002a90:	00f68023          	sb	a5,0(a3)
    80002a94:	00813403          	ld	s0,8(sp)
    80002a98:	01010113          	addi	sp,sp,16
    80002a9c:	00008067          	ret
    80002aa0:	0000006f          	j	80002aa0 <uartputc_sync+0x40>

0000000080002aa4 <uartstart>:
    80002aa4:	ff010113          	addi	sp,sp,-16
    80002aa8:	00813423          	sd	s0,8(sp)
    80002aac:	01010413          	addi	s0,sp,16
    80002ab0:	00001617          	auipc	a2,0x1
    80002ab4:	7b860613          	addi	a2,a2,1976 # 80004268 <uart_tx_r>
    80002ab8:	00001517          	auipc	a0,0x1
    80002abc:	7b850513          	addi	a0,a0,1976 # 80004270 <uart_tx_w>
    80002ac0:	00063783          	ld	a5,0(a2)
    80002ac4:	00053703          	ld	a4,0(a0)
    80002ac8:	04f70263          	beq	a4,a5,80002b0c <uartstart+0x68>
    80002acc:	100005b7          	lui	a1,0x10000
    80002ad0:	00003817          	auipc	a6,0x3
    80002ad4:	9e080813          	addi	a6,a6,-1568 # 800054b0 <uart_tx_buf>
    80002ad8:	01c0006f          	j	80002af4 <uartstart+0x50>
    80002adc:	0006c703          	lbu	a4,0(a3)
    80002ae0:	00f63023          	sd	a5,0(a2)
    80002ae4:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002ae8:	00063783          	ld	a5,0(a2)
    80002aec:	00053703          	ld	a4,0(a0)
    80002af0:	00f70e63          	beq	a4,a5,80002b0c <uartstart+0x68>
    80002af4:	01f7f713          	andi	a4,a5,31
    80002af8:	00e806b3          	add	a3,a6,a4
    80002afc:	0055c703          	lbu	a4,5(a1)
    80002b00:	00178793          	addi	a5,a5,1
    80002b04:	02077713          	andi	a4,a4,32
    80002b08:	fc071ae3          	bnez	a4,80002adc <uartstart+0x38>
    80002b0c:	00813403          	ld	s0,8(sp)
    80002b10:	01010113          	addi	sp,sp,16
    80002b14:	00008067          	ret

0000000080002b18 <uartgetc>:
    80002b18:	ff010113          	addi	sp,sp,-16
    80002b1c:	00813423          	sd	s0,8(sp)
    80002b20:	01010413          	addi	s0,sp,16
    80002b24:	10000737          	lui	a4,0x10000
    80002b28:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80002b2c:	0017f793          	andi	a5,a5,1
    80002b30:	00078c63          	beqz	a5,80002b48 <uartgetc+0x30>
    80002b34:	00074503          	lbu	a0,0(a4)
    80002b38:	0ff57513          	andi	a0,a0,255
    80002b3c:	00813403          	ld	s0,8(sp)
    80002b40:	01010113          	addi	sp,sp,16
    80002b44:	00008067          	ret
    80002b48:	fff00513          	li	a0,-1
    80002b4c:	ff1ff06f          	j	80002b3c <uartgetc+0x24>

0000000080002b50 <uartintr>:
    80002b50:	100007b7          	lui	a5,0x10000
    80002b54:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80002b58:	0017f793          	andi	a5,a5,1
    80002b5c:	0a078463          	beqz	a5,80002c04 <uartintr+0xb4>
    80002b60:	fe010113          	addi	sp,sp,-32
    80002b64:	00813823          	sd	s0,16(sp)
    80002b68:	00913423          	sd	s1,8(sp)
    80002b6c:	00113c23          	sd	ra,24(sp)
    80002b70:	02010413          	addi	s0,sp,32
    80002b74:	100004b7          	lui	s1,0x10000
    80002b78:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80002b7c:	0ff57513          	andi	a0,a0,255
    80002b80:	fffff097          	auipc	ra,0xfffff
    80002b84:	534080e7          	jalr	1332(ra) # 800020b4 <consoleintr>
    80002b88:	0054c783          	lbu	a5,5(s1)
    80002b8c:	0017f793          	andi	a5,a5,1
    80002b90:	fe0794e3          	bnez	a5,80002b78 <uartintr+0x28>
    80002b94:	00001617          	auipc	a2,0x1
    80002b98:	6d460613          	addi	a2,a2,1748 # 80004268 <uart_tx_r>
    80002b9c:	00001517          	auipc	a0,0x1
    80002ba0:	6d450513          	addi	a0,a0,1748 # 80004270 <uart_tx_w>
    80002ba4:	00063783          	ld	a5,0(a2)
    80002ba8:	00053703          	ld	a4,0(a0)
    80002bac:	04f70263          	beq	a4,a5,80002bf0 <uartintr+0xa0>
    80002bb0:	100005b7          	lui	a1,0x10000
    80002bb4:	00003817          	auipc	a6,0x3
    80002bb8:	8fc80813          	addi	a6,a6,-1796 # 800054b0 <uart_tx_buf>
    80002bbc:	01c0006f          	j	80002bd8 <uartintr+0x88>
    80002bc0:	0006c703          	lbu	a4,0(a3)
    80002bc4:	00f63023          	sd	a5,0(a2)
    80002bc8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002bcc:	00063783          	ld	a5,0(a2)
    80002bd0:	00053703          	ld	a4,0(a0)
    80002bd4:	00f70e63          	beq	a4,a5,80002bf0 <uartintr+0xa0>
    80002bd8:	01f7f713          	andi	a4,a5,31
    80002bdc:	00e806b3          	add	a3,a6,a4
    80002be0:	0055c703          	lbu	a4,5(a1)
    80002be4:	00178793          	addi	a5,a5,1
    80002be8:	02077713          	andi	a4,a4,32
    80002bec:	fc071ae3          	bnez	a4,80002bc0 <uartintr+0x70>
    80002bf0:	01813083          	ld	ra,24(sp)
    80002bf4:	01013403          	ld	s0,16(sp)
    80002bf8:	00813483          	ld	s1,8(sp)
    80002bfc:	02010113          	addi	sp,sp,32
    80002c00:	00008067          	ret
    80002c04:	00001617          	auipc	a2,0x1
    80002c08:	66460613          	addi	a2,a2,1636 # 80004268 <uart_tx_r>
    80002c0c:	00001517          	auipc	a0,0x1
    80002c10:	66450513          	addi	a0,a0,1636 # 80004270 <uart_tx_w>
    80002c14:	00063783          	ld	a5,0(a2)
    80002c18:	00053703          	ld	a4,0(a0)
    80002c1c:	04f70263          	beq	a4,a5,80002c60 <uartintr+0x110>
    80002c20:	100005b7          	lui	a1,0x10000
    80002c24:	00003817          	auipc	a6,0x3
    80002c28:	88c80813          	addi	a6,a6,-1908 # 800054b0 <uart_tx_buf>
    80002c2c:	01c0006f          	j	80002c48 <uartintr+0xf8>
    80002c30:	0006c703          	lbu	a4,0(a3)
    80002c34:	00f63023          	sd	a5,0(a2)
    80002c38:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80002c3c:	00063783          	ld	a5,0(a2)
    80002c40:	00053703          	ld	a4,0(a0)
    80002c44:	02f70063          	beq	a4,a5,80002c64 <uartintr+0x114>
    80002c48:	01f7f713          	andi	a4,a5,31
    80002c4c:	00e806b3          	add	a3,a6,a4
    80002c50:	0055c703          	lbu	a4,5(a1)
    80002c54:	00178793          	addi	a5,a5,1
    80002c58:	02077713          	andi	a4,a4,32
    80002c5c:	fc071ae3          	bnez	a4,80002c30 <uartintr+0xe0>
    80002c60:	00008067          	ret
    80002c64:	00008067          	ret

0000000080002c68 <kinit>:
    80002c68:	fc010113          	addi	sp,sp,-64
    80002c6c:	02913423          	sd	s1,40(sp)
    80002c70:	fffff7b7          	lui	a5,0xfffff
    80002c74:	00004497          	auipc	s1,0x4
    80002c78:	85b48493          	addi	s1,s1,-1957 # 800064cf <end+0xfff>
    80002c7c:	02813823          	sd	s0,48(sp)
    80002c80:	01313c23          	sd	s3,24(sp)
    80002c84:	00f4f4b3          	and	s1,s1,a5
    80002c88:	02113c23          	sd	ra,56(sp)
    80002c8c:	03213023          	sd	s2,32(sp)
    80002c90:	01413823          	sd	s4,16(sp)
    80002c94:	01513423          	sd	s5,8(sp)
    80002c98:	04010413          	addi	s0,sp,64
    80002c9c:	000017b7          	lui	a5,0x1
    80002ca0:	01100993          	li	s3,17
    80002ca4:	00f487b3          	add	a5,s1,a5
    80002ca8:	01b99993          	slli	s3,s3,0x1b
    80002cac:	06f9e063          	bltu	s3,a5,80002d0c <kinit+0xa4>
    80002cb0:	00003a97          	auipc	s5,0x3
    80002cb4:	820a8a93          	addi	s5,s5,-2016 # 800054d0 <end>
    80002cb8:	0754ec63          	bltu	s1,s5,80002d30 <kinit+0xc8>
    80002cbc:	0734fa63          	bgeu	s1,s3,80002d30 <kinit+0xc8>
    80002cc0:	00088a37          	lui	s4,0x88
    80002cc4:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80002cc8:	00001917          	auipc	s2,0x1
    80002ccc:	5b090913          	addi	s2,s2,1456 # 80004278 <kmem>
    80002cd0:	00ca1a13          	slli	s4,s4,0xc
    80002cd4:	0140006f          	j	80002ce8 <kinit+0x80>
    80002cd8:	000017b7          	lui	a5,0x1
    80002cdc:	00f484b3          	add	s1,s1,a5
    80002ce0:	0554e863          	bltu	s1,s5,80002d30 <kinit+0xc8>
    80002ce4:	0534f663          	bgeu	s1,s3,80002d30 <kinit+0xc8>
    80002ce8:	00001637          	lui	a2,0x1
    80002cec:	00100593          	li	a1,1
    80002cf0:	00048513          	mv	a0,s1
    80002cf4:	00000097          	auipc	ra,0x0
    80002cf8:	5e4080e7          	jalr	1508(ra) # 800032d8 <__memset>
    80002cfc:	00093783          	ld	a5,0(s2)
    80002d00:	00f4b023          	sd	a5,0(s1)
    80002d04:	00993023          	sd	s1,0(s2)
    80002d08:	fd4498e3          	bne	s1,s4,80002cd8 <kinit+0x70>
    80002d0c:	03813083          	ld	ra,56(sp)
    80002d10:	03013403          	ld	s0,48(sp)
    80002d14:	02813483          	ld	s1,40(sp)
    80002d18:	02013903          	ld	s2,32(sp)
    80002d1c:	01813983          	ld	s3,24(sp)
    80002d20:	01013a03          	ld	s4,16(sp)
    80002d24:	00813a83          	ld	s5,8(sp)
    80002d28:	04010113          	addi	sp,sp,64
    80002d2c:	00008067          	ret
    80002d30:	00001517          	auipc	a0,0x1
    80002d34:	46050513          	addi	a0,a0,1120 # 80004190 <digits+0x18>
    80002d38:	fffff097          	auipc	ra,0xfffff
    80002d3c:	4b4080e7          	jalr	1204(ra) # 800021ec <panic>

0000000080002d40 <freerange>:
    80002d40:	fc010113          	addi	sp,sp,-64
    80002d44:	000017b7          	lui	a5,0x1
    80002d48:	02913423          	sd	s1,40(sp)
    80002d4c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80002d50:	009504b3          	add	s1,a0,s1
    80002d54:	fffff537          	lui	a0,0xfffff
    80002d58:	02813823          	sd	s0,48(sp)
    80002d5c:	02113c23          	sd	ra,56(sp)
    80002d60:	03213023          	sd	s2,32(sp)
    80002d64:	01313c23          	sd	s3,24(sp)
    80002d68:	01413823          	sd	s4,16(sp)
    80002d6c:	01513423          	sd	s5,8(sp)
    80002d70:	01613023          	sd	s6,0(sp)
    80002d74:	04010413          	addi	s0,sp,64
    80002d78:	00a4f4b3          	and	s1,s1,a0
    80002d7c:	00f487b3          	add	a5,s1,a5
    80002d80:	06f5e463          	bltu	a1,a5,80002de8 <freerange+0xa8>
    80002d84:	00002a97          	auipc	s5,0x2
    80002d88:	74ca8a93          	addi	s5,s5,1868 # 800054d0 <end>
    80002d8c:	0954e263          	bltu	s1,s5,80002e10 <freerange+0xd0>
    80002d90:	01100993          	li	s3,17
    80002d94:	01b99993          	slli	s3,s3,0x1b
    80002d98:	0734fc63          	bgeu	s1,s3,80002e10 <freerange+0xd0>
    80002d9c:	00058a13          	mv	s4,a1
    80002da0:	00001917          	auipc	s2,0x1
    80002da4:	4d890913          	addi	s2,s2,1240 # 80004278 <kmem>
    80002da8:	00002b37          	lui	s6,0x2
    80002dac:	0140006f          	j	80002dc0 <freerange+0x80>
    80002db0:	000017b7          	lui	a5,0x1
    80002db4:	00f484b3          	add	s1,s1,a5
    80002db8:	0554ec63          	bltu	s1,s5,80002e10 <freerange+0xd0>
    80002dbc:	0534fa63          	bgeu	s1,s3,80002e10 <freerange+0xd0>
    80002dc0:	00001637          	lui	a2,0x1
    80002dc4:	00100593          	li	a1,1
    80002dc8:	00048513          	mv	a0,s1
    80002dcc:	00000097          	auipc	ra,0x0
    80002dd0:	50c080e7          	jalr	1292(ra) # 800032d8 <__memset>
    80002dd4:	00093703          	ld	a4,0(s2)
    80002dd8:	016487b3          	add	a5,s1,s6
    80002ddc:	00e4b023          	sd	a4,0(s1)
    80002de0:	00993023          	sd	s1,0(s2)
    80002de4:	fcfa76e3          	bgeu	s4,a5,80002db0 <freerange+0x70>
    80002de8:	03813083          	ld	ra,56(sp)
    80002dec:	03013403          	ld	s0,48(sp)
    80002df0:	02813483          	ld	s1,40(sp)
    80002df4:	02013903          	ld	s2,32(sp)
    80002df8:	01813983          	ld	s3,24(sp)
    80002dfc:	01013a03          	ld	s4,16(sp)
    80002e00:	00813a83          	ld	s5,8(sp)
    80002e04:	00013b03          	ld	s6,0(sp)
    80002e08:	04010113          	addi	sp,sp,64
    80002e0c:	00008067          	ret
    80002e10:	00001517          	auipc	a0,0x1
    80002e14:	38050513          	addi	a0,a0,896 # 80004190 <digits+0x18>
    80002e18:	fffff097          	auipc	ra,0xfffff
    80002e1c:	3d4080e7          	jalr	980(ra) # 800021ec <panic>

0000000080002e20 <kfree>:
    80002e20:	fe010113          	addi	sp,sp,-32
    80002e24:	00813823          	sd	s0,16(sp)
    80002e28:	00113c23          	sd	ra,24(sp)
    80002e2c:	00913423          	sd	s1,8(sp)
    80002e30:	02010413          	addi	s0,sp,32
    80002e34:	03451793          	slli	a5,a0,0x34
    80002e38:	04079c63          	bnez	a5,80002e90 <kfree+0x70>
    80002e3c:	00002797          	auipc	a5,0x2
    80002e40:	69478793          	addi	a5,a5,1684 # 800054d0 <end>
    80002e44:	00050493          	mv	s1,a0
    80002e48:	04f56463          	bltu	a0,a5,80002e90 <kfree+0x70>
    80002e4c:	01100793          	li	a5,17
    80002e50:	01b79793          	slli	a5,a5,0x1b
    80002e54:	02f57e63          	bgeu	a0,a5,80002e90 <kfree+0x70>
    80002e58:	00001637          	lui	a2,0x1
    80002e5c:	00100593          	li	a1,1
    80002e60:	00000097          	auipc	ra,0x0
    80002e64:	478080e7          	jalr	1144(ra) # 800032d8 <__memset>
    80002e68:	00001797          	auipc	a5,0x1
    80002e6c:	41078793          	addi	a5,a5,1040 # 80004278 <kmem>
    80002e70:	0007b703          	ld	a4,0(a5)
    80002e74:	01813083          	ld	ra,24(sp)
    80002e78:	01013403          	ld	s0,16(sp)
    80002e7c:	00e4b023          	sd	a4,0(s1)
    80002e80:	0097b023          	sd	s1,0(a5)
    80002e84:	00813483          	ld	s1,8(sp)
    80002e88:	02010113          	addi	sp,sp,32
    80002e8c:	00008067          	ret
    80002e90:	00001517          	auipc	a0,0x1
    80002e94:	30050513          	addi	a0,a0,768 # 80004190 <digits+0x18>
    80002e98:	fffff097          	auipc	ra,0xfffff
    80002e9c:	354080e7          	jalr	852(ra) # 800021ec <panic>

0000000080002ea0 <kalloc>:
    80002ea0:	fe010113          	addi	sp,sp,-32
    80002ea4:	00813823          	sd	s0,16(sp)
    80002ea8:	00913423          	sd	s1,8(sp)
    80002eac:	00113c23          	sd	ra,24(sp)
    80002eb0:	02010413          	addi	s0,sp,32
    80002eb4:	00001797          	auipc	a5,0x1
    80002eb8:	3c478793          	addi	a5,a5,964 # 80004278 <kmem>
    80002ebc:	0007b483          	ld	s1,0(a5)
    80002ec0:	02048063          	beqz	s1,80002ee0 <kalloc+0x40>
    80002ec4:	0004b703          	ld	a4,0(s1)
    80002ec8:	00001637          	lui	a2,0x1
    80002ecc:	00500593          	li	a1,5
    80002ed0:	00048513          	mv	a0,s1
    80002ed4:	00e7b023          	sd	a4,0(a5)
    80002ed8:	00000097          	auipc	ra,0x0
    80002edc:	400080e7          	jalr	1024(ra) # 800032d8 <__memset>
    80002ee0:	01813083          	ld	ra,24(sp)
    80002ee4:	01013403          	ld	s0,16(sp)
    80002ee8:	00048513          	mv	a0,s1
    80002eec:	00813483          	ld	s1,8(sp)
    80002ef0:	02010113          	addi	sp,sp,32
    80002ef4:	00008067          	ret

0000000080002ef8 <initlock>:
    80002ef8:	ff010113          	addi	sp,sp,-16
    80002efc:	00813423          	sd	s0,8(sp)
    80002f00:	01010413          	addi	s0,sp,16
    80002f04:	00813403          	ld	s0,8(sp)
    80002f08:	00b53423          	sd	a1,8(a0)
    80002f0c:	00052023          	sw	zero,0(a0)
    80002f10:	00053823          	sd	zero,16(a0)
    80002f14:	01010113          	addi	sp,sp,16
    80002f18:	00008067          	ret

0000000080002f1c <acquire>:
    80002f1c:	fe010113          	addi	sp,sp,-32
    80002f20:	00813823          	sd	s0,16(sp)
    80002f24:	00913423          	sd	s1,8(sp)
    80002f28:	00113c23          	sd	ra,24(sp)
    80002f2c:	01213023          	sd	s2,0(sp)
    80002f30:	02010413          	addi	s0,sp,32
    80002f34:	00050493          	mv	s1,a0
    80002f38:	10002973          	csrr	s2,sstatus
    80002f3c:	100027f3          	csrr	a5,sstatus
    80002f40:	ffd7f793          	andi	a5,a5,-3
    80002f44:	10079073          	csrw	sstatus,a5
    80002f48:	fffff097          	auipc	ra,0xfffff
    80002f4c:	8e0080e7          	jalr	-1824(ra) # 80001828 <mycpu>
    80002f50:	07852783          	lw	a5,120(a0)
    80002f54:	06078e63          	beqz	a5,80002fd0 <acquire+0xb4>
    80002f58:	fffff097          	auipc	ra,0xfffff
    80002f5c:	8d0080e7          	jalr	-1840(ra) # 80001828 <mycpu>
    80002f60:	07852783          	lw	a5,120(a0)
    80002f64:	0004a703          	lw	a4,0(s1)
    80002f68:	0017879b          	addiw	a5,a5,1
    80002f6c:	06f52c23          	sw	a5,120(a0)
    80002f70:	04071063          	bnez	a4,80002fb0 <acquire+0x94>
    80002f74:	00100713          	li	a4,1
    80002f78:	00070793          	mv	a5,a4
    80002f7c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80002f80:	0007879b          	sext.w	a5,a5
    80002f84:	fe079ae3          	bnez	a5,80002f78 <acquire+0x5c>
    80002f88:	0ff0000f          	fence
    80002f8c:	fffff097          	auipc	ra,0xfffff
    80002f90:	89c080e7          	jalr	-1892(ra) # 80001828 <mycpu>
    80002f94:	01813083          	ld	ra,24(sp)
    80002f98:	01013403          	ld	s0,16(sp)
    80002f9c:	00a4b823          	sd	a0,16(s1)
    80002fa0:	00013903          	ld	s2,0(sp)
    80002fa4:	00813483          	ld	s1,8(sp)
    80002fa8:	02010113          	addi	sp,sp,32
    80002fac:	00008067          	ret
    80002fb0:	0104b903          	ld	s2,16(s1)
    80002fb4:	fffff097          	auipc	ra,0xfffff
    80002fb8:	874080e7          	jalr	-1932(ra) # 80001828 <mycpu>
    80002fbc:	faa91ce3          	bne	s2,a0,80002f74 <acquire+0x58>
    80002fc0:	00001517          	auipc	a0,0x1
    80002fc4:	1d850513          	addi	a0,a0,472 # 80004198 <digits+0x20>
    80002fc8:	fffff097          	auipc	ra,0xfffff
    80002fcc:	224080e7          	jalr	548(ra) # 800021ec <panic>
    80002fd0:	00195913          	srli	s2,s2,0x1
    80002fd4:	fffff097          	auipc	ra,0xfffff
    80002fd8:	854080e7          	jalr	-1964(ra) # 80001828 <mycpu>
    80002fdc:	00197913          	andi	s2,s2,1
    80002fe0:	07252e23          	sw	s2,124(a0)
    80002fe4:	f75ff06f          	j	80002f58 <acquire+0x3c>

0000000080002fe8 <release>:
    80002fe8:	fe010113          	addi	sp,sp,-32
    80002fec:	00813823          	sd	s0,16(sp)
    80002ff0:	00113c23          	sd	ra,24(sp)
    80002ff4:	00913423          	sd	s1,8(sp)
    80002ff8:	01213023          	sd	s2,0(sp)
    80002ffc:	02010413          	addi	s0,sp,32
    80003000:	00052783          	lw	a5,0(a0)
    80003004:	00079a63          	bnez	a5,80003018 <release+0x30>
    80003008:	00001517          	auipc	a0,0x1
    8000300c:	19850513          	addi	a0,a0,408 # 800041a0 <digits+0x28>
    80003010:	fffff097          	auipc	ra,0xfffff
    80003014:	1dc080e7          	jalr	476(ra) # 800021ec <panic>
    80003018:	01053903          	ld	s2,16(a0)
    8000301c:	00050493          	mv	s1,a0
    80003020:	fffff097          	auipc	ra,0xfffff
    80003024:	808080e7          	jalr	-2040(ra) # 80001828 <mycpu>
    80003028:	fea910e3          	bne	s2,a0,80003008 <release+0x20>
    8000302c:	0004b823          	sd	zero,16(s1)
    80003030:	0ff0000f          	fence
    80003034:	0f50000f          	fence	iorw,ow
    80003038:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000303c:	ffffe097          	auipc	ra,0xffffe
    80003040:	7ec080e7          	jalr	2028(ra) # 80001828 <mycpu>
    80003044:	100027f3          	csrr	a5,sstatus
    80003048:	0027f793          	andi	a5,a5,2
    8000304c:	04079a63          	bnez	a5,800030a0 <release+0xb8>
    80003050:	07852783          	lw	a5,120(a0)
    80003054:	02f05e63          	blez	a5,80003090 <release+0xa8>
    80003058:	fff7871b          	addiw	a4,a5,-1
    8000305c:	06e52c23          	sw	a4,120(a0)
    80003060:	00071c63          	bnez	a4,80003078 <release+0x90>
    80003064:	07c52783          	lw	a5,124(a0)
    80003068:	00078863          	beqz	a5,80003078 <release+0x90>
    8000306c:	100027f3          	csrr	a5,sstatus
    80003070:	0027e793          	ori	a5,a5,2
    80003074:	10079073          	csrw	sstatus,a5
    80003078:	01813083          	ld	ra,24(sp)
    8000307c:	01013403          	ld	s0,16(sp)
    80003080:	00813483          	ld	s1,8(sp)
    80003084:	00013903          	ld	s2,0(sp)
    80003088:	02010113          	addi	sp,sp,32
    8000308c:	00008067          	ret
    80003090:	00001517          	auipc	a0,0x1
    80003094:	13050513          	addi	a0,a0,304 # 800041c0 <digits+0x48>
    80003098:	fffff097          	auipc	ra,0xfffff
    8000309c:	154080e7          	jalr	340(ra) # 800021ec <panic>
    800030a0:	00001517          	auipc	a0,0x1
    800030a4:	10850513          	addi	a0,a0,264 # 800041a8 <digits+0x30>
    800030a8:	fffff097          	auipc	ra,0xfffff
    800030ac:	144080e7          	jalr	324(ra) # 800021ec <panic>

00000000800030b0 <holding>:
    800030b0:	00052783          	lw	a5,0(a0)
    800030b4:	00079663          	bnez	a5,800030c0 <holding+0x10>
    800030b8:	00000513          	li	a0,0
    800030bc:	00008067          	ret
    800030c0:	fe010113          	addi	sp,sp,-32
    800030c4:	00813823          	sd	s0,16(sp)
    800030c8:	00913423          	sd	s1,8(sp)
    800030cc:	00113c23          	sd	ra,24(sp)
    800030d0:	02010413          	addi	s0,sp,32
    800030d4:	01053483          	ld	s1,16(a0)
    800030d8:	ffffe097          	auipc	ra,0xffffe
    800030dc:	750080e7          	jalr	1872(ra) # 80001828 <mycpu>
    800030e0:	01813083          	ld	ra,24(sp)
    800030e4:	01013403          	ld	s0,16(sp)
    800030e8:	40a48533          	sub	a0,s1,a0
    800030ec:	00153513          	seqz	a0,a0
    800030f0:	00813483          	ld	s1,8(sp)
    800030f4:	02010113          	addi	sp,sp,32
    800030f8:	00008067          	ret

00000000800030fc <push_off>:
    800030fc:	fe010113          	addi	sp,sp,-32
    80003100:	00813823          	sd	s0,16(sp)
    80003104:	00113c23          	sd	ra,24(sp)
    80003108:	00913423          	sd	s1,8(sp)
    8000310c:	02010413          	addi	s0,sp,32
    80003110:	100024f3          	csrr	s1,sstatus
    80003114:	100027f3          	csrr	a5,sstatus
    80003118:	ffd7f793          	andi	a5,a5,-3
    8000311c:	10079073          	csrw	sstatus,a5
    80003120:	ffffe097          	auipc	ra,0xffffe
    80003124:	708080e7          	jalr	1800(ra) # 80001828 <mycpu>
    80003128:	07852783          	lw	a5,120(a0)
    8000312c:	02078663          	beqz	a5,80003158 <push_off+0x5c>
    80003130:	ffffe097          	auipc	ra,0xffffe
    80003134:	6f8080e7          	jalr	1784(ra) # 80001828 <mycpu>
    80003138:	07852783          	lw	a5,120(a0)
    8000313c:	01813083          	ld	ra,24(sp)
    80003140:	01013403          	ld	s0,16(sp)
    80003144:	0017879b          	addiw	a5,a5,1
    80003148:	06f52c23          	sw	a5,120(a0)
    8000314c:	00813483          	ld	s1,8(sp)
    80003150:	02010113          	addi	sp,sp,32
    80003154:	00008067          	ret
    80003158:	0014d493          	srli	s1,s1,0x1
    8000315c:	ffffe097          	auipc	ra,0xffffe
    80003160:	6cc080e7          	jalr	1740(ra) # 80001828 <mycpu>
    80003164:	0014f493          	andi	s1,s1,1
    80003168:	06952e23          	sw	s1,124(a0)
    8000316c:	fc5ff06f          	j	80003130 <push_off+0x34>

0000000080003170 <pop_off>:
    80003170:	ff010113          	addi	sp,sp,-16
    80003174:	00813023          	sd	s0,0(sp)
    80003178:	00113423          	sd	ra,8(sp)
    8000317c:	01010413          	addi	s0,sp,16
    80003180:	ffffe097          	auipc	ra,0xffffe
    80003184:	6a8080e7          	jalr	1704(ra) # 80001828 <mycpu>
    80003188:	100027f3          	csrr	a5,sstatus
    8000318c:	0027f793          	andi	a5,a5,2
    80003190:	04079663          	bnez	a5,800031dc <pop_off+0x6c>
    80003194:	07852783          	lw	a5,120(a0)
    80003198:	02f05a63          	blez	a5,800031cc <pop_off+0x5c>
    8000319c:	fff7871b          	addiw	a4,a5,-1
    800031a0:	06e52c23          	sw	a4,120(a0)
    800031a4:	00071c63          	bnez	a4,800031bc <pop_off+0x4c>
    800031a8:	07c52783          	lw	a5,124(a0)
    800031ac:	00078863          	beqz	a5,800031bc <pop_off+0x4c>
    800031b0:	100027f3          	csrr	a5,sstatus
    800031b4:	0027e793          	ori	a5,a5,2
    800031b8:	10079073          	csrw	sstatus,a5
    800031bc:	00813083          	ld	ra,8(sp)
    800031c0:	00013403          	ld	s0,0(sp)
    800031c4:	01010113          	addi	sp,sp,16
    800031c8:	00008067          	ret
    800031cc:	00001517          	auipc	a0,0x1
    800031d0:	ff450513          	addi	a0,a0,-12 # 800041c0 <digits+0x48>
    800031d4:	fffff097          	auipc	ra,0xfffff
    800031d8:	018080e7          	jalr	24(ra) # 800021ec <panic>
    800031dc:	00001517          	auipc	a0,0x1
    800031e0:	fcc50513          	addi	a0,a0,-52 # 800041a8 <digits+0x30>
    800031e4:	fffff097          	auipc	ra,0xfffff
    800031e8:	008080e7          	jalr	8(ra) # 800021ec <panic>

00000000800031ec <push_on>:
    800031ec:	fe010113          	addi	sp,sp,-32
    800031f0:	00813823          	sd	s0,16(sp)
    800031f4:	00113c23          	sd	ra,24(sp)
    800031f8:	00913423          	sd	s1,8(sp)
    800031fc:	02010413          	addi	s0,sp,32
    80003200:	100024f3          	csrr	s1,sstatus
    80003204:	100027f3          	csrr	a5,sstatus
    80003208:	0027e793          	ori	a5,a5,2
    8000320c:	10079073          	csrw	sstatus,a5
    80003210:	ffffe097          	auipc	ra,0xffffe
    80003214:	618080e7          	jalr	1560(ra) # 80001828 <mycpu>
    80003218:	07852783          	lw	a5,120(a0)
    8000321c:	02078663          	beqz	a5,80003248 <push_on+0x5c>
    80003220:	ffffe097          	auipc	ra,0xffffe
    80003224:	608080e7          	jalr	1544(ra) # 80001828 <mycpu>
    80003228:	07852783          	lw	a5,120(a0)
    8000322c:	01813083          	ld	ra,24(sp)
    80003230:	01013403          	ld	s0,16(sp)
    80003234:	0017879b          	addiw	a5,a5,1
    80003238:	06f52c23          	sw	a5,120(a0)
    8000323c:	00813483          	ld	s1,8(sp)
    80003240:	02010113          	addi	sp,sp,32
    80003244:	00008067          	ret
    80003248:	0014d493          	srli	s1,s1,0x1
    8000324c:	ffffe097          	auipc	ra,0xffffe
    80003250:	5dc080e7          	jalr	1500(ra) # 80001828 <mycpu>
    80003254:	0014f493          	andi	s1,s1,1
    80003258:	06952e23          	sw	s1,124(a0)
    8000325c:	fc5ff06f          	j	80003220 <push_on+0x34>

0000000080003260 <pop_on>:
    80003260:	ff010113          	addi	sp,sp,-16
    80003264:	00813023          	sd	s0,0(sp)
    80003268:	00113423          	sd	ra,8(sp)
    8000326c:	01010413          	addi	s0,sp,16
    80003270:	ffffe097          	auipc	ra,0xffffe
    80003274:	5b8080e7          	jalr	1464(ra) # 80001828 <mycpu>
    80003278:	100027f3          	csrr	a5,sstatus
    8000327c:	0027f793          	andi	a5,a5,2
    80003280:	04078463          	beqz	a5,800032c8 <pop_on+0x68>
    80003284:	07852783          	lw	a5,120(a0)
    80003288:	02f05863          	blez	a5,800032b8 <pop_on+0x58>
    8000328c:	fff7879b          	addiw	a5,a5,-1
    80003290:	06f52c23          	sw	a5,120(a0)
    80003294:	07853783          	ld	a5,120(a0)
    80003298:	00079863          	bnez	a5,800032a8 <pop_on+0x48>
    8000329c:	100027f3          	csrr	a5,sstatus
    800032a0:	ffd7f793          	andi	a5,a5,-3
    800032a4:	10079073          	csrw	sstatus,a5
    800032a8:	00813083          	ld	ra,8(sp)
    800032ac:	00013403          	ld	s0,0(sp)
    800032b0:	01010113          	addi	sp,sp,16
    800032b4:	00008067          	ret
    800032b8:	00001517          	auipc	a0,0x1
    800032bc:	f3050513          	addi	a0,a0,-208 # 800041e8 <digits+0x70>
    800032c0:	fffff097          	auipc	ra,0xfffff
    800032c4:	f2c080e7          	jalr	-212(ra) # 800021ec <panic>
    800032c8:	00001517          	auipc	a0,0x1
    800032cc:	f0050513          	addi	a0,a0,-256 # 800041c8 <digits+0x50>
    800032d0:	fffff097          	auipc	ra,0xfffff
    800032d4:	f1c080e7          	jalr	-228(ra) # 800021ec <panic>

00000000800032d8 <__memset>:
    800032d8:	ff010113          	addi	sp,sp,-16
    800032dc:	00813423          	sd	s0,8(sp)
    800032e0:	01010413          	addi	s0,sp,16
    800032e4:	1a060e63          	beqz	a2,800034a0 <__memset+0x1c8>
    800032e8:	40a007b3          	neg	a5,a0
    800032ec:	0077f793          	andi	a5,a5,7
    800032f0:	00778693          	addi	a3,a5,7
    800032f4:	00b00813          	li	a6,11
    800032f8:	0ff5f593          	andi	a1,a1,255
    800032fc:	fff6071b          	addiw	a4,a2,-1
    80003300:	1b06e663          	bltu	a3,a6,800034ac <__memset+0x1d4>
    80003304:	1cd76463          	bltu	a4,a3,800034cc <__memset+0x1f4>
    80003308:	1a078e63          	beqz	a5,800034c4 <__memset+0x1ec>
    8000330c:	00b50023          	sb	a1,0(a0)
    80003310:	00100713          	li	a4,1
    80003314:	1ae78463          	beq	a5,a4,800034bc <__memset+0x1e4>
    80003318:	00b500a3          	sb	a1,1(a0)
    8000331c:	00200713          	li	a4,2
    80003320:	1ae78a63          	beq	a5,a4,800034d4 <__memset+0x1fc>
    80003324:	00b50123          	sb	a1,2(a0)
    80003328:	00300713          	li	a4,3
    8000332c:	18e78463          	beq	a5,a4,800034b4 <__memset+0x1dc>
    80003330:	00b501a3          	sb	a1,3(a0)
    80003334:	00400713          	li	a4,4
    80003338:	1ae78263          	beq	a5,a4,800034dc <__memset+0x204>
    8000333c:	00b50223          	sb	a1,4(a0)
    80003340:	00500713          	li	a4,5
    80003344:	1ae78063          	beq	a5,a4,800034e4 <__memset+0x20c>
    80003348:	00b502a3          	sb	a1,5(a0)
    8000334c:	00700713          	li	a4,7
    80003350:	18e79e63          	bne	a5,a4,800034ec <__memset+0x214>
    80003354:	00b50323          	sb	a1,6(a0)
    80003358:	00700e93          	li	t4,7
    8000335c:	00859713          	slli	a4,a1,0x8
    80003360:	00e5e733          	or	a4,a1,a4
    80003364:	01059e13          	slli	t3,a1,0x10
    80003368:	01c76e33          	or	t3,a4,t3
    8000336c:	01859313          	slli	t1,a1,0x18
    80003370:	006e6333          	or	t1,t3,t1
    80003374:	02059893          	slli	a7,a1,0x20
    80003378:	40f60e3b          	subw	t3,a2,a5
    8000337c:	011368b3          	or	a7,t1,a7
    80003380:	02859813          	slli	a6,a1,0x28
    80003384:	0108e833          	or	a6,a7,a6
    80003388:	03059693          	slli	a3,a1,0x30
    8000338c:	003e589b          	srliw	a7,t3,0x3
    80003390:	00d866b3          	or	a3,a6,a3
    80003394:	03859713          	slli	a4,a1,0x38
    80003398:	00389813          	slli	a6,a7,0x3
    8000339c:	00f507b3          	add	a5,a0,a5
    800033a0:	00e6e733          	or	a4,a3,a4
    800033a4:	000e089b          	sext.w	a7,t3
    800033a8:	00f806b3          	add	a3,a6,a5
    800033ac:	00e7b023          	sd	a4,0(a5)
    800033b0:	00878793          	addi	a5,a5,8
    800033b4:	fed79ce3          	bne	a5,a3,800033ac <__memset+0xd4>
    800033b8:	ff8e7793          	andi	a5,t3,-8
    800033bc:	0007871b          	sext.w	a4,a5
    800033c0:	01d787bb          	addw	a5,a5,t4
    800033c4:	0ce88e63          	beq	a7,a4,800034a0 <__memset+0x1c8>
    800033c8:	00f50733          	add	a4,a0,a5
    800033cc:	00b70023          	sb	a1,0(a4)
    800033d0:	0017871b          	addiw	a4,a5,1
    800033d4:	0cc77663          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    800033d8:	00e50733          	add	a4,a0,a4
    800033dc:	00b70023          	sb	a1,0(a4)
    800033e0:	0027871b          	addiw	a4,a5,2
    800033e4:	0ac77e63          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    800033e8:	00e50733          	add	a4,a0,a4
    800033ec:	00b70023          	sb	a1,0(a4)
    800033f0:	0037871b          	addiw	a4,a5,3
    800033f4:	0ac77663          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    800033f8:	00e50733          	add	a4,a0,a4
    800033fc:	00b70023          	sb	a1,0(a4)
    80003400:	0047871b          	addiw	a4,a5,4
    80003404:	08c77e63          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    80003408:	00e50733          	add	a4,a0,a4
    8000340c:	00b70023          	sb	a1,0(a4)
    80003410:	0057871b          	addiw	a4,a5,5
    80003414:	08c77663          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    80003418:	00e50733          	add	a4,a0,a4
    8000341c:	00b70023          	sb	a1,0(a4)
    80003420:	0067871b          	addiw	a4,a5,6
    80003424:	06c77e63          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    80003428:	00e50733          	add	a4,a0,a4
    8000342c:	00b70023          	sb	a1,0(a4)
    80003430:	0077871b          	addiw	a4,a5,7
    80003434:	06c77663          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    80003438:	00e50733          	add	a4,a0,a4
    8000343c:	00b70023          	sb	a1,0(a4)
    80003440:	0087871b          	addiw	a4,a5,8
    80003444:	04c77e63          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    80003448:	00e50733          	add	a4,a0,a4
    8000344c:	00b70023          	sb	a1,0(a4)
    80003450:	0097871b          	addiw	a4,a5,9
    80003454:	04c77663          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    80003458:	00e50733          	add	a4,a0,a4
    8000345c:	00b70023          	sb	a1,0(a4)
    80003460:	00a7871b          	addiw	a4,a5,10
    80003464:	02c77e63          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    80003468:	00e50733          	add	a4,a0,a4
    8000346c:	00b70023          	sb	a1,0(a4)
    80003470:	00b7871b          	addiw	a4,a5,11
    80003474:	02c77663          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    80003478:	00e50733          	add	a4,a0,a4
    8000347c:	00b70023          	sb	a1,0(a4)
    80003480:	00c7871b          	addiw	a4,a5,12
    80003484:	00c77e63          	bgeu	a4,a2,800034a0 <__memset+0x1c8>
    80003488:	00e50733          	add	a4,a0,a4
    8000348c:	00b70023          	sb	a1,0(a4)
    80003490:	00d7879b          	addiw	a5,a5,13
    80003494:	00c7f663          	bgeu	a5,a2,800034a0 <__memset+0x1c8>
    80003498:	00f507b3          	add	a5,a0,a5
    8000349c:	00b78023          	sb	a1,0(a5)
    800034a0:	00813403          	ld	s0,8(sp)
    800034a4:	01010113          	addi	sp,sp,16
    800034a8:	00008067          	ret
    800034ac:	00b00693          	li	a3,11
    800034b0:	e55ff06f          	j	80003304 <__memset+0x2c>
    800034b4:	00300e93          	li	t4,3
    800034b8:	ea5ff06f          	j	8000335c <__memset+0x84>
    800034bc:	00100e93          	li	t4,1
    800034c0:	e9dff06f          	j	8000335c <__memset+0x84>
    800034c4:	00000e93          	li	t4,0
    800034c8:	e95ff06f          	j	8000335c <__memset+0x84>
    800034cc:	00000793          	li	a5,0
    800034d0:	ef9ff06f          	j	800033c8 <__memset+0xf0>
    800034d4:	00200e93          	li	t4,2
    800034d8:	e85ff06f          	j	8000335c <__memset+0x84>
    800034dc:	00400e93          	li	t4,4
    800034e0:	e7dff06f          	j	8000335c <__memset+0x84>
    800034e4:	00500e93          	li	t4,5
    800034e8:	e75ff06f          	j	8000335c <__memset+0x84>
    800034ec:	00600e93          	li	t4,6
    800034f0:	e6dff06f          	j	8000335c <__memset+0x84>

00000000800034f4 <__memmove>:
    800034f4:	ff010113          	addi	sp,sp,-16
    800034f8:	00813423          	sd	s0,8(sp)
    800034fc:	01010413          	addi	s0,sp,16
    80003500:	0e060863          	beqz	a2,800035f0 <__memmove+0xfc>
    80003504:	fff6069b          	addiw	a3,a2,-1
    80003508:	0006881b          	sext.w	a6,a3
    8000350c:	0ea5e863          	bltu	a1,a0,800035fc <__memmove+0x108>
    80003510:	00758713          	addi	a4,a1,7
    80003514:	00a5e7b3          	or	a5,a1,a0
    80003518:	40a70733          	sub	a4,a4,a0
    8000351c:	0077f793          	andi	a5,a5,7
    80003520:	00f73713          	sltiu	a4,a4,15
    80003524:	00174713          	xori	a4,a4,1
    80003528:	0017b793          	seqz	a5,a5
    8000352c:	00e7f7b3          	and	a5,a5,a4
    80003530:	10078863          	beqz	a5,80003640 <__memmove+0x14c>
    80003534:	00900793          	li	a5,9
    80003538:	1107f463          	bgeu	a5,a6,80003640 <__memmove+0x14c>
    8000353c:	0036581b          	srliw	a6,a2,0x3
    80003540:	fff8081b          	addiw	a6,a6,-1
    80003544:	02081813          	slli	a6,a6,0x20
    80003548:	01d85893          	srli	a7,a6,0x1d
    8000354c:	00858813          	addi	a6,a1,8
    80003550:	00058793          	mv	a5,a1
    80003554:	00050713          	mv	a4,a0
    80003558:	01088833          	add	a6,a7,a6
    8000355c:	0007b883          	ld	a7,0(a5)
    80003560:	00878793          	addi	a5,a5,8
    80003564:	00870713          	addi	a4,a4,8
    80003568:	ff173c23          	sd	a7,-8(a4)
    8000356c:	ff0798e3          	bne	a5,a6,8000355c <__memmove+0x68>
    80003570:	ff867713          	andi	a4,a2,-8
    80003574:	02071793          	slli	a5,a4,0x20
    80003578:	0207d793          	srli	a5,a5,0x20
    8000357c:	00f585b3          	add	a1,a1,a5
    80003580:	40e686bb          	subw	a3,a3,a4
    80003584:	00f507b3          	add	a5,a0,a5
    80003588:	06e60463          	beq	a2,a4,800035f0 <__memmove+0xfc>
    8000358c:	0005c703          	lbu	a4,0(a1)
    80003590:	00e78023          	sb	a4,0(a5)
    80003594:	04068e63          	beqz	a3,800035f0 <__memmove+0xfc>
    80003598:	0015c603          	lbu	a2,1(a1)
    8000359c:	00100713          	li	a4,1
    800035a0:	00c780a3          	sb	a2,1(a5)
    800035a4:	04e68663          	beq	a3,a4,800035f0 <__memmove+0xfc>
    800035a8:	0025c603          	lbu	a2,2(a1)
    800035ac:	00200713          	li	a4,2
    800035b0:	00c78123          	sb	a2,2(a5)
    800035b4:	02e68e63          	beq	a3,a4,800035f0 <__memmove+0xfc>
    800035b8:	0035c603          	lbu	a2,3(a1)
    800035bc:	00300713          	li	a4,3
    800035c0:	00c781a3          	sb	a2,3(a5)
    800035c4:	02e68663          	beq	a3,a4,800035f0 <__memmove+0xfc>
    800035c8:	0045c603          	lbu	a2,4(a1)
    800035cc:	00400713          	li	a4,4
    800035d0:	00c78223          	sb	a2,4(a5)
    800035d4:	00e68e63          	beq	a3,a4,800035f0 <__memmove+0xfc>
    800035d8:	0055c603          	lbu	a2,5(a1)
    800035dc:	00500713          	li	a4,5
    800035e0:	00c782a3          	sb	a2,5(a5)
    800035e4:	00e68663          	beq	a3,a4,800035f0 <__memmove+0xfc>
    800035e8:	0065c703          	lbu	a4,6(a1)
    800035ec:	00e78323          	sb	a4,6(a5)
    800035f0:	00813403          	ld	s0,8(sp)
    800035f4:	01010113          	addi	sp,sp,16
    800035f8:	00008067          	ret
    800035fc:	02061713          	slli	a4,a2,0x20
    80003600:	02075713          	srli	a4,a4,0x20
    80003604:	00e587b3          	add	a5,a1,a4
    80003608:	f0f574e3          	bgeu	a0,a5,80003510 <__memmove+0x1c>
    8000360c:	02069613          	slli	a2,a3,0x20
    80003610:	02065613          	srli	a2,a2,0x20
    80003614:	fff64613          	not	a2,a2
    80003618:	00e50733          	add	a4,a0,a4
    8000361c:	00c78633          	add	a2,a5,a2
    80003620:	fff7c683          	lbu	a3,-1(a5)
    80003624:	fff78793          	addi	a5,a5,-1
    80003628:	fff70713          	addi	a4,a4,-1
    8000362c:	00d70023          	sb	a3,0(a4)
    80003630:	fec798e3          	bne	a5,a2,80003620 <__memmove+0x12c>
    80003634:	00813403          	ld	s0,8(sp)
    80003638:	01010113          	addi	sp,sp,16
    8000363c:	00008067          	ret
    80003640:	02069713          	slli	a4,a3,0x20
    80003644:	02075713          	srli	a4,a4,0x20
    80003648:	00170713          	addi	a4,a4,1
    8000364c:	00e50733          	add	a4,a0,a4
    80003650:	00050793          	mv	a5,a0
    80003654:	0005c683          	lbu	a3,0(a1)
    80003658:	00178793          	addi	a5,a5,1
    8000365c:	00158593          	addi	a1,a1,1
    80003660:	fed78fa3          	sb	a3,-1(a5)
    80003664:	fee798e3          	bne	a5,a4,80003654 <__memmove+0x160>
    80003668:	f89ff06f          	j	800035f0 <__memmove+0xfc>

000000008000366c <__putc>:
    8000366c:	fe010113          	addi	sp,sp,-32
    80003670:	00813823          	sd	s0,16(sp)
    80003674:	00113c23          	sd	ra,24(sp)
    80003678:	02010413          	addi	s0,sp,32
    8000367c:	00050793          	mv	a5,a0
    80003680:	fef40593          	addi	a1,s0,-17
    80003684:	00100613          	li	a2,1
    80003688:	00000513          	li	a0,0
    8000368c:	fef407a3          	sb	a5,-17(s0)
    80003690:	fffff097          	auipc	ra,0xfffff
    80003694:	b3c080e7          	jalr	-1220(ra) # 800021cc <console_write>
    80003698:	01813083          	ld	ra,24(sp)
    8000369c:	01013403          	ld	s0,16(sp)
    800036a0:	02010113          	addi	sp,sp,32
    800036a4:	00008067          	ret

00000000800036a8 <__getc>:
    800036a8:	fe010113          	addi	sp,sp,-32
    800036ac:	00813823          	sd	s0,16(sp)
    800036b0:	00113c23          	sd	ra,24(sp)
    800036b4:	02010413          	addi	s0,sp,32
    800036b8:	fe840593          	addi	a1,s0,-24
    800036bc:	00100613          	li	a2,1
    800036c0:	00000513          	li	a0,0
    800036c4:	fffff097          	auipc	ra,0xfffff
    800036c8:	ae8080e7          	jalr	-1304(ra) # 800021ac <console_read>
    800036cc:	fe844503          	lbu	a0,-24(s0)
    800036d0:	01813083          	ld	ra,24(sp)
    800036d4:	01013403          	ld	s0,16(sp)
    800036d8:	02010113          	addi	sp,sp,32
    800036dc:	00008067          	ret

00000000800036e0 <console_handler>:
    800036e0:	fe010113          	addi	sp,sp,-32
    800036e4:	00813823          	sd	s0,16(sp)
    800036e8:	00113c23          	sd	ra,24(sp)
    800036ec:	00913423          	sd	s1,8(sp)
    800036f0:	02010413          	addi	s0,sp,32
    800036f4:	14202773          	csrr	a4,scause
    800036f8:	100027f3          	csrr	a5,sstatus
    800036fc:	0027f793          	andi	a5,a5,2
    80003700:	06079e63          	bnez	a5,8000377c <console_handler+0x9c>
    80003704:	00074c63          	bltz	a4,8000371c <console_handler+0x3c>
    80003708:	01813083          	ld	ra,24(sp)
    8000370c:	01013403          	ld	s0,16(sp)
    80003710:	00813483          	ld	s1,8(sp)
    80003714:	02010113          	addi	sp,sp,32
    80003718:	00008067          	ret
    8000371c:	0ff77713          	andi	a4,a4,255
    80003720:	00900793          	li	a5,9
    80003724:	fef712e3          	bne	a4,a5,80003708 <console_handler+0x28>
    80003728:	ffffe097          	auipc	ra,0xffffe
    8000372c:	6dc080e7          	jalr	1756(ra) # 80001e04 <plic_claim>
    80003730:	00a00793          	li	a5,10
    80003734:	00050493          	mv	s1,a0
    80003738:	02f50c63          	beq	a0,a5,80003770 <console_handler+0x90>
    8000373c:	fc0506e3          	beqz	a0,80003708 <console_handler+0x28>
    80003740:	00050593          	mv	a1,a0
    80003744:	00001517          	auipc	a0,0x1
    80003748:	9ac50513          	addi	a0,a0,-1620 # 800040f0 <CONSOLE_STATUS+0xe0>
    8000374c:	fffff097          	auipc	ra,0xfffff
    80003750:	afc080e7          	jalr	-1284(ra) # 80002248 <__printf>
    80003754:	01013403          	ld	s0,16(sp)
    80003758:	01813083          	ld	ra,24(sp)
    8000375c:	00048513          	mv	a0,s1
    80003760:	00813483          	ld	s1,8(sp)
    80003764:	02010113          	addi	sp,sp,32
    80003768:	ffffe317          	auipc	t1,0xffffe
    8000376c:	6d430067          	jr	1748(t1) # 80001e3c <plic_complete>
    80003770:	fffff097          	auipc	ra,0xfffff
    80003774:	3e0080e7          	jalr	992(ra) # 80002b50 <uartintr>
    80003778:	fddff06f          	j	80003754 <console_handler+0x74>
    8000377c:	00001517          	auipc	a0,0x1
    80003780:	a7450513          	addi	a0,a0,-1420 # 800041f0 <digits+0x78>
    80003784:	fffff097          	auipc	ra,0xfffff
    80003788:	a68080e7          	jalr	-1432(ra) # 800021ec <panic>
	...
