// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/gdevelop/json/event/GDEvent.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.h"
#endif


static GDEventFactory* GDEventFactory_instance;



void GDEventFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDEventFactory_instance = GDEventFactory_new();
}

void GDEventFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDEventFactory", nullptr);
    java_register_method("GDEventFactory", "<new>", (void*) GDEventFactory_new);
    java_register_method("GDEventFactory", "create", (void*) GDEventFactory_create);
    java_register_method("GDEventFactory", "create(JSONObject|)", (void*) GDEventFactory_create);
    java_register_method("GDEventFactory", "create@2", (void*) GDEventFactory_create);
}

void GDEventFactory_init(GDEventFactory* this) {
    GDEventFactory_register();
    GDEventFactory_staticInit();
}

GDEventFactory* GDEventFactory_new(void) {
    GDEventFactory* this = java_object_alloc(sizeof(GDEventFactory), "GDEventFactory");
    GDEventFactory_init(this);
    return this;
}


GDEventFactory* GDEventFactory_getInstance(void) {
    GDEventFactory_staticInit();
        return (GDEventFactory_staticInit(), GDEventFactory_instance);
}


GDEvent* GDEventFactory_create(GDEventFactory* this, JSONObject* jsonObject) {
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        GDEventTypeFactory* eventTypeFactory = GDEventTypeFactory_getInstance();
        const char* type = JSONObject_getString(jsonObject, gdProjectStrings->TYPE);
        type = ({ void* c23_receiver = (void*) (eventTypeFactory); ((typeof(&GDEventTypeFactory_get)) java_virtual_method(c23_receiver, "get", "get(String|)", (void*) &GDEventTypeFactory_get))(c23_receiver, type); });
        if (type == eventTypeFactory->COMMENT) {
            return GDCommentEvent_new(type, jsonObject);
        } else if (type == eventTypeFactory->FOR_EACH) {
            return GDForEachEvent_new(type, jsonObject);
        } else if (type == eventTypeFactory->FOR_EACH_CHILD) {
            return GDForEachChildVariableEvent_new(type, jsonObject);
        } else if (type == eventTypeFactory->GROUP) {
            return GDGroupEvent_new(type, jsonObject);
        } else if (type == eventTypeFactory->LINK) {
            return GDLinkEvent_new(type, jsonObject);
        } else if (type == eventTypeFactory->REPEAT) {
            return GDRepeatEvent_new(type, jsonObject);
        } else if (type == eventTypeFactory->STANDARD) {
            return GDStandardEvent_new(type, jsonObject);
        } else if (type == eventTypeFactory->WHILE) {
            return GDWhileEvent_new(type, jsonObject);
        }
        return (GDEvent_staticInit(), GDEvent_NULL_GDEVENT);
}

