.globl int_handler
.globl int_dispatch

int_handler:
    #save context
    call int_dispatch
    csrr t0, sepc
    addi t0, t0, 4
    csrw sepc, t0
    #load context
    sret