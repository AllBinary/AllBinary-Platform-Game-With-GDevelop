// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.h"
#endif




void GDTileMapObject_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDTileMapObject_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDTileMapObject", "GDObject");
}

static void GDTileMapObject_initFields(GDTileMapObject* this) {
    
}


void GDTileMapObject_init(GDTileMapObject* this, const char* type, JSONObject* jsonObject) {
    GDTileMapObject_register();
    GDTileMapObject_staticInit();
        GDObject_init(&this->base, type, jsonObject);
        GDTileMapObject_initFields(this);
        GDProjectStrings* projectStrings = GDProjectStrings_getInstance();
        JSONObject* contentJSONObject = JSONObject_getJSONObject(jsonObject, projectStrings->CONTENT);
        this->content = GDContent_new(contentJSONObject);
}

GDTileMapObject* GDTileMapObject_new(const char* type, JSONObject* jsonObject) {
    GDTileMapObject* this = java_object_alloc(sizeof(GDTileMapObject), "GDTileMapObject");
    GDTileMapObject_init(this, type, jsonObject);
    return this;
}

