// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDObjectStrings.h"


static GDObjectStrings* GDObjectStrings_instance;


void GDObjectStrings_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDObjectStrings_instance = GDObjectStrings_new();
}

void GDObjectStrings_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDObjectStrings", nullptr);
    java_register_method("GDObjectStrings", "<new>", (void*) GDObjectStrings_new);
}

static void GDObjectStrings_initFields(GDObjectStrings* this) {
    this->GDOBJECT = "GDObject";
    this->NAME = "name";
    this->GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null";
    this->CALLING_GDNODE = " calling GDNode: ";
}

void GDObjectStrings_init(GDObjectStrings* this) {
    GDObjectStrings_register();
    GDObjectStrings_staticInit();
    GDObjectStrings_initFields(this);
}

GDObjectStrings* GDObjectStrings_new(void) {
    GDObjectStrings* this = java_object_alloc(sizeof(GDObjectStrings), "GDObjectStrings");
    GDObjectStrings_init(this);
    return this;
}


GDObjectStrings* GDObjectStrings_getInstance(void) {
    GDObjectStrings_staticInit();
        return (GDObjectStrings_staticInit(), GDObjectStrings_instance);
}

