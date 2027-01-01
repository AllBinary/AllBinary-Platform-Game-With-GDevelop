// Generated Code Do Not Modify
#include "org/allbinary/game/layer/waypoint/GDWaypointBehavior.h"
#include "org/allbinary/game/input/form/PrimaryWaypointHelper.h"
#include "org/allbinary/game/layer/PathFindingLayerInterface.h"
#include "org/allbinary/game/layer/RTSLayerEvent.h"
#include "org/allbinary/game/layer/SensorAction.h"
#include "org/allbinary/game/layer/SensorActionFactory.h"
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#include "org/allbinary/game/layer/unit/UnitWaypointStrings.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/layer/AllBinaryLayer.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/communication/log/ForcedLogUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/logic/util/event/AllBinaryEventObject.h"
#include "org/allbinary/logic/util/event/EventStrings.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
#include "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h"
#include "org/allbinary/time/TimeDelayHelper.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/util/BasicArrayListUtil.h"
#include "org/allbinary/util/ImmutableBasicArrayList.h"
#if __has_include("org/allbinary/game/layer/SensorActionFactory.h")
#include "org/allbinary/game/layer/SensorActionFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif
#if __has_include("org/allbinary/logic/util/event/EventStrings.h")
#include "org/allbinary/logic/util/event/EventStrings.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/PrimaryWaypointHelper.h")
#include "org/allbinary/game/input/form/PrimaryWaypointHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/game/input/form/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/input/form/CaptionAnimationHelperBase.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/CaptionAnimationHelperBase.h")
#include "org/allbinary/game/layer/waypoint/event/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/CaptionAnimationHelperBase.h")
#include "org/allbinary/graphics/color/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/layer/CaptionAnimationHelperBase.h")
#include "org/allbinary/layer/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/communication/log/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/string/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/string/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/util/event/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/util/event/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/logic/util/event/CaptionAnimationHelperBase.h")
#include "org/allbinary/logic/util/event/CaptionAnimationHelperBase.h"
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
#if __has_include("org/allbinary/util/CaptionAnimationHelperBase.h")
#include "org/allbinary/util/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/animation/caption/CaptionAnimationHelperBase.h")
#include "org/allbinary/animation/caption/CaptionAnimationHelperBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/time/TimeDelayHelper.h")
#include "org/allbinary/time/TimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/waypoint/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/input/form/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/input/form/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/special/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/special/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/unit/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/event/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/waypoint/event/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/graphics/color/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/graphics/color/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/layer/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/layer/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/logic/communication/log/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/logic/communication/log/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/logic/string/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/logic/string/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/logic/string/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/logic/string/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/logic/util/event/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/logic/util/event/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/logic/util/event/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/logic/util/event/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/time/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/time/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/util/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/util/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/util/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/util/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/util/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h")
#include "org/allbinary/game/layer/GeographicMapCellPositionAreaBase.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/SensorActionFactory.h")
#include "org/allbinary/game/layer/SensorActionFactory.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/input/form/WaypointLogHelper.h")
#include "org/allbinary/game/input/form/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/WaypointLogHelper.h")
#include "org/allbinary/graphics/color/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/layer/WaypointLogHelper.h")
#include "org/allbinary/layer/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/WaypointLogHelper.h")
#include "org/allbinary/logic/communication/log/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/WaypointLogHelper.h")
#include "org/allbinary/logic/string/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/logic/util/event/WaypointLogHelper.h")
#include "org/allbinary/logic/util/event/WaypointLogHelper.h"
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
#if __has_include("org/allbinary/util/WaypointLogHelper.h")
#include "org/allbinary/util/WaypointLogHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointLogHelper.h")
#include "org/allbinary/game/layer/waypoint/WaypointLogHelper.h"
#endif


BasicArrayList* GDWaypointBehavior_DEFAULT;
JAVA_REFS_OF(GDWaypointBehavior, &WaypointBehaviorBase_refs, JAVA_FIELD_OFFSET(GDWaypointBehavior, logUtil), JAVA_FIELD_OFFSET(GDWaypointBehavior, unitWaypointStrings), JAVA_FIELD_OFFSET(GDWaypointBehavior, longWeaponRange), JAVA_FIELD_OFFSET(GDWaypointBehavior, sensorAction), JAVA_FIELD_OFFSET(GDWaypointBehavior, completeTimeDelayHelper), JAVA_FIELD_OFFSET(GDWaypointBehavior, currentGeographicMapCellHistoryP), JAVA_FIELD_OFFSET(GDWaypointBehavior, lastPathGeographicMapCellPosition), JAVA_FIELD_OFFSET(GDWaypointBehavior, currentPathGeographicMapCellPosition), JAVA_FIELD_OFFSET(GDWaypointBehavior, FAKE_WAYPOINT_LAYER), JAVA_FIELD_OFFSET(GDWaypointBehavior, targetListP), JAVA_FIELD_OFFSET(GDWaypointBehavior, moving), JAVA_FIELD_OFFSET(GDWaypointBehavior, movingFromStopped), JAVA_FIELD_OFFSET(GDWaypointBehavior, waypointPathsListP), JAVA_FIELD_OFFSET(GDWaypointBehavior, possibleTargetList), JAVA_FIELD_OFFSET(GDWaypointBehavior, currentTargetDistance), JAVA_FIELD_OFFSET(GDWaypointBehavior, currentTargetLayerInterfaceP), JAVA_FIELD_OFFSET(GDWaypointBehavior, currentTargetGeographicMapCellPosition), JAVA_FIELD_OFFSET(GDWaypointBehavior, trackingWaypoint), JAVA_FIELD_OFFSET(GDWaypointBehavior, associatedAdvancedRTSGameLayer), JAVA_FIELD_OFFSET(GDWaypointBehavior, repeatedToLong), -1);







static void GDWaypointBehavior_addWaypointFromBuilding(GDWaypointBehavior* this, PathFindingLayerInterface* advancedRTSGameLayer);

































static void GDWaypointBehavior_staticInitBody(void) {
    WaypointBehaviorBase_staticInit();
    J_S(J_SET(GDWaypointBehavior_DEFAULT, J_X(ImmutableBasicArrayList_new("DefaultAndImmutable", 0))));
}

void GDWaypointBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.waypoint.GDWaypointBehavior", GDWaypointBehavior_staticInitBody);
}

void GDWaypointBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDWaypointBehavior", "WaypointBehaviorBase");
    java_register_class_name("GDWaypointBehavior", "org.allbinary.game.layer.waypoint.GDWaypointBehavior");
    java_register_interfaces("GDWaypointBehavior", " WaypointEventListenerInterface EventListenerInterface ");
    java_register_method("GDWaypointBehavior", "initRange", (void*) GDWaypointBehavior_initRange);
    java_register_method("GDWaypointBehavior", "initRange(int|)", (void*) GDWaypointBehavior_initRange);
    java_register_method("GDWaypointBehavior", "initRange@2", (void*) GDWaypointBehavior_initRange);
    java_register_method("GDWaypointBehavior", "onEvent", (void*) GDWaypointBehavior_onEvent);
    java_register_method("GDWaypointBehavior", "onEvent(AllBinaryEventObject|)", (void*) GDWaypointBehavior_onEvent);
    java_register_method("GDWaypointBehavior", "onEvent@2", (void*) GDWaypointBehavior_onEvent);
    java_register_method("GDWaypointBehavior", "onWaypointEvent", (void*) GDWaypointBehavior_onWaypointEvent);
    java_register_method("GDWaypointBehavior", "onWaypointEvent(RTSLayerEvent|)", (void*) GDWaypointBehavior_onWaypointEvent);
    java_register_method("GDWaypointBehavior", "onWaypointEvent@2", (void*) GDWaypointBehavior_onWaypointEvent);
    java_register_method("GDWaypointBehavior", "addWaypointFromUser", (void*) GDWaypointBehavior_addWaypointFromUser);
    java_register_method("GDWaypointBehavior", "addWaypointFromUser(PathFindingLayerInterface|)", (void*) GDWaypointBehavior_addWaypointFromUser);
    java_register_method("GDWaypointBehavior", "addWaypointFromUser@2", (void*) GDWaypointBehavior_addWaypointFromUser);
    java_register_method("GDWaypointBehavior", "addWaypointFromBuilding", (void*) GDWaypointBehavior_addWaypointFromBuilding);
    java_register_method("GDWaypointBehavior", "addWaypointFromBuilding(PathFindingLayerInterface|)", (void*) GDWaypointBehavior_addWaypointFromBuilding);
    java_register_method("GDWaypointBehavior", "addWaypointFromBuilding@2", (void*) GDWaypointBehavior_addWaypointFromBuilding);
    java_register_method("GDWaypointBehavior", "isWaypointListEmptyOrOnlyTargets", (void*) GDWaypointBehavior_isWaypointListEmptyOrOnlyTargets);
    java_register_method("GDWaypointBehavior", "isWaypointListEmptyOrOnlyTargets()", (void*) GDWaypointBehavior_isWaypointListEmptyOrOnlyTargets);
    java_register_method("GDWaypointBehavior", "isWaypointListEmptyOrOnlyTargets@1", (void*) GDWaypointBehavior_isWaypointListEmptyOrOnlyTargets);
    java_register_method("GDWaypointBehavior", "insertWaypoint", (void*) GDWaypointBehavior_insertWaypoint);
    java_register_method("GDWaypointBehavior", "insertWaypoint(int|CollidableDestroyableDamageableLayer|)", (void*) GDWaypointBehavior_insertWaypoint);
    java_register_method("GDWaypointBehavior", "insertWaypoint@3", (void*) GDWaypointBehavior_insertWaypoint);
    java_register_method("GDWaypointBehavior", "move", (void*) GDWaypointBehavior_move);
    java_register_method("GDWaypointBehavior", "move()", (void*) GDWaypointBehavior_move);
    java_register_method("GDWaypointBehavior", "move@1", (void*) GDWaypointBehavior_move);
    java_register_method("GDWaypointBehavior", "setRandomGeographicMapCellHistory", (void*) GDWaypointBehavior_setRandomGeographicMapCellHistory);
    java_register_method("GDWaypointBehavior", "setRandomGeographicMapCellHistory(BasicArrayList|)", (void*) GDWaypointBehavior_setRandomGeographicMapCellHistory);
    java_register_method("GDWaypointBehavior", "setRandomGeographicMapCellHistory@2", (void*) GDWaypointBehavior_setRandomGeographicMapCellHistory);
    java_register_method("GDWaypointBehavior", "setGeographicMapCellHistoryPath", (void*) GDWaypointBehavior_setGeographicMapCellHistoryPath);
    java_register_method("GDWaypointBehavior", "setGeographicMapCellHistoryPath(BasicArrayList|)", (void*) GDWaypointBehavior_setGeographicMapCellHistoryPath);
    java_register_method("GDWaypointBehavior", "setGeographicMapCellHistoryPath@2", (void*) GDWaypointBehavior_setGeographicMapCellHistoryPath);
    java_register_method("GDWaypointBehavior", "canInsertWaypoint", (void*) GDWaypointBehavior_canInsertWaypoint);
    java_register_method("GDWaypointBehavior", "canInsertWaypoint(int|CollidableDestroyableDamageableLayer|)", (void*) GDWaypointBehavior_canInsertWaypoint);
    java_register_method("GDWaypointBehavior", "canInsertWaypoint@3", (void*) GDWaypointBehavior_canInsertWaypoint);
    java_register_method("GDWaypointBehavior", "addBuildingChase", (void*) GDWaypointBehavior_addBuildingChase);
    java_register_method("GDWaypointBehavior", "addBuildingChase(AllBinaryLayer|GeographicMapCellPosition|)", (void*) GDWaypointBehavior_addBuildingChase);
    java_register_method("GDWaypointBehavior", "addBuildingChase@3", (void*) GDWaypointBehavior_addBuildingChase);
    java_register_method("GDWaypointBehavior", "moveAwayFromBuilding", (void*) GDWaypointBehavior_moveAwayFromBuilding);
    java_register_method("GDWaypointBehavior", "moveAwayFromBuilding(PathFindingLayerInterface|)", (void*) GDWaypointBehavior_moveAwayFromBuilding);
    java_register_method("GDWaypointBehavior", "moveAwayFromBuilding@2", (void*) GDWaypointBehavior_moveAwayFromBuilding);
    java_register_method("GDWaypointBehavior", "needToMove", (void*) GDWaypointBehavior_needToMove);
    java_register_method("GDWaypointBehavior", "needToMove()", (void*) GDWaypointBehavior_needToMove);
    java_register_method("GDWaypointBehavior", "needToMove@1", (void*) GDWaypointBehavior_needToMove);
    java_register_method("GDWaypointBehavior", "getMovementLogicAsString", (void*) GDWaypointBehavior_getMovementLogicAsString);
    java_register_method("GDWaypointBehavior", "getMovementLogicAsString()", (void*) GDWaypointBehavior_getMovementLogicAsString);
    java_register_method("GDWaypointBehavior", "getMovementLogicAsString@1", (void*) GDWaypointBehavior_getMovementLogicAsString);
    java_register_method("GDWaypointBehavior", "isMovingFromStopped", (void*) GDWaypointBehavior_isMovingFromStopped);
    java_register_method("GDWaypointBehavior", "isMovingFromStopped()", (void*) GDWaypointBehavior_isMovingFromStopped);
    java_register_method("GDWaypointBehavior", "isMovingFromStopped@1", (void*) GDWaypointBehavior_isMovingFromStopped);
    java_register_method("GDWaypointBehavior", "setMovingFromStopped", (void*) GDWaypointBehavior_setMovingFromStopped);
    java_register_method("GDWaypointBehavior", "setMovingFromStopped(boolean|)", (void*) GDWaypointBehavior_setMovingFromStopped);
    java_register_method("GDWaypointBehavior", "setMovingFromStopped@2", (void*) GDWaypointBehavior_setMovingFromStopped);
    java_register_method("GDWaypointBehavior", "setWaypointPathsList", (void*) GDWaypointBehavior_setWaypointPathsList);
    java_register_method("GDWaypointBehavior", "setWaypointPathsList(BasicArrayList|)", (void*) GDWaypointBehavior_setWaypointPathsList);
    java_register_method("GDWaypointBehavior", "setWaypointPathsList@2", (void*) GDWaypointBehavior_setWaypointPathsList);
    java_register_method("GDWaypointBehavior", "getWaypointPathsList", (void*) GDWaypointBehavior_getWaypointPathsList);
    java_register_method("GDWaypointBehavior", "getWaypointPathsList()", (void*) GDWaypointBehavior_getWaypointPathsList);
    java_register_method("GDWaypointBehavior", "getWaypointPathsList@1", (void*) GDWaypointBehavior_getWaypointPathsList);
    java_register_method("GDWaypointBehavior", "isMoving", (void*) GDWaypointBehavior_isMoving);
    java_register_method("GDWaypointBehavior", "isMoving()", (void*) GDWaypointBehavior_isMoving);
    java_register_method("GDWaypointBehavior", "isMoving@1", (void*) GDWaypointBehavior_isMoving);
    java_register_method("GDWaypointBehavior", "setMoving", (void*) GDWaypointBehavior_setMoving);
    java_register_method("GDWaypointBehavior", "setMoving(boolean|)", (void*) GDWaypointBehavior_setMoving);
    java_register_method("GDWaypointBehavior", "setMoving@2", (void*) GDWaypointBehavior_setMoving);
    java_register_method("GDWaypointBehavior", "isTrackingWaypoint", (void*) GDWaypointBehavior_isTrackingWaypoint);
    java_register_method("GDWaypointBehavior", "isTrackingWaypoint()", (void*) GDWaypointBehavior_isTrackingWaypoint);
    java_register_method("GDWaypointBehavior", "isTrackingWaypoint@1", (void*) GDWaypointBehavior_isTrackingWaypoint);
    java_register_method("GDWaypointBehavior", "getPossibleTargetList", (void*) GDWaypointBehavior_getPossibleTargetList);
    java_register_method("GDWaypointBehavior", "getPossibleTargetList()", (void*) GDWaypointBehavior_getPossibleTargetList);
    java_register_method("GDWaypointBehavior", "getPossibleTargetList@1", (void*) GDWaypointBehavior_getPossibleTargetList);
    java_register_method("GDWaypointBehavior", "setLastPathGeographicMapCellPosition", (void*) GDWaypointBehavior_setLastPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "setLastPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) GDWaypointBehavior_setLastPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "setLastPathGeographicMapCellPosition@2", (void*) GDWaypointBehavior_setLastPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "getLastPathGeographicMapCellPosition", (void*) GDWaypointBehavior_getLastPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "getLastPathGeographicMapCellPosition()", (void*) GDWaypointBehavior_getLastPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "getLastPathGeographicMapCellPosition@1", (void*) GDWaypointBehavior_getLastPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "setCurrentPathGeographicMapCellPosition", (void*) GDWaypointBehavior_setCurrentPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition|)", (void*) GDWaypointBehavior_setCurrentPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "setCurrentPathGeographicMapCellPosition@2", (void*) GDWaypointBehavior_setCurrentPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "getCurrentPathGeographicMapCellPosition", (void*) GDWaypointBehavior_getCurrentPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "getCurrentPathGeographicMapCellPosition()", (void*) GDWaypointBehavior_getCurrentPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "getCurrentPathGeographicMapCellPosition@1", (void*) GDWaypointBehavior_getCurrentPathGeographicMapCellPosition);
    java_register_method("GDWaypointBehavior", "setSensorAction", (void*) GDWaypointBehavior_setSensorAction);
    java_register_method("GDWaypointBehavior", "setSensorAction(SensorAction|)", (void*) GDWaypointBehavior_setSensorAction);
    java_register_method("GDWaypointBehavior", "setSensorAction@2", (void*) GDWaypointBehavior_setSensorAction);
    java_register_method("GDWaypointBehavior", "getSensorAction", (void*) GDWaypointBehavior_getSensorAction);
    java_register_method("GDWaypointBehavior", "getSensorAction()", (void*) GDWaypointBehavior_getSensorAction);
    java_register_method("GDWaypointBehavior", "getSensorAction@1", (void*) GDWaypointBehavior_getSensorAction);
    java_register_method("GDWaypointBehavior", "getTargetList", (void*) GDWaypointBehavior_getTargetList);
    java_register_method("GDWaypointBehavior", "getTargetList()", (void*) GDWaypointBehavior_getTargetList);
    java_register_method("GDWaypointBehavior", "getTargetList@1", (void*) GDWaypointBehavior_getTargetList);
    java_register_method("GDWaypointBehavior", "setCurrentTargetLayerInterface", (void*) GDWaypointBehavior_setCurrentTargetLayerInterface);
    java_register_method("GDWaypointBehavior", "setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer|)", (void*) GDWaypointBehavior_setCurrentTargetLayerInterface);
    java_register_method("GDWaypointBehavior", "setCurrentTargetLayerInterface@2", (void*) GDWaypointBehavior_setCurrentTargetLayerInterface);
    java_register_method("GDWaypointBehavior", "getCurrentTargetLayerInterface", (void*) GDWaypointBehavior_getCurrentTargetLayerInterface);
    java_register_method("GDWaypointBehavior", "getCurrentTargetLayerInterface()", (void*) GDWaypointBehavior_getCurrentTargetLayerInterface);
    java_register_method("GDWaypointBehavior", "getCurrentTargetLayerInterface@1", (void*) GDWaypointBehavior_getCurrentTargetLayerInterface);
    java_register_method("GDWaypointBehavior", "setCurrentTargetDistance", (void*) GDWaypointBehavior_setCurrentTargetDistance);
    java_register_method("GDWaypointBehavior", "setCurrentTargetDistance(int|)", (void*) GDWaypointBehavior_setCurrentTargetDistance);
    java_register_method("GDWaypointBehavior", "setCurrentTargetDistance@2", (void*) GDWaypointBehavior_setCurrentTargetDistance);
    java_register_method("GDWaypointBehavior", "getCurrentTargetDistance", (void*) GDWaypointBehavior_getCurrentTargetDistance);
    java_register_method("GDWaypointBehavior", "getCurrentTargetDistance()", (void*) GDWaypointBehavior_getCurrentTargetDistance);
    java_register_method("GDWaypointBehavior", "getCurrentTargetDistance@1", (void*) GDWaypointBehavior_getCurrentTargetDistance);
    java_register_method("GDWaypointBehavior", "getCompleteTimeDelayHelper", (void*) GDWaypointBehavior_getCompleteTimeDelayHelper);
    java_register_method("GDWaypointBehavior", "getCompleteTimeDelayHelper()", (void*) GDWaypointBehavior_getCompleteTimeDelayHelper);
    java_register_method("GDWaypointBehavior", "getCompleteTimeDelayHelper@1", (void*) GDWaypointBehavior_getCompleteTimeDelayHelper);
    java_register_method("GDWaypointBehavior", "getCurrentGeographicMapCellHistory", (void*) GDWaypointBehavior_getCurrentGeographicMapCellHistory);
    java_register_method("GDWaypointBehavior", "getCurrentGeographicMapCellHistory()", (void*) GDWaypointBehavior_getCurrentGeographicMapCellHistory);
    java_register_method("GDWaypointBehavior", "getCurrentGeographicMapCellHistory@1", (void*) GDWaypointBehavior_getCurrentGeographicMapCellHistory);
    java_register_method("GDWaypointBehavior", "setTrackingWaypoint", (void*) GDWaypointBehavior_setTrackingWaypoint);
    java_register_method("GDWaypointBehavior", "setTrackingWaypoint(boolean|)", (void*) GDWaypointBehavior_setTrackingWaypoint);
    java_register_method("GDWaypointBehavior", "setTrackingWaypoint@2", (void*) GDWaypointBehavior_setTrackingWaypoint);
    registered = true;
}

