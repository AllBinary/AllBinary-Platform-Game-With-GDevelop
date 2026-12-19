{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
module GDWaypointBehavior (module GDWaypointBehavior, module WaypointBehaviorBase) where

import WaypointBehaviorBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, initRange, initRange_super, initRange_impl, onEvent, onEvent_super, onEvent_impl, onWaypointEvent, onWaypointEvent_super, onWaypointEvent_impl, addWaypointFromUser, addWaypointFromUser_super, addWaypointFromUser_impl, addWaypointFromBuilding, addWaypointFromBuilding_super, addWaypointFromBuilding_impl, isWaypointListEmptyOrOnlyTargets, isWaypointListEmptyOrOnlyTargets_super, isWaypointListEmptyOrOnlyTargets_impl, insertWaypoint, insertWaypoint_super, insertWaypoint_impl, move, move_super, move_impl, setRandomGeographicMapCellHistory, setRandomGeographicMapCellHistory_super, setRandomGeographicMapCellHistory_impl, setGeographicMapCellHistoryPath, setGeographicMapCellHistoryPath_super, setGeographicMapCellHistoryPath_impl, canInsertWaypoint, canInsertWaypoint_super, canInsertWaypoint_impl, addBuildingChase, addBuildingChase_super, addBuildingChase_impl, moveAwayFromBuilding, moveAwayFromBuilding_super, moveAwayFromBuilding_impl, needToMove, needToMove_super, needToMove_impl, getMovementLogicAsString, getMovementLogicAsString_super, getMovementLogicAsString_impl, isMovingFromStopped, isMovingFromStopped_super, isMovingFromStopped_impl, setMovingFromStopped, setMovingFromStopped_super, setMovingFromStopped_impl, setWaypointPathsList, setWaypointPathsList_super, setWaypointPathsList_impl, getWaypointPathsList, getWaypointPathsList_super, getWaypointPathsList_impl, isMoving, isMoving_super, isMoving_impl, setMoving, setMoving_super, setMoving_impl, isTrackingWaypoint, isTrackingWaypoint_super, isTrackingWaypoint_impl, getPossibleTargetList, getPossibleTargetList_super, getPossibleTargetList_impl, setLastPathGeographicMapCellPosition, setLastPathGeographicMapCellPosition_super, setLastPathGeographicMapCellPosition_impl, getLastPathGeographicMapCellPosition, getLastPathGeographicMapCellPosition_super, getLastPathGeographicMapCellPosition_impl, setCurrentPathGeographicMapCellPosition, setCurrentPathGeographicMapCellPosition_super, setCurrentPathGeographicMapCellPosition_impl, getCurrentPathGeographicMapCellPosition, getCurrentPathGeographicMapCellPosition_super, getCurrentPathGeographicMapCellPosition_impl, setSensorAction, setSensorAction_super, setSensorAction_impl, getSensorAction, getSensorAction_super, getSensorAction_impl, getTargetList, getTargetList_super, getTargetList_impl, setCurrentTargetLayerInterface, setCurrentTargetLayerInterface_super, setCurrentTargetLayerInterface_impl, getCurrentTargetLayerInterface, getCurrentTargetLayerInterface_super, getCurrentTargetLayerInterface_impl, setCurrentTargetDistance, setCurrentTargetDistance_super, setCurrentTargetDistance_impl, getCurrentTargetDistance, getCurrentTargetDistance_super, getCurrentTargetDistance_impl, getCompleteTimeDelayHelper, getCompleteTimeDelayHelper_super, getCompleteTimeDelayHelper_impl, getCurrentGeographicMapCellHistory, getCurrentGeographicMapCellHistory_super, getCurrentGeographicMapCellHistory_impl, setTrackingWaypoint, setTrackingWaypoint_super, setTrackingWaypoint_impl, dEFAULT, logUtil, unitWaypointStrings, longWeaponRange, sensorAction, completeTimeDelayHelper, currentGeographicMapCellHistoryP, lastPathGeographicMapCellPosition, currentPathGeographicMapCellPosition, fAKE_WAYPOINT_LAYER, targetListP, moving, movingFromStopped, waypointPathsListP, possibleTargetList, currentTargetDistance, currentTargetLayerInterfaceP, currentTargetGeographicMapCellPosition, trackingWaypoint, associatedAdvancedRTSGameLayer, repeatedToLong)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified WaypointLogHelper -- same package or java.lang
import qualified CaptionAnimationHelperBase -- same package or java.lang
import qualified GeographicMapCellPositionAreaBase -- same package or java.lang
import qualified PrimaryWaypointHelper -- org.allbinary.game.input.form.PrimaryWaypointHelper
import qualified PathFindingLayerInterface -- org.allbinary.game.layer.PathFindingLayerInterface
import qualified RTSLayerEvent -- org.allbinary.game.layer.RTSLayerEvent
import qualified SensorAction -- org.allbinary.game.layer.SensorAction
import qualified SensorActionFactory -- org.allbinary.game.layer.SensorActionFactory
import qualified WaypointBehaviorBase -- org.allbinary.game.layer.WaypointBehaviorBase
import qualified CollidableDestroyableDamageableLayer -- org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import qualified UnitWaypointStrings -- org.allbinary.game.layer.unit.UnitWaypointStrings
import qualified WaypointEventListenerInterface -- org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ForcedLogUtil -- org.allbinary.logic.communication.log.ForcedLogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified EventStrings -- org.allbinary.logic.util.event.EventStrings
import qualified GeographicMapCellHistory -- org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified SimpleGeographicMapCellPositionFactory -- org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil
import qualified ImmutableBasicArrayList -- org.allbinary.util.ImmutableBasicArrayList

default (Int, Int64, Double)

