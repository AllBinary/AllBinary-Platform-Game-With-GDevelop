// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteExtension.h"



void GDSpriteExtension_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDSpriteExtension_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSpriteExtension", nullptr);
    java_register_method("GDSpriteExtension", "<new>", (void*) GDSpriteExtension_new);
}

void GDSpriteExtension_init(GDSpriteExtension* this) {
    GDSpriteExtension_register();
    GDSpriteExtension_staticInit();
}

GDSpriteExtension* GDSpriteExtension_new(void) {
    GDSpriteExtension* this = java_object_alloc(sizeof(GDSpriteExtension), "GDSpriteExtension");
    GDSpriteExtension_init(this);
    return this;
}

