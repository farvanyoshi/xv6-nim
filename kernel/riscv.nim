# which hart (core) is this?
proc r_mhartid(): uint64 {.inline.} =
    var x: uint64
    asm """
        csrr %0, mhartid
        : "=r" (`x`)
    """
    return x


# Machine Status Register, mstatus

const MSTATUS_MPP_MASK: uint64 = 3 shl 11
const MSTATUS_MPP_M: uint64 = 3 shl 11
const MSTATUS_MPP_S: uint64 = 1 shl 11
const MSTATUS_MPP_U: uint64 = 0 shl 11

proc r_mstatus(): uint64 {.inline.} =
    var x: uint64
    asm """
        csrr %0, mstatus
        : "=r" (`x`)
    """
    return x

proc w_mstatus(x: uint64) {.inline.} =
    asm """
        csrw mstatus, %0
        : "r" (`x`)
    """


# machine exception program counter, holds the
# instruction address to which a return from
# exception will go.
proc w_mepc(x: uint64) {.inline.} =
    asm """
        csrw mepc, %0
        : "r" (`x`)
    """


# Supervisor Status Register, sstatus