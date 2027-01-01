// Generated Code Do Not Modify
#include "org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.h"
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#include "org/allbinary/graphics/GPoint.h"
#include "org/allbinary/input/motion/gesture/MotionGestureInput.h"
#include "org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h"
#include "org/allbinary/logic/communication/log/ForcedLogUtil.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/logic/util/event/AllBinaryEventObject.h"
#include "org/allbinary/math/RectangleCollisionUtil.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h")
#include "org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h")
#include "org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


JAVA_REFS_OF(GDGameMotionGestureListener, nullptr, JAVA_FIELD_OFFSET(GDGameMotionGestureListener, logUtil), JAVA_FIELD_OFFSET(GDGameMotionGestureListener, commonStrings), JAVA_FIELD_OFFSET(GDGameMotionGestureListener, rectangleCollisionUtil), JAVA_FIELD_OFFSET(GDGameMotionGestureListener, gameLayerDraggedList), -1);
















static void GDGameMotionGestureListener_staticInitBody(void) {
}

void GDGameMotionGestureListener_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener", GDGameMotionGestureListener_staticInitBody);
}

void GDGameMotionGestureListener_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameMotionGestureListener", nullptr);
    java_register_class_name("GDGameMotionGestureListener", "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener");
    java_register_interfaces("GDGameMotionGestureListener", " MotionGestureEventListener BaseMotionGestureEventListener EventListenerInterface ");
    java_register_method("GDGameMotionGestureListener", "<new>", (void*) GDGameMotionGestureListener_new);
    java_register_method("GDGameMotionGestureListener", "onEvent", (void*) GDGameMotionGestureListener_onEvent);
    java_register_method("GDGameMotionGestureListener", "onEvent(AllBinaryEventObject|)", (void*) GDGameMotionGestureListener_onEvent);
    java_register_method("GDGameMotionGestureListener", "onEvent@2", (void*) GDGameMotionGestureListener_onEvent);
    java_register_method("GDGameMotionGestureListener", "onUpMotionGestureEvent", (void*) GDGameMotionGestureListener_onUpMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onUpMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onUpMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onUpMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onUpMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDownMotionGestureEvent", (void*) GDGameMotionGestureListener_onDownMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDownMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onDownMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDownMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onDownMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onLeftMotionGestureEvent", (void*) GDGameMotionGestureListener_onLeftMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onLeftMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onLeftMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onLeftMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onLeftMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onRightMotionGestureEvent", (void*) GDGameMotionGestureListener_onRightMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onRightMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onRightMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onRightMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onRightMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalDownRightMotionGestureEvent", (void*) GDGameMotionGestureListener_onDiagonalDownRightMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalDownRightMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onDiagonalDownRightMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalDownRightMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onDiagonalDownRightMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalDownLeftMotionGestureEvent", (void*) GDGameMotionGestureListener_onDiagonalDownLeftMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onDiagonalDownLeftMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalDownLeftMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onDiagonalDownLeftMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalUpRightMotionGestureEvent", (void*) GDGameMotionGestureListener_onDiagonalUpRightMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalUpRightMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onDiagonalUpRightMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalUpRightMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onDiagonalUpRightMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalUpLeftMotionGestureEvent", (void*) GDGameMotionGestureListener_onDiagonalUpLeftMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onDiagonalUpLeftMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onDiagonalUpLeftMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onDiagonalUpLeftMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onScrolledMotionGestureEvent", (void*) GDGameMotionGestureListener_onScrolledMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onScrolledMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onScrolledMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onScrolledMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onScrolledMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onPressedMotionGestureEvent", (void*) GDGameMotionGestureListener_onPressedMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onPressedMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onPressedMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onPressedMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onPressedMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "released", (void*) GDGameMotionGestureListener_released);
    java_register_method("GDGameMotionGestureListener", "released(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_released);
    java_register_method("GDGameMotionGestureListener", "released@2", (void*) GDGameMotionGestureListener_released);
    java_register_method("GDGameMotionGestureListener", "onMotionGestureEvent", (void*) GDGameMotionGestureListener_onMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onMotionGestureEvent(MotionGestureEvent|)", (void*) GDGameMotionGestureListener_onMotionGestureEvent);
    java_register_method("GDGameMotionGestureListener", "onMotionGestureEvent@2", (void*) GDGameMotionGestureListener_onMotionGestureEvent);
    registered = true;
}

static void GDGameMotionGestureListener_initFields(GDGameMotionGestureListener* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->commonStrings, J_X(CommonStrings_getInstance())));
    J_S(J_SET(this->rectangleCollisionUtil, J_X(RectangleCollisionUtil_getInstance())));
    J_S(J_SET(this->gameLayerDraggedList, J_X(BasicArrayListD_new())));
}


