// Generated Code Do Not Modify
#include "org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h"


JAVA_REFS_OF(GDGameJ2MEEarlyResourceInitialization, &ResourceInitialization_refs, -1);



static void GDGameJ2MEEarlyResourceInitialization_staticInitBody(void) {
    ResourceInitialization_staticInit();
}

void GDGameJ2MEEarlyResourceInitialization_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization", GDGameJ2MEEarlyResourceInitialization_staticInitBody);
}

void GDGameJ2MEEarlyResourceInitialization_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameJ2MEEarlyResourceInitialization", "ResourceInitialization");
    java_register_class_name("GDGameJ2MEEarlyResourceInitialization", "org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization");
    java_register_method("GDGameJ2MEEarlyResourceInitialization", "<new>", (void*) GDGameJ2MEEarlyResourceInitialization_new);
    java_register_method("GDGameJ2MEEarlyResourceInitialization", "init", (void*) GDGameJ2MEEarlyResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEEarlyResourceInitialization", "init()", (void*) GDGameJ2MEEarlyResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEEarlyResourceInitialization", "init@1", (void*) GDGameJ2MEEarlyResourceInitialization_initMethod);
    registered = true;
}

void GDGameJ2MEEarlyResourceInitialization_init(GDGameJ2MEEarlyResourceInitialization* this) {
    GDGameJ2MEEarlyResourceInitialization_register();
    GDGameJ2MEEarlyResourceInitialization_staticInit();
    ResourceInitialization_init(&this->base);
}

GDGameJ2MEEarlyResourceInitialization* GDGameJ2MEEarlyResourceInitialization_new(void) {
    GDGameJ2MEEarlyResourceInitialization* this = JAVA_NEW(GDGameJ2MEEarlyResourceInitialization);
    GDGameJ2MEEarlyResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameJ2MEEarlyResourceInitialization_initMethod(GDGameJ2MEEarlyResourceInitialization* this) {
        J_S(Init_initMethod((void*) (&this->base)));
}