-- implements WaypointEventListenerInterface
data GDWaypointBehavior = GDWaypointBehavior
    { header_ :: JavaHeader
    , base :: WaypointBehaviorBase.WaypointBehaviorBase
    , logUtil :: IORef (LogUtil.LogUtil)
    , unitWaypointStrings :: IORef (UnitWaypointStrings.UnitWaypointStrings)
    , longWeaponRange :: IORef (Int)
    , sensorAction :: IORef (SensorAction.SensorAction)
    , completeTimeDelayHelper :: IORef (TimeDelayHelper.TimeDelayHelper)
    , currentGeographicMapCellHistoryP :: IORef (GeographicMapCellHistory.GeographicMapCellHistory)
    , lastPathGeographicMapCellPosition :: IORef (GeographicMapCellPosition.GeographicMapCellPosition)
    , currentPathGeographicMapCellPosition :: IORef (GeographicMapCellPosition.GeographicMapCellPosition)
    , fAKE_WAYPOINT_LAYER :: IORef (CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)
    , targetListP :: IORef (BasicArrayList.BasicArrayList)
    , moving :: IORef (Bool)
    , movingFromStopped :: IORef (Bool)
    , waypointPathsListP :: IORef (BasicArrayList.BasicArrayList)
    , possibleTargetList :: IORef (BasicArrayList.BasicArrayList)
    , currentTargetDistance :: IORef (Int)
    , currentTargetLayerInterfaceP :: IORef (CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)
    , currentTargetGeographicMapCellPosition :: IORef (GeographicMapCellPosition.GeographicMapCellPosition)
    , trackingWaypoint :: IORef (Bool)
    , associatedAdvancedRTSGameLayer :: IORef (PathFindingLayerInterface.PathFindingLayerInterface)
    , repeatedToLong :: IORef (TimeDelayHelper.TimeDelayHelper)
    }

instance JavaNull GDWaypointBehavior where
    javaNull = javaNullRecord "GDWaypointBehavior"

instance JavaEquals GDWaypointBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDWaypointBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDWaypointBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.waypoint.GDWaypointBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (WaypointBehaviorBase.WaypointBehaviorBase) a => JavaFieldOf.JFieldOf n GDWaypointBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDWaypointBehavior a where
    jfieldOf object = object.logUtil

instance (a ~ (UnitWaypointStrings.UnitWaypointStrings)) => JavaFieldOf.JFieldOf "unitWaypointStrings" GDWaypointBehavior a where
    jfieldOf object = object.unitWaypointStrings

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "longWeaponRange" GDWaypointBehavior a where
    jfieldOf object = object.longWeaponRange

instance (a ~ (SensorAction.SensorAction)) => JavaFieldOf.JFieldOf "sensorAction" GDWaypointBehavior a where
    jfieldOf object = object.sensorAction

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) => JavaFieldOf.JFieldOf "completeTimeDelayHelper" GDWaypointBehavior a where
    jfieldOf object = object.completeTimeDelayHelper

instance (a ~ (GeographicMapCellHistory.GeographicMapCellHistory)) => JavaFieldOf.JFieldOf "currentGeographicMapCellHistoryP" GDWaypointBehavior a where
    jfieldOf object = object.currentGeographicMapCellHistoryP

instance (a ~ (GeographicMapCellPosition.GeographicMapCellPosition)) => JavaFieldOf.JFieldOf "lastPathGeographicMapCellPosition" GDWaypointBehavior a where
    jfieldOf object = object.lastPathGeographicMapCellPosition

instance (a ~ (GeographicMapCellPosition.GeographicMapCellPosition)) => JavaFieldOf.JFieldOf "currentPathGeographicMapCellPosition" GDWaypointBehavior a where
    jfieldOf object = object.currentPathGeographicMapCellPosition

instance (a ~ (CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)) => JavaFieldOf.JFieldOf "fAKE_WAYPOINT_LAYER" GDWaypointBehavior a where
    jfieldOf object = object.fAKE_WAYPOINT_LAYER

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "targetListP" GDWaypointBehavior a where
    jfieldOf object = object.targetListP

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "moving" GDWaypointBehavior a where
    jfieldOf object = object.moving

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "movingFromStopped" GDWaypointBehavior a where
    jfieldOf object = object.movingFromStopped

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "waypointPathsListP" GDWaypointBehavior a where
    jfieldOf object = object.waypointPathsListP

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "possibleTargetList" GDWaypointBehavior a where
    jfieldOf object = object.possibleTargetList

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "currentTargetDistance" GDWaypointBehavior a where
    jfieldOf object = object.currentTargetDistance

instance (a ~ (CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)) => JavaFieldOf.JFieldOf "currentTargetLayerInterfaceP" GDWaypointBehavior a where
    jfieldOf object = object.currentTargetLayerInterfaceP

instance (a ~ (GeographicMapCellPosition.GeographicMapCellPosition)) => JavaFieldOf.JFieldOf "currentTargetGeographicMapCellPosition" GDWaypointBehavior a where
    jfieldOf object = object.currentTargetGeographicMapCellPosition

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "trackingWaypoint" GDWaypointBehavior a where
    jfieldOf object = object.trackingWaypoint

instance (a ~ (PathFindingLayerInterface.PathFindingLayerInterface)) => JavaFieldOf.JFieldOf "associatedAdvancedRTSGameLayer" GDWaypointBehavior a where
    jfieldOf object = object.associatedAdvancedRTSGameLayer

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) => JavaFieldOf.JFieldOf "repeatedToLong" GDWaypointBehavior a where
    jfieldOf object = object.repeatedToLong

dEFAULT :: BasicArrayList.BasicArrayList
{-# NOINLINE dEFAULT #-}
dEFAULT = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (ImmutableBasicArrayList.new_2 "DefaultAndImmutable" 0)))

