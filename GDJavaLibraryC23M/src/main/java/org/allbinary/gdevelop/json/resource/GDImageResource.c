// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDImageResource.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif




void GDImageResource_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDImageResource_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDImageResource", "GDResource");
}

static void GDImageResource_initFields(GDImageResource* this) {
    
}


void GDImageResource_init(GDImageResource* this, const char* kind, JSONObject* jsonObject) {
    GDImageResource_register();
    GDImageResource_staticInit();
        GDResource_init(&this->base, kind, jsonObject);
        GDImageResource_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->smooth = JSONObject_getBoolean(jsonObject, gdProjectStrings->SMOOTHED);
}

GDImageResource* GDImageResource_new(const char* kind, JSONObject* jsonObject) {
    GDImageResource* this = java_object_alloc(sizeof(GDImageResource), "GDImageResource");
    GDImageResource_init(this, kind, jsonObject);
    return this;
}

