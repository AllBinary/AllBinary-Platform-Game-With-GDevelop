// Generated Code Do Not Modify
#include "org/allbinary/media/audio/GDGameSoundsFactory.h"
#include "org/allbinary/media/audio/SoundsFactoryInterface.h"
#if __has_include("org/allbinary/media/audio/GDGameSounds.h")
#include "org/allbinary/media/audio/GDGameSounds.h"
#endif


static SoundsFactoryInterface* GDGameSoundsFactory_STATIC;
JAVA_REFS_OF(GDGameSoundsFactory, nullptr, -1);



static void GDGameSoundsFactory_staticInitBody(void) {
    J_S(J_SET(GDGameSoundsFactory_STATIC, J_X(GDGameSounds_new())));
}

void GDGameSoundsFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.media.audio.GDGameSoundsFactory", GDGameSoundsFactory_staticInitBody);
}

void GDGameSoundsFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameSoundsFactory", nullptr);
    java_register_class_name("GDGameSoundsFactory", "org.allbinary.media.audio.GDGameSoundsFactory");
    java_register_method("GDGameSoundsFactory", "<new>", (void*) GDGameSoundsFactory_new);
    registered = true;
}

void GDGameSoundsFactory_init(GDGameSoundsFactory* this) {
    GDGameSoundsFactory_register();
    GDGameSoundsFactory_staticInit();
}

GDGameSoundsFactory* GDGameSoundsFactory_new(void) {
    GDGameSoundsFactory* this = JAVA_NEW(GDGameSoundsFactory);
    GDGameSoundsFactory_init(this);
    return this;
}


SoundsFactoryInterface* GDGameSoundsFactory_getInstance(void) {
    GDGameSoundsFactory_staticInit();
        return J_X(J_LS(GDGameSoundsFactory_staticInit(), GDGameSoundsFactory_STATIC));
}

