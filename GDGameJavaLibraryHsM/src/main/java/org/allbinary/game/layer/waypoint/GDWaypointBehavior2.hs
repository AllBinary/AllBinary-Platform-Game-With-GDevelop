{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
module GDWaypointBehavior2 (module GDWaypointBehavior2, module GDWaypointBehavior) where

import GDWaypointBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, initRange, initRange_super, initRange_impl, isRunning, isRunning_super, isRunning_impl, processTick, processTick_super, processTick_impl, onEnemyMovement, onEnemyMovement_super, onEnemyMovement_impl, processPossibleTarget, processPossibleTarget_super, processPossibleTarget_impl, teleportIfNoProgress, teleportIfNoProgress_super, teleportIfNoProgress_impl, updatePathOnTargetMove, updatePathOnTargetMove_super, updatePathOnTargetMove_impl, setTarget, setTarget_super, setTarget_impl, setTargetWithDistance, setTargetWithDistance_super, setTargetWithDistance_impl, setTargetPath, setTargetPath_super, setTargetPath_impl, setGeographicMapCellHistoryPath, setGeographicMapCellHistoryPath_super, setGeographicMapCellHistoryPath_impl, processWaypoint, processWaypoint_super, processWaypoint_impl, wander, wander_super, wander_impl, visitIfAtMidPoint, visitIfAtMidPoint_super, visitIfAtMidPoint_impl, processTargetList, processTargetList_super, processTargetList_impl, processTargeting, processTargeting_super, processTargeting_impl, updateCurrentPathGeographicMapCellPosition, updateCurrentPathGeographicMapCellPosition_super, updateCurrentPathGeographicMapCellPosition_impl, setWaypointPath, setWaypointPath_super, setWaypointPath_impl, runWaypointPathTask, runWaypointPathTask_super, runWaypointPathTask_impl, removeWaypoint, removeWaypoint_super, removeWaypoint_impl, clearTarget, clearTarget_super, clearTarget_impl, isWaypointListEmptyOrOnlyTargets, isWaypointListEmptyOrOnlyTargets_super, isWaypointListEmptyOrOnlyTargets_impl, isCloseRange, isCloseRange_super, isCloseRange_impl, isInSensorRange, isInSensorRange_super, isInSensorRange_impl, getCurrentTargetingStateString, getCurrentTargetingStateString_super, getCurrentTargetingStateString_impl, addWaypointFromUser, addWaypointFromUser_super, addWaypointFromUser_impl, addBuildingChase, addBuildingChase_super, addBuildingChase_impl, buildingChase, buildingChase_super, buildingChase_impl, getNextUnvisitedPathGeographicMapCellPosition, getNextUnvisitedPathGeographicMapCellPosition_super, getNextUnvisitedPathGeographicMapCellPosition_impl, setNextUnvisitedPathGeographicMapCellPosition, setNextUnvisitedPathGeographicMapCellPosition_super, setNextUnvisitedPathGeographicMapCellPosition_impl, tARGET_DISTANCE, tARGET_LAYER, unitWaypointStrings, layerDistanceUtil, pathFindingThreadPool, targetWithoutSensors, sensorRange, closeRange, progressTimeDelayHelper, nextUnvisitedPathGeographicMapCellPositionP, afterNextUnvisitedPathGeographicMapCellPosition, wanderPathsList, waypointPathRunnable, waitingOnTargetPath, waitingOnWaypointPath, targetWithoutCachedPathLayerInterface, runningWaypointPathList, buildingSteeringVisitor)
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
import qualified WaypointBase -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified BuildingSteeringVisitor -- same package or java.lang
import qualified GeographicMapCellHistory -- same package or java.lang
import qualified Waypoint2LogHelper -- same package or java.lang
import qualified CaptionAnimationHelperBase -- same package or java.lang
import qualified WaypointBehaviorBase -- same package or java.lang
import qualified GDWaypointBehavior -- same package or java.lang
import qualified WaypointLogHelper -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified SimpleGeographicMap -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified AllBinaryTiledLayer -- org.allbinary.game.layer.AllBinaryTiledLayer
import qualified PathFindingLayerInterface -- org.allbinary.game.layer.PathFindingLayerInterface
import qualified SteeringVisitor -- org.allbinary.game.layer.SteeringVisitor
import qualified WaypointPathRunnable -- org.allbinary.game.layer.WaypointPathRunnable
import qualified WaypointPathRunnableBase -- org.allbinary.game.layer.WaypointPathRunnableBase
import qualified CollidableDestroyableDamageableLayer -- org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import qualified UnitWaypointStrings -- org.allbinary.game.layer.unit.UnitWaypointStrings
import qualified TrackingEventHandler -- org.allbinary.game.tracking.TrackingEventHandler
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LayerDistanceUtil -- org.allbinary.math.LayerDistanceUtil
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified SimpleGeographicMapCellPositionFactory -- org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified ThreadPool -- org.allbinary.thread.ThreadPool
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil
import qualified GDWaypointBehavior

default (Int, Int64, Double)

data GDWaypointBehavior2 = GDWaypointBehavior2
    { header_ :: JavaHeader
    , base :: GDWaypointBehavior.GDWaypointBehavior
    , unitWaypointStrings :: IORef (UnitWaypointStrings.UnitWaypointStrings)
    , layerDistanceUtil :: IORef (LayerDistanceUtil.LayerDistanceUtil)
    , pathFindingThreadPool :: IORef (ThreadPool.ThreadPool)
    , targetWithoutSensors :: IORef (Bool)
    , sensorRange :: IORef (Int)
    , closeRange :: IORef (Int)
    , progressTimeDelayHelper :: IORef (TimeDelayHelper.TimeDelayHelper)
    , nextUnvisitedPathGeographicMapCellPositionP :: IORef (GeographicMapCellPosition.GeographicMapCellPosition)
    , afterNextUnvisitedPathGeographicMapCellPosition :: IORef (GeographicMapCellPosition.GeographicMapCellPosition)
    , wanderPathsList :: IORef (BasicArrayList.BasicArrayList)
    , waypointPathRunnable :: IORef (WaypointPathRunnableBase.WaypointPathRunnableBase)
    , waitingOnTargetPath :: IORef (Bool)
    , waitingOnWaypointPath :: IORef (Bool)
    , targetWithoutCachedPathLayerInterface :: IORef (CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)
    , buildingSteeringVisitor :: IORef (BuildingSteeringVisitor.BuildingSteeringVisitor)
    }

instance JavaNull GDWaypointBehavior2 where
    javaNull = javaNullRecord "GDWaypointBehavior2"

instance JavaEquals GDWaypointBehavior2 where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDWaypointBehavior2 where
    (==) = jrecordEquals

instance JavaObjectClass GDWaypointBehavior2 where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.waypoint.GDWaypointBehavior2"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDWaypointBehavior.GDWaypointBehavior) a => JavaFieldOf.JFieldOf n GDWaypointBehavior2 a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (UnitWaypointStrings.UnitWaypointStrings)) => JavaFieldOf.JFieldOf "unitWaypointStrings" GDWaypointBehavior2 a where
    jfieldOf object = object.unitWaypointStrings

instance (a ~ (LayerDistanceUtil.LayerDistanceUtil)) => JavaFieldOf.JFieldOf "layerDistanceUtil" GDWaypointBehavior2 a where
    jfieldOf object = object.layerDistanceUtil

instance (a ~ (ThreadPool.ThreadPool)) => JavaFieldOf.JFieldOf "pathFindingThreadPool" GDWaypointBehavior2 a where
    jfieldOf object = object.pathFindingThreadPool

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "targetWithoutSensors" GDWaypointBehavior2 a where
    jfieldOf object = object.targetWithoutSensors

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sensorRange" GDWaypointBehavior2 a where
    jfieldOf object = object.sensorRange

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "closeRange" GDWaypointBehavior2 a where
    jfieldOf object = object.closeRange

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) => JavaFieldOf.JFieldOf "progressTimeDelayHelper" GDWaypointBehavior2 a where
    jfieldOf object = object.progressTimeDelayHelper

instance (a ~ (GeographicMapCellPosition.GeographicMapCellPosition)) => JavaFieldOf.JFieldOf "nextUnvisitedPathGeographicMapCellPositionP" GDWaypointBehavior2 a where
    jfieldOf object = object.nextUnvisitedPathGeographicMapCellPositionP

instance (a ~ (GeographicMapCellPosition.GeographicMapCellPosition)) => JavaFieldOf.JFieldOf "afterNextUnvisitedPathGeographicMapCellPosition" GDWaypointBehavior2 a where
    jfieldOf object = object.afterNextUnvisitedPathGeographicMapCellPosition

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "wanderPathsList" GDWaypointBehavior2 a where
    jfieldOf object = object.wanderPathsList