static void GDWaypointBehavior_initFields(GDWaypointBehavior* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->unitWaypointStrings, J_X(UnitWaypointStrings_getInstance())));
    J_S(J_SET(this->longWeaponRange, 0));
    J_S(J_SET(this->sensorAction, J_L(J_X(SensorActionFactory_getInstance())->ATTACK)));
    
    
    J_S(J_SET(this->lastPathGeographicMapCellPosition, J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
    J_S(J_SET(this->currentPathGeographicMapCellPosition, J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
    
    
    J_S(J_SET(this->moving, false));
    J_S(J_SET(this->movingFromStopped, false));
    J_S(J_SET(this->waypointPathsListP, J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); }))));
    
    J_S(J_SET(this->currentTargetDistance, J_X((Integer_staticInit(), Integer_MAX_VALUE))));
    J_S(J_SET(this->currentTargetLayerInterfaceP, J_X(CollidableDestroyableDamageableLayer_getNullInstance())));
    J_S(J_SET(this->currentTargetGeographicMapCellPosition, J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
    
    
    J_S(J_SET(this->repeatedToLong, J_X(TimeDelayHelper_new(22000))));
}


void GDWaypointBehavior_init(GDWaypointBehavior* this, PathFindingLayerInterface* associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) {
    GDWaypointBehavior_register();
    GDWaypointBehavior_staticInit();
    WaypointBehaviorBase_init(&this->base);
    GDWaypointBehavior_initFields(this);
        J_S(J_SET(this->associatedAdvancedRTSGameLayer, associatedAdvancedRTSGameLayer));
        J_S(J_SET(this->completeTimeDelayHelper, J_X(TimeDelayHelper_new(30000))));
        J_S(J_SET(this->targetListP, J_X(BasicArrayListD_new())));
        J_S(J_SET(this->possibleTargetList, J_X(BasicArrayListD_new())));
        J_S(((typeof(&GDWaypointBehavior_setWaypointPathsList)) java_virtual_method(this, "setWaypointPathsList", "setWaypointPathsList(BasicArrayList|)", (void*) &GDWaypointBehavior_setWaypointPathsList))(this, J_LS(GDWaypointBehavior_staticInit(), GDWaypointBehavior_DEFAULT)));
        J_S(J_SET(this->currentGeographicMapCellHistoryP, J_X(GeographicMapCellHistory_new())));
        J_S(J_SET(this->FAKE_WAYPOINT_LAYER, fakeWaypoint));
}

GDWaypointBehavior* GDWaypointBehavior_new(PathFindingLayerInterface* associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) {
    GDWaypointBehavior* this = JAVA_NEW(GDWaypointBehavior);
    GDWaypointBehavior_init(this, associatedAdvancedRTSGameLayer, fakeWaypoint);
    return this;
}


void GDWaypointBehavior_initRange(GDWaypointBehavior* this, int32_t weaponRange) {
        J_S(J_SET(this->longWeaponRange, weaponRange / 2));
}


void GDWaypointBehavior_onEvent(GDWaypointBehavior* this, AllBinaryEventObject* eventObject) {
        J_S(ForcedLogUtil_log(J_L(J_X(EventStrings_getInstance())->PERFORMANCE_MESSAGE), this));
}


// throws Exception
void GDWaypointBehavior_onWaypointEvent(GDWaypointBehavior* this, RTSLayerEvent* event) {
        J_VAR(PathFindingLayerInterface*, advancedRTSGameLayer, J_X(((PathFindingLayerInterface*) J_X(({ void* c23_receiver = (void*) (event); ((typeof(&RTSLayerEvent_getRtsLayer)) java_virtual_method(c23_receiver, "getRtsLayer", "getRtsLayer()", (void*) &RTSLayerEvent_getRtsLayer))(c23_receiver); })))));
        J_S(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ((typeof(&WaypointLogHelper_onWaypointEvent)) java_virtual_method(c23_receiver, "onWaypointEvent", "onWaypointEvent(PathFindingLayerInterface|PathFindingLayerInterface|)", (void*) &WaypointLogHelper_onWaypointEvent))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer), advancedRTSGameLayer); }));
        if (J_X(WaypointLayerInterface_isSelected(J_F(this->associatedAdvancedRTSGameLayer)))) {
            J_S(((typeof(&GDWaypointBehavior_addWaypointFromUser)) java_virtual_method(this, "addWaypointFromUser", "addWaypointFromUser(PathFindingLayerInterface|)", (void*) &GDWaypointBehavior_addWaypointFromUser))(this, advancedRTSGameLayer));
        } else if (J_X(WaypointLayerInterface_shouldAddWaypointFromBuilding(advancedRTSGameLayer))) {
            J_S(GDWaypointBehavior_addWaypointFromBuilding(this, advancedRTSGameLayer));
        }
}


