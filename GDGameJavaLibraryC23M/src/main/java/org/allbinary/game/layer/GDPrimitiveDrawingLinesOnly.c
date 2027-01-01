// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/graphics/GPoint.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/layer/AllBinaryLayer.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/game/layer/LinePathAnimation.h")
#include "org/allbinary/game/layer/LinePathAnimation.h"
#endif


JAVA_REFS_OF(GDPrimitiveDrawingLinesOnly, &Animation_refs, JAVA_FIELD_OFFSET(GDPrimitiveDrawingLinesOnly, logUtil), JAVA_FIELD_OFFSET(GDPrimitiveDrawingLinesOnly, pointFactory), JAVA_FIELD_OFFSET(GDPrimitiveDrawingLinesOnly, NULL_ALLBINARY_LAYER), JAVA_FIELD_OFFSET(GDPrimitiveDrawingLinesOnly, colorAnimation), JAVA_FIELD_OFFSET(GDPrimitiveDrawingLinesOnly, linePathAnimation), JAVA_FIELD_OFFSET(GDPrimitiveDrawingLinesOnly, pointList), -1);








static void GDPrimitiveDrawingLinesOnly_staticInitBody(void) {
    Animation_staticInit();
}

void GDPrimitiveDrawingLinesOnly_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly", GDPrimitiveDrawingLinesOnly_staticInitBody);
}

void GDPrimitiveDrawingLinesOnly_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPrimitiveDrawingLinesOnly", "Animation");
    java_register_class_name("GDPrimitiveDrawingLinesOnly", "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly");
    java_register_method("GDPrimitiveDrawingLinesOnly", "<new>", (void*) GDPrimitiveDrawingLinesOnly_new);
    java_register_method("GDPrimitiveDrawingLinesOnly", "nextFrame", (void*) GDPrimitiveDrawingLinesOnly_nextFrame);
    java_register_method("GDPrimitiveDrawingLinesOnly", "nextFrame()", (void*) GDPrimitiveDrawingLinesOnly_nextFrame);
    java_register_method("GDPrimitiveDrawingLinesOnly", "nextFrame@1", (void*) GDPrimitiveDrawingLinesOnly_nextFrame);
    java_register_method("GDPrimitiveDrawingLinesOnly", "clear", (void*) GDPrimitiveDrawingLinesOnly_clear);
    java_register_method("GDPrimitiveDrawingLinesOnly", "clear()", (void*) GDPrimitiveDrawingLinesOnly_clear);
    java_register_method("GDPrimitiveDrawingLinesOnly", "clear@1", (void*) GDPrimitiveDrawingLinesOnly_clear);
    java_register_method("GDPrimitiveDrawingLinesOnly", "addFillColor", (void*) GDPrimitiveDrawingLinesOnly_addFillColor);
    java_register_method("GDPrimitiveDrawingLinesOnly", "addFillColor(BasicColor|)", (void*) GDPrimitiveDrawingLinesOnly_addFillColor);
    java_register_method("GDPrimitiveDrawingLinesOnly", "addFillColor@2", (void*) GDPrimitiveDrawingLinesOnly_addFillColor);
    java_register_method("GDPrimitiveDrawingLinesOnly", "addLineV2", (void*) GDPrimitiveDrawingLinesOnly_addLineV2);
    java_register_method("GDPrimitiveDrawingLinesOnly", "addLineV2(int|int|int|int|int|)", (void*) GDPrimitiveDrawingLinesOnly_addLineV2);
    java_register_method("GDPrimitiveDrawingLinesOnly", "addLineV2@6", (void*) GDPrimitiveDrawingLinesOnly_addLineV2);
    java_register_method("GDPrimitiveDrawingLinesOnly", "paintXY", (void*) GDPrimitiveDrawingLinesOnly_paintXY);
    java_register_method("GDPrimitiveDrawingLinesOnly", "paintXY(Graphics|int|int|)", (void*) GDPrimitiveDrawingLinesOnly_paintXY);
    java_register_method("GDPrimitiveDrawingLinesOnly", "paintXY@4", (void*) GDPrimitiveDrawingLinesOnly_paintXY);
    java_register_method("GDPrimitiveDrawingLinesOnly", "paintThreedXYZ", (void*) GDPrimitiveDrawingLinesOnly_paintThreedXYZ);
    java_register_method("GDPrimitiveDrawingLinesOnly", "paintThreedXYZ(Graphics|int|int|int|)", (void*) GDPrimitiveDrawingLinesOnly_paintThreedXYZ);
    java_register_method("GDPrimitiveDrawingLinesOnly", "paintThreedXYZ@5", (void*) GDPrimitiveDrawingLinesOnly_paintThreedXYZ);
    registered = true;
}

