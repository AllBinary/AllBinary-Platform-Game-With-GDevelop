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


typedef struct BuildingSteeringVisitor BuildingSteeringVisitor;
struct BuildingSteeringVisitor {
    SteeringVisitor base;
    BasicArrayList* positionList;
    void* outer_this;
};


BuildingSteeringVisitor* BuildingSteeringVisitor_new(void);
void BuildingSteeringVisitor_init(BuildingSteeringVisitor* this);
    
void* BuildingSteeringVisitor_visit(BuildingSteeringVisitor* this, void* anyType);
    
BasicArrayList* BuildingSteeringVisitor_getPositionList(BuildingSteeringVisitor* this);
#ifndef BuildingSteeringVisitor_getList
#define BuildingSteeringVisitor_getList SteeringVisitor_getList
#endif
#ifndef BuildingSteeringVisitor_getInstance
#define BuildingSteeringVisitor_getInstance Visitor_getInstance
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void BuildingSteeringVisitor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void BuildingSteeringVisitor_register(void);

static const char* GDWaypointBehavior2_TARGET_DISTANCE = "Target Distance";
static const char* GDWaypointBehavior2_TARGET_LAYER = "Target Layer";
static BasicArrayList* GDWaypointBehavior2_runningWaypointPathList;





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



void GDWaypointBehavior2_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDWaypointBehavior2_runningWaypointPathList = BasicArrayListD_new();
}

void GDWaypointBehavior2_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDWaypointBehavior2", "GDWaypointBehavior");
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
}

static void GDWaypointBehavior2_initFields(GDWaypointBehavior2* this) {
    this->unitWaypointStrings = UnitWaypointStrings_getInstance();
    this->layerDistanceUtil = LayerDistanceUtil_getInstance();
    this->pathFindingThreadPool = PathFindingThreadPool_getInstance();
    this->targetWithoutSensors = true;
    this->sensorRange = 0;
    this->closeRange = 0;
    
    this->nextUnvisitedPathGeographicMapCellPositionP = (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this->afterNextUnvisitedPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    
    
    
    
    this->targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer_getNullInstance();
    this->buildingSteeringVisitor = JAVA_WITH_OUTER(this, BuildingSteeringVisitor_new);
}


void GDWaypointBehavior2_init(GDWaypointBehavior2* this, PathFindingLayerInterface* ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) {
    GDWaypointBehavior2_register();
    GDWaypointBehavior2_staticInit();
        GDWaypointBehavior_init(&this->base, ownerAdvancedRTSGameLayer, fakeWaypoint);
        GDWaypointBehavior2_initFields(this);
        this->progressTimeDelayHelper = TimeDelayHelper_new(5000);
        this->wanderPathsList = BasicArrayListD_new();
        this->waypointPathRunnable = WaypointPathRunnable_new();
}

GDWaypointBehavior2* GDWaypointBehavior2_new(PathFindingLayerInterface* ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) {
    GDWaypointBehavior2* this = java_object_alloc(sizeof(GDWaypointBehavior2), "GDWaypointBehavior2");
    GDWaypointBehavior2_init(this, ownerAdvancedRTSGameLayer, fakeWaypoint);
    return this;
}


void GDWaypointBehavior2_initRange(GDWaypointBehavior2* this, int32_t weaponRange) {
        GDWaypointBehavior_initRange((&this->base), weaponRange);
        this->closeRange = weaponRange;
        this->sensorRange = weaponRange * 4;
        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_initRange)) java_virtual_method(c23_receiver, "initRange", "initRange(PathFindingLayerInterface|int|int|)", (void*) &Waypoint2LogHelper_initRange))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this->closeRange, this->sensorRange); });
}


bool GDWaypointBehavior2_isRunning(GDWaypointBehavior2* this) {
        if (({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); })) {
            return true;
        } else {
            return false;
        }
}


// throws Exception
void GDWaypointBehavior2_processTick(GDWaypointBehavior2* this, AllBinaryLayerManager* allBinaryLayerManager) {
        if (this->base.waypointPathsListP == (GDWaypointBehavior_staticInit(), GDWaypointBehavior_DEFAULT)) {
            return;
        }
        if (this->base.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance() && ({ void* c23_receiver = (void*) (((typeof(&GDWaypointBehavior_getCurrentGeographicMapCellHistory)) java_virtual_method(this, "getCurrentGeographicMapCellHistory", "getCurrentGeographicMapCellHistory()", (void*) &GDWaypointBehavior_getCurrentGeographicMapCellHistory))((void*) this)); ((typeof(&GeographicMapCellHistory_getTotalVisited)) java_virtual_method(c23_receiver, "getTotalVisited", "getTotalVisited()", (void*) &GeographicMapCellHistory_getTotalVisited))(c23_receiver); }) > ({ void* c23_receiver = (void*) (((typeof(&GDWaypointBehavior_getCurrentGeographicMapCellHistory)) java_virtual_method(this, "getCurrentGeographicMapCellHistory", "getCurrentGeographicMapCellHistory()", (void*) &GDWaypointBehavior_getCurrentGeographicMapCellHistory))((void*) this)); ((typeof(&GeographicMapCellHistory_getTotalNotVisited)) java_virtual_method(c23_receiver, "getTotalNotVisited", "getTotalNotVisited()", (void*) &GeographicMapCellHistory_getTotalNotVisited))(c23_receiver); })) {
            ((typeof(&GDWaypointBehavior2_updatePathOnTargetMove)) java_virtual_method(this, "updatePathOnTargetMove", "updatePathOnTargetMove(String|)", (void*) &GDWaypointBehavior2_updatePathOnTargetMove))(this, this->unitWaypointStrings->VISITED_MOST_OF_THE_PATH);
        }
        if (({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); })) {
            if (this->base.waypointPathsListP != (GDWaypointBehavior2_staticInit(), GDWaypointBehavior2_runningWaypointPathList)) {
                ({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_setRunning)) java_virtual_method(c23_receiver, "setRunning", "setRunning(boolean|)", (void*) &WaypointPathRunnableBase_setRunning))(c23_receiver, false); });
                if (this->waitingOnTargetPath) {
                    GDWaypointBehavior2_setTargetPath(this);
                } else if (this->waitingOnWaypointPath) {
                    GDWaypointBehavior2_setWaypointPath(this, ({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_getTargetLayer)) java_virtual_method(c23_receiver, "getTargetLayer", "getTargetLayer()", (void*) &WaypointPathRunnableBase_getTargetLayer))(c23_receiver); }));
                } else {
                    java_throw(java_exception_new("Exception", "Should not happen"));
                }
            } else {
                ((typeof(&GDWaypointBehavior2_updatePathOnTargetMove)) java_virtual_method(this, "updatePathOnTargetMove", "updatePathOnTargetMove(String|)", (void*) &GDWaypointBehavior2_updatePathOnTargetMove))(this, this->unitWaypointStrings->RETURNING_AS_WAYPOINT_PATH_LIST);
                return;
            }
        }
        GDWaypointBehavior2_processTargetList(this);
        if (!({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); })) {
            GDWaypointBehavior2_processWaypoint(this);
        } else {
            return;
        }
        if (!({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); })) {
            GDWaypointBehavior2_processTargeting(this);
        } else {
            return;
        }
        if (!({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); })) {
            GDWaypointBehavior2_teleportIfNoProgress(this);
        } else {
            return;
        }
}


