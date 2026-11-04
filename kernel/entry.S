        # qemu -kernel loads kernel at 0x80000000
        # every hart (cpu) is jumped there
        # kernel.ld makes this code
        # starts at 0x80000000
.section .text
.global _entry # makes entry a global variable
_entry: # * the starting point of everything
        # * setting up the stack, but for Nim
        # * stack0 will be declared in start.nim
        # * 4-KiB per cpu
        # * sp = stack0 + ((hartid + 1) * 4096)
        # ! This is the entirety of xv6's M-mode code.
        # ! It is very much tied to no-bios qemu, so xv6 will not
        # ! run on read hardware.
        la sp, stack0           // make top of stack
        li a0, 1024*4           // set up separation of 4096
        csrr a1, mhartid        // read CSR val (mhartid) into a1
        addi a1, a1, 1          // add 1 to id
        mul a0, a0, a1          // set up core start position
        add sp, sp, a0          // move sp to core stack store
        # jump to start() in start.nim
        call start
spin:
        j spin # infinite loop to catch when anything happens