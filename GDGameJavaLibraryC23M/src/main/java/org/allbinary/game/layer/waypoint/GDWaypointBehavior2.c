// Generated Code Do Not Modify
#include "org/allbinary/game/layer/waypoint/GDWaypointBehavior2.h"
#include "org/allbinary/game/layer/AllBinaryTiledLayer.h"
#include "org/allbinary/game/layer/PathFindingLayerInterface.h"
#include "org/allbinary/game/layer/SteeringVisitor.h"
#include "org/allbinary/game/layer/WaypointPathRunnable.h"
#include "org/allbinary/game/layer/WaypointPathRunnableBase.h"
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#include "org/allbinary/game/layer/unit/UnitWaypointStrings.h"
#include "org/allbinary/game/tracking/TrackingEventHandler.h"
#include "org/allbinary/graphics/GPoint.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/layer/AllBinaryLayer.h"
#include "org/allbinary/layer/AllBinaryLayerManager.h"
#include "org/allbinary/logic/NullUtil.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/math/LayerDistanceUtil.h"
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h"
#include "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h"
#include "org/allbinary/thread/PathFindingThreadPool.h"
#include "org/allbinary/thread/ThreadPool.h"
#include "org/allbinary/time/TimeDelayHelper.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/util/BasicArrayListUtil.h"
#if __has_include("org/allbinary/game/layer/waypoint/GDWaypointBehavior.h")
#include "org/allbinary/game/layer/waypoint/GDWaypointBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointBase.h")
#include "org/allbinary/game/layer/waypoint/WaypointBase.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/waypoint/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/special/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/special/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/unit/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/tracking/GeographicMapCellHistory.h")
#include "org/allbinary/game/tracking/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/graphics/GeographicMapCellHistory.h")
#include "org/allbinary/graphics/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/graphics/color/GeographicMapCellHistory.h")
#include "org/allbinary/graphics/color/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/layer/GeographicMapCellHistory.h")
#include "org/allbinary/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/layer/GeographicMapCellHistory.h")
#include "org/allbinary/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/logic/GeographicMapCellHistory.h")
#include "org/allbinary/logic/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/GeographicMapCellHistory.h")
#include "org/allbinary/logic/communication/log/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/string/GeographicMapCellHistory.h")
#include "org/allbinary/string/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/string/GeographicMapCellHistory.h")
#include "org/allbinary/string/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/logic/string/GeographicMapCellHistory.h")
#include "org/allbinary/logic/string/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/math/GeographicMapCellHistory.h")
#include "org/allbinary/math/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/thread/GeographicMapCellHistory.h")
#include "org/allbinary/thread/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/thread/GeographicMapCellHistory.h")
#include "org/allbinary/thread/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/time/GeographicMapCellHistory.h")
#include "org/allbinary/time/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellHistory.h")
#include "org/allbinary/util/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellHistory.h")
#include "org/allbinary/util/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellHistory.h")
#include "org/allbinary/util/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/waypoint/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/special/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/special/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/GeographicMapCellHistory.h")
#include "org/allbinary/game/layer/unit/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/tracking/GeographicMapCellHistory.h")
#include "org/allbinary/game/tracking/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/graphics/GeographicMapCellHistory.h")
#include "org/allbinary/graphics/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/graphics/color/GeographicMapCellHistory.h")
#include "org/allbinary/graphics/color/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/layer/GeographicMapCellHistory.h")
#include "org/allbinary/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/layer/GeographicMapCellHistory.h")
#include "org/allbinary/layer/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/logic/GeographicMapCellHistory.h")
#include "org/allbinary/logic/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/GeographicMapCellHistory.h")
#include "org/allbinary/logic/communication/log/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/string/GeographicMapCellHistory.h")
#include "org/allbinary/string/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/string/GeographicMapCellHistory.h")
#include "org/allbinary/string/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/logic/string/GeographicMapCellHistory.h")
#include "org/allbinary/logic/string/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/math/GeographicMapCellHistory.h")
#include "org/allbinary/math/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/thread/GeographicMapCellHistory.h")
#include "org/allbinary/thread/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/thread/GeographicMapCellHistory.h")
#include "org/allbinary/thread/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/time/GeographicMapCellHistory.h")
#include "org/allbinary/time/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellHistory.h")
#include "org/allbinary/util/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellHistory.h")
#include "org/allbinary/util/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellHistory.h")
#include "org/allbinary/util/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/TimeDelayHelper.h")
#include "org/allbinary/time/TimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/waypoint/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/special/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/unit/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/WaypointBehaviorBase.h")
#include "org/allbinary/game/tracking/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/graphics/WaypointBehaviorBase.h")
#include "org/allbinary/graphics/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointBehaviorBase.h")
#include "org/allbinary/graphics/color/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/layer/WaypointBehaviorBase.h")
#include "org/allbinary/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/layer/WaypointBehaviorBase.h")
#include "org/allbinary/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/WaypointBehaviorBase.h")
#include "org/allbinary/logic/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointBehaviorBase.h")
#include "org/allbinary/logic/communication/log/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/string/WaypointBehaviorBase.h")
#include "org/allbinary/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/string/WaypointBehaviorBase.h")
#include "org/allbinary/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointBehaviorBase.h")
#include "org/allbinary/logic/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/math/WaypointBehaviorBase.h")
#include "org/allbinary/math/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/thread/WaypointBehaviorBase.h")
#include "org/allbinary/thread/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/thread/WaypointBehaviorBase.h")
#include "org/allbinary/thread/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/time/WaypointBehaviorBase.h")
#include "org/allbinary/time/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/waypoint/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/special/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/unit/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/WaypointBehaviorBase.h")
#include "org/allbinary/game/tracking/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/graphics/WaypointBehaviorBase.h")
#include "org/allbinary/graphics/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointBehaviorBase.h")
#include "org/allbinary/graphics/color/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/layer/WaypointBehaviorBase.h")
#include "org/allbinary/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/layer/WaypointBehaviorBase.h")
#include "org/allbinary/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/WaypointBehaviorBase.h")
#include "org/allbinary/logic/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointBehaviorBase.h")
#include "org/allbinary/logic/communication/log/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/string/WaypointBehaviorBase.h")
#include "org/allbinary/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/string/WaypointBehaviorBase.h")
#include "org/allbinary/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointBehaviorBase.h")
#include "org/allbinary/logic/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/math/WaypointBehaviorBase.h")
#include "org/allbinary/math/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/thread/WaypointBehaviorBase.h")
#include "org/allbinary/thread/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/thread/WaypointBehaviorBase.h")
#include "org/allbinary/thread/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/time/WaypointBehaviorBase.h")
#include "org/allbinary/time/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/waypoint/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/special/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/unit/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/WaypointBehaviorBase.h")
#include "org/allbinary/game/tracking/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/graphics/WaypointBehaviorBase.h")
#include "org/allbinary/graphics/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointBehaviorBase.h")
#include "org/allbinary/graphics/color/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/layer/WaypointBehaviorBase.h")
#include "org/allbinary/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/layer/WaypointBehaviorBase.h")
#include "org/allbinary/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/WaypointBehaviorBase.h")
#include "org/allbinary/logic/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointBehaviorBase.h")
#include "org/allbinary/logic/communication/log/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/string/WaypointBehaviorBase.h")
#include "org/allbinary/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/string/WaypointBehaviorBase.h")
#include "org/allbinary/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointBehaviorBase.h")
#include "org/allbinary/logic/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/math/WaypointBehaviorBase.h")
#include "org/allbinary/math/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/thread/WaypointBehaviorBase.h")
#include "org/allbinary/thread/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/thread/WaypointBehaviorBase.h")
#include "org/allbinary/thread/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/time/WaypointBehaviorBase.h")
#include "org/allbinary/time/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/waypoint/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/special/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/unit/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/WaypointBehaviorBase.h")
#include "org/allbinary/game/tracking/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/graphics/WaypointBehaviorBase.h")
#include "org/allbinary/graphics/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointBehaviorBase.h")
#include "org/allbinary/graphics/color/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/layer/WaypointBehaviorBase.h")
#include "org/allbinary/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/layer/WaypointBehaviorBase.h")
#include "org/allbinary/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/WaypointBehaviorBase.h")
#include "org/allbinary/logic/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointBehaviorBase.h")
#include "org/allbinary/logic/communication/log/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/string/WaypointBehaviorBase.h")
#include "org/allbinary/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/string/WaypointBehaviorBase.h")
#include "org/allbinary/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointBehaviorBase.h")
#include "org/allbinary/logic/string/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/math/WaypointBehaviorBase.h")
#include "org/allbinary/math/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h")
#include "org/allbinary/media/graphics/geography/map/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/thread/WaypointBehaviorBase.h")
#include "org/allbinary/thread/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/thread/WaypointBehaviorBase.h")
#include "org/allbinary/thread/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/time/WaypointBehaviorBase.h")
#include "org/allbinary/time/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/util/WaypointBehaviorBase.h")
#include "org/allbinary/util/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointBehaviorBase.h")
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/special/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/unit/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/tracking/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/tracking/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/math/CaptionAnimationHelperBase.h")
#include "org/allbinary/math/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h")
#include "org/allbinary/media/graphics/geography/map/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/thread/CaptionAnimationHelperBase.h")
#include "org/allbinary/thread/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/time/CaptionAnimationHelperBase.h")
#include "org/allbinary/time/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/TrackingEventHandler.h")
#include "org/allbinary/game/tracking/TrackingEventHandler.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/special/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/unit/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/Waypoint2LogHelper.h")
#include "org/allbinary/game/tracking/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/Waypoint2LogHelper.h")
#include "org/allbinary/graphics/color/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/layer/Waypoint2LogHelper.h")
#include "org/allbinary/layer/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/Waypoint2LogHelper.h")
#include "org/allbinary/logic/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Waypoint2LogHelper.h")
#include "org/allbinary/logic/communication/log/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/string/Waypoint2LogHelper.h")
#include "org/allbinary/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/Waypoint2LogHelper.h")
#include "org/allbinary/logic/string/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/math/Waypoint2LogHelper.h")
#include "org/allbinary/math/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h")
#include "org/allbinary/media/graphics/geography/map/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/thread/Waypoint2LogHelper.h")
#include "org/allbinary/thread/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/time/Waypoint2LogHelper.h")
#include "org/allbinary/time/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/Waypoint2LogHelper.h")
#include "org/allbinary/util/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h")
#include "org/allbinary/game/layer/waypoint/Waypoint2LogHelper.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointLogHelper.h")
#include "org/allbinary/game/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointLogHelper.h")
#include "org/allbinary/game/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointLogHelper.h")
#include "org/allbinary/game/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointLogHelper.h")
#include "org/allbinary/game/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/WaypointLogHelper.h")
#include "org/allbinary/game/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/special/WaypointLogHelper.h")
#include "org/allbinary/game/layer/special/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/WaypointLogHelper.h")
#include "org/allbinary/game/layer/unit/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/tracking/WaypointLogHelper.h")
#include "org/allbinary/game/tracking/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/WaypointLogHelper.h")
#include "org/allbinary/graphics/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/WaypointLogHelper.h")
#include "org/allbinary/logic/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/string/WaypointLogHelper.h")
#include "org/allbinary/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/string/WaypointLogHelper.h")
#include "org/allbinary/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/math/WaypointLogHelper.h")
#include "org/allbinary/math/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointLogHelper.h")
#include "org/allbinary/media/graphics/geography/map/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointLogHelper.h")
#include "org/allbinary/media/graphics/geography/map/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointLogHelper.h")
#include "org/allbinary/media/graphics/geography/map/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/WaypointLogHelper.h")
#include "org/allbinary/media/graphics/geography/map/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/thread/WaypointLogHelper.h")
#include "org/allbinary/thread/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/thread/WaypointLogHelper.h")
#include "org/allbinary/thread/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/time/WaypointLogHelper.h")
#include "org/allbinary/time/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif


