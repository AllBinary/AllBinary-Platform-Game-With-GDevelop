// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDEffect.h"
#include "org/allbinary/util/ABHashMap.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif




void GDEffect_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDEffect_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDEffect", nullptr);
}

static void GDEffect_initFields(GDEffect* this) {
    
    
    this->doubleParameterMap = ABHashMap_new();
    this->stringParameterMap = ABHashMap_new();
    this->booleanParameterMap = ABHashMap_new();
}


void GDEffect_init(GDEffect* this, JSONObject* jsonObject) {
    GDEffect_register();
    GDEffect_staticInit();
    GDEffect_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        this->effectType = JSONObject_getString(jsonObject, gdProjectStrings->EFFECT_TYPE);
}

GDEffect* GDEffect_new(JSONObject* jsonObject) {
    GDEffect* this = java_object_alloc(sizeof(GDEffect), "GDEffect");
    GDEffect_init(this, jsonObject);
    return this;
}

