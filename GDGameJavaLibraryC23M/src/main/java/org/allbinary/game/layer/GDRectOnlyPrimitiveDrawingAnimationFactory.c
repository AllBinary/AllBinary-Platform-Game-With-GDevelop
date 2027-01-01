// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/media/ScaleProperties.h"
#if __has_include("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h")
#include "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h"
#endif


JAVA_REFS_OF(GDRectOnlyPrimitiveDrawingAnimationFactory, nullptr, -1);





static void GDRectOnlyPrimitiveDrawingAnimationFactory_staticInitBody(void) {
}

void GDRectOnlyPrimitiveDrawingAnimationFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory", GDRectOnlyPrimitiveDrawingAnimationFactory_staticInitBody);
}

void GDRectOnlyPrimitiveDrawingAnimationFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRectOnlyPrimitiveDrawingAnimationFactory", nullptr);
    java_register_class_name("GDRectOnlyPrimitiveDrawingAnimationFactory", "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory");
    java_register_interfaces("GDRectOnlyPrimitiveDrawingAnimationFactory", " AnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ");
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "<new>", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_new);
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "getInstance", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_getInstance);
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "getInstance(int|)", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_getInstance);
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "getInstance@2", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_getInstance);
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "getInstanceAnimation", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_getInstanceAnimation);
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "getInstanceAnimation(Animation|)", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_getInstanceAnimation);
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "getInstanceAnimation@2", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_getInstanceAnimation);
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "setInitialScale", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_setInitialScale);
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "setInitialScale(ScaleProperties|)", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_setInitialScale);
    java_register_method("GDRectOnlyPrimitiveDrawingAnimationFactory", "setInitialScale@2", (void*) GDRectOnlyPrimitiveDrawingAnimationFactory_setInitialScale);
    registered = true;
}

void GDRectOnlyPrimitiveDrawingAnimationFactory_init(GDRectOnlyPrimitiveDrawingAnimationFactory* this) {
    GDRectOnlyPrimitiveDrawingAnimationFactory_register();
    GDRectOnlyPrimitiveDrawingAnimationFactory_staticInit();
}

GDRectOnlyPrimitiveDrawingAnimationFactory* GDRectOnlyPrimitiveDrawingAnimationFactory_new(void) {
    GDRectOnlyPrimitiveDrawingAnimationFactory* this = JAVA_NEW(GDRectOnlyPrimitiveDrawingAnimationFactory);
    GDRectOnlyPrimitiveDrawingAnimationFactory_init(this);
    return this;
}


// throws Exception
Animation* GDRectOnlyPrimitiveDrawingAnimationFactory_getInstance(GDRectOnlyPrimitiveDrawingAnimationFactory* this, int32_t instanceId) {
        return J_X(J_X(GDRectOnlyPrimitiveDrawing_new()));
}


// throws Exception
Animation* GDRectOnlyPrimitiveDrawingAnimationFactory_getInstanceAnimation(GDRectOnlyPrimitiveDrawingAnimationFactory* this, Animation* animationInterface) {
        return J_X(J_X(GDRectOnlyPrimitiveDrawing_new()));
}


void GDRectOnlyPrimitiveDrawingAnimationFactory_setInitialScale(GDRectOnlyPrimitiveDrawingAnimationFactory* this, ScaleProperties* scaleProperties) {
}

