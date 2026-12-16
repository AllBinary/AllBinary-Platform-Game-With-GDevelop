// Generated Code Do Not Modify
#include "org/allbinary/game/layout/OffsetBehavior.h"
#if __has_include("org/allbinary/game/layout/BaseOffsetBehavior.h")
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"
#endif


static OffsetBehavior* OffsetBehavior_instance;




void OffsetBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    OffsetBehavior_instance = OffsetBehavior_new();
}

void OffsetBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("OffsetBehavior", "BaseOffsetBehavior");
    java_register_method("OffsetBehavior", "<new>", (void*) OffsetBehavior_new);
    java_register_method("OffsetBehavior", "PointX", (void*) OffsetBehavior_PointX);
    java_register_method("OffsetBehavior", "PointX(int|)", (void*) OffsetBehavior_PointX);
    java_register_method("OffsetBehavior", "PointX@2", (void*) OffsetBehavior_PointX);
    java_register_method("OffsetBehavior", "PointY", (void*) OffsetBehavior_PointY);
    java_register_method("OffsetBehavior", "PointY(int|)", (void*) OffsetBehavior_PointY);
    java_register_method("OffsetBehavior", "PointY@2", (void*) OffsetBehavior_PointY);
}

void OffsetBehavior_init(OffsetBehavior* this) {
    OffsetBehavior_register();
    OffsetBehavior_staticInit();
    BaseOffsetBehavior_init(&this->base);
}

OffsetBehavior* OffsetBehavior_new(void) {
    OffsetBehavior* this = java_object_alloc(sizeof(OffsetBehavior), "OffsetBehavior");
    OffsetBehavior_init(this);
    return this;
}


OffsetBehavior* OffsetBehavior_getInstance(void) {
    OffsetBehavior_staticInit();
        return (OffsetBehavior_staticInit(), OffsetBehavior_instance);
}


int32_t OffsetBehavior_PointX(OffsetBehavior* this, int32_t value) {
        return value;
}


int32_t OffsetBehavior_PointY(OffsetBehavior* this, int32_t value) {
        return value;
}

