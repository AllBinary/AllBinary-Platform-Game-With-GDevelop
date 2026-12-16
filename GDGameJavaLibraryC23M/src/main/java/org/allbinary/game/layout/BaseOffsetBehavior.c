// Generated Code Do Not Modify
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"


static BaseOffsetBehavior* BaseOffsetBehavior_instance;




void BaseOffsetBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    BaseOffsetBehavior_instance = BaseOffsetBehavior_new();
}

void BaseOffsetBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("BaseOffsetBehavior", nullptr);
    java_register_method("BaseOffsetBehavior", "<new>", (void*) BaseOffsetBehavior_new);
    java_register_method("BaseOffsetBehavior", "PointX", (void*) BaseOffsetBehavior_PointX);
    java_register_method("BaseOffsetBehavior", "PointX(int|)", (void*) BaseOffsetBehavior_PointX);
    java_register_method("BaseOffsetBehavior", "PointX@2", (void*) BaseOffsetBehavior_PointX);
    java_register_method("BaseOffsetBehavior", "PointY", (void*) BaseOffsetBehavior_PointY);
    java_register_method("BaseOffsetBehavior", "PointY(int|)", (void*) BaseOffsetBehavior_PointY);
    java_register_method("BaseOffsetBehavior", "PointY@2", (void*) BaseOffsetBehavior_PointY);
}

void BaseOffsetBehavior_init(BaseOffsetBehavior* this) {
    BaseOffsetBehavior_register();
    BaseOffsetBehavior_staticInit();
}

BaseOffsetBehavior* BaseOffsetBehavior_new(void) {
    BaseOffsetBehavior* this = java_object_alloc(sizeof(BaseOffsetBehavior), "BaseOffsetBehavior");
    BaseOffsetBehavior_init(this);
    return this;
}


BaseOffsetBehavior* BaseOffsetBehavior_getInstance(void) {
    BaseOffsetBehavior_staticInit();
        return (BaseOffsetBehavior_staticInit(), BaseOffsetBehavior_instance);
}


int32_t BaseOffsetBehavior_PointX(BaseOffsetBehavior* this, int32_t value) {
        return 0;
}


int32_t BaseOffsetBehavior_PointY(BaseOffsetBehavior* this, int32_t value) {
        return 0;
}

