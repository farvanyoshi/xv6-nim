## Shared RISC-V bare-metal settings for kernel/ and user/.
## Usage from a config.nims:  include "../riscv.nims" ; configureRiscv(linkerScript)
## Paths (linker script, outputs) are set by the caller.

const
  triple = "riscv64-unknown-elf"
  # rv64imac: no F/D (floating point), so no FPU state to manage. medany lets code
  # live at high addresses.
  arch = "--target=" & triple & " -march=rv64imac_zicsr_zifencei -mabi=lp64 -mcmodel=medany"

proc configureRiscv*(linkerScript: string) =
  # --- Target: no OS, no libc, no allocator, no threads ---
  switch("cpu", "riscv64")
  switch("os", "standalone")
  switch("mm", "none")
  switch("threads", "off")
  switch("panics", "on")        # panics call a hook you provide instead of raising
  switch("exceptions", "goto")  # no setjmp/C++ exceptions
  switch("noMain", "on")        # we provide the entry point, not C main()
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
         " -Wl,-T," & linkerScript)