typedef struct GDWaypointBehavior2_BuildingSteeringVisitor GDWaypointBehavior2_BuildingSteeringVisitor;
struct GDWaypointBehavior2_BuildingSteeringVisitor {
    SteeringVisitor base;
    BasicArrayList* positionList;
    void* outer_this;
};
extern const JavaRefs GDWaypointBehavior2_BuildingSteeringVisitor_refs;


GDWaypointBehavior2_BuildingSteeringVisitor* GDWaypointBehavior2_BuildingSteeringVisitor_new(void);
void GDWaypointBehavior2_BuildingSteeringVisitor_init(GDWaypointBehavior2_BuildingSteeringVisitor* this);
#define GDWaypointBehavior2_BuildingSteeringVisitor_new0 GDWaypointBehavior2_BuildingSteeringVisitor_new
#define GDWaypointBehavior2_BuildingSteeringVisitor_init0 GDWaypointBehavior2_BuildingSteeringVisitor_init
    
void* GDWaypointBehavior2_BuildingSteeringVisitor_visit(GDWaypointBehavior2_BuildingSteeringVisitor* this, void* anyType);
    
BasicArrayList* GDWaypointBehavior2_BuildingSteeringVisitor_getPositionList(GDWaypointBehavior2_BuildingSteeringVisitor* this);
#ifndef GDWaypointBehavior2_BuildingSteeringVisitor_getList
#define GDWaypointBehavior2_BuildingSteeringVisitor_getList SteeringVisitor_getList
#endif
#ifndef GDWaypointBehavior2_BuildingSteeringVisitor_getInstance
#define GDWaypointBehavior2_BuildingSteeringVisitor_getInstance Visitor_getInstance
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDWaypointBehavior2_BuildingSteeringVisitor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDWaypointBehavior2_BuildingSteeringVisitor_register(void);

    
    
static const char* GDWaypointBehavior2_TARGET_DISTANCE = "Target Distance";
static const char* GDWaypointBehavior2_TARGET_LAYER = "Target Layer";
static BasicArrayList* GDWaypointBehavior2_runningWaypointPathList;
JAVA_REFS_OF(GDWaypointBehavior2, &GDWaypointBehavior_refs, JAVA_FIELD_OFFSET(GDWaypointBehavior2, unitWaypointStrings), JAVA_FIELD_OFFSET(GDWaypointBehavior2, layerDistanceUtil), JAVA_FIELD_OFFSET(GDWaypointBehavior2, pathFindingThreadPool), JAVA_FIELD_OFFSET(GDWaypointBehavior2, targetWithoutSensors), JAVA_FIELD_OFFSET(GDWaypointBehavior2, sensorRange), JAVA_FIELD_OFFSET(GDWaypointBehavior2, closeRange), JAVA_FIELD_OFFSET(GDWaypointBehavior2, progressTimeDelayHelper), JAVA_FIELD_OFFSET(GDWaypointBehavior2, nextUnvisitedPathGeographicMapCellPositionP), JAVA_FIELD_OFFSET(GDWaypointBehavior2, afterNextUnvisitedPathGeographicMapCellPosition), JAVA_FIELD_OFFSET(GDWaypointBehavior2, wanderPathsList), JAVA_FIELD_OFFSET(GDWaypointBehavior2, waypointPathRunnable), JAVA_FIELD_OFFSET(GDWaypointBehavior2, waitingOnTargetPath), JAVA_FIELD_OFFSET(GDWaypointBehavior2, waitingOnWaypointPath), JAVA_FIELD_OFFSET(GDWaypointBehavior2, targetWithoutCachedPathLayerInterface), JAVA_FIELD_OFFSET(GDWaypointBehavior2, buildingSteeringVisitor), -1);






static void GDWaypointBehavior2_onEnemyMovement(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface);

static void GDWaypointBehavior2_processPossibleTarget(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance);

static void GDWaypointBehavior2_teleportIfNoProgress(GDWaypointBehavior2* this);




static void GDWaypointBehavior2_setTargetPath(GDWaypointBehavior2* this);


static void GDWaypointBehavior2_processWaypoint(GDWaypointBehavior2* this);

static void GDWaypointBehavior2_wander(GDWaypointBehavior2* this);

static bool GDWaypointBehavior2_visitIfAtMidPoint(GDWaypointBehavior2* this, GeographicMapCellPosition* geographicMapCellPosition);

static void GDWaypointBehavior2_processTargetList(GDWaypointBehavior2* this);

static void GDWaypointBehavior2_processTargeting(GDWaypointBehavior2* this);

static void GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition(GDWaypointBehavior2* this);

static void GDWaypointBehavior2_setWaypointPath(GDWaypointBehavior2* this, PathFindingLayerInterface* waypointLayer);

static void GDWaypointBehavior2_runWaypointPathTask(GDWaypointBehavior2* this, PathFindingLayerInterface* waypointLayer);

static void GDWaypointBehavior2_removeWaypoint(GDWaypointBehavior2* this, PathFindingLayerInterface* waypointLayer, const char* reason);



static bool GDWaypointBehavior2_isCloseRange(GDWaypointBehavior2* this, CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance);





static bool GDWaypointBehavior2_buildingChase(GDWaypointBehavior2* this, AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition);



static void GDWaypointBehavior2_staticInitBody(void) {
    GDWaypointBehavior_staticInit();
    J_S(J_SET(GDWaypointBehavior2_runningWaypointPathList, J_X(BasicArrayListD_new())));
}

void GDWaypointBehavior2_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.waypoint.GDWaypointBehavior2", GDWaypointBehavior2_staticInitBody);
}

