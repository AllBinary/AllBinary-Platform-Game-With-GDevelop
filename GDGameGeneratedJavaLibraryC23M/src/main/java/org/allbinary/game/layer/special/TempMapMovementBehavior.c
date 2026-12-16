// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempMapMovementBehavior.h"
#if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#endif


static TempMapMovementBehavior* TempMapMovementBehavior_instance;


void TempMapMovementBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    TempMapMovementBehavior_instance = TempMapMovementBehavior_new();
}

void TempMapMovementBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("TempMapMovementBehavior", "TempMovementBehavior");
    java_register_method("TempMapMovementBehavior", "<new>", (void*) TempMapMovementBehavior_new);
}

void TempMapMovementBehavior_init(TempMapMovementBehavior* this) {
    TempMapMovementBehavior_register();
    TempMapMovementBehavior_staticInit();
    TempMovementBehavior_init(&this->base);
}

TempMapMovementBehavior* TempMapMovementBehavior_new(void) {
    TempMapMovementBehavior* this = java_object_alloc(sizeof(TempMapMovementBehavior), "TempMapMovementBehavior");
    TempMapMovementBehavior_init(this);
    return this;
}


TempMapMovementBehavior* TempMapMovementBehavior_getInstance(void) {
    TempMapMovementBehavior_staticInit();
        return (TempMapMovementBehavior_staticInit(), TempMapMovementBehavior_instance);
}

