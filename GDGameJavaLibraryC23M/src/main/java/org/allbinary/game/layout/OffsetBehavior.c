// Generated Code Do Not Modify
#include "org/allbinary/game/layout/OffsetBehavior.h"
#if __has_include("org/allbinary/game/layout/BaseOffsetBehavior.h")
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"
#endif


static OffsetBehavior* OffsetBehavior_instance;
JAVA_REFS_OF(OffsetBehavior, &BaseOffsetBehavior_refs, -1);





static void OffsetBehavior_staticInitBody(void) {
    BaseOffsetBehavior_staticInit();
    J_S(J_SET(OffsetBehavior_instance, J_X(OffsetBehavior_new())));
}

void OffsetBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.OffsetBehavior", OffsetBehavior_staticInitBody);
}

void OffsetBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("OffsetBehavior", "BaseOffsetBehavior");
    java_register_class_name("OffsetBehavior", "org.allbinary.game.layout.OffsetBehavior");
    java_register_method("OffsetBehavior", "<new>", (void*) OffsetBehavior_new);
    java_register_method("OffsetBehavior", "PointX", (void*) OffsetBehavior_PointX);
    java_register_method("OffsetBehavior", "PointX(int|)", (void*) OffsetBehavior_PointX);
    java_register_method("OffsetBehavior", "PointX@2", (void*) OffsetBehavior_PointX);
    java_register_method("OffsetBehavior", "PointY", (void*) OffsetBehavior_PointY);
    java_register_method("OffsetBehavior", "PointY(int|)", (void*) OffsetBehavior_PointY);
    java_register_method("OffsetBehavior", "PointY@2", (void*) OffsetBehavior_PointY);
    registered = true;
}

void OffsetBehavior_init(OffsetBehavior* this) {
    OffsetBehavior_register();
    OffsetBehavior_staticInit();
    BaseOffsetBehavior_init(&this->base);
}

OffsetBehavior* OffsetBehavior_new(void) {
    OffsetBehavior* this = JAVA_NEW(OffsetBehavior);
    OffsetBehavior_init(this);
    return this;
}


OffsetBehavior* OffsetBehavior_getInstance(void) {
    OffsetBehavior_staticInit();
        return J_X(J_LS(OffsetBehavior_staticInit(), OffsetBehavior_instance));
}


int32_t OffsetBehavior_PointX(OffsetBehavior* this, int32_t value) {
        return value;
}


int32_t OffsetBehavior_PointY(OffsetBehavior* this, int32_t value) {
        return value;
}

