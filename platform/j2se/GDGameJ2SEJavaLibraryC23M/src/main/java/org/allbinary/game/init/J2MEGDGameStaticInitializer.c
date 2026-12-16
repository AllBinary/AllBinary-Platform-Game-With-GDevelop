// Generated Code Do Not Modify
#include "org/allbinary/game/init/J2MEGDGameStaticInitializer.h"
#include "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/game/resource/ResourceInitialization.h"
#if __has_include("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#endif





void J2MEGDGameStaticInitializer_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void J2MEGDGameStaticInitializer_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("J2MEGDGameStaticInitializer", "GDGameStaticInitializer");
    java_register_method("J2MEGDGameStaticInitializer", "initFeatureResources", (void*) J2MEGDGameStaticInitializer_initFeatureResources);
    java_register_method("J2MEGDGameStaticInitializer", "initFeatureResources()", (void*) J2MEGDGameStaticInitializer_initFeatureResources);
    java_register_method("J2MEGDGameStaticInitializer", "initFeatureResources@1", (void*) J2MEGDGameStaticInitializer_initFeatureResources);
}


void J2MEGDGameStaticInitializer_init(J2MEGDGameStaticInitializer* this, ResourceInitialization** resourceInitializationArray, int32_t portion) {
    J2MEGDGameStaticInitializer_register();
    J2MEGDGameStaticInitializer_staticInit();
        GDGameStaticInitializer_init(&this->base, resourceInitializationArray, portion);
}

J2MEGDGameStaticInitializer* J2MEGDGameStaticInitializer_new(ResourceInitialization** resourceInitializationArray, int32_t portion) {
    J2MEGDGameStaticInitializer* this = java_object_alloc(sizeof(J2MEGDGameStaticInitializer), "J2MEGDGameStaticInitializer");
    J2MEGDGameStaticInitializer_init(this, resourceInitializationArray, portion);
    return this;
}


// throws Exception
void J2MEGDGameStaticInitializer_initFeatureResources(J2MEGDGameStaticInitializer* this) {
        ({ void* c23_receiver = (void*) (FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance()); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_new((GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(), GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS))); });
}

