{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Drive where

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
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified Iterator -- java.util.Iterator
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified CircleShape -- org.jbox2d.collision.shapes.CircleShape
import qualified PolygonShape -- org.jbox2d.collision.shapes.PolygonShape
import qualified Vec2 -- org.jbox2d.common.Vec2
import qualified Body -- org.jbox2d.dynamics.Body
import qualified BodyDef -- org.jbox2d.dynamics.BodyDef
import qualified BodyType -- org.jbox2d.dynamics.BodyType
import qualified FixtureDef -- org.jbox2d.dynamics.FixtureDef
import qualified World -- org.jbox2d.dynamics.World
import qualified FrictionJointDef -- org.jbox2d.dynamics.joints.FrictionJointDef
import qualified GearJointDef -- org.jbox2d.dynamics.joints.GearJointDef
import qualified Joint -- org.jbox2d.dynamics.joints.Joint
import qualified PrismaticJoint -- org.jbox2d.dynamics.joints.PrismaticJoint
import qualified RevoluteJoint -- org.jbox2d.dynamics.joints.RevoluteJoint
import qualified WheelJoint -- org.jbox2d.dynamics.joints.WheelJoint
import qualified MouseJoint -- org.jbox2d.dynamics.joints.MouseJoint
import qualified MouseJointDef -- org.jbox2d.dynamics.joints.MouseJointDef
import qualified RevoluteJointDef -- org.jbox2d.dynamics.joints.RevoluteJointDef

default (Int, Int64, Double)

data Drive = Drive
    { header_ :: JavaHeader
    , offset :: IORef (Vec2.Vec2)
    , angle :: IORef (Float)
    , force :: IORef (Float)
    , torque :: IORef (Float)
    , correction :: IORef (Float)
    }

instance JavaNull Drive where
    javaNull = javaNullRecord "Drive"

instance JavaEquals Drive where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Drive where
    (==) = jrecordEquals

instance JavaObjectClass Drive where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Drive"

instance (a ~ (Vec2.Vec2)) => JavaFieldOf.JFieldOf "offset" Drive a where
    jfieldOf object = object.offset

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "angle" Drive a where
    jfieldOf object = object.angle

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "force" Drive a where
    jfieldOf object = object.force

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "torque" Drive a where
    jfieldOf object = object.torque

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "correction" Drive a where
    jfieldOf object = object.correction

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Drive
newRecord_ = do
    header_ <- newJavaHeader
    offset <- newIORef javaNull
    angle <- newIORef 0.0
    force <- newIORef 0.0
    torque <- newIORef 0.0
    correction <- newIORef 0.0
    let this = Drive header_ offset angle force torque correction
    jregisterLevel header_ this
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: Drive -> IO ()
initFields_ this = do
    pure ()

new_2 :: GDInstruction.GDInstruction -> Float -> IO Drive
new_2 data_ scale = do
    this <- newRecord_
    init_2 this data_ scale
    pure this

init_2 :: Drive -> GDInstruction.GDInstruction -> Float -> IO ()
init_2 this data_ scale = do
        initFields_ this
        hoisted_N66431 <- (GDInstruction.n data_ 3)
        hoisted_N66487 <- (GDInstruction.n data_ 4)
        assignedValue <- (Vec2.of_ ((jd2f hoisted_N66431) / scale) ((jd2f hoisted_N66487) / scale))
        jset (this).offset (assignedValue)
        hoisted_N66580 <- (GDInstruction.n data_ 5)
        jset (this).angle ((jd2f ((hoisted_N66580) * pi / 180)))
        hoisted_N66670 <- (GDInstruction.n data_ 6)
        jset (this).force ((jd2f (jmax (0 :: Double) (hoisted_N66670))))
        hoisted_N66760 <- (GDInstruction.n data_ 7)
        jset (this).torque ((jd2f (jmax (0 :: Double) (hoisted_N66760))))
        jset (this).correction ((if ((Prelude.length (jio (GDInstruction.p data_ 8))) == 0) then 0.3 else (jd2f (jmax (0 :: Double) (jmin (1 :: Double) (jio (GDInstruction.n data_ 8)))))))
        pure ()


step :: (JavaObjectClass this_) => this_ -> Joint.Joint -> Float -> IO (())
step object_ a1 a2 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: Drive))) () a1 a2

step_super :: (JavaObjectClass this_) => this_ -> Joint.Joint -> Float -> IO (())
step_super object_ a1 a2 = (step_impl (javaCast object_ :: Drive)) a1 a2

step_impl :: Drive -> Joint.Joint -> Float -> IO (())
step_impl this joint !dt = do
        a <- (Joint.getBodyA joint)
        b <- (Joint.getBodyB joint)
        target <- (Body.getWorldPoint a (jget (this).offset))
        hoisted_N67266 <- (Body.getPosition b)
        error <- (Vec2.sub target (hoisted_N67266))
        hoisted_N67368 <- jpure ((jget (this).correction))
        hoisted_N67340 <- (Vec2.mulLocal error (hoisted_N67368 / dt))
        hoisted_N67399 <- (Body.getLinearVelocityFromWorldPoint a target)
        hoisted_N67331 <- (Vec2.addLocal hoisted_N67340 (hoisted_N67399))
        hoisted_N67436 <- (Body.getLinearVelocity b)
        desired <- (Vec2.subLocal hoisted_N67331 (hoisted_N67436))
        speed <- (Vec2.normalize desired)
        hoisted_N67580 <- (Body.getWorldCenter a)
        hoisted_N67559 <- (Vec2.sub target (hoisted_N67580))
        arm <- (Vec2.cross (hoisted_N67559) desired)
        inverse <- jpure ((((jget (a).m_invMass) + (jget (b).m_invMass)) + ((arm * arm) * (jget (a).m_invI))))
        when ((inverse > ((0 :: Float))) && (speed > ((0 :: Float)))) $ do
            impulse <- (Vec2.mulLocal desired (jmin ((jget (this).force) * dt) (speed / inverse)))
            hoisted_N67993 <- (Body.getWorldCenter b)
            Control.Monad.void (Body.applyLinearImpulse b impulse (hoisted_N67993))
            hoisted_N68038 <- (Vec2.negate impulse)
            Control.Monad.void (Body.applyLinearImpulse a (hoisted_N68038) target)
        angularInverse <- jpure (((jget (a).m_invI) + (jget (b).m_invI)))
        when (angularInverse > ((0 :: Float))) $ do
            hoisted_N68213 <- (Body.getAngle a)
            hoisted_N68232 <- jpure ((jget (this).angle))
            hoisted_N68247 <- (Body.getAngle b)
            delta <- jpure (((hoisted_N68213 + hoisted_N68232) - hoisted_N68247))
            hoisted_N68335 <- jpure ((jget (this).correction))
            hoisted_N68360 <- (Body.getAngularVelocity a)
            hoisted_N68380 <- (Body.getAngularVelocity b)
            required <- jpure (((((((delta * hoisted_N68335) / dt) + hoisted_N68360) - hoisted_N68380)) / angularInverse))
            impulse <- jpure ((jmax ((Prelude.negate (jget (this).torque)) * dt) (jmin ((jget (this).torque) * dt) (required))))
            Control.Monad.void (Body.applyAngularImpulse b (impulse))
            Control.Monad.void (Body.applyAngularImpulse a (Prelude.negate impulse))
        pure ()


