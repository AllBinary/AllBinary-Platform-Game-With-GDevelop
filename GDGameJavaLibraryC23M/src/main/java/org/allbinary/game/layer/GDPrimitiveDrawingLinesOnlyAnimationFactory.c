// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/media/ScaleProperties.h"
#if __has_include("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h")
#include "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h"
#endif


JAVA_REFS_OF(GDPrimitiveDrawingLinesOnlyAnimationFactory, nullptr, -1);





static void GDPrimitiveDrawingLinesOnlyAnimationFactory_staticInitBody(void) {
}

void GDPrimitiveDrawingLinesOnlyAnimationFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory", GDPrimitiveDrawingLinesOnlyAnimationFactory_staticInitBody);
}

void GDPrimitiveDrawingLinesOnlyAnimationFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPrimitiveDrawingLinesOnlyAnimationFactory", nullptr);
    java_register_class_name("GDPrimitiveDrawingLinesOnlyAnimationFactory", "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory");
    java_register_interfaces("GDPrimitiveDrawingLinesOnlyAnimationFactory", " AnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ");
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
    registered = true;
}

void GDPrimitiveDrawingLinesOnlyAnimationFactory_init(GDPrimitiveDrawingLinesOnlyAnimationFactory* this) {
    GDPrimitiveDrawingLinesOnlyAnimationFactory_register();
    GDPrimitiveDrawingLinesOnlyAnimationFactory_staticInit();
}

GDPrimitiveDrawingLinesOnlyAnimationFactory* GDPrimitiveDrawingLinesOnlyAnimationFactory_new(void) {
    GDPrimitiveDrawingLinesOnlyAnimationFactory* this = JAVA_NEW(GDPrimitiveDrawingLinesOnlyAnimationFactory);
    GDPrimitiveDrawingLinesOnlyAnimationFactory_init(this);
    return this;
}


// throws Exception
Animation* GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstance(GDPrimitiveDrawingLinesOnlyAnimationFactory* this, int32_t instanceId) {
        return J_X(J_X(GDPrimitiveDrawingLinesOnly_new()));
}


// throws Exception
Animation* GDPrimitiveDrawingLinesOnlyAnimationFactory_getInstanceAnimation(GDPrimitiveDrawingLinesOnlyAnimationFactory* this, Animation* animationInterface) {
        return J_X(J_X(GDPrimitiveDrawingLinesOnly_new()));
}


void GDPrimitiveDrawingLinesOnlyAnimationFactory_setInitialScale(GDPrimitiveDrawingLinesOnlyAnimationFactory* this, ScaleProperties* scaleProperties) {
}