void GDWaypointBehavior2_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDWaypointBehavior2", "GDWaypointBehavior");
    java_register_class_name("GDWaypointBehavior2", "org.allbinary.game.layer.waypoint.GDWaypointBehavior2");
    java_register_method("GDWaypointBehavior2", "initRange", (void*) GDWaypointBehavior2_initRange);
    java_register_method("GDWaypointBehavior2", "initRange(int|)", (void*) GDWaypointBehavior2_initRange);
    java_register_method("GDWaypointBehavior2", "initRange@2", (void*) GDWaypointBehavior2_initRange);
    java_register_method("GDWaypointBehavior2", "isRunning", (void*) GDWaypointBehavior2_isRunning);
    java_register_method("GDWaypointBehavior2", "isRunning()", (void*) GDWaypointBehavior2_isRunning);
    java_register_method("GDWaypointBehavior2", "isRunning@1", (void*) GDWaypointBehavior2_isRunning);
    java_register_method("GDWaypointBehavior2", "processTick", (void*) GDWaypointBehavior2_processTick);
    java_register_method("GDWaypointBehavior2", "processTick(AllBinaryLayerManager|)", (void*) GDWaypointBehavior2_processTick);
    java_register_method("GDWaypointBehavior2", "processTick@2", (void*) GDWaypointBehavior2_processTick);
    java_register_method("GDWaypointBehavior2", "onEnemyMovement", (void*) GDWaypointBehavior2_onEnemyMovement);
    java_register_method("GDWaypointBehavior2", "onEnemyMovement(PathFindingLayerInterface|)", (void*) GDWaypointBehavior2_onEnemyMovement);
    java_register_method("GDWaypointBehavior2", "onEnemyMovement@2", (void*) GDWaypointBehavior2_onEnemyMovement);
    java_register_method("GDWaypointBehavior2", "processPossibleTarget", (void*) GDWaypointBehavior2_processPossibleTarget);
    java_register_method("GDWaypointBehavior2", "processPossibleTarget(PathFindingLayerInterface|int|)", (void*) GDWaypointBehavior2_processPossibleTarget);
    java_register_method("GDWaypointBehavior2", "processPossibleTarget@3", (void*) GDWaypointBehavior2_processPossibleTarget);
    java_register_method("GDWaypointBehavior2", "teleportIfNoProgress", (void*) GDWaypointBehavior2_teleportIfNoProgress);
    java_register_method("GDWaypointBehavior2", "teleportIfNoProgress()", (void*) GDWaypointBehavior2_teleportIfNoProgress);
    java_register_method("GDWaypointBehavior2", "teleportIfNoProgress@1", (void*) GDWaypointBehavior2_teleportIfNoProgress);
    java_register_method("GDWaypointBehavior2", "updatePathOnTargetMove", (void*) GDWaypointBehavior2_updatePathOnTargetMove);
    java_register_method("GDWaypointBehavior2", "updatePathOnTargetMove(String|)", (void*) GDWaypointBehavior2_updatePathOnTargetMove);
    java_register_method("GDWaypointBehavior2", "updatePathOnTargetMove@2", (void*) GDWaypointBehavior2_updatePathOnTargetMove);
    java_register_method("GDWaypointBehavior2", "setTarget", (void*) GDWaypointBehavior2_setTarget);
    java_register_method("GDWaypointBehavior2", "setTarget(PathFindingLayerInterface|)", (void*) GDWaypointBehavior2_setTarget);
    java_register_method("GDWaypointBehavior2", "setTarget@2", (void*) GDWaypointBehavior2_setTarget);
    java_register_method("GDWaypointBehavior2", "setTargetWithDistance", (void*) GDWaypointBehavior2_setTargetWithDistance);
    java_register_method("GDWaypointBehavior2", "setTargetWithDistance(PathFindingLayerInterface|int|)", (void*) GDWaypointBehavior2_setTargetWithDistance);
    java_register_method("GDWaypointBehavior2", "setTargetWithDistance@3", (void*) GDWaypointBehavior2_setTargetWithDistance);
    java_register_method("GDWaypointBehavior2", "setTargetPath", (void*) GDWaypointBehavior2_setTargetPath);
    java_register_method("GDWaypointBehavior2", "setTargetPath()", (void*) GDWaypointBehavior2_setTargetPath);
    java_register_method("GDWaypointBehavior2", "setTargetPath@1", (void*) GDWaypointBehavior2_setTargetPath);
    java_register_method("GDWaypointBehavior2", "setGeographicMapCellHistoryPath", (void*) GDWaypointBehavior2_setGeographicMapCellHistoryPath);
    java_register_method("GDWaypointBehavior2", "setGeographicMapCellHistoryPath(BasicArrayList|)", (void*) GDWaypointBehavior2_setGeographicMapCellHistoryPath);
    java_register_method("GDWaypointBehavior2", "setGeographicMapCellHistoryPath@2", (void*) GDWaypointBehavior2_setGeographicMapCellHistoryPath);
    java_register_method("GDWaypointBehavior2", "processWaypoint", (void*) GDWaypointBehavior2_processWaypoint);
    java_register_method("GDWaypointBehavior2", "processWaypoint()", (void*) GDWaypointBehavior2_processWaypoint);
    java_register_method("GDWaypointBehavior2", "processWaypoint@1", (void*) GDWaypointBehavior2_processWaypoint);
    java_register_method("GDWaypointBehavior2", "wander", (void*) GDWaypointBehavior2_wander);
    java_register_method("GDWaypointBehavior2", "wander()", (void*) GDWaypointBehavior2_wander);
    java_register_method("GDWaypointBehavior2", "wander@1", (void*) GDWaypointBehavior2_wander);
    java_register_method("GDWaypointBehavior2", "visitIfAtMidPoint", (void*) GDWaypointBehavior2_visitIfAtMidPoint);
    java_register_method("GDWaypointBehavior2", "visitIfAtMidPoint(GeographicMapCellPosition|)", (void*) GDWaypointBehavior2_visitIfAtMidPoint);
    java_register_method("GDWaypointBehavior2", "visitIfAtMidPoint@2", (void*) GDWaypointBehavior2_visitIfAtMidPoint);
    java_register_method("GDWaypointBehavior2", "processTargetList", (void*) GDWaypointBehavior2_processTargetList);
    java_register_method("GDWaypointBehavior2", "processTargetList()", (void*) GDWaypointBehavior2_processTargetList);
    java_register_method("GDWaypointBehavior2", "processTargetList@1", (void*) GDWaypointBehavior2_processTargetList);
    java_register_method("GDWaypointBehavior2", "processTargeting", (void*) GDWaypointBehavior2_processTargeting);
    java_register_method("GDWaypointBehavior2", "processTargeting()", (void*) GDWaypointBehavior2_processTargeting);
    java_register_method("GDWaypointBehavior2", "processTargeting@1", (void*) GDWaypointBehavior2_processTargeting);
    java_register_method("GDWaypointBehavior2", "updateCurrentPathGeographicMapCellPosition", (void*) GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior2", "updateCurrentPathGeographicMapCellPosition()", (void*) GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior2", "updateCurrentPathGeographicMapCellPosition@1", (void*) GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior2", "setWaypointPath", (void*) GDWaypointBehavior2_setWaypointPath);
    java_register_method("GDWaypointBehavior2", "setWaypointPath(PathFindingLayerInterface|)", (void*) GDWaypointBehavior2_setWaypointPath);
    java_register_method("GDWaypointBehavior2", "setWaypointPath@2", (void*) GDWaypointBehavior2_setWaypointPath);
    java_register_method("GDWaypointBehavior2", "runWaypointPathTask", (void*) GDWaypointBehavior2_runWaypointPathTask);
    java_register_method("GDWaypointBehavior2", "runWaypointPathTask(PathFindingLayerInterface|)", (void*) GDWaypointBehavior2_runWaypointPathTask);
    java_register_method("GDWaypointBehavior2", "runWaypointPathTask@2", (void*) GDWaypointBehavior2_runWaypointPathTask);
    java_register_method("GDWaypointBehavior2", "removeWaypoint", (void*) GDWaypointBehavior2_removeWaypoint);
    java_register_method("GDWaypointBehavior2", "removeWaypoint(PathFindingLayerInterface|String|)", (void*) GDWaypointBehavior2_removeWaypoint);
    java_register_method("GDWaypointBehavior2", "removeWaypoint@3", (void*) GDWaypointBehavior2_removeWaypoint);
    java_register_method("GDWaypointBehavior2", "clearTarget", (void*) GDWaypointBehavior2_clearTarget);
    java_register_method("GDWaypointBehavior2", "clearTarget()", (void*) GDWaypointBehavior2_clearTarget);
    java_register_method("GDWaypointBehavior2", "clearTarget@1", (void*) GDWaypointBehavior2_clearTarget);
    java_register_method("GDWaypointBehavior2", "isWaypointListEmptyOrOnlyTargets", (void*) GDWaypointBehavior2_isWaypointListEmptyOrOnlyTargets);
    java_register_method("GDWaypointBehavior2", "isWaypointListEmptyOrOnlyTargets()", (void*) GDWaypointBehavior2_isWaypointListEmptyOrOnlyTargets);
    java_register_method("GDWaypointBehavior2", "isWaypointListEmptyOrOnlyTargets@1", (void*) GDWaypointBehavior2_isWaypointListEmptyOrOnlyTargets);
    java_register_method("GDWaypointBehavior2", "isCloseRange", (void*) GDWaypointBehavior2_isCloseRange);
    java_register_method("GDWaypointBehavior2", "isCloseRange(CollidableDestroyableDamageableLayer|int|)", (void*) GDWaypointBehavior2_isCloseRange);
    java_register_method("GDWaypointBehavior2", "isCloseRange@3", (void*) GDWaypointBehavior2_isCloseRange);
    java_register_method("GDWaypointBehavior2", "isInSensorRange", (void*) GDWaypointBehavior2_isInSensorRange);
    java_register_method("GDWaypointBehavior2", "isInSensorRange(CollidableDestroyableDamageableLayer|int|)", (void*) GDWaypointBehavior2_isInSensorRange);
    java_register_method("GDWaypointBehavior2", "isInSensorRange@3", (void*) GDWaypointBehavior2_isInSensorRange);
    java_register_method("GDWaypointBehavior2", "getCurrentTargetingStateString", (void*) GDWaypointBehavior2_getCurrentTargetingStateString);
    java_register_method("GDWaypointBehavior2", "getCurrentTargetingStateString()", (void*) GDWaypointBehavior2_getCurrentTargetingStateString);
    java_register_method("GDWaypointBehavior2", "getCurrentTargetingStateString@1", (void*) GDWaypointBehavior2_getCurrentTargetingStateString);
    java_register_method("GDWaypointBehavior2", "addWaypointFromUser", (void*) GDWaypointBehavior2_addWaypointFromUser);
    java_register_method("GDWaypointBehavior2", "addWaypointFromUser(PathFindingLayerInterface|)", (void*) GDWaypointBehavior2_addWaypointFromUser);
    java_register_method("GDWaypointBehavior2", "addWaypointFromUser@2", (void*) GDWaypointBehavior2_addWaypointFromUser);
    java_register_method("GDWaypointBehavior2", "addBuildingChase", (void*) GDWaypointBehavior2_addBuildingChase);
    java_register_method("GDWaypointBehavior2", "addBuildingChase(AllBinaryLayer|GeographicMapCellPosition|)", (void*) GDWaypointBehavior2_addBuildingChase);
    java_register_method("GDWaypointBehavior2", "addBuildingChase@3", (void*) GDWaypointBehavior2_addBuildingChase);
    java_register_method("GDWaypointBehavior2", "buildingChase", (void*) GDWaypointBehavior2_buildingChase);
    java_register_method("GDWaypointBehavior2", "buildingChase(AllBinaryLayer|GeographicMapCellPosition|)", (void*) GDWaypointBehavior2_buildingChase);
    java_register_method("GDWaypointBehavior2", "buildingChase@3", (void*) GDWaypointBehavior2_buildingChase);
    java_register_method("GDWaypointBehavior2", "getNextUnvisitedPathGeographicMapCellPosition", (void*) GDWaypointBehavior2_getNextUnvisitedPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior2", "getNextUnvisitedPathGeographicMapCellPosition()", (void*) GDWaypointBehavior2_getNextUnvisitedPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior2", "getNextUnvisitedPathGeographicMapCellPosition@1", (void*) GDWaypointBehavior2_getNextUnvisitedPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior2", "setNextUnvisitedPathGeographicMapCellPosition", (void*) GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior2", "setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior2", "setNextUnvisitedPathGeographicMapCellPosition@2", (void*) GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition);
    registered = true;
}

static void GDWaypointBehavior2_initFields(GDWaypointBehavior2* this) {
    J_S(J_SET(this->unitWaypointStrings, J_X(UnitWaypointStrings_getInstance())));
    J_S(J_SET(this->layerDistanceUtil, J_X(LayerDistanceUtil_getInstance())));
    J_S(J_SET(this->pathFindingThreadPool, J_X(PathFindingThreadPool_getInstance())));
    J_S(J_SET(this->targetWithoutSensors, true));
    J_S(J_SET(this->sensorRange, 0));
    J_S(J_SET(this->closeRange, 0));
    
    J_S(J_SET(this->nextUnvisitedPathGeographicMapCellPositionP, J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
    J_S(J_SET(this->afterNextUnvisitedPathGeographicMapCellPosition, J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
    
    
    
    
    J_S(J_SET(this->targetWithoutCachedPathLayerInterface, J_X(CollidableDestroyableDamageableLayer_getNullInstance())));
    J_S(J_SET(this->buildingSteeringVisitor, J_X(JAVA_WITH_OUTER(this, GDWaypointBehavior2_BuildingSteeringVisitor_new))));
}


void GDWaypointBehavior2_init(GDWaypointBehavior2* this, PathFindingLayerInterface* ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) {
    GDWaypointBehavior2_register();
    GDWaypointBehavior2_staticInit();
        J_S(GDWaypointBehavior_init(&this->base, ownerAdvancedRTSGameLayer, fakeWaypoint));
        GDWaypointBehavior2_initFields(this);
        J_S(J_SET(this->progressTimeDelayHelper, J_X(TimeDelayHelper_new(5000))));
        J_S(J_SET(this->wanderPathsList, J_X(BasicArrayListD_new())));
        J_S(J_SET(this->waypointPathRunnable, J_X(WaypointPathRunnable_new())));
}

GDWaypointBehavior2* GDWaypointBehavior2_new(PathFindingLayerInterface* ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) {
    GDWaypointBehavior2* this = JAVA_NEW(GDWaypointBehavior2);
    GDWaypointBehavior2_init(this, ownerAdvancedRTSGameLayer, fakeWaypoint);
    return this;
}


void GDWaypointBehavior2_initRange(GDWaypointBehavior2* this, int32_t weaponRange) {
        J_S(GDWaypointBehavior_initRange((&this->base), weaponRange));
        J_S(J_SET(this->closeRange, weaponRange));
        J_S(J_SET(this->sensorRange, weaponRange * 4));
        J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Waypoint2LogHelper_initRange)) java_virtual_method(c23_receiver, "initRange", "initRange(PathFindingLayerInterface|int|int|)", (void*) &Waypoint2LogHelper_initRange))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), J_F(this->closeRange), J_F(this->sensorRange)); }); }));
}


bool GDWaypointBehavior2_isRunning(GDWaypointBehavior2* this) {
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); }))) {
            return true;
        } else {
            return false;
        }
}


// throws Exception
void GDWaypointBehavior2_processTick(GDWaypointBehavior2* this, AllBinaryLayerManager* allBinaryLayerManager) {
        if (J_X(J_F(this->base.waypointPathsListP) == J_LS(GDWaypointBehavior_staticInit(), GDWaypointBehavior_DEFAULT))) {
            return;
        }
        if (J_X(J_X(({ auto jo1 = J_X(J_F(this->base.currentTargetLayerInterfaceP)); (bool) (jo1 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); })) && J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDWaypointBehavior_getCurrentGeographicMapCellHistory)) java_virtual_method(this, "getCurrentGeographicMapCellHistory", "getCurrentGeographicMapCellHistory()", (void*) &GDWaypointBehavior_getCurrentGeographicMapCellHistory))((void*) this))); ((typeof(&GeographicMapCellHistory_getTotalVisited)) java_virtual_method(c23_receiver, "getTotalVisited", "getTotalVisited()", (void*) &GeographicMapCellHistory_getTotalVisited))(c23_receiver); }))); (bool) (jo2 > J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDWaypointBehavior_getCurrentGeographicMapCellHistory)) java_virtual_method(this, "getCurrentGeographicMapCellHistory", "getCurrentGeographicMapCellHistory()", (void*) &GDWaypointBehavior_getCurrentGeographicMapCellHistory))((void*) this))); ((typeof(&GeographicMapCellHistory_getTotalNotVisited)) java_virtual_method(c23_receiver, "getTotalNotVisited", "getTotalNotVisited()", (void*) &GeographicMapCellHistory_getTotalNotVisited))(c23_receiver); }))); })))) {
            J_S(((typeof(&GDWaypointBehavior2_updatePathOnTargetMove)) java_virtual_method(this, "updatePathOnTargetMove", "updatePathOnTargetMove(String|)", (void*) &GDWaypointBehavior2_updatePathOnTargetMove))(this, J_L(J_F(this->unitWaypointStrings)->VISITED_MOST_OF_THE_PATH)));
        }
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); }))) {
            if (J_X(J_F(this->base.waypointPathsListP) != J_LS(GDWaypointBehavior2_staticInit(), GDWaypointBehavior2_runningWaypointPathList))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_setRunning)) java_virtual_method(c23_receiver, "setRunning", "setRunning(boolean|)", (void*) &WaypointPathRunnableBase_setRunning))(c23_receiver, false); }));
                if (J_F(this->waitingOnTargetPath)) {
                    J_S(GDWaypointBehavior2_setTargetPath(this));
                } else if (J_F(this->waitingOnWaypointPath)) {
                    J_S(GDWaypointBehavior2_setWaypointPath(this, J_X(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_getTargetLayer)) java_virtual_method(c23_receiver, "getTargetLayer", "getTargetLayer()", (void*) &WaypointPathRunnableBase_getTargetLayer))(c23_receiver); }))));
                } else {
                    java_throw(J_X(java_exception_new("Exception", "Should not happen")));
                }
            } else {
                J_S(((typeof(&GDWaypointBehavior2_updatePathOnTargetMove)) java_virtual_method(this, "updatePathOnTargetMove", "updatePathOnTargetMove(String|)", (void*) &GDWaypointBehavior2_updatePathOnTargetMove))(this, J_L(J_F(this->unitWaypointStrings)->RETURNING_AS_WAYPOINT_PATH_LIST)));
                return;
            }
        }
        J_S(GDWaypointBehavior2_processTargetList(this));
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); })))) {
            J_S(GDWaypointBehavior2_processWaypoint(this));
        } else {
            return;
        }
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); })))) {
            J_S(GDWaypointBehavior2_processTargeting(this));
        } else {
            return;
        }
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); })))) {
            J_S(GDWaypointBehavior2_teleportIfNoProgress(this));
        } else {
            return;
        }
}