void GDGameMotionGestureListener_init(GDGameMotionGestureListener* this) {
    GDGameMotionGestureListener_register();
    GDGameMotionGestureListener_staticInit();
    GDGameMotionGestureListener_initFields(this);
        J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_L(J_F(this->commonStrings)->START), this, J_L(J_F(this->commonStrings)->CONSTRUCTOR)); }));
}

GDGameMotionGestureListener* GDGameMotionGestureListener_new(void) {
    GDGameMotionGestureListener* this = JAVA_NEW(GDGameMotionGestureListener);
    GDGameMotionGestureListener_init(this);
    return this;
}


void GDGameMotionGestureListener_onEvent(GDGameMotionGestureListener* this, AllBinaryEventObject* eventObject) {
        J_S(ForcedLogUtil_log(J_L(J_F(this->commonStrings)->NOT_IMPLEMENTED), this));
}


void GDGameMotionGestureListener_onUpMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        J_S(((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev));
}


void GDGameMotionGestureListener_onDownMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        J_S(((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev));
}


void GDGameMotionGestureListener_onLeftMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        J_S(((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev));
}


void GDGameMotionGestureListener_onRightMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        J_S(((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev));
}


void GDGameMotionGestureListener_onDiagonalDownRightMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        J_S(((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev));
}


void GDGameMotionGestureListener_onDiagonalDownLeftMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        J_S(((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev));
}


void GDGameMotionGestureListener_onDiagonalUpRightMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        J_S(((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev));
}


void GDGameMotionGestureListener_onDiagonalUpLeftMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        J_S(((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev));
}


void GDGameMotionGestureListener_onScrolledMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* motionGestureEvent) {
}


void GDGameMotionGestureListener_onPressedMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        J_VAR(ABToGBUtil*, abToGBUtil, J_X(ABToGBUtil_getInstance()));
        J_VAR(AllBinaryGameLayerManager*, allBinaryGameLayerManager, J_F(abToGBUtil->allBinaryGameLayerManager));
        J_VAR(GPoint*, point, J_X(({ void* c23_receiver = (void*) (ev); ((typeof(&MotionGestureEvent_getCurrentPoint)) java_virtual_method(c23_receiver, "getCurrentPoint", "getCurrentPoint()", (void*) &MotionGestureEvent_getCurrentPoint))(c23_receiver); })));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (allBinaryGameLayerManager); ((typeof(&LayerManager_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &LayerManager_getSize))(c23_receiver); })));
        J_VAR0(CollidableDestroyableDamageableLayer*, draggableGameLayer);
        for (int32_t index = 0; index < size; index++) {
            if (J_X(!(J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (allBinaryGameLayerManager); ((typeof(&LayerManager_getLayerAt)) java_virtual_method(c23_receiver, "getLayerAt", "getLayerAt(int|)", (void*) &LayerManager_getLayerAt))(c23_receiver, index); })), "CollidableDestroyableDamageableLayer"))))) {
                continue;
            }
            J_S(J_SETV(draggableGameLayer, J_X(((CollidableDestroyableDamageableLayer*) J_X(({ void* c23_receiver = (void*) (allBinaryGameLayerManager); ((typeof(&LayerManager_getLayerAt)) java_virtual_method(c23_receiver, "getLayerAt", "getLayerAt(int|)", (void*) &LayerManager_getLayerAt))(c23_receiver, index); }))))));
            if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gameLayerDraggedList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) == 0)) {
                if (J_F(draggableGameLayer->isDraggable)) {
                    if (J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (draggableGameLayer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (draggableGameLayer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (draggableGameLayer); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); }))); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (draggableGameLayer); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); }))); auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); ({ void* c23_receiver = (void*) (J_F(this->rectangleCollisionUtil)); ((typeof(&RectangleCollisionUtil_isInside)) java_virtual_method(c23_receiver, "isInside", "isInside(int|int|int|int|int|int|)", (void*) &RectangleCollisionUtil_isInside))(c23_receiver, jo1, jo2, jo3, jo4, jo5, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); }); }))) {
                        J_S(J_SET(draggableGameLayer->isDropped, false));
                        J_S(J_SET(draggableGameLayer->isDragged, true));
                        J_S(({ void* c23_receiver = (void*) (J_F(this->gameLayerDraggedList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, draggableGameLayer); }));
                    }
                }
            }
        }
}


