// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDInitialVariables.h"


static GDInitialVariables* GDInitialVariables_instance;
JAVA_REFS_OF(GDInitialVariables, nullptr, -1);




static void GDInitialVariables_staticInitBody(void) {
    J_S(J_SET(GDInitialVariables_instance, J_X(GDInitialVariables_new())));
}

void GDInitialVariables_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDInitialVariables", GDInitialVariables_staticInitBody);
}

void GDInitialVariables_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInitialVariables", nullptr);
    java_register_class_name("GDInitialVariables", "org.allbinary.game.layout.GDInitialVariables");
    java_register_method("GDInitialVariables", "<new>", (void*) GDInitialVariables_new);
    java_register_method("GDInitialVariables", "reset", (void*) GDInitialVariables_reset);
    java_register_method("GDInitialVariables", "reset()", (void*) GDInitialVariables_reset);
    java_register_method("GDInitialVariables", "reset@1", (void*) GDInitialVariables_reset);
    registered = true;
}

void GDInitialVariables_init(GDInitialVariables* this) {
    GDInitialVariables_register();
    GDInitialVariables_staticInit();
}

GDInitialVariables* GDInitialVariables_new(void) {
    GDInitialVariables* this = JAVA_NEW(GDInitialVariables);
    GDInitialVariables_init(this);
    return this;
}


GDInitialVariables* GDInitialVariables_getInstance(void) {
    GDInitialVariables_staticInit();
        return J_X(J_LS(GDInitialVariables_staticInit(), GDInitialVariables_instance));
}


void GDInitialVariables_reset(GDInitialVariables* this) {
}

