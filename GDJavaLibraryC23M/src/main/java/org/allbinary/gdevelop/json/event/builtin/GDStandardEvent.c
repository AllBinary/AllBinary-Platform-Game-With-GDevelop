// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/gdevelop/json/event/GDInstruction.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h"
#endif




void GDStandardEvent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDStandardEvent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDStandardEvent", "GDEvent");
}

static void GDStandardEvent_initFields(GDStandardEvent* this) {
    this->conditionList = BasicArrayListD_new();
    this->actionList = BasicArrayListD_new();
    this->eventList = BasicArrayListD_new();
}


void GDStandardEvent_init(GDStandardEvent* this, const char* type, JSONObject* jsonObject) {
    GDStandardEvent_register();
    GDStandardEvent_staticInit();
        GDEvent_init(&this->base, type, jsonObject);
        GDStandardEvent_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        GDEventFactory* eventFactory = GDEventFactory_getInstance();
        JSONArray* conditionJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->CONDITIIONS);
        int32_t size = JSONArray_length(conditionJSONArray);
        JSONObject* nextJSONObject = nullptr;
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(conditionJSONArray, index);
            ({ void* c23_receiver = (void*) (this->conditionList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDInstruction_new(nextJSONObject)); });
        }
        JSONArray* actionJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->ACTIONS);
        size = JSONArray_length(actionJSONArray);
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(actionJSONArray, index);
            ({ void* c23_receiver = (void*) (this->actionList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDInstruction_new(nextJSONObject)); });
        }
        if (JSONObject_has(jsonObject, gdProjectStrings->EVENTS)) {
            JSONArray* eventJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->EVENTS);
            size = JSONArray_length(eventJSONArray);
            for (int32_t index = 0; index < size; index++) {
                nextJSONObject = JSONArray_getJSONObject(eventJSONArray, index);
                ({ void* c23_receiver = (void*) (this->eventList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ({ void* c23_receiver = (void*) (eventFactory); ((typeof(&GDEventFactory_create)) java_virtual_method(c23_receiver, "create", "create(JSONObject|)", (void*) &GDEventFactory_create))(c23_receiver, nextJSONObject); })); });
            }
        }
}

GDStandardEvent* GDStandardEvent_new(const char* type, JSONObject* jsonObject) {
    GDStandardEvent* this = java_object_alloc(sizeof(GDStandardEvent), "GDStandardEvent");
    GDStandardEvent_init(this, type, jsonObject);
    return this;
}

