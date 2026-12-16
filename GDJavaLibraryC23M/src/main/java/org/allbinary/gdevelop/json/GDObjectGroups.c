// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDObjectGroups.h"



void GDObjectGroups_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDObjectGroups_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDObjectGroups", nullptr);
    java_register_method("GDObjectGroups", "<new>", (void*) GDObjectGroups_new);
}

void GDObjectGroups_init(GDObjectGroups* this) {
    GDObjectGroups_register();
    GDObjectGroups_staticInit();
}

GDObjectGroups* GDObjectGroups_new(void) {
    GDObjectGroups* this = java_object_alloc(sizeof(GDObjectGroups), "GDObjectGroups");
    GDObjectGroups_init(this);
    return this;
}

