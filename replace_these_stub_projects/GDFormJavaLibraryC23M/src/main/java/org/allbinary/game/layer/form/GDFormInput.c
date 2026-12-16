// Generated Code Do Not Modify
#include "org/allbinary/game/layer/form/GDFormInput.h"
#include "org/allbinary/game/input/event/GameKeyEvent.h"
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#include "org/allbinary/logic/util/event/AllBinaryEventObject.h"

















void GDFormInput_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDFormInput_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDFormInput", nullptr);
    java_register_method("GDFormInput", "<new>", (void*) GDFormInput_new);
    java_register_method("GDFormInput", "onEventRaw", (void*) GDFormInput_onEventRaw);
    java_register_method("GDFormInput", "onEventRaw(int|int|boolean|)", (void*) GDFormInput_onEventRaw);
    java_register_method("GDFormInput", "onEventRaw@4", (void*) GDFormInput_onEventRaw);
    java_register_method("GDFormInput", "onEvent", (void*) GDFormInput_onEvent);
    java_register_method("GDFormInput", "onEvent(AllBinaryEventObject|)", (void*) GDFormInput_onEvent);
    java_register_method("GDFormInput", "onEvent@2", (void*) GDFormInput_onEvent);
    java_register_method("GDFormInput", "onPressGameKeyEvent", (void*) GDFormInput_onPressGameKeyEvent);
    java_register_method("GDFormInput", "onPressGameKeyEvent(GameKeyEvent|)", (void*) GDFormInput_onPressGameKeyEvent);
    java_register_method("GDFormInput", "onPressGameKeyEvent@2", (void*) GDFormInput_onPressGameKeyEvent);
    java_register_method("GDFormInput", "onDownGameKeyEvent", (void*) GDFormInput_onDownGameKeyEvent);
    java_register_method("GDFormInput", "onDownGameKeyEvent(GameKeyEvent|)", (void*) GDFormInput_onDownGameKeyEvent);
    java_register_method("GDFormInput", "onDownGameKeyEvent@2", (void*) GDFormInput_onDownGameKeyEvent);
    java_register_method("GDFormInput", "onDownKeyEvent", (void*) GDFormInput_onDownKeyEvent);
    java_register_method("GDFormInput", "onDownKeyEvent(GameKeyEvent|)", (void*) GDFormInput_onDownKeyEvent);
    java_register_method("GDFormInput", "onDownKeyEvent@2", (void*) GDFormInput_onDownKeyEvent);
    java_register_method("GDFormInput", "onDownKey", (void*) GDFormInput_onDownKey);
    java_register_method("GDFormInput", "onDownKey(Integer|)", (void*) GDFormInput_onDownKey);
    java_register_method("GDFormInput", "onDownKey@2", (void*) GDFormInput_onDownKey);
    java_register_method("GDFormInput", "onUpGameKeyEvent", (void*) GDFormInput_onUpGameKeyEvent);
    java_register_method("GDFormInput", "onUpGameKeyEvent(GameKeyEvent|)", (void*) GDFormInput_onUpGameKeyEvent);
    java_register_method("GDFormInput", "onUpGameKeyEvent@2", (void*) GDFormInput_onUpGameKeyEvent);
    java_register_method("GDFormInput", "onMotionGestureEvent", (void*) GDFormInput_onMotionGestureEvent);
    java_register_method("GDFormInput", "onMotionGestureEvent(MotionGestureEvent|)", (void*) GDFormInput_onMotionGestureEvent);
    java_register_method("GDFormInput", "onMotionGestureEvent@2", (void*) GDFormInput_onMotionGestureEvent);
    java_register_method("GDFormInput", "onScrolledMotionGestureEvent", (void*) GDFormInput_onScrolledMotionGestureEvent);
    java_register_method("GDFormInput", "onScrolledMotionGestureEvent(MotionGestureEvent|)", (void*) GDFormInput_onScrolledMotionGestureEvent);
    java_register_method("GDFormInput", "onScrolledMotionGestureEvent@2", (void*) GDFormInput_onScrolledMotionGestureEvent);
    java_register_method("GDFormInput", "keyPressed", (void*) GDFormInput_keyPressed);
    java_register_method("GDFormInput", "keyPressed(int|)", (void*) GDFormInput_keyPressed);
    java_register_method("GDFormInput", "keyPressed@2", (void*) GDFormInput_keyPressed);
    java_register_method("GDFormInput", "keyReleased", (void*) GDFormInput_keyReleased);
    java_register_method("GDFormInput", "keyReleased(int|)", (void*) GDFormInput_keyReleased);
    java_register_method("GDFormInput", "keyReleased@2", (void*) GDFormInput_keyReleased);
    java_register_method("GDFormInput", "keyPressedByDevice", (void*) GDFormInput_keyPressedByDevice);
    java_register_method("GDFormInput", "keyPressedByDevice(int|int|)", (void*) GDFormInput_keyPressedByDevice);
    java_register_method("GDFormInput", "keyPressedByDevice@3", (void*) GDFormInput_keyPressedByDevice);
    java_register_method("GDFormInput", "keyReleasedByDevice", (void*) GDFormInput_keyReleasedByDevice);
    java_register_method("GDFormInput", "keyReleasedByDevice(int|int|)", (void*) GDFormInput_keyReleasedByDevice);
    java_register_method("GDFormInput", "keyReleasedByDevice@3", (void*) GDFormInput_keyReleasedByDevice);
    java_register_method("GDFormInput", "reset", (void*) GDFormInput_reset);
    java_register_method("GDFormInput", "reset()", (void*) GDFormInput_reset);
    java_register_method("GDFormInput", "reset@1", (void*) GDFormInput_reset);
}

void GDFormInput_init(GDFormInput* this) {
    GDFormInput_register();
    GDFormInput_staticInit();
}

GDFormInput* GDFormInput_new(void) {
    GDFormInput* this = java_object_alloc(sizeof(GDFormInput), "GDFormInput");
    GDFormInput_init(this);
    return this;
}


void GDFormInput_onEventRaw(GDFormInput* this, int32_t keyCode, int32_t deviceId, bool repeated) {
}


void GDFormInput_onEvent(GDFormInput* this, AllBinaryEventObject* eventObject) {
}


void GDFormInput_onPressGameKeyEvent(GDFormInput* this, GameKeyEvent* gameKeyEvent) {
}


void GDFormInput_onDownGameKeyEvent(GDFormInput* this, GameKeyEvent* gameKeyEvent) {
}


// throws Exception
void GDFormInput_onDownKeyEvent(GDFormInput* this, GameKeyEvent* keyInteger) {
}


// throws Exception
void GDFormInput_onDownKey(GDFormInput* this, int32_t keyInteger) {
}


void GDFormInput_onUpGameKeyEvent(GDFormInput* this, GameKeyEvent* gameKeyEvent) {
}


void GDFormInput_onMotionGestureEvent(GDFormInput* this, MotionGestureEvent* motionGestureEvent) {
}


void GDFormInput_onScrolledMotionGestureEvent(GDFormInput* this, MotionGestureEvent* motionGestureEvent) {
}


void GDFormInput_keyPressed(GDFormInput* this, int32_t keyCode) {
}


void GDFormInput_keyReleased(GDFormInput* this, int32_t keyCode) {
}


void GDFormInput_keyPressedByDevice(GDFormInput* this, int32_t keyCode, int32_t deviceId) {
}


void GDFormInput_keyReleasedByDevice(GDFormInput* this, int32_t keyCode, int32_t deviceId) {
}


void GDFormInput_reset(GDFormInput* this) {
}

