// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/animation/vector/ARectangleFilledAnimation.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/util/CircularIndexUtil.h"
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif








void GDPrimitiveDrawing_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDPrimitiveDrawing_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDPrimitiveDrawing", "Animation");
    java_register_method("GDPrimitiveDrawing", "<new>", (void*) GDPrimitiveDrawing_new);
    java_register_method("GDPrimitiveDrawing", "nextFrame", (void*) GDPrimitiveDrawing_nextFrame);
    java_register_method("GDPrimitiveDrawing", "nextFrame()", (void*) GDPrimitiveDrawing_nextFrame);
    java_register_method("GDPrimitiveDrawing", "nextFrame@1", (void*) GDPrimitiveDrawing_nextFrame);
    java_register_method("GDPrimitiveDrawing", "addFillColor", (void*) GDPrimitiveDrawing_addFillColor);
    java_register_method("GDPrimitiveDrawing", "addFillColor(BasicColor|)", (void*) GDPrimitiveDrawing_addFillColor);
    java_register_method("GDPrimitiveDrawing", "addFillColor@2", (void*) GDPrimitiveDrawing_addFillColor);
    java_register_method("GDPrimitiveDrawing", "addFillRectangle", (void*) GDPrimitiveDrawing_addFillRectangle);
    java_register_method("GDPrimitiveDrawing", "addFillRectangle(int|int|int|int|)", (void*) GDPrimitiveDrawing_addFillRectangle);
    java_register_method("GDPrimitiveDrawing", "addFillRectangle@5", (void*) GDPrimitiveDrawing_addFillRectangle);
    java_register_method("GDPrimitiveDrawing", "paintXY", (void*) GDPrimitiveDrawing_paintXY);
    java_register_method("GDPrimitiveDrawing", "paintXY(Graphics|int|int|)", (void*) GDPrimitiveDrawing_paintXY);
    java_register_method("GDPrimitiveDrawing", "paintXY@4", (void*) GDPrimitiveDrawing_paintXY);
    java_register_method("GDPrimitiveDrawing", "paintThreedXYZ", (void*) GDPrimitiveDrawing_paintThreedXYZ);
    java_register_method("GDPrimitiveDrawing", "paintThreedXYZ(Graphics|int|int|int|)", (void*) GDPrimitiveDrawing_paintThreedXYZ);
    java_register_method("GDPrimitiveDrawing", "paintThreedXYZ@5", (void*) GDPrimitiveDrawing_paintThreedXYZ);
}

static void GDPrimitiveDrawing_initFields(GDPrimitiveDrawing* this) {
    this->logUtil = LogUtil_getInstance();
    this->animationListArray = ((BasicArrayList**) java_array_from(sizeof(BasicArrayList*), sizeof((BasicArrayList*[]){ BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new() }) / sizeof(BasicArrayList*), (BasicArrayList*[]){ BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new(), BasicArrayListD_new() }));
    this->circularIndexUtil = CircularIndexUtil_createInstance(java_array_length(this->animationListArray));
    this->colorAnimationInUseList = BasicArrayListD_new();
    this->colorAnimationCacheList = BasicArrayListD_new();
    this->aRetangleFilledAnimationInUseList = BasicArrayListD_new();
    this->aRetangleFilledAnimationCacheList = BasicArrayListD_new();
    this->animationList = this->animationListArray[java_array_length(this->animationListArray) - 1];
}

void GDPrimitiveDrawing_init(GDPrimitiveDrawing* this) {
    GDPrimitiveDrawing_register();
    GDPrimitiveDrawing_staticInit();
    Animation_init(&this->base);
    GDPrimitiveDrawing_initFields(this);
}

GDPrimitiveDrawing* GDPrimitiveDrawing_new(void) {
    GDPrimitiveDrawing* this = java_object_alloc(sizeof(GDPrimitiveDrawing), "GDPrimitiveDrawing");
    GDPrimitiveDrawing_init(this);
    return this;
}