// throws Exception
static void GDWaypointBehavior2_onEnemyMovement(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface) {
        int32_t anotherTargetDistance = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->layerDistanceUtil)); ((typeof(&LayerDistanceUtil_getDistance)) java_virtual_method(c23_receiver, "getDistance", "getDistance(AllBinaryLayer|AllBinaryLayer|)", (void*) &LayerDistanceUtil_getDistance))(c23_receiver, J_X(((CollidableDestroyableDamageableLayer*) J_F(this->base.associatedAdvancedRTSGameLayer))), ((CollidableDestroyableDamageableLayer*) layerInterface)); })));
        if (J_X(layerInterface == J_F(this->base.currentTargetLayerInterfaceP))) {
            J_S(((typeof(&GDWaypointBehavior_setCurrentTargetDistance)) java_virtual_method(this, "setCurrentTargetDistance", "setCurrentTargetDistance(int|)", (void*) &GDWaypointBehavior_setCurrentTargetDistance))((void*) this, anotherTargetDistance));
        } else {
            J_S(GDWaypointBehavior2_processPossibleTarget(this, layerInterface, anotherTargetDistance));
        }
}


// throws Exception
static void GDWaypointBehavior2_processPossibleTarget(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance) {
        bool isShorterThanCurrentTargetDistance = J_X(J_X(J_X(((typeof(&GDWaypointBehavior_getCurrentTargetDistance)) java_virtual_method(this, "getCurrentTargetDistance", "getCurrentTargetDistance()", (void*) &GDWaypointBehavior_getCurrentTargetDistance))((void*) this)) > anotherTargetDistance));
        bool isCurrentTargetDestroyed = J_X(J_X(J_X(({ auto jo1 = J_X(J_F(this->base.currentTargetLayerInterfaceP)); (bool) (jo1 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); })) && J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentTargetLayerInterfaceP)); ((typeof(&CollidableDestroyableDamageableLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &CollidableDestroyableDamageableLayer_isDestroyed))(c23_receiver); }))));
        J_S(({ auto jo2 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&Waypoint2LogHelper_processPossibleTarget)) java_virtual_method(c23_receiver, "processPossibleTarget", "processPossibleTarget(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|boolean|boolean|)", (void*) &Waypoint2LogHelper_processPossibleTarget))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed); }); }));
        if (J_X(J_X(J_X(((typeof(&GDWaypointBehavior2_isWaypointListEmptyOrOnlyTargets)) java_virtual_method(this, "isWaypointListEmptyOrOnlyTargets", "isWaypointListEmptyOrOnlyTargets()", (void*) &GDWaypointBehavior2_isWaypointListEmptyOrOnlyTargets))(this)) && J_X(((typeof(&GDWaypointBehavior2_isInSensorRange)) java_virtual_method(this, "isInSensorRange", "isInSensorRange(CollidableDestroyableDamageableLayer|int|)", (void*) &GDWaypointBehavior2_isInSensorRange))(this, ((CollidableDestroyableDamageableLayer*) layerInterface), anotherTargetDistance))) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed))) {
            J_S(({ auto jo4 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo4); ((typeof(&Waypoint2LogHelper_processSetTarget)) java_virtual_method(c23_receiver, "processSetTarget", "processSetTarget(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|)", (void*) &Waypoint2LogHelper_processSetTarget))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), this, layerInterface, anotherTargetDistance); }); }));
            J_S(((typeof(&GDWaypointBehavior2_setTargetWithDistance)) java_virtual_method(this, "setTargetWithDistance", "setTargetWithDistance(PathFindingLayerInterface|int|)", (void*) &GDWaypointBehavior2_setTargetWithDistance))(this, layerInterface, anotherTargetDistance));
        } else if (J_X(J_X(GDWaypointBehavior2_isCloseRange(this, ((CollidableDestroyableDamageableLayer*) layerInterface), anotherTargetDistance)) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed))) {
            J_S(({ auto jo3 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&Waypoint2LogHelper_processPossibleTargetCloser)) java_virtual_method(c23_receiver, "processPossibleTargetCloser", "processPossibleTargetCloser(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|)", (void*) &Waypoint2LogHelper_processPossibleTargetCloser))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), this, layerInterface, anotherTargetDistance); }); }));
            J_S(((typeof(&GDWaypointBehavior2_setTargetWithDistance)) java_virtual_method(this, "setTargetWithDistance", "setTargetWithDistance(PathFindingLayerInterface|int|)", (void*) &GDWaypointBehavior2_setTargetWithDistance))(this, layerInterface, anotherTargetDistance));
        }
}


// throws Exception
static void GDWaypointBehavior2_teleportIfNoProgress(GDWaypointBehavior2* this) {
        if (J_X(((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))((void*) this))) {
            if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->progressTimeDelayHelper)); ((typeof(&TimeDelayHelper_isTimeTNT)) java_virtual_method(c23_receiver, "isTimeTNT", "isTimeTNT()", (void*) &TimeDelayHelper_isTimeTNT))(c23_receiver); })) && J_X(J_F(this->nextUnvisitedPathGeographicMapCellPositionP) != J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) {
                J_S(WaypointLayerInterface_teleportTo(J_F(this->base.associatedAdvancedRTSGameLayer), J_F(this->nextUnvisitedPathGeographicMapCellPositionP)));
            }
            if (J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDWaypointBehavior_getCompleteTimeDelayHelper)) java_virtual_method(this, "getCompleteTimeDelayHelper", "getCompleteTimeDelayHelper()", (void*) &GDWaypointBehavior_getCompleteTimeDelayHelper))((void*) this))); ((typeof(&TimeDelayHelper_isTimeTNT)) java_virtual_method(c23_receiver, "isTimeTNT", "isTimeTNT()", (void*) &TimeDelayHelper_isTimeTNT))(c23_receiver); }))) {
                J_VAR(GeographicMapCellPosition*, geographicMapCellPosition, J_X(((GeographicMapCellPosition*) J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentGeographicMapCellHistoryP)); ((typeof(&GeographicMapCellHistory_getTracked)) java_virtual_method(c23_receiver, "getTracked", "getTracked()", (void*) &GeographicMapCellHistory_getTracked))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentGeographicMapCellHistoryP)); ((typeof(&GeographicMapCellHistory_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &GeographicMapCellHistory_getSize))(c23_receiver); })) - 1)); }); })))));
                J_S(WaypointLayerInterface_teleportTo(J_F(this->base.associatedAdvancedRTSGameLayer), geographicMapCellPosition));
            }
        }
}


// throws Exception
void GDWaypointBehavior2_updatePathOnTargetMove(GDWaypointBehavior2* this, const char* reason) {
        J_VAR(CollidableDestroyableDamageableLayer*, currentTargetLayerInterface, J_F(this->base.currentTargetLayerInterfaceP));
        if (J_X(currentTargetLayerInterface != J_X(CollidableDestroyableDamageableLayer_getNullInstance()))) {
            J_VAR(GeographicMapCellPosition*, geographicMapCellPosition, J_X(WaypointLayerInterface_getCurrentGeographicMapCellPosition((((PathFindingLayerInterface*) currentTargetLayerInterface)))));
            if (J_X(geographicMapCellPosition == J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
                return;
            }
            if (J_X(J_F(this->base.currentTargetGeographicMapCellPosition) != geographicMapCellPosition)) {
                J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Waypoint2LogHelper_targetMovedSoRetarget)) java_virtual_method(c23_receiver, "targetMovedSoRetarget", "targetMovedSoRetarget(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_targetMovedSoRetarget))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer)); }); }));
                J_S(((typeof(&GDWaypointBehavior_setWaypointPathsList)) java_virtual_method(this, "setWaypointPathsList", "setWaypointPathsList(BasicArrayList|)", (void*) &GDWaypointBehavior_setWaypointPathsList))((void*) this, J_LS(GDWaypointBehavior_staticInit(), GDWaypointBehavior_DEFAULT)));
                J_S(((typeof(&GDWaypointBehavior2_setTarget)) java_virtual_method(this, "setTarget", "setTarget(PathFindingLayerInterface|)", (void*) &GDWaypointBehavior2_setTarget))(this, ((PathFindingLayerInterface*) currentTargetLayerInterface)));
            } else {
            }
        } else {
            java_throw(J_X(java_exception_new("RuntimeException")));
        }
}


// throws Exception
void GDWaypointBehavior2_setTarget(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface) {
        int32_t anotherTargetDistance = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->layerDistanceUtil)); ((typeof(&LayerDistanceUtil_getDistance)) java_virtual_method(c23_receiver, "getDistance", "getDistance(AllBinaryLayer|AllBinaryLayer|)", (void*) &LayerDistanceUtil_getDistance))(c23_receiver, J_X(((AllBinaryLayer*) J_F(this->base.associatedAdvancedRTSGameLayer))), ((AllBinaryLayer*) layerInterface)); })));
        J_S(((typeof(&GDWaypointBehavior2_setTargetWithDistance)) java_virtual_method(this, "setTargetWithDistance", "setTargetWithDistance(PathFindingLayerInterface|int|)", (void*) &GDWaypointBehavior2_setTargetWithDistance))(this, layerInterface, anotherTargetDistance));
}


