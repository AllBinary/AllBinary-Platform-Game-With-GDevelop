{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
module GDTurret where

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
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDTurret = GDTurret
    { header_ :: JavaHeader
    , name :: IORef (String)
    , minimum :: IORef (Double)
    , maximum :: IORef (Double)
    , speedMax :: IORef (Double)
    , acceleration :: IORef (Double)
    , deceleration :: IORef (Double)
    , rotate :: IORef (Bool)
    , origin :: IORef (Double)
    , angleField :: IORef (Double)
    , speed :: IORef (Double)
    , clockwise :: IORef (Bool)
    , counterClockwise :: IORef (Bool)
    , moved :: IORef (Bool)
    }

instance JavaNull GDTurret where
    javaNull = javaNullRecord "GDTurret"

instance JavaEquals GDTurret where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTurret where
    (==) = jrecordEquals

instance JavaObjectClass GDTurret where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDTurret"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDTurret a where
    jfieldOf object = object.name

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "minimum" GDTurret a where
    jfieldOf object = object.minimum

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "maximum" GDTurret a where
    jfieldOf object = object.maximum

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speedMax" GDTurret a where
    jfieldOf object = object.speedMax

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "acceleration" GDTurret a where
    jfieldOf object = object.acceleration

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "deceleration" GDTurret a where
    jfieldOf object = object.deceleration

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "rotate" GDTurret a where
    jfieldOf object = object.rotate

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "origin" GDTurret a where
    jfieldOf object = object.origin

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "angleField" GDTurret a where
    jfieldOf object = object.angleField

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" GDTurret a where
    jfieldOf object = object.speed

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "clockwise" GDTurret a where
    jfieldOf object = object.clockwise

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "counterClockwise" GDTurret a where
    jfieldOf object = object.counterClockwise

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "moved" GDTurret a where
    jfieldOf object = object.moved

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTurret
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    minimum <- newIORef 0.0
    maximum <- newIORef 0.0
    speedMax <- newIORef 0.0
    acceleration <- newIORef 0.0
    deceleration <- newIORef 0.0
    rotate <- newIORef False
    origin <- newIORef 0.0
    angleField <- newIORef 0.0
    speed <- newIORef 0.0
    clockwise <- newIORef False
    counterClockwise <- newIORef False
    moved <- newIORef False
    let this = GDTurret header_ name minimum maximum speedMax acceleration deceleration rotate origin angleField speed clockwise counterClockwise moved
    jregisterLevel header_ this
    jregisterMethod header_ "limit" (\() -> limit_impl this)
    jregisterMethod header_ "target" (\() -> target_impl this)
    jregisterMethod header_ "angle" (\() -> angle_impl this)
    jregisterMethod header_ "moving" (\() -> moving_impl this)
    jregisterMethod header_ "moveClockwise" (\() -> moveClockwise_impl this)
    jregisterMethod header_ "moveCounterClockwise" (\() -> moveCounterClockwise_impl this)
    jregisterMethod header_ "moveToward" (\() -> moveToward_impl this)
    jregisterMethod header_ "aimToward" (\() -> aimToward_impl this)
    jregisterMethod header_ "aim" (\() -> aim_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: GDTurret -> IO ()
initFields_ this = do
    pure ()

new_7 :: String -> Double -> Double -> Double -> Double -> Double -> Bool -> IO GDTurret
new_7 name minimum maximum speedMax acceleration deceleration rotate = do
    this <- newRecord_
    init_7 this name minimum maximum speedMax acceleration deceleration rotate
    pure this

init_7 :: GDTurret -> String -> Double -> Double -> Double -> Double -> Double -> Bool -> IO ()
init_7 this name minimum maximum speedMax acceleration deceleration rotate = do
        initFields_ this
        jset (this).name (jforceString (name))
        jset (this).minimum (minimum)
        jset (this).maximum (maximum)
        jset (this).speedMax (speedMax)
        jset (this).acceleration (acceleration)
        jset (this).deceleration (deceleration)
        jset (this).rotate (rotate)
        assignedValue <- (GDTurret.limit this (((minimum + maximum)) / ((2 :: Double))))
        jset (this).angleField (assignedValue)
        jset (this).origin (((((minimum + maximum)) / ((2 :: Double))) - ((180 :: Double))))
        pure ()


degrees :: Double -> IO (Double)
degrees !value = do
        jpure ((value - (((360 :: Double)) * (Prelude.fromIntegral (Prelude.floor (value / ((360 :: Double))) :: Integer) :: Double))))


limit :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
limit object_ a1 = jmethod object_ "limit" (\() -> (limit_impl (javaCast object_ :: GDTurret))) () a1

limit_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
limit_super object_ a1 = (limit_impl (javaCast object_ :: GDTurret)) a1

limit_impl :: GDTurret -> Double -> IO (Double)
limit_impl this !value = do
    javaCatchReturn $ do
        readIORef (this).minimum >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget (this).maximum)) $ do
            javaReturn =<< (GDTurret.degrees (value))
        readIORef (this).minimum >>= \javaGuardValue_ -> when (javaGuardValue_ < (jget (this).maximum)) $ do
            hoisted_N66878 <- jpure ((jget (this).minimum))
            javaReturn ((jmax (hoisted_N66878) (jmin (jget (this).maximum) (value))) :: Double)
        jpure (value)


