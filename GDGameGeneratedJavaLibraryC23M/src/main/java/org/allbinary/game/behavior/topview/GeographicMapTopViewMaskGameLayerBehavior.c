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


JAVA_REFS_OF(GeographicMapTopViewMaskGameLayerBehavior, &GeographicMapTopViewLayerBehavior_refs, JAVA_FIELD_OFFSET(GeographicMapTopViewMaskGameLayerBehavior, logUtil), JAVA_FIELD_OFFSET(GeographicMapTopViewMaskGameLayerBehavior, gravityUtil), JAVA_FIELD_OFFSET(GeographicMapTopViewMaskGameLayerBehavior, geographicMapBehavior), JAVA_FIELD_OFFSET(GeographicMapTopViewMaskGameLayerBehavior, unsafeGeographicMapCellPositionList), JAVA_FIELD_OFFSET(GeographicMapTopViewMaskGameLayerBehavior, unsafePossibleGeographicMapCellPositionList), JAVA_FIELD_OFFSET(GeographicMapTopViewMaskGameLayerBehavior, autoStepBlocks), -1);




static BasicArrayList* GeographicMapTopViewMaskGameLayerBehavior_get(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, BasicArrayList* geographicMapCellPositionList, AllBinaryLayer* layer, int32_t x, int32_t y);

static GeographicMapCellPosition* GeographicMapTopViewMaskGameLayerBehavior_getLeftPosition(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, AllBinaryLayer* layer);

static GeographicMapCellPosition* GeographicMapTopViewMaskGameLayerBehavior_getRightPosition(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, AllBinaryLayer* layer);







static void GeographicMapTopViewMaskGameLayerBehavior_staticInitBody(void) {
    GeographicMapTopViewLayerBehavior_staticInit();
}

void GeographicMapTopViewMaskGameLayerBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior", GeographicMapTopViewMaskGameLayerBehavior_staticInitBody);
}

void GeographicMapTopViewMaskGameLayerBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GeographicMapTopViewMaskGameLayerBehavior", "GeographicMapTopViewLayerBehavior");
    java_register_class_name("GeographicMapTopViewMaskGameLayerBehavior", "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior");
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
    registered = true;
}

static void GeographicMapTopViewMaskGameLayerBehavior_initFields(GeographicMapTopViewMaskGameLayerBehavior* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->gravityUtil, J_X(GravityUtil_getInstance())));
    J_S(J_SET(this->geographicMapBehavior, J_X(MultiGeographicMapBehavior_new())));
    J_S(J_SET(this->unsafeGeographicMapCellPositionList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->unsafePossibleGeographicMapCellPositionList, J_X(BasicArrayListD_new())));
    
}


void GeographicMapTopViewMaskGameLayerBehavior_init(GeographicMapTopViewMaskGameLayerBehavior* this, int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY) {
    GeographicMapTopViewMaskGameLayerBehavior_register();
    GeographicMapTopViewMaskGameLayerBehavior_staticInit();
        J_S(GeographicMapTopViewLayerBehavior_init(&this->base, maxGravityActionIndex));
        GeographicMapTopViewMaskGameLayerBehavior_initFields(this);
        J_S(J_SET(this->autoStepBlocks, autoStepBlocks));
}

GeographicMapTopViewMaskGameLayerBehavior* GeographicMapTopViewMaskGameLayerBehavior_new(int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY) {
    GeographicMapTopViewMaskGameLayerBehavior* this = JAVA_NEW(GeographicMapTopViewMaskGameLayerBehavior);
    GeographicMapTopViewMaskGameLayerBehavior_init(this, maxGravityActionIndex, autoStepBlocks, offsetY);
    return this;
}