newRecord_ :: IO GDWaypointBehavior
newRecord_ = do
    base <- WaypointBehaviorBase.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    unitWaypointStrings <- newIORef javaNull
    longWeaponRange <- newIORef 0
    sensorAction <- newIORef javaNull
    completeTimeDelayHelper <- newIORef javaNull
    currentGeographicMapCellHistoryP <- newIORef javaNull
    lastPathGeographicMapCellPosition <- newIORef javaNull
    currentPathGeographicMapCellPosition <- newIORef javaNull
    fAKE_WAYPOINT_LAYER <- newIORef javaNull
    targetListP <- newIORef javaNull
    moving <- newIORef False
    movingFromStopped <- newIORef False
    waypointPathsListP <- newIORef javaNull
    possibleTargetList <- newIORef javaNull
    currentTargetDistance <- newIORef 0
    currentTargetLayerInterfaceP <- newIORef javaNull
    currentTargetGeographicMapCellPosition <- newIORef javaNull
    trackingWaypoint <- newIORef False
    associatedAdvancedRTSGameLayer <- newIORef javaNull
    repeatedToLong <- newIORef javaNull
    let this = GDWaypointBehavior header_ base logUtil unitWaypointStrings longWeaponRange sensorAction completeTimeDelayHelper currentGeographicMapCellHistoryP lastPathGeographicMapCellPosition currentPathGeographicMapCellPosition fAKE_WAYPOINT_LAYER targetListP moving movingFromStopped waypointPathsListP possibleTargetList currentTargetDistance currentTargetLayerInterfaceP currentTargetGeographicMapCellPosition trackingWaypoint associatedAdvancedRTSGameLayer repeatedToLong
    jregisterLevel header_ this
    WaypointEventListenerInterface.registerInterface_ header_
    jregisterMethod header_ "initRange" (\() -> initRange_impl this)
    jregisterMethod header_ "onEvent" (\() -> onEvent_impl this)
    jregisterMethod header_ "onWaypointEvent" (\() -> onWaypointEvent_impl this)
    jregisterMethod header_ "addWaypointFromUser" (\() -> addWaypointFromUser_impl this)
    jregisterMethod header_ "addWaypointFromBuilding" (\() -> addWaypointFromBuilding_impl this)
    jregisterMethod header_ "isWaypointListEmptyOrOnlyTargets" (\() -> isWaypointListEmptyOrOnlyTargets_impl this)
    jregisterMethod header_ "insertWaypoint" (\() -> insertWaypoint_impl this)
    jregisterMethod header_ "move" (\() -> move_impl this)
    jregisterMethod header_ "setRandomGeographicMapCellHistory" (\() -> setRandomGeographicMapCellHistory_impl this)
    jregisterMethod header_ "setGeographicMapCellHistoryPath" (\() -> setGeographicMapCellHistoryPath_impl this)
    jregisterMethod header_ "canInsertWaypoint" (\() -> canInsertWaypoint_impl this)
    jregisterMethod header_ "addBuildingChase" (\() -> addBuildingChase_impl this)
    jregisterMethod header_ "moveAwayFromBuilding" (\() -> moveAwayFromBuilding_impl this)
    jregisterMethod header_ "needToMove" (\() -> needToMove_impl this)
    jregisterMethod header_ "getMovementLogicAsString" (\() -> getMovementLogicAsString_impl this)
    jregisterMethod header_ "isMovingFromStopped" (\() -> isMovingFromStopped_impl this)
    jregisterMethod header_ "setMovingFromStopped" (\() -> setMovingFromStopped_impl this)
    jregisterMethod header_ "setWaypointPathsList" (\() -> setWaypointPathsList_impl this)
    jregisterMethod header_ "getWaypointPathsList" (\() -> getWaypointPathsList_impl this)
    jregisterMethod header_ "isMoving" (\() -> isMoving_impl this)
    jregisterMethod header_ "setMoving" (\() -> setMoving_impl this)
    jregisterMethod header_ "isTrackingWaypoint" (\() -> isTrackingWaypoint_impl this)
    jregisterMethod header_ "getPossibleTargetList" (\() -> getPossibleTargetList_impl this)
    jregisterMethod header_ "setLastPathGeographicMapCellPosition" (\() -> setLastPathGeographicMapCellPosition_impl this)
    jregisterMethod header_ "getLastPathGeographicMapCellPosition" (\() -> getLastPathGeographicMapCellPosition_impl this)
    jregisterMethod header_ "setCurrentPathGeographicMapCellPosition" (\() -> setCurrentPathGeographicMapCellPosition_impl this)
    jregisterMethod header_ "getCurrentPathGeographicMapCellPosition" (\() -> getCurrentPathGeographicMapCellPosition_impl this)
    jregisterMethod header_ "setSensorAction" (\() -> setSensorAction_impl this)
    jregisterMethod header_ "getSensorAction" (\() -> getSensorAction_impl this)
    jregisterMethod header_ "getTargetList" (\() -> getTargetList_impl this)
    jregisterMethod header_ "setCurrentTargetLayerInterface" (\() -> setCurrentTargetLayerInterface_impl this)
    jregisterMethod header_ "getCurrentTargetLayerInterface" (\() -> getCurrentTargetLayerInterface_impl this)
    jregisterMethod header_ "setCurrentTargetDistance" (\() -> setCurrentTargetDistance_impl this)
    jregisterMethod header_ "getCurrentTargetDistance" (\() -> getCurrentTargetDistance_impl this)
    jregisterMethod header_ "getCompleteTimeDelayHelper" (\() -> getCompleteTimeDelayHelper_impl this)
    jregisterMethod header_ "getCurrentGeographicMapCellHistory" (\() -> getCurrentGeographicMapCellHistory_impl this)
    jregisterMethod header_ "setTrackingWaypoint" (\() -> setTrackingWaypoint_impl this)
    pure this

initFields_ :: GDWaypointBehavior -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.unitWaypointStrings =<< (UnitWaypointStrings.getInstance)
    jset this.longWeaponRange (0)
    jset this.sensorAction ((jget ((jio (SensorActionFactory.getInstance))).aTTACK))
    jset this.lastPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)
    jset this.currentPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)
    jset this.moving (False)
    jset this.movingFromStopped (False)
    jset this.waypointPathsListP =<< (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))
    jset this.currentTargetDistance ((2147483647 :: Int))
    jset this.currentTargetLayerInterfaceP =<< (CollidableDestroyableDamageableLayer.getNullInstance)
    jset this.currentTargetGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)
    jset this.repeatedToLong =<< (TimeDelayHelper.new_1 22000)
    pure ()

new_2 :: PathFindingLayerInterface.PathFindingLayerInterface -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO GDWaypointBehavior
new_2 associatedAdvancedRTSGameLayer fakeWaypoint = do
    this <- newRecord_
    init_2 this associatedAdvancedRTSGameLayer fakeWaypoint
    pure this

init_2 :: GDWaypointBehavior -> PathFindingLayerInterface.PathFindingLayerInterface -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO ()
init_2 this associatedAdvancedRTSGameLayer fakeWaypoint = do
        WaypointBehaviorBase.init_ this.base
        initFields_ this
        jset (this).associatedAdvancedRTSGameLayer (associatedAdvancedRTSGameLayer)
        assignedValue <- (TimeDelayHelper.new_1 30000)
        jset (this).completeTimeDelayHelper (assignedValue)
        assignedValue <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        jset (this).targetListP (assignedValue)
        assignedValue <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        jset (this).possibleTargetList (assignedValue)
        Control.Monad.void (GDWaypointBehavior.setWaypointPathsList this (GDWaypointBehavior.dEFAULT))
        assignedValue <- (GeographicMapCellHistory.new_)
        jset (this).currentGeographicMapCellHistoryP (assignedValue)
        jset (this).fAKE_WAYPOINT_LAYER (fakeWaypoint)
        pure ()


