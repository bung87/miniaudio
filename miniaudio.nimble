# Package

import std/os

version       = "0.1.2"
author        = "Jason Beetham, Christopher Arndt"
description   = "A Nim wrapper for miniaudio"
license       = "MIT"
srcDir        = "src"
binDir        = "bin"

when hostOS == "windows":
  const genFileName = "miniaudio_gen_windows.nim"
  const testBinName = "miniaudio_testwav.exe"
elif hostOS == "macosx":
  const genFileName = "miniaudio_gen_macos.nim"
  const testBinName = "miniaudio_testwav"
else:
  const genFileName = "miniaudio_gen_linux.nim"
  const testBinName = "miniaudio_testwav"

let
  wrapperPath = srcDir / genFileName
  modulePath = srcDir / "miniaudio.nim"
  testBinPath = binDir / testBinName

# Nimble parses this as INI metadata; use forward slashes on every platform.
skipFiles = @[binDir & "/" & testBinName]

# Dependencies

requires "nim >= 2.2"

taskrequires "generate_wrapper", "futhark"

task generate_wrapper, "Generate wrapper module with futhark":
  if not fileExists("src/miniaudio/miniaudio.c"):
    quit "miniaudio source not found. Can't continue."

  rmFile(wrapperPath)
  selfExec("compile -d:release -d:miniAudioUseFuthark --maxLoopIterationsVM:100000000 -o:" & testBinPath & " " & modulePath)
  selfExec("r --hints:off tools/normalize_gen.nim " & quoteShell(wrapperPath))
