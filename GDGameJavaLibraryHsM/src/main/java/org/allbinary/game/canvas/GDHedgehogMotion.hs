{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDHedgehogMotion where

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
import qualified GDHedgehogMotionBody -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDHedgehogMotionProfile -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDHedgehogMotion = GDHedgehogMotion
    { header_ :: JavaHeader
    , bodies :: IORef (IdentityHashMap.IdentityHashMap)
    }

instance JavaNull GDHedgehogMotion where
    javaNull = javaNullRecord "GDHedgehogMotion"

instance JavaEquals GDHedgehogMotion where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDHedgehogMotion where
    (==) = jrecordEquals

instance JavaObjectClass GDHedgehogMotion where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDHedgehogMotion"

instance (a ~ (IdentityHashMap.IdentityHashMap)) => JavaFieldOf.JFieldOf "bodies" GDHedgehogMotion a where
    jfieldOf object = object.bodies

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDHedgehogMotion
newRecord_ = do
    header_ <- newJavaHeader
    bodies <- newIORef javaNull
    let this = GDHedgehogMotion header_ bodies
    jregisterLevel header_ this
    jregisterMethod header_ "body" (\() -> body_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "control" (\() -> control_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: GDHedgehogMotion -> IO ()
initFields_ this = do
    jset this.bodies =<< (IdentityHashMap.new_)
    pure ()

new_ :: IO GDHedgehogMotion
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDHedgehogMotion -> IO ()
init_ this = do
    initFields_ this


body :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDHedgehogMotionBody.GDHedgehogMotionBody)
body object_ a1 = jmethod object_ "body" (\() -> (body_impl (javaCast object_ :: GDHedgehogMotion))) () a1

body_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDHedgehogMotionBody.GDHedgehogMotionBody)
body_super object_ a1 = (body_impl (javaCast object_ :: GDHedgehogMotion)) a1

body_impl :: GDHedgehogMotion -> GDGameLayer.GDGameLayer -> IO (GDHedgehogMotionBody.GDHedgehogMotionBody)
body_impl this layer = do
        (IdentityHashMap.containsKey ((jget (this).bodies)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N67649 <- (GDHedgehogMotionBody.new_1 layer)
            Control.Monad.void (IdentityHashMap.put ((jget (this).bodies)) layer (hoisted_N67649))
        hoisted_N67686 <- (IdentityHashMap.get ((jget (this).bodies)) layer)
        jpure ((javaCast hoisted_N67686 :: GDHedgehogMotionBody.GDHedgehogMotionBody))


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDHedgehogMotion))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDHedgehogMotion))

reset_impl :: GDHedgehogMotion -> IO (())
reset_impl this = do
        Control.Monad.void (IdentityHashMap.clear ((jget (this).bodies)))
        pure ()


control :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
control object_ a1 a2 = jmethod object_ "control" (\() -> (control_impl (javaCast object_ :: GDHedgehogMotion))) () a1 a2

control_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
control_super object_ a1 a2 = (control_impl (javaCast object_ :: GDHedgehogMotion)) a1 a2

control_impl :: GDHedgehogMotion -> GDGameLayer.GDGameLayer -> String -> IO (())
control_impl this layer !control = do
        body <- (GDHedgehogMotion.body this layer)
        if ("Left" == control) then do
            jset (body).left (True)
        else if ("Right" == control) then do
            jset (body).right (True)
        else when ("Jump" == control) $ do
            jset (body).jump (True)
        pure ()


approach :: Double -> Double -> Double -> IO (Double)
approach !value !target !change = do
        jpure ((if (value < target) then (jmin (target) (value + change)) else (jmax (target) (value - change))))


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> GDHedgehogMotionProfile.GDHedgehogMotionProfile -> Int64 -> String -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
step object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDHedgehogMotion))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17

