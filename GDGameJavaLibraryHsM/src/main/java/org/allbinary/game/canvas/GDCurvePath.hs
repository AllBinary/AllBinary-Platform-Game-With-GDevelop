{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDCurvePath where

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
import qualified Track -- same package or java.lang
import qualified GDCurvePathMotion -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDCurvePath = GDCurvePath
    { header_ :: JavaHeader
    , paths :: IORef (HashMap.HashMap)
    , motions :: IORef (WeakHashMap.WeakHashMap)
    }

instance JavaNull GDCurvePath where
    javaNull = javaNullRecord "GDCurvePath"

instance JavaEquals GDCurvePath where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCurvePath where
    (==) = jrecordEquals

instance JavaObjectClass GDCurvePath where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDCurvePath"

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "paths" GDCurvePath a where
    jfieldOf object = object.paths

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "motions" GDCurvePath a where
    jfieldOf object = object.motions

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDCurvePath
newRecord_ = do
    header_ <- newJavaHeader
    paths <- newIORef javaNull
    motions <- newIORef javaNull
    let this = GDCurvePath header_ paths motions
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -> create_impl this)
    jregisterMethod header_ "endpoint" (\() -> endpoint_impl this)
    jregisterMethod header_ "scale" (\() -> scale_impl this)
    jregisterMethod header_ "assign" (\() -> assign_impl this)
    jregisterMethod header_ "position" (\() -> position_impl this)
    jregisterMethod header_ "accelerate" (\() -> accelerate_impl this)
    jregisterMethod header_ "speed" (\() -> speed_impl this)
    jregisterMethod header_ "angle" (\() -> angle_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: GDCurvePath -> IO ()
initFields_ this = do
    jset this.paths =<< (HashMap.new_)
    jset this.motions =<< (WeakHashMap.new_)
    pure ()

new_ :: IO GDCurvePath
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDCurvePath -> IO ()
init_ this = do
    initFields_ this


create :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
create object_ a1 a2 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: GDCurvePath))) () a1 a2

create_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
create_super object_ a1 a2 = (create_impl (javaCast object_ :: GDCurvePath)) a1 a2

create_impl :: GDCurvePath -> String -> String -> IO (())
create_impl this !name !svg = do
        track <- (Track.new_)
        Control.Monad.void (Track.parse track svg)
        Control.Monad.void (HashMap.put ((jget (this).paths)) name track)
        pure ()


endpoint :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Double)
endpoint object_ a1 a2 = jmethod object_ "endpoint" (\() -> (endpoint_impl (javaCast object_ :: GDCurvePath))) () a1 a2

endpoint_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Double)
endpoint_super object_ a1 a2 = (endpoint_impl (javaCast object_ :: GDCurvePath)) a1 a2

endpoint_impl :: GDCurvePath -> String -> Bool -> IO (Double)
endpoint_impl this !name !horizontal = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).paths)) name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((0 :: Double) :: Double)
        hoisted_N70562 <- (HashMap.get ((jget (this).paths)) name)
        track <- jpure ((javaCast hoisted_N70562 :: Track.Track))
        jpure ((if horizontal then (jget (track).x) else (jget (track).y)))


scale :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> IO (())
scale object_ a1 a2 a3 = jmethod object_ "scale" (\() -> (scale_impl (javaCast object_ :: GDCurvePath))) () a1 a2 a3

scale_super :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> IO (())
scale_super object_ a1 a2 a3 = (scale_impl (javaCast object_ :: GDCurvePath)) a1 a2 a3

scale_impl :: GDCurvePath -> String -> Double -> Double -> IO (())
scale_impl this !name !x !y = do
        result <- (Track.new_)
        jpure ((jget (((javaCast (jio (HashMap.get ((jget (this).paths)) name)) :: Track.Track))).points)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: JavaArray (Double)) >>= \point -> javaIteration (pure ()) $ do
            Control.Monad.void (Track.add result (x * (jindex ((jget point)) (0))) (y * (jindex ((jget point)) (1))))
        Control.Monad.void (HashMap.put ((jget (this).paths)) name result)
        pure ()


