#!/usr/bin/env bash

set -e

echo "=== Host toolchain ==="

for tool in git make gcc gdb; do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "[OK] $tool"
    else
        echo "[MISSING] $tool"
    fi
done

echo
echo "=== RISC-V toolchain ==="

for tool in \
    riscv64-linux-gnu-gcc \
    riscv64-linux-gnu-ld \
    riscv64-linux-gnu-objdump
do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "[OK] $tool"
    else
        echo "[MISSING] $tool"
    fi
done

echo
echo "=== Emulator ==="

if command -v qemu-system-riscv64 >/dev/null 2>&1; then
    echo "[OK] QEMU"
else
    echo "[MISSING] QEMU"
fi

echo
echo "=== Nim ==="

if command -v nim >/dev/null 2>&1; then
    nim --version
else
    echo "[MISSING] Nim"
fi

if command -v nimble >/dev/null 2>&1; then
    nimble --version
else
    echo "[MISSING] Nimble"
fi

echo
echo "=== Check complete ==="