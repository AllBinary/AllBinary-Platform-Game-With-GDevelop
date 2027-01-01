// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDStrings.h"


static GDStrings* GDStrings_instance;
JAVA_REFS_OF(GDStrings, nullptr, JAVA_FIELD_OFFSET(GDStrings, CANVAS_NEW), JAVA_FIELD_OFFSET(GDStrings, SCENE_NEW), JAVA_FIELD_OFFSET(GDStrings, LONG_RUNNING_WHILE_LOOP), -1);



static void GDStrings_staticInitBody(void) {
    J_S(J_SET(GDStrings_instance, J_X(GDStrings_new())));
}

void GDStrings_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDStrings", GDStrings_staticInitBody);
}

void GDStrings_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDStrings", nullptr);
    java_register_class_name("GDStrings", "org.allbinary.game.layout.GDStrings");
    java_register_method("GDStrings", "<new>", (void*) GDStrings_new);
    registered = true;
}

static void GDStrings_initFields(GDStrings* this) {
    J_S(J_SET(this->CANVAS_NEW, "Canvas is to new to process this action: "));
    J_S(J_SET(this->SCENE_NEW, "Scene is to new to process this action: "));
    J_S(J_SET(this->LONG_RUNNING_WHILE_LOOP, " Long Running While Loop: "));
}

void GDStrings_init(GDStrings* this) {
    GDStrings_register();
    GDStrings_staticInit();
    GDStrings_initFields(this);
}

GDStrings* GDStrings_new(void) {
    GDStrings* this = JAVA_NEW(GDStrings);
    GDStrings_init(this);
    return this;
}


GDStrings* GDStrings_getInstance(void) {
    GDStrings_staticInit();
        return J_X(J_LS(GDStrings_staticInit(), GDStrings_instance));
}

