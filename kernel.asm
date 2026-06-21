
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00006117          	auipc	sp,0x6
    80000004:	aa813103          	ld	sp,-1368(sp) # 80005aa8 <_GLOBAL_OFFSET_TABLE_+0x10>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	5b0020ef          	jal	ra,800025cc <start>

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
    80001094:	230010ef          	jal	ra,800022c4 <set_sp>

    call trap_dispatch
    80001098:	258010ef          	jal	ra,800022f0 <trap_dispatch>

    #uzmi sp iz trenutne niti za slucaj da se promenila
    call get_sp
    8000109c:	1e8010ef          	jal	ra,80002284 <get_sp>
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
    return (void*)syscall(0x1, MemoryAllocator::blockify(size));
    80001158:	00000097          	auipc	ra,0x0
    8000115c:	740080e7          	jalr	1856(ra) # 80001898 <_ZN15MemoryAllocator8blockifyEm>
    80001160:	00050593          	mv	a1,a0
    80001164:	00000893          	li	a7,0
    80001168:	00000813          	li	a6,0
    8000116c:	00000793          	li	a5,0
    80001170:	00000713          	li	a4,0
    80001174:	00000693          	li	a3,0
    80001178:	00000613          	li	a2,0
    8000117c:	00100513          	li	a0,1
    80001180:	00000097          	auipc	ra,0x0
    80001184:	fac080e7          	jalr	-84(ra) # 8000112c <syscall>
}
    80001188:	00813083          	ld	ra,8(sp)
    8000118c:	00013403          	ld	s0,0(sp)
    80001190:	01010113          	addi	sp,sp,16
    80001194:	00008067          	ret

0000000080001198 <mem_free>:

int mem_free(void* start) {
    80001198:	ff010113          	addi	sp,sp,-16
    8000119c:	00113423          	sd	ra,8(sp)
    800011a0:	00813023          	sd	s0,0(sp)
    800011a4:	01010413          	addi	s0,sp,16
    800011a8:	00050593          	mv	a1,a0
    return (int)syscall(0x2, (uint64)start);
    800011ac:	00000893          	li	a7,0
    800011b0:	00000813          	li	a6,0
    800011b4:	00000793          	li	a5,0
    800011b8:	00000713          	li	a4,0
    800011bc:	00000693          	li	a3,0
    800011c0:	00000613          	li	a2,0
    800011c4:	00200513          	li	a0,2
    800011c8:	00000097          	auipc	ra,0x0
    800011cc:	f64080e7          	jalr	-156(ra) # 8000112c <syscall>
}
    800011d0:	0005051b          	sext.w	a0,a0
    800011d4:	00813083          	ld	ra,8(sp)
    800011d8:	00013403          	ld	s0,0(sp)
    800011dc:	01010113          	addi	sp,sp,16
    800011e0:	00008067          	ret

00000000800011e4 <thread_create>:

int thread_create(thread_t *handle, void (*start_routine)(void *), void *arg) {
    800011e4:	ff010113          	addi	sp,sp,-16
    800011e8:	00113423          	sd	ra,8(sp)
    800011ec:	00813023          	sd	s0,0(sp)
    800011f0:	01010413          	addi	s0,sp,16
    800011f4:	00060693          	mv	a3,a2
    return (int)syscall(0x11, (uint64)handle, (uint64)start_routine, (uint64)arg);
    800011f8:	00000893          	li	a7,0
    800011fc:	00000813          	li	a6,0
    80001200:	00000793          	li	a5,0
    80001204:	00000713          	li	a4,0
    80001208:	00058613          	mv	a2,a1
    8000120c:	00050593          	mv	a1,a0
    80001210:	01100513          	li	a0,17
    80001214:	00000097          	auipc	ra,0x0
    80001218:	f18080e7          	jalr	-232(ra) # 8000112c <syscall>
}
    8000121c:	0005051b          	sext.w	a0,a0
    80001220:	00813083          	ld	ra,8(sp)
    80001224:	00013403          	ld	s0,0(sp)
    80001228:	01010113          	addi	sp,sp,16
    8000122c:	00008067          	ret

0000000080001230 <thread_exit>:

int thread_exit() {
    80001230:	ff010113          	addi	sp,sp,-16
    80001234:	00113423          	sd	ra,8(sp)
    80001238:	00813023          	sd	s0,0(sp)
    8000123c:	01010413          	addi	s0,sp,16
    return (int)syscall(0x12);
    80001240:	00000893          	li	a7,0
    80001244:	00000813          	li	a6,0
    80001248:	00000793          	li	a5,0
    8000124c:	00000713          	li	a4,0
    80001250:	00000693          	li	a3,0
    80001254:	00000613          	li	a2,0
    80001258:	00000593          	li	a1,0
    8000125c:	01200513          	li	a0,18
    80001260:	00000097          	auipc	ra,0x0
    80001264:	ecc080e7          	jalr	-308(ra) # 8000112c <syscall>
}
    80001268:	0005051b          	sext.w	a0,a0
    8000126c:	00813083          	ld	ra,8(sp)
    80001270:	00013403          	ld	s0,0(sp)
    80001274:	01010113          	addi	sp,sp,16
    80001278:	00008067          	ret

000000008000127c <thread_dispatch>:

void thread_dispatch() {
    8000127c:	ff010113          	addi	sp,sp,-16
    80001280:	00113423          	sd	ra,8(sp)
    80001284:	00813023          	sd	s0,0(sp)
    80001288:	01010413          	addi	s0,sp,16
    syscall(0x13);
    8000128c:	00000893          	li	a7,0
    80001290:	00000813          	li	a6,0
    80001294:	00000793          	li	a5,0
    80001298:	00000713          	li	a4,0
    8000129c:	00000693          	li	a3,0
    800012a0:	00000613          	li	a2,0
    800012a4:	00000593          	li	a1,0
    800012a8:	01300513          	li	a0,19
    800012ac:	00000097          	auipc	ra,0x0
    800012b0:	e80080e7          	jalr	-384(ra) # 8000112c <syscall>
}
    800012b4:	00813083          	ld	ra,8(sp)
    800012b8:	00013403          	ld	s0,0(sp)
    800012bc:	01010113          	addi	sp,sp,16
    800012c0:	00008067          	ret

00000000800012c4 <sem_open>:

int sem_open(sem_t *handle, unsigned init) {
    800012c4:	ff010113          	addi	sp,sp,-16
    800012c8:	00113423          	sd	ra,8(sp)
    800012cc:	00813023          	sd	s0,0(sp)
    800012d0:	01010413          	addi	s0,sp,16
    return (int)syscall(0x21, (uint64)handle, (uint64)init);
    800012d4:	00000893          	li	a7,0
    800012d8:	00000813          	li	a6,0
    800012dc:	00000793          	li	a5,0
    800012e0:	00000713          	li	a4,0
    800012e4:	00000693          	li	a3,0
    800012e8:	02059613          	slli	a2,a1,0x20
    800012ec:	02065613          	srli	a2,a2,0x20
    800012f0:	00050593          	mv	a1,a0
    800012f4:	02100513          	li	a0,33
    800012f8:	00000097          	auipc	ra,0x0
    800012fc:	e34080e7          	jalr	-460(ra) # 8000112c <syscall>
}
    80001300:	0005051b          	sext.w	a0,a0
    80001304:	00813083          	ld	ra,8(sp)
    80001308:	00013403          	ld	s0,0(sp)
    8000130c:	01010113          	addi	sp,sp,16
    80001310:	00008067          	ret

0000000080001314 <sem_close>:

int sem_close(sem_t handle) {
    80001314:	ff010113          	addi	sp,sp,-16
    80001318:	00113423          	sd	ra,8(sp)
    8000131c:	00813023          	sd	s0,0(sp)
    80001320:	01010413          	addi	s0,sp,16
    80001324:	00050593          	mv	a1,a0
    return (int)syscall(0x22, (uint64)handle);
    80001328:	00000893          	li	a7,0
    8000132c:	00000813          	li	a6,0
    80001330:	00000793          	li	a5,0
    80001334:	00000713          	li	a4,0
    80001338:	00000693          	li	a3,0
    8000133c:	00000613          	li	a2,0
    80001340:	02200513          	li	a0,34
    80001344:	00000097          	auipc	ra,0x0
    80001348:	de8080e7          	jalr	-536(ra) # 8000112c <syscall>
}
    8000134c:	0005051b          	sext.w	a0,a0
    80001350:	00813083          	ld	ra,8(sp)
    80001354:	00013403          	ld	s0,0(sp)
    80001358:	01010113          	addi	sp,sp,16
    8000135c:	00008067          	ret

0000000080001360 <sem_wait>:

int sem_wait(sem_t id) {
    80001360:	ff010113          	addi	sp,sp,-16
    80001364:	00113423          	sd	ra,8(sp)
    80001368:	00813023          	sd	s0,0(sp)
    8000136c:	01010413          	addi	s0,sp,16
    80001370:	00050593          	mv	a1,a0
    return (int)syscall(0x23, (uint64)id);
    80001374:	00000893          	li	a7,0
    80001378:	00000813          	li	a6,0
    8000137c:	00000793          	li	a5,0
    80001380:	00000713          	li	a4,0
    80001384:	00000693          	li	a3,0
    80001388:	00000613          	li	a2,0
    8000138c:	02300513          	li	a0,35
    80001390:	00000097          	auipc	ra,0x0
    80001394:	d9c080e7          	jalr	-612(ra) # 8000112c <syscall>
}
    80001398:	0005051b          	sext.w	a0,a0
    8000139c:	00813083          	ld	ra,8(sp)
    800013a0:	00013403          	ld	s0,0(sp)
    800013a4:	01010113          	addi	sp,sp,16
    800013a8:	00008067          	ret

00000000800013ac <sem_signal>:

int sem_signal(sem_t id) {
    800013ac:	ff010113          	addi	sp,sp,-16
    800013b0:	00113423          	sd	ra,8(sp)
    800013b4:	00813023          	sd	s0,0(sp)
    800013b8:	01010413          	addi	s0,sp,16
    800013bc:	00050593          	mv	a1,a0
    return (int)syscall(0x24, (uint64)id);
    800013c0:	00000893          	li	a7,0
    800013c4:	00000813          	li	a6,0
    800013c8:	00000793          	li	a5,0
    800013cc:	00000713          	li	a4,0
    800013d0:	00000693          	li	a3,0
    800013d4:	00000613          	li	a2,0
    800013d8:	02400513          	li	a0,36
    800013dc:	00000097          	auipc	ra,0x0
    800013e0:	d50080e7          	jalr	-688(ra) # 8000112c <syscall>
}
    800013e4:	0005051b          	sext.w	a0,a0
    800013e8:	00813083          	ld	ra,8(sp)
    800013ec:	00013403          	ld	s0,0(sp)
    800013f0:	01010113          	addi	sp,sp,16
    800013f4:	00008067          	ret

00000000800013f8 <sem_wait_n>:

int sem_wait_n(sem_t id, unsigned n) {
    800013f8:	ff010113          	addi	sp,sp,-16
    800013fc:	00113423          	sd	ra,8(sp)
    80001400:	00813023          	sd	s0,0(sp)
    80001404:	01010413          	addi	s0,sp,16
    return (int)syscall(0x25, (uint64)id, (uint64)n);
    80001408:	00000893          	li	a7,0
    8000140c:	00000813          	li	a6,0
    80001410:	00000793          	li	a5,0
    80001414:	00000713          	li	a4,0
    80001418:	00000693          	li	a3,0
    8000141c:	02059613          	slli	a2,a1,0x20
    80001420:	02065613          	srli	a2,a2,0x20
    80001424:	00050593          	mv	a1,a0
    80001428:	02500513          	li	a0,37
    8000142c:	00000097          	auipc	ra,0x0
    80001430:	d00080e7          	jalr	-768(ra) # 8000112c <syscall>
}
    80001434:	0005051b          	sext.w	a0,a0
    80001438:	00813083          	ld	ra,8(sp)
    8000143c:	00013403          	ld	s0,0(sp)
    80001440:	01010113          	addi	sp,sp,16
    80001444:	00008067          	ret

0000000080001448 <sem_signal_n>:

int sem_signal_n(sem_t id, unsigned n) {
    80001448:	ff010113          	addi	sp,sp,-16
    8000144c:	00113423          	sd	ra,8(sp)
    80001450:	00813023          	sd	s0,0(sp)
    80001454:	01010413          	addi	s0,sp,16
    return (int)syscall(0x26, (uint64)id, (uint64)n);
    80001458:	00000893          	li	a7,0
    8000145c:	00000813          	li	a6,0
    80001460:	00000793          	li	a5,0
    80001464:	00000713          	li	a4,0
    80001468:	00000693          	li	a3,0
    8000146c:	02059613          	slli	a2,a1,0x20
    80001470:	02065613          	srli	a2,a2,0x20
    80001474:	00050593          	mv	a1,a0
    80001478:	02600513          	li	a0,38
    8000147c:	00000097          	auipc	ra,0x0
    80001480:	cb0080e7          	jalr	-848(ra) # 8000112c <syscall>
}
    80001484:	0005051b          	sext.w	a0,a0
    80001488:	00813083          	ld	ra,8(sp)
    8000148c:	00013403          	ld	s0,0(sp)
    80001490:	01010113          	addi	sp,sp,16
    80001494:	00008067          	ret

0000000080001498 <time_sleep>:

int time_sleep(time_t time) {
    80001498:	ff010113          	addi	sp,sp,-16
    8000149c:	00113423          	sd	ra,8(sp)
    800014a0:	00813023          	sd	s0,0(sp)
    800014a4:	01010413          	addi	s0,sp,16
    800014a8:	00050593          	mv	a1,a0
    return (int)syscall(0x31, time);
    800014ac:	00000893          	li	a7,0
    800014b0:	00000813          	li	a6,0
    800014b4:	00000793          	li	a5,0
    800014b8:	00000713          	li	a4,0
    800014bc:	00000693          	li	a3,0
    800014c0:	00000613          	li	a2,0
    800014c4:	03100513          	li	a0,49
    800014c8:	00000097          	auipc	ra,0x0
    800014cc:	c64080e7          	jalr	-924(ra) # 8000112c <syscall>
}
    800014d0:	0005051b          	sext.w	a0,a0
    800014d4:	00813083          	ld	ra,8(sp)
    800014d8:	00013403          	ld	s0,0(sp)
    800014dc:	01010113          	addi	sp,sp,16
    800014e0:	00008067          	ret

00000000800014e4 <_ZN7KThread7wrapperEPS_>:

        Scheduler::put(t);
    }
}

void KThread::wrapper(KThread* t) {
    800014e4:	ff010113          	addi	sp,sp,-16
    800014e8:	00113423          	sd	ra,8(sp)
    800014ec:	00813023          	sd	s0,0(sp)
    800014f0:	01010413          	addi	s0,sp,16
    t->startRoutine(t->arg);
    800014f4:	01053783          	ld	a5,16(a0) # 1010 <_entry-0x7fffeff0>
    800014f8:	01853503          	ld	a0,24(a0)
    800014fc:	000780e7          	jalr	a5
    thread_exit();
    80001500:	00000097          	auipc	ra,0x0
    80001504:	d30080e7          	jalr	-720(ra) # 80001230 <thread_exit>
}
    80001508:	00813083          	ld	ra,8(sp)
    8000150c:	00013403          	ld	s0,0(sp)
    80001510:	01010113          	addi	sp,sp,16
    80001514:	00008067          	ret

0000000080001518 <_ZN7KThread5sleepEm>:
    if (time == 0) return -1;
    80001518:	0a050463          	beqz	a0,800015c0 <_ZN7KThread5sleepEm+0xa8>
int KThread::sleep(time_t time) {
    8000151c:	ff010113          	addi	sp,sp,-16
    80001520:	00113423          	sd	ra,8(sp)
    80001524:	00813023          	sd	s0,0(sp)
    80001528:	01010413          	addi	s0,sp,16
    KThread* tek = sleepingHead;
    8000152c:	00004797          	auipc	a5,0x4
    80001530:	5f47b783          	ld	a5,1524(a5) # 80005b20 <_ZN7KThread12sleepingHeadE>
    KThread* ptek = nullptr;
    80001534:	00000693          	li	a3,0
    while (tek && tek->sleepTime < time) {
    80001538:	00078e63          	beqz	a5,80001554 <_ZN7KThread5sleepEm+0x3c>
    8000153c:	0387e703          	lwu	a4,56(a5)
    80001540:	00a77a63          	bgeu	a4,a0,80001554 <_ZN7KThread5sleepEm+0x3c>
        time -= tek->sleepTime;
    80001544:	40e50533          	sub	a0,a0,a4
        ptek = tek;
    80001548:	00078693          	mv	a3,a5
        tek = tek->nextSleeping;
    8000154c:	0307b783          	ld	a5,48(a5)
    while (tek && tek->sleepTime < time) {
    80001550:	fe9ff06f          	j	80001538 <_ZN7KThread5sleepEm+0x20>
    if (!ptek) sleepingHead = running;
    80001554:	04068c63          	beqz	a3,800015ac <_ZN7KThread5sleepEm+0x94>
    else ptek->nextSleeping = running;
    80001558:	00004717          	auipc	a4,0x4
    8000155c:	5d073703          	ld	a4,1488(a4) # 80005b28 <_ZN7KThread7runningE>
    80001560:	02e6b823          	sd	a4,48(a3)
    running->nextSleeping = tek;
    80001564:	00004717          	auipc	a4,0x4
    80001568:	5c473703          	ld	a4,1476(a4) # 80005b28 <_ZN7KThread7runningE>
    8000156c:	02f73823          	sd	a5,48(a4)
    running->sleepTime = time;
    80001570:	0005051b          	sext.w	a0,a0
    80001574:	02a72c23          	sw	a0,56(a4)
    if (tek) tek->sleepTime -= time;
    80001578:	00078863          	beqz	a5,80001588 <_ZN7KThread5sleepEm+0x70>
    8000157c:	0387a703          	lw	a4,56(a5)
    80001580:	40a7053b          	subw	a0,a4,a0
    80001584:	02a7ac23          	sw	a0,56(a5)
    running = nullptr;
    80001588:	00004797          	auipc	a5,0x4
    8000158c:	5a07b023          	sd	zero,1440(a5) # 80005b28 <_ZN7KThread7runningE>
    Scheduler::yield();
    80001590:	00000097          	auipc	ra,0x0
    80001594:	29c080e7          	jalr	668(ra) # 8000182c <_ZN9Scheduler5yieldEv>
    return 0;
    80001598:	00000513          	li	a0,0
}
    8000159c:	00813083          	ld	ra,8(sp)
    800015a0:	00013403          	ld	s0,0(sp)
    800015a4:	01010113          	addi	sp,sp,16
    800015a8:	00008067          	ret
    if (!ptek) sleepingHead = running;
    800015ac:	00004717          	auipc	a4,0x4
    800015b0:	57470713          	addi	a4,a4,1396 # 80005b20 <_ZN7KThread12sleepingHeadE>
    800015b4:	00873683          	ld	a3,8(a4)
    800015b8:	00d73023          	sd	a3,0(a4)
    800015bc:	fa9ff06f          	j	80001564 <_ZN7KThread5sleepEm+0x4c>
    if (time == 0) return -1;
    800015c0:	fff00513          	li	a0,-1
}
    800015c4:	00008067          	ret

00000000800015c8 <_ZN7KThread7tryWakeEv>:
    if (!sleepingHead) return;
    800015c8:	00004797          	auipc	a5,0x4
    800015cc:	5587b783          	ld	a5,1368(a5) # 80005b20 <_ZN7KThread12sleepingHeadE>
    800015d0:	06078a63          	beqz	a5,80001644 <_ZN7KThread7tryWakeEv+0x7c>
    sleepingHead->sleepTime--;
    800015d4:	0387a703          	lw	a4,56(a5)
    800015d8:	fff7071b          	addiw	a4,a4,-1
    800015dc:	02e7ac23          	sw	a4,56(a5)
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    800015e0:	00004517          	auipc	a0,0x4
    800015e4:	54053503          	ld	a0,1344(a0) # 80005b20 <_ZN7KThread12sleepingHeadE>
    800015e8:	04050e63          	beqz	a0,80001644 <_ZN7KThread7tryWakeEv+0x7c>
    800015ec:	03852783          	lw	a5,56(a0)
    800015f0:	04079a63          	bnez	a5,80001644 <_ZN7KThread7tryWakeEv+0x7c>
void KThread::tryWake() {
    800015f4:	ff010113          	addi	sp,sp,-16
    800015f8:	00113423          	sd	ra,8(sp)
    800015fc:	00813023          	sd	s0,0(sp)
    80001600:	01010413          	addi	s0,sp,16
    80001604:	00c0006f          	j	80001610 <_ZN7KThread7tryWakeEv+0x48>
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001608:	03852783          	lw	a5,56(a0)
    8000160c:	02079463          	bnez	a5,80001634 <_ZN7KThread7tryWakeEv+0x6c>
        sleepingHead = sleepingHead->nextSleeping;
    80001610:	03053783          	ld	a5,48(a0)
    80001614:	00004717          	auipc	a4,0x4
    80001618:	50f73623          	sd	a5,1292(a4) # 80005b20 <_ZN7KThread12sleepingHeadE>
        t->nextSleeping = nullptr;
    8000161c:	02053823          	sd	zero,48(a0)
        Scheduler::put(t);
    80001620:	00000097          	auipc	ra,0x0
    80001624:	188080e7          	jalr	392(ra) # 800017a8 <_ZN9Scheduler3putEP7KThread>
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001628:	00004517          	auipc	a0,0x4
    8000162c:	4f853503          	ld	a0,1272(a0) # 80005b20 <_ZN7KThread12sleepingHeadE>
    80001630:	fc051ce3          	bnez	a0,80001608 <_ZN7KThread7tryWakeEv+0x40>
}
    80001634:	00813083          	ld	ra,8(sp)
    80001638:	00013403          	ld	s0,0(sp)
    8000163c:	01010113          	addi	sp,sp,16
    80001640:	00008067          	ret
    80001644:	00008067          	ret

0000000080001648 <_ZN7KThread10threadExitEv>:

int KThread::threadExit() {
    80001648:	fe010113          	addi	sp,sp,-32
    8000164c:	00113c23          	sd	ra,24(sp)
    80001650:	00813823          	sd	s0,16(sp)
    80001654:	00913423          	sd	s1,8(sp)
    80001658:	02010413          	addi	s0,sp,32
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    8000165c:	00004797          	auipc	a5,0x4
    80001660:	4cc7b783          	ld	a5,1228(a5) # 80005b28 <_ZN7KThread7runningE>
    80001664:	0087b503          	ld	a0,8(a5)
    80001668:	00000097          	auipc	ra,0x0
    8000166c:	444080e7          	jalr	1092(ra) # 80001aac <_ZN15MemoryAllocator7memFreeEPv>
    80001670:	04051263          	bnez	a0,800016b4 <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001674:	00004517          	auipc	a0,0x4
    80001678:	4b453503          	ld	a0,1204(a0) # 80005b28 <_ZN7KThread7runningE>
    8000167c:	00000097          	auipc	ra,0x0
    80001680:	430080e7          	jalr	1072(ra) # 80001aac <_ZN15MemoryAllocator7memFreeEPv>
    80001684:	00050493          	mv	s1,a0
    80001688:	02051a63          	bnez	a0,800016bc <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    8000168c:	00004797          	auipc	a5,0x4
    80001690:	4807be23          	sd	zero,1180(a5) # 80005b28 <_ZN7KThread7runningE>

    Scheduler::yield();
    80001694:	00000097          	auipc	ra,0x0
    80001698:	198080e7          	jalr	408(ra) # 8000182c <_ZN9Scheduler5yieldEv>
    return 0;
}
    8000169c:	00048513          	mv	a0,s1
    800016a0:	01813083          	ld	ra,24(sp)
    800016a4:	01013403          	ld	s0,16(sp)
    800016a8:	00813483          	ld	s1,8(sp)
    800016ac:	02010113          	addi	sp,sp,32
    800016b0:	00008067          	ret
    if (MemoryAllocator::memFree((void*)running->stackStart) != 0) return -1;
    800016b4:	fff00493          	li	s1,-1
    800016b8:	fe5ff06f          	j	8000169c <_ZN7KThread10threadExitEv+0x54>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    800016bc:	ffe00493          	li	s1,-2
    800016c0:	fddff06f          	j	8000169c <_ZN7KThread10threadExitEv+0x54>

00000000800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>:

int KThread::threadCreate(thread_t *handle, void (*start_routine)(void *), void *arg, void *stack_space) {
    800016c4:	fd010113          	addi	sp,sp,-48
    800016c8:	02113423          	sd	ra,40(sp)
    800016cc:	02813023          	sd	s0,32(sp)
    800016d0:	00913c23          	sd	s1,24(sp)
    800016d4:	01213823          	sd	s2,16(sp)
    800016d8:	01313423          	sd	s3,8(sp)
    800016dc:	01413023          	sd	s4,0(sp)
    800016e0:	03010413          	addi	s0,sp,48
    800016e4:	00050913          	mv	s2,a0
    800016e8:	00058a13          	mv	s4,a1
    800016ec:	00060993          	mv	s3,a2
    800016f0:	00068493          	mv	s1,a3
    (*handle) = (thread_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KThread)));
    800016f4:	04000513          	li	a0,64
    800016f8:	00000097          	auipc	ra,0x0
    800016fc:	1a0080e7          	jalr	416(ra) # 80001898 <_ZN15MemoryAllocator8blockifyEm>
    80001700:	00000097          	auipc	ra,0x0
    80001704:	23c080e7          	jalr	572(ra) # 8000193c <_ZN15MemoryAllocator8memAllocEm>
    80001708:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    8000170c:	08050a63          	beqz	a0,800017a0 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xdc>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    80001710:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - DEFAULT_STACK_SIZE - MEM_BLOCK_SIZE + 16;
    80001714:	fffff7b7          	lui	a5,0xfffff
    80001718:	fd078793          	addi	a5,a5,-48 # ffffffffffffefd0 <end+0xffffffff7fff81f0>
    8000171c:	00f487b3          	add	a5,s1,a5
    80001720:	00f53423          	sd	a5,8(a0)
    t->startRoutine = start_routine;
    80001724:	01453823          	sd	s4,16(a0)
    t->arg = arg;
    80001728:	01353c23          	sd	s3,24(a0)
    t->nextReady = nullptr;
    8000172c:	02053023          	sd	zero,32(a0)
    t->nextBlocked = nullptr;
    80001730:	02053423          	sd	zero,40(a0)
    t->nextSleeping = nullptr;
    80001734:	02053823          	sd	zero,48(a0)
    t->sleepTime = 0;
    80001738:	02052c23          	sw	zero,56(a0)

    uint64 sstatus = (1 << 5);

    // kreiranje novog konteksta
    asm volatile("mv s0, %0" : : "r" (t->sp));
    8000173c:	00048413          	mv	s0,s1
    asm volatile("mv s1, %0" : : "r" (wrapper)); // sepc
    80001740:	00000797          	auipc	a5,0x0
    80001744:	da478793          	addi	a5,a5,-604 # 800014e4 <_ZN7KThread7wrapperEPS_>
    80001748:	00078493          	mv	s1,a5
    asm volatile("mv s2, %0" : : "r"(sstatus));
    8000174c:	02000793          	li	a5,32
    80001750:	00078913          	mv	s2,a5
    asm volatile("mv s3, %0" : : "r" (t));
    80001754:	00050993          	mv	s3,a0
    asm volatile("sd s0, -8(s0)\n"
                 "addi s0, s0, -256\n"
                 "sd s1, 240(s0)\n"
                 "sd s2, 232(s0)\n"
                 "sd s3, 8(s0)");
    80001758:	fe843c23          	sd	s0,-8(s0)
    8000175c:	f0040413          	addi	s0,s0,-256
    80001760:	0e943823          	sd	s1,240(s0)
    80001764:	0f243423          	sd	s2,232(s0)
    80001768:	01343423          	sd	s3,8(s0)
    asm volatile("mv %0, s0" : "=r"(t->sp));
    8000176c:	00040793          	mv	a5,s0
    80001770:	00f53023          	sd	a5,0(a0)

    Scheduler::put(t);
    80001774:	00000097          	auipc	ra,0x0
    80001778:	034080e7          	jalr	52(ra) # 800017a8 <_ZN9Scheduler3putEP7KThread>
    return 0;
    8000177c:	00000513          	li	a0,0
    80001780:	02813083          	ld	ra,40(sp)
    80001784:	02013403          	ld	s0,32(sp)
    80001788:	01813483          	ld	s1,24(sp)
    8000178c:	01013903          	ld	s2,16(sp)
    80001790:	00813983          	ld	s3,8(sp)
    80001794:	00013a03          	ld	s4,0(sp)
    80001798:	03010113          	addi	sp,sp,48
    8000179c:	00008067          	ret
    if (*handle == nullptr) return -1;
    800017a0:	fff00513          	li	a0,-1
    800017a4:	fddff06f          	j	80001780 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xbc>

00000000800017a8 <_ZN9Scheduler3putEP7KThread>:
    KThread::running = get();
    if (!KThread::running) KThread::running = idle;
    KThread::timeLeft = DEFAULT_TIME_SLICE;
}