void GDPrimitiveDrawing_nextFrame(GDPrimitiveDrawing* this) {
        this->animationList = this->animationListArray[({ void* c23_receiver = (void*) (this->circularIndexUtil); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })];
        ({ void* c23_receiver = (void*) (this->circularIndexUtil); ((typeof(&CircularIndexUtil_next)) java_virtual_method(c23_receiver, "next", "next()", (void*) &CircularIndexUtil_next))(c23_receiver); });
        ({ void* c23_receiver = (void*) (this->animationListArray[({ void* c23_receiver = (void*) (this->circularIndexUtil); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })]); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
        ({ void* c23_receiver = (void*) (this->colorAnimationCacheList); ((typeof(&BasicArrayList_addAllList)) java_virtual_method(c23_receiver, "addAllList", "addAllList(BasicArrayList|)", (void*) &BasicArrayList_addAllList))(c23_receiver, this->colorAnimationInUseList); });
        ({ void* c23_receiver = (void*) (this->colorAnimationInUseList); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
        ({ void* c23_receiver = (void*) (this->aRetangleFilledAnimationCacheList); ((typeof(&BasicArrayList_addAllList)) java_virtual_method(c23_receiver, "addAllList", "addAllList(BasicArrayList|)", (void*) &BasicArrayList_addAllList))(c23_receiver, this->aRetangleFilledAnimationInUseList); });
        ({ void* c23_receiver = (void*) (this->aRetangleFilledAnimationInUseList); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
}


void GDPrimitiveDrawing_addFillColor(GDPrimitiveDrawing* this, BasicColor* basicColor) {
        if (({ void* c23_receiver = (void*) (this->colorAnimationCacheList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) == 0) {
            Animation* colorAnimation = Animation_new();
            ({ void* c23_receiver = (void*) (colorAnimation); ((typeof(&Animation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &Animation_setBasicColorP))(c23_receiver, basicColor); });
            ({ void* c23_receiver = (void*) (this->animationListArray[({ void* c23_receiver = (void*) (this->circularIndexUtil); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })]); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, colorAnimation); });
            ({ void* c23_receiver = (void*) (this->colorAnimationInUseList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, colorAnimation); });
        } else {
            Animation* colorAnimation = ((Animation*) ({ void* c23_receiver = (void*) (this->colorAnimationCacheList); ((typeof(&BasicArrayList_removeAt)) java_virtual_method(c23_receiver, "removeAt", "removeAt(int|)", (void*) &BasicArrayList_removeAt))(c23_receiver, ({ void* c23_receiver = (void*) (this->colorAnimationCacheList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 1); }));
            ({ void* c23_receiver = (void*) (colorAnimation); ((typeof(&Animation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &Animation_setBasicColorP))(c23_receiver, basicColor); });
            ({ void* c23_receiver = (void*) (this->animationListArray[({ void* c23_receiver = (void*) (this->circularIndexUtil); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })]); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, colorAnimation); });
            ({ void* c23_receiver = (void*) (this->colorAnimationInUseList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, colorAnimation); });
        }
}


void GDPrimitiveDrawing_addFillRectangle(GDPrimitiveDrawing* this, int32_t x, int32_t y, int32_t x2, int32_t y2) {
        if (({ void* c23_receiver = (void*) (this->aRetangleFilledAnimationCacheList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) == 0) {
            ARectangleFilledAnimation* rectangleFilledAnimation = ARectangleFilledAnimation_new();
            rectangleFilledAnimation->x = x;
            rectangleFilledAnimation->y = y;
            ({ void* c23_receiver = (void*) (rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setWidth)) java_virtual_method(c23_receiver, "setWidth", "setWidth(int|)", (void*) &RectangleFilledAnimation_setWidth))(c23_receiver, x2 - x); });
            ({ void* c23_receiver = (void*) (rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setHeight)) java_virtual_method(c23_receiver, "setHeight", "setHeight(int|)", (void*) &RectangleFilledAnimation_setHeight))(c23_receiver, y2 - y); });
            ({ void* c23_receiver = (void*) (this->animationListArray[({ void* c23_receiver = (void*) (this->circularIndexUtil); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })]); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, rectangleFilledAnimation); });
            ({ void* c23_receiver = (void*) (this->aRetangleFilledAnimationInUseList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, rectangleFilledAnimation); });
        } else {
            ARectangleFilledAnimation* rectangleFilledAnimation = ((ARectangleFilledAnimation*) ({ void* c23_receiver = (void*) (this->aRetangleFilledAnimationCacheList); ((typeof(&BasicArrayList_removeAt)) java_virtual_method(c23_receiver, "removeAt", "removeAt(int|)", (void*) &BasicArrayList_removeAt))(c23_receiver, ({ void* c23_receiver = (void*) (this->aRetangleFilledAnimationCacheList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 1); }));
            rectangleFilledAnimation->x = x;
            rectangleFilledAnimation->y = y;
            ({ void* c23_receiver = (void*) (rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setWidth)) java_virtual_method(c23_receiver, "setWidth", "setWidth(int|)", (void*) &RectangleFilledAnimation_setWidth))(c23_receiver, x2 - x); });
            ({ void* c23_receiver = (void*) (rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setHeight)) java_virtual_method(c23_receiver, "setHeight", "setHeight(int|)", (void*) &RectangleFilledAnimation_setHeight))(c23_receiver, y2 - y); });
            ({ void* c23_receiver = (void*) (this->animationListArray[({ void* c23_receiver = (void*) (this->circularIndexUtil); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })]); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, rectangleFilledAnimation); });
            ({ void* c23_receiver = (void*) (this->aRetangleFilledAnimationInUseList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, rectangleFilledAnimation); });
        }
}


void GDPrimitiveDrawing_paintXY(GDPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y) {
        BasicArrayList* animationList = this->animationList;
        int32_t size = ({ void* c23_receiver = (void*) (animationList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) ((((Animation*) ({ void* c23_receiver = (void*) (animationList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); });
        }
}


void GDPrimitiveDrawing_paintThreedXYZ(GDPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
        BasicArrayList* animationList = this->animationList;
        int32_t size = ({ void* c23_receiver = (void*) (animationList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        Animation* animation = nullptr;
        for (int32_t index = 0; index < size; index++) {
            animation = ((Animation*) ({ void* c23_receiver = (void*) (animationList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
            ({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_paintThreedXYZ)) java_virtual_method(c23_receiver, "paintThreedXYZ", "paintThreedXYZ(Graphics|int|int|int|)", (void*) &Animation_paintThreedXYZ))(c23_receiver, graphics, x, y, z); });
        }
}