// throws Exception
void GDWaypointBehavior_addWaypointFromUser(GDWaypointBehavior* this, PathFindingLayerInterface* advancedRTSGameLayer) {
}


// throws Exception
static void GDWaypointBehavior_addWaypointFromBuilding(GDWaypointBehavior* this, PathFindingLayerInterface* advancedRTSGameLayer) {
        if (J_X(J_X(advancedRTSGameLayer == J_X(({ void* c23_receiver = (void*) (J_X(PrimaryWaypointHelper_getInstance())); ((typeof(&PrimaryWaypointHelper_getWaypointLayer)) java_virtual_method(c23_receiver, "getWaypointLayer", "getWaypointLayer()", (void*) &PrimaryWaypointHelper_getWaypointLayer))(c23_receiver); }))) || J_X(({ auto jo1 = J_X(J_X(PathFindingLayerInterface_getParentLayer(advancedRTSGameLayer))); (bool) (jo1 == J_X(PathFindingLayerInterface_getParentLayer(J_F(this->associatedAdvancedRTSGameLayer)))); })))) {
            if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->targetListP)); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, advancedRTSGameLayer); })))) {
                J_S(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ((typeof(&WaypointLogHelper_addWaypointFromBuilding)) java_virtual_method(c23_receiver, "addWaypointFromBuilding", "addWaypointFromBuilding(PathFindingLayerInterface|PathFindingLayerInterface|)", (void*) &WaypointLogHelper_addWaypointFromBuilding))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer), advancedRTSGameLayer); }));
                if (J_X(DestroyableInterface_isDestroyed(advancedRTSGameLayer))) {
                    java_throw(J_X(java_exception_new("Exception", J_X(java_concat("Trying to add a dead: ", java_string_of(advancedRTSGameLayer))))));
                }
                J_S(({ void* c23_receiver = (void*) (J_F(this->targetListP)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, advancedRTSGameLayer); }));
                J_S(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ((typeof(&WaypointLogHelper_addWaypointFromBuildingList)) java_virtual_method(c23_receiver, "addWaypointFromBuildingList", "addWaypointFromBuildingList(PathFindingLayerInterface|PathFindingLayerInterface|BasicArrayList|)", (void*) &WaypointLogHelper_addWaypointFromBuildingList))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer), advancedRTSGameLayer, J_F(this->targetListP)); }));
            }
        }
}