void Scheduler::put(KThread* t) {
    800017a8:	ff010113          	addi	sp,sp,-16
    800017ac:	00813423          	sd	s0,8(sp)
    800017b0:	01010413          	addi	s0,sp,16
    if (t == nullptr) return;
    800017b4:	02050263          	beqz	a0,800017d8 <_ZN9Scheduler3putEP7KThread+0x30>
    if (readyHead == nullptr) {
    800017b8:	00004797          	auipc	a5,0x4
    800017bc:	3807b783          	ld	a5,896(a5) # 80005b38 <_ZN9Scheduler9readyHeadE>
    800017c0:	02078263          	beqz	a5,800017e4 <_ZN9Scheduler3putEP7KThread+0x3c>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    800017c4:	00004797          	auipc	a5,0x4
    800017c8:	37478793          	addi	a5,a5,884 # 80005b38 <_ZN9Scheduler9readyHeadE>
    800017cc:	0087b703          	ld	a4,8(a5)
    800017d0:	02a73023          	sd	a0,32(a4)
        readyTail = t;
    800017d4:	00a7b423          	sd	a0,8(a5)
    }
}
    800017d8:	00813403          	ld	s0,8(sp)
    800017dc:	01010113          	addi	sp,sp,16
    800017e0:	00008067          	ret
        readyHead = readyTail = t;
    800017e4:	00004797          	auipc	a5,0x4
    800017e8:	35478793          	addi	a5,a5,852 # 80005b38 <_ZN9Scheduler9readyHeadE>
    800017ec:	00a7b423          	sd	a0,8(a5)
    800017f0:	00a7b023          	sd	a0,0(a5)
    800017f4:	fe5ff06f          	j	800017d8 <_ZN9Scheduler3putEP7KThread+0x30>

00000000800017f8 <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    800017f8:	ff010113          	addi	sp,sp,-16
    800017fc:	00813423          	sd	s0,8(sp)
    80001800:	01010413          	addi	s0,sp,16
    if (readyHead == nullptr) return nullptr;
    80001804:	00004517          	auipc	a0,0x4
    80001808:	33453503          	ld	a0,820(a0) # 80005b38 <_ZN9Scheduler9readyHeadE>
    8000180c:	00050a63          	beqz	a0,80001820 <_ZN9Scheduler3getEv+0x28>

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    80001810:	02053783          	ld	a5,32(a0)
    80001814:	00004717          	auipc	a4,0x4
    80001818:	32f73223          	sd	a5,804(a4) # 80005b38 <_ZN9Scheduler9readyHeadE>
    ret->nextReady = nullptr;
    8000181c:	02053023          	sd	zero,32(a0)
    return ret;
}
    80001820:	00813403          	ld	s0,8(sp)
    80001824:	01010113          	addi	sp,sp,16
    80001828:	00008067          	ret

000000008000182c <_ZN9Scheduler5yieldEv>:
void Scheduler::yield() {
    8000182c:	fe010113          	addi	sp,sp,-32
    80001830:	00113c23          	sd	ra,24(sp)
    80001834:	00813823          	sd	s0,16(sp)
    80001838:	00913423          	sd	s1,8(sp)
    8000183c:	02010413          	addi	s0,sp,32
    put(KThread::running);
    80001840:	00004497          	auipc	s1,0x4
    80001844:	2904b483          	ld	s1,656(s1) # 80005ad0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001848:	0004b503          	ld	a0,0(s1)
    8000184c:	00000097          	auipc	ra,0x0
    80001850:	f5c080e7          	jalr	-164(ra) # 800017a8 <_ZN9Scheduler3putEP7KThread>
    KThread::running = get();
    80001854:	00000097          	auipc	ra,0x0
    80001858:	fa4080e7          	jalr	-92(ra) # 800017f8 <_ZN9Scheduler3getEv>
    8000185c:	00a4b023          	sd	a0,0(s1)
    if (!KThread::running) KThread::running = idle;
    80001860:	02050463          	beqz	a0,80001888 <_ZN9Scheduler5yieldEv+0x5c>
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    80001864:	00004797          	auipc	a5,0x4
    80001868:	2647b783          	ld	a5,612(a5) # 80005ac8 <_GLOBAL_OFFSET_TABLE_+0x30>
    8000186c:	00200713          	li	a4,2
    80001870:	00e7b023          	sd	a4,0(a5)
}
    80001874:	01813083          	ld	ra,24(sp)
    80001878:	01013403          	ld	s0,16(sp)
    8000187c:	00813483          	ld	s1,8(sp)
    80001880:	02010113          	addi	sp,sp,32
    80001884:	00008067          	ret
    if (!KThread::running) KThread::running = idle;
    80001888:	00004717          	auipc	a4,0x4
    8000188c:	2c073703          	ld	a4,704(a4) # 80005b48 <_ZN9Scheduler4idleE>
    80001890:	00e4b023          	sd	a4,0(s1)
    80001894:	fd1ff06f          	j	80001864 <_ZN9Scheduler5yieldEv+0x38>

0000000080001898 <_ZN15MemoryAllocator8blockifyEm>:

#include "../../h/kernel/KThread.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    80001898:	ff010113          	addi	sp,sp,-16
    8000189c:	00813423          	sd	s0,8(sp)
    800018a0:	01010413          	addi	s0,sp,16
    return (size + 16 + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE; // 16 bajtova dodatnih za header
    800018a4:	04f50513          	addi	a0,a0,79
}
    800018a8:	00655513          	srli	a0,a0,0x6
    800018ac:	00813403          	ld	s0,8(sp)
    800018b0:	01010113          	addi	sp,sp,16
    800018b4:	00008067          	ret

00000000800018b8 <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
}

void MemoryAllocator::initMemory() {
    800018b8:	ff010113          	addi	sp,sp,-16
    800018bc:	00813423          	sd	s0,8(sp)
    800018c0:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    800018c4:	00004797          	auipc	a5,0x4
    800018c8:	1dc7b783          	ld	a5,476(a5) # 80005aa0 <_GLOBAL_OFFSET_TABLE_+0x8>
    800018cc:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    800018d0:	00004717          	auipc	a4,0x4
    800018d4:	1f073703          	ld	a4,496(a4) # 80005ac0 <_GLOBAL_OFFSET_TABLE_+0x28>
    800018d8:	00073703          	ld	a4,0(a4)
    800018dc:	40f70733          	sub	a4,a4,a5
    800018e0:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    800018e4:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    800018e8:	00004717          	auipc	a4,0x4
    800018ec:	26f73423          	sd	a5,616(a4) # 80005b50 <_ZN15MemoryAllocator6fmHeadE>
}
    800018f0:	00813403          	ld	s0,8(sp)
    800018f4:	01010113          	addi	sp,sp,16
    800018f8:	00008067          	ret

00000000800018fc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    800018fc:	ff010113          	addi	sp,sp,-16
    80001900:	00813423          	sd	s0,8(sp)
    80001904:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    80001908:	02050463          	beqz	a0,80001930 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    8000190c:	02058263          	beqz	a1,80001930 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    80001910:	00053783          	ld	a5,0(a0)
    80001914:	00f50733          	add	a4,a0,a5
    80001918:	00b71c63          	bne	a4,a1,80001930 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    8000191c:	0085b703          	ld	a4,8(a1)
    80001920:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    80001924:	0005b703          	ld	a4,0(a1)
    80001928:	00e787b3          	add	a5,a5,a4
    8000192c:	00f53023          	sd	a5,0(a0)
}
    80001930:	00813403          	ld	s0,8(sp)
    80001934:	01010113          	addi	sp,sp,16
    80001938:	00008067          	ret

000000008000193c <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    8000193c:	fd010113          	addi	sp,sp,-48
    80001940:	02113423          	sd	ra,40(sp)
    80001944:	02813023          	sd	s0,32(sp)
    80001948:	00913c23          	sd	s1,24(sp)
    8000194c:	01213823          	sd	s2,16(sp)
    80001950:	01313423          	sd	s3,8(sp)
    80001954:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    80001958:	10050663          	beqz	a0,80001a64 <_ZN15MemoryAllocator8memAllocEm+0x128>
    size_t bsize = size*MEM_BLOCK_SIZE;
    8000195c:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = fmHead;
    80001960:	00004797          	auipc	a5,0x4
    80001964:	1f07b783          	ld	a5,496(a5) # 80005b50 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001968:	00004717          	auipc	a4,0x4
    8000196c:	15873703          	ld	a4,344(a4) # 80005ac0 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001970:	00073683          	ld	a3,0(a4)
    80001974:	00004717          	auipc	a4,0x4
    80001978:	12c73703          	ld	a4,300(a4) # 80005aa0 <_GLOBAL_OFFSET_TABLE_+0x8>
    8000197c:	00073703          	ld	a4,0(a4)
    80001980:	40e686b3          	sub	a3,a3,a4
    80001984:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;
    80001988:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    8000198c:	00000913          	li	s2,0
    FreeMem* fm_prev = nullptr;
    80001990:	00000613          	li	a2,0
    80001994:	00c0006f          	j	800019a0 <_ZN15MemoryAllocator8memAllocEm+0x64>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001998:	00078613          	mv	a2,a5
        fm = fm->next;
    8000199c:	0087b783          	ld	a5,8(a5)
    while (fm) {
    800019a0:	02078263          	beqz	a5,800019c4 <_ZN15MemoryAllocator8memAllocEm+0x88>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    800019a4:	0007b703          	ld	a4,0(a5)
    800019a8:	fe9768e3          	bltu	a4,s1,80001998 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    800019ac:	40970733          	sub	a4,a4,s1
    800019b0:	fed774e3          	bgeu	a4,a3,80001998 <_ZN15MemoryAllocator8memAllocEm+0x5c>
            bf_prev = fm_prev;
    800019b4:	00060513          	mv	a0,a2
            best_fit = fm;
    800019b8:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    800019bc:	00070693          	mv	a3,a4
    800019c0:	fd9ff06f          	j	80001998 <_ZN15MemoryAllocator8memAllocEm+0x5c>
    }

    if (!best_fit) return nullptr;
    800019c4:	06090a63          	beqz	s2,80001a38 <_ZN15MemoryAllocator8memAllocEm+0xfc>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    800019c8:	00f00793          	li	a5,15
    800019cc:	02d7e263          	bltu	a5,a3,800019f0 <_ZN15MemoryAllocator8memAllocEm+0xb4>
        if (bf_prev) bf_prev->next = best_fit->next;
    800019d0:	00050863          	beqz	a0,800019e0 <_ZN15MemoryAllocator8memAllocEm+0xa4>
    800019d4:	00893783          	ld	a5,8(s2)
    800019d8:	00f53423          	sd	a5,8(a0)
    800019dc:	0480006f          	j	80001a24 <_ZN15MemoryAllocator8memAllocEm+0xe8>
        else fmHead = best_fit->next;
    800019e0:	00893783          	ld	a5,8(s2)
    800019e4:	00004717          	auipc	a4,0x4
    800019e8:	16f73623          	sd	a5,364(a4) # 80005b50 <_ZN15MemoryAllocator6fmHeadE>
    800019ec:	0380006f          	j	80001a24 <_ZN15MemoryAllocator8memAllocEm+0xe8>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    800019f0:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    800019f4:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    800019f8:	06050063          	beqz	a0,80001a58 <_ZN15MemoryAllocator8memAllocEm+0x11c>
    800019fc:	01353423          	sd	s3,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    80001a00:	00893783          	ld	a5,8(s2)
    80001a04:	00f9b423          	sd	a5,8(s3)

        tryMerge(bf_prev, remainder);
    80001a08:	00098593          	mv	a1,s3
    80001a0c:	00000097          	auipc	ra,0x0
    80001a10:	ef0080e7          	jalr	-272(ra) # 800018fc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    80001a14:	0089b583          	ld	a1,8(s3)
    80001a18:	00098513          	mv	a0,s3
    80001a1c:	00000097          	auipc	ra,0x0
    80001a20:	ee0080e7          	jalr	-288(ra) # 800018fc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    80001a24:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 1;
    *(uint64*)alloc = headerId;
    80001a28:	00003797          	auipc	a5,0x3
    80001a2c:	5f87b783          	ld	a5,1528(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001a30:	00f93423          	sd	a5,8(s2)
    alloc = (uint64*)alloc + 1;
    80001a34:	01090913          	addi	s2,s2,16
    return alloc;
}
    80001a38:	00090513          	mv	a0,s2
    80001a3c:	02813083          	ld	ra,40(sp)
    80001a40:	02013403          	ld	s0,32(sp)
    80001a44:	01813483          	ld	s1,24(sp)
    80001a48:	01013903          	ld	s2,16(sp)
    80001a4c:	00813983          	ld	s3,8(sp)
    80001a50:	03010113          	addi	sp,sp,48
    80001a54:	00008067          	ret
        else fmHead = remainder;
    80001a58:	00004797          	auipc	a5,0x4
    80001a5c:	0f37bc23          	sd	s3,248(a5) # 80005b50 <_ZN15MemoryAllocator6fmHeadE>
    80001a60:	fa1ff06f          	j	80001a00 <_ZN15MemoryAllocator8memAllocEm+0xc4>
    if (size == 0) return nullptr;
    80001a64:	00000913          	li	s2,0
    80001a68:	fd1ff06f          	j	80001a38 <_ZN15MemoryAllocator8memAllocEm+0xfc>

0000000080001a6c <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    80001a6c:	ff010113          	addi	sp,sp,-16
    80001a70:	00113423          	sd	ra,8(sp)
    80001a74:	00813023          	sd	s0,0(sp)
    80001a78:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE);
    80001a7c:	00001537          	lui	a0,0x1
    80001a80:	00000097          	auipc	ra,0x0
    80001a84:	e18080e7          	jalr	-488(ra) # 80001898 <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    80001a88:	00000097          	auipc	ra,0x0
    80001a8c:	eb4080e7          	jalr	-332(ra) # 8000193c <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
    80001a90:	ff053783          	ld	a5,-16(a0) # ff0 <_entry-0x7ffff010>
    80001a94:	00f50533          	add	a0,a0,a5
}
    80001a98:	ff050513          	addi	a0,a0,-16
    80001a9c:	00813083          	ld	ra,8(sp)
    80001aa0:	00013403          	ld	s0,0(sp)
    80001aa4:	01010113          	addi	sp,sp,16
    80001aa8:	00008067          	ret

