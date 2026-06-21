
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00006117          	auipc	sp,0x6
    80000004:	a9813103          	ld	sp,-1384(sp) # 80005a98 <_GLOBAL_OFFSET_TABLE_+0x18>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	55c020ef          	jal	ra,80002578 <start>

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
    sd ra, 224(sp)
    80001008:	0e113023          	sd	ra,224(sp)
    sd s11, 216(sp)
    8000100c:	0db13c23          	sd	s11,216(sp)
    sd s10, 208(sp)
    80001010:	0da13823          	sd	s10,208(sp)
    sd s9, 200(sp)
    80001014:	0d913423          	sd	s9,200(sp)
    sd s8, 192(sp)
    80001018:	0d813023          	sd	s8,192(sp)
    sd s7, 184(sp)
    8000101c:	0b713c23          	sd	s7,184(sp)
    sd s6, 176(sp)
    80001020:	0b613823          	sd	s6,176(sp)
    sd s5, 168(sp)
    80001024:	0b513423          	sd	s5,168(sp)
    sd s4, 160(sp)
    80001028:	0b413023          	sd	s4,160(sp)
    sd s3, 152(sp)
    8000102c:	09313c23          	sd	s3,152(sp)
    sd s2, 144(sp)
    80001030:	09213823          	sd	s2,144(sp)
    sd s1, 136(sp)
    80001034:	08913423          	sd	s1,136(sp)
    sd s0, 128(sp)
    80001038:	08813023          	sd	s0,128(sp)
    sd t6, 120(sp)
    8000103c:	07f13c23          	sd	t6,120(sp)
    sd t5, 112(sp)
    80001040:	07e13823          	sd	t5,112(sp)
    sd t4, 104(sp)
    80001044:	07d13423          	sd	t4,104(sp)
    sd t3, 96(sp)
    80001048:	07c13023          	sd	t3,96(sp)
    sd t2, 88(sp)
    8000104c:	04713c23          	sd	t2,88(sp)
    sd t1, 80(sp)
    80001050:	04613823          	sd	t1,80(sp)
    sd t0, 72(sp)
    80001054:	04513423          	sd	t0,72(sp)
    sd a7, 64(sp)
    80001058:	05113023          	sd	a7,64(sp)
    sd a6, 56(sp)
    8000105c:	03013c23          	sd	a6,56(sp)
    sd a5, 48(sp)
    80001060:	02f13823          	sd	a5,48(sp)
    sd a4, 40(sp)
    80001064:	02e13423          	sd	a4,40(sp)
    sd a3, 32(sp)
    80001068:	02d13023          	sd	a3,32(sp)
    sd a2, 24(sp)
    8000106c:	00c13c23          	sd	a2,24(sp)
    sd a1, 16(sp)
    80001070:	00b13823          	sd	a1,16(sp)
    sd a0, 8(sp)
    80001074:	00a13423          	sd	a0,8(sp)
    csrr t0, scause
    80001078:	142022f3          	csrr	t0,scause
    csrr t1, sepc
    8000107c:	14102373          	csrr	t1,sepc
    csrr t2, sstatus
    80001080:	100023f3          	csrr	t2,sstatus
    sd t0, (sp)
    80001084:	00513023          	sd	t0,0(sp)
    sd t1, 240(sp)
    80001088:	0e613823          	sd	t1,240(sp)
    sd t2, 232(sp)
    8000108c:	0e713423          	sd	t2,232(sp)

    #azuriraj sp u trenutnoj niti
    mv a0, sp
    80001090:	00010513          	mv	a0,sp
    call set_sp
    80001094:	1d4010ef          	jal	ra,80002268 <set_sp>

    call trap_dispatch
    80001098:	20c010ef          	jal	ra,800022a4 <trap_dispatch>

    #uzmi sp iz trenutne niti za slucaj da se promenila
    call get_sp
    8000109c:	190010ef          	jal	ra,8000222c <get_sp>
    mv sp, a0
    800010a0:	00050113          	mv	sp,a0

    #load context
    ld t1, 240(sp)
    800010a4:	0f013303          	ld	t1,240(sp)
    ld t2, 232(sp)
    800010a8:	0e813383          	ld	t2,232(sp)
    csrw sstatus, t2
    800010ac:	10039073          	csrw	sstatus,t2
    csrw sepc, t1
    800010b0:	14131073          	csrw	sepc,t1
    ld ra, 224(sp)
    800010b4:	0e013083          	ld	ra,224(sp)
    ld s11, 216(sp)
    800010b8:	0d813d83          	ld	s11,216(sp)
    ld s10, 208(sp)
    800010bc:	0d013d03          	ld	s10,208(sp)
    ld s9, 200(sp)
    800010c0:	0c813c83          	ld	s9,200(sp)
    ld s8, 192(sp)
    800010c4:	0c013c03          	ld	s8,192(sp)
    ld s7, 184(sp)
    800010c8:	0b813b83          	ld	s7,184(sp)
    ld s6, 176(sp)
    800010cc:	0b013b03          	ld	s6,176(sp)
    ld s5, 168(sp)
    800010d0:	0a813a83          	ld	s5,168(sp)
    ld s4, 160(sp)
    800010d4:	0a013a03          	ld	s4,160(sp)
    ld s3, 152(sp)
    800010d8:	09813983          	ld	s3,152(sp)
    ld s2, 144(sp)
    800010dc:	09013903          	ld	s2,144(sp)
    ld s1, 136(sp)
    800010e0:	08813483          	ld	s1,136(sp)
    ld s0, 128(sp)
    800010e4:	08013403          	ld	s0,128(sp)
    ld t6, 120(sp)
    800010e8:	07813f83          	ld	t6,120(sp)
    ld t5, 112(sp)
    800010ec:	07013f03          	ld	t5,112(sp)
    ld t4, 104(sp)
    800010f0:	06813e83          	ld	t4,104(sp)
    ld t3, 96(sp)
    800010f4:	06013e03          	ld	t3,96(sp)
    ld t2, 88(sp)
    800010f8:	05813383          	ld	t2,88(sp)
    ld t1, 80(sp)
    800010fc:	05013303          	ld	t1,80(sp)
    ld t0, 72(sp)
    80001100:	04813283          	ld	t0,72(sp)
    ld a7, 64(sp)
    80001104:	04013883          	ld	a7,64(sp)
    ld a6, 56(sp)
    80001108:	03813803          	ld	a6,56(sp)
    ld a5, 48(sp)
    8000110c:	03013783          	ld	a5,48(sp)
    ld a4, 40(sp)
    80001110:	02813703          	ld	a4,40(sp)
    ld a3, 32(sp)
    80001114:	02013683          	ld	a3,32(sp)
    ld a2, 24(sp)
    80001118:	01813603          	ld	a2,24(sp)
    ld a1, 16(sp)
    8000111c:	01013583          	ld	a1,16(sp)
    ld a0, 8(sp)
    80001120:	00813503          	ld	a0,8(sp)
    addi sp, sp, 256
    80001124:	10010113          	addi	sp,sp,256
    80001128:	10200073          	sret

000000008000112c <syscall>:
#include "../h/syscall_c.h"
#include "../h/kernel/MemoryAllocator.h"

extern "C" uint64 syscall(uint64 a0, uint64 a1 = 0, uint64 a2 = 0, uint64 a3 = 0, uint64 a4 = 0, uint64 a5 = 0, uint64 a6 = 0, uint64 a7 = 0) {
    8000112c:	ff010113          	addi	sp,sp,-16
    80001130:	00813423          	sd	s0,8(sp)
    80001134:	01010413          	addi	s0,sp,16
    asm volatile("ecall");
    80001138:	00000073          	ecall
    return a0;
}
    8000113c:	00813403          	ld	s0,8(sp)
    80001140:	01010113          	addi	sp,sp,16
    80001144:	00008067          	ret

0000000080001148 <mem_alloc>:

void* mem_alloc(size_t size) {
    80001148:	ff010113          	addi	sp,sp,-16
    8000114c:	00113423          	sd	ra,8(sp)
    80001150:	00813023          	sd	s0,0(sp)
    80001154:	01010413          	addi	s0,sp,16
    return (void*)syscall(0x1, MemoryAllocator::blockify(size + 16)); // +16 se dodaje zbog header-a
    80001158:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    8000115c:	00000097          	auipc	ra,0x0
    80001160:	758080e7          	jalr	1880(ra) # 800018b4 <_ZN15MemoryAllocator8blockifyEm>
    80001164:	00050593          	mv	a1,a0
    80001168:	00000893          	li	a7,0
    8000116c:	00000813          	li	a6,0
    80001170:	00000793          	li	a5,0
    80001174:	00000713          	li	a4,0
    80001178:	00000693          	li	a3,0
    8000117c:	00000613          	li	a2,0
    80001180:	00100513          	li	a0,1
    80001184:	00000097          	auipc	ra,0x0
    80001188:	fa8080e7          	jalr	-88(ra) # 8000112c <syscall>
}
    8000118c:	00813083          	ld	ra,8(sp)
    80001190:	00013403          	ld	s0,0(sp)
    80001194:	01010113          	addi	sp,sp,16
    80001198:	00008067          	ret

000000008000119c <mem_free>:

int mem_free(void* start) {
    8000119c:	ff010113          	addi	sp,sp,-16
    800011a0:	00113423          	sd	ra,8(sp)
    800011a4:	00813023          	sd	s0,0(sp)
    800011a8:	01010413          	addi	s0,sp,16
    800011ac:	00050593          	mv	a1,a0
    return (int)syscall(0x2, (uint64)start);
    800011b0:	00000893          	li	a7,0
    800011b4:	00000813          	li	a6,0
    800011b8:	00000793          	li	a5,0
    800011bc:	00000713          	li	a4,0
    800011c0:	00000693          	li	a3,0
    800011c4:	00000613          	li	a2,0
    800011c8:	00200513          	li	a0,2
    800011cc:	00000097          	auipc	ra,0x0
    800011d0:	f60080e7          	jalr	-160(ra) # 8000112c <syscall>
}
    800011d4:	0005051b          	sext.w	a0,a0
    800011d8:	00813083          	ld	ra,8(sp)
    800011dc:	00013403          	ld	s0,0(sp)
    800011e0:	01010113          	addi	sp,sp,16
    800011e4:	00008067          	ret

00000000800011e8 <thread_create>:

int thread_create(thread_t *handle, void (*start_routine)(void *), void *arg) {
    800011e8:	fd010113          	addi	sp,sp,-48
    800011ec:	02113423          	sd	ra,40(sp)
    800011f0:	02813023          	sd	s0,32(sp)
    800011f4:	00913c23          	sd	s1,24(sp)
    800011f8:	01213823          	sd	s2,16(sp)
    800011fc:	01313423          	sd	s3,8(sp)
    80001200:	03010413          	addi	s0,sp,48
    80001204:	00050493          	mv	s1,a0
    80001208:	00058913          	mv	s2,a1
    8000120c:	00060993          	mv	s3,a2
    void* stack = MemoryAllocator::allocateStack();
    80001210:	00001097          	auipc	ra,0x1
    80001214:	878080e7          	jalr	-1928(ra) # 80001a88 <_ZN15MemoryAllocator13allocateStackEv>
    80001218:	00050713          	mv	a4,a0
    return (int)syscall(0x11, (uint64)handle, (uint64)start_routine, (uint64)arg, (uint64)stack);
    8000121c:	00000893          	li	a7,0
    80001220:	00000813          	li	a6,0
    80001224:	00000793          	li	a5,0
    80001228:	00098693          	mv	a3,s3
    8000122c:	00090613          	mv	a2,s2
    80001230:	00048593          	mv	a1,s1
    80001234:	01100513          	li	a0,17
    80001238:	00000097          	auipc	ra,0x0
    8000123c:	ef4080e7          	jalr	-268(ra) # 8000112c <syscall>
}
    80001240:	0005051b          	sext.w	a0,a0
    80001244:	02813083          	ld	ra,40(sp)
    80001248:	02013403          	ld	s0,32(sp)
    8000124c:	01813483          	ld	s1,24(sp)
    80001250:	01013903          	ld	s2,16(sp)
    80001254:	00813983          	ld	s3,8(sp)
    80001258:	03010113          	addi	sp,sp,48
    8000125c:	00008067          	ret

0000000080001260 <thread_exit>:

int thread_exit() {
    80001260:	ff010113          	addi	sp,sp,-16
    80001264:	00113423          	sd	ra,8(sp)
    80001268:	00813023          	sd	s0,0(sp)
    8000126c:	01010413          	addi	s0,sp,16
    return (int)syscall(0x12);
    80001270:	00000893          	li	a7,0
    80001274:	00000813          	li	a6,0
    80001278:	00000793          	li	a5,0
    8000127c:	00000713          	li	a4,0
    80001280:	00000693          	li	a3,0
    80001284:	00000613          	li	a2,0
    80001288:	00000593          	li	a1,0
    8000128c:	01200513          	li	a0,18
    80001290:	00000097          	auipc	ra,0x0
    80001294:	e9c080e7          	jalr	-356(ra) # 8000112c <syscall>
}
    80001298:	0005051b          	sext.w	a0,a0
    8000129c:	00813083          	ld	ra,8(sp)
    800012a0:	00013403          	ld	s0,0(sp)
    800012a4:	01010113          	addi	sp,sp,16
    800012a8:	00008067          	ret

00000000800012ac <thread_dispatch>:

void thread_dispatch() {
    800012ac:	ff010113          	addi	sp,sp,-16
    800012b0:	00113423          	sd	ra,8(sp)
    800012b4:	00813023          	sd	s0,0(sp)
    800012b8:	01010413          	addi	s0,sp,16
    syscall(0x13);
    800012bc:	00000893          	li	a7,0
    800012c0:	00000813          	li	a6,0
    800012c4:	00000793          	li	a5,0
    800012c8:	00000713          	li	a4,0
    800012cc:	00000693          	li	a3,0
    800012d0:	00000613          	li	a2,0
    800012d4:	00000593          	li	a1,0
    800012d8:	01300513          	li	a0,19
    800012dc:	00000097          	auipc	ra,0x0
    800012e0:	e50080e7          	jalr	-432(ra) # 8000112c <syscall>
}
    800012e4:	00813083          	ld	ra,8(sp)
    800012e8:	00013403          	ld	s0,0(sp)
    800012ec:	01010113          	addi	sp,sp,16
    800012f0:	00008067          	ret

00000000800012f4 <sem_open>:

int sem_open(sem_t *handle, unsigned init) {
    800012f4:	ff010113          	addi	sp,sp,-16
    800012f8:	00113423          	sd	ra,8(sp)
    800012fc:	00813023          	sd	s0,0(sp)
    80001300:	01010413          	addi	s0,sp,16
    return (int)syscall(0x21, (uint64)handle, (uint64)init);
    80001304:	00000893          	li	a7,0
    80001308:	00000813          	li	a6,0
    8000130c:	00000793          	li	a5,0
    80001310:	00000713          	li	a4,0
    80001314:	00000693          	li	a3,0
    80001318:	02059613          	slli	a2,a1,0x20
    8000131c:	02065613          	srli	a2,a2,0x20
    80001320:	00050593          	mv	a1,a0
    80001324:	02100513          	li	a0,33
    80001328:	00000097          	auipc	ra,0x0
    8000132c:	e04080e7          	jalr	-508(ra) # 8000112c <syscall>
}
    80001330:	0005051b          	sext.w	a0,a0
    80001334:	00813083          	ld	ra,8(sp)
    80001338:	00013403          	ld	s0,0(sp)
    8000133c:	01010113          	addi	sp,sp,16
    80001340:	00008067          	ret

0000000080001344 <sem_close>:

int sem_close(sem_t handle) {
    80001344:	ff010113          	addi	sp,sp,-16
    80001348:	00113423          	sd	ra,8(sp)
    8000134c:	00813023          	sd	s0,0(sp)
    80001350:	01010413          	addi	s0,sp,16
    80001354:	00050593          	mv	a1,a0
    return (int)syscall(0x22, (uint64)handle);
    80001358:	00000893          	li	a7,0
    8000135c:	00000813          	li	a6,0
    80001360:	00000793          	li	a5,0
    80001364:	00000713          	li	a4,0
    80001368:	00000693          	li	a3,0
    8000136c:	00000613          	li	a2,0
    80001370:	02200513          	li	a0,34
    80001374:	00000097          	auipc	ra,0x0
    80001378:	db8080e7          	jalr	-584(ra) # 8000112c <syscall>
}
    8000137c:	0005051b          	sext.w	a0,a0
    80001380:	00813083          	ld	ra,8(sp)
    80001384:	00013403          	ld	s0,0(sp)
    80001388:	01010113          	addi	sp,sp,16
    8000138c:	00008067          	ret

0000000080001390 <sem_wait>:

int sem_wait(sem_t id) {
    80001390:	ff010113          	addi	sp,sp,-16
    80001394:	00113423          	sd	ra,8(sp)
    80001398:	00813023          	sd	s0,0(sp)
    8000139c:	01010413          	addi	s0,sp,16
    800013a0:	00050593          	mv	a1,a0
    return (int)syscall(0x23, (uint64)id);
    800013a4:	00000893          	li	a7,0
    800013a8:	00000813          	li	a6,0
    800013ac:	00000793          	li	a5,0
    800013b0:	00000713          	li	a4,0
    800013b4:	00000693          	li	a3,0
    800013b8:	00000613          	li	a2,0
    800013bc:	02300513          	li	a0,35
    800013c0:	00000097          	auipc	ra,0x0
    800013c4:	d6c080e7          	jalr	-660(ra) # 8000112c <syscall>
}
    800013c8:	0005051b          	sext.w	a0,a0
    800013cc:	00813083          	ld	ra,8(sp)
    800013d0:	00013403          	ld	s0,0(sp)
    800013d4:	01010113          	addi	sp,sp,16
    800013d8:	00008067          	ret

00000000800013dc <sem_signal>:

int sem_signal(sem_t id) {
    800013dc:	ff010113          	addi	sp,sp,-16
    800013e0:	00113423          	sd	ra,8(sp)
    800013e4:	00813023          	sd	s0,0(sp)
    800013e8:	01010413          	addi	s0,sp,16
    800013ec:	00050593          	mv	a1,a0
    return (int)syscall(0x24, (uint64)id);
    800013f0:	00000893          	li	a7,0
    800013f4:	00000813          	li	a6,0
    800013f8:	00000793          	li	a5,0
    800013fc:	00000713          	li	a4,0
    80001400:	00000693          	li	a3,0
    80001404:	00000613          	li	a2,0
    80001408:	02400513          	li	a0,36
    8000140c:	00000097          	auipc	ra,0x0
    80001410:	d20080e7          	jalr	-736(ra) # 8000112c <syscall>
}
    80001414:	0005051b          	sext.w	a0,a0
    80001418:	00813083          	ld	ra,8(sp)
    8000141c:	00013403          	ld	s0,0(sp)
    80001420:	01010113          	addi	sp,sp,16
    80001424:	00008067          	ret

0000000080001428 <sem_wait_n>:

int sem_wait_n(sem_t id, unsigned n) {
    80001428:	ff010113          	addi	sp,sp,-16
    8000142c:	00113423          	sd	ra,8(sp)
    80001430:	00813023          	sd	s0,0(sp)
    80001434:	01010413          	addi	s0,sp,16
    return (int)syscall(0x25, (uint64)id, (uint64)n);
    80001438:	00000893          	li	a7,0
    8000143c:	00000813          	li	a6,0
    80001440:	00000793          	li	a5,0
    80001444:	00000713          	li	a4,0
    80001448:	00000693          	li	a3,0
    8000144c:	02059613          	slli	a2,a1,0x20
    80001450:	02065613          	srli	a2,a2,0x20
    80001454:	00050593          	mv	a1,a0
    80001458:	02500513          	li	a0,37
    8000145c:	00000097          	auipc	ra,0x0
    80001460:	cd0080e7          	jalr	-816(ra) # 8000112c <syscall>
}
    80001464:	0005051b          	sext.w	a0,a0
    80001468:	00813083          	ld	ra,8(sp)
    8000146c:	00013403          	ld	s0,0(sp)
    80001470:	01010113          	addi	sp,sp,16
    80001474:	00008067          	ret

0000000080001478 <sem_signal_n>:

int sem_signal_n(sem_t id, unsigned n) {
    80001478:	ff010113          	addi	sp,sp,-16
    8000147c:	00113423          	sd	ra,8(sp)
    80001480:	00813023          	sd	s0,0(sp)
    80001484:	01010413          	addi	s0,sp,16
    return (int)syscall(0x26, (uint64)id, (uint64)n);
    80001488:	00000893          	li	a7,0
    8000148c:	00000813          	li	a6,0
    80001490:	00000793          	li	a5,0
    80001494:	00000713          	li	a4,0
    80001498:	00000693          	li	a3,0
    8000149c:	02059613          	slli	a2,a1,0x20
    800014a0:	02065613          	srli	a2,a2,0x20
    800014a4:	00050593          	mv	a1,a0
    800014a8:	02600513          	li	a0,38
    800014ac:	00000097          	auipc	ra,0x0
    800014b0:	c80080e7          	jalr	-896(ra) # 8000112c <syscall>
}
    800014b4:	0005051b          	sext.w	a0,a0
    800014b8:	00813083          	ld	ra,8(sp)
    800014bc:	00013403          	ld	s0,0(sp)
    800014c0:	01010113          	addi	sp,sp,16
    800014c4:	00008067          	ret

00000000800014c8 <time_sleep>:

int time_sleep(time_t time) {
    800014c8:	ff010113          	addi	sp,sp,-16
    800014cc:	00113423          	sd	ra,8(sp)
    800014d0:	00813023          	sd	s0,0(sp)
    800014d4:	01010413          	addi	s0,sp,16
    800014d8:	00050593          	mv	a1,a0
    return (int)syscall(0x31, time);
    800014dc:	00000893          	li	a7,0
    800014e0:	00000813          	li	a6,0
    800014e4:	00000793          	li	a5,0
    800014e8:	00000713          	li	a4,0
    800014ec:	00000693          	li	a3,0
    800014f0:	00000613          	li	a2,0
    800014f4:	03100513          	li	a0,49
    800014f8:	00000097          	auipc	ra,0x0
    800014fc:	c34080e7          	jalr	-972(ra) # 8000112c <syscall>
}
    80001500:	0005051b          	sext.w	a0,a0
    80001504:	00813083          	ld	ra,8(sp)
    80001508:	00013403          	ld	s0,0(sp)
    8000150c:	01010113          	addi	sp,sp,16
    80001510:	00008067          	ret

0000000080001514 <_ZN7KThread7wrapperEPS_>:

        Scheduler::put(sleepingHead);
    }
}

void KThread::wrapper(KThread* t) {
    80001514:	ff010113          	addi	sp,sp,-16
    80001518:	00113423          	sd	ra,8(sp)
    8000151c:	00813023          	sd	s0,0(sp)
    80001520:	01010413          	addi	s0,sp,16
    t->startRoutine(t->arg);
    80001524:	01053783          	ld	a5,16(a0)
    80001528:	01853503          	ld	a0,24(a0)
    8000152c:	000780e7          	jalr	a5
    thread_exit();
    80001530:	00000097          	auipc	ra,0x0
    80001534:	d30080e7          	jalr	-720(ra) # 80001260 <thread_exit>
}
    80001538:	00813083          	ld	ra,8(sp)
    8000153c:	00013403          	ld	s0,0(sp)
    80001540:	01010113          	addi	sp,sp,16
    80001544:	00008067          	ret

0000000080001548 <_ZN7KThread5sleepEm>:
    if (time == 0) return -1;
    80001548:	0a050463          	beqz	a0,800015f0 <_ZN7KThread5sleepEm+0xa8>
int KThread::sleep(time_t time) {
    8000154c:	ff010113          	addi	sp,sp,-16
    80001550:	00113423          	sd	ra,8(sp)
    80001554:	00813023          	sd	s0,0(sp)
    80001558:	01010413          	addi	s0,sp,16
    KThread* tek = sleepingHead;
    8000155c:	00004797          	auipc	a5,0x4
    80001560:	5a47b783          	ld	a5,1444(a5) # 80005b00 <_ZN7KThread12sleepingHeadE>
    KThread* ptek = nullptr;
    80001564:	00000693          	li	a3,0
    while (tek && tek->sleepTime < time) {
    80001568:	00078e63          	beqz	a5,80001584 <_ZN7KThread5sleepEm+0x3c>
    8000156c:	0387e703          	lwu	a4,56(a5)
    80001570:	00a77a63          	bgeu	a4,a0,80001584 <_ZN7KThread5sleepEm+0x3c>
        time -= tek->sleepTime;
    80001574:	40e50533          	sub	a0,a0,a4
        ptek = tek;
    80001578:	00078693          	mv	a3,a5
        tek = tek->nextSleeping;
    8000157c:	0307b783          	ld	a5,48(a5)
    while (tek && tek->sleepTime < time) {
    80001580:	fe9ff06f          	j	80001568 <_ZN7KThread5sleepEm+0x20>
    if (!ptek) sleepingHead = running;
    80001584:	04068c63          	beqz	a3,800015dc <_ZN7KThread5sleepEm+0x94>
    else ptek->nextSleeping = running;
    80001588:	00004717          	auipc	a4,0x4
    8000158c:	58073703          	ld	a4,1408(a4) # 80005b08 <_ZN7KThread7runningE>
    80001590:	02e6b823          	sd	a4,48(a3)
    running->nextSleeping = tek;
    80001594:	00004717          	auipc	a4,0x4
    80001598:	57473703          	ld	a4,1396(a4) # 80005b08 <_ZN7KThread7runningE>
    8000159c:	02f73823          	sd	a5,48(a4)
    running->sleepTime = time;
    800015a0:	0005051b          	sext.w	a0,a0
    800015a4:	02a72c23          	sw	a0,56(a4)
    if (tek) tek->sleepTime -= time;
    800015a8:	00078863          	beqz	a5,800015b8 <_ZN7KThread5sleepEm+0x70>
    800015ac:	0387a703          	lw	a4,56(a5)
    800015b0:	40a7053b          	subw	a0,a4,a0
    800015b4:	02a7ac23          	sw	a0,56(a5)
    running = nullptr;
    800015b8:	00004797          	auipc	a5,0x4
    800015bc:	5407b823          	sd	zero,1360(a5) # 80005b08 <_ZN7KThread7runningE>
    Scheduler::yield();
    800015c0:	00000097          	auipc	ra,0x0
    800015c4:	29c080e7          	jalr	668(ra) # 8000185c <_ZN9Scheduler5yieldEv>
    return 0;
    800015c8:	00000513          	li	a0,0
}
    800015cc:	00813083          	ld	ra,8(sp)
    800015d0:	00013403          	ld	s0,0(sp)
    800015d4:	01010113          	addi	sp,sp,16
    800015d8:	00008067          	ret
    if (!ptek) sleepingHead = running;
    800015dc:	00004717          	auipc	a4,0x4
    800015e0:	52470713          	addi	a4,a4,1316 # 80005b00 <_ZN7KThread12sleepingHeadE>
    800015e4:	00873683          	ld	a3,8(a4)
    800015e8:	00d73023          	sd	a3,0(a4)
    800015ec:	fa9ff06f          	j	80001594 <_ZN7KThread5sleepEm+0x4c>
    if (time == 0) return -1;
    800015f0:	fff00513          	li	a0,-1
}
    800015f4:	00008067          	ret

00000000800015f8 <_ZN7KThread7tryWakeEv>:
    if (!sleepingHead) return;
    800015f8:	00004797          	auipc	a5,0x4
    800015fc:	5087b783          	ld	a5,1288(a5) # 80005b00 <_ZN7KThread12sleepingHeadE>
    80001600:	06078a63          	beqz	a5,80001674 <_ZN7KThread7tryWakeEv+0x7c>
    sleepingHead->sleepTime--;
    80001604:	0387a703          	lw	a4,56(a5)
    80001608:	fff7071b          	addiw	a4,a4,-1
    8000160c:	02e7ac23          	sw	a4,56(a5)
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001610:	00004797          	auipc	a5,0x4
    80001614:	4f07b783          	ld	a5,1264(a5) # 80005b00 <_ZN7KThread12sleepingHeadE>
    80001618:	04078e63          	beqz	a5,80001674 <_ZN7KThread7tryWakeEv+0x7c>
    8000161c:	0387a703          	lw	a4,56(a5)
    80001620:	04071a63          	bnez	a4,80001674 <_ZN7KThread7tryWakeEv+0x7c>
void KThread::tryWake() {
    80001624:	ff010113          	addi	sp,sp,-16
    80001628:	00113423          	sd	ra,8(sp)
    8000162c:	00813023          	sd	s0,0(sp)
    80001630:	01010413          	addi	s0,sp,16
    80001634:	00c0006f          	j	80001640 <_ZN7KThread7tryWakeEv+0x48>
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001638:	0387a703          	lw	a4,56(a5)
    8000163c:	02071463          	bnez	a4,80001664 <_ZN7KThread7tryWakeEv+0x6c>
        sleepingHead = sleepingHead->nextSleeping;
    80001640:	0307b503          	ld	a0,48(a5)
    80001644:	00004717          	auipc	a4,0x4
    80001648:	4aa73e23          	sd	a0,1212(a4) # 80005b00 <_ZN7KThread12sleepingHeadE>
        t->nextSleeping = nullptr;
    8000164c:	0207b823          	sd	zero,48(a5)
        Scheduler::put(sleepingHead);
    80001650:	00000097          	auipc	ra,0x0
    80001654:	188080e7          	jalr	392(ra) # 800017d8 <_ZN9Scheduler3putEP7KThread>
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001658:	00004797          	auipc	a5,0x4
    8000165c:	4a87b783          	ld	a5,1192(a5) # 80005b00 <_ZN7KThread12sleepingHeadE>
    80001660:	fc079ce3          	bnez	a5,80001638 <_ZN7KThread7tryWakeEv+0x40>
}
    80001664:	00813083          	ld	ra,8(sp)
    80001668:	00013403          	ld	s0,0(sp)
    8000166c:	01010113          	addi	sp,sp,16
    80001670:	00008067          	ret
    80001674:	00008067          	ret

0000000080001678 <_ZN7KThread10threadExitEv>:

int KThread::threadExit() {
    80001678:	fe010113          	addi	sp,sp,-32
    8000167c:	00113c23          	sd	ra,24(sp)
    80001680:	00813823          	sd	s0,16(sp)
    80001684:	00913423          	sd	s1,8(sp)
    80001688:	02010413          	addi	s0,sp,32
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    8000168c:	00004797          	auipc	a5,0x4
    80001690:	47c7b783          	ld	a5,1148(a5) # 80005b08 <_ZN7KThread7runningE>
    80001694:	0087b503          	ld	a0,8(a5)
    80001698:	00000097          	auipc	ra,0x0
    8000169c:	434080e7          	jalr	1076(ra) # 80001acc <_ZN15MemoryAllocator7memFreeEPv>
    800016a0:	04051263          	bnez	a0,800016e4 <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    800016a4:	00004517          	auipc	a0,0x4
    800016a8:	46453503          	ld	a0,1124(a0) # 80005b08 <_ZN7KThread7runningE>
    800016ac:	00000097          	auipc	ra,0x0
    800016b0:	420080e7          	jalr	1056(ra) # 80001acc <_ZN15MemoryAllocator7memFreeEPv>
    800016b4:	00050493          	mv	s1,a0
    800016b8:	02051a63          	bnez	a0,800016ec <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    800016bc:	00004797          	auipc	a5,0x4
    800016c0:	4407b623          	sd	zero,1100(a5) # 80005b08 <_ZN7KThread7runningE>

    Scheduler::yield();
    800016c4:	00000097          	auipc	ra,0x0
    800016c8:	198080e7          	jalr	408(ra) # 8000185c <_ZN9Scheduler5yieldEv>
    return 0;
}
    800016cc:	00048513          	mv	a0,s1
    800016d0:	01813083          	ld	ra,24(sp)
    800016d4:	01013403          	ld	s0,16(sp)
    800016d8:	00813483          	ld	s1,8(sp)
    800016dc:	02010113          	addi	sp,sp,32
    800016e0:	00008067          	ret
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    800016e4:	fff00493          	li	s1,-1
    800016e8:	fe5ff06f          	j	800016cc <_ZN7KThread10threadExitEv+0x54>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    800016ec:	ffe00493          	li	s1,-2
    800016f0:	fddff06f          	j	800016cc <_ZN7KThread10threadExitEv+0x54>

00000000800016f4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>:

int KThread::threadCreate(thread_t *handle, void (*start_routine)(void *), void *arg, void *stack_space) {
    800016f4:	fd010113          	addi	sp,sp,-48
    800016f8:	02113423          	sd	ra,40(sp)
    800016fc:	02813023          	sd	s0,32(sp)
    80001700:	00913c23          	sd	s1,24(sp)
    80001704:	01213823          	sd	s2,16(sp)
    80001708:	01313423          	sd	s3,8(sp)
    8000170c:	01413023          	sd	s4,0(sp)
    80001710:	03010413          	addi	s0,sp,48
    80001714:	00050913          	mv	s2,a0
    80001718:	00058a13          	mv	s4,a1
    8000171c:	00060993          	mv	s3,a2
    80001720:	00068493          	mv	s1,a3
    (*handle) = (thread_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KThread)));
    80001724:	04000513          	li	a0,64
    80001728:	00000097          	auipc	ra,0x0
    8000172c:	18c080e7          	jalr	396(ra) # 800018b4 <_ZN15MemoryAllocator8blockifyEm>
    80001730:	00000097          	auipc	ra,0x0
    80001734:	228080e7          	jalr	552(ra) # 80001958 <_ZN15MemoryAllocator8memAllocEm>
    80001738:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    8000173c:	08050a63          	beqz	a0,800017d0 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xdc>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    80001740:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - DEFAULT_STACK_SIZE - MEM_BLOCK_SIZE + 16;
    80001744:	fffff7b7          	lui	a5,0xfffff
    80001748:	fd078793          	addi	a5,a5,-48 # ffffffffffffefd0 <end+0xffffffff7fff8210>
    8000174c:	00f487b3          	add	a5,s1,a5
    80001750:	00f53423          	sd	a5,8(a0)
    t->startRoutine = start_routine;
    80001754:	01453823          	sd	s4,16(a0)
    t->arg = arg;
    80001758:	01353c23          	sd	s3,24(a0)
    t->nextReady = nullptr;
    8000175c:	02053023          	sd	zero,32(a0)
    t->nextBlocked = nullptr;
    80001760:	02053423          	sd	zero,40(a0)
    t->nextSleeping = nullptr;
    80001764:	02053823          	sd	zero,48(a0)
    t->sleepTime = 0;
    80001768:	02052c23          	sw	zero,56(a0)

    uint64 sstatus = (1 << 5);

    // kreiranje novog konteksta
    asm volatile("mv s0, %0" : : "r" (t->sp));
    8000176c:	00048413          	mv	s0,s1
    asm volatile("mv s1, %0" : : "r" (wrapper)); // sepc
    80001770:	00000797          	auipc	a5,0x0
    80001774:	da478793          	addi	a5,a5,-604 # 80001514 <_ZN7KThread7wrapperEPS_>
    80001778:	00078493          	mv	s1,a5
    asm volatile("mv s2, %0" : : "r"(sstatus));
    8000177c:	02000793          	li	a5,32
    80001780:	00078913          	mv	s2,a5
    asm volatile("mv s3, %0" : : "r" (t));
    80001784:	00050993          	mv	s3,a0
    asm volatile("sd s0, -8(s0)\n"
                 "addi s0, s0, -256\n"
                 "sd s1, 240(s0)\n"
                 "sd s2, 232(s0)\n"
                 "sd s3, 8(s0)");
    80001788:	fe843c23          	sd	s0,-8(s0)
    8000178c:	f0040413          	addi	s0,s0,-256
    80001790:	0e943823          	sd	s1,240(s0)
    80001794:	0f243423          	sd	s2,232(s0)
    80001798:	01343423          	sd	s3,8(s0)
    asm volatile("mv %0, s0" : "=r"(t->sp));
    8000179c:	00040793          	mv	a5,s0
    800017a0:	00f53023          	sd	a5,0(a0)

    Scheduler::put(t);
    800017a4:	00000097          	auipc	ra,0x0
    800017a8:	034080e7          	jalr	52(ra) # 800017d8 <_ZN9Scheduler3putEP7KThread>
    return 0;
    800017ac:	00000513          	li	a0,0
    800017b0:	02813083          	ld	ra,40(sp)
    800017b4:	02013403          	ld	s0,32(sp)
    800017b8:	01813483          	ld	s1,24(sp)
    800017bc:	01013903          	ld	s2,16(sp)
    800017c0:	00813983          	ld	s3,8(sp)
    800017c4:	00013a03          	ld	s4,0(sp)
    800017c8:	03010113          	addi	sp,sp,48
    800017cc:	00008067          	ret
    if (*handle == nullptr) return -1;
    800017d0:	fff00513          	li	a0,-1
    800017d4:	fddff06f          	j	800017b0 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xbc>