instance (a ~ (WaypointPathRunnableBase.WaypointPathRunnableBase)) => JavaFieldOf.JFieldOf "waypointPathRunnable" GDWaypointBehavior2 a where
    jfieldOf object = object.waypointPathRunnable

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "waitingOnTargetPath" GDWaypointBehavior2 a where
    jfieldOf object = object.waitingOnTargetPath

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "waitingOnWaypointPath" GDWaypointBehavior2 a where
    jfieldOf object = object.waitingOnWaypointPath

instance (a ~ (CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)) => JavaFieldOf.JFieldOf "targetWithoutCachedPathLayerInterface" GDWaypointBehavior2 a where
    jfieldOf object = object.targetWithoutCachedPathLayerInterface

instance (a ~ (BuildingSteeringVisitor.BuildingSteeringVisitor)) => JavaFieldOf.JFieldOf "buildingSteeringVisitor" GDWaypointBehavior2 a where
    jfieldOf object = object.buildingSteeringVisitor

tARGET_DISTANCE :: String
tARGET_DISTANCE = "Target Distance"

tARGET_LAYER :: String
tARGET_LAYER = "Target Layer"

runningWaypointPathList :: BasicArrayList.BasicArrayList
{-# NOINLINE runningWaypointPathList #-}
runningWaypointPathList = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_)))

newRecord_ :: IO GDWaypointBehavior2
newRecord_ = do
    base <- GDWaypointBehavior.newRecord_
    let header_ = base.header_
    unitWaypointStrings <- newIORef javaNull
    layerDistanceUtil <- newIORef javaNull
    pathFindingThreadPool <- newIORef javaNull
    targetWithoutSensors <- newIORef False
    sensorRange <- newIORef 0
    closeRange <- newIORef 0
    progressTimeDelayHelper <- newIORef javaNull
    nextUnvisitedPathGeographicMapCellPositionP <- newIORef javaNull
    afterNextUnvisitedPathGeographicMapCellPosition <- newIORef javaNull
    wanderPathsList <- newIORef javaNull
    waypointPathRunnable <- newIORef javaNull
    waitingOnTargetPath <- newIORef False
    waitingOnWaypointPath <- newIORef False
    targetWithoutCachedPathLayerInterface <- newIORef javaNull
    buildingSteeringVisitor <- newIORef javaNull
    let this = GDWaypointBehavior2 header_ base unitWaypointStrings layerDistanceUtil pathFindingThreadPool targetWithoutSensors sensorRange closeRange progressTimeDelayHelper nextUnvisitedPathGeographicMapCellPositionP afterNextUnvisitedPathGeographicMapCellPosition wanderPathsList waypointPathRunnable waitingOnTargetPath waitingOnWaypointPath targetWithoutCachedPathLayerInterface buildingSteeringVisitor
    jregisterLevel header_ this
    jregisterMethod header_ "initRange" (\() -> initRange_impl this)
    jregisterMethod header_ "isRunning" (\() -> isRunning_impl this)
    jregisterMethod header_ "processTick" (\() -> processTick_impl this)
    jregisterMethod header_ "onEnemyMovement" (\() -> onEnemyMovement_impl this)
    jregisterMethod header_ "processPossibleTarget" (\() -> processPossibleTarget_impl this)
    jregisterMethod header_ "teleportIfNoProgress" (\() -> teleportIfNoProgress_impl this)
    jregisterMethod header_ "updatePathOnTargetMove" (\() -> updatePathOnTargetMove_impl this)
    jregisterMethod header_ "setTarget" (\() -> setTarget_impl this)
    jregisterMethod header_ "setTargetWithDistance" (\() -> setTargetWithDistance_impl this)
    jregisterMethod header_ "setTargetPath" (\() -> setTargetPath_impl this)
    jregisterMethod header_ "setGeographicMapCellHistoryPath" (\() -> setGeographicMapCellHistoryPath_impl this)
    jregisterMethod header_ "processWaypoint" (\() -> processWaypoint_impl this)
    jregisterMethod header_ "wander" (\() -> wander_impl this)
    jregisterMethod header_ "visitIfAtMidPoint" (\() -> visitIfAtMidPoint_impl this)
    jregisterMethod header_ "processTargetList" (\() -> processTargetList_impl this)
    jregisterMethod header_ "processTargeting" (\() -> processTargeting_impl this)
    jregisterMethod header_ "updateCurrentPathGeographicMapCellPosition" (\() -> updateCurrentPathGeographicMapCellPosition_impl this)
    jregisterMethod header_ "setWaypointPath" (\() -> setWaypointPath_impl this)
    jregisterMethod header_ "runWaypointPathTask" (\() -> runWaypointPathTask_impl this)
    jregisterMethod header_ "removeWaypoint" (\() -> removeWaypoint_impl this)
    jregisterMethod header_ "clearTarget" (\() -> clearTarget_impl this)
    jregisterMethod header_ "isWaypointListEmptyOrOnlyTargets" (\() -> isWaypointListEmptyOrOnlyTargets_impl this)
    jregisterMethod header_ "isCloseRange" (\() -> isCloseRange_impl this)
    jregisterMethod header_ "isInSensorRange" (\() -> isInSensorRange_impl this)
    jregisterMethod header_ "getCurrentTargetingStateString" (\() -> getCurrentTargetingStateString_impl this)
    jregisterMethod header_ "addWaypointFromUser" (\() -> addWaypointFromUser_impl this)
    jregisterMethod header_ "addBuildingChase" (\() -> addBuildingChase_impl this)
    jregisterMethod header_ "buildingChase" (\() -> buildingChase_impl this)
    jregisterMethod header_ "getNextUnvisitedPathGeographicMapCellPosition" (\() -> getNextUnvisitedPathGeographicMapCellPosition_impl this)
    jregisterMethod header_ "setNextUnvisitedPathGeographicMapCellPosition" (\() -> setNextUnvisitedPathGeographicMapCellPosition_impl this)
    pure this

initFields_ :: GDWaypointBehavior2 -> IO ()
initFields_ this = do
    jset this.unitWaypointStrings =<< (UnitWaypointStrings.getInstance)
    jset this.layerDistanceUtil =<< (LayerDistanceUtil.getInstance)
    jset this.pathFindingThreadPool =<< (PathFindingThreadPool.getInstance)
    jset this.targetWithoutSensors (True)
    jset this.sensorRange (0)
    jset this.closeRange (0)
    jset this.nextUnvisitedPathGeographicMapCellPositionP (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)
    jset this.afterNextUnvisitedPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)
    jset this.targetWithoutCachedPathLayerInterface =<< (CollidableDestroyableDamageableLayer.getNullInstance)
    jset this.buildingSteeringVisitor =<< (BuildingSteeringVisitor.new_1 this)
    pure ()

new_2 :: PathFindingLayerInterface.PathFindingLayerInterface -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO GDWaypointBehavior2
new_2 ownerAdvancedRTSGameLayer fakeWaypoint = do
    this <- newRecord_
    init_2 this ownerAdvancedRTSGameLayer fakeWaypoint
    pure this

init_2 :: GDWaypointBehavior2 -> PathFindingLayerInterface.PathFindingLayerInterface -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> IO ()
init_2 this ownerAdvancedRTSGameLayer fakeWaypoint = do
        GDWaypointBehavior.init_2 this.base (ownerAdvancedRTSGameLayer) (fakeWaypoint)
        initFields_ this
        pure () -- super(...) is in the record above
        assignedValue <- (TimeDelayHelper.new_1 5000)
        jset (this).progressTimeDelayHelper (assignedValue)
        assignedValue <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        jset (this).wanderPathsList (assignedValue)
        assignedValue <- (fmap (\value_ -> javaCast value_ :: WaypointPathRunnableBase.WaypointPathRunnableBase) (WaypointPathRunnable.new_))
        jset (this).waypointPathRunnable (assignedValue)
        pure ()