// throws Exception
void GDWaypointBehavior2_setTargetWithDistance(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance) {
        J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Waypoint2LogHelper_setTarget)) java_virtual_method(c23_receiver, "setTarget", "setTarget(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|)", (void*) &Waypoint2LogHelper_setTarget))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), this, layerInterface, anotherTargetDistance); }); }));
        J_S(({ auto jo2 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->TARGET), J_L(J_X(BasicColorFactory_getInstance())->GREEN)); }); }));
        J_S(WaypointLayerInterface_setLoad(J_F(this->base.associatedAdvancedRTSGameLayer), 0));
        J_S(((typeof(&GDWaypointBehavior_setCurrentTargetDistance)) java_virtual_method(this, "setCurrentTargetDistance", "setCurrentTargetDistance(int|)", (void*) &GDWaypointBehavior_setCurrentTargetDistance))((void*) this, anotherTargetDistance));
        J_S(((typeof(&GDWaypointBehavior_setCurrentTargetLayerInterface)) java_virtual_method(this, "setCurrentTargetLayerInterface", "setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_setCurrentTargetLayerInterface))((void*) this, ((CollidableDestroyableDamageableLayer*) layerInterface)));
        J_S(((typeof(&GDWaypointBehavior_setTrackingWaypoint)) java_virtual_method(this, "setTrackingWaypoint", "setTrackingWaypoint(boolean|)", (void*) &GDWaypointBehavior_setTrackingWaypoint))((void*) this, false));
        J_S(({ void* c23_receiver = (void*) (J_F(this->base.targetListP)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
        if (J_X(J_X(!J_X(GDWaypointBehavior2_isCloseRange(this, ((CollidableDestroyableDamageableLayer*) layerInterface), anotherTargetDistance))) && J_X(((typeof(&GDWaypointBehavior_canInsertWaypoint)) java_virtual_method(this, "canInsertWaypoint", "canInsertWaypoint(int|CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_canInsertWaypoint))((void*) this, 0, J_F(this->base.currentTargetLayerInterfaceP))))) {
            J_VAR(GeographicMapCellPosition*, geographicMapCellPosition, J_X(WaypointLayerInterface_getCurrentGeographicMapCellPosition(J_F(this->base.associatedAdvancedRTSGameLayer))));
            if (J_X(geographicMapCellPosition == J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
                return;
            }
            J_VAR(PathFindingLayerInterface*, pathFindingLayerInterface, (J_X(((PathFindingLayerInterface*) J_F(this->base.currentTargetLayerInterfaceP)))));
            J_VAR(WaypointBase*, waypoint, J_X(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointBehavior(pathFindingLayerInterface))); ((typeof(&WaypointBehaviorBase_getWaypoint)) java_virtual_method(c23_receiver, "getWaypoint", "getWaypoint()", (void*) &WaypointBehaviorBase_getWaypoint))(c23_receiver); })));
            J_VAR(BasicArrayList*, list, J_X(({ void* c23_receiver = (void*) (waypoint); ((typeof(&WaypointBase_getPathsListFromCacheOnly)) java_virtual_method(c23_receiver, "getPathsListFromCacheOnly", "getPathsListFromCacheOnly(GeographicMapCellPosition|)", (void*) &WaypointBase_getPathsListFromCacheOnly))(c23_receiver, geographicMapCellPosition); })));
            J_S(((typeof(&GDWaypointBehavior_setWaypointPathsList)) java_virtual_method(this, "setWaypointPathsList", "setWaypointPathsList(BasicArrayList|)", (void*) &GDWaypointBehavior_setWaypointPathsList))((void*) this, list));
            if (J_X(J_F(this->base.waypointPathsListP) == J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })))) {
                J_S(J_SET(this->targetWithoutCachedPathLayerInterface, J_F(this->base.currentTargetLayerInterfaceP)));
            } else if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.waypointPathsListP)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) != 0)) {
                J_S(GDWaypointBehavior2_setTargetPath(this));
            }
        }
}


// throws Exception
static void GDWaypointBehavior2_setTargetPath(GDWaypointBehavior2* this) {
        if (J_X(({ auto jo1 = J_X(J_F(this->base.currentTargetLayerInterfaceP)); (bool) (jo1 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); }))) {
            if (J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentTargetLayerInterfaceP)); ((typeof(&CollidableDestroyableDamageableLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &CollidableDestroyableDamageableLayer_isDestroyed))(c23_receiver); }))) {
                J_S(({ auto jo2 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&Waypoint2LogHelper_setTargetPath)) java_virtual_method(c23_receiver, "setTargetPath", "setTargetPath(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_setTargetPath))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer)); }); }));
                J_S(({ auto jo3 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->KILL), J_L(J_X(BasicColorFactory_getInstance())->ORANGE)); }); }));
                J_S(((typeof(&GDWaypointBehavior2_clearTarget)) java_virtual_method(this, "clearTarget", "clearTarget()", (void*) &GDWaypointBehavior2_clearTarget))(this));
                return;
            }
            if (J_X(J_F(this->base.currentTargetLayerInterfaceP) == J_X(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_getTargetLayer)) java_virtual_method(c23_receiver, "getTargetLayer", "getTargetLayer()", (void*) &WaypointPathRunnableBase_getTargetLayer))(c23_receiver); })))) {
                J_S(({ auto jo4 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo4); ((typeof(&Waypoint2LogHelper_setTargetPathIgnoreNewPath)) java_virtual_method(c23_receiver, "setTargetPathIgnoreNewPath", "setTargetPathIgnoreNewPath(PathFindingLayerInterface|WaypointBehaviorBase|)", (void*) &Waypoint2LogHelper_setTargetPathIgnoreNewPath))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), this); }); }));
                J_S(((typeof(&GDWaypointBehavior_insertWaypoint)) java_virtual_method(this, "insertWaypoint", "insertWaypoint(int|CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_insertWaypoint))((void*) this, 0, J_F(this->base.currentTargetLayerInterfaceP)));
                J_S(((typeof(&GDWaypointBehavior_setRandomGeographicMapCellHistory)) java_virtual_method(this, "setRandomGeographicMapCellHistory", "setRandomGeographicMapCellHistory(BasicArrayList|)", (void*) &GDWaypointBehavior_setRandomGeographicMapCellHistory))((void*) this, J_F(this->base.waypointPathsListP)));
            }
        }
}


// throws Exception
void GDWaypointBehavior2_setGeographicMapCellHistoryPath(GDWaypointBehavior2* this, BasicArrayList* geographicMapCellPositionBasicArrayList) {
        J_S(((typeof(&GDWaypointBehavior_setCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "setCurrentPathGeographicMapCellPosition", "setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior_setCurrentPathGeographicMapCellPosition))((void*) this, J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
        J_S(((typeof(&GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition)) java_virtual_method(this, "setNextUnvisitedPathGeographicMapCellPosition", "setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition))(this, J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
        J_S(GDWaypointBehavior_setGeographicMapCellHistoryPath((&this->base), geographicMapCellPositionBasicArrayList));
}


// throws Exception
static void GDWaypointBehavior2_processWaypoint(GDWaypointBehavior2* this) {
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.targetListP)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        if (size > 0) {
            J_VAR(PathFindingLayerInterface*, targetLayer, J_X(((PathFindingLayerInterface*) J_X(({ void* c23_receiver = (void*) (J_F(this->base.targetListP)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))));
            J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Waypoint2LogHelper_processWaypoint)) java_virtual_method(c23_receiver, "processWaypoint", "processWaypoint(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|)", (void*) &Waypoint2LogHelper_processWaypoint))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), this, targetLayer, size); }); }));
            if (J_X(DestroyableInterface_isDestroyed(targetLayer))) {
                J_S(({ auto jo9 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo9); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->WAYPOINT_DESTROYED_SHORT), J_L(J_X(BasicColorFactory_getInstance())->YELLOW)); }); }));
                J_S(GDWaypointBehavior2_removeWaypoint(this, targetLayer, J_L(J_F(this->unitWaypointStrings)->WAYPOINT_DESTROYED)));
            } else {
                J_VAR(GeographicMapCellPosition*, geographicMapCellPosition, J_X(WaypointLayerInterface_getCurrentGeographicMapCellPosition(J_F(this->base.associatedAdvancedRTSGameLayer))));
                if (J_X(geographicMapCellPosition == J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
                    return;
                }
                if (J_X(((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))((void*) this))) {
                    J_S(({ auto jo4 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo4); ((typeof(&Waypoint2LogHelper_processWaypointTracked)) java_virtual_method(c23_receiver, "processWaypointTracked", "processWaypointTracked(PathFindingLayerInterface|WaypointBehaviorBase|)", (void*) &Waypoint2LogHelper_processWaypointTracked))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), this); }); }));
                    if (J_X(GDWaypointBehavior2_visitIfAtMidPoint(this, geographicMapCellPosition))) {
                        J_S(({ auto jo5 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo5); ((typeof(&Waypoint2LogHelper_processWaypointTrackedVisit)) java_virtual_method(c23_receiver, "processWaypointTrackedVisit", "processWaypointTrackedVisit(PathFindingLayerInterface|GeographicMapCellPosition|)", (void*) &Waypoint2LogHelper_processWaypointTrackedVisit))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), geographicMapCellPosition); }); }));
                    }
                    if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentGeographicMapCellHistoryP)); ((typeof(&GeographicMapCellHistory_isAllVisited2)) java_virtual_method(c23_receiver, "isAllVisited2", "isAllVisited2()", (void*) &GeographicMapCellHistory_isAllVisited2))(c23_receiver); })) && J_X(({ auto jo6 = J_X(J_F(this->base.currentTargetLayerInterfaceP)); (bool) (jo6 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); })))) {
                        J_VAR(PathFindingLayerInterface*, oldWaypointLayer, J_X(((PathFindingLayerInterface*) J_F(this->base.currentTargetLayerInterfaceP))));
                        J_S(({ auto jo7 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointBehavior(oldWaypointLayer))); ((typeof(&WaypointBehaviorBase_getWaypoint)) java_virtual_method(c23_receiver, "getWaypoint", "getWaypoint()", (void*) &WaypointBehaviorBase_getWaypoint))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo7); ((typeof(&WaypointBase_visit)) java_virtual_method(c23_receiver, "visit", "visit(PathFindingLayerInterface|)", (void*) &WaypointBase_visit))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer)); }); }));
                        J_S(({ auto jo8 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo8); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->ALL_VISITED_SHORT), J_L(J_X(BasicColorFactory_getInstance())->GREEN)); }); }));
                        J_S(((typeof(&GDWaypointBehavior2_updatePathOnTargetMove)) java_virtual_method(this, "updatePathOnTargetMove", "updatePathOnTargetMove(String|)", (void*) &GDWaypointBehavior2_updatePathOnTargetMove))(this, J_L(J_F(this->unitWaypointStrings)->_ALL_VISITED_SHORT_)));
                    }
                } else if (J_X(J_X(({ auto jo2 = J_X(J_F(this->base.currentTargetLayerInterfaceP)); (bool) (jo2 == J_X(CollidableDestroyableDamageableLayer_getNullInstance())); })) || J_F(this->base.base.waypointOverridesAttacking))) {
                    J_VAR(BasicArrayList*, list, J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointBehavior(targetLayer))); ((typeof(&WaypointBehaviorBase_getWaypoint)) java_virtual_method(c23_receiver, "getWaypoint", "getWaypoint()", (void*) &WaypointBehaviorBase_getWaypoint))(c23_receiver); }))); ((typeof(&WaypointBase_getPathsListFromCacheOnly)) java_virtual_method(c23_receiver, "getPathsListFromCacheOnly", "getPathsListFromCacheOnly(GeographicMapCellPosition|)", (void*) &WaypointBase_getPathsListFromCacheOnly))(c23_receiver, geographicMapCellPosition); })));
                    J_S(((typeof(&GDWaypointBehavior_setWaypointPathsList)) java_virtual_method(this, "setWaypointPathsList", "setWaypointPathsList(BasicArrayList|)", (void*) &GDWaypointBehavior_setWaypointPathsList))((void*) this, list));
                    if (J_X(J_F(this->base.waypointPathsListP) == J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })))) {
                        J_S(J_SET(this->waitingOnWaypointPath, true));
                        J_S(({ auto jo3 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->THINKING), J_L(J_X(BasicColorFactory_getInstance())->GREEN)); }); }));
                        J_S(GDWaypointBehavior2_runWaypointPathTask(this, targetLayer));
                        return;
                    }
                    J_S(GDWaypointBehavior2_setWaypointPath(this, targetLayer));
                }
            }
        }
}


