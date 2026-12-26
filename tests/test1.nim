import std/[os, unittest]

import miniaudio

const
  testsDir = currentSourcePath.parentDir
  testWav = testsDir / "testdata" / "test.wav"

{.compile: testsDir / "abi_probe.c".}

proc maAbiSizeof(name: cstring): csize_t {.importc: "ma_abi_sizeof", cdecl.}
proc maAbiOffsetof(structName, field: cstring): csize_t {.importc: "ma_abi_offsetof", cdecl.}

var
  callbackCalls = 0
  callbackFrames = 0

proc testDataCallback(
    pDevice: ptr ma_device,
    pOutput: pointer,
    pInput: pointer,
    frameCount: ma_uint32
  ) {.cdecl.} =
  {.cast(gcsafe).}:
    inc callbackCalls
    callbackFrames += frameCount.int
    if pOutput != nil:
      let outp = cast[ptr UncheckedArray[float32]](pOutput)
      for i in 0 ..< frameCount.int * 2:
        outp[i] = 0.0'f32

proc testNotificationCallback(pNotification: ptr ma_device_notification) {.cdecl.} =
  discard pNotification

proc testEnumerationCallback(
    deviceType: ma_device_type,
    pInfo: ptr ma_device_info,
    pUserData: pointer
  ): ma_device_enumeration_result {.cdecl.} =
  discard pUserData
  discard pInfo
  discard deviceType
  MA_DEVICE_ENUMERATION_CONTINUE

proc nullBackendConfig(): ma_device_backend_config =
  ma_device_backend_config_init(ma_device_backend_null, nil)

proc newTestEngine(): AudioEngine =
  var cfg = ma_engine_config_init()
  cfg.noDevice = MA_TRUE
  cfg.channels = 2
  cfg.sampleRate = 48000
  AudioEngine.new(cfg)

suite "ABI layout":
  test "Nim struct sizes match C":
    template checkSize(T: typed, name: string) =
      let cSize = maAbiSizeof(name)
      check cSize != csize_t.high
      check csize_t(sizeof(T)) == cSize

    checkSize(ma_device, "ma_device")
    checkSize(ma_context, "ma_context")
    checkSize(ma_log, "ma_log")
    checkSize(ma_mutex, "ma_mutex")
    checkSize(ma_thread, "ma_thread")
    checkSize(ma_device_op_queue, "ma_device_op_queue")
    checkSize(ma_device_op_completion_event, "ma_device_op_completion_event")
    checkSize(ma_device_config, "ma_device_config")
    checkSize(ma_context_config, "ma_context_config")
    checkSize(ma_device_info, "ma_device_info")
    checkSize(ma_device_id, "ma_device_id")
    checkSize(ma_engine, "ma_engine")
    checkSize(ma_sound, "ma_sound")
    checkSize(ma_sound_config, "ma_sound_config")
    checkSize(ma_resampler_config, "ma_resampler_config")
    checkSize(ma_resampler, "ma_resampler")
    checkSize(ma_data_converter, "ma_data_converter")
    checkSize(ma_allocation_callbacks, "ma_allocation_callbacks")

  test "Nim field offsets match C":
    template checkOffset(NimStruct: typed, nimField: untyped, cStruct, cField: string) =
      let cOffset = maAbiOffsetof(cStruct, cField)
      check cOffset != csize_t.high
      check csize_t(offsetOf(NimStruct, nimField)) == cOffset

    checkOffset(ma_device, pContext, "ma_device", "pContext")
    checkOffset(ma_device, type_field, "ma_device", "type")
    checkOffset(ma_device, sampleRate, "ma_device", "sampleRate")
    checkOffset(ma_device, state, "ma_device", "state")
    checkOffset(ma_device, onData, "ma_device", "onData")
    checkOffset(ma_device, onNotification, "ma_device", "onNotification")
    checkOffset(ma_device, pUserData, "ma_device", "pUserData")
    checkOffset(ma_device, pBackendState, "ma_device", "pBackendState")
    checkOffset(ma_device, opQueue, "ma_device", "opQueue")
    checkOffset(ma_device, opCompletionEvent, "ma_device", "opCompletionEvent")
    checkOffset(ma_device, audioThread, "ma_device", "audioThread")
    checkOffset(ma_device, startStopLock, "ma_device", "startStopLock")
    checkOffset(ma_device, isOwnerOfContext, "ma_device", "isOwnerOfContext")
    checkOffset(ma_device, noClip, "ma_device", "noClip")
    checkOffset(ma_device, masterVolumeFactor, "ma_device", "masterVolumeFactor")
    checkOffset(ma_device, duplexRB, "ma_device", "duplexRB")
    checkOffset(ma_device, resampling, "ma_device", "resampling")
    checkOffset(ma_device, playback, "ma_device", "playback")
    checkOffset(ma_device, capture, "ma_device", "capture")
    checkOffset(ma_context, pVTable, "ma_context", "pVTable")
    checkOffset(ma_context, pBackendState, "ma_context", "pBackendState")
    checkOffset(ma_context, pLog, "ma_context", "pLog")
    checkOffset(ma_context, log, "ma_context", "log")
    checkOffset(ma_context, threadPriority, "ma_context", "threadPriority")
    checkOffset(ma_context, threadStackSize, "ma_context", "threadStackSize")
    checkOffset(ma_context, pUserData, "ma_context", "pUserData")
    checkOffset(ma_context, allocationCallbacks, "ma_context", "allocationCallbacks")
    checkOffset(ma_context, deviceEnumLock, "ma_context", "deviceEnumLock")
    checkOffset(ma_context, pDeviceInfos, "ma_context", "pDeviceInfos")
    checkOffset(ma_engine_config, pContext, "ma_engine_config", "pContext")
    checkOffset(ma_engine_config, pDevice, "ma_engine_config", "pDevice")
    checkOffset(ma_engine_config, dataCallback, "ma_engine_config", "dataCallback")
    checkOffset(ma_engine_config, noDevice, "ma_engine_config", "noDevice")
    checkOffset(ma_sound, engineNode, "ma_sound", "engineNode")
    checkOffset(ma_sound, pDataSource, "ma_sound", "pDataSource")
    when defined(windows):
      checkOffset(ma_context, win32, "ma_context", "win32")

