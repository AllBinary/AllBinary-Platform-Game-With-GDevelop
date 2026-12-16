// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempNoMapMovementBehavior.h"
#if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#endif


static TempNoMapMovementBehavior* TempNoMapMovementBehavior_instance;


void TempNoMapMovementBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    TempNoMapMovementBehavior_instance = TempNoMapMovementBehavior_new();
}

void TempNoMapMovementBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("TempNoMapMovementBehavior", "TempMovementBehavior");
    java_register_method("TempNoMapMovementBehavior", "<new>", (void*) TempNoMapMovementBehavior_new);
}

void TempNoMapMovementBehavior_init(TempNoMapMovementBehavior* this) {
    TempNoMapMovementBehavior_register();
    TempNoMapMovementBehavior_staticInit();
    TempMovementBehavior_init(&this->base);
}

TempNoMapMovementBehavior* TempNoMapMovementBehavior_new(void) {
    TempNoMapMovementBehavior* this = java_object_alloc(sizeof(TempNoMapMovementBehavior), "TempNoMapMovementBehavior");
    TempNoMapMovementBehavior_init(this);
    return this;
}


TempNoMapMovementBehavior* TempNoMapMovementBehavior_getInstance(void) {
    TempNoMapMovementBehavior_staticInit();
        return (TempNoMapMovementBehavior_staticInit(), TempNoMapMovementBehavior_instance);
}

