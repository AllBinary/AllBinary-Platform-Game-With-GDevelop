// Generated Code Do Not Modify
#include "org/allbinary/graphics/threed/min3d/PlatformAppShaderResources.h"


static PlatformAppShaderResources* PlatformAppShaderResources_instance;



void PlatformAppShaderResources_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    PlatformAppShaderResources_instance = PlatformAppShaderResources_new();
}

void PlatformAppShaderResources_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("PlatformAppShaderResources", nullptr);
    java_register_method("PlatformAppShaderResources", "<new>", (void*) PlatformAppShaderResources_new);
    java_register_method("PlatformAppShaderResources", "add", (void*) PlatformAppShaderResources_add);
    java_register_method("PlatformAppShaderResources", "add()", (void*) PlatformAppShaderResources_add);
    java_register_method("PlatformAppShaderResources", "add@1", (void*) PlatformAppShaderResources_add);
}

void PlatformAppShaderResources_init(PlatformAppShaderResources* this) {
    PlatformAppShaderResources_register();
    PlatformAppShaderResources_staticInit();
}

PlatformAppShaderResources* PlatformAppShaderResources_new(void) {
    PlatformAppShaderResources* this = java_object_alloc(sizeof(PlatformAppShaderResources), "PlatformAppShaderResources");
    PlatformAppShaderResources_init(this);
    return this;
}


PlatformAppShaderResources* PlatformAppShaderResources_getInstance(void) {
    PlatformAppShaderResources_staticInit();
        return (PlatformAppShaderResources_staticInit(), PlatformAppShaderResources_instance);
}


void PlatformAppShaderResources_add(PlatformAppShaderResources* this) {
}

