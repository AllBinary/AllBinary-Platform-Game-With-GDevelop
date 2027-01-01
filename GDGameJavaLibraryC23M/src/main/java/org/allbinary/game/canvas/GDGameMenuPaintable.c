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


JAVA_REFS_OF(GDGameMenuPaintable, &GameScrollMenuPaintable_refs, -1);



static void GDGameMenuPaintable_staticInitBody(void) {
    GameScrollMenuPaintable_staticInit();
}

void GDGameMenuPaintable_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGameMenuPaintable", GDGameMenuPaintable_staticInitBody);
}

void GDGameMenuPaintable_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameMenuPaintable", "GameScrollMenuPaintable");
    java_register_class_name("GDGameMenuPaintable", "org.allbinary.game.canvas.GDGameMenuPaintable");
    registered = true;
}


void GDGameMenuPaintable_init(GDGameMenuPaintable* this, Paintable* paintable) {
    GDGameMenuPaintable_register();
    GDGameMenuPaintable_staticInit();
        J_S(({ auto jo1 = J_X(J_X(({ MainGameDemoStatePaintable_staticInit(); MainGameDemoStatePaintable_new(J_X(OwnershipPaintable_getInstance()), paintable); }))); auto jo2 = J_X(J_X(OwnershipPaintable_getInstance())); GameScrollMenuPaintable_init(&this->base, jo1, jo2, J_X(GDGameHelpPaintable_getInstance()), J_L(J_X(BasicColorFactory_getInstance())->YELLOW)); }));
}

GDGameMenuPaintable* GDGameMenuPaintable_new(Paintable* paintable) {
    GDGameMenuPaintable* this = JAVA_NEW(GDGameMenuPaintable);
    GDGameMenuPaintable_init(this, paintable);
    return this;
}

