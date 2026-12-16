// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/gdevelop/json/event/GDExpression.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#endif




void GDRepeatEvent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDRepeatEvent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDRepeatEvent", "GDStandardEvent");
}

static void GDRepeatEvent_initFields(GDRepeatEvent* this) {
    
    this->repeatNumberExpressionSelected = false;
}


void GDRepeatEvent_init(GDRepeatEvent* this, const char* type, JSONObject* jsonObject) {
    GDRepeatEvent_register();
    GDRepeatEvent_staticInit();
        GDStandardEvent_init(&this->base, type, jsonObject);
        GDRepeatEvent_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->repeatNumberExpression = GDExpression_new(JSONObject_getString(jsonObject, gdProjectStrings->REPEAT_EXPRESSION));
}

GDRepeatEvent* GDRepeatEvent_new(const char* type, JSONObject* jsonObject) {
    GDRepeatEvent* this = java_object_alloc(sizeof(GDRepeatEvent), "GDRepeatEvent");
    GDRepeatEvent_init(this, type, jsonObject);
    return this;
}