target :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Double -> Double -> IO (Double)
target object_ a1 a2 a3 = jmethod object_ "target" (\() -> (target_impl (javaCast object_ :: GDTurret))) () a1 a2 a3

target_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Double -> Double -> IO (Double)
target_super object_ a1 a2 a3 = (target_impl (javaCast object_ :: GDTurret)) a1 a2 a3

target_impl :: GDTurret -> GDObject.GDObject -> Double -> Double -> IO (Double)
target_impl this anyType !x !y = do
        hoisted_N67077 <- (GDObject.y anyType)
        hoisted_N67118 <- (GDObject.x anyType)
        direction <- jpure (((Prelude.atan2 ((y - ((Prelude.fromIntegral hoisted_N67077)))) ((x - ((Prelude.fromIntegral hoisted_N67118))))) * 180 / pi))
        hoisted_N67165 <- jpure ((jget (this).origin))
        hoisted_N67180 <- (GDTurret.degrees (direction - (jget (this).origin)))
        jpure ((hoisted_N67165 + hoisted_N67180))


angle :: (JavaObjectClass this_) => this_ -> IO (Double)
angle object_ = jmethod object_ "angle" (\() -> (angle_impl (javaCast object_ :: GDTurret))) ()

angle_super :: (JavaObjectClass this_) => this_ -> IO (Double)
angle_super object_ = (angle_impl (javaCast object_ :: GDTurret))

angle_impl :: GDTurret -> IO (Double)
angle_impl this = do
        jpure ((jget (this).angleField))


moving :: (JavaObjectClass this_) => this_ -> IO (Bool)
moving object_ = jmethod object_ "moving" (\() -> (moving_impl (javaCast object_ :: GDTurret))) ()

moving_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
moving_super object_ = (moving_impl (javaCast object_ :: GDTurret))

moving_impl :: GDTurret -> IO (Bool)
moving_impl this = do
        jpure ((jget (this).moved))


moveClockwise :: (JavaObjectClass this_) => this_ -> IO (())
moveClockwise object_ = jmethod object_ "moveClockwise" (\() -> (moveClockwise_impl (javaCast object_ :: GDTurret))) ()

moveClockwise_super :: (JavaObjectClass this_) => this_ -> IO (())
moveClockwise_super object_ = (moveClockwise_impl (javaCast object_ :: GDTurret))

moveClockwise_impl :: GDTurret -> IO (())
moveClockwise_impl this = do
        jset (this).clockwise (True)
        pure ()


moveCounterClockwise :: (JavaObjectClass this_) => this_ -> IO (())
moveCounterClockwise object_ = jmethod object_ "moveCounterClockwise" (\() -> (moveCounterClockwise_impl (javaCast object_ :: GDTurret))) ()

moveCounterClockwise_super :: (JavaObjectClass this_) => this_ -> IO (())
moveCounterClockwise_super object_ = (moveCounterClockwise_impl (javaCast object_ :: GDTurret))

moveCounterClockwise_impl :: GDTurret -> IO (())
moveCounterClockwise_impl this = do
        jset (this).counterClockwise (True)
        pure ()


moveToward :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Double -> Double -> Double -> IO (())
moveToward object_ a1 a2 a3 a4 = jmethod object_ "moveToward" (\() -> (moveToward_impl (javaCast object_ :: GDTurret))) () a1 a2 a3 a4

moveToward_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Double -> Double -> Double -> IO (())
moveToward_super object_ a1 a2 a3 a4 = (moveToward_impl (javaCast object_ :: GDTurret)) a1 a2 a3 a4

