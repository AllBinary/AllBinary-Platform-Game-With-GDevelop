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

















void GDGameMotionGestureListener_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameMotionGestureListener_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameMotionGestureListener", nullptr);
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
}

static void GDGameMotionGestureListener_initFields(GDGameMotionGestureListener* this) {
    this->logUtil = LogUtil_getInstance();
    this->commonStrings = CommonStrings_getInstance();
    this->rectangleCollisionUtil = RectangleCollisionUtil_getInstance();
    this->gameLayerDraggedList = BasicArrayListD_new();
}


void GDGameMotionGestureListener_init(GDGameMotionGestureListener* this) {
    GDGameMotionGestureListener_register();
    GDGameMotionGestureListener_staticInit();
    GDGameMotionGestureListener_initFields(this);
        ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, this->commonStrings->START, this, this->commonStrings->CONSTRUCTOR); });
}

GDGameMotionGestureListener* GDGameMotionGestureListener_new(void) {
    GDGameMotionGestureListener* this = java_object_alloc(sizeof(GDGameMotionGestureListener), "GDGameMotionGestureListener");
    GDGameMotionGestureListener_init(this);
    return this;
}


void GDGameMotionGestureListener_onEvent(GDGameMotionGestureListener* this, AllBinaryEventObject* eventObject) {
        ForcedLogUtil_log(this->commonStrings->NOT_IMPLEMENTED, this);
}


void GDGameMotionGestureListener_onUpMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        ((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev);
}


void GDGameMotionGestureListener_onDownMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        ((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev);
}


void GDGameMotionGestureListener_onLeftMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        ((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev);
}


void GDGameMotionGestureListener_onRightMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        ((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev);
}


void GDGameMotionGestureListener_onDiagonalDownRightMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        ((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev);
}


void GDGameMotionGestureListener_onDiagonalDownLeftMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        ((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev);
}


void GDGameMotionGestureListener_onDiagonalUpRightMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        ((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev);
}


void GDGameMotionGestureListener_onDiagonalUpLeftMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        ((typeof(&GDGameMotionGestureListener_onMotionGestureEvent)) java_virtual_method(this, "onMotionGestureEvent", "onMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onMotionGestureEvent))(this, ev);
}


void GDGameMotionGestureListener_onScrolledMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* motionGestureEvent) {
}


void GDGameMotionGestureListener_onPressedMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        ABToGBUtil* abToGBUtil = ABToGBUtil_getInstance();
        AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil->allBinaryGameLayerManager;
        GPoint* point = ({ void* c23_receiver = (void*) (ev); ((typeof(&MotionGestureEvent_getCurrentPoint)) java_virtual_method(c23_receiver, "getCurrentPoint", "getCurrentPoint()", (void*) &MotionGestureEvent_getCurrentPoint))(c23_receiver); });
        int32_t size = ({ void* c23_receiver = (void*) (allBinaryGameLayerManager); ((typeof(&LayerManager_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &LayerManager_getSize))(c23_receiver); });
        CollidableDestroyableDamageableLayer* draggableGameLayer = nullptr;
        for (int32_t index = 0; index < size; index++) {
            draggableGameLayer = ((CollidableDestroyableDamageableLayer*) ({ void* c23_receiver = (void*) (allBinaryGameLayerManager); ((typeof(&LayerManager_getLayerAt)) java_virtual_method(c23_receiver, "getLayerAt", "getLayerAt(int|)", (void*) &LayerManager_getLayerAt))(c23_receiver, index); }));
            if (({ void* c23_receiver = (void*) (this->gameLayerDraggedList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) == 0) {
                if (draggableGameLayer->isDraggable) {
                    if (({ void* c23_receiver = (void*) (this->rectangleCollisionUtil); ((typeof(&RectangleCollisionUtil_isInside)) java_virtual_method(c23_receiver, "isInside", "isInside(int|int|int|int|int|int|)", (void*) &RectangleCollisionUtil_isInside))(c23_receiver, ({ void* c23_receiver = (void*) (draggableGameLayer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }), ({ void* c23_receiver = (void*) (draggableGameLayer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }), ({ void* c23_receiver = (void*) (draggableGameLayer); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); }), ({ void* c23_receiver = (void*) (draggableGameLayer); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); }), ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }), ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })); })) {
                        draggableGameLayer->isDropped = false;
                        draggableGameLayer->isDragged = true;
                        ({ void* c23_receiver = (void*) (this->gameLayerDraggedList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, draggableGameLayer); });
                    }
                }
            }
        }
}


