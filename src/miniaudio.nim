import std/os

const
  srcDir = currentSourcePath.parentDir
  miniaudioDir = srcDir / "miniaudio"

when defined(windows):
  const genFileName = "miniaudio_gen_windows.nim"
elif defined(macosx):
  const genFileName = "miniaudio_gen_macos.nim"
else:
  const genFileName = "miniaudio_gen_linux.nim"

const futharkOutputPath = srcDir / genFileName

when defined miniAudioUseFuthark:
  import std/strutils
  import futhark

  when defined(macosx):
    const macSdkPath = staticExec("xcrun --show-sdk-path").strip()
    importc:
      outputPath futharkOutputPath
      path miniaudioDir
      compilerarg("--sysroot=" & macSdkPath)
      "miniaudio.h"
  else:
    importc:
      outputPath futharkOutputPath
      path miniaudioDir
      "miniaudio.h"
else:
  when defined(windows):
    include miniaudio_gen_windows
  elif defined(macosx):
    include miniaudio_gen_macos
  else:
    include miniaudio_gen_linux

when not defined(nimsuggest):
  {.compile: miniaudioDir / "miniaudio.c".}
  when defined(linux) or defined(android):
    {.passL: "-lpthread -lm -ldl".}
  elif defined(posix) and not defined(macosx):
    {.passL: "-lpthread -lm".}

import std/typetraits

type
  Listener* = distinct uint32
  TAudioEngine = object of maEngine
    initialized: bool
  AudioEngine* = ref TAudioEngine
  AudioResult* = maResult
  TSound = object of maSound
    initialized: bool
  Sound* = ref TSound
  SoundGroup* = distinct ptr maSoundGroup
  MiniAudioError* = object of CatchableError

  Vec3 = concept v
    v.x is float32
    v.y is float32
    v.z is float32
    v.x = 3f32
    v.y = 3f32
    v.z = 3f32

  SoundFlag* = enum
    stream
    decode
    async
    waitInit
    noDefaultAttachment ## Do not attach to the endpoint by default. Useful for when setting up nodes in a complex graph system.
    noPitch ## Disable pitch shifting with ma_sound_set_pitch() and ma_sound_group_set_pitch(). This is an optimization.
    noSpatialization
    unknownLength
    looping
  SoundFlags* = set[SoundFlag]

proc `=destroy`(engine: TAudioEngine) =
  if engine.initialized:
    maEngineUninit(engine.addr)

proc `=destroy`(sound: TSound) =
  if sound.initialized:
    maSoundUninit(sound.addr)

template wrapError(body: typed) =
  let res = body
  if res != MaSuccess:
    raise newException(MiniAudioError, $res)

proc toMaSoundFlags(flags: SoundFlags): uint32 =
  template addFlag(flag: SoundFlag, cFlag: untyped) =
    if flag in flags:
      result = result or cast[uint32](cFlag)
  addFlag(stream, MA_SOUND_FLAG_STREAM)
  addFlag(decode, MA_SOUND_FLAG_DECODE)
  addFlag(async, MA_SOUND_FLAG_ASYNC)
  addFlag(waitInit, MA_SOUND_FLAG_WAIT_INIT)
  addFlag(unknownLength, MA_SOUND_FLAG_UNKNOWN_LENGTH)
  addFlag(looping, MA_SOUND_FLAG_LOOPING)
  addFlag(noDefaultAttachment, MA_SOUND_FLAG_NO_DEFAULT_ATTACHMENT)
  addFlag(noPitch, MA_SOUND_FLAG_NO_PITCH)
  addFlag(noSpatialization, MA_SOUND_FLAG_NO_SPATIALIZATION)

converter toMaEnginePtr*(s: AudioEngine): ptr maEngine = cast[ptr maEngine](s)

proc `$`*(listener: Listener): string {.borrow.}

converter toMaBool*(b: bool): mauint32 = mauint32(b)
converter fromMaBool*(i: mauint32): bool = bool(i)

iterator listenerIter*(engine: AudioEngine): Listener =
  for i in 0'u32 ..< engine.maEngineGetListenerCount:
    yield Listener(i)

proc getListenerPos*[T: Vec3](engine: AudioEngine, listener: Listener): T =
  mixin `x=`, `y=`, `z=`
  var pos = engine.maEngineListenerGetPosition(uint32 listener)
  result.x = pos.x
  result.y = pos.y
  result.z = pos.z

proc setListenerPos*(engine: AudioEngine, listener: Listener, pos: Vec3) =
  mixin `x`, `y`, `z`
  engine.maEngineListenerSetPosition(uint32 listener, pos.x, pos.y, pos.z)

