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






void GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory");
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "<new>", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init(int|)", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init@2", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature()", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature@1", (void*) GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
}


void GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_init(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_register();
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit();
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_init(&this->base, "OpenGL Image Animations");
}

GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new(void) {
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this = java_object_alloc(sizeof(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory), "GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory");
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_init(this);
    return this;
}


// throws Exception
void GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache((&this->base), OpenGLImageCacheFactory_getInstance(), level);
}


bool GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
        Features* features = Features_getInstance();
        if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, GraphicsFeatureFactory_getInstance()->IMAGE_GRAPHICS); }) && ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, GraphicsFeatureFactory_getInstance()->IMAGE_TO_ARRAY_GRAPHICS); }) && ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isDefault)) java_virtual_method(c23_receiver, "isDefault", "isDefault(Feature|)", (void*) &Features_isDefault))(c23_receiver, OpenGLFeatureFactory_getInstance()->OPENGL); })) {
            return true;
        } else {
            return false;
        }
}

