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






void GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory");
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "<new>", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init(int|)", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "init@2", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature()", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature@1", (void*) GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
}


void GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_init(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_register();
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit();
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init(&this->base, "Early OpenGL Image Animations");
}

GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_new(void) {
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this = java_object_alloc(sizeof(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory), "GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory");
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_init(this);
    return this;
}


// throws Exception
void GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache((&this->base), OpenGLImageCacheFactory_getInstance(), level);
}


bool GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
        Features* features = Features_getInstance();
        if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, GraphicsFeatureFactory_getInstance()->IMAGE_GRAPHICS); }) && ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, GraphicsFeatureFactory_getInstance()->IMAGE_TO_ARRAY_GRAPHICS); }) && ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isDefault)) java_virtual_method(c23_receiver, "isDefault", "isDefault(Feature|)", (void*) &Features_isDefault))(c23_receiver, OpenGLFeatureFactory_getInstance()->OPENGL); })) {
            return true;
        } else {
            return false;
        }
}

