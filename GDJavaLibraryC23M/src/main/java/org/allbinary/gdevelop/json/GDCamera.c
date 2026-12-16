// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDCamera.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif




void GDCamera_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDCamera_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDCamera", nullptr);
}

static void GDCamera_initFields(GDCamera* this) {
    
    
    
    
    
    
    
    
}


void GDCamera_init(GDCamera* this, JSONObject* jsonObject) {
    GDCamera_register();
    GDCamera_staticInit();
    GDCamera_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->defaultSize = JSONObject_getBoolean(jsonObject, gdProjectStrings->DEFAULT_SIZE);
        this->defaultViewport = JSONObject_getBoolean(jsonObject, gdProjectStrings->DEFAULT_VIEWPORT);
        this->width = JSONObject_getDouble(jsonObject, gdProjectStrings->WIDTH);
        this->height = JSONObject_getDouble(jsonObject, gdProjectStrings->HEIGHT);
        this->x1 = JSONObject_getDouble(jsonObject, gdProjectStrings->VIEWPORT_LEFT);
        this->y1 = JSONObject_getDouble(jsonObject, gdProjectStrings->VIEWPORT_TOP);
        this->x2 = JSONObject_getDouble(jsonObject, gdProjectStrings->VIEWPORT_RIGHT);
        this->y2 = JSONObject_getDouble(jsonObject, gdProjectStrings->VIEWPORT_BOTTOM);
}

GDCamera* GDCamera_new(JSONObject* jsonObject) {
    GDCamera* this = java_object_alloc(sizeof(GDCamera), "GDCamera");
    GDCamera_init(this, jsonObject);
    return this;
}

