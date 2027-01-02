{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDTopDownMotion where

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
import qualified GDTopDownMotionMotion -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified GDPathMotion -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDTopDownMotion = GDTopDownMotion
    { header_ :: JavaHeader
    , motions :: IORef (WeakHashMap.WeakHashMap)
    , bounds :: IORef (HashMap.HashMap)
    }

instance JavaNull GDTopDownMotion where
    javaNull = javaNullRecord "GDTopDownMotion"

instance JavaEquals GDTopDownMotion where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTopDownMotion where
    (==) = jrecordEquals

instance JavaObjectClass GDTopDownMotion where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDTopDownMotion"

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "motions" GDTopDownMotion a where
    jfieldOf object = object.motions

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "bounds" GDTopDownMotion a where
    jfieldOf object = object.bounds

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTopDownMotion
newRecord_ = do
    header_ <- newJavaHeader
    motions <- newIORef javaNull
    bounds <- newIORef javaNull
    let this = GDTopDownMotion header_ motions bounds
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "grid" (\() -> grid_impl this)
    jregisterMethod header_ "usesGrid" (\() -> usesGrid_impl this)
    jregisterMethod header_ "velocity" (\() -> velocity_impl this)
    jregisterMethod header_ "angle" (\() -> angle_impl this)
    jregisterMethod header_ "animateDirection" (\() -> animateDirection_impl this)
    jregisterMethod header_ "active" (\() -> active_impl this)
    jregisterMethod header_ "usePixelIsometry" (\() -> usePixelIsometry_impl this)
    jregisterMethod header_ "needsBounds" (\() -> needsBounds_impl this)
    jregisterMethod header_ "registerBounds" (\() -> registerBounds_impl this)
    jregisterMethod header_ "motion" (\() -> motion_impl this)
    jregisterMethod header_ "movingAround" (\() -> movingAround_impl this)
    jregisterMethod header_ "moving" (\() -> moving_impl this)
    jregisterMethod header_ "remappedControls" (\() -> remappedControls_impl this)
    jregisterMethod header_ "control" (\() -> control_impl this)
    jregisterMethod header_ "useNavigationCollision" (\() -> useNavigationCollision_impl this)
    jregisterMethod header_ "separate" (\() -> separate_impl this)
    jregisterMethod header_ "pushOut" (\() -> pushOut_impl this)
    jregisterMethod header_ "separateRectangle" (\() -> separateRectangle_impl this)
    jregisterMethod header_ "resolveOverlap" (\() -> resolveOverlap_impl this)
    jregisterMethod header_ "ignoreDefaultControls" (\() -> ignoreDefaultControls_impl this)
    jregisterMethod header_ "setting" (\() -> setting_impl this)
    jregisterMethod header_ "configure" (\() -> configure_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: GDTopDownMotion -> IO ()
initFields_ this = do
    jset this.motions =<< (WeakHashMap.new_)
    jset this.bounds =<< (HashMap.new_)
    pure ()

new_ :: IO GDTopDownMotion
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDTopDownMotion -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDTopDownMotion))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDTopDownMotion))

reset_impl :: GDTopDownMotion -> IO (())
reset_impl this = do
        Control.Monad.void (WeakHashMap.clear ((jget (this).motions)))
        Control.Monad.void (HashMap.clear ((jget (this).bounds)))
        pure ()