initRange :: (JavaObjectClass this_) => this_ -> Int -> IO (())
initRange object_ a1 = jmethod object_ "initRange" (\() -> (initRange_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

initRange_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
initRange_super object_ a1 = (initRange_impl (javaCast object_ :: GDWaypointBehavior2)) a1

initRange_impl :: GDWaypointBehavior2 -> Int -> IO (())
initRange_impl this weaponRange = do
        Control.Monad.void (GDWaypointBehavior.initRange_super this.base weaponRange)
        jset (this).closeRange (weaponRange)
        jset (this).sensorRange ((weaponRange * 4))
        Control.Monad.void (Waypoint2LogHelper.initRange ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (jget (this).closeRange) (jget (this).sensorRange))
        pure ()


isRunning :: (JavaObjectClass this_) => this_ -> IO (Bool)
isRunning object_ = jmethod object_ "isRunning" (\() -> (isRunning_impl (javaCast object_ :: GDWaypointBehavior2))) ()

isRunning_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isRunning_super object_ = (isRunning_impl (javaCast object_ :: GDWaypointBehavior2))

isRunning_impl :: GDWaypointBehavior2 -> IO (Bool)
isRunning_impl this = do
    javaCatchReturn $ do
        (WaypointPathRunnableBase.isRunning ((jget (this).waypointPathRunnable))) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


-- throws Exception
processTick :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processTick object_ a1 = jmethod object_ "processTick" (\() -> (processTick_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

processTick_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processTick_super object_ a1 = (processTick_impl (javaCast object_ :: GDWaypointBehavior2)) a1

processTick_impl :: GDWaypointBehavior2 -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processTick_impl this allBinaryLayerManager = do
    javaCatchReturn $ do
        readIORef (this).base.waypointPathsListP >>= \javaGuardValue_ -> when (javaGuardValue_ == GDWaypointBehavior.dEFAULT) $ do
            javaReturn (())
        when (((jget (this).base.currentTargetLayerInterfaceP) /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) && ((jio (GeographicMapCellHistory.getTotalVisited ((jio (GDWaypointBehavior.getCurrentGeographicMapCellHistory this))))) > (jio (GeographicMapCellHistory.getTotalNotVisited ((jio (GDWaypointBehavior.getCurrentGeographicMapCellHistory this))))))) $ do
            Control.Monad.void (GDWaypointBehavior2.updatePathOnTargetMove this (jget ((jget (this).unitWaypointStrings)).vISITED_MOST_OF_THE_PATH))
        (WaypointPathRunnableBase.isRunning ((jget (this).waypointPathRunnable))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            readIORef (this).base.waypointPathsListP >>= \javaGuardValue_ -> if (javaGuardValue_ /= GDWaypointBehavior2.runningWaypointPathList) then do
                Control.Monad.void (WaypointPathRunnableBase.setRunning ((jget (this).waypointPathRunnable)) False)
                readIORef (this).waitingOnTargetPath >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    Control.Monad.void (GDWaypointBehavior2.setTargetPath this)
                else readIORef (this).waitingOnWaypointPath >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    Control.Monad.void (GDWaypointBehavior2.setWaypointPath this (jio (WaypointPathRunnableBase.getTargetLayer ((jget (this).waypointPathRunnable)))))
                else do
                    javaThrow ((JavaException "Exception" "Should not happen"))
            else do
                Control.Monad.void (GDWaypointBehavior2.updatePathOnTargetMove this (jget ((jget (this).unitWaypointStrings)).rETURNING_AS_WAYPOINT_PATH_LIST))
                javaReturn (())
        Control.Monad.void (GDWaypointBehavior2.processTargetList this)
        (WaypointPathRunnableBase.isRunning ((jget (this).waypointPathRunnable))) >>= \javaGuardValue_ -> if (Prelude.not javaGuardValue_) then do
            Control.Monad.void (GDWaypointBehavior2.processWaypoint this)
        else do
            javaReturn (())
        (WaypointPathRunnableBase.isRunning ((jget (this).waypointPathRunnable))) >>= \javaGuardValue_ -> if (Prelude.not javaGuardValue_) then do
            Control.Monad.void (GDWaypointBehavior2.processTargeting this)
        else do
            javaReturn (())
        (WaypointPathRunnableBase.isRunning ((jget (this).waypointPathRunnable))) >>= \javaGuardValue_ -> if (Prelude.not javaGuardValue_) then do
            Control.Monad.void (GDWaypointBehavior2.teleportIfNoProgress this)
        else do
            javaReturn (())
    pure ()


-- throws Exception
onEnemyMovement :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
onEnemyMovement object_ a1 = jmethod object_ "onEnemyMovement" (\() -> (onEnemyMovement_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

onEnemyMovement_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
onEnemyMovement_super object_ a1 = (onEnemyMovement_impl (javaCast object_ :: GDWaypointBehavior2)) a1

onEnemyMovement_impl :: GDWaypointBehavior2 -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
onEnemyMovement_impl this layerInterface = do
        anotherTargetDistance <- (LayerDistanceUtil.getDistance ((jget (this).layerDistanceUtil)) (javaCast (javaCast (jget (this).base.associatedAdvancedRTSGameLayer) :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)) (javaCast (javaCast layerInterface :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)))
        if ((jtoObject layerInterface) == (jtoObject (jget (this).base.currentTargetLayerInterfaceP))) then do
            Control.Monad.void (GDWaypointBehavior.setCurrentTargetDistance this anotherTargetDistance)
        else do
            Control.Monad.void (GDWaypointBehavior2.processPossibleTarget this layerInterface anotherTargetDistance)
        pure ()


-- throws Exception
processPossibleTarget :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> Int -> IO (())
processPossibleTarget object_ a1 a2 = jmethod object_ "processPossibleTarget" (\() -> (processPossibleTarget_impl (javaCast object_ :: GDWaypointBehavior2))) () a1 a2

processPossibleTarget_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> Int -> IO (())
processPossibleTarget_super object_ a1 a2 = (processPossibleTarget_impl (javaCast object_ :: GDWaypointBehavior2)) a1 a2

processPossibleTarget_impl :: GDWaypointBehavior2 -> PathFindingLayerInterface.PathFindingLayerInterface -> Int -> IO (())
processPossibleTarget_impl this layerInterface anotherTargetDistance = do
        isShorterThanCurrentTargetDistance <- jpure (((jio (GDWaypointBehavior.getCurrentTargetDistance this)) > anotherTargetDistance))
        isCurrentTargetDestroyed <- jpure ((((jget (this).base.currentTargetLayerInterfaceP) /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) && (jio (CollidableDestroyableDamageableLayer.isDestroyed ((jget (this).base.currentTargetLayerInterfaceP))))))
        Control.Monad.void (Waypoint2LogHelper.processPossibleTarget ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (javaCast this) layerInterface anotherTargetDistance isShorterThanCurrentTargetDistance isCurrentTargetDestroyed)
        if (((jio (GDWaypointBehavior2.isWaypointListEmptyOrOnlyTargets this)) && (jio (GDWaypointBehavior2.isInSensorRange this (javaCast layerInterface :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer) anotherTargetDistance))) && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed))) then do
            Control.Monad.void (Waypoint2LogHelper.processSetTarget ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (javaCast this) layerInterface anotherTargetDistance)
            Control.Monad.void (GDWaypointBehavior2.setTargetWithDistance this layerInterface anotherTargetDistance)
        else (GDWaypointBehavior2.isCloseRange this (javaCast layerInterface :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer) anotherTargetDistance) >>= \javaGuardValue_ -> when (javaGuardValue_ && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed))) $ do
            Control.Monad.void (Waypoint2LogHelper.processPossibleTargetCloser ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (javaCast this) layerInterface anotherTargetDistance)
            Control.Monad.void (GDWaypointBehavior2.setTargetWithDistance this layerInterface anotherTargetDistance)
        pure ()


-- throws Exception
teleportIfNoProgress :: (JavaObjectClass this_) => this_ -> IO (())
teleportIfNoProgress object_ = jmethod object_ "teleportIfNoProgress" (\() -> (teleportIfNoProgress_impl (javaCast object_ :: GDWaypointBehavior2))) ()

teleportIfNoProgress_super :: (JavaObjectClass this_) => this_ -> IO (())
teleportIfNoProgress_super object_ = (teleportIfNoProgress_impl (javaCast object_ :: GDWaypointBehavior2))

teleportIfNoProgress_impl :: GDWaypointBehavior2 -> IO (())
teleportIfNoProgress_impl this = do
        (GDWaypointBehavior.isTrackingWaypoint this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            (TimeDelayHelper.isTimeTNT ((jget (this).progressTimeDelayHelper))) >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jget (this).nextUnvisitedPathGeographicMapCellPositionP) /= SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)) $ do
                Control.Monad.void (PathFindingLayerInterface.teleportTo ((jget (this).base.associatedAdvancedRTSGameLayer)) (jget (this).nextUnvisitedPathGeographicMapCellPositionP))
            (TimeDelayHelper.isTimeTNT ((jio (GDWaypointBehavior.getCompleteTimeDelayHelper this)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                geographicMapCellPosition <- jpure ((javaCast (jio (BasicArrayList.get ((jio (GeographicMapCellHistory.getTracked ((jget (this).base.currentGeographicMapCellHistoryP))))) ((jio (GeographicMapCellHistory.getSize ((jget (this).base.currentGeographicMapCellHistoryP)))) - 1))) :: GeographicMapCellPosition.GeographicMapCellPosition))
                Control.Monad.void (PathFindingLayerInterface.teleportTo ((jget (this).base.associatedAdvancedRTSGameLayer)) geographicMapCellPosition)
        pure ()


-- throws Exception
updatePathOnTargetMove :: (JavaObjectClass this_) => this_ -> String -> IO (())
updatePathOnTargetMove object_ a1 = jmethod object_ "updatePathOnTargetMove" (\() -> (updatePathOnTargetMove_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

updatePathOnTargetMove_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
updatePathOnTargetMove_super object_ a1 = (updatePathOnTargetMove_impl (javaCast object_ :: GDWaypointBehavior2)) a1

updatePathOnTargetMove_impl :: GDWaypointBehavior2 -> String -> IO (())
updatePathOnTargetMove_impl this reason = do
    javaCatchReturn $ do
        currentTargetLayerInterface <- jpure ((jget (this).base.currentTargetLayerInterfaceP))
        if (currentTargetLayerInterface /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) then do
            geographicMapCellPosition <- (PathFindingLayerInterface.getCurrentGeographicMapCellPosition (((javaCast currentTargetLayerInterface :: PathFindingLayerInterface.PathFindingLayerInterface))))
            when (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) $ do
                javaReturn (())
            readIORef (this).base.currentTargetGeographicMapCellPosition >>= \javaGuardValue_ -> if (javaGuardValue_ /= geographicMapCellPosition) then do
                Control.Monad.void (Waypoint2LogHelper.targetMovedSoRetarget ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer))
                Control.Monad.void (GDWaypointBehavior.setWaypointPathsList this (GDWaypointBehavior.dEFAULT))
                Control.Monad.void (GDWaypointBehavior2.setTarget this (javaCast currentTargetLayerInterface :: PathFindingLayerInterface.PathFindingLayerInterface))
            else do
                pure ()
        else do
            javaThrow ((JavaException "RuntimeException" ""))
    pure ()


-- throws Exception
setTarget :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
setTarget object_ a1 = jmethod object_ "setTarget" (\() -> (setTarget_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

setTarget_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
setTarget_super object_ a1 = (setTarget_impl (javaCast object_ :: GDWaypointBehavior2)) a1

setTarget_impl :: GDWaypointBehavior2 -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
setTarget_impl this layerInterface = do
        anotherTargetDistance <- (LayerDistanceUtil.getDistance ((jget (this).layerDistanceUtil)) (javaCast (jget (this).base.associatedAdvancedRTSGameLayer) :: AllBinaryLayer.AllBinaryLayer) (javaCast layerInterface :: AllBinaryLayer.AllBinaryLayer))
        Control.Monad.void (GDWaypointBehavior2.setTargetWithDistance this layerInterface anotherTargetDistance)
        pure ()


-- throws Exception
setTargetWithDistance :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> Int -> IO (())
setTargetWithDistance object_ a1 a2 = jmethod object_ "setTargetWithDistance" (\() -> (setTargetWithDistance_impl (javaCast object_ :: GDWaypointBehavior2))) () a1 a2

setTargetWithDistance_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> Int -> IO (())
setTargetWithDistance_super object_ a1 a2 = (setTargetWithDistance_impl (javaCast object_ :: GDWaypointBehavior2)) a1 a2

setTargetWithDistance_impl :: GDWaypointBehavior2 -> PathFindingLayerInterface.PathFindingLayerInterface -> Int -> IO (())
setTargetWithDistance_impl this layerInterface anotherTargetDistance = do
    javaCatchReturn $ do
        Control.Monad.void (Waypoint2LogHelper.setTarget ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (javaCast this) layerInterface anotherTargetDistance)
        Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).tARGET) (jget ((jio (BasicColorFactory.getInstance))).gREEN))
        Control.Monad.void (PathFindingLayerInterface.setLoad ((jget (this).base.associatedAdvancedRTSGameLayer)) 0)
        Control.Monad.void (GDWaypointBehavior.setCurrentTargetDistance this anotherTargetDistance)
        Control.Monad.void (GDWaypointBehavior.setCurrentTargetLayerInterface this (javaCast layerInterface :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer))
        Control.Monad.void (GDWaypointBehavior.setTrackingWaypoint this False)
        Control.Monad.void (BasicArrayList.clear ((jget (this).base.targetListP)))
        when ((Prelude.not (jio (GDWaypointBehavior2.isCloseRange this (javaCast layerInterface :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer) anotherTargetDistance))) && (jio (GDWaypointBehavior.canInsertWaypoint this 0 (jget (this).base.currentTargetLayerInterfaceP)))) $ do
            geographicMapCellPosition <- (PathFindingLayerInterface.getCurrentGeographicMapCellPosition ((jget (this).base.associatedAdvancedRTSGameLayer)))
            when (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) $ do
                javaReturn (())
            pathFindingLayerInterface <- jpure (((javaCast (jget (this).base.currentTargetLayerInterfaceP) :: PathFindingLayerInterface.PathFindingLayerInterface)))
            waypoint <- (WaypointBehaviorBase.getWaypoint ((jio (PathFindingLayerInterface.getWaypointBehavior pathFindingLayerInterface))))
            list <- (WaypointBase.getPathsListFromCacheOnly waypoint geographicMapCellPosition)
            Control.Monad.void (GDWaypointBehavior.setWaypointPathsList this list)
            readIORef (this).base.waypointPathsListP >>= \javaGuardValue_ -> if (javaGuardValue_ == (jio (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance)))))) then do
                jset (this).targetWithoutCachedPathLayerInterface ((jget (this).base.currentTargetLayerInterfaceP))
            else (BasicArrayList.size ((jget (this).base.waypointPathsListP))) >>= \javaGuardValue_ -> when (javaGuardValue_ /= 0) $ do
                Control.Monad.void (GDWaypointBehavior2.setTargetPath this)
    pure ()


-- throws Exception
setTargetPath :: (JavaObjectClass this_) => this_ -> IO (())
setTargetPath object_ = jmethod object_ "setTargetPath" (\() -> (setTargetPath_impl (javaCast object_ :: GDWaypointBehavior2))) ()

setTargetPath_super :: (JavaObjectClass this_) => this_ -> IO (())
setTargetPath_super object_ = (setTargetPath_impl (javaCast object_ :: GDWaypointBehavior2))

setTargetPath_impl :: GDWaypointBehavior2 -> IO (())
setTargetPath_impl this = do
    javaCatchReturn $ do
        readIORef (this).base.currentTargetLayerInterfaceP >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) $ do
            (CollidableDestroyableDamageableLayer.isDestroyed ((jget (this).base.currentTargetLayerInterfaceP))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (Waypoint2LogHelper.setTargetPath ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer))
                Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).kILL) (jget ((jio (BasicColorFactory.getInstance))).oRANGE))
                Control.Monad.void (GDWaypointBehavior2.clearTarget this)
                javaReturn (())
            readIORef (this).base.currentTargetLayerInterfaceP >>= \javaGuardValue_ -> when ((jtoObject javaGuardValue_) == (jtoObject (jio (WaypointPathRunnableBase.getTargetLayer ((jget (this).waypointPathRunnable)))))) $ do
                Control.Monad.void (Waypoint2LogHelper.setTargetPathIgnoreNewPath ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (javaCast this))
                Control.Monad.void (GDWaypointBehavior.insertWaypoint this 0 (jget (this).base.currentTargetLayerInterfaceP))
                Control.Monad.void (GDWaypointBehavior.setRandomGeographicMapCellHistory this (jget (this).base.waypointPathsListP))
    pure ()