// throws Exception
static void GDWaypointBehavior2_onEnemyMovement(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface) {
        int32_t anotherTargetDistance = ({ void* c23_receiver = (void*) (this->layerDistanceUtil); ((typeof(&LayerDistanceUtil_getDistance)) java_virtual_method(c23_receiver, "getDistance", "getDistance(AllBinaryLayer|AllBinaryLayer|)", (void*) &LayerDistanceUtil_getDistance))(c23_receiver, ((CollidableDestroyableDamageableLayer*) this->base.associatedAdvancedRTSGameLayer), ((CollidableDestroyableDamageableLayer*) layerInterface)); });
        if (layerInterface == this->base.currentTargetLayerInterfaceP) {
            ((typeof(&GDWaypointBehavior_setCurrentTargetDistance)) java_virtual_method(this, "setCurrentTargetDistance", "setCurrentTargetDistance(int|)", (void*) &GDWaypointBehavior_setCurrentTargetDistance))((void*) this, anotherTargetDistance);
        } else {
            GDWaypointBehavior2_processPossibleTarget(this, layerInterface, anotherTargetDistance);
        }
}


// throws Exception
static void GDWaypointBehavior2_processPossibleTarget(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance) {
        bool isShorterThanCurrentTargetDistance = ((typeof(&GDWaypointBehavior_getCurrentTargetDistance)) java_virtual_method(this, "getCurrentTargetDistance", "getCurrentTargetDistance()", (void*) &GDWaypointBehavior_getCurrentTargetDistance))((void*) this) > anotherTargetDistance;
        bool isCurrentTargetDestroyed = this->base.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance() && ({ void* c23_receiver = (void*) (this->base.currentTargetLayerInterfaceP); ((typeof(&CollidableDestroyableDamageableLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &CollidableDestroyableDamageableLayer_isDestroyed))(c23_receiver); });
        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_processPossibleTarget)) java_virtual_method(c23_receiver, "processPossibleTarget", "processPossibleTarget(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|boolean|boolean|)", (void*) &Waypoint2LogHelper_processPossibleTarget))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed); });
        if (((typeof(&GDWaypointBehavior2_isWaypointListEmptyOrOnlyTargets)) java_virtual_method(this, "isWaypointListEmptyOrOnlyTargets", "isWaypointListEmptyOrOnlyTargets()", (void*) &GDWaypointBehavior2_isWaypointListEmptyOrOnlyTargets))(this) && ((typeof(&GDWaypointBehavior2_isInSensorRange)) java_virtual_method(this, "isInSensorRange", "isInSensorRange(CollidableDestroyableDamageableLayer|int|)", (void*) &GDWaypointBehavior2_isInSensorRange))(this, ((CollidableDestroyableDamageableLayer*) layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_processSetTarget)) java_virtual_method(c23_receiver, "processSetTarget", "processSetTarget(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|)", (void*) &Waypoint2LogHelper_processSetTarget))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance); });
            ((typeof(&GDWaypointBehavior2_setTargetWithDistance)) java_virtual_method(this, "setTargetWithDistance", "setTargetWithDistance(PathFindingLayerInterface|int|)", (void*) &GDWaypointBehavior2_setTargetWithDistance))(this, layerInterface, anotherTargetDistance);
        } else if (GDWaypointBehavior2_isCloseRange(this, ((CollidableDestroyableDamageableLayer*) layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_processPossibleTargetCloser)) java_virtual_method(c23_receiver, "processPossibleTargetCloser", "processPossibleTargetCloser(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|)", (void*) &Waypoint2LogHelper_processPossibleTargetCloser))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance); });
            ((typeof(&GDWaypointBehavior2_setTargetWithDistance)) java_virtual_method(this, "setTargetWithDistance", "setTargetWithDistance(PathFindingLayerInterface|int|)", (void*) &GDWaypointBehavior2_setTargetWithDistance))(this, layerInterface, anotherTargetDistance);
        }
}


// throws Exception
static void GDWaypointBehavior2_teleportIfNoProgress(GDWaypointBehavior2* this) {
        if (((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))((void*) this)) {
            if (({ void* c23_receiver = (void*) (this->progressTimeDelayHelper); ((typeof(&TimeDelayHelper_isTimeTNT)) java_virtual_method(c23_receiver, "isTimeTNT", "isTimeTNT()", (void*) &TimeDelayHelper_isTimeTNT))(c23_receiver); }) && this->nextUnvisitedPathGeographicMapCellPositionP != (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                WaypointLayerInterface_teleportTo(this->base.associatedAdvancedRTSGameLayer, this->nextUnvisitedPathGeographicMapCellPositionP);
            }
            if (({ void* c23_receiver = (void*) (((typeof(&GDWaypointBehavior_getCompleteTimeDelayHelper)) java_virtual_method(this, "getCompleteTimeDelayHelper", "getCompleteTimeDelayHelper()", (void*) &GDWaypointBehavior_getCompleteTimeDelayHelper))((void*) this)); ((typeof(&TimeDelayHelper_isTimeTNT)) java_virtual_method(c23_receiver, "isTimeTNT", "isTimeTNT()", (void*) &TimeDelayHelper_isTimeTNT))(c23_receiver); })) {
                GeographicMapCellPosition* geographicMapCellPosition = ((GeographicMapCellPosition*) ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->base.currentGeographicMapCellHistoryP); ((typeof(&GeographicMapCellHistory_getTracked)) java_virtual_method(c23_receiver, "getTracked", "getTracked()", (void*) &GeographicMapCellHistory_getTracked))(c23_receiver); })); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, ({ void* c23_receiver = (void*) (this->base.currentGeographicMapCellHistoryP); ((typeof(&GeographicMapCellHistory_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &GeographicMapCellHistory_getSize))(c23_receiver); }) - 1); }));
                WaypointLayerInterface_teleportTo(this->base.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
            }
        }
}


// throws Exception
void GDWaypointBehavior2_updatePathOnTargetMove(GDWaypointBehavior2* this, const char* reason) {
        CollidableDestroyableDamageableLayer* currentTargetLayerInterface = this->base.currentTargetLayerInterfaceP;
        if (currentTargetLayerInterface != CollidableDestroyableDamageableLayer_getNullInstance()) {
            GeographicMapCellPosition* geographicMapCellPosition = WaypointLayerInterface_getCurrentGeographicMapCellPosition((((PathFindingLayerInterface*) currentTargetLayerInterface)));
            if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                return;
            }
            if (this->base.currentTargetGeographicMapCellPosition != geographicMapCellPosition) {
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_targetMovedSoRetarget)) java_virtual_method(c23_receiver, "targetMovedSoRetarget", "targetMovedSoRetarget(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_targetMovedSoRetarget))(c23_receiver, this->base.associatedAdvancedRTSGameLayer); });
                ((typeof(&GDWaypointBehavior_setWaypointPathsList)) java_virtual_method(this, "setWaypointPathsList", "setWaypointPathsList(BasicArrayList|)", (void*) &GDWaypointBehavior_setWaypointPathsList))((void*) this, (GDWaypointBehavior_staticInit(), GDWaypointBehavior_DEFAULT));
                ((typeof(&GDWaypointBehavior2_setTarget)) java_virtual_method(this, "setTarget", "setTarget(PathFindingLayerInterface|)", (void*) &GDWaypointBehavior2_setTarget))(this, ((PathFindingLayerInterface*) currentTargetLayerInterface));
            } else {
            }
        } else {
            java_throw(java_exception_new("RuntimeException", ""));
        }
}


