{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPathMotion where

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
import qualified JavaForEach
import qualified Navigation -- same package or java.lang
import qualified NavigationFactory -- same package or java.lang
import qualified GridNavigation -- same package or java.lang
import qualified GridNavigationFactory -- same package or java.lang
import qualified Comparable -- same package or java.lang
import qualified GDPathMotionNode -- same package or java.lang
import qualified Route -- same package or java.lang
import qualified GDPathMotionObstacle -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified ArrayList -- java.util.ArrayList
import qualified Collections -- java.util.Collections
import qualified PriorityQueue -- java.util.PriorityQueue
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDPathMotion = GDPathMotion
    { header_ :: JavaHeader
    , provider :: IORef (Navigation.Navigation)
    , obstaclesField :: IORef (ArrayList.ArrayList)
    , speedLimits :: IORef (WeakHashMap.WeakHashMap)
    , grids :: IORef (WeakHashMap.WeakHashMap)
    , routes :: IORef (WeakHashMap.WeakHashMap)
    , navigationCells :: IORef (String)
    , originX :: IORef (Int)
    , originY :: IORef (Int)
    , columns :: IORef (Int)
    , rows :: IORef (Int)
    , cellWidth :: IORef (Int)
    , cellHeight :: IORef (Int)
    , navigationObstacles :: IORef (String)
    }

instance JavaNull GDPathMotion where
    javaNull = javaNullRecord "GDPathMotion"

instance JavaEquals GDPathMotion where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPathMotion where
    (==) = jrecordEquals

instance JavaObjectClass GDPathMotion where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPathMotion"

instance (a ~ (Navigation.Navigation)) => JavaFieldOf.JFieldOf "provider" GDPathMotion a where
    jfieldOf object = object.provider

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "obstaclesField" GDPathMotion a where
    jfieldOf object = object.obstaclesField

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "speedLimits" GDPathMotion a where
    jfieldOf object = object.speedLimits

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "grids" GDPathMotion a where
    jfieldOf object = object.grids

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "routes" GDPathMotion a where
    jfieldOf object = object.routes

instance (a ~ (String)) => JavaFieldOf.JFieldOf "navigationCells" GDPathMotion a where
    jfieldOf object = object.navigationCells

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "originX" GDPathMotion a where
    jfieldOf object = object.originX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "originY" GDPathMotion a where
    jfieldOf object = object.originY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "columns" GDPathMotion a where
    jfieldOf object = object.columns

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "rows" GDPathMotion a where
    jfieldOf object = object.rows

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "cellWidth" GDPathMotion a where
    jfieldOf object = object.cellWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "cellHeight" GDPathMotion a where
    jfieldOf object = object.cellHeight

instance (a ~ (String)) => JavaFieldOf.JFieldOf "navigationObstacles" GDPathMotion a where
    jfieldOf object = object.navigationObstacles

gRID :: Navigation.Navigation
{-# NOINLINE gRID #-}
gRID = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: Navigation.Navigation) (GridNavigation.new_)))

factory :: IORef (NavigationFactory.NavigationFactory)
{-# NOINLINE factory #-}
factory = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: NavigationFactory.NavigationFactory) (GridNavigationFactory.new_)) >>= newIORef)

