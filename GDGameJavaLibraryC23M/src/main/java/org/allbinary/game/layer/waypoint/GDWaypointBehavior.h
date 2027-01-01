#ifndef ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H
#define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H
// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct PrimaryWaypointHelper PrimaryWaypointHelper;
typedef struct PathFindingLayerInterface PathFindingLayerInterface;
typedef struct RTSLayerEvent RTSLayerEvent;
typedef struct SensorAction SensorAction;
typedef struct SensorActionFactory SensorActionFactory;
typedef struct WaypointBehaviorBase WaypointBehaviorBase;
typedef struct CollidableDestroyableDamageableLayer CollidableDestroyableDamageableLayer;
typedef struct UnitWaypointStrings UnitWaypointStrings;
typedef struct WaypointEventListenerInterface WaypointEventListenerInterface;
typedef struct BasicColorFactory BasicColorFactory;
typedef struct AllBinaryLayer AllBinaryLayer;
typedef struct LogUtil LogUtil;
typedef struct ForcedLogUtil ForcedLogUtil;
typedef struct StringMaker StringMaker;
typedef struct StringUtil StringUtil;
typedef struct AllBinaryEventObject AllBinaryEventObject;
typedef struct EventStrings EventStrings;
typedef struct GeographicMapCellHistory GeographicMapCellHistory;
typedef struct GeographicMapCellPosition GeographicMapCellPosition;
typedef struct SimpleGeographicMapCellPositionFactory SimpleGeographicMapCellPositionFactory;
typedef struct TimeDelayHelper TimeDelayHelper;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct BasicArrayListUtil BasicArrayListUtil;
typedef struct ImmutableBasicArrayList ImmutableBasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#include "org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDWaypointBehavior GDWaypointBehavior;
struct GDWaypointBehavior {
    WaypointBehaviorBase base;
    WaypointEventListenerInterface WaypointEventListenerInterface_interface;
    LogUtil* logUtil;
    UnitWaypointStrings* unitWaypointStrings;
    int32_t longWeaponRange;
    SensorAction* sensorAction;
    TimeDelayHelper* completeTimeDelayHelper;
    GeographicMapCellHistory* currentGeographicMapCellHistoryP;
    GeographicMapCellPosition* lastPathGeographicMapCellPosition;
    GeographicMapCellPosition* currentPathGeographicMapCellPosition;
    CollidableDestroyableDamageableLayer* FAKE_WAYPOINT_LAYER;
    BasicArrayList* targetListP;
    bool moving;
    bool movingFromStopped;
    BasicArrayList* waypointPathsListP;
    BasicArrayList* possibleTargetList;
    int32_t currentTargetDistance;
    CollidableDestroyableDamageableLayer* currentTargetLayerInterfaceP;
    GeographicMapCellPosition* currentTargetGeographicMapCellPosition;
    bool trackingWaypoint;
    PathFindingLayerInterface* associatedAdvancedRTSGameLayer;
    TimeDelayHelper* repeatedToLong;
};
extern const JavaRefs GDWaypointBehavior_refs;

extern BasicArrayList* GDWaypointBehavior_DEFAULT;

GDWaypointBehavior* GDWaypointBehavior_new(PathFindingLayerInterface* associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint);

void GDWaypointBehavior_init(GDWaypointBehavior* this, PathFindingLayerInterface* associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint);

void GDWaypointBehavior_initRange(GDWaypointBehavior* this, int32_t weaponRange);

void GDWaypointBehavior_onEvent(GDWaypointBehavior* this, AllBinaryEventObject* eventObject);

void GDWaypointBehavior_onWaypointEvent(GDWaypointBehavior* this, RTSLayerEvent* event);

void GDWaypointBehavior_addWaypointFromUser(GDWaypointBehavior* this, PathFindingLayerInterface* advancedRTSGameLayer);


bool GDWaypointBehavior_isWaypointListEmptyOrOnlyTargets(GDWaypointBehavior* this);

bool GDWaypointBehavior_insertWaypoint(GDWaypointBehavior* this, int32_t index, CollidableDestroyableDamageableLayer* rtsLayer);

void GDWaypointBehavior_move(GDWaypointBehavior* this);

void GDWaypointBehavior_setRandomGeographicMapCellHistory(GDWaypointBehavior* this, BasicArrayList* pathsList);

void GDWaypointBehavior_setGeographicMapCellHistoryPath(GDWaypointBehavior* this, BasicArrayList* geographicMapCellPositionBasicArrayList);

bool GDWaypointBehavior_canInsertWaypoint(GDWaypointBehavior* this, int32_t index, CollidableDestroyableDamageableLayer* rtsLayer);

void GDWaypointBehavior_addBuildingChase(GDWaypointBehavior* this, AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition);

void GDWaypointBehavior_moveAwayFromBuilding(GDWaypointBehavior* this, PathFindingLayerInterface* buildingLayer);

bool GDWaypointBehavior_needToMove(GDWaypointBehavior* this);

const char* GDWaypointBehavior_getMovementLogicAsString(GDWaypointBehavior* this);

bool GDWaypointBehavior_isMovingFromStopped(GDWaypointBehavior* this);

void GDWaypointBehavior_setMovingFromStopped(GDWaypointBehavior* this, bool movingFromStopped);

void GDWaypointBehavior_setWaypointPathsList(GDWaypointBehavior* this, BasicArrayList* waypointPathsList);

BasicArrayList* GDWaypointBehavior_getWaypointPathsList(GDWaypointBehavior* this);

bool GDWaypointBehavior_isMoving(GDWaypointBehavior* this);

void GDWaypointBehavior_setMoving(GDWaypointBehavior* this, bool moving);

bool GDWaypointBehavior_isTrackingWaypoint(GDWaypointBehavior* this);

