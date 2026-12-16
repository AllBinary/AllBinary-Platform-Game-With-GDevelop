// Generated Code Do Not Modify
#include "org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h"




void GDGameJ2MEEarlyResourceInitialization_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameJ2MEEarlyResourceInitialization_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameJ2MEEarlyResourceInitialization", "ResourceInitialization");
    java_register_method("GDGameJ2MEEarlyResourceInitialization", "<new>", (void*) GDGameJ2MEEarlyResourceInitialization_new);
    java_register_method("GDGameJ2MEEarlyResourceInitialization", "init", (void*) GDGameJ2MEEarlyResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEEarlyResourceInitialization", "init()", (void*) GDGameJ2MEEarlyResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEEarlyResourceInitialization", "init@1", (void*) GDGameJ2MEEarlyResourceInitialization_initMethod);
}

void GDGameJ2MEEarlyResourceInitialization_init(GDGameJ2MEEarlyResourceInitialization* this) {
    GDGameJ2MEEarlyResourceInitialization_register();
    GDGameJ2MEEarlyResourceInitialization_staticInit();
    ResourceInitialization_init(&this->base);
}

GDGameJ2MEEarlyResourceInitialization* GDGameJ2MEEarlyResourceInitialization_new(void) {
    GDGameJ2MEEarlyResourceInitialization* this = java_object_alloc(sizeof(GDGameJ2MEEarlyResourceInitialization), "GDGameJ2MEEarlyResourceInitialization");
    GDGameJ2MEEarlyResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameJ2MEEarlyResourceInitialization_initMethod(GDGameJ2MEEarlyResourceInitialization* this) {
        Init_initMethod((void*) (&this->base));
}

