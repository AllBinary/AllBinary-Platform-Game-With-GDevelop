// Generated Code Do Not Modify
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/util/BasicArrayList.h"




void GDBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDBehavior", nullptr);
    java_register_method("GDBehavior", "<new>", (void*) GDBehavior_new);
    java_register_method("GDBehavior", "process", (void*) GDBehavior_process);
    java_register_method("GDBehavior", "process(BasicArrayList|int|Graphics|)", (void*) GDBehavior_process);
    java_register_method("GDBehavior", "process@4", (void*) GDBehavior_process);
}

void GDBehavior_init(GDBehavior* this) {
    GDBehavior_register();
    GDBehavior_staticInit();
}

GDBehavior* GDBehavior_new(void) {
    GDBehavior* this = java_object_alloc(sizeof(GDBehavior), "GDBehavior");
    GDBehavior_init(this);
    return this;
}


bool GDBehavior_process(GDBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) {
        return false;
}