// throws Exception
void GeographicMapTopViewMaskGameLayerBehavior_gravity(GeographicMapTopViewMaskGameLayerBehavior* this, VelocityProperties* velocityProperties, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition) {
        if (J_X(geographicMapCellPosition != J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->geographicMapBehavior)); ((typeof(&MultiGeographicMapBehavior_getCellTypeAt)) java_virtual_method(c23_receiver, "getCellTypeAt", "getCellTypeAt(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|)", (void*) &MultiGeographicMapBehavior_getCellTypeAt))(c23_receiver, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition); }));
            bool hasSolidBlock = J_X(J_X(((typeof(&GeographicMapTopViewLayerBehavior_hasSolidBlock)) java_virtual_method(this, "hasSolidBlock", "hasSolidBlock(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_hasSolidBlock))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray)));
            if (!hasSolidBlock) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->gravityUtil)); ((typeof(&GravityUtil_process)) java_virtual_method(c23_receiver, "process", "process(BasicVelocityProperties|int|)", (void*) &GravityUtil_process))(c23_receiver, velocityProperties, J_L(J_F(this->gravityUtil)->GAME_GRAVITY_VELOCITY)); }));
                J_S(({ void* c23_receiver = (void*) (velocityProperties); ((typeof(&VelocityProperties_limitXYToForwardAndReverseMaxVelocity)) java_virtual_method(c23_receiver, "limitXYToForwardAndReverseMaxVelocity", "limitXYToForwardAndReverseMaxVelocity()", (void*) &VelocityProperties_limitXYToForwardAndReverseMaxVelocity))(c23_receiver); }));
                J_S(((typeof(&TopViewGameLayerBehavior_gravity)) java_virtual_method(this, "gravity", "gravity()", (void*) &TopViewGameLayerBehavior_gravity))((void*) this));
            } else {
            }
        }
}


// throws Exception
static BasicArrayList* GeographicMapTopViewMaskGameLayerBehavior_get(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, BasicArrayList* geographicMapCellPositionList, AllBinaryLayer* layer, int32_t x, int32_t y) {
        J_VAR(GDCustomGameLayer*, customGameLayer, ((GDCustomGameLayer*) layer));
        int32_t frame = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(c23_receiver, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(c23_receiver); }))); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); })));
        J_VAR(Rectangle*, maskRectangle, J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(customGameLayer->base.rectangleArrayOfArrays), J_L(J_F(customGameLayer->base.gdObject)->animation)))), frame))));
        J_VAR(GPoint*, maskPoint, J_X(({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getPoint)) java_virtual_method(c23_receiver, "getPoint", "getPoint()", (void*) &Rectangle_getPoint))(c23_receiver); })));
        J_VAR(ViewPositionBase*, viewPosition, J_X(({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(c23_receiver, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))(c23_receiver); })));
        int32_t viewX = J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })));
        int32_t viewY = J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })));
        int32_t xCellPosition = J_X(J_X(J_X(viewX + J_X(({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))) + -x));
        int32_t yCellPosition = J_X(J_X(J_X(viewY + J_X(({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))) + -y));
        int32_t x2CellPosition = J_X(J_X(({ auto jo1 = J_X(J_X(J_X(viewX + J_X(({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))) + -x)); jo1 + J_X(({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Rectangle_getWidth))(c23_receiver); })); })));
        int32_t y2CellPosition = J_X(J_X(({ auto jo2 = J_X(J_X(J_X(viewY + J_X(({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))) + -y)); jo2 + J_X(({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Rectangle_getHeight))(c23_receiver); })); })));
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(geographicMapInterfaceArray, 0)))); ((typeof(&BasicGeographicMap_getCellPositionAtNoThrow)) java_virtual_method(c23_receiver, "getCellPositionAtNoThrow", "getCellPositionAtNoThrow(int|int|int|int|BasicArrayList|)", (void*) &BasicGeographicMap_getCellPositionAtNoThrow))(c23_receiver, xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList); })));
}


// throws Exception
static GeographicMapCellPosition* GeographicMapTopViewMaskGameLayerBehavior_getLeftPosition(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, AllBinaryLayer* layer) {
        J_VAR(GDCustomGameLayer*, customGameLayer, ((GDCustomGameLayer*) layer));
        int32_t frame = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(c23_receiver, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(c23_receiver); }))); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); })));
        J_VAR(Rectangle*, maskRectangle, J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(customGameLayer->base.rectangleArrayOfArrays), J_L(J_F(customGameLayer->base.gdObject)->animation)))), frame))));
        J_VAR(GPoint*, maskPoint, J_X(({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getPoint)) java_virtual_method(c23_receiver, "getPoint", "getPoint()", (void*) &Rectangle_getPoint))(c23_receiver); })));
        J_VAR(ViewPositionBase*, viewPosition, J_X(({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(c23_receiver, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))(c23_receiver); })));
        int32_t viewX = J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })));
        int32_t viewY = J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })));
        int32_t xCellPosition = J_X(J_X(viewX + J_X(({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))));
        int32_t yCellPosition = J_X(J_X(({ auto jo1 = J_X(J_X(viewY + J_X(({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })))); jo1 + J_X(({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Rectangle_getHeight))(c23_receiver); })); })));
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(geographicMapInterfaceArray, 0)))); ((typeof(&BasicGeographicMap_getCellPositionAtXYNoThrow)) java_virtual_method(c23_receiver, "getCellPositionAtXYNoThrow", "getCellPositionAtXYNoThrow(int|int|)", (void*) &BasicGeographicMap_getCellPositionAtXYNoThrow))(c23_receiver, xCellPosition, yCellPosition); })));
}


