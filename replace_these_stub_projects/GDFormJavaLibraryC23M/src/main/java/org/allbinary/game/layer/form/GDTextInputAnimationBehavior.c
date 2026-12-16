// Generated Code Do Not Modify
#include "org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#if __has_include("org/allbinary/game/layer/form/GDItemAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/form/GDGameLayerItemStateListener.h")
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"
#endif











void GDTextInputAnimationBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDTextInputAnimationBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDTextInputAnimationBehavior", "GDItemAnimationBehavior");
    java_register_method("GDTextInputAnimationBehavior", "<new>", (void*) GDTextInputAnimationBehavior_new);
    java_register_method("GDTextInputAnimationBehavior", "init", (void*) GDTextInputAnimationBehavior_initMethod);
    java_register_method("GDTextInputAnimationBehavior", "init(GDObject|AnimationInterfaceFactoryInterface[]|)", (void*) GDTextInputAnimationBehavior_initMethod);
    java_register_method("GDTextInputAnimationBehavior", "init@3", (void*) GDTextInputAnimationBehavior_initMethod);
    java_register_method("GDTextInputAnimationBehavior", "setAnimationArray", (void*) GDTextInputAnimationBehavior_setAnimationArray);
    java_register_method("GDTextInputAnimationBehavior", "setAnimationArray(IndexedAnimation[]|)", (void*) GDTextInputAnimationBehavior_setAnimationArray);
    java_register_method("GDTextInputAnimationBehavior", "setAnimationArray@2", (void*) GDTextInputAnimationBehavior_setAnimationArray);
    java_register_method("GDTextInputAnimationBehavior", "add", (void*) GDTextInputAnimationBehavior_add);
    java_register_method("GDTextInputAnimationBehavior", "add(GDGameLayer|)", (void*) GDTextInputAnimationBehavior_add);
    java_register_method("GDTextInputAnimationBehavior", "add@2", (void*) GDTextInputAnimationBehavior_add);
    java_register_method("GDTextInputAnimationBehavior", "itemStateChanged", (void*) GDTextInputAnimationBehavior_itemStateChanged);
    java_register_method("GDTextInputAnimationBehavior", "itemStateChanged(GDGameLayer|)", (void*) GDTextInputAnimationBehavior_itemStateChanged);
    java_register_method("GDTextInputAnimationBehavior", "itemStateChanged@2", (void*) GDTextInputAnimationBehavior_itemStateChanged);
    java_register_method("GDTextInputAnimationBehavior", "onMotionGestureEvent", (void*) GDTextInputAnimationBehavior_onMotionGestureEvent);
    java_register_method("GDTextInputAnimationBehavior", "onMotionGestureEvent(MotionGestureEvent|)", (void*) GDTextInputAnimationBehavior_onMotionGestureEvent);
    java_register_method("GDTextInputAnimationBehavior", "onMotionGestureEvent@2", (void*) GDTextInputAnimationBehavior_onMotionGestureEvent);
    java_register_method("GDTextInputAnimationBehavior", "keyPressed", (void*) GDTextInputAnimationBehavior_keyPressed);
    java_register_method("GDTextInputAnimationBehavior", "keyPressed(int|)", (void*) GDTextInputAnimationBehavior_keyPressed);
    java_register_method("GDTextInputAnimationBehavior", "keyPressed@2", (void*) GDTextInputAnimationBehavior_keyPressed);
    java_register_method("GDTextInputAnimationBehavior", "setFocus", (void*) GDTextInputAnimationBehavior_setFocus);
    java_register_method("GDTextInputAnimationBehavior", "setFocus(boolean|)", (void*) GDTextInputAnimationBehavior_setFocus);
    java_register_method("GDTextInputAnimationBehavior", "setFocus@2", (void*) GDTextInputAnimationBehavior_setFocus);
}


void GDTextInputAnimationBehavior_init(GDTextInputAnimationBehavior* this) {
    GDTextInputAnimationBehavior_register();
    GDTextInputAnimationBehavior_staticInit();
    GDItemAnimationBehavior_init(&this->base);
}

GDTextInputAnimationBehavior* GDTextInputAnimationBehavior_new(void) {
    GDTextInputAnimationBehavior* this = java_object_alloc(sizeof(GDTextInputAnimationBehavior), "GDTextInputAnimationBehavior");
    GDTextInputAnimationBehavior_init(this);
    return this;
}


IndexedAnimation** GDTextInputAnimationBehavior_initMethod(GDTextInputAnimationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray) {
        java_throw(java_exception_new("RuntimeException", ""));
}


void (GDTextInputAnimationBehavior_setAnimationArray)(GDTextInputAnimationBehavior* this, IndexedAnimation** animationArray) {
}


void GDTextInputAnimationBehavior_add(GDTextInputAnimationBehavior* this, GDGameLayer* gameLayer) {
}


void GDTextInputAnimationBehavior_itemStateChanged(GDTextInputAnimationBehavior* this, GDGameLayer* gameLayerAsItem) {
}


void GDTextInputAnimationBehavior_onMotionGestureEvent(GDTextInputAnimationBehavior* this, MotionGestureEvent* motionGestureEvent) {
}


void GDTextInputAnimationBehavior_keyPressed(GDTextInputAnimationBehavior* this, int32_t keyCode) {
}


void GDTextInputAnimationBehavior_setFocus(GDTextInputAnimationBehavior* this, bool hasFocus) {
}

