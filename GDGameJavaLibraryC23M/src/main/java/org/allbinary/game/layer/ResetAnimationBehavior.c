// Generated Code Do Not Modify
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif


static ResetAnimationBehavior* ResetAnimationBehavior_instance;
JAVA_REFS_OF(ResetAnimationBehavior, nullptr, -1);




static void ResetAnimationBehavior_staticInitBody(void) {
    J_S(J_SET(ResetAnimationBehavior_instance, J_X(ResetAnimationBehavior_new())));
}

void ResetAnimationBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.ResetAnimationBehavior", ResetAnimationBehavior_staticInitBody);
}

void ResetAnimationBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("ResetAnimationBehavior", nullptr);
    java_register_class_name("ResetAnimationBehavior", "org.allbinary.game.layer.ResetAnimationBehavior");
    java_register_method("ResetAnimationBehavior", "<new>", (void*) ResetAnimationBehavior_new);
    java_register_method("ResetAnimationBehavior", "resetAnimation", (void*) ResetAnimationBehavior_resetAnimation);
    java_register_method("ResetAnimationBehavior", "resetAnimation(IndexedAnimation[]|int|)", (void*) ResetAnimationBehavior_resetAnimation);
    java_register_method("ResetAnimationBehavior", "resetAnimation@3", (void*) ResetAnimationBehavior_resetAnimation);
    registered = true;
}

void ResetAnimationBehavior_init(ResetAnimationBehavior* this) {
    ResetAnimationBehavior_register();
    ResetAnimationBehavior_staticInit();
}

ResetAnimationBehavior* ResetAnimationBehavior_new(void) {
    ResetAnimationBehavior* this = JAVA_NEW(ResetAnimationBehavior);
    ResetAnimationBehavior_init(this);
    return this;
}


ResetAnimationBehavior* ResetAnimationBehavior_getInstance(void) {
    ResetAnimationBehavior_staticInit();
        return J_X(J_LS(ResetAnimationBehavior_staticInit(), ResetAnimationBehavior_instance));
}


void ResetAnimationBehavior_resetAnimation(ResetAnimationBehavior* this, IndexedAnimation** indexedAnimationInterfaceArray, int32_t animationIndex) {
        J_S(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(indexedAnimationInterfaceArray, animationIndex)))); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, 0); }));
}

