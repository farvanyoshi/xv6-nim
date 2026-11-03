OUTPUT_ARCH( "riscv" )
ENTRY( _entry )

/*
 * I have no idea about anything that's going on,
 * so the documentation/comments will probably be way too much.
 * However, hopefully that means I'll actually understand the codebase.
 * I REFUSE TO USE AI CODE IN THIS PROJECT! (only to learn how things work)
 */

SECTIONS
{
    /*
     * entry.S / _entry needs to start at 0x80000000
     * which is where qemu's kernel starts
     */
    . = 0x80000000;

    /*
     * Linker scripts have four main sections.
     * Here is the text section linking, which contains all the code.
     */
    .text : {
        /* _entry starts everything, and entry.o is the object file with it */
        kernel/entry.o(_entry)
        *(.text .text.*) /* compiler emits code as "text", so this places the rest after */
        . = ALIGN(0X1000); /* go to next 4KiB boundary (page) */
        /*
         _trampoline = .;
         *(trampsec)
         . = ALIGN(0x1000);
         ASSERT(. - _trampoline == 0x1000, "error: trampoline larger than one page");
         * This is the code for the "trampoline" that switches between user and kernel mode.
         * Since user mode won't be implemented for a while, it's commented out for now.
         * _trampoline marks the start of the section, then trampsec pulls the rest of the
         * code for it. Then it's pushed up to the next 4KiB boundary and verified that it
         * only used 1 page.
         */
         PROVIDE(etext = .); /* stores where the code ends */
    }

    /*
     * The next section, .rodata, contains all of the read-only global variables.
     * This is basically your unchanging global constants.
     */
    .rodata : {
        . = ALIGN(16); /* Everything has to be aligned on 4 byte boundaries i think */
        *(.srodata .srodata.*) /* s means for "small" data. I guess we don't care? */
        . = ALIGN(16);
        *(.rodata .rodata.*)
    }

    /*
     * .data stores the modifiable global variables. Otherwise, it's the same.
     */
    .data : {
        . = ALIGN(16);
        *(.sdata .sdata.*)
        . = ALIGN(16);
        *(.data .data.*)
    }

    /*
     * .bss is for global variables that haven't been initialized yet.
     */
    .bss : {
        . = ALIGN(16);
        *(.sbss .sbss.*)
        . = ALIGN(16);
        *(.bss .bss.*)
    }

    PROVIDE(end = .); /* for marking end of file if needed */
}