bool GDWaypointBehavior_isWaypointListEmptyOrOnlyTargets(GDWaypointBehavior* this) {
        return false;
}


// throws Exception
bool GDWaypointBehavior_insertWaypoint(GDWaypointBehavior* this, int32_t index, CollidableDestroyableDamageableLayer* rtsLayer) {
        if (J_X(((typeof(&GDWaypointBehavior_canInsertWaypoint)) java_virtual_method(this, "canInsertWaypoint", "canInsertWaypoint(int|CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_canInsertWaypoint))(this, index, rtsLayer))) {
            J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&WaypointLogHelper_insertWaypoint)) java_virtual_method(c23_receiver, "insertWaypoint", "insertWaypoint(PathFindingLayerInterface|int|CollidableDestroyableDamageableLayer|String|)", (void*) &WaypointLogHelper_insertWaypoint))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer), index, rtsLayer, J_X(((typeof(&WaypointBehaviorBase_getName)) java_virtual_method(this, "getName", "getName()", (void*) &WaypointBehaviorBase_getName))((void*) this))); }); }));
            if (J_X(({ void* c23_receiver = (void*) (rtsLayer); ((typeof(&CollidableDestroyableDamageableLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &CollidableDestroyableDamageableLayer_isDestroyed))(c23_receiver); }))) {
                java_throw(J_X(java_exception_new("Exception", J_X(java_concat("Trying to add a dead: ", java_string_of(rtsLayer))))));
            }
            J_S(({ void* c23_receiver = (void*) (J_F(this->targetListP)); ((typeof(&BasicArrayList_addAt)) java_virtual_method(c23_receiver, "addAt", "addAt(int|Any|)", (void*) &BasicArrayList_addAt))(c23_receiver, index, rtsLayer); }));
            J_S(({ auto jo2 = J_X(J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&WaypointLogHelper_insertWaypointList)) java_virtual_method(c23_receiver, "insertWaypointList", "insertWaypointList(PathFindingLayerInterface|int|CollidableDestroyableDamageableLayer|String|BasicArrayList|)", (void*) &WaypointLogHelper_insertWaypointList))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer), index, rtsLayer, J_X(((typeof(&WaypointBehaviorBase_getName)) java_virtual_method(this, "getName", "getName()", (void*) &WaypointBehaviorBase_getName))((void*) this)), J_F(this->targetListP)); }); }));
            return true;
        }
        return false;
}


