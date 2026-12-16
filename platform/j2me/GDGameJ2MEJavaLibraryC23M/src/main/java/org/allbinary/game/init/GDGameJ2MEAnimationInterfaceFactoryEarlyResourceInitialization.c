// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h"
#include "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"





void GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "ResourceInitialization");
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "<new>", (void*) GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_new);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "init", (void*) GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "init()", (void*) GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", "init@1", (void*) GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_initMethod);
}


void GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_init(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization* this) {
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_register();
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_staticInit();
    ResourceInitialization_init(&this->base);
}

GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization* GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_new(void) {
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization* this = java_object_alloc(sizeof(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization), "GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization");
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_initMethod(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization* this) {
        FeaturedAnimationInterfaceFactoryInterfaceFactory* featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        ({ void* c23_receiver = (void*) (featuredAnimationInterfaceFactoryInterfaceFactory); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_new((GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(), GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONS))); });
        ({ void* c23_receiver = (void*) (featuredAnimationInterfaceFactoryInterfaceFactory); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new()); });
}

