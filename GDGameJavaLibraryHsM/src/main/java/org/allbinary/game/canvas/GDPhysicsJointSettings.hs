{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPhysicsJointSettings where

import Prelude hiding (id)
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
import qualified HashMap -- java.util.HashMap
import qualified Vec2 -- org.jbox2d.common.Vec2
import qualified Joint -- org.jbox2d.dynamics.joints.Joint
import qualified DistanceJoint -- org.jbox2d.dynamics.joints.DistanceJoint
import qualified FrictionJoint -- org.jbox2d.dynamics.joints.FrictionJoint
import qualified GearJoint -- org.jbox2d.dynamics.joints.GearJoint
import qualified MouseJoint -- org.jbox2d.dynamics.joints.MouseJoint
import qualified PrismaticJoint -- org.jbox2d.dynamics.joints.PrismaticJoint
import qualified PulleyJoint -- org.jbox2d.dynamics.joints.PulleyJoint
import qualified RevoluteJoint -- org.jbox2d.dynamics.joints.RevoluteJoint
import qualified RopeJoint -- org.jbox2d.dynamics.joints.RopeJoint
import qualified WeldJoint -- org.jbox2d.dynamics.joints.WeldJoint
import qualified WheelJoint -- org.jbox2d.dynamics.joints.WheelJoint

default (Int, Int64, Double)

data GDPhysicsJointSettings = GDPhysicsJointSettings
    { header_ :: JavaHeader
    }

instance JavaNull GDPhysicsJointSettings where
    javaNull = javaNullRecord "GDPhysicsJointSettings"

instance JavaEquals GDPhysicsJointSettings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPhysicsJointSettings where
    (==) = jrecordEquals

instance JavaObjectClass GDPhysicsJointSettings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPhysicsJointSettings"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPhysicsJointSettings
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDPhysicsJointSettings header_
    jregisterLevel header_ this
    pure this

initFields_ :: GDPhysicsJointSettings -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDPhysicsJointSettings
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPhysicsJointSettings -> IO ()
init_ this = do
    initFields_ this


axisAngle :: Vec2.Vec2 -> IO (Double)
axisAngle axis = do
        jpure (((Prelude.atan2 ((jf2d (jget (axis).y))) ((jf2d (jget (axis).x)))) * 180 / pi))


id :: HashMap.HashMap -> Joint.Joint -> IO (Int)
id joints joint = do
    javaCatchReturn $ do
        (HashMap.keySet joints) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \key -> javaIteration (pure ()) $ do
            when (joint == ((javaCast (jio (HashMap.get joints (jget key))) :: Joint.Joint))) $ do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (((jget key))) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


read :: HashMap.HashMap -> Joint.Joint -> String -> Float -> Float -> IO (Double)
read joints joint !property !scale !inverseDt = do
    javaCatchReturn $ do
        when (javaInstanceOf joint "DistanceJoint") $ do
            current <- jpure ((javaCast joint :: DistanceJoint.DistanceJoint))
            when ("DistanceJointDampingRatio" == property) $ do
                hoisted_N66508 <- (DistanceJoint.getDampingRatio current)
                javaReturn ((jf2d hoisted_N66508) :: Double)
            when ("DistanceJointFrequency" == property) $ do
                hoisted_N66575 <- (DistanceJoint.getFrequency current)
                javaReturn ((jf2d hoisted_N66575) :: Double)
            when ("DistanceJointLength" == property) $ do
                hoisted_N66647 <- (DistanceJoint.getLength current)
                javaReturn ((jf2d (hoisted_N66647 * scale)) :: Double)
            javaReturn ((0 :: Double) :: Double)
        when (javaInstanceOf joint "RevoluteJoint") $ do
            current <- jpure ((javaCast joint :: RevoluteJoint.RevoluteJoint))
            when ("RevoluteJointReferenceAngle" == property) $ do
                hoisted_N66848 <- (RevoluteJoint.getReferenceAngle current)
                javaReturn (((jf2d hoisted_N66848) * 180 / pi) :: Double)
            when ("RevoluteJointAngle" == property) $ do
                hoisted_N66935 <- (RevoluteJoint.getJointAngle current)
                javaReturn (((jf2d hoisted_N66935) * 180 / pi) :: Double)
            when ("RevoluteJointSpeed" == property) $ do
                hoisted_N67022 <- (RevoluteJoint.getJointSpeed current)
                javaReturn (((jf2d hoisted_N67022) * 180 / pi) :: Double)
            when ("RevoluteJointMinAngle" == property) $ do
                hoisted_N67109 <- (RevoluteJoint.getLowerLimit current)
                javaReturn (((jf2d hoisted_N67109) * 180 / pi) :: Double)
            when ("RevoluteJointMaxAngle" == property) $ do
                hoisted_N67196 <- (RevoluteJoint.getUpperLimit current)
                javaReturn (((jf2d hoisted_N67196) * 180 / pi) :: Double)
            when ("RevoluteJointMaxMotorTorque" == property) $ do
                hoisted_N67265 <- (RevoluteJoint.getMaxMotorTorque current)
                javaReturn ((jf2d hoisted_N67265) :: Double)
            when ("RevoluteJointMotorTorque" == property) $ do
                hoisted_N67332 <- (RevoluteJoint.getMotorTorque current inverseDt)
                javaReturn ((jf2d hoisted_N67332) :: Double)
            when ("RevoluteJointMotorSpeed" == property) $ do
                hoisted_N67429 <- (RevoluteJoint.getMotorSpeed current)
                javaReturn (((jf2d hoisted_N67429) * 180 / pi) :: Double)
            when ("RevoluteJointMotorEnabled" == property) $ do
                hoisted_N67502 <- (RevoluteJoint.isMotorEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N67502 then 1 else 0)) :: Double)
            when ("RevoluteJointLimitsEnabled" == property) $ do
                hoisted_N67584 <- (RevoluteJoint.isLimitEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N67584 then 1 else 0)) :: Double)
            javaReturn ((0 :: Double) :: Double)
        when (javaInstanceOf joint "PrismaticJoint") $ do
            current <- jpure ((javaCast joint :: PrismaticJoint.PrismaticJoint))
            when ("PrismaticJointAxisAngle" == property) $ do
                hoisted_N67784 <- (PrismaticJoint.getLocalAxisA current)
                javaReturn =<< (GDPhysicsJointSettings.axisAngle (hoisted_N67784))
            when ("PrismaticJointSpeed" == property) $ do
                hoisted_N67856 <- (PrismaticJoint.getJointSpeed current)
                javaReturn ((jf2d (hoisted_N67856 * scale)) :: Double)
            when ("PrismaticJointTranslation" == property) $ do
                hoisted_N67938 <- (PrismaticJoint.getJointTranslation current)
                javaReturn ((jf2d (hoisted_N67938 * scale)) :: Double)
            when ("PrismaticJointReferenceAngle" == property) $ do
                hoisted_N68033 <- (PrismaticJoint.getReferenceAngle current)
                javaReturn (((jf2d hoisted_N68033) * 180 / pi) :: Double)
            when ("PrismaticJointMinTranslation" == property) $ do
                hoisted_N68107 <- (PrismaticJoint.getLowerLimit current)
                javaReturn ((jf2d (hoisted_N68107 * scale)) :: Double)
            when ("PrismaticJointMaxTranslation" == property) $ do
                hoisted_N68189 <- (PrismaticJoint.getUpperLimit current)
                javaReturn ((jf2d (hoisted_N68189 * scale)) :: Double)
            when ("PrismaticJointMotorForce" == property) $ do
                hoisted_N68266 <- (PrismaticJoint.getMotorForce current inverseDt)
                javaReturn ((jf2d hoisted_N68266) :: Double)
            when ("PrismaticJointMotorSpeed" == property) $ do
                hoisted_N68350 <- (PrismaticJoint.getMotorSpeed current)
                javaReturn ((jf2d (hoisted_N68350 * scale)) :: Double)
            when ("PrismaticJointMaxMotorForce" == property) $ do
                hoisted_N68427 <- (PrismaticJoint.getMaxMotorForce current)
                javaReturn ((jf2d hoisted_N68427) :: Double)
            when ("PrismaticJointMotorEnabled" == property) $ do
                hoisted_N68498 <- (PrismaticJoint.isMotorEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N68498 then 1 else 0)) :: Double)
            when ("PrismaticJointLimitsEnabled" == property) $ do
                hoisted_N68580 <- (PrismaticJoint.isLimitEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N68580 then 1 else 0)) :: Double)
            javaReturn ((0 :: Double) :: Double)
        when (javaInstanceOf joint "PulleyJoint") $ do
            current <- jpure ((javaCast joint :: PulleyJoint.PulleyJoint))
            when ("PulleyJointFirstLength" == property) $ do
                hoisted_N68769 <- (PulleyJoint.getLengthA current)
                javaReturn ((jf2d (hoisted_N68769 * scale)) :: Double)
            when ("PulleyJointSecondLength" == property) $ do
                hoisted_N68851 <- (PulleyJoint.getLengthB current)
                javaReturn ((jf2d (hoisted_N68851 * scale)) :: Double)
            when ("PulleyJointFirstGroundAnchorX" == property) $ do
                hoisted_N68942 <- (PulleyJoint.getGroundAnchorA current)
                javaReturn ((jf2d ((jget (hoisted_N68942).x) * scale)) :: Double)
            when ("PulleyJointFirstGroundAnchorY" == property) $ do
                hoisted_N69035 <- (PulleyJoint.getGroundAnchorA current)
                javaReturn ((jf2d ((jget (hoisted_N69035).y) * scale)) :: Double)
            when ("PulleyJointSecondGroundAnchorX" == property) $ do
                hoisted_N69128 <- (PulleyJoint.getGroundAnchorB current)
                javaReturn ((jf2d ((jget (hoisted_N69128).x) * scale)) :: Double)
            when ("PulleyJointSecondGroundAnchorY" == property) $ do
                hoisted_N69221 <- (PulleyJoint.getGroundAnchorB current)
                javaReturn ((jf2d ((jget (hoisted_N69221).y) * scale)) :: Double)
            when ("PulleyJointRatio" == property) $ do
                hoisted_N69300 <- (PulleyJoint.getRatio current)
                javaReturn ((jf2d hoisted_N69300) :: Double)
            javaReturn ((0 :: Double) :: Double)
        when (javaInstanceOf joint "GearJoint") $ do
            current <- jpure ((javaCast joint :: GearJoint.GearJoint))
            when ("GearJointRatio" == property) $ do
                hoisted_N69473 <- (GearJoint.getRatio current)
                javaReturn ((jf2d hoisted_N69473) :: Double)
            when ("GearJointFirstJoint" == property) $ do
                hoisted_N69568 <- (GearJoint.getJoint1 current)
                hoisted_N69540 <- (GDPhysicsJointSettings.id joints (hoisted_N69568))
                javaReturn ((Prelude.fromIntegral hoisted_N69540) :: Double)
            when ("GearJointSecondJoint" == property) $ do
                hoisted_N69666 <- (GearJoint.getJoint2 current)
                hoisted_N69638 <- (GDPhysicsJointSettings.id joints (hoisted_N69666))
                javaReturn ((Prelude.fromIntegral hoisted_N69638) :: Double)
            javaReturn ((0 :: Double) :: Double)
        when (javaInstanceOf joint "MouseJoint") $ do
            current <- jpure ((javaCast joint :: MouseJoint.MouseJoint))
            when ("MouseJointTargetX" == property) $ do
                hoisted_N69856 <- (MouseJoint.getTarget current)
                javaReturn ((jf2d ((jget (hoisted_N69856).x) * scale)) :: Double)
            when ("MouseJointTargetY" == property) $ do
                hoisted_N69949 <- (MouseJoint.getTarget current)
                javaReturn ((jf2d ((jget (hoisted_N69949).y) * scale)) :: Double)
            when ("MouseJointMaxForce" == property) $ do
                hoisted_N70028 <- (MouseJoint.getMaxForce current)
                javaReturn ((jf2d hoisted_N70028) :: Double)
            when ("MouseJointFrequency" == property) $ do
                hoisted_N70095 <- (MouseJoint.getFrequency current)
                javaReturn ((jf2d hoisted_N70095) :: Double)
            when ("MouseJointDampingRatio" == property) $ do
                hoisted_N70162 <- (MouseJoint.getDampingRatio current)
                javaReturn ((jf2d hoisted_N70162) :: Double)
            javaReturn ((0 :: Double) :: Double)
        when (javaInstanceOf joint "WheelJoint") $ do
            current <- jpure ((javaCast joint :: WheelJoint.WheelJoint))
            when ("WheelJointAxisAngle" == property) $ do
                hoisted_N70351 <- (WheelJoint.getLocalAxisA current)
                javaReturn =<< (GDPhysicsJointSettings.axisAngle (hoisted_N70351))
            when ("WheelJointTranslation" == property) $ do
                hoisted_N70423 <- (WheelJoint.getJointTranslation current)
                javaReturn ((jf2d (hoisted_N70423 * scale)) :: Double)
            when ("WheelJointSpeed" == property) $ do
                hoisted_N70518 <- (WheelJoint.getJointSpeed current)
                javaReturn (((jf2d hoisted_N70518) * 180 / pi) :: Double)
            when ("WheelJointMaxMotorTorque" == property) $ do
                hoisted_N70587 <- (WheelJoint.getMaxMotorTorque current)
                javaReturn ((jf2d hoisted_N70587) :: Double)
            when ("WheelJointMotorTorque" == property) $ do
                hoisted_N70654 <- (WheelJoint.getMotorTorque current inverseDt)
                javaReturn ((jf2d hoisted_N70654) :: Double)
            when ("WheelJointMotorSpeed" == property) $ do
                hoisted_N70751 <- (WheelJoint.getMotorSpeed current)
                javaReturn (((jf2d hoisted_N70751) * 180 / pi) :: Double)
            when ("WheelJointFrequency" == property) $ do
                hoisted_N70820 <- (WheelJoint.getSpringFrequencyHz current)
                javaReturn ((jf2d hoisted_N70820) :: Double)
            when ("WheelJointDampingRatio" == property) $ do
                hoisted_N70887 <- (WheelJoint.getSpringDampingRatio current)
                javaReturn ((jf2d hoisted_N70887) :: Double)
            when ("WheelJointMotorEnabled" == property) $ do
                hoisted_N70958 <- (WheelJoint.isMotorEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N70958 then 1 else 0)) :: Double)
            javaReturn ((0 :: Double) :: Double)
        when (javaInstanceOf joint "FrictionJoint") $ do
            current <- jpure ((javaCast joint :: FrictionJoint.FrictionJoint))
            when ("FrictionJointMaxForce" == property) $ do
                hoisted_N71142 <- (FrictionJoint.getMaxForce current)
                javaReturn ((jf2d hoisted_N71142) :: Double)
            when ("FrictionJointMaxTorque" == property) $ do
                hoisted_N71209 <- (FrictionJoint.getMaxTorque current)
                javaReturn ((jf2d hoisted_N71209) :: Double)
            javaReturn ((0 :: Double) :: Double)
        when (javaInstanceOf joint "RopeJoint") $ do
            current <- jpure ((javaCast joint :: RopeJoint.RopeJoint))
            when ("RopeJointMaxLength" == property) $ do
                hoisted_N71387 <- (RopeJoint.getMaxLength current)
                javaReturn ((jf2d (hoisted_N71387 * scale)) :: Double)
            javaReturn ((0 :: Double) :: Double)
        when (javaInstanceOf joint "WeldJoint") $ do
            current <- jpure ((javaCast joint :: WeldJoint.WeldJoint))
            when ("WeldJointReferenceAngle" == property) $ do
                hoisted_N71588 <- (WeldJoint.getReferenceAngle current)
                javaReturn (((jf2d hoisted_N71588) * 180 / pi) :: Double)
            when ("WeldJointFrequency" == property) $ do
                hoisted_N71657 <- (WeldJoint.getFrequency current)
                javaReturn ((jf2d hoisted_N71657) :: Double)
            when ("WeldJointDampingRatio" == property) $ do
                hoisted_N71724 <- (WeldJoint.getDampingRatio current)
                javaReturn ((jf2d hoisted_N71724) :: Double)
            javaReturn ((0 :: Double) :: Double)
        jpure ((0 :: Double))


