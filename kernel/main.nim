# This is just an example to get you started. A typical binary package
# uses this file as the main entry point of the application.

type
  TestStruct = object
    a: uint32
    b: uint64

proc add(a, b: uint32): uint32 =
  a + b



when isMainModule:
  let
    x = 10'u32
    y = 10'u32
  
  assert add(x, y) == 20

  var s: TestStruct
  s.a = 42
  s.b = 100

  assert s.a == 42
  assert s.b == 100
