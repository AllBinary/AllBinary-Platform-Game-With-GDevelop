
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_H
        #define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
class AllBinaryTiledLayer;
class PathFindingLayerInterface;
#include <org/allbinary/game/layer/SteeringVisitor.h>
class WaypointPathRunnable;
class WaypointPathRunnableBase;
class CollidableDestroyableDamageableLayer;
class UnitWaypointStrings;
class TrackingEventHandler;
class GPoint;
class BasicColorFactory;
class AllBinaryLayer;
class AllBinaryLayerManager;
class NullUtil;
class LogUtil;
class CommonSeps;
class CommonStrings;
class StringMaker;
class LayerDistanceUtil;
class BasicGeographicMap;
class GeographicMapCellPosition;
class GeographicMapCompositeInterface;
class SimpleGeographicMapCellPositionFactory;
class PathFindingThreadPool;
class ThreadPool;
class TimeDelayHelper;
class BasicArrayList;
class BasicArrayListD;
class BasicArrayListUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/waypoint/GDWaypointBehavior.h"
#if !__has_include("org/allbinary/game/layer/waypoint/WaypointBase.h") && __has_include("WaypointBase.h")
#include "WaypointBase.h"
#else
class WaypointBase;
#endif
//class BuildingSteeringVisitor;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDWaypointBehavior2: public GDWaypointBehavior {
private: class BuildingSteeringVisitor;

    private: static inline const std::string TARGET_DISTANCE = "Target Distance";

    private: static inline const std::string TARGET_LAYER = "Target Layer";

    private: static BasicArrayList* runningWaypointPathList_owner();
    private: static BasicArrayList* runningWaypointPathList;

    private: UnitWaypointStrings* unitWaypointStrings;

    private: LayerDistanceUtil* layerDistanceUtil;

    private: ThreadPool* pathFindingThreadPool;

    private: const bool targetWithoutSensors = true;

    private: int32_t sensorRange = 0;

    private: int32_t closeRange = 0;

    private: TimeDelayHelper* progressTimeDelayHelper = {};

    /*protected*/ public: GeographicMapCellPosition* nextUnvisitedPathGeographicMapCellPositionP;

    private: GeographicMapCellPosition* afterNextUnvisitedPathGeographicMapCellPosition;

    private: BasicArrayList* wanderPathsList = {};

    private: WaypointPathRunnableBase* waypointPathRunnable = {};

    private: bool waitingOnTargetPath= false;

    private: bool waitingOnWaypointPath= false;

    private: CollidableDestroyableDamageableLayer* targetWithoutCachedPathLayerInterface;

public: GDWaypointBehavior2(PathFindingLayerInterface* ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint);

    /*protected*/ public: void initRange(int32_t weaponRange);

    public: bool isRunning();

                //@Throws(Exception.constructor)
            
    public: void processTick(AllBinaryLayerManager* allBinaryLayerManager);

                //@Throws(Exception.constructor)
            
    private: void onEnemyMovement(PathFindingLayerInterface* layerInterface);

                //@Throws(Exception.constructor)
            
    private: void processPossibleTarget(PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance);

                //@Throws(Exception.constructor)
            
    private: void teleportIfNoProgress();

                //@Throws(Exception.constructor)
            
    public: void updatePathOnTargetMove(std::string reason);

                //@Throws(Exception.constructor)
            
    public: void setTarget(PathFindingLayerInterface* layerInterface);

                //@Throws(Exception.constructor)
            
    public: void setTargetWithDistance(PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance);

                //@Throws(Exception.constructor)
            
    private: void setTargetPath();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void setGeographicMapCellHistoryPath(BasicArrayList* geographicMapCellPositionBasicArrayList);

                //@Throws(Exception.constructor)
            
    private: void processWaypoint();

                //@Throws(Exception.constructor)
            
    private: void wander();

    private: bool visitIfAtMidPoint(GeographicMapCellPosition* geographicMapCellPosition);

                //@Throws(Exception.constructor)
            
    private: void processTargetList();

                //@Throws(Exception.constructor)
            
    private: void processTargeting();

                //@Throws(Exception.constructor)
            
    private: void updateCurrentPathGeographicMapCellPosition();

                //@Throws(Exception.constructor)
            
    private: void setWaypointPath(PathFindingLayerInterface* waypointLayer);

                //@Throws(Exception.constructor)
            
    private: void runWaypointPathTask(PathFindingLayerInterface* waypointLayer);

                //@Throws(Exception.constructor)
            
    private: void removeWaypoint(PathFindingLayerInterface* waypointLayer, std::string reason);

                //@Throws(Exception.constructor)
            
    public: void clearTarget();

    public: bool isWaypointListEmptyOrOnlyTargets();

    private: bool isCloseRange(CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance);

    public: bool isInSensorRange(CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance);

    public: std::string getCurrentTargetingStateString();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void addWaypointFromUser(PathFindingLayerInterface* advancedRTSGameLayer);

