## Compiler/linker configuration for the bare-metal RISC-V kernel.
## Applies to every `nim c ...` and `nimble build` run in this directory.
## Run/debug tasks live in xv6_nim.nimble.

import std/os

const
  triple = "riscv64-unknown-elf"
  # rv64imac: no F/D (floating point), so no FPU state to manage. medany lets the
  # kernel live at 0x80000000.
  arch = "--target=" & triple & " -march=rv64imac_zicsr_zifencei -mabi=lp64 -mcmodel=medany"

# --- Target: no OS, no libc, no allocator, no threads ---
switch("cpu", "riscv64")
switch("os", "standalone")
switch("mm", "none")
switch("threads", "off")
switch("panics", "on")        # panics call a hook you provide instead of raising
switch("exceptions", "goto")  # no setjmp/C++ exceptions
switch("noMain", "on")        # we provide _entry, not C main()
switch("stackTrace", "off")
switch("lineTrace", "off")
switch("define", "noSignalHandler")

# --- Toolchain: clang cross-compiles, lld links ---
switch("cc", "clang")
switch("clang.exe", "clang")
switch("clang.linkerexe", "clang")
switch("clang.options.linker", "")  # drop Nim's default -ldl
switch("passC", arch & " -ffreestanding -fno-stack-protector -fno-pic -g")
switch("passL", arch & " -nostdlib -static -fuse-ld=lld" &
       " -Wl,-z,max-page-size=4096 -Wl,--gc-sections" &
       " -Wl,-T," & (thisDir() / "kernel.ld"))

# --- Outputs: keep everything out of the source tree ---
switch("nimcache", thisDir() / "build" / "nimcache")
switch("out", thisDir() / "build" / "kernel.elf")
switch("path", thisDir() / "src")

# begin Nimble config (version 2)
when withDir(thisDir(), system.fileExists("nimble.paths")):
  include "nimble.paths"
# end Nimble config
