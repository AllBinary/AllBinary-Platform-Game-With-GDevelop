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
        jpure (((atan2 ((jget (axis).y)) ((jget (axis).x))) * 180 / pi))


id :: HashMap.HashMap -> Joint.Joint -> IO (Int)
id joints joint = do
    javaCatchReturn $ do
        (HashMap.keySet joints) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \key -> javaIteration (pure ()) $ do
            when ((jtoObject joint) == (jtoObject (jio (HashMap.get joints (jget key))))) $ do
                javaReturn ((jget key) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


read :: HashMap.HashMap -> Joint.Joint -> String -> Float -> Float -> IO (Double)
read joints joint !property !scale !inverseDt = do
    javaCatchReturn $ do
        when (javaInstanceOf joint "DistanceJoint") $ do
            current <- jpure ((javaCast joint :: DistanceJoint.DistanceJoint))
            when ("DistanceJointDampingRatio" == property) $ do
                javaReturn =<< (DistanceJoint.getDampingRatio current)
            when ("DistanceJointFrequency" == property) $ do
                javaReturn =<< (DistanceJoint.getFrequency current)
            when ("DistanceJointLength" == property) $ do
                hoisted_N66553 <- (DistanceJoint.getLength current)
                javaReturn ((hoisted_N66553 * scale) :: Double)
            javaReturn (0.0 :: Double)
        when (javaInstanceOf joint "RevoluteJoint") $ do
            current <- jpure ((javaCast joint :: RevoluteJoint.RevoluteJoint))
            when ("RevoluteJointReferenceAngle" == property) $ do
                hoisted_N66726 <- (RevoluteJoint.getReferenceAngle current)
                javaReturn (((hoisted_N66726) * 180 / pi) :: Double)
            when ("RevoluteJointAngle" == property) $ do
                hoisted_N66799 <- (RevoluteJoint.getJointAngle current)
                javaReturn (((hoisted_N66799) * 180 / pi) :: Double)
            when ("RevoluteJointSpeed" == property) $ do
                hoisted_N66872 <- (RevoluteJoint.getJointSpeed current)
                javaReturn (((hoisted_N66872) * 180 / pi) :: Double)
            when ("RevoluteJointMinAngle" == property) $ do
                hoisted_N66945 <- (RevoluteJoint.getLowerLimit current)
                javaReturn (((hoisted_N66945) * 180 / pi) :: Double)
            when ("RevoluteJointMaxAngle" == property) $ do
                hoisted_N67018 <- (RevoluteJoint.getUpperLimit current)
                javaReturn (((hoisted_N67018) * 180 / pi) :: Double)
            when ("RevoluteJointMaxMotorTorque" == property) $ do
                javaReturn =<< (RevoluteJoint.getMaxMotorTorque current)
            when ("RevoluteJointMotorTorque" == property) $ do
                javaReturn =<< (RevoluteJoint.getMotorTorque current inverseDt)
            when ("RevoluteJointMotorSpeed" == property) $ do
                hoisted_N67210 <- (RevoluteJoint.getMotorSpeed current)
                javaReturn (((hoisted_N67210) * 180 / pi) :: Double)
            when ("RevoluteJointMotorEnabled" == property) $ do
                hoisted_N67269 <- (RevoluteJoint.isMotorEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N67269 then 1 else 0)) :: Double)
            when ("RevoluteJointLimitsEnabled" == property) $ do
                hoisted_N67335 <- (RevoluteJoint.isLimitEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N67335 then 1 else 0)) :: Double)
            javaReturn (0.0 :: Double)
        when (javaInstanceOf joint "PrismaticJoint") $ do
            current <- jpure ((javaCast joint :: PrismaticJoint.PrismaticJoint))
            when ("PrismaticJointAxisAngle" == property) $ do
                hoisted_N67508 <- (PrismaticJoint.getLocalAxisA current)
                javaReturn =<< (GDPhysicsJointSettings.axisAngle (hoisted_N67508))
            when ("PrismaticJointSpeed" == property) $ do
                hoisted_N67568 <- (PrismaticJoint.getJointSpeed current)
                javaReturn ((hoisted_N67568 * scale) :: Double)
            when ("PrismaticJointTranslation" == property) $ do
                hoisted_N67635 <- (PrismaticJoint.getJointTranslation current)
                javaReturn ((hoisted_N67635 * scale) :: Double)
            when ("PrismaticJointReferenceAngle" == property) $ do
                hoisted_N67715 <- (PrismaticJoint.getReferenceAngle current)
                javaReturn (((hoisted_N67715) * 180 / pi) :: Double)
            when ("PrismaticJointMinTranslation" == property) $ do
                hoisted_N67775 <- (PrismaticJoint.getLowerLimit current)
                javaReturn ((hoisted_N67775 * scale) :: Double)
            when ("PrismaticJointMaxTranslation" == property) $ do
                hoisted_N67842 <- (PrismaticJoint.getUpperLimit current)
                javaReturn ((hoisted_N67842 * scale) :: Double)
            when ("PrismaticJointMotorForce" == property) $ do
                javaReturn =<< (PrismaticJoint.getMotorForce current inverseDt)
            when ("PrismaticJointMotorSpeed" == property) $ do
                hoisted_N67974 <- (PrismaticJoint.getMotorSpeed current)
                javaReturn ((hoisted_N67974 * scale) :: Double)
            when ("PrismaticJointMaxMotorForce" == property) $ do
                javaReturn =<< (PrismaticJoint.getMaxMotorForce current)
            when ("PrismaticJointMotorEnabled" == property) $ do
                hoisted_N68094 <- (PrismaticJoint.isMotorEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N68094 then 1 else 0)) :: Double)
            when ("PrismaticJointLimitsEnabled" == property) $ do
                hoisted_N68160 <- (PrismaticJoint.isLimitEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N68160 then 1 else 0)) :: Double)
            javaReturn (0.0 :: Double)
        when (javaInstanceOf joint "PulleyJoint") $ do
            current <- jpure ((javaCast joint :: PulleyJoint.PulleyJoint))
            when ("PulleyJointFirstLength" == property) $ do
                hoisted_N68320 <- (PulleyJoint.getLengthA current)
                javaReturn ((hoisted_N68320 * scale) :: Double)
            when ("PulleyJointSecondLength" == property) $ do
                hoisted_N68387 <- (PulleyJoint.getLengthB current)
                javaReturn ((hoisted_N68387 * scale) :: Double)
            when ("PulleyJointFirstGroundAnchorX" == property) $ do
                hoisted_N68461 <- (PulleyJoint.getGroundAnchorA current)
                javaReturn (((jget (hoisted_N68461).x) * scale) :: Double)
            when ("PulleyJointFirstGroundAnchorY" == property) $ do
                hoisted_N68536 <- (PulleyJoint.getGroundAnchorA current)
                javaReturn (((jget (hoisted_N68536).y) * scale) :: Double)
            when ("PulleyJointSecondGroundAnchorX" == property) $ do
                hoisted_N68611 <- (PulleyJoint.getGroundAnchorB current)
                javaReturn (((jget (hoisted_N68611).x) * scale) :: Double)
            when ("PulleyJointSecondGroundAnchorY" == property) $ do
                hoisted_N68686 <- (PulleyJoint.getGroundAnchorB current)
                javaReturn (((jget (hoisted_N68686).y) * scale) :: Double)
            when ("PulleyJointRatio" == property) $ do
                javaReturn =<< (PulleyJoint.getRatio current)
            javaReturn (0.0 :: Double)
        when (javaInstanceOf joint "GearJoint") $ do
            current <- jpure ((javaCast joint :: GearJoint.GearJoint))
            when ("GearJointRatio" == property) $ do
                javaReturn =<< (GearJoint.getRatio current)
            when ("GearJointFirstJoint" == property) $ do
                hoisted_N68976 <- (GearJoint.getJoint1 current)
                javaReturn =<< (fmap Prelude.fromIntegral (GDPhysicsJointSettings.id joints (hoisted_N68976)))
            when ("GearJointSecondJoint" == property) $ do
                hoisted_N69057 <- (GearJoint.getJoint2 current)
                javaReturn =<< (fmap Prelude.fromIntegral (GDPhysicsJointSettings.id joints (hoisted_N69057)))
            javaReturn (0.0 :: Double)
        when (javaInstanceOf joint "MouseJoint") $ do
            current <- jpure ((javaCast joint :: MouseJoint.MouseJoint))
            when ("MouseJointTargetX" == property) $ do
                hoisted_N69217 <- (MouseJoint.getTarget current)
                javaReturn (((jget (hoisted_N69217).x) * scale) :: Double)
            when ("MouseJointTargetY" == property) $ do
                hoisted_N69292 <- (MouseJoint.getTarget current)
                javaReturn (((jget (hoisted_N69292).y) * scale) :: Double)
            when ("MouseJointMaxForce" == property) $ do
                javaReturn =<< (MouseJoint.getMaxForce current)
            when ("MouseJointFrequency" == property) $ do
                javaReturn =<< (MouseJoint.getFrequency current)
            when ("MouseJointDampingRatio" == property) $ do
                javaReturn =<< (MouseJoint.getDampingRatio current)
            javaReturn (0.0 :: Double)
        when (javaInstanceOf joint "WheelJoint") $ do
            current <- jpure ((javaCast joint :: WheelJoint.WheelJoint))
            when ("WheelJointAxisAngle" == property) $ do
                hoisted_N69628 <- (WheelJoint.getLocalAxisA current)
                javaReturn =<< (GDPhysicsJointSettings.axisAngle (hoisted_N69628))
            when ("WheelJointTranslation" == property) $ do
                hoisted_N69688 <- (WheelJoint.getJointTranslation current)
                javaReturn ((hoisted_N69688 * scale) :: Double)
            when ("WheelJointSpeed" == property) $ do
                hoisted_N69768 <- (WheelJoint.getJointSpeed current)
                javaReturn (((hoisted_N69768) * 180 / pi) :: Double)
            when ("WheelJointMaxMotorTorque" == property) $ do
                javaReturn =<< (WheelJoint.getMaxMotorTorque current)
            when ("WheelJointMotorTorque" == property) $ do
                javaReturn =<< (WheelJoint.getMotorTorque current inverseDt)
            when ("WheelJointMotorSpeed" == property) $ do
                hoisted_N69960 <- (WheelJoint.getMotorSpeed current)
                javaReturn (((hoisted_N69960) * 180 / pi) :: Double)
            when ("WheelJointFrequency" == property) $ do
                javaReturn =<< (WheelJoint.getSpringFrequencyHz current)
            when ("WheelJointDampingRatio" == property) $ do
                javaReturn =<< (WheelJoint.getSpringDampingRatio current)
            when ("WheelJointMotorEnabled" == property) $ do
                hoisted_N70127 <- (WheelJoint.isMotorEnabled current)
                javaReturn ((Prelude.fromIntegral (if hoisted_N70127 then 1 else 0)) :: Double)
            javaReturn (0.0 :: Double)
        when (javaInstanceOf joint "FrictionJoint") $ do
            current <- jpure ((javaCast joint :: FrictionJoint.FrictionJoint))
            when ("FrictionJointMaxForce" == property) $ do
                javaReturn =<< (FrictionJoint.getMaxForce current)
            when ("FrictionJointMaxTorque" == property) $ do
                javaReturn =<< (FrictionJoint.getMaxTorque current)
            javaReturn (0.0 :: Double)
        when (javaInstanceOf joint "RopeJoint") $ do
            current <- jpure ((javaCast joint :: RopeJoint.RopeJoint))
            when ("RopeJointMaxLength" == property) $ do
                hoisted_N70488 <- (RopeJoint.getMaxLength current)
                javaReturn ((hoisted_N70488 * scale) :: Double)
            javaReturn (0.0 :: Double)
        when (javaInstanceOf joint "WeldJoint") $ do
            current <- jpure ((javaCast joint :: WeldJoint.WeldJoint))
            when ("WeldJointReferenceAngle" == property) $ do
                hoisted_N70661 <- (WeldJoint.getReferenceAngle current)
                javaReturn (((hoisted_N70661) * 180 / pi) :: Double)
            when ("WeldJointFrequency" == property) $ do
                javaReturn =<< (WeldJoint.getFrequency current)
            when ("WeldJointDampingRatio" == property) $ do
                javaReturn =<< (WeldJoint.getDampingRatio current)
            javaReturn (0.0 :: Double)
        jpure (0.0)


