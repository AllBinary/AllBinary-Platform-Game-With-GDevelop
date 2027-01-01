
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
class PrimaryWaypointHelper;
class PathFindingLayerInterface;
class RTSLayerEvent;
class SensorAction;
class SensorActionFactory;
#include <org/allbinary/game/layer/WaypointBehaviorBase.h>
class CollidableDestroyableDamageableLayer;
class UnitWaypointStrings;
#include <org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.h>
class BasicColorFactory;
class AllBinaryLayer;
class LogUtil;
class ForcedLogUtil;
class StringMaker;
class StringUtil;
class AllBinaryEventObject;
class EventStrings;
class GeographicMapCellHistory;
class GeographicMapCellPosition;
class SimpleGeographicMapCellPositionFactory;
class TimeDelayHelper;
class BasicArrayList;
class BasicArrayListD;
class BasicArrayListUtil;
class ImmutableBasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDWaypointBehavior: public WaypointBehaviorBase, public virtual WaypointEventListenerInterface {

    /*protected*/ public: static /*final*/JavaFin<BasicArrayList*> DEFAULT;

    public: using JavaTwoStep = void;
    public: explicit GDWaypointBehavior(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: /*final*/JavaFin<UnitWaypointStrings*> unitWaypointStrings = {};

    private: int32_t longWeaponRange = {};

    private: JavaVar<SensorAction*> sensorAction = {};

    private: /*final*/JavaFin<TimeDelayHelper*> completeTimeDelayHelper = {};

    /*protected*/ public: JavaVar<GeographicMapCellHistory*> currentGeographicMapCellHistoryP = {};

    private: JavaVar<GeographicMapCellPosition*> lastPathGeographicMapCellPosition = {};

    private: JavaVar<GeographicMapCellPosition*> currentPathGeographicMapCellPosition = {};

    private: /*final*/JavaFin<CollidableDestroyableDamageableLayer*> FAKE_WAYPOINT_LAYER = {};

    /*protected*/ public: /*final*/JavaFin<BasicArrayList*> targetListP = {};

    private: bool moving = {};

    private: bool movingFromStopped = {};

    /*protected*/ public: JavaVar<BasicArrayList*> waypointPathsListP = {};

    private: /*final*/JavaFin<BasicArrayList*> possibleTargetList = {};

    private: int32_t currentTargetDistance = {};

    /*protected*/ public: JavaVar<CollidableDestroyableDamageableLayer*> currentTargetLayerInterfaceP = {};

    /*protected*/ public: JavaVar<GeographicMapCellPosition*> currentTargetGeographicMapCellPosition = {};

    private: bool trackingWaypoint = {};

    /*protected*/ public: /*final*/JavaFin<PathFindingLayerInterface*> associatedAdvancedRTSGameLayer = {};

/*protected*/ public: GDWaypointBehavior(PathFindingLayerInterface* associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint);
public: void javaConstruct(PathFindingLayerInterface* associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint);

    /*protected*/ public: virtual void initRange(int32_t weaponRange);

    public: virtual void onEvent(AllBinaryEventObject* eventObject);

                //@Throws(Exception.constructor)
            
    public: virtual void onWaypointEvent(RTSLayerEvent* event);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void addWaypointFromUser(PathFindingLayerInterface* advancedRTSGameLayer);

                //@Throws(Exception.constructor)
            
    private: void addWaypointFromBuilding(PathFindingLayerInterface* advancedRTSGameLayer);

    public: virtual bool isWaypointListEmptyOrOnlyTargets();

                //@Throws(Exception.constructor)
            
    public: virtual bool insertWaypoint(int32_t index, CollidableDestroyableDamageableLayer* rtsLayer);

    /*protected*/ public: virtual void move();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void setRandomGeographicMapCellHistory(BasicArrayList* pathsList);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void setGeographicMapCellHistoryPath(BasicArrayList* geographicMapCellPositionBasicArrayList);

    /*protected*/ public: virtual bool canInsertWaypoint(int32_t index, CollidableDestroyableDamageableLayer* rtsLayer);

                //@Throws(Exception.constructor)
            
    public: virtual void addBuildingChase(AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void moveAwayFromBuilding(PathFindingLayerInterface* buildingLayer);

    private: /*final*/JavaFin<TimeDelayHelper*> repeatedToLong = {};

    public: virtual bool needToMove();

    public: virtual std::string getMovementLogicAsString();

    public: virtual bool isMovingFromStopped();

    /*protected*/ public: virtual void setMovingFromStopped(bool movingFromStopped);

    public: virtual void setWaypointPathsList(BasicArrayList* waypointPathsList);

    public: virtual BasicArrayList* getWaypointPathsList();

    /*protected*/ public: virtual bool isMoving();

    /*protected*/ public: virtual void setMoving(bool moving);

    public: virtual bool isTrackingWaypoint();

    /*protected*/ public: virtual BasicArrayList* getPossibleTargetList();

    /*protected*/ public: virtual void setLastPathGeographicMapCellPosition(GeographicMapCellPosition* lastPathGeographicMapCellPosition);

    /*protected*/ public: virtual GeographicMapCellPosition* getLastPathGeographicMapCellPosition();

    /*protected*/ public: virtual void setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition* currentPathGeographicMapCellPosition);

    public: virtual GeographicMapCellPosition* getCurrentPathGeographicMapCellPosition();

    /*protected*/ public: virtual void setSensorAction(SensorAction* sensorAction);

    /*protected*/ public: virtual SensorAction* getSensorAction();

    /*protected*/ public: virtual BasicArrayList* getTargetList();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer* currentTargetLayerInterface);

