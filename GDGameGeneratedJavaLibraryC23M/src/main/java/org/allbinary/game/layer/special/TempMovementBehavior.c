// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"


TempMovementBehavior* TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR;
JAVA_REFS_OF(TempMovementBehavior, nullptr, -1);


static void TempMovementBehavior_staticInitBody(void) {
    J_S(J_SET(TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR, J_X(TempMovementBehavior_new())));
}

void TempMovementBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.special.TempMovementBehavior", TempMovementBehavior_staticInitBody);
}

void TempMovementBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("TempMovementBehavior", nullptr);
    java_register_class_name("TempMovementBehavior", "org.allbinary.game.layer.special.TempMovementBehavior");
    java_register_method("TempMovementBehavior", "<new>", (void*) TempMovementBehavior_new);
    registered = true;
}

void TempMovementBehavior_init(TempMovementBehavior* this) {
    TempMovementBehavior_register();
    TempMovementBehavior_staticInit();
}

TempMovementBehavior* TempMovementBehavior_new(void) {
    TempMovementBehavior* this = JAVA_NEW(TempMovementBehavior);
    TempMovementBehavior_init(this);
    return this;
}