void GDWaypointBehavior_move(GDWaypointBehavior* this) {
        if (J_X(((typeof(&GDWaypointBehavior_isMoving)) java_virtual_method(this, "isMoving", "isMoving()", (void*) &GDWaypointBehavior_isMoving))(this))) {
            J_S(((typeof(&GDWaypointBehavior_setMovingFromStopped)) java_virtual_method(this, "setMovingFromStopped", "setMovingFromStopped(boolean|)", (void*) &GDWaypointBehavior_setMovingFromStopped))(this, false));
        } else {
            J_S(((typeof(&GDWaypointBehavior_setMovingFromStopped)) java_virtual_method(this, "setMovingFromStopped", "setMovingFromStopped(boolean|)", (void*) &GDWaypointBehavior_setMovingFromStopped))(this, true));
        }
        J_S(((typeof(&GDWaypointBehavior_setMoving)) java_virtual_method(this, "setMoving", "setMoving(boolean|)", (void*) &GDWaypointBehavior_setMoving))(this, false));
}


// throws Exception
void GDWaypointBehavior_setRandomGeographicMapCellHistory(GDWaypointBehavior* this, BasicArrayList* pathsList) {
        if (J_X(pathsList == J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })))) {
            J_S(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ((typeof(&WaypointLogHelper_setRandomGeographicMapCellHistory)) java_virtual_method(c23_receiver, "setRandomGeographicMapCellHistory", "setRandomGeographicMapCellHistory(PathFindingLayerInterface|)", (void*) &WaypointLogHelper_setRandomGeographicMapCellHistory))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer)); }));
            return;
        }
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (pathsList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        J_S(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ((typeof(&WaypointLogHelper_setRandomGeographicMapCellHistoryList)) java_virtual_method(c23_receiver, "setRandomGeographicMapCellHistoryList", "setRandomGeographicMapCellHistoryList(PathFindingLayerInterface|BasicArrayList|)", (void*) &WaypointLogHelper_setRandomGeographicMapCellHistoryList))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer), pathsList); }));
        if (size > 0) {
            J_VAR(BasicArrayList*, geographicMapCellPositionBasicArrayList, J_X(((BasicArrayList*) J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getRandom)) java_virtual_method(c23_receiver, "getRandom", "getRandom(BasicArrayList|)", (void*) &BasicArrayListUtil_getRandom))(c23_receiver, pathsList); })))));
            J_S(((typeof(&GDWaypointBehavior_setGeographicMapCellHistoryPath)) java_virtual_method(this, "setGeographicMapCellHistoryPath", "setGeographicMapCellHistoryPath(BasicArrayList|)", (void*) &GDWaypointBehavior_setGeographicMapCellHistoryPath))(this, geographicMapCellPositionBasicArrayList));
        }
}


// throws Exception
void GDWaypointBehavior_setGeographicMapCellHistoryPath(GDWaypointBehavior* this, BasicArrayList* geographicMapCellPositionBasicArrayList) {
        J_S(J_SET(this->lastPathGeographicMapCellPosition, J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
        if (J_X(WaypointLayerInterface_isShowMoreCaptionStates(J_F(this->associatedAdvancedRTSGameLayer)))) {
            J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getCaptionAnimationHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&CaptionAnimationHelperBase_update)) java_virtual_method(c23_receiver, "update", "update(String|BasicColor|)", (void*) &CaptionAnimationHelperBase_update))(c23_receiver, J_L(J_F(this->unitWaypointStrings)->PATHING), J_L(J_X(BasicColorFactory_getInstance())->GREEN)); }); }));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->currentGeographicMapCellHistoryP)); ((typeof(&GeographicMapCellHistory_initMethod)) java_virtual_method(c23_receiver, "init", "init()", (void*) &GeographicMapCellHistory_initMethod))(c23_receiver); }));
        J_S(WaypointLayerInterface_initMethod(J_F(this->associatedAdvancedRTSGameLayer), J_F(this->currentGeographicMapCellHistoryP), geographicMapCellPositionBasicArrayList));
        J_S(((typeof(&GDWaypointBehavior_setTrackingWaypoint)) java_virtual_method(this, "setTrackingWaypoint", "setTrackingWaypoint(boolean|)", (void*) &GDWaypointBehavior_setTrackingWaypoint))(this, true));
        J_S(({ void* c23_receiver = (void*) (J_X(((typeof(&GDWaypointBehavior_getCompleteTimeDelayHelper)) java_virtual_method(this, "getCompleteTimeDelayHelper", "getCompleteTimeDelayHelper()", (void*) &GDWaypointBehavior_getCompleteTimeDelayHelper))(this))); ((typeof(&TimeDelayHelper_setStartTimeTNT)) java_virtual_method(c23_receiver, "setStartTimeTNT", "setStartTimeTNT()", (void*) &TimeDelayHelper_setStartTimeTNT))(c23_receiver); }));
}


bool GDWaypointBehavior_canInsertWaypoint(GDWaypointBehavior* this, int32_t index, CollidableDestroyableDamageableLayer* rtsLayer) {
        if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->targetListP)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) > 4)) {
        } else if (J_X(({ void* c23_receiver = (void*) (J_F(this->targetListP)); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, rtsLayer); }))) {
        } else {
            return true;
        }
        return false;
}


// throws Exception
void GDWaypointBehavior_addBuildingChase(GDWaypointBehavior* this, AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) {
}