update :: Joint.Joint -> String -> Double -> Float -> IO (())
update joint !property !value !scale = do
    javaCatchReturn $ do
        when ((Prelude.isNaN value) || (Prelude.isInfinite value)) $ do
            javaReturn (())
        v <- jpure ((jd2f value))
        if (javaInstanceOf joint "DistanceJoint") then do
            target <- jpure ((javaCast joint :: DistanceJoint.DistanceJoint))
            if ((property == "DistanceJointLength") && (v > 0.0)) then do
                Control.Monad.void (DistanceJoint.setLength target (v / scale))
            else if ((property == "DistanceJointFrequency") && (v >= 0.0)) then do
                Control.Monad.void (DistanceJoint.setFrequency target v)
            else when ((property == "DistanceJointDampingRatio") && (v >= 0.0)) $ do
                Control.Monad.void (DistanceJoint.setDampingRatio target v)
        else if (javaInstanceOf joint "RevoluteJoint") then do
            target <- jpure ((javaCast joint :: RevoluteJoint.RevoluteJoint))
            if ((property == "RevoluteJointMaxMotorTorque") && (v >= 0.0)) then do
                Control.Monad.void (RevoluteJoint.setMaxMotorTorque target v)
            else when (property == "RevoluteJointMotorSpeed") $ do
                Control.Monad.void (RevoluteJoint.setMotorSpeed target (jd2f (value * pi / 180)))
        else if (javaInstanceOf joint "PrismaticJoint") then do
            target <- jpure ((javaCast joint :: PrismaticJoint.PrismaticJoint))
            if ((property == "PrismaticJointMaxMotorForce") && (v >= 0.0)) then do
                Control.Monad.void (PrismaticJoint.setMaxMotorForce target v)
            else when (property == "PrismaticJointMotorSpeed") $ do
                Control.Monad.void (PrismaticJoint.setMotorSpeed target (v / scale))
        else if (javaInstanceOf joint "MouseJoint") then do
            target <- jpure ((javaCast joint :: MouseJoint.MouseJoint))
            if ((property == "MouseJointFrequency") && (v >= 0.0)) then do
                Control.Monad.void (MouseJoint.setFrequency target v)
            else if ((property == "MouseJointDampingRatio") && (v >= 0.0)) then do
                Control.Monad.void (MouseJoint.setDampingRatio target v)
            else when ((property == "MouseJointMaxForce") && (v >= 0.0)) $ do
                Control.Monad.void (MouseJoint.setMaxForce target v)
        else if (javaInstanceOf joint "WheelJoint") then do
            target <- jpure ((javaCast joint :: WheelJoint.WheelJoint))
            if ((property == "WheelJointFrequency") && (v >= 0.0)) then do
                Control.Monad.void (WheelJoint.setSpringFrequencyHz target v)
            else if ((property == "WheelJointDampingRatio") && (v >= 0.0)) then do
                Control.Monad.void (WheelJoint.setSpringDampingRatio target v)
            else if ((property == "WheelJointMaxMotorTorque") && (v >= 0.0)) then do
                Control.Monad.void (WheelJoint.setMaxMotorTorque target v)
            else when (property == "WheelJointMotorSpeed") $ do
                Control.Monad.void (WheelJoint.setMotorSpeed target (jd2f (value * pi / 180)))
        else if (javaInstanceOf joint "WeldJoint") then do
            target <- jpure ((javaCast joint :: WeldJoint.WeldJoint))
            if ((property == "WeldJointFrequency") && (v >= 0.0)) then do
                Control.Monad.void (WeldJoint.setFrequency target v)
            else when ((property == "WeldJointDampingRatio") && (v >= 0.0)) $ do
                Control.Monad.void (WeldJoint.setDampingRatio target v)
        else if (javaInstanceOf joint "FrictionJoint") then do
            target <- jpure ((javaCast joint :: FrictionJoint.FrictionJoint))
            if ((property == "FrictionJointMaxTorque") && (v >= 0.0)) then do
                Control.Monad.void (FrictionJoint.setMaxTorque target v)
            else when ((property == "FrictionJointMaxForce") && (v >= 0.0)) $ do
                Control.Monad.void (FrictionJoint.setMaxForce target v)
        else if ((javaInstanceOf joint "GearJoint") && (property == "GearJointRatio")) then do
            Control.Monad.void (GearJoint.setRatio (((javaCast joint :: GearJoint.GearJoint))) v)
        else when (((javaInstanceOf joint "RopeJoint") && (property == "RopeJointMaxLength")) && (v > 0.0)) $ do
            Control.Monad.void (RopeJoint.setMaxLength (((javaCast joint :: RopeJoint.RopeJoint))) (v / scale))
    pure ()


