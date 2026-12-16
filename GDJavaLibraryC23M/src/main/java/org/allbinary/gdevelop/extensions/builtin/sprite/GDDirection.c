// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDDirection.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDSprite.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDSprite.h"
#endif




void GDDirection_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDDirection_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDDirection", nullptr);
}

static void GDDirection_initFields(GDDirection* this) {
    this->logUtil = LogUtil_getInstance();
    
    
    this->spriteList = BasicArrayListD_new();
}


void GDDirection_init(GDDirection* this, JSONObject* jsonObject) {
    GDDirection_register();
    GDDirection_staticInit();
    GDDirection_initFields(this);
        GDProjectStrings* projectStrings = GDProjectStrings_getInstance();
        this->looping = JSONObject_getBoolean(jsonObject, projectStrings->LOOPING);
        this->timeBetweenFrames = JSONObject_getInt(jsonObject, projectStrings->TIME_BETWEEN_FRAMES);
        JSONArray* jsonArray = JSONObject_getJSONArray(jsonObject, projectStrings->SPRITES);
        int32_t size = JSONArray_length(jsonArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->spriteList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDSprite_new(JSONArray_getJSONObject(jsonArray, index))); });
        }
}

GDDirection* GDDirection_new(JSONObject* jsonObject) {
    GDDirection* this = java_object_alloc(sizeof(GDDirection), "GDDirection");
    GDDirection_init(this, jsonObject);
    return this;
}

