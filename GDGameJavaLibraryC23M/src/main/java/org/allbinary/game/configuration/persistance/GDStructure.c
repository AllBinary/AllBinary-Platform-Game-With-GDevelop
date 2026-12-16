// Generated Code Do Not Modify
#include "org/allbinary/game/configuration/persistance/GDStructure.h"


static GDStructure* GDStructure_instance;




void GDStructure_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDStructure_instance = GDStructure_new();
}

void GDStructure_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDStructure", nullptr);
    java_register_method("GDStructure", "<new>", (void*) GDStructure_new);
    java_register_method("GDStructure", "getJSONType", (void*) GDStructure_getJSONType);
    java_register_method("GDStructure", "getJSONType()", (void*) GDStructure_getJSONType);
    java_register_method("GDStructure", "getJSONType@1", (void*) GDStructure_getJSONType);
    java_register_method("GDStructure", "toJSONAsString", (void*) GDStructure_toJSONAsString);
    java_register_method("GDStructure", "toJSONAsString()", (void*) GDStructure_toJSONAsString);
    java_register_method("GDStructure", "toJSONAsString@1", (void*) GDStructure_toJSONAsString);
}

static void GDStructure_initFields(GDStructure* this) {
    this->Size = -1;
}

void GDStructure_init(GDStructure* this) {
    GDStructure_register();
    GDStructure_staticInit();
    GDStructure_initFields(this);
}

GDStructure* GDStructure_new(void) {
    GDStructure* this = java_object_alloc(sizeof(GDStructure), "GDStructure");
    GDStructure_init(this);
    return this;
}


GDStructure* GDStructure_getInstance(void) {
    GDStructure_staticInit();
        return (GDStructure_staticInit(), GDStructure_instance);
}


int32_t GDStructure_getJSONType(GDStructure* this) {
        java_throw(java_exception_new("RuntimeException", ""));
}


const char* GDStructure_toJSONAsString(GDStructure* this) {
        java_throw(java_exception_new("RuntimeException", ""));
}