// throws Exception
void GDWaypointBehavior_moveAwayFromBuilding(GDWaypointBehavior* this, PathFindingLayerInterface* buildingLayer) {
        J_VAR(GeographicMapCellPosition*, geographicMapCellPosition, J_X(WaypointLayerInterface_getCurrentGeographicMapCellPosition(J_F(this->associatedAdvancedRTSGameLayer))));
        if (J_X(geographicMapCellPosition == J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return;
        }
        J_VAR(BasicArrayList*, list, J_X(({ void* c23_receiver = (void*) (J_X(PathFindingLayerInterface_getGeographicMapCellPositionArea(buildingLayer))); ((typeof(&GeographicMapCellPositionAreaBase_getOccupyingGeographicMapCellPositionList)) java_virtual_method(c23_receiver, "getOccupyingGeographicMapCellPositionList", "getOccupyingGeographicMapCellPositionList()", (void*) &GeographicMapCellPositionAreaBase_getOccupyingGeographicMapCellPositionList))(c23_receiver); })));
        if (J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, geographicMapCellPosition); }))) {
            if (J_X(((typeof(&GDWaypointBehavior_insertWaypoint)) java_virtual_method(this, "insertWaypoint", "insertWaypoint(int|CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_insertWaypoint))(this, 0, J_F(this->FAKE_WAYPOINT_LAYER)))) {
                J_S(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ((typeof(&WaypointLogHelper_moveAwayFromBuilding)) java_virtual_method(c23_receiver, "moveAwayFromBuilding", "moveAwayFromBuilding(PathFindingLayerInterface|)", (void*) &WaypointLogHelper_moveAwayFromBuilding))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer)); }));
                J_S(((typeof(&GDWaypointBehavior_setCurrentTargetLayerInterface)) java_virtual_method(this, "setCurrentTargetLayerInterface", "setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer|)", (void*) &GDWaypointBehavior_setCurrentTargetLayerInterface))(this, J_X(((CollidableDestroyableDamageableLayer*) J_F(this->FAKE_WAYPOINT_LAYER)))));
                J_VAR(BasicArrayList*, pathsList, J_X(WaypointLayerInterface_getMoveOutOfBuildAreaPath(buildingLayer, geographicMapCellPosition)));
                J_S(WaypointLayerInterface_setClosestGeographicMapCellHistory(J_F(this->associatedAdvancedRTSGameLayer), pathsList));
            }
        }
}


bool GDWaypointBehavior_needToMove(GDWaypointBehavior* this) {
        J_S(({ void* c23_receiver = (void*) (J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ((typeof(&WaypointLogHelper_needToMove)) java_virtual_method(c23_receiver, "needToMove", "needToMove(PathFindingLayerInterface|WaypointBehaviorBase|)", (void*) &WaypointLogHelper_needToMove))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer), this); }));
        if (J_X(J_X(J_X(((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))(this)) || J_X(J_F(this->sensorAction) == J_L(J_X(SensorActionFactory_getInstance())->EVADE))) || (J_X(J_X(({ auto jo1 = J_X(J_F(this->currentTargetLayerInterfaceP)); (bool) (jo1 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); })) && J_X(({ auto jo2 = J_X(J_X(((typeof(&GDWaypointBehavior_getCurrentTargetDistance)) java_virtual_method(this, "getCurrentTargetDistance", "getCurrentTargetDistance()", (void*) &GDWaypointBehavior_getCurrentTargetDistance))(this))); (bool) (jo2 >= J_X(({ auto jo3 = J_X(J_F(this->longWeaponRange)); jo3 + J_X(({ void* c23_receiver = (void*) (J_F(this->currentTargetLayerInterfaceP)); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })); }))); })))))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->repeatedToLong)); ((typeof(&TimeDelayHelper_setStartTimeTNT)) java_virtual_method(c23_receiver, "setStartTimeTNT", "setStartTimeTNT()", (void*) &TimeDelayHelper_setStartTimeTNT))(c23_receiver); }));
            return true;
        }
        if (J_X(({ void* c23_receiver = (void*) (J_F(this->repeatedToLong)); ((typeof(&TimeDelayHelper_isTimeTNT)) java_virtual_method(c23_receiver, "isTimeTNT", "isTimeTNT()", (void*) &TimeDelayHelper_isTimeTNT))(c23_receiver); }))) {
            J_VAR(const char*, message, J_X(java_concat("Repeating too long: ", J_X(((typeof(&GDWaypointBehavior_getMovementLogicAsString)) java_virtual_method(this, "getMovementLogicAsString", "getMovementLogicAsString()", (void*) &GDWaypointBehavior_getMovementLogicAsString))(this)))));
            J_S(ForcedLogUtil_log(message, J_F(this->associatedAdvancedRTSGameLayer)));
        }
        return false;
}


const char* GDWaypointBehavior_getMovementLogicAsString(GDWaypointBehavior* this) {
        J_VAR(StringMaker*, stringBuffer, J_X(StringMaker_new()));
        J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, "isTrackingWaypoint: "); }));
        J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_appendboolean)) java_virtual_method(c23_receiver, "appendboolean", "appendboolean(boolean|)", (void*) &StringMaker_appendboolean))(c23_receiver, J_X(((bool) (((typeof(&GDWaypointBehavior_isTrackingWaypoint)) java_virtual_method(this, "isTrackingWaypoint", "isTrackingWaypoint()", (void*) &GDWaypointBehavior_isTrackingWaypoint))(this))))); }));
        J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " sensorAction: "); }));
        J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_F(this->sensorAction)->name)); }));
        J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " getCurrentTargetLayerInterface: "); }));
        J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_X(StringUtil_getInstance())); ((typeof(&StringUtil_toString)) java_virtual_method(c23_receiver, "toString", "toString(Any|)", (void*) &StringUtil_toString))(c23_receiver, J_F(this->currentTargetLayerInterfaceP)); }))); }));
        if (J_X(({ auto jo1 = J_X(J_F(this->currentTargetLayerInterfaceP)); (bool) (jo1 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); }))) {
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " Target Range: "); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_X(((typeof(&GDWaypointBehavior_getCurrentTargetDistance)) java_virtual_method(this, "getCurrentTargetDistance", "getCurrentTargetDistance()", (void*) &GDWaypointBehavior_getCurrentTargetDistance))(this))); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " >= "); }));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_X(({ auto jo2 = J_X(J_F(this->longWeaponRange)); jo2 + J_X(({ void* c23_receiver = (void*) (J_F(this->currentTargetLayerInterfaceP)); ((typeof(&AllBinaryLayer_getHalfHeight)) java_virtual_method(c23_receiver, "getHalfHeight", "getHalfHeight()", (void*) &AllBinaryLayer_getHalfHeight))(c23_receiver); })); }))); }));
        }
        return J_X(J_X(java_to_string(stringBuffer)));
}


