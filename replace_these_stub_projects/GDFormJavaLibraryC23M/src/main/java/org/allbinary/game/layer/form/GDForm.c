// Generated Code Do Not Modify
#include "org/allbinary/game/layer/form/GDForm.h"
#include "org/allbinary/game/input/event/GameKeyEvent.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#include "org/allbinary/logic/util/event/AllBinaryEventObject.h"
#if __has_include("org/allbinary/game/layer/form/GDGameLayerItemStateListener.h")
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"
#endif



































static int32_t GDForm_getTopVisibleIndex(GDForm* this, int32_t top);

static int32_t GDForm_getBottomVisibleIndex(GDForm* this, int32_t bottom);

static int32_t GDForm_getHeightToItem(GDForm* this, int32_t itemIndex);


void GDForm_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDForm_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDForm", nullptr);
    java_register_method("GDForm", "<new>", (void*) GDForm_new);
    java_register_method("GDForm", "onEventRaw", (void*) GDForm_onEventRaw);
    java_register_method("GDForm", "onEventRaw(int|int|boolean|)", (void*) GDForm_onEventRaw);
    java_register_method("GDForm", "onEventRaw@4", (void*) GDForm_onEventRaw);
    java_register_method("GDForm", "submit", (void*) GDForm_submit);
    java_register_method("GDForm", "submit()", (void*) GDForm_submit);
    java_register_method("GDForm", "submit@1", (void*) GDForm_submit);
    java_register_method("GDForm", "open", (void*) GDForm_open);
    java_register_method("GDForm", "open()", (void*) GDForm_open);
    java_register_method("GDForm", "open@1", (void*) GDForm_open);
    java_register_method("GDForm", "close", (void*) GDForm_close);
    java_register_method("GDForm", "close()", (void*) GDForm_close);
    java_register_method("GDForm", "close@1", (void*) GDForm_close);
    java_register_method("GDForm", "onMotionGestureEvent", (void*) GDForm_onMotionGestureEvent);
    java_register_method("GDForm", "onMotionGestureEvent(MotionGestureEvent|)", (void*) GDForm_onMotionGestureEvent);
    java_register_method("GDForm", "onMotionGestureEvent@2", (void*) GDForm_onMotionGestureEvent);
    java_register_method("GDForm", "onPressGameKeyEvent", (void*) GDForm_onPressGameKeyEvent);
    java_register_method("GDForm", "onPressGameKeyEvent(GameKeyEvent|)", (void*) GDForm_onPressGameKeyEvent);
    java_register_method("GDForm", "onPressGameKeyEvent@2", (void*) GDForm_onPressGameKeyEvent);
    java_register_method("GDForm", "onDownGameKeyEvent", (void*) GDForm_onDownGameKeyEvent);
    java_register_method("GDForm", "onDownGameKeyEvent(GameKeyEvent|)", (void*) GDForm_onDownGameKeyEvent);
    java_register_method("GDForm", "onDownGameKeyEvent@2", (void*) GDForm_onDownGameKeyEvent);
    java_register_method("GDForm", "onDownKeyEvent", (void*) GDForm_onDownKeyEvent);
    java_register_method("GDForm", "onDownKeyEvent(GameKeyEvent|)", (void*) GDForm_onDownKeyEvent);
    java_register_method("GDForm", "onDownKeyEvent@2", (void*) GDForm_onDownKeyEvent);
    java_register_method("GDForm", "onDownKey", (void*) GDForm_onDownKey);
    java_register_method("GDForm", "onDownKey(Integer|)", (void*) GDForm_onDownKey);
    java_register_method("GDForm", "onDownKey@2", (void*) GDForm_onDownKey);
    java_register_method("GDForm", "onUpGameKeyEvent", (void*) GDForm_onUpGameKeyEvent);
    java_register_method("GDForm", "onUpGameKeyEvent(GameKeyEvent|)", (void*) GDForm_onUpGameKeyEvent);
    java_register_method("GDForm", "onUpGameKeyEvent@2", (void*) GDForm_onUpGameKeyEvent);
    java_register_method("GDForm", "onEvent", (void*) GDForm_onEvent);
    java_register_method("GDForm", "onEvent(AllBinaryEventObject|)", (void*) GDForm_onEvent);
    java_register_method("GDForm", "onEvent@2", (void*) GDForm_onEvent);
    java_register_method("GDForm", "append", (void*) GDForm_append);
    java_register_method("GDForm", "append(GDGameLayer|)", (void*) GDForm_append);
    java_register_method("GDForm", "append@2", (void*) GDForm_append);
    java_register_method("GDForm", "delete", (void*) GDForm_delete);
    java_register_method("GDForm", "delete(int|)", (void*) GDForm_delete);
    java_register_method("GDForm", "delete@2", (void*) GDForm_delete);
    java_register_method("GDForm", "deleteAll", (void*) GDForm_deleteAll);
    java_register_method("GDForm", "deleteAll()", (void*) GDForm_deleteAll);
    java_register_method("GDForm", "deleteAll@1", (void*) GDForm_deleteAll);
    java_register_method("GDForm", "get", (void*) GDForm_get);
    java_register_method("GDForm", "get(int|)", (void*) GDForm_get);
    java_register_method("GDForm", "get@2", (void*) GDForm_get);
    java_register_method("GDForm", "getHeight", (void*) GDForm_getHeight);
    java_register_method("GDForm", "getHeight()", (void*) GDForm_getHeight);
    java_register_method("GDForm", "getHeight@1", (void*) GDForm_getHeight);
    java_register_method("GDForm", "getWidth", (void*) GDForm_getWidth);
    java_register_method("GDForm", "getWidth()", (void*) GDForm_getWidth);
    java_register_method("GDForm", "getWidth@1", (void*) GDForm_getWidth);
    java_register_method("GDForm", "insert", (void*) GDForm_insert);
    java_register_method("GDForm", "insert(int|GDGameLayer|)", (void*) GDForm_insert);
    java_register_method("GDForm", "insert@3", (void*) GDForm_insert);
    java_register_method("GDForm", "set", (void*) GDForm_set);
    java_register_method("GDForm", "set(int|GDGameLayer|)", (void*) GDForm_set);
    java_register_method("GDForm", "set@3", (void*) GDForm_set);
    java_register_method("GDForm", "setItemStateListener", (void*) GDForm_setItemStateListener);
    java_register_method("GDForm", "setItemStateListener(GDGameLayerItemStateListener|)", (void*) GDForm_setItemStateListener);
    java_register_method("GDForm", "setItemStateListener@2", (void*) GDForm_setItemStateListener);
    java_register_method("GDForm", "size", (void*) GDForm_size);
    java_register_method("GDForm", "size()", (void*) GDForm_size);
    java_register_method("GDForm", "size@1", (void*) GDForm_size);
    java_register_method("GDForm", "fireItemStateListener", (void*) GDForm_fireItemStateListener2);
    java_register_method("GDForm", "fireItemStateListener(GDGameLayer|)", (void*) GDForm_fireItemStateListener2);
    java_register_method("GDForm", "fireItemStateListener@2", (void*) GDForm_fireItemStateListener2);
    java_register_method("GDForm", "fireItemStateListener()", (void*) GDForm_fireItemStateListener1);
    java_register_method("GDForm", "fireItemStateListener@1", (void*) GDForm_fireItemStateListener1);
    java_register_method("GDForm", "hideNotify", (void*) GDForm_hideNotify);
    java_register_method("GDForm", "hideNotify()", (void*) GDForm_hideNotify);
    java_register_method("GDForm", "hideNotify@1", (void*) GDForm_hideNotify);
    java_register_method("GDForm", "keyPressed", (void*) GDForm_keyPressed);
    java_register_method("GDForm", "keyPressed(int|)", (void*) GDForm_keyPressed);
    java_register_method("GDForm", "keyPressed@2", (void*) GDForm_keyPressed);
    java_register_method("GDForm", "keyReleased", (void*) GDForm_keyReleased);
    java_register_method("GDForm", "keyReleased(int|)", (void*) GDForm_keyReleased);
    java_register_method("GDForm", "keyReleased@2", (void*) GDForm_keyReleased);
    java_register_method("GDForm", "keyRepeated", (void*) GDForm_keyRepeated);
    java_register_method("GDForm", "keyRepeated(int|)", (void*) GDForm_keyRepeated);
    java_register_method("GDForm", "keyRepeated@2", (void*) GDForm_keyRepeated);
    java_register_method("GDForm", "keyPressedByDevice", (void*) GDForm_keyPressedByDevice);
    java_register_method("GDForm", "keyPressedByDevice(int|int|)", (void*) GDForm_keyPressedByDevice);
    java_register_method("GDForm", "keyPressedByDevice@3", (void*) GDForm_keyPressedByDevice);
    java_register_method("GDForm", "keyReleasedByDevice", (void*) GDForm_keyReleasedByDevice);
    java_register_method("GDForm", "keyReleasedByDevice(int|int|)", (void*) GDForm_keyReleasedByDevice);
    java_register_method("GDForm", "keyReleasedByDevice@3", (void*) GDForm_keyReleasedByDevice);
    java_register_method("GDForm", "showNotify", (void*) GDForm_showNotify);
    java_register_method("GDForm", "showNotify()", (void*) GDForm_showNotify);
    java_register_method("GDForm", "showNotify@1", (void*) GDForm_showNotify);
    java_register_method("GDForm", "traverse", (void*) GDForm_traverse);
    java_register_method("GDForm", "traverse(int|int|int|)", (void*) GDForm_traverse);
    java_register_method("GDForm", "traverse@4", (void*) GDForm_traverse);
    java_register_method("GDForm", "getTopVisibleIndex", (void*) GDForm_getTopVisibleIndex);
    java_register_method("GDForm", "getTopVisibleIndex(int|)", (void*) GDForm_getTopVisibleIndex);
    java_register_method("GDForm", "getTopVisibleIndex@2", (void*) GDForm_getTopVisibleIndex);
    java_register_method("GDForm", "getBottomVisibleIndex", (void*) GDForm_getBottomVisibleIndex);
    java_register_method("GDForm", "getBottomVisibleIndex(int|)", (void*) GDForm_getBottomVisibleIndex);
    java_register_method("GDForm", "getBottomVisibleIndex@2", (void*) GDForm_getBottomVisibleIndex);
    java_register_method("GDForm", "getHeightToItem", (void*) GDForm_getHeightToItem);
    java_register_method("GDForm", "getHeightToItem(int|)", (void*) GDForm_getHeightToItem);
    java_register_method("GDForm", "getHeightToItem@2", (void*) GDForm_getHeightToItem);
    java_register_method("GDForm", "reset", (void*) GDForm_reset);
    java_register_method("GDForm", "reset()", (void*) GDForm_reset);
    java_register_method("GDForm", "reset@1", (void*) GDForm_reset);
}


