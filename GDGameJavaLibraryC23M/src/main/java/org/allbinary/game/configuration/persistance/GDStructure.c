// Generated Code Do Not Modify
#include "org/allbinary/game/configuration/persistance/GDStructure.h"


static GDStructure* GDStructure_instance;
JAVA_REFS_OF(GDStructure, nullptr, JAVA_FIELD_OFFSET(GDStructure, Size), -1);





static void GDStructure_staticInitBody(void) {
    J_S(J_SET(GDStructure_instance, J_X(GDStructure_new())));
}

void GDStructure_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.configuration.persistance.GDStructure", GDStructure_staticInitBody);
}

void GDStructure_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDStructure", nullptr);
    java_register_class_name("GDStructure", "org.allbinary.game.configuration.persistance.GDStructure");
    java_register_method("GDStructure", "<new>", (void*) GDStructure_new);
    java_register_method("GDStructure", "getJSONType", (void*) GDStructure_getJSONType);
    java_register_method("GDStructure", "getJSONType()", (void*) GDStructure_getJSONType);
    java_register_method("GDStructure", "getJSONType@1", (void*) GDStructure_getJSONType);
    java_register_method("GDStructure", "toJSONAsString", (void*) GDStructure_toJSONAsString);
    java_register_method("GDStructure", "toJSONAsString()", (void*) GDStructure_toJSONAsString);
    java_register_method("GDStructure", "toJSONAsString@1", (void*) GDStructure_toJSONAsString);
    registered = true;
}

static void GDStructure_initFields(GDStructure* this) {
    J_S(J_SET(this->Size, -1));
}

void GDStructure_init(GDStructure* this) {
    GDStructure_register();
    GDStructure_staticInit();
    GDStructure_initFields(this);
}

GDStructure* GDStructure_new(void) {
    GDStructure* this = JAVA_NEW(GDStructure);
    GDStructure_init(this);
    return this;
}


GDStructure* GDStructure_getInstance(void) {
    GDStructure_staticInit();
        return J_X(J_LS(GDStructure_staticInit(), GDStructure_instance));
}


int32_t GDStructure_getJSONType(GDStructure* this) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


const char* GDStructure_toJSONAsString(GDStructure* this) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}