// throws Exception
static void GDWaypointBehavior2_wander(GDWaypointBehavior2* this) {
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentGeographicMapCellHistoryP)); ((typeof(&GeographicMapCellHistory_isAllVisited2)) java_virtual_method(c23_receiver, "isAllVisited2", "isAllVisited2()", (void*) &GeographicMapCellHistory_isAllVisited2))(c23_receiver); }))) {
            J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Waypoint2LogHelper_wander)) java_virtual_method(c23_receiver, "wander", "wander(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_wander))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer)); }); }));
            J_S(({ auto jo2 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->WANDERING), J_L(J_X(BasicColorFactory_getInstance())->RED)); }); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->wanderPathsList)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->wanderPathsList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(WaypointLayerInterface_getSurroundingGeographicMapCellPositionList(J_F(this->base.associatedAdvancedRTSGameLayer)))); }));
            J_S(((typeof(&GDWaypointBehavior_setRandomGeographicMapCellHistory)) java_virtual_method(this, "setRandomGeographicMapCellHistory", "setRandomGeographicMapCellHistory(BasicArrayList|)", (void*) &GDWaypointBehavior_setRandomGeographicMapCellHistory))((void*) this, J_F(this->wanderPathsList)));
        }
        J_S(GDWaypointBehavior2_visitIfAtMidPoint(this, J_X(((typeof(&GDWaypointBehavior_getCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "getCurrentPathGeographicMapCellPosition", "getCurrentPathGeographicMapCellPosition()", (void*) &GDWaypointBehavior_getCurrentPathGeographicMapCellPosition))((void*) this))));
        J_S(GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition(this));
        J_S(WaypointLayerInterface_trackTo(J_F(this->base.associatedAdvancedRTSGameLayer), J_L(J_F(this->unitWaypointStrings)->NEXT_PATH_NODE)));
}


static bool GDWaypointBehavior2_visitIfAtMidPoint(GDWaypointBehavior2* this, GeographicMapCellPosition* geographicMapCellPosition) {
        J_VAR(CollidableDestroyableDamageableLayer*, unitLayer, J_X(((CollidableDestroyableDamageableLayer*) J_F(this->base.associatedAdvancedRTSGameLayer))));
        if (J_X(J_X(geographicMapCellPosition != J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && J_X(J_F(this->nextUnvisitedPathGeographicMapCellPositionP) == geographicMapCellPosition))) {
            J_VAR(GPoint*, point, J_X(({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&GeographicMapCellPosition_getMidPoint)) java_virtual_method(c23_receiver, "getMidPoint", "getMidPoint()", (void*) &GeographicMapCellPosition_getMidPoint))(c23_receiver); })));
            J_VAR(GPoint*, afterNextPoint, J_X(({ void* c23_receiver = (void*) (J_F(this->afterNextUnvisitedPathGeographicMapCellPosition)); ((typeof(&GeographicMapCellPosition_getMidPoint)) java_virtual_method(c23_receiver, "getMidPoint", "getMidPoint()", (void*) &GeographicMapCellPosition_getMidPoint))(c23_receiver); })));
            bool beyondMidPoint = true;
            if (J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }))); (bool) (jo1 == J_X(({ void* c23_receiver = (void*) (J_F(this->afterNextUnvisitedPathGeographicMapCellPosition)); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }))); }))) {
            } else if (J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); (bool) (jo2 < J_X(({ void* c23_receiver = (void*) (afterNextPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); }))) {
                if (J_X(({ auto jo5 = J_X(J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo6 + J_X(({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); })); }))); (bool) (jo5 < J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); }))) {
                    beyondMidPoint = false;
                }
            } else {
                if (J_X(({ auto jo3 = J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo4 + J_X(({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); })); }))); (bool) (jo3 > J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); }))) {
                    beyondMidPoint = false;
                }
            }
            if (J_X(({ auto jo7 = J_X(J_X(({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); }))); (bool) (jo7 == J_X(({ void* c23_receiver = (void*) (J_F(this->afterNextUnvisitedPathGeographicMapCellPosition)); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); }))); }))) {
            } else if (J_X(({ auto jo8 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); (bool) (jo8 < J_X(({ void* c23_receiver = (void*) (afterNextPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); }))) {
                if (J_X(({ auto jo11 = J_X(J_X(({ auto jo12 = J_X(J_X(({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo12 + J_X(({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })); }))); (bool) (jo11 < J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); }))) {
                    beyondMidPoint = false;
                }
            } else {
                if (J_X(({ auto jo9 = J_X(J_X(({ auto jo10 = J_X(J_X(({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo10 + J_X(({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })); }))); (bool) (jo9 > J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); }))) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentGeographicMapCellHistoryP)); ((typeof(&GeographicMapCellHistory_visit)) java_virtual_method(c23_receiver, "visit", "visit(GeographicMapCellPosition|)", (void*) &GeographicMapCellHistory_visit))(c23_receiver, geographicMapCellPosition); })));
            }
        }
        return false;
}


// throws Exception
static void GDWaypointBehavior2_processTargetList(GDWaypointBehavior2* this) {
        for (int32_t index = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDWaypointBehavior_getPossibleTargetList)) java_virtual_method(this, "getPossibleTargetList", "getPossibleTargetList()", (void*) &GDWaypointBehavior_getPossibleTargetList))((void*) this))); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) - 1)); index >= 0; index--) {
            J_VAR(PathFindingLayerInterface*, layerInterface, J_X(((PathFindingLayerInterface*) J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDWaypointBehavior_getPossibleTargetList)) java_virtual_method(this, "getPossibleTargetList", "getPossibleTargetList()", (void*) &GDWaypointBehavior_getPossibleTargetList))((void*) this))); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
            if (J_X(DestroyableInterface_isDestroyed(layerInterface))) {
                J_S(({ void* c23_receiver = (void*) (J_X(((typeof(&GDWaypointBehavior_getPossibleTargetList)) java_virtual_method(this, "getPossibleTargetList", "getPossibleTargetList()", (void*) &GDWaypointBehavior_getPossibleTargetList))((void*) this))); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, layerInterface); }));
            } else {
                J_S(GDWaypointBehavior2_onEnemyMovement(this, layerInterface));
            }
        }
        if (J_X(({ auto jo1 = J_X(J_F(this->targetWithoutCachedPathLayerInterface)); (bool) (jo1 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); }))) {
            J_S(J_SET(this->waitingOnTargetPath, true));
            J_S(({ auto jo2 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->THINKING_ABOUT_TARGET), J_L(J_X(BasicColorFactory_getInstance())->GREEN)); }); }));
            J_S(GDWaypointBehavior2_runWaypointPathTask(this, J_X(((PathFindingLayerInterface*) J_F(this->base.currentTargetLayerInterfaceP)))));
            J_S(J_SET(this->targetWithoutCachedPathLayerInterface, J_X(CollidableDestroyableDamageableLayer_getNullInstance())));
        }
        J_S(({ void* c23_receiver = (void*) (J_X(((typeof(&GDWaypointBehavior_getPossibleTargetList)) java_virtual_method(this, "getPossibleTargetList", "getPossibleTargetList()", (void*) &GDWaypointBehavior_getPossibleTargetList))((void*) this))); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
}


// throws Exception
static void GDWaypointBehavior2_processTargeting(GDWaypointBehavior2* this) {
        if (J_X(J_X(({ auto jo1 = J_X(J_F(this->base.currentTargetLayerInterfaceP)); (bool) (jo1 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); })) && (J_X(J_X(J_X(((typeof(&GDWaypointBehavior2_isInSensorRange)) java_virtual_method(this, "isInSensorRange", "isInSensorRange(CollidableDestroyableDamageableLayer|int|)", (void*) &GDWaypointBehavior2_isInSensorRange))(this, J_F(this->base.currentTargetLayerInterfaceP), J_X(((typeof(&GDWaypointBehavior_getCurrentTargetDistance)) java_virtual_method(this, "getCurrentTargetDistance", "getCurrentTargetDistance()", (void*) &GDWaypointBehavior_getCurrentTargetDistance))((void*) this)))) || J_X(((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))((void*) this))) || true)))) {
            if (J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentTargetLayerInterfaceP)); ((typeof(&CollidableDestroyableDamageableLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &CollidableDestroyableDamageableLayer_isDestroyed))(c23_receiver); }))) {
                J_S(({ auto jo3 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&Waypoint2LogHelper_targetDestroyed)) java_virtual_method(c23_receiver, "targetDestroyed", "targetDestroyed(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_targetDestroyed))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer)); }); }));
                J_S(({ auto jo4 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo4); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->KILL), J_L(J_X(BasicColorFactory_getInstance())->ORANGE)); }); }));
                J_S(((typeof(&GDWaypointBehavior2_clearTarget)) java_virtual_method(this, "clearTarget", "clearTarget()", (void*) &GDWaypointBehavior2_clearTarget))(this));
                return;
            }
            int32_t dx = 0;
            int32_t dy = 0;
            J_VAR(CollidableDestroyableDamageableLayer*, associatedAdvancedRTSGameLayer2, J_X(((CollidableDestroyableDamageableLayer*) J_F(this->base.associatedAdvancedRTSGameLayer))));
            if (J_X(((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))((void*) this))) {
                J_S(GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition(this));
                J_VAR(GPoint*, point, J_X(({ void* c23_receiver = (void*) (J_F(this->nextUnvisitedPathGeographicMapCellPositionP)); ((typeof(&GeographicMapCellPosition_getMidPoint)) java_virtual_method(c23_receiver, "getMidPoint", "getMidPoint()", (void*) &GeographicMapCellPosition_getMidPoint))(c23_receiver); })));
                J_VAR(GeographicMapCompositeInterface*, geographicMapCompositeInterface, J_X(((GeographicMapCompositeInterface*) J_F(associatedAdvancedRTSGameLayer2->allBinaryGameLayerManagerP))));
                J_VAR(BasicGeographicMap*, geographicMapInterface, J_L((*JAVA_AT(J_X(GeographicMapCompositeInterface_getGeographicMapInterface(geographicMapCompositeInterface)), 0))));
                J_VAR(AllBinaryTiledLayer*, tiledLayer, J_X(({ void* c23_receiver = (void*) (geographicMapInterface); ((typeof(&BasicGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(c23_receiver, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BasicGeographicMap_getAllBinaryTiledLayer))(c23_receiver); })));
                J_S(dx = J_X(({ auto jo12 = J_X(J_X(({ auto jo13 = J_X(J_X(({ auto jo14 = J_X(J_X(({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo14 + J_X(({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); })); }))); jo13 - J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })); }))); jo12 + J_X(({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&Layer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &Layer_getXP))(c23_receiver); })); })));
                J_S(dy = J_X(({ auto jo15 = J_X(J_X(({ auto jo16 = J_X(J_X(({ auto jo17 = J_X(J_X(({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo17 + J_X(({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })); }))); jo16 - J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })); }))); jo15 + J_X(({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&Layer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &Layer_getYP))(c23_receiver); })); })));
                J_S(({ auto jo18 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo18); ((typeof(&Waypoint2LogHelper_processTargeting)) java_virtual_method(c23_receiver, "processTargeting", "processTargeting(PathFindingLayerInterface|int|int|)", (void*) &Waypoint2LogHelper_processTargeting))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), dx, dy); }); }));
            } else {
                J_S(({ auto jo5 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo5); ((typeof(&Waypoint2LogHelper_processTargetingNonWayPoint)) java_virtual_method(c23_receiver, "processTargetingNonWayPoint", "processTargetingNonWayPoint(PathFindingLayerInterface|int|int|)", (void*) &Waypoint2LogHelper_processTargetingNonWayPoint))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), dx, dy); }); }));
                J_S(dx = J_X(({ auto jo6 = J_X((J_X(({ auto jo7 = J_X(J_X(({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo7 + J_X(({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); })); })))); jo6 - (J_X(({ auto jo8 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentTargetLayerInterfaceP)); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo8 + J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentTargetLayerInterfaceP)); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); })); }))); })));
                J_S(dy = J_X(({ auto jo9 = J_X((J_X(({ auto jo10 = J_X(J_X(({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo10 + J_X(({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })); })))); jo9 - (J_X(({ auto jo11 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentTargetLayerInterfaceP)); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo11 + J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentTargetLayerInterfaceP)); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })); }))); })));
            }
            J_S(WaypointLayerInterface_trackToDXY(J_F(this->base.associatedAdvancedRTSGameLayer), dx, dy));
        } else {
            if (J_X(WaypointLayerInterface_isShowMoreCaptionStates(J_F(this->base.associatedAdvancedRTSGameLayer)))) {
                J_S(({ auto jo2 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->STOP), J_L(J_X(BasicColorFactory_getInstance())->YELLOW)); }); }));
            }
            J_S(WaypointLayerInterface_allStop(J_F(this->base.associatedAdvancedRTSGameLayer)));
        }
}


