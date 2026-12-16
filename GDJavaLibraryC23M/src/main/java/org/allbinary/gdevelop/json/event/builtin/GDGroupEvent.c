// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/gdevelop/json/event/GDExpression.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h"
#endif




void GDGroupEvent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGroupEvent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGroupEvent", "GDEvent");
}

static void GDGroupEvent_initFields(GDGroupEvent* this) {
    
    
    
    
    
    
    this->parametersExpressionList = BasicArrayListD_new();
    this->eventList = BasicArrayListD_new();
}


void GDGroupEvent_init(GDGroupEvent* this, const char* type, JSONObject* jsonObject) {
    GDGroupEvent_register();
    GDGroupEvent_staticInit();
        GDEvent_init(&this->base, type, jsonObject);
        GDGroupEvent_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        GDEventFactory* eventFactory = GDEventFactory_getInstance();
        this->name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        this->source = JSONObject_getString(jsonObject, gdProjectStrings->SOURCE);
        this->creationTime = JSONObject_getInt(jsonObject, gdProjectStrings->CREATION_TIME);
        this->colorR = JSONObject_getInt(jsonObject, gdProjectStrings->COLOR_R);
        this->colorG = JSONObject_getInt(jsonObject, gdProjectStrings->COLOR_G);
        this->colorB = JSONObject_getInt(jsonObject, gdProjectStrings->COLOR_B);
        JSONArray* expressionJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->PARAMETERS);
        int32_t size = JSONArray_length(expressionJSONArray);
        JSONObject* nextJSONObject = nullptr;
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->parametersExpressionList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDExpression_new(JSONArray_getString(expressionJSONArray, index))); });
        }
        JSONArray* eventJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->EVENTS);
        size = JSONArray_length(eventJSONArray);
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(eventJSONArray, index);
            ({ void* c23_receiver = (void*) (this->eventList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ({ void* c23_receiver = (void*) (eventFactory); ((typeof(&GDEventFactory_create)) java_virtual_method(c23_receiver, "create", "create(JSONObject|)", (void*) &GDEventFactory_create))(c23_receiver, nextJSONObject); })); });
        }
}

GDGroupEvent* GDGroupEvent_new(const char* type, JSONObject* jsonObject) {
    GDGroupEvent* this = java_object_alloc(sizeof(GDGroupEvent), "GDGroupEvent");
    GDGroupEvent_init(this, type, jsonObject);
    return this;
}

