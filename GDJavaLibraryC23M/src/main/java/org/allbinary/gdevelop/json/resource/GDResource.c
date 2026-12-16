// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif




void GDResource_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDResource_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDResource", nullptr);
}

static void GDResource_initFields(GDResource* this) {
    
    
    
    
    
    
    
}


void GDResource_init(GDResource* this, const char* kind, JSONObject* jsonObject) {
    GDResource_register();
    GDResource_staticInit();
    GDResource_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->kind = kind;
        this->name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        this->metadata = JSONObject_getString(jsonObject, gdProjectStrings->METADATA);
        this->userAdded = JSONObject_getBoolean(jsonObject, gdProjectStrings->USER_ADDED);
        if (JSONObject_has(jsonObject, gdProjectStrings->ORIGIN)) {
            JSONObject* originJSONObject = JSONObject_getJSONObject(jsonObject, gdProjectStrings->ORIGIN);
            this->originName = JSONObject_getString(originJSONObject, gdProjectStrings->NAME);
            this->originIdentifier = JSONObject_getString(originJSONObject, gdProjectStrings->IDENTIFIER);
        } else {
            this->originName = StringUtil_getInstance()->NULL_STRING;
            this->originIdentifier = StringUtil_getInstance()->NULL_STRING;
        }
        this->fileAsString = JSONObject_getString(jsonObject, gdProjectStrings->FILE);
}

GDResource* GDResource_new(const char* kind, JSONObject* jsonObject) {
    GDResource* this = java_object_alloc(sizeof(GDResource), "GDResource");
    GDResource_init(this, kind, jsonObject);
    return this;
}