void GDGameMotionGestureListener_released(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gameLayerDraggedList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
            J_VAR0(CollidableDestroyableDamageableLayer*, draggableGameLayer);
            for (int32_t index = 0; index < size; index++) {
                J_S(J_SETV(draggableGameLayer, J_X(((CollidableDestroyableDamageableLayer*) J_X(({ void* c23_receiver = (void*) (J_F(this->gameLayerDraggedList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
                J_S(J_SET(draggableGameLayer->isDragged, false));
                J_S(J_SET(draggableGameLayer->isDropped, true));
            }
            J_S(({ void* c23_receiver = (void*) (J_F(this->gameLayerDraggedList)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
        } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
            J_VAR(StringMaker*, stringBuffer, J_X(StringMaker_new()));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_F(this->commonStrings)->EXCEPTION_LABEL)); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_X(StringUtil_getInstance())); ((typeof(&StringUtil_toString)) java_virtual_method(c23_receiver, "toString", "toString(Any|)", (void*) &StringUtil_toString))(c23_receiver, J_X(({ void* c23_receiver = (void*) (ev); ((typeof(&MotionGestureEvent_getMotionGesture)) java_virtual_method(c23_receiver, "getMotionGesture", "getMotionGesture()", (void*) &MotionGestureEvent_getMotionGesture))(c23_receiver); }))); }))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_X(java_to_string(stringBuffer)), this, "release", e); }));
        } else { java_throw_exception(jtry1.exception); } }
}


void GDGameMotionGestureListener_onMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        { JAVA_TRY_BEGIN(jtry2); if (setjmp(jtry2.jumpBuffer) == 0) {
            J_VAR(MotionGestureInput*, motionGestureInput, J_X(({ void* c23_receiver = (void*) (ev); ((typeof(&MotionGestureEvent_getMotionGesture)) java_virtual_method(c23_receiver, "getMotionGesture", "getMotionGesture()", (void*) &MotionGestureEvent_getMotionGesture))(c23_receiver); })));
            if (J_X(motionGestureInput == J_L(J_X(TouchMotionGestureFactory_getInstance())->PRESSED))) {
                J_S(((typeof(&GDGameMotionGestureListener_onPressedMotionGestureEvent)) java_virtual_method(this, "onPressedMotionGestureEvent", "onPressedMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onPressedMotionGestureEvent))(this, ev));
            } else if (J_X(motionGestureInput == J_L(J_X(TouchMotionGestureFactory_getInstance())->RELEASED))) {
                J_S(((typeof(&GDGameMotionGestureListener_released)) java_virtual_method(this, "released", "released(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_released))(this, ev));
            }
        } else if (java_catches(&jtry2, "Exception")) { JAVA_CATCH_BEGIN(e, jtry2);
            J_VAR(StringMaker*, stringBuffer, J_X(StringMaker_new()));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_F(this->commonStrings)->EXCEPTION_LABEL)); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_X(StringUtil_getInstance())); ((typeof(&StringUtil_toString)) java_virtual_method(c23_receiver, "toString", "toString(Any|)", (void*) &StringUtil_toString))(c23_receiver, J_X(({ void* c23_receiver = (void*) (ev); ((typeof(&MotionGestureEvent_getMotionGesture)) java_virtual_method(c23_receiver, "getMotionGesture", "getMotionGesture()", (void*) &MotionGestureEvent_getMotionGesture))(c23_receiver); }))); }))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_X(java_to_string(stringBuffer)), this, "onMotionGestureEvent", e); }));
        } else { java_throw_exception(jtry2.exception); } }
}

