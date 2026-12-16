// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDSprite.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDPolygon2d.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDPolygon2d.h"
#endif




void GDSprite_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDSprite_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSprite", nullptr);
}

static void GDSprite_initFields(GDSprite* this) {
    
    
    this->pointList = BasicArrayListD_new();
    
    
    this->polygon2dList = BasicArrayListD_new();
}


void GDSprite_init(GDSprite* this, JSONObject* jsonObject) {
    GDSprite_register();
    GDSprite_staticInit();
    GDSprite_initFields(this);
        GDProjectStrings* projectStrings = GDProjectStrings_getInstance();
        this->hasCustomCollisionMask = JSONObject_getBoolean(jsonObject, projectStrings->HAS_CUSTOM_COLLISION_MASK);
        this->imageAsString = JSONObject_getString(jsonObject, projectStrings->IMAGE);
        JSONArray* jsonArray = JSONObject_getJSONArray(jsonObject, projectStrings->POINTS);
        int32_t size = JSONArray_length(jsonArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->pointList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDPoint_new(JSONArray_getJSONObject(jsonArray, index))); });
        }
        this->originPoint = GDPoint_new(JSONObject_getJSONObject(jsonObject, projectStrings->ORIGIN_POINTS));
        this->centerPoint = GDPoint_new(JSONObject_getJSONObject(jsonObject, projectStrings->CENTER_POINTS));
        JSONArray* polygon2dJSONArray = JSONObject_getJSONArray(jsonObject, projectStrings->CUSTOM_COLLISION_MASK);
        int32_t size2 = JSONArray_length(polygon2dJSONArray);
        for (int32_t index = 0; index < size2; index++) {
            ({ void* c23_receiver = (void*) (this->polygon2dList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDPolygon2d_new(JSONArray_getJSONArray(polygon2dJSONArray, index))); });
        }
}

GDSprite* GDSprite_new(JSONObject* jsonObject) {
    GDSprite* this = java_object_alloc(sizeof(GDSprite), "GDSprite");
    GDSprite_init(this, jsonObject);
    return this;
}

