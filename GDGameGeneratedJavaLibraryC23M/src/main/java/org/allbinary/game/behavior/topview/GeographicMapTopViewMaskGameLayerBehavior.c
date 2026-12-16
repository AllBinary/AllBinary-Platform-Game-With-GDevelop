// Generated Code Do Not Modify
#include "org/allbinary/game/behavior/topview/GeographicMapTopViewMaskGameLayerBehavior.h"
#include "org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.h"
#include "org/allbinary/game/layer/AllBinaryTiledLayer.h"
#include "org/allbinary/game/layer/GDCustomGameLayer.h"
#include "org/allbinary/game/physics/acceleration/GravityUtil.h"
#include "org/allbinary/game/physics/velocity/VelocityProperties.h"
#include "org/allbinary/graphics/GPoint.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/layer/AllBinaryLayer.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellType.h"
#include "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/view/ViewPositionBase.h"
#if __has_include("org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h")
#include "org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/TopViewCharacterInterface.h")
#include "org/allbinary/game/behavior/topview/TopViewCharacterInterface.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/IndexedAnimation.h")
#include "org/allbinary/game/behavior/topview/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/physics/acceleration/IndexedAnimation.h")
#include "org/allbinary/game/physics/acceleration/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/IndexedAnimation.h")
#include "org/allbinary/game/physics/velocity/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/graphics/IndexedAnimation.h")
#include "org/allbinary/graphics/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/graphics/IndexedAnimation.h")
#include "org/allbinary/graphics/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/layer/IndexedAnimation.h")
#include "org/allbinary/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/IndexedAnimation.h")
#include "org/allbinary/logic/communication/log/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/util/IndexedAnimation.h")
#include "org/allbinary/util/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/util/IndexedAnimation.h")
#include "org/allbinary/util/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/view/IndexedAnimation.h")
#include "org/allbinary/view/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMap.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/IndexedAnimation.h")
#include "org/allbinary/game/behavior/topview/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/physics/acceleration/IndexedAnimation.h")
#include "org/allbinary/game/physics/acceleration/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/IndexedAnimation.h")
#include "org/allbinary/game/physics/velocity/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/graphics/IndexedAnimation.h")
#include "org/allbinary/graphics/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/graphics/IndexedAnimation.h")
#include "org/allbinary/graphics/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/layer/IndexedAnimation.h")
#include "org/allbinary/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/IndexedAnimation.h")
#include "org/allbinary/logic/communication/log/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/util/IndexedAnimation.h")
#include "org/allbinary/util/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/util/IndexedAnimation.h")
#include "org/allbinary/util/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/view/IndexedAnimation.h")
#include "org/allbinary/view/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMap.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/IndexedAnimation.h")
#include "org/allbinary/game/behavior/topview/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/physics/acceleration/IndexedAnimation.h")
#include "org/allbinary/game/physics/acceleration/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/IndexedAnimation.h")
#include "org/allbinary/game/physics/velocity/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/graphics/IndexedAnimation.h")
#include "org/allbinary/graphics/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/graphics/IndexedAnimation.h")
#include "org/allbinary/graphics/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/layer/IndexedAnimation.h")
#include "org/allbinary/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/IndexedAnimation.h")
#include "org/allbinary/logic/communication/log/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/IndexedAnimation.h")
#include "org/allbinary/media/graphics/geography/map/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/util/IndexedAnimation.h")
#include "org/allbinary/util/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/util/IndexedAnimation.h")
#include "org/allbinary/util/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/view/IndexedAnimation.h")
#include "org/allbinary/view/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMap.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMap.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/behavior/topview/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/layer/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/layer/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/game/physics/acceleration/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/physics/acceleration/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/physics/velocity/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/graphics/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/graphics/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/graphics/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/graphics/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/layer/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/layer/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/logic/communication/log/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/util/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/util/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/view/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/view/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMap.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/BasicDecimal.h")
#include "org/allbinary/game/behavior/topview/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/acceleration/BasicDecimal.h")
#include "org/allbinary/game/physics/acceleration/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/layer/BasicDecimal.h")
#include "org/allbinary/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/BasicDecimal.h")
#include "org/allbinary/logic/communication/log/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/behavior/topview/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/layer/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/layer/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/game/physics/acceleration/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/physics/acceleration/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/game/physics/velocity/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/graphics/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/graphics/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/graphics/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/graphics/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/layer/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/layer/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/logic/communication/log/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/util/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/util/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/view/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/view/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMap.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/BasicDecimal.h")
#include "org/allbinary/game/behavior/topview/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/layer/BasicDecimal.h")
#include "org/allbinary/game/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/acceleration/BasicDecimal.h")
#include "org/allbinary/game/physics/acceleration/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/BasicDecimal.h")
#include "org/allbinary/game/physics/velocity/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/graphics/BasicDecimal.h")
#include "org/allbinary/graphics/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/layer/BasicDecimal.h")
#include "org/allbinary/layer/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/BasicDecimal.h")
#include "org/allbinary/logic/communication/log/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/BasicDecimal.h")
#include "org/allbinary/media/graphics/geography/map/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/util/BasicDecimal.h")
#include "org/allbinary/util/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/view/BasicDecimal.h")
#include "org/allbinary/view/BasicDecimal.h"
#endif
#if __has_include("org/allbinary/logic/math/BasicDecimal.h")
#include "org/allbinary/logic/math/BasicDecimal.h"
#endif





