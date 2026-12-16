// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDEditorSettings.h"
#include "org/json/JSONObject.h"




void GDEditorSettings_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDEditorSettings_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDEditorSettings", nullptr);
}


void GDEditorSettings_init(GDEditorSettings* this, JSONObject* jsonObject) {
    GDEditorSettings_register();
    GDEditorSettings_staticInit();
}

GDEditorSettings* GDEditorSettings_new(JSONObject* jsonObject) {
    GDEditorSettings* this = java_object_alloc(sizeof(GDEditorSettings), "GDEditorSettings");
    GDEditorSettings_init(this, jsonObject);
    return this;
}

