// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/media/ScaleProperties.h"
#if __has_include("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h")
#include "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h"
#endif






void GDPrimitiveDrawingLinesOnlyAnimationFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDPrimitiveDrawingLinesOnlyAnimationFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDPrimitiveDrawingLinesOnlyAnimationFactory", nullptr);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "<new>", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_new);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "getInstance", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstance);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "getInstance(int|)", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstance);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "getInstance@2", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstance);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "getInstanceAnimation", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstanceAnimation);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "getInstanceAnimation(Animation|)", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstanceAnimation);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "getInstanceAnimation@2", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstanceAnimation);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "setInitialScale", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_setInitialScale);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "setInitialScale(ScaleProperties|)", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_setInitialScale);
    java_register_method("GDPrimitiveDrawingLinesOnlyAnimationFactory", "setInitialScale@2", (void*) GDPrimitiveDrawingLinesOnlyAnimationFactory_setInitialScale);
}

void GDPrimitiveDrawingLinesOnlyAnimationFactory_init(GDPrimitiveDrawingLinesOnlyAnimationFactory* this) {
    GDPrimitiveDrawingLinesOnlyAnimationFactory_register();
    GDPrimitiveDrawingLinesOnlyAnimationFactory_staticInit();
}

GDPrimitiveDrawingLinesOnlyAnimationFactory* GDPrimitiveDrawingLinesOnlyAnimationFactory_new(void) {
    GDPrimitiveDrawingLinesOnlyAnimationFactory* this = java_object_alloc(sizeof(GDPrimitiveDrawingLinesOnlyAnimationFactory), "GDPrimitiveDrawingLinesOnlyAnimationFactory");
    GDPrimitiveDrawingLinesOnlyAnimationFactory_init(this);
    return this;
}


// throws Exception
Animation* GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstance(GDPrimitiveDrawingLinesOnlyAnimationFactory* this, int32_t instanceId) {
        return GDPrimitiveDrawingLinesOnly_new();
}


// throws Exception
Animation* GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstanceAnimation(GDPrimitiveDrawingLinesOnlyAnimationFactory* this, Animation* animationInterface) {
        return GDPrimitiveDrawingLinesOnly_new();
}


void GDPrimitiveDrawingLinesOnlyAnimationFactory_setInitialScale(GDPrimitiveDrawingLinesOnlyAnimationFactory* this, ScaleProperties* scaleProperties) {
}

