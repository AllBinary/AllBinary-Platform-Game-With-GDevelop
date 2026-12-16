// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/media/ScaleProperties.h"
#if __has_include("org/allbinary/game/layer/GDPrimitiveDrawing.h")
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
#endif






void GDPrimitiveDrawingAnimationFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDPrimitiveDrawingAnimationFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDPrimitiveDrawingAnimationFactory", nullptr);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "<new>", (void*) GDPrimitiveDrawingAnimationFactory_new);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstance", (void*) GDPrimitiveDrawingAnimationFactory_getInstance);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstance(int|)", (void*) GDPrimitiveDrawingAnimationFactory_getInstance);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstance@2", (void*) GDPrimitiveDrawingAnimationFactory_getInstance);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstanceAnimation", (void*) GDPrimitiveDrawingAnimationFactory_getInstanceAnimation);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstanceAnimation(Animation|)", (void*) GDPrimitiveDrawingAnimationFactory_getInstanceAnimation);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstanceAnimation@2", (void*) GDPrimitiveDrawingAnimationFactory_getInstanceAnimation);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "setInitialScale", (void*) GDPrimitiveDrawingAnimationFactory_setInitialScale);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "setInitialScale(ScaleProperties|)", (void*) GDPrimitiveDrawingAnimationFactory_setInitialScale);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "setInitialScale@2", (void*) GDPrimitiveDrawingAnimationFactory_setInitialScale);
}

void GDPrimitiveDrawingAnimationFactory_init(GDPrimitiveDrawingAnimationFactory* this) {
    GDPrimitiveDrawingAnimationFactory_register();
    GDPrimitiveDrawingAnimationFactory_staticInit();
}

GDPrimitiveDrawingAnimationFactory* GDPrimitiveDrawingAnimationFactory_new(void) {
    GDPrimitiveDrawingAnimationFactory* this = java_object_alloc(sizeof(GDPrimitiveDrawingAnimationFactory), "GDPrimitiveDrawingAnimationFactory");
    GDPrimitiveDrawingAnimationFactory_init(this);
    return this;
}


// throws Exception
Animation* GDPrimitiveDrawingAnimationFactory_getInstance(GDPrimitiveDrawingAnimationFactory* this, int32_t instanceId) {
        return GDPrimitiveDrawing_new();
}


// throws Exception
Animation* GDPrimitiveDrawingAnimationFactory_getInstanceAnimation(GDPrimitiveDrawingAnimationFactory* this, Animation* animationInterface) {
        return GDPrimitiveDrawing_new();
}


void GDPrimitiveDrawingAnimationFactory_setInitialScale(GDPrimitiveDrawingAnimationFactory* this, ScaleProperties* scaleProperties) {
}

