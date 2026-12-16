// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDFontResource.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif




void GDFontResource_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDFontResource_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDFontResource", "GDResource");
}


void GDFontResource_init(GDFontResource* this, const char* kind, JSONObject* jsonObject) {
    GDFontResource_register();
    GDFontResource_staticInit();
        GDResource_init(&this->base, kind, jsonObject);
}

GDFontResource* GDFontResource_new(const char* kind, JSONObject* jsonObject) {
    GDFontResource* this = java_object_alloc(sizeof(GDFontResource), "GDFontResource");
    GDFontResource_init(this, kind, jsonObject);
    return this;
}

