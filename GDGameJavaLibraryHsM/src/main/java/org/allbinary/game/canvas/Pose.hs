{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Pose where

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
import qualified IndexedAnimation -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data Pose = Pose
    { header_ :: JavaHeader
    , x :: IORef (Int)
    , y :: IORef (Int)
    , angle :: IORef (Int16)
    , scaleX :: IORef (Float)
    , scaleY :: IORef (Float)
    , animation :: IORef (Int)
    , frame :: IORef (Int)
    }

instance JavaNull Pose where
    javaNull = javaNullRecord "Pose"

instance JavaEquals Pose where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Pose where
    (==) = jrecordEquals

instance JavaObjectClass Pose where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Pose"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x" Pose a where
    jfieldOf object = object.x

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y" Pose a where
    jfieldOf object = object.y

instance (a ~ (Int16)) => JavaFieldOf.JFieldOf "angle" Pose a where
    jfieldOf object = object.angle

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "scaleX" Pose a where
    jfieldOf object = object.scaleX

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "scaleY" Pose a where
    jfieldOf object = object.scaleY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "animation" Pose a where
    jfieldOf object = object.animation

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "frame" Pose a where
    jfieldOf object = object.frame

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Pose
newRecord_ = do
    header_ <- newJavaHeader
    x <- newIORef 0
    y <- newIORef 0
    angle <- newIORef 0
    scaleX <- newIORef 0.0
    scaleY <- newIORef 0.0
    animation <- newIORef 0
    frame <- newIORef 0
    let this = Pose header_ x y angle scaleX scaleY animation frame
    jregisterLevel header_ this
    jregisterMethod header_ "read" (\() -> read_impl this)
    pure this

initFields_ :: Pose -> IO ()
initFields_ this = do
    pure ()

new_ :: IO Pose
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Pose -> IO ()
init_ this = do
    initFields_ this


read :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
read object_ a1 = jmethod object_ "read" (\() -> (read_impl (javaCast object_ :: Pose))) () a1

read_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
read_super object_ a1 = (read_impl (javaCast object_ :: Pose)) a1

read_impl :: Pose -> GDGameLayer.GDGameLayer -> IO (())
read_impl this owner = do
        anyType <- jpure ((jget (owner).gdObject))
        assignedValue <- (GDObject.x anyType)
        jset (this).x (assignedValue)
        assignedValue <- (GDObject.y anyType)
        jset (this).y (assignedValue)
        hoisted_N65992 <- (GDObject.angle_j0 anyType)
        jset (this).angle (hoisted_N65992)
        jset (this).scaleX ((jget (anyType).scaleX))
        jset (this).scaleY ((jget (anyType).scaleY))
        jset (this).animation ((jget (anyType).animation))
        assignedValue <- (IndexedAnimation.getFrame ((jio (GDGameLayer.getIndexedAnimationInterface owner))))
        jset (this).frame (assignedValue)
        pure ()


