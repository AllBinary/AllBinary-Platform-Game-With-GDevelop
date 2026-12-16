// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#endif




void GDForEachChildVariableEvent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDForEachChildVariableEvent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDForEachChildVariableEvent", "GDStandardEvent");
}

static void GDForEachChildVariableEvent_initFields(GDForEachChildVariableEvent* this) {
    
    
    
}


void GDForEachChildVariableEvent_init(GDForEachChildVariableEvent* this, const char* type, JSONObject* jsonObject) {
    GDForEachChildVariableEvent_register();
    GDForEachChildVariableEvent_staticInit();
        GDStandardEvent_init(&this->base, type, jsonObject);
        GDForEachChildVariableEvent_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->valueIteratorVariableName = JSONObject_getString(jsonObject, gdProjectStrings->VALUE_ITERATOR_VARIABLE_NAME);
        this->keyIteratorVariableName = JSONObject_getString(jsonObject, gdProjectStrings->KEY_ITERATOR_VARIABLE_NAME);
        this->iterableVariableName = JSONObject_getString(jsonObject, gdProjectStrings->ITERABLE_VARIABLE_NAME);
}

GDForEachChildVariableEvent* GDForEachChildVariableEvent_new(const char* type, JSONObject* jsonObject) {
    GDForEachChildVariableEvent* this = java_object_alloc(sizeof(GDForEachChildVariableEvent), "GDForEachChildVariableEvent");
    GDForEachChildVariableEvent_init(this, type, jsonObject);
    return this;
}