-- throws Exception
setGeographicMapCellHistoryPath :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setGeographicMapCellHistoryPath object_ a1 = jmethod object_ "setGeographicMapCellHistoryPath" (\() -> (setGeographicMapCellHistoryPath_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

setGeographicMapCellHistoryPath_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setGeographicMapCellHistoryPath_super object_ a1 = (setGeographicMapCellHistoryPath_impl (javaCast object_ :: GDWaypointBehavior2)) a1

setGeographicMapCellHistoryPath_impl :: GDWaypointBehavior2 -> BasicArrayList.BasicArrayList -> IO (())
setGeographicMapCellHistoryPath_impl this geographicMapCellPositionBasicArrayList = do
        Control.Monad.void (GDWaypointBehavior.setCurrentPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION))
        Control.Monad.void (GDWaypointBehavior2.setNextUnvisitedPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION))
        Control.Monad.void (GDWaypointBehavior.setGeographicMapCellHistoryPath_super this.base geographicMapCellPositionBasicArrayList)
        pure ()


-- throws Exception
processWaypoint :: (JavaObjectClass this_) => this_ -> IO (())
processWaypoint object_ = jmethod object_ "processWaypoint" (\() -> (processWaypoint_impl (javaCast object_ :: GDWaypointBehavior2))) ()

