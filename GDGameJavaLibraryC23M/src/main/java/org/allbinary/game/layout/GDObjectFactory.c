// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDObjectFactory.h"
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif




void GDObjectFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDObjectFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDObjectFactory", nullptr);
    java_register_method("GDObjectFactory", "<new>", (void*) GDObjectFactory_new);
    java_register_method("GDObjectFactory", "get", (void*) GDObjectFactory_get);
    java_register_method("GDObjectFactory", "get(int|int|String|)", (void*) GDObjectFactory_get);
    java_register_method("GDObjectFactory", "get@4", (void*) GDObjectFactory_get);
}

void GDObjectFactory_init(GDObjectFactory* this) {
    GDObjectFactory_register();
    GDObjectFactory_staticInit();
}

GDObjectFactory* GDObjectFactory_new(void) {
    GDObjectFactory* this = java_object_alloc(sizeof(GDObjectFactory), "GDObjectFactory");
    GDObjectFactory_init(this);
    return this;
}


GDObject* GDObjectFactory_get(GDObjectFactory* this, int32_t width, int32_t height, const char* name) {
        java_throw(java_exception_new("RuntimeException", ""));
}