// throws Exception
void GDWaypointBehavior2_setTarget(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface) {
        int32_t anotherTargetDistance = ({ void* c23_receiver = (void*) (this->layerDistanceUtil); ((typeof(&LayerDistanceUtil_getDistance)) java_virtual_method(c23_receiver, "getDistance", "getDistance(AllBinaryLayer|AllBinaryLayer|)", (void*) &LayerDistanceUtil_getDistance))(c23_receiver, ((AllBinaryLayer*) this->base.associatedAdvancedRTSGameLayer), ((AllBinaryLayer*) layerInterface)); });
        ((typeof(&GDWaypointBehavior2_setTargetWithDistance)) java_virtual_method(this, "setTargetWithDistance", "setTargetWithDistance(PathFindingLayerInterface|int|)", (void*) &GDWaypointBehavior2_setTargetWithDistance))(this, layerInterface, anotherTargetDistance);
}


// throws Exception
void GDWaypointBehavior2_setTargetWithDistance(GDWaypointBehavior2* this, PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance) {
        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_setTarget)) java_virtual_method(c23_receiver, "setTarget", "setTarget(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|)", (void*) &Waypoint2LogHelper_setTarget))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance); });
        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->TARGET, BasicColorFactory_getInstance()->GREEN); });
        WaypointLayerInterface_setLoad(this->base.associatedAdvancedRTSGameLayer, 0);
        ((typeof(&GDWaypointBehavior_setCurrentTargetDistance)) java_virtual_method(this, "setCurrentTargetDistance", "setCurrentTargetDistance(int|)", (void*) &GDWaypointBehavior_setCurrentTargetDistance))((void*) this, anotherTargetDistance);
        ((typeof(&GDWaypointBehavior_setCurrentTargetLayerInterface)) java_virtual_method(this, "setCurrentTargetLayerInterface", "setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_setCurrentTargetLayerInterface))((void*) this, ((CollidableDestroyableDamageableLayer*) layerInterface));
        ((typeof(&GDWaypointBehavior_setTrackingWaypoint)) java_virtual_method(this, "setTrackingWaypoint", "setTrackingWaypoint(boolean|)", (void*) &GDWaypointBehavior_setTrackingWaypoint))((void*) this, false);
        ({ void* c23_receiver = (void*) (this->base.targetListP); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
        if (!GDWaypointBehavior2_isCloseRange(this, ((CollidableDestroyableDamageableLayer*) layerInterface), anotherTargetDistance) && ((typeof(&GDWaypointBehavior_canInsertWaypoint)) java_virtual_method(this, "canInsertWaypoint", "canInsertWaypoint(int|CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_canInsertWaypoint))((void*) this, 0, this->base.currentTargetLayerInterfaceP)) {
            GeographicMapCellPosition* geographicMapCellPosition = WaypointLayerInterface_getCurrentGeographicMapCellPosition(this->base.associatedAdvancedRTSGameLayer);
            if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                return;
            }
            PathFindingLayerInterface* pathFindingLayerInterface = (((PathFindingLayerInterface*) this->base.currentTargetLayerInterfaceP));
            WaypointBase* waypoint = ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypointBehavior(pathFindingLayerInterface)); ((typeof(&WaypointBehaviorBase_getWaypoint)) java_virtual_method(c23_receiver, "getWaypoint", "getWaypoint()", (void*) &WaypointBehaviorBase_getWaypoint))(c23_receiver); });
            BasicArrayList* list = ({ void* c23_receiver = (void*) (waypoint); ((typeof(&WaypointBase_getPathsListFromCacheOnly)) java_virtual_method(c23_receiver, "getPathsListFromCacheOnly", "getPathsListFromCacheOnly(GeographicMapCellPosition|)", (void*) &WaypointBase_getPathsListFromCacheOnly))(c23_receiver, geographicMapCellPosition); });
            ((typeof(&GDWaypointBehavior_setWaypointPathsList)) java_virtual_method(this, "setWaypointPathsList", "setWaypointPathsList(BasicArrayList|)", (void*) &GDWaypointBehavior_setWaypointPathsList))((void*) this, list);
            if (this->base.waypointPathsListP == ({ void* c23_receiver = (void*) (BasicArrayListUtil_getInstance()); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })) {
                this->targetWithoutCachedPathLayerInterface = this->base.currentTargetLayerInterfaceP;
            } else if (({ void* c23_receiver = (void*) (this->base.waypointPathsListP); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) != 0) {
                GDWaypointBehavior2_setTargetPath(this);
            }
        }
}


// throws Exception
static void GDWaypointBehavior2_setTargetPath(GDWaypointBehavior2* this) {
        if (this->base.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance()) {
            if (({ void* c23_receiver = (void*) (this->base.currentTargetLayerInterfaceP); ((typeof(&CollidableDestroyableDamageableLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &CollidableDestroyableDamageableLayer_isDestroyed))(c23_receiver); })) {
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_setTargetPath)) java_virtual_method(c23_receiver, "setTargetPath", "setTargetPath(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_setTargetPath))(c23_receiver, this->base.associatedAdvancedRTSGameLayer); });
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->KILL, BasicColorFactory_getInstance()->ORANGE); });
                ((typeof(&GDWaypointBehavior2_clearTarget)) java_virtual_method(this, "clearTarget", "clearTarget()", (void*) &GDWaypointBehavior2_clearTarget))(this);
                return;
            }
            if (this->base.currentTargetLayerInterfaceP == ({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_getTargetLayer)) java_virtual_method(c23_receiver, "getTargetLayer", "getTargetLayer()", (void*) &WaypointPathRunnableBase_getTargetLayer))(c23_receiver); })) {
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_setTargetPathIgnoreNewPath)) java_virtual_method(c23_receiver, "setTargetPathIgnoreNewPath", "setTargetPathIgnoreNewPath(PathFindingLayerInterface|WaypointBehaviorBase|)", (void*) &Waypoint2LogHelper_setTargetPathIgnoreNewPath))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this); });
                ((typeof(&GDWaypointBehavior_insertWaypoint)) java_virtual_method(this, "insertWaypoint", "insertWaypoint(int|CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_insertWaypoint))((void*) this, 0, this->base.currentTargetLayerInterfaceP);
                ((typeof(&GDWaypointBehavior_setRandomGeographicMapCellHistory)) java_virtual_method(this, "setRandomGeographicMapCellHistory", "setRandomGeographicMapCellHistory(BasicArrayList|)", (void*) &GDWaypointBehavior_setRandomGeographicMapCellHistory))((void*) this, this->base.waypointPathsListP);
            }
        }
}


