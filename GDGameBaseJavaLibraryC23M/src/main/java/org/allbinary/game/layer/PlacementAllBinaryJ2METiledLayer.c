// Generated Code Do Not Modify
#include "org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/game/TiledLayer.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#if __has_include("org/allbinary/game/layer/AllBinaryJ2METiledLayer.h")
#include "org/allbinary/game/layer/AllBinaryJ2METiledLayer.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif







void PlacementAllBinaryJ2METiledLayer_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void PlacementAllBinaryJ2METiledLayer_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("PlacementAllBinaryJ2METiledLayer", "AllBinaryJ2METiledLayer");
    java_register_method("PlacementAllBinaryJ2METiledLayer", "setPosition", (void*) PlacementAllBinaryJ2METiledLayer_setPosition);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "setPosition(int|int|int|)", (void*) PlacementAllBinaryJ2METiledLayer_setPosition);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "setPosition@4", (void*) PlacementAllBinaryJ2METiledLayer_setPosition);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paint", (void*) PlacementAllBinaryJ2METiledLayer_paint);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paint(Graphics|)", (void*) PlacementAllBinaryJ2METiledLayer_paint);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paint@2", (void*) PlacementAllBinaryJ2METiledLayer_paint);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paintPlacementDebug", (void*) PlacementAllBinaryJ2METiledLayer_paintPlacementDebug);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paintPlacementDebug(Graphics|)", (void*) PlacementAllBinaryJ2METiledLayer_paintPlacementDebug);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paintPlacementDebug@2", (void*) PlacementAllBinaryJ2METiledLayer_paintPlacementDebug);
}

static void PlacementAllBinaryJ2METiledLayer_initFields(PlacementAllBinaryJ2METiledLayer* this) {
    this->colorArray = ((int32_t*) java_array_from(sizeof(int32_t), sizeof((int32_t[]){ ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()->RED); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }), ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()->GREEN); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }), ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()->YELLOW); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }), ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()->BLUE); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }) }) / sizeof(int32_t), (int32_t[]){ ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()->RED); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }), ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()->GREEN); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }), ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()->YELLOW); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }), ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()->BLUE); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }) }));
}


void PlacementAllBinaryJ2METiledLayer_init(PlacementAllBinaryJ2METiledLayer* this, int32_t dataId, TiledLayer* tiledLayer, int32_t** i_Map2DArray, int32_t debugColor) {
    PlacementAllBinaryJ2METiledLayer_register();
    PlacementAllBinaryJ2METiledLayer_staticInit();
        AllBinaryJ2METiledLayer_init(&this->base, dataId, tiledLayer, i_Map2DArray, debugColor);
        PlacementAllBinaryJ2METiledLayer_initFields(this);
}

PlacementAllBinaryJ2METiledLayer* PlacementAllBinaryJ2METiledLayer_new(int32_t dataId, TiledLayer* tiledLayer, int32_t** i_Map2DArray, int32_t debugColor) {
    PlacementAllBinaryJ2METiledLayer* this = java_object_alloc(sizeof(PlacementAllBinaryJ2METiledLayer), "PlacementAllBinaryJ2METiledLayer");
    PlacementAllBinaryJ2METiledLayer_init(this, dataId, tiledLayer, i_Map2DArray, debugColor);
    return this;
}


void PlacementAllBinaryJ2METiledLayer_setPosition(PlacementAllBinaryJ2METiledLayer* this, int32_t x, int32_t y, int32_t z) {
        AllBinaryJ2METiledLayer_setPosition((&this->base), x, y, z);
}


void PlacementAllBinaryJ2METiledLayer_paint(PlacementAllBinaryJ2METiledLayer* this, Graphics* graphics) {
        AllBinaryJ2METiledLayer_paint((&this->base), graphics);
}


void PlacementAllBinaryJ2METiledLayer_paintPlacementDebug(PlacementAllBinaryJ2METiledLayer* this, Graphics* graphics) {
}

