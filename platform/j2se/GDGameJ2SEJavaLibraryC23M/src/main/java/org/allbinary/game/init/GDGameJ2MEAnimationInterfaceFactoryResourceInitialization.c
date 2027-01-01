// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
#include "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"


JAVA_REFS_OF(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization, &ResourceInitialization_refs, -1);




static void GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_staticInitBody(void) {
    ResourceInitialization_staticInit();
}

void GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_staticInitBody);
}

void GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "ResourceInitialization");
    java_register_class_name("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization");
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "<new>", (void*) GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_new);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "init", (void*) GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "init()", (void*) GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_initMethod);
    java_register_method("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", "init@1", (void*) GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_initMethod);
    registered = true;
}


void GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_init(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization* this) {
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_register();
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_staticInit();
    ResourceInitialization_init(&this->base);
}

GDGameJ2MEAnimationInterfaceFactoryResourceInitialization* GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_new(void) {
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization* this = JAVA_NEW(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization);
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_init(this);
    return this;
}


// throws Exception
void GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_initMethod(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization* this) {
        J_VAR(FeaturedAnimationInterfaceFactoryInterfaceFactory*, featuredAnimationInterfaceFactoryInterfaceFactory, J_X(FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance()));
        J_S(({ void* c23_receiver = (void*) (featuredAnimationInterfaceFactoryInterfaceFactory); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, J_X(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_new(J_LS(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(), GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS)))); }));
        J_S(({ void* c23_receiver = (void*) (featuredAnimationInterfaceFactoryInterfaceFactory); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, J_X(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new())); }));
}

