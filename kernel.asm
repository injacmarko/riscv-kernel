
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00006117          	auipc	sp,0x6
    80000004:	be813103          	ld	sp,-1048(sp) # 80005be8 <_GLOBAL_OFFSET_TABLE_+0x10>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	0d5020ef          	jal	ra,800028f0 <start>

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
    80001094:	554010ef          	jal	ra,800025e8 <set_sp>

    call trap_dispatch
    80001098:	57c010ef          	jal	ra,80002614 <trap_dispatch>

    #uzmi sp iz trenutne niti za slucaj da se promenila
    call get_sp
    8000109c:	50c010ef          	jal	ra,800025a8 <get_sp>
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
    80001158:	00001097          	auipc	ra,0x1
    8000115c:	a64080e7          	jalr	-1436(ra) # 80001bbc <_ZN15MemoryAllocator8blockifyEm>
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
    80001530:	7347b783          	ld	a5,1844(a5) # 80005c60 <_ZN7KThread12sleepingHeadE>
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
    8000155c:	71073703          	ld	a4,1808(a4) # 80005c68 <_ZN7KThread7runningE>
    80001560:	02e6b823          	sd	a4,48(a3)
    running->nextSleeping = tek;
    80001564:	00004717          	auipc	a4,0x4
    80001568:	70473703          	ld	a4,1796(a4) # 80005c68 <_ZN7KThread7runningE>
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
    8000158c:	6e07b023          	sd	zero,1760(a5) # 80005c68 <_ZN7KThread7runningE>
    Scheduler::yield();
    80001590:	00000097          	auipc	ra,0x0
    80001594:	348080e7          	jalr	840(ra) # 800018d8 <_ZN9Scheduler5yieldEv>
    return 0;
    80001598:	00000513          	li	a0,0
}
    8000159c:	00813083          	ld	ra,8(sp)
    800015a0:	00013403          	ld	s0,0(sp)
    800015a4:	01010113          	addi	sp,sp,16
    800015a8:	00008067          	ret
    if (!ptek) sleepingHead = running;
    800015ac:	00004717          	auipc	a4,0x4
    800015b0:	6b470713          	addi	a4,a4,1716 # 80005c60 <_ZN7KThread12sleepingHeadE>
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
    800015cc:	6987b783          	ld	a5,1688(a5) # 80005c60 <_ZN7KThread12sleepingHeadE>
    800015d0:	06078a63          	beqz	a5,80001644 <_ZN7KThread7tryWakeEv+0x7c>
    sleepingHead->sleepTime--;
    800015d4:	0387a703          	lw	a4,56(a5)
    800015d8:	fff7071b          	addiw	a4,a4,-1
    800015dc:	02e7ac23          	sw	a4,56(a5)
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    800015e0:	00004517          	auipc	a0,0x4
    800015e4:	68053503          	ld	a0,1664(a0) # 80005c60 <_ZN7KThread12sleepingHeadE>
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
    80001618:	64f73623          	sd	a5,1612(a4) # 80005c60 <_ZN7KThread12sleepingHeadE>
        t->nextSleeping = nullptr;
    8000161c:	02053823          	sd	zero,48(a0)
        Scheduler::put(t);
    80001620:	00000097          	auipc	ra,0x0
    80001624:	234080e7          	jalr	564(ra) # 80001854 <_ZN9Scheduler3putEP7KThread>
    while (sleepingHead && sleepingHead->sleepTime == 0) {
    80001628:	00004517          	auipc	a0,0x4
    8000162c:	63853503          	ld	a0,1592(a0) # 80005c60 <_ZN7KThread12sleepingHeadE>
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
    80001660:	60c7b783          	ld	a5,1548(a5) # 80005c68 <_ZN7KThread7runningE>
    80001664:	0087b503          	ld	a0,8(a5)
    80001668:	00000097          	auipc	ra,0x0
    8000166c:	768080e7          	jalr	1896(ra) # 80001dd0 <_ZN15MemoryAllocator7memFreeEPv>
    80001670:	04051263          	bnez	a0,800016b4 <_ZN7KThread10threadExitEv+0x6c>
    if (MemoryAllocator::memFree((void*)running) != 0) return -2;
    80001674:	00004517          	auipc	a0,0x4
    80001678:	5f453503          	ld	a0,1524(a0) # 80005c68 <_ZN7KThread7runningE>
    8000167c:	00000097          	auipc	ra,0x0
    80001680:	754080e7          	jalr	1876(ra) # 80001dd0 <_ZN15MemoryAllocator7memFreeEPv>
    80001684:	00050493          	mv	s1,a0
    80001688:	02051a63          	bnez	a0,800016bc <_ZN7KThread10threadExitEv+0x74>

    running = nullptr;
    8000168c:	00004797          	auipc	a5,0x4
    80001690:	5c07be23          	sd	zero,1500(a5) # 80005c68 <_ZN7KThread7runningE>

    Scheduler::yield();
    80001694:	00000097          	auipc	ra,0x0
    80001698:	244080e7          	jalr	580(ra) # 800018d8 <_ZN9Scheduler5yieldEv>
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
    800016fc:	4c4080e7          	jalr	1220(ra) # 80001bbc <_ZN15MemoryAllocator8blockifyEm>
    80001700:	00000097          	auipc	ra,0x0
    80001704:	560080e7          	jalr	1376(ra) # 80001c60 <_ZN15MemoryAllocator8memAllocEm>
    80001708:	00a93023          	sd	a0,0(s2)
    if (*handle == nullptr) return -1;
    8000170c:	08050a63          	beqz	a0,800017a0 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_+0xdc>

    KThread* t = (KThread*)(*handle);

    t->sp = (uint64)stack_space;
    80001710:	00953023          	sd	s1,0(a0)
    t->stackStart = (uint64)stack_space - DEFAULT_STACK_SIZE - MEM_BLOCK_SIZE + 16;
    80001714:	fffff7b7          	lui	a5,0xfffff
    80001718:	fd078793          	addi	a5,a5,-48 # ffffffffffffefd0 <end+0xffffffff7fff80a0>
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
    80001778:	0e0080e7          	jalr	224(ra) # 80001854 <_ZN9Scheduler3putEP7KThread>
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

00000000800017a8 <_ZN8KConsole4initEv>:
#include "../../h/kernel/KConsole.h"

BoundedBuffer* KConsole::in = nullptr;
BoundedBuffer* KConsole::out = nullptr;

void KConsole::init() {
    800017a8:	fe010113          	addi	sp,sp,-32
    800017ac:	00113c23          	sd	ra,24(sp)
    800017b0:	00813823          	sd	s0,16(sp)
    800017b4:	00913423          	sd	s1,8(sp)
    800017b8:	02010413          	addi	s0,sp,32
    in = BoundedBuffer::create();
    800017bc:	00000097          	auipc	ra,0x0
    800017c0:	1c0080e7          	jalr	448(ra) # 8000197c <_ZN13BoundedBuffer6createEv>
    800017c4:	00004497          	auipc	s1,0x4
    800017c8:	4b448493          	addi	s1,s1,1204 # 80005c78 <_ZN8KConsole2inE>
    800017cc:	00a4b023          	sd	a0,0(s1)
    out = BoundedBuffer::create();
    800017d0:	00000097          	auipc	ra,0x0
    800017d4:	1ac080e7          	jalr	428(ra) # 8000197c <_ZN13BoundedBuffer6createEv>
    800017d8:	00a4b423          	sd	a0,8(s1)
}
    800017dc:	01813083          	ld	ra,24(sp)
    800017e0:	01013403          	ld	s0,16(sp)
    800017e4:	00813483          	ld	s1,8(sp)
    800017e8:	02010113          	addi	sp,sp,32
    800017ec:	00008067          	ret

00000000800017f0 <_ZN8KConsole4putcEc>:

void KConsole::putc(char c) {
    800017f0:	ff010113          	addi	sp,sp,-16
    800017f4:	00113423          	sd	ra,8(sp)
    800017f8:	00813023          	sd	s0,0(sp)
    800017fc:	01010413          	addi	s0,sp,16
    80001800:	00050593          	mv	a1,a0
    out->add(c);
    80001804:	00004517          	auipc	a0,0x4
    80001808:	47c53503          	ld	a0,1148(a0) # 80005c80 <_ZN8KConsole3outE>
    8000180c:	00000097          	auipc	ra,0x0
    80001810:	290080e7          	jalr	656(ra) # 80001a9c <_ZN13BoundedBuffer3addEh>
}
    80001814:	00813083          	ld	ra,8(sp)
    80001818:	00013403          	ld	s0,0(sp)
    8000181c:	01010113          	addi	sp,sp,16
    80001820:	00008067          	ret

0000000080001824 <_ZN8KConsole4getcEv>:

char KConsole::getc() {
    80001824:	ff010113          	addi	sp,sp,-16
    80001828:	00113423          	sd	ra,8(sp)
    8000182c:	00813023          	sd	s0,0(sp)
    80001830:	01010413          	addi	s0,sp,16
    return in->take();
    80001834:	00004517          	auipc	a0,0x4
    80001838:	44453503          	ld	a0,1092(a0) # 80005c78 <_ZN8KConsole2inE>
    8000183c:	00000097          	auipc	ra,0x0
    80001840:	2f0080e7          	jalr	752(ra) # 80001b2c <_ZN13BoundedBuffer4takeEv>
}
    80001844:	00813083          	ld	ra,8(sp)
    80001848:	00013403          	ld	s0,0(sp)
    8000184c:	01010113          	addi	sp,sp,16
    80001850:	00008067          	ret

0000000080001854 <_ZN9Scheduler3putEP7KThread>:
        else KThread::running = idle;
    }
    KThread::timeLeft = DEFAULT_TIME_SLICE;
}

void Scheduler::put(KThread* t) {
    80001854:	ff010113          	addi	sp,sp,-16
    80001858:	00813423          	sd	s0,8(sp)
    8000185c:	01010413          	addi	s0,sp,16
    if (t == nullptr) return;
    80001860:	02050263          	beqz	a0,80001884 <_ZN9Scheduler3putEP7KThread+0x30>
    if (readyHead == nullptr) {
    80001864:	00004797          	auipc	a5,0x4
    80001868:	4247b783          	ld	a5,1060(a5) # 80005c88 <_ZN9Scheduler9readyHeadE>
    8000186c:	02078263          	beqz	a5,80001890 <_ZN9Scheduler3putEP7KThread+0x3c>
        readyHead = readyTail = t;
    }
    else {
        readyTail->nextReady = t;
    80001870:	00004797          	auipc	a5,0x4
    80001874:	41878793          	addi	a5,a5,1048 # 80005c88 <_ZN9Scheduler9readyHeadE>
    80001878:	0087b703          	ld	a4,8(a5)
    8000187c:	02a73023          	sd	a0,32(a4)
        readyTail = t;
    80001880:	00a7b423          	sd	a0,8(a5)
    }
}
    80001884:	00813403          	ld	s0,8(sp)
    80001888:	01010113          	addi	sp,sp,16
    8000188c:	00008067          	ret
        readyHead = readyTail = t;
    80001890:	00004797          	auipc	a5,0x4
    80001894:	3f878793          	addi	a5,a5,1016 # 80005c88 <_ZN9Scheduler9readyHeadE>
    80001898:	00a7b423          	sd	a0,8(a5)
    8000189c:	00a7b023          	sd	a0,0(a5)
    800018a0:	fe5ff06f          	j	80001884 <_ZN9Scheduler3putEP7KThread+0x30>

00000000800018a4 <_ZN9Scheduler3getEv>:

KThread *Scheduler::get() {
    800018a4:	ff010113          	addi	sp,sp,-16
    800018a8:	00813423          	sd	s0,8(sp)
    800018ac:	01010413          	addi	s0,sp,16
    if (readyHead == nullptr) return nullptr;
    800018b0:	00004517          	auipc	a0,0x4
    800018b4:	3d853503          	ld	a0,984(a0) # 80005c88 <_ZN9Scheduler9readyHeadE>
    800018b8:	00050a63          	beqz	a0,800018cc <_ZN9Scheduler3getEv+0x28>

    KThread* ret = readyHead;
    readyHead = readyHead->nextReady;
    800018bc:	02053783          	ld	a5,32(a0)
    800018c0:	00004717          	auipc	a4,0x4
    800018c4:	3cf73423          	sd	a5,968(a4) # 80005c88 <_ZN9Scheduler9readyHeadE>
    ret->nextReady = nullptr;
    800018c8:	02053023          	sd	zero,32(a0)
    return ret;
}
    800018cc:	00813403          	ld	s0,8(sp)
    800018d0:	01010113          	addi	sp,sp,16
    800018d4:	00008067          	ret