// throws Exception
void GDWaypointBehavior2_setGeographicMapCellHistoryPath(GDWaypointBehavior2* this, BasicArrayList* geographicMapCellPositionBasicArrayList) {
        ((typeof(&GDWaypointBehavior_setCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "setCurrentPathGeographicMapCellPosition", "setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior_setCurrentPathGeographicMapCellPosition))((void*) this, (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION));
        ((typeof(&GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition)) java_virtual_method(this, "setNextUnvisitedPathGeographicMapCellPosition", "setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition))(this, (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION));
        GDWaypointBehavior_setGeographicMapCellHistoryPath((&this->base), geographicMapCellPositionBasicArrayList);
}


// throws Exception
static void GDWaypointBehavior2_processWaypoint(GDWaypointBehavior2* this) {
        int32_t size = ({ void* c23_receiver = (void*) (this->base.targetListP); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        if (size > 0) {
            PathFindingLayerInterface* targetLayer = ((PathFindingLayerInterface*) ({ void* c23_receiver = (void*) (this->base.targetListP); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); }));
            ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_processWaypoint)) java_virtual_method(c23_receiver, "processWaypoint", "processWaypoint(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|int|)", (void*) &Waypoint2LogHelper_processWaypoint))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this, targetLayer, size); });
            if (DestroyableInterface_isDestroyed(targetLayer)) {
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->WAYPOINT_DESTROYED_SHORT, BasicColorFactory_getInstance()->YELLOW); });
                GDWaypointBehavior2_removeWaypoint(this, targetLayer, this->unitWaypointStrings->WAYPOINT_DESTROYED);
            } else {
                GeographicMapCellPosition* geographicMapCellPosition = WaypointLayerInterface_getCurrentGeographicMapCellPosition(this->base.associatedAdvancedRTSGameLayer);
                if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                    return;
                }
                if (((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))((void*) this)) {
                    ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_processWaypointTracked)) java_virtual_method(c23_receiver, "processWaypointTracked", "processWaypointTracked(PathFindingLayerInterface|WaypointBehaviorBase|)", (void*) &Waypoint2LogHelper_processWaypointTracked))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this); });
                    if (GDWaypointBehavior2_visitIfAtMidPoint(this, geographicMapCellPosition)) {
                        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_processWaypointTrackedVisit)) java_virtual_method(c23_receiver, "processWaypointTrackedVisit", "processWaypointTrackedVisit(PathFindingLayerInterface|GeographicMapCellPosition|)", (void*) &Waypoint2LogHelper_processWaypointTrackedVisit))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, geographicMapCellPosition); });
                    }
                    if (({ void* c23_receiver = (void*) (this->base.currentGeographicMapCellHistoryP); ((typeof(&GeographicMapCellHistory_isAllVisited2)) java_virtual_method(c23_receiver, "isAllVisited2", "isAllVisited2()", (void*) &GeographicMapCellHistory_isAllVisited2))(c23_receiver); }) && this->base.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance()) {
                        PathFindingLayerInterface* oldWaypointLayer = ((PathFindingLayerInterface*) this->base.currentTargetLayerInterfaceP);
                        ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypointBehavior(oldWaypointLayer)); ((typeof(&WaypointBehaviorBase_getWaypoint)) java_virtual_method(c23_receiver, "getWaypoint", "getWaypoint()", (void*) &WaypointBehaviorBase_getWaypoint))(c23_receiver); })); ((typeof(&WaypointBase_visit)) java_virtual_method(c23_receiver, "visit", "visit(PathFindingLayerInterface|)", (void*) &WaypointBase_visit))(c23_receiver, this->base.associatedAdvancedRTSGameLayer); });
                        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->ALL_VISITED_SHORT, BasicColorFactory_getInstance()->GREEN); });
                        ((typeof(&GDWaypointBehavior2_updatePathOnTargetMove)) java_virtual_method(this, "updatePathOnTargetMove", "updatePathOnTargetMove(String|)", (void*) &GDWaypointBehavior2_updatePathOnTargetMove))(this, this->unitWaypointStrings->_ALL_VISITED_SHORT_);
                    }
                } else if (this->base.currentTargetLayerInterfaceP == CollidableDestroyableDamageableLayer_getNullInstance() || this->base.base.waypointOverridesAttacking) {
                    BasicArrayList* list = ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypointBehavior(targetLayer)); ((typeof(&WaypointBehaviorBase_getWaypoint)) java_virtual_method(c23_receiver, "getWaypoint", "getWaypoint()", (void*) &WaypointBehaviorBase_getWaypoint))(c23_receiver); })); ((typeof(&WaypointBase_getPathsListFromCacheOnly)) java_virtual_method(c23_receiver, "getPathsListFromCacheOnly", "getPathsListFromCacheOnly(GeographicMapCellPosition|)", (void*) &WaypointBase_getPathsListFromCacheOnly))(c23_receiver, geographicMapCellPosition); });
                    ((typeof(&GDWaypointBehavior_setWaypointPathsList)) java_virtual_method(this, "setWaypointPathsList", "setWaypointPathsList(BasicArrayList|)", (void*) &GDWaypointBehavior_setWaypointPathsList))((void*) this, list);
                    if (this->base.waypointPathsListP == ({ void* c23_receiver = (void*) (BasicArrayListUtil_getInstance()); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })) {
                        this->waitingOnWaypointPath = true;
                        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->THINKING, BasicColorFactory_getInstance()->GREEN); });
                        GDWaypointBehavior2_runWaypointPathTask(this, targetLayer);
                        return;
                    }
                    GDWaypointBehavior2_setWaypointPath(this, targetLayer);
                }
            }
        }
}


