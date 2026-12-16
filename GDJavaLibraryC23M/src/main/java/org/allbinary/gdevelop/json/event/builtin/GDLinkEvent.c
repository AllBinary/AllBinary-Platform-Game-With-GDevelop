// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif




void GDLinkEvent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDLinkEvent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDLinkEvent", "GDEvent");
}

static void GDLinkEvent_initFields(GDLinkEvent* this) {
    this->logUtil = LogUtil_getInstance();
    
    
    
    
    
    
}


void GDLinkEvent_init(GDLinkEvent* this, const char* type, JSONObject* jsonObject) {
    GDLinkEvent_register();
    GDLinkEvent_staticInit();
        GDEvent_init(&this->base, type, jsonObject);
        GDLinkEvent_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        GDIncludeConfigFactory* includeConfigFactory = GDIncludeConfigFactory_getInstance();
        JSONObject* includeJSONObject = JSONObject_getJSONObject(jsonObject, gdProjectStrings->INCLUDE);
        this->includeConfig = JSONObject_getInt(includeJSONObject, gdProjectStrings->INCLUDE_CONFIG);
        this->target = JSONObject_getString(jsonObject, gdProjectStrings->TARGET);
        if (this->includeConfig == includeConfigFactory->INCLUDE_ALL) {
            this->eventsGroupName = StringUtil_getInstance()->NULL_STRING;
        } else if (this->includeConfig == includeConfigFactory->INCLUDE_EVENTS_GROUP) {
            this->eventsGroupName = JSONObject_getString(includeJSONObject, gdProjectStrings->EVENTS_GROUP);
        } else {
            this->eventsGroupName = StringUtil_getInstance()->NULL_STRING;
            CommonStrings* commonStrings = CommonStrings_getInstance();
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, commonStrings->EXCEPTION, this, commonStrings->CONSTRUCTOR, java_exception_new("Exception", "")); });
        }
        this->includeStart = 0;
        this->includeEnd = 0;
        this->linkWasInvalid = false;
}

GDLinkEvent* GDLinkEvent_new(const char* type, JSONObject* jsonObject) {
    GDLinkEvent* this = java_object_alloc(sizeof(GDLinkEvent), "GDLinkEvent");
    GDLinkEvent_init(this, type, jsonObject);
    return this;
}

