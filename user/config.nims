## User programs: RISC-V, linked at address 0 with user.ld. The nimble `user` task
## passes --out/--nimcache per program, so only the shared settings go here.
import std/os
include "../riscv.nims"

configureRiscv(thisDir() / "user.ld")
