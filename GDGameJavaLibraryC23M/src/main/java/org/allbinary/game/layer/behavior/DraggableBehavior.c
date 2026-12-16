// Generated Code Do Not Modify
#include "org/allbinary/game/layer/behavior/DraggableBehavior.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif


static DraggableBehavior* DraggableBehavior_instance;




void DraggableBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    DraggableBehavior_instance = DraggableBehavior_new();
}

void DraggableBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("DraggableBehavior", "GDBehavior");
    java_register_method("DraggableBehavior", "<new>", (void*) DraggableBehavior_new);
    java_register_method("DraggableBehavior", "process", (void*) DraggableBehavior_process);
    java_register_method("DraggableBehavior", "process(BasicArrayList|int|Graphics|)", (void*) DraggableBehavior_process);
    java_register_method("DraggableBehavior", "process@4", (void*) DraggableBehavior_process);
}


DraggableBehavior* DraggableBehavior_getInstance(void) {
    DraggableBehavior_staticInit();
        return (DraggableBehavior_staticInit(), DraggableBehavior_instance);
}


void DraggableBehavior_init(DraggableBehavior* this) {
    DraggableBehavior_register();
    DraggableBehavior_staticInit();
    GDBehavior_init(&this->base);
}

DraggableBehavior* DraggableBehavior_new(void) {
    DraggableBehavior* this = java_object_alloc(sizeof(DraggableBehavior), "DraggableBehavior");
    DraggableBehavior_init(this);
    return this;
}


bool DraggableBehavior_process(DraggableBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) {
        return false;
}