00000000800017d8 <_ZN9Scheduler3putEP7KThread>:
    put(KThread::running);
    KThread::running = get();
    KThread::timeLeft = DEFAULT_TIME_SLICE;
}

void Scheduler::put(KThread* t) {
    800017d8:	ff010113          	addi	sp,sp,-16
    800017dc:	00813423          	sd	s0,8(sp)
    800017e0:	01010413          	addi	s0,sp,16
    if (t == nullptr) return;
    800017e4:	02050263          	beqz	a0,80001808 <_ZN9Scheduler3putEP7KThread+0x30>
    if (readyHead == nullptr) {
    800017e8:	00004797          	auipc	a5,0x4
    800017ec:	3387b783          	ld	a5,824(a5) # 80005b20 <_ZN9Scheduler9readyHeadE>
    800017f0:	02078263          	beqz	a5,80001814 <_ZN9Scheduler3putEP7KThread+0x3c>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    800017f4:	00004797          	auipc	a5,0x4
    800017f8:	32c78793          	addi	a5,a5,812 # 80005b20 <_ZN9Scheduler9readyHeadE>
    800017fc:	0087b703          	ld	a4,8(a5)
    80001800:	02a73023          	sd	a0,32(a4)
        readyTail = t;
    80001804:	00a7b423          	sd	a0,8(a5)
    }
}
    80001808:	00813403          	ld	s0,8(sp)
    8000180c:	01010113          	addi	sp,sp,16
    80001810:	00008067          	ret
        readyHead = readyTail = t;
    80001814:	00004797          	auipc	a5,0x4
    80001818:	30c78793          	addi	a5,a5,780 # 80005b20 <_ZN9Scheduler9readyHeadE>
    8000181c:	00a7b423          	sd	a0,8(a5)
    80001820:	00a7b023          	sd	a0,0(a5)
    80001824:	fe5ff06f          	j	80001808 <_ZN9Scheduler3putEP7KThread+0x30>

0000000080001828 <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    80001828:	ff010113          	addi	sp,sp,-16
    8000182c:	00813423          	sd	s0,8(sp)
    80001830:	01010413          	addi	s0,sp,16
    if (readyHead == nullptr) return nullptr;
    80001834:	00004517          	auipc	a0,0x4
    80001838:	2ec53503          	ld	a0,748(a0) # 80005b20 <_ZN9Scheduler9readyHeadE>
    8000183c:	00050a63          	beqz	a0,80001850 <_ZN9Scheduler3getEv+0x28>

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    80001840:	02053783          	ld	a5,32(a0)
    80001844:	00004717          	auipc	a4,0x4
    80001848:	2cf73e23          	sd	a5,732(a4) # 80005b20 <_ZN9Scheduler9readyHeadE>
    ret->nextReady = nullptr;
    8000184c:	02053023          	sd	zero,32(a0)
    return ret;
}
    80001850:	00813403          	ld	s0,8(sp)
    80001854:	01010113          	addi	sp,sp,16
    80001858:	00008067          	ret

000000008000185c <_ZN9Scheduler5yieldEv>:
void Scheduler::yield() {
    8000185c:	fe010113          	addi	sp,sp,-32
    80001860:	00113c23          	sd	ra,24(sp)
    80001864:	00813823          	sd	s0,16(sp)
    80001868:	00913423          	sd	s1,8(sp)
    8000186c:	02010413          	addi	s0,sp,32
    put(KThread::running);
    80001870:	00004497          	auipc	s1,0x4
    80001874:	2484b483          	ld	s1,584(s1) # 80005ab8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001878:	0004b503          	ld	a0,0(s1)
    8000187c:	00000097          	auipc	ra,0x0
    80001880:	f5c080e7          	jalr	-164(ra) # 800017d8 <_ZN9Scheduler3putEP7KThread>
    KThread::running = get();
    80001884:	00000097          	auipc	ra,0x0
    80001888:	fa4080e7          	jalr	-92(ra) # 80001828 <_ZN9Scheduler3getEv>
    8000188c:	00a4b023          	sd	a0,0(s1)
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    80001890:	00004797          	auipc	a5,0x4
    80001894:	2207b783          	ld	a5,544(a5) # 80005ab0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001898:	00200713          	li	a4,2
    8000189c:	00e7b023          	sd	a4,0(a5)
}
    800018a0:	01813083          	ld	ra,24(sp)
    800018a4:	01013403          	ld	s0,16(sp)
    800018a8:	00813483          	ld	s1,8(sp)
    800018ac:	02010113          	addi	sp,sp,32
    800018b0:	00008067          	ret

00000000800018b4 <_ZN15MemoryAllocator8blockifyEm>:

#include "../../h/kernel/KThread.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    800018b4:	ff010113          	addi	sp,sp,-16
    800018b8:	00813423          	sd	s0,8(sp)
    800018bc:	01010413          	addi	s0,sp,16
    return (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    800018c0:	03f50513          	addi	a0,a0,63
}
    800018c4:	00655513          	srli	a0,a0,0x6
    800018c8:	00813403          	ld	s0,8(sp)
    800018cc:	01010113          	addi	sp,sp,16
    800018d0:	00008067          	ret

00000000800018d4 <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
}

void MemoryAllocator::initMemory() {
    800018d4:	ff010113          	addi	sp,sp,-16
    800018d8:	00813423          	sd	s0,8(sp)
    800018dc:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    800018e0:	00004797          	auipc	a5,0x4
    800018e4:	1a87b783          	ld	a5,424(a5) # 80005a88 <_GLOBAL_OFFSET_TABLE_+0x8>
    800018e8:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    800018ec:	00004717          	auipc	a4,0x4
    800018f0:	1bc73703          	ld	a4,444(a4) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x28>
    800018f4:	00073703          	ld	a4,0(a4)
    800018f8:	40f70733          	sub	a4,a4,a5
    800018fc:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    80001900:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    80001904:	00004717          	auipc	a4,0x4
    80001908:	22f73a23          	sd	a5,564(a4) # 80005b38 <_ZN15MemoryAllocator6fmHeadE>
}
    8000190c:	00813403          	ld	s0,8(sp)
    80001910:	01010113          	addi	sp,sp,16
    80001914:	00008067          	ret

0000000080001918 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    80001918:	ff010113          	addi	sp,sp,-16
    8000191c:	00813423          	sd	s0,8(sp)
    80001920:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    80001924:	02050463          	beqz	a0,8000194c <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    80001928:	02058263          	beqz	a1,8000194c <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    8000192c:	00053783          	ld	a5,0(a0)
    80001930:	00f50733          	add	a4,a0,a5
    80001934:	00b71c63          	bne	a4,a1,8000194c <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    80001938:	0085b703          	ld	a4,8(a1)
    8000193c:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    80001940:	0005b703          	ld	a4,0(a1)
    80001944:	00e787b3          	add	a5,a5,a4
    80001948:	00f53023          	sd	a5,0(a0)
}
    8000194c:	00813403          	ld	s0,8(sp)
    80001950:	01010113          	addi	sp,sp,16
    80001954:	00008067          	ret

0000000080001958 <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    80001958:	fd010113          	addi	sp,sp,-48
    8000195c:	02113423          	sd	ra,40(sp)
    80001960:	02813023          	sd	s0,32(sp)
    80001964:	00913c23          	sd	s1,24(sp)
    80001968:	01213823          	sd	s2,16(sp)
    8000196c:	01313423          	sd	s3,8(sp)
    80001970:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    80001974:	10050663          	beqz	a0,80001a80 <_ZN15MemoryAllocator8memAllocEm+0x128>
    size_t bsize = size*MEM_BLOCK_SIZE;
    80001978:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = fmHead;
    8000197c:	00004797          	auipc	a5,0x4
    80001980:	1bc7b783          	ld	a5,444(a5) # 80005b38 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001984:	00004717          	auipc	a4,0x4
    80001988:	12473703          	ld	a4,292(a4) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x28>
    8000198c:	00073683          	ld	a3,0(a4)
    80001990:	00004717          	auipc	a4,0x4
    80001994:	0f873703          	ld	a4,248(a4) # 80005a88 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001998:	00073703          	ld	a4,0(a4)
    8000199c:	40e686b3          	sub	a3,a3,a4
    800019a0:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;
    800019a4:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    800019a8:	00000913          	li	s2,0
    FreeMem* fm_prev = nullptr;
    800019ac:	00000613          	li	a2,0
    800019b0:	00c0006f          	j	800019bc <_ZN15MemoryAllocator8memAllocEm+0x64>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    800019b4:	00078613          	mv	a2,a5
        fm = fm->next;
    800019b8:	0087b783          	ld	a5,8(a5)
    while (fm) {
    800019bc:	02078263          	beqz	a5,800019e0 <_ZN15MemoryAllocator8memAllocEm+0x88>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    800019c0:	0007b703          	ld	a4,0(a5)
    800019c4:	fe9768e3          	bltu	a4,s1,800019b4 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    800019c8:	40970733          	sub	a4,a4,s1
    800019cc:	fed774e3          	bgeu	a4,a3,800019b4 <_ZN15MemoryAllocator8memAllocEm+0x5c>
            bf_prev = fm_prev;
    800019d0:	00060513          	mv	a0,a2
            best_fit = fm;
    800019d4:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    800019d8:	00070693          	mv	a3,a4
    800019dc:	fd9ff06f          	j	800019b4 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    }

    if (!best_fit) return nullptr;
    800019e0:	06090a63          	beqz	s2,80001a54 <_ZN15MemoryAllocator8memAllocEm+0xfc>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    800019e4:	00f00793          	li	a5,15
    800019e8:	02d7e263          	bltu	a5,a3,80001a0c <_ZN15MemoryAllocator8memAllocEm+0xb4>
        if (bf_prev) bf_prev->next = best_fit->next;
    800019ec:	00050863          	beqz	a0,800019fc <_ZN15MemoryAllocator8memAllocEm+0xa4>
    800019f0:	00893783          	ld	a5,8(s2)
    800019f4:	00f53423          	sd	a5,8(a0)
    800019f8:	0480006f          	j	80001a40 <_ZN15MemoryAllocator8memAllocEm+0xe8>
        else fmHead = best_fit->next;
    800019fc:	00893783          	ld	a5,8(s2)
    80001a00:	00004717          	auipc	a4,0x4
    80001a04:	12f73c23          	sd	a5,312(a4) # 80005b38 <_ZN15MemoryAllocator6fmHeadE>
    80001a08:	0380006f          	j	80001a40 <_ZN15MemoryAllocator8memAllocEm+0xe8>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    80001a0c:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    80001a10:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    80001a14:	06050063          	beqz	a0,80001a74 <_ZN15MemoryAllocator8memAllocEm+0x11c>
    80001a18:	01353423          	sd	s3,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    80001a1c:	00893783          	ld	a5,8(s2)
    80001a20:	00f9b423          	sd	a5,8(s3)

        tryMerge(bf_prev, remainder);
    80001a24:	00098593          	mv	a1,s3
    80001a28:	00000097          	auipc	ra,0x0
    80001a2c:	ef0080e7          	jalr	-272(ra) # 80001918 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    80001a30:	0089b583          	ld	a1,8(s3)
    80001a34:	00098513          	mv	a0,s3
    80001a38:	00000097          	auipc	ra,0x0
    80001a3c:	ee0080e7          	jalr	-288(ra) # 80001918 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    80001a40:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 1;
    *(uint64*)alloc = headerId;
    80001a44:	00003797          	auipc	a5,0x3
    80001a48:	5dc7b783          	ld	a5,1500(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001a4c:	00f93423          	sd	a5,8(s2)
    alloc = (uint64*)alloc + 1;
    80001a50:	01090913          	addi	s2,s2,16
    return alloc;
}
    80001a54:	00090513          	mv	a0,s2
    80001a58:	02813083          	ld	ra,40(sp)
    80001a5c:	02013403          	ld	s0,32(sp)
    80001a60:	01813483          	ld	s1,24(sp)
    80001a64:	01013903          	ld	s2,16(sp)
    80001a68:	00813983          	ld	s3,8(sp)
    80001a6c:	03010113          	addi	sp,sp,48
    80001a70:	00008067          	ret
        else fmHead = remainder;
    80001a74:	00004797          	auipc	a5,0x4
    80001a78:	0d37b223          	sd	s3,196(a5) # 80005b38 <_ZN15MemoryAllocator6fmHeadE>
    80001a7c:	fa1ff06f          	j	80001a1c <_ZN15MemoryAllocator8memAllocEm+0xc4>
    if (size == 0) return nullptr;
    80001a80:	00000913          	li	s2,0
    80001a84:	fd1ff06f          	j	80001a54 <_ZN15MemoryAllocator8memAllocEm+0xfc>

0000000080001a88 <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    80001a88:	ff010113          	addi	sp,sp,-16
    80001a8c:	00113423          	sd	ra,8(sp)
    80001a90:	00813023          	sd	s0,0(sp)
    80001a94:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE + 16);
    80001a98:	00001537          	lui	a0,0x1
    80001a9c:	01050513          	addi	a0,a0,16 # 1010 <_entry-0x7fffeff0>
    80001aa0:	00000097          	auipc	ra,0x0
    80001aa4:	e14080e7          	jalr	-492(ra) # 800018b4 <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    80001aa8:	00000097          	auipc	ra,0x0
    80001aac:	eb0080e7          	jalr	-336(ra) # 80001958 <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
    80001ab0:	ff053783          	ld	a5,-16(a0)
    80001ab4:	00f50533          	add	a0,a0,a5
}
    80001ab8:	ff050513          	addi	a0,a0,-16
    80001abc:	00813083          	ld	ra,8(sp)
    80001ac0:	00013403          	ld	s0,0(sp)
    80001ac4:	01010113          	addi	sp,sp,16
    80001ac8:	00008067          	ret

0000000080001acc <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001acc:	0a050e63          	beqz	a0,80001b88 <_ZN15MemoryAllocator7memFreeEPv+0xbc>
    start = (uint64*)start - 1;
    if (*(uint64*)start != headerId) return -2;
    80001ad0:	ff853703          	ld	a4,-8(a0)
    80001ad4:	00003797          	auipc	a5,0x3
    80001ad8:	54c7b783          	ld	a5,1356(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001adc:	0af71a63          	bne	a4,a5,80001b90 <_ZN15MemoryAllocator7memFreeEPv+0xc4>
int MemoryAllocator::memFree(void* start) {
    80001ae0:	fe010113          	addi	sp,sp,-32
    80001ae4:	00113c23          	sd	ra,24(sp)
    80001ae8:	00813823          	sd	s0,16(sp)
    80001aec:	00913423          	sd	s1,8(sp)
    80001af0:	01213023          	sd	s2,0(sp)
    80001af4:	02010413          	addi	s0,sp,32
    start = (size_t*)start - 1;
    80001af8:	ff050493          	addi	s1,a0,-16
    size_t size = *(size_t*)start;
    80001afc:	ff053783          	ld	a5,-16(a0)

    FreeMem* fm = fmHead;
    80001b00:	00004597          	auipc	a1,0x4
    80001b04:	0385b583          	ld	a1,56(a1) # 80005b38 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;
    80001b08:	00000913          	li	s2,0

    while (fm && (size_t)fm < (size_t)start) {
    80001b0c:	00058a63          	beqz	a1,80001b20 <_ZN15MemoryAllocator7memFreeEPv+0x54>
    80001b10:	0095f863          	bgeu	a1,s1,80001b20 <_ZN15MemoryAllocator7memFreeEPv+0x54>
        fm_prev = fm;
    80001b14:	00058913          	mv	s2,a1
        fm = fm->next;
    80001b18:	0085b583          	ld	a1,8(a1)
    while (fm && (size_t)fm < (size_t)start) {
    80001b1c:	ff1ff06f          	j	80001b0c <_ZN15MemoryAllocator7memFreeEPv+0x40>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001b20:	00f487b3          	add	a5,s1,a5
    80001b24:	00004717          	auipc	a4,0x4
    80001b28:	f8473703          	ld	a4,-124(a4) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001b2c:	00073703          	ld	a4,0(a4)
    80001b30:	06f76463          	bltu	a4,a5,80001b98 <_ZN15MemoryAllocator7memFreeEPv+0xcc>
    80001b34:	06f5e663          	bltu	a1,a5,80001ba0 <_ZN15MemoryAllocator7memFreeEPv+0xd4>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    80001b38:	04090263          	beqz	s2,80001b7c <_ZN15MemoryAllocator7memFreeEPv+0xb0>
    80001b3c:	00993423          	sd	s1,8(s2)
    else fmHead = new_fm;
    new_fm->next = fm;
    80001b40:	feb53c23          	sd	a1,-8(a0)

    tryMerge(new_fm, fm);
    80001b44:	00048513          	mv	a0,s1
    80001b48:	00000097          	auipc	ra,0x0
    80001b4c:	dd0080e7          	jalr	-560(ra) # 80001918 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(fm_prev, new_fm);
    80001b50:	00048593          	mv	a1,s1
    80001b54:	00090513          	mv	a0,s2
    80001b58:	00000097          	auipc	ra,0x0
    80001b5c:	dc0080e7          	jalr	-576(ra) # 80001918 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    return 0;
    80001b60:	00000513          	li	a0,0
    80001b64:	01813083          	ld	ra,24(sp)
    80001b68:	01013403          	ld	s0,16(sp)
    80001b6c:	00813483          	ld	s1,8(sp)
    80001b70:	00013903          	ld	s2,0(sp)
    80001b74:	02010113          	addi	sp,sp,32
    80001b78:	00008067          	ret
    else fmHead = new_fm;
    80001b7c:	00004797          	auipc	a5,0x4
    80001b80:	fa97be23          	sd	s1,-68(a5) # 80005b38 <_ZN15MemoryAllocator6fmHeadE>
    80001b84:	fbdff06f          	j	80001b40 <_ZN15MemoryAllocator7memFreeEPv+0x74>
    if (!start) return -1;
    80001b88:	fff00513          	li	a0,-1
    80001b8c:	00008067          	ret
    if (*(uint64*)start != headerId) return -2;
    80001b90:	ffe00513          	li	a0,-2
    80001b94:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001b98:	ffd00513          	li	a0,-3
    80001b9c:	fc9ff06f          	j	80001b64 <_ZN15MemoryAllocator7memFreeEPv+0x98>
    80001ba0:	ffd00513          	li	a0,-3
    80001ba4:	fc1ff06f          	j	80001b64 <_ZN15MemoryAllocator7memFreeEPv+0x98>

0000000080001ba8 <_ZN10KSemaphore7semOpenEPP4_semj>:
#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    80001ba8:	fe010113          	addi	sp,sp,-32
    80001bac:	00113c23          	sd	ra,24(sp)
    80001bb0:	00813823          	sd	s0,16(sp)
    80001bb4:	00913423          	sd	s1,8(sp)
    80001bb8:	01213023          	sd	s2,0(sp)
    80001bbc:	02010413          	addi	s0,sp,32
    80001bc0:	00050493          	mv	s1,a0
    80001bc4:	00058913          	mv	s2,a1
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    80001bc8:	01800513          	li	a0,24
    80001bcc:	00000097          	auipc	ra,0x0
    80001bd0:	ce8080e7          	jalr	-792(ra) # 800018b4 <_ZN15MemoryAllocator8blockifyEm>
    80001bd4:	00000097          	auipc	ra,0x0
    80001bd8:	d84080e7          	jalr	-636(ra) # 80001958 <_ZN15MemoryAllocator8memAllocEm>
    80001bdc:	00a4b023          	sd	a0,0(s1)
    if (*handle == nullptr) return -1;
    80001be0:	02050663          	beqz	a0,80001c0c <_ZN10KSemaphore7semOpenEPP4_semj+0x64>

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    80001be4:	01252023          	sw	s2,0(a0)
    s->blockedHead = nullptr;
    80001be8:	00053423          	sd	zero,8(a0)
    s->blockedTail = nullptr;
    80001bec:	00053823          	sd	zero,16(a0)
    return 0;
    80001bf0:	00000513          	li	a0,0
}
    80001bf4:	01813083          	ld	ra,24(sp)
    80001bf8:	01013403          	ld	s0,16(sp)
    80001bfc:	00813483          	ld	s1,8(sp)
    80001c00:	00013903          	ld	s2,0(sp)
    80001c04:	02010113          	addi	sp,sp,32
    80001c08:	00008067          	ret
    if (*handle == nullptr) return -1;
    80001c0c:	fff00513          	li	a0,-1
    80001c10:	fe5ff06f          	j	80001bf4 <_ZN10KSemaphore7semOpenEPP4_semj+0x4c>

0000000080001c14 <_ZN10KSemaphore8semCloseEP4_sem>:

int KSemaphore::semClose(sem_t handle) {
    80001c14:	fe010113          	addi	sp,sp,-32
    80001c18:	00113c23          	sd	ra,24(sp)
    80001c1c:	00813823          	sd	s0,16(sp)
    80001c20:	00913423          	sd	s1,8(sp)
    80001c24:	02010413          	addi	s0,sp,32
    80001c28:	00050493          	mv	s1,a0
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001c2c:	00000097          	auipc	ra,0x0
    80001c30:	ea0080e7          	jalr	-352(ra) # 80001acc <_ZN15MemoryAllocator7memFreeEPv>
    80001c34:	02051263          	bnez	a0,80001c58 <_ZN10KSemaphore8semCloseEP4_sem+0x44>
    *(uint64*)handle = 0xDEAD;
    80001c38:	0000e7b7          	lui	a5,0xe
    80001c3c:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80001c40:	00f4b023          	sd	a5,0(s1)
    handle = nullptr;
    return 0;
}
    80001c44:	01813083          	ld	ra,24(sp)
    80001c48:	01013403          	ld	s0,16(sp)
    80001c4c:	00813483          	ld	s1,8(sp)
    80001c50:	02010113          	addi	sp,sp,32
    80001c54:	00008067          	ret
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001c58:	fff00513          	li	a0,-1
    80001c5c:	fe9ff06f          	j	80001c44 <_ZN10KSemaphore8semCloseEP4_sem+0x30>

0000000080001c60 <_ZN10KSemaphore5blockEv>:
    val += n;
    unblock();
    return 0;
}

void KSemaphore::block() {
    80001c60:	ff010113          	addi	sp,sp,-16
    80001c64:	00113423          	sd	ra,8(sp)
    80001c68:	00813023          	sd	s0,0(sp)
    80001c6c:	01010413          	addi	s0,sp,16
    KThread::running->blockedWaiting = 1;
    80001c70:	00004797          	auipc	a5,0x4
    80001c74:	e487b783          	ld	a5,-440(a5) # 80005ab8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001c78:	0007b783          	ld	a5,0(a5)
    80001c7c:	00100713          	li	a4,1
    80001c80:	02e7ae23          	sw	a4,60(a5)
    if (blockedHead == nullptr) {
    80001c84:	00853703          	ld	a4,8(a0)
    80001c88:	02070e63          	beqz	a4,80001cc4 <_ZN10KSemaphore5blockEv+0x64>
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
    80001c8c:	01053703          	ld	a4,16(a0)
    80001c90:	02f73423          	sd	a5,40(a4)
        blockedTail = blockedTail->nextBlocked;
    80001c94:	01053783          	ld	a5,16(a0)
    80001c98:	0287b783          	ld	a5,40(a5)
    80001c9c:	00f53823          	sd	a5,16(a0)
    }
    KThread::running = nullptr;
    80001ca0:	00004797          	auipc	a5,0x4
    80001ca4:	e187b783          	ld	a5,-488(a5) # 80005ab8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001ca8:	0007b023          	sd	zero,0(a5)
    Scheduler::yield();
    80001cac:	00000097          	auipc	ra,0x0
    80001cb0:	bb0080e7          	jalr	-1104(ra) # 8000185c <_ZN9Scheduler5yieldEv>
}
    80001cb4:	00813083          	ld	ra,8(sp)
    80001cb8:	00013403          	ld	s0,0(sp)
    80001cbc:	01010113          	addi	sp,sp,16
    80001cc0:	00008067          	ret
        blockedTail = blockedHead = KThread::running;
    80001cc4:	00f53423          	sd	a5,8(a0)
    80001cc8:	00f53823          	sd	a5,16(a0)
    80001ccc:	fd5ff06f          	j	80001ca0 <_ZN10KSemaphore5blockEv+0x40>

0000000080001cd0 <_ZN10KSemaphore4waitEv>:
    if (val <= 0) block();
    80001cd0:	00052783          	lw	a5,0(a0)
    80001cd4:	00f05a63          	blez	a5,80001ce8 <_ZN10KSemaphore4waitEv+0x18>
    else val--;
    80001cd8:	fff7879b          	addiw	a5,a5,-1
    80001cdc:	00f52023          	sw	a5,0(a0)
}
    80001ce0:	00000513          	li	a0,0
    80001ce4:	00008067          	ret
int KSemaphore::wait() {
    80001ce8:	ff010113          	addi	sp,sp,-16
    80001cec:	00113423          	sd	ra,8(sp)
    80001cf0:	00813023          	sd	s0,0(sp)
    80001cf4:	01010413          	addi	s0,sp,16
    if (val <= 0) block();
    80001cf8:	00000097          	auipc	ra,0x0
    80001cfc:	f68080e7          	jalr	-152(ra) # 80001c60 <_ZN10KSemaphore5blockEv>
}
    80001d00:	00000513          	li	a0,0
    80001d04:	00813083          	ld	ra,8(sp)
    80001d08:	00013403          	ld	s0,0(sp)
    80001d0c:	01010113          	addi	sp,sp,16
    80001d10:	00008067          	ret

0000000080001d14 <_ZN10KSemaphore5waitNEj>:
    KThread::running->blockedWaiting = n;
    80001d14:	00004797          	auipc	a5,0x4
    80001d18:	da47b783          	ld	a5,-604(a5) # 80005ab8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001d1c:	0007b783          	ld	a5,0(a5)
    80001d20:	02b7ae23          	sw	a1,60(a5)
    if (val < (int)n) block();
    80001d24:	00052783          	lw	a5,0(a0)
    80001d28:	0005871b          	sext.w	a4,a1
    80001d2c:	00e7ca63          	blt	a5,a4,80001d40 <_ZN10KSemaphore5waitNEj+0x2c>
    else val -= n;
    80001d30:	40b785bb          	subw	a1,a5,a1
    80001d34:	00b52023          	sw	a1,0(a0)
}
    80001d38:	00000513          	li	a0,0
    80001d3c:	00008067          	ret