static BasicArrayList* GeographicMapTopViewMaskGameLayerBehavior_get(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, BasicArrayList* geographicMapCellPositionList, AllBinaryLayer* layer, int32_t x, int32_t y);

static GeographicMapCellPosition* GeographicMapTopViewMaskGameLayerBehavior_getLeftPosition(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, AllBinaryLayer* layer);

static GeographicMapCellPosition* GeographicMapTopViewMaskGameLayerBehavior_getRightPosition(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, AllBinaryLayer* layer);







void GeographicMapTopViewMaskGameLayerBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GeographicMapTopViewMaskGameLayerBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GeographicMapTopViewMaskGameLayerBehavior", "GeographicMapTopViewLayerBehavior");
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "gravity", (void*) GeographicMapTopViewMaskGameLayerBehavior_gravity);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "gravity(VelocityProperties|BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_gravity);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "gravity@5", (void*) GeographicMapTopViewMaskGameLayerBehavior_gravity);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "get", (void*) GeographicMapTopViewMaskGameLayerBehavior_get);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "get(BasicGeographicMap[]|BasicArrayList|AllBinaryLayer|int|int|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_get);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "get@6", (void*) GeographicMapTopViewMaskGameLayerBehavior_get);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getLeftPosition", (void*) GeographicMapTopViewMaskGameLayerBehavior_getLeftPosition);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getLeftPosition(BasicGeographicMap[]|AllBinaryLayer|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_getLeftPosition);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getLeftPosition@3", (void*) GeographicMapTopViewMaskGameLayerBehavior_getLeftPosition);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getRightPosition", (void*) GeographicMapTopViewMaskGameLayerBehavior_getRightPosition);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getRightPosition(BasicGeographicMap[]|AllBinaryLayer|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_getRightPosition);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getRightPosition@3", (void*) GeographicMapTopViewMaskGameLayerBehavior_getRightPosition);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation", (void*) GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap[]|GeographicMapCellType[]|VelocityProperties|AllBinaryLayer|int|int|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation@7", (void*) GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap", (void*) GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(BasicGeographicMap[]|GeographicMapCellType[]|BasicArrayList|VelocityProperties|AllBinaryLayer|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap@6", (void*) GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "moveAndLand", (void*) GeographicMapTopViewMaskGameLayerBehavior_moveAndLand);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "moveAndLand(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|VelocityProperties|AllBinaryLayer|int|int|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_moveAndLand);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "moveAndLand@8", (void*) GeographicMapTopViewMaskGameLayerBehavior_moveAndLand);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "move", (void*) GeographicMapTopViewMaskGameLayerBehavior_move);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "move(BasicGeographicMap[]|GeographicMapCellType[]|VelocityProperties|AllBinaryLayer|int|int|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_move);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "move@7", (void*) GeographicMapTopViewMaskGameLayerBehavior_move);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "left", (void*) GeographicMapTopViewMaskGameLayerBehavior_left);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "left(BasicGeographicMap[]|GeographicMapCellType[]|VelocityProperties|AllBinaryLayer|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_left);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "left@5", (void*) GeographicMapTopViewMaskGameLayerBehavior_left);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "right", (void*) GeographicMapTopViewMaskGameLayerBehavior_right);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "right(BasicGeographicMap[]|GeographicMapCellType[]|VelocityProperties|AllBinaryLayer|)", (void*) GeographicMapTopViewMaskGameLayerBehavior_right);
    java_register_method("GeographicMapTopViewMaskGameLayerBehavior", "right@5", (void*) GeographicMapTopViewMaskGameLayerBehavior_right);
}

