// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h"
#include "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"


JAVA_REFS_OF(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization, &ResourceInitialization_refs, -1);




static void GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_staticInitBody(void) {
    ResourceInitialization_staticInit();
}

void GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_staticInitBody);
}

void GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "ResourceInitialization");
    java_register_class_name("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization");
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "<new>", (void*) GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_new);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "init", (void*) GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "init()", (void*) GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "init@1", (void*) GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_initMethod);
    registered = true;
}


void GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_init(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization* this) {
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_register();
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_staticInit();
    ResourceInitialization_init(&this->base);
}

GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization* GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_new(void) {
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization* this = JAVA_NEW(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization);
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_initMethod(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization* this) {
        J_VAR(FeaturedAnimationInterfaceFactoryInterfaceFactory*, featuredAnimationInterfaceFactoryInterfaceFactory, J_X(FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance()));
        J_S(({ void* c23_receiver = (void*) (featuredAnimationInterfaceFactoryInterfaceFactory); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, J_X(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_new(J_LS(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(), GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONS)))); }));
        J_S(({ void* c23_receiver = (void*) (featuredAnimationInterfaceFactoryInterfaceFactory); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, J_X(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new())); }));
}

