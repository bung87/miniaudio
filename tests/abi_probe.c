#include <stddef.h>
#include <string.h>

#include "../src/miniaudio/miniaudio.h"

size_t ma_abi_sizeof(const char *name) {
#define S(T) if (strcmp(name, #T) == 0) return sizeof(T)
    S(ma_device);
    S(ma_context);
    S(ma_log);
    S(ma_mutex);
    S(ma_thread);
    S(ma_device_op_queue);
    S(ma_device_op_completion_event);
    S(ma_device_config);
    S(ma_context_config);
    S(ma_device_info);
    S(ma_device_id);
    S(ma_engine);
    S(ma_sound);
    S(ma_sound_config);
    S(ma_resampler_config);
    S(ma_resampler);
    S(ma_data_converter);
    S(ma_allocation_callbacks);
#undef S
    return (size_t)-1;
}

size_t ma_abi_offsetof(const char *type, const char *field) {
#define F(T, f) if (strcmp(type, #T) == 0 && strcmp(field, #f) == 0) return offsetof(T, f)
    F(ma_device, pContext);
    F(ma_device, type);
    F(ma_device, sampleRate);
    F(ma_device, state);
    F(ma_device, onData);
    F(ma_device, onNotification);
    F(ma_device, pUserData);
    F(ma_device, pBackendState);
    F(ma_device, opQueue);
    F(ma_device, opCompletionEvent);
    F(ma_device, audioThread);
    F(ma_device, startStopLock);
    F(ma_device, isOwnerOfContext);
    F(ma_device, noClip);
    F(ma_device, masterVolumeFactor);
    F(ma_device, duplexRB);
    F(ma_device, resampling);
    F(ma_device, playback);
    F(ma_device, capture);
    F(ma_context, pVTable);
    F(ma_context, pBackendState);
    F(ma_context, pLog);
    F(ma_context, log);
    F(ma_context, threadPriority);
    F(ma_context, threadStackSize);
    F(ma_context, pUserData);
    F(ma_context, allocationCallbacks);
    F(ma_context, deviceEnumLock);
    F(ma_context, pDeviceInfos);
    F(ma_engine_config, pContext);
    F(ma_engine_config, pDevice);
    F(ma_engine_config, dataCallback);
    F(ma_engine_config, noDevice);
    F(ma_sound, engineNode);
    F(ma_sound, pDataSource);
#ifdef _WIN32
    F(ma_context, win32);
#endif
#undef F
    return (size_t)-1;
}
