// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDIdeLayout.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDEditorSettings.h")
#include "org/allbinary/gdevelop/json/GDEditorSettings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif




void GDIdeLayout_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDIdeLayout_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDIdeLayout", nullptr);
}

static void GDIdeLayout_initFields(GDIdeLayout* this) {
    
    
}


void GDIdeLayout_init(GDIdeLayout* this, JSONObject* jsonObject) {
    GDIdeLayout_register();
    GDIdeLayout_staticInit();
    GDIdeLayout_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->editorSettings = GDEditorSettings_new(JSONObject_getJSONObject(jsonObject, gdProjectStrings->EDITOR_SETTINGS));
        this->objectsGroups = JSONObject_getJSONArray(jsonObject, gdProjectStrings->OBJECT_GROUPS);
}

GDIdeLayout* GDIdeLayout_new(JSONObject* jsonObject) {
    GDIdeLayout* this = java_object_alloc(sizeof(GDIdeLayout), "GDIdeLayout");
    GDIdeLayout_init(this, jsonObject);
    return this;
}

