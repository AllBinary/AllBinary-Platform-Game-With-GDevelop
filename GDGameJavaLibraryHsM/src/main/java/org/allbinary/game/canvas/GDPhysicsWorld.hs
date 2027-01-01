{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPhysicsWorld where

import Prelude hiding (sequence)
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
import qualified GDPhysicsPool -- same package or java.lang
import qualified Entry -- same package or java.lang
import qualified Config -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDPhysicsContacts -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified Drive -- same package or java.lang
import qualified GDPhysicsJoints -- same package or java.lang
import qualified GDPhysicsJointSettings -- same package or java.lang
import qualified GDEventForces -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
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

data GDPhysicsWorld = GDPhysicsWorld
    { header_ :: JavaHeader
    , pool :: IORef (GDPhysicsPool.GDPhysicsPool)
    , world :: IORef (World.World)
    , fixed :: IORef (Body.Body)
    , bodies :: IORef (IdentityHashMap.IdentityHashMap)
    , contactQueries :: IORef (ArrayList.ArrayList)
    , joints :: IORef (HashMap.HashMap)
    , cameraTargets :: IORef (HashMap.HashMap)
    , templates :: IORef (HashMap.HashMap)
    , sequence :: IORef (Int)
    , scale :: IORef (Float)
    , rate :: IORef (Double)
    , frame :: IORef (Int)
    , drives :: IORef (IdentityHashMap.IdentityHashMap)
    , inverseStep :: IORef (Float)
    }

instance JavaNull GDPhysicsWorld where
    javaNull = javaNullRecord "GDPhysicsWorld"

instance JavaEquals GDPhysicsWorld where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPhysicsWorld where
    (==) = jrecordEquals

instance JavaObjectClass GDPhysicsWorld where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPhysicsWorld"

instance (a ~ (GDPhysicsPool.GDPhysicsPool)) => JavaFieldOf.JFieldOf "pool" GDPhysicsWorld a where
    jfieldOf object = object.pool

instance (a ~ (World.World)) => JavaFieldOf.JFieldOf "world" GDPhysicsWorld a where
    jfieldOf object = object.world

instance (a ~ (Body.Body)) => JavaFieldOf.JFieldOf "fixed" GDPhysicsWorld a where
    jfieldOf object = object.fixed

instance (a ~ (IdentityHashMap.IdentityHashMap)) => JavaFieldOf.JFieldOf "bodies" GDPhysicsWorld a where
    jfieldOf object = object.bodies

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "contactQueries" GDPhysicsWorld a where
    jfieldOf object = object.contactQueries

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "joints" GDPhysicsWorld a where
    jfieldOf object = object.joints

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "cameraTargets" GDPhysicsWorld a where
    jfieldOf object = object.cameraTargets

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "templates" GDPhysicsWorld a where
    jfieldOf object = object.templates

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sequence" GDPhysicsWorld a where
    jfieldOf object = object.sequence

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "scale" GDPhysicsWorld a where
    jfieldOf object = object.scale

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "rate" GDPhysicsWorld a where
    jfieldOf object = object.rate

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "frame" GDPhysicsWorld a where
    jfieldOf object = object.frame

instance (a ~ (IdentityHashMap.IdentityHashMap)) => JavaFieldOf.JFieldOf "drives" GDPhysicsWorld a where
    jfieldOf object = object.drives

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "inverseStep" GDPhysicsWorld a where
    jfieldOf object = object.inverseStep

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPhysicsWorld
newRecord_ = do
    header_ <- newJavaHeader
    pool <- newIORef javaNull
    world <- newIORef javaNull
    fixed <- newIORef javaNull
    bodies <- newIORef javaNull
    contactQueries <- newIORef javaNull
    joints <- newIORef javaNull
    cameraTargets <- newIORef javaNull
    templates <- newIORef javaNull
    sequence <- newIORef 0
    scale <- newIORef 0.0
    rate <- newIORef 0.0
    frame <- newIORef 0
    drives <- newIORef javaNull
    inverseStep <- newIORef 0.0
    let this = GDPhysicsWorld header_ pool world fixed bodies contactQueries joints cameraTargets templates sequence scale rate frame drives inverseStep
    jregisterLevel header_ this
    jregisterMethod header_ "followCamera" (\() -> followCamera_impl this)
    jregisterMethod header_ "timeScale" (\() -> timeScale_j0_impl this)
    jregisterMethod header_ "timeScale_1" (\() -> timeScale_j1_impl this)
    jregisterMethod header_ "gravity" (\() -> gravity_impl this)
    jregisterMethod header_ "ready" (\() -> ready_impl this)
    jregisterMethod header_ "restorePlacement" (\() -> restorePlacement_impl this)
    jregisterMethod header_ "begin" (\() -> begin_impl this)
    jregisterMethod header_ "bind" (\() -> bind_impl this)
    jregisterMethod header_ "configureActivation" (\() -> configureActivation_impl this)
    jregisterMethod header_ "anchor" (\() -> anchor_impl this)
    jregisterMethod header_ "hasAnchor" (\() -> hasAnchor_impl this)
    jregisterMethod header_ "anchorValue" (\() -> anchorValue_impl this)
    jregisterMethod header_ "point" (\() -> point_impl this)
    jregisterMethod header_ "center" (\() -> center_impl this)
    jregisterMethod header_ "attach" (\() -> attach_impl this)
    jregisterMethod header_ "connect" (\() -> connect_impl this)
    jregisterMethod header_ "gear" (\() -> gear_impl this)
    jregisterMethod header_ "sleeping" (\() -> sleeping_impl this)
    jregisterMethod header_ "firstJointBody" (\() -> firstJointBody_impl this)
    jregisterMethod header_ "changeGravityY" (\() -> changeGravityY_impl this)
    jregisterMethod header_ "jointValue" (\() -> jointValue_impl this)
    jregisterMethod header_ "adjustJoint" (\() -> adjustJoint_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "mouse" (\() -> mouse_impl this)
    jregisterMethod header_ "target" (\() -> target_impl this)
    jregisterMethod header_ "remove" (\() -> remove_impl this)
    jregisterMethod header_ "pivot" (\() -> pivot_impl this)
    jregisterMethod header_ "reactionForce" (\() -> reactionForce_impl this)
    jregisterMethod header_ "body" (\() -> body_impl this)
    jregisterMethod header_ "stationary" (\() -> stationary_impl this)
    jregisterMethod header_ "stationaryMode" (\() -> stationaryMode_impl this)
    jregisterMethod header_ "fixedRotation" (\() -> fixedRotation_impl this)
    jregisterMethod header_ "resizeCircle" (\() -> resizeCircle_impl this)
    jregisterMethod header_ "velocity" (\() -> velocity_j2_impl this)
    jregisterMethod header_ "velocity_3" (\() -> velocity_j3_impl this)
    jregisterMethod header_ "damping" (\() -> damping_j1_impl this)
    jregisterMethod header_ "damping_2" (\() -> damping_j2_impl this)
    jregisterMethod header_ "torque" (\() -> torque_impl this)
    jregisterMethod header_ "dragging" (\() -> dragging_impl this)
    jregisterMethod header_ "release" (\() -> release_impl this)
    jregisterMethod header_ "dragButton" (\() -> dragButton_impl this)
    jregisterMethod header_ "dragSetting" (\() -> dragSetting_impl this)
    jregisterMethod header_ "mass" (\() -> mass_impl this)
    jregisterMethod header_ "massCenter" (\() -> massCenter_impl this)
    jregisterMethod header_ "impulseToward" (\() -> impulseToward_impl this)
    jregisterMethod header_ "impulseAt" (\() -> impulseAt_impl this)
    jregisterMethod header_ "forceAt" (\() -> forceAt_impl this)
    jregisterMethod header_ "dynamic" (\() -> dynamic_impl this)
    jregisterMethod header_ "force" (\() -> force_impl this)
    jregisterMethod header_ "touching_overload1" (\() -> touching_overload1_impl this)
    jregisterMethod header_ "touching_overload2" (\() -> touching_overload2_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: GDPhysicsWorld -> IO ()
initFields_ this = do
    jset this.pool =<< (GDPhysicsPool.new_)
    jset this.world =<< (World.withPool (jio (Vec2.of_ 0 (9.8))) (jget (this).pool))
    jset this.fixed =<< (World.createBody ((jget (this).world)) (jio (BodyDef.new_)))
    jset this.bodies =<< (IdentityHashMap.new_)
    jset this.contactQueries =<< (ArrayList.new_)
    jset this.joints =<< (HashMap.new_)
    jset this.cameraTargets =<< (HashMap.new_)
    jset this.templates =<< (HashMap.new_)
    jset this.scale (100.0)
    jset this.rate (1.0)
    jset this.drives =<< (IdentityHashMap.new_)
    jset this.inverseStep (60.0)
    pure ()

new_ :: IO GDPhysicsWorld
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPhysicsWorld -> IO ()
init_ this = do
    initFields_ this


followCamera :: (JavaObjectClass this_) => this_ -> String -> GDGameLayer.GDGameLayer -> IO (())
followCamera object_ a1 a2 = jmethod object_ "followCamera" (\() -> (followCamera_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

followCamera_super :: (JavaObjectClass this_) => this_ -> String -> GDGameLayer.GDGameLayer -> IO (())
followCamera_super object_ a1 a2 = (followCamera_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

followCamera_impl :: GDPhysicsWorld -> String -> GDGameLayer.GDGameLayer -> IO (())
followCamera_impl this !name layer = do
        Control.Monad.void (HashMap.put ((jget (this).cameraTargets)) name layer)
        pure ()


timeScale_j0 :: (JavaObjectClass this_) => this_ -> IO (Double)
timeScale_j0 object_ = jmethod object_ "timeScale" (\() -> (timeScale_j0_impl (javaCast object_ :: GDPhysicsWorld))) ()

timeScale_j0_super :: (JavaObjectClass this_) => this_ -> IO (Double)
timeScale_j0_super object_ = (timeScale_j0_impl (javaCast object_ :: GDPhysicsWorld))

timeScale_j0_impl :: GDPhysicsWorld -> IO (Double)
timeScale_j0_impl this = do
        jpure ((jget (this).rate))


timeScale_j1 :: (JavaObjectClass this_) => this_ -> Double -> IO (())
timeScale_j1 object_ a1 = jmethod object_ "timeScale_1" (\() -> (timeScale_j1_impl (javaCast object_ :: GDPhysicsWorld))) () a1

timeScale_j1_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
timeScale_j1_super object_ a1 = (timeScale_j1_impl (javaCast object_ :: GDPhysicsWorld)) a1

timeScale_j1_impl :: GDPhysicsWorld -> Double -> IO (())
timeScale_j1_impl this !rate = do
        when (rate >= 0.0) $ do
            jset (this).rate (rate)
        pure ()

-- The Java overloads of timeScale by their parameter count
class JArity_GDPhysicsWorld_timeScale f_ where
    timeScale :: f_
instance (JavaObjectClass this_, r_ ~ (Double)) => JArity_GDPhysicsWorld_timeScale (this_ -> IO r_) where
    timeScale = timeScale_j0
instance (JavaObjectClass this_, a1 ~ (Double), r_ ~ (())) => JArity_GDPhysicsWorld_timeScale (this_ -> a1 -> IO r_) where
    timeScale = timeScale_j1


gravity :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
gravity object_ a1 a2 = jmethod object_ "gravity" (\() -> (gravity_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

gravity_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
gravity_super object_ a1 a2 = (gravity_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

gravity_impl :: GDPhysicsWorld -> Double -> Double -> IO (())
gravity_impl this !x !y = do
        hoisted_N67226 <- (Vec2.of_ (jd2f x) (jd2f y))
        Control.Monad.void (World.setGravity ((jget (this).world)) (hoisted_N67226))
        (IdentityHashMap.values ((jget (this).bodies))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Entry.Entry) >>= \entry -> javaIteration (pure ()) $ do
            Control.Monad.void (Body.setAwake ((jget ((jget entry)).body)) True)
        pure ()


ready :: (JavaObjectClass this_) => this_ -> IO (Bool)
ready object_ = jmethod object_ "ready" (\() -> (ready_impl (javaCast object_ :: GDPhysicsWorld))) ()

ready_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
ready_super object_ = (ready_impl (javaCast object_ :: GDPhysicsWorld))

ready_impl :: GDPhysicsWorld -> IO (Bool)
ready_impl this = do
        jpure (((jget (this).frame) > 0))


restorePlacement :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
restorePlacement object_ a1 = jmethod object_ "restorePlacement" (\() -> (restorePlacement_impl (javaCast object_ :: GDPhysicsWorld))) () a1

restorePlacement_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
restorePlacement_super object_ a1 = (restorePlacement_impl (javaCast object_ :: GDPhysicsWorld)) a1

restorePlacement_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (())
restorePlacement_impl this layer = do
    javaCatchReturn $ do
        (IdentityHashMap.containsKey ((jget (this).bodies)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        entry <- (fmap (\value_ -> javaCast value_ :: Entry.Entry) (IdentityHashMap.get ((jget (this).bodies)) layer))
        anyType <- jpure ((jget (layer).gdObject))
        assignedValue <- (GDObject.x anyType)
        jset (entry).x (assignedValue)
        assignedValue <- (GDObject.y anyType)
        jset (entry).y (assignedValue)
        assignedValue <- (GDObject.angle_j0 anyType)
        jset (entry).angle (assignedValue)
        hoisted_N68767 <- (GDPhysicsWorld.center this anyType)
        Control.Monad.void (Body.setTransform ((jget (entry).body)) (hoisted_N68767) (jd2f ((jget (entry).angle) * pi / 180)))
        hoisted_N68863 <- (Vec2.new_)
        Control.Monad.void (Body.setLinearVelocity ((jget (entry).body)) (hoisted_N68863))
        Control.Monad.void (Body.setAngularVelocity ((jget (entry).body)) 0)
        Control.Monad.void (Body.setAwake ((jget (entry).body)) True)
    pure ()


begin :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
begin object_ a1 a2 a3 = jmethod object_ "begin" (\() -> (begin_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3

begin_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
begin_super object_ a1 a2 a3 = (begin_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3

begin_impl :: GDPhysicsWorld -> Double -> Double -> Double -> IO (())
begin_impl this !scale !gravityX !gravityY = do
        Control.Monad.void (HashMap.clear ((jget (this).cameraTargets)))
        readIORef (this).frame >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            jset (this).scale ((if (scale > 0.0) then (jd2f scale) else 100))
            hoisted_N69132 <- (Vec2.of_ (jd2f gravityX) (jd2f gravityY))
            Control.Monad.void (World.setGravity ((jget (this).world)) (hoisted_N69132))
            Control.Monad.void (World.setAutoClearForces ((jget (this).world)) False)
        jset (this).frame (jint ((jget (this).frame) + 1))
        pure ()


-- throws Exception
bind :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> String -> String -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> Bool -> Bool -> Int -> Int -> Bool -> String -> Double -> Double -> Double -> IO (())
bind object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17 a18 a19 a20 a21 a22 a23 a24 = jmethod object_ "bind" (\() -> (bind_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17 a18 a19 a20 a21 a22 a23 a24

bind_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> String -> String -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> Bool -> Bool -> Int -> Int -> Bool -> String -> Double -> Double -> Double -> IO (())
bind_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17 a18 a19 a20 a21 a22 a23 a24 = (bind_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17 a18 a19 a20 a21 a22 a23 a24

bind_impl :: GDPhysicsWorld -> BasicArrayList.BasicArrayList -> String -> String -> String -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> Bool -> Bool -> Int -> Int -> Bool -> String -> Double -> Double -> Double -> IO (())
bind_impl this layers !name !bodyType !shape !width !height !offsetX !offsetY !density !friction !restitution !gravityScale !linearDamping !angularDamping !fixedRotation !bullet !canSleep !category !mask !draggable !button !force !frequency !damping = do
        (HashMap.containsKey ((jget (this).templates)) name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            config <- (Config.new_)
            hoisted_N69430 <- jpure ((jget (config).body))
            jset (hoisted_N69430).type_ ((if ("Static" == bodyType) then BodyType.sTATIC else (if ("Kinematic" == bodyType) then BodyType.kINEMATIC else BodyType.dYNAMIC)))
            jset ((jget (config).body)).bullet (bullet)
            jset ((jget (config).body)).fixedRotation (fixedRotation)
            jset ((jget (config).body)).allowSleep (canSleep)
            jset ((jget (config).body)).gravityScale ((jd2f gravityScale))
            jset ((jget (config).body)).linearDamping ((jd2f linearDamping))
            jset ((jget (config).body)).angularDamping ((jd2f angularDamping))
            jset ((jget ((jget (config).fixture)).filter)).categoryBits (category)
            jset ((jget ((jget (config).fixture)).filter)).maskBits (mask)
            hoisted_N69933 <- jpure ((jget (config).fixture))
            jset (hoisted_N69933).density ((jd2f (jmax (0) (density))))
            hoisted_N70005 <- jpure ((jget (config).fixture))
            jset (hoisted_N70005).friction ((jd2f (jmax (0) (friction))))
            hoisted_N70077 <- jpure ((jget (config).fixture))
            jset (hoisted_N70077).restitution ((jd2f (jmax (0) (restitution))))
            jset (config).circle (("Circle" == shape))
            jset (config).width (width)
            jset (config).height (height)
            jset (config).offsetX (offsetX)
            jset (config).offsetY (offsetY)
            jset (config).draggable (draggable)
            jset (config).button (jforceString (button))
            jset (config).force (force)
            jset (config).frequency (frequency)
            jset (config).damping (damping)
            Control.Monad.void (HashMap.put ((jget (this).templates)) name config)
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N70554 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N70554 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            entry <- (GDPhysicsWorld.attach this layer name)
            anyType <- jpure ((jget (layer).gdObject))
            jset (entry).seen ((jget (this).frame))
            when ((((jget (entry).x) /= (jio (GDObject.x anyType))) || ((jget (entry).y) /= (jio (GDObject.y anyType)))) || ((jget (entry).angle) /= (jio (GDObject.angle_j0 anyType)))) $ do
                hoisted_N70943 <- (GDPhysicsWorld.center this anyType)
                hoisted_N70985 <- (GDObject.angle_j0 anyType)
                Control.Monad.void (Body.setTransform ((jget (entry).body)) (hoisted_N70943) (jd2f ((hoisted_N70985) * pi / 180)))
                Control.Monad.void (Body.setAwake ((jget (entry).body)) True)
        pure ()


configureActivation :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
configureActivation object_ a1 a2 = jmethod object_ "configureActivation" (\() -> (configureActivation_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

configureActivation_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
configureActivation_super object_ a1 a2 = (configureActivation_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

configureActivation_impl :: GDPhysicsWorld -> String -> String -> IO (())
configureActivation_impl this !anyType !behavior = do
        hoisted_N71676 <- (HashMap.get ((jget (this).templates)) anyType)
        jset (hoisted_N71676).activationName (jforceString (behavior))
        pure ()


anchor :: (JavaObjectClass this_) => this_ -> String -> String -> Double -> Double -> IO (())
anchor object_ a1 a2 a3 a4 = jmethod object_ "anchor" (\() -> (anchor_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3 a4

anchor_super :: (JavaObjectClass this_) => this_ -> String -> String -> Double -> Double -> IO (())
anchor_super object_ a1 a2 a3 a4 = (anchor_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3 a4

anchor_impl :: GDPhysicsWorld -> String -> String -> Double -> Double -> IO (())
anchor_impl this !anyType !point !x !y = do
        readIORef (this).frame >>= \javaGuardValue_ -> when (javaGuardValue_ == 1) $ do
            hoisted_N71838 <- (HashMap.get ((jget (this).templates)) anyType)
            hoisted_N71879 <- (Vec2.of_ (jd2f x) (jd2f y))
            Control.Monad.void (HashMap.put ((jget (hoisted_N71838).anchors)) point (hoisted_N71879))
        pure ()


hasAnchor :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
hasAnchor object_ a1 a2 = jmethod object_ "hasAnchor" (\() -> (hasAnchor_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

hasAnchor_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
hasAnchor_super object_ a1 a2 = (hasAnchor_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

hasAnchor_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
hasAnchor_impl this layer !name = do
        hoisted_N72059 <- (IdentityHashMap.containsKey ((jget (this).bodies)) layer)
        jpure ((hoisted_N72059 && ((((jio (HashMap.containsKey ((jget ((jget ((jio (IdentityHashMap.get ((jget (this).bodies)) layer))).config)).anchors)) name)) || (Prelude.map Data.Char.toLower "Centre" == Prelude.map Data.Char.toLower name)) || (Prelude.map Data.Char.toLower "Center" == Prelude.map Data.Char.toLower name)))))


anchorValue :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (Double)
anchorValue object_ a1 a2 a3 = jmethod object_ "anchorValue" (\() -> (anchorValue_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3

anchorValue_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (Double)
anchorValue_super object_ a1 a2 a3 = (anchorValue_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3

anchorValue_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (Double)
anchorValue_impl this layer !name !horizontal = do
    javaCatchReturn $ do
        entry <- (fmap (\value_ -> javaCast value_ :: Entry.Entry) (IdentityHashMap.get ((jget (this).bodies)) layer))
        anyType <- jpure ((jget (layer).gdObject))
        (HashMap.containsKey ((jget ((jget (entry).config)).anchors)) name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((Prelude.fromIntegral (if horizontal then (jio (GDObject.centerX anyType)) else (jio (GDObject.centerY anyType)))) :: Double)
        point <- (fmap (\value_ -> javaCast value_ :: Vec2.Vec2) (HashMap.get ((jget ((jget (entry).config)).anchors)) name))
        hoisted_N72624 <- jpure ((jget (point).x))
        hoisted_N72657 <- jpure ((jget (anyType).scaleX))
        hoisted_N72680 <- jpure ((jget (anyType).width))
        hoisted_N72715 <- jpure ((jget (point).y))
        local <- (GDPhysicsWorld.point this (Prelude.realToFrac (jnumericDouble ((hoisted_N72624 * (Prelude.abs (hoisted_N72657))) - ((Prelude.fromIntegral hoisted_N72680) * 0.5)))) (Prelude.realToFrac (jnumericDouble ((hoisted_N72715 * (Prelude.abs (jget (anyType).scaleY))) - ((Prelude.fromIntegral (jget (anyType).height)) * 0.5)))))
        worldPoint <- (Body.getWorldPoint ((jget (entry).body)) local)
        jpure (((jget (this).scale) * ((if horizontal then (jget (worldPoint).x) else (jget (worldPoint).y)))))


point :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Vec2.Vec2)
point object_ a1 a2 = jmethod object_ "point" (\() -> (point_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

point_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Vec2.Vec2)
point_super object_ a1 a2 = (point_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

point_impl :: GDPhysicsWorld -> Double -> Double -> IO (Vec2.Vec2)
point_impl this !x !y = do
        (Vec2.of_ (jd2f ((x / (jf2d (jget (this).scale))))) (jd2f ((y / (jf2d (jget (this).scale))))))


center :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (Vec2.Vec2)
center object_ a1 = jmethod object_ "center" (\() -> (center_impl (javaCast object_ :: GDPhysicsWorld))) () a1

center_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (Vec2.Vec2)
center_super object_ a1 = (center_impl (javaCast object_ :: GDPhysicsWorld)) a1

center_impl :: GDPhysicsWorld -> GDObject.GDObject -> IO (Vec2.Vec2)
center_impl this anyType = do
        hoisted_N73230 <- (GDObject.x anyType)
        hoisted_N73250 <- jpure ((jget (anyType).width))
        hoisted_N73281 <- (GDObject.y anyType)
        (GDPhysicsWorld.point this ((Prelude.fromIntegral hoisted_N73230) + ((Prelude.fromIntegral hoisted_N73250) * 0.5)) ((Prelude.fromIntegral hoisted_N73281) + ((Prelude.fromIntegral (jget (anyType).height)) * 0.5)))


attach :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Entry.Entry)
attach object_ a1 a2 = jmethod object_ "attach" (\() -> (attach_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

attach_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Entry.Entry)
attach_super object_ a1 a2 = (attach_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

attach_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> String -> IO (Entry.Entry)
attach_impl this layer !name = do
    javaCatchReturn $ do
        (IdentityHashMap.containsKey ((jget (this).bodies)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn =<< (IdentityHashMap.get ((jget (this).bodies)) layer)
        config <- (fmap (\value_ -> javaCast value_ :: Config.Config) (HashMap.get ((jget (this).templates)) name))
        when (config == javaNull) $ do
            javaThrow ((JavaException "IllegalStateException" (jconcatStrings [("Missing Physics2 definition "), (name)])))
        anyType <- jpure ((jget (layer).gdObject))
        hoisted_N73655 <- jpure ((jget (config).body))
        hoisted_N73674 <- (GDPhysicsWorld.center this anyType)
        Control.Monad.void (set ((jget (hoisted_N73655).position)) (hoisted_N73674))
        hoisted_N73713 <- jpure ((jget (config).body))
        hoisted_N73750 <- (GDObject.angle_j0 anyType)
        jset (hoisted_N73713).angle ((jd2f ((hoisted_N73750) * pi / 180)))
        body <- (World.createBody ((jget (this).world)) (jget (config).body))
        readIORef (config).circle >>= \javaGuardValue_ -> if javaGuardValue_ then do
            circle <- (CircleShape.new_)
            hoisted_N74440 <- (GDPhysicsWorld.point this (jget (config).offsetX) (jget (config).offsetY))
            Control.Monad.void (set ((jget (circle).m_p)) (hoisted_N74440))
            radius <- jpure ((if ((jget (config).width) > 0.0) then (jget (config).width) else ((Prelude.fromIntegral ((jint ((jget (anyType).width) + (jget (anyType).height))))) * 0.25)))
            jset (circle).m_radius ((jd2f (((jmax (0.1) (radius)) / (jf2d (jget (this).scale))))))
            jset ((jget (config).fixture)).shape (circle)
        else do
            rectangle <- (PolygonShape.new_)
            w <- jpure ((if ((jget (config).width) > 0.0) then (jget (config).width) else (Prelude.fromIntegral (jget (anyType).width))))
            h <- jpure ((if ((jget (config).height) > 0.0) then (jget (config).height) else (Prelude.fromIntegral (jget (anyType).height))))
            hoisted_N74169 <- jpure ((jget (this).scale))
            hoisted_N74237 <- jpure ((jget (this).scale))
            hoisted_N74255 <- (GDPhysicsWorld.point this (jget (config).offsetX) (jget (config).offsetY))
            Control.Monad.void (PolygonShape.setAsOrientedBox rectangle (jd2f ((((jmax (0.1) (w)) * 0.5) / (jf2d hoisted_N74169)))) (jd2f ((((jmax (0.1) (h)) * 0.5) / (jf2d hoisted_N74237)))) (hoisted_N74255) 0)
            jset ((jget (config).fixture)).shape (rectangle)
        Control.Monad.void (Body.createFixture body (jget (config).fixture))
        entry <- (Entry.new_3 body config anyType)
        jset (entry).seen ((jget (this).frame))
        Control.Monad.void (IdentityHashMap.put ((jget (this).bodies)) layer entry)
        jpure (entry)


-- throws Exception
connect :: (JavaObjectClass this_) => this_ -> String -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> GDInstruction.GDInstruction -> IO (Int)
connect object_ a1 a2 a3 a4 = jmethod object_ "connect" (\() -> (connect_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3 a4

connect_super :: (JavaObjectClass this_) => this_ -> String -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> GDInstruction.GDInstruction -> IO (Int)
connect_super object_ a1 a2 a3 a4 = (connect_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3 a4

connect_impl :: GDPhysicsWorld -> String -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> GDInstruction.GDInstruction -> IO (Int)
connect_impl this !type_ first second data_ = do
    javaCatchReturn $ do
        when (first == second) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        a <- (GDPhysicsWorld.body this first)
        b <- (GDPhysicsWorld.body this second)
        when (type_ == "Physics2::AddMotorJoint") $ do
            link <- (FrictionJointDef.new_)
            jset (link).bodyA (a)
            jset (link).bodyB (b)
            hoisted_N77607 <- (GDInstruction.p data_ 9)
            assignedValue <- (GDPhysicsJoints.enabled (hoisted_N77607))
            jset (link).collideConnected (assignedValue)
            drive <- (Drive.new_2 data_ (jget (this).scale))
            handle <- (World.createJoint ((jget (this).world)) link)
            Control.Monad.void (IdentityHashMap.put ((jget (this).drives)) handle drive)
            javaReturn =<< (GDPhysicsWorld.add this handle)
        hoisted_N77872 <- (GDPhysicsJoints.create type_ a b data_ (jget (this).scale))
        hoisted_N77852 <- (World.createJoint ((jget (this).world)) (hoisted_N77872))
        (GDPhysicsWorld.add this (hoisted_N77852))


-- throws Exception
gear :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> IO (Int)
gear object_ a1 = jmethod object_ "gear" (\() -> (gear_impl (javaCast object_ :: GDPhysicsWorld))) () a1

gear_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> IO (Int)
gear_super object_ a1 = (gear_impl (javaCast object_ :: GDPhysicsWorld)) a1

gear_impl :: GDPhysicsWorld -> GDInstruction.GDInstruction -> IO (Int)
gear_impl this data_ = do
    javaCatchReturn $ do
        hoisted_N78114 <- (GDInstruction.n data_ 2)
        first <- (fmap (\value_ -> javaCast value_ :: Joint.Joint) (HashMap.get ((jget (this).joints)) (jd2i hoisted_N78114)))
        hoisted_N78201 <- (GDInstruction.n data_ 3)
        second <- (fmap (\value_ -> javaCast value_ :: Joint.Joint) (HashMap.get ((jget (this).joints)) (jd2i hoisted_N78201)))
        when (((first == second) || (Prelude.not (((javaInstanceOf first "RevoluteJoint") || (javaInstanceOf first "PrismaticJoint"))))) || (Prelude.not (((javaInstanceOf second "RevoluteJoint") || (javaInstanceOf second "PrismaticJoint"))))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        gear <- (GearJointDef.new_)
        jset (gear).joint1 (first)
        jset (gear).joint2 (second)
        assignedValue <- (Joint.getBodyB first)
        jset (gear).bodyA (assignedValue)
        assignedValue <- (Joint.getBodyB second)
        jset (gear).bodyB (assignedValue)
        jset (gear).ratio ((if ((Prelude.length (jio (GDInstruction.p data_ 4))) == 0) then 1 else (jd2f (jio (GDInstruction.n data_ 4)))))
        hoisted_N78743 <- (GDInstruction.p data_ 5)
        assignedValue <- (GDPhysicsJoints.enabled (hoisted_N78743))
        jset (gear).collideConnected (assignedValue)
        hoisted_N78785 <- (World.createJoint ((jget (this).world)) gear)
        (GDPhysicsWorld.add this (hoisted_N78785))


sleeping :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
sleeping object_ a1 = jmethod object_ "sleeping" (\() -> (sleeping_impl (javaCast object_ :: GDPhysicsWorld))) () a1

sleeping_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
sleeping_super object_ a1 = (sleeping_impl (javaCast object_ :: GDPhysicsWorld)) a1

sleeping_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (Bool)
sleeping_impl this layer = do
        hoisted_N78912 <- (IdentityHashMap.containsKey ((jget (this).bodies)) layer)
        jpure ((hoisted_N78912 && (Prelude.not (jio (Body.isAwake ((jio (GDPhysicsWorld.body this layer))))))))


firstJointBody :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> IO (Bool)
firstJointBody object_ a1 a2 = jmethod object_ "firstJointBody" (\() -> (firstJointBody_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

firstJointBody_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> IO (Bool)
firstJointBody_super object_ a1 a2 = (firstJointBody_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

firstJointBody_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Int -> IO (Bool)
firstJointBody_impl this layer !id = do
        hoisted_N79036 <- (HashMap.containsKey ((jget (this).joints)) id)
        jpure (((hoisted_N79036 && (jio (IdentityHashMap.containsKey ((jget (this).bodies)) layer))) && ((jio (Joint.getBodyA ((jio (HashMap.get ((jget (this).joints)) id))))) == (jio (GDPhysicsWorld.body this layer)))))


-- throws Exception
changeGravityY :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> IO (())
changeGravityY object_ a1 = jmethod object_ "changeGravityY" (\() -> (changeGravityY_impl (javaCast object_ :: GDPhysicsWorld))) () a1

changeGravityY_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> IO (())
changeGravityY_super object_ a1 = (changeGravityY_impl (javaCast object_ :: GDPhysicsWorld)) a1

changeGravityY_impl :: GDPhysicsWorld -> GDInstruction.GDInstruction -> IO (())
changeGravityY_impl this data_ = do
        hoisted_N79254 <- (World.getGravity ((jget (this).world)))
        hoisted_N79247 <- jpure ((jget (hoisted_N79254).x))
        hoisted_N79305 <- (World.getGravity ((jget (this).world)))
        hoisted_N79279 <- (GDInstruction.speedValue data_ (Prelude.realToFrac (jnumericDouble (jget (hoisted_N79305).y))) 2)
        Control.Monad.void (GDPhysicsWorld.gravity this (Prelude.realToFrac (jnumericDouble hoisted_N79247)) (hoisted_N79279))
        pure ()


jointValue :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Double)
jointValue object_ a1 a2 = jmethod object_ "jointValue" (\() -> (jointValue_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

jointValue_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Double)
jointValue_super object_ a1 a2 = (jointValue_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

jointValue_impl :: GDPhysicsWorld -> String -> Int -> IO (Double)
jointValue_impl this !property !id = do
    javaCatchReturn $ do
        joint <- (fmap (\value_ -> javaCast value_ :: Joint.Joint) (HashMap.get ((jget (this).joints)) id))
        (IdentityHashMap.containsKey ((jget (this).drives)) joint) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            drive <- (fmap (\value_ -> javaCast value_ :: Drive.Drive) (IdentityHashMap.get ((jget (this).drives)) joint))
            when ("MotorJointOffsetX" == property) $ do
                javaReturn (((jget ((jget (drive).offset)).x) * (jget (this).scale)) :: Double)
            when ("MotorJointOffsetY" == property) $ do
                javaReturn (((jget ((jget (drive).offset)).y) * (jget (this).scale)) :: Double)
            when ("MotorJointAngularOffset" == property) $ do
                javaReturn (((jget (drive).angle) * 180 / pi) :: Double)
            when ("MotorJointMaxForce" == property) $ do
                javaReturn ((jf2d (jget (drive).force)) :: Double)
            when ("MotorJointMaxTorque" == property) $ do
                javaReturn ((jf2d (jget (drive).torque)) :: Double)
            when ("MotorJointCorrectionFactor" == property) $ do
                javaReturn ((jf2d (jget (drive).correction)) :: Double)
            javaReturn (0.0 :: Double)
        (GDPhysicsJointSettings.read (jget (this).joints) joint property (jget (this).scale) (jget (this).inverseStep))


-- throws Exception
adjustJoint :: (JavaObjectClass this_) => this_ -> String -> GDInstruction.GDInstruction -> IO (())
adjustJoint object_ a1 a2 = jmethod object_ "adjustJoint" (\() -> (adjustJoint_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

adjustJoint_super :: (JavaObjectClass this_) => this_ -> String -> GDInstruction.GDInstruction -> IO (())
adjustJoint_super object_ a1 a2 = (adjustJoint_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

adjustJoint_impl :: GDPhysicsWorld -> String -> GDInstruction.GDInstruction -> IO (())
adjustJoint_impl this !type_ data_ = do
    javaCatchReturn $ do
        hoisted_N80133 <- (GDInstruction.n data_ 2)
        id <- jpure ((jd2i hoisted_N80133))
        (HashMap.containsKey ((jget (this).joints)) id) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        joint <- (fmap (\value_ -> javaCast value_ :: Joint.Joint) (HashMap.get ((jget (this).joints)) id))
        property <- jpure ((Prelude.drop (Prelude.length "Physics2::") type_))
        Control.Monad.void (Joint.setAwake ((jio (Joint.getBodyA joint))) True)
        Control.Monad.void (Joint.setAwake ((jio (Joint.getBodyB joint))) True)
        if (Data.List.isPrefixOf "Enable" property) then do
            hoisted_N81968 <- (GDInstruction.p data_ 3)
            enabled <- (GDPhysicsJoints.enabled (hoisted_N81968))
            if (javaInstanceOf joint "RevoluteJoint") then do
                if (property == "EnableRevoluteJointLimits") then do
                    Control.Monad.void (RevoluteJoint.enableLimit (((javaCast joint :: RevoluteJoint.RevoluteJoint))) enabled)
                else when (property == "EnableRevoluteJointMotor") $ do
                    Control.Monad.void (RevoluteJoint.enableMotor (((javaCast joint :: RevoluteJoint.RevoluteJoint))) enabled)
            else if (javaInstanceOf joint "PrismaticJoint") then do
                if (property == "EnablePrismaticJointLimits") then do
                    Control.Monad.void (PrismaticJoint.enableLimit (((javaCast joint :: PrismaticJoint.PrismaticJoint))) enabled)
                else when (property == "EnablePrismaticJointMotor") $ do
                    Control.Monad.void (PrismaticJoint.enableMotor (((javaCast joint :: PrismaticJoint.PrismaticJoint))) enabled)
            else when ((javaInstanceOf joint "WheelJoint") && (property == "EnableWheelJointMotor")) $ do
                Control.Monad.void (WheelJoint.enableMotor (((javaCast joint :: WheelJoint.WheelJoint))) enabled)
        else if ((property == "RevoluteJointLimits") && (javaInstanceOf joint "RevoluteJoint")) then do
            hoisted_N81716 <- (GDInstruction.n data_ 3)
            lower <- jpure ((jd2f ((hoisted_N81716) * pi / 180)))
            hoisted_N81796 <- (GDInstruction.n data_ 4)
            upper <- jpure ((jd2f ((hoisted_N81796) * pi / 180)))
            when (lower <= upper) $ do
                Control.Monad.void (RevoluteJoint.setLimits (((javaCast joint :: RevoluteJoint.RevoluteJoint))) lower upper)
        else if ((property == "PrismaticJointLimits") && (javaInstanceOf joint "PrismaticJoint")) then do
            hoisted_N81454 <- (GDInstruction.n data_ 3)
            lower <- jpure (((jd2f hoisted_N81454) / (jget (this).scale)))
            hoisted_N81531 <- (GDInstruction.n data_ 4)
            upper <- jpure (((jd2f hoisted_N81531) / (jget (this).scale)))
            when (lower <= upper) $ do
                Control.Monad.void (PrismaticJoint.setLimits (((javaCast joint :: PrismaticJoint.PrismaticJoint))) lower upper)
        else (IdentityHashMap.containsKey ((jget (this).drives)) joint) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            drive <- (fmap (\value_ -> javaCast value_ :: Drive.Drive) (IdentityHashMap.get ((jget (this).drives)) joint))
            if (property == "MotorJointOffset") then do
                hoisted_N81328 <- (GDInstruction.n data_ 3)
                hoisted_N81356 <- jpure ((jget (this).scale))
                hoisted_N81375 <- (GDInstruction.n data_ 4)
                Control.Monad.void (Vec2.setXY ((jget (drive).offset)) ((jd2f hoisted_N81328) / hoisted_N81356) ((jd2f hoisted_N81375) / (jget (this).scale)))
            else do
                hoisted_N80847 <- (GDPhysicsWorld.jointValue this property id)
                hoisted_N80828 <- (GDInstruction.speedValue data_ (hoisted_N80847) 3)
                value <- jpure ((jd2f hoisted_N80828))
                if ((property == "MotorJointMaxForce") && (value >= 0.0)) then do
                    jset (drive).force (value)
                else if ((property == "MotorJointMaxTorque") && (value >= 0.0)) then do
                    jset (drive).torque (value)
                else if (((property == "MotorJointCorrectionFactor") && (value >= 0.0)) && (value <= 1.0)) then do
                    jset (drive).correction (value)
                else when (property == "MotorJointAngularOffset") $ do
                    jset (drive).angle ((jd2f (value * pi / 180)))
        else do
            hoisted_N80644 <- (GDPhysicsWorld.jointValue this property id)
            hoisted_N80625 <- (GDInstruction.speedValue data_ (hoisted_N80644) 3)
            Control.Monad.void (GDPhysicsJointSettings.update joint property (hoisted_N80625) (jget (this).scale))
    pure ()


add :: (JavaObjectClass this_) => this_ -> Joint.Joint -> IO (Int)
add object_ a1 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDPhysicsWorld))) () a1

add_super :: (JavaObjectClass this_) => this_ -> Joint.Joint -> IO (Int)
add_super object_ a1 = (add_impl (javaCast object_ :: GDPhysicsWorld)) a1

add_impl :: GDPhysicsWorld -> Joint.Joint -> IO (Int)
add_impl this joint = do
        id <- jpure ((jpreIncrement (this).sequence (jint . (+ 1))))
        Control.Monad.void (HashMap.put ((jget (this).joints)) id joint)
        Control.Monad.void (Joint.setAwake ((jio (Joint.getBodyB joint))) True)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (id) :: Int32) :: Int))


mouse :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> IO (Int)
mouse object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "mouse" (\() -> (mouse_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3 a4 a5 a6

mouse_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> IO (Int)
mouse_super object_ a1 a2 a3 a4 a5 a6 = (mouse_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3 a4 a5 a6

mouse_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> IO (Int)
mouse_impl this layer !x !y !force !frequency !damping = do
        joint <- (MouseJointDef.new_)
        jset (joint).bodyA ((jget (this).fixed))
        hoisted_N82880 <- (GDPhysicsWorld.attach this layer (jget ((jget (layer).gdObject)).name))
        jset (joint).bodyB ((jget (hoisted_N82880).body))
        hoisted_N82957 <- (GDPhysicsWorld.point this (x) (y))
        Control.Monad.void (set ((jget (joint).target)) (hoisted_N82957))
        jset (joint).maxForce ((jd2f (jmax (0) (force))))
        jset (joint).frequencyHz ((if (frequency > 0.0) then (jd2f frequency) else 1))
        jset (joint).dampingRatio ((jd2f (jmax (0) (damping))))
        hoisted_N83209 <- (World.createJoint ((jget (this).world)) joint)
        (GDPhysicsWorld.add this (hoisted_N83209))


target :: (JavaObjectClass this_) => this_ -> Int -> Double -> Double -> IO (())
target object_ a1 a2 a3 = jmethod object_ "target" (\() -> (target_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3

target_super :: (JavaObjectClass this_) => this_ -> Int -> Double -> Double -> IO (())
target_super object_ a1 a2 a3 = (target_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3

target_impl :: GDPhysicsWorld -> Int -> Double -> Double -> IO (())
target_impl this !id !x !y = do
        when (javaInstanceOf (jio (HashMap.get ((jget (this).joints)) id)) "MouseJoint") $ do
            hoisted_N83454 <- (HashMap.get ((jget (this).joints)) id)
            hoisted_N83496 <- (GDPhysicsWorld.point this (x) (y))
            Control.Monad.void (MouseJoint.setTarget (((javaCast hoisted_N83454 :: MouseJoint.MouseJoint))) (hoisted_N83496))
        pure ()


remove :: (JavaObjectClass this_) => this_ -> Int -> IO (())
remove object_ a1 = jmethod object_ "remove" (\() -> (remove_impl (javaCast object_ :: GDPhysicsWorld))) () a1

remove_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
remove_super object_ a1 = (remove_impl (javaCast object_ :: GDPhysicsWorld)) a1

remove_impl :: GDPhysicsWorld -> Int -> IO (())
remove_impl this !id = do
        (HashMap.containsKey ((jget (this).joints)) id) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            joint <- (fmap (\value_ -> javaCast value_ :: Joint.Joint) (HashMap.remove ((jget (this).joints)) id))
            Control.Monad.void (IdentityHashMap.remove ((jget (this).drives)) joint)
            Control.Monad.void (World.destroyJoint ((jget (this).world)) joint)
        pure ()


pivot :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Bool -> Double -> Double -> Double -> Bool -> Double -> Double -> IO (Int)
pivot object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = jmethod object_ "pivot" (\() -> (pivot_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

pivot_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Bool -> Double -> Double -> Double -> Bool -> Double -> Double -> IO (Int)
pivot_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = (pivot_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

pivot_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Double -> Double -> Bool -> Double -> Double -> Double -> Bool -> Double -> Double -> IO (Int)
pivot_impl this layer !x !y !limit !reference !lower !upper !motor !speed !torque = do
        joint <- (RevoluteJointDef.new_)
        hoisted_N83903 <- jpure ((jget (this).fixed))
        hoisted_N83941 <- jpure ((jget ((jget (layer).gdObject)).name))
        hoisted_N83921 <- (GDPhysicsWorld.attach this layer (hoisted_N83941))
        hoisted_N83914 <- jpure ((jget (hoisted_N83921).body))
        hoisted_N83968 <- (GDPhysicsWorld.point this (x) (y))
        Control.Monad.void (RevoluteJointDef.initialize joint hoisted_N83903 (hoisted_N83914) (hoisted_N83968))
        jset (joint).referenceAngle ((jd2f (reference * pi / 180)))
        jset (joint).enableLimit (limit)
        jset (joint).lowerAngle ((jd2f (lower * pi / 180)))
        jset (joint).upperAngle ((jd2f (upper * pi / 180)))
        jset (joint).enableMotor (motor)
        jset (joint).motorSpeed ((jd2f (speed * pi / 180)))
        jset (joint).maxMotorTorque ((jd2f torque))
        hoisted_N84373 <- (World.createJoint ((jget (this).world)) joint)
        (GDPhysicsWorld.add this (hoisted_N84373))


reactionForce :: (JavaObjectClass this_) => this_ -> Int -> IO (Double)
reactionForce object_ a1 = jmethod object_ "reactionForce" (\() -> (reactionForce_impl (javaCast object_ :: GDPhysicsWorld))) () a1

reactionForce_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Double)
reactionForce_super object_ a1 = (reactionForce_impl (javaCast object_ :: GDPhysicsWorld)) a1

reactionForce_impl :: GDPhysicsWorld -> Int -> IO (Double)
reactionForce_impl this !id = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).joints)) id) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (0.0 :: Double)
        force <- (Vec2.new_)
        Control.Monad.void (Joint.getReactionForce ((jio (HashMap.get ((jget (this).joints)) id))) 60 force)
        (fmap Prelude.fromIntegral (Vec2.length force))


body :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Body.Body)
body object_ a1 = jmethod object_ "body" (\() -> (body_impl (javaCast object_ :: GDPhysicsWorld))) () a1

body_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Body.Body)
body_super object_ a1 = (body_impl (javaCast object_ :: GDPhysicsWorld)) a1

body_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (Body.Body)
body_impl this layer = do
        hoisted_N84861 <- (GDPhysicsWorld.attach this layer (jget ((jget (layer).gdObject)).name))
        jpure ((jget (hoisted_N84861).body))


stationary :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
stationary object_ a1 = jmethod object_ "stationary" (\() -> (stationary_impl (javaCast object_ :: GDPhysicsWorld))) () a1

stationary_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
stationary_super object_ a1 = (stationary_impl (javaCast object_ :: GDPhysicsWorld)) a1

stationary_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (Bool)
stationary_impl this layer = do
        hoisted_N84973 <- (Body.getType ((jio (GDPhysicsWorld.body this layer))))
        jpure ((hoisted_N84973 == BodyType.sTATIC))


stationaryMode :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
stationaryMode object_ a1 = jmethod object_ "stationaryMode" (\() -> (stationaryMode_impl (javaCast object_ :: GDPhysicsWorld))) () a1

stationaryMode_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
stationaryMode_super object_ a1 = (stationaryMode_impl (javaCast object_ :: GDPhysicsWorld)) a1

stationaryMode_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (())
stationaryMode_impl this layer = do
        Control.Monad.void (Body.setType ((jio (GDPhysicsWorld.body this layer))) (BodyType.sTATIC))
        pure ()


fixedRotation :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
fixedRotation object_ a1 a2 = jmethod object_ "fixedRotation" (\() -> (fixedRotation_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

fixedRotation_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
fixedRotation_super object_ a1 a2 = (fixedRotation_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

fixedRotation_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Bool -> IO (())
fixedRotation_impl this layer !fixed = do
        body <- (GDPhysicsWorld.body this layer)
        (Body.isFixedRotation body) >>= \javaGuardValue_ -> when (javaGuardValue_ /= fixed) $ do
            when fixed $ do
                Control.Monad.void (Body.setAngularVelocity body 0)
            Control.Monad.void (Body.setFixedRotation body fixed)
            Control.Monad.void (Body.setAwake body True)
        pure ()


resizeCircle :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> IO (())
resizeCircle object_ a1 a2 = jmethod object_ "resizeCircle" (\() -> (resizeCircle_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

resizeCircle_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> IO (())
resizeCircle_super object_ a1 a2 = (resizeCircle_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

resizeCircle_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Int -> IO (())
resizeCircle_impl this layer !diameter = do
    javaCatchReturn $ do
        entry <- (fmap (\value_ -> javaCast value_ :: Entry.Entry) (IdentityHashMap.get ((jget (this).bodies)) layer))
        when ((entry == javaNull) || (Prelude.not (jget ((jget (entry).config)).circle))) $ do
            javaReturn (())
        circle <- (CircleShape.new_)
        hoisted_N85632 <- (GDPhysicsWorld.point this (jget ((jget (entry).config)).offsetX) (jget ((jget (entry).config)).offsetY))
        Control.Monad.void (set ((jget (circle).m_p)) (hoisted_N85632))
        jset (circle).m_radius ((jd2f (((jmax (0.1) ((Prelude.fromIntegral diameter) * 0.5)) / (jf2d (jget (this).scale))))))
        jset ((jget ((jget (entry).config)).fixture)).shape (circle)
        hoisted_N85877 <- (Body.getFixtureList ((jget (entry).body)))
        Control.Monad.void (Body.destroyFixture ((jget (entry).body)) (hoisted_N85877))
        Control.Monad.void (Body.createFixture ((jget (entry).body)) (jget ((jget (entry).config)).fixture))
        hoisted_N85999 <- jpure ((jget (layer).gdObject))
        hoisted_N85987 <- (GDPhysicsWorld.center this (hoisted_N85999))
        hoisted_N86017 <- (Body.getAngle ((jget (entry).body)))
        Control.Monad.void (Body.setTransform ((jget (entry).body)) (hoisted_N85987) (hoisted_N86017))
    pure ()


velocity_j2 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
velocity_j2 object_ a1 a2 = jmethod object_ "velocity" (\() -> (velocity_j2_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

velocity_j2_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
velocity_j2_super object_ a1 a2 = (velocity_j2_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

velocity_j2_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
velocity_j2_impl this layer !velocityX = do
        v <- (Body.getLinearVelocity ((jio (GDPhysicsWorld.body this layer))))
        jpure ((((if velocityX then (jget (v).x) else (jget (v).y))) * (jget (this).scale)))


velocity_j3 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
velocity_j3 object_ a1 a2 a3 = jmethod object_ "velocity_3" (\() -> (velocity_j3_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3

velocity_j3_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
velocity_j3_super object_ a1 a2 a3 = (velocity_j3_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3

velocity_j3_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
velocity_j3_impl this layer !x !y = do
        body <- (GDPhysicsWorld.body this layer)
        hoisted_N86383 <- (GDPhysicsWorld.point this (x) (y))
        Control.Monad.void (Body.setLinearVelocity body (hoisted_N86383))
        Control.Monad.void (Body.setAwake body True)
        pure ()

-- The Java overloads of velocity by their parameter count
class JArity_GDPhysicsWorld_velocity f_ where
    velocity :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Bool), r_ ~ (Double)) => JArity_GDPhysicsWorld_velocity (this_ -> a1 -> a2 -> IO r_) where
    velocity = velocity_j2
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Double), a3 ~ (Double), r_ ~ (())) => JArity_GDPhysicsWorld_velocity (this_ -> a1 -> a2 -> a3 -> IO r_) where
    velocity = velocity_j3


damping_j1 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
damping_j1 object_ a1 = jmethod object_ "damping" (\() -> (damping_j1_impl (javaCast object_ :: GDPhysicsWorld))) () a1

damping_j1_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
damping_j1_super object_ a1 = (damping_j1_impl (javaCast object_ :: GDPhysicsWorld)) a1

damping_j1_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (Double)
damping_j1_impl this layer = do
        (Body.getLinearDamping ((jio (GDPhysicsWorld.body this layer))))


damping_j2 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
damping_j2 object_ a1 a2 = jmethod object_ "damping_2" (\() -> (damping_j2_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

damping_j2_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
damping_j2_super object_ a1 a2 = (damping_j2_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

damping_j2_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Double -> IO (())
damping_j2_impl this layer !value = do
        hoisted_N86628 <- (GDPhysicsWorld.body this layer)
        Control.Monad.void (Body.setLinearDamping hoisted_N86628 (jd2f (jmax (0) (value))))
        pure ()

-- The Java overloads of damping by their parameter count
class JArity_GDPhysicsWorld_damping f_ where
    damping :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), r_ ~ (Double)) => JArity_GDPhysicsWorld_damping (this_ -> a1 -> IO r_) where
    damping = damping_j1
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Double), r_ ~ (())) => JArity_GDPhysicsWorld_damping (this_ -> a1 -> a2 -> IO r_) where
    damping = damping_j2


torque :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
torque object_ a1 a2 = jmethod object_ "torque" (\() -> (torque_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

torque_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
torque_super object_ a1 a2 = (torque_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

torque_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Double -> IO (())
torque_impl this layer !value = do
        Control.Monad.void (Body.applyTorque ((jio (GDPhysicsWorld.body this layer))) (jd2f value))
        pure ()


dragging :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
dragging object_ a1 = jmethod object_ "dragging" (\() -> (dragging_impl (javaCast object_ :: GDPhysicsWorld))) () a1

dragging_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
dragging_super object_ a1 = (dragging_impl (javaCast object_ :: GDPhysicsWorld)) a1

dragging_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (Bool)
dragging_impl this layer = do
        hoisted_N86884 <- (IdentityHashMap.containsKey ((jget (this).bodies)) layer)
        jpure ((hoisted_N86884 && ((jget ((jio (IdentityHashMap.get ((jget (this).bodies)) layer))).dragId) > 0)))


release :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
release object_ a1 = jmethod object_ "release" (\() -> (release_impl (javaCast object_ :: GDPhysicsWorld))) () a1

release_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
release_super object_ a1 = (release_impl (javaCast object_ :: GDPhysicsWorld)) a1

release_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (())
release_impl this layer = do
        (GDPhysicsWorld.dragging this layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            entry <- (fmap (\value_ -> javaCast value_ :: Entry.Entry) (IdentityHashMap.get ((jget (this).bodies)) layer))
            Control.Monad.void (GDPhysicsWorld.remove this (jget (entry).dragId))
            jset (entry).dragId (0)
        pure ()


dragButton :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
dragButton object_ a1 a2 = jmethod object_ "dragButton" (\() -> (dragButton_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

dragButton_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
dragButton_super object_ a1 a2 = (dragButton_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

dragButton_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> String -> IO (())
dragButton_impl this layer !name = do
        (IdentityHashMap.containsKey ((jget (this).bodies)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N87278 <- (IdentityHashMap.get ((jget (this).bodies)) layer)
            jset ((jget (hoisted_N87278).config)).button (jforceString (name))
        pure ()


dragSetting :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
dragSetting object_ a1 a2 a3 = jmethod object_ "dragSetting" (\() -> (dragSetting_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3

dragSetting_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
dragSetting_super object_ a1 a2 a3 = (dragSetting_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3

dragSetting_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
dragSetting_impl this layer !property !value = do
    javaCatchReturn $ do
        (IdentityHashMap.containsKey ((jget (this).bodies)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        hoisted_N87466 <- (IdentityHashMap.get ((jget (this).bodies)) layer)
        config <- jpure ((jget (hoisted_N87466).config))
        when ("SetMaxForce" == property) $ do
            jset (config).force (value)
        when ("SetFrequency" == property) $ do
            jset (config).frequency (value)
        when ("SetDamping" == property) $ do
            jset (config).damping (value)
    pure ()


mass :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
mass object_ a1 = jmethod object_ "mass" (\() -> (mass_impl (javaCast object_ :: GDPhysicsWorld))) () a1

mass_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
mass_super object_ a1 = (mass_impl (javaCast object_ :: GDPhysicsWorld)) a1

mass_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (Double)
mass_impl this layer = do
    javaCatchReturn $ do
        when ((Prelude.not (jio (IdentityHashMap.containsKey ((jget (this).bodies)) layer))) && (Prelude.not (jio (HashMap.containsKey ((jget (this).templates)) (jget ((jget (layer).gdObject)).name))))) $ do
            javaReturn (0.0 :: Double)
        body <- (GDPhysicsWorld.body this layer)
        Control.Monad.void (Body.setAwake body True)
        (Body.getMass body)


massCenter :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
massCenter object_ a1 a2 = jmethod object_ "massCenter" (\() -> (massCenter_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

massCenter_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
massCenter_super object_ a1 a2 = (massCenter_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

massCenter_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
massCenter_impl this layer !horizontal = do
    javaCatchReturn $ do
        when ((Prelude.not (jio (IdentityHashMap.containsKey ((jget (this).bodies)) layer))) && (Prelude.not (jio (HashMap.containsKey ((jget (this).templates)) (jget ((jget (layer).gdObject)).name))))) $ do
            javaReturn ((Prelude.fromIntegral (if horizontal then (jio (GDObject.centerX ((jget (layer).gdObject)))) else (jio (GDObject.centerY ((jget (layer).gdObject)))))) :: Double)
        center <- (Body.getWorldCenter ((jio (GDPhysicsWorld.body this layer))))
        jpure ((((if horizontal then (jget (center).x) else (jget (center).y))) * (jget (this).scale)))


impulseToward :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> IO (())
impulseToward object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "impulseToward" (\() -> (impulseToward_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3 a4 a5 a6

impulseToward_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> IO (())
impulseToward_super object_ a1 a2 a3 a4 a5 a6 = (impulseToward_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3 a4 a5 a6

impulseToward_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> IO (())
impulseToward_impl this layer !magnitude !x !y !px !py = do
        position <- (Body.getPosition ((jio (GDPhysicsWorld.body this layer))))
        angle <- jpure ((atan2 (((y / (jf2d (jget (this).scale))) - (jget (position).y))) (((x / (jf2d (jget (this).scale))) - (jget (position).x)))))
        Control.Monad.void (GDPhysicsWorld.impulseAt this layer (magnitude * (Prelude.cos angle)) (magnitude * (Prelude.sin angle)) (px) (py))
        pure ()


impulseAt :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (())
impulseAt object_ a1 a2 a3 a4 a5 = jmethod object_ "impulseAt" (\() -> (impulseAt_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3 a4 a5

impulseAt_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (())
impulseAt_super object_ a1 a2 a3 a4 a5 = (impulseAt_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3 a4 a5

impulseAt_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (())
impulseAt_impl this layer !x !y !px !py = do
        hoisted_N88926 <- (GDPhysicsWorld.body this layer)
        hoisted_N88950 <- (Vec2.of_ (jd2f x) (jd2f y))
        hoisted_N89001 <- (GDPhysicsWorld.point this (px) (py))
        Control.Monad.void (Body.applyLinearImpulse hoisted_N88926 (hoisted_N88950) (hoisted_N89001))
        pure ()


forceAt :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (())
forceAt object_ a1 a2 a3 a4 a5 = jmethod object_ "forceAt" (\() -> (forceAt_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3 a4 a5

forceAt_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (())
forceAt_super object_ a1 a2 a3 a4 a5 = (forceAt_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3 a4 a5

forceAt_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (())
forceAt_impl this layer !x !y !px !py = do
        hoisted_N89179 <- (GDPhysicsWorld.body this layer)
        hoisted_N89203 <- (Vec2.of_ (jd2f x) (jd2f y))
        hoisted_N89254 <- (GDPhysicsWorld.point this (px) (py))
        Control.Monad.void (Body.applyForce hoisted_N89179 (hoisted_N89203) (hoisted_N89254))
        pure ()


dynamic :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
dynamic object_ a1 = jmethod object_ "dynamic" (\() -> (dynamic_impl (javaCast object_ :: GDPhysicsWorld))) () a1

dynamic_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
dynamic_super object_ a1 = (dynamic_impl (javaCast object_ :: GDPhysicsWorld)) a1

dynamic_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> IO (())
dynamic_impl this layer = do
        hoisted_N89439 <- (GDPhysicsWorld.attach this layer (jget ((jget (layer).gdObject)).name))
        Control.Monad.void (Body.setType ((jget (hoisted_N89439).body)) (BodyType.dYNAMIC))
        pure ()


force :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> IO (())
force object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "force" (\() -> (force_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3 a4 a5 a6

force_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> IO (())
force_super object_ a1 a2 a3 a4 a5 a6 = (force_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3 a4 a5 a6

force_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> IO (())
force_impl this layer !strength !x !y !px !py = do
        hoisted_N89577 <- (GDPhysicsWorld.attach this layer (jget ((jget (layer).gdObject)).name))
        body <- jpure ((jget (hoisted_N89577).body))
        hoisted_N89665 <- (GDPhysicsWorld.point this (x) (y))
        hoisted_N89707 <- (Body.getPosition body)
        direction <- (Vec2.sub hoisted_N89665 (hoisted_N89707))
        (Vec2.normalize direction) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            hoisted_N89794 <- (Vec2.mulLocal direction (jd2f strength))
            hoisted_N89829 <- (GDPhysicsWorld.point this (px) (py))
            Control.Monad.void (Body.applyForce body (hoisted_N89794) (hoisted_N89829))
        pure ()


-- Java overloads of touching: calls the overload for the types of the arguments
touching :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GDGameLayer.GDGameLayer -> o2 -> Bool -> IO (Bool)
touching this a1 a2 a3
    | joverloadExact a2 (javaNull :: ArrayList.ArrayList) = touching_overload1 this a1 (javaCast a2 :: ArrayList.ArrayList) a3
    | joverloadExact a2 (javaNull :: GDGameLayer.GDGameLayer) = touching_overload2 this a1 (javaCast a2 :: GDGameLayer.GDGameLayer) a3
    | joverloadMatches a2 (javaNull :: ArrayList.ArrayList) = touching_overload1 this a1 (javaCast a2 :: ArrayList.ArrayList) a3
    | joverloadMatches a2 (javaNull :: GDGameLayer.GDGameLayer) = touching_overload2 this a1 (javaCast a2 :: GDGameLayer.GDGameLayer) a3
    | otherwise = touching_overload2 this a1 (javaCast a2 :: GDGameLayer.GDGameLayer) a3

touching_overload1 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> ArrayList.ArrayList -> Bool -> IO (Bool)
touching_overload1 object_ a1 a2 a3 = jmethod object_ "touching_overload1" (\() -> (touching_overload1_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3

touching_overload1_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> ArrayList.ArrayList -> Bool -> IO (Bool)
touching_overload1_super object_ a1 a2 a3 = (touching_overload1_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3

touching_overload1_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> ArrayList.ArrayList -> Bool -> IO (Bool)
touching_overload1_impl this layer others !started = do
    javaCatchReturn $ do
        jpure (others) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \other -> javaIteration (pure ()) $ do
            (GDPhysicsWorld.touching this layer (jget other) started) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        jpure (False)


touching_overload2 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Bool -> IO (Bool)
touching_overload2 object_ a1 a2 a3 = jmethod object_ "touching_overload2" (\() -> (touching_overload2_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2 a3

touching_overload2_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Bool -> IO (Bool)
touching_overload2_super object_ a1 a2 a3 = (touching_overload2_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2 a3

touching_overload2_impl :: GDPhysicsWorld -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Bool -> IO (Bool)
touching_overload2_impl this layer other !started = do
    javaCatchReturn $ do
        (IdentityHashMap.containsKey ((jget (this).bodies)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        entry <- (fmap (\value_ -> javaCast value_ :: Entry.Entry) (IdentityHashMap.get ((jget (this).bodies)) layer))
        readIORef (entry).trackingContacts >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (entry).trackingContacts (True)
            Control.Monad.void (GDPhysicsContacts.sample ((jget (entry).contacts)) (jget (entry).body))
        hoisted_N90468 <- (IdentityHashMap.containsKey ((jget (this).bodies)) other)
        jpure ((hoisted_N90468 && (jio (GDPhysicsContacts.touching ((jget (entry).contacts)) (jget ((jio (IdentityHashMap.get ((jget (this).bodies)) other))).body) started))))


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int64 -> IO (())
step object_ a1 a2 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDPhysicsWorld))) () a1 a2

step_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int64 -> IO (())
step_super object_ a1 a2 = (step_impl (javaCast object_ :: GDPhysicsWorld)) a1 a2

step_impl :: GDPhysicsWorld -> GDInstructionState.GDInstructionState -> Int64 -> IO (())
step_impl this state !elapsed = do
    javaCatchReturn $ do
        Control.Monad.void (ArrayList.clear ((jget (this).contactQueries)))
        it <- (IdentityHashMap.iterator ((jio (IdentityHashMap.keySet ((jget (this).bodies))))))
        fix $ \loop -> pure () >>= \() -> (Iterator.hasNext it) >>= \javaGuardValue_ -> when javaGuardValue_ $ javaIteration (loop) $ do
            layer <- newIORef =<< (fmap (\value_ -> javaCast value_ :: GDGameLayer.GDGameLayer) (Iterator.next it))
            entry <- newIORef =<< (fmap (\value_ -> javaCast value_ :: Entry.Entry) (IdentityHashMap.get ((jget (this).bodies)) (jget layer)))
            when (((jget ((jget entry)).seen) == (jget (this).frame)) && (Prelude.not (jio (GDGameLayer.isDestroyed ((jget layer)))))) $ do
                anyType <- jpure ((jget ((jget layer)).gdObject))
                hoisted_N91029 <- jpure ((jget ((jget entry)).x))
                hoisted_N91045 <- (GDObject.x anyType)
                moved <- jpure (((((hoisted_N91029 /= hoisted_N91045) || ((jget ((jget entry)).y) /= (jio (GDObject.y anyType))))) && ((jio (GDEventForces.speed ((jget (state).eventForces)) (jget layer))) > 0.0)))
                when (moved || ((jget ((jget entry)).angle) /= (jio (GDObject.angle_j0 anyType)))) $ do
                    position <- jpure ((if moved then (jio (GDPhysicsWorld.center this anyType)) else (jio (Body.getPosition ((jget ((jget entry)).body))))))
                    hoisted_N91364 <- (GDObject.angle_j0 anyType)
                    Control.Monad.void (Body.setTransform ((jget ((jget entry)).body)) position (jd2f ((hoisted_N91364) * pi / 180)))
                    Control.Monad.void (Body.setAwake ((jget ((jget entry)).body)) True)
            when (((jget ((jget entry)).seen) /= (jget (this).frame)) || (jio (GDGameLayer.isDestroyed ((jget layer))))) $ do
                joints <- (HashMap.iterator ((jio (HashMap.values ((jget (this).joints))))))
                fix $ \loop -> pure () >>= \() -> (Iterator.hasNext joints) >>= \javaGuardValue_ -> when javaGuardValue_ $ javaIteration (loop) $ do
                    joint <- newIORef =<< (fmap (\value_ -> javaCast value_ :: Joint.Joint) (Iterator.next joints))
                    when (((jio (Joint.getBodyB ((jget joint)))) == (jget ((jget entry)).body)) || ((jio (Joint.getBodyA ((jget joint)))) == (jget ((jget entry)).body))) $ do
                        Control.Monad.void (IdentityHashMap.remove ((jget (this).drives)) (jget joint))
                        Control.Monad.void (Iterator.remove joints)
                Control.Monad.void (World.destroyBody ((jget (this).world)) (jget ((jget entry)).body))
                Control.Monad.void (Iterator.remove it)
                throwIO JavaContinue
            config <- jpure ((jget ((jget entry)).config))
            when ((Prelude.length (jget (config).activationName)) > 0) $ do
                active <- (GDInstructionState.enabled state (jget layer) (jget (config).activationName))
                (Body.isActive ((jget ((jget entry)).body))) >>= \javaGuardValue_ -> when (javaGuardValue_ /= active) $ do
                    when active $ do
                        hoisted_N92122 <- jpure ((jget ((jget layer)).gdObject))
                        hoisted_N92110 <- (GDPhysicsWorld.center this (hoisted_N92122))
                        hoisted_N92160 <- (GDObject.angle_j0 ((jget ((jget layer)).gdObject)))
                        Control.Monad.void (Body.setTransform ((jget ((jget entry)).body)) (hoisted_N92110) (jd2f ((hoisted_N92160) * pi / 180)))
                        Control.Monad.void (Body.setAwake ((jget ((jget entry)).body)) True)
                    Control.Monad.void (Body.setActive ((jget ((jget entry)).body)) active)
                when (Prelude.not active) $ do
                    readIORef ((jget entry)).dragId >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
                        Control.Monad.void (GDPhysicsWorld.remove this (jget ((jget entry)).dragId))
                        jset ((jget entry)).dragId (0)
                    Control.Monad.void (GDPhysicsContacts.begin ((jget ((jget entry)).contacts)) (jget ((jget entry)).body))
                    throwIO JavaContinue
            readIORef ((jget entry)).trackingContacts >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (ArrayList.add ((jget (this).contactQueries)) (jget entry))
            readIORef (config).draggable >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                throwIO JavaContinue
            when ((((jget ((jget entry)).dragId) == 0) && (jget (state).touchStarted)) && (jio (GDInstructionState.pointerDown_j1 state (jget (config).button)))) $ do
                assignedValue <- (GDInstructionState.physicsPress state (jget layer))
                jset ((jget entry)).dragPointer (assignedValue)
                readIORef ((jget entry)).dragPointer >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDInstructionState.nO_PHYSICS_POINTER) $ do
                    hoisted_N92814 <- jpure ((jget ((jget entry)).dragPointer))
                    hoisted_N92787 <- (GDInstructionState.physicsPointer state (jget layer) (hoisted_N92814) True True)
                    hoisted_N92848 <- (GDInstructionState.physicsPointer state (jget layer) (jget ((jget entry)).dragPointer) True False)
                    assignedValue <- (GDPhysicsWorld.mouse this (jget layer) (hoisted_N92787) (hoisted_N92848) (jget (config).force) (jget (config).frequency) (jget (config).damping))
                    jset ((jget entry)).dragId (assignedValue)
            readIORef ((jget entry)).dragId >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
                (GDInstructionState.pointerDown_j1 state (jget (config).button)) >>= \javaGuardValue_ -> if (javaGuardValue_ && (jio (GDInstructionState.physicsHeld state (jget ((jget entry)).dragPointer)))) then do
                    hoisted_N93193 <- jpure ((jget ((jget entry)).dragId))
                    hoisted_N93241 <- jpure ((jget ((jget entry)).dragPointer))
                    hoisted_N93214 <- (GDInstructionState.physicsPointer state (jget layer) (hoisted_N93241) False True)
                    hoisted_N93275 <- (GDInstructionState.physicsPointer state (jget layer) (jget ((jget entry)).dragPointer) False False)
                    Control.Monad.void (GDPhysicsWorld.target this (hoisted_N93193) (hoisted_N93214) (hoisted_N93275))
                else do
                    Control.Monad.void (GDPhysicsWorld.remove this (jget ((jget entry)).dragId))
                    jset ((jget entry)).dragId (0)
        when (elapsed <= 0) $ do
            javaReturn (())
        readIORef (this).rate >>= \javaGuardValue_ -> when (javaGuardValue_ == 0.0) $ do
            Control.Monad.void (World.clearForces ((jget (this).world)))
            javaReturn (())
        seconds <- jpure ((jd2f ((((Prelude.fromIntegral (jmin (100) (elapsed))) * (jget (this).rate)) / 1000.0))))
        jpure ((jget (this).contactQueries)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Entry.Entry) >>= \entry -> javaIteration (pure ()) $ do
            Control.Monad.void (GDPhysicsContacts.begin ((jget ((jget entry)).contacts)) (jget ((jget entry)).body))
        steps <- jpure ((jmin (60) (jmax (1) (jd2i (Prelude.fromIntegral (Prelude.ceiling (seconds * 60.0) :: Integer) :: Double)))))
        forM_ [0 .. steps - 1] $ \frameIndex -> javaIteration (pure ()) $ do
            (IdentityHashMap.isEmpty ((jget (this).drives))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                (IdentityHashMap.keySet ((jget (this).drives))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Joint.Joint) >>= \joint -> javaIteration (pure ()) $ do
                    Control.Monad.void (Drive.step ((jio (IdentityHashMap.get ((jget (this).drives)) (jget joint)))) (jget joint) (seconds / (Prelude.fromIntegral steps)))
            when (seconds > 0.0) $ do
                jset (this).inverseStep (((Prelude.fromIntegral steps) / seconds))
            Control.Monad.void (GDPhysicsPool.step ((jget (this).pool)) (jget (this).world) (seconds / (Prelude.fromIntegral steps)) 8 4)
            jpure ((jget (this).contactQueries)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Entry.Entry) >>= \entry -> javaIteration (pure ()) $ do
                Control.Monad.void (GDPhysicsContacts.sample ((jget ((jget entry)).contacts)) (jget ((jget entry)).body))
        Control.Monad.void (World.clearForces ((jget (this).world)))
        (IdentityHashMap.keySet ((jget (this).bodies))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            entry <- newIORef =<< (fmap (\value_ -> javaCast value_ :: Entry.Entry) (IdentityHashMap.get ((jget (this).bodies)) (jget layer)))
            when ((Prelude.not (jio (Body.isActive ((jget ((jget entry)).body))))) || ((jio (Body.getType ((jget ((jget entry)).body)))) == BodyType.sTATIC)) $ do
                throwIO JavaContinue
            anyType <- jpure ((jget ((jget layer)).gdObject))
            position <- (Body.getPosition ((jget ((jget entry)).body)))
            jset ((jget entry)).x ((Prelude.round (((jget (position).x) * (jget (this).scale)) - ((Prelude.fromIntegral (jget (anyType).width)) * 0.5))))
            jset ((jget entry)).y ((Prelude.round (((jget (position).y) * (jget (this).scale)) - ((Prelude.fromIntegral (jget (anyType).height)) * 0.5))))
            hoisted_N94821 <- (Body.getAngle ((jget ((jget entry)).body)))
            jset ((jget entry)).angle ((Prelude.fromInteger (jnumericInteger (jroundd ((let { remainderLeft_ = ((hoisted_N94821) * 180 / pi); remainderRight_ = 360.0 } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_))))))
            hoisted_N94883 <- jpure ((jget ((jget entry)).x))
            hoisted_N94904 <- jpure ((jget ((jget entry)).y))
            hoisted_N94923 <- (GDGameLayer.getZP ((jget layer)))
            Control.Monad.void (GDGameLayer.setPosition ((jget layer)) (hoisted_N94883) (hoisted_N94904) (hoisted_N94923))
            readIORef ((jget entry)).angle >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jio (GDObject.angle_j0 anyType))) $ do
                Control.Monad.void (GDObject.setAngle_j2 anyType (jget ((jget entry)).angle) (jget layer))
            Control.Monad.void (GDGameLayer.updateGDObject ((jget layer)) (elapsed))
            assignedValue <- (GDObject.angle_j0 anyType)
            jset ((jget entry)).angle (assignedValue)
        (HashMap.keySet ((jget (this).cameraTargets))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: String) >>= \camera -> javaIteration (pure ()) $ do
            target <- (fmap (\value_ -> javaCast value_ :: GDGameLayer.GDGameLayer) (HashMap.get ((jget (this).cameraTargets)) (jget camera)))
            (IdentityHashMap.containsKey ((jget (this).bodies)) target) >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not (jio (GDGameLayer.isDestroyed target)))) $ do
                focus <- jpure ((jget (target).gdObject))
                util <- (GDUtil.getInstance)
                hoisted_N95438 <- (GDObject.x focus)
                hoisted_N95458 <- jpure ((jget (focus).width))
                hoisted_N95484 <- (GDUtil.sceneWindowWidth util)
                hoisted_N95514 <- (GDObject.y focus)
                hoisted_N95534 <- jpure ((jget (focus).height))
                hoisted_N95560 <- (GDUtil.sceneWindowHeight util)
                Control.Monad.void (GDInstructionState.centerWorldView state (jget camera) (jint ((jint (hoisted_N95438 + (jidiv hoisted_N95458 2))) - (jidiv hoisted_N95484 2))) (jint ((jint (hoisted_N95514 + (jidiv hoisted_N95534 2))) - (jidiv hoisted_N95560 2))))
        Control.Monad.void (HashMap.clear ((jget (this).cameraTargets)))
    pure ()

-- Java nested class Config: move it to its own module Config
-- Java nested class Entry: move it to its own module Entry
-- Java nested class Drive: move it to its own module Drive

