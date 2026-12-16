// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameStaticInitializerFactory.h"
#include "org/allbinary/game/resource/ResourceInitialization.h"
#include "org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h"
#if __has_include("org/allbinary/game/init/BasicBuildGameInitializerFactory.h")
#include "org/allbinary/game/init/BasicBuildGameInitializerFactory.h"
#endif
#if __has_include("org/allbinary/game/init/J2MEGDGameStaticInitializer.h")
#include "org/allbinary/game/init/J2MEGDGameStaticInitializer.h"
#endif
#if __has_include("org/allbinary/game/init/GDGameResourceInitialization.h")
#include "org/allbinary/game/init/GDGameResourceInitialization.h"
#endif
#if __has_include("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h")
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h"
#endif
#if __has_include("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h")
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
#endif
#if __has_include("org/allbinary/game/init/GameInitializationInterface.h")
#include "org/allbinary/game/init/GameInitializationInterface.h"
#endif


static GameInitializationInterface* GDGameStaticInitializerFactory_STATIC;


void GDGameStaticInitializerFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameStaticInitializerFactory_STATIC = J2MEGDGameStaticInitializer_new(((ResourceInitialization**) java_array_from(sizeof(ResourceInitialization*), sizeof((ResourceInitialization*[]){ GDGameJ2MEEarlyResourceInitialization_new(), GDGameResourceInitialization_new(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_new(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_new() }) / sizeof(ResourceInitialization*), (ResourceInitialization*[]){ GDGameJ2MEEarlyResourceInitialization_new(), GDGameResourceInitialization_new(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_new(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_new() })), 15);
}

void GDGameStaticInitializerFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameStaticInitializerFactory", "BasicBuildGameInitializerFactory");
    java_register_method("GDGameStaticInitializerFactory", "<new>", (void*) GDGameStaticInitializerFactory_new);
    java_register_method("GDGameStaticInitializerFactory", "getInstance", (void*) GDGameStaticInitializerFactory_getInstance);
    java_register_method("GDGameStaticInitializerFactory", "getInstance()", (void*) GDGameStaticInitializerFactory_getInstance);
    java_register_method("GDGameStaticInitializerFactory", "getInstance@1", (void*) GDGameStaticInitializerFactory_getInstance);
}

void GDGameStaticInitializerFactory_init(GDGameStaticInitializerFactory* this) {
    GDGameStaticInitializerFactory_register();
    GDGameStaticInitializerFactory_staticInit();
    BasicBuildGameInitializerFactory_init(&this->base);
}

GDGameStaticInitializerFactory* GDGameStaticInitializerFactory_new(void) {
    GDGameStaticInitializerFactory* this = java_object_alloc(sizeof(GDGameStaticInitializerFactory), "GDGameStaticInitializerFactory");
    GDGameStaticInitializerFactory_init(this);
    return this;
}


GameInitializationInterface* GDGameStaticInitializerFactory_getInstance(GDGameStaticInitializerFactory* this) {
        return (GDGameStaticInitializerFactory_staticInit(), GDGameStaticInitializerFactory_STATIC);
}