assign :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
assign object_ a1 a2 a3 = jmethod object_ "assign" (\() -> (assign_impl (javaCast object_ :: GDCurvePath))) () a1 a2 a3

assign_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
assign_super object_ a1 a2 a3 = (assign_impl (javaCast object_ :: GDCurvePath)) a1 a2 a3

assign_impl :: GDCurvePath -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
assign_impl this owner !name !repeat = do
        hoisted_N71187 <- (HashMap.get ((jget (this).paths)) name)
        hoisted_N71171 <- (GDCurvePathMotion.new_3 (javaCast hoisted_N71187 :: Track.Track) owner repeat)
        Control.Monad.void (WeakHashMap.put ((jget (this).motions)) owner (hoisted_N71171))
        pure ()


position :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
position object_ a1 a2 = jmethod object_ "position" (\() -> (position_impl (javaCast object_ :: GDCurvePath))) () a1 a2

position_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
position_super object_ a1 a2 = (position_impl (javaCast object_ :: GDCurvePath)) a1 a2

position_impl :: GDCurvePath -> GDGameLayer.GDGameLayer -> Double -> IO (())
position_impl this owner !offset = do
        (WeakHashMap.containsKey ((jget (this).motions)) owner) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N71415 <- (WeakHashMap.get ((jget (this).motions)) owner)
            jset (((javaCast hoisted_N71415 :: GDCurvePathMotion.GDCurvePathMotion))).offset (offset)
        pure ()


accelerate :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
accelerate object_ a1 a2 a3 = jmethod object_ "accelerate" (\() -> (accelerate_impl (javaCast object_ :: GDCurvePath))) () a1 a2 a3

accelerate_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
accelerate_super object_ a1 a2 a3 = (accelerate_impl (javaCast object_ :: GDCurvePath)) a1 a2 a3

accelerate_impl :: GDCurvePath -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
accelerate_impl this owner !target !amount = do
    javaCatchReturn $ do
        (WeakHashMap.containsKey ((jget (this).motions)) owner) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        hoisted_N71621 <- (WeakHashMap.get ((jget (this).motions)) owner)
        motion <- jpure ((javaCast hoisted_N71621 :: GDCurvePathMotion.GDCurvePathMotion))
        jset (motion).target (target)
        jset (motion).acceleration ((Prelude.abs amount))
    pure ()


speed :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
speed object_ a1 = jmethod object_ "speed" (\() -> (speed_impl (javaCast object_ :: GDCurvePath))) () a1

speed_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
speed_super object_ a1 = (speed_impl (javaCast object_ :: GDCurvePath)) a1

speed_impl :: GDCurvePath -> GDGameLayer.GDGameLayer -> IO (Double)
speed_impl this owner = do
        hoisted_N71873 <- (WeakHashMap.containsKey ((jget (this).motions)) owner)
        jpure ((if hoisted_N71873 then (jget (((javaCast (jio (WeakHashMap.get ((jget (this).motions)) owner)) :: GDCurvePathMotion.GDCurvePathMotion))).speed) else (0 :: Double)))


angle :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
angle object_ a1 = jmethod object_ "angle" (\() -> (angle_impl (javaCast object_ :: GDCurvePath))) () a1

angle_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
angle_super object_ a1 = (angle_impl (javaCast object_ :: GDCurvePath)) a1

angle_impl :: GDCurvePath -> GDGameLayer.GDGameLayer -> IO (Double)
angle_impl this owner = do
        hoisted_N72045 <- (WeakHashMap.containsKey ((jget (this).motions)) owner)
        jpure ((if hoisted_N72045 then (jget (((javaCast (jio (WeakHashMap.get ((jget (this).motions)) owner)) :: GDCurvePathMotion.GDCurvePathMotion))).angle) else (0 :: Double)))


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
step object_ a1 a2 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDCurvePath))) () a1 a2