initRange :: (JavaObjectClass this_) => this_ -> Int -> IO (())
initRange object_ a1 = jmethod object_ "initRange" (\() -> (initRange_impl (javaCast object_ :: GDWaypointBehavior))) () a1

initRange_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
initRange_super object_ a1 = (initRange_impl (javaCast object_ :: GDWaypointBehavior)) a1

initRange_impl :: GDWaypointBehavior -> Int -> IO (())
initRange_impl this weaponRange = do
        jset (this).longWeaponRange ((weaponRange `quot` 2))
        pure ()


onEvent :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent object_ a1 = jmethod object_ "onEvent" (\() -> (onEvent_impl (javaCast object_ :: GDWaypointBehavior))) () a1

onEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_super object_ a1 = (onEvent_impl (javaCast object_ :: GDWaypointBehavior)) a1

onEvent_impl :: GDWaypointBehavior -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_impl this eventObject = do
        Control.Monad.void (ForcedLogUtil.log (jget ((jio (EventStrings.getInstance))).pERFORMANCE_MESSAGE) this)
        pure ()


-- throws Exception
onWaypointEvent :: (JavaObjectClass this_) => this_ -> RTSLayerEvent.RTSLayerEvent -> IO (())
onWaypointEvent object_ a1 = jmethod object_ "onWaypointEvent" (\() -> (onWaypointEvent_impl (javaCast object_ :: GDWaypointBehavior))) () a1

onWaypointEvent_super :: (JavaObjectClass this_) => this_ -> RTSLayerEvent.RTSLayerEvent -> IO (())
onWaypointEvent_super object_ a1 = (onWaypointEvent_impl (javaCast object_ :: GDWaypointBehavior)) a1

onWaypointEvent_impl :: GDWaypointBehavior -> RTSLayerEvent.RTSLayerEvent -> IO (())
onWaypointEvent_impl this event = do
        advancedRTSGameLayer <- jpure ((javaCast (jio (RTSLayerEvent.getRtsLayer event)) :: PathFindingLayerInterface.PathFindingLayerInterface))
        Control.Monad.void (WaypointLogHelper.onWaypointEvent ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer) advancedRTSGameLayer)
        (PathFindingLayerInterface.isSelected ((jget (this).associatedAdvancedRTSGameLayer))) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            Control.Monad.void (GDWaypointBehavior.addWaypointFromUser this advancedRTSGameLayer)
        else (PathFindingLayerInterface.shouldAddWaypointFromBuilding advancedRTSGameLayer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDWaypointBehavior.addWaypointFromBuilding this advancedRTSGameLayer)
        pure ()


-- throws Exception
addWaypointFromUser :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
addWaypointFromUser object_ a1 = jmethod object_ "addWaypointFromUser" (\() -> (addWaypointFromUser_impl (javaCast object_ :: GDWaypointBehavior))) () a1

addWaypointFromUser_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
addWaypointFromUser_super object_ a1 = (addWaypointFromUser_impl (javaCast object_ :: GDWaypointBehavior)) a1

addWaypointFromUser_impl :: GDWaypointBehavior -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
addWaypointFromUser_impl this advancedRTSGameLayer = do
        pure ()


-- throws Exception
addWaypointFromBuilding :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
addWaypointFromBuilding object_ a1 = jmethod object_ "addWaypointFromBuilding" (\() -> (addWaypointFromBuilding_impl (javaCast object_ :: GDWaypointBehavior))) () a1

addWaypointFromBuilding_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
addWaypointFromBuilding_super object_ a1 = (addWaypointFromBuilding_impl (javaCast object_ :: GDWaypointBehavior)) a1

addWaypointFromBuilding_impl :: GDWaypointBehavior -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
addWaypointFromBuilding_impl this advancedRTSGameLayer = do
        when ((advancedRTSGameLayer == (jio (PrimaryWaypointHelper.getWaypointLayer ((jio (PrimaryWaypointHelper.getInstance)))))) || ((jio (PathFindingLayerInterface.getParentLayer advancedRTSGameLayer)) == (jio (PathFindingLayerInterface.getParentLayer ((jget (this).associatedAdvancedRTSGameLayer)))))) $ do
            (BasicArrayList.contains ((jget (this).targetListP)) advancedRTSGameLayer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (WaypointLogHelper.addWaypointFromBuilding ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer) advancedRTSGameLayer)
                (PathFindingLayerInterface.isDestroyed advancedRTSGameLayer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaThrow ((JavaException "Exception" ("Trying to add a dead: " ++ jconcatObject PathFindingLayerInterface.toString advancedRTSGameLayer)))
                Control.Monad.void (BasicArrayList.add ((jget (this).targetListP)) advancedRTSGameLayer)
                Control.Monad.void (WaypointLogHelper.addWaypointFromBuildingList ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer) advancedRTSGameLayer (jget (this).targetListP))
        pure ()


isWaypointListEmptyOrOnlyTargets :: (JavaObjectClass this_) => this_ -> IO (Bool)
isWaypointListEmptyOrOnlyTargets object_ = jmethod object_ "isWaypointListEmptyOrOnlyTargets" (\() -> (isWaypointListEmptyOrOnlyTargets_impl (javaCast object_ :: GDWaypointBehavior))) ()

isWaypointListEmptyOrOnlyTargets_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isWaypointListEmptyOrOnlyTargets_super object_ = (isWaypointListEmptyOrOnlyTargets_impl (javaCast object_ :: GDWaypointBehavior))

isWaypointListEmptyOrOnlyTargets_impl :: GDWaypointBehavior -> IO (Bool)
isWaypointListEmptyOrOnlyTargets_impl this = do
        jpure (False)


-- throws Exception
insertWaypoint :: (JavaObjectClass this_) => this_ -> Int -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO (Bool)
insertWaypoint object_ a1 a2 = jmethod object_ "insertWaypoint" (\() -> (insertWaypoint_impl (javaCast object_ :: GDWaypointBehavior))) () a1 a2

insertWaypoint_super :: (JavaObjectClass this_) => this_ -> Int -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO (Bool)
insertWaypoint_super object_ a1 a2 = (insertWaypoint_impl (javaCast object_ :: GDWaypointBehavior)) a1 a2

