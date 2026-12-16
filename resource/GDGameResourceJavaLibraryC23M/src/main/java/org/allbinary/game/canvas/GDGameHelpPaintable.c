// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGameHelpPaintable.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif


static HelpPaintable* GDGameHelpPaintable_SINGLETON;



void GDGameHelpPaintable_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameHelpPaintable_SINGLETON = GDGameHelpPaintable_new();
}

void GDGameHelpPaintable_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameHelpPaintable", "HelpPaintable");
    java_register_method("GDGameHelpPaintable", "<new>", (void*) GDGameHelpPaintable_new);
}


HelpPaintable* GDGameHelpPaintable_getInstance(void) {
    GDGameHelpPaintable_staticInit();
        return (GDGameHelpPaintable_staticInit(), GDGameHelpPaintable_SINGLETON);
}


void GDGameHelpPaintable_init(GDGameHelpPaintable* this) {
    GDGameHelpPaintable_register();
    GDGameHelpPaintable_staticInit();
        HelpPaintable_init(&this->base, "Help Screen", BasicColorFactory_getInstance()->BLACK, BasicColorFactory_getInstance()->RED);
        ((typeof(&HelpPaintable_setInputInfoP)) java_virtual_method(this, "setInputInfoP", "setInputInfoP(String[]|)", (void*) &HelpPaintable_setInputInfoP))((void*) this, ((const char**) java_array_from(sizeof(const char*), sizeof((const char*[]){ "Line 1", "Line 2" }) / sizeof(const char*), (const char*[]){ "Line 1", "Line 2" })));
}

GDGameHelpPaintable* GDGameHelpPaintable_new(void) {
    GDGameHelpPaintable* this = java_object_alloc(sizeof(GDGameHelpPaintable), "GDGameHelpPaintable");
    GDGameHelpPaintable_init(this);
    return this;
}

