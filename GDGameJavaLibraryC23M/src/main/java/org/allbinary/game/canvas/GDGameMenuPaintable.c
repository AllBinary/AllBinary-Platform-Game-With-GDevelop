// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGameMenuPaintable.h"
#include "org/allbinary/game/paint/MainGameDemoStatePaintable.h"
#include "org/allbinary/game/paint/OwnershipPaintable.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/graphics/paint/Paintable.h"
#if __has_include("org/allbinary/game/canvas/GDGameHelpPaintable.h")
#include "org/allbinary/game/canvas/GDGameHelpPaintable.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif




void GDGameMenuPaintable_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameMenuPaintable_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameMenuPaintable", "GameScrollMenuPaintable");
}


void GDGameMenuPaintable_init(GDGameMenuPaintable* this, Paintable* paintable) {
    GDGameMenuPaintable_register();
    GDGameMenuPaintable_staticInit();
        GameScrollMenuPaintable_init(&this->base, MainGameDemoStatePaintable_new(OwnershipPaintable_getInstance(), paintable), OwnershipPaintable_getInstance(), GDGameHelpPaintable_getInstance(), BasicColorFactory_getInstance()->YELLOW);
}

GDGameMenuPaintable* GDGameMenuPaintable_new(Paintable* paintable) {
    GDGameMenuPaintable* this = java_object_alloc(sizeof(GDGameMenuPaintable), "GDGameMenuPaintable");
    GDGameMenuPaintable_init(this, paintable);
    return this;
}

