// Generated Code Do Not Modify
#include "org/allbinary/game/init/J2MEGDGameStaticInitializer.h"
#include "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/game/resource/ResourceInitialization.h"
#if __has_include("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#endif


JAVA_REFS_OF(J2MEGDGameStaticInitializer, &GDGameStaticInitializer_refs, -1);




static void J2MEGDGameStaticInitializer_staticInitBody(void) {
    GDGameStaticInitializer_staticInit();
}

void J2MEGDGameStaticInitializer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.J2MEGDGameStaticInitializer", J2MEGDGameStaticInitializer_staticInitBody);
}

void J2MEGDGameStaticInitializer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("J2MEGDGameStaticInitializer", "GDGameStaticInitializer");
    java_register_class_name("J2MEGDGameStaticInitializer", "org.allbinary.game.init.J2MEGDGameStaticInitializer");
    java_register_method("J2MEGDGameStaticInitializer", "initFeatureResources", (void*) J2MEGDGameStaticInitializer_initFeatureResources);
    java_register_method("J2MEGDGameStaticInitializer", "initFeatureResources()", (void*) J2MEGDGameStaticInitializer_initFeatureResources);
    java_register_method("J2MEGDGameStaticInitializer", "initFeatureResources@1", (void*) J2MEGDGameStaticInitializer_initFeatureResources);
    registered = true;
}


void J2MEGDGameStaticInitializer_init(J2MEGDGameStaticInitializer* this, ResourceInitialization** resourceInitializationArray, int32_t portion) {
    J2MEGDGameStaticInitializer_register();
    J2MEGDGameStaticInitializer_staticInit();
        J_S(GDGameStaticInitializer_init(&this->base, resourceInitializationArray, portion));
}

J2MEGDGameStaticInitializer* J2MEGDGameStaticInitializer_new(ResourceInitialization** resourceInitializationArray, int32_t portion) {
    J2MEGDGameStaticInitializer* this = JAVA_NEW(J2MEGDGameStaticInitializer);
    J2MEGDGameStaticInitializer_init(this, resourceInitializationArray, portion);
    return this;
}


// throws Exception
void J2MEGDGameStaticInitializer_initFeatureResources(J2MEGDGameStaticInitializer* this) {
        J_S(({ auto jo1 = J_X(J_X(FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance())); ({ void* c23_receiver = (void*) (jo1); ((typeof(&FeaturedResourceFactory_add)) java_virtual_method(c23_receiver, "add", "add(GameFeatureControlledInterface|)", (void*) &FeaturedResourceFactory_add))(c23_receiver, J_X(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_new(J_LS(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(), GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS)))); }); }));
}