// throws Exception
static void GDWaypointBehavior2_wander(GDWaypointBehavior2* this) {
        if (({ void* c23_receiver = (void*) (this->base.currentGeographicMapCellHistoryP); ((typeof(&GeographicMapCellHistory_isAllVisited2)) java_virtual_method(c23_receiver, "isAllVisited2", "isAllVisited2()", (void*) &GeographicMapCellHistory_isAllVisited2))(c23_receiver); })) {
            ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_wander)) java_virtual_method(c23_receiver, "wander", "wander(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_wander))(c23_receiver, this->base.associatedAdvancedRTSGameLayer); });
            ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->WANDERING, BasicColorFactory_getInstance()->RED); });
            ({ void* c23_receiver = (void*) (this->wanderPathsList); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
            ({ void* c23_receiver = (void*) (this->wanderPathsList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, WaypointLayerInterface_getSurroundingGeographicMapCellPositionList(this->base.associatedAdvancedRTSGameLayer)); });
            ((typeof(&GDWaypointBehavior_setRandomGeographicMapCellHistory)) java_virtual_method(this, "setRandomGeographicMapCellHistory", "setRandomGeographicMapCellHistory(BasicArrayList|)", (void*) &GDWaypointBehavior_setRandomGeographicMapCellHistory))((void*) this, this->wanderPathsList);
        }
        GDWaypointBehavior2_visitIfAtMidPoint(this, ((typeof(&GDWaypointBehavior_getCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "getCurrentPathGeographicMapCellPosition", "getCurrentPathGeographicMapCellPosition()", (void*) &GDWaypointBehavior_getCurrentPathGeographicMapCellPosition))((void*) this));
        GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition(this);
        WaypointLayerInterface_trackTo(this->base.associatedAdvancedRTSGameLayer, this->unitWaypointStrings->NEXT_PATH_NODE);
}


static bool GDWaypointBehavior2_visitIfAtMidPoint(GDWaypointBehavior2* this, GeographicMapCellPosition* geographicMapCellPosition) {
        CollidableDestroyableDamageableLayer* unitLayer = ((CollidableDestroyableDamageableLayer*) this->base.associatedAdvancedRTSGameLayer);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION) && this->nextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition) {
            GPoint* point = ({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&GeographicMapCellPosition_getMidPoint)) java_virtual_method(c23_receiver, "getMidPoint", "getMidPoint()", (void*) &GeographicMapCellPosition_getMidPoint))(c23_receiver); });
            GPoint* afterNextPoint = ({ void* c23_receiver = (void*) (this->afterNextUnvisitedPathGeographicMapCellPosition); ((typeof(&GeographicMapCellPosition_getMidPoint)) java_virtual_method(c23_receiver, "getMidPoint", "getMidPoint()", (void*) &GeographicMapCellPosition_getMidPoint))(c23_receiver); });
            bool beyondMidPoint = true;
            if (({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); }) == ({ void* c23_receiver = (void*) (this->afterNextUnvisitedPathGeographicMapCellPosition); ((typeof(&CellPosition_getColumn)) java_virtual_method(c23_receiver, "getColumn", "getColumn()", (void*) &CellPosition_getColumn))(c23_receiver); })) {
            } else if (({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }) < ({ void* c23_receiver = (void*) (afterNextPoint); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })) {
                if (({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); }) < ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })) {
                    beyondMidPoint = false;
                }
            } else {
                if (({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); }) > ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })) {
                    beyondMidPoint = false;
                }
            }
            if (({ void* c23_receiver = (void*) (geographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); }) == ({ void* c23_receiver = (void*) (this->afterNextUnvisitedPathGeographicMapCellPosition); ((typeof(&CellPosition_getRow)) java_virtual_method(c23_receiver, "getRow", "getRow()", (void*) &CellPosition_getRow))(c23_receiver); })) {
            } else if (({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }) < ({ void* c23_receiver = (void*) (afterNextPoint); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })) {
                if (({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); }) < ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })) {
                    beyondMidPoint = false;
                }
            } else {
                if (({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (unitLayer); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); }) > ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return ({ void* c23_receiver = (void*) (this->base.currentGeographicMapCellHistoryP); ((typeof(&GeographicMapCellHistory_visit)) java_virtual_method(c23_receiver, "visit", "visit(GeographicMapCellPosition|)", (void*) &GeographicMapCellHistory_visit))(c23_receiver, geographicMapCellPosition); });
            }
        }
        return false;
}


// throws Exception
static void GDWaypointBehavior2_processTargetList(GDWaypointBehavior2* this) {
        for (int32_t index = ({ void* c23_receiver = (void*) (((typeof(&GDWaypointBehavior_getPossibleTargetList)) java_virtual_method(this, "getPossibleTargetList", "getPossibleTargetList()", (void*) &GDWaypointBehavior_getPossibleTargetList))((void*) this)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 1; index >= 0; index--) {
            PathFindingLayerInterface* layerInterface = ((PathFindingLayerInterface*) ({ void* c23_receiver = (void*) (((typeof(&GDWaypointBehavior_getPossibleTargetList)) java_virtual_method(this, "getPossibleTargetList", "getPossibleTargetList()", (void*) &GDWaypointBehavior_getPossibleTargetList))((void*) this)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
            if (DestroyableInterface_isDestroyed(layerInterface)) {
                ({ void* c23_receiver = (void*) (((typeof(&GDWaypointBehavior_getPossibleTargetList)) java_virtual_method(this, "getPossibleTargetList", "getPossibleTargetList()", (void*) &GDWaypointBehavior_getPossibleTargetList))((void*) this)); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, layerInterface); });
            } else {
                GDWaypointBehavior2_onEnemyMovement(this, layerInterface);
            }
        }
        if (this->targetWithoutCachedPathLayerInterface != CollidableDestroyableDamageableLayer_getNullInstance()) {
            this->waitingOnTargetPath = true;
            ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->THINKING_ABOUT_TARGET, BasicColorFactory_getInstance()->GREEN); });
            GDWaypointBehavior2_runWaypointPathTask(this, ((PathFindingLayerInterface*) this->base.currentTargetLayerInterfaceP));
            this->targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer_getNullInstance();
        }
        ({ void* c23_receiver = (void*) (((typeof(&GDWaypointBehavior_getPossibleTargetList)) java_virtual_method(this, "getPossibleTargetList", "getPossibleTargetList()", (void*) &GDWaypointBehavior_getPossibleTargetList))((void*) this)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
}


// throws Exception
static void GDWaypointBehavior2_processTargeting(GDWaypointBehavior2* this) {
        if (this->base.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance() && (((typeof(&GDWaypointBehavior2_isInSensorRange)) java_virtual_method(this, "isInSensorRange", "isInSensorRange(CollidableDestroyableDamageableLayer|int|)", (void*) &GDWaypointBehavior2_isInSensorRange))(this, this->base.currentTargetLayerInterfaceP, ((typeof(&GDWaypointBehavior_getCurrentTargetDistance)) java_virtual_method(this, "getCurrentTargetDistance", "getCurrentTargetDistance()", (void*) &GDWaypointBehavior_getCurrentTargetDistance))((void*) this)) || ((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))((void*) this) || this->targetWithoutSensors)) {
            if (({ void* c23_receiver = (void*) (this->base.currentTargetLayerInterfaceP); ((typeof(&CollidableDestroyableDamageableLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &CollidableDestroyableDamageableLayer_isDestroyed))(c23_receiver); })) {
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_targetDestroyed)) java_virtual_method(c23_receiver, "targetDestroyed", "targetDestroyed(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_targetDestroyed))(c23_receiver, this->base.associatedAdvancedRTSGameLayer); });
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->KILL, BasicColorFactory_getInstance()->ORANGE); });
                ((typeof(&GDWaypointBehavior2_clearTarget)) java_virtual_method(this, "clearTarget", "clearTarget()", (void*) &GDWaypointBehavior2_clearTarget))(this);
                return;
            }
            int32_t dx = 0;
            int32_t dy = 0;
            CollidableDestroyableDamageableLayer* associatedAdvancedRTSGameLayer2 = ((CollidableDestroyableDamageableLayer*) this->base.associatedAdvancedRTSGameLayer);
            if (((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))((void*) this)) {
                GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition(this);
                GPoint* point = ({ void* c23_receiver = (void*) (this->nextUnvisitedPathGeographicMapCellPositionP); ((typeof(&GeographicMapCellPosition_getMidPoint)) java_virtual_method(c23_receiver, "getMidPoint", "getMidPoint()", (void*) &GeographicMapCellPosition_getMidPoint))(c23_receiver); });
                GeographicMapCompositeInterface* geographicMapCompositeInterface = ((GeographicMapCompositeInterface*) associatedAdvancedRTSGameLayer2->allBinaryGameLayerManagerP);
                BasicGeographicMap* geographicMapInterface = GeographicMapCompositeInterface_getGeographicMapInterface(geographicMapCompositeInterface)[0];
                AllBinaryTiledLayer* tiledLayer = ({ void* c23_receiver = (void*) (geographicMapInterface); ((typeof(&BasicGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(c23_receiver, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BasicGeographicMap_getAllBinaryTiledLayer))(c23_receiver); });
                dx = ({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); }) - ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }) + ({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&Layer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &Layer_getXP))(c23_receiver); });
                dy = ({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); }) - ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }) + ({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&Layer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &Layer_getYP))(c23_receiver); });
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_processTargeting)) java_virtual_method(c23_receiver, "processTargeting", "processTargeting(PathFindingLayerInterface|int|int|)", (void*) &Waypoint2LogHelper_processTargeting))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, dx, dy); });
            } else {
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_processTargetingNonWayPoint)) java_virtual_method(c23_receiver, "processTargetingNonWayPoint", "processTargetingNonWayPoint(PathFindingLayerInterface|int|int|)", (void*) &Waypoint2LogHelper_processTargetingNonWayPoint))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, dx, dy); });
                dx = (({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); })) - (({ void* c23_receiver = (void*) (this->base.currentTargetLayerInterfaceP); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (this->base.currentTargetLayerInterfaceP); ((typeof(&AllBinaryLayer_getHalfWidth)) java_virtual_method(c23_receiver, "getHalfWidth", "getHalfWidth()", (void*) &AllBinaryLayer_getHalfWidth))(c23_receiver); }));
                dy = (({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (associatedAdvancedRTSGameLayer2); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })) - (({ void* c23_receiver = (void*) (this->base.currentTargetLayerInterfaceP); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }) + ({ void* c23_receiver = (void*) (this->base.currentTargetLayerInterfaceP); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); }));
            }
            WaypointLayerInterface_trackToDXY(this->base.associatedAdvancedRTSGameLayer, dx, dy);
        } else {
            if (WaypointLayerInterface_isShowMoreCaptionStates(this->base.associatedAdvancedRTSGameLayer)) {
                ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->STOP, BasicColorFactory_getInstance()->YELLOW); });
            }
            WaypointLayerInterface_allStop(this->base.associatedAdvancedRTSGameLayer);
        }
}