moveToward_impl :: GDTurret -> GDObject.GDObject -> Double -> Double -> Double -> IO (())
moveToward_impl this anyType !x !y !margin = do
        target <- (GDTurret.target this anyType (x) (y))
        readIORef (this).minimum >>= \javaGuardValue_ -> if (javaGuardValue_ < (jget (this).maximum)) then do
            readIORef (this).angleField >>= \javaGuardValue_ -> when (javaGuardValue_ > (target + margin)) $ do
                Control.Monad.void (GDTurret.moveCounterClockwise this)
            readIORef (this).angleField >>= \javaGuardValue_ -> when (javaGuardValue_ < (target - margin)) $ do
                Control.Monad.void (GDTurret.moveClockwise this)
        else readIORef (this).minimum >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget (this).maximum)) $ do
            (GDTurret.degrees ((((180 :: Double)) + target) - (jget (this).angleField))) >>= \javaGuardValue_ -> when (javaGuardValue_ < (((180 :: Double)) - margin)) $ do
                Control.Monad.void (GDTurret.moveCounterClockwise this)
            (GDTurret.degrees ((((180 :: Double)) + (jget (this).angleField)) - target)) >>= \javaGuardValue_ -> when (javaGuardValue_ < (((180 :: Double)) - margin)) $ do
                Control.Monad.void (GDTurret.moveClockwise this)
        pure ()


aimToward :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
aimToward object_ a1 a2 a3 = jmethod object_ "aimToward" (\() -> (aimToward_impl (javaCast object_ :: GDTurret))) () a1 a2 a3

aimToward_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
aimToward_super object_ a1 a2 a3 = (aimToward_impl (javaCast object_ :: GDTurret)) a1 a2 a3

aimToward_impl :: GDTurret -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
aimToward_impl this layer !x !y = do
        hoisted_N68264 <- (GDTurret.target this (jget (layer).gdObject) (x) (y))
        Control.Monad.void (GDTurret.aim this layer (hoisted_N68264))
        pure ()


aim :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
aim object_ a1 a2 = jmethod object_ "aim" (\() -> (aim_impl (javaCast object_ :: GDTurret))) () a1 a2

aim_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
aim_super object_ a1 a2 = (aim_impl (javaCast object_ :: GDTurret)) a1 a2

aim_impl :: GDTurret -> GDGameLayer.GDGameLayer -> Double -> IO (())
aim_impl this layer !value = do
        assignedValue <- (GDTurret.limit this (value))
        jset (this).angleField (assignedValue)
        readIORef (this).rotate >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDObject.setAngle_j2 ((jget (layer).gdObject)) (Prelude.fromIntegral (jd2i (jget (this).angleField)) :: Int16) layer)
        pure ()


step :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
step object_ a1 a2 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDTurret))) () a1 a2

step_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
step_super object_ a1 a2 = (step_impl (javaCast object_ :: GDTurret)) a1 a2

step_impl :: GDTurret -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
step_impl this layer !elapsedMillis = do
        seconds <- jpure ((((Prelude.fromIntegral elapsedMillis)) / 1000.0))
        readIORef (this).clockwise >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (this).counterClockwise)) then do
            readIORef (this).speed >>= \javaGuardValue_ -> if (javaGuardValue_ > ((0 :: Double))) then do
                jset (this).speed ((jmax (0 :: Double) ((jget (this).speed) - ((jget (this).deceleration) * seconds))))
            else readIORef (this).speed >>= \javaGuardValue_ -> when (javaGuardValue_ < ((0 :: Double))) $ do
                jset (this).speed ((jmin (0 :: Double) ((jget (this).speed) + ((jget (this).deceleration) * seconds))))
        else do
            jset (this).speed (((jget (this).speed) + (((if (jget (this).clockwise) then (jget (this).acceleration) else (Prelude.negate (jget (this).acceleration)))) * seconds)))
            jset (this).speed ((jmax (Prelude.negate (jget (this).speedMax)) (jmin (jget (this).speedMax) (jget (this).speed))))
        Control.Monad.void (GDTurret.aim this layer ((jget (this).angleField) + ((jget (this).speed) * seconds)))
        jset (this).moved (((jget (this).speed) /= ((0 :: Double))))
        jset (this).clockwise (False)
        jset (this).counterClockwise (False)
        pure ()