bool GDWaypointBehavior_isMovingFromStopped(GDWaypointBehavior* this) {
        return J_X(J_F(this->movingFromStopped));
}


void GDWaypointBehavior_setMovingFromStopped(GDWaypointBehavior* this, bool movingFromStopped) {
        J_S(J_SET(this->movingFromStopped, movingFromStopped));
}


void GDWaypointBehavior_setWaypointPathsList(GDWaypointBehavior* this, BasicArrayList* waypointPathsList) {
        J_S(J_SET(this->waypointPathsListP, waypointPathsList));
}


BasicArrayList* GDWaypointBehavior_getWaypointPathsList(GDWaypointBehavior* this) {
        return J_X(J_F(this->waypointPathsListP));
}


bool GDWaypointBehavior_isMoving(GDWaypointBehavior* this) {
        return J_X(J_F(this->moving));
}


void GDWaypointBehavior_setMoving(GDWaypointBehavior* this, bool moving) {
        J_S(J_SET(this->moving, moving));
}


bool GDWaypointBehavior_isTrackingWaypoint(GDWaypointBehavior* this) {
        return J_X(J_F(this->trackingWaypoint));
}


BasicArrayList* GDWaypointBehavior_getPossibleTargetList(GDWaypointBehavior* this) {
        return J_X(J_F(this->possibleTargetList));
}


void GDWaypointBehavior_setLastPathGeographicMapCellPosition(GDWaypointBehavior* this, GeographicMapCellPosition* lastPathGeographicMapCellPosition) {
        J_S(J_SET(this->lastPathGeographicMapCellPosition, lastPathGeographicMapCellPosition));
}


GeographicMapCellPosition* GDWaypointBehavior_getLastPathGeographicMapCellPosition(GDWaypointBehavior* this) {
        return J_X(J_F(this->lastPathGeographicMapCellPosition));
}


void GDWaypointBehavior_setCurrentPathGeographicMapCellPosition(GDWaypointBehavior* this, GeographicMapCellPosition* currentPathGeographicMapCellPosition) {
        J_S(({ auto jo1 = J_X(J_X(WaypointLayerInterface_getWaypointLogHelper(J_F(this->associatedAdvancedRTSGameLayer)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&WaypointLogHelper_setCurrentPathGeographicMapCellPosition)) java_virtual_method(c23_receiver, "setCurrentPathGeographicMapCellPosition", "setCurrentPathGeographicMapCellPosition(PathFindingLayerInterface|GeographicMapCellPosition|GeographicMapCellPosition|)", (void*) &WaypointLogHelper_setCurrentPathGeographicMapCellPosition))(c23_receiver, J_F(this->associatedAdvancedRTSGameLayer), J_F(this->currentPathGeographicMapCellPosition), currentPathGeographicMapCellPosition); }); }));
        J_S(J_SET(this->currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition));
}


GeographicMapCellPosition* GDWaypointBehavior_getCurrentPathGeographicMapCellPosition(GDWaypointBehavior* this) {
        return J_X(J_F(this->currentPathGeographicMapCellPosition));
}


void GDWaypointBehavior_setSensorAction(GDWaypointBehavior* this, SensorAction* sensorAction) {
        J_S(J_SET(this->sensorAction, sensorAction));
}


SensorAction* GDWaypointBehavior_getSensorAction(GDWaypointBehavior* this) {
        return J_X(J_F(this->sensorAction));
}


BasicArrayList* GDWaypointBehavior_getTargetList(GDWaypointBehavior* this) {
        return J_X(J_F(this->targetListP));
}


// throws Exception
void GDWaypointBehavior_setCurrentTargetLayerInterface(GDWaypointBehavior* this, CollidableDestroyableDamageableLayer* currentTargetLayerInterface) {
        J_S(J_SET(this->currentTargetLayerInterfaceP, currentTargetLayerInterface));
        if (J_X(({ auto jo1 = J_X(J_F(this->currentTargetLayerInterfaceP)); (bool) (jo1 != J_X(CollidableDestroyableDamageableLayer_getNullInstance())); }))) {
            J_S(J_SET(this->currentTargetGeographicMapCellPosition, J_X(WaypointLayerInterface_getCurrentGeographicMapCellPosition((J_X(((PathFindingLayerInterface*) J_F(this->currentTargetLayerInterfaceP))))))));
        } else {
            J_S(J_SET(this->currentTargetGeographicMapCellPosition, J_LS(SimpleGeographicMapCellPositionFactory_staticInit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
        }
}


CollidableDestroyableDamageableLayer* GDWaypointBehavior_getCurrentTargetLayerInterface(GDWaypointBehavior* this) {
        return J_X(J_F(this->currentTargetLayerInterfaceP));
}


void GDWaypointBehavior_setCurrentTargetDistance(GDWaypointBehavior* this, int32_t currentTargetDistance) {
        J_S(J_SET(this->currentTargetDistance, currentTargetDistance));
}


int32_t GDWaypointBehavior_getCurrentTargetDistance(GDWaypointBehavior* this) {
        return J_X(J_F(this->currentTargetDistance));
}


TimeDelayHelper* GDWaypointBehavior_getCompleteTimeDelayHelper(GDWaypointBehavior* this) {
        return J_X(J_F(this->completeTimeDelayHelper));
}


GeographicMapCellHistory* GDWaypointBehavior_getCurrentGeographicMapCellHistory(GDWaypointBehavior* this) {
        return J_X(J_F(this->currentGeographicMapCellHistoryP));
}


void GDWaypointBehavior_setTrackingWaypoint(GDWaypointBehavior* this, bool trackingWaypoint) {
        J_S(J_SET(this->trackingWaypoint, trackingWaypoint));
}

