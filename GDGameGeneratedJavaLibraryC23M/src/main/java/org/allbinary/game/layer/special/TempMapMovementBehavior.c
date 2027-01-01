// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempMapMovementBehavior.h"
#if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#endif


static TempMapMovementBehavior* TempMapMovementBehavior_instance;
JAVA_REFS_OF(TempMapMovementBehavior, &TempMovementBehavior_refs, -1);



static void TempMapMovementBehavior_staticInitBody(void) {
    TempMovementBehavior_staticInit();
    J_S(J_SET(TempMapMovementBehavior_instance, J_X(TempMapMovementBehavior_new())));
}

void TempMapMovementBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.special.TempMapMovementBehavior", TempMapMovementBehavior_staticInitBody);
}

void TempMapMovementBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("TempMapMovementBehavior", "TempMovementBehavior");
    java_register_class_name("TempMapMovementBehavior", "org.allbinary.game.layer.special.TempMapMovementBehavior");
    java_register_method("TempMapMovementBehavior", "<new>", (void*) TempMapMovementBehavior_new);
    registered = true;
}

void TempMapMovementBehavior_init(TempMapMovementBehavior* this) {
    TempMapMovementBehavior_register();
    TempMapMovementBehavior_staticInit();
    TempMovementBehavior_init(&this->base);
}

TempMapMovementBehavior* TempMapMovementBehavior_new(void) {
    TempMapMovementBehavior* this = JAVA_NEW(TempMapMovementBehavior);
    TempMapMovementBehavior_init(this);
    return this;
}


TempMapMovementBehavior* TempMapMovementBehavior_getInstance(void) {
    TempMapMovementBehavior_staticInit();
        return J_X(J_LS(TempMapMovementBehavior_staticInit(), TempMapMovementBehavior_instance));
}

