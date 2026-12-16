// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.h"


static GDIncludeConfigFactory* GDIncludeConfigFactory_instance;


void GDIncludeConfigFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDIncludeConfigFactory_instance = GDIncludeConfigFactory_new();
}

void GDIncludeConfigFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDIncludeConfigFactory", nullptr);
    java_register_method("GDIncludeConfigFactory", "<new>", (void*) GDIncludeConfigFactory_new);
}

static void GDIncludeConfigFactory_initFields(GDIncludeConfigFactory* this) {
    this->INCLUDE_ALL = 0;
    this->INCLUDE_EVENTS_GROUP = 1;
}

void GDIncludeConfigFactory_init(GDIncludeConfigFactory* this) {
    GDIncludeConfigFactory_register();
    GDIncludeConfigFactory_staticInit();
    GDIncludeConfigFactory_initFields(this);
}

GDIncludeConfigFactory* GDIncludeConfigFactory_new(void) {
    GDIncludeConfigFactory* this = java_object_alloc(sizeof(GDIncludeConfigFactory), "GDIncludeConfigFactory");
    GDIncludeConfigFactory_init(this);
    return this;
}


GDIncludeConfigFactory* GDIncludeConfigFactory_getInstance(void) {
    GDIncludeConfigFactory_staticInit();
        return (GDIncludeConfigFactory_staticInit(), GDIncludeConfigFactory_instance);
}

