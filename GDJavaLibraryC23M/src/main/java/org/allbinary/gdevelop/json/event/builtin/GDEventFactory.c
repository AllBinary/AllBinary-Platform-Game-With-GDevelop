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
JAVA_REFS_OF(GDEventFactory, nullptr, -1);




static void GDEventFactory_staticInitBody(void) {
    J_S(J_SET(GDEventFactory_instance, J_X(GDEventFactory_new())));
}

void GDEventFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.event.builtin.GDEventFactory", GDEventFactory_staticInitBody);
}

void GDEventFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDEventFactory", nullptr);
    java_register_class_name("GDEventFactory", "org.allbinary.gdevelop.json.event.builtin.GDEventFactory");
    java_register_method("GDEventFactory", "<new>", (void*) GDEventFactory_new);
    java_register_method("GDEventFactory", "create", (void*) GDEventFactory_create);
    java_register_method("GDEventFactory", "create(JSONObject|)", (void*) GDEventFactory_create);
    java_register_method("GDEventFactory", "create@2", (void*) GDEventFactory_create);
    registered = true;
}

void GDEventFactory_init(GDEventFactory* this) {
    GDEventFactory_register();
    GDEventFactory_staticInit();
}

GDEventFactory* GDEventFactory_new(void) {
    GDEventFactory* this = JAVA_NEW(GDEventFactory);
    GDEventFactory_init(this);
    return this;
}


GDEventFactory* GDEventFactory_getInstance(void) {
    GDEventFactory_staticInit();
        return J_X(J_LS(GDEventFactory_staticInit(), GDEventFactory_instance));
}


GDEvent* GDEventFactory_create(GDEventFactory* this, JSONObject* jsonObject) {
        J_VAR(GDProjectStrings*, gdProjectStrings, J_X(GDProjectStrings_getInstance()));
        J_VAR(GDEventTypeFactory*, eventTypeFactory, J_X(GDEventTypeFactory_getInstance()));
        J_VAR(const char*, type, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->TYPE)); })));
        if (J_X(java_string_equals("BuiltinCommonInstructions::JsCode", type))) {
            return J_X(J_X(GDEvent_new(type, jsonObject)));
        }
        J_S(J_SETV(type, J_X(({ void* c23_receiver = (void*) (eventTypeFactory); ((typeof(&GDEventTypeFactory_get)) java_virtual_method(c23_receiver, "get", "get(String|)", (void*) &GDEventTypeFactory_get))(c23_receiver, type); }))));
        if (J_X(type == J_F(eventTypeFactory->COMMENT))) {
            return J_X(J_X(GDCommentEvent_new(type, jsonObject)));
        } else if (J_X(type == J_F(eventTypeFactory->FOR_EACH))) {
            return J_X(J_X(GDForEachEvent_new(type, jsonObject)));
        } else if (J_X(type == J_F(eventTypeFactory->FOR_EACH_CHILD))) {
            return J_X(J_X(GDForEachChildVariableEvent_new(type, jsonObject)));
        } else if (J_X(type == J_F(eventTypeFactory->GROUP))) {
            return J_X(J_X(GDGroupEvent_new(type, jsonObject)));
        } else if (J_X(type == J_F(eventTypeFactory->LINK))) {
            return J_X(J_X(GDLinkEvent_new(type, jsonObject)));
        } else if (J_X(type == J_F(eventTypeFactory->REPEAT))) {
            return J_X(J_X(GDRepeatEvent_new(type, jsonObject)));
        } else if (J_X(type == J_F(eventTypeFactory->STANDARD))) {
            return J_X(J_X(GDStandardEvent_new(type, jsonObject)));
        } else if (J_X(type == J_F(eventTypeFactory->WHILE))) {
            return J_X(J_X(GDWhileEvent_new(type, jsonObject)));
        }
        return J_X(J_LS(GDEvent_staticInit(), GDEvent_NULL_GDEVENT));
}

