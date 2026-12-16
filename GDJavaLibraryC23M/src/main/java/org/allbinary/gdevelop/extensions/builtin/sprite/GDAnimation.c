// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDAnimation.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDDirection.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDDirection.h"
#endif




void GDAnimation_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDAnimation_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDAnimation", nullptr);
}

static void GDAnimation_initFields(GDAnimation* this) {
    
    
    this->directionList = BasicArrayListD_new();
}


void GDAnimation_init(GDAnimation* this, JSONObject* jsonObject) {
    GDAnimation_register();
    GDAnimation_staticInit();
    GDAnimation_initFields(this);
        GDProjectStrings* projectStrings = GDProjectStrings_getInstance();
        this->name = JSONObject_getString(jsonObject, projectStrings->NAME);
        this->useMultipleDirections = JSONObject_getBoolean(jsonObject, projectStrings->USE_MULTIPLE_DIRECTIONS);
        JSONArray* jsonArray = JSONObject_getJSONArray(jsonObject, projectStrings->DIRECTIONS);
        int32_t size = JSONArray_length(jsonArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->directionList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDDirection_new(JSONArray_getJSONObject(jsonArray, index))); });
        }
}

GDAnimation* GDAnimation_new(JSONObject* jsonObject) {
    GDAnimation* this = java_object_alloc(sizeof(GDAnimation), "GDAnimation");
    GDAnimation_init(this, jsonObject);
    return this;
}