    public: virtual CollidableDestroyableDamageableLayer* getCurrentTargetLayerInterface();

    /*protected*/ public: virtual void setCurrentTargetDistance(int32_t currentTargetDistance);

    /*protected*/ public: virtual int32_t getCurrentTargetDistance();

    /*protected*/ public: virtual TimeDelayHelper* getCompleteTimeDelayHelper();

    public: virtual GeographicMapCellHistory* getCurrentGeographicMapCellHistory();

    /*protected*/ public: virtual void setTrackingWaypoint(bool trackingWaypoint);

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/game/input/form/PrimaryWaypointHelper.h>)
#include <org/allbinary/game/input/form/PrimaryWaypointHelper.h>
#endif
#if __has_include(<org/allbinary/game/layer/PathFindingLayerInterface.h>)
#include <org/allbinary/game/layer/PathFindingLayerInterface.h>
#endif
#if __has_include(<org/allbinary/game/layer/RTSLayerEvent.h>)
#include <org/allbinary/game/layer/RTSLayerEvent.h>
#endif
#if __has_include(<org/allbinary/game/layer/SensorAction.h>)
#include <org/allbinary/game/layer/SensorAction.h>
#endif
#if __has_include(<org/allbinary/game/layer/SensorActionFactory.h>)
#include <org/allbinary/game/layer/SensorActionFactory.h>
#endif
#if __has_include(<org/allbinary/game/layer/WaypointBehaviorBase.h>)
#include <org/allbinary/game/layer/WaypointBehaviorBase.h>
#endif
#if __has_include(<org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>)
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/unit/UnitWaypointStrings.h>)
#include <org/allbinary/game/layer/unit/UnitWaypointStrings.h>
#endif
#if __has_include(<org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.h>)
#include <org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include(<org/allbinary/layer/AllBinaryLayer.h>)
#include <org/allbinary/layer/AllBinaryLayer.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/ForcedLogUtil.h>)
#include <org/allbinary/logic/communication/log/ForcedLogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/logic/util/event/AllBinaryEventObject.h>)
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>
#endif
#if __has_include(<org/allbinary/logic/util/event/EventStrings.h>)
#include <org/allbinary/logic/util/event/EventStrings.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>)
#include <org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>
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
#if __has_include(<org/allbinary/util/ImmutableBasicArrayList.h>)
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#endif

        #endif
    
