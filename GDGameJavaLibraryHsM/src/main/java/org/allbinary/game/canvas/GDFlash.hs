{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDFlash where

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
import qualified GDObject -- same package or java.lang
import qualified HashMap -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor

default (Int, Int64, Double)

data GDFlash = GDFlash
    { header_ :: JavaHeader
    , kind :: IORef (String)
    , halfPeriod :: IORef (Double)
    , elapsed :: IORef (Int64)
    , duration :: IORef (Int64)
    , runningField :: IORef (Bool)
    , original :: IORef (Bool)
    , opacity :: IORef (Float)
    , target :: IORef (Double)
    , color :: IORef (BasicColor.BasicColor)
    , tint :: IORef (BasicColor.BasicColor)
    , effect :: IORef (String)
    }

instance JavaNull GDFlash where
    javaNull = javaNullRecord "GDFlash"

instance JavaEquals GDFlash where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDFlash where
    (==) = jrecordEquals

instance JavaObjectClass GDFlash where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDFlash"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kind" GDFlash a where
    jfieldOf object = object.kind

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "halfPeriod" GDFlash a where
    jfieldOf object = object.halfPeriod

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "elapsed" GDFlash a where
    jfieldOf object = object.elapsed

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "duration" GDFlash a where
    jfieldOf object = object.duration

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "runningField" GDFlash a where
    jfieldOf object = object.runningField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "original" GDFlash a where
    jfieldOf object = object.original

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "opacity" GDFlash a where
    jfieldOf object = object.opacity

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "target" GDFlash a where
    jfieldOf object = object.target

instance (a ~ (BasicColor.BasicColor)) => JavaFieldOf.JFieldOf "color" GDFlash a where
    jfieldOf object = object.color

instance (a ~ (BasicColor.BasicColor)) => JavaFieldOf.JFieldOf "tint" GDFlash a where
    jfieldOf object = object.tint

instance (a ~ (String)) => JavaFieldOf.JFieldOf "effect" GDFlash a where
    jfieldOf object = object.effect

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDFlash
newRecord_ = do
    header_ <- newJavaHeader
    kind <- newIORef ""
    halfPeriod <- newIORef 0.0
    elapsed <- newIORef 0
    duration <- newIORef 0
    runningField <- newIORef False
    original <- newIORef False
    opacity <- newIORef 0.0
    target <- newIORef 0.0
    color <- newIORef javaNull
    tint <- newIORef javaNull
    effect <- newIORef ""
    let this = GDFlash header_ kind halfPeriod elapsed duration runningField original opacity target color tint effect
    jregisterLevel header_ this
    jregisterMethod header_ "running" (\() -> running_impl this)
    jregisterMethod header_ "period" (\() -> period_j0_impl this)
    jregisterMethod header_ "period_1" (\() -> period_j1_impl this)
    jregisterMethod header_ "start" (\() -> start_impl this)
    jregisterMethod header_ "stop" (\() -> stop_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    jregisterMethod header_ "apply" (\() -> apply_impl this)
    pure this

initFields_ :: GDFlash -> IO ()
initFields_ this = do
    jset this.effect ("")
    pure ()

new_2 :: String -> Double -> IO GDFlash
new_2 kind period = do
    this <- newRecord_
    init_2 this kind period
    pure this

init_2 :: GDFlash -> String -> Double -> IO ()
init_2 this kind period = do
        initFields_ this
        jset (this).kind (jforceString (kind))
        jset (this).halfPeriod (period)
        pure ()


running :: (JavaObjectClass this_) => this_ -> IO (Bool)
running object_ = jmethod object_ "running" (\() -> (running_impl (javaCast object_ :: GDFlash))) ()

running_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
running_super object_ = (running_impl (javaCast object_ :: GDFlash))

running_impl :: GDFlash -> IO (Bool)
running_impl this = do
        jpure ((jget (this).runningField))


period_j0 :: (JavaObjectClass this_) => this_ -> IO (Double)
period_j0 object_ = jmethod object_ "period" (\() -> (period_j0_impl (javaCast object_ :: GDFlash))) ()

period_j0_super :: (JavaObjectClass this_) => this_ -> IO (Double)
period_j0_super object_ = (period_j0_impl (javaCast object_ :: GDFlash))

period_j0_impl :: GDFlash -> IO (Double)
period_j0_impl this = do
        jpure ((jget (this).halfPeriod))


period_j1 :: (JavaObjectClass this_) => this_ -> Double -> IO (())
period_j1 object_ a1 = jmethod object_ "period_1" (\() -> (period_j1_impl (javaCast object_ :: GDFlash))) () a1

period_j1_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
period_j1_super object_ a1 = (period_j1_impl (javaCast object_ :: GDFlash)) a1

period_j1_impl :: GDFlash -> Double -> IO (())
period_j1_impl this !seconds = do
        jset (this).halfPeriod ((jmax (0.001) (seconds)))
        pure ()

-- The Java overloads of period by their parameter count
class JArity_GDFlash_period f_ where
    period :: f_
instance (JavaObjectClass this_, r_ ~ (Double)) => JArity_GDFlash_period (this_ -> IO r_) where
    period = period_j0
instance (JavaObjectClass this_, a1 ~ (Double), r_ ~ (())) => JArity_GDFlash_period (this_ -> a1 -> IO r_) where
    period = period_j1


-- throws Exception
start :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Double -> BasicColor.BasicColor -> Double -> String -> IO (())
start object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "start" (\() -> (start_impl (javaCast object_ :: GDFlash))) () a1 a2 a3 a4 a5 a6

start_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Double -> BasicColor.BasicColor -> Double -> String -> IO (())
start_super object_ a1 a2 a3 a4 a5 a6 = (start_impl (javaCast object_ :: GDFlash)) a1 a2 a3 a4 a5 a6

start_impl :: GDFlash -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Double -> BasicColor.BasicColor -> Double -> String -> IO (())
start_impl this layer state !seconds tint !target !effect = do
        readIORef (this).runningField >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not ((jget (this).effect) == effect))) $ do
            Control.Monad.void (GDFlash.stop this layer state)
        readIORef (this).runningField >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (this).color ((jget ((jget (layer).gdObject)).basicColor))
            jset (this).opacity ((jget ((jget (layer).gdObject)).opacity))
            jset (this).original ((if ((jget (this).kind) == "FlashEffect") then (Prelude.map Data.Char.toLower (javaCast (jio (HashMap.getOrDefault ((jio (GDInstructionState.effects_Method state layer))) effect "false")) :: String) == "true") else (jio (GDGameLayer.isVisible layer))))
            jset (this).runningField (True)
            jset (this).elapsed ((0 :: Int64))
        jset (this).tint (tint)
        jset (this).effect (jforceString (effect))
        jset (this).target ((jmax (0 :: Double) (jmin (255 :: Double) (target))))
        jset (this).duration ((if (seconds > ((0 :: Double))) then ((jget (this).elapsed) + (jmax (1) (jroundd (seconds * ((1000 :: Double)))))) else (0 :: Int64)))
        Control.Monad.void (GDFlash.step this layer state (0 :: Int64))
        pure ()