eMPTY :: GDPathMotion
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPathMotion
newRecord_ = do
    header_ <- newJavaHeader
    provider <- newIORef javaNull
    obstaclesField <- newIORef javaNull
    speedLimits <- newIORef javaNull
    grids <- newIORef javaNull
    routes <- newIORef javaNull
    navigationCells <- newIORef ""
    originX <- newIORef 0
    originY <- newIORef 0
    columns <- newIORef 0
    rows <- newIORef 0
    cellWidth <- newIORef 0
    cellHeight <- newIORef 0
    navigationObstacles <- newIORef ""
    let this = GDPathMotion header_ provider obstaclesField speedLimits grids routes navigationCells originX originY columns rows cellWidth cellHeight navigationObstacles
    jregisterLevel header_ this
    jregisterMethod header_ "movingAround" (\() -> movingAround_impl this)
    jregisterMethod header_ "speed" (\() -> speed_impl this)
    jregisterMethod header_ "found" (\() -> found_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    jregisterMethod header_ "limit" (\() -> limit_impl this)
    jregisterMethod header_ "setSpeedLimit" (\() -> setSpeedLimit_impl this)
    jregisterMethod header_ "containsObstacle" (\() -> containsObstacle_impl this)
    jregisterMethod header_ "traversable" (\() -> traversable_impl this)
    jregisterMethod header_ "setNavigation" (\() -> setNavigation_impl this)
    jregisterMethod header_ "distanceSquared" (\() -> distanceSquared_impl this)
    jregisterMethod header_ "moving" (\() -> moving_impl this)
    jregisterMethod header_ "reached" (\() -> reached_impl this)
    jregisterMethod header_ "stepNavigation" (\() -> stepNavigation_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "beginFrame" (\() -> beginFrame_impl this)
    jregisterMethod header_ "obstacles" (\() -> obstacles_impl this)
    jregisterMethod header_ "destination" (\() -> destination_impl this)
    jregisterMethod header_ "cellCost" (\() -> cellCost_impl this)
    jregisterMethod header_ "cost" (\() -> cost_impl this)
    jregisterMethod header_ "plan" (\() -> plan_impl this)
    jregisterMethod header_ "findRoute" (\() -> findRoute_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: GDPathMotion -> IO ()
initFields_ this = do
    jset this.provider (GDPathMotion.gRID)
    jset this.obstaclesField =<< (ArrayList.new_)
    jset this.speedLimits =<< (WeakHashMap.new_)
    jset this.grids =<< (WeakHashMap.new_)
    jset this.routes =<< (WeakHashMap.new_)
    jset this.navigationCells ("")
    jset this.navigationObstacles ("")
    pure ()

new_ :: IO GDPathMotion
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPathMotion -> IO ()
init_ this = do
    initFields_ this


registerNavigation :: NavigationFactory.NavigationFactory -> IO (())
registerNavigation factory = do
        jset GDPathMotion.factory (factory)
        pure ()


movingAround :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (Bool)
movingAround object_ a1 a2 a3 = jmethod object_ "movingAround" (\() -> (movingAround_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3

movingAround_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (Bool)
movingAround_super object_ a1 a2 a3 = (movingAround_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3

movingAround_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (Bool)
movingAround_impl this layer !angle !tolerance = do
        hoisted_N67773 <- (WeakHashMap.get ((jget (this).routes)) layer)
        route <- jpure ((javaCast hoisted_N67773 :: Route.Route))
        jpure ((((route /= javaNull) && ((jget (route).speed) > ((0 :: Double)))) && ((Prelude.abs (jieeeRemainder ((jget (route).heading) - angle) (360 :: Double))) <= tolerance)))


speed :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
speed object_ a1 = jmethod object_ "speed" (\() -> (speed_impl (javaCast object_ :: GDPathMotion))) () a1

speed_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
speed_super object_ a1 = (speed_impl (javaCast object_ :: GDPathMotion)) a1

speed_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> IO (Double)
speed_impl this layer = do
        hoisted_N68120 <- (WeakHashMap.get ((jget (this).routes)) layer)
        route <- jpure ((javaCast hoisted_N68120 :: Route.Route))
        jpure ((if (route == javaNull) then 0.0 else (jget (route).speed)))


found :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
found object_ a1 = jmethod object_ "found" (\() -> (found_impl (javaCast object_ :: GDPathMotion))) () a1

found_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
found_super object_ a1 = (found_impl (javaCast object_ :: GDPathMotion)) a1

found_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
found_impl this layer = do
        hoisted_N68308 <- (WeakHashMap.get ((jget (this).routes)) layer)
        route <- jpure ((javaCast hoisted_N68308 :: Route.Route))
        jpure (((((route /= javaNull) && (Prelude.not (jget (route).pending))) && (Prelude.not (jget (route).failedRefresh))) && (Prelude.not (jio (ArrayList.isEmpty ((jget (route).points)))))))


paint :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 a4 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3 a4

paint_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 a4 = (paint_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3 a4

paint_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this layer graphics !x !y = do
    javaCatchReturn $ do
        hoisted_N68570 <- (WeakHashMap.get ((jget (this).routes)) layer)
        route <- jpure ((javaCast hoisted_N68570 :: Route.Route))
        when ((route == javaNull) || (jget (route).pending)) $ do
            javaReturn (())
        previous <- (Graphics.getColor graphics)
        Control.Monad.void (Graphics.setColor_j1 graphics 0x4a4a4a)
        startX <- newIORef =<< jpure ((jint (x + (jidiv (jget ((jget (layer).gdObject)).width) 2))) :: Int)
        startY <- newIORef =<< jpure ((jint (y + (jidiv (jget ((jget (layer).gdObject)).height) 2))) :: Int)
        forM_ [(jget (route).next) .. (jio (ArrayList.size ((jget (route).points)))) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N68958 <- (ArrayList.get ((jget (route).points)) index)
            node <- jpure ((javaCast hoisted_N68958 :: JavaArray (Int)))
            hoisted_N69064 <- jpure ((jindex node (0)))
            hoisted_N69085 <- (GDObject.x ((jget (layer).gdObject)))
            nextX <- jpure ((jint ((jint ((jint (x + hoisted_N69064)) - hoisted_N69085)) + (jidiv (jget ((jget (layer).gdObject)).width) 2))))
            hoisted_N69213 <- jpure ((jindex node (1)))
            hoisted_N69234 <- (GDObject.y ((jget (layer).gdObject)))
            nextY <- jpure ((jint ((jint ((jint (y + hoisted_N69213)) - hoisted_N69234)) + (jidiv (jget ((jget (layer).gdObject)).height) 2))))
            Control.Monad.void (Graphics.drawLine graphics (jget startX) (jget startY) nextX nextY)
            Control.Monad.void (Graphics.drawLine graphics (jget startX) (jint ((jget startY) + 1)) nextX (jint (nextY + 1)))
            jset startX (nextX)
            jset startY (nextY)
        Control.Monad.void (Graphics.setColor_j1 graphics previous)
    pure ()


limit :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
limit object_ a1 = jmethod object_ "limit" (\() -> (limit_impl (javaCast object_ :: GDPathMotion))) () a1

limit_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
limit_super object_ a1 = (limit_impl (javaCast object_ :: GDPathMotion)) a1

limit_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> IO (Double)
limit_impl this layer = do
        hoisted_N69974 <- (WeakHashMap.getOrDefault ((jget (this).speedLimits)) layer (Prelude.realToFrac (0.0) :: Double))
        jpure (((javaCast hoisted_N69974 :: Double)))


setSpeedLimit :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
setSpeedLimit object_ a1 a2 = jmethod object_ "setSpeedLimit" (\() -> (setSpeedLimit_impl (javaCast object_ :: GDPathMotion))) () a1 a2

setSpeedLimit_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
setSpeedLimit_super object_ a1 a2 = (setSpeedLimit_impl (javaCast object_ :: GDPathMotion)) a1 a2

setSpeedLimit_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> Double -> IO (())
setSpeedLimit_impl this layer !limit = do
        Control.Monad.void (WeakHashMap.put ((jget (this).speedLimits)) layer (Prelude.realToFrac (jmax (0 :: Double) (limit)) :: Double))
        pure ()


containsObstacle :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
containsObstacle object_ a1 = jmethod object_ "containsObstacle" (\() -> (containsObstacle_impl (javaCast object_ :: GDPathMotion))) () a1

containsObstacle_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
containsObstacle_super object_ a1 = (containsObstacle_impl (javaCast object_ :: GDPathMotion)) a1

containsObstacle_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
containsObstacle_impl this obstacle = do
        jpure (((Prelude.not (Prelude.null (jget (this).navigationCells))) && (Data.List.isInfixOf (jconcatStrings [("|"), ((jget ((jget (obstacle).gdObject)).name)), ("|")]) (jget (this).navigationObstacles))))


-- throws Exception
traversable :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Bool)
traversable object_ a1 a2 = jmethod object_ "traversable" (\() -> (traversable_impl (javaCast object_ :: GDPathMotion))) () a1 a2

traversable_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Bool)
traversable_super object_ a1 a2 = (traversable_impl (javaCast object_ :: GDPathMotion)) a1 a2

traversable_impl :: GDPathMotion -> Int -> Int -> IO (Bool)
traversable_impl this !x !y = do
        hoisted_N70812 <- (GDPathMotion.cost this x y 0 0)
        jpure ((hoisted_N70812 > ((0 :: Double))))


setNavigation :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> Int -> Int -> Int -> String -> IO (())
setNavigation object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "setNavigation" (\() -> (setNavigation_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3 a4 a5 a6 a7 a8

setNavigation_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> Int -> Int -> Int -> String -> IO (())
setNavigation_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (setNavigation_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3 a4 a5 a6 a7 a8

setNavigation_impl :: GDPathMotion -> String -> Int -> Int -> Int -> Int -> Int -> Int -> String -> IO (())
setNavigation_impl this !cells !x !y !width !height !cellWidth !cellHeight !obstacles = do
    javaCatchReturn $ do
        when (((((((((jget (this).columns) == width) && ((jget (this).rows) == height)) && ((jget (this).originX) == x)) && ((jget (this).originY) == y)) && ((jget (this).cellWidth) == cellWidth)) && ((jget (this).cellHeight) == cellHeight)) && ((jget (this).navigationCells) == cells)) && ((jget (this).navigationObstacles) == obstacles)) $ do
            javaReturn (())
        when ((((Prelude.length cells) /= (jint (width * height))) || (cellWidth < 1)) || (cellHeight < 1)) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Invalid scene navigation dimensions"))
        assignedValue <- (NavigationFactory.bake ((jget GDPathMotion.factory)) cells width height)
        jset (this).provider (assignedValue)
        jset (this).navigationCells (jforceString (cells))
        jset (this).navigationObstacles (jforceString (obstacles))
        jset (this).originX (x)
        jset (this).originY (y)
        jset (this).columns (width)
        jset (this).rows (height)
        jset (this).cellWidth (cellWidth)
        jset (this).cellHeight (cellHeight)
    pure ()


distanceSquared :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
distanceSquared object_ a1 = jmethod object_ "distanceSquared" (\() -> (distanceSquared_impl (javaCast object_ :: GDPathMotion))) () a1

distanceSquared_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
distanceSquared_super object_ a1 = (distanceSquared_impl (javaCast object_ :: GDPathMotion)) a1

distanceSquared_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> IO (Int)
distanceSquared_impl this layer = do
    javaCatchReturn $ do
        hoisted_N71971 <- (WeakHashMap.get ((jget (this).routes)) layer)
        route <- jpure ((javaCast hoisted_N71971 :: Route.Route))
        when (route == javaNull) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        hoisted_N72098 <- (GDObject.x ((jget (layer).gdObject)))
        dx <- jpure ((Prelude.fromIntegral (jint (hoisted_N72098 - (jget (route).targetX)))))
        hoisted_N72188 <- (GDObject.y ((jget (layer).gdObject)))
        dy <- jpure ((Prelude.fromIntegral (jint (hoisted_N72188 - (jget (route).targetY)))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i (((dx * dx) + (dy * dy))))) :: Int32) :: Int))


moving :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
moving object_ a1 = jmethod object_ "moving" (\() -> (moving_impl (javaCast object_ :: GDPathMotion))) () a1

moving_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
moving_super object_ a1 = (moving_impl (javaCast object_ :: GDPathMotion)) a1

moving_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
moving_impl this layer = do
        hoisted_N72386 <- (GDPathMotion.found this layer)
        jpure ((hoisted_N72386 && ((jio (GDPathMotion.speed this layer)) > ((0 :: Double)))))


reached :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
reached object_ a1 = jmethod object_ "reached" (\() -> (reached_impl (javaCast object_ :: GDPathMotion))) () a1

reached_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
reached_super object_ a1 = (reached_impl (javaCast object_ :: GDPathMotion)) a1

reached_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
reached_impl this layer = do
        hoisted_N72521 <- (WeakHashMap.containsKey ((jget (this).routes)) layer)
        jpure ((Prelude.not hoisted_N72521))


-- throws Exception
stepNavigation :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> Int64 -> Double -> Double -> Bool -> Double -> Double -> String -> Int -> Double -> IO (())
stepNavigation object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 = jmethod object_ "stepNavigation" (\() -> (stepNavigation_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12

stepNavigation_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> Int64 -> Double -> Double -> Bool -> Double -> Double -> String -> Int -> Double -> IO (())
stepNavigation_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 = (stepNavigation_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12

stepNavigation_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> Int64 -> Double -> Double -> Bool -> Double -> Double -> String -> Int -> Double -> IO (())
stepNavigation_impl this layer state !behavior !elapsed !speed !acceleration !rotate !rotation !offset !prefix !directions !directionOffset = do
    javaCatchReturn $ do
        (GDInstructionState.enabled state layer behavior) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (WeakHashMap.remove ((jget (this).routes)) layer)
            javaReturn (())
        width <- jpure ((jmax (1) (jget (this).cellWidth)))
        height <- jpure ((jmax (1) (jget (this).cellHeight)))
        Control.Monad.void (GDPathMotion.step this layer (elapsed) width height True (speed) (acceleration) rotate (rotation) (offset) 0 (jget (this).originX) (jget (this).originY))
        when (((Prelude.not (jio (GDPathMotion.moving this layer))) || (directions <= 0)) || (Prelude.null prefix)) $ do
            javaReturn (())
        hoisted_N73144 <- (WeakHashMap.get ((jget (this).routes)) layer)
        route <- jpure ((javaCast hoisted_N73144 :: Route.Route))
        angle <- jpure (((jget (route).heading) - directionOffset))
        direction <- jpure ((jfloorMod (jint (Prelude.fromIntegral (jroundd ((angle * ((Prelude.fromIntegral directions))) / 360.0)))) directions))
        animation <- (GDObject.getAnimation ((jget (layer).gdObject)) (jconcatStrings [(prefix), (javaToString direction)]))
        (GDObject.setAnimation ((jget (layer).gdObject)) animation) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDGameLayer.resetAnimation layer)
    pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDPathMotion))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDPathMotion))

clear_impl :: GDPathMotion -> IO (())
clear_impl this = do
        jset (this).provider (GDPathMotion.gRID)
        jset (this).navigationCells (jforceString (""))
        Control.Monad.void (ArrayList.clear ((jget (this).obstaclesField)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).speedLimits)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).grids)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).routes)))
        pure ()


