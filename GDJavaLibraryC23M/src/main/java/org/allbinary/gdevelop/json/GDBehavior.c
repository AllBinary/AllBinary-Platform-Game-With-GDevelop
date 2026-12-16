// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDBehavior.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif




void GDBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDBehavior", nullptr);
}

static void GDBehavior_initFields(GDBehavior* this) {
    
    
    
}


void GDBehavior_init(GDBehavior* this, JSONObject* jsonObject) {
    GDBehavior_register();
    GDBehavior_staticInit();
    GDBehavior_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->type = JSONObject_getString(jsonObject, gdProjectStrings->TYPE);
        this->name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        this->jsonObject = jsonObject;
}

GDBehavior* GDBehavior_new(JSONObject* jsonObject) {
    GDBehavior* this = java_object_alloc(sizeof(GDBehavior), "GDBehavior");
    GDBehavior_init(this, jsonObject);
    return this;
}

