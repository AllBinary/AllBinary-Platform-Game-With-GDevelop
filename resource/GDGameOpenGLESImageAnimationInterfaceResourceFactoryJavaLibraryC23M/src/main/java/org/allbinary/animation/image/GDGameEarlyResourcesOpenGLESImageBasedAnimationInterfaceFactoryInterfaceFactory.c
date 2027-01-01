// Generated Code Do Not Modify
#include "org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#include "org/allbinary/image/opengles/OpenGLImageCacheFactory.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h"
#if __has_include("org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h")
#include "org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h")
#include "org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h"
#endif
#if __has_include("org/allbinary/graphics/opengles/OpenGLFeatureFactory.h")
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#endif


JAVA_REFS_OF(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, &GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_refs, -1);





static void GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInitBody(void) {
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit();
}

void GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInitBody);
}

void GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory");
    java_register_class_name("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory");
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "<new>", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init(int|)", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init@2", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature()", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature@1", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    registered = true;
}


void GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_init(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_register();
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit();
        J_S(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init(&this->base, "Early OpenGL Image Animations"));
}

GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new(void) {
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this = JAVA_NEW(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_init(this);
    return this;
}


// throws Exception
void GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        J_S(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache((&this->base), J_X(OpenGLImageCacheFactory_getInstance()), level));
}


bool GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
        J_VAR(Features*, features, J_X(Features_getInstance()));
        if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_L(J_X(GraphicsFeatureFactory_getInstance())->IMAGE_GRAPHICS)); })) && J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_L(J_X(GraphicsFeatureFactory_getInstance())->IMAGE_TO_ARRAY_GRAPHICS)); }))) && J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isDefault)) java_virtual_method(c23_receiver, "isDefault", "isDefault(Feature|)", (void*) &Features_isDefault))(c23_receiver, J_L(J_X(OpenGLFeatureFactory_getInstance())->OPENGL)); })))) {
            return true;
        } else {
            return false;
        }
}