BasicArrayList* GDWaypointBehavior_getPossibleTargetList(GDWaypointBehavior* this);

void GDWaypointBehavior_setLastPathGeographicMapCellPosition(GDWaypointBehavior* this, GeographicMapCellPosition* lastPathGeographicMapCellPosition);

GeographicMapCellPosition* GDWaypointBehavior_getLastPathGeographicMapCellPosition(GDWaypointBehavior* this);

void GDWaypointBehavior_setCurrentPathGeographicMapCellPosition(GDWaypointBehavior* this, GeographicMapCellPosition* currentPathGeographicMapCellPosition);

GeographicMapCellPosition* GDWaypointBehavior_getCurrentPathGeographicMapCellPosition(GDWaypointBehavior* this);

void GDWaypointBehavior_setSensorAction(GDWaypointBehavior* this, SensorAction* sensorAction);

SensorAction* GDWaypointBehavior_getSensorAction(GDWaypointBehavior* this);

BasicArrayList* GDWaypointBehavior_getTargetList(GDWaypointBehavior* this);

void GDWaypointBehavior_setCurrentTargetLayerInterface(GDWaypointBehavior* this, CollidableDestroyableDamageableLayer* currentTargetLayerInterface);

CollidableDestroyableDamageableLayer* GDWaypointBehavior_getCurrentTargetLayerInterface(GDWaypointBehavior* this);

void GDWaypointBehavior_setCurrentTargetDistance(GDWaypointBehavior* this, int32_t currentTargetDistance);

int32_t GDWaypointBehavior_getCurrentTargetDistance(GDWaypointBehavior* this);

TimeDelayHelper* GDWaypointBehavior_getCompleteTimeDelayHelper(GDWaypointBehavior* this);

GeographicMapCellHistory* GDWaypointBehavior_getCurrentGeographicMapCellHistory(GDWaypointBehavior* this);

void GDWaypointBehavior_setTrackingWaypoint(GDWaypointBehavior* this, bool trackingWaypoint);
#define GDWaypointBehavior_new2 GDWaypointBehavior_new
#define GDWaypointBehavior_init2 GDWaypointBehavior_init
#ifndef GDWaypointBehavior_getName
#define GDWaypointBehavior_getName WaypointBehaviorBase_getName
#endif
#ifndef GDWaypointBehavior_isRunning
#define GDWaypointBehavior_isRunning WaypointBehaviorBase_isRunning
#endif
#ifndef GDWaypointBehavior_processTick
#define GDWaypointBehavior_processTick WaypointBehaviorBase_processTick
#endif
#ifndef GDWaypointBehavior_getOwnedWaypointList
#define GDWaypointBehavior_getOwnedWaypointList WaypointBehaviorBase_getOwnedWaypointList
#endif
#ifndef GDWaypointBehavior_getWaypoint
#define GDWaypointBehavior_getWaypoint WaypointBehaviorBase_getWaypoint
#endif
#ifndef GDWaypointBehavior_setWaypoint
#define GDWaypointBehavior_setWaypoint WaypointBehaviorBase_setWaypoint
#endif
#ifndef GDWaypointBehavior_getSteeringVisitorList
#define GDWaypointBehavior_getSteeringVisitorList WaypointBehaviorBase_getSteeringVisitorList
#endif
#ifndef GDWaypointBehavior_isInSensorRange
#define GDWaypointBehavior_isInSensorRange WaypointBehaviorBase_isInSensorRange
#endif
#ifndef GDWaypointBehavior_getCurrentTargetingStateString
#define GDWaypointBehavior_getCurrentTargetingStateString WaypointBehaviorBase_getCurrentTargetingStateString
#endif
#ifndef GDWaypointBehavior_isWaypointOverridesAttacking
#define GDWaypointBehavior_isWaypointOverridesAttacking WaypointBehaviorBase_isWaypointOverridesAttacking
#endif
#ifndef GDWaypointBehavior_getNextUnvisitedPathGeographicMapCellPosition
#define GDWaypointBehavior_getNextUnvisitedPathGeographicMapCellPosition WaypointBehaviorBase_getNextUnvisitedPathGeographicMapCellPosition
#endif
#ifndef GDWaypointBehavior_setTarget
#define GDWaypointBehavior_setTarget WaypointBehaviorBase_setTarget
#endif
#ifndef GDWaypointBehavior_setTargetWithDistance
#define GDWaypointBehavior_setTargetWithDistance WaypointBehaviorBase_setTargetWithDistance
#endif
#ifndef GDWaypointBehavior_clearTarget
#define GDWaypointBehavior_clearTarget WaypointBehaviorBase_clearTarget
#endif
#ifndef GDWaypointBehavior_updatePathOnTargetMove
#define GDWaypointBehavior_updatePathOnTargetMove WaypointBehaviorBase_updatePathOnTargetMove
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDWaypointBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDWaypointBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/layer/WaypointBehaviorBase.h"
#include "org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.h"
#include "java/lang/Integer.h"

#if __has_include("org/allbinary/game/layer/PathFindingLayerInterface.h")
#include "org/allbinary/game/layer/PathFindingLayerInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/SensorAction.h")
#include "org/allbinary/game/layer/SensorAction.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h")
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/unit/UnitWaypointStrings.h")
#include "org/allbinary/game/layer/unit/UnitWaypointStrings.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
#endif
#if __has_include("org/allbinary/time/TimeDelayHelper.h")
#include "org/allbinary/time/TimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif

#if __has_include("org/allbinary/game/layer/SensorAction.h")
#include "org/allbinary/game/layer/SensorAction.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h")
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
#endif
#if __has_include("org/allbinary/time/TimeDelayHelper.h")
#include "org/allbinary/time/TimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