// throws Exception
static void GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition(GDWaypointBehavior2* this) {
        J_S(((typeof(&GDWaypointBehavior_setLastPathGeographicMapCellPosition)) java_virtual_method(this, "setLastPathGeographicMapCellPosition", "setLastPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior_setLastPathGeographicMapCellPosition))((void*) this, J_X(((typeof(&GDWaypointBehavior_getCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "getCurrentPathGeographicMapCellPosition", "getCurrentPathGeographicMapCellPosition()", (void*) &GDWaypointBehavior_getCurrentPathGeographicMapCellPosition))((void*) this))));
        J_S(((typeof(&GDWaypointBehavior_setCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "setCurrentPathGeographicMapCellPosition", "setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior_setCurrentPathGeographicMapCellPosition))((void*) this, J_X(WaypointLayerInterface_getCurrentGeographicMapCellPosition(J_F(this->base.associatedAdvancedRTSGameLayer)))));
        J_S(((typeof(&GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition)) java_virtual_method(this, "setNextUnvisitedPathGeographicMapCellPosition", "setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition))(this, J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentGeographicMapCellHistoryP)); ((typeof(&GeographicMapCellHistory_getFirstUnvisited)) java_virtual_method(c23_receiver, "getFirstUnvisited", "getFirstUnvisited()", (void*) &GeographicMapCellHistory_getFirstUnvisited))(c23_receiver); }))));
        J_S(J_SET(this->afterNextUnvisitedPathGeographicMapCellPosition, J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentGeographicMapCellHistoryP)); ((typeof(&GeographicMapCellHistory_getAfterIfNotLast)) java_virtual_method(c23_receiver, "getAfterIfNotLast", "getAfterIfNotLast(GeographicMapCellPosition|)", (void*) &GeographicMapCellHistory_getAfterIfNotLast))(c23_receiver, J_F(this->nextUnvisitedPathGeographicMapCellPositionP)); }))));
        if (J_X(({ auto jo1 = J_X(J_X(((typeof(&GDWaypointBehavior_getCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "getCurrentPathGeographicMapCellPosition", "getCurrentPathGeographicMapCellPosition()", (void*) &GDWaypointBehavior_getCurrentPathGeographicMapCellPosition))((void*) this))); (bool) (jo1 != J_F(this->nextUnvisitedPathGeographicMapCellPositionP)); }))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->progressTimeDelayHelper)); ((typeof(&TimeDelayHelper_setStartTimeTNT)) java_virtual_method(c23_receiver, "setStartTimeTNT", "setStartTimeTNT()", (void*) &TimeDelayHelper_setStartTimeTNT))(c23_receiver); }));
        }
}


// throws Exception
static void GDWaypointBehavior2_setWaypointPath(GDWaypointBehavior2* this, PathFindingLayerInterface* waypointLayer) {
        if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.waypointPathsListP)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) != 0)) {
            J_S(((typeof(&GDWaypointBehavior_setCurrentTargetLayerInterface)) java_virtual_method(this, "setCurrentTargetLayerInterface", "setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_setCurrentTargetLayerInterface))((void*) this, ((CollidableDestroyableDamageableLayer*) waypointLayer)));
            J_S(((typeof(&GDWaypointBehavior_setCurrentTargetDistance)) java_virtual_method(this, "setCurrentTargetDistance", "setCurrentTargetDistance(int|)", (void*) &GDWaypointBehavior_setCurrentTargetDistance))((void*) this, J_X((Integer_staticInit(), Integer_MAX_VALUE))));
            J_S(((typeof(&GDWaypointBehavior_setRandomGeographicMapCellHistory)) java_virtual_method(this, "setRandomGeographicMapCellHistory", "setRandomGeographicMapCellHistory(BasicArrayList|)", (void*) &GDWaypointBehavior_setRandomGeographicMapCellHistory))((void*) this, J_F(this->base.waypointPathsListP)));
        } else {
            J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointBehavior(waypointLayer))); ((typeof(&WaypointBehaviorBase_getWaypoint)) java_virtual_method(c23_receiver, "getWaypoint", "getWaypoint()", (void*) &WaypointBehaviorBase_getWaypoint))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&WaypointBase_visit)) java_virtual_method(c23_receiver, "visit", "visit(PathFindingLayerInterface|)", (void*) &WaypointBase_visit))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer)); }); }));
            J_S(({ auto jo2 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->ALREADY_THERE_SHORT), J_L(J_X(BasicColorFactory_getInstance())->YELLOW)); }); }));
            J_S(((typeof(&GDWaypointBehavior2_updatePathOnTargetMove)) java_virtual_method(this, "updatePathOnTargetMove", "updatePathOnTargetMove(String|)", (void*) &GDWaypointBehavior2_updatePathOnTargetMove))(this, J_L(J_F(this->unitWaypointStrings)->_ALREADY_THERE_SHORT_)));
        }
}


// throws Exception
static void GDWaypointBehavior2_runWaypointPathTask(GDWaypointBehavior2* this, PathFindingLayerInterface* waypointLayer) {
        J_S(((typeof(&GDWaypointBehavior_setWaypointPathsList)) java_virtual_method(this, "setWaypointPathsList", "setWaypointPathsList(BasicArrayList|)", (void*) &GDWaypointBehavior_setWaypointPathsList))((void*) this, J_LS(GDWaypointBehavior2_staticInit(), GDWaypointBehavior2_runningWaypointPathList)));
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); }))) {
            java_throw(J_X(java_exception_new("Exception", "Should never be running here")));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_setRunning)) java_virtual_method(c23_receiver, "setRunning", "setRunning(boolean|)", (void*) &WaypointPathRunnableBase_setRunning))(c23_receiver, true); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_setUnitLayer)) java_virtual_method(c23_receiver, "setUnitLayer", "setUnitLayer(PathFindingLayerInterface|)", (void*) &WaypointPathRunnableBase_setUnitLayer))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer)); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->waypointPathRunnable)); ((typeof(&WaypointPathRunnableBase_setTargetLayer)) java_virtual_method(c23_receiver, "setTargetLayer", "setTargetLayer(PathFindingLayerInterface|)", (void*) &WaypointPathRunnableBase_setTargetLayer))(c23_receiver, waypointLayer); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->pathFindingThreadPool)); ((typeof(&ThreadPool_runTaskWithPriority)) java_virtual_method(c23_receiver, "runTaskWithPriority", "runTaskWithPriority(PriorityRunnable|)", (void*) &ThreadPool_runTaskWithPriority))(c23_receiver, J_F(this->waypointPathRunnable)); }));
}


// throws Exception
static void GDWaypointBehavior2_removeWaypoint(GDWaypointBehavior2* this, PathFindingLayerInterface* waypointLayer, const char* reason) {
        J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Waypoint2LogHelper_removeWaypoint)) java_virtual_method(c23_receiver, "removeWaypoint", "removeWaypoint(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|String|)", (void*) &Waypoint2LogHelper_removeWaypoint))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), this, waypointLayer, reason); }); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->base.targetListP)); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, waypointLayer); }));
        J_S(({ auto jo2 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&Waypoint2LogHelper_removeWaypointList)) java_virtual_method(c23_receiver, "removeWaypointList", "removeWaypointList(PathFindingLayerInterface|WaypointBehaviorBase|BasicArrayList|)", (void*) &Waypoint2LogHelper_removeWaypointList))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), this, J_F(this->base.targetListP)); }); }));
        if (J_X(J_F(this->base.currentTargetLayerInterfaceP) == waypointLayer)) {
            J_S(({ auto jo3 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&Waypoint2LogHelper_removeWaypointClear)) java_virtual_method(c23_receiver, "removeWaypointClear", "removeWaypointClear(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_removeWaypointClear))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer)); }); }));
            J_S(((typeof(&GDWaypointBehavior2_clearTarget)) java_virtual_method(this, "clearTarget", "clearTarget()", (void*) &GDWaypointBehavior2_clearTarget))(this));
        }
}


// throws Exception
void GDWaypointBehavior2_clearTarget(GDWaypointBehavior2* this) {
        J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Waypoint2LogHelper_clearTarget)) java_virtual_method(c23_receiver, "clearTarget", "clearTarget(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_clearTarget))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer)); }); }));
        J_S(((typeof(&GDWaypointBehavior_setCurrentTargetLayerInterface)) java_virtual_method(this, "setCurrentTargetLayerInterface", "setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_setCurrentTargetLayerInterface))((void*) this, J_X(CollidableDestroyableDamageableLayer_getNullInstance())));
        J_S(((typeof(&GDWaypointBehavior_setTrackingWaypoint)) java_virtual_method(this, "setTrackingWaypoint", "setTrackingWaypoint(boolean|)", (void*) &GDWaypointBehavior_setTrackingWaypoint))((void*) this, false));
        J_S(((typeof(&GDWaypointBehavior_setCurrentTargetDistance)) java_virtual_method(this, "setCurrentTargetDistance", "setCurrentTargetDistance(int|)", (void*) &GDWaypointBehavior_setCurrentTargetDistance))((void*) this, J_X((Integer_staticInit(), Integer_MAX_VALUE))));
        J_S(({ auto jo2 = J_X(J_X(TrackingEventHandler_getInstance())); ({ void* c23_receiver = (void*) (jo2); ((typeof(&BasicEventHandler_fireEvent)) java_virtual_method(c23_receiver, "fireEvent", "fireEvent(AllBinaryEventObject|)", (void*) &BasicEventHandler_fireEvent))(c23_receiver, J_X(WaypointLayerInterface_getTrackingEvent(J_F(this->base.associatedAdvancedRTSGameLayer)))); }); }));
}


bool GDWaypointBehavior2_isWaypointListEmptyOrOnlyTargets(GDWaypointBehavior2* this) {
        J_VAR(BasicArrayList*, list, J_F(this->base.targetListP));
        if (J_X(J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) == 0)) {
            return true;
        }
        for (int32_t index = J_X(J_X(J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) - 1)); index >= 0; index--) {
            J_VAR(PathFindingLayerInterface*, layerInterface, J_X(((PathFindingLayerInterface*) J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
            if (J_X(WaypointLayerInterface_isWaypointListEmptyOrOnlyTargets(layerInterface))) {
                return false;
            }
        }
        return true;
}


static bool GDWaypointBehavior2_isCloseRange(GDWaypointBehavior2* this, CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance) {
        return J_X(J_X(targetDistance < J_X(({ auto jo1 = J_X(J_F(this->closeRange)); jo1 + J_X(({ void* c23_receiver = (void*) (layerInterface); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })); }))));
}


bool GDWaypointBehavior2_isInSensorRange(GDWaypointBehavior2* this, CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance) {
        return J_X(J_X(targetDistance < J_X(({ auto jo1 = J_X(J_F(this->sensorRange)); jo1 + J_X(({ void* c23_receiver = (void*) (layerInterface); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })); }))));
}


const char* GDWaypointBehavior2_getCurrentTargetingStateString(GDWaypointBehavior2* this) {
        J_VAR(StringMaker*, stringBuffer, J_X(StringMaker_new()));
        if (J_X(({ auto jo1 = J_X(J_F(this->base.currentTargetLayerInterfaceP)); (bool) (jo1 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); }))) {
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(GDWaypointBehavior2_TARGET_LAYER)); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_X(CommonSeps_getInstance())->SPACE)); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(this->base.currentTargetLayerInterfaceP)); ((typeof(&AllBinaryLayer_getName)) java_virtual_method(c23_receiver, "getName", "getName()", (void*) &AllBinaryLayer_getName))(c23_receiver); }))); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " with"); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_X(CommonSeps_getInstance())->SPACE)); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(GDWaypointBehavior2_TARGET_DISTANCE)); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_X(CommonSeps_getInstance())->SPACE)); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_X(((typeof(&GDWaypointBehavior_getCurrentTargetDistance)) java_virtual_method(this, "getCurrentTargetDistance", "getCurrentTargetDistance()", (void*) &GDWaypointBehavior_getCurrentTargetDistance))((void*) this))); }));
        }
        return J_X(J_X(java_to_string(stringBuffer)));
}


