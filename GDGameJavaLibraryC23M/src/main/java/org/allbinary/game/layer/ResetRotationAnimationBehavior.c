// Generated Code Do Not Modify
#include "org/allbinary/game/layer/ResetRotationAnimationBehavior.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/math/FrameUtil.h"
#if __has_include("org/allbinary/game/layer/ResetAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif


static ResetRotationAnimationBehavior* ResetRotationAnimationBehavior_instance;



void ResetRotationAnimationBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    ResetRotationAnimationBehavior_instance = ResetRotationAnimationBehavior_new();
}

void ResetRotationAnimationBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("ResetRotationAnimationBehavior", "ResetAnimationBehavior");
    java_register_method("ResetRotationAnimationBehavior", "<new>", (void*) ResetRotationAnimationBehavior_new);
    java_register_method("ResetRotationAnimationBehavior", "resetAnimation", (void*) ResetRotationAnimationBehavior_resetAnimation);
    java_register_method("ResetRotationAnimationBehavior", "resetAnimation(IndexedAnimation[]|int|)", (void*) ResetRotationAnimationBehavior_resetAnimation);
    java_register_method("ResetRotationAnimationBehavior", "resetAnimation@3", (void*) ResetRotationAnimationBehavior_resetAnimation);
}

static void ResetRotationAnimationBehavior_initFields(ResetRotationAnimationBehavior* this) {
    this->frameUtil = FrameUtil_getInstance();
}

void ResetRotationAnimationBehavior_init(ResetRotationAnimationBehavior* this) {
    ResetRotationAnimationBehavior_register();
    ResetRotationAnimationBehavior_staticInit();
    ResetAnimationBehavior_init(&this->base);
    ResetRotationAnimationBehavior_initFields(this);
}

ResetRotationAnimationBehavior* ResetRotationAnimationBehavior_new(void) {
    ResetRotationAnimationBehavior* this = java_object_alloc(sizeof(ResetRotationAnimationBehavior), "ResetRotationAnimationBehavior");
    ResetRotationAnimationBehavior_init(this);
    return this;
}


ResetRotationAnimationBehavior* ResetRotationAnimationBehavior_getInstance(void) {
    ResetRotationAnimationBehavior_staticInit();
        return (ResetRotationAnimationBehavior_staticInit(), ResetRotationAnimationBehavior_instance);
}


void (ResetRotationAnimationBehavior_resetAnimation)(ResetRotationAnimationBehavior* this, IndexedAnimation** indexedAnimationInterfaceArray, int32_t animationIndex) {
        ({ void* c23_receiver = (void*) (indexedAnimationInterfaceArray[animationIndex]); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, ({ void* c23_receiver = (void*) (this->frameUtil); ((typeof(&FrameUtil_getFrameForAngle)) java_virtual_method(c23_receiver, "getFrameForAngle", "getFrameForAngle(short|int|)", (void*) &FrameUtil_getFrameForAngle))(c23_receiver, ((int16_t) 0), 1); })); });
}

