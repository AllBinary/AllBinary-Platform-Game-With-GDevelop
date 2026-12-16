// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDBitmapFontResource.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif




void GDBitmapFontResource_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDBitmapFontResource_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDBitmapFontResource", "GDResource");
}


void GDBitmapFontResource_init(GDBitmapFontResource* this, const char* kind, JSONObject* jsonObject) {
    GDBitmapFontResource_register();
    GDBitmapFontResource_staticInit();
        GDResource_init(&this->base, kind, jsonObject);
}

GDBitmapFontResource* GDBitmapFontResource_new(const char* kind, JSONObject* jsonObject) {
    GDBitmapFontResource* this = java_object_alloc(sizeof(GDBitmapFontResource), "GDBitmapFontResource");
    GDBitmapFontResource_init(this, kind, jsonObject);
    return this;
}