suite "callbacks":
  test "callback types are compatible with miniaudio":
    let dataCb: ma_device_data_proc = testDataCallback
    let notificationCb: ma_device_notification_proc = testNotificationCallback
    let enumCb: ma_enum_devices_callback_proc = testEnumerationCallback
    check dataCb != nil
    check notificationCb != nil
    check enumCb != nil

  test "null backend device invokes data callback":
    var context: ma_context
    var backends = [nullBackendConfig()]
    check ma_context_init(backends[0].addr, 1'u32, nil, context.addr) == MA_SUCCESS
    defer:
      discard ma_context_uninit(context.addr)

    var config = ma_device_config_init(ma_device_type_playback)
    config.playback.format = ma_format_f32
    config.playback.channels = 2
    config.sampleRate = 48000
    config.periodSizeInFrames = 480
    config.dataCallback = testDataCallback
    config.notificationCallback = testNotificationCallback

    callbackCalls = 0
    callbackFrames = 0

    var device: ma_device
    check ma_device_init(context.addr, config.addr, device.addr) == MA_SUCCESS
    defer:
      ma_device_uninit(device.addr)

    check ma_device_start(device.addr) == MA_SUCCESS
    sleep(150)
    check ma_device_is_started(device.addr)
    check ma_device_stop(device.addr) == MA_SUCCESS

    check callbackCalls > 0
    check callbackFrames > 0

suite "high-level wrapper":
  test "engine runs without a device and sound methods work":
    let engine = newTestEngine()
    check engine != nil

    check testWav.fileExists
    let sound = loadSoundFromFile(engine, testWav, {SoundFlag.noPitch, SoundFlag.noSpatialization})
    check sound != nil

    # Regression test: noPitch must not be mapped to MA_SOUND_FLAG_LOOPING.
    check not sound.looping
    check not sound.spatial
    check sound.length > 0.0'f32
    check sound.cursor >= 0.0'f32

    sound.looping = true
    check sound.looping
    sound.spatial = true
    check sound.spatial

    sound.volume = 0.5'f32
    check sound.volume == 0.5'f32
    sound.pitch = 1.25'f32
    check sound.pitch == 1.25'f32

    sound.start()
    sound.stop()

    let duplicate = engine.duplicate(sound)
    check duplicate != nil
    check duplicate.length > 0.0'f32

    let loopingSound = loadSoundFromFile(engine, testWav, {SoundFlag.looping})
    check loopingSound.looping

  test "empty sound path raises MiniAudioError":
    let engine = newTestEngine()
    expect MiniAudioError:
      discard loadSoundFromFile(engine, "", SoundFlags({}))

  test "listener API works":
    type Vec3f = tuple[x, y, z: float32]
    let engine = newTestEngine()

    var listeners: seq[Listener]
    for listener in listenerIter(engine):
      listeners.add listener
    check listeners.len == 1

    let listener = Listener(0)
    engine.setListenerPos(listener, (x: 1.0'f32, y: 2.0'f32, z: 3.0'f32))
    let pos = getListenerPos[Vec3f](engine, listener)
    check pos == (x: 1.0'f32, y: 2.0'f32, z: 3.0'f32)

    engine.setListenerDir(listener, (x: 0.0'f32, y: 0.0'f32, z: -1.0'f32))
    let dir = getListenerDir[Vec3f](engine, listener)
    check dir == (x: 0.0'f32, y: 0.0'f32, z: -1.0'f32)

    engine.setEnabled(listener, false)
    check not engine.enabled(listener)
    engine.setEnabled(listener, true)
    check engine.enabled(listener)

    engine.volume = 0.25'f32
