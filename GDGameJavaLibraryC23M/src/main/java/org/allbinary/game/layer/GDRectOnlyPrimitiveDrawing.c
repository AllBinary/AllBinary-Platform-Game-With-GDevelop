// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/animation/vector/ARectangleFilledAnimation.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"








void GDRectOnlyPrimitiveDrawing_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDRectOnlyPrimitiveDrawing_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDRectOnlyPrimitiveDrawing", "Animation");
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
}

static void GDRectOnlyPrimitiveDrawing_initFields(GDRectOnlyPrimitiveDrawing* this) {
    this->logUtil = LogUtil_getInstance();
    this->rectangleFilledAnimation = ARectangleFilledAnimation_new();
    
    
}

void GDRectOnlyPrimitiveDrawing_init(GDRectOnlyPrimitiveDrawing* this) {
    GDRectOnlyPrimitiveDrawing_register();
    GDRectOnlyPrimitiveDrawing_staticInit();
    Animation_init(&this->base);
    GDRectOnlyPrimitiveDrawing_initFields(this);
}

GDRectOnlyPrimitiveDrawing* GDRectOnlyPrimitiveDrawing_new(void) {
    GDRectOnlyPrimitiveDrawing* this = java_object_alloc(sizeof(GDRectOnlyPrimitiveDrawing), "GDRectOnlyPrimitiveDrawing");
    GDRectOnlyPrimitiveDrawing_init(this);
    return this;
}


void GDRectOnlyPrimitiveDrawing_nextFrame(GDRectOnlyPrimitiveDrawing* this) {
}


void GDRectOnlyPrimitiveDrawing_addFillColor(GDRectOnlyPrimitiveDrawing* this, BasicColor* basicColor) {
        ({ void* c23_receiver = (void*) (this->rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &RectangleFilledAnimation_setBasicColorP))(c23_receiver, basicColor); });
}


void GDRectOnlyPrimitiveDrawing_addFillRectangle(GDRectOnlyPrimitiveDrawing* this, int32_t x, int32_t y, int32_t x2, int32_t y2) {
        this->rectangleFilledAnimation->x = x;
        this->rectangleFilledAnimation->y = y;
        ({ void* c23_receiver = (void*) (this->rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setWidth)) java_virtual_method(c23_receiver, "setWidth", "setWidth(int|)", (void*) &RectangleFilledAnimation_setWidth))(c23_receiver, x2 - x); });
        ({ void* c23_receiver = (void*) (this->rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setHeight)) java_virtual_method(c23_receiver, "setHeight", "setHeight(int|)", (void*) &RectangleFilledAnimation_setHeight))(c23_receiver, y2 - y); });
}


void GDRectOnlyPrimitiveDrawing_paintXY(GDRectOnlyPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y) {
        ({ void* c23_receiver = (void*) (this->rectangleFilledAnimation); ((typeof(&ARectangleFilledAnimation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &ARectangleFilledAnimation_paintXY))(c23_receiver, graphics, this->x, this->y); });
}


void GDRectOnlyPrimitiveDrawing_paintThreedXYZ(GDRectOnlyPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
}

