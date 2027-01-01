// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameResourceInitialization.h"


JAVA_REFS_OF(GDGameResourceInitialization, &ResourceInitialization_refs, -1);




static void GDGameResourceInitialization_staticInitBody(void) {
    ResourceInitialization_staticInit();
}

void GDGameResourceInitialization_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDGameResourceInitialization", GDGameResourceInitialization_staticInitBody);
}

void GDGameResourceInitialization_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameResourceInitialization", "ResourceInitialization");
    java_register_class_name("GDGameResourceInitialization", "org.allbinary.game.init.GDGameResourceInitialization");
    java_register_method("GDGameResourceInitialization", "<new>", (void*) GDGameResourceInitialization_new);
    java_register_method("GDGameResourceInitialization", "init", (void*) GDGameResourceInitialization_initMethod);
    java_register_method("GDGameResourceInitialization", "init()", (void*) GDGameResourceInitialization_initMethod);
    java_register_method("GDGameResourceInitialization", "init@1", (void*) GDGameResourceInitialization_initMethod);
    registered = true;
}


void GDGameResourceInitialization_init(GDGameResourceInitialization* this) {
    GDGameResourceInitialization_register();
    GDGameResourceInitialization_staticInit();
    ResourceInitialization_init(&this->base);
}

GDGameResourceInitialization* GDGameResourceInitialization_new(void) {
    GDGameResourceInitialization* this = JAVA_NEW(GDGameResourceInitialization);
    GDGameResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameResourceInitialization_initMethod(GDGameResourceInitialization* this) {
        J_S(Init_initMethod((void*) (&this->base)));
}