// throws Exception
static void GDWaypointBehavior2_updateCurrentPathGeographicMapCellPosition(GDWaypointBehavior2* this) {
        ((typeof(&GDWaypointBehavior_setLastPathGeographicMapCellPosition)) java_virtual_method(this, "setLastPathGeographicMapCellPosition", "setLastPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior_setLastPathGeographicMapCellPosition))((void*) this, ((typeof(&GDWaypointBehavior_getCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "getCurrentPathGeographicMapCellPosition", "getCurrentPathGeographicMapCellPosition()", (void*) &GDWaypointBehavior_getCurrentPathGeographicMapCellPosition))((void*) this));
        ((typeof(&GDWaypointBehavior_setCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "setCurrentPathGeographicMapCellPosition", "setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior_setCurrentPathGeographicMapCellPosition))((void*) this, WaypointLayerInterface_getCurrentGeographicMapCellPosition(this->base.associatedAdvancedRTSGameLayer));
        ((typeof(&GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition)) java_virtual_method(this, "setNextUnvisitedPathGeographicMapCellPosition", "setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) &GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition))(this, ({ void* c23_receiver = (void*) (this->base.currentGeographicMapCellHistoryP); ((typeof(&GeographicMapCellHistory_getFirstUnvisited)) java_virtual_method(c23_receiver, "getFirstUnvisited", "getFirstUnvisited()", (void*) &GeographicMapCellHistory_getFirstUnvisited))(c23_receiver); }));
        this->afterNextUnvisitedPathGeographicMapCellPosition = ({ void* c23_receiver = (void*) (this->base.currentGeographicMapCellHistoryP); ((typeof(&GeographicMapCellHistory_getAfterIfNotLast)) java_virtual_method(c23_receiver, "getAfterIfNotLast", "getAfterIfNotLast(GeographicMapCellPosition|)", (void*) &GeographicMapCellHistory_getAfterIfNotLast))(c23_receiver, this->nextUnvisitedPathGeographicMapCellPositionP); });
        if (((typeof(&GDWaypointBehavior_getCurrentPathGeographicMapCellPosition)) java_virtual_method(this, "getCurrentPathGeographicMapCellPosition", "getCurrentPathGeographicMapCellPosition()", (void*) &GDWaypointBehavior_getCurrentPathGeographicMapCellPosition))((void*) this) != this->nextUnvisitedPathGeographicMapCellPositionP) {
            ({ void* c23_receiver = (void*) (this->progressTimeDelayHelper); ((typeof(&TimeDelayHelper_setStartTimeTNT)) java_virtual_method(c23_receiver, "setStartTimeTNT", "setStartTimeTNT()", (void*) &TimeDelayHelper_setStartTimeTNT))(c23_receiver); });
        }
}


// throws Exception
static void GDWaypointBehavior2_setWaypointPath(GDWaypointBehavior2* this, PathFindingLayerInterface* waypointLayer) {
        if (({ void* c23_receiver = (void*) (this->base.waypointPathsListP); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) != 0) {
            ((typeof(&GDWaypointBehavior_setCurrentTargetLayerInterface)) java_virtual_method(this, "setCurrentTargetLayerInterface", "setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_setCurrentTargetLayerInterface))((void*) this, ((CollidableDestroyableDamageableLayer*) waypointLayer));
            ((typeof(&GDWaypointBehavior_setCurrentTargetDistance)) java_virtual_method(this, "setCurrentTargetDistance", "setCurrentTargetDistance(int|)", (void*) &GDWaypointBehavior_setCurrentTargetDistance))((void*) this, (Integer_staticInit(), Integer_MAX_VALUE));
            ((typeof(&GDWaypointBehavior_setRandomGeographicMapCellHistory)) java_virtual_method(this, "setRandomGeographicMapCellHistory", "setRandomGeographicMapCellHistory(BasicArrayList|)", (void*) &GDWaypointBehavior_setRandomGeographicMapCellHistory))((void*) this, this->base.waypointPathsListP);
        } else {
            ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypointBehavior(waypointLayer)); ((typeof(&WaypointBehaviorBase_getWaypoint)) java_virtual_method(c23_receiver, "getWaypoint", "getWaypoint()", (void*) &WaypointBehaviorBase_getWaypoint))(c23_receiver); })); ((typeof(&WaypointBase_visit)) java_virtual_method(c23_receiver, "visit", "visit(PathFindingLayerInterface|)", (void*) &WaypointBase_visit))(c23_receiver, this->base.associatedAdvancedRTSGameLayer); });
            ({ void* c23_receiver = (void*) (WaypointLayerInterface_getCaptionAnimationHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, this->unitWaypointStrings->ALREADY_THERE_SHORT, BasicColorFactory_getInstance()->YELLOW); });
            ((typeof(&GDWaypointBehavior2_updatePathOnTargetMove)) java_virtual_method(this, "updatePathOnTargetMove", "updatePathOnTargetMove(String|)", (void*) &GDWaypointBehavior2_updatePathOnTargetMove))(this, this->unitWaypointStrings->_ALREADY_THERE_SHORT_);
        }
}


// throws Exception
static void GDWaypointBehavior2_runWaypointPathTask(GDWaypointBehavior2* this, PathFindingLayerInterface* waypointLayer) {
        ((typeof(&GDWaypointBehavior_setWaypointPathsList)) java_virtual_method(this, "setWaypointPathsList", "setWaypointPathsList(BasicArrayList|)", (void*) &GDWaypointBehavior_setWaypointPathsList))((void*) this, (GDWaypointBehavior2_staticInit(), GDWaypointBehavior2_runningWaypointPathList));
        if (({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_isRunning)) java_virtual_method(c23_receiver, "isRunning", "isRunning()", (void*) &WaypointPathRunnableBase_isRunning))(c23_receiver); })) {
            java_throw(java_exception_new("Exception", "Should never be running here"));
        }
        ({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_setRunning)) java_virtual_method(c23_receiver, "setRunning", "setRunning(boolean|)", (void*) &WaypointPathRunnableBase_setRunning))(c23_receiver, true); });
        ({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_setUnitLayer)) java_virtual_method(c23_receiver, "setUnitLayer", "setUnitLayer(PathFindingLayerInterface|)", (void*) &WaypointPathRunnableBase_setUnitLayer))(c23_receiver, this->base.associatedAdvancedRTSGameLayer); });
        ({ void* c23_receiver = (void*) (this->waypointPathRunnable); ((typeof(&WaypointPathRunnableBase_setTargetLayer)) java_virtual_method(c23_receiver, "setTargetLayer", "setTargetLayer(PathFindingLayerInterface|)", (void*) &WaypointPathRunnableBase_setTargetLayer))(c23_receiver, waypointLayer); });
        ({ void* c23_receiver = (void*) (this->pathFindingThreadPool); ((typeof(&ThreadPool_runTaskWithPriority)) java_virtual_method(c23_receiver, "runTaskWithPriority", "runTaskWithPriority(PriorityRunnable|)", (void*) &ThreadPool_runTaskWithPriority))(c23_receiver, this->waypointPathRunnable); });
}