processWaypoint_super :: (JavaObjectClass this_) => this_ -> IO (())
processWaypoint_super object_ = (processWaypoint_impl (javaCast object_ :: GDWaypointBehavior2))

processWaypoint_impl :: GDWaypointBehavior2 -> IO (())
processWaypoint_impl this = do
    javaCatchReturn $ do
        size <- (BasicArrayList.size ((jget (this).base.targetListP)))
        when (size > 0) $ do
            targetLayer <- jpure ((javaCast (jio (BasicArrayList.get ((jget (this).base.targetListP)) 0)) :: PathFindingLayerInterface.PathFindingLayerInterface))
            Control.Monad.void (Waypoint2LogHelper.processWaypoint ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (javaCast this) targetLayer size)
            (PathFindingLayerInterface.isDestroyed targetLayer) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).wAYPOINT_DESTROYED_SHORT) (jget ((jio (BasicColorFactory.getInstance))).yELLOW))
                Control.Monad.void (GDWaypointBehavior2.removeWaypoint this targetLayer (jget ((jget (this).unitWaypointStrings)).wAYPOINT_DESTROYED))
            else do
                geographicMapCellPosition <- (PathFindingLayerInterface.getCurrentGeographicMapCellPosition ((jget (this).base.associatedAdvancedRTSGameLayer)))
                when (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) $ do
                    javaReturn (())
                (GDWaypointBehavior.isTrackingWaypoint this) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    Control.Monad.void (Waypoint2LogHelper.processWaypointTracked ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (javaCast this))
                    (GDWaypointBehavior2.visitIfAtMidPoint this geographicMapCellPosition) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        Control.Monad.void (Waypoint2LogHelper.processWaypointTrackedVisit ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) geographicMapCellPosition)
                    (GeographicMapCellHistory.isAllVisited2 ((jget (this).base.currentGeographicMapCellHistoryP))) >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jget (this).base.currentTargetLayerInterfaceP) /= (jio (CollidableDestroyableDamageableLayer.getNullInstance)))) $ do
                        oldWaypointLayer <- jpure ((javaCast (jget (this).base.currentTargetLayerInterfaceP) :: PathFindingLayerInterface.PathFindingLayerInterface))
                        Control.Monad.void (WaypointBase.visit ((jio (WaypointBehaviorBase.getWaypoint ((jio (PathFindingLayerInterface.getWaypointBehavior oldWaypointLayer)))))) (jget (this).base.associatedAdvancedRTSGameLayer))
                        Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).aLL_VISITED_SHORT) (jget ((jio (BasicColorFactory.getInstance))).gREEN))
                        Control.Monad.void (GDWaypointBehavior2.updatePathOnTargetMove this (jget ((jget (this).unitWaypointStrings))._ALL_VISITED_SHORT))
                else when (((jget (this).base.currentTargetLayerInterfaceP) == (jio (CollidableDestroyableDamageableLayer.getNullInstance))) || (jget (JavaFieldOf.jfieldOf @"waypointOverridesAttacking" (this)))) $ do
                    list <- (WaypointBase.getPathsListFromCacheOnly ((jio (WaypointBehaviorBase.getWaypoint ((jio (PathFindingLayerInterface.getWaypointBehavior targetLayer)))))) geographicMapCellPosition)
                    Control.Monad.void (GDWaypointBehavior.setWaypointPathsList this list)
                    readIORef (this).base.waypointPathsListP >>= \javaGuardValue_ -> when (javaGuardValue_ == (jio (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance)))))) $ do
                        jset (this).waitingOnWaypointPath (True)
                        Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).tHINKING) (jget ((jio (BasicColorFactory.getInstance))).gREEN))
                        Control.Monad.void (GDWaypointBehavior2.runWaypointPathTask this targetLayer)
                        javaReturn (())
                    Control.Monad.void (GDWaypointBehavior2.setWaypointPath this targetLayer)
    pure ()


-- throws Exception
wander :: (JavaObjectClass this_) => this_ -> IO (())
wander object_ = jmethod object_ "wander" (\() -> (wander_impl (javaCast object_ :: GDWaypointBehavior2))) ()

wander_super :: (JavaObjectClass this_) => this_ -> IO (())
wander_super object_ = (wander_impl (javaCast object_ :: GDWaypointBehavior2))

wander_impl :: GDWaypointBehavior2 -> IO (())
wander_impl this = do
        (GeographicMapCellHistory.isAllVisited2 ((jget (this).base.currentGeographicMapCellHistoryP))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (Waypoint2LogHelper.wander ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer))
            Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).wANDERING) (jget ((jio (BasicColorFactory.getInstance))).rED))
            Control.Monad.void (BasicArrayList.clear ((jget (this).wanderPathsList)))
            Control.Monad.void (BasicArrayList.add ((jget (this).wanderPathsList)) (jio (PathFindingLayerInterface.getSurroundingGeographicMapCellPositionList ((jget (this).base.associatedAdvancedRTSGameLayer)))))
            Control.Monad.void (GDWaypointBehavior.setRandomGeographicMapCellHistory this (jget (this).wanderPathsList))
        Control.Monad.void (GDWaypointBehavior2.visitIfAtMidPoint this (jio (GDWaypointBehavior.getCurrentPathGeographicMapCellPosition this)))
        Control.Monad.void (GDWaypointBehavior2.updateCurrentPathGeographicMapCellPosition this)
        Control.Monad.void (PathFindingLayerInterface.trackTo ((jget (this).base.associatedAdvancedRTSGameLayer)) (jget ((jget (this).unitWaypointStrings)).nEXT_PATH_NODE))
        pure ()