grid :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> Int -> IO (())
grid object_ a1 a2 a3 a4 = jmethod object_ "grid" (\() -> (grid_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3 a4

grid_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> Int -> IO (())
grid_super object_ a1 a2 a3 a4 = (grid_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3 a4

grid_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> Int -> Int -> Int -> IO (())
grid_impl this layer !cellSize !offsetX !offsetY = do
        motion <- (GDTopDownMotion.motion this layer)
        jset (motion).cellSize (cellSize)
        jset (motion).offsetX (offsetX)
        jset (motion).offsetY (offsetY)
        pure ()


usesGrid :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
usesGrid object_ a1 = jmethod object_ "usesGrid" (\() -> (usesGrid_impl (javaCast object_ :: GDTopDownMotion))) () a1

usesGrid_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
usesGrid_super object_ a1 = (usesGrid_impl (javaCast object_ :: GDTopDownMotion)) a1

usesGrid_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
usesGrid_impl this layer = do
        hoisted_N66711 <- (WeakHashMap.containsKey ((jget (this).motions)) layer)
        jpure ((hoisted_N66711 && ((jget (((javaCast (jio (WeakHashMap.get ((jget (this).motions)) layer)) :: GDTopDownMotionMotion.GDTopDownMotionMotion))).cellSize) > 0)))


velocity :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
velocity object_ a1 a2 = jmethod object_ "velocity" (\() -> (velocity_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2

velocity_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
velocity_super object_ a1 a2 = (velocity_impl (javaCast object_ :: GDTopDownMotion)) a1 a2

velocity_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
velocity_impl this layer !horizontal = do
        motion <- (GDTopDownMotion.motion this layer)
        jpure ((if horizontal then (jget (motion).vx) else (jget (motion).vy)))


angle :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
angle object_ a1 = jmethod object_ "angle" (\() -> (angle_impl (javaCast object_ :: GDTopDownMotion))) () a1

angle_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
angle_super object_ a1 = (angle_impl (javaCast object_ :: GDTopDownMotion)) a1

angle_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> IO (Double)
angle_impl this layer = do
        hoisted_N67065 <- (GDTopDownMotion.motion this layer)
        jpure ((jget (hoisted_N67065).movementAngle))


stoppingCell :: Int -> Double -> Double -> Int -> Int -> IO (Int)
stoppingCell !position !speed !deceleration !cellSize !offset = do
        distance <- jpure ((if (deceleration > ((0 :: Double))) then ((speed * (Prelude.abs speed)) / ((((2 :: Double)) * deceleration))) else (0 :: Double)))
        index <- jpure ((((((Prelude.fromIntegral (jint (position - offset)))) + distance)) / ((Prelude.fromIntegral cellSize))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (offset + (jint (cellSize * (jd2i ((if (speed < ((0 :: Double))) then (Prelude.fromIntegral (Prelude.floor index :: Integer) :: Double) else (Prelude.fromIntegral (Prelude.ceiling index :: Integer) :: Double))))))))) :: Int32) :: Int))


arrivalVelocity :: Int -> Double -> Double -> Double -> IO (Double)
arrivalVelocity !distance !limit !deceleration !dt = do
    javaCatchReturn $ do
        when (dt <= ((0 :: Double))) $ do
            javaReturn ((0 :: Double) :: Double)
        speed <- jpure ((if (deceleration > ((0 :: Double))) then (jmin (limit) (Prelude.sqrt ((((2 :: Double)) * deceleration) * ((Prelude.fromIntegral (Prelude.abs distance)))))) else limit))
        jpure ((jcopySign (jmin (speed) (((Prelude.fromIntegral (Prelude.abs distance))) / dt)) (Prelude.fromIntegral distance)))


-- throws Exception
animateDirection :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Int -> Double -> IO (())
animateDirection object_ a1 a2 a3 a4 = jmethod object_ "animateDirection" (\() -> (animateDirection_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3 a4

animateDirection_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Int -> Double -> IO (())
animateDirection_super object_ a1 a2 a3 a4 = (animateDirection_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3 a4

animateDirection_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> String -> Int -> Double -> IO (())
animateDirection_impl this layer !prefix !directions !offset = do
    javaCatchReturn $ do
        body <- (GDTopDownMotion.motion this layer)
        when ((directions < 1) || (Prelude.not (jio (GDTopDownMotion.moving this layer)))) $ do
            javaReturn (())
        degrees <- jpure ((((Prelude.atan2 ((jget (body).vy)) ((jget (body).vx))) * 180 / pi) - offset))
        heading <- jpure ((jfloorMod (jint (Prelude.fromIntegral (jroundd ((degrees * ((Prelude.fromIntegral directions))) / 360.0)))) directions))
        animation <- (GDObject.getAnimation ((jget (layer).gdObject)) (jconcatStrings [(prefix), (javaToString heading)]))
        (GDObject.setAnimation ((jget (layer).gdObject)) animation) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDGameLayer.resetAnimation layer)
    pure ()


active :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> IO (Bool)
active object_ a1 a2 a3 = jmethod object_ "active" (\() -> (active_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3

active_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> IO (Bool)
active_super object_ a1 a2 a3 = (active_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3

active_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> IO (Bool)
active_impl this layer state !behavior = do
    javaCatchReturn $ do
        (GDInstructionState.enabled state layer behavior) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (True :: Bool)
        body <- (GDTopDownMotion.motion this layer)
        jset (body).controls (0)
        jset (body).vx ((0 :: Double))
        jset (body).vy ((0 :: Double))
        jset (body).remainderX ((0 :: Double))
        jset (body).remainderY ((0 :: Double))
        jset (body).brakingX (False)
        jset (body).brakingY (False)
        Control.Monad.void (ArrayList.clear ((jget (body).barriers)))
        jpure (False)


usePixelIsometry :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
usePixelIsometry object_ a1 = jmethod object_ "usePixelIsometry" (\() -> (usePixelIsometry_impl (javaCast object_ :: GDTopDownMotion))) () a1

usePixelIsometry_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
usePixelIsometry_super object_ a1 = (usePixelIsometry_impl (javaCast object_ :: GDTopDownMotion)) a1

usePixelIsometry_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> IO (())
usePixelIsometry_impl this layer = do
        hoisted_N69364 <- (GDTopDownMotion.motion this layer)
        jset (hoisted_N69364).pixelIsometric (True)
        pure ()


needsBounds :: (JavaObjectClass this_) => this_ -> IO (Bool)
needsBounds object_ = jmethod object_ "needsBounds" (\() -> (needsBounds_impl (javaCast object_ :: GDTopDownMotion))) ()

needsBounds_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
needsBounds_super object_ = (needsBounds_impl (javaCast object_ :: GDTopDownMotion))

needsBounds_impl :: GDTopDownMotion -> IO (Bool)
needsBounds_impl this = do
        (HashMap.isEmpty ((jget (this).bounds)))


registerBounds :: (JavaObjectClass this_) => this_ -> String -> Int -> Double -> Double -> JavaArray (JavaArray (Double)) -> IO (())
registerBounds object_ a1 a2 a3 a4 a5 = jmethod object_ "registerBounds" (\() -> (registerBounds_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3 a4 a5

registerBounds_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Double -> Double -> JavaArray (JavaArray (Double)) -> IO (())
registerBounds_super object_ a1 a2 a3 a4 a5 = (registerBounds_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3 a4 a5

registerBounds_impl :: GDTopDownMotion -> String -> Int -> Double -> Double -> JavaArray (JavaArray (Double)) -> IO (())
registerBounds_impl this !name !animation !originX !originY polygons = do
        rectangles <- (ArrayList.new_)
        jpure (polygons) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \points -> javaIteration (pure ()) $ do
            when ((jlength (jget points)) < 6) $ do
                throwIO JavaContinue
            left <- newIORef =<< jpure ((jindex ((jget points)) (0)) :: Double)
            right <- newIORef =<< jpure ((jget left) :: Double)
            top <- newIORef =<< jpure ((jindex ((jget points)) (1)) :: Double)
            bottom <- newIORef =<< jpure ((jget top) :: Double)
            forM_ [2, 2 + (2) .. (jlength (jget points)) - 1] $ \i -> javaIteration (pure ()) $ do
                jset left ((jmin (jget left) (jindex ((jget points)) (i))))
                jset right ((jmax (jget right) (jindex ((jget points)) (i))))
                jset top ((jmin (jget top) (jindex ((jget points)) ((jint (i + 1))))))
                jset bottom ((jmax (jget bottom) (jindex ((jget points)) ((jint (i + 1))))))
            when (((jget right) > (jget left)) && ((jget bottom) > (jget top))) $ do
                Control.Monad.void (ArrayList.add rectangles (jarrayFromList [(jd2i (Prelude.fromIntegral (Prelude.floor ((jget left) - originX) :: Integer) :: Double)), (jd2i (Prelude.fromIntegral (Prelude.floor ((jget top) - originY) :: Integer) :: Double)), (jd2i (Prelude.fromIntegral (Prelude.ceiling ((jget right) - originX) :: Integer) :: Double)), (jd2i (Prelude.fromIntegral (Prelude.ceiling ((jget bottom) - originY) :: Integer) :: Double))] :: JavaArray Int))
        hoisted_N70620 <- (ArrayList.toArray rectangles (javaCast (jnewArray (0) javaNull :: JavaArray (JavaArray (Int))) :: JavaArray (JavaObject)))
        Control.Monad.void (HashMap.put ((jget (this).bounds)) (jconcatStrings [(name), ("/"), (javaToString animation)]) (javaCast hoisted_N70620 :: JavaArray (JavaArray (Int))))
        pure ()


motion :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDTopDownMotionMotion.GDTopDownMotionMotion)
motion object_ a1 = jmethod object_ "motion" (\() -> (motion_impl (javaCast object_ :: GDTopDownMotion))) () a1

motion_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDTopDownMotionMotion.GDTopDownMotionMotion)
motion_super object_ a1 = (motion_impl (javaCast object_ :: GDTopDownMotion)) a1

motion_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> IO (GDTopDownMotionMotion.GDTopDownMotionMotion)
motion_impl this layer = do
        (WeakHashMap.containsKey ((jget (this).motions)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N70921 <- (GDTopDownMotionMotion.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).motions)) layer (hoisted_N70921))
        hoisted_N70945 <- (WeakHashMap.get ((jget (this).motions)) layer)
        jpure ((javaCast hoisted_N70945 :: GDTopDownMotionMotion.GDTopDownMotionMotion))


movingAround :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (Bool)
movingAround object_ a1 a2 a3 = jmethod object_ "movingAround" (\() -> (movingAround_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3

movingAround_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (Bool)
movingAround_super object_ a1 a2 a3 = (movingAround_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3

movingAround_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (Bool)
movingAround_impl this layer !center !tolerance = do
    javaCatchReturn $ do
        (GDTopDownMotion.moving this layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        body <- (GDTopDownMotion.motion this layer)
        delta <- jpure ((((Prelude.atan2 ((jget (body).vy)) ((jget (body).vx))) * 180 / pi) - center))
        jpure (((Prelude.abs (jieeeRemainder delta (360.0))) <= tolerance))


moving :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
moving object_ a1 = jmethod object_ "moving" (\() -> (moving_impl (javaCast object_ :: GDTopDownMotion))) () a1

moving_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
moving_super object_ a1 = (moving_impl (javaCast object_ :: GDTopDownMotion)) a1

moving_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
moving_impl this layer = do
        hoisted_N71467 <- (WeakHashMap.get ((jget (this).motions)) layer)
        body <- jpure ((javaCast hoisted_N71467 :: GDTopDownMotionMotion.GDTopDownMotionMotion))
        jpure (((body /= javaNull) && ((((jget (body).vx) /= ((0 :: Double))) || ((jget (body).vy) /= ((0 :: Double)))))))


remappedControls :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> String -> String -> String -> String -> IO (())
remappedControls object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "remappedControls" (\() -> (remappedControls_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3 a4 a5 a6 a7

remappedControls_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> String -> String -> String -> String -> IO (())
remappedControls_super object_ a1 a2 a3 a4 a5 a6 a7 = (remappedControls_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3 a4 a5 a6 a7

remappedControls_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> String -> String -> String -> String -> IO (())
remappedControls_impl this layer state !behavior !up !left !down !right = do
    javaCatchReturn $ do
        (GDInstructionState.enabled state layer behavior) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        when ((Prelude.not (Prelude.null up)) && (jio (GDInstructionState.held state up))) $ do
            Control.Monad.void (GDTopDownMotion.control this layer "Up")
        when ((Prelude.not (Prelude.null left)) && (jio (GDInstructionState.held state left))) $ do
            Control.Monad.void (GDTopDownMotion.control this layer "Left")
        when ((Prelude.not (Prelude.null down)) && (jio (GDInstructionState.held state down))) $ do
            Control.Monad.void (GDTopDownMotion.control this layer "Down")
        when ((Prelude.not (Prelude.null right)) && (jio (GDInstructionState.held state right))) $ do
            Control.Monad.void (GDTopDownMotion.control this layer "Right")
    pure ()


control :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
control object_ a1 a2 = jmethod object_ "control" (\() -> (control_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2

control_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
control_super object_ a1 a2 = (control_impl (javaCast object_ :: GDTopDownMotion)) a1 a2

control_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> String -> IO (())
control_impl this layer !name = do
        body <- (GDTopDownMotion.motion this layer)
        when (Prelude.map Data.Char.toLower "Left" == Prelude.map Data.Char.toLower name) $ do
            jset (body).controls (((jget (body).controls) Data.Bits..|. 1))
        when (Prelude.map Data.Char.toLower "Right" == Prelude.map Data.Char.toLower name) $ do
            jset (body).controls (((jget (body).controls) Data.Bits..|. 2))
        when (Prelude.map Data.Char.toLower "Up" == Prelude.map Data.Char.toLower name) $ do
            jset (body).controls (((jget (body).controls) Data.Bits..|. 4))
        when (Prelude.map Data.Char.toLower "Down" == Prelude.map Data.Char.toLower name) $ do
            jset (body).controls (((jget (body).controls) Data.Bits..|. 8))
        pure ()


useNavigationCollision :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
useNavigationCollision object_ a1 = jmethod object_ "useNavigationCollision" (\() -> (useNavigationCollision_impl (javaCast object_ :: GDTopDownMotion))) () a1

useNavigationCollision_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
useNavigationCollision_super object_ a1 = (useNavigationCollision_impl (javaCast object_ :: GDTopDownMotion)) a1

useNavigationCollision_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> IO (())
useNavigationCollision_impl this layer = do
        hoisted_N72827 <- (GDTopDownMotion.motion this layer)
        jset (hoisted_N72827).navigationCollision (True)
        pure ()


separate :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
separate object_ a1 a2 = jmethod object_ "separate" (\() -> (separate_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2

separate_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
separate_super object_ a1 a2 = (separate_impl (javaCast object_ :: GDTopDownMotion)) a1 a2

separate_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
separate_impl this layer obstacle = do
        body <- (GDTopDownMotion.motion this layer)
        (ArrayList.contains ((jget (body).barriers)) obstacle) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (ArrayList.add ((jget (body).barriers)) obstacle)
        Control.Monad.void (GDTopDownMotion.pushOut this layer obstacle body)
        pure ()


pushOut :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> GDTopDownMotionMotion.GDTopDownMotionMotion -> IO (())
pushOut object_ a1 a2 a3 = jmethod object_ "pushOut" (\() -> (pushOut_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3

pushOut_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> GDTopDownMotionMotion.GDTopDownMotionMotion -> IO (())
pushOut_super object_ a1 a2 a3 = (pushOut_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3

pushOut_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> GDTopDownMotionMotion.GDTopDownMotionMotion -> IO (())
pushOut_impl this layer obstacle body = do
    javaCatchReturn $ do
        surfaces <- jpure ((jget (obstacle).tileSurfaces))
        when (surfaces /= GDGameLayer.nO_TILE_SURFACES) $ do
            forM_ [0, 0 + (4) .. (jlength surfaces) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N73339 <- (GDGameLayer.getXP obstacle)
                hoisted_N73358 <- jpure ((jindex surfaces (i)))
                hoisted_N73388 <- (GDGameLayer.getYP obstacle)
                hoisted_N73407 <- jpure ((jindex surfaces ((jint (i + 1)))))
                hoisted_N73448 <- (GDGameLayer.getXP obstacle)
                hoisted_N73467 <- jpure ((jindex surfaces ((jint (i + 2)))))
                hoisted_N73508 <- (GDGameLayer.getYP obstacle)
                Control.Monad.void (GDTopDownMotion.separateRectangle this layer body (jint (hoisted_N73339 + hoisted_N73358)) (jint (hoisted_N73388 + hoisted_N73407)) (jint (hoisted_N73448 + hoisted_N73467)) (jint (hoisted_N73508 + (jindex surfaces ((jint (i + 3)))))))
            javaReturn (())
        key <- jpure ((jconcatStrings [((jget ((jget (obstacle).gdObject)).name)), ("/"), (javaToString (jget ((jget (obstacle).gdObject)).animation))]))
        (HashMap.containsKey ((jget (this).bounds)) key) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            jpure (((javaCast (jio (HashMap.get ((jget (this).bounds)) key)) :: JavaArray (JavaArray (Int))))) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \rectangle -> javaIteration (pure ()) $ do
                hoisted_N74067 <- (GDGameLayer.getXP obstacle)
                hoisted_N74086 <- jpure ((jindex ((jget rectangle)) (0)))
                hoisted_N74112 <- (GDGameLayer.getYP obstacle)
                hoisted_N74131 <- jpure ((jindex ((jget rectangle)) (1)))
                hoisted_N74157 <- (GDGameLayer.getXP obstacle)
                hoisted_N74176 <- jpure ((jindex ((jget rectangle)) (2)))
                hoisted_N74202 <- (GDGameLayer.getYP obstacle)
                Control.Monad.void (GDTopDownMotion.separateRectangle this layer body (jint (hoisted_N74067 + hoisted_N74086)) (jint (hoisted_N74112 + hoisted_N74131)) (jint (hoisted_N74157 + hoisted_N74176)) (jint (hoisted_N74202 + (jindex ((jget rectangle)) (3)))))
        else do
            hoisted_N73858 <- (GDGameLayer.getXP obstacle)
            hoisted_N73877 <- (GDGameLayer.getYP obstacle)
            hoisted_N73901 <- (GDGameLayer.getXP obstacle)
            hoisted_N73920 <- jpure ((jget ((jget (obstacle).gdObject)).width))
            hoisted_N73957 <- (GDGameLayer.getYP obstacle)
            Control.Monad.void (GDTopDownMotion.separateRectangle this layer body (hoisted_N73858) (hoisted_N73877) (jint (hoisted_N73901 + hoisted_N73920)) (jint (hoisted_N73957 + (jget ((jget (obstacle).gdObject)).height))))
    pure ()


separateRectangle :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDTopDownMotionMotion.GDTopDownMotionMotion -> Int -> Int -> Int -> Int -> IO (())
separateRectangle object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "separateRectangle" (\() -> (separateRectangle_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3 a4 a5 a6

separateRectangle_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDTopDownMotionMotion.GDTopDownMotionMotion -> Int -> Int -> Int -> Int -> IO (())
separateRectangle_super object_ a1 a2 a3 a4 a5 a6 = (separateRectangle_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3 a4 a5 a6

separateRectangle_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> GDTopDownMotionMotion.GDTopDownMotionMotion -> Int -> Int -> Int -> Int -> IO (())
separateRectangle_impl this layer body !minX !minY !maxX !maxY = do
        x <- (GDGameLayer.getXP layer)
        y <- (GDGameLayer.getYP layer)
        key <- jpure ((jconcatStrings [((jget ((jget (layer).gdObject)).name)), ("/"), (javaToString (jget ((jget (layer).gdObject)).animation))]))
        hoisted_N74667 <- (HashMap.get ((jget (this).bounds)) key)
        shapes <- jpure ((javaCast hoisted_N74667 :: JavaArray (JavaArray (Int))))
        if (shapes /= javaNull) then do
            jpure (shapes) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \shape -> javaIteration (pure ()) $ do
                hoisted_N75032 <- (GDGameLayer.getXP layer)
                hoisted_N75051 <- jpure ((jindex ((jget shape)) (2)))
                hoisted_N75101 <- (GDGameLayer.getXP layer)
                hoisted_N75121 <- jpure ((jindex ((jget shape)) (0)))
                hoisted_N75152 <- (GDGameLayer.getYP layer)
                hoisted_N75171 <- jpure ((jindex ((jget shape)) (3)))
                hoisted_N75221 <- (GDGameLayer.getYP layer)
                Control.Monad.void (GDTopDownMotion.resolveOverlap this layer body (jint ((jint (hoisted_N75032 + hoisted_N75051)) - minX)) (jint ((jint (maxX - hoisted_N75101)) - hoisted_N75121)) (jint ((jint (hoisted_N75152 + hoisted_N75171)) - minY)) (jint ((jint (maxY - hoisted_N75221)) - (jindex ((jget shape)) (1)))))
        else do
            Control.Monad.void (GDTopDownMotion.resolveOverlap this layer body (jint ((jint (x + (jget ((jget (layer).gdObject)).width))) - minX)) (jint (maxX - x)) (jint ((jint (y + (jget ((jget (layer).gdObject)).height))) - minY)) (jint (maxY - y)))
        pure ()


resolveOverlap :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDTopDownMotionMotion.GDTopDownMotionMotion -> Int -> Int -> Int -> Int -> IO (())
resolveOverlap object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "resolveOverlap" (\() -> (resolveOverlap_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3 a4 a5 a6

resolveOverlap_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDTopDownMotionMotion.GDTopDownMotionMotion -> Int -> Int -> Int -> Int -> IO (())
resolveOverlap_super object_ a1 a2 a3 a4 a5 a6 = (resolveOverlap_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3 a4 a5 a6

resolveOverlap_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> GDTopDownMotionMotion.GDTopDownMotionMotion -> Int -> Int -> Int -> Int -> IO (())
resolveOverlap_impl this layer body !left !right !top !bottom = do
    javaCatchReturn $ do
        x <- (GDGameLayer.getXP layer)
        y <- (GDGameLayer.getYP layer)
        when ((((left <= 0) || (right <= 0)) || (top <= 0)) || (bottom <= 0)) $ do
            javaReturn (())
        if ((jmin (left) (right)) < (jmin (top) (bottom))) then do
            hoisted_N76087 <- (GDGameLayer.getZP layer)
            Control.Monad.void (GDGameLayer.setPosition layer (jint (x + ((if (left < right) then (jint (Prelude.negate left)) else right)))) y (hoisted_N76087))
            jset (body).vx ((0 :: Double))
            jset (body).remainderX ((0 :: Double))
        else do
            hoisted_N75876 <- (GDGameLayer.getZP layer)
            Control.Monad.void (GDGameLayer.setPosition layer x (jint (y + ((if (top < bottom) then (jint (Prelude.negate top)) else bottom)))) (hoisted_N75876))
            jset (body).vy ((0 :: Double))
            jset (body).remainderY ((0 :: Double))
        Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
    pure ()


ignoreDefaultControls :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
ignoreDefaultControls object_ a1 a2 = jmethod object_ "ignoreDefaultControls" (\() -> (ignoreDefaultControls_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2

ignoreDefaultControls_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
ignoreDefaultControls_super object_ a1 a2 = (ignoreDefaultControls_impl (javaCast object_ :: GDTopDownMotion)) a1 a2

ignoreDefaultControls_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> Bool -> IO (())
ignoreDefaultControls_impl this layer !ignore = do
        hoisted_N76398 <- (GDTopDownMotion.motion this layer)
        jset (hoisted_N76398).defaultControls ((if ignore then 0 else 1))
        pure ()


setting :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Double -> IO (Double)
setting object_ a1 a2 a3 = jmethod object_ "setting" (\() -> (setting_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3

setting_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Double -> IO (Double)
setting_super object_ a1 a2 a3 = (setting_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3

setting_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> Bool -> Double -> IO (Double)
setting_impl this layer !speed !initial = do
        motion <- (GDTopDownMotion.motion this layer)
        setting <- jpure ((if speed then (jget (motion).speedSetting) else (jget (motion).decelerationSetting)))
        jpure ((if (setting < ((0 :: Double))) then initial else setting))


configure :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Double -> IO (())
configure object_ a1 a2 a3 = jmethod object_ "configure" (\() -> (configure_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3

configure_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Double -> IO (())
configure_super object_ a1 a2 a3 = (configure_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3

configure_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> Bool -> Double -> IO (())
configure_impl this layer !speed !value = do
        if speed then do
            hoisted_N76927 <- (GDTopDownMotion.motion this layer)
            jset (hoisted_N76927).speedSetting ((jmax (0 :: Double) (value)))
        else do
            hoisted_N76834 <- (GDTopDownMotion.motion this layer)
            jset (hoisted_N76834).decelerationSetting ((jmax (0 :: Double) (value)))
        pure ()


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Int64 -> Bool -> Bool -> Double -> Double -> Double -> Bool -> Double -> Double -> Double -> IO (())
step object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDTopDownMotion))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12

step_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Int64 -> Bool -> Bool -> Double -> Double -> Double -> Bool -> Double -> Double -> Double -> IO (())
step_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 = (step_impl (javaCast object_ :: GDTopDownMotion)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12

step_impl :: GDTopDownMotion -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Int64 -> Bool -> Bool -> Double -> Double -> Double -> Bool -> Double -> Double -> Double -> IO (())
step_impl this layer state !elapsed !initialControls !diagonals !defaultSpeed !acceleration !defaultDeceleration !rotate !turnRate !offset !movementOffset = do
    javaCatchReturn $ do
        body <- (GDTopDownMotion.motion this layer)
        speed <- jpure ((if ((jget (body).speedSetting) < ((0 :: Double))) then defaultSpeed else (jget (body).speedSetting)))
        defaults <- jpure ((if ((jget (body).defaultControls) < 0) then initialControls else ((jget (body).defaultControls) == 1)))
        deceleration <- jpure ((if ((jget (body).decelerationSetting) < ((0 :: Double))) then defaultDeceleration else (jget (body).decelerationSetting)))
        dt <- jpure ((((Prelude.fromIntegral (jmax (0 :: Int64) (elapsed)))) * 0.001))
        keys <- jpure ((jget (body).controls))
        jset (body).controls (0)
        x <- jpure ((jint (((if ((((keys Data.Bits..&. 2)) /= 0) || (defaults && (jio (GDInstructionState.held state "Right")))) then 1 else 0)) - ((if ((((keys Data.Bits..&. 1)) /= 0) || (defaults && (jio (GDInstructionState.held state "Left")))) then 1 else 0)))))
        y <- jpure ((if ((Prelude.not diagonals) && (x /= 0)) then 0 else (jint (((if ((((keys Data.Bits..&. 8)) /= 0) || (defaults && (jio (GDInstructionState.held state "Down")))) then 1 else 0)) - ((if ((((keys Data.Bits..&. 4)) /= 0) || (defaults && (jio (GDInstructionState.held state "Up")))) then 1 else 0))))))
        grid <- jpure ((((jget (body).cellSize) > 0) && (movementOffset == ((0 :: Double)))))
        brakeX <- jpure (((grid && (x == 0)) && ((Prelude.abs (jget (body).vx)) > 0.00001)))
        brakeY <- jpure (((grid && (y == 0)) && ((Prelude.abs (jget (body).vy)) > 0.00001)))
        when (brakeX && (Prelude.not (jget (body).brakingX))) $ do
            hoisted_N78590 <- (GDGameLayer.getXP layer)
            assignedValue <- (GDTopDownMotion.stoppingCell (hoisted_N78590) (jget (body).vx) (deceleration) (jget (body).cellSize) (jget (body).offsetX))
            jset (body).targetX (assignedValue)
        when (brakeY && (Prelude.not (jget (body).brakingY))) $ do
            hoisted_N78795 <- (GDGameLayer.getYP layer)
            assignedValue <- (GDTopDownMotion.stoppingCell (hoisted_N78795) (jget (body).vy) (deceleration) (jget (body).cellSize) (jget (body).offsetY))
            jset (body).targetY (assignedValue)
        jset (body).brakingX (brakeX)
        jset (body).brakingY (brakeY)
        active <- jpure (((x /= 0) || (y /= 0)))
        heading <- jpure (((Prelude.atan2 ((Prelude.fromIntegral y)) ((Prelude.fromIntegral x))) + (movementOffset * pi / 180)))
        goalX <- jpure ((if active then (speed * (Prelude.cos heading)) else (0 :: Double)))
        goalY <- jpure ((if active then (speed * (Prelude.sin heading)) else (0 :: Double)))
        difference <- jpure ((jhypot (goalX - (jget (body).vx)) (goalY - (jget (body).vy))))
        limit <- jpure ((dt * ((if active then acceleration else deceleration))))
        if (difference <= limit) then do
            jset (body).vx (goalX)
            jset (body).vy (goalY)
        else do
            jset (body).vx (((jget (body).vx) + ((((goalX - (jget (body).vx))) * limit) / difference)))
            jset (body).vy (((jget (body).vy) + ((((goalY - (jget (body).vy))) * limit) / difference)))
        when brakeX $ do
            hoisted_N79949 <- jpure ((jget (body).targetX))
            hoisted_N79968 <- (GDGameLayer.getXP layer)
            assignedValue <- (GDTopDownMotion.arrivalVelocity (jint (hoisted_N79949 - hoisted_N79968)) (speed) (deceleration) (dt))
            jset (body).vx (assignedValue)
            when (Prelude.not diagonals) $ do
                jset (body).vy ((0 :: Double))
        when brakeY $ do
            hoisted_N80169 <- jpure ((jget (body).targetY))
            hoisted_N80188 <- (GDGameLayer.getYP layer)
            assignedValue <- (GDTopDownMotion.arrivalVelocity (jint (hoisted_N80169 - hoisted_N80188)) (speed) (deceleration) (dt))
            jset (body).vy (assignedValue)
            when (Prelude.not diagonals) $ do
                jset (body).vx ((0 :: Double))
        (GDTopDownMotion.moving this layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (ArrayList.clear ((jget (body).barriers)))
            javaReturn (())
        jset (body).movementAngle (((Prelude.atan2 ((jget (body).vy)) ((jget (body).vx))) * 180 / pi))
        readIORef (body).pixelIsometric >>= \javaGuardValue_ -> if javaGuardValue_ then do
            projected <- jpure (((Prelude.sqrt (0.5)) * dt))
            jset (body).remainderX (((jget (body).remainderX) + ((((jget (body).vx) - (jget (body).vy))) * projected)))
            jset (body).remainderY (((jget (body).remainderY) + (((((jget (body).vx) + (jget (body).vy))) * projected) * 0.5)))
        else do
            jset (body).remainderX (((jget (body).remainderX) + ((jget (body).vx) * dt)))
            jset (body).remainderY (((jget (body).remainderY) + ((jget (body).vy) * dt)))
        dx <- jpure ((jd2i (jget (body).remainderX)))
        dy <- jpure ((jd2i (jget (body).remainderY)))
        jset (body).remainderX (((jget (body).remainderX) - (Prelude.fromIntegral dx)))
        jset (body).remainderY (((jget (body).remainderY) - (Prelude.fromIntegral dy)))
        when rotate $ do
            hoisted_N81229 <- jpure ((jget (body).vy))
            hoisted_N81248 <- jpure ((jget (body).vx))
            hoisted_N81285 <- (GDObject.angle_j0 ((jget (layer).gdObject)))
            diff <- jpure ((jieeeRemainder ((((Prelude.atan2 (hoisted_N81229) (hoisted_N81248)) * 180 / pi) + offset) - ((Prelude.fromIntegral hoisted_N81285))) (360 :: Double)))
            jset (body).remainderAngle (((jget (body).remainderAngle) + (jmax ((Prelude.negate turnRate) * dt) (jmin (diff) (turnRate * dt)))))
            change <- jpure ((jd2i (jget (body).remainderAngle)))
            jset (body).remainderAngle (((jget (body).remainderAngle) - (Prelude.fromIntegral change)))
            when (change /= 0) $ do
                hoisted_N81649 <- (GDObject.angle_j0 ((jget (layer).gdObject)))
                Control.Monad.void (GDObject.setAngle_j2 ((jget (layer).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral ((jint (((Prelude.fromIntegral (Prelude.fromIntegral hoisted_N81649 :: Int))) + change))) :: Int16)) layer)
        when (brakeX && ((jint ((jio (GDGameLayer.getXP layer)) + dx)) == (jget (body).targetX))) $ do
            jset (body).vx ((0 :: Double))
            jset (body).remainderX ((0 :: Double))
        when (brakeY && ((jint ((jio (GDGameLayer.getYP layer)) + dy)) == (jget (body).targetY))) $ do
            jset (body).vy ((0 :: Double))
            jset (body).remainderY ((0 :: Double))
        hoisted_N82059 <- (GDGameLayer.getXP layer)
        nextX <- newIORef =<< jpure ((jint (hoisted_N82059 + dx)) :: Int)
        hoisted_N82116 <- (GDGameLayer.getYP layer)
        nextY <- newIORef =<< jpure ((jint (hoisted_N82116 + dy)) :: Int)
        readIORef (body).navigationCollision >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not (jio (GDPathMotion.traversable ((jget (state).navigation)) (jget nextX) (jget nextY))))) $ do
            (GDPathMotion.traversable ((jget (state).navigation)) (jget nextX) (jio (GDGameLayer.getYP layer))) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                assignedValue <- (GDGameLayer.getYP layer)
                jset nextY (assignedValue)
            else (GDPathMotion.traversable ((jget (state).navigation)) (jio (GDGameLayer.getXP layer)) (jget nextY)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                assignedValue <- (GDGameLayer.getXP layer)
                jset nextX (assignedValue)
            else do
                assignedValue <- (GDGameLayer.getXP layer)
                jset nextX (assignedValue)
                assignedValue <- (GDGameLayer.getYP layer)
                jset nextY (assignedValue)
        jset (body).navigationCollision (False)
        hoisted_N82627 <- (GDGameLayer.getZP layer)
        Control.Monad.void (GDGameLayer.setPosition layer (jget nextX) (jget nextY) (hoisted_N82627))
        Control.Monad.void (GDGameLayer.updateGDObject layer (elapsed))
        jpure ((jget (body).barriers)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \barrier -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget barrier))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (GDTopDownMotion.pushOut this layer (jget barrier) body)
        Control.Monad.void (ArrayList.clear ((jget (body).barriers)))
    pure ()

-- Java nested class GDTopDownMotionMotion: move it to its own module GDTopDownMotionMotion