insertWaypoint_impl :: GDWaypointBehavior -> Int -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO (Bool)
insertWaypoint_impl this index rtsLayer = do
    javaCatchReturn $ do
        (GDWaypointBehavior.canInsertWaypoint this index rtsLayer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (WaypointLogHelper.insertWaypoint ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer) index rtsLayer (jio (WaypointBehaviorBase.getName this)))
            (CollidableDestroyableDamageableLayer.isDestroyed rtsLayer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaThrow ((JavaException "Exception" ("Trying to add a dead: " ++ jconcatObject CollidableDestroyableDamageableLayer.toString rtsLayer)))
            Control.Monad.void (BasicArrayList.addAt ((jget (this).targetListP)) index rtsLayer)
            Control.Monad.void (WaypointLogHelper.insertWaypointList ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer) index rtsLayer (jio (WaypointBehaviorBase.getName this)) (jget (this).targetListP))
            javaReturn (True :: Bool)
        jpure (False)


move :: (JavaObjectClass this_) => this_ -> IO (())
move object_ = jmethod object_ "move" (\() -> (move_impl (javaCast object_ :: GDWaypointBehavior))) ()

move_super :: (JavaObjectClass this_) => this_ -> IO (())
move_super object_ = (move_impl (javaCast object_ :: GDWaypointBehavior))

move_impl :: GDWaypointBehavior -> IO (())
move_impl this = do
        (GDWaypointBehavior.isMoving this) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            Control.Monad.void (GDWaypointBehavior.setMovingFromStopped this False)
        else do
            Control.Monad.void (GDWaypointBehavior.setMovingFromStopped this True)
        Control.Monad.void (GDWaypointBehavior.setMoving this False)
        pure ()


-- throws Exception
setRandomGeographicMapCellHistory :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setRandomGeographicMapCellHistory object_ a1 = jmethod object_ "setRandomGeographicMapCellHistory" (\() -> (setRandomGeographicMapCellHistory_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setRandomGeographicMapCellHistory_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setRandomGeographicMapCellHistory_super object_ a1 = (setRandomGeographicMapCellHistory_impl (javaCast object_ :: GDWaypointBehavior)) a1

setRandomGeographicMapCellHistory_impl :: GDWaypointBehavior -> BasicArrayList.BasicArrayList -> IO (())
setRandomGeographicMapCellHistory_impl this pathsList = do
    javaCatchReturn $ do
        when (pathsList == (jio (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance)))))) $ do
            Control.Monad.void (WaypointLogHelper.setRandomGeographicMapCellHistory ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer))
            javaReturn (())
        size <- (BasicArrayList.size pathsList)
        Control.Monad.void (WaypointLogHelper.setRandomGeographicMapCellHistoryList ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer) pathsList)
        when (size > 0) $ do
            geographicMapCellPositionBasicArrayList <- jpure ((javaCast (jio (BasicArrayListUtil.getRandom ((jio (BasicArrayListUtil.getInstance))) pathsList)) :: BasicArrayList.BasicArrayList))
            Control.Monad.void (GDWaypointBehavior.setGeographicMapCellHistoryPath this geographicMapCellPositionBasicArrayList)
    pure ()


-- throws Exception
setGeographicMapCellHistoryPath :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setGeographicMapCellHistoryPath object_ a1 = jmethod object_ "setGeographicMapCellHistoryPath" (\() -> (setGeographicMapCellHistoryPath_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setGeographicMapCellHistoryPath_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setGeographicMapCellHistoryPath_super object_ a1 = (setGeographicMapCellHistoryPath_impl (javaCast object_ :: GDWaypointBehavior)) a1

setGeographicMapCellHistoryPath_impl :: GDWaypointBehavior -> BasicArrayList.BasicArrayList -> IO (())
setGeographicMapCellHistoryPath_impl this geographicMapCellPositionBasicArrayList = do
        jset (this).lastPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)
        (PathFindingLayerInterface.isShowMoreCaptionStates ((jget (this).associatedAdvancedRTSGameLayer))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).pATHING) (jget ((jio (BasicColorFactory.getInstance))).gREEN))
        Control.Monad.void (GeographicMapCellHistory.init ((jget (this).currentGeographicMapCellHistoryP)))
        Control.Monad.void (PathFindingLayerInterface.init ((jget (this).associatedAdvancedRTSGameLayer)) (jget (this).currentGeographicMapCellHistoryP) geographicMapCellPositionBasicArrayList)
        Control.Monad.void (GDWaypointBehavior.setTrackingWaypoint this True)
        Control.Monad.void (TimeDelayHelper.setStartTimeTNT ((jio (GDWaypointBehavior.getCompleteTimeDelayHelper this))))
        pure ()


canInsertWaypoint :: (JavaObjectClass this_) => this_ -> Int -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO (Bool)
canInsertWaypoint object_ a1 a2 = jmethod object_ "canInsertWaypoint" (\() -> (canInsertWaypoint_impl (javaCast object_ :: GDWaypointBehavior))) () a1 a2

canInsertWaypoint_super :: (JavaObjectClass this_) => this_ -> Int -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO (Bool)
canInsertWaypoint_super object_ a1 a2 = (canInsertWaypoint_impl (javaCast object_ :: GDWaypointBehavior)) a1 a2

canInsertWaypoint_impl :: GDWaypointBehavior -> Int -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO (Bool)
canInsertWaypoint_impl this index rtsLayer = do
    javaCatchReturn $ do
        (BasicArrayList.size ((jget (this).targetListP))) >>= \javaGuardValue_ -> if (javaGuardValue_ > 4) then do
            pure ()
        else (BasicArrayList.contains ((jget (this).targetListP)) rtsLayer) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            pure ()
        else do
            javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
addBuildingChase :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
addBuildingChase object_ a1 a2 = jmethod object_ "addBuildingChase" (\() -> (addBuildingChase_impl (javaCast object_ :: GDWaypointBehavior))) () a1 a2

addBuildingChase_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
addBuildingChase_super object_ a1 a2 = (addBuildingChase_impl (javaCast object_ :: GDWaypointBehavior)) a1 a2

addBuildingChase_impl :: GDWaypointBehavior -> AllBinaryLayer.AllBinaryLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
addBuildingChase_impl this allbinaryLayer cellPosition = do
        pure ()


-- throws Exception
moveAwayFromBuilding :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
moveAwayFromBuilding object_ a1 = jmethod object_ "moveAwayFromBuilding" (\() -> (moveAwayFromBuilding_impl (javaCast object_ :: GDWaypointBehavior))) () a1

moveAwayFromBuilding_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
moveAwayFromBuilding_super object_ a1 = (moveAwayFromBuilding_impl (javaCast object_ :: GDWaypointBehavior)) a1

