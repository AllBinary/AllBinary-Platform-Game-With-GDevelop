// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/GDEvent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


GDEvent* GDEvent_NULL_GDEVENT;


void GDEvent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDEvent_NULL_GDEVENT = GDEvent_new(StringUtil_getInstance()->NULL_STRING, (JSONObject_staticInit(), JSONObject_NULL_JSONOBJECT));
}

void GDEvent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDEvent", nullptr);
}

static void GDEvent_initFields(GDEvent* this) {
    
}


void GDEvent_init(GDEvent* this, const char* type, JSONObject* jsonObject) {
    GDEvent_register();
    GDEvent_staticInit();
    GDEvent_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->type = type;
}

GDEvent* GDEvent_new(const char* type, JSONObject* jsonObject) {
    GDEvent* this = java_object_alloc(sizeof(GDEvent), "GDEvent");
    GDEvent_init(this, type, jsonObject);
    return this;
}

