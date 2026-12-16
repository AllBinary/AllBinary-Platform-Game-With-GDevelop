// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDAnimation.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDAnimation.h"
#endif




void GDSpriteObject_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDSpriteObject_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSpriteObject", "GDObject");
}

static void GDSpriteObject_initFields(GDSpriteObject* this) {
    this->animationList = BasicArrayListD_new();
}


void GDSpriteObject_init(GDSpriteObject* this, const char* type, JSONObject* jsonObject) {
    GDSpriteObject_register();
    GDSpriteObject_staticInit();
        GDObject_init(&this->base, type, jsonObject);
        GDSpriteObject_initFields(this);
        GDProjectStrings* projectStrings = GDProjectStrings_getInstance();
        JSONArray* jsonArray = JSONObject_getJSONArray(jsonObject, projectStrings->ANIMATIONS);
        int32_t size = JSONArray_length(jsonArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->animationList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDAnimation_new(JSONArray_getJSONObject(jsonArray, index))); });
        }
}

GDSpriteObject* GDSpriteObject_new(const char* type, JSONObject* jsonObject) {
    GDSpriteObject* this = java_object_alloc(sizeof(GDSpriteObject), "GDSpriteObject");
    GDSpriteObject_init(this, type, jsonObject);
    return this;
}

