{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPlatformMotionBody where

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
import qualified ArrayList -- java.util.ArrayList
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDMutableGrid -- org.allbinary.game.layer.GDMutableGrid
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing
import qualified GDMarchingField -- org.allbinary.game.layer.GDMarchingField
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDPlatformMotionBody = GDPlatformMotionBody
    { header_ :: JavaHeader
    , controls :: IORef (JavaArray (String))
    , vx :: IORef (Double)
    , vy :: IORef (Double)
    , remainderX :: IORef (Double)
    , remainderY :: IORef (Double)
    , grounded :: IORef (Bool)
    , footOrigin :: IORef (Bool)
    , graceMillis :: IORef (Int64)
    , remainingMillis :: IORef (Int64)
    , initialStep :: IORef (Bool)
    , paused :: IORef (Bool)
    , canJump :: IORef (Bool)
    , jump :: IORef (Bool)
    , jumpHeld :: IORef (Bool)
    , touchJumpHeld :: IORef (Bool)
    , jumpSpeed :: IORef (Double)
    , customJumpSpeed :: IORef (Bool)
    , evaluator :: IORef (Bool)
    , customSustain :: IORef (Bool)
    , gravity :: IORef (Double)
    , maxFall :: IORef (Double)
    , customGravity :: IORef (Bool)
    , customMaxFall :: IORef (Bool)
    , flightTime :: IORef (Double)
    , flightSpeed :: IORef (Double)
    , flightSustain :: IORef (Double)
    , sustainLeft :: IORef (Double)
    , sustainDuration :: IORef (Double)
    , diving :: IORef (Bool)
    , requestDive :: IORef (Bool)
    , dashHeld :: IORef (Bool)
    , dashing :: IORef (Bool)
    , dashReady :: IORef (Bool)
    , facing :: IORef (Int)
    , dashTime :: IORef (Double)
    , dashInitial :: IORef (Double)
    , dashAcceleration :: IORef (Double)
    , dashMax :: IORef (Double)
    , dashGravity :: IORef (Double)
    , minDuration :: IORef (Double)
    , maxDuration :: IORef (Double)
    , diveSpeed :: IORef (Double)
    , diveGravity :: IORef (Double)
    , diveLimit :: IORef (Double)
    , move :: IORef (Int)
    , speedLimit :: IORef (Double)
    , maxSpeed :: IORef (Double)
    , ignoreControls :: IORef (Bool)
    , jumpThrough :: IORef (Bool)
    , climbing :: IORef (Bool)
    , grabLadder :: IORef (Bool)
    , climb :: IORef (Int)
    }

instance JavaNull GDPlatformMotionBody where
    javaNull = javaNullRecord "GDPlatformMotionBody"

instance JavaEquals GDPlatformMotionBody where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPlatformMotionBody where
    (==) = jrecordEquals

instance JavaObjectClass GDPlatformMotionBody where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPlatformMotionBody"

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "controls" GDPlatformMotionBody a where
    jfieldOf object = object.controls

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vx" GDPlatformMotionBody a where
    jfieldOf object = object.vx

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vy" GDPlatformMotionBody a where
    jfieldOf object = object.vy

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "remainderX" GDPlatformMotionBody a where
    jfieldOf object = object.remainderX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "remainderY" GDPlatformMotionBody a where
    jfieldOf object = object.remainderY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "grounded" GDPlatformMotionBody a where
    jfieldOf object = object.grounded

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "footOrigin" GDPlatformMotionBody a where
    jfieldOf object = object.footOrigin

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "graceMillis" GDPlatformMotionBody a where
    jfieldOf object = object.graceMillis

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "remainingMillis" GDPlatformMotionBody a where
    jfieldOf object = object.remainingMillis

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialStep" GDPlatformMotionBody a where
    jfieldOf object = object.initialStep

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "paused" GDPlatformMotionBody a where
    jfieldOf object = object.paused

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "canJump" GDPlatformMotionBody a where
    jfieldOf object = object.canJump

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "jump" GDPlatformMotionBody a where
    jfieldOf object = object.jump

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "jumpHeld" GDPlatformMotionBody a where
    jfieldOf object = object.jumpHeld

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "touchJumpHeld" GDPlatformMotionBody a where
    jfieldOf object = object.touchJumpHeld

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "jumpSpeed" GDPlatformMotionBody a where
    jfieldOf object = object.jumpSpeed

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "customJumpSpeed" GDPlatformMotionBody a where
    jfieldOf object = object.customJumpSpeed

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "evaluator" GDPlatformMotionBody a where
    jfieldOf object = object.evaluator

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "customSustain" GDPlatformMotionBody a where
    jfieldOf object = object.customSustain

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "gravity" GDPlatformMotionBody a where
    jfieldOf object = object.gravity

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "maxFall" GDPlatformMotionBody a where
    jfieldOf object = object.maxFall

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "customGravity" GDPlatformMotionBody a where
    jfieldOf object = object.customGravity

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "customMaxFall" GDPlatformMotionBody a where
    jfieldOf object = object.customMaxFall

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "flightTime" GDPlatformMotionBody a where
    jfieldOf object = object.flightTime

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "flightSpeed" GDPlatformMotionBody a where
    jfieldOf object = object.flightSpeed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "flightSustain" GDPlatformMotionBody a where
    jfieldOf object = object.flightSustain

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "sustainLeft" GDPlatformMotionBody a where
    jfieldOf object = object.sustainLeft

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "sustainDuration" GDPlatformMotionBody a where
    jfieldOf object = object.sustainDuration

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "diving" GDPlatformMotionBody a where
    jfieldOf object = object.diving

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "requestDive" GDPlatformMotionBody a where
    jfieldOf object = object.requestDive

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "dashHeld" GDPlatformMotionBody a where
    jfieldOf object = object.dashHeld

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "dashing" GDPlatformMotionBody a where
    jfieldOf object = object.dashing

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "dashReady" GDPlatformMotionBody a where
    jfieldOf object = object.dashReady

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "facing" GDPlatformMotionBody a where
    jfieldOf object = object.facing

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "dashTime" GDPlatformMotionBody a where
    jfieldOf object = object.dashTime

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "dashInitial" GDPlatformMotionBody a where
    jfieldOf object = object.dashInitial

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "dashAcceleration" GDPlatformMotionBody a where
    jfieldOf object = object.dashAcceleration

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "dashMax" GDPlatformMotionBody a where
    jfieldOf object = object.dashMax

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "dashGravity" GDPlatformMotionBody a where
    jfieldOf object = object.dashGravity

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "minDuration" GDPlatformMotionBody a where
    jfieldOf object = object.minDuration

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "maxDuration" GDPlatformMotionBody a where
    jfieldOf object = object.maxDuration

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "diveSpeed" GDPlatformMotionBody a where
    jfieldOf object = object.diveSpeed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "diveGravity" GDPlatformMotionBody a where
    jfieldOf object = object.diveGravity

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "diveLimit" GDPlatformMotionBody a where
    jfieldOf object = object.diveLimit

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "move" GDPlatformMotionBody a where
    jfieldOf object = object.move

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speedLimit" GDPlatformMotionBody a where
    jfieldOf object = object.speedLimit

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "maxSpeed" GDPlatformMotionBody a where
    jfieldOf object = object.maxSpeed

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "ignoreControls" GDPlatformMotionBody a where
    jfieldOf object = object.ignoreControls

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "jumpThrough" GDPlatformMotionBody a where
    jfieldOf object = object.jumpThrough

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "climbing" GDPlatformMotionBody a where
    jfieldOf object = object.climbing

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "grabLadder" GDPlatformMotionBody a where
    jfieldOf object = object.grabLadder

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "climb" GDPlatformMotionBody a where
    jfieldOf object = object.climb

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPlatformMotionBody
newRecord_ = do
    header_ <- newJavaHeader
    controls <- newIORef javaNull
    vx <- newIORef 0.0
    vy <- newIORef 0.0
    remainderX <- newIORef 0.0
    remainderY <- newIORef 0.0
    grounded <- newIORef False
    footOrigin <- newIORef False
    graceMillis <- newIORef 0
    remainingMillis <- newIORef 0
    initialStep <- newIORef False
    paused <- newIORef False
    canJump <- newIORef False
    jump <- newIORef False
    jumpHeld <- newIORef False
    touchJumpHeld <- newIORef False
    jumpSpeed <- newIORef 0.0
    customJumpSpeed <- newIORef False
    evaluator <- newIORef False
    customSustain <- newIORef False
    gravity <- newIORef 0.0
    maxFall <- newIORef 0.0
    customGravity <- newIORef False
    customMaxFall <- newIORef False
    flightTime <- newIORef 0.0
    flightSpeed <- newIORef 0.0
    flightSustain <- newIORef 0.0
    sustainLeft <- newIORef 0.0
    sustainDuration <- newIORef 0.0
    diving <- newIORef False
    requestDive <- newIORef False
    dashHeld <- newIORef False
    dashing <- newIORef False
    dashReady <- newIORef False
    facing <- newIORef 0
    dashTime <- newIORef 0.0
    dashInitial <- newIORef 0.0
    dashAcceleration <- newIORef 0.0
    dashMax <- newIORef 0.0
    dashGravity <- newIORef 0.0
    minDuration <- newIORef 0.0
    maxDuration <- newIORef 0.0
    diveSpeed <- newIORef 0.0
    diveGravity <- newIORef 0.0
    diveLimit <- newIORef 0.0
    move <- newIORef 0
    speedLimit <- newIORef 0.0
    maxSpeed <- newIORef 0.0
    ignoreControls <- newIORef False
    jumpThrough <- newIORef False
    climbing <- newIORef False
    grabLadder <- newIORef False
    climb <- newIORef 0
    let this = GDPlatformMotionBody header_ controls vx vy remainderX remainderY grounded footOrigin graceMillis remainingMillis initialStep paused canJump jump jumpHeld touchJumpHeld jumpSpeed customJumpSpeed evaluator customSustain gravity maxFall customGravity customMaxFall flightTime flightSpeed flightSustain sustainLeft sustainDuration diving requestDive dashHeld dashing dashReady facing dashTime dashInitial dashAcceleration dashMax dashGravity minDuration maxDuration diveSpeed diveGravity diveLimit move speedLimit maxSpeed ignoreControls jumpThrough climbing grabLadder climb
    jregisterLevel header_ this
    pure this

initFields_ :: GDPlatformMotionBody -> IO ()
initFields_ this = do
    jset this.controls ((jnewArray (0) javaNull))
    jset this.graceMillis ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.initialStep (True)
    jset this.canJump (True)
    jset this.gravity ((1000 :: Double))
    jset this.maxFall ((700 :: Double))
    jset this.dashReady (True)
    jset this.facing (1)
    jset this.speedLimit ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_ :: IO GDPlatformMotionBody
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPlatformMotionBody -> IO ()
init_ this = do
    initFields_ this