step_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> GDHedgehogMotionProfile.GDHedgehogMotionProfile -> Int64 -> String -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
step_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17 = (step_impl (javaCast object_ :: GDHedgehogMotion)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17

step_impl :: GDHedgehogMotion -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> GDHedgehogMotionProfile.GDHedgehogMotionProfile -> Int64 -> String -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
step_impl this layer state profile !milliseconds !name !controls !gravity !jump !maxSpeed !fallLimit !acceleration !airAcceleration !friction !braking !jumpReducer !originToFoot !sensor = do
        body <- (GDHedgehogMotion.body this layer)
        anyType <- jpure ((jget (layer).gdObject))
        foot <- jpure ((Prelude.fromIntegral (jget (anyType).height)))
        when controls $ do
            assignedValue <- (GDInstructionState.held state "Left")
            jset (body).left (((jget (body).left) || assignedValue))
            assignedValue <- (GDInstructionState.held state "Right")
            jset (body).right (((jget (body).right) || assignedValue))
            assignedValue <- (GDInstructionState.held state "Space")
            jset (body).jump (((jget (body).jump) || assignedValue))
        when (((jroundd (jget (body).x)) /= ((Prelude.fromIntegral (jio (GDGameLayer.getXP layer))))) || ((jroundd (jget (body).y)) /= ((Prelude.fromIntegral (jio (GDGameLayer.getYP layer)))))) $ do
            hoisted_N68966 <- (GDGameLayer.getXP layer)
            jset (body).x ((Prelude.fromIntegral hoisted_N68966))
            hoisted_N69019 <- (GDGameLayer.getYP layer)
            jset (body).y ((Prelude.fromIntegral hoisted_N69019))
            jset (body).grounded (False)
        readIORef (body).placed >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (body).y (((jget (body).y) - (foot - originToFoot)))
            jset (body).placed (True)
        direction <- jpure ((jint (((if (jget (body).right) then 1 else 0)) - ((if (jget (body).left) then 1 else 0)))))
        when (((Prelude.not (jget (body).jump)) && (jget (body).previousJump)) && ((jget (body).vy) < ((Prelude.negate jump) * jumpReducer))) $ do
            jset (body).vy (((Prelude.negate jump) * jumpReducer))
        steps <- jpure ((jmax (1) (jd2i (Prelude.fromIntegral (Prelude.ceiling (((Prelude.fromIntegral (jmin (100 :: Int64) (milliseconds)))) / 8.0) :: Integer) :: Double))))
        dt <- jpure (((((Prelude.fromIntegral (jmin (100 :: Int64) (milliseconds)))) * 0.001) / ((Prelude.fromIntegral steps))))
        forM_ [0 .. steps - 1] $ \i -> javaIteration (pure ()) $ do
            bottom <- jpure (((jget (body).y) + foot))
            rate <- jpure ((if (jget (body).grounded) then ((if (direction == 0) then friction else ((if (((jget (body).vx) * ((Prelude.fromIntegral direction))) < ((0 :: Double))) then braking else acceleration)))) else airAcceleration))
            when ((direction /= 0) || (jget (body).grounded)) $ do
                assignedValue <- (GDHedgehogMotion.approach (jget (body).vx) (((Prelude.fromIntegral direction)) * maxSpeed) (rate * dt))
                jset (body).vx (assignedValue)
            when (((jget (body).grounded) && (jget (body).jump)) && (Prelude.not (jget (body).previousJump))) $ do
                jset (body).vy ((Prelude.negate jump))
                jset (body).grounded (False)
            dx <- jpure (((jget (body).vx) * dt))
            jset (body).x (((jget (body).x) + dx))
            jset (body).vy ((jmin (fallLimit) ((jget (body).vy) + (gravity * dt))))
            dy <- jpure (((jget (body).vy) * dt))
            hoisted_N70666 <- jpure ((jget (body).grounded))
            snap <- jpure ((if hoisted_N70666 then (jmax (3 :: Double) ((Prelude.abs dx) + ((1 :: Double)))) else (1 :: Double)))
            hoisted_N70827 <- jpure ((jget (body).x))
            surface <- (GDHedgehogMotionProfile.support profile (hoisted_N70827 + sensor) bottom snap (jmax (snap) (dy)))
            if (((jget (body).vy) >= ((0 :: Double))) && (jisFinite surface)) then do
                jset (body).y ((surface - foot))
                jset (body).vy ((0 :: Double))
                jset (body).grounded (True)
            else do
                jset (body).grounded (False)
                jset (body).y (((jget (body).y) + dy))
        Control.Monad.void (GDObject.setX anyType (jint (Prelude.fromIntegral (jroundd (jget (body).x)))))
        Control.Monad.void (GDObject.setY anyType (jint (Prelude.fromIntegral (jroundd (jget (body).y)))))
        Control.Monad.void (GDGameLayer.updatePosition layer)
        prefix <- jpure ((jconcatStrings [("__behavior."), (name), (".")]))
        Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) anyType (jconcatStrings [(prefix), ("GroundSpeed")]) (Prelude.realToFrac (jget (body).vx) :: Double))
        Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) anyType (jconcatStrings [(prefix), ("SpeedX")]) (Prelude.realToFrac (jget (body).vx) :: Double))
        Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) anyType (jconcatStrings [(prefix), ("SpeedY")]) (Prelude.realToFrac (jget (body).vy) :: Double))
        Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) anyType (jconcatStrings [(prefix), ("IsOnFloor")]) ((jget (body).grounded)))
        Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) anyType (jconcatStrings [(prefix), ("IsJumping")]) (((Prelude.not (jget (body).grounded)) && ((jget (body).vy) < ((0 :: Double))))))
        Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) anyType (jconcatStrings [(prefix), ("IsLeftKeyPressed")]) ((jget (body).left)))
        Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) anyType (jconcatStrings [(prefix), ("IsRightKeyPressed")]) ((jget (body).right)))
        jset (body).previousJump ((jget (body).jump))
        jset (body).left (False)
        jset (body).right (False)
        jset (body).jump (False)
        pure ()

-- Java nested class GDHedgehogMotionBody: move it to its own module GDHedgehogMotionBody
-- Java nested class GDHedgehogMotionProfile: move it to its own module GDHedgehogMotionProfile