0000000080001aac <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001aac:	0a050e63          	beqz	a0,80001b68 <_ZN15MemoryAllocator7memFreeEPv+0xbc>
    start = (uint64*)start - 1;
    if (*(uint64*)start != headerId) return -2;
    80001ab0:	ff853703          	ld	a4,-8(a0)
    80001ab4:	00003797          	auipc	a5,0x3
    80001ab8:	56c7b783          	ld	a5,1388(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001abc:	0af71a63          	bne	a4,a5,80001b70 <_ZN15MemoryAllocator7memFreeEPv+0xc4>
int MemoryAllocator::memFree(void* start) {
    80001ac0:	fe010113          	addi	sp,sp,-32
    80001ac4:	00113c23          	sd	ra,24(sp)
    80001ac8:	00813823          	sd	s0,16(sp)
    80001acc:	00913423          	sd	s1,8(sp)
    80001ad0:	01213023          	sd	s2,0(sp)
    80001ad4:	02010413          	addi	s0,sp,32
    start = (size_t*)start - 1;
    80001ad8:	ff050493          	addi	s1,a0,-16
    size_t size = *(size_t*)start;
    80001adc:	ff053783          	ld	a5,-16(a0)

    FreeMem* fm = fmHead;
    80001ae0:	00004597          	auipc	a1,0x4
    80001ae4:	0705b583          	ld	a1,112(a1) # 80005b50 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;
    80001ae8:	00000913          	li	s2,0

    while (fm && (size_t)fm < (size_t)start) {
    80001aec:	00058a63          	beqz	a1,80001b00 <_ZN15MemoryAllocator7memFreeEPv+0x54>
    80001af0:	0095f863          	bgeu	a1,s1,80001b00 <_ZN15MemoryAllocator7memFreeEPv+0x54>
        fm_prev = fm;
    80001af4:	00058913          	mv	s2,a1
        fm = fm->next;
    80001af8:	0085b583          	ld	a1,8(a1)
    while (fm && (size_t)fm < (size_t)start) {
    80001afc:	ff1ff06f          	j	80001aec <_ZN15MemoryAllocator7memFreeEPv+0x40>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001b00:	00f487b3          	add	a5,s1,a5
    80001b04:	00004717          	auipc	a4,0x4
    80001b08:	fbc73703          	ld	a4,-68(a4) # 80005ac0 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001b0c:	00073703          	ld	a4,0(a4)
    80001b10:	06f76463          	bltu	a4,a5,80001b78 <_ZN15MemoryAllocator7memFreeEPv+0xcc>
    80001b14:	06f5e663          	bltu	a1,a5,80001b80 <_ZN15MemoryAllocator7memFreeEPv+0xd4>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    80001b18:	04090263          	beqz	s2,80001b5c <_ZN15MemoryAllocator7memFreeEPv+0xb0>
    80001b1c:	00993423          	sd	s1,8(s2)
    else fmHead = new_fm;
    new_fm->next = fm;
    80001b20:	feb53c23          	sd	a1,-8(a0)

    tryMerge(new_fm, fm);
    80001b24:	00048513          	mv	a0,s1
    80001b28:	00000097          	auipc	ra,0x0
    80001b2c:	dd4080e7          	jalr	-556(ra) # 800018fc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(fm_prev, new_fm);
    80001b30:	00048593          	mv	a1,s1
    80001b34:	00090513          	mv	a0,s2
    80001b38:	00000097          	auipc	ra,0x0
    80001b3c:	dc4080e7          	jalr	-572(ra) # 800018fc <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    return 0;
    80001b40:	00000513          	li	a0,0
    80001b44:	01813083          	ld	ra,24(sp)
    80001b48:	01013403          	ld	s0,16(sp)
    80001b4c:	00813483          	ld	s1,8(sp)
    80001b50:	00013903          	ld	s2,0(sp)
    80001b54:	02010113          	addi	sp,sp,32
    80001b58:	00008067          	ret
    else fmHead = new_fm;
    80001b5c:	00004797          	auipc	a5,0x4
    80001b60:	fe97ba23          	sd	s1,-12(a5) # 80005b50 <_ZN15MemoryAllocator6fmHeadE>
    80001b64:	fbdff06f          	j	80001b20 <_ZN15MemoryAllocator7memFreeEPv+0x74>
    if (!start) return -1;
    80001b68:	fff00513          	li	a0,-1
    80001b6c:	00008067          	ret
    if (*(uint64*)start != headerId) return -2;
    80001b70:	ffe00513          	li	a0,-2
    80001b74:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001b78:	ffd00513          	li	a0,-3
    80001b7c:	fc9ff06f          	j	80001b44 <_ZN15MemoryAllocator7memFreeEPv+0x98>
    80001b80:	ffd00513          	li	a0,-3
    80001b84:	fc1ff06f          	j	80001b44 <_ZN15MemoryAllocator7memFreeEPv+0x98>

0000000080001b88 <_ZN10KSemaphore7semOpenEPP4_semj>:
#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    80001b88:	fe010113          	addi	sp,sp,-32
    80001b8c:	00113c23          	sd	ra,24(sp)
    80001b90:	00813823          	sd	s0,16(sp)
    80001b94:	00913423          	sd	s1,8(sp)
    80001b98:	01213023          	sd	s2,0(sp)
    80001b9c:	02010413          	addi	s0,sp,32
    80001ba0:	00050493          	mv	s1,a0
    80001ba4:	00058913          	mv	s2,a1
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    80001ba8:	01800513          	li	a0,24
    80001bac:	00000097          	auipc	ra,0x0
    80001bb0:	cec080e7          	jalr	-788(ra) # 80001898 <_ZN15MemoryAllocator8blockifyEm>
    80001bb4:	00000097          	auipc	ra,0x0
    80001bb8:	d88080e7          	jalr	-632(ra) # 8000193c <_ZN15MemoryAllocator8memAllocEm>
    80001bbc:	00a4b023          	sd	a0,0(s1)
    if (*handle == nullptr) return -1;
    80001bc0:	02050663          	beqz	a0,80001bec <_ZN10KSemaphore7semOpenEPP4_semj+0x64>

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    80001bc4:	01252023          	sw	s2,0(a0)
    s->blockedHead = nullptr;
    80001bc8:	00053423          	sd	zero,8(a0)
    s->blockedTail = nullptr;
    80001bcc:	00053823          	sd	zero,16(a0)
    return 0;
    80001bd0:	00000513          	li	a0,0
}
    80001bd4:	01813083          	ld	ra,24(sp)
    80001bd8:	01013403          	ld	s0,16(sp)
    80001bdc:	00813483          	ld	s1,8(sp)
    80001be0:	00013903          	ld	s2,0(sp)
    80001be4:	02010113          	addi	sp,sp,32
    80001be8:	00008067          	ret
    if (*handle == nullptr) return -1;
    80001bec:	fff00513          	li	a0,-1
    80001bf0:	fe5ff06f          	j	80001bd4 <_ZN10KSemaphore7semOpenEPP4_semj+0x4c>

0000000080001bf4 <_ZN10KSemaphore8semCloseEP4_sem>:

int KSemaphore::semClose(sem_t handle) {
    80001bf4:	fe010113          	addi	sp,sp,-32
    80001bf8:	00113c23          	sd	ra,24(sp)
    80001bfc:	00813823          	sd	s0,16(sp)
    80001c00:	00913423          	sd	s1,8(sp)
    80001c04:	02010413          	addi	s0,sp,32
    80001c08:	00050493          	mv	s1,a0
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001c0c:	00000097          	auipc	ra,0x0
    80001c10:	ea0080e7          	jalr	-352(ra) # 80001aac <_ZN15MemoryAllocator7memFreeEPv>
    80001c14:	02051263          	bnez	a0,80001c38 <_ZN10KSemaphore8semCloseEP4_sem+0x44>
    *(uint64*)handle = 0xDEAD;
    80001c18:	0000e7b7          	lui	a5,0xe
    80001c1c:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80001c20:	00f4b023          	sd	a5,0(s1)
    return 0;
}
    80001c24:	01813083          	ld	ra,24(sp)
    80001c28:	01013403          	ld	s0,16(sp)
    80001c2c:	00813483          	ld	s1,8(sp)
    80001c30:	02010113          	addi	sp,sp,32
    80001c34:	00008067          	ret
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001c38:	fff00513          	li	a0,-1
    80001c3c:	fe9ff06f          	j	80001c24 <_ZN10KSemaphore8semCloseEP4_sem+0x30>

0000000080001c40 <_ZN10KSemaphore5blockEv>:
    val += n;
    unblock();
    return 0;
}

void KSemaphore::block() {
    80001c40:	ff010113          	addi	sp,sp,-16
    80001c44:	00113423          	sd	ra,8(sp)
    80001c48:	00813023          	sd	s0,0(sp)
    80001c4c:	01010413          	addi	s0,sp,16
    if (blockedHead == nullptr) {
    80001c50:	00853783          	ld	a5,8(a0)
    80001c54:	04078463          	beqz	a5,80001c9c <_ZN10KSemaphore5blockEv+0x5c>
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
    80001c58:	01053783          	ld	a5,16(a0)
    80001c5c:	00004717          	auipc	a4,0x4
    80001c60:	e7473703          	ld	a4,-396(a4) # 80005ad0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001c64:	00073703          	ld	a4,0(a4)
    80001c68:	02e7b423          	sd	a4,40(a5)
        blockedTail = blockedTail->nextBlocked;
    80001c6c:	01053783          	ld	a5,16(a0)
    80001c70:	0287b783          	ld	a5,40(a5)
    80001c74:	00f53823          	sd	a5,16(a0)
    }
    KThread::running = nullptr;
    80001c78:	00004797          	auipc	a5,0x4
    80001c7c:	e587b783          	ld	a5,-424(a5) # 80005ad0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001c80:	0007b023          	sd	zero,0(a5)
    Scheduler::yield();
    80001c84:	00000097          	auipc	ra,0x0
    80001c88:	ba8080e7          	jalr	-1112(ra) # 8000182c <_ZN9Scheduler5yieldEv>
}
    80001c8c:	00813083          	ld	ra,8(sp)
    80001c90:	00013403          	ld	s0,0(sp)
    80001c94:	01010113          	addi	sp,sp,16
    80001c98:	00008067          	ret
        blockedTail = blockedHead = KThread::running;
    80001c9c:	00004797          	auipc	a5,0x4
    80001ca0:	e347b783          	ld	a5,-460(a5) # 80005ad0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001ca4:	0007b783          	ld	a5,0(a5)
    80001ca8:	00f53423          	sd	a5,8(a0)
    80001cac:	00f53823          	sd	a5,16(a0)
    80001cb0:	fc9ff06f          	j	80001c78 <_ZN10KSemaphore5blockEv+0x38>

0000000080001cb4 <_ZN10KSemaphore4waitEv>:
    if (val <= 0) {
    80001cb4:	00052783          	lw	a5,0(a0)
    80001cb8:	00f05a63          	blez	a5,80001ccc <_ZN10KSemaphore4waitEv+0x18>
    else val--;
    80001cbc:	fff7879b          	addiw	a5,a5,-1
    80001cc0:	00f52023          	sw	a5,0(a0)
}
    80001cc4:	00000513          	li	a0,0
    80001cc8:	00008067          	ret
int KSemaphore::wait() {
    80001ccc:	ff010113          	addi	sp,sp,-16
    80001cd0:	00113423          	sd	ra,8(sp)
    80001cd4:	00813023          	sd	s0,0(sp)
    80001cd8:	01010413          	addi	s0,sp,16
        KThread::running->blockedWaiting = 1;
    80001cdc:	00004797          	auipc	a5,0x4
    80001ce0:	df47b783          	ld	a5,-524(a5) # 80005ad0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001ce4:	0007b783          	ld	a5,0(a5)
    80001ce8:	00100713          	li	a4,1
    80001cec:	02e7ae23          	sw	a4,60(a5)
        block();
    80001cf0:	00000097          	auipc	ra,0x0
    80001cf4:	f50080e7          	jalr	-176(ra) # 80001c40 <_ZN10KSemaphore5blockEv>
}
    80001cf8:	00000513          	li	a0,0
    80001cfc:	00813083          	ld	ra,8(sp)
    80001d00:	00013403          	ld	s0,0(sp)
    80001d04:	01010113          	addi	sp,sp,16
    80001d08:	00008067          	ret

0000000080001d0c <_ZN10KSemaphore5waitNEj>:
    if (val < (int)n) {
    80001d0c:	00052783          	lw	a5,0(a0)
    80001d10:	0005871b          	sext.w	a4,a1
    80001d14:	00e7ca63          	blt	a5,a4,80001d28 <_ZN10KSemaphore5waitNEj+0x1c>
    else val -= n;
    80001d18:	40b785bb          	subw	a1,a5,a1
    80001d1c:	00b52023          	sw	a1,0(a0)
}
    80001d20:	00000513          	li	a0,0
    80001d24:	00008067          	ret
int KSemaphore::waitN(unsigned n) {
    80001d28:	ff010113          	addi	sp,sp,-16
    80001d2c:	00113423          	sd	ra,8(sp)
    80001d30:	00813023          	sd	s0,0(sp)
    80001d34:	01010413          	addi	s0,sp,16
        KThread::running->blockedWaiting = n;
    80001d38:	00004797          	auipc	a5,0x4
    80001d3c:	d987b783          	ld	a5,-616(a5) # 80005ad0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001d40:	0007b783          	ld	a5,0(a5)
    80001d44:	02b7ae23          	sw	a1,60(a5)
        block();
    80001d48:	00000097          	auipc	ra,0x0
    80001d4c:	ef8080e7          	jalr	-264(ra) # 80001c40 <_ZN10KSemaphore5blockEv>
}
    80001d50:	00000513          	li	a0,0
    80001d54:	00813083          	ld	ra,8(sp)
    80001d58:	00013403          	ld	s0,0(sp)
    80001d5c:	01010113          	addi	sp,sp,16
    80001d60:	00008067          	ret

0000000080001d64 <_ZN10KSemaphore7unblockEv>:

void KSemaphore::unblock() {
    80001d64:	fd010113          	addi	sp,sp,-48
    80001d68:	02113423          	sd	ra,40(sp)
    80001d6c:	02813023          	sd	s0,32(sp)
    80001d70:	00913c23          	sd	s1,24(sp)
    80001d74:	01213823          	sd	s2,16(sp)
    80001d78:	01313423          	sd	s3,8(sp)
    80001d7c:	03010413          	addi	s0,sp,48
    80001d80:	00050913          	mv	s2,a0
    KThread* tek = blockedHead;
    80001d84:	00853483          	ld	s1,8(a0)
    KThread* ptek = nullptr;
    80001d88:	00000993          	li	s3,0
    80001d8c:	0340006f          	j	80001dc0 <_ZN10KSemaphore7unblockEv+0x5c>
    while (tek && val > 0) {
        if ((int)tek->blockedWaiting <= val) {
            val -= tek->blockedWaiting;
    80001d90:	40e787bb          	subw	a5,a5,a4
    80001d94:	00f92023          	sw	a5,0(s2)
            Scheduler::put(tek);
    80001d98:	00048513          	mv	a0,s1
    80001d9c:	00000097          	auipc	ra,0x0
    80001da0:	a0c080e7          	jalr	-1524(ra) # 800017a8 <_ZN9Scheduler3putEP7KThread>
            if (!ptek) blockedHead = tek->nextBlocked;
    80001da4:	04098063          	beqz	s3,80001de4 <_ZN10KSemaphore7unblockEv+0x80>
            else ptek->nextBlocked = tek->nextBlocked;
    80001da8:	0284b783          	ld	a5,40(s1)
    80001dac:	02f9b423          	sd	a5,40(s3)
            KThread* t = tek;
            tek = tek->nextBlocked;
    80001db0:	0284b783          	ld	a5,40(s1)
            t->nextBlocked = nullptr;
    80001db4:	0204b423          	sd	zero,40(s1)
            t->blockedWaiting = 0;
    80001db8:	0204ae23          	sw	zero,60(s1)
            tek = tek->nextBlocked;
    80001dbc:	00078493          	mv	s1,a5
    while (tek && val > 0) {
    80001dc0:	02048863          	beqz	s1,80001df0 <_ZN10KSemaphore7unblockEv+0x8c>
    80001dc4:	00092783          	lw	a5,0(s2)
    80001dc8:	02f05463          	blez	a5,80001df0 <_ZN10KSemaphore7unblockEv+0x8c>
        if ((int)tek->blockedWaiting <= val) {
    80001dcc:	03c4a703          	lw	a4,60(s1)
    80001dd0:	0007069b          	sext.w	a3,a4
    80001dd4:	fad7dee3          	bge	a5,a3,80001d90 <_ZN10KSemaphore7unblockEv+0x2c>
        }
        else {
            ptek = tek;
    80001dd8:	00048993          	mv	s3,s1
            tek = tek->nextBlocked;
    80001ddc:	0284b483          	ld	s1,40(s1)
    80001de0:	fe1ff06f          	j	80001dc0 <_ZN10KSemaphore7unblockEv+0x5c>
            if (!ptek) blockedHead = tek->nextBlocked;
    80001de4:	0284b783          	ld	a5,40(s1)
    80001de8:	00f93423          	sd	a5,8(s2)
    80001dec:	fc5ff06f          	j	80001db0 <_ZN10KSemaphore7unblockEv+0x4c>
        }
    }
}
    80001df0:	02813083          	ld	ra,40(sp)
    80001df4:	02013403          	ld	s0,32(sp)
    80001df8:	01813483          	ld	s1,24(sp)
    80001dfc:	01013903          	ld	s2,16(sp)
    80001e00:	00813983          	ld	s3,8(sp)
    80001e04:	03010113          	addi	sp,sp,48
    80001e08:	00008067          	ret

0000000080001e0c <_ZN10KSemaphore6signalEv>:
int KSemaphore::signal() {
    80001e0c:	ff010113          	addi	sp,sp,-16
    80001e10:	00113423          	sd	ra,8(sp)
    80001e14:	00813023          	sd	s0,0(sp)
    80001e18:	01010413          	addi	s0,sp,16
    val++;
    80001e1c:	00052703          	lw	a4,0(a0)
    80001e20:	0017071b          	addiw	a4,a4,1
    80001e24:	00e52023          	sw	a4,0(a0)
    unblock();
    80001e28:	00000097          	auipc	ra,0x0
    80001e2c:	f3c080e7          	jalr	-196(ra) # 80001d64 <_ZN10KSemaphore7unblockEv>
}
    80001e30:	00000513          	li	a0,0
    80001e34:	00813083          	ld	ra,8(sp)
    80001e38:	00013403          	ld	s0,0(sp)
    80001e3c:	01010113          	addi	sp,sp,16
    80001e40:	00008067          	ret

0000000080001e44 <_ZN10KSemaphore7signalNEj>:
int KSemaphore::signalN(unsigned n) {
    80001e44:	ff010113          	addi	sp,sp,-16
    80001e48:	00113423          	sd	ra,8(sp)
    80001e4c:	00813023          	sd	s0,0(sp)
    80001e50:	01010413          	addi	s0,sp,16
    val += n;
    80001e54:	00052703          	lw	a4,0(a0)
    80001e58:	00b7073b          	addw	a4,a4,a1
    80001e5c:	00e52023          	sw	a4,0(a0)
    unblock();
    80001e60:	00000097          	auipc	ra,0x0
    80001e64:	f04080e7          	jalr	-252(ra) # 80001d64 <_ZN10KSemaphore7unblockEv>
}
    80001e68:	00000513          	li	a0,0
    80001e6c:	00813083          	ld	ra,8(sp)
    80001e70:	00013403          	ld	s0,0(sp)
    80001e74:	01010113          	addi	sp,sp,16
    80001e78:	00008067          	ret

0000000080001e7c <_Z1aPv>:
#include "../lib/console.h"

static int x, y, z;
static sem_t mutex, xyReady, zReady, finished;

void a(void*) {
    80001e7c:	fe010113          	addi	sp,sp,-32
    80001e80:	00113c23          	sd	ra,24(sp)
    80001e84:	00813823          	sd	s0,16(sp)
    80001e88:	00913423          	sd	s1,8(sp)
    80001e8c:	01213023          	sd	s2,0(sp)
    80001e90:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 5; i++) {
    80001e94:	00000913          	li	s2,0
    80001e98:	00400793          	li	a5,4
    80001e9c:	0927c463          	blt	a5,s2,80001f24 <_Z1aPv+0xa8>
        sem_wait(zReady);
    80001ea0:	00004497          	auipc	s1,0x4
    80001ea4:	cb848493          	addi	s1,s1,-840 # 80005b58 <_ZL6zReady>
    80001ea8:	0004b503          	ld	a0,0(s1)
    80001eac:	fffff097          	auipc	ra,0xfffff
    80001eb0:	4b4080e7          	jalr	1204(ra) # 80001360 <sem_wait>
        sem_wait(mutex);
    80001eb4:	0084b503          	ld	a0,8(s1)
    80001eb8:	fffff097          	auipc	ra,0xfffff
    80001ebc:	4a8080e7          	jalr	1192(ra) # 80001360 <sem_wait>
        x = i;
    80001ec0:	0124a823          	sw	s2,16(s1)
        y = 10;
    80001ec4:	00a00793          	li	a5,10
    80001ec8:	00f4aa23          	sw	a5,20(s1)
        __putc('x');
    80001ecc:	07800513          	li	a0,120
    80001ed0:	00002097          	auipc	ra,0x2
    80001ed4:	7bc080e7          	jalr	1980(ra) # 8000468c <__putc>
        __putc(x+48);
    80001ed8:	0104a503          	lw	a0,16(s1)
    80001edc:	0305051b          	addiw	a0,a0,48
    80001ee0:	0ff57513          	andi	a0,a0,255
    80001ee4:	00002097          	auipc	ra,0x2
    80001ee8:	7a8080e7          	jalr	1960(ra) # 8000468c <__putc>
        __putc('\n');
    80001eec:	00a00513          	li	a0,10
    80001ef0:	00002097          	auipc	ra,0x2
    80001ef4:	79c080e7          	jalr	1948(ra) # 8000468c <__putc>
        time_sleep(10);
    80001ef8:	00a00513          	li	a0,10
    80001efc:	fffff097          	auipc	ra,0xfffff
    80001f00:	59c080e7          	jalr	1436(ra) # 80001498 <time_sleep>
        sem_signal(mutex);
    80001f04:	0084b503          	ld	a0,8(s1)
    80001f08:	fffff097          	auipc	ra,0xfffff
    80001f0c:	4a4080e7          	jalr	1188(ra) # 800013ac <sem_signal>
        sem_signal(xyReady);
    80001f10:	0184b503          	ld	a0,24(s1)
    80001f14:	fffff097          	auipc	ra,0xfffff
    80001f18:	498080e7          	jalr	1176(ra) # 800013ac <sem_signal>
    for (int i = 0; i < 5; i++) {
    80001f1c:	0019091b          	addiw	s2,s2,1
    80001f20:	f79ff06f          	j	80001e98 <_Z1aPv+0x1c>
    }
    sem_signal_n(finished, 2);
    80001f24:	00200593          	li	a1,2
    80001f28:	00004517          	auipc	a0,0x4
    80001f2c:	c5053503          	ld	a0,-944(a0) # 80005b78 <_ZL8finished>
    80001f30:	fffff097          	auipc	ra,0xfffff
    80001f34:	518080e7          	jalr	1304(ra) # 80001448 <sem_signal_n>
}
    80001f38:	01813083          	ld	ra,24(sp)
    80001f3c:	01013403          	ld	s0,16(sp)
    80001f40:	00813483          	ld	s1,8(sp)
    80001f44:	00013903          	ld	s2,0(sp)
    80001f48:	02010113          	addi	sp,sp,32
    80001f4c:	00008067          	ret

0000000080001f50 <_Z1bPv>:

void b(void*) {
    80001f50:	fe010113          	addi	sp,sp,-32
    80001f54:	00113c23          	sd	ra,24(sp)
    80001f58:	00813823          	sd	s0,16(sp)
    80001f5c:	00913423          	sd	s1,8(sp)
    80001f60:	01213023          	sd	s2,0(sp)
    80001f64:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 5; i++) {
    80001f68:	00000913          	li	s2,0
    80001f6c:	0440006f          	j	80001fb0 <_Z1bPv+0x60>
        __putc('z');
        if (z >= 10) {
            __putc(z/10+48);
            __putc(z%10+48);
        }
        else __putc(z+48);
    80001f70:	0305051b          	addiw	a0,a0,48
    80001f74:	0ff57513          	andi	a0,a0,255
    80001f78:	00002097          	auipc	ra,0x2
    80001f7c:	714080e7          	jalr	1812(ra) # 8000468c <__putc>
        __putc('\n');
    80001f80:	00a00513          	li	a0,10
    80001f84:	00002097          	auipc	ra,0x2
    80001f88:	708080e7          	jalr	1800(ra) # 8000468c <__putc>
        sem_signal(mutex);
    80001f8c:	00004497          	auipc	s1,0x4
    80001f90:	bcc48493          	addi	s1,s1,-1076 # 80005b58 <_ZL6zReady>
    80001f94:	0084b503          	ld	a0,8(s1)
    80001f98:	fffff097          	auipc	ra,0xfffff
    80001f9c:	414080e7          	jalr	1044(ra) # 800013ac <sem_signal>
        sem_signal(zReady);
    80001fa0:	0004b503          	ld	a0,0(s1)
    80001fa4:	fffff097          	auipc	ra,0xfffff
    80001fa8:	408080e7          	jalr	1032(ra) # 800013ac <sem_signal>
    for (int i = 0; i < 5; i++) {
    80001fac:	0019091b          	addiw	s2,s2,1
    80001fb0:	00400793          	li	a5,4
    80001fb4:	0927c863          	blt	a5,s2,80002044 <_Z1bPv+0xf4>
        sem_wait(xyReady);
    80001fb8:	00004497          	auipc	s1,0x4
    80001fbc:	ba048493          	addi	s1,s1,-1120 # 80005b58 <_ZL6zReady>
    80001fc0:	0184b503          	ld	a0,24(s1)
    80001fc4:	fffff097          	auipc	ra,0xfffff
    80001fc8:	39c080e7          	jalr	924(ra) # 80001360 <sem_wait>
        sem_wait(mutex);
    80001fcc:	0084b503          	ld	a0,8(s1)
    80001fd0:	fffff097          	auipc	ra,0xfffff
    80001fd4:	390080e7          	jalr	912(ra) # 80001360 <sem_wait>
        time_sleep(10);
    80001fd8:	00a00513          	li	a0,10
    80001fdc:	fffff097          	auipc	ra,0xfffff
    80001fe0:	4bc080e7          	jalr	1212(ra) # 80001498 <time_sleep>
        z = x + y;
    80001fe4:	0104a783          	lw	a5,16(s1)
    80001fe8:	0144a703          	lw	a4,20(s1)
    80001fec:	00e787bb          	addw	a5,a5,a4
    80001ff0:	02f4a423          	sw	a5,40(s1)
        __putc('z');
    80001ff4:	07a00513          	li	a0,122
    80001ff8:	00002097          	auipc	ra,0x2
    80001ffc:	694080e7          	jalr	1684(ra) # 8000468c <__putc>
        if (z >= 10) {
    80002000:	0284a503          	lw	a0,40(s1)
    80002004:	00900793          	li	a5,9
    80002008:	f6a7d4e3          	bge	a5,a0,80001f70 <_Z1bPv+0x20>
            __putc(z/10+48);
    8000200c:	00a00493          	li	s1,10
    80002010:	0295453b          	divw	a0,a0,s1
    80002014:	0305051b          	addiw	a0,a0,48
    80002018:	0ff57513          	andi	a0,a0,255
    8000201c:	00002097          	auipc	ra,0x2
    80002020:	670080e7          	jalr	1648(ra) # 8000468c <__putc>
            __putc(z%10+48);
    80002024:	00004517          	auipc	a0,0x4
    80002028:	b5c52503          	lw	a0,-1188(a0) # 80005b80 <_ZL1z>
    8000202c:	0295653b          	remw	a0,a0,s1
    80002030:	0305051b          	addiw	a0,a0,48
    80002034:	0ff57513          	andi	a0,a0,255
    80002038:	00002097          	auipc	ra,0x2
    8000203c:	654080e7          	jalr	1620(ra) # 8000468c <__putc>
    80002040:	f41ff06f          	j	80001f80 <_Z1bPv+0x30>
    }
    sem_signal_n(finished, 2);
    80002044:	00200593          	li	a1,2
    80002048:	00004517          	auipc	a0,0x4
    8000204c:	b3053503          	ld	a0,-1232(a0) # 80005b78 <_ZL8finished>
    80002050:	fffff097          	auipc	ra,0xfffff
    80002054:	3f8080e7          	jalr	1016(ra) # 80001448 <sem_signal_n>
}
    80002058:	01813083          	ld	ra,24(sp)
    8000205c:	01013403          	ld	s0,16(sp)
    80002060:	00813483          	ld	s1,8(sp)
    80002064:	00013903          	ld	s2,0(sp)
    80002068:	02010113          	addi	sp,sp,32
    8000206c:	00008067          	ret

0000000080002070 <userMain>:

extern "C" void userMain() {
    80002070:	fd010113          	addi	sp,sp,-48
    80002074:	02113423          	sd	ra,40(sp)
    80002078:	02813023          	sd	s0,32(sp)
    8000207c:	00913c23          	sd	s1,24(sp)
    80002080:	03010413          	addi	s0,sp,48
    sem_open(&mutex, 1);
    80002084:	00004497          	auipc	s1,0x4
    80002088:	ad448493          	addi	s1,s1,-1324 # 80005b58 <_ZL6zReady>
    8000208c:	00100593          	li	a1,1
    80002090:	00004517          	auipc	a0,0x4
    80002094:	ad050513          	addi	a0,a0,-1328 # 80005b60 <_ZL5mutex>
    80002098:	fffff097          	auipc	ra,0xfffff
    8000209c:	22c080e7          	jalr	556(ra) # 800012c4 <sem_open>
    sem_open(&xyReady, 0);
    800020a0:	00000593          	li	a1,0
    800020a4:	00004517          	auipc	a0,0x4
    800020a8:	acc50513          	addi	a0,a0,-1332 # 80005b70 <_ZL7xyReady>
    800020ac:	fffff097          	auipc	ra,0xfffff
    800020b0:	218080e7          	jalr	536(ra) # 800012c4 <sem_open>
    sem_open(&zReady, 1);
    800020b4:	00100593          	li	a1,1
    800020b8:	00048513          	mv	a0,s1
    800020bc:	fffff097          	auipc	ra,0xfffff
    800020c0:	208080e7          	jalr	520(ra) # 800012c4 <sem_open>
    sem_open(&finished, 0);
    800020c4:	00000593          	li	a1,0
    800020c8:	00004517          	auipc	a0,0x4
    800020cc:	ab050513          	addi	a0,a0,-1360 # 80005b78 <_ZL8finished>
    800020d0:	fffff097          	auipc	ra,0xfffff
    800020d4:	1f4080e7          	jalr	500(ra) # 800012c4 <sem_open>

    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    800020d8:	00000613          	li	a2,0
    800020dc:	00000597          	auipc	a1,0x0
    800020e0:	da058593          	addi	a1,a1,-608 # 80001e7c <_Z1aPv>
    800020e4:	fd840513          	addi	a0,s0,-40
    800020e8:	fffff097          	auipc	ra,0xfffff
    800020ec:	0fc080e7          	jalr	252(ra) # 800011e4 <thread_create>
    thread_create(&t2, &b, 0);
    800020f0:	00000613          	li	a2,0
    800020f4:	00000597          	auipc	a1,0x0
    800020f8:	e5c58593          	addi	a1,a1,-420 # 80001f50 <_Z1bPv>
    800020fc:	fd040513          	addi	a0,s0,-48
    80002100:	fffff097          	auipc	ra,0xfffff
    80002104:	0e4080e7          	jalr	228(ra) # 800011e4 <thread_create>

    sem_wait_n(finished, 4);
    80002108:	00400593          	li	a1,4
    8000210c:	0204b503          	ld	a0,32(s1)
    80002110:	fffff097          	auipc	ra,0xfffff
    80002114:	2e8080e7          	jalr	744(ra) # 800013f8 <sem_wait_n>
    __putc('f');
    80002118:	06600513          	li	a0,102
    8000211c:	00002097          	auipc	ra,0x2
    80002120:	570080e7          	jalr	1392(ra) # 8000468c <__putc>
    __putc('i');
    80002124:	06900513          	li	a0,105
    80002128:	00002097          	auipc	ra,0x2
    8000212c:	564080e7          	jalr	1380(ra) # 8000468c <__putc>
    __putc('n');
    80002130:	06e00513          	li	a0,110
    80002134:	00002097          	auipc	ra,0x2
    80002138:	558080e7          	jalr	1368(ra) # 8000468c <__putc>
    __putc('\n');
    8000213c:	00a00513          	li	a0,10
    80002140:	00002097          	auipc	ra,0x2
    80002144:	54c080e7          	jalr	1356(ra) # 8000468c <__putc>

    sem_close(mutex);
    80002148:	0084b503          	ld	a0,8(s1)
    8000214c:	fffff097          	auipc	ra,0xfffff
    80002150:	1c8080e7          	jalr	456(ra) # 80001314 <sem_close>
    sem_close(xyReady);
    80002154:	0184b503          	ld	a0,24(s1)
    80002158:	fffff097          	auipc	ra,0xfffff
    8000215c:	1bc080e7          	jalr	444(ra) # 80001314 <sem_close>
    sem_close(zReady);
    80002160:	0004b503          	ld	a0,0(s1)
    80002164:	fffff097          	auipc	ra,0xfffff
    80002168:	1b0080e7          	jalr	432(ra) # 80001314 <sem_close>
}
    8000216c:	02813083          	ld	ra,40(sp)
    80002170:	02013403          	ld	s0,32(sp)
    80002174:	01813483          	ld	s1,24(sp)
    80002178:	03010113          	addi	sp,sp,48
    8000217c:	00008067          	ret

0000000080002180 <idle>:
    __putc('\n');

    userMain();
}

extern "C" void idle(void*) {
    80002180:	ff010113          	addi	sp,sp,-16
    80002184:	00813423          	sd	s0,8(sp)
    80002188:	01010413          	addi	s0,sp,16
    while (1);
    8000218c:	0000006f          	j	8000218c <idle+0xc>

0000000080002190 <user_entry>:
extern "C" void user_entry(void*) {
    80002190:	ff010113          	addi	sp,sp,-16
    80002194:	00113423          	sd	ra,8(sp)
    80002198:	00813023          	sd	s0,0(sp)
    8000219c:	01010413          	addi	s0,sp,16
    __putc('h');
    800021a0:	06800513          	li	a0,104
    800021a4:	00002097          	auipc	ra,0x2
    800021a8:	4e8080e7          	jalr	1256(ra) # 8000468c <__putc>
    __putc('i');
    800021ac:	06900513          	li	a0,105
    800021b0:	00002097          	auipc	ra,0x2
    800021b4:	4dc080e7          	jalr	1244(ra) # 8000468c <__putc>
    __putc('\n');
    800021b8:	00a00513          	li	a0,10
    800021bc:	00002097          	auipc	ra,0x2
    800021c0:	4d0080e7          	jalr	1232(ra) # 8000468c <__putc>
    userMain();
    800021c4:	00000097          	auipc	ra,0x0
    800021c8:	eac080e7          	jalr	-340(ra) # 80002070 <userMain>
}
    800021cc:	00813083          	ld	ra,8(sp)
    800021d0:	00013403          	ld	s0,0(sp)
    800021d4:	01010113          	addi	sp,sp,16
    800021d8:	00008067          	ret

00000000800021dc <main>:
}

extern "C" void main() {
    800021dc:	fd010113          	addi	sp,sp,-48
    800021e0:	02113423          	sd	ra,40(sp)
    800021e4:	02813023          	sd	s0,32(sp)
    800021e8:	00913c23          	sd	s1,24(sp)
    800021ec:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    800021f0:	fffff097          	auipc	ra,0xfffff
    800021f4:	6c8080e7          	jalr	1736(ra) # 800018b8 <_ZN15MemoryAllocator10initMemoryEv>

    thread_t idleThread;
    void* idleStack = MemoryAllocator::allocateStack();
    800021f8:	00000097          	auipc	ra,0x0
    800021fc:	874080e7          	jalr	-1932(ra) # 80001a6c <_ZN15MemoryAllocator13allocateStackEv>
    80002200:	00050693          	mv	a3,a0
    KThread::threadCreate(&idleThread, &idle, nullptr, idleStack);
    80002204:	00000613          	li	a2,0
    80002208:	00000597          	auipc	a1,0x0
    8000220c:	f7858593          	addi	a1,a1,-136 # 80002180 <idle>
    80002210:	fd840513          	addi	a0,s0,-40
    80002214:	fffff097          	auipc	ra,0xfffff
    80002218:	4b0080e7          	jalr	1200(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    Scheduler::idle = Scheduler::get();
    8000221c:	fffff097          	auipc	ra,0xfffff
    80002220:	5dc080e7          	jalr	1500(ra) # 800017f8 <_ZN9Scheduler3getEv>
    80002224:	00004797          	auipc	a5,0x4
    80002228:	8947b783          	ld	a5,-1900(a5) # 80005ab8 <_GLOBAL_OFFSET_TABLE_+0x20>
    8000222c:	00a7b023          	sd	a0,0(a5)

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    80002230:	00004297          	auipc	t0,0x4
    80002234:	8802b283          	ld	t0,-1920(t0) # 80005ab0 <_GLOBAL_OFFSET_TABLE_+0x18>
    asm volatile("csrw stvec, t0");
    80002238:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    8000223c:	00000097          	auipc	ra,0x0
    80002240:	830080e7          	jalr	-2000(ra) # 80001a6c <_ZN15MemoryAllocator13allocateStackEv>
    80002244:	00050493          	mv	s1,a0
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);
    80002248:	00048693          	mv	a3,s1
    8000224c:	00000613          	li	a2,0
    80002250:	00000597          	auipc	a1,0x0
    80002254:	f4058593          	addi	a1,a1,-192 # 80002190 <user_entry>
    80002258:	fd040513          	addi	a0,s0,-48
    8000225c:	fffff097          	auipc	ra,0xfffff
    80002260:	468080e7          	jalr	1128(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80002264:	fe0512e3          	bnez	a0,80002248 <main+0x6c>

    // poziv za promenu konteksta
    thread_dispatch();
    80002268:	fffff097          	auipc	ra,0xfffff
    8000226c:	014080e7          	jalr	20(ra) # 8000127c <thread_dispatch>
    80002270:	02813083          	ld	ra,40(sp)
    80002274:	02013403          	ld	s0,32(sp)
    80002278:	01813483          	ld	s1,24(sp)
    8000227c:	03010113          	addi	sp,sp,48
    80002280:	00008067          	ret

0000000080002284 <get_sp>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    80002284:	ff010113          	addi	sp,sp,-16
    80002288:	00813423          	sd	s0,8(sp)
    8000228c:	01010413          	addi	s0,sp,16
    if (KThread::running) return KThread::running->getSp();
    80002290:	00004797          	auipc	a5,0x4
    80002294:	8407b783          	ld	a5,-1984(a5) # 80005ad0 <_GLOBAL_OFFSET_TABLE_+0x38>
    80002298:	0007b783          	ld	a5,0(a5)
    8000229c:	00078a63          	beqz	a5,800022b0 <get_sp+0x2c>
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    static int sleep(time_t time);
    static void tryWake();
    uint64 getSp() { return sp; }
    800022a0:	0007b503          	ld	a0,0(a5)
    else return Scheduler::idle->getSp();
}
    800022a4:	00813403          	ld	s0,8(sp)
    800022a8:	01010113          	addi	sp,sp,16
    800022ac:	00008067          	ret
    else return Scheduler::idle->getSp();
    800022b0:	00004797          	auipc	a5,0x4
    800022b4:	8087b783          	ld	a5,-2040(a5) # 80005ab8 <_GLOBAL_OFFSET_TABLE_+0x20>
    800022b8:	0007b783          	ld	a5,0(a5)
    800022bc:	0007b503          	ld	a0,0(a5)
    800022c0:	fe5ff06f          	j	800022a4 <get_sp+0x20>

00000000800022c4 <set_sp>:

extern "C" void set_sp(uint64 new_sp) {
    800022c4:	ff010113          	addi	sp,sp,-16
    800022c8:	00813423          	sd	s0,8(sp)
    800022cc:	01010413          	addi	s0,sp,16
    if (KThread::running) KThread::running->setSp(new_sp);
    800022d0:	00004797          	auipc	a5,0x4
    800022d4:	8007b783          	ld	a5,-2048(a5) # 80005ad0 <_GLOBAL_OFFSET_TABLE_+0x38>
    800022d8:	0007b783          	ld	a5,0(a5)
    800022dc:	00078463          	beqz	a5,800022e4 <set_sp+0x20>
    void setSp(uint64 new_sp) { sp = new_sp; }
    800022e0:	00a7b023          	sd	a0,0(a5)
}
    800022e4:	00813403          	ld	s0,8(sp)
    800022e8:	01010113          	addi	sp,sp,16
    800022ec:	00008067          	ret

00000000800022f0 <trap_dispatch>:

extern "C" void trap_dispatch(trap_frame* tf) {
    800022f0:	fd010113          	addi	sp,sp,-48
    800022f4:	02113423          	sd	ra,40(sp)
    800022f8:	02813023          	sd	s0,32(sp)
    800022fc:	00913c23          	sd	s1,24(sp)
    80002300:	01213823          	sd	s2,16(sp)
    80002304:	01313423          	sd	s3,8(sp)
    80002308:	01413023          	sd	s4,0(sp)
    8000230c:	03010413          	addi	s0,sp,48
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    80002310:	00053783          	ld	a5,0(a0)
    80002314:	fff00493          	li	s1,-1
    80002318:	0014d493          	srli	s1,s1,0x1
    8000231c:	0097f4b3          	and	s1,a5,s1

    if (tf->scause >> 63 == 0) {
    80002320:	2207c463          	bltz	a5,80002548 <trap_dispatch+0x258>
    80002324:	00050913          	mv	s2,a0
        asm volatile("li t0, 0x200");
    80002328:	20000293          	li	t0,512
        asm volatile("csrc sip, t0");
    8000232c:	1442b073          	csrc	sip,t0
        uint64 sepc;
        asm volatile("mv s0, %0" : : "r"(get_sp()));
    80002330:	00000097          	auipc	ra,0x0
    80002334:	f54080e7          	jalr	-172(ra) # 80002284 <get_sp>
    80002338:	00050413          	mv	s0,a0
        asm volatile("ld %0, 240(s0)" : "=r" (sepc));
    8000233c:	0f043783          	ld	a5,240(s0)
        sepc += 4;
    80002340:	00478793          	addi	a5,a5,4
        asm volatile("sd %0, 240(s0)" : : "r" (sepc));
    80002344:	0ef43823          	sd	a5,240(s0)

        switch (cause) {
    80002348:	00700793          	li	a5,7
    8000234c:	00f48c63          	beq	s1,a5,80002364 <trap_dispatch+0x74>
    80002350:	0297e263          	bltu	a5,s1,80002374 <trap_dispatch+0x84>
    80002354:	00200793          	li	a5,2
    80002358:	1cf48863          	beq	s1,a5,80002528 <trap_dispatch+0x238>
    8000235c:	00500793          	li	a5,5
    80002360:	1cf49c63          	bne	s1,a5,80002538 <trap_dispatch+0x248>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80002364:	06e00513          	li	a0,110
    80002368:	00002097          	auipc	ra,0x2
    8000236c:	324080e7          	jalr	804(ra) # 8000468c <__putc>
                break;
    80002370:	1e80006f          	j	80002558 <trap_dispatch+0x268>
        switch (cause) {
    80002374:	ff848493          	addi	s1,s1,-8
    80002378:	00100793          	li	a5,1
    8000237c:	1a97ee63          	bltu	a5,s1,80002538 <trap_dispatch+0x248>
                switch (tf->a0) {
    80002380:	00893783          	ld	a5,8(s2)
    80002384:	03100713          	li	a4,49
    80002388:	1cf76863          	bltu	a4,a5,80002558 <trap_dispatch+0x268>
    8000238c:	00279793          	slli	a5,a5,0x2
    80002390:	00003717          	auipc	a4,0x3
    80002394:	c9870713          	addi	a4,a4,-872 # 80005028 <CONSOLE_STATUS+0x18>
    80002398:	00e787b3          	add	a5,a5,a4
    8000239c:	0007a783          	lw	a5,0(a5)
    800023a0:	00e787b3          	add	a5,a5,a4
    800023a4:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    800023a8:	01093503          	ld	a0,16(s2)
    800023ac:	fffff097          	auipc	ra,0xfffff
    800023b0:	590080e7          	jalr	1424(ra) # 8000193c <_ZN15MemoryAllocator8memAllocEm>
    800023b4:	00a93423          	sd	a0,8(s2)
                        break;
    800023b8:	1a00006f          	j	80002558 <trap_dispatch+0x268>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    800023bc:	01093503          	ld	a0,16(s2)
    800023c0:	fffff097          	auipc	ra,0xfffff
    800023c4:	6ec080e7          	jalr	1772(ra) # 80001aac <_ZN15MemoryAllocator7memFreeEPv>
    800023c8:	00a93423          	sd	a0,8(s2)
                        break;
    800023cc:	18c0006f          	j	80002558 <trap_dispatch+0x268>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, MemoryAllocator::allocateStack());
    800023d0:	01093483          	ld	s1,16(s2)
    800023d4:	01893983          	ld	s3,24(s2)
    800023d8:	02093a03          	ld	s4,32(s2)
    800023dc:	fffff097          	auipc	ra,0xfffff
    800023e0:	690080e7          	jalr	1680(ra) # 80001a6c <_ZN15MemoryAllocator13allocateStackEv>
    800023e4:	00050693          	mv	a3,a0
    800023e8:	000a0613          	mv	a2,s4
    800023ec:	00098593          	mv	a1,s3
    800023f0:	00048513          	mv	a0,s1
    800023f4:	fffff097          	auipc	ra,0xfffff
    800023f8:	2d0080e7          	jalr	720(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    800023fc:	00a93423          	sd	a0,8(s2)
                        break;
    80002400:	1580006f          	j	80002558 <trap_dispatch+0x268>
                        tf->a0 = KThread::threadExit();
    80002404:	fffff097          	auipc	ra,0xfffff
    80002408:	244080e7          	jalr	580(ra) # 80001648 <_ZN7KThread10threadExitEv>
    8000240c:	00a93423          	sd	a0,8(s2)
                        break;
    80002410:	1480006f          	j	80002558 <trap_dispatch+0x268>
                        Scheduler::yield();
    80002414:	fffff097          	auipc	ra,0xfffff
    80002418:	418080e7          	jalr	1048(ra) # 8000182c <_ZN9Scheduler5yieldEv>
                        break;
    8000241c:	13c0006f          	j	80002558 <trap_dispatch+0x268>
                        tf->a0 = KSemaphore::semOpen((sem_t*)tf->a1, (unsigned)tf->a2);
    80002420:	01892583          	lw	a1,24(s2)
    80002424:	01093503          	ld	a0,16(s2)
    80002428:	fffff097          	auipc	ra,0xfffff
    8000242c:	760080e7          	jalr	1888(ra) # 80001b88 <_ZN10KSemaphore7semOpenEPP4_semj>
    80002430:	00a93423          	sd	a0,8(s2)
                        break;
    80002434:	1240006f          	j	80002558 <trap_dispatch+0x268>
                        tf->a0 = KSemaphore::semClose((sem_t)tf->a1);
    80002438:	01093503          	ld	a0,16(s2)
    8000243c:	fffff097          	auipc	ra,0xfffff
    80002440:	7b8080e7          	jalr	1976(ra) # 80001bf4 <_ZN10KSemaphore8semCloseEP4_sem>
    80002444:	00a93423          	sd	a0,8(s2)
                        break;
    80002448:	1100006f          	j	80002558 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    8000244c:	01093503          	ld	a0,16(s2)
    80002450:	00053703          	ld	a4,0(a0)
    80002454:	0000e7b7          	lui	a5,0xe
    80002458:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    8000245c:	00f71863          	bne	a4,a5,8000246c <trap_dispatch+0x17c>
    80002460:	fff00793          	li	a5,-1
    80002464:	00f93423          	sd	a5,8(s2)
    80002468:	0f00006f          	j	80002558 <trap_dispatch+0x268>
                            tf->a0 = sem->wait();
    8000246c:	00000097          	auipc	ra,0x0
    80002470:	848080e7          	jalr	-1976(ra) # 80001cb4 <_ZN10KSemaphore4waitEv>
    80002474:	00a93423          	sd	a0,8(s2)
    80002478:	0e00006f          	j	80002558 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    8000247c:	01093503          	ld	a0,16(s2)
    80002480:	00053703          	ld	a4,0(a0)
    80002484:	0000e7b7          	lui	a5,0xe
    80002488:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    8000248c:	00f71863          	bne	a4,a5,8000249c <trap_dispatch+0x1ac>
    80002490:	fff00793          	li	a5,-1
    80002494:	00f93423          	sd	a5,8(s2)
    80002498:	0c00006f          	j	80002558 <trap_dispatch+0x268>
                            tf->a0 = sem->signal();
    8000249c:	00000097          	auipc	ra,0x0
    800024a0:	970080e7          	jalr	-1680(ra) # 80001e0c <_ZN10KSemaphore6signalEv>
    800024a4:	00a93423          	sd	a0,8(s2)
    800024a8:	0b00006f          	j	80002558 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800024ac:	01093503          	ld	a0,16(s2)
    800024b0:	00053703          	ld	a4,0(a0)
    800024b4:	0000e7b7          	lui	a5,0xe
    800024b8:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800024bc:	00f71863          	bne	a4,a5,800024cc <trap_dispatch+0x1dc>
    800024c0:	fff00793          	li	a5,-1
    800024c4:	00f93423          	sd	a5,8(s2)
    800024c8:	0900006f          	j	80002558 <trap_dispatch+0x268>
                            tf->a0 = sem->waitN(tf->a2);
    800024cc:	01892583          	lw	a1,24(s2)
    800024d0:	00000097          	auipc	ra,0x0
    800024d4:	83c080e7          	jalr	-1988(ra) # 80001d0c <_ZN10KSemaphore5waitNEj>
    800024d8:	00a93423          	sd	a0,8(s2)
    800024dc:	07c0006f          	j	80002558 <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800024e0:	01093503          	ld	a0,16(s2)
    800024e4:	00053703          	ld	a4,0(a0)
    800024e8:	0000e7b7          	lui	a5,0xe
    800024ec:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800024f0:	00f71863          	bne	a4,a5,80002500 <trap_dispatch+0x210>
    800024f4:	fff00793          	li	a5,-1
    800024f8:	00f93423          	sd	a5,8(s2)
    800024fc:	05c0006f          	j	80002558 <trap_dispatch+0x268>
                            tf->a0 = sem->signalN(tf->a2);
    80002500:	01892583          	lw	a1,24(s2)
    80002504:	00000097          	auipc	ra,0x0
    80002508:	940080e7          	jalr	-1728(ra) # 80001e44 <_ZN10KSemaphore7signalNEj>
    8000250c:	00a93423          	sd	a0,8(s2)
    80002510:	0480006f          	j	80002558 <trap_dispatch+0x268>
                        tf->a0 = KThread::sleep(tf->a1);
    80002514:	01093503          	ld	a0,16(s2)
    80002518:	fffff097          	auipc	ra,0xfffff
    8000251c:	000080e7          	jalr	ra # 80001518 <_ZN7KThread5sleepEm>
    80002520:	00a93423          	sd	a0,8(s2)
                        break;
    80002524:	0340006f          	j	80002558 <trap_dispatch+0x268>
                __putc('f');
    80002528:	06600513          	li	a0,102
    8000252c:	00002097          	auipc	ra,0x2
    80002530:	160080e7          	jalr	352(ra) # 8000468c <__putc>
                break;
    80002534:	0240006f          	j	80002558 <trap_dispatch+0x268>
            default:
                __putc('d');
    80002538:	06400513          	li	a0,100
    8000253c:	00002097          	auipc	ra,0x2
    80002540:	150080e7          	jalr	336(ra) # 8000468c <__putc>
    80002544:	0140006f          	j	80002558 <trap_dispatch+0x268>
        }
    } else {
        if (cause == 1) {
    80002548:	00100793          	li	a5,1
    8000254c:	02f48663          	beq	s1,a5,80002578 <trap_dispatch+0x288>
            asm volatile("li t0, 0x2");
            asm volatile("csrc sip, t0");
            if (--KThread::timeLeft == 0) Scheduler::yield();
            KThread::tryWake();
        }
        if (cause == 9) {
    80002550:	00900793          	li	a5,9
    80002554:	04f48e63          	beq	s1,a5,800025b0 <trap_dispatch+0x2c0>
            asm volatile("csrc sip, t0");
            int id = plic_claim();
            plic_complete(id);
        }
    }
    80002558:	02813083          	ld	ra,40(sp)
    8000255c:	02013403          	ld	s0,32(sp)
    80002560:	01813483          	ld	s1,24(sp)
    80002564:	01013903          	ld	s2,16(sp)
    80002568:	00813983          	ld	s3,8(sp)
    8000256c:	00013a03          	ld	s4,0(sp)
    80002570:	03010113          	addi	sp,sp,48
    80002574:	00008067          	ret
            asm volatile("li t0, 0x2");
    80002578:	00200293          	li	t0,2
            asm volatile("csrc sip, t0");
    8000257c:	1442b073          	csrc	sip,t0
            if (--KThread::timeLeft == 0) Scheduler::yield();
    80002580:	00003717          	auipc	a4,0x3
    80002584:	54873703          	ld	a4,1352(a4) # 80005ac8 <_GLOBAL_OFFSET_TABLE_+0x30>
    80002588:	00073783          	ld	a5,0(a4)
    8000258c:	fff78793          	addi	a5,a5,-1
    80002590:	00f73023          	sd	a5,0(a4)
    80002594:	00078863          	beqz	a5,800025a4 <trap_dispatch+0x2b4>
            KThread::tryWake();
    80002598:	fffff097          	auipc	ra,0xfffff
    8000259c:	030080e7          	jalr	48(ra) # 800015c8 <_ZN7KThread7tryWakeEv>
    800025a0:	fb1ff06f          	j	80002550 <trap_dispatch+0x260>
            if (--KThread::timeLeft == 0) Scheduler::yield();
    800025a4:	fffff097          	auipc	ra,0xfffff
    800025a8:	288080e7          	jalr	648(ra) # 8000182c <_ZN9Scheduler5yieldEv>
    800025ac:	fedff06f          	j	80002598 <trap_dispatch+0x2a8>
            asm volatile("li t0, 0x200");
    800025b0:	20000293          	li	t0,512
            asm volatile("csrc sip, t0");
    800025b4:	1442b073          	csrc	sip,t0
            int id = plic_claim();
    800025b8:	00001097          	auipc	ra,0x1
    800025bc:	86c080e7          	jalr	-1940(ra) # 80002e24 <plic_claim>
            plic_complete(id);
    800025c0:	00001097          	auipc	ra,0x1
    800025c4:	89c080e7          	jalr	-1892(ra) # 80002e5c <plic_complete>
    800025c8:	f91ff06f          	j	80002558 <trap_dispatch+0x268>

00000000800025cc <start>:
    800025cc:	ff010113          	addi	sp,sp,-16
    800025d0:	00813423          	sd	s0,8(sp)
    800025d4:	01010413          	addi	s0,sp,16
    800025d8:	300027f3          	csrr	a5,mstatus
    800025dc:	ffffe737          	lui	a4,0xffffe
    800025e0:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff7a1f>
    800025e4:	00e7f7b3          	and	a5,a5,a4
    800025e8:	00001737          	lui	a4,0x1
    800025ec:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    800025f0:	00e7e7b3          	or	a5,a5,a4
    800025f4:	30079073          	csrw	mstatus,a5
    800025f8:	00000797          	auipc	a5,0x0
    800025fc:	16078793          	addi	a5,a5,352 # 80002758 <system_main>
    80002600:	34179073          	csrw	mepc,a5
    80002604:	00000793          	li	a5,0
    80002608:	18079073          	csrw	satp,a5
    8000260c:	000107b7          	lui	a5,0x10
    80002610:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80002614:	30279073          	csrw	medeleg,a5
    80002618:	30379073          	csrw	mideleg,a5
    8000261c:	104027f3          	csrr	a5,sie
    80002620:	2227e793          	ori	a5,a5,546
    80002624:	10479073          	csrw	sie,a5
    80002628:	fff00793          	li	a5,-1
    8000262c:	00a7d793          	srli	a5,a5,0xa
    80002630:	3b079073          	csrw	pmpaddr0,a5
    80002634:	00f00793          	li	a5,15
    80002638:	3a079073          	csrw	pmpcfg0,a5
    8000263c:	f14027f3          	csrr	a5,mhartid
    80002640:	0200c737          	lui	a4,0x200c
    80002644:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80002648:	0007869b          	sext.w	a3,a5
    8000264c:	00269713          	slli	a4,a3,0x2
    80002650:	000f4637          	lui	a2,0xf4
    80002654:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002658:	00d70733          	add	a4,a4,a3
    8000265c:	0037979b          	slliw	a5,a5,0x3
    80002660:	020046b7          	lui	a3,0x2004
    80002664:	00d787b3          	add	a5,a5,a3
    80002668:	00c585b3          	add	a1,a1,a2
    8000266c:	00371693          	slli	a3,a4,0x3
    80002670:	00003717          	auipc	a4,0x3
    80002674:	52070713          	addi	a4,a4,1312 # 80005b90 <timer_scratch>
    80002678:	00b7b023          	sd	a1,0(a5)
    8000267c:	00d70733          	add	a4,a4,a3
    80002680:	00f73c23          	sd	a5,24(a4)
    80002684:	02c73023          	sd	a2,32(a4)
    80002688:	34071073          	csrw	mscratch,a4
    8000268c:	00000797          	auipc	a5,0x0
    80002690:	6e478793          	addi	a5,a5,1764 # 80002d70 <timervec>
    80002694:	30579073          	csrw	mtvec,a5
    80002698:	300027f3          	csrr	a5,mstatus
    8000269c:	0087e793          	ori	a5,a5,8
    800026a0:	30079073          	csrw	mstatus,a5
    800026a4:	304027f3          	csrr	a5,mie
    800026a8:	0807e793          	ori	a5,a5,128
    800026ac:	30479073          	csrw	mie,a5
    800026b0:	f14027f3          	csrr	a5,mhartid
    800026b4:	0007879b          	sext.w	a5,a5
    800026b8:	00078213          	mv	tp,a5
    800026bc:	30200073          	mret
    800026c0:	00813403          	ld	s0,8(sp)
    800026c4:	01010113          	addi	sp,sp,16
    800026c8:	00008067          	ret

00000000800026cc <timerinit>:
    800026cc:	ff010113          	addi	sp,sp,-16
    800026d0:	00813423          	sd	s0,8(sp)
    800026d4:	01010413          	addi	s0,sp,16
    800026d8:	f14027f3          	csrr	a5,mhartid
    800026dc:	0200c737          	lui	a4,0x200c
    800026e0:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800026e4:	0007869b          	sext.w	a3,a5
    800026e8:	00269713          	slli	a4,a3,0x2
    800026ec:	000f4637          	lui	a2,0xf4
    800026f0:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800026f4:	00d70733          	add	a4,a4,a3
    800026f8:	0037979b          	slliw	a5,a5,0x3
    800026fc:	020046b7          	lui	a3,0x2004
    80002700:	00d787b3          	add	a5,a5,a3
    80002704:	00c585b3          	add	a1,a1,a2
    80002708:	00371693          	slli	a3,a4,0x3
    8000270c:	00003717          	auipc	a4,0x3
    80002710:	48470713          	addi	a4,a4,1156 # 80005b90 <timer_scratch>
    80002714:	00b7b023          	sd	a1,0(a5)
    80002718:	00d70733          	add	a4,a4,a3
    8000271c:	00f73c23          	sd	a5,24(a4)
    80002720:	02c73023          	sd	a2,32(a4)
    80002724:	34071073          	csrw	mscratch,a4
    80002728:	00000797          	auipc	a5,0x0
    8000272c:	64878793          	addi	a5,a5,1608 # 80002d70 <timervec>
    80002730:	30579073          	csrw	mtvec,a5
    80002734:	300027f3          	csrr	a5,mstatus
    80002738:	0087e793          	ori	a5,a5,8
    8000273c:	30079073          	csrw	mstatus,a5
    80002740:	304027f3          	csrr	a5,mie
    80002744:	0807e793          	ori	a5,a5,128
    80002748:	30479073          	csrw	mie,a5
    8000274c:	00813403          	ld	s0,8(sp)
    80002750:	01010113          	addi	sp,sp,16
    80002754:	00008067          	ret

0000000080002758 <system_main>:
    80002758:	fe010113          	addi	sp,sp,-32
    8000275c:	00813823          	sd	s0,16(sp)
    80002760:	00913423          	sd	s1,8(sp)
    80002764:	00113c23          	sd	ra,24(sp)
    80002768:	02010413          	addi	s0,sp,32
    8000276c:	00000097          	auipc	ra,0x0
    80002770:	0c4080e7          	jalr	196(ra) # 80002830 <cpuid>
    80002774:	00003497          	auipc	s1,0x3
    80002778:	37c48493          	addi	s1,s1,892 # 80005af0 <started>
    8000277c:	02050263          	beqz	a0,800027a0 <system_main+0x48>
    80002780:	0004a783          	lw	a5,0(s1)
    80002784:	0007879b          	sext.w	a5,a5
    80002788:	fe078ce3          	beqz	a5,80002780 <system_main+0x28>
    8000278c:	0ff0000f          	fence
    80002790:	00003517          	auipc	a0,0x3
    80002794:	99050513          	addi	a0,a0,-1648 # 80005120 <CONSOLE_STATUS+0x110>
    80002798:	00001097          	auipc	ra,0x1
    8000279c:	a74080e7          	jalr	-1420(ra) # 8000320c <panic>
    800027a0:	00001097          	auipc	ra,0x1
    800027a4:	9c8080e7          	jalr	-1592(ra) # 80003168 <consoleinit>
    800027a8:	00001097          	auipc	ra,0x1
    800027ac:	154080e7          	jalr	340(ra) # 800038fc <printfinit>
    800027b0:	00003517          	auipc	a0,0x3
    800027b4:	a5050513          	addi	a0,a0,-1456 # 80005200 <CONSOLE_STATUS+0x1f0>
    800027b8:	00001097          	auipc	ra,0x1
    800027bc:	ab0080e7          	jalr	-1360(ra) # 80003268 <__printf>
    800027c0:	00003517          	auipc	a0,0x3
    800027c4:	93050513          	addi	a0,a0,-1744 # 800050f0 <CONSOLE_STATUS+0xe0>
    800027c8:	00001097          	auipc	ra,0x1
    800027cc:	aa0080e7          	jalr	-1376(ra) # 80003268 <__printf>
    800027d0:	00003517          	auipc	a0,0x3
    800027d4:	a3050513          	addi	a0,a0,-1488 # 80005200 <CONSOLE_STATUS+0x1f0>
    800027d8:	00001097          	auipc	ra,0x1
    800027dc:	a90080e7          	jalr	-1392(ra) # 80003268 <__printf>
    800027e0:	00001097          	auipc	ra,0x1
    800027e4:	4a8080e7          	jalr	1192(ra) # 80003c88 <kinit>
    800027e8:	00000097          	auipc	ra,0x0
    800027ec:	148080e7          	jalr	328(ra) # 80002930 <trapinit>
    800027f0:	00000097          	auipc	ra,0x0
    800027f4:	16c080e7          	jalr	364(ra) # 8000295c <trapinithart>
    800027f8:	00000097          	auipc	ra,0x0
    800027fc:	5b8080e7          	jalr	1464(ra) # 80002db0 <plicinit>
    80002800:	00000097          	auipc	ra,0x0
    80002804:	5d8080e7          	jalr	1496(ra) # 80002dd8 <plicinithart>
    80002808:	00000097          	auipc	ra,0x0
    8000280c:	078080e7          	jalr	120(ra) # 80002880 <userinit>
    80002810:	0ff0000f          	fence
    80002814:	00100793          	li	a5,1
    80002818:	00003517          	auipc	a0,0x3
    8000281c:	8f050513          	addi	a0,a0,-1808 # 80005108 <CONSOLE_STATUS+0xf8>
    80002820:	00f4a023          	sw	a5,0(s1)
    80002824:	00001097          	auipc	ra,0x1
    80002828:	a44080e7          	jalr	-1468(ra) # 80003268 <__printf>
    8000282c:	0000006f          	j	8000282c <system_main+0xd4>

0000000080002830 <cpuid>:
    80002830:	ff010113          	addi	sp,sp,-16
    80002834:	00813423          	sd	s0,8(sp)
    80002838:	01010413          	addi	s0,sp,16
    8000283c:	00020513          	mv	a0,tp
    80002840:	00813403          	ld	s0,8(sp)
    80002844:	0005051b          	sext.w	a0,a0
    80002848:	01010113          	addi	sp,sp,16
    8000284c:	00008067          	ret

0000000080002850 <mycpu>:
    80002850:	ff010113          	addi	sp,sp,-16
    80002854:	00813423          	sd	s0,8(sp)
    80002858:	01010413          	addi	s0,sp,16
    8000285c:	00020793          	mv	a5,tp
    80002860:	00813403          	ld	s0,8(sp)
    80002864:	0007879b          	sext.w	a5,a5
    80002868:	00779793          	slli	a5,a5,0x7
    8000286c:	00004517          	auipc	a0,0x4
    80002870:	35450513          	addi	a0,a0,852 # 80006bc0 <cpus>
    80002874:	00f50533          	add	a0,a0,a5
    80002878:	01010113          	addi	sp,sp,16
    8000287c:	00008067          	ret

0000000080002880 <userinit>:
    80002880:	ff010113          	addi	sp,sp,-16
    80002884:	00813423          	sd	s0,8(sp)
    80002888:	01010413          	addi	s0,sp,16
    8000288c:	00813403          	ld	s0,8(sp)
    80002890:	01010113          	addi	sp,sp,16
    80002894:	00000317          	auipc	t1,0x0
    80002898:	94830067          	jr	-1720(t1) # 800021dc <main>

000000008000289c <either_copyout>:
    8000289c:	ff010113          	addi	sp,sp,-16
    800028a0:	00813023          	sd	s0,0(sp)
    800028a4:	00113423          	sd	ra,8(sp)
    800028a8:	01010413          	addi	s0,sp,16
    800028ac:	02051663          	bnez	a0,800028d8 <either_copyout+0x3c>
    800028b0:	00058513          	mv	a0,a1
    800028b4:	00060593          	mv	a1,a2
    800028b8:	0006861b          	sext.w	a2,a3
    800028bc:	00002097          	auipc	ra,0x2
    800028c0:	c58080e7          	jalr	-936(ra) # 80004514 <__memmove>
    800028c4:	00813083          	ld	ra,8(sp)
    800028c8:	00013403          	ld	s0,0(sp)
    800028cc:	00000513          	li	a0,0
    800028d0:	01010113          	addi	sp,sp,16
    800028d4:	00008067          	ret
    800028d8:	00003517          	auipc	a0,0x3
    800028dc:	87050513          	addi	a0,a0,-1936 # 80005148 <CONSOLE_STATUS+0x138>
    800028e0:	00001097          	auipc	ra,0x1
    800028e4:	92c080e7          	jalr	-1748(ra) # 8000320c <panic>

00000000800028e8 <either_copyin>:
    800028e8:	ff010113          	addi	sp,sp,-16
    800028ec:	00813023          	sd	s0,0(sp)
    800028f0:	00113423          	sd	ra,8(sp)
    800028f4:	01010413          	addi	s0,sp,16
    800028f8:	02059463          	bnez	a1,80002920 <either_copyin+0x38>
    800028fc:	00060593          	mv	a1,a2
    80002900:	0006861b          	sext.w	a2,a3
    80002904:	00002097          	auipc	ra,0x2
    80002908:	c10080e7          	jalr	-1008(ra) # 80004514 <__memmove>
    8000290c:	00813083          	ld	ra,8(sp)
    80002910:	00013403          	ld	s0,0(sp)
    80002914:	00000513          	li	a0,0
    80002918:	01010113          	addi	sp,sp,16
    8000291c:	00008067          	ret
    80002920:	00003517          	auipc	a0,0x3
    80002924:	85050513          	addi	a0,a0,-1968 # 80005170 <CONSOLE_STATUS+0x160>
    80002928:	00001097          	auipc	ra,0x1
    8000292c:	8e4080e7          	jalr	-1820(ra) # 8000320c <panic>

0000000080002930 <trapinit>:
    80002930:	ff010113          	addi	sp,sp,-16
    80002934:	00813423          	sd	s0,8(sp)
    80002938:	01010413          	addi	s0,sp,16
    8000293c:	00813403          	ld	s0,8(sp)
    80002940:	00003597          	auipc	a1,0x3
    80002944:	85858593          	addi	a1,a1,-1960 # 80005198 <CONSOLE_STATUS+0x188>
    80002948:	00004517          	auipc	a0,0x4
    8000294c:	2f850513          	addi	a0,a0,760 # 80006c40 <tickslock>
    80002950:	01010113          	addi	sp,sp,16
    80002954:	00001317          	auipc	t1,0x1
    80002958:	5c430067          	jr	1476(t1) # 80003f18 <initlock>

000000008000295c <trapinithart>:
    8000295c:	ff010113          	addi	sp,sp,-16
    80002960:	00813423          	sd	s0,8(sp)
    80002964:	01010413          	addi	s0,sp,16
    80002968:	00000797          	auipc	a5,0x0
    8000296c:	2f878793          	addi	a5,a5,760 # 80002c60 <kernelvec>
    80002970:	10579073          	csrw	stvec,a5
    80002974:	00813403          	ld	s0,8(sp)
    80002978:	01010113          	addi	sp,sp,16
    8000297c:	00008067          	ret

0000000080002980 <usertrap>:
    80002980:	ff010113          	addi	sp,sp,-16
    80002984:	00813423          	sd	s0,8(sp)
    80002988:	01010413          	addi	s0,sp,16
    8000298c:	00813403          	ld	s0,8(sp)
    80002990:	01010113          	addi	sp,sp,16
    80002994:	00008067          	ret

0000000080002998 <usertrapret>:
    80002998:	ff010113          	addi	sp,sp,-16
    8000299c:	00813423          	sd	s0,8(sp)
    800029a0:	01010413          	addi	s0,sp,16
    800029a4:	00813403          	ld	s0,8(sp)
    800029a8:	01010113          	addi	sp,sp,16
    800029ac:	00008067          	ret

00000000800029b0 <kerneltrap>:
    800029b0:	fe010113          	addi	sp,sp,-32
    800029b4:	00813823          	sd	s0,16(sp)
    800029b8:	00113c23          	sd	ra,24(sp)
    800029bc:	00913423          	sd	s1,8(sp)
    800029c0:	02010413          	addi	s0,sp,32
    800029c4:	142025f3          	csrr	a1,scause
    800029c8:	100027f3          	csrr	a5,sstatus
    800029cc:	0027f793          	andi	a5,a5,2
    800029d0:	10079c63          	bnez	a5,80002ae8 <kerneltrap+0x138>
    800029d4:	142027f3          	csrr	a5,scause
    800029d8:	0207ce63          	bltz	a5,80002a14 <kerneltrap+0x64>
    800029dc:	00003517          	auipc	a0,0x3
    800029e0:	80450513          	addi	a0,a0,-2044 # 800051e0 <CONSOLE_STATUS+0x1d0>
    800029e4:	00001097          	auipc	ra,0x1
    800029e8:	884080e7          	jalr	-1916(ra) # 80003268 <__printf>
    800029ec:	141025f3          	csrr	a1,sepc
    800029f0:	14302673          	csrr	a2,stval
    800029f4:	00002517          	auipc	a0,0x2
    800029f8:	7fc50513          	addi	a0,a0,2044 # 800051f0 <CONSOLE_STATUS+0x1e0>
    800029fc:	00001097          	auipc	ra,0x1
    80002a00:	86c080e7          	jalr	-1940(ra) # 80003268 <__printf>
    80002a04:	00003517          	auipc	a0,0x3
    80002a08:	80450513          	addi	a0,a0,-2044 # 80005208 <CONSOLE_STATUS+0x1f8>
    80002a0c:	00001097          	auipc	ra,0x1
    80002a10:	800080e7          	jalr	-2048(ra) # 8000320c <panic>
    80002a14:	0ff7f713          	andi	a4,a5,255
    80002a18:	00900693          	li	a3,9
    80002a1c:	04d70063          	beq	a4,a3,80002a5c <kerneltrap+0xac>
    80002a20:	fff00713          	li	a4,-1
    80002a24:	03f71713          	slli	a4,a4,0x3f
    80002a28:	00170713          	addi	a4,a4,1
    80002a2c:	fae798e3          	bne	a5,a4,800029dc <kerneltrap+0x2c>
    80002a30:	00000097          	auipc	ra,0x0
    80002a34:	e00080e7          	jalr	-512(ra) # 80002830 <cpuid>
    80002a38:	06050663          	beqz	a0,80002aa4 <kerneltrap+0xf4>
    80002a3c:	144027f3          	csrr	a5,sip
    80002a40:	ffd7f793          	andi	a5,a5,-3
    80002a44:	14479073          	csrw	sip,a5
    80002a48:	01813083          	ld	ra,24(sp)
    80002a4c:	01013403          	ld	s0,16(sp)
    80002a50:	00813483          	ld	s1,8(sp)
    80002a54:	02010113          	addi	sp,sp,32
    80002a58:	00008067          	ret
    80002a5c:	00000097          	auipc	ra,0x0
    80002a60:	3c8080e7          	jalr	968(ra) # 80002e24 <plic_claim>
    80002a64:	00a00793          	li	a5,10
    80002a68:	00050493          	mv	s1,a0
    80002a6c:	06f50863          	beq	a0,a5,80002adc <kerneltrap+0x12c>
    80002a70:	fc050ce3          	beqz	a0,80002a48 <kerneltrap+0x98>
    80002a74:	00050593          	mv	a1,a0
    80002a78:	00002517          	auipc	a0,0x2
    80002a7c:	74850513          	addi	a0,a0,1864 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80002a80:	00000097          	auipc	ra,0x0
    80002a84:	7e8080e7          	jalr	2024(ra) # 80003268 <__printf>
    80002a88:	01013403          	ld	s0,16(sp)
    80002a8c:	01813083          	ld	ra,24(sp)
    80002a90:	00048513          	mv	a0,s1
    80002a94:	00813483          	ld	s1,8(sp)
    80002a98:	02010113          	addi	sp,sp,32
    80002a9c:	00000317          	auipc	t1,0x0
    80002aa0:	3c030067          	jr	960(t1) # 80002e5c <plic_complete>
    80002aa4:	00004517          	auipc	a0,0x4
    80002aa8:	19c50513          	addi	a0,a0,412 # 80006c40 <tickslock>
    80002aac:	00001097          	auipc	ra,0x1
    80002ab0:	490080e7          	jalr	1168(ra) # 80003f3c <acquire>
    80002ab4:	00003717          	auipc	a4,0x3
    80002ab8:	04070713          	addi	a4,a4,64 # 80005af4 <ticks>
    80002abc:	00072783          	lw	a5,0(a4)
    80002ac0:	00004517          	auipc	a0,0x4
    80002ac4:	18050513          	addi	a0,a0,384 # 80006c40 <tickslock>
    80002ac8:	0017879b          	addiw	a5,a5,1
    80002acc:	00f72023          	sw	a5,0(a4)
    80002ad0:	00001097          	auipc	ra,0x1
    80002ad4:	538080e7          	jalr	1336(ra) # 80004008 <release>
    80002ad8:	f65ff06f          	j	80002a3c <kerneltrap+0x8c>
    80002adc:	00001097          	auipc	ra,0x1
    80002ae0:	094080e7          	jalr	148(ra) # 80003b70 <uartintr>
    80002ae4:	fa5ff06f          	j	80002a88 <kerneltrap+0xd8>
    80002ae8:	00002517          	auipc	a0,0x2
    80002aec:	6b850513          	addi	a0,a0,1720 # 800051a0 <CONSOLE_STATUS+0x190>
    80002af0:	00000097          	auipc	ra,0x0
    80002af4:	71c080e7          	jalr	1820(ra) # 8000320c <panic>

0000000080002af8 <clockintr>:
    80002af8:	fe010113          	addi	sp,sp,-32
    80002afc:	00813823          	sd	s0,16(sp)
    80002b00:	00913423          	sd	s1,8(sp)
    80002b04:	00113c23          	sd	ra,24(sp)
    80002b08:	02010413          	addi	s0,sp,32
    80002b0c:	00004497          	auipc	s1,0x4
    80002b10:	13448493          	addi	s1,s1,308 # 80006c40 <tickslock>
    80002b14:	00048513          	mv	a0,s1
    80002b18:	00001097          	auipc	ra,0x1
    80002b1c:	424080e7          	jalr	1060(ra) # 80003f3c <acquire>
    80002b20:	00003717          	auipc	a4,0x3
    80002b24:	fd470713          	addi	a4,a4,-44 # 80005af4 <ticks>
    80002b28:	00072783          	lw	a5,0(a4)
    80002b2c:	01013403          	ld	s0,16(sp)
    80002b30:	01813083          	ld	ra,24(sp)
    80002b34:	00048513          	mv	a0,s1
    80002b38:	0017879b          	addiw	a5,a5,1
    80002b3c:	00813483          	ld	s1,8(sp)
    80002b40:	00f72023          	sw	a5,0(a4)
    80002b44:	02010113          	addi	sp,sp,32
    80002b48:	00001317          	auipc	t1,0x1
    80002b4c:	4c030067          	jr	1216(t1) # 80004008 <release>

0000000080002b50 <devintr>:
    80002b50:	142027f3          	csrr	a5,scause
    80002b54:	00000513          	li	a0,0
    80002b58:	0007c463          	bltz	a5,80002b60 <devintr+0x10>
    80002b5c:	00008067          	ret
    80002b60:	fe010113          	addi	sp,sp,-32
    80002b64:	00813823          	sd	s0,16(sp)
    80002b68:	00113c23          	sd	ra,24(sp)
    80002b6c:	00913423          	sd	s1,8(sp)
    80002b70:	02010413          	addi	s0,sp,32
    80002b74:	0ff7f713          	andi	a4,a5,255
    80002b78:	00900693          	li	a3,9
    80002b7c:	04d70c63          	beq	a4,a3,80002bd4 <devintr+0x84>
    80002b80:	fff00713          	li	a4,-1
    80002b84:	03f71713          	slli	a4,a4,0x3f
    80002b88:	00170713          	addi	a4,a4,1
    80002b8c:	00e78c63          	beq	a5,a4,80002ba4 <devintr+0x54>
    80002b90:	01813083          	ld	ra,24(sp)
    80002b94:	01013403          	ld	s0,16(sp)
    80002b98:	00813483          	ld	s1,8(sp)
    80002b9c:	02010113          	addi	sp,sp,32
    80002ba0:	00008067          	ret
    80002ba4:	00000097          	auipc	ra,0x0
    80002ba8:	c8c080e7          	jalr	-884(ra) # 80002830 <cpuid>
    80002bac:	06050663          	beqz	a0,80002c18 <devintr+0xc8>
    80002bb0:	144027f3          	csrr	a5,sip
    80002bb4:	ffd7f793          	andi	a5,a5,-3
    80002bb8:	14479073          	csrw	sip,a5
    80002bbc:	01813083          	ld	ra,24(sp)
    80002bc0:	01013403          	ld	s0,16(sp)
    80002bc4:	00813483          	ld	s1,8(sp)
    80002bc8:	00200513          	li	a0,2
    80002bcc:	02010113          	addi	sp,sp,32
    80002bd0:	00008067          	ret
    80002bd4:	00000097          	auipc	ra,0x0
    80002bd8:	250080e7          	jalr	592(ra) # 80002e24 <plic_claim>
    80002bdc:	00a00793          	li	a5,10
    80002be0:	00050493          	mv	s1,a0
    80002be4:	06f50663          	beq	a0,a5,80002c50 <devintr+0x100>
    80002be8:	00100513          	li	a0,1
    80002bec:	fa0482e3          	beqz	s1,80002b90 <devintr+0x40>
    80002bf0:	00048593          	mv	a1,s1
    80002bf4:	00002517          	auipc	a0,0x2
    80002bf8:	5cc50513          	addi	a0,a0,1484 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80002bfc:	00000097          	auipc	ra,0x0
    80002c00:	66c080e7          	jalr	1644(ra) # 80003268 <__printf>
    80002c04:	00048513          	mv	a0,s1
    80002c08:	00000097          	auipc	ra,0x0
    80002c0c:	254080e7          	jalr	596(ra) # 80002e5c <plic_complete>
    80002c10:	00100513          	li	a0,1
    80002c14:	f7dff06f          	j	80002b90 <devintr+0x40>
    80002c18:	00004517          	auipc	a0,0x4
    80002c1c:	02850513          	addi	a0,a0,40 # 80006c40 <tickslock>
    80002c20:	00001097          	auipc	ra,0x1
    80002c24:	31c080e7          	jalr	796(ra) # 80003f3c <acquire>
    80002c28:	00003717          	auipc	a4,0x3
    80002c2c:	ecc70713          	addi	a4,a4,-308 # 80005af4 <ticks>
    80002c30:	00072783          	lw	a5,0(a4)
    80002c34:	00004517          	auipc	a0,0x4
    80002c38:	00c50513          	addi	a0,a0,12 # 80006c40 <tickslock>
    80002c3c:	0017879b          	addiw	a5,a5,1
    80002c40:	00f72023          	sw	a5,0(a4)
    80002c44:	00001097          	auipc	ra,0x1
    80002c48:	3c4080e7          	jalr	964(ra) # 80004008 <release>
    80002c4c:	f65ff06f          	j	80002bb0 <devintr+0x60>
    80002c50:	00001097          	auipc	ra,0x1
    80002c54:	f20080e7          	jalr	-224(ra) # 80003b70 <uartintr>
    80002c58:	fadff06f          	j	80002c04 <devintr+0xb4>
    80002c5c:	0000                	unimp
	...

0000000080002c60 <kernelvec>:
    80002c60:	f0010113          	addi	sp,sp,-256
    80002c64:	00113023          	sd	ra,0(sp)
    80002c68:	00213423          	sd	sp,8(sp)
    80002c6c:	00313823          	sd	gp,16(sp)
    80002c70:	00413c23          	sd	tp,24(sp)
    80002c74:	02513023          	sd	t0,32(sp)
    80002c78:	02613423          	sd	t1,40(sp)
    80002c7c:	02713823          	sd	t2,48(sp)
    80002c80:	02813c23          	sd	s0,56(sp)
    80002c84:	04913023          	sd	s1,64(sp)
    80002c88:	04a13423          	sd	a0,72(sp)
    80002c8c:	04b13823          	sd	a1,80(sp)
    80002c90:	04c13c23          	sd	a2,88(sp)
    80002c94:	06d13023          	sd	a3,96(sp)
    80002c98:	06e13423          	sd	a4,104(sp)
    80002c9c:	06f13823          	sd	a5,112(sp)
    80002ca0:	07013c23          	sd	a6,120(sp)
    80002ca4:	09113023          	sd	a7,128(sp)
    80002ca8:	09213423          	sd	s2,136(sp)
    80002cac:	09313823          	sd	s3,144(sp)
    80002cb0:	09413c23          	sd	s4,152(sp)
    80002cb4:	0b513023          	sd	s5,160(sp)
    80002cb8:	0b613423          	sd	s6,168(sp)
    80002cbc:	0b713823          	sd	s7,176(sp)
    80002cc0:	0b813c23          	sd	s8,184(sp)
    80002cc4:	0d913023          	sd	s9,192(sp)
    80002cc8:	0da13423          	sd	s10,200(sp)
    80002ccc:	0db13823          	sd	s11,208(sp)
    80002cd0:	0dc13c23          	sd	t3,216(sp)
    80002cd4:	0fd13023          	sd	t4,224(sp)
    80002cd8:	0fe13423          	sd	t5,232(sp)
    80002cdc:	0ff13823          	sd	t6,240(sp)
    80002ce0:	cd1ff0ef          	jal	ra,800029b0 <kerneltrap>
    80002ce4:	00013083          	ld	ra,0(sp)
    80002ce8:	00813103          	ld	sp,8(sp)
    80002cec:	01013183          	ld	gp,16(sp)
    80002cf0:	02013283          	ld	t0,32(sp)
    80002cf4:	02813303          	ld	t1,40(sp)
    80002cf8:	03013383          	ld	t2,48(sp)
    80002cfc:	03813403          	ld	s0,56(sp)
    80002d00:	04013483          	ld	s1,64(sp)
    80002d04:	04813503          	ld	a0,72(sp)
    80002d08:	05013583          	ld	a1,80(sp)
    80002d0c:	05813603          	ld	a2,88(sp)
    80002d10:	06013683          	ld	a3,96(sp)
    80002d14:	06813703          	ld	a4,104(sp)
    80002d18:	07013783          	ld	a5,112(sp)
    80002d1c:	07813803          	ld	a6,120(sp)
    80002d20:	08013883          	ld	a7,128(sp)
    80002d24:	08813903          	ld	s2,136(sp)
    80002d28:	09013983          	ld	s3,144(sp)
    80002d2c:	09813a03          	ld	s4,152(sp)
    80002d30:	0a013a83          	ld	s5,160(sp)
    80002d34:	0a813b03          	ld	s6,168(sp)
    80002d38:	0b013b83          	ld	s7,176(sp)
    80002d3c:	0b813c03          	ld	s8,184(sp)
    80002d40:	0c013c83          	ld	s9,192(sp)
    80002d44:	0c813d03          	ld	s10,200(sp)
    80002d48:	0d013d83          	ld	s11,208(sp)
    80002d4c:	0d813e03          	ld	t3,216(sp)
    80002d50:	0e013e83          	ld	t4,224(sp)
    80002d54:	0e813f03          	ld	t5,232(sp)
    80002d58:	0f013f83          	ld	t6,240(sp)
    80002d5c:	10010113          	addi	sp,sp,256
    80002d60:	10200073          	sret
    80002d64:	00000013          	nop
    80002d68:	00000013          	nop
    80002d6c:	00000013          	nop

0000000080002d70 <timervec>:
    80002d70:	34051573          	csrrw	a0,mscratch,a0
    80002d74:	00b53023          	sd	a1,0(a0)
    80002d78:	00c53423          	sd	a2,8(a0)
    80002d7c:	00d53823          	sd	a3,16(a0)
    80002d80:	01853583          	ld	a1,24(a0)
    80002d84:	02053603          	ld	a2,32(a0)
    80002d88:	0005b683          	ld	a3,0(a1)
    80002d8c:	00c686b3          	add	a3,a3,a2
    80002d90:	00d5b023          	sd	a3,0(a1)
    80002d94:	00200593          	li	a1,2
    80002d98:	14459073          	csrw	sip,a1
    80002d9c:	01053683          	ld	a3,16(a0)
    80002da0:	00853603          	ld	a2,8(a0)
    80002da4:	00053583          	ld	a1,0(a0)
    80002da8:	34051573          	csrrw	a0,mscratch,a0
    80002dac:	30200073          	mret

0000000080002db0 <plicinit>:
    80002db0:	ff010113          	addi	sp,sp,-16
    80002db4:	00813423          	sd	s0,8(sp)
    80002db8:	01010413          	addi	s0,sp,16
    80002dbc:	00813403          	ld	s0,8(sp)
    80002dc0:	0c0007b7          	lui	a5,0xc000
    80002dc4:	00100713          	li	a4,1
    80002dc8:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80002dcc:	00e7a223          	sw	a4,4(a5)
    80002dd0:	01010113          	addi	sp,sp,16
    80002dd4:	00008067          	ret

0000000080002dd8 <plicinithart>:
    80002dd8:	ff010113          	addi	sp,sp,-16
    80002ddc:	00813023          	sd	s0,0(sp)
    80002de0:	00113423          	sd	ra,8(sp)
    80002de4:	01010413          	addi	s0,sp,16
    80002de8:	00000097          	auipc	ra,0x0
    80002dec:	a48080e7          	jalr	-1464(ra) # 80002830 <cpuid>
    80002df0:	0085171b          	slliw	a4,a0,0x8
    80002df4:	0c0027b7          	lui	a5,0xc002
    80002df8:	00e787b3          	add	a5,a5,a4
    80002dfc:	40200713          	li	a4,1026
    80002e00:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80002e04:	00813083          	ld	ra,8(sp)
    80002e08:	00013403          	ld	s0,0(sp)
    80002e0c:	00d5151b          	slliw	a0,a0,0xd
    80002e10:	0c2017b7          	lui	a5,0xc201
    80002e14:	00a78533          	add	a0,a5,a0
    80002e18:	00052023          	sw	zero,0(a0)
    80002e1c:	01010113          	addi	sp,sp,16
    80002e20:	00008067          	ret

0000000080002e24 <plic_claim>:
    80002e24:	ff010113          	addi	sp,sp,-16
    80002e28:	00813023          	sd	s0,0(sp)
    80002e2c:	00113423          	sd	ra,8(sp)
    80002e30:	01010413          	addi	s0,sp,16
    80002e34:	00000097          	auipc	ra,0x0
    80002e38:	9fc080e7          	jalr	-1540(ra) # 80002830 <cpuid>
    80002e3c:	00813083          	ld	ra,8(sp)
    80002e40:	00013403          	ld	s0,0(sp)
    80002e44:	00d5151b          	slliw	a0,a0,0xd
    80002e48:	0c2017b7          	lui	a5,0xc201
    80002e4c:	00a78533          	add	a0,a5,a0
    80002e50:	00452503          	lw	a0,4(a0)
    80002e54:	01010113          	addi	sp,sp,16
    80002e58:	00008067          	ret

0000000080002e5c <plic_complete>:
    80002e5c:	fe010113          	addi	sp,sp,-32
    80002e60:	00813823          	sd	s0,16(sp)
    80002e64:	00913423          	sd	s1,8(sp)
    80002e68:	00113c23          	sd	ra,24(sp)
    80002e6c:	02010413          	addi	s0,sp,32
    80002e70:	00050493          	mv	s1,a0
    80002e74:	00000097          	auipc	ra,0x0
    80002e78:	9bc080e7          	jalr	-1604(ra) # 80002830 <cpuid>
    80002e7c:	01813083          	ld	ra,24(sp)
    80002e80:	01013403          	ld	s0,16(sp)
    80002e84:	00d5179b          	slliw	a5,a0,0xd
    80002e88:	0c201737          	lui	a4,0xc201
    80002e8c:	00f707b3          	add	a5,a4,a5
    80002e90:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80002e94:	00813483          	ld	s1,8(sp)
    80002e98:	02010113          	addi	sp,sp,32
    80002e9c:	00008067          	ret

0000000080002ea0 <consolewrite>:
    80002ea0:	fb010113          	addi	sp,sp,-80
    80002ea4:	04813023          	sd	s0,64(sp)
    80002ea8:	04113423          	sd	ra,72(sp)
    80002eac:	02913c23          	sd	s1,56(sp)
    80002eb0:	03213823          	sd	s2,48(sp)
    80002eb4:	03313423          	sd	s3,40(sp)
    80002eb8:	03413023          	sd	s4,32(sp)
    80002ebc:	01513c23          	sd	s5,24(sp)
    80002ec0:	05010413          	addi	s0,sp,80
    80002ec4:	06c05c63          	blez	a2,80002f3c <consolewrite+0x9c>
    80002ec8:	00060993          	mv	s3,a2
    80002ecc:	00050a13          	mv	s4,a0
    80002ed0:	00058493          	mv	s1,a1
    80002ed4:	00000913          	li	s2,0
    80002ed8:	fff00a93          	li	s5,-1
    80002edc:	01c0006f          	j	80002ef8 <consolewrite+0x58>
    80002ee0:	fbf44503          	lbu	a0,-65(s0)
    80002ee4:	0019091b          	addiw	s2,s2,1
    80002ee8:	00148493          	addi	s1,s1,1
    80002eec:	00001097          	auipc	ra,0x1
    80002ef0:	a9c080e7          	jalr	-1380(ra) # 80003988 <uartputc>
    80002ef4:	03298063          	beq	s3,s2,80002f14 <consolewrite+0x74>
    80002ef8:	00048613          	mv	a2,s1
    80002efc:	00100693          	li	a3,1
    80002f00:	000a0593          	mv	a1,s4
    80002f04:	fbf40513          	addi	a0,s0,-65
    80002f08:	00000097          	auipc	ra,0x0
    80002f0c:	9e0080e7          	jalr	-1568(ra) # 800028e8 <either_copyin>
    80002f10:	fd5518e3          	bne	a0,s5,80002ee0 <consolewrite+0x40>
    80002f14:	04813083          	ld	ra,72(sp)
    80002f18:	04013403          	ld	s0,64(sp)
    80002f1c:	03813483          	ld	s1,56(sp)
    80002f20:	02813983          	ld	s3,40(sp)
    80002f24:	02013a03          	ld	s4,32(sp)
    80002f28:	01813a83          	ld	s5,24(sp)
    80002f2c:	00090513          	mv	a0,s2
    80002f30:	03013903          	ld	s2,48(sp)
    80002f34:	05010113          	addi	sp,sp,80
    80002f38:	00008067          	ret
    80002f3c:	00000913          	li	s2,0
    80002f40:	fd5ff06f          	j	80002f14 <consolewrite+0x74>

0000000080002f44 <consoleread>:
    80002f44:	f9010113          	addi	sp,sp,-112
    80002f48:	06813023          	sd	s0,96(sp)
    80002f4c:	04913c23          	sd	s1,88(sp)
    80002f50:	05213823          	sd	s2,80(sp)
    80002f54:	05313423          	sd	s3,72(sp)
    80002f58:	05413023          	sd	s4,64(sp)
    80002f5c:	03513c23          	sd	s5,56(sp)
    80002f60:	03613823          	sd	s6,48(sp)
    80002f64:	03713423          	sd	s7,40(sp)
    80002f68:	03813023          	sd	s8,32(sp)
    80002f6c:	06113423          	sd	ra,104(sp)
    80002f70:	01913c23          	sd	s9,24(sp)
    80002f74:	07010413          	addi	s0,sp,112
    80002f78:	00060b93          	mv	s7,a2
    80002f7c:	00050913          	mv	s2,a0
    80002f80:	00058c13          	mv	s8,a1
    80002f84:	00060b1b          	sext.w	s6,a2
    80002f88:	00004497          	auipc	s1,0x4
    80002f8c:	cd048493          	addi	s1,s1,-816 # 80006c58 <cons>
    80002f90:	00400993          	li	s3,4
    80002f94:	fff00a13          	li	s4,-1
    80002f98:	00a00a93          	li	s5,10
    80002f9c:	05705e63          	blez	s7,80002ff8 <consoleread+0xb4>
    80002fa0:	09c4a703          	lw	a4,156(s1)
    80002fa4:	0984a783          	lw	a5,152(s1)
    80002fa8:	0007071b          	sext.w	a4,a4
    80002fac:	08e78463          	beq	a5,a4,80003034 <consoleread+0xf0>
    80002fb0:	07f7f713          	andi	a4,a5,127
    80002fb4:	00e48733          	add	a4,s1,a4
    80002fb8:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80002fbc:	0017869b          	addiw	a3,a5,1
    80002fc0:	08d4ac23          	sw	a3,152(s1)
    80002fc4:	00070c9b          	sext.w	s9,a4
    80002fc8:	0b370663          	beq	a4,s3,80003074 <consoleread+0x130>
    80002fcc:	00100693          	li	a3,1
    80002fd0:	f9f40613          	addi	a2,s0,-97
    80002fd4:	000c0593          	mv	a1,s8
    80002fd8:	00090513          	mv	a0,s2
    80002fdc:	f8e40fa3          	sb	a4,-97(s0)
    80002fe0:	00000097          	auipc	ra,0x0
    80002fe4:	8bc080e7          	jalr	-1860(ra) # 8000289c <either_copyout>
    80002fe8:	01450863          	beq	a0,s4,80002ff8 <consoleread+0xb4>
    80002fec:	001c0c13          	addi	s8,s8,1
    80002ff0:	fffb8b9b          	addiw	s7,s7,-1
    80002ff4:	fb5c94e3          	bne	s9,s5,80002f9c <consoleread+0x58>
    80002ff8:	000b851b          	sext.w	a0,s7
    80002ffc:	06813083          	ld	ra,104(sp)
    80003000:	06013403          	ld	s0,96(sp)
    80003004:	05813483          	ld	s1,88(sp)
    80003008:	05013903          	ld	s2,80(sp)
    8000300c:	04813983          	ld	s3,72(sp)
    80003010:	04013a03          	ld	s4,64(sp)
    80003014:	03813a83          	ld	s5,56(sp)
    80003018:	02813b83          	ld	s7,40(sp)
    8000301c:	02013c03          	ld	s8,32(sp)
    80003020:	01813c83          	ld	s9,24(sp)
    80003024:	40ab053b          	subw	a0,s6,a0
    80003028:	03013b03          	ld	s6,48(sp)
    8000302c:	07010113          	addi	sp,sp,112
    80003030:	00008067          	ret
    80003034:	00001097          	auipc	ra,0x1
    80003038:	1d8080e7          	jalr	472(ra) # 8000420c <push_on>
    8000303c:	0984a703          	lw	a4,152(s1)
    80003040:	09c4a783          	lw	a5,156(s1)
    80003044:	0007879b          	sext.w	a5,a5
    80003048:	fef70ce3          	beq	a4,a5,80003040 <consoleread+0xfc>
    8000304c:	00001097          	auipc	ra,0x1
    80003050:	234080e7          	jalr	564(ra) # 80004280 <pop_on>
    80003054:	0984a783          	lw	a5,152(s1)
    80003058:	07f7f713          	andi	a4,a5,127
    8000305c:	00e48733          	add	a4,s1,a4
    80003060:	01874703          	lbu	a4,24(a4)
    80003064:	0017869b          	addiw	a3,a5,1
    80003068:	08d4ac23          	sw	a3,152(s1)
    8000306c:	00070c9b          	sext.w	s9,a4
    80003070:	f5371ee3          	bne	a4,s3,80002fcc <consoleread+0x88>
    80003074:	000b851b          	sext.w	a0,s7
    80003078:	f96bf2e3          	bgeu	s7,s6,80002ffc <consoleread+0xb8>
    8000307c:	08f4ac23          	sw	a5,152(s1)
    80003080:	f7dff06f          	j	80002ffc <consoleread+0xb8>

0000000080003084 <consputc>:
    80003084:	10000793          	li	a5,256
    80003088:	00f50663          	beq	a0,a5,80003094 <consputc+0x10>
    8000308c:	00001317          	auipc	t1,0x1
    80003090:	9f430067          	jr	-1548(t1) # 80003a80 <uartputc_sync>
    80003094:	ff010113          	addi	sp,sp,-16
    80003098:	00113423          	sd	ra,8(sp)
    8000309c:	00813023          	sd	s0,0(sp)
    800030a0:	01010413          	addi	s0,sp,16
    800030a4:	00800513          	li	a0,8
    800030a8:	00001097          	auipc	ra,0x1
    800030ac:	9d8080e7          	jalr	-1576(ra) # 80003a80 <uartputc_sync>
    800030b0:	02000513          	li	a0,32
    800030b4:	00001097          	auipc	ra,0x1
    800030b8:	9cc080e7          	jalr	-1588(ra) # 80003a80 <uartputc_sync>
    800030bc:	00013403          	ld	s0,0(sp)
    800030c0:	00813083          	ld	ra,8(sp)
    800030c4:	00800513          	li	a0,8
    800030c8:	01010113          	addi	sp,sp,16
    800030cc:	00001317          	auipc	t1,0x1
    800030d0:	9b430067          	jr	-1612(t1) # 80003a80 <uartputc_sync>

00000000800030d4 <consoleintr>:
    800030d4:	fe010113          	addi	sp,sp,-32
    800030d8:	00813823          	sd	s0,16(sp)
    800030dc:	00913423          	sd	s1,8(sp)
    800030e0:	01213023          	sd	s2,0(sp)
    800030e4:	00113c23          	sd	ra,24(sp)
    800030e8:	02010413          	addi	s0,sp,32
    800030ec:	00004917          	auipc	s2,0x4
    800030f0:	b6c90913          	addi	s2,s2,-1172 # 80006c58 <cons>
    800030f4:	00050493          	mv	s1,a0
    800030f8:	00090513          	mv	a0,s2
    800030fc:	00001097          	auipc	ra,0x1
    80003100:	e40080e7          	jalr	-448(ra) # 80003f3c <acquire>
    80003104:	02048c63          	beqz	s1,8000313c <consoleintr+0x68>
    80003108:	0a092783          	lw	a5,160(s2)
    8000310c:	09892703          	lw	a4,152(s2)
    80003110:	07f00693          	li	a3,127
    80003114:	40e7873b          	subw	a4,a5,a4
    80003118:	02e6e263          	bltu	a3,a4,8000313c <consoleintr+0x68>
    8000311c:	00d00713          	li	a4,13
    80003120:	04e48063          	beq	s1,a4,80003160 <consoleintr+0x8c>
    80003124:	07f7f713          	andi	a4,a5,127
    80003128:	00e90733          	add	a4,s2,a4
    8000312c:	0017879b          	addiw	a5,a5,1
    80003130:	0af92023          	sw	a5,160(s2)
    80003134:	00970c23          	sb	s1,24(a4)
    80003138:	08f92e23          	sw	a5,156(s2)
    8000313c:	01013403          	ld	s0,16(sp)
    80003140:	01813083          	ld	ra,24(sp)
    80003144:	00813483          	ld	s1,8(sp)
    80003148:	00013903          	ld	s2,0(sp)
    8000314c:	00004517          	auipc	a0,0x4
    80003150:	b0c50513          	addi	a0,a0,-1268 # 80006c58 <cons>
    80003154:	02010113          	addi	sp,sp,32
    80003158:	00001317          	auipc	t1,0x1
    8000315c:	eb030067          	jr	-336(t1) # 80004008 <release>
    80003160:	00a00493          	li	s1,10
    80003164:	fc1ff06f          	j	80003124 <consoleintr+0x50>

0000000080003168 <consoleinit>:
    80003168:	fe010113          	addi	sp,sp,-32
    8000316c:	00113c23          	sd	ra,24(sp)
    80003170:	00813823          	sd	s0,16(sp)
    80003174:	00913423          	sd	s1,8(sp)
    80003178:	02010413          	addi	s0,sp,32
    8000317c:	00004497          	auipc	s1,0x4
    80003180:	adc48493          	addi	s1,s1,-1316 # 80006c58 <cons>
    80003184:	00048513          	mv	a0,s1
    80003188:	00002597          	auipc	a1,0x2
    8000318c:	09058593          	addi	a1,a1,144 # 80005218 <CONSOLE_STATUS+0x208>
    80003190:	00001097          	auipc	ra,0x1
    80003194:	d88080e7          	jalr	-632(ra) # 80003f18 <initlock>
    80003198:	00000097          	auipc	ra,0x0
    8000319c:	7ac080e7          	jalr	1964(ra) # 80003944 <uartinit>
    800031a0:	01813083          	ld	ra,24(sp)
    800031a4:	01013403          	ld	s0,16(sp)
    800031a8:	00000797          	auipc	a5,0x0
    800031ac:	d9c78793          	addi	a5,a5,-612 # 80002f44 <consoleread>
    800031b0:	0af4bc23          	sd	a5,184(s1)
    800031b4:	00000797          	auipc	a5,0x0
    800031b8:	cec78793          	addi	a5,a5,-788 # 80002ea0 <consolewrite>
    800031bc:	0cf4b023          	sd	a5,192(s1)
    800031c0:	00813483          	ld	s1,8(sp)
    800031c4:	02010113          	addi	sp,sp,32
    800031c8:	00008067          	ret

00000000800031cc <console_read>:
    800031cc:	ff010113          	addi	sp,sp,-16
    800031d0:	00813423          	sd	s0,8(sp)
    800031d4:	01010413          	addi	s0,sp,16
    800031d8:	00813403          	ld	s0,8(sp)
    800031dc:	00004317          	auipc	t1,0x4
    800031e0:	b3433303          	ld	t1,-1228(t1) # 80006d10 <devsw+0x10>
    800031e4:	01010113          	addi	sp,sp,16
    800031e8:	00030067          	jr	t1

00000000800031ec <console_write>:
    800031ec:	ff010113          	addi	sp,sp,-16
    800031f0:	00813423          	sd	s0,8(sp)
    800031f4:	01010413          	addi	s0,sp,16
    800031f8:	00813403          	ld	s0,8(sp)
    800031fc:	00004317          	auipc	t1,0x4
    80003200:	b1c33303          	ld	t1,-1252(t1) # 80006d18 <devsw+0x18>
    80003204:	01010113          	addi	sp,sp,16
    80003208:	00030067          	jr	t1

000000008000320c <panic>:
    8000320c:	fe010113          	addi	sp,sp,-32
    80003210:	00113c23          	sd	ra,24(sp)
    80003214:	00813823          	sd	s0,16(sp)
    80003218:	00913423          	sd	s1,8(sp)
    8000321c:	02010413          	addi	s0,sp,32
    80003220:	00050493          	mv	s1,a0
    80003224:	00002517          	auipc	a0,0x2
    80003228:	ffc50513          	addi	a0,a0,-4 # 80005220 <CONSOLE_STATUS+0x210>
    8000322c:	00004797          	auipc	a5,0x4
    80003230:	b807a623          	sw	zero,-1140(a5) # 80006db8 <pr+0x18>
    80003234:	00000097          	auipc	ra,0x0
    80003238:	034080e7          	jalr	52(ra) # 80003268 <__printf>
    8000323c:	00048513          	mv	a0,s1
    80003240:	00000097          	auipc	ra,0x0
    80003244:	028080e7          	jalr	40(ra) # 80003268 <__printf>
    80003248:	00002517          	auipc	a0,0x2
    8000324c:	fb850513          	addi	a0,a0,-72 # 80005200 <CONSOLE_STATUS+0x1f0>
    80003250:	00000097          	auipc	ra,0x0
    80003254:	018080e7          	jalr	24(ra) # 80003268 <__printf>
    80003258:	00100793          	li	a5,1
    8000325c:	00003717          	auipc	a4,0x3
    80003260:	88f72e23          	sw	a5,-1892(a4) # 80005af8 <panicked>
    80003264:	0000006f          	j	80003264 <panic+0x58>

0000000080003268 <__printf>:
    80003268:	f3010113          	addi	sp,sp,-208
    8000326c:	08813023          	sd	s0,128(sp)
    80003270:	07313423          	sd	s3,104(sp)
    80003274:	09010413          	addi	s0,sp,144
    80003278:	05813023          	sd	s8,64(sp)
    8000327c:	08113423          	sd	ra,136(sp)
    80003280:	06913c23          	sd	s1,120(sp)
    80003284:	07213823          	sd	s2,112(sp)
    80003288:	07413023          	sd	s4,96(sp)
    8000328c:	05513c23          	sd	s5,88(sp)
    80003290:	05613823          	sd	s6,80(sp)
    80003294:	05713423          	sd	s7,72(sp)
    80003298:	03913c23          	sd	s9,56(sp)
    8000329c:	03a13823          	sd	s10,48(sp)
    800032a0:	03b13423          	sd	s11,40(sp)
    800032a4:	00004317          	auipc	t1,0x4
    800032a8:	afc30313          	addi	t1,t1,-1284 # 80006da0 <pr>
    800032ac:	01832c03          	lw	s8,24(t1)
    800032b0:	00b43423          	sd	a1,8(s0)
    800032b4:	00c43823          	sd	a2,16(s0)
    800032b8:	00d43c23          	sd	a3,24(s0)
    800032bc:	02e43023          	sd	a4,32(s0)
    800032c0:	02f43423          	sd	a5,40(s0)
    800032c4:	03043823          	sd	a6,48(s0)
    800032c8:	03143c23          	sd	a7,56(s0)
    800032cc:	00050993          	mv	s3,a0
    800032d0:	4a0c1663          	bnez	s8,8000377c <__printf+0x514>
    800032d4:	60098c63          	beqz	s3,800038ec <__printf+0x684>
    800032d8:	0009c503          	lbu	a0,0(s3)
    800032dc:	00840793          	addi	a5,s0,8
    800032e0:	f6f43c23          	sd	a5,-136(s0)
    800032e4:	00000493          	li	s1,0
    800032e8:	22050063          	beqz	a0,80003508 <__printf+0x2a0>
    800032ec:	00002a37          	lui	s4,0x2
    800032f0:	00018ab7          	lui	s5,0x18
    800032f4:	000f4b37          	lui	s6,0xf4
    800032f8:	00989bb7          	lui	s7,0x989
    800032fc:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80003300:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80003304:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80003308:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000330c:	00148c9b          	addiw	s9,s1,1
    80003310:	02500793          	li	a5,37
    80003314:	01998933          	add	s2,s3,s9
    80003318:	38f51263          	bne	a0,a5,8000369c <__printf+0x434>
    8000331c:	00094783          	lbu	a5,0(s2)
    80003320:	00078c9b          	sext.w	s9,a5
    80003324:	1e078263          	beqz	a5,80003508 <__printf+0x2a0>
    80003328:	0024849b          	addiw	s1,s1,2
    8000332c:	07000713          	li	a4,112
    80003330:	00998933          	add	s2,s3,s1
    80003334:	38e78a63          	beq	a5,a4,800036c8 <__printf+0x460>
    80003338:	20f76863          	bltu	a4,a5,80003548 <__printf+0x2e0>
    8000333c:	42a78863          	beq	a5,a0,8000376c <__printf+0x504>
    80003340:	06400713          	li	a4,100
    80003344:	40e79663          	bne	a5,a4,80003750 <__printf+0x4e8>
    80003348:	f7843783          	ld	a5,-136(s0)
    8000334c:	0007a603          	lw	a2,0(a5)
    80003350:	00878793          	addi	a5,a5,8
    80003354:	f6f43c23          	sd	a5,-136(s0)
    80003358:	42064a63          	bltz	a2,8000378c <__printf+0x524>
    8000335c:	00a00713          	li	a4,10
    80003360:	02e677bb          	remuw	a5,a2,a4
    80003364:	00002d97          	auipc	s11,0x2
    80003368:	ee4d8d93          	addi	s11,s11,-284 # 80005248 <digits>
    8000336c:	00900593          	li	a1,9
    80003370:	0006051b          	sext.w	a0,a2
    80003374:	00000c93          	li	s9,0
    80003378:	02079793          	slli	a5,a5,0x20
    8000337c:	0207d793          	srli	a5,a5,0x20
    80003380:	00fd87b3          	add	a5,s11,a5
    80003384:	0007c783          	lbu	a5,0(a5)
    80003388:	02e656bb          	divuw	a3,a2,a4
    8000338c:	f8f40023          	sb	a5,-128(s0)
    80003390:	14c5d863          	bge	a1,a2,800034e0 <__printf+0x278>
    80003394:	06300593          	li	a1,99
    80003398:	00100c93          	li	s9,1
    8000339c:	02e6f7bb          	remuw	a5,a3,a4
    800033a0:	02079793          	slli	a5,a5,0x20
    800033a4:	0207d793          	srli	a5,a5,0x20
    800033a8:	00fd87b3          	add	a5,s11,a5
    800033ac:	0007c783          	lbu	a5,0(a5)
    800033b0:	02e6d73b          	divuw	a4,a3,a4
    800033b4:	f8f400a3          	sb	a5,-127(s0)
    800033b8:	12a5f463          	bgeu	a1,a0,800034e0 <__printf+0x278>
    800033bc:	00a00693          	li	a3,10
    800033c0:	00900593          	li	a1,9
    800033c4:	02d777bb          	remuw	a5,a4,a3
    800033c8:	02079793          	slli	a5,a5,0x20
    800033cc:	0207d793          	srli	a5,a5,0x20
    800033d0:	00fd87b3          	add	a5,s11,a5
    800033d4:	0007c503          	lbu	a0,0(a5)
    800033d8:	02d757bb          	divuw	a5,a4,a3
    800033dc:	f8a40123          	sb	a0,-126(s0)
    800033e0:	48e5f263          	bgeu	a1,a4,80003864 <__printf+0x5fc>
    800033e4:	06300513          	li	a0,99
    800033e8:	02d7f5bb          	remuw	a1,a5,a3
    800033ec:	02059593          	slli	a1,a1,0x20
    800033f0:	0205d593          	srli	a1,a1,0x20
    800033f4:	00bd85b3          	add	a1,s11,a1
    800033f8:	0005c583          	lbu	a1,0(a1)
    800033fc:	02d7d7bb          	divuw	a5,a5,a3
    80003400:	f8b401a3          	sb	a1,-125(s0)
    80003404:	48e57263          	bgeu	a0,a4,80003888 <__printf+0x620>
    80003408:	3e700513          	li	a0,999
    8000340c:	02d7f5bb          	remuw	a1,a5,a3
    80003410:	02059593          	slli	a1,a1,0x20
    80003414:	0205d593          	srli	a1,a1,0x20
    80003418:	00bd85b3          	add	a1,s11,a1
    8000341c:	0005c583          	lbu	a1,0(a1)
    80003420:	02d7d7bb          	divuw	a5,a5,a3
    80003424:	f8b40223          	sb	a1,-124(s0)
    80003428:	46e57663          	bgeu	a0,a4,80003894 <__printf+0x62c>
    8000342c:	02d7f5bb          	remuw	a1,a5,a3
    80003430:	02059593          	slli	a1,a1,0x20
    80003434:	0205d593          	srli	a1,a1,0x20
    80003438:	00bd85b3          	add	a1,s11,a1
    8000343c:	0005c583          	lbu	a1,0(a1)
    80003440:	02d7d7bb          	divuw	a5,a5,a3
    80003444:	f8b402a3          	sb	a1,-123(s0)
    80003448:	46ea7863          	bgeu	s4,a4,800038b8 <__printf+0x650>
    8000344c:	02d7f5bb          	remuw	a1,a5,a3
    80003450:	02059593          	slli	a1,a1,0x20
    80003454:	0205d593          	srli	a1,a1,0x20
    80003458:	00bd85b3          	add	a1,s11,a1
    8000345c:	0005c583          	lbu	a1,0(a1)
    80003460:	02d7d7bb          	divuw	a5,a5,a3
    80003464:	f8b40323          	sb	a1,-122(s0)
    80003468:	3eeaf863          	bgeu	s5,a4,80003858 <__printf+0x5f0>
    8000346c:	02d7f5bb          	remuw	a1,a5,a3
    80003470:	02059593          	slli	a1,a1,0x20
    80003474:	0205d593          	srli	a1,a1,0x20
    80003478:	00bd85b3          	add	a1,s11,a1
    8000347c:	0005c583          	lbu	a1,0(a1)
    80003480:	02d7d7bb          	divuw	a5,a5,a3
    80003484:	f8b403a3          	sb	a1,-121(s0)
    80003488:	42eb7e63          	bgeu	s6,a4,800038c4 <__printf+0x65c>
    8000348c:	02d7f5bb          	remuw	a1,a5,a3
    80003490:	02059593          	slli	a1,a1,0x20
    80003494:	0205d593          	srli	a1,a1,0x20
    80003498:	00bd85b3          	add	a1,s11,a1
    8000349c:	0005c583          	lbu	a1,0(a1)
    800034a0:	02d7d7bb          	divuw	a5,a5,a3
    800034a4:	f8b40423          	sb	a1,-120(s0)
    800034a8:	42ebfc63          	bgeu	s7,a4,800038e0 <__printf+0x678>
    800034ac:	02079793          	slli	a5,a5,0x20
    800034b0:	0207d793          	srli	a5,a5,0x20
    800034b4:	00fd8db3          	add	s11,s11,a5
    800034b8:	000dc703          	lbu	a4,0(s11)
    800034bc:	00a00793          	li	a5,10
    800034c0:	00900c93          	li	s9,9
    800034c4:	f8e404a3          	sb	a4,-119(s0)
    800034c8:	00065c63          	bgez	a2,800034e0 <__printf+0x278>
    800034cc:	f9040713          	addi	a4,s0,-112
    800034d0:	00f70733          	add	a4,a4,a5
    800034d4:	02d00693          	li	a3,45
    800034d8:	fed70823          	sb	a3,-16(a4)
    800034dc:	00078c93          	mv	s9,a5
    800034e0:	f8040793          	addi	a5,s0,-128
    800034e4:	01978cb3          	add	s9,a5,s9
    800034e8:	f7f40d13          	addi	s10,s0,-129
    800034ec:	000cc503          	lbu	a0,0(s9)
    800034f0:	fffc8c93          	addi	s9,s9,-1
    800034f4:	00000097          	auipc	ra,0x0
    800034f8:	b90080e7          	jalr	-1136(ra) # 80003084 <consputc>
    800034fc:	ffac98e3          	bne	s9,s10,800034ec <__printf+0x284>
    80003500:	00094503          	lbu	a0,0(s2)
    80003504:	e00514e3          	bnez	a0,8000330c <__printf+0xa4>
    80003508:	1a0c1663          	bnez	s8,800036b4 <__printf+0x44c>
    8000350c:	08813083          	ld	ra,136(sp)
    80003510:	08013403          	ld	s0,128(sp)
    80003514:	07813483          	ld	s1,120(sp)
    80003518:	07013903          	ld	s2,112(sp)
    8000351c:	06813983          	ld	s3,104(sp)
    80003520:	06013a03          	ld	s4,96(sp)
    80003524:	05813a83          	ld	s5,88(sp)
    80003528:	05013b03          	ld	s6,80(sp)
    8000352c:	04813b83          	ld	s7,72(sp)
    80003530:	04013c03          	ld	s8,64(sp)
    80003534:	03813c83          	ld	s9,56(sp)
    80003538:	03013d03          	ld	s10,48(sp)
    8000353c:	02813d83          	ld	s11,40(sp)
    80003540:	0d010113          	addi	sp,sp,208
    80003544:	00008067          	ret
    80003548:	07300713          	li	a4,115
    8000354c:	1ce78a63          	beq	a5,a4,80003720 <__printf+0x4b8>
    80003550:	07800713          	li	a4,120
    80003554:	1ee79e63          	bne	a5,a4,80003750 <__printf+0x4e8>
    80003558:	f7843783          	ld	a5,-136(s0)
    8000355c:	0007a703          	lw	a4,0(a5)
    80003560:	00878793          	addi	a5,a5,8
    80003564:	f6f43c23          	sd	a5,-136(s0)
    80003568:	28074263          	bltz	a4,800037ec <__printf+0x584>
    8000356c:	00002d97          	auipc	s11,0x2
    80003570:	cdcd8d93          	addi	s11,s11,-804 # 80005248 <digits>
    80003574:	00f77793          	andi	a5,a4,15
    80003578:	00fd87b3          	add	a5,s11,a5
    8000357c:	0007c683          	lbu	a3,0(a5)
    80003580:	00f00613          	li	a2,15
    80003584:	0007079b          	sext.w	a5,a4
    80003588:	f8d40023          	sb	a3,-128(s0)
    8000358c:	0047559b          	srliw	a1,a4,0x4
    80003590:	0047569b          	srliw	a3,a4,0x4
    80003594:	00000c93          	li	s9,0
    80003598:	0ee65063          	bge	a2,a4,80003678 <__printf+0x410>
    8000359c:	00f6f693          	andi	a3,a3,15
    800035a0:	00dd86b3          	add	a3,s11,a3
    800035a4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    800035a8:	0087d79b          	srliw	a5,a5,0x8
    800035ac:	00100c93          	li	s9,1
    800035b0:	f8d400a3          	sb	a3,-127(s0)
    800035b4:	0cb67263          	bgeu	a2,a1,80003678 <__printf+0x410>
    800035b8:	00f7f693          	andi	a3,a5,15
    800035bc:	00dd86b3          	add	a3,s11,a3
    800035c0:	0006c583          	lbu	a1,0(a3)
    800035c4:	00f00613          	li	a2,15
    800035c8:	0047d69b          	srliw	a3,a5,0x4
    800035cc:	f8b40123          	sb	a1,-126(s0)
    800035d0:	0047d593          	srli	a1,a5,0x4
    800035d4:	28f67e63          	bgeu	a2,a5,80003870 <__printf+0x608>
    800035d8:	00f6f693          	andi	a3,a3,15
    800035dc:	00dd86b3          	add	a3,s11,a3
    800035e0:	0006c503          	lbu	a0,0(a3)
    800035e4:	0087d813          	srli	a6,a5,0x8
    800035e8:	0087d69b          	srliw	a3,a5,0x8
    800035ec:	f8a401a3          	sb	a0,-125(s0)
    800035f0:	28b67663          	bgeu	a2,a1,8000387c <__printf+0x614>
    800035f4:	00f6f693          	andi	a3,a3,15
    800035f8:	00dd86b3          	add	a3,s11,a3
    800035fc:	0006c583          	lbu	a1,0(a3)
    80003600:	00c7d513          	srli	a0,a5,0xc
    80003604:	00c7d69b          	srliw	a3,a5,0xc
    80003608:	f8b40223          	sb	a1,-124(s0)
    8000360c:	29067a63          	bgeu	a2,a6,800038a0 <__printf+0x638>
    80003610:	00f6f693          	andi	a3,a3,15
    80003614:	00dd86b3          	add	a3,s11,a3
    80003618:	0006c583          	lbu	a1,0(a3)
    8000361c:	0107d813          	srli	a6,a5,0x10
    80003620:	0107d69b          	srliw	a3,a5,0x10
    80003624:	f8b402a3          	sb	a1,-123(s0)
    80003628:	28a67263          	bgeu	a2,a0,800038ac <__printf+0x644>
    8000362c:	00f6f693          	andi	a3,a3,15
    80003630:	00dd86b3          	add	a3,s11,a3
    80003634:	0006c683          	lbu	a3,0(a3)
    80003638:	0147d79b          	srliw	a5,a5,0x14
    8000363c:	f8d40323          	sb	a3,-122(s0)
    80003640:	21067663          	bgeu	a2,a6,8000384c <__printf+0x5e4>
    80003644:	02079793          	slli	a5,a5,0x20
    80003648:	0207d793          	srli	a5,a5,0x20
    8000364c:	00fd8db3          	add	s11,s11,a5
    80003650:	000dc683          	lbu	a3,0(s11)
    80003654:	00800793          	li	a5,8
    80003658:	00700c93          	li	s9,7
    8000365c:	f8d403a3          	sb	a3,-121(s0)
    80003660:	00075c63          	bgez	a4,80003678 <__printf+0x410>
    80003664:	f9040713          	addi	a4,s0,-112
    80003668:	00f70733          	add	a4,a4,a5
    8000366c:	02d00693          	li	a3,45
    80003670:	fed70823          	sb	a3,-16(a4)
    80003674:	00078c93          	mv	s9,a5
    80003678:	f8040793          	addi	a5,s0,-128
    8000367c:	01978cb3          	add	s9,a5,s9
    80003680:	f7f40d13          	addi	s10,s0,-129
    80003684:	000cc503          	lbu	a0,0(s9)
    80003688:	fffc8c93          	addi	s9,s9,-1
    8000368c:	00000097          	auipc	ra,0x0
    80003690:	9f8080e7          	jalr	-1544(ra) # 80003084 <consputc>
    80003694:	ff9d18e3          	bne	s10,s9,80003684 <__printf+0x41c>
    80003698:	0100006f          	j	800036a8 <__printf+0x440>
    8000369c:	00000097          	auipc	ra,0x0
    800036a0:	9e8080e7          	jalr	-1560(ra) # 80003084 <consputc>
    800036a4:	000c8493          	mv	s1,s9
    800036a8:	00094503          	lbu	a0,0(s2)
    800036ac:	c60510e3          	bnez	a0,8000330c <__printf+0xa4>
    800036b0:	e40c0ee3          	beqz	s8,8000350c <__printf+0x2a4>
    800036b4:	00003517          	auipc	a0,0x3
    800036b8:	6ec50513          	addi	a0,a0,1772 # 80006da0 <pr>
    800036bc:	00001097          	auipc	ra,0x1
    800036c0:	94c080e7          	jalr	-1716(ra) # 80004008 <release>
    800036c4:	e49ff06f          	j	8000350c <__printf+0x2a4>
    800036c8:	f7843783          	ld	a5,-136(s0)
    800036cc:	03000513          	li	a0,48
    800036d0:	01000d13          	li	s10,16
    800036d4:	00878713          	addi	a4,a5,8
    800036d8:	0007bc83          	ld	s9,0(a5)
    800036dc:	f6e43c23          	sd	a4,-136(s0)
    800036e0:	00000097          	auipc	ra,0x0
    800036e4:	9a4080e7          	jalr	-1628(ra) # 80003084 <consputc>
    800036e8:	07800513          	li	a0,120
    800036ec:	00000097          	auipc	ra,0x0
    800036f0:	998080e7          	jalr	-1640(ra) # 80003084 <consputc>
    800036f4:	00002d97          	auipc	s11,0x2
    800036f8:	b54d8d93          	addi	s11,s11,-1196 # 80005248 <digits>
    800036fc:	03ccd793          	srli	a5,s9,0x3c
    80003700:	00fd87b3          	add	a5,s11,a5
    80003704:	0007c503          	lbu	a0,0(a5)
    80003708:	fffd0d1b          	addiw	s10,s10,-1
    8000370c:	004c9c93          	slli	s9,s9,0x4
    80003710:	00000097          	auipc	ra,0x0
    80003714:	974080e7          	jalr	-1676(ra) # 80003084 <consputc>
    80003718:	fe0d12e3          	bnez	s10,800036fc <__printf+0x494>
    8000371c:	f8dff06f          	j	800036a8 <__printf+0x440>
    80003720:	f7843783          	ld	a5,-136(s0)
    80003724:	0007bc83          	ld	s9,0(a5)
    80003728:	00878793          	addi	a5,a5,8
    8000372c:	f6f43c23          	sd	a5,-136(s0)
    80003730:	000c9a63          	bnez	s9,80003744 <__printf+0x4dc>
    80003734:	1080006f          	j	8000383c <__printf+0x5d4>
    80003738:	001c8c93          	addi	s9,s9,1
    8000373c:	00000097          	auipc	ra,0x0
    80003740:	948080e7          	jalr	-1720(ra) # 80003084 <consputc>
    80003744:	000cc503          	lbu	a0,0(s9)
    80003748:	fe0518e3          	bnez	a0,80003738 <__printf+0x4d0>
    8000374c:	f5dff06f          	j	800036a8 <__printf+0x440>
    80003750:	02500513          	li	a0,37
    80003754:	00000097          	auipc	ra,0x0
    80003758:	930080e7          	jalr	-1744(ra) # 80003084 <consputc>
    8000375c:	000c8513          	mv	a0,s9
    80003760:	00000097          	auipc	ra,0x0
    80003764:	924080e7          	jalr	-1756(ra) # 80003084 <consputc>
    80003768:	f41ff06f          	j	800036a8 <__printf+0x440>
    8000376c:	02500513          	li	a0,37
    80003770:	00000097          	auipc	ra,0x0
    80003774:	914080e7          	jalr	-1772(ra) # 80003084 <consputc>
    80003778:	f31ff06f          	j	800036a8 <__printf+0x440>
    8000377c:	00030513          	mv	a0,t1
    80003780:	00000097          	auipc	ra,0x0
    80003784:	7bc080e7          	jalr	1980(ra) # 80003f3c <acquire>
    80003788:	b4dff06f          	j	800032d4 <__printf+0x6c>
    8000378c:	40c0053b          	negw	a0,a2
    80003790:	00a00713          	li	a4,10
    80003794:	02e576bb          	remuw	a3,a0,a4
    80003798:	00002d97          	auipc	s11,0x2
    8000379c:	ab0d8d93          	addi	s11,s11,-1360 # 80005248 <digits>
    800037a0:	ff700593          	li	a1,-9
    800037a4:	02069693          	slli	a3,a3,0x20
    800037a8:	0206d693          	srli	a3,a3,0x20
    800037ac:	00dd86b3          	add	a3,s11,a3
    800037b0:	0006c683          	lbu	a3,0(a3)
    800037b4:	02e557bb          	divuw	a5,a0,a4
    800037b8:	f8d40023          	sb	a3,-128(s0)
    800037bc:	10b65e63          	bge	a2,a1,800038d8 <__printf+0x670>
    800037c0:	06300593          	li	a1,99
    800037c4:	02e7f6bb          	remuw	a3,a5,a4
    800037c8:	02069693          	slli	a3,a3,0x20
    800037cc:	0206d693          	srli	a3,a3,0x20
    800037d0:	00dd86b3          	add	a3,s11,a3
    800037d4:	0006c683          	lbu	a3,0(a3)
    800037d8:	02e7d73b          	divuw	a4,a5,a4
    800037dc:	00200793          	li	a5,2
    800037e0:	f8d400a3          	sb	a3,-127(s0)
    800037e4:	bca5ece3          	bltu	a1,a0,800033bc <__printf+0x154>
    800037e8:	ce5ff06f          	j	800034cc <__printf+0x264>
    800037ec:	40e007bb          	negw	a5,a4
    800037f0:	00002d97          	auipc	s11,0x2
    800037f4:	a58d8d93          	addi	s11,s11,-1448 # 80005248 <digits>
    800037f8:	00f7f693          	andi	a3,a5,15
    800037fc:	00dd86b3          	add	a3,s11,a3
    80003800:	0006c583          	lbu	a1,0(a3)
    80003804:	ff100613          	li	a2,-15
    80003808:	0047d69b          	srliw	a3,a5,0x4
    8000380c:	f8b40023          	sb	a1,-128(s0)
    80003810:	0047d59b          	srliw	a1,a5,0x4
    80003814:	0ac75e63          	bge	a4,a2,800038d0 <__printf+0x668>
    80003818:	00f6f693          	andi	a3,a3,15
    8000381c:	00dd86b3          	add	a3,s11,a3
    80003820:	0006c603          	lbu	a2,0(a3)
    80003824:	00f00693          	li	a3,15
    80003828:	0087d79b          	srliw	a5,a5,0x8
    8000382c:	f8c400a3          	sb	a2,-127(s0)
    80003830:	d8b6e4e3          	bltu	a3,a1,800035b8 <__printf+0x350>
    80003834:	00200793          	li	a5,2
    80003838:	e2dff06f          	j	80003664 <__printf+0x3fc>
    8000383c:	00002c97          	auipc	s9,0x2
    80003840:	9ecc8c93          	addi	s9,s9,-1556 # 80005228 <CONSOLE_STATUS+0x218>
    80003844:	02800513          	li	a0,40
    80003848:	ef1ff06f          	j	80003738 <__printf+0x4d0>
    8000384c:	00700793          	li	a5,7
    80003850:	00600c93          	li	s9,6
    80003854:	e0dff06f          	j	80003660 <__printf+0x3f8>
    80003858:	00700793          	li	a5,7
    8000385c:	00600c93          	li	s9,6
    80003860:	c69ff06f          	j	800034c8 <__printf+0x260>
    80003864:	00300793          	li	a5,3
    80003868:	00200c93          	li	s9,2
    8000386c:	c5dff06f          	j	800034c8 <__printf+0x260>
    80003870:	00300793          	li	a5,3
    80003874:	00200c93          	li	s9,2
    80003878:	de9ff06f          	j	80003660 <__printf+0x3f8>
    8000387c:	00400793          	li	a5,4
    80003880:	00300c93          	li	s9,3
    80003884:	dddff06f          	j	80003660 <__printf+0x3f8>
    80003888:	00400793          	li	a5,4
    8000388c:	00300c93          	li	s9,3
    80003890:	c39ff06f          	j	800034c8 <__printf+0x260>
    80003894:	00500793          	li	a5,5
    80003898:	00400c93          	li	s9,4
    8000389c:	c2dff06f          	j	800034c8 <__printf+0x260>
    800038a0:	00500793          	li	a5,5
    800038a4:	00400c93          	li	s9,4
    800038a8:	db9ff06f          	j	80003660 <__printf+0x3f8>
    800038ac:	00600793          	li	a5,6
    800038b0:	00500c93          	li	s9,5
    800038b4:	dadff06f          	j	80003660 <__printf+0x3f8>
    800038b8:	00600793          	li	a5,6
    800038bc:	00500c93          	li	s9,5
    800038c0:	c09ff06f          	j	800034c8 <__printf+0x260>
    800038c4:	00800793          	li	a5,8
    800038c8:	00700c93          	li	s9,7
    800038cc:	bfdff06f          	j	800034c8 <__printf+0x260>
    800038d0:	00100793          	li	a5,1
    800038d4:	d91ff06f          	j	80003664 <__printf+0x3fc>
    800038d8:	00100793          	li	a5,1
    800038dc:	bf1ff06f          	j	800034cc <__printf+0x264>
    800038e0:	00900793          	li	a5,9
    800038e4:	00800c93          	li	s9,8
    800038e8:	be1ff06f          	j	800034c8 <__printf+0x260>
    800038ec:	00002517          	auipc	a0,0x2
    800038f0:	94450513          	addi	a0,a0,-1724 # 80005230 <CONSOLE_STATUS+0x220>
    800038f4:	00000097          	auipc	ra,0x0
    800038f8:	918080e7          	jalr	-1768(ra) # 8000320c <panic>

00000000800038fc <printfinit>:
    800038fc:	fe010113          	addi	sp,sp,-32
    80003900:	00813823          	sd	s0,16(sp)
    80003904:	00913423          	sd	s1,8(sp)
    80003908:	00113c23          	sd	ra,24(sp)
    8000390c:	02010413          	addi	s0,sp,32
    80003910:	00003497          	auipc	s1,0x3
    80003914:	49048493          	addi	s1,s1,1168 # 80006da0 <pr>
    80003918:	00048513          	mv	a0,s1
    8000391c:	00002597          	auipc	a1,0x2
    80003920:	92458593          	addi	a1,a1,-1756 # 80005240 <CONSOLE_STATUS+0x230>
    80003924:	00000097          	auipc	ra,0x0
    80003928:	5f4080e7          	jalr	1524(ra) # 80003f18 <initlock>
    8000392c:	01813083          	ld	ra,24(sp)
    80003930:	01013403          	ld	s0,16(sp)
    80003934:	0004ac23          	sw	zero,24(s1)
    80003938:	00813483          	ld	s1,8(sp)
    8000393c:	02010113          	addi	sp,sp,32
    80003940:	00008067          	ret

0000000080003944 <uartinit>:
    80003944:	ff010113          	addi	sp,sp,-16
    80003948:	00813423          	sd	s0,8(sp)
    8000394c:	01010413          	addi	s0,sp,16
    80003950:	100007b7          	lui	a5,0x10000
    80003954:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80003958:	f8000713          	li	a4,-128
    8000395c:	00e781a3          	sb	a4,3(a5)
    80003960:	00300713          	li	a4,3
    80003964:	00e78023          	sb	a4,0(a5)
    80003968:	000780a3          	sb	zero,1(a5)
    8000396c:	00e781a3          	sb	a4,3(a5)
    80003970:	00700693          	li	a3,7
    80003974:	00d78123          	sb	a3,2(a5)
    80003978:	00e780a3          	sb	a4,1(a5)
    8000397c:	00813403          	ld	s0,8(sp)
    80003980:	01010113          	addi	sp,sp,16
    80003984:	00008067          	ret

0000000080003988 <uartputc>:
    80003988:	00002797          	auipc	a5,0x2
    8000398c:	1707a783          	lw	a5,368(a5) # 80005af8 <panicked>
    80003990:	00078463          	beqz	a5,80003998 <uartputc+0x10>
    80003994:	0000006f          	j	80003994 <uartputc+0xc>
    80003998:	fd010113          	addi	sp,sp,-48
    8000399c:	02813023          	sd	s0,32(sp)
    800039a0:	00913c23          	sd	s1,24(sp)
    800039a4:	01213823          	sd	s2,16(sp)
    800039a8:	01313423          	sd	s3,8(sp)
    800039ac:	02113423          	sd	ra,40(sp)
    800039b0:	03010413          	addi	s0,sp,48
    800039b4:	00002917          	auipc	s2,0x2
    800039b8:	14c90913          	addi	s2,s2,332 # 80005b00 <uart_tx_r>
    800039bc:	00093783          	ld	a5,0(s2)
    800039c0:	00002497          	auipc	s1,0x2
    800039c4:	14848493          	addi	s1,s1,328 # 80005b08 <uart_tx_w>
    800039c8:	0004b703          	ld	a4,0(s1)
    800039cc:	02078693          	addi	a3,a5,32
    800039d0:	00050993          	mv	s3,a0
    800039d4:	02e69c63          	bne	a3,a4,80003a0c <uartputc+0x84>
    800039d8:	00001097          	auipc	ra,0x1
    800039dc:	834080e7          	jalr	-1996(ra) # 8000420c <push_on>
    800039e0:	00093783          	ld	a5,0(s2)
    800039e4:	0004b703          	ld	a4,0(s1)
    800039e8:	02078793          	addi	a5,a5,32
    800039ec:	00e79463          	bne	a5,a4,800039f4 <uartputc+0x6c>
    800039f0:	0000006f          	j	800039f0 <uartputc+0x68>
    800039f4:	00001097          	auipc	ra,0x1
    800039f8:	88c080e7          	jalr	-1908(ra) # 80004280 <pop_on>
    800039fc:	00093783          	ld	a5,0(s2)
    80003a00:	0004b703          	ld	a4,0(s1)
    80003a04:	02078693          	addi	a3,a5,32
    80003a08:	fce688e3          	beq	a3,a4,800039d8 <uartputc+0x50>
    80003a0c:	01f77693          	andi	a3,a4,31
    80003a10:	00003597          	auipc	a1,0x3
    80003a14:	3b058593          	addi	a1,a1,944 # 80006dc0 <uart_tx_buf>
    80003a18:	00d586b3          	add	a3,a1,a3
    80003a1c:	00170713          	addi	a4,a4,1
    80003a20:	01368023          	sb	s3,0(a3)
    80003a24:	00e4b023          	sd	a4,0(s1)
    80003a28:	10000637          	lui	a2,0x10000
    80003a2c:	02f71063          	bne	a4,a5,80003a4c <uartputc+0xc4>
    80003a30:	0340006f          	j	80003a64 <uartputc+0xdc>
    80003a34:	00074703          	lbu	a4,0(a4)
    80003a38:	00f93023          	sd	a5,0(s2)
    80003a3c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80003a40:	00093783          	ld	a5,0(s2)
    80003a44:	0004b703          	ld	a4,0(s1)
    80003a48:	00f70e63          	beq	a4,a5,80003a64 <uartputc+0xdc>
    80003a4c:	00564683          	lbu	a3,5(a2)
    80003a50:	01f7f713          	andi	a4,a5,31
    80003a54:	00e58733          	add	a4,a1,a4
    80003a58:	0206f693          	andi	a3,a3,32
    80003a5c:	00178793          	addi	a5,a5,1
    80003a60:	fc069ae3          	bnez	a3,80003a34 <uartputc+0xac>
    80003a64:	02813083          	ld	ra,40(sp)
    80003a68:	02013403          	ld	s0,32(sp)
    80003a6c:	01813483          	ld	s1,24(sp)
    80003a70:	01013903          	ld	s2,16(sp)
    80003a74:	00813983          	ld	s3,8(sp)
    80003a78:	03010113          	addi	sp,sp,48
    80003a7c:	00008067          	ret

0000000080003a80 <uartputc_sync>:
    80003a80:	ff010113          	addi	sp,sp,-16
    80003a84:	00813423          	sd	s0,8(sp)
    80003a88:	01010413          	addi	s0,sp,16
    80003a8c:	00002717          	auipc	a4,0x2
    80003a90:	06c72703          	lw	a4,108(a4) # 80005af8 <panicked>
    80003a94:	02071663          	bnez	a4,80003ac0 <uartputc_sync+0x40>
    80003a98:	00050793          	mv	a5,a0
    80003a9c:	100006b7          	lui	a3,0x10000
    80003aa0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80003aa4:	02077713          	andi	a4,a4,32
    80003aa8:	fe070ce3          	beqz	a4,80003aa0 <uartputc_sync+0x20>
    80003aac:	0ff7f793          	andi	a5,a5,255
    80003ab0:	00f68023          	sb	a5,0(a3)
    80003ab4:	00813403          	ld	s0,8(sp)
    80003ab8:	01010113          	addi	sp,sp,16
    80003abc:	00008067          	ret
    80003ac0:	0000006f          	j	80003ac0 <uartputc_sync+0x40>

0000000080003ac4 <uartstart>:
    80003ac4:	ff010113          	addi	sp,sp,-16
    80003ac8:	00813423          	sd	s0,8(sp)
    80003acc:	01010413          	addi	s0,sp,16
    80003ad0:	00002617          	auipc	a2,0x2
    80003ad4:	03060613          	addi	a2,a2,48 # 80005b00 <uart_tx_r>
    80003ad8:	00002517          	auipc	a0,0x2
    80003adc:	03050513          	addi	a0,a0,48 # 80005b08 <uart_tx_w>
    80003ae0:	00063783          	ld	a5,0(a2)
    80003ae4:	00053703          	ld	a4,0(a0)
    80003ae8:	04f70263          	beq	a4,a5,80003b2c <uartstart+0x68>
    80003aec:	100005b7          	lui	a1,0x10000
    80003af0:	00003817          	auipc	a6,0x3
    80003af4:	2d080813          	addi	a6,a6,720 # 80006dc0 <uart_tx_buf>
    80003af8:	01c0006f          	j	80003b14 <uartstart+0x50>
    80003afc:	0006c703          	lbu	a4,0(a3)
    80003b00:	00f63023          	sd	a5,0(a2)
    80003b04:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003b08:	00063783          	ld	a5,0(a2)
    80003b0c:	00053703          	ld	a4,0(a0)
    80003b10:	00f70e63          	beq	a4,a5,80003b2c <uartstart+0x68>
    80003b14:	01f7f713          	andi	a4,a5,31
    80003b18:	00e806b3          	add	a3,a6,a4
    80003b1c:	0055c703          	lbu	a4,5(a1)
    80003b20:	00178793          	addi	a5,a5,1
    80003b24:	02077713          	andi	a4,a4,32
    80003b28:	fc071ae3          	bnez	a4,80003afc <uartstart+0x38>
    80003b2c:	00813403          	ld	s0,8(sp)
    80003b30:	01010113          	addi	sp,sp,16
    80003b34:	00008067          	ret

0000000080003b38 <uartgetc>:
    80003b38:	ff010113          	addi	sp,sp,-16
    80003b3c:	00813423          	sd	s0,8(sp)
    80003b40:	01010413          	addi	s0,sp,16
    80003b44:	10000737          	lui	a4,0x10000
    80003b48:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80003b4c:	0017f793          	andi	a5,a5,1
    80003b50:	00078c63          	beqz	a5,80003b68 <uartgetc+0x30>
    80003b54:	00074503          	lbu	a0,0(a4)
    80003b58:	0ff57513          	andi	a0,a0,255
    80003b5c:	00813403          	ld	s0,8(sp)
    80003b60:	01010113          	addi	sp,sp,16
    80003b64:	00008067          	ret
    80003b68:	fff00513          	li	a0,-1
    80003b6c:	ff1ff06f          	j	80003b5c <uartgetc+0x24>

0000000080003b70 <uartintr>:
    80003b70:	100007b7          	lui	a5,0x10000
    80003b74:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003b78:	0017f793          	andi	a5,a5,1
    80003b7c:	0a078463          	beqz	a5,80003c24 <uartintr+0xb4>
    80003b80:	fe010113          	addi	sp,sp,-32
    80003b84:	00813823          	sd	s0,16(sp)
    80003b88:	00913423          	sd	s1,8(sp)
    80003b8c:	00113c23          	sd	ra,24(sp)
    80003b90:	02010413          	addi	s0,sp,32
    80003b94:	100004b7          	lui	s1,0x10000
    80003b98:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80003b9c:	0ff57513          	andi	a0,a0,255
    80003ba0:	fffff097          	auipc	ra,0xfffff
    80003ba4:	534080e7          	jalr	1332(ra) # 800030d4 <consoleintr>
    80003ba8:	0054c783          	lbu	a5,5(s1)
    80003bac:	0017f793          	andi	a5,a5,1
    80003bb0:	fe0794e3          	bnez	a5,80003b98 <uartintr+0x28>
    80003bb4:	00002617          	auipc	a2,0x2
    80003bb8:	f4c60613          	addi	a2,a2,-180 # 80005b00 <uart_tx_r>
    80003bbc:	00002517          	auipc	a0,0x2
    80003bc0:	f4c50513          	addi	a0,a0,-180 # 80005b08 <uart_tx_w>
    80003bc4:	00063783          	ld	a5,0(a2)
    80003bc8:	00053703          	ld	a4,0(a0)
    80003bcc:	04f70263          	beq	a4,a5,80003c10 <uartintr+0xa0>
    80003bd0:	100005b7          	lui	a1,0x10000
    80003bd4:	00003817          	auipc	a6,0x3
    80003bd8:	1ec80813          	addi	a6,a6,492 # 80006dc0 <uart_tx_buf>
    80003bdc:	01c0006f          	j	80003bf8 <uartintr+0x88>
    80003be0:	0006c703          	lbu	a4,0(a3)
    80003be4:	00f63023          	sd	a5,0(a2)
    80003be8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003bec:	00063783          	ld	a5,0(a2)
    80003bf0:	00053703          	ld	a4,0(a0)
    80003bf4:	00f70e63          	beq	a4,a5,80003c10 <uartintr+0xa0>
    80003bf8:	01f7f713          	andi	a4,a5,31
    80003bfc:	00e806b3          	add	a3,a6,a4
    80003c00:	0055c703          	lbu	a4,5(a1)
    80003c04:	00178793          	addi	a5,a5,1
    80003c08:	02077713          	andi	a4,a4,32
    80003c0c:	fc071ae3          	bnez	a4,80003be0 <uartintr+0x70>
    80003c10:	01813083          	ld	ra,24(sp)
    80003c14:	01013403          	ld	s0,16(sp)
    80003c18:	00813483          	ld	s1,8(sp)
    80003c1c:	02010113          	addi	sp,sp,32
    80003c20:	00008067          	ret
    80003c24:	00002617          	auipc	a2,0x2
    80003c28:	edc60613          	addi	a2,a2,-292 # 80005b00 <uart_tx_r>
    80003c2c:	00002517          	auipc	a0,0x2
    80003c30:	edc50513          	addi	a0,a0,-292 # 80005b08 <uart_tx_w>
    80003c34:	00063783          	ld	a5,0(a2)
    80003c38:	00053703          	ld	a4,0(a0)
    80003c3c:	04f70263          	beq	a4,a5,80003c80 <uartintr+0x110>
    80003c40:	100005b7          	lui	a1,0x10000
    80003c44:	00003817          	auipc	a6,0x3
    80003c48:	17c80813          	addi	a6,a6,380 # 80006dc0 <uart_tx_buf>
    80003c4c:	01c0006f          	j	80003c68 <uartintr+0xf8>
    80003c50:	0006c703          	lbu	a4,0(a3)
    80003c54:	00f63023          	sd	a5,0(a2)
    80003c58:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003c5c:	00063783          	ld	a5,0(a2)
    80003c60:	00053703          	ld	a4,0(a0)
    80003c64:	02f70063          	beq	a4,a5,80003c84 <uartintr+0x114>
    80003c68:	01f7f713          	andi	a4,a5,31
    80003c6c:	00e806b3          	add	a3,a6,a4
    80003c70:	0055c703          	lbu	a4,5(a1)
    80003c74:	00178793          	addi	a5,a5,1
    80003c78:	02077713          	andi	a4,a4,32
    80003c7c:	fc071ae3          	bnez	a4,80003c50 <uartintr+0xe0>
    80003c80:	00008067          	ret
    80003c84:	00008067          	ret

0000000080003c88 <kinit>:
    80003c88:	fc010113          	addi	sp,sp,-64
    80003c8c:	02913423          	sd	s1,40(sp)
    80003c90:	fffff7b7          	lui	a5,0xfffff
    80003c94:	00004497          	auipc	s1,0x4
    80003c98:	14b48493          	addi	s1,s1,331 # 80007ddf <end+0xfff>
    80003c9c:	02813823          	sd	s0,48(sp)
    80003ca0:	01313c23          	sd	s3,24(sp)
    80003ca4:	00f4f4b3          	and	s1,s1,a5
    80003ca8:	02113c23          	sd	ra,56(sp)
    80003cac:	03213023          	sd	s2,32(sp)
    80003cb0:	01413823          	sd	s4,16(sp)
    80003cb4:	01513423          	sd	s5,8(sp)
    80003cb8:	04010413          	addi	s0,sp,64
    80003cbc:	000017b7          	lui	a5,0x1
    80003cc0:	01100993          	li	s3,17
    80003cc4:	00f487b3          	add	a5,s1,a5
    80003cc8:	01b99993          	slli	s3,s3,0x1b
    80003ccc:	06f9e063          	bltu	s3,a5,80003d2c <kinit+0xa4>
    80003cd0:	00003a97          	auipc	s5,0x3
    80003cd4:	110a8a93          	addi	s5,s5,272 # 80006de0 <end>
    80003cd8:	0754ec63          	bltu	s1,s5,80003d50 <kinit+0xc8>
    80003cdc:	0734fa63          	bgeu	s1,s3,80003d50 <kinit+0xc8>
    80003ce0:	00088a37          	lui	s4,0x88
    80003ce4:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80003ce8:	00002917          	auipc	s2,0x2
    80003cec:	e2890913          	addi	s2,s2,-472 # 80005b10 <kmem>
    80003cf0:	00ca1a13          	slli	s4,s4,0xc
    80003cf4:	0140006f          	j	80003d08 <kinit+0x80>
    80003cf8:	000017b7          	lui	a5,0x1
    80003cfc:	00f484b3          	add	s1,s1,a5
    80003d00:	0554e863          	bltu	s1,s5,80003d50 <kinit+0xc8>
    80003d04:	0534f663          	bgeu	s1,s3,80003d50 <kinit+0xc8>
    80003d08:	00001637          	lui	a2,0x1
    80003d0c:	00100593          	li	a1,1
    80003d10:	00048513          	mv	a0,s1
    80003d14:	00000097          	auipc	ra,0x0
    80003d18:	5e4080e7          	jalr	1508(ra) # 800042f8 <__memset>
    80003d1c:	00093783          	ld	a5,0(s2)
    80003d20:	00f4b023          	sd	a5,0(s1)
    80003d24:	00993023          	sd	s1,0(s2)
    80003d28:	fd4498e3          	bne	s1,s4,80003cf8 <kinit+0x70>
    80003d2c:	03813083          	ld	ra,56(sp)
    80003d30:	03013403          	ld	s0,48(sp)
    80003d34:	02813483          	ld	s1,40(sp)
    80003d38:	02013903          	ld	s2,32(sp)
    80003d3c:	01813983          	ld	s3,24(sp)
    80003d40:	01013a03          	ld	s4,16(sp)
    80003d44:	00813a83          	ld	s5,8(sp)
    80003d48:	04010113          	addi	sp,sp,64
    80003d4c:	00008067          	ret
    80003d50:	00001517          	auipc	a0,0x1
    80003d54:	51050513          	addi	a0,a0,1296 # 80005260 <digits+0x18>
    80003d58:	fffff097          	auipc	ra,0xfffff
    80003d5c:	4b4080e7          	jalr	1204(ra) # 8000320c <panic>

0000000080003d60 <freerange>:
    80003d60:	fc010113          	addi	sp,sp,-64
    80003d64:	000017b7          	lui	a5,0x1
    80003d68:	02913423          	sd	s1,40(sp)
    80003d6c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80003d70:	009504b3          	add	s1,a0,s1
    80003d74:	fffff537          	lui	a0,0xfffff
    80003d78:	02813823          	sd	s0,48(sp)
    80003d7c:	02113c23          	sd	ra,56(sp)
    80003d80:	03213023          	sd	s2,32(sp)
    80003d84:	01313c23          	sd	s3,24(sp)
    80003d88:	01413823          	sd	s4,16(sp)
    80003d8c:	01513423          	sd	s5,8(sp)
    80003d90:	01613023          	sd	s6,0(sp)
    80003d94:	04010413          	addi	s0,sp,64
    80003d98:	00a4f4b3          	and	s1,s1,a0
    80003d9c:	00f487b3          	add	a5,s1,a5
    80003da0:	06f5e463          	bltu	a1,a5,80003e08 <freerange+0xa8>
    80003da4:	00003a97          	auipc	s5,0x3
    80003da8:	03ca8a93          	addi	s5,s5,60 # 80006de0 <end>
    80003dac:	0954e263          	bltu	s1,s5,80003e30 <freerange+0xd0>
    80003db0:	01100993          	li	s3,17
    80003db4:	01b99993          	slli	s3,s3,0x1b
    80003db8:	0734fc63          	bgeu	s1,s3,80003e30 <freerange+0xd0>
    80003dbc:	00058a13          	mv	s4,a1
    80003dc0:	00002917          	auipc	s2,0x2
    80003dc4:	d5090913          	addi	s2,s2,-688 # 80005b10 <kmem>
    80003dc8:	00002b37          	lui	s6,0x2
    80003dcc:	0140006f          	j	80003de0 <freerange+0x80>
    80003dd0:	000017b7          	lui	a5,0x1
    80003dd4:	00f484b3          	add	s1,s1,a5
    80003dd8:	0554ec63          	bltu	s1,s5,80003e30 <freerange+0xd0>
    80003ddc:	0534fa63          	bgeu	s1,s3,80003e30 <freerange+0xd0>
    80003de0:	00001637          	lui	a2,0x1
    80003de4:	00100593          	li	a1,1
    80003de8:	00048513          	mv	a0,s1
    80003dec:	00000097          	auipc	ra,0x0
    80003df0:	50c080e7          	jalr	1292(ra) # 800042f8 <__memset>
    80003df4:	00093703          	ld	a4,0(s2)
    80003df8:	016487b3          	add	a5,s1,s6
    80003dfc:	00e4b023          	sd	a4,0(s1)
    80003e00:	00993023          	sd	s1,0(s2)
    80003e04:	fcfa76e3          	bgeu	s4,a5,80003dd0 <freerange+0x70>
    80003e08:	03813083          	ld	ra,56(sp)
    80003e0c:	03013403          	ld	s0,48(sp)
    80003e10:	02813483          	ld	s1,40(sp)
    80003e14:	02013903          	ld	s2,32(sp)
    80003e18:	01813983          	ld	s3,24(sp)
    80003e1c:	01013a03          	ld	s4,16(sp)
    80003e20:	00813a83          	ld	s5,8(sp)
    80003e24:	00013b03          	ld	s6,0(sp)
    80003e28:	04010113          	addi	sp,sp,64
    80003e2c:	00008067          	ret
    80003e30:	00001517          	auipc	a0,0x1
    80003e34:	43050513          	addi	a0,a0,1072 # 80005260 <digits+0x18>
    80003e38:	fffff097          	auipc	ra,0xfffff
    80003e3c:	3d4080e7          	jalr	980(ra) # 8000320c <panic>

0000000080003e40 <kfree>:
    80003e40:	fe010113          	addi	sp,sp,-32
    80003e44:	00813823          	sd	s0,16(sp)
    80003e48:	00113c23          	sd	ra,24(sp)
    80003e4c:	00913423          	sd	s1,8(sp)
    80003e50:	02010413          	addi	s0,sp,32
    80003e54:	03451793          	slli	a5,a0,0x34
    80003e58:	04079c63          	bnez	a5,80003eb0 <kfree+0x70>
    80003e5c:	00003797          	auipc	a5,0x3
    80003e60:	f8478793          	addi	a5,a5,-124 # 80006de0 <end>
    80003e64:	00050493          	mv	s1,a0
    80003e68:	04f56463          	bltu	a0,a5,80003eb0 <kfree+0x70>
    80003e6c:	01100793          	li	a5,17
    80003e70:	01b79793          	slli	a5,a5,0x1b
    80003e74:	02f57e63          	bgeu	a0,a5,80003eb0 <kfree+0x70>
    80003e78:	00001637          	lui	a2,0x1
    80003e7c:	00100593          	li	a1,1
    80003e80:	00000097          	auipc	ra,0x0
    80003e84:	478080e7          	jalr	1144(ra) # 800042f8 <__memset>
    80003e88:	00002797          	auipc	a5,0x2
    80003e8c:	c8878793          	addi	a5,a5,-888 # 80005b10 <kmem>
    80003e90:	0007b703          	ld	a4,0(a5)
    80003e94:	01813083          	ld	ra,24(sp)
    80003e98:	01013403          	ld	s0,16(sp)
    80003e9c:	00e4b023          	sd	a4,0(s1)
    80003ea0:	0097b023          	sd	s1,0(a5)
    80003ea4:	00813483          	ld	s1,8(sp)
    80003ea8:	02010113          	addi	sp,sp,32
    80003eac:	00008067          	ret
    80003eb0:	00001517          	auipc	a0,0x1
    80003eb4:	3b050513          	addi	a0,a0,944 # 80005260 <digits+0x18>
    80003eb8:	fffff097          	auipc	ra,0xfffff
    80003ebc:	354080e7          	jalr	852(ra) # 8000320c <panic>

0000000080003ec0 <kalloc>:
    80003ec0:	fe010113          	addi	sp,sp,-32
    80003ec4:	00813823          	sd	s0,16(sp)
    80003ec8:	00913423          	sd	s1,8(sp)
    80003ecc:	00113c23          	sd	ra,24(sp)
    80003ed0:	02010413          	addi	s0,sp,32
    80003ed4:	00002797          	auipc	a5,0x2
    80003ed8:	c3c78793          	addi	a5,a5,-964 # 80005b10 <kmem>
    80003edc:	0007b483          	ld	s1,0(a5)
    80003ee0:	02048063          	beqz	s1,80003f00 <kalloc+0x40>
    80003ee4:	0004b703          	ld	a4,0(s1)
    80003ee8:	00001637          	lui	a2,0x1
    80003eec:	00500593          	li	a1,5
    80003ef0:	00048513          	mv	a0,s1
    80003ef4:	00e7b023          	sd	a4,0(a5)
    80003ef8:	00000097          	auipc	ra,0x0
    80003efc:	400080e7          	jalr	1024(ra) # 800042f8 <__memset>
    80003f00:	01813083          	ld	ra,24(sp)
    80003f04:	01013403          	ld	s0,16(sp)
    80003f08:	00048513          	mv	a0,s1
    80003f0c:	00813483          	ld	s1,8(sp)
    80003f10:	02010113          	addi	sp,sp,32
    80003f14:	00008067          	ret

0000000080003f18 <initlock>:
    80003f18:	ff010113          	addi	sp,sp,-16
    80003f1c:	00813423          	sd	s0,8(sp)
    80003f20:	01010413          	addi	s0,sp,16
    80003f24:	00813403          	ld	s0,8(sp)
    80003f28:	00b53423          	sd	a1,8(a0)
    80003f2c:	00052023          	sw	zero,0(a0)
    80003f30:	00053823          	sd	zero,16(a0)
    80003f34:	01010113          	addi	sp,sp,16
    80003f38:	00008067          	ret

0000000080003f3c <acquire>:
    80003f3c:	fe010113          	addi	sp,sp,-32
    80003f40:	00813823          	sd	s0,16(sp)
    80003f44:	00913423          	sd	s1,8(sp)
    80003f48:	00113c23          	sd	ra,24(sp)
    80003f4c:	01213023          	sd	s2,0(sp)
    80003f50:	02010413          	addi	s0,sp,32
    80003f54:	00050493          	mv	s1,a0
    80003f58:	10002973          	csrr	s2,sstatus
    80003f5c:	100027f3          	csrr	a5,sstatus
    80003f60:	ffd7f793          	andi	a5,a5,-3
    80003f64:	10079073          	csrw	sstatus,a5
    80003f68:	fffff097          	auipc	ra,0xfffff
    80003f6c:	8e8080e7          	jalr	-1816(ra) # 80002850 <mycpu>
    80003f70:	07852783          	lw	a5,120(a0)
    80003f74:	06078e63          	beqz	a5,80003ff0 <acquire+0xb4>
    80003f78:	fffff097          	auipc	ra,0xfffff
    80003f7c:	8d8080e7          	jalr	-1832(ra) # 80002850 <mycpu>
    80003f80:	07852783          	lw	a5,120(a0)
    80003f84:	0004a703          	lw	a4,0(s1)
    80003f88:	0017879b          	addiw	a5,a5,1
    80003f8c:	06f52c23          	sw	a5,120(a0)
    80003f90:	04071063          	bnez	a4,80003fd0 <acquire+0x94>
    80003f94:	00100713          	li	a4,1
    80003f98:	00070793          	mv	a5,a4
    80003f9c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80003fa0:	0007879b          	sext.w	a5,a5
    80003fa4:	fe079ae3          	bnez	a5,80003f98 <acquire+0x5c>
    80003fa8:	0ff0000f          	fence
    80003fac:	fffff097          	auipc	ra,0xfffff
    80003fb0:	8a4080e7          	jalr	-1884(ra) # 80002850 <mycpu>
    80003fb4:	01813083          	ld	ra,24(sp)
    80003fb8:	01013403          	ld	s0,16(sp)
    80003fbc:	00a4b823          	sd	a0,16(s1)
    80003fc0:	00013903          	ld	s2,0(sp)
    80003fc4:	00813483          	ld	s1,8(sp)
    80003fc8:	02010113          	addi	sp,sp,32
    80003fcc:	00008067          	ret
    80003fd0:	0104b903          	ld	s2,16(s1)
    80003fd4:	fffff097          	auipc	ra,0xfffff
    80003fd8:	87c080e7          	jalr	-1924(ra) # 80002850 <mycpu>
    80003fdc:	faa91ce3          	bne	s2,a0,80003f94 <acquire+0x58>
    80003fe0:	00001517          	auipc	a0,0x1
    80003fe4:	28850513          	addi	a0,a0,648 # 80005268 <digits+0x20>
    80003fe8:	fffff097          	auipc	ra,0xfffff
    80003fec:	224080e7          	jalr	548(ra) # 8000320c <panic>
    80003ff0:	00195913          	srli	s2,s2,0x1
    80003ff4:	fffff097          	auipc	ra,0xfffff
    80003ff8:	85c080e7          	jalr	-1956(ra) # 80002850 <mycpu>
    80003ffc:	00197913          	andi	s2,s2,1
    80004000:	07252e23          	sw	s2,124(a0)
    80004004:	f75ff06f          	j	80003f78 <acquire+0x3c>

0000000080004008 <release>:
    80004008:	fe010113          	addi	sp,sp,-32
    8000400c:	00813823          	sd	s0,16(sp)
    80004010:	00113c23          	sd	ra,24(sp)
    80004014:	00913423          	sd	s1,8(sp)
    80004018:	01213023          	sd	s2,0(sp)
    8000401c:	02010413          	addi	s0,sp,32
    80004020:	00052783          	lw	a5,0(a0)
    80004024:	00079a63          	bnez	a5,80004038 <release+0x30>
    80004028:	00001517          	auipc	a0,0x1
    8000402c:	24850513          	addi	a0,a0,584 # 80005270 <digits+0x28>
    80004030:	fffff097          	auipc	ra,0xfffff
    80004034:	1dc080e7          	jalr	476(ra) # 8000320c <panic>
    80004038:	01053903          	ld	s2,16(a0)
    8000403c:	00050493          	mv	s1,a0
    80004040:	fffff097          	auipc	ra,0xfffff
    80004044:	810080e7          	jalr	-2032(ra) # 80002850 <mycpu>
    80004048:	fea910e3          	bne	s2,a0,80004028 <release+0x20>
    8000404c:	0004b823          	sd	zero,16(s1)
    80004050:	0ff0000f          	fence
    80004054:	0f50000f          	fence	iorw,ow
    80004058:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000405c:	ffffe097          	auipc	ra,0xffffe
    80004060:	7f4080e7          	jalr	2036(ra) # 80002850 <mycpu>
    80004064:	100027f3          	csrr	a5,sstatus
    80004068:	0027f793          	andi	a5,a5,2
    8000406c:	04079a63          	bnez	a5,800040c0 <release+0xb8>
    80004070:	07852783          	lw	a5,120(a0)
    80004074:	02f05e63          	blez	a5,800040b0 <release+0xa8>
    80004078:	fff7871b          	addiw	a4,a5,-1
    8000407c:	06e52c23          	sw	a4,120(a0)
    80004080:	00071c63          	bnez	a4,80004098 <release+0x90>
    80004084:	07c52783          	lw	a5,124(a0)
    80004088:	00078863          	beqz	a5,80004098 <release+0x90>
    8000408c:	100027f3          	csrr	a5,sstatus
    80004090:	0027e793          	ori	a5,a5,2
    80004094:	10079073          	csrw	sstatus,a5
    80004098:	01813083          	ld	ra,24(sp)
    8000409c:	01013403          	ld	s0,16(sp)
    800040a0:	00813483          	ld	s1,8(sp)
    800040a4:	00013903          	ld	s2,0(sp)
    800040a8:	02010113          	addi	sp,sp,32
    800040ac:	00008067          	ret
    800040b0:	00001517          	auipc	a0,0x1
    800040b4:	1e050513          	addi	a0,a0,480 # 80005290 <digits+0x48>
    800040b8:	fffff097          	auipc	ra,0xfffff
    800040bc:	154080e7          	jalr	340(ra) # 8000320c <panic>
    800040c0:	00001517          	auipc	a0,0x1
    800040c4:	1b850513          	addi	a0,a0,440 # 80005278 <digits+0x30>
    800040c8:	fffff097          	auipc	ra,0xfffff
    800040cc:	144080e7          	jalr	324(ra) # 8000320c <panic>

00000000800040d0 <holding>:
    800040d0:	00052783          	lw	a5,0(a0)
    800040d4:	00079663          	bnez	a5,800040e0 <holding+0x10>
    800040d8:	00000513          	li	a0,0
    800040dc:	00008067          	ret
    800040e0:	fe010113          	addi	sp,sp,-32
    800040e4:	00813823          	sd	s0,16(sp)
    800040e8:	00913423          	sd	s1,8(sp)
    800040ec:	00113c23          	sd	ra,24(sp)
    800040f0:	02010413          	addi	s0,sp,32
    800040f4:	01053483          	ld	s1,16(a0)
    800040f8:	ffffe097          	auipc	ra,0xffffe
    800040fc:	758080e7          	jalr	1880(ra) # 80002850 <mycpu>
    80004100:	01813083          	ld	ra,24(sp)
    80004104:	01013403          	ld	s0,16(sp)
    80004108:	40a48533          	sub	a0,s1,a0
    8000410c:	00153513          	seqz	a0,a0
    80004110:	00813483          	ld	s1,8(sp)
    80004114:	02010113          	addi	sp,sp,32
    80004118:	00008067          	ret

000000008000411c <push_off>:
    8000411c:	fe010113          	addi	sp,sp,-32
    80004120:	00813823          	sd	s0,16(sp)
    80004124:	00113c23          	sd	ra,24(sp)
    80004128:	00913423          	sd	s1,8(sp)
    8000412c:	02010413          	addi	s0,sp,32
    80004130:	100024f3          	csrr	s1,sstatus
    80004134:	100027f3          	csrr	a5,sstatus
    80004138:	ffd7f793          	andi	a5,a5,-3
    8000413c:	10079073          	csrw	sstatus,a5
    80004140:	ffffe097          	auipc	ra,0xffffe
    80004144:	710080e7          	jalr	1808(ra) # 80002850 <mycpu>
    80004148:	07852783          	lw	a5,120(a0)
    8000414c:	02078663          	beqz	a5,80004178 <push_off+0x5c>
    80004150:	ffffe097          	auipc	ra,0xffffe
    80004154:	700080e7          	jalr	1792(ra) # 80002850 <mycpu>
    80004158:	07852783          	lw	a5,120(a0)
    8000415c:	01813083          	ld	ra,24(sp)
    80004160:	01013403          	ld	s0,16(sp)
    80004164:	0017879b          	addiw	a5,a5,1
    80004168:	06f52c23          	sw	a5,120(a0)
    8000416c:	00813483          	ld	s1,8(sp)
    80004170:	02010113          	addi	sp,sp,32
    80004174:	00008067          	ret
    80004178:	0014d493          	srli	s1,s1,0x1
    8000417c:	ffffe097          	auipc	ra,0xffffe
    80004180:	6d4080e7          	jalr	1748(ra) # 80002850 <mycpu>
    80004184:	0014f493          	andi	s1,s1,1
    80004188:	06952e23          	sw	s1,124(a0)
    8000418c:	fc5ff06f          	j	80004150 <push_off+0x34>

0000000080004190 <pop_off>:
    80004190:	ff010113          	addi	sp,sp,-16
    80004194:	00813023          	sd	s0,0(sp)
    80004198:	00113423          	sd	ra,8(sp)
    8000419c:	01010413          	addi	s0,sp,16
    800041a0:	ffffe097          	auipc	ra,0xffffe
    800041a4:	6b0080e7          	jalr	1712(ra) # 80002850 <mycpu>
    800041a8:	100027f3          	csrr	a5,sstatus
    800041ac:	0027f793          	andi	a5,a5,2
    800041b0:	04079663          	bnez	a5,800041fc <pop_off+0x6c>
    800041b4:	07852783          	lw	a5,120(a0)
    800041b8:	02f05a63          	blez	a5,800041ec <pop_off+0x5c>
    800041bc:	fff7871b          	addiw	a4,a5,-1
    800041c0:	06e52c23          	sw	a4,120(a0)
    800041c4:	00071c63          	bnez	a4,800041dc <pop_off+0x4c>
    800041c8:	07c52783          	lw	a5,124(a0)
    800041cc:	00078863          	beqz	a5,800041dc <pop_off+0x4c>
    800041d0:	100027f3          	csrr	a5,sstatus
    800041d4:	0027e793          	ori	a5,a5,2
    800041d8:	10079073          	csrw	sstatus,a5
    800041dc:	00813083          	ld	ra,8(sp)
    800041e0:	00013403          	ld	s0,0(sp)
    800041e4:	01010113          	addi	sp,sp,16
    800041e8:	00008067          	ret
    800041ec:	00001517          	auipc	a0,0x1
    800041f0:	0a450513          	addi	a0,a0,164 # 80005290 <digits+0x48>
    800041f4:	fffff097          	auipc	ra,0xfffff
    800041f8:	018080e7          	jalr	24(ra) # 8000320c <panic>
    800041fc:	00001517          	auipc	a0,0x1
    80004200:	07c50513          	addi	a0,a0,124 # 80005278 <digits+0x30>
    80004204:	fffff097          	auipc	ra,0xfffff
    80004208:	008080e7          	jalr	8(ra) # 8000320c <panic>

000000008000420c <push_on>:
    8000420c:	fe010113          	addi	sp,sp,-32
    80004210:	00813823          	sd	s0,16(sp)
    80004214:	00113c23          	sd	ra,24(sp)
    80004218:	00913423          	sd	s1,8(sp)
    8000421c:	02010413          	addi	s0,sp,32
    80004220:	100024f3          	csrr	s1,sstatus
    80004224:	100027f3          	csrr	a5,sstatus
    80004228:	0027e793          	ori	a5,a5,2
    8000422c:	10079073          	csrw	sstatus,a5
    80004230:	ffffe097          	auipc	ra,0xffffe
    80004234:	620080e7          	jalr	1568(ra) # 80002850 <mycpu>
    80004238:	07852783          	lw	a5,120(a0)
    8000423c:	02078663          	beqz	a5,80004268 <push_on+0x5c>
    80004240:	ffffe097          	auipc	ra,0xffffe
    80004244:	610080e7          	jalr	1552(ra) # 80002850 <mycpu>
    80004248:	07852783          	lw	a5,120(a0)
    8000424c:	01813083          	ld	ra,24(sp)
    80004250:	01013403          	ld	s0,16(sp)
    80004254:	0017879b          	addiw	a5,a5,1
    80004258:	06f52c23          	sw	a5,120(a0)
    8000425c:	00813483          	ld	s1,8(sp)
    80004260:	02010113          	addi	sp,sp,32
    80004264:	00008067          	ret
    80004268:	0014d493          	srli	s1,s1,0x1
    8000426c:	ffffe097          	auipc	ra,0xffffe
    80004270:	5e4080e7          	jalr	1508(ra) # 80002850 <mycpu>
    80004274:	0014f493          	andi	s1,s1,1
    80004278:	06952e23          	sw	s1,124(a0)
    8000427c:	fc5ff06f          	j	80004240 <push_on+0x34>

0000000080004280 <pop_on>:
    80004280:	ff010113          	addi	sp,sp,-16
    80004284:	00813023          	sd	s0,0(sp)
    80004288:	00113423          	sd	ra,8(sp)
    8000428c:	01010413          	addi	s0,sp,16
    80004290:	ffffe097          	auipc	ra,0xffffe
    80004294:	5c0080e7          	jalr	1472(ra) # 80002850 <mycpu>
    80004298:	100027f3          	csrr	a5,sstatus
    8000429c:	0027f793          	andi	a5,a5,2
    800042a0:	04078463          	beqz	a5,800042e8 <pop_on+0x68>
    800042a4:	07852783          	lw	a5,120(a0)
    800042a8:	02f05863          	blez	a5,800042d8 <pop_on+0x58>
    800042ac:	fff7879b          	addiw	a5,a5,-1
    800042b0:	06f52c23          	sw	a5,120(a0)
    800042b4:	07853783          	ld	a5,120(a0)
    800042b8:	00079863          	bnez	a5,800042c8 <pop_on+0x48>
    800042bc:	100027f3          	csrr	a5,sstatus
    800042c0:	ffd7f793          	andi	a5,a5,-3
    800042c4:	10079073          	csrw	sstatus,a5
    800042c8:	00813083          	ld	ra,8(sp)
    800042cc:	00013403          	ld	s0,0(sp)
    800042d0:	01010113          	addi	sp,sp,16
    800042d4:	00008067          	ret
    800042d8:	00001517          	auipc	a0,0x1
    800042dc:	fe050513          	addi	a0,a0,-32 # 800052b8 <digits+0x70>
    800042e0:	fffff097          	auipc	ra,0xfffff
    800042e4:	f2c080e7          	jalr	-212(ra) # 8000320c <panic>
    800042e8:	00001517          	auipc	a0,0x1
    800042ec:	fb050513          	addi	a0,a0,-80 # 80005298 <digits+0x50>
    800042f0:	fffff097          	auipc	ra,0xfffff
    800042f4:	f1c080e7          	jalr	-228(ra) # 8000320c <panic>

00000000800042f8 <__memset>:
    800042f8:	ff010113          	addi	sp,sp,-16
    800042fc:	00813423          	sd	s0,8(sp)
    80004300:	01010413          	addi	s0,sp,16
    80004304:	1a060e63          	beqz	a2,800044c0 <__memset+0x1c8>
    80004308:	40a007b3          	neg	a5,a0
    8000430c:	0077f793          	andi	a5,a5,7
    80004310:	00778693          	addi	a3,a5,7
    80004314:	00b00813          	li	a6,11
    80004318:	0ff5f593          	andi	a1,a1,255
    8000431c:	fff6071b          	addiw	a4,a2,-1
    80004320:	1b06e663          	bltu	a3,a6,800044cc <__memset+0x1d4>
    80004324:	1cd76463          	bltu	a4,a3,800044ec <__memset+0x1f4>
    80004328:	1a078e63          	beqz	a5,800044e4 <__memset+0x1ec>
    8000432c:	00b50023          	sb	a1,0(a0)
    80004330:	00100713          	li	a4,1
    80004334:	1ae78463          	beq	a5,a4,800044dc <__memset+0x1e4>
    80004338:	00b500a3          	sb	a1,1(a0)
    8000433c:	00200713          	li	a4,2
    80004340:	1ae78a63          	beq	a5,a4,800044f4 <__memset+0x1fc>
    80004344:	00b50123          	sb	a1,2(a0)
    80004348:	00300713          	li	a4,3
    8000434c:	18e78463          	beq	a5,a4,800044d4 <__memset+0x1dc>
    80004350:	00b501a3          	sb	a1,3(a0)
    80004354:	00400713          	li	a4,4
    80004358:	1ae78263          	beq	a5,a4,800044fc <__memset+0x204>
    8000435c:	00b50223          	sb	a1,4(a0)
    80004360:	00500713          	li	a4,5
    80004364:	1ae78063          	beq	a5,a4,80004504 <__memset+0x20c>
    80004368:	00b502a3          	sb	a1,5(a0)
    8000436c:	00700713          	li	a4,7
    80004370:	18e79e63          	bne	a5,a4,8000450c <__memset+0x214>
    80004374:	00b50323          	sb	a1,6(a0)
    80004378:	00700e93          	li	t4,7
    8000437c:	00859713          	slli	a4,a1,0x8
    80004380:	00e5e733          	or	a4,a1,a4
    80004384:	01059e13          	slli	t3,a1,0x10
    80004388:	01c76e33          	or	t3,a4,t3
    8000438c:	01859313          	slli	t1,a1,0x18
    80004390:	006e6333          	or	t1,t3,t1
    80004394:	02059893          	slli	a7,a1,0x20
    80004398:	40f60e3b          	subw	t3,a2,a5
    8000439c:	011368b3          	or	a7,t1,a7
    800043a0:	02859813          	slli	a6,a1,0x28
    800043a4:	0108e833          	or	a6,a7,a6
    800043a8:	03059693          	slli	a3,a1,0x30
    800043ac:	003e589b          	srliw	a7,t3,0x3
    800043b0:	00d866b3          	or	a3,a6,a3
    800043b4:	03859713          	slli	a4,a1,0x38
    800043b8:	00389813          	slli	a6,a7,0x3
    800043bc:	00f507b3          	add	a5,a0,a5
    800043c0:	00e6e733          	or	a4,a3,a4
    800043c4:	000e089b          	sext.w	a7,t3
    800043c8:	00f806b3          	add	a3,a6,a5
    800043cc:	00e7b023          	sd	a4,0(a5)
    800043d0:	00878793          	addi	a5,a5,8
    800043d4:	fed79ce3          	bne	a5,a3,800043cc <__memset+0xd4>
    800043d8:	ff8e7793          	andi	a5,t3,-8
    800043dc:	0007871b          	sext.w	a4,a5
    800043e0:	01d787bb          	addw	a5,a5,t4
    800043e4:	0ce88e63          	beq	a7,a4,800044c0 <__memset+0x1c8>
    800043e8:	00f50733          	add	a4,a0,a5
    800043ec:	00b70023          	sb	a1,0(a4)
    800043f0:	0017871b          	addiw	a4,a5,1
    800043f4:	0cc77663          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    800043f8:	00e50733          	add	a4,a0,a4
    800043fc:	00b70023          	sb	a1,0(a4)
    80004400:	0027871b          	addiw	a4,a5,2
    80004404:	0ac77e63          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004408:	00e50733          	add	a4,a0,a4
    8000440c:	00b70023          	sb	a1,0(a4)
    80004410:	0037871b          	addiw	a4,a5,3
    80004414:	0ac77663          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004418:	00e50733          	add	a4,a0,a4
    8000441c:	00b70023          	sb	a1,0(a4)
    80004420:	0047871b          	addiw	a4,a5,4
    80004424:	08c77e63          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004428:	00e50733          	add	a4,a0,a4
    8000442c:	00b70023          	sb	a1,0(a4)
    80004430:	0057871b          	addiw	a4,a5,5
    80004434:	08c77663          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004438:	00e50733          	add	a4,a0,a4
    8000443c:	00b70023          	sb	a1,0(a4)
    80004440:	0067871b          	addiw	a4,a5,6
    80004444:	06c77e63          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004448:	00e50733          	add	a4,a0,a4
    8000444c:	00b70023          	sb	a1,0(a4)
    80004450:	0077871b          	addiw	a4,a5,7
    80004454:	06c77663          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004458:	00e50733          	add	a4,a0,a4
    8000445c:	00b70023          	sb	a1,0(a4)
    80004460:	0087871b          	addiw	a4,a5,8
    80004464:	04c77e63          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004468:	00e50733          	add	a4,a0,a4
    8000446c:	00b70023          	sb	a1,0(a4)
    80004470:	0097871b          	addiw	a4,a5,9
    80004474:	04c77663          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004478:	00e50733          	add	a4,a0,a4
    8000447c:	00b70023          	sb	a1,0(a4)
    80004480:	00a7871b          	addiw	a4,a5,10
    80004484:	02c77e63          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004488:	00e50733          	add	a4,a0,a4
    8000448c:	00b70023          	sb	a1,0(a4)
    80004490:	00b7871b          	addiw	a4,a5,11
    80004494:	02c77663          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    80004498:	00e50733          	add	a4,a0,a4
    8000449c:	00b70023          	sb	a1,0(a4)
    800044a0:	00c7871b          	addiw	a4,a5,12
    800044a4:	00c77e63          	bgeu	a4,a2,800044c0 <__memset+0x1c8>
    800044a8:	00e50733          	add	a4,a0,a4
    800044ac:	00b70023          	sb	a1,0(a4)
    800044b0:	00d7879b          	addiw	a5,a5,13
    800044b4:	00c7f663          	bgeu	a5,a2,800044c0 <__memset+0x1c8>
    800044b8:	00f507b3          	add	a5,a0,a5
    800044bc:	00b78023          	sb	a1,0(a5)
    800044c0:	00813403          	ld	s0,8(sp)
    800044c4:	01010113          	addi	sp,sp,16
    800044c8:	00008067          	ret
    800044cc:	00b00693          	li	a3,11
    800044d0:	e55ff06f          	j	80004324 <__memset+0x2c>
    800044d4:	00300e93          	li	t4,3
    800044d8:	ea5ff06f          	j	8000437c <__memset+0x84>
    800044dc:	00100e93          	li	t4,1
    800044e0:	e9dff06f          	j	8000437c <__memset+0x84>
    800044e4:	00000e93          	li	t4,0
    800044e8:	e95ff06f          	j	8000437c <__memset+0x84>
    800044ec:	00000793          	li	a5,0
    800044f0:	ef9ff06f          	j	800043e8 <__memset+0xf0>
    800044f4:	00200e93          	li	t4,2
    800044f8:	e85ff06f          	j	8000437c <__memset+0x84>
    800044fc:	00400e93          	li	t4,4
    80004500:	e7dff06f          	j	8000437c <__memset+0x84>
    80004504:	00500e93          	li	t4,5
    80004508:	e75ff06f          	j	8000437c <__memset+0x84>
    8000450c:	00600e93          	li	t4,6
    80004510:	e6dff06f          	j	8000437c <__memset+0x84>

0000000080004514 <__memmove>:
    80004514:	ff010113          	addi	sp,sp,-16
    80004518:	00813423          	sd	s0,8(sp)
    8000451c:	01010413          	addi	s0,sp,16
    80004520:	0e060863          	beqz	a2,80004610 <__memmove+0xfc>
    80004524:	fff6069b          	addiw	a3,a2,-1
    80004528:	0006881b          	sext.w	a6,a3
    8000452c:	0ea5e863          	bltu	a1,a0,8000461c <__memmove+0x108>
    80004530:	00758713          	addi	a4,a1,7
    80004534:	00a5e7b3          	or	a5,a1,a0
    80004538:	40a70733          	sub	a4,a4,a0
    8000453c:	0077f793          	andi	a5,a5,7
    80004540:	00f73713          	sltiu	a4,a4,15
    80004544:	00174713          	xori	a4,a4,1
    80004548:	0017b793          	seqz	a5,a5
    8000454c:	00e7f7b3          	and	a5,a5,a4
    80004550:	10078863          	beqz	a5,80004660 <__memmove+0x14c>
    80004554:	00900793          	li	a5,9
    80004558:	1107f463          	bgeu	a5,a6,80004660 <__memmove+0x14c>
    8000455c:	0036581b          	srliw	a6,a2,0x3
    80004560:	fff8081b          	addiw	a6,a6,-1
    80004564:	02081813          	slli	a6,a6,0x20
    80004568:	01d85893          	srli	a7,a6,0x1d
    8000456c:	00858813          	addi	a6,a1,8
    80004570:	00058793          	mv	a5,a1
    80004574:	00050713          	mv	a4,a0
    80004578:	01088833          	add	a6,a7,a6
    8000457c:	0007b883          	ld	a7,0(a5)
    80004580:	00878793          	addi	a5,a5,8
    80004584:	00870713          	addi	a4,a4,8
    80004588:	ff173c23          	sd	a7,-8(a4)
    8000458c:	ff0798e3          	bne	a5,a6,8000457c <__memmove+0x68>
    80004590:	ff867713          	andi	a4,a2,-8
    80004594:	02071793          	slli	a5,a4,0x20
    80004598:	0207d793          	srli	a5,a5,0x20
    8000459c:	00f585b3          	add	a1,a1,a5
    800045a0:	40e686bb          	subw	a3,a3,a4
    800045a4:	00f507b3          	add	a5,a0,a5
    800045a8:	06e60463          	beq	a2,a4,80004610 <__memmove+0xfc>
    800045ac:	0005c703          	lbu	a4,0(a1)
    800045b0:	00e78023          	sb	a4,0(a5)
    800045b4:	04068e63          	beqz	a3,80004610 <__memmove+0xfc>
    800045b8:	0015c603          	lbu	a2,1(a1)
    800045bc:	00100713          	li	a4,1
    800045c0:	00c780a3          	sb	a2,1(a5)
    800045c4:	04e68663          	beq	a3,a4,80004610 <__memmove+0xfc>
    800045c8:	0025c603          	lbu	a2,2(a1)
    800045cc:	00200713          	li	a4,2
    800045d0:	00c78123          	sb	a2,2(a5)
    800045d4:	02e68e63          	beq	a3,a4,80004610 <__memmove+0xfc>
    800045d8:	0035c603          	lbu	a2,3(a1)
    800045dc:	00300713          	li	a4,3
    800045e0:	00c781a3          	sb	a2,3(a5)
    800045e4:	02e68663          	beq	a3,a4,80004610 <__memmove+0xfc>
    800045e8:	0045c603          	lbu	a2,4(a1)
    800045ec:	00400713          	li	a4,4
    800045f0:	00c78223          	sb	a2,4(a5)
    800045f4:	00e68e63          	beq	a3,a4,80004610 <__memmove+0xfc>
    800045f8:	0055c603          	lbu	a2,5(a1)
    800045fc:	00500713          	li	a4,5
    80004600:	00c782a3          	sb	a2,5(a5)
    80004604:	00e68663          	beq	a3,a4,80004610 <__memmove+0xfc>
    80004608:	0065c703          	lbu	a4,6(a1)
    8000460c:	00e78323          	sb	a4,6(a5)
    80004610:	00813403          	ld	s0,8(sp)
    80004614:	01010113          	addi	sp,sp,16
    80004618:	00008067          	ret
    8000461c:	02061713          	slli	a4,a2,0x20
    80004620:	02075713          	srli	a4,a4,0x20
    80004624:	00e587b3          	add	a5,a1,a4
    80004628:	f0f574e3          	bgeu	a0,a5,80004530 <__memmove+0x1c>
    8000462c:	02069613          	slli	a2,a3,0x20
    80004630:	02065613          	srli	a2,a2,0x20
    80004634:	fff64613          	not	a2,a2
    80004638:	00e50733          	add	a4,a0,a4
    8000463c:	00c78633          	add	a2,a5,a2
    80004640:	fff7c683          	lbu	a3,-1(a5)
    80004644:	fff78793          	addi	a5,a5,-1
    80004648:	fff70713          	addi	a4,a4,-1
    8000464c:	00d70023          	sb	a3,0(a4)
    80004650:	fec798e3          	bne	a5,a2,80004640 <__memmove+0x12c>
    80004654:	00813403          	ld	s0,8(sp)
    80004658:	01010113          	addi	sp,sp,16
    8000465c:	00008067          	ret
    80004660:	02069713          	slli	a4,a3,0x20
    80004664:	02075713          	srli	a4,a4,0x20
    80004668:	00170713          	addi	a4,a4,1
    8000466c:	00e50733          	add	a4,a0,a4
    80004670:	00050793          	mv	a5,a0
    80004674:	0005c683          	lbu	a3,0(a1)
    80004678:	00178793          	addi	a5,a5,1
    8000467c:	00158593          	addi	a1,a1,1
    80004680:	fed78fa3          	sb	a3,-1(a5)
    80004684:	fee798e3          	bne	a5,a4,80004674 <__memmove+0x160>
    80004688:	f89ff06f          	j	80004610 <__memmove+0xfc>

000000008000468c <__putc>:
    8000468c:	fe010113          	addi	sp,sp,-32
    80004690:	00813823          	sd	s0,16(sp)
    80004694:	00113c23          	sd	ra,24(sp)
    80004698:	02010413          	addi	s0,sp,32
    8000469c:	00050793          	mv	a5,a0
    800046a0:	fef40593          	addi	a1,s0,-17
    800046a4:	00100613          	li	a2,1
    800046a8:	00000513          	li	a0,0
    800046ac:	fef407a3          	sb	a5,-17(s0)
    800046b0:	fffff097          	auipc	ra,0xfffff
    800046b4:	b3c080e7          	jalr	-1220(ra) # 800031ec <console_write>
    800046b8:	01813083          	ld	ra,24(sp)
    800046bc:	01013403          	ld	s0,16(sp)
    800046c0:	02010113          	addi	sp,sp,32
    800046c4:	00008067          	ret

00000000800046c8 <__getc>:
    800046c8:	fe010113          	addi	sp,sp,-32
    800046cc:	00813823          	sd	s0,16(sp)
    800046d0:	00113c23          	sd	ra,24(sp)
    800046d4:	02010413          	addi	s0,sp,32
    800046d8:	fe840593          	addi	a1,s0,-24
    800046dc:	00100613          	li	a2,1
    800046e0:	00000513          	li	a0,0
    800046e4:	fffff097          	auipc	ra,0xfffff
    800046e8:	ae8080e7          	jalr	-1304(ra) # 800031cc <console_read>
    800046ec:	fe844503          	lbu	a0,-24(s0)
    800046f0:	01813083          	ld	ra,24(sp)
    800046f4:	01013403          	ld	s0,16(sp)
    800046f8:	02010113          	addi	sp,sp,32
    800046fc:	00008067          	ret

0000000080004700 <console_handler>:
    80004700:	fe010113          	addi	sp,sp,-32
    80004704:	00813823          	sd	s0,16(sp)
    80004708:	00113c23          	sd	ra,24(sp)
    8000470c:	00913423          	sd	s1,8(sp)
    80004710:	02010413          	addi	s0,sp,32
    80004714:	14202773          	csrr	a4,scause
    80004718:	100027f3          	csrr	a5,sstatus
    8000471c:	0027f793          	andi	a5,a5,2
    80004720:	06079e63          	bnez	a5,8000479c <console_handler+0x9c>
    80004724:	00074c63          	bltz	a4,8000473c <console_handler+0x3c>
    80004728:	01813083          	ld	ra,24(sp)
    8000472c:	01013403          	ld	s0,16(sp)
    80004730:	00813483          	ld	s1,8(sp)
    80004734:	02010113          	addi	sp,sp,32
    80004738:	00008067          	ret
    8000473c:	0ff77713          	andi	a4,a4,255
    80004740:	00900793          	li	a5,9
    80004744:	fef712e3          	bne	a4,a5,80004728 <console_handler+0x28>
    80004748:	ffffe097          	auipc	ra,0xffffe
    8000474c:	6dc080e7          	jalr	1756(ra) # 80002e24 <plic_claim>
    80004750:	00a00793          	li	a5,10
    80004754:	00050493          	mv	s1,a0
    80004758:	02f50c63          	beq	a0,a5,80004790 <console_handler+0x90>
    8000475c:	fc0506e3          	beqz	a0,80004728 <console_handler+0x28>
    80004760:	00050593          	mv	a1,a0
    80004764:	00001517          	auipc	a0,0x1
    80004768:	a5c50513          	addi	a0,a0,-1444 # 800051c0 <CONSOLE_STATUS+0x1b0>
    8000476c:	fffff097          	auipc	ra,0xfffff
    80004770:	afc080e7          	jalr	-1284(ra) # 80003268 <__printf>
    80004774:	01013403          	ld	s0,16(sp)
    80004778:	01813083          	ld	ra,24(sp)
    8000477c:	00048513          	mv	a0,s1
    80004780:	00813483          	ld	s1,8(sp)
    80004784:	02010113          	addi	sp,sp,32
    80004788:	ffffe317          	auipc	t1,0xffffe
    8000478c:	6d430067          	jr	1748(t1) # 80002e5c <plic_complete>
    80004790:	fffff097          	auipc	ra,0xfffff
    80004794:	3e0080e7          	jalr	992(ra) # 80003b70 <uartintr>
    80004798:	fddff06f          	j	80004774 <console_handler+0x74>
    8000479c:	00001517          	auipc	a0,0x1
    800047a0:	b2450513          	addi	a0,a0,-1244 # 800052c0 <digits+0x78>
    800047a4:	fffff097          	auipc	ra,0xfffff
    800047a8:	a68080e7          	jalr	-1432(ra) # 8000320c <panic>
	...
