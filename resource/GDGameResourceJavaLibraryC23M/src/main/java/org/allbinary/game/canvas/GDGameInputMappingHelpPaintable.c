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






void GDGameInputMappingHelpPaintable_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameInputMappingHelpPaintable_SINGLETON = GDGameInputMappingHelpPaintable_new();
}

void GDGameInputMappingHelpPaintable_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameInputMappingHelpPaintable", "InputMappingHelpPaintable");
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
}


HelpPaintable* GDGameInputMappingHelpPaintable_getInstance(void) {
    GDGameInputMappingHelpPaintable_staticInit();
        return (GDGameInputMappingHelpPaintable_staticInit(), GDGameInputMappingHelpPaintable_SINGLETON);
}


void GDGameInputMappingHelpPaintable_init(GDGameInputMappingHelpPaintable* this) {
    GDGameInputMappingHelpPaintable_register();
    GDGameInputMappingHelpPaintable_staticInit();
        InputMappingHelpPaintable_init(&this->base, ({ void* c23_receiver = (void*) (GDGameGameInputMappingFactory_getInstance()); ((typeof(&GDGameGameInputMappingFactory_get)) java_virtual_method(c23_receiver, "get", "get()", (void*) &GDGameGameInputMappingFactory_get))(c23_receiver); }), BasicColorFactory_getInstance()->BLACK, BasicColorFactory_getInstance()->YELLOW);
}

GDGameInputMappingHelpPaintable* GDGameInputMappingHelpPaintable_new(void) {
    GDGameInputMappingHelpPaintable* this = java_object_alloc(sizeof(GDGameInputMappingHelpPaintable), "GDGameInputMappingHelpPaintable");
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

