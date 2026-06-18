    .text
    .global trap_vector
trap_vector:
    # swap current sp with the trap_stack_top

    # allocate trap frame (124 bytes = save 30 registers)
    addi sp, sp, -124

    # save general purpose registers before trap handling
    sw x1, 116(sp)    # ra
    sw x3, 112(sp)    # gp
    sw x4, 108(sp)    # tp
    sw x5, 104(sp)    # t0
    sw x6, 100(sp)    # t1
    sw x7, 96(sp)    # t2
    sw x8, 92(sp)    # s0
    sw x9, 88(sp)    # s1
    sw x10, 84(sp)    # a0
    sw x11, 80(sp)    # a1
    sw x12, 76(sp)    # a2
    sw x13, 72(sp)    # a3
    sw x14, 68(sp)    # a4
    sw x15, 64(sp)    # a5
    sw x16, 60(sp)    # a6
    sw x17, 56(sp)    # a7
    sw x18, 52(sp)    # s2
    sw x19, 48(sp)    # s3
    sw x20, 44(sp)    # s4
    sw x21, 40(sp)    # s5
    sw x22, 36(sp)    # s6
    sw x23, 32(sp)    # s7
    sw x24, 28(sp)    # s8
    sw x25, 24(sp)    # s9
    sw x26, 20(sp)    # s10
    sw x27, 16(sp)    # s11
    sw x28, 12(sp)    # t3
    sw x29, 8(sp)    # t4
    sw x30, 4(sp)    # t5
    sw x31, 0(sp)    # t6

    csrr x5, mepc
    sw x5, 120(sp)

    csrr a0, mcause # save the cause of the trap in the a0 register
    addi a1, sp, 0

    call trap_handler

    addi sp, a0, 0

    # restore saved registers
    lw x5, 120(sp)
    csrw mepc, x5

    lw x1, 116(sp)    # ra
    lw x3, 112(sp)    # gp
    lw x4, 108(sp)    # tp
    lw x5, 104(sp)    # t0
    lw x6, 100(sp)    # t1
    lw x7, 96(sp)    # t2
    lw x8, 92(sp)    # s0
    lw x9, 88(sp)    # s1
    lw x10, 84(sp)    # a0
    lw x11, 80(sp)    # a1
    lw x12, 76(sp)    # a2
    lw x13, 72(sp)    # a3
    lw x14, 68(sp)    # a4
    lw x15, 64(sp)    # a5
    lw x16, 60(sp)    # a6
    lw x17, 56(sp)    # a7
    lw x18, 52(sp)    # s2
    lw x19, 48(sp)    # s3
    lw x20, 44(sp)    # s4
    lw x21, 40(sp)    # s5
    lw x22, 36(sp)    # s6
    lw x23, 32(sp)    # s7
    lw x24, 28(sp)    # s8
    lw x25, 24(sp)    # s9
    lw x26, 20(sp)    # s10
    lw x27, 16(sp)    # s11
    lw x28, 12(sp)    # t3
    lw x29, 8(sp)    # t4
    lw x30, 4(sp)    # t5
    lw x31, 0(sp)    # t6

    addi sp, sp, 124

    mret
