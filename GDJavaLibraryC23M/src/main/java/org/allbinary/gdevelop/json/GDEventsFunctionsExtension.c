// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDEventsFunctionsExtension.h"



void GDEventsFunctionsExtension_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDEventsFunctionsExtension_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDEventsFunctionsExtension", nullptr);
    java_register_method("GDEventsFunctionsExtension", "<new>", (void*) GDEventsFunctionsExtension_new);
}

void GDEventsFunctionsExtension_init(GDEventsFunctionsExtension* this) {
    GDEventsFunctionsExtension_register();
    GDEventsFunctionsExtension_staticInit();
}

GDEventsFunctionsExtension* GDEventsFunctionsExtension_new(void) {
    GDEventsFunctionsExtension* this = java_object_alloc(sizeof(GDEventsFunctionsExtension), "GDEventsFunctionsExtension");
    GDEventsFunctionsExtension_init(this);
    return this;
}

