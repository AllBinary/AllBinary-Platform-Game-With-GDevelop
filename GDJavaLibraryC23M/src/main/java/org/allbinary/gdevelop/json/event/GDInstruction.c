// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/GDInstruction.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/event/GDExpression.h")
#include "org/allbinary/gdevelop/json/event/GDExpression.h"
#endif




void GDInstruction_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDInstruction_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDInstruction", nullptr);
}

static void GDInstruction_initFields(GDInstruction* this) {
    
    this->parametersExpressionList = BasicArrayListD_new();
}


void GDInstruction_init(GDInstruction* this, JSONObject* jsonObject) {
    GDInstruction_register();
    GDInstruction_staticInit();
    GDInstruction_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        JSONObject* typeJSONObject = JSONObject_getJSONObject(jsonObject, gdProjectStrings->TYPE);
        this->typeValue = JSONObject_getString(typeJSONObject, gdProjectStrings->VALUE);
        JSONArray* expressionJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->PARAMETERS);
        int32_t size = JSONArray_length(expressionJSONArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->parametersExpressionList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDExpression_new(JSONArray_getString(expressionJSONArray, index))); });
        }
}

GDInstruction* GDInstruction_new(JSONObject* jsonObject) {
    GDInstruction* this = java_object_alloc(sizeof(GDInstruction), "GDInstruction");
    GDInstruction_init(this, jsonObject);
    return this;
}