step_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
step_super object_ a1 a2 = (step_impl (javaCast object_ :: GDCurvePath)) a1 a2

step_impl :: GDCurvePath -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
step_impl this layer !delta = do
    javaCatchReturn $ do
        (WeakHashMap.containsKey ((jget (this).motions)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        hoisted_N72281 <- (WeakHashMap.get ((jget (this).motions)) layer)
        motion <- jpure ((javaCast hoisted_N72281 :: GDCurvePathMotion.GDCurvePathMotion))
        change <- jpure ((((jget (motion).acceleration) * ((Prelude.fromIntegral delta))) / 1000.0))
        jset (motion).speed (((jget (motion).speed) + (jmax (Prelude.negate change) (jmin (change) ((jget (motion).target) - (jget (motion).speed))))))
        track <- jpure ((jget (motion).track))
        jset (motion).offset (((jget (motion).offset) + (((jget (motion).speed) * ((Prelude.fromIntegral delta))) / 1000.0)))
        readIORef (motion).repeat >>= \javaGuardValue_ -> if javaGuardValue_ then do
            jset (motion).offset (((jget (motion).offset) - ((Prelude.fromIntegral (Prelude.floor ((jget (motion).offset) / (jget (track).length)) :: Integer) :: Double) * (jget (track).length))))
        else do
            jset (motion).offset ((jmax (0 :: Double) (jmin (jget (track).length) (jget (motion).offset))))
        hoisted_N72986 <- (ArrayList.size ((jget (track).points)))
        high <- newIORef =<< jpure ((jint (hoisted_N72986 - 1)) :: Int)
        low <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jint ((jget high) - (jget low))) > 1) $ javaIteration (loop) $ do
            middle <- jpure ((jidiv ((jint ((jget high) + (jget low)))) 2))
            if ((jindex (((javaCast (jio (ArrayList.get ((jget (track).points)) middle)) :: JavaArray (Double)))) (2)) < (jget (motion).offset)) then do
                jset low (middle)
            else do
                jset high (middle)
        hoisted_N73357 <- (ArrayList.get ((jget (track).points)) (jget low))
        a <- jpure ((javaCast hoisted_N73357 :: JavaArray (Double)))
        hoisted_N73441 <- (ArrayList.get ((jget (track).points)) (jget high))
        b <- jpure ((javaCast hoisted_N73441 :: JavaArray (Double)))
        hoisted_N73537 <- jpure ((jget (motion).offset))
        hoisted_N73556 <- jpure ((jindex a (2)))
        t <- jpure ((((hoisted_N73537 - hoisted_N73556)) / (jmax (0.000001) ((jindex b (2)) - (jindex a (2))))))
        jset (motion).angle ((((Prelude.atan2 (((jindex b (1)) - (jindex a (1)))) (((jindex b (0)) - (jindex a (0))))) * 180 / pi) + ((Prelude.fromIntegral ((if ((jget (motion).speed) < ((0 :: Double))) then 180 else 0))))))
        readIORef (motion).angle >>= \javaGuardValue_ -> when (javaGuardValue_ < ((0 :: Double))) $ do
            jset (motion).angle (((jget (motion).angle) + 360.0))
        Control.Monad.void (GDObject.setX ((jget (layer).gdObject)) (jint (Prelude.fromIntegral (jroundd (((jget (motion).x) + (jindex a (0))) + ((((jindex b (0)) - (jindex a (0)))) * t))))))
        Control.Monad.void (GDObject.setY ((jget (layer).gdObject)) (jint (Prelude.fromIntegral (jroundd (((jget (motion).y) + (jindex a (1))) + ((((jindex b (1)) - (jindex a (1)))) * t))))))
        Control.Monad.void (GDGameLayer.updatePosition layer)
    pure ()

-- Java nested class Track: move it to its own module Track
-- Java nested class GDCurvePathMotion: move it to its own module GDCurvePathMotion