-- throws Exception
stop :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> IO (())
stop object_ a1 a2 = jmethod object_ "stop" (\() -> (stop_impl (javaCast object_ :: GDFlash))) () a1 a2

stop_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> IO (())
stop_super object_ a1 a2 = (stop_impl (javaCast object_ :: GDFlash)) a1 a2

stop_impl :: GDFlash -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> IO (())
stop_impl this layer state = do
        readIORef (this).runningField >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            jset (this).runningField (False)
            Control.Monad.void (GDFlash.apply this layer state False (0 :: Double))
        pure ()


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Int64 -> IO (())
step object_ a1 a2 a3 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDFlash))) () a1 a2 a3

step_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Int64 -> IO (())
step_super object_ a1 a2 a3 = (step_impl (javaCast object_ :: GDFlash)) a1 a2 a3

step_impl :: GDFlash -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Int64 -> IO (())
step_impl this layer state !delta = do
    javaCatchReturn $ do
        readIORef (this).runningField >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        jset (this).elapsed (((jget (this).elapsed) + delta))
        when (((jget (this).duration) > ((0 :: Int64))) && ((jget (this).elapsed) >= (jget (this).duration))) $ do
            Control.Monad.void (GDFlash.stop this layer state)
            javaReturn (())
        hoisted_N67750 <- jpure ((jget (this).elapsed))
        phase <- jpure (((let { remainderLeft_ = (((Prelude.fromIntegral hoisted_N67750)) / (jmax (1.0) (((1000 :: Double)) * (jget (this).halfPeriod)))); remainderRight_ = ((2 :: Double)) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
        t <- jpure ((if (phase <= ((1 :: Double))) then phase else (((2 :: Double)) - phase)))
        ease <- jpure ((if (t < 0.5) then (((((4 :: Double)) * t) * t) * t) else (((1 :: Double)) - (((((4 :: Double)) * ((((1 :: Double)) - t))) * ((((1 :: Double)) - t))) * ((((1 :: Double)) - t))))))
        Control.Monad.void (GDFlash.apply this layer state (phase < ((1 :: Double))) (ease))
    pure ()


-- throws Exception
apply :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Bool -> Double -> IO (())
apply object_ a1 a2 a3 a4 = jmethod object_ "apply" (\() -> (apply_impl (javaCast object_ :: GDFlash))) () a1 a2 a3 a4

apply_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Bool -> Double -> IO (())
apply_super object_ a1 a2 a3 a4 = (apply_impl (javaCast object_ :: GDFlash)) a1 a2 a3 a4

apply_impl :: GDFlash -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Bool -> Double -> IO (())
apply_impl this layer state !on !ease = do
        case (jget (this).kind) of
            switchValue | switchValue == "Flash" -> do
                Control.Monad.void (GDGameLayer.setVisible layer (on /= (jget (this).original)))
                pure ()
            switchValue | switchValue == "FlashColor" -> do
                jset ((jget (layer).gdObject)).basicColor ((if on then (jget (this).tint) else (jget (this).color)))
                Control.Monad.void (GDGameLayer.setBasicColor layer (jget ((jget (layer).gdObject)).basicColor))
                pure ()
            switchValue | switchValue == "FlashOpacity" -> do
                jset ((jget (layer).gdObject)).opacity ((jd2f ((((jf2d (jget (this).opacity))) + ((((jget (this).target) - ((jf2d (jget (this).opacity))))) * ease)))))
                Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
                pure ()
            switchValue | switchValue == "FlashEffect" -> do
                hoisted_N68883 <- (GDInstructionState.effects_Method state layer)
                hoisted_N68918 <- jpure ((jget (this).effect))
                Control.Monad.void (HashMap.put hoisted_N68883 hoisted_N68918 (javaToString (on /= (jget (this).original))))
                pure ()
            _ -> pure ()
        pure ()