visitIfAtMidPoint :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (Bool)
visitIfAtMidPoint object_ a1 = jmethod object_ "visitIfAtMidPoint" (\() -> (visitIfAtMidPoint_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

visitIfAtMidPoint_super :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (Bool)
visitIfAtMidPoint_super object_ a1 = (visitIfAtMidPoint_impl (javaCast object_ :: GDWaypointBehavior2)) a1

visitIfAtMidPoint_impl :: GDWaypointBehavior2 -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (Bool)
visitIfAtMidPoint_impl this geographicMapCellPosition = do
    javaCatchReturn $ do
        unitLayer <- jpure ((javaCast (jget (this).base.associatedAdvancedRTSGameLayer) :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer))
        when ((geographicMapCellPosition /= SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) && ((jget (this).nextUnvisitedPathGeographicMapCellPositionP) == geographicMapCellPosition)) $ do
            point <- (GeographicMapCellPosition.getMidPoint geographicMapCellPosition)
            afterNextPoint <- (GeographicMapCellPosition.getMidPoint ((jget (this).afterNextUnvisitedPathGeographicMapCellPosition)))
            beyondMidPoint <- newIORef =<< jpure (True :: Bool)
            (GeographicMapCellPosition.getColumn geographicMapCellPosition) >>= \javaGuardValue_ -> if (javaGuardValue_ == (jio (GeographicMapCellPosition.getColumn ((jget (this).afterNextUnvisitedPathGeographicMapCellPosition))))) then do
                pure ()
            else (GPoint.getX point) >>= \javaGuardValue_ -> if (javaGuardValue_ < (jio (GPoint.getX afterNextPoint))) then do
                when (((jio (CollidableDestroyableDamageableLayer.getXP unitLayer)) + (jio (CollidableDestroyableDamageableLayer.getHalfWidth unitLayer))) < (jio (GPoint.getX point))) $ do
                    jset beyondMidPoint (False)
            else do
                when (((jio (CollidableDestroyableDamageableLayer.getXP unitLayer)) + (jio (CollidableDestroyableDamageableLayer.getHalfWidth unitLayer))) > (jio (GPoint.getX point))) $ do
                    jset beyondMidPoint (False)
            (GeographicMapCellPosition.getRow geographicMapCellPosition) >>= \javaGuardValue_ -> if (javaGuardValue_ == (jio (GeographicMapCellPosition.getRow ((jget (this).afterNextUnvisitedPathGeographicMapCellPosition))))) then do
                pure ()
            else (GPoint.getY point) >>= \javaGuardValue_ -> if (javaGuardValue_ < (jio (GPoint.getY afterNextPoint))) then do
                when (((jio (CollidableDestroyableDamageableLayer.getYP unitLayer)) + (jio (CollidableDestroyableDamageableLayer.getHalfHeight unitLayer))) < (jio (GPoint.getY point))) $ do
                    jset beyondMidPoint (False)
            else do
                when (((jio (CollidableDestroyableDamageableLayer.getYP unitLayer)) + (jio (CollidableDestroyableDamageableLayer.getHalfHeight unitLayer))) > (jio (GPoint.getY point))) $ do
                    jset beyondMidPoint (False)
            readIORef beyondMidPoint >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn =<< (GeographicMapCellHistory.visit ((jget (this).base.currentGeographicMapCellHistoryP)) geographicMapCellPosition)
        jpure (False)


-- throws Exception
processTargetList :: (JavaObjectClass this_) => this_ -> IO (())
processTargetList object_ = jmethod object_ "processTargetList" (\() -> (processTargetList_impl (javaCast object_ :: GDWaypointBehavior2))) ()

processTargetList_super :: (JavaObjectClass this_) => this_ -> IO (())
processTargetList_super object_ = (processTargetList_impl (javaCast object_ :: GDWaypointBehavior2))

processTargetList_impl :: GDWaypointBehavior2 -> IO (())
processTargetList_impl this = do
        forM_ [((jio (BasicArrayList.size ((jio (GDWaypointBehavior.getPossibleTargetList this))))) - 1), ((jio (BasicArrayList.size ((jio (GDWaypointBehavior.getPossibleTargetList this))))) - 1) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
            layerInterface <- jpure ((javaCast (jio (BasicArrayList.get ((jio (GDWaypointBehavior.getPossibleTargetList this))) index)) :: PathFindingLayerInterface.PathFindingLayerInterface))
            (PathFindingLayerInterface.isDestroyed layerInterface) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (BasicArrayList.remove ((jio (GDWaypointBehavior.getPossibleTargetList this))) layerInterface)
            else do
                Control.Monad.void (GDWaypointBehavior2.onEnemyMovement this layerInterface)
        readIORef (this).targetWithoutCachedPathLayerInterface >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) $ do
            jset (this).waitingOnTargetPath (True)
            Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).tHINKING_ABOUT_TARGET) (jget ((jio (BasicColorFactory.getInstance))).gREEN))
            Control.Monad.void (GDWaypointBehavior2.runWaypointPathTask this (javaCast (jget (this).base.currentTargetLayerInterfaceP) :: PathFindingLayerInterface.PathFindingLayerInterface))
            assignedValue <- (CollidableDestroyableDamageableLayer.getNullInstance)
            jset (this).targetWithoutCachedPathLayerInterface (assignedValue)
        Control.Monad.void (BasicArrayList.clear ((jio (GDWaypointBehavior.getPossibleTargetList this))))
        pure ()


-- throws Exception
processTargeting :: (JavaObjectClass this_) => this_ -> IO (())
processTargeting object_ = jmethod object_ "processTargeting" (\() -> (processTargeting_impl (javaCast object_ :: GDWaypointBehavior2))) ()

processTargeting_super :: (JavaObjectClass this_) => this_ -> IO (())
processTargeting_super object_ = (processTargeting_impl (javaCast object_ :: GDWaypointBehavior2))

processTargeting_impl :: GDWaypointBehavior2 -> IO (())
processTargeting_impl this = do
    javaCatchReturn $ do
        if (((jget (this).base.currentTargetLayerInterfaceP) /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) && ((((jio (GDWaypointBehavior2.isInSensorRange this (jget (this).base.currentTargetLayerInterfaceP) (jio (GDWaypointBehavior.getCurrentTargetDistance this)))) || (jio (GDWaypointBehavior.isTrackingWaypoint this))) || (jget (this).targetWithoutSensors)))) then do
            (CollidableDestroyableDamageableLayer.isDestroyed ((jget (this).base.currentTargetLayerInterfaceP))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (Waypoint2LogHelper.targetDestroyed ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer))
                Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).kILL) (jget ((jio (BasicColorFactory.getInstance))).oRANGE))
                Control.Monad.void (GDWaypointBehavior2.clearTarget this)
                javaReturn (())
            dx <- newIORef =<< jpure (0 :: Int)
            dy <- newIORef =<< jpure (0 :: Int)
            associatedAdvancedRTSGameLayer2 <- jpure ((javaCast (jget (this).base.associatedAdvancedRTSGameLayer) :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer))
            (GDWaypointBehavior.isTrackingWaypoint this) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (GDWaypointBehavior2.updateCurrentPathGeographicMapCellPosition this)
                point <- (GeographicMapCellPosition.getMidPoint ((jget (this).nextUnvisitedPathGeographicMapCellPositionP)))
                geographicMapCompositeInterface <- jpure ((javaCast (jget (associatedAdvancedRTSGameLayer2).allBinaryGameLayerManagerP) :: GeographicMapCompositeInterface.GeographicMapCompositeInterface))
                geographicMapInterface <- jpure ((jindex ((jio (GeographicMapCompositeInterface.getGeographicMapInterface geographicMapCompositeInterface))) (0)))
                tiledLayer <- (BasicGeographicMap.getAllBinaryTiledLayer geographicMapInterface)
                jset dx (((((jio (CollidableDestroyableDamageableLayer.getXP associatedAdvancedRTSGameLayer2)) + (jio (CollidableDestroyableDamageableLayer.getHalfWidth associatedAdvancedRTSGameLayer2))) - (jio (GPoint.getX point))) + (jio (AllBinaryTiledLayer.getXP tiledLayer))))
                jset dy (((((jio (CollidableDestroyableDamageableLayer.getYP associatedAdvancedRTSGameLayer2)) + (jio (CollidableDestroyableDamageableLayer.getHalfHeight associatedAdvancedRTSGameLayer2))) - (jio (GPoint.getY point))) + (jio (AllBinaryTiledLayer.getYP tiledLayer))))
                Control.Monad.void (Waypoint2LogHelper.processTargeting ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (jget dx) (jget dy))
            else do
                Control.Monad.void (Waypoint2LogHelper.processTargetingNonWayPoint ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (jget dx) (jget dy))
                jset dx (((((jio (CollidableDestroyableDamageableLayer.getXP associatedAdvancedRTSGameLayer2)) + (jio (CollidableDestroyableDamageableLayer.getHalfWidth associatedAdvancedRTSGameLayer2)))) - (((jio (CollidableDestroyableDamageableLayer.getXP ((jget (this).base.currentTargetLayerInterfaceP)))) + (jio (CollidableDestroyableDamageableLayer.getHalfWidth ((jget (this).base.currentTargetLayerInterfaceP))))))))
                jset dy (((((jio (CollidableDestroyableDamageableLayer.getYP associatedAdvancedRTSGameLayer2)) + (jio (CollidableDestroyableDamageableLayer.getHalfHeight associatedAdvancedRTSGameLayer2)))) - (((jio (CollidableDestroyableDamageableLayer.getYP ((jget (this).base.currentTargetLayerInterfaceP)))) + (jio (CollidableDestroyableDamageableLayer.getHalfHeight ((jget (this).base.currentTargetLayerInterfaceP))))))))
            Control.Monad.void (PathFindingLayerInterface.trackToDXY ((jget (this).base.associatedAdvancedRTSGameLayer)) (jget dx) (jget dy))
        else do
            (PathFindingLayerInterface.isShowMoreCaptionStates ((jget (this).base.associatedAdvancedRTSGameLayer))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).sTOP) (jget ((jio (BasicColorFactory.getInstance))).yELLOW))
            Control.Monad.void (PathFindingLayerInterface.allStop ((jget (this).base.associatedAdvancedRTSGameLayer)))
    pure ()


-- throws Exception
updateCurrentPathGeographicMapCellPosition :: (JavaObjectClass this_) => this_ -> IO (())
updateCurrentPathGeographicMapCellPosition object_ = jmethod object_ "updateCurrentPathGeographicMapCellPosition" (\() -> (updateCurrentPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior2))) ()

updateCurrentPathGeographicMapCellPosition_super :: (JavaObjectClass this_) => this_ -> IO (())
updateCurrentPathGeographicMapCellPosition_super object_ = (updateCurrentPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior2))

