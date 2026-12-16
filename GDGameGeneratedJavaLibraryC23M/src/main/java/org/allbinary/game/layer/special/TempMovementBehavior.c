// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"


TempMovementBehavior* TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR;

void TempMovementBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR = TempMovementBehavior_new();
}

void TempMovementBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("TempMovementBehavior", nullptr);
    java_register_method("TempMovementBehavior", "<new>", (void*) TempMovementBehavior_new);
}

void TempMovementBehavior_init(TempMovementBehavior* this) {
    TempMovementBehavior_register();
    TempMovementBehavior_staticInit();
}

TempMovementBehavior* TempMovementBehavior_new(void) {
    TempMovementBehavior* this = java_object_alloc(sizeof(TempMovementBehavior), "TempMovementBehavior");
    TempMovementBehavior_init(this);
    return this;
}

