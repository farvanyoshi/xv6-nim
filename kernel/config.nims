## Bare-metal RISC-V kernel. Nim loads this for anything compiled from kernel/.
import std/os
include "../riscv.nims"

configureRiscv(thisDir() / "kernel.ld")
switch("nimcache", thisDir() / ".." / "build" / "nimcache" / "kernel")
switch("out", thisDir() / ".." / "build" / "kernel.elf")