static void GeographicMapTopViewMaskGameLayerBehavior_initFields(GeographicMapTopViewMaskGameLayerBehavior* this) {
    this->logUtil = LogUtil_getInstance();
    this->gravityUtil = GravityUtil_getInstance();
    this->geographicMapBehavior = MultiGeographicMapBehavior_new();
    this->unsafeGeographicMapCellPositionList = BasicArrayListD_new();
    this->unsafePossibleGeographicMapCellPositionList = BasicArrayListD_new();
    
}


void GeographicMapTopViewMaskGameLayerBehavior_init(GeographicMapTopViewMaskGameLayerBehavior* this, int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY) {
    GeographicMapTopViewMaskGameLayerBehavior_register();
    GeographicMapTopViewMaskGameLayerBehavior_staticInit();
        GeographicMapTopViewLayerBehavior_init(&this->base, maxGravityActionIndex);
        GeographicMapTopViewMaskGameLayerBehavior_initFields(this);
        this->autoStepBlocks = autoStepBlocks;
}

GeographicMapTopViewMaskGameLayerBehavior* GeographicMapTopViewMaskGameLayerBehavior_new(int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY) {
    GeographicMapTopViewMaskGameLayerBehavior* this = java_object_alloc(sizeof(GeographicMapTopViewMaskGameLayerBehavior), "GeographicMapTopViewMaskGameLayerBehavior");
    GeographicMapTopViewMaskGameLayerBehavior_init(this, maxGravityActionIndex, autoStepBlocks, offsetY);
    return this;
}


// throws Exception
void GeographicMapTopViewMaskGameLayerBehavior_gravity(GeographicMapTopViewMaskGameLayerBehavior* this, VelocityProperties* velocityProperties, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition) {
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            ({ void* c23_receiver = (void*) (this->geographicMapBehavior); ((typeof(&MultiGeographicMapBehavior_getCellTypeAt)) java_virtual_method(c23_receiver, "getCellTypeAt", "getCellTypeAt(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|)", (void*) &MultiGeographicMapBehavior_getCellTypeAt))(c23_receiver, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition); });
            bool hasSolidBlock = ((typeof(&GeographicMapTopViewLayerBehavior_hasSolidBlock)) java_virtual_method(this, "hasSolidBlock", "hasSolidBlock(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_hasSolidBlock))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                ({ void* c23_receiver = (void*) (this->gravityUtil); ((typeof(&GravityUtil_process)) java_virtual_method(c23_receiver, "process", "process(BasicVelocityProperties|int|)", (void*) &GravityUtil_process))(c23_receiver, velocityProperties, this->gravityUtil->GAME_GRAVITY_VELOCITY); });
                ({ void* c23_receiver = (void*) (velocityProperties); ((typeof(&VelocityProperties_limitXYToForwardAndReverseMaxVelocity)) java_virtual_method(c23_receiver, "limitXYToForwardAndReverseMaxVelocity", "limitXYToForwardAndReverseMaxVelocity()", (void*) &VelocityProperties_limitXYToForwardAndReverseMaxVelocity))(c23_receiver); });
                ((typeof(&TopViewGameLayerBehavior_gravity)) java_virtual_method(this, "gravity", "gravity()", (void*) &TopViewGameLayerBehavior_gravity))((void*) this);
            } else {
            }
        }
}


