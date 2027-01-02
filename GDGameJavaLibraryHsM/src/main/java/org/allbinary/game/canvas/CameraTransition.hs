{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module CameraTransition where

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
import qualified GDInstructionState -- same package or java.lang
import qualified GDPositionTweens -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashSet -- java.util.HashSet
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data CameraTransition = CameraTransition
    { header_ :: JavaHeader
    , state :: IORef (GDInstructionState.GDInstructionState)
    , name :: IORef (String)
    , layer :: IORef (String)
    , easing :: IORef (String)
    , fromX :: IORef (Int)
    , fromY :: IORef (Int)
    , toX :: IORef (Double)
    , toY :: IORef (Double)
    , start :: IORef (Int64)
    , duration :: IORef (Int64)
    }

instance JavaNull CameraTransition where
    javaNull = javaNullRecord "CameraTransition"

instance JavaEquals CameraTransition where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CameraTransition where
    (==) = jrecordEquals

instance JavaObjectClass CameraTransition where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.CameraTransition"

instance (a ~ (GDInstructionState.GDInstructionState)) => JavaFieldOf.JFieldOf "state" CameraTransition a where
    jfieldOf object = object.state

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" CameraTransition a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "layer" CameraTransition a where
    jfieldOf object = object.layer

instance (a ~ (String)) => JavaFieldOf.JFieldOf "easing" CameraTransition a where
    jfieldOf object = object.easing

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fromX" CameraTransition a where
    jfieldOf object = object.fromX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fromY" CameraTransition a where
    jfieldOf object = object.fromY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "toX" CameraTransition a where
    jfieldOf object = object.toX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "toY" CameraTransition a where
    jfieldOf object = object.toY

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "start" CameraTransition a where
    jfieldOf object = object.start

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "duration" CameraTransition a where
    jfieldOf object = object.duration

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CameraTransition
newRecord_ = do
    header_ <- newJavaHeader
    state <- newIORef javaNull
    name <- newIORef ""
    layer <- newIORef ""
    easing <- newIORef ""
    fromX <- newIORef 0
    fromY <- newIORef 0
    toX <- newIORef 0.0
    toY <- newIORef 0.0
    start <- newIORef 0
    duration <- newIORef 0
    let this = CameraTransition header_ state name layer easing fromX fromY toX toY start duration
    jregisterLevel header_ this
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: CameraTransition -> IO ()
initFields_ this = do
    pure ()

new_7 :: GDInstructionState.GDInstructionState -> String -> String -> Double -> Double -> String -> Int64 -> IO CameraTransition
new_7 state name layer x y easing duration = do
    this <- newRecord_
    init_7 this state name layer x y easing duration
    pure this

init_7 :: CameraTransition -> GDInstructionState.GDInstructionState -> String -> String -> Double -> Double -> String -> Int64 -> IO ()
init_7 this state name layer x y easing duration = do
        initFields_ this
        jset (this).state (state)
        jset (this).name (jforceString (name))
        jset (this).layer (jforceString (layer))
        jset (this).easing (jforceString (easing))
        assignedValue <- (GDInstructionState.cameraLeft state layer)
        jset (this).fromX (assignedValue)
        assignedValue <- (GDInstructionState.cameraTop state layer)
        jset (this).fromY (assignedValue)
        jset (this).toX (x)
        jset (this).toY (y)
        assignedValue <- (GDInstructionState.sceneTime state)
        jset (this).start (assignedValue)
        jset (this).duration (duration)
        pure ()


update :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: CameraTransition))) () a1

update_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
update_super object_ a1 = (update_impl (javaCast object_ :: CameraTransition)) a1

update_impl :: CameraTransition -> Int64 -> IO (Bool)
update_impl this !now = do
        hoisted_N66592 <- jpure ((jget (this).duration))
        t <- jpure ((if (hoisted_N66592 <= ((0 :: Int64))) then (1 :: Double) else (jmax (0 :: Double) (jmin (1 :: Double) (((Prelude.fromIntegral ((now - (jget (this).start))))) / (Prelude.fromIntegral (jget (this).duration)))))))
        progress <- jpure ((if (t >= ((1 :: Double))) then (1 :: Double) else (jio (GDPositionTweens.eased (t) (jget (this).easing)))))
        hoisted_N66920 <- jpure ((jget (this).layer))
        hoisted_N66966 <- jpure ((jget (this).fromX))
        hoisted_N66997 <- jpure ((jget (this).toX))
        hoisted_N67015 <- jpure ((jget (this).fromX))
        Control.Monad.void (GDInstructionState.centerWorldView ((jget (this).state)) hoisted_N66920 (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral hoisted_N66966)) + (((hoisted_N66997 - ((Prelude.fromIntegral hoisted_N67015)))) * progress))))) (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral (jget (this).fromY))) + ((((jget (this).toY) - ((Prelude.fromIntegral (jget (this).fromY))))) * progress))))))
        jpure ((t >= ((1 :: Double))))


