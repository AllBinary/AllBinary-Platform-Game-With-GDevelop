// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDJsonResource.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif




void GDJsonResource_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDJsonResource_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDJsonResource", "GDResource");
}

static void GDJsonResource_initFields(GDJsonResource* this) {
    
}


void GDJsonResource_init(GDJsonResource* this, const char* kind, JSONObject* jsonObject) {
    GDJsonResource_register();
    GDJsonResource_staticInit();
        GDResource_init(&this->base, kind, jsonObject);
        GDJsonResource_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->disablePreload = JSONObject_getBoolean(jsonObject, gdProjectStrings->DISABLE_PRELOAD);
}

GDJsonResource* GDJsonResource_new(const char* kind, JSONObject* jsonObject) {
    GDJsonResource* this = java_object_alloc(sizeof(GDJsonResource), "GDJsonResource");
    GDJsonResource_init(this, kind, jsonObject);
    return this;
}