void GDForm_init(GDForm* this) {
    GDForm_register();
    GDForm_staticInit();
}

GDForm* GDForm_new(void) {
    GDForm* this = java_object_alloc(sizeof(GDForm), "GDForm");
    GDForm_init(this);
    return this;
}


void GDForm_onEventRaw(GDForm* this, int32_t keyCode, int32_t deviceId, bool repeated) {
}


void GDForm_submit(GDForm* this) {
}


void GDForm_open(GDForm* this) {
}


// throws Exception
void GDForm_close(GDForm* this) {
}


void GDForm_onMotionGestureEvent(GDForm* this, MotionGestureEvent* motionGestureEvent) {
}


void GDForm_onPressGameKeyEvent(GDForm* this, GameKeyEvent* gameKeyEvent) {
}


void GDForm_onDownGameKeyEvent(GDForm* this, GameKeyEvent* gameKeyEvent) {
}


// throws Exception
void GDForm_onDownKeyEvent(GDForm* this, GameKeyEvent* keyInteger) {
}


// throws Exception
void GDForm_onDownKey(GDForm* this, int32_t keyInteger) {
}


void GDForm_onUpGameKeyEvent(GDForm* this, GameKeyEvent* gameKeyEvent) {
}


void GDForm_onEvent(GDForm* this, AllBinaryEventObject* eventObject) {
}


