// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameResourceInitialization.h"





void GDGameResourceInitialization_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameResourceInitialization_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameResourceInitialization", "ResourceInitialization");
    java_register_method("GDGameResourceInitialization", "<new>", (void*) GDGameResourceInitialization_new);
    java_register_method("GDGameResourceInitialization", "init", (void*) GDGameResourceInitialization_initMethod);
    java_register_method("GDGameResourceInitialization", "init()", (void*) GDGameResourceInitialization_initMethod);
    java_register_method("GDGameResourceInitialization", "init@1", (void*) GDGameResourceInitialization_initMethod);
}


void GDGameResourceInitialization_init(GDGameResourceInitialization* this) {
    GDGameResourceInitialization_register();
    GDGameResourceInitialization_staticInit();
    ResourceInitialization_init(&this->base);
}

GDGameResourceInitialization* GDGameResourceInitialization_new(void) {
    GDGameResourceInitialization* this = java_object_alloc(sizeof(GDGameResourceInitialization), "GDGameResourceInitialization");
    GDGameResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameResourceInitialization_initMethod(GDGameResourceInitialization* this) {
        Init_initMethod((void*) (&this->base));
}

