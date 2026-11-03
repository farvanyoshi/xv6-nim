# Package

version       = "0.1.0"
author        = "farvanyoshi"
description   = "A re-implementation of xv6 in Nim"
license       = "MIT"
srcDir        = "src"
bin           = @["xv6_nim"]


# Dependencies

requires "nim >= 2.4.0"


# Custom Tasks
task check, "Check Nim modules":
  exec "nim check --path:kernel/nim kernel/nim/string.nim"

task kernel, "Build the xv6 kernel":
  exec "make kernel"

task qemu, "Run xv6 in QEMU":
  exec "make qemu"

task test, "Run project tests":
  exec "make test"