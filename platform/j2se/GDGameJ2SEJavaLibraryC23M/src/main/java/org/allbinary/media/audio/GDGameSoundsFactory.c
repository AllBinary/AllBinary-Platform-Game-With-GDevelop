// Generated Code Do Not Modify
#include "org/allbinary/media/audio/GDGameSoundsFactory.h"
#include "org/allbinary/media/audio/SoundsFactoryInterface.h"
#if __has_include("org/allbinary/media/audio/GDGameSounds.h")
#include "org/allbinary/media/audio/GDGameSounds.h"
#endif


static SoundsFactoryInterface* GDGameSoundsFactory_STATIC;


void GDGameSoundsFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameSoundsFactory_STATIC = GDGameSounds_new();
}

void GDGameSoundsFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameSoundsFactory", nullptr);
    java_register_method("GDGameSoundsFactory", "<new>", (void*) GDGameSoundsFactory_new);
}

void GDGameSoundsFactory_init(GDGameSoundsFactory* this) {
    GDGameSoundsFactory_register();
    GDGameSoundsFactory_staticInit();
}

GDGameSoundsFactory* GDGameSoundsFactory_new(void) {
    GDGameSoundsFactory* this = java_object_alloc(sizeof(GDGameSoundsFactory), "GDGameSoundsFactory");
    GDGameSoundsFactory_init(this);
    return this;
}


SoundsFactoryInterface* GDGameSoundsFactory_getInstance(void) {
    GDGameSoundsFactory_staticInit();
        return (GDGameSoundsFactory_staticInit(), GDGameSoundsFactory_STATIC);
}

