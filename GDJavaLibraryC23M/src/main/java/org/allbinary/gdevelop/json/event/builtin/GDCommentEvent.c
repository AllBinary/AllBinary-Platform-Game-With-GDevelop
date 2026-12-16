// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif




void GDCommentEvent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDCommentEvent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDCommentEvent", "GDEvent");
}

static void GDCommentEvent_initFields(GDCommentEvent* this) {
    
    
    
    
    
    
    
    
}


void GDCommentEvent_init(GDCommentEvent* this, const char* type, JSONObject* jsonObject) {
    GDCommentEvent_register();
    GDCommentEvent_staticInit();
        GDEvent_init(&this->base, type, jsonObject);
        GDCommentEvent_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        JSONObject* colorJSONObject = JSONObject_getJSONObject(jsonObject, gdProjectStrings->COLOR);
        this->r = JSONObject_getInt(colorJSONObject, gdProjectStrings->R);
        this->g = JSONObject_getInt(colorJSONObject, gdProjectStrings->G);
        this->b = JSONObject_getInt(colorJSONObject, gdProjectStrings->B);
        this->textR = JSONObject_getInt(colorJSONObject, gdProjectStrings->TEXT_R);
        this->textG = JSONObject_getInt(colorJSONObject, gdProjectStrings->TEXT_G);
        this->textB = JSONObject_getInt(colorJSONObject, gdProjectStrings->TEXT_B);
        this->comment1 = JSONObject_getString(jsonObject, gdProjectStrings->COMMENT);
        if (JSONObject_has(jsonObject, gdProjectStrings->COMMENT2)) {
            this->comment2 = JSONObject_getString(jsonObject, gdProjectStrings->COMMENT2);
        } else {
            this->comment2 = StringUtil_getInstance()->NULL_STRING;
        }
}

GDCommentEvent* GDCommentEvent_new(const char* type, JSONObject* jsonObject) {
    GDCommentEvent* this = java_object_alloc(sizeof(GDCommentEvent), "GDCommentEvent");
    GDCommentEvent_init(this, type, jsonObject);
    return this;
}

