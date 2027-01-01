// Generated Code Do Not Modify
#include "org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#include "org/allbinary/image/opengles/OpenGLImageCacheFactory.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h"
#if __has_include("org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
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


JAVA_REFS_OF(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, &GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_refs, -1);





static void GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInitBody(void) {
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit();
}

void GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInitBody);
}

void GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory");
    java_register_class_name("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory");
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "<new>", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init(int|)", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init@2", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature()", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature@1", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    registered = true;
}


void GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_init(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_register();
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit();
        J_S(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_init(&this->base, "OpenGL Image Animations"));
}

GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new(void) {
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this = JAVA_NEW(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_init(this);
    return this;
}


// throws Exception
void GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        J_S(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache((&this->base), J_X(OpenGLImageCacheFactory_getInstance()), level));
}


bool GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
        J_VAR(Features*, features, J_X(Features_getInstance()));
        if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_L(J_X(GraphicsFeatureFactory_getInstance())->IMAGE_GRAPHICS)); })) && J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_L(J_X(GraphicsFeatureFactory_getInstance())->IMAGE_TO_ARRAY_GRAPHICS)); }))) && J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isDefault)) java_virtual_method(c23_receiver, "isDefault", "isDefault(Feature|)", (void*) &Features_isDefault))(c23_receiver, J_L(J_X(OpenGLFeatureFactory_getInstance())->OPENGL)); })))) {
            return true;
        } else {
            return false;
        }
}

