// Generated Code Do Not Modify
#include "org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h"
#include "org/allbinary/logic/util/event/AllBinaryEventObject.h"
#if __has_include("org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h")
#include "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#endif


GDMotionGestureEventListener* GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
JAVA_REFS_OF(GDMotionGestureEventListener, nullptr, JAVA_FIELD_OFFSET(GDMotionGestureEventListener, initialized), -1);





static void GDMotionGestureEventListener_staticInitBody(void) {
    J_S(J_SET(GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER, J_X(GDMotionGestureEventListener_new())));
}

void GDMotionGestureEventListener_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener", GDMotionGestureEventListener_staticInitBody);
}

void GDMotionGestureEventListener_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDMotionGestureEventListener", nullptr);
    java_register_class_name("GDMotionGestureEventListener", "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener");
    java_register_interfaces("GDMotionGestureEventListener", " BaseMotionGestureEventListener EventListenerInterface ");
    java_register_method("GDMotionGestureEventListener", "<new>", (void*) GDMotionGestureEventListener_new);
    java_register_method("GDMotionGestureEventListener", "onEvent", (void*) GDMotionGestureEventListener_onEvent);
    java_register_method("GDMotionGestureEventListener", "onEvent(AllBinaryEventObject|)", (void*) GDMotionGestureEventListener_onEvent);
    java_register_method("GDMotionGestureEventListener", "onEvent@2", (void*) GDMotionGestureEventListener_onEvent);
    java_register_method("GDMotionGestureEventListener", "onMotionGestureEvent", (void*) GDMotionGestureEventListener_onMotionGestureEvent);
    java_register_method("GDMotionGestureEventListener", "onMotionGestureEvent(MotionGestureEvent|)", (void*) GDMotionGestureEventListener_onMotionGestureEvent);
    java_register_method("GDMotionGestureEventListener", "onMotionGestureEvent@2", (void*) GDMotionGestureEventListener_onMotionGestureEvent);
    java_register_method("GDMotionGestureEventListener", "onScrolledMotionGestureEvent", (void*) GDMotionGestureEventListener_onScrolledMotionGestureEvent);
    java_register_method("GDMotionGestureEventListener", "onScrolledMotionGestureEvent(MotionGestureEvent|)", (void*) GDMotionGestureEventListener_onScrolledMotionGestureEvent);
    java_register_method("GDMotionGestureEventListener", "onScrolledMotionGestureEvent@2", (void*) GDMotionGestureEventListener_onScrolledMotionGestureEvent);
    registered = true;
}

static void GDMotionGestureEventListener_initFields(GDMotionGestureEventListener* this) {
    J_S(J_SET(this->initialized, false));
}

void GDMotionGestureEventListener_init(GDMotionGestureEventListener* this) {
    GDMotionGestureEventListener_register();
    GDMotionGestureEventListener_staticInit();
    GDMotionGestureEventListener_initFields(this);
}

GDMotionGestureEventListener* GDMotionGestureEventListener_new(void) {
    GDMotionGestureEventListener* this = JAVA_NEW(GDMotionGestureEventListener);
    GDMotionGestureEventListener_init(this);
    return this;
}


void GDMotionGestureEventListener_onEvent(GDMotionGestureEventListener* this, AllBinaryEventObject* eventObject) {
}


void GDMotionGestureEventListener_onMotionGestureEvent(GDMotionGestureEventListener* this, MotionGestureEvent* motionGestureEvent) {
}


void GDMotionGestureEventListener_onScrolledMotionGestureEvent(GDMotionGestureEventListener* this, MotionGestureEvent* motionGestureEvent) {
}