// throws Exception
static void GDWaypointBehavior2_removeWaypoint(GDWaypointBehavior2* this, PathFindingLayerInterface* waypointLayer, const char* reason) {
        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_removeWaypoint)) java_virtual_method(c23_receiver, "removeWaypoint", "removeWaypoint(PathFindingLayerInterface|WaypointBehaviorBase|PathFindingLayerInterface|String|)", (void*) &Waypoint2LogHelper_removeWaypoint))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this, waypointLayer, reason); });
        ({ void* c23_receiver = (void*) (this->base.targetListP); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, waypointLayer); });
        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_removeWaypointList)) java_virtual_method(c23_receiver, "removeWaypointList", "removeWaypointList(PathFindingLayerInterface|WaypointBehaviorBase|BasicArrayList|)", (void*) &Waypoint2LogHelper_removeWaypointList))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this, this->base.targetListP); });
        if (this->base.currentTargetLayerInterfaceP == waypointLayer) {
            ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_removeWaypointClear)) java_virtual_method(c23_receiver, "removeWaypointClear", "removeWaypointClear(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_removeWaypointClear))(c23_receiver, this->base.associatedAdvancedRTSGameLayer); });
            ((typeof(&GDWaypointBehavior2_clearTarget)) java_virtual_method(this, "clearTarget", "clearTarget()", (void*) &GDWaypointBehavior2_clearTarget))(this);
        }
}


// throws Exception
void GDWaypointBehavior2_clearTarget(GDWaypointBehavior2* this) {
        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_clearTarget)) java_virtual_method(c23_receiver, "clearTarget", "clearTarget(PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_clearTarget))(c23_receiver, this->base.associatedAdvancedRTSGameLayer); });
        ((typeof(&GDWaypointBehavior_setCurrentTargetLayerInterface)) java_virtual_method(this, "setCurrentTargetLayerInterface", "setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_setCurrentTargetLayerInterface))((void*) this, CollidableDestroyableDamageableLayer_getNullInstance());
        ((typeof(&GDWaypointBehavior_setTrackingWaypoint)) java_virtual_method(this, "setTrackingWaypoint", "setTrackingWaypoint(boolean|)", (void*) &GDWaypointBehavior_setTrackingWaypoint))((void*) this, false);
        ((typeof(&GDWaypointBehavior_setCurrentTargetDistance)) java_virtual_method(this, "setCurrentTargetDistance", "setCurrentTargetDistance(int|)", (void*) &GDWaypointBehavior_setCurrentTargetDistance))((void*) this, (Integer_staticInit(), Integer_MAX_VALUE));
        ({ void* c23_receiver = (void*) (TrackingEventHandler_getInstance()); ((typeof(&BasicEventHandler_fireEvent)) java_virtual_method(c23_receiver, "fireEvent", "fireEvent(AllBinaryEventObject|)", (void*) &BasicEventHandler_fireEvent))(c23_receiver, WaypointLayerInterface_getTrackingEvent(this->base.associatedAdvancedRTSGameLayer)); });
}


bool GDWaypointBehavior2_isWaypointListEmptyOrOnlyTargets(GDWaypointBehavior2* this) {
        BasicArrayList* list = this->base.targetListP;
        if (({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) == 0) {
            return true;
        }
        for (int32_t index = ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 1; index >= 0; index--) {
            PathFindingLayerInterface* layerInterface = ((PathFindingLayerInterface*) ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
            if (WaypointLayerInterface_isWaypointListEmptyOrOnlyTargets(layerInterface)) {
                return false;
            }
        }
        return true;
}


static bool GDWaypointBehavior2_isCloseRange(GDWaypointBehavior2* this, CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance) {
        return targetDistance < this->closeRange + ({ void* c23_receiver = (void*) (layerInterface); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); });
}


bool GDWaypointBehavior2_isInSensorRange(GDWaypointBehavior2* this, CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance) {
        return targetDistance < this->sensorRange + ({ void* c23_receiver = (void*) (layerInterface); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); });
}


const char* GDWaypointBehavior2_getCurrentTargetingStateString(GDWaypointBehavior2* this) {
        StringMaker* stringBuffer = StringMaker_new();
        if (this->base.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance()) {
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, GDWaypointBehavior2_TARGET_LAYER); });
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, CommonSeps_getInstance()->SPACE); });
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, ({ void* c23_receiver = (void*) (this->base.currentTargetLayerInterfaceP); ((typeof(&AllBinaryLayer_getName)) java_virtual_method(c23_receiver, "getName", "getName()", (void*) &AllBinaryLayer_getName))(c23_receiver); })); });
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " with"); });
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, CommonSeps_getInstance()->SPACE); });
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, GDWaypointBehavior2_TARGET_DISTANCE); });
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, CommonSeps_getInstance()->SPACE); });
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, ((typeof(&GDWaypointBehavior_getCurrentTargetDistance)) java_virtual_method(this, "getCurrentTargetDistance", "getCurrentTargetDistance()", (void*) &GDWaypointBehavior_getCurrentTargetDistance))((void*) this)); });
        }
        return java_string_of(stringBuffer);
}


// throws Exception
void GDWaypointBehavior2_addWaypointFromUser(GDWaypointBehavior2* this, PathFindingLayerInterface* advancedRTSGameLayer) {
        if (DestroyableInterface_isDestroyed(advancedRTSGameLayer)) {
            java_throw(java_exception_new("Exception", java_concat("Trying to add a dead: ", java_string_of(advancedRTSGameLayer))));
        }
        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypoint2LogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&Waypoint2LogHelper_addWaypointFromUser)) java_virtual_method(c23_receiver, "addWaypointFromUser", "addWaypointFromUser(PathFindingLayerInterface|PathFindingLayerInterface|)", (void*) &Waypoint2LogHelper_addWaypointFromUser))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, advancedRTSGameLayer); });
        ({ void* c23_receiver = (void*) (this->base.targetListP); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
        ({ void* c23_receiver = (void*) (this->base.targetListP); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, advancedRTSGameLayer); });
        ((typeof(&GDWaypointBehavior2_clearTarget)) java_virtual_method(this, "clearTarget", "clearTarget()", (void*) &GDWaypointBehavior2_clearTarget))(this);
}


