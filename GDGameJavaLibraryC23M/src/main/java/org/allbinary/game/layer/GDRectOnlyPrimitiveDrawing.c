// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/animation/vector/ARectangleFilledAnimation.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"


JAVA_REFS_OF(GDRectOnlyPrimitiveDrawing, &Animation_refs, JAVA_FIELD_OFFSET(GDRectOnlyPrimitiveDrawing, logUtil), JAVA_FIELD_OFFSET(GDRectOnlyPrimitiveDrawing, rectangleFilledAnimation), JAVA_FIELD_OFFSET(GDRectOnlyPrimitiveDrawing, x), JAVA_FIELD_OFFSET(GDRectOnlyPrimitiveDrawing, y), -1);







static void GDRectOnlyPrimitiveDrawing_staticInitBody(void) {
    Animation_staticInit();
}

void GDRectOnlyPrimitiveDrawing_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing", GDRectOnlyPrimitiveDrawing_staticInitBody);
}

void GDRectOnlyPrimitiveDrawing_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRectOnlyPrimitiveDrawing", "Animation");
    java_register_class_name("GDRectOnlyPrimitiveDrawing", "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing");
    java_register_method("GDRectOnlyPrimitiveDrawing", "<new>", (void*) GDRectOnlyPrimitiveDrawing_new);
    java_register_method("GDRectOnlyPrimitiveDrawing", "nextFrame", (void*) GDRectOnlyPrimitiveDrawing_nextFrame);
    java_register_method("GDRectOnlyPrimitiveDrawing", "nextFrame()", (void*) GDRectOnlyPrimitiveDrawing_nextFrame);
    java_register_method("GDRectOnlyPrimitiveDrawing", "nextFrame@1", (void*) GDRectOnlyPrimitiveDrawing_nextFrame);
    java_register_method("GDRectOnlyPrimitiveDrawing", "addFillColor", (void*) GDRectOnlyPrimitiveDrawing_addFillColor);
    java_register_method("GDRectOnlyPrimitiveDrawing", "addFillColor(BasicColor|)", (void*) GDRectOnlyPrimitiveDrawing_addFillColor);
    java_register_method("GDRectOnlyPrimitiveDrawing", "addFillColor@2", (void*) GDRectOnlyPrimitiveDrawing_addFillColor);
    java_register_method("GDRectOnlyPrimitiveDrawing", "addFillRectangle", (void*) GDRectOnlyPrimitiveDrawing_addFillRectangle);
    java_register_method("GDRectOnlyPrimitiveDrawing", "addFillRectangle(int|int|int|int|)", (void*) GDRectOnlyPrimitiveDrawing_addFillRectangle);
    java_register_method("GDRectOnlyPrimitiveDrawing", "addFillRectangle@5", (void*) GDRectOnlyPrimitiveDrawing_addFillRectangle);
    java_register_method("GDRectOnlyPrimitiveDrawing", "paintXY", (void*) GDRectOnlyPrimitiveDrawing_paintXY);
    java_register_method("GDRectOnlyPrimitiveDrawing", "paintXY(Graphics|int|int|)", (void*) GDRectOnlyPrimitiveDrawing_paintXY);
    java_register_method("GDRectOnlyPrimitiveDrawing", "paintXY@4", (void*) GDRectOnlyPrimitiveDrawing_paintXY);
    java_register_method("GDRectOnlyPrimitiveDrawing", "paintThreedXYZ", (void*) GDRectOnlyPrimitiveDrawing_paintThreedXYZ);
    java_register_method("GDRectOnlyPrimitiveDrawing", "paintThreedXYZ(Graphics|int|int|int|)", (void*) GDRectOnlyPrimitiveDrawing_paintThreedXYZ);
    java_register_method("GDRectOnlyPrimitiveDrawing", "paintThreedXYZ@5", (void*) GDRectOnlyPrimitiveDrawing_paintThreedXYZ);
    registered = true;
}

static void GDRectOnlyPrimitiveDrawing_initFields(GDRectOnlyPrimitiveDrawing* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->rectangleFilledAnimation, J_X(ARectangleFilledAnimation_new())));
    
    
}

void GDRectOnlyPrimitiveDrawing_init(GDRectOnlyPrimitiveDrawing* this) {
    GDRectOnlyPrimitiveDrawing_register();
    GDRectOnlyPrimitiveDrawing_staticInit();
    Animation_init(&this->base);
    GDRectOnlyPrimitiveDrawing_initFields(this);
}

GDRectOnlyPrimitiveDrawing* GDRectOnlyPrimitiveDrawing_new(void) {
    GDRectOnlyPrimitiveDrawing* this = JAVA_NEW(GDRectOnlyPrimitiveDrawing);
    GDRectOnlyPrimitiveDrawing_init(this);
    return this;
}


void GDRectOnlyPrimitiveDrawing_nextFrame(GDRectOnlyPrimitiveDrawing* this) {
}


void GDRectOnlyPrimitiveDrawing_addFillColor(GDRectOnlyPrimitiveDrawing* this, BasicColor* basicColor) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->rectangleFilledAnimation)); ((typeof(&RectangleFilledAnimation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &RectangleFilledAnimation_setBasicColorP))(c23_receiver, basicColor); }));
}


void GDRectOnlyPrimitiveDrawing_addFillRectangle(GDRectOnlyPrimitiveDrawing* this, int32_t x, int32_t y, int32_t x2, int32_t y2) {
        J_S(J_SET(J_F(this->rectangleFilledAnimation)->x, x));
        J_S(J_SET(J_F(this->rectangleFilledAnimation)->y, y));
        J_S(({ void* c23_receiver = (void*) (J_F(this->rectangleFilledAnimation)); ((typeof(&RectangleFilledAnimation_setWidth)) java_virtual_method(c23_receiver, "setWidth", "setWidth(int|)", (void*) &RectangleFilledAnimation_setWidth))(c23_receiver, x2 - x); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->rectangleFilledAnimation)); ((typeof(&RectangleFilledAnimation_setHeight)) java_virtual_method(c23_receiver, "setHeight", "setHeight(int|)", (void*) &RectangleFilledAnimation_setHeight))(c23_receiver, y2 - y); }));
}


void GDRectOnlyPrimitiveDrawing_paintXY(GDRectOnlyPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->rectangleFilledAnimation)); ((typeof(&ARectangleFilledAnimation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &ARectangleFilledAnimation_paintXY))(c23_receiver, graphics, J_F(this->x), J_F(this->y)); }));
}


void GDRectOnlyPrimitiveDrawing_paintThreedXYZ(GDRectOnlyPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
}

