{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPhysicsWorldConfig where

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

data GDPhysicsWorldConfig = GDPhysicsWorldConfig
    { header_ :: JavaHeader
    , activationName :: IORef (String)
    , body :: IORef (BodyDef.BodyDef)
    , fixture :: IORef (FixtureDef.FixtureDef)
    , anchors :: IORef (HashMap.HashMap)
    , circle :: IORef (Bool)
    , width :: IORef (Double)
    , height :: IORef (Double)
    , offsetX :: IORef (Double)
    , offsetY :: IORef (Double)
    , draggable :: IORef (Bool)
    , button :: IORef (String)
    , force :: IORef (Double)
    , frequency :: IORef (Double)
    , damping :: IORef (Double)
    }

instance JavaNull GDPhysicsWorldConfig where
    javaNull = javaNullRecord "GDPhysicsWorldConfig"

instance JavaEquals GDPhysicsWorldConfig where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPhysicsWorldConfig where
    (==) = jrecordEquals

instance JavaObjectClass GDPhysicsWorldConfig where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPhysicsWorldConfig"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "activationName" GDPhysicsWorldConfig a where
    jfieldOf object = object.activationName

instance (a ~ (BodyDef.BodyDef)) => JavaFieldOf.JFieldOf "body" GDPhysicsWorldConfig a where
    jfieldOf object = object.body

instance (a ~ (FixtureDef.FixtureDef)) => JavaFieldOf.JFieldOf "fixture" GDPhysicsWorldConfig a where
    jfieldOf object = object.fixture

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "anchors" GDPhysicsWorldConfig a where
    jfieldOf object = object.anchors

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "circle" GDPhysicsWorldConfig a where
    jfieldOf object = object.circle

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "width" GDPhysicsWorldConfig a where
    jfieldOf object = object.width

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "height" GDPhysicsWorldConfig a where
    jfieldOf object = object.height

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "offsetX" GDPhysicsWorldConfig a where
    jfieldOf object = object.offsetX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "offsetY" GDPhysicsWorldConfig a where
    jfieldOf object = object.offsetY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "draggable" GDPhysicsWorldConfig a where
    jfieldOf object = object.draggable

instance (a ~ (String)) => JavaFieldOf.JFieldOf "button" GDPhysicsWorldConfig a where
    jfieldOf object = object.button

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "force" GDPhysicsWorldConfig a where
    jfieldOf object = object.force

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "frequency" GDPhysicsWorldConfig a where
    jfieldOf object = object.frequency

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "damping" GDPhysicsWorldConfig a where
    jfieldOf object = object.damping

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPhysicsWorldConfig
newRecord_ = do
    header_ <- newJavaHeader
    activationName <- newIORef ""
    body <- newIORef javaNull
    fixture <- newIORef javaNull
    anchors <- newIORef javaNull
    circle <- newIORef False
    width <- newIORef 0.0
    height <- newIORef 0.0
    offsetX <- newIORef 0.0
    offsetY <- newIORef 0.0
    draggable <- newIORef False
    button <- newIORef ""
    force <- newIORef 0.0
    frequency <- newIORef 0.0
    damping <- newIORef 0.0
    let this = GDPhysicsWorldConfig header_ activationName body fixture anchors circle width height offsetX offsetY draggable button force frequency damping
    jregisterLevel header_ this
    pure this

initFields_ :: GDPhysicsWorldConfig -> IO ()
initFields_ this = do
    jset this.activationName ("")
    jset this.body =<< (BodyDef.new_)
    jset this.fixture =<< (FixtureDef.new_)
    jset this.anchors =<< (HashMap.new_)
    jset this.button ("Left")
    pure ()

new_ :: IO GDPhysicsWorldConfig
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPhysicsWorldConfig -> IO ()
init_ this = do
    initFields_ this


