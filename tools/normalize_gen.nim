## Normalize futhark-generated C bindings into plain Nim primitive types.
##
## Futhark 0.16 maps C primitive typedefs to Nim's `cint`/`cuint`/`cfloat`
## types. Because the generated code uses guarded type aliases, proc types
## declared with those aliases are not compatible with callback procs written
## using the exported public aliases (e.g. `ma_uint32`) in Nim 2.2. Replacing
## the C primitive aliases with their fixed-size Nim equivalents fixes proc
## type matching. `long` is the only type whose width depends on the target OS.

import std/os

const isWindows = hostOS == "windows"

proc normalize(content: string): string =
  result = newStringOfCap(content.len)
  var i = 0
  while i < content.len:
    if content[i] in {'a'..'z', 'A'..'Z', '_'}:
      let start = i
      inc i
      while i < content.len and content[i] in {'a'..'z', 'A'..'Z', '0'..'9', '_'}:
        inc i
      let word = content[start ..< i]
      case word
      of "cint": result.add "int32"
      of "cuint": result.add "uint32"
      of "cshort": result.add "int16"
      of "cushort": result.add "uint16"
      of "clong": result.add(if isWindows: "int32" else: "int64")
      of "culong": result.add(if isWindows: "uint32" else: "uint64")
      of "clonglong": result.add "int64"
      of "culonglong": result.add "uint64"
      of "cschar": result.add "int8"
      of "cchar": result.add "char"
      of "cuchar": result.add "uint8"
      of "cfloat": result.add "float32"
      of "cdouble": result.add "float64"
      of "csize_t": result.add "uint"
      else: result.add word
    else:
      result.add content[i]
      inc i

proc main() =
  if paramCount() != 1:
    quit "usage: normalize_gen <generated-wrapper.nim>"
  let path = paramStr(1)
  writeFile(path, normalize(readFile(path)))

when isMainModule:
  main()