moveAwayFromBuilding_impl :: GDWaypointBehavior -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
moveAwayFromBuilding_impl this buildingLayer = do
    javaCatchReturn $ do
        geographicMapCellPosition <- (PathFindingLayerInterface.getCurrentGeographicMapCellPosition ((jget (this).associatedAdvancedRTSGameLayer)))
        when (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) $ do
            javaReturn (())
        list <- (GeographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList ((jio (PathFindingLayerInterface.getGeographicMapCellPositionArea buildingLayer))))
        (BasicArrayList.contains list geographicMapCellPosition) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            (GDWaypointBehavior.insertWaypoint this 0 (jget (this).fAKE_WAYPOINT_LAYER)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (WaypointLogHelper.moveAwayFromBuilding ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer))
                Control.Monad.void (GDWaypointBehavior.setCurrentTargetLayerInterface this (javaCast (jget (this).fAKE_WAYPOINT_LAYER) :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer))
                pathsList <- (PathFindingLayerInterface.getMoveOutOfBuildAreaPath buildingLayer geographicMapCellPosition)
                Control.Monad.void (PathFindingLayerInterface.setClosestGeographicMapCellHistory ((jget (this).associatedAdvancedRTSGameLayer)) pathsList)
    pure ()


needToMove :: (JavaObjectClass this_) => this_ -> IO (Bool)
needToMove object_ = jmethod object_ "needToMove" (\() -> (needToMove_impl (javaCast object_ :: GDWaypointBehavior))) ()

needToMove_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
needToMove_super object_ = (needToMove_impl (javaCast object_ :: GDWaypointBehavior))

needToMove_impl :: GDWaypointBehavior -> IO (Bool)
needToMove_impl this = do
    javaCatchReturn $ do
        Control.Monad.void (WaypointLogHelper.needToMove ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer) (javaCast this))
        when (((jio (GDWaypointBehavior.isTrackingWaypoint this)) || ((jget (this).sensorAction) == (jget ((jio (SensorActionFactory.getInstance))).eVADE))) || ((((jget (this).currentTargetLayerInterfaceP) /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) && ((jio (GDWaypointBehavior.getCurrentTargetDistance this)) >= ((jget (this).longWeaponRange) + (jio (CollidableDestroyableDamageableLayer.getHalfHeight ((jget (this).currentTargetLayerInterfaceP))))))))) $ do
            Control.Monad.void (TimeDelayHelper.setStartTimeTNT ((jget (this).repeatedToLong)))
            javaReturn (True :: Bool)
        (TimeDelayHelper.isTimeTNT ((jget (this).repeatedToLong))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            message <- jpure (("Repeating too long: " ++ (jio (GDWaypointBehavior.getMovementLogicAsString this))))
            Control.Monad.void (ForcedLogUtil.log message (jget (this).associatedAdvancedRTSGameLayer))
        jpure (False)


getMovementLogicAsString :: (JavaObjectClass this_) => this_ -> IO (String)
getMovementLogicAsString object_ = jmethod object_ "getMovementLogicAsString" (\() -> (getMovementLogicAsString_impl (javaCast object_ :: GDWaypointBehavior))) ()

getMovementLogicAsString_super :: (JavaObjectClass this_) => this_ -> IO (String)
getMovementLogicAsString_super object_ = (getMovementLogicAsString_impl (javaCast object_ :: GDWaypointBehavior))

getMovementLogicAsString_impl :: GDWaypointBehavior -> IO (String)
getMovementLogicAsString_impl this = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer "isTrackingWaypoint: ")
        Control.Monad.void (StringMaker.appendboolean stringBuffer (jio (GDWaypointBehavior.isTrackingWaypoint this)))
        Control.Monad.void (StringMaker.append stringBuffer " sensorAction: ")
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).sensorAction)).name))
        Control.Monad.void (StringMaker.append stringBuffer " getCurrentTargetLayerInterface: ")
        Control.Monad.void (StringMaker.append stringBuffer (jio (StringUtil.toString ((jio (StringUtil.getInstance))) (jget (this).currentTargetLayerInterfaceP))))
        readIORef (this).currentTargetLayerInterfaceP >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) $ do
            Control.Monad.void (StringMaker.append stringBuffer " Target Range: ")
            Control.Monad.void (StringMaker.appendint stringBuffer (jio (GDWaypointBehavior.getCurrentTargetDistance this)))
            Control.Monad.void (StringMaker.append stringBuffer " >= ")
            Control.Monad.void (StringMaker.appendint stringBuffer ((jget (this).longWeaponRange) + (jio (CollidableDestroyableDamageableLayer.getHalfHeight ((jget (this).currentTargetLayerInterfaceP))))))
        (StringMaker.toString stringBuffer)


isMovingFromStopped :: (JavaObjectClass this_) => this_ -> IO (Bool)
isMovingFromStopped object_ = jmethod object_ "isMovingFromStopped" (\() -> (isMovingFromStopped_impl (javaCast object_ :: GDWaypointBehavior))) ()

isMovingFromStopped_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isMovingFromStopped_super object_ = (isMovingFromStopped_impl (javaCast object_ :: GDWaypointBehavior))

isMovingFromStopped_impl :: GDWaypointBehavior -> IO (Bool)
isMovingFromStopped_impl this = do
        jpure ((jget (this).movingFromStopped))


