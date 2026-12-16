// Generated Code Do Not Modify
#include "org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h"




void GDGameJ2MEResourceInitialization_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameJ2MEResourceInitialization_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameJ2MEResourceInitialization", "GDGameResourceInitialization");
    java_register_method("GDGameJ2MEResourceInitialization", "<new>", (void*) GDGameJ2MEResourceInitialization_new);
    java_register_method("GDGameJ2MEResourceInitialization", "init", (void*) GDGameJ2MEResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEResourceInitialization", "init()", (void*) GDGameJ2MEResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEResourceInitialization", "init@1", (void*) GDGameJ2MEResourceInitialization_initMethod);
}

void GDGameJ2MEResourceInitialization_init(GDGameJ2MEResourceInitialization* this) {
    GDGameJ2MEResourceInitialization_register();
    GDGameJ2MEResourceInitialization_staticInit();
    GDGameResourceInitialization_init(&this->base);
}

GDGameJ2MEResourceInitialization* GDGameJ2MEResourceInitialization_new(void) {
    GDGameJ2MEResourceInitialization* this = java_object_alloc(sizeof(GDGameJ2MEResourceInitialization), "GDGameJ2MEResourceInitialization");
    GDGameJ2MEResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameJ2MEResourceInitialization_initMethod(GDGameJ2MEResourceInitialization* this) {
        GDGameResourceInitialization_initMethod((&this->base));
}

