// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDObject.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDEffect.h")
#include "org/allbinary/gdevelop/json/GDEffect.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDBehavior.h")
#include "org/allbinary/gdevelop/json/GDBehavior.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif




void GDObject_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDObject_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDObject", nullptr);
}

static void GDObject_initFields(GDObject* this) {
    
    
    
    
    this->variableList = BasicArrayListD_new();
    this->effectsList = BasicArrayListD_new();
    this->behaviorContentList = BasicArrayListD_new();
}


void GDObject_init(GDObject* this, const char* type, JSONObject* jsonObject) {
    GDObject_register();
    GDObject_staticInit();
    GDObject_initFields(this);
        this->jsonObject = jsonObject;
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->type = type;
        this->name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        if (JSONObject_has(jsonObject, gdProjectStrings->TAGS)) {
            this->tags = JSONObject_getString(jsonObject, gdProjectStrings->TAGS);
        } else {
            this->tags = StringUtil_getInstance()->EMPTY_STRING;
        }
        JSONArray* variableJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->VARIABLES);
        int32_t size = JSONArray_length(variableJSONArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->variableList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDVariable_new(JSONArray_getJSONObject(variableJSONArray, index))); });
        }
        if (JSONObject_has(jsonObject, gdProjectStrings->EFFECTS)) {
            JSONArray* effectsJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->EFFECTS);
            size = JSONArray_length(effectsJSONArray);
            for (int32_t index = 0; index < size; index++) {
                ({ void* c23_receiver = (void*) (this->effectsList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDEffect_new(JSONArray_getJSONObject(effectsJSONArray, index))); });
            }
        }
        JSONArray* behaviorsJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->BEHAVIORS);
        size = JSONArray_length(behaviorsJSONArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->behaviorContentList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDBehavior_new(JSONArray_getJSONObject(behaviorsJSONArray, index))); });
        }
}

GDObject* GDObject_new(const char* type, JSONObject* jsonObject) {
    GDObject* this = java_object_alloc(sizeof(GDObject), "GDObject");
    GDObject_init(this, type, jsonObject);
    return this;
}