// throws Exception
void GDWaypointBehavior2_addWaypointFromUser(GDWaypointBehavior2* this, PathFindingLayerInterface* advancedRTSGameLayer) {
        if (J_X(DestroyableInterface_isDestroyed(advancedRTSGameLayer))) {
            java_throw(J_X(java_exception_new("Exception", J_X(java_concat("Trying to add a dead: ", java_string_of(advancedRTSGameLayer))))));
        }
        J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypoint2LogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Waypoint2LogHelper_addWaypointFromUser)) java_virtual_method(c23_receiver, "addWaypointFromUser", "addWaypointFromUser(PathFindingLayerInterface|PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_addWaypointFromUser))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), advancedRTSGameLayer); }); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->base.targetListP)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->base.targetListP)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, advancedRTSGameLayer); }));
        J_S(((typeof(&GDWaypointBehavior2_clearTarget)) java_virtual_method(this, "clearTarget", "clearTarget()", (void*) &GDWaypointBehavior2_clearTarget))(this));
}


// throws Exception
void GDWaypointBehavior2_addBuildingChase(GDWaypointBehavior2* this, AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) {
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->buildingSteeringVisitor)); ((typeof(&SteeringVisitor_getList)) java_virtual_method(c23_receiver, "getList", "getList()", (void*) &SteeringVisitor_getList))(c23_receiver); }))); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, allbinaryLayer); })))) {
            J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->buildingSteeringVisitor)); ((typeof(&SteeringVisitor_getList)) java_virtual_method(c23_receiver, "getList", "getList()", (void*) &SteeringVisitor_getList))(c23_receiver); }))); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, allbinaryLayer); }));
            J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->buildingSteeringVisitor)); ((typeof(&GDWaypointBehavior2_BuildingSteeringVisitor_getPositionList)) java_virtual_method(c23_receiver, "getPositionList", "getPositionList()", (void*) &GDWaypointBehavior2_BuildingSteeringVisitor_getPositionList))(c23_receiver); }))); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, cellPosition); }));
        }
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&WaypointBehaviorBase_getSteeringVisitorList)) java_virtual_method(this, "getSteeringVisitorList", "getSteeringVisitorList()", (void*) &WaypointBehaviorBase_getSteeringVisitorList))((void*) this))); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, J_F(this->buildingSteeringVisitor)); })))) {
            J_S(({ void* c23_receiver = (void*) (J_X(((typeof(&WaypointBehaviorBase_getSteeringVisitorList)) java_virtual_method(this, "getSteeringVisitorList", "getSteeringVisitorList()", (void*) &WaypointBehaviorBase_getSteeringVisitorList))((void*) this))); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_F(this->buildingSteeringVisitor)); }));
        }
}


// throws Exception
static bool GDWaypointBehavior2_buildingChase(GDWaypointBehavior2* this, AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) {
        return J_X(J_X(WaypointLayerInterface_buildingChase(J_F(this->base.associatedAdvancedRTSGameLayer), allbinaryLayer, cellPosition)));
}


GeographicMapCellPosition* GDWaypointBehavior2_getNextUnvisitedPathGeographicMapCellPosition(GDWaypointBehavior2* this) {
        return J_X(J_F(this->nextUnvisitedPathGeographicMapCellPositionP));
}


void GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition(GDWaypointBehavior2* this, GeographicMapCellPosition* nextUnvisitedPathGeographicMapCellPosition) {
        J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->base.associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&WaypointLogHelper_setNextUnvisitedPathGeographicMapCellPosition)) java_virtual_method(c23_receiver, "setNextUnvisitedPathGeographicMapCellPosition", "setNextUnvisitedPathGeographicMapCellPosition(PathFindingLayerInterface|GeographicMapCellPosition|GeographicMapCellPosition|)", (void*) &WaypointLogHelper_setNextUnvisitedPathGeographicMapCellPosition))(c23_receiver, J_F(this->base.associatedAdvancedRTSGameLayer), J_F(this->nextUnvisitedPathGeographicMapCellPositionP), nextUnvisitedPathGeographicMapCellPosition); }); }));
        J_S(J_SET(this->nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition));
}


JAVA_REFS_OF(GDWaypointBehavior2_BuildingSteeringVisitor, &SteeringVisitor_refs, JAVA_FIELD_OFFSET(GDWaypointBehavior2_BuildingSteeringVisitor, positionList), JAVA_FIELD_OFFSET(GDWaypointBehavior2_BuildingSteeringVisitor, outer_this), -1);

    
    

static void GDWaypointBehavior2_BuildingSteeringVisitor_staticInitBody(void) {
    SteeringVisitor_staticInit();
}

void GDWaypointBehavior2_BuildingSteeringVisitor_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.waypoint.GDWaypointBehavior2$BuildingSteeringVisitor", GDWaypointBehavior2_BuildingSteeringVisitor_staticInitBody);
}

void GDWaypointBehavior2_BuildingSteeringVisitor_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDWaypointBehavior2_BuildingSteeringVisitor", "SteeringVisitor");
    java_register_class_name("GDWaypointBehavior2_BuildingSteeringVisitor", "org.allbinary.game.layer.waypoint.GDWaypointBehavior2$BuildingSteeringVisitor");
    java_register_method("GDWaypointBehavior2_BuildingSteeringVisitor", "<new>", (void*) GDWaypointBehavior2_BuildingSteeringVisitor_new);
    java_register_method("GDWaypointBehavior2_BuildingSteeringVisitor", "visit", (void*) GDWaypointBehavior2_BuildingSteeringVisitor_visit);
    java_register_method("GDWaypointBehavior2_BuildingSteeringVisitor", "visit(Any|)", (void*) GDWaypointBehavior2_BuildingSteeringVisitor_visit);
    java_register_method("GDWaypointBehavior2_BuildingSteeringVisitor", "visit@2", (void*) GDWaypointBehavior2_BuildingSteeringVisitor_visit);
    java_register_method("GDWaypointBehavior2_BuildingSteeringVisitor", "getPositionList", (void*) GDWaypointBehavior2_BuildingSteeringVisitor_getPositionList);
    java_register_method("GDWaypointBehavior2_BuildingSteeringVisitor", "getPositionList()", (void*) GDWaypointBehavior2_BuildingSteeringVisitor_getPositionList);
    java_register_method("GDWaypointBehavior2_BuildingSteeringVisitor", "getPositionList@1", (void*) GDWaypointBehavior2_BuildingSteeringVisitor_getPositionList);
    registered = true;
}

static void GDWaypointBehavior2_BuildingSteeringVisitor_initFields(GDWaypointBehavior2_BuildingSteeringVisitor* this) {
        J_S(J_SET(this->positionList, J_X(BasicArrayListD_new())));
}

void GDWaypointBehavior2_BuildingSteeringVisitor_init(GDWaypointBehavior2_BuildingSteeringVisitor* this) {
    GDWaypointBehavior2_BuildingSteeringVisitor_register();
    GDWaypointBehavior2_BuildingSteeringVisitor_staticInit();
    J_PUT(this->outer_this, java_outer_take());
    SteeringVisitor_init(&this->base);
    GDWaypointBehavior2_BuildingSteeringVisitor_initFields(this);
}

GDWaypointBehavior2_BuildingSteeringVisitor* GDWaypointBehavior2_BuildingSteeringVisitor_new(void) {
    GDWaypointBehavior2_BuildingSteeringVisitor* this = JAVA_NEW(GDWaypointBehavior2_BuildingSteeringVisitor);
    GDWaypointBehavior2_BuildingSteeringVisitor_init(this);
    return this;
}
    

    void* GDWaypointBehavior2_BuildingSteeringVisitor_visit(GDWaypointBehavior2_BuildingSteeringVisitor* this, void* anyType) {
            { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
                if (J_X(J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&SteeringVisitor_getList)) java_virtual_method(this, "getList", "getList()", (void*) &SteeringVisitor_getList))((void*) this))); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) > 0)) {
                    J_VAR(AllBinaryLayer*, allbinaryLayer, J_X(((AllBinaryLayer*) J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&SteeringVisitor_getList)) java_virtual_method(this, "getList", "getList()", (void*) &SteeringVisitor_getList))((void*) this))); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))));
                    J_VAR(GeographicMapCellPosition*, cellPosition, J_X(((GeographicMapCellPosition*) J_X(({ void* c23_receiver = (void*) (J_X(((typeof(&GDWaypointBehavior2_BuildingSteeringVisitor_getPositionList)) java_virtual_method(this, "getPositionList", "getPositionList()", (void*) &GDWaypointBehavior2_BuildingSteeringVisitor_getPositionList))(this))); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))));
                    bool clear = J_X(J_X(GDWaypointBehavior2_buildingChase(((GDWaypointBehavior2*) this->outer_this), allbinaryLayer, cellPosition)));
                    if (clear) {
                        J_S(({ void* c23_receiver = (void*) (J_X(((typeof(&SteeringVisitor_getList)) java_virtual_method(this, "getList", "getList()", (void*) &SteeringVisitor_getList))((void*) this))); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
                        J_S(({ void* c23_receiver = (void*) (J_F(this->positionList)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
                        return J_X(JAVA_BOX(J_L(J_X(NullUtil_getInstance())->NULL_OBJECT)));
                    }
                    return J_X(JAVA_BOX(J_X(JAVA_BOX(false))));
                }
                return J_X(JAVA_BOX(J_L(J_X(NullUtil_getInstance())->NULL_OBJECT)));
            } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
                J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
                J_VAR(LogUtil*, logUtil, J_X(LogUtil_getInstance()));
                J_S(({ void* c23_receiver = (void*) (logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_F(commonStrings->EXCEPTION), this, "visit", e); }));
                return J_X(JAVA_BOX(J_L(J_X(NullUtil_getInstance())->NULL_OBJECT)));
            } else { java_throw_exception(jtry1.exception); } }
    }
    

    BasicArrayList* GDWaypointBehavior2_BuildingSteeringVisitor_getPositionList(GDWaypointBehavior2_BuildingSteeringVisitor* this) {
            return J_X(J_F(this->positionList));
    }

