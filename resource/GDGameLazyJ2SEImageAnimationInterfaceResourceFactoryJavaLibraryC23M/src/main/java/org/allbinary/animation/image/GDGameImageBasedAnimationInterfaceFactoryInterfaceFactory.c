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
JAVA_REFS_OF(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, &BaseResourceAnimationInterfaceFactoryInterfaceFactory_refs, -1);







static void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this);

static void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInitBody(void) {
    BaseResourceAnimationInterfaceFactoryInterfaceFactory_staticInit();
}

void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInitBody);
}

void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "BaseResourceAnimationInterfaceFactoryInterfaceFactory");
    java_register_class_name("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory");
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
    registered = true;
}


void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_init(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this, const char* name) {
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_register();
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_staticInit();
        J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(StdUtil_getInstance())); ((typeof(&StdUtil_createHashtable)) java_virtual_method(c23_receiver, "createHashtable", "createHashtable()", (void*) &StdUtil_createHashtable))(c23_receiver); }))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(StdUtil_getInstance())); ((typeof(&StdUtil_createHashtable)) java_virtual_method(c23_receiver, "createHashtable", "createHashtable()", (void*) &StdUtil_createHashtable))(c23_receiver); }))); BaseResourceAnimationInterfaceFactoryInterfaceFactory_init(&this->base, name, jo1, jo2, J_X(({ void* c23_receiver = (void*) (J_X(StdUtil_getInstance())); ((typeof(&StdUtil_createHashtable)) java_virtual_method(c23_receiver, "createHashtable", "createHashtable()", (void*) &StdUtil_createHashtable))(c23_receiver); }))); }));
}

GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_new(const char* name) {
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this = JAVA_NEW(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory);
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_init(this, name);
    return this;
}


// throws Exception
void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initMethod(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        J_S(((typeof(&GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache)) java_virtual_method(this, "initImageCache", "initImageCache(ImageCache|int|)", (void*) &GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache))(this, J_X(ImageCacheFactory_getInstance()), level));
}


// throws Exception
void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_initImageCache(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this, ImageCache* imageCache, int32_t level) {
        if (J_X(((typeof(&BaseResourceAnimationInterfaceFactoryInterfaceFactory_isInitialized)) java_virtual_method(this, "isInitialized", "isInitialized()", (void*) &BaseResourceAnimationInterfaceFactoryInterfaceFactory_isInitialized))((void*) this))) {
            return;
        }
        int32_t portion = 120;
        J_VAR(const char*, loadingString, J_X(java_concat(J_X(((typeof(&BaseResourceAnimationInterfaceFactoryInterfaceFactory_toString)) java_virtual_method(this, "toString", "toString()", (void*) &BaseResourceAnimationInterfaceFactoryInterfaceFactory_toString))((void*) this)), " Loading: ")));
        int32_t index = 0;
        J_VAR(ProgressCanvas*, progressCanvas, J_X(ProgressCanvasFactory_getInstance()));
        J_S(({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, portion, J_X(java_concat(loadingString, java_string_of(index++)))); }));
        J_S(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles(this));
        J_S(({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, portion, J_X(java_concat(loadingString, java_string_of(index++)))); }));
        J_S(BaseResourceAnimationInterfaceFactoryInterfaceFactory_initMethod((&this->base), level));
}


bool GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this, int32_t level) {
        if (J_X(level > 0 && J_X(level < J_X(J_X((Integer_staticInit(), Integer_MAX_VALUE)) - 100)))) {
            return true;
        } else {
            return J_X(J_X(BaseResourceAnimationInterfaceFactoryInterfaceFactory_isLoadingLevel((&this->base), level)));
        }
}


bool GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_isFeature(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
        J_VAR(Features*, features, J_X(Features_getInstance()));
        if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_L(J_X(GraphicsFeatureFactory_getInstance())->IMAGE_GRAPHICS)); })) && J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_L(J_X(GraphicsFeatureFactory_getInstance())->IMAGE_TO_ARRAY_GRAPHICS)); }))) && J_X(!J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isDefault)) java_virtual_method(c23_receiver, "isDefault", "isDefault(Feature|)", (void*) &Features_isDefault))(c23_receiver, J_L(J_X(OpenGLFeatureFactory_getInstance())->OPENGL)); }))))) {
            return true;
        } else {
            return false;
        }
}


// throws Exception
static void GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_addRectangles(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* this) {
}