// throws Exception
static GeographicMapCellPosition* GeographicMapTopViewMaskGameLayerBehavior_getRightPosition(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, AllBinaryLayer* layer) {
        J_VAR(GDCustomGameLayer*, customGameLayer, ((GDCustomGameLayer*) layer));
        int32_t frame = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(c23_receiver, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(c23_receiver); }))); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); })));
        J_VAR(Rectangle*, maskRectangle, J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(customGameLayer->base.rectangleArrayOfArrays), J_L(J_F(customGameLayer->base.gdObject)->animation)))), frame))));
        J_VAR(GPoint*, maskPoint, J_X(({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getPoint)) java_virtual_method(c23_receiver, "getPoint", "getPoint()", (void*) &Rectangle_getPoint))(c23_receiver); })));
        J_VAR(ViewPositionBase*, viewPosition, J_X(({ void* c23_receiver = (void*) (customGameLayer); ((typeof(&AllBinaryLayer_getViewPosition)) java_virtual_method(c23_receiver, "getViewPosition", "getViewPosition()", (void*) &AllBinaryLayer_getViewPosition))(c23_receiver); })));
        int32_t viewX = J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })));
        int32_t viewY = J_X(J_X(({ void* c23_receiver = (void*) (viewPosition); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })));
        int32_t xCellPosition = J_X(J_X(({ auto jo1 = J_X(J_X(viewX + J_X(({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })))); jo1 + J_X(({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Rectangle_getWidth))(c23_receiver); })); })));
        int32_t yCellPosition = J_X(J_X(({ auto jo2 = J_X(J_X(viewY + J_X(({ void* c23_receiver = (void*) (maskPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })))); jo2 + J_X(({ void* c23_receiver = (void*) (maskRectangle); ((typeof(&Rectangle_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Rectangle_getHeight))(c23_receiver); })); })));
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(geographicMapInterfaceArray, 0)))); ((typeof(&BasicGeographicMap_getCellPositionAtXYNoThrow)) java_virtual_method(c23_receiver, "getCellPositionAtXYNoThrow", "getCellPositionAtXYNoThrow(int|int|)", (void*) &BasicGeographicMap_getCellPositionAtXYNoThrow))(c23_receiver, xCellPosition, yCellPosition); })));
}


// throws Exception
GeographicMapCellPosition* (GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) {
        J_VAR(BasicArrayList*, geographicMapCellPositionList, J_F(this->unsafeGeographicMapCellPositionList));
        J_S(GeographicMapTopViewMaskGameLayerBehavior_get(this, geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y));
        J_VAR(GeographicMapCellPosition*, geographicMapCellPosition, J_X(((typeof(&GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap)) java_virtual_method(this, "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap", "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(BasicGeographicMap[]|GeographicMapCellType[]|BasicArrayList|VelocityProperties|AllBinaryLayer|)", (void*) &GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap))(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)));
        if (J_X(geographicMapCellPosition == J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return J_X(J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION));
        } else {
        }
        return J_X(geographicMapCellPosition);
}


