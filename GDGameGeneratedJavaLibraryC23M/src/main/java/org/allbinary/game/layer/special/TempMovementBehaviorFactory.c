// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempMovementBehaviorFactory.h"
#if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#endif


static TempMovementBehaviorFactory* TempMovementBehaviorFactory_instance;
JAVA_REFS_OF(TempMovementBehaviorFactory, nullptr, JAVA_FIELD_OFFSET(TempMovementBehaviorFactory, movementBehavior), -1);



static void TempMovementBehaviorFactory_staticInitBody(void) {
    J_S(J_SET(TempMovementBehaviorFactory_instance, J_X(TempMovementBehaviorFactory_new())));
}

void TempMovementBehaviorFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.special.TempMovementBehaviorFactory", TempMovementBehaviorFactory_staticInitBody);
}

void TempMovementBehaviorFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("TempMovementBehaviorFactory", nullptr);
    java_register_class_name("TempMovementBehaviorFactory", "org.allbinary.game.layer.special.TempMovementBehaviorFactory");
    java_register_method("TempMovementBehaviorFactory", "<new>", (void*) TempMovementBehaviorFactory_new);
    registered = true;
}

static void TempMovementBehaviorFactory_initFields(TempMovementBehaviorFactory* this) {
    J_S(J_SET(this->movementBehavior, J_LS(TempMovementBehavior_staticInit(), TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR)));
}

void TempMovementBehaviorFactory_init(TempMovementBehaviorFactory* this) {
    TempMovementBehaviorFactory_register();
    TempMovementBehaviorFactory_staticInit();
    TempMovementBehaviorFactory_initFields(this);
}

TempMovementBehaviorFactory* TempMovementBehaviorFactory_new(void) {
    TempMovementBehaviorFactory* this = JAVA_NEW(TempMovementBehaviorFactory);
    TempMovementBehaviorFactory_init(this);
    return this;
}


TempMovementBehaviorFactory* TempMovementBehaviorFactory_getInstance(void) {
    TempMovementBehaviorFactory_staticInit();
        return J_X(J_LS(TempMovementBehaviorFactory_staticInit(), TempMovementBehaviorFactory_instance));
}