00000000800018d8 <_ZN9Scheduler5yieldEv>:
void Scheduler::yield() {
    800018d8:	ff010113          	addi	sp,sp,-16
    800018dc:	00113423          	sd	ra,8(sp)
    800018e0:	00813023          	sd	s0,0(sp)
    800018e4:	01010413          	addi	s0,sp,16
    if (KThread::running != idle) put(KThread::running);
    800018e8:	00004797          	auipc	a5,0x4
    800018ec:	3307b783          	ld	a5,816(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    800018f0:	0007b503          	ld	a0,0(a5)
    800018f4:	00004797          	auipc	a5,0x4
    800018f8:	3a47b783          	ld	a5,932(a5) # 80005c98 <_ZN9Scheduler4idleE>
    800018fc:	00f50663          	beq	a0,a5,80001908 <_ZN9Scheduler5yieldEv+0x30>
    80001900:	00000097          	auipc	ra,0x0
    80001904:	f54080e7          	jalr	-172(ra) # 80001854 <_ZN9Scheduler3putEP7KThread>
    KThread::running = get();
    80001908:	00000097          	auipc	ra,0x0
    8000190c:	f9c080e7          	jalr	-100(ra) # 800018a4 <_ZN9Scheduler3getEv>
    80001910:	00004797          	auipc	a5,0x4
    80001914:	3087b783          	ld	a5,776(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    80001918:	00a7b023          	sd	a0,0(a5)
    if (!KThread::running) {
    8000191c:	02050263          	beqz	a0,80001940 <_ZN9Scheduler5yieldEv+0x68>
    KThread::timeLeft = DEFAULT_TIME_SLICE;
    80001920:	00004797          	auipc	a5,0x4
    80001924:	2f07b783          	ld	a5,752(a5) # 80005c10 <_GLOBAL_OFFSET_TABLE_+0x38>
    80001928:	00200713          	li	a4,2
    8000192c:	00e7b023          	sd	a4,0(a5)
}
    80001930:	00813083          	ld	ra,8(sp)
    80001934:	00013403          	ld	s0,0(sp)
    80001938:	01010113          	addi	sp,sp,16
    8000193c:	00008067          	ret
        if (!KThread::sleepingHead) {
    80001940:	00004797          	auipc	a5,0x4
    80001944:	2c07b783          	ld	a5,704(a5) # 80005c00 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001948:	0007b783          	ld	a5,0(a5)
    8000194c:	00078e63          	beqz	a5,80001968 <_ZN9Scheduler5yieldEv+0x90>
        else KThread::running = idle;
    80001950:	00004797          	auipc	a5,0x4
    80001954:	2c87b783          	ld	a5,712(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    80001958:	00004717          	auipc	a4,0x4
    8000195c:	34073703          	ld	a4,832(a4) # 80005c98 <_ZN9Scheduler4idleE>
    80001960:	00e7b023          	sd	a4,0(a5)
    80001964:	fbdff06f          	j	80001920 <_ZN9Scheduler5yieldEv+0x48>
                         "sw t1, (t0)");
    80001968:	001002b7          	lui	t0,0x100
    8000196c:	00005337          	lui	t1,0x5
    80001970:	5553031b          	addiw	t1,t1,1365
    80001974:	0062a023          	sw	t1,0(t0) # 100000 <_entry-0x7ff00000>
    80001978:	fa9ff06f          	j	80001920 <_ZN9Scheduler5yieldEv+0x48>

000000008000197c <_ZN13BoundedBuffer6createEv>:
#include "../../h/kernel/BoundedBuffer.h"

BoundedBuffer* BoundedBuffer::create() {
    8000197c:	fe010113          	addi	sp,sp,-32
    80001980:	00113c23          	sd	ra,24(sp)
    80001984:	00813823          	sd	s0,16(sp)
    80001988:	00913423          	sd	s1,8(sp)
    8000198c:	02010413          	addi	s0,sp,32
    BoundedBuffer* bb = (BoundedBuffer*)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(BoundedBuffer)));
    80001990:	12000513          	li	a0,288
    80001994:	00000097          	auipc	ra,0x0
    80001998:	228080e7          	jalr	552(ra) # 80001bbc <_ZN15MemoryAllocator8blockifyEm>
    8000199c:	00000097          	auipc	ra,0x0
    800019a0:	2c4080e7          	jalr	708(ra) # 80001c60 <_ZN15MemoryAllocator8memAllocEm>
    800019a4:	00050493          	mv	s1,a0

    if (bb) {
    800019a8:	04050a63          	beqz	a0,800019fc <_ZN13BoundedBuffer6createEv+0x80>
        bb->head = 0;
    800019ac:	10052c23          	sw	zero,280(a0)
        bb->tail = 0;
    800019b0:	10052e23          	sw	zero,284(a0)
        if (KSemaphore::semOpen((sem_t*)&bb->mutex, 1) ||
    800019b4:	00100593          	li	a1,1
    800019b8:	00000097          	auipc	ra,0x0
    800019bc:	4f4080e7          	jalr	1268(ra) # 80001eac <_ZN10KSemaphore7semOpenEPP4_semj>
        KSemaphore::semOpen((sem_t*)&bb->itemAvailable, 0) ||
    800019c0:	02051663          	bnez	a0,800019ec <_ZN13BoundedBuffer6createEv+0x70>
    800019c4:	00000593          	li	a1,0
    800019c8:	00848513          	addi	a0,s1,8
    800019cc:	00000097          	auipc	ra,0x0
    800019d0:	4e0080e7          	jalr	1248(ra) # 80001eac <_ZN10KSemaphore7semOpenEPP4_semj>
        if (KSemaphore::semOpen((sem_t*)&bb->mutex, 1) ||
    800019d4:	00051c63          	bnez	a0,800019ec <_ZN13BoundedBuffer6createEv+0x70>
        KSemaphore::semOpen((sem_t*)&bb->spaceAvailable, BUFFER_SIZE)) {
    800019d8:	10000593          	li	a1,256
    800019dc:	01048513          	addi	a0,s1,16
    800019e0:	00000097          	auipc	ra,0x0
    800019e4:	4cc080e7          	jalr	1228(ra) # 80001eac <_ZN10KSemaphore7semOpenEPP4_semj>
        KSemaphore::semOpen((sem_t*)&bb->itemAvailable, 0) ||
    800019e8:	00050a63          	beqz	a0,800019fc <_ZN13BoundedBuffer6createEv+0x80>
            MemoryAllocator::memFree(bb);
    800019ec:	00048513          	mv	a0,s1
    800019f0:	00000097          	auipc	ra,0x0
    800019f4:	3e0080e7          	jalr	992(ra) # 80001dd0 <_ZN15MemoryAllocator7memFreeEPv>
            bb = nullptr;
    800019f8:	00000493          	li	s1,0
        }
    }
    return bb;
}
    800019fc:	00048513          	mv	a0,s1
    80001a00:	01813083          	ld	ra,24(sp)
    80001a04:	01013403          	ld	s0,16(sp)
    80001a08:	00813483          	ld	s1,8(sp)
    80001a0c:	02010113          	addi	sp,sp,32
    80001a10:	00008067          	ret

0000000080001a14 <_ZN13BoundedBuffer7destroyEPS_>:

int BoundedBuffer::destroy(BoundedBuffer* bb) {
    if (!bb) return -1;
    80001a14:	06050c63          	beqz	a0,80001a8c <_ZN13BoundedBuffer7destroyEPS_+0x78>
int BoundedBuffer::destroy(BoundedBuffer* bb) {
    80001a18:	fe010113          	addi	sp,sp,-32
    80001a1c:	00113c23          	sd	ra,24(sp)
    80001a20:	00813823          	sd	s0,16(sp)
    80001a24:	00913423          	sd	s1,8(sp)
    80001a28:	02010413          	addi	s0,sp,32
    80001a2c:	00050493          	mv	s1,a0
    if (KSemaphore::semClose((sem_t)bb->mutex) || KSemaphore::semClose((sem_t)bb->itemAvailable) || KSemaphore::semClose((sem_t)bb->spaceAvailable)) return -3;
    80001a30:	00053503          	ld	a0,0(a0)
    80001a34:	00000097          	auipc	ra,0x0
    80001a38:	4e4080e7          	jalr	1252(ra) # 80001f18 <_ZN10KSemaphore8semCloseEP4_sem>
    80001a3c:	04051463          	bnez	a0,80001a84 <_ZN13BoundedBuffer7destroyEPS_+0x70>
    80001a40:	0084b503          	ld	a0,8(s1)
    80001a44:	00000097          	auipc	ra,0x0
    80001a48:	4d4080e7          	jalr	1236(ra) # 80001f18 <_ZN10KSemaphore8semCloseEP4_sem>
    80001a4c:	02051c63          	bnez	a0,80001a84 <_ZN13BoundedBuffer7destroyEPS_+0x70>
    80001a50:	0104b503          	ld	a0,16(s1)
    80001a54:	00000097          	auipc	ra,0x0
    80001a58:	4c4080e7          	jalr	1220(ra) # 80001f18 <_ZN10KSemaphore8semCloseEP4_sem>
    80001a5c:	02051463          	bnez	a0,80001a84 <_ZN13BoundedBuffer7destroyEPS_+0x70>

    if (MemoryAllocator::memFree(bb)) return -2;
    80001a60:	00048513          	mv	a0,s1
    80001a64:	00000097          	auipc	ra,0x0
    80001a68:	36c080e7          	jalr	876(ra) # 80001dd0 <_ZN15MemoryAllocator7memFreeEPv>
    80001a6c:	02051463          	bnez	a0,80001a94 <_ZN13BoundedBuffer7destroyEPS_+0x80>
    return 0;
}
    80001a70:	01813083          	ld	ra,24(sp)
    80001a74:	01013403          	ld	s0,16(sp)
    80001a78:	00813483          	ld	s1,8(sp)
    80001a7c:	02010113          	addi	sp,sp,32
    80001a80:	00008067          	ret
    if (KSemaphore::semClose((sem_t)bb->mutex) || KSemaphore::semClose((sem_t)bb->itemAvailable) || KSemaphore::semClose((sem_t)bb->spaceAvailable)) return -3;
    80001a84:	ffd00513          	li	a0,-3
    80001a88:	fe9ff06f          	j	80001a70 <_ZN13BoundedBuffer7destroyEPS_+0x5c>
    if (!bb) return -1;
    80001a8c:	fff00513          	li	a0,-1
}
    80001a90:	00008067          	ret
    if (MemoryAllocator::memFree(bb)) return -2;
    80001a94:	ffe00513          	li	a0,-2
    80001a98:	fd9ff06f          	j	80001a70 <_ZN13BoundedBuffer7destroyEPS_+0x5c>

0000000080001a9c <_ZN13BoundedBuffer3addEh>:

void BoundedBuffer::add(uint8 data) {
    80001a9c:	fe010113          	addi	sp,sp,-32
    80001aa0:	00113c23          	sd	ra,24(sp)
    80001aa4:	00813823          	sd	s0,16(sp)
    80001aa8:	00913423          	sd	s1,8(sp)
    80001aac:	01213023          	sd	s2,0(sp)
    80001ab0:	02010413          	addi	s0,sp,32
    80001ab4:	00050493          	mv	s1,a0
    80001ab8:	00058913          	mv	s2,a1
    spaceAvailable->wait();
    80001abc:	01053503          	ld	a0,16(a0)
    80001ac0:	00000097          	auipc	ra,0x0
    80001ac4:	518080e7          	jalr	1304(ra) # 80001fd8 <_ZN10KSemaphore4waitEv>
    mutex->wait();
    80001ac8:	0004b503          	ld	a0,0(s1)
    80001acc:	00000097          	auipc	ra,0x0
    80001ad0:	50c080e7          	jalr	1292(ra) # 80001fd8 <_ZN10KSemaphore4waitEv>
    buffer[tail] = data;
    80001ad4:	11c4a783          	lw	a5,284(s1)
    80001ad8:	00f48733          	add	a4,s1,a5
    80001adc:	01270c23          	sb	s2,24(a4)
    tail = (tail+1)%BUFFER_SIZE;
    80001ae0:	0017879b          	addiw	a5,a5,1
    80001ae4:	41f7d71b          	sraiw	a4,a5,0x1f
    80001ae8:	0187571b          	srliw	a4,a4,0x18
    80001aec:	00e787bb          	addw	a5,a5,a4
    80001af0:	0ff7f793          	andi	a5,a5,255
    80001af4:	40e787bb          	subw	a5,a5,a4
    80001af8:	10f4ae23          	sw	a5,284(s1)
    mutex->signal();
    80001afc:	0004b503          	ld	a0,0(s1)
    80001b00:	00000097          	auipc	ra,0x0
    80001b04:	630080e7          	jalr	1584(ra) # 80002130 <_ZN10KSemaphore6signalEv>
    itemAvailable->signal();
    80001b08:	0084b503          	ld	a0,8(s1)
    80001b0c:	00000097          	auipc	ra,0x0
    80001b10:	624080e7          	jalr	1572(ra) # 80002130 <_ZN10KSemaphore6signalEv>
}
    80001b14:	01813083          	ld	ra,24(sp)
    80001b18:	01013403          	ld	s0,16(sp)
    80001b1c:	00813483          	ld	s1,8(sp)
    80001b20:	00013903          	ld	s2,0(sp)
    80001b24:	02010113          	addi	sp,sp,32
    80001b28:	00008067          	ret

0000000080001b2c <_ZN13BoundedBuffer4takeEv>:

uint8 BoundedBuffer::take() {
    80001b2c:	fe010113          	addi	sp,sp,-32
    80001b30:	00113c23          	sd	ra,24(sp)
    80001b34:	00813823          	sd	s0,16(sp)
    80001b38:	00913423          	sd	s1,8(sp)
    80001b3c:	01213023          	sd	s2,0(sp)
    80001b40:	02010413          	addi	s0,sp,32
    80001b44:	00050493          	mv	s1,a0
    itemAvailable->wait();
    80001b48:	00853503          	ld	a0,8(a0)
    80001b4c:	00000097          	auipc	ra,0x0
    80001b50:	48c080e7          	jalr	1164(ra) # 80001fd8 <_ZN10KSemaphore4waitEv>
    mutex->wait();
    80001b54:	0004b503          	ld	a0,0(s1)
    80001b58:	00000097          	auipc	ra,0x0
    80001b5c:	480080e7          	jalr	1152(ra) # 80001fd8 <_ZN10KSemaphore4waitEv>
    uint8 d = buffer[head];
    80001b60:	1184a783          	lw	a5,280(s1)
    80001b64:	00f48733          	add	a4,s1,a5
    80001b68:	01874903          	lbu	s2,24(a4)
    head = (head+1)%BUFFER_SIZE;
    80001b6c:	0017879b          	addiw	a5,a5,1
    80001b70:	41f7d71b          	sraiw	a4,a5,0x1f
    80001b74:	0187571b          	srliw	a4,a4,0x18
    80001b78:	00e787bb          	addw	a5,a5,a4
    80001b7c:	0ff7f793          	andi	a5,a5,255
    80001b80:	40e787bb          	subw	a5,a5,a4
    80001b84:	10f4ac23          	sw	a5,280(s1)
    mutex->signal();
    80001b88:	0004b503          	ld	a0,0(s1)
    80001b8c:	00000097          	auipc	ra,0x0
    80001b90:	5a4080e7          	jalr	1444(ra) # 80002130 <_ZN10KSemaphore6signalEv>
    spaceAvailable->signal();
    80001b94:	0104b503          	ld	a0,16(s1)
    80001b98:	00000097          	auipc	ra,0x0
    80001b9c:	598080e7          	jalr	1432(ra) # 80002130 <_ZN10KSemaphore6signalEv>
    return d;
}
    80001ba0:	00090513          	mv	a0,s2
    80001ba4:	01813083          	ld	ra,24(sp)
    80001ba8:	01013403          	ld	s0,16(sp)
    80001bac:	00813483          	ld	s1,8(sp)
    80001bb0:	00013903          	ld	s2,0(sp)
    80001bb4:	02010113          	addi	sp,sp,32
    80001bb8:	00008067          	ret

0000000080001bbc <_ZN15MemoryAllocator8blockifyEm>:

#include "../../h/kernel/KThread.h"

MemoryAllocator::FreeMem* MemoryAllocator::fmHead = nullptr;

size_t MemoryAllocator::blockify(size_t size) {
    80001bbc:	ff010113          	addi	sp,sp,-16
    80001bc0:	00813423          	sd	s0,8(sp)
    80001bc4:	01010413          	addi	s0,sp,16
    return (size + 16 + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE; // 16 bajtova dodatnih za header
    80001bc8:	04f50513          	addi	a0,a0,79
}
    80001bcc:	00655513          	srli	a0,a0,0x6
    80001bd0:	00813403          	ld	s0,8(sp)
    80001bd4:	01010113          	addi	sp,sp,16
    80001bd8:	00008067          	ret

0000000080001bdc <_ZN15MemoryAllocator10initMemoryEv>:
    size_t stack_size = blockify(DEFAULT_STACK_SIZE);
    void* stack_start = memAlloc(stack_size);
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
}

void MemoryAllocator::initMemory() {
    80001bdc:	ff010113          	addi	sp,sp,-16
    80001be0:	00813423          	sd	s0,8(sp)
    80001be4:	01010413          	addi	s0,sp,16
    FreeMem* fm = (FreeMem*)HEAP_START_ADDR;
    80001be8:	00004797          	auipc	a5,0x4
    80001bec:	ff87b783          	ld	a5,-8(a5) # 80005be0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001bf0:	0007b783          	ld	a5,0(a5)
    fm->size = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR;
    80001bf4:	00004717          	auipc	a4,0x4
    80001bf8:	01473703          	ld	a4,20(a4) # 80005c08 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001bfc:	00073703          	ld	a4,0(a4)
    80001c00:	40f70733          	sub	a4,a4,a5
    80001c04:	00e7b023          	sd	a4,0(a5)
    fm->next = nullptr;
    80001c08:	0007b423          	sd	zero,8(a5)
    fmHead = fm;
    80001c0c:	00004717          	auipc	a4,0x4
    80001c10:	08f73a23          	sd	a5,148(a4) # 80005ca0 <_ZN15MemoryAllocator6fmHeadE>
}
    80001c14:	00813403          	ld	s0,8(sp)
    80001c18:	01010113          	addi	sp,sp,16
    80001c1c:	00008067          	ret

0000000080001c20 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>:

void MemoryAllocator::tryMerge(FreeMem* fm1, FreeMem* fm2) {
    80001c20:	ff010113          	addi	sp,sp,-16
    80001c24:	00813423          	sd	s0,8(sp)
    80001c28:	01010413          	addi	s0,sp,16
    if (!fm1 || !fm2) return;
    80001c2c:	02050463          	beqz	a0,80001c54 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    80001c30:	02058263          	beqz	a1,80001c54 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>
    if ((size_t)fm2 != (size_t)fm1 + fm1->size) return;
    80001c34:	00053783          	ld	a5,0(a0)
    80001c38:	00f50733          	add	a4,a0,a5
    80001c3c:	00b71c63          	bne	a4,a1,80001c54 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_+0x34>

    fm1->next = fm2->next;
    80001c40:	0085b703          	ld	a4,8(a1)
    80001c44:	00e53423          	sd	a4,8(a0)
    fm1->size += fm2->size;
    80001c48:	0005b703          	ld	a4,0(a1)
    80001c4c:	00e787b3          	add	a5,a5,a4
    80001c50:	00f53023          	sd	a5,0(a0)
}
    80001c54:	00813403          	ld	s0,8(sp)
    80001c58:	01010113          	addi	sp,sp,16
    80001c5c:	00008067          	ret

0000000080001c60 <_ZN15MemoryAllocator8memAllocEm>:

void* MemoryAllocator::memAlloc(size_t size) {
    80001c60:	fd010113          	addi	sp,sp,-48
    80001c64:	02113423          	sd	ra,40(sp)
    80001c68:	02813023          	sd	s0,32(sp)
    80001c6c:	00913c23          	sd	s1,24(sp)
    80001c70:	01213823          	sd	s2,16(sp)
    80001c74:	01313423          	sd	s3,8(sp)
    80001c78:	03010413          	addi	s0,sp,48
    if (size == 0) return nullptr;
    80001c7c:	10050663          	beqz	a0,80001d88 <_ZN15MemoryAllocator8memAllocEm+0x128>
    size_t bsize = size*MEM_BLOCK_SIZE;
    80001c80:	00651493          	slli	s1,a0,0x6
    FreeMem* fm = fmHead;
    80001c84:	00004797          	auipc	a5,0x4
    80001c88:	01c7b783          	ld	a5,28(a5) # 80005ca0 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = nullptr;
    size_t diff = (size_t)HEAP_END_ADDR - (size_t)HEAP_START_ADDR + 1;
    80001c8c:	00004717          	auipc	a4,0x4
    80001c90:	f7c73703          	ld	a4,-132(a4) # 80005c08 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001c94:	00073683          	ld	a3,0(a4)
    80001c98:	00004717          	auipc	a4,0x4
    80001c9c:	f4873703          	ld	a4,-184(a4) # 80005be0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001ca0:	00073703          	ld	a4,0(a4)
    80001ca4:	40e686b3          	sub	a3,a3,a4
    80001ca8:	00168693          	addi	a3,a3,1
    FreeMem* best_fit = nullptr;
    FreeMem* bf_prev = nullptr;
    80001cac:	00000513          	li	a0,0
    FreeMem* best_fit = nullptr;
    80001cb0:	00000913          	li	s2,0
    FreeMem* fm_prev = nullptr;
    80001cb4:	00000613          	li	a2,0
    80001cb8:	00c0006f          	j	80001cc4 <_ZN15MemoryAllocator8memAllocEm+0x64>
        if (fm->size >= bsize && fm->size - bsize < diff) {
            diff = fm->size - bsize;
            bf_prev = fm_prev;
            best_fit = fm;
        }
        fm_prev = fm;
    80001cbc:	00078613          	mv	a2,a5
        fm = fm->next;
    80001cc0:	0087b783          	ld	a5,8(a5)
    while (fm) {
    80001cc4:	02078263          	beqz	a5,80001ce8 <_ZN15MemoryAllocator8memAllocEm+0x88>
        if (fm->size >= bsize && fm->size - bsize < diff) {
    80001cc8:	0007b703          	ld	a4,0(a5)
    80001ccc:	fe9768e3          	bltu	a4,s1,80001cbc <_ZN15MemoryAllocator8memAllocEm+0x5c>
    80001cd0:	40970733          	sub	a4,a4,s1
    80001cd4:	fed774e3          	bgeu	a4,a3,80001cbc <_ZN15MemoryAllocator8memAllocEm+0x5c>
            bf_prev = fm_prev;
    80001cd8:	00060513          	mv	a0,a2
            best_fit = fm;
    80001cdc:	00078913          	mv	s2,a5
            diff = fm->size - bsize;
    80001ce0:	00070693          	mv	a3,a4
    80001ce4:	fd9ff06f          	j	80001cbc <_ZN15MemoryAllocator8memAllocEm+0x5c>
    }

    if (!best_fit) return nullptr;
    80001ce8:	06090a63          	beqz	s2,80001d5c <_ZN15MemoryAllocator8memAllocEm+0xfc>

    void* alloc = (void*)best_fit;
    if (diff < sizeof(FreeMem)) {
    80001cec:	00f00793          	li	a5,15
    80001cf0:	02d7e263          	bltu	a5,a3,80001d14 <_ZN15MemoryAllocator8memAllocEm+0xb4>
        if (bf_prev) bf_prev->next = best_fit->next;
    80001cf4:	00050863          	beqz	a0,80001d04 <_ZN15MemoryAllocator8memAllocEm+0xa4>
    80001cf8:	00893783          	ld	a5,8(s2)
    80001cfc:	00f53423          	sd	a5,8(a0)
    80001d00:	0480006f          	j	80001d48 <_ZN15MemoryAllocator8memAllocEm+0xe8>
        else fmHead = best_fit->next;
    80001d04:	00893783          	ld	a5,8(s2)
    80001d08:	00004717          	auipc	a4,0x4
    80001d0c:	f8f73c23          	sd	a5,-104(a4) # 80005ca0 <_ZN15MemoryAllocator6fmHeadE>
    80001d10:	0380006f          	j	80001d48 <_ZN15MemoryAllocator8memAllocEm+0xe8>
    }
    else {
        FreeMem* remainder  = (FreeMem*)((size_t)best_fit + bsize);
    80001d14:	009909b3          	add	s3,s2,s1
        remainder->size = diff;
    80001d18:	00d9b023          	sd	a3,0(s3)
        if (bf_prev) bf_prev->next = remainder;
    80001d1c:	06050063          	beqz	a0,80001d7c <_ZN15MemoryAllocator8memAllocEm+0x11c>
    80001d20:	01353423          	sd	s3,8(a0)
        else fmHead = remainder;
        remainder->next = best_fit->next;
    80001d24:	00893783          	ld	a5,8(s2)
    80001d28:	00f9b423          	sd	a5,8(s3)

        tryMerge(bf_prev, remainder);
    80001d2c:	00098593          	mv	a1,s3
    80001d30:	00000097          	auipc	ra,0x0
    80001d34:	ef0080e7          	jalr	-272(ra) # 80001c20 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
        tryMerge(remainder, remainder->next);
    80001d38:	0089b583          	ld	a1,8(s3)
    80001d3c:	00098513          	mv	a0,s3
    80001d40:	00000097          	auipc	ra,0x0
    80001d44:	ee0080e7          	jalr	-288(ra) # 80001c20 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    }
    *(size_t*)alloc = bsize;
    80001d48:	00993023          	sd	s1,0(s2)
    alloc = (size_t*)alloc + 1;
    *(uint64*)alloc = headerId;
    80001d4c:	00003797          	auipc	a5,0x3
    80001d50:	2d47b783          	ld	a5,724(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001d54:	00f93423          	sd	a5,8(s2)
    alloc = (uint64*)alloc + 1;
    80001d58:	01090913          	addi	s2,s2,16
    return alloc;
}
    80001d5c:	00090513          	mv	a0,s2
    80001d60:	02813083          	ld	ra,40(sp)
    80001d64:	02013403          	ld	s0,32(sp)
    80001d68:	01813483          	ld	s1,24(sp)
    80001d6c:	01013903          	ld	s2,16(sp)
    80001d70:	00813983          	ld	s3,8(sp)
    80001d74:	03010113          	addi	sp,sp,48
    80001d78:	00008067          	ret
        else fmHead = remainder;
    80001d7c:	00004797          	auipc	a5,0x4
    80001d80:	f337b223          	sd	s3,-220(a5) # 80005ca0 <_ZN15MemoryAllocator6fmHeadE>
    80001d84:	fa1ff06f          	j	80001d24 <_ZN15MemoryAllocator8memAllocEm+0xc4>
    if (size == 0) return nullptr;
    80001d88:	00000913          	li	s2,0
    80001d8c:	fd1ff06f          	j	80001d5c <_ZN15MemoryAllocator8memAllocEm+0xfc>

0000000080001d90 <_ZN15MemoryAllocator13allocateStackEv>:
void* MemoryAllocator::allocateStack() {
    80001d90:	ff010113          	addi	sp,sp,-16
    80001d94:	00113423          	sd	ra,8(sp)
    80001d98:	00813023          	sd	s0,0(sp)
    80001d9c:	01010413          	addi	s0,sp,16
    size_t stack_size = blockify(DEFAULT_STACK_SIZE);
    80001da0:	00001537          	lui	a0,0x1
    80001da4:	00000097          	auipc	ra,0x0
    80001da8:	e18080e7          	jalr	-488(ra) # 80001bbc <_ZN15MemoryAllocator8blockifyEm>
    void* stack_start = memAlloc(stack_size);
    80001dac:	00000097          	auipc	ra,0x0
    80001db0:	eb4080e7          	jalr	-332(ra) # 80001c60 <_ZN15MemoryAllocator8memAllocEm>
    return (void*)((size_t)stack_start + *((uint64*)stack_start-2) - 16);
    80001db4:	ff053783          	ld	a5,-16(a0) # ff0 <_entry-0x7ffff010>
    80001db8:	00f50533          	add	a0,a0,a5
}
    80001dbc:	ff050513          	addi	a0,a0,-16
    80001dc0:	00813083          	ld	ra,8(sp)
    80001dc4:	00013403          	ld	s0,0(sp)
    80001dc8:	01010113          	addi	sp,sp,16
    80001dcc:	00008067          	ret

0000000080001dd0 <_ZN15MemoryAllocator7memFreeEPv>:

int MemoryAllocator::memFree(void* start) {
    if (!start) return -1;
    80001dd0:	0a050e63          	beqz	a0,80001e8c <_ZN15MemoryAllocator7memFreeEPv+0xbc>
    start = (uint64*)start - 1;
    if (*(uint64*)start != headerId) return -2;
    80001dd4:	ff853703          	ld	a4,-8(a0)
    80001dd8:	00003797          	auipc	a5,0x3
    80001ddc:	2487b783          	ld	a5,584(a5) # 80005020 <CONSOLE_STATUS+0x10>
    80001de0:	0af71a63          	bne	a4,a5,80001e94 <_ZN15MemoryAllocator7memFreeEPv+0xc4>
int MemoryAllocator::memFree(void* start) {
    80001de4:	fe010113          	addi	sp,sp,-32
    80001de8:	00113c23          	sd	ra,24(sp)
    80001dec:	00813823          	sd	s0,16(sp)
    80001df0:	00913423          	sd	s1,8(sp)
    80001df4:	01213023          	sd	s2,0(sp)
    80001df8:	02010413          	addi	s0,sp,32
    start = (size_t*)start - 1;
    80001dfc:	ff050493          	addi	s1,a0,-16
    size_t size = *(size_t*)start;
    80001e00:	ff053783          	ld	a5,-16(a0)

    FreeMem* fm = fmHead;
    80001e04:	00004597          	auipc	a1,0x4
    80001e08:	e9c5b583          	ld	a1,-356(a1) # 80005ca0 <_ZN15MemoryAllocator6fmHeadE>
    FreeMem* fm_prev = 0;
    80001e0c:	00000913          	li	s2,0

    while (fm && (size_t)fm < (size_t)start) {
    80001e10:	00058a63          	beqz	a1,80001e24 <_ZN15MemoryAllocator7memFreeEPv+0x54>
    80001e14:	0095f863          	bgeu	a1,s1,80001e24 <_ZN15MemoryAllocator7memFreeEPv+0x54>
        fm_prev = fm;
    80001e18:	00058913          	mv	s2,a1
        fm = fm->next;
    80001e1c:	0085b583          	ld	a1,8(a1)
    while (fm && (size_t)fm < (size_t)start) {
    80001e20:	ff1ff06f          	j	80001e10 <_ZN15MemoryAllocator7memFreeEPv+0x40>
    }
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001e24:	00f487b3          	add	a5,s1,a5
    80001e28:	00004717          	auipc	a4,0x4
    80001e2c:	de073703          	ld	a4,-544(a4) # 80005c08 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001e30:	00073703          	ld	a4,0(a4)
    80001e34:	06f76463          	bltu	a4,a5,80001e9c <_ZN15MemoryAllocator7memFreeEPv+0xcc>
    80001e38:	06f5e663          	bltu	a1,a5,80001ea4 <_ZN15MemoryAllocator7memFreeEPv+0xd4>

    FreeMem* new_fm = (FreeMem*)start;
    new_fm->size = size;

    if (fm_prev) fm_prev->next = new_fm;
    80001e3c:	04090263          	beqz	s2,80001e80 <_ZN15MemoryAllocator7memFreeEPv+0xb0>
    80001e40:	00993423          	sd	s1,8(s2)
    else fmHead = new_fm;
    new_fm->next = fm;
    80001e44:	feb53c23          	sd	a1,-8(a0)

    tryMerge(new_fm, fm);
    80001e48:	00048513          	mv	a0,s1
    80001e4c:	00000097          	auipc	ra,0x0
    80001e50:	dd4080e7          	jalr	-556(ra) # 80001c20 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>
    tryMerge(fm_prev, new_fm);
    80001e54:	00048593          	mv	a1,s1
    80001e58:	00090513          	mv	a0,s2
    80001e5c:	00000097          	auipc	ra,0x0
    80001e60:	dc4080e7          	jalr	-572(ra) # 80001c20 <_ZN15MemoryAllocator8tryMergeEPNS_7FreeMemES1_>

    return 0;
    80001e64:	00000513          	li	a0,0
    80001e68:	01813083          	ld	ra,24(sp)
    80001e6c:	01013403          	ld	s0,16(sp)
    80001e70:	00813483          	ld	s1,8(sp)
    80001e74:	00013903          	ld	s2,0(sp)
    80001e78:	02010113          	addi	sp,sp,32
    80001e7c:	00008067          	ret
    else fmHead = new_fm;
    80001e80:	00004797          	auipc	a5,0x4
    80001e84:	e297b023          	sd	s1,-480(a5) # 80005ca0 <_ZN15MemoryAllocator6fmHeadE>
    80001e88:	fbdff06f          	j	80001e44 <_ZN15MemoryAllocator7memFreeEPv+0x74>
    if (!start) return -1;
    80001e8c:	fff00513          	li	a0,-1
    80001e90:	00008067          	ret
    if (*(uint64*)start != headerId) return -2;
    80001e94:	ffe00513          	li	a0,-2
    80001e98:	00008067          	ret
    if ((size_t)start + size > (size_t)HEAP_END_ADDR || (size_t)start + size > (size_t)fm) return -3;
    80001e9c:	ffd00513          	li	a0,-3
    80001ea0:	fc9ff06f          	j	80001e68 <_ZN15MemoryAllocator7memFreeEPv+0x98>
    80001ea4:	ffd00513          	li	a0,-3
    80001ea8:	fc1ff06f          	j	80001e68 <_ZN15MemoryAllocator7memFreeEPv+0x98>

0000000080001eac <_ZN10KSemaphore7semOpenEPP4_semj>:
#include "../../h/kernel/KSemaphore.h"

int KSemaphore::semOpen(sem_t *handle, unsigned init) {
    80001eac:	fe010113          	addi	sp,sp,-32
    80001eb0:	00113c23          	sd	ra,24(sp)
    80001eb4:	00813823          	sd	s0,16(sp)
    80001eb8:	00913423          	sd	s1,8(sp)
    80001ebc:	01213023          	sd	s2,0(sp)
    80001ec0:	02010413          	addi	s0,sp,32
    80001ec4:	00050493          	mv	s1,a0
    80001ec8:	00058913          	mv	s2,a1
    (*handle) = (sem_t)MemoryAllocator::memAlloc(MemoryAllocator::blockify(sizeof(KSemaphore)));
    80001ecc:	01800513          	li	a0,24
    80001ed0:	00000097          	auipc	ra,0x0
    80001ed4:	cec080e7          	jalr	-788(ra) # 80001bbc <_ZN15MemoryAllocator8blockifyEm>
    80001ed8:	00000097          	auipc	ra,0x0
    80001edc:	d88080e7          	jalr	-632(ra) # 80001c60 <_ZN15MemoryAllocator8memAllocEm>
    80001ee0:	00a4b023          	sd	a0,0(s1)
    if (*handle == nullptr) return -1;
    80001ee4:	02050663          	beqz	a0,80001f10 <_ZN10KSemaphore7semOpenEPP4_semj+0x64>

    KSemaphore* s = (KSemaphore*)*handle;

    s->val = init;
    80001ee8:	01252023          	sw	s2,0(a0)
    s->blockedHead = nullptr;
    80001eec:	00053423          	sd	zero,8(a0)
    s->blockedTail = nullptr;
    80001ef0:	00053823          	sd	zero,16(a0)
    return 0;
    80001ef4:	00000513          	li	a0,0
}
    80001ef8:	01813083          	ld	ra,24(sp)
    80001efc:	01013403          	ld	s0,16(sp)
    80001f00:	00813483          	ld	s1,8(sp)
    80001f04:	00013903          	ld	s2,0(sp)
    80001f08:	02010113          	addi	sp,sp,32
    80001f0c:	00008067          	ret
    if (*handle == nullptr) return -1;
    80001f10:	fff00513          	li	a0,-1
    80001f14:	fe5ff06f          	j	80001ef8 <_ZN10KSemaphore7semOpenEPP4_semj+0x4c>

0000000080001f18 <_ZN10KSemaphore8semCloseEP4_sem>:

int KSemaphore::semClose(sem_t handle) {
    80001f18:	fe010113          	addi	sp,sp,-32
    80001f1c:	00113c23          	sd	ra,24(sp)
    80001f20:	00813823          	sd	s0,16(sp)
    80001f24:	00913423          	sd	s1,8(sp)
    80001f28:	02010413          	addi	s0,sp,32
    80001f2c:	00050493          	mv	s1,a0
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001f30:	00000097          	auipc	ra,0x0
    80001f34:	ea0080e7          	jalr	-352(ra) # 80001dd0 <_ZN15MemoryAllocator7memFreeEPv>
    80001f38:	02051263          	bnez	a0,80001f5c <_ZN10KSemaphore8semCloseEP4_sem+0x44>
    *(uint64*)handle = 0xDEAD;
    80001f3c:	0000e7b7          	lui	a5,0xe
    80001f40:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80001f44:	00f4b023          	sd	a5,0(s1)
    return 0;
}
    80001f48:	01813083          	ld	ra,24(sp)
    80001f4c:	01013403          	ld	s0,16(sp)
    80001f50:	00813483          	ld	s1,8(sp)
    80001f54:	02010113          	addi	sp,sp,32
    80001f58:	00008067          	ret
    if (MemoryAllocator::memFree(handle) != 0) return -1;
    80001f5c:	fff00513          	li	a0,-1
    80001f60:	fe9ff06f          	j	80001f48 <_ZN10KSemaphore8semCloseEP4_sem+0x30>

0000000080001f64 <_ZN10KSemaphore5blockEv>:
    val += n;
    unblock();
    return 0;
}

void KSemaphore::block() {
    80001f64:	ff010113          	addi	sp,sp,-16
    80001f68:	00113423          	sd	ra,8(sp)
    80001f6c:	00813023          	sd	s0,0(sp)
    80001f70:	01010413          	addi	s0,sp,16
    if (blockedHead == nullptr) {
    80001f74:	00853783          	ld	a5,8(a0)
    80001f78:	04078463          	beqz	a5,80001fc0 <_ZN10KSemaphore5blockEv+0x5c>
        blockedTail = blockedHead = KThread::running;
    }
    else {
        blockedTail->nextBlocked = KThread::running;
    80001f7c:	01053783          	ld	a5,16(a0)
    80001f80:	00004717          	auipc	a4,0x4
    80001f84:	c9873703          	ld	a4,-872(a4) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    80001f88:	00073703          	ld	a4,0(a4)
    80001f8c:	02e7b423          	sd	a4,40(a5)
        blockedTail = blockedTail->nextBlocked;
    80001f90:	01053783          	ld	a5,16(a0)
    80001f94:	0287b783          	ld	a5,40(a5)
    80001f98:	00f53823          	sd	a5,16(a0)
    }
    KThread::running = nullptr;
    80001f9c:	00004797          	auipc	a5,0x4
    80001fa0:	c7c7b783          	ld	a5,-900(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    80001fa4:	0007b023          	sd	zero,0(a5)
    Scheduler::yield();
    80001fa8:	00000097          	auipc	ra,0x0
    80001fac:	930080e7          	jalr	-1744(ra) # 800018d8 <_ZN9Scheduler5yieldEv>
}
    80001fb0:	00813083          	ld	ra,8(sp)
    80001fb4:	00013403          	ld	s0,0(sp)
    80001fb8:	01010113          	addi	sp,sp,16
    80001fbc:	00008067          	ret
        blockedTail = blockedHead = KThread::running;
    80001fc0:	00004797          	auipc	a5,0x4
    80001fc4:	c587b783          	ld	a5,-936(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    80001fc8:	0007b783          	ld	a5,0(a5)
    80001fcc:	00f53423          	sd	a5,8(a0)
    80001fd0:	00f53823          	sd	a5,16(a0)
    80001fd4:	fc9ff06f          	j	80001f9c <_ZN10KSemaphore5blockEv+0x38>

0000000080001fd8 <_ZN10KSemaphore4waitEv>:
    if (val <= 0) {
    80001fd8:	00052783          	lw	a5,0(a0)
    80001fdc:	00f05a63          	blez	a5,80001ff0 <_ZN10KSemaphore4waitEv+0x18>
    else val--;
    80001fe0:	fff7879b          	addiw	a5,a5,-1
    80001fe4:	00f52023          	sw	a5,0(a0)
}
    80001fe8:	00000513          	li	a0,0
    80001fec:	00008067          	ret
int KSemaphore::wait() {
    80001ff0:	ff010113          	addi	sp,sp,-16
    80001ff4:	00113423          	sd	ra,8(sp)
    80001ff8:	00813023          	sd	s0,0(sp)
    80001ffc:	01010413          	addi	s0,sp,16
        KThread::running->blockedWaiting = 1;
    80002000:	00004797          	auipc	a5,0x4
    80002004:	c187b783          	ld	a5,-1000(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    80002008:	0007b783          	ld	a5,0(a5)
    8000200c:	00100713          	li	a4,1
    80002010:	02e7ae23          	sw	a4,60(a5)
        block();
    80002014:	00000097          	auipc	ra,0x0
    80002018:	f50080e7          	jalr	-176(ra) # 80001f64 <_ZN10KSemaphore5blockEv>
}
    8000201c:	00000513          	li	a0,0
    80002020:	00813083          	ld	ra,8(sp)
    80002024:	00013403          	ld	s0,0(sp)
    80002028:	01010113          	addi	sp,sp,16
    8000202c:	00008067          	ret

0000000080002030 <_ZN10KSemaphore5waitNEj>:
    if (val < (int)n) {
    80002030:	00052783          	lw	a5,0(a0)
    80002034:	0005871b          	sext.w	a4,a1
    80002038:	00e7ca63          	blt	a5,a4,8000204c <_ZN10KSemaphore5waitNEj+0x1c>
    else val -= n;
    8000203c:	40b785bb          	subw	a1,a5,a1
    80002040:	00b52023          	sw	a1,0(a0)
}
    80002044:	00000513          	li	a0,0
    80002048:	00008067          	ret
int KSemaphore::waitN(unsigned n) {
    8000204c:	ff010113          	addi	sp,sp,-16
    80002050:	00113423          	sd	ra,8(sp)
    80002054:	00813023          	sd	s0,0(sp)
    80002058:	01010413          	addi	s0,sp,16
        KThread::running->blockedWaiting = n;
    8000205c:	00004797          	auipc	a5,0x4
    80002060:	bbc7b783          	ld	a5,-1092(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    80002064:	0007b783          	ld	a5,0(a5)
    80002068:	02b7ae23          	sw	a1,60(a5)
        block();
    8000206c:	00000097          	auipc	ra,0x0
    80002070:	ef8080e7          	jalr	-264(ra) # 80001f64 <_ZN10KSemaphore5blockEv>
}
    80002074:	00000513          	li	a0,0
    80002078:	00813083          	ld	ra,8(sp)
    8000207c:	00013403          	ld	s0,0(sp)
    80002080:	01010113          	addi	sp,sp,16
    80002084:	00008067          	ret

0000000080002088 <_ZN10KSemaphore7unblockEv>:

void KSemaphore::unblock() {
    80002088:	fd010113          	addi	sp,sp,-48
    8000208c:	02113423          	sd	ra,40(sp)
    80002090:	02813023          	sd	s0,32(sp)
    80002094:	00913c23          	sd	s1,24(sp)
    80002098:	01213823          	sd	s2,16(sp)
    8000209c:	01313423          	sd	s3,8(sp)
    800020a0:	03010413          	addi	s0,sp,48
    800020a4:	00050913          	mv	s2,a0
    KThread* tek = blockedHead;
    800020a8:	00853483          	ld	s1,8(a0)
    KThread* ptek = nullptr;
    800020ac:	00000993          	li	s3,0
    800020b0:	0340006f          	j	800020e4 <_ZN10KSemaphore7unblockEv+0x5c>
    while (tek && val > 0) {
        if ((int)tek->blockedWaiting <= val) {
            val -= tek->blockedWaiting;
    800020b4:	40e787bb          	subw	a5,a5,a4
    800020b8:	00f92023          	sw	a5,0(s2)
            Scheduler::put(tek);
    800020bc:	00048513          	mv	a0,s1
    800020c0:	fffff097          	auipc	ra,0xfffff
    800020c4:	794080e7          	jalr	1940(ra) # 80001854 <_ZN9Scheduler3putEP7KThread>
            if (!ptek) blockedHead = tek->nextBlocked;
    800020c8:	04098063          	beqz	s3,80002108 <_ZN10KSemaphore7unblockEv+0x80>
            else ptek->nextBlocked = tek->nextBlocked;
    800020cc:	0284b783          	ld	a5,40(s1)
    800020d0:	02f9b423          	sd	a5,40(s3)
            KThread* t = tek;
            tek = tek->nextBlocked;
    800020d4:	0284b783          	ld	a5,40(s1)
            t->nextBlocked = nullptr;
    800020d8:	0204b423          	sd	zero,40(s1)
            t->blockedWaiting = 0;
    800020dc:	0204ae23          	sw	zero,60(s1)
            tek = tek->nextBlocked;
    800020e0:	00078493          	mv	s1,a5
    while (tek && val > 0) {
    800020e4:	02048863          	beqz	s1,80002114 <_ZN10KSemaphore7unblockEv+0x8c>
    800020e8:	00092783          	lw	a5,0(s2)
    800020ec:	02f05463          	blez	a5,80002114 <_ZN10KSemaphore7unblockEv+0x8c>
        if ((int)tek->blockedWaiting <= val) {
    800020f0:	03c4a703          	lw	a4,60(s1)
    800020f4:	0007069b          	sext.w	a3,a4
    800020f8:	fad7dee3          	bge	a5,a3,800020b4 <_ZN10KSemaphore7unblockEv+0x2c>
        }
        else {
            ptek = tek;
    800020fc:	00048993          	mv	s3,s1
            tek = tek->nextBlocked;
    80002100:	0284b483          	ld	s1,40(s1)
    80002104:	fe1ff06f          	j	800020e4 <_ZN10KSemaphore7unblockEv+0x5c>
            if (!ptek) blockedHead = tek->nextBlocked;
    80002108:	0284b783          	ld	a5,40(s1)
    8000210c:	00f93423          	sd	a5,8(s2)
    80002110:	fc5ff06f          	j	800020d4 <_ZN10KSemaphore7unblockEv+0x4c>
        }
    }
}
    80002114:	02813083          	ld	ra,40(sp)
    80002118:	02013403          	ld	s0,32(sp)
    8000211c:	01813483          	ld	s1,24(sp)
    80002120:	01013903          	ld	s2,16(sp)
    80002124:	00813983          	ld	s3,8(sp)
    80002128:	03010113          	addi	sp,sp,48
    8000212c:	00008067          	ret

0000000080002130 <_ZN10KSemaphore6signalEv>:
int KSemaphore::signal() {
    80002130:	ff010113          	addi	sp,sp,-16
    80002134:	00113423          	sd	ra,8(sp)
    80002138:	00813023          	sd	s0,0(sp)
    8000213c:	01010413          	addi	s0,sp,16
    val++;
    80002140:	00052703          	lw	a4,0(a0)
    80002144:	0017071b          	addiw	a4,a4,1
    80002148:	00e52023          	sw	a4,0(a0)
    unblock();
    8000214c:	00000097          	auipc	ra,0x0
    80002150:	f3c080e7          	jalr	-196(ra) # 80002088 <_ZN10KSemaphore7unblockEv>
}
    80002154:	00000513          	li	a0,0
    80002158:	00813083          	ld	ra,8(sp)
    8000215c:	00013403          	ld	s0,0(sp)
    80002160:	01010113          	addi	sp,sp,16
    80002164:	00008067          	ret

0000000080002168 <_ZN10KSemaphore7signalNEj>:
int KSemaphore::signalN(unsigned n) {
    80002168:	ff010113          	addi	sp,sp,-16
    8000216c:	00113423          	sd	ra,8(sp)
    80002170:	00813023          	sd	s0,0(sp)
    80002174:	01010413          	addi	s0,sp,16
    val += n;
    80002178:	00052703          	lw	a4,0(a0)
    8000217c:	00b7073b          	addw	a4,a4,a1
    80002180:	00e52023          	sw	a4,0(a0)
    unblock();
    80002184:	00000097          	auipc	ra,0x0
    80002188:	f04080e7          	jalr	-252(ra) # 80002088 <_ZN10KSemaphore7unblockEv>
}
    8000218c:	00000513          	li	a0,0
    80002190:	00813083          	ld	ra,8(sp)
    80002194:	00013403          	ld	s0,0(sp)
    80002198:	01010113          	addi	sp,sp,16
    8000219c:	00008067          	ret

00000000800021a0 <_Z1aPv>:
#include "../lib/console.h"

static int x, y, z;
static sem_t mutex, xyReady, zReady, finished;

void a(void*) {
    800021a0:	fe010113          	addi	sp,sp,-32
    800021a4:	00113c23          	sd	ra,24(sp)
    800021a8:	00813823          	sd	s0,16(sp)
    800021ac:	00913423          	sd	s1,8(sp)
    800021b0:	01213023          	sd	s2,0(sp)
    800021b4:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 5; i++) {
    800021b8:	00000913          	li	s2,0
    800021bc:	00400793          	li	a5,4
    800021c0:	0927c463          	blt	a5,s2,80002248 <_Z1aPv+0xa8>
        sem_wait(zReady);
    800021c4:	00004497          	auipc	s1,0x4
    800021c8:	ae448493          	addi	s1,s1,-1308 # 80005ca8 <_ZL6zReady>
    800021cc:	0004b503          	ld	a0,0(s1)
    800021d0:	fffff097          	auipc	ra,0xfffff
    800021d4:	190080e7          	jalr	400(ra) # 80001360 <sem_wait>
        sem_wait(mutex);
    800021d8:	0084b503          	ld	a0,8(s1)
    800021dc:	fffff097          	auipc	ra,0xfffff
    800021e0:	184080e7          	jalr	388(ra) # 80001360 <sem_wait>
        x = i;
    800021e4:	0124a823          	sw	s2,16(s1)
        y = 10;
    800021e8:	00a00793          	li	a5,10
    800021ec:	00f4aa23          	sw	a5,20(s1)
        __putc('x');
    800021f0:	07800513          	li	a0,120
    800021f4:	00002097          	auipc	ra,0x2
    800021f8:	7b8080e7          	jalr	1976(ra) # 800049ac <__putc>
        __putc(x+48);
    800021fc:	0104a503          	lw	a0,16(s1)
    80002200:	0305051b          	addiw	a0,a0,48
    80002204:	0ff57513          	andi	a0,a0,255
    80002208:	00002097          	auipc	ra,0x2
    8000220c:	7a4080e7          	jalr	1956(ra) # 800049ac <__putc>
        __putc('\n');
    80002210:	00a00513          	li	a0,10
    80002214:	00002097          	auipc	ra,0x2
    80002218:	798080e7          	jalr	1944(ra) # 800049ac <__putc>
        time_sleep(2);
    8000221c:	00200513          	li	a0,2
    80002220:	fffff097          	auipc	ra,0xfffff
    80002224:	278080e7          	jalr	632(ra) # 80001498 <time_sleep>
        sem_signal(mutex);
    80002228:	0084b503          	ld	a0,8(s1)
    8000222c:	fffff097          	auipc	ra,0xfffff
    80002230:	180080e7          	jalr	384(ra) # 800013ac <sem_signal>
        sem_signal(xyReady);
    80002234:	0184b503          	ld	a0,24(s1)
    80002238:	fffff097          	auipc	ra,0xfffff
    8000223c:	174080e7          	jalr	372(ra) # 800013ac <sem_signal>
    for (int i = 0; i < 5; i++) {
    80002240:	0019091b          	addiw	s2,s2,1
    80002244:	f79ff06f          	j	800021bc <_Z1aPv+0x1c>
    }
    sem_signal_n(finished, 2);
    80002248:	00200593          	li	a1,2
    8000224c:	00004517          	auipc	a0,0x4
    80002250:	a7c53503          	ld	a0,-1412(a0) # 80005cc8 <_ZL8finished>
    80002254:	fffff097          	auipc	ra,0xfffff
    80002258:	1f4080e7          	jalr	500(ra) # 80001448 <sem_signal_n>
}
    8000225c:	01813083          	ld	ra,24(sp)
    80002260:	01013403          	ld	s0,16(sp)
    80002264:	00813483          	ld	s1,8(sp)
    80002268:	00013903          	ld	s2,0(sp)
    8000226c:	02010113          	addi	sp,sp,32
    80002270:	00008067          	ret

0000000080002274 <_Z1bPv>:

void b(void*) {
    80002274:	fe010113          	addi	sp,sp,-32
    80002278:	00113c23          	sd	ra,24(sp)
    8000227c:	00813823          	sd	s0,16(sp)
    80002280:	00913423          	sd	s1,8(sp)
    80002284:	01213023          	sd	s2,0(sp)
    80002288:	02010413          	addi	s0,sp,32
    for (int i = 0; i < 5; i++) {
    8000228c:	00000913          	li	s2,0
    80002290:	0500006f          	j	800022e0 <_Z1bPv+0x6c>
        __putc('z');
        if (z >= 10) {
            __putc(z/10+48);
            __putc(z%10+48);
        }
        else __putc(z+48);
    80002294:	0305051b          	addiw	a0,a0,48
    80002298:	0ff57513          	andi	a0,a0,255
    8000229c:	00002097          	auipc	ra,0x2
    800022a0:	710080e7          	jalr	1808(ra) # 800049ac <__putc>
        __putc('\n');
    800022a4:	00a00513          	li	a0,10
    800022a8:	00002097          	auipc	ra,0x2
    800022ac:	704080e7          	jalr	1796(ra) # 800049ac <__putc>
        time_sleep(2);
    800022b0:	00200513          	li	a0,2
    800022b4:	fffff097          	auipc	ra,0xfffff
    800022b8:	1e4080e7          	jalr	484(ra) # 80001498 <time_sleep>
        sem_signal(mutex);
    800022bc:	00004497          	auipc	s1,0x4
    800022c0:	9ec48493          	addi	s1,s1,-1556 # 80005ca8 <_ZL6zReady>
    800022c4:	0084b503          	ld	a0,8(s1)
    800022c8:	fffff097          	auipc	ra,0xfffff
    800022cc:	0e4080e7          	jalr	228(ra) # 800013ac <sem_signal>
        sem_signal(zReady);
    800022d0:	0004b503          	ld	a0,0(s1)
    800022d4:	fffff097          	auipc	ra,0xfffff
    800022d8:	0d8080e7          	jalr	216(ra) # 800013ac <sem_signal>
    for (int i = 0; i < 5; i++) {
    800022dc:	0019091b          	addiw	s2,s2,1
    800022e0:	00400793          	li	a5,4
    800022e4:	0927c263          	blt	a5,s2,80002368 <_Z1bPv+0xf4>
        sem_wait(xyReady);
    800022e8:	00004497          	auipc	s1,0x4
    800022ec:	9c048493          	addi	s1,s1,-1600 # 80005ca8 <_ZL6zReady>
    800022f0:	0184b503          	ld	a0,24(s1)
    800022f4:	fffff097          	auipc	ra,0xfffff
    800022f8:	06c080e7          	jalr	108(ra) # 80001360 <sem_wait>
        sem_wait(mutex);
    800022fc:	0084b503          	ld	a0,8(s1)
    80002300:	fffff097          	auipc	ra,0xfffff
    80002304:	060080e7          	jalr	96(ra) # 80001360 <sem_wait>
        z = x + y;
    80002308:	0104a783          	lw	a5,16(s1)
    8000230c:	0144a703          	lw	a4,20(s1)
    80002310:	00e787bb          	addw	a5,a5,a4
    80002314:	02f4a423          	sw	a5,40(s1)
        __putc('z');
    80002318:	07a00513          	li	a0,122
    8000231c:	00002097          	auipc	ra,0x2
    80002320:	690080e7          	jalr	1680(ra) # 800049ac <__putc>
        if (z >= 10) {
    80002324:	0284a503          	lw	a0,40(s1)
    80002328:	00900793          	li	a5,9
    8000232c:	f6a7d4e3          	bge	a5,a0,80002294 <_Z1bPv+0x20>
            __putc(z/10+48);
    80002330:	00a00493          	li	s1,10
    80002334:	0295453b          	divw	a0,a0,s1
    80002338:	0305051b          	addiw	a0,a0,48
    8000233c:	0ff57513          	andi	a0,a0,255
    80002340:	00002097          	auipc	ra,0x2
    80002344:	66c080e7          	jalr	1644(ra) # 800049ac <__putc>
            __putc(z%10+48);
    80002348:	00004517          	auipc	a0,0x4
    8000234c:	98852503          	lw	a0,-1656(a0) # 80005cd0 <_ZL1z>
    80002350:	0295653b          	remw	a0,a0,s1
    80002354:	0305051b          	addiw	a0,a0,48
    80002358:	0ff57513          	andi	a0,a0,255
    8000235c:	00002097          	auipc	ra,0x2
    80002360:	650080e7          	jalr	1616(ra) # 800049ac <__putc>
    80002364:	f41ff06f          	j	800022a4 <_Z1bPv+0x30>
    }
    sem_signal_n(finished, 2);
    80002368:	00200593          	li	a1,2
    8000236c:	00004517          	auipc	a0,0x4
    80002370:	95c53503          	ld	a0,-1700(a0) # 80005cc8 <_ZL8finished>
    80002374:	fffff097          	auipc	ra,0xfffff
    80002378:	0d4080e7          	jalr	212(ra) # 80001448 <sem_signal_n>
}
    8000237c:	01813083          	ld	ra,24(sp)
    80002380:	01013403          	ld	s0,16(sp)
    80002384:	00813483          	ld	s1,8(sp)
    80002388:	00013903          	ld	s2,0(sp)
    8000238c:	02010113          	addi	sp,sp,32
    80002390:	00008067          	ret

0000000080002394 <userMain>:

extern "C" void userMain() {
    80002394:	fd010113          	addi	sp,sp,-48
    80002398:	02113423          	sd	ra,40(sp)
    8000239c:	02813023          	sd	s0,32(sp)
    800023a0:	00913c23          	sd	s1,24(sp)
    800023a4:	03010413          	addi	s0,sp,48
    sem_open(&mutex, 1);
    800023a8:	00004497          	auipc	s1,0x4
    800023ac:	90048493          	addi	s1,s1,-1792 # 80005ca8 <_ZL6zReady>
    800023b0:	00100593          	li	a1,1
    800023b4:	00004517          	auipc	a0,0x4
    800023b8:	8fc50513          	addi	a0,a0,-1796 # 80005cb0 <_ZL5mutex>
    800023bc:	fffff097          	auipc	ra,0xfffff
    800023c0:	f08080e7          	jalr	-248(ra) # 800012c4 <sem_open>
    sem_open(&xyReady, 0);
    800023c4:	00000593          	li	a1,0
    800023c8:	00004517          	auipc	a0,0x4
    800023cc:	8f850513          	addi	a0,a0,-1800 # 80005cc0 <_ZL7xyReady>
    800023d0:	fffff097          	auipc	ra,0xfffff
    800023d4:	ef4080e7          	jalr	-268(ra) # 800012c4 <sem_open>
    sem_open(&zReady, 1);
    800023d8:	00100593          	li	a1,1
    800023dc:	00048513          	mv	a0,s1
    800023e0:	fffff097          	auipc	ra,0xfffff
    800023e4:	ee4080e7          	jalr	-284(ra) # 800012c4 <sem_open>
    sem_open(&finished, 0);
    800023e8:	00000593          	li	a1,0
    800023ec:	00004517          	auipc	a0,0x4
    800023f0:	8dc50513          	addi	a0,a0,-1828 # 80005cc8 <_ZL8finished>
    800023f4:	fffff097          	auipc	ra,0xfffff
    800023f8:	ed0080e7          	jalr	-304(ra) # 800012c4 <sem_open>

    thread_t t1, t2;
    thread_create(&t1, &a, 0);
    800023fc:	00000613          	li	a2,0
    80002400:	00000597          	auipc	a1,0x0
    80002404:	da058593          	addi	a1,a1,-608 # 800021a0 <_Z1aPv>
    80002408:	fd840513          	addi	a0,s0,-40
    8000240c:	fffff097          	auipc	ra,0xfffff
    80002410:	dd8080e7          	jalr	-552(ra) # 800011e4 <thread_create>
    thread_create(&t2, &b, 0);
    80002414:	00000613          	li	a2,0
    80002418:	00000597          	auipc	a1,0x0
    8000241c:	e5c58593          	addi	a1,a1,-420 # 80002274 <_Z1bPv>
    80002420:	fd040513          	addi	a0,s0,-48
    80002424:	fffff097          	auipc	ra,0xfffff
    80002428:	dc0080e7          	jalr	-576(ra) # 800011e4 <thread_create>

    sem_wait_n(finished, 4);
    8000242c:	00400593          	li	a1,4
    80002430:	0204b503          	ld	a0,32(s1)
    80002434:	fffff097          	auipc	ra,0xfffff
    80002438:	fc4080e7          	jalr	-60(ra) # 800013f8 <sem_wait_n>
    __putc('f');
    8000243c:	06600513          	li	a0,102
    80002440:	00002097          	auipc	ra,0x2
    80002444:	56c080e7          	jalr	1388(ra) # 800049ac <__putc>
    __putc('i');
    80002448:	06900513          	li	a0,105
    8000244c:	00002097          	auipc	ra,0x2
    80002450:	560080e7          	jalr	1376(ra) # 800049ac <__putc>
    __putc('n');
    80002454:	06e00513          	li	a0,110
    80002458:	00002097          	auipc	ra,0x2
    8000245c:	554080e7          	jalr	1364(ra) # 800049ac <__putc>
    __putc('\n');
    80002460:	00a00513          	li	a0,10
    80002464:	00002097          	auipc	ra,0x2
    80002468:	548080e7          	jalr	1352(ra) # 800049ac <__putc>

    sem_close(mutex);
    8000246c:	0084b503          	ld	a0,8(s1)
    80002470:	fffff097          	auipc	ra,0xfffff
    80002474:	ea4080e7          	jalr	-348(ra) # 80001314 <sem_close>
    sem_close(xyReady);
    80002478:	0184b503          	ld	a0,24(s1)
    8000247c:	fffff097          	auipc	ra,0xfffff
    80002480:	e98080e7          	jalr	-360(ra) # 80001314 <sem_close>
    sem_close(zReady);
    80002484:	0004b503          	ld	a0,0(s1)
    80002488:	fffff097          	auipc	ra,0xfffff
    8000248c:	e8c080e7          	jalr	-372(ra) # 80001314 <sem_close>
}
    80002490:	02813083          	ld	ra,40(sp)
    80002494:	02013403          	ld	s0,32(sp)
    80002498:	01813483          	ld	s1,24(sp)
    8000249c:	03010113          	addi	sp,sp,48
    800024a0:	00008067          	ret

00000000800024a4 <idle>:
    __putc('\n');

    userMain();
}

extern "C" void idle(void*) {
    800024a4:	ff010113          	addi	sp,sp,-16
    800024a8:	00813423          	sd	s0,8(sp)
    800024ac:	01010413          	addi	s0,sp,16
    while (1);
    800024b0:	0000006f          	j	800024b0 <idle+0xc>

00000000800024b4 <user_entry>:
extern "C" void user_entry(void*) {
    800024b4:	ff010113          	addi	sp,sp,-16
    800024b8:	00113423          	sd	ra,8(sp)
    800024bc:	00813023          	sd	s0,0(sp)
    800024c0:	01010413          	addi	s0,sp,16
    __putc('h');
    800024c4:	06800513          	li	a0,104
    800024c8:	00002097          	auipc	ra,0x2
    800024cc:	4e4080e7          	jalr	1252(ra) # 800049ac <__putc>
    __putc('i');
    800024d0:	06900513          	li	a0,105
    800024d4:	00002097          	auipc	ra,0x2
    800024d8:	4d8080e7          	jalr	1240(ra) # 800049ac <__putc>
    __putc('\n');
    800024dc:	00a00513          	li	a0,10
    800024e0:	00002097          	auipc	ra,0x2
    800024e4:	4cc080e7          	jalr	1228(ra) # 800049ac <__putc>
    userMain();
    800024e8:	00000097          	auipc	ra,0x0
    800024ec:	eac080e7          	jalr	-340(ra) # 80002394 <userMain>
}
    800024f0:	00813083          	ld	ra,8(sp)
    800024f4:	00013403          	ld	s0,0(sp)
    800024f8:	01010113          	addi	sp,sp,16
    800024fc:	00008067          	ret

0000000080002500 <main>:
}

extern "C" void main() {
    80002500:	fd010113          	addi	sp,sp,-48
    80002504:	02113423          	sd	ra,40(sp)
    80002508:	02813023          	sd	s0,32(sp)
    8000250c:	00913c23          	sd	s1,24(sp)
    80002510:	03010413          	addi	s0,sp,48
    MemoryAllocator::initMemory();
    80002514:	fffff097          	auipc	ra,0xfffff
    80002518:	6c8080e7          	jalr	1736(ra) # 80001bdc <_ZN15MemoryAllocator10initMemoryEv>

    thread_t idleThread;
    void* idleStack = MemoryAllocator::allocateStack();
    8000251c:	00000097          	auipc	ra,0x0
    80002520:	874080e7          	jalr	-1932(ra) # 80001d90 <_ZN15MemoryAllocator13allocateStackEv>
    80002524:	00050693          	mv	a3,a0
    KThread::threadCreate(&idleThread, &idle, nullptr, idleStack);
    80002528:	00000613          	li	a2,0
    8000252c:	00000597          	auipc	a1,0x0
    80002530:	f7858593          	addi	a1,a1,-136 # 800024a4 <idle>
    80002534:	fd840513          	addi	a0,s0,-40
    80002538:	fffff097          	auipc	ra,0xfffff
    8000253c:	18c080e7          	jalr	396(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    Scheduler::idle = Scheduler::get();
    80002540:	fffff097          	auipc	ra,0xfffff
    80002544:	364080e7          	jalr	868(ra) # 800018a4 <_ZN9Scheduler3getEv>
    80002548:	00003797          	auipc	a5,0x3
    8000254c:	6b07b783          	ld	a5,1712(a5) # 80005bf8 <_GLOBAL_OFFSET_TABLE_+0x20>
    80002550:	00a7b023          	sd	a0,0(a5)

    // ucitavanje prekidne rutine u stvec
    asm volatile("la t0, trap_handler");
    80002554:	00003297          	auipc	t0,0x3
    80002558:	69c2b283          	ld	t0,1692(t0) # 80005bf0 <_GLOBAL_OFFSET_TABLE_+0x18>
    asm volatile("csrw stvec, t0");
    8000255c:	10529073          	csrw	stvec,t0

    // prelazak u korisnicki rezim
    thread_t t;
    void* stack = MemoryAllocator::allocateStack();
    80002560:	00000097          	auipc	ra,0x0
    80002564:	830080e7          	jalr	-2000(ra) # 80001d90 <_ZN15MemoryAllocator13allocateStackEv>
    80002568:	00050493          	mv	s1,a0
    while (KThread::threadCreate(&t, &user_entry, nullptr, stack) != 0);
    8000256c:	00048693          	mv	a3,s1
    80002570:	00000613          	li	a2,0
    80002574:	00000597          	auipc	a1,0x0
    80002578:	f4058593          	addi	a1,a1,-192 # 800024b4 <user_entry>
    8000257c:	fd040513          	addi	a0,s0,-48
    80002580:	fffff097          	auipc	ra,0xfffff
    80002584:	144080e7          	jalr	324(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80002588:	fe0512e3          	bnez	a0,8000256c <main+0x6c>

    // poziv za promenu konteksta
    thread_dispatch();
    8000258c:	fffff097          	auipc	ra,0xfffff
    80002590:	cf0080e7          	jalr	-784(ra) # 8000127c <thread_dispatch>
    80002594:	02813083          	ld	ra,40(sp)
    80002598:	02013403          	ld	s0,32(sp)
    8000259c:	01813483          	ld	s1,24(sp)
    800025a0:	03010113          	addi	sp,sp,48
    800025a4:	00008067          	ret

00000000800025a8 <get_sp>:
    uint64 a5;
    uint64 a6;
    uint64 a7;
};

extern "C" uint64 get_sp() {
    800025a8:	ff010113          	addi	sp,sp,-16
    800025ac:	00813423          	sd	s0,8(sp)
    800025b0:	01010413          	addi	s0,sp,16
    if (KThread::running) return KThread::running->getSp();
    800025b4:	00003797          	auipc	a5,0x3
    800025b8:	6647b783          	ld	a5,1636(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    800025bc:	0007b783          	ld	a5,0(a5)
    800025c0:	00078a63          	beqz	a5,800025d4 <get_sp+0x2c>
public:
    static int threadCreate(thread_t* handle, void (*start_routine)(void*), void* arg, void* stack_space);
    static int threadExit();
    static int sleep(time_t time);
    static void tryWake();
    uint64 getSp() { return sp; }
    800025c4:	0007b503          	ld	a0,0(a5)
    else return Scheduler::idle->getSp();
}
    800025c8:	00813403          	ld	s0,8(sp)
    800025cc:	01010113          	addi	sp,sp,16
    800025d0:	00008067          	ret
    else return Scheduler::idle->getSp();
    800025d4:	00003797          	auipc	a5,0x3
    800025d8:	6247b783          	ld	a5,1572(a5) # 80005bf8 <_GLOBAL_OFFSET_TABLE_+0x20>
    800025dc:	0007b783          	ld	a5,0(a5)
    800025e0:	0007b503          	ld	a0,0(a5)
    800025e4:	fe5ff06f          	j	800025c8 <get_sp+0x20>

00000000800025e8 <set_sp>:

extern "C" void set_sp(uint64 new_sp) {
    800025e8:	ff010113          	addi	sp,sp,-16
    800025ec:	00813423          	sd	s0,8(sp)
    800025f0:	01010413          	addi	s0,sp,16
    if (KThread::running) KThread::running->setSp(new_sp);
    800025f4:	00003797          	auipc	a5,0x3
    800025f8:	6247b783          	ld	a5,1572(a5) # 80005c18 <_GLOBAL_OFFSET_TABLE_+0x40>
    800025fc:	0007b783          	ld	a5,0(a5)
    80002600:	00078463          	beqz	a5,80002608 <set_sp+0x20>
    void setSp(uint64 new_sp) { sp = new_sp; }
    80002604:	00a7b023          	sd	a0,0(a5)
}
    80002608:	00813403          	ld	s0,8(sp)
    8000260c:	01010113          	addi	sp,sp,16
    80002610:	00008067          	ret

0000000080002614 <trap_dispatch>:

extern "C" void trap_dispatch(trap_frame* tf) {
    80002614:	fd010113          	addi	sp,sp,-48
    80002618:	02113423          	sd	ra,40(sp)
    8000261c:	02813023          	sd	s0,32(sp)
    80002620:	00913c23          	sd	s1,24(sp)
    80002624:	01213823          	sd	s2,16(sp)
    80002628:	01313423          	sd	s3,8(sp)
    8000262c:	01413023          	sd	s4,0(sp)
    80002630:	03010413          	addi	s0,sp,48
    uint64 cause = tf->scause & 0x7FFFFFFFFFFFFFFF;
    80002634:	00053783          	ld	a5,0(a0)
    80002638:	fff00493          	li	s1,-1
    8000263c:	0014d493          	srli	s1,s1,0x1
    80002640:	0097f4b3          	and	s1,a5,s1

    if (tf->scause >> 63 == 0) {
    80002644:	2207c463          	bltz	a5,8000286c <trap_dispatch+0x258>
    80002648:	00050913          	mv	s2,a0
        asm volatile("li t0, 0x200");
    8000264c:	20000293          	li	t0,512
        asm volatile("csrc sip, t0");
    80002650:	1442b073          	csrc	sip,t0
        uint64 sepc;
        asm volatile("mv s0, %0" : : "r"(get_sp()));
    80002654:	00000097          	auipc	ra,0x0
    80002658:	f54080e7          	jalr	-172(ra) # 800025a8 <get_sp>
    8000265c:	00050413          	mv	s0,a0
        asm volatile("ld %0, 240(s0)" : "=r" (sepc));
    80002660:	0f043783          	ld	a5,240(s0)
        sepc += 4;
    80002664:	00478793          	addi	a5,a5,4
        asm volatile("sd %0, 240(s0)" : : "r" (sepc));
    80002668:	0ef43823          	sd	a5,240(s0)

        switch (cause) {
    8000266c:	00700793          	li	a5,7
    80002670:	00f48c63          	beq	s1,a5,80002688 <trap_dispatch+0x74>
    80002674:	0297e263          	bltu	a5,s1,80002698 <trap_dispatch+0x84>
    80002678:	00200793          	li	a5,2
    8000267c:	1cf48863          	beq	s1,a5,8000284c <trap_dispatch+0x238>
    80002680:	00500793          	li	a5,5
    80002684:	1cf49c63          	bne	s1,a5,8000285c <trap_dispatch+0x248>
            case 2:
                __putc('f');
                break;
            case 5:
            case 7:
                __putc('n');
    80002688:	06e00513          	li	a0,110
    8000268c:	00002097          	auipc	ra,0x2
    80002690:	320080e7          	jalr	800(ra) # 800049ac <__putc>
                break;
    80002694:	1e80006f          	j	8000287c <trap_dispatch+0x268>
        switch (cause) {
    80002698:	ff848493          	addi	s1,s1,-8
    8000269c:	00100793          	li	a5,1
    800026a0:	1a97ee63          	bltu	a5,s1,8000285c <trap_dispatch+0x248>
                switch (tf->a0) {
    800026a4:	00893783          	ld	a5,8(s2)
    800026a8:	03100713          	li	a4,49
    800026ac:	1cf76863          	bltu	a4,a5,8000287c <trap_dispatch+0x268>
    800026b0:	00279793          	slli	a5,a5,0x2
    800026b4:	00003717          	auipc	a4,0x3
    800026b8:	97470713          	addi	a4,a4,-1676 # 80005028 <CONSOLE_STATUS+0x18>
    800026bc:	00e787b3          	add	a5,a5,a4
    800026c0:	0007a783          	lw	a5,0(a5)
    800026c4:	00e787b3          	add	a5,a5,a4
    800026c8:	00078067          	jr	a5
                        tf->a0 = (uint64)MemoryAllocator::memAlloc(tf->a1);
    800026cc:	01093503          	ld	a0,16(s2)
    800026d0:	fffff097          	auipc	ra,0xfffff
    800026d4:	590080e7          	jalr	1424(ra) # 80001c60 <_ZN15MemoryAllocator8memAllocEm>
    800026d8:	00a93423          	sd	a0,8(s2)
                        break;
    800026dc:	1a00006f          	j	8000287c <trap_dispatch+0x268>
                        tf->a0 = (uint64)MemoryAllocator::memFree((void*)tf->a1);
    800026e0:	01093503          	ld	a0,16(s2)
    800026e4:	fffff097          	auipc	ra,0xfffff
    800026e8:	6ec080e7          	jalr	1772(ra) # 80001dd0 <_ZN15MemoryAllocator7memFreeEPv>
    800026ec:	00a93423          	sd	a0,8(s2)
                        break;
    800026f0:	18c0006f          	j	8000287c <trap_dispatch+0x268>
                        tf->a0 = KThread::threadCreate((thread_t*)tf->a1, (void(*)(void*))tf->a2, (void*)tf->a3, MemoryAllocator::allocateStack());
    800026f4:	01093483          	ld	s1,16(s2)
    800026f8:	01893983          	ld	s3,24(s2)
    800026fc:	02093a03          	ld	s4,32(s2)
    80002700:	fffff097          	auipc	ra,0xfffff
    80002704:	690080e7          	jalr	1680(ra) # 80001d90 <_ZN15MemoryAllocator13allocateStackEv>
    80002708:	00050693          	mv	a3,a0
    8000270c:	000a0613          	mv	a2,s4
    80002710:	00098593          	mv	a1,s3
    80002714:	00048513          	mv	a0,s1
    80002718:	fffff097          	auipc	ra,0xfffff
    8000271c:	fac080e7          	jalr	-84(ra) # 800016c4 <_ZN7KThread12threadCreateEPP7_threadPFvPvES3_S3_>
    80002720:	00a93423          	sd	a0,8(s2)
                        break;
    80002724:	1580006f          	j	8000287c <trap_dispatch+0x268>
                        tf->a0 = KThread::threadExit();
    80002728:	fffff097          	auipc	ra,0xfffff
    8000272c:	f20080e7          	jalr	-224(ra) # 80001648 <_ZN7KThread10threadExitEv>
    80002730:	00a93423          	sd	a0,8(s2)
                        break;
    80002734:	1480006f          	j	8000287c <trap_dispatch+0x268>
                        Scheduler::yield();
    80002738:	fffff097          	auipc	ra,0xfffff
    8000273c:	1a0080e7          	jalr	416(ra) # 800018d8 <_ZN9Scheduler5yieldEv>
                        break;
    80002740:	13c0006f          	j	8000287c <trap_dispatch+0x268>
                        tf->a0 = KSemaphore::semOpen((sem_t*)tf->a1, (unsigned)tf->a2);
    80002744:	01892583          	lw	a1,24(s2)
    80002748:	01093503          	ld	a0,16(s2)
    8000274c:	fffff097          	auipc	ra,0xfffff
    80002750:	760080e7          	jalr	1888(ra) # 80001eac <_ZN10KSemaphore7semOpenEPP4_semj>
    80002754:	00a93423          	sd	a0,8(s2)
                        break;
    80002758:	1240006f          	j	8000287c <trap_dispatch+0x268>
                        tf->a0 = KSemaphore::semClose((sem_t)tf->a1);
    8000275c:	01093503          	ld	a0,16(s2)
    80002760:	fffff097          	auipc	ra,0xfffff
    80002764:	7b8080e7          	jalr	1976(ra) # 80001f18 <_ZN10KSemaphore8semCloseEP4_sem>
    80002768:	00a93423          	sd	a0,8(s2)
                        break;
    8000276c:	1100006f          	j	8000287c <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    80002770:	01093503          	ld	a0,16(s2)
    80002774:	00053703          	ld	a4,0(a0)
    80002778:	0000e7b7          	lui	a5,0xe
    8000277c:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80002780:	00f71863          	bne	a4,a5,80002790 <trap_dispatch+0x17c>
    80002784:	fff00793          	li	a5,-1
    80002788:	00f93423          	sd	a5,8(s2)
    8000278c:	0f00006f          	j	8000287c <trap_dispatch+0x268>
                            tf->a0 = sem->wait();
    80002790:	00000097          	auipc	ra,0x0
    80002794:	848080e7          	jalr	-1976(ra) # 80001fd8 <_ZN10KSemaphore4waitEv>
    80002798:	00a93423          	sd	a0,8(s2)
    8000279c:	0e00006f          	j	8000287c <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800027a0:	01093503          	ld	a0,16(s2)
    800027a4:	00053703          	ld	a4,0(a0)
    800027a8:	0000e7b7          	lui	a5,0xe
    800027ac:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800027b0:	00f71863          	bne	a4,a5,800027c0 <trap_dispatch+0x1ac>
    800027b4:	fff00793          	li	a5,-1
    800027b8:	00f93423          	sd	a5,8(s2)
    800027bc:	0c00006f          	j	8000287c <trap_dispatch+0x268>
                            tf->a0 = sem->signal();
    800027c0:	00000097          	auipc	ra,0x0
    800027c4:	970080e7          	jalr	-1680(ra) # 80002130 <_ZN10KSemaphore6signalEv>
    800027c8:	00a93423          	sd	a0,8(s2)
    800027cc:	0b00006f          	j	8000287c <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    800027d0:	01093503          	ld	a0,16(s2)
    800027d4:	00053703          	ld	a4,0(a0)
    800027d8:	0000e7b7          	lui	a5,0xe
    800027dc:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    800027e0:	00f71863          	bne	a4,a5,800027f0 <trap_dispatch+0x1dc>
    800027e4:	fff00793          	li	a5,-1
    800027e8:	00f93423          	sd	a5,8(s2)
    800027ec:	0900006f          	j	8000287c <trap_dispatch+0x268>
                            tf->a0 = sem->waitN(tf->a2);
    800027f0:	01892583          	lw	a1,24(s2)
    800027f4:	00000097          	auipc	ra,0x0
    800027f8:	83c080e7          	jalr	-1988(ra) # 80002030 <_ZN10KSemaphore5waitNEj>
    800027fc:	00a93423          	sd	a0,8(s2)
    80002800:	07c0006f          	j	8000287c <trap_dispatch+0x268>
                        if (*(uint64*)tf->a1 == 0xDEAD) tf->a0 = -1;
    80002804:	01093503          	ld	a0,16(s2)
    80002808:	00053703          	ld	a4,0(a0)
    8000280c:	0000e7b7          	lui	a5,0xe
    80002810:	ead78793          	addi	a5,a5,-339 # dead <_entry-0x7fff2153>
    80002814:	00f71863          	bne	a4,a5,80002824 <trap_dispatch+0x210>
    80002818:	fff00793          	li	a5,-1
    8000281c:	00f93423          	sd	a5,8(s2)
    80002820:	05c0006f          	j	8000287c <trap_dispatch+0x268>
                            tf->a0 = sem->signalN(tf->a2);
    80002824:	01892583          	lw	a1,24(s2)
    80002828:	00000097          	auipc	ra,0x0
    8000282c:	940080e7          	jalr	-1728(ra) # 80002168 <_ZN10KSemaphore7signalNEj>
    80002830:	00a93423          	sd	a0,8(s2)
    80002834:	0480006f          	j	8000287c <trap_dispatch+0x268>
                        tf->a0 = KThread::sleep(tf->a1);
    80002838:	01093503          	ld	a0,16(s2)
    8000283c:	fffff097          	auipc	ra,0xfffff
    80002840:	cdc080e7          	jalr	-804(ra) # 80001518 <_ZN7KThread5sleepEm>
    80002844:	00a93423          	sd	a0,8(s2)
                        break;
    80002848:	0340006f          	j	8000287c <trap_dispatch+0x268>
                __putc('f');
    8000284c:	06600513          	li	a0,102
    80002850:	00002097          	auipc	ra,0x2
    80002854:	15c080e7          	jalr	348(ra) # 800049ac <__putc>
                break;
    80002858:	0240006f          	j	8000287c <trap_dispatch+0x268>
            default:
                __putc('d');
    8000285c:	06400513          	li	a0,100
    80002860:	00002097          	auipc	ra,0x2
    80002864:	14c080e7          	jalr	332(ra) # 800049ac <__putc>
    80002868:	0140006f          	j	8000287c <trap_dispatch+0x268>
        }
    } else {
        if (cause == 1) {
    8000286c:	00100793          	li	a5,1
    80002870:	02f48663          	beq	s1,a5,8000289c <trap_dispatch+0x288>
            asm volatile("li t0, 0x2");
            asm volatile("csrc sip, t0");
            if (--KThread::timeLeft == 0) Scheduler::yield();
            KThread::tryWake();
        }
        if (cause == 9) {
    80002874:	00900793          	li	a5,9
    80002878:	04f48e63          	beq	s1,a5,800028d4 <trap_dispatch+0x2c0>
            asm volatile("csrc sip, t0");
            int id = plic_claim();
            plic_complete(id);
        }
    }
    8000287c:	02813083          	ld	ra,40(sp)
    80002880:	02013403          	ld	s0,32(sp)
    80002884:	01813483          	ld	s1,24(sp)
    80002888:	01013903          	ld	s2,16(sp)
    8000288c:	00813983          	ld	s3,8(sp)
    80002890:	00013a03          	ld	s4,0(sp)
    80002894:	03010113          	addi	sp,sp,48
    80002898:	00008067          	ret
            asm volatile("li t0, 0x2");
    8000289c:	00200293          	li	t0,2
            asm volatile("csrc sip, t0");
    800028a0:	1442b073          	csrc	sip,t0
            if (--KThread::timeLeft == 0) Scheduler::yield();
    800028a4:	00003717          	auipc	a4,0x3
    800028a8:	36c73703          	ld	a4,876(a4) # 80005c10 <_GLOBAL_OFFSET_TABLE_+0x38>
    800028ac:	00073783          	ld	a5,0(a4)
    800028b0:	fff78793          	addi	a5,a5,-1
    800028b4:	00f73023          	sd	a5,0(a4)
    800028b8:	00078863          	beqz	a5,800028c8 <trap_dispatch+0x2b4>
            KThread::tryWake();
    800028bc:	fffff097          	auipc	ra,0xfffff
    800028c0:	d0c080e7          	jalr	-756(ra) # 800015c8 <_ZN7KThread7tryWakeEv>
    800028c4:	fb1ff06f          	j	80002874 <trap_dispatch+0x260>
            if (--KThread::timeLeft == 0) Scheduler::yield();
    800028c8:	fffff097          	auipc	ra,0xfffff
    800028cc:	010080e7          	jalr	16(ra) # 800018d8 <_ZN9Scheduler5yieldEv>
    800028d0:	fedff06f          	j	800028bc <trap_dispatch+0x2a8>
            asm volatile("li t0, 0x200");
    800028d4:	20000293          	li	t0,512
            asm volatile("csrc sip, t0");
    800028d8:	1442b073          	csrc	sip,t0
            int id = plic_claim();
    800028dc:	00001097          	auipc	ra,0x1
    800028e0:	868080e7          	jalr	-1944(ra) # 80003144 <plic_claim>
            plic_complete(id);
    800028e4:	00001097          	auipc	ra,0x1
    800028e8:	898080e7          	jalr	-1896(ra) # 8000317c <plic_complete>
    800028ec:	f91ff06f          	j	8000287c <trap_dispatch+0x268>

00000000800028f0 <start>:
    800028f0:	ff010113          	addi	sp,sp,-16
    800028f4:	00813423          	sd	s0,8(sp)
    800028f8:	01010413          	addi	s0,sp,16
    800028fc:	300027f3          	csrr	a5,mstatus
    80002900:	ffffe737          	lui	a4,0xffffe
    80002904:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff78cf>
    80002908:	00e7f7b3          	and	a5,a5,a4
    8000290c:	00001737          	lui	a4,0x1
    80002910:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80002914:	00e7e7b3          	or	a5,a5,a4
    80002918:	30079073          	csrw	mstatus,a5
    8000291c:	00000797          	auipc	a5,0x0
    80002920:	16078793          	addi	a5,a5,352 # 80002a7c <system_main>
    80002924:	34179073          	csrw	mepc,a5
    80002928:	00000793          	li	a5,0
    8000292c:	18079073          	csrw	satp,a5
    80002930:	000107b7          	lui	a5,0x10
    80002934:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80002938:	30279073          	csrw	medeleg,a5
    8000293c:	30379073          	csrw	mideleg,a5
    80002940:	104027f3          	csrr	a5,sie
    80002944:	2227e793          	ori	a5,a5,546
    80002948:	10479073          	csrw	sie,a5
    8000294c:	fff00793          	li	a5,-1
    80002950:	00a7d793          	srli	a5,a5,0xa
    80002954:	3b079073          	csrw	pmpaddr0,a5
    80002958:	00f00793          	li	a5,15
    8000295c:	3a079073          	csrw	pmpcfg0,a5
    80002960:	f14027f3          	csrr	a5,mhartid
    80002964:	0200c737          	lui	a4,0x200c
    80002968:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    8000296c:	0007869b          	sext.w	a3,a5
    80002970:	00269713          	slli	a4,a3,0x2
    80002974:	000f4637          	lui	a2,0xf4
    80002978:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    8000297c:	00d70733          	add	a4,a4,a3
    80002980:	0037979b          	slliw	a5,a5,0x3
    80002984:	020046b7          	lui	a3,0x2004
    80002988:	00d787b3          	add	a5,a5,a3
    8000298c:	00c585b3          	add	a1,a1,a2
    80002990:	00371693          	slli	a3,a4,0x3
    80002994:	00003717          	auipc	a4,0x3
    80002998:	34c70713          	addi	a4,a4,844 # 80005ce0 <timer_scratch>
    8000299c:	00b7b023          	sd	a1,0(a5)
    800029a0:	00d70733          	add	a4,a4,a3
    800029a4:	00f73c23          	sd	a5,24(a4)
    800029a8:	02c73023          	sd	a2,32(a4)
    800029ac:	34071073          	csrw	mscratch,a4
    800029b0:	00000797          	auipc	a5,0x0
    800029b4:	6e078793          	addi	a5,a5,1760 # 80003090 <timervec>
    800029b8:	30579073          	csrw	mtvec,a5
    800029bc:	300027f3          	csrr	a5,mstatus
    800029c0:	0087e793          	ori	a5,a5,8
    800029c4:	30079073          	csrw	mstatus,a5
    800029c8:	304027f3          	csrr	a5,mie
    800029cc:	0807e793          	ori	a5,a5,128
    800029d0:	30479073          	csrw	mie,a5
    800029d4:	f14027f3          	csrr	a5,mhartid
    800029d8:	0007879b          	sext.w	a5,a5
    800029dc:	00078213          	mv	tp,a5
    800029e0:	30200073          	mret
    800029e4:	00813403          	ld	s0,8(sp)
    800029e8:	01010113          	addi	sp,sp,16
    800029ec:	00008067          	ret

00000000800029f0 <timerinit>:
    800029f0:	ff010113          	addi	sp,sp,-16
    800029f4:	00813423          	sd	s0,8(sp)
    800029f8:	01010413          	addi	s0,sp,16
    800029fc:	f14027f3          	csrr	a5,mhartid
    80002a00:	0200c737          	lui	a4,0x200c
    80002a04:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80002a08:	0007869b          	sext.w	a3,a5
    80002a0c:	00269713          	slli	a4,a3,0x2
    80002a10:	000f4637          	lui	a2,0xf4
    80002a14:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002a18:	00d70733          	add	a4,a4,a3
    80002a1c:	0037979b          	slliw	a5,a5,0x3
    80002a20:	020046b7          	lui	a3,0x2004
    80002a24:	00d787b3          	add	a5,a5,a3
    80002a28:	00c585b3          	add	a1,a1,a2
    80002a2c:	00371693          	slli	a3,a4,0x3
    80002a30:	00003717          	auipc	a4,0x3
    80002a34:	2b070713          	addi	a4,a4,688 # 80005ce0 <timer_scratch>
    80002a38:	00b7b023          	sd	a1,0(a5)
    80002a3c:	00d70733          	add	a4,a4,a3
    80002a40:	00f73c23          	sd	a5,24(a4)
    80002a44:	02c73023          	sd	a2,32(a4)
    80002a48:	34071073          	csrw	mscratch,a4
    80002a4c:	00000797          	auipc	a5,0x0
    80002a50:	64478793          	addi	a5,a5,1604 # 80003090 <timervec>
    80002a54:	30579073          	csrw	mtvec,a5
    80002a58:	300027f3          	csrr	a5,mstatus
    80002a5c:	0087e793          	ori	a5,a5,8
    80002a60:	30079073          	csrw	mstatus,a5
    80002a64:	304027f3          	csrr	a5,mie
    80002a68:	0807e793          	ori	a5,a5,128
    80002a6c:	30479073          	csrw	mie,a5
    80002a70:	00813403          	ld	s0,8(sp)
    80002a74:	01010113          	addi	sp,sp,16
    80002a78:	00008067          	ret

0000000080002a7c <system_main>:
    80002a7c:	fe010113          	addi	sp,sp,-32
    80002a80:	00813823          	sd	s0,16(sp)
    80002a84:	00913423          	sd	s1,8(sp)
    80002a88:	00113c23          	sd	ra,24(sp)
    80002a8c:	02010413          	addi	s0,sp,32
    80002a90:	00000097          	auipc	ra,0x0
    80002a94:	0c4080e7          	jalr	196(ra) # 80002b54 <cpuid>
    80002a98:	00003497          	auipc	s1,0x3
    80002a9c:	19848493          	addi	s1,s1,408 # 80005c30 <started>
    80002aa0:	02050263          	beqz	a0,80002ac4 <system_main+0x48>
    80002aa4:	0004a783          	lw	a5,0(s1)
    80002aa8:	0007879b          	sext.w	a5,a5
    80002aac:	fe078ce3          	beqz	a5,80002aa4 <system_main+0x28>
    80002ab0:	0ff0000f          	fence
    80002ab4:	00002517          	auipc	a0,0x2
    80002ab8:	66c50513          	addi	a0,a0,1644 # 80005120 <CONSOLE_STATUS+0x110>
    80002abc:	00001097          	auipc	ra,0x1
    80002ac0:	a70080e7          	jalr	-1424(ra) # 8000352c <panic>
    80002ac4:	00001097          	auipc	ra,0x1
    80002ac8:	9c4080e7          	jalr	-1596(ra) # 80003488 <consoleinit>
    80002acc:	00001097          	auipc	ra,0x1
    80002ad0:	150080e7          	jalr	336(ra) # 80003c1c <printfinit>
    80002ad4:	00002517          	auipc	a0,0x2
    80002ad8:	72c50513          	addi	a0,a0,1836 # 80005200 <CONSOLE_STATUS+0x1f0>
    80002adc:	00001097          	auipc	ra,0x1
    80002ae0:	aac080e7          	jalr	-1364(ra) # 80003588 <__printf>
    80002ae4:	00002517          	auipc	a0,0x2
    80002ae8:	60c50513          	addi	a0,a0,1548 # 800050f0 <CONSOLE_STATUS+0xe0>
    80002aec:	00001097          	auipc	ra,0x1
    80002af0:	a9c080e7          	jalr	-1380(ra) # 80003588 <__printf>
    80002af4:	00002517          	auipc	a0,0x2
    80002af8:	70c50513          	addi	a0,a0,1804 # 80005200 <CONSOLE_STATUS+0x1f0>
    80002afc:	00001097          	auipc	ra,0x1
    80002b00:	a8c080e7          	jalr	-1396(ra) # 80003588 <__printf>
    80002b04:	00001097          	auipc	ra,0x1
    80002b08:	4a4080e7          	jalr	1188(ra) # 80003fa8 <kinit>
    80002b0c:	00000097          	auipc	ra,0x0
    80002b10:	148080e7          	jalr	328(ra) # 80002c54 <trapinit>
    80002b14:	00000097          	auipc	ra,0x0
    80002b18:	16c080e7          	jalr	364(ra) # 80002c80 <trapinithart>
    80002b1c:	00000097          	auipc	ra,0x0
    80002b20:	5b4080e7          	jalr	1460(ra) # 800030d0 <plicinit>
    80002b24:	00000097          	auipc	ra,0x0
    80002b28:	5d4080e7          	jalr	1492(ra) # 800030f8 <plicinithart>
    80002b2c:	00000097          	auipc	ra,0x0
    80002b30:	078080e7          	jalr	120(ra) # 80002ba4 <userinit>
    80002b34:	0ff0000f          	fence
    80002b38:	00100793          	li	a5,1
    80002b3c:	00002517          	auipc	a0,0x2
    80002b40:	5cc50513          	addi	a0,a0,1484 # 80005108 <CONSOLE_STATUS+0xf8>
    80002b44:	00f4a023          	sw	a5,0(s1)
    80002b48:	00001097          	auipc	ra,0x1
    80002b4c:	a40080e7          	jalr	-1472(ra) # 80003588 <__printf>
    80002b50:	0000006f          	j	80002b50 <system_main+0xd4>

0000000080002b54 <cpuid>:
    80002b54:	ff010113          	addi	sp,sp,-16
    80002b58:	00813423          	sd	s0,8(sp)
    80002b5c:	01010413          	addi	s0,sp,16
    80002b60:	00020513          	mv	a0,tp
    80002b64:	00813403          	ld	s0,8(sp)
    80002b68:	0005051b          	sext.w	a0,a0
    80002b6c:	01010113          	addi	sp,sp,16
    80002b70:	00008067          	ret

0000000080002b74 <mycpu>:
    80002b74:	ff010113          	addi	sp,sp,-16
    80002b78:	00813423          	sd	s0,8(sp)
    80002b7c:	01010413          	addi	s0,sp,16
    80002b80:	00020793          	mv	a5,tp
    80002b84:	00813403          	ld	s0,8(sp)
    80002b88:	0007879b          	sext.w	a5,a5
    80002b8c:	00779793          	slli	a5,a5,0x7
    80002b90:	00004517          	auipc	a0,0x4
    80002b94:	18050513          	addi	a0,a0,384 # 80006d10 <cpus>
    80002b98:	00f50533          	add	a0,a0,a5
    80002b9c:	01010113          	addi	sp,sp,16
    80002ba0:	00008067          	ret

0000000080002ba4 <userinit>:
    80002ba4:	ff010113          	addi	sp,sp,-16
    80002ba8:	00813423          	sd	s0,8(sp)
    80002bac:	01010413          	addi	s0,sp,16
    80002bb0:	00813403          	ld	s0,8(sp)
    80002bb4:	01010113          	addi	sp,sp,16
    80002bb8:	00000317          	auipc	t1,0x0
    80002bbc:	94830067          	jr	-1720(t1) # 80002500 <main>

0000000080002bc0 <either_copyout>:
    80002bc0:	ff010113          	addi	sp,sp,-16
    80002bc4:	00813023          	sd	s0,0(sp)
    80002bc8:	00113423          	sd	ra,8(sp)
    80002bcc:	01010413          	addi	s0,sp,16
    80002bd0:	02051663          	bnez	a0,80002bfc <either_copyout+0x3c>
    80002bd4:	00058513          	mv	a0,a1
    80002bd8:	00060593          	mv	a1,a2
    80002bdc:	0006861b          	sext.w	a2,a3
    80002be0:	00002097          	auipc	ra,0x2
    80002be4:	c54080e7          	jalr	-940(ra) # 80004834 <__memmove>
    80002be8:	00813083          	ld	ra,8(sp)
    80002bec:	00013403          	ld	s0,0(sp)
    80002bf0:	00000513          	li	a0,0
    80002bf4:	01010113          	addi	sp,sp,16
    80002bf8:	00008067          	ret
    80002bfc:	00002517          	auipc	a0,0x2
    80002c00:	54c50513          	addi	a0,a0,1356 # 80005148 <CONSOLE_STATUS+0x138>
    80002c04:	00001097          	auipc	ra,0x1
    80002c08:	928080e7          	jalr	-1752(ra) # 8000352c <panic>

0000000080002c0c <either_copyin>:
    80002c0c:	ff010113          	addi	sp,sp,-16
    80002c10:	00813023          	sd	s0,0(sp)
    80002c14:	00113423          	sd	ra,8(sp)
    80002c18:	01010413          	addi	s0,sp,16
    80002c1c:	02059463          	bnez	a1,80002c44 <either_copyin+0x38>
    80002c20:	00060593          	mv	a1,a2
    80002c24:	0006861b          	sext.w	a2,a3
    80002c28:	00002097          	auipc	ra,0x2
    80002c2c:	c0c080e7          	jalr	-1012(ra) # 80004834 <__memmove>
    80002c30:	00813083          	ld	ra,8(sp)
    80002c34:	00013403          	ld	s0,0(sp)
    80002c38:	00000513          	li	a0,0
    80002c3c:	01010113          	addi	sp,sp,16
    80002c40:	00008067          	ret
    80002c44:	00002517          	auipc	a0,0x2
    80002c48:	52c50513          	addi	a0,a0,1324 # 80005170 <CONSOLE_STATUS+0x160>
    80002c4c:	00001097          	auipc	ra,0x1
    80002c50:	8e0080e7          	jalr	-1824(ra) # 8000352c <panic>

0000000080002c54 <trapinit>:
    80002c54:	ff010113          	addi	sp,sp,-16
    80002c58:	00813423          	sd	s0,8(sp)
    80002c5c:	01010413          	addi	s0,sp,16
    80002c60:	00813403          	ld	s0,8(sp)
    80002c64:	00002597          	auipc	a1,0x2
    80002c68:	53458593          	addi	a1,a1,1332 # 80005198 <CONSOLE_STATUS+0x188>
    80002c6c:	00004517          	auipc	a0,0x4
    80002c70:	12450513          	addi	a0,a0,292 # 80006d90 <tickslock>
    80002c74:	01010113          	addi	sp,sp,16
    80002c78:	00001317          	auipc	t1,0x1
    80002c7c:	5c030067          	jr	1472(t1) # 80004238 <initlock>

0000000080002c80 <trapinithart>:
    80002c80:	ff010113          	addi	sp,sp,-16
    80002c84:	00813423          	sd	s0,8(sp)
    80002c88:	01010413          	addi	s0,sp,16
    80002c8c:	00000797          	auipc	a5,0x0
    80002c90:	2f478793          	addi	a5,a5,756 # 80002f80 <kernelvec>
    80002c94:	10579073          	csrw	stvec,a5
    80002c98:	00813403          	ld	s0,8(sp)
    80002c9c:	01010113          	addi	sp,sp,16
    80002ca0:	00008067          	ret

0000000080002ca4 <usertrap>:
    80002ca4:	ff010113          	addi	sp,sp,-16
    80002ca8:	00813423          	sd	s0,8(sp)
    80002cac:	01010413          	addi	s0,sp,16
    80002cb0:	00813403          	ld	s0,8(sp)
    80002cb4:	01010113          	addi	sp,sp,16
    80002cb8:	00008067          	ret

0000000080002cbc <usertrapret>:
    80002cbc:	ff010113          	addi	sp,sp,-16
    80002cc0:	00813423          	sd	s0,8(sp)
    80002cc4:	01010413          	addi	s0,sp,16
    80002cc8:	00813403          	ld	s0,8(sp)
    80002ccc:	01010113          	addi	sp,sp,16
    80002cd0:	00008067          	ret

0000000080002cd4 <kerneltrap>:
    80002cd4:	fe010113          	addi	sp,sp,-32
    80002cd8:	00813823          	sd	s0,16(sp)
    80002cdc:	00113c23          	sd	ra,24(sp)
    80002ce0:	00913423          	sd	s1,8(sp)
    80002ce4:	02010413          	addi	s0,sp,32
    80002ce8:	142025f3          	csrr	a1,scause
    80002cec:	100027f3          	csrr	a5,sstatus
    80002cf0:	0027f793          	andi	a5,a5,2
    80002cf4:	10079c63          	bnez	a5,80002e0c <kerneltrap+0x138>
    80002cf8:	142027f3          	csrr	a5,scause
    80002cfc:	0207ce63          	bltz	a5,80002d38 <kerneltrap+0x64>
    80002d00:	00002517          	auipc	a0,0x2
    80002d04:	4e050513          	addi	a0,a0,1248 # 800051e0 <CONSOLE_STATUS+0x1d0>
    80002d08:	00001097          	auipc	ra,0x1
    80002d0c:	880080e7          	jalr	-1920(ra) # 80003588 <__printf>
    80002d10:	141025f3          	csrr	a1,sepc
    80002d14:	14302673          	csrr	a2,stval
    80002d18:	00002517          	auipc	a0,0x2
    80002d1c:	4d850513          	addi	a0,a0,1240 # 800051f0 <CONSOLE_STATUS+0x1e0>
    80002d20:	00001097          	auipc	ra,0x1
    80002d24:	868080e7          	jalr	-1944(ra) # 80003588 <__printf>
    80002d28:	00002517          	auipc	a0,0x2
    80002d2c:	4e050513          	addi	a0,a0,1248 # 80005208 <CONSOLE_STATUS+0x1f8>
    80002d30:	00000097          	auipc	ra,0x0
    80002d34:	7fc080e7          	jalr	2044(ra) # 8000352c <panic>
    80002d38:	0ff7f713          	andi	a4,a5,255
    80002d3c:	00900693          	li	a3,9
    80002d40:	04d70063          	beq	a4,a3,80002d80 <kerneltrap+0xac>
    80002d44:	fff00713          	li	a4,-1
    80002d48:	03f71713          	slli	a4,a4,0x3f
    80002d4c:	00170713          	addi	a4,a4,1
    80002d50:	fae798e3          	bne	a5,a4,80002d00 <kerneltrap+0x2c>
    80002d54:	00000097          	auipc	ra,0x0
    80002d58:	e00080e7          	jalr	-512(ra) # 80002b54 <cpuid>
    80002d5c:	06050663          	beqz	a0,80002dc8 <kerneltrap+0xf4>
    80002d60:	144027f3          	csrr	a5,sip
    80002d64:	ffd7f793          	andi	a5,a5,-3
    80002d68:	14479073          	csrw	sip,a5
    80002d6c:	01813083          	ld	ra,24(sp)
    80002d70:	01013403          	ld	s0,16(sp)
    80002d74:	00813483          	ld	s1,8(sp)
    80002d78:	02010113          	addi	sp,sp,32
    80002d7c:	00008067          	ret
    80002d80:	00000097          	auipc	ra,0x0
    80002d84:	3c4080e7          	jalr	964(ra) # 80003144 <plic_claim>
    80002d88:	00a00793          	li	a5,10
    80002d8c:	00050493          	mv	s1,a0
    80002d90:	06f50863          	beq	a0,a5,80002e00 <kerneltrap+0x12c>
    80002d94:	fc050ce3          	beqz	a0,80002d6c <kerneltrap+0x98>
    80002d98:	00050593          	mv	a1,a0
    80002d9c:	00002517          	auipc	a0,0x2
    80002da0:	42450513          	addi	a0,a0,1060 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80002da4:	00000097          	auipc	ra,0x0
    80002da8:	7e4080e7          	jalr	2020(ra) # 80003588 <__printf>
    80002dac:	01013403          	ld	s0,16(sp)
    80002db0:	01813083          	ld	ra,24(sp)
    80002db4:	00048513          	mv	a0,s1
    80002db8:	00813483          	ld	s1,8(sp)
    80002dbc:	02010113          	addi	sp,sp,32
    80002dc0:	00000317          	auipc	t1,0x0
    80002dc4:	3bc30067          	jr	956(t1) # 8000317c <plic_complete>
    80002dc8:	00004517          	auipc	a0,0x4
    80002dcc:	fc850513          	addi	a0,a0,-56 # 80006d90 <tickslock>
    80002dd0:	00001097          	auipc	ra,0x1
    80002dd4:	48c080e7          	jalr	1164(ra) # 8000425c <acquire>
    80002dd8:	00003717          	auipc	a4,0x3
    80002ddc:	e5c70713          	addi	a4,a4,-420 # 80005c34 <ticks>
    80002de0:	00072783          	lw	a5,0(a4)
    80002de4:	00004517          	auipc	a0,0x4
    80002de8:	fac50513          	addi	a0,a0,-84 # 80006d90 <tickslock>
    80002dec:	0017879b          	addiw	a5,a5,1
    80002df0:	00f72023          	sw	a5,0(a4)
    80002df4:	00001097          	auipc	ra,0x1
    80002df8:	534080e7          	jalr	1332(ra) # 80004328 <release>
    80002dfc:	f65ff06f          	j	80002d60 <kerneltrap+0x8c>
    80002e00:	00001097          	auipc	ra,0x1
    80002e04:	090080e7          	jalr	144(ra) # 80003e90 <uartintr>
    80002e08:	fa5ff06f          	j	80002dac <kerneltrap+0xd8>
    80002e0c:	00002517          	auipc	a0,0x2
    80002e10:	39450513          	addi	a0,a0,916 # 800051a0 <CONSOLE_STATUS+0x190>
    80002e14:	00000097          	auipc	ra,0x0
    80002e18:	718080e7          	jalr	1816(ra) # 8000352c <panic>

0000000080002e1c <clockintr>:
    80002e1c:	fe010113          	addi	sp,sp,-32
    80002e20:	00813823          	sd	s0,16(sp)
    80002e24:	00913423          	sd	s1,8(sp)
    80002e28:	00113c23          	sd	ra,24(sp)
    80002e2c:	02010413          	addi	s0,sp,32
    80002e30:	00004497          	auipc	s1,0x4
    80002e34:	f6048493          	addi	s1,s1,-160 # 80006d90 <tickslock>
    80002e38:	00048513          	mv	a0,s1
    80002e3c:	00001097          	auipc	ra,0x1
    80002e40:	420080e7          	jalr	1056(ra) # 8000425c <acquire>
    80002e44:	00003717          	auipc	a4,0x3
    80002e48:	df070713          	addi	a4,a4,-528 # 80005c34 <ticks>
    80002e4c:	00072783          	lw	a5,0(a4)
    80002e50:	01013403          	ld	s0,16(sp)
    80002e54:	01813083          	ld	ra,24(sp)
    80002e58:	00048513          	mv	a0,s1
    80002e5c:	0017879b          	addiw	a5,a5,1
    80002e60:	00813483          	ld	s1,8(sp)
    80002e64:	00f72023          	sw	a5,0(a4)
    80002e68:	02010113          	addi	sp,sp,32
    80002e6c:	00001317          	auipc	t1,0x1
    80002e70:	4bc30067          	jr	1212(t1) # 80004328 <release>

0000000080002e74 <devintr>:
    80002e74:	142027f3          	csrr	a5,scause
    80002e78:	00000513          	li	a0,0
    80002e7c:	0007c463          	bltz	a5,80002e84 <devintr+0x10>
    80002e80:	00008067          	ret
    80002e84:	fe010113          	addi	sp,sp,-32
    80002e88:	00813823          	sd	s0,16(sp)
    80002e8c:	00113c23          	sd	ra,24(sp)
    80002e90:	00913423          	sd	s1,8(sp)
    80002e94:	02010413          	addi	s0,sp,32
    80002e98:	0ff7f713          	andi	a4,a5,255
    80002e9c:	00900693          	li	a3,9
    80002ea0:	04d70c63          	beq	a4,a3,80002ef8 <devintr+0x84>
    80002ea4:	fff00713          	li	a4,-1
    80002ea8:	03f71713          	slli	a4,a4,0x3f
    80002eac:	00170713          	addi	a4,a4,1
    80002eb0:	00e78c63          	beq	a5,a4,80002ec8 <devintr+0x54>
    80002eb4:	01813083          	ld	ra,24(sp)
    80002eb8:	01013403          	ld	s0,16(sp)
    80002ebc:	00813483          	ld	s1,8(sp)
    80002ec0:	02010113          	addi	sp,sp,32
    80002ec4:	00008067          	ret
    80002ec8:	00000097          	auipc	ra,0x0
    80002ecc:	c8c080e7          	jalr	-884(ra) # 80002b54 <cpuid>
    80002ed0:	06050663          	beqz	a0,80002f3c <devintr+0xc8>
    80002ed4:	144027f3          	csrr	a5,sip
    80002ed8:	ffd7f793          	andi	a5,a5,-3
    80002edc:	14479073          	csrw	sip,a5
    80002ee0:	01813083          	ld	ra,24(sp)
    80002ee4:	01013403          	ld	s0,16(sp)
    80002ee8:	00813483          	ld	s1,8(sp)
    80002eec:	00200513          	li	a0,2
    80002ef0:	02010113          	addi	sp,sp,32
    80002ef4:	00008067          	ret
    80002ef8:	00000097          	auipc	ra,0x0
    80002efc:	24c080e7          	jalr	588(ra) # 80003144 <plic_claim>
    80002f00:	00a00793          	li	a5,10
    80002f04:	00050493          	mv	s1,a0
    80002f08:	06f50663          	beq	a0,a5,80002f74 <devintr+0x100>
    80002f0c:	00100513          	li	a0,1
    80002f10:	fa0482e3          	beqz	s1,80002eb4 <devintr+0x40>
    80002f14:	00048593          	mv	a1,s1
    80002f18:	00002517          	auipc	a0,0x2
    80002f1c:	2a850513          	addi	a0,a0,680 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80002f20:	00000097          	auipc	ra,0x0
    80002f24:	668080e7          	jalr	1640(ra) # 80003588 <__printf>
    80002f28:	00048513          	mv	a0,s1
    80002f2c:	00000097          	auipc	ra,0x0
    80002f30:	250080e7          	jalr	592(ra) # 8000317c <plic_complete>
    80002f34:	00100513          	li	a0,1
    80002f38:	f7dff06f          	j	80002eb4 <devintr+0x40>
    80002f3c:	00004517          	auipc	a0,0x4
    80002f40:	e5450513          	addi	a0,a0,-428 # 80006d90 <tickslock>
    80002f44:	00001097          	auipc	ra,0x1
    80002f48:	318080e7          	jalr	792(ra) # 8000425c <acquire>
    80002f4c:	00003717          	auipc	a4,0x3
    80002f50:	ce870713          	addi	a4,a4,-792 # 80005c34 <ticks>
    80002f54:	00072783          	lw	a5,0(a4)
    80002f58:	00004517          	auipc	a0,0x4
    80002f5c:	e3850513          	addi	a0,a0,-456 # 80006d90 <tickslock>
    80002f60:	0017879b          	addiw	a5,a5,1
    80002f64:	00f72023          	sw	a5,0(a4)
    80002f68:	00001097          	auipc	ra,0x1
    80002f6c:	3c0080e7          	jalr	960(ra) # 80004328 <release>
    80002f70:	f65ff06f          	j	80002ed4 <devintr+0x60>
    80002f74:	00001097          	auipc	ra,0x1
    80002f78:	f1c080e7          	jalr	-228(ra) # 80003e90 <uartintr>
    80002f7c:	fadff06f          	j	80002f28 <devintr+0xb4>

0000000080002f80 <kernelvec>:
    80002f80:	f0010113          	addi	sp,sp,-256
    80002f84:	00113023          	sd	ra,0(sp)
    80002f88:	00213423          	sd	sp,8(sp)
    80002f8c:	00313823          	sd	gp,16(sp)
    80002f90:	00413c23          	sd	tp,24(sp)
    80002f94:	02513023          	sd	t0,32(sp)
    80002f98:	02613423          	sd	t1,40(sp)
    80002f9c:	02713823          	sd	t2,48(sp)
    80002fa0:	02813c23          	sd	s0,56(sp)
    80002fa4:	04913023          	sd	s1,64(sp)
    80002fa8:	04a13423          	sd	a0,72(sp)
    80002fac:	04b13823          	sd	a1,80(sp)
    80002fb0:	04c13c23          	sd	a2,88(sp)
    80002fb4:	06d13023          	sd	a3,96(sp)
    80002fb8:	06e13423          	sd	a4,104(sp)
    80002fbc:	06f13823          	sd	a5,112(sp)
    80002fc0:	07013c23          	sd	a6,120(sp)
    80002fc4:	09113023          	sd	a7,128(sp)
    80002fc8:	09213423          	sd	s2,136(sp)
    80002fcc:	09313823          	sd	s3,144(sp)
    80002fd0:	09413c23          	sd	s4,152(sp)
    80002fd4:	0b513023          	sd	s5,160(sp)
    80002fd8:	0b613423          	sd	s6,168(sp)
    80002fdc:	0b713823          	sd	s7,176(sp)
    80002fe0:	0b813c23          	sd	s8,184(sp)
    80002fe4:	0d913023          	sd	s9,192(sp)
    80002fe8:	0da13423          	sd	s10,200(sp)
    80002fec:	0db13823          	sd	s11,208(sp)
    80002ff0:	0dc13c23          	sd	t3,216(sp)
    80002ff4:	0fd13023          	sd	t4,224(sp)
    80002ff8:	0fe13423          	sd	t5,232(sp)
    80002ffc:	0ff13823          	sd	t6,240(sp)
    80003000:	cd5ff0ef          	jal	ra,80002cd4 <kerneltrap>
    80003004:	00013083          	ld	ra,0(sp)
    80003008:	00813103          	ld	sp,8(sp)
    8000300c:	01013183          	ld	gp,16(sp)
    80003010:	02013283          	ld	t0,32(sp)
    80003014:	02813303          	ld	t1,40(sp)
    80003018:	03013383          	ld	t2,48(sp)
    8000301c:	03813403          	ld	s0,56(sp)
    80003020:	04013483          	ld	s1,64(sp)
    80003024:	04813503          	ld	a0,72(sp)
    80003028:	05013583          	ld	a1,80(sp)
    8000302c:	05813603          	ld	a2,88(sp)
    80003030:	06013683          	ld	a3,96(sp)
    80003034:	06813703          	ld	a4,104(sp)
    80003038:	07013783          	ld	a5,112(sp)
    8000303c:	07813803          	ld	a6,120(sp)
    80003040:	08013883          	ld	a7,128(sp)
    80003044:	08813903          	ld	s2,136(sp)
    80003048:	09013983          	ld	s3,144(sp)
    8000304c:	09813a03          	ld	s4,152(sp)
    80003050:	0a013a83          	ld	s5,160(sp)
    80003054:	0a813b03          	ld	s6,168(sp)
    80003058:	0b013b83          	ld	s7,176(sp)
    8000305c:	0b813c03          	ld	s8,184(sp)
    80003060:	0c013c83          	ld	s9,192(sp)
    80003064:	0c813d03          	ld	s10,200(sp)
    80003068:	0d013d83          	ld	s11,208(sp)
    8000306c:	0d813e03          	ld	t3,216(sp)
    80003070:	0e013e83          	ld	t4,224(sp)
    80003074:	0e813f03          	ld	t5,232(sp)
    80003078:	0f013f83          	ld	t6,240(sp)
    8000307c:	10010113          	addi	sp,sp,256
    80003080:	10200073          	sret
    80003084:	00000013          	nop
    80003088:	00000013          	nop
    8000308c:	00000013          	nop

0000000080003090 <timervec>:
    80003090:	34051573          	csrrw	a0,mscratch,a0
    80003094:	00b53023          	sd	a1,0(a0)
    80003098:	00c53423          	sd	a2,8(a0)
    8000309c:	00d53823          	sd	a3,16(a0)
    800030a0:	01853583          	ld	a1,24(a0)
    800030a4:	02053603          	ld	a2,32(a0)
    800030a8:	0005b683          	ld	a3,0(a1)
    800030ac:	00c686b3          	add	a3,a3,a2
    800030b0:	00d5b023          	sd	a3,0(a1)
    800030b4:	00200593          	li	a1,2
    800030b8:	14459073          	csrw	sip,a1
    800030bc:	01053683          	ld	a3,16(a0)
    800030c0:	00853603          	ld	a2,8(a0)
    800030c4:	00053583          	ld	a1,0(a0)
    800030c8:	34051573          	csrrw	a0,mscratch,a0
    800030cc:	30200073          	mret

00000000800030d0 <plicinit>:
    800030d0:	ff010113          	addi	sp,sp,-16
    800030d4:	00813423          	sd	s0,8(sp)
    800030d8:	01010413          	addi	s0,sp,16
    800030dc:	00813403          	ld	s0,8(sp)
    800030e0:	0c0007b7          	lui	a5,0xc000
    800030e4:	00100713          	li	a4,1
    800030e8:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    800030ec:	00e7a223          	sw	a4,4(a5)
    800030f0:	01010113          	addi	sp,sp,16
    800030f4:	00008067          	ret

00000000800030f8 <plicinithart>:
    800030f8:	ff010113          	addi	sp,sp,-16
    800030fc:	00813023          	sd	s0,0(sp)
    80003100:	00113423          	sd	ra,8(sp)
    80003104:	01010413          	addi	s0,sp,16
    80003108:	00000097          	auipc	ra,0x0
    8000310c:	a4c080e7          	jalr	-1460(ra) # 80002b54 <cpuid>
    80003110:	0085171b          	slliw	a4,a0,0x8
    80003114:	0c0027b7          	lui	a5,0xc002
    80003118:	00e787b3          	add	a5,a5,a4
    8000311c:	40200713          	li	a4,1026
    80003120:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80003124:	00813083          	ld	ra,8(sp)
    80003128:	00013403          	ld	s0,0(sp)
    8000312c:	00d5151b          	slliw	a0,a0,0xd
    80003130:	0c2017b7          	lui	a5,0xc201
    80003134:	00a78533          	add	a0,a5,a0
    80003138:	00052023          	sw	zero,0(a0)
    8000313c:	01010113          	addi	sp,sp,16
    80003140:	00008067          	ret

0000000080003144 <plic_claim>:
    80003144:	ff010113          	addi	sp,sp,-16
    80003148:	00813023          	sd	s0,0(sp)
    8000314c:	00113423          	sd	ra,8(sp)
    80003150:	01010413          	addi	s0,sp,16
    80003154:	00000097          	auipc	ra,0x0
    80003158:	a00080e7          	jalr	-1536(ra) # 80002b54 <cpuid>
    8000315c:	00813083          	ld	ra,8(sp)
    80003160:	00013403          	ld	s0,0(sp)
    80003164:	00d5151b          	slliw	a0,a0,0xd
    80003168:	0c2017b7          	lui	a5,0xc201
    8000316c:	00a78533          	add	a0,a5,a0
    80003170:	00452503          	lw	a0,4(a0)
    80003174:	01010113          	addi	sp,sp,16
    80003178:	00008067          	ret

000000008000317c <plic_complete>:
    8000317c:	fe010113          	addi	sp,sp,-32
    80003180:	00813823          	sd	s0,16(sp)
    80003184:	00913423          	sd	s1,8(sp)
    80003188:	00113c23          	sd	ra,24(sp)
    8000318c:	02010413          	addi	s0,sp,32
    80003190:	00050493          	mv	s1,a0
    80003194:	00000097          	auipc	ra,0x0
    80003198:	9c0080e7          	jalr	-1600(ra) # 80002b54 <cpuid>
    8000319c:	01813083          	ld	ra,24(sp)
    800031a0:	01013403          	ld	s0,16(sp)
    800031a4:	00d5179b          	slliw	a5,a0,0xd
    800031a8:	0c201737          	lui	a4,0xc201
    800031ac:	00f707b3          	add	a5,a4,a5
    800031b0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    800031b4:	00813483          	ld	s1,8(sp)
    800031b8:	02010113          	addi	sp,sp,32
    800031bc:	00008067          	ret

00000000800031c0 <consolewrite>:
    800031c0:	fb010113          	addi	sp,sp,-80
    800031c4:	04813023          	sd	s0,64(sp)
    800031c8:	04113423          	sd	ra,72(sp)
    800031cc:	02913c23          	sd	s1,56(sp)
    800031d0:	03213823          	sd	s2,48(sp)
    800031d4:	03313423          	sd	s3,40(sp)
    800031d8:	03413023          	sd	s4,32(sp)
    800031dc:	01513c23          	sd	s5,24(sp)
    800031e0:	05010413          	addi	s0,sp,80
    800031e4:	06c05c63          	blez	a2,8000325c <consolewrite+0x9c>
    800031e8:	00060993          	mv	s3,a2
    800031ec:	00050a13          	mv	s4,a0
    800031f0:	00058493          	mv	s1,a1
    800031f4:	00000913          	li	s2,0
    800031f8:	fff00a93          	li	s5,-1
    800031fc:	01c0006f          	j	80003218 <consolewrite+0x58>
    80003200:	fbf44503          	lbu	a0,-65(s0)
    80003204:	0019091b          	addiw	s2,s2,1
    80003208:	00148493          	addi	s1,s1,1
    8000320c:	00001097          	auipc	ra,0x1
    80003210:	a9c080e7          	jalr	-1380(ra) # 80003ca8 <uartputc>
    80003214:	03298063          	beq	s3,s2,80003234 <consolewrite+0x74>
    80003218:	00048613          	mv	a2,s1
    8000321c:	00100693          	li	a3,1
    80003220:	000a0593          	mv	a1,s4
    80003224:	fbf40513          	addi	a0,s0,-65
    80003228:	00000097          	auipc	ra,0x0
    8000322c:	9e4080e7          	jalr	-1564(ra) # 80002c0c <either_copyin>
    80003230:	fd5518e3          	bne	a0,s5,80003200 <consolewrite+0x40>
    80003234:	04813083          	ld	ra,72(sp)
    80003238:	04013403          	ld	s0,64(sp)
    8000323c:	03813483          	ld	s1,56(sp)
    80003240:	02813983          	ld	s3,40(sp)
    80003244:	02013a03          	ld	s4,32(sp)
    80003248:	01813a83          	ld	s5,24(sp)
    8000324c:	00090513          	mv	a0,s2
    80003250:	03013903          	ld	s2,48(sp)
    80003254:	05010113          	addi	sp,sp,80
    80003258:	00008067          	ret
    8000325c:	00000913          	li	s2,0
    80003260:	fd5ff06f          	j	80003234 <consolewrite+0x74>

0000000080003264 <consoleread>:
    80003264:	f9010113          	addi	sp,sp,-112
    80003268:	06813023          	sd	s0,96(sp)
    8000326c:	04913c23          	sd	s1,88(sp)
    80003270:	05213823          	sd	s2,80(sp)
    80003274:	05313423          	sd	s3,72(sp)
    80003278:	05413023          	sd	s4,64(sp)
    8000327c:	03513c23          	sd	s5,56(sp)
    80003280:	03613823          	sd	s6,48(sp)
    80003284:	03713423          	sd	s7,40(sp)
    80003288:	03813023          	sd	s8,32(sp)
    8000328c:	06113423          	sd	ra,104(sp)
    80003290:	01913c23          	sd	s9,24(sp)
    80003294:	07010413          	addi	s0,sp,112
    80003298:	00060b93          	mv	s7,a2
    8000329c:	00050913          	mv	s2,a0
    800032a0:	00058c13          	mv	s8,a1
    800032a4:	00060b1b          	sext.w	s6,a2
    800032a8:	00004497          	auipc	s1,0x4
    800032ac:	b0048493          	addi	s1,s1,-1280 # 80006da8 <cons>
    800032b0:	00400993          	li	s3,4
    800032b4:	fff00a13          	li	s4,-1
    800032b8:	00a00a93          	li	s5,10
    800032bc:	05705e63          	blez	s7,80003318 <consoleread+0xb4>
    800032c0:	09c4a703          	lw	a4,156(s1)
    800032c4:	0984a783          	lw	a5,152(s1)
    800032c8:	0007071b          	sext.w	a4,a4
    800032cc:	08e78463          	beq	a5,a4,80003354 <consoleread+0xf0>
    800032d0:	07f7f713          	andi	a4,a5,127
    800032d4:	00e48733          	add	a4,s1,a4
    800032d8:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    800032dc:	0017869b          	addiw	a3,a5,1
    800032e0:	08d4ac23          	sw	a3,152(s1)
    800032e4:	00070c9b          	sext.w	s9,a4
    800032e8:	0b370663          	beq	a4,s3,80003394 <consoleread+0x130>
    800032ec:	00100693          	li	a3,1
    800032f0:	f9f40613          	addi	a2,s0,-97
    800032f4:	000c0593          	mv	a1,s8
    800032f8:	00090513          	mv	a0,s2
    800032fc:	f8e40fa3          	sb	a4,-97(s0)
    80003300:	00000097          	auipc	ra,0x0
    80003304:	8c0080e7          	jalr	-1856(ra) # 80002bc0 <either_copyout>
    80003308:	01450863          	beq	a0,s4,80003318 <consoleread+0xb4>
    8000330c:	001c0c13          	addi	s8,s8,1
    80003310:	fffb8b9b          	addiw	s7,s7,-1
    80003314:	fb5c94e3          	bne	s9,s5,800032bc <consoleread+0x58>
    80003318:	000b851b          	sext.w	a0,s7
    8000331c:	06813083          	ld	ra,104(sp)
    80003320:	06013403          	ld	s0,96(sp)
    80003324:	05813483          	ld	s1,88(sp)
    80003328:	05013903          	ld	s2,80(sp)
    8000332c:	04813983          	ld	s3,72(sp)
    80003330:	04013a03          	ld	s4,64(sp)
    80003334:	03813a83          	ld	s5,56(sp)
    80003338:	02813b83          	ld	s7,40(sp)
    8000333c:	02013c03          	ld	s8,32(sp)
    80003340:	01813c83          	ld	s9,24(sp)
    80003344:	40ab053b          	subw	a0,s6,a0
    80003348:	03013b03          	ld	s6,48(sp)
    8000334c:	07010113          	addi	sp,sp,112
    80003350:	00008067          	ret
    80003354:	00001097          	auipc	ra,0x1
    80003358:	1d8080e7          	jalr	472(ra) # 8000452c <push_on>
    8000335c:	0984a703          	lw	a4,152(s1)
    80003360:	09c4a783          	lw	a5,156(s1)
    80003364:	0007879b          	sext.w	a5,a5
    80003368:	fef70ce3          	beq	a4,a5,80003360 <consoleread+0xfc>
    8000336c:	00001097          	auipc	ra,0x1
    80003370:	234080e7          	jalr	564(ra) # 800045a0 <pop_on>
    80003374:	0984a783          	lw	a5,152(s1)
    80003378:	07f7f713          	andi	a4,a5,127
    8000337c:	00e48733          	add	a4,s1,a4
    80003380:	01874703          	lbu	a4,24(a4)
    80003384:	0017869b          	addiw	a3,a5,1
    80003388:	08d4ac23          	sw	a3,152(s1)
    8000338c:	00070c9b          	sext.w	s9,a4
    80003390:	f5371ee3          	bne	a4,s3,800032ec <consoleread+0x88>
    80003394:	000b851b          	sext.w	a0,s7
    80003398:	f96bf2e3          	bgeu	s7,s6,8000331c <consoleread+0xb8>
    8000339c:	08f4ac23          	sw	a5,152(s1)
    800033a0:	f7dff06f          	j	8000331c <consoleread+0xb8>

00000000800033a4 <consputc>:
    800033a4:	10000793          	li	a5,256
    800033a8:	00f50663          	beq	a0,a5,800033b4 <consputc+0x10>
    800033ac:	00001317          	auipc	t1,0x1
    800033b0:	9f430067          	jr	-1548(t1) # 80003da0 <uartputc_sync>
    800033b4:	ff010113          	addi	sp,sp,-16
    800033b8:	00113423          	sd	ra,8(sp)
    800033bc:	00813023          	sd	s0,0(sp)
    800033c0:	01010413          	addi	s0,sp,16
    800033c4:	00800513          	li	a0,8
    800033c8:	00001097          	auipc	ra,0x1
    800033cc:	9d8080e7          	jalr	-1576(ra) # 80003da0 <uartputc_sync>
    800033d0:	02000513          	li	a0,32
    800033d4:	00001097          	auipc	ra,0x1
    800033d8:	9cc080e7          	jalr	-1588(ra) # 80003da0 <uartputc_sync>
    800033dc:	00013403          	ld	s0,0(sp)
    800033e0:	00813083          	ld	ra,8(sp)
    800033e4:	00800513          	li	a0,8
    800033e8:	01010113          	addi	sp,sp,16
    800033ec:	00001317          	auipc	t1,0x1
    800033f0:	9b430067          	jr	-1612(t1) # 80003da0 <uartputc_sync>

00000000800033f4 <consoleintr>:
    800033f4:	fe010113          	addi	sp,sp,-32
    800033f8:	00813823          	sd	s0,16(sp)
    800033fc:	00913423          	sd	s1,8(sp)
    80003400:	01213023          	sd	s2,0(sp)
    80003404:	00113c23          	sd	ra,24(sp)
    80003408:	02010413          	addi	s0,sp,32
    8000340c:	00004917          	auipc	s2,0x4
    80003410:	99c90913          	addi	s2,s2,-1636 # 80006da8 <cons>
    80003414:	00050493          	mv	s1,a0
    80003418:	00090513          	mv	a0,s2
    8000341c:	00001097          	auipc	ra,0x1
    80003420:	e40080e7          	jalr	-448(ra) # 8000425c <acquire>
    80003424:	02048c63          	beqz	s1,8000345c <consoleintr+0x68>
    80003428:	0a092783          	lw	a5,160(s2)
    8000342c:	09892703          	lw	a4,152(s2)
    80003430:	07f00693          	li	a3,127
    80003434:	40e7873b          	subw	a4,a5,a4
    80003438:	02e6e263          	bltu	a3,a4,8000345c <consoleintr+0x68>
    8000343c:	00d00713          	li	a4,13
    80003440:	04e48063          	beq	s1,a4,80003480 <consoleintr+0x8c>
    80003444:	07f7f713          	andi	a4,a5,127
    80003448:	00e90733          	add	a4,s2,a4
    8000344c:	0017879b          	addiw	a5,a5,1
    80003450:	0af92023          	sw	a5,160(s2)
    80003454:	00970c23          	sb	s1,24(a4)
    80003458:	08f92e23          	sw	a5,156(s2)
    8000345c:	01013403          	ld	s0,16(sp)
    80003460:	01813083          	ld	ra,24(sp)
    80003464:	00813483          	ld	s1,8(sp)
    80003468:	00013903          	ld	s2,0(sp)
    8000346c:	00004517          	auipc	a0,0x4
    80003470:	93c50513          	addi	a0,a0,-1732 # 80006da8 <cons>
    80003474:	02010113          	addi	sp,sp,32
    80003478:	00001317          	auipc	t1,0x1
    8000347c:	eb030067          	jr	-336(t1) # 80004328 <release>
    80003480:	00a00493          	li	s1,10
    80003484:	fc1ff06f          	j	80003444 <consoleintr+0x50>

0000000080003488 <consoleinit>:
    80003488:	fe010113          	addi	sp,sp,-32
    8000348c:	00113c23          	sd	ra,24(sp)
    80003490:	00813823          	sd	s0,16(sp)
    80003494:	00913423          	sd	s1,8(sp)
    80003498:	02010413          	addi	s0,sp,32
    8000349c:	00004497          	auipc	s1,0x4
    800034a0:	90c48493          	addi	s1,s1,-1780 # 80006da8 <cons>
    800034a4:	00048513          	mv	a0,s1
    800034a8:	00002597          	auipc	a1,0x2
    800034ac:	d7058593          	addi	a1,a1,-656 # 80005218 <CONSOLE_STATUS+0x208>
    800034b0:	00001097          	auipc	ra,0x1
    800034b4:	d88080e7          	jalr	-632(ra) # 80004238 <initlock>
    800034b8:	00000097          	auipc	ra,0x0
    800034bc:	7ac080e7          	jalr	1964(ra) # 80003c64 <uartinit>
    800034c0:	01813083          	ld	ra,24(sp)
    800034c4:	01013403          	ld	s0,16(sp)
    800034c8:	00000797          	auipc	a5,0x0
    800034cc:	d9c78793          	addi	a5,a5,-612 # 80003264 <consoleread>
    800034d0:	0af4bc23          	sd	a5,184(s1)
    800034d4:	00000797          	auipc	a5,0x0
    800034d8:	cec78793          	addi	a5,a5,-788 # 800031c0 <consolewrite>
    800034dc:	0cf4b023          	sd	a5,192(s1)
    800034e0:	00813483          	ld	s1,8(sp)
    800034e4:	02010113          	addi	sp,sp,32
    800034e8:	00008067          	ret

00000000800034ec <console_read>:
    800034ec:	ff010113          	addi	sp,sp,-16
    800034f0:	00813423          	sd	s0,8(sp)
    800034f4:	01010413          	addi	s0,sp,16
    800034f8:	00813403          	ld	s0,8(sp)
    800034fc:	00004317          	auipc	t1,0x4
    80003500:	96433303          	ld	t1,-1692(t1) # 80006e60 <devsw+0x10>
    80003504:	01010113          	addi	sp,sp,16
    80003508:	00030067          	jr	t1

000000008000350c <console_write>:
    8000350c:	ff010113          	addi	sp,sp,-16
    80003510:	00813423          	sd	s0,8(sp)
    80003514:	01010413          	addi	s0,sp,16
    80003518:	00813403          	ld	s0,8(sp)
    8000351c:	00004317          	auipc	t1,0x4
    80003520:	94c33303          	ld	t1,-1716(t1) # 80006e68 <devsw+0x18>
    80003524:	01010113          	addi	sp,sp,16
    80003528:	00030067          	jr	t1

000000008000352c <panic>:
    8000352c:	fe010113          	addi	sp,sp,-32
    80003530:	00113c23          	sd	ra,24(sp)
    80003534:	00813823          	sd	s0,16(sp)
    80003538:	00913423          	sd	s1,8(sp)
    8000353c:	02010413          	addi	s0,sp,32
    80003540:	00050493          	mv	s1,a0
    80003544:	00002517          	auipc	a0,0x2
    80003548:	cdc50513          	addi	a0,a0,-804 # 80005220 <CONSOLE_STATUS+0x210>
    8000354c:	00004797          	auipc	a5,0x4
    80003550:	9a07ae23          	sw	zero,-1604(a5) # 80006f08 <pr+0x18>
    80003554:	00000097          	auipc	ra,0x0
    80003558:	034080e7          	jalr	52(ra) # 80003588 <__printf>
    8000355c:	00048513          	mv	a0,s1
    80003560:	00000097          	auipc	ra,0x0
    80003564:	028080e7          	jalr	40(ra) # 80003588 <__printf>
    80003568:	00002517          	auipc	a0,0x2
    8000356c:	c9850513          	addi	a0,a0,-872 # 80005200 <CONSOLE_STATUS+0x1f0>
    80003570:	00000097          	auipc	ra,0x0
    80003574:	018080e7          	jalr	24(ra) # 80003588 <__printf>
    80003578:	00100793          	li	a5,1
    8000357c:	00002717          	auipc	a4,0x2
    80003580:	6af72e23          	sw	a5,1724(a4) # 80005c38 <panicked>
    80003584:	0000006f          	j	80003584 <panic+0x58>

0000000080003588 <__printf>:
    80003588:	f3010113          	addi	sp,sp,-208
    8000358c:	08813023          	sd	s0,128(sp)
    80003590:	07313423          	sd	s3,104(sp)
    80003594:	09010413          	addi	s0,sp,144
    80003598:	05813023          	sd	s8,64(sp)
    8000359c:	08113423          	sd	ra,136(sp)
    800035a0:	06913c23          	sd	s1,120(sp)
    800035a4:	07213823          	sd	s2,112(sp)
    800035a8:	07413023          	sd	s4,96(sp)
    800035ac:	05513c23          	sd	s5,88(sp)
    800035b0:	05613823          	sd	s6,80(sp)
    800035b4:	05713423          	sd	s7,72(sp)
    800035b8:	03913c23          	sd	s9,56(sp)
    800035bc:	03a13823          	sd	s10,48(sp)
    800035c0:	03b13423          	sd	s11,40(sp)
    800035c4:	00004317          	auipc	t1,0x4
    800035c8:	92c30313          	addi	t1,t1,-1748 # 80006ef0 <pr>
    800035cc:	01832c03          	lw	s8,24(t1)
    800035d0:	00b43423          	sd	a1,8(s0)
    800035d4:	00c43823          	sd	a2,16(s0)
    800035d8:	00d43c23          	sd	a3,24(s0)
    800035dc:	02e43023          	sd	a4,32(s0)
    800035e0:	02f43423          	sd	a5,40(s0)
    800035e4:	03043823          	sd	a6,48(s0)
    800035e8:	03143c23          	sd	a7,56(s0)
    800035ec:	00050993          	mv	s3,a0
    800035f0:	4a0c1663          	bnez	s8,80003a9c <__printf+0x514>
    800035f4:	60098c63          	beqz	s3,80003c0c <__printf+0x684>
    800035f8:	0009c503          	lbu	a0,0(s3)
    800035fc:	00840793          	addi	a5,s0,8
    80003600:	f6f43c23          	sd	a5,-136(s0)
    80003604:	00000493          	li	s1,0
    80003608:	22050063          	beqz	a0,80003828 <__printf+0x2a0>
    8000360c:	00002a37          	lui	s4,0x2
    80003610:	00018ab7          	lui	s5,0x18
    80003614:	000f4b37          	lui	s6,0xf4
    80003618:	00989bb7          	lui	s7,0x989
    8000361c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80003620:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80003624:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80003628:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000362c:	00148c9b          	addiw	s9,s1,1
    80003630:	02500793          	li	a5,37
    80003634:	01998933          	add	s2,s3,s9
    80003638:	38f51263          	bne	a0,a5,800039bc <__printf+0x434>
    8000363c:	00094783          	lbu	a5,0(s2)
    80003640:	00078c9b          	sext.w	s9,a5
    80003644:	1e078263          	beqz	a5,80003828 <__printf+0x2a0>
    80003648:	0024849b          	addiw	s1,s1,2
    8000364c:	07000713          	li	a4,112
    80003650:	00998933          	add	s2,s3,s1
    80003654:	38e78a63          	beq	a5,a4,800039e8 <__printf+0x460>
    80003658:	20f76863          	bltu	a4,a5,80003868 <__printf+0x2e0>
    8000365c:	42a78863          	beq	a5,a0,80003a8c <__printf+0x504>
    80003660:	06400713          	li	a4,100
    80003664:	40e79663          	bne	a5,a4,80003a70 <__printf+0x4e8>
    80003668:	f7843783          	ld	a5,-136(s0)
    8000366c:	0007a603          	lw	a2,0(a5)
    80003670:	00878793          	addi	a5,a5,8
    80003674:	f6f43c23          	sd	a5,-136(s0)
    80003678:	42064a63          	bltz	a2,80003aac <__printf+0x524>
    8000367c:	00a00713          	li	a4,10
    80003680:	02e677bb          	remuw	a5,a2,a4
    80003684:	00002d97          	auipc	s11,0x2
    80003688:	bc4d8d93          	addi	s11,s11,-1084 # 80005248 <digits>
    8000368c:	00900593          	li	a1,9
    80003690:	0006051b          	sext.w	a0,a2
    80003694:	00000c93          	li	s9,0
    80003698:	02079793          	slli	a5,a5,0x20
    8000369c:	0207d793          	srli	a5,a5,0x20
    800036a0:	00fd87b3          	add	a5,s11,a5
    800036a4:	0007c783          	lbu	a5,0(a5)
    800036a8:	02e656bb          	divuw	a3,a2,a4
    800036ac:	f8f40023          	sb	a5,-128(s0)
    800036b0:	14c5d863          	bge	a1,a2,80003800 <__printf+0x278>
    800036b4:	06300593          	li	a1,99
    800036b8:	00100c93          	li	s9,1
    800036bc:	02e6f7bb          	remuw	a5,a3,a4
    800036c0:	02079793          	slli	a5,a5,0x20
    800036c4:	0207d793          	srli	a5,a5,0x20
    800036c8:	00fd87b3          	add	a5,s11,a5
    800036cc:	0007c783          	lbu	a5,0(a5)
    800036d0:	02e6d73b          	divuw	a4,a3,a4
    800036d4:	f8f400a3          	sb	a5,-127(s0)
    800036d8:	12a5f463          	bgeu	a1,a0,80003800 <__printf+0x278>
    800036dc:	00a00693          	li	a3,10
    800036e0:	00900593          	li	a1,9
    800036e4:	02d777bb          	remuw	a5,a4,a3
    800036e8:	02079793          	slli	a5,a5,0x20
    800036ec:	0207d793          	srli	a5,a5,0x20
    800036f0:	00fd87b3          	add	a5,s11,a5
    800036f4:	0007c503          	lbu	a0,0(a5)
    800036f8:	02d757bb          	divuw	a5,a4,a3
    800036fc:	f8a40123          	sb	a0,-126(s0)
    80003700:	48e5f263          	bgeu	a1,a4,80003b84 <__printf+0x5fc>
    80003704:	06300513          	li	a0,99
    80003708:	02d7f5bb          	remuw	a1,a5,a3
    8000370c:	02059593          	slli	a1,a1,0x20
    80003710:	0205d593          	srli	a1,a1,0x20
    80003714:	00bd85b3          	add	a1,s11,a1
    80003718:	0005c583          	lbu	a1,0(a1)
    8000371c:	02d7d7bb          	divuw	a5,a5,a3
    80003720:	f8b401a3          	sb	a1,-125(s0)
    80003724:	48e57263          	bgeu	a0,a4,80003ba8 <__printf+0x620>
    80003728:	3e700513          	li	a0,999
    8000372c:	02d7f5bb          	remuw	a1,a5,a3
    80003730:	02059593          	slli	a1,a1,0x20
    80003734:	0205d593          	srli	a1,a1,0x20
    80003738:	00bd85b3          	add	a1,s11,a1
    8000373c:	0005c583          	lbu	a1,0(a1)
    80003740:	02d7d7bb          	divuw	a5,a5,a3
    80003744:	f8b40223          	sb	a1,-124(s0)
    80003748:	46e57663          	bgeu	a0,a4,80003bb4 <__printf+0x62c>
    8000374c:	02d7f5bb          	remuw	a1,a5,a3
    80003750:	02059593          	slli	a1,a1,0x20
    80003754:	0205d593          	srli	a1,a1,0x20
    80003758:	00bd85b3          	add	a1,s11,a1
    8000375c:	0005c583          	lbu	a1,0(a1)
    80003760:	02d7d7bb          	divuw	a5,a5,a3
    80003764:	f8b402a3          	sb	a1,-123(s0)
    80003768:	46ea7863          	bgeu	s4,a4,80003bd8 <__printf+0x650>
    8000376c:	02d7f5bb          	remuw	a1,a5,a3
    80003770:	02059593          	slli	a1,a1,0x20
    80003774:	0205d593          	srli	a1,a1,0x20
    80003778:	00bd85b3          	add	a1,s11,a1
    8000377c:	0005c583          	lbu	a1,0(a1)
    80003780:	02d7d7bb          	divuw	a5,a5,a3
    80003784:	f8b40323          	sb	a1,-122(s0)
    80003788:	3eeaf863          	bgeu	s5,a4,80003b78 <__printf+0x5f0>
    8000378c:	02d7f5bb          	remuw	a1,a5,a3
    80003790:	02059593          	slli	a1,a1,0x20
    80003794:	0205d593          	srli	a1,a1,0x20
    80003798:	00bd85b3          	add	a1,s11,a1
    8000379c:	0005c583          	lbu	a1,0(a1)
    800037a0:	02d7d7bb          	divuw	a5,a5,a3
    800037a4:	f8b403a3          	sb	a1,-121(s0)
    800037a8:	42eb7e63          	bgeu	s6,a4,80003be4 <__printf+0x65c>
    800037ac:	02d7f5bb          	remuw	a1,a5,a3
    800037b0:	02059593          	slli	a1,a1,0x20
    800037b4:	0205d593          	srli	a1,a1,0x20
    800037b8:	00bd85b3          	add	a1,s11,a1
    800037bc:	0005c583          	lbu	a1,0(a1)
    800037c0:	02d7d7bb          	divuw	a5,a5,a3
    800037c4:	f8b40423          	sb	a1,-120(s0)
    800037c8:	42ebfc63          	bgeu	s7,a4,80003c00 <__printf+0x678>
    800037cc:	02079793          	slli	a5,a5,0x20
    800037d0:	0207d793          	srli	a5,a5,0x20
    800037d4:	00fd8db3          	add	s11,s11,a5
    800037d8:	000dc703          	lbu	a4,0(s11)
    800037dc:	00a00793          	li	a5,10
    800037e0:	00900c93          	li	s9,9
    800037e4:	f8e404a3          	sb	a4,-119(s0)
    800037e8:	00065c63          	bgez	a2,80003800 <__printf+0x278>
    800037ec:	f9040713          	addi	a4,s0,-112
    800037f0:	00f70733          	add	a4,a4,a5
    800037f4:	02d00693          	li	a3,45
    800037f8:	fed70823          	sb	a3,-16(a4)
    800037fc:	00078c93          	mv	s9,a5
    80003800:	f8040793          	addi	a5,s0,-128
    80003804:	01978cb3          	add	s9,a5,s9
    80003808:	f7f40d13          	addi	s10,s0,-129
    8000380c:	000cc503          	lbu	a0,0(s9)
    80003810:	fffc8c93          	addi	s9,s9,-1
    80003814:	00000097          	auipc	ra,0x0
    80003818:	b90080e7          	jalr	-1136(ra) # 800033a4 <consputc>
    8000381c:	ffac98e3          	bne	s9,s10,8000380c <__printf+0x284>
    80003820:	00094503          	lbu	a0,0(s2)
    80003824:	e00514e3          	bnez	a0,8000362c <__printf+0xa4>
    80003828:	1a0c1663          	bnez	s8,800039d4 <__printf+0x44c>
    8000382c:	08813083          	ld	ra,136(sp)
    80003830:	08013403          	ld	s0,128(sp)
    80003834:	07813483          	ld	s1,120(sp)
    80003838:	07013903          	ld	s2,112(sp)
    8000383c:	06813983          	ld	s3,104(sp)
    80003840:	06013a03          	ld	s4,96(sp)
    80003844:	05813a83          	ld	s5,88(sp)
    80003848:	05013b03          	ld	s6,80(sp)
    8000384c:	04813b83          	ld	s7,72(sp)
    80003850:	04013c03          	ld	s8,64(sp)
    80003854:	03813c83          	ld	s9,56(sp)
    80003858:	03013d03          	ld	s10,48(sp)
    8000385c:	02813d83          	ld	s11,40(sp)
    80003860:	0d010113          	addi	sp,sp,208
    80003864:	00008067          	ret
    80003868:	07300713          	li	a4,115
    8000386c:	1ce78a63          	beq	a5,a4,80003a40 <__printf+0x4b8>
    80003870:	07800713          	li	a4,120
    80003874:	1ee79e63          	bne	a5,a4,80003a70 <__printf+0x4e8>
    80003878:	f7843783          	ld	a5,-136(s0)
    8000387c:	0007a703          	lw	a4,0(a5)
    80003880:	00878793          	addi	a5,a5,8
    80003884:	f6f43c23          	sd	a5,-136(s0)
    80003888:	28074263          	bltz	a4,80003b0c <__printf+0x584>
    8000388c:	00002d97          	auipc	s11,0x2
    80003890:	9bcd8d93          	addi	s11,s11,-1604 # 80005248 <digits>
    80003894:	00f77793          	andi	a5,a4,15
    80003898:	00fd87b3          	add	a5,s11,a5
    8000389c:	0007c683          	lbu	a3,0(a5)
    800038a0:	00f00613          	li	a2,15
    800038a4:	0007079b          	sext.w	a5,a4
    800038a8:	f8d40023          	sb	a3,-128(s0)
    800038ac:	0047559b          	srliw	a1,a4,0x4
    800038b0:	0047569b          	srliw	a3,a4,0x4
    800038b4:	00000c93          	li	s9,0
    800038b8:	0ee65063          	bge	a2,a4,80003998 <__printf+0x410>
    800038bc:	00f6f693          	andi	a3,a3,15
    800038c0:	00dd86b3          	add	a3,s11,a3
    800038c4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    800038c8:	0087d79b          	srliw	a5,a5,0x8
    800038cc:	00100c93          	li	s9,1
    800038d0:	f8d400a3          	sb	a3,-127(s0)
    800038d4:	0cb67263          	bgeu	a2,a1,80003998 <__printf+0x410>
    800038d8:	00f7f693          	andi	a3,a5,15
    800038dc:	00dd86b3          	add	a3,s11,a3
    800038e0:	0006c583          	lbu	a1,0(a3)
    800038e4:	00f00613          	li	a2,15
    800038e8:	0047d69b          	srliw	a3,a5,0x4
    800038ec:	f8b40123          	sb	a1,-126(s0)
    800038f0:	0047d593          	srli	a1,a5,0x4
    800038f4:	28f67e63          	bgeu	a2,a5,80003b90 <__printf+0x608>
    800038f8:	00f6f693          	andi	a3,a3,15
    800038fc:	00dd86b3          	add	a3,s11,a3
    80003900:	0006c503          	lbu	a0,0(a3)
    80003904:	0087d813          	srli	a6,a5,0x8
    80003908:	0087d69b          	srliw	a3,a5,0x8
    8000390c:	f8a401a3          	sb	a0,-125(s0)
    80003910:	28b67663          	bgeu	a2,a1,80003b9c <__printf+0x614>
    80003914:	00f6f693          	andi	a3,a3,15
    80003918:	00dd86b3          	add	a3,s11,a3
    8000391c:	0006c583          	lbu	a1,0(a3)
    80003920:	00c7d513          	srli	a0,a5,0xc
    80003924:	00c7d69b          	srliw	a3,a5,0xc
    80003928:	f8b40223          	sb	a1,-124(s0)
    8000392c:	29067a63          	bgeu	a2,a6,80003bc0 <__printf+0x638>
    80003930:	00f6f693          	andi	a3,a3,15
    80003934:	00dd86b3          	add	a3,s11,a3
    80003938:	0006c583          	lbu	a1,0(a3)
    8000393c:	0107d813          	srli	a6,a5,0x10
    80003940:	0107d69b          	srliw	a3,a5,0x10
    80003944:	f8b402a3          	sb	a1,-123(s0)
    80003948:	28a67263          	bgeu	a2,a0,80003bcc <__printf+0x644>
    8000394c:	00f6f693          	andi	a3,a3,15
    80003950:	00dd86b3          	add	a3,s11,a3
    80003954:	0006c683          	lbu	a3,0(a3)
    80003958:	0147d79b          	srliw	a5,a5,0x14
    8000395c:	f8d40323          	sb	a3,-122(s0)
    80003960:	21067663          	bgeu	a2,a6,80003b6c <__printf+0x5e4>
    80003964:	02079793          	slli	a5,a5,0x20
    80003968:	0207d793          	srli	a5,a5,0x20
    8000396c:	00fd8db3          	add	s11,s11,a5
    80003970:	000dc683          	lbu	a3,0(s11)
    80003974:	00800793          	li	a5,8
    80003978:	00700c93          	li	s9,7
    8000397c:	f8d403a3          	sb	a3,-121(s0)
    80003980:	00075c63          	bgez	a4,80003998 <__printf+0x410>
    80003984:	f9040713          	addi	a4,s0,-112
    80003988:	00f70733          	add	a4,a4,a5
    8000398c:	02d00693          	li	a3,45
    80003990:	fed70823          	sb	a3,-16(a4)
    80003994:	00078c93          	mv	s9,a5
    80003998:	f8040793          	addi	a5,s0,-128
    8000399c:	01978cb3          	add	s9,a5,s9
    800039a0:	f7f40d13          	addi	s10,s0,-129
    800039a4:	000cc503          	lbu	a0,0(s9)
    800039a8:	fffc8c93          	addi	s9,s9,-1
    800039ac:	00000097          	auipc	ra,0x0
    800039b0:	9f8080e7          	jalr	-1544(ra) # 800033a4 <consputc>
    800039b4:	ff9d18e3          	bne	s10,s9,800039a4 <__printf+0x41c>
    800039b8:	0100006f          	j	800039c8 <__printf+0x440>
    800039bc:	00000097          	auipc	ra,0x0
    800039c0:	9e8080e7          	jalr	-1560(ra) # 800033a4 <consputc>
    800039c4:	000c8493          	mv	s1,s9
    800039c8:	00094503          	lbu	a0,0(s2)
    800039cc:	c60510e3          	bnez	a0,8000362c <__printf+0xa4>
    800039d0:	e40c0ee3          	beqz	s8,8000382c <__printf+0x2a4>
    800039d4:	00003517          	auipc	a0,0x3
    800039d8:	51c50513          	addi	a0,a0,1308 # 80006ef0 <pr>
    800039dc:	00001097          	auipc	ra,0x1
    800039e0:	94c080e7          	jalr	-1716(ra) # 80004328 <release>
    800039e4:	e49ff06f          	j	8000382c <__printf+0x2a4>
    800039e8:	f7843783          	ld	a5,-136(s0)
    800039ec:	03000513          	li	a0,48
    800039f0:	01000d13          	li	s10,16
    800039f4:	00878713          	addi	a4,a5,8
    800039f8:	0007bc83          	ld	s9,0(a5)
    800039fc:	f6e43c23          	sd	a4,-136(s0)
    80003a00:	00000097          	auipc	ra,0x0
    80003a04:	9a4080e7          	jalr	-1628(ra) # 800033a4 <consputc>
    80003a08:	07800513          	li	a0,120
    80003a0c:	00000097          	auipc	ra,0x0
    80003a10:	998080e7          	jalr	-1640(ra) # 800033a4 <consputc>
    80003a14:	00002d97          	auipc	s11,0x2
    80003a18:	834d8d93          	addi	s11,s11,-1996 # 80005248 <digits>
    80003a1c:	03ccd793          	srli	a5,s9,0x3c
    80003a20:	00fd87b3          	add	a5,s11,a5
    80003a24:	0007c503          	lbu	a0,0(a5)
    80003a28:	fffd0d1b          	addiw	s10,s10,-1
    80003a2c:	004c9c93          	slli	s9,s9,0x4
    80003a30:	00000097          	auipc	ra,0x0
    80003a34:	974080e7          	jalr	-1676(ra) # 800033a4 <consputc>
    80003a38:	fe0d12e3          	bnez	s10,80003a1c <__printf+0x494>
    80003a3c:	f8dff06f          	j	800039c8 <__printf+0x440>
    80003a40:	f7843783          	ld	a5,-136(s0)
    80003a44:	0007bc83          	ld	s9,0(a5)
    80003a48:	00878793          	addi	a5,a5,8
    80003a4c:	f6f43c23          	sd	a5,-136(s0)
    80003a50:	000c9a63          	bnez	s9,80003a64 <__printf+0x4dc>
    80003a54:	1080006f          	j	80003b5c <__printf+0x5d4>
    80003a58:	001c8c93          	addi	s9,s9,1
    80003a5c:	00000097          	auipc	ra,0x0
    80003a60:	948080e7          	jalr	-1720(ra) # 800033a4 <consputc>
    80003a64:	000cc503          	lbu	a0,0(s9)
    80003a68:	fe0518e3          	bnez	a0,80003a58 <__printf+0x4d0>
    80003a6c:	f5dff06f          	j	800039c8 <__printf+0x440>
    80003a70:	02500513          	li	a0,37
    80003a74:	00000097          	auipc	ra,0x0
    80003a78:	930080e7          	jalr	-1744(ra) # 800033a4 <consputc>
    80003a7c:	000c8513          	mv	a0,s9
    80003a80:	00000097          	auipc	ra,0x0
    80003a84:	924080e7          	jalr	-1756(ra) # 800033a4 <consputc>
    80003a88:	f41ff06f          	j	800039c8 <__printf+0x440>
    80003a8c:	02500513          	li	a0,37
    80003a90:	00000097          	auipc	ra,0x0
    80003a94:	914080e7          	jalr	-1772(ra) # 800033a4 <consputc>
    80003a98:	f31ff06f          	j	800039c8 <__printf+0x440>
    80003a9c:	00030513          	mv	a0,t1
    80003aa0:	00000097          	auipc	ra,0x0
    80003aa4:	7bc080e7          	jalr	1980(ra) # 8000425c <acquire>
    80003aa8:	b4dff06f          	j	800035f4 <__printf+0x6c>
    80003aac:	40c0053b          	negw	a0,a2
    80003ab0:	00a00713          	li	a4,10
    80003ab4:	02e576bb          	remuw	a3,a0,a4
    80003ab8:	00001d97          	auipc	s11,0x1
    80003abc:	790d8d93          	addi	s11,s11,1936 # 80005248 <digits>
    80003ac0:	ff700593          	li	a1,-9
    80003ac4:	02069693          	slli	a3,a3,0x20
    80003ac8:	0206d693          	srli	a3,a3,0x20
    80003acc:	00dd86b3          	add	a3,s11,a3
    80003ad0:	0006c683          	lbu	a3,0(a3)
    80003ad4:	02e557bb          	divuw	a5,a0,a4
    80003ad8:	f8d40023          	sb	a3,-128(s0)
    80003adc:	10b65e63          	bge	a2,a1,80003bf8 <__printf+0x670>
    80003ae0:	06300593          	li	a1,99
    80003ae4:	02e7f6bb          	remuw	a3,a5,a4
    80003ae8:	02069693          	slli	a3,a3,0x20
    80003aec:	0206d693          	srli	a3,a3,0x20
    80003af0:	00dd86b3          	add	a3,s11,a3
    80003af4:	0006c683          	lbu	a3,0(a3)
    80003af8:	02e7d73b          	divuw	a4,a5,a4
    80003afc:	00200793          	li	a5,2
    80003b00:	f8d400a3          	sb	a3,-127(s0)
    80003b04:	bca5ece3          	bltu	a1,a0,800036dc <__printf+0x154>
    80003b08:	ce5ff06f          	j	800037ec <__printf+0x264>
    80003b0c:	40e007bb          	negw	a5,a4
    80003b10:	00001d97          	auipc	s11,0x1
    80003b14:	738d8d93          	addi	s11,s11,1848 # 80005248 <digits>
    80003b18:	00f7f693          	andi	a3,a5,15
    80003b1c:	00dd86b3          	add	a3,s11,a3
    80003b20:	0006c583          	lbu	a1,0(a3)
    80003b24:	ff100613          	li	a2,-15
    80003b28:	0047d69b          	srliw	a3,a5,0x4
    80003b2c:	f8b40023          	sb	a1,-128(s0)
    80003b30:	0047d59b          	srliw	a1,a5,0x4
    80003b34:	0ac75e63          	bge	a4,a2,80003bf0 <__printf+0x668>
    80003b38:	00f6f693          	andi	a3,a3,15
    80003b3c:	00dd86b3          	add	a3,s11,a3
    80003b40:	0006c603          	lbu	a2,0(a3)
    80003b44:	00f00693          	li	a3,15
    80003b48:	0087d79b          	srliw	a5,a5,0x8
    80003b4c:	f8c400a3          	sb	a2,-127(s0)
    80003b50:	d8b6e4e3          	bltu	a3,a1,800038d8 <__printf+0x350>
    80003b54:	00200793          	li	a5,2
    80003b58:	e2dff06f          	j	80003984 <__printf+0x3fc>
    80003b5c:	00001c97          	auipc	s9,0x1
    80003b60:	6ccc8c93          	addi	s9,s9,1740 # 80005228 <CONSOLE_STATUS+0x218>
    80003b64:	02800513          	li	a0,40
    80003b68:	ef1ff06f          	j	80003a58 <__printf+0x4d0>
    80003b6c:	00700793          	li	a5,7
    80003b70:	00600c93          	li	s9,6
    80003b74:	e0dff06f          	j	80003980 <__printf+0x3f8>
    80003b78:	00700793          	li	a5,7
    80003b7c:	00600c93          	li	s9,6
    80003b80:	c69ff06f          	j	800037e8 <__printf+0x260>
    80003b84:	00300793          	li	a5,3
    80003b88:	00200c93          	li	s9,2
    80003b8c:	c5dff06f          	j	800037e8 <__printf+0x260>
    80003b90:	00300793          	li	a5,3
    80003b94:	00200c93          	li	s9,2
    80003b98:	de9ff06f          	j	80003980 <__printf+0x3f8>
    80003b9c:	00400793          	li	a5,4
    80003ba0:	00300c93          	li	s9,3
    80003ba4:	dddff06f          	j	80003980 <__printf+0x3f8>
    80003ba8:	00400793          	li	a5,4
    80003bac:	00300c93          	li	s9,3
    80003bb0:	c39ff06f          	j	800037e8 <__printf+0x260>
    80003bb4:	00500793          	li	a5,5
    80003bb8:	00400c93          	li	s9,4
    80003bbc:	c2dff06f          	j	800037e8 <__printf+0x260>
    80003bc0:	00500793          	li	a5,5
    80003bc4:	00400c93          	li	s9,4
    80003bc8:	db9ff06f          	j	80003980 <__printf+0x3f8>
    80003bcc:	00600793          	li	a5,6
    80003bd0:	00500c93          	li	s9,5
    80003bd4:	dadff06f          	j	80003980 <__printf+0x3f8>
    80003bd8:	00600793          	li	a5,6
    80003bdc:	00500c93          	li	s9,5
    80003be0:	c09ff06f          	j	800037e8 <__printf+0x260>
    80003be4:	00800793          	li	a5,8
    80003be8:	00700c93          	li	s9,7
    80003bec:	bfdff06f          	j	800037e8 <__printf+0x260>
    80003bf0:	00100793          	li	a5,1
    80003bf4:	d91ff06f          	j	80003984 <__printf+0x3fc>
    80003bf8:	00100793          	li	a5,1
    80003bfc:	bf1ff06f          	j	800037ec <__printf+0x264>
    80003c00:	00900793          	li	a5,9
    80003c04:	00800c93          	li	s9,8
    80003c08:	be1ff06f          	j	800037e8 <__printf+0x260>
    80003c0c:	00001517          	auipc	a0,0x1
    80003c10:	62450513          	addi	a0,a0,1572 # 80005230 <CONSOLE_STATUS+0x220>
    80003c14:	00000097          	auipc	ra,0x0
    80003c18:	918080e7          	jalr	-1768(ra) # 8000352c <panic>

0000000080003c1c <printfinit>:
    80003c1c:	fe010113          	addi	sp,sp,-32
    80003c20:	00813823          	sd	s0,16(sp)
    80003c24:	00913423          	sd	s1,8(sp)
    80003c28:	00113c23          	sd	ra,24(sp)
    80003c2c:	02010413          	addi	s0,sp,32
    80003c30:	00003497          	auipc	s1,0x3
    80003c34:	2c048493          	addi	s1,s1,704 # 80006ef0 <pr>
    80003c38:	00048513          	mv	a0,s1
    80003c3c:	00001597          	auipc	a1,0x1
    80003c40:	60458593          	addi	a1,a1,1540 # 80005240 <CONSOLE_STATUS+0x230>
    80003c44:	00000097          	auipc	ra,0x0
    80003c48:	5f4080e7          	jalr	1524(ra) # 80004238 <initlock>
    80003c4c:	01813083          	ld	ra,24(sp)
    80003c50:	01013403          	ld	s0,16(sp)
    80003c54:	0004ac23          	sw	zero,24(s1)
    80003c58:	00813483          	ld	s1,8(sp)
    80003c5c:	02010113          	addi	sp,sp,32
    80003c60:	00008067          	ret

0000000080003c64 <uartinit>:
    80003c64:	ff010113          	addi	sp,sp,-16
    80003c68:	00813423          	sd	s0,8(sp)
    80003c6c:	01010413          	addi	s0,sp,16
    80003c70:	100007b7          	lui	a5,0x10000
    80003c74:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80003c78:	f8000713          	li	a4,-128
    80003c7c:	00e781a3          	sb	a4,3(a5)
    80003c80:	00300713          	li	a4,3
    80003c84:	00e78023          	sb	a4,0(a5)
    80003c88:	000780a3          	sb	zero,1(a5)
    80003c8c:	00e781a3          	sb	a4,3(a5)
    80003c90:	00700693          	li	a3,7
    80003c94:	00d78123          	sb	a3,2(a5)
    80003c98:	00e780a3          	sb	a4,1(a5)
    80003c9c:	00813403          	ld	s0,8(sp)
    80003ca0:	01010113          	addi	sp,sp,16
    80003ca4:	00008067          	ret

0000000080003ca8 <uartputc>:
    80003ca8:	00002797          	auipc	a5,0x2
    80003cac:	f907a783          	lw	a5,-112(a5) # 80005c38 <panicked>
    80003cb0:	00078463          	beqz	a5,80003cb8 <uartputc+0x10>
    80003cb4:	0000006f          	j	80003cb4 <uartputc+0xc>
    80003cb8:	fd010113          	addi	sp,sp,-48
    80003cbc:	02813023          	sd	s0,32(sp)
    80003cc0:	00913c23          	sd	s1,24(sp)
    80003cc4:	01213823          	sd	s2,16(sp)
    80003cc8:	01313423          	sd	s3,8(sp)
    80003ccc:	02113423          	sd	ra,40(sp)
    80003cd0:	03010413          	addi	s0,sp,48
    80003cd4:	00002917          	auipc	s2,0x2
    80003cd8:	f6c90913          	addi	s2,s2,-148 # 80005c40 <uart_tx_r>
    80003cdc:	00093783          	ld	a5,0(s2)
    80003ce0:	00002497          	auipc	s1,0x2
    80003ce4:	f6848493          	addi	s1,s1,-152 # 80005c48 <uart_tx_w>
    80003ce8:	0004b703          	ld	a4,0(s1)
    80003cec:	02078693          	addi	a3,a5,32
    80003cf0:	00050993          	mv	s3,a0
    80003cf4:	02e69c63          	bne	a3,a4,80003d2c <uartputc+0x84>
    80003cf8:	00001097          	auipc	ra,0x1
    80003cfc:	834080e7          	jalr	-1996(ra) # 8000452c <push_on>
    80003d00:	00093783          	ld	a5,0(s2)
    80003d04:	0004b703          	ld	a4,0(s1)
    80003d08:	02078793          	addi	a5,a5,32
    80003d0c:	00e79463          	bne	a5,a4,80003d14 <uartputc+0x6c>
    80003d10:	0000006f          	j	80003d10 <uartputc+0x68>
    80003d14:	00001097          	auipc	ra,0x1
    80003d18:	88c080e7          	jalr	-1908(ra) # 800045a0 <pop_on>
    80003d1c:	00093783          	ld	a5,0(s2)
    80003d20:	0004b703          	ld	a4,0(s1)
    80003d24:	02078693          	addi	a3,a5,32
    80003d28:	fce688e3          	beq	a3,a4,80003cf8 <uartputc+0x50>
    80003d2c:	01f77693          	andi	a3,a4,31
    80003d30:	00003597          	auipc	a1,0x3
    80003d34:	1e058593          	addi	a1,a1,480 # 80006f10 <uart_tx_buf>
    80003d38:	00d586b3          	add	a3,a1,a3
    80003d3c:	00170713          	addi	a4,a4,1
    80003d40:	01368023          	sb	s3,0(a3)
    80003d44:	00e4b023          	sd	a4,0(s1)
    80003d48:	10000637          	lui	a2,0x10000
    80003d4c:	02f71063          	bne	a4,a5,80003d6c <uartputc+0xc4>
    80003d50:	0340006f          	j	80003d84 <uartputc+0xdc>
    80003d54:	00074703          	lbu	a4,0(a4)
    80003d58:	00f93023          	sd	a5,0(s2)
    80003d5c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80003d60:	00093783          	ld	a5,0(s2)
    80003d64:	0004b703          	ld	a4,0(s1)
    80003d68:	00f70e63          	beq	a4,a5,80003d84 <uartputc+0xdc>
    80003d6c:	00564683          	lbu	a3,5(a2)
    80003d70:	01f7f713          	andi	a4,a5,31
    80003d74:	00e58733          	add	a4,a1,a4
    80003d78:	0206f693          	andi	a3,a3,32
    80003d7c:	00178793          	addi	a5,a5,1
    80003d80:	fc069ae3          	bnez	a3,80003d54 <uartputc+0xac>
    80003d84:	02813083          	ld	ra,40(sp)
    80003d88:	02013403          	ld	s0,32(sp)
    80003d8c:	01813483          	ld	s1,24(sp)
    80003d90:	01013903          	ld	s2,16(sp)
    80003d94:	00813983          	ld	s3,8(sp)
    80003d98:	03010113          	addi	sp,sp,48
    80003d9c:	00008067          	ret

0000000080003da0 <uartputc_sync>:
    80003da0:	ff010113          	addi	sp,sp,-16
    80003da4:	00813423          	sd	s0,8(sp)
    80003da8:	01010413          	addi	s0,sp,16
    80003dac:	00002717          	auipc	a4,0x2
    80003db0:	e8c72703          	lw	a4,-372(a4) # 80005c38 <panicked>
    80003db4:	02071663          	bnez	a4,80003de0 <uartputc_sync+0x40>
    80003db8:	00050793          	mv	a5,a0
    80003dbc:	100006b7          	lui	a3,0x10000
    80003dc0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80003dc4:	02077713          	andi	a4,a4,32
    80003dc8:	fe070ce3          	beqz	a4,80003dc0 <uartputc_sync+0x20>
    80003dcc:	0ff7f793          	andi	a5,a5,255
    80003dd0:	00f68023          	sb	a5,0(a3)
    80003dd4:	00813403          	ld	s0,8(sp)
    80003dd8:	01010113          	addi	sp,sp,16
    80003ddc:	00008067          	ret
    80003de0:	0000006f          	j	80003de0 <uartputc_sync+0x40>

0000000080003de4 <uartstart>:
    80003de4:	ff010113          	addi	sp,sp,-16
    80003de8:	00813423          	sd	s0,8(sp)
    80003dec:	01010413          	addi	s0,sp,16
    80003df0:	00002617          	auipc	a2,0x2
    80003df4:	e5060613          	addi	a2,a2,-432 # 80005c40 <uart_tx_r>
    80003df8:	00002517          	auipc	a0,0x2
    80003dfc:	e5050513          	addi	a0,a0,-432 # 80005c48 <uart_tx_w>
    80003e00:	00063783          	ld	a5,0(a2)
    80003e04:	00053703          	ld	a4,0(a0)
    80003e08:	04f70263          	beq	a4,a5,80003e4c <uartstart+0x68>
    80003e0c:	100005b7          	lui	a1,0x10000
    80003e10:	00003817          	auipc	a6,0x3
    80003e14:	10080813          	addi	a6,a6,256 # 80006f10 <uart_tx_buf>
    80003e18:	01c0006f          	j	80003e34 <uartstart+0x50>
    80003e1c:	0006c703          	lbu	a4,0(a3)
    80003e20:	00f63023          	sd	a5,0(a2)
    80003e24:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003e28:	00063783          	ld	a5,0(a2)
    80003e2c:	00053703          	ld	a4,0(a0)
    80003e30:	00f70e63          	beq	a4,a5,80003e4c <uartstart+0x68>
    80003e34:	01f7f713          	andi	a4,a5,31
    80003e38:	00e806b3          	add	a3,a6,a4
    80003e3c:	0055c703          	lbu	a4,5(a1)
    80003e40:	00178793          	addi	a5,a5,1
    80003e44:	02077713          	andi	a4,a4,32
    80003e48:	fc071ae3          	bnez	a4,80003e1c <uartstart+0x38>
    80003e4c:	00813403          	ld	s0,8(sp)
    80003e50:	01010113          	addi	sp,sp,16
    80003e54:	00008067          	ret

0000000080003e58 <uartgetc>:
    80003e58:	ff010113          	addi	sp,sp,-16
    80003e5c:	00813423          	sd	s0,8(sp)
    80003e60:	01010413          	addi	s0,sp,16
    80003e64:	10000737          	lui	a4,0x10000
    80003e68:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80003e6c:	0017f793          	andi	a5,a5,1
    80003e70:	00078c63          	beqz	a5,80003e88 <uartgetc+0x30>
    80003e74:	00074503          	lbu	a0,0(a4)
    80003e78:	0ff57513          	andi	a0,a0,255
    80003e7c:	00813403          	ld	s0,8(sp)
    80003e80:	01010113          	addi	sp,sp,16
    80003e84:	00008067          	ret
    80003e88:	fff00513          	li	a0,-1
    80003e8c:	ff1ff06f          	j	80003e7c <uartgetc+0x24>

0000000080003e90 <uartintr>:
    80003e90:	100007b7          	lui	a5,0x10000
    80003e94:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003e98:	0017f793          	andi	a5,a5,1
    80003e9c:	0a078463          	beqz	a5,80003f44 <uartintr+0xb4>
    80003ea0:	fe010113          	addi	sp,sp,-32
    80003ea4:	00813823          	sd	s0,16(sp)
    80003ea8:	00913423          	sd	s1,8(sp)
    80003eac:	00113c23          	sd	ra,24(sp)
    80003eb0:	02010413          	addi	s0,sp,32
    80003eb4:	100004b7          	lui	s1,0x10000
    80003eb8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80003ebc:	0ff57513          	andi	a0,a0,255
    80003ec0:	fffff097          	auipc	ra,0xfffff
    80003ec4:	534080e7          	jalr	1332(ra) # 800033f4 <consoleintr>
    80003ec8:	0054c783          	lbu	a5,5(s1)
    80003ecc:	0017f793          	andi	a5,a5,1
    80003ed0:	fe0794e3          	bnez	a5,80003eb8 <uartintr+0x28>
    80003ed4:	00002617          	auipc	a2,0x2
    80003ed8:	d6c60613          	addi	a2,a2,-660 # 80005c40 <uart_tx_r>
    80003edc:	00002517          	auipc	a0,0x2
    80003ee0:	d6c50513          	addi	a0,a0,-660 # 80005c48 <uart_tx_w>
    80003ee4:	00063783          	ld	a5,0(a2)
    80003ee8:	00053703          	ld	a4,0(a0)
    80003eec:	04f70263          	beq	a4,a5,80003f30 <uartintr+0xa0>
    80003ef0:	100005b7          	lui	a1,0x10000
    80003ef4:	00003817          	auipc	a6,0x3
    80003ef8:	01c80813          	addi	a6,a6,28 # 80006f10 <uart_tx_buf>
    80003efc:	01c0006f          	j	80003f18 <uartintr+0x88>
    80003f00:	0006c703          	lbu	a4,0(a3)
    80003f04:	00f63023          	sd	a5,0(a2)
    80003f08:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003f0c:	00063783          	ld	a5,0(a2)
    80003f10:	00053703          	ld	a4,0(a0)
    80003f14:	00f70e63          	beq	a4,a5,80003f30 <uartintr+0xa0>
    80003f18:	01f7f713          	andi	a4,a5,31
    80003f1c:	00e806b3          	add	a3,a6,a4
    80003f20:	0055c703          	lbu	a4,5(a1)
    80003f24:	00178793          	addi	a5,a5,1
    80003f28:	02077713          	andi	a4,a4,32
    80003f2c:	fc071ae3          	bnez	a4,80003f00 <uartintr+0x70>
    80003f30:	01813083          	ld	ra,24(sp)
    80003f34:	01013403          	ld	s0,16(sp)
    80003f38:	00813483          	ld	s1,8(sp)
    80003f3c:	02010113          	addi	sp,sp,32
    80003f40:	00008067          	ret
    80003f44:	00002617          	auipc	a2,0x2
    80003f48:	cfc60613          	addi	a2,a2,-772 # 80005c40 <uart_tx_r>
    80003f4c:	00002517          	auipc	a0,0x2
    80003f50:	cfc50513          	addi	a0,a0,-772 # 80005c48 <uart_tx_w>
    80003f54:	00063783          	ld	a5,0(a2)
    80003f58:	00053703          	ld	a4,0(a0)
    80003f5c:	04f70263          	beq	a4,a5,80003fa0 <uartintr+0x110>
    80003f60:	100005b7          	lui	a1,0x10000
    80003f64:	00003817          	auipc	a6,0x3
    80003f68:	fac80813          	addi	a6,a6,-84 # 80006f10 <uart_tx_buf>
    80003f6c:	01c0006f          	j	80003f88 <uartintr+0xf8>
    80003f70:	0006c703          	lbu	a4,0(a3)
    80003f74:	00f63023          	sd	a5,0(a2)
    80003f78:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003f7c:	00063783          	ld	a5,0(a2)
    80003f80:	00053703          	ld	a4,0(a0)
    80003f84:	02f70063          	beq	a4,a5,80003fa4 <uartintr+0x114>
    80003f88:	01f7f713          	andi	a4,a5,31
    80003f8c:	00e806b3          	add	a3,a6,a4
    80003f90:	0055c703          	lbu	a4,5(a1)
    80003f94:	00178793          	addi	a5,a5,1
    80003f98:	02077713          	andi	a4,a4,32
    80003f9c:	fc071ae3          	bnez	a4,80003f70 <uartintr+0xe0>
    80003fa0:	00008067          	ret
    80003fa4:	00008067          	ret

0000000080003fa8 <kinit>:
    80003fa8:	fc010113          	addi	sp,sp,-64
    80003fac:	02913423          	sd	s1,40(sp)
    80003fb0:	fffff7b7          	lui	a5,0xfffff
    80003fb4:	00004497          	auipc	s1,0x4
    80003fb8:	f7b48493          	addi	s1,s1,-133 # 80007f2f <end+0xfff>
    80003fbc:	02813823          	sd	s0,48(sp)
    80003fc0:	01313c23          	sd	s3,24(sp)
    80003fc4:	00f4f4b3          	and	s1,s1,a5
    80003fc8:	02113c23          	sd	ra,56(sp)
    80003fcc:	03213023          	sd	s2,32(sp)
    80003fd0:	01413823          	sd	s4,16(sp)
    80003fd4:	01513423          	sd	s5,8(sp)
    80003fd8:	04010413          	addi	s0,sp,64
    80003fdc:	000017b7          	lui	a5,0x1
    80003fe0:	01100993          	li	s3,17
    80003fe4:	00f487b3          	add	a5,s1,a5
    80003fe8:	01b99993          	slli	s3,s3,0x1b
    80003fec:	06f9e063          	bltu	s3,a5,8000404c <kinit+0xa4>
    80003ff0:	00003a97          	auipc	s5,0x3
    80003ff4:	f40a8a93          	addi	s5,s5,-192 # 80006f30 <end>
    80003ff8:	0754ec63          	bltu	s1,s5,80004070 <kinit+0xc8>
    80003ffc:	0734fa63          	bgeu	s1,s3,80004070 <kinit+0xc8>
    80004000:	00088a37          	lui	s4,0x88
    80004004:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80004008:	00002917          	auipc	s2,0x2
    8000400c:	c4890913          	addi	s2,s2,-952 # 80005c50 <kmem>
    80004010:	00ca1a13          	slli	s4,s4,0xc
    80004014:	0140006f          	j	80004028 <kinit+0x80>
    80004018:	000017b7          	lui	a5,0x1
    8000401c:	00f484b3          	add	s1,s1,a5
    80004020:	0554e863          	bltu	s1,s5,80004070 <kinit+0xc8>
    80004024:	0534f663          	bgeu	s1,s3,80004070 <kinit+0xc8>
    80004028:	00001637          	lui	a2,0x1
    8000402c:	00100593          	li	a1,1
    80004030:	00048513          	mv	a0,s1
    80004034:	00000097          	auipc	ra,0x0
    80004038:	5e4080e7          	jalr	1508(ra) # 80004618 <__memset>
    8000403c:	00093783          	ld	a5,0(s2)
    80004040:	00f4b023          	sd	a5,0(s1)
    80004044:	00993023          	sd	s1,0(s2)
    80004048:	fd4498e3          	bne	s1,s4,80004018 <kinit+0x70>
    8000404c:	03813083          	ld	ra,56(sp)
    80004050:	03013403          	ld	s0,48(sp)
    80004054:	02813483          	ld	s1,40(sp)
    80004058:	02013903          	ld	s2,32(sp)
    8000405c:	01813983          	ld	s3,24(sp)
    80004060:	01013a03          	ld	s4,16(sp)
    80004064:	00813a83          	ld	s5,8(sp)
    80004068:	04010113          	addi	sp,sp,64
    8000406c:	00008067          	ret
    80004070:	00001517          	auipc	a0,0x1
    80004074:	1f050513          	addi	a0,a0,496 # 80005260 <digits+0x18>
    80004078:	fffff097          	auipc	ra,0xfffff
    8000407c:	4b4080e7          	jalr	1204(ra) # 8000352c <panic>

0000000080004080 <freerange>:
    80004080:	fc010113          	addi	sp,sp,-64
    80004084:	000017b7          	lui	a5,0x1
    80004088:	02913423          	sd	s1,40(sp)
    8000408c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80004090:	009504b3          	add	s1,a0,s1
    80004094:	fffff537          	lui	a0,0xfffff
    80004098:	02813823          	sd	s0,48(sp)
    8000409c:	02113c23          	sd	ra,56(sp)
    800040a0:	03213023          	sd	s2,32(sp)
    800040a4:	01313c23          	sd	s3,24(sp)
    800040a8:	01413823          	sd	s4,16(sp)
    800040ac:	01513423          	sd	s5,8(sp)
    800040b0:	01613023          	sd	s6,0(sp)
    800040b4:	04010413          	addi	s0,sp,64
    800040b8:	00a4f4b3          	and	s1,s1,a0
    800040bc:	00f487b3          	add	a5,s1,a5
    800040c0:	06f5e463          	bltu	a1,a5,80004128 <freerange+0xa8>
    800040c4:	00003a97          	auipc	s5,0x3
    800040c8:	e6ca8a93          	addi	s5,s5,-404 # 80006f30 <end>
    800040cc:	0954e263          	bltu	s1,s5,80004150 <freerange+0xd0>
    800040d0:	01100993          	li	s3,17
    800040d4:	01b99993          	slli	s3,s3,0x1b
    800040d8:	0734fc63          	bgeu	s1,s3,80004150 <freerange+0xd0>
    800040dc:	00058a13          	mv	s4,a1
    800040e0:	00002917          	auipc	s2,0x2
    800040e4:	b7090913          	addi	s2,s2,-1168 # 80005c50 <kmem>
    800040e8:	00002b37          	lui	s6,0x2
    800040ec:	0140006f          	j	80004100 <freerange+0x80>
    800040f0:	000017b7          	lui	a5,0x1
    800040f4:	00f484b3          	add	s1,s1,a5
    800040f8:	0554ec63          	bltu	s1,s5,80004150 <freerange+0xd0>
    800040fc:	0534fa63          	bgeu	s1,s3,80004150 <freerange+0xd0>
    80004100:	00001637          	lui	a2,0x1
    80004104:	00100593          	li	a1,1
    80004108:	00048513          	mv	a0,s1
    8000410c:	00000097          	auipc	ra,0x0
    80004110:	50c080e7          	jalr	1292(ra) # 80004618 <__memset>
    80004114:	00093703          	ld	a4,0(s2)
    80004118:	016487b3          	add	a5,s1,s6
    8000411c:	00e4b023          	sd	a4,0(s1)
    80004120:	00993023          	sd	s1,0(s2)
    80004124:	fcfa76e3          	bgeu	s4,a5,800040f0 <freerange+0x70>
    80004128:	03813083          	ld	ra,56(sp)
    8000412c:	03013403          	ld	s0,48(sp)
    80004130:	02813483          	ld	s1,40(sp)
    80004134:	02013903          	ld	s2,32(sp)
    80004138:	01813983          	ld	s3,24(sp)
    8000413c:	01013a03          	ld	s4,16(sp)
    80004140:	00813a83          	ld	s5,8(sp)
    80004144:	00013b03          	ld	s6,0(sp)
    80004148:	04010113          	addi	sp,sp,64
    8000414c:	00008067          	ret
    80004150:	00001517          	auipc	a0,0x1
    80004154:	11050513          	addi	a0,a0,272 # 80005260 <digits+0x18>
    80004158:	fffff097          	auipc	ra,0xfffff
    8000415c:	3d4080e7          	jalr	980(ra) # 8000352c <panic>

0000000080004160 <kfree>:
    80004160:	fe010113          	addi	sp,sp,-32
    80004164:	00813823          	sd	s0,16(sp)
    80004168:	00113c23          	sd	ra,24(sp)
    8000416c:	00913423          	sd	s1,8(sp)
    80004170:	02010413          	addi	s0,sp,32
    80004174:	03451793          	slli	a5,a0,0x34
    80004178:	04079c63          	bnez	a5,800041d0 <kfree+0x70>
    8000417c:	00003797          	auipc	a5,0x3
    80004180:	db478793          	addi	a5,a5,-588 # 80006f30 <end>
    80004184:	00050493          	mv	s1,a0
    80004188:	04f56463          	bltu	a0,a5,800041d0 <kfree+0x70>
    8000418c:	01100793          	li	a5,17
    80004190:	01b79793          	slli	a5,a5,0x1b
    80004194:	02f57e63          	bgeu	a0,a5,800041d0 <kfree+0x70>
    80004198:	00001637          	lui	a2,0x1
    8000419c:	00100593          	li	a1,1
    800041a0:	00000097          	auipc	ra,0x0
    800041a4:	478080e7          	jalr	1144(ra) # 80004618 <__memset>
    800041a8:	00002797          	auipc	a5,0x2
    800041ac:	aa878793          	addi	a5,a5,-1368 # 80005c50 <kmem>
    800041b0:	0007b703          	ld	a4,0(a5)
    800041b4:	01813083          	ld	ra,24(sp)
    800041b8:	01013403          	ld	s0,16(sp)
    800041bc:	00e4b023          	sd	a4,0(s1)
    800041c0:	0097b023          	sd	s1,0(a5)
    800041c4:	00813483          	ld	s1,8(sp)
    800041c8:	02010113          	addi	sp,sp,32
    800041cc:	00008067          	ret
    800041d0:	00001517          	auipc	a0,0x1
    800041d4:	09050513          	addi	a0,a0,144 # 80005260 <digits+0x18>
    800041d8:	fffff097          	auipc	ra,0xfffff
    800041dc:	354080e7          	jalr	852(ra) # 8000352c <panic>

00000000800041e0 <kalloc>:
    800041e0:	fe010113          	addi	sp,sp,-32
    800041e4:	00813823          	sd	s0,16(sp)
    800041e8:	00913423          	sd	s1,8(sp)
    800041ec:	00113c23          	sd	ra,24(sp)
    800041f0:	02010413          	addi	s0,sp,32
    800041f4:	00002797          	auipc	a5,0x2
    800041f8:	a5c78793          	addi	a5,a5,-1444 # 80005c50 <kmem>
    800041fc:	0007b483          	ld	s1,0(a5)
    80004200:	02048063          	beqz	s1,80004220 <kalloc+0x40>
    80004204:	0004b703          	ld	a4,0(s1)
    80004208:	00001637          	lui	a2,0x1
    8000420c:	00500593          	li	a1,5
    80004210:	00048513          	mv	a0,s1
    80004214:	00e7b023          	sd	a4,0(a5)
    80004218:	00000097          	auipc	ra,0x0
    8000421c:	400080e7          	jalr	1024(ra) # 80004618 <__memset>
    80004220:	01813083          	ld	ra,24(sp)
    80004224:	01013403          	ld	s0,16(sp)
    80004228:	00048513          	mv	a0,s1
    8000422c:	00813483          	ld	s1,8(sp)
    80004230:	02010113          	addi	sp,sp,32
    80004234:	00008067          	ret

0000000080004238 <initlock>:
    80004238:	ff010113          	addi	sp,sp,-16
    8000423c:	00813423          	sd	s0,8(sp)
    80004240:	01010413          	addi	s0,sp,16
    80004244:	00813403          	ld	s0,8(sp)
    80004248:	00b53423          	sd	a1,8(a0)
    8000424c:	00052023          	sw	zero,0(a0)
    80004250:	00053823          	sd	zero,16(a0)
    80004254:	01010113          	addi	sp,sp,16
    80004258:	00008067          	ret

000000008000425c <acquire>:
    8000425c:	fe010113          	addi	sp,sp,-32
    80004260:	00813823          	sd	s0,16(sp)
    80004264:	00913423          	sd	s1,8(sp)
    80004268:	00113c23          	sd	ra,24(sp)
    8000426c:	01213023          	sd	s2,0(sp)
    80004270:	02010413          	addi	s0,sp,32
    80004274:	00050493          	mv	s1,a0
    80004278:	10002973          	csrr	s2,sstatus
    8000427c:	100027f3          	csrr	a5,sstatus
    80004280:	ffd7f793          	andi	a5,a5,-3
    80004284:	10079073          	csrw	sstatus,a5
    80004288:	fffff097          	auipc	ra,0xfffff
    8000428c:	8ec080e7          	jalr	-1812(ra) # 80002b74 <mycpu>
    80004290:	07852783          	lw	a5,120(a0)
    80004294:	06078e63          	beqz	a5,80004310 <acquire+0xb4>
    80004298:	fffff097          	auipc	ra,0xfffff
    8000429c:	8dc080e7          	jalr	-1828(ra) # 80002b74 <mycpu>
    800042a0:	07852783          	lw	a5,120(a0)
    800042a4:	0004a703          	lw	a4,0(s1)
    800042a8:	0017879b          	addiw	a5,a5,1
    800042ac:	06f52c23          	sw	a5,120(a0)
    800042b0:	04071063          	bnez	a4,800042f0 <acquire+0x94>
    800042b4:	00100713          	li	a4,1
    800042b8:	00070793          	mv	a5,a4
    800042bc:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    800042c0:	0007879b          	sext.w	a5,a5
    800042c4:	fe079ae3          	bnez	a5,800042b8 <acquire+0x5c>
    800042c8:	0ff0000f          	fence
    800042cc:	fffff097          	auipc	ra,0xfffff
    800042d0:	8a8080e7          	jalr	-1880(ra) # 80002b74 <mycpu>
    800042d4:	01813083          	ld	ra,24(sp)
    800042d8:	01013403          	ld	s0,16(sp)
    800042dc:	00a4b823          	sd	a0,16(s1)
    800042e0:	00013903          	ld	s2,0(sp)
    800042e4:	00813483          	ld	s1,8(sp)
    800042e8:	02010113          	addi	sp,sp,32
    800042ec:	00008067          	ret
    800042f0:	0104b903          	ld	s2,16(s1)
    800042f4:	fffff097          	auipc	ra,0xfffff
    800042f8:	880080e7          	jalr	-1920(ra) # 80002b74 <mycpu>
    800042fc:	faa91ce3          	bne	s2,a0,800042b4 <acquire+0x58>
    80004300:	00001517          	auipc	a0,0x1
    80004304:	f6850513          	addi	a0,a0,-152 # 80005268 <digits+0x20>
    80004308:	fffff097          	auipc	ra,0xfffff
    8000430c:	224080e7          	jalr	548(ra) # 8000352c <panic>
    80004310:	00195913          	srli	s2,s2,0x1
    80004314:	fffff097          	auipc	ra,0xfffff
    80004318:	860080e7          	jalr	-1952(ra) # 80002b74 <mycpu>
    8000431c:	00197913          	andi	s2,s2,1
    80004320:	07252e23          	sw	s2,124(a0)
    80004324:	f75ff06f          	j	80004298 <acquire+0x3c>

0000000080004328 <release>:
    80004328:	fe010113          	addi	sp,sp,-32
    8000432c:	00813823          	sd	s0,16(sp)
    80004330:	00113c23          	sd	ra,24(sp)
    80004334:	00913423          	sd	s1,8(sp)
    80004338:	01213023          	sd	s2,0(sp)
    8000433c:	02010413          	addi	s0,sp,32
    80004340:	00052783          	lw	a5,0(a0)
    80004344:	00079a63          	bnez	a5,80004358 <release+0x30>
    80004348:	00001517          	auipc	a0,0x1
    8000434c:	f2850513          	addi	a0,a0,-216 # 80005270 <digits+0x28>
    80004350:	fffff097          	auipc	ra,0xfffff
    80004354:	1dc080e7          	jalr	476(ra) # 8000352c <panic>
    80004358:	01053903          	ld	s2,16(a0)
    8000435c:	00050493          	mv	s1,a0
    80004360:	fffff097          	auipc	ra,0xfffff
    80004364:	814080e7          	jalr	-2028(ra) # 80002b74 <mycpu>
    80004368:	fea910e3          	bne	s2,a0,80004348 <release+0x20>
    8000436c:	0004b823          	sd	zero,16(s1)
    80004370:	0ff0000f          	fence
    80004374:	0f50000f          	fence	iorw,ow
    80004378:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000437c:	ffffe097          	auipc	ra,0xffffe
    80004380:	7f8080e7          	jalr	2040(ra) # 80002b74 <mycpu>
    80004384:	100027f3          	csrr	a5,sstatus
    80004388:	0027f793          	andi	a5,a5,2
    8000438c:	04079a63          	bnez	a5,800043e0 <release+0xb8>
    80004390:	07852783          	lw	a5,120(a0)
    80004394:	02f05e63          	blez	a5,800043d0 <release+0xa8>
    80004398:	fff7871b          	addiw	a4,a5,-1
    8000439c:	06e52c23          	sw	a4,120(a0)
    800043a0:	00071c63          	bnez	a4,800043b8 <release+0x90>
    800043a4:	07c52783          	lw	a5,124(a0)
    800043a8:	00078863          	beqz	a5,800043b8 <release+0x90>
    800043ac:	100027f3          	csrr	a5,sstatus
    800043b0:	0027e793          	ori	a5,a5,2
    800043b4:	10079073          	csrw	sstatus,a5
    800043b8:	01813083          	ld	ra,24(sp)
    800043bc:	01013403          	ld	s0,16(sp)
    800043c0:	00813483          	ld	s1,8(sp)
    800043c4:	00013903          	ld	s2,0(sp)
    800043c8:	02010113          	addi	sp,sp,32
    800043cc:	00008067          	ret
    800043d0:	00001517          	auipc	a0,0x1
    800043d4:	ec050513          	addi	a0,a0,-320 # 80005290 <digits+0x48>
    800043d8:	fffff097          	auipc	ra,0xfffff
    800043dc:	154080e7          	jalr	340(ra) # 8000352c <panic>
    800043e0:	00001517          	auipc	a0,0x1
    800043e4:	e9850513          	addi	a0,a0,-360 # 80005278 <digits+0x30>
    800043e8:	fffff097          	auipc	ra,0xfffff
    800043ec:	144080e7          	jalr	324(ra) # 8000352c <panic>

00000000800043f0 <holding>:
    800043f0:	00052783          	lw	a5,0(a0)
    800043f4:	00079663          	bnez	a5,80004400 <holding+0x10>
    800043f8:	00000513          	li	a0,0
    800043fc:	00008067          	ret
    80004400:	fe010113          	addi	sp,sp,-32
    80004404:	00813823          	sd	s0,16(sp)
    80004408:	00913423          	sd	s1,8(sp)
    8000440c:	00113c23          	sd	ra,24(sp)
    80004410:	02010413          	addi	s0,sp,32
    80004414:	01053483          	ld	s1,16(a0)
    80004418:	ffffe097          	auipc	ra,0xffffe
    8000441c:	75c080e7          	jalr	1884(ra) # 80002b74 <mycpu>
    80004420:	01813083          	ld	ra,24(sp)
    80004424:	01013403          	ld	s0,16(sp)
    80004428:	40a48533          	sub	a0,s1,a0
    8000442c:	00153513          	seqz	a0,a0
    80004430:	00813483          	ld	s1,8(sp)
    80004434:	02010113          	addi	sp,sp,32
    80004438:	00008067          	ret

000000008000443c <push_off>:
    8000443c:	fe010113          	addi	sp,sp,-32
    80004440:	00813823          	sd	s0,16(sp)
    80004444:	00113c23          	sd	ra,24(sp)
    80004448:	00913423          	sd	s1,8(sp)
    8000444c:	02010413          	addi	s0,sp,32
    80004450:	100024f3          	csrr	s1,sstatus
    80004454:	100027f3          	csrr	a5,sstatus
    80004458:	ffd7f793          	andi	a5,a5,-3
    8000445c:	10079073          	csrw	sstatus,a5
    80004460:	ffffe097          	auipc	ra,0xffffe
    80004464:	714080e7          	jalr	1812(ra) # 80002b74 <mycpu>
    80004468:	07852783          	lw	a5,120(a0)
    8000446c:	02078663          	beqz	a5,80004498 <push_off+0x5c>
    80004470:	ffffe097          	auipc	ra,0xffffe
    80004474:	704080e7          	jalr	1796(ra) # 80002b74 <mycpu>
    80004478:	07852783          	lw	a5,120(a0)
    8000447c:	01813083          	ld	ra,24(sp)
    80004480:	01013403          	ld	s0,16(sp)
    80004484:	0017879b          	addiw	a5,a5,1
    80004488:	06f52c23          	sw	a5,120(a0)
    8000448c:	00813483          	ld	s1,8(sp)
    80004490:	02010113          	addi	sp,sp,32
    80004494:	00008067          	ret
    80004498:	0014d493          	srli	s1,s1,0x1
    8000449c:	ffffe097          	auipc	ra,0xffffe
    800044a0:	6d8080e7          	jalr	1752(ra) # 80002b74 <mycpu>
    800044a4:	0014f493          	andi	s1,s1,1
    800044a8:	06952e23          	sw	s1,124(a0)
    800044ac:	fc5ff06f          	j	80004470 <push_off+0x34>

00000000800044b0 <pop_off>:
    800044b0:	ff010113          	addi	sp,sp,-16
    800044b4:	00813023          	sd	s0,0(sp)
    800044b8:	00113423          	sd	ra,8(sp)
    800044bc:	01010413          	addi	s0,sp,16
    800044c0:	ffffe097          	auipc	ra,0xffffe
    800044c4:	6b4080e7          	jalr	1716(ra) # 80002b74 <mycpu>
    800044c8:	100027f3          	csrr	a5,sstatus
    800044cc:	0027f793          	andi	a5,a5,2
    800044d0:	04079663          	bnez	a5,8000451c <pop_off+0x6c>
    800044d4:	07852783          	lw	a5,120(a0)
    800044d8:	02f05a63          	blez	a5,8000450c <pop_off+0x5c>
    800044dc:	fff7871b          	addiw	a4,a5,-1
    800044e0:	06e52c23          	sw	a4,120(a0)
    800044e4:	00071c63          	bnez	a4,800044fc <pop_off+0x4c>
    800044e8:	07c52783          	lw	a5,124(a0)
    800044ec:	00078863          	beqz	a5,800044fc <pop_off+0x4c>
    800044f0:	100027f3          	csrr	a5,sstatus
    800044f4:	0027e793          	ori	a5,a5,2
    800044f8:	10079073          	csrw	sstatus,a5
    800044fc:	00813083          	ld	ra,8(sp)
    80004500:	00013403          	ld	s0,0(sp)
    80004504:	01010113          	addi	sp,sp,16
    80004508:	00008067          	ret
    8000450c:	00001517          	auipc	a0,0x1
    80004510:	d8450513          	addi	a0,a0,-636 # 80005290 <digits+0x48>
    80004514:	fffff097          	auipc	ra,0xfffff
    80004518:	018080e7          	jalr	24(ra) # 8000352c <panic>
    8000451c:	00001517          	auipc	a0,0x1
    80004520:	d5c50513          	addi	a0,a0,-676 # 80005278 <digits+0x30>
    80004524:	fffff097          	auipc	ra,0xfffff
    80004528:	008080e7          	jalr	8(ra) # 8000352c <panic>

000000008000452c <push_on>:
    8000452c:	fe010113          	addi	sp,sp,-32
    80004530:	00813823          	sd	s0,16(sp)
    80004534:	00113c23          	sd	ra,24(sp)
    80004538:	00913423          	sd	s1,8(sp)
    8000453c:	02010413          	addi	s0,sp,32
    80004540:	100024f3          	csrr	s1,sstatus
    80004544:	100027f3          	csrr	a5,sstatus
    80004548:	0027e793          	ori	a5,a5,2
    8000454c:	10079073          	csrw	sstatus,a5
    80004550:	ffffe097          	auipc	ra,0xffffe
    80004554:	624080e7          	jalr	1572(ra) # 80002b74 <mycpu>
    80004558:	07852783          	lw	a5,120(a0)
    8000455c:	02078663          	beqz	a5,80004588 <push_on+0x5c>
    80004560:	ffffe097          	auipc	ra,0xffffe
    80004564:	614080e7          	jalr	1556(ra) # 80002b74 <mycpu>
    80004568:	07852783          	lw	a5,120(a0)
    8000456c:	01813083          	ld	ra,24(sp)
    80004570:	01013403          	ld	s0,16(sp)
    80004574:	0017879b          	addiw	a5,a5,1
    80004578:	06f52c23          	sw	a5,120(a0)
    8000457c:	00813483          	ld	s1,8(sp)
    80004580:	02010113          	addi	sp,sp,32
    80004584:	00008067          	ret
    80004588:	0014d493          	srli	s1,s1,0x1
    8000458c:	ffffe097          	auipc	ra,0xffffe
    80004590:	5e8080e7          	jalr	1512(ra) # 80002b74 <mycpu>
    80004594:	0014f493          	andi	s1,s1,1
    80004598:	06952e23          	sw	s1,124(a0)
    8000459c:	fc5ff06f          	j	80004560 <push_on+0x34>

00000000800045a0 <pop_on>:
    800045a0:	ff010113          	addi	sp,sp,-16
    800045a4:	00813023          	sd	s0,0(sp)
    800045a8:	00113423          	sd	ra,8(sp)
    800045ac:	01010413          	addi	s0,sp,16
    800045b0:	ffffe097          	auipc	ra,0xffffe
    800045b4:	5c4080e7          	jalr	1476(ra) # 80002b74 <mycpu>
    800045b8:	100027f3          	csrr	a5,sstatus
    800045bc:	0027f793          	andi	a5,a5,2
    800045c0:	04078463          	beqz	a5,80004608 <pop_on+0x68>
    800045c4:	07852783          	lw	a5,120(a0)
    800045c8:	02f05863          	blez	a5,800045f8 <pop_on+0x58>
    800045cc:	fff7879b          	addiw	a5,a5,-1
    800045d0:	06f52c23          	sw	a5,120(a0)
    800045d4:	07853783          	ld	a5,120(a0)
    800045d8:	00079863          	bnez	a5,800045e8 <pop_on+0x48>
    800045dc:	100027f3          	csrr	a5,sstatus
    800045e0:	ffd7f793          	andi	a5,a5,-3
    800045e4:	10079073          	csrw	sstatus,a5
    800045e8:	00813083          	ld	ra,8(sp)
    800045ec:	00013403          	ld	s0,0(sp)
    800045f0:	01010113          	addi	sp,sp,16
    800045f4:	00008067          	ret
    800045f8:	00001517          	auipc	a0,0x1
    800045fc:	cc050513          	addi	a0,a0,-832 # 800052b8 <digits+0x70>
    80004600:	fffff097          	auipc	ra,0xfffff
    80004604:	f2c080e7          	jalr	-212(ra) # 8000352c <panic>
    80004608:	00001517          	auipc	a0,0x1
    8000460c:	c9050513          	addi	a0,a0,-880 # 80005298 <digits+0x50>
    80004610:	fffff097          	auipc	ra,0xfffff
    80004614:	f1c080e7          	jalr	-228(ra) # 8000352c <panic>

0000000080004618 <__memset>:
    80004618:	ff010113          	addi	sp,sp,-16
    8000461c:	00813423          	sd	s0,8(sp)
    80004620:	01010413          	addi	s0,sp,16
    80004624:	1a060e63          	beqz	a2,800047e0 <__memset+0x1c8>
    80004628:	40a007b3          	neg	a5,a0
    8000462c:	0077f793          	andi	a5,a5,7
    80004630:	00778693          	addi	a3,a5,7
    80004634:	00b00813          	li	a6,11
    80004638:	0ff5f593          	andi	a1,a1,255
    8000463c:	fff6071b          	addiw	a4,a2,-1
    80004640:	1b06e663          	bltu	a3,a6,800047ec <__memset+0x1d4>
    80004644:	1cd76463          	bltu	a4,a3,8000480c <__memset+0x1f4>
    80004648:	1a078e63          	beqz	a5,80004804 <__memset+0x1ec>
    8000464c:	00b50023          	sb	a1,0(a0)
    80004650:	00100713          	li	a4,1
    80004654:	1ae78463          	beq	a5,a4,800047fc <__memset+0x1e4>
    80004658:	00b500a3          	sb	a1,1(a0)
    8000465c:	00200713          	li	a4,2
    80004660:	1ae78a63          	beq	a5,a4,80004814 <__memset+0x1fc>
    80004664:	00b50123          	sb	a1,2(a0)
    80004668:	00300713          	li	a4,3
    8000466c:	18e78463          	beq	a5,a4,800047f4 <__memset+0x1dc>
    80004670:	00b501a3          	sb	a1,3(a0)
    80004674:	00400713          	li	a4,4
    80004678:	1ae78263          	beq	a5,a4,8000481c <__memset+0x204>
    8000467c:	00b50223          	sb	a1,4(a0)
    80004680:	00500713          	li	a4,5
    80004684:	1ae78063          	beq	a5,a4,80004824 <__memset+0x20c>
    80004688:	00b502a3          	sb	a1,5(a0)
    8000468c:	00700713          	li	a4,7
    80004690:	18e79e63          	bne	a5,a4,8000482c <__memset+0x214>
    80004694:	00b50323          	sb	a1,6(a0)
    80004698:	00700e93          	li	t4,7
    8000469c:	00859713          	slli	a4,a1,0x8
    800046a0:	00e5e733          	or	a4,a1,a4
    800046a4:	01059e13          	slli	t3,a1,0x10
    800046a8:	01c76e33          	or	t3,a4,t3
    800046ac:	01859313          	slli	t1,a1,0x18
    800046b0:	006e6333          	or	t1,t3,t1
    800046b4:	02059893          	slli	a7,a1,0x20
    800046b8:	40f60e3b          	subw	t3,a2,a5
    800046bc:	011368b3          	or	a7,t1,a7
    800046c0:	02859813          	slli	a6,a1,0x28
    800046c4:	0108e833          	or	a6,a7,a6
    800046c8:	03059693          	slli	a3,a1,0x30
    800046cc:	003e589b          	srliw	a7,t3,0x3
    800046d0:	00d866b3          	or	a3,a6,a3
    800046d4:	03859713          	slli	a4,a1,0x38
    800046d8:	00389813          	slli	a6,a7,0x3
    800046dc:	00f507b3          	add	a5,a0,a5
    800046e0:	00e6e733          	or	a4,a3,a4
    800046e4:	000e089b          	sext.w	a7,t3
    800046e8:	00f806b3          	add	a3,a6,a5
    800046ec:	00e7b023          	sd	a4,0(a5)
    800046f0:	00878793          	addi	a5,a5,8
    800046f4:	fed79ce3          	bne	a5,a3,800046ec <__memset+0xd4>
    800046f8:	ff8e7793          	andi	a5,t3,-8
    800046fc:	0007871b          	sext.w	a4,a5
    80004700:	01d787bb          	addw	a5,a5,t4
    80004704:	0ce88e63          	beq	a7,a4,800047e0 <__memset+0x1c8>
    80004708:	00f50733          	add	a4,a0,a5
    8000470c:	00b70023          	sb	a1,0(a4)
    80004710:	0017871b          	addiw	a4,a5,1
    80004714:	0cc77663          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    80004718:	00e50733          	add	a4,a0,a4
    8000471c:	00b70023          	sb	a1,0(a4)
    80004720:	0027871b          	addiw	a4,a5,2
    80004724:	0ac77e63          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    80004728:	00e50733          	add	a4,a0,a4
    8000472c:	00b70023          	sb	a1,0(a4)
    80004730:	0037871b          	addiw	a4,a5,3
    80004734:	0ac77663          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    80004738:	00e50733          	add	a4,a0,a4
    8000473c:	00b70023          	sb	a1,0(a4)
    80004740:	0047871b          	addiw	a4,a5,4
    80004744:	08c77e63          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    80004748:	00e50733          	add	a4,a0,a4
    8000474c:	00b70023          	sb	a1,0(a4)
    80004750:	0057871b          	addiw	a4,a5,5
    80004754:	08c77663          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    80004758:	00e50733          	add	a4,a0,a4
    8000475c:	00b70023          	sb	a1,0(a4)
    80004760:	0067871b          	addiw	a4,a5,6
    80004764:	06c77e63          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    80004768:	00e50733          	add	a4,a0,a4
    8000476c:	00b70023          	sb	a1,0(a4)
    80004770:	0077871b          	addiw	a4,a5,7
    80004774:	06c77663          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    80004778:	00e50733          	add	a4,a0,a4
    8000477c:	00b70023          	sb	a1,0(a4)
    80004780:	0087871b          	addiw	a4,a5,8
    80004784:	04c77e63          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    80004788:	00e50733          	add	a4,a0,a4
    8000478c:	00b70023          	sb	a1,0(a4)
    80004790:	0097871b          	addiw	a4,a5,9
    80004794:	04c77663          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    80004798:	00e50733          	add	a4,a0,a4
    8000479c:	00b70023          	sb	a1,0(a4)
    800047a0:	00a7871b          	addiw	a4,a5,10
    800047a4:	02c77e63          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    800047a8:	00e50733          	add	a4,a0,a4
    800047ac:	00b70023          	sb	a1,0(a4)
    800047b0:	00b7871b          	addiw	a4,a5,11
    800047b4:	02c77663          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    800047b8:	00e50733          	add	a4,a0,a4
    800047bc:	00b70023          	sb	a1,0(a4)
    800047c0:	00c7871b          	addiw	a4,a5,12
    800047c4:	00c77e63          	bgeu	a4,a2,800047e0 <__memset+0x1c8>
    800047c8:	00e50733          	add	a4,a0,a4
    800047cc:	00b70023          	sb	a1,0(a4)
    800047d0:	00d7879b          	addiw	a5,a5,13
    800047d4:	00c7f663          	bgeu	a5,a2,800047e0 <__memset+0x1c8>
    800047d8:	00f507b3          	add	a5,a0,a5
    800047dc:	00b78023          	sb	a1,0(a5)
    800047e0:	00813403          	ld	s0,8(sp)
    800047e4:	01010113          	addi	sp,sp,16
    800047e8:	00008067          	ret
    800047ec:	00b00693          	li	a3,11
    800047f0:	e55ff06f          	j	80004644 <__memset+0x2c>
    800047f4:	00300e93          	li	t4,3
    800047f8:	ea5ff06f          	j	8000469c <__memset+0x84>
    800047fc:	00100e93          	li	t4,1
    80004800:	e9dff06f          	j	8000469c <__memset+0x84>
    80004804:	00000e93          	li	t4,0
    80004808:	e95ff06f          	j	8000469c <__memset+0x84>
    8000480c:	00000793          	li	a5,0
    80004810:	ef9ff06f          	j	80004708 <__memset+0xf0>
    80004814:	00200e93          	li	t4,2
    80004818:	e85ff06f          	j	8000469c <__memset+0x84>
    8000481c:	00400e93          	li	t4,4
    80004820:	e7dff06f          	j	8000469c <__memset+0x84>
    80004824:	00500e93          	li	t4,5
    80004828:	e75ff06f          	j	8000469c <__memset+0x84>
    8000482c:	00600e93          	li	t4,6
    80004830:	e6dff06f          	j	8000469c <__memset+0x84>

0000000080004834 <__memmove>:
    80004834:	ff010113          	addi	sp,sp,-16
    80004838:	00813423          	sd	s0,8(sp)
    8000483c:	01010413          	addi	s0,sp,16
    80004840:	0e060863          	beqz	a2,80004930 <__memmove+0xfc>
    80004844:	fff6069b          	addiw	a3,a2,-1
    80004848:	0006881b          	sext.w	a6,a3
    8000484c:	0ea5e863          	bltu	a1,a0,8000493c <__memmove+0x108>
    80004850:	00758713          	addi	a4,a1,7
    80004854:	00a5e7b3          	or	a5,a1,a0
    80004858:	40a70733          	sub	a4,a4,a0
    8000485c:	0077f793          	andi	a5,a5,7
    80004860:	00f73713          	sltiu	a4,a4,15
    80004864:	00174713          	xori	a4,a4,1
    80004868:	0017b793          	seqz	a5,a5
    8000486c:	00e7f7b3          	and	a5,a5,a4
    80004870:	10078863          	beqz	a5,80004980 <__memmove+0x14c>
    80004874:	00900793          	li	a5,9
    80004878:	1107f463          	bgeu	a5,a6,80004980 <__memmove+0x14c>
    8000487c:	0036581b          	srliw	a6,a2,0x3
    80004880:	fff8081b          	addiw	a6,a6,-1
    80004884:	02081813          	slli	a6,a6,0x20
    80004888:	01d85893          	srli	a7,a6,0x1d
    8000488c:	00858813          	addi	a6,a1,8
    80004890:	00058793          	mv	a5,a1
    80004894:	00050713          	mv	a4,a0
    80004898:	01088833          	add	a6,a7,a6
    8000489c:	0007b883          	ld	a7,0(a5)
    800048a0:	00878793          	addi	a5,a5,8
    800048a4:	00870713          	addi	a4,a4,8
    800048a8:	ff173c23          	sd	a7,-8(a4)
    800048ac:	ff0798e3          	bne	a5,a6,8000489c <__memmove+0x68>
    800048b0:	ff867713          	andi	a4,a2,-8
    800048b4:	02071793          	slli	a5,a4,0x20
    800048b8:	0207d793          	srli	a5,a5,0x20
    800048bc:	00f585b3          	add	a1,a1,a5
    800048c0:	40e686bb          	subw	a3,a3,a4
    800048c4:	00f507b3          	add	a5,a0,a5
    800048c8:	06e60463          	beq	a2,a4,80004930 <__memmove+0xfc>
    800048cc:	0005c703          	lbu	a4,0(a1)
    800048d0:	00e78023          	sb	a4,0(a5)
    800048d4:	04068e63          	beqz	a3,80004930 <__memmove+0xfc>
    800048d8:	0015c603          	lbu	a2,1(a1)
    800048dc:	00100713          	li	a4,1
    800048e0:	00c780a3          	sb	a2,1(a5)
    800048e4:	04e68663          	beq	a3,a4,80004930 <__memmove+0xfc>
    800048e8:	0025c603          	lbu	a2,2(a1)
    800048ec:	00200713          	li	a4,2
    800048f0:	00c78123          	sb	a2,2(a5)
    800048f4:	02e68e63          	beq	a3,a4,80004930 <__memmove+0xfc>
    800048f8:	0035c603          	lbu	a2,3(a1)
    800048fc:	00300713          	li	a4,3
    80004900:	00c781a3          	sb	a2,3(a5)
    80004904:	02e68663          	beq	a3,a4,80004930 <__memmove+0xfc>
    80004908:	0045c603          	lbu	a2,4(a1)
    8000490c:	00400713          	li	a4,4
    80004910:	00c78223          	sb	a2,4(a5)
    80004914:	00e68e63          	beq	a3,a4,80004930 <__memmove+0xfc>
    80004918:	0055c603          	lbu	a2,5(a1)
    8000491c:	00500713          	li	a4,5
    80004920:	00c782a3          	sb	a2,5(a5)
    80004924:	00e68663          	beq	a3,a4,80004930 <__memmove+0xfc>
    80004928:	0065c703          	lbu	a4,6(a1)
    8000492c:	00e78323          	sb	a4,6(a5)
    80004930:	00813403          	ld	s0,8(sp)
    80004934:	01010113          	addi	sp,sp,16
    80004938:	00008067          	ret
    8000493c:	02061713          	slli	a4,a2,0x20
    80004940:	02075713          	srli	a4,a4,0x20
    80004944:	00e587b3          	add	a5,a1,a4
    80004948:	f0f574e3          	bgeu	a0,a5,80004850 <__memmove+0x1c>
    8000494c:	02069613          	slli	a2,a3,0x20
    80004950:	02065613          	srli	a2,a2,0x20
    80004954:	fff64613          	not	a2,a2
    80004958:	00e50733          	add	a4,a0,a4
    8000495c:	00c78633          	add	a2,a5,a2
    80004960:	fff7c683          	lbu	a3,-1(a5)
    80004964:	fff78793          	addi	a5,a5,-1
    80004968:	fff70713          	addi	a4,a4,-1
    8000496c:	00d70023          	sb	a3,0(a4)
    80004970:	fec798e3          	bne	a5,a2,80004960 <__memmove+0x12c>
    80004974:	00813403          	ld	s0,8(sp)
    80004978:	01010113          	addi	sp,sp,16
    8000497c:	00008067          	ret
    80004980:	02069713          	slli	a4,a3,0x20
    80004984:	02075713          	srli	a4,a4,0x20
    80004988:	00170713          	addi	a4,a4,1
    8000498c:	00e50733          	add	a4,a0,a4
    80004990:	00050793          	mv	a5,a0
    80004994:	0005c683          	lbu	a3,0(a1)
    80004998:	00178793          	addi	a5,a5,1
    8000499c:	00158593          	addi	a1,a1,1
    800049a0:	fed78fa3          	sb	a3,-1(a5)
    800049a4:	fee798e3          	bne	a5,a4,80004994 <__memmove+0x160>
    800049a8:	f89ff06f          	j	80004930 <__memmove+0xfc>

00000000800049ac <__putc>:
    800049ac:	fe010113          	addi	sp,sp,-32
    800049b0:	00813823          	sd	s0,16(sp)
    800049b4:	00113c23          	sd	ra,24(sp)
    800049b8:	02010413          	addi	s0,sp,32
    800049bc:	00050793          	mv	a5,a0
    800049c0:	fef40593          	addi	a1,s0,-17
    800049c4:	00100613          	li	a2,1
    800049c8:	00000513          	li	a0,0
    800049cc:	fef407a3          	sb	a5,-17(s0)
    800049d0:	fffff097          	auipc	ra,0xfffff
    800049d4:	b3c080e7          	jalr	-1220(ra) # 8000350c <console_write>
    800049d8:	01813083          	ld	ra,24(sp)
    800049dc:	01013403          	ld	s0,16(sp)
    800049e0:	02010113          	addi	sp,sp,32
    800049e4:	00008067          	ret

00000000800049e8 <__getc>:
    800049e8:	fe010113          	addi	sp,sp,-32
    800049ec:	00813823          	sd	s0,16(sp)
    800049f0:	00113c23          	sd	ra,24(sp)
    800049f4:	02010413          	addi	s0,sp,32
    800049f8:	fe840593          	addi	a1,s0,-24
    800049fc:	00100613          	li	a2,1
    80004a00:	00000513          	li	a0,0
    80004a04:	fffff097          	auipc	ra,0xfffff
    80004a08:	ae8080e7          	jalr	-1304(ra) # 800034ec <console_read>
    80004a0c:	fe844503          	lbu	a0,-24(s0)
    80004a10:	01813083          	ld	ra,24(sp)
    80004a14:	01013403          	ld	s0,16(sp)
    80004a18:	02010113          	addi	sp,sp,32
    80004a1c:	00008067          	ret

0000000080004a20 <console_handler>:
    80004a20:	fe010113          	addi	sp,sp,-32
    80004a24:	00813823          	sd	s0,16(sp)
    80004a28:	00113c23          	sd	ra,24(sp)
    80004a2c:	00913423          	sd	s1,8(sp)
    80004a30:	02010413          	addi	s0,sp,32
    80004a34:	14202773          	csrr	a4,scause
    80004a38:	100027f3          	csrr	a5,sstatus
    80004a3c:	0027f793          	andi	a5,a5,2
    80004a40:	06079e63          	bnez	a5,80004abc <console_handler+0x9c>
    80004a44:	00074c63          	bltz	a4,80004a5c <console_handler+0x3c>
    80004a48:	01813083          	ld	ra,24(sp)
    80004a4c:	01013403          	ld	s0,16(sp)
    80004a50:	00813483          	ld	s1,8(sp)
    80004a54:	02010113          	addi	sp,sp,32
    80004a58:	00008067          	ret
    80004a5c:	0ff77713          	andi	a4,a4,255
    80004a60:	00900793          	li	a5,9
    80004a64:	fef712e3          	bne	a4,a5,80004a48 <console_handler+0x28>
    80004a68:	ffffe097          	auipc	ra,0xffffe
    80004a6c:	6dc080e7          	jalr	1756(ra) # 80003144 <plic_claim>
    80004a70:	00a00793          	li	a5,10
    80004a74:	00050493          	mv	s1,a0
    80004a78:	02f50c63          	beq	a0,a5,80004ab0 <console_handler+0x90>
    80004a7c:	fc0506e3          	beqz	a0,80004a48 <console_handler+0x28>
    80004a80:	00050593          	mv	a1,a0
    80004a84:	00000517          	auipc	a0,0x0
    80004a88:	73c50513          	addi	a0,a0,1852 # 800051c0 <CONSOLE_STATUS+0x1b0>
    80004a8c:	fffff097          	auipc	ra,0xfffff
    80004a90:	afc080e7          	jalr	-1284(ra) # 80003588 <__printf>
    80004a94:	01013403          	ld	s0,16(sp)
    80004a98:	01813083          	ld	ra,24(sp)
    80004a9c:	00048513          	mv	a0,s1
    80004aa0:	00813483          	ld	s1,8(sp)
    80004aa4:	02010113          	addi	sp,sp,32
    80004aa8:	ffffe317          	auipc	t1,0xffffe
    80004aac:	6d430067          	jr	1748(t1) # 8000317c <plic_complete>
    80004ab0:	fffff097          	auipc	ra,0xfffff
    80004ab4:	3e0080e7          	jalr	992(ra) # 80003e90 <uartintr>
    80004ab8:	fddff06f          	j	80004a94 <console_handler+0x74>
    80004abc:	00001517          	auipc	a0,0x1
    80004ac0:	80450513          	addi	a0,a0,-2044 # 800052c0 <digits+0x78>
    80004ac4:	fffff097          	auipc	ra,0xfffff
    80004ac8:	a68080e7          	jalr	-1432(ra) # 8000352c <panic>
	...