proc enabled*(engine: AudioEngine, listener: Listener): bool =
  engine.maEngineListenerIsEnabled(listener.distinctBase)

proc setEnabled*(engine: AudioEngine, listener: Listener, val: bool) =
  engine.maEngineListenerSetEnabled(listener.distinctBase, val)

proc getListenerDir*[T: Vec3](engine: AudioEngine, listener: Listener): T =
  mixin `x=`, `y=`, `z=`
  var pos = engine.maEngineListenerGetDirection(uint32 listener)
  result.x = pos.x
  result.y = pos.y
  result.z = pos.z

proc setListenerDir*(engine: AudioEngine, listener: Listener, pos: Vec3) =
  mixin `x`, `y`, `z`
  engine.maEngineListenerSetDirection(uint32 listener, pos.x, pos.y, pos.z)

proc `volume=`*(engine: AudioEngine, volume: float32) =
  wrapError engine.maEngineSetVolume(volume)

converter toMaSoundPtr*(s: Sound): ptr maSound = cast[ptr maSound](s)

proc new*(_: typedesc[AudioEngine]): AudioEngine =
  new result
  wrapError maEngineInit(nil, result)
  result.initialized = true

proc new*(_: typedesc[AudioEngine], config: ma_engine_config): AudioEngine =
  var config = config
  new result
  wrapError maEngineInit(config.addr, result)
  result.initialized = true

proc playSound*(engine: AudioEngine, path: string, group: SoundGroup = SoundGroup(nil)) =
  wrapError maEnginePlaySound(engine, path.cstring, group.distinctBase)

proc loadSoundFromFile*(engine: AudioEngine, path: openArray[char], flags = SoundFlags({})): Sound =
  if path.len == 0:
    raise newException(MiniAudioError, "cannot load a sound from an empty path")
  var filePath = newString(path.len)
  for i in 0 ..< path.len:
    filePath[i] = path[i]
  new result
  wrapError maSoundInitFromFile(engine, filePath.cstring, toMaSoundFlags(flags), nil, nil, result)
  result.initialized = true

proc looping*(sound: Sound): bool =
  sound.maSoundIsLooping()

proc `looping=`*(sound: Sound, isLooping: bool) =
  sound.maSoundSetLooping(isLooping)

proc spatial*(sound: Sound): bool =
  sound.maSoundIsSpatializationEnabled()

proc `spatial=`*(sound: Sound, enabled: bool) =
  sound.maSoundSetSpatializationEnabled(enabled)

proc start*(sound: Sound) =
  wrapError maSoundStart(sound)

proc stop*(sound: Sound) =
  wrapError maSoundStop(sound)

proc atEnd*(sound: Sound): bool =
  sound.maSoundAtEnd()

proc cursor*(sound: Sound): float32 =
  wrapError sound.maSoundGetCursorInSeconds(result.addr)

proc length*(sound: Sound): float32 =
  wrapError sound.maSoundGetLengthInSeconds(result.addr)

proc duplicate*(engine: AudioEngine, sound: Sound): Sound =
  assert sound != nil
  new result
  wrapError maSoundInitCopy(engine, sound, 0'u32, nil, nil, result)
  result.initialized = true

template setSound(name: untyped, t: typedesc) =
  proc name*(sound: Sound): t =
     sound.`maSoundGet name`()

  proc `name =`*(sound: Sound, val: t) =
    sound.`maSoundSet name`(val)

setSound(volume, float32)
setSound(pitch, float32)
setSound(pan, float32)
setSound(rolloff, float32)
setSound(minGain, float32)
setSound(maxGain, float32)
setSound(minDistance, float32)
setSound(maxDistance, float32)
setSound(dopplerFactor, float32)
setSound(panMode, maPanMode)

template setVec3s(name: untyped) =
  proc name*[T: Vec3](sound: Sound): T =
    mixin `x=`, `y=`, `z=`
    var pos = sound.`maSoundGet name`()
    result.x = pos.x
    result.y = pos.y
    result.z = pos.z

  proc `name =`*(sound: Sound, vec: Vec3) =
    mixin x, y, z
    sound.`maSoundSet name`(vec.x, vec.y, vec.z)

setVec3s(position)
setVec3s(direction)
setVec3s(velocity)

when isMainModule:
  type MyVec = tuple
    x, y, z: float32

  var
    engine = AudioEngine.new()
    sound = loadSoundFromFile(engine, "tests/testdata/test.wav")

  sound.looping = true
  sound.start()
  sound.position = (x: 10f, y: 10f, z: 0.1f)
  assert sound.position[: MyVec]() == (x: 10f, y: 10f, z: 0.1f)

  echo "Press Enter to quit..."
  discard stdin.readLine()