// throws Exception
GeographicMapCellPosition* (GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, BasicArrayList* geographicMapCellPositionList, VelocityProperties* velocityProperties, AllBinaryLayer* layer) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->unsafePossibleGeographicMapCellPositionList)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
        if (J_X(J_X(({ void* c23_receiver = (void*) (geographicMapCellPositionList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) > 0)) {
            int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (geographicMapCellPositionList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
            for (int32_t index = 0; index < size; index++) {
                J_VAR(GeographicMapCellPosition*, possibleStepGeographicMapCellPosition, J_X(((GeographicMapCellPosition*) J_X(({ void* c23_receiver = (void*) (geographicMapCellPositionList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
                J_VAR(AllBinaryTiledLayer*, tiledLayer, J_X(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(geographicMapInterfaceArray, 0)))); ((typeof(&BasicGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(c23_receiver, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BasicGeographicMap_getAllBinaryTiledLayer))(c23_receiver); })));
                if (J_X(J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (possibleStepGeographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); })) > 0) && J_X(J_X(({ void* c23_receiver = (void*) (possibleStepGeographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); })) > 0)) && J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (possibleStepGeographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }))); (bool) (jo1 < J_X(({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&AllBinaryTiledLayer_getColumns)) java_virtual_method(c23_receiver, "getColumns", "getColumns()", (void*) &AllBinaryTiledLayer_getColumns))(c23_receiver); }))); }))) && J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (possibleStepGeographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); }))); (bool) (jo2 < J_X(({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&AllBinaryTiledLayer_getRows)) java_virtual_method(c23_receiver, "getRows", "getRows()", (void*) &AllBinaryTiledLayer_getRows))(c23_receiver); }))); })))) {
                    J_S(({ void* c23_receiver = (void*) (J_F(this->geographicMapBehavior)); ((typeof(&MultiGeographicMapBehavior_getCellTypeAt)) java_virtual_method(c23_receiver, "getCellTypeAt", "getCellTypeAt(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|)", (void*) &MultiGeographicMapBehavior_getCellTypeAt))(c23_receiver, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition); }));
                    bool hasSolidBlock = J_X(J_X(((typeof(&GeographicMapTopViewLayerBehavior_hasSolidBlock)) java_virtual_method(this, "hasSolidBlock", "hasSolidBlock(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_hasSolidBlock))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray)));
                    bool hasOffMap = J_X(J_X(((typeof(&GeographicMapTopViewLayerBehavior_isOffMap)) java_virtual_method(this, "isOffMap", "isOffMap(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_isOffMap))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray)));
                    if (hasSolidBlock || hasOffMap) {
                        return J_X(J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION));
                    } else {
                        J_S(({ void* c23_receiver = (void*) (J_F(this->unsafePossibleGeographicMapCellPositionList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, possibleStepGeographicMapCellPosition); }));
                    }
                }
            }
            if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->unsafePossibleGeographicMapCellPositionList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) > 0)) {
                return J_X(J_X(((GeographicMapCellPosition*) J_X(({ void* c23_receiver = (void*) (J_F(this->unsafePossibleGeographicMapCellPositionList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))));
            }
        } else {
        }
        return J_X(J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION));
}


// throws Exception
void (GeographicMapTopViewMaskGameLayerBehavior_moveAndLand)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) {
        if (J_X(geographicMapCellPosition != J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            J_VAR(TopViewCharacterInterface*, topViewCharacterInterface, (((TopViewCharacterInterface*) layer)));
            J_S(TopViewCharacterInterface_terrainMove(topViewCharacterInterface, geographicMapInterfaceArray, geographicMapCellTypeArray, x, y));
        } else {
        }
}


// throws Exception
bool (GeographicMapTopViewMaskGameLayerBehavior_move)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) {
        J_VAR(GeographicMapCellPosition*, geographicMapCellPosition, J_X(((typeof(&GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation)) java_virtual_method(this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation", "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap[]|GeographicMapCellType[]|VelocityProperties|AllBinaryLayer|int|int|)", (void*) &GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation))(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)));
        J_S(((typeof(&GeographicMapTopViewMaskGameLayerBehavior_moveAndLand)) java_virtual_method(this, "moveAndLand", "moveAndLand(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|VelocityProperties|AllBinaryLayer|int|int|)", (void*) &GeographicMapTopViewMaskGameLayerBehavior_moveAndLand))(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y));
        if (J_X(geographicMapCellPosition == J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return false;
        } else {
            return true;
        }
}


// throws Exception
void (GeographicMapTopViewMaskGameLayerBehavior_left)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer) {
        J_VAR(GeographicMapCellPosition*, geographicMapCellPosition, J_X(GeographicMapTopViewMaskGameLayerBehavior_getLeftPosition(this, geographicMapInterfaceArray, layer)));
        if (J_X(geographicMapCellPosition != J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            J_VAR(GeographicMapCellPosition*, possibleStepGeographicMapCellPosition, J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(geographicMapInterfaceArray, 0)))); ((typeof(&BasicGeographicMap_getGeographicMapCellPositionFactory)) java_virtual_method(c23_receiver, "getGeographicMapCellPositionFactory", "getGeographicMapCellPositionFactory()", (void*) &BasicGeographicMap_getGeographicMapCellPositionFactory))(c23_receiver); }))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&BasicGeographicMapCellPositionFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|int|)", (void*) &BasicGeographicMapCellPositionFactory_getAt))(c23_receiver, jo2, J_X(J_X(({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); })) - 1)); }); })));
            J_S(({ void* c23_receiver = (void*) (J_F(this->geographicMapBehavior)); ((typeof(&MultiGeographicMapBehavior_getCellTypeAt)) java_virtual_method(c23_receiver, "getCellTypeAt", "getCellTypeAt(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|)", (void*) &MultiGeographicMapBehavior_getCellTypeAt))(c23_receiver, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition); }));
            bool hasSolidBlock = J_X(J_X(((typeof(&GeographicMapTopViewLayerBehavior_hasSolidBlock)) java_virtual_method(this, "hasSolidBlock", "hasSolidBlock(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_hasSolidBlock))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray)));
            J_VAR(TopViewCharacterInterface*, topViewCharacterInterface, (((TopViewCharacterInterface*) layer)));
            if (hasSolidBlock) {
                if (J_F(this->autoStepBlocks)) {
                    J_S(TopViewCharacterInterface_leftp(topViewCharacterInterface));
                } else {
                    J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (velocityProperties); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_setint)) java_virtual_method(c23_receiver, "setint", "setint(int|)", (void*) &BasicDecimal_setint))(c23_receiver, 0); }));
                }
            } else {
                J_S(TopViewCharacterInterface_leftp(topViewCharacterInterface));
            }
        }
}