// throws Exception
static BasicArrayList* GeographicMapTopViewMaskGameLayerBehavior_get(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, BasicArrayList* geographicMapCellPositionList, AllBinaryLayer* layer, int32_t x, int32_t y) {
        GDCustomGameLayer* customGameLayer = ((GDCustomGameLayer*) layer);
        int32_t frame = ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(c23_receiver, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(c23_receiver); })); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); });
        Rectangle* maskRectangle = customGameLayer->base.rectangleArrayOfArrays[customGameLayer->base.gdObject->animation][frame];
        GPoint* maskPoint = ({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getPoint)) java_virtual_method(c23_receiver, "getPoint", "getPoint()", (void*) &Rectangle_getPoint))(c23_receiver); });
        ViewPositionBase* viewPosition = ({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(c23_receiver, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))(c23_receiver); });
        int32_t viewX = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); });
        int32_t viewY = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); });
        int32_t xCellPosition = viewX + ({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }) + -x;
        int32_t yCellPosition = viewY + ({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }) + -y;
        int32_t x2CellPosition = viewX + ({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }) + -x + ({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Rectangle_getWidth))(c23_receiver); });
        int32_t y2CellPosition = viewY + ({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }) + -y + ({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Rectangle_getHeight))(c23_receiver); });
        return ({ void* c23_receiver = (void*) (geographicMapInterfaceArray[0]); ((typeof(&BasicGeographicMap_getCellPositionAtNoThrow)) java_virtual_method(c23_receiver, "getCellPositionAtNoThrow", "getCellPositionAtNoThrow(int|int|int|int|BasicArrayList|)", (void*) &BasicGeographicMap_getCellPositionAtNoThrow))(c23_receiver, xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList); });
}


// throws Exception
static GeographicMapCellPosition* GeographicMapTopViewMaskGameLayerBehavior_getLeftPosition(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, AllBinaryLayer* layer) {
        GDCustomGameLayer* customGameLayer = ((GDCustomGameLayer*) layer);
        int32_t frame = ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(c23_receiver, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(c23_receiver); })); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); });
        Rectangle* maskRectangle = customGameLayer->base.rectangleArrayOfArrays[customGameLayer->base.gdObject->animation][frame];
        GPoint* maskPoint = ({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getPoint)) java_virtual_method(c23_receiver, "getPoint", "getPoint()", (void*) &Rectangle_getPoint))(c23_receiver); });
        ViewPositionBase* viewPosition = ({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(c23_receiver, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))(c23_receiver); });
        int32_t viewX = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); });
        int32_t viewY = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); });
        int32_t xCellPosition = viewX + ({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); });
        int32_t yCellPosition = viewY + ({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }) + ({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Rectangle_getHeight))(c23_receiver); });
        return ({ void* c23_receiver = (void*) (geographicMapInterfaceArray[0]); ((typeof(&BasicGeographicMap_getCellPositionAtXYNoThrow)) java_virtual_method(c23_receiver, "getCellPositionAtXYNoThrow", "getCellPositionAtXYNoThrow(int|int|)", (void*) &BasicGeographicMap_getCellPositionAtXYNoThrow))(c23_receiver, xCellPosition, yCellPosition); });
}


// throws Exception
static GeographicMapCellPosition* GeographicMapTopViewMaskGameLayerBehavior_getRightPosition(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, AllBinaryLayer* layer) {
        GDCustomGameLayer* customGameLayer = ((GDCustomGameLayer*) layer);
        int32_t frame = ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(c23_receiver, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(c23_receiver); })); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); });
        Rectangle* maskRectangle = customGameLayer->base.rectangleArrayOfArrays[customGameLayer->base.gdObject->animation][frame];
        GPoint* maskPoint = ({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getPoint)) java_virtual_method(c23_receiver, "getPoint", "getPoint()", (void*) &Rectangle_getPoint))(c23_receiver); });
        ViewPositionBase* viewPosition = ({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(c23_receiver, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))(c23_receiver); });
        int32_t viewX = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); });
        int32_t viewY = ({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); });
        int32_t xCellPosition = viewX + ({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }) + ({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Rectangle_getWidth))(c23_receiver); });
        int32_t yCellPosition = viewY + ({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }) + ({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Rectangle_getHeight))(c23_receiver); });
        return ({ void* c23_receiver = (void*) (geographicMapInterfaceArray[0]); ((typeof(&BasicGeographicMap_getCellPositionAtXYNoThrow)) java_virtual_method(c23_receiver, "getCellPositionAtXYNoThrow", "getCellPositionAtXYNoThrow(int|int|)", (void*) &BasicGeographicMap_getCellPositionAtXYNoThrow))(c23_receiver, xCellPosition, yCellPosition); });
}


