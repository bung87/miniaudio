
{.warning[UnusedImport]: off.}
{.hint[XDeclaredButNotUsed]: off.}
from std / macros import hint, warning, newLit, getSize

from std / os import parentDir

when not declared(ownSizeOf):
  macro ownSizeof(x: typed): untyped =
    newLit(x.getSize)

type
  enum_ma_log_level_570425869* {.size: sizeof(uint32).} = enum
    MA_LOG_LEVEL_ERROR = 1, MA_LOG_LEVEL_WARNING = 2, MA_LOG_LEVEL_INFO = 3,
    MA_LOG_LEVEL_DEBUG = 4
type
  enum_ma_channel_position_570425875* {.size: sizeof(uint32).} = enum
    MA_CHANNEL_NONE = 0, MA_CHANNEL_MONO = 1, MA_CHANNEL_FRONT_LEFT = 2,
    MA_CHANNEL_FRONT_RIGHT = 3, MA_CHANNEL_FRONT_CENTER = 4, MA_CHANNEL_LFE = 5,
    MA_CHANNEL_BACK_LEFT = 6, MA_CHANNEL_BACK_RIGHT = 7,
    MA_CHANNEL_FRONT_LEFT_CENTER = 8, MA_CHANNEL_FRONT_RIGHT_CENTER = 9,
    MA_CHANNEL_BACK_CENTER = 10, MA_CHANNEL_SIDE_LEFT = 11,
    MA_CHANNEL_SIDE_RIGHT = 12, MA_CHANNEL_TOP_CENTER = 13,
    MA_CHANNEL_TOP_FRONT_LEFT = 14, MA_CHANNEL_TOP_FRONT_CENTER = 15,
    MA_CHANNEL_TOP_FRONT_RIGHT = 16, MA_CHANNEL_TOP_BACK_LEFT = 17,
    MA_CHANNEL_TOP_BACK_CENTER = 18, MA_CHANNEL_TOP_BACK_RIGHT = 19,
    MA_CHANNEL_AUX_0 = 20, MA_CHANNEL_AUX_1 = 21, MA_CHANNEL_AUX_2 = 22,
    MA_CHANNEL_AUX_3 = 23, MA_CHANNEL_AUX_4 = 24, MA_CHANNEL_AUX_5 = 25,
    MA_CHANNEL_AUX_6 = 26, MA_CHANNEL_AUX_7 = 27, MA_CHANNEL_AUX_8 = 28,
    MA_CHANNEL_AUX_9 = 29, MA_CHANNEL_AUX_10 = 30, MA_CHANNEL_AUX_11 = 31,
    MA_CHANNEL_AUX_12 = 32, MA_CHANNEL_AUX_13 = 33, MA_CHANNEL_AUX_14 = 34,
    MA_CHANNEL_AUX_15 = 35, MA_CHANNEL_AUX_16 = 36, MA_CHANNEL_AUX_17 = 37,
    MA_CHANNEL_AUX_18 = 38, MA_CHANNEL_AUX_19 = 39, MA_CHANNEL_AUX_20 = 40,
    MA_CHANNEL_AUX_21 = 41, MA_CHANNEL_AUX_22 = 42, MA_CHANNEL_AUX_23 = 43,
    MA_CHANNEL_AUX_24 = 44, MA_CHANNEL_AUX_25 = 45, MA_CHANNEL_AUX_26 = 46,
    MA_CHANNEL_AUX_27 = 47, MA_CHANNEL_AUX_28 = 48, MA_CHANNEL_AUX_29 = 49,
    MA_CHANNEL_AUX_30 = 50, MA_CHANNEL_AUX_31 = 51,
    MA_CHANNEL_POSITION_COUNT = 52
when not declared(MA_CHANNEL_LEFT):
  const
    MA_CHANNEL_LEFT* = enum_ma_channel_position_570425875.MA_CHANNEL_FRONT_LEFT
else:
  static :
    hint("Declaration of " & "MA_CHANNEL_LEFT" &
        " already exists, not redeclaring")
when not declared(MA_CHANNEL_RIGHT):
  const
    MA_CHANNEL_RIGHT* = enum_ma_channel_position_570425875.MA_CHANNEL_FRONT_RIGHT
else:
  static :
    hint("Declaration of " & "MA_CHANNEL_RIGHT" &
        " already exists, not redeclaring")
type
  enum_ma_result_570425879* {.size: sizeof(int32).} = enum
    MA_FAILED_TO_STOP_BACKEND_DEVICE = -403,
    MA_FAILED_TO_START_BACKEND_DEVICE = -402,
    MA_FAILED_TO_OPEN_BACKEND_DEVICE = -401, MA_FAILED_TO_INIT_BACKEND = -400,
    MA_DEVICE_NOT_STOPPED = -303, MA_DEVICE_NOT_STARTED = -302,
    MA_DEVICE_ALREADY_INITIALIZED = -301, MA_DEVICE_NOT_INITIALIZED = -300,
    MA_BACKEND_NOT_ENABLED = -208, MA_LOOP = -207,
    MA_INVALID_DEVICE_CONFIG = -206, MA_API_NOT_FOUND = -205,
    MA_NO_DEVICE = -204, MA_NO_BACKEND = -203,
    MA_SHARE_MODE_NOT_SUPPORTED = -202, MA_DEVICE_TYPE_NOT_SUPPORTED = -201,
    MA_FORMAT_NOT_SUPPORTED = -200, MA_CRC_MISMATCH = -100,
    MA_MEMORY_ALREADY_MAPPED = -52, MA_CANCELLED = -51, MA_IN_PROGRESS = -50,
    MA_NO_HOST = -49, MA_CONNECTION_REFUSED = -48, MA_NOT_CONNECTED = -47,
    MA_ALREADY_CONNECTED = -46, MA_CONNECTION_RESET = -45,
    MA_SOCKET_NOT_SUPPORTED = -44, MA_ADDRESS_FAMILY_NOT_SUPPORTED = -43,
    MA_PROTOCOL_FAMILY_NOT_SUPPORTED = -42, MA_PROTOCOL_NOT_SUPPORTED = -41,
    MA_PROTOCOL_UNAVAILABLE = -40, MA_BAD_PROTOCOL = -39, MA_NO_ADDRESS = -38,
    MA_NOT_SOCKET = -37, MA_NOT_UNIQUE = -36, MA_NO_NETWORK = -35,
    MA_TIMEOUT = -34, MA_INVALID_DATA = -33, MA_NO_DATA_AVAILABLE = -32,
    MA_BAD_MESSAGE = -31, MA_NO_MESSAGE = -30, MA_NOT_IMPLEMENTED = -29,
    MA_TOO_MANY_LINKS = -28, MA_DEADLOCK = -27, MA_BAD_PIPE = -26,
    MA_BAD_SEEK = -25, MA_BAD_ADDRESS = -24, MA_ALREADY_IN_USE = -23,
    MA_UNAVAILABLE = -22, MA_INTERRUPT = -21, MA_IO_ERROR = -20, MA_BUSY = -19,
    MA_NO_SPACE = -18, MA_AT_END = -17, MA_DIRECTORY_NOT_EMPTY = -16,
    MA_IS_DIRECTORY = -15, MA_NOT_DIRECTORY = -14, MA_NAME_TOO_LONG = -13,
    MA_PATH_TOO_LONG = -12, MA_TOO_BIG = -11, MA_INVALID_FILE = -10,
    MA_TOO_MANY_OPEN_FILES = -9, MA_ALREADY_EXISTS = -8, MA_DOES_NOT_EXIST = -7,
    MA_ACCESS_DENIED = -6, MA_OUT_OF_RANGE = -5, MA_OUT_OF_MEMORY = -4,
    MA_INVALID_OPERATION = -3, MA_INVALID_ARGS = -2, MA_ERROR = -1,
    MA_SUCCESS = 0
type
  enum_ma_stream_format_570425883* {.size: sizeof(uint32).} = enum
    ma_stream_format_pcm = 0
type
  enum_ma_stream_layout_570425887* {.size: sizeof(uint32).} = enum
    ma_stream_layout_interleaved = 0, ma_stream_layout_deinterleaved = 1
type
  enum_ma_dither_mode_570425891* {.size: sizeof(uint32).} = enum
    ma_dither_mode_none = 0, ma_dither_mode_rectangle = 1,
    ma_dither_mode_triangle = 2
type
  enum_ma_format_570425895* {.size: sizeof(uint32).} = enum
    ma_format_unknown = 0, ma_format_u8 = 1, ma_format_s16 = 2,
    ma_format_s24 = 3, ma_format_s32 = 4, ma_format_f32 = 5, ma_format_count = 6
type
  enum_ma_standard_sample_rate_570425899* {.size: sizeof(uint32).} = enum
    ma_standard_sample_rate_8000 = 8000, ma_standard_sample_rate_11025 = 11025,
    ma_standard_sample_rate_16000 = 16000,
    ma_standard_sample_rate_22050 = 22050,
    ma_standard_sample_rate_24000 = 24000,
    ma_standard_sample_rate_32000 = 32000,
    ma_standard_sample_rate_44100 = 44100,
    ma_standard_sample_rate_48000 = 48000,
    ma_standard_sample_rate_88200 = 88200,
    ma_standard_sample_rate_96000 = 96000,
    ma_standard_sample_rate_176400 = 176400,
    ma_standard_sample_rate_192000 = 192000,
    ma_standard_sample_rate_352800 = 352800,
    ma_standard_sample_rate_384000 = 384000
when not declared(ma_standard_sample_rate_min):
  const
    ma_standard_sample_rate_min* = enum_ma_standard_sample_rate_570425899.ma_standard_sample_rate_8000
else:
  static :
    hint("Declaration of " & "ma_standard_sample_rate_min" &
        " already exists, not redeclaring")
when not declared(ma_standard_sample_rate_max):
  const
    ma_standard_sample_rate_max* = enum_ma_standard_sample_rate_570425899.ma_standard_sample_rate_384000
else:
  static :
    hint("Declaration of " & "ma_standard_sample_rate_max" &
        " already exists, not redeclaring")
type
  enum_ma_channel_mix_mode_570425903* {.size: sizeof(uint32).} = enum
    ma_channel_mix_mode_rectangular = 0, ma_channel_mix_mode_simple = 1,
    ma_channel_mix_mode_custom_weights = 2
when not declared(ma_channel_mix_mode_default):
  const
    ma_channel_mix_mode_default* = enum_ma_channel_mix_mode_570425903.ma_channel_mix_mode_rectangular
else:
  static :
    hint("Declaration of " & "ma_channel_mix_mode_default" &
        " already exists, not redeclaring")
type
  enum_ma_standard_channel_map_570425914* {.size: sizeof(uint32).} = enum
    ma_standard_channel_map_microsoft = 0, ma_standard_channel_map_alsa = 1,
    ma_standard_channel_map_rfc3551 = 2, ma_standard_channel_map_flac = 3,
    ma_standard_channel_map_vorbis = 4, ma_standard_channel_map_sound4 = 5,
    ma_standard_channel_map_sndio = 6
when not declared(ma_standard_channel_map_webaudio):
  const
    ma_standard_channel_map_webaudio* = enum_ma_standard_channel_map_570425914.ma_standard_channel_map_flac
else:
  static :
    hint("Declaration of " & "ma_standard_channel_map_webaudio" &
        " already exists, not redeclaring")
when not declared(ma_standard_channel_map_default):
  const
    ma_standard_channel_map_default* = enum_ma_standard_channel_map_570425914.ma_standard_channel_map_microsoft
else:
  static :
    hint("Declaration of " & "ma_standard_channel_map_default" &
        " already exists, not redeclaring")
type
  enum_ma_thread_priority_570425948* {.size: sizeof(int32).} = enum
    ma_thread_priority_idle = -5, ma_thread_priority_lowest = -4,
    ma_thread_priority_low = -3, ma_thread_priority_normal = -2,
    ma_thread_priority_high = -1, ma_thread_priority_highest = 0,
    ma_thread_priority_realtime = 1
when not declared(ma_thread_priority_default):
  const
    ma_thread_priority_default* = enum_ma_thread_priority_570425948.ma_thread_priority_highest
else:
  static :
    hint("Declaration of " & "ma_thread_priority_default" &
        " already exists, not redeclaring")
type
  enum_ma_pan_mode_570426102* {.size: sizeof(uint32).} = enum
    ma_pan_mode_balance = 0, ma_pan_mode_pan = 1
type
  enum_ma_attenuation_model_570426130* {.size: sizeof(uint32).} = enum
    ma_attenuation_model_none = 0, ma_attenuation_model_inverse = 1,
    ma_attenuation_model_linear = 2, ma_attenuation_model_exponential = 3
type
  enum_ma_positioning_570426134* {.size: sizeof(uint32).} = enum
    ma_positioning_absolute = 0, ma_positioning_relative = 1
type
  enum_ma_handedness_570426138* {.size: sizeof(uint32).} = enum
    ma_handedness_right = 0, ma_handedness_left = 1
type
  enum_ma_resample_algorithm_570426176* {.size: sizeof(uint32).} = enum
    ma_resample_algorithm_linear = 0, ma_resample_algorithm_custom = 1
type
  enum_ma_channel_conversion_path_570426184* {.size: sizeof(uint32).} = enum
    ma_channel_conversion_path_unknown = 0,
    ma_channel_conversion_path_passthrough = 1,
    ma_channel_conversion_path_mono_out = 2,
    ma_channel_conversion_path_mono_in = 3,
    ma_channel_conversion_path_shuffle = 4,
    ma_channel_conversion_path_weights = 5
type
  enum_ma_mono_expansion_mode_570426188* {.size: sizeof(uint32).} = enum
    ma_mono_expansion_mode_duplicate = 0, ma_mono_expansion_mode_average = 1,
    ma_mono_expansion_mode_stereo_only = 2
when not declared(ma_mono_expansion_mode_default):
  const
    ma_mono_expansion_mode_default* = enum_ma_mono_expansion_mode_570426188.ma_mono_expansion_mode_duplicate
else:
  static :
    hint("Declaration of " & "ma_mono_expansion_mode_default" &
        " already exists, not redeclaring")
type
  enum_ma_data_converter_execution_path_570426204* {.size: sizeof(uint32).} = enum
    ma_data_converter_execution_path_passthrough = 0,
    ma_data_converter_execution_path_format_only = 1,
    ma_data_converter_execution_path_channels_only = 2,
    ma_data_converter_execution_path_resample_only = 3,
    ma_data_converter_execution_path_resample_first = 4,
    ma_data_converter_execution_path_channels_first = 5
type
  enum_ma_job_type_570426304* {.size: sizeof(uint32).} = enum
    MA_JOB_TYPE_QUIT = 0, MA_JOB_TYPE_CUSTOM = 1,
    MA_JOB_TYPE_RESOURCE_MANAGER_LOAD_DATA_BUFFER_NODE = 2,
    MA_JOB_TYPE_RESOURCE_MANAGER_FREE_DATA_BUFFER_NODE = 3,
    MA_JOB_TYPE_RESOURCE_MANAGER_PAGE_DATA_BUFFER_NODE = 4,
    MA_JOB_TYPE_RESOURCE_MANAGER_LOAD_DATA_BUFFER = 5,
    MA_JOB_TYPE_RESOURCE_MANAGER_FREE_DATA_BUFFER = 6,
    MA_JOB_TYPE_RESOURCE_MANAGER_LOAD_DATA_STREAM = 7,
    MA_JOB_TYPE_RESOURCE_MANAGER_FREE_DATA_STREAM = 8,
    MA_JOB_TYPE_RESOURCE_MANAGER_PAGE_DATA_STREAM = 9,
    MA_JOB_TYPE_RESOURCE_MANAGER_SEEK_DATA_STREAM = 10,
    MA_JOB_TYPE_DEVICE_AAUDIO_REROUTE = 11, MA_JOB_TYPE_COUNT = 12
type
  enum_ma_job_queue_flags_570426310* {.size: sizeof(uint32).} = enum
    MA_JOB_QUEUE_FLAG_NON_BLOCKING = 1
type
  enum_ma_wasapi_usage_570426346* {.size: sizeof(uint32).} = enum
    ma_wasapi_usage_default = 0, ma_wasapi_usage_games = 1,
    ma_wasapi_usage_pro_audio = 2
type
  enum_ma_ios_session_category_570426374* {.size: sizeof(uint32).} = enum
    ma_ios_session_category_default = 0, ma_ios_session_category_none = 1,
    ma_ios_session_category_ambient = 2,
    ma_ios_session_category_solo_ambient = 3,
    ma_ios_session_category_playback = 4, ma_ios_session_category_record = 5,
    ma_ios_session_category_play_and_record = 6,
    ma_ios_session_category_multi_route = 7
type
  enum_ma_ios_session_category_option_570426378* {.size: sizeof(uint32).} = enum
    ma_ios_session_category_option_mix_with_others = 1,
    ma_ios_session_category_option_duck_others = 2,
    ma_ios_session_category_option_allow_bluetooth = 4,
    ma_ios_session_category_option_default_to_speaker = 8, ma_ios_session_category_option_interrupt_spoken_audio_and_mix_with_others = 17,
    ma_ios_session_category_option_allow_bluetooth_a2dp = 32,
    ma_ios_session_category_option_allow_air_play = 64
type
  enum_ma_aaudio_usage_570426438* {.size: sizeof(uint32).} = enum
    ma_aaudio_usage_default = 0, ma_aaudio_usage_media = 1,
    ma_aaudio_usage_voice_communication = 2,
    ma_aaudio_usage_voice_communication_signalling = 3,
    ma_aaudio_usage_alarm = 4, ma_aaudio_usage_notification = 5,
    ma_aaudio_usage_notification_ringtone = 6,
    ma_aaudio_usage_notification_event = 7,
    ma_aaudio_usage_assistance_accessibility = 8,
    ma_aaudio_usage_assistance_navigation_guidance = 9,
    ma_aaudio_usage_assistance_sonification = 10, ma_aaudio_usage_game = 11,
    ma_aaudio_usage_assitant = 12, ma_aaudio_usage_emergency = 13,
    ma_aaudio_usage_safety = 14, ma_aaudio_usage_vehicle_status = 15,
    ma_aaudio_usage_announcement = 16
type
  enum_ma_aaudio_content_type_570426442* {.size: sizeof(uint32).} = enum
    ma_aaudio_content_type_default = 0, ma_aaudio_content_type_speech = 1,
    ma_aaudio_content_type_music = 2, ma_aaudio_content_type_movie = 3,
    ma_aaudio_content_type_sonification = 4
type
  enum_ma_aaudio_input_preset_570426446* {.size: sizeof(uint32).} = enum
    ma_aaudio_input_preset_default = 0, ma_aaudio_input_preset_generic = 1,
    ma_aaudio_input_preset_camcorder = 2,
    ma_aaudio_input_preset_voice_recognition = 3,
    ma_aaudio_input_preset_voice_communication = 4,
    ma_aaudio_input_preset_unprocessed = 5,
    ma_aaudio_input_preset_voice_performance = 6
type
  enum_ma_aaudio_allowed_capture_policy_570426450* {.size: sizeof(uint32).} = enum
    ma_aaudio_allow_capture_default = 0, ma_aaudio_allow_capture_by_all = 1,
    ma_aaudio_allow_capture_by_system = 2, ma_aaudio_allow_capture_by_none = 3
type
  enum_ma_aaudio_performance_mode_570426454* {.size: sizeof(uint32).} = enum
    ma_aaudio_performance_mode_default = 0,
    ma_aaudio_performance_mode_low_latency = 1,
    ma_aaudio_performance_mode_none = 2,
    ma_aaudio_performance_mode_power_saving = 3
type
  enum_ma_opensl_stream_type_570426466* {.size: sizeof(uint32).} = enum
    ma_opensl_stream_type_default = 0, ma_opensl_stream_type_voice = 1,
    ma_opensl_stream_type_system = 2, ma_opensl_stream_type_ring = 3,
    ma_opensl_stream_type_media = 4, ma_opensl_stream_type_alarm = 5,
    ma_opensl_stream_type_notification = 6
type
  enum_ma_opensl_recording_preset_570426470* {.size: sizeof(uint32).} = enum
    ma_opensl_recording_preset_default = 0,
    ma_opensl_recording_preset_generic = 1,
    ma_opensl_recording_preset_camcorder = 2,
    ma_opensl_recording_preset_voice_recognition = 3,
    ma_opensl_recording_preset_voice_communication = 4,
    ma_opensl_recording_preset_voice_unprocessed = 5
type
  enum_ma_webaudio_latency_hint_570426482* {.size: sizeof(uint32).} = enum
    ma_webaudio_latency_hint_interactive = 0,
    ma_webaudio_latency_hint_playback = 1, ma_webaudio_latency_hint_balanced = 2
type
  enum_ma_device_status_570426510* {.size: sizeof(uint32).} = enum
    ma_device_status_uninitialized = 0, ma_device_status_stopped = 1,
    ma_device_status_started = 2, ma_device_status_starting = 3,
    ma_device_status_stopping = 4
type
  enum_ma_device_op_type_570426530* {.size: sizeof(uint32).} = enum
    MA_DEVICE_OP_INIT = 0, MA_DEVICE_OP_UNINIT = 1, MA_DEVICE_OP_START = 2,
    MA_DEVICE_OP_STOP = 3
type
  enum_ma_device_notification_type_570426546* {.size: sizeof(uint32).} = enum
    ma_device_notification_type_started = 0,
    ma_device_notification_type_stopped = 1,
    ma_device_notification_type_rerouted = 2,
    ma_device_notification_type_interruption_began = 3,
    ma_device_notification_type_interruption_ended = 4,
    ma_device_notification_type_unlocked = 5
type
  enum_ma_device_type_570426558* {.size: sizeof(uint32).} = enum
    ma_device_type_playback = 1, ma_device_type_capture = 2,
    ma_device_type_duplex = 3, ma_device_type_loopback = 4
type
  enum_ma_share_mode_570426562* {.size: sizeof(uint32).} = enum
    ma_share_mode_shared = 0, ma_share_mode_exclusive = 1
type
  enum_ma_device_enumeration_result_570426578* {.size: sizeof(uint32).} = enum
    MA_DEVICE_ENUMERATION_ABORT = 0, MA_DEVICE_ENUMERATION_CONTINUE = 1
type
  enum_ma_open_mode_flags_570426588* {.size: sizeof(uint32).} = enum
    MA_OPEN_MODE_READ = 1, MA_OPEN_MODE_WRITE = 2
type
  enum_ma_seek_origin_570426592* {.size: sizeof(uint32).} = enum
    MA_SEEK_SET = 0, MA_SEEK_CUR = 1, MA_SEEK_END = 2
type
  enum_ma_encoding_format_570426614* {.size: sizeof(uint32).} = enum
    ma_encoding_format_unknown = 0, ma_encoding_format_wav = 1,
    ma_encoding_format_flac = 2, ma_encoding_format_mp3 = 3,
    ma_encoding_format_vorbis = 4, ma_encoding_format_opus = 5
type
  enum_ma_waveform_type_570426658* {.size: sizeof(uint32).} = enum
    ma_waveform_type_sine = 0, ma_waveform_type_square = 1,
    ma_waveform_type_triangle = 2, ma_waveform_type_sawtooth = 3
type
  enum_ma_noise_type_570426678* {.size: sizeof(uint32).} = enum
    ma_noise_type_white = 0, ma_noise_type_pink = 1, ma_noise_type_brownian = 2
type
  enum_ma_resource_manager_data_source_flags_570426710* {.size: sizeof(uint32).} = enum
    MA_RESOURCE_MANAGER_DATA_SOURCE_FLAG_STREAM = 1,
    MA_RESOURCE_MANAGER_DATA_SOURCE_FLAG_DECODE = 2,
    MA_RESOURCE_MANAGER_DATA_SOURCE_FLAG_ASYNC = 4,
    MA_RESOURCE_MANAGER_DATA_SOURCE_FLAG_WAIT_INIT = 8,
    MA_RESOURCE_MANAGER_DATA_SOURCE_FLAG_UNKNOWN_LENGTH = 16,
    MA_RESOURCE_MANAGER_DATA_SOURCE_FLAG_LOOPING = 32
type
  enum_ma_resource_manager_flags_570426722* {.size: sizeof(uint32).} = enum
    MA_RESOURCE_MANAGER_FLAG_NON_BLOCKING = 1,
    MA_RESOURCE_MANAGER_FLAG_NO_THREADING = 2
type
  enum_ma_resource_manager_data_supply_type_570426730* {.size: sizeof(uint32).} = enum
    ma_resource_manager_data_supply_type_unknown = 0,
    ma_resource_manager_data_supply_type_encoded = 1,
    ma_resource_manager_data_supply_type_decoded = 2,
    ma_resource_manager_data_supply_type_decoded_paged = 3
type
  enum_ma_node_flags_570426752* {.size: sizeof(uint32).} = enum
    MA_NODE_FLAG_PASSTHROUGH = 1, MA_NODE_FLAG_CONTINUOUS_PROCESSING = 2,
    MA_NODE_FLAG_ALLOW_NULL_INPUT = 4,
    MA_NODE_FLAG_DIFFERENT_PROCESSING_RATES = 8, MA_NODE_FLAG_SILENT_OUTPUT = 16
type
  enum_ma_node_state_570426756* {.size: sizeof(uint32).} = enum
    ma_node_state_started = 0, ma_node_state_stopped = 1
type
  enum_ma_sound_flags_570426880* {.size: sizeof(uint32).} = enum
    MA_SOUND_FLAG_STREAM = 1, MA_SOUND_FLAG_DECODE = 2, MA_SOUND_FLAG_ASYNC = 4,
    MA_SOUND_FLAG_WAIT_INIT = 8, MA_SOUND_FLAG_UNKNOWN_LENGTH = 16,
    MA_SOUND_FLAG_LOOPING = 32, MA_SOUND_FLAG_NO_DEFAULT_ATTACHMENT = 4096,
    MA_SOUND_FLAG_NO_PITCH = 8192, MA_SOUND_FLAG_NO_SPATIALIZATION = 16384
type
  enum_ma_engine_node_type_570426884* {.size: sizeof(uint32).} = enum
    ma_engine_node_type_sound = 0, ma_engine_node_type_group = 1
when not declared(extern):
  type
    extern* = object
else:
  static :
    hint("Declaration of " & "extern" & " already exists, not redeclaring")
when not declared(inline):
  type
    inline* = object
else:
  static :
    hint("Declaration of " & "inline" & " already exists, not redeclaring")
type
  ma_int8_570425823 = int8 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3800:37
  ma_uint8_570425825 = uint8 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3801:37
  ma_int16_570425827 = int16 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3802:37
  ma_uint16_570425829 = uint16 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3803:37
  ma_int32_570425831 = int32  ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3804:37
  ma_uint32_570425833 = uint32 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3805:37
  ma_int64_570425835 = int64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3817:37
  ma_uint64_570425837 = uint64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3818:37
  ma_uintptr_570425839 = ma_uint64_570425838 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3826:33
  ma_bool8_570425841 = ma_uint8_570425826 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3831:21
  ma_bool32_570425843 = ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3832:21
  ma_float_570425845 = float32 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3837:21
  ma_double_570425847 = float64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3838:21
  ma_handle_570425849 = pointer ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3840:15
  ma_ptr_570425851 = pointer ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3841:15
  ma_proc_570425853 = proc (): void {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3850:16
  ma_pthread_t_570425855 = pthread_t_570425858 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3921:37
  pthread_t_570425857 = compiler_darwin_pthread_t_570426919 ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_t.h:31:28
  ma_pthread_mutex_t_570425859 = pthread_mutex_t_570425862 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3922:37
  pthread_mutex_t_570425861 = compiler_darwin_pthread_mutex_t_570426921 ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_mutex_t.h:31:34
  ma_pthread_cond_t_570425863 = pthread_cond_t_570425866 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3923:37
  pthread_cond_t_570425865 = compiler_darwin_pthread_cond_t_570426923 ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_cond_t.h:31:33
  ma_wchar_win32_570425867 = ma_uint16_570425830 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4076:21
  ma_log_level_570425871 = enum_ma_log_level_570425870 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4171:3
  ma_channel_570425873 = ma_uint8_570425826 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4200:18
  internal_ma_channel_position_570425877 = enum_ma_channel_position_570425876 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4258:3
  ma_result_570425881 = enum_ma_result_570425880 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4341:3
  ma_stream_format_570425885 = enum_ma_stream_format_570425884 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4356:3
  ma_stream_layout_570425889 = enum_ma_stream_layout_570425888 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4362:3
  ma_dither_mode_570425893 = enum_ma_dither_mode_570425892 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4369:3
  ma_format_570425897 = enum_ma_format_570425896 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4384:3
  ma_standard_sample_rate_570425901 = enum_ma_standard_sample_rate_570425900 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4410:3
  ma_channel_mix_mode_570425912 = enum_ma_channel_mix_mode_570425904 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4422:3
  ma_standard_channel_map_570425916 = enum_ma_standard_channel_map_570425915 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4435:3
  struct_ma_allocation_callbacks_570425918 {.pure, inheritable, bycopy.} = object
    pUserData*: pointer      ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4438:9
    onMalloc*: proc (a0: uint; a1: pointer): pointer {.cdecl.}
    onRealloc*: proc (a0: pointer; a1: uint; a2: pointer): pointer {.cdecl.}
    onFree*: proc (a0: pointer; a1: pointer): void {.cdecl.}
  ma_allocation_callbacks_570425920 = struct_ma_allocation_callbacks_570425919 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4444:3
  struct_ma_lcg_570425922 {.pure, inheritable, bycopy.} = object
    state*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4446:9
  ma_lcg_570425924 = struct_ma_lcg_570425923 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4449:3
  struct_ma_atomic_uint32_570425926 {.pure, inheritable, bycopy.} = object
    value*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4502:1
  ma_atomic_uint32_570425928 = struct_ma_atomic_uint32_570425927 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4502:1
  struct_ma_atomic_int32_570425930 {.pure, inheritable, bycopy.} = object
    value*: ma_int32_570425832 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4503:1
  ma_atomic_int32_570425932 = struct_ma_atomic_int32_570425931 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4503:1
  struct_ma_atomic_uint64_570425934 {.pure, inheritable, bycopy.} = object
    value*: ma_uint64_570425838 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4504:1
  ma_atomic_uint64_570425936 = struct_ma_atomic_uint64_570425935 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4504:1
  struct_ma_atomic_float_570425938 {.pure, inheritable, bycopy.} = object
    value*: ma_float_570425846 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4505:1
  ma_atomic_float_570425940 = struct_ma_atomic_float_570425939 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4505:1
  struct_ma_atomic_bool32_570425942 {.pure, inheritable, bycopy.} = object
    value*: ma_bool32_570425844 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4506:1
  ma_atomic_bool32_570425944 = struct_ma_atomic_bool32_570425943 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4506:1
  ma_spinlock_570425946 = ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4510:19
  ma_thread_priority_570425950 = enum_ma_thread_priority_570425949 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4523:3
  ma_thread_570425952 = ma_pthread_t_570425856 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4538:26
  ma_mutex_570425954 = ma_pthread_mutex_t_570425860 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4546:32
  struct_ma_event_570425956 {.pure, inheritable, bycopy.} = object
    value*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4554:13
    lock*: ma_pthread_mutex_t_570425860
    cond*: ma_pthread_cond_t_570425864
  ma_event_570425958 = struct_ma_event_570425957 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4559:7
  struct_ma_semaphore_570425960 {.pure, inheritable, bycopy.} = object
    value*: int32             ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4567:13
    lock*: ma_pthread_mutex_t_570425860
    cond*: ma_pthread_cond_t_570425864
  ma_semaphore_570425962 = struct_ma_semaphore_570425961 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4572:7
  ma_log_callback_proc_570425964 = proc (a0: pointer; a1: ma_uint32_570425834;
      a2: cstring): void {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4636:17
  struct_ma_log_callback_570425966 {.pure, inheritable, bycopy.} = object
    onLog*: ma_log_callback_proc_570425965 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4638:9
    pUserData*: pointer
  ma_log_callback_570425968 = struct_ma_log_callback_570425967 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4642:3
  struct_ma_log_570425970 {.pure, inheritable, bycopy.} = object
    callbacks*: array[4'i64, ma_log_callback_570425969] ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4647:9
    callbackCount*: ma_uint32_570425834
    allocationCallbacks*: ma_allocation_callbacks_570425921
    lock*: ma_mutex_570425955
  ma_log_570425972 = struct_ma_log_570425971 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4655:3
  union_ma_biquad_coefficient_570425974 {.union, bycopy.} = object
    f32*: float32             ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4685:9
    s32*: ma_int32_570425832
  ma_biquad_coefficient_570425976 = union_ma_biquad_coefficient_570425975 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4689:3
  struct_ma_biquad_config_570425978 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4691:9
    channels*: ma_uint32_570425834
    b0*: float64
    b1*: float64
    b2*: float64
    a0*: float64
    a1*: float64
    a2*: float64
  ma_biquad_config_570425980 = struct_ma_biquad_config_570425979 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4701:3
  struct_ma_biquad_570425982 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4705:9
    channels*: ma_uint32_570425834
    b0*: ma_biquad_coefficient_570425977
    b1*: ma_biquad_coefficient_570425977
    b2*: ma_biquad_coefficient_570425977
    a1*: ma_biquad_coefficient_570425977
    a2*: ma_biquad_coefficient_570425977
    pR1*: ptr ma_biquad_coefficient_570425977
    pR2*: ptr ma_biquad_coefficient_570425977
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_biquad_570425984 = struct_ma_biquad_570425983 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4720:3
  struct_ma_lpf1_config_570425986 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4737:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    cutoffFrequency*: float64
    q*: float64
  ma_lpf1_config_570425988 = struct_ma_lpf1_config_570425987 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4744:3
  ma_lpf2_config_570425990 = struct_ma_lpf1_config_570425987 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4744:19
  struct_ma_lpf1_570425992 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4749:9
    channels*: ma_uint32_570425834
    a*: ma_biquad_coefficient_570425977
    pR1*: ptr ma_biquad_coefficient_570425977
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_lpf1_570425994 = struct_ma_lpf1_570425993 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4759:3
  struct_ma_lpf2_570425996 {.pure, inheritable, bycopy.} = object
    bq*: ma_biquad_570425985 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4770:9
  ma_lpf2_570425998 = struct_ma_lpf2_570425997 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4773:3
  struct_ma_lpf_config_570426000 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4785:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    cutoffFrequency*: float64
    order*: ma_uint32_570425834
  ma_lpf_config_570426002 = struct_ma_lpf_config_570426001 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4792:3
  struct_ma_lpf_570426004 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4796:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    lpf1Count*: ma_uint32_570425834
    lpf2Count*: ma_uint32_570425834
    pLPF1*: ptr ma_lpf1_570425995
    pLPF2*: ptr ma_lpf2_570425999
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_lpf_570426006 = struct_ma_lpf_570426005 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4809:3
  struct_ma_hpf1_config_570426008 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4826:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    cutoffFrequency*: float64
    q*: float64
  ma_hpf1_config_570426010 = struct_ma_hpf1_config_570426009 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4833:3
  ma_hpf2_config_570426012 = struct_ma_hpf1_config_570426009 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4833:19
  struct_ma_hpf1_570426014 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4838:9
    channels*: ma_uint32_570425834
    a*: ma_biquad_coefficient_570425977
    pR1*: ptr ma_biquad_coefficient_570425977
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_hpf1_570426016 = struct_ma_hpf1_570426015 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4848:3
  struct_ma_hpf2_570426018 {.pure, inheritable, bycopy.} = object
    bq*: ma_biquad_570425985 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4858:9
  ma_hpf2_570426020 = struct_ma_hpf2_570426019 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4861:3
  struct_ma_hpf_config_570426022 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4872:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    cutoffFrequency*: float64
    order*: ma_uint32_570425834
  ma_hpf_config_570426024 = struct_ma_hpf_config_570426023 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4879:3
  struct_ma_hpf_570426026 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4883:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    hpf1Count*: ma_uint32_570425834
    hpf2Count*: ma_uint32_570425834
    pHPF1*: ptr ma_hpf1_570426017
    pHPF2*: ptr ma_hpf2_570426021
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_hpf_570426028 = struct_ma_hpf_570426027 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4896:3
  struct_ma_bpf2_config_570426030 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4912:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    cutoffFrequency*: float64
    q*: float64
  ma_bpf2_config_570426032 = struct_ma_bpf2_config_570426031 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4919:3
  struct_ma_bpf2_570426034 {.pure, inheritable, bycopy.} = object
    bq*: ma_biquad_570425985 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4923:9
  ma_bpf2_570426036 = struct_ma_bpf2_570426035 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4926:3
  struct_ma_bpf_config_570426038 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4937:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    cutoffFrequency*: float64
    order*: ma_uint32_570425834
  ma_bpf_config_570426040 = struct_ma_bpf_config_570426039 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4944:3
  struct_ma_bpf_570426042 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4948:9
    channels*: ma_uint32_570425834
    bpf2Count*: ma_uint32_570425834
    pBPF2*: ptr ma_bpf2_570426037
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_bpf_570426044 = struct_ma_bpf_570426043 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4958:3
  struct_ma_notch2_config_570426046 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4974:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    q*: float64
    frequency*: float64
  ma_notch2_config_570426048 = struct_ma_notch2_config_570426047 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4981:3
  ma_notch_config_570426050 = struct_ma_notch2_config_570426047 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4981:21
  struct_ma_notch2_570426052 {.pure, inheritable, bycopy.} = object
    bq*: ma_biquad_570425985 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4985:9
  ma_notch2_570426054 = struct_ma_notch2_570426053 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4988:3
  struct_ma_peak2_config_570426056 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5004:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    gainDB*: float64
    q*: float64
    frequency*: float64
  ma_peak2_config_570426058 = struct_ma_peak2_config_570426057 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5012:3
  ma_peak_config_570426060 = struct_ma_peak2_config_570426057 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5012:20
  struct_ma_peak2_570426062 {.pure, inheritable, bycopy.} = object
    bq*: ma_biquad_570425985 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5016:9
  ma_peak2_570426064 = struct_ma_peak2_570426063 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5019:3
  struct_ma_loshelf2_config_570426066 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5035:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    gainDB*: float64
    shelfSlope*: float64
    frequency*: float64
  ma_loshelf2_config_570426068 = struct_ma_loshelf2_config_570426067 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5043:3
  ma_loshelf_config_570426070 = struct_ma_loshelf2_config_570426067 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5043:23
  struct_ma_loshelf2_570426072 {.pure, inheritable, bycopy.} = object
    bq*: ma_biquad_570425985 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5047:9
  ma_loshelf2_570426074 = struct_ma_loshelf2_570426073 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5050:3
  struct_ma_hishelf2_config_570426076 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5066:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    gainDB*: float64
    shelfSlope*: float64
    frequency*: float64
  ma_hishelf2_config_570426078 = struct_ma_hishelf2_config_570426077 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5074:3
  ma_hishelf_config_570426080 = struct_ma_hishelf2_config_570426077 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5074:23
  struct_ma_hishelf2_570426082 {.pure, inheritable, bycopy.} = object
    bq*: ma_biquad_570425985 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5078:9
  ma_hishelf2_570426084 = struct_ma_hishelf2_570426083 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5081:3
  struct_ma_delay_config_570426086 {.pure, inheritable, bycopy.} = object
    channels*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5096:9
    sampleRate*: ma_uint32_570425834
    delayInFrames*: ma_uint32_570425834
    delayStart*: ma_bool32_570425844
    decay*: float32
  ma_delay_config_570426088 = struct_ma_delay_config_570426087 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5103:3
  struct_ma_delay_570426090 {.pure, inheritable, bycopy.} = object
    config*: ma_delay_config_570426089 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5108:9
    cursor*: ma_uint32_570425834
    bufferSizeInFrames*: ma_uint32_570425834
    pBuffer*: ptr float32
  ma_delay_570426092 = struct_ma_delay_570426091 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5114:3
  struct_ma_gainer_config_570426094 {.pure, inheritable, bycopy.} = object
    channels*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5124:9
    smoothTimeInFrames*: ma_uint32_570425834
  ma_gainer_config_570426096 = struct_ma_gainer_config_570426095 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5128:3
  struct_ma_gainer_570426098 {.pure, inheritable, bycopy.} = object
    config*: ma_gainer_config_570426097 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5133:9
    t*: ma_uint32_570425834
    masterVolume*: float32
    pOldGains*: ptr float32
    pNewGains*: ptr float32
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_gainer_570426100 = struct_ma_gainer_570426099 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5144:3
  ma_pan_mode_570426104 = enum_ma_pan_mode_570426103 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5163:3
  struct_ma_panner_config_570426106 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5165:9
    channels*: ma_uint32_570425834
    mode*: ma_pan_mode_570426105
    pan*: float32
  ma_panner_config_570426108 = struct_ma_panner_config_570426107 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5171:3
  struct_ma_panner_570426110 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5176:9
    channels*: ma_uint32_570425834
    mode*: ma_pan_mode_570426105
    pan*: float32
  ma_panner_570426112 = struct_ma_panner_570426111 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5182:3
  struct_ma_fader_config_570426114 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5194:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
  ma_fader_config_570426116 = struct_ma_fader_config_570426115 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5199:3
  struct_ma_fader_570426118 {.pure, inheritable, bycopy.} = object
    config*: ma_fader_config_570426117 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5203:9
    volumeBeg*: float32
    volumeEnd*: float32
    lengthInFrames*: ma_uint64_570425838
    cursorInFrames*: ma_int64_570425836
  ma_fader_570426120 = struct_ma_fader_570426119 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5210:3
  struct_ma_vec3f_570426122 {.pure, inheritable, bycopy.} = object
    x*: float32               ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5222:9
    y*: float32
    z*: float32
  ma_vec3f_570426124 = struct_ma_vec3f_570426123 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5227:3
  struct_ma_atomic_vec3f_570426126 {.pure, inheritable, bycopy.} = object
    v*: ma_vec3f_570426125   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5229:9
    lock*: ma_spinlock_570425947
  ma_atomic_vec3f_570426128 = struct_ma_atomic_vec3f_570426127 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5233:3
  ma_attenuation_model_570426132 = enum_ma_attenuation_model_570426131 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5241:3
  ma_positioning_570426136 = enum_ma_positioning_570426135 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5247:3
  ma_handedness_570426140 = enum_ma_handedness_570426139 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5253:3
  struct_ma_spatializer_listener_config_570426142 {.pure, inheritable, bycopy.} = object
    channelsOut*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5256:9
    pChannelMapOut*: ptr ma_channel_570425874
    handedness*: ma_handedness_570426141
    coneInnerAngleInRadians*: float32
    coneOuterAngleInRadians*: float32
    coneOuterGain*: float32
    speedOfSound*: float32
    worldUp*: ma_vec3f_570426125
  ma_spatializer_listener_config_570426144 = struct_ma_spatializer_listener_config_570426143 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5266:3
  struct_ma_spatializer_listener_570426146 {.pure, inheritable, bycopy.} = object
    config*: ma_spatializer_listener_config_570426145 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5271:9
    position*: ma_atomic_vec3f_570426129
    direction*: ma_atomic_vec3f_570426129
    velocity*: ma_atomic_vec3f_570426129
    isEnabled*: ma_bool32_570425844
    internal_ownsHeap*: ma_bool32_570425844
    internal_pHeap*: pointer
  ma_spatializer_listener_570426148 = struct_ma_spatializer_listener_570426147 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5282:3
  struct_ma_spatializer_config_570426150 {.pure, inheritable, bycopy.} = object
    channelsIn*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5305:9
    channelsOut*: ma_uint32_570425834
    pChannelMapIn*: ptr ma_channel_570425874
    attenuationModel*: ma_attenuation_model_570426133
    positioning*: ma_positioning_570426137
    handedness*: ma_handedness_570426141
    minGain*: float32
    maxGain*: float32
    minDistance*: float32
    maxDistance*: float32
    rolloff*: float32
    coneInnerAngleInRadians*: float32
    coneOuterAngleInRadians*: float32
    coneOuterGain*: float32
    dopplerFactor*: float32
    directionalAttenuationFactor*: float32
    minSpatializationChannelGain*: float32
    gainSmoothTimeInFrames*: ma_uint32_570425834
  ma_spatializer_config_570426152 = struct_ma_spatializer_config_570426151 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5325:3
  struct_ma_spatializer_570426154 {.pure, inheritable, bycopy.} = object
    channelsIn*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5330:9
    channelsOut*: ma_uint32_570425834
    pChannelMapIn*: ptr ma_channel_570425874
    attenuationModel*: ma_attenuation_model_570426133
    positioning*: ma_positioning_570426137
    handedness*: ma_handedness_570426141
    minGain*: float32
    maxGain*: float32
    minDistance*: float32
    maxDistance*: float32
    rolloff*: float32
    coneInnerAngleInRadians*: float32
    coneOuterAngleInRadians*: float32
    coneOuterGain*: float32
    dopplerFactor*: float32
    directionalAttenuationFactor*: float32
    gainSmoothTimeInFrames*: ma_uint32_570425834
    position*: ma_atomic_vec3f_570426129
    direction*: ma_atomic_vec3f_570426129
    velocity*: ma_atomic_vec3f_570426129
    dopplerPitch*: float32
    minSpatializationChannelGain*: float32
    gainer*: ma_gainer_570426101
    pNewChannelGainsOut*: ptr float32
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_spatializer_570426156 = struct_ma_spatializer_570426155 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5360:3
  struct_ma_linear_resampler_config_570426158 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5417:9
    channels*: ma_uint32_570425834
    sampleRateIn*: ma_uint32_570425834
    sampleRateOut*: ma_uint32_570425834
    lpfOrder*: ma_uint32_570425834
    lpfNyquistFactor*: float64
  ma_linear_resampler_config_570426160 = struct_ma_linear_resampler_config_570426159 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5425:3
  struct_ma_linear_resampler_x0_t {.union, bycopy.} = object
    f32*: ptr float32
    s16*: ptr ma_int16_570425828
  struct_ma_linear_resampler_x1_t {.union, bycopy.} = object
    f32*: ptr float32
    s16*: ptr ma_int16_570425828
  struct_ma_linear_resampler_570426162 {.pure, inheritable, bycopy.} = object
    config*: ma_linear_resampler_config_570426161 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5429:9
    inAdvanceInt*: ma_uint32_570425834
    inAdvanceFrac*: ma_uint32_570425834
    inTimeInt*: ma_uint32_570425834
    inTimeFrac*: ma_uint32_570425834
    x0*: struct_ma_linear_resampler_x0_t
    x1*: struct_ma_linear_resampler_x1_t
    lpf*: ma_lpf_570426007
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_linear_resampler_570426164 = struct_ma_linear_resampler_570426163 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5451:3
  ma_resampler_config_570426166 = struct_ma_resampler_config_570426169 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5467:36
  struct_ma_resampler_config_linear_t {.pure, inheritable, bycopy.} = object
    lpfOrder*: ma_uint32_570425834
  struct_ma_resampler_config_570426168 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5490:8
    channels*: ma_uint32_570425834
    sampleRateIn*: ma_uint32_570425834
    sampleRateOut*: ma_uint32_570425834
    algorithm*: ma_resample_algorithm_570426179
    pBackendVTable*: ptr ma_resampling_backend_vtable_570426175
    pBackendUserData*: pointer
    linear*: struct_ma_resampler_config_linear_t
  struct_ma_resampling_backend_vtable_570426172 {.pure, inheritable, bycopy.} = object
    onGetHeapSize*: proc (a0: pointer; a1: ptr ma_resampler_config_570426167;
                          a2: ptr uint): ma_result_570425882 {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5470:9
    onInit*: proc (a0: pointer; a1: ptr ma_resampler_config_570426167;
                   a2: pointer; a3: ptr pointer): ma_result_570425882 {.cdecl.}
    onUninit*: proc (a0: pointer; a1: pointer; a2: ptr ma_allocation_callbacks_570425921): void {.
        cdecl.}
    onProcess*: proc (a0: pointer; a1: pointer; a2: pointer; a3: ptr ma_uint64_570425838;
                      a4: pointer; a5: ptr ma_uint64_570425838): ma_result_570425882 {.
        cdecl.}
    onSetRate*: proc (a0: pointer; a1: pointer; a2: ma_uint32_570425834;
                      a3: ma_uint32_570425834): ma_result_570425882 {.cdecl.}
    onGetInputLatency*: proc (a0: pointer; a1: pointer): ma_uint64_570425838 {.
        cdecl.}
    onGetOutputLatency*: proc (a0: pointer; a1: pointer): ma_uint64_570425838 {.
        cdecl.}
    onGetRequiredInputFrameCount*: proc (a0: pointer; a1: pointer;
        a2: ma_uint64_570425838; a3: ptr ma_uint64_570425838): ma_result_570425882 {.
        cdecl.}
    onGetExpectedOutputFrameCount*: proc (a0: pointer; a1: pointer;
        a2: ma_uint64_570425838; a3: ptr ma_uint64_570425838): ma_result_570425882 {.
        cdecl.}
    onReset*: proc (a0: pointer; a1: pointer): ma_result_570425882 {.cdecl.}
  ma_resampling_backend_vtable_570426174 = struct_ma_resampling_backend_vtable_570426173 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5482:3
  ma_resample_algorithm_570426178 = enum_ma_resample_algorithm_570426177 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5488:3
  struct_ma_resampler_state_t {.union, bycopy.} = object
    linear*: ma_linear_resampler_570426165
  struct_ma_resampler_570426180 {.pure, inheritable, bycopy.} = object
    pBackend*: pointer       ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5507:9
    pBackendVTable*: ptr ma_resampling_backend_vtable_570426175
    pBackendUserData*: pointer
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    sampleRateIn*: ma_uint32_570425834
    sampleRateOut*: ma_uint32_570425834
    state*: struct_ma_resampler_state_t
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_resampler_570426182 = struct_ma_resampler_570426181 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5524:3
  ma_channel_conversion_path_570426186 = enum_ma_channel_conversion_path_570426185 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5620:3
  ma_mono_expansion_mode_570426190 = enum_ma_mono_expansion_mode_570426189 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5628:3
  struct_ma_channel_converter_config_570426192 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5630:9
    channelsIn*: ma_uint32_570425834
    channelsOut*: ma_uint32_570425834
    pChannelMapIn*: ptr ma_channel_570425874
    pChannelMapOut*: ptr ma_channel_570425874
    mixingMode*: ma_channel_mix_mode_570425913
    calculateLFEFromSpatialChannels*: ma_bool32_570425844
    ppWeights*: ptr ptr float32
  ma_channel_converter_config_570426194 = struct_ma_channel_converter_config_570426193 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5640:3
  struct_ma_channel_converter_weights_t {.union, bycopy.} = object
    f32*: ptr ptr float32
    s16*: ptr ptr ma_int32_570425832
  struct_ma_channel_converter_570426196 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5644:9
    channelsIn*: ma_uint32_570425834
    channelsOut*: ma_uint32_570425834
    mixingMode*: ma_channel_mix_mode_570425913
    conversionPath*: ma_channel_conversion_path_570426187
    pChannelMapIn*: ptr ma_channel_570425874
    pChannelMapOut*: ptr ma_channel_570425874
    pShuffleTable*: ptr ma_uint8_570425826
    weights*: struct_ma_channel_converter_weights_t
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_channel_converter_570426198 = struct_ma_channel_converter_570426197 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5663:3
  struct_ma_data_converter_config_570426200 {.pure, inheritable, bycopy.} = object
    formatIn*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5679:9
    formatOut*: ma_format_570425898
    channelsIn*: ma_uint32_570425834
    channelsOut*: ma_uint32_570425834
    sampleRateIn*: ma_uint32_570425834
    sampleRateOut*: ma_uint32_570425834
    pChannelMapIn*: ptr ma_channel_570425874
    pChannelMapOut*: ptr ma_channel_570425874
    ditherMode*: ma_dither_mode_570425894
    channelMixMode*: ma_channel_mix_mode_570425913
    calculateLFEFromSpatialChannels*: ma_bool32_570425844
    ppChannelWeights*: ptr ptr float32
    allowDynamicSampleRate*: ma_bool32_570425844
    resampling*: ma_resampler_config_570426167
  ma_data_converter_config_570426202 = struct_ma_data_converter_config_570426201 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5695:3
  ma_data_converter_execution_path_570426206 = enum_ma_data_converter_execution_path_570426205 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5709:3
  struct_ma_data_converter_570426208 {.pure, inheritable, bycopy.} = object
    formatIn*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5711:9
    formatOut*: ma_format_570425898
    channelsIn*: ma_uint32_570425834
    channelsOut*: ma_uint32_570425834
    sampleRateIn*: ma_uint32_570425834
    sampleRateOut*: ma_uint32_570425834
    ditherMode*: ma_dither_mode_570425894
    executionPath*: ma_data_converter_execution_path_570426207
    channelConverter*: ma_channel_converter_570426199
    resampler*: ma_resampler_570426183
    hasPreFormatConversion*: ma_bool8_570425842
    hasPostFormatConversion*: ma_bool8_570425842
    hasChannelConverter*: ma_bool8_570425842
    hasResampler*: ma_bool8_570425842
    isPassthrough*: ma_bool8_570425842
    internal_ownsHeap*: ma_bool8_570425842
    internal_pHeap*: pointer
  ma_data_converter_570426210 = struct_ma_data_converter_570426209 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5732:3
  struct_ma_data_source_vtable_570426214 {.pure, inheritable, bycopy.} = object
    onRead*: proc (a0: pointer; a1: pointer; a2: ma_uint64_570425838;
                   a3: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5923:9
    onSeek*: proc (a0: pointer; a1: ma_uint64_570425838): ma_result_570425882 {.
        cdecl.}
    onGetDataFormat*: proc (a0: pointer; a1: ptr ma_format_570425898;
                            a2: ptr ma_uint32_570425834; a3: ptr ma_uint32_570425834;
                            a4: ptr ma_channel_570425874; a5: uint): ma_result_570425882 {.
        cdecl.}
    onGetCursor*: proc (a0: pointer; a1: ptr ma_uint64_570425838): ma_result_570425882 {.
        cdecl.}
    onGetLength*: proc (a0: pointer; a1: ptr ma_uint64_570425838): ma_result_570425882 {.
        cdecl.}
    onSetLooping*: proc (a0: pointer; a1: ma_bool32_570425844): ma_result_570425882 {.
        cdecl.}
    flags*: ma_uint32_570425834
  ma_data_source_vtable_570426216 = struct_ma_data_source_vtable_570426215 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5932:3
  ma_data_source_get_next_proc_570426218 = proc (a0: pointer): pointer {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5934:28
  struct_ma_data_source_config_570426220 {.pure, inheritable, bycopy.} = object
    vtable*: ptr ma_data_source_vtable_570426217 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5936:9
  ma_data_source_config_570426222 = struct_ma_data_source_config_570426221 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5939:3
  struct_ma_data_source_base_570426224 {.pure, inheritable, bycopy.} = object
    vtable*: ptr ma_data_source_vtable_570426217 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5944:9
    rangeBegInFrames*: ma_uint64_570425838
    rangeEndInFrames*: ma_uint64_570425838
    loopBegInFrames*: ma_uint64_570425838
    loopEndInFrames*: ma_uint64_570425838
    pCurrent*: pointer
    pNext*: pointer
    onGetNext*: ma_data_source_get_next_proc_570426219
    isLooping*: ma_bool32_570425844
  ma_data_source_base_570426226 = struct_ma_data_source_base_570426225 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5955:3
  struct_ma_audio_buffer_ref_570426228 {.pure, inheritable, bycopy.} = object
    ds*: ma_data_source_base_570426227 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5983:9
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    cursor*: ma_uint64_570425838
    sizeInFrames*: ma_uint64_570425838
    pData*: pointer
  ma_audio_buffer_ref_570426230 = struct_ma_audio_buffer_ref_570426229 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5992:3
  struct_ma_audio_buffer_config_570426232 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6008:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    sizeInFrames*: ma_uint64_570425838
    pData*: pointer
    allocationCallbacks*: ma_allocation_callbacks_570425921
  ma_audio_buffer_config_570426234 = struct_ma_audio_buffer_config_570426233 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6016:3
  struct_ma_audio_buffer_570426236 {.pure, inheritable, bycopy.} = object
    ref_field*: ma_audio_buffer_ref_570426231 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6020:9
    allocationCallbacks*: ma_allocation_callbacks_570425921
    ownsData*: ma_bool32_570425844
    internal_pExtraData*: array[1'i64, ma_uint8_570425826]
  ma_audio_buffer_570426238 = struct_ma_audio_buffer_570426237 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6026:3
  ma_paged_audio_buffer_page_570426240 = struct_ma_paged_audio_buffer_page_570426243 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6054:43
  struct_ma_paged_audio_buffer_page_570426242 {.pure, inheritable, bycopy.} = object
    pNext*: ptr ma_paged_audio_buffer_page_570426241 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6055:8
    sizeInFrames*: ma_uint64_570425838
    pAudioData*: array[1'i64, ma_uint8_570425826]
  struct_ma_paged_audio_buffer_data_570426244 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6062:9
    channels*: ma_uint32_570425834
    head*: ma_paged_audio_buffer_page_570426241
    pTail*: ptr ma_paged_audio_buffer_page_570426241
  ma_paged_audio_buffer_data_570426246 = struct_ma_paged_audio_buffer_data_570426245 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6068:3
  struct_ma_paged_audio_buffer_config_570426248 {.pure, inheritable, bycopy.} = object
    pData*: ptr ma_paged_audio_buffer_data_570426247 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6081:9
  ma_paged_audio_buffer_config_570426250 = struct_ma_paged_audio_buffer_config_570426249 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6084:3
  struct_ma_paged_audio_buffer_570426252 {.pure, inheritable, bycopy.} = object
    ds*: ma_data_source_base_570426227 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6089:9
    pData*: ptr ma_paged_audio_buffer_data_570426247
    pCurrent*: ptr ma_paged_audio_buffer_page_570426241
    relativeCursor*: ma_uint64_570425838
    absoluteCursor*: ma_uint64_570425838
  ma_paged_audio_buffer_570426254 = struct_ma_paged_audio_buffer_570426253 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6096:3
  struct_ma_rb_570426256 {.pure, inheritable, bycopy.} = object
    pBuffer*: pointer        ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6112:9
    subbufferSizeInBytes*: ma_uint32_570425834
    subbufferCount*: ma_uint32_570425834
    subbufferStrideInBytes*: ma_uint32_570425834
    encodedReadOffset*: ma_uint32_570425834
    encodedWriteOffset*: ma_uint32_570425834
    ownsBuffer*: ma_bool8_570425842
    clearOnWriteAcquire*: ma_bool8_570425842
    allocationCallbacks*: ma_allocation_callbacks_570425921
  ma_rb_570426258 = struct_ma_rb_570426257 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6123:3
  struct_ma_pcm_rb_570426260 {.pure, inheritable, bycopy.} = object
    ds*: ma_data_source_base_570426227 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6144:9
    rb*: ma_rb_570426259
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
  ma_pcm_rb_570426262 = struct_ma_pcm_rb_570426261 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6151:3
  struct_ma_duplex_rb_570426264 {.pure, inheritable, bycopy.} = object
    rb*: ma_pcm_rb_570426263 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6186:9
  ma_duplex_rb_570426266 = struct_ma_duplex_rb_570426265 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6189:3
  struct_ma_fence_570426268 {.pure, inheritable, bycopy.} = object
    e*: ma_event_570425959   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6352:9
    counter*: ma_uint32_570425834
  ma_fence_570426270 = struct_ma_fence_570426269 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6358:3
  struct_ma_async_notification_callbacks_570426274 {.pure, inheritable, bycopy.} = object
    onSignal*: proc (a0: pointer): void {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6373:9
    pUserData*: pointer
  ma_async_notification_callbacks_570426276 = struct_ma_async_notification_callbacks_570426275 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6377:3
  struct_ma_async_notification_poll_570426278 {.pure, inheritable, bycopy.} = object
    cb*: ma_async_notification_callbacks_570426277 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6387:9
    signalled*: ma_bool32_570425844
  ma_async_notification_poll_570426280 = struct_ma_async_notification_poll_570426279 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6391:3
  struct_ma_async_notification_event_570426282 {.pure, inheritable, bycopy.} = object
    cb*: ma_async_notification_callbacks_570426277 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6402:9
    e*: ma_event_570425959
  ma_async_notification_event_570426284 = struct_ma_async_notification_event_570426283 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6408:3
  struct_ma_slot_allocator_config_570426286 {.pure, inheritable, bycopy.} = object
    capacity*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6440:9
  ma_slot_allocator_config_570426288 = struct_ma_slot_allocator_config_570426287 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6443:3
  struct_ma_slot_allocator_group_570426290 {.pure, inheritable, bycopy.} = object
    bitfield*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6448:9
  ma_slot_allocator_group_570426292 = struct_ma_slot_allocator_group_570426291 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6451:3
  struct_ma_slot_allocator_570426294 {.pure, inheritable, bycopy.} = object
    pGroups*: ptr ma_slot_allocator_group_570426293 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6453:9
    pSlots*: ptr ma_uint32_570425834
    count*: ma_uint32_570425834
    capacity*: ma_uint32_570425834
    internal_ownsHeap*: ma_bool32_570425844
    internal_pHeap*: pointer
  ma_slot_allocator_570426296 = struct_ma_slot_allocator_570426295 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6463:3
  ma_job_570426298 = struct_ma_job_570426301 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6473:23
  struct_ma_job_toc_t_breakup_t {.pure, inheritable, bycopy.} = object
    code*: ma_uint16_570425830
    slot*: ma_uint16_570425830
    refcount*: ma_uint32_570425834
  struct_ma_job_toc_t {.union, bycopy.} = object
    breakup*: struct_ma_job_toc_t_breakup_t
    allocation*: ma_uint64_570425838
  struct_ma_job_data_t_custom_t {.pure, inheritable, bycopy.} = object
    proc_field*: ma_job_proc_570426303
    data0*: ma_uintptr_570425840
    data1*: ma_uintptr_570425840
  struct_ma_job_data_t_resourceManager_t_loadDataBufferNode_t {.pure,
      inheritable, bycopy.} = object
    pResourceManager*: pointer
    pDataBufferNode*: pointer
    pFilePath*: cstring
    pFilePathW*: ptr wchar_t_570426309
    flags*: ma_uint32_570425834
    pInitNotification*: pointer
    pDoneNotification*: pointer
    pInitFence*: ptr ma_fence_570426271
    pDoneFence*: ptr ma_fence_570426271
  struct_ma_job_data_t_resourceManager_t_freeDataBufferNode_t {.pure,
      inheritable, bycopy.} = object
    pResourceManager*: pointer
    pDataBufferNode*: pointer
    pDoneNotification*: pointer
    pDoneFence*: ptr ma_fence_570426271
  struct_ma_job_data_t_resourceManager_t_pageDataBufferNode_t {.pure,
      inheritable, bycopy.} = object
    pResourceManager*: pointer
    pDataBufferNode*: pointer
    pDecoder*: pointer
    pDoneNotification*: pointer
    pDoneFence*: ptr ma_fence_570426271
  struct_ma_job_data_t_resourceManager_t_loadDataBuffer_t {.pure, inheritable,
      bycopy.} = object
    pDataBuffer*: pointer
    pInitNotification*: pointer
    pDoneNotification*: pointer
    pInitFence*: ptr ma_fence_570426271
    pDoneFence*: ptr ma_fence_570426271
    rangeBegInPCMFrames*: ma_uint64_570425838
    rangeEndInPCMFrames*: ma_uint64_570425838
    loopPointBegInPCMFrames*: ma_uint64_570425838
    loopPointEndInPCMFrames*: ma_uint64_570425838
    isLooping*: ma_uint32_570425834
  struct_ma_job_data_t_resourceManager_t_freeDataBuffer_t {.pure, inheritable,
      bycopy.} = object
    pDataBuffer*: pointer
    pDoneNotification*: pointer
    pDoneFence*: ptr ma_fence_570426271
  struct_ma_job_data_t_resourceManager_t_loadDataStream_t {.pure, inheritable,
      bycopy.} = object
    pDataStream*: pointer
    pFilePath*: cstring
    pFilePathW*: ptr wchar_t_570426309
    initialSeekPoint*: ma_uint64_570425838
    pInitNotification*: pointer
    pInitFence*: ptr ma_fence_570426271
  struct_ma_job_data_t_resourceManager_t_freeDataStream_t {.pure, inheritable,
      bycopy.} = object
    pDataStream*: pointer
    pDoneNotification*: pointer
    pDoneFence*: ptr ma_fence_570426271
  struct_ma_job_data_t_resourceManager_t_pageDataStream_t {.pure, inheritable,
      bycopy.} = object
    pDataStream*: pointer
    pageIndex*: ma_uint32_570425834
  struct_ma_job_data_t_resourceManager_t_seekDataStream_t {.pure, inheritable,
      bycopy.} = object
    pDataStream*: pointer
    frameIndex*: ma_uint64_570425838
  struct_ma_job_data_t_resourceManager_t {.union, bycopy.} = object
    loadDataBufferNode*: struct_ma_job_data_t_resourceManager_t_loadDataBufferNode_t
    freeDataBufferNode*: struct_ma_job_data_t_resourceManager_t_freeDataBufferNode_t
    pageDataBufferNode*: struct_ma_job_data_t_resourceManager_t_pageDataBufferNode_t
    loadDataBuffer*: struct_ma_job_data_t_resourceManager_t_loadDataBuffer_t
    freeDataBuffer*: struct_ma_job_data_t_resourceManager_t_freeDataBuffer_t
    loadDataStream*: struct_ma_job_data_t_resourceManager_t_loadDataStream_t
    freeDataStream*: struct_ma_job_data_t_resourceManager_t_freeDataStream_t
    pageDataStream*: struct_ma_job_data_t_resourceManager_t_pageDataStream_t
    seekDataStream*: struct_ma_job_data_t_resourceManager_t_seekDataStream_t
  struct_ma_job_data_t_device_t_aaudio_t_reroute_t {.pure, inheritable, bycopy.} = object
    pDevice*: pointer
    deviceType*: ma_uint32_570425834
  struct_ma_job_data_t_device_t_aaudio_t {.union, bycopy.} = object
    reroute*: struct_ma_job_data_t_device_t_aaudio_t_reroute_t
  struct_ma_job_data_t_device_t {.union, bycopy.} = object
    aaudio*: struct_ma_job_data_t_device_t_aaudio_t
  struct_ma_job_data_t {.union, bycopy.} = object
    custom*: struct_ma_job_data_t_custom_t
    resourceManager*: struct_ma_job_data_t_resourceManager_t
    device*: struct_ma_job_data_t_device_t
  struct_ma_job_570426300 {.pure, inheritable, bycopy.} = object
    toc*: struct_ma_job_toc_t ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6506:8
    next*: ma_uint64_570425838
    order*: ma_uint32_570425834
    data*: struct_ma_job_data_t
  ma_job_proc_570426302 = proc (a0: ptr ma_job_570426299): ma_result_570425882 {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6479:22
  ma_job_type_570426306 = enum_ma_job_type_570426305 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6504:3
  wchar_t_570426308 = int32   ## Generated based on /Library/Developer/CommandLineTools/usr/lib/clang/21/include/__stddef_wchar_t.h:24:24
  ma_job_queue_flags_570426312 = enum_ma_job_queue_flags_570426311 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6637:3
  struct_ma_job_queue_config_570426314 {.pure, inheritable, bycopy.} = object
    flags*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6639:9
    capacity*: ma_uint32_570425834
  ma_job_queue_config_570426316 = struct_ma_job_queue_config_570426315 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6643:3
  struct_ma_job_queue_570426318 {.pure, inheritable, bycopy.} = object
    flags*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6648:9
    capacity*: ma_uint32_570425834
    head*: ma_uint64_570425838
    tail*: ma_uint64_570425838
    sem*: ma_semaphore_570425963
    allocator*: ma_slot_allocator_570426297
    pJobs*: ptr ma_job_570426299
    lock*: ma_spinlock_570425947
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_job_queue_570426320 = struct_ma_job_queue_570426319 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6666:3
  ma_context_570426322 = struct_ma_context_570426325 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6689:41
  struct_ma_context_570426324 {.pure, inheritable, bycopy.} = object
    pVTable*: ptr ma_device_backend_vtable_570426343 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7695:8
    pBackendState*: pointer
    pLog*: ptr ma_log_570425973
    log*: ma_log_570425973
    threadPriority*: ma_thread_priority_570425951
    threadStackSize*: uint
    pUserData*: pointer
    allocationCallbacks*: ma_allocation_callbacks_570425921
    deviceEnumLock*: ma_mutex_570425955
    deviceInfoCapacity*: ma_uint32_570425834
    playbackDeviceInfoCount*: ma_uint32_570425834
    captureDeviceInfoCount*: ma_uint32_570425834
    pDeviceInfos*: ptr ma_device_info_570426577
  ma_context_config_570426326 = struct_ma_context_config_570426329 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6690:41
  struct_ma_context_config_570426328 {.pure, inheritable, bycopy.} = object
    pLog*: ptr ma_log_570425973 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7670:8
    threadPriority*: ma_thread_priority_570425951
    threadStackSize*: uint
    pUserData*: pointer
    allocationCallbacks*: ma_allocation_callbacks_570425921
    wasapi*: ma_context_config_wasapi_570426353
    dsound*: ma_context_config_dsound_570426361
    winmm*: ma_context_config_winmm_570426369
    coreaudio*: ma_context_config_coreaudio_570426385
    pulseaudio*: ma_context_config_pulseaudio_570426393
    alsa*: ma_context_config_alsa_570426401
    jack*: ma_context_config_jack_570426409
    sndio*: ma_context_config_sndio_570426417
    audio4*: ma_context_config_audio4_570426425
    oss*: ma_context_config_oss_570426433
    aaudio*: ma_context_config_aaudio_570426461
    opensl*: ma_context_config_opensl_570426477
    webaudio*: ma_context_config_webaudio_570426489
    null_backend*: ma_context_config_null_570426497
  ma_device_570426330 = struct_ma_device_570426333 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6691:41
  struct_ma_device_resampling_t_linear_t {.pure, inheritable, bycopy.} = object
    lpfOrder*: ma_uint32_570425834
  struct_ma_device_resampling_t {.pure, inheritable, bycopy.} = object
    algorithm*: ma_resample_algorithm_570426179
    pBackendVTable*: ptr ma_resampling_backend_vtable_570426175
    pBackendUserData*: pointer
    linear*: struct_ma_device_resampling_t_linear_t
  struct_ma_device_playback_t {.pure, inheritable, bycopy.} = object
    pID*: ptr ma_device_id_570426573
    id*: ma_device_id_570426573
    shareMode*: ma_share_mode_570426565
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    channelMap*: array[254'i64, ma_channel_570425874]
    internalFormat*: ma_format_570425898
    internalChannels*: ma_uint32_570425834
    internalSampleRate*: ma_uint32_570425834
    internalChannelMap*: array[254'i64, ma_channel_570425874]
    internalPeriodSizeInFrames*: ma_uint32_570425834
    internalPeriods*: ma_uint32_570425834
    channelMixMode*: ma_channel_mix_mode_570425913
    calculateLFEFromSpatialChannels*: ma_bool32_570425844
    converter_field*: ma_data_converter_570426211
    pIntermediaryBuffer*: pointer
    intermediaryBufferCap*: ma_uint32_570425834
    intermediaryBufferLen*: ma_uint32_570425834
    pInputCache*: pointer
    inputCacheCap*: ma_uint64_570425838
    inputCacheConsumed*: ma_uint64_570425838
    inputCacheRemaining*: ma_uint64_570425838
  struct_ma_device_capture_t {.pure, inheritable, bycopy.} = object
    pID*: ptr ma_device_id_570426573
    id*: ma_device_id_570426573
    shareMode*: ma_share_mode_570426565
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    channelMap*: array[254'i64, ma_channel_570425874]
    internalFormat*: ma_format_570425898
    internalChannels*: ma_uint32_570425834
    internalSampleRate*: ma_uint32_570425834
    internalChannelMap*: array[254'i64, ma_channel_570425874]
    internalPeriodSizeInFrames*: ma_uint32_570425834
    internalPeriods*: ma_uint32_570425834
    channelMixMode*: ma_channel_mix_mode_570425913
    calculateLFEFromSpatialChannels*: ma_bool32_570425844
    converter_field*: ma_data_converter_570426211
    pIntermediaryBuffer*: pointer
    intermediaryBufferCap*: ma_uint32_570425834
    intermediaryBufferLen*: ma_uint32_570425834
  struct_ma_device_570426332 {.pure, inheritable, bycopy.} = object
    pContext*: ptr ma_context_570426323 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7737:8
    type_field*: ma_device_type_570426561
    sampleRate*: ma_uint32_570425834
    state*: ma_atomic_device_status_570426517
    onData*: ma_device_data_proc_570426557
    onNotification*: ma_device_notification_proc_570426555
    pUserData*: pointer
    pBackendState*: pointer
    opQueue*: ma_device_op_queue_570426545
    opCompletionEvent*: ma_device_op_completion_event_570426529
    audioThread*: ma_thread_570425953
    startStopLock*: ma_mutex_570425955
    isOwnerOfContext*: ma_bool8_570425842
    noPreSilencedOutputBuffer*: ma_bool8_570425842
    noClip*: ma_bool8_570425842
    noDisableDenormals*: ma_bool8_570425842
    noFixedSizedCallback*: ma_bool8_570425842
    masterVolumeFactor*: ma_atomic_float_570425941
    duplexRB*: ma_duplex_rb_570426267
    resampling*: struct_ma_device_resampling_t
    playback*: struct_ma_device_playback_t
    capture*: struct_ma_device_capture_t
  ma_device_config_570426334 = struct_ma_device_config_570426337 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6692:41
  struct_ma_device_config_playback_t {.pure, inheritable, bycopy.} = object
    pDeviceID*: ptr ma_device_id_570426573
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    pChannelMap*: ptr ma_channel_570425874
    channelMixMode*: ma_channel_mix_mode_570425913
    calculateLFEFromSpatialChannels*: ma_bool32_570425844
    shareMode*: ma_share_mode_570426565
  struct_ma_device_config_capture_t {.pure, inheritable, bycopy.} = object
    pDeviceID*: ptr ma_device_id_570426573
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    pChannelMap*: ptr ma_channel_570425874
    channelMixMode*: ma_channel_mix_mode_570425913
    calculateLFEFromSpatialChannels*: ma_bool32_570425844
    shareMode*: ma_share_mode_570426565
  struct_ma_device_config_570426336 {.pure, inheritable, bycopy.} = object
    deviceType*: ma_device_type_570426561 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7500:8
    sampleRate*: ma_uint32_570425834
    periodSizeInFrames*: ma_uint32_570425834
    periodSizeInMilliseconds*: ma_uint32_570425834
    periods*: ma_uint32_570425834
    noPreSilencedOutputBuffer*: ma_bool8_570425842
    noClip*: ma_bool8_570425842
    noDisableDenormals*: ma_bool8_570425842
    noFixedSizedCallback*: ma_bool8_570425842
    dataCallback*: ma_device_data_proc_570426557
    notificationCallback*: ma_device_notification_proc_570426555
    pUserData*: pointer
    pBackendConfigs*: ptr ma_device_backend_config_570426505
    backendConfigCount*: uint
    resampling*: ma_resampler_config_570426167
    playback*: struct_ma_device_config_playback_t
    capture*: struct_ma_device_config_capture_t
    wasapi*: ma_device_config_wasapi_570426357
    dsound*: ma_device_config_dsound_570426365
    winmm*: ma_device_config_winmm_570426373
    coreaudio*: ma_device_config_coreaudio_570426389
    pulseaudio*: ma_device_config_pulseaudio_570426397
    alsa*: ma_device_config_alsa_570426405
    jack*: ma_device_config_jack_570426413
    sndio*: ma_device_config_sndio_570426421
    audio4*: ma_device_config_audio4_570426429
    oss*: ma_device_config_oss_570426437
    aaudio*: ma_device_config_aaudio_570426465
    opensl*: ma_device_config_opensl_570426481
    webaudio*: ma_device_config_webaudio_570426493
    null_backend*: ma_device_config_null_570426501
  ma_device_descriptor_570426338 = struct_ma_device_descriptor_570426341 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6693:41
  struct_ma_device_descriptor_570426340 {.pure, inheritable, bycopy.} = object
    pDeviceID*: ptr ma_device_id_570426573 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7462:8
    shareMode*: ma_share_mode_570426565
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    channelMap*: array[254'i64, ma_channel_570425874]
    periodSizeInFrames*: ma_uint32_570425834
    periodSizeInMilliseconds*: ma_uint32_570425834
    periodCount*: ma_uint32_570425834
  ma_device_backend_vtable_570426342 = struct_ma_device_backend_vtable_570426345 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6694:41
  struct_ma_device_backend_vtable_570426344 {.pure, inheritable, bycopy.} = object
    onBackendInfo*: proc (a0: ptr ma_device_backend_info_570426509): void {.
        cdecl.}              ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7654:8
    onContextInit*: proc (a0: ptr ma_context_570426323; a1: pointer;
                          a2: ptr pointer): ma_result_570425882 {.cdecl.}
    onContextUninit*: proc (a0: ptr ma_context_570426323): void {.cdecl.}
    onContextEnumerateDevices*: proc (a0: ptr ma_context_570426323;
                                      a1: ma_enum_devices_callback_proc_570426583;
                                      a2: pointer): ma_result_570425882 {.cdecl.}
    onDeviceInit*: proc (a0: ptr ma_device_570426331; a1: pointer;
                         a2: ptr ma_device_descriptor_570426339;
                         a3: ptr ma_device_descriptor_570426339; a4: ptr pointer): ma_result_570425882 {.
        cdecl.}
    onDeviceUninit*: proc (a0: ptr ma_device_570426331): void {.cdecl.}
    onDeviceStart*: proc (a0: ptr ma_device_570426331): ma_result_570425882 {.
        cdecl.}
    onDeviceStop*: proc (a0: ptr ma_device_570426331): ma_result_570425882 {.
        cdecl.}
    onDeviceRead*: proc (a0: ptr ma_device_570426331; a1: pointer;
                         a2: ma_uint32_570425834; a3: ptr ma_uint32_570425834): ma_result_570425882 {.
        cdecl.}
    onDeviceWrite*: proc (a0: ptr ma_device_570426331; a1: pointer;
                          a2: ma_uint32_570425834; a3: ptr ma_uint32_570425834): ma_result_570425882 {.
        cdecl.}
    onDeviceLoop*: proc (a0: ptr ma_device_570426331): void {.cdecl.}
    onDeviceWakeup*: proc (a0: ptr ma_device_570426331): void {.cdecl.}
  ma_wasapi_usage_570426348 = enum_ma_wasapi_usage_570426347 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6709:3
  struct_ma_context_config_wasapi_570426350 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6712:16
  ma_context_config_wasapi_570426352 = struct_ma_context_config_wasapi_570426351 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6715:3
  struct_ma_device_config_wasapi_570426354 {.pure, inheritable, bycopy.} = object
    usage*: ma_wasapi_usage_570426349 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6720:16
    noAutoConvertSRC*: ma_bool8_570425842
    noDefaultQualitySRC*: ma_bool8_570425842
    noAutoStreamRouting*: ma_bool8_570425842
    noHardwareOffloading*: ma_bool8_570425842
    loopbackProcessID*: ma_uint32_570425834
    loopbackProcessExclude*: ma_bool8_570425842
  ma_device_config_wasapi_570426356 = struct_ma_device_config_wasapi_570426355 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6729:3
  struct_ma_context_config_dsound_570426358 {.pure, inheritable, bycopy.} = object
    hWnd*: ma_handle_570425850 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6739:16
  ma_context_config_dsound_570426360 = struct_ma_context_config_dsound_570426359 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6742:3
  struct_ma_device_config_dsound_570426362 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6747:16
  ma_device_config_dsound_570426364 = struct_ma_device_config_dsound_570426363 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6750:3
  struct_ma_context_config_winmm_570426366 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6760:16
  ma_context_config_winmm_570426368 = struct_ma_context_config_winmm_570426367 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6763:3
  struct_ma_device_config_winmm_570426370 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6768:16
  ma_device_config_winmm_570426372 = struct_ma_device_config_winmm_570426371 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6771:3
  ma_ios_session_category_570426376 = enum_ma_ios_session_category_570426375 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6792:3
  ma_ios_session_category_option_570426380 = enum_ma_ios_session_category_option_570426379 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6804:3
  struct_ma_context_config_coreaudio_570426382 {.pure, inheritable, bycopy.} = object
    sessionCategory*: ma_ios_session_category_570426377 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6807:16
    sessionCategoryOptions*: ma_uint32_570425834
    noAudioSessionActivate*: ma_bool32_570425844
    noAudioSessionDeactivate*: ma_bool32_570425844
  ma_context_config_coreaudio_570426384 = struct_ma_context_config_coreaudio_570426383 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6813:3
  struct_ma_device_config_coreaudio_570426386 {.pure, inheritable, bycopy.} = object
    allowNominalSampleRateChange*: ma_bool32_570425844 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6818:16
  ma_device_config_coreaudio_570426388 = struct_ma_device_config_coreaudio_570426387 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6821:3
  struct_ma_context_config_pulseaudio_570426390 {.pure, inheritable, bycopy.} = object
    pApplicationName*: cstring ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6831:16
    pServerName*: cstring
    tryAutoSpawn*: ma_bool32_570425844
  ma_context_config_pulseaudio_570426392 = struct_ma_context_config_pulseaudio_570426391 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6836:3
  struct_ma_device_config_pulseaudio_570426394 {.pure, inheritable, bycopy.} = object
    pStreamNamePlayback*: cstring ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6841:16
    pStreamNameCapture*: cstring
    channelMap*: int32
  ma_device_config_pulseaudio_570426396 = struct_ma_device_config_pulseaudio_570426395 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6846:3
  struct_ma_context_config_alsa_570426398 {.pure, inheritable, bycopy.} = object
    useVerboseDeviceEnumeration*: ma_bool32_570425844 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6856:16
  ma_context_config_alsa_570426400 = struct_ma_context_config_alsa_570426399 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6859:3
  struct_ma_device_config_alsa_570426402 {.pure, inheritable, bycopy.} = object
    noMMap*: ma_bool32_570425844 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6864:16
    noAutoFormat*: ma_bool32_570425844
    noAutoChannels*: ma_bool32_570425844
    noAutoResample*: ma_bool32_570425844
    assumeDefaultChannelLayout*: ma_bool32_570425844
  ma_device_config_alsa_570426404 = struct_ma_device_config_alsa_570426403 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6871:3
  struct_ma_context_config_jack_570426406 {.pure, inheritable, bycopy.} = object
    pClientName*: cstring    ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6881:16
    tryStartServer*: ma_bool32_570425844
  ma_context_config_jack_570426408 = struct_ma_context_config_jack_570426407 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6885:3
  struct_ma_device_config_jack_570426410 {.pure, inheritable, bycopy.} = object
    noAutoConnect*: ma_bool32_570425844 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6890:16
  ma_device_config_jack_570426412 = struct_ma_device_config_jack_570426411 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6893:3
  struct_ma_context_config_sndio_570426414 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6903:16
  ma_context_config_sndio_570426416 = struct_ma_context_config_sndio_570426415 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6906:3
  struct_ma_device_config_sndio_570426418 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6911:16
  ma_device_config_sndio_570426420 = struct_ma_device_config_sndio_570426419 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6914:3
  struct_ma_context_config_audio4_570426422 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6924:16
  ma_context_config_audio4_570426424 = struct_ma_context_config_audio4_570426423 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6927:3
  struct_ma_device_config_audio4_570426426 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6932:16
  ma_device_config_audio4_570426428 = struct_ma_device_config_audio4_570426427 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6935:3
  struct_ma_context_config_oss_570426430 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6945:16
  ma_context_config_oss_570426432 = struct_ma_context_config_oss_570426431 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6948:3
  struct_ma_device_config_oss_570426434 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6953:16
  ma_device_config_oss_570426436 = struct_ma_device_config_oss_570426435 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6956:3
  ma_aaudio_usage_570426440 = enum_ma_aaudio_usage_570426439 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6986:3
  ma_aaudio_content_type_570426444 = enum_ma_aaudio_content_type_570426443 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:6996:3
  ma_aaudio_input_preset_570426448 = enum_ma_aaudio_input_preset_570426447 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7008:3
  ma_aaudio_allowed_capture_policy_570426452 = enum_ma_aaudio_allowed_capture_policy_570426451 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7016:3
  ma_aaudio_performance_mode_570426456 = enum_ma_aaudio_performance_mode_570426455 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7024:3
  struct_ma_context_config_aaudio_570426458 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7027:16
  ma_context_config_aaudio_570426460 = struct_ma_context_config_aaudio_570426459 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7030:3
  struct_ma_device_config_aaudio_570426462 {.pure, inheritable, bycopy.} = object
    usage*: ma_aaudio_usage_570426441 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7035:16
    contentType*: ma_aaudio_content_type_570426445
    inputPreset*: ma_aaudio_input_preset_570426449
    allowedCapturePolicy*: ma_aaudio_allowed_capture_policy_570426453
    performanceMode*: ma_aaudio_performance_mode_570426457
    noAutoStartAfterReroute*: ma_bool32_570425844
    allowSetBufferCapacity*: ma_bool32_570425844
  ma_device_config_aaudio_570426464 = struct_ma_device_config_aaudio_570426463 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7044:3
  ma_opensl_stream_type_570426468 = enum_ma_opensl_stream_type_570426467 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7064:3
  ma_opensl_recording_preset_570426472 = enum_ma_opensl_recording_preset_570426471 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7075:3
  struct_ma_context_config_opensl_570426474 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7078:16
  ma_context_config_opensl_570426476 = struct_ma_context_config_opensl_570426475 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7081:3
  struct_ma_device_config_opensl_570426478 {.pure, inheritable, bycopy.} = object
    streamType*: ma_opensl_stream_type_570426469 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7086:16
    recordingPreset*: ma_opensl_recording_preset_570426473
  ma_device_config_opensl_570426480 = struct_ma_device_config_opensl_570426479 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7090:3
  ma_webaudio_latency_hint_570426484 = enum_ma_webaudio_latency_hint_570426483 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7105:3
  struct_ma_context_config_webaudio_570426486 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7108:16
  ma_context_config_webaudio_570426488 = struct_ma_context_config_webaudio_570426487 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7111:3
  struct_ma_device_config_webaudio_570426490 {.pure, inheritable, bycopy.} = object
    latencyHint*: ma_webaudio_latency_hint_570426485 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7116:16
  ma_device_config_webaudio_570426492 = struct_ma_device_config_webaudio_570426491 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7119:3
  struct_ma_context_config_null_570426494 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7129:16
  ma_context_config_null_570426496 = struct_ma_context_config_null_570426495 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7132:3
  struct_ma_device_config_null_570426498 {.pure, inheritable, bycopy.} = object
    internal_unused*: int32   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7137:16
  ma_device_config_null_570426500 = struct_ma_device_config_null_570426499 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7140:3
  struct_ma_device_backend_config_570426502 {.pure, inheritable, bycopy.} = object
    pVTable*: ptr ma_device_backend_vtable_570426343 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7162:16
    pConfig*: pointer
  ma_device_backend_config_570426504 = struct_ma_device_backend_config_570426503 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7166:3
  struct_ma_device_backend_info_570426506 {.pure, inheritable, bycopy.} = object
    pName*: cstring          ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7175:16
    isLoopbackSupported*: ma_bool32_570425844
  ma_device_backend_info_570426508 = struct_ma_device_backend_info_570426507 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7179:3
  ma_device_status_570426512 = enum_ma_device_status_570426511 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7195:3
  struct_ma_atomic_device_status_570426514 {.pure, inheritable, bycopy.} = object
    value*: ma_device_status_570426513 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7197:1
  ma_atomic_device_status_570426516 = struct_ma_atomic_device_status_570426515 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7197:1
  struct_ma_device_job_thread_config_570426518 {.pure, inheritable, bycopy.} = object
    noThread*: ma_bool32_570425844 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7207:9
    jobQueueCapacity*: ma_uint32_570425834
    jobQueueFlags*: ma_uint32_570425834
  ma_device_job_thread_config_570426520 = struct_ma_device_job_thread_config_570426519 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7212:3
  struct_ma_device_job_thread_570426522 {.pure, inheritable, bycopy.} = object
    thread*: ma_thread_570425953 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7216:9
    jobQueue*: ma_job_queue_570426321
    internal_hasThread*: ma_bool32_570425844
  ma_device_job_thread_570426524 = struct_ma_device_job_thread_570426523 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7221:3
  struct_ma_device_op_completion_event_570426526 {.pure, inheritable, bycopy.} = object
    result*: ma_result_570425882 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7234:16
    event*: ma_event_570425959
  ma_device_op_completion_event_570426528 = struct_ma_device_op_completion_event_570426527 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7240:3
  ma_device_op_type_570426532 = enum_ma_device_op_type_570426531 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7248:3
  union_ma_device_op_params_init_t {.pure, inheritable, bycopy.} = object
    pDeviceBackendConfig*: pointer
    pDescriptorPlayback*: ptr ma_device_descriptor_570426339
    pDescriptorCapture*: ptr ma_device_descriptor_570426339
  union_ma_device_op_params_570426534 {.union, bycopy.} = object
    init*: union_ma_device_op_params_init_t ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7250:15
  ma_device_op_params_570426536 = union_ma_device_op_params_570426535 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7258:3
  struct_ma_device_op_570426538 {.pure, inheritable, bycopy.} = object
    type_field*: ma_device_op_type_570426533 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7260:16
    params*: ma_device_op_params_570426537
    pCompletionEvent*: ptr ma_device_op_completion_event_570426529
  ma_device_op_570426540 = struct_ma_device_op_570426539 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7265:3
  struct_ma_device_op_queue_570426542 {.pure, inheritable, bycopy.} = object
    lock*: ma_mutex_570425955 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7271:16
    sem*: ma_semaphore_570425963
    count*: ma_uint32_570425834
    tail*: ma_uint32_570425834
    pItems*: array[16'i64, ma_device_op_570426541]
  ma_device_op_queue_570426544 = struct_ma_device_op_queue_570426543 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7280:3
  ma_device_notification_type_570426548 = enum_ma_device_notification_type_570426547 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7293:3
  struct_ma_device_notification_data_t_started_t {.pure, inheritable, bycopy.} = object
    internal_unused*: int32
  struct_ma_device_notification_data_t_stopped_t {.pure, inheritable, bycopy.} = object
    internal_unused*: int32
  struct_ma_device_notification_data_t_rerouted_t {.pure, inheritable, bycopy.} = object
    internal_unused*: int32
  struct_ma_device_notification_data_t_interruption_t {.pure, inheritable,
      bycopy.} = object
    internal_unused*: int32
  struct_ma_device_notification_data_t_unlocked_t {.pure, inheritable, bycopy.} = object
    internal_unused*: int32
  struct_ma_device_notification_data_t {.union, bycopy.} = object
    started*: struct_ma_device_notification_data_t_started_t
    stopped*: struct_ma_device_notification_data_t_stopped_t
    rerouted*: struct_ma_device_notification_data_t_rerouted_t
    interruption*: struct_ma_device_notification_data_t_interruption_t
    unlocked*: struct_ma_device_notification_data_t_unlocked_t
  struct_ma_device_notification_570426550 {.pure, inheritable, bycopy.} = object
    pDevice*: ptr ma_device_570426331 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7295:9
    type_field*: ma_device_notification_type_570426549
    data*: struct_ma_device_notification_data_t
  ma_device_notification_570426552 = struct_ma_device_notification_570426551 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7322:3
  ma_device_notification_proc_570426554 = proc (a0: ptr ma_device_notification_570426553): void {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7364:17
  ma_device_data_proc_570426556 = proc (a0: ptr ma_device_570426331;
                                        a1: pointer; a2: pointer; a3: ma_uint32_570425834): void {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7407:17
  ma_device_type_570426560 = enum_ma_device_type_570426559 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7417:3
  ma_share_mode_570426564 = enum_ma_share_mode_570426563 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7423:3
  union_ma_timer_570426566 {.union, bycopy.} = object
    counter*: ma_int64_570425836 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7426:9
    counterD*: float64
  ma_timer_570426568 = union_ma_timer_570426567 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7430:3
  union_ma_device_id_custom_t {.union, bycopy.} = object
    i*: int32
    s*: array[256'i64, int8]
    p*: pointer
  union_ma_device_id_570426570 {.union, bycopy.} = object
    wasapi*: array[64'i64, ma_wchar_win32_570425868] ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7432:9
    dsound*: array[16'i64, ma_uint8_570425826]
    winmm*: ma_uint32_570425834
    alsa*: array[256'i64, int8]
    pulse*: array[256'i64, int8]
    jack*: int32
    coreaudio*: array[256'i64, int8]
    sndio*: array[256'i64, int8]
    audio4*: array[256'i64, int8]
    oss*: array[64'i64, int8]
    aaudio*: ma_int32_570425832
    opensl*: ma_uint32_570425834
    webaudio*: array[32'i64, int8]
    nullbackend*: int32
    custom*: union_ma_device_id_custom_t
  ma_device_id_570426572 = union_ma_device_id_570426571 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7454:3
  struct_ma_device_info_nativeDataFormats_t {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    flags*: ma_uint32_570425834
  struct_ma_device_info_570426574 {.pure, inheritable, bycopy.} = object
    id*: ma_device_id_570426573 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7483:9
    name*: array[256'i64, int8]
    isDefault*: ma_bool32_570425844
    nativeDataFormatCount*: ma_uint32_570425834
    nativeDataFormats*: array[64'i64, struct_ma_device_info_nativeDataFormats_t]
  ma_device_info_570426576 = struct_ma_device_info_570426575 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7498:3
  ma_device_enumeration_result_570426580 = enum_ma_device_enumeration_result_570426579 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7560:3
  ma_enum_devices_callback_proc_570426582 = proc (a0: ma_device_type_570426561;
      a1: ptr ma_device_info_570426577; a2: pointer): ma_device_enumeration_result_570426581 {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7585:41
  ma_vfs_file_570426586 = ma_handle_570425850 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9620:19
  ma_open_mode_flags_570426590 = enum_ma_open_mode_flags_570426589 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9626:3
  ma_seek_origin_570426594 = enum_ma_seek_origin_570426593 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9633:3
  struct_ma_file_info_570426596 {.pure, inheritable, bycopy.} = object
    sizeInBytes*: ma_uint64_570425838 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9635:9
  ma_file_info_570426598 = struct_ma_file_info_570426597 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9638:3
  struct_ma_vfs_callbacks_570426600 {.pure, inheritable, bycopy.} = object
    onOpen*: proc (a0: pointer; a1: cstring; a2: ma_uint32_570425834;
                   a3: ptr ma_vfs_file_570426587): ma_result_570425882 {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9640:9
    onOpenW*: proc (a0: pointer; a1: ptr wchar_t_570426309; a2: ma_uint32_570425834;
                    a3: ptr ma_vfs_file_570426587): ma_result_570425882 {.cdecl.}
    onClose*: proc (a0: pointer; a1: ma_vfs_file_570426587): ma_result_570425882 {.
        cdecl.}
    onRead*: proc (a0: pointer; a1: ma_vfs_file_570426587; a2: pointer;
                   a3: uint; a4: ptr uint): ma_result_570425882 {.cdecl.}
    onWrite*: proc (a0: pointer; a1: ma_vfs_file_570426587; a2: pointer;
                    a3: uint; a4: ptr uint): ma_result_570425882 {.cdecl.}
    onSeek*: proc (a0: pointer; a1: ma_vfs_file_570426587; a2: ma_int64_570425836;
                   a3: ma_seek_origin_570426595): ma_result_570425882 {.cdecl.}
    onTell*: proc (a0: pointer; a1: ma_vfs_file_570426587; a2: ptr ma_int64_570425836): ma_result_570425882 {.
        cdecl.}
    onInfo*: proc (a0: pointer; a1: ma_vfs_file_570426587; a2: ptr ma_file_info_570426599): ma_result_570425882 {.
        cdecl.}
  ma_vfs_callbacks_570426602 = struct_ma_vfs_callbacks_570426601 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9650:3
  struct_ma_default_vfs_570426604 {.pure, inheritable, bycopy.} = object
    cb*: ma_vfs_callbacks_570426603 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9662:9
    allocationCallbacks*: ma_allocation_callbacks_570425921
  ma_default_vfs_570426606 = struct_ma_default_vfs_570426605 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9666:3
  ma_read_proc_570426608 = proc (a0: pointer; a1: pointer; a2: uint;
                                 a3: ptr uint): ma_result_570425882 {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9672:22
  ma_seek_proc_570426610 = proc (a0: pointer; a1: ma_int64_570425836;
                                 a2: ma_seek_origin_570426595): ma_result_570425882 {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9673:22
  ma_tell_proc_570426612 = proc (a0: pointer; a1: ptr ma_int64_570425836): ma_result_570425882 {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9674:22
  ma_encoding_format_570426616 = enum_ma_encoding_format_570426615 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9687:3
  ma_decoder_570426618 = struct_ma_decoder_570426621 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9700:27
  struct_ma_decoder_data_t_vfs_t {.pure, inheritable, bycopy.} = object
    pVFS*: pointer
    file*: ma_vfs_file_570426587
  struct_ma_decoder_data_t_memory_t {.pure, inheritable, bycopy.} = object
    pData*: ptr ma_uint8_570425826
    dataSize*: uint
    currentReadPos*: uint
  struct_ma_decoder_data_t {.union, bycopy.} = object
    vfs*: struct_ma_decoder_data_t_vfs_t
    memory*: struct_ma_decoder_data_t_memory_t
  struct_ma_decoder_570426620 {.pure, inheritable, bycopy.} = object
    ds*: ma_data_source_base_570426227 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9746:8
    pBackend*: pointer
    pBackendVTable*: ptr ma_decoding_backend_vtable_570426629
    pBackendUserData*: pointer
    onRead*: ma_decoder_read_proc_570426631
    onSeek*: ma_decoder_seek_proc_570426633
    onTell*: ma_decoder_tell_proc_570426635
    pUserData*: pointer
    readPointerInPCMFrames*: ma_uint64_570425838
    outputFormat*: ma_format_570425898
    outputChannels*: ma_uint32_570425834
    outputSampleRate*: ma_uint32_570425834
    converter_field*: ma_data_converter_570426211
    pInputCache*: pointer
    inputCacheCap*: ma_uint64_570425838
    inputCacheConsumed*: ma_uint64_570425838
    inputCacheRemaining*: ma_uint64_570425838
    allocationCallbacks*: ma_allocation_callbacks_570425921
    data*: struct_ma_decoder_data_t
  struct_ma_decoding_backend_config_570426622 {.pure, inheritable, bycopy.} = object
    preferredFormat*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9707:9
    seekPointCount*: ma_uint32_570425834
    encodingFormat*: ma_encoding_format_570426617
  ma_decoding_backend_config_570426624 = struct_ma_decoding_backend_config_570426623 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9712:3
  struct_ma_decoding_backend_vtable_570426626 {.pure, inheritable, bycopy.} = object
    onInit*: proc (a0: pointer; a1: ma_read_proc_570426609; a2: ma_seek_proc_570426611;
                   a3: ma_tell_proc_570426613; a4: pointer;
                   a5: ptr ma_decoding_backend_config_570426625;
                   a6: ptr ma_allocation_callbacks_570425921; a7: ptr pointer): ma_result_570425882 {.
        cdecl.}              ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9714:9
    onInitFile*: proc (a0: pointer; a1: cstring;
                       a2: ptr ma_decoding_backend_config_570426625;
                       a3: ptr ma_allocation_callbacks_570425921;
                       a4: ptr pointer): ma_result_570425882 {.cdecl.}
    onInitFileW*: proc (a0: pointer; a1: ptr wchar_t_570426309;
                        a2: ptr ma_decoding_backend_config_570426625;
                        a3: ptr ma_allocation_callbacks_570425921;
                        a4: ptr pointer): ma_result_570425882 {.cdecl.}
    onInitMemory*: proc (a0: pointer; a1: pointer; a2: uint;
                         a3: ptr ma_decoding_backend_config_570426625;
                         a4: ptr ma_allocation_callbacks_570425921;
                         a5: ptr pointer): ma_result_570425882 {.cdecl.}
    onUninit*: proc (a0: pointer; a1: pointer; a2: ptr ma_allocation_callbacks_570425921): void {.
        cdecl.}
    onGetEncodingFormat*: proc (a0: pointer; a1: pointer): ma_encoding_format_570426617 {.
        cdecl.}
  ma_decoding_backend_vtable_570426628 = struct_ma_decoding_backend_vtable_570426627 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9722:3
  ma_decoder_read_proc_570426630 = proc (a0: ptr ma_decoder_570426619;
      a1: pointer; a2: uint; a3: ptr uint): ma_result_570425882 {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9725:22
  ma_decoder_seek_proc_570426632 = proc (a0: ptr ma_decoder_570426619;
      a1: ma_int64_570425836; a2: ma_seek_origin_570426595): ma_result_570425882 {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9726:22
  ma_decoder_tell_proc_570426634 = proc (a0: ptr ma_decoder_570426619;
      a1: ptr ma_int64_570425836): ma_result_570425882 {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9727:22
  struct_ma_decoder_config_570426636 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9729:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    pChannelMap*: ptr ma_channel_570425874
    channelMixMode*: ma_channel_mix_mode_570425913
    ditherMode*: ma_dither_mode_570425894
    resampling*: ma_resampler_config_570426167
    allocationCallbacks*: ma_allocation_callbacks_570425921
    encodingFormat*: ma_encoding_format_570426617
    seekPointCount*: ma_uint32_570425834
    ppBackendVTables*: ptr ptr ma_decoding_backend_vtable_570426629
    ppBackendUserData*: ptr pointer
    backendCount*: ma_uint32_570425834
  ma_decoder_config_570426638 = struct_ma_decoder_config_570426637 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9744:3
  ma_encoder_570426640 = struct_ma_encoder_570426643 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9882:27
  struct_ma_encoder_data_t_vfs_t {.pure, inheritable, bycopy.} = object
    pVFS*: pointer
    file*: ma_vfs_file_570426587
  struct_ma_encoder_data_t {.union, bycopy.} = object
    vfs*: struct_ma_encoder_data_t_vfs_t
  struct_ma_encoder_570426642 {.pure, inheritable, bycopy.} = object
    config*: ma_encoder_config_570426657 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9901:8
    onWrite*: ma_encoder_write_proc_570426645
    onSeek*: ma_encoder_seek_proc_570426647
    onInit*: ma_encoder_init_proc_570426649
    onUninit*: ma_encoder_uninit_proc_570426651
    onWritePCMFrames*: ma_encoder_write_pcm_frames_proc_570426653
    pUserData*: pointer
    pInternalEncoder*: pointer
    data*: struct_ma_encoder_data_t
  ma_encoder_write_proc_570426644 = proc (a0: ptr ma_encoder_570426641;
      a1: pointer; a2: uint; a3: ptr uint): ma_result_570425882 {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9884:22
  ma_encoder_seek_proc_570426646 = proc (a0: ptr ma_encoder_570426641;
      a1: ma_int64_570425836; a2: ma_seek_origin_570426595): ma_result_570425882 {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9885:22
  ma_encoder_init_proc_570426648 = proc (a0: ptr ma_encoder_570426641): ma_result_570425882 {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9886:22
  ma_encoder_uninit_proc_570426650 = proc (a0: ptr ma_encoder_570426641): void {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9887:22
  ma_encoder_write_pcm_frames_proc_570426652 = proc (a0: ptr ma_encoder_570426641;
      a1: pointer; a2: ma_uint64_570425838; a3: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl.}                ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9888:22
  struct_ma_encoder_config_570426654 {.pure, inheritable, bycopy.} = object
    encodingFormat*: ma_encoding_format_570426617 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9890:9
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    allocationCallbacks*: ma_allocation_callbacks_570425921
  ma_encoder_config_570426656 = struct_ma_encoder_config_570426655 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9897:3
  ma_waveform_type_570426660 = enum_ma_waveform_type_570426659 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9944:3
  struct_ma_waveform_config_570426662 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9946:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    type_field*: ma_waveform_type_570426661
    amplitude*: float64
    frequency*: float64
  ma_waveform_config_570426664 = struct_ma_waveform_config_570426663 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9954:3
  struct_ma_waveform_570426666 {.pure, inheritable, bycopy.} = object
    ds*: ma_data_source_base_570426227 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9958:9
    config*: ma_waveform_config_570426665
    advance*: float64
    time*: float64
  ma_waveform_570426668 = struct_ma_waveform_570426667 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9964:3
  struct_ma_pulsewave_config_570426670 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9975:9
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    dutyCycle*: float64
    amplitude*: float64
    frequency*: float64
  ma_pulsewave_config_570426672 = struct_ma_pulsewave_config_570426671 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9983:3
  struct_ma_pulsewave_570426674 {.pure, inheritable, bycopy.} = object
    waveform*: ma_waveform_570426669 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9987:9
    config*: ma_pulsewave_config_570426673
  ma_pulsewave_570426676 = struct_ma_pulsewave_570426675 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:9991:3
  ma_noise_type_570426680 = enum_ma_noise_type_570426679 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10007:3
  struct_ma_noise_config_570426682 {.pure, inheritable, bycopy.} = object
    format*: ma_format_570425898 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10010:9
    channels*: ma_uint32_570425834
    type_field*: ma_noise_type_570426681
    seed*: ma_int32_570425832
    amplitude*: float64
    duplicateChannels*: ma_bool32_570425844
  ma_noise_config_570426684 = struct_ma_noise_config_570426683 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10018:3
  struct_ma_noise_state_t_pink_t {.pure, inheritable, bycopy.} = object
    bin*: ptr ptr float64
    accumulation*: ptr float64
    counter*: ptr ma_uint32_570425834
  struct_ma_noise_state_t_brownian_t {.pure, inheritable, bycopy.} = object
    accumulation*: ptr float64
  struct_ma_noise_state_t {.union, bycopy.} = object
    pink*: struct_ma_noise_state_t_pink_t
    brownian*: struct_ma_noise_state_t_brownian_t
  struct_ma_noise_570426686 {.pure, inheritable, bycopy.} = object
    ds*: ma_data_source_base_570426227 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10022:9
    config*: ma_noise_config_570426685
    lcg*: ma_lcg_570425925
    state*: struct_ma_noise_state_t
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  ma_noise_570426688 = struct_ma_noise_570426687 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10044:3
  ma_resource_manager_570426690 = struct_ma_resource_manager_570426693 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10069:53
  struct_ma_resource_manager_570426692 {.pure, inheritable, bycopy.} = object
    config*: ma_resource_manager_config_570426741 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10267:8
    pRootDataBufferNode*: ptr ma_resource_manager_data_buffer_node_570426695
    dataBufferBSTLock*: ma_mutex_570425955
    jobThreads*: array[64'i64, ma_thread_570425953]
    jobQueue*: ma_job_queue_570426321
    defaultVFS*: ma_default_vfs_570426607
    log*: ma_log_570425973
  ma_resource_manager_data_buffer_node_570426694 = struct_ma_resource_manager_data_buffer_node_570426697 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10070:53
  struct_ma_resource_manager_data_buffer_node_570426696 {.pure, inheritable,
      bycopy.} = object
    hashedName32*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10172:8
    refCount*: ma_uint32_570425834
    result*: ma_result_570425882
    executionCounter*: ma_uint32_570425834
    executionPointer*: ma_uint32_570425834
    isDataOwnedByResourceManager*: ma_bool32_570425844
    data*: ma_resource_manager_data_supply_570426737
    pParent*: ptr ma_resource_manager_data_buffer_node_570426695
    pChildLo*: ptr ma_resource_manager_data_buffer_node_570426695
    pChildHi*: ptr ma_resource_manager_data_buffer_node_570426695
  ma_resource_manager_data_buffer_570426698 = struct_ma_resource_manager_data_buffer_570426701 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10071:53
  struct_ma_resource_manager_data_buffer_connector_t {.union, bycopy.} = object
    decoder*: ma_decoder_570426619
    buffer*: ma_audio_buffer_570426239
    pagedBuffer*: ma_paged_audio_buffer_570426255
  struct_ma_resource_manager_data_buffer_570426700 {.pure, inheritable, bycopy.} = object
    ds*: ma_data_source_base_570426227 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10186:8
    pResourceManager*: ptr ma_resource_manager_570426691
    pNode*: ptr ma_resource_manager_data_buffer_node_570426695
    flags*: ma_uint32_570425834
    executionCounter*: ma_uint32_570425834
    executionPointer*: ma_uint32_570425834
    seekTargetInPCMFrames*: ma_uint64_570425838
    seekToCursorOnNextRead*: ma_bool32_570425844
    result*: ma_result_570425882
    isLooping*: ma_bool32_570425844
    isConnectorInitialized*: ma_atomic_bool32_570425945
    connector*: struct_ma_resource_manager_data_buffer_connector_t
  ma_resource_manager_data_stream_570426702 = struct_ma_resource_manager_data_stream_570426705 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10072:53
  struct_ma_resource_manager_data_stream_570426704 {.pure, inheritable, bycopy.} = object
    ds*: ma_data_source_base_570426227 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10207:8
    pResourceManager*: ptr ma_resource_manager_570426691
    flags*: ma_uint32_570425834
    decoder*: ma_decoder_570426619
    isDecoderInitialized*: ma_bool32_570425844
    totalLengthInPCMFrames*: ma_uint64_570425838
    relativeCursor*: ma_uint32_570425834
    absoluteCursor*: ma_uint64_570425838
    currentPageIndex*: ma_uint32_570425834
    executionCounter*: ma_uint32_570425834
    executionPointer*: ma_uint32_570425834
    isLooping*: ma_bool32_570425844
    pPageData*: pointer
    pageFrameCount*: array[2'i64, ma_uint32_570425834]
    result*: ma_result_570425882
    isDecoderAtEnd*: ma_bool32_570425844
    isPageValid*: array[2'i64, ma_bool32_570425844]
    seekCounter*: ma_bool32_570425844
  ma_resource_manager_data_source_570426706 = struct_ma_resource_manager_data_source_570426709 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10073:53
  struct_ma_resource_manager_data_source_backend_t {.union, bycopy.} = object
    buffer*: ma_resource_manager_data_buffer_570426699
    stream*: ma_resource_manager_data_stream_570426703
  struct_ma_resource_manager_data_source_570426708 {.pure, inheritable, bycopy.} = object
    backend*: struct_ma_resource_manager_data_source_backend_t ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10235:8
    flags*: ma_uint32_570425834
    executionCounter*: ma_uint32_570425834
    executionPointer*: ma_uint32_570425834
  ma_resource_manager_data_source_flags_570426712 = enum_ma_resource_manager_data_source_flags_570426711 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10083:3
  struct_ma_resource_manager_pipeline_stage_notification_570426714 {.pure,
      inheritable, bycopy.} = object
    pNotification*: pointer  ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10089:9
    pFence*: ptr ma_fence_570426271
  ma_resource_manager_pipeline_stage_notification_570426716 = struct_ma_resource_manager_pipeline_stage_notification_570426715 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10093:3
  struct_ma_resource_manager_pipeline_notifications_570426718 {.pure,
      inheritable, bycopy.} = object
    init*: ma_resource_manager_pipeline_stage_notification_570426717 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10095:9
    done*: ma_resource_manager_pipeline_stage_notification_570426717
  ma_resource_manager_pipeline_notifications_570426720 = struct_ma_resource_manager_pipeline_notifications_570426719 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10099:3
  ma_resource_manager_flags_570426724 = enum_ma_resource_manager_flags_570426723 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10118:3
  struct_ma_resource_manager_data_source_config_570426726 {.pure, inheritable,
      bycopy.} = object
    pFilePath*: cstring      ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10120:9
    pFilePathW*: ptr wchar_t_570426309
    pNotifications*: ptr ma_resource_manager_pipeline_notifications_570426721
    initialSeekPointInPCMFrames*: ma_uint64_570425838
    rangeBegInPCMFrames*: ma_uint64_570425838
    rangeEndInPCMFrames*: ma_uint64_570425838
    loopPointBegInPCMFrames*: ma_uint64_570425838
    loopPointEndInPCMFrames*: ma_uint64_570425838
    flags*: ma_uint32_570425834
  ma_resource_manager_data_source_config_570426728 = struct_ma_resource_manager_data_source_config_570426727 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10131:3
  ma_resource_manager_data_supply_type_570426732 = enum_ma_resource_manager_data_supply_type_570426731 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10142:3
  struct_ma_resource_manager_data_supply_backend_t_encoded_t {.pure,
      inheritable, bycopy.} = object
    pData*: pointer
    sizeInBytes*: uint
  struct_ma_resource_manager_data_supply_backend_t_decoded_t {.pure,
      inheritable, bycopy.} = object
    pData*: pointer
    totalFrameCount*: ma_uint64_570425838
    decodedFrameCount*: ma_uint64_570425838
    format*: ma_format_570425898
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
  struct_ma_resource_manager_data_supply_backend_t_decodedPaged_t {.pure,
      inheritable, bycopy.} = object
    data*: ma_paged_audio_buffer_data_570426247
    decodedFrameCount*: ma_uint64_570425838
    sampleRate*: ma_uint32_570425834
  struct_ma_resource_manager_data_supply_backend_t {.union, bycopy.} = object
    encoded*: struct_ma_resource_manager_data_supply_backend_t_encoded_t
    decoded*: struct_ma_resource_manager_data_supply_backend_t_decoded_t
    decodedPaged*: struct_ma_resource_manager_data_supply_backend_t_decodedPaged_t
  struct_ma_resource_manager_data_supply_570426734 {.pure, inheritable, bycopy.} = object
    type_field*: ma_resource_manager_data_supply_type_570426733 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10144:9
    backend*: struct_ma_resource_manager_data_supply_backend_t
  ma_resource_manager_data_supply_570426736 = struct_ma_resource_manager_data_supply_570426735 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10170:3
  struct_ma_resource_manager_config_570426738 {.pure, inheritable, bycopy.} = object
    allocationCallbacks*: ma_allocation_callbacks_570425921 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10248:9
    pLog*: ptr ma_log_570425973
    decodedFormat*: ma_format_570425898
    decodedChannels*: ma_uint32_570425834
    decodedSampleRate*: ma_uint32_570425834
    jobThreadCount*: ma_uint32_570425834
    jobThreadStackSize*: uint
    jobQueueCapacity*: ma_uint32_570425834
    flags*: ma_uint32_570425834
    pVFS*: pointer
    ppDecodingBackendVTables*: ptr ptr ma_decoding_backend_vtable_570426629
    decodingBackendCount*: ma_uint32_570425834
    ppDecodingBackendUserData*: ptr pointer
  ma_resource_manager_config_570426740 = struct_ma_resource_manager_config_570426739 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10263:3
  struct_ma_stack_570426742 {.pure, inheritable, bycopy.} = object
    offset*: uint         ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10375:9
    sizeInBytes*: uint
    internal_data*: array[1'i64, uint8]
  ma_stack_570426744 = struct_ma_stack_570426743 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10380:3
  ma_node_graph_570426746 = struct_ma_node_graph_570426749 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10383:30
  struct_ma_node_graph_570426748 {.pure, inheritable, bycopy.} = object
    ds*: ma_data_source_base_570426227 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10567:8
    endpoint*: ma_node_base_570426777
    pProcessingCache*: ptr float32
    processingCacheFramesRemaining*: ma_uint32_570425834
    processingSizeInFrames*: ma_uint32_570425834
    isReading*: ma_bool32_570425844
    pPreMixStack*: ptr ma_stack_570426745
  ma_node_flags_570426754 = enum_ma_node_flags_570426753 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10395:3
  ma_node_state_570426758 = enum_ma_node_state_570426757 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10403:3
  struct_ma_node_vtable_570426760 {.pure, inheritable, bycopy.} = object
    onProcess*: proc (a0: pointer; a1: ptr ptr float32; a2: ptr ma_uint32_570425834;
                      a3: ptr ptr float32; a4: ptr ma_uint32_570425834): void {.
        cdecl.}              ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10406:9
    onGetRequiredInputFrameCount*: proc (a0: pointer; a1: ma_uint32_570425834;
        a2: ptr ma_uint32_570425834): ma_result_570425882 {.cdecl.}
    inputBusCount*: ma_uint8_570425826
    outputBusCount*: ma_uint8_570425826
    flags*: ma_uint32_570425834
  ma_node_vtable_570426762 = struct_ma_node_vtable_570426761 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10447:3
  struct_ma_node_config_570426764 {.pure, inheritable, bycopy.} = object
    vtable*: ptr ma_node_vtable_570426763 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10449:9
    initialState*: ma_node_state_570426759
    inputBusCount*: ma_uint32_570425834
    outputBusCount*: ma_uint32_570425834
    pInputChannels*: ptr ma_uint32_570425834
    pOutputChannels*: ptr ma_uint32_570425834
  ma_node_config_570426766 = struct_ma_node_config_570426765 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10457:3
  ma_node_output_bus_570426768 = struct_ma_node_output_bus_570426771 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10466:35
  struct_ma_node_output_bus_570426770 {.pure, inheritable, bycopy.} = object
    pNode*: pointer          ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10467:8
    outputBusIndex*: ma_uint8_570425826
    channels*: ma_uint8_570425826
    inputNodeInputBusIndex*: ma_uint8_570425826
    flags*: ma_uint32_570425834
    refCount*: ma_uint32_570425834
    isAttached*: ma_bool32_570425844
    lock*: ma_spinlock_570425947
    volume*: float32
    pNext*: ptr ma_node_output_bus_570426769
    pPrev*: ptr ma_node_output_bus_570426769
    pInputNode*: pointer
  ma_node_input_bus_570426772 = struct_ma_node_input_bus_570426775 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10490:34
  struct_ma_node_input_bus_570426774 {.pure, inheritable, bycopy.} = object
    head*: ma_node_output_bus_570426769 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10491:8
    nextCounter*: ma_uint32_570425834
    lock*: ma_spinlock_570425947
    channels*: ma_uint8_570425826
  ma_node_base_570426776 = struct_ma_node_base_570426779 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10503:29
  struct_ma_node_base_570426778 {.pure, inheritable, bycopy.} = object
    pNodeGraph*: ptr ma_node_graph_570426747 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10504:8
    vtable*: ptr ma_node_vtable_570426763
    inputBusCount*: ma_uint32_570425834
    outputBusCount*: ma_uint32_570425834
    pInputBuses*: ptr ma_node_input_bus_570426773
    pOutputBuses*: ptr ma_node_output_bus_570426769
    pCachedData*: ptr float32
    cachedDataCapInFramesPerBus*: ma_uint16_570425830
    cachedFrameCountOut*: ma_uint16_570425830
    cachedFrameCountIn*: ma_uint16_570425830
    consumedFrameCountIn*: ma_uint16_570425830
    state*: ma_node_state_570426759
    stateTimes*: array[2'i64, ma_uint64_570425838]
    localTime*: ma_uint64_570425838
    internal_inputBuses*: array[2'i64, ma_node_input_bus_570426773]
    internal_outputBuses*: array[2'i64, ma_node_output_bus_570426769]
    internal_pHeap*: pointer
    internal_ownsHeap*: ma_bool32_570425844
  struct_ma_node_graph_config_570426780 {.pure, inheritable, bycopy.} = object
    channels*: ma_uint32_570425834 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10557:9
    processingSizeInFrames*: ma_uint32_570425834
    preMixStackSizeInBytes*: uint
  ma_node_graph_config_570426782 = struct_ma_node_graph_config_570426781 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10562:3
  struct_ma_data_source_node_config_570426784 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10595:9
    pDataSource*: pointer
  ma_data_source_node_config_570426786 = struct_ma_data_source_node_config_570426785 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10599:3
  struct_ma_data_source_node_570426788 {.pure, inheritable, bycopy.} = object
    base*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10604:9
    pDataSource*: pointer
  ma_data_source_node_570426790 = struct_ma_data_source_node_570426789 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10608:3
  struct_ma_splitter_node_config_570426792 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10617:9
    channels*: ma_uint32_570425834
    outputBusCount*: ma_uint32_570425834
  ma_splitter_node_config_570426794 = struct_ma_splitter_node_config_570426793 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10622:3
  struct_ma_splitter_node_570426796 {.pure, inheritable, bycopy.} = object
    base*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10627:9
  ma_splitter_node_570426798 = struct_ma_splitter_node_570426797 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10630:3
  struct_ma_biquad_node_config_570426800 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10639:9
    biquad*: ma_biquad_config_570425981
  ma_biquad_node_config_570426802 = struct_ma_biquad_node_config_570426801 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10643:3
  struct_ma_biquad_node_570426804 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10648:9
    biquad*: ma_biquad_570425985
  ma_biquad_node_570426806 = struct_ma_biquad_node_570426805 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10652:3
  struct_ma_lpf_node_config_570426808 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10662:9
    lpf*: ma_lpf_config_570426003
  ma_lpf_node_config_570426810 = struct_ma_lpf_node_config_570426809 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10666:3
  struct_ma_lpf_node_570426812 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10671:9
    lpf*: ma_lpf_570426007
  ma_lpf_node_570426814 = struct_ma_lpf_node_570426813 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10675:3
  struct_ma_hpf_node_config_570426816 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10685:9
    hpf*: ma_hpf_config_570426025
  ma_hpf_node_config_570426818 = struct_ma_hpf_node_config_570426817 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10689:3
  struct_ma_hpf_node_570426820 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10694:9
    hpf*: ma_hpf_570426029
  ma_hpf_node_570426822 = struct_ma_hpf_node_570426821 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10698:3
  struct_ma_bpf_node_config_570426824 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10708:9
    bpf*: ma_bpf_config_570426041
  ma_bpf_node_config_570426826 = struct_ma_bpf_node_config_570426825 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10712:3
  struct_ma_bpf_node_570426828 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10717:9
    bpf*: ma_bpf_570426045
  ma_bpf_node_570426830 = struct_ma_bpf_node_570426829 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10721:3
  struct_ma_notch_node_config_570426832 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10731:9
    notch*: ma_notch_config_570426051
  ma_notch_node_config_570426834 = struct_ma_notch_node_config_570426833 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10735:3
  struct_ma_notch_node_570426836 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10740:9
    notch*: ma_notch2_570426055
  ma_notch_node_570426838 = struct_ma_notch_node_570426837 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10744:3
  struct_ma_peak_node_config_570426840 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10754:9
    peak*: ma_peak_config_570426061
  ma_peak_node_config_570426842 = struct_ma_peak_node_config_570426841 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10758:3
  struct_ma_peak_node_570426844 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10763:9
    peak*: ma_peak2_570426065
  ma_peak_node_570426846 = struct_ma_peak_node_570426845 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10767:3
  struct_ma_loshelf_node_config_570426848 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10777:9
    loshelf*: ma_loshelf_config_570426071
  ma_loshelf_node_config_570426850 = struct_ma_loshelf_node_config_570426849 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10781:3
  struct_ma_loshelf_node_570426852 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10786:9
    loshelf*: ma_loshelf2_570426075
  ma_loshelf_node_570426854 = struct_ma_loshelf_node_570426853 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10790:3
  struct_ma_hishelf_node_config_570426856 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10800:9
    hishelf*: ma_hishelf_config_570426081
  ma_hishelf_node_config_570426858 = struct_ma_hishelf_node_config_570426857 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10804:3
  struct_ma_hishelf_node_570426860 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10809:9
    hishelf*: ma_hishelf2_570426085
  ma_hishelf_node_570426862 = struct_ma_hishelf_node_570426861 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10813:3
  struct_ma_delay_node_config_570426864 {.pure, inheritable, bycopy.} = object
    nodeConfig*: ma_node_config_570426767 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10820:9
    delay*: ma_delay_config_570426089
  ma_delay_node_config_570426866 = struct_ma_delay_node_config_570426865 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10824:3
  struct_ma_delay_node_570426868 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10829:9
    delay*: ma_delay_570426093
  ma_delay_node_570426870 = struct_ma_delay_node_570426869 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10833:3
  ma_engine_570426872 = struct_ma_engine_570426875 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10849:26
  struct_ma_engine_570426874 {.pure, inheritable, bycopy.} = object
    nodeGraph*: ma_node_graph_570426747 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:11046:8
    pResourceManager*: ptr ma_resource_manager_570426691
    pDevice*: ptr ma_device_570426331
    pLog*: ptr ma_log_570425973
    sampleRate*: ma_uint32_570425834
    listenerCount*: ma_uint32_570425834
    listeners*: array[4'i64, ma_spatializer_listener_570426149]
    allocationCallbacks*: ma_allocation_callbacks_570425921
    ownsResourceManager*: ma_bool8_570425842
    ownsDevice*: ma_bool8_570425842
    inlinedSoundLock*: ma_spinlock_570425947
    pInlinedSoundHead*: ptr ma_sound_inlined_570426905
    inlinedSoundCount*: ma_uint32_570425834
    spatializationVolumeSmoothTimeInFrames*: ma_uint32_570425834
    defaultVolumeSmoothTimeInFrames*: ma_uint32_570425834
    monoExpansionMode*: ma_mono_expansion_mode_570426191
    onProcess*: ma_engine_process_proc_570426913
    pProcessUserData*: pointer
  ma_sound_570426876 = struct_ma_sound_570426879 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10850:26
  struct_ma_sound_570426878 {.pure, inheritable, bycopy.} = object
    engineNode*: ma_engine_node_570426895 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10976:8
    pDataSource*: pointer
    seekTarget*: ma_uint64_570425838
    atEnd*: ma_bool32_570425844
    notifications*: ma_sound_notifications_570426899
    ownsDataSource*: ma_bool8_570425842
    pResourceManagerDataSource*: ptr ma_resource_manager_data_source_570426707
    resourceManagerDoneNotification*: ma_async_notification_callbacks_570426277
  ma_sound_flags_570426882 = enum_ma_sound_flags_570426881 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10868:3
  ma_engine_node_type_570426886 = enum_ma_engine_node_type_570426885 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10880:3
  struct_ma_engine_node_config_570426888 {.pure, inheritable, bycopy.} = object
    pEngine*: ptr ma_engine_570426873 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10882:9
    type_field*: ma_engine_node_type_570426887
    channelsIn*: ma_uint32_570425834
    channelsOut*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    volumeSmoothTimeInPCMFrames*: ma_uint32_570425834
    monoExpansionMode*: ma_mono_expansion_mode_570426191
    isPitchDisabled*: ma_bool8_570425842
    isSpatializationDisabled*: ma_bool8_570425842
    pinnedListenerIndex*: ma_uint8_570425826
  ma_engine_node_config_570426890 = struct_ma_engine_node_config_570426889 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10894:3
  struct_ma_engine_node_fadeSettings_t {.pure, inheritable, bycopy.} = object
    volumeBeg*: ma_atomic_float_570425941
    volumeEnd*: ma_atomic_float_570425941
    fadeLengthInFrames*: ma_atomic_uint64_570425937
    absoluteGlobalTimeInFrames*: ma_atomic_uint64_570425937
  struct_ma_engine_node_570426892 {.pure, inheritable, bycopy.} = object
    baseNode*: ma_node_base_570426777 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10900:9
    pEngine*: ptr ma_engine_570426873
    sampleRate*: ma_uint32_570425834
    volumeSmoothTimeInPCMFrames*: ma_uint32_570425834
    monoExpansionMode*: ma_mono_expansion_mode_570426191
    fader*: ma_fader_570426121
    resampler*: ma_linear_resampler_570426165
    spatializer*: ma_spatializer_570426157
    panner*: ma_panner_570426113
    volumeGainer*: ma_gainer_570426101
    volume*: ma_atomic_float_570425941
    pitch*: float32
    oldPitch*: float32
    oldDopplerPitch*: float32
    isPitchDisabled*: ma_bool32_570425844
    isSpatializationDisabled*: ma_bool32_570425844
    pinnedListenerIndex*: ma_uint32_570425834
    fadeSettings*: struct_ma_engine_node_fadeSettings_t
    internal_ownsHeap*: ma_bool8_570425842
    internal_pHeap*: pointer
  ma_engine_node_570426894 = struct_ma_engine_node_570426893 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10932:3
  struct_ma_sound_notifications_570426896 {.pure, inheritable, bycopy.} = object
    pLoadedFence*: ptr ma_fence_570426271 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10942:9
    onLoaded*: proc (a0: pointer; a1: ptr ma_sound_570426877): void {.cdecl.}
    onAtEnd*: proc (a0: pointer; a1: ptr ma_sound_570426877): void {.cdecl.}
    onProcess*: proc (a0: pointer; a1: ptr ma_sound_570426877; a2: ptr float32;
                      a3: ma_uint64_570425838): void {.cdecl.}
    pUserData*: pointer
  ma_sound_notifications_570426898 = struct_ma_sound_notifications_570426897 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10949:3
  struct_ma_sound_config_570426900 {.pure, inheritable, bycopy.} = object
    pFilePath*: cstring      ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10954:9
    pFilePathW*: ptr wchar_t_570426309
    pDataSource*: pointer
    pInitialAttachment*: pointer
    initialAttachmentInputBusIndex*: ma_uint32_570425834
    channelsIn*: ma_uint32_570425834
    channelsOut*: ma_uint32_570425834
    monoExpansionMode*: ma_mono_expansion_mode_570426191
    flags*: ma_uint32_570425834
    volumeSmoothTimeInPCMFrames*: ma_uint32_570425834
    initialSeekPointInPCMFrames*: ma_uint64_570425838
    rangeBegInPCMFrames*: ma_uint64_570425838
    rangeEndInPCMFrames*: ma_uint64_570425838
    loopPointBegInPCMFrames*: ma_uint64_570425838
    loopPointEndInPCMFrames*: ma_uint64_570425838
    pNotifications*: ptr ma_sound_notifications_570426899
  ma_sound_config_570426902 = struct_ma_sound_config_570426901 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10972:3
  ma_sound_inlined_570426904 = struct_ma_sound_inlined_570426907 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10996:33
  struct_ma_sound_inlined_570426906 {.pure, inheritable, bycopy.} = object
    sound*: ma_sound_570426877 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10997:8
    pNext*: ptr ma_sound_inlined_570426905
    pPrev*: ptr ma_sound_inlined_570426905
  ma_sound_group_config_570426908 = ma_sound_config_570426903 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:11005:25
  ma_sound_group_570426910 = ma_sound_570426877 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:11006:25
  ma_engine_process_proc_570426912 = proc (a0: pointer; a1: ptr float32;
      a2: ma_uint64_570425838): void {.cdecl.} ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:11010:17
  struct_ma_engine_config_570426914 {.pure, inheritable, bycopy.} = object
    pResourceManager*: ptr ma_resource_manager_570426691 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:11012:9
    pContext*: ptr ma_context_570426323
    pDevice*: ptr ma_device_570426331
    pPlaybackDeviceID*: ptr ma_device_id_570426573
    dataCallback*: ma_device_data_proc_570426557
    notificationCallback*: ma_device_notification_proc_570426555
    pLog*: ptr ma_log_570425973
    listenerCount*: ma_uint32_570425834
    channels*: ma_uint32_570425834
    sampleRate*: ma_uint32_570425834
    periodSizeInFrames*: ma_uint32_570425834
    periodSizeInMilliseconds*: ma_uint32_570425834
    spatializationVolumeSmoothTimeInFrames*: ma_uint32_570425834
    spatializationVolumeSmoothTimeInMilliseconds*: ma_uint32_570425834
    defaultVolumeSmoothTimeInFrames*: ma_uint32_570425834
    preMixStackSizeInBytes*: ma_uint32_570425834
    allocationCallbacks*: ma_allocation_callbacks_570425921
    noAutoStart*: ma_bool32_570425844
    noDevice*: ma_bool32_570425844
    monoExpansionMode*: ma_mono_expansion_mode_570426191
    pResourceManagerVFS*: pointer
    onProcess*: ma_engine_process_proc_570426913
    pProcessUserData*: pointer
  ma_engine_config_570426916 = struct_ma_engine_config_570426915 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:11041:3
  compiler_darwin_pthread_t_570426918 = ptr struct_opaque_pthread_t_570426925 ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_types.h:118:35
  compiler_darwin_pthread_mutex_t_570426920 = struct_opaque_pthread_mutex_t_570426927 ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_types.h:113:40
  compiler_darwin_pthread_cond_t_570426922 = struct_opaque_pthread_cond_t_570426929 ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_types.h:110:39
  struct_opaque_pthread_t_570426924 {.pure, inheritable, bycopy.} = object
    compiler_sig*: int64     ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_types.h:103:8
    compiler_cleanup_stack*: ptr struct_darwin_pthread_handler_rec_570426931
    compiler_opaque*: array[8176'i64, int8]
  struct_opaque_pthread_mutex_t_570426926 {.pure, inheritable, bycopy.} = object
    compiler_sig*: int64     ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_types.h:78:8
    compiler_opaque*: array[56'i64, int8]
  struct_opaque_pthread_cond_t_570426928 {.pure, inheritable, bycopy.} = object
    compiler_sig*: int64     ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_types.h:68:8
    compiler_opaque*: array[40'i64, int8]
  struct_darwin_pthread_handler_rec_570426930 {.pure, inheritable, bycopy.} = object
    compiler_routine*: proc (a0: pointer): void {.cdecl.} ## Generated based on /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_pthread/_pthread_types.h:57:8
    compiler_arg*: pointer
    compiler_next*: ptr struct_darwin_pthread_handler_rec_570426931
  ma_pulsewave_570426677 = (when declared(ma_pulsewave):
    when ownSizeof(ma_pulsewave) != ownSizeof(ma_pulsewave_570426676):
      static :
        warning("Declaration of " & "ma_pulsewave" &
            " exists but with different size")
    ma_pulsewave
  else:
    ma_pulsewave_570426676)
  struct_ma_device_op_queue_570426543 = (when declared(struct_ma_device_op_queue):
    when ownSizeof(struct_ma_device_op_queue) !=
        ownSizeof(struct_ma_device_op_queue_570426542):
      static :
        warning("Declaration of " & "struct_ma_device_op_queue" &
            " exists but with different size")
    struct_ma_device_op_queue
  else:
    struct_ma_device_op_queue_570426542)
  ma_waveform_config_570426665 = (when declared(ma_waveform_config):
    when ownSizeof(ma_waveform_config) != ownSizeof(ma_waveform_config_570426664):
      static :
        warning("Declaration of " & "ma_waveform_config" &
            " exists but with different size")
    ma_waveform_config
  else:
    ma_waveform_config_570426664)
  enum_ma_resource_manager_data_supply_type_570426731 = (when declared(
      enum_ma_resource_manager_data_supply_type):
    when ownSizeof(enum_ma_resource_manager_data_supply_type) !=
        ownSizeof(enum_ma_resource_manager_data_supply_type_570426730):
      static :
        warning("Declaration of " & "enum_ma_resource_manager_data_supply_type" &
            " exists but with different size")
    enum_ma_resource_manager_data_supply_type
  else:
    enum_ma_resource_manager_data_supply_type_570426730)
  struct_ma_data_converter_config_570426201 = (when declared(
      struct_ma_data_converter_config):
    when ownSizeof(struct_ma_data_converter_config) !=
        ownSizeof(struct_ma_data_converter_config_570426200):
      static :
        warning("Declaration of " & "struct_ma_data_converter_config" &
            " exists but with different size")
    struct_ma_data_converter_config
  else:
    struct_ma_data_converter_config_570426200)
  ma_bpf2_570426037 = (when declared(ma_bpf2):
    when ownSizeof(ma_bpf2) != ownSizeof(ma_bpf2_570426036):
      static :
        warning("Declaration of " & "ma_bpf2" &
            " exists but with different size")
    ma_bpf2
  else:
    ma_bpf2_570426036)
  union_ma_device_id_570426571 = (when declared(union_ma_device_id):
    when ownSizeof(union_ma_device_id) != ownSizeof(union_ma_device_id_570426570):
      static :
        warning("Declaration of " & "union_ma_device_id" &
            " exists but with different size")
    union_ma_device_id
  else:
    union_ma_device_id_570426570)
  ma_device_descriptor_570426339 = (when declared(ma_device_descriptor):
    when ownSizeof(ma_device_descriptor) != ownSizeof(ma_device_descriptor_570426338):
      static :
        warning("Declaration of " & "ma_device_descriptor" &
            " exists but with different size")
    ma_device_descriptor
  else:
    ma_device_descriptor_570426338)
  struct_ma_event_570425957 = (when declared(struct_ma_event):
    when ownSizeof(struct_ma_event) != ownSizeof(struct_ma_event_570425956):
      static :
        warning("Declaration of " & "struct_ma_event" &
            " exists but with different size")
    struct_ma_event
  else:
    struct_ma_event_570425956)
  ma_read_proc_570426609 = (when declared(ma_read_proc):
    when ownSizeof(ma_read_proc) != ownSizeof(ma_read_proc_570426608):
      static :
        warning("Declaration of " & "ma_read_proc" &
            " exists but with different size")
    ma_read_proc
  else:
    ma_read_proc_570426608)
  ma_ptr_570425852 = (when declared(ma_ptr):
    when ownSizeof(ma_ptr) != ownSizeof(ma_ptr_570425851):
      static :
        warning("Declaration of " & "ma_ptr" & " exists but with different size")
    ma_ptr
  else:
    ma_ptr_570425851)
  struct_ma_lpf1_config_570425987 = (when declared(struct_ma_lpf1_config):
    when ownSizeof(struct_ma_lpf1_config) != ownSizeof(struct_ma_lpf1_config_570425986):
      static :
        warning("Declaration of " & "struct_ma_lpf1_config" &
            " exists but with different size")
    struct_ma_lpf1_config
  else:
    struct_ma_lpf1_config_570425986)
  ma_channel_converter_570426199 = (when declared(ma_channel_converter):
    when ownSizeof(ma_channel_converter) != ownSizeof(ma_channel_converter_570426198):
      static :
        warning("Declaration of " & "ma_channel_converter" &
            " exists but with different size")
    ma_channel_converter
  else:
    ma_channel_converter_570426198)
  struct_ma_stack_570426743 = (when declared(struct_ma_stack):
    when ownSizeof(struct_ma_stack) != ownSizeof(struct_ma_stack_570426742):
      static :
        warning("Declaration of " & "struct_ma_stack" &
            " exists but with different size")
    struct_ma_stack
  else:
    struct_ma_stack_570426742)
  ma_log_570425973 = (when declared(ma_log):
    when ownSizeof(ma_log) != ownSizeof(ma_log_570425972):
      static :
        warning("Declaration of " & "ma_log" & " exists but with different size")
    ma_log
  else:
    ma_log_570425972)
  ma_fader_570426121 = (when declared(ma_fader):
    when ownSizeof(ma_fader) != ownSizeof(ma_fader_570426120):
      static :
        warning("Declaration of " & "ma_fader" &
            " exists but with different size")
    ma_fader
  else:
    ma_fader_570426120)
  ma_device_backend_info_570426509 = (when declared(ma_device_backend_info):
    when ownSizeof(ma_device_backend_info) != ownSizeof(ma_device_backend_info_570426508):
      static :
        warning("Declaration of " & "ma_device_backend_info" &
            " exists but with different size")
    ma_device_backend_info
  else:
    ma_device_backend_info_570426508)
  struct_ma_lpf_570426005 = (when declared(struct_ma_lpf):
    when ownSizeof(struct_ma_lpf) != ownSizeof(struct_ma_lpf_570426004):
      static :
        warning("Declaration of " & "struct_ma_lpf" &
            " exists but with different size")
    struct_ma_lpf
  else:
    struct_ma_lpf_570426004)
  struct_ma_lpf_node_config_570426809 = (when declared(struct_ma_lpf_node_config):
    when ownSizeof(struct_ma_lpf_node_config) !=
        ownSizeof(struct_ma_lpf_node_config_570426808):
      static :
        warning("Declaration of " & "struct_ma_lpf_node_config" &
            " exists but with different size")
    struct_ma_lpf_node_config
  else:
    struct_ma_lpf_node_config_570426808)
  struct_ma_panner_config_570426107 = (when declared(struct_ma_panner_config):
    when ownSizeof(struct_ma_panner_config) !=
        ownSizeof(struct_ma_panner_config_570426106):
      static :
        warning("Declaration of " & "struct_ma_panner_config" &
            " exists but with different size")
    struct_ma_panner_config
  else:
    struct_ma_panner_config_570426106)
  struct_ma_sound_inlined_570426907 = (when declared(struct_ma_sound_inlined):
    when ownSizeof(struct_ma_sound_inlined) !=
        ownSizeof(struct_ma_sound_inlined_570426906):
      static :
        warning("Declaration of " & "struct_ma_sound_inlined" &
            " exists but with different size")
    struct_ma_sound_inlined
  else:
    struct_ma_sound_inlined_570426906)
  ma_slot_allocator_570426297 = (when declared(ma_slot_allocator):
    when ownSizeof(ma_slot_allocator) != ownSizeof(ma_slot_allocator_570426296):
      static :
        warning("Declaration of " & "ma_slot_allocator" &
            " exists but with different size")
    ma_slot_allocator
  else:
    ma_slot_allocator_570426296)
  ma_job_570426299 = (when declared(ma_job):
    when ownSizeof(ma_job) != ownSizeof(ma_job_570426298):
      static :
        warning("Declaration of " & "ma_job" & " exists but with different size")
    ma_job
  else:
    ma_job_570426298)
  struct_ma_gainer_570426099 = (when declared(struct_ma_gainer):
    when ownSizeof(struct_ma_gainer) != ownSizeof(struct_ma_gainer_570426098):
      static :
        warning("Declaration of " & "struct_ma_gainer" &
            " exists but with different size")
    struct_ma_gainer
  else:
    struct_ma_gainer_570426098)
  ma_proc_570425854 = (when declared(ma_proc):
    when ownSizeof(ma_proc) != ownSizeof(ma_proc_570425853):
      static :
        warning("Declaration of " & "ma_proc" &
            " exists but with different size")
    ma_proc
  else:
    ma_proc_570425853)
  struct_ma_context_config_pulseaudio_570426391 = (when declared(
      struct_ma_context_config_pulseaudio):
    when ownSizeof(struct_ma_context_config_pulseaudio) !=
        ownSizeof(struct_ma_context_config_pulseaudio_570426390):
      static :
        warning("Declaration of " & "struct_ma_context_config_pulseaudio" &
            " exists but with different size")
    struct_ma_context_config_pulseaudio
  else:
    struct_ma_context_config_pulseaudio_570426390)
  ma_node_graph_config_570426783 = (when declared(ma_node_graph_config):
    when ownSizeof(ma_node_graph_config) != ownSizeof(ma_node_graph_config_570426782):
      static :
        warning("Declaration of " & "ma_node_graph_config" &
            " exists but with different size")
    ma_node_graph_config
  else:
    ma_node_graph_config_570426782)
  ma_biquad_node_570426807 = (when declared(ma_biquad_node):
    when ownSizeof(ma_biquad_node) != ownSizeof(ma_biquad_node_570426806):
      static :
        warning("Declaration of " & "ma_biquad_node" &
            " exists but with different size")
    ma_biquad_node
  else:
    ma_biquad_node_570426806)
  enum_ma_seek_origin_570426593 = (when declared(enum_ma_seek_origin):
    when ownSizeof(enum_ma_seek_origin) != ownSizeof(enum_ma_seek_origin_570426592):
      static :
        warning("Declaration of " & "enum_ma_seek_origin" &
            " exists but with different size")
    enum_ma_seek_origin
  else:
    enum_ma_seek_origin_570426592)
  struct_ma_device_config_webaudio_570426491 = (when declared(
      struct_ma_device_config_webaudio):
    when ownSizeof(struct_ma_device_config_webaudio) !=
        ownSizeof(struct_ma_device_config_webaudio_570426490):
      static :
        warning("Declaration of " & "struct_ma_device_config_webaudio" &
            " exists but with different size")
    struct_ma_device_config_webaudio
  else:
    struct_ma_device_config_webaudio_570426490)
  enum_ma_noise_type_570426679 = (when declared(enum_ma_noise_type):
    when ownSizeof(enum_ma_noise_type) != ownSizeof(enum_ma_noise_type_570426678):
      static :
        warning("Declaration of " & "enum_ma_noise_type" &
            " exists but with different size")
    enum_ma_noise_type
  else:
    enum_ma_noise_type_570426678)
  struct_ma_engine_node_config_570426889 = (when declared(
      struct_ma_engine_node_config):
    when ownSizeof(struct_ma_engine_node_config) !=
        ownSizeof(struct_ma_engine_node_config_570426888):
      static :
        warning("Declaration of " & "struct_ma_engine_node_config" &
            " exists but with different size")
    struct_ma_engine_node_config
  else:
    struct_ma_engine_node_config_570426888)
  struct_ma_context_config_aaudio_570426459 = (when declared(
      struct_ma_context_config_aaudio):
    when ownSizeof(struct_ma_context_config_aaudio) !=
        ownSizeof(struct_ma_context_config_aaudio_570426458):
      static :
        warning("Declaration of " & "struct_ma_context_config_aaudio" &
            " exists but with different size")
    struct_ma_context_config_aaudio
  else:
    struct_ma_context_config_aaudio_570426458)
  struct_opaque_pthread_mutex_t_570426927 = (when declared(
      struct_opaque_pthread_mutex_t):
    when ownSizeof(struct_opaque_pthread_mutex_t) !=
        ownSizeof(struct_opaque_pthread_mutex_t_570426926):
      static :
        warning("Declaration of " & "struct_opaque_pthread_mutex_t" &
            " exists but with different size")
    struct_opaque_pthread_mutex_t
  else:
    struct_opaque_pthread_mutex_t_570426926)
  enum_ma_standard_channel_map_570425915 = (when declared(
      enum_ma_standard_channel_map):
    when ownSizeof(enum_ma_standard_channel_map) !=
        ownSizeof(enum_ma_standard_channel_map_570425914):
      static :
        warning("Declaration of " & "enum_ma_standard_channel_map" &
            " exists but with different size")
    enum_ma_standard_channel_map
  else:
    enum_ma_standard_channel_map_570425914)
  struct_ma_hpf1_570426015 = (when declared(struct_ma_hpf1):
    when ownSizeof(struct_ma_hpf1) != ownSizeof(struct_ma_hpf1_570426014):
      static :
        warning("Declaration of " & "struct_ma_hpf1" &
            " exists but with different size")
    struct_ma_hpf1
  else:
    struct_ma_hpf1_570426014)
  struct_ma_data_source_config_570426221 = (when declared(
      struct_ma_data_source_config):
    when ownSizeof(struct_ma_data_source_config) !=
        ownSizeof(struct_ma_data_source_config_570426220):
      static :
        warning("Declaration of " & "struct_ma_data_source_config" &
            " exists but with different size")
    struct_ma_data_source_config
  else:
    struct_ma_data_source_config_570426220)
  enum_ma_channel_mix_mode_570425904 = (when declared(enum_ma_channel_mix_mode):
    when ownSizeof(enum_ma_channel_mix_mode) !=
        ownSizeof(enum_ma_channel_mix_mode_570425903):
      static :
        warning("Declaration of " & "enum_ma_channel_mix_mode" &
            " exists but with different size")
    enum_ma_channel_mix_mode
  else:
    enum_ma_channel_mix_mode_570425903)
  struct_ma_delay_config_570426087 = (when declared(struct_ma_delay_config):
    when ownSizeof(struct_ma_delay_config) != ownSizeof(struct_ma_delay_config_570426086):
      static :
        warning("Declaration of " & "struct_ma_delay_config" &
            " exists but with different size")
    struct_ma_delay_config
  else:
    struct_ma_delay_config_570426086)
  ma_panner_config_570426109 = (when declared(ma_panner_config):
    when ownSizeof(ma_panner_config) != ownSizeof(ma_panner_config_570426108):
      static :
        warning("Declaration of " & "ma_panner_config" &
            " exists but with different size")
    ma_panner_config
  else:
    ma_panner_config_570426108)
  enum_ma_positioning_570426135 = (when declared(enum_ma_positioning):
    when ownSizeof(enum_ma_positioning) != ownSizeof(enum_ma_positioning_570426134):
      static :
        warning("Declaration of " & "enum_ma_positioning" &
            " exists but with different size")
    enum_ma_positioning
  else:
    enum_ma_positioning_570426134)
  struct_ma_audio_buffer_config_570426233 = (when declared(
      struct_ma_audio_buffer_config):
    when ownSizeof(struct_ma_audio_buffer_config) !=
        ownSizeof(struct_ma_audio_buffer_config_570426232):
      static :
        warning("Declaration of " & "struct_ma_audio_buffer_config" &
            " exists but with different size")
    struct_ma_audio_buffer_config
  else:
    struct_ma_audio_buffer_config_570426232)
  ma_device_info_570426577 = (when declared(ma_device_info):
    when ownSizeof(ma_device_info) != ownSizeof(ma_device_info_570426576):
      static :
        warning("Declaration of " & "ma_device_info" &
            " exists but with different size")
    ma_device_info
  else:
    ma_device_info_570426576)
  ma_encoder_uninit_proc_570426651 = (when declared(ma_encoder_uninit_proc):
    when ownSizeof(ma_encoder_uninit_proc) != ownSizeof(ma_encoder_uninit_proc_570426650):
      static :
        warning("Declaration of " & "ma_encoder_uninit_proc" &
            " exists but with different size")
    ma_encoder_uninit_proc
  else:
    ma_encoder_uninit_proc_570426650)
  compiler_darwin_pthread_t_570426919 = (when declared(compiler_darwin_pthread_t):
    when ownSizeof(compiler_darwin_pthread_t) !=
        ownSizeof(compiler_darwin_pthread_t_570426918):
      static :
        warning("Declaration of " & "compiler_darwin_pthread_t" &
            " exists but with different size")
    compiler_darwin_pthread_t
  else:
    compiler_darwin_pthread_t_570426918)
  ma_hpf2_config_570426013 = (when declared(ma_hpf2_config):
    when ownSizeof(ma_hpf2_config) != ownSizeof(ma_hpf2_config_570426012):
      static :
        warning("Declaration of " & "ma_hpf2_config" &
            " exists but with different size")
    ma_hpf2_config
  else:
    ma_hpf2_config_570426012)
  ma_job_proc_570426303 = (when declared(ma_job_proc):
    when ownSizeof(ma_job_proc) != ownSizeof(ma_job_proc_570426302):
      static :
        warning("Declaration of " & "ma_job_proc" &
            " exists but with different size")
    ma_job_proc
  else:
    ma_job_proc_570426302)
  ma_uint64_570425838 = (when declared(ma_uint64):
    when ownSizeof(ma_uint64) != ownSizeof(ma_uint64_570425837):
      static :
        warning("Declaration of " & "ma_uint64" &
            " exists but with different size")
    ma_uint64
  else:
    ma_uint64_570425837)
  struct_ma_context_config_wasapi_570426351 = (when declared(
      struct_ma_context_config_wasapi):
    when ownSizeof(struct_ma_context_config_wasapi) !=
        ownSizeof(struct_ma_context_config_wasapi_570426350):
      static :
        warning("Declaration of " & "struct_ma_context_config_wasapi" &
            " exists but with different size")
    struct_ma_context_config_wasapi
  else:
    struct_ma_context_config_wasapi_570426350)
  struct_ma_fader_570426119 = (when declared(struct_ma_fader):
    when ownSizeof(struct_ma_fader) != ownSizeof(struct_ma_fader_570426118):
      static :
        warning("Declaration of " & "struct_ma_fader" &
            " exists but with different size")
    struct_ma_fader
  else:
    struct_ma_fader_570426118)
  ma_audio_buffer_config_570426235 = (when declared(ma_audio_buffer_config):
    when ownSizeof(ma_audio_buffer_config) != ownSizeof(ma_audio_buffer_config_570426234):
      static :
        warning("Declaration of " & "ma_audio_buffer_config" &
            " exists but with different size")
    ma_audio_buffer_config
  else:
    ma_audio_buffer_config_570426234)
  struct_ma_device_config_coreaudio_570426387 = (when declared(
      struct_ma_device_config_coreaudio):
    when ownSizeof(struct_ma_device_config_coreaudio) !=
        ownSizeof(struct_ma_device_config_coreaudio_570426386):
      static :
        warning("Declaration of " & "struct_ma_device_config_coreaudio" &
            " exists but with different size")
    struct_ma_device_config_coreaudio
  else:
    struct_ma_device_config_coreaudio_570426386)
  ma_int16_570425828 = (when declared(ma_int16):
    when ownSizeof(ma_int16) != ownSizeof(ma_int16_570425827):
      static :
        warning("Declaration of " & "ma_int16" &
            " exists but with different size")
    ma_int16
  else:
    ma_int16_570425827)
  ma_device_config_audio4_570426429 = (when declared(ma_device_config_audio4):
    when ownSizeof(ma_device_config_audio4) !=
        ownSizeof(ma_device_config_audio4_570426428):
      static :
        warning("Declaration of " & "ma_device_config_audio4" &
            " exists but with different size")
    ma_device_config_audio4
  else:
    ma_device_config_audio4_570426428)
  struct_ma_hpf_node_570426821 = (when declared(struct_ma_hpf_node):
    when ownSizeof(struct_ma_hpf_node) != ownSizeof(struct_ma_hpf_node_570426820):
      static :
        warning("Declaration of " & "struct_ma_hpf_node" &
            " exists but with different size")
    struct_ma_hpf_node
  else:
    struct_ma_hpf_node_570426820)
  ma_channel_converter_config_570426195 = (when declared(
      ma_channel_converter_config):
    when ownSizeof(ma_channel_converter_config) !=
        ownSizeof(ma_channel_converter_config_570426194):
      static :
        warning("Declaration of " & "ma_channel_converter_config" &
            " exists but with different size")
    ma_channel_converter_config
  else:
    ma_channel_converter_config_570426194)
  ma_audio_buffer_ref_570426231 = (when declared(ma_audio_buffer_ref):
    when ownSizeof(ma_audio_buffer_ref) != ownSizeof(ma_audio_buffer_ref_570426230):
      static :
        warning("Declaration of " & "ma_audio_buffer_ref" &
            " exists but with different size")
    ma_audio_buffer_ref
  else:
    ma_audio_buffer_ref_570426230)
  struct_ma_fence_570426269 = (when declared(struct_ma_fence):
    when ownSizeof(struct_ma_fence) != ownSizeof(struct_ma_fence_570426268):
      static :
        warning("Declaration of " & "struct_ma_fence" &
            " exists but with different size")
    struct_ma_fence
  else:
    struct_ma_fence_570426268)
  struct_ma_hpf_config_570426023 = (when declared(struct_ma_hpf_config):
    when ownSizeof(struct_ma_hpf_config) != ownSizeof(struct_ma_hpf_config_570426022):
      static :
        warning("Declaration of " & "struct_ma_hpf_config" &
            " exists but with different size")
    struct_ma_hpf_config
  else:
    struct_ma_hpf_config_570426022)
  ma_device_enumeration_result_570426581 = (when declared(
      ma_device_enumeration_result):
    when ownSizeof(ma_device_enumeration_result) !=
        ownSizeof(ma_device_enumeration_result_570426580):
      static :
        warning("Declaration of " & "ma_device_enumeration_result" &
            " exists but with different size")
    ma_device_enumeration_result
  else:
    ma_device_enumeration_result_570426580)
  ma_stream_layout_570425890 = (when declared(ma_stream_layout):
    when ownSizeof(ma_stream_layout) != ownSizeof(ma_stream_layout_570425889):
      static :
        warning("Declaration of " & "ma_stream_layout" &
            " exists but with different size")
    ma_stream_layout
  else:
    ma_stream_layout_570425889)
  struct_ma_device_config_opensl_570426479 = (when declared(
      struct_ma_device_config_opensl):
    when ownSizeof(struct_ma_device_config_opensl) !=
        ownSizeof(struct_ma_device_config_opensl_570426478):
      static :
        warning("Declaration of " & "struct_ma_device_config_opensl" &
            " exists but with different size")
    struct_ma_device_config_opensl
  else:
    struct_ma_device_config_opensl_570426478)
  struct_ma_atomic_vec3f_570426127 = (when declared(struct_ma_atomic_vec3f):
    when ownSizeof(struct_ma_atomic_vec3f) != ownSizeof(struct_ma_atomic_vec3f_570426126):
      static :
        warning("Declaration of " & "struct_ma_atomic_vec3f" &
            " exists but with different size")
    struct_ma_atomic_vec3f
  else:
    struct_ma_atomic_vec3f_570426126)
  ma_loshelf2_570426075 = (when declared(ma_loshelf2):
    when ownSizeof(ma_loshelf2) != ownSizeof(ma_loshelf2_570426074):
      static :
        warning("Declaration of " & "ma_loshelf2" &
            " exists but with different size")
    ma_loshelf2
  else:
    ma_loshelf2_570426074)
  struct_ma_slot_allocator_config_570426287 = (when declared(
      struct_ma_slot_allocator_config):
    when ownSizeof(struct_ma_slot_allocator_config) !=
        ownSizeof(struct_ma_slot_allocator_config_570426286):
      static :
        warning("Declaration of " & "struct_ma_slot_allocator_config" &
            " exists but with different size")
    struct_ma_slot_allocator_config
  else:
    struct_ma_slot_allocator_config_570426286)
  struct_ma_default_vfs_570426605 = (when declared(struct_ma_default_vfs):
    when ownSizeof(struct_ma_default_vfs) != ownSizeof(struct_ma_default_vfs_570426604):
      static :
        warning("Declaration of " & "struct_ma_default_vfs" &
            " exists but with different size")
    struct_ma_default_vfs
  else:
    struct_ma_default_vfs_570426604)
  ma_decoder_read_proc_570426631 = (when declared(ma_decoder_read_proc):
    when ownSizeof(ma_decoder_read_proc) != ownSizeof(ma_decoder_read_proc_570426630):
      static :
        warning("Declaration of " & "ma_decoder_read_proc" &
            " exists but with different size")
    ma_decoder_read_proc
  else:
    ma_decoder_read_proc_570426630)
  ma_decoder_config_570426639 = (when declared(ma_decoder_config):
    when ownSizeof(ma_decoder_config) != ownSizeof(ma_decoder_config_570426638):
      static :
        warning("Declaration of " & "ma_decoder_config" &
            " exists but with different size")
    ma_decoder_config
  else:
    ma_decoder_config_570426638)
  ma_resource_manager_flags_570426725 = (when declared(ma_resource_manager_flags):
    when ownSizeof(ma_resource_manager_flags) !=
        ownSizeof(ma_resource_manager_flags_570426724):
      static :
        warning("Declaration of " & "ma_resource_manager_flags" &
            " exists but with different size")
    ma_resource_manager_flags
  else:
    ma_resource_manager_flags_570426724)
  ma_lpf_config_570426003 = (when declared(ma_lpf_config):
    when ownSizeof(ma_lpf_config) != ownSizeof(ma_lpf_config_570426002):
      static :
        warning("Declaration of " & "ma_lpf_config" &
            " exists but with different size")
    ma_lpf_config
  else:
    ma_lpf_config_570426002)
  ma_resource_manager_config_570426741 = (when declared(
      ma_resource_manager_config):
    when ownSizeof(ma_resource_manager_config) !=
        ownSizeof(ma_resource_manager_config_570426740):
      static :
        warning("Declaration of " & "ma_resource_manager_config" &
            " exists but with different size")
    ma_resource_manager_config
  else:
    ma_resource_manager_config_570426740)
  ma_node_flags_570426755 = (when declared(ma_node_flags):
    when ownSizeof(ma_node_flags) != ownSizeof(ma_node_flags_570426754):
      static :
        warning("Declaration of " & "ma_node_flags" &
            " exists but with different size")
    ma_node_flags
  else:
    ma_node_flags_570426754)
  ma_semaphore_570425963 = (when declared(ma_semaphore):
    when ownSizeof(ma_semaphore) != ownSizeof(ma_semaphore_570425962):
      static :
        warning("Declaration of " & "ma_semaphore" &
            " exists but with different size")
    ma_semaphore
  else:
    ma_semaphore_570425962)
  ma_loshelf_node_config_570426851 = (when declared(ma_loshelf_node_config):
    when ownSizeof(ma_loshelf_node_config) != ownSizeof(ma_loshelf_node_config_570426850):
      static :
        warning("Declaration of " & "ma_loshelf_node_config" &
            " exists but with different size")
    ma_loshelf_node_config
  else:
    ma_loshelf_node_config_570426850)
  struct_ma_resource_manager_570426693 = (when declared(
      struct_ma_resource_manager):
    when ownSizeof(struct_ma_resource_manager) !=
        ownSizeof(struct_ma_resource_manager_570426692):
      static :
        warning("Declaration of " & "struct_ma_resource_manager" &
            " exists but with different size")
    struct_ma_resource_manager
  else:
    struct_ma_resource_manager_570426692)
  ma_resource_manager_data_buffer_node_570426695 = (when declared(
      ma_resource_manager_data_buffer_node):
    when ownSizeof(ma_resource_manager_data_buffer_node) !=
        ownSizeof(ma_resource_manager_data_buffer_node_570426694):
      static :
        warning("Declaration of " & "ma_resource_manager_data_buffer_node" &
            " exists but with different size")
    ma_resource_manager_data_buffer_node
  else:
    ma_resource_manager_data_buffer_node_570426694)
  ma_resource_manager_pipeline_notifications_570426721 = (when declared(
      ma_resource_manager_pipeline_notifications):
    when ownSizeof(ma_resource_manager_pipeline_notifications) !=
        ownSizeof(ma_resource_manager_pipeline_notifications_570426720):
      static :
        warning("Declaration of " & "ma_resource_manager_pipeline_notifications" &
            " exists but with different size")
    ma_resource_manager_pipeline_notifications
  else:
    ma_resource_manager_pipeline_notifications_570426720)
  ma_pthread_mutex_t_570425860 = (when declared(ma_pthread_mutex_t):
    when ownSizeof(ma_pthread_mutex_t) != ownSizeof(ma_pthread_mutex_t_570425859):
      static :
        warning("Declaration of " & "ma_pthread_mutex_t" &
            " exists but with different size")
    ma_pthread_mutex_t
  else:
    ma_pthread_mutex_t_570425859)
  ma_atomic_uint32_570425929 = (when declared(ma_atomic_uint32):
    when ownSizeof(ma_atomic_uint32) != ownSizeof(ma_atomic_uint32_570425928):
      static :
        warning("Declaration of " & "ma_atomic_uint32" &
            " exists but with different size")
    ma_atomic_uint32
  else:
    ma_atomic_uint32_570425928)
  struct_ma_node_vtable_570426761 = (when declared(struct_ma_node_vtable):
    when ownSizeof(struct_ma_node_vtable) != ownSizeof(struct_ma_node_vtable_570426760):
      static :
        warning("Declaration of " & "struct_ma_node_vtable" &
            " exists but with different size")
    struct_ma_node_vtable
  else:
    struct_ma_node_vtable_570426760)
  ma_device_config_sndio_570426421 = (when declared(ma_device_config_sndio):
    when ownSizeof(ma_device_config_sndio) != ownSizeof(ma_device_config_sndio_570426420):
      static :
        warning("Declaration of " & "ma_device_config_sndio" &
            " exists but with different size")
    ma_device_config_sndio
  else:
    ma_device_config_sndio_570426420)
  struct_ma_engine_node_570426893 = (when declared(struct_ma_engine_node):
    when ownSizeof(struct_ma_engine_node) != ownSizeof(struct_ma_engine_node_570426892):
      static :
        warning("Declaration of " & "struct_ma_engine_node" &
            " exists but with different size")
    struct_ma_engine_node
  else:
    struct_ma_engine_node_570426892)
  ma_context_config_570426327 = (when declared(ma_context_config):
    when ownSizeof(ma_context_config) != ownSizeof(ma_context_config_570426326):
      static :
        warning("Declaration of " & "ma_context_config" &
            " exists but with different size")
    ma_context_config
  else:
    ma_context_config_570426326)
  ma_uint32_570425834 = (when declared(ma_uint32):
    when ownSizeof(ma_uint32) != ownSizeof(ma_uint32_570425833):
      static :
        warning("Declaration of " & "ma_uint32" &
            " exists but with different size")
    ma_uint32
  else:
    ma_uint32_570425833)
  ma_hishelf2_570426085 = (when declared(ma_hishelf2):
    when ownSizeof(ma_hishelf2) != ownSizeof(ma_hishelf2_570426084):
      static :
        warning("Declaration of " & "ma_hishelf2" &
            " exists but with different size")
    ma_hishelf2
  else:
    ma_hishelf2_570426084)
  struct_ma_paged_audio_buffer_config_570426249 = (when declared(
      struct_ma_paged_audio_buffer_config):
    when ownSizeof(struct_ma_paged_audio_buffer_config) !=
        ownSizeof(struct_ma_paged_audio_buffer_config_570426248):
      static :
        warning("Declaration of " & "struct_ma_paged_audio_buffer_config" &
            " exists but with different size")
    struct_ma_paged_audio_buffer_config
  else:
    struct_ma_paged_audio_buffer_config_570426248)
  struct_ma_pulsewave_570426675 = (when declared(struct_ma_pulsewave):
    when ownSizeof(struct_ma_pulsewave) != ownSizeof(struct_ma_pulsewave_570426674):
      static :
        warning("Declaration of " & "struct_ma_pulsewave" &
            " exists but with different size")
    struct_ma_pulsewave
  else:
    struct_ma_pulsewave_570426674)
  ma_decoder_570426619 = (when declared(ma_decoder):
    when ownSizeof(ma_decoder) != ownSizeof(ma_decoder_570426618):
      static :
        warning("Declaration of " & "ma_decoder" &
            " exists but with different size")
    ma_decoder
  else:
    ma_decoder_570426618)
  pthread_t_570425858 = (when declared(pthread_t):
    when ownSizeof(pthread_t) != ownSizeof(pthread_t_570425857):
      static :
        warning("Declaration of " & "pthread_t" &
            " exists but with different size")
    pthread_t
  else:
    pthread_t_570425857)
  struct_ma_resource_manager_data_stream_570426705 = (when declared(
      struct_ma_resource_manager_data_stream):
    when ownSizeof(struct_ma_resource_manager_data_stream) !=
        ownSizeof(struct_ma_resource_manager_data_stream_570426704):
      static :
        warning("Declaration of " & "struct_ma_resource_manager_data_stream" &
            " exists but with different size")
    struct_ma_resource_manager_data_stream
  else:
    struct_ma_resource_manager_data_stream_570426704)
  ma_loshelf_node_570426855 = (when declared(ma_loshelf_node):
    when ownSizeof(ma_loshelf_node) != ownSizeof(ma_loshelf_node_570426854):
      static :
        warning("Declaration of " & "ma_loshelf_node" &
            " exists but with different size")
    ma_loshelf_node
  else:
    ma_loshelf_node_570426854)
  struct_ma_async_notification_poll_570426279 = (when declared(
      struct_ma_async_notification_poll):
    when ownSizeof(struct_ma_async_notification_poll) !=
        ownSizeof(struct_ma_async_notification_poll_570426278):
      static :
        warning("Declaration of " & "struct_ma_async_notification_poll" &
            " exists but with different size")
    struct_ma_async_notification_poll
  else:
    struct_ma_async_notification_poll_570426278)
  ma_sound_flags_570426883 = (when declared(ma_sound_flags):
    when ownSizeof(ma_sound_flags) != ownSizeof(ma_sound_flags_570426882):
      static :
        warning("Declaration of " & "ma_sound_flags" &
            " exists but with different size")
    ma_sound_flags
  else:
    ma_sound_flags_570426882)
  struct_ma_device_op_completion_event_570426527 = (when declared(
      struct_ma_device_op_completion_event):
    when ownSizeof(struct_ma_device_op_completion_event) !=
        ownSizeof(struct_ma_device_op_completion_event_570426526):
      static :
        warning("Declaration of " & "struct_ma_device_op_completion_event" &
            " exists but with different size")
    struct_ma_device_op_completion_event
  else:
    struct_ma_device_op_completion_event_570426526)
  ma_device_notification_570426553 = (when declared(ma_device_notification):
    when ownSizeof(ma_device_notification) != ownSizeof(ma_device_notification_570426552):
      static :
        warning("Declaration of " & "ma_device_notification" &
            " exists but with different size")
    ma_device_notification
  else:
    ma_device_notification_570426552)
  ma_fader_config_570426117 = (when declared(ma_fader_config):
    when ownSizeof(ma_fader_config) != ownSizeof(ma_fader_config_570426116):
      static :
        warning("Declaration of " & "ma_fader_config" &
            " exists but with different size")
    ma_fader_config
  else:
    ma_fader_config_570426116)
  ma_loshelf2_config_570426069 = (when declared(ma_loshelf2_config):
    when ownSizeof(ma_loshelf2_config) != ownSizeof(ma_loshelf2_config_570426068):
      static :
        warning("Declaration of " & "ma_loshelf2_config" &
            " exists but with different size")
    ma_loshelf2_config
  else:
    ma_loshelf2_config_570426068)
  ma_paged_audio_buffer_570426255 = (when declared(ma_paged_audio_buffer):
    when ownSizeof(ma_paged_audio_buffer) != ownSizeof(ma_paged_audio_buffer_570426254):
      static :
        warning("Declaration of " & "ma_paged_audio_buffer" &
            " exists but with different size")
    ma_paged_audio_buffer
  else:
    ma_paged_audio_buffer_570426254)
  ma_atomic_int32_570425933 = (when declared(ma_atomic_int32):
    when ownSizeof(ma_atomic_int32) != ownSizeof(ma_atomic_int32_570425932):
      static :
        warning("Declaration of " & "ma_atomic_int32" &
            " exists but with different size")
    ma_atomic_int32
  else:
    ma_atomic_int32_570425932)
  ma_pthread_cond_t_570425864 = (when declared(ma_pthread_cond_t):
    when ownSizeof(ma_pthread_cond_t) != ownSizeof(ma_pthread_cond_t_570425863):
      static :
        warning("Declaration of " & "ma_pthread_cond_t" &
            " exists but with different size")
    ma_pthread_cond_t
  else:
    ma_pthread_cond_t_570425863)
  struct_ma_biquad_570425983 = (when declared(struct_ma_biquad):
    when ownSizeof(struct_ma_biquad) != ownSizeof(struct_ma_biquad_570425982):
      static :
        warning("Declaration of " & "struct_ma_biquad" &
            " exists but with different size")
    struct_ma_biquad
  else:
    struct_ma_biquad_570425982)
  struct_ma_lpf2_570425997 = (when declared(struct_ma_lpf2):
    when ownSizeof(struct_ma_lpf2) != ownSizeof(struct_ma_lpf2_570425996):
      static :
        warning("Declaration of " & "struct_ma_lpf2" &
            " exists but with different size")
    struct_ma_lpf2
  else:
    struct_ma_lpf2_570425996)
  struct_ma_atomic_uint32_570425927 = (when declared(struct_ma_atomic_uint32):
    when ownSizeof(struct_ma_atomic_uint32) !=
        ownSizeof(struct_ma_atomic_uint32_570425926):
      static :
        warning("Declaration of " & "struct_ma_atomic_uint32" &
            " exists but with different size")
    struct_ma_atomic_uint32
  else:
    struct_ma_atomic_uint32_570425926)
  struct_ma_hishelf2_570426083 = (when declared(struct_ma_hishelf2):
    when ownSizeof(struct_ma_hishelf2) != ownSizeof(struct_ma_hishelf2_570426082):
      static :
        warning("Declaration of " & "struct_ma_hishelf2" &
            " exists but with different size")
    struct_ma_hishelf2
  else:
    struct_ma_hishelf2_570426082)
  ma_async_notification_event_570426285 = (when declared(
      ma_async_notification_event):
    when ownSizeof(ma_async_notification_event) !=
        ownSizeof(ma_async_notification_event_570426284):
      static :
        warning("Declaration of " & "ma_async_notification_event" &
            " exists but with different size")
    ma_async_notification_event
  else:
    ma_async_notification_event_570426284)
  ma_delay_node_570426871 = (when declared(ma_delay_node):
    when ownSizeof(ma_delay_node) != ownSizeof(ma_delay_node_570426870):
      static :
        warning("Declaration of " & "ma_delay_node" &
            " exists but with different size")
    ma_delay_node
  else:
    ma_delay_node_570426870)
  ma_device_op_completion_event_570426529 = (when declared(
      ma_device_op_completion_event):
    when ownSizeof(ma_device_op_completion_event) !=
        ownSizeof(ma_device_op_completion_event_570426528):
      static :
        warning("Declaration of " & "ma_device_op_completion_event" &
            " exists but with different size")
    ma_device_op_completion_event
  else:
    ma_device_op_completion_event_570426528)
  struct_ma_hishelf_node_570426861 = (when declared(struct_ma_hishelf_node):
    when ownSizeof(struct_ma_hishelf_node) != ownSizeof(struct_ma_hishelf_node_570426860):
      static :
        warning("Declaration of " & "struct_ma_hishelf_node" &
            " exists but with different size")
    struct_ma_hishelf_node
  else:
    struct_ma_hishelf_node_570426860)
  struct_ma_loshelf2_570426073 = (when declared(struct_ma_loshelf2):
    when ownSizeof(struct_ma_loshelf2) != ownSizeof(struct_ma_loshelf2_570426072):
      static :
        warning("Declaration of " & "struct_ma_loshelf2" &
            " exists but with different size")
    struct_ma_loshelf2
  else:
    struct_ma_loshelf2_570426072)
  ma_device_type_570426561 = (when declared(ma_device_type):
    when ownSizeof(ma_device_type) != ownSizeof(ma_device_type_570426560):
      static :
        warning("Declaration of " & "ma_device_type" &
            " exists but with different size")
    ma_device_type
  else:
    ma_device_type_570426560)
  enum_ma_resample_algorithm_570426177 = (when declared(
      enum_ma_resample_algorithm):
    when ownSizeof(enum_ma_resample_algorithm) !=
        ownSizeof(enum_ma_resample_algorithm_570426176):
      static :
        warning("Declaration of " & "enum_ma_resample_algorithm" &
            " exists but with different size")
    enum_ma_resample_algorithm
  else:
    enum_ma_resample_algorithm_570426176)
  ma_panner_570426113 = (when declared(ma_panner):
    when ownSizeof(ma_panner) != ownSizeof(ma_panner_570426112):
      static :
        warning("Declaration of " & "ma_panner" &
            " exists but with different size")
    ma_panner
  else:
    ma_panner_570426112)
  ma_resource_manager_pipeline_stage_notification_570426717 = (when declared(
      ma_resource_manager_pipeline_stage_notification):
    when ownSizeof(ma_resource_manager_pipeline_stage_notification) !=
        ownSizeof(ma_resource_manager_pipeline_stage_notification_570426716):
      static :
        warning("Declaration of " &
            "ma_resource_manager_pipeline_stage_notification" &
            " exists but with different size")
    ma_resource_manager_pipeline_stage_notification
  else:
    ma_resource_manager_pipeline_stage_notification_570426716)
  struct_ma_device_config_sndio_570426419 = (when declared(
      struct_ma_device_config_sndio):
    when ownSizeof(struct_ma_device_config_sndio) !=
        ownSizeof(struct_ma_device_config_sndio_570426418):
      static :
        warning("Declaration of " & "struct_ma_device_config_sndio" &
            " exists but with different size")
    struct_ma_device_config_sndio
  else:
    struct_ma_device_config_sndio_570426418)
  struct_ma_resource_manager_data_source_config_570426727 = (when declared(
      struct_ma_resource_manager_data_source_config):
    when ownSizeof(struct_ma_resource_manager_data_source_config) !=
        ownSizeof(struct_ma_resource_manager_data_source_config_570426726):
      static :
        warning("Declaration of " &
            "struct_ma_resource_manager_data_source_config" &
            " exists but with different size")
    struct_ma_resource_manager_data_source_config
  else:
    struct_ma_resource_manager_data_source_config_570426726)
  struct_ma_linear_resampler_config_570426159 = (when declared(
      struct_ma_linear_resampler_config):
    when ownSizeof(struct_ma_linear_resampler_config) !=
        ownSizeof(struct_ma_linear_resampler_config_570426158):
      static :
        warning("Declaration of " & "struct_ma_linear_resampler_config" &
            " exists but with different size")
    struct_ma_linear_resampler_config
  else:
    struct_ma_linear_resampler_config_570426158)
  ma_rb_570426259 = (when declared(ma_rb):
    when ownSizeof(ma_rb) != ownSizeof(ma_rb_570426258):
      static :
        warning("Declaration of " & "ma_rb" & " exists but with different size")
    ma_rb
  else:
    ma_rb_570426258)
  ma_hpf_config_570426025 = (when declared(ma_hpf_config):
    when ownSizeof(ma_hpf_config) != ownSizeof(ma_hpf_config_570426024):
      static :
        warning("Declaration of " & "ma_hpf_config" &
            " exists but with different size")
    ma_hpf_config
  else:
    ma_hpf_config_570426024)
  ma_peak_node_config_570426843 = (when declared(ma_peak_node_config):
    when ownSizeof(ma_peak_node_config) != ownSizeof(ma_peak_node_config_570426842):
      static :
        warning("Declaration of " & "ma_peak_node_config" &
            " exists but with different size")
    ma_peak_node_config
  else:
    ma_peak_node_config_570426842)
  struct_ma_device_config_aaudio_570426463 = (when declared(
      struct_ma_device_config_aaudio):
    when ownSizeof(struct_ma_device_config_aaudio) !=
        ownSizeof(struct_ma_device_config_aaudio_570426462):
      static :
        warning("Declaration of " & "struct_ma_device_config_aaudio" &
            " exists but with different size")
    struct_ma_device_config_aaudio
  else:
    struct_ma_device_config_aaudio_570426462)
  ma_log_level_570425872 = (when declared(ma_log_level):
    when ownSizeof(ma_log_level) != ownSizeof(ma_log_level_570425871):
      static :
        warning("Declaration of " & "ma_log_level" &
            " exists but with different size")
    ma_log_level
  else:
    ma_log_level_570425871)
  struct_opaque_pthread_cond_t_570426929 = (when declared(
      struct_opaque_pthread_cond_t):
    when ownSizeof(struct_opaque_pthread_cond_t) !=
        ownSizeof(struct_opaque_pthread_cond_t_570426928):
      static :
        warning("Declaration of " & "struct_opaque_pthread_cond_t" &
            " exists but with different size")
    struct_opaque_pthread_cond_t
  else:
    struct_opaque_pthread_cond_t_570426928)
  enum_ma_resource_manager_data_source_flags_570426711 = (when declared(
      enum_ma_resource_manager_data_source_flags):
    when ownSizeof(enum_ma_resource_manager_data_source_flags) !=
        ownSizeof(enum_ma_resource_manager_data_source_flags_570426710):
      static :
        warning("Declaration of " & "enum_ma_resource_manager_data_source_flags" &
            " exists but with different size")
    enum_ma_resource_manager_data_source_flags
  else:
    enum_ma_resource_manager_data_source_flags_570426710)
  ma_data_source_vtable_570426217 = (when declared(ma_data_source_vtable):
    when ownSizeof(ma_data_source_vtable) != ownSizeof(ma_data_source_vtable_570426216):
      static :
        warning("Declaration of " & "ma_data_source_vtable" &
            " exists but with different size")
    ma_data_source_vtable
  else:
    ma_data_source_vtable_570426216)
  enum_ma_sound_flags_570426881 = (when declared(enum_ma_sound_flags):
    when ownSizeof(enum_ma_sound_flags) != ownSizeof(enum_ma_sound_flags_570426880):
      static :
        warning("Declaration of " & "enum_ma_sound_flags" &
            " exists but with different size")
    enum_ma_sound_flags
  else:
    enum_ma_sound_flags_570426880)
  struct_ma_bpf_570426043 = (when declared(struct_ma_bpf):
    when ownSizeof(struct_ma_bpf) != ownSizeof(struct_ma_bpf_570426042):
      static :
        warning("Declaration of " & "struct_ma_bpf" &
            " exists but with different size")
    struct_ma_bpf
  else:
    struct_ma_bpf_570426042)
  ma_aaudio_performance_mode_570426457 = (when declared(
      ma_aaudio_performance_mode):
    when ownSizeof(ma_aaudio_performance_mode) !=
        ownSizeof(ma_aaudio_performance_mode_570426456):
      static :
        warning("Declaration of " & "ma_aaudio_performance_mode" &
            " exists but with different size")
    ma_aaudio_performance_mode
  else:
    ma_aaudio_performance_mode_570426456)
  struct_ma_pulsewave_config_570426671 = (when declared(
      struct_ma_pulsewave_config):
    when ownSizeof(struct_ma_pulsewave_config) !=
        ownSizeof(struct_ma_pulsewave_config_570426670):
      static :
        warning("Declaration of " & "struct_ma_pulsewave_config" &
            " exists but with different size")
    struct_ma_pulsewave_config
  else:
    struct_ma_pulsewave_config_570426670)
  enum_ma_aaudio_content_type_570426443 = (when declared(
      enum_ma_aaudio_content_type):
    when ownSizeof(enum_ma_aaudio_content_type) !=
        ownSizeof(enum_ma_aaudio_content_type_570426442):
      static :
        warning("Declaration of " & "enum_ma_aaudio_content_type" &
            " exists but with different size")
    enum_ma_aaudio_content_type
  else:
    enum_ma_aaudio_content_type_570426442)
  ma_peak_config_570426061 = (when declared(ma_peak_config):
    when ownSizeof(ma_peak_config) != ownSizeof(ma_peak_config_570426060):
      static :
        warning("Declaration of " & "ma_peak_config" &
            " exists but with different size")
    ma_peak_config
  else:
    ma_peak_config_570426060)
  ma_noise_config_570426685 = (when declared(ma_noise_config):
    when ownSizeof(ma_noise_config) != ownSizeof(ma_noise_config_570426684):
      static :
        warning("Declaration of " & "ma_noise_config" &
            " exists but with different size")
    ma_noise_config
  else:
    ma_noise_config_570426684)
  struct_ma_job_queue_570426319 = (when declared(struct_ma_job_queue):
    when ownSizeof(struct_ma_job_queue) != ownSizeof(struct_ma_job_queue_570426318):
      static :
        warning("Declaration of " & "struct_ma_job_queue" &
            " exists but with different size")
    struct_ma_job_queue
  else:
    struct_ma_job_queue_570426318)
  ma_data_source_node_config_570426787 = (when declared(
      ma_data_source_node_config):
    when ownSizeof(ma_data_source_node_config) !=
        ownSizeof(ma_data_source_node_config_570426786):
      static :
        warning("Declaration of " & "ma_data_source_node_config" &
            " exists but with different size")
    ma_data_source_node_config
  else:
    ma_data_source_node_config_570426786)
  enum_ma_device_op_type_570426531 = (when declared(enum_ma_device_op_type):
    when ownSizeof(enum_ma_device_op_type) != ownSizeof(enum_ma_device_op_type_570426530):
      static :
        warning("Declaration of " & "enum_ma_device_op_type" &
            " exists but with different size")
    enum_ma_device_op_type
  else:
    enum_ma_device_op_type_570426530)
  ma_resource_manager_data_source_flags_570426713 = (when declared(
      ma_resource_manager_data_source_flags):
    when ownSizeof(ma_resource_manager_data_source_flags) !=
        ownSizeof(ma_resource_manager_data_source_flags_570426712):
      static :
        warning("Declaration of " & "ma_resource_manager_data_source_flags" &
            " exists but with different size")
    ma_resource_manager_data_source_flags
  else:
    ma_resource_manager_data_source_flags_570426712)
  ma_sound_570426877 = (when declared(ma_sound):
    when ownSizeof(ma_sound) != ownSizeof(ma_sound_570426876):
      static :
        warning("Declaration of " & "ma_sound" &
            " exists but with different size")
    ma_sound
  else:
    ma_sound_570426876)
  struct_ma_notch_node_config_570426833 = (when declared(
      struct_ma_notch_node_config):
    when ownSizeof(struct_ma_notch_node_config) !=
        ownSizeof(struct_ma_notch_node_config_570426832):
      static :
        warning("Declaration of " & "struct_ma_notch_node_config" &
            " exists but with different size")
    struct_ma_notch_node_config
  else:
    struct_ma_notch_node_config_570426832)
  enum_ma_result_570425880 = (when declared(enum_ma_result):
    when ownSizeof(enum_ma_result) != ownSizeof(enum_ma_result_570425879):
      static :
        warning("Declaration of " & "enum_ma_result" &
            " exists but with different size")
    enum_ma_result
  else:
    enum_ma_result_570425879)
  enum_ma_share_mode_570426563 = (when declared(enum_ma_share_mode):
    when ownSizeof(enum_ma_share_mode) != ownSizeof(enum_ma_share_mode_570426562):
      static :
        warning("Declaration of " & "enum_ma_share_mode" &
            " exists but with different size")
    enum_ma_share_mode
  else:
    enum_ma_share_mode_570426562)
  struct_ma_resource_manager_data_buffer_570426701 = (when declared(
      struct_ma_resource_manager_data_buffer):
    when ownSizeof(struct_ma_resource_manager_data_buffer) !=
        ownSizeof(struct_ma_resource_manager_data_buffer_570426700):
      static :
        warning("Declaration of " & "struct_ma_resource_manager_data_buffer" &
            " exists but with different size")
    struct_ma_resource_manager_data_buffer
  else:
    struct_ma_resource_manager_data_buffer_570426700)
  ma_gainer_config_570426097 = (when declared(ma_gainer_config):
    when ownSizeof(ma_gainer_config) != ownSizeof(ma_gainer_config_570426096):
      static :
        warning("Declaration of " & "ma_gainer_config" &
            " exists but with different size")
    ma_gainer_config
  else:
    ma_gainer_config_570426096)
  ma_notch_config_570426051 = (when declared(ma_notch_config):
    when ownSizeof(ma_notch_config) != ownSizeof(ma_notch_config_570426050):
      static :
        warning("Declaration of " & "ma_notch_config" &
            " exists but with different size")
    ma_notch_config
  else:
    ma_notch_config_570426050)
  ma_lpf_node_570426815 = (when declared(ma_lpf_node):
    when ownSizeof(ma_lpf_node) != ownSizeof(ma_lpf_node_570426814):
      static :
        warning("Declaration of " & "ma_lpf_node" &
            " exists but with different size")
    ma_lpf_node
  else:
    ma_lpf_node_570426814)
  ma_aaudio_input_preset_570426449 = (when declared(ma_aaudio_input_preset):
    when ownSizeof(ma_aaudio_input_preset) != ownSizeof(ma_aaudio_input_preset_570426448):
      static :
        warning("Declaration of " & "ma_aaudio_input_preset" &
            " exists but with different size")
    ma_aaudio_input_preset
  else:
    ma_aaudio_input_preset_570426448)
  ma_device_op_type_570426533 = (when declared(ma_device_op_type):
    when ownSizeof(ma_device_op_type) != ownSizeof(ma_device_op_type_570426532):
      static :
        warning("Declaration of " & "ma_device_op_type" &
            " exists but with different size")
    ma_device_op_type
  else:
    ma_device_op_type_570426532)
  ma_enum_devices_callback_proc_570426583 = (when declared(
      ma_enum_devices_callback_proc):
    when ownSizeof(ma_enum_devices_callback_proc) !=
        ownSizeof(ma_enum_devices_callback_proc_570426582):
      static :
        warning("Declaration of " & "ma_enum_devices_callback_proc" &
            " exists but with different size")
    ma_enum_devices_callback_proc
  else:
    ma_enum_devices_callback_proc_570426582)
  ma_context_config_dsound_570426361 = (when declared(ma_context_config_dsound):
    when ownSizeof(ma_context_config_dsound) !=
        ownSizeof(ma_context_config_dsound_570426360):
      static :
        warning("Declaration of " & "ma_context_config_dsound" &
            " exists but with different size")
    ma_context_config_dsound
  else:
    ma_context_config_dsound_570426360)
  struct_ma_lpf1_570425993 = (when declared(struct_ma_lpf1):
    when ownSizeof(struct_ma_lpf1) != ownSizeof(struct_ma_lpf1_570425992):
      static :
        warning("Declaration of " & "struct_ma_lpf1" &
            " exists but with different size")
    struct_ma_lpf1
  else:
    struct_ma_lpf1_570425992)
  enum_ma_channel_position_570425876 = (when declared(enum_ma_channel_position):
    when ownSizeof(enum_ma_channel_position) !=
        ownSizeof(enum_ma_channel_position_570425875):
      static :
        warning("Declaration of " & "enum_ma_channel_position" &
            " exists but with different size")
    enum_ma_channel_position
  else:
    enum_ma_channel_position_570425875)
  ma_context_config_oss_570426433 = (when declared(ma_context_config_oss):
    when ownSizeof(ma_context_config_oss) != ownSizeof(ma_context_config_oss_570426432):
      static :
        warning("Declaration of " & "ma_context_config_oss" &
            " exists but with different size")
    ma_context_config_oss
  else:
    ma_context_config_oss_570426432)
  ma_opensl_recording_preset_570426473 = (when declared(
      ma_opensl_recording_preset):
    when ownSizeof(ma_opensl_recording_preset) !=
        ownSizeof(ma_opensl_recording_preset_570426472):
      static :
        warning("Declaration of " & "ma_opensl_recording_preset" &
            " exists but with different size")
    ma_opensl_recording_preset
  else:
    ma_opensl_recording_preset_570426472)
  ma_device_config_pulseaudio_570426397 = (when declared(
      ma_device_config_pulseaudio):
    when ownSizeof(ma_device_config_pulseaudio) !=
        ownSizeof(ma_device_config_pulseaudio_570426396):
      static :
        warning("Declaration of " & "ma_device_config_pulseaudio" &
            " exists but with different size")
    ma_device_config_pulseaudio
  else:
    ma_device_config_pulseaudio_570426396)
  ma_stack_570426745 = (when declared(ma_stack):
    when ownSizeof(ma_stack) != ownSizeof(ma_stack_570426744):
      static :
        warning("Declaration of " & "ma_stack" &
            " exists but with different size")
    ma_stack
  else:
    ma_stack_570426744)
  struct_ma_device_config_oss_570426435 = (when declared(
      struct_ma_device_config_oss):
    when ownSizeof(struct_ma_device_config_oss) !=
        ownSizeof(struct_ma_device_config_oss_570426434):
      static :
        warning("Declaration of " & "struct_ma_device_config_oss" &
            " exists but with different size")
    struct_ma_device_config_oss
  else:
    struct_ma_device_config_oss_570426434)
  ma_resampling_backend_vtable_570426175 = (when declared(
      ma_resampling_backend_vtable):
    when ownSizeof(ma_resampling_backend_vtable) !=
        ownSizeof(ma_resampling_backend_vtable_570426174):
      static :
        warning("Declaration of " & "ma_resampling_backend_vtable" &
            " exists but with different size")
    ma_resampling_backend_vtable
  else:
    ma_resampling_backend_vtable_570426174)
  struct_opaque_pthread_t_570426925 = (when declared(struct_opaque_pthread_t):
    when ownSizeof(struct_opaque_pthread_t) !=
        ownSizeof(struct_opaque_pthread_t_570426924):
      static :
        warning("Declaration of " & "struct_opaque_pthread_t" &
            " exists but with different size")
    struct_opaque_pthread_t
  else:
    struct_opaque_pthread_t_570426924)
  struct_ma_atomic_device_status_570426515 = (when declared(
      struct_ma_atomic_device_status):
    when ownSizeof(struct_ma_atomic_device_status) !=
        ownSizeof(struct_ma_atomic_device_status_570426514):
      static :
        warning("Declaration of " & "struct_ma_atomic_device_status" &
            " exists but with different size")
    struct_ma_atomic_device_status
  else:
    struct_ma_atomic_device_status_570426514)
  struct_ma_spatializer_570426155 = (when declared(struct_ma_spatializer):
    when ownSizeof(struct_ma_spatializer) != ownSizeof(struct_ma_spatializer_570426154):
      static :
        warning("Declaration of " & "struct_ma_spatializer" &
            " exists but with different size")
    struct_ma_spatializer
  else:
    struct_ma_spatializer_570426154)
  ma_float_570425846 = (when declared(ma_float):
    when ownSizeof(ma_float) != ownSizeof(ma_float_570425845):
      static :
        warning("Declaration of " & "ma_float" &
            " exists but with different size")
    ma_float
  else:
    ma_float_570425845)
  ma_mutex_570425955 = (when declared(ma_mutex):
    when ownSizeof(ma_mutex) != ownSizeof(ma_mutex_570425954):
      static :
        warning("Declaration of " & "ma_mutex" &
            " exists but with different size")
    ma_mutex
  else:
    ma_mutex_570425954)
  ma_log_callback_proc_570425965 = (when declared(ma_log_callback_proc):
    when ownSizeof(ma_log_callback_proc) != ownSizeof(ma_log_callback_proc_570425964):
      static :
        warning("Declaration of " & "ma_log_callback_proc" &
            " exists but with different size")
    ma_log_callback_proc
  else:
    ma_log_callback_proc_570425964)
  ma_pthread_t_570425856 = (when declared(ma_pthread_t):
    when ownSizeof(ma_pthread_t) != ownSizeof(ma_pthread_t_570425855):
      static :
        warning("Declaration of " & "ma_pthread_t" &
            " exists but with different size")
    ma_pthread_t
  else:
    ma_pthread_t_570425855)
  pthread_cond_t_570425866 = (when declared(pthread_cond_t):
    when ownSizeof(pthread_cond_t) != ownSizeof(pthread_cond_t_570425865):
      static :
        warning("Declaration of " & "pthread_cond_t" &
            " exists but with different size")
    pthread_cond_t
  else:
    pthread_cond_t_570425865)
  ma_handedness_570426141 = (when declared(ma_handedness):
    when ownSizeof(ma_handedness) != ownSizeof(ma_handedness_570426140):
      static :
        warning("Declaration of " & "ma_handedness" &
            " exists but with different size")
    ma_handedness
  else:
    ma_handedness_570426140)
  ma_channel_conversion_path_570426187 = (when declared(
      ma_channel_conversion_path):
    when ownSizeof(ma_channel_conversion_path) !=
        ownSizeof(ma_channel_conversion_path_570426186):
      static :
        warning("Declaration of " & "ma_channel_conversion_path" &
            " exists but with different size")
    ma_channel_conversion_path
  else:
    ma_channel_conversion_path_570426186)
  ma_data_source_config_570426223 = (when declared(ma_data_source_config):
    when ownSizeof(ma_data_source_config) != ownSizeof(ma_data_source_config_570426222):
      static :
        warning("Declaration of " & "ma_data_source_config" &
            " exists but with different size")
    ma_data_source_config
  else:
    ma_data_source_config_570426222)
  ma_standard_sample_rate_570425902 = (when declared(ma_standard_sample_rate):
    when ownSizeof(ma_standard_sample_rate) !=
        ownSizeof(ma_standard_sample_rate_570425901):
      static :
        warning("Declaration of " & "ma_standard_sample_rate" &
            " exists but with different size")
    ma_standard_sample_rate
  else:
    ma_standard_sample_rate_570425901)
  struct_ma_linear_resampler_570426163 = (when declared(
      struct_ma_linear_resampler):
    when ownSizeof(struct_ma_linear_resampler) !=
        ownSizeof(struct_ma_linear_resampler_570426162):
      static :
        warning("Declaration of " & "struct_ma_linear_resampler" &
            " exists but with different size")
    struct_ma_linear_resampler
  else:
    struct_ma_linear_resampler_570426162)
  struct_ma_rb_570426257 = (when declared(struct_ma_rb):
    when ownSizeof(struct_ma_rb) != ownSizeof(struct_ma_rb_570426256):
      static :
        warning("Declaration of " & "struct_ma_rb" &
            " exists but with different size")
    struct_ma_rb
  else:
    struct_ma_rb_570426256)
  struct_ma_encoder_config_570426655 = (when declared(struct_ma_encoder_config):
    when ownSizeof(struct_ma_encoder_config) !=
        ownSizeof(struct_ma_encoder_config_570426654):
      static :
        warning("Declaration of " & "struct_ma_encoder_config" &
            " exists but with different size")
    struct_ma_encoder_config
  else:
    struct_ma_encoder_config_570426654)
  ma_bpf_570426045 = (when declared(ma_bpf):
    when ownSizeof(ma_bpf) != ownSizeof(ma_bpf_570426044):
      static :
        warning("Declaration of " & "ma_bpf" & " exists but with different size")
    ma_bpf
  else:
    ma_bpf_570426044)
  struct_ma_sound_570426879 = (when declared(struct_ma_sound):
    when ownSizeof(struct_ma_sound) != ownSizeof(struct_ma_sound_570426878):
      static :
        warning("Declaration of " & "struct_ma_sound" &
            " exists but with different size")
    struct_ma_sound
  else:
    struct_ma_sound_570426878)
  enum_ma_open_mode_flags_570426589 = (when declared(enum_ma_open_mode_flags):
    when ownSizeof(enum_ma_open_mode_flags) !=
        ownSizeof(enum_ma_open_mode_flags_570426588):
      static :
        warning("Declaration of " & "enum_ma_open_mode_flags" &
            " exists but with different size")
    enum_ma_open_mode_flags
  else:
    enum_ma_open_mode_flags_570426588)
  ma_spatializer_config_570426153 = (when declared(ma_spatializer_config):
    when ownSizeof(ma_spatializer_config) != ownSizeof(ma_spatializer_config_570426152):
      static :
        warning("Declaration of " & "ma_spatializer_config" &
            " exists but with different size")
    ma_spatializer_config
  else:
    ma_spatializer_config_570426152)
  ma_double_570425848 = (when declared(ma_double):
    when ownSizeof(ma_double) != ownSizeof(ma_double_570425847):
      static :
        warning("Declaration of " & "ma_double" &
            " exists but with different size")
    ma_double
  else:
    ma_double_570425847)
  enum_ma_aaudio_input_preset_570426447 = (when declared(
      enum_ma_aaudio_input_preset):
    when ownSizeof(enum_ma_aaudio_input_preset) !=
        ownSizeof(enum_ma_aaudio_input_preset_570426446):
      static :
        warning("Declaration of " & "enum_ma_aaudio_input_preset" &
            " exists but with different size")
    enum_ma_aaudio_input_preset
  else:
    enum_ma_aaudio_input_preset_570426446)
  ma_device_op_params_570426537 = (when declared(ma_device_op_params):
    when ownSizeof(ma_device_op_params) != ownSizeof(ma_device_op_params_570426536):
      static :
        warning("Declaration of " & "ma_device_op_params" &
            " exists but with different size")
    ma_device_op_params
  else:
    ma_device_op_params_570426536)
  struct_ma_splitter_node_570426797 = (when declared(struct_ma_splitter_node):
    when ownSizeof(struct_ma_splitter_node) !=
        ownSizeof(struct_ma_splitter_node_570426796):
      static :
        warning("Declaration of " & "struct_ma_splitter_node" &
            " exists but with different size")
    struct_ma_splitter_node
  else:
    struct_ma_splitter_node_570426796)
  ma_int8_570425824 = (when declared(ma_int8):
    when ownSizeof(ma_int8) != ownSizeof(ma_int8_570425823):
      static :
        warning("Declaration of " & "ma_int8" &
            " exists but with different size")
    ma_int8
  else:
    ma_int8_570425823)
  ma_hpf1_config_570426011 = (when declared(ma_hpf1_config):
    when ownSizeof(ma_hpf1_config) != ownSizeof(ma_hpf1_config_570426010):
      static :
        warning("Declaration of " & "ma_hpf1_config" &
            " exists but with different size")
    ma_hpf1_config
  else:
    ma_hpf1_config_570426010)
  struct_ma_context_config_winmm_570426367 = (when declared(
      struct_ma_context_config_winmm):
    when ownSizeof(struct_ma_context_config_winmm) !=
        ownSizeof(struct_ma_context_config_winmm_570426366):
      static :
        warning("Declaration of " & "struct_ma_context_config_winmm" &
            " exists but with different size")
    struct_ma_context_config_winmm
  else:
    struct_ma_context_config_winmm_570426366)
  ma_atomic_bool32_570425945 = (when declared(ma_atomic_bool32):
    when ownSizeof(ma_atomic_bool32) != ownSizeof(ma_atomic_bool32_570425944):
      static :
        warning("Declaration of " & "ma_atomic_bool32" &
            " exists but with different size")
    ma_atomic_bool32
  else:
    ma_atomic_bool32_570425944)
  ma_context_config_sndio_570426417 = (when declared(ma_context_config_sndio):
    when ownSizeof(ma_context_config_sndio) !=
        ownSizeof(ma_context_config_sndio_570426416):
      static :
        warning("Declaration of " & "ma_context_config_sndio" &
            " exists but with different size")
    ma_context_config_sndio
  else:
    ma_context_config_sndio_570426416)
  struct_ma_peak_node_config_570426841 = (when declared(
      struct_ma_peak_node_config):
    when ownSizeof(struct_ma_peak_node_config) !=
        ownSizeof(struct_ma_peak_node_config_570426840):
      static :
        warning("Declaration of " & "struct_ma_peak_node_config" &
            " exists but with different size")
    struct_ma_peak_node_config
  else:
    struct_ma_peak_node_config_570426840)
  enum_ma_node_state_570426757 = (when declared(enum_ma_node_state):
    when ownSizeof(enum_ma_node_state) != ownSizeof(enum_ma_node_state_570426756):
      static :
        warning("Declaration of " & "enum_ma_node_state" &
            " exists but with different size")
    enum_ma_node_state
  else:
    enum_ma_node_state_570426756)
  struct_ma_device_info_570426575 = (when declared(struct_ma_device_info):
    when ownSizeof(struct_ma_device_info) != ownSizeof(struct_ma_device_info_570426574):
      static :
        warning("Declaration of " & "struct_ma_device_info" &
            " exists but with different size")
    struct_ma_device_info
  else:
    struct_ma_device_info_570426574)
  ma_file_info_570426599 = (when declared(ma_file_info):
    when ownSizeof(ma_file_info) != ownSizeof(ma_file_info_570426598):
      static :
        warning("Declaration of " & "ma_file_info" &
            " exists but with different size")
    ma_file_info
  else:
    ma_file_info_570426598)
  struct_ma_job_570426301 = (when declared(struct_ma_job):
    when ownSizeof(struct_ma_job) != ownSizeof(struct_ma_job_570426300):
      static :
        warning("Declaration of " & "struct_ma_job" &
            " exists but with different size")
    struct_ma_job
  else:
    struct_ma_job_570426300)
  ma_bpf2_config_570426033 = (when declared(ma_bpf2_config):
    when ownSizeof(ma_bpf2_config) != ownSizeof(ma_bpf2_config_570426032):
      static :
        warning("Declaration of " & "ma_bpf2_config" &
            " exists but with different size")
    ma_bpf2_config
  else:
    ma_bpf2_config_570426032)
  ma_data_source_get_next_proc_570426219 = (when declared(
      ma_data_source_get_next_proc):
    when ownSizeof(ma_data_source_get_next_proc) !=
        ownSizeof(ma_data_source_get_next_proc_570426218):
      static :
        warning("Declaration of " & "ma_data_source_get_next_proc" &
            " exists but with different size")
    ma_data_source_get_next_proc
  else:
    ma_data_source_get_next_proc_570426218)
  struct_ma_splitter_node_config_570426793 = (when declared(
      struct_ma_splitter_node_config):
    when ownSizeof(struct_ma_splitter_node_config) !=
        ownSizeof(struct_ma_splitter_node_config_570426792):
      static :
        warning("Declaration of " & "struct_ma_splitter_node_config" &
            " exists but with different size")
    struct_ma_splitter_node_config
  else:
    struct_ma_splitter_node_config_570426792)
  ma_uintptr_570425840 = (when declared(ma_uintptr):
    when ownSizeof(ma_uintptr) != ownSizeof(ma_uintptr_570425839):
      static :
        warning("Declaration of " & "ma_uintptr" &
            " exists but with different size")
    ma_uintptr
  else:
    ma_uintptr_570425839)
  ma_seek_proc_570426611 = (when declared(ma_seek_proc):
    when ownSizeof(ma_seek_proc) != ownSizeof(ma_seek_proc_570426610):
      static :
        warning("Declaration of " & "ma_seek_proc" &
            " exists but with different size")
    ma_seek_proc
  else:
    ma_seek_proc_570426610)
  ma_paged_audio_buffer_data_570426247 = (when declared(
      ma_paged_audio_buffer_data):
    when ownSizeof(ma_paged_audio_buffer_data) !=
        ownSizeof(ma_paged_audio_buffer_data_570426246):
      static :
        warning("Declaration of " & "ma_paged_audio_buffer_data" &
            " exists but with different size")
    ma_paged_audio_buffer_data
  else:
    ma_paged_audio_buffer_data_570426246)
  struct_ma_context_config_sndio_570426415 = (when declared(
      struct_ma_context_config_sndio):
    when ownSizeof(struct_ma_context_config_sndio) !=
        ownSizeof(struct_ma_context_config_sndio_570426414):
      static :
        warning("Declaration of " & "struct_ma_context_config_sndio" &
            " exists but with different size")
    struct_ma_context_config_sndio
  else:
    struct_ma_context_config_sndio_570426414)
  struct_ma_noise_570426687 = (when declared(struct_ma_noise):
    when ownSizeof(struct_ma_noise) != ownSizeof(struct_ma_noise_570426686):
      static :
        warning("Declaration of " & "struct_ma_noise" &
            " exists but with different size")
    struct_ma_noise
  else:
    struct_ma_noise_570426686)
  struct_ma_notch2_570426053 = (when declared(struct_ma_notch2):
    when ownSizeof(struct_ma_notch2) != ownSizeof(struct_ma_notch2_570426052):
      static :
        warning("Declaration of " & "struct_ma_notch2" &
            " exists but with different size")
    struct_ma_notch2
  else:
    struct_ma_notch2_570426052)
  enum_ma_opensl_stream_type_570426467 = (when declared(
      enum_ma_opensl_stream_type):
    when ownSizeof(enum_ma_opensl_stream_type) !=
        ownSizeof(enum_ma_opensl_stream_type_570426466):
      static :
        warning("Declaration of " & "enum_ma_opensl_stream_type" &
            " exists but with different size")
    enum_ma_opensl_stream_type
  else:
    enum_ma_opensl_stream_type_570426466)
  union_ma_biquad_coefficient_570425975 = (when declared(
      union_ma_biquad_coefficient):
    when ownSizeof(union_ma_biquad_coefficient) !=
        ownSizeof(union_ma_biquad_coefficient_570425974):
      static :
        warning("Declaration of " & "union_ma_biquad_coefficient" &
            " exists but with different size")
    union_ma_biquad_coefficient
  else:
    union_ma_biquad_coefficient_570425974)
  ma_sound_notifications_570426899 = (when declared(ma_sound_notifications):
    when ownSizeof(ma_sound_notifications) != ownSizeof(ma_sound_notifications_570426898):
      static :
        warning("Declaration of " & "ma_sound_notifications" &
            " exists but with different size")
    ma_sound_notifications
  else:
    ma_sound_notifications_570426898)
  ma_data_source_node_570426791 = (when declared(ma_data_source_node):
    when ownSizeof(ma_data_source_node) != ownSizeof(ma_data_source_node_570426790):
      static :
        warning("Declaration of " & "ma_data_source_node" &
            " exists but with different size")
    ma_data_source_node
  else:
    ma_data_source_node_570426790)
  ma_notch_node_config_570426835 = (when declared(ma_notch_node_config):
    when ownSizeof(ma_notch_node_config) != ownSizeof(ma_notch_node_config_570426834):
      static :
        warning("Declaration of " & "ma_notch_node_config" &
            " exists but with different size")
    ma_notch_node_config
  else:
    ma_notch_node_config_570426834)
  struct_ma_spatializer_config_570426151 = (when declared(
      struct_ma_spatializer_config):
    when ownSizeof(struct_ma_spatializer_config) !=
        ownSizeof(struct_ma_spatializer_config_570426150):
      static :
        warning("Declaration of " & "struct_ma_spatializer_config" &
            " exists but with different size")
    struct_ma_spatializer_config
  else:
    struct_ma_spatializer_config_570426150)
  ma_context_config_webaudio_570426489 = (when declared(
      ma_context_config_webaudio):
    when ownSizeof(ma_context_config_webaudio) !=
        ownSizeof(ma_context_config_webaudio_570426488):
      static :
        warning("Declaration of " & "ma_context_config_webaudio" &
            " exists but with different size")
    ma_context_config_webaudio
  else:
    ma_context_config_webaudio_570426488)
  struct_ma_channel_converter_config_570426193 = (when declared(
      struct_ma_channel_converter_config):
    when ownSizeof(struct_ma_channel_converter_config) !=
        ownSizeof(struct_ma_channel_converter_config_570426192):
      static :
        warning("Declaration of " & "struct_ma_channel_converter_config" &
            " exists but with different size")
    struct_ma_channel_converter_config
  else:
    struct_ma_channel_converter_config_570426192)
  ma_sound_config_570426903 = (when declared(ma_sound_config):
    when ownSizeof(ma_sound_config) != ownSizeof(ma_sound_config_570426902):
      static :
        warning("Declaration of " & "ma_sound_config" &
            " exists but with different size")
    ma_sound_config
  else:
    ma_sound_config_570426902)
  ma_wasapi_usage_570426349 = (when declared(ma_wasapi_usage):
    when ownSizeof(ma_wasapi_usage) != ownSizeof(ma_wasapi_usage_570426348):
      static :
        warning("Declaration of " & "ma_wasapi_usage" &
            " exists but with different size")
    ma_wasapi_usage
  else:
    ma_wasapi_usage_570426348)
  ma_biquad_570425985 = (when declared(ma_biquad):
    when ownSizeof(ma_biquad) != ownSizeof(ma_biquad_570425984):
      static :
        warning("Declaration of " & "ma_biquad" &
            " exists but with different size")
    ma_biquad
  else:
    ma_biquad_570425984)
  struct_ma_hpf_node_config_570426817 = (when declared(struct_ma_hpf_node_config):
    when ownSizeof(struct_ma_hpf_node_config) !=
        ownSizeof(struct_ma_hpf_node_config_570426816):
      static :
        warning("Declaration of " & "struct_ma_hpf_node_config" &
            " exists but with different size")
    struct_ma_hpf_node_config
  else:
    struct_ma_hpf_node_config_570426816)
  struct_ma_peak_node_570426845 = (when declared(struct_ma_peak_node):
    when ownSizeof(struct_ma_peak_node) != ownSizeof(struct_ma_peak_node_570426844):
      static :
        warning("Declaration of " & "struct_ma_peak_node" &
            " exists but with different size")
    struct_ma_peak_node
  else:
    struct_ma_peak_node_570426844)
  struct_ma_resource_manager_data_buffer_node_570426697 = (when declared(
      struct_ma_resource_manager_data_buffer_node):
    when ownSizeof(struct_ma_resource_manager_data_buffer_node) !=
        ownSizeof(struct_ma_resource_manager_data_buffer_node_570426696):
      static :
        warning("Declaration of " &
            "struct_ma_resource_manager_data_buffer_node" &
            " exists but with different size")
    struct_ma_resource_manager_data_buffer_node
  else:
    struct_ma_resource_manager_data_buffer_node_570426696)
  struct_ma_node_input_bus_570426775 = (when declared(struct_ma_node_input_bus):
    when ownSizeof(struct_ma_node_input_bus) !=
        ownSizeof(struct_ma_node_input_bus_570426774):
      static :
        warning("Declaration of " & "struct_ma_node_input_bus" &
            " exists but with different size")
    struct_ma_node_input_bus
  else:
    struct_ma_node_input_bus_570426774)
  ma_resampler_570426183 = (when declared(ma_resampler):
    when ownSizeof(ma_resampler) != ownSizeof(ma_resampler_570426182):
      static :
        warning("Declaration of " & "ma_resampler" &
            " exists but with different size")
    ma_resampler
  else:
    ma_resampler_570426182)
  ma_paged_audio_buffer_config_570426251 = (when declared(
      ma_paged_audio_buffer_config):
    when ownSizeof(ma_paged_audio_buffer_config) !=
        ownSizeof(ma_paged_audio_buffer_config_570426250):
      static :
        warning("Declaration of " & "ma_paged_audio_buffer_config" &
            " exists but with different size")
    ma_paged_audio_buffer_config
  else:
    ma_paged_audio_buffer_config_570426250)
  ma_device_config_aaudio_570426465 = (when declared(ma_device_config_aaudio):
    when ownSizeof(ma_device_config_aaudio) !=
        ownSizeof(ma_device_config_aaudio_570426464):
      static :
        warning("Declaration of " & "ma_device_config_aaudio" &
            " exists but with different size")
    ma_device_config_aaudio
  else:
    ma_device_config_aaudio_570426464)
  ma_data_source_base_570426227 = (when declared(ma_data_source_base):
    when ownSizeof(ma_data_source_base) != ownSizeof(ma_data_source_base_570426226):
      static :
        warning("Declaration of " & "ma_data_source_base" &
            " exists but with different size")
    ma_data_source_base
  else:
    ma_data_source_base_570426226)
  ma_job_type_570426307 = (when declared(ma_job_type):
    when ownSizeof(ma_job_type) != ownSizeof(ma_job_type_570426306):
      static :
        warning("Declaration of " & "ma_job_type" &
            " exists but with different size")
    ma_job_type
  else:
    ma_job_type_570426306)
  ma_slot_allocator_group_570426293 = (when declared(ma_slot_allocator_group):
    when ownSizeof(ma_slot_allocator_group) !=
        ownSizeof(ma_slot_allocator_group_570426292):
      static :
        warning("Declaration of " & "ma_slot_allocator_group" &
            " exists but with different size")
    ma_slot_allocator_group
  else:
    ma_slot_allocator_group_570426292)
  struct_ma_resource_manager_config_570426739 = (when declared(
      struct_ma_resource_manager_config):
    when ownSizeof(struct_ma_resource_manager_config) !=
        ownSizeof(struct_ma_resource_manager_config_570426738):
      static :
        warning("Declaration of " & "struct_ma_resource_manager_config" &
            " exists but with different size")
    struct_ma_resource_manager_config
  else:
    struct_ma_resource_manager_config_570426738)
  struct_ma_node_graph_570426749 = (when declared(struct_ma_node_graph):
    when ownSizeof(struct_ma_node_graph) != ownSizeof(struct_ma_node_graph_570426748):
      static :
        warning("Declaration of " & "struct_ma_node_graph" &
            " exists but with different size")
    struct_ma_node_graph
  else:
    struct_ma_node_graph_570426748)
  enum_ma_job_queue_flags_570426311 = (when declared(enum_ma_job_queue_flags):
    when ownSizeof(enum_ma_job_queue_flags) !=
        ownSizeof(enum_ma_job_queue_flags_570426310):
      static :
        warning("Declaration of " & "enum_ma_job_queue_flags" &
            " exists but with different size")
    enum_ma_job_queue_flags
  else:
    enum_ma_job_queue_flags_570426310)
  struct_ma_peak2_570426063 = (when declared(struct_ma_peak2):
    when ownSizeof(struct_ma_peak2) != ownSizeof(struct_ma_peak2_570426062):
      static :
        warning("Declaration of " & "struct_ma_peak2" &
            " exists but with different size")
    struct_ma_peak2
  else:
    struct_ma_peak2_570426062)
  ma_share_mode_570426565 = (when declared(ma_share_mode):
    when ownSizeof(ma_share_mode) != ownSizeof(ma_share_mode_570426564):
      static :
        warning("Declaration of " & "ma_share_mode" &
            " exists but with different size")
    ma_share_mode
  else:
    ma_share_mode_570426564)
  ma_ios_session_category_570426377 = (when declared(ma_ios_session_category):
    when ownSizeof(ma_ios_session_category) !=
        ownSizeof(ma_ios_session_category_570426376):
      static :
        warning("Declaration of " & "ma_ios_session_category" &
            " exists but with different size")
    ma_ios_session_category
  else:
    ma_ios_session_category_570426376)
  ma_loshelf_config_570426071 = (when declared(ma_loshelf_config):
    when ownSizeof(ma_loshelf_config) != ownSizeof(ma_loshelf_config_570426070):
      static :
        warning("Declaration of " & "ma_loshelf_config" &
            " exists but with different size")
    ma_loshelf_config
  else:
    ma_loshelf_config_570426070)
  struct_ma_duplex_rb_570426265 = (when declared(struct_ma_duplex_rb):
    when ownSizeof(struct_ma_duplex_rb) != ownSizeof(struct_ma_duplex_rb_570426264):
      static :
        warning("Declaration of " & "struct_ma_duplex_rb" &
            " exists but with different size")
    struct_ma_duplex_rb
  else:
    struct_ma_duplex_rb_570426264)
  struct_ma_semaphore_570425961 = (when declared(struct_ma_semaphore):
    when ownSizeof(struct_ma_semaphore) != ownSizeof(struct_ma_semaphore_570425960):
      static :
        warning("Declaration of " & "struct_ma_semaphore" &
            " exists but with different size")
    struct_ma_semaphore
  else:
    struct_ma_semaphore_570425960)
  ma_node_graph_570426747 = (when declared(ma_node_graph):
    when ownSizeof(ma_node_graph) != ownSizeof(ma_node_graph_570426746):
      static :
        warning("Declaration of " & "ma_node_graph" &
            " exists but with different size")
    ma_node_graph
  else:
    ma_node_graph_570426746)
  struct_ma_bpf_node_config_570426825 = (when declared(struct_ma_bpf_node_config):
    when ownSizeof(struct_ma_bpf_node_config) !=
        ownSizeof(struct_ma_bpf_node_config_570426824):
      static :
        warning("Declaration of " & "struct_ma_bpf_node_config" &
            " exists but with different size")
    struct_ma_bpf_node_config
  else:
    struct_ma_bpf_node_config_570426824)
  ma_job_queue_flags_570426313 = (when declared(ma_job_queue_flags):
    when ownSizeof(ma_job_queue_flags) != ownSizeof(ma_job_queue_flags_570426312):
      static :
        warning("Declaration of " & "ma_job_queue_flags" &
            " exists but with different size")
    ma_job_queue_flags
  else:
    ma_job_queue_flags_570426312)
  struct_ma_resampling_backend_vtable_570426173 = (when declared(
      struct_ma_resampling_backend_vtable):
    when ownSizeof(struct_ma_resampling_backend_vtable) !=
        ownSizeof(struct_ma_resampling_backend_vtable_570426172):
      static :
        warning("Declaration of " & "struct_ma_resampling_backend_vtable" &
            " exists but with different size")
    struct_ma_resampling_backend_vtable
  else:
    struct_ma_resampling_backend_vtable_570426172)
  ma_resource_manager_data_supply_570426737 = (when declared(
      ma_resource_manager_data_supply):
    when ownSizeof(ma_resource_manager_data_supply) !=
        ownSizeof(ma_resource_manager_data_supply_570426736):
      static :
        warning("Declaration of " & "ma_resource_manager_data_supply" &
            " exists but with different size")
    ma_resource_manager_data_supply
  else:
    ma_resource_manager_data_supply_570426736)
  struct_ma_gainer_config_570426095 = (when declared(struct_ma_gainer_config):
    when ownSizeof(struct_ma_gainer_config) !=
        ownSizeof(struct_ma_gainer_config_570426094):
      static :
        warning("Declaration of " & "struct_ma_gainer_config" &
            " exists but with different size")
    struct_ma_gainer_config
  else:
    struct_ma_gainer_config_570426094)
  struct_ma_context_config_null_570426495 = (when declared(
      struct_ma_context_config_null):
    when ownSizeof(struct_ma_context_config_null) !=
        ownSizeof(struct_ma_context_config_null_570426494):
      static :
        warning("Declaration of " & "struct_ma_context_config_null" &
            " exists but with different size")
    struct_ma_context_config_null
  else:
    struct_ma_context_config_null_570426494)
  ma_biquad_coefficient_570425977 = (when declared(ma_biquad_coefficient):
    when ownSizeof(ma_biquad_coefficient) != ownSizeof(ma_biquad_coefficient_570425976):
      static :
        warning("Declaration of " & "ma_biquad_coefficient" &
            " exists but with different size")
    ma_biquad_coefficient
  else:
    ma_biquad_coefficient_570425976)
  enum_ma_device_notification_type_570426547 = (when declared(
      enum_ma_device_notification_type):
    when ownSizeof(enum_ma_device_notification_type) !=
        ownSizeof(enum_ma_device_notification_type_570426546):
      static :
        warning("Declaration of " & "enum_ma_device_notification_type" &
            " exists but with different size")
    enum_ma_device_notification_type
  else:
    enum_ma_device_notification_type_570426546)
  ma_async_notification_callbacks_570426277 = (when declared(
      ma_async_notification_callbacks):
    when ownSizeof(ma_async_notification_callbacks) !=
        ownSizeof(ma_async_notification_callbacks_570426276):
      static :
        warning("Declaration of " & "ma_async_notification_callbacks" &
            " exists but with different size")
    ma_async_notification_callbacks
  else:
    ma_async_notification_callbacks_570426276)
  ma_device_570426331 = (when declared(ma_device):
    when ownSizeof(ma_device) != ownSizeof(ma_device_570426330):
      static :
        warning("Declaration of " & "ma_device" &
            " exists but with different size")
    ma_device
  else:
    ma_device_570426330)
  ma_engine_node_type_570426887 = (when declared(ma_engine_node_type):
    when ownSizeof(ma_engine_node_type) != ownSizeof(ma_engine_node_type_570426886):
      static :
        warning("Declaration of " & "ma_engine_node_type" &
            " exists but with different size")
    ma_engine_node_type
  else:
    ma_engine_node_type_570426886)
  struct_ma_context_config_coreaudio_570426383 = (when declared(
      struct_ma_context_config_coreaudio):
    when ownSizeof(struct_ma_context_config_coreaudio) !=
        ownSizeof(struct_ma_context_config_coreaudio_570426382):
      static :
        warning("Declaration of " & "struct_ma_context_config_coreaudio" &
            " exists but with different size")
    struct_ma_context_config_coreaudio
  else:
    struct_ma_context_config_coreaudio_570426382)
  enum_ma_wasapi_usage_570426347 = (when declared(enum_ma_wasapi_usage):
    when ownSizeof(enum_ma_wasapi_usage) != ownSizeof(enum_ma_wasapi_usage_570426346):
      static :
        warning("Declaration of " & "enum_ma_wasapi_usage" &
            " exists but with different size")
    enum_ma_wasapi_usage
  else:
    enum_ma_wasapi_usage_570426346)
  struct_ma_bpf2_config_570426031 = (when declared(struct_ma_bpf2_config):
    when ownSizeof(struct_ma_bpf2_config) != ownSizeof(struct_ma_bpf2_config_570426030):
      static :
        warning("Declaration of " & "struct_ma_bpf2_config" &
            " exists but with different size")
    struct_ma_bpf2_config
  else:
    struct_ma_bpf2_config_570426030)
  ma_device_config_alsa_570426405 = (when declared(ma_device_config_alsa):
    when ownSizeof(ma_device_config_alsa) != ownSizeof(ma_device_config_alsa_570426404):
      static :
        warning("Declaration of " & "ma_device_config_alsa" &
            " exists but with different size")
    ma_device_config_alsa
  else:
    ma_device_config_alsa_570426404)
  struct_ma_decoding_backend_config_570426623 = (when declared(
      struct_ma_decoding_backend_config):
    when ownSizeof(struct_ma_decoding_backend_config) !=
        ownSizeof(struct_ma_decoding_backend_config_570426622):
      static :
        warning("Declaration of " & "struct_ma_decoding_backend_config" &
            " exists but with different size")
    struct_ma_decoding_backend_config
  else:
    struct_ma_decoding_backend_config_570426622)
  enum_ma_ios_session_category_570426375 = (when declared(
      enum_ma_ios_session_category):
    when ownSizeof(enum_ma_ios_session_category) !=
        ownSizeof(enum_ma_ios_session_category_570426374):
      static :
        warning("Declaration of " & "enum_ma_ios_session_category" &
            " exists but with different size")
    enum_ma_ios_session_category
  else:
    enum_ma_ios_session_category_570426374)
  struct_ma_atomic_uint64_570425935 = (when declared(struct_ma_atomic_uint64):
    when ownSizeof(struct_ma_atomic_uint64) !=
        ownSizeof(struct_ma_atomic_uint64_570425934):
      static :
        warning("Declaration of " & "struct_ma_atomic_uint64" &
            " exists but with different size")
    struct_ma_atomic_uint64
  else:
    struct_ma_atomic_uint64_570425934)
  struct_ma_device_config_jack_570426411 = (when declared(
      struct_ma_device_config_jack):
    when ownSizeof(struct_ma_device_config_jack) !=
        ownSizeof(struct_ma_device_config_jack_570426410):
      static :
        warning("Declaration of " & "struct_ma_device_config_jack" &
            " exists but with different size")
    struct_ma_device_config_jack
  else:
    struct_ma_device_config_jack_570426410)
  struct_ma_audio_buffer_570426237 = (when declared(struct_ma_audio_buffer):
    when ownSizeof(struct_ma_audio_buffer) != ownSizeof(struct_ma_audio_buffer_570426236):
      static :
        warning("Declaration of " & "struct_ma_audio_buffer" &
            " exists but with different size")
    struct_ma_audio_buffer
  else:
    struct_ma_audio_buffer_570426236)
  struct_ma_vfs_callbacks_570426601 = (when declared(struct_ma_vfs_callbacks):
    when ownSizeof(struct_ma_vfs_callbacks) !=
        ownSizeof(struct_ma_vfs_callbacks_570426600):
      static :
        warning("Declaration of " & "struct_ma_vfs_callbacks" &
            " exists but with different size")
    struct_ma_vfs_callbacks
  else:
    struct_ma_vfs_callbacks_570426600)
  struct_ma_paged_audio_buffer_data_570426245 = (when declared(
      struct_ma_paged_audio_buffer_data):
    when ownSizeof(struct_ma_paged_audio_buffer_data) !=
        ownSizeof(struct_ma_paged_audio_buffer_data_570426244):
      static :
        warning("Declaration of " & "struct_ma_paged_audio_buffer_data" &
            " exists but with different size")
    struct_ma_paged_audio_buffer_data
  else:
    struct_ma_paged_audio_buffer_data_570426244)
  struct_ma_device_backend_config_570426503 = (when declared(
      struct_ma_device_backend_config):
    when ownSizeof(struct_ma_device_backend_config) !=
        ownSizeof(struct_ma_device_backend_config_570426502):
      static :
        warning("Declaration of " & "struct_ma_device_backend_config" &
            " exists but with different size")
    struct_ma_device_backend_config
  else:
    struct_ma_device_backend_config_570426502)
  ma_handle_570425850 = (when declared(ma_handle):
    when ownSizeof(ma_handle) != ownSizeof(ma_handle_570425849):
      static :
        warning("Declaration of " & "ma_handle" &
            " exists but with different size")
    ma_handle
  else:
    ma_handle_570425849)
  enum_ma_resource_manager_flags_570426723 = (when declared(
      enum_ma_resource_manager_flags):
    when ownSizeof(enum_ma_resource_manager_flags) !=
        ownSizeof(enum_ma_resource_manager_flags_570426722):
      static :
        warning("Declaration of " & "enum_ma_resource_manager_flags" &
            " exists but with different size")
    enum_ma_resource_manager_flags
  else:
    enum_ma_resource_manager_flags_570426722)
  ma_device_config_winmm_570426373 = (when declared(ma_device_config_winmm):
    when ownSizeof(ma_device_config_winmm) != ownSizeof(ma_device_config_winmm_570426372):
      static :
        warning("Declaration of " & "ma_device_config_winmm" &
            " exists but with different size")
    ma_device_config_winmm
  else:
    ma_device_config_winmm_570426372)
  struct_ma_waveform_config_570426663 = (when declared(struct_ma_waveform_config):
    when ownSizeof(struct_ma_waveform_config) !=
        ownSizeof(struct_ma_waveform_config_570426662):
      static :
        warning("Declaration of " & "struct_ma_waveform_config" &
            " exists but with different size")
    struct_ma_waveform_config
  else:
    struct_ma_waveform_config_570426662)
  ma_format_570425898 = (when declared(ma_format):
    when ownSizeof(ma_format) != ownSizeof(ma_format_570425897):
      static :
        warning("Declaration of " & "ma_format" &
            " exists but with different size")
    ma_format
  else:
    ma_format_570425897)
  ma_decoding_backend_vtable_570426629 = (when declared(
      ma_decoding_backend_vtable):
    when ownSizeof(ma_decoding_backend_vtable) !=
        ownSizeof(ma_decoding_backend_vtable_570426628):
      static :
        warning("Declaration of " & "ma_decoding_backend_vtable" &
            " exists but with different size")
    ma_decoding_backend_vtable
  else:
    ma_decoding_backend_vtable_570426628)
  ma_resource_manager_data_stream_570426703 = (when declared(
      ma_resource_manager_data_stream):
    when ownSizeof(ma_resource_manager_data_stream) !=
        ownSizeof(ma_resource_manager_data_stream_570426702):
      static :
        warning("Declaration of " & "ma_resource_manager_data_stream" &
            " exists but with different size")
    ma_resource_manager_data_stream
  else:
    ma_resource_manager_data_stream_570426702)
  struct_ma_context_config_dsound_570426359 = (when declared(
      struct_ma_context_config_dsound):
    when ownSizeof(struct_ma_context_config_dsound) !=
        ownSizeof(struct_ma_context_config_dsound_570426358):
      static :
        warning("Declaration of " & "struct_ma_context_config_dsound" &
            " exists but with different size")
    struct_ma_context_config_dsound
  else:
    struct_ma_context_config_dsound_570426358)
  ma_channel_mix_mode_570425913 = (when declared(ma_channel_mix_mode):
    when ownSizeof(ma_channel_mix_mode) != ownSizeof(ma_channel_mix_mode_570425912):
      static :
        warning("Declaration of " & "ma_channel_mix_mode" &
            " exists but with different size")
    ma_channel_mix_mode
  else:
    ma_channel_mix_mode_570425912)
  struct_ma_peak2_config_570426057 = (when declared(struct_ma_peak2_config):
    when ownSizeof(struct_ma_peak2_config) != ownSizeof(struct_ma_peak2_config_570426056):
      static :
        warning("Declaration of " & "struct_ma_peak2_config" &
            " exists but with different size")
    struct_ma_peak2_config
  else:
    struct_ma_peak2_config_570426056)
  struct_ma_panner_570426111 = (when declared(struct_ma_panner):
    when ownSizeof(struct_ma_panner) != ownSizeof(struct_ma_panner_570426110):
      static :
        warning("Declaration of " & "struct_ma_panner" &
            " exists but with different size")
    struct_ma_panner
  else:
    struct_ma_panner_570426110)
  enum_ma_data_converter_execution_path_570426205 = (when declared(
      enum_ma_data_converter_execution_path):
    when ownSizeof(enum_ma_data_converter_execution_path) !=
        ownSizeof(enum_ma_data_converter_execution_path_570426204):
      static :
        warning("Declaration of " & "enum_ma_data_converter_execution_path" &
            " exists but with different size")
    enum_ma_data_converter_execution_path
  else:
    enum_ma_data_converter_execution_path_570426204)
  struct_ma_context_config_webaudio_570426487 = (when declared(
      struct_ma_context_config_webaudio):
    when ownSizeof(struct_ma_context_config_webaudio) !=
        ownSizeof(struct_ma_context_config_webaudio_570426486):
      static :
        warning("Declaration of " & "struct_ma_context_config_webaudio" &
            " exists but with different size")
    struct_ma_context_config_webaudio
  else:
    struct_ma_context_config_webaudio_570426486)
  struct_ma_loshelf_node_config_570426849 = (when declared(
      struct_ma_loshelf_node_config):
    when ownSizeof(struct_ma_loshelf_node_config) !=
        ownSizeof(struct_ma_loshelf_node_config_570426848):
      static :
        warning("Declaration of " & "struct_ma_loshelf_node_config" &
            " exists but with different size")
    struct_ma_loshelf_node_config
  else:
    struct_ma_loshelf_node_config_570426848)
  enum_ma_stream_layout_570425888 = (when declared(enum_ma_stream_layout):
    when ownSizeof(enum_ma_stream_layout) != ownSizeof(enum_ma_stream_layout_570425887):
      static :
        warning("Declaration of " & "enum_ma_stream_layout" &
            " exists but with different size")
    enum_ma_stream_layout
  else:
    enum_ma_stream_layout_570425887)
  ma_device_config_oss_570426437 = (when declared(ma_device_config_oss):
    when ownSizeof(ma_device_config_oss) != ownSizeof(ma_device_config_oss_570426436):
      static :
        warning("Declaration of " & "ma_device_config_oss" &
            " exists but with different size")
    ma_device_config_oss
  else:
    ma_device_config_oss_570426436)
  ma_encoder_init_proc_570426649 = (when declared(ma_encoder_init_proc):
    when ownSizeof(ma_encoder_init_proc) != ownSizeof(ma_encoder_init_proc_570426648):
      static :
        warning("Declaration of " & "ma_encoder_init_proc" &
            " exists but with different size")
    ma_encoder_init_proc
  else:
    ma_encoder_init_proc_570426648)
  enum_ma_waveform_type_570426659 = (when declared(enum_ma_waveform_type):
    when ownSizeof(enum_ma_waveform_type) != ownSizeof(enum_ma_waveform_type_570426658):
      static :
        warning("Declaration of " & "enum_ma_waveform_type" &
            " exists but with different size")
    enum_ma_waveform_type
  else:
    enum_ma_waveform_type_570426658)
  struct_ma_device_config_audio4_570426427 = (when declared(
      struct_ma_device_config_audio4):
    when ownSizeof(struct_ma_device_config_audio4) !=
        ownSizeof(struct_ma_device_config_audio4_570426426):
      static :
        warning("Declaration of " & "struct_ma_device_config_audio4" &
            " exists but with different size")
    struct_ma_device_config_audio4
  else:
    struct_ma_device_config_audio4_570426426)
  ma_int64_570425836 = (when declared(ma_int64):
    when ownSizeof(ma_int64) != ownSizeof(ma_int64_570425835):
      static :
        warning("Declaration of " & "ma_int64" &
            " exists but with different size")
    ma_int64
  else:
    ma_int64_570425835)
  struct_ma_resource_manager_data_source_570426709 = (when declared(
      struct_ma_resource_manager_data_source):
    when ownSizeof(struct_ma_resource_manager_data_source) !=
        ownSizeof(struct_ma_resource_manager_data_source_570426708):
      static :
        warning("Declaration of " & "struct_ma_resource_manager_data_source" &
            " exists but with different size")
    struct_ma_resource_manager_data_source
  else:
    struct_ma_resource_manager_data_source_570426708)
  ma_resource_manager_data_supply_type_570426733 = (when declared(
      ma_resource_manager_data_supply_type):
    when ownSizeof(ma_resource_manager_data_supply_type) !=
        ownSizeof(ma_resource_manager_data_supply_type_570426732):
      static :
        warning("Declaration of " & "ma_resource_manager_data_supply_type" &
            " exists but with different size")
    ma_resource_manager_data_supply_type
  else:
    ma_resource_manager_data_supply_type_570426732)
  ma_node_input_bus_570426773 = (when declared(ma_node_input_bus):
    when ownSizeof(ma_node_input_bus) != ownSizeof(ma_node_input_bus_570426772):
      static :
        warning("Declaration of " & "ma_node_input_bus" &
            " exists but with different size")
    ma_node_input_bus
  else:
    ma_node_input_bus_570426772)
  ma_async_notification_poll_570426281 = (when declared(
      ma_async_notification_poll):
    when ownSizeof(ma_async_notification_poll) !=
        ownSizeof(ma_async_notification_poll_570426280):
      static :
        warning("Declaration of " & "ma_async_notification_poll" &
            " exists but with different size")
    ma_async_notification_poll
  else:
    ma_async_notification_poll_570426280)
  struct_ma_device_config_570426337 = (when declared(struct_ma_device_config):
    when ownSizeof(struct_ma_device_config) !=
        ownSizeof(struct_ma_device_config_570426336):
      static :
        warning("Declaration of " & "struct_ma_device_config" &
            " exists but with different size")
    struct_ma_device_config
  else:
    struct_ma_device_config_570426336)
  struct_ma_lpf_node_570426813 = (when declared(struct_ma_lpf_node):
    when ownSizeof(struct_ma_lpf_node) != ownSizeof(struct_ma_lpf_node_570426812):
      static :
        warning("Declaration of " & "struct_ma_lpf_node" &
            " exists but with different size")
    struct_ma_lpf_node
  else:
    struct_ma_lpf_node_570426812)
  enum_ma_handedness_570426139 = (when declared(enum_ma_handedness):
    when ownSizeof(enum_ma_handedness) != ownSizeof(enum_ma_handedness_570426138):
      static :
        warning("Declaration of " & "enum_ma_handedness" &
            " exists but with different size")
    enum_ma_handedness
  else:
    enum_ma_handedness_570426138)
  struct_ma_bpf_node_570426829 = (when declared(struct_ma_bpf_node):
    when ownSizeof(struct_ma_bpf_node) != ownSizeof(struct_ma_bpf_node_570426828):
      static :
        warning("Declaration of " & "struct_ma_bpf_node" &
            " exists but with different size")
    struct_ma_bpf_node
  else:
    struct_ma_bpf_node_570426828)
  struct_ma_channel_converter_570426197 = (when declared(
      struct_ma_channel_converter):
    when ownSizeof(struct_ma_channel_converter) !=
        ownSizeof(struct_ma_channel_converter_570426196):
      static :
        warning("Declaration of " & "struct_ma_channel_converter" &
            " exists but with different size")
    struct_ma_channel_converter
  else:
    struct_ma_channel_converter_570426196)
  ma_dither_mode_570425894 = (when declared(ma_dither_mode):
    when ownSizeof(ma_dither_mode) != ownSizeof(ma_dither_mode_570425893):
      static :
        warning("Declaration of " & "ma_dither_mode" &
            " exists but with different size")
    ma_dither_mode
  else:
    ma_dither_mode_570425893)
  ma_data_converter_execution_path_570426207 = (when declared(
      ma_data_converter_execution_path):
    when ownSizeof(ma_data_converter_execution_path) !=
        ownSizeof(ma_data_converter_execution_path_570426206):
      static :
        warning("Declaration of " & "ma_data_converter_execution_path" &
            " exists but with different size")
    ma_data_converter_execution_path
  else:
    ma_data_converter_execution_path_570426206)
  struct_ma_device_570426333 = (when declared(struct_ma_device):
    when ownSizeof(struct_ma_device) != ownSizeof(struct_ma_device_570426332):
      static :
        warning("Declaration of " & "struct_ma_device" &
            " exists but with different size")
    struct_ma_device
  else:
    struct_ma_device_570426332)
  ma_context_config_aaudio_570426461 = (when declared(ma_context_config_aaudio):
    when ownSizeof(ma_context_config_aaudio) !=
        ownSizeof(ma_context_config_aaudio_570426460):
      static :
        warning("Declaration of " & "ma_context_config_aaudio" &
            " exists but with different size")
    ma_context_config_aaudio
  else:
    ma_context_config_aaudio_570426460)
  ma_tell_proc_570426613 = (when declared(ma_tell_proc):
    when ownSizeof(ma_tell_proc) != ownSizeof(ma_tell_proc_570426612):
      static :
        warning("Declaration of " & "ma_tell_proc" &
            " exists but with different size")
    ma_tell_proc
  else:
    ma_tell_proc_570426612)
  ma_resource_manager_data_source_config_570426729 = (when declared(
      ma_resource_manager_data_source_config):
    when ownSizeof(ma_resource_manager_data_source_config) !=
        ownSizeof(ma_resource_manager_data_source_config_570426728):
      static :
        warning("Declaration of " & "ma_resource_manager_data_source_config" &
            " exists but with different size")
    ma_resource_manager_data_source_config
  else:
    ma_resource_manager_data_source_config_570426728)
  ma_thread_priority_570425951 = (when declared(ma_thread_priority):
    when ownSizeof(ma_thread_priority) != ownSizeof(ma_thread_priority_570425950):
      static :
        warning("Declaration of " & "ma_thread_priority" &
            " exists but with different size")
    ma_thread_priority
  else:
    ma_thread_priority_570425950)
  struct_ma_data_source_base_570426225 = (when declared(
      struct_ma_data_source_base):
    when ownSizeof(struct_ma_data_source_base) !=
        ownSizeof(struct_ma_data_source_base_570426224):
      static :
        warning("Declaration of " & "struct_ma_data_source_base" &
            " exists but with different size")
    struct_ma_data_source_base
  else:
    struct_ma_data_source_base_570426224)
  struct_ma_paged_audio_buffer_570426253 = (when declared(
      struct_ma_paged_audio_buffer):
    when ownSizeof(struct_ma_paged_audio_buffer) !=
        ownSizeof(struct_ma_paged_audio_buffer_570426252):
      static :
        warning("Declaration of " & "struct_ma_paged_audio_buffer" &
            " exists but with different size")
    struct_ma_paged_audio_buffer
  else:
    struct_ma_paged_audio_buffer_570426252)
  struct_ma_context_config_jack_570426407 = (when declared(
      struct_ma_context_config_jack):
    when ownSizeof(struct_ma_context_config_jack) !=
        ownSizeof(struct_ma_context_config_jack_570426406):
      static :
        warning("Declaration of " & "struct_ma_context_config_jack" &
            " exists but with different size")
    struct_ma_context_config_jack
  else:
    struct_ma_context_config_jack_570426406)
  struct_ma_resource_manager_pipeline_stage_notification_570426715 = (when declared(
      struct_ma_resource_manager_pipeline_stage_notification):
    when ownSizeof(struct_ma_resource_manager_pipeline_stage_notification) !=
        ownSizeof(struct_ma_resource_manager_pipeline_stage_notification_570426714):
      static :
        warning("Declaration of " &
            "struct_ma_resource_manager_pipeline_stage_notification" &
            " exists but with different size")
    struct_ma_resource_manager_pipeline_stage_notification
  else:
    struct_ma_resource_manager_pipeline_stage_notification_570426714)
  struct_ma_data_source_vtable_570426215 = (when declared(
      struct_ma_data_source_vtable):
    when ownSizeof(struct_ma_data_source_vtable) !=
        ownSizeof(struct_ma_data_source_vtable_570426214):
      static :
        warning("Declaration of " & "struct_ma_data_source_vtable" &
            " exists but with different size")
    struct_ma_data_source_vtable
  else:
    struct_ma_data_source_vtable_570426214)
  ma_positioning_570426137 = (when declared(ma_positioning):
    when ownSizeof(ma_positioning) != ownSizeof(ma_positioning_570426136):
      static :
        warning("Declaration of " & "ma_positioning" &
            " exists but with different size")
    ma_positioning
  else:
    ma_positioning_570426136)
  ma_log_callback_570425969 = (when declared(ma_log_callback):
    when ownSizeof(ma_log_callback) != ownSizeof(ma_log_callback_570425968):
      static :
        warning("Declaration of " & "ma_log_callback" &
            " exists but with different size")
    ma_log_callback
  else:
    ma_log_callback_570425968)
  ma_context_config_null_570426497 = (when declared(ma_context_config_null):
    when ownSizeof(ma_context_config_null) != ownSizeof(ma_context_config_null_570426496):
      static :
        warning("Declaration of " & "ma_context_config_null" &
            " exists but with different size")
    ma_context_config_null
  else:
    ma_context_config_null_570426496)
  ma_device_id_570426573 = (when declared(ma_device_id):
    when ownSizeof(ma_device_id) != ownSizeof(ma_device_id_570426572):
      static :
        warning("Declaration of " & "ma_device_id" &
            " exists but with different size")
    ma_device_id
  else:
    ma_device_id_570426572)
  ma_node_state_570426759 = (when declared(ma_node_state):
    when ownSizeof(ma_node_state) != ownSizeof(ma_node_state_570426758):
      static :
        warning("Declaration of " & "ma_node_state" &
            " exists but with different size")
    ma_node_state
  else:
    ma_node_state_570426758)
  struct_ma_spatializer_listener_config_570426143 = (when declared(
      struct_ma_spatializer_listener_config):
    when ownSizeof(struct_ma_spatializer_listener_config) !=
        ownSizeof(struct_ma_spatializer_listener_config_570426142):
      static :
        warning("Declaration of " & "struct_ma_spatializer_listener_config" &
            " exists but with different size")
    struct_ma_spatializer_listener_config
  else:
    struct_ma_spatializer_listener_config_570426142)
  ma_delay_570426093 = (when declared(ma_delay):
    when ownSizeof(ma_delay) != ownSizeof(ma_delay_570426092):
      static :
        warning("Declaration of " & "ma_delay" &
            " exists but with different size")
    ma_delay
  else:
    ma_delay_570426092)
  struct_ma_device_notification_570426551 = (when declared(
      struct_ma_device_notification):
    when ownSizeof(struct_ma_device_notification) !=
        ownSizeof(struct_ma_device_notification_570426550):
      static :
        warning("Declaration of " & "struct_ma_device_notification" &
            " exists but with different size")
    struct_ma_device_notification
  else:
    struct_ma_device_notification_570426550)
  ma_encoding_format_570426617 = (when declared(ma_encoding_format):
    when ownSizeof(ma_encoding_format) != ownSizeof(ma_encoding_format_570426616):
      static :
        warning("Declaration of " & "ma_encoding_format" &
            " exists but with different size")
    ma_encoding_format
  else:
    ma_encoding_format_570426616)
  compiler_darwin_pthread_mutex_t_570426921 = (when declared(
      compiler_darwin_pthread_mutex_t):
    when ownSizeof(compiler_darwin_pthread_mutex_t) !=
        ownSizeof(compiler_darwin_pthread_mutex_t_570426920):
      static :
        warning("Declaration of " & "compiler_darwin_pthread_mutex_t" &
            " exists but with different size")
    compiler_darwin_pthread_mutex_t
  else:
    compiler_darwin_pthread_mutex_t_570426920)
  ma_int32_570425832 = (when declared(ma_int32):
    when ownSizeof(ma_int32) != ownSizeof(ma_int32_570425831):
      static :
        warning("Declaration of " & "ma_int32" &
            " exists but with different size")
    ma_int32
  else:
    ma_int32_570425831)
  struct_ma_engine_config_570426915 = (when declared(struct_ma_engine_config):
    when ownSizeof(struct_ma_engine_config) !=
        ownSizeof(struct_ma_engine_config_570426914):
      static :
        warning("Declaration of " & "struct_ma_engine_config" &
            " exists but with different size")
    struct_ma_engine_config
  else:
    struct_ma_engine_config_570426914)
  ma_device_config_dsound_570426365 = (when declared(ma_device_config_dsound):
    when ownSizeof(ma_device_config_dsound) !=
        ownSizeof(ma_device_config_dsound_570426364):
      static :
        warning("Declaration of " & "ma_device_config_dsound" &
            " exists but with different size")
    ma_device_config_dsound
  else:
    ma_device_config_dsound_570426364)
  ma_node_output_bus_570426769 = (when declared(ma_node_output_bus):
    when ownSizeof(ma_node_output_bus) != ownSizeof(ma_node_output_bus_570426768):
      static :
        warning("Declaration of " & "ma_node_output_bus" &
            " exists but with different size")
    ma_node_output_bus
  else:
    ma_node_output_bus_570426768)
  enum_ma_thread_priority_570425949 = (when declared(enum_ma_thread_priority):
    when ownSizeof(enum_ma_thread_priority) !=
        ownSizeof(enum_ma_thread_priority_570425948):
      static :
        warning("Declaration of " & "enum_ma_thread_priority" &
            " exists but with different size")
    enum_ma_thread_priority
  else:
    enum_ma_thread_priority_570425948)
  ma_peak2_config_570426059 = (when declared(ma_peak2_config):
    when ownSizeof(ma_peak2_config) != ownSizeof(ma_peak2_config_570426058):
      static :
        warning("Declaration of " & "ma_peak2_config" &
            " exists but with different size")
    ma_peak2_config
  else:
    ma_peak2_config_570426058)
  struct_ma_device_job_thread_config_570426519 = (when declared(
      struct_ma_device_job_thread_config):
    when ownSizeof(struct_ma_device_job_thread_config) !=
        ownSizeof(struct_ma_device_job_thread_config_570426518):
      static :
        warning("Declaration of " & "struct_ma_device_job_thread_config" &
            " exists but with different size")
    struct_ma_device_job_thread_config
  else:
    struct_ma_device_job_thread_config_570426518)
  ma_decoder_tell_proc_570426635 = (when declared(ma_decoder_tell_proc):
    when ownSizeof(ma_decoder_tell_proc) != ownSizeof(ma_decoder_tell_proc_570426634):
      static :
        warning("Declaration of " & "ma_decoder_tell_proc" &
            " exists but with different size")
    ma_decoder_tell_proc
  else:
    ma_decoder_tell_proc_570426634)
  enum_ma_engine_node_type_570426885 = (when declared(enum_ma_engine_node_type):
    when ownSizeof(enum_ma_engine_node_type) !=
        ownSizeof(enum_ma_engine_node_type_570426884):
      static :
        warning("Declaration of " & "enum_ma_engine_node_type" &
            " exists but with different size")
    enum_ma_engine_node_type
  else:
    enum_ma_engine_node_type_570426884)
  struct_ma_atomic_bool32_570425943 = (when declared(struct_ma_atomic_bool32):
    when ownSizeof(struct_ma_atomic_bool32) !=
        ownSizeof(struct_ma_atomic_bool32_570425942):
      static :
        warning("Declaration of " & "struct_ma_atomic_bool32" &
            " exists but with different size")
    struct_ma_atomic_bool32
  else:
    struct_ma_atomic_bool32_570425942)
  ma_duplex_rb_570426267 = (when declared(ma_duplex_rb):
    when ownSizeof(ma_duplex_rb) != ownSizeof(ma_duplex_rb_570426266):
      static :
        warning("Declaration of " & "ma_duplex_rb" &
            " exists but with different size")
    ma_duplex_rb
  else:
    ma_duplex_rb_570426266)
  ma_device_config_webaudio_570426493 = (when declared(ma_device_config_webaudio):
    when ownSizeof(ma_device_config_webaudio) !=
        ownSizeof(ma_device_config_webaudio_570426492):
      static :
        warning("Declaration of " & "ma_device_config_webaudio" &
            " exists but with different size")
    ma_device_config_webaudio
  else:
    ma_device_config_webaudio_570426492)
  ma_vfs_file_570426587 = (when declared(ma_vfs_file):
    when ownSizeof(ma_vfs_file) != ownSizeof(ma_vfs_file_570426586):
      static :
        warning("Declaration of " & "ma_vfs_file" &
            " exists but with different size")
    ma_vfs_file
  else:
    ma_vfs_file_570426586)
  ma_encoder_config_570426657 = (when declared(ma_encoder_config):
    when ownSizeof(ma_encoder_config) != ownSizeof(ma_encoder_config_570426656):
      static :
        warning("Declaration of " & "ma_encoder_config" &
            " exists but with different size")
    ma_encoder_config
  else:
    ma_encoder_config_570426656)
  struct_ma_node_output_bus_570426771 = (when declared(struct_ma_node_output_bus):
    when ownSizeof(struct_ma_node_output_bus) !=
        ownSizeof(struct_ma_node_output_bus_570426770):
      static :
        warning("Declaration of " & "struct_ma_node_output_bus" &
            " exists but with different size")
    struct_ma_node_output_bus
  else:
    struct_ma_node_output_bus_570426770)
  ma_lpf_570426007 = (when declared(ma_lpf):
    when ownSizeof(ma_lpf) != ownSizeof(ma_lpf_570426006):
      static :
        warning("Declaration of " & "ma_lpf" & " exists but with different size")
    ma_lpf
  else:
    ma_lpf_570426006)
  ma_hpf_node_570426823 = (when declared(ma_hpf_node):
    when ownSizeof(ma_hpf_node) != ownSizeof(ma_hpf_node_570426822):
      static :
        warning("Declaration of " & "ma_hpf_node" &
            " exists but with different size")
    ma_hpf_node
  else:
    ma_hpf_node_570426822)
  ma_atomic_device_status_570426517 = (when declared(ma_atomic_device_status):
    when ownSizeof(ma_atomic_device_status) !=
        ownSizeof(ma_atomic_device_status_570426516):
      static :
        warning("Declaration of " & "ma_atomic_device_status" &
            " exists but with different size")
    ma_atomic_device_status
  else:
    ma_atomic_device_status_570426516)
  ma_pulsewave_config_570426673 = (when declared(ma_pulsewave_config):
    when ownSizeof(ma_pulsewave_config) != ownSizeof(ma_pulsewave_config_570426672):
      static :
        warning("Declaration of " & "ma_pulsewave_config" &
            " exists but with different size")
    ma_pulsewave_config
  else:
    ma_pulsewave_config_570426672)
  ma_job_queue_config_570426317 = (when declared(ma_job_queue_config):
    when ownSizeof(ma_job_queue_config) != ownSizeof(ma_job_queue_config_570426316):
      static :
        warning("Declaration of " & "ma_job_queue_config" &
            " exists but with different size")
    ma_job_queue_config
  else:
    ma_job_queue_config_570426316)
  struct_ma_decoder_config_570426637 = (when declared(struct_ma_decoder_config):
    when ownSizeof(struct_ma_decoder_config) !=
        ownSizeof(struct_ma_decoder_config_570426636):
      static :
        warning("Declaration of " & "struct_ma_decoder_config" &
            " exists but with different size")
    struct_ma_decoder_config
  else:
    struct_ma_decoder_config_570426636)
  struct_ma_hpf2_570426019 = (when declared(struct_ma_hpf2):
    when ownSizeof(struct_ma_hpf2) != ownSizeof(struct_ma_hpf2_570426018):
      static :
        warning("Declaration of " & "struct_ma_hpf2" &
            " exists but with different size")
    struct_ma_hpf2
  else:
    struct_ma_hpf2_570426018)
  struct_ma_pcm_rb_570426261 = (when declared(struct_ma_pcm_rb):
    when ownSizeof(struct_ma_pcm_rb) != ownSizeof(struct_ma_pcm_rb_570426260):
      static :
        warning("Declaration of " & "struct_ma_pcm_rb" &
            " exists but with different size")
    struct_ma_pcm_rb
  else:
    struct_ma_pcm_rb_570426260)
  struct_ma_decoder_570426621 = (when declared(struct_ma_decoder):
    when ownSizeof(struct_ma_decoder) != ownSizeof(struct_ma_decoder_570426620):
      static :
        warning("Declaration of " & "struct_ma_decoder" &
            " exists but with different size")
    struct_ma_decoder
  else:
    struct_ma_decoder_570426620)
  ma_resource_manager_570426691 = (when declared(ma_resource_manager):
    when ownSizeof(ma_resource_manager) != ownSizeof(ma_resource_manager_570426690):
      static :
        warning("Declaration of " & "ma_resource_manager" &
            " exists but with different size")
    ma_resource_manager
  else:
    ma_resource_manager_570426690)
  ma_spatializer_570426157 = (when declared(ma_spatializer):
    when ownSizeof(ma_spatializer) != ownSizeof(ma_spatializer_570426156):
      static :
        warning("Declaration of " & "ma_spatializer" &
            " exists but with different size")
    ma_spatializer
  else:
    ma_spatializer_570426156)
  ma_device_config_wasapi_570426357 = (when declared(ma_device_config_wasapi):
    when ownSizeof(ma_device_config_wasapi) !=
        ownSizeof(ma_device_config_wasapi_570426356):
      static :
        warning("Declaration of " & "ma_device_config_wasapi" &
            " exists but with different size")
    ma_device_config_wasapi
  else:
    ma_device_config_wasapi_570426356)
  ma_channel_570425874 = (when declared(ma_channel):
    when ownSizeof(ma_channel) != ownSizeof(ma_channel_570425873):
      static :
        warning("Declaration of " & "ma_channel" &
            " exists but with different size")
    ma_channel
  else:
    ma_channel_570425873)
  struct_ma_resampler_570426181 = (when declared(struct_ma_resampler):
    when ownSizeof(struct_ma_resampler) != ownSizeof(struct_ma_resampler_570426180):
      static :
        warning("Declaration of " & "struct_ma_resampler" &
            " exists but with different size")
    struct_ma_resampler
  else:
    struct_ma_resampler_570426180)
  struct_ma_device_backend_info_570426507 = (when declared(
      struct_ma_device_backend_info):
    when ownSizeof(struct_ma_device_backend_info) !=
        ownSizeof(struct_ma_device_backend_info_570426506):
      static :
        warning("Declaration of " & "struct_ma_device_backend_info" &
            " exists but with different size")
    struct_ma_device_backend_info
  else:
    struct_ma_device_backend_info_570426506)
  struct_ma_audio_buffer_ref_570426229 = (when declared(
      struct_ma_audio_buffer_ref):
    when ownSizeof(struct_ma_audio_buffer_ref) !=
        ownSizeof(struct_ma_audio_buffer_ref_570426228):
      static :
        warning("Declaration of " & "struct_ma_audio_buffer_ref" &
            " exists but with different size")
    struct_ma_audio_buffer_ref
  else:
    struct_ma_audio_buffer_ref_570426228)
  enum_ma_device_status_570426511 = (when declared(enum_ma_device_status):
    when ownSizeof(enum_ma_device_status) != ownSizeof(enum_ma_device_status_570426510):
      static :
        warning("Declaration of " & "enum_ma_device_status" &
            " exists but with different size")
    enum_ma_device_status
  else:
    enum_ma_device_status_570426510)
  struct_ma_device_config_pulseaudio_570426395 = (when declared(
      struct_ma_device_config_pulseaudio):
    when ownSizeof(struct_ma_device_config_pulseaudio) !=
        ownSizeof(struct_ma_device_config_pulseaudio_570426394):
      static :
        warning("Declaration of " & "struct_ma_device_config_pulseaudio" &
            " exists but with different size")
    struct_ma_device_config_pulseaudio
  else:
    struct_ma_device_config_pulseaudio_570426394)
  ma_splitter_node_570426799 = (when declared(ma_splitter_node):
    when ownSizeof(ma_splitter_node) != ownSizeof(ma_splitter_node_570426798):
      static :
        warning("Declaration of " & "ma_splitter_node" &
            " exists but with different size")
    ma_splitter_node
  else:
    ma_splitter_node_570426798)
  ma_engine_node_config_570426891 = (when declared(ma_engine_node_config):
    when ownSizeof(ma_engine_node_config) != ownSizeof(ma_engine_node_config_570426890):
      static :
        warning("Declaration of " & "ma_engine_node_config" &
            " exists but with different size")
    ma_engine_node_config
  else:
    ma_engine_node_config_570426890)
  ma_result_570425882 = (when declared(ma_result):
    when ownSizeof(ma_result) != ownSizeof(ma_result_570425881):
      static :
        warning("Declaration of " & "ma_result" &
            " exists but with different size")
    ma_result
  else:
    ma_result_570425881)
  struct_ma_context_config_audio4_570426423 = (when declared(
      struct_ma_context_config_audio4):
    when ownSizeof(struct_ma_context_config_audio4) !=
        ownSizeof(struct_ma_context_config_audio4_570426422):
      static :
        warning("Declaration of " & "struct_ma_context_config_audio4" &
            " exists but with different size")
    struct_ma_context_config_audio4
  else:
    struct_ma_context_config_audio4_570426422)
  ma_context_config_coreaudio_570426385 = (when declared(
      ma_context_config_coreaudio):
    when ownSizeof(ma_context_config_coreaudio) !=
        ownSizeof(ma_context_config_coreaudio_570426384):
      static :
        warning("Declaration of " & "ma_context_config_coreaudio" &
            " exists but with different size")
    ma_context_config_coreaudio
  else:
    ma_context_config_coreaudio_570426384)
  ma_spatializer_listener_config_570426145 = (when declared(
      ma_spatializer_listener_config):
    when ownSizeof(ma_spatializer_listener_config) !=
        ownSizeof(ma_spatializer_listener_config_570426144):
      static :
        warning("Declaration of " & "ma_spatializer_listener_config" &
            " exists but with different size")
    ma_spatializer_listener_config
  else:
    ma_spatializer_listener_config_570426144)
  enum_ma_format_570425896 = (when declared(enum_ma_format):
    when ownSizeof(enum_ma_format) != ownSizeof(enum_ma_format_570425895):
      static :
        warning("Declaration of " & "enum_ma_format" &
            " exists but with different size")
    enum_ma_format
  else:
    enum_ma_format_570425895)
  ma_device_op_queue_570426545 = (when declared(ma_device_op_queue):
    when ownSizeof(ma_device_op_queue) != ownSizeof(ma_device_op_queue_570426544):
      static :
        warning("Declaration of " & "ma_device_op_queue" &
            " exists but with different size")
    ma_device_op_queue
  else:
    ma_device_op_queue_570426544)
  ma_gainer_570426101 = (when declared(ma_gainer):
    when ownSizeof(ma_gainer) != ownSizeof(ma_gainer_570426100):
      static :
        warning("Declaration of " & "ma_gainer" &
            " exists but with different size")
    ma_gainer
  else:
    ma_gainer_570426100)
  ma_notch_node_570426839 = (when declared(ma_notch_node):
    when ownSizeof(ma_notch_node) != ownSizeof(ma_notch_node_570426838):
      static :
        warning("Declaration of " & "ma_notch_node" &
            " exists but with different size")
    ma_notch_node
  else:
    ma_notch_node_570426838)
  enum_ma_encoding_format_570426615 = (when declared(enum_ma_encoding_format):
    when ownSizeof(enum_ma_encoding_format) !=
        ownSizeof(enum_ma_encoding_format_570426614):
      static :
        warning("Declaration of " & "enum_ma_encoding_format" &
            " exists but with different size")
    enum_ma_encoding_format
  else:
    enum_ma_encoding_format_570426614)
  ma_device_status_570426513 = (when declared(ma_device_status):
    when ownSizeof(ma_device_status) != ownSizeof(ma_device_status_570426512):
      static :
        warning("Declaration of " & "ma_device_status" &
            " exists but with different size")
    ma_device_status
  else:
    ma_device_status_570426512)
  ma_splitter_node_config_570426795 = (when declared(ma_splitter_node_config):
    when ownSizeof(ma_splitter_node_config) !=
        ownSizeof(ma_splitter_node_config_570426794):
      static :
        warning("Declaration of " & "ma_splitter_node_config" &
            " exists but with different size")
    ma_splitter_node_config
  else:
    ma_splitter_node_config_570426794)
  ma_delay_config_570426089 = (when declared(ma_delay_config):
    when ownSizeof(ma_delay_config) != ownSizeof(ma_delay_config_570426088):
      static :
        warning("Declaration of " & "ma_delay_config" &
            " exists but with different size")
    ma_delay_config
  else:
    ma_delay_config_570426088)
  enum_ma_channel_conversion_path_570426185 = (when declared(
      enum_ma_channel_conversion_path):
    when ownSizeof(enum_ma_channel_conversion_path) !=
        ownSizeof(enum_ma_channel_conversion_path_570426184):
      static :
        warning("Declaration of " & "enum_ma_channel_conversion_path" &
            " exists but with different size")
    enum_ma_channel_conversion_path
  else:
    enum_ma_channel_conversion_path_570426184)
  struct_ma_context_config_570426329 = (when declared(struct_ma_context_config):
    when ownSizeof(struct_ma_context_config) !=
        ownSizeof(struct_ma_context_config_570426328):
      static :
        warning("Declaration of " & "struct_ma_context_config" &
            " exists but with different size")
    struct_ma_context_config
  else:
    struct_ma_context_config_570426328)
  ma_device_backend_vtable_570426343 = (when declared(ma_device_backend_vtable):
    when ownSizeof(ma_device_backend_vtable) !=
        ownSizeof(ma_device_backend_vtable_570426342):
      static :
        warning("Declaration of " & "ma_device_backend_vtable" &
            " exists but with different size")
    ma_device_backend_vtable
  else:
    ma_device_backend_vtable_570426342)
  ma_bool32_570425844 = (when declared(ma_bool32):
    when ownSizeof(ma_bool32) != ownSizeof(ma_bool32_570425843):
      static :
        warning("Declaration of " & "ma_bool32" &
            " exists but with different size")
    ma_bool32
  else:
    ma_bool32_570425843)
  ma_context_config_wasapi_570426353 = (when declared(ma_context_config_wasapi):
    when ownSizeof(ma_context_config_wasapi) !=
        ownSizeof(ma_context_config_wasapi_570426352):
      static :
        warning("Declaration of " & "ma_context_config_wasapi" &
            " exists but with different size")
    ma_context_config_wasapi
  else:
    ma_context_config_wasapi_570426352)
  ma_context_570426323 = (when declared(ma_context):
    when ownSizeof(ma_context) != ownSizeof(ma_context_570426322):
      static :
        warning("Declaration of " & "ma_context" &
            " exists but with different size")
    ma_context
  else:
    ma_context_570426322)
  ma_biquad_config_570425981 = (when declared(ma_biquad_config):
    when ownSizeof(ma_biquad_config) != ownSizeof(ma_biquad_config_570425980):
      static :
        warning("Declaration of " & "ma_biquad_config" &
            " exists but with different size")
    ma_biquad_config
  else:
    ma_biquad_config_570425980)
  struct_ma_hpf1_config_570426009 = (when declared(struct_ma_hpf1_config):
    when ownSizeof(struct_ma_hpf1_config) != ownSizeof(struct_ma_hpf1_config_570426008):
      static :
        warning("Declaration of " & "struct_ma_hpf1_config" &
            " exists but with different size")
    struct_ma_hpf1_config
  else:
    struct_ma_hpf1_config_570426008)
  struct_ma_job_queue_config_570426315 = (when declared(
      struct_ma_job_queue_config):
    when ownSizeof(struct_ma_job_queue_config) !=
        ownSizeof(struct_ma_job_queue_config_570426314):
      static :
        warning("Declaration of " & "struct_ma_job_queue_config" &
            " exists but with different size")
    struct_ma_job_queue_config
  else:
    struct_ma_job_queue_config_570426314)
  struct_ma_decoding_backend_vtable_570426627 = (when declared(
      struct_ma_decoding_backend_vtable):
    when ownSizeof(struct_ma_decoding_backend_vtable) !=
        ownSizeof(struct_ma_decoding_backend_vtable_570426626):
      static :
        warning("Declaration of " & "struct_ma_decoding_backend_vtable" &
            " exists but with different size")
    struct_ma_decoding_backend_vtable
  else:
    struct_ma_decoding_backend_vtable_570426626)
  struct_ma_node_graph_config_570426781 = (when declared(
      struct_ma_node_graph_config):
    when ownSizeof(struct_ma_node_graph_config) !=
        ownSizeof(struct_ma_node_graph_config_570426780):
      static :
        warning("Declaration of " & "struct_ma_node_graph_config" &
            " exists but with different size")
    struct_ma_node_graph_config
  else:
    struct_ma_node_graph_config_570426780)
  ma_peak_node_570426847 = (when declared(ma_peak_node):
    when ownSizeof(ma_peak_node) != ownSizeof(ma_peak_node_570426846):
      static :
        warning("Declaration of " & "ma_peak_node" &
            " exists but with different size")
    ma_peak_node
  else:
    ma_peak_node_570426846)
  ma_resampler_config_570426167 = (when declared(ma_resampler_config):
    when ownSizeof(ma_resampler_config) != ownSizeof(ma_resampler_config_570426166):
      static :
        warning("Declaration of " & "ma_resampler_config" &
            " exists but with different size")
    ma_resampler_config
  else:
    ma_resampler_config_570426166)
  struct_ma_notch2_config_570426047 = (when declared(struct_ma_notch2_config):
    when ownSizeof(struct_ma_notch2_config) !=
        ownSizeof(struct_ma_notch2_config_570426046):
      static :
        warning("Declaration of " & "struct_ma_notch2_config" &
            " exists but with different size")
    struct_ma_notch2_config
  else:
    struct_ma_notch2_config_570426046)
  ma_notch2_570426055 = (when declared(ma_notch2):
    when ownSizeof(ma_notch2) != ownSizeof(ma_notch2_570426054):
      static :
        warning("Declaration of " & "ma_notch2" &
            " exists but with different size")
    ma_notch2
  else:
    ma_notch2_570426054)
  ma_hpf_node_config_570426819 = (when declared(ma_hpf_node_config):
    when ownSizeof(ma_hpf_node_config) != ownSizeof(ma_hpf_node_config_570426818):
      static :
        warning("Declaration of " & "ma_hpf_node_config" &
            " exists but with different size")
    ma_hpf_node_config
  else:
    ma_hpf_node_config_570426818)
  ma_device_config_570426335 = (when declared(ma_device_config):
    when ownSizeof(ma_device_config) != ownSizeof(ma_device_config_570426334):
      static :
        warning("Declaration of " & "ma_device_config" &
            " exists but with different size")
    ma_device_config
  else:
    ma_device_config_570426334)
  ma_context_config_pulseaudio_570426393 = (when declared(
      ma_context_config_pulseaudio):
    when ownSizeof(ma_context_config_pulseaudio) !=
        ownSizeof(ma_context_config_pulseaudio_570426392):
      static :
        warning("Declaration of " & "ma_context_config_pulseaudio" &
            " exists but with different size")
    ma_context_config_pulseaudio
  else:
    ma_context_config_pulseaudio_570426392)
  ma_sound_group_config_570426909 = (when declared(ma_sound_group_config):
    when ownSizeof(ma_sound_group_config) != ownSizeof(ma_sound_group_config_570426908):
      static :
        warning("Declaration of " & "ma_sound_group_config" &
            " exists but with different size")
    ma_sound_group_config
  else:
    ma_sound_group_config_570426908)
  pthread_mutex_t_570425862 = (when declared(pthread_mutex_t):
    when ownSizeof(pthread_mutex_t) != ownSizeof(pthread_mutex_t_570425861):
      static :
        warning("Declaration of " & "pthread_mutex_t" &
            " exists but with different size")
    pthread_mutex_t
  else:
    pthread_mutex_t_570425861)
  ma_lpf1_config_570425989 = (when declared(ma_lpf1_config):
    when ownSizeof(ma_lpf1_config) != ownSizeof(ma_lpf1_config_570425988):
      static :
        warning("Declaration of " & "ma_lpf1_config" &
            " exists but with different size")
    ma_lpf1_config
  else:
    ma_lpf1_config_570425988)
  ma_device_backend_config_570426505 = (when declared(ma_device_backend_config):
    when ownSizeof(ma_device_backend_config) !=
        ownSizeof(ma_device_backend_config_570426504):
      static :
        warning("Declaration of " & "ma_device_backend_config" &
            " exists but with different size")
    ma_device_backend_config
  else:
    ma_device_backend_config_570426504)
  struct_ma_biquad_node_570426805 = (when declared(struct_ma_biquad_node):
    when ownSizeof(struct_ma_biquad_node) != ownSizeof(struct_ma_biquad_node_570426804):
      static :
        warning("Declaration of " & "struct_ma_biquad_node" &
            " exists but with different size")
    struct_ma_biquad_node
  else:
    struct_ma_biquad_node_570426804)
  struct_ma_node_base_570426779 = (when declared(struct_ma_node_base):
    when ownSizeof(struct_ma_node_base) != ownSizeof(struct_ma_node_base_570426778):
      static :
        warning("Declaration of " & "struct_ma_node_base" &
            " exists but with different size")
    struct_ma_node_base
  else:
    struct_ma_node_base_570426778)
  ma_fence_570426271 = (when declared(ma_fence):
    when ownSizeof(ma_fence) != ownSizeof(ma_fence_570426270):
      static :
        warning("Declaration of " & "ma_fence" &
            " exists but with different size")
    ma_fence
  else:
    ma_fence_570426270)
  ma_hpf1_570426017 = (when declared(ma_hpf1):
    when ownSizeof(ma_hpf1) != ownSizeof(ma_hpf1_570426016):
      static :
        warning("Declaration of " & "ma_hpf1" &
            " exists but with different size")
    ma_hpf1
  else:
    ma_hpf1_570426016)
  struct_ma_resource_manager_pipeline_notifications_570426719 = (when declared(
      struct_ma_resource_manager_pipeline_notifications):
    when ownSizeof(struct_ma_resource_manager_pipeline_notifications) !=
        ownSizeof(struct_ma_resource_manager_pipeline_notifications_570426718):
      static :
        warning("Declaration of " &
            "struct_ma_resource_manager_pipeline_notifications" &
            " exists but with different size")
    struct_ma_resource_manager_pipeline_notifications
  else:
    struct_ma_resource_manager_pipeline_notifications_570426718)
  ma_device_data_proc_570426557 = (when declared(ma_device_data_proc):
    when ownSizeof(ma_device_data_proc) != ownSizeof(ma_device_data_proc_570426556):
      static :
        warning("Declaration of " & "ma_device_data_proc" &
            " exists but with different size")
    ma_device_data_proc
  else:
    ma_device_data_proc_570426556)
  ma_hishelf2_config_570426079 = (when declared(ma_hishelf2_config):
    when ownSizeof(ma_hishelf2_config) != ownSizeof(ma_hishelf2_config_570426078):
      static :
        warning("Declaration of " & "ma_hishelf2_config" &
            " exists but with different size")
    ma_hishelf2_config
  else:
    ma_hishelf2_config_570426078)
  struct_ma_context_config_oss_570426431 = (when declared(
      struct_ma_context_config_oss):
    when ownSizeof(struct_ma_context_config_oss) !=
        ownSizeof(struct_ma_context_config_oss_570426430):
      static :
        warning("Declaration of " & "struct_ma_context_config_oss" &
            " exists but with different size")
    struct_ma_context_config_oss
  else:
    struct_ma_context_config_oss_570426430)
  ma_bool8_570425842 = (when declared(ma_bool8):
    when ownSizeof(ma_bool8) != ownSizeof(ma_bool8_570425841):
      static :
        warning("Declaration of " & "ma_bool8" &
            " exists but with different size")
    ma_bool8
  else:
    ma_bool8_570425841)
  ma_aaudio_usage_570426441 = (when declared(ma_aaudio_usage):
    when ownSizeof(ma_aaudio_usage) != ownSizeof(ma_aaudio_usage_570426440):
      static :
        warning("Declaration of " & "ma_aaudio_usage" &
            " exists but with different size")
    ma_aaudio_usage
  else:
    ma_aaudio_usage_570426440)
  ma_device_job_thread_570426525 = (when declared(ma_device_job_thread):
    when ownSizeof(ma_device_job_thread) != ownSizeof(ma_device_job_thread_570426524):
      static :
        warning("Declaration of " & "ma_device_job_thread" &
            " exists but with different size")
    ma_device_job_thread
  else:
    ma_device_job_thread_570426524)
  ma_node_config_570426767 = (when declared(ma_node_config):
    when ownSizeof(ma_node_config) != ownSizeof(ma_node_config_570426766):
      static :
        warning("Declaration of " & "ma_node_config" &
            " exists but with different size")
    ma_node_config
  else:
    ma_node_config_570426766)
  compiler_darwin_pthread_cond_t_570426923 = (when declared(
      compiler_darwin_pthread_cond_t):
    when ownSizeof(compiler_darwin_pthread_cond_t) !=
        ownSizeof(compiler_darwin_pthread_cond_t_570426922):
      static :
        warning("Declaration of " & "compiler_darwin_pthread_cond_t" &
            " exists but with different size")
    compiler_darwin_pthread_cond_t
  else:
    compiler_darwin_pthread_cond_t_570426922)
  ma_lpf_node_config_570426811 = (when declared(ma_lpf_node_config):
    when ownSizeof(ma_lpf_node_config) != ownSizeof(ma_lpf_node_config_570426810):
      static :
        warning("Declaration of " & "ma_lpf_node_config" &
            " exists but with different size")
    ma_lpf_node_config
  else:
    ma_lpf_node_config_570426810)
  ma_uint16_570425830 = (when declared(ma_uint16):
    when ownSizeof(ma_uint16) != ownSizeof(ma_uint16_570425829):
      static :
        warning("Declaration of " & "ma_uint16" &
            " exists but with different size")
    ma_uint16
  else:
    ma_uint16_570425829)
  ma_lpf2_570425999 = (when declared(ma_lpf2):
    when ownSizeof(ma_lpf2) != ownSizeof(ma_lpf2_570425998):
      static :
        warning("Declaration of " & "ma_lpf2" &
            " exists but with different size")
    ma_lpf2
  else:
    ma_lpf2_570425998)
  struct_ma_notch_node_570426837 = (when declared(struct_ma_notch_node):
    when ownSizeof(struct_ma_notch_node) != ownSizeof(struct_ma_notch_node_570426836):
      static :
        warning("Declaration of " & "struct_ma_notch_node" &
            " exists but with different size")
    struct_ma_notch_node
  else:
    struct_ma_notch_node_570426836)
  struct_ma_atomic_int32_570425931 = (when declared(struct_ma_atomic_int32):
    when ownSizeof(struct_ma_atomic_int32) != ownSizeof(struct_ma_atomic_int32_570425930):
      static :
        warning("Declaration of " & "struct_ma_atomic_int32" &
            " exists but with different size")
    struct_ma_atomic_int32
  else:
    struct_ma_atomic_int32_570425930)
  ma_data_converter_570426211 = (when declared(ma_data_converter):
    when ownSizeof(ma_data_converter) != ownSizeof(ma_data_converter_570426210):
      static :
        warning("Declaration of " & "ma_data_converter" &
            " exists but with different size")
    ma_data_converter
  else:
    ma_data_converter_570426210)
  ma_atomic_uint64_570425937 = (when declared(ma_atomic_uint64):
    when ownSizeof(ma_atomic_uint64) != ownSizeof(ma_atomic_uint64_570425936):
      static :
        warning("Declaration of " & "ma_atomic_uint64" &
            " exists but with different size")
    ma_atomic_uint64
  else:
    ma_atomic_uint64_570425936)
  struct_ma_device_backend_vtable_570426345 = (when declared(
      struct_ma_device_backend_vtable):
    when ownSizeof(struct_ma_device_backend_vtable) !=
        ownSizeof(struct_ma_device_backend_vtable_570426344):
      static :
        warning("Declaration of " & "struct_ma_device_backend_vtable" &
            " exists but with different size")
    struct_ma_device_backend_vtable
  else:
    struct_ma_device_backend_vtable_570426344)
  ma_pcm_rb_570426263 = (when declared(ma_pcm_rb):
    when ownSizeof(ma_pcm_rb) != ownSizeof(ma_pcm_rb_570426262):
      static :
        warning("Declaration of " & "ma_pcm_rb" &
            " exists but with different size")
    ma_pcm_rb
  else:
    ma_pcm_rb_570426262)
  ma_hishelf_node_config_570426859 = (when declared(ma_hishelf_node_config):
    when ownSizeof(ma_hishelf_node_config) != ownSizeof(ma_hishelf_node_config_570426858):
      static :
        warning("Declaration of " & "ma_hishelf_node_config" &
            " exists but with different size")
    ma_hishelf_node_config
  else:
    ma_hishelf_node_config_570426858)
  enum_ma_device_enumeration_result_570426579 = (when declared(
      enum_ma_device_enumeration_result):
    when ownSizeof(enum_ma_device_enumeration_result) !=
        ownSizeof(enum_ma_device_enumeration_result_570426578):
      static :
        warning("Declaration of " & "enum_ma_device_enumeration_result" &
            " exists but with different size")
    enum_ma_device_enumeration_result
  else:
    enum_ma_device_enumeration_result_570426578)
  ma_thread_570425953 = (when declared(ma_thread):
    when ownSizeof(ma_thread) != ownSizeof(ma_thread_570425952):
      static :
        warning("Declaration of " & "ma_thread" &
            " exists but with different size")
    ma_thread
  else:
    ma_thread_570425952)
  struct_ma_async_notification_callbacks_570426275 = (when declared(
      struct_ma_async_notification_callbacks):
    when ownSizeof(struct_ma_async_notification_callbacks) !=
        ownSizeof(struct_ma_async_notification_callbacks_570426274):
      static :
        warning("Declaration of " & "struct_ma_async_notification_callbacks" &
            " exists but with different size")
    struct_ma_async_notification_callbacks
  else:
    struct_ma_async_notification_callbacks_570426274)
  struct_ma_async_notification_event_570426283 = (when declared(
      struct_ma_async_notification_event):
    when ownSizeof(struct_ma_async_notification_event) !=
        ownSizeof(struct_ma_async_notification_event_570426282):
      static :
        warning("Declaration of " & "struct_ma_async_notification_event" &
            " exists but with different size")
    struct_ma_async_notification_event
  else:
    struct_ma_async_notification_event_570426282)
  ma_decoder_seek_proc_570426633 = (when declared(ma_decoder_seek_proc):
    when ownSizeof(ma_decoder_seek_proc) != ownSizeof(ma_decoder_seek_proc_570426632):
      static :
        warning("Declaration of " & "ma_decoder_seek_proc" &
            " exists but with different size")
    ma_decoder_seek_proc
  else:
    ma_decoder_seek_proc_570426632)
  struct_ma_allocation_callbacks_570425919 = (when declared(
      struct_ma_allocation_callbacks):
    when ownSizeof(struct_ma_allocation_callbacks) !=
        ownSizeof(struct_ma_allocation_callbacks_570425918):
      static :
        warning("Declaration of " & "struct_ma_allocation_callbacks" &
            " exists but with different size")
    struct_ma_allocation_callbacks
  else:
    struct_ma_allocation_callbacks_570425918)
  ma_context_config_winmm_570426369 = (when declared(ma_context_config_winmm):
    when ownSizeof(ma_context_config_winmm) !=
        ownSizeof(ma_context_config_winmm_570426368):
      static :
        warning("Declaration of " & "ma_context_config_winmm" &
            " exists but with different size")
    ma_context_config_winmm
  else:
    ma_context_config_winmm_570426368)
  struct_ma_waveform_570426667 = (when declared(struct_ma_waveform):
    when ownSizeof(struct_ma_waveform) != ownSizeof(struct_ma_waveform_570426666):
      static :
        warning("Declaration of " & "struct_ma_waveform" &
            " exists but with different size")
    struct_ma_waveform
  else:
    struct_ma_waveform_570426666)
  ma_lpf2_config_570425991 = (when declared(ma_lpf2_config):
    when ownSizeof(ma_lpf2_config) != ownSizeof(ma_lpf2_config_570425990):
      static :
        warning("Declaration of " & "ma_lpf2_config" &
            " exists but with different size")
    ma_lpf2_config
  else:
    ma_lpf2_config_570425990)
  ma_resource_manager_data_source_570426707 = (when declared(
      ma_resource_manager_data_source):
    when ownSizeof(ma_resource_manager_data_source) !=
        ownSizeof(ma_resource_manager_data_source_570426706):
      static :
        warning("Declaration of " & "ma_resource_manager_data_source" &
            " exists but with different size")
    ma_resource_manager_data_source
  else:
    ma_resource_manager_data_source_570426706)
  ma_encoder_write_proc_570426645 = (when declared(ma_encoder_write_proc):
    when ownSizeof(ma_encoder_write_proc) != ownSizeof(ma_encoder_write_proc_570426644):
      static :
        warning("Declaration of " & "ma_encoder_write_proc" &
            " exists but with different size")
    ma_encoder_write_proc
  else:
    ma_encoder_write_proc_570426644)
  ma_timer_570426569 = (when declared(ma_timer):
    when ownSizeof(ma_timer) != ownSizeof(ma_timer_570426568):
      static :
        warning("Declaration of " & "ma_timer" &
            " exists but with different size")
    ma_timer
  else:
    ma_timer_570426568)
  ma_opensl_stream_type_570426469 = (when declared(ma_opensl_stream_type):
    when ownSizeof(ma_opensl_stream_type) != ownSizeof(ma_opensl_stream_type_570426468):
      static :
        warning("Declaration of " & "ma_opensl_stream_type" &
            " exists but with different size")
    ma_opensl_stream_type
  else:
    ma_opensl_stream_type_570426468)
  ma_vfs_callbacks_570426603 = (when declared(ma_vfs_callbacks):
    when ownSizeof(ma_vfs_callbacks) != ownSizeof(ma_vfs_callbacks_570426602):
      static :
        warning("Declaration of " & "ma_vfs_callbacks" &
            " exists but with different size")
    ma_vfs_callbacks
  else:
    ma_vfs_callbacks_570426602)
  struct_ma_paged_audio_buffer_page_570426243 = (when declared(
      struct_ma_paged_audio_buffer_page):
    when ownSizeof(struct_ma_paged_audio_buffer_page) !=
        ownSizeof(struct_ma_paged_audio_buffer_page_570426242):
      static :
        warning("Declaration of " & "struct_ma_paged_audio_buffer_page" &
            " exists but with different size")
    struct_ma_paged_audio_buffer_page
  else:
    struct_ma_paged_audio_buffer_page_570426242)
  ma_aaudio_content_type_570426445 = (when declared(ma_aaudio_content_type):
    when ownSizeof(ma_aaudio_content_type) != ownSizeof(ma_aaudio_content_type_570426444):
      static :
        warning("Declaration of " & "ma_aaudio_content_type" &
            " exists but with different size")
    ma_aaudio_content_type
  else:
    ma_aaudio_content_type_570426444)
  enum_ma_node_flags_570426753 = (when declared(enum_ma_node_flags):
    when ownSizeof(enum_ma_node_flags) != ownSizeof(enum_ma_node_flags_570426752):
      static :
        warning("Declaration of " & "enum_ma_node_flags" &
            " exists but with different size")
    enum_ma_node_flags
  else:
    enum_ma_node_flags_570426752)
  struct_ma_encoder_570426643 = (when declared(struct_ma_encoder):
    when ownSizeof(struct_ma_encoder) != ownSizeof(struct_ma_encoder_570426642):
      static :
        warning("Declaration of " & "struct_ma_encoder" &
            " exists but with different size")
    struct_ma_encoder
  else:
    struct_ma_encoder_570426642)
  enum_ma_stream_format_570425884 = (when declared(enum_ma_stream_format):
    when ownSizeof(enum_ma_stream_format) != ownSizeof(enum_ma_stream_format_570425883):
      static :
        warning("Declaration of " & "enum_ma_stream_format" &
            " exists but with different size")
    enum_ma_stream_format
  else:
    enum_ma_stream_format_570425883)
  struct_ma_hpf_570426027 = (when declared(struct_ma_hpf):
    when ownSizeof(struct_ma_hpf) != ownSizeof(struct_ma_hpf_570426026):
      static :
        warning("Declaration of " & "struct_ma_hpf" &
            " exists but with different size")
    struct_ma_hpf
  else:
    struct_ma_hpf_570426026)
  ma_pan_mode_570426105 = (when declared(ma_pan_mode):
    when ownSizeof(ma_pan_mode) != ownSizeof(ma_pan_mode_570426104):
      static :
        warning("Declaration of " & "ma_pan_mode" &
            " exists but with different size")
    ma_pan_mode
  else:
    ma_pan_mode_570426104)
  internal_ma_channel_position_570425878 = (when declared(
      internal_ma_channel_position):
    when ownSizeof(internal_ma_channel_position) !=
        ownSizeof(internal_ma_channel_position_570425877):
      static :
        warning("Declaration of " & "internal_ma_channel_position" &
            " exists but with different size")
    internal_ma_channel_position
  else:
    internal_ma_channel_position_570425877)
  struct_ma_context_570426325 = (when declared(struct_ma_context):
    when ownSizeof(struct_ma_context) != ownSizeof(struct_ma_context_570426324):
      static :
        warning("Declaration of " & "struct_ma_context" &
            " exists but with different size")
    struct_ma_context
  else:
    struct_ma_context_570426324)
  struct_ma_data_source_node_570426789 = (when declared(
      struct_ma_data_source_node):
    when ownSizeof(struct_ma_data_source_node) !=
        ownSizeof(struct_ma_data_source_node_570426788):
      static :
        warning("Declaration of " & "struct_ma_data_source_node" &
            " exists but with different size")
    struct_ma_data_source_node
  else:
    struct_ma_data_source_node_570426788)
  ma_hishelf_node_570426863 = (when declared(ma_hishelf_node):
    when ownSizeof(ma_hishelf_node) != ownSizeof(ma_hishelf_node_570426862):
      static :
        warning("Declaration of " & "ma_hishelf_node" &
            " exists but with different size")
    ma_hishelf_node
  else:
    ma_hishelf_node_570426862)
  struct_ma_delay_570426091 = (when declared(struct_ma_delay):
    when ownSizeof(struct_ma_delay) != ownSizeof(struct_ma_delay_570426090):
      static :
        warning("Declaration of " & "struct_ma_delay" &
            " exists but with different size")
    struct_ma_delay
  else:
    struct_ma_delay_570426090)
  ma_engine_570426873 = (when declared(ma_engine):
    when ownSizeof(ma_engine) != ownSizeof(ma_engine_570426872):
      static :
        warning("Declaration of " & "ma_engine" &
            " exists but with different size")
    ma_engine
  else:
    ma_engine_570426872)
  ma_engine_node_570426895 = (when declared(ma_engine_node):
    when ownSizeof(ma_engine_node) != ownSizeof(ma_engine_node_570426894):
      static :
        warning("Declaration of " & "ma_engine_node" &
            " exists but with different size")
    ma_engine_node
  else:
    ma_engine_node_570426894)
  ma_allocation_callbacks_570425921 = (when declared(ma_allocation_callbacks):
    when ownSizeof(ma_allocation_callbacks) !=
        ownSizeof(ma_allocation_callbacks_570425920):
      static :
        warning("Declaration of " & "ma_allocation_callbacks" &
            " exists but with different size")
    ma_allocation_callbacks
  else:
    ma_allocation_callbacks_570425920)
  ma_mono_expansion_mode_570426191 = (when declared(ma_mono_expansion_mode):
    when ownSizeof(ma_mono_expansion_mode) != ownSizeof(ma_mono_expansion_mode_570426190):
      static :
        warning("Declaration of " & "ma_mono_expansion_mode" &
            " exists but with different size")
    ma_mono_expansion_mode
  else:
    ma_mono_expansion_mode_570426190)
  ma_device_config_coreaudio_570426389 = (when declared(
      ma_device_config_coreaudio):
    when ownSizeof(ma_device_config_coreaudio) !=
        ownSizeof(ma_device_config_coreaudio_570426388):
      static :
        warning("Declaration of " & "ma_device_config_coreaudio" &
            " exists but with different size")
    ma_device_config_coreaudio
  else:
    ma_device_config_coreaudio_570426388)
  ma_context_config_jack_570426409 = (when declared(ma_context_config_jack):
    when ownSizeof(ma_context_config_jack) != ownSizeof(ma_context_config_jack_570426408):
      static :
        warning("Declaration of " & "ma_context_config_jack" &
            " exists but with different size")
    ma_context_config_jack
  else:
    ma_context_config_jack_570426408)
  ma_encoder_seek_proc_570426647 = (when declared(ma_encoder_seek_proc):
    when ownSizeof(ma_encoder_seek_proc) != ownSizeof(ma_encoder_seek_proc_570426646):
      static :
        warning("Declaration of " & "ma_encoder_seek_proc" &
            " exists but with different size")
    ma_encoder_seek_proc
  else:
    ma_encoder_seek_proc_570426646)
  ma_lcg_570425925 = (when declared(ma_lcg):
    when ownSizeof(ma_lcg) != ownSizeof(ma_lcg_570425924):
      static :
        warning("Declaration of " & "ma_lcg" & " exists but with different size")
    ma_lcg
  else:
    ma_lcg_570425924)
  ma_job_queue_570426321 = (when declared(ma_job_queue):
    when ownSizeof(ma_job_queue) != ownSizeof(ma_job_queue_570426320):
      static :
        warning("Declaration of " & "ma_job_queue" &
            " exists but with different size")
    ma_job_queue
  else:
    ma_job_queue_570426320)
  enum_ma_ios_session_category_option_570426379 = (when declared(
      enum_ma_ios_session_category_option):
    when ownSizeof(enum_ma_ios_session_category_option) !=
        ownSizeof(enum_ma_ios_session_category_option_570426378):
      static :
        warning("Declaration of " & "enum_ma_ios_session_category_option" &
            " exists but with different size")
    enum_ma_ios_session_category_option
  else:
    enum_ma_ios_session_category_option_570426378)
  ma_encoder_write_pcm_frames_proc_570426653 = (when declared(
      ma_encoder_write_pcm_frames_proc):
    when ownSizeof(ma_encoder_write_pcm_frames_proc) !=
        ownSizeof(ma_encoder_write_pcm_frames_proc_570426652):
      static :
        warning("Declaration of " & "ma_encoder_write_pcm_frames_proc" &
            " exists but with different size")
    ma_encoder_write_pcm_frames_proc
  else:
    ma_encoder_write_pcm_frames_proc_570426652)
  ma_default_vfs_570426607 = (when declared(ma_default_vfs):
    when ownSizeof(ma_default_vfs) != ownSizeof(ma_default_vfs_570426606):
      static :
        warning("Declaration of " & "ma_default_vfs" &
            " exists but with different size")
    ma_default_vfs
  else:
    ma_default_vfs_570426606)
  ma_resource_manager_data_buffer_570426699 = (when declared(
      ma_resource_manager_data_buffer):
    when ownSizeof(ma_resource_manager_data_buffer) !=
        ownSizeof(ma_resource_manager_data_buffer_570426698):
      static :
        warning("Declaration of " & "ma_resource_manager_data_buffer" &
            " exists but with different size")
    ma_resource_manager_data_buffer
  else:
    ma_resource_manager_data_buffer_570426698)
  struct_ma_delay_node_config_570426865 = (when declared(
      struct_ma_delay_node_config):
    when ownSizeof(struct_ma_delay_node_config) !=
        ownSizeof(struct_ma_delay_node_config_570426864):
      static :
        warning("Declaration of " & "struct_ma_delay_node_config" &
            " exists but with different size")
    struct_ma_delay_node_config
  else:
    struct_ma_delay_node_config_570426864)
  struct_ma_resampler_config_570426169 = (when declared(
      struct_ma_resampler_config):
    when ownSizeof(struct_ma_resampler_config) !=
        ownSizeof(struct_ma_resampler_config_570426168):
      static :
        warning("Declaration of " & "struct_ma_resampler_config" &
            " exists but with different size")
    struct_ma_resampler_config
  else:
    struct_ma_resampler_config_570426168)
  ma_linear_resampler_config_570426161 = (when declared(
      ma_linear_resampler_config):
    when ownSizeof(ma_linear_resampler_config) !=
        ownSizeof(ma_linear_resampler_config_570426160):
      static :
        warning("Declaration of " & "ma_linear_resampler_config" &
            " exists but with different size")
    ma_linear_resampler_config
  else:
    ma_linear_resampler_config_570426160)
  ma_lpf1_570425995 = (when declared(ma_lpf1):
    when ownSizeof(ma_lpf1) != ownSizeof(ma_lpf1_570425994):
      static :
        warning("Declaration of " & "ma_lpf1" &
            " exists but with different size")
    ma_lpf1
  else:
    ma_lpf1_570425994)
  union_ma_device_op_params_570426535 = (when declared(union_ma_device_op_params):
    when ownSizeof(union_ma_device_op_params) !=
        ownSizeof(union_ma_device_op_params_570426534):
      static :
        warning("Declaration of " & "union_ma_device_op_params" &
            " exists but with different size")
    union_ma_device_op_params
  else:
    union_ma_device_op_params_570426534)
  enum_ma_dither_mode_570425892 = (when declared(enum_ma_dither_mode):
    when ownSizeof(enum_ma_dither_mode) != ownSizeof(enum_ma_dither_mode_570425891):
      static :
        warning("Declaration of " & "enum_ma_dither_mode" &
            " exists but with different size")
    enum_ma_dither_mode
  else:
    enum_ma_dither_mode_570425891)
  ma_context_config_audio4_570426425 = (when declared(ma_context_config_audio4):
    when ownSizeof(ma_context_config_audio4) !=
        ownSizeof(ma_context_config_audio4_570426424):
      static :
        warning("Declaration of " & "ma_context_config_audio4" &
            " exists but with different size")
    ma_context_config_audio4
  else:
    ma_context_config_audio4_570426424)
  enum_ma_log_level_570425870 = (when declared(enum_ma_log_level):
    when ownSizeof(enum_ma_log_level) != ownSizeof(enum_ma_log_level_570425869):
      static :
        warning("Declaration of " & "enum_ma_log_level" &
            " exists but with different size")
    enum_ma_log_level
  else:
    enum_ma_log_level_570425869)
  struct_ma_device_job_thread_570426523 = (when declared(
      struct_ma_device_job_thread):
    when ownSizeof(struct_ma_device_job_thread) !=
        ownSizeof(struct_ma_device_job_thread_570426522):
      static :
        warning("Declaration of " & "struct_ma_device_job_thread" &
            " exists but with different size")
    struct_ma_device_job_thread
  else:
    struct_ma_device_job_thread_570426522)
  struct_ma_log_callback_570425967 = (when declared(struct_ma_log_callback):
    when ownSizeof(struct_ma_log_callback) != ownSizeof(struct_ma_log_callback_570425966):
      static :
        warning("Declaration of " & "struct_ma_log_callback" &
            " exists but with different size")
    struct_ma_log_callback
  else:
    struct_ma_log_callback_570425966)
  ma_peak2_570426065 = (when declared(ma_peak2):
    when ownSizeof(ma_peak2) != ownSizeof(ma_peak2_570426064):
      static :
        warning("Declaration of " & "ma_peak2" &
            " exists but with different size")
    ma_peak2
  else:
    ma_peak2_570426064)
  ma_sound_inlined_570426905 = (when declared(ma_sound_inlined):
    when ownSizeof(ma_sound_inlined) != ownSizeof(ma_sound_inlined_570426904):
      static :
        warning("Declaration of " & "ma_sound_inlined" &
            " exists but with different size")
    ma_sound_inlined
  else:
    ma_sound_inlined_570426904)
  struct_ma_vec3f_570426123 = (when declared(struct_ma_vec3f):
    when ownSizeof(struct_ma_vec3f) != ownSizeof(struct_ma_vec3f_570426122):
      static :
        warning("Declaration of " & "struct_ma_vec3f" &
            " exists but with different size")
    struct_ma_vec3f
  else:
    struct_ma_vec3f_570426122)
  ma_device_job_thread_config_570426521 = (when declared(
      ma_device_job_thread_config):
    when ownSizeof(ma_device_job_thread_config) !=
        ownSizeof(ma_device_job_thread_config_570426520):
      static :
        warning("Declaration of " & "ma_device_job_thread_config" &
            " exists but with different size")
    ma_device_job_thread_config
  else:
    ma_device_job_thread_config_570426520)
  ma_encoder_570426641 = (when declared(ma_encoder):
    when ownSizeof(ma_encoder) != ownSizeof(ma_encoder_570426640):
      static :
        warning("Declaration of " & "ma_encoder" &
            " exists but with different size")
    ma_encoder
  else:
    ma_encoder_570426640)
  ma_delay_node_config_570426867 = (when declared(ma_delay_node_config):
    when ownSizeof(ma_delay_node_config) != ownSizeof(ma_delay_node_config_570426866):
      static :
        warning("Declaration of " & "ma_delay_node_config" &
            " exists but with different size")
    ma_delay_node_config
  else:
    ma_delay_node_config_570426866)
  enum_ma_job_type_570426305 = (when declared(enum_ma_job_type):
    when ownSizeof(enum_ma_job_type) != ownSizeof(enum_ma_job_type_570426304):
      static :
        warning("Declaration of " & "enum_ma_job_type" &
            " exists but with different size")
    enum_ma_job_type
  else:
    enum_ma_job_type_570426304)
  enum_ma_aaudio_allowed_capture_policy_570426451 = (when declared(
      enum_ma_aaudio_allowed_capture_policy):
    when ownSizeof(enum_ma_aaudio_allowed_capture_policy) !=
        ownSizeof(enum_ma_aaudio_allowed_capture_policy_570426450):
      static :
        warning("Declaration of " & "enum_ma_aaudio_allowed_capture_policy" &
            " exists but with different size")
    enum_ma_aaudio_allowed_capture_policy
  else:
    enum_ma_aaudio_allowed_capture_policy_570426450)
  enum_ma_aaudio_usage_570426439 = (when declared(enum_ma_aaudio_usage):
    when ownSizeof(enum_ma_aaudio_usage) != ownSizeof(enum_ma_aaudio_usage_570426438):
      static :
        warning("Declaration of " & "enum_ma_aaudio_usage" &
            " exists but with different size")
    enum_ma_aaudio_usage
  else:
    enum_ma_aaudio_usage_570426438)
  ma_webaudio_latency_hint_570426485 = (when declared(ma_webaudio_latency_hint):
    when ownSizeof(ma_webaudio_latency_hint) !=
        ownSizeof(ma_webaudio_latency_hint_570426484):
      static :
        warning("Declaration of " & "ma_webaudio_latency_hint" &
            " exists but with different size")
    ma_webaudio_latency_hint
  else:
    ma_webaudio_latency_hint_570426484)
  ma_spatializer_listener_570426149 = (when declared(ma_spatializer_listener):
    when ownSizeof(ma_spatializer_listener) !=
        ownSizeof(ma_spatializer_listener_570426148):
      static :
        warning("Declaration of " & "ma_spatializer_listener" &
            " exists but with different size")
    ma_spatializer_listener
  else:
    ma_spatializer_listener_570426148)
  struct_ma_device_config_alsa_570426403 = (when declared(
      struct_ma_device_config_alsa):
    when ownSizeof(struct_ma_device_config_alsa) !=
        ownSizeof(struct_ma_device_config_alsa_570426402):
      static :
        warning("Declaration of " & "struct_ma_device_config_alsa" &
            " exists but with different size")
    struct_ma_device_config_alsa
  else:
    struct_ma_device_config_alsa_570426402)
  ma_device_op_570426541 = (when declared(ma_device_op):
    when ownSizeof(ma_device_op) != ownSizeof(ma_device_op_570426540):
      static :
        warning("Declaration of " & "ma_device_op" &
            " exists but with different size")
    ma_device_op
  else:
    ma_device_op_570426540)
  struct_ma_data_source_node_config_570426785 = (when declared(
      struct_ma_data_source_node_config):
    when ownSizeof(struct_ma_data_source_node_config) !=
        ownSizeof(struct_ma_data_source_node_config_570426784):
      static :
        warning("Declaration of " & "struct_ma_data_source_node_config" &
            " exists but with different size")
    struct_ma_data_source_node_config
  else:
    struct_ma_data_source_node_config_570426784)
  ma_bpf_node_config_570426827 = (when declared(ma_bpf_node_config):
    when ownSizeof(ma_bpf_node_config) != ownSizeof(ma_bpf_node_config_570426826):
      static :
        warning("Declaration of " & "ma_bpf_node_config" &
            " exists but with different size")
    ma_bpf_node_config
  else:
    ma_bpf_node_config_570426826)
  ma_device_notification_proc_570426555 = (when declared(
      ma_device_notification_proc):
    when ownSizeof(ma_device_notification_proc) !=
        ownSizeof(ma_device_notification_proc_570426554):
      static :
        warning("Declaration of " & "ma_device_notification_proc" &
            " exists but with different size")
    ma_device_notification_proc
  else:
    ma_device_notification_proc_570426554)
  struct_ma_context_config_alsa_570426399 = (when declared(
      struct_ma_context_config_alsa):
    when ownSizeof(struct_ma_context_config_alsa) !=
        ownSizeof(struct_ma_context_config_alsa_570426398):
      static :
        warning("Declaration of " & "struct_ma_context_config_alsa" &
            " exists but with different size")
    struct_ma_context_config_alsa
  else:
    struct_ma_context_config_alsa_570426398)
  ma_node_vtable_570426763 = (when declared(ma_node_vtable):
    when ownSizeof(ma_node_vtable) != ownSizeof(ma_node_vtable_570426762):
      static :
        warning("Declaration of " & "ma_node_vtable" &
            " exists but with different size")
    ma_node_vtable
  else:
    ma_node_vtable_570426762)
  struct_ma_device_config_null_570426499 = (when declared(
      struct_ma_device_config_null):
    when ownSizeof(struct_ma_device_config_null) !=
        ownSizeof(struct_ma_device_config_null_570426498):
      static :
        warning("Declaration of " & "struct_ma_device_config_null" &
            " exists but with different size")
    struct_ma_device_config_null
  else:
    struct_ma_device_config_null_570426498)
  ma_waveform_type_570426661 = (when declared(ma_waveform_type):
    when ownSizeof(ma_waveform_type) != ownSizeof(ma_waveform_type_570426660):
      static :
        warning("Declaration of " & "ma_waveform_type" &
            " exists but with different size")
    ma_waveform_type
  else:
    ma_waveform_type_570426660)
  enum_ma_aaudio_performance_mode_570426455 = (when declared(
      enum_ma_aaudio_performance_mode):
    when ownSizeof(enum_ma_aaudio_performance_mode) !=
        ownSizeof(enum_ma_aaudio_performance_mode_570426454):
      static :
        warning("Declaration of " & "enum_ma_aaudio_performance_mode" &
            " exists but with different size")
    enum_ma_aaudio_performance_mode
  else:
    enum_ma_aaudio_performance_mode_570426454)
  ma_bpf_node_570426831 = (when declared(ma_bpf_node):
    when ownSizeof(ma_bpf_node) != ownSizeof(ma_bpf_node_570426830):
      static :
        warning("Declaration of " & "ma_bpf_node" &
            " exists but with different size")
    ma_bpf_node
  else:
    ma_bpf_node_570426830)
  ma_slot_allocator_config_570426289 = (when declared(ma_slot_allocator_config):
    when ownSizeof(ma_slot_allocator_config) !=
        ownSizeof(ma_slot_allocator_config_570426288):
      static :
        warning("Declaration of " & "ma_slot_allocator_config" &
            " exists but with different size")
    ma_slot_allocator_config
  else:
    ma_slot_allocator_config_570426288)
  struct_ma_loshelf2_config_570426067 = (when declared(struct_ma_loshelf2_config):
    when ownSizeof(struct_ma_loshelf2_config) !=
        ownSizeof(struct_ma_loshelf2_config_570426066):
      static :
        warning("Declaration of " & "struct_ma_loshelf2_config" &
            " exists but with different size")
    struct_ma_loshelf2_config
  else:
    struct_ma_loshelf2_config_570426066)
  ma_device_config_opensl_570426481 = (when declared(ma_device_config_opensl):
    when ownSizeof(ma_device_config_opensl) !=
        ownSizeof(ma_device_config_opensl_570426480):
      static :
        warning("Declaration of " & "ma_device_config_opensl" &
            " exists but with different size")
    ma_device_config_opensl
  else:
    ma_device_config_opensl_570426480)
  struct_ma_lcg_570425923 = (when declared(struct_ma_lcg):
    when ownSizeof(struct_ma_lcg) != ownSizeof(struct_ma_lcg_570425922):
      static :
        warning("Declaration of " & "struct_ma_lcg" &
            " exists but with different size")
    struct_ma_lcg
  else:
    struct_ma_lcg_570425922)
  ma_atomic_float_570425941 = (when declared(ma_atomic_float):
    when ownSizeof(ma_atomic_float) != ownSizeof(ma_atomic_float_570425940):
      static :
        warning("Declaration of " & "ma_atomic_float" &
            " exists but with different size")
    ma_atomic_float
  else:
    ma_atomic_float_570425940)
  struct_ma_data_converter_570426209 = (when declared(struct_ma_data_converter):
    when ownSizeof(struct_ma_data_converter) !=
        ownSizeof(struct_ma_data_converter_570426208):
      static :
        warning("Declaration of " & "struct_ma_data_converter" &
            " exists but with different size")
    struct_ma_data_converter
  else:
    struct_ma_data_converter_570426208)
  struct_ma_biquad_node_config_570426801 = (when declared(
      struct_ma_biquad_node_config):
    when ownSizeof(struct_ma_biquad_node_config) !=
        ownSizeof(struct_ma_biquad_node_config_570426800):
      static :
        warning("Declaration of " & "struct_ma_biquad_node_config" &
            " exists but with different size")
    struct_ma_biquad_node_config
  else:
    struct_ma_biquad_node_config_570426800)
  struct_ma_delay_node_570426869 = (when declared(struct_ma_delay_node):
    when ownSizeof(struct_ma_delay_node) != ownSizeof(struct_ma_delay_node_570426868):
      static :
        warning("Declaration of " & "struct_ma_delay_node" &
            " exists but with different size")
    struct_ma_delay_node
  else:
    struct_ma_delay_node_570426868)
  struct_ma_context_config_opensl_570426475 = (when declared(
      struct_ma_context_config_opensl):
    when ownSizeof(struct_ma_context_config_opensl) !=
        ownSizeof(struct_ma_context_config_opensl_570426474):
      static :
        warning("Declaration of " & "struct_ma_context_config_opensl" &
            " exists but with different size")
    struct_ma_context_config_opensl
  else:
    struct_ma_context_config_opensl_570426474)
  struct_ma_device_descriptor_570426341 = (when declared(
      struct_ma_device_descriptor):
    when ownSizeof(struct_ma_device_descriptor) !=
        ownSizeof(struct_ma_device_descriptor_570426340):
      static :
        warning("Declaration of " & "struct_ma_device_descriptor" &
            " exists but with different size")
    struct_ma_device_descriptor
  else:
    struct_ma_device_descriptor_570426340)
  ma_hpf_570426029 = (when declared(ma_hpf):
    when ownSizeof(ma_hpf) != ownSizeof(ma_hpf_570426028):
      static :
        warning("Declaration of " & "ma_hpf" & " exists but with different size")
    ma_hpf
  else:
    ma_hpf_570426028)
  ma_noise_type_570426681 = (when declared(ma_noise_type):
    when ownSizeof(ma_noise_type) != ownSizeof(ma_noise_type_570426680):
      static :
        warning("Declaration of " & "ma_noise_type" &
            " exists but with different size")
    ma_noise_type
  else:
    ma_noise_type_570426680)
  ma_stream_format_570425886 = (when declared(ma_stream_format):
    when ownSizeof(ma_stream_format) != ownSizeof(ma_stream_format_570425885):
      static :
        warning("Declaration of " & "ma_stream_format" &
            " exists but with different size")
    ma_stream_format
  else:
    ma_stream_format_570425885)
  ma_hishelf_config_570426081 = (when declared(ma_hishelf_config):
    when ownSizeof(ma_hishelf_config) != ownSizeof(ma_hishelf_config_570426080):
      static :
        warning("Declaration of " & "ma_hishelf_config" &
            " exists but with different size")
    ma_hishelf_config
  else:
    ma_hishelf_config_570426080)
  enum_ma_mono_expansion_mode_570426189 = (when declared(
      enum_ma_mono_expansion_mode):
    when ownSizeof(enum_ma_mono_expansion_mode) !=
        ownSizeof(enum_ma_mono_expansion_mode_570426188):
      static :
        warning("Declaration of " & "enum_ma_mono_expansion_mode" &
            " exists but with different size")
    enum_ma_mono_expansion_mode
  else:
    enum_ma_mono_expansion_mode_570426188)
  ma_sound_group_570426911 = (when declared(ma_sound_group):
    when ownSizeof(ma_sound_group) != ownSizeof(ma_sound_group_570426910):
      static :
        warning("Declaration of " & "ma_sound_group" &
            " exists but with different size")
    ma_sound_group
  else:
    ma_sound_group_570426910)
  ma_paged_audio_buffer_page_570426241 = (when declared(
      ma_paged_audio_buffer_page):
    when ownSizeof(ma_paged_audio_buffer_page) !=
        ownSizeof(ma_paged_audio_buffer_page_570426240):
      static :
        warning("Declaration of " & "ma_paged_audio_buffer_page" &
            " exists but with different size")
    ma_paged_audio_buffer_page
  else:
    ma_paged_audio_buffer_page_570426240)
  wchar_t_570426309 = (when declared(wchar_t):
    when ownSizeof(wchar_t) != ownSizeof(wchar_t_570426308):
      static :
        warning("Declaration of " & "wchar_t" &
            " exists but with different size")
    wchar_t
  else:
    wchar_t_570426308)
  struct_ma_slot_allocator_group_570426291 = (when declared(
      struct_ma_slot_allocator_group):
    when ownSizeof(struct_ma_slot_allocator_group) !=
        ownSizeof(struct_ma_slot_allocator_group_570426290):
      static :
        warning("Declaration of " & "struct_ma_slot_allocator_group" &
            " exists but with different size")
    struct_ma_slot_allocator_group
  else:
    struct_ma_slot_allocator_group_570426290)
  ma_seek_origin_570426595 = (when declared(ma_seek_origin):
    when ownSizeof(ma_seek_origin) != ownSizeof(ma_seek_origin_570426594):
      static :
        warning("Declaration of " & "ma_seek_origin" &
            " exists but with different size")
    ma_seek_origin
  else:
    ma_seek_origin_570426594)
  ma_biquad_node_config_570426803 = (when declared(ma_biquad_node_config):
    when ownSizeof(ma_biquad_node_config) != ownSizeof(ma_biquad_node_config_570426802):
      static :
        warning("Declaration of " & "ma_biquad_node_config" &
            " exists but with different size")
    ma_biquad_node_config
  else:
    ma_biquad_node_config_570426802)
  ma_node_base_570426777 = (when declared(ma_node_base):
    when ownSizeof(ma_node_base) != ownSizeof(ma_node_base_570426776):
      static :
        warning("Declaration of " & "ma_node_base" &
            " exists but with different size")
    ma_node_base
  else:
    ma_node_base_570426776)
  ma_device_config_null_570426501 = (when declared(ma_device_config_null):
    when ownSizeof(ma_device_config_null) != ownSizeof(ma_device_config_null_570426500):
      static :
        warning("Declaration of " & "ma_device_config_null" &
            " exists but with different size")
    ma_device_config_null
  else:
    ma_device_config_null_570426500)
  ma_attenuation_model_570426133 = (when declared(ma_attenuation_model):
    when ownSizeof(ma_attenuation_model) != ownSizeof(ma_attenuation_model_570426132):
      static :
        warning("Declaration of " & "ma_attenuation_model" &
            " exists but with different size")
    ma_attenuation_model
  else:
    ma_attenuation_model_570426132)
  ma_ios_session_category_option_570426381 = (when declared(
      ma_ios_session_category_option):
    when ownSizeof(ma_ios_session_category_option) !=
        ownSizeof(ma_ios_session_category_option_570426380):
      static :
        warning("Declaration of " & "ma_ios_session_category_option" &
            " exists but with different size")
    ma_ios_session_category_option
  else:
    ma_ios_session_category_option_570426380)
  ma_engine_config_570426917 = (when declared(ma_engine_config):
    when ownSizeof(ma_engine_config) != ownSizeof(ma_engine_config_570426916):
      static :
        warning("Declaration of " & "ma_engine_config" &
            " exists but with different size")
    ma_engine_config
  else:
    ma_engine_config_570426916)
  ma_hpf2_570426021 = (when declared(ma_hpf2):
    when ownSizeof(ma_hpf2) != ownSizeof(ma_hpf2_570426020):
      static :
        warning("Declaration of " & "ma_hpf2" &
            " exists but with different size")
    ma_hpf2
  else:
    ma_hpf2_570426020)
  struct_ma_device_config_winmm_570426371 = (when declared(
      struct_ma_device_config_winmm):
    when ownSizeof(struct_ma_device_config_winmm) !=
        ownSizeof(struct_ma_device_config_winmm_570426370):
      static :
        warning("Declaration of " & "struct_ma_device_config_winmm" &
            " exists but with different size")
    struct_ma_device_config_winmm
  else:
    struct_ma_device_config_winmm_570426370)
  ma_resample_algorithm_570426179 = (when declared(ma_resample_algorithm):
    when ownSizeof(ma_resample_algorithm) != ownSizeof(ma_resample_algorithm_570426178):
      static :
        warning("Declaration of " & "ma_resample_algorithm" &
            " exists but with different size")
    ma_resample_algorithm
  else:
    ma_resample_algorithm_570426178)
  struct_ma_device_config_wasapi_570426355 = (when declared(
      struct_ma_device_config_wasapi):
    when ownSizeof(struct_ma_device_config_wasapi) !=
        ownSizeof(struct_ma_device_config_wasapi_570426354):
      static :
        warning("Declaration of " & "struct_ma_device_config_wasapi" &
            " exists but with different size")
    struct_ma_device_config_wasapi
  else:
    struct_ma_device_config_wasapi_570426354)
  ma_uint8_570425826 = (when declared(ma_uint8):
    when ownSizeof(ma_uint8) != ownSizeof(ma_uint8_570425825):
      static :
        warning("Declaration of " & "ma_uint8" &
            " exists but with different size")
    ma_uint8
  else:
    ma_uint8_570425825)
  struct_ma_log_570425971 = (when declared(struct_ma_log):
    when ownSizeof(struct_ma_log) != ownSizeof(struct_ma_log_570425970):
      static :
        warning("Declaration of " & "struct_ma_log" &
            " exists but with different size")
    struct_ma_log
  else:
    struct_ma_log_570425970)
  ma_audio_buffer_570426239 = (when declared(ma_audio_buffer):
    when ownSizeof(ma_audio_buffer) != ownSizeof(ma_audio_buffer_570426238):
      static :
        warning("Declaration of " & "ma_audio_buffer" &
            " exists but with different size")
    ma_audio_buffer
  else:
    ma_audio_buffer_570426238)
  struct_ma_noise_config_570426683 = (when declared(struct_ma_noise_config):
    when ownSizeof(struct_ma_noise_config) != ownSizeof(struct_ma_noise_config_570426682):
      static :
        warning("Declaration of " & "struct_ma_noise_config" &
            " exists but with different size")
    struct_ma_noise_config
  else:
    struct_ma_noise_config_570426682)
  enum_ma_standard_sample_rate_570425900 = (when declared(
      enum_ma_standard_sample_rate):
    when ownSizeof(enum_ma_standard_sample_rate) !=
        ownSizeof(enum_ma_standard_sample_rate_570425899):
      static :
        warning("Declaration of " & "enum_ma_standard_sample_rate" &
            " exists but with different size")
    enum_ma_standard_sample_rate
  else:
    enum_ma_standard_sample_rate_570425899)
  ma_noise_570426689 = (when declared(ma_noise):
    when ownSizeof(ma_noise) != ownSizeof(ma_noise_570426688):
      static :
        warning("Declaration of " & "ma_noise" &
            " exists but with different size")
    ma_noise
  else:
    ma_noise_570426688)
  struct_ma_atomic_float_570425939 = (when declared(struct_ma_atomic_float):
    when ownSizeof(struct_ma_atomic_float) != ownSizeof(struct_ma_atomic_float_570425938):
      static :
        warning("Declaration of " & "struct_ma_atomic_float" &
            " exists but with different size")
    struct_ma_atomic_float
  else:
    struct_ma_atomic_float_570425938)
  ma_wchar_win32_570425868 = (when declared(ma_wchar_win32):
    when ownSizeof(ma_wchar_win32) != ownSizeof(ma_wchar_win32_570425867):
      static :
        warning("Declaration of " & "ma_wchar_win32" &
            " exists but with different size")
    ma_wchar_win32
  else:
    ma_wchar_win32_570425867)
  struct_ma_engine_570426875 = (when declared(struct_ma_engine):
    when ownSizeof(struct_ma_engine) != ownSizeof(struct_ma_engine_570426874):
      static :
        warning("Declaration of " & "struct_ma_engine" &
            " exists but with different size")
    struct_ma_engine
  else:
    struct_ma_engine_570426874)
  struct_ma_loshelf_node_570426853 = (when declared(struct_ma_loshelf_node):
    when ownSizeof(struct_ma_loshelf_node) != ownSizeof(struct_ma_loshelf_node_570426852):
      static :
        warning("Declaration of " & "struct_ma_loshelf_node" &
            " exists but with different size")
    struct_ma_loshelf_node
  else:
    struct_ma_loshelf_node_570426852)
  enum_ma_device_type_570426559 = (when declared(enum_ma_device_type):
    when ownSizeof(enum_ma_device_type) != ownSizeof(enum_ma_device_type_570426558):
      static :
        warning("Declaration of " & "enum_ma_device_type" &
            " exists but with different size")
    enum_ma_device_type
  else:
    enum_ma_device_type_570426558)
  struct_ma_sound_config_570426901 = (when declared(struct_ma_sound_config):
    when ownSizeof(struct_ma_sound_config) != ownSizeof(struct_ma_sound_config_570426900):
      static :
        warning("Declaration of " & "struct_ma_sound_config" &
            " exists but with different size")
    struct_ma_sound_config
  else:
    struct_ma_sound_config_570426900)
  ma_atomic_vec3f_570426129 = (when declared(ma_atomic_vec3f):
    when ownSizeof(ma_atomic_vec3f) != ownSizeof(ma_atomic_vec3f_570426128):
      static :
        warning("Declaration of " & "ma_atomic_vec3f" &
            " exists but with different size")
    ma_atomic_vec3f
  else:
    ma_atomic_vec3f_570426128)
  struct_ma_hishelf2_config_570426077 = (when declared(struct_ma_hishelf2_config):
    when ownSizeof(struct_ma_hishelf2_config) !=
        ownSizeof(struct_ma_hishelf2_config_570426076):
      static :
        warning("Declaration of " & "struct_ma_hishelf2_config" &
            " exists but with different size")
    struct_ma_hishelf2_config
  else:
    struct_ma_hishelf2_config_570426076)
  struct_ma_fader_config_570426115 = (when declared(struct_ma_fader_config):
    when ownSizeof(struct_ma_fader_config) != ownSizeof(struct_ma_fader_config_570426114):
      static :
        warning("Declaration of " & "struct_ma_fader_config" &
            " exists but with different size")
    struct_ma_fader_config
  else:
    struct_ma_fader_config_570426114)
  ma_standard_channel_map_570425917 = (when declared(ma_standard_channel_map):
    when ownSizeof(ma_standard_channel_map) !=
        ownSizeof(ma_standard_channel_map_570425916):
      static :
        warning("Declaration of " & "ma_standard_channel_map" &
            " exists but with different size")
    ma_standard_channel_map
  else:
    ma_standard_channel_map_570425916)
  struct_ma_node_config_570426765 = (when declared(struct_ma_node_config):
    when ownSizeof(struct_ma_node_config) != ownSizeof(struct_ma_node_config_570426764):
      static :
        warning("Declaration of " & "struct_ma_node_config" &
            " exists but with different size")
    struct_ma_node_config
  else:
    struct_ma_node_config_570426764)
  enum_ma_webaudio_latency_hint_570426483 = (when declared(
      enum_ma_webaudio_latency_hint):
    when ownSizeof(enum_ma_webaudio_latency_hint) !=
        ownSizeof(enum_ma_webaudio_latency_hint_570426482):
      static :
        warning("Declaration of " & "enum_ma_webaudio_latency_hint" &
            " exists but with different size")
    enum_ma_webaudio_latency_hint
  else:
    enum_ma_webaudio_latency_hint_570426482)
  ma_vec3f_570426125 = (when declared(ma_vec3f):
    when ownSizeof(ma_vec3f) != ownSizeof(ma_vec3f_570426124):
      static :
        warning("Declaration of " & "ma_vec3f" &
            " exists but with different size")
    ma_vec3f
  else:
    ma_vec3f_570426124)
  struct_ma_resource_manager_data_supply_570426735 = (when declared(
      struct_ma_resource_manager_data_supply):
    when ownSizeof(struct_ma_resource_manager_data_supply) !=
        ownSizeof(struct_ma_resource_manager_data_supply_570426734):
      static :
        warning("Declaration of " & "struct_ma_resource_manager_data_supply" &
            " exists but with different size")
    struct_ma_resource_manager_data_supply
  else:
    struct_ma_resource_manager_data_supply_570426734)
  ma_event_570425959 = (when declared(ma_event):
    when ownSizeof(ma_event) != ownSizeof(ma_event_570425958):
      static :
        warning("Declaration of " & "ma_event" &
            " exists but with different size")
    ma_event
  else:
    ma_event_570425958)
  ma_bpf_config_570426041 = (when declared(ma_bpf_config):
    when ownSizeof(ma_bpf_config) != ownSizeof(ma_bpf_config_570426040):
      static :
        warning("Declaration of " & "ma_bpf_config" &
            " exists but with different size")
    ma_bpf_config
  else:
    ma_bpf_config_570426040)
  enum_ma_pan_mode_570426103 = (when declared(enum_ma_pan_mode):
    when ownSizeof(enum_ma_pan_mode) != ownSizeof(enum_ma_pan_mode_570426102):
      static :
        warning("Declaration of " & "enum_ma_pan_mode" &
            " exists but with different size")
    enum_ma_pan_mode
  else:
    enum_ma_pan_mode_570426102)
  ma_waveform_570426669 = (when declared(ma_waveform):
    when ownSizeof(ma_waveform) != ownSizeof(ma_waveform_570426668):
      static :
        warning("Declaration of " & "ma_waveform" &
            " exists but with different size")
    ma_waveform
  else:
    ma_waveform_570426668)
  ma_open_mode_flags_570426591 = (when declared(ma_open_mode_flags):
    when ownSizeof(ma_open_mode_flags) != ownSizeof(ma_open_mode_flags_570426590):
      static :
        warning("Declaration of " & "ma_open_mode_flags" &
            " exists but with different size")
    ma_open_mode_flags
  else:
    ma_open_mode_flags_570426590)
  struct_ma_lpf_config_570426001 = (when declared(struct_ma_lpf_config):
    when ownSizeof(struct_ma_lpf_config) != ownSizeof(struct_ma_lpf_config_570426000):
      static :
        warning("Declaration of " & "struct_ma_lpf_config" &
            " exists but with different size")
    struct_ma_lpf_config
  else:
    struct_ma_lpf_config_570426000)
  struct_ma_bpf2_570426035 = (when declared(struct_ma_bpf2):
    when ownSizeof(struct_ma_bpf2) != ownSizeof(struct_ma_bpf2_570426034):
      static :
        warning("Declaration of " & "struct_ma_bpf2" &
            " exists but with different size")
    struct_ma_bpf2
  else:
    struct_ma_bpf2_570426034)
  ma_engine_process_proc_570426913 = (when declared(ma_engine_process_proc):
    when ownSizeof(ma_engine_process_proc) != ownSizeof(ma_engine_process_proc_570426912):
      static :
        warning("Declaration of " & "ma_engine_process_proc" &
            " exists but with different size")
    ma_engine_process_proc
  else:
    ma_engine_process_proc_570426912)
  struct_ma_biquad_config_570425979 = (when declared(struct_ma_biquad_config):
    when ownSizeof(struct_ma_biquad_config) !=
        ownSizeof(struct_ma_biquad_config_570425978):
      static :
        warning("Declaration of " & "struct_ma_biquad_config" &
            " exists but with different size")
    struct_ma_biquad_config
  else:
    struct_ma_biquad_config_570425978)
  ma_device_config_jack_570426413 = (when declared(ma_device_config_jack):
    when ownSizeof(ma_device_config_jack) != ownSizeof(ma_device_config_jack_570426412):
      static :
        warning("Declaration of " & "ma_device_config_jack" &
            " exists but with different size")
    ma_device_config_jack
  else:
    ma_device_config_jack_570426412)
  ma_context_config_opensl_570426477 = (when declared(ma_context_config_opensl):
    when ownSizeof(ma_context_config_opensl) !=
        ownSizeof(ma_context_config_opensl_570426476):
      static :
        warning("Declaration of " & "ma_context_config_opensl" &
            " exists but with different size")
    ma_context_config_opensl
  else:
    ma_context_config_opensl_570426476)
  struct_ma_file_info_570426597 = (when declared(struct_ma_file_info):
    when ownSizeof(struct_ma_file_info) != ownSizeof(struct_ma_file_info_570426596):
      static :
        warning("Declaration of " & "struct_ma_file_info" &
            " exists but with different size")
    struct_ma_file_info
  else:
    struct_ma_file_info_570426596)
  struct_ma_sound_notifications_570426897 = (when declared(
      struct_ma_sound_notifications):
    when ownSizeof(struct_ma_sound_notifications) !=
        ownSizeof(struct_ma_sound_notifications_570426896):
      static :
        warning("Declaration of " & "struct_ma_sound_notifications" &
            " exists but with different size")
    struct_ma_sound_notifications
  else:
    struct_ma_sound_notifications_570426896)
  ma_data_converter_config_570426203 = (when declared(ma_data_converter_config):
    when ownSizeof(ma_data_converter_config) !=
        ownSizeof(ma_data_converter_config_570426202):
      static :
        warning("Declaration of " & "ma_data_converter_config" &
            " exists but with different size")
    ma_data_converter_config
  else:
    ma_data_converter_config_570426202)
  struct_ma_bpf_config_570426039 = (when declared(struct_ma_bpf_config):
    when ownSizeof(struct_ma_bpf_config) != ownSizeof(struct_ma_bpf_config_570426038):
      static :
        warning("Declaration of " & "struct_ma_bpf_config" &
            " exists but with different size")
    struct_ma_bpf_config
  else:
    struct_ma_bpf_config_570426038)
  union_ma_timer_570426567 = (when declared(union_ma_timer):
    when ownSizeof(union_ma_timer) != ownSizeof(union_ma_timer_570426566):
      static :
        warning("Declaration of " & "union_ma_timer" &
            " exists but with different size")
    union_ma_timer
  else:
    union_ma_timer_570426566)
  ma_linear_resampler_570426165 = (when declared(ma_linear_resampler):
    when ownSizeof(ma_linear_resampler) != ownSizeof(ma_linear_resampler_570426164):
      static :
        warning("Declaration of " & "ma_linear_resampler" &
            " exists but with different size")
    ma_linear_resampler
  else:
    ma_linear_resampler_570426164)
  ma_context_config_alsa_570426401 = (when declared(ma_context_config_alsa):
    when ownSizeof(ma_context_config_alsa) != ownSizeof(ma_context_config_alsa_570426400):
      static :
        warning("Declaration of " & "ma_context_config_alsa" &
            " exists but with different size")
    ma_context_config_alsa
  else:
    ma_context_config_alsa_570426400)
  struct_ma_device_op_570426539 = (when declared(struct_ma_device_op):
    when ownSizeof(struct_ma_device_op) != ownSizeof(struct_ma_device_op_570426538):
      static :
        warning("Declaration of " & "struct_ma_device_op" &
            " exists but with different size")
    struct_ma_device_op
  else:
    struct_ma_device_op_570426538)
  struct_ma_spatializer_listener_570426147 = (when declared(
      struct_ma_spatializer_listener):
    when ownSizeof(struct_ma_spatializer_listener) !=
        ownSizeof(struct_ma_spatializer_listener_570426146):
      static :
        warning("Declaration of " & "struct_ma_spatializer_listener" &
            " exists but with different size")
    struct_ma_spatializer_listener
  else:
    struct_ma_spatializer_listener_570426146)
  enum_ma_opensl_recording_preset_570426471 = (when declared(
      enum_ma_opensl_recording_preset):
    when ownSizeof(enum_ma_opensl_recording_preset) !=
        ownSizeof(enum_ma_opensl_recording_preset_570426470):
      static :
        warning("Declaration of " & "enum_ma_opensl_recording_preset" &
            " exists but with different size")
    enum_ma_opensl_recording_preset
  else:
    enum_ma_opensl_recording_preset_570426470)
  enum_ma_attenuation_model_570426131 = (when declared(enum_ma_attenuation_model):
    when ownSizeof(enum_ma_attenuation_model) !=
        ownSizeof(enum_ma_attenuation_model_570426130):
      static :
        warning("Declaration of " & "enum_ma_attenuation_model" &
            " exists but with different size")
    enum_ma_attenuation_model
  else:
    enum_ma_attenuation_model_570426130)
  struct_ma_slot_allocator_570426295 = (when declared(struct_ma_slot_allocator):
    when ownSizeof(struct_ma_slot_allocator) !=
        ownSizeof(struct_ma_slot_allocator_570426294):
      static :
        warning("Declaration of " & "struct_ma_slot_allocator" &
            " exists but with different size")
    struct_ma_slot_allocator
  else:
    struct_ma_slot_allocator_570426294)
  ma_spinlock_570425947 = (when declared(ma_spinlock):
    when ownSizeof(ma_spinlock) != ownSizeof(ma_spinlock_570425946):
      static :
        warning("Declaration of " & "ma_spinlock" &
            " exists but with different size")
    ma_spinlock
  else:
    ma_spinlock_570425946)
  ma_notch2_config_570426049 = (when declared(ma_notch2_config):
    when ownSizeof(ma_notch2_config) != ownSizeof(ma_notch2_config_570426048):
      static :
        warning("Declaration of " & "ma_notch2_config" &
            " exists but with different size")
    ma_notch2_config
  else:
    ma_notch2_config_570426048)
  struct_ma_device_config_dsound_570426363 = (when declared(
      struct_ma_device_config_dsound):
    when ownSizeof(struct_ma_device_config_dsound) !=
        ownSizeof(struct_ma_device_config_dsound_570426362):
      static :
        warning("Declaration of " & "struct_ma_device_config_dsound" &
            " exists but with different size")
    struct_ma_device_config_dsound
  else:
    struct_ma_device_config_dsound_570426362)
  ma_decoding_backend_config_570426625 = (when declared(
      ma_decoding_backend_config):
    when ownSizeof(ma_decoding_backend_config) !=
        ownSizeof(ma_decoding_backend_config_570426624):
      static :
        warning("Declaration of " & "ma_decoding_backend_config" &
            " exists but with different size")
    ma_decoding_backend_config
  else:
    ma_decoding_backend_config_570426624)
  struct_darwin_pthread_handler_rec_570426931 = (when declared(
      struct_darwin_pthread_handler_rec):
    when ownSizeof(struct_darwin_pthread_handler_rec) !=
        ownSizeof(struct_darwin_pthread_handler_rec_570426930):
      static :
        warning("Declaration of " & "struct_darwin_pthread_handler_rec" &
            " exists but with different size")
    struct_darwin_pthread_handler_rec
  else:
    struct_darwin_pthread_handler_rec_570426930)
  ma_aaudio_allowed_capture_policy_570426453 = (when declared(
      ma_aaudio_allowed_capture_policy):
    when ownSizeof(ma_aaudio_allowed_capture_policy) !=
        ownSizeof(ma_aaudio_allowed_capture_policy_570426452):
      static :
        warning("Declaration of " & "ma_aaudio_allowed_capture_policy" &
            " exists but with different size")
    ma_aaudio_allowed_capture_policy
  else:
    ma_aaudio_allowed_capture_policy_570426452)
  ma_device_notification_type_570426549 = (when declared(
      ma_device_notification_type):
    when ownSizeof(ma_device_notification_type) !=
        ownSizeof(ma_device_notification_type_570426548):
      static :
        warning("Declaration of " & "ma_device_notification_type" &
            " exists but with different size")
    ma_device_notification_type
  else:
    ma_device_notification_type_570426548)
  struct_ma_hishelf_node_config_570426857 = (when declared(
      struct_ma_hishelf_node_config):
    when ownSizeof(struct_ma_hishelf_node_config) !=
        ownSizeof(struct_ma_hishelf_node_config_570426856):
      static :
        warning("Declaration of " & "struct_ma_hishelf_node_config" &
            " exists but with different size")
    struct_ma_hishelf_node_config
  else:
    struct_ma_hishelf_node_config_570426856)
when not declared(ma_pulsewave):
  type
    ma_pulsewave* = ma_pulsewave_570426676
else:
  static :
    hint("Declaration of " & "ma_pulsewave" & " already exists, not redeclaring")
when not declared(struct_ma_device_op_queue):
  type
    struct_ma_device_op_queue* = struct_ma_device_op_queue_570426542
else:
  static :
    hint("Declaration of " & "struct_ma_device_op_queue" &
        " already exists, not redeclaring")
when not declared(ma_waveform_config):
  type
    ma_waveform_config* = ma_waveform_config_570426664
else:
  static :
    hint("Declaration of " & "ma_waveform_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_resource_manager_data_supply_type):
  type
    enum_ma_resource_manager_data_supply_type* = enum_ma_resource_manager_data_supply_type_570426730
else:
  static :
    hint("Declaration of " & "enum_ma_resource_manager_data_supply_type" &
        " already exists, not redeclaring")
when not declared(struct_ma_data_converter_config):
  type
    struct_ma_data_converter_config* = struct_ma_data_converter_config_570426200
else:
  static :
    hint("Declaration of " & "struct_ma_data_converter_config" &
        " already exists, not redeclaring")
when not declared(ma_bpf2):
  type
    ma_bpf2* = ma_bpf2_570426036
else:
  static :
    hint("Declaration of " & "ma_bpf2" & " already exists, not redeclaring")
when not declared(union_ma_device_id):
  type
    union_ma_device_id* = union_ma_device_id_570426570
else:
  static :
    hint("Declaration of " & "union_ma_device_id" &
        " already exists, not redeclaring")
when not declared(ma_device_descriptor):
  type
    ma_device_descriptor* = ma_device_descriptor_570426338
else:
  static :
    hint("Declaration of " & "ma_device_descriptor" &
        " already exists, not redeclaring")
when not declared(struct_ma_event):
  type
    struct_ma_event* = struct_ma_event_570425956
else:
  static :
    hint("Declaration of " & "struct_ma_event" &
        " already exists, not redeclaring")
when not declared(ma_read_proc):
  type
    ma_read_proc* = ma_read_proc_570426608
else:
  static :
    hint("Declaration of " & "ma_read_proc" & " already exists, not redeclaring")
when not declared(ma_ptr):
  type
    ma_ptr* = ma_ptr_570425851
else:
  static :
    hint("Declaration of " & "ma_ptr" & " already exists, not redeclaring")
when not declared(struct_ma_lpf1_config):
  type
    struct_ma_lpf1_config* = struct_ma_lpf1_config_570425986
else:
  static :
    hint("Declaration of " & "struct_ma_lpf1_config" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter):
  type
    ma_channel_converter* = ma_channel_converter_570426198
else:
  static :
    hint("Declaration of " & "ma_channel_converter" &
        " already exists, not redeclaring")
when not declared(struct_ma_stack):
  type
    struct_ma_stack* = struct_ma_stack_570426742
else:
  static :
    hint("Declaration of " & "struct_ma_stack" &
        " already exists, not redeclaring")
when not declared(ma_log):
  type
    ma_log* = ma_log_570425972
else:
  static :
    hint("Declaration of " & "ma_log" & " already exists, not redeclaring")
when not declared(ma_fader):
  type
    ma_fader* = ma_fader_570426120
else:
  static :
    hint("Declaration of " & "ma_fader" & " already exists, not redeclaring")
when not declared(ma_device_backend_info):
  type
    ma_device_backend_info* = ma_device_backend_info_570426508
else:
  static :
    hint("Declaration of " & "ma_device_backend_info" &
        " already exists, not redeclaring")
when not declared(struct_ma_lpf):
  type
    struct_ma_lpf* = struct_ma_lpf_570426004
else:
  static :
    hint("Declaration of " & "struct_ma_lpf" &
        " already exists, not redeclaring")
when not declared(struct_ma_lpf_node_config):
  type
    struct_ma_lpf_node_config* = struct_ma_lpf_node_config_570426808
else:
  static :
    hint("Declaration of " & "struct_ma_lpf_node_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_panner_config):
  type
    struct_ma_panner_config* = struct_ma_panner_config_570426106
else:
  static :
    hint("Declaration of " & "struct_ma_panner_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_sound_inlined):
  type
    struct_ma_sound_inlined* = struct_ma_sound_inlined_570426906
else:
  static :
    hint("Declaration of " & "struct_ma_sound_inlined" &
        " already exists, not redeclaring")
when not declared(ma_slot_allocator):
  type
    ma_slot_allocator* = ma_slot_allocator_570426296
else:
  static :
    hint("Declaration of " & "ma_slot_allocator" &
        " already exists, not redeclaring")
when not declared(ma_job):
  type
    ma_job* = ma_job_570426298
else:
  static :
    hint("Declaration of " & "ma_job" & " already exists, not redeclaring")
when not declared(struct_ma_gainer):
  type
    struct_ma_gainer* = struct_ma_gainer_570426098
else:
  static :
    hint("Declaration of " & "struct_ma_gainer" &
        " already exists, not redeclaring")
when not declared(ma_proc):
  type
    ma_proc* = ma_proc_570425853
else:
  static :
    hint("Declaration of " & "ma_proc" & " already exists, not redeclaring")
when not declared(struct_ma_context_config_pulseaudio):
  type
    struct_ma_context_config_pulseaudio* = struct_ma_context_config_pulseaudio_570426390
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_pulseaudio" &
        " already exists, not redeclaring")
when not declared(ma_node_graph_config):
  type
    ma_node_graph_config* = ma_node_graph_config_570426782
else:
  static :
    hint("Declaration of " & "ma_node_graph_config" &
        " already exists, not redeclaring")
when not declared(ma_biquad_node):
  type
    ma_biquad_node* = ma_biquad_node_570426806
else:
  static :
    hint("Declaration of " & "ma_biquad_node" &
        " already exists, not redeclaring")
when not declared(enum_ma_seek_origin):
  type
    enum_ma_seek_origin* = enum_ma_seek_origin_570426592
else:
  static :
    hint("Declaration of " & "enum_ma_seek_origin" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_webaudio):
  type
    struct_ma_device_config_webaudio* = struct_ma_device_config_webaudio_570426490
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_webaudio" &
        " already exists, not redeclaring")
when not declared(enum_ma_noise_type):
  type
    enum_ma_noise_type* = enum_ma_noise_type_570426678
else:
  static :
    hint("Declaration of " & "enum_ma_noise_type" &
        " already exists, not redeclaring")
when not declared(struct_ma_engine_node_config):
  type
    struct_ma_engine_node_config* = struct_ma_engine_node_config_570426888
else:
  static :
    hint("Declaration of " & "struct_ma_engine_node_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_aaudio):
  type
    struct_ma_context_config_aaudio* = struct_ma_context_config_aaudio_570426458
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_aaudio" &
        " already exists, not redeclaring")
when not declared(struct_opaque_pthread_mutex_t):
  type
    struct_opaque_pthread_mutex_t* = struct_opaque_pthread_mutex_t_570426926
else:
  static :
    hint("Declaration of " & "struct_opaque_pthread_mutex_t" &
        " already exists, not redeclaring")
when not declared(enum_ma_standard_channel_map):
  type
    enum_ma_standard_channel_map* = enum_ma_standard_channel_map_570425914
else:
  static :
    hint("Declaration of " & "enum_ma_standard_channel_map" &
        " already exists, not redeclaring")
when not declared(struct_ma_hpf1):
  type
    struct_ma_hpf1* = struct_ma_hpf1_570426014
else:
  static :
    hint("Declaration of " & "struct_ma_hpf1" &
        " already exists, not redeclaring")
when not declared(struct_ma_data_source_config):
  type
    struct_ma_data_source_config* = struct_ma_data_source_config_570426220
else:
  static :
    hint("Declaration of " & "struct_ma_data_source_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_channel_mix_mode):
  type
    enum_ma_channel_mix_mode* = enum_ma_channel_mix_mode_570425903
else:
  static :
    hint("Declaration of " & "enum_ma_channel_mix_mode" &
        " already exists, not redeclaring")
when not declared(struct_ma_delay_config):
  type
    struct_ma_delay_config* = struct_ma_delay_config_570426086
else:
  static :
    hint("Declaration of " & "struct_ma_delay_config" &
        " already exists, not redeclaring")
when not declared(ma_panner_config):
  type
    ma_panner_config* = ma_panner_config_570426108
else:
  static :
    hint("Declaration of " & "ma_panner_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_positioning):
  type
    enum_ma_positioning* = enum_ma_positioning_570426134
else:
  static :
    hint("Declaration of " & "enum_ma_positioning" &
        " already exists, not redeclaring")
when not declared(struct_ma_audio_buffer_config):
  type
    struct_ma_audio_buffer_config* = struct_ma_audio_buffer_config_570426232
else:
  static :
    hint("Declaration of " & "struct_ma_audio_buffer_config" &
        " already exists, not redeclaring")
when not declared(ma_device_info):
  type
    ma_device_info* = ma_device_info_570426576
else:
  static :
    hint("Declaration of " & "ma_device_info" &
        " already exists, not redeclaring")
when not declared(ma_encoder_uninit_proc):
  type
    ma_encoder_uninit_proc* = ma_encoder_uninit_proc_570426650
else:
  static :
    hint("Declaration of " & "ma_encoder_uninit_proc" &
        " already exists, not redeclaring")
when not declared(compiler_darwin_pthread_t):
  type
    compiler_darwin_pthread_t* = compiler_darwin_pthread_t_570426918
else:
  static :
    hint("Declaration of " & "compiler_darwin_pthread_t" &
        " already exists, not redeclaring")
when not declared(ma_hpf2_config):
  type
    ma_hpf2_config* = ma_hpf2_config_570426012
else:
  static :
    hint("Declaration of " & "ma_hpf2_config" &
        " already exists, not redeclaring")
when not declared(ma_job_proc):
  type
    ma_job_proc* = ma_job_proc_570426302
else:
  static :
    hint("Declaration of " & "ma_job_proc" & " already exists, not redeclaring")
when not declared(ma_uint64):
  type
    ma_uint64* = ma_uint64_570425837
else:
  static :
    hint("Declaration of " & "ma_uint64" & " already exists, not redeclaring")
when not declared(struct_ma_context_config_wasapi):
  type
    struct_ma_context_config_wasapi* = struct_ma_context_config_wasapi_570426350
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_wasapi" &
        " already exists, not redeclaring")
when not declared(struct_ma_fader):
  type
    struct_ma_fader* = struct_ma_fader_570426118
else:
  static :
    hint("Declaration of " & "struct_ma_fader" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_config):
  type
    ma_audio_buffer_config* = ma_audio_buffer_config_570426234
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_coreaudio):
  type
    struct_ma_device_config_coreaudio* = struct_ma_device_config_coreaudio_570426386
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_coreaudio" &
        " already exists, not redeclaring")
when not declared(ma_int16):
  type
    ma_int16* = ma_int16_570425827
else:
  static :
    hint("Declaration of " & "ma_int16" & " already exists, not redeclaring")
when not declared(ma_device_config_audio4):
  type
    ma_device_config_audio4* = ma_device_config_audio4_570426428
else:
  static :
    hint("Declaration of " & "ma_device_config_audio4" &
        " already exists, not redeclaring")
when not declared(struct_ma_hpf_node):
  type
    struct_ma_hpf_node* = struct_ma_hpf_node_570426820
else:
  static :
    hint("Declaration of " & "struct_ma_hpf_node" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter_config):
  type
    ma_channel_converter_config* = ma_channel_converter_config_570426194
else:
  static :
    hint("Declaration of " & "ma_channel_converter_config" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref):
  type
    ma_audio_buffer_ref* = ma_audio_buffer_ref_570426230
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref" &
        " already exists, not redeclaring")
when not declared(struct_ma_fence):
  type
    struct_ma_fence* = struct_ma_fence_570426268
else:
  static :
    hint("Declaration of " & "struct_ma_fence" &
        " already exists, not redeclaring")
when not declared(struct_ma_hpf_config):
  type
    struct_ma_hpf_config* = struct_ma_hpf_config_570426022
else:
  static :
    hint("Declaration of " & "struct_ma_hpf_config" &
        " already exists, not redeclaring")
when not declared(ma_device_enumeration_result):
  type
    ma_device_enumeration_result* = ma_device_enumeration_result_570426580
else:
  static :
    hint("Declaration of " & "ma_device_enumeration_result" &
        " already exists, not redeclaring")
when not declared(ma_stream_layout):
  type
    ma_stream_layout* = ma_stream_layout_570425889
else:
  static :
    hint("Declaration of " & "ma_stream_layout" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_opensl):
  type
    struct_ma_device_config_opensl* = struct_ma_device_config_opensl_570426478
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_opensl" &
        " already exists, not redeclaring")
when not declared(struct_ma_atomic_vec3f):
  type
    struct_ma_atomic_vec3f* = struct_ma_atomic_vec3f_570426126
else:
  static :
    hint("Declaration of " & "struct_ma_atomic_vec3f" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2):
  type
    ma_loshelf2* = ma_loshelf2_570426074
else:
  static :
    hint("Declaration of " & "ma_loshelf2" & " already exists, not redeclaring")
when not declared(struct_ma_slot_allocator_config):
  type
    struct_ma_slot_allocator_config* = struct_ma_slot_allocator_config_570426286
else:
  static :
    hint("Declaration of " & "struct_ma_slot_allocator_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_default_vfs):
  type
    struct_ma_default_vfs* = struct_ma_default_vfs_570426604
else:
  static :
    hint("Declaration of " & "struct_ma_default_vfs" &
        " already exists, not redeclaring")
when not declared(ma_decoder_read_proc):
  type
    ma_decoder_read_proc* = ma_decoder_read_proc_570426630
else:
  static :
    hint("Declaration of " & "ma_decoder_read_proc" &
        " already exists, not redeclaring")
when not declared(ma_decoder_config):
  type
    ma_decoder_config* = ma_decoder_config_570426638
else:
  static :
    hint("Declaration of " & "ma_decoder_config" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_flags):
  type
    ma_resource_manager_flags* = ma_resource_manager_flags_570426724
else:
  static :
    hint("Declaration of " & "ma_resource_manager_flags" &
        " already exists, not redeclaring")
when not declared(ma_lpf_config):
  type
    ma_lpf_config* = ma_lpf_config_570426002
else:
  static :
    hint("Declaration of " & "ma_lpf_config" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_config):
  type
    ma_resource_manager_config* = ma_resource_manager_config_570426740
else:
  static :
    hint("Declaration of " & "ma_resource_manager_config" &
        " already exists, not redeclaring")
when not declared(ma_node_flags):
  type
    ma_node_flags* = ma_node_flags_570426754
else:
  static :
    hint("Declaration of " & "ma_node_flags" &
        " already exists, not redeclaring")
when not declared(ma_semaphore):
  type
    ma_semaphore* = ma_semaphore_570425962
else:
  static :
    hint("Declaration of " & "ma_semaphore" & " already exists, not redeclaring")
when not declared(ma_loshelf_node_config):
  type
    ma_loshelf_node_config* = ma_loshelf_node_config_570426850
else:
  static :
    hint("Declaration of " & "ma_loshelf_node_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_resource_manager):
  type
    struct_ma_resource_manager* = struct_ma_resource_manager_570426692
else:
  static :
    hint("Declaration of " & "struct_ma_resource_manager" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_node):
  type
    ma_resource_manager_data_buffer_node* = ma_resource_manager_data_buffer_node_570426694
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_node" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_pipeline_notifications):
  type
    ma_resource_manager_pipeline_notifications* = ma_resource_manager_pipeline_notifications_570426720
else:
  static :
    hint("Declaration of " & "ma_resource_manager_pipeline_notifications" &
        " already exists, not redeclaring")
when not declared(ma_pthread_mutex_t):
  type
    ma_pthread_mutex_t* = ma_pthread_mutex_t_570425859
else:
  static :
    hint("Declaration of " & "ma_pthread_mutex_t" &
        " already exists, not redeclaring")
when not declared(ma_atomic_uint32):
  type
    ma_atomic_uint32* = ma_atomic_uint32_570425928
else:
  static :
    hint("Declaration of " & "ma_atomic_uint32" &
        " already exists, not redeclaring")
when not declared(struct_ma_node_vtable):
  type
    struct_ma_node_vtable* = struct_ma_node_vtable_570426760
else:
  static :
    hint("Declaration of " & "struct_ma_node_vtable" &
        " already exists, not redeclaring")
when not declared(ma_device_config_sndio):
  type
    ma_device_config_sndio* = ma_device_config_sndio_570426420
else:
  static :
    hint("Declaration of " & "ma_device_config_sndio" &
        " already exists, not redeclaring")
when not declared(struct_ma_engine_node):
  type
    struct_ma_engine_node* = struct_ma_engine_node_570426892
else:
  static :
    hint("Declaration of " & "struct_ma_engine_node" &
        " already exists, not redeclaring")
when not declared(ma_context_config):
  type
    ma_context_config* = ma_context_config_570426326
else:
  static :
    hint("Declaration of " & "ma_context_config" &
        " already exists, not redeclaring")
when not declared(ma_uint32):
  type
    ma_uint32* = ma_uint32_570425833
else:
  static :
    hint("Declaration of " & "ma_uint32" & " already exists, not redeclaring")
when not declared(ma_hishelf2):
  type
    ma_hishelf2* = ma_hishelf2_570426084
else:
  static :
    hint("Declaration of " & "ma_hishelf2" & " already exists, not redeclaring")
when not declared(struct_ma_paged_audio_buffer_config):
  type
    struct_ma_paged_audio_buffer_config* = struct_ma_paged_audio_buffer_config_570426248
else:
  static :
    hint("Declaration of " & "struct_ma_paged_audio_buffer_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_pulsewave):
  type
    struct_ma_pulsewave* = struct_ma_pulsewave_570426674
else:
  static :
    hint("Declaration of " & "struct_ma_pulsewave" &
        " already exists, not redeclaring")
when not declared(ma_decoder):
  type
    ma_decoder* = ma_decoder_570426618
else:
  static :
    hint("Declaration of " & "ma_decoder" & " already exists, not redeclaring")
when not declared(pthread_t):
  type
    pthread_t* = pthread_t_570425857
else:
  static :
    hint("Declaration of " & "pthread_t" & " already exists, not redeclaring")
when not declared(struct_ma_resource_manager_data_stream):
  type
    struct_ma_resource_manager_data_stream* = struct_ma_resource_manager_data_stream_570426704
else:
  static :
    hint("Declaration of " & "struct_ma_resource_manager_data_stream" &
        " already exists, not redeclaring")
when not declared(ma_loshelf_node):
  type
    ma_loshelf_node* = ma_loshelf_node_570426854
else:
  static :
    hint("Declaration of " & "ma_loshelf_node" &
        " already exists, not redeclaring")
when not declared(struct_ma_async_notification_poll):
  type
    struct_ma_async_notification_poll* = struct_ma_async_notification_poll_570426278
else:
  static :
    hint("Declaration of " & "struct_ma_async_notification_poll" &
        " already exists, not redeclaring")
when not declared(ma_sound_flags):
  type
    ma_sound_flags* = ma_sound_flags_570426882
else:
  static :
    hint("Declaration of " & "ma_sound_flags" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_op_completion_event):
  type
    struct_ma_device_op_completion_event* = struct_ma_device_op_completion_event_570426526
else:
  static :
    hint("Declaration of " & "struct_ma_device_op_completion_event" &
        " already exists, not redeclaring")
when not declared(ma_device_notification):
  type
    ma_device_notification* = ma_device_notification_570426552
else:
  static :
    hint("Declaration of " & "ma_device_notification" &
        " already exists, not redeclaring")
when not declared(ma_fader_config):
  type
    ma_fader_config* = ma_fader_config_570426116
else:
  static :
    hint("Declaration of " & "ma_fader_config" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2_config):
  type
    ma_loshelf2_config* = ma_loshelf2_config_570426068
else:
  static :
    hint("Declaration of " & "ma_loshelf2_config" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer):
  type
    ma_paged_audio_buffer* = ma_paged_audio_buffer_570426254
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer" &
        " already exists, not redeclaring")
when not declared(ma_atomic_int32):
  type
    ma_atomic_int32* = ma_atomic_int32_570425932
else:
  static :
    hint("Declaration of " & "ma_atomic_int32" &
        " already exists, not redeclaring")
when not declared(ma_pthread_cond_t):
  type
    ma_pthread_cond_t* = ma_pthread_cond_t_570425863
else:
  static :
    hint("Declaration of " & "ma_pthread_cond_t" &
        " already exists, not redeclaring")
when not declared(struct_ma_biquad):
  type
    struct_ma_biquad* = struct_ma_biquad_570425982
else:
  static :
    hint("Declaration of " & "struct_ma_biquad" &
        " already exists, not redeclaring")
when not declared(struct_ma_lpf2):
  type
    struct_ma_lpf2* = struct_ma_lpf2_570425996
else:
  static :
    hint("Declaration of " & "struct_ma_lpf2" &
        " already exists, not redeclaring")
when not declared(struct_ma_atomic_uint32):
  type
    struct_ma_atomic_uint32* = struct_ma_atomic_uint32_570425926
else:
  static :
    hint("Declaration of " & "struct_ma_atomic_uint32" &
        " already exists, not redeclaring")
when not declared(struct_ma_hishelf2):
  type
    struct_ma_hishelf2* = struct_ma_hishelf2_570426082
else:
  static :
    hint("Declaration of " & "struct_ma_hishelf2" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_event):
  type
    ma_async_notification_event* = ma_async_notification_event_570426284
else:
  static :
    hint("Declaration of " & "ma_async_notification_event" &
        " already exists, not redeclaring")
when not declared(ma_delay_node):
  type
    ma_delay_node* = ma_delay_node_570426870
else:
  static :
    hint("Declaration of " & "ma_delay_node" &
        " already exists, not redeclaring")
when not declared(ma_device_op_completion_event):
  type
    ma_device_op_completion_event* = ma_device_op_completion_event_570426528
else:
  static :
    hint("Declaration of " & "ma_device_op_completion_event" &
        " already exists, not redeclaring")
when not declared(struct_ma_hishelf_node):
  type
    struct_ma_hishelf_node* = struct_ma_hishelf_node_570426860
else:
  static :
    hint("Declaration of " & "struct_ma_hishelf_node" &
        " already exists, not redeclaring")
when not declared(struct_ma_loshelf2):
  type
    struct_ma_loshelf2* = struct_ma_loshelf2_570426072
else:
  static :
    hint("Declaration of " & "struct_ma_loshelf2" &
        " already exists, not redeclaring")
when not declared(ma_device_type):
  type
    ma_device_type* = ma_device_type_570426560
else:
  static :
    hint("Declaration of " & "ma_device_type" &
        " already exists, not redeclaring")
when not declared(enum_ma_resample_algorithm):
  type
    enum_ma_resample_algorithm* = enum_ma_resample_algorithm_570426176
else:
  static :
    hint("Declaration of " & "enum_ma_resample_algorithm" &
        " already exists, not redeclaring")
when not declared(ma_panner):
  type
    ma_panner* = ma_panner_570426112
else:
  static :
    hint("Declaration of " & "ma_panner" & " already exists, not redeclaring")
when not declared(ma_resource_manager_pipeline_stage_notification):
  type
    ma_resource_manager_pipeline_stage_notification* = ma_resource_manager_pipeline_stage_notification_570426716
else:
  static :
    hint("Declaration of " & "ma_resource_manager_pipeline_stage_notification" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_sndio):
  type
    struct_ma_device_config_sndio* = struct_ma_device_config_sndio_570426418
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_sndio" &
        " already exists, not redeclaring")
when not declared(struct_ma_resource_manager_data_source_config):
  type
    struct_ma_resource_manager_data_source_config* = struct_ma_resource_manager_data_source_config_570426726
else:
  static :
    hint("Declaration of " & "struct_ma_resource_manager_data_source_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_linear_resampler_config):
  type
    struct_ma_linear_resampler_config* = struct_ma_linear_resampler_config_570426158
else:
  static :
    hint("Declaration of " & "struct_ma_linear_resampler_config" &
        " already exists, not redeclaring")
when not declared(ma_rb):
  type
    ma_rb* = ma_rb_570426258
else:
  static :
    hint("Declaration of " & "ma_rb" & " already exists, not redeclaring")
when not declared(ma_hpf_config):
  type
    ma_hpf_config* = ma_hpf_config_570426024
else:
  static :
    hint("Declaration of " & "ma_hpf_config" &
        " already exists, not redeclaring")
when not declared(ma_peak_node_config):
  type
    ma_peak_node_config* = ma_peak_node_config_570426842
else:
  static :
    hint("Declaration of " & "ma_peak_node_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_aaudio):
  type
    struct_ma_device_config_aaudio* = struct_ma_device_config_aaudio_570426462
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_aaudio" &
        " already exists, not redeclaring")
when not declared(ma_log_level):
  type
    ma_log_level* = ma_log_level_570425871
else:
  static :
    hint("Declaration of " & "ma_log_level" & " already exists, not redeclaring")
when not declared(struct_opaque_pthread_cond_t):
  type
    struct_opaque_pthread_cond_t* = struct_opaque_pthread_cond_t_570426928
else:
  static :
    hint("Declaration of " & "struct_opaque_pthread_cond_t" &
        " already exists, not redeclaring")
when not declared(enum_ma_resource_manager_data_source_flags):
  type
    enum_ma_resource_manager_data_source_flags* = enum_ma_resource_manager_data_source_flags_570426710
else:
  static :
    hint("Declaration of " & "enum_ma_resource_manager_data_source_flags" &
        " already exists, not redeclaring")
when not declared(ma_data_source_vtable):
  type
    ma_data_source_vtable* = ma_data_source_vtable_570426216
else:
  static :
    hint("Declaration of " & "ma_data_source_vtable" &
        " already exists, not redeclaring")
when not declared(enum_ma_sound_flags):
  type
    enum_ma_sound_flags* = enum_ma_sound_flags_570426880
else:
  static :
    hint("Declaration of " & "enum_ma_sound_flags" &
        " already exists, not redeclaring")
when not declared(struct_ma_bpf):
  type
    struct_ma_bpf* = struct_ma_bpf_570426042
else:
  static :
    hint("Declaration of " & "struct_ma_bpf" &
        " already exists, not redeclaring")
when not declared(ma_aaudio_performance_mode):
  type
    ma_aaudio_performance_mode* = ma_aaudio_performance_mode_570426456
else:
  static :
    hint("Declaration of " & "ma_aaudio_performance_mode" &
        " already exists, not redeclaring")
when not declared(struct_ma_pulsewave_config):
  type
    struct_ma_pulsewave_config* = struct_ma_pulsewave_config_570426670
else:
  static :
    hint("Declaration of " & "struct_ma_pulsewave_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_aaudio_content_type):
  type
    enum_ma_aaudio_content_type* = enum_ma_aaudio_content_type_570426442
else:
  static :
    hint("Declaration of " & "enum_ma_aaudio_content_type" &
        " already exists, not redeclaring")
when not declared(ma_peak_config):
  type
    ma_peak_config* = ma_peak_config_570426060
else:
  static :
    hint("Declaration of " & "ma_peak_config" &
        " already exists, not redeclaring")
when not declared(ma_noise_config):
  type
    ma_noise_config* = ma_noise_config_570426684
else:
  static :
    hint("Declaration of " & "ma_noise_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_job_queue):
  type
    struct_ma_job_queue* = struct_ma_job_queue_570426318
else:
  static :
    hint("Declaration of " & "struct_ma_job_queue" &
        " already exists, not redeclaring")
when not declared(ma_data_source_node_config):
  type
    ma_data_source_node_config* = ma_data_source_node_config_570426786
else:
  static :
    hint("Declaration of " & "ma_data_source_node_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_device_op_type):
  type
    enum_ma_device_op_type* = enum_ma_device_op_type_570426530
else:
  static :
    hint("Declaration of " & "enum_ma_device_op_type" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_flags):
  type
    ma_resource_manager_data_source_flags* = ma_resource_manager_data_source_flags_570426712
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_flags" &
        " already exists, not redeclaring")
when not declared(ma_sound):
  type
    ma_sound* = ma_sound_570426876
else:
  static :
    hint("Declaration of " & "ma_sound" & " already exists, not redeclaring")
when not declared(struct_ma_notch_node_config):
  type
    struct_ma_notch_node_config* = struct_ma_notch_node_config_570426832
else:
  static :
    hint("Declaration of " & "struct_ma_notch_node_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_result):
  type
    enum_ma_result* = enum_ma_result_570425879
else:
  static :
    hint("Declaration of " & "enum_ma_result" &
        " already exists, not redeclaring")
when not declared(enum_ma_share_mode):
  type
    enum_ma_share_mode* = enum_ma_share_mode_570426562
else:
  static :
    hint("Declaration of " & "enum_ma_share_mode" &
        " already exists, not redeclaring")
when not declared(struct_ma_resource_manager_data_buffer):
  type
    struct_ma_resource_manager_data_buffer* = struct_ma_resource_manager_data_buffer_570426700
else:
  static :
    hint("Declaration of " & "struct_ma_resource_manager_data_buffer" &
        " already exists, not redeclaring")
when not declared(ma_gainer_config):
  type
    ma_gainer_config* = ma_gainer_config_570426096
else:
  static :
    hint("Declaration of " & "ma_gainer_config" &
        " already exists, not redeclaring")
when not declared(ma_notch_config):
  type
    ma_notch_config* = ma_notch_config_570426050
else:
  static :
    hint("Declaration of " & "ma_notch_config" &
        " already exists, not redeclaring")
when not declared(ma_lpf_node):
  type
    ma_lpf_node* = ma_lpf_node_570426814
else:
  static :
    hint("Declaration of " & "ma_lpf_node" & " already exists, not redeclaring")
when not declared(ma_aaudio_input_preset):
  type
    ma_aaudio_input_preset* = ma_aaudio_input_preset_570426448
else:
  static :
    hint("Declaration of " & "ma_aaudio_input_preset" &
        " already exists, not redeclaring")
when not declared(ma_device_op_type):
  type
    ma_device_op_type* = ma_device_op_type_570426532
else:
  static :
    hint("Declaration of " & "ma_device_op_type" &
        " already exists, not redeclaring")
when not declared(ma_enum_devices_callback_proc):
  type
    ma_enum_devices_callback_proc* = ma_enum_devices_callback_proc_570426582
else:
  static :
    hint("Declaration of " & "ma_enum_devices_callback_proc" &
        " already exists, not redeclaring")
when not declared(ma_context_config_dsound):
  type
    ma_context_config_dsound* = ma_context_config_dsound_570426360
else:
  static :
    hint("Declaration of " & "ma_context_config_dsound" &
        " already exists, not redeclaring")
when not declared(struct_ma_lpf1):
  type
    struct_ma_lpf1* = struct_ma_lpf1_570425992
else:
  static :
    hint("Declaration of " & "struct_ma_lpf1" &
        " already exists, not redeclaring")
when not declared(enum_ma_channel_position):
  type
    enum_ma_channel_position* = enum_ma_channel_position_570425875
else:
  static :
    hint("Declaration of " & "enum_ma_channel_position" &
        " already exists, not redeclaring")
when not declared(ma_context_config_oss):
  type
    ma_context_config_oss* = ma_context_config_oss_570426432
else:
  static :
    hint("Declaration of " & "ma_context_config_oss" &
        " already exists, not redeclaring")
when not declared(ma_opensl_recording_preset):
  type
    ma_opensl_recording_preset* = ma_opensl_recording_preset_570426472
else:
  static :
    hint("Declaration of " & "ma_opensl_recording_preset" &
        " already exists, not redeclaring")
when not declared(ma_device_config_pulseaudio):
  type
    ma_device_config_pulseaudio* = ma_device_config_pulseaudio_570426396
else:
  static :
    hint("Declaration of " & "ma_device_config_pulseaudio" &
        " already exists, not redeclaring")
when not declared(ma_stack):
  type
    ma_stack* = ma_stack_570426744
else:
  static :
    hint("Declaration of " & "ma_stack" & " already exists, not redeclaring")
when not declared(struct_ma_device_config_oss):
  type
    struct_ma_device_config_oss* = struct_ma_device_config_oss_570426434
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_oss" &
        " already exists, not redeclaring")
when not declared(ma_resampling_backend_vtable):
  type
    ma_resampling_backend_vtable* = ma_resampling_backend_vtable_570426174
else:
  static :
    hint("Declaration of " & "ma_resampling_backend_vtable" &
        " already exists, not redeclaring")
when not declared(struct_opaque_pthread_t):
  type
    struct_opaque_pthread_t* = struct_opaque_pthread_t_570426924
else:
  static :
    hint("Declaration of " & "struct_opaque_pthread_t" &
        " already exists, not redeclaring")
when not declared(struct_ma_atomic_device_status):
  type
    struct_ma_atomic_device_status* = struct_ma_atomic_device_status_570426514
else:
  static :
    hint("Declaration of " & "struct_ma_atomic_device_status" &
        " already exists, not redeclaring")
when not declared(struct_ma_spatializer):
  type
    struct_ma_spatializer* = struct_ma_spatializer_570426154
else:
  static :
    hint("Declaration of " & "struct_ma_spatializer" &
        " already exists, not redeclaring")
when not declared(ma_float):
  type
    ma_float* = ma_float_570425845
else:
  static :
    hint("Declaration of " & "ma_float" & " already exists, not redeclaring")
when not declared(ma_mutex):
  type
    ma_mutex* = ma_mutex_570425954
else:
  static :
    hint("Declaration of " & "ma_mutex" & " already exists, not redeclaring")
when not declared(ma_log_callback_proc):
  type
    ma_log_callback_proc* = ma_log_callback_proc_570425964
else:
  static :
    hint("Declaration of " & "ma_log_callback_proc" &
        " already exists, not redeclaring")
when not declared(ma_pthread_t):
  type
    ma_pthread_t* = ma_pthread_t_570425855
else:
  static :
    hint("Declaration of " & "ma_pthread_t" & " already exists, not redeclaring")
when not declared(pthread_cond_t):
  type
    pthread_cond_t* = pthread_cond_t_570425865
else:
  static :
    hint("Declaration of " & "pthread_cond_t" &
        " already exists, not redeclaring")
when not declared(ma_handedness):
  type
    ma_handedness* = ma_handedness_570426140
else:
  static :
    hint("Declaration of " & "ma_handedness" &
        " already exists, not redeclaring")
when not declared(ma_channel_conversion_path):
  type
    ma_channel_conversion_path* = ma_channel_conversion_path_570426186
else:
  static :
    hint("Declaration of " & "ma_channel_conversion_path" &
        " already exists, not redeclaring")
when not declared(ma_data_source_config):
  type
    ma_data_source_config* = ma_data_source_config_570426222
else:
  static :
    hint("Declaration of " & "ma_data_source_config" &
        " already exists, not redeclaring")
when not declared(ma_standard_sample_rate):
  type
    ma_standard_sample_rate* = ma_standard_sample_rate_570425901
else:
  static :
    hint("Declaration of " & "ma_standard_sample_rate" &
        " already exists, not redeclaring")
when not declared(struct_ma_linear_resampler):
  type
    struct_ma_linear_resampler* = struct_ma_linear_resampler_570426162
else:
  static :
    hint("Declaration of " & "struct_ma_linear_resampler" &
        " already exists, not redeclaring")
when not declared(struct_ma_rb):
  type
    struct_ma_rb* = struct_ma_rb_570426256
else:
  static :
    hint("Declaration of " & "struct_ma_rb" & " already exists, not redeclaring")
when not declared(struct_ma_encoder_config):
  type
    struct_ma_encoder_config* = struct_ma_encoder_config_570426654
else:
  static :
    hint("Declaration of " & "struct_ma_encoder_config" &
        " already exists, not redeclaring")
when not declared(ma_bpf):
  type
    ma_bpf* = ma_bpf_570426044
else:
  static :
    hint("Declaration of " & "ma_bpf" & " already exists, not redeclaring")
when not declared(struct_ma_sound):
  type
    struct_ma_sound* = struct_ma_sound_570426878
else:
  static :
    hint("Declaration of " & "struct_ma_sound" &
        " already exists, not redeclaring")
when not declared(enum_ma_open_mode_flags):
  type
    enum_ma_open_mode_flags* = enum_ma_open_mode_flags_570426588
else:
  static :
    hint("Declaration of " & "enum_ma_open_mode_flags" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_config):
  type
    ma_spatializer_config* = ma_spatializer_config_570426152
else:
  static :
    hint("Declaration of " & "ma_spatializer_config" &
        " already exists, not redeclaring")
when not declared(ma_double):
  type
    ma_double* = ma_double_570425847
else:
  static :
    hint("Declaration of " & "ma_double" & " already exists, not redeclaring")
when not declared(enum_ma_aaudio_input_preset):
  type
    enum_ma_aaudio_input_preset* = enum_ma_aaudio_input_preset_570426446
else:
  static :
    hint("Declaration of " & "enum_ma_aaudio_input_preset" &
        " already exists, not redeclaring")
when not declared(ma_device_op_params):
  type
    ma_device_op_params* = ma_device_op_params_570426536
else:
  static :
    hint("Declaration of " & "ma_device_op_params" &
        " already exists, not redeclaring")
when not declared(struct_ma_splitter_node):
  type
    struct_ma_splitter_node* = struct_ma_splitter_node_570426796
else:
  static :
    hint("Declaration of " & "struct_ma_splitter_node" &
        " already exists, not redeclaring")
when not declared(ma_int8):
  type
    ma_int8* = ma_int8_570425823
else:
  static :
    hint("Declaration of " & "ma_int8" & " already exists, not redeclaring")
when not declared(ma_hpf1_config):
  type
    ma_hpf1_config* = ma_hpf1_config_570426010
else:
  static :
    hint("Declaration of " & "ma_hpf1_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_winmm):
  type
    struct_ma_context_config_winmm* = struct_ma_context_config_winmm_570426366
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_winmm" &
        " already exists, not redeclaring")
when not declared(ma_atomic_bool32):
  type
    ma_atomic_bool32* = ma_atomic_bool32_570425944
else:
  static :
    hint("Declaration of " & "ma_atomic_bool32" &
        " already exists, not redeclaring")
when not declared(ma_context_config_sndio):
  type
    ma_context_config_sndio* = ma_context_config_sndio_570426416
else:
  static :
    hint("Declaration of " & "ma_context_config_sndio" &
        " already exists, not redeclaring")
when not declared(struct_ma_peak_node_config):
  type
    struct_ma_peak_node_config* = struct_ma_peak_node_config_570426840
else:
  static :
    hint("Declaration of " & "struct_ma_peak_node_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_node_state):
  type
    enum_ma_node_state* = enum_ma_node_state_570426756
else:
  static :
    hint("Declaration of " & "enum_ma_node_state" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_info):
  type
    struct_ma_device_info* = struct_ma_device_info_570426574
else:
  static :
    hint("Declaration of " & "struct_ma_device_info" &
        " already exists, not redeclaring")
when not declared(ma_file_info):
  type
    ma_file_info* = ma_file_info_570426598
else:
  static :
    hint("Declaration of " & "ma_file_info" & " already exists, not redeclaring")
when not declared(struct_ma_job):
  type
    struct_ma_job* = struct_ma_job_570426300
else:
  static :
    hint("Declaration of " & "struct_ma_job" &
        " already exists, not redeclaring")
when not declared(ma_bpf2_config):
  type
    ma_bpf2_config* = ma_bpf2_config_570426032
else:
  static :
    hint("Declaration of " & "ma_bpf2_config" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_next_proc):
  type
    ma_data_source_get_next_proc* = ma_data_source_get_next_proc_570426218
else:
  static :
    hint("Declaration of " & "ma_data_source_get_next_proc" &
        " already exists, not redeclaring")
when not declared(struct_ma_splitter_node_config):
  type
    struct_ma_splitter_node_config* = struct_ma_splitter_node_config_570426792
else:
  static :
    hint("Declaration of " & "struct_ma_splitter_node_config" &
        " already exists, not redeclaring")
when not declared(ma_uintptr):
  type
    ma_uintptr* = ma_uintptr_570425839
else:
  static :
    hint("Declaration of " & "ma_uintptr" & " already exists, not redeclaring")
when not declared(ma_seek_proc):
  type
    ma_seek_proc* = ma_seek_proc_570426610
else:
  static :
    hint("Declaration of " & "ma_seek_proc" & " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data):
  type
    ma_paged_audio_buffer_data* = ma_paged_audio_buffer_data_570426246
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_data" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_sndio):
  type
    struct_ma_context_config_sndio* = struct_ma_context_config_sndio_570426414
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_sndio" &
        " already exists, not redeclaring")
when not declared(struct_ma_noise):
  type
    struct_ma_noise* = struct_ma_noise_570426686
else:
  static :
    hint("Declaration of " & "struct_ma_noise" &
        " already exists, not redeclaring")
when not declared(struct_ma_notch2):
  type
    struct_ma_notch2* = struct_ma_notch2_570426052
else:
  static :
    hint("Declaration of " & "struct_ma_notch2" &
        " already exists, not redeclaring")
when not declared(enum_ma_opensl_stream_type):
  type
    enum_ma_opensl_stream_type* = enum_ma_opensl_stream_type_570426466
else:
  static :
    hint("Declaration of " & "enum_ma_opensl_stream_type" &
        " already exists, not redeclaring")
when not declared(union_ma_biquad_coefficient):
  type
    union_ma_biquad_coefficient* = union_ma_biquad_coefficient_570425974
else:
  static :
    hint("Declaration of " & "union_ma_biquad_coefficient" &
        " already exists, not redeclaring")
when not declared(ma_sound_notifications):
  type
    ma_sound_notifications* = ma_sound_notifications_570426898
else:
  static :
    hint("Declaration of " & "ma_sound_notifications" &
        " already exists, not redeclaring")
when not declared(ma_data_source_node):
  type
    ma_data_source_node* = ma_data_source_node_570426790
else:
  static :
    hint("Declaration of " & "ma_data_source_node" &
        " already exists, not redeclaring")
when not declared(ma_notch_node_config):
  type
    ma_notch_node_config* = ma_notch_node_config_570426834
else:
  static :
    hint("Declaration of " & "ma_notch_node_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_spatializer_config):
  type
    struct_ma_spatializer_config* = struct_ma_spatializer_config_570426150
else:
  static :
    hint("Declaration of " & "struct_ma_spatializer_config" &
        " already exists, not redeclaring")
when not declared(ma_context_config_webaudio):
  type
    ma_context_config_webaudio* = ma_context_config_webaudio_570426488
else:
  static :
    hint("Declaration of " & "ma_context_config_webaudio" &
        " already exists, not redeclaring")
when not declared(struct_ma_channel_converter_config):
  type
    struct_ma_channel_converter_config* = struct_ma_channel_converter_config_570426192
else:
  static :
    hint("Declaration of " & "struct_ma_channel_converter_config" &
        " already exists, not redeclaring")
when not declared(ma_sound_config):
  type
    ma_sound_config* = ma_sound_config_570426902
else:
  static :
    hint("Declaration of " & "ma_sound_config" &
        " already exists, not redeclaring")
when not declared(ma_wasapi_usage):
  type
    ma_wasapi_usage* = ma_wasapi_usage_570426348
else:
  static :
    hint("Declaration of " & "ma_wasapi_usage" &
        " already exists, not redeclaring")
when not declared(ma_biquad):
  type
    ma_biquad* = ma_biquad_570425984
else:
  static :
    hint("Declaration of " & "ma_biquad" & " already exists, not redeclaring")
when not declared(struct_ma_hpf_node_config):
  type
    struct_ma_hpf_node_config* = struct_ma_hpf_node_config_570426816
else:
  static :
    hint("Declaration of " & "struct_ma_hpf_node_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_peak_node):
  type
    struct_ma_peak_node* = struct_ma_peak_node_570426844
else:
  static :
    hint("Declaration of " & "struct_ma_peak_node" &
        " already exists, not redeclaring")
when not declared(struct_ma_resource_manager_data_buffer_node):
  type
    struct_ma_resource_manager_data_buffer_node* = struct_ma_resource_manager_data_buffer_node_570426696
else:
  static :
    hint("Declaration of " & "struct_ma_resource_manager_data_buffer_node" &
        " already exists, not redeclaring")
when not declared(struct_ma_node_input_bus):
  type
    struct_ma_node_input_bus* = struct_ma_node_input_bus_570426774
else:
  static :
    hint("Declaration of " & "struct_ma_node_input_bus" &
        " already exists, not redeclaring")
when not declared(ma_resampler):
  type
    ma_resampler* = ma_resampler_570426182
else:
  static :
    hint("Declaration of " & "ma_resampler" & " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_config):
  type
    ma_paged_audio_buffer_config* = ma_paged_audio_buffer_config_570426250
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_config" &
        " already exists, not redeclaring")
when not declared(ma_device_config_aaudio):
  type
    ma_device_config_aaudio* = ma_device_config_aaudio_570426464
else:
  static :
    hint("Declaration of " & "ma_device_config_aaudio" &
        " already exists, not redeclaring")
when not declared(ma_data_source_base):
  type
    ma_data_source_base* = ma_data_source_base_570426226
else:
  static :
    hint("Declaration of " & "ma_data_source_base" &
        " already exists, not redeclaring")
when not declared(ma_job_type):
  type
    ma_job_type* = ma_job_type_570426306
else:
  static :
    hint("Declaration of " & "ma_job_type" & " already exists, not redeclaring")
when not declared(ma_slot_allocator_group):
  type
    ma_slot_allocator_group* = ma_slot_allocator_group_570426292
else:
  static :
    hint("Declaration of " & "ma_slot_allocator_group" &
        " already exists, not redeclaring")
when not declared(struct_ma_resource_manager_config):
  type
    struct_ma_resource_manager_config* = struct_ma_resource_manager_config_570426738
else:
  static :
    hint("Declaration of " & "struct_ma_resource_manager_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_node_graph):
  type
    struct_ma_node_graph* = struct_ma_node_graph_570426748
else:
  static :
    hint("Declaration of " & "struct_ma_node_graph" &
        " already exists, not redeclaring")
when not declared(enum_ma_job_queue_flags):
  type
    enum_ma_job_queue_flags* = enum_ma_job_queue_flags_570426310
else:
  static :
    hint("Declaration of " & "enum_ma_job_queue_flags" &
        " already exists, not redeclaring")
when not declared(struct_ma_peak2):
  type
    struct_ma_peak2* = struct_ma_peak2_570426062
else:
  static :
    hint("Declaration of " & "struct_ma_peak2" &
        " already exists, not redeclaring")
when not declared(ma_share_mode):
  type
    ma_share_mode* = ma_share_mode_570426564
else:
  static :
    hint("Declaration of " & "ma_share_mode" &
        " already exists, not redeclaring")
when not declared(ma_ios_session_category):
  type
    ma_ios_session_category* = ma_ios_session_category_570426376
else:
  static :
    hint("Declaration of " & "ma_ios_session_category" &
        " already exists, not redeclaring")
when not declared(ma_loshelf_config):
  type
    ma_loshelf_config* = ma_loshelf_config_570426070
else:
  static :
    hint("Declaration of " & "ma_loshelf_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_duplex_rb):
  type
    struct_ma_duplex_rb* = struct_ma_duplex_rb_570426264
else:
  static :
    hint("Declaration of " & "struct_ma_duplex_rb" &
        " already exists, not redeclaring")
when not declared(struct_ma_semaphore):
  type
    struct_ma_semaphore* = struct_ma_semaphore_570425960
else:
  static :
    hint("Declaration of " & "struct_ma_semaphore" &
        " already exists, not redeclaring")
when not declared(ma_node_graph):
  type
    ma_node_graph* = ma_node_graph_570426746
else:
  static :
    hint("Declaration of " & "ma_node_graph" &
        " already exists, not redeclaring")
when not declared(struct_ma_bpf_node_config):
  type
    struct_ma_bpf_node_config* = struct_ma_bpf_node_config_570426824
else:
  static :
    hint("Declaration of " & "struct_ma_bpf_node_config" &
        " already exists, not redeclaring")
when not declared(ma_job_queue_flags):
  type
    ma_job_queue_flags* = ma_job_queue_flags_570426312
else:
  static :
    hint("Declaration of " & "ma_job_queue_flags" &
        " already exists, not redeclaring")
when not declared(struct_ma_resampling_backend_vtable):
  type
    struct_ma_resampling_backend_vtable* = struct_ma_resampling_backend_vtable_570426172
else:
  static :
    hint("Declaration of " & "struct_ma_resampling_backend_vtable" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_supply):
  type
    ma_resource_manager_data_supply* = ma_resource_manager_data_supply_570426736
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_supply" &
        " already exists, not redeclaring")
when not declared(struct_ma_gainer_config):
  type
    struct_ma_gainer_config* = struct_ma_gainer_config_570426094
else:
  static :
    hint("Declaration of " & "struct_ma_gainer_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_null):
  type
    struct_ma_context_config_null* = struct_ma_context_config_null_570426494
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_null" &
        " already exists, not redeclaring")
when not declared(ma_biquad_coefficient):
  type
    ma_biquad_coefficient* = ma_biquad_coefficient_570425976
else:
  static :
    hint("Declaration of " & "ma_biquad_coefficient" &
        " already exists, not redeclaring")
when not declared(enum_ma_device_notification_type):
  type
    enum_ma_device_notification_type* = enum_ma_device_notification_type_570426546
else:
  static :
    hint("Declaration of " & "enum_ma_device_notification_type" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_callbacks):
  type
    ma_async_notification_callbacks* = ma_async_notification_callbacks_570426276
else:
  static :
    hint("Declaration of " & "ma_async_notification_callbacks" &
        " already exists, not redeclaring")
when not declared(ma_device):
  type
    ma_device* = ma_device_570426330
else:
  static :
    hint("Declaration of " & "ma_device" & " already exists, not redeclaring")
when not declared(ma_engine_node_type):
  type
    ma_engine_node_type* = ma_engine_node_type_570426886
else:
  static :
    hint("Declaration of " & "ma_engine_node_type" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_coreaudio):
  type
    struct_ma_context_config_coreaudio* = struct_ma_context_config_coreaudio_570426382
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_coreaudio" &
        " already exists, not redeclaring")
when not declared(enum_ma_wasapi_usage):
  type
    enum_ma_wasapi_usage* = enum_ma_wasapi_usage_570426346
else:
  static :
    hint("Declaration of " & "enum_ma_wasapi_usage" &
        " already exists, not redeclaring")
when not declared(struct_ma_bpf2_config):
  type
    struct_ma_bpf2_config* = struct_ma_bpf2_config_570426030
else:
  static :
    hint("Declaration of " & "struct_ma_bpf2_config" &
        " already exists, not redeclaring")
when not declared(ma_device_config_alsa):
  type
    ma_device_config_alsa* = ma_device_config_alsa_570426404
else:
  static :
    hint("Declaration of " & "ma_device_config_alsa" &
        " already exists, not redeclaring")
when not declared(struct_ma_decoding_backend_config):
  type
    struct_ma_decoding_backend_config* = struct_ma_decoding_backend_config_570426622
else:
  static :
    hint("Declaration of " & "struct_ma_decoding_backend_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_ios_session_category):
  type
    enum_ma_ios_session_category* = enum_ma_ios_session_category_570426374
else:
  static :
    hint("Declaration of " & "enum_ma_ios_session_category" &
        " already exists, not redeclaring")
when not declared(struct_ma_atomic_uint64):
  type
    struct_ma_atomic_uint64* = struct_ma_atomic_uint64_570425934
else:
  static :
    hint("Declaration of " & "struct_ma_atomic_uint64" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_jack):
  type
    struct_ma_device_config_jack* = struct_ma_device_config_jack_570426410
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_jack" &
        " already exists, not redeclaring")
when not declared(struct_ma_audio_buffer):
  type
    struct_ma_audio_buffer* = struct_ma_audio_buffer_570426236
else:
  static :
    hint("Declaration of " & "struct_ma_audio_buffer" &
        " already exists, not redeclaring")
when not declared(struct_ma_vfs_callbacks):
  type
    struct_ma_vfs_callbacks* = struct_ma_vfs_callbacks_570426600
else:
  static :
    hint("Declaration of " & "struct_ma_vfs_callbacks" &
        " already exists, not redeclaring")
when not declared(struct_ma_paged_audio_buffer_data):
  type
    struct_ma_paged_audio_buffer_data* = struct_ma_paged_audio_buffer_data_570426244
else:
  static :
    hint("Declaration of " & "struct_ma_paged_audio_buffer_data" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_backend_config):
  type
    struct_ma_device_backend_config* = struct_ma_device_backend_config_570426502
else:
  static :
    hint("Declaration of " & "struct_ma_device_backend_config" &
        " already exists, not redeclaring")
when not declared(ma_handle):
  type
    ma_handle* = ma_handle_570425849
else:
  static :
    hint("Declaration of " & "ma_handle" & " already exists, not redeclaring")
when not declared(enum_ma_resource_manager_flags):
  type
    enum_ma_resource_manager_flags* = enum_ma_resource_manager_flags_570426722
else:
  static :
    hint("Declaration of " & "enum_ma_resource_manager_flags" &
        " already exists, not redeclaring")
when not declared(ma_device_config_winmm):
  type
    ma_device_config_winmm* = ma_device_config_winmm_570426372
else:
  static :
    hint("Declaration of " & "ma_device_config_winmm" &
        " already exists, not redeclaring")
when not declared(struct_ma_waveform_config):
  type
    struct_ma_waveform_config* = struct_ma_waveform_config_570426662
else:
  static :
    hint("Declaration of " & "struct_ma_waveform_config" &
        " already exists, not redeclaring")
when not declared(ma_format):
  type
    ma_format* = ma_format_570425897
else:
  static :
    hint("Declaration of " & "ma_format" & " already exists, not redeclaring")
when not declared(ma_decoding_backend_vtable):
  type
    ma_decoding_backend_vtable* = ma_decoding_backend_vtable_570426628
else:
  static :
    hint("Declaration of " & "ma_decoding_backend_vtable" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream):
  type
    ma_resource_manager_data_stream* = ma_resource_manager_data_stream_570426702
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_dsound):
  type
    struct_ma_context_config_dsound* = struct_ma_context_config_dsound_570426358
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_dsound" &
        " already exists, not redeclaring")
when not declared(ma_channel_mix_mode):
  type
    ma_channel_mix_mode* = ma_channel_mix_mode_570425912
else:
  static :
    hint("Declaration of " & "ma_channel_mix_mode" &
        " already exists, not redeclaring")
when not declared(struct_ma_peak2_config):
  type
    struct_ma_peak2_config* = struct_ma_peak2_config_570426056
else:
  static :
    hint("Declaration of " & "struct_ma_peak2_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_panner):
  type
    struct_ma_panner* = struct_ma_panner_570426110
else:
  static :
    hint("Declaration of " & "struct_ma_panner" &
        " already exists, not redeclaring")
when not declared(enum_ma_data_converter_execution_path):
  type
    enum_ma_data_converter_execution_path* = enum_ma_data_converter_execution_path_570426204
else:
  static :
    hint("Declaration of " & "enum_ma_data_converter_execution_path" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_webaudio):
  type
    struct_ma_context_config_webaudio* = struct_ma_context_config_webaudio_570426486
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_webaudio" &
        " already exists, not redeclaring")
when not declared(struct_ma_loshelf_node_config):
  type
    struct_ma_loshelf_node_config* = struct_ma_loshelf_node_config_570426848
else:
  static :
    hint("Declaration of " & "struct_ma_loshelf_node_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_stream_layout):
  type
    enum_ma_stream_layout* = enum_ma_stream_layout_570425887
else:
  static :
    hint("Declaration of " & "enum_ma_stream_layout" &
        " already exists, not redeclaring")
when not declared(ma_device_config_oss):
  type
    ma_device_config_oss* = ma_device_config_oss_570426436
else:
  static :
    hint("Declaration of " & "ma_device_config_oss" &
        " already exists, not redeclaring")
when not declared(ma_encoder_init_proc):
  type
    ma_encoder_init_proc* = ma_encoder_init_proc_570426648
else:
  static :
    hint("Declaration of " & "ma_encoder_init_proc" &
        " already exists, not redeclaring")
when not declared(enum_ma_waveform_type):
  type
    enum_ma_waveform_type* = enum_ma_waveform_type_570426658
else:
  static :
    hint("Declaration of " & "enum_ma_waveform_type" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_audio4):
  type
    struct_ma_device_config_audio4* = struct_ma_device_config_audio4_570426426
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_audio4" &
        " already exists, not redeclaring")
when not declared(ma_int64):
  type
    ma_int64* = ma_int64_570425835
else:
  static :
    hint("Declaration of " & "ma_int64" & " already exists, not redeclaring")
when not declared(struct_ma_resource_manager_data_source):
  type
    struct_ma_resource_manager_data_source* = struct_ma_resource_manager_data_source_570426708
else:
  static :
    hint("Declaration of " & "struct_ma_resource_manager_data_source" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_supply_type):
  type
    ma_resource_manager_data_supply_type* = ma_resource_manager_data_supply_type_570426732
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_supply_type" &
        " already exists, not redeclaring")
when not declared(ma_node_input_bus):
  type
    ma_node_input_bus* = ma_node_input_bus_570426772
else:
  static :
    hint("Declaration of " & "ma_node_input_bus" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_poll):
  type
    ma_async_notification_poll* = ma_async_notification_poll_570426280
else:
  static :
    hint("Declaration of " & "ma_async_notification_poll" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config):
  type
    struct_ma_device_config* = struct_ma_device_config_570426336
else:
  static :
    hint("Declaration of " & "struct_ma_device_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_lpf_node):
  type
    struct_ma_lpf_node* = struct_ma_lpf_node_570426812
else:
  static :
    hint("Declaration of " & "struct_ma_lpf_node" &
        " already exists, not redeclaring")
when not declared(enum_ma_handedness):
  type
    enum_ma_handedness* = enum_ma_handedness_570426138
else:
  static :
    hint("Declaration of " & "enum_ma_handedness" &
        " already exists, not redeclaring")
when not declared(struct_ma_bpf_node):
  type
    struct_ma_bpf_node* = struct_ma_bpf_node_570426828
else:
  static :
    hint("Declaration of " & "struct_ma_bpf_node" &
        " already exists, not redeclaring")
when not declared(struct_ma_channel_converter):
  type
    struct_ma_channel_converter* = struct_ma_channel_converter_570426196
else:
  static :
    hint("Declaration of " & "struct_ma_channel_converter" &
        " already exists, not redeclaring")
when not declared(ma_dither_mode):
  type
    ma_dither_mode* = ma_dither_mode_570425893
else:
  static :
    hint("Declaration of " & "ma_dither_mode" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_execution_path):
  type
    ma_data_converter_execution_path* = ma_data_converter_execution_path_570426206
else:
  static :
    hint("Declaration of " & "ma_data_converter_execution_path" &
        " already exists, not redeclaring")
when not declared(struct_ma_device):
  type
    struct_ma_device* = struct_ma_device_570426332
else:
  static :
    hint("Declaration of " & "struct_ma_device" &
        " already exists, not redeclaring")
when not declared(ma_context_config_aaudio):
  type
    ma_context_config_aaudio* = ma_context_config_aaudio_570426460
else:
  static :
    hint("Declaration of " & "ma_context_config_aaudio" &
        " already exists, not redeclaring")
when not declared(ma_tell_proc):
  type
    ma_tell_proc* = ma_tell_proc_570426612
else:
  static :
    hint("Declaration of " & "ma_tell_proc" & " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_config):
  type
    ma_resource_manager_data_source_config* = ma_resource_manager_data_source_config_570426728
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_config" &
        " already exists, not redeclaring")
when not declared(ma_thread_priority):
  type
    ma_thread_priority* = ma_thread_priority_570425950
else:
  static :
    hint("Declaration of " & "ma_thread_priority" &
        " already exists, not redeclaring")
when not declared(struct_ma_data_source_base):
  type
    struct_ma_data_source_base* = struct_ma_data_source_base_570426224
else:
  static :
    hint("Declaration of " & "struct_ma_data_source_base" &
        " already exists, not redeclaring")
when not declared(struct_ma_paged_audio_buffer):
  type
    struct_ma_paged_audio_buffer* = struct_ma_paged_audio_buffer_570426252
else:
  static :
    hint("Declaration of " & "struct_ma_paged_audio_buffer" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_jack):
  type
    struct_ma_context_config_jack* = struct_ma_context_config_jack_570426406
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_jack" &
        " already exists, not redeclaring")
when not declared(struct_ma_resource_manager_pipeline_stage_notification):
  type
    struct_ma_resource_manager_pipeline_stage_notification* = struct_ma_resource_manager_pipeline_stage_notification_570426714
else:
  static :
    hint("Declaration of " &
        "struct_ma_resource_manager_pipeline_stage_notification" &
        " already exists, not redeclaring")
when not declared(struct_ma_data_source_vtable):
  type
    struct_ma_data_source_vtable* = struct_ma_data_source_vtable_570426214
else:
  static :
    hint("Declaration of " & "struct_ma_data_source_vtable" &
        " already exists, not redeclaring")
when not declared(ma_positioning):
  type
    ma_positioning* = ma_positioning_570426136
else:
  static :
    hint("Declaration of " & "ma_positioning" &
        " already exists, not redeclaring")
when not declared(ma_log_callback):
  type
    ma_log_callback* = ma_log_callback_570425968
else:
  static :
    hint("Declaration of " & "ma_log_callback" &
        " already exists, not redeclaring")
when not declared(ma_context_config_null):
  type
    ma_context_config_null* = ma_context_config_null_570426496
else:
  static :
    hint("Declaration of " & "ma_context_config_null" &
        " already exists, not redeclaring")
when not declared(ma_device_id):
  type
    ma_device_id* = ma_device_id_570426572
else:
  static :
    hint("Declaration of " & "ma_device_id" & " already exists, not redeclaring")
when not declared(ma_node_state):
  type
    ma_node_state* = ma_node_state_570426758
else:
  static :
    hint("Declaration of " & "ma_node_state" &
        " already exists, not redeclaring")
when not declared(struct_ma_spatializer_listener_config):
  type
    struct_ma_spatializer_listener_config* = struct_ma_spatializer_listener_config_570426142
else:
  static :
    hint("Declaration of " & "struct_ma_spatializer_listener_config" &
        " already exists, not redeclaring")
when not declared(ma_delay):
  type
    ma_delay* = ma_delay_570426092
else:
  static :
    hint("Declaration of " & "ma_delay" & " already exists, not redeclaring")
when not declared(struct_ma_device_notification):
  type
    struct_ma_device_notification* = struct_ma_device_notification_570426550
else:
  static :
    hint("Declaration of " & "struct_ma_device_notification" &
        " already exists, not redeclaring")
when not declared(ma_encoding_format):
  type
    ma_encoding_format* = ma_encoding_format_570426616
else:
  static :
    hint("Declaration of " & "ma_encoding_format" &
        " already exists, not redeclaring")
when not declared(compiler_darwin_pthread_mutex_t):
  type
    compiler_darwin_pthread_mutex_t* = compiler_darwin_pthread_mutex_t_570426920
else:
  static :
    hint("Declaration of " & "compiler_darwin_pthread_mutex_t" &
        " already exists, not redeclaring")
when not declared(ma_int32):
  type
    ma_int32* = ma_int32_570425831
else:
  static :
    hint("Declaration of " & "ma_int32" & " already exists, not redeclaring")
when not declared(struct_ma_engine_config):
  type
    struct_ma_engine_config* = struct_ma_engine_config_570426914
else:
  static :
    hint("Declaration of " & "struct_ma_engine_config" &
        " already exists, not redeclaring")
when not declared(ma_device_config_dsound):
  type
    ma_device_config_dsound* = ma_device_config_dsound_570426364
else:
  static :
    hint("Declaration of " & "ma_device_config_dsound" &
        " already exists, not redeclaring")
when not declared(ma_node_output_bus):
  type
    ma_node_output_bus* = ma_node_output_bus_570426768
else:
  static :
    hint("Declaration of " & "ma_node_output_bus" &
        " already exists, not redeclaring")
when not declared(enum_ma_thread_priority):
  type
    enum_ma_thread_priority* = enum_ma_thread_priority_570425948
else:
  static :
    hint("Declaration of " & "enum_ma_thread_priority" &
        " already exists, not redeclaring")
when not declared(ma_peak2_config):
  type
    ma_peak2_config* = ma_peak2_config_570426058
else:
  static :
    hint("Declaration of " & "ma_peak2_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_job_thread_config):
  type
    struct_ma_device_job_thread_config* = struct_ma_device_job_thread_config_570426518
else:
  static :
    hint("Declaration of " & "struct_ma_device_job_thread_config" &
        " already exists, not redeclaring")
when not declared(ma_decoder_tell_proc):
  type
    ma_decoder_tell_proc* = ma_decoder_tell_proc_570426634
else:
  static :
    hint("Declaration of " & "ma_decoder_tell_proc" &
        " already exists, not redeclaring")
when not declared(enum_ma_engine_node_type):
  type
    enum_ma_engine_node_type* = enum_ma_engine_node_type_570426884
else:
  static :
    hint("Declaration of " & "enum_ma_engine_node_type" &
        " already exists, not redeclaring")
when not declared(struct_ma_atomic_bool32):
  type
    struct_ma_atomic_bool32* = struct_ma_atomic_bool32_570425942
else:
  static :
    hint("Declaration of " & "struct_ma_atomic_bool32" &
        " already exists, not redeclaring")
when not declared(ma_duplex_rb):
  type
    ma_duplex_rb* = ma_duplex_rb_570426266
else:
  static :
    hint("Declaration of " & "ma_duplex_rb" & " already exists, not redeclaring")
when not declared(ma_device_config_webaudio):
  type
    ma_device_config_webaudio* = ma_device_config_webaudio_570426492
else:
  static :
    hint("Declaration of " & "ma_device_config_webaudio" &
        " already exists, not redeclaring")
when not declared(ma_vfs_file):
  type
    ma_vfs_file* = ma_vfs_file_570426586
else:
  static :
    hint("Declaration of " & "ma_vfs_file" & " already exists, not redeclaring")
when not declared(ma_encoder_config):
  type
    ma_encoder_config* = ma_encoder_config_570426656
else:
  static :
    hint("Declaration of " & "ma_encoder_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_node_output_bus):
  type
    struct_ma_node_output_bus* = struct_ma_node_output_bus_570426770
else:
  static :
    hint("Declaration of " & "struct_ma_node_output_bus" &
        " already exists, not redeclaring")
when not declared(ma_lpf):
  type
    ma_lpf* = ma_lpf_570426006
else:
  static :
    hint("Declaration of " & "ma_lpf" & " already exists, not redeclaring")
when not declared(ma_hpf_node):
  type
    ma_hpf_node* = ma_hpf_node_570426822
else:
  static :
    hint("Declaration of " & "ma_hpf_node" & " already exists, not redeclaring")
when not declared(ma_atomic_device_status):
  type
    ma_atomic_device_status* = ma_atomic_device_status_570426516
else:
  static :
    hint("Declaration of " & "ma_atomic_device_status" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_config):
  type
    ma_pulsewave_config* = ma_pulsewave_config_570426672
else:
  static :
    hint("Declaration of " & "ma_pulsewave_config" &
        " already exists, not redeclaring")
when not declared(ma_job_queue_config):
  type
    ma_job_queue_config* = ma_job_queue_config_570426316
else:
  static :
    hint("Declaration of " & "ma_job_queue_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_decoder_config):
  type
    struct_ma_decoder_config* = struct_ma_decoder_config_570426636
else:
  static :
    hint("Declaration of " & "struct_ma_decoder_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_hpf2):
  type
    struct_ma_hpf2* = struct_ma_hpf2_570426018
else:
  static :
    hint("Declaration of " & "struct_ma_hpf2" &
        " already exists, not redeclaring")
when not declared(struct_ma_pcm_rb):
  type
    struct_ma_pcm_rb* = struct_ma_pcm_rb_570426260
else:
  static :
    hint("Declaration of " & "struct_ma_pcm_rb" &
        " already exists, not redeclaring")
when not declared(struct_ma_decoder):
  type
    struct_ma_decoder* = struct_ma_decoder_570426620
else:
  static :
    hint("Declaration of " & "struct_ma_decoder" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager):
  type
    ma_resource_manager* = ma_resource_manager_570426690
else:
  static :
    hint("Declaration of " & "ma_resource_manager" &
        " already exists, not redeclaring")
when not declared(ma_spatializer):
  type
    ma_spatializer* = ma_spatializer_570426156
else:
  static :
    hint("Declaration of " & "ma_spatializer" &
        " already exists, not redeclaring")
when not declared(ma_device_config_wasapi):
  type
    ma_device_config_wasapi* = ma_device_config_wasapi_570426356
else:
  static :
    hint("Declaration of " & "ma_device_config_wasapi" &
        " already exists, not redeclaring")
when not declared(ma_channel):
  type
    ma_channel* = ma_channel_570425873
else:
  static :
    hint("Declaration of " & "ma_channel" & " already exists, not redeclaring")
when not declared(struct_ma_resampler):
  type
    struct_ma_resampler* = struct_ma_resampler_570426180
else:
  static :
    hint("Declaration of " & "struct_ma_resampler" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_backend_info):
  type
    struct_ma_device_backend_info* = struct_ma_device_backend_info_570426506
else:
  static :
    hint("Declaration of " & "struct_ma_device_backend_info" &
        " already exists, not redeclaring")
when not declared(struct_ma_audio_buffer_ref):
  type
    struct_ma_audio_buffer_ref* = struct_ma_audio_buffer_ref_570426228
else:
  static :
    hint("Declaration of " & "struct_ma_audio_buffer_ref" &
        " already exists, not redeclaring")
when not declared(enum_ma_device_status):
  type
    enum_ma_device_status* = enum_ma_device_status_570426510
else:
  static :
    hint("Declaration of " & "enum_ma_device_status" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_pulseaudio):
  type
    struct_ma_device_config_pulseaudio* = struct_ma_device_config_pulseaudio_570426394
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_pulseaudio" &
        " already exists, not redeclaring")
when not declared(ma_splitter_node):
  type
    ma_splitter_node* = ma_splitter_node_570426798
else:
  static :
    hint("Declaration of " & "ma_splitter_node" &
        " already exists, not redeclaring")
when not declared(ma_engine_node_config):
  type
    ma_engine_node_config* = ma_engine_node_config_570426890
else:
  static :
    hint("Declaration of " & "ma_engine_node_config" &
        " already exists, not redeclaring")
when not declared(ma_result):
  type
    ma_result* = ma_result_570425881
else:
  static :
    hint("Declaration of " & "ma_result" & " already exists, not redeclaring")
when not declared(struct_ma_context_config_audio4):
  type
    struct_ma_context_config_audio4* = struct_ma_context_config_audio4_570426422
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_audio4" &
        " already exists, not redeclaring")
when not declared(ma_context_config_coreaudio):
  type
    ma_context_config_coreaudio* = ma_context_config_coreaudio_570426384
else:
  static :
    hint("Declaration of " & "ma_context_config_coreaudio" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_config):
  type
    ma_spatializer_listener_config* = ma_spatializer_listener_config_570426144
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_format):
  type
    enum_ma_format* = enum_ma_format_570425895
else:
  static :
    hint("Declaration of " & "enum_ma_format" &
        " already exists, not redeclaring")
when not declared(ma_device_op_queue):
  type
    ma_device_op_queue* = ma_device_op_queue_570426544
else:
  static :
    hint("Declaration of " & "ma_device_op_queue" &
        " already exists, not redeclaring")
when not declared(ma_gainer):
  type
    ma_gainer* = ma_gainer_570426100
else:
  static :
    hint("Declaration of " & "ma_gainer" & " already exists, not redeclaring")
when not declared(ma_notch_node):
  type
    ma_notch_node* = ma_notch_node_570426838
else:
  static :
    hint("Declaration of " & "ma_notch_node" &
        " already exists, not redeclaring")
when not declared(enum_ma_encoding_format):
  type
    enum_ma_encoding_format* = enum_ma_encoding_format_570426614
else:
  static :
    hint("Declaration of " & "enum_ma_encoding_format" &
        " already exists, not redeclaring")
when not declared(ma_device_status):
  type
    ma_device_status* = ma_device_status_570426512
else:
  static :
    hint("Declaration of " & "ma_device_status" &
        " already exists, not redeclaring")
when not declared(ma_splitter_node_config):
  type
    ma_splitter_node_config* = ma_splitter_node_config_570426794
else:
  static :
    hint("Declaration of " & "ma_splitter_node_config" &
        " already exists, not redeclaring")
when not declared(ma_delay_config):
  type
    ma_delay_config* = ma_delay_config_570426088
else:
  static :
    hint("Declaration of " & "ma_delay_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_channel_conversion_path):
  type
    enum_ma_channel_conversion_path* = enum_ma_channel_conversion_path_570426184
else:
  static :
    hint("Declaration of " & "enum_ma_channel_conversion_path" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config):
  type
    struct_ma_context_config* = struct_ma_context_config_570426328
else:
  static :
    hint("Declaration of " & "struct_ma_context_config" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_vtable):
  type
    ma_device_backend_vtable* = ma_device_backend_vtable_570426342
else:
  static :
    hint("Declaration of " & "ma_device_backend_vtable" &
        " already exists, not redeclaring")
when not declared(ma_bool32):
  type
    ma_bool32* = ma_bool32_570425843
else:
  static :
    hint("Declaration of " & "ma_bool32" & " already exists, not redeclaring")
when not declared(ma_context_config_wasapi):
  type
    ma_context_config_wasapi* = ma_context_config_wasapi_570426352
else:
  static :
    hint("Declaration of " & "ma_context_config_wasapi" &
        " already exists, not redeclaring")
when not declared(ma_context):
  type
    ma_context* = ma_context_570426322
else:
  static :
    hint("Declaration of " & "ma_context" & " already exists, not redeclaring")
when not declared(ma_biquad_config):
  type
    ma_biquad_config* = ma_biquad_config_570425980
else:
  static :
    hint("Declaration of " & "ma_biquad_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_hpf1_config):
  type
    struct_ma_hpf1_config* = struct_ma_hpf1_config_570426008
else:
  static :
    hint("Declaration of " & "struct_ma_hpf1_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_job_queue_config):
  type
    struct_ma_job_queue_config* = struct_ma_job_queue_config_570426314
else:
  static :
    hint("Declaration of " & "struct_ma_job_queue_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_decoding_backend_vtable):
  type
    struct_ma_decoding_backend_vtable* = struct_ma_decoding_backend_vtable_570426626
else:
  static :
    hint("Declaration of " & "struct_ma_decoding_backend_vtable" &
        " already exists, not redeclaring")
when not declared(struct_ma_node_graph_config):
  type
    struct_ma_node_graph_config* = struct_ma_node_graph_config_570426780
else:
  static :
    hint("Declaration of " & "struct_ma_node_graph_config" &
        " already exists, not redeclaring")
when not declared(ma_peak_node):
  type
    ma_peak_node* = ma_peak_node_570426846
else:
  static :
    hint("Declaration of " & "ma_peak_node" & " already exists, not redeclaring")
when not declared(ma_resampler_config):
  type
    ma_resampler_config* = ma_resampler_config_570426166
else:
  static :
    hint("Declaration of " & "ma_resampler_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_notch2_config):
  type
    struct_ma_notch2_config* = struct_ma_notch2_config_570426046
else:
  static :
    hint("Declaration of " & "struct_ma_notch2_config" &
        " already exists, not redeclaring")
when not declared(ma_notch2):
  type
    ma_notch2* = ma_notch2_570426054
else:
  static :
    hint("Declaration of " & "ma_notch2" & " already exists, not redeclaring")
when not declared(ma_hpf_node_config):
  type
    ma_hpf_node_config* = ma_hpf_node_config_570426818
else:
  static :
    hint("Declaration of " & "ma_hpf_node_config" &
        " already exists, not redeclaring")
when not declared(ma_device_config):
  type
    ma_device_config* = ma_device_config_570426334
else:
  static :
    hint("Declaration of " & "ma_device_config" &
        " already exists, not redeclaring")
when not declared(ma_context_config_pulseaudio):
  type
    ma_context_config_pulseaudio* = ma_context_config_pulseaudio_570426392
else:
  static :
    hint("Declaration of " & "ma_context_config_pulseaudio" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_config):
  type
    ma_sound_group_config* = ma_sound_group_config_570426908
else:
  static :
    hint("Declaration of " & "ma_sound_group_config" &
        " already exists, not redeclaring")
when not declared(pthread_mutex_t):
  type
    pthread_mutex_t* = pthread_mutex_t_570425861
else:
  static :
    hint("Declaration of " & "pthread_mutex_t" &
        " already exists, not redeclaring")
when not declared(ma_lpf1_config):
  type
    ma_lpf1_config* = ma_lpf1_config_570425988
else:
  static :
    hint("Declaration of " & "ma_lpf1_config" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_config):
  type
    ma_device_backend_config* = ma_device_backend_config_570426504
else:
  static :
    hint("Declaration of " & "ma_device_backend_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_biquad_node):
  type
    struct_ma_biquad_node* = struct_ma_biquad_node_570426804
else:
  static :
    hint("Declaration of " & "struct_ma_biquad_node" &
        " already exists, not redeclaring")
when not declared(struct_ma_node_base):
  type
    struct_ma_node_base* = struct_ma_node_base_570426778
else:
  static :
    hint("Declaration of " & "struct_ma_node_base" &
        " already exists, not redeclaring")
when not declared(ma_fence):
  type
    ma_fence* = ma_fence_570426270
else:
  static :
    hint("Declaration of " & "ma_fence" & " already exists, not redeclaring")
when not declared(ma_hpf1):
  type
    ma_hpf1* = ma_hpf1_570426016
else:
  static :
    hint("Declaration of " & "ma_hpf1" & " already exists, not redeclaring")
when not declared(struct_ma_resource_manager_pipeline_notifications):
  type
    struct_ma_resource_manager_pipeline_notifications* = struct_ma_resource_manager_pipeline_notifications_570426718
else:
  static :
    hint("Declaration of " & "struct_ma_resource_manager_pipeline_notifications" &
        " already exists, not redeclaring")
when not declared(ma_device_data_proc):
  type
    ma_device_data_proc* = ma_device_data_proc_570426556
else:
  static :
    hint("Declaration of " & "ma_device_data_proc" &
        " already exists, not redeclaring")
when not declared(ma_hishelf2_config):
  type
    ma_hishelf2_config* = ma_hishelf2_config_570426078
else:
  static :
    hint("Declaration of " & "ma_hishelf2_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_oss):
  type
    struct_ma_context_config_oss* = struct_ma_context_config_oss_570426430
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_oss" &
        " already exists, not redeclaring")
when not declared(ma_bool8):
  type
    ma_bool8* = ma_bool8_570425841
else:
  static :
    hint("Declaration of " & "ma_bool8" & " already exists, not redeclaring")
when not declared(ma_aaudio_usage):
  type
    ma_aaudio_usage* = ma_aaudio_usage_570426440
else:
  static :
    hint("Declaration of " & "ma_aaudio_usage" &
        " already exists, not redeclaring")
when not declared(ma_device_job_thread):
  type
    ma_device_job_thread* = ma_device_job_thread_570426524
else:
  static :
    hint("Declaration of " & "ma_device_job_thread" &
        " already exists, not redeclaring")
when not declared(ma_node_config):
  type
    ma_node_config* = ma_node_config_570426766
else:
  static :
    hint("Declaration of " & "ma_node_config" &
        " already exists, not redeclaring")
when not declared(compiler_darwin_pthread_cond_t):
  type
    compiler_darwin_pthread_cond_t* = compiler_darwin_pthread_cond_t_570426922
else:
  static :
    hint("Declaration of " & "compiler_darwin_pthread_cond_t" &
        " already exists, not redeclaring")
when not declared(ma_lpf_node_config):
  type
    ma_lpf_node_config* = ma_lpf_node_config_570426810
else:
  static :
    hint("Declaration of " & "ma_lpf_node_config" &
        " already exists, not redeclaring")
when not declared(ma_uint16):
  type
    ma_uint16* = ma_uint16_570425829
else:
  static :
    hint("Declaration of " & "ma_uint16" & " already exists, not redeclaring")
when not declared(ma_lpf2):
  type
    ma_lpf2* = ma_lpf2_570425998
else:
  static :
    hint("Declaration of " & "ma_lpf2" & " already exists, not redeclaring")
when not declared(struct_ma_notch_node):
  type
    struct_ma_notch_node* = struct_ma_notch_node_570426836
else:
  static :
    hint("Declaration of " & "struct_ma_notch_node" &
        " already exists, not redeclaring")
when not declared(struct_ma_atomic_int32):
  type
    struct_ma_atomic_int32* = struct_ma_atomic_int32_570425930
else:
  static :
    hint("Declaration of " & "struct_ma_atomic_int32" &
        " already exists, not redeclaring")
when not declared(ma_data_converter):
  type
    ma_data_converter* = ma_data_converter_570426210
else:
  static :
    hint("Declaration of " & "ma_data_converter" &
        " already exists, not redeclaring")
when not declared(ma_atomic_uint64):
  type
    ma_atomic_uint64* = ma_atomic_uint64_570425936
else:
  static :
    hint("Declaration of " & "ma_atomic_uint64" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_backend_vtable):
  type
    struct_ma_device_backend_vtable* = struct_ma_device_backend_vtable_570426344
else:
  static :
    hint("Declaration of " & "struct_ma_device_backend_vtable" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb):
  type
    ma_pcm_rb* = ma_pcm_rb_570426262
else:
  static :
    hint("Declaration of " & "ma_pcm_rb" & " already exists, not redeclaring")
when not declared(ma_hishelf_node_config):
  type
    ma_hishelf_node_config* = ma_hishelf_node_config_570426858
else:
  static :
    hint("Declaration of " & "ma_hishelf_node_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_device_enumeration_result):
  type
    enum_ma_device_enumeration_result* = enum_ma_device_enumeration_result_570426578
else:
  static :
    hint("Declaration of " & "enum_ma_device_enumeration_result" &
        " already exists, not redeclaring")
when not declared(ma_thread):
  type
    ma_thread* = ma_thread_570425952
else:
  static :
    hint("Declaration of " & "ma_thread" & " already exists, not redeclaring")
when not declared(struct_ma_async_notification_callbacks):
  type
    struct_ma_async_notification_callbacks* = struct_ma_async_notification_callbacks_570426274
else:
  static :
    hint("Declaration of " & "struct_ma_async_notification_callbacks" &
        " already exists, not redeclaring")
when not declared(struct_ma_async_notification_event):
  type
    struct_ma_async_notification_event* = struct_ma_async_notification_event_570426282
else:
  static :
    hint("Declaration of " & "struct_ma_async_notification_event" &
        " already exists, not redeclaring")
when not declared(ma_decoder_seek_proc):
  type
    ma_decoder_seek_proc* = ma_decoder_seek_proc_570426632
else:
  static :
    hint("Declaration of " & "ma_decoder_seek_proc" &
        " already exists, not redeclaring")
when not declared(struct_ma_allocation_callbacks):
  type
    struct_ma_allocation_callbacks* = struct_ma_allocation_callbacks_570425918
else:
  static :
    hint("Declaration of " & "struct_ma_allocation_callbacks" &
        " already exists, not redeclaring")
when not declared(ma_context_config_winmm):
  type
    ma_context_config_winmm* = ma_context_config_winmm_570426368
else:
  static :
    hint("Declaration of " & "ma_context_config_winmm" &
        " already exists, not redeclaring")
when not declared(struct_ma_waveform):
  type
    struct_ma_waveform* = struct_ma_waveform_570426666
else:
  static :
    hint("Declaration of " & "struct_ma_waveform" &
        " already exists, not redeclaring")
when not declared(ma_lpf2_config):
  type
    ma_lpf2_config* = ma_lpf2_config_570425990
else:
  static :
    hint("Declaration of " & "ma_lpf2_config" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source):
  type
    ma_resource_manager_data_source* = ma_resource_manager_data_source_570426706
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source" &
        " already exists, not redeclaring")
when not declared(ma_encoder_write_proc):
  type
    ma_encoder_write_proc* = ma_encoder_write_proc_570426644
else:
  static :
    hint("Declaration of " & "ma_encoder_write_proc" &
        " already exists, not redeclaring")
when not declared(ma_timer):
  type
    ma_timer* = ma_timer_570426568
else:
  static :
    hint("Declaration of " & "ma_timer" & " already exists, not redeclaring")
when not declared(ma_opensl_stream_type):
  type
    ma_opensl_stream_type* = ma_opensl_stream_type_570426468
else:
  static :
    hint("Declaration of " & "ma_opensl_stream_type" &
        " already exists, not redeclaring")
when not declared(ma_vfs_callbacks):
  type
    ma_vfs_callbacks* = ma_vfs_callbacks_570426602
else:
  static :
    hint("Declaration of " & "ma_vfs_callbacks" &
        " already exists, not redeclaring")
when not declared(struct_ma_paged_audio_buffer_page):
  type
    struct_ma_paged_audio_buffer_page* = struct_ma_paged_audio_buffer_page_570426242
else:
  static :
    hint("Declaration of " & "struct_ma_paged_audio_buffer_page" &
        " already exists, not redeclaring")
when not declared(ma_aaudio_content_type):
  type
    ma_aaudio_content_type* = ma_aaudio_content_type_570426444
else:
  static :
    hint("Declaration of " & "ma_aaudio_content_type" &
        " already exists, not redeclaring")
when not declared(enum_ma_node_flags):
  type
    enum_ma_node_flags* = enum_ma_node_flags_570426752
else:
  static :
    hint("Declaration of " & "enum_ma_node_flags" &
        " already exists, not redeclaring")
when not declared(struct_ma_encoder):
  type
    struct_ma_encoder* = struct_ma_encoder_570426642
else:
  static :
    hint("Declaration of " & "struct_ma_encoder" &
        " already exists, not redeclaring")
when not declared(enum_ma_stream_format):
  type
    enum_ma_stream_format* = enum_ma_stream_format_570425883
else:
  static :
    hint("Declaration of " & "enum_ma_stream_format" &
        " already exists, not redeclaring")
when not declared(struct_ma_hpf):
  type
    struct_ma_hpf* = struct_ma_hpf_570426026
else:
  static :
    hint("Declaration of " & "struct_ma_hpf" &
        " already exists, not redeclaring")
when not declared(ma_pan_mode):
  type
    ma_pan_mode* = ma_pan_mode_570426104
else:
  static :
    hint("Declaration of " & "ma_pan_mode" & " already exists, not redeclaring")
when not declared(internal_ma_channel_position):
  type
    internal_ma_channel_position* = internal_ma_channel_position_570425877
else:
  static :
    hint("Declaration of " & "internal_ma_channel_position" &
        " already exists, not redeclaring")
when not declared(struct_ma_context):
  type
    struct_ma_context* = struct_ma_context_570426324
else:
  static :
    hint("Declaration of " & "struct_ma_context" &
        " already exists, not redeclaring")
when not declared(struct_ma_data_source_node):
  type
    struct_ma_data_source_node* = struct_ma_data_source_node_570426788
else:
  static :
    hint("Declaration of " & "struct_ma_data_source_node" &
        " already exists, not redeclaring")
when not declared(ma_hishelf_node):
  type
    ma_hishelf_node* = ma_hishelf_node_570426862
else:
  static :
    hint("Declaration of " & "ma_hishelf_node" &
        " already exists, not redeclaring")
when not declared(struct_ma_delay):
  type
    struct_ma_delay* = struct_ma_delay_570426090
else:
  static :
    hint("Declaration of " & "struct_ma_delay" &
        " already exists, not redeclaring")
when not declared(ma_engine):
  type
    ma_engine* = ma_engine_570426872
else:
  static :
    hint("Declaration of " & "ma_engine" & " already exists, not redeclaring")
when not declared(ma_engine_node):
  type
    ma_engine_node* = ma_engine_node_570426894
else:
  static :
    hint("Declaration of " & "ma_engine_node" &
        " already exists, not redeclaring")
when not declared(ma_allocation_callbacks):
  type
    ma_allocation_callbacks* = ma_allocation_callbacks_570425920
else:
  static :
    hint("Declaration of " & "ma_allocation_callbacks" &
        " already exists, not redeclaring")
when not declared(ma_mono_expansion_mode):
  type
    ma_mono_expansion_mode* = ma_mono_expansion_mode_570426190
else:
  static :
    hint("Declaration of " & "ma_mono_expansion_mode" &
        " already exists, not redeclaring")
when not declared(ma_device_config_coreaudio):
  type
    ma_device_config_coreaudio* = ma_device_config_coreaudio_570426388
else:
  static :
    hint("Declaration of " & "ma_device_config_coreaudio" &
        " already exists, not redeclaring")
when not declared(ma_context_config_jack):
  type
    ma_context_config_jack* = ma_context_config_jack_570426408
else:
  static :
    hint("Declaration of " & "ma_context_config_jack" &
        " already exists, not redeclaring")
when not declared(ma_encoder_seek_proc):
  type
    ma_encoder_seek_proc* = ma_encoder_seek_proc_570426646
else:
  static :
    hint("Declaration of " & "ma_encoder_seek_proc" &
        " already exists, not redeclaring")
when not declared(ma_lcg):
  type
    ma_lcg* = ma_lcg_570425924
else:
  static :
    hint("Declaration of " & "ma_lcg" & " already exists, not redeclaring")
when not declared(ma_job_queue):
  type
    ma_job_queue* = ma_job_queue_570426320
else:
  static :
    hint("Declaration of " & "ma_job_queue" & " already exists, not redeclaring")
when not declared(enum_ma_ios_session_category_option):
  type
    enum_ma_ios_session_category_option* = enum_ma_ios_session_category_option_570426378
else:
  static :
    hint("Declaration of " & "enum_ma_ios_session_category_option" &
        " already exists, not redeclaring")
when not declared(ma_encoder_write_pcm_frames_proc):
  type
    ma_encoder_write_pcm_frames_proc* = ma_encoder_write_pcm_frames_proc_570426652
else:
  static :
    hint("Declaration of " & "ma_encoder_write_pcm_frames_proc" &
        " already exists, not redeclaring")
when not declared(ma_default_vfs):
  type
    ma_default_vfs* = ma_default_vfs_570426606
else:
  static :
    hint("Declaration of " & "ma_default_vfs" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer):
  type
    ma_resource_manager_data_buffer* = ma_resource_manager_data_buffer_570426698
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer" &
        " already exists, not redeclaring")
when not declared(struct_ma_delay_node_config):
  type
    struct_ma_delay_node_config* = struct_ma_delay_node_config_570426864
else:
  static :
    hint("Declaration of " & "struct_ma_delay_node_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_resampler_config):
  type
    struct_ma_resampler_config* = struct_ma_resampler_config_570426168
else:
  static :
    hint("Declaration of " & "struct_ma_resampler_config" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_config):
  type
    ma_linear_resampler_config* = ma_linear_resampler_config_570426160
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_config" &
        " already exists, not redeclaring")
when not declared(ma_lpf1):
  type
    ma_lpf1* = ma_lpf1_570425994
else:
  static :
    hint("Declaration of " & "ma_lpf1" & " already exists, not redeclaring")
when not declared(union_ma_device_op_params):
  type
    union_ma_device_op_params* = union_ma_device_op_params_570426534
else:
  static :
    hint("Declaration of " & "union_ma_device_op_params" &
        " already exists, not redeclaring")
when not declared(enum_ma_dither_mode):
  type
    enum_ma_dither_mode* = enum_ma_dither_mode_570425891
else:
  static :
    hint("Declaration of " & "enum_ma_dither_mode" &
        " already exists, not redeclaring")
when not declared(ma_context_config_audio4):
  type
    ma_context_config_audio4* = ma_context_config_audio4_570426424
else:
  static :
    hint("Declaration of " & "ma_context_config_audio4" &
        " already exists, not redeclaring")
when not declared(enum_ma_log_level):
  type
    enum_ma_log_level* = enum_ma_log_level_570425869
else:
  static :
    hint("Declaration of " & "enum_ma_log_level" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_job_thread):
  type
    struct_ma_device_job_thread* = struct_ma_device_job_thread_570426522
else:
  static :
    hint("Declaration of " & "struct_ma_device_job_thread" &
        " already exists, not redeclaring")
when not declared(struct_ma_log_callback):
  type
    struct_ma_log_callback* = struct_ma_log_callback_570425966
else:
  static :
    hint("Declaration of " & "struct_ma_log_callback" &
        " already exists, not redeclaring")
when not declared(ma_peak2):
  type
    ma_peak2* = ma_peak2_570426064
else:
  static :
    hint("Declaration of " & "ma_peak2" & " already exists, not redeclaring")
when not declared(ma_sound_inlined):
  type
    ma_sound_inlined* = ma_sound_inlined_570426904
else:
  static :
    hint("Declaration of " & "ma_sound_inlined" &
        " already exists, not redeclaring")
when not declared(struct_ma_vec3f):
  type
    struct_ma_vec3f* = struct_ma_vec3f_570426122
else:
  static :
    hint("Declaration of " & "struct_ma_vec3f" &
        " already exists, not redeclaring")
when not declared(ma_device_job_thread_config):
  type
    ma_device_job_thread_config* = ma_device_job_thread_config_570426520
else:
  static :
    hint("Declaration of " & "ma_device_job_thread_config" &
        " already exists, not redeclaring")
when not declared(ma_encoder):
  type
    ma_encoder* = ma_encoder_570426640
else:
  static :
    hint("Declaration of " & "ma_encoder" & " already exists, not redeclaring")
when not declared(ma_delay_node_config):
  type
    ma_delay_node_config* = ma_delay_node_config_570426866
else:
  static :
    hint("Declaration of " & "ma_delay_node_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_job_type):
  type
    enum_ma_job_type* = enum_ma_job_type_570426304
else:
  static :
    hint("Declaration of " & "enum_ma_job_type" &
        " already exists, not redeclaring")
when not declared(enum_ma_aaudio_allowed_capture_policy):
  type
    enum_ma_aaudio_allowed_capture_policy* = enum_ma_aaudio_allowed_capture_policy_570426450
else:
  static :
    hint("Declaration of " & "enum_ma_aaudio_allowed_capture_policy" &
        " already exists, not redeclaring")
when not declared(enum_ma_aaudio_usage):
  type
    enum_ma_aaudio_usage* = enum_ma_aaudio_usage_570426438
else:
  static :
    hint("Declaration of " & "enum_ma_aaudio_usage" &
        " already exists, not redeclaring")
when not declared(ma_webaudio_latency_hint):
  type
    ma_webaudio_latency_hint* = ma_webaudio_latency_hint_570426484
else:
  static :
    hint("Declaration of " & "ma_webaudio_latency_hint" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener):
  type
    ma_spatializer_listener* = ma_spatializer_listener_570426148
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_alsa):
  type
    struct_ma_device_config_alsa* = struct_ma_device_config_alsa_570426402
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_alsa" &
        " already exists, not redeclaring")
when not declared(ma_device_op):
  type
    ma_device_op* = ma_device_op_570426540
else:
  static :
    hint("Declaration of " & "ma_device_op" & " already exists, not redeclaring")
when not declared(struct_ma_data_source_node_config):
  type
    struct_ma_data_source_node_config* = struct_ma_data_source_node_config_570426784
else:
  static :
    hint("Declaration of " & "struct_ma_data_source_node_config" &
        " already exists, not redeclaring")
when not declared(ma_bpf_node_config):
  type
    ma_bpf_node_config* = ma_bpf_node_config_570426826
else:
  static :
    hint("Declaration of " & "ma_bpf_node_config" &
        " already exists, not redeclaring")
when not declared(ma_device_notification_proc):
  type
    ma_device_notification_proc* = ma_device_notification_proc_570426554
else:
  static :
    hint("Declaration of " & "ma_device_notification_proc" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_alsa):
  type
    struct_ma_context_config_alsa* = struct_ma_context_config_alsa_570426398
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_alsa" &
        " already exists, not redeclaring")
when not declared(ma_node_vtable):
  type
    ma_node_vtable* = ma_node_vtable_570426762
else:
  static :
    hint("Declaration of " & "ma_node_vtable" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_null):
  type
    struct_ma_device_config_null* = struct_ma_device_config_null_570426498
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_null" &
        " already exists, not redeclaring")
when not declared(ma_waveform_type):
  type
    ma_waveform_type* = ma_waveform_type_570426660
else:
  static :
    hint("Declaration of " & "ma_waveform_type" &
        " already exists, not redeclaring")
when not declared(enum_ma_aaudio_performance_mode):
  type
    enum_ma_aaudio_performance_mode* = enum_ma_aaudio_performance_mode_570426454
else:
  static :
    hint("Declaration of " & "enum_ma_aaudio_performance_mode" &
        " already exists, not redeclaring")
when not declared(ma_bpf_node):
  type
    ma_bpf_node* = ma_bpf_node_570426830
else:
  static :
    hint("Declaration of " & "ma_bpf_node" & " already exists, not redeclaring")
when not declared(ma_slot_allocator_config):
  type
    ma_slot_allocator_config* = ma_slot_allocator_config_570426288
else:
  static :
    hint("Declaration of " & "ma_slot_allocator_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_loshelf2_config):
  type
    struct_ma_loshelf2_config* = struct_ma_loshelf2_config_570426066
else:
  static :
    hint("Declaration of " & "struct_ma_loshelf2_config" &
        " already exists, not redeclaring")
when not declared(ma_device_config_opensl):
  type
    ma_device_config_opensl* = ma_device_config_opensl_570426480
else:
  static :
    hint("Declaration of " & "ma_device_config_opensl" &
        " already exists, not redeclaring")
when not declared(struct_ma_lcg):
  type
    struct_ma_lcg* = struct_ma_lcg_570425922
else:
  static :
    hint("Declaration of " & "struct_ma_lcg" &
        " already exists, not redeclaring")
when not declared(ma_atomic_float):
  type
    ma_atomic_float* = ma_atomic_float_570425940
else:
  static :
    hint("Declaration of " & "ma_atomic_float" &
        " already exists, not redeclaring")
when not declared(struct_ma_data_converter):
  type
    struct_ma_data_converter* = struct_ma_data_converter_570426208
else:
  static :
    hint("Declaration of " & "struct_ma_data_converter" &
        " already exists, not redeclaring")
when not declared(struct_ma_biquad_node_config):
  type
    struct_ma_biquad_node_config* = struct_ma_biquad_node_config_570426800
else:
  static :
    hint("Declaration of " & "struct_ma_biquad_node_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_delay_node):
  type
    struct_ma_delay_node* = struct_ma_delay_node_570426868
else:
  static :
    hint("Declaration of " & "struct_ma_delay_node" &
        " already exists, not redeclaring")
when not declared(struct_ma_context_config_opensl):
  type
    struct_ma_context_config_opensl* = struct_ma_context_config_opensl_570426474
else:
  static :
    hint("Declaration of " & "struct_ma_context_config_opensl" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_descriptor):
  type
    struct_ma_device_descriptor* = struct_ma_device_descriptor_570426340
else:
  static :
    hint("Declaration of " & "struct_ma_device_descriptor" &
        " already exists, not redeclaring")
when not declared(ma_hpf):
  type
    ma_hpf* = ma_hpf_570426028
else:
  static :
    hint("Declaration of " & "ma_hpf" & " already exists, not redeclaring")
when not declared(ma_noise_type):
  type
    ma_noise_type* = ma_noise_type_570426680
else:
  static :
    hint("Declaration of " & "ma_noise_type" &
        " already exists, not redeclaring")
when not declared(ma_stream_format):
  type
    ma_stream_format* = ma_stream_format_570425885
else:
  static :
    hint("Declaration of " & "ma_stream_format" &
        " already exists, not redeclaring")
when not declared(ma_hishelf_config):
  type
    ma_hishelf_config* = ma_hishelf_config_570426080
else:
  static :
    hint("Declaration of " & "ma_hishelf_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_mono_expansion_mode):
  type
    enum_ma_mono_expansion_mode* = enum_ma_mono_expansion_mode_570426188
else:
  static :
    hint("Declaration of " & "enum_ma_mono_expansion_mode" &
        " already exists, not redeclaring")
when not declared(ma_sound_group):
  type
    ma_sound_group* = ma_sound_group_570426910
else:
  static :
    hint("Declaration of " & "ma_sound_group" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_page):
  type
    ma_paged_audio_buffer_page* = ma_paged_audio_buffer_page_570426240
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_page" &
        " already exists, not redeclaring")
when not declared(wchar_t):
  type
    wchar_t* = wchar_t_570426308
else:
  static :
    hint("Declaration of " & "wchar_t" & " already exists, not redeclaring")
when not declared(struct_ma_slot_allocator_group):
  type
    struct_ma_slot_allocator_group* = struct_ma_slot_allocator_group_570426290
else:
  static :
    hint("Declaration of " & "struct_ma_slot_allocator_group" &
        " already exists, not redeclaring")
when not declared(ma_seek_origin):
  type
    ma_seek_origin* = ma_seek_origin_570426594
else:
  static :
    hint("Declaration of " & "ma_seek_origin" &
        " already exists, not redeclaring")
when not declared(ma_biquad_node_config):
  type
    ma_biquad_node_config* = ma_biquad_node_config_570426802
else:
  static :
    hint("Declaration of " & "ma_biquad_node_config" &
        " already exists, not redeclaring")
when not declared(ma_node_base):
  type
    ma_node_base* = ma_node_base_570426776
else:
  static :
    hint("Declaration of " & "ma_node_base" & " already exists, not redeclaring")
when not declared(ma_device_config_null):
  type
    ma_device_config_null* = ma_device_config_null_570426500
else:
  static :
    hint("Declaration of " & "ma_device_config_null" &
        " already exists, not redeclaring")
when not declared(ma_attenuation_model):
  type
    ma_attenuation_model* = ma_attenuation_model_570426132
else:
  static :
    hint("Declaration of " & "ma_attenuation_model" &
        " already exists, not redeclaring")
when not declared(ma_ios_session_category_option):
  type
    ma_ios_session_category_option* = ma_ios_session_category_option_570426380
else:
  static :
    hint("Declaration of " & "ma_ios_session_category_option" &
        " already exists, not redeclaring")
when not declared(ma_engine_config):
  type
    ma_engine_config* = ma_engine_config_570426916
else:
  static :
    hint("Declaration of " & "ma_engine_config" &
        " already exists, not redeclaring")
when not declared(ma_hpf2):
  type
    ma_hpf2* = ma_hpf2_570426020
else:
  static :
    hint("Declaration of " & "ma_hpf2" & " already exists, not redeclaring")
when not declared(struct_ma_device_config_winmm):
  type
    struct_ma_device_config_winmm* = struct_ma_device_config_winmm_570426370
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_winmm" &
        " already exists, not redeclaring")
when not declared(ma_resample_algorithm):
  type
    ma_resample_algorithm* = ma_resample_algorithm_570426178
else:
  static :
    hint("Declaration of " & "ma_resample_algorithm" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_wasapi):
  type
    struct_ma_device_config_wasapi* = struct_ma_device_config_wasapi_570426354
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_wasapi" &
        " already exists, not redeclaring")
when not declared(ma_uint8):
  type
    ma_uint8* = ma_uint8_570425825
else:
  static :
    hint("Declaration of " & "ma_uint8" & " already exists, not redeclaring")
when not declared(struct_ma_log):
  type
    struct_ma_log* = struct_ma_log_570425970
else:
  static :
    hint("Declaration of " & "struct_ma_log" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer):
  type
    ma_audio_buffer* = ma_audio_buffer_570426238
else:
  static :
    hint("Declaration of " & "ma_audio_buffer" &
        " already exists, not redeclaring")
when not declared(struct_ma_noise_config):
  type
    struct_ma_noise_config* = struct_ma_noise_config_570426682
else:
  static :
    hint("Declaration of " & "struct_ma_noise_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_standard_sample_rate):
  type
    enum_ma_standard_sample_rate* = enum_ma_standard_sample_rate_570425899
else:
  static :
    hint("Declaration of " & "enum_ma_standard_sample_rate" &
        " already exists, not redeclaring")
when not declared(ma_noise):
  type
    ma_noise* = ma_noise_570426688
else:
  static :
    hint("Declaration of " & "ma_noise" & " already exists, not redeclaring")
when not declared(struct_ma_atomic_float):
  type
    struct_ma_atomic_float* = struct_ma_atomic_float_570425938
else:
  static :
    hint("Declaration of " & "struct_ma_atomic_float" &
        " already exists, not redeclaring")
when not declared(ma_wchar_win32):
  type
    ma_wchar_win32* = ma_wchar_win32_570425867
else:
  static :
    hint("Declaration of " & "ma_wchar_win32" &
        " already exists, not redeclaring")
when not declared(struct_ma_engine):
  type
    struct_ma_engine* = struct_ma_engine_570426874
else:
  static :
    hint("Declaration of " & "struct_ma_engine" &
        " already exists, not redeclaring")
when not declared(struct_ma_loshelf_node):
  type
    struct_ma_loshelf_node* = struct_ma_loshelf_node_570426852
else:
  static :
    hint("Declaration of " & "struct_ma_loshelf_node" &
        " already exists, not redeclaring")
when not declared(enum_ma_device_type):
  type
    enum_ma_device_type* = enum_ma_device_type_570426558
else:
  static :
    hint("Declaration of " & "enum_ma_device_type" &
        " already exists, not redeclaring")
when not declared(struct_ma_sound_config):
  type
    struct_ma_sound_config* = struct_ma_sound_config_570426900
else:
  static :
    hint("Declaration of " & "struct_ma_sound_config" &
        " already exists, not redeclaring")
when not declared(ma_atomic_vec3f):
  type
    ma_atomic_vec3f* = ma_atomic_vec3f_570426128
else:
  static :
    hint("Declaration of " & "ma_atomic_vec3f" &
        " already exists, not redeclaring")
when not declared(struct_ma_hishelf2_config):
  type
    struct_ma_hishelf2_config* = struct_ma_hishelf2_config_570426076
else:
  static :
    hint("Declaration of " & "struct_ma_hishelf2_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_fader_config):
  type
    struct_ma_fader_config* = struct_ma_fader_config_570426114
else:
  static :
    hint("Declaration of " & "struct_ma_fader_config" &
        " already exists, not redeclaring")
when not declared(ma_standard_channel_map):
  type
    ma_standard_channel_map* = ma_standard_channel_map_570425916
else:
  static :
    hint("Declaration of " & "ma_standard_channel_map" &
        " already exists, not redeclaring")
when not declared(struct_ma_node_config):
  type
    struct_ma_node_config* = struct_ma_node_config_570426764
else:
  static :
    hint("Declaration of " & "struct_ma_node_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_webaudio_latency_hint):
  type
    enum_ma_webaudio_latency_hint* = enum_ma_webaudio_latency_hint_570426482
else:
  static :
    hint("Declaration of " & "enum_ma_webaudio_latency_hint" &
        " already exists, not redeclaring")
when not declared(ma_vec3f):
  type
    ma_vec3f* = ma_vec3f_570426124
else:
  static :
    hint("Declaration of " & "ma_vec3f" & " already exists, not redeclaring")
when not declared(struct_ma_resource_manager_data_supply):
  type
    struct_ma_resource_manager_data_supply* = struct_ma_resource_manager_data_supply_570426734
else:
  static :
    hint("Declaration of " & "struct_ma_resource_manager_data_supply" &
        " already exists, not redeclaring")
when not declared(ma_event):
  type
    ma_event* = ma_event_570425958
else:
  static :
    hint("Declaration of " & "ma_event" & " already exists, not redeclaring")
when not declared(ma_bpf_config):
  type
    ma_bpf_config* = ma_bpf_config_570426040
else:
  static :
    hint("Declaration of " & "ma_bpf_config" &
        " already exists, not redeclaring")
when not declared(enum_ma_pan_mode):
  type
    enum_ma_pan_mode* = enum_ma_pan_mode_570426102
else:
  static :
    hint("Declaration of " & "enum_ma_pan_mode" &
        " already exists, not redeclaring")
when not declared(ma_waveform):
  type
    ma_waveform* = ma_waveform_570426668
else:
  static :
    hint("Declaration of " & "ma_waveform" & " already exists, not redeclaring")
when not declared(ma_open_mode_flags):
  type
    ma_open_mode_flags* = ma_open_mode_flags_570426590
else:
  static :
    hint("Declaration of " & "ma_open_mode_flags" &
        " already exists, not redeclaring")
when not declared(struct_ma_lpf_config):
  type
    struct_ma_lpf_config* = struct_ma_lpf_config_570426000
else:
  static :
    hint("Declaration of " & "struct_ma_lpf_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_bpf2):
  type
    struct_ma_bpf2* = struct_ma_bpf2_570426034
else:
  static :
    hint("Declaration of " & "struct_ma_bpf2" &
        " already exists, not redeclaring")
when not declared(ma_engine_process_proc):
  type
    ma_engine_process_proc* = ma_engine_process_proc_570426912
else:
  static :
    hint("Declaration of " & "ma_engine_process_proc" &
        " already exists, not redeclaring")
when not declared(struct_ma_biquad_config):
  type
    struct_ma_biquad_config* = struct_ma_biquad_config_570425978
else:
  static :
    hint("Declaration of " & "struct_ma_biquad_config" &
        " already exists, not redeclaring")
when not declared(ma_device_config_jack):
  type
    ma_device_config_jack* = ma_device_config_jack_570426412
else:
  static :
    hint("Declaration of " & "ma_device_config_jack" &
        " already exists, not redeclaring")
when not declared(ma_context_config_opensl):
  type
    ma_context_config_opensl* = ma_context_config_opensl_570426476
else:
  static :
    hint("Declaration of " & "ma_context_config_opensl" &
        " already exists, not redeclaring")
when not declared(struct_ma_file_info):
  type
    struct_ma_file_info* = struct_ma_file_info_570426596
else:
  static :
    hint("Declaration of " & "struct_ma_file_info" &
        " already exists, not redeclaring")
when not declared(struct_ma_sound_notifications):
  type
    struct_ma_sound_notifications* = struct_ma_sound_notifications_570426896
else:
  static :
    hint("Declaration of " & "struct_ma_sound_notifications" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_config):
  type
    ma_data_converter_config* = ma_data_converter_config_570426202
else:
  static :
    hint("Declaration of " & "ma_data_converter_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_bpf_config):
  type
    struct_ma_bpf_config* = struct_ma_bpf_config_570426038
else:
  static :
    hint("Declaration of " & "struct_ma_bpf_config" &
        " already exists, not redeclaring")
when not declared(union_ma_timer):
  type
    union_ma_timer* = union_ma_timer_570426566
else:
  static :
    hint("Declaration of " & "union_ma_timer" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler):
  type
    ma_linear_resampler* = ma_linear_resampler_570426164
else:
  static :
    hint("Declaration of " & "ma_linear_resampler" &
        " already exists, not redeclaring")
when not declared(ma_context_config_alsa):
  type
    ma_context_config_alsa* = ma_context_config_alsa_570426400
else:
  static :
    hint("Declaration of " & "ma_context_config_alsa" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_op):
  type
    struct_ma_device_op* = struct_ma_device_op_570426538
else:
  static :
    hint("Declaration of " & "struct_ma_device_op" &
        " already exists, not redeclaring")
when not declared(struct_ma_spatializer_listener):
  type
    struct_ma_spatializer_listener* = struct_ma_spatializer_listener_570426146
else:
  static :
    hint("Declaration of " & "struct_ma_spatializer_listener" &
        " already exists, not redeclaring")
when not declared(enum_ma_opensl_recording_preset):
  type
    enum_ma_opensl_recording_preset* = enum_ma_opensl_recording_preset_570426470
else:
  static :
    hint("Declaration of " & "enum_ma_opensl_recording_preset" &
        " already exists, not redeclaring")
when not declared(enum_ma_attenuation_model):
  type
    enum_ma_attenuation_model* = enum_ma_attenuation_model_570426130
else:
  static :
    hint("Declaration of " & "enum_ma_attenuation_model" &
        " already exists, not redeclaring")
when not declared(struct_ma_slot_allocator):
  type
    struct_ma_slot_allocator* = struct_ma_slot_allocator_570426294
else:
  static :
    hint("Declaration of " & "struct_ma_slot_allocator" &
        " already exists, not redeclaring")
when not declared(ma_spinlock):
  type
    ma_spinlock* = ma_spinlock_570425946
else:
  static :
    hint("Declaration of " & "ma_spinlock" & " already exists, not redeclaring")
when not declared(ma_notch2_config):
  type
    ma_notch2_config* = ma_notch2_config_570426048
else:
  static :
    hint("Declaration of " & "ma_notch2_config" &
        " already exists, not redeclaring")
when not declared(struct_ma_device_config_dsound):
  type
    struct_ma_device_config_dsound* = struct_ma_device_config_dsound_570426362
else:
  static :
    hint("Declaration of " & "struct_ma_device_config_dsound" &
        " already exists, not redeclaring")
when not declared(ma_decoding_backend_config):
  type
    ma_decoding_backend_config* = ma_decoding_backend_config_570426624
else:
  static :
    hint("Declaration of " & "ma_decoding_backend_config" &
        " already exists, not redeclaring")
when not declared(struct_darwin_pthread_handler_rec):
  type
    struct_darwin_pthread_handler_rec* = struct_darwin_pthread_handler_rec_570426930
else:
  static :
    hint("Declaration of " & "struct_darwin_pthread_handler_rec" &
        " already exists, not redeclaring")
when not declared(ma_aaudio_allowed_capture_policy):
  type
    ma_aaudio_allowed_capture_policy* = ma_aaudio_allowed_capture_policy_570426452
else:
  static :
    hint("Declaration of " & "ma_aaudio_allowed_capture_policy" &
        " already exists, not redeclaring")
when not declared(ma_device_notification_type):
  type
    ma_device_notification_type* = ma_device_notification_type_570426548
else:
  static :
    hint("Declaration of " & "ma_device_notification_type" &
        " already exists, not redeclaring")
when not declared(struct_ma_hishelf_node_config):
  type
    struct_ma_hishelf_node_config* = struct_ma_hishelf_node_config_570426856
else:
  static :
    hint("Declaration of " & "struct_ma_hishelf_node_config" &
        " already exists, not redeclaring")
when not declared(MA_VERSION_MAJOR):
  when 0 is static:
    const
      MA_VERSION_MAJOR* = 0  ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3761:9
  else:
    let MA_VERSION_MAJOR* = 0 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3761:9
else:
  static :
    hint("Declaration of " & "MA_VERSION_MAJOR" &
        " already exists, not redeclaring")
when not declared(MA_VERSION_MINOR):
  when 11 is static:
    const
      MA_VERSION_MINOR* = 11 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3762:9
  else:
    let MA_VERSION_MINOR* = 11 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3762:9
else:
  static :
    hint("Declaration of " & "MA_VERSION_MINOR" &
        " already exists, not redeclaring")
when not declared(MA_VERSION_REVISION):
  when 23 is static:
    const
      MA_VERSION_REVISION* = 23 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3763:9
  else:
    let MA_VERSION_REVISION* = 23 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3763:9
else:
  static :
    hint("Declaration of " & "MA_VERSION_REVISION" &
        " already exists, not redeclaring")
when not declared(MA_SIZEOF_PTR):
  when 8 is static:
    const
      MA_SIZEOF_PTR* = 8     ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3781:13
  else:
    let MA_SIZEOF_PTR* = 8   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3781:13
else:
  static :
    hint("Declaration of " & "MA_SIZEOF_PTR" &
        " already exists, not redeclaring")
when not declared(MA_TRUE):
  when 1 is static:
    const
      MA_TRUE* = 1           ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3833:9
  else:
    let MA_TRUE* = 1         ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3833:9
else:
  static :
    hint("Declaration of " & "MA_TRUE" & " already exists, not redeclaring")
when not declared(MA_FALSE):
  when 0 is static:
    const
      MA_FALSE* = 0          ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3834:9
  else:
    let MA_FALSE* = 0        ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3834:9
else:
  static :
    hint("Declaration of " & "MA_FALSE" & " already exists, not redeclaring")
when not declared(MA_SIZE_MAX):
  when 4294967295 is static:
    const
      MA_SIZE_MAX* = 4294967295'i64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3867:13
  else:
    let MA_SIZE_MAX* = 4294967295'i64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:3867:13
else:
  static :
    hint("Declaration of " & "MA_SIZE_MAX" & " already exists, not redeclaring")
when not declared(MA_GNUC_INLINE_HINT):
  when inline is typedesc:
    type
      MA_GNUC_INLINE_HINT* = inline ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4004:17
  else:
    when inline is static:
      const
        MA_GNUC_INLINE_HINT* = inline ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4004:17
    else:
      let MA_GNUC_INLINE_HINT* = inline ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4004:17
else:
  static :
    hint("Declaration of " & "MA_GNUC_INLINE_HINT" &
        " already exists, not redeclaring")
when not declared(MA_API):
  when extern is typedesc:
    type
      MA_API* = extern       ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4049:17
  else:
    when extern is static:
      const
        MA_API* = extern     ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4049:17
    else:
      let MA_API* = extern   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4049:17
else:
  static :
    hint("Declaration of " & "MA_API" & " already exists, not redeclaring")
when not declared(MA_SIMD_ALIGNMENT):
  when 32 is static:
    const
      MA_SIMD_ALIGNMENT* = 32 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4063:9
  else:
    let MA_SIMD_ALIGNMENT* = 32 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4063:9
else:
  static :
    hint("Declaration of " & "MA_SIMD_ALIGNMENT" &
        " already exists, not redeclaring")
when not declared(MA_DEFAULT_FORMAT):
  when ma_format_f32 is typedesc:
    type
      MA_DEFAULT_FORMAT* = ma_format_f32 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4126:9
  else:
    when ma_format_f32 is static:
      const
        MA_DEFAULT_FORMAT* = ma_format_f32 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4126:9
    else:
      let MA_DEFAULT_FORMAT* = ma_format_f32 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4126:9
else:
  static :
    hint("Declaration of " & "MA_DEFAULT_FORMAT" &
        " already exists, not redeclaring")
when not declared(MA_DEFAULT_CHANNELS):
  when 2 is static:
    const
      MA_DEFAULT_CHANNELS* = 2 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4131:9
  else:
    let MA_DEFAULT_CHANNELS* = 2 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4131:9
else:
  static :
    hint("Declaration of " & "MA_DEFAULT_CHANNELS" &
        " already exists, not redeclaring")
when not declared(MA_DEFAULT_SAMPLE_RATE):
  when 48000 is static:
    const
      MA_DEFAULT_SAMPLE_RATE* = 48000 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4136:9
  else:
    let MA_DEFAULT_SAMPLE_RATE* = 48000 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4136:9
else:
  static :
    hint("Declaration of " & "MA_DEFAULT_SAMPLE_RATE" &
        " already exists, not redeclaring")
when not declared(MA_MIN_CHANNELS):
  when 1 is static:
    const
      MA_MIN_CHANNELS* = 1   ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4344:9
  else:
    let MA_MIN_CHANNELS* = 1 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4344:9
else:
  static :
    hint("Declaration of " & "MA_MIN_CHANNELS" &
        " already exists, not redeclaring")
when not declared(MA_MAX_CHANNELS):
  when 254 is static:
    const
      MA_MAX_CHANNELS* = 254 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4346:9
  else:
    let MA_MAX_CHANNELS* = 254 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4346:9
else:
  static :
    hint("Declaration of " & "MA_MAX_CHANNELS" &
        " already exists, not redeclaring")
when not declared(MA_MAX_FILTER_ORDER):
  when 8 is static:
    const
      MA_MAX_FILTER_ORDER* = 8 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4350:9
  else:
    let MA_MAX_FILTER_ORDER* = 8 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4350:9
else:
  static :
    hint("Declaration of " & "MA_MAX_FILTER_ORDER" &
        " already exists, not redeclaring")
when not declared(MA_MAX_LOG_CALLBACKS):
  when 4 is static:
    const
      MA_MAX_LOG_CALLBACKS* = 4 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4608:9
  else:
    let MA_MAX_LOG_CALLBACKS* = 4 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:4608:9
else:
  static :
    hint("Declaration of " & "MA_MAX_LOG_CALLBACKS" &
        " already exists, not redeclaring")
when not declared(MA_CHANNEL_INDEX_NULL):
  when 255 is static:
    const
      MA_CHANNEL_INDEX_NULL* = 255 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5797:9
  else:
    let MA_CHANNEL_INDEX_NULL* = 255 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5797:9
else:
  static :
    hint("Declaration of " & "MA_CHANNEL_INDEX_NULL" &
        " already exists, not redeclaring")
when not declared(MA_DATA_SOURCE_SELF_MANAGED_RANGE_AND_LOOP_POINT):
  when 1 is static:
    const
      MA_DATA_SOURCE_SELF_MANAGED_RANGE_AND_LOOP_POINT* = 1 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5921:9
  else:
    let MA_DATA_SOURCE_SELF_MANAGED_RANGE_AND_LOOP_POINT* = 1 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:5921:9
else:
  static :
    hint("Declaration of " & "MA_DATA_SOURCE_SELF_MANAGED_RANGE_AND_LOOP_POINT" &
        " already exists, not redeclaring")
when not declared(MA_MAX_STOCK_DEVICE_BACKENDS):
  when 64 is static:
    const
      MA_MAX_STOCK_DEVICE_BACKENDS* = 64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7157:9
  else:
    let MA_MAX_STOCK_DEVICE_BACKENDS* = 64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7157:9
else:
  static :
    hint("Declaration of " & "MA_MAX_STOCK_DEVICE_BACKENDS" &
        " already exists, not redeclaring")
when not declared(MA_MAX_DEVICE_NAME_LENGTH):
  when 255 is static:
    const
      MA_MAX_DEVICE_NAME_LENGTH* = 255 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7480:9
  else:
    let MA_MAX_DEVICE_NAME_LENGTH* = 255 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:7480:9
else:
  static :
    hint("Declaration of " & "MA_MAX_DEVICE_NAME_LENGTH" &
        " already exists, not redeclaring")
when not declared(MA_RESOURCE_MANAGER_MAX_JOB_THREAD_COUNT):
  when 64 is static:
    const
      MA_RESOURCE_MANAGER_MAX_JOB_THREAD_COUNT* = 64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10108:9
  else:
    let MA_RESOURCE_MANAGER_MAX_JOB_THREAD_COUNT* = 64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10108:9
else:
  static :
    hint("Declaration of " & "MA_RESOURCE_MANAGER_MAX_JOB_THREAD_COUNT" &
        " already exists, not redeclaring")
when not declared(MA_MAX_NODE_BUS_COUNT):
  when 254 is static:
    const
      MA_MAX_NODE_BUS_COUNT* = 254 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10362:9
  else:
    let MA_MAX_NODE_BUS_COUNT* = 254 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10362:9
else:
  static :
    hint("Declaration of " & "MA_MAX_NODE_BUS_COUNT" &
        " already exists, not redeclaring")
when not declared(MA_MAX_NODE_LOCAL_BUS_COUNT):
  when 2 is static:
    const
      MA_MAX_NODE_LOCAL_BUS_COUNT* = 2 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10367:9
  else:
    let MA_MAX_NODE_LOCAL_BUS_COUNT* = 2 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10367:9
else:
  static :
    hint("Declaration of " & "MA_MAX_NODE_LOCAL_BUS_COUNT" &
        " already exists, not redeclaring")
when not declared(MA_NODE_BUS_COUNT_UNKNOWN):
  when 255 is static:
    const
      MA_NODE_BUS_COUNT_UNKNOWN* = 255 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10371:9
  else:
    let MA_NODE_BUS_COUNT_UNKNOWN* = 255 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10371:9
else:
  static :
    hint("Declaration of " & "MA_NODE_BUS_COUNT_UNKNOWN" &
        " already exists, not redeclaring")
when not declared(MA_ENGINE_MAX_LISTENERS):
  when 4 is static:
    const
      MA_ENGINE_MAX_LISTENERS* = 4 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10871:9
  else:
    let MA_ENGINE_MAX_LISTENERS* = 4 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10871:9
else:
  static :
    hint("Declaration of " & "MA_ENGINE_MAX_LISTENERS" &
        " already exists, not redeclaring")
when not declared(MA_SOUND_SOURCE_CHANNEL_COUNT):
  when 4294967295 is static:
    const
      MA_SOUND_SOURCE_CHANNEL_COUNT* = 4294967295'i64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10940:9
  else:
    let MA_SOUND_SOURCE_CHANNEL_COUNT* = 4294967295'i64 ## Generated based on /private/var/folders/9j/whwn7jfn3_d2s2c3w4gxx0qr0000gn/T/opencode/ma_regen/miniaudio/miniaudio.h:10940:9
else:
  static :
    hint("Declaration of " & "MA_SOUND_SOURCE_CHANNEL_COUNT" &
        " already exists, not redeclaring")
when not declared(ma_strncpy_s):
  proc ma_strncpy_s*(dst: cstring; dstSizeInBytes: uint; src: cstring;
                     count: uint): int32 {.cdecl, importc: "ma_strncpy_s".}
else:
  static :
    hint("Declaration of " & "ma_strncpy_s" & " already exists, not redeclaring")
when not declared(ma_standard_sample_rates):
  var ma_standard_sample_rates* {.importc: "ma_standard_sample_rates".}: ptr UncheckedArray[
      ma_uint32_570425834]
else:
  static :
    hint("Declaration of " & "ma_standard_sample_rates" &
        " already exists, not redeclaring")
when not declared(ma_standard_sample_rate_count):
  var ma_standard_sample_rate_count* {.importc: "ma_standard_sample_rate_count".}: ma_uint32_570425834
else:
  static :
    hint("Declaration of " & "ma_standard_sample_rate_count" &
        " already exists, not redeclaring")
when not declared(ma_version):
  proc ma_version*(pMajor: ptr ma_uint32_570425834; pMinor: ptr ma_uint32_570425834;
                   pRevision: ptr ma_uint32_570425834): void {.cdecl,
      importc: "ma_version".}
else:
  static :
    hint("Declaration of " & "ma_version" & " already exists, not redeclaring")
when not declared(ma_version_string):
  proc ma_version_string*(): cstring {.cdecl, importc: "ma_version_string".}
else:
  static :
    hint("Declaration of " & "ma_version_string" &
        " already exists, not redeclaring")
when not declared(ma_log_callback_init):
  proc ma_log_callback_init*(onLog: ma_log_callback_proc_570425965;
                             pUserData: pointer): ma_log_callback_570425969 {.
      cdecl, importc: "ma_log_callback_init".}
else:
  static :
    hint("Declaration of " & "ma_log_callback_init" &
        " already exists, not redeclaring")
when not declared(ma_log_init):
  proc ma_log_init*(pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                    pLog: ptr ma_log_570425973): ma_result_570425882 {.cdecl,
      importc: "ma_log_init".}
else:
  static :
    hint("Declaration of " & "ma_log_init" & " already exists, not redeclaring")
when not declared(ma_log_uninit):
  proc ma_log_uninit*(pLog: ptr ma_log_570425973): void {.cdecl,
      importc: "ma_log_uninit".}
else:
  static :
    hint("Declaration of " & "ma_log_uninit" &
        " already exists, not redeclaring")
when not declared(ma_log_register_callback):
  proc ma_log_register_callback*(pLog: ptr ma_log_570425973;
                                 callback: ma_log_callback_570425969): ma_result_570425882 {.
      cdecl, importc: "ma_log_register_callback".}
else:
  static :
    hint("Declaration of " & "ma_log_register_callback" &
        " already exists, not redeclaring")
when not declared(ma_log_unregister_callback):
  proc ma_log_unregister_callback*(pLog: ptr ma_log_570425973;
                                   callback: ma_log_callback_570425969): ma_result_570425882 {.
      cdecl, importc: "ma_log_unregister_callback".}
else:
  static :
    hint("Declaration of " & "ma_log_unregister_callback" &
        " already exists, not redeclaring")
when not declared(ma_log_post):
  proc ma_log_post*(pLog: ptr ma_log_570425973; level: ma_uint32_570425834;
                    pMessage: cstring): ma_result_570425882 {.cdecl,
      importc: "ma_log_post".}
else:
  static :
    hint("Declaration of " & "ma_log_post" & " already exists, not redeclaring")
when not declared(ma_log_postv):
  proc ma_log_postv*(pLog: ptr ma_log_570425973; level: ma_uint32_570425834;
                     pFormat: cstring): ma_result_570425882 {.cdecl, varargs,
      importc: "ma_log_postv".}
else:
  static :
    hint("Declaration of " & "ma_log_postv" & " already exists, not redeclaring")
when not declared(ma_log_postf):
  proc ma_log_postf*(pLog: ptr ma_log_570425973; level: ma_uint32_570425834;
                     pFormat: cstring): ma_result_570425882 {.cdecl, varargs,
      importc: "ma_log_postf".}
else:
  static :
    hint("Declaration of " & "ma_log_postf" & " already exists, not redeclaring")
when not declared(ma_dlopen):
  proc ma_dlopen*(pLog: ptr ma_log_570425973; filename: cstring): ma_handle_570425850 {.
      cdecl, importc: "ma_dlopen".}
else:
  static :
    hint("Declaration of " & "ma_dlopen" & " already exists, not redeclaring")
when not declared(ma_dlclose):
  proc ma_dlclose*(pLog: ptr ma_log_570425973; handle: ma_handle_570425850): void {.
      cdecl, importc: "ma_dlclose".}
else:
  static :
    hint("Declaration of " & "ma_dlclose" & " already exists, not redeclaring")
when not declared(ma_dlsym):
  proc ma_dlsym*(pLog: ptr ma_log_570425973; handle: ma_handle_570425850;
                 symbol: cstring): ma_proc_570425854 {.cdecl,
      importc: "ma_dlsym".}
else:
  static :
    hint("Declaration of " & "ma_dlsym" & " already exists, not redeclaring")
when not declared(ma_biquad_config_init):
  proc ma_biquad_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                              b0: float64; b1: float64; b2: float64;
                              a0: float64; a1: float64; a2: float64): ma_biquad_config_570425981 {.
      cdecl, importc: "ma_biquad_config_init".}
else:
  static :
    hint("Declaration of " & "ma_biquad_config_init" &
        " already exists, not redeclaring")
when not declared(ma_biquad_get_heap_size):
  proc ma_biquad_get_heap_size*(pConfig: ptr ma_biquad_config_570425981;
                                pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_biquad_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_biquad_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_biquad_init_preallocated):
  proc ma_biquad_init_preallocated*(pConfig: ptr ma_biquad_config_570425981;
                                    pHeap: pointer; pBQ: ptr ma_biquad_570425985): ma_result_570425882 {.
      cdecl, importc: "ma_biquad_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_biquad_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_biquad_init):
  proc ma_biquad_init*(pConfig: ptr ma_biquad_config_570425981;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                       pBQ: ptr ma_biquad_570425985): ma_result_570425882 {.
      cdecl, importc: "ma_biquad_init".}
else:
  static :
    hint("Declaration of " & "ma_biquad_init" &
        " already exists, not redeclaring")
when not declared(ma_biquad_uninit):
  proc ma_biquad_uninit*(pBQ: ptr ma_biquad_570425985;
                         pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_biquad_uninit".}
else:
  static :
    hint("Declaration of " & "ma_biquad_uninit" &
        " already exists, not redeclaring")
when not declared(ma_biquad_reinit):
  proc ma_biquad_reinit*(pConfig: ptr ma_biquad_config_570425981;
                         pBQ: ptr ma_biquad_570425985): ma_result_570425882 {.
      cdecl, importc: "ma_biquad_reinit".}
else:
  static :
    hint("Declaration of " & "ma_biquad_reinit" &
        " already exists, not redeclaring")
when not declared(ma_biquad_clear_cache):
  proc ma_biquad_clear_cache*(pBQ: ptr ma_biquad_570425985): ma_result_570425882 {.
      cdecl, importc: "ma_biquad_clear_cache".}
else:
  static :
    hint("Declaration of " & "ma_biquad_clear_cache" &
        " already exists, not redeclaring")
when not declared(ma_biquad_process_pcm_frames):
  proc ma_biquad_process_pcm_frames*(pBQ: ptr ma_biquad_570425985;
                                     pFramesOut: pointer; pFramesIn: pointer;
                                     frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_biquad_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_biquad_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_biquad_get_latency):
  proc ma_biquad_get_latency*(pBQ: ptr ma_biquad_570425985): ma_uint32_570425834 {.
      cdecl, importc: "ma_biquad_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_biquad_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_lpf1_config_init):
  proc ma_lpf1_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                            sampleRate: ma_uint32_570425834;
                            cutoffFrequency: float64): ma_lpf1_config_570425989 {.
      cdecl, importc: "ma_lpf1_config_init".}
else:
  static :
    hint("Declaration of " & "ma_lpf1_config_init" &
        " already exists, not redeclaring")
when not declared(ma_lpf2_config_init):
  proc ma_lpf2_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                            sampleRate: ma_uint32_570425834;
                            cutoffFrequency: float64; q: float64): ma_lpf2_config_570425991 {.
      cdecl, importc: "ma_lpf2_config_init".}
else:
  static :
    hint("Declaration of " & "ma_lpf2_config_init" &
        " already exists, not redeclaring")
when not declared(ma_lpf1_get_heap_size):
  proc ma_lpf1_get_heap_size*(pConfig: ptr ma_lpf1_config_570425989;
                              pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_lpf1_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_lpf1_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_lpf1_init_preallocated):
  proc ma_lpf1_init_preallocated*(pConfig: ptr ma_lpf1_config_570425989;
                                  pHeap: pointer; pLPF: ptr ma_lpf1_570425995): ma_result_570425882 {.
      cdecl, importc: "ma_lpf1_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_lpf1_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_lpf1_init):
  proc ma_lpf1_init*(pConfig: ptr ma_lpf1_config_570425989;
                     pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                     pLPF: ptr ma_lpf1_570425995): ma_result_570425882 {.cdecl,
      importc: "ma_lpf1_init".}
else:
  static :
    hint("Declaration of " & "ma_lpf1_init" & " already exists, not redeclaring")
when not declared(ma_lpf1_uninit):
  proc ma_lpf1_uninit*(pLPF: ptr ma_lpf1_570425995;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_lpf1_uninit".}
else:
  static :
    hint("Declaration of " & "ma_lpf1_uninit" &
        " already exists, not redeclaring")
when not declared(ma_lpf1_reinit):
  proc ma_lpf1_reinit*(pConfig: ptr ma_lpf1_config_570425989; pLPF: ptr ma_lpf1_570425995): ma_result_570425882 {.
      cdecl, importc: "ma_lpf1_reinit".}
else:
  static :
    hint("Declaration of " & "ma_lpf1_reinit" &
        " already exists, not redeclaring")
when not declared(ma_lpf1_clear_cache):
  proc ma_lpf1_clear_cache*(pLPF: ptr ma_lpf1_570425995): ma_result_570425882 {.
      cdecl, importc: "ma_lpf1_clear_cache".}
else:
  static :
    hint("Declaration of " & "ma_lpf1_clear_cache" &
        " already exists, not redeclaring")
when not declared(ma_lpf1_process_pcm_frames):
  proc ma_lpf1_process_pcm_frames*(pLPF: ptr ma_lpf1_570425995;
                                   pFramesOut: pointer; pFramesIn: pointer;
                                   frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_lpf1_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_lpf1_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_lpf1_get_latency):
  proc ma_lpf1_get_latency*(pLPF: ptr ma_lpf1_570425995): ma_uint32_570425834 {.
      cdecl, importc: "ma_lpf1_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_lpf1_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_lpf2_get_heap_size):
  proc ma_lpf2_get_heap_size*(pConfig: ptr ma_lpf2_config_570425991;
                              pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_lpf2_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_lpf2_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_lpf2_init_preallocated):
  proc ma_lpf2_init_preallocated*(pConfig: ptr ma_lpf2_config_570425991;
                                  pHeap: pointer; pHPF: ptr ma_lpf2_570425999): ma_result_570425882 {.
      cdecl, importc: "ma_lpf2_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_lpf2_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_lpf2_init):
  proc ma_lpf2_init*(pConfig: ptr ma_lpf2_config_570425991;
                     pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                     pLPF: ptr ma_lpf2_570425999): ma_result_570425882 {.cdecl,
      importc: "ma_lpf2_init".}
else:
  static :
    hint("Declaration of " & "ma_lpf2_init" & " already exists, not redeclaring")
when not declared(ma_lpf2_uninit):
  proc ma_lpf2_uninit*(pLPF: ptr ma_lpf2_570425999;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_lpf2_uninit".}
else:
  static :
    hint("Declaration of " & "ma_lpf2_uninit" &
        " already exists, not redeclaring")
when not declared(ma_lpf2_reinit):
  proc ma_lpf2_reinit*(pConfig: ptr ma_lpf2_config_570425991; pLPF: ptr ma_lpf2_570425999): ma_result_570425882 {.
      cdecl, importc: "ma_lpf2_reinit".}
else:
  static :
    hint("Declaration of " & "ma_lpf2_reinit" &
        " already exists, not redeclaring")
when not declared(ma_lpf2_clear_cache):
  proc ma_lpf2_clear_cache*(pLPF: ptr ma_lpf2_570425999): ma_result_570425882 {.
      cdecl, importc: "ma_lpf2_clear_cache".}
else:
  static :
    hint("Declaration of " & "ma_lpf2_clear_cache" &
        " already exists, not redeclaring")
when not declared(ma_lpf2_process_pcm_frames):
  proc ma_lpf2_process_pcm_frames*(pLPF: ptr ma_lpf2_570425999;
                                   pFramesOut: pointer; pFramesIn: pointer;
                                   frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_lpf2_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_lpf2_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_lpf2_get_latency):
  proc ma_lpf2_get_latency*(pLPF: ptr ma_lpf2_570425999): ma_uint32_570425834 {.
      cdecl, importc: "ma_lpf2_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_lpf2_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_lpf_config_init):
  proc ma_lpf_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                           sampleRate: ma_uint32_570425834;
                           cutoffFrequency: float64; order: ma_uint32_570425834): ma_lpf_config_570426003 {.
      cdecl, importc: "ma_lpf_config_init".}
else:
  static :
    hint("Declaration of " & "ma_lpf_config_init" &
        " already exists, not redeclaring")
when not declared(ma_lpf_get_heap_size):
  proc ma_lpf_get_heap_size*(pConfig: ptr ma_lpf_config_570426003;
                             pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_lpf_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_lpf_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_lpf_init_preallocated):
  proc ma_lpf_init_preallocated*(pConfig: ptr ma_lpf_config_570426003;
                                 pHeap: pointer; pLPF: ptr ma_lpf_570426007): ma_result_570425882 {.
      cdecl, importc: "ma_lpf_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_lpf_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_lpf_init):
  proc ma_lpf_init*(pConfig: ptr ma_lpf_config_570426003;
                    pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                    pLPF: ptr ma_lpf_570426007): ma_result_570425882 {.cdecl,
      importc: "ma_lpf_init".}
else:
  static :
    hint("Declaration of " & "ma_lpf_init" & " already exists, not redeclaring")
when not declared(ma_lpf_uninit):
  proc ma_lpf_uninit*(pLPF: ptr ma_lpf_570426007;
                      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_lpf_uninit".}
else:
  static :
    hint("Declaration of " & "ma_lpf_uninit" &
        " already exists, not redeclaring")
when not declared(ma_lpf_reinit):
  proc ma_lpf_reinit*(pConfig: ptr ma_lpf_config_570426003; pLPF: ptr ma_lpf_570426007): ma_result_570425882 {.
      cdecl, importc: "ma_lpf_reinit".}
else:
  static :
    hint("Declaration of " & "ma_lpf_reinit" &
        " already exists, not redeclaring")
when not declared(ma_lpf_clear_cache):
  proc ma_lpf_clear_cache*(pLPF: ptr ma_lpf_570426007): ma_result_570425882 {.
      cdecl, importc: "ma_lpf_clear_cache".}
else:
  static :
    hint("Declaration of " & "ma_lpf_clear_cache" &
        " already exists, not redeclaring")
when not declared(ma_lpf_process_pcm_frames):
  proc ma_lpf_process_pcm_frames*(pLPF: ptr ma_lpf_570426007;
                                  pFramesOut: pointer; pFramesIn: pointer;
                                  frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_lpf_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_lpf_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_lpf_get_latency):
  proc ma_lpf_get_latency*(pLPF: ptr ma_lpf_570426007): ma_uint32_570425834 {.
      cdecl, importc: "ma_lpf_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_lpf_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_hpf1_config_init):
  proc ma_hpf1_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                            sampleRate: ma_uint32_570425834;
                            cutoffFrequency: float64): ma_hpf1_config_570426011 {.
      cdecl, importc: "ma_hpf1_config_init".}
else:
  static :
    hint("Declaration of " & "ma_hpf1_config_init" &
        " already exists, not redeclaring")
when not declared(ma_hpf2_config_init):
  proc ma_hpf2_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                            sampleRate: ma_uint32_570425834;
                            cutoffFrequency: float64; q: float64): ma_hpf2_config_570426013 {.
      cdecl, importc: "ma_hpf2_config_init".}
else:
  static :
    hint("Declaration of " & "ma_hpf2_config_init" &
        " already exists, not redeclaring")
when not declared(ma_hpf1_get_heap_size):
  proc ma_hpf1_get_heap_size*(pConfig: ptr ma_hpf1_config_570426011;
                              pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_hpf1_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_hpf1_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_hpf1_init_preallocated):
  proc ma_hpf1_init_preallocated*(pConfig: ptr ma_hpf1_config_570426011;
                                  pHeap: pointer; pLPF: ptr ma_hpf1_570426017): ma_result_570425882 {.
      cdecl, importc: "ma_hpf1_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_hpf1_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_hpf1_init):
  proc ma_hpf1_init*(pConfig: ptr ma_hpf1_config_570426011;
                     pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                     pHPF: ptr ma_hpf1_570426017): ma_result_570425882 {.cdecl,
      importc: "ma_hpf1_init".}
else:
  static :
    hint("Declaration of " & "ma_hpf1_init" & " already exists, not redeclaring")
when not declared(ma_hpf1_uninit):
  proc ma_hpf1_uninit*(pHPF: ptr ma_hpf1_570426017;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_hpf1_uninit".}
else:
  static :
    hint("Declaration of " & "ma_hpf1_uninit" &
        " already exists, not redeclaring")
when not declared(ma_hpf1_reinit):
  proc ma_hpf1_reinit*(pConfig: ptr ma_hpf1_config_570426011; pHPF: ptr ma_hpf1_570426017): ma_result_570425882 {.
      cdecl, importc: "ma_hpf1_reinit".}
else:
  static :
    hint("Declaration of " & "ma_hpf1_reinit" &
        " already exists, not redeclaring")
when not declared(ma_hpf1_process_pcm_frames):
  proc ma_hpf1_process_pcm_frames*(pHPF: ptr ma_hpf1_570426017;
                                   pFramesOut: pointer; pFramesIn: pointer;
                                   frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_hpf1_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_hpf1_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_hpf1_get_latency):
  proc ma_hpf1_get_latency*(pHPF: ptr ma_hpf1_570426017): ma_uint32_570425834 {.
      cdecl, importc: "ma_hpf1_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_hpf1_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_hpf2_get_heap_size):
  proc ma_hpf2_get_heap_size*(pConfig: ptr ma_hpf2_config_570426013;
                              pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_hpf2_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_hpf2_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_hpf2_init_preallocated):
  proc ma_hpf2_init_preallocated*(pConfig: ptr ma_hpf2_config_570426013;
                                  pHeap: pointer; pHPF: ptr ma_hpf2_570426021): ma_result_570425882 {.
      cdecl, importc: "ma_hpf2_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_hpf2_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_hpf2_init):
  proc ma_hpf2_init*(pConfig: ptr ma_hpf2_config_570426013;
                     pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                     pHPF: ptr ma_hpf2_570426021): ma_result_570425882 {.cdecl,
      importc: "ma_hpf2_init".}
else:
  static :
    hint("Declaration of " & "ma_hpf2_init" & " already exists, not redeclaring")
when not declared(ma_hpf2_uninit):
  proc ma_hpf2_uninit*(pHPF: ptr ma_hpf2_570426021;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_hpf2_uninit".}
else:
  static :
    hint("Declaration of " & "ma_hpf2_uninit" &
        " already exists, not redeclaring")
when not declared(ma_hpf2_reinit):
  proc ma_hpf2_reinit*(pConfig: ptr ma_hpf2_config_570426013; pHPF: ptr ma_hpf2_570426021): ma_result_570425882 {.
      cdecl, importc: "ma_hpf2_reinit".}
else:
  static :
    hint("Declaration of " & "ma_hpf2_reinit" &
        " already exists, not redeclaring")
when not declared(ma_hpf2_process_pcm_frames):
  proc ma_hpf2_process_pcm_frames*(pHPF: ptr ma_hpf2_570426021;
                                   pFramesOut: pointer; pFramesIn: pointer;
                                   frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_hpf2_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_hpf2_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_hpf2_get_latency):
  proc ma_hpf2_get_latency*(pHPF: ptr ma_hpf2_570426021): ma_uint32_570425834 {.
      cdecl, importc: "ma_hpf2_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_hpf2_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_hpf_config_init):
  proc ma_hpf_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                           sampleRate: ma_uint32_570425834;
                           cutoffFrequency: float64; order: ma_uint32_570425834): ma_hpf_config_570426025 {.
      cdecl, importc: "ma_hpf_config_init".}
else:
  static :
    hint("Declaration of " & "ma_hpf_config_init" &
        " already exists, not redeclaring")
when not declared(ma_hpf_get_heap_size):
  proc ma_hpf_get_heap_size*(pConfig: ptr ma_hpf_config_570426025;
                             pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_hpf_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_hpf_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_hpf_init_preallocated):
  proc ma_hpf_init_preallocated*(pConfig: ptr ma_hpf_config_570426025;
                                 pHeap: pointer; pLPF: ptr ma_hpf_570426029): ma_result_570425882 {.
      cdecl, importc: "ma_hpf_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_hpf_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_hpf_init):
  proc ma_hpf_init*(pConfig: ptr ma_hpf_config_570426025;
                    pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                    pHPF: ptr ma_hpf_570426029): ma_result_570425882 {.cdecl,
      importc: "ma_hpf_init".}
else:
  static :
    hint("Declaration of " & "ma_hpf_init" & " already exists, not redeclaring")
when not declared(ma_hpf_uninit):
  proc ma_hpf_uninit*(pHPF: ptr ma_hpf_570426029;
                      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_hpf_uninit".}
else:
  static :
    hint("Declaration of " & "ma_hpf_uninit" &
        " already exists, not redeclaring")
when not declared(ma_hpf_reinit):
  proc ma_hpf_reinit*(pConfig: ptr ma_hpf_config_570426025; pHPF: ptr ma_hpf_570426029): ma_result_570425882 {.
      cdecl, importc: "ma_hpf_reinit".}
else:
  static :
    hint("Declaration of " & "ma_hpf_reinit" &
        " already exists, not redeclaring")
when not declared(ma_hpf_process_pcm_frames):
  proc ma_hpf_process_pcm_frames*(pHPF: ptr ma_hpf_570426029;
                                  pFramesOut: pointer; pFramesIn: pointer;
                                  frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_hpf_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_hpf_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_hpf_get_latency):
  proc ma_hpf_get_latency*(pHPF: ptr ma_hpf_570426029): ma_uint32_570425834 {.
      cdecl, importc: "ma_hpf_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_hpf_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_bpf2_config_init):
  proc ma_bpf2_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                            sampleRate: ma_uint32_570425834;
                            cutoffFrequency: float64; q: float64): ma_bpf2_config_570426033 {.
      cdecl, importc: "ma_bpf2_config_init".}
else:
  static :
    hint("Declaration of " & "ma_bpf2_config_init" &
        " already exists, not redeclaring")
when not declared(ma_bpf2_get_heap_size):
  proc ma_bpf2_get_heap_size*(pConfig: ptr ma_bpf2_config_570426033;
                              pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_bpf2_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_bpf2_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_bpf2_init_preallocated):
  proc ma_bpf2_init_preallocated*(pConfig: ptr ma_bpf2_config_570426033;
                                  pHeap: pointer; pBPF: ptr ma_bpf2_570426037): ma_result_570425882 {.
      cdecl, importc: "ma_bpf2_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_bpf2_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_bpf2_init):
  proc ma_bpf2_init*(pConfig: ptr ma_bpf2_config_570426033;
                     pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                     pBPF: ptr ma_bpf2_570426037): ma_result_570425882 {.cdecl,
      importc: "ma_bpf2_init".}
else:
  static :
    hint("Declaration of " & "ma_bpf2_init" & " already exists, not redeclaring")
when not declared(ma_bpf2_uninit):
  proc ma_bpf2_uninit*(pBPF: ptr ma_bpf2_570426037;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_bpf2_uninit".}
else:
  static :
    hint("Declaration of " & "ma_bpf2_uninit" &
        " already exists, not redeclaring")
when not declared(ma_bpf2_reinit):
  proc ma_bpf2_reinit*(pConfig: ptr ma_bpf2_config_570426033; pBPF: ptr ma_bpf2_570426037): ma_result_570425882 {.
      cdecl, importc: "ma_bpf2_reinit".}
else:
  static :
    hint("Declaration of " & "ma_bpf2_reinit" &
        " already exists, not redeclaring")
when not declared(ma_bpf2_process_pcm_frames):
  proc ma_bpf2_process_pcm_frames*(pBPF: ptr ma_bpf2_570426037;
                                   pFramesOut: pointer; pFramesIn: pointer;
                                   frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_bpf2_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_bpf2_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_bpf2_get_latency):
  proc ma_bpf2_get_latency*(pBPF: ptr ma_bpf2_570426037): ma_uint32_570425834 {.
      cdecl, importc: "ma_bpf2_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_bpf2_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_bpf_config_init):
  proc ma_bpf_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                           sampleRate: ma_uint32_570425834;
                           cutoffFrequency: float64; order: ma_uint32_570425834): ma_bpf_config_570426041 {.
      cdecl, importc: "ma_bpf_config_init".}
else:
  static :
    hint("Declaration of " & "ma_bpf_config_init" &
        " already exists, not redeclaring")
when not declared(ma_bpf_get_heap_size):
  proc ma_bpf_get_heap_size*(pConfig: ptr ma_bpf_config_570426041;
                             pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_bpf_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_bpf_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_bpf_init_preallocated):
  proc ma_bpf_init_preallocated*(pConfig: ptr ma_bpf_config_570426041;
                                 pHeap: pointer; pBPF: ptr ma_bpf_570426045): ma_result_570425882 {.
      cdecl, importc: "ma_bpf_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_bpf_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_bpf_init):
  proc ma_bpf_init*(pConfig: ptr ma_bpf_config_570426041;
                    pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                    pBPF: ptr ma_bpf_570426045): ma_result_570425882 {.cdecl,
      importc: "ma_bpf_init".}
else:
  static :
    hint("Declaration of " & "ma_bpf_init" & " already exists, not redeclaring")
when not declared(ma_bpf_uninit):
  proc ma_bpf_uninit*(pBPF: ptr ma_bpf_570426045;
                      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_bpf_uninit".}
else:
  static :
    hint("Declaration of " & "ma_bpf_uninit" &
        " already exists, not redeclaring")
when not declared(ma_bpf_reinit):
  proc ma_bpf_reinit*(pConfig: ptr ma_bpf_config_570426041; pBPF: ptr ma_bpf_570426045): ma_result_570425882 {.
      cdecl, importc: "ma_bpf_reinit".}
else:
  static :
    hint("Declaration of " & "ma_bpf_reinit" &
        " already exists, not redeclaring")
when not declared(ma_bpf_process_pcm_frames):
  proc ma_bpf_process_pcm_frames*(pBPF: ptr ma_bpf_570426045;
                                  pFramesOut: pointer; pFramesIn: pointer;
                                  frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_bpf_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_bpf_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_bpf_get_latency):
  proc ma_bpf_get_latency*(pBPF: ptr ma_bpf_570426045): ma_uint32_570425834 {.
      cdecl, importc: "ma_bpf_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_bpf_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_notch2_config_init):
  proc ma_notch2_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                              sampleRate: ma_uint32_570425834; q: float64;
                              frequency: float64): ma_notch2_config_570426049 {.
      cdecl, importc: "ma_notch2_config_init".}
else:
  static :
    hint("Declaration of " & "ma_notch2_config_init" &
        " already exists, not redeclaring")
when not declared(ma_notch2_get_heap_size):
  proc ma_notch2_get_heap_size*(pConfig: ptr ma_notch2_config_570426049;
                                pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_notch2_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_notch2_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_notch2_init_preallocated):
  proc ma_notch2_init_preallocated*(pConfig: ptr ma_notch2_config_570426049;
                                    pHeap: pointer; pFilter: ptr ma_notch2_570426055): ma_result_570425882 {.
      cdecl, importc: "ma_notch2_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_notch2_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_notch2_init):
  proc ma_notch2_init*(pConfig: ptr ma_notch2_config_570426049;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                       pFilter: ptr ma_notch2_570426055): ma_result_570425882 {.
      cdecl, importc: "ma_notch2_init".}
else:
  static :
    hint("Declaration of " & "ma_notch2_init" &
        " already exists, not redeclaring")
when not declared(ma_notch2_uninit):
  proc ma_notch2_uninit*(pFilter: ptr ma_notch2_570426055;
                         pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_notch2_uninit".}
else:
  static :
    hint("Declaration of " & "ma_notch2_uninit" &
        " already exists, not redeclaring")
when not declared(ma_notch2_reinit):
  proc ma_notch2_reinit*(pConfig: ptr ma_notch2_config_570426049;
                         pFilter: ptr ma_notch2_570426055): ma_result_570425882 {.
      cdecl, importc: "ma_notch2_reinit".}
else:
  static :
    hint("Declaration of " & "ma_notch2_reinit" &
        " already exists, not redeclaring")
when not declared(ma_notch2_process_pcm_frames):
  proc ma_notch2_process_pcm_frames*(pFilter: ptr ma_notch2_570426055;
                                     pFramesOut: pointer; pFramesIn: pointer;
                                     frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_notch2_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_notch2_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_notch2_get_latency):
  proc ma_notch2_get_latency*(pFilter: ptr ma_notch2_570426055): ma_uint32_570425834 {.
      cdecl, importc: "ma_notch2_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_notch2_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_peak2_config_init):
  proc ma_peak2_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                             sampleRate: ma_uint32_570425834; gainDB: float64;
                             q: float64; frequency: float64): ma_peak2_config_570426059 {.
      cdecl, importc: "ma_peak2_config_init".}
else:
  static :
    hint("Declaration of " & "ma_peak2_config_init" &
        " already exists, not redeclaring")
when not declared(ma_peak2_get_heap_size):
  proc ma_peak2_get_heap_size*(pConfig: ptr ma_peak2_config_570426059;
                               pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_peak2_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_peak2_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_peak2_init_preallocated):
  proc ma_peak2_init_preallocated*(pConfig: ptr ma_peak2_config_570426059;
                                   pHeap: pointer; pFilter: ptr ma_peak2_570426065): ma_result_570425882 {.
      cdecl, importc: "ma_peak2_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_peak2_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_peak2_init):
  proc ma_peak2_init*(pConfig: ptr ma_peak2_config_570426059;
                      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                      pFilter: ptr ma_peak2_570426065): ma_result_570425882 {.
      cdecl, importc: "ma_peak2_init".}
else:
  static :
    hint("Declaration of " & "ma_peak2_init" &
        " already exists, not redeclaring")
when not declared(ma_peak2_uninit):
  proc ma_peak2_uninit*(pFilter: ptr ma_peak2_570426065;
                        pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_peak2_uninit".}
else:
  static :
    hint("Declaration of " & "ma_peak2_uninit" &
        " already exists, not redeclaring")
when not declared(ma_peak2_reinit):
  proc ma_peak2_reinit*(pConfig: ptr ma_peak2_config_570426059;
                        pFilter: ptr ma_peak2_570426065): ma_result_570425882 {.
      cdecl, importc: "ma_peak2_reinit".}
else:
  static :
    hint("Declaration of " & "ma_peak2_reinit" &
        " already exists, not redeclaring")
when not declared(ma_peak2_process_pcm_frames):
  proc ma_peak2_process_pcm_frames*(pFilter: ptr ma_peak2_570426065;
                                    pFramesOut: pointer; pFramesIn: pointer;
                                    frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_peak2_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_peak2_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_peak2_get_latency):
  proc ma_peak2_get_latency*(pFilter: ptr ma_peak2_570426065): ma_uint32_570425834 {.
      cdecl, importc: "ma_peak2_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_peak2_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2_config_init):
  proc ma_loshelf2_config_init*(format: ma_format_570425898;
                                channels: ma_uint32_570425834;
                                sampleRate: ma_uint32_570425834;
                                gainDB: float64; shelfSlope: float64;
                                frequency: float64): ma_loshelf2_config_570426069 {.
      cdecl, importc: "ma_loshelf2_config_init".}
else:
  static :
    hint("Declaration of " & "ma_loshelf2_config_init" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2_get_heap_size):
  proc ma_loshelf2_get_heap_size*(pConfig: ptr ma_loshelf2_config_570426069;
                                  pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_loshelf2_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_loshelf2_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2_init_preallocated):
  proc ma_loshelf2_init_preallocated*(pConfig: ptr ma_loshelf2_config_570426069;
                                      pHeap: pointer; pFilter: ptr ma_loshelf2_570426075): ma_result_570425882 {.
      cdecl, importc: "ma_loshelf2_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_loshelf2_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2_init):
  proc ma_loshelf2_init*(pConfig: ptr ma_loshelf2_config_570426069;
                         pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                         pFilter: ptr ma_loshelf2_570426075): ma_result_570425882 {.
      cdecl, importc: "ma_loshelf2_init".}
else:
  static :
    hint("Declaration of " & "ma_loshelf2_init" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2_uninit):
  proc ma_loshelf2_uninit*(pFilter: ptr ma_loshelf2_570426075;
                           pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_loshelf2_uninit".}
else:
  static :
    hint("Declaration of " & "ma_loshelf2_uninit" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2_reinit):
  proc ma_loshelf2_reinit*(pConfig: ptr ma_loshelf2_config_570426069;
                           pFilter: ptr ma_loshelf2_570426075): ma_result_570425882 {.
      cdecl, importc: "ma_loshelf2_reinit".}
else:
  static :
    hint("Declaration of " & "ma_loshelf2_reinit" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2_process_pcm_frames):
  proc ma_loshelf2_process_pcm_frames*(pFilter: ptr ma_loshelf2_570426075;
                                       pFramesOut: pointer; pFramesIn: pointer;
                                       frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_loshelf2_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_loshelf2_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_loshelf2_get_latency):
  proc ma_loshelf2_get_latency*(pFilter: ptr ma_loshelf2_570426075): ma_uint32_570425834 {.
      cdecl, importc: "ma_loshelf2_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_loshelf2_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_hishelf2_config_init):
  proc ma_hishelf2_config_init*(format: ma_format_570425898;
                                channels: ma_uint32_570425834;
                                sampleRate: ma_uint32_570425834;
                                gainDB: float64; shelfSlope: float64;
                                frequency: float64): ma_hishelf2_config_570426079 {.
      cdecl, importc: "ma_hishelf2_config_init".}
else:
  static :
    hint("Declaration of " & "ma_hishelf2_config_init" &
        " already exists, not redeclaring")
when not declared(ma_hishelf2_get_heap_size):
  proc ma_hishelf2_get_heap_size*(pConfig: ptr ma_hishelf2_config_570426079;
                                  pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_hishelf2_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_hishelf2_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_hishelf2_init_preallocated):
  proc ma_hishelf2_init_preallocated*(pConfig: ptr ma_hishelf2_config_570426079;
                                      pHeap: pointer; pFilter: ptr ma_hishelf2_570426085): ma_result_570425882 {.
      cdecl, importc: "ma_hishelf2_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_hishelf2_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_hishelf2_init):
  proc ma_hishelf2_init*(pConfig: ptr ma_hishelf2_config_570426079;
                         pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                         pFilter: ptr ma_hishelf2_570426085): ma_result_570425882 {.
      cdecl, importc: "ma_hishelf2_init".}
else:
  static :
    hint("Declaration of " & "ma_hishelf2_init" &
        " already exists, not redeclaring")
when not declared(ma_hishelf2_uninit):
  proc ma_hishelf2_uninit*(pFilter: ptr ma_hishelf2_570426085;
                           pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_hishelf2_uninit".}
else:
  static :
    hint("Declaration of " & "ma_hishelf2_uninit" &
        " already exists, not redeclaring")
when not declared(ma_hishelf2_reinit):
  proc ma_hishelf2_reinit*(pConfig: ptr ma_hishelf2_config_570426079;
                           pFilter: ptr ma_hishelf2_570426085): ma_result_570425882 {.
      cdecl, importc: "ma_hishelf2_reinit".}
else:
  static :
    hint("Declaration of " & "ma_hishelf2_reinit" &
        " already exists, not redeclaring")
when not declared(ma_hishelf2_process_pcm_frames):
  proc ma_hishelf2_process_pcm_frames*(pFilter: ptr ma_hishelf2_570426085;
                                       pFramesOut: pointer; pFramesIn: pointer;
                                       frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_hishelf2_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_hishelf2_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_hishelf2_get_latency):
  proc ma_hishelf2_get_latency*(pFilter: ptr ma_hishelf2_570426085): ma_uint32_570425834 {.
      cdecl, importc: "ma_hishelf2_get_latency".}
else:
  static :
    hint("Declaration of " & "ma_hishelf2_get_latency" &
        " already exists, not redeclaring")
when not declared(ma_delay_config_init):
  proc ma_delay_config_init*(channels: ma_uint32_570425834;
                             sampleRate: ma_uint32_570425834;
                             delayInFrames: ma_uint32_570425834; decay: float32): ma_delay_config_570426089 {.
      cdecl, importc: "ma_delay_config_init".}
else:
  static :
    hint("Declaration of " & "ma_delay_config_init" &
        " already exists, not redeclaring")
when not declared(ma_delay_init):
  proc ma_delay_init*(pConfig: ptr ma_delay_config_570426089;
                      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                      pDelay: ptr ma_delay_570426093): ma_result_570425882 {.
      cdecl, importc: "ma_delay_init".}
else:
  static :
    hint("Declaration of " & "ma_delay_init" &
        " already exists, not redeclaring")
when not declared(ma_delay_uninit):
  proc ma_delay_uninit*(pDelay: ptr ma_delay_570426093;
                        pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_delay_uninit".}
else:
  static :
    hint("Declaration of " & "ma_delay_uninit" &
        " already exists, not redeclaring")
when not declared(ma_delay_process_pcm_frames):
  proc ma_delay_process_pcm_frames*(pDelay: ptr ma_delay_570426093;
                                    pFramesOut: pointer; pFramesIn: pointer;
                                    frameCount: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_delay_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_delay_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_delay_set_decay):
  proc ma_delay_set_decay*(pDelay: ptr ma_delay_570426093; value: float32): void {.
      cdecl, importc: "ma_delay_set_decay".}
else:
  static :
    hint("Declaration of " & "ma_delay_set_decay" &
        " already exists, not redeclaring")
when not declared(ma_delay_get_decay):
  proc ma_delay_get_decay*(pDelay: ptr ma_delay_570426093): float32 {.cdecl,
      importc: "ma_delay_get_decay".}
else:
  static :
    hint("Declaration of " & "ma_delay_get_decay" &
        " already exists, not redeclaring")
when not declared(ma_gainer_config_init):
  proc ma_gainer_config_init*(channels: ma_uint32_570425834;
                              smoothTimeInFrames: ma_uint32_570425834): ma_gainer_config_570426097 {.
      cdecl, importc: "ma_gainer_config_init".}
else:
  static :
    hint("Declaration of " & "ma_gainer_config_init" &
        " already exists, not redeclaring")
when not declared(ma_gainer_get_heap_size):
  proc ma_gainer_get_heap_size*(pConfig: ptr ma_gainer_config_570426097;
                                pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_gainer_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_gainer_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_gainer_init_preallocated):
  proc ma_gainer_init_preallocated*(pConfig: ptr ma_gainer_config_570426097;
                                    pHeap: pointer; pGainer: ptr ma_gainer_570426101): ma_result_570425882 {.
      cdecl, importc: "ma_gainer_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_gainer_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_gainer_init):
  proc ma_gainer_init*(pConfig: ptr ma_gainer_config_570426097;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                       pGainer: ptr ma_gainer_570426101): ma_result_570425882 {.
      cdecl, importc: "ma_gainer_init".}
else:
  static :
    hint("Declaration of " & "ma_gainer_init" &
        " already exists, not redeclaring")
when not declared(ma_gainer_uninit):
  proc ma_gainer_uninit*(pGainer: ptr ma_gainer_570426101;
                         pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_gainer_uninit".}
else:
  static :
    hint("Declaration of " & "ma_gainer_uninit" &
        " already exists, not redeclaring")
when not declared(ma_gainer_process_pcm_frames):
  proc ma_gainer_process_pcm_frames*(pGainer: ptr ma_gainer_570426101;
                                     pFramesOut: pointer; pFramesIn: pointer;
                                     frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_gainer_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_gainer_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_gainer_set_gain):
  proc ma_gainer_set_gain*(pGainer: ptr ma_gainer_570426101; newGain: float32): ma_result_570425882 {.
      cdecl, importc: "ma_gainer_set_gain".}
else:
  static :
    hint("Declaration of " & "ma_gainer_set_gain" &
        " already exists, not redeclaring")
when not declared(ma_gainer_set_gains):
  proc ma_gainer_set_gains*(pGainer: ptr ma_gainer_570426101;
                            pNewGains: ptr float32): ma_result_570425882 {.cdecl,
      importc: "ma_gainer_set_gains".}
else:
  static :
    hint("Declaration of " & "ma_gainer_set_gains" &
        " already exists, not redeclaring")
when not declared(ma_gainer_set_master_volume):
  proc ma_gainer_set_master_volume*(pGainer: ptr ma_gainer_570426101;
                                    volume: float32): ma_result_570425882 {.
      cdecl, importc: "ma_gainer_set_master_volume".}
else:
  static :
    hint("Declaration of " & "ma_gainer_set_master_volume" &
        " already exists, not redeclaring")
when not declared(ma_gainer_get_master_volume):
  proc ma_gainer_get_master_volume*(pGainer: ptr ma_gainer_570426101;
                                    pVolume: ptr float32): ma_result_570425882 {.
      cdecl, importc: "ma_gainer_get_master_volume".}
else:
  static :
    hint("Declaration of " & "ma_gainer_get_master_volume" &
        " already exists, not redeclaring")
when not declared(ma_panner_config_init):
  proc ma_panner_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834): ma_panner_config_570426109 {.
      cdecl, importc: "ma_panner_config_init".}
else:
  static :
    hint("Declaration of " & "ma_panner_config_init" &
        " already exists, not redeclaring")
when not declared(ma_panner_init):
  proc ma_panner_init*(pConfig: ptr ma_panner_config_570426109;
                       pPanner: ptr ma_panner_570426113): ma_result_570425882 {.
      cdecl, importc: "ma_panner_init".}
else:
  static :
    hint("Declaration of " & "ma_panner_init" &
        " already exists, not redeclaring")
when not declared(ma_panner_process_pcm_frames):
  proc ma_panner_process_pcm_frames*(pPanner: ptr ma_panner_570426113;
                                     pFramesOut: pointer; pFramesIn: pointer;
                                     frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_panner_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_panner_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_panner_set_mode):
  proc ma_panner_set_mode*(pPanner: ptr ma_panner_570426113; mode: ma_pan_mode_570426105): void {.
      cdecl, importc: "ma_panner_set_mode".}
else:
  static :
    hint("Declaration of " & "ma_panner_set_mode" &
        " already exists, not redeclaring")
when not declared(ma_panner_get_mode):
  proc ma_panner_get_mode*(pPanner: ptr ma_panner_570426113): ma_pan_mode_570426105 {.
      cdecl, importc: "ma_panner_get_mode".}
else:
  static :
    hint("Declaration of " & "ma_panner_get_mode" &
        " already exists, not redeclaring")
when not declared(ma_panner_set_pan):
  proc ma_panner_set_pan*(pPanner: ptr ma_panner_570426113; pan: float32): void {.
      cdecl, importc: "ma_panner_set_pan".}
else:
  static :
    hint("Declaration of " & "ma_panner_set_pan" &
        " already exists, not redeclaring")
when not declared(ma_panner_get_pan):
  proc ma_panner_get_pan*(pPanner: ptr ma_panner_570426113): float32 {.cdecl,
      importc: "ma_panner_get_pan".}
else:
  static :
    hint("Declaration of " & "ma_panner_get_pan" &
        " already exists, not redeclaring")
when not declared(ma_fader_config_init):
  proc ma_fader_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                             sampleRate: ma_uint32_570425834): ma_fader_config_570426117 {.
      cdecl, importc: "ma_fader_config_init".}
else:
  static :
    hint("Declaration of " & "ma_fader_config_init" &
        " already exists, not redeclaring")
when not declared(ma_fader_init):
  proc ma_fader_init*(pConfig: ptr ma_fader_config_570426117;
                      pFader: ptr ma_fader_570426121): ma_result_570425882 {.
      cdecl, importc: "ma_fader_init".}
else:
  static :
    hint("Declaration of " & "ma_fader_init" &
        " already exists, not redeclaring")
when not declared(ma_fader_process_pcm_frames):
  proc ma_fader_process_pcm_frames*(pFader: ptr ma_fader_570426121;
                                    pFramesOut: pointer; pFramesIn: pointer;
                                    frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_fader_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_fader_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_fader_get_data_format):
  proc ma_fader_get_data_format*(pFader: ptr ma_fader_570426121;
                                 pFormat: ptr ma_format_570425898;
                                 pChannels: ptr ma_uint32_570425834;
                                 pSampleRate: ptr ma_uint32_570425834): void {.
      cdecl, importc: "ma_fader_get_data_format".}
else:
  static :
    hint("Declaration of " & "ma_fader_get_data_format" &
        " already exists, not redeclaring")
when not declared(ma_fader_set_fade):
  proc ma_fader_set_fade*(pFader: ptr ma_fader_570426121; volumeBeg: float32;
                          volumeEnd: float32; lengthInFrames: ma_uint64_570425838): void {.
      cdecl, importc: "ma_fader_set_fade".}
else:
  static :
    hint("Declaration of " & "ma_fader_set_fade" &
        " already exists, not redeclaring")
when not declared(ma_fader_set_fade_ex):
  proc ma_fader_set_fade_ex*(pFader: ptr ma_fader_570426121; volumeBeg: float32;
                             volumeEnd: float32; lengthInFrames: ma_uint64_570425838;
                             startOffsetInFrames: ma_int64_570425836): void {.
      cdecl, importc: "ma_fader_set_fade_ex".}
else:
  static :
    hint("Declaration of " & "ma_fader_set_fade_ex" &
        " already exists, not redeclaring")
when not declared(ma_fader_get_current_volume):
  proc ma_fader_get_current_volume*(pFader: ptr ma_fader_570426121): float32 {.
      cdecl, importc: "ma_fader_get_current_volume".}
else:
  static :
    hint("Declaration of " & "ma_fader_get_current_volume" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_config_init):
  proc ma_spatializer_listener_config_init*(channelsOut: ma_uint32_570425834): ma_spatializer_listener_config_570426145 {.
      cdecl, importc: "ma_spatializer_listener_config_init".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_config_init" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_get_heap_size):
  proc ma_spatializer_listener_get_heap_size*(
      pConfig: ptr ma_spatializer_listener_config_570426145;
      pHeapSizeInBytes: ptr uint): ma_result_570425882 {.cdecl,
      importc: "ma_spatializer_listener_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_init_preallocated):
  proc ma_spatializer_listener_init_preallocated*(
      pConfig: ptr ma_spatializer_listener_config_570426145; pHeap: pointer;
      pListener: ptr ma_spatializer_listener_570426149): ma_result_570425882 {.
      cdecl, importc: "ma_spatializer_listener_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_init):
  proc ma_spatializer_listener_init*(pConfig: ptr ma_spatializer_listener_config_570426145;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                                     pListener: ptr ma_spatializer_listener_570426149): ma_result_570425882 {.
      cdecl, importc: "ma_spatializer_listener_init".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_init" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_uninit):
  proc ma_spatializer_listener_uninit*(pListener: ptr ma_spatializer_listener_570426149;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_spatializer_listener_uninit".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_uninit" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_get_channel_map):
  proc ma_spatializer_listener_get_channel_map*(
      pListener: ptr ma_spatializer_listener_570426149): ptr ma_channel_570425874 {.
      cdecl, importc: "ma_spatializer_listener_get_channel_map".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_get_channel_map" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_set_cone):
  proc ma_spatializer_listener_set_cone*(pListener: ptr ma_spatializer_listener_570426149;
      innerAngleInRadians: float32; outerAngleInRadians: float32;
      outerGain: float32): void {.cdecl,
                                 importc: "ma_spatializer_listener_set_cone".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_set_cone" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_get_cone):
  proc ma_spatializer_listener_get_cone*(pListener: ptr ma_spatializer_listener_570426149;
      pInnerAngleInRadians: ptr float32; pOuterAngleInRadians: ptr float32;
      pOuterGain: ptr float32): void {.cdecl, importc: "ma_spatializer_listener_get_cone".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_get_cone" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_set_position):
  proc ma_spatializer_listener_set_position*(
      pListener: ptr ma_spatializer_listener_570426149; x: float32; y: float32;
      z: float32): void {.cdecl, importc: "ma_spatializer_listener_set_position".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_set_position" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_get_position):
  proc ma_spatializer_listener_get_position*(
      pListener: ptr ma_spatializer_listener_570426149): ma_vec3f_570426125 {.
      cdecl, importc: "ma_spatializer_listener_get_position".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_get_position" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_set_direction):
  proc ma_spatializer_listener_set_direction*(
      pListener: ptr ma_spatializer_listener_570426149; x: float32; y: float32;
      z: float32): void {.cdecl, importc: "ma_spatializer_listener_set_direction".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_set_direction" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_get_direction):
  proc ma_spatializer_listener_get_direction*(
      pListener: ptr ma_spatializer_listener_570426149): ma_vec3f_570426125 {.
      cdecl, importc: "ma_spatializer_listener_get_direction".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_get_direction" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_set_velocity):
  proc ma_spatializer_listener_set_velocity*(
      pListener: ptr ma_spatializer_listener_570426149; x: float32; y: float32;
      z: float32): void {.cdecl, importc: "ma_spatializer_listener_set_velocity".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_set_velocity" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_get_velocity):
  proc ma_spatializer_listener_get_velocity*(
      pListener: ptr ma_spatializer_listener_570426149): ma_vec3f_570426125 {.
      cdecl, importc: "ma_spatializer_listener_get_velocity".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_get_velocity" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_set_speed_of_sound):
  proc ma_spatializer_listener_set_speed_of_sound*(
      pListener: ptr ma_spatializer_listener_570426149; speedOfSound: float32): void {.
      cdecl, importc: "ma_spatializer_listener_set_speed_of_sound".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_set_speed_of_sound" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_get_speed_of_sound):
  proc ma_spatializer_listener_get_speed_of_sound*(
      pListener: ptr ma_spatializer_listener_570426149): float32 {.cdecl,
      importc: "ma_spatializer_listener_get_speed_of_sound".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_get_speed_of_sound" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_set_world_up):
  proc ma_spatializer_listener_set_world_up*(
      pListener: ptr ma_spatializer_listener_570426149; x: float32; y: float32;
      z: float32): void {.cdecl, importc: "ma_spatializer_listener_set_world_up".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_set_world_up" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_get_world_up):
  proc ma_spatializer_listener_get_world_up*(
      pListener: ptr ma_spatializer_listener_570426149): ma_vec3f_570426125 {.
      cdecl, importc: "ma_spatializer_listener_get_world_up".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_get_world_up" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_set_enabled):
  proc ma_spatializer_listener_set_enabled*(
      pListener: ptr ma_spatializer_listener_570426149; isEnabled: ma_bool32_570425844): void {.
      cdecl, importc: "ma_spatializer_listener_set_enabled".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_set_enabled" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_listener_is_enabled):
  proc ma_spatializer_listener_is_enabled*(
      pListener: ptr ma_spatializer_listener_570426149): ma_bool32_570425844 {.
      cdecl, importc: "ma_spatializer_listener_is_enabled".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_listener_is_enabled" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_config_init):
  proc ma_spatializer_config_init*(channelsIn: ma_uint32_570425834;
                                   channelsOut: ma_uint32_570425834): ma_spatializer_config_570426153 {.
      cdecl, importc: "ma_spatializer_config_init".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_config_init" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_heap_size):
  proc ma_spatializer_get_heap_size*(pConfig: ptr ma_spatializer_config_570426153;
                                     pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_spatializer_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_init_preallocated):
  proc ma_spatializer_init_preallocated*(pConfig: ptr ma_spatializer_config_570426153;
      pHeap: pointer; pSpatializer: ptr ma_spatializer_570426157): ma_result_570425882 {.
      cdecl, importc: "ma_spatializer_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_init):
  proc ma_spatializer_init*(pConfig: ptr ma_spatializer_config_570426153;
                            pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                            pSpatializer: ptr ma_spatializer_570426157): ma_result_570425882 {.
      cdecl, importc: "ma_spatializer_init".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_init" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_uninit):
  proc ma_spatializer_uninit*(pSpatializer: ptr ma_spatializer_570426157;
                              pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_spatializer_uninit".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_uninit" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_process_pcm_frames):
  proc ma_spatializer_process_pcm_frames*(pSpatializer: ptr ma_spatializer_570426157;
      pListener: ptr ma_spatializer_listener_570426149; pFramesOut: pointer;
      pFramesIn: pointer; frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_spatializer_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_master_volume):
  proc ma_spatializer_set_master_volume*(pSpatializer: ptr ma_spatializer_570426157;
      volume: float32): ma_result_570425882 {.cdecl,
      importc: "ma_spatializer_set_master_volume".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_master_volume" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_master_volume):
  proc ma_spatializer_get_master_volume*(pSpatializer: ptr ma_spatializer_570426157;
      pVolume: ptr float32): ma_result_570425882 {.cdecl,
      importc: "ma_spatializer_get_master_volume".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_master_volume" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_input_channels):
  proc ma_spatializer_get_input_channels*(pSpatializer: ptr ma_spatializer_570426157): ma_uint32_570425834 {.
      cdecl, importc: "ma_spatializer_get_input_channels".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_input_channels" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_output_channels):
  proc ma_spatializer_get_output_channels*(pSpatializer: ptr ma_spatializer_570426157): ma_uint32_570425834 {.
      cdecl, importc: "ma_spatializer_get_output_channels".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_output_channels" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_attenuation_model):
  proc ma_spatializer_set_attenuation_model*(pSpatializer: ptr ma_spatializer_570426157;
      attenuationModel: ma_attenuation_model_570426133): void {.cdecl,
      importc: "ma_spatializer_set_attenuation_model".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_attenuation_model" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_attenuation_model):
  proc ma_spatializer_get_attenuation_model*(pSpatializer: ptr ma_spatializer_570426157): ma_attenuation_model_570426133 {.
      cdecl, importc: "ma_spatializer_get_attenuation_model".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_attenuation_model" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_positioning):
  proc ma_spatializer_set_positioning*(pSpatializer: ptr ma_spatializer_570426157;
                                       positioning: ma_positioning_570426137): void {.
      cdecl, importc: "ma_spatializer_set_positioning".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_positioning" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_positioning):
  proc ma_spatializer_get_positioning*(pSpatializer: ptr ma_spatializer_570426157): ma_positioning_570426137 {.
      cdecl, importc: "ma_spatializer_get_positioning".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_positioning" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_rolloff):
  proc ma_spatializer_set_rolloff*(pSpatializer: ptr ma_spatializer_570426157;
                                   rolloff: float32): void {.cdecl,
      importc: "ma_spatializer_set_rolloff".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_rolloff" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_rolloff):
  proc ma_spatializer_get_rolloff*(pSpatializer: ptr ma_spatializer_570426157): float32 {.
      cdecl, importc: "ma_spatializer_get_rolloff".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_rolloff" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_min_gain):
  proc ma_spatializer_set_min_gain*(pSpatializer: ptr ma_spatializer_570426157;
                                    minGain: float32): void {.cdecl,
      importc: "ma_spatializer_set_min_gain".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_min_gain" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_min_gain):
  proc ma_spatializer_get_min_gain*(pSpatializer: ptr ma_spatializer_570426157): float32 {.
      cdecl, importc: "ma_spatializer_get_min_gain".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_min_gain" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_max_gain):
  proc ma_spatializer_set_max_gain*(pSpatializer: ptr ma_spatializer_570426157;
                                    maxGain: float32): void {.cdecl,
      importc: "ma_spatializer_set_max_gain".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_max_gain" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_max_gain):
  proc ma_spatializer_get_max_gain*(pSpatializer: ptr ma_spatializer_570426157): float32 {.
      cdecl, importc: "ma_spatializer_get_max_gain".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_max_gain" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_min_distance):
  proc ma_spatializer_set_min_distance*(pSpatializer: ptr ma_spatializer_570426157;
                                        minDistance: float32): void {.cdecl,
      importc: "ma_spatializer_set_min_distance".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_min_distance" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_min_distance):
  proc ma_spatializer_get_min_distance*(pSpatializer: ptr ma_spatializer_570426157): float32 {.
      cdecl, importc: "ma_spatializer_get_min_distance".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_min_distance" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_max_distance):
  proc ma_spatializer_set_max_distance*(pSpatializer: ptr ma_spatializer_570426157;
                                        maxDistance: float32): void {.cdecl,
      importc: "ma_spatializer_set_max_distance".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_max_distance" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_max_distance):
  proc ma_spatializer_get_max_distance*(pSpatializer: ptr ma_spatializer_570426157): float32 {.
      cdecl, importc: "ma_spatializer_get_max_distance".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_max_distance" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_cone):
  proc ma_spatializer_set_cone*(pSpatializer: ptr ma_spatializer_570426157;
                                innerAngleInRadians: float32;
                                outerAngleInRadians: float32; outerGain: float32): void {.
      cdecl, importc: "ma_spatializer_set_cone".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_cone" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_cone):
  proc ma_spatializer_get_cone*(pSpatializer: ptr ma_spatializer_570426157;
                                pInnerAngleInRadians: ptr float32;
                                pOuterAngleInRadians: ptr float32;
                                pOuterGain: ptr float32): void {.cdecl,
      importc: "ma_spatializer_get_cone".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_cone" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_doppler_factor):
  proc ma_spatializer_set_doppler_factor*(pSpatializer: ptr ma_spatializer_570426157;
      dopplerFactor: float32): void {.cdecl, importc: "ma_spatializer_set_doppler_factor".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_doppler_factor" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_doppler_factor):
  proc ma_spatializer_get_doppler_factor*(pSpatializer: ptr ma_spatializer_570426157): float32 {.
      cdecl, importc: "ma_spatializer_get_doppler_factor".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_doppler_factor" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_directional_attenuation_factor):
  proc ma_spatializer_set_directional_attenuation_factor*(
      pSpatializer: ptr ma_spatializer_570426157;
      directionalAttenuationFactor: float32): void {.cdecl,
      importc: "ma_spatializer_set_directional_attenuation_factor".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_directional_attenuation_factor" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_directional_attenuation_factor):
  proc ma_spatializer_get_directional_attenuation_factor*(
      pSpatializer: ptr ma_spatializer_570426157): float32 {.cdecl,
      importc: "ma_spatializer_get_directional_attenuation_factor".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_directional_attenuation_factor" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_position):
  proc ma_spatializer_set_position*(pSpatializer: ptr ma_spatializer_570426157;
                                    x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_spatializer_set_position".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_position" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_position):
  proc ma_spatializer_get_position*(pSpatializer: ptr ma_spatializer_570426157): ma_vec3f_570426125 {.
      cdecl, importc: "ma_spatializer_get_position".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_position" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_direction):
  proc ma_spatializer_set_direction*(pSpatializer: ptr ma_spatializer_570426157;
                                     x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_spatializer_set_direction".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_direction" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_direction):
  proc ma_spatializer_get_direction*(pSpatializer: ptr ma_spatializer_570426157): ma_vec3f_570426125 {.
      cdecl, importc: "ma_spatializer_get_direction".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_direction" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_set_velocity):
  proc ma_spatializer_set_velocity*(pSpatializer: ptr ma_spatializer_570426157;
                                    x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_spatializer_set_velocity".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_set_velocity" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_velocity):
  proc ma_spatializer_get_velocity*(pSpatializer: ptr ma_spatializer_570426157): ma_vec3f_570426125 {.
      cdecl, importc: "ma_spatializer_get_velocity".}
else:
  static :
    hint("Declaration of " & "ma_spatializer_get_velocity" &
        " already exists, not redeclaring")
when not declared(ma_spatializer_get_relative_position_and_direction):
  proc ma_spatializer_get_relative_position_and_direction*(
      pSpatializer: ptr ma_spatializer_570426157;
      pListener: ptr ma_spatializer_listener_570426149;
      pRelativePos: ptr ma_vec3f_570426125; pRelativeDir: ptr ma_vec3f_570426125): void {.
      cdecl, importc: "ma_spatializer_get_relative_position_and_direction".}
else:
  static :
    hint("Declaration of " &
        "ma_spatializer_get_relative_position_and_direction" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_config_init):
  proc ma_linear_resampler_config_init*(format: ma_format_570425898;
                                        channels: ma_uint32_570425834;
                                        sampleRateIn: ma_uint32_570425834;
                                        sampleRateOut: ma_uint32_570425834): ma_linear_resampler_config_570426161 {.
      cdecl, importc: "ma_linear_resampler_config_init".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_config_init" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_get_heap_size):
  proc ma_linear_resampler_get_heap_size*(
      pConfig: ptr ma_linear_resampler_config_570426161;
      pHeapSizeInBytes: ptr uint): ma_result_570425882 {.cdecl,
      importc: "ma_linear_resampler_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_init_preallocated):
  proc ma_linear_resampler_init_preallocated*(
      pConfig: ptr ma_linear_resampler_config_570426161; pHeap: pointer;
      pResampler: ptr ma_linear_resampler_570426165): ma_result_570425882 {.
      cdecl, importc: "ma_linear_resampler_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_init):
  proc ma_linear_resampler_init*(pConfig: ptr ma_linear_resampler_config_570426161;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                                 pResampler: ptr ma_linear_resampler_570426165): ma_result_570425882 {.
      cdecl, importc: "ma_linear_resampler_init".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_init" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_uninit):
  proc ma_linear_resampler_uninit*(pResampler: ptr ma_linear_resampler_570426165;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_linear_resampler_uninit".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_uninit" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_process_pcm_frames):
  proc ma_linear_resampler_process_pcm_frames*(
      pResampler: ptr ma_linear_resampler_570426165; pFramesIn: pointer;
      pFrameCountIn: ptr ma_uint64_570425838; pFramesOut: pointer;
      pFrameCountOut: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_linear_resampler_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_set_rate):
  proc ma_linear_resampler_set_rate*(pResampler: ptr ma_linear_resampler_570426165;
                                     sampleRateIn: ma_uint32_570425834;
                                     sampleRateOut: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_linear_resampler_set_rate".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_set_rate" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_set_rate_ratio):
  proc ma_linear_resampler_set_rate_ratio*(pResampler: ptr ma_linear_resampler_570426165;
      ratioInOut: float32): ma_result_570425882 {.cdecl,
      importc: "ma_linear_resampler_set_rate_ratio".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_set_rate_ratio" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_get_input_latency):
  proc ma_linear_resampler_get_input_latency*(
      pResampler: ptr ma_linear_resampler_570426165): ma_uint64_570425838 {.
      cdecl, importc: "ma_linear_resampler_get_input_latency".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_get_input_latency" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_get_output_latency):
  proc ma_linear_resampler_get_output_latency*(
      pResampler: ptr ma_linear_resampler_570426165): ma_uint64_570425838 {.
      cdecl, importc: "ma_linear_resampler_get_output_latency".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_get_output_latency" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_get_required_input_frame_count):
  proc ma_linear_resampler_get_required_input_frame_count*(
      pResampler: ptr ma_linear_resampler_570426165;
      outputFrameCount: ma_uint64_570425838; pInputFrameCount: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_linear_resampler_get_required_input_frame_count".}
else:
  static :
    hint("Declaration of " &
        "ma_linear_resampler_get_required_input_frame_count" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_get_expected_output_frame_count):
  proc ma_linear_resampler_get_expected_output_frame_count*(
      pResampler: ptr ma_linear_resampler_570426165; inputFrameCount: ma_uint64_570425838;
      pOutputFrameCount: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_linear_resampler_get_expected_output_frame_count".}
else:
  static :
    hint("Declaration of " &
        "ma_linear_resampler_get_expected_output_frame_count" &
        " already exists, not redeclaring")
when not declared(ma_linear_resampler_reset):
  proc ma_linear_resampler_reset*(pResampler: ptr ma_linear_resampler_570426165): ma_result_570425882 {.
      cdecl, importc: "ma_linear_resampler_reset".}
else:
  static :
    hint("Declaration of " & "ma_linear_resampler_reset" &
        " already exists, not redeclaring")
when not declared(ma_resampler_config_init):
  proc ma_resampler_config_init*(format: ma_format_570425898;
                                 channels: ma_uint32_570425834;
                                 sampleRateIn: ma_uint32_570425834;
                                 sampleRateOut: ma_uint32_570425834;
                                 algorithm: ma_resample_algorithm_570426179): ma_resampler_config_570426167 {.
      cdecl, importc: "ma_resampler_config_init".}
else:
  static :
    hint("Declaration of " & "ma_resampler_config_init" &
        " already exists, not redeclaring")
when not declared(ma_resampler_get_heap_size):
  proc ma_resampler_get_heap_size*(pConfig: ptr ma_resampler_config_570426167;
                                   pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_resampler_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_resampler_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_resampler_init_preallocated):
  proc ma_resampler_init_preallocated*(pConfig: ptr ma_resampler_config_570426167;
                                       pHeap: pointer;
                                       pResampler: ptr ma_resampler_570426183): ma_result_570425882 {.
      cdecl, importc: "ma_resampler_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_resampler_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_resampler_init):
  proc ma_resampler_init*(pConfig: ptr ma_resampler_config_570426167;
                          pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                          pResampler: ptr ma_resampler_570426183): ma_result_570425882 {.
      cdecl, importc: "ma_resampler_init".}
else:
  static :
    hint("Declaration of " & "ma_resampler_init" &
        " already exists, not redeclaring")
when not declared(ma_resampler_uninit):
  proc ma_resampler_uninit*(pResampler: ptr ma_resampler_570426183;
                            pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_resampler_uninit".}
else:
  static :
    hint("Declaration of " & "ma_resampler_uninit" &
        " already exists, not redeclaring")
when not declared(ma_resampler_process_pcm_frames):
  proc ma_resampler_process_pcm_frames*(pResampler: ptr ma_resampler_570426183;
                                        pFramesIn: pointer;
                                        pFrameCountIn: ptr ma_uint64_570425838;
                                        pFramesOut: pointer;
                                        pFrameCountOut: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_resampler_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_resampler_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resampler_set_rate):
  proc ma_resampler_set_rate*(pResampler: ptr ma_resampler_570426183;
                              sampleRateIn: ma_uint32_570425834;
                              sampleRateOut: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_resampler_set_rate".}
else:
  static :
    hint("Declaration of " & "ma_resampler_set_rate" &
        " already exists, not redeclaring")
when not declared(ma_resampler_set_rate_ratio):
  proc ma_resampler_set_rate_ratio*(pResampler: ptr ma_resampler_570426183;
                                    ratio: float32): ma_result_570425882 {.cdecl,
      importc: "ma_resampler_set_rate_ratio".}
else:
  static :
    hint("Declaration of " & "ma_resampler_set_rate_ratio" &
        " already exists, not redeclaring")
when not declared(ma_resampler_get_input_latency):
  proc ma_resampler_get_input_latency*(pResampler: ptr ma_resampler_570426183): ma_uint64_570425838 {.
      cdecl, importc: "ma_resampler_get_input_latency".}
else:
  static :
    hint("Declaration of " & "ma_resampler_get_input_latency" &
        " already exists, not redeclaring")
when not declared(ma_resampler_get_output_latency):
  proc ma_resampler_get_output_latency*(pResampler: ptr ma_resampler_570426183): ma_uint64_570425838 {.
      cdecl, importc: "ma_resampler_get_output_latency".}
else:
  static :
    hint("Declaration of " & "ma_resampler_get_output_latency" &
        " already exists, not redeclaring")
when not declared(ma_resampler_get_required_input_frame_count):
  proc ma_resampler_get_required_input_frame_count*(
      pResampler: ptr ma_resampler_570426183; outputFrameCount: ma_uint64_570425838;
      pInputFrameCount: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resampler_get_required_input_frame_count".}
else:
  static :
    hint("Declaration of " & "ma_resampler_get_required_input_frame_count" &
        " already exists, not redeclaring")
when not declared(ma_resampler_get_expected_output_frame_count):
  proc ma_resampler_get_expected_output_frame_count*(
      pResampler: ptr ma_resampler_570426183; inputFrameCount: ma_uint64_570425838;
      pOutputFrameCount: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resampler_get_expected_output_frame_count".}
else:
  static :
    hint("Declaration of " & "ma_resampler_get_expected_output_frame_count" &
        " already exists, not redeclaring")
when not declared(ma_resampler_reset):
  proc ma_resampler_reset*(pResampler: ptr ma_resampler_570426183): ma_result_570425882 {.
      cdecl, importc: "ma_resampler_reset".}
else:
  static :
    hint("Declaration of " & "ma_resampler_reset" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter_config_init):
  proc ma_channel_converter_config_init*(format: ma_format_570425898;
      channelsIn: ma_uint32_570425834; pChannelMapIn: ptr ma_channel_570425874;
      channelsOut: ma_uint32_570425834; pChannelMapOut: ptr ma_channel_570425874;
      mixingMode: ma_channel_mix_mode_570425913): ma_channel_converter_config_570426195 {.
      cdecl, importc: "ma_channel_converter_config_init".}
else:
  static :
    hint("Declaration of " & "ma_channel_converter_config_init" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter_get_heap_size):
  proc ma_channel_converter_get_heap_size*(
      pConfig: ptr ma_channel_converter_config_570426195;
      pHeapSizeInBytes: ptr uint): ma_result_570425882 {.cdecl,
      importc: "ma_channel_converter_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_channel_converter_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter_init_preallocated):
  proc ma_channel_converter_init_preallocated*(
      pConfig: ptr ma_channel_converter_config_570426195; pHeap: pointer;
      pConverter: ptr ma_channel_converter_570426199): ma_result_570425882 {.
      cdecl, importc: "ma_channel_converter_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_channel_converter_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter_init):
  proc ma_channel_converter_init*(pConfig: ptr ma_channel_converter_config_570426195;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                                  pConverter: ptr ma_channel_converter_570426199): ma_result_570425882 {.
      cdecl, importc: "ma_channel_converter_init".}
else:
  static :
    hint("Declaration of " & "ma_channel_converter_init" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter_uninit):
  proc ma_channel_converter_uninit*(pConverter: ptr ma_channel_converter_570426199;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_channel_converter_uninit".}
else:
  static :
    hint("Declaration of " & "ma_channel_converter_uninit" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter_process_pcm_frames):
  proc ma_channel_converter_process_pcm_frames*(
      pConverter: ptr ma_channel_converter_570426199; pFramesOut: pointer;
      pFramesIn: pointer; frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_channel_converter_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_channel_converter_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter_get_input_channel_map):
  proc ma_channel_converter_get_input_channel_map*(
      pConverter: ptr ma_channel_converter_570426199;
      pChannelMap: ptr ma_channel_570425874; channelMapCap: uint): ma_result_570425882 {.
      cdecl, importc: "ma_channel_converter_get_input_channel_map".}
else:
  static :
    hint("Declaration of " & "ma_channel_converter_get_input_channel_map" &
        " already exists, not redeclaring")
when not declared(ma_channel_converter_get_output_channel_map):
  proc ma_channel_converter_get_output_channel_map*(
      pConverter: ptr ma_channel_converter_570426199;
      pChannelMap: ptr ma_channel_570425874; channelMapCap: uint): ma_result_570425882 {.
      cdecl, importc: "ma_channel_converter_get_output_channel_map".}
else:
  static :
    hint("Declaration of " & "ma_channel_converter_get_output_channel_map" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_config_init_default):
  proc ma_data_converter_config_init_default*(): ma_data_converter_config_570426203 {.
      cdecl, importc: "ma_data_converter_config_init_default".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_config_init_default" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_config_init):
  proc ma_data_converter_config_init*(formatIn: ma_format_570425898;
                                      formatOut: ma_format_570425898;
                                      channelsIn: ma_uint32_570425834;
                                      channelsOut: ma_uint32_570425834;
                                      sampleRateIn: ma_uint32_570425834;
                                      sampleRateOut: ma_uint32_570425834): ma_data_converter_config_570426203 {.
      cdecl, importc: "ma_data_converter_config_init".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_config_init" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_get_heap_size):
  proc ma_data_converter_get_heap_size*(pConfig: ptr ma_data_converter_config_570426203;
                                        pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_data_converter_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_init_preallocated):
  proc ma_data_converter_init_preallocated*(
      pConfig: ptr ma_data_converter_config_570426203; pHeap: pointer;
      pConverter: ptr ma_data_converter_570426211): ma_result_570425882 {.cdecl,
      importc: "ma_data_converter_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_init):
  proc ma_data_converter_init*(pConfig: ptr ma_data_converter_config_570426203;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                               pConverter: ptr ma_data_converter_570426211): ma_result_570425882 {.
      cdecl, importc: "ma_data_converter_init".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_init" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_uninit):
  proc ma_data_converter_uninit*(pConverter: ptr ma_data_converter_570426211;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_data_converter_uninit".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_uninit" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_process_pcm_frames):
  proc ma_data_converter_process_pcm_frames*(pConverter: ptr ma_data_converter_570426211;
      pFramesIn: pointer; pFrameCountIn: ptr ma_uint64_570425838;
      pFramesOut: pointer; pFrameCountOut: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_data_converter_process_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_process_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_set_rate):
  proc ma_data_converter_set_rate*(pConverter: ptr ma_data_converter_570426211;
                                   sampleRateIn: ma_uint32_570425834;
                                   sampleRateOut: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_data_converter_set_rate".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_set_rate" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_set_rate_ratio):
  proc ma_data_converter_set_rate_ratio*(pConverter: ptr ma_data_converter_570426211;
      ratioInOut: float32): ma_result_570425882 {.cdecl,
      importc: "ma_data_converter_set_rate_ratio".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_set_rate_ratio" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_get_input_latency):
  proc ma_data_converter_get_input_latency*(pConverter: ptr ma_data_converter_570426211): ma_uint64_570425838 {.
      cdecl, importc: "ma_data_converter_get_input_latency".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_get_input_latency" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_get_output_latency):
  proc ma_data_converter_get_output_latency*(pConverter: ptr ma_data_converter_570426211): ma_uint64_570425838 {.
      cdecl, importc: "ma_data_converter_get_output_latency".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_get_output_latency" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_get_required_input_frame_count):
  proc ma_data_converter_get_required_input_frame_count*(
      pConverter: ptr ma_data_converter_570426211; outputFrameCount: ma_uint64_570425838;
      pInputFrameCount: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_data_converter_get_required_input_frame_count".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_get_required_input_frame_count" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_get_expected_output_frame_count):
  proc ma_data_converter_get_expected_output_frame_count*(
      pConverter: ptr ma_data_converter_570426211; inputFrameCount: ma_uint64_570425838;
      pOutputFrameCount: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_data_converter_get_expected_output_frame_count".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_get_expected_output_frame_count" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_get_input_channel_map):
  proc ma_data_converter_get_input_channel_map*(
      pConverter: ptr ma_data_converter_570426211; pChannelMap: ptr ma_channel_570425874;
      channelMapCap: uint): ma_result_570425882 {.cdecl,
      importc: "ma_data_converter_get_input_channel_map".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_get_input_channel_map" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_get_output_channel_map):
  proc ma_data_converter_get_output_channel_map*(
      pConverter: ptr ma_data_converter_570426211; pChannelMap: ptr ma_channel_570425874;
      channelMapCap: uint): ma_result_570425882 {.cdecl,
      importc: "ma_data_converter_get_output_channel_map".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_get_output_channel_map" &
        " already exists, not redeclaring")
when not declared(ma_data_converter_reset):
  proc ma_data_converter_reset*(pConverter: ptr ma_data_converter_570426211): ma_result_570425882 {.
      cdecl, importc: "ma_data_converter_reset".}
else:
  static :
    hint("Declaration of " & "ma_data_converter_reset" &
        " already exists, not redeclaring")
when not declared(ma_pcm_u8_to_s16):
  proc ma_pcm_u8_to_s16*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                         ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_u8_to_s16".}
else:
  static :
    hint("Declaration of " & "ma_pcm_u8_to_s16" &
        " already exists, not redeclaring")
when not declared(ma_pcm_u8_to_s24):
  proc ma_pcm_u8_to_s24*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                         ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_u8_to_s24".}
else:
  static :
    hint("Declaration of " & "ma_pcm_u8_to_s24" &
        " already exists, not redeclaring")
when not declared(ma_pcm_u8_to_s32):
  proc ma_pcm_u8_to_s32*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                         ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_u8_to_s32".}
else:
  static :
    hint("Declaration of " & "ma_pcm_u8_to_s32" &
        " already exists, not redeclaring")
when not declared(ma_pcm_u8_to_f32):
  proc ma_pcm_u8_to_f32*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                         ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_u8_to_f32".}
else:
  static :
    hint("Declaration of " & "ma_pcm_u8_to_f32" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s16_to_u8):
  proc ma_pcm_s16_to_u8*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                         ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s16_to_u8".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s16_to_u8" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s16_to_s24):
  proc ma_pcm_s16_to_s24*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s16_to_s24".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s16_to_s24" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s16_to_s32):
  proc ma_pcm_s16_to_s32*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s16_to_s32".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s16_to_s32" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s16_to_f32):
  proc ma_pcm_s16_to_f32*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s16_to_f32".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s16_to_f32" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s24_to_u8):
  proc ma_pcm_s24_to_u8*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                         ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s24_to_u8".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s24_to_u8" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s24_to_s16):
  proc ma_pcm_s24_to_s16*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s24_to_s16".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s24_to_s16" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s24_to_s32):
  proc ma_pcm_s24_to_s32*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s24_to_s32".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s24_to_s32" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s24_to_f32):
  proc ma_pcm_s24_to_f32*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s24_to_f32".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s24_to_f32" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s32_to_u8):
  proc ma_pcm_s32_to_u8*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                         ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s32_to_u8".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s32_to_u8" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s32_to_s16):
  proc ma_pcm_s32_to_s16*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s32_to_s16".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s32_to_s16" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s32_to_s24):
  proc ma_pcm_s32_to_s24*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s32_to_s24".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s32_to_s24" &
        " already exists, not redeclaring")
when not declared(ma_pcm_s32_to_f32):
  proc ma_pcm_s32_to_f32*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_s32_to_f32".}
else:
  static :
    hint("Declaration of " & "ma_pcm_s32_to_f32" &
        " already exists, not redeclaring")
when not declared(ma_pcm_f32_to_u8):
  proc ma_pcm_f32_to_u8*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                         ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_f32_to_u8".}
else:
  static :
    hint("Declaration of " & "ma_pcm_f32_to_u8" &
        " already exists, not redeclaring")
when not declared(ma_pcm_f32_to_s16):
  proc ma_pcm_f32_to_s16*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_f32_to_s16".}
else:
  static :
    hint("Declaration of " & "ma_pcm_f32_to_s16" &
        " already exists, not redeclaring")
when not declared(ma_pcm_f32_to_s24):
  proc ma_pcm_f32_to_s24*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_f32_to_s24".}
else:
  static :
    hint("Declaration of " & "ma_pcm_f32_to_s24" &
        " already exists, not redeclaring")
when not declared(ma_pcm_f32_to_s32):
  proc ma_pcm_f32_to_s32*(pOut: pointer; pIn: pointer; count: ma_uint64_570425838;
                          ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_f32_to_s32".}
else:
  static :
    hint("Declaration of " & "ma_pcm_f32_to_s32" &
        " already exists, not redeclaring")
when not declared(ma_pcm_convert):
  proc ma_pcm_convert*(pOut: pointer; formatOut: ma_format_570425898;
                       pIn: pointer; formatIn: ma_format_570425898;
                       sampleCount: ma_uint64_570425838;
                       ditherMode: ma_dither_mode_570425894): void {.cdecl,
      importc: "ma_pcm_convert".}
else:
  static :
    hint("Declaration of " & "ma_pcm_convert" &
        " already exists, not redeclaring")
when not declared(ma_convert_pcm_frames_format):
  proc ma_convert_pcm_frames_format*(pOut: pointer; formatOut: ma_format_570425898;
                                     pIn: pointer; formatIn: ma_format_570425898;
                                     frameCount: ma_uint64_570425838;
                                     channels: ma_uint32_570425834;
                                     ditherMode: ma_dither_mode_570425894): void {.
      cdecl, importc: "ma_convert_pcm_frames_format".}
else:
  static :
    hint("Declaration of " & "ma_convert_pcm_frames_format" &
        " already exists, not redeclaring")
when not declared(ma_deinterleave_pcm_frames):
  proc ma_deinterleave_pcm_frames*(format: ma_format_570425898;
                                   channels: ma_uint32_570425834;
                                   frameCount: ma_uint64_570425838;
                                   pInterleavedPCMFrames: pointer;
                                   ppDeinterleavedPCMFrames: ptr pointer): void {.
      cdecl, importc: "ma_deinterleave_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_deinterleave_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_interleave_pcm_frames):
  proc ma_interleave_pcm_frames*(format: ma_format_570425898;
                                 channels: ma_uint32_570425834;
                                 frameCount: ma_uint64_570425838;
                                 ppDeinterleavedPCMFrames: ptr pointer;
                                 pInterleavedPCMFrames: pointer): void {.cdecl,
      importc: "ma_interleave_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_interleave_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_get_channel):
  proc ma_channel_map_get_channel*(pChannelMap: ptr ma_channel_570425874;
                                   channelCount: ma_uint32_570425834;
                                   channelIndex: ma_uint32_570425834): ma_channel_570425874 {.
      cdecl, importc: "ma_channel_map_get_channel".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_get_channel" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_init_blank):
  proc ma_channel_map_init_blank*(pChannelMap: ptr ma_channel_570425874;
                                  channels: ma_uint32_570425834): void {.cdecl,
      importc: "ma_channel_map_init_blank".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_init_blank" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_init_standard):
  proc ma_channel_map_init_standard*(standardChannelMap: ma_standard_channel_map_570425917;
                                     pChannelMap: ptr ma_channel_570425874;
                                     channelMapCap: uint; channels: ma_uint32_570425834): void {.
      cdecl, importc: "ma_channel_map_init_standard".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_init_standard" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_copy):
  proc ma_channel_map_copy*(pOut: ptr ma_channel_570425874; pIn: ptr ma_channel_570425874;
                            channels: ma_uint32_570425834): void {.cdecl,
      importc: "ma_channel_map_copy".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_copy" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_copy_or_default):
  proc ma_channel_map_copy_or_default*(pOut: ptr ma_channel_570425874;
                                       channelMapCapOut: uint;
                                       pIn: ptr ma_channel_570425874;
                                       channels: ma_uint32_570425834): void {.
      cdecl, importc: "ma_channel_map_copy_or_default".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_copy_or_default" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_is_valid):
  proc ma_channel_map_is_valid*(pChannelMap: ptr ma_channel_570425874;
                                channels: ma_uint32_570425834): ma_bool32_570425844 {.
      cdecl, importc: "ma_channel_map_is_valid".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_is_valid" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_is_equal):
  proc ma_channel_map_is_equal*(pChannelMapA: ptr ma_channel_570425874;
                                pChannelMapB: ptr ma_channel_570425874;
                                channels: ma_uint32_570425834): ma_bool32_570425844 {.
      cdecl, importc: "ma_channel_map_is_equal".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_is_equal" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_is_blank):
  proc ma_channel_map_is_blank*(pChannelMap: ptr ma_channel_570425874;
                                channels: ma_uint32_570425834): ma_bool32_570425844 {.
      cdecl, importc: "ma_channel_map_is_blank".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_is_blank" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_contains_channel_position):
  proc ma_channel_map_contains_channel_position*(channels: ma_uint32_570425834;
      pChannelMap: ptr ma_channel_570425874; channelPosition: ma_channel_570425874): ma_bool32_570425844 {.
      cdecl, importc: "ma_channel_map_contains_channel_position".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_contains_channel_position" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_find_channel_position):
  proc ma_channel_map_find_channel_position*(channels: ma_uint32_570425834;
      pChannelMap: ptr ma_channel_570425874; channelPosition: ma_channel_570425874;
      pChannelIndex: ptr ma_uint32_570425834): ma_bool32_570425844 {.cdecl,
      importc: "ma_channel_map_find_channel_position".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_find_channel_position" &
        " already exists, not redeclaring")
when not declared(ma_channel_map_to_string):
  proc ma_channel_map_to_string*(pChannelMap: ptr ma_channel_570425874;
                                 channels: ma_uint32_570425834;
                                 pBufferOut: cstring; bufferCap: uint): uint {.
      cdecl, importc: "ma_channel_map_to_string".}
else:
  static :
    hint("Declaration of " & "ma_channel_map_to_string" &
        " already exists, not redeclaring")
when not declared(ma_channel_position_to_string):
  proc ma_channel_position_to_string*(channel: ma_channel_570425874): cstring {.
      cdecl, importc: "ma_channel_position_to_string".}
else:
  static :
    hint("Declaration of " & "ma_channel_position_to_string" &
        " already exists, not redeclaring")
when not declared(ma_convert_frames):
  proc ma_convert_frames*(pOut: pointer; frameCountOut: ma_uint64_570425838;
                          formatOut: ma_format_570425898;
                          channelsOut: ma_uint32_570425834;
                          sampleRateOut: ma_uint32_570425834; pIn: pointer;
                          frameCountIn: ma_uint64_570425838;
                          formatIn: ma_format_570425898; channelsIn: ma_uint32_570425834;
                          sampleRateIn: ma_uint32_570425834): ma_uint64_570425838 {.
      cdecl, importc: "ma_convert_frames".}
else:
  static :
    hint("Declaration of " & "ma_convert_frames" &
        " already exists, not redeclaring")
when not declared(ma_convert_frames_ex):
  proc ma_convert_frames_ex*(pOut: pointer; frameCountOut: ma_uint64_570425838;
                             pIn: pointer; frameCountIn: ma_uint64_570425838;
                             pConfig: ptr ma_data_converter_config_570426203): ma_uint64_570425838 {.
      cdecl, importc: "ma_convert_frames_ex".}
else:
  static :
    hint("Declaration of " & "ma_convert_frames_ex" &
        " already exists, not redeclaring")
when not declared(ma_data_source_config_init):
  proc ma_data_source_config_init*(): ma_data_source_config_570426223 {.cdecl,
      importc: "ma_data_source_config_init".}
else:
  static :
    hint("Declaration of " & "ma_data_source_config_init" &
        " already exists, not redeclaring")
when not declared(ma_data_source_init):
  proc ma_data_source_init*(pConfig: ptr ma_data_source_config_570426223;
                            pDataSource: pointer): ma_result_570425882 {.cdecl,
      importc: "ma_data_source_init".}
else:
  static :
    hint("Declaration of " & "ma_data_source_init" &
        " already exists, not redeclaring")
when not declared(ma_data_source_uninit):
  proc ma_data_source_uninit*(pDataSource: pointer): void {.cdecl,
      importc: "ma_data_source_uninit".}
else:
  static :
    hint("Declaration of " & "ma_data_source_uninit" &
        " already exists, not redeclaring")
when not declared(ma_data_source_read_pcm_frames):
  proc ma_data_source_read_pcm_frames*(pDataSource: pointer;
                                       pFramesOut: pointer;
                                       frameCount: ma_uint64_570425838;
                                       pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_data_source_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_data_source_seek_pcm_frames):
  proc ma_data_source_seek_pcm_frames*(pDataSource: pointer;
                                       frameCount: ma_uint64_570425838;
                                       pFramesSeeked: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_seek_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_data_source_seek_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_data_source_seek_to_pcm_frame):
  proc ma_data_source_seek_to_pcm_frame*(pDataSource: pointer;
      frameIndex: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_data_source_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_data_source_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_data_source_seek_seconds):
  proc ma_data_source_seek_seconds*(pDataSource: pointer; secondCount: float32;
                                    pSecondsSeeked: ptr float32): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_seek_seconds".}
else:
  static :
    hint("Declaration of " & "ma_data_source_seek_seconds" &
        " already exists, not redeclaring")
when not declared(ma_data_source_seek_to_second):
  proc ma_data_source_seek_to_second*(pDataSource: pointer;
                                      seekPointInSeconds: float32): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_seek_to_second".}
else:
  static :
    hint("Declaration of " & "ma_data_source_seek_to_second" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_data_format):
  proc ma_data_source_get_data_format*(pDataSource: pointer;
                                       pFormat: ptr ma_format_570425898;
                                       pChannels: ptr ma_uint32_570425834;
                                       pSampleRate: ptr ma_uint32_570425834;
                                       pChannelMap: ptr ma_channel_570425874;
                                       channelMapCap: uint): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_get_data_format".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_data_format" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_cursor_in_pcm_frames):
  proc ma_data_source_get_cursor_in_pcm_frames*(pDataSource: pointer;
      pCursor: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_data_source_get_cursor_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_cursor_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_length_in_pcm_frames):
  proc ma_data_source_get_length_in_pcm_frames*(pDataSource: pointer;
      pLength: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_data_source_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_cursor_in_seconds):
  proc ma_data_source_get_cursor_in_seconds*(pDataSource: pointer;
      pCursor: ptr float32): ma_result_570425882 {.cdecl,
      importc: "ma_data_source_get_cursor_in_seconds".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_cursor_in_seconds" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_length_in_seconds):
  proc ma_data_source_get_length_in_seconds*(pDataSource: pointer;
      pLength: ptr float32): ma_result_570425882 {.cdecl,
      importc: "ma_data_source_get_length_in_seconds".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_length_in_seconds" &
        " already exists, not redeclaring")
when not declared(ma_data_source_set_looping):
  proc ma_data_source_set_looping*(pDataSource: pointer; isLooping: ma_bool32_570425844): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_set_looping".}
else:
  static :
    hint("Declaration of " & "ma_data_source_set_looping" &
        " already exists, not redeclaring")
when not declared(ma_data_source_is_looping):
  proc ma_data_source_is_looping*(pDataSource: pointer): ma_bool32_570425844 {.
      cdecl, importc: "ma_data_source_is_looping".}
else:
  static :
    hint("Declaration of " & "ma_data_source_is_looping" &
        " already exists, not redeclaring")
when not declared(ma_data_source_set_range_in_pcm_frames):
  proc ma_data_source_set_range_in_pcm_frames*(pDataSource: pointer;
      rangeBegInFrames: ma_uint64_570425838; rangeEndInFrames: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_set_range_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_data_source_set_range_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_range_in_pcm_frames):
  proc ma_data_source_get_range_in_pcm_frames*(pDataSource: pointer;
      pRangeBegInFrames: ptr ma_uint64_570425838;
      pRangeEndInFrames: ptr ma_uint64_570425838): void {.cdecl,
      importc: "ma_data_source_get_range_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_range_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_data_source_set_loop_point_in_pcm_frames):
  proc ma_data_source_set_loop_point_in_pcm_frames*(pDataSource: pointer;
      loopBegInFrames: ma_uint64_570425838; loopEndInFrames: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_set_loop_point_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_data_source_set_loop_point_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_loop_point_in_pcm_frames):
  proc ma_data_source_get_loop_point_in_pcm_frames*(pDataSource: pointer;
      pLoopBegInFrames: ptr ma_uint64_570425838; pLoopEndInFrames: ptr ma_uint64_570425838): void {.
      cdecl, importc: "ma_data_source_get_loop_point_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_loop_point_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_data_source_set_current):
  proc ma_data_source_set_current*(pDataSource: pointer;
                                   pCurrentDataSource: pointer): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_set_current".}
else:
  static :
    hint("Declaration of " & "ma_data_source_set_current" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_current):
  proc ma_data_source_get_current*(pDataSource: pointer): pointer {.cdecl,
      importc: "ma_data_source_get_current".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_current" &
        " already exists, not redeclaring")
when not declared(ma_data_source_set_next):
  proc ma_data_source_set_next*(pDataSource: pointer; pNextDataSource: pointer): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_set_next".}
else:
  static :
    hint("Declaration of " & "ma_data_source_set_next" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_next):
  proc ma_data_source_get_next*(pDataSource: pointer): pointer {.cdecl,
      importc: "ma_data_source_get_next".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_next" &
        " already exists, not redeclaring")
when not declared(ma_data_source_set_next_callback):
  proc ma_data_source_set_next_callback*(pDataSource: pointer;
      onGetNext: ma_data_source_get_next_proc_570426219): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_set_next_callback".}
else:
  static :
    hint("Declaration of " & "ma_data_source_set_next_callback" &
        " already exists, not redeclaring")
when not declared(ma_data_source_get_next_callback):
  proc ma_data_source_get_next_callback*(pDataSource: pointer): ma_data_source_get_next_proc_570426219 {.
      cdecl, importc: "ma_data_source_get_next_callback".}
else:
  static :
    hint("Declaration of " & "ma_data_source_get_next_callback" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_init):
  proc ma_audio_buffer_ref_init*(format: ma_format_570425898;
                                 channels: ma_uint32_570425834;
                                 sampleRate: ma_uint32_570425834;
                                 pData: pointer; sizeInFrames: ma_uint64_570425838;
                                 pAudioBufferRef: ptr ma_audio_buffer_ref_570426231): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_ref_init".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_init" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_uninit):
  proc ma_audio_buffer_ref_uninit*(pAudioBufferRef: ptr ma_audio_buffer_ref_570426231): void {.
      cdecl, importc: "ma_audio_buffer_ref_uninit".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_uninit" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_set_data):
  proc ma_audio_buffer_ref_set_data*(pAudioBufferRef: ptr ma_audio_buffer_ref_570426231;
                                     pData: pointer; sizeInFrames: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_ref_set_data".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_set_data" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_read_pcm_frames):
  proc ma_audio_buffer_ref_read_pcm_frames*(
      pAudioBufferRef: ptr ma_audio_buffer_ref_570426231; pFramesOut: pointer;
      frameCount: ma_uint64_570425838; pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_ref_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_seek_to_pcm_frame):
  proc ma_audio_buffer_ref_seek_to_pcm_frame*(
      pAudioBufferRef: ptr ma_audio_buffer_ref_570426231; frameIndex: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_ref_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_map):
  proc ma_audio_buffer_ref_map*(pAudioBufferRef: ptr ma_audio_buffer_ref_570426231;
                                ppFramesOut: ptr pointer;
                                pFrameCount: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_ref_map".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_map" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_unmap):
  proc ma_audio_buffer_ref_unmap*(pAudioBufferRef: ptr ma_audio_buffer_ref_570426231;
                                  frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_ref_unmap".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_unmap" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_at_end):
  proc ma_audio_buffer_ref_at_end*(pAudioBufferRef: ptr ma_audio_buffer_ref_570426231): ma_bool32_570425844 {.
      cdecl, importc: "ma_audio_buffer_ref_at_end".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_at_end" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_get_cursor_in_pcm_frames):
  proc ma_audio_buffer_ref_get_cursor_in_pcm_frames*(
      pAudioBufferRef: ptr ma_audio_buffer_ref_570426231; pCursor: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_ref_get_cursor_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_get_cursor_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_get_length_in_pcm_frames):
  proc ma_audio_buffer_ref_get_length_in_pcm_frames*(
      pAudioBufferRef: ptr ma_audio_buffer_ref_570426231; pLength: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_ref_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_ref_get_available_frames):
  proc ma_audio_buffer_ref_get_available_frames*(
      pAudioBufferRef: ptr ma_audio_buffer_ref_570426231;
      pAvailableFrames: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_audio_buffer_ref_get_available_frames".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_ref_get_available_frames" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_config_init):
  proc ma_audio_buffer_config_init*(format: ma_format_570425898;
                                    channels: ma_uint32_570425834;
                                    sampleRate: ma_uint32_570425834;
                                    sizeInFrames: ma_uint64_570425838;
                                    pData: pointer; pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): ma_audio_buffer_config_570426235 {.
      cdecl, importc: "ma_audio_buffer_config_init".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_config_init" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_init):
  proc ma_audio_buffer_init*(pConfig: ptr ma_audio_buffer_config_570426235;
                             pAudioBuffer: ptr ma_audio_buffer_570426239): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_init".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_init" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_init_copy):
  proc ma_audio_buffer_init_copy*(pConfig: ptr ma_audio_buffer_config_570426235;
                                  pAudioBuffer: ptr ma_audio_buffer_570426239): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_init_copy".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_init_copy" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_alloc_and_init):
  proc ma_audio_buffer_alloc_and_init*(pConfig: ptr ma_audio_buffer_config_570426235;
                                       ppAudioBuffer: ptr ptr ma_audio_buffer_570426239): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_alloc_and_init".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_alloc_and_init" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_uninit):
  proc ma_audio_buffer_uninit*(pAudioBuffer: ptr ma_audio_buffer_570426239): void {.
      cdecl, importc: "ma_audio_buffer_uninit".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_uninit" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_uninit_and_free):
  proc ma_audio_buffer_uninit_and_free*(pAudioBuffer: ptr ma_audio_buffer_570426239): void {.
      cdecl, importc: "ma_audio_buffer_uninit_and_free".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_uninit_and_free" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_read_pcm_frames):
  proc ma_audio_buffer_read_pcm_frames*(pAudioBuffer: ptr ma_audio_buffer_570426239;
                                        pFramesOut: pointer;
                                        frameCount: ma_uint64_570425838;
                                        pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_seek_to_pcm_frame):
  proc ma_audio_buffer_seek_to_pcm_frame*(pAudioBuffer: ptr ma_audio_buffer_570426239;
      frameIndex: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_audio_buffer_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_map):
  proc ma_audio_buffer_map*(pAudioBuffer: ptr ma_audio_buffer_570426239;
                            ppFramesOut: ptr pointer; pFrameCount: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_map".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_map" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_unmap):
  proc ma_audio_buffer_unmap*(pAudioBuffer: ptr ma_audio_buffer_570426239;
                              frameCount: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_unmap".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_unmap" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_at_end):
  proc ma_audio_buffer_at_end*(pAudioBuffer: ptr ma_audio_buffer_570426239): ma_bool32_570425844 {.
      cdecl, importc: "ma_audio_buffer_at_end".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_at_end" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_get_cursor_in_pcm_frames):
  proc ma_audio_buffer_get_cursor_in_pcm_frames*(
      pAudioBuffer: ptr ma_audio_buffer_570426239; pCursor: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_get_cursor_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_get_cursor_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_get_length_in_pcm_frames):
  proc ma_audio_buffer_get_length_in_pcm_frames*(
      pAudioBuffer: ptr ma_audio_buffer_570426239; pLength: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_audio_buffer_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_audio_buffer_get_available_frames):
  proc ma_audio_buffer_get_available_frames*(pAudioBuffer: ptr ma_audio_buffer_570426239;
      pAvailableFrames: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_audio_buffer_get_available_frames".}
else:
  static :
    hint("Declaration of " & "ma_audio_buffer_get_available_frames" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data_init):
  proc ma_paged_audio_buffer_data_init*(format: ma_format_570425898;
                                        channels: ma_uint32_570425834;
                                        pData: ptr ma_paged_audio_buffer_data_570426247): ma_result_570425882 {.
      cdecl, importc: "ma_paged_audio_buffer_data_init".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_data_init" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data_uninit):
  proc ma_paged_audio_buffer_data_uninit*(pData: ptr ma_paged_audio_buffer_data_570426247;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_paged_audio_buffer_data_uninit".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_data_uninit" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data_get_head):
  proc ma_paged_audio_buffer_data_get_head*(
      pData: ptr ma_paged_audio_buffer_data_570426247): ptr ma_paged_audio_buffer_page_570426241 {.
      cdecl, importc: "ma_paged_audio_buffer_data_get_head".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_data_get_head" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data_get_tail):
  proc ma_paged_audio_buffer_data_get_tail*(
      pData: ptr ma_paged_audio_buffer_data_570426247): ptr ma_paged_audio_buffer_page_570426241 {.
      cdecl, importc: "ma_paged_audio_buffer_data_get_tail".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_data_get_tail" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data_get_length_in_pcm_frames):
  proc ma_paged_audio_buffer_data_get_length_in_pcm_frames*(
      pData: ptr ma_paged_audio_buffer_data_570426247; pLength: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_paged_audio_buffer_data_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_paged_audio_buffer_data_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data_allocate_page):
  proc ma_paged_audio_buffer_data_allocate_page*(
      pData: ptr ma_paged_audio_buffer_data_570426247;
      pageSizeInFrames: ma_uint64_570425838; pInitialData: pointer;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
      ppPage: ptr ptr ma_paged_audio_buffer_page_570426241): ma_result_570425882 {.
      cdecl, importc: "ma_paged_audio_buffer_data_allocate_page".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_data_allocate_page" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data_free_page):
  proc ma_paged_audio_buffer_data_free_page*(
      pData: ptr ma_paged_audio_buffer_data_570426247;
      pPage: ptr ma_paged_audio_buffer_page_570426241;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): ma_result_570425882 {.
      cdecl, importc: "ma_paged_audio_buffer_data_free_page".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_data_free_page" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data_append_page):
  proc ma_paged_audio_buffer_data_append_page*(
      pData: ptr ma_paged_audio_buffer_data_570426247;
      pPage: ptr ma_paged_audio_buffer_page_570426241): ma_result_570425882 {.
      cdecl, importc: "ma_paged_audio_buffer_data_append_page".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_data_append_page" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_data_allocate_and_append_page):
  proc ma_paged_audio_buffer_data_allocate_and_append_page*(
      pData: ptr ma_paged_audio_buffer_data_570426247;
      pageSizeInFrames: ma_uint32_570425834; pInitialData: pointer;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): ma_result_570425882 {.
      cdecl, importc: "ma_paged_audio_buffer_data_allocate_and_append_page".}
else:
  static :
    hint("Declaration of " &
        "ma_paged_audio_buffer_data_allocate_and_append_page" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_config_init):
  proc ma_paged_audio_buffer_config_init*(pData: ptr ma_paged_audio_buffer_data_570426247): ma_paged_audio_buffer_config_570426251 {.
      cdecl, importc: "ma_paged_audio_buffer_config_init".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_config_init" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_init):
  proc ma_paged_audio_buffer_init*(pConfig: ptr ma_paged_audio_buffer_config_570426251;
                                   pPagedAudioBuffer: ptr ma_paged_audio_buffer_570426255): ma_result_570425882 {.
      cdecl, importc: "ma_paged_audio_buffer_init".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_init" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_uninit):
  proc ma_paged_audio_buffer_uninit*(pPagedAudioBuffer: ptr ma_paged_audio_buffer_570426255): void {.
      cdecl, importc: "ma_paged_audio_buffer_uninit".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_uninit" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_read_pcm_frames):
  proc ma_paged_audio_buffer_read_pcm_frames*(
      pPagedAudioBuffer: ptr ma_paged_audio_buffer_570426255;
      pFramesOut: pointer; frameCount: ma_uint64_570425838;
      pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_paged_audio_buffer_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_seek_to_pcm_frame):
  proc ma_paged_audio_buffer_seek_to_pcm_frame*(
      pPagedAudioBuffer: ptr ma_paged_audio_buffer_570426255;
      frameIndex: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_paged_audio_buffer_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_get_cursor_in_pcm_frames):
  proc ma_paged_audio_buffer_get_cursor_in_pcm_frames*(
      pPagedAudioBuffer: ptr ma_paged_audio_buffer_570426255;
      pCursor: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_paged_audio_buffer_get_cursor_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_get_cursor_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_paged_audio_buffer_get_length_in_pcm_frames):
  proc ma_paged_audio_buffer_get_length_in_pcm_frames*(
      pPagedAudioBuffer: ptr ma_paged_audio_buffer_570426255;
      pLength: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_paged_audio_buffer_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_paged_audio_buffer_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_rb_init_ex):
  proc ma_rb_init_ex*(subbufferSizeInBytes: uint; subbufferCount: uint;
                      subbufferStrideInBytes: uint;
                      pOptionalPreallocatedBuffer: pointer;
                      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                      pRB: ptr ma_rb_570426259): ma_result_570425882 {.cdecl,
      importc: "ma_rb_init_ex".}
else:
  static :
    hint("Declaration of " & "ma_rb_init_ex" &
        " already exists, not redeclaring")
when not declared(ma_rb_init):
  proc ma_rb_init*(bufferSizeInBytes: uint;
                   pOptionalPreallocatedBuffer: pointer;
                   pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                   pRB: ptr ma_rb_570426259): ma_result_570425882 {.cdecl,
      importc: "ma_rb_init".}
else:
  static :
    hint("Declaration of " & "ma_rb_init" & " already exists, not redeclaring")
when not declared(ma_rb_uninit):
  proc ma_rb_uninit*(pRB: ptr ma_rb_570426259): void {.cdecl,
      importc: "ma_rb_uninit".}
else:
  static :
    hint("Declaration of " & "ma_rb_uninit" & " already exists, not redeclaring")
when not declared(ma_rb_reset):
  proc ma_rb_reset*(pRB: ptr ma_rb_570426259): void {.cdecl,
      importc: "ma_rb_reset".}
else:
  static :
    hint("Declaration of " & "ma_rb_reset" & " already exists, not redeclaring")
when not declared(ma_rb_acquire_read):
  proc ma_rb_acquire_read*(pRB: ptr ma_rb_570426259; pSizeInBytes: ptr uint;
                           ppBufferOut: ptr pointer): ma_result_570425882 {.
      cdecl, importc: "ma_rb_acquire_read".}
else:
  static :
    hint("Declaration of " & "ma_rb_acquire_read" &
        " already exists, not redeclaring")
when not declared(ma_rb_commit_read):
  proc ma_rb_commit_read*(pRB: ptr ma_rb_570426259; sizeInBytes: uint): ma_result_570425882 {.
      cdecl, importc: "ma_rb_commit_read".}
else:
  static :
    hint("Declaration of " & "ma_rb_commit_read" &
        " already exists, not redeclaring")
when not declared(ma_rb_acquire_write):
  proc ma_rb_acquire_write*(pRB: ptr ma_rb_570426259; pSizeInBytes: ptr uint;
                            ppBufferOut: ptr pointer): ma_result_570425882 {.
      cdecl, importc: "ma_rb_acquire_write".}
else:
  static :
    hint("Declaration of " & "ma_rb_acquire_write" &
        " already exists, not redeclaring")
when not declared(ma_rb_commit_write):
  proc ma_rb_commit_write*(pRB: ptr ma_rb_570426259; sizeInBytes: uint): ma_result_570425882 {.
      cdecl, importc: "ma_rb_commit_write".}
else:
  static :
    hint("Declaration of " & "ma_rb_commit_write" &
        " already exists, not redeclaring")
when not declared(ma_rb_seek_read):
  proc ma_rb_seek_read*(pRB: ptr ma_rb_570426259; offsetInBytes: uint): ma_result_570425882 {.
      cdecl, importc: "ma_rb_seek_read".}
else:
  static :
    hint("Declaration of " & "ma_rb_seek_read" &
        " already exists, not redeclaring")
when not declared(ma_rb_seek_write):
  proc ma_rb_seek_write*(pRB: ptr ma_rb_570426259; offsetInBytes: uint): ma_result_570425882 {.
      cdecl, importc: "ma_rb_seek_write".}
else:
  static :
    hint("Declaration of " & "ma_rb_seek_write" &
        " already exists, not redeclaring")
when not declared(ma_rb_pointer_distance):
  proc ma_rb_pointer_distance*(pRB: ptr ma_rb_570426259): ma_int32_570425832 {.
      cdecl, importc: "ma_rb_pointer_distance".}
else:
  static :
    hint("Declaration of " & "ma_rb_pointer_distance" &
        " already exists, not redeclaring")
when not declared(ma_rb_available_read):
  proc ma_rb_available_read*(pRB: ptr ma_rb_570426259): ma_uint32_570425834 {.
      cdecl, importc: "ma_rb_available_read".}
else:
  static :
    hint("Declaration of " & "ma_rb_available_read" &
        " already exists, not redeclaring")
when not declared(ma_rb_available_write):
  proc ma_rb_available_write*(pRB: ptr ma_rb_570426259): ma_uint32_570425834 {.
      cdecl, importc: "ma_rb_available_write".}
else:
  static :
    hint("Declaration of " & "ma_rb_available_write" &
        " already exists, not redeclaring")
when not declared(ma_rb_get_subbuffer_size):
  proc ma_rb_get_subbuffer_size*(pRB: ptr ma_rb_570426259): uint {.cdecl,
      importc: "ma_rb_get_subbuffer_size".}
else:
  static :
    hint("Declaration of " & "ma_rb_get_subbuffer_size" &
        " already exists, not redeclaring")
when not declared(ma_rb_get_subbuffer_stride):
  proc ma_rb_get_subbuffer_stride*(pRB: ptr ma_rb_570426259): uint {.cdecl,
      importc: "ma_rb_get_subbuffer_stride".}
else:
  static :
    hint("Declaration of " & "ma_rb_get_subbuffer_stride" &
        " already exists, not redeclaring")
when not declared(ma_rb_get_subbuffer_offset):
  proc ma_rb_get_subbuffer_offset*(pRB: ptr ma_rb_570426259;
                                   subbufferIndex: uint): uint {.cdecl,
      importc: "ma_rb_get_subbuffer_offset".}
else:
  static :
    hint("Declaration of " & "ma_rb_get_subbuffer_offset" &
        " already exists, not redeclaring")
when not declared(ma_rb_get_subbuffer_ptr):
  proc ma_rb_get_subbuffer_ptr*(pRB: ptr ma_rb_570426259;
                                subbufferIndex: uint; pBuffer: pointer): pointer {.
      cdecl, importc: "ma_rb_get_subbuffer_ptr".}
else:
  static :
    hint("Declaration of " & "ma_rb_get_subbuffer_ptr" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_init_ex):
  proc ma_pcm_rb_init_ex*(format: ma_format_570425898; channels: ma_uint32_570425834;
                          subbufferSizeInFrames: ma_uint32_570425834;
                          subbufferCount: ma_uint32_570425834;
                          subbufferStrideInFrames: ma_uint32_570425834;
                          pOptionalPreallocatedBuffer: pointer;
                          pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                          pRB: ptr ma_pcm_rb_570426263): ma_result_570425882 {.
      cdecl, importc: "ma_pcm_rb_init_ex".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_init_ex" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_init):
  proc ma_pcm_rb_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                       bufferSizeInFrames: ma_uint32_570425834;
                       pOptionalPreallocatedBuffer: pointer;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                       pRB: ptr ma_pcm_rb_570426263): ma_result_570425882 {.
      cdecl, importc: "ma_pcm_rb_init".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_init" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_uninit):
  proc ma_pcm_rb_uninit*(pRB: ptr ma_pcm_rb_570426263): void {.cdecl,
      importc: "ma_pcm_rb_uninit".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_uninit" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_reset):
  proc ma_pcm_rb_reset*(pRB: ptr ma_pcm_rb_570426263): void {.cdecl,
      importc: "ma_pcm_rb_reset".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_reset" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_acquire_read):
  proc ma_pcm_rb_acquire_read*(pRB: ptr ma_pcm_rb_570426263;
                               pSizeInFrames: ptr ma_uint32_570425834;
                               ppBufferOut: ptr pointer): ma_result_570425882 {.
      cdecl, importc: "ma_pcm_rb_acquire_read".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_acquire_read" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_commit_read):
  proc ma_pcm_rb_commit_read*(pRB: ptr ma_pcm_rb_570426263;
                              sizeInFrames: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_pcm_rb_commit_read".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_commit_read" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_acquire_write):
  proc ma_pcm_rb_acquire_write*(pRB: ptr ma_pcm_rb_570426263;
                                pSizeInFrames: ptr ma_uint32_570425834;
                                ppBufferOut: ptr pointer): ma_result_570425882 {.
      cdecl, importc: "ma_pcm_rb_acquire_write".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_acquire_write" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_commit_write):
  proc ma_pcm_rb_commit_write*(pRB: ptr ma_pcm_rb_570426263;
                               sizeInFrames: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_pcm_rb_commit_write".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_commit_write" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_seek_read):
  proc ma_pcm_rb_seek_read*(pRB: ptr ma_pcm_rb_570426263;
                            offsetInFrames: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_pcm_rb_seek_read".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_seek_read" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_seek_write):
  proc ma_pcm_rb_seek_write*(pRB: ptr ma_pcm_rb_570426263;
                             offsetInFrames: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_pcm_rb_seek_write".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_seek_write" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_pointer_distance):
  proc ma_pcm_rb_pointer_distance*(pRB: ptr ma_pcm_rb_570426263): ma_int32_570425832 {.
      cdecl, importc: "ma_pcm_rb_pointer_distance".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_pointer_distance" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_available_read):
  proc ma_pcm_rb_available_read*(pRB: ptr ma_pcm_rb_570426263): ma_uint32_570425834 {.
      cdecl, importc: "ma_pcm_rb_available_read".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_available_read" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_available_write):
  proc ma_pcm_rb_available_write*(pRB: ptr ma_pcm_rb_570426263): ma_uint32_570425834 {.
      cdecl, importc: "ma_pcm_rb_available_write".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_available_write" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_get_subbuffer_size):
  proc ma_pcm_rb_get_subbuffer_size*(pRB: ptr ma_pcm_rb_570426263): ma_uint32_570425834 {.
      cdecl, importc: "ma_pcm_rb_get_subbuffer_size".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_get_subbuffer_size" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_get_subbuffer_stride):
  proc ma_pcm_rb_get_subbuffer_stride*(pRB: ptr ma_pcm_rb_570426263): ma_uint32_570425834 {.
      cdecl, importc: "ma_pcm_rb_get_subbuffer_stride".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_get_subbuffer_stride" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_get_subbuffer_offset):
  proc ma_pcm_rb_get_subbuffer_offset*(pRB: ptr ma_pcm_rb_570426263;
                                       subbufferIndex: ma_uint32_570425834): ma_uint32_570425834 {.
      cdecl, importc: "ma_pcm_rb_get_subbuffer_offset".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_get_subbuffer_offset" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_get_subbuffer_ptr):
  proc ma_pcm_rb_get_subbuffer_ptr*(pRB: ptr ma_pcm_rb_570426263;
                                    subbufferIndex: ma_uint32_570425834;
                                    pBuffer: pointer): pointer {.cdecl,
      importc: "ma_pcm_rb_get_subbuffer_ptr".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_get_subbuffer_ptr" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_get_format):
  proc ma_pcm_rb_get_format*(pRB: ptr ma_pcm_rb_570426263): ma_format_570425898 {.
      cdecl, importc: "ma_pcm_rb_get_format".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_get_format" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_get_channels):
  proc ma_pcm_rb_get_channels*(pRB: ptr ma_pcm_rb_570426263): ma_uint32_570425834 {.
      cdecl, importc: "ma_pcm_rb_get_channels".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_get_channels" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_get_sample_rate):
  proc ma_pcm_rb_get_sample_rate*(pRB: ptr ma_pcm_rb_570426263): ma_uint32_570425834 {.
      cdecl, importc: "ma_pcm_rb_get_sample_rate".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_get_sample_rate" &
        " already exists, not redeclaring")
when not declared(ma_pcm_rb_set_sample_rate):
  proc ma_pcm_rb_set_sample_rate*(pRB: ptr ma_pcm_rb_570426263;
                                  sampleRate: ma_uint32_570425834): void {.
      cdecl, importc: "ma_pcm_rb_set_sample_rate".}
else:
  static :
    hint("Declaration of " & "ma_pcm_rb_set_sample_rate" &
        " already exists, not redeclaring")
when not declared(ma_duplex_rb_init):
  proc ma_duplex_rb_init*(captureFormat: ma_format_570425898;
                          captureChannels: ma_uint32_570425834;
                          sampleRate: ma_uint32_570425834;
                          captureInternalSampleRate: ma_uint32_570425834;
                          captureInternalPeriodSizeInFrames: ma_uint32_570425834;
                          pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                          pRB: ptr ma_duplex_rb_570426267): ma_result_570425882 {.
      cdecl, importc: "ma_duplex_rb_init".}
else:
  static :
    hint("Declaration of " & "ma_duplex_rb_init" &
        " already exists, not redeclaring")
when not declared(ma_duplex_rb_uninit):
  proc ma_duplex_rb_uninit*(pRB: ptr ma_duplex_rb_570426267): ma_result_570425882 {.
      cdecl, importc: "ma_duplex_rb_uninit".}
else:
  static :
    hint("Declaration of " & "ma_duplex_rb_uninit" &
        " already exists, not redeclaring")
when not declared(ma_result_description):
  proc ma_result_description*(result: ma_result_570425882): cstring {.cdecl,
      importc: "ma_result_description".}
else:
  static :
    hint("Declaration of " & "ma_result_description" &
        " already exists, not redeclaring")
when not declared(ma_malloc):
  proc ma_malloc*(sz: uint; pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): pointer {.
      cdecl, importc: "ma_malloc".}
else:
  static :
    hint("Declaration of " & "ma_malloc" & " already exists, not redeclaring")
when not declared(ma_calloc):
  proc ma_calloc*(sz: uint; pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): pointer {.
      cdecl, importc: "ma_calloc".}
else:
  static :
    hint("Declaration of " & "ma_calloc" & " already exists, not redeclaring")
when not declared(ma_realloc):
  proc ma_realloc*(p: pointer; sz: uint;
                   pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): pointer {.
      cdecl, importc: "ma_realloc".}
else:
  static :
    hint("Declaration of " & "ma_realloc" & " already exists, not redeclaring")
when not declared(ma_free):
  proc ma_free*(p: pointer; pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_free".}
else:
  static :
    hint("Declaration of " & "ma_free" & " already exists, not redeclaring")
when not declared(ma_aligned_malloc):
  proc ma_aligned_malloc*(sz: uint; alignment: uint;
                          pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): pointer {.
      cdecl, importc: "ma_aligned_malloc".}
else:
  static :
    hint("Declaration of " & "ma_aligned_malloc" &
        " already exists, not redeclaring")
when not declared(ma_aligned_free):
  proc ma_aligned_free*(p: pointer;
                        pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_aligned_free".}
else:
  static :
    hint("Declaration of " & "ma_aligned_free" &
        " already exists, not redeclaring")
when not declared(ma_get_format_name):
  proc ma_get_format_name*(format: ma_format_570425898): cstring {.cdecl,
      importc: "ma_get_format_name".}
else:
  static :
    hint("Declaration of " & "ma_get_format_name" &
        " already exists, not redeclaring")
when not declared(ma_blend_f32):
  proc ma_blend_f32*(pOut: ptr float32; pInA: ptr float32; pInB: ptr float32;
                     factor: float32; channels: ma_uint32_570425834): void {.
      cdecl, importc: "ma_blend_f32".}
else:
  static :
    hint("Declaration of " & "ma_blend_f32" & " already exists, not redeclaring")
when not declared(ma_get_bytes_per_sample):
  proc ma_get_bytes_per_sample*(format: ma_format_570425898): ma_uint32_570425834 {.
      cdecl, importc: "ma_get_bytes_per_sample".}
else:
  static :
    hint("Declaration of " & "ma_get_bytes_per_sample" &
        " already exists, not redeclaring")
when not declared(ma_log_level_to_string):
  proc ma_log_level_to_string*(logLevel: ma_uint32_570425834): cstring {.cdecl,
      importc: "ma_log_level_to_string".}
else:
  static :
    hint("Declaration of " & "ma_log_level_to_string" &
        " already exists, not redeclaring")
when not declared(ma_spinlock_lock):
  proc ma_spinlock_lock*(pSpinlock: ptr ma_spinlock_570425947): ma_result_570425882 {.
      cdecl, importc: "ma_spinlock_lock".}
else:
  static :
    hint("Declaration of " & "ma_spinlock_lock" &
        " already exists, not redeclaring")
when not declared(ma_spinlock_lock_noyield):
  proc ma_spinlock_lock_noyield*(pSpinlock: ptr ma_spinlock_570425947): ma_result_570425882 {.
      cdecl, importc: "ma_spinlock_lock_noyield".}
else:
  static :
    hint("Declaration of " & "ma_spinlock_lock_noyield" &
        " already exists, not redeclaring")
when not declared(ma_spinlock_unlock):
  proc ma_spinlock_unlock*(pSpinlock: ptr ma_spinlock_570425947): ma_result_570425882 {.
      cdecl, importc: "ma_spinlock_unlock".}
else:
  static :
    hint("Declaration of " & "ma_spinlock_unlock" &
        " already exists, not redeclaring")
when not declared(ma_mutex_init):
  proc ma_mutex_init*(pMutex: ptr ma_mutex_570425955): ma_result_570425882 {.
      cdecl, importc: "ma_mutex_init".}
else:
  static :
    hint("Declaration of " & "ma_mutex_init" &
        " already exists, not redeclaring")
when not declared(ma_mutex_uninit):
  proc ma_mutex_uninit*(pMutex: ptr ma_mutex_570425955): void {.cdecl,
      importc: "ma_mutex_uninit".}
else:
  static :
    hint("Declaration of " & "ma_mutex_uninit" &
        " already exists, not redeclaring")
when not declared(ma_mutex_lock):
  proc ma_mutex_lock*(pMutex: ptr ma_mutex_570425955): void {.cdecl,
      importc: "ma_mutex_lock".}
else:
  static :
    hint("Declaration of " & "ma_mutex_lock" &
        " already exists, not redeclaring")
when not declared(ma_mutex_unlock):
  proc ma_mutex_unlock*(pMutex: ptr ma_mutex_570425955): void {.cdecl,
      importc: "ma_mutex_unlock".}
else:
  static :
    hint("Declaration of " & "ma_mutex_unlock" &
        " already exists, not redeclaring")
when not declared(ma_event_init):
  proc ma_event_init*(pEvent: ptr ma_event_570425959): ma_result_570425882 {.
      cdecl, importc: "ma_event_init".}
else:
  static :
    hint("Declaration of " & "ma_event_init" &
        " already exists, not redeclaring")
when not declared(ma_event_uninit):
  proc ma_event_uninit*(pEvent: ptr ma_event_570425959): void {.cdecl,
      importc: "ma_event_uninit".}
else:
  static :
    hint("Declaration of " & "ma_event_uninit" &
        " already exists, not redeclaring")
when not declared(ma_event_wait):
  proc ma_event_wait*(pEvent: ptr ma_event_570425959): ma_result_570425882 {.
      cdecl, importc: "ma_event_wait".}
else:
  static :
    hint("Declaration of " & "ma_event_wait" &
        " already exists, not redeclaring")
when not declared(ma_event_signal):
  proc ma_event_signal*(pEvent: ptr ma_event_570425959): ma_result_570425882 {.
      cdecl, importc: "ma_event_signal".}
else:
  static :
    hint("Declaration of " & "ma_event_signal" &
        " already exists, not redeclaring")
when not declared(ma_semaphore_init):
  proc ma_semaphore_init*(initialValue: int32; pSemaphore: ptr ma_semaphore_570425963): ma_result_570425882 {.
      cdecl, importc: "ma_semaphore_init".}
else:
  static :
    hint("Declaration of " & "ma_semaphore_init" &
        " already exists, not redeclaring")
when not declared(ma_semaphore_uninit):
  proc ma_semaphore_uninit*(pSemaphore: ptr ma_semaphore_570425963): void {.
      cdecl, importc: "ma_semaphore_uninit".}
else:
  static :
    hint("Declaration of " & "ma_semaphore_uninit" &
        " already exists, not redeclaring")
when not declared(ma_semaphore_wait):
  proc ma_semaphore_wait*(pSemaphore: ptr ma_semaphore_570425963): ma_result_570425882 {.
      cdecl, importc: "ma_semaphore_wait".}
else:
  static :
    hint("Declaration of " & "ma_semaphore_wait" &
        " already exists, not redeclaring")
when not declared(ma_semaphore_release):
  proc ma_semaphore_release*(pSemaphore: ptr ma_semaphore_570425963): ma_result_570425882 {.
      cdecl, importc: "ma_semaphore_release".}
else:
  static :
    hint("Declaration of " & "ma_semaphore_release" &
        " already exists, not redeclaring")
when not declared(ma_fence_init):
  proc ma_fence_init*(pFence: ptr ma_fence_570426271): ma_result_570425882 {.
      cdecl, importc: "ma_fence_init".}
else:
  static :
    hint("Declaration of " & "ma_fence_init" &
        " already exists, not redeclaring")
when not declared(ma_fence_uninit):
  proc ma_fence_uninit*(pFence: ptr ma_fence_570426271): void {.cdecl,
      importc: "ma_fence_uninit".}
else:
  static :
    hint("Declaration of " & "ma_fence_uninit" &
        " already exists, not redeclaring")
when not declared(ma_fence_acquire):
  proc ma_fence_acquire*(pFence: ptr ma_fence_570426271): ma_result_570425882 {.
      cdecl, importc: "ma_fence_acquire".}
else:
  static :
    hint("Declaration of " & "ma_fence_acquire" &
        " already exists, not redeclaring")
when not declared(ma_fence_release):
  proc ma_fence_release*(pFence: ptr ma_fence_570426271): ma_result_570425882 {.
      cdecl, importc: "ma_fence_release".}
else:
  static :
    hint("Declaration of " & "ma_fence_release" &
        " already exists, not redeclaring")
when not declared(ma_fence_wait):
  proc ma_fence_wait*(pFence: ptr ma_fence_570426271): ma_result_570425882 {.
      cdecl, importc: "ma_fence_wait".}
else:
  static :
    hint("Declaration of " & "ma_fence_wait" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_signal):
  proc ma_async_notification_signal*(pNotification: pointer): ma_result_570425882 {.
      cdecl, importc: "ma_async_notification_signal".}
else:
  static :
    hint("Declaration of " & "ma_async_notification_signal" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_poll_init):
  proc ma_async_notification_poll_init*(pNotificationPoll: ptr ma_async_notification_poll_570426281): ma_result_570425882 {.
      cdecl, importc: "ma_async_notification_poll_init".}
else:
  static :
    hint("Declaration of " & "ma_async_notification_poll_init" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_poll_is_signalled):
  proc ma_async_notification_poll_is_signalled*(
      pNotificationPoll: ptr ma_async_notification_poll_570426281): ma_bool32_570425844 {.
      cdecl, importc: "ma_async_notification_poll_is_signalled".}
else:
  static :
    hint("Declaration of " & "ma_async_notification_poll_is_signalled" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_event_init):
  proc ma_async_notification_event_init*(
      pNotificationEvent: ptr ma_async_notification_event_570426285): ma_result_570425882 {.
      cdecl, importc: "ma_async_notification_event_init".}
else:
  static :
    hint("Declaration of " & "ma_async_notification_event_init" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_event_uninit):
  proc ma_async_notification_event_uninit*(
      pNotificationEvent: ptr ma_async_notification_event_570426285): ma_result_570425882 {.
      cdecl, importc: "ma_async_notification_event_uninit".}
else:
  static :
    hint("Declaration of " & "ma_async_notification_event_uninit" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_event_wait):
  proc ma_async_notification_event_wait*(
      pNotificationEvent: ptr ma_async_notification_event_570426285): ma_result_570425882 {.
      cdecl, importc: "ma_async_notification_event_wait".}
else:
  static :
    hint("Declaration of " & "ma_async_notification_event_wait" &
        " already exists, not redeclaring")
when not declared(ma_async_notification_event_signal):
  proc ma_async_notification_event_signal*(
      pNotificationEvent: ptr ma_async_notification_event_570426285): ma_result_570425882 {.
      cdecl, importc: "ma_async_notification_event_signal".}
else:
  static :
    hint("Declaration of " & "ma_async_notification_event_signal" &
        " already exists, not redeclaring")
when not declared(ma_slot_allocator_config_init):
  proc ma_slot_allocator_config_init*(capacity: ma_uint32_570425834): ma_slot_allocator_config_570426289 {.
      cdecl, importc: "ma_slot_allocator_config_init".}
else:
  static :
    hint("Declaration of " & "ma_slot_allocator_config_init" &
        " already exists, not redeclaring")
when not declared(ma_slot_allocator_get_heap_size):
  proc ma_slot_allocator_get_heap_size*(pConfig: ptr ma_slot_allocator_config_570426289;
                                        pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_slot_allocator_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_slot_allocator_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_slot_allocator_init_preallocated):
  proc ma_slot_allocator_init_preallocated*(
      pConfig: ptr ma_slot_allocator_config_570426289; pHeap: pointer;
      pAllocator: ptr ma_slot_allocator_570426297): ma_result_570425882 {.cdecl,
      importc: "ma_slot_allocator_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_slot_allocator_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_slot_allocator_init):
  proc ma_slot_allocator_init*(pConfig: ptr ma_slot_allocator_config_570426289;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                               pAllocator: ptr ma_slot_allocator_570426297): ma_result_570425882 {.
      cdecl, importc: "ma_slot_allocator_init".}
else:
  static :
    hint("Declaration of " & "ma_slot_allocator_init" &
        " already exists, not redeclaring")
when not declared(ma_slot_allocator_uninit):
  proc ma_slot_allocator_uninit*(pAllocator: ptr ma_slot_allocator_570426297;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_slot_allocator_uninit".}
else:
  static :
    hint("Declaration of " & "ma_slot_allocator_uninit" &
        " already exists, not redeclaring")
when not declared(ma_slot_allocator_alloc):
  proc ma_slot_allocator_alloc*(pAllocator: ptr ma_slot_allocator_570426297;
                                pSlot: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_slot_allocator_alloc".}
else:
  static :
    hint("Declaration of " & "ma_slot_allocator_alloc" &
        " already exists, not redeclaring")
when not declared(ma_slot_allocator_free):
  proc ma_slot_allocator_free*(pAllocator: ptr ma_slot_allocator_570426297;
                               slot: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_slot_allocator_free".}
else:
  static :
    hint("Declaration of " & "ma_slot_allocator_free" &
        " already exists, not redeclaring")
when not declared(ma_job_init):
  proc ma_job_init*(code: ma_uint16_570425830): ma_job_570426299 {.cdecl,
      importc: "ma_job_init".}
else:
  static :
    hint("Declaration of " & "ma_job_init" & " already exists, not redeclaring")
when not declared(ma_job_process):
  proc ma_job_process*(pJob: ptr ma_job_570426299): ma_result_570425882 {.cdecl,
      importc: "ma_job_process".}
else:
  static :
    hint("Declaration of " & "ma_job_process" &
        " already exists, not redeclaring")
when not declared(ma_job_queue_config_init):
  proc ma_job_queue_config_init*(flags: ma_uint32_570425834; capacity: ma_uint32_570425834): ma_job_queue_config_570426317 {.
      cdecl, importc: "ma_job_queue_config_init".}
else:
  static :
    hint("Declaration of " & "ma_job_queue_config_init" &
        " already exists, not redeclaring")
when not declared(ma_job_queue_get_heap_size):
  proc ma_job_queue_get_heap_size*(pConfig: ptr ma_job_queue_config_570426317;
                                   pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_job_queue_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_job_queue_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_job_queue_init_preallocated):
  proc ma_job_queue_init_preallocated*(pConfig: ptr ma_job_queue_config_570426317;
                                       pHeap: pointer; pQueue: ptr ma_job_queue_570426321): ma_result_570425882 {.
      cdecl, importc: "ma_job_queue_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_job_queue_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_job_queue_init):
  proc ma_job_queue_init*(pConfig: ptr ma_job_queue_config_570426317;
                          pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                          pQueue: ptr ma_job_queue_570426321): ma_result_570425882 {.
      cdecl, importc: "ma_job_queue_init".}
else:
  static :
    hint("Declaration of " & "ma_job_queue_init" &
        " already exists, not redeclaring")
when not declared(ma_job_queue_uninit):
  proc ma_job_queue_uninit*(pQueue: ptr ma_job_queue_570426321;
                            pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_job_queue_uninit".}
else:
  static :
    hint("Declaration of " & "ma_job_queue_uninit" &
        " already exists, not redeclaring")
when not declared(ma_job_queue_post):
  proc ma_job_queue_post*(pQueue: ptr ma_job_queue_570426321; pJob: ptr ma_job_570426299): ma_result_570425882 {.
      cdecl, importc: "ma_job_queue_post".}
else:
  static :
    hint("Declaration of " & "ma_job_queue_post" &
        " already exists, not redeclaring")
when not declared(ma_job_queue_next):
  proc ma_job_queue_next*(pQueue: ptr ma_job_queue_570426321; pJob: ptr ma_job_570426299): ma_result_570425882 {.
      cdecl, importc: "ma_job_queue_next".}
else:
  static :
    hint("Declaration of " & "ma_job_queue_next" &
        " already exists, not redeclaring")
when not declared(ma_context_config_wasapi_init):
  proc ma_context_config_wasapi_init*(): ma_context_config_wasapi_570426353 {.
      cdecl, importc: "ma_context_config_wasapi_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_wasapi_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_wasapi_init):
  proc ma_device_config_wasapi_init*(): ma_device_config_wasapi_570426357 {.
      cdecl, importc: "ma_device_config_wasapi_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_wasapi_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_wasapi):
  var ma_device_backend_wasapi* {.importc: "ma_device_backend_wasapi".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_wasapi" &
        " already exists, not redeclaring")
when not declared(ma_context_config_dsound_init):
  proc ma_context_config_dsound_init*(): ma_context_config_dsound_570426361 {.
      cdecl, importc: "ma_context_config_dsound_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_dsound_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_dsound_init):
  proc ma_device_config_dsound_init*(): ma_device_config_dsound_570426365 {.
      cdecl, importc: "ma_device_config_dsound_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_dsound_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_dsound):
  var ma_device_backend_dsound* {.importc: "ma_device_backend_dsound".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_dsound" &
        " already exists, not redeclaring")
when not declared(ma_context_config_winmm_init):
  proc ma_context_config_winmm_init*(): ma_context_config_winmm_570426369 {.
      cdecl, importc: "ma_context_config_winmm_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_winmm_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_winmm_init):
  proc ma_device_config_winmm_init*(): ma_device_config_winmm_570426373 {.cdecl,
      importc: "ma_device_config_winmm_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_winmm_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_winmm):
  var ma_device_backend_winmm* {.importc: "ma_device_backend_winmm".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_winmm" &
        " already exists, not redeclaring")
when not declared(ma_context_config_coreaudio_init):
  proc ma_context_config_coreaudio_init*(): ma_context_config_coreaudio_570426385 {.
      cdecl, importc: "ma_context_config_coreaudio_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_coreaudio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_coreaudio_init):
  proc ma_device_config_coreaudio_init*(): ma_device_config_coreaudio_570426389 {.
      cdecl, importc: "ma_device_config_coreaudio_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_coreaudio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_coreaudio):
  var ma_device_backend_coreaudio* {.importc: "ma_device_backend_coreaudio".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_coreaudio" &
        " already exists, not redeclaring")
when not declared(ma_context_config_pulseaudio_init):
  proc ma_context_config_pulseaudio_init*(): ma_context_config_pulseaudio_570426393 {.
      cdecl, importc: "ma_context_config_pulseaudio_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_pulseaudio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_pulseaudio_init):
  proc ma_device_config_pulseaudio_init*(): ma_device_config_pulseaudio_570426397 {.
      cdecl, importc: "ma_device_config_pulseaudio_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_pulseaudio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_pulseaudio):
  var ma_device_backend_pulseaudio* {.importc: "ma_device_backend_pulseaudio".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_pulseaudio" &
        " already exists, not redeclaring")
when not declared(ma_context_config_alsa_init):
  proc ma_context_config_alsa_init*(): ma_context_config_alsa_570426401 {.cdecl,
      importc: "ma_context_config_alsa_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_alsa_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_alsa_init):
  proc ma_device_config_alsa_init*(): ma_device_config_alsa_570426405 {.cdecl,
      importc: "ma_device_config_alsa_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_alsa_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_alsa):
  var ma_device_backend_alsa* {.importc: "ma_device_backend_alsa".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_alsa" &
        " already exists, not redeclaring")
when not declared(ma_context_config_jack_init):
  proc ma_context_config_jack_init*(): ma_context_config_jack_570426409 {.cdecl,
      importc: "ma_context_config_jack_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_jack_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_jack_init):
  proc ma_device_config_jack_init*(): ma_device_config_jack_570426413 {.cdecl,
      importc: "ma_device_config_jack_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_jack_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_jack):
  var ma_device_backend_jack* {.importc: "ma_device_backend_jack".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_jack" &
        " already exists, not redeclaring")
when not declared(ma_context_config_sndio_init):
  proc ma_context_config_sndio_init*(): ma_context_config_sndio_570426417 {.
      cdecl, importc: "ma_context_config_sndio_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_sndio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_sndio_init):
  proc ma_device_config_sndio_init*(): ma_device_config_sndio_570426421 {.cdecl,
      importc: "ma_device_config_sndio_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_sndio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_sndio):
  var ma_device_backend_sndio* {.importc: "ma_device_backend_sndio".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_sndio" &
        " already exists, not redeclaring")
when not declared(ma_context_config_audio4_init):
  proc ma_context_config_audio4_init*(): ma_context_config_audio4_570426425 {.
      cdecl, importc: "ma_context_config_audio4_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_audio4_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_audio4_init):
  proc ma_device_config_audio4_init*(): ma_device_config_audio4_570426429 {.
      cdecl, importc: "ma_device_config_audio4_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_audio4_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_audio4):
  var ma_device_backend_audio4* {.importc: "ma_device_backend_audio4".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_audio4" &
        " already exists, not redeclaring")
when not declared(ma_context_config_oss_init):
  proc ma_context_config_oss_init*(): ma_context_config_oss_570426433 {.cdecl,
      importc: "ma_context_config_oss_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_oss_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_oss_init):
  proc ma_device_config_oss_init*(): ma_device_config_oss_570426437 {.cdecl,
      importc: "ma_device_config_oss_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_oss_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_oss):
  var ma_device_backend_oss* {.importc: "ma_device_backend_oss".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_oss" &
        " already exists, not redeclaring")
when not declared(ma_context_config_aaudio_init):
  proc ma_context_config_aaudio_init*(): ma_context_config_aaudio_570426461 {.
      cdecl, importc: "ma_context_config_aaudio_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_aaudio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_aaudio_init):
  proc ma_device_config_aaudio_init*(): ma_device_config_aaudio_570426465 {.
      cdecl, importc: "ma_device_config_aaudio_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_aaudio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_aaudio):
  var ma_device_backend_aaudio* {.importc: "ma_device_backend_aaudio".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_aaudio" &
        " already exists, not redeclaring")
when not declared(ma_context_config_opensl_init):
  proc ma_context_config_opensl_init*(): ma_context_config_opensl_570426477 {.
      cdecl, importc: "ma_context_config_opensl_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_opensl_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_opensl_init):
  proc ma_device_config_opensl_init*(): ma_device_config_opensl_570426481 {.
      cdecl, importc: "ma_device_config_opensl_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_opensl_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_opensl):
  var ma_device_backend_opensl* {.importc: "ma_device_backend_opensl".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_opensl" &
        " already exists, not redeclaring")
when not declared(ma_context_config_webaudio_init):
  proc ma_context_config_webaudio_init*(): ma_context_config_webaudio_570426489 {.
      cdecl, importc: "ma_context_config_webaudio_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_webaudio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_webaudio_init):
  proc ma_device_config_webaudio_init*(): ma_device_config_webaudio_570426493 {.
      cdecl, importc: "ma_device_config_webaudio_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_webaudio_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_webaudio):
  var ma_device_backend_webaudio* {.importc: "ma_device_backend_webaudio".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_webaudio" &
        " already exists, not redeclaring")
when not declared(ma_context_config_null_init):
  proc ma_context_config_null_init*(): ma_context_config_null_570426497 {.cdecl,
      importc: "ma_context_config_null_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_null_init" &
        " already exists, not redeclaring")
when not declared(ma_device_config_null_init):
  proc ma_device_config_null_init*(): ma_device_config_null_570426501 {.cdecl,
      importc: "ma_device_config_null_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_null_init" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_null):
  var ma_device_backend_null* {.importc: "ma_device_backend_null".}: ptr ma_device_backend_vtable_570426343
else:
  static :
    hint("Declaration of " & "ma_device_backend_null" &
        " already exists, not redeclaring")
when not declared(ma_device_backend_config_init):
  proc ma_device_backend_config_init*(pVTable: ptr ma_device_backend_vtable_570426343;
                                      pConfig: pointer): ma_device_backend_config_570426505 {.
      cdecl, importc: "ma_device_backend_config_init".}
else:
  static :
    hint("Declaration of " & "ma_device_backend_config_init" &
        " already exists, not redeclaring")
when not declared(ma_get_stock_device_backends):
  proc ma_get_stock_device_backends*(pBackends: ptr ma_device_backend_config_570426505;
                                     backendsCap: uint): ma_uint32_570425834 {.
      cdecl, importc: "ma_get_stock_device_backends".}
else:
  static :
    hint("Declaration of " & "ma_get_stock_device_backends" &
        " already exists, not redeclaring")
when not declared(ma_get_device_backend_info):
  proc ma_get_device_backend_info*(pBackendVTable: ptr ma_device_backend_vtable_570426343;
                                   pBackendInfo: ptr ma_device_backend_info_570426509): void {.
      cdecl, importc: "ma_get_device_backend_info".}
else:
  static :
    hint("Declaration of " & "ma_get_device_backend_info" &
        " already exists, not redeclaring")
when not declared(ma_device_job_thread_config_init):
  proc ma_device_job_thread_config_init*(): ma_device_job_thread_config_570426521 {.
      cdecl, importc: "ma_device_job_thread_config_init".}
else:
  static :
    hint("Declaration of " & "ma_device_job_thread_config_init" &
        " already exists, not redeclaring")
when not declared(ma_device_job_thread_init):
  proc ma_device_job_thread_init*(pConfig: ptr ma_device_job_thread_config_570426521;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                                  pJobThread: ptr ma_device_job_thread_570426525): ma_result_570425882 {.
      cdecl, importc: "ma_device_job_thread_init".}
else:
  static :
    hint("Declaration of " & "ma_device_job_thread_init" &
        " already exists, not redeclaring")
when not declared(ma_device_job_thread_uninit):
  proc ma_device_job_thread_uninit*(pJobThread: ptr ma_device_job_thread_570426525;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_device_job_thread_uninit".}
else:
  static :
    hint("Declaration of " & "ma_device_job_thread_uninit" &
        " already exists, not redeclaring")
when not declared(ma_device_job_thread_post):
  proc ma_device_job_thread_post*(pJobThread: ptr ma_device_job_thread_570426525;
                                  pJob: ptr ma_job_570426299): ma_result_570425882 {.
      cdecl, importc: "ma_device_job_thread_post".}
else:
  static :
    hint("Declaration of " & "ma_device_job_thread_post" &
        " already exists, not redeclaring")
when not declared(ma_device_job_thread_next):
  proc ma_device_job_thread_next*(pJobThread: ptr ma_device_job_thread_570426525;
                                  pJob: ptr ma_job_570426299): ma_result_570425882 {.
      cdecl, importc: "ma_device_job_thread_next".}
else:
  static :
    hint("Declaration of " & "ma_device_job_thread_next" &
        " already exists, not redeclaring")
when not declared(ma_device_id_equal):
  proc ma_device_id_equal*(pA: ptr ma_device_id_570426573; pB: ptr ma_device_id_570426573): ma_bool32_570425844 {.
      cdecl, importc: "ma_device_id_equal".}
else:
  static :
    hint("Declaration of " & "ma_device_id_equal" &
        " already exists, not redeclaring")
when not declared(ma_context_config_init):
  proc ma_context_config_init*(): ma_context_config_570426327 {.cdecl,
      importc: "ma_context_config_init".}
else:
  static :
    hint("Declaration of " & "ma_context_config_init" &
        " already exists, not redeclaring")
when not declared(ma_context_init):
  proc ma_context_init*(pBackends: ptr ma_device_backend_config_570426505;
                        backendCount: ma_uint32_570425834;
                        pConfig: ptr ma_context_config_570426327;
                        pContext: ptr ma_context_570426323): ma_result_570425882 {.
      cdecl, importc: "ma_context_init".}
else:
  static :
    hint("Declaration of " & "ma_context_init" &
        " already exists, not redeclaring")
when not declared(ma_context_uninit):
  proc ma_context_uninit*(pContext: ptr ma_context_570426323): ma_result_570425882 {.
      cdecl, importc: "ma_context_uninit".}
else:
  static :
    hint("Declaration of " & "ma_context_uninit" &
        " already exists, not redeclaring")
when not declared(ma_context_sizeof):
  proc ma_context_sizeof*(): uint {.cdecl, importc: "ma_context_sizeof".}
else:
  static :
    hint("Declaration of " & "ma_context_sizeof" &
        " already exists, not redeclaring")
when not declared(ma_context_get_log):
  proc ma_context_get_log*(pContext: ptr ma_context_570426323): ptr ma_log_570425973 {.
      cdecl, importc: "ma_context_get_log".}
else:
  static :
    hint("Declaration of " & "ma_context_get_log" &
        " already exists, not redeclaring")
when not declared(ma_context_get_allocation_callbacks):
  proc ma_context_get_allocation_callbacks*(pContext: ptr ma_context_570426323): ptr ma_allocation_callbacks_570425921 {.
      cdecl, importc: "ma_context_get_allocation_callbacks".}
else:
  static :
    hint("Declaration of " & "ma_context_get_allocation_callbacks" &
        " already exists, not redeclaring")
when not declared(ma_context_get_thread_priority):
  proc ma_context_get_thread_priority*(pContext: ptr ma_context_570426323): ma_thread_priority_570425951 {.
      cdecl, importc: "ma_context_get_thread_priority".}
else:
  static :
    hint("Declaration of " & "ma_context_get_thread_priority" &
        " already exists, not redeclaring")
when not declared(ma_context_get_backend_state):
  proc ma_context_get_backend_state*(pContext: ptr ma_context_570426323): pointer {.
      cdecl, importc: "ma_context_get_backend_state".}
else:
  static :
    hint("Declaration of " & "ma_context_get_backend_state" &
        " already exists, not redeclaring")
when not declared(ma_context_get_backend_info):
  proc ma_context_get_backend_info*(pContext: ptr ma_context_570426323;
                                    pBackendInfo: ptr ma_device_backend_info_570426509): void {.
      cdecl, importc: "ma_context_get_backend_info".}
else:
  static :
    hint("Declaration of " & "ma_context_get_backend_info" &
        " already exists, not redeclaring")
when not declared(ma_context_enumerate_devices):
  proc ma_context_enumerate_devices*(pContext: ptr ma_context_570426323;
                                     callback: ma_enum_devices_callback_proc_570426583;
                                     pUserData: pointer): ma_result_570425882 {.
      cdecl, importc: "ma_context_enumerate_devices".}
else:
  static :
    hint("Declaration of " & "ma_context_enumerate_devices" &
        " already exists, not redeclaring")
when not declared(ma_context_get_devices):
  proc ma_context_get_devices*(pContext: ptr ma_context_570426323;
                               ppPlaybackDeviceInfos: ptr ptr ma_device_info_570426577;
                               pPlaybackDeviceCount: ptr ma_uint32_570425834;
                               ppCaptureDeviceInfos: ptr ptr ma_device_info_570426577;
                               pCaptureDeviceCount: ptr ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_context_get_devices".}
else:
  static :
    hint("Declaration of " & "ma_context_get_devices" &
        " already exists, not redeclaring")
when not declared(ma_context_get_device_info):
  proc ma_context_get_device_info*(pContext: ptr ma_context_570426323;
                                   deviceType: ma_device_type_570426561;
                                   pDeviceID: ptr ma_device_id_570426573;
                                   pDeviceInfo: ptr ma_device_info_570426577): ma_result_570425882 {.
      cdecl, importc: "ma_context_get_device_info".}
else:
  static :
    hint("Declaration of " & "ma_context_get_device_info" &
        " already exists, not redeclaring")
when not declared(ma_device_config_init):
  proc ma_device_config_init*(deviceType: ma_device_type_570426561): ma_device_config_570426335 {.
      cdecl, importc: "ma_device_config_init".}
else:
  static :
    hint("Declaration of " & "ma_device_config_init" &
        " already exists, not redeclaring")
when not declared(ma_device_init):
  proc ma_device_init*(pContext: ptr ma_context_570426323;
                       pConfig: ptr ma_device_config_570426335;
                       pDevice: ptr ma_device_570426331): ma_result_570425882 {.
      cdecl, importc: "ma_device_init".}
else:
  static :
    hint("Declaration of " & "ma_device_init" &
        " already exists, not redeclaring")
when not declared(ma_device_init_ex):
  proc ma_device_init_ex*(pBackends: ptr ma_device_backend_config_570426505;
                          backendCount: ma_uint32_570425834;
                          pContextConfig: ptr ma_context_config_570426327;
                          pConfig: ptr ma_device_config_570426335;
                          pDevice: ptr ma_device_570426331): ma_result_570425882 {.
      cdecl, importc: "ma_device_init_ex".}
else:
  static :
    hint("Declaration of " & "ma_device_init_ex" &
        " already exists, not redeclaring")
when not declared(ma_device_uninit):
  proc ma_device_uninit*(pDevice: ptr ma_device_570426331): void {.cdecl,
      importc: "ma_device_uninit".}
else:
  static :
    hint("Declaration of " & "ma_device_uninit" &
        " already exists, not redeclaring")
when not declared(ma_device_get_context):
  proc ma_device_get_context*(pDevice: ptr ma_device_570426331): ptr ma_context_570426323 {.
      cdecl, importc: "ma_device_get_context".}
else:
  static :
    hint("Declaration of " & "ma_device_get_context" &
        " already exists, not redeclaring")
when not declared(ma_device_get_log):
  proc ma_device_get_log*(pDevice: ptr ma_device_570426331): ptr ma_log_570425973 {.
      cdecl, importc: "ma_device_get_log".}
else:
  static :
    hint("Declaration of " & "ma_device_get_log" &
        " already exists, not redeclaring")
when not declared(ma_device_get_type):
  proc ma_device_get_type*(pDevice: ptr ma_device_570426331): ma_device_type_570426561 {.
      cdecl, importc: "ma_device_get_type".}
else:
  static :
    hint("Declaration of " & "ma_device_get_type" &
        " already exists, not redeclaring")
when not declared(ma_device_get_allocation_callbacks):
  proc ma_device_get_allocation_callbacks*(pDevice: ptr ma_device_570426331): ptr ma_allocation_callbacks_570425921 {.
      cdecl, importc: "ma_device_get_allocation_callbacks".}
else:
  static :
    hint("Declaration of " & "ma_device_get_allocation_callbacks" &
        " already exists, not redeclaring")
when not declared(ma_device_get_backend_state):
  proc ma_device_get_backend_state*(pDevice: ptr ma_device_570426331): pointer {.
      cdecl, importc: "ma_device_get_backend_state".}
else:
  static :
    hint("Declaration of " & "ma_device_get_backend_state" &
        " already exists, not redeclaring")
when not declared(ma_device_get_info):
  proc ma_device_get_info*(pDevice: ptr ma_device_570426331;
                           type_arg: ma_device_type_570426561;
                           pDeviceInfo: ptr ma_device_info_570426577): ma_result_570425882 {.
      cdecl, importc: "ma_device_get_info".}
else:
  static :
    hint("Declaration of " & "ma_device_get_info" &
        " already exists, not redeclaring")
when not declared(ma_device_get_name):
  proc ma_device_get_name*(pDevice: ptr ma_device_570426331;
                           type_arg: ma_device_type_570426561; pName: cstring;
                           nameCap: uint;
                           pLengthNotIncludingNullTerminator: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_device_get_name".}
else:
  static :
    hint("Declaration of " & "ma_device_get_name" &
        " already exists, not redeclaring")
when not declared(ma_device_start):
  proc ma_device_start*(pDevice: ptr ma_device_570426331): ma_result_570425882 {.
      cdecl, importc: "ma_device_start".}
else:
  static :
    hint("Declaration of " & "ma_device_start" &
        " already exists, not redeclaring")
when not declared(ma_device_stop):
  proc ma_device_stop*(pDevice: ptr ma_device_570426331): ma_result_570425882 {.
      cdecl, importc: "ma_device_stop".}
else:
  static :
    hint("Declaration of " & "ma_device_stop" &
        " already exists, not redeclaring")
when not declared(ma_device_is_started):
  proc ma_device_is_started*(pDevice: ptr ma_device_570426331): ma_bool32_570425844 {.
      cdecl, importc: "ma_device_is_started".}
else:
  static :
    hint("Declaration of " & "ma_device_is_started" &
        " already exists, not redeclaring")
when not declared(ma_device_get_status):
  proc ma_device_get_status*(pDevice: ptr ma_device_570426331): ma_device_status_570426513 {.
      cdecl, importc: "ma_device_get_status".}
else:
  static :
    hint("Declaration of " & "ma_device_get_status" &
        " already exists, not redeclaring")
when not declared(ma_device_post_init):
  proc ma_device_post_init*(pDevice: ptr ma_device_570426331;
                            deviceType: ma_device_type_570426561;
                            pPlaybackDescriptor: ptr ma_device_descriptor_570426339;
                            pCaptureDescriptor: ptr ma_device_descriptor_570426339): ma_result_570425882 {.
      cdecl, importc: "ma_device_post_init".}
else:
  static :
    hint("Declaration of " & "ma_device_post_init" &
        " already exists, not redeclaring")
when not declared(ma_device_set_master_volume):
  proc ma_device_set_master_volume*(pDevice: ptr ma_device_570426331;
                                    volume: float32): ma_result_570425882 {.
      cdecl, importc: "ma_device_set_master_volume".}
else:
  static :
    hint("Declaration of " & "ma_device_set_master_volume" &
        " already exists, not redeclaring")
when not declared(ma_device_get_master_volume):
  proc ma_device_get_master_volume*(pDevice: ptr ma_device_570426331;
                                    pVolume: ptr float32): ma_result_570425882 {.
      cdecl, importc: "ma_device_get_master_volume".}
else:
  static :
    hint("Declaration of " & "ma_device_get_master_volume" &
        " already exists, not redeclaring")
when not declared(ma_device_set_master_volume_db):
  proc ma_device_set_master_volume_db*(pDevice: ptr ma_device_570426331;
                                       gainDB: float32): ma_result_570425882 {.
      cdecl, importc: "ma_device_set_master_volume_db".}
else:
  static :
    hint("Declaration of " & "ma_device_set_master_volume_db" &
        " already exists, not redeclaring")
when not declared(ma_device_get_master_volume_db):
  proc ma_device_get_master_volume_db*(pDevice: ptr ma_device_570426331;
                                       pGainDB: ptr float32): ma_result_570425882 {.
      cdecl, importc: "ma_device_get_master_volume_db".}
else:
  static :
    hint("Declaration of " & "ma_device_get_master_volume_db" &
        " already exists, not redeclaring")
when not declared(ma_device_handle_backend_data_callback):
  proc ma_device_handle_backend_data_callback*(pDevice: ptr ma_device_570426331;
      pOutput: pointer; pInput: pointer; frameCount: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_device_handle_backend_data_callback".}
else:
  static :
    hint("Declaration of " & "ma_device_handle_backend_data_callback" &
        " already exists, not redeclaring")
when not declared(ma_device_post_notification):
  proc ma_device_post_notification*(notification: ma_device_notification_570426553): void {.
      cdecl, importc: "ma_device_post_notification".}
else:
  static :
    hint("Declaration of " & "ma_device_post_notification" &
        " already exists, not redeclaring")
when not declared(ma_device_post_notification_started):
  proc ma_device_post_notification_started*(pDevice: ptr ma_device_570426331): void {.
      cdecl, importc: "ma_device_post_notification_started".}
else:
  static :
    hint("Declaration of " & "ma_device_post_notification_started" &
        " already exists, not redeclaring")
when not declared(ma_device_post_notification_stopped):
  proc ma_device_post_notification_stopped*(pDevice: ptr ma_device_570426331): void {.
      cdecl, importc: "ma_device_post_notification_stopped".}
else:
  static :
    hint("Declaration of " & "ma_device_post_notification_stopped" &
        " already exists, not redeclaring")
when not declared(ma_device_post_notification_rerouted):
  proc ma_device_post_notification_rerouted*(pDevice: ptr ma_device_570426331): void {.
      cdecl, importc: "ma_device_post_notification_rerouted".}
else:
  static :
    hint("Declaration of " & "ma_device_post_notification_rerouted" &
        " already exists, not redeclaring")
when not declared(ma_device_post_notification_interruption_began):
  proc ma_device_post_notification_interruption_began*(pDevice: ptr ma_device_570426331): void {.
      cdecl, importc: "ma_device_post_notification_interruption_began".}
else:
  static :
    hint("Declaration of " & "ma_device_post_notification_interruption_began" &
        " already exists, not redeclaring")
when not declared(ma_device_post_notification_interruption_ended):
  proc ma_device_post_notification_interruption_ended*(pDevice: ptr ma_device_570426331): void {.
      cdecl, importc: "ma_device_post_notification_interruption_ended".}
else:
  static :
    hint("Declaration of " & "ma_device_post_notification_interruption_ended" &
        " already exists, not redeclaring")
when not declared(ma_device_post_notification_unlocked):
  proc ma_device_post_notification_unlocked*(pDevice: ptr ma_device_570426331): void {.
      cdecl, importc: "ma_device_post_notification_unlocked".}
else:
  static :
    hint("Declaration of " & "ma_device_post_notification_unlocked" &
        " already exists, not redeclaring")
when not declared(ma_calculate_buffer_size_in_frames_from_descriptor):
  proc ma_calculate_buffer_size_in_frames_from_descriptor*(
      pDescriptor: ptr ma_device_descriptor_570426339;
      nativeSampleRate: ma_uint32_570425834): ma_uint32_570425834 {.cdecl,
      importc: "ma_calculate_buffer_size_in_frames_from_descriptor".}
else:
  static :
    hint("Declaration of " &
        "ma_calculate_buffer_size_in_frames_from_descriptor" &
        " already exists, not redeclaring")
when not declared(ma_calculate_buffer_size_in_milliseconds_from_frames):
  proc ma_calculate_buffer_size_in_milliseconds_from_frames*(
      bufferSizeInFrames: ma_uint32_570425834; sampleRate: ma_uint32_570425834): ma_uint32_570425834 {.
      cdecl, importc: "ma_calculate_buffer_size_in_milliseconds_from_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_calculate_buffer_size_in_milliseconds_from_frames" &
        " already exists, not redeclaring")
when not declared(ma_calculate_buffer_size_in_frames_from_milliseconds):
  proc ma_calculate_buffer_size_in_frames_from_milliseconds*(
      bufferSizeInMilliseconds: ma_uint32_570425834; sampleRate: ma_uint32_570425834): ma_uint32_570425834 {.
      cdecl, importc: "ma_calculate_buffer_size_in_frames_from_milliseconds".}
else:
  static :
    hint("Declaration of " &
        "ma_calculate_buffer_size_in_frames_from_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_copy_pcm_frames):
  proc ma_copy_pcm_frames*(dst: pointer; src: pointer; frameCount: ma_uint64_570425838;
                           format: ma_format_570425898; channels: ma_uint32_570425834): void {.
      cdecl, importc: "ma_copy_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_copy_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_silence_pcm_frames):
  proc ma_silence_pcm_frames*(p: pointer; frameCount: ma_uint64_570425838;
                              format: ma_format_570425898; channels: ma_uint32_570425834): void {.
      cdecl, importc: "ma_silence_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_silence_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_offset_pcm_frames_ptr):
  proc ma_offset_pcm_frames_ptr*(p: pointer; offsetInFrames: ma_uint64_570425838;
                                 format: ma_format_570425898;
                                 channels: ma_uint32_570425834): pointer {.
      cdecl, importc: "ma_offset_pcm_frames_ptr".}
else:
  static :
    hint("Declaration of " & "ma_offset_pcm_frames_ptr" &
        " already exists, not redeclaring")
when not declared(ma_offset_pcm_frames_const_ptr):
  proc ma_offset_pcm_frames_const_ptr*(p: pointer; offsetInFrames: ma_uint64_570425838;
                                       format: ma_format_570425898;
                                       channels: ma_uint32_570425834): pointer {.
      cdecl, importc: "ma_offset_pcm_frames_const_ptr".}
else:
  static :
    hint("Declaration of " & "ma_offset_pcm_frames_const_ptr" &
        " already exists, not redeclaring")
when not declared(ma_clip_samples_u8):
  proc ma_clip_samples_u8*(pDst: ptr ma_uint8_570425826; pSrc: ptr ma_int16_570425828;
                           count: ma_uint64_570425838): void {.cdecl,
      importc: "ma_clip_samples_u8".}
else:
  static :
    hint("Declaration of " & "ma_clip_samples_u8" &
        " already exists, not redeclaring")
when not declared(ma_clip_samples_s16):
  proc ma_clip_samples_s16*(pDst: ptr ma_int16_570425828; pSrc: ptr ma_int32_570425832;
                            count: ma_uint64_570425838): void {.cdecl,
      importc: "ma_clip_samples_s16".}
else:
  static :
    hint("Declaration of " & "ma_clip_samples_s16" &
        " already exists, not redeclaring")
when not declared(ma_clip_samples_s24):
  proc ma_clip_samples_s24*(pDst: ptr ma_uint8_570425826; pSrc: ptr ma_int64_570425836;
                            count: ma_uint64_570425838): void {.cdecl,
      importc: "ma_clip_samples_s24".}
else:
  static :
    hint("Declaration of " & "ma_clip_samples_s24" &
        " already exists, not redeclaring")
when not declared(ma_clip_samples_s32):
  proc ma_clip_samples_s32*(pDst: ptr ma_int32_570425832; pSrc: ptr ma_int64_570425836;
                            count: ma_uint64_570425838): void {.cdecl,
      importc: "ma_clip_samples_s32".}
else:
  static :
    hint("Declaration of " & "ma_clip_samples_s32" &
        " already exists, not redeclaring")
when not declared(ma_clip_samples_f32):
  proc ma_clip_samples_f32*(pDst: ptr float32; pSrc: ptr float32; count: ma_uint64_570425838): void {.
      cdecl, importc: "ma_clip_samples_f32".}
else:
  static :
    hint("Declaration of " & "ma_clip_samples_f32" &
        " already exists, not redeclaring")
when not declared(ma_clip_pcm_frames):
  proc ma_clip_pcm_frames*(pDst: pointer; pSrc: pointer; frameCount: ma_uint64_570425838;
                           format: ma_format_570425898; channels: ma_uint32_570425834): void {.
      cdecl, importc: "ma_clip_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_clip_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_u8):
  proc ma_copy_and_apply_volume_factor_u8*(pSamplesOut: ptr ma_uint8_570425826;
      pSamplesIn: ptr ma_uint8_570425826; sampleCount: ma_uint64_570425838;
      factor: float32): void {.cdecl,
                              importc: "ma_copy_and_apply_volume_factor_u8".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_u8" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_s16):
  proc ma_copy_and_apply_volume_factor_s16*(pSamplesOut: ptr ma_int16_570425828;
      pSamplesIn: ptr ma_int16_570425828; sampleCount: ma_uint64_570425838;
      factor: float32): void {.cdecl,
                              importc: "ma_copy_and_apply_volume_factor_s16".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_s16" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_s24):
  proc ma_copy_and_apply_volume_factor_s24*(pSamplesOut: pointer;
      pSamplesIn: pointer; sampleCount: ma_uint64_570425838; factor: float32): void {.
      cdecl, importc: "ma_copy_and_apply_volume_factor_s24".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_s24" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_s32):
  proc ma_copy_and_apply_volume_factor_s32*(pSamplesOut: ptr ma_int32_570425832;
      pSamplesIn: ptr ma_int32_570425832; sampleCount: ma_uint64_570425838;
      factor: float32): void {.cdecl,
                              importc: "ma_copy_and_apply_volume_factor_s32".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_s32" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_f32):
  proc ma_copy_and_apply_volume_factor_f32*(pSamplesOut: ptr float32;
      pSamplesIn: ptr float32; sampleCount: ma_uint64_570425838; factor: float32): void {.
      cdecl, importc: "ma_copy_and_apply_volume_factor_f32".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_f32" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_u8):
  proc ma_apply_volume_factor_u8*(pSamples: ptr ma_uint8_570425826;
                                  sampleCount: ma_uint64_570425838;
                                  factor: float32): void {.cdecl,
      importc: "ma_apply_volume_factor_u8".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_u8" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_s16):
  proc ma_apply_volume_factor_s16*(pSamples: ptr ma_int16_570425828;
                                   sampleCount: ma_uint64_570425838;
                                   factor: float32): void {.cdecl,
      importc: "ma_apply_volume_factor_s16".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_s16" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_s24):
  proc ma_apply_volume_factor_s24*(pSamples: pointer; sampleCount: ma_uint64_570425838;
                                   factor: float32): void {.cdecl,
      importc: "ma_apply_volume_factor_s24".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_s24" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_s32):
  proc ma_apply_volume_factor_s32*(pSamples: ptr ma_int32_570425832;
                                   sampleCount: ma_uint64_570425838;
                                   factor: float32): void {.cdecl,
      importc: "ma_apply_volume_factor_s32".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_s32" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_f32):
  proc ma_apply_volume_factor_f32*(pSamples: ptr float32; sampleCount: ma_uint64_570425838;
                                   factor: float32): void {.cdecl,
      importc: "ma_apply_volume_factor_f32".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_f32" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_pcm_frames_u8):
  proc ma_copy_and_apply_volume_factor_pcm_frames_u8*(pFramesOut: ptr ma_uint8_570425826;
      pFramesIn: ptr ma_uint8_570425826; frameCount: ma_uint64_570425838;
      channels: ma_uint32_570425834; factor: float32): void {.cdecl,
      importc: "ma_copy_and_apply_volume_factor_pcm_frames_u8".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_pcm_frames_u8" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_pcm_frames_s16):
  proc ma_copy_and_apply_volume_factor_pcm_frames_s16*(pFramesOut: ptr ma_int16_570425828;
      pFramesIn: ptr ma_int16_570425828; frameCount: ma_uint64_570425838;
      channels: ma_uint32_570425834; factor: float32): void {.cdecl,
      importc: "ma_copy_and_apply_volume_factor_pcm_frames_s16".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_pcm_frames_s16" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_pcm_frames_s24):
  proc ma_copy_and_apply_volume_factor_pcm_frames_s24*(pFramesOut: pointer;
      pFramesIn: pointer; frameCount: ma_uint64_570425838; channels: ma_uint32_570425834;
      factor: float32): void {.cdecl, importc: "ma_copy_and_apply_volume_factor_pcm_frames_s24".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_pcm_frames_s24" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_pcm_frames_s32):
  proc ma_copy_and_apply_volume_factor_pcm_frames_s32*(pFramesOut: ptr ma_int32_570425832;
      pFramesIn: ptr ma_int32_570425832; frameCount: ma_uint64_570425838;
      channels: ma_uint32_570425834; factor: float32): void {.cdecl,
      importc: "ma_copy_and_apply_volume_factor_pcm_frames_s32".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_pcm_frames_s32" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_pcm_frames_f32):
  proc ma_copy_and_apply_volume_factor_pcm_frames_f32*(pFramesOut: ptr float32;
      pFramesIn: ptr float32; frameCount: ma_uint64_570425838;
      channels: ma_uint32_570425834; factor: float32): void {.cdecl,
      importc: "ma_copy_and_apply_volume_factor_pcm_frames_f32".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_pcm_frames_f32" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_pcm_frames):
  proc ma_copy_and_apply_volume_factor_pcm_frames*(pFramesOut: pointer;
      pFramesIn: pointer; frameCount: ma_uint64_570425838; format: ma_format_570425898;
      channels: ma_uint32_570425834; factor: float32): void {.cdecl,
      importc: "ma_copy_and_apply_volume_factor_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_pcm_frames_u8):
  proc ma_apply_volume_factor_pcm_frames_u8*(pFrames: ptr ma_uint8_570425826;
      frameCount: ma_uint64_570425838; channels: ma_uint32_570425834;
      factor: float32): void {.cdecl,
                              importc: "ma_apply_volume_factor_pcm_frames_u8".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_pcm_frames_u8" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_pcm_frames_s16):
  proc ma_apply_volume_factor_pcm_frames_s16*(pFrames: ptr ma_int16_570425828;
      frameCount: ma_uint64_570425838; channels: ma_uint32_570425834;
      factor: float32): void {.cdecl,
                              importc: "ma_apply_volume_factor_pcm_frames_s16".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_pcm_frames_s16" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_pcm_frames_s24):
  proc ma_apply_volume_factor_pcm_frames_s24*(pFrames: pointer;
      frameCount: ma_uint64_570425838; channels: ma_uint32_570425834;
      factor: float32): void {.cdecl,
                              importc: "ma_apply_volume_factor_pcm_frames_s24".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_pcm_frames_s24" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_pcm_frames_s32):
  proc ma_apply_volume_factor_pcm_frames_s32*(pFrames: ptr ma_int32_570425832;
      frameCount: ma_uint64_570425838; channels: ma_uint32_570425834;
      factor: float32): void {.cdecl,
                              importc: "ma_apply_volume_factor_pcm_frames_s32".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_pcm_frames_s32" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_pcm_frames_f32):
  proc ma_apply_volume_factor_pcm_frames_f32*(pFrames: ptr float32;
      frameCount: ma_uint64_570425838; channels: ma_uint32_570425834;
      factor: float32): void {.cdecl,
                              importc: "ma_apply_volume_factor_pcm_frames_f32".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_pcm_frames_f32" &
        " already exists, not redeclaring")
when not declared(ma_apply_volume_factor_pcm_frames):
  proc ma_apply_volume_factor_pcm_frames*(pFrames: pointer;
      frameCount: ma_uint64_570425838; format: ma_format_570425898;
      channels: ma_uint32_570425834; factor: float32): void {.cdecl,
      importc: "ma_apply_volume_factor_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_apply_volume_factor_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_factor_per_channel_f32):
  proc ma_copy_and_apply_volume_factor_per_channel_f32*(pFramesOut: ptr float32;
      pFramesIn: ptr float32; frameCount: ma_uint64_570425838;
      channels: ma_uint32_570425834; pChannelGains: ptr float32): void {.cdecl,
      importc: "ma_copy_and_apply_volume_factor_per_channel_f32".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_factor_per_channel_f32" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_and_clip_samples_u8):
  proc ma_copy_and_apply_volume_and_clip_samples_u8*(pDst: ptr ma_uint8_570425826;
      pSrc: ptr ma_int16_570425828; count: ma_uint64_570425838; volume: float32): void {.
      cdecl, importc: "ma_copy_and_apply_volume_and_clip_samples_u8".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_and_clip_samples_u8" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_and_clip_samples_s16):
  proc ma_copy_and_apply_volume_and_clip_samples_s16*(pDst: ptr ma_int16_570425828;
      pSrc: ptr ma_int32_570425832; count: ma_uint64_570425838; volume: float32): void {.
      cdecl, importc: "ma_copy_and_apply_volume_and_clip_samples_s16".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_and_clip_samples_s16" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_and_clip_samples_s24):
  proc ma_copy_and_apply_volume_and_clip_samples_s24*(pDst: ptr ma_uint8_570425826;
      pSrc: ptr ma_int64_570425836; count: ma_uint64_570425838; volume: float32): void {.
      cdecl, importc: "ma_copy_and_apply_volume_and_clip_samples_s24".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_and_clip_samples_s24" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_and_clip_samples_s32):
  proc ma_copy_and_apply_volume_and_clip_samples_s32*(pDst: ptr ma_int32_570425832;
      pSrc: ptr ma_int64_570425836; count: ma_uint64_570425838; volume: float32): void {.
      cdecl, importc: "ma_copy_and_apply_volume_and_clip_samples_s32".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_and_clip_samples_s32" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_and_clip_samples_f32):
  proc ma_copy_and_apply_volume_and_clip_samples_f32*(pDst: ptr float32;
      pSrc: ptr float32; count: ma_uint64_570425838; volume: float32): void {.
      cdecl, importc: "ma_copy_and_apply_volume_and_clip_samples_f32".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_and_clip_samples_f32" &
        " already exists, not redeclaring")
when not declared(ma_copy_and_apply_volume_and_clip_pcm_frames):
  proc ma_copy_and_apply_volume_and_clip_pcm_frames*(pDst: pointer;
      pSrc: pointer; frameCount: ma_uint64_570425838; format: ma_format_570425898;
      channels: ma_uint32_570425834; volume: float32): void {.cdecl,
      importc: "ma_copy_and_apply_volume_and_clip_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_copy_and_apply_volume_and_clip_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_volume_linear_to_db):
  proc ma_volume_linear_to_db*(factor: float32): float32 {.cdecl,
      importc: "ma_volume_linear_to_db".}
else:
  static :
    hint("Declaration of " & "ma_volume_linear_to_db" &
        " already exists, not redeclaring")
when not declared(ma_volume_db_to_linear):
  proc ma_volume_db_to_linear*(gain: float32): float32 {.cdecl,
      importc: "ma_volume_db_to_linear".}
else:
  static :
    hint("Declaration of " & "ma_volume_db_to_linear" &
        " already exists, not redeclaring")
when not declared(ma_mix_pcm_frames_f32):
  proc ma_mix_pcm_frames_f32*(pDst: ptr float32; pSrc: ptr float32;
                              frameCount: ma_uint64_570425838;
                              channels: ma_uint32_570425834; volume: float32): ma_result_570425882 {.
      cdecl, importc: "ma_mix_pcm_frames_f32".}
else:
  static :
    hint("Declaration of " & "ma_mix_pcm_frames_f32" &
        " already exists, not redeclaring")
when not declared(ma_vfs_open):
  proc ma_vfs_open*(pVFS: pointer; pFilePath: cstring; openMode: ma_uint32_570425834;
                    pFile: ptr ma_vfs_file_570426587): ma_result_570425882 {.
      cdecl, importc: "ma_vfs_open".}
else:
  static :
    hint("Declaration of " & "ma_vfs_open" & " already exists, not redeclaring")
when not declared(ma_vfs_open_w):
  proc ma_vfs_open_w*(pVFS: pointer; pFilePath: ptr wchar_t_570426309;
                      openMode: ma_uint32_570425834; pFile: ptr ma_vfs_file_570426587): ma_result_570425882 {.
      cdecl, importc: "ma_vfs_open_w".}
else:
  static :
    hint("Declaration of " & "ma_vfs_open_w" &
        " already exists, not redeclaring")
when not declared(ma_vfs_close):
  proc ma_vfs_close*(pVFS: pointer; file: ma_vfs_file_570426587): ma_result_570425882 {.
      cdecl, importc: "ma_vfs_close".}
else:
  static :
    hint("Declaration of " & "ma_vfs_close" & " already exists, not redeclaring")
when not declared(ma_vfs_read):
  proc ma_vfs_read*(pVFS: pointer; file: ma_vfs_file_570426587; pDst: pointer;
                    sizeInBytes: uint; pBytesRead: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_vfs_read".}
else:
  static :
    hint("Declaration of " & "ma_vfs_read" & " already exists, not redeclaring")
when not declared(ma_vfs_write):
  proc ma_vfs_write*(pVFS: pointer; file: ma_vfs_file_570426587; pSrc: pointer;
                     sizeInBytes: uint; pBytesWritten: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_vfs_write".}
else:
  static :
    hint("Declaration of " & "ma_vfs_write" & " already exists, not redeclaring")
when not declared(ma_vfs_seek):
  proc ma_vfs_seek*(pVFS: pointer; file: ma_vfs_file_570426587;
                    offset: ma_int64_570425836; origin: ma_seek_origin_570426595): ma_result_570425882 {.
      cdecl, importc: "ma_vfs_seek".}
else:
  static :
    hint("Declaration of " & "ma_vfs_seek" & " already exists, not redeclaring")
when not declared(ma_vfs_tell):
  proc ma_vfs_tell*(pVFS: pointer; file: ma_vfs_file_570426587;
                    pCursor: ptr ma_int64_570425836): ma_result_570425882 {.
      cdecl, importc: "ma_vfs_tell".}
else:
  static :
    hint("Declaration of " & "ma_vfs_tell" & " already exists, not redeclaring")
when not declared(ma_vfs_info):
  proc ma_vfs_info*(pVFS: pointer; file: ma_vfs_file_570426587;
                    pInfo: ptr ma_file_info_570426599): ma_result_570425882 {.
      cdecl, importc: "ma_vfs_info".}
else:
  static :
    hint("Declaration of " & "ma_vfs_info" & " already exists, not redeclaring")
when not declared(ma_vfs_open_and_read_file):
  proc ma_vfs_open_and_read_file*(pVFS: pointer; pFilePath: cstring;
                                  ppData: ptr pointer; pSize: ptr uint;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): ma_result_570425882 {.
      cdecl, importc: "ma_vfs_open_and_read_file".}
else:
  static :
    hint("Declaration of " & "ma_vfs_open_and_read_file" &
        " already exists, not redeclaring")
when not declared(ma_default_vfs_init):
  proc ma_default_vfs_init*(pVFS: ptr ma_default_vfs_570426607;
                            pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): ma_result_570425882 {.
      cdecl, importc: "ma_default_vfs_init".}
else:
  static :
    hint("Declaration of " & "ma_default_vfs_init" &
        " already exists, not redeclaring")
when not declared(ma_encoding_format_from_path):
  proc ma_encoding_format_from_path*(pFilePath: cstring): ma_encoding_format_570426617 {.
      cdecl, importc: "ma_encoding_format_from_path".}
else:
  static :
    hint("Declaration of " & "ma_encoding_format_from_path" &
        " already exists, not redeclaring")
when not declared(ma_encoding_format_from_path_w):
  proc ma_encoding_format_from_path_w*(pFilePath: ptr wchar_t_570426309): ma_encoding_format_570426617 {.
      cdecl, importc: "ma_encoding_format_from_path_w".}
else:
  static :
    hint("Declaration of " & "ma_encoding_format_from_path_w" &
        " already exists, not redeclaring")
when not declared(ma_decoder_config_init):
  proc ma_decoder_config_init*(outputFormat: ma_format_570425898;
                               outputChannels: ma_uint32_570425834;
                               outputSampleRate: ma_uint32_570425834): ma_decoder_config_570426639 {.
      cdecl, importc: "ma_decoder_config_init".}
else:
  static :
    hint("Declaration of " & "ma_decoder_config_init" &
        " already exists, not redeclaring")
when not declared(ma_decoder_config_init_default):
  proc ma_decoder_config_init_default*(): ma_decoder_config_570426639 {.cdecl,
      importc: "ma_decoder_config_init_default".}
else:
  static :
    hint("Declaration of " & "ma_decoder_config_init_default" &
        " already exists, not redeclaring")
when not declared(ma_decoder_init):
  proc ma_decoder_init*(onRead: ma_decoder_read_proc_570426631;
                        onSeek: ma_decoder_seek_proc_570426633;
                        onTell: ma_decoder_tell_proc_570426635;
                        pUserData: pointer; pConfig: ptr ma_decoder_config_570426639;
                        pDecoder: ptr ma_decoder_570426619): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_init".}
else:
  static :
    hint("Declaration of " & "ma_decoder_init" &
        " already exists, not redeclaring")
when not declared(ma_decoder_init_memory):
  proc ma_decoder_init_memory*(pData: pointer; dataSize: uint;
                               pConfig: ptr ma_decoder_config_570426639;
                               pDecoder: ptr ma_decoder_570426619): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_init_memory".}
else:
  static :
    hint("Declaration of " & "ma_decoder_init_memory" &
        " already exists, not redeclaring")
when not declared(ma_decoder_init_vfs):
  proc ma_decoder_init_vfs*(pVFS: pointer; pFilePath: cstring;
                            pConfig: ptr ma_decoder_config_570426639;
                            pDecoder: ptr ma_decoder_570426619): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_init_vfs".}
else:
  static :
    hint("Declaration of " & "ma_decoder_init_vfs" &
        " already exists, not redeclaring")
when not declared(ma_decoder_init_vfs_w):
  proc ma_decoder_init_vfs_w*(pVFS: pointer; pFilePath: ptr wchar_t_570426309;
                              pConfig: ptr ma_decoder_config_570426639;
                              pDecoder: ptr ma_decoder_570426619): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_init_vfs_w".}
else:
  static :
    hint("Declaration of " & "ma_decoder_init_vfs_w" &
        " already exists, not redeclaring")
when not declared(ma_decoder_init_file):
  proc ma_decoder_init_file*(pFilePath: cstring; pConfig: ptr ma_decoder_config_570426639;
                             pDecoder: ptr ma_decoder_570426619): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_init_file".}
else:
  static :
    hint("Declaration of " & "ma_decoder_init_file" &
        " already exists, not redeclaring")
when not declared(ma_decoder_init_file_w):
  proc ma_decoder_init_file_w*(pFilePath: ptr wchar_t_570426309;
                               pConfig: ptr ma_decoder_config_570426639;
                               pDecoder: ptr ma_decoder_570426619): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_init_file_w".}
else:
  static :
    hint("Declaration of " & "ma_decoder_init_file_w" &
        " already exists, not redeclaring")
when not declared(ma_decoder_uninit):
  proc ma_decoder_uninit*(pDecoder: ptr ma_decoder_570426619): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_uninit".}
else:
  static :
    hint("Declaration of " & "ma_decoder_uninit" &
        " already exists, not redeclaring")
when not declared(ma_decoder_read_pcm_frames):
  proc ma_decoder_read_pcm_frames*(pDecoder: ptr ma_decoder_570426619;
                                   pFramesOut: pointer; frameCount: ma_uint64_570425838;
                                   pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_decoder_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_decoder_seek_to_pcm_frame):
  proc ma_decoder_seek_to_pcm_frame*(pDecoder: ptr ma_decoder_570426619;
                                     frameIndex: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_decoder_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_decoder_get_data_format):
  proc ma_decoder_get_data_format*(pDecoder: ptr ma_decoder_570426619;
                                   pFormat: ptr ma_format_570425898;
                                   pChannels: ptr ma_uint32_570425834;
                                   pSampleRate: ptr ma_uint32_570425834;
                                   pChannelMap: ptr ma_channel_570425874;
                                   channelMapCap: uint): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_get_data_format".}
else:
  static :
    hint("Declaration of " & "ma_decoder_get_data_format" &
        " already exists, not redeclaring")
when not declared(ma_decoder_get_cursor_in_pcm_frames):
  proc ma_decoder_get_cursor_in_pcm_frames*(pDecoder: ptr ma_decoder_570426619;
      pCursor: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_decoder_get_cursor_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_decoder_get_cursor_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_decoder_get_length_in_pcm_frames):
  proc ma_decoder_get_length_in_pcm_frames*(pDecoder: ptr ma_decoder_570426619;
      pLength: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_decoder_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_decoder_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_decoder_get_available_frames):
  proc ma_decoder_get_available_frames*(pDecoder: ptr ma_decoder_570426619;
                                        pAvailableFrames: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_decoder_get_available_frames".}
else:
  static :
    hint("Declaration of " & "ma_decoder_get_available_frames" &
        " already exists, not redeclaring")
when not declared(ma_decoder_get_encoding_format):
  proc ma_decoder_get_encoding_format*(pDecoder: ptr ma_decoder_570426619): ma_encoding_format_570426617 {.
      cdecl, importc: "ma_decoder_get_encoding_format".}
else:
  static :
    hint("Declaration of " & "ma_decoder_get_encoding_format" &
        " already exists, not redeclaring")
when not declared(ma_decode_from_vfs):
  proc ma_decode_from_vfs*(pVFS: pointer; pFilePath: cstring;
                           pConfig: ptr ma_decoder_config_570426639;
                           pFrameCountOut: ptr ma_uint64_570425838;
                           ppPCMFramesOut: ptr pointer): ma_result_570425882 {.
      cdecl, importc: "ma_decode_from_vfs".}
else:
  static :
    hint("Declaration of " & "ma_decode_from_vfs" &
        " already exists, not redeclaring")
when not declared(ma_decode_file):
  proc ma_decode_file*(pFilePath: cstring; pConfig: ptr ma_decoder_config_570426639;
                       pFrameCountOut: ptr ma_uint64_570425838;
                       ppPCMFramesOut: ptr pointer): ma_result_570425882 {.
      cdecl, importc: "ma_decode_file".}
else:
  static :
    hint("Declaration of " & "ma_decode_file" &
        " already exists, not redeclaring")
when not declared(ma_decode_memory):
  proc ma_decode_memory*(pData: pointer; dataSize: uint;
                         pConfig: ptr ma_decoder_config_570426639;
                         pFrameCountOut: ptr ma_uint64_570425838;
                         ppPCMFramesOut: ptr pointer): ma_result_570425882 {.
      cdecl, importc: "ma_decode_memory".}
else:
  static :
    hint("Declaration of " & "ma_decode_memory" &
        " already exists, not redeclaring")
when not declared(ma_decoding_backend_wav):
  var ma_decoding_backend_wav* {.importc: "ma_decoding_backend_wav".}: ptr ma_decoding_backend_vtable_570426629
else:
  static :
    hint("Declaration of " & "ma_decoding_backend_wav" &
        " already exists, not redeclaring")
when not declared(ma_decoding_backend_flac):
  var ma_decoding_backend_flac* {.importc: "ma_decoding_backend_flac".}: ptr ma_decoding_backend_vtable_570426629
else:
  static :
    hint("Declaration of " & "ma_decoding_backend_flac" &
        " already exists, not redeclaring")
when not declared(ma_decoding_backend_mp3):
  var ma_decoding_backend_mp3* {.importc: "ma_decoding_backend_mp3".}: ptr ma_decoding_backend_vtable_570426629
else:
  static :
    hint("Declaration of " & "ma_decoding_backend_mp3" &
        " already exists, not redeclaring")
when not declared(ma_encoder_config_init):
  proc ma_encoder_config_init*(encodingFormat: ma_encoding_format_570426617;
                               format: ma_format_570425898; channels: ma_uint32_570425834;
                               sampleRate: ma_uint32_570425834): ma_encoder_config_570426657 {.
      cdecl, importc: "ma_encoder_config_init".}
else:
  static :
    hint("Declaration of " & "ma_encoder_config_init" &
        " already exists, not redeclaring")
when not declared(ma_encoder_init):
  proc ma_encoder_init*(onWrite: ma_encoder_write_proc_570426645;
                        onSeek: ma_encoder_seek_proc_570426647;
                        pUserData: pointer; pConfig: ptr ma_encoder_config_570426657;
                        pEncoder: ptr ma_encoder_570426641): ma_result_570425882 {.
      cdecl, importc: "ma_encoder_init".}
else:
  static :
    hint("Declaration of " & "ma_encoder_init" &
        " already exists, not redeclaring")
when not declared(ma_encoder_init_vfs):
  proc ma_encoder_init_vfs*(pVFS: pointer; pFilePath: cstring;
                            pConfig: ptr ma_encoder_config_570426657;
                            pEncoder: ptr ma_encoder_570426641): ma_result_570425882 {.
      cdecl, importc: "ma_encoder_init_vfs".}
else:
  static :
    hint("Declaration of " & "ma_encoder_init_vfs" &
        " already exists, not redeclaring")
when not declared(ma_encoder_init_vfs_w):
  proc ma_encoder_init_vfs_w*(pVFS: pointer; pFilePath: ptr wchar_t_570426309;
                              pConfig: ptr ma_encoder_config_570426657;
                              pEncoder: ptr ma_encoder_570426641): ma_result_570425882 {.
      cdecl, importc: "ma_encoder_init_vfs_w".}
else:
  static :
    hint("Declaration of " & "ma_encoder_init_vfs_w" &
        " already exists, not redeclaring")
when not declared(ma_encoder_init_file):
  proc ma_encoder_init_file*(pFilePath: cstring; pConfig: ptr ma_encoder_config_570426657;
                             pEncoder: ptr ma_encoder_570426641): ma_result_570425882 {.
      cdecl, importc: "ma_encoder_init_file".}
else:
  static :
    hint("Declaration of " & "ma_encoder_init_file" &
        " already exists, not redeclaring")
when not declared(ma_encoder_init_file_w):
  proc ma_encoder_init_file_w*(pFilePath: ptr wchar_t_570426309;
                               pConfig: ptr ma_encoder_config_570426657;
                               pEncoder: ptr ma_encoder_570426641): ma_result_570425882 {.
      cdecl, importc: "ma_encoder_init_file_w".}
else:
  static :
    hint("Declaration of " & "ma_encoder_init_file_w" &
        " already exists, not redeclaring")
when not declared(ma_encoder_uninit):
  proc ma_encoder_uninit*(pEncoder: ptr ma_encoder_570426641): void {.cdecl,
      importc: "ma_encoder_uninit".}
else:
  static :
    hint("Declaration of " & "ma_encoder_uninit" &
        " already exists, not redeclaring")
when not declared(ma_encoder_write_pcm_frames):
  proc ma_encoder_write_pcm_frames*(pEncoder: ptr ma_encoder_570426641;
                                    pFramesIn: pointer; frameCount: ma_uint64_570425838;
                                    pFramesWritten: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_encoder_write_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_encoder_write_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_waveform_config_init):
  proc ma_waveform_config_init*(format: ma_format_570425898;
                                channels: ma_uint32_570425834;
                                sampleRate: ma_uint32_570425834;
                                type_arg: ma_waveform_type_570426661;
                                amplitude: float64; frequency: float64): ma_waveform_config_570426665 {.
      cdecl, importc: "ma_waveform_config_init".}
else:
  static :
    hint("Declaration of " & "ma_waveform_config_init" &
        " already exists, not redeclaring")
when not declared(ma_waveform_init):
  proc ma_waveform_init*(pConfig: ptr ma_waveform_config_570426665;
                         pWaveform: ptr ma_waveform_570426669): ma_result_570425882 {.
      cdecl, importc: "ma_waveform_init".}
else:
  static :
    hint("Declaration of " & "ma_waveform_init" &
        " already exists, not redeclaring")
when not declared(ma_waveform_uninit):
  proc ma_waveform_uninit*(pWaveform: ptr ma_waveform_570426669): void {.cdecl,
      importc: "ma_waveform_uninit".}
else:
  static :
    hint("Declaration of " & "ma_waveform_uninit" &
        " already exists, not redeclaring")
when not declared(ma_waveform_read_pcm_frames):
  proc ma_waveform_read_pcm_frames*(pWaveform: ptr ma_waveform_570426669;
                                    pFramesOut: pointer; frameCount: ma_uint64_570425838;
                                    pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_waveform_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_waveform_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_waveform_seek_to_pcm_frame):
  proc ma_waveform_seek_to_pcm_frame*(pWaveform: ptr ma_waveform_570426669;
                                      frameIndex: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_waveform_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_waveform_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_waveform_set_amplitude):
  proc ma_waveform_set_amplitude*(pWaveform: ptr ma_waveform_570426669;
                                  amplitude: float64): ma_result_570425882 {.
      cdecl, importc: "ma_waveform_set_amplitude".}
else:
  static :
    hint("Declaration of " & "ma_waveform_set_amplitude" &
        " already exists, not redeclaring")
when not declared(ma_waveform_set_frequency):
  proc ma_waveform_set_frequency*(pWaveform: ptr ma_waveform_570426669;
                                  frequency: float64): ma_result_570425882 {.
      cdecl, importc: "ma_waveform_set_frequency".}
else:
  static :
    hint("Declaration of " & "ma_waveform_set_frequency" &
        " already exists, not redeclaring")
when not declared(ma_waveform_set_type):
  proc ma_waveform_set_type*(pWaveform: ptr ma_waveform_570426669;
                             type_arg: ma_waveform_type_570426661): ma_result_570425882 {.
      cdecl, importc: "ma_waveform_set_type".}
else:
  static :
    hint("Declaration of " & "ma_waveform_set_type" &
        " already exists, not redeclaring")
when not declared(ma_waveform_set_sample_rate):
  proc ma_waveform_set_sample_rate*(pWaveform: ptr ma_waveform_570426669;
                                    sampleRate: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_waveform_set_sample_rate".}
else:
  static :
    hint("Declaration of " & "ma_waveform_set_sample_rate" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_config_init):
  proc ma_pulsewave_config_init*(format: ma_format_570425898;
                                 channels: ma_uint32_570425834;
                                 sampleRate: ma_uint32_570425834;
                                 dutyCycle: float64; amplitude: float64;
                                 frequency: float64): ma_pulsewave_config_570426673 {.
      cdecl, importc: "ma_pulsewave_config_init".}
else:
  static :
    hint("Declaration of " & "ma_pulsewave_config_init" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_init):
  proc ma_pulsewave_init*(pConfig: ptr ma_pulsewave_config_570426673;
                          pWaveform: ptr ma_pulsewave_570426677): ma_result_570425882 {.
      cdecl, importc: "ma_pulsewave_init".}
else:
  static :
    hint("Declaration of " & "ma_pulsewave_init" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_uninit):
  proc ma_pulsewave_uninit*(pWaveform: ptr ma_pulsewave_570426677): void {.
      cdecl, importc: "ma_pulsewave_uninit".}
else:
  static :
    hint("Declaration of " & "ma_pulsewave_uninit" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_read_pcm_frames):
  proc ma_pulsewave_read_pcm_frames*(pWaveform: ptr ma_pulsewave_570426677;
                                     pFramesOut: pointer; frameCount: ma_uint64_570425838;
                                     pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_pulsewave_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_pulsewave_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_seek_to_pcm_frame):
  proc ma_pulsewave_seek_to_pcm_frame*(pWaveform: ptr ma_pulsewave_570426677;
                                       frameIndex: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_pulsewave_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_pulsewave_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_set_amplitude):
  proc ma_pulsewave_set_amplitude*(pWaveform: ptr ma_pulsewave_570426677;
                                   amplitude: float64): ma_result_570425882 {.
      cdecl, importc: "ma_pulsewave_set_amplitude".}
else:
  static :
    hint("Declaration of " & "ma_pulsewave_set_amplitude" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_set_frequency):
  proc ma_pulsewave_set_frequency*(pWaveform: ptr ma_pulsewave_570426677;
                                   frequency: float64): ma_result_570425882 {.
      cdecl, importc: "ma_pulsewave_set_frequency".}
else:
  static :
    hint("Declaration of " & "ma_pulsewave_set_frequency" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_set_sample_rate):
  proc ma_pulsewave_set_sample_rate*(pWaveform: ptr ma_pulsewave_570426677;
                                     sampleRate: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_pulsewave_set_sample_rate".}
else:
  static :
    hint("Declaration of " & "ma_pulsewave_set_sample_rate" &
        " already exists, not redeclaring")
when not declared(ma_pulsewave_set_duty_cycle):
  proc ma_pulsewave_set_duty_cycle*(pWaveform: ptr ma_pulsewave_570426677;
                                    dutyCycle: float64): ma_result_570425882 {.
      cdecl, importc: "ma_pulsewave_set_duty_cycle".}
else:
  static :
    hint("Declaration of " & "ma_pulsewave_set_duty_cycle" &
        " already exists, not redeclaring")
when not declared(ma_noise_config_init):
  proc ma_noise_config_init*(format: ma_format_570425898; channels: ma_uint32_570425834;
                             type_arg: ma_noise_type_570426681; seed: ma_int32_570425832;
                             amplitude: float64): ma_noise_config_570426685 {.
      cdecl, importc: "ma_noise_config_init".}
else:
  static :
    hint("Declaration of " & "ma_noise_config_init" &
        " already exists, not redeclaring")
when not declared(ma_noise_get_heap_size):
  proc ma_noise_get_heap_size*(pConfig: ptr ma_noise_config_570426685;
                               pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_noise_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_noise_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_noise_init_preallocated):
  proc ma_noise_init_preallocated*(pConfig: ptr ma_noise_config_570426685;
                                   pHeap: pointer; pNoise: ptr ma_noise_570426689): ma_result_570425882 {.
      cdecl, importc: "ma_noise_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_noise_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_noise_init):
  proc ma_noise_init*(pConfig: ptr ma_noise_config_570426685;
                      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                      pNoise: ptr ma_noise_570426689): ma_result_570425882 {.
      cdecl, importc: "ma_noise_init".}
else:
  static :
    hint("Declaration of " & "ma_noise_init" &
        " already exists, not redeclaring")
when not declared(ma_noise_uninit):
  proc ma_noise_uninit*(pNoise: ptr ma_noise_570426689;
                        pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_noise_uninit".}
else:
  static :
    hint("Declaration of " & "ma_noise_uninit" &
        " already exists, not redeclaring")
when not declared(ma_noise_read_pcm_frames):
  proc ma_noise_read_pcm_frames*(pNoise: ptr ma_noise_570426689;
                                 pFramesOut: pointer; frameCount: ma_uint64_570425838;
                                 pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_noise_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_noise_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_noise_set_amplitude):
  proc ma_noise_set_amplitude*(pNoise: ptr ma_noise_570426689;
                               amplitude: float64): ma_result_570425882 {.cdecl,
      importc: "ma_noise_set_amplitude".}
else:
  static :
    hint("Declaration of " & "ma_noise_set_amplitude" &
        " already exists, not redeclaring")
when not declared(ma_noise_set_seed):
  proc ma_noise_set_seed*(pNoise: ptr ma_noise_570426689; seed: ma_int32_570425832): ma_result_570425882 {.
      cdecl, importc: "ma_noise_set_seed".}
else:
  static :
    hint("Declaration of " & "ma_noise_set_seed" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_pipeline_notifications_init):
  proc ma_resource_manager_pipeline_notifications_init*(): ma_resource_manager_pipeline_notifications_570426721 {.
      cdecl, importc: "ma_resource_manager_pipeline_notifications_init".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_pipeline_notifications_init" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_config_init):
  proc ma_resource_manager_data_source_config_init*(): ma_resource_manager_data_source_config_570426729 {.
      cdecl, importc: "ma_resource_manager_data_source_config_init".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_config_init" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_config_init):
  proc ma_resource_manager_config_init*(): ma_resource_manager_config_570426741 {.
      cdecl, importc: "ma_resource_manager_config_init".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_config_init" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_init):
  proc ma_resource_manager_init*(pConfig: ptr ma_resource_manager_config_570426741;
                                 pResourceManager: ptr ma_resource_manager_570426691): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_init".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_init" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_uninit):
  proc ma_resource_manager_uninit*(pResourceManager: ptr ma_resource_manager_570426691): void {.
      cdecl, importc: "ma_resource_manager_uninit".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_uninit" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_get_log):
  proc ma_resource_manager_get_log*(pResourceManager: ptr ma_resource_manager_570426691): ptr ma_log_570425973 {.
      cdecl, importc: "ma_resource_manager_get_log".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_get_log" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_register_file):
  proc ma_resource_manager_register_file*(
      pResourceManager: ptr ma_resource_manager_570426691; pFilePath: cstring;
      flags: ma_uint32_570425834): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_register_file".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_register_file" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_register_file_w):
  proc ma_resource_manager_register_file_w*(
      pResourceManager: ptr ma_resource_manager_570426691;
      pFilePath: ptr wchar_t_570426309; flags: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_register_file_w".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_register_file_w" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_register_decoded_data):
  proc ma_resource_manager_register_decoded_data*(
      pResourceManager: ptr ma_resource_manager_570426691; pName: cstring;
      pData: pointer; frameCount: ma_uint64_570425838; format: ma_format_570425898;
      channels: ma_uint32_570425834; sampleRate: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_register_decoded_data".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_register_decoded_data" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_register_decoded_data_w):
  proc ma_resource_manager_register_decoded_data_w*(
      pResourceManager: ptr ma_resource_manager_570426691; pName: ptr wchar_t_570426309;
      pData: pointer; frameCount: ma_uint64_570425838; format: ma_format_570425898;
      channels: ma_uint32_570425834; sampleRate: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_register_decoded_data_w".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_register_decoded_data_w" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_register_encoded_data):
  proc ma_resource_manager_register_encoded_data*(
      pResourceManager: ptr ma_resource_manager_570426691; pName: cstring;
      pData: pointer; sizeInBytes: uint): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_register_encoded_data".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_register_encoded_data" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_register_encoded_data_w):
  proc ma_resource_manager_register_encoded_data_w*(
      pResourceManager: ptr ma_resource_manager_570426691; pName: ptr wchar_t_570426309;
      pData: pointer; sizeInBytes: uint): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_register_encoded_data_w".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_register_encoded_data_w" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_unregister_file):
  proc ma_resource_manager_unregister_file*(
      pResourceManager: ptr ma_resource_manager_570426691; pFilePath: cstring): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_unregister_file".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_unregister_file" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_unregister_file_w):
  proc ma_resource_manager_unregister_file_w*(
      pResourceManager: ptr ma_resource_manager_570426691;
      pFilePath: ptr wchar_t_570426309): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_unregister_file_w".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_unregister_file_w" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_unregister_data):
  proc ma_resource_manager_unregister_data*(
      pResourceManager: ptr ma_resource_manager_570426691; pName: cstring): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_unregister_data".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_unregister_data" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_unregister_data_w):
  proc ma_resource_manager_unregister_data_w*(
      pResourceManager: ptr ma_resource_manager_570426691; pName: ptr wchar_t_570426309): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_unregister_data_w".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_unregister_data_w" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_init_ex):
  proc ma_resource_manager_data_buffer_init_ex*(
      pResourceManager: ptr ma_resource_manager_570426691;
      pConfig: ptr ma_resource_manager_data_source_config_570426729;
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_buffer_init_ex".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_init_ex" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_init):
  proc ma_resource_manager_data_buffer_init*(
      pResourceManager: ptr ma_resource_manager_570426691; pFilePath: cstring;
      flags: ma_uint32_570425834;
      pNotifications: ptr ma_resource_manager_pipeline_notifications_570426721;
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_buffer_init".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_init" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_init_w):
  proc ma_resource_manager_data_buffer_init_w*(
      pResourceManager: ptr ma_resource_manager_570426691;
      pFilePath: ptr wchar_t_570426309; flags: ma_uint32_570425834;
      pNotifications: ptr ma_resource_manager_pipeline_notifications_570426721;
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_buffer_init_w".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_init_w" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_init_copy):
  proc ma_resource_manager_data_buffer_init_copy*(
      pResourceManager: ptr ma_resource_manager_570426691;
      pExistingDataBuffer: ptr ma_resource_manager_data_buffer_570426699;
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_buffer_init_copy".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_init_copy" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_uninit):
  proc ma_resource_manager_data_buffer_uninit*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_buffer_uninit".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_uninit" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_read_pcm_frames):
  proc ma_resource_manager_data_buffer_read_pcm_frames*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699;
      pFramesOut: pointer; frameCount: ma_uint64_570425838;
      pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_buffer_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_seek_to_pcm_frame):
  proc ma_resource_manager_data_buffer_seek_to_pcm_frame*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699;
      frameIndex: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_buffer_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_get_data_format):
  proc ma_resource_manager_data_buffer_get_data_format*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699;
      pFormat: ptr ma_format_570425898; pChannels: ptr ma_uint32_570425834;
      pSampleRate: ptr ma_uint32_570425834; pChannelMap: ptr ma_channel_570425874;
      channelMapCap: uint): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_buffer_get_data_format".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_get_data_format" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_get_cursor_in_pcm_frames):
  proc ma_resource_manager_data_buffer_get_cursor_in_pcm_frames*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699;
      pCursor: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_buffer_get_cursor_in_pcm_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_resource_manager_data_buffer_get_cursor_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_get_length_in_pcm_frames):
  proc ma_resource_manager_data_buffer_get_length_in_pcm_frames*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699;
      pLength: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_buffer_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_resource_manager_data_buffer_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_result):
  proc ma_resource_manager_data_buffer_result*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_buffer_result".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_result" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_set_looping):
  proc ma_resource_manager_data_buffer_set_looping*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699;
      isLooping: ma_bool32_570425844): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_buffer_set_looping".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_set_looping" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_is_looping):
  proc ma_resource_manager_data_buffer_is_looping*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699): ma_bool32_570425844 {.
      cdecl, importc: "ma_resource_manager_data_buffer_is_looping".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_buffer_is_looping" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_buffer_get_available_frames):
  proc ma_resource_manager_data_buffer_get_available_frames*(
      pDataBuffer: ptr ma_resource_manager_data_buffer_570426699;
      pAvailableFrames: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_buffer_get_available_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_resource_manager_data_buffer_get_available_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_init_ex):
  proc ma_resource_manager_data_stream_init_ex*(
      pResourceManager: ptr ma_resource_manager_570426691;
      pConfig: ptr ma_resource_manager_data_source_config_570426729;
      pDataStream: ptr ma_resource_manager_data_stream_570426703): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_stream_init_ex".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_init_ex" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_init):
  proc ma_resource_manager_data_stream_init*(
      pResourceManager: ptr ma_resource_manager_570426691; pFilePath: cstring;
      flags: ma_uint32_570425834;
      pNotifications: ptr ma_resource_manager_pipeline_notifications_570426721;
      pDataStream: ptr ma_resource_manager_data_stream_570426703): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_stream_init".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_init" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_init_w):
  proc ma_resource_manager_data_stream_init_w*(
      pResourceManager: ptr ma_resource_manager_570426691;
      pFilePath: ptr wchar_t_570426309; flags: ma_uint32_570425834;
      pNotifications: ptr ma_resource_manager_pipeline_notifications_570426721;
      pDataStream: ptr ma_resource_manager_data_stream_570426703): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_stream_init_w".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_init_w" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_uninit):
  proc ma_resource_manager_data_stream_uninit*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_stream_uninit".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_uninit" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_read_pcm_frames):
  proc ma_resource_manager_data_stream_read_pcm_frames*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703;
      pFramesOut: pointer; frameCount: ma_uint64_570425838;
      pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_stream_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_seek_to_pcm_frame):
  proc ma_resource_manager_data_stream_seek_to_pcm_frame*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703;
      frameIndex: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_stream_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_get_data_format):
  proc ma_resource_manager_data_stream_get_data_format*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703;
      pFormat: ptr ma_format_570425898; pChannels: ptr ma_uint32_570425834;
      pSampleRate: ptr ma_uint32_570425834; pChannelMap: ptr ma_channel_570425874;
      channelMapCap: uint): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_stream_get_data_format".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_get_data_format" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_get_cursor_in_pcm_frames):
  proc ma_resource_manager_data_stream_get_cursor_in_pcm_frames*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703;
      pCursor: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_stream_get_cursor_in_pcm_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_resource_manager_data_stream_get_cursor_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_get_length_in_pcm_frames):
  proc ma_resource_manager_data_stream_get_length_in_pcm_frames*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703;
      pLength: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_stream_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_resource_manager_data_stream_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_result):
  proc ma_resource_manager_data_stream_result*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_stream_result".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_result" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_set_looping):
  proc ma_resource_manager_data_stream_set_looping*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703;
      isLooping: ma_bool32_570425844): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_stream_set_looping".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_set_looping" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_is_looping):
  proc ma_resource_manager_data_stream_is_looping*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703): ma_bool32_570425844 {.
      cdecl, importc: "ma_resource_manager_data_stream_is_looping".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_stream_is_looping" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_stream_get_available_frames):
  proc ma_resource_manager_data_stream_get_available_frames*(
      pDataStream: ptr ma_resource_manager_data_stream_570426703;
      pAvailableFrames: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_stream_get_available_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_resource_manager_data_stream_get_available_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_init_ex):
  proc ma_resource_manager_data_source_init_ex*(
      pResourceManager: ptr ma_resource_manager_570426691;
      pConfig: ptr ma_resource_manager_data_source_config_570426729;
      pDataSource: ptr ma_resource_manager_data_source_570426707): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_source_init_ex".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_init_ex" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_init):
  proc ma_resource_manager_data_source_init*(
      pResourceManager: ptr ma_resource_manager_570426691; pName: cstring;
      flags: ma_uint32_570425834;
      pNotifications: ptr ma_resource_manager_pipeline_notifications_570426721;
      pDataSource: ptr ma_resource_manager_data_source_570426707): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_source_init".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_init" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_init_w):
  proc ma_resource_manager_data_source_init_w*(
      pResourceManager: ptr ma_resource_manager_570426691; pName: ptr wchar_t_570426309;
      flags: ma_uint32_570425834;
      pNotifications: ptr ma_resource_manager_pipeline_notifications_570426721;
      pDataSource: ptr ma_resource_manager_data_source_570426707): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_source_init_w".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_init_w" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_init_copy):
  proc ma_resource_manager_data_source_init_copy*(
      pResourceManager: ptr ma_resource_manager_570426691;
      pExistingDataSource: ptr ma_resource_manager_data_source_570426707;
      pDataSource: ptr ma_resource_manager_data_source_570426707): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_source_init_copy".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_init_copy" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_uninit):
  proc ma_resource_manager_data_source_uninit*(
      pDataSource: ptr ma_resource_manager_data_source_570426707): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_source_uninit".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_uninit" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_read_pcm_frames):
  proc ma_resource_manager_data_source_read_pcm_frames*(
      pDataSource: ptr ma_resource_manager_data_source_570426707;
      pFramesOut: pointer; frameCount: ma_uint64_570425838;
      pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_source_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_seek_to_pcm_frame):
  proc ma_resource_manager_data_source_seek_to_pcm_frame*(
      pDataSource: ptr ma_resource_manager_data_source_570426707;
      frameIndex: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_source_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_get_data_format):
  proc ma_resource_manager_data_source_get_data_format*(
      pDataSource: ptr ma_resource_manager_data_source_570426707;
      pFormat: ptr ma_format_570425898; pChannels: ptr ma_uint32_570425834;
      pSampleRate: ptr ma_uint32_570425834; pChannelMap: ptr ma_channel_570425874;
      channelMapCap: uint): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_source_get_data_format".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_get_data_format" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_get_cursor_in_pcm_frames):
  proc ma_resource_manager_data_source_get_cursor_in_pcm_frames*(
      pDataSource: ptr ma_resource_manager_data_source_570426707;
      pCursor: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_source_get_cursor_in_pcm_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_resource_manager_data_source_get_cursor_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_get_length_in_pcm_frames):
  proc ma_resource_manager_data_source_get_length_in_pcm_frames*(
      pDataSource: ptr ma_resource_manager_data_source_570426707;
      pLength: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_source_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_resource_manager_data_source_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_result):
  proc ma_resource_manager_data_source_result*(
      pDataSource: ptr ma_resource_manager_data_source_570426707): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_data_source_result".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_result" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_set_looping):
  proc ma_resource_manager_data_source_set_looping*(
      pDataSource: ptr ma_resource_manager_data_source_570426707;
      isLooping: ma_bool32_570425844): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_source_set_looping".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_set_looping" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_is_looping):
  proc ma_resource_manager_data_source_is_looping*(
      pDataSource: ptr ma_resource_manager_data_source_570426707): ma_bool32_570425844 {.
      cdecl, importc: "ma_resource_manager_data_source_is_looping".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_data_source_is_looping" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_data_source_get_available_frames):
  proc ma_resource_manager_data_source_get_available_frames*(
      pDataSource: ptr ma_resource_manager_data_source_570426707;
      pAvailableFrames: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_resource_manager_data_source_get_available_frames".}
else:
  static :
    hint("Declaration of " &
        "ma_resource_manager_data_source_get_available_frames" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_post_job):
  proc ma_resource_manager_post_job*(pResourceManager: ptr ma_resource_manager_570426691;
                                     pJob: ptr ma_job_570426299): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_post_job".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_post_job" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_post_job_quit):
  proc ma_resource_manager_post_job_quit*(
      pResourceManager: ptr ma_resource_manager_570426691): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_post_job_quit".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_post_job_quit" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_next_job):
  proc ma_resource_manager_next_job*(pResourceManager: ptr ma_resource_manager_570426691;
                                     pJob: ptr ma_job_570426299): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_next_job".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_next_job" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_process_job):
  proc ma_resource_manager_process_job*(pResourceManager: ptr ma_resource_manager_570426691;
                                        pJob: ptr ma_job_570426299): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_process_job".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_process_job" &
        " already exists, not redeclaring")
when not declared(ma_resource_manager_process_next_job):
  proc ma_resource_manager_process_next_job*(
      pResourceManager: ptr ma_resource_manager_570426691): ma_result_570425882 {.
      cdecl, importc: "ma_resource_manager_process_next_job".}
else:
  static :
    hint("Declaration of " & "ma_resource_manager_process_next_job" &
        " already exists, not redeclaring")
when not declared(ma_node_config_init):
  proc ma_node_config_init*(): ma_node_config_570426767 {.cdecl,
      importc: "ma_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_node_get_heap_size):
  proc ma_node_get_heap_size*(pNodeGraph: ptr ma_node_graph_570426747;
                              pConfig: ptr ma_node_config_570426767;
                              pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_node_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_node_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_node_init_preallocated):
  proc ma_node_init_preallocated*(pNodeGraph: ptr ma_node_graph_570426747;
                                  pConfig: ptr ma_node_config_570426767;
                                  pHeap: pointer; pNode: pointer): ma_result_570425882 {.
      cdecl, importc: "ma_node_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_node_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_node_init):
  proc ma_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                     pConfig: ptr ma_node_config_570426767;
                     pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                     pNode: pointer): ma_result_570425882 {.cdecl,
      importc: "ma_node_init".}
else:
  static :
    hint("Declaration of " & "ma_node_init" & " already exists, not redeclaring")
when not declared(ma_node_uninit):
  proc ma_node_uninit*(pNode: pointer;
                       pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_node_get_node_graph):
  proc ma_node_get_node_graph*(pNode: pointer): ptr ma_node_graph_570426747 {.
      cdecl, importc: "ma_node_get_node_graph".}
else:
  static :
    hint("Declaration of " & "ma_node_get_node_graph" &
        " already exists, not redeclaring")
when not declared(ma_node_get_input_bus_count):
  proc ma_node_get_input_bus_count*(pNode: pointer): ma_uint32_570425834 {.
      cdecl, importc: "ma_node_get_input_bus_count".}
else:
  static :
    hint("Declaration of " & "ma_node_get_input_bus_count" &
        " already exists, not redeclaring")
when not declared(ma_node_get_output_bus_count):
  proc ma_node_get_output_bus_count*(pNode: pointer): ma_uint32_570425834 {.
      cdecl, importc: "ma_node_get_output_bus_count".}
else:
  static :
    hint("Declaration of " & "ma_node_get_output_bus_count" &
        " already exists, not redeclaring")
when not declared(ma_node_get_input_channels):
  proc ma_node_get_input_channels*(pNode: pointer; inputBusIndex: ma_uint32_570425834): ma_uint32_570425834 {.
      cdecl, importc: "ma_node_get_input_channels".}
else:
  static :
    hint("Declaration of " & "ma_node_get_input_channels" &
        " already exists, not redeclaring")
when not declared(ma_node_get_output_channels):
  proc ma_node_get_output_channels*(pNode: pointer; outputBusIndex: ma_uint32_570425834): ma_uint32_570425834 {.
      cdecl, importc: "ma_node_get_output_channels".}
else:
  static :
    hint("Declaration of " & "ma_node_get_output_channels" &
        " already exists, not redeclaring")
when not declared(ma_node_attach_output_bus):
  proc ma_node_attach_output_bus*(pNode: pointer; outputBusIndex: ma_uint32_570425834;
                                  pOtherNode: pointer;
                                  otherNodeInputBusIndex: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_node_attach_output_bus".}
else:
  static :
    hint("Declaration of " & "ma_node_attach_output_bus" &
        " already exists, not redeclaring")
when not declared(ma_node_detach_output_bus):
  proc ma_node_detach_output_bus*(pNode: pointer; outputBusIndex: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_node_detach_output_bus".}
else:
  static :
    hint("Declaration of " & "ma_node_detach_output_bus" &
        " already exists, not redeclaring")
when not declared(ma_node_detach_all_output_buses):
  proc ma_node_detach_all_output_buses*(pNode: pointer): ma_result_570425882 {.
      cdecl, importc: "ma_node_detach_all_output_buses".}
else:
  static :
    hint("Declaration of " & "ma_node_detach_all_output_buses" &
        " already exists, not redeclaring")
when not declared(ma_node_set_output_bus_volume):
  proc ma_node_set_output_bus_volume*(pNode: pointer; outputBusIndex: ma_uint32_570425834;
                                      volume: float32): ma_result_570425882 {.
      cdecl, importc: "ma_node_set_output_bus_volume".}
else:
  static :
    hint("Declaration of " & "ma_node_set_output_bus_volume" &
        " already exists, not redeclaring")
when not declared(ma_node_get_output_bus_volume):
  proc ma_node_get_output_bus_volume*(pNode: pointer; outputBusIndex: ma_uint32_570425834): float32 {.
      cdecl, importc: "ma_node_get_output_bus_volume".}
else:
  static :
    hint("Declaration of " & "ma_node_get_output_bus_volume" &
        " already exists, not redeclaring")
when not declared(ma_node_set_state):
  proc ma_node_set_state*(pNode: pointer; state: ma_node_state_570426759): ma_result_570425882 {.
      cdecl, importc: "ma_node_set_state".}
else:
  static :
    hint("Declaration of " & "ma_node_set_state" &
        " already exists, not redeclaring")
when not declared(ma_node_get_state):
  proc ma_node_get_state*(pNode: pointer): ma_node_state_570426759 {.cdecl,
      importc: "ma_node_get_state".}
else:
  static :
    hint("Declaration of " & "ma_node_get_state" &
        " already exists, not redeclaring")
when not declared(ma_node_set_state_time):
  proc ma_node_set_state_time*(pNode: pointer; state: ma_node_state_570426759;
                               globalTime: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_node_set_state_time".}
else:
  static :
    hint("Declaration of " & "ma_node_set_state_time" &
        " already exists, not redeclaring")
when not declared(ma_node_get_state_time):
  proc ma_node_get_state_time*(pNode: pointer; state: ma_node_state_570426759): ma_uint64_570425838 {.
      cdecl, importc: "ma_node_get_state_time".}
else:
  static :
    hint("Declaration of " & "ma_node_get_state_time" &
        " already exists, not redeclaring")
when not declared(ma_node_get_state_by_time):
  proc ma_node_get_state_by_time*(pNode: pointer; globalTime: ma_uint64_570425838): ma_node_state_570426759 {.
      cdecl, importc: "ma_node_get_state_by_time".}
else:
  static :
    hint("Declaration of " & "ma_node_get_state_by_time" &
        " already exists, not redeclaring")
when not declared(ma_node_get_state_by_time_range):
  proc ma_node_get_state_by_time_range*(pNode: pointer;
                                        globalTimeBeg: ma_uint64_570425838;
                                        globalTimeEnd: ma_uint64_570425838): ma_node_state_570426759 {.
      cdecl, importc: "ma_node_get_state_by_time_range".}
else:
  static :
    hint("Declaration of " & "ma_node_get_state_by_time_range" &
        " already exists, not redeclaring")
when not declared(ma_node_get_time):
  proc ma_node_get_time*(pNode: pointer): ma_uint64_570425838 {.cdecl,
      importc: "ma_node_get_time".}
else:
  static :
    hint("Declaration of " & "ma_node_get_time" &
        " already exists, not redeclaring")
when not declared(ma_node_set_time):
  proc ma_node_set_time*(pNode: pointer; localTime: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_node_set_time".}
else:
  static :
    hint("Declaration of " & "ma_node_set_time" &
        " already exists, not redeclaring")
when not declared(ma_node_graph_config_init):
  proc ma_node_graph_config_init*(channels: ma_uint32_570425834): ma_node_graph_config_570426783 {.
      cdecl, importc: "ma_node_graph_config_init".}
else:
  static :
    hint("Declaration of " & "ma_node_graph_config_init" &
        " already exists, not redeclaring")
when not declared(ma_node_graph_init):
  proc ma_node_graph_init*(pConfig: ptr ma_node_graph_config_570426783;
                           pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                           pNodeGraph: ptr ma_node_graph_570426747): ma_result_570425882 {.
      cdecl, importc: "ma_node_graph_init".}
else:
  static :
    hint("Declaration of " & "ma_node_graph_init" &
        " already exists, not redeclaring")
when not declared(ma_node_graph_uninit):
  proc ma_node_graph_uninit*(pNodeGraph: ptr ma_node_graph_570426747;
                             pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_node_graph_uninit".}
else:
  static :
    hint("Declaration of " & "ma_node_graph_uninit" &
        " already exists, not redeclaring")
when not declared(ma_node_graph_get_endpoint):
  proc ma_node_graph_get_endpoint*(pNodeGraph: ptr ma_node_graph_570426747): pointer {.
      cdecl, importc: "ma_node_graph_get_endpoint".}
else:
  static :
    hint("Declaration of " & "ma_node_graph_get_endpoint" &
        " already exists, not redeclaring")
when not declared(ma_node_graph_read_pcm_frames):
  proc ma_node_graph_read_pcm_frames*(pNodeGraph: ptr ma_node_graph_570426747;
                                      pFramesOut: pointer;
                                      frameCount: ma_uint64_570425838;
                                      pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_node_graph_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_node_graph_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_node_graph_get_channels):
  proc ma_node_graph_get_channels*(pNodeGraph: ptr ma_node_graph_570426747): ma_uint32_570425834 {.
      cdecl, importc: "ma_node_graph_get_channels".}
else:
  static :
    hint("Declaration of " & "ma_node_graph_get_channels" &
        " already exists, not redeclaring")
when not declared(ma_node_graph_get_time):
  proc ma_node_graph_get_time*(pNodeGraph: ptr ma_node_graph_570426747): ma_uint64_570425838 {.
      cdecl, importc: "ma_node_graph_get_time".}
else:
  static :
    hint("Declaration of " & "ma_node_graph_get_time" &
        " already exists, not redeclaring")
when not declared(ma_node_graph_set_time):
  proc ma_node_graph_set_time*(pNodeGraph: ptr ma_node_graph_570426747;
                               globalTime: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_node_graph_set_time".}
else:
  static :
    hint("Declaration of " & "ma_node_graph_set_time" &
        " already exists, not redeclaring")
when not declared(ma_data_source_node_config_init):
  proc ma_data_source_node_config_init*(pDataSource: pointer): ma_data_source_node_config_570426787 {.
      cdecl, importc: "ma_data_source_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_data_source_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_data_source_node_init):
  proc ma_data_source_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                                 pConfig: ptr ma_data_source_node_config_570426787;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                                 pDataSourceNode: ptr ma_data_source_node_570426791): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_node_init".}
else:
  static :
    hint("Declaration of " & "ma_data_source_node_init" &
        " already exists, not redeclaring")
when not declared(ma_data_source_node_uninit):
  proc ma_data_source_node_uninit*(pDataSourceNode: ptr ma_data_source_node_570426791;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_data_source_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_data_source_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_data_source_node_set_looping):
  proc ma_data_source_node_set_looping*(pDataSourceNode: ptr ma_data_source_node_570426791;
                                        isLooping: ma_bool32_570425844): ma_result_570425882 {.
      cdecl, importc: "ma_data_source_node_set_looping".}
else:
  static :
    hint("Declaration of " & "ma_data_source_node_set_looping" &
        " already exists, not redeclaring")
when not declared(ma_data_source_node_is_looping):
  proc ma_data_source_node_is_looping*(pDataSourceNode: ptr ma_data_source_node_570426791): ma_bool32_570425844 {.
      cdecl, importc: "ma_data_source_node_is_looping".}
else:
  static :
    hint("Declaration of " & "ma_data_source_node_is_looping" &
        " already exists, not redeclaring")
when not declared(ma_splitter_node_config_init):
  proc ma_splitter_node_config_init*(channels: ma_uint32_570425834): ma_splitter_node_config_570426795 {.
      cdecl, importc: "ma_splitter_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_splitter_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_splitter_node_init):
  proc ma_splitter_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                              pConfig: ptr ma_splitter_node_config_570426795;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                              pSplitterNode: ptr ma_splitter_node_570426799): ma_result_570425882 {.
      cdecl, importc: "ma_splitter_node_init".}
else:
  static :
    hint("Declaration of " & "ma_splitter_node_init" &
        " already exists, not redeclaring")
when not declared(ma_splitter_node_uninit):
  proc ma_splitter_node_uninit*(pSplitterNode: ptr ma_splitter_node_570426799;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_splitter_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_splitter_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_biquad_node_config_init):
  proc ma_biquad_node_config_init*(channels: ma_uint32_570425834; b0: float32;
                                   b1: float32; b2: float32; a0: float32;
                                   a1: float32; a2: float32): ma_biquad_node_config_570426803 {.
      cdecl, importc: "ma_biquad_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_biquad_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_biquad_node_init):
  proc ma_biquad_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                            pConfig: ptr ma_biquad_node_config_570426803;
                            pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                            pNode: ptr ma_biquad_node_570426807): ma_result_570425882 {.
      cdecl, importc: "ma_biquad_node_init".}
else:
  static :
    hint("Declaration of " & "ma_biquad_node_init" &
        " already exists, not redeclaring")
when not declared(ma_biquad_node_reinit):
  proc ma_biquad_node_reinit*(pConfig: ptr ma_biquad_config_570425981;
                              pNode: ptr ma_biquad_node_570426807): ma_result_570425882 {.
      cdecl, importc: "ma_biquad_node_reinit".}
else:
  static :
    hint("Declaration of " & "ma_biquad_node_reinit" &
        " already exists, not redeclaring")
when not declared(ma_biquad_node_uninit):
  proc ma_biquad_node_uninit*(pNode: ptr ma_biquad_node_570426807;
                              pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_biquad_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_biquad_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_lpf_node_config_init):
  proc ma_lpf_node_config_init*(channels: ma_uint32_570425834;
                                sampleRate: ma_uint32_570425834;
                                cutoffFrequency: float64; order: ma_uint32_570425834): ma_lpf_node_config_570426811 {.
      cdecl, importc: "ma_lpf_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_lpf_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_lpf_node_init):
  proc ma_lpf_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                         pConfig: ptr ma_lpf_node_config_570426811;
                         pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                         pNode: ptr ma_lpf_node_570426815): ma_result_570425882 {.
      cdecl, importc: "ma_lpf_node_init".}
else:
  static :
    hint("Declaration of " & "ma_lpf_node_init" &
        " already exists, not redeclaring")
when not declared(ma_lpf_node_reinit):
  proc ma_lpf_node_reinit*(pConfig: ptr ma_lpf_config_570426003;
                           pNode: ptr ma_lpf_node_570426815): ma_result_570425882 {.
      cdecl, importc: "ma_lpf_node_reinit".}
else:
  static :
    hint("Declaration of " & "ma_lpf_node_reinit" &
        " already exists, not redeclaring")
when not declared(ma_lpf_node_uninit):
  proc ma_lpf_node_uninit*(pNode: ptr ma_lpf_node_570426815;
                           pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_lpf_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_lpf_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_hpf_node_config_init):
  proc ma_hpf_node_config_init*(channels: ma_uint32_570425834;
                                sampleRate: ma_uint32_570425834;
                                cutoffFrequency: float64; order: ma_uint32_570425834): ma_hpf_node_config_570426819 {.
      cdecl, importc: "ma_hpf_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_hpf_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_hpf_node_init):
  proc ma_hpf_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                         pConfig: ptr ma_hpf_node_config_570426819;
                         pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                         pNode: ptr ma_hpf_node_570426823): ma_result_570425882 {.
      cdecl, importc: "ma_hpf_node_init".}
else:
  static :
    hint("Declaration of " & "ma_hpf_node_init" &
        " already exists, not redeclaring")
when not declared(ma_hpf_node_reinit):
  proc ma_hpf_node_reinit*(pConfig: ptr ma_hpf_config_570426025;
                           pNode: ptr ma_hpf_node_570426823): ma_result_570425882 {.
      cdecl, importc: "ma_hpf_node_reinit".}
else:
  static :
    hint("Declaration of " & "ma_hpf_node_reinit" &
        " already exists, not redeclaring")
when not declared(ma_hpf_node_uninit):
  proc ma_hpf_node_uninit*(pNode: ptr ma_hpf_node_570426823;
                           pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_hpf_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_hpf_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_bpf_node_config_init):
  proc ma_bpf_node_config_init*(channels: ma_uint32_570425834;
                                sampleRate: ma_uint32_570425834;
                                cutoffFrequency: float64; order: ma_uint32_570425834): ma_bpf_node_config_570426827 {.
      cdecl, importc: "ma_bpf_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_bpf_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_bpf_node_init):
  proc ma_bpf_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                         pConfig: ptr ma_bpf_node_config_570426827;
                         pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                         pNode: ptr ma_bpf_node_570426831): ma_result_570425882 {.
      cdecl, importc: "ma_bpf_node_init".}
else:
  static :
    hint("Declaration of " & "ma_bpf_node_init" &
        " already exists, not redeclaring")
when not declared(ma_bpf_node_reinit):
  proc ma_bpf_node_reinit*(pConfig: ptr ma_bpf_config_570426041;
                           pNode: ptr ma_bpf_node_570426831): ma_result_570425882 {.
      cdecl, importc: "ma_bpf_node_reinit".}
else:
  static :
    hint("Declaration of " & "ma_bpf_node_reinit" &
        " already exists, not redeclaring")
when not declared(ma_bpf_node_uninit):
  proc ma_bpf_node_uninit*(pNode: ptr ma_bpf_node_570426831;
                           pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_bpf_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_bpf_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_notch_node_config_init):
  proc ma_notch_node_config_init*(channels: ma_uint32_570425834;
                                  sampleRate: ma_uint32_570425834; q: float64;
                                  frequency: float64): ma_notch_node_config_570426835 {.
      cdecl, importc: "ma_notch_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_notch_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_notch_node_init):
  proc ma_notch_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                           pConfig: ptr ma_notch_node_config_570426835;
                           pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                           pNode: ptr ma_notch_node_570426839): ma_result_570425882 {.
      cdecl, importc: "ma_notch_node_init".}
else:
  static :
    hint("Declaration of " & "ma_notch_node_init" &
        " already exists, not redeclaring")
when not declared(ma_notch_node_reinit):
  proc ma_notch_node_reinit*(pConfig: ptr ma_notch_config_570426051;
                             pNode: ptr ma_notch_node_570426839): ma_result_570425882 {.
      cdecl, importc: "ma_notch_node_reinit".}
else:
  static :
    hint("Declaration of " & "ma_notch_node_reinit" &
        " already exists, not redeclaring")
when not declared(ma_notch_node_uninit):
  proc ma_notch_node_uninit*(pNode: ptr ma_notch_node_570426839;
                             pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_notch_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_notch_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_peak_node_config_init):
  proc ma_peak_node_config_init*(channels: ma_uint32_570425834;
                                 sampleRate: ma_uint32_570425834;
                                 gainDB: float64; q: float64; frequency: float64): ma_peak_node_config_570426843 {.
      cdecl, importc: "ma_peak_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_peak_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_peak_node_init):
  proc ma_peak_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                          pConfig: ptr ma_peak_node_config_570426843;
                          pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                          pNode: ptr ma_peak_node_570426847): ma_result_570425882 {.
      cdecl, importc: "ma_peak_node_init".}
else:
  static :
    hint("Declaration of " & "ma_peak_node_init" &
        " already exists, not redeclaring")
when not declared(ma_peak_node_reinit):
  proc ma_peak_node_reinit*(pConfig: ptr ma_peak_config_570426061;
                            pNode: ptr ma_peak_node_570426847): ma_result_570425882 {.
      cdecl, importc: "ma_peak_node_reinit".}
else:
  static :
    hint("Declaration of " & "ma_peak_node_reinit" &
        " already exists, not redeclaring")
when not declared(ma_peak_node_uninit):
  proc ma_peak_node_uninit*(pNode: ptr ma_peak_node_570426847;
                            pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_peak_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_peak_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_loshelf_node_config_init):
  proc ma_loshelf_node_config_init*(channels: ma_uint32_570425834;
                                    sampleRate: ma_uint32_570425834;
                                    gainDB: float64; q: float64;
                                    frequency: float64): ma_loshelf_node_config_570426851 {.
      cdecl, importc: "ma_loshelf_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_loshelf_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_loshelf_node_init):
  proc ma_loshelf_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                             pConfig: ptr ma_loshelf_node_config_570426851;
                             pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                             pNode: ptr ma_loshelf_node_570426855): ma_result_570425882 {.
      cdecl, importc: "ma_loshelf_node_init".}
else:
  static :
    hint("Declaration of " & "ma_loshelf_node_init" &
        " already exists, not redeclaring")
when not declared(ma_loshelf_node_reinit):
  proc ma_loshelf_node_reinit*(pConfig: ptr ma_loshelf_config_570426071;
                               pNode: ptr ma_loshelf_node_570426855): ma_result_570425882 {.
      cdecl, importc: "ma_loshelf_node_reinit".}
else:
  static :
    hint("Declaration of " & "ma_loshelf_node_reinit" &
        " already exists, not redeclaring")
when not declared(ma_loshelf_node_uninit):
  proc ma_loshelf_node_uninit*(pNode: ptr ma_loshelf_node_570426855;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_loshelf_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_loshelf_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_hishelf_node_config_init):
  proc ma_hishelf_node_config_init*(channels: ma_uint32_570425834;
                                    sampleRate: ma_uint32_570425834;
                                    gainDB: float64; q: float64;
                                    frequency: float64): ma_hishelf_node_config_570426859 {.
      cdecl, importc: "ma_hishelf_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_hishelf_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_hishelf_node_init):
  proc ma_hishelf_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                             pConfig: ptr ma_hishelf_node_config_570426859;
                             pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                             pNode: ptr ma_hishelf_node_570426863): ma_result_570425882 {.
      cdecl, importc: "ma_hishelf_node_init".}
else:
  static :
    hint("Declaration of " & "ma_hishelf_node_init" &
        " already exists, not redeclaring")
when not declared(ma_hishelf_node_reinit):
  proc ma_hishelf_node_reinit*(pConfig: ptr ma_hishelf_config_570426081;
                               pNode: ptr ma_hishelf_node_570426863): ma_result_570425882 {.
      cdecl, importc: "ma_hishelf_node_reinit".}
else:
  static :
    hint("Declaration of " & "ma_hishelf_node_reinit" &
        " already exists, not redeclaring")
when not declared(ma_hishelf_node_uninit):
  proc ma_hishelf_node_uninit*(pNode: ptr ma_hishelf_node_570426863;
      pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_hishelf_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_hishelf_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_delay_node_config_init):
  proc ma_delay_node_config_init*(channels: ma_uint32_570425834;
                                  sampleRate: ma_uint32_570425834;
                                  delayInFrames: ma_uint32_570425834;
                                  decay: float32): ma_delay_node_config_570426867 {.
      cdecl, importc: "ma_delay_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_delay_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_delay_node_init):
  proc ma_delay_node_init*(pNodeGraph: ptr ma_node_graph_570426747;
                           pConfig: ptr ma_delay_node_config_570426867;
                           pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                           pDelayNode: ptr ma_delay_node_570426871): ma_result_570425882 {.
      cdecl, importc: "ma_delay_node_init".}
else:
  static :
    hint("Declaration of " & "ma_delay_node_init" &
        " already exists, not redeclaring")
when not declared(ma_delay_node_uninit):
  proc ma_delay_node_uninit*(pDelayNode: ptr ma_delay_node_570426871;
                             pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_delay_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_delay_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_delay_node_set_decay):
  proc ma_delay_node_set_decay*(pDelayNode: ptr ma_delay_node_570426871;
                                value: float32): void {.cdecl,
      importc: "ma_delay_node_set_decay".}
else:
  static :
    hint("Declaration of " & "ma_delay_node_set_decay" &
        " already exists, not redeclaring")
when not declared(ma_delay_node_get_decay):
  proc ma_delay_node_get_decay*(pDelayNode: ptr ma_delay_node_570426871): float32 {.
      cdecl, importc: "ma_delay_node_get_decay".}
else:
  static :
    hint("Declaration of " & "ma_delay_node_get_decay" &
        " already exists, not redeclaring")
when not declared(ma_engine_node_config_init):
  proc ma_engine_node_config_init*(pEngine: ptr ma_engine_570426873;
                                   type_arg: ma_engine_node_type_570426887;
                                   flags: ma_uint32_570425834): ma_engine_node_config_570426891 {.
      cdecl, importc: "ma_engine_node_config_init".}
else:
  static :
    hint("Declaration of " & "ma_engine_node_config_init" &
        " already exists, not redeclaring")
when not declared(ma_engine_node_get_heap_size):
  proc ma_engine_node_get_heap_size*(pConfig: ptr ma_engine_node_config_570426891;
                                     pHeapSizeInBytes: ptr uint): ma_result_570425882 {.
      cdecl, importc: "ma_engine_node_get_heap_size".}
else:
  static :
    hint("Declaration of " & "ma_engine_node_get_heap_size" &
        " already exists, not redeclaring")
when not declared(ma_engine_node_init_preallocated):
  proc ma_engine_node_init_preallocated*(pConfig: ptr ma_engine_node_config_570426891;
      pHeap: pointer; pEngineNode: ptr ma_engine_node_570426895): ma_result_570425882 {.
      cdecl, importc: "ma_engine_node_init_preallocated".}
else:
  static :
    hint("Declaration of " & "ma_engine_node_init_preallocated" &
        " already exists, not redeclaring")
when not declared(ma_engine_node_init):
  proc ma_engine_node_init*(pConfig: ptr ma_engine_node_config_570426891;
                            pAllocationCallbacks: ptr ma_allocation_callbacks_570425921;
                            pEngineNode: ptr ma_engine_node_570426895): ma_result_570425882 {.
      cdecl, importc: "ma_engine_node_init".}
else:
  static :
    hint("Declaration of " & "ma_engine_node_init" &
        " already exists, not redeclaring")
when not declared(ma_engine_node_uninit):
  proc ma_engine_node_uninit*(pEngineNode: ptr ma_engine_node_570426895;
                              pAllocationCallbacks: ptr ma_allocation_callbacks_570425921): void {.
      cdecl, importc: "ma_engine_node_uninit".}
else:
  static :
    hint("Declaration of " & "ma_engine_node_uninit" &
        " already exists, not redeclaring")
when not declared(ma_sound_notifications_init):
  proc ma_sound_notifications_init*(): ma_sound_notifications_570426899 {.cdecl,
      importc: "ma_sound_notifications_init".}
else:
  static :
    hint("Declaration of " & "ma_sound_notifications_init" &
        " already exists, not redeclaring")
when not declared(ma_sound_config_init):
  proc ma_sound_config_init*(pEngine: ptr ma_engine_570426873): ma_sound_config_570426903 {.
      cdecl, importc: "ma_sound_config_init".}
else:
  static :
    hint("Declaration of " & "ma_sound_config_init" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_config_init):
  proc ma_sound_group_config_init*(pEngine: ptr ma_engine_570426873): ma_sound_group_config_570426909 {.
      cdecl, importc: "ma_sound_group_config_init".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_config_init" &
        " already exists, not redeclaring")
when not declared(ma_engine_config_init):
  proc ma_engine_config_init*(): ma_engine_config_570426917 {.cdecl,
      importc: "ma_engine_config_init".}
else:
  static :
    hint("Declaration of " & "ma_engine_config_init" &
        " already exists, not redeclaring")
when not declared(ma_engine_init):
  proc ma_engine_init*(pConfig: ptr ma_engine_config_570426917;
                       pEngine: ptr ma_engine_570426873): ma_result_570425882 {.
      cdecl, importc: "ma_engine_init".}
else:
  static :
    hint("Declaration of " & "ma_engine_init" &
        " already exists, not redeclaring")
when not declared(ma_engine_uninit):
  proc ma_engine_uninit*(pEngine: ptr ma_engine_570426873): void {.cdecl,
      importc: "ma_engine_uninit".}
else:
  static :
    hint("Declaration of " & "ma_engine_uninit" &
        " already exists, not redeclaring")
when not declared(ma_engine_read_pcm_frames):
  proc ma_engine_read_pcm_frames*(pEngine: ptr ma_engine_570426873;
                                  pFramesOut: pointer; frameCount: ma_uint64_570425838;
                                  pFramesRead: ptr ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_engine_read_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_engine_read_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_node_graph):
  proc ma_engine_get_node_graph*(pEngine: ptr ma_engine_570426873): ptr ma_node_graph_570426747 {.
      cdecl, importc: "ma_engine_get_node_graph".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_node_graph" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_resource_manager):
  proc ma_engine_get_resource_manager*(pEngine: ptr ma_engine_570426873): ptr ma_resource_manager_570426691 {.
      cdecl, importc: "ma_engine_get_resource_manager".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_resource_manager" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_device):
  proc ma_engine_get_device*(pEngine: ptr ma_engine_570426873): ptr ma_device_570426331 {.
      cdecl, importc: "ma_engine_get_device".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_device" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_log):
  proc ma_engine_get_log*(pEngine: ptr ma_engine_570426873): ptr ma_log_570425973 {.
      cdecl, importc: "ma_engine_get_log".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_log" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_endpoint):
  proc ma_engine_get_endpoint*(pEngine: ptr ma_engine_570426873): pointer {.
      cdecl, importc: "ma_engine_get_endpoint".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_endpoint" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_time_in_pcm_frames):
  proc ma_engine_get_time_in_pcm_frames*(pEngine: ptr ma_engine_570426873): ma_uint64_570425838 {.
      cdecl, importc: "ma_engine_get_time_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_time_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_time_in_milliseconds):
  proc ma_engine_get_time_in_milliseconds*(pEngine: ptr ma_engine_570426873): ma_uint64_570425838 {.
      cdecl, importc: "ma_engine_get_time_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_time_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_engine_set_time_in_pcm_frames):
  proc ma_engine_set_time_in_pcm_frames*(pEngine: ptr ma_engine_570426873;
      globalTime: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_engine_set_time_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_engine_set_time_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_engine_set_time_in_milliseconds):
  proc ma_engine_set_time_in_milliseconds*(pEngine: ptr ma_engine_570426873;
      globalTime: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_engine_set_time_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_engine_set_time_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_channels):
  proc ma_engine_get_channels*(pEngine: ptr ma_engine_570426873): ma_uint32_570425834 {.
      cdecl, importc: "ma_engine_get_channels".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_channels" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_sample_rate):
  proc ma_engine_get_sample_rate*(pEngine: ptr ma_engine_570426873): ma_uint32_570425834 {.
      cdecl, importc: "ma_engine_get_sample_rate".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_sample_rate" &
        " already exists, not redeclaring")
when not declared(ma_engine_start):
  proc ma_engine_start*(pEngine: ptr ma_engine_570426873): ma_result_570425882 {.
      cdecl, importc: "ma_engine_start".}
else:
  static :
    hint("Declaration of " & "ma_engine_start" &
        " already exists, not redeclaring")
when not declared(ma_engine_stop):
  proc ma_engine_stop*(pEngine: ptr ma_engine_570426873): ma_result_570425882 {.
      cdecl, importc: "ma_engine_stop".}
else:
  static :
    hint("Declaration of " & "ma_engine_stop" &
        " already exists, not redeclaring")
when not declared(ma_engine_set_volume):
  proc ma_engine_set_volume*(pEngine: ptr ma_engine_570426873; volume: float32): ma_result_570425882 {.
      cdecl, importc: "ma_engine_set_volume".}
else:
  static :
    hint("Declaration of " & "ma_engine_set_volume" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_volume):
  proc ma_engine_get_volume*(pEngine: ptr ma_engine_570426873): float32 {.cdecl,
      importc: "ma_engine_get_volume".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_volume" &
        " already exists, not redeclaring")
when not declared(ma_engine_set_gain_db):
  proc ma_engine_set_gain_db*(pEngine: ptr ma_engine_570426873; gainDB: float32): ma_result_570425882 {.
      cdecl, importc: "ma_engine_set_gain_db".}
else:
  static :
    hint("Declaration of " & "ma_engine_set_gain_db" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_gain_db):
  proc ma_engine_get_gain_db*(pEngine: ptr ma_engine_570426873): float32 {.cdecl,
      importc: "ma_engine_get_gain_db".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_gain_db" &
        " already exists, not redeclaring")
when not declared(ma_engine_get_listener_count):
  proc ma_engine_get_listener_count*(pEngine: ptr ma_engine_570426873): ma_uint32_570425834 {.
      cdecl, importc: "ma_engine_get_listener_count".}
else:
  static :
    hint("Declaration of " & "ma_engine_get_listener_count" &
        " already exists, not redeclaring")
when not declared(ma_engine_find_closest_listener):
  proc ma_engine_find_closest_listener*(pEngine: ptr ma_engine_570426873;
                                        absolutePosX: float32;
                                        absolutePosY: float32;
                                        absolutePosZ: float32): ma_uint32_570425834 {.
      cdecl, importc: "ma_engine_find_closest_listener".}
else:
  static :
    hint("Declaration of " & "ma_engine_find_closest_listener" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_set_position):
  proc ma_engine_listener_set_position*(pEngine: ptr ma_engine_570426873;
                                        listenerIndex: ma_uint32_570425834;
                                        x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_engine_listener_set_position".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_set_position" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_get_position):
  proc ma_engine_listener_get_position*(pEngine: ptr ma_engine_570426873;
                                        listenerIndex: ma_uint32_570425834): ma_vec3f_570426125 {.
      cdecl, importc: "ma_engine_listener_get_position".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_get_position" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_set_direction):
  proc ma_engine_listener_set_direction*(pEngine: ptr ma_engine_570426873;
      listenerIndex: ma_uint32_570425834; x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_engine_listener_set_direction".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_set_direction" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_get_direction):
  proc ma_engine_listener_get_direction*(pEngine: ptr ma_engine_570426873;
      listenerIndex: ma_uint32_570425834): ma_vec3f_570426125 {.cdecl,
      importc: "ma_engine_listener_get_direction".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_get_direction" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_set_velocity):
  proc ma_engine_listener_set_velocity*(pEngine: ptr ma_engine_570426873;
                                        listenerIndex: ma_uint32_570425834;
                                        x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_engine_listener_set_velocity".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_set_velocity" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_get_velocity):
  proc ma_engine_listener_get_velocity*(pEngine: ptr ma_engine_570426873;
                                        listenerIndex: ma_uint32_570425834): ma_vec3f_570426125 {.
      cdecl, importc: "ma_engine_listener_get_velocity".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_get_velocity" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_set_cone):
  proc ma_engine_listener_set_cone*(pEngine: ptr ma_engine_570426873;
                                    listenerIndex: ma_uint32_570425834;
                                    innerAngleInRadians: float32;
                                    outerAngleInRadians: float32;
                                    outerGain: float32): void {.cdecl,
      importc: "ma_engine_listener_set_cone".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_set_cone" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_get_cone):
  proc ma_engine_listener_get_cone*(pEngine: ptr ma_engine_570426873;
                                    listenerIndex: ma_uint32_570425834;
                                    pInnerAngleInRadians: ptr float32;
                                    pOuterAngleInRadians: ptr float32;
                                    pOuterGain: ptr float32): void {.cdecl,
      importc: "ma_engine_listener_get_cone".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_get_cone" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_set_world_up):
  proc ma_engine_listener_set_world_up*(pEngine: ptr ma_engine_570426873;
                                        listenerIndex: ma_uint32_570425834;
                                        x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_engine_listener_set_world_up".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_set_world_up" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_get_world_up):
  proc ma_engine_listener_get_world_up*(pEngine: ptr ma_engine_570426873;
                                        listenerIndex: ma_uint32_570425834): ma_vec3f_570426125 {.
      cdecl, importc: "ma_engine_listener_get_world_up".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_get_world_up" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_set_enabled):
  proc ma_engine_listener_set_enabled*(pEngine: ptr ma_engine_570426873;
                                       listenerIndex: ma_uint32_570425834;
                                       isEnabled: ma_bool32_570425844): void {.
      cdecl, importc: "ma_engine_listener_set_enabled".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_set_enabled" &
        " already exists, not redeclaring")
when not declared(ma_engine_listener_is_enabled):
  proc ma_engine_listener_is_enabled*(pEngine: ptr ma_engine_570426873;
                                      listenerIndex: ma_uint32_570425834): ma_bool32_570425844 {.
      cdecl, importc: "ma_engine_listener_is_enabled".}
else:
  static :
    hint("Declaration of " & "ma_engine_listener_is_enabled" &
        " already exists, not redeclaring")
when not declared(ma_engine_play_sound_ex):
  proc ma_engine_play_sound_ex*(pEngine: ptr ma_engine_570426873;
                                pFilePath: cstring; pNode: pointer;
                                nodeInputBusIndex: ma_uint32_570425834): ma_result_570425882 {.
      cdecl, importc: "ma_engine_play_sound_ex".}
else:
  static :
    hint("Declaration of " & "ma_engine_play_sound_ex" &
        " already exists, not redeclaring")
when not declared(ma_engine_play_sound):
  proc ma_engine_play_sound*(pEngine: ptr ma_engine_570426873;
                             pFilePath: cstring; pGroup: ptr ma_sound_group_570426911): ma_result_570425882 {.
      cdecl, importc: "ma_engine_play_sound".}
else:
  static :
    hint("Declaration of " & "ma_engine_play_sound" &
        " already exists, not redeclaring")
when not declared(ma_sound_init_from_file):
  proc ma_sound_init_from_file*(pEngine: ptr ma_engine_570426873;
                                pFilePath: cstring; flags: ma_uint32_570425834;
                                pGroup: ptr ma_sound_group_570426911;
                                pNotifications: ptr ma_sound_notifications_570426899;
                                pSound: ptr ma_sound_570426877): ma_result_570425882 {.
      cdecl, importc: "ma_sound_init_from_file".}
else:
  static :
    hint("Declaration of " & "ma_sound_init_from_file" &
        " already exists, not redeclaring")
when not declared(ma_sound_init_from_file_w):
  proc ma_sound_init_from_file_w*(pEngine: ptr ma_engine_570426873;
                                  pFilePath: ptr wchar_t_570426309;
                                  flags: ma_uint32_570425834;
                                  pGroup: ptr ma_sound_group_570426911;
                                  pNotifications: ptr ma_sound_notifications_570426899;
                                  pSound: ptr ma_sound_570426877): ma_result_570425882 {.
      cdecl, importc: "ma_sound_init_from_file_w".}
else:
  static :
    hint("Declaration of " & "ma_sound_init_from_file_w" &
        " already exists, not redeclaring")
when not declared(ma_sound_init_copy):
  proc ma_sound_init_copy*(pEngine: ptr ma_engine_570426873;
                           pExistingSound: ptr ma_sound_570426877;
                           flags: ma_uint32_570425834;
                           pGroup: ptr ma_sound_group_570426911;
                           pNotifications: ptr ma_sound_notifications_570426899;
                           pSound: ptr ma_sound_570426877): ma_result_570425882 {.
      cdecl, importc: "ma_sound_init_copy".}
else:
  static :
    hint("Declaration of " & "ma_sound_init_copy" &
        " already exists, not redeclaring")
when not declared(ma_sound_init_from_data_source):
  proc ma_sound_init_from_data_source*(pEngine: ptr ma_engine_570426873;
                                       pDataSource: pointer; flags: ma_uint32_570425834;
                                       pGroup: ptr ma_sound_group_570426911;
      pNotifications: ptr ma_sound_notifications_570426899; pSound: ptr ma_sound_570426877): ma_result_570425882 {.
      cdecl, importc: "ma_sound_init_from_data_source".}
else:
  static :
    hint("Declaration of " & "ma_sound_init_from_data_source" &
        " already exists, not redeclaring")
when not declared(ma_sound_init_ex):
  proc ma_sound_init_ex*(pEngine: ptr ma_engine_570426873;
                         pConfig: ptr ma_sound_config_570426903;
                         pSound: ptr ma_sound_570426877): ma_result_570425882 {.
      cdecl, importc: "ma_sound_init_ex".}
else:
  static :
    hint("Declaration of " & "ma_sound_init_ex" &
        " already exists, not redeclaring")
when not declared(ma_sound_uninit):
  proc ma_sound_uninit*(pSound: ptr ma_sound_570426877): void {.cdecl,
      importc: "ma_sound_uninit".}
else:
  static :
    hint("Declaration of " & "ma_sound_uninit" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_engine):
  proc ma_sound_get_engine*(pSound: ptr ma_sound_570426877): ptr ma_engine_570426873 {.
      cdecl, importc: "ma_sound_get_engine".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_engine" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_data_source):
  proc ma_sound_get_data_source*(pSound: ptr ma_sound_570426877): pointer {.
      cdecl, importc: "ma_sound_get_data_source".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_data_source" &
        " already exists, not redeclaring")
when not declared(ma_sound_start):
  proc ma_sound_start*(pSound: ptr ma_sound_570426877): ma_result_570425882 {.
      cdecl, importc: "ma_sound_start".}
else:
  static :
    hint("Declaration of " & "ma_sound_start" &
        " already exists, not redeclaring")
when not declared(ma_sound_stop):
  proc ma_sound_stop*(pSound: ptr ma_sound_570426877): ma_result_570425882 {.
      cdecl, importc: "ma_sound_stop".}
else:
  static :
    hint("Declaration of " & "ma_sound_stop" &
        " already exists, not redeclaring")
when not declared(ma_sound_stop_with_fade_in_pcm_frames):
  proc ma_sound_stop_with_fade_in_pcm_frames*(pSound: ptr ma_sound_570426877;
      fadeLengthInFrames: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_sound_stop_with_fade_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_stop_with_fade_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_stop_with_fade_in_milliseconds):
  proc ma_sound_stop_with_fade_in_milliseconds*(pSound: ptr ma_sound_570426877;
      fadeLengthInFrames: ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_sound_stop_with_fade_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_stop_with_fade_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_volume):
  proc ma_sound_set_volume*(pSound: ptr ma_sound_570426877; volume: float32): void {.
      cdecl, importc: "ma_sound_set_volume".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_volume" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_volume):
  proc ma_sound_get_volume*(pSound: ptr ma_sound_570426877): float32 {.cdecl,
      importc: "ma_sound_get_volume".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_volume" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_pan):
  proc ma_sound_set_pan*(pSound: ptr ma_sound_570426877; pan: float32): void {.
      cdecl, importc: "ma_sound_set_pan".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_pan" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_pan):
  proc ma_sound_get_pan*(pSound: ptr ma_sound_570426877): float32 {.cdecl,
      importc: "ma_sound_get_pan".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_pan" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_pan_mode):
  proc ma_sound_set_pan_mode*(pSound: ptr ma_sound_570426877;
                              panMode: ma_pan_mode_570426105): void {.cdecl,
      importc: "ma_sound_set_pan_mode".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_pan_mode" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_pan_mode):
  proc ma_sound_get_pan_mode*(pSound: ptr ma_sound_570426877): ma_pan_mode_570426105 {.
      cdecl, importc: "ma_sound_get_pan_mode".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_pan_mode" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_pitch):
  proc ma_sound_set_pitch*(pSound: ptr ma_sound_570426877; pitch: float32): void {.
      cdecl, importc: "ma_sound_set_pitch".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_pitch" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_pitch):
  proc ma_sound_get_pitch*(pSound: ptr ma_sound_570426877): float32 {.cdecl,
      importc: "ma_sound_get_pitch".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_pitch" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_spatialization_enabled):
  proc ma_sound_set_spatialization_enabled*(pSound: ptr ma_sound_570426877;
      enabled: ma_bool32_570425844): void {.cdecl,
      importc: "ma_sound_set_spatialization_enabled".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_spatialization_enabled" &
        " already exists, not redeclaring")
when not declared(ma_sound_is_spatialization_enabled):
  proc ma_sound_is_spatialization_enabled*(pSound: ptr ma_sound_570426877): ma_bool32_570425844 {.
      cdecl, importc: "ma_sound_is_spatialization_enabled".}
else:
  static :
    hint("Declaration of " & "ma_sound_is_spatialization_enabled" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_pinned_listener_index):
  proc ma_sound_set_pinned_listener_index*(pSound: ptr ma_sound_570426877;
      listenerIndex: ma_uint32_570425834): void {.cdecl,
      importc: "ma_sound_set_pinned_listener_index".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_pinned_listener_index" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_pinned_listener_index):
  proc ma_sound_get_pinned_listener_index*(pSound: ptr ma_sound_570426877): ma_uint32_570425834 {.
      cdecl, importc: "ma_sound_get_pinned_listener_index".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_pinned_listener_index" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_listener_index):
  proc ma_sound_get_listener_index*(pSound: ptr ma_sound_570426877): ma_uint32_570425834 {.
      cdecl, importc: "ma_sound_get_listener_index".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_listener_index" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_direction_to_listener):
  proc ma_sound_get_direction_to_listener*(pSound: ptr ma_sound_570426877): ma_vec3f_570426125 {.
      cdecl, importc: "ma_sound_get_direction_to_listener".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_direction_to_listener" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_position):
  proc ma_sound_set_position*(pSound: ptr ma_sound_570426877; x: float32;
                              y: float32; z: float32): void {.cdecl,
      importc: "ma_sound_set_position".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_position" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_position):
  proc ma_sound_get_position*(pSound: ptr ma_sound_570426877): ma_vec3f_570426125 {.
      cdecl, importc: "ma_sound_get_position".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_position" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_direction):
  proc ma_sound_set_direction*(pSound: ptr ma_sound_570426877; x: float32;
                               y: float32; z: float32): void {.cdecl,
      importc: "ma_sound_set_direction".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_direction" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_direction):
  proc ma_sound_get_direction*(pSound: ptr ma_sound_570426877): ma_vec3f_570426125 {.
      cdecl, importc: "ma_sound_get_direction".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_direction" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_velocity):
  proc ma_sound_set_velocity*(pSound: ptr ma_sound_570426877; x: float32;
                              y: float32; z: float32): void {.cdecl,
      importc: "ma_sound_set_velocity".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_velocity" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_velocity):
  proc ma_sound_get_velocity*(pSound: ptr ma_sound_570426877): ma_vec3f_570426125 {.
      cdecl, importc: "ma_sound_get_velocity".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_velocity" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_attenuation_model):
  proc ma_sound_set_attenuation_model*(pSound: ptr ma_sound_570426877;
                                       attenuationModel: ma_attenuation_model_570426133): void {.
      cdecl, importc: "ma_sound_set_attenuation_model".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_attenuation_model" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_attenuation_model):
  proc ma_sound_get_attenuation_model*(pSound: ptr ma_sound_570426877): ma_attenuation_model_570426133 {.
      cdecl, importc: "ma_sound_get_attenuation_model".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_attenuation_model" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_positioning):
  proc ma_sound_set_positioning*(pSound: ptr ma_sound_570426877;
                                 positioning: ma_positioning_570426137): void {.
      cdecl, importc: "ma_sound_set_positioning".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_positioning" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_positioning):
  proc ma_sound_get_positioning*(pSound: ptr ma_sound_570426877): ma_positioning_570426137 {.
      cdecl, importc: "ma_sound_get_positioning".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_positioning" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_rolloff):
  proc ma_sound_set_rolloff*(pSound: ptr ma_sound_570426877; rolloff: float32): void {.
      cdecl, importc: "ma_sound_set_rolloff".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_rolloff" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_rolloff):
  proc ma_sound_get_rolloff*(pSound: ptr ma_sound_570426877): float32 {.cdecl,
      importc: "ma_sound_get_rolloff".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_rolloff" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_min_gain):
  proc ma_sound_set_min_gain*(pSound: ptr ma_sound_570426877; minGain: float32): void {.
      cdecl, importc: "ma_sound_set_min_gain".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_min_gain" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_min_gain):
  proc ma_sound_get_min_gain*(pSound: ptr ma_sound_570426877): float32 {.cdecl,
      importc: "ma_sound_get_min_gain".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_min_gain" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_max_gain):
  proc ma_sound_set_max_gain*(pSound: ptr ma_sound_570426877; maxGain: float32): void {.
      cdecl, importc: "ma_sound_set_max_gain".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_max_gain" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_max_gain):
  proc ma_sound_get_max_gain*(pSound: ptr ma_sound_570426877): float32 {.cdecl,
      importc: "ma_sound_get_max_gain".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_max_gain" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_min_distance):
  proc ma_sound_set_min_distance*(pSound: ptr ma_sound_570426877;
                                  minDistance: float32): void {.cdecl,
      importc: "ma_sound_set_min_distance".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_min_distance" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_min_distance):
  proc ma_sound_get_min_distance*(pSound: ptr ma_sound_570426877): float32 {.
      cdecl, importc: "ma_sound_get_min_distance".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_min_distance" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_max_distance):
  proc ma_sound_set_max_distance*(pSound: ptr ma_sound_570426877;
                                  maxDistance: float32): void {.cdecl,
      importc: "ma_sound_set_max_distance".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_max_distance" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_max_distance):
  proc ma_sound_get_max_distance*(pSound: ptr ma_sound_570426877): float32 {.
      cdecl, importc: "ma_sound_get_max_distance".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_max_distance" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_cone):
  proc ma_sound_set_cone*(pSound: ptr ma_sound_570426877;
                          innerAngleInRadians: float32;
                          outerAngleInRadians: float32; outerGain: float32): void {.
      cdecl, importc: "ma_sound_set_cone".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_cone" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_cone):
  proc ma_sound_get_cone*(pSound: ptr ma_sound_570426877;
                          pInnerAngleInRadians: ptr float32;
                          pOuterAngleInRadians: ptr float32;
                          pOuterGain: ptr float32): void {.cdecl,
      importc: "ma_sound_get_cone".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_cone" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_doppler_factor):
  proc ma_sound_set_doppler_factor*(pSound: ptr ma_sound_570426877;
                                    dopplerFactor: float32): void {.cdecl,
      importc: "ma_sound_set_doppler_factor".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_doppler_factor" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_doppler_factor):
  proc ma_sound_get_doppler_factor*(pSound: ptr ma_sound_570426877): float32 {.
      cdecl, importc: "ma_sound_get_doppler_factor".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_doppler_factor" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_directional_attenuation_factor):
  proc ma_sound_set_directional_attenuation_factor*(pSound: ptr ma_sound_570426877;
      directionalAttenuationFactor: float32): void {.cdecl,
      importc: "ma_sound_set_directional_attenuation_factor".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_directional_attenuation_factor" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_directional_attenuation_factor):
  proc ma_sound_get_directional_attenuation_factor*(pSound: ptr ma_sound_570426877): float32 {.
      cdecl, importc: "ma_sound_get_directional_attenuation_factor".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_directional_attenuation_factor" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_fade_in_pcm_frames):
  proc ma_sound_set_fade_in_pcm_frames*(pSound: ptr ma_sound_570426877;
                                        volumeBeg: float32; volumeEnd: float32;
                                        fadeLengthInFrames: ma_uint64_570425838): void {.
      cdecl, importc: "ma_sound_set_fade_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_fade_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_fade_in_milliseconds):
  proc ma_sound_set_fade_in_milliseconds*(pSound: ptr ma_sound_570426877;
      volumeBeg: float32; volumeEnd: float32; fadeLengthInMilliseconds: ma_uint64_570425838): void {.
      cdecl, importc: "ma_sound_set_fade_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_fade_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_fade_start_in_pcm_frames):
  proc ma_sound_set_fade_start_in_pcm_frames*(pSound: ptr ma_sound_570426877;
      volumeBeg: float32; volumeEnd: float32; fadeLengthInFrames: ma_uint64_570425838;
      absoluteGlobalTimeInFrames: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_set_fade_start_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_fade_start_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_fade_start_in_milliseconds):
  proc ma_sound_set_fade_start_in_milliseconds*(pSound: ptr ma_sound_570426877;
      volumeBeg: float32; volumeEnd: float32; fadeLengthInMilliseconds: ma_uint64_570425838;
      absoluteGlobalTimeInMilliseconds: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_set_fade_start_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_fade_start_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_current_fade_volume):
  proc ma_sound_get_current_fade_volume*(pSound: ptr ma_sound_570426877): float32 {.
      cdecl, importc: "ma_sound_get_current_fade_volume".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_current_fade_volume" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_start_time_in_pcm_frames):
  proc ma_sound_set_start_time_in_pcm_frames*(pSound: ptr ma_sound_570426877;
      absoluteGlobalTimeInFrames: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_set_start_time_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_start_time_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_start_time_in_milliseconds):
  proc ma_sound_set_start_time_in_milliseconds*(pSound: ptr ma_sound_570426877;
      absoluteGlobalTimeInMilliseconds: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_set_start_time_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_start_time_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_stop_time_in_pcm_frames):
  proc ma_sound_set_stop_time_in_pcm_frames*(pSound: ptr ma_sound_570426877;
      absoluteGlobalTimeInFrames: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_set_stop_time_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_stop_time_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_stop_time_in_milliseconds):
  proc ma_sound_set_stop_time_in_milliseconds*(pSound: ptr ma_sound_570426877;
      absoluteGlobalTimeInMilliseconds: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_set_stop_time_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_stop_time_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_stop_time_with_fade_in_pcm_frames):
  proc ma_sound_set_stop_time_with_fade_in_pcm_frames*(pSound: ptr ma_sound_570426877;
      stopAbsoluteGlobalTimeInFrames: ma_uint64_570425838;
      fadeLengthInFrames: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_set_stop_time_with_fade_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_stop_time_with_fade_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_stop_time_with_fade_in_milliseconds):
  proc ma_sound_set_stop_time_with_fade_in_milliseconds*(pSound: ptr ma_sound_570426877;
      stopAbsoluteGlobalTimeInMilliseconds: ma_uint64_570425838;
      fadeLengthInMilliseconds: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_set_stop_time_with_fade_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_stop_time_with_fade_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_is_playing):
  proc ma_sound_is_playing*(pSound: ptr ma_sound_570426877): ma_bool32_570425844 {.
      cdecl, importc: "ma_sound_is_playing".}
else:
  static :
    hint("Declaration of " & "ma_sound_is_playing" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_time_in_pcm_frames):
  proc ma_sound_get_time_in_pcm_frames*(pSound: ptr ma_sound_570426877): ma_uint64_570425838 {.
      cdecl, importc: "ma_sound_get_time_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_time_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_time_in_milliseconds):
  proc ma_sound_get_time_in_milliseconds*(pSound: ptr ma_sound_570426877): ma_uint64_570425838 {.
      cdecl, importc: "ma_sound_get_time_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_time_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_set_looping):
  proc ma_sound_set_looping*(pSound: ptr ma_sound_570426877;
                             isLooping: ma_bool32_570425844): void {.cdecl,
      importc: "ma_sound_set_looping".}
else:
  static :
    hint("Declaration of " & "ma_sound_set_looping" &
        " already exists, not redeclaring")
when not declared(ma_sound_is_looping):
  proc ma_sound_is_looping*(pSound: ptr ma_sound_570426877): ma_bool32_570425844 {.
      cdecl, importc: "ma_sound_is_looping".}
else:
  static :
    hint("Declaration of " & "ma_sound_is_looping" &
        " already exists, not redeclaring")
when not declared(ma_sound_at_end):
  proc ma_sound_at_end*(pSound: ptr ma_sound_570426877): ma_bool32_570425844 {.
      cdecl, importc: "ma_sound_at_end".}
else:
  static :
    hint("Declaration of " & "ma_sound_at_end" &
        " already exists, not redeclaring")
when not declared(ma_sound_seek_to_pcm_frame):
  proc ma_sound_seek_to_pcm_frame*(pSound: ptr ma_sound_570426877;
                                   frameIndex: ma_uint64_570425838): ma_result_570425882 {.
      cdecl, importc: "ma_sound_seek_to_pcm_frame".}
else:
  static :
    hint("Declaration of " & "ma_sound_seek_to_pcm_frame" &
        " already exists, not redeclaring")
when not declared(ma_sound_seek_to_second):
  proc ma_sound_seek_to_second*(pSound: ptr ma_sound_570426877;
                                seekPointInSeconds: float32): ma_result_570425882 {.
      cdecl, importc: "ma_sound_seek_to_second".}
else:
  static :
    hint("Declaration of " & "ma_sound_seek_to_second" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_data_format):
  proc ma_sound_get_data_format*(pSound: ptr ma_sound_570426877;
                                 pFormat: ptr ma_format_570425898;
                                 pChannels: ptr ma_uint32_570425834;
                                 pSampleRate: ptr ma_uint32_570425834;
                                 pChannelMap: ptr ma_channel_570425874;
                                 channelMapCap: uint): ma_result_570425882 {.
      cdecl, importc: "ma_sound_get_data_format".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_data_format" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_cursor_in_pcm_frames):
  proc ma_sound_get_cursor_in_pcm_frames*(pSound: ptr ma_sound_570426877;
      pCursor: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_sound_get_cursor_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_cursor_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_length_in_pcm_frames):
  proc ma_sound_get_length_in_pcm_frames*(pSound: ptr ma_sound_570426877;
      pLength: ptr ma_uint64_570425838): ma_result_570425882 {.cdecl,
      importc: "ma_sound_get_length_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_length_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_cursor_in_seconds):
  proc ma_sound_get_cursor_in_seconds*(pSound: ptr ma_sound_570426877;
                                       pCursor: ptr float32): ma_result_570425882 {.
      cdecl, importc: "ma_sound_get_cursor_in_seconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_cursor_in_seconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_get_length_in_seconds):
  proc ma_sound_get_length_in_seconds*(pSound: ptr ma_sound_570426877;
                                       pLength: ptr float32): ma_result_570425882 {.
      cdecl, importc: "ma_sound_get_length_in_seconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_get_length_in_seconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_init):
  proc ma_sound_group_init*(pEngine: ptr ma_engine_570426873; flags: ma_uint32_570425834;
                            pParentGroup: ptr ma_sound_group_570426911;
                            pGroup: ptr ma_sound_group_570426911): ma_result_570425882 {.
      cdecl, importc: "ma_sound_group_init".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_init" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_init_ex):
  proc ma_sound_group_init_ex*(pEngine: ptr ma_engine_570426873;
                               pConfig: ptr ma_sound_group_config_570426909;
                               pGroup: ptr ma_sound_group_570426911): ma_result_570425882 {.
      cdecl, importc: "ma_sound_group_init_ex".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_init_ex" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_uninit):
  proc ma_sound_group_uninit*(pGroup: ptr ma_sound_group_570426911): void {.
      cdecl, importc: "ma_sound_group_uninit".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_uninit" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_engine):
  proc ma_sound_group_get_engine*(pGroup: ptr ma_sound_group_570426911): ptr ma_engine_570426873 {.
      cdecl, importc: "ma_sound_group_get_engine".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_engine" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_start):
  proc ma_sound_group_start*(pGroup: ptr ma_sound_group_570426911): ma_result_570425882 {.
      cdecl, importc: "ma_sound_group_start".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_start" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_stop):
  proc ma_sound_group_stop*(pGroup: ptr ma_sound_group_570426911): ma_result_570425882 {.
      cdecl, importc: "ma_sound_group_stop".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_stop" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_volume):
  proc ma_sound_group_set_volume*(pGroup: ptr ma_sound_group_570426911;
                                  volume: float32): void {.cdecl,
      importc: "ma_sound_group_set_volume".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_volume" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_volume):
  proc ma_sound_group_get_volume*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_volume".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_volume" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_pan):
  proc ma_sound_group_set_pan*(pGroup: ptr ma_sound_group_570426911; pan: float32): void {.
      cdecl, importc: "ma_sound_group_set_pan".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_pan" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_pan):
  proc ma_sound_group_get_pan*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_pan".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_pan" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_pan_mode):
  proc ma_sound_group_set_pan_mode*(pGroup: ptr ma_sound_group_570426911;
                                    panMode: ma_pan_mode_570426105): void {.
      cdecl, importc: "ma_sound_group_set_pan_mode".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_pan_mode" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_pan_mode):
  proc ma_sound_group_get_pan_mode*(pGroup: ptr ma_sound_group_570426911): ma_pan_mode_570426105 {.
      cdecl, importc: "ma_sound_group_get_pan_mode".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_pan_mode" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_pitch):
  proc ma_sound_group_set_pitch*(pGroup: ptr ma_sound_group_570426911;
                                 pitch: float32): void {.cdecl,
      importc: "ma_sound_group_set_pitch".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_pitch" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_pitch):
  proc ma_sound_group_get_pitch*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_pitch".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_pitch" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_spatialization_enabled):
  proc ma_sound_group_set_spatialization_enabled*(pGroup: ptr ma_sound_group_570426911;
      enabled: ma_bool32_570425844): void {.cdecl,
      importc: "ma_sound_group_set_spatialization_enabled".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_spatialization_enabled" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_is_spatialization_enabled):
  proc ma_sound_group_is_spatialization_enabled*(pGroup: ptr ma_sound_group_570426911): ma_bool32_570425844 {.
      cdecl, importc: "ma_sound_group_is_spatialization_enabled".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_is_spatialization_enabled" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_pinned_listener_index):
  proc ma_sound_group_set_pinned_listener_index*(pGroup: ptr ma_sound_group_570426911;
      listenerIndex: ma_uint32_570425834): void {.cdecl,
      importc: "ma_sound_group_set_pinned_listener_index".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_pinned_listener_index" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_pinned_listener_index):
  proc ma_sound_group_get_pinned_listener_index*(pGroup: ptr ma_sound_group_570426911): ma_uint32_570425834 {.
      cdecl, importc: "ma_sound_group_get_pinned_listener_index".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_pinned_listener_index" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_listener_index):
  proc ma_sound_group_get_listener_index*(pGroup: ptr ma_sound_group_570426911): ma_uint32_570425834 {.
      cdecl, importc: "ma_sound_group_get_listener_index".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_listener_index" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_direction_to_listener):
  proc ma_sound_group_get_direction_to_listener*(pGroup: ptr ma_sound_group_570426911): ma_vec3f_570426125 {.
      cdecl, importc: "ma_sound_group_get_direction_to_listener".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_direction_to_listener" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_position):
  proc ma_sound_group_set_position*(pGroup: ptr ma_sound_group_570426911;
                                    x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_sound_group_set_position".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_position" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_position):
  proc ma_sound_group_get_position*(pGroup: ptr ma_sound_group_570426911): ma_vec3f_570426125 {.
      cdecl, importc: "ma_sound_group_get_position".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_position" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_direction):
  proc ma_sound_group_set_direction*(pGroup: ptr ma_sound_group_570426911;
                                     x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_sound_group_set_direction".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_direction" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_direction):
  proc ma_sound_group_get_direction*(pGroup: ptr ma_sound_group_570426911): ma_vec3f_570426125 {.
      cdecl, importc: "ma_sound_group_get_direction".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_direction" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_velocity):
  proc ma_sound_group_set_velocity*(pGroup: ptr ma_sound_group_570426911;
                                    x: float32; y: float32; z: float32): void {.
      cdecl, importc: "ma_sound_group_set_velocity".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_velocity" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_velocity):
  proc ma_sound_group_get_velocity*(pGroup: ptr ma_sound_group_570426911): ma_vec3f_570426125 {.
      cdecl, importc: "ma_sound_group_get_velocity".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_velocity" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_attenuation_model):
  proc ma_sound_group_set_attenuation_model*(pGroup: ptr ma_sound_group_570426911;
      attenuationModel: ma_attenuation_model_570426133): void {.cdecl,
      importc: "ma_sound_group_set_attenuation_model".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_attenuation_model" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_attenuation_model):
  proc ma_sound_group_get_attenuation_model*(pGroup: ptr ma_sound_group_570426911): ma_attenuation_model_570426133 {.
      cdecl, importc: "ma_sound_group_get_attenuation_model".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_attenuation_model" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_positioning):
  proc ma_sound_group_set_positioning*(pGroup: ptr ma_sound_group_570426911;
                                       positioning: ma_positioning_570426137): void {.
      cdecl, importc: "ma_sound_group_set_positioning".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_positioning" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_positioning):
  proc ma_sound_group_get_positioning*(pGroup: ptr ma_sound_group_570426911): ma_positioning_570426137 {.
      cdecl, importc: "ma_sound_group_get_positioning".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_positioning" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_rolloff):
  proc ma_sound_group_set_rolloff*(pGroup: ptr ma_sound_group_570426911;
                                   rolloff: float32): void {.cdecl,
      importc: "ma_sound_group_set_rolloff".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_rolloff" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_rolloff):
  proc ma_sound_group_get_rolloff*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_rolloff".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_rolloff" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_min_gain):
  proc ma_sound_group_set_min_gain*(pGroup: ptr ma_sound_group_570426911;
                                    minGain: float32): void {.cdecl,
      importc: "ma_sound_group_set_min_gain".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_min_gain" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_min_gain):
  proc ma_sound_group_get_min_gain*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_min_gain".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_min_gain" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_max_gain):
  proc ma_sound_group_set_max_gain*(pGroup: ptr ma_sound_group_570426911;
                                    maxGain: float32): void {.cdecl,
      importc: "ma_sound_group_set_max_gain".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_max_gain" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_max_gain):
  proc ma_sound_group_get_max_gain*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_max_gain".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_max_gain" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_min_distance):
  proc ma_sound_group_set_min_distance*(pGroup: ptr ma_sound_group_570426911;
                                        minDistance: float32): void {.cdecl,
      importc: "ma_sound_group_set_min_distance".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_min_distance" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_min_distance):
  proc ma_sound_group_get_min_distance*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_min_distance".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_min_distance" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_max_distance):
  proc ma_sound_group_set_max_distance*(pGroup: ptr ma_sound_group_570426911;
                                        maxDistance: float32): void {.cdecl,
      importc: "ma_sound_group_set_max_distance".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_max_distance" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_max_distance):
  proc ma_sound_group_get_max_distance*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_max_distance".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_max_distance" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_cone):
  proc ma_sound_group_set_cone*(pGroup: ptr ma_sound_group_570426911;
                                innerAngleInRadians: float32;
                                outerAngleInRadians: float32; outerGain: float32): void {.
      cdecl, importc: "ma_sound_group_set_cone".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_cone" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_cone):
  proc ma_sound_group_get_cone*(pGroup: ptr ma_sound_group_570426911;
                                pInnerAngleInRadians: ptr float32;
                                pOuterAngleInRadians: ptr float32;
                                pOuterGain: ptr float32): void {.cdecl,
      importc: "ma_sound_group_get_cone".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_cone" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_doppler_factor):
  proc ma_sound_group_set_doppler_factor*(pGroup: ptr ma_sound_group_570426911;
      dopplerFactor: float32): void {.cdecl, importc: "ma_sound_group_set_doppler_factor".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_doppler_factor" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_doppler_factor):
  proc ma_sound_group_get_doppler_factor*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_doppler_factor".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_doppler_factor" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_directional_attenuation_factor):
  proc ma_sound_group_set_directional_attenuation_factor*(
      pGroup: ptr ma_sound_group_570426911; directionalAttenuationFactor: float32): void {.
      cdecl, importc: "ma_sound_group_set_directional_attenuation_factor".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_directional_attenuation_factor" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_directional_attenuation_factor):
  proc ma_sound_group_get_directional_attenuation_factor*(
      pGroup: ptr ma_sound_group_570426911): float32 {.cdecl,
      importc: "ma_sound_group_get_directional_attenuation_factor".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_directional_attenuation_factor" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_fade_in_pcm_frames):
  proc ma_sound_group_set_fade_in_pcm_frames*(pGroup: ptr ma_sound_group_570426911;
      volumeBeg: float32; volumeEnd: float32; fadeLengthInFrames: ma_uint64_570425838): void {.
      cdecl, importc: "ma_sound_group_set_fade_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_fade_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_fade_in_milliseconds):
  proc ma_sound_group_set_fade_in_milliseconds*(pGroup: ptr ma_sound_group_570426911;
      volumeBeg: float32; volumeEnd: float32; fadeLengthInMilliseconds: ma_uint64_570425838): void {.
      cdecl, importc: "ma_sound_group_set_fade_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_fade_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_current_fade_volume):
  proc ma_sound_group_get_current_fade_volume*(pGroup: ptr ma_sound_group_570426911): float32 {.
      cdecl, importc: "ma_sound_group_get_current_fade_volume".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_current_fade_volume" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_start_time_in_pcm_frames):
  proc ma_sound_group_set_start_time_in_pcm_frames*(pGroup: ptr ma_sound_group_570426911;
      absoluteGlobalTimeInFrames: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_group_set_start_time_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_start_time_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_start_time_in_milliseconds):
  proc ma_sound_group_set_start_time_in_milliseconds*(
      pGroup: ptr ma_sound_group_570426911;
      absoluteGlobalTimeInMilliseconds: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_group_set_start_time_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_start_time_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_stop_time_in_pcm_frames):
  proc ma_sound_group_set_stop_time_in_pcm_frames*(pGroup: ptr ma_sound_group_570426911;
      absoluteGlobalTimeInFrames: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_group_set_stop_time_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_stop_time_in_pcm_frames" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_set_stop_time_in_milliseconds):
  proc ma_sound_group_set_stop_time_in_milliseconds*(pGroup: ptr ma_sound_group_570426911;
      absoluteGlobalTimeInMilliseconds: ma_uint64_570425838): void {.cdecl,
      importc: "ma_sound_group_set_stop_time_in_milliseconds".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_set_stop_time_in_milliseconds" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_is_playing):
  proc ma_sound_group_is_playing*(pGroup: ptr ma_sound_group_570426911): ma_bool32_570425844 {.
      cdecl, importc: "ma_sound_group_is_playing".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_is_playing" &
        " already exists, not redeclaring")
when not declared(ma_sound_group_get_time_in_pcm_frames):
  proc ma_sound_group_get_time_in_pcm_frames*(pGroup: ptr ma_sound_group_570426911): ma_uint64_570425838 {.
      cdecl, importc: "ma_sound_group_get_time_in_pcm_frames".}
else:
  static :
    hint("Declaration of " & "ma_sound_group_get_time_in_pcm_frames" &
        " already exists, not redeclaring")