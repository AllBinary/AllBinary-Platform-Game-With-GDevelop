// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#include "org/allbinary/animation/AnimationBehavior.h"
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif


JAVA_REFS_OF(GDSpecialAnimation, &SpecialAnimation_refs, -1);




static void GDSpecialAnimation_staticInitBody(void) {
    SpecialAnimation_staticInit();
}

void GDSpecialAnimation_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSpecialAnimation", GDSpecialAnimation_staticInitBody);
}

void GDSpecialAnimation_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSpecialAnimation", "SpecialAnimation");
    java_register_class_name("GDSpecialAnimation", "org.allbinary.game.canvas.GDSpecialAnimation");
    java_register_method("GDSpecialAnimation", "<new>", (void*) GDSpecialAnimation_new);
    java_register_method("GDSpecialAnimation", "getGlobals", (void*) GDSpecialAnimation_getGlobals);
    java_register_method("GDSpecialAnimation", "getGlobals()", (void*) GDSpecialAnimation_getGlobals);
    java_register_method("GDSpecialAnimation", "getGlobals@1", (void*) GDSpecialAnimation_getGlobals);
    registered = true;
}


void GDSpecialAnimation_init(GDSpecialAnimation* this) {
    GDSpecialAnimation_register();
    GDSpecialAnimation_staticInit();
        J_S(SpecialAnimation_init(&this->base, J_X(AnimationBehavior_getInstance())));
}

GDSpecialAnimation* GDSpecialAnimation_new(void) {
    GDSpecialAnimation* this = JAVA_NEW(GDSpecialAnimation);
    GDSpecialAnimation_init(this);
    return this;
}


GDSceneGlobals* GDSpecialAnimation_getGlobals(GDSpecialAnimation* this) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}

