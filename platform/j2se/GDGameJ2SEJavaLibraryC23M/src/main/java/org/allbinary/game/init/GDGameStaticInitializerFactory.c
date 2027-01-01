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
JAVA_REFS_OF(GDGameStaticInitializerFactory, &BasicBuildGameInitializerFactory_refs, -1);



static void GDGameStaticInitializerFactory_staticInitBody(void) {
    BasicBuildGameInitializerFactory_staticInit();
    J_S(J_SET(GDGameStaticInitializerFactory_STATIC, J_X(({ J2MEGDGameStaticInitializer_staticInit(); J2MEGDGameStaticInitializer_new(J_X(({ auto jo1 = J_X(J_X(GDGameJ2MEEarlyResourceInitialization_new())); auto jo2 = J_X(J_X(GDGameResourceInitialization_new())); auto jo3 = J_X(J_X(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_new())); ((ResourceInitialization**) JAVA_ARRAY_FROM(ResourceInitialization*, 4, (ResourceInitialization*[]){ jo1, jo2, jo3, J_X(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_new()) })); })), 15); }))));
}

void GDGameStaticInitializerFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDGameStaticInitializerFactory", GDGameStaticInitializerFactory_staticInitBody);
}

void GDGameStaticInitializerFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameStaticInitializerFactory", "BasicBuildGameInitializerFactory");
    java_register_class_name("GDGameStaticInitializerFactory", "org.allbinary.game.init.GDGameStaticInitializerFactory");
    java_register_method("GDGameStaticInitializerFactory", "<new>", (void*) GDGameStaticInitializerFactory_new);
    java_register_method("GDGameStaticInitializerFactory", "getInstance", (void*) GDGameStaticInitializerFactory_getInstance);
    java_register_method("GDGameStaticInitializerFactory", "getInstance()", (void*) GDGameStaticInitializerFactory_getInstance);
    java_register_method("GDGameStaticInitializerFactory", "getInstance@1", (void*) GDGameStaticInitializerFactory_getInstance);
    registered = true;
}

void GDGameStaticInitializerFactory_init(GDGameStaticInitializerFactory* this) {
    GDGameStaticInitializerFactory_register();
    GDGameStaticInitializerFactory_staticInit();
    BasicBuildGameInitializerFactory_init(&this->base);
}

GDGameStaticInitializerFactory* GDGameStaticInitializerFactory_new(void) {
    GDGameStaticInitializerFactory* this = JAVA_NEW(GDGameStaticInitializerFactory);
    GDGameStaticInitializerFactory_init(this);
    return this;
}


GameInitializationInterface* GDGameStaticInitializerFactory_getInstance(GDGameStaticInitializerFactory* this) {
        return J_X(J_LS(GDGameStaticInitializerFactory_staticInit(), GDGameStaticInitializerFactory_STATIC));
}