int KSemaphore::waitN(unsigned n) {
    80001d40:	ff010113          	addi	sp,sp,-16
    80001d44:	00113423          	sd	ra,8(sp)
    80001d48:	00813023          	sd	s0,0(sp)
    80001d4c:	01010413          	addi	s0,sp,16
    if (val < (int)n) block();
    80001d50:	00000097          	auipc	ra,0x0
    80001d54:	f10080e7          	jalr	-240(ra) # 80001c60 <_ZN10KSemaphore5blockEv>
}
    80001d58:	00000513          	li	a0,0
    80001d5c:	00813083          	ld	ra,8(sp)
    80001d60:	00013403          	ld	s0,0(sp)
    80001d64:	01010113          	addi	sp,sp,16
    80001d68:	00008067          	ret

0000000080001d6c <_ZN10KSemaphore7unblockEv>:

void KSemaphore::unblock() {
    80001d6c:	fd010113          	addi	sp,sp,-48
    80001d70:	02113423          	sd	ra,40(sp)
    80001d74:	02813023          	sd	s0,32(sp)
    80001d78:	00913c23          	sd	s1,24(sp)
    80001d7c:	01213823          	sd	s2,16(sp)
    80001d80:	01313423          	sd	s3,8(sp)
    80001d84:	03010413          	addi	s0,sp,48
    80001d88:	00050913          	mv	s2,a0
    KThread* tek = blockedHead;
    80001d8c:	00853483          	ld	s1,8(a0)
    KThread* ptek = nullptr;
    80001d90:	00000993          	li	s3,0
    80001d94:	0340006f          	j	80001dc8 <_ZN10KSemaphore7unblockEv+0x5c>
    while (tek && val > 0) {
        if ((int)tek->blockedWaiting <= val) {
            val -= tek->blockedWaiting;
    80001d98:	40e787bb          	subw	a5,a5,a4
    80001d9c:	00f92023          	sw	a5,0(s2)
            Scheduler::put(tek);
    80001da0:	00048513          	mv	a0,s1
    80001da4:	00000097          	auipc	ra,0x0
    80001da8:	a34080e7          	jalr	-1484(ra) # 800017d8 <_ZN9Scheduler3putEP7KThread>
            if (!ptek) blockedHead = tek->nextBlocked;
    80001dac:	04098063          	beqz	s3,80001dec <_ZN10KSemaphore7unblockEv+0x80>
            else ptek->nextBlocked = tek->nextBlocked;
    80001db0:	0284b783          	ld	a5,40(s1)
    80001db4:	02f9b423          	sd	a5,40(s3)
            KThread* t = tek;
            tek = tek->nextBlocked;
    80001db8:	0284b783          	ld	a5,40(s1)
            t->nextBlocked = nullptr;
    80001dbc:	0204b423          	sd	zero,40(s1)
            t->blockedWaiting = 0;
    80001dc0:	0204ae23          	sw	zero,60(s1)
            tek = tek->nextBlocked;
    80001dc4:	00078493          	mv	s1,a5
    while (tek && val > 0) {
    80001dc8:	02048863          	beqz	s1,80001df8 <_ZN10KSemaphore7unblockEv+0x8c>
    80001dcc:	00092783          	lw	a5,0(s2)
    80001dd0:	02f05463          	blez	a5,80001df8 <_ZN10KSemaphore7unblockEv+0x8c>
        if ((int)tek->blockedWaiting <= val) {
    80001dd4:	03c4a703          	lw	a4,60(s1)
    80001dd8:	0007069b          	sext.w	a3,a4
    80001ddc:	fad7dee3          	bge	a5,a3,80001d98 <_ZN10KSemaphore7unblockEv+0x2c>
        }
        else {
            ptek = tek;
    80001de0:	00048993          	mv	s3,s1
            tek = tek->nextBlocked;
    80001de4:	0284b483          	ld	s1,40(s1)
    80001de8:	fe1ff06f          	j	80001dc8 <_ZN10KSemaphore7unblockEv+0x5c>
            if (!ptek) blockedHead = tek->nextBlocked;
    80001dec:	0284b783          	ld	a5,40(s1)
    80001df0:	00f93423          	sd	a5,8(s2)
    80001df4:	fc5ff06f          	j	80001db8 <_ZN10KSemaphore7unblockEv+0x4c>
        }
    }
}
    80001df8:	02813083          	ld	ra,40(sp)
    80001dfc:	02013403          	ld	s0,32(sp)
    80001e00:	01813483          	ld	s1,24(sp)
    80001e04:	01013903          	ld	s2,16(sp)
    80001e08:	00813983          	ld	s3,8(sp)
    80001e0c:	03010113          	addi	sp,sp,48
    80001e10:	00008067          	ret

0000000080001e14 <_ZN10KSemaphore6signalEv>:
int KSemaphore::signal() {
    80001e14:	ff010113          	addi	sp,sp,-16
    80001e18:	00113423          	sd	ra,8(sp)
    80001e1c:	00813023          	sd	s0,0(sp)
    80001e20:	01010413          	addi	s0,sp,16
    val++;
    80001e24:	00052703          	lw	a4,0(a0)
    80001e28:	0017071b          	addiw	a4,a4,1
    80001e2c:	00e52023          	sw	a4,0(a0)
    unblock();
    80001e30:	00000097          	auipc	ra,0x0
    80001e34:	f3c080e7          	jalr	-196(ra) # 80001d6c <_ZN10KSemaphore7unblockEv>
}
    80001e38:	00000513          	li	a0,0
    80001e3c:	00813083          	ld	ra,8(sp)
    80001e40:	00013403          	ld	s0,0(sp)
    80001e44:	01010113          	addi	sp,sp,16
    80001e48:	00008067          	ret

0000000080001e4c <_ZN10KSemaphore7signalNEj>:
int KSemaphore::signalN(unsigned n) {
    80001e4c:	ff010113          	addi	sp,sp,-16
    80001e50:	00113423          	sd	ra,8(sp)
    80001e54:	00813023          	sd	s0,0(sp)
    80001e58:	01010413          	addi	s0,sp,16
    val += n;
    80001e5c:	00052703          	lw	a4,0(a0)
    80001e60:	00b7073b          	addw	a4,a4,a1
    80001e64:	00e52023          	sw	a4,0(a0)
    unblock();
    80001e68:	00000097          	auipc	ra,0x0
    80001e6c:	f04080e7          	jalr	-252(ra) # 80001d6c <_ZN10KSemaphore7unblockEv>
}
    80001e70:	00000513          	li	a0,0
    80001e74:	00813083          	ld	ra,8(sp)
    80001e78:	00013403          	ld	s0,0(sp)
    80001e7c:	01010113          	addi	sp,sp,16
    80001e80:	00008067          	ret

0000000080001e84 <_Z1aPv>:
#include "../lib/console.h"

static int x, y, z;
static sem_t mutex, xyReady, zReady, finished;

void a(void*) {
    80001e84:	fe010113          	addi	sp,sp,-32
    80001e88:	00113c23          	sd	ra,24(sp)
    80001e8c:	00813823          	sd	s0,16(sp)
    80001e90:	00913423          	sd	s1,8(sp)
    80001e94:	01213023          	sd	s2,0(sp)
    80001e98:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 20; i++) {
    80001e9c:	00000913          	li	s2,0
    80001ea0:	0780006f          	j	80001f18 <_Z1aPv+0x94>
        sem_wait(zReady);
    80001ea4:	00004497          	auipc	s1,0x4
    80001ea8:	c9c48493          	addi	s1,s1,-868 # 80005b40 <_ZL6zReady>
    80001eac:	0004b503          	ld	a0,0(s1)
    80001eb0:	fffff097          	auipc	ra,0xfffff
    80001eb4:	4e0080e7          	jalr	1248(ra) # 80001390 <sem_wait>
        sem_wait(mutex);
    80001eb8:	0084b503          	ld	a0,8(s1)
    80001ebc:	fffff097          	auipc	ra,0xfffff
    80001ec0:	4d4080e7          	jalr	1236(ra) # 80001390 <sem_wait>
        x = i;
    80001ec4:	0124a823          	sw	s2,16(s1)
        y = 10;
    80001ec8:	00a00793          	li	a5,10
    80001ecc:	00f4aa23          	sw	a5,20(s1)
        __putc('x');
    80001ed0:	07800513          	li	a0,120
    80001ed4:	00002097          	auipc	ra,0x2
    80001ed8:	768080e7          	jalr	1896(ra) # 8000463c <__putc>
        __putc(x+48);
    80001edc:	0104a503          	lw	a0,16(s1)
    80001ee0:	0305051b          	addiw	a0,a0,48
    80001ee4:	0ff57513          	andi	a0,a0,255
    80001ee8:	00002097          	auipc	ra,0x2
    80001eec:	754080e7          	jalr	1876(ra) # 8000463c <__putc>
        __putc('\n');
    80001ef0:	00a00513          	li	a0,10
    80001ef4:	00002097          	auipc	ra,0x2
    80001ef8:	748080e7          	jalr	1864(ra) # 8000463c <__putc>
        sem_signal(mutex);
    80001efc:	0084b503          	ld	a0,8(s1)
    80001f00:	fffff097          	auipc	ra,0xfffff
    80001f04:	4dc080e7          	jalr	1244(ra) # 800013dc <sem_signal>
        sem_signal(xyReady);
    80001f08:	0184b503          	ld	a0,24(s1)
    80001f0c:	fffff097          	auipc	ra,0xfffff
    80001f10:	4d0080e7          	jalr	1232(ra) # 800013dc <sem_signal>
    for (int i = 0; i < 20; i++) {
    80001f14:	0019091b          	addiw	s2,s2,1
    80001f18:	01300793          	li	a5,19
    80001f1c:	f927d4e3          	bge	a5,s2,80001ea4 <_Z1aPv+0x20>
        //time_sleep(10);
    }
    sem_signal_n(finished, 2);
    80001f20:	00200593          	li	a1,2
    80001f24:	00004517          	auipc	a0,0x4
    80001f28:	c3c53503          	ld	a0,-964(a0) # 80005b60 <_ZL8finished>
    80001f2c:	fffff097          	auipc	ra,0xfffff
    80001f30:	54c080e7          	jalr	1356(ra) # 80001478 <sem_signal_n>
}
    80001f34:	01813083          	ld	ra,24(sp)
    80001f38:	01013403          	ld	s0,16(sp)
    80001f3c:	00813483          	ld	s1,8(sp)
    80001f40:	00013903          	ld	s2,0(sp)
    80001f44:	02010113          	addi	sp,sp,32
    80001f48:	00008067          	ret

0000000080001f4c <_Z1bPv>:

void b(void*) {
    80001f4c:	fe010113          	addi	sp,sp,-32
    80001f50:	00113c23          	sd	ra,24(sp)
    80001f54:	00813823          	sd	s0,16(sp)
    80001f58:	00913423          	sd	s1,8(sp)
    80001f5c:	01213023          	sd	s2,0(sp)
    80001f60:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 20; i++) {
    80001f64:	00000913          	li	s2,0
    80001f68:	0440006f          	j	80001fac <_Z1bPv+0x60>
        __putc('z');
        if (z >= 10) {
            __putc(z/10+48);
            __putc(z%10+48);
        }
        else __putc(z+48);
    80001f6c:	0305051b          	addiw	a0,a0,48
    80001f70:	0ff57513          	andi	a0,a0,255
    80001f74:	00002097          	auipc	ra,0x2
    80001f78:	6c8080e7          	jalr	1736(ra) # 8000463c <__putc>
        __putc('\n');
    80001f7c:	00a00513          	li	a0,10
    80001f80:	00002097          	auipc	ra,0x2
    80001f84:	6bc080e7          	jalr	1724(ra) # 8000463c <__putc>
        sem_signal(mutex);
    80001f88:	00004497          	auipc	s1,0x4
    80001f8c:	bb848493          	addi	s1,s1,-1096 # 80005b40 <_ZL6zReady>
    80001f90:	0084b503          	ld	a0,8(s1)
    80001f94:	fffff097          	auipc	ra,0xfffff
    80001f98:	448080e7          	jalr	1096(ra) # 800013dc <sem_signal>
        sem_signal(zReady);
    80001f9c:	0004b503          	ld	a0,0(s1)
    80001fa0:	fffff097          	auipc	ra,0xfffff
    80001fa4:	43c080e7          	jalr	1084(ra) # 800013dc <sem_signal>
    for (int i = 0; i < 20; i++) {
    80001fa8:	0019091b          	addiw	s2,s2,1
    80001fac:	01300793          	li	a5,19
    80001fb0:	0927c263          	blt	a5,s2,80002034 <_Z1bPv+0xe8>
        sem_wait(xyReady);
    80001fb4:	00004497          	auipc	s1,0x4
    80001fb8:	b8c48493          	addi	s1,s1,-1140 # 80005b40 <_ZL6zReady>
    80001fbc:	0184b503          	ld	a0,24(s1)
    80001fc0:	fffff097          	auipc	ra,0xfffff
    80001fc4:	3d0080e7          	jalr	976(ra) # 80001390 <sem_wait>
        sem_wait(mutex);
    80001fc8:	0084b503          	ld	a0,8(s1)
    80001fcc:	fffff097          	auipc	ra,0xfffff
    80001fd0:	3c4080e7          	jalr	964(ra) # 80001390 <sem_wait>
        z = x + y;
    80001fd4:	0104a783          	lw	a5,16(s1)
    80001fd8:	0144a703          	lw	a4,20(s1)
    80001fdc:	00e787bb          	addw	a5,a5,a4
    80001fe0:	02f4a423          	sw	a5,40(s1)
        __putc('z');
    80001fe4:	07a00513          	li	a0,122
    80001fe8:	00002097          	auipc	ra,0x2
    80001fec:	654080e7          	jalr	1620(ra) # 8000463c <__putc>
        if (z >= 10) {
    80001ff0:	0284a503          	lw	a0,40(s1)
    80001ff4:	00900793          	li	a5,9
    80001ff8:	f6a7dae3          	bge	a5,a0,80001f6c <_Z1bPv+0x20>
            __putc(z/10+48);
    80001ffc:	00a00493          	li	s1,10
    80002000:	0295453b          	divw	a0,a0,s1
    80002004:	0305051b          	addiw	a0,a0,48
    80002008:	0ff57513          	andi	a0,a0,255
    8000200c:	00002097          	auipc	ra,0x2
    80002010:	630080e7          	jalr	1584(ra) # 8000463c <__putc>
            __putc(z%10+48);
    80002014:	00004517          	auipc	a0,0x4
    80002018:	b5452503          	lw	a0,-1196(a0) # 80005b68 <_ZL1z>
    8000201c:	0295653b          	remw	a0,a0,s1
    80002020:	0305051b          	addiw	a0,a0,48
    80002024:	0ff57513          	andi	a0,a0,255
    80002028:	00002097          	auipc	ra,0x2
    8000202c:	614080e7          	jalr	1556(ra) # 8000463c <__putc>
    80002030:	f4dff06f          	j	80001f7c <_Z1bPv+0x30>
        //time_sleep(10);
    }
    sem_signal_n(finished, 2);
    80002034:	00200593          	li	a1,2
    80002038:	00004517          	auipc	a0,0x4
    8000203c:	b2853503          	ld	a0,-1240(a0) # 80005b60 <_ZL8finished>
    80002040:	fffff097          	auipc	ra,0xfffff
    80002044:	438080e7          	jalr	1080(ra) # 80001478 <sem_signal_n>
}
    80002048:	01813083          	ld	ra,24(sp)
    8000204c:	01013403          	ld	s0,16(sp)
    80002050:	00813483          	ld	s1,8(sp)
    80002054:	00013903          	ld	s2,0(sp)
    80002058:	02010113          	addi	sp,sp,32
    8000205c:	00008067          	ret

0000000080002060 <userMain>:

extern "C" void userMain() {
    80002060:	fd010113          	addi	sp,sp,-48
    80002064:	02113423          	sd	ra,40(sp)
    80002068:	02813023          	sd	s0,32(sp)
    8000206c:	00913c23          	sd	s1,24(sp)
    80002070:	03010413          	addi	s0,sp,48
    sem_open(&mutex, 1);
    80002074:	00004497          	auipc	s1,0x4
    80002078:	acc48493          	addi	s1,s1,-1332 # 80005b40 <_ZL6zReady>
    8000207c:	00100593          	li	a1,1
    80002080:	00004517          	auipc	a0,0x4
    80002084:	ac850513          	addi	a0,a0,-1336 # 80005b48 <_ZL5mutex>
    80002088:	fffff097          	auipc	ra,0xfffff
    8000208c:	26c080e7          	jalr	620(ra) # 800012f4 <sem_open>
    sem_open(&xyReady, 0);
    80002090:	00000593          	li	a1,0
    80002094:	00004517          	auipc	a0,0x4
    80002098:	ac450513          	addi	a0,a0,-1340 # 80005b58 <_ZL7xyReady>
    8000209c:	fffff097          	auipc	ra,0xfffff
    800020a0:	258080e7          	jalr	600(ra) # 800012f4 <sem_open>
    sem_open(&zReady, 1);
    800020a4:	00100593          	li	a1,1
    800020a8:	00048513          	mv	a0,s1
    800020ac:	fffff097          	auipc	ra,0xfffff
    800020b0:	248080e7          	jalr	584(ra) # 800012f4 <sem_open>
    sem_open(&finished, 0);
    800020b4:	00000593          	li	a1,0
    800020b8:	00004517          	auipc	a0,0x4
    800020bc:	aa850513          	addi	a0,a0,-1368 # 80005b60 <_ZL8finished>
    800020c0:	fffff097          	auipc	ra,0xfffff
    800020c4:	234080e7          	jalr	564(ra) # 800012f4 <sem_open>

    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    800020c8:	00000613          	li	a2,0
    800020cc:	00000597          	auipc	a1,0x0
    800020d0:	db858593          	addi	a1,a1,-584 # 80001e84 <_Z1aPv>
    800020d4:	fd840513          	addi	a0,s0,-40
    800020d8:	fffff097          	auipc	ra,0xfffff
    800020dc:	110080e7          	jalr	272(ra) # 800011e8 <thread_create>
    thread_create(&t2, &b, 0);
    800020e0:	00000613          	li	a2,0
    800020e4:	00000597          	auipc	a1,0x0
    800020e8:	e6858593          	addi	a1,a1,-408 # 80001f4c <_Z1bPv>
    800020ec:	fd040513          	addi	a0,s0,-48
    800020f0:	fffff097          	auipc	ra,0xfffff
    800020f4:	0f8080e7          	jalr	248(ra) # 800011e8 <thread_create>

    sem_wait_n(finished, 4);
    800020f8:	00400593          	li	a1,4
    800020fc:	0204b503          	ld	a0,32(s1)
    80002100:	fffff097          	auipc	ra,0xfffff
    80002104:	328080e7          	jalr	808(ra) # 80001428 <sem_wait_n>
    __putc('f');
    80002108:	06600513          	li	a0,102
    8000210c:	00002097          	auipc	ra,0x2
    80002110:	530080e7          	jalr	1328(ra) # 8000463c <__putc>
    __putc('i');
    80002114:	06900513          	li	a0,105
    80002118:	00002097          	auipc	ra,0x2
    8000211c:	524080e7          	jalr	1316(ra) # 8000463c <__putc>
    __putc('n');
    80002120:	06e00513          	li	a0,110
    80002124:	00002097          	auipc	ra,0x2
    80002128:	518080e7          	jalr	1304(ra) # 8000463c <__putc>
    __putc('\n');
    8000212c:	00a00513          	li	a0,10
    80002130:	00002097          	auipc	ra,0x2
    80002134:	50c080e7          	jalr	1292(ra) # 8000463c <__putc>

    sem_close(mutex);
    80002138:	0084b503          	ld	a0,8(s1)
    8000213c:	fffff097          	auipc	ra,0xfffff
    80002140:	208080e7          	jalr	520(ra) # 80001344 <sem_close>
    sem_close(xyReady);
    80002144:	0184b503          	ld	a0,24(s1)
    80002148:	fffff097          	auipc	ra,0xfffff
    8000214c:	1fc080e7          	jalr	508(ra) # 80001344 <sem_close>
    sem_close(zReady);
    80002150:	0004b503          	ld	a0,0(s1)
    80002154:	fffff097          	auipc	ra,0xfffff
    80002158:	1f0080e7          	jalr	496(ra) # 80001344 <sem_close>
}
    8000215c:	02813083          	ld	ra,40(sp)
    80002160:	02013403          	ld	s0,32(sp)
    80002164:	01813483          	ld	s1,24(sp)
    80002168:	03010113          	addi	sp,sp,48
    8000216c:	00008067          	ret

0000000080002170 <user_entry>:
#include "../lib/console.h"
#include "../h/kernel/Scheduler.h"

extern "C" void userMain();

extern "C" void user_entry(void*) {
    80002170:	ff010113          	addi	sp,sp,-16
    80002174:	00113423          	sd	ra,8(sp)
    80002178:	00813023          	sd	s0,0(sp)
    8000217c:	01010413          	addi	s0,sp,16
    __putc('h');
    80002180:	06800513          	li	a0,104
    80002184:	00002097          	auipc	ra,0x2
    80002188:	4b8080e7          	jalr	1208(ra) # 8000463c <__putc>
    __putc('i');
    8000218c:	06900513          	li	a0,105
    80002190:	00002097          	auipc	ra,0x2
    80002194:	4ac080e7          	jalr	1196(ra) # 8000463c <__putc>
    __putc('\n');
    80002198:	00a00513          	li	a0,10
    8000219c:	00002097          	auipc	ra,0x2
    800021a0:	4a0080e7          	jalr	1184(ra) # 8000463c <__putc>

    userMain();
    800021a4:	00000097          	auipc	ra,0x0
    800021a8:	ebc080e7          	jalr	-324(ra) # 80002060 <userMain>
}
    800021ac:	00813083          	ld	ra,8(sp)
    800021b0:	00013403          	ld	s0,0(sp)
    800021b4:	01010113          	addi	sp,sp,16
    800021b8:	00008067          	ret

00000000800021bc <main>:

extern "C" void main() {
    800021bc:	fd010113          	addi	sp,sp,-48
    800021c0:	02113423          	sd	ra,40(sp)
    800021c4:	02813023          	sd	s0,32(sp)
    800021c8:	00913c23          	sd	s1,24(sp)
    800021cc:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    800021d0:	fffff097          	auipc	ra,0xfffff
    800021d4:	704080e7          	jalr	1796(ra) # 800018d4 <_ZN15MemoryAllocator10initMemoryEv>

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    800021d8:	00004297          	auipc	t0,0x4
    800021dc:	8c82b283          	ld	t0,-1848(t0) # 80005aa0 <_GLOBAL_OFFSET_TABLE_+0x20>
    asm volatile("csrw stvec, t0");
    800021e0:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    800021e4:	00000097          	auipc	ra,0x0
    800021e8:	8a4080e7          	jalr	-1884(ra) # 80001a88 <_ZN15MemoryAllocator13allocateStackEv>
    800021ec:	00050493          	mv	s1,a0
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);
    800021f0:	00048693          	mv	a3,s1
    800021f4:	00000613          	li	a2,0
    800021f8:	00000597          	auipc	a1,0x0
    800021fc:	f7858593          	addi	a1,a1,-136 # 80002170 <user_entry>
    80002200:	fd840513          	addi	a0,s0,-40
    80002204:	fffff097          	auipc	ra,0xfffff
    80002208:	4f0080e7          	jalr	1264(ra) # 800016f4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    8000220c:	fe0512e3          	bnez	a0,800021f0 <main+0x34>

    // poziv za promenu konteksta
    thread_dispatch();
    80002210:	fffff097          	auipc	ra,0xfffff
    80002214:	09c080e7          	jalr	156(ra) # 800012ac <thread_dispatch>
    80002218:	02813083          	ld	ra,40(sp)
    8000221c:	02013403          	ld	s0,32(sp)
    80002220:	01813483          	ld	s1,24(sp)
    80002224:	03010113          	addi	sp,sp,48
    80002228:	00008067          	ret

000000008000222c <get_sp>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    8000222c:	ff010113          	addi	sp,sp,-16
    80002230:	00813423          	sd	s0,8(sp)
    80002234:	01010413          	addi	s0,sp,16
    if (KThread::running) return KThread::running->getSp();
    80002238:	00004797          	auipc	a5,0x4
    8000223c:	8807b783          	ld	a5,-1920(a5) # 80005ab8 <_GLOBAL_OFFSET_TABLE_+0x38>
    80002240:	0007b783          	ld	a5,0(a5)
    80002244:	00078a63          	beqz	a5,80002258 <get_sp+0x2c>
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    static int sleep(time_t time);
    static void tryWake();
    uint64 getSp() { return sp; }
    80002248:	0007b503          	ld	a0,0(a5)
    else return Scheduler::bootSp;
}
    8000224c:	00813403          	ld	s0,8(sp)
    80002250:	01010113          	addi	sp,sp,16
    80002254:	00008067          	ret
    else return Scheduler::bootSp;
    80002258:	00004797          	auipc	a5,0x4
    8000225c:	8387b783          	ld	a5,-1992(a5) # 80005a90 <_GLOBAL_OFFSET_TABLE_+0x10>
    80002260:	0007b503          	ld	a0,0(a5)
    80002264:	fe9ff06f          	j	8000224c <get_sp+0x20>

0000000080002268 <set_sp>:

extern "C" void set_sp(uint64 new_sp) {
    80002268:	ff010113          	addi	sp,sp,-16
    8000226c:	00813423          	sd	s0,8(sp)
    80002270:	01010413          	addi	s0,sp,16
    if (KThread::running) KThread::running->setSp(new_sp);
    80002274:	00004797          	auipc	a5,0x4
    80002278:	8447b783          	ld	a5,-1980(a5) # 80005ab8 <_GLOBAL_OFFSET_TABLE_+0x38>
    8000227c:	0007b783          	ld	a5,0(a5)
    80002280:	00078a63          	beqz	a5,80002294 <set_sp+0x2c>
    void setSp(uint64 new_sp) { sp = new_sp; }
    80002284:	00a7b023          	sd	a0,0(a5)
    else Scheduler::bootSp = new_sp;
}
    80002288:	00813403          	ld	s0,8(sp)
    8000228c:	01010113          	addi	sp,sp,16
    80002290:	00008067          	ret
    else Scheduler::bootSp = new_sp;
    80002294:	00003797          	auipc	a5,0x3
    80002298:	7fc7b783          	ld	a5,2044(a5) # 80005a90 <_GLOBAL_OFFSET_TABLE_+0x10>
    8000229c:	00a7b023          	sd	a0,0(a5)
}
    800022a0:	fe9ff06f          	j	80002288 <set_sp+0x20>

00000000800022a4 <trap_dispatch>:

extern "C" void trap_dispatch(trap_frame* tf) {
    800022a4:	fe010113          	addi	sp,sp,-32
    800022a8:	00113c23          	sd	ra,24(sp)
    800022ac:	00813823          	sd	s0,16(sp)
    800022b0:	00913423          	sd	s1,8(sp)
    800022b4:	01213023          	sd	s2,0(sp)
    800022b8:	02010413          	addi	s0,sp,32
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    800022bc:	00053783          	ld	a5,0(a0)
    800022c0:	fff00493          	li	s1,-1
    800022c4:	0014d493          	srli	s1,s1,0x1
    800022c8:	0097f4b3          	and	s1,a5,s1

    if (tf->scause >> 63 == 0) {
    800022cc:	2207ce63          	bltz	a5,80002508 <trap_dispatch+0x264>
    800022d0:	00050913          	mv	s2,a0
        asm volatile("li t0, 0x200");
    800022d4:	20000293          	li	t0,512
        asm volatile("csrc sip, t0");
    800022d8:	1442b073          	csrc	sip,t0
        uint64 sepc;
        asm volatile("mv s0, %0" : : "r"(get_sp()));
    800022dc:	00000097          	auipc	ra,0x0
    800022e0:	f50080e7          	jalr	-176(ra) # 8000222c <get_sp>
    800022e4:	00050413          	mv	s0,a0
        asm volatile("ld %0, 240(s0)" : "=r" (sepc));
    800022e8:	0f043783          	ld	a5,240(s0)
        sepc += 4;
    800022ec:	00478793          	addi	a5,a5,4
        asm volatile("sd %0, 240(s0)" : : "r" (sepc));
    800022f0:	0ef43823          	sd	a5,240(s0)

        switch (cause) {
    800022f4:	00700793          	li	a5,7
    800022f8:	00f48c63          	beq	s1,a5,80002310 <trap_dispatch+0x6c>
    800022fc:	0297e263          	bltu	a5,s1,80002320 <trap_dispatch+0x7c>
    80002300:	00200793          	li	a5,2
    80002304:	1ef48263          	beq	s1,a5,800024e8 <trap_dispatch+0x244>
    80002308:	00500793          	li	a5,5
    8000230c:	1ef49663          	bne	s1,a5,800024f8 <trap_dispatch+0x254>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80002310:	06e00513          	li	a0,110
    80002314:	00002097          	auipc	ra,0x2
    80002318:	328080e7          	jalr	808(ra) # 8000463c <__putc>
                break;
    8000231c:	1fc0006f          	j	80002518 <trap_dispatch+0x274>
        switch (cause) {
    80002320:	ff848493          	addi	s1,s1,-8
    80002324:	00100793          	li	a5,1
    80002328:	1c97e863          	bltu	a5,s1,800024f8 <trap_dispatch+0x254>
                switch (tf->a0) {
    8000232c:	00893783          	ld	a5,8(s2)
    80002330:	03100713          	li	a4,49
    80002334:	1ef76263          	bltu	a4,a5,80002518 <trap_dispatch+0x274>
    80002338:	00279793          	slli	a5,a5,0x2
    8000233c:	00003717          	auipc	a4,0x3
    80002340:	cec70713          	addi	a4,a4,-788 # 80005028 <CONSOLE_STATUS+0x18>
    80002344:	00e787b3          	add	a5,a5,a4
    80002348:	0007a783          	lw	a5,0(a5)
    8000234c:	00e787b3          	add	a5,a5,a4
    80002350:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    80002354:	01093503          	ld	a0,16(s2)
    80002358:	fffff097          	auipc	ra,0xfffff
    8000235c:	600080e7          	jalr	1536(ra) # 80001958 <_ZN15MemoryAllocator8memAllocEm>
    80002360:	00a93423          	sd	a0,8(s2)
                        break;
    80002364:	1b40006f          	j	80002518 <trap_dispatch+0x274>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    80002368:	01093503          	ld	a0,16(s2)
    8000236c:	fffff097          	auipc	ra,0xfffff
    80002370:	760080e7          	jalr	1888(ra) # 80001acc <_ZN15MemoryAllocator7memFreeEPv>
    80002374:	00a93423          	sd	a0,8(s2)
                        break;
    80002378:	1a00006f          	j	80002518 <trap_dispatch+0x274>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, (void*)tf->a4);
    8000237c:	02893683          	ld	a3,40(s2)
    80002380:	02093603          	ld	a2,32(s2)
    80002384:	01893583          	ld	a1,24(s2)
    80002388:	01093503          	ld	a0,16(s2)
    8000238c:	fffff097          	auipc	ra,0xfffff
    80002390:	368080e7          	jalr	872(ra) # 800016f4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80002394:	00a93423          	sd	a0,8(s2)
                        break;
    80002398:	1800006f          	j	80002518 <trap_dispatch+0x274>
                        tf->a0 = KThread::threadExit();
    8000239c:	fffff097          	auipc	ra,0xfffff
    800023a0:	2dc080e7          	jalr	732(ra) # 80001678 <_ZN7KThread10threadExitEv>
    800023a4:	00a93423          	sd	a0,8(s2)
                        break;
    800023a8:	1700006f          	j	80002518 <trap_dispatch+0x274>
                        Scheduler::yield();
    800023ac:	fffff097          	auipc	ra,0xfffff
    800023b0:	4b0080e7          	jalr	1200(ra) # 8000185c <_ZN9Scheduler5yieldEv>
                        break;
    800023b4:	1640006f          	j	80002518 <trap_dispatch+0x274>
                        tf->a0 = KSemaphore::semOpen((sem_t*)tf->a1, (unsigned)tf->a2);
    800023b8:	01892583          	lw	a1,24(s2)
    800023bc:	01093503          	ld	a0,16(s2)
    800023c0:	fffff097          	auipc	ra,0xfffff
    800023c4:	7e8080e7          	jalr	2024(ra) # 80001ba8 <_ZN10KSemaphore7semOpenEPP4_semj>
    800023c8:	00a93423          	sd	a0,8(s2)
                        break;
    800023cc:	14c0006f          	j	80002518 <trap_dispatch+0x274>
                        tf->a0 = KSemaphore::semClose((sem_t)tf->a1);
    800023d0:	01093503          	ld	a0,16(s2)
    800023d4:	00000097          	auipc	ra,0x0
    800023d8:	840080e7          	jalr	-1984(ra) # 80001c14 <_ZN10KSemaphore8semCloseEP4_sem>
    800023dc:	00a93423          	sd	a0,8(s2)
                        break;
    800023e0:	1380006f          	j	80002518 <trap_dispatch+0x274>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800023e4:	01093483          	ld	s1,16(s2)
    800023e8:	0004b703          	ld	a4,0(s1)
    800023ec:	0000e7b7          	lui	a5,0xe
    800023f0:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800023f4:	00f71863          	bne	a4,a5,80002404 <trap_dispatch+0x160>
    800023f8:	fff00793          	li	a5,-1
    800023fc:	00f93423          	sd	a5,8(s2)
    80002400:	1180006f          	j	80002518 <trap_dispatch+0x274>
                            tf->a0 = sem->wait();
    80002404:	00048513          	mv	a0,s1
    80002408:	00000097          	auipc	ra,0x0
    8000240c:	8c8080e7          	jalr	-1848(ra) # 80001cd0 <_ZN10KSemaphore4waitEv>
    80002410:	00a93423          	sd	a0,8(s2)
                            tf->a7 = sem->val;
    80002414:	0004a783          	lw	a5,0(s1)
    80002418:	04f93023          	sd	a5,64(s2)
                            tf->a7 = sem->val;
    8000241c:	0004a783          	lw	a5,0(s1)
    80002420:	04f93023          	sd	a5,64(s2)
    80002424:	0f40006f          	j	80002518 <trap_dispatch+0x274>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    80002428:	01093483          	ld	s1,16(s2)
    8000242c:	0004b703          	ld	a4,0(s1)
    80002430:	0000e7b7          	lui	a5,0xe
    80002434:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80002438:	00f71863          	bne	a4,a5,80002448 <trap_dispatch+0x1a4>
    8000243c:	fff00793          	li	a5,-1
    80002440:	00f93423          	sd	a5,8(s2)
    80002444:	0d40006f          	j	80002518 <trap_dispatch+0x274>
                            tf->a0 = sem->signal();
    80002448:	00048513          	mv	a0,s1
    8000244c:	00000097          	auipc	ra,0x0
    80002450:	9c8080e7          	jalr	-1592(ra) # 80001e14 <_ZN10KSemaphore6signalEv>
    80002454:	00a93423          	sd	a0,8(s2)
                            tf->a7 = sem->val;
    80002458:	0004a783          	lw	a5,0(s1)
    8000245c:	04f93023          	sd	a5,64(s2)
                            tf->a7 = sem->val;
    80002460:	0004a783          	lw	a5,0(s1)
    80002464:	04f93023          	sd	a5,64(s2)
    80002468:	0b00006f          	j	80002518 <trap_dispatch+0x274>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    8000246c:	01093503          	ld	a0,16(s2)
    80002470:	00053703          	ld	a4,0(a0)
    80002474:	0000e7b7          	lui	a5,0xe
    80002478:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    8000247c:	00f71863          	bne	a4,a5,8000248c <trap_dispatch+0x1e8>
    80002480:	fff00793          	li	a5,-1
    80002484:	00f93423          	sd	a5,8(s2)
    80002488:	0900006f          	j	80002518 <trap_dispatch+0x274>
                            tf->a0 = sem->waitN(tf->a2);
    8000248c:	01892583          	lw	a1,24(s2)
    80002490:	00000097          	auipc	ra,0x0
    80002494:	884080e7          	jalr	-1916(ra) # 80001d14 <_ZN10KSemaphore5waitNEj>
    80002498:	00a93423          	sd	a0,8(s2)
    8000249c:	07c0006f          	j	80002518 <trap_dispatch+0x274>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800024a0:	01093503          	ld	a0,16(s2)
    800024a4:	00053703          	ld	a4,0(a0)
    800024a8:	0000e7b7          	lui	a5,0xe
    800024ac:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800024b0:	00f71863          	bne	a4,a5,800024c0 <trap_dispatch+0x21c>
    800024b4:	fff00793          	li	a5,-1
    800024b8:	00f93423          	sd	a5,8(s2)
    800024bc:	05c0006f          	j	80002518 <trap_dispatch+0x274>
                            tf->a0 = sem->signalN(tf->a2);
    800024c0:	01892583          	lw	a1,24(s2)
    800024c4:	00000097          	auipc	ra,0x0
    800024c8:	988080e7          	jalr	-1656(ra) # 80001e4c <_ZN10KSemaphore7signalNEj>
    800024cc:	00a93423          	sd	a0,8(s2)
    800024d0:	0480006f          	j	80002518 <trap_dispatch+0x274>
                        tf->a0 = KThread::sleep(tf->a1);
    800024d4:	01093503          	ld	a0,16(s2)
    800024d8:	fffff097          	auipc	ra,0xfffff
    800024dc:	070080e7          	jalr	112(ra) # 80001548 <_ZN7KThread5sleepEm>
    800024e0:	00a93423          	sd	a0,8(s2)
                        break;
    800024e4:	0340006f          	j	80002518 <trap_dispatch+0x274>
                __putc('f');
    800024e8:	06600513          	li	a0,102
    800024ec:	00002097          	auipc	ra,0x2
    800024f0:	150080e7          	jalr	336(ra) # 8000463c <__putc>
                break;
    800024f4:	0240006f          	j	80002518 <trap_dispatch+0x274>
            default:
                __putc('d');
    800024f8:	06400513          	li	a0,100
    800024fc:	00002097          	auipc	ra,0x2
    80002500:	140080e7          	jalr	320(ra) # 8000463c <__putc>
    80002504:	0140006f          	j	80002518 <trap_dispatch+0x274>
        }
    } else {
        if (cause == 1) {
    80002508:	00100793          	li	a5,1
    8000250c:	02f48263          	beq	s1,a5,80002530 <trap_dispatch+0x28c>
            asm volatile("li t0, 0x2");
            asm volatile("csrc sip, t0");
            if (--KThread::timeLeft == 0) Scheduler::yield();
            //KThread::tryWake();
        }
        if (cause == 9) {
    80002510:	00900793          	li	a5,9
    80002514:	04f48463          	beq	s1,a5,8000255c <trap_dispatch+0x2b8>
            asm volatile("csrc sip, t0");
            int id = plic_claim();
            plic_complete(id);
        }
    }
    80002518:	01813083          	ld	ra,24(sp)
    8000251c:	01013403          	ld	s0,16(sp)
    80002520:	00813483          	ld	s1,8(sp)
    80002524:	00013903          	ld	s2,0(sp)
    80002528:	02010113          	addi	sp,sp,32
    8000252c:	00008067          	ret
            asm volatile("li t0, 0x2");
    80002530:	00200293          	li	t0,2
            asm volatile("csrc sip, t0");
    80002534:	1442b073          	csrc	sip,t0
            if (--KThread::timeLeft == 0) Scheduler::yield();
    80002538:	00003717          	auipc	a4,0x3
    8000253c:	57873703          	ld	a4,1400(a4) # 80005ab0 <_GLOBAL_OFFSET_TABLE_+0x30>
    80002540:	00073783          	ld	a5,0(a4)
    80002544:	fff78793          	addi	a5,a5,-1
    80002548:	00f73023          	sd	a5,0(a4)
    8000254c:	fc0792e3          	bnez	a5,80002510 <trap_dispatch+0x26c>
    80002550:	fffff097          	auipc	ra,0xfffff
    80002554:	30c080e7          	jalr	780(ra) # 8000185c <_ZN9Scheduler5yieldEv>
    80002558:	fb9ff06f          	j	80002510 <trap_dispatch+0x26c>
            asm volatile("li t0, 0x200");
    8000255c:	20000293          	li	t0,512
            asm volatile("csrc sip, t0");
    80002560:	1442b073          	csrc	sip,t0
            int id = plic_claim();
    80002564:	00001097          	auipc	ra,0x1
    80002568:	870080e7          	jalr	-1936(ra) # 80002dd4 <plic_claim>
            plic_complete(id);
    8000256c:	00001097          	auipc	ra,0x1
    80002570:	8a0080e7          	jalr	-1888(ra) # 80002e0c <plic_complete>
    80002574:	fa5ff06f          	j	80002518 <trap_dispatch+0x274>

0000000080002578 <start>:
    80002578:	ff010113          	addi	sp,sp,-16
    8000257c:	00813423          	sd	s0,8(sp)
    80002580:	01010413          	addi	s0,sp,16
    80002584:	300027f3          	csrr	a5,mstatus
    80002588:	ffffe737          	lui	a4,0xffffe
    8000258c:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff7a3f>
    80002590:	00e7f7b3          	and	a5,a5,a4
    80002594:	00001737          	lui	a4,0x1
    80002598:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    8000259c:	00e7e7b3          	or	a5,a5,a4
    800025a0:	30079073          	csrw	mstatus,a5
    800025a4:	00000797          	auipc	a5,0x0
    800025a8:	16078793          	addi	a5,a5,352 # 80002704 <system_main>
    800025ac:	34179073          	csrw	mepc,a5
    800025b0:	00000793          	li	a5,0
    800025b4:	18079073          	csrw	satp,a5
    800025b8:	000107b7          	lui	a5,0x10
    800025bc:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    800025c0:	30279073          	csrw	medeleg,a5
    800025c4:	30379073          	csrw	mideleg,a5
    800025c8:	104027f3          	csrr	a5,sie
    800025cc:	2227e793          	ori	a5,a5,546
    800025d0:	10479073          	csrw	sie,a5
    800025d4:	fff00793          	li	a5,-1
    800025d8:	00a7d793          	srli	a5,a5,0xa
    800025dc:	3b079073          	csrw	pmpaddr0,a5
    800025e0:	00f00793          	li	a5,15
    800025e4:	3a079073          	csrw	pmpcfg0,a5
    800025e8:	f14027f3          	csrr	a5,mhartid
    800025ec:	0200c737          	lui	a4,0x200c
    800025f0:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800025f4:	0007869b          	sext.w	a3,a5
    800025f8:	00269713          	slli	a4,a3,0x2
    800025fc:	000f4637          	lui	a2,0xf4
    80002600:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002604:	00d70733          	add	a4,a4,a3
    80002608:	0037979b          	slliw	a5,a5,0x3
    8000260c:	020046b7          	lui	a3,0x2004
    80002610:	00d787b3          	add	a5,a5,a3
    80002614:	00c585b3          	add	a1,a1,a2
    80002618:	00371693          	slli	a3,a4,0x3
    8000261c:	00003717          	auipc	a4,0x3
    80002620:	55470713          	addi	a4,a4,1364 # 80005b70 <timer_scratch>
    80002624:	00b7b023          	sd	a1,0(a5)
    80002628:	00d70733          	add	a4,a4,a3
    8000262c:	00f73c23          	sd	a5,24(a4)
    80002630:	02c73023          	sd	a2,32(a4)
    80002634:	34071073          	csrw	mscratch,a4
    80002638:	00000797          	auipc	a5,0x0
    8000263c:	6e878793          	addi	a5,a5,1768 # 80002d20 <timervec>
    80002640:	30579073          	csrw	mtvec,a5
    80002644:	300027f3          	csrr	a5,mstatus
    80002648:	0087e793          	ori	a5,a5,8
    8000264c:	30079073          	csrw	mstatus,a5
    80002650:	304027f3          	csrr	a5,mie
    80002654:	0807e793          	ori	a5,a5,128
    80002658:	30479073          	csrw	mie,a5
    8000265c:	f14027f3          	csrr	a5,mhartid
    80002660:	0007879b          	sext.w	a5,a5
    80002664:	00078213          	mv	tp,a5
    80002668:	30200073          	mret
    8000266c:	00813403          	ld	s0,8(sp)
    80002670:	01010113          	addi	sp,sp,16
    80002674:	00008067          	ret

0000000080002678 <timerinit>:
    80002678:	ff010113          	addi	sp,sp,-16
    8000267c:	00813423          	sd	s0,8(sp)
    80002680:	01010413          	addi	s0,sp,16
    80002684:	f14027f3          	csrr	a5,mhartid
    80002688:	0200c737          	lui	a4,0x200c
    8000268c:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80002690:	0007869b          	sext.w	a3,a5
    80002694:	00269713          	slli	a4,a3,0x2
    80002698:	000f4637          	lui	a2,0xf4
    8000269c:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800026a0:	00d70733          	add	a4,a4,a3
    800026a4:	0037979b          	slliw	a5,a5,0x3
    800026a8:	020046b7          	lui	a3,0x2004
    800026ac:	00d787b3          	add	a5,a5,a3
    800026b0:	00c585b3          	add	a1,a1,a2
    800026b4:	00371693          	slli	a3,a4,0x3
    800026b8:	00003717          	auipc	a4,0x3
    800026bc:	4b870713          	addi	a4,a4,1208 # 80005b70 <timer_scratch>
    800026c0:	00b7b023          	sd	a1,0(a5)
    800026c4:	00d70733          	add	a4,a4,a3
    800026c8:	00f73c23          	sd	a5,24(a4)
    800026cc:	02c73023          	sd	a2,32(a4)
    800026d0:	34071073          	csrw	mscratch,a4
    800026d4:	00000797          	auipc	a5,0x0
    800026d8:	64c78793          	addi	a5,a5,1612 # 80002d20 <timervec>
    800026dc:	30579073          	csrw	mtvec,a5
    800026e0:	300027f3          	csrr	a5,mstatus
    800026e4:	0087e793          	ori	a5,a5,8
    800026e8:	30079073          	csrw	mstatus,a5
    800026ec:	304027f3          	csrr	a5,mie
    800026f0:	0807e793          	ori	a5,a5,128
    800026f4:	30479073          	csrw	mie,a5
    800026f8:	00813403          	ld	s0,8(sp)
    800026fc:	01010113          	addi	sp,sp,16
    80002700:	00008067          	ret

0000000080002704 <system_main>:
    80002704:	fe010113          	addi	sp,sp,-32
    80002708:	00813823          	sd	s0,16(sp)
    8000270c:	00913423          	sd	s1,8(sp)
    80002710:	00113c23          	sd	ra,24(sp)
    80002714:	02010413          	addi	s0,sp,32
    80002718:	00000097          	auipc	ra,0x0
    8000271c:	0c4080e7          	jalr	196(ra) # 800027dc <cpuid>
    80002720:	00003497          	auipc	s1,0x3
    80002724:	3b048493          	addi	s1,s1,944 # 80005ad0 <started>
    80002728:	02050263          	beqz	a0,8000274c <system_main+0x48>
    8000272c:	0004a783          	lw	a5,0(s1)
    80002730:	0007879b          	sext.w	a5,a5
    80002734:	fe078ce3          	beqz	a5,8000272c <system_main+0x28>
    80002738:	0ff0000f          	fence
    8000273c:	00003517          	auipc	a0,0x3
    80002740:	9e450513          	addi	a0,a0,-1564 # 80005120 <CONSOLE_STATUS+0x110>
    80002744:	00001097          	auipc	ra,0x1
    80002748:	a78080e7          	jalr	-1416(ra) # 800031bc <panic>
    8000274c:	00001097          	auipc	ra,0x1
    80002750:	9cc080e7          	jalr	-1588(ra) # 80003118 <consoleinit>
    80002754:	00001097          	auipc	ra,0x1
    80002758:	158080e7          	jalr	344(ra) # 800038ac <printfinit>
    8000275c:	00003517          	auipc	a0,0x3
    80002760:	aa450513          	addi	a0,a0,-1372 # 80005200 <CONSOLE_STATUS+0x1f0>
    80002764:	00001097          	auipc	ra,0x1
    80002768:	ab4080e7          	jalr	-1356(ra) # 80003218 <__printf>
    8000276c:	00003517          	auipc	a0,0x3
    80002770:	98450513          	addi	a0,a0,-1660 # 800050f0 <CONSOLE_STATUS+0xe0>
    80002774:	00001097          	auipc	ra,0x1
    80002778:	aa4080e7          	jalr	-1372(ra) # 80003218 <__printf>
    8000277c:	00003517          	auipc	a0,0x3
    80002780:	a8450513          	addi	a0,a0,-1404 # 80005200 <CONSOLE_STATUS+0x1f0>
    80002784:	00001097          	auipc	ra,0x1
    80002788:	a94080e7          	jalr	-1388(ra) # 80003218 <__printf>
    8000278c:	00001097          	auipc	ra,0x1
    80002790:	4ac080e7          	jalr	1196(ra) # 80003c38 <kinit>
    80002794:	00000097          	auipc	ra,0x0
    80002798:	148080e7          	jalr	328(ra) # 800028dc <trapinit>
    8000279c:	00000097          	auipc	ra,0x0
    800027a0:	16c080e7          	jalr	364(ra) # 80002908 <trapinithart>
    800027a4:	00000097          	auipc	ra,0x0
    800027a8:	5bc080e7          	jalr	1468(ra) # 80002d60 <plicinit>
    800027ac:	00000097          	auipc	ra,0x0
    800027b0:	5dc080e7          	jalr	1500(ra) # 80002d88 <plicinithart>
    800027b4:	00000097          	auipc	ra,0x0
    800027b8:	078080e7          	jalr	120(ra) # 8000282c <userinit>
    800027bc:	0ff0000f          	fence
    800027c0:	00100793          	li	a5,1
    800027c4:	00003517          	auipc	a0,0x3
    800027c8:	94450513          	addi	a0,a0,-1724 # 80005108 <CONSOLE_STATUS+0xf8>
    800027cc:	00f4a023          	sw	a5,0(s1)
    800027d0:	00001097          	auipc	ra,0x1
    800027d4:	a48080e7          	jalr	-1464(ra) # 80003218 <__printf>
    800027d8:	0000006f          	j	800027d8 <system_main+0xd4>

00000000800027dc <cpuid>:
    800027dc:	ff010113          	addi	sp,sp,-16
    800027e0:	00813423          	sd	s0,8(sp)
    800027e4:	01010413          	addi	s0,sp,16
    800027e8:	00020513          	mv	a0,tp
    800027ec:	00813403          	ld	s0,8(sp)
    800027f0:	0005051b          	sext.w	a0,a0
    800027f4:	01010113          	addi	sp,sp,16
    800027f8:	00008067          	ret

00000000800027fc <mycpu>:
    800027fc:	ff010113          	addi	sp,sp,-16
    80002800:	00813423          	sd	s0,8(sp)
    80002804:	01010413          	addi	s0,sp,16
    80002808:	00020793          	mv	a5,tp
    8000280c:	00813403          	ld	s0,8(sp)
    80002810:	0007879b          	sext.w	a5,a5
    80002814:	00779793          	slli	a5,a5,0x7
    80002818:	00004517          	auipc	a0,0x4
    8000281c:	38850513          	addi	a0,a0,904 # 80006ba0 <cpus>
    80002820:	00f50533          	add	a0,a0,a5
    80002824:	01010113          	addi	sp,sp,16
    80002828:	00008067          	ret

000000008000282c <userinit>:
    8000282c:	ff010113          	addi	sp,sp,-16
    80002830:	00813423          	sd	s0,8(sp)
    80002834:	01010413          	addi	s0,sp,16
    80002838:	00813403          	ld	s0,8(sp)
    8000283c:	01010113          	addi	sp,sp,16
    80002840:	00000317          	auipc	t1,0x0
    80002844:	97c30067          	jr	-1668(t1) # 800021bc <main>

0000000080002848 <either_copyout>:
    80002848:	ff010113          	addi	sp,sp,-16
    8000284c:	00813023          	sd	s0,0(sp)
    80002850:	00113423          	sd	ra,8(sp)
    80002854:	01010413          	addi	s0,sp,16
    80002858:	02051663          	bnez	a0,80002884 <either_copyout+0x3c>
    8000285c:	00058513          	mv	a0,a1
    80002860:	00060593          	mv	a1,a2
    80002864:	0006861b          	sext.w	a2,a3
    80002868:	00002097          	auipc	ra,0x2
    8000286c:	c5c080e7          	jalr	-932(ra) # 800044c4 <__memmove>
    80002870:	00813083          	ld	ra,8(sp)
    80002874:	00013403          	ld	s0,0(sp)
    80002878:	00000513          	li	a0,0
    8000287c:	01010113          	addi	sp,sp,16
    80002880:	00008067          	ret
    80002884:	00003517          	auipc	a0,0x3
    80002888:	8c450513          	addi	a0,a0,-1852 # 80005148 <CONSOLE_STATUS+0x138>
    8000288c:	00001097          	auipc	ra,0x1
    80002890:	930080e7          	jalr	-1744(ra) # 800031bc <panic>

0000000080002894 <either_copyin>:
    80002894:	ff010113          	addi	sp,sp,-16
    80002898:	00813023          	sd	s0,0(sp)
    8000289c:	00113423          	sd	ra,8(sp)
    800028a0:	01010413          	addi	s0,sp,16
    800028a4:	02059463          	bnez	a1,800028cc <either_copyin+0x38>
    800028a8:	00060593          	mv	a1,a2
    800028ac:	0006861b          	sext.w	a2,a3
    800028b0:	00002097          	auipc	ra,0x2
    800028b4:	c14080e7          	jalr	-1004(ra) # 800044c4 <__memmove>
    800028b8:	00813083          	ld	ra,8(sp)
    800028bc:	00013403          	ld	s0,0(sp)
    800028c0:	00000513          	li	a0,0
    800028c4:	01010113          	addi	sp,sp,16
    800028c8:	00008067          	ret
    800028cc:	00003517          	auipc	a0,0x3
    800028d0:	8a450513          	addi	a0,a0,-1884 # 80005170 <CONSOLE_STATUS+0x160>
    800028d4:	00001097          	auipc	ra,0x1
    800028d8:	8e8080e7          	jalr	-1816(ra) # 800031bc <panic>

00000000800028dc <trapinit>:
    800028dc:	ff010113          	addi	sp,sp,-16
    800028e0:	00813423          	sd	s0,8(sp)
    800028e4:	01010413          	addi	s0,sp,16
    800028e8:	00813403          	ld	s0,8(sp)
    800028ec:	00003597          	auipc	a1,0x3
    800028f0:	8ac58593          	addi	a1,a1,-1876 # 80005198 <CONSOLE_STATUS+0x188>
    800028f4:	00004517          	auipc	a0,0x4
    800028f8:	32c50513          	addi	a0,a0,812 # 80006c20 <tickslock>
    800028fc:	01010113          	addi	sp,sp,16
    80002900:	00001317          	auipc	t1,0x1
    80002904:	5c830067          	jr	1480(t1) # 80003ec8 <initlock>

0000000080002908 <trapinithart>:
    80002908:	ff010113          	addi	sp,sp,-16
    8000290c:	00813423          	sd	s0,8(sp)
    80002910:	01010413          	addi	s0,sp,16
    80002914:	00000797          	auipc	a5,0x0
    80002918:	2fc78793          	addi	a5,a5,764 # 80002c10 <kernelvec>
    8000291c:	10579073          	csrw	stvec,a5
    80002920:	00813403          	ld	s0,8(sp)
    80002924:	01010113          	addi	sp,sp,16
    80002928:	00008067          	ret

000000008000292c <usertrap>:
    8000292c:	ff010113          	addi	sp,sp,-16
    80002930:	00813423          	sd	s0,8(sp)
    80002934:	01010413          	addi	s0,sp,16
    80002938:	00813403          	ld	s0,8(sp)
    8000293c:	01010113          	addi	sp,sp,16
    80002940:	00008067          	ret

0000000080002944 <usertrapret>:
    80002944:	ff010113          	addi	sp,sp,-16
    80002948:	00813423          	sd	s0,8(sp)
    8000294c:	01010413          	addi	s0,sp,16
    80002950:	00813403          	ld	s0,8(sp)
    80002954:	01010113          	addi	sp,sp,16
    80002958:	00008067          	ret

000000008000295c <kerneltrap>:
    8000295c:	fe010113          	addi	sp,sp,-32
    80002960:	00813823          	sd	s0,16(sp)
    80002964:	00113c23          	sd	ra,24(sp)
    80002968:	00913423          	sd	s1,8(sp)
    8000296c:	02010413          	addi	s0,sp,32
    80002970:	142025f3          	csrr	a1,scause
    80002974:	100027f3          	csrr	a5,sstatus
    80002978:	0027f793          	andi	a5,a5,2
    8000297c:	10079c63          	bnez	a5,80002a94 <kerneltrap+0x138>
    80002980:	142027f3          	csrr	a5,scause
    80002984:	0207ce63          	bltz	a5,800029c0 <kerneltrap+0x64>
    80002988:	00003517          	auipc	a0,0x3
    8000298c:	85850513          	addi	a0,a0,-1960 # 800051e0 <CONSOLE_STATUS+0x1d0>
    80002990:	00001097          	auipc	ra,0x1
    80002994:	888080e7          	jalr	-1912(ra) # 80003218 <__printf>
    80002998:	141025f3          	csrr	a1,sepc
    8000299c:	14302673          	csrr	a2,stval
    800029a0:	00003517          	auipc	a0,0x3
    800029a4:	85050513          	addi	a0,a0,-1968 # 800051f0 <CONSOLE_STATUS+0x1e0>
    800029a8:	00001097          	auipc	ra,0x1
    800029ac:	870080e7          	jalr	-1936(ra) # 80003218 <__printf>
    800029b0:	00003517          	auipc	a0,0x3
    800029b4:	85850513          	addi	a0,a0,-1960 # 80005208 <CONSOLE_STATUS+0x1f8>
    800029b8:	00001097          	auipc	ra,0x1
    800029bc:	804080e7          	jalr	-2044(ra) # 800031bc <panic>
    800029c0:	0ff7f713          	andi	a4,a5,255
    800029c4:	00900693          	li	a3,9
    800029c8:	04d70063          	beq	a4,a3,80002a08 <kerneltrap+0xac>
    800029cc:	fff00713          	li	a4,-1
    800029d0:	03f71713          	slli	a4,a4,0x3f
    800029d4:	00170713          	addi	a4,a4,1
    800029d8:	fae798e3          	bne	a5,a4,80002988 <kerneltrap+0x2c>
    800029dc:	00000097          	auipc	ra,0x0
    800029e0:	e00080e7          	jalr	-512(ra) # 800027dc <cpuid>
    800029e4:	06050663          	beqz	a0,80002a50 <kerneltrap+0xf4>
    800029e8:	144027f3          	csrr	a5,sip
    800029ec:	ffd7f793          	andi	a5,a5,-3
    800029f0:	14479073          	csrw	sip,a5
    800029f4:	01813083          	ld	ra,24(sp)
    800029f8:	01013403          	ld	s0,16(sp)
    800029fc:	00813483          	ld	s1,8(sp)
    80002a00:	02010113          	addi	sp,sp,32
    80002a04:	00008067          	ret
    80002a08:	00000097          	auipc	ra,0x0
    80002a0c:	3cc080e7          	jalr	972(ra) # 80002dd4 <plic_claim>
    80002a10:	00a00793          	li	a5,10
    80002a14:	00050493          	mv	s1,a0
    80002a18:	06f50863          	beq	a0,a5,80002a88 <kerneltrap+0x12c>
    80002a1c:	fc050ce3          	beqz	a0,800029f4 <kerneltrap+0x98>
    80002a20:	00050593          	mv	a1,a0
    80002a24:	00002517          	auipc	a0,0x2
    80002a28:	79c50513          	addi	a0,a0,1948 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80002a2c:	00000097          	auipc	ra,0x0
    80002a30:	7ec080e7          	jalr	2028(ra) # 80003218 <__printf>
    80002a34:	01013403          	ld	s0,16(sp)
    80002a38:	01813083          	ld	ra,24(sp)
    80002a3c:	00048513          	mv	a0,s1
    80002a40:	00813483          	ld	s1,8(sp)
    80002a44:	02010113          	addi	sp,sp,32
    80002a48:	00000317          	auipc	t1,0x0
    80002a4c:	3c430067          	jr	964(t1) # 80002e0c <plic_complete>
    80002a50:	00004517          	auipc	a0,0x4
    80002a54:	1d050513          	addi	a0,a0,464 # 80006c20 <tickslock>
    80002a58:	00001097          	auipc	ra,0x1
    80002a5c:	494080e7          	jalr	1172(ra) # 80003eec <acquire>
    80002a60:	00003717          	auipc	a4,0x3
    80002a64:	07470713          	addi	a4,a4,116 # 80005ad4 <ticks>
    80002a68:	00072783          	lw	a5,0(a4)
    80002a6c:	00004517          	auipc	a0,0x4
    80002a70:	1b450513          	addi	a0,a0,436 # 80006c20 <tickslock>
    80002a74:	0017879b          	addiw	a5,a5,1
    80002a78:	00f72023          	sw	a5,0(a4)
    80002a7c:	00001097          	auipc	ra,0x1
    80002a80:	53c080e7          	jalr	1340(ra) # 80003fb8 <release>
    80002a84:	f65ff06f          	j	800029e8 <kerneltrap+0x8c>
    80002a88:	00001097          	auipc	ra,0x1
    80002a8c:	098080e7          	jalr	152(ra) # 80003b20 <uartintr>
    80002a90:	fa5ff06f          	j	80002a34 <kerneltrap+0xd8>
    80002a94:	00002517          	auipc	a0,0x2
    80002a98:	70c50513          	addi	a0,a0,1804 # 800051a0 <CONSOLE_STATUS+0x190>
    80002a9c:	00000097          	auipc	ra,0x0
    80002aa0:	720080e7          	jalr	1824(ra) # 800031bc <panic>

0000000080002aa4 <clockintr>:
    80002aa4:	fe010113          	addi	sp,sp,-32
    80002aa8:	00813823          	sd	s0,16(sp)
    80002aac:	00913423          	sd	s1,8(sp)
    80002ab0:	00113c23          	sd	ra,24(sp)
    80002ab4:	02010413          	addi	s0,sp,32
    80002ab8:	00004497          	auipc	s1,0x4
    80002abc:	16848493          	addi	s1,s1,360 # 80006c20 <tickslock>
    80002ac0:	00048513          	mv	a0,s1
    80002ac4:	00001097          	auipc	ra,0x1
    80002ac8:	428080e7          	jalr	1064(ra) # 80003eec <acquire>
    80002acc:	00003717          	auipc	a4,0x3
    80002ad0:	00870713          	addi	a4,a4,8 # 80005ad4 <ticks>
    80002ad4:	00072783          	lw	a5,0(a4)
    80002ad8:	01013403          	ld	s0,16(sp)
    80002adc:	01813083          	ld	ra,24(sp)
    80002ae0:	00048513          	mv	a0,s1
    80002ae4:	0017879b          	addiw	a5,a5,1
    80002ae8:	00813483          	ld	s1,8(sp)
    80002aec:	00f72023          	sw	a5,0(a4)
    80002af0:	02010113          	addi	sp,sp,32
    80002af4:	00001317          	auipc	t1,0x1
    80002af8:	4c430067          	jr	1220(t1) # 80003fb8 <release>

0000000080002afc <devintr>:
    80002afc:	142027f3          	csrr	a5,scause
    80002b00:	00000513          	li	a0,0
    80002b04:	0007c463          	bltz	a5,80002b0c <devintr+0x10>
    80002b08:	00008067          	ret
    80002b0c:	fe010113          	addi	sp,sp,-32
    80002b10:	00813823          	sd	s0,16(sp)
    80002b14:	00113c23          	sd	ra,24(sp)
    80002b18:	00913423          	sd	s1,8(sp)
    80002b1c:	02010413          	addi	s0,sp,32
    80002b20:	0ff7f713          	andi	a4,a5,255
    80002b24:	00900693          	li	a3,9
    80002b28:	04d70c63          	beq	a4,a3,80002b80 <devintr+0x84>
    80002b2c:	fff00713          	li	a4,-1
    80002b30:	03f71713          	slli	a4,a4,0x3f
    80002b34:	00170713          	addi	a4,a4,1
    80002b38:	00e78c63          	beq	a5,a4,80002b50 <devintr+0x54>
    80002b3c:	01813083          	ld	ra,24(sp)
    80002b40:	01013403          	ld	s0,16(sp)
    80002b44:	00813483          	ld	s1,8(sp)
    80002b48:	02010113          	addi	sp,sp,32
    80002b4c:	00008067          	ret
    80002b50:	00000097          	auipc	ra,0x0
    80002b54:	c8c080e7          	jalr	-884(ra) # 800027dc <cpuid>
    80002b58:	06050663          	beqz	a0,80002bc4 <devintr+0xc8>
    80002b5c:	144027f3          	csrr	a5,sip
    80002b60:	ffd7f793          	andi	a5,a5,-3
    80002b64:	14479073          	csrw	sip,a5
    80002b68:	01813083          	ld	ra,24(sp)
    80002b6c:	01013403          	ld	s0,16(sp)
    80002b70:	00813483          	ld	s1,8(sp)
    80002b74:	00200513          	li	a0,2
    80002b78:	02010113          	addi	sp,sp,32
    80002b7c:	00008067          	ret
    80002b80:	00000097          	auipc	ra,0x0
    80002b84:	254080e7          	jalr	596(ra) # 80002dd4 <plic_claim>
    80002b88:	00a00793          	li	a5,10
    80002b8c:	00050493          	mv	s1,a0
    80002b90:	06f50663          	beq	a0,a5,80002bfc <devintr+0x100>
    80002b94:	00100513          	li	a0,1
    80002b98:	fa0482e3          	beqz	s1,80002b3c <devintr+0x40>
    80002b9c:	00048593          	mv	a1,s1
    80002ba0:	00002517          	auipc	a0,0x2
    80002ba4:	62050513          	addi	a0,a0,1568 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80002ba8:	00000097          	auipc	ra,0x0
    80002bac:	670080e7          	jalr	1648(ra) # 80003218 <__printf>
    80002bb0:	00048513          	mv	a0,s1
    80002bb4:	00000097          	auipc	ra,0x0
    80002bb8:	258080e7          	jalr	600(ra) # 80002e0c <plic_complete>
    80002bbc:	00100513          	li	a0,1
    80002bc0:	f7dff06f          	j	80002b3c <devintr+0x40>
    80002bc4:	00004517          	auipc	a0,0x4
    80002bc8:	05c50513          	addi	a0,a0,92 # 80006c20 <tickslock>
    80002bcc:	00001097          	auipc	ra,0x1
    80002bd0:	320080e7          	jalr	800(ra) # 80003eec <acquire>
    80002bd4:	00003717          	auipc	a4,0x3
    80002bd8:	f0070713          	addi	a4,a4,-256 # 80005ad4 <ticks>
    80002bdc:	00072783          	lw	a5,0(a4)
    80002be0:	00004517          	auipc	a0,0x4
    80002be4:	04050513          	addi	a0,a0,64 # 80006c20 <tickslock>
    80002be8:	0017879b          	addiw	a5,a5,1
    80002bec:	00f72023          	sw	a5,0(a4)
    80002bf0:	00001097          	auipc	ra,0x1
    80002bf4:	3c8080e7          	jalr	968(ra) # 80003fb8 <release>
    80002bf8:	f65ff06f          	j	80002b5c <devintr+0x60>
    80002bfc:	00001097          	auipc	ra,0x1
    80002c00:	f24080e7          	jalr	-220(ra) # 80003b20 <uartintr>
    80002c04:	fadff06f          	j	80002bb0 <devintr+0xb4>
	...

0000000080002c10 <kernelvec>:
    80002c10:	f0010113          	addi	sp,sp,-256
    80002c14:	00113023          	sd	ra,0(sp)
    80002c18:	00213423          	sd	sp,8(sp)
    80002c1c:	00313823          	sd	gp,16(sp)
    80002c20:	00413c23          	sd	tp,24(sp)
    80002c24:	02513023          	sd	t0,32(sp)
    80002c28:	02613423          	sd	t1,40(sp)
    80002c2c:	02713823          	sd	t2,48(sp)
    80002c30:	02813c23          	sd	s0,56(sp)
    80002c34:	04913023          	sd	s1,64(sp)
    80002c38:	04a13423          	sd	a0,72(sp)
    80002c3c:	04b13823          	sd	a1,80(sp)
    80002c40:	04c13c23          	sd	a2,88(sp)
    80002c44:	06d13023          	sd	a3,96(sp)
    80002c48:	06e13423          	sd	a4,104(sp)
    80002c4c:	06f13823          	sd	a5,112(sp)
    80002c50:	07013c23          	sd	a6,120(sp)
    80002c54:	09113023          	sd	a7,128(sp)
    80002c58:	09213423          	sd	s2,136(sp)
    80002c5c:	09313823          	sd	s3,144(sp)
    80002c60:	09413c23          	sd	s4,152(sp)
    80002c64:	0b513023          	sd	s5,160(sp)
    80002c68:	0b613423          	sd	s6,168(sp)
    80002c6c:	0b713823          	sd	s7,176(sp)
    80002c70:	0b813c23          	sd	s8,184(sp)
    80002c74:	0d913023          	sd	s9,192(sp)
    80002c78:	0da13423          	sd	s10,200(sp)
    80002c7c:	0db13823          	sd	s11,208(sp)
    80002c80:	0dc13c23          	sd	t3,216(sp)
    80002c84:	0fd13023          	sd	t4,224(sp)
    80002c88:	0fe13423          	sd	t5,232(sp)
    80002c8c:	0ff13823          	sd	t6,240(sp)
    80002c90:	ccdff0ef          	jal	ra,8000295c <kerneltrap>
    80002c94:	00013083          	ld	ra,0(sp)
    80002c98:	00813103          	ld	sp,8(sp)
    80002c9c:	01013183          	ld	gp,16(sp)
    80002ca0:	02013283          	ld	t0,32(sp)
    80002ca4:	02813303          	ld	t1,40(sp)
    80002ca8:	03013383          	ld	t2,48(sp)
    80002cac:	03813403          	ld	s0,56(sp)
    80002cb0:	04013483          	ld	s1,64(sp)
    80002cb4:	04813503          	ld	a0,72(sp)
    80002cb8:	05013583          	ld	a1,80(sp)
    80002cbc:	05813603          	ld	a2,88(sp)
    80002cc0:	06013683          	ld	a3,96(sp)
    80002cc4:	06813703          	ld	a4,104(sp)
    80002cc8:	07013783          	ld	a5,112(sp)
    80002ccc:	07813803          	ld	a6,120(sp)
    80002cd0:	08013883          	ld	a7,128(sp)
    80002cd4:	08813903          	ld	s2,136(sp)
    80002cd8:	09013983          	ld	s3,144(sp)
    80002cdc:	09813a03          	ld	s4,152(sp)
    80002ce0:	0a013a83          	ld	s5,160(sp)
    80002ce4:	0a813b03          	ld	s6,168(sp)
    80002ce8:	0b013b83          	ld	s7,176(sp)
    80002cec:	0b813c03          	ld	s8,184(sp)
    80002cf0:	0c013c83          	ld	s9,192(sp)
    80002cf4:	0c813d03          	ld	s10,200(sp)
    80002cf8:	0d013d83          	ld	s11,208(sp)
    80002cfc:	0d813e03          	ld	t3,216(sp)
    80002d00:	0e013e83          	ld	t4,224(sp)
    80002d04:	0e813f03          	ld	t5,232(sp)
    80002d08:	0f013f83          	ld	t6,240(sp)
    80002d0c:	10010113          	addi	sp,sp,256
    80002d10:	10200073          	sret
    80002d14:	00000013          	nop
    80002d18:	00000013          	nop
    80002d1c:	00000013          	nop

0000000080002d20 <timervec>:
    80002d20:	34051573          	csrrw	a0,mscratch,a0
    80002d24:	00b53023          	sd	a1,0(a0)
    80002d28:	00c53423          	sd	a2,8(a0)
    80002d2c:	00d53823          	sd	a3,16(a0)
    80002d30:	01853583          	ld	a1,24(a0)
    80002d34:	02053603          	ld	a2,32(a0)
    80002d38:	0005b683          	ld	a3,0(a1)
    80002d3c:	00c686b3          	add	a3,a3,a2
    80002d40:	00d5b023          	sd	a3,0(a1)
    80002d44:	00200593          	li	a1,2
    80002d48:	14459073          	csrw	sip,a1
    80002d4c:	01053683          	ld	a3,16(a0)
    80002d50:	00853603          	ld	a2,8(a0)
    80002d54:	00053583          	ld	a1,0(a0)
    80002d58:	34051573          	csrrw	a0,mscratch,a0
    80002d5c:	30200073          	mret

0000000080002d60 <plicinit>:
    80002d60:	ff010113          	addi	sp,sp,-16
    80002d64:	00813423          	sd	s0,8(sp)
    80002d68:	01010413          	addi	s0,sp,16
    80002d6c:	00813403          	ld	s0,8(sp)
    80002d70:	0c0007b7          	lui	a5,0xc000
    80002d74:	00100713          	li	a4,1
    80002d78:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80002d7c:	00e7a223          	sw	a4,4(a5)
    80002d80:	01010113          	addi	sp,sp,16
    80002d84:	00008067          	ret

0000000080002d88 <plicinithart>:
    80002d88:	ff010113          	addi	sp,sp,-16
    80002d8c:	00813023          	sd	s0,0(sp)
    80002d90:	00113423          	sd	ra,8(sp)
    80002d94:	01010413          	addi	s0,sp,16
    80002d98:	00000097          	auipc	ra,0x0
    80002d9c:	a44080e7          	jalr	-1468(ra) # 800027dc <cpuid>
    80002da0:	0085171b          	slliw	a4,a0,0x8
    80002da4:	0c0027b7          	lui	a5,0xc002
    80002da8:	00e787b3          	add	a5,a5,a4
    80002dac:	40200713          	li	a4,1026
    80002db0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80002db4:	00813083          	ld	ra,8(sp)
    80002db8:	00013403          	ld	s0,0(sp)
    80002dbc:	00d5151b          	slliw	a0,a0,0xd
    80002dc0:	0c2017b7          	lui	a5,0xc201
    80002dc4:	00a78533          	add	a0,a5,a0
    80002dc8:	00052023          	sw	zero,0(a0)
    80002dcc:	01010113          	addi	sp,sp,16
    80002dd0:	00008067          	ret

0000000080002dd4 <plic_claim>:
    80002dd4:	ff010113          	addi	sp,sp,-16
    80002dd8:	00813023          	sd	s0,0(sp)
    80002ddc:	00113423          	sd	ra,8(sp)
    80002de0:	01010413          	addi	s0,sp,16
    80002de4:	00000097          	auipc	ra,0x0
    80002de8:	9f8080e7          	jalr	-1544(ra) # 800027dc <cpuid>
    80002dec:	00813083          	ld	ra,8(sp)
    80002df0:	00013403          	ld	s0,0(sp)
    80002df4:	00d5151b          	slliw	a0,a0,0xd
    80002df8:	0c2017b7          	lui	a5,0xc201
    80002dfc:	00a78533          	add	a0,a5,a0
    80002e00:	00452503          	lw	a0,4(a0)
    80002e04:	01010113          	addi	sp,sp,16
    80002e08:	00008067          	ret

0000000080002e0c <plic_complete>:
    80002e0c:	fe010113          	addi	sp,sp,-32
    80002e10:	00813823          	sd	s0,16(sp)
    80002e14:	00913423          	sd	s1,8(sp)
    80002e18:	00113c23          	sd	ra,24(sp)
    80002e1c:	02010413          	addi	s0,sp,32
    80002e20:	00050493          	mv	s1,a0
    80002e24:	00000097          	auipc	ra,0x0
    80002e28:	9b8080e7          	jalr	-1608(ra) # 800027dc <cpuid>
    80002e2c:	01813083          	ld	ra,24(sp)
    80002e30:	01013403          	ld	s0,16(sp)
    80002e34:	00d5179b          	slliw	a5,a0,0xd
    80002e38:	0c201737          	lui	a4,0xc201
    80002e3c:	00f707b3          	add	a5,a4,a5
    80002e40:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80002e44:	00813483          	ld	s1,8(sp)
    80002e48:	02010113          	addi	sp,sp,32
    80002e4c:	00008067          	ret

0000000080002e50 <consolewrite>:
    80002e50:	fb010113          	addi	sp,sp,-80
    80002e54:	04813023          	sd	s0,64(sp)
    80002e58:	04113423          	sd	ra,72(sp)
    80002e5c:	02913c23          	sd	s1,56(sp)
    80002e60:	03213823          	sd	s2,48(sp)
    80002e64:	03313423          	sd	s3,40(sp)
    80002e68:	03413023          	sd	s4,32(sp)
    80002e6c:	01513c23          	sd	s5,24(sp)
    80002e70:	05010413          	addi	s0,sp,80
    80002e74:	06c05c63          	blez	a2,80002eec <consolewrite+0x9c>
    80002e78:	00060993          	mv	s3,a2
    80002e7c:	00050a13          	mv	s4,a0
    80002e80:	00058493          	mv	s1,a1
    80002e84:	00000913          	li	s2,0
    80002e88:	fff00a93          	li	s5,-1
    80002e8c:	01c0006f          	j	80002ea8 <consolewrite+0x58>
    80002e90:	fbf44503          	lbu	a0,-65(s0)
    80002e94:	0019091b          	addiw	s2,s2,1
    80002e98:	00148493          	addi	s1,s1,1
    80002e9c:	00001097          	auipc	ra,0x1
    80002ea0:	a9c080e7          	jalr	-1380(ra) # 80003938 <uartputc>
    80002ea4:	03298063          	beq	s3,s2,80002ec4 <consolewrite+0x74>
    80002ea8:	00048613          	mv	a2,s1
    80002eac:	00100693          	li	a3,1
    80002eb0:	000a0593          	mv	a1,s4
    80002eb4:	fbf40513          	addi	a0,s0,-65
    80002eb8:	00000097          	auipc	ra,0x0
    80002ebc:	9dc080e7          	jalr	-1572(ra) # 80002894 <either_copyin>
    80002ec0:	fd5518e3          	bne	a0,s5,80002e90 <consolewrite+0x40>
    80002ec4:	04813083          	ld	ra,72(sp)
    80002ec8:	04013403          	ld	s0,64(sp)
    80002ecc:	03813483          	ld	s1,56(sp)
    80002ed0:	02813983          	ld	s3,40(sp)
    80002ed4:	02013a03          	ld	s4,32(sp)
    80002ed8:	01813a83          	ld	s5,24(sp)
    80002edc:	00090513          	mv	a0,s2
    80002ee0:	03013903          	ld	s2,48(sp)
    80002ee4:	05010113          	addi	sp,sp,80
    80002ee8:	00008067          	ret
    80002eec:	00000913          	li	s2,0
    80002ef0:	fd5ff06f          	j	80002ec4 <consolewrite+0x74>

0000000080002ef4 <consoleread>:
    80002ef4:	f9010113          	addi	sp,sp,-112
    80002ef8:	06813023          	sd	s0,96(sp)
    80002efc:	04913c23          	sd	s1,88(sp)
    80002f00:	05213823          	sd	s2,80(sp)
    80002f04:	05313423          	sd	s3,72(sp)
    80002f08:	05413023          	sd	s4,64(sp)
    80002f0c:	03513c23          	sd	s5,56(sp)
    80002f10:	03613823          	sd	s6,48(sp)
    80002f14:	03713423          	sd	s7,40(sp)
    80002f18:	03813023          	sd	s8,32(sp)
    80002f1c:	06113423          	sd	ra,104(sp)
    80002f20:	01913c23          	sd	s9,24(sp)
    80002f24:	07010413          	addi	s0,sp,112
    80002f28:	00060b93          	mv	s7,a2
    80002f2c:	00050913          	mv	s2,a0
    80002f30:	00058c13          	mv	s8,a1
    80002f34:	00060b1b          	sext.w	s6,a2
    80002f38:	00004497          	auipc	s1,0x4
    80002f3c:	d0048493          	addi	s1,s1,-768 # 80006c38 <cons>
    80002f40:	00400993          	li	s3,4
    80002f44:	fff00a13          	li	s4,-1
    80002f48:	00a00a93          	li	s5,10
    80002f4c:	05705e63          	blez	s7,80002fa8 <consoleread+0xb4>
    80002f50:	09c4a703          	lw	a4,156(s1)
    80002f54:	0984a783          	lw	a5,152(s1)
    80002f58:	0007071b          	sext.w	a4,a4
    80002f5c:	08e78463          	beq	a5,a4,80002fe4 <consoleread+0xf0>
    80002f60:	07f7f713          	andi	a4,a5,127
    80002f64:	00e48733          	add	a4,s1,a4
    80002f68:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80002f6c:	0017869b          	addiw	a3,a5,1
    80002f70:	08d4ac23          	sw	a3,152(s1)
    80002f74:	00070c9b          	sext.w	s9,a4
    80002f78:	0b370663          	beq	a4,s3,80003024 <consoleread+0x130>
    80002f7c:	00100693          	li	a3,1
    80002f80:	f9f40613          	addi	a2,s0,-97
    80002f84:	000c0593          	mv	a1,s8
    80002f88:	00090513          	mv	a0,s2
    80002f8c:	f8e40fa3          	sb	a4,-97(s0)
    80002f90:	00000097          	auipc	ra,0x0
    80002f94:	8b8080e7          	jalr	-1864(ra) # 80002848 <either_copyout>
    80002f98:	01450863          	beq	a0,s4,80002fa8 <consoleread+0xb4>
    80002f9c:	001c0c13          	addi	s8,s8,1
    80002fa0:	fffb8b9b          	addiw	s7,s7,-1
    80002fa4:	fb5c94e3          	bne	s9,s5,80002f4c <consoleread+0x58>
    80002fa8:	000b851b          	sext.w	a0,s7
    80002fac:	06813083          	ld	ra,104(sp)
    80002fb0:	06013403          	ld	s0,96(sp)
    80002fb4:	05813483          	ld	s1,88(sp)
    80002fb8:	05013903          	ld	s2,80(sp)
    80002fbc:	04813983          	ld	s3,72(sp)
    80002fc0:	04013a03          	ld	s4,64(sp)
    80002fc4:	03813a83          	ld	s5,56(sp)
    80002fc8:	02813b83          	ld	s7,40(sp)
    80002fcc:	02013c03          	ld	s8,32(sp)
    80002fd0:	01813c83          	ld	s9,24(sp)
    80002fd4:	40ab053b          	subw	a0,s6,a0
    80002fd8:	03013b03          	ld	s6,48(sp)
    80002fdc:	07010113          	addi	sp,sp,112
    80002fe0:	00008067          	ret
    80002fe4:	00001097          	auipc	ra,0x1
    80002fe8:	1d8080e7          	jalr	472(ra) # 800041bc <push_on>
    80002fec:	0984a703          	lw	a4,152(s1)
    80002ff0:	09c4a783          	lw	a5,156(s1)
    80002ff4:	0007879b          	sext.w	a5,a5
    80002ff8:	fef70ce3          	beq	a4,a5,80002ff0 <consoleread+0xfc>
    80002ffc:	00001097          	auipc	ra,0x1
    80003000:	234080e7          	jalr	564(ra) # 80004230 <pop_on>
    80003004:	0984a783          	lw	a5,152(s1)
    80003008:	07f7f713          	andi	a4,a5,127
    8000300c:	00e48733          	add	a4,s1,a4
    80003010:	01874703          	lbu	a4,24(a4)
    80003014:	0017869b          	addiw	a3,a5,1
    80003018:	08d4ac23          	sw	a3,152(s1)
    8000301c:	00070c9b          	sext.w	s9,a4
    80003020:	f5371ee3          	bne	a4,s3,80002f7c <consoleread+0x88>
    80003024:	000b851b          	sext.w	a0,s7
    80003028:	f96bf2e3          	bgeu	s7,s6,80002fac <consoleread+0xb8>
    8000302c:	08f4ac23          	sw	a5,152(s1)
    80003030:	f7dff06f          	j	80002fac <consoleread+0xb8>

0000000080003034 <consputc>:
    80003034:	10000793          	li	a5,256
    80003038:	00f50663          	beq	a0,a5,80003044 <consputc+0x10>
    8000303c:	00001317          	auipc	t1,0x1
    80003040:	9f430067          	jr	-1548(t1) # 80003a30 <uartputc_sync>
    80003044:	ff010113          	addi	sp,sp,-16
    80003048:	00113423          	sd	ra,8(sp)
    8000304c:	00813023          	sd	s0,0(sp)
    80003050:	01010413          	addi	s0,sp,16
    80003054:	00800513          	li	a0,8
    80003058:	00001097          	auipc	ra,0x1
    8000305c:	9d8080e7          	jalr	-1576(ra) # 80003a30 <uartputc_sync>
    80003060:	02000513          	li	a0,32
    80003064:	00001097          	auipc	ra,0x1
    80003068:	9cc080e7          	jalr	-1588(ra) # 80003a30 <uartputc_sync>
    8000306c:	00013403          	ld	s0,0(sp)
    80003070:	00813083          	ld	ra,8(sp)
    80003074:	00800513          	li	a0,8
    80003078:	01010113          	addi	sp,sp,16
    8000307c:	00001317          	auipc	t1,0x1
    80003080:	9b430067          	jr	-1612(t1) # 80003a30 <uartputc_sync>

0000000080003084 <consoleintr>:
    80003084:	fe010113          	addi	sp,sp,-32
    80003088:	00813823          	sd	s0,16(sp)
    8000308c:	00913423          	sd	s1,8(sp)
    80003090:	01213023          	sd	s2,0(sp)
    80003094:	00113c23          	sd	ra,24(sp)
    80003098:	02010413          	addi	s0,sp,32
    8000309c:	00004917          	auipc	s2,0x4
    800030a0:	b9c90913          	addi	s2,s2,-1124 # 80006c38 <cons>
    800030a4:	00050493          	mv	s1,a0
    800030a8:	00090513          	mv	a0,s2
    800030ac:	00001097          	auipc	ra,0x1
    800030b0:	e40080e7          	jalr	-448(ra) # 80003eec <acquire>
    800030b4:	02048c63          	beqz	s1,800030ec <consoleintr+0x68>
    800030b8:	0a092783          	lw	a5,160(s2)
    800030bc:	09892703          	lw	a4,152(s2)
    800030c0:	07f00693          	li	a3,127
    800030c4:	40e7873b          	subw	a4,a5,a4
    800030c8:	02e6e263          	bltu	a3,a4,800030ec <consoleintr+0x68>
    800030cc:	00d00713          	li	a4,13
    800030d0:	04e48063          	beq	s1,a4,80003110 <consoleintr+0x8c>
    800030d4:	07f7f713          	andi	a4,a5,127
    800030d8:	00e90733          	add	a4,s2,a4
    800030dc:	0017879b          	addiw	a5,a5,1
    800030e0:	0af92023          	sw	a5,160(s2)
    800030e4:	00970c23          	sb	s1,24(a4)
    800030e8:	08f92e23          	sw	a5,156(s2)
    800030ec:	01013403          	ld	s0,16(sp)
    800030f0:	01813083          	ld	ra,24(sp)
    800030f4:	00813483          	ld	s1,8(sp)
    800030f8:	00013903          	ld	s2,0(sp)
    800030fc:	00004517          	auipc	a0,0x4
    80003100:	b3c50513          	addi	a0,a0,-1220 # 80006c38 <cons>
    80003104:	02010113          	addi	sp,sp,32
    80003108:	00001317          	auipc	t1,0x1
    8000310c:	eb030067          	jr	-336(t1) # 80003fb8 <release>
    80003110:	00a00493          	li	s1,10
    80003114:	fc1ff06f          	j	800030d4 <consoleintr+0x50>

0000000080003118 <consoleinit>:
    80003118:	fe010113          	addi	sp,sp,-32
    8000311c:	00113c23          	sd	ra,24(sp)
    80003120:	00813823          	sd	s0,16(sp)
    80003124:	00913423          	sd	s1,8(sp)
    80003128:	02010413          	addi	s0,sp,32
    8000312c:	00004497          	auipc	s1,0x4
    80003130:	b0c48493          	addi	s1,s1,-1268 # 80006c38 <cons>
    80003134:	00048513          	mv	a0,s1
    80003138:	00002597          	auipc	a1,0x2
    8000313c:	0e058593          	addi	a1,a1,224 # 80005218 <CONSOLE_STATUS+0x208>
    80003140:	00001097          	auipc	ra,0x1
    80003144:	d88080e7          	jalr	-632(ra) # 80003ec8 <initlock>
    80003148:	00000097          	auipc	ra,0x0
    8000314c:	7ac080e7          	jalr	1964(ra) # 800038f4 <uartinit>
    80003150:	01813083          	ld	ra,24(sp)
    80003154:	01013403          	ld	s0,16(sp)
    80003158:	00000797          	auipc	a5,0x0
    8000315c:	d9c78793          	addi	a5,a5,-612 # 80002ef4 <consoleread>
    80003160:	0af4bc23          	sd	a5,184(s1)
    80003164:	00000797          	auipc	a5,0x0
    80003168:	cec78793          	addi	a5,a5,-788 # 80002e50 <consolewrite>
    8000316c:	0cf4b023          	sd	a5,192(s1)
    80003170:	00813483          	ld	s1,8(sp)
    80003174:	02010113          	addi	sp,sp,32
    80003178:	00008067          	ret

000000008000317c <console_read>:
    8000317c:	ff010113          	addi	sp,sp,-16
    80003180:	00813423          	sd	s0,8(sp)
    80003184:	01010413          	addi	s0,sp,16
    80003188:	00813403          	ld	s0,8(sp)
    8000318c:	00004317          	auipc	t1,0x4
    80003190:	b6433303          	ld	t1,-1180(t1) # 80006cf0 <devsw+0x10>
    80003194:	01010113          	addi	sp,sp,16
    80003198:	00030067          	jr	t1

000000008000319c <console_write>:
    8000319c:	ff010113          	addi	sp,sp,-16
    800031a0:	00813423          	sd	s0,8(sp)
    800031a4:	01010413          	addi	s0,sp,16
    800031a8:	00813403          	ld	s0,8(sp)
    800031ac:	00004317          	auipc	t1,0x4
    800031b0:	b4c33303          	ld	t1,-1204(t1) # 80006cf8 <devsw+0x18>
    800031b4:	01010113          	addi	sp,sp,16
    800031b8:	00030067          	jr	t1

00000000800031bc <panic>:
    800031bc:	fe010113          	addi	sp,sp,-32
    800031c0:	00113c23          	sd	ra,24(sp)
    800031c4:	00813823          	sd	s0,16(sp)
    800031c8:	00913423          	sd	s1,8(sp)
    800031cc:	02010413          	addi	s0,sp,32
    800031d0:	00050493          	mv	s1,a0
    800031d4:	00002517          	auipc	a0,0x2
    800031d8:	04c50513          	addi	a0,a0,76 # 80005220 <CONSOLE_STATUS+0x210>
    800031dc:	00004797          	auipc	a5,0x4
    800031e0:	ba07ae23          	sw	zero,-1092(a5) # 80006d98 <pr+0x18>
    800031e4:	00000097          	auipc	ra,0x0
    800031e8:	034080e7          	jalr	52(ra) # 80003218 <__printf>
    800031ec:	00048513          	mv	a0,s1
    800031f0:	00000097          	auipc	ra,0x0
    800031f4:	028080e7          	jalr	40(ra) # 80003218 <__printf>
    800031f8:	00002517          	auipc	a0,0x2
    800031fc:	00850513          	addi	a0,a0,8 # 80005200 <CONSOLE_STATUS+0x1f0>
    80003200:	00000097          	auipc	ra,0x0
    80003204:	018080e7          	jalr	24(ra) # 80003218 <__printf>
    80003208:	00100793          	li	a5,1
    8000320c:	00003717          	auipc	a4,0x3
    80003210:	8cf72623          	sw	a5,-1844(a4) # 80005ad8 <panicked>
    80003214:	0000006f          	j	80003214 <panic+0x58>

0000000080003218 <__printf>:
    80003218:	f3010113          	addi	sp,sp,-208
    8000321c:	08813023          	sd	s0,128(sp)
    80003220:	07313423          	sd	s3,104(sp)
    80003224:	09010413          	addi	s0,sp,144
    80003228:	05813023          	sd	s8,64(sp)
    8000322c:	08113423          	sd	ra,136(sp)
    80003230:	06913c23          	sd	s1,120(sp)
    80003234:	07213823          	sd	s2,112(sp)
    80003238:	07413023          	sd	s4,96(sp)
    8000323c:	05513c23          	sd	s5,88(sp)
    80003240:	05613823          	sd	s6,80(sp)
    80003244:	05713423          	sd	s7,72(sp)
    80003248:	03913c23          	sd	s9,56(sp)
    8000324c:	03a13823          	sd	s10,48(sp)
    80003250:	03b13423          	sd	s11,40(sp)
    80003254:	00004317          	auipc	t1,0x4
    80003258:	b2c30313          	addi	t1,t1,-1236 # 80006d80 <pr>
    8000325c:	01832c03          	lw	s8,24(t1)
    80003260:	00b43423          	sd	a1,8(s0)
    80003264:	00c43823          	sd	a2,16(s0)
    80003268:	00d43c23          	sd	a3,24(s0)
    8000326c:	02e43023          	sd	a4,32(s0)
    80003270:	02f43423          	sd	a5,40(s0)
    80003274:	03043823          	sd	a6,48(s0)
    80003278:	03143c23          	sd	a7,56(s0)
    8000327c:	00050993          	mv	s3,a0
    80003280:	4a0c1663          	bnez	s8,8000372c <__printf+0x514>
    80003284:	60098c63          	beqz	s3,8000389c <__printf+0x684>
    80003288:	0009c503          	lbu	a0,0(s3)
    8000328c:	00840793          	addi	a5,s0,8
    80003290:	f6f43c23          	sd	a5,-136(s0)
    80003294:	00000493          	li	s1,0
    80003298:	22050063          	beqz	a0,800034b8 <__printf+0x2a0>
    8000329c:	00002a37          	lui	s4,0x2
    800032a0:	00018ab7          	lui	s5,0x18
    800032a4:	000f4b37          	lui	s6,0xf4
    800032a8:	00989bb7          	lui	s7,0x989
    800032ac:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    800032b0:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    800032b4:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    800032b8:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    800032bc:	00148c9b          	addiw	s9,s1,1
    800032c0:	02500793          	li	a5,37
    800032c4:	01998933          	add	s2,s3,s9
    800032c8:	38f51263          	bne	a0,a5,8000364c <__printf+0x434>
    800032cc:	00094783          	lbu	a5,0(s2)
    800032d0:	00078c9b          	sext.w	s9,a5
    800032d4:	1e078263          	beqz	a5,800034b8 <__printf+0x2a0>
    800032d8:	0024849b          	addiw	s1,s1,2
    800032dc:	07000713          	li	a4,112
    800032e0:	00998933          	add	s2,s3,s1
    800032e4:	38e78a63          	beq	a5,a4,80003678 <__printf+0x460>
    800032e8:	20f76863          	bltu	a4,a5,800034f8 <__printf+0x2e0>
    800032ec:	42a78863          	beq	a5,a0,8000371c <__printf+0x504>
    800032f0:	06400713          	li	a4,100
    800032f4:	40e79663          	bne	a5,a4,80003700 <__printf+0x4e8>
    800032f8:	f7843783          	ld	a5,-136(s0)
    800032fc:	0007a603          	lw	a2,0(a5)
    80003300:	00878793          	addi	a5,a5,8
    80003304:	f6f43c23          	sd	a5,-136(s0)
    80003308:	42064a63          	bltz	a2,8000373c <__printf+0x524>
    8000330c:	00a00713          	li	a4,10
    80003310:	02e677bb          	remuw	a5,a2,a4
    80003314:	00002d97          	auipc	s11,0x2
    80003318:	f34d8d93          	addi	s11,s11,-204 # 80005248 <digits>
    8000331c:	00900593          	li	a1,9
    80003320:	0006051b          	sext.w	a0,a2
    80003324:	00000c93          	li	s9,0
    80003328:	02079793          	slli	a5,a5,0x20
    8000332c:	0207d793          	srli	a5,a5,0x20
    80003330:	00fd87b3          	add	a5,s11,a5
    80003334:	0007c783          	lbu	a5,0(a5)
    80003338:	02e656bb          	divuw	a3,a2,a4
    8000333c:	f8f40023          	sb	a5,-128(s0)
    80003340:	14c5d863          	bge	a1,a2,80003490 <__printf+0x278>
    80003344:	06300593          	li	a1,99
    80003348:	00100c93          	li	s9,1
    8000334c:	02e6f7bb          	remuw	a5,a3,a4
    80003350:	02079793          	slli	a5,a5,0x20
    80003354:	0207d793          	srli	a5,a5,0x20
    80003358:	00fd87b3          	add	a5,s11,a5
    8000335c:	0007c783          	lbu	a5,0(a5)
    80003360:	02e6d73b          	divuw	a4,a3,a4
    80003364:	f8f400a3          	sb	a5,-127(s0)
    80003368:	12a5f463          	bgeu	a1,a0,80003490 <__printf+0x278>
    8000336c:	00a00693          	li	a3,10
    80003370:	00900593          	li	a1,9
    80003374:	02d777bb          	remuw	a5,a4,a3
    80003378:	02079793          	slli	a5,a5,0x20
    8000337c:	0207d793          	srli	a5,a5,0x20
    80003380:	00fd87b3          	add	a5,s11,a5
    80003384:	0007c503          	lbu	a0,0(a5)
    80003388:	02d757bb          	divuw	a5,a4,a3
    8000338c:	f8a40123          	sb	a0,-126(s0)
    80003390:	48e5f263          	bgeu	a1,a4,80003814 <__printf+0x5fc>
    80003394:	06300513          	li	a0,99
    80003398:	02d7f5bb          	remuw	a1,a5,a3
    8000339c:	02059593          	slli	a1,a1,0x20
    800033a0:	0205d593          	srli	a1,a1,0x20
    800033a4:	00bd85b3          	add	a1,s11,a1
    800033a8:	0005c583          	lbu	a1,0(a1)
    800033ac:	02d7d7bb          	divuw	a5,a5,a3
    800033b0:	f8b401a3          	sb	a1,-125(s0)
    800033b4:	48e57263          	bgeu	a0,a4,80003838 <__printf+0x620>
    800033b8:	3e700513          	li	a0,999
    800033bc:	02d7f5bb          	remuw	a1,a5,a3
    800033c0:	02059593          	slli	a1,a1,0x20
    800033c4:	0205d593          	srli	a1,a1,0x20
    800033c8:	00bd85b3          	add	a1,s11,a1
    800033cc:	0005c583          	lbu	a1,0(a1)
    800033d0:	02d7d7bb          	divuw	a5,a5,a3
    800033d4:	f8b40223          	sb	a1,-124(s0)
    800033d8:	46e57663          	bgeu	a0,a4,80003844 <__printf+0x62c>
    800033dc:	02d7f5bb          	remuw	a1,a5,a3
    800033e0:	02059593          	slli	a1,a1,0x20
    800033e4:	0205d593          	srli	a1,a1,0x20
    800033e8:	00bd85b3          	add	a1,s11,a1
    800033ec:	0005c583          	lbu	a1,0(a1)
    800033f0:	02d7d7bb          	divuw	a5,a5,a3
    800033f4:	f8b402a3          	sb	a1,-123(s0)
    800033f8:	46ea7863          	bgeu	s4,a4,80003868 <__printf+0x650>
    800033fc:	02d7f5bb          	remuw	a1,a5,a3
    80003400:	02059593          	slli	a1,a1,0x20
    80003404:	0205d593          	srli	a1,a1,0x20
    80003408:	00bd85b3          	add	a1,s11,a1
    8000340c:	0005c583          	lbu	a1,0(a1)
    80003410:	02d7d7bb          	divuw	a5,a5,a3
    80003414:	f8b40323          	sb	a1,-122(s0)
    80003418:	3eeaf863          	bgeu	s5,a4,80003808 <__printf+0x5f0>
    8000341c:	02d7f5bb          	remuw	a1,a5,a3
    80003420:	02059593          	slli	a1,a1,0x20
    80003424:	0205d593          	srli	a1,a1,0x20
    80003428:	00bd85b3          	add	a1,s11,a1
    8000342c:	0005c583          	lbu	a1,0(a1)
    80003430:	02d7d7bb          	divuw	a5,a5,a3
    80003434:	f8b403a3          	sb	a1,-121(s0)
    80003438:	42eb7e63          	bgeu	s6,a4,80003874 <__printf+0x65c>
    8000343c:	02d7f5bb          	remuw	a1,a5,a3
    80003440:	02059593          	slli	a1,a1,0x20
    80003444:	0205d593          	srli	a1,a1,0x20
    80003448:	00bd85b3          	add	a1,s11,a1
    8000344c:	0005c583          	lbu	a1,0(a1)
    80003450:	02d7d7bb          	divuw	a5,a5,a3
    80003454:	f8b40423          	sb	a1,-120(s0)
    80003458:	42ebfc63          	bgeu	s7,a4,80003890 <__printf+0x678>
    8000345c:	02079793          	slli	a5,a5,0x20
    80003460:	0207d793          	srli	a5,a5,0x20
    80003464:	00fd8db3          	add	s11,s11,a5
    80003468:	000dc703          	lbu	a4,0(s11)
    8000346c:	00a00793          	li	a5,10
    80003470:	00900c93          	li	s9,9
    80003474:	f8e404a3          	sb	a4,-119(s0)
    80003478:	00065c63          	bgez	a2,80003490 <__printf+0x278>
    8000347c:	f9040713          	addi	a4,s0,-112
    80003480:	00f70733          	add	a4,a4,a5
    80003484:	02d00693          	li	a3,45
    80003488:	fed70823          	sb	a3,-16(a4)
    8000348c:	00078c93          	mv	s9,a5
    80003490:	f8040793          	addi	a5,s0,-128
    80003494:	01978cb3          	add	s9,a5,s9
    80003498:	f7f40d13          	addi	s10,s0,-129
    8000349c:	000cc503          	lbu	a0,0(s9)
    800034a0:	fffc8c93          	addi	s9,s9,-1
    800034a4:	00000097          	auipc	ra,0x0
    800034a8:	b90080e7          	jalr	-1136(ra) # 80003034 <consputc>
    800034ac:	ffac98e3          	bne	s9,s10,8000349c <__printf+0x284>
    800034b0:	00094503          	lbu	a0,0(s2)
    800034b4:	e00514e3          	bnez	a0,800032bc <__printf+0xa4>
    800034b8:	1a0c1663          	bnez	s8,80003664 <__printf+0x44c>
    800034bc:	08813083          	ld	ra,136(sp)
    800034c0:	08013403          	ld	s0,128(sp)
    800034c4:	07813483          	ld	s1,120(sp)
    800034c8:	07013903          	ld	s2,112(sp)
    800034cc:	06813983          	ld	s3,104(sp)
    800034d0:	06013a03          	ld	s4,96(sp)
    800034d4:	05813a83          	ld	s5,88(sp)
    800034d8:	05013b03          	ld	s6,80(sp)
    800034dc:	04813b83          	ld	s7,72(sp)
    800034e0:	04013c03          	ld	s8,64(sp)
    800034e4:	03813c83          	ld	s9,56(sp)
    800034e8:	03013d03          	ld	s10,48(sp)
    800034ec:	02813d83          	ld	s11,40(sp)
    800034f0:	0d010113          	addi	sp,sp,208
    800034f4:	00008067          	ret
    800034f8:	07300713          	li	a4,115
    800034fc:	1ce78a63          	beq	a5,a4,800036d0 <__printf+0x4b8>
    80003500:	07800713          	li	a4,120
    80003504:	1ee79e63          	bne	a5,a4,80003700 <__printf+0x4e8>
    80003508:	f7843783          	ld	a5,-136(s0)
    8000350c:	0007a703          	lw	a4,0(a5)
    80003510:	00878793          	addi	a5,a5,8
    80003514:	f6f43c23          	sd	a5,-136(s0)
    80003518:	28074263          	bltz	a4,8000379c <__printf+0x584>
    8000351c:	00002d97          	auipc	s11,0x2
    80003520:	d2cd8d93          	addi	s11,s11,-724 # 80005248 <digits>
    80003524:	00f77793          	andi	a5,a4,15
    80003528:	00fd87b3          	add	a5,s11,a5
    8000352c:	0007c683          	lbu	a3,0(a5)
    80003530:	00f00613          	li	a2,15
    80003534:	0007079b          	sext.w	a5,a4
    80003538:	f8d40023          	sb	a3,-128(s0)
    8000353c:	0047559b          	srliw	a1,a4,0x4
    80003540:	0047569b          	srliw	a3,a4,0x4
    80003544:	00000c93          	li	s9,0
    80003548:	0ee65063          	bge	a2,a4,80003628 <__printf+0x410>
    8000354c:	00f6f693          	andi	a3,a3,15
    80003550:	00dd86b3          	add	a3,s11,a3
    80003554:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80003558:	0087d79b          	srliw	a5,a5,0x8
    8000355c:	00100c93          	li	s9,1
    80003560:	f8d400a3          	sb	a3,-127(s0)
    80003564:	0cb67263          	bgeu	a2,a1,80003628 <__printf+0x410>
    80003568:	00f7f693          	andi	a3,a5,15
    8000356c:	00dd86b3          	add	a3,s11,a3
    80003570:	0006c583          	lbu	a1,0(a3)
    80003574:	00f00613          	li	a2,15
    80003578:	0047d69b          	srliw	a3,a5,0x4
    8000357c:	f8b40123          	sb	a1,-126(s0)
    80003580:	0047d593          	srli	a1,a5,0x4
    80003584:	28f67e63          	bgeu	a2,a5,80003820 <__printf+0x608>
    80003588:	00f6f693          	andi	a3,a3,15
    8000358c:	00dd86b3          	add	a3,s11,a3
    80003590:	0006c503          	lbu	a0,0(a3)
    80003594:	0087d813          	srli	a6,a5,0x8
    80003598:	0087d69b          	srliw	a3,a5,0x8
    8000359c:	f8a401a3          	sb	a0,-125(s0)
    800035a0:	28b67663          	bgeu	a2,a1,8000382c <__printf+0x614>
    800035a4:	00f6f693          	andi	a3,a3,15
    800035a8:	00dd86b3          	add	a3,s11,a3
    800035ac:	0006c583          	lbu	a1,0(a3)
    800035b0:	00c7d513          	srli	a0,a5,0xc
    800035b4:	00c7d69b          	srliw	a3,a5,0xc
    800035b8:	f8b40223          	sb	a1,-124(s0)
    800035bc:	29067a63          	bgeu	a2,a6,80003850 <__printf+0x638>
    800035c0:	00f6f693          	andi	a3,a3,15
    800035c4:	00dd86b3          	add	a3,s11,a3
    800035c8:	0006c583          	lbu	a1,0(a3)
    800035cc:	0107d813          	srli	a6,a5,0x10
    800035d0:	0107d69b          	srliw	a3,a5,0x10
    800035d4:	f8b402a3          	sb	a1,-123(s0)
    800035d8:	28a67263          	bgeu	a2,a0,8000385c <__printf+0x644>
    800035dc:	00f6f693          	andi	a3,a3,15
    800035e0:	00dd86b3          	add	a3,s11,a3
    800035e4:	0006c683          	lbu	a3,0(a3)
    800035e8:	0147d79b          	srliw	a5,a5,0x14
    800035ec:	f8d40323          	sb	a3,-122(s0)
    800035f0:	21067663          	bgeu	a2,a6,800037fc <__printf+0x5e4>
    800035f4:	02079793          	slli	a5,a5,0x20
    800035f8:	0207d793          	srli	a5,a5,0x20
    800035fc:	00fd8db3          	add	s11,s11,a5
    80003600:	000dc683          	lbu	a3,0(s11)
    80003604:	00800793          	li	a5,8
    80003608:	00700c93          	li	s9,7
    8000360c:	f8d403a3          	sb	a3,-121(s0)
    80003610:	00075c63          	bgez	a4,80003628 <__printf+0x410>
    80003614:	f9040713          	addi	a4,s0,-112
    80003618:	00f70733          	add	a4,a4,a5
    8000361c:	02d00693          	li	a3,45
    80003620:	fed70823          	sb	a3,-16(a4)
    80003624:	00078c93          	mv	s9,a5
    80003628:	f8040793          	addi	a5,s0,-128
    8000362c:	01978cb3          	add	s9,a5,s9
    80003630:	f7f40d13          	addi	s10,s0,-129
    80003634:	000cc503          	lbu	a0,0(s9)
    80003638:	fffc8c93          	addi	s9,s9,-1
    8000363c:	00000097          	auipc	ra,0x0
    80003640:	9f8080e7          	jalr	-1544(ra) # 80003034 <consputc>
    80003644:	ff9d18e3          	bne	s10,s9,80003634 <__printf+0x41c>
    80003648:	0100006f          	j	80003658 <__printf+0x440>
    8000364c:	00000097          	auipc	ra,0x0
    80003650:	9e8080e7          	jalr	-1560(ra) # 80003034 <consputc>
    80003654:	000c8493          	mv	s1,s9
    80003658:	00094503          	lbu	a0,0(s2)
    8000365c:	c60510e3          	bnez	a0,800032bc <__printf+0xa4>
    80003660:	e40c0ee3          	beqz	s8,800034bc <__printf+0x2a4>
    80003664:	00003517          	auipc	a0,0x3
    80003668:	71c50513          	addi	a0,a0,1820 # 80006d80 <pr>
    8000366c:	00001097          	auipc	ra,0x1
    80003670:	94c080e7          	jalr	-1716(ra) # 80003fb8 <release>
    80003674:	e49ff06f          	j	800034bc <__printf+0x2a4>
    80003678:	f7843783          	ld	a5,-136(s0)
    8000367c:	03000513          	li	a0,48
    80003680:	01000d13          	li	s10,16
    80003684:	00878713          	addi	a4,a5,8
    80003688:	0007bc83          	ld	s9,0(a5)
    8000368c:	f6e43c23          	sd	a4,-136(s0)
    80003690:	00000097          	auipc	ra,0x0
    80003694:	9a4080e7          	jalr	-1628(ra) # 80003034 <consputc>
    80003698:	07800513          	li	a0,120
    8000369c:	00000097          	auipc	ra,0x0
    800036a0:	998080e7          	jalr	-1640(ra) # 80003034 <consputc>
    800036a4:	00002d97          	auipc	s11,0x2
    800036a8:	ba4d8d93          	addi	s11,s11,-1116 # 80005248 <digits>
    800036ac:	03ccd793          	srli	a5,s9,0x3c
    800036b0:	00fd87b3          	add	a5,s11,a5
    800036b4:	0007c503          	lbu	a0,0(a5)
    800036b8:	fffd0d1b          	addiw	s10,s10,-1
    800036bc:	004c9c93          	slli	s9,s9,0x4
    800036c0:	00000097          	auipc	ra,0x0
    800036c4:	974080e7          	jalr	-1676(ra) # 80003034 <consputc>
    800036c8:	fe0d12e3          	bnez	s10,800036ac <__printf+0x494>
    800036cc:	f8dff06f          	j	80003658 <__printf+0x440>
    800036d0:	f7843783          	ld	a5,-136(s0)
    800036d4:	0007bc83          	ld	s9,0(a5)
    800036d8:	00878793          	addi	a5,a5,8
    800036dc:	f6f43c23          	sd	a5,-136(s0)
    800036e0:	000c9a63          	bnez	s9,800036f4 <__printf+0x4dc>
    800036e4:	1080006f          	j	800037ec <__printf+0x5d4>
    800036e8:	001c8c93          	addi	s9,s9,1
    800036ec:	00000097          	auipc	ra,0x0
    800036f0:	948080e7          	jalr	-1720(ra) # 80003034 <consputc>
    800036f4:	000cc503          	lbu	a0,0(s9)
    800036f8:	fe0518e3          	bnez	a0,800036e8 <__printf+0x4d0>
    800036fc:	f5dff06f          	j	80003658 <__printf+0x440>
    80003700:	02500513          	li	a0,37
    80003704:	00000097          	auipc	ra,0x0
    80003708:	930080e7          	jalr	-1744(ra) # 80003034 <consputc>
    8000370c:	000c8513          	mv	a0,s9
    80003710:	00000097          	auipc	ra,0x0
    80003714:	924080e7          	jalr	-1756(ra) # 80003034 <consputc>
    80003718:	f41ff06f          	j	80003658 <__printf+0x440>
    8000371c:	02500513          	li	a0,37
    80003720:	00000097          	auipc	ra,0x0
    80003724:	914080e7          	jalr	-1772(ra) # 80003034 <consputc>
    80003728:	f31ff06f          	j	80003658 <__printf+0x440>
    8000372c:	00030513          	mv	a0,t1
    80003730:	00000097          	auipc	ra,0x0
    80003734:	7bc080e7          	jalr	1980(ra) # 80003eec <acquire>
    80003738:	b4dff06f          	j	80003284 <__printf+0x6c>
    8000373c:	40c0053b          	negw	a0,a2
    80003740:	00a00713          	li	a4,10
    80003744:	02e576bb          	remuw	a3,a0,a4
    80003748:	00002d97          	auipc	s11,0x2
    8000374c:	b00d8d93          	addi	s11,s11,-1280 # 80005248 <digits>
    80003750:	ff700593          	li	a1,-9
    80003754:	02069693          	slli	a3,a3,0x20
    80003758:	0206d693          	srli	a3,a3,0x20
    8000375c:	00dd86b3          	add	a3,s11,a3
    80003760:	0006c683          	lbu	a3,0(a3)
    80003764:	02e557bb          	divuw	a5,a0,a4
    80003768:	f8d40023          	sb	a3,-128(s0)
    8000376c:	10b65e63          	bge	a2,a1,80003888 <__printf+0x670>
    80003770:	06300593          	li	a1,99
    80003774:	02e7f6bb          	remuw	a3,a5,a4
    80003778:	02069693          	slli	a3,a3,0x20
    8000377c:	0206d693          	srli	a3,a3,0x20
    80003780:	00dd86b3          	add	a3,s11,a3
    80003784:	0006c683          	lbu	a3,0(a3)
    80003788:	02e7d73b          	divuw	a4,a5,a4
    8000378c:	00200793          	li	a5,2
    80003790:	f8d400a3          	sb	a3,-127(s0)
    80003794:	bca5ece3          	bltu	a1,a0,8000336c <__printf+0x154>
    80003798:	ce5ff06f          	j	8000347c <__printf+0x264>
    8000379c:	40e007bb          	negw	a5,a4
    800037a0:	00002d97          	auipc	s11,0x2
    800037a4:	aa8d8d93          	addi	s11,s11,-1368 # 80005248 <digits>
    800037a8:	00f7f693          	andi	a3,a5,15
    800037ac:	00dd86b3          	add	a3,s11,a3
    800037b0:	0006c583          	lbu	a1,0(a3)
    800037b4:	ff100613          	li	a2,-15
    800037b8:	0047d69b          	srliw	a3,a5,0x4
    800037bc:	f8b40023          	sb	a1,-128(s0)
    800037c0:	0047d59b          	srliw	a1,a5,0x4
    800037c4:	0ac75e63          	bge	a4,a2,80003880 <__printf+0x668>
    800037c8:	00f6f693          	andi	a3,a3,15
    800037cc:	00dd86b3          	add	a3,s11,a3
    800037d0:	0006c603          	lbu	a2,0(a3)
    800037d4:	00f00693          	li	a3,15
    800037d8:	0087d79b          	srliw	a5,a5,0x8
    800037dc:	f8c400a3          	sb	a2,-127(s0)
    800037e0:	d8b6e4e3          	bltu	a3,a1,80003568 <__printf+0x350>
    800037e4:	00200793          	li	a5,2
    800037e8:	e2dff06f          	j	80003614 <__printf+0x3fc>
    800037ec:	00002c97          	auipc	s9,0x2
    800037f0:	a3cc8c93          	addi	s9,s9,-1476 # 80005228 <CONSOLE_STATUS+0x218>
    800037f4:	02800513          	li	a0,40
    800037f8:	ef1ff06f          	j	800036e8 <__printf+0x4d0>
    800037fc:	00700793          	li	a5,7
    80003800:	00600c93          	li	s9,6
    80003804:	e0dff06f          	j	80003610 <__printf+0x3f8>
    80003808:	00700793          	li	a5,7
    8000380c:	00600c93          	li	s9,6
    80003810:	c69ff06f          	j	80003478 <__printf+0x260>
    80003814:	00300793          	li	a5,3
    80003818:	00200c93          	li	s9,2
    8000381c:	c5dff06f          	j	80003478 <__printf+0x260>
    80003820:	00300793          	li	a5,3
    80003824:	00200c93          	li	s9,2
    80003828:	de9ff06f          	j	80003610 <__printf+0x3f8>
    8000382c:	00400793          	li	a5,4
    80003830:	00300c93          	li	s9,3
    80003834:	dddff06f          	j	80003610 <__printf+0x3f8>
    80003838:	00400793          	li	a5,4
    8000383c:	00300c93          	li	s9,3
    80003840:	c39ff06f          	j	80003478 <__printf+0x260>
    80003844:	00500793          	li	a5,5
    80003848:	00400c93          	li	s9,4
    8000384c:	c2dff06f          	j	80003478 <__printf+0x260>
    80003850:	00500793          	li	a5,5
    80003854:	00400c93          	li	s9,4
    80003858:	db9ff06f          	j	80003610 <__printf+0x3f8>
    8000385c:	00600793          	li	a5,6
    80003860:	00500c93          	li	s9,5
    80003864:	dadff06f          	j	80003610 <__printf+0x3f8>
    80003868:	00600793          	li	a5,6
    8000386c:	00500c93          	li	s9,5
    80003870:	c09ff06f          	j	80003478 <__printf+0x260>
    80003874:	00800793          	li	a5,8
    80003878:	00700c93          	li	s9,7
    8000387c:	bfdff06f          	j	80003478 <__printf+0x260>
    80003880:	00100793          	li	a5,1
    80003884:	d91ff06f          	j	80003614 <__printf+0x3fc>
    80003888:	00100793          	li	a5,1
    8000388c:	bf1ff06f          	j	8000347c <__printf+0x264>
    80003890:	00900793          	li	a5,9
    80003894:	00800c93          	li	s9,8
    80003898:	be1ff06f          	j	80003478 <__printf+0x260>
    8000389c:	00002517          	auipc	a0,0x2
    800038a0:	99450513          	addi	a0,a0,-1644 # 80005230 <CONSOLE_STATUS+0x220>
    800038a4:	00000097          	auipc	ra,0x0
    800038a8:	918080e7          	jalr	-1768(ra) # 800031bc <panic>

00000000800038ac <printfinit>:
    800038ac:	fe010113          	addi	sp,sp,-32
    800038b0:	00813823          	sd	s0,16(sp)
    800038b4:	00913423          	sd	s1,8(sp)
    800038b8:	00113c23          	sd	ra,24(sp)
    800038bc:	02010413          	addi	s0,sp,32
    800038c0:	00003497          	auipc	s1,0x3
    800038c4:	4c048493          	addi	s1,s1,1216 # 80006d80 <pr>
    800038c8:	00048513          	mv	a0,s1
    800038cc:	00002597          	auipc	a1,0x2
    800038d0:	97458593          	addi	a1,a1,-1676 # 80005240 <CONSOLE_STATUS+0x230>
    800038d4:	00000097          	auipc	ra,0x0
    800038d8:	5f4080e7          	jalr	1524(ra) # 80003ec8 <initlock>
    800038dc:	01813083          	ld	ra,24(sp)
    800038e0:	01013403          	ld	s0,16(sp)
    800038e4:	0004ac23          	sw	zero,24(s1)
    800038e8:	00813483          	ld	s1,8(sp)
    800038ec:	02010113          	addi	sp,sp,32
    800038f0:	00008067          	ret

00000000800038f4 <uartinit>:
    800038f4:	ff010113          	addi	sp,sp,-16
    800038f8:	00813423          	sd	s0,8(sp)
    800038fc:	01010413          	addi	s0,sp,16
    80003900:	100007b7          	lui	a5,0x10000
    80003904:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80003908:	f8000713          	li	a4,-128
    8000390c:	00e781a3          	sb	a4,3(a5)
    80003910:	00300713          	li	a4,3
    80003914:	00e78023          	sb	a4,0(a5)
    80003918:	000780a3          	sb	zero,1(a5)
    8000391c:	00e781a3          	sb	a4,3(a5)
    80003920:	00700693          	li	a3,7
    80003924:	00d78123          	sb	a3,2(a5)
    80003928:	00e780a3          	sb	a4,1(a5)
    8000392c:	00813403          	ld	s0,8(sp)
    80003930:	01010113          	addi	sp,sp,16
    80003934:	00008067          	ret

0000000080003938 <uartputc>:
    80003938:	00002797          	auipc	a5,0x2
    8000393c:	1a07a783          	lw	a5,416(a5) # 80005ad8 <panicked>
    80003940:	00078463          	beqz	a5,80003948 <uartputc+0x10>
    80003944:	0000006f          	j	80003944 <uartputc+0xc>
    80003948:	fd010113          	addi	sp,sp,-48
    8000394c:	02813023          	sd	s0,32(sp)
    80003950:	00913c23          	sd	s1,24(sp)
    80003954:	01213823          	sd	s2,16(sp)
    80003958:	01313423          	sd	s3,8(sp)
    8000395c:	02113423          	sd	ra,40(sp)
    80003960:	03010413          	addi	s0,sp,48
    80003964:	00002917          	auipc	s2,0x2
    80003968:	17c90913          	addi	s2,s2,380 # 80005ae0 <uart_tx_r>
    8000396c:	00093783          	ld	a5,0(s2)
    80003970:	00002497          	auipc	s1,0x2
    80003974:	17848493          	addi	s1,s1,376 # 80005ae8 <uart_tx_w>
    80003978:	0004b703          	ld	a4,0(s1)
    8000397c:	02078693          	addi	a3,a5,32
    80003980:	00050993          	mv	s3,a0
    80003984:	02e69c63          	bne	a3,a4,800039bc <uartputc+0x84>
    80003988:	00001097          	auipc	ra,0x1
    8000398c:	834080e7          	jalr	-1996(ra) # 800041bc <push_on>
    80003990:	00093783          	ld	a5,0(s2)
    80003994:	0004b703          	ld	a4,0(s1)
    80003998:	02078793          	addi	a5,a5,32
    8000399c:	00e79463          	bne	a5,a4,800039a4 <uartputc+0x6c>
    800039a0:	0000006f          	j	800039a0 <uartputc+0x68>
    800039a4:	00001097          	auipc	ra,0x1
    800039a8:	88c080e7          	jalr	-1908(ra) # 80004230 <pop_on>
    800039ac:	00093783          	ld	a5,0(s2)
    800039b0:	0004b703          	ld	a4,0(s1)
    800039b4:	02078693          	addi	a3,a5,32
    800039b8:	fce688e3          	beq	a3,a4,80003988 <uartputc+0x50>
    800039bc:	01f77693          	andi	a3,a4,31
    800039c0:	00003597          	auipc	a1,0x3
    800039c4:	3e058593          	addi	a1,a1,992 # 80006da0 <uart_tx_buf>
    800039c8:	00d586b3          	add	a3,a1,a3
    800039cc:	00170713          	addi	a4,a4,1
    800039d0:	01368023          	sb	s3,0(a3)
    800039d4:	00e4b023          	sd	a4,0(s1)
    800039d8:	10000637          	lui	a2,0x10000
    800039dc:	02f71063          	bne	a4,a5,800039fc <uartputc+0xc4>
    800039e0:	0340006f          	j	80003a14 <uartputc+0xdc>
    800039e4:	00074703          	lbu	a4,0(a4)
    800039e8:	00f93023          	sd	a5,0(s2)
    800039ec:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    800039f0:	00093783          	ld	a5,0(s2)
    800039f4:	0004b703          	ld	a4,0(s1)
    800039f8:	00f70e63          	beq	a4,a5,80003a14 <uartputc+0xdc>
    800039fc:	00564683          	lbu	a3,5(a2)
    80003a00:	01f7f713          	andi	a4,a5,31
    80003a04:	00e58733          	add	a4,a1,a4
    80003a08:	0206f693          	andi	a3,a3,32
    80003a0c:	00178793          	addi	a5,a5,1
    80003a10:	fc069ae3          	bnez	a3,800039e4 <uartputc+0xac>
    80003a14:	02813083          	ld	ra,40(sp)
    80003a18:	02013403          	ld	s0,32(sp)
    80003a1c:	01813483          	ld	s1,24(sp)
    80003a20:	01013903          	ld	s2,16(sp)
    80003a24:	00813983          	ld	s3,8(sp)
    80003a28:	03010113          	addi	sp,sp,48
    80003a2c:	00008067          	ret

0000000080003a30 <uartputc_sync>:
    80003a30:	ff010113          	addi	sp,sp,-16
    80003a34:	00813423          	sd	s0,8(sp)
    80003a38:	01010413          	addi	s0,sp,16
    80003a3c:	00002717          	auipc	a4,0x2
    80003a40:	09c72703          	lw	a4,156(a4) # 80005ad8 <panicked>
    80003a44:	02071663          	bnez	a4,80003a70 <uartputc_sync+0x40>
    80003a48:	00050793          	mv	a5,a0
    80003a4c:	100006b7          	lui	a3,0x10000
    80003a50:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80003a54:	02077713          	andi	a4,a4,32
    80003a58:	fe070ce3          	beqz	a4,80003a50 <uartputc_sync+0x20>
    80003a5c:	0ff7f793          	andi	a5,a5,255
    80003a60:	00f68023          	sb	a5,0(a3)
    80003a64:	00813403          	ld	s0,8(sp)
    80003a68:	01010113          	addi	sp,sp,16
    80003a6c:	00008067          	ret
    80003a70:	0000006f          	j	80003a70 <uartputc_sync+0x40>

0000000080003a74 <uartstart>:
    80003a74:	ff010113          	addi	sp,sp,-16
    80003a78:	00813423          	sd	s0,8(sp)
    80003a7c:	01010413          	addi	s0,sp,16
    80003a80:	00002617          	auipc	a2,0x2
    80003a84:	06060613          	addi	a2,a2,96 # 80005ae0 <uart_tx_r>
    80003a88:	00002517          	auipc	a0,0x2
    80003a8c:	06050513          	addi	a0,a0,96 # 80005ae8 <uart_tx_w>
    80003a90:	00063783          	ld	a5,0(a2)
    80003a94:	00053703          	ld	a4,0(a0)
    80003a98:	04f70263          	beq	a4,a5,80003adc <uartstart+0x68>
    80003a9c:	100005b7          	lui	a1,0x10000
    80003aa0:	00003817          	auipc	a6,0x3
    80003aa4:	30080813          	addi	a6,a6,768 # 80006da0 <uart_tx_buf>
    80003aa8:	01c0006f          	j	80003ac4 <uartstart+0x50>
    80003aac:	0006c703          	lbu	a4,0(a3)
    80003ab0:	00f63023          	sd	a5,0(a2)
    80003ab4:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003ab8:	00063783          	ld	a5,0(a2)
    80003abc:	00053703          	ld	a4,0(a0)
    80003ac0:	00f70e63          	beq	a4,a5,80003adc <uartstart+0x68>
    80003ac4:	01f7f713          	andi	a4,a5,31
    80003ac8:	00e806b3          	add	a3,a6,a4
    80003acc:	0055c703          	lbu	a4,5(a1)
    80003ad0:	00178793          	addi	a5,a5,1
    80003ad4:	02077713          	andi	a4,a4,32
    80003ad8:	fc071ae3          	bnez	a4,80003aac <uartstart+0x38>
    80003adc:	00813403          	ld	s0,8(sp)
    80003ae0:	01010113          	addi	sp,sp,16
    80003ae4:	00008067          	ret

0000000080003ae8 <uartgetc>:
    80003ae8:	ff010113          	addi	sp,sp,-16
    80003aec:	00813423          	sd	s0,8(sp)
    80003af0:	01010413          	addi	s0,sp,16
    80003af4:	10000737          	lui	a4,0x10000
    80003af8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80003afc:	0017f793          	andi	a5,a5,1
    80003b00:	00078c63          	beqz	a5,80003b18 <uartgetc+0x30>
    80003b04:	00074503          	lbu	a0,0(a4)
    80003b08:	0ff57513          	andi	a0,a0,255
    80003b0c:	00813403          	ld	s0,8(sp)
    80003b10:	01010113          	addi	sp,sp,16
    80003b14:	00008067          	ret
    80003b18:	fff00513          	li	a0,-1
    80003b1c:	ff1ff06f          	j	80003b0c <uartgetc+0x24>

0000000080003b20 <uartintr>:
    80003b20:	100007b7          	lui	a5,0x10000
    80003b24:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003b28:	0017f793          	andi	a5,a5,1
    80003b2c:	0a078463          	beqz	a5,80003bd4 <uartintr+0xb4>
    80003b30:	fe010113          	addi	sp,sp,-32
    80003b34:	00813823          	sd	s0,16(sp)
    80003b38:	00913423          	sd	s1,8(sp)
    80003b3c:	00113c23          	sd	ra,24(sp)
    80003b40:	02010413          	addi	s0,sp,32
    80003b44:	100004b7          	lui	s1,0x10000
    80003b48:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80003b4c:	0ff57513          	andi	a0,a0,255
    80003b50:	fffff097          	auipc	ra,0xfffff
    80003b54:	534080e7          	jalr	1332(ra) # 80003084 <consoleintr>
    80003b58:	0054c783          	lbu	a5,5(s1)
    80003b5c:	0017f793          	andi	a5,a5,1
    80003b60:	fe0794e3          	bnez	a5,80003b48 <uartintr+0x28>
    80003b64:	00002617          	auipc	a2,0x2
    80003b68:	f7c60613          	addi	a2,a2,-132 # 80005ae0 <uart_tx_r>
    80003b6c:	00002517          	auipc	a0,0x2
    80003b70:	f7c50513          	addi	a0,a0,-132 # 80005ae8 <uart_tx_w>
    80003b74:	00063783          	ld	a5,0(a2)
    80003b78:	00053703          	ld	a4,0(a0)
    80003b7c:	04f70263          	beq	a4,a5,80003bc0 <uartintr+0xa0>
    80003b80:	100005b7          	lui	a1,0x10000
    80003b84:	00003817          	auipc	a6,0x3
    80003b88:	21c80813          	addi	a6,a6,540 # 80006da0 <uart_tx_buf>
    80003b8c:	01c0006f          	j	80003ba8 <uartintr+0x88>
    80003b90:	0006c703          	lbu	a4,0(a3)
    80003b94:	00f63023          	sd	a5,0(a2)
    80003b98:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003b9c:	00063783          	ld	a5,0(a2)
    80003ba0:	00053703          	ld	a4,0(a0)
    80003ba4:	00f70e63          	beq	a4,a5,80003bc0 <uartintr+0xa0>
    80003ba8:	01f7f713          	andi	a4,a5,31
    80003bac:	00e806b3          	add	a3,a6,a4
    80003bb0:	0055c703          	lbu	a4,5(a1)
    80003bb4:	00178793          	addi	a5,a5,1
    80003bb8:	02077713          	andi	a4,a4,32
    80003bbc:	fc071ae3          	bnez	a4,80003b90 <uartintr+0x70>
    80003bc0:	01813083          	ld	ra,24(sp)
    80003bc4:	01013403          	ld	s0,16(sp)
    80003bc8:	00813483          	ld	s1,8(sp)
    80003bcc:	02010113          	addi	sp,sp,32
    80003bd0:	00008067          	ret
    80003bd4:	00002617          	auipc	a2,0x2
    80003bd8:	f0c60613          	addi	a2,a2,-244 # 80005ae0 <uart_tx_r>
    80003bdc:	00002517          	auipc	a0,0x2
    80003be0:	f0c50513          	addi	a0,a0,-244 # 80005ae8 <uart_tx_w>
    80003be4:	00063783          	ld	a5,0(a2)
    80003be8:	00053703          	ld	a4,0(a0)
    80003bec:	04f70263          	beq	a4,a5,80003c30 <uartintr+0x110>
    80003bf0:	100005b7          	lui	a1,0x10000
    80003bf4:	00003817          	auipc	a6,0x3
    80003bf8:	1ac80813          	addi	a6,a6,428 # 80006da0 <uart_tx_buf>
    80003bfc:	01c0006f          	j	80003c18 <uartintr+0xf8>
    80003c00:	0006c703          	lbu	a4,0(a3)
    80003c04:	00f63023          	sd	a5,0(a2)
    80003c08:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003c0c:	00063783          	ld	a5,0(a2)
    80003c10:	00053703          	ld	a4,0(a0)
    80003c14:	02f70063          	beq	a4,a5,80003c34 <uartintr+0x114>
    80003c18:	01f7f713          	andi	a4,a5,31
    80003c1c:	00e806b3          	add	a3,a6,a4
    80003c20:	0055c703          	lbu	a4,5(a1)
    80003c24:	00178793          	addi	a5,a5,1
    80003c28:	02077713          	andi	a4,a4,32
    80003c2c:	fc071ae3          	bnez	a4,80003c00 <uartintr+0xe0>
    80003c30:	00008067          	ret
    80003c34:	00008067          	ret

0000000080003c38 <kinit>:
    80003c38:	fc010113          	addi	sp,sp,-64
    80003c3c:	02913423          	sd	s1,40(sp)
    80003c40:	fffff7b7          	lui	a5,0xfffff
    80003c44:	00004497          	auipc	s1,0x4
    80003c48:	17b48493          	addi	s1,s1,379 # 80007dbf <end+0xfff>
    80003c4c:	02813823          	sd	s0,48(sp)
    80003c50:	01313c23          	sd	s3,24(sp)
    80003c54:	00f4f4b3          	and	s1,s1,a5
    80003c58:	02113c23          	sd	ra,56(sp)
    80003c5c:	03213023          	sd	s2,32(sp)
    80003c60:	01413823          	sd	s4,16(sp)
    80003c64:	01513423          	sd	s5,8(sp)
    80003c68:	04010413          	addi	s0,sp,64
    80003c6c:	000017b7          	lui	a5,0x1
    80003c70:	01100993          	li	s3,17
    80003c74:	00f487b3          	add	a5,s1,a5
    80003c78:	01b99993          	slli	s3,s3,0x1b
    80003c7c:	06f9e063          	bltu	s3,a5,80003cdc <kinit+0xa4>
    80003c80:	00003a97          	auipc	s5,0x3
    80003c84:	140a8a93          	addi	s5,s5,320 # 80006dc0 <end>
    80003c88:	0754ec63          	bltu	s1,s5,80003d00 <kinit+0xc8>
    80003c8c:	0734fa63          	bgeu	s1,s3,80003d00 <kinit+0xc8>
    80003c90:	00088a37          	lui	s4,0x88
    80003c94:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80003c98:	00002917          	auipc	s2,0x2
    80003c9c:	e5890913          	addi	s2,s2,-424 # 80005af0 <kmem>
    80003ca0:	00ca1a13          	slli	s4,s4,0xc
    80003ca4:	0140006f          	j	80003cb8 <kinit+0x80>
    80003ca8:	000017b7          	lui	a5,0x1
    80003cac:	00f484b3          	add	s1,s1,a5
    80003cb0:	0554e863          	bltu	s1,s5,80003d00 <kinit+0xc8>
    80003cb4:	0534f663          	bgeu	s1,s3,80003d00 <kinit+0xc8>
    80003cb8:	00001637          	lui	a2,0x1
    80003cbc:	00100593          	li	a1,1
    80003cc0:	00048513          	mv	a0,s1
    80003cc4:	00000097          	auipc	ra,0x0
    80003cc8:	5e4080e7          	jalr	1508(ra) # 800042a8 <__memset>
    80003ccc:	00093783          	ld	a5,0(s2)
    80003cd0:	00f4b023          	sd	a5,0(s1)
    80003cd4:	00993023          	sd	s1,0(s2)
    80003cd8:	fd4498e3          	bne	s1,s4,80003ca8 <kinit+0x70>
    80003cdc:	03813083          	ld	ra,56(sp)
    80003ce0:	03013403          	ld	s0,48(sp)
    80003ce4:	02813483          	ld	s1,40(sp)
    80003ce8:	02013903          	ld	s2,32(sp)
    80003cec:	01813983          	ld	s3,24(sp)
    80003cf0:	01013a03          	ld	s4,16(sp)
    80003cf4:	00813a83          	ld	s5,8(sp)
    80003cf8:	04010113          	addi	sp,sp,64
    80003cfc:	00008067          	ret
    80003d00:	00001517          	auipc	a0,0x1
    80003d04:	56050513          	addi	a0,a0,1376 # 80005260 <digits+0x18>
    80003d08:	fffff097          	auipc	ra,0xfffff
    80003d0c:	4b4080e7          	jalr	1204(ra) # 800031bc <panic>

0000000080003d10 <freerange>:
    80003d10:	fc010113          	addi	sp,sp,-64
    80003d14:	000017b7          	lui	a5,0x1
    80003d18:	02913423          	sd	s1,40(sp)
    80003d1c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80003d20:	009504b3          	add	s1,a0,s1
    80003d24:	fffff537          	lui	a0,0xfffff
    80003d28:	02813823          	sd	s0,48(sp)
    80003d2c:	02113c23          	sd	ra,56(sp)
    80003d30:	03213023          	sd	s2,32(sp)
    80003d34:	01313c23          	sd	s3,24(sp)
    80003d38:	01413823          	sd	s4,16(sp)
    80003d3c:	01513423          	sd	s5,8(sp)
    80003d40:	01613023          	sd	s6,0(sp)
    80003d44:	04010413          	addi	s0,sp,64
    80003d48:	00a4f4b3          	and	s1,s1,a0
    80003d4c:	00f487b3          	add	a5,s1,a5
    80003d50:	06f5e463          	bltu	a1,a5,80003db8 <freerange+0xa8>
    80003d54:	00003a97          	auipc	s5,0x3
    80003d58:	06ca8a93          	addi	s5,s5,108 # 80006dc0 <end>
    80003d5c:	0954e263          	bltu	s1,s5,80003de0 <freerange+0xd0>
    80003d60:	01100993          	li	s3,17
    80003d64:	01b99993          	slli	s3,s3,0x1b
    80003d68:	0734fc63          	bgeu	s1,s3,80003de0 <freerange+0xd0>
    80003d6c:	00058a13          	mv	s4,a1
    80003d70:	00002917          	auipc	s2,0x2
    80003d74:	d8090913          	addi	s2,s2,-640 # 80005af0 <kmem>
    80003d78:	00002b37          	lui	s6,0x2
    80003d7c:	0140006f          	j	80003d90 <freerange+0x80>
    80003d80:	000017b7          	lui	a5,0x1
    80003d84:	00f484b3          	add	s1,s1,a5
    80003d88:	0554ec63          	bltu	s1,s5,80003de0 <freerange+0xd0>
    80003d8c:	0534fa63          	bgeu	s1,s3,80003de0 <freerange+0xd0>
    80003d90:	00001637          	lui	a2,0x1
    80003d94:	00100593          	li	a1,1
    80003d98:	00048513          	mv	a0,s1
    80003d9c:	00000097          	auipc	ra,0x0
    80003da0:	50c080e7          	jalr	1292(ra) # 800042a8 <__memset>
    80003da4:	00093703          	ld	a4,0(s2)
    80003da8:	016487b3          	add	a5,s1,s6
    80003dac:	00e4b023          	sd	a4,0(s1)
    80003db0:	00993023          	sd	s1,0(s2)
    80003db4:	fcfa76e3          	bgeu	s4,a5,80003d80 <freerange+0x70>
    80003db8:	03813083          	ld	ra,56(sp)
    80003dbc:	03013403          	ld	s0,48(sp)
    80003dc0:	02813483          	ld	s1,40(sp)
    80003dc4:	02013903          	ld	s2,32(sp)
    80003dc8:	01813983          	ld	s3,24(sp)
    80003dcc:	01013a03          	ld	s4,16(sp)
    80003dd0:	00813a83          	ld	s5,8(sp)
    80003dd4:	00013b03          	ld	s6,0(sp)
    80003dd8:	04010113          	addi	sp,sp,64
    80003ddc:	00008067          	ret
    80003de0:	00001517          	auipc	a0,0x1
    80003de4:	48050513          	addi	a0,a0,1152 # 80005260 <digits+0x18>
    80003de8:	fffff097          	auipc	ra,0xfffff
    80003dec:	3d4080e7          	jalr	980(ra) # 800031bc <panic>

0000000080003df0 <kfree>:
    80003df0:	fe010113          	addi	sp,sp,-32
    80003df4:	00813823          	sd	s0,16(sp)
    80003df8:	00113c23          	sd	ra,24(sp)
    80003dfc:	00913423          	sd	s1,8(sp)
    80003e00:	02010413          	addi	s0,sp,32
    80003e04:	03451793          	slli	a5,a0,0x34
    80003e08:	04079c63          	bnez	a5,80003e60 <kfree+0x70>
    80003e0c:	00003797          	auipc	a5,0x3
    80003e10:	fb478793          	addi	a5,a5,-76 # 80006dc0 <end>
    80003e14:	00050493          	mv	s1,a0
    80003e18:	04f56463          	bltu	a0,a5,80003e60 <kfree+0x70>
    80003e1c:	01100793          	li	a5,17
    80003e20:	01b79793          	slli	a5,a5,0x1b
    80003e24:	02f57e63          	bgeu	a0,a5,80003e60 <kfree+0x70>
    80003e28:	00001637          	lui	a2,0x1
    80003e2c:	00100593          	li	a1,1
    80003e30:	00000097          	auipc	ra,0x0
    80003e34:	478080e7          	jalr	1144(ra) # 800042a8 <__memset>
    80003e38:	00002797          	auipc	a5,0x2
    80003e3c:	cb878793          	addi	a5,a5,-840 # 80005af0 <kmem>
    80003e40:	0007b703          	ld	a4,0(a5)
    80003e44:	01813083          	ld	ra,24(sp)
    80003e48:	01013403          	ld	s0,16(sp)
    80003e4c:	00e4b023          	sd	a4,0(s1)
    80003e50:	0097b023          	sd	s1,0(a5)
    80003e54:	00813483          	ld	s1,8(sp)
    80003e58:	02010113          	addi	sp,sp,32
    80003e5c:	00008067          	ret
    80003e60:	00001517          	auipc	a0,0x1
    80003e64:	40050513          	addi	a0,a0,1024 # 80005260 <digits+0x18>
    80003e68:	fffff097          	auipc	ra,0xfffff
    80003e6c:	354080e7          	jalr	852(ra) # 800031bc <panic>

0000000080003e70 <kalloc>:
    80003e70:	fe010113          	addi	sp,sp,-32
    80003e74:	00813823          	sd	s0,16(sp)
    80003e78:	00913423          	sd	s1,8(sp)
    80003e7c:	00113c23          	sd	ra,24(sp)
    80003e80:	02010413          	addi	s0,sp,32
    80003e84:	00002797          	auipc	a5,0x2
    80003e88:	c6c78793          	addi	a5,a5,-916 # 80005af0 <kmem>
    80003e8c:	0007b483          	ld	s1,0(a5)
    80003e90:	02048063          	beqz	s1,80003eb0 <kalloc+0x40>
    80003e94:	0004b703          	ld	a4,0(s1)
    80003e98:	00001637          	lui	a2,0x1
    80003e9c:	00500593          	li	a1,5
    80003ea0:	00048513          	mv	a0,s1
    80003ea4:	00e7b023          	sd	a4,0(a5)
    80003ea8:	00000097          	auipc	ra,0x0
    80003eac:	400080e7          	jalr	1024(ra) # 800042a8 <__memset>
    80003eb0:	01813083          	ld	ra,24(sp)
    80003eb4:	01013403          	ld	s0,16(sp)
    80003eb8:	00048513          	mv	a0,s1
    80003ebc:	00813483          	ld	s1,8(sp)
    80003ec0:	02010113          	addi	sp,sp,32
    80003ec4:	00008067          	ret

0000000080003ec8 <initlock>:
    80003ec8:	ff010113          	addi	sp,sp,-16
    80003ecc:	00813423          	sd	s0,8(sp)
    80003ed0:	01010413          	addi	s0,sp,16
    80003ed4:	00813403          	ld	s0,8(sp)
    80003ed8:	00b53423          	sd	a1,8(a0)
    80003edc:	00052023          	sw	zero,0(a0)
    80003ee0:	00053823          	sd	zero,16(a0)
    80003ee4:	01010113          	addi	sp,sp,16
    80003ee8:	00008067          	ret

0000000080003eec <acquire>:
    80003eec:	fe010113          	addi	sp,sp,-32
    80003ef0:	00813823          	sd	s0,16(sp)
    80003ef4:	00913423          	sd	s1,8(sp)
    80003ef8:	00113c23          	sd	ra,24(sp)
    80003efc:	01213023          	sd	s2,0(sp)
    80003f00:	02010413          	addi	s0,sp,32
    80003f04:	00050493          	mv	s1,a0
    80003f08:	10002973          	csrr	s2,sstatus
    80003f0c:	100027f3          	csrr	a5,sstatus
    80003f10:	ffd7f793          	andi	a5,a5,-3
    80003f14:	10079073          	csrw	sstatus,a5
    80003f18:	fffff097          	auipc	ra,0xfffff
    80003f1c:	8e4080e7          	jalr	-1820(ra) # 800027fc <mycpu>
    80003f20:	07852783          	lw	a5,120(a0)
    80003f24:	06078e63          	beqz	a5,80003fa0 <acquire+0xb4>
    80003f28:	fffff097          	auipc	ra,0xfffff
    80003f2c:	8d4080e7          	jalr	-1836(ra) # 800027fc <mycpu>
    80003f30:	07852783          	lw	a5,120(a0)
    80003f34:	0004a703          	lw	a4,0(s1)
    80003f38:	0017879b          	addiw	a5,a5,1
    80003f3c:	06f52c23          	sw	a5,120(a0)
    80003f40:	04071063          	bnez	a4,80003f80 <acquire+0x94>
    80003f44:	00100713          	li	a4,1
    80003f48:	00070793          	mv	a5,a4
    80003f4c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80003f50:	0007879b          	sext.w	a5,a5
    80003f54:	fe079ae3          	bnez	a5,80003f48 <acquire+0x5c>
    80003f58:	0ff0000f          	fence
    80003f5c:	fffff097          	auipc	ra,0xfffff
    80003f60:	8a0080e7          	jalr	-1888(ra) # 800027fc <mycpu>
    80003f64:	01813083          	ld	ra,24(sp)
    80003f68:	01013403          	ld	s0,16(sp)
    80003f6c:	00a4b823          	sd	a0,16(s1)
    80003f70:	00013903          	ld	s2,0(sp)
    80003f74:	00813483          	ld	s1,8(sp)
    80003f78:	02010113          	addi	sp,sp,32
    80003f7c:	00008067          	ret
    80003f80:	0104b903          	ld	s2,16(s1)
    80003f84:	fffff097          	auipc	ra,0xfffff
    80003f88:	878080e7          	jalr	-1928(ra) # 800027fc <mycpu>
    80003f8c:	faa91ce3          	bne	s2,a0,80003f44 <acquire+0x58>
    80003f90:	00001517          	auipc	a0,0x1
    80003f94:	2d850513          	addi	a0,a0,728 # 80005268 <digits+0x20>
    80003f98:	fffff097          	auipc	ra,0xfffff
    80003f9c:	224080e7          	jalr	548(ra) # 800031bc <panic>
    80003fa0:	00195913          	srli	s2,s2,0x1
    80003fa4:	fffff097          	auipc	ra,0xfffff
    80003fa8:	858080e7          	jalr	-1960(ra) # 800027fc <mycpu>
    80003fac:	00197913          	andi	s2,s2,1
    80003fb0:	07252e23          	sw	s2,124(a0)
    80003fb4:	f75ff06f          	j	80003f28 <acquire+0x3c>

0000000080003fb8 <release>:
    80003fb8:	fe010113          	addi	sp,sp,-32
    80003fbc:	00813823          	sd	s0,16(sp)
    80003fc0:	00113c23          	sd	ra,24(sp)
    80003fc4:	00913423          	sd	s1,8(sp)
    80003fc8:	01213023          	sd	s2,0(sp)
    80003fcc:	02010413          	addi	s0,sp,32
    80003fd0:	00052783          	lw	a5,0(a0)
    80003fd4:	00079a63          	bnez	a5,80003fe8 <release+0x30>
    80003fd8:	00001517          	auipc	a0,0x1
    80003fdc:	29850513          	addi	a0,a0,664 # 80005270 <digits+0x28>
    80003fe0:	fffff097          	auipc	ra,0xfffff
    80003fe4:	1dc080e7          	jalr	476(ra) # 800031bc <panic>
    80003fe8:	01053903          	ld	s2,16(a0)
    80003fec:	00050493          	mv	s1,a0
    80003ff0:	fffff097          	auipc	ra,0xfffff
    80003ff4:	80c080e7          	jalr	-2036(ra) # 800027fc <mycpu>
    80003ff8:	fea910e3          	bne	s2,a0,80003fd8 <release+0x20>
    80003ffc:	0004b823          	sd	zero,16(s1)
    80004000:	0ff0000f          	fence
    80004004:	0f50000f          	fence	iorw,ow
    80004008:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000400c:	ffffe097          	auipc	ra,0xffffe
    80004010:	7f0080e7          	jalr	2032(ra) # 800027fc <mycpu>
    80004014:	100027f3          	csrr	a5,sstatus
    80004018:	0027f793          	andi	a5,a5,2
    8000401c:	04079a63          	bnez	a5,80004070 <release+0xb8>
    80004020:	07852783          	lw	a5,120(a0)
    80004024:	02f05e63          	blez	a5,80004060 <release+0xa8>
    80004028:	fff7871b          	addiw	a4,a5,-1
    8000402c:	06e52c23          	sw	a4,120(a0)
    80004030:	00071c63          	bnez	a4,80004048 <release+0x90>
    80004034:	07c52783          	lw	a5,124(a0)
    80004038:	00078863          	beqz	a5,80004048 <release+0x90>
    8000403c:	100027f3          	csrr	a5,sstatus
    80004040:	0027e793          	ori	a5,a5,2
    80004044:	10079073          	csrw	sstatus,a5
    80004048:	01813083          	ld	ra,24(sp)
    8000404c:	01013403          	ld	s0,16(sp)
    80004050:	00813483          	ld	s1,8(sp)
    80004054:	00013903          	ld	s2,0(sp)
    80004058:	02010113          	addi	sp,sp,32
    8000405c:	00008067          	ret
    80004060:	00001517          	auipc	a0,0x1
    80004064:	23050513          	addi	a0,a0,560 # 80005290 <digits+0x48>
    80004068:	fffff097          	auipc	ra,0xfffff
    8000406c:	154080e7          	jalr	340(ra) # 800031bc <panic>
    80004070:	00001517          	auipc	a0,0x1
    80004074:	20850513          	addi	a0,a0,520 # 80005278 <digits+0x30>
    80004078:	fffff097          	auipc	ra,0xfffff
    8000407c:	144080e7          	jalr	324(ra) # 800031bc <panic>

0000000080004080 <holding>:
    80004080:	00052783          	lw	a5,0(a0)
    80004084:	00079663          	bnez	a5,80004090 <holding+0x10>
    80004088:	00000513          	li	a0,0
    8000408c:	00008067          	ret
    80004090:	fe010113          	addi	sp,sp,-32
    80004094:	00813823          	sd	s0,16(sp)
    80004098:	00913423          	sd	s1,8(sp)
    8000409c:	00113c23          	sd	ra,24(sp)
    800040a0:	02010413          	addi	s0,sp,32
    800040a4:	01053483          	ld	s1,16(a0)
    800040a8:	ffffe097          	auipc	ra,0xffffe
    800040ac:	754080e7          	jalr	1876(ra) # 800027fc <mycpu>
    800040b0:	01813083          	ld	ra,24(sp)
    800040b4:	01013403          	ld	s0,16(sp)
    800040b8:	40a48533          	sub	a0,s1,a0
    800040bc:	00153513          	seqz	a0,a0
    800040c0:	00813483          	ld	s1,8(sp)
    800040c4:	02010113          	addi	sp,sp,32
    800040c8:	00008067          	ret

00000000800040cc <push_off>:
    800040cc:	fe010113          	addi	sp,sp,-32
    800040d0:	00813823          	sd	s0,16(sp)
    800040d4:	00113c23          	sd	ra,24(sp)
    800040d8:	00913423          	sd	s1,8(sp)
    800040dc:	02010413          	addi	s0,sp,32
    800040e0:	100024f3          	csrr	s1,sstatus
    800040e4:	100027f3          	csrr	a5,sstatus
    800040e8:	ffd7f793          	andi	a5,a5,-3
    800040ec:	10079073          	csrw	sstatus,a5
    800040f0:	ffffe097          	auipc	ra,0xffffe
    800040f4:	70c080e7          	jalr	1804(ra) # 800027fc <mycpu>
    800040f8:	07852783          	lw	a5,120(a0)
    800040fc:	02078663          	beqz	a5,80004128 <push_off+0x5c>
    80004100:	ffffe097          	auipc	ra,0xffffe
    80004104:	6fc080e7          	jalr	1788(ra) # 800027fc <mycpu>
    80004108:	07852783          	lw	a5,120(a0)
    8000410c:	01813083          	ld	ra,24(sp)
    80004110:	01013403          	ld	s0,16(sp)
    80004114:	0017879b          	addiw	a5,a5,1
    80004118:	06f52c23          	sw	a5,120(a0)
    8000411c:	00813483          	ld	s1,8(sp)
    80004120:	02010113          	addi	sp,sp,32
    80004124:	00008067          	ret
    80004128:	0014d493          	srli	s1,s1,0x1
    8000412c:	ffffe097          	auipc	ra,0xffffe
    80004130:	6d0080e7          	jalr	1744(ra) # 800027fc <mycpu>
    80004134:	0014f493          	andi	s1,s1,1
    80004138:	06952e23          	sw	s1,124(a0)
    8000413c:	fc5ff06f          	j	80004100 <push_off+0x34>

0000000080004140 <pop_off>:
    80004140:	ff010113          	addi	sp,sp,-16
    80004144:	00813023          	sd	s0,0(sp)
    80004148:	00113423          	sd	ra,8(sp)
    8000414c:	01010413          	addi	s0,sp,16
    80004150:	ffffe097          	auipc	ra,0xffffe
    80004154:	6ac080e7          	jalr	1708(ra) # 800027fc <mycpu>
    80004158:	100027f3          	csrr	a5,sstatus
    8000415c:	0027f793          	andi	a5,a5,2
    80004160:	04079663          	bnez	a5,800041ac <pop_off+0x6c>
    80004164:	07852783          	lw	a5,120(a0)
    80004168:	02f05a63          	blez	a5,8000419c <pop_off+0x5c>
    8000416c:	fff7871b          	addiw	a4,a5,-1
    80004170:	06e52c23          	sw	a4,120(a0)
    80004174:	00071c63          	bnez	a4,8000418c <pop_off+0x4c>
    80004178:	07c52783          	lw	a5,124(a0)
    8000417c:	00078863          	beqz	a5,8000418c <pop_off+0x4c>
    80004180:	100027f3          	csrr	a5,sstatus
    80004184:	0027e793          	ori	a5,a5,2
    80004188:	10079073          	csrw	sstatus,a5
    8000418c:	00813083          	ld	ra,8(sp)
    80004190:	00013403          	ld	s0,0(sp)
    80004194:	01010113          	addi	sp,sp,16
    80004198:	00008067          	ret
    8000419c:	00001517          	auipc	a0,0x1
    800041a0:	0f450513          	addi	a0,a0,244 # 80005290 <digits+0x48>
    800041a4:	fffff097          	auipc	ra,0xfffff
    800041a8:	018080e7          	jalr	24(ra) # 800031bc <panic>
    800041ac:	00001517          	auipc	a0,0x1
    800041b0:	0cc50513          	addi	a0,a0,204 # 80005278 <digits+0x30>
    800041b4:	fffff097          	auipc	ra,0xfffff
    800041b8:	008080e7          	jalr	8(ra) # 800031bc <panic>

00000000800041bc <push_on>:
    800041bc:	fe010113          	addi	sp,sp,-32
    800041c0:	00813823          	sd	s0,16(sp)
    800041c4:	00113c23          	sd	ra,24(sp)
    800041c8:	00913423          	sd	s1,8(sp)
    800041cc:	02010413          	addi	s0,sp,32
    800041d0:	100024f3          	csrr	s1,sstatus
    800041d4:	100027f3          	csrr	a5,sstatus
    800041d8:	0027e793          	ori	a5,a5,2
    800041dc:	10079073          	csrw	sstatus,a5
    800041e0:	ffffe097          	auipc	ra,0xffffe
    800041e4:	61c080e7          	jalr	1564(ra) # 800027fc <mycpu>
    800041e8:	07852783          	lw	a5,120(a0)
    800041ec:	02078663          	beqz	a5,80004218 <push_on+0x5c>
    800041f0:	ffffe097          	auipc	ra,0xffffe
    800041f4:	60c080e7          	jalr	1548(ra) # 800027fc <mycpu>
    800041f8:	07852783          	lw	a5,120(a0)
    800041fc:	01813083          	ld	ra,24(sp)
    80004200:	01013403          	ld	s0,16(sp)
    80004204:	0017879b          	addiw	a5,a5,1
    80004208:	06f52c23          	sw	a5,120(a0)
    8000420c:	00813483          	ld	s1,8(sp)
    80004210:	02010113          	addi	sp,sp,32
    80004214:	00008067          	ret
    80004218:	0014d493          	srli	s1,s1,0x1
    8000421c:	ffffe097          	auipc	ra,0xffffe
    80004220:	5e0080e7          	jalr	1504(ra) # 800027fc <mycpu>
    80004224:	0014f493          	andi	s1,s1,1
    80004228:	06952e23          	sw	s1,124(a0)
    8000422c:	fc5ff06f          	j	800041f0 <push_on+0x34>

0000000080004230 <pop_on>:
    80004230:	ff010113          	addi	sp,sp,-16
    80004234:	00813023          	sd	s0,0(sp)
    80004238:	00113423          	sd	ra,8(sp)
    8000423c:	01010413          	addi	s0,sp,16
    80004240:	ffffe097          	auipc	ra,0xffffe
    80004244:	5bc080e7          	jalr	1468(ra) # 800027fc <mycpu>
    80004248:	100027f3          	csrr	a5,sstatus
    8000424c:	0027f793          	andi	a5,a5,2
    80004250:	04078463          	beqz	a5,80004298 <pop_on+0x68>
    80004254:	07852783          	lw	a5,120(a0)
    80004258:	02f05863          	blez	a5,80004288 <pop_on+0x58>
    8000425c:	fff7879b          	addiw	a5,a5,-1
    80004260:	06f52c23          	sw	a5,120(a0)
    80004264:	07853783          	ld	a5,120(a0)
    80004268:	00079863          	bnez	a5,80004278 <pop_on+0x48>
    8000426c:	100027f3          	csrr	a5,sstatus
    80004270:	ffd7f793          	andi	a5,a5,-3
    80004274:	10079073          	csrw	sstatus,a5
    80004278:	00813083          	ld	ra,8(sp)
    8000427c:	00013403          	ld	s0,0(sp)
    80004280:	01010113          	addi	sp,sp,16
    80004284:	00008067          	ret
    80004288:	00001517          	auipc	a0,0x1
    8000428c:	03050513          	addi	a0,a0,48 # 800052b8 <digits+0x70>
    80004290:	fffff097          	auipc	ra,0xfffff
    80004294:	f2c080e7          	jalr	-212(ra) # 800031bc <panic>
    80004298:	00001517          	auipc	a0,0x1
    8000429c:	00050513          	mv	a0,a0
    800042a0:	fffff097          	auipc	ra,0xfffff
    800042a4:	f1c080e7          	jalr	-228(ra) # 800031bc <panic>

00000000800042a8 <__memset>:
    800042a8:	ff010113          	addi	sp,sp,-16
    800042ac:	00813423          	sd	s0,8(sp)
    800042b0:	01010413          	addi	s0,sp,16
    800042b4:	1a060e63          	beqz	a2,80004470 <__memset+0x1c8>
    800042b8:	40a007b3          	neg	a5,a0
    800042bc:	0077f793          	andi	a5,a5,7
    800042c0:	00778693          	addi	a3,a5,7
    800042c4:	00b00813          	li	a6,11
    800042c8:	0ff5f593          	andi	a1,a1,255
    800042cc:	fff6071b          	addiw	a4,a2,-1
    800042d0:	1b06e663          	bltu	a3,a6,8000447c <__memset+0x1d4>
    800042d4:	1cd76463          	bltu	a4,a3,8000449c <__memset+0x1f4>
    800042d8:	1a078e63          	beqz	a5,80004494 <__memset+0x1ec>
    800042dc:	00b50023          	sb	a1,0(a0) # 80005298 <digits+0x50>
    800042e0:	00100713          	li	a4,1
    800042e4:	1ae78463          	beq	a5,a4,8000448c <__memset+0x1e4>
    800042e8:	00b500a3          	sb	a1,1(a0)
    800042ec:	00200713          	li	a4,2
    800042f0:	1ae78a63          	beq	a5,a4,800044a4 <__memset+0x1fc>
    800042f4:	00b50123          	sb	a1,2(a0)
    800042f8:	00300713          	li	a4,3
    800042fc:	18e78463          	beq	a5,a4,80004484 <__memset+0x1dc>
    80004300:	00b501a3          	sb	a1,3(a0)
    80004304:	00400713          	li	a4,4
    80004308:	1ae78263          	beq	a5,a4,800044ac <__memset+0x204>
    8000430c:	00b50223          	sb	a1,4(a0)
    80004310:	00500713          	li	a4,5
    80004314:	1ae78063          	beq	a5,a4,800044b4 <__memset+0x20c>
    80004318:	00b502a3          	sb	a1,5(a0)
    8000431c:	00700713          	li	a4,7
    80004320:	18e79e63          	bne	a5,a4,800044bc <__memset+0x214>
    80004324:	00b50323          	sb	a1,6(a0)
    80004328:	00700e93          	li	t4,7
    8000432c:	00859713          	slli	a4,a1,0x8
    80004330:	00e5e733          	or	a4,a1,a4
    80004334:	01059e13          	slli	t3,a1,0x10
    80004338:	01c76e33          	or	t3,a4,t3
    8000433c:	01859313          	slli	t1,a1,0x18
    80004340:	006e6333          	or	t1,t3,t1
    80004344:	02059893          	slli	a7,a1,0x20
    80004348:	40f60e3b          	subw	t3,a2,a5
    8000434c:	011368b3          	or	a7,t1,a7
    80004350:	02859813          	slli	a6,a1,0x28
    80004354:	0108e833          	or	a6,a7,a6
    80004358:	03059693          	slli	a3,a1,0x30
    8000435c:	003e589b          	srliw	a7,t3,0x3
    80004360:	00d866b3          	or	a3,a6,a3
    80004364:	03859713          	slli	a4,a1,0x38
    80004368:	00389813          	slli	a6,a7,0x3
    8000436c:	00f507b3          	add	a5,a0,a5
    80004370:	00e6e733          	or	a4,a3,a4
    80004374:	000e089b          	sext.w	a7,t3
    80004378:	00f806b3          	add	a3,a6,a5
    8000437c:	00e7b023          	sd	a4,0(a5)
    80004380:	00878793          	addi	a5,a5,8
    80004384:	fed79ce3          	bne	a5,a3,8000437c <__memset+0xd4>
    80004388:	ff8e7793          	andi	a5,t3,-8
    8000438c:	0007871b          	sext.w	a4,a5
    80004390:	01d787bb          	addw	a5,a5,t4
    80004394:	0ce88e63          	beq	a7,a4,80004470 <__memset+0x1c8>
    80004398:	00f50733          	add	a4,a0,a5
    8000439c:	00b70023          	sb	a1,0(a4)
    800043a0:	0017871b          	addiw	a4,a5,1
    800043a4:	0cc77663          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    800043a8:	00e50733          	add	a4,a0,a4
    800043ac:	00b70023          	sb	a1,0(a4)
    800043b0:	0027871b          	addiw	a4,a5,2
    800043b4:	0ac77e63          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    800043b8:	00e50733          	add	a4,a0,a4
    800043bc:	00b70023          	sb	a1,0(a4)
    800043c0:	0037871b          	addiw	a4,a5,3
    800043c4:	0ac77663          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    800043c8:	00e50733          	add	a4,a0,a4
    800043cc:	00b70023          	sb	a1,0(a4)
    800043d0:	0047871b          	addiw	a4,a5,4
    800043d4:	08c77e63          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    800043d8:	00e50733          	add	a4,a0,a4
    800043dc:	00b70023          	sb	a1,0(a4)
    800043e0:	0057871b          	addiw	a4,a5,5
    800043e4:	08c77663          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    800043e8:	00e50733          	add	a4,a0,a4
    800043ec:	00b70023          	sb	a1,0(a4)
    800043f0:	0067871b          	addiw	a4,a5,6
    800043f4:	06c77e63          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    800043f8:	00e50733          	add	a4,a0,a4
    800043fc:	00b70023          	sb	a1,0(a4)
    80004400:	0077871b          	addiw	a4,a5,7
    80004404:	06c77663          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    80004408:	00e50733          	add	a4,a0,a4
    8000440c:	00b70023          	sb	a1,0(a4)
    80004410:	0087871b          	addiw	a4,a5,8
    80004414:	04c77e63          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    80004418:	00e50733          	add	a4,a0,a4
    8000441c:	00b70023          	sb	a1,0(a4)
    80004420:	0097871b          	addiw	a4,a5,9
    80004424:	04c77663          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    80004428:	00e50733          	add	a4,a0,a4
    8000442c:	00b70023          	sb	a1,0(a4)
    80004430:	00a7871b          	addiw	a4,a5,10
    80004434:	02c77e63          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    80004438:	00e50733          	add	a4,a0,a4
    8000443c:	00b70023          	sb	a1,0(a4)
    80004440:	00b7871b          	addiw	a4,a5,11
    80004444:	02c77663          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    80004448:	00e50733          	add	a4,a0,a4
    8000444c:	00b70023          	sb	a1,0(a4)
    80004450:	00c7871b          	addiw	a4,a5,12
    80004454:	00c77e63          	bgeu	a4,a2,80004470 <__memset+0x1c8>
    80004458:	00e50733          	add	a4,a0,a4
    8000445c:	00b70023          	sb	a1,0(a4)
    80004460:	00d7879b          	addiw	a5,a5,13
    80004464:	00c7f663          	bgeu	a5,a2,80004470 <__memset+0x1c8>
    80004468:	00f507b3          	add	a5,a0,a5
    8000446c:	00b78023          	sb	a1,0(a5)
    80004470:	00813403          	ld	s0,8(sp)
    80004474:	01010113          	addi	sp,sp,16
    80004478:	00008067          	ret
    8000447c:	00b00693          	li	a3,11
    80004480:	e55ff06f          	j	800042d4 <__memset+0x2c>
    80004484:	00300e93          	li	t4,3
    80004488:	ea5ff06f          	j	8000432c <__memset+0x84>
    8000448c:	00100e93          	li	t4,1
    80004490:	e9dff06f          	j	8000432c <__memset+0x84>
    80004494:	00000e93          	li	t4,0
    80004498:	e95ff06f          	j	8000432c <__memset+0x84>
    8000449c:	00000793          	li	a5,0
    800044a0:	ef9ff06f          	j	80004398 <__memset+0xf0>
    800044a4:	00200e93          	li	t4,2
    800044a8:	e85ff06f          	j	8000432c <__memset+0x84>
    800044ac:	00400e93          	li	t4,4
    800044b0:	e7dff06f          	j	8000432c <__memset+0x84>
    800044b4:	00500e93          	li	t4,5
    800044b8:	e75ff06f          	j	8000432c <__memset+0x84>
    800044bc:	00600e93          	li	t4,6
    800044c0:	e6dff06f          	j	8000432c <__memset+0x84>

00000000800044c4 <__memmove>:
    800044c4:	ff010113          	addi	sp,sp,-16
    800044c8:	00813423          	sd	s0,8(sp)
    800044cc:	01010413          	addi	s0,sp,16
    800044d0:	0e060863          	beqz	a2,800045c0 <__memmove+0xfc>
    800044d4:	fff6069b          	addiw	a3,a2,-1
    800044d8:	0006881b          	sext.w	a6,a3
    800044dc:	0ea5e863          	bltu	a1,a0,800045cc <__memmove+0x108>
    800044e0:	00758713          	addi	a4,a1,7
    800044e4:	00a5e7b3          	or	a5,a1,a0
    800044e8:	40a70733          	sub	a4,a4,a0
    800044ec:	0077f793          	andi	a5,a5,7
    800044f0:	00f73713          	sltiu	a4,a4,15
    800044f4:	00174713          	xori	a4,a4,1
    800044f8:	0017b793          	seqz	a5,a5
    800044fc:	00e7f7b3          	and	a5,a5,a4
    80004500:	10078863          	beqz	a5,80004610 <__memmove+0x14c>
    80004504:	00900793          	li	a5,9
    80004508:	1107f463          	bgeu	a5,a6,80004610 <__memmove+0x14c>
    8000450c:	0036581b          	srliw	a6,a2,0x3
    80004510:	fff8081b          	addiw	a6,a6,-1
    80004514:	02081813          	slli	a6,a6,0x20
    80004518:	01d85893          	srli	a7,a6,0x1d
    8000451c:	00858813          	addi	a6,a1,8
    80004520:	00058793          	mv	a5,a1
    80004524:	00050713          	mv	a4,a0
    80004528:	01088833          	add	a6,a7,a6
    8000452c:	0007b883          	ld	a7,0(a5)
    80004530:	00878793          	addi	a5,a5,8
    80004534:	00870713          	addi	a4,a4,8
    80004538:	ff173c23          	sd	a7,-8(a4)
    8000453c:	ff0798e3          	bne	a5,a6,8000452c <__memmove+0x68>
    80004540:	ff867713          	andi	a4,a2,-8
    80004544:	02071793          	slli	a5,a4,0x20
    80004548:	0207d793          	srli	a5,a5,0x20
    8000454c:	00f585b3          	add	a1,a1,a5
    80004550:	40e686bb          	subw	a3,a3,a4
    80004554:	00f507b3          	add	a5,a0,a5
    80004558:	06e60463          	beq	a2,a4,800045c0 <__memmove+0xfc>
    8000455c:	0005c703          	lbu	a4,0(a1)
    80004560:	00e78023          	sb	a4,0(a5)
    80004564:	04068e63          	beqz	a3,800045c0 <__memmove+0xfc>
    80004568:	0015c603          	lbu	a2,1(a1)
    8000456c:	00100713          	li	a4,1
    80004570:	00c780a3          	sb	a2,1(a5)
    80004574:	04e68663          	beq	a3,a4,800045c0 <__memmove+0xfc>
    80004578:	0025c603          	lbu	a2,2(a1)
    8000457c:	00200713          	li	a4,2
    80004580:	00c78123          	sb	a2,2(a5)
    80004584:	02e68e63          	beq	a3,a4,800045c0 <__memmove+0xfc>
    80004588:	0035c603          	lbu	a2,3(a1)
    8000458c:	00300713          	li	a4,3
    80004590:	00c781a3          	sb	a2,3(a5)
    80004594:	02e68663          	beq	a3,a4,800045c0 <__memmove+0xfc>
    80004598:	0045c603          	lbu	a2,4(a1)
    8000459c:	00400713          	li	a4,4
    800045a0:	00c78223          	sb	a2,4(a5)
    800045a4:	00e68e63          	beq	a3,a4,800045c0 <__memmove+0xfc>
    800045a8:	0055c603          	lbu	a2,5(a1)
    800045ac:	00500713          	li	a4,5
    800045b0:	00c782a3          	sb	a2,5(a5)
    800045b4:	00e68663          	beq	a3,a4,800045c0 <__memmove+0xfc>
    800045b8:	0065c703          	lbu	a4,6(a1)
    800045bc:	00e78323          	sb	a4,6(a5)
    800045c0:	00813403          	ld	s0,8(sp)
    800045c4:	01010113          	addi	sp,sp,16
    800045c8:	00008067          	ret
    800045cc:	02061713          	slli	a4,a2,0x20
    800045d0:	02075713          	srli	a4,a4,0x20
    800045d4:	00e587b3          	add	a5,a1,a4
    800045d8:	f0f574e3          	bgeu	a0,a5,800044e0 <__memmove+0x1c>
    800045dc:	02069613          	slli	a2,a3,0x20
    800045e0:	02065613          	srli	a2,a2,0x20
    800045e4:	fff64613          	not	a2,a2
    800045e8:	00e50733          	add	a4,a0,a4
    800045ec:	00c78633          	add	a2,a5,a2
    800045f0:	fff7c683          	lbu	a3,-1(a5)
    800045f4:	fff78793          	addi	a5,a5,-1
    800045f8:	fff70713          	addi	a4,a4,-1
    800045fc:	00d70023          	sb	a3,0(a4)
    80004600:	fec798e3          	bne	a5,a2,800045f0 <__memmove+0x12c>
    80004604:	00813403          	ld	s0,8(sp)
    80004608:	01010113          	addi	sp,sp,16
    8000460c:	00008067          	ret
    80004610:	02069713          	slli	a4,a3,0x20
    80004614:	02075713          	srli	a4,a4,0x20
    80004618:	00170713          	addi	a4,a4,1
    8000461c:	00e50733          	add	a4,a0,a4
    80004620:	00050793          	mv	a5,a0
    80004624:	0005c683          	lbu	a3,0(a1)
    80004628:	00178793          	addi	a5,a5,1
    8000462c:	00158593          	addi	a1,a1,1
    80004630:	fed78fa3          	sb	a3,-1(a5)
    80004634:	fee798e3          	bne	a5,a4,80004624 <__memmove+0x160>
    80004638:	f89ff06f          	j	800045c0 <__memmove+0xfc>

000000008000463c <__putc>:
    8000463c:	fe010113          	addi	sp,sp,-32
    80004640:	00813823          	sd	s0,16(sp)
    80004644:	00113c23          	sd	ra,24(sp)
    80004648:	02010413          	addi	s0,sp,32
    8000464c:	00050793          	mv	a5,a0
    80004650:	fef40593          	addi	a1,s0,-17
    80004654:	00100613          	li	a2,1
    80004658:	00000513          	li	a0,0
    8000465c:	fef407a3          	sb	a5,-17(s0)
    80004660:	fffff097          	auipc	ra,0xfffff
    80004664:	b3c080e7          	jalr	-1220(ra) # 8000319c <console_write>
    80004668:	01813083          	ld	ra,24(sp)
    8000466c:	01013403          	ld	s0,16(sp)
    80004670:	02010113          	addi	sp,sp,32
    80004674:	00008067          	ret

0000000080004678 <__getc>:
    80004678:	fe010113          	addi	sp,sp,-32
    8000467c:	00813823          	sd	s0,16(sp)
    80004680:	00113c23          	sd	ra,24(sp)
    80004684:	02010413          	addi	s0,sp,32
    80004688:	fe840593          	addi	a1,s0,-24
    8000468c:	00100613          	li	a2,1
    80004690:	00000513          	li	a0,0
    80004694:	fffff097          	auipc	ra,0xfffff
    80004698:	ae8080e7          	jalr	-1304(ra) # 8000317c <console_read>
    8000469c:	fe844503          	lbu	a0,-24(s0)
    800046a0:	01813083          	ld	ra,24(sp)
    800046a4:	01013403          	ld	s0,16(sp)
    800046a8:	02010113          	addi	sp,sp,32
    800046ac:	00008067          	ret

00000000800046b0 <console_handler>:
    800046b0:	fe010113          	addi	sp,sp,-32
    800046b4:	00813823          	sd	s0,16(sp)
    800046b8:	00113c23          	sd	ra,24(sp)
    800046bc:	00913423          	sd	s1,8(sp)
    800046c0:	02010413          	addi	s0,sp,32
    800046c4:	14202773          	csrr	a4,scause
    800046c8:	100027f3          	csrr	a5,sstatus
    800046cc:	0027f793          	andi	a5,a5,2
    800046d0:	06079e63          	bnez	a5,8000474c <console_handler+0x9c>
    800046d4:	00074c63          	bltz	a4,800046ec <console_handler+0x3c>
    800046d8:	01813083          	ld	ra,24(sp)
    800046dc:	01013403          	ld	s0,16(sp)
    800046e0:	00813483          	ld	s1,8(sp)
    800046e4:	02010113          	addi	sp,sp,32
    800046e8:	00008067          	ret
    800046ec:	0ff77713          	andi	a4,a4,255
    800046f0:	00900793          	li	a5,9
    800046f4:	fef712e3          	bne	a4,a5,800046d8 <console_handler+0x28>
    800046f8:	ffffe097          	auipc	ra,0xffffe
    800046fc:	6dc080e7          	jalr	1756(ra) # 80002dd4 <plic_claim>
    80004700:	00a00793          	li	a5,10
    80004704:	00050493          	mv	s1,a0
    80004708:	02f50c63          	beq	a0,a5,80004740 <console_handler+0x90>
    8000470c:	fc0506e3          	beqz	a0,800046d8 <console_handler+0x28>
    80004710:	00050593          	mv	a1,a0
    80004714:	00001517          	auipc	a0,0x1
    80004718:	aac50513          	addi	a0,a0,-1364 # 800051c0 <CONSOLE_STATUS+0x1b0>
    8000471c:	fffff097          	auipc	ra,0xfffff
    80004720:	afc080e7          	jalr	-1284(ra) # 80003218 <__printf>
    80004724:	01013403          	ld	s0,16(sp)
    80004728:	01813083          	ld	ra,24(sp)
    8000472c:	00048513          	mv	a0,s1
    80004730:	00813483          	ld	s1,8(sp)
    80004734:	02010113          	addi	sp,sp,32
    80004738:	ffffe317          	auipc	t1,0xffffe
    8000473c:	6d430067          	jr	1748(t1) # 80002e0c <plic_complete>
    80004740:	fffff097          	auipc	ra,0xfffff
    80004744:	3e0080e7          	jalr	992(ra) # 80003b20 <uartintr>
    80004748:	fddff06f          	j	80004724 <console_handler+0x74>
    8000474c:	00001517          	auipc	a0,0x1
    80004750:	b7450513          	addi	a0,a0,-1164 # 800052c0 <digits+0x78>
    80004754:	fffff097          	auipc	ra,0xfffff
    80004758:	a68080e7          	jalr	-1432(ra) # 800031bc <panic>
	...
