// Generated Code Do Not Modify
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/util/BasicArrayList.h"


JAVA_REFS_OF(GDBehavior, nullptr, -1);



static void GDBehavior_staticInitBody(void) {
}

void GDBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.behavior.GDBehavior", GDBehavior_staticInitBody);
}

void GDBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDBehavior", nullptr);
    java_register_class_name("GDBehavior", "org.allbinary.game.layer.behavior.GDBehavior");
    java_register_method("GDBehavior", "<new>", (void*) GDBehavior_new);
    java_register_method("GDBehavior", "process", (void*) GDBehavior_process);
    java_register_method("GDBehavior", "process(BasicArrayList|int|Graphics|)", (void*) GDBehavior_process);
    java_register_method("GDBehavior", "process@4", (void*) GDBehavior_process);
    registered = true;
}

void GDBehavior_init(GDBehavior* this) {
    GDBehavior_register();
    GDBehavior_staticInit();
}

GDBehavior* GDBehavior_new(void) {
    GDBehavior* this = JAVA_NEW(GDBehavior);
    GDBehavior_init(this);
    return this;
}


bool GDBehavior_process(GDBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) {
        return false;
}

