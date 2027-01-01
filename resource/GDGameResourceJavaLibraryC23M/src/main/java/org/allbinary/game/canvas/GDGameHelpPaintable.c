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
JAVA_REFS_OF(GDGameHelpPaintable, &HelpPaintable_refs, -1);




static void GDGameHelpPaintable_staticInitBody(void) {
    HelpPaintable_staticInit();
    J_S(J_SET(GDGameHelpPaintable_SINGLETON, J_X(GDGameHelpPaintable_new())));
}

void GDGameHelpPaintable_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGameHelpPaintable", GDGameHelpPaintable_staticInitBody);
}

void GDGameHelpPaintable_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameHelpPaintable", "HelpPaintable");
    java_register_class_name("GDGameHelpPaintable", "org.allbinary.game.canvas.GDGameHelpPaintable");
    java_register_method("GDGameHelpPaintable", "<new>", (void*) GDGameHelpPaintable_new);
    registered = true;
}


HelpPaintable* GDGameHelpPaintable_getInstance(void) {
    GDGameHelpPaintable_staticInit();
        return J_X(J_LS(GDGameHelpPaintable_staticInit(), GDGameHelpPaintable_SINGLETON));
}


void GDGameHelpPaintable_init(GDGameHelpPaintable* this) {
    GDGameHelpPaintable_register();
    GDGameHelpPaintable_staticInit();
        J_S(HelpPaintable_init(&this->base, "Help Screen", J_L(J_X(BasicColorFactory_getInstance())->BLACK), J_L(J_X(BasicColorFactory_getInstance())->RED)));
        J_S(((typeof(&HelpPaintable_setInputInfoP)) java_virtual_method(this, "setInputInfoP", "setInputInfoP(String[]|)", (void*) &HelpPaintable_setInputInfoP))((void*) this, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 2, (const char*[]){ "Line 1", "Line 2" })))));
}

GDGameHelpPaintable* GDGameHelpPaintable_new(void) {
    GDGameHelpPaintable* this = JAVA_NEW(GDGameHelpPaintable);
    GDGameHelpPaintable_init(this);
    return this;
}

