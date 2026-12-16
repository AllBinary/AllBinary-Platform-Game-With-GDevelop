// Generated Code Do Not Modify
#include "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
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


const char* GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS = "Image Animations";






static void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this);

void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "BaseResourceAnimationInterfaceFactoryInterfaceFactory");
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "init", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "init(int|)", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "init@2", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "initImageCache", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "initImageCache(ImageCache|int|)", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "initImageCache@3", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "isLoadingLevel", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "isLoadingLevel(int|)", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "isLoadingLevel@2", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature()", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "isFeature@1", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangles", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangles()", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles);
    java_register_method("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangles@1", (void*) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles);
}


void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_init(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this, const char* name) {
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_register();
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit();
        BaseResourceAnimationInterfaceFactoryInterfaceFactory_init(&this->base, name, ({ void* c23_receiver = (void*) (StdUtil_getInstance()); ((typeof(&StdUtil_createHashtable)) java_virtual_method(c23_receiver, "createHashtable", "createHashtable()", (void*) &StdUtil_createHashtable))(c23_receiver); }), ({ void* c23_receiver = (void*) (StdUtil_getInstance()); ((typeof(&StdUtil_createHashtable)) java_virtual_method(c23_receiver, "createHashtable", "createHashtable()", (void*) &StdUtil_createHashtable))(c23_receiver); }), ({ void* c23_receiver = (void*) (StdUtil_getInstance()); ((typeof(&StdUtil_createHashtable)) java_virtual_method(c23_receiver, "createHashtable", "createHashtable()", (void*) &StdUtil_createHashtable))(c23_receiver); }));
}

GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_new(const char* name) {
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this = java_object_alloc(sizeof(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory), "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory");
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_init(this, name);
    return this;
}


// throws Exception
void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        ((typeof(&GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache)) java_virtual_method(this, "initImageCache", "initImageCache(ImageCache|int|)", (void*) &GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache))(this, ImageCacheFactory_getInstance(), level);
}


// throws Exception
void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this, ImageCache* imageCache, int32_t level) {
        if (((typeof(&BaseResourceAnimationInterfaceFactoryInterfaceFactory_isInitialized)) java_virtual_method(this, "isInitialized", "isInitialized()", (void*) &BaseResourceAnimationInterfaceFactoryInterfaceFactory_isInitialized))((void*) this)) {
            return;
        }
        int32_t portion = 120;
        const char* loadingString = java_concat(((typeof(&BaseResourceAnimationInterfaceFactoryInterfaceFactory_toString)) java_virtual_method(this, "toString", "toString()", (void*) &BaseResourceAnimationInterfaceFactoryInterfaceFactory_toString))((void*) this), " Loading: ");
        int32_t index = 0;
        ProgressCanvas* progressCanvas = ProgressCanvasFactory_getInstance();
        ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, portion, java_concat(loadingString, java_string_of(index++))); });
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles(this);
        ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, portion, java_concat(loadingString, java_string_of(index++))); });
        BaseResourceAnimationInterfaceFactoryInterfaceFactory_initMethod((&this->base), level);
}


bool GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        if (level > 0 && level < (Integer_staticInit(), Integer_MAX_VALUE) - 100) {
            return true;
        } else {
            return BaseResourceAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel((&this->base), level);
        }
}


bool GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
        Features* features = Features_getInstance();
        if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, GraphicsFeatureFactory_getInstance()->IMAGE_GRAPHICS); }) && ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, GraphicsFeatureFactory_getInstance()->IMAGE_TO_ARRAY_GRAPHICS); }) && !({ void* c23_receiver = (void*) (features); ((typeof(&Features_isDefault)) java_virtual_method(c23_receiver, "isDefault", "isDefault(Feature|)", (void*) &Features_isDefault))(c23_receiver, OpenGLFeatureFactory_getInstance()->OPENGL); })) {
            return true;
        } else {
            return false;
        }
}


// throws Exception
static void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
}

