# Build notes

Run from `xv6-nim/` with `nimble <task>`.

| Task | Does |
|---|---|
| `kernel` | build `build/kernel.elf` |
| `mkfs` | build host tool `build/mkfs` |
| `user` | build each `user/<name>.nim` → `build/user/_<name>` |
| `fs` | mkfs + user programs → `build/fs.img` |
| `all` | kernel + fs.img |
| `qemu` | build all, boot in QEMU (exit: Ctrl-A X) |
| `debug` | same, paused for debugger on `:1234` |
| `lldb` | attach lldb (2nd terminal) |
| `clean` | remove `build/` |

## Layout

```
kernel/   bare-metal RISC-V -> kernel.elf   (kernel.ld, config.nims)
user/     RISC-V programs                   (user.ld, config.nims)
mkfs/     native host tool                  (config.nims)
riscv.nims  RISC-V settings shared by kernel/ and user/
build/    all output (gitignored)
```

## Rules

- Every `user/*.nim` is built as a program, except library modules listed in `userLibs` in `xv6_nim.nimble` (`ulib`, `usys`, `printf`, `umalloc`, `user`, `panicoverride`). Add new library modules there.
- `fs.img` includes `README.md` (project root) if present.
- `kernel/` and `user/` each need a `panicoverride.nim` (`rawoutput` + `panic`), or compile fails.

## TODO

- `mkfs/mkfs.nim` is a stub.
- `initcode` embedding into the kernel is not set up.
