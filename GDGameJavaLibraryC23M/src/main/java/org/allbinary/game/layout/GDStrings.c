// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDStrings.h"


static GDStrings* GDStrings_instance;


void GDStrings_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDStrings_instance = GDStrings_new();
}

void GDStrings_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDStrings", nullptr);
    java_register_method("GDStrings", "<new>", (void*) GDStrings_new);
}

static void GDStrings_initFields(GDStrings* this) {
    this->CANVAS_NEW = "Canvas is to new to process this action: ";
    this->SCENE_NEW = "Scene is to new to process this action: ";
    this->LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: ";
}

void GDStrings_init(GDStrings* this) {
    GDStrings_register();
    GDStrings_staticInit();
    GDStrings_initFields(this);
}

GDStrings* GDStrings_new(void) {
    GDStrings* this = java_object_alloc(sizeof(GDStrings), "GDStrings");
    GDStrings_init(this);
    return this;
}


GDStrings* GDStrings_getInstance(void) {
    GDStrings_staticInit();
        return (GDStrings_staticInit(), GDStrings_instance);
}

