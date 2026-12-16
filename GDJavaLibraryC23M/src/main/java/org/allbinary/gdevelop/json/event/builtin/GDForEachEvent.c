// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.h"
#include "org/allbinary/gdevelop/json/event/GDExpression.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif




void GDForEachEvent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDForEachEvent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDForEachEvent", "GDStandardEvent");
}

static void GDForEachEvent_initFields(GDForEachEvent* this) {
    
    
}


void GDForEachEvent_init(GDForEachEvent* this, const char* type, JSONObject* jsonObject) {
    GDForEachEvent_register();
    GDForEachEvent_staticInit();
        GDStandardEvent_init(&this->base, type, jsonObject);
        GDForEachEvent_initFields(this);
        this->objectsToPickExpression = GDExpression_new(StringUtil_getInstance()->EMPTY_STRING);
        this->objectsToPickSelected = false;
}

GDForEachEvent* GDForEachEvent_new(const char* type, JSONObject* jsonObject) {
    GDForEachEvent* this = java_object_alloc(sizeof(GDForEachEvent), "GDForEachEvent");
    GDForEachEvent_init(this, type, jsonObject);
    return this;
}