// throws Exception
GeographicMapCellPosition* (GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) {
        BasicArrayList* geographicMapCellPositionList = this->unsafeGeographicMapCellPositionList;
        GeographicMapTopViewMaskGameLayerBehavior_get(this, geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y);
        GeographicMapCellPosition* geographicMapCellPosition = ((typeof(&GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap)) java_virtual_method(this, "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap", "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(BasicGeographicMap[]|GeographicMapCellType[]|BasicArrayList|VelocityProperties|AllBinaryLayer|)", (void*) &GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap))(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        } else {
        }
        return geographicMapCellPosition;
}


// throws Exception
GeographicMapCellPosition* (GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, BasicArrayList* geographicMapCellPositionList, VelocityProperties* velocityProperties, AllBinaryLayer* layer) {
        ({ void* c23_receiver = (void*) (this->unsafePossibleGeographicMapCellPositionList); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
        if (({ void* c23_receiver = (void*) (geographicMapCellPositionList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) > 0) {
            int32_t size = ({ void* c23_receiver = (void*) (geographicMapCellPositionList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
            for (int32_t index = 0; index < size; index++) {
                GeographicMapCellPosition* possibleStepGeographicMapCellPosition = ((GeographicMapCellPosition*) ({ void* c23_receiver = (void*) (geographicMapCellPositionList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
                AllBinaryTiledLayer* tiledLayer = ({ void* c23_receiver = (void*) (geographicMapInterfaceArray[0]); ((typeof(&BasicGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(c23_receiver, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BasicGeographicMap_getAllBinaryTiledLayer))(c23_receiver); });
                if (({ void* c23_receiver = (void*) (possibleStepGeographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }) > 0 && ({ void* c23_receiver = (void*) (possibleStepGeographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); }) > 0 && ({ void* c23_receiver = (void*) (possibleStepGeographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }) < ({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&AllBinaryTiledLayer_getColumns)) java_virtual_method(c23_receiver, "getColumns", "getColumns()", (void*) &AllBinaryTiledLayer_getColumns))(c23_receiver); }) && ({ void* c23_receiver = (void*) (possibleStepGeographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); }) < ({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&AllBinaryTiledLayer_getRows)) java_virtual_method(c23_receiver, "getRows", "getRows()", (void*) &AllBinaryTiledLayer_getRows))(c23_receiver); })) {
                    ({ void* c23_receiver = (void*) (this->geographicMapBehavior); ((typeof(&MultiGeographicMapBehavior_getCellTypeAt)) java_virtual_method(c23_receiver, "getCellTypeAt", "getCellTypeAt(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|)", (void*) &MultiGeographicMapBehavior_getCellTypeAt))(c23_receiver, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition); });
                    bool hasSolidBlock = ((typeof(&GeographicMapTopViewLayerBehavior_hasSolidBlock)) java_virtual_method(this, "hasSolidBlock", "hasSolidBlock(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_hasSolidBlock))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray);
                    bool hasOffMap = ((typeof(&GeographicMapTopViewLayerBehavior_isOffMap)) java_virtual_method(this, "isOffMap", "isOffMap(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_isOffMap))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray);
                    if (hasSolidBlock || hasOffMap) {
                        return (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                    } else {
                        ({ void* c23_receiver = (void*) (this->unsafePossibleGeographicMapCellPositionList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, possibleStepGeographicMapCellPosition); });
                    }
                }
            }
            if (({ void* c23_receiver = (void*) (this->unsafePossibleGeographicMapCellPositionList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) > 0) {
                return ((GeographicMapCellPosition*) ({ void* c23_receiver = (void*) (this->unsafePossibleGeographicMapCellPositionList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); }));
            }
        } else {
        }
        return (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
}


// throws Exception
void (GeographicMapTopViewMaskGameLayerBehavior_moveAndLand)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) {
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            TopViewCharacterInterface* topViewCharacterInterface = (((TopViewCharacterInterface*) layer));
            TopViewCharacterInterface_terrainMove(topViewCharacterInterface, geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
}


// throws Exception
bool (GeographicMapTopViewMaskGameLayerBehavior_move)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) {
        GeographicMapCellPosition* geographicMapCellPosition = ((typeof(&GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation)) java_virtual_method(this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation", "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap[]|GeographicMapCellType[]|VelocityProperties|AllBinaryLayer|int|int|)", (void*) &GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation))(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        ((typeof(&GeographicMapTopViewMaskGameLayerBehavior_moveAndLand)) java_virtual_method(this, "moveAndLand", "moveAndLand(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|VelocityProperties|AllBinaryLayer|int|int|)", (void*) &GeographicMapTopViewMaskGameLayerBehavior_moveAndLand))(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return false;
        } else {
            return true;
        }
}


// throws Exception
void (GeographicMapTopViewMaskGameLayerBehavior_left)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer) {
        GeographicMapCellPosition* geographicMapCellPosition = GeographicMapTopViewMaskGameLayerBehavior_getLeftPosition(this, geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition* possibleStepGeographicMapCellPosition = ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (geographicMapInterfaceArray[0]); ((typeof(&BasicGeographicMap_getGeographicMapCellPositionFactory)) java_virtual_method(c23_receiver, "getGeographicMapCellPositionFactory", "getGeographicMapCellPositionFactory()", (void*) &BasicGeographicMap_getGeographicMapCellPositionFactory))(c23_receiver); })); ((typeof(&BasicGeographicMapCellPositionFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|int|)", (void*) &BasicGeographicMapCellPositionFactory_getAt))(c23_receiver, ({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }), ({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); }) - 1); });
            ({ void* c23_receiver = (void*) (this->geographicMapBehavior); ((typeof(&MultiGeographicMapBehavior_getCellTypeAt)) java_virtual_method(c23_receiver, "getCellTypeAt", "getCellTypeAt(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|)", (void*) &MultiGeographicMapBehavior_getCellTypeAt))(c23_receiver, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition); });
            bool hasSolidBlock = ((typeof(&GeographicMapTopViewLayerBehavior_hasSolidBlock)) java_virtual_method(this, "hasSolidBlock", "hasSolidBlock(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_hasSolidBlock))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray);
            TopViewCharacterInterface* topViewCharacterInterface = (((TopViewCharacterInterface*) layer));
            if (hasSolidBlock) {
                if (this->autoStepBlocks) {
                    TopViewCharacterInterface_leftp(topViewCharacterInterface);
                } else {
                    ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (velocityProperties); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); })); ((typeof(&BasicDecimal_setint)) java_virtual_method(c23_receiver, "setint", "setint(int|)", (void*) &BasicDecimal_setint))(c23_receiver, 0); });
                }
            } else {
                TopViewCharacterInterface_leftp(topViewCharacterInterface);
            }
        }
}


// throws Exception
void (GeographicMapTopViewMaskGameLayerBehavior_right)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer) {
        GeographicMapCellPosition* geographicMapCellPosition = GeographicMapTopViewMaskGameLayerBehavior_getRightPosition(this, geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition* possibleStepGeographicMapCellPosition = ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (geographicMapInterfaceArray[0]); ((typeof(&BasicGeographicMap_getGeographicMapCellPositionFactory)) java_virtual_method(c23_receiver, "getGeographicMapCellPositionFactory", "getGeographicMapCellPositionFactory()", (void*) &BasicGeographicMap_getGeographicMapCellPositionFactory))(c23_receiver); })); ((typeof(&BasicGeographicMapCellPositionFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|int|)", (void*) &BasicGeographicMapCellPositionFactory_getAt))(c23_receiver, ({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }), ({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); }) - 1); });
            ({ void* c23_receiver = (void*) (this->geographicMapBehavior); ((typeof(&MultiGeographicMapBehavior_getCellTypeAt)) java_virtual_method(c23_receiver, "getCellTypeAt", "getCellTypeAt(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|)", (void*) &MultiGeographicMapBehavior_getCellTypeAt))(c23_receiver, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition); });
            bool hasSolidBlock = ((typeof(&GeographicMapTopViewLayerBehavior_hasSolidBlock)) java_virtual_method(this, "hasSolidBlock", "hasSolidBlock(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_hasSolidBlock))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray);
            TopViewCharacterInterface* topViewCharacterInterface = (((TopViewCharacterInterface*) layer));
            if (hasSolidBlock) {
                if (this->autoStepBlocks) {
                    TopViewCharacterInterface_rightp(topViewCharacterInterface);
                } else {
                    ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (velocityProperties); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); })); ((typeof(&BasicDecimal_setint)) java_virtual_method(c23_receiver, "setint", "setint(int|)", (void*) &BasicDecimal_setint))(c23_receiver, 0); });
                }
            } else {
                TopViewCharacterInterface_rightp(topViewCharacterInterface);
            }
        }
}

