## mkfs is a host tool: it builds the filesystem image, so compile it natively.
import std/os
switch("nimcache", thisDir() / ".." / "build" / "nimcache" / "mkfs")
switch("out", thisDir() / ".." / "build" / "mkfs")
