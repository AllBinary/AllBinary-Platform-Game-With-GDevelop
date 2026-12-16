// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#include "org/allbinary/animation/AnimationBehavior.h"
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif





void GDSpecialAnimation_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDSpecialAnimation_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSpecialAnimation", "SpecialAnimation");
    java_register_method("GDSpecialAnimation", "<new>", (void*) GDSpecialAnimation_new);
    java_register_method("GDSpecialAnimation", "getGlobals", (void*) GDSpecialAnimation_getGlobals);
    java_register_method("GDSpecialAnimation", "getGlobals()", (void*) GDSpecialAnimation_getGlobals);
    java_register_method("GDSpecialAnimation", "getGlobals@1", (void*) GDSpecialAnimation_getGlobals);
}


void GDSpecialAnimation_init(GDSpecialAnimation* this) {
    GDSpecialAnimation_register();
    GDSpecialAnimation_staticInit();
        SpecialAnimation_init(&this->base, AnimationBehavior_getInstance());
}

GDSpecialAnimation* GDSpecialAnimation_new(void) {
    GDSpecialAnimation* this = java_object_alloc(sizeof(GDSpecialAnimation), "GDSpecialAnimation");
    GDSpecialAnimation_init(this);
    return this;
}


GDSceneGlobals* GDSpecialAnimation_getGlobals(GDSpecialAnimation* this) {
        java_throw(java_exception_new("RuntimeException", ""));
}

