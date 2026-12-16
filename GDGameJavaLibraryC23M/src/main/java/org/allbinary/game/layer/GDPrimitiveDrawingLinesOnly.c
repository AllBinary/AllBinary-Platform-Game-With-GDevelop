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









void GDPrimitiveDrawingLinesOnly_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDPrimitiveDrawingLinesOnly_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDPrimitiveDrawingLinesOnly", "Animation");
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
}

static void GDPrimitiveDrawingLinesOnly_initFields(GDPrimitiveDrawingLinesOnly* this) {
    this->logUtil = LogUtil_getInstance();
    this->pointFactory = PointFactory_getInstance();
    this->NULL_ALLBINARY_LAYER = (AllBinaryLayer_staticInit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
    this->colorAnimation = Animation_new();
    this->linePathAnimation = LinePathAnimation_new();
    this->pointList = BasicArrayListD_new();
}

void GDPrimitiveDrawingLinesOnly_init(GDPrimitiveDrawingLinesOnly* this) {
    GDPrimitiveDrawingLinesOnly_register();
    GDPrimitiveDrawingLinesOnly_staticInit();
    Animation_init(&this->base);
    GDPrimitiveDrawingLinesOnly_initFields(this);
}

GDPrimitiveDrawingLinesOnly* GDPrimitiveDrawingLinesOnly_new(void) {
    GDPrimitiveDrawingLinesOnly* this = java_object_alloc(sizeof(GDPrimitiveDrawingLinesOnly), "GDPrimitiveDrawingLinesOnly");
    GDPrimitiveDrawingLinesOnly_init(this);
    return this;
}


void GDPrimitiveDrawingLinesOnly_nextFrame(GDPrimitiveDrawingLinesOnly* this) {
}


void GDPrimitiveDrawingLinesOnly_clear(GDPrimitiveDrawingLinesOnly* this) {
        ({ void* c23_receiver = (void*) (this->pointList); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
}


void GDPrimitiveDrawingLinesOnly_addFillColor(GDPrimitiveDrawingLinesOnly* this, BasicColor* basicColor) {
        ({ void* c23_receiver = (void*) (this->colorAnimation); ((typeof(&Animation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &Animation_setBasicColorP))(c23_receiver, basicColor); });
}


void GDPrimitiveDrawingLinesOnly_addLineV2(GDPrimitiveDrawingLinesOnly* this, int32_t x, int32_t y, int32_t x2, int32_t y2, int32_t thickness) {
        ({ void* c23_receiver = (void*) (this->pointList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ({ void* c23_receiver = (void*) (this->pointFactory); ((typeof(&PointFactory_createXY)) java_virtual_method(c23_receiver, "createXY", "createXY(int|int|)", (void*) &PointFactory_createXY))(c23_receiver, x, y); })); });
        ({ void* c23_receiver = (void*) (this->pointList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ({ void* c23_receiver = (void*) (this->pointFactory); ((typeof(&PointFactory_createXY)) java_virtual_method(c23_receiver, "createXY", "createXY(int|int|)", (void*) &PointFactory_createXY))(c23_receiver, x2, y2); })); });
}


void GDPrimitiveDrawingLinesOnly_paintXY(GDPrimitiveDrawingLinesOnly* this, Graphics* graphics, int32_t x, int32_t y) {
        ({ void* c23_receiver = (void*) (this->colorAnimation); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); });
        int32_t size = ({ void* c23_receiver = (void*) (this->pointList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        GPoint* point = nullptr;
        GPoint* nextPoint = nullptr;
        for (int32_t index = 1; index < size; index += 2) {
            point = ((GPoint*) ({ void* c23_receiver = (void*) (this->pointList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index - 1); }));
            nextPoint = ((GPoint*) ({ void* c23_receiver = (void*) (this->pointList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
            ({ void* c23_receiver = (void*) (this->linePathAnimation); ((typeof(&LinePathAnimation_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|GPoint|GPoint|Layer|)", (void*) &LinePathAnimation_paint))(c23_receiver, graphics, point, nextPoint, this->NULL_ALLBINARY_LAYER); });
        }
}


void GDPrimitiveDrawingLinesOnly_paintThreedXYZ(GDPrimitiveDrawingLinesOnly* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
}

