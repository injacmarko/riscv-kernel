.globl int_handler
.globl int_dispatch

int_handler:
    #save context
    call int_dispatch
    #load context
    sret