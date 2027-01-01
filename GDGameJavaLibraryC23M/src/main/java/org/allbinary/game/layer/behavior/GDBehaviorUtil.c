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
JAVA_REFS_OF(GDBehaviorUtil, nullptr, JAVA_FIELD_OFFSET(GDBehaviorUtil, PATHFINDING_BEHAVIOR_INDEX), JAVA_FIELD_OFFSET(GDBehaviorUtil, DRAGGABLE_BEHAVIOR_INDEX), JAVA_FIELD_OFFSET(GDBehaviorUtil, PHYSICS2_BEHAVIOR_INDEX), JAVA_FIELD_OFFSET(GDBehaviorUtil, TOPDOWNMOVEMENT_BEHAVIOR_INDEX), JAVA_FIELD_OFFSET(GDBehaviorUtil, SPRITEPROJECTION_BEHAVIOR_INDEX), JAVA_FIELD_OFFSET(GDBehaviorUtil, MAX), -1);




static void GDBehaviorUtil_staticInitBody(void) {
    J_S(J_SET(GDBehaviorUtil_instance, J_X(GDBehaviorUtil_new())));
}

void GDBehaviorUtil_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.behavior.GDBehaviorUtil", GDBehaviorUtil_staticInitBody);
}

void GDBehaviorUtil_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDBehaviorUtil", nullptr);
    java_register_class_name("GDBehaviorUtil", "org.allbinary.game.layer.behavior.GDBehaviorUtil");
    java_register_method("GDBehaviorUtil", "<new>", (void*) GDBehaviorUtil_new);
    java_register_method("GDBehaviorUtil", "getInstance", (void*) GDBehaviorUtil_getInstance2);
    java_register_method("GDBehaviorUtil", "getInstance(int|)", (void*) GDBehaviorUtil_getInstance2);
    java_register_method("GDBehaviorUtil", "getInstance@2", (void*) GDBehaviorUtil_getInstance2);
    registered = true;
}

static void GDBehaviorUtil_initFields(GDBehaviorUtil* this) {
    J_S(J_SET(this->PATHFINDING_BEHAVIOR_INDEX, 0));
    J_S(J_SET(this->DRAGGABLE_BEHAVIOR_INDEX, 1));
    J_S(J_SET(this->PHYSICS2_BEHAVIOR_INDEX, 2));
    J_S(J_SET(this->TOPDOWNMOVEMENT_BEHAVIOR_INDEX, 2 + 1));
    J_S(J_SET(this->SPRITEPROJECTION_BEHAVIOR_INDEX, J_X(J_F(this->TOPDOWNMOVEMENT_BEHAVIOR_INDEX) + 1)));
    J_S(J_SET(this->MAX, J_X(J_F(this->SPRITEPROJECTION_BEHAVIOR_INDEX) + 1)));
}

void GDBehaviorUtil_init(GDBehaviorUtil* this) {
    GDBehaviorUtil_register();
    GDBehaviorUtil_staticInit();
    GDBehaviorUtil_initFields(this);
}

GDBehaviorUtil* GDBehaviorUtil_new(void) {
    GDBehaviorUtil* this = JAVA_NEW(GDBehaviorUtil);
    GDBehaviorUtil_init(this);
    return this;
}


GDBehaviorUtil* GDBehaviorUtil_getInstance0(void) {
    GDBehaviorUtil_staticInit();
        return J_X(J_LS(GDBehaviorUtil_staticInit(), GDBehaviorUtil_instance));
}


// Java overloaded method: C needs a different name
GDBehavior* GDBehaviorUtil_getInstance2(GDBehaviorUtil* this, int32_t index) {
        if (index == 0) {
            return J_X(J_X(PathFindingBehavior_getInstance()));
        } else if (index == 1) {
            return J_X(J_X(DraggableBehavior_getInstance()));
        } else {
            java_throw(J_X(java_exception_new("RuntimeException")));
        }
}