int32_t GDForm_append(GDForm* this, GDGameLayer* gameLayerAsItem) {
        return -1;
}


void GDForm_delete(GDForm* this, int32_t itemNum) {
}


void GDForm_deleteAll(GDForm* this) {
}


GDGameLayer* GDForm_get(GDForm* this, int32_t itemNum) {
        java_throw(java_exception_new("RuntimeException", ""));
}


int32_t GDForm_getHeight(GDForm* this) {
        return -1;
}


int32_t GDForm_getWidth(GDForm* this) {
        return -1;
}


void GDForm_insert(GDForm* this, int32_t itemNum, GDGameLayer* gameLayerAsItem) {
}


void GDForm_set(GDForm* this, int32_t itemNum, GDGameLayer* gameLayerAsItem) {
}


void GDForm_setItemStateListener(GDForm* this, GDGameLayerItemStateListener* iListener) {
}


int32_t GDForm_size(GDForm* this) {
        return 0;
}


void GDForm_fireItemStateListener2(GDForm* this, GDGameLayer* gameLayerAsItem) {
}


// Java overloaded method: C needs a different name
void GDForm_fireItemStateListener1(GDForm* this) {
}


void GDForm_hideNotify(GDForm* this) {
}


void GDForm_keyPressed(GDForm* this, int32_t keyCode) {
}


void GDForm_keyReleased(GDForm* this, int32_t keyCode) {
}


void GDForm_keyRepeated(GDForm* this, int32_t keyCode) {
}


void GDForm_keyPressedByDevice(GDForm* this, int32_t keyCode, int32_t deviceId) {
}


void GDForm_keyReleasedByDevice(GDForm* this, int32_t keyCode, int32_t deviceId) {
}


void GDForm_showNotify(GDForm* this) {
}


int32_t GDForm_traverse(GDForm* this, int32_t keyCode, int32_t top, int32_t bottom) {
        return -1;
}


static int32_t GDForm_getTopVisibleIndex(GDForm* this, int32_t top) {
        return -1;
}


static int32_t GDForm_getBottomVisibleIndex(GDForm* this, int32_t bottom) {
        return -1;
}


static int32_t GDForm_getHeightToItem(GDForm* this, int32_t itemIndex) {
        return -1;
}


void GDForm_reset(GDForm* this) {
}