// throws Exception
void GDWaypointBehavior2_addBuildingChase(GDWaypointBehavior2* this, AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) {
        if (!({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->buildingSteeringVisitor); ((typeof(&SteeringVisitor_getList)) java_virtual_method(c23_receiver, "getList", "getList()", (void*) &SteeringVisitor_getList))(c23_receiver); })); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, allbinaryLayer); })) {
            ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->buildingSteeringVisitor); ((typeof(&SteeringVisitor_getList)) java_virtual_method(c23_receiver, "getList", "getList()", (void*) &SteeringVisitor_getList))(c23_receiver); })); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, allbinaryLayer); });
            ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->buildingSteeringVisitor); ((typeof(&BuildingSteeringVisitor_getPositionList)) java_virtual_method(c23_receiver, "getPositionList", "getPositionList()", (void*) &BuildingSteeringVisitor_getPositionList))(c23_receiver); })); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, cellPosition); });
        }
        if (!({ void* c23_receiver = (void*) (((typeof(&WaypointBehaviorBase_getSteeringVisitorList)) java_virtual_method(this, "getSteeringVisitorList", "getSteeringVisitorList()", (void*) &WaypointBehaviorBase_getSteeringVisitorList))((void*) this)); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, this->buildingSteeringVisitor); })) {
            ({ void* c23_receiver = (void*) (((typeof(&WaypointBehaviorBase_getSteeringVisitorList)) java_virtual_method(this, "getSteeringVisitorList", "getSteeringVisitorList()", (void*) &WaypointBehaviorBase_getSteeringVisitorList))((void*) this)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, this->buildingSteeringVisitor); });
        }
}


// throws Exception
static bool GDWaypointBehavior2_buildingChase(GDWaypointBehavior2* this, AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) {
        return WaypointLayerInterface_buildingChase(this->base.associatedAdvancedRTSGameLayer, allbinaryLayer, cellPosition);
}


GeographicMapCellPosition* GDWaypointBehavior2_getNextUnvisitedPathGeographicMapCellPosition(GDWaypointBehavior2* this) {
        return this->nextUnvisitedPathGeographicMapCellPositionP;
}


void GDWaypointBehavior2_setNextUnvisitedPathGeographicMapCellPosition(GDWaypointBehavior2* this, GeographicMapCellPosition* nextUnvisitedPathGeographicMapCellPosition) {
        ({ void* c23_receiver = (void*) (WaypointLayerInterface_getWaypointLogHelper(this->base.associatedAdvancedRTSGameLayer)); ((typeof(&WaypointLogHelper_setNextUnvisitedPathGeographicMapCellPosition)) java_virtual_method(c23_receiver, "setNextUnvisitedPathGeographicMapCellPosition", "setNextUnvisitedPathGeographicMapCellPosition(PathFindingLayerInterface|GeographicMapCellPosition|GeographicMapCellPosition|)", (void*) &WaypointLogHelper_setNextUnvisitedPathGeographicMapCellPosition))(c23_receiver, this->base.associatedAdvancedRTSGameLayer, this->nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition); });
        this->nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition;
}


    
    

void BuildingSteeringVisitor_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void BuildingSteeringVisitor_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("BuildingSteeringVisitor", "SteeringVisitor");
    java_register_method("BuildingSteeringVisitor", "<new>", (void*) BuildingSteeringVisitor_new);
    java_register_method("BuildingSteeringVisitor", "visit", (void*) BuildingSteeringVisitor_visit);
    java_register_method("BuildingSteeringVisitor", "visit(Any|)", (void*) BuildingSteeringVisitor_visit);
    java_register_method("BuildingSteeringVisitor", "visit@2", (void*) BuildingSteeringVisitor_visit);
    java_register_method("BuildingSteeringVisitor", "getPositionList", (void*) BuildingSteeringVisitor_getPositionList);
    java_register_method("BuildingSteeringVisitor", "getPositionList()", (void*) BuildingSteeringVisitor_getPositionList);
    java_register_method("BuildingSteeringVisitor", "getPositionList@1", (void*) BuildingSteeringVisitor_getPositionList);
}

static void BuildingSteeringVisitor_initFields(BuildingSteeringVisitor* this) {
        this->positionList = BasicArrayListD_new();
}

void BuildingSteeringVisitor_init(BuildingSteeringVisitor* this) {
    BuildingSteeringVisitor_register();
    BuildingSteeringVisitor_staticInit();
    this->outer_this = java_outer_take();
    SteeringVisitor_init(&this->base);
    BuildingSteeringVisitor_initFields(this);
}

BuildingSteeringVisitor* BuildingSteeringVisitor_new(void) {
    BuildingSteeringVisitor* this = java_object_alloc(sizeof(BuildingSteeringVisitor), "BuildingSteeringVisitor");
    BuildingSteeringVisitor_init(this);
    return this;
}
    

    void* BuildingSteeringVisitor_visit(BuildingSteeringVisitor* this, void* anyType) {
            JAVA_TRY_NAMED(c23_frame_N90142) {
                if (({ void* c23_receiver = (void*) (((typeof(&SteeringVisitor_getList)) java_virtual_method(this, "getList", "getList()", (void*) &SteeringVisitor_getList))((void*) this)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) > 0) {
                    AllBinaryLayer* allbinaryLayer = ((AllBinaryLayer*) ({ void* c23_receiver = (void*) (((typeof(&SteeringVisitor_getList)) java_virtual_method(this, "getList", "getList()", (void*) &SteeringVisitor_getList))((void*) this)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); }));
                    GeographicMapCellPosition* cellPosition = ((GeographicMapCellPosition*) ({ void* c23_receiver = (void*) (((typeof(&BuildingSteeringVisitor_getPositionList)) java_virtual_method(this, "getPositionList", "getPositionList()", (void*) &BuildingSteeringVisitor_getPositionList))(this)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); }));
                    bool clear = GDWaypointBehavior2_buildingChase(((GDWaypointBehavior2*) this->outer_this), allbinaryLayer, cellPosition);
                    if (clear) {
                        ({ void* c23_receiver = (void*) (((typeof(&SteeringVisitor_getList)) java_virtual_method(this, "getList", "getList()", (void*) &SteeringVisitor_getList))((void*) this)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
                        ({ void* c23_receiver = (void*) (this->positionList); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
                        return JAVA_BOX(NullUtil_getInstance()->NULL_OBJECT);
                    }
                    return JAVA_BOX(false);
                }
                return JAVA_BOX(NullUtil_getInstance()->NULL_OBJECT);
            } JAVA_CATCH(Exception, e) {
                CommonStrings* commonStrings = CommonStrings_getInstance();
                LogUtil* logUtil = LogUtil_getInstance();
                ({ void* c23_receiver = (void*) (logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, commonStrings->EXCEPTION, this, "visit", e); });
                return JAVA_BOX(NullUtil_getInstance()->NULL_OBJECT);
            } JAVA_END_TRY;
    }
    

    BasicArrayList* BuildingSteeringVisitor_getPositionList(BuildingSteeringVisitor* this) {
            return this->positionList;
    }

