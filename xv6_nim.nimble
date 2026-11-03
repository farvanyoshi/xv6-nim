# Package

version       = "0.1.0"
author        = "farvanyoshi"
description   = "A re-implementation of xv6 in Nim"
license       = "MIT"
srcDir        = "src"
bin           = @["xv6_nim"]
namedBin      = {"xv6_nim": "build/kernel.elf"}.toTable

# Dependencies

requires "nim >= 2.4.0"

# Tasks

const qemuCmd = "qemu-system-riscv64 -machine virt -bios none " &
                "-kernel build/kernel.elf -m 128M -smp 1 -nographic"

task qemu, "Build the kernel and run it in QEMU (exit: Ctrl-A then X)":
  exec "nimble build"
  exec qemuCmd

task debug, "Build, then run QEMU paused, waiting for a debugger on :1234":
  exec "nimble build"
  exec qemuCmd & " -S -gdb tcp::1234"

task lldb, "Attach lldb to the QEMU started by `nimble debug` (run in a 2nd terminal)":
  exec "lldb build/kernel.elf -o 'gdb-remote localhost:1234'"
