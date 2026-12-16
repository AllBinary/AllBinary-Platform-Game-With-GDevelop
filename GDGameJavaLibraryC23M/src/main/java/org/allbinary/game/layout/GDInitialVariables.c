// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDInitialVariables.h"


static GDInitialVariables* GDInitialVariables_instance;



void GDInitialVariables_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDInitialVariables_instance = GDInitialVariables_new();
}

void GDInitialVariables_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDInitialVariables", nullptr);
    java_register_method("GDInitialVariables", "<new>", (void*) GDInitialVariables_new);
    java_register_method("GDInitialVariables", "reset", (void*) GDInitialVariables_reset);
    java_register_method("GDInitialVariables", "reset()", (void*) GDInitialVariables_reset);
    java_register_method("GDInitialVariables", "reset@1", (void*) GDInitialVariables_reset);
}

void GDInitialVariables_init(GDInitialVariables* this) {
    GDInitialVariables_register();
    GDInitialVariables_staticInit();
}

GDInitialVariables* GDInitialVariables_new(void) {
    GDInitialVariables* this = java_object_alloc(sizeof(GDInitialVariables), "GDInitialVariables");
    GDInitialVariables_init(this);
    return this;
}


GDInitialVariables* GDInitialVariables_getInstance(void) {
    GDInitialVariables_staticInit();
        return (GDInitialVariables_staticInit(), GDInitialVariables_instance);
}


void GDInitialVariables_reset(GDInitialVariables* this) {
}