update :: Joint.Joint -> String -> Double -> Float -> IO (())
update joint !property !value !scale = do
    javaCatchReturn $ do
        when ((Prelude.isNaN value) || (Prelude.isInfinite value)) $ do
            javaReturn (())
        v <- jpure ((jd2f value))
        if (javaInstanceOf joint "DistanceJoint") then do
            target <- jpure ((javaCast joint :: DistanceJoint.DistanceJoint))
            if ((property == "DistanceJointLength") && (v > ((0 :: Float)))) then do
                Control.Monad.void (DistanceJoint.setLength target (v / scale))
            else if ((property == "DistanceJointFrequency") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (DistanceJoint.setFrequency target v)
            else when ((property == "DistanceJointDampingRatio") && (v >= ((0 :: Float)))) $ do
                Control.Monad.void (DistanceJoint.setDampingRatio target v)
        else if (javaInstanceOf joint "RevoluteJoint") then do
            target <- jpure ((javaCast joint :: RevoluteJoint.RevoluteJoint))
            if ((property == "RevoluteJointMaxMotorTorque") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (RevoluteJoint.setMaxMotorTorque target v)
            else when (property == "RevoluteJointMotorSpeed") $ do
                Control.Monad.void (RevoluteJoint.setMotorSpeed target (jd2f (value * pi / 180)))
        else if (javaInstanceOf joint "PrismaticJoint") then do
            target <- jpure ((javaCast joint :: PrismaticJoint.PrismaticJoint))
            if ((property == "PrismaticJointMaxMotorForce") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (PrismaticJoint.setMaxMotorForce target v)
            else when (property == "PrismaticJointMotorSpeed") $ do
                Control.Monad.void (PrismaticJoint.setMotorSpeed target (v / scale))
        else if (javaInstanceOf joint "MouseJoint") then do
            target <- jpure ((javaCast joint :: MouseJoint.MouseJoint))
            if ((property == "MouseJointFrequency") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (MouseJoint.setFrequency target v)
            else if ((property == "MouseJointDampingRatio") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (MouseJoint.setDampingRatio target v)
            else when ((property == "MouseJointMaxForce") && (v >= ((0 :: Float)))) $ do
                Control.Monad.void (MouseJoint.setMaxForce target v)
        else if (javaInstanceOf joint "WheelJoint") then do
            target <- jpure ((javaCast joint :: WheelJoint.WheelJoint))
            if ((property == "WheelJointFrequency") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (WheelJoint.setSpringFrequencyHz target v)
            else if ((property == "WheelJointDampingRatio") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (WheelJoint.setSpringDampingRatio target v)
            else if ((property == "WheelJointMaxMotorTorque") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (WheelJoint.setMaxMotorTorque target v)
            else when (property == "WheelJointMotorSpeed") $ do
                Control.Monad.void (WheelJoint.setMotorSpeed target (jd2f (value * pi / 180)))
        else if (javaInstanceOf joint "WeldJoint") then do
            target <- jpure ((javaCast joint :: WeldJoint.WeldJoint))
            if ((property == "WeldJointFrequency") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (WeldJoint.setFrequency target v)
            else when ((property == "WeldJointDampingRatio") && (v >= ((0 :: Float)))) $ do
                Control.Monad.void (WeldJoint.setDampingRatio target v)
        else if (javaInstanceOf joint "FrictionJoint") then do
            target <- jpure ((javaCast joint :: FrictionJoint.FrictionJoint))
            if ((property == "FrictionJointMaxTorque") && (v >= ((0 :: Float)))) then do
                Control.Monad.void (FrictionJoint.setMaxTorque target v)
            else when ((property == "FrictionJointMaxForce") && (v >= ((0 :: Float)))) $ do
                Control.Monad.void (FrictionJoint.setMaxForce target v)
        else if ((javaInstanceOf joint "GearJoint") && (property == "GearJointRatio")) then do
            Control.Monad.void (GearJoint.setRatio (((javaCast joint :: GearJoint.GearJoint))) v)
        else when (((javaInstanceOf joint "RopeJoint") && (property == "RopeJointMaxLength")) && (v > ((0 :: Float)))) $ do
            Control.Monad.void (RopeJoint.setMaxLength (((javaCast joint :: RopeJoint.RopeJoint))) (v / scale))
    pure ()


