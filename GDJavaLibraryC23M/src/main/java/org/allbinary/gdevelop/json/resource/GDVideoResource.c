// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDVideoResource.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif




void GDVideoResource_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDVideoResource_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDVideoResource", "GDResource");
}


void GDVideoResource_init(GDVideoResource* this, const char* kind, JSONObject* jsonObject) {
    GDVideoResource_register();
    GDVideoResource_staticInit();
        GDResource_init(&this->base, kind, jsonObject);
}

GDVideoResource* GDVideoResource_new(const char* kind, JSONObject* jsonObject) {
    GDVideoResource* this = java_object_alloc(sizeof(GDVideoResource), "GDVideoResource");
    GDVideoResource_init(this, kind, jsonObject);
    return this;
}

