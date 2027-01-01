// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDImageResource.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif


JAVA_REFS_OF(GDImageResource, &GDResource_refs, JAVA_FIELD_OFFSET(GDImageResource, smooth), -1);



static void GDImageResource_staticInitBody(void) {
    GDResource_staticInit();
}

void GDImageResource_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.resource.GDImageResource", GDImageResource_staticInitBody);
}

void GDImageResource_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDImageResource", "GDResource");
    java_register_class_name("GDImageResource", "org.allbinary.gdevelop.json.resource.GDImageResource");
    registered = true;
}

static void GDImageResource_initFields(GDImageResource* this) {
    
}


void GDImageResource_init(GDImageResource* this, const char* kind, JSONObject* jsonObject) {
    GDImageResource_register();
    GDImageResource_staticInit();
        J_S(GDResource_init(&this->base, kind, jsonObject));
        GDImageResource_initFields(this);
        J_VAR(GDProjectStrings*, gdProjectStrings, J_X(GDProjectStrings_getInstance()));
        J_S(J_SET(this->smooth, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_optBoolean3)) java_virtual_method(c23_receiver, "optBoolean@3", "optBoolean(String|boolean|)", (void*) &JSONObject_optBoolean3))(c23_receiver, J_F(gdProjectStrings->SMOOTHED), false); }))));
}

GDImageResource* GDImageResource_new(const char* kind, JSONObject* jsonObject) {
    GDImageResource* this = JAVA_NEW(GDImageResource);
    GDImageResource_init(this, kind, jsonObject);
    return this;
}

