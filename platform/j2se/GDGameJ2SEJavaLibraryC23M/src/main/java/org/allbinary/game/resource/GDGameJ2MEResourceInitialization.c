// Generated Code Do Not Modify
#include "org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h"


JAVA_REFS_OF(GDGameJ2MEResourceInitialization, &GDGameResourceInitialization_refs, -1);



static void GDGameJ2MEResourceInitialization_staticInitBody(void) {
    GDGameResourceInitialization_staticInit();
}

void GDGameJ2MEResourceInitialization_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.resource.GDGameJ2MEResourceInitialization", GDGameJ2MEResourceInitialization_staticInitBody);
}

void GDGameJ2MEResourceInitialization_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameJ2MEResourceInitialization", "GDGameResourceInitialization");
    java_register_class_name("GDGameJ2MEResourceInitialization", "org.allbinary.game.resource.GDGameJ2MEResourceInitialization");
    java_register_method("GDGameJ2MEResourceInitialization", "<new>", (void*) GDGameJ2MEResourceInitialization_new);
    java_register_method("GDGameJ2MEResourceInitialization", "init", (void*) GDGameJ2MEResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEResourceInitialization", "init()", (void*) GDGameJ2MEResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEResourceInitialization", "init@1", (void*) GDGameJ2MEResourceInitialization_initMethod);
    registered = true;
}

void GDGameJ2MEResourceInitialization_init(GDGameJ2MEResourceInitialization* this) {
    GDGameJ2MEResourceInitialization_register();
    GDGameJ2MEResourceInitialization_staticInit();
    GDGameResourceInitialization_init(&this->base);
}

GDGameJ2MEResourceInitialization* GDGameJ2MEResourceInitialization_new(void) {
    GDGameJ2MEResourceInitialization* this = JAVA_NEW(GDGameJ2MEResourceInitialization);
    GDGameJ2MEResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameJ2MEResourceInitialization_initMethod(GDGameJ2MEResourceInitialization* this) {
        J_S(GDGameResourceInitialization_initMethod((&this->base)));
}

