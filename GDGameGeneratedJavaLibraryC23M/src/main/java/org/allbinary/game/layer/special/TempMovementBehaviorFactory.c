// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempMovementBehaviorFactory.h"
#if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#endif


static TempMovementBehaviorFactory* TempMovementBehaviorFactory_instance;


void TempMovementBehaviorFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    TempMovementBehaviorFactory_instance = TempMovementBehaviorFactory_new();
}

void TempMovementBehaviorFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("TempMovementBehaviorFactory", nullptr);
    java_register_method("TempMovementBehaviorFactory", "<new>", (void*) TempMovementBehaviorFactory_new);
}

static void TempMovementBehaviorFactory_initFields(TempMovementBehaviorFactory* this) {
    this->movementBehavior = (TempMovementBehavior_staticInit(), TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR);
}

void TempMovementBehaviorFactory_init(TempMovementBehaviorFactory* this) {
    TempMovementBehaviorFactory_register();
    TempMovementBehaviorFactory_staticInit();
    TempMovementBehaviorFactory_initFields(this);
}

TempMovementBehaviorFactory* TempMovementBehaviorFactory_new(void) {
    TempMovementBehaviorFactory* this = java_object_alloc(sizeof(TempMovementBehaviorFactory), "TempMovementBehaviorFactory");
    TempMovementBehaviorFactory_init(this);
    return this;
}


TempMovementBehaviorFactory* TempMovementBehaviorFactory_getInstance(void) {
    TempMovementBehaviorFactory_staticInit();
        return (TempMovementBehaviorFactory_staticInit(), TempMovementBehaviorFactory_instance);
}

