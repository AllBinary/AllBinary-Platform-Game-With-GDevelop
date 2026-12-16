// Generated Code Do Not Modify
#include "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/game/resource/ResourceLoadingLevelFactory.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h"
#include "org/allbinary/image/ImageCache.h"
#include "org/allbinary/image/ImageCacheFactory.h"
#include "org/allbinary/logic/StdUtil.h"
#if __has_include("org/allbinary/logic/StdUtil.h")
#include "org/allbinary/logic/StdUtil.h"
#endif
#if __has_include("org/allbinary/logic/StdUtil.h")
#include "org/allbinary/logic/StdUtil.h"
#endif
#if __has_include("org/allbinary/logic/StdUtil.h")
#include "org/allbinary/logic/StdUtil.h"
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
#if __has_include("org/allbinary/game/resource/ResourceLoadingLevelFactory.h")
#include "org/allbinary/game/resource/ResourceLoadingLevelFactory.h"
#endif


const char* GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONS = "Early Image Animations";






static void GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* this);

void GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "BaseResourceAnimationInterfaceFactoryInterfaceFactory");
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "init", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "init(int|)", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "init@2", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "initImageCache", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "initImageCache(ImageCache|int|)", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "initImageCache@3", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature()", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature@1", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isLoadingLevel", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isLoadingLevel(int|)", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isLoadingLevel@2", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangles", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangles()", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles);
    java_register_method("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangles@1", (void*) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles);
}


void GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* this, const char* name) {
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_register();
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit();
        BaseResourceAnimationInterfaceFactoryInterfaceFactory_init(&this->base, name, ({ void* c23_receiver = (void*) (StdUtil_getInstance()); ((typeof(&StdUtil_createHashtable)) java_virtual_method(c23_receiver, "createHashtable", "createHashtable()", (void*) &StdUtil_createHashtable))(c23_receiver); }), ({ void* c23_receiver = (void*) (StdUtil_getInstance()); ((typeof(&StdUtil_createHashtable)) java_virtual_method(c23_receiver, "createHashtable", "createHashtable()", (void*) &StdUtil_createHashtable))(c23_receiver); }), ({ void* c23_receiver = (void*) (StdUtil_getInstance()); ((typeof(&StdUtil_createHashtable)) java_virtual_method(c23_receiver, "createHashtable", "createHashtable()", (void*) &StdUtil_createHashtable))(c23_receiver); }));
}

GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_new(const char* name) {
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* this = java_object_alloc(sizeof(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory), "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory");
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init(this, name);
    return this;
}


// throws Exception
void GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        ((typeof(&GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache)) java_virtual_method(this, "initImageCache", "initImageCache(ImageCache|int|)", (void*) &GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache))(this, ImageCacheFactory_getInstance(), level);
}


// throws Exception
void GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* this, ImageCache* imageCache, int32_t level) {
        if (((typeof(&BaseResourceAnimationInterfaceFactoryInterfaceFactory_isInitialized)) java_virtual_method(this, "isInitialized", "isInitialized()", (void*) &BaseResourceAnimationInterfaceFactoryInterfaceFactory_isInitialized))((void*) this)) {
            return;
        }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory_initMethod((&this->base), level);
}


bool GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
        Features* features = Features_getInstance();
        if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, GraphicsFeatureFactory_getInstance()->IMAGE_GRAPHICS); }) && ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, GraphicsFeatureFactory_getInstance()->IMAGE_TO_ARRAY_GRAPHICS); }) && !({ void* c23_receiver = (void*) (features); ((typeof(&Features_isDefault)) java_virtual_method(c23_receiver, "isDefault", "isDefault(Feature|)", (void*) &Features_isDefault))(c23_receiver, OpenGLFeatureFactory_getInstance()->OPENGL); })) {
            return true;
        } else {
            return false;
        }
}


bool GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        if (level == ({ void* c23_receiver = (void*) (ResourceLoadingLevelFactory_getInstance()->LOAD_EARLY); ((typeof(&ResourceLoadingLevel_getLevel)) java_virtual_method(c23_receiver, "getLevel", "getLevel()", (void*) &ResourceLoadingLevel_getLevel))(c23_receiver); })) {
            return true;
        } else {
            return BaseResourceAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel((&this->base), level);
        }
}


// throws Exception
static void GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
}