updateCurrentPathGeographicMapCellPosition_impl :: GDWaypointBehavior2 -> IO (())
updateCurrentPathGeographicMapCellPosition_impl this = do
        Control.Monad.void (GDWaypointBehavior.setLastPathGeographicMapCellPosition this (jio (GDWaypointBehavior.getCurrentPathGeographicMapCellPosition this)))
        Control.Monad.void (GDWaypointBehavior.setCurrentPathGeographicMapCellPosition this (jio (PathFindingLayerInterface.getCurrentGeographicMapCellPosition ((jget (this).base.associatedAdvancedRTSGameLayer)))))
        Control.Monad.void (GDWaypointBehavior2.setNextUnvisitedPathGeographicMapCellPosition this (jio (GeographicMapCellHistory.getFirstUnvisited ((jget (this).base.currentGeographicMapCellHistoryP)))))
        assignedValue <- (GeographicMapCellHistory.getAfterIfNotLast ((jget (this).base.currentGeographicMapCellHistoryP)) (jget (this).nextUnvisitedPathGeographicMapCellPositionP))
        jset (this).afterNextUnvisitedPathGeographicMapCellPosition (assignedValue)
        (GDWaypointBehavior.getCurrentPathGeographicMapCellPosition this) >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget (this).nextUnvisitedPathGeographicMapCellPositionP)) $ do
            Control.Monad.void (TimeDelayHelper.setStartTimeTNT ((jget (this).progressTimeDelayHelper)))
        pure ()


-- throws Exception
setWaypointPath :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
setWaypointPath object_ a1 = jmethod object_ "setWaypointPath" (\() -> (setWaypointPath_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

setWaypointPath_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
setWaypointPath_super object_ a1 = (setWaypointPath_impl (javaCast object_ :: GDWaypointBehavior2)) a1

setWaypointPath_impl :: GDWaypointBehavior2 -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
setWaypointPath_impl this waypointLayer = do
        (BasicArrayList.size ((jget (this).base.waypointPathsListP))) >>= \javaGuardValue_ -> if (javaGuardValue_ /= 0) then do
            Control.Monad.void (GDWaypointBehavior.setCurrentTargetLayerInterface this (javaCast waypointLayer :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer))
            Control.Monad.void (GDWaypointBehavior.setCurrentTargetDistance this (2147483647 :: Int))
            Control.Monad.void (GDWaypointBehavior.setRandomGeographicMapCellHistory this (jget (this).base.waypointPathsListP))
        else do
            Control.Monad.void (WaypointBase.visit ((jio (WaypointBehaviorBase.getWaypoint ((jio (PathFindingLayerInterface.getWaypointBehavior waypointLayer)))))) (jget (this).base.associatedAdvancedRTSGameLayer))
            Control.Monad.void (CaptionAnimationHelperBase.update ((jio (PathFindingLayerInterface.getCaptionAnimationHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget ((jget (this).unitWaypointStrings)).aLREADY_THERE_SHORT) (jget ((jio (BasicColorFactory.getInstance))).yELLOW))
            Control.Monad.void (GDWaypointBehavior2.updatePathOnTargetMove this (jget ((jget (this).unitWaypointStrings))._ALREADY_THERE_SHORT))
        pure ()


-- throws Exception
runWaypointPathTask :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
runWaypointPathTask object_ a1 = jmethod object_ "runWaypointPathTask" (\() -> (runWaypointPathTask_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

runWaypointPathTask_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
runWaypointPathTask_super object_ a1 = (runWaypointPathTask_impl (javaCast object_ :: GDWaypointBehavior2)) a1

runWaypointPathTask_impl :: GDWaypointBehavior2 -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
runWaypointPathTask_impl this waypointLayer = do
        Control.Monad.void (GDWaypointBehavior.setWaypointPathsList this (GDWaypointBehavior2.runningWaypointPathList))
        (WaypointPathRunnableBase.isRunning ((jget (this).waypointPathRunnable))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaThrow ((JavaException "Exception" "Should never be running here"))
        Control.Monad.void (WaypointPathRunnableBase.setRunning ((jget (this).waypointPathRunnable)) True)
        Control.Monad.void (WaypointPathRunnableBase.setUnitLayer ((jget (this).waypointPathRunnable)) (jget (this).base.associatedAdvancedRTSGameLayer))
        Control.Monad.void (WaypointPathRunnableBase.setTargetLayer ((jget (this).waypointPathRunnable)) waypointLayer)
        Control.Monad.void (ThreadPool.runTaskWithPriority ((jget (this).pathFindingThreadPool)) (javaCast (jget (this).waypointPathRunnable)))
        pure ()


-- throws Exception
removeWaypoint :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> String -> IO (())
removeWaypoint object_ a1 a2 = jmethod object_ "removeWaypoint" (\() -> (removeWaypoint_impl (javaCast object_ :: GDWaypointBehavior2))) () a1 a2

removeWaypoint_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> String -> IO (())
removeWaypoint_super object_ a1 a2 = (removeWaypoint_impl (javaCast object_ :: GDWaypointBehavior2)) a1 a2

removeWaypoint_impl :: GDWaypointBehavior2 -> PathFindingLayerInterface.PathFindingLayerInterface -> String -> IO (())
removeWaypoint_impl this waypointLayer reason = do
        Control.Monad.void (Waypoint2LogHelper.removeWaypoint ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (javaCast this) waypointLayer reason)
        Control.Monad.void (BasicArrayList.remove ((jget (this).base.targetListP)) waypointLayer)
        Control.Monad.void (Waypoint2LogHelper.removeWaypointList ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (javaCast this) (jget (this).base.targetListP))
        readIORef (this).base.currentTargetLayerInterfaceP >>= \javaGuardValue_ -> when ((jtoObject javaGuardValue_) == (jtoObject waypointLayer)) $ do
            Control.Monad.void (Waypoint2LogHelper.removeWaypointClear ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer))
            Control.Monad.void (GDWaypointBehavior2.clearTarget this)
        pure ()


-- throws Exception
clearTarget :: (JavaObjectClass this_) => this_ -> IO (())
clearTarget object_ = jmethod object_ "clearTarget" (\() -> (clearTarget_impl (javaCast object_ :: GDWaypointBehavior2))) ()

clearTarget_super :: (JavaObjectClass this_) => this_ -> IO (())
clearTarget_super object_ = (clearTarget_impl (javaCast object_ :: GDWaypointBehavior2))

clearTarget_impl :: GDWaypointBehavior2 -> IO (())
clearTarget_impl this = do
        Control.Monad.void (Waypoint2LogHelper.clearTarget ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer))
        Control.Monad.void (GDWaypointBehavior.setCurrentTargetLayerInterface this (jio (CollidableDestroyableDamageableLayer.getNullInstance)))
        Control.Monad.void (GDWaypointBehavior.setTrackingWaypoint this False)
        Control.Monad.void (GDWaypointBehavior.setCurrentTargetDistance this (2147483647 :: Int))
        Control.Monad.void (TrackingEventHandler.fireEvent ((jio (TrackingEventHandler.getInstance))) (javaCast (jio (PathFindingLayerInterface.getTrackingEvent ((jget (this).base.associatedAdvancedRTSGameLayer))))))
        pure ()


isWaypointListEmptyOrOnlyTargets :: (JavaObjectClass this_) => this_ -> IO (Bool)
isWaypointListEmptyOrOnlyTargets object_ = jmethod object_ "isWaypointListEmptyOrOnlyTargets" (\() -> (isWaypointListEmptyOrOnlyTargets_impl (javaCast object_ :: GDWaypointBehavior2))) ()

isWaypointListEmptyOrOnlyTargets_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isWaypointListEmptyOrOnlyTargets_super object_ = (isWaypointListEmptyOrOnlyTargets_impl (javaCast object_ :: GDWaypointBehavior2))

isWaypointListEmptyOrOnlyTargets_impl :: GDWaypointBehavior2 -> IO (Bool)
isWaypointListEmptyOrOnlyTargets_impl this = do
    javaCatchReturn $ do
        list <- jpure ((jget (this).base.targetListP))
        (BasicArrayList.size list) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn (True :: Bool)
        forM_ [((jio (BasicArrayList.size list)) - 1), ((jio (BasicArrayList.size list)) - 1) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
            layerInterface <- jpure ((javaCast (jio (BasicArrayList.get list index)) :: PathFindingLayerInterface.PathFindingLayerInterface))
            (PathFindingLayerInterface.isWaypointListEmptyOrOnlyTargets layerInterface) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (False :: Bool)
        jpure (True)


isCloseRange :: (JavaObjectClass this_) => this_ -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> Int -> IO (Bool)
isCloseRange object_ a1 a2 = jmethod object_ "isCloseRange" (\() -> (isCloseRange_impl (javaCast object_ :: GDWaypointBehavior2))) () a1 a2

isCloseRange_super :: (JavaObjectClass this_) => this_ -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> Int -> IO (Bool)
isCloseRange_super object_ a1 a2 = (isCloseRange_impl (javaCast object_ :: GDWaypointBehavior2)) a1 a2

isCloseRange_impl :: GDWaypointBehavior2 -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> Int -> IO (Bool)
isCloseRange_impl this layerInterface targetDistance = do
        jpure ((targetDistance < ((jget (this).closeRange) + (jio (CollidableDestroyableDamageableLayer.getHalfHeight layerInterface)))))


isInSensorRange :: (JavaObjectClass this_) => this_ -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> Int -> IO (Bool)
isInSensorRange object_ a1 a2 = jmethod object_ "isInSensorRange" (\() -> (isInSensorRange_impl (javaCast object_ :: GDWaypointBehavior2))) () a1 a2

isInSensorRange_super :: (JavaObjectClass this_) => this_ -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> Int -> IO (Bool)
isInSensorRange_super object_ a1 a2 = (isInSensorRange_impl (javaCast object_ :: GDWaypointBehavior2)) a1 a2

isInSensorRange_impl :: GDWaypointBehavior2 -> CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer -> Int -> IO (Bool)
isInSensorRange_impl this layerInterface targetDistance = do
        jpure ((targetDistance < ((jget (this).sensorRange) + (jio (CollidableDestroyableDamageableLayer.getHalfHeight layerInterface)))))


getCurrentTargetingStateString :: (JavaObjectClass this_) => this_ -> IO (String)
getCurrentTargetingStateString object_ = jmethod object_ "getCurrentTargetingStateString" (\() -> (getCurrentTargetingStateString_impl (javaCast object_ :: GDWaypointBehavior2))) ()

getCurrentTargetingStateString_super :: (JavaObjectClass this_) => this_ -> IO (String)
getCurrentTargetingStateString_super object_ = (getCurrentTargetingStateString_impl (javaCast object_ :: GDWaypointBehavior2))

getCurrentTargetingStateString_impl :: GDWaypointBehavior2 -> IO (String)
getCurrentTargetingStateString_impl this = do
        stringBuffer <- (StringMaker.new_)
        readIORef (this).base.currentTargetLayerInterfaceP >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jio (CollidableDestroyableDamageableLayer.getNullInstance))) $ do
            Control.Monad.void (StringMaker.append stringBuffer (GDWaypointBehavior2.tARGET_LAYER))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (CommonSeps.getInstance))).sPACE))
            Control.Monad.void (StringMaker.append stringBuffer (jio (CollidableDestroyableDamageableLayer.getName ((jget (this).base.currentTargetLayerInterfaceP)))))
            Control.Monad.void (StringMaker.append stringBuffer " with")
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (CommonSeps.getInstance))).sPACE))
            Control.Monad.void (StringMaker.append stringBuffer (GDWaypointBehavior2.tARGET_DISTANCE))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (CommonSeps.getInstance))).sPACE))
            Control.Monad.void (StringMaker.appendint stringBuffer (jio (GDWaypointBehavior.getCurrentTargetDistance this)))
        (StringMaker.toString stringBuffer)


