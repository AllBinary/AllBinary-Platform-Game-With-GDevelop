// Generated Code Do Not Modify
#include "org/allbinary/game/layer/behavior/GDBehaviorUtil.h"
#if __has_include("org/allbinary/game/layer/behavior/DraggableBehavior.h")
#include "org/allbinary/game/layer/behavior/DraggableBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/behavior/PathFindingBehavior.h")
#include "org/allbinary/game/layer/behavior/PathFindingBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif


static GDBehaviorUtil* GDBehaviorUtil_instance;



void GDBehaviorUtil_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDBehaviorUtil_instance = GDBehaviorUtil_new();
}

void GDBehaviorUtil_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDBehaviorUtil", nullptr);
    java_register_method("GDBehaviorUtil", "<new>", (void*) GDBehaviorUtil_new);
    java_register_method("GDBehaviorUtil", "getInstance(int|)", (void*) GDBehaviorUtil_getInstance2);
    java_register_method("GDBehaviorUtil", "getInstance@2", (void*) GDBehaviorUtil_getInstance2);
}

static void GDBehaviorUtil_initFields(GDBehaviorUtil* this) {
    this->PATHFINDING_BEHAVIOR_INDEX = 0;
    this->DRAGGABLE_BEHAVIOR_INDEX = 1;
    this->MAX = this->DRAGGABLE_BEHAVIOR_INDEX + 1;
}

void GDBehaviorUtil_init(GDBehaviorUtil* this) {
    GDBehaviorUtil_register();
    GDBehaviorUtil_staticInit();
    GDBehaviorUtil_initFields(this);
}

GDBehaviorUtil* GDBehaviorUtil_new(void) {
    GDBehaviorUtil* this = java_object_alloc(sizeof(GDBehaviorUtil), "GDBehaviorUtil");
    GDBehaviorUtil_init(this);
    return this;
}


GDBehaviorUtil* GDBehaviorUtil_getInstance0(void) {
    GDBehaviorUtil_staticInit();
        return (GDBehaviorUtil_staticInit(), GDBehaviorUtil_instance);
}


// Java overloaded method: C needs a different name
GDBehavior* GDBehaviorUtil_getInstance2(GDBehaviorUtil* this, int32_t index) {
        if (index == this->PATHFINDING_BEHAVIOR_INDEX) {
            return PathFindingBehavior_getInstance();
        } else if (index == this->DRAGGABLE_BEHAVIOR_INDEX) {
            return DraggableBehavior_getInstance();
        } else {
            java_throw(java_exception_new("RuntimeException", ""));
        }
}

