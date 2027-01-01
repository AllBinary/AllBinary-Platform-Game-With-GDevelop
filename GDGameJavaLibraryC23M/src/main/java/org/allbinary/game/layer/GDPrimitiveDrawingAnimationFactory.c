// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/media/ScaleProperties.h"
#if __has_include("org/allbinary/game/layer/GDPrimitiveDrawing.h")
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
#endif


JAVA_REFS_OF(GDPrimitiveDrawingAnimationFactory, nullptr, JAVA_FIELD_OFFSET(GDPrimitiveDrawingAnimationFactory, clearBetweenFrames), JAVA_FIELD_OFFSET(GDPrimitiveDrawingAnimationFactory, absolute), JAVA_FIELD_OFFSET(GDPrimitiveDrawingAnimationFactory, filled), JAVA_FIELD_OFFSET(GDPrimitiveDrawingAnimationFactory, outlineSize), JAVA_FIELD_OFFSET(GDPrimitiveDrawingAnimationFactory, outlineColor), JAVA_FIELD_OFFSET(GDPrimitiveDrawingAnimationFactory, fillColor), -1);





static GDPrimitiveDrawing* GDPrimitiveDrawingAnimationFactory_drawing(GDPrimitiveDrawingAnimationFactory* this);




static void GDPrimitiveDrawingAnimationFactory_staticInitBody(void) {
}

void GDPrimitiveDrawingAnimationFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory", GDPrimitiveDrawingAnimationFactory_staticInitBody);
}

void GDPrimitiveDrawingAnimationFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPrimitiveDrawingAnimationFactory", nullptr);
    java_register_class_name("GDPrimitiveDrawingAnimationFactory", "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory");
    java_register_interfaces("GDPrimitiveDrawingAnimationFactory", " AnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ");
    java_register_method("GDPrimitiveDrawingAnimationFactory", "<new>", (void*) GDPrimitiveDrawingAnimationFactory_new);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "drawing", (void*) GDPrimitiveDrawingAnimationFactory_drawing);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "drawing()", (void*) GDPrimitiveDrawingAnimationFactory_drawing);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "drawing@1", (void*) GDPrimitiveDrawingAnimationFactory_drawing);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstance", (void*) GDPrimitiveDrawingAnimationFactory_getInstance);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstance(int|)", (void*) GDPrimitiveDrawingAnimationFactory_getInstance);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstance@2", (void*) GDPrimitiveDrawingAnimationFactory_getInstance);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstanceAnimation", (void*) GDPrimitiveDrawingAnimationFactory_getInstanceAnimation);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstanceAnimation(Animation|)", (void*) GDPrimitiveDrawingAnimationFactory_getInstanceAnimation);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "getInstanceAnimation@2", (void*) GDPrimitiveDrawingAnimationFactory_getInstanceAnimation);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "setInitialScale", (void*) GDPrimitiveDrawingAnimationFactory_setInitialScale);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "setInitialScale(ScaleProperties|)", (void*) GDPrimitiveDrawingAnimationFactory_setInitialScale);
    java_register_method("GDPrimitiveDrawingAnimationFactory", "setInitialScale@2", (void*) GDPrimitiveDrawingAnimationFactory_setInitialScale);
    registered = true;
}

static void GDPrimitiveDrawingAnimationFactory_initFields(GDPrimitiveDrawingAnimationFactory* this) {
    
    
    
    
    
    
}


void GDPrimitiveDrawingAnimationFactory_init(GDPrimitiveDrawingAnimationFactory* this) {
    GDPrimitiveDrawingAnimationFactory_register();
    GDPrimitiveDrawingAnimationFactory_staticInit();
        J_S(GDPrimitiveDrawingAnimationFactory_init5(this, false, true, 1, 0, 0xffffff));
}

GDPrimitiveDrawingAnimationFactory* GDPrimitiveDrawingAnimationFactory_new(void) {
    GDPrimitiveDrawingAnimationFactory* this = JAVA_NEW(GDPrimitiveDrawingAnimationFactory);
    GDPrimitiveDrawingAnimationFactory_init(this);
    return this;
}


