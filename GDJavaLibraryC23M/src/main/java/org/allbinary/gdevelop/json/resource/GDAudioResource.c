// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDAudioResource.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif


JAVA_REFS_OF(GDAudioResource, &GDResource_refs, JAVA_FIELD_OFFSET(GDAudioResource, preloadAsSound), JAVA_FIELD_OFFSET(GDAudioResource, preloadAsMusic), -1);



static void GDAudioResource_staticInitBody(void) {
    GDResource_staticInit();
}

void GDAudioResource_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.resource.GDAudioResource", GDAudioResource_staticInitBody);
}

void GDAudioResource_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDAudioResource", "GDResource");
    java_register_class_name("GDAudioResource", "org.allbinary.gdevelop.json.resource.GDAudioResource");
    registered = true;
}

static void GDAudioResource_initFields(GDAudioResource* this) {
    
    
}


void GDAudioResource_init(GDAudioResource* this, const char* kind, JSONObject* jsonObject) {
    GDAudioResource_register();
    GDAudioResource_staticInit();
        J_S(GDResource_init(&this->base, kind, jsonObject));
        GDAudioResource_initFields(this);
        J_VAR(GDProjectStrings*, gdProjectStrings, J_X(GDProjectStrings_getInstance()));
        J_S(J_SET(this->preloadAsSound, J_X(J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->PRELOAD_AS_SOUND)); })) && J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, J_F(gdProjectStrings->PRELOAD_AS_SOUND)); })))));
        J_S(J_SET(this->preloadAsMusic, J_X(J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->PRELOAD_AS_MUSIC)); })) && J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, J_F(gdProjectStrings->PRELOAD_AS_MUSIC)); })))));
}

GDAudioResource* GDAudioResource_new(const char* kind, JSONObject* jsonObject) {
    GDAudioResource* this = JAVA_NEW(GDAudioResource);
    GDAudioResource_init(this, kind, jsonObject);
    return this;
}

