// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameStaticInitializer.h"
#include "org/allbinary/game/resource/ResourceInitialization.h"
#if __has_include("org/allbinary/game/init/CommonGameInitialization.h")
#include "org/allbinary/game/init/CommonGameInitialization.h"
#endif





void GDGameStaticInitializer_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameStaticInitializer_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameStaticInitializer", "CommonGameInitialization");
    java_register_method("GDGameStaticInitializer", "initGame", (void*) GDGameStaticInitializer_initGame);
    java_register_method("GDGameStaticInitializer", "initGame()", (void*) GDGameStaticInitializer_initGame);
    java_register_method("GDGameStaticInitializer", "initGame@1", (void*) GDGameStaticInitializer_initGame);
}


void GDGameStaticInitializer_init(GDGameStaticInitializer* this, ResourceInitialization** resourceInitializationArray, int32_t portion) {
    GDGameStaticInitializer_register();
    GDGameStaticInitializer_staticInit();
        CommonGameInitialization_init(&this->base, resourceInitializationArray, portion);
}

GDGameStaticInitializer* GDGameStaticInitializer_new(ResourceInitialization** resourceInitializationArray, int32_t portion) {
    GDGameStaticInitializer* this = java_object_alloc(sizeof(GDGameStaticInitializer), "GDGameStaticInitializer");
    GDGameStaticInitializer_init(this, resourceInitializationArray, portion);
    return this;
}


// throws Exception
void GDGameStaticInitializer_initGame(GDGameStaticInitializer* this) {
}