void GDGameMotionGestureListener_released(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        JAVA_TRY_NAMED(c23_frame_N73536) {
            int32_t size = ({ void* c23_receiver = (void*) (this->gameLayerDraggedList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
            CollidableDestroyableDamageableLayer* draggableGameLayer = nullptr;
            for (int32_t index = 0; index < size; index++) {
                draggableGameLayer = ((CollidableDestroyableDamageableLayer*) ({ void* c23_receiver = (void*) (this->gameLayerDraggedList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
                draggableGameLayer->isDragged = false;
                draggableGameLayer->isDropped = true;
            }
            ({ void* c23_receiver = (void*) (this->gameLayerDraggedList); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
        } JAVA_CATCH(Exception, e) {
            StringMaker* stringBuffer = StringMaker_new();
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, this->commonStrings->EXCEPTION_LABEL); });
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, ({ void* c23_receiver = (void*) (StringUtil_getInstance()); ((typeof(&StringUtil_toString)) java_virtual_method(c23_receiver, "toString", "toString(Any|)", (void*) &StringUtil_toString))(c23_receiver, ({ void* c23_receiver = (void*) (ev); ((typeof(&MotionGestureEvent_getMotionGesture)) java_virtual_method(c23_receiver, "getMotionGesture", "getMotionGesture()", (void*) &MotionGestureEvent_getMotionGesture))(c23_receiver); })); })); });
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, java_string_of(stringBuffer), this, "release", e); });
        } JAVA_END_TRY;
}


void GDGameMotionGestureListener_onMotionGestureEvent(GDGameMotionGestureListener* this, MotionGestureEvent* ev) {
        JAVA_TRY_NAMED(c23_frame_N74139) {
            MotionGestureInput* motionGestureInput = ({ void* c23_receiver = (void*) (ev); ((typeof(&MotionGestureEvent_getMotionGesture)) java_virtual_method(c23_receiver, "getMotionGesture", "getMotionGesture()", (void*) &MotionGestureEvent_getMotionGesture))(c23_receiver); });
            if (motionGestureInput == TouchMotionGestureFactory_getInstance()->PRESSED) {
                ((typeof(&GDGameMotionGestureListener_onPressedMotionGestureEvent)) java_virtual_method(this, "onPressedMotionGestureEvent", "onPressedMotionGestureEvent(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_onPressedMotionGestureEvent))(this, ev);
            } else if (motionGestureInput == TouchMotionGestureFactory_getInstance()->RELEASED) {
                ((typeof(&GDGameMotionGestureListener_released)) java_virtual_method(this, "released", "released(MotionGestureEvent|)", (void*) &GDGameMotionGestureListener_released))(this, ev);
            }
        } JAVA_CATCH(Exception, e) {
            StringMaker* stringBuffer = StringMaker_new();
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, this->commonStrings->EXCEPTION_LABEL); });
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, ({ void* c23_receiver = (void*) (StringUtil_getInstance()); ((typeof(&StringUtil_toString)) java_virtual_method(c23_receiver, "toString", "toString(Any|)", (void*) &StringUtil_toString))(c23_receiver, ({ void* c23_receiver = (void*) (ev); ((typeof(&MotionGestureEvent_getMotionGesture)) java_virtual_method(c23_receiver, "getMotionGesture", "getMotionGesture()", (void*) &MotionGestureEvent_getMotionGesture))(c23_receiver); })); })); });
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, java_string_of(stringBuffer), this, "onMotionGestureEvent", e); });
        } JAVA_END_TRY;
}