// throws Exception
void (GeographicMapTopViewMaskGameLayerBehavior_right)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer) {
        J_VAR(GeographicMapCellPosition*, geographicMapCellPosition, J_X(GeographicMapTopViewMaskGameLayerBehavior_getRightPosition(this, geographicMapInterfaceArray, layer)));
        if (J_X(geographicMapCellPosition != J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            J_VAR(GeographicMapCellPosition*, possibleStepGeographicMapCellPosition, J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(geographicMapInterfaceArray, 0)))); ((typeof(&BasicGeographicMap_getGeographicMapCellPositionFactory)) java_virtual_method(c23_receiver, "getGeographicMapCellPositionFactory", "getGeographicMapCellPositionFactory()", (void*) &BasicGeographicMap_getGeographicMapCellPositionFactory))(c23_receiver); }))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&BasicGeographicMapCellPositionFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|int|)", (void*) &BasicGeographicMapCellPositionFactory_getAt))(c23_receiver, jo2, J_X(J_X(({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); })) - 1)); }); })));
            J_S(({ void* c23_receiver = (void*) (J_F(this->geographicMapBehavior)); ((typeof(&MultiGeographicMapBehavior_getCellTypeAt)) java_virtual_method(c23_receiver, "getCellTypeAt", "getCellTypeAt(BasicGeographicMap[]|GeographicMapCellType[]|GeographicMapCellPosition|)", (void*) &MultiGeographicMapBehavior_getCellTypeAt))(c23_receiver, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition); }));
            bool hasSolidBlock = J_X(J_X(((typeof(&GeographicMapTopViewLayerBehavior_hasSolidBlock)) java_virtual_method(this, "hasSolidBlock", "hasSolidBlock(BasicGeographicMap[]|GeographicMapCellType[]|)", (void*) &GeographicMapTopViewLayerBehavior_hasSolidBlock))((void*) this, geographicMapInterfaceArray, geographicMapCellTypeArray)));
            J_VAR(TopViewCharacterInterface*, topViewCharacterInterface, (((TopViewCharacterInterface*) layer)));
            if (hasSolidBlock) {
                if (J_F(this->autoStepBlocks)) {
                    J_S(TopViewCharacterInterface_rightp(topViewCharacterInterface));
                } else {
                    J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (velocityProperties); ((typeof(&BasicVelocityProperties_getVelocityXBasicDecimalP)) java_virtual_method(c23_receiver, "getVelocityXBasicDecimalP", "getVelocityXBasicDecimalP()", (void*) &BasicVelocityProperties_getVelocityXBasicDecimalP))(c23_receiver); }))); ((typeof(&BasicDecimal_setint)) java_virtual_method(c23_receiver, "setint", "setint(int|)", (void*) &BasicDecimal_setint))(c23_receiver, 0); }));
                }
            } else {
                J_S(TopViewCharacterInterface_rightp(topViewCharacterInterface));
            }
        }
}

