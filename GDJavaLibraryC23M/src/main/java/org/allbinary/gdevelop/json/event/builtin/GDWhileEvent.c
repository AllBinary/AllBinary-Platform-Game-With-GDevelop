// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/gdevelop/json/event/GDInstruction.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONObject.h"
#include "org/json/JSONArray.h"
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#endif




void GDWhileEvent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDWhileEvent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDWhileEvent", "GDStandardEvent");
}

static void GDWhileEvent_initFields(GDWhileEvent* this) {
    this->whileConditionInstructionList = BasicArrayListD_new();
    
    
}


void GDWhileEvent_init(GDWhileEvent* this, const char* type, JSONObject* jsonObject) {
    GDWhileEvent_register();
    GDWhileEvent_staticInit();
        GDStandardEvent_init(&this->base, type, jsonObject);
        GDWhileEvent_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->justCreatedByTheUser = false;
        this->infiniteLoopWarning = JSONObject_getBoolean(jsonObject, gdProjectStrings->INFINITE_LOOP_WARNING);
        JSONArray* whileConditionJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->WHILE_CONDITIONS);
        int32_t size = JSONArray_length(whileConditionJSONArray);
        JSONObject* nextJSONObject = nullptr;
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(whileConditionJSONArray, index);
            ({ void* c23_receiver = (void*) (this->whileConditionInstructionList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDInstruction_new(nextJSONObject)); });
        }
}

GDWhileEvent* GDWhileEvent_new(const char* type, JSONObject* jsonObject) {
    GDWhileEvent* this = java_object_alloc(sizeof(GDWhileEvent), "GDWhileEvent");
    GDWhileEvent_init(this, type, jsonObject);
    return this;
}

