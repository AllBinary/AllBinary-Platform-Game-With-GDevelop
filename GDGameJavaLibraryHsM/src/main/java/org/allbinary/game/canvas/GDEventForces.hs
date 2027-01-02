{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDEventForces where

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
import qualified GDEventForcesMotion -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDEventForces = GDEventForces
    { header_ :: JavaHeader
    , motions :: IORef (WeakHashMap.WeakHashMap)
    }

instance JavaNull GDEventForces where
    javaNull = javaNullRecord "GDEventForces"

instance JavaEquals GDEventForces where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDEventForces where
    (==) = jrecordEquals

instance JavaObjectClass GDEventForces where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDEventForces"

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "motions" GDEventForces a where
    jfieldOf object = object.motions

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDEventForces
newRecord_ = do
    header_ <- newJavaHeader
    motions <- newIORef javaNull
    let this = GDEventForces header_ motions
    jregisterLevel header_ this
    jregisterMethod header_ "setVelocity" (\() -> setVelocity_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "speed" (\() -> speed_impl this)
    jregisterMethod header_ "angle" (\() -> angle_impl this)
    jregisterMethod header_ "reflectNormal" (\() -> reflectNormal_impl this)
    jregisterMethod header_ "reflect" (\() -> reflect_impl this)
    jregisterMethod header_ "stop" (\() -> stop_impl this)
    jregisterMethod header_ "impulse" (\() -> impulse_impl this)
    jregisterMethod header_ "component" (\() -> component_impl this)
    jregisterMethod header_ "impulseXY" (\() -> impulseXY_j4_impl this)
    jregisterMethod header_ "impulseXY_5" (\() -> impulseXY_j5_impl this)
    jregisterMethod header_ "moveBy" (\() -> moveBy_impl this)
    jregisterMethod header_ "rotate" (\() -> rotate_impl this)
    jregisterMethod header_ "advance" (\() -> advance_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    pure this

initFields_ :: GDEventForces -> IO ()
initFields_ this = do
    jset this.motions =<< (WeakHashMap.new_)
    pure ()

new_ :: IO GDEventForces
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDEventForces -> IO ()
init_ this = do
    initFields_ this


setVelocity :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
setVelocity object_ a1 a2 a3 = jmethod object_ "setVelocity" (\() -> (setVelocity_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3

setVelocity_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
setVelocity_super object_ a1 a2 a3 = (setVelocity_impl (javaCast object_ :: GDEventForces)) a1 a2 a3

setVelocity_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
setVelocity_impl this layer !x !y = do
        motion <- (GDEventForcesMotion.new_)
        jset (motion).vx (x)
        jset (motion).vy (y)
        Control.Monad.void (WeakHashMap.put ((jget (this).motions)) (jget (layer).gdObject) motion)
        pure ()


add :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
add object_ a1 a2 a3 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3

add_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
add_super object_ a1 a2 a3 = (add_impl (javaCast object_ :: GDEventForces)) a1 a2 a3

add_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
add_impl this layer !degrees !speed = do
        (WeakHashMap.containsKey ((jget (this).motions)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N66333 <- jpure ((jget (layer).gdObject))
            hoisted_N66354 <- (GDEventForcesMotion.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).motions)) (hoisted_N66333) (hoisted_N66354))
        hoisted_N66393 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        motion <- jpure ((javaCast hoisted_N66393 :: GDEventForcesMotion.GDEventForcesMotion))
        jset (motion).vx (((jget (motion).vx) + ((Prelude.cos (degrees * pi / 180)) * speed)))
        jset (motion).vy (((jget (motion).vy) + ((Prelude.sin (degrees * pi / 180)) * speed)))
        pure ()


speed :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
speed object_ a1 = jmethod object_ "speed" (\() -> (speed_impl (javaCast object_ :: GDEventForces))) () a1

speed_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
speed_super object_ a1 = (speed_impl (javaCast object_ :: GDEventForces)) a1

speed_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> IO (Double)
speed_impl this layer = do
    javaCatchReturn $ do
        (WeakHashMap.containsKey ((jget (this).motions)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((0 :: Double) :: Double)
        hoisted_N66839 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        motion <- jpure ((javaCast hoisted_N66839 :: GDEventForcesMotion.GDEventForcesMotion))
        jpure ((jhypot (jget (motion).vx) (jget (motion).vy)))


angle :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
angle object_ a1 = jmethod object_ "angle" (\() -> (angle_impl (javaCast object_ :: GDEventForces))) () a1

angle_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
angle_super object_ a1 = (angle_impl (javaCast object_ :: GDEventForces)) a1

angle_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> IO (Double)
angle_impl this layer = do
    javaCatchReturn $ do
        (WeakHashMap.containsKey ((jget (this).motions)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N67090 <- (GDObject.forceAngle_Method ((jget (layer).gdObject)))
            javaReturn ((Prelude.fromIntegral hoisted_N67090) :: Double)
        hoisted_N67147 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        motion <- jpure ((javaCast hoisted_N67147 :: GDEventForcesMotion.GDEventForcesMotion))
        jpure (((let { remainderLeft_ = ((((360 :: Double)) + ((Prelude.atan2 ((jget (motion).vy)) ((jget (motion).vx))) * 180 / pi))); remainderRight_ = ((360 :: Double)) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))


reflectNormal :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
reflectNormal object_ a1 a2 a3 = jmethod object_ "reflectNormal" (\() -> (reflectNormal_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3

reflectNormal_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
reflectNormal_super object_ a1 a2 a3 = (reflectNormal_impl (javaCast object_ :: GDEventForces)) a1 a2 a3

reflectNormal_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
reflectNormal_impl this layer !nx !ny = do
    javaCatchReturn $ do
        (WeakHashMap.containsKey ((jget (this).motions)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        hoisted_N67480 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        motion <- jpure ((javaCast hoisted_N67480 :: GDEventForcesMotion.GDEventForcesMotion))
        dot <- jpure ((((jget (motion).vx) * nx) + ((jget (motion).vy) * ny)))
        when (dot >= ((0 :: Double))) $ do
            javaReturn (())
        jset (motion).vx (((jget (motion).vx) - ((((2 :: Double)) * dot) * nx)))
        jset (motion).vy (((jget (motion).vy) - ((((2 :: Double)) * dot) * ny)))
        jset (motion).xFraction ((0 :: Double))
        jset (motion).yFraction ((0 :: Double))
    pure ()


reflect :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Int -> IO (())
reflect object_ a1 a2 a3 = jmethod object_ "reflect" (\() -> (reflect_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3

reflect_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Int -> IO (())
reflect_super object_ a1 a2 a3 = (reflect_impl (javaCast object_ :: GDEventForces)) a1 a2 a3

reflect_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Bool -> Int -> IO (())
reflect_impl this layer !horizontal !sign = do
    javaCatchReturn $ do
        (WeakHashMap.containsKey ((jget (this).motions)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        hoisted_N68094 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        motion <- jpure ((javaCast hoisted_N68094 :: GDEventForcesMotion.GDEventForcesMotion))
        if horizontal then do
            jset (motion).vx ((((Prelude.fromIntegral sign)) * (Prelude.abs (jget (motion).vx))))
            jset (motion).xFraction ((0 :: Double))
        else do
            jset (motion).vy ((((Prelude.fromIntegral sign)) * (Prelude.abs (jget (motion).vy))))
            jset (motion).yFraction ((0 :: Double))
    pure ()


stop :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
stop object_ a1 = jmethod object_ "stop" (\() -> (stop_impl (javaCast object_ :: GDEventForces))) () a1

stop_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
stop_super object_ a1 = (stop_impl (javaCast object_ :: GDEventForces)) a1

stop_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> IO (())
stop_impl this layer = do
        Control.Monad.void (WeakHashMap.remove ((jget (this).motions)) (jget (layer).gdObject))
        Control.Monad.void (GDGameLayer.stopForce layer)
        pure ()


-- throws Exception
impulse :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> IO (())
impulse object_ a1 a2 a3 a4 = jmethod object_ "impulse" (\() -> (impulse_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3 a4

impulse_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> IO (())
impulse_super object_ a1 a2 a3 a4 = (impulse_impl (javaCast object_ :: GDEventForces)) a1 a2 a3 a4

impulse_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> IO (())
impulse_impl this layer !degrees !speed !elapsed = do
    javaCatchReturn $ do
        when ((elapsed <= ((0 :: Int64))) || (jio (GDGameLayer.isDestroyed layer))) $ do
            javaReturn (())
        (WeakHashMap.containsKey ((jget (this).motions)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N68819 <- jpure ((jget (layer).gdObject))
            hoisted_N68840 <- (GDEventForcesMotion.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).motions)) (hoisted_N68819) (hoisted_N68840))
        hoisted_N68879 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        motion <- jpure ((javaCast hoisted_N68879 :: GDEventForcesMotion.GDEventForcesMotion))
        distance <- jpure (((speed * ((Prelude.fromIntegral elapsed))) / 1000.0))
        Control.Monad.void (GDEventForces.advance this layer motion ((Prelude.cos (degrees * pi / 180)) * distance) ((Prelude.sin (degrees * pi / 180)) * distance) (elapsed))
    pure ()


component :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Int64 -> IO (Double)
component object_ a1 a2 a3 = jmethod object_ "component" (\() -> (component_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3

component_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Int64 -> IO (Double)
component_super object_ a1 a2 a3 = (component_impl (javaCast object_ :: GDEventForces)) a1 a2 a3

component_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Bool -> Int64 -> IO (Double)
component_impl this layer !horizontal !frame = do
    javaCatchReturn $ do
        hoisted_N69353 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        motion <- jpure ((javaCast hoisted_N69353 :: GDEventForcesMotion.GDEventForcesMotion))
        when (motion == javaNull) $ do
            javaReturn ((0 :: Double) :: Double)
        base_ <- jpure ((if horizontal then (jget (motion).vx) else (jget (motion).vy)))
        readIORef (motion).impulseFrame >>= \javaGuardValue_ -> when (javaGuardValue_ /= frame) $ do
            javaReturn (base_ :: Double)
        jpure ((base_ + ((if horizontal then (jget (motion).frameX) else (jget (motion).frameY)))))


impulseXY_j4 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> IO (())
impulseXY_j4 object_ a1 a2 a3 a4 = jmethod object_ "impulseXY" (\() -> (impulseXY_j4_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3 a4

impulseXY_j4_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> IO (())
impulseXY_j4_super object_ a1 a2 a3 a4 = (impulseXY_j4_impl (javaCast object_ :: GDEventForces)) a1 a2 a3 a4

impulseXY_j4_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> IO (())
impulseXY_j4_impl this layer !vx !vy !elapsed = do
        Control.Monad.void (GDEventForces.moveBy this layer ((vx * ((Prelude.fromIntegral elapsed))) / 1000.0) ((vy * ((Prelude.fromIntegral elapsed))) / 1000.0) (elapsed))
        pure ()


impulseXY_j5 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> Int64 -> IO (())
impulseXY_j5 object_ a1 a2 a3 a4 a5 = jmethod object_ "impulseXY_5" (\() -> (impulseXY_j5_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3 a4 a5

impulseXY_j5_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> Int64 -> IO (())
impulseXY_j5_super object_ a1 a2 a3 a4 a5 = (impulseXY_j5_impl (javaCast object_ :: GDEventForces)) a1 a2 a3 a4 a5

impulseXY_j5_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> Int64 -> IO (())
impulseXY_j5_impl this layer !vx !vy !elapsed !frame = do
        Control.Monad.void (GDEventForces.impulseXY_j4 this layer (vx) (vy) (elapsed))
        hoisted_N70108 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        motion <- jpure ((javaCast hoisted_N70108 :: GDEventForcesMotion.GDEventForcesMotion))
        readIORef (motion).impulseFrame >>= \javaGuardValue_ -> when (javaGuardValue_ /= frame) $ do
            jset (motion).frameX ((0 :: Double))
            jset (motion).frameY ((0 :: Double))
            jset (motion).impulseFrame (frame)
        jset (motion).frameX (((jget (motion).frameX) + vx))
        jset (motion).frameY (((jget (motion).frameY) + vy))
        pure ()

-- The Java overloads of impulseXY by their parameter count
class JArity_GDEventForces_impulseXY f_ where
    impulseXY :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Double), a3 ~ (Double), a4 ~ (Int64), r_ ~ (())) => JArity_GDEventForces_impulseXY (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    impulseXY = impulseXY_j4
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Double), a3 ~ (Double), a4 ~ (Int64), a5 ~ (Int64), r_ ~ (())) => JArity_GDEventForces_impulseXY (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> IO r_) where
    impulseXY = impulseXY_j5


moveBy :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> IO (())
moveBy object_ a1 a2 a3 a4 = jmethod object_ "moveBy" (\() -> (moveBy_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3 a4

moveBy_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> IO (())
moveBy_super object_ a1 a2 a3 a4 = (moveBy_impl (javaCast object_ :: GDEventForces)) a1 a2 a3 a4

moveBy_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Double -> Double -> Int64 -> IO (())
moveBy_impl this layer !dx !dy !elapsed = do
        (WeakHashMap.containsKey ((jget (this).motions)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N70638 <- jpure ((jget (layer).gdObject))
            hoisted_N70659 <- (GDEventForcesMotion.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).motions)) (hoisted_N70638) (hoisted_N70659))
        hoisted_N70707 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        Control.Monad.void (GDEventForces.advance this layer (javaCast hoisted_N70707 :: GDEventForcesMotion.GDEventForcesMotion) (dx) (dy) (elapsed))
        pure ()


-- throws Exception
rotate :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
rotate object_ a1 a2 = jmethod object_ "rotate" (\() -> (rotate_impl (javaCast object_ :: GDEventForces))) () a1 a2

rotate_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
rotate_super object_ a1 a2 = (rotate_impl (javaCast object_ :: GDEventForces)) a1 a2

rotate_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> Double -> IO (())
rotate_impl this layer !degrees = do
        (WeakHashMap.containsKey ((jget (this).motions)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N71009 <- jpure ((jget (layer).gdObject))
            hoisted_N71030 <- (GDEventForcesMotion.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).motions)) (hoisted_N71009) (hoisted_N71030))
        hoisted_N71069 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
        motion <- jpure ((javaCast hoisted_N71069 :: GDEventForcesMotion.GDEventForcesMotion))
        jset (motion).angleFraction (((jget (motion).angleFraction) + degrees))
        turn <- jpure ((jint (Prelude.fromIntegral (jroundd (jget (motion).angleFraction)))))
        jset (motion).angleFraction (((jget (motion).angleFraction) - (Prelude.fromIntegral turn)))
        when (turn /= 0) $ do
            hoisted_N71376 <- (GDObject.angle_j0 ((jget (layer).gdObject)))
            Control.Monad.void (GDObject.setAngle_j2 ((jget (layer).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral ((jint (((Prelude.fromIntegral (Prelude.fromIntegral hoisted_N71376 :: Int))) + turn))) :: Int16)) layer)
        pure ()


advance :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDEventForcesMotion.GDEventForcesMotion -> Double -> Double -> Int64 -> IO (())
advance object_ a1 a2 a3 a4 a5 = jmethod object_ "advance" (\() -> (advance_impl (javaCast object_ :: GDEventForces))) () a1 a2 a3 a4 a5

advance_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDEventForcesMotion.GDEventForcesMotion -> Double -> Double -> Int64 -> IO (())
advance_super object_ a1 a2 a3 a4 a5 = (advance_impl (javaCast object_ :: GDEventForces)) a1 a2 a3 a4 a5

advance_impl :: GDEventForces -> GDGameLayer.GDGameLayer -> GDEventForcesMotion.GDEventForcesMotion -> Double -> Double -> Int64 -> IO (())
advance_impl this layer motion !x !y !elapsed = do
        jset (motion).xFraction (((jget (motion).xFraction) + x))
        jset (motion).yFraction (((jget (motion).yFraction) + y))
        dx <- jpure ((jint (Prelude.fromIntegral (jroundd (jget (motion).xFraction)))))
        dy <- jpure ((jint (Prelude.fromIntegral (jroundd (jget (motion).yFraction)))))
        jset (motion).xFraction (((jget (motion).xFraction) - (Prelude.fromIntegral dx)))
        jset (motion).yFraction (((jget (motion).yFraction) - (Prelude.fromIntegral dy)))
        hoisted_N71852 <- (GDGameLayer.getXP layer)
        hoisted_N71886 <- (GDGameLayer.getYP layer)
        hoisted_N71915 <- (GDGameLayer.getZP layer)
        Control.Monad.void (GDGameLayer.setPosition layer (jint (hoisted_N71852 + dx)) (jint (hoisted_N71886 + dy)) (hoisted_N71915))
        Control.Monad.void (GDGameLayer.updateGDObject layer (elapsed))
        pure ()


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int64 -> IO (())
step object_ a1 a2 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDEventForces))) () a1 a2

step_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int64 -> IO (())
step_super object_ a1 a2 = (step_impl (javaCast object_ :: GDEventForces)) a1 a2

step_impl :: GDEventForces -> BasicArrayList.BasicArrayList -> Int64 -> IO (())
step_impl this layers !elapsed = do
    javaCatchReturn $ do
        when (elapsed <= ((0 :: Int64))) $ do
            javaReturn (())
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N72184 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N72184 :: GDGameLayer.GDGameLayer))
            when ((Prelude.not (jio (WeakHashMap.containsKey ((jget (this).motions)) (jget (layer).gdObject)))) || (jio (GDGameLayer.isDestroyed layer))) $ do
                throwIO JavaContinue
            hoisted_N72355 <- (WeakHashMap.get ((jget (this).motions)) (jget (layer).gdObject))
            motion <- jpure ((javaCast hoisted_N72355 :: GDEventForcesMotion.GDEventForcesMotion))
            Control.Monad.void (GDEventForces.advance this layer motion (((jget (motion).vx) * ((Prelude.fromIntegral elapsed))) / 1000.0) (((jget (motion).vy) * ((Prelude.fromIntegral elapsed))) / 1000.0) (elapsed))
    pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDEventForces))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDEventForces))

reset_impl :: GDEventForces -> IO (())
reset_impl this = do
        Control.Monad.void (WeakHashMap.clear ((jget (this).motions)))
        pure ()

-- Java nested class GDEventForcesMotion: move it to its own module GDEventForcesMotion

