// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDExternalEvents.h"



void GDExternalEvents_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDExternalEvents_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDExternalEvents", nullptr);
    java_register_method("GDExternalEvents", "<new>", (void*) GDExternalEvents_new);
}

void GDExternalEvents_init(GDExternalEvents* this) {
    GDExternalEvents_register();
    GDExternalEvents_staticInit();
}

GDExternalEvents* GDExternalEvents_new(void) {
    GDExternalEvents* this = java_object_alloc(sizeof(GDExternalEvents), "GDExternalEvents");
    GDExternalEvents_init(this);
    return this;
}

