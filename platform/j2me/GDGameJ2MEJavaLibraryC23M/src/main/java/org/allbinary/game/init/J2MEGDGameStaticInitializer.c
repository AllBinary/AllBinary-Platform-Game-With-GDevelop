// Generated Code Do Not Modify
#include "org/allbinary/game/init/J2MEGDGameStaticInitializer.h"
#include "org/allbinary/game/resource/ResourceInitialization.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#include "javax/microedition/lcdui/CommandListener.h"
#include "org/allbinary/game/configuration/GDGameGameFeatures.h"
#include "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h"
#if __has_include("org/allbinary/game/init/GDGameStaticInitializer.h")
#include "org/allbinary/game/init/GDGameStaticInitializer.h"
#endif
#if __has_include("org/allbinary/game/init/ProgressCanvas.h")
#include "org/allbinary/game/init/ProgressCanvas.h"
#endif
#if __has_include("org/allbinary/game/resource/ProgressCanvas.h")
#include "org/allbinary/game/resource/ProgressCanvas.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h")
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h"
#endif
#if __has_include("javax/microedition/lcdui/ProgressCanvas.h")
#include "javax/microedition/lcdui/ProgressCanvas.h"
#endif
#if __has_include("org/allbinary/game/configuration/ProgressCanvas.h")
#include "org/allbinary/game/configuration/ProgressCanvas.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/ProgressCanvas.h")
#include "org/allbinary/logic/system/security/licensing/ProgressCanvas.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h")
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h"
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
    java_register_method("J2MEGDGameStaticInitializer", "initKey", (void*) J2MEGDGameStaticInitializer_initKey);
    java_register_method("J2MEGDGameStaticInitializer", "initKey(int|)", (void*) J2MEGDGameStaticInitializer_initKey);
    java_register_method("J2MEGDGameStaticInitializer", "initKey@2", (void*) J2MEGDGameStaticInitializer_initKey);
    java_register_method("J2MEGDGameStaticInitializer", "init", (void*) J2MEGDGameStaticInitializer_initMethod);
    java_register_method("J2MEGDGameStaticInitializer", "init(AbeClientInformationInterface|CommandListener|int|)", (void*) J2MEGDGameStaticInitializer_initMethod);
    java_register_method("J2MEGDGameStaticInitializer", "init@4", (void*) J2MEGDGameStaticInitializer_initMethod);
    java_register_method("J2MEGDGameStaticInitializer", "setPlatformGameInitialized", (void*) J2MEGDGameStaticInitializer_setPlatformGameInitialized);
    java_register_method("J2MEGDGameStaticInitializer", "setPlatformGameInitialized(boolean|)", (void*) J2MEGDGameStaticInitializer_setPlatformGameInitialized);
    java_register_method("J2MEGDGameStaticInitializer", "setPlatformGameInitialized@2", (void*) J2MEGDGameStaticInitializer_setPlatformGameInitialized);
    java_register_method("J2MEGDGameStaticInitializer", "isPlatformGameInitialized", (void*) J2MEGDGameStaticInitializer_isPlatformGameInitialized);
    java_register_method("J2MEGDGameStaticInitializer", "isPlatformGameInitialized()", (void*) J2MEGDGameStaticInitializer_isPlatformGameInitialized);
    java_register_method("J2MEGDGameStaticInitializer", "isPlatformGameInitialized@1", (void*) J2MEGDGameStaticInitializer_isPlatformGameInitialized);
}

static void J2MEGDGameStaticInitializer_initFields(J2MEGDGameStaticInitializer* this) {
    
}


void J2MEGDGameStaticInitializer_init(J2MEGDGameStaticInitializer* this, ResourceInitialization** resourceInitializationArray, int32_t portion) {
    J2MEGDGameStaticInitializer_register();
    J2MEGDGameStaticInitializer_staticInit();
        GDGameStaticInitializer_init(&this->base, resourceInitializationArray, portion);
        J2MEGDGameStaticInitializer_initFields(this);
}

J2MEGDGameStaticInitializer* J2MEGDGameStaticInitializer_new(ResourceInitialization** resourceInitializationArray, int32_t portion) {
    J2MEGDGameStaticInitializer* this = java_object_alloc(sizeof(J2MEGDGameStaticInitializer), "J2MEGDGameStaticInitializer");
    J2MEGDGameStaticInitializer_init(this, resourceInitializationArray, portion);
    return this;
}


// throws Exception
void J2MEGDGameStaticInitializer_initKey(J2MEGDGameStaticInitializer* this, int32_t portion) {
        BaseGameInitialization_initKey((void*) (&this->base), portion);
}


// throws Exception
void J2MEGDGameStaticInitializer_initMethod(J2MEGDGameStaticInitializer* this, AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, int32_t level) {
        CommonGameInitialization_initMethod((void*) (&this->base), abeClientInformation, commandListener, level);
        if (((typeof(&J2MEGDGameStaticInitializer_isPlatformGameInitialized)) java_virtual_method(this, "isPlatformGameInitialized", "isPlatformGameInitialized()", (void*) &J2MEGDGameStaticInitializer_isPlatformGameInitialized))(this)) {
            return;
        }
        ((typeof(&J2MEGDGameStaticInitializer_setPlatformGameInitialized)) java_virtual_method(this, "setPlatformGameInitialized", "setPlatformGameInitialized(boolean|)", (void*) &J2MEGDGameStaticInitializer_setPlatformGameInitialized))(this, true);
        ({ void* c23_receiver = (void*) (ProgressCanvasFactory_getInstance()); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, 50, "Game Options"); });
        ({ void* c23_receiver = (void*) (GDGameGameFeatures_new()); ((typeof(&GDGameGameFeatures_initMethod)) java_virtual_method(c23_receiver, "init", "init()", (void*) &GDGameGameFeatures_initMethod))(c23_receiver); });
}


void J2MEGDGameStaticInitializer_setPlatformGameInitialized(J2MEGDGameStaticInitializer* this, bool platformGameInitialized) {
        this->platformGameInitialized = platformGameInitialized;
}


bool J2MEGDGameStaticInitializer_isPlatformGameInitialized(J2MEGDGameStaticInitializer* this) {
        return this->platformGameInitialized;
}