void GDPrimitiveDrawingAnimationFactory_init5(GDPrimitiveDrawingAnimationFactory* this, bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor) {
    GDPrimitiveDrawingAnimationFactory_register();
    GDPrimitiveDrawingAnimationFactory_staticInit();
        J_S(GDPrimitiveDrawingAnimationFactory_init6(this, absolute, filled, outlineSize, outlineColor, fillColor, true));
}

GDPrimitiveDrawingAnimationFactory* GDPrimitiveDrawingAnimationFactory_new5(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor) {
    GDPrimitiveDrawingAnimationFactory* this = JAVA_NEW(GDPrimitiveDrawingAnimationFactory);
    GDPrimitiveDrawingAnimationFactory_init5(this, absolute, filled, outlineSize, outlineColor, fillColor);
    return this;
}


void GDPrimitiveDrawingAnimationFactory_init6(GDPrimitiveDrawingAnimationFactory* this, bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor, bool clearBetweenFrames) {
    GDPrimitiveDrawingAnimationFactory_register();
    GDPrimitiveDrawingAnimationFactory_staticInit();
    GDPrimitiveDrawingAnimationFactory_initFields(this);
        J_S(J_SET(this->clearBetweenFrames, clearBetweenFrames));
        J_S(J_SET(this->absolute, absolute));
        J_S(J_SET(this->filled, filled));
        J_S(J_SET(this->outlineSize, J_X(JAVA_MAX(0, outlineSize))));
        J_S(J_SET(this->outlineColor, outlineColor));
        J_S(J_SET(this->fillColor, fillColor));
}

GDPrimitiveDrawingAnimationFactory* GDPrimitiveDrawingAnimationFactory_new6(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor, bool clearBetweenFrames) {
    GDPrimitiveDrawingAnimationFactory* this = JAVA_NEW(GDPrimitiveDrawingAnimationFactory);
    GDPrimitiveDrawingAnimationFactory_init6(this, absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames);
    return this;
}


static GDPrimitiveDrawing* GDPrimitiveDrawingAnimationFactory_drawing(GDPrimitiveDrawingAnimationFactory* this) {
        J_VAR(GDPrimitiveDrawing*, drawing, J_X(GDPrimitiveDrawing_new()));
        J_S(J_SET(drawing->clearBetweenFrames, J_F(this->clearBetweenFrames)));
        J_S(J_SET(drawing->absolute, J_F(this->absolute)));
        J_S(J_SET(drawing->filled, J_F(this->filled)));
        J_S(J_SET(drawing->outlineSize, J_F(this->outlineSize)));
        J_S(({ void* c23_receiver = (void*) (drawing); ((typeof(&GDPrimitiveDrawing_color)) java_virtual_method(c23_receiver, "color", "color(boolean|int|)", (void*) &GDPrimitiveDrawing_color))(c23_receiver, false, J_F(this->outlineColor)); }));
        J_S(({ void* c23_receiver = (void*) (drawing); ((typeof(&GDPrimitiveDrawing_color)) java_virtual_method(c23_receiver, "color", "color(boolean|int|)", (void*) &GDPrimitiveDrawing_color))(c23_receiver, true, J_F(this->fillColor)); }));
        return J_X(drawing);
}


// throws Exception
Animation* GDPrimitiveDrawingAnimationFactory_getInstance(GDPrimitiveDrawingAnimationFactory* this, int32_t instanceId) {
        return J_X(J_X(GDPrimitiveDrawingAnimationFactory_drawing(this)));
}


// throws Exception
Animation* GDPrimitiveDrawingAnimationFactory_getInstanceAnimation(GDPrimitiveDrawingAnimationFactory* this, Animation* animationInterface) {
        return J_X(J_X(GDPrimitiveDrawingAnimationFactory_drawing(this)));
}


void GDPrimitiveDrawingAnimationFactory_setInitialScale(GDPrimitiveDrawingAnimationFactory* this, ScaleProperties* scaleProperties) {
}

