// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGameInputMappingHelpPaintable.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/gd/input/GDGameGameInputMappingFactory.h"
#include "org/allbinary/game/paint/help/HelpPaintable.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#if __has_include("org/allbinary/game/gd/input/GDGameGameInputMappingFactory.h")
#include "org/allbinary/game/gd/input/GDGameGameInputMappingFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif


static HelpPaintable* GDGameInputMappingHelpPaintable_SINGLETON;
JAVA_REFS_OF(GDGameInputMappingHelpPaintable, &InputMappingHelpPaintable_refs, -1);







static void GDGameInputMappingHelpPaintable_staticInitBody(void) {
    InputMappingHelpPaintable_staticInit();
    J_S(J_SET(GDGameInputMappingHelpPaintable_SINGLETON, J_X(GDGameInputMappingHelpPaintable_new())));
}

void GDGameInputMappingHelpPaintable_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable", GDGameInputMappingHelpPaintable_staticInitBody);
}

void GDGameInputMappingHelpPaintable_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameInputMappingHelpPaintable", "InputMappingHelpPaintable");
    java_register_class_name("GDGameInputMappingHelpPaintable", "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable");
    java_register_interfaces("GDGameInputMappingHelpPaintable", " AnimationInterface LocationPaintableInterface ");
    java_register_method("GDGameInputMappingHelpPaintable", "<new>", (void*) GDGameInputMappingHelpPaintable_new);
    java_register_method("GDGameInputMappingHelpPaintable", "paintXY", (void*) GDGameInputMappingHelpPaintable_paintXY);
    java_register_method("GDGameInputMappingHelpPaintable", "paintXY(Graphics|int|int|)", (void*) GDGameInputMappingHelpPaintable_paintXY);
    java_register_method("GDGameInputMappingHelpPaintable", "paintXY@4", (void*) GDGameInputMappingHelpPaintable_paintXY);
    java_register_method("GDGameInputMappingHelpPaintable", "paintThreedXYZ", (void*) GDGameInputMappingHelpPaintable_paintThreedXYZ);
    java_register_method("GDGameInputMappingHelpPaintable", "paintThreedXYZ(Graphics|int|int|int|)", (void*) GDGameInputMappingHelpPaintable_paintThreedXYZ);
    java_register_method("GDGameInputMappingHelpPaintable", "paintThreedXYZ@5", (void*) GDGameInputMappingHelpPaintable_paintThreedXYZ);
    java_register_method("GDGameInputMappingHelpPaintable", "nextFrame", (void*) GDGameInputMappingHelpPaintable_nextFrame);
    java_register_method("GDGameInputMappingHelpPaintable", "nextFrame()", (void*) GDGameInputMappingHelpPaintable_nextFrame);
    java_register_method("GDGameInputMappingHelpPaintable", "nextFrame@1", (void*) GDGameInputMappingHelpPaintable_nextFrame);
    registered = true;
}


HelpPaintable* GDGameInputMappingHelpPaintable_getInstance(void) {
    GDGameInputMappingHelpPaintable_staticInit();
        return J_X(J_LS(GDGameInputMappingHelpPaintable_staticInit(), GDGameInputMappingHelpPaintable_SINGLETON));
}


void GDGameInputMappingHelpPaintable_init(GDGameInputMappingHelpPaintable* this) {
    GDGameInputMappingHelpPaintable_register();
    GDGameInputMappingHelpPaintable_staticInit();
        J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(GDGameGameInputMappingFactory_getInstance())); ((typeof(&GDGameGameInputMappingFactory_get)) java_virtual_method(c23_receiver, "get", "get()", (void*) &GDGameGameInputMappingFactory_get))(c23_receiver); }))); InputMappingHelpPaintable_init(&this->base, jo1, J_L(J_X(BasicColorFactory_getInstance())->BLACK), J_L(J_X(BasicColorFactory_getInstance())->YELLOW)); }));
}

GDGameInputMappingHelpPaintable* GDGameInputMappingHelpPaintable_new(void) {
    GDGameInputMappingHelpPaintable* this = JAVA_NEW(GDGameInputMappingHelpPaintable);
    GDGameInputMappingHelpPaintable_init(this);
    return this;
}


void GDGameInputMappingHelpPaintable_paintXY(GDGameInputMappingHelpPaintable* this, Graphics* graphics, int32_t x, int32_t y) {
}


void GDGameInputMappingHelpPaintable_paintThreedXYZ(GDGameInputMappingHelpPaintable* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
}


// throws Exception
void GDGameInputMappingHelpPaintable_nextFrame(GDGameInputMappingHelpPaintable* this) {
}

