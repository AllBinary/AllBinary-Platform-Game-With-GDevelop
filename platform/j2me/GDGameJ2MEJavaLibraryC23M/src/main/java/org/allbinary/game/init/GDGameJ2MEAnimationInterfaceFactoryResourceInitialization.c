// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
#include "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h"
#if __has_include("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#endif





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
        ({ void* c23_receiver = (void*) (FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance()); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_createFactory()); });
        ({ void* c23_receiver = (void*) (FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance()); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_new((GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(), GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONS))); });
        ({ void* c23_receiver = (void*) (FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance()); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_new()); });
        ({ void* c23_receiver = (void*) (FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance()); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new()); });
}

