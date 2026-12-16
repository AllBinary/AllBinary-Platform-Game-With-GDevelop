// Generated Code Do Not Modify
#include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#include "org/allbinary/game/input/GameKey.h"
#include "org/allbinary/game/input/GameKeyFactory.h"
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"










void GDItemAnimationBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDItemAnimationBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDItemAnimationBehavior", "GDAnimationBehaviorBase");
    java_register_method("GDItemAnimationBehavior", "<new>", (void*) GDItemAnimationBehavior_new);
    java_register_method("GDItemAnimationBehavior", "select", (void*) GDItemAnimationBehavior_select);
    java_register_method("GDItemAnimationBehavior", "select(GameKey|int|)", (void*) GDItemAnimationBehavior_select);
    java_register_method("GDItemAnimationBehavior", "select@3", (void*) GDItemAnimationBehavior_select);
    java_register_method("GDItemAnimationBehavior", "onMotionGestureEvent", (void*) GDItemAnimationBehavior_onMotionGestureEvent);
    java_register_method("GDItemAnimationBehavior", "onMotionGestureEvent(MotionGestureEvent|)", (void*) GDItemAnimationBehavior_onMotionGestureEvent);
    java_register_method("GDItemAnimationBehavior", "onMotionGestureEvent@2", (void*) GDItemAnimationBehavior_onMotionGestureEvent);
    java_register_method("GDItemAnimationBehavior", "keyPressed", (void*) GDItemAnimationBehavior_keyPressed);
    java_register_method("GDItemAnimationBehavior", "keyPressed(int|)", (void*) GDItemAnimationBehavior_keyPressed);
    java_register_method("GDItemAnimationBehavior", "keyPressed@2", (void*) GDItemAnimationBehavior_keyPressed);
    java_register_method("GDItemAnimationBehavior", "isFocusable", (void*) GDItemAnimationBehavior_isFocusable);
    java_register_method("GDItemAnimationBehavior", "isFocusable()", (void*) GDItemAnimationBehavior_isFocusable);
    java_register_method("GDItemAnimationBehavior", "isFocusable@1", (void*) GDItemAnimationBehavior_isFocusable);
    java_register_method("GDItemAnimationBehavior", "setFocus", (void*) GDItemAnimationBehavior_setFocus);
    java_register_method("GDItemAnimationBehavior", "setFocus(boolean|)", (void*) GDItemAnimationBehavior_setFocus);
    java_register_method("GDItemAnimationBehavior", "setFocus@2", (void*) GDItemAnimationBehavior_setFocus);
    java_register_method("GDItemAnimationBehavior", "hasFocus", (void*) GDItemAnimationBehavior_hasFocus);
    java_register_method("GDItemAnimationBehavior", "hasFocus()", (void*) GDItemAnimationBehavior_hasFocus);
    java_register_method("GDItemAnimationBehavior", "hasFocus@1", (void*) GDItemAnimationBehavior_hasFocus);
    java_register_method("GDItemAnimationBehavior", "traverse", (void*) GDItemAnimationBehavior_traverse);
    java_register_method("GDItemAnimationBehavior", "traverse(int|int|int|boolean|)", (void*) GDItemAnimationBehavior_traverse);
    java_register_method("GDItemAnimationBehavior", "traverse@5", (void*) GDItemAnimationBehavior_traverse);
}

static void GDItemAnimationBehavior_initFields(GDItemAnimationBehavior* this) {
    this->gameKeyFactory = GameKeyFactory_getInstance();
    
}

void GDItemAnimationBehavior_init(GDItemAnimationBehavior* this) {
    GDItemAnimationBehavior_register();
    GDItemAnimationBehavior_staticInit();
    GDAnimationBehaviorBase_init(&this->base);
    GDItemAnimationBehavior_initFields(this);
}

GDItemAnimationBehavior* GDItemAnimationBehavior_new(void) {
    GDItemAnimationBehavior* this = java_object_alloc(sizeof(GDItemAnimationBehavior), "GDItemAnimationBehavior");
    GDItemAnimationBehavior_init(this);
    return this;
}


int32_t GDItemAnimationBehavior_select(GDItemAnimationBehavior* this, GameKey* gameKey, int32_t keyCode) {
        return 0;
}


void GDItemAnimationBehavior_onMotionGestureEvent(GDItemAnimationBehavior* this, MotionGestureEvent* motionGestureEvent) {
}


void GDItemAnimationBehavior_keyPressed(GDItemAnimationBehavior* this, int32_t keyCode) {
}


bool GDItemAnimationBehavior_isFocusable(GDItemAnimationBehavior* this) {
        return true;
}


void GDItemAnimationBehavior_setFocus(GDItemAnimationBehavior* this, bool hasFocus) {
        this->hasFocus = hasFocus;
}


bool GDItemAnimationBehavior_hasFocus(GDItemAnimationBehavior* this) {
        return this->hasFocus;
}


int32_t GDItemAnimationBehavior_traverse(GDItemAnimationBehavior* this, int32_t gameKeyCode, int32_t top, int32_t bottom, bool action) {
        return 0;
}