beginFrame :: (JavaObjectClass this_) => this_ -> IO (())
beginFrame object_ = jmethod object_ "beginFrame" (\() -> (beginFrame_impl (javaCast object_ :: GDPathMotion))) ()

beginFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
beginFrame_super object_ = (beginFrame_impl (javaCast object_ :: GDPathMotion))

beginFrame_impl :: GDPathMotion -> IO (())
beginFrame_impl this = do
        Control.Monad.void (ArrayList.clear ((jget (this).obstaclesField)))
        pure ()


obstacles :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Bool -> Double -> IO (())
obstacles object_ a1 a2 a3 = jmethod object_ "obstacles" (\() -> (obstacles_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3

obstacles_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Bool -> Double -> IO (())
obstacles_super object_ a1 a2 a3 = (obstacles_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3

obstacles_impl :: GDPathMotion -> BasicArrayList.BasicArrayList -> Bool -> Double -> IO (())
obstacles_impl this objects !blocked !cost = do
        hoisted_N74162 <- (GDPathMotionObstacle.new_2 objects (if blocked then (Prelude.fromIntegral ((Prelude.negate 1) :: Int)) else (jmax (1 :: Double) (cost))))
        Control.Monad.void (ArrayList.add ((jget (this).obstaclesField)) (hoisted_N74162))
        pure ()


-- throws Exception
destination :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
destination object_ a1 a2 a3 = jmethod object_ "destination" (\() -> (destination_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3

destination_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
destination_super object_ a1 a2 a3 = (destination_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3

destination_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
destination_impl this layer !x !y = do
    javaCatchReturn $ do
        hoisted_N74372 <- (WeakHashMap.get ((jget (this).routes)) layer)
        previous <- jpure ((javaCast hoisted_N74372 :: Route.Route))
        when (((previous /= javaNull) && ((jget (previous).targetX) == x)) && ((jget (previous).targetY) == y)) $ do
            jset (previous).failedRefresh (False)
            javaReturn (())
        route <- (Route.new_3 (jget (layer).gdObject) x y)
        when (((previous /= javaNull) && ((jroundd (jget (previous).x)) == ((Prelude.fromIntegral (jio (GDObject.x ((jget (layer).gdObject)))))))) && ((jroundd (jget (previous).y)) == ((Prelude.fromIntegral (jio (GDObject.y ((jget (layer).gdObject)))))))) $ do
            jset (route).x ((jget (previous).x))
            jset (route).y ((jget (previous).y))
            jset (route).speed ((jget (previous).speed))
            jset (route).angle ((jget (previous).angle))
            jset (route).heading ((jget (previous).heading))
        Control.Monad.void (WeakHashMap.put ((jget (this).routes)) layer route)
        hoisted_N75192 <- (WeakHashMap.get ((jget (this).grids)) layer)
        grid <- jpure ((javaCast hoisted_N75192 :: JavaArray (Int)))
        when (grid /= javaNull) $ do
            Control.Monad.void (GDPathMotion.plan this route layer (jindex grid (0)) (jindex grid (1)) ((jindex grid (2)) /= 0) (jindex grid (3)) (jindex grid (4)) (jindex grid (5)))
            when (((((jio (ArrayList.isEmpty ((jget (route).points)))) && (previous /= javaNull)) && ((jget (previous).next) < (jio (ArrayList.size ((jget (previous).points)))))) && ((jroundd (jget (previous).x)) == ((Prelude.fromIntegral (jio (GDObject.x ((jget (layer).gdObject)))))))) && ((jroundd (jget (previous).y)) == ((Prelude.fromIntegral (jio (GDObject.y ((jget (layer).gdObject)))))))) $ do
                jset (previous).failedRefresh (True)
                Control.Monad.void (WeakHashMap.put ((jget (this).routes)) layer previous)
    pure ()


-- throws Exception
cellCost :: (JavaObjectClass this_) => this_ -> JavaArray (Double) -> Int -> Int -> Int -> Int -> Int -> IO (Double)
cellCost object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "cellCost" (\() -> (cellCost_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3 a4 a5 a6

cellCost_super :: (JavaObjectClass this_) => this_ -> JavaArray (Double) -> Int -> Int -> Int -> Int -> Int -> IO (Double)
cellCost_super object_ a1 a2 a3 a4 a5 a6 = (cellCost_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3 a4 a5 a6

cellCost_impl :: GDPathMotion -> JavaArray (Double) -> Int -> Int -> Int -> Int -> Int -> IO (Double)
cellCost_impl this costs !index !x !y !borderX !borderY = do
        when ((jindex costs (index)) == ((0 :: Double))) $ do
            assignedValue <- (GDPathMotion.cost this x y borderX borderY)
            jsetIndex costs (index) (assignedValue)
        jpure ((jindex costs (index)))


-- throws Exception
cost :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (Double)
cost object_ a1 a2 a3 a4 = jmethod object_ "cost" (\() -> (cost_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3 a4

cost_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (Double)
cost_super object_ a1 a2 a3 a4 = (cost_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3 a4

cost_impl :: GDPathMotion -> Int -> Int -> Int -> Int -> IO (Double)
cost_impl this !x !y !borderX !borderY = do
    javaCatchReturn $ do
        when (Prelude.not (Prelude.null (jget (this).navigationCells))) $ do
            col <- jpure ((jfloorDiv (jint (x - (jget (this).originX))) (jget (this).cellWidth)))
            row <- jpure ((jfloorDiv (jint (y - (jget (this).originY))) (jget (this).cellHeight)))
            when ((((col < 0) || (row < 0)) || (col >= (jget (this).columns))) || (row >= (jget (this).rows))) $ do
                javaReturn ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)) :: Double)
            javaReturn ((Prelude.fromIntegral (if (((Prelude.fromIntegral (Prelude.fromEnum ((jget (this).navigationCells) Prelude.!! (jint ((jint (row * (jget (this).columns))) + col)))))) == (Prelude.fromIntegral (Prelude.fromEnum ('1' :: Char)))) then (Prelude.negate 1) else 1)) :: Double)
        rate <- newIORef =<< jpure ((1 :: Double) :: Double)
        jpure ((jget (this).obstaclesField)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDPathMotionObstacle.GDPathMotionObstacle) >>= \set -> javaIteration (pure ()) $ do
            forM_ [0 .. (jio (BasicArrayList.size ((jget ((jget set)).objects)))) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N76857 <- (BasicArrayList.get ((jget ((jget set)).objects)) i)
                obstacle <- jpure ((javaCast hoisted_N76857 :: GDGameLayer.GDGameLayer))
                (GDGameLayer.isDestroyed obstacle) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    throwIO JavaContinue
                obj <- jpure ((jget (obstacle).gdObject))
                when ((((x >= (jint ((jio (GDObject.x obj)) - borderX))) && (x < (jint ((jint ((jio (GDObject.x obj)) + (jget (obj).width))) + borderX)))) && (y >= (jint ((jio (GDObject.y obj)) - borderY)))) && (y < (jint ((jint ((jio (GDObject.y obj)) + (jget (obj).height))) + borderY)))) $ do
                    readIORef ((jget set)).cost >>= \javaGuardValue_ -> when (javaGuardValue_ < ((0 :: Double))) $ do
                        javaReturn ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)) :: Double)
                    jset rate ((jmax (jget rate) (jget ((jget set)).cost)))
        jpure ((jget rate))


-- throws Exception
plan :: (JavaObjectClass this_) => this_ -> Route.Route -> GDGameLayer.GDGameLayer -> Int -> Int -> Bool -> Int -> Int -> Int -> IO (())
plan object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "plan" (\() -> (plan_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3 a4 a5 a6 a7 a8

plan_super :: (JavaObjectClass this_) => this_ -> Route.Route -> GDGameLayer.GDGameLayer -> Int -> Int -> Bool -> Int -> Int -> Int -> IO (())
plan_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (plan_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3 a4 a5 a6 a7 a8

plan_impl :: GDPathMotion -> Route.Route -> GDGameLayer.GDGameLayer -> Int -> Int -> Bool -> Int -> Int -> Int -> IO (())
plan_impl this route layer !width !height !diagonal !border !offsetX !offsetY = do
    javaCatchReturn $ do
        jset (route).pending (False)
        obj <- jpure ((jget (layer).gdObject))
        readIORef (this).provider >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDPathMotion.gRID) $ do
            hoisted_N77850 <- (GDObject.x obj)
            hoisted_N77869 <- (GDObject.y obj)
            Control.Monad.void (GDPathMotion.findRoute this (hoisted_N77850) (hoisted_N77869) (jget (route).targetX) (jget (route).targetY) (jget (route).points))
            javaReturn (())
        hoisted_N77992 <- (GDGameLayer.hasPathOrigin layer)
        halfWidth <- jpure ((if (hoisted_N77992 || (Prelude.not (Prelude.null (jget (this).navigationCells)))) then 0 else (jidiv (jget (obj).width) 2)))
        hoisted_N78123 <- (GDGameLayer.hasPathOrigin layer)
        halfHeight <- jpure ((if (hoisted_N78123 || (Prelude.not (Prelude.null (jget (this).navigationCells)))) then 0 else (jidiv (jget (obj).height) 2)))
        borderX <- jpure ((jint (halfWidth + border)))
        borderY <- jpure ((jint (halfHeight + border)))
        hoisted_N78377 <- (GDObject.x obj)
        sx <- jpure ((jfloorDiv (jint ((jint (hoisted_N78377 + halfWidth)) - offsetX)) width))
        hoisted_N78485 <- (GDObject.y obj)
        sy <- jpure ((jfloorDiv (jint ((jint (hoisted_N78485 + halfHeight)) - offsetY)) height))
        tx <- jpure ((jfloorDiv (jint ((jint ((jget (route).targetX) + halfWidth)) - offsetX)) width))
        ty <- jpure ((jfloorDiv (jint ((jint ((jget (route).targetY) + halfHeight)) - offsetY)) height))
        when ((((sx /= tx) || (sy /= ty))) && ((jio (GDPathMotion.cost this (jint ((jint (offsetX + (jint (tx * width)))) + (jidiv width 2))) (jint ((jint (offsetY + (jint (ty * height)))) + (jidiv height 2))) borderX borderY)) < ((0 :: Double)))) $ do
            javaReturn (())
        left <- jpure ((jint ((jmin (sx) (tx)) - 32)))
        top <- jpure ((jint ((jmin (sy) (ty)) - 32)))
        cols <- jpure ((jint ((Prelude.abs (jint (tx - sx))) + 65)))
        rows <- jpure ((jint ((Prelude.abs (jint (ty - sy))) + 65)))
        when (((cols < 1) || (rows < 1)) || (((Prelude.fromIntegral cols) * ((Prelude.fromIntegral rows))) > ((1000000 :: Int64)))) $ do
            javaReturn (())
        size <- jpure ((jint (cols * rows)))
        start <- jpure ((jint ((jint ((jint (((jint (sy - top))) * cols)) + sx)) - left)))
        end <- jpure ((jint ((jint ((jint (((jint (ty - top))) * cols)) + tx)) - left)))
        distances <- jpure ((jnewArray (size) 0.0 :: JavaArray (Double)))
        costs <- jpure ((jnewArray (size) 0.0 :: JavaArray (Double)))
        parent <- jpure ((jnewArray (size) 0 :: JavaArray (Int)))
        visited <- jpure ((jnewArray (size) False :: JavaArray (Bool)))
        queue <- (PriorityQueue.new_)
        hoisted_N80068 <- (GDPathMotionNode.new_2 start (0 :: Double))
        Control.Monad.void (PriorityQueue.add queue (hoisted_N80068))
        Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> (PriorityQueue.isEmpty queue) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ javaIteration (loop) $ do
            hoisted_N80145 <- (PriorityQueue.remove_1 queue)
            id <- jpure ((jget (((javaCast hoisted_N80145 :: GDPathMotionNode.GDPathMotionNode))).id))
            when (jindex visited (id)) $ do
                throwIO JavaContinue
            jsetIndex visited (id) (True)
            when (id == end) $ do
                throwIO JavaBreak
            x <- jpure ((jirem id cols))
            y <- jpure ((jidiv id cols))
            forM_ [(Prelude.negate 1) .. 1] $ \dy -> javaIteration (pure ()) $ do
                forM_ [(Prelude.negate 1) .. 1] $ \dx -> javaIteration (pure ()) $ do
                    when (((((((Prelude.not diagonal) && ((jint (dx * dy)) /= 0))) || ((jint (x + dx)) < 0)) || ((jint (x + dx)) >= cols)) || ((jint (y + dy)) < 0)) || ((jint (y + dy)) >= rows)) $ do
                        throwIO JavaContinue
                    next <- jpure ((jint ((jint (id + dx)) + (jint (dy * cols)))))
                    when (jindex visited (next)) $ do
                        throwIO JavaContinue
                    px <- jpure ((jint ((jint (offsetX + (jint (((jint ((jint (x + dx)) + left))) * width)))) + (jidiv width 2))))
                    py <- jpure ((jint ((jint (offsetY + (jint (((jint ((jint (y + dy)) + top))) * height)))) + (jidiv height 2))))
                    cost <- (GDPathMotion.cellCost this costs next px py borderX borderY)
                    when ((cost < ((0 :: Double))) || ((((jint (dx * dy)) /= 0) && ((((jio (GDPathMotion.cellCost this costs (jint (next - dx)) (jint (px - (jint (dx * width)))) py borderX borderY)) < ((0 :: Double))) || ((jio (GDPathMotion.cellCost this costs (jint (next - (jint (dy * cols)))) px (jint (py - (jint (dy * height)))) borderX borderY)) < ((0 :: Double)))))))) $ do
                        throwIO JavaContinue
                    hoisted_N81569 <- jpure ((jindex distances (id)))
                    d <- jpure ((hoisted_N81569 + ((jhypot (Prelude.fromIntegral (jint (dx * width))) (Prelude.fromIntegral (jint (dy * height)))) * cost)))
                    when (((jindex distances (next)) /= ((0 :: Double))) && ((jindex distances (next)) <= d)) $ do
                        throwIO JavaContinue
                    jsetIndex distances (next) (d)
                    jsetIndex parent (next) (id)
                    hoisted_N81910 <- (GDPathMotionNode.new_2 next (d + (jhypot (Prelude.fromIntegral (jint (((jint ((jint ((jint (tx - x)) - dx)) - left))) * width))) (Prelude.fromIntegral (jint (((jint ((jint ((jint (ty - y)) - dy)) - top))) * height))))))
                    Control.Monad.void (PriorityQueue.add queue (hoisted_N81910))
        when (Prelude.not (jindex visited (end))) $ do
            javaReturn (())
        Control.Monad.void (ArrayList.add ((jget (route).points)) (jarrayFromList [(jget (route).targetX), (jget (route).targetY)] :: JavaArray Int))
        when (end /= start) $ do
            v <- newIORef =<< jpure ((jindex parent (end)) :: Int)
            fix $ \loop -> pure () >>= \() -> when ((jget v) /= start) $ javaIteration (do { jset v ((jindex parent ((jget v)))); loop }) $ do
                Control.Monad.void (ArrayList.add ((jget (route).points)) (jarrayFromList [(jint ((jint ((jint (offsetX + (jint (((jint ((jirem (jget v) cols) + left))) * width)))) + (jidiv width 2))) - halfWidth)), (jint ((jint ((jint (offsetY + (jint (((jint ((jidiv (jget v) cols) + top))) * height)))) + (jidiv height 2))) - halfHeight))] :: JavaArray Int))
        Control.Monad.void (Collections.reverse (jget (route).points))
    pure ()


-- throws Exception
findRoute :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> ArrayList.ArrayList -> IO (())
findRoute object_ a1 a2 a3 a4 a5 = jmethod object_ "findRoute" (\() -> (findRoute_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3 a4 a5

findRoute_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> ArrayList.ArrayList -> IO (())
findRoute_super object_ a1 a2 a3 a4 a5 = (findRoute_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3 a4 a5

findRoute_impl :: GDPathMotion -> Int -> Int -> Int -> Int -> ArrayList.ArrayList -> IO (())
findRoute_impl this !x !y !tx !ty points = do
    javaCatchReturn $ do
        when ((Prelude.not (jio (GDPathMotion.traversable this x y))) || (Prelude.not (jio (GDPathMotion.traversable this tx ty)))) $ do
            javaReturn (())
        hoisted_N83338 <- jpure ((jget (this).originX))
        hoisted_N83354 <- jpure ((jget (this).cellWidth))
        hoisted_N83421 <- jpure ((jget (this).originY))
        hoisted_N83437 <- jpure ((jget (this).cellHeight))
        hoisted_N83504 <- jpure ((jget (this).originX))
        hoisted_N83520 <- jpure ((jget (this).cellWidth))
        path <- (Navigation.findPath ((jget (this).provider)) (((Prelude.fromIntegral (jfloorDiv (jint (x - hoisted_N83338)) hoisted_N83354))) + 0.5) (((Prelude.fromIntegral (jfloorDiv (jint (y - hoisted_N83421)) hoisted_N83437))) + 0.5) (((Prelude.fromIntegral (jfloorDiv (jint (tx - hoisted_N83504)) hoisted_N83520))) + 0.5) (((Prelude.fromIntegral (jfloorDiv (jint (ty - (jget (this).originY))) (jget (this).cellHeight)))) + 0.5))
        when ((jlength path) == 0) $ do
            javaReturn (())
        forM_ [3, 3 + (3) .. (jint ((jlength path) - 3)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N83745 <- jpure ((jget (this).originX))
            hoisted_N83783 <- jpure ((jindex path (i)))
            hoisted_N83811 <- jpure ((jget (this).cellWidth))
            hoisted_N83838 <- jpure ((jget (this).originY))
            Control.Monad.void (ArrayList.add points (jarrayFromList [(jint (hoisted_N83745 + (jroundf (hoisted_N83783 * ((Prelude.fromIntegral hoisted_N83811)))))), (jint (hoisted_N83838 + (jroundf ((jindex path ((jint (i + 1)))) * ((Prelude.fromIntegral (jget (this).cellHeight)))))))] :: JavaArray Int))
        Control.Monad.void (ArrayList.add points (jarrayFromList [tx, ty] :: JavaArray Int))
    pure ()


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> Int -> Int -> Bool -> Double -> Double -> Bool -> Double -> Double -> Int -> Int -> Int -> IO (())
step object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDPathMotion))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13

step_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> Int -> Int -> Bool -> Double -> Double -> Bool -> Double -> Double -> Int -> Int -> Int -> IO (())
step_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 = (step_impl (javaCast object_ :: GDPathMotion)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13

step_impl :: GDPathMotion -> GDGameLayer.GDGameLayer -> Int64 -> Int -> Int -> Bool -> Double -> Double -> Bool -> Double -> Double -> Int -> Int -> Int -> IO (())
step_impl this layer !milliseconds !cellWidth !cellHeight !diagonal !speed !acceleration !rotate !rotationSpeed !offset !border !offsetX !offsetY = do
    javaCatchReturn $ do
        hoisted_N84289 <- (WeakHashMap.get ((jget (this).routes)) layer)
        route <- jpure ((javaCast hoisted_N84289 :: Route.Route))
        (WeakHashMap.containsKey ((jget (this).grids)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (WeakHashMap.put ((jget (this).grids)) layer (jarrayFromList [(jmax (1) (cellWidth)), (jmax (1) (cellHeight)), (if diagonal then 1 else 0), border, offsetX, offsetY] :: JavaArray Int))
        when ((route == javaNull) || (milliseconds <= ((0 :: Int64)))) $ do
            javaReturn (())
        obj <- jpure ((jget (layer).gdObject))
        readIORef (route).pending >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDPathMotion.plan this route layer (jmax (1) (cellWidth)) (jmax (1) (cellHeight)) diagonal border offsetX offsetY)
        seconds <- jpure ((((Prelude.fromIntegral milliseconds)) * 0.001))
        hoisted_N84974 <- (WeakHashMap.getOrDefault ((jget (this).speedLimits)) layer (Prelude.realToFrac speed :: Double))
        limitSpeed <- jpure (((javaCast hoisted_N84974 :: Double)))
        jset (route).speed ((if (acceleration > ((0 :: Double))) then (jmin (limitSpeed) ((jget (route).speed) + (acceleration * seconds))) else limitSpeed))
        remaining <- newIORef =<< jpure (((jget (route).speed) * seconds) :: Double)
        Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> when (((jget (route).next) < (jio (ArrayList.size ((jget (route).points))))) && ((jget remaining) > ((0 :: Double)))) $ javaIteration (loop) $ do
            hoisted_N85283 <- (ArrayList.get ((jget (route).points)) (jget (route).next))
            point <- jpure ((javaCast hoisted_N85283 :: JavaArray (Int)))
            dx <- jpure ((((Prelude.fromIntegral (jindex point (0)))) - (jget (route).x)))
            dy <- jpure ((((Prelude.fromIntegral (jindex point (1)))) - (jget (route).y)))
            distance <- jpure ((jhypot dx dy))
            when (distance > ((0 :: Double))) $ do
                jset (route).heading (((Prelude.atan2 (dy) (dx)) * 180 / pi))
            when (rotate && (distance > ((0 :: Double)))) $ do
                turn <- jpure ((jieeeRemainder (((jget (route).heading) + offset) - (jget (route).angle)) (360 :: Double)))
                limit <- jpure ((rotationSpeed * seconds))
                jset (route).angle (((jget (route).angle) + (jmax (Prelude.negate limit) (jmin (turn) (limit)))))
                Control.Monad.void (GDObject.setAngle_j2 obj (Prelude.fromIntegral (Prelude.fromIntegral (jroundd (jget (route).angle)) :: Int16)) layer)
            if (distance <= (jget remaining)) then do
                jset (route).x ((Prelude.fromIntegral (jindex point (0))))
                jset (route).y ((Prelude.fromIntegral (jindex point (1))))
                jset remaining (((jget remaining) - distance))
                jset (route).next (jint ((jget (route).next) + 1))
            else do
                jset (route).x (((jget (route).x) + ((dx * (jget remaining)) / distance)))
                jset (route).y (((jget (route).y) + ((dy * (jget remaining)) / distance)))
                throwIO JavaBreak
        (ArrayList.isEmpty ((jget (route).points))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (GDObject.setX obj (jint (Prelude.fromIntegral (jroundd (jget (route).x)))))
            Control.Monad.void (GDObject.setY obj (jint (Prelude.fromIntegral (jroundd (jget (route).y)))))
            Control.Monad.void (GDGameLayer.updatePosition layer)
        readIORef (route).next >>= \javaGuardValue_ -> when (javaGuardValue_ >= (jio (ArrayList.size ((jget (route).points))))) $ do
            Control.Monad.void (WeakHashMap.remove ((jget (this).routes)) layer)
    pure ()

-- Java nested class Navigation: move it to its own module Navigation
-- Java nested class NavigationFactory: move it to its own module NavigationFactory
-- Java nested class GridNavigation: move it to its own module GridNavigation
-- Java nested class GridNavigationFactory: move it to its own module GridNavigationFactory
-- Java nested class GDPathMotionObstacle: move it to its own module GDPathMotionObstacle
-- Java nested class GDPathMotionNode: move it to its own module GDPathMotionNode
-- Java nested class Route: move it to its own module Route

