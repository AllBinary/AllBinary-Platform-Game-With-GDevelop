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


JAVA_REFS_OF(PlacementAllBinaryJ2METiledLayer, &AllBinaryJ2METiledLayer_refs, JAVA_FIELD_OFFSET(PlacementAllBinaryJ2METiledLayer, colorArray), -1);






static void PlacementAllBinaryJ2METiledLayer_staticInitBody(void) {
    AllBinaryJ2METiledLayer_staticInit();
}

void PlacementAllBinaryJ2METiledLayer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer", PlacementAllBinaryJ2METiledLayer_staticInitBody);
}

void PlacementAllBinaryJ2METiledLayer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("PlacementAllBinaryJ2METiledLayer", "AllBinaryJ2METiledLayer");
    java_register_class_name("PlacementAllBinaryJ2METiledLayer", "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer");
    java_register_method("PlacementAllBinaryJ2METiledLayer", "setPosition", (void*) PlacementAllBinaryJ2METiledLayer_setPosition);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "setPosition(int|int|int|)", (void*) PlacementAllBinaryJ2METiledLayer_setPosition);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "setPosition@4", (void*) PlacementAllBinaryJ2METiledLayer_setPosition);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paint", (void*) PlacementAllBinaryJ2METiledLayer_paint);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paint(Graphics|)", (void*) PlacementAllBinaryJ2METiledLayer_paint);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paint@2", (void*) PlacementAllBinaryJ2METiledLayer_paint);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paintPlacementDebug", (void*) PlacementAllBinaryJ2METiledLayer_paintPlacementDebug);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paintPlacementDebug(Graphics|)", (void*) PlacementAllBinaryJ2METiledLayer_paintPlacementDebug);
    java_register_method("PlacementAllBinaryJ2METiledLayer", "paintPlacementDebug@2", (void*) PlacementAllBinaryJ2METiledLayer_paintPlacementDebug);
    registered = true;
}

static void PlacementAllBinaryJ2METiledLayer_initFields(PlacementAllBinaryJ2METiledLayer* this) {
    J_S(J_SET(this->colorArray, J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_X(BasicColorFactory_getInstance())->RED)); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_X(BasicColorFactory_getInstance())->GREEN)); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }))); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_X(BasicColorFactory_getInstance())->YELLOW)); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }))); ((int32_t*) JAVA_ARRAY_FROM(int32_t, 4, (int32_t[]){ jo1, jo2, jo3, J_X(({ void* c23_receiver = (void*) (J_L(J_X(BasicColorFactory_getInstance())->BLUE)); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); })) })); }))));
}


void PlacementAllBinaryJ2METiledLayer_init(PlacementAllBinaryJ2METiledLayer* this, int32_t dataId, TiledLayer* tiledLayer, int32_t** i_Map2DArray, int32_t debugColor) {
    PlacementAllBinaryJ2METiledLayer_register();
    PlacementAllBinaryJ2METiledLayer_staticInit();
        J_S(AllBinaryJ2METiledLayer_init(&this->base, dataId, tiledLayer, i_Map2DArray, debugColor));
        PlacementAllBinaryJ2METiledLayer_initFields(this);
}

PlacementAllBinaryJ2METiledLayer* PlacementAllBinaryJ2METiledLayer_new(int32_t dataId, TiledLayer* tiledLayer, int32_t** i_Map2DArray, int32_t debugColor) {
    PlacementAllBinaryJ2METiledLayer* this = JAVA_NEW(PlacementAllBinaryJ2METiledLayer);
    PlacementAllBinaryJ2METiledLayer_init(this, dataId, tiledLayer, i_Map2DArray, debugColor);
    return this;
}


void PlacementAllBinaryJ2METiledLayer_setPosition(PlacementAllBinaryJ2METiledLayer* this, int32_t x, int32_t y, int32_t z) {
        J_S(AllBinaryJ2METiledLayer_setPosition((&this->base), x, y, z));
}


void PlacementAllBinaryJ2METiledLayer_paint(PlacementAllBinaryJ2METiledLayer* this, Graphics* graphics) {
        J_S(AllBinaryJ2METiledLayer_paint((&this->base), graphics));
}


void PlacementAllBinaryJ2METiledLayer_paintPlacementDebug(PlacementAllBinaryJ2METiledLayer* this, Graphics* graphics) {
}

