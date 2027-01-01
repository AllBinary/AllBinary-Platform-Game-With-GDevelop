// Generated Code Do Not Modify
#include "org/allbinary/game/layer/behavior/DraggableBehavior.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif


static DraggableBehavior* DraggableBehavior_instance;
JAVA_REFS_OF(DraggableBehavior, &GDBehavior_refs, -1);





static void DraggableBehavior_staticInitBody(void) {
    GDBehavior_staticInit();
    J_S(J_SET(DraggableBehavior_instance, J_X(DraggableBehavior_new())));
}

void DraggableBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.behavior.DraggableBehavior", DraggableBehavior_staticInitBody);
}

void DraggableBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("DraggableBehavior", "GDBehavior");
    java_register_class_name("DraggableBehavior", "org.allbinary.game.layer.behavior.DraggableBehavior");
    java_register_method("DraggableBehavior", "<new>", (void*) DraggableBehavior_new);
    java_register_method("DraggableBehavior", "process", (void*) DraggableBehavior_process);
    java_register_method("DraggableBehavior", "process(BasicArrayList|int|Graphics|)", (void*) DraggableBehavior_process);
    java_register_method("DraggableBehavior", "process@4", (void*) DraggableBehavior_process);
    registered = true;
}


DraggableBehavior* DraggableBehavior_getInstance(void) {
    DraggableBehavior_staticInit();
        return J_X(J_LS(DraggableBehavior_staticInit(), DraggableBehavior_instance));
}


void DraggableBehavior_init(DraggableBehavior* this) {
    DraggableBehavior_register();
    DraggableBehavior_staticInit();
    GDBehavior_init(&this->base);
}

DraggableBehavior* DraggableBehavior_new(void) {
    DraggableBehavior* this = JAVA_NEW(DraggableBehavior);
    DraggableBehavior_init(this);
    return this;
}


bool DraggableBehavior_process(DraggableBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) {
        return false;
}

