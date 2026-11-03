# Apparently bare-metal Nim needs this to implement panic behavior
# Since exceptions can't be handled in bare-metal, they immediately panic
# Hence the need for this code
# For now, strings are immediately discarded and panics hang in an infinite loop
# TODO: implement proper panic handling and outputting of strings

{.push stack_trace: off, profiler: off.}

proc rawoutput(s: string) = discard

proc panic(s: string) {.noreturn.} =
    while true:
        discard

{.pop.}