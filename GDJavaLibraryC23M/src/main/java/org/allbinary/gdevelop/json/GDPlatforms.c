// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDPlatforms.h"



void GDPlatforms_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDPlatforms_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDPlatforms", nullptr);
    java_register_method("GDPlatforms", "<new>", (void*) GDPlatforms_new);
}

void GDPlatforms_init(GDPlatforms* this) {
    GDPlatforms_register();
    GDPlatforms_staticInit();
}

GDPlatforms* GDPlatforms_new(void) {
    GDPlatforms* this = java_object_alloc(sizeof(GDPlatforms), "GDPlatforms");
    GDPlatforms_init(this);
    return this;
}

