{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPhysicsJoints where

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
import qualified GDInstruction -- same package or java.lang
import qualified Vec2 -- org.jbox2d.common.Vec2
import qualified Body -- org.jbox2d.dynamics.Body
import qualified DistanceJointDef -- org.jbox2d.dynamics.joints.DistanceJointDef
import qualified FrictionJointDef -- org.jbox2d.dynamics.joints.FrictionJointDef
import qualified JointDef -- org.jbox2d.dynamics.joints.JointDef
import qualified PrismaticJointDef -- org.jbox2d.dynamics.joints.PrismaticJointDef
import qualified PulleyJointDef -- org.jbox2d.dynamics.joints.PulleyJointDef
import qualified RevoluteJointDef -- org.jbox2d.dynamics.joints.RevoluteJointDef
import qualified RopeJointDef -- org.jbox2d.dynamics.joints.RopeJointDef
import qualified WeldJointDef -- org.jbox2d.dynamics.joints.WeldJointDef
import qualified WheelJointDef -- org.jbox2d.dynamics.joints.WheelJointDef

default (Int, Int64, Double)

data GDPhysicsJoints = GDPhysicsJoints
    { header_ :: JavaHeader
    }

instance JavaNull GDPhysicsJoints where
    javaNull = javaNullRecord "GDPhysicsJoints"

instance JavaEquals GDPhysicsJoints where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPhysicsJoints where
    (==) = jrecordEquals

instance JavaObjectClass GDPhysicsJoints where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPhysicsJoints"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPhysicsJoints
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDPhysicsJoints header_
    jregisterLevel header_ this
    pure this

initFields_ :: GDPhysicsJoints -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDPhysicsJoints
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPhysicsJoints -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


enabled :: String -> IO (Bool)
enabled !value = do
        jpure ((((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower value) || ("1" == value)) || (Prelude.map Data.Char.toLower value == "true")))


angle :: Double -> IO (Float)
angle !degrees = do
        jpure ((jd2f (degrees * pi / 180)))


axis :: Body.Body -> Double -> IO (Vec2.Vec2)
axis owner !degrees = do
        hoisted_N66210 <- (Body.getAngle owner)
        angle <- jpure (((degrees * pi / 180) - hoisted_N66210))
        (Vec2.of_ (jd2f (Prelude.cos angle)) (jd2f (Prelude.sin angle)))


-- throws Exception
position :: GDInstruction.GDInstruction -> Int -> Float -> IO (Vec2.Vec2)
position action !index !scale = do
        hoisted_N66440 <- (GDInstruction.n action index)
        hoisted_N66488 <- (GDInstruction.n action (jint (index + 1)))
        (Vec2.of_ ((jd2f hoisted_N66440) / scale) ((jd2f hoisted_N66488) / scale))


-- throws Exception
create :: String -> Body.Body -> Body.Body -> GDInstruction.GDInstruction -> Float -> IO (JointDef.JointDef)
create !type_ a b data_ !scale = do
        first <- (GDPhysicsJoints.position data_ 2 (scale))
        second <- (GDPhysicsJoints.position data_ 5 (scale))
        localA <- (Body.getLocalPoint a first)
        localB <- (Body.getLocalPoint b second)
        result <- newIORef =<< jpure (javaNull)
        if ("Physics2::AddDistanceJoint" == type_) then do
            distance <- (DistanceJointDef.new_)
            Control.Monad.void (DistanceJointDef.initialize distance a b first second)
            (GDInstruction.n data_ 7) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0.0) $ do
                hoisted_N70968 <- (GDInstruction.n data_ 7)
                jset (distance).length ((jd2i ((jd2f hoisted_N70968) / scale)))
            hoisted_N71057 <- (GDInstruction.n data_ 8)
            jset (distance).frequencyHz ((jd2f (jmax (0) (hoisted_N71057))))
            jset (distance).dampingRatio ((if ((Prelude.length (jio (GDInstruction.p data_ 9))) == 0) then 1 else (jd2f (jmax (0) (jio (GDInstruction.n data_ 9))))))
            jset result ((javaCast distance :: JointDef.JointDef))
        else if ("Physics2::AddRevoluteJointBetweenTwoBodies" == type_) then do
            pivot <- (RevoluteJointDef.new_)
            Control.Monad.void (set ((jget (pivot).localAnchorA)) localA)
            Control.Monad.void (set ((jget (pivot).localAnchorB)) localB)
            hoisted_N70303 <- (GDInstruction.p data_ 7)
            assignedValue <- (GDPhysicsJoints.enabled (hoisted_N70303))
            jset (pivot).enableLimit (assignedValue)
            hoisted_N70372 <- (GDInstruction.n data_ 8)
            assignedValue <- (GDPhysicsJoints.angle (hoisted_N70372))
            jset (pivot).referenceAngle (assignedValue)
            hoisted_N70444 <- (GDInstruction.n data_ 9)
            assignedValue <- (GDPhysicsJoints.angle (hoisted_N70444))
            jset (pivot).lowerAngle (assignedValue)
            hoisted_N70516 <- (GDInstruction.n data_ 10)
            assignedValue <- (GDPhysicsJoints.angle (hoisted_N70516))
            jset (pivot).upperAngle (assignedValue)
            hoisted_N70586 <- (GDInstruction.p data_ 11)
            assignedValue <- (GDPhysicsJoints.enabled (hoisted_N70586))
            jset (pivot).enableMotor (assignedValue)
            hoisted_N70655 <- (GDInstruction.n data_ 12)
            assignedValue <- (GDPhysicsJoints.angle (hoisted_N70655))
            jset (pivot).motorSpeed (assignedValue)
            hoisted_N70732 <- (GDInstruction.n data_ 13)
            jset (pivot).maxMotorTorque ((jd2f (jmax (0) (hoisted_N70732))))
            jset result ((javaCast pivot :: JointDef.JointDef))
        else if ("Physics2::AddPrismaticJoint" == type_) then do
            slider <- (PrismaticJointDef.new_)
            Control.Monad.void (set ((jget (slider).localAnchorA)) localA)
            Control.Monad.void (set ((jget (slider).localAnchorB)) localB)
            hoisted_N69583 <- (GDInstruction.n data_ 7)
            hoisted_N69556 <- (GDPhysicsJoints.axis a (hoisted_N69583))
            Control.Monad.void (set ((jget (slider).localAxisA)) (hoisted_N69556))
            hoisted_N69656 <- (GDInstruction.n data_ 8)
            assignedValue <- (GDPhysicsJoints.angle (hoisted_N69656))
            jset (slider).referenceAngle (assignedValue)
            hoisted_N69726 <- (GDInstruction.p data_ 9)
            assignedValue <- (GDPhysicsJoints.enabled (hoisted_N69726))
            jset (slider).enableLimit (assignedValue)
            hoisted_N69783 <- (GDInstruction.n data_ 10)
            jset (slider).lowerTranslation (((jd2f hoisted_N69783) / scale))
            hoisted_N69852 <- (GDInstruction.n data_ 11)
            jset (slider).upperTranslation (((jd2f hoisted_N69852) / scale))
            hoisted_N69931 <- (GDInstruction.p data_ 12)
            assignedValue <- (GDPhysicsJoints.enabled (hoisted_N69931))
            jset (slider).enableMotor (assignedValue)
            hoisted_N69988 <- (GDInstruction.n data_ 13)
            jset (slider).motorSpeed (((jd2f hoisted_N69988) / scale))
            hoisted_N70074 <- (GDInstruction.n data_ 14)
            jset (slider).maxMotorForce ((jd2f (jmax (0) (hoisted_N70074))))
            jset result ((javaCast slider :: JointDef.JointDef))
        else if ("Physics2::AddPulleyJoint" == type_) then do
            pulley <- (PulleyJointDef.new_)
            hoisted_N68931 <- (GDInstruction.n data_ 13)
            ratio <- jpure ((jd2f hoisted_N68931))
            hoisted_N69007 <- (GDPhysicsJoints.position data_ 7 (scale))
            hoisted_N69051 <- (GDPhysicsJoints.position data_ 9 (scale))
            Control.Monad.void (PulleyJointDef.initialize pulley a b (hoisted_N69007) (hoisted_N69051) first second (if (ratio > 0.0) then ratio else 1))
            (GDInstruction.n data_ 11) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0.0) $ do
                hoisted_N69217 <- (GDInstruction.n data_ 11)
                jset (pulley).lengthA (((jd2f hoisted_N69217) / scale))
            (GDInstruction.n data_ 12) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0.0) $ do
                hoisted_N69329 <- (GDInstruction.n data_ 12)
                jset (pulley).lengthB (((jd2f hoisted_N69329) / scale))
            jset result ((javaCast pulley :: JointDef.JointDef))
        else if ("Physics2::AddWheelJoint" == type_) then do
            wheel <- (WheelJointDef.new_)
            Control.Monad.void (set ((jget (wheel).localAnchorA)) localA)
            Control.Monad.void (set ((jget (wheel).localAnchorB)) localB)
            hoisted_N68407 <- (GDInstruction.n data_ 7)
            hoisted_N68380 <- (GDPhysicsJoints.axis a (hoisted_N68407))
            Control.Monad.void (set ((jget (wheel).localAxisA)) (hoisted_N68380))
            hoisted_N68468 <- (GDInstruction.n data_ 8)
            jset (wheel).frequencyHz ((if (hoisted_N68468 > 0.0) then (jd2f (jio (GDInstruction.n data_ 8))) else 1))
            hoisted_N68581 <- (GDInstruction.n data_ 9)
            jset (wheel).dampingRatio ((jd2f (jmax (0) (hoisted_N68581))))
            hoisted_N68653 <- (GDInstruction.p data_ 10)
            assignedValue <- (GDPhysicsJoints.enabled (hoisted_N68653))
            jset (wheel).enableMotor (assignedValue)
            hoisted_N68722 <- (GDInstruction.n data_ 11)
            assignedValue <- (GDPhysicsJoints.angle (hoisted_N68722))
            jset (wheel).motorSpeed (assignedValue)
            hoisted_N68799 <- (GDInstruction.n data_ 12)
            jset (wheel).maxMotorTorque ((jd2f (jmax (0) (hoisted_N68799))))
            jset result ((javaCast wheel :: JointDef.JointDef))
        else if ("Physics2::AddWeldJoint" == type_) then do
            weld <- (WeldJointDef.new_)
            Control.Monad.void (set ((jget (weld).localAnchorA)) localA)
            Control.Monad.void (set ((jget (weld).localAnchorB)) localB)
            hoisted_N67990 <- (GDInstruction.n data_ 7)
            assignedValue <- (GDPhysicsJoints.angle (hoisted_N67990))
            jset (weld).referenceAngle (assignedValue)
            hoisted_N68050 <- (GDInstruction.n data_ 8)
            jset (weld).frequencyHz ((if (hoisted_N68050 > 0.0) then (jd2f (jio (GDInstruction.n data_ 8))) else 1))
            hoisted_N68163 <- (GDInstruction.n data_ 9)
            jset (weld).dampingRatio ((jd2f (jmax (0) (hoisted_N68163))))
            jset result ((javaCast weld :: JointDef.JointDef))
        else if ("Physics2::AddRopeJoint" == type_) then do
            rope <- (RopeJointDef.new_)
            Control.Monad.void (set ((jget (rope).localAnchorA)) localA)
            Control.Monad.void (set ((jget (rope).localAnchorB)) localB)
            hoisted_N67681 <- (GDInstruction.n data_ 7)
            jset (rope).maxLength ((if (hoisted_N67681 > 0.0) then ((jd2f (jio (GDInstruction.n data_ 7))) / scale) else (Prelude.fromIntegral (jio (Vec2.length ((jio (Vec2.sub second first))))))))
            jset result ((javaCast rope :: JointDef.JointDef))
        else if ("Physics2::AddFrictionJoint" == type_) then do
            friction <- (FrictionJointDef.new_)
            Control.Monad.void (set ((jget (friction).localAnchorA)) localA)
            Control.Monad.void (set ((jget (friction).localAnchorB)) localB)
            hoisted_N67383 <- (GDInstruction.n data_ 7)
            jset (friction).maxForce ((jd2f (jmax (0) (hoisted_N67383))))
            hoisted_N67462 <- (GDInstruction.n data_ 8)
            jset (friction).maxTorque ((jd2f (jmax (0) (hoisted_N67462))))
            jset result ((javaCast friction :: JointDef.JointDef))
        else do
            javaThrow ((JavaException "IllegalArgumentException" type_))
        jset ((jget result)).bodyA (a)
        jset ((jget result)).bodyB (b)
        hoisted_N71371 <- (GDInstruction.parameterCount data_)
        hoisted_N71350 <- (GDInstruction.p data_ (jint (hoisted_N71371 - 2)))
        assignedValue <- (GDPhysicsJoints.enabled (hoisted_N71350))
        jset ((jget result)).collideConnected (assignedValue)
        jpure ((jget result))