static void GDPrimitiveDrawingLinesOnly_initFields(GDPrimitiveDrawingLinesOnly* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->pointFactory, J_X(PointFactory_getInstance())));
    J_S(J_SET(this->NULL_ALLBINARY_LAYER, J_LS(AllBinaryLayer_staticInit(), AllBinaryLayer_NULL_ALLBINARY_LAYER)));
    J_S(J_SET(this->colorAnimation, J_X(Animation_new())));
    J_S(J_SET(this->linePathAnimation, J_X(LinePathAnimation_new())));
    J_S(J_SET(this->pointList, J_X(BasicArrayListD_new())));
}

void GDPrimitiveDrawingLinesOnly_init(GDPrimitiveDrawingLinesOnly* this) {
    GDPrimitiveDrawingLinesOnly_register();
    GDPrimitiveDrawingLinesOnly_staticInit();
    Animation_init(&this->base);
    GDPrimitiveDrawingLinesOnly_initFields(this);
}

GDPrimitiveDrawingLinesOnly* GDPrimitiveDrawingLinesOnly_new(void) {
    GDPrimitiveDrawingLinesOnly* this = JAVA_NEW(GDPrimitiveDrawingLinesOnly);
    GDPrimitiveDrawingLinesOnly_init(this);
    return this;
}


void GDPrimitiveDrawingLinesOnly_nextFrame(GDPrimitiveDrawingLinesOnly* this) {
}


void GDPrimitiveDrawingLinesOnly_clear(GDPrimitiveDrawingLinesOnly* this) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->pointList)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
}


void GDPrimitiveDrawingLinesOnly_addFillColor(GDPrimitiveDrawingLinesOnly* this, BasicColor* basicColor) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->colorAnimation)); ((typeof(&Animation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &Animation_setBasicColorP))(c23_receiver, basicColor); }));
}


void GDPrimitiveDrawingLinesOnly_addLineV2(GDPrimitiveDrawingLinesOnly* this, int32_t x, int32_t y, int32_t x2, int32_t y2, int32_t thickness) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->pointList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(this->pointFactory)); ((typeof(&PointFactory_createXY)) java_virtual_method(c23_receiver, "createXY", "createXY(int|int|)", (void*) &PointFactory_createXY))(c23_receiver, x, y); }))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->pointList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(this->pointFactory)); ((typeof(&PointFactory_createXY)) java_virtual_method(c23_receiver, "createXY", "createXY(int|int|)", (void*) &PointFactory_createXY))(c23_receiver, x2, y2); }))); }));
}


void GDPrimitiveDrawingLinesOnly_paintXY(GDPrimitiveDrawingLinesOnly* this, Graphics* graphics, int32_t x, int32_t y) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->colorAnimation)); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); }));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pointList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        J_VAR0(GPoint*, point);
        J_VAR0(GPoint*, nextPoint);
        for (int32_t index = 1; index < size; index += 2) {
            J_S(J_SETV(point, J_X(((GPoint*) J_X(({ void* c23_receiver = (void*) (J_F(this->pointList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index - 1); }))))));
            J_S(J_SETV(nextPoint, J_X(((GPoint*) J_X(({ void* c23_receiver = (void*) (J_F(this->pointList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->linePathAnimation)); ((typeof(&LinePathAnimation_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|GPoint|GPoint|Layer|)", (void*) &LinePathAnimation_paint))(c23_receiver, graphics, point, nextPoint, J_F(this->NULL_ALLBINARY_LAYER)); }));
        }
}


void GDPrimitiveDrawingLinesOnly_paintThreedXYZ(GDPrimitiveDrawingLinesOnly* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
}

