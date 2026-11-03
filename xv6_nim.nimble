# Package

version       = "0.1.0"
author        = "farvanyoshi"
description   = "A re-implementation of xv6 in Nim"
license       = "MIT"

# Dependencies

requires "nim >= 2.4.0"

# Layout (mirrors xv6-original):
#   kernel/  -> build/kernel.elf
#   user/    -> build/user/_<name>   (every user/<name>.nim except the library modules below)
#   mkfs/    -> build/mkfs           (host tool)
#   fs.img   -> build/fs.img         (mkfs + README.md if present + user programs)

import std/[os, strutils]

const
  # Modules linked into every user program rather than built as programs themselves.
  userLibs = ["ulib", "usys", "printf", "umalloc", "user", "panicoverride"]
  cpus = "3"
  qemuBase = "qemu-system-riscv64 -machine virt -bios none -kernel build/kernel.elf -m 128M -nographic" &
             " -global virtio-mmio.force-legacy=false" &
             " -drive file=build/fs.img,if=none,format=raw,id=x0" &
             " -device virtio-blk-device,drive=x0,bus=virtio-mmio-bus.0"

proc userPrograms(): seq[string] =
  for f in listFiles("user"):
    let (_, name, ext) = splitFile(f)
    if ext == ".nim" and name notin userLibs:
      result.add name

proc buildKernel() =
  exec "nim c kernel/main.nim"

proc buildMkfs() =
  exec "nim c mkfs/mkfs.nim"

proc buildUser() =
  for p in userPrograms():
    exec "nim c --out:build/user/_" & p & " --nimcache:build/nimcache/user/" & p &
         " user/" & p & ".nim"

proc buildFs() =
  buildMkfs()
  buildUser()
  var cmd = "build/mkfs build/fs.img"
  if fileExists("README.md"): cmd &= " README.md"
  for p in userPrograms(): cmd &= " build/user/_" & p
  exec cmd

# Tasks (run from the project root: `nimble <task>`)

task kernel, "Build build/kernel.elf":
  buildKernel()

task mkfs, "Build the host mkfs tool":
  buildMkfs()

task user, "Build every user program in user/":
  buildUser()

task fs, "Build build/fs.img (mkfs + user programs)":
  buildFs()

task all, "Build kernel and fs.img":
  buildKernel()
  buildFs()

task qemu, "Build everything and run in QEMU (exit: Ctrl-A then X)":
  buildKernel()
  buildFs()
  exec qemuBase & " -smp " & cpus

task debug, "Build everything, run QEMU paused for a debugger on :1234":
  buildKernel()
  buildFs()
  exec qemuBase & " -smp 1 -S -gdb tcp::1234"

task lldb, "Attach lldb to the QEMU started by `nimble debug` (run in a 2nd terminal)":
  exec "lldb build/kernel.elf -o 'gdb-remote localhost:1234'"

task clean, "Remove build/":
  rmDir "build"
