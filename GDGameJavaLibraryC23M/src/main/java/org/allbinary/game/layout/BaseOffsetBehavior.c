// Generated Code Do Not Modify
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"


static BaseOffsetBehavior* BaseOffsetBehavior_instance;
JAVA_REFS_OF(BaseOffsetBehavior, nullptr, -1);





static void BaseOffsetBehavior_staticInitBody(void) {
    J_S(J_SET(BaseOffsetBehavior_instance, J_X(BaseOffsetBehavior_new())));
}

void BaseOffsetBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.BaseOffsetBehavior", BaseOffsetBehavior_staticInitBody);
}

void BaseOffsetBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("BaseOffsetBehavior", nullptr);
    java_register_class_name("BaseOffsetBehavior", "org.allbinary.game.layout.BaseOffsetBehavior");
    java_register_method("BaseOffsetBehavior", "<new>", (void*) BaseOffsetBehavior_new);
    java_register_method("BaseOffsetBehavior", "PointX", (void*) BaseOffsetBehavior_PointX);
    java_register_method("BaseOffsetBehavior", "PointX(int|)", (void*) BaseOffsetBehavior_PointX);
    java_register_method("BaseOffsetBehavior", "PointX@2", (void*) BaseOffsetBehavior_PointX);
    java_register_method("BaseOffsetBehavior", "PointY", (void*) BaseOffsetBehavior_PointY);
    java_register_method("BaseOffsetBehavior", "PointY(int|)", (void*) BaseOffsetBehavior_PointY);
    java_register_method("BaseOffsetBehavior", "PointY@2", (void*) BaseOffsetBehavior_PointY);
    registered = true;
}

void BaseOffsetBehavior_init(BaseOffsetBehavior* this) {
    BaseOffsetBehavior_register();
    BaseOffsetBehavior_staticInit();
}

BaseOffsetBehavior* BaseOffsetBehavior_new(void) {
    BaseOffsetBehavior* this = JAVA_NEW(BaseOffsetBehavior);
    BaseOffsetBehavior_init(this);
    return this;
}


BaseOffsetBehavior* BaseOffsetBehavior_getInstance(void) {
    BaseOffsetBehavior_staticInit();
        return J_X(J_LS(BaseOffsetBehavior_staticInit(), BaseOffsetBehavior_instance));
}


int32_t BaseOffsetBehavior_PointX(BaseOffsetBehavior* this, int32_t value) {
        return 0;
}


int32_t BaseOffsetBehavior_PointY(BaseOffsetBehavior* this, int32_t value) {
        return 0;
}