//inner= member=true isStatic=
private: class BuildingSteeringVisitor: public SteeringVisitor {

    public: GDWaypointBehavior2* outer = javaConstructingOuter<decltype(outer)>;
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: BuildingSteeringVisitor();
        
    public: BasicArrayList* positionList;

    public: Object* visit(Object* anyType);
    public: Object* visit(const std::string& anyType) { return visit(JavaString::box(anyType)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> Object* visit(BoxValue anyType) { return visit(JavaBoxes::toObject(anyType)); }
    public: template<typename BoxElement> Object* visit(const std::vector<BoxElement>& anyType) { return visit(JavaBoxes::toObject(anyType)); }

    public: BasicArrayList* getPositionList();


};

            
    private: BuildingSteeringVisitor* buildingSteeringVisitor;

                //@Throws(Exception.constructor)
            
    public: void addBuildingChase(AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition);

                //@Throws(Exception.constructor)
            
    private: bool buildingChase(AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition);

    public: GeographicMapCellPosition* getNextUnvisitedPathGeographicMapCellPosition();

    public: void setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition* nextUnvisitedPathGeographicMapCellPosition);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/AllBinaryTiledLayer.h>)
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/PathFindingLayerInterface.h>)
#include <org/allbinary/game/layer/PathFindingLayerInterface.h>
#endif
#if __has_include(<org/allbinary/game/layer/SteeringVisitor.h>)
#include <org/allbinary/game/layer/SteeringVisitor.h>
#endif
#if __has_include(<org/allbinary/game/layer/WaypointPathRunnable.h>)
#include <org/allbinary/game/layer/WaypointPathRunnable.h>
#endif
#if __has_include(<org/allbinary/game/layer/WaypointPathRunnableBase.h>)
#include <org/allbinary/game/layer/WaypointPathRunnableBase.h>
#endif
#if __has_include(<org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>)
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/unit/UnitWaypointStrings.h>)
#include <org/allbinary/game/layer/unit/UnitWaypointStrings.h>
#endif
#if __has_include(<org/allbinary/game/tracking/TrackingEventHandler.h>)
#include <org/allbinary/game/tracking/TrackingEventHandler.h>
#endif
#if __has_include(<org/allbinary/graphics/GPoint.h>)
#include <org/allbinary/graphics/GPoint.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include(<org/allbinary/layer/AllBinaryLayer.h>)
#include <org/allbinary/layer/AllBinaryLayer.h>
#endif
#if __has_include(<org/allbinary/layer/AllBinaryLayerManager.h>)
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#endif
#if __has_include(<org/allbinary/logic/NullUtil.h>)
#include <org/allbinary/logic/NullUtil.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/string/CommonSeps.h>)
#include <org/allbinary/string/CommonSeps.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/math/LayerDistanceUtil.h>)
#include <org/allbinary/math/LayerDistanceUtil.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>)
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>)
#include <org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>
#endif
#if __has_include(<org/allbinary/thread/PathFindingThreadPool.h>)
#include <org/allbinary/thread/PathFindingThreadPool.h>
#endif
#if __has_include(<org/allbinary/thread/ThreadPool.h>)
#include <org/allbinary/thread/ThreadPool.h>
#endif
#if __has_include(<org/allbinary/time/TimeDelayHelper.h>)
#include <org/allbinary/time/TimeDelayHelper.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListUtil.h>)
#include <org/allbinary/util/BasicArrayListUtil.h>
#endif
#if __has_include("org/allbinary/game/layer/waypoint/GDWaypointBehavior.h")
#include "org/allbinary/game/layer/waypoint/GDWaypointBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointBase.h")
#include "org/allbinary/game/layer/waypoint/WaypointBase.h"
#endif

        #endif
    
