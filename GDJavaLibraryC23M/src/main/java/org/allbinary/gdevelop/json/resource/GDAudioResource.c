// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDAudioResource.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif




void GDAudioResource_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDAudioResource_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDAudioResource", "GDResource");
}

static void GDAudioResource_initFields(GDAudioResource* this) {
    
    
}


void GDAudioResource_init(GDAudioResource* this, const char* kind, JSONObject* jsonObject) {
    GDAudioResource_register();
    GDAudioResource_staticInit();
        GDResource_init(&this->base, kind, jsonObject);
        GDAudioResource_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->preloadAsSound = JSONObject_getBoolean(jsonObject, gdProjectStrings->PRELOAD_AS_SOUND);
        this->preloadAsMusic = JSONObject_getBoolean(jsonObject, gdProjectStrings->PRELOAD_AS_MUSIC);
}

GDAudioResource* GDAudioResource_new(const char* kind, JSONObject* jsonObject) {
    GDAudioResource* this = java_object_alloc(sizeof(GDAudioResource), "GDAudioResource");
    GDAudioResource_init(this, kind, jsonObject);
    return this;
}

