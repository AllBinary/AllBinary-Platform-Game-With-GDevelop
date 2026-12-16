// Generated Code Do Not Modify
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif


static ResetAnimationBehavior* ResetAnimationBehavior_instance;



void ResetAnimationBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    ResetAnimationBehavior_instance = ResetAnimationBehavior_new();
}

void ResetAnimationBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("ResetAnimationBehavior", nullptr);
    java_register_method("ResetAnimationBehavior", "<new>", (void*) ResetAnimationBehavior_new);
    java_register_method("ResetAnimationBehavior", "resetAnimation", (void*) ResetAnimationBehavior_resetAnimation);
    java_register_method("ResetAnimationBehavior", "resetAnimation(IndexedAnimation[]|int|)", (void*) ResetAnimationBehavior_resetAnimation);
    java_register_method("ResetAnimationBehavior", "resetAnimation@3", (void*) ResetAnimationBehavior_resetAnimation);
}

void ResetAnimationBehavior_init(ResetAnimationBehavior* this) {
    ResetAnimationBehavior_register();
    ResetAnimationBehavior_staticInit();
}

ResetAnimationBehavior* ResetAnimationBehavior_new(void) {
    ResetAnimationBehavior* this = java_object_alloc(sizeof(ResetAnimationBehavior), "ResetAnimationBehavior");
    ResetAnimationBehavior_init(this);
    return this;
}


ResetAnimationBehavior* ResetAnimationBehavior_getInstance(void) {
    ResetAnimationBehavior_staticInit();
        return (ResetAnimationBehavior_staticInit(), ResetAnimationBehavior_instance);
}


void ResetAnimationBehavior_resetAnimation(ResetAnimationBehavior* this, IndexedAnimation** indexedAnimationInterfaceArray, int32_t animationIndex) {
        ({ void* c23_receiver = (void*) (indexedAnimationInterfaceArray[animationIndex]); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, 0); });
}

