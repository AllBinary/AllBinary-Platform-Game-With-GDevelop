{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPhysicsWorldEntry where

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
import qualified GDPhysicsWorldConfig -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDPhysicsContacts -- same package or java.lang
import qualified Layer -- same package or java.lang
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

data GDPhysicsWorldEntry = GDPhysicsWorldEntry
    { header_ :: JavaHeader
    , body :: IORef (Body.Body)
    , config :: IORef (GDPhysicsWorldConfig.GDPhysicsWorldConfig)
    , x :: IORef (Int)
    , y :: IORef (Int)
    , angle :: IORef (Int16)
    , seen :: IORef (Int)
    , dragId :: IORef (Int)
    , dragPointer :: IORef (Int)
    , trackingContacts :: IORef (Bool)
    , contacts :: IORef (GDPhysicsContacts.GDPhysicsContacts)
    }

instance JavaNull GDPhysicsWorldEntry where
    javaNull = javaNullRecord "GDPhysicsWorldEntry"

instance JavaEquals GDPhysicsWorldEntry where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPhysicsWorldEntry where
    (==) = jrecordEquals

instance JavaObjectClass GDPhysicsWorldEntry where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPhysicsWorldEntry"

instance (a ~ (Body.Body)) => JavaFieldOf.JFieldOf "body" GDPhysicsWorldEntry a where
    jfieldOf object = object.body

instance (a ~ (GDPhysicsWorldConfig.GDPhysicsWorldConfig)) => JavaFieldOf.JFieldOf "config" GDPhysicsWorldEntry a where
    jfieldOf object = object.config

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x" GDPhysicsWorldEntry a where
    jfieldOf object = object.x

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y" GDPhysicsWorldEntry a where
    jfieldOf object = object.y

instance (a ~ (Int16)) => JavaFieldOf.JFieldOf "angle" GDPhysicsWorldEntry a where
    jfieldOf object = object.angle

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "seen" GDPhysicsWorldEntry a where
    jfieldOf object = object.seen

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dragId" GDPhysicsWorldEntry a where
    jfieldOf object = object.dragId

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dragPointer" GDPhysicsWorldEntry a where
    jfieldOf object = object.dragPointer

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "trackingContacts" GDPhysicsWorldEntry a where
    jfieldOf object = object.trackingContacts

instance (a ~ (GDPhysicsContacts.GDPhysicsContacts)) => JavaFieldOf.JFieldOf "contacts" GDPhysicsWorldEntry a where
    jfieldOf object = object.contacts

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPhysicsWorldEntry
newRecord_ = do
    header_ <- newJavaHeader
    body <- newIORef javaNull
    config <- newIORef javaNull
    x <- newIORef 0
    y <- newIORef 0
    angle <- newIORef 0
    seen <- newIORef 0
    dragId <- newIORef 0
    dragPointer <- newIORef 0
    trackingContacts <- newIORef False
    contacts <- newIORef javaNull
    let this = GDPhysicsWorldEntry header_ body config x y angle seen dragId dragPointer trackingContacts contacts
    jregisterLevel header_ this
    pure this

initFields_ :: GDPhysicsWorldEntry -> IO ()
initFields_ this = do
    jset this.dragPointer (GDInstructionState.nO_PHYSICS_POINTER)
    jset this.contacts =<< (GDPhysicsContacts.new_)
    pure ()

new_3 :: Body.Body -> GDPhysicsWorldConfig.GDPhysicsWorldConfig -> GDObject.GDObject -> IO GDPhysicsWorldEntry
new_3 body config anyType = do
    this <- newRecord_
    init_3 this body config anyType
    pure this

init_3 :: GDPhysicsWorldEntry -> Body.Body -> GDPhysicsWorldConfig.GDPhysicsWorldConfig -> GDObject.GDObject -> IO ()
init_3 this body config anyType = do
        initFields_ this
        jset (this).body (body)
        jset (this).config (config)
        assignedValue <- (GDObject.x anyType)
        jset (this).x (assignedValue)
        assignedValue <- (GDObject.y anyType)
        jset (this).y (assignedValue)
        assignedValue <- (GDObject.angle_j0 anyType)
        jset (this).angle (assignedValue)
        pure ()