setMovingFromStopped :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setMovingFromStopped object_ a1 = jmethod object_ "setMovingFromStopped" (\() -> (setMovingFromStopped_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setMovingFromStopped_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setMovingFromStopped_super object_ a1 = (setMovingFromStopped_impl (javaCast object_ :: GDWaypointBehavior)) a1

setMovingFromStopped_impl :: GDWaypointBehavior -> Bool -> IO (())
setMovingFromStopped_impl this movingFromStopped = do
        jset (this).movingFromStopped (movingFromStopped)
        pure ()


setWaypointPathsList :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setWaypointPathsList object_ a1 = jmethod object_ "setWaypointPathsList" (\() -> (setWaypointPathsList_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setWaypointPathsList_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setWaypointPathsList_super object_ a1 = (setWaypointPathsList_impl (javaCast object_ :: GDWaypointBehavior)) a1

setWaypointPathsList_impl :: GDWaypointBehavior -> BasicArrayList.BasicArrayList -> IO (())
setWaypointPathsList_impl this waypointPathsList = do
        jset (this).waypointPathsListP (waypointPathsList)
        pure ()


getWaypointPathsList :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getWaypointPathsList object_ = jmethod object_ "getWaypointPathsList" (\() -> (getWaypointPathsList_impl (javaCast object_ :: GDWaypointBehavior))) ()

getWaypointPathsList_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getWaypointPathsList_super object_ = (getWaypointPathsList_impl (javaCast object_ :: GDWaypointBehavior))

getWaypointPathsList_impl :: GDWaypointBehavior -> IO (BasicArrayList.BasicArrayList)
getWaypointPathsList_impl this = do
        jpure ((jget (this).waypointPathsListP))


isMoving :: (JavaObjectClass this_) => this_ -> IO (Bool)
isMoving object_ = jmethod object_ "isMoving" (\() -> (isMoving_impl (javaCast object_ :: GDWaypointBehavior))) ()

isMoving_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isMoving_super object_ = (isMoving_impl (javaCast object_ :: GDWaypointBehavior))

isMoving_impl :: GDWaypointBehavior -> IO (Bool)
isMoving_impl this = do
        jpure ((jget (this).moving))


setMoving :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setMoving object_ a1 = jmethod object_ "setMoving" (\() -> (setMoving_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setMoving_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setMoving_super object_ a1 = (setMoving_impl (javaCast object_ :: GDWaypointBehavior)) a1

setMoving_impl :: GDWaypointBehavior -> Bool -> IO (())
setMoving_impl this moving = do
        jset (this).moving (moving)
        pure ()


isTrackingWaypoint :: (JavaObjectClass this_) => this_ -> IO (Bool)
isTrackingWaypoint object_ = jmethod object_ "isTrackingWaypoint" (\() -> (isTrackingWaypoint_impl (javaCast object_ :: GDWaypointBehavior))) ()

isTrackingWaypoint_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isTrackingWaypoint_super object_ = (isTrackingWaypoint_impl (javaCast object_ :: GDWaypointBehavior))

isTrackingWaypoint_impl :: GDWaypointBehavior -> IO (Bool)
isTrackingWaypoint_impl this = do
        jpure ((jget (this).trackingWaypoint))


getPossibleTargetList :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getPossibleTargetList object_ = jmethod object_ "getPossibleTargetList" (\() -> (getPossibleTargetList_impl (javaCast object_ :: GDWaypointBehavior))) ()

getPossibleTargetList_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getPossibleTargetList_super object_ = (getPossibleTargetList_impl (javaCast object_ :: GDWaypointBehavior))

getPossibleTargetList_impl :: GDWaypointBehavior -> IO (BasicArrayList.BasicArrayList)
getPossibleTargetList_impl this = do
        jpure ((jget (this).possibleTargetList))


setLastPathGeographicMapCellPosition :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
setLastPathGeographicMapCellPosition object_ a1 = jmethod object_ "setLastPathGeographicMapCellPosition" (\() -> (setLastPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setLastPathGeographicMapCellPosition_super :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
setLastPathGeographicMapCellPosition_super object_ a1 = (setLastPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior)) a1

setLastPathGeographicMapCellPosition_impl :: GDWaypointBehavior -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
setLastPathGeographicMapCellPosition_impl this lastPathGeographicMapCellPosition = do
        jset (this).lastPathGeographicMapCellPosition (lastPathGeographicMapCellPosition)
        pure ()


getLastPathGeographicMapCellPosition :: (JavaObjectClass this_) => this_ -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getLastPathGeographicMapCellPosition object_ = jmethod object_ "getLastPathGeographicMapCellPosition" (\() -> (getLastPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior))) ()

getLastPathGeographicMapCellPosition_super :: (JavaObjectClass this_) => this_ -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getLastPathGeographicMapCellPosition_super object_ = (getLastPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior))

getLastPathGeographicMapCellPosition_impl :: GDWaypointBehavior -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getLastPathGeographicMapCellPosition_impl this = do
        jpure ((jget (this).lastPathGeographicMapCellPosition))


setCurrentPathGeographicMapCellPosition :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
setCurrentPathGeographicMapCellPosition object_ a1 = jmethod object_ "setCurrentPathGeographicMapCellPosition" (\() -> (setCurrentPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setCurrentPathGeographicMapCellPosition_super :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
setCurrentPathGeographicMapCellPosition_super object_ a1 = (setCurrentPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior)) a1

setCurrentPathGeographicMapCellPosition_impl :: GDWaypointBehavior -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
setCurrentPathGeographicMapCellPosition_impl this currentPathGeographicMapCellPosition = do
        Control.Monad.void (WaypointLogHelper.setCurrentPathGeographicMapCellPosition ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).associatedAdvancedRTSGameLayer))))) (jget (this).associatedAdvancedRTSGameLayer) (jget (this).currentPathGeographicMapCellPosition) currentPathGeographicMapCellPosition)
        jset (this).currentPathGeographicMapCellPosition (currentPathGeographicMapCellPosition)
        pure ()


getCurrentPathGeographicMapCellPosition :: (JavaObjectClass this_) => this_ -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getCurrentPathGeographicMapCellPosition object_ = jmethod object_ "getCurrentPathGeographicMapCellPosition" (\() -> (getCurrentPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior))) ()

getCurrentPathGeographicMapCellPosition_super :: (JavaObjectClass this_) => this_ -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getCurrentPathGeographicMapCellPosition_super object_ = (getCurrentPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior))

getCurrentPathGeographicMapCellPosition_impl :: GDWaypointBehavior -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getCurrentPathGeographicMapCellPosition_impl this = do
        jpure ((jget (this).currentPathGeographicMapCellPosition))


