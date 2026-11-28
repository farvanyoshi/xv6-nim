# Physical memory layout

# from xv6:
# * qemu -machine virt is set up like this,
# * based on qemu's hw/riscv/virt.c:
#
# * 00001000 -- boot ROM, provided by qemu
# * 02000000 -- CLINT
# * 0C000000 -- PLIC
# * 10000000 -- uart0
# * 10001000 -- virtio disk
# * 80000000 -- qemu's boot ROM loads the kernel here,
# *             then jumps here.
# * unused RAM after 80000000.

# * the kernel uses physical memory thus:
# * 80000000 -- entry.S, then kernel text and data
# * end -- start of kernel page allocation area
# * PHYSTOP -- end RAM used by the kernel

# UART registers go here in qemu:
const UART0: uint64 = 0x10000000
const UART0_IRQ: uint64 = 10

# virtio mmio interface
const VIRTIO0: uint64 = 0x10001000
const VIRTIO0_IRQ: uint64 = 1

# core-local interrupt controller (CLINT)
const CLINT_BASE: uint64 = 0x02000000
func CLINT (hart: uint64): uint64 {.inline.} = CLINT_BASE + (hart * 4)

# qemu puts platform-level interrupt controller (PLIC) here.
const PLIC: uint64 = 0x0c000000
const PLIC_PRIORITY: uint64 = PLIC + 0x0
const PLIC_PENDING: uint64 = PLIC + 0x1000
func PLIC_SENABLE(hart: uint64): uint64 {.inline.} =
    PLIC + 0x2080 + (hart * 0x100)
func PLIC_SPRIORITY(hart: uint64): uint64 {.inline.} =
    PLIC + 0x201000 + (hart * 0x2000)
func PLIC_SCLAIM(hart: uint64): uint64 {.inline.} =
    PLIC + 0x201004 + (hart * 0x2000)

# kernel expects there to be RAM
# for use by the kernel and user pages
# from physical address 0x80000000 to PHYSTOP.
const KERNBASE: uint64 = 0x80000000u64
const PHYSTOP: uint64 = KERNBASE + (128 * 1024 * 1024)

# map the trampoline page to the highest address,
# in both user and kernel space
const TRAMPOLINE: uint64