-- throws Exception
addWaypointFromUser :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
addWaypointFromUser object_ a1 = jmethod object_ "addWaypointFromUser" (\() -> (addWaypointFromUser_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

addWaypointFromUser_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
addWaypointFromUser_super object_ a1 = (addWaypointFromUser_impl (javaCast object_ :: GDWaypointBehavior2)) a1

addWaypointFromUser_impl :: GDWaypointBehavior2 -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
addWaypointFromUser_impl this advancedRTSGameLayer = do
        (PathFindingLayerInterface.isDestroyed advancedRTSGameLayer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaThrow ((JavaException "Exception" ("Trying to add a dead: " ++ jconcatObject PathFindingLayerInterface.toString advancedRTSGameLayer)))
        Control.Monad.void (Waypoint2LogHelper.addWaypointFromUser ((jio (PathFindingLayerInterface.getWaypoint2LogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) advancedRTSGameLayer)
        Control.Monad.void (BasicArrayList.clear ((jget (this).base.targetListP)))
        Control.Monad.void (BasicArrayList.add ((jget (this).base.targetListP)) advancedRTSGameLayer)
        Control.Monad.void (GDWaypointBehavior2.clearTarget this)
        pure ()


-- throws Exception
addBuildingChase :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
addBuildingChase object_ a1 a2 = jmethod object_ "addBuildingChase" (\() -> (addBuildingChase_impl (javaCast object_ :: GDWaypointBehavior2))) () a1 a2

addBuildingChase_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
addBuildingChase_super object_ a1 a2 = (addBuildingChase_impl (javaCast object_ :: GDWaypointBehavior2)) a1 a2

addBuildingChase_impl :: GDWaypointBehavior2 -> AllBinaryLayer.AllBinaryLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
addBuildingChase_impl this allbinaryLayer cellPosition = do
        (BasicArrayList.contains ((jio (BuildingSteeringVisitor.getList ((jget (this).buildingSteeringVisitor))))) allbinaryLayer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (BasicArrayList.add ((jio (BuildingSteeringVisitor.getList ((jget (this).buildingSteeringVisitor))))) allbinaryLayer)
            Control.Monad.void (BasicArrayList.add ((jio (BuildingSteeringVisitor.getPositionList ((jget (this).buildingSteeringVisitor))))) cellPosition)
        (BasicArrayList.contains ((jio (GDWaypointBehavior.getSteeringVisitorList this))) (jget (this).buildingSteeringVisitor)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (BasicArrayList.add ((jio (GDWaypointBehavior.getSteeringVisitorList this))) (jget (this).buildingSteeringVisitor))
        pure ()


-- throws Exception
buildingChase :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (Bool)
buildingChase object_ a1 a2 = jmethod object_ "buildingChase" (\() -> (buildingChase_impl (javaCast object_ :: GDWaypointBehavior2))) () a1 a2

buildingChase_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (Bool)
buildingChase_super object_ a1 a2 = (buildingChase_impl (javaCast object_ :: GDWaypointBehavior2)) a1 a2

buildingChase_impl :: GDWaypointBehavior2 -> AllBinaryLayer.AllBinaryLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (Bool)
buildingChase_impl this allbinaryLayer cellPosition = do
        (PathFindingLayerInterface.buildingChase ((jget (this).base.associatedAdvancedRTSGameLayer)) allbinaryLayer cellPosition)


getNextUnvisitedPathGeographicMapCellPosition :: (JavaObjectClass this_) => this_ -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getNextUnvisitedPathGeographicMapCellPosition object_ = jmethod object_ "getNextUnvisitedPathGeographicMapCellPosition" (\() -> (getNextUnvisitedPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior2))) ()

getNextUnvisitedPathGeographicMapCellPosition_super :: (JavaObjectClass this_) => this_ -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getNextUnvisitedPathGeographicMapCellPosition_super object_ = (getNextUnvisitedPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior2))

getNextUnvisitedPathGeographicMapCellPosition_impl :: GDWaypointBehavior2 -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getNextUnvisitedPathGeographicMapCellPosition_impl this = do
        jpure ((jget (this).nextUnvisitedPathGeographicMapCellPositionP))


setNextUnvisitedPathGeographicMapCellPosition :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
setNextUnvisitedPathGeographicMapCellPosition object_ a1 = jmethod object_ "setNextUnvisitedPathGeographicMapCellPosition" (\() -> (setNextUnvisitedPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior2))) () a1

setNextUnvisitedPathGeographicMapCellPosition_super :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
setNextUnvisitedPathGeographicMapCellPosition_super object_ a1 = (setNextUnvisitedPathGeographicMapCellPosition_impl (javaCast object_ :: GDWaypointBehavior2)) a1

setNextUnvisitedPathGeographicMapCellPosition_impl :: GDWaypointBehavior2 -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
setNextUnvisitedPathGeographicMapCellPosition_impl this nextUnvisitedPathGeographicMapCellPosition = do
        Control.Monad.void (WaypointLogHelper.setNextUnvisitedPathGeographicMapCellPosition ((jio (PathFindingLayerInterface.getWaypointLogHelper ((jget (this).base.associatedAdvancedRTSGameLayer))))) (jget (this).base.associatedAdvancedRTSGameLayer) (jget (this).nextUnvisitedPathGeographicMapCellPositionP) nextUnvisitedPathGeographicMapCellPosition)
        jset (this).nextUnvisitedPathGeographicMapCellPositionP (nextUnvisitedPathGeographicMapCellPosition)
        pure ()

-- Java nested class BuildingSteeringVisitor: move it to its own module BuildingSteeringVisitor