setSensorAction :: (JavaObjectClass this_) => this_ -> SensorAction.SensorAction -> IO (())
setSensorAction object_ a1 = jmethod object_ "setSensorAction" (\() -> (setSensorAction_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setSensorAction_super :: (JavaObjectClass this_) => this_ -> SensorAction.SensorAction -> IO (())
setSensorAction_super object_ a1 = (setSensorAction_impl (javaCast object_ :: GDWaypointBehavior)) a1

setSensorAction_impl :: GDWaypointBehavior -> SensorAction.SensorAction -> IO (())
setSensorAction_impl this sensorAction = do
        jset (this).sensorAction (sensorAction)
        pure ()


getSensorAction :: (JavaObjectClass this_) => this_ -> IO (SensorAction.SensorAction)
getSensorAction object_ = jmethod object_ "getSensorAction" (\() -> (getSensorAction_impl (javaCast object_ :: GDWaypointBehavior))) ()

getSensorAction_super :: (JavaObjectClass this_) => this_ -> IO (SensorAction.SensorAction)
getSensorAction_super object_ = (getSensorAction_impl (javaCast object_ :: GDWaypointBehavior))

getSensorAction_impl :: GDWaypointBehavior -> IO (SensorAction.SensorAction)
getSensorAction_impl this = do
        jpure ((jget (this).sensorAction))


getTargetList :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getTargetList object_ = jmethod object_ "getTargetList" (\() -> (getTargetList_impl (javaCast object_ :: GDWaypointBehavior))) ()

getTargetList_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getTargetList_super object_ = (getTargetList_impl (javaCast object_ :: GDWaypointBehavior))

getTargetList_impl :: GDWaypointBehavior -> IO (BasicArrayList.BasicArrayList)
getTargetList_impl this = do
        jpure ((jget (this).targetListP))


-- throws Exception
setCurrentTargetLayerInterface :: (JavaObjectClass this_) => this_ -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO (())
setCurrentTargetLayerInterface object_ a1 = jmethod object_ "setCurrentTargetLayerInterface" (\() -> (setCurrentTargetLayerInterface_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setCurrentTargetLayerInterface_super :: (JavaObjectClass this_) => this_ -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO (())
setCurrentTargetLayerInterface_super object_ a1 = (setCurrentTargetLayerInterface_impl (javaCast object_ :: GDWaypointBehavior)) a1

setCurrentTargetLayerInterface_impl :: GDWaypointBehavior -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO (())
setCurrentTargetLayerInterface_impl this currentTargetLayerInterface = do
        jset (this).currentTargetLayerInterfaceP (currentTargetLayerInterface)
        readIORef (this).currentTargetLayerInterfaceP >>= \javaGuardValue_ -> if (javaGuardValue_ /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) then do
            assignedValue <- (PathFindingLayerInterface.getCurrentGeographicMapCellPosition (((javaCast (jget (this).currentTargetLayerInterfaceP) :: PathFindingLayerInterface.PathFindingLayerInterface))))
            jset (this).currentTargetGeographicMapCellPosition (assignedValue)
        else do
            jset (this).currentTargetGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)
        pure ()


getCurrentTargetLayerInterface :: (JavaObjectClass this_) => this_ -> IO (CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)
getCurrentTargetLayerInterface object_ = jmethod object_ "getCurrentTargetLayerInterface" (\() -> (getCurrentTargetLayerInterface_impl (javaCast object_ :: GDWaypointBehavior))) ()

getCurrentTargetLayerInterface_super :: (JavaObjectClass this_) => this_ -> IO (CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)
getCurrentTargetLayerInterface_super object_ = (getCurrentTargetLayerInterface_impl (javaCast object_ :: GDWaypointBehavior))

getCurrentTargetLayerInterface_impl :: GDWaypointBehavior -> IO (CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)
getCurrentTargetLayerInterface_impl this = do
        jpure ((jget (this).currentTargetLayerInterfaceP))


setCurrentTargetDistance :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setCurrentTargetDistance object_ a1 = jmethod object_ "setCurrentTargetDistance" (\() -> (setCurrentTargetDistance_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setCurrentTargetDistance_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setCurrentTargetDistance_super object_ a1 = (setCurrentTargetDistance_impl (javaCast object_ :: GDWaypointBehavior)) a1

setCurrentTargetDistance_impl :: GDWaypointBehavior -> Int -> IO (())
setCurrentTargetDistance_impl this currentTargetDistance = do
        jset (this).currentTargetDistance (currentTargetDistance)
        pure ()


getCurrentTargetDistance :: (JavaObjectClass this_) => this_ -> IO (Int)
getCurrentTargetDistance object_ = jmethod object_ "getCurrentTargetDistance" (\() -> (getCurrentTargetDistance_impl (javaCast object_ :: GDWaypointBehavior))) ()

getCurrentTargetDistance_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getCurrentTargetDistance_super object_ = (getCurrentTargetDistance_impl (javaCast object_ :: GDWaypointBehavior))

getCurrentTargetDistance_impl :: GDWaypointBehavior -> IO (Int)
getCurrentTargetDistance_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).currentTargetDistance)) :: Int32) :: Int))


getCompleteTimeDelayHelper :: (JavaObjectClass this_) => this_ -> IO (TimeDelayHelper.TimeDelayHelper)
getCompleteTimeDelayHelper object_ = jmethod object_ "getCompleteTimeDelayHelper" (\() -> (getCompleteTimeDelayHelper_impl (javaCast object_ :: GDWaypointBehavior))) ()

getCompleteTimeDelayHelper_super :: (JavaObjectClass this_) => this_ -> IO (TimeDelayHelper.TimeDelayHelper)
getCompleteTimeDelayHelper_super object_ = (getCompleteTimeDelayHelper_impl (javaCast object_ :: GDWaypointBehavior))

getCompleteTimeDelayHelper_impl :: GDWaypointBehavior -> IO (TimeDelayHelper.TimeDelayHelper)
getCompleteTimeDelayHelper_impl this = do
        jpure ((jget (this).completeTimeDelayHelper))


getCurrentGeographicMapCellHistory :: (JavaObjectClass this_) => this_ -> IO (GeographicMapCellHistory.GeographicMapCellHistory)
getCurrentGeographicMapCellHistory object_ = jmethod object_ "getCurrentGeographicMapCellHistory" (\() -> (getCurrentGeographicMapCellHistory_impl (javaCast object_ :: GDWaypointBehavior))) ()

getCurrentGeographicMapCellHistory_super :: (JavaObjectClass this_) => this_ -> IO (GeographicMapCellHistory.GeographicMapCellHistory)
getCurrentGeographicMapCellHistory_super object_ = (getCurrentGeographicMapCellHistory_impl (javaCast object_ :: GDWaypointBehavior))

getCurrentGeographicMapCellHistory_impl :: GDWaypointBehavior -> IO (GeographicMapCellHistory.GeographicMapCellHistory)
getCurrentGeographicMapCellHistory_impl this = do
        jpure ((jget (this).currentGeographicMapCellHistoryP))


setTrackingWaypoint :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setTrackingWaypoint object_ a1 = jmethod object_ "setTrackingWaypoint" (\() -> (setTrackingWaypoint_impl (javaCast object_ :: GDWaypointBehavior))) () a1

setTrackingWaypoint_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setTrackingWaypoint_super object_ a1 = (setTrackingWaypoint_impl (javaCast object_ :: GDWaypointBehavior)) a1

setTrackingWaypoint_impl :: GDWaypointBehavior -> Bool -> IO (())
setTrackingWaypoint_impl this trackingWaypoint = do
        jset (this).trackingWaypoint (trackingWaypoint)
        pure ()


