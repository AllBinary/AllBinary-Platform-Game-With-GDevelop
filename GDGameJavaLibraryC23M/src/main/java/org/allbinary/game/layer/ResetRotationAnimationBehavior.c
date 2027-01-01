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
JAVA_REFS_OF(ResetRotationAnimationBehavior, &ResetAnimationBehavior_refs, JAVA_FIELD_OFFSET(ResetRotationAnimationBehavior, frameUtil), -1);




static void ResetRotationAnimationBehavior_staticInitBody(void) {
    ResetAnimationBehavior_staticInit();
    J_S(J_SET(ResetRotationAnimationBehavior_instance, J_X(ResetRotationAnimationBehavior_new())));
}

void ResetRotationAnimationBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.ResetRotationAnimationBehavior", ResetRotationAnimationBehavior_staticInitBody);
}

void ResetRotationAnimationBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("ResetRotationAnimationBehavior", "ResetAnimationBehavior");
    java_register_class_name("ResetRotationAnimationBehavior", "org.allbinary.game.layer.ResetRotationAnimationBehavior");
    java_register_method("ResetRotationAnimationBehavior", "<new>", (void*) ResetRotationAnimationBehavior_new);
    java_register_method("ResetRotationAnimationBehavior", "resetAnimation", (void*) ResetRotationAnimationBehavior_resetAnimation);
    java_register_method("ResetRotationAnimationBehavior", "resetAnimation(IndexedAnimation[]|int|)", (void*) ResetRotationAnimationBehavior_resetAnimation);
    java_register_method("ResetRotationAnimationBehavior", "resetAnimation@3", (void*) ResetRotationAnimationBehavior_resetAnimation);
    registered = true;
}

static void ResetRotationAnimationBehavior_initFields(ResetRotationAnimationBehavior* this) {
    J_S(J_SET(this->frameUtil, J_X(FrameUtil_getInstance())));
}

void ResetRotationAnimationBehavior_init(ResetRotationAnimationBehavior* this) {
    ResetRotationAnimationBehavior_register();
    ResetRotationAnimationBehavior_staticInit();
    ResetAnimationBehavior_init(&this->base);
    ResetRotationAnimationBehavior_initFields(this);
}

ResetRotationAnimationBehavior* ResetRotationAnimationBehavior_new(void) {
    ResetRotationAnimationBehavior* this = JAVA_NEW(ResetRotationAnimationBehavior);
    ResetRotationAnimationBehavior_init(this);
    return this;
}


ResetRotationAnimationBehavior* ResetRotationAnimationBehavior_getInstance(void) {
    ResetRotationAnimationBehavior_staticInit();
        return J_X(J_LS(ResetRotationAnimationBehavior_staticInit(), ResetRotationAnimationBehavior_instance));
}


void (ResetRotationAnimationBehavior_resetAnimation)(ResetRotationAnimationBehavior* this, IndexedAnimation** indexedAnimationInterfaceArray, int32_t animationIndex) {
        J_S(({ auto jo1 = J_X(J_F((*JAVA_AT(indexedAnimationInterfaceArray, animationIndex)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(this->frameUtil)); ((typeof(&FrameUtil_getFrameForAngle)) java_virtual_method(c23_receiver, "getFrameForAngle", "getFrameForAngle(short|int|)", (void*) &FrameUtil_getFrameForAngle))(c23_receiver, ((int16_t) 0), 1); }))); }); }));
}

