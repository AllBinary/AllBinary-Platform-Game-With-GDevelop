// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempNoMapMovementBehavior.h"
#if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#endif


static TempNoMapMovementBehavior* TempNoMapMovementBehavior_instance;
JAVA_REFS_OF(TempNoMapMovementBehavior, &TempMovementBehavior_refs, -1);



static void TempNoMapMovementBehavior_staticInitBody(void) {
    TempMovementBehavior_staticInit();
    J_S(J_SET(TempNoMapMovementBehavior_instance, J_X(TempNoMapMovementBehavior_new())));
}

void TempNoMapMovementBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.special.TempNoMapMovementBehavior", TempNoMapMovementBehavior_staticInitBody);
}

void TempNoMapMovementBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("TempNoMapMovementBehavior", "TempMovementBehavior");
    java_register_class_name("TempNoMapMovementBehavior", "org.allbinary.game.layer.special.TempNoMapMovementBehavior");
    java_register_method("TempNoMapMovementBehavior", "<new>", (void*) TempNoMapMovementBehavior_new);
    registered = true;
}

void TempNoMapMovementBehavior_init(TempNoMapMovementBehavior* this) {
    TempNoMapMovementBehavior_register();
    TempNoMapMovementBehavior_staticInit();
    TempMovementBehavior_init(&this->base);
}

TempNoMapMovementBehavior* TempNoMapMovementBehavior_new(void) {
    TempNoMapMovementBehavior* this = JAVA_NEW(TempNoMapMovementBehavior);
    TempNoMapMovementBehavior_init(this);
    return this;
}


TempNoMapMovementBehavior* TempNoMapMovementBehavior_getInstance(void) {
    TempNoMapMovementBehavior_staticInit();
        return J_X(J_LS(TempNoMapMovementBehavior_staticInit(), TempNoMapMovementBehavior_instance));
}

