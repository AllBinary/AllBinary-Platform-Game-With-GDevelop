// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
#include "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"





void GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "ResourceInitialization");
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "<new>", (void*) GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_new);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "init", (void*) GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "init()", (void*) GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "init@1", (void*) GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_initMethod);
}


void GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_init(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization* this) {
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_register();
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_staticInit();
    ResourceInitialization_init(&this->base);
}

GDGameJ2MEAnimationInterfaceFactoryResourceInitialization* GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_new(void) {
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization* this = java_object_alloc(sizeof(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization), "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization");
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_initMethod(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization* this) {
        FeaturedAnimationInterfaceFactoryInterfaceFactory* featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        ({ void* c23_receiver = (void*) (featuredAnimationInterfaceFactoryInterfaceFactory); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_new((GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(), GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS))); });
        ({ void* c23_receiver = (void*) (featuredAnimationInterfaceFactoryInterfaceFactory); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new()); });
}

