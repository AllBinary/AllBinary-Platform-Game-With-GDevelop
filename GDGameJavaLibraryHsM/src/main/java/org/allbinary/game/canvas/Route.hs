{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Route where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified ArrayList -- java.util.ArrayList
import qualified Collections -- java.util.Collections
import qualified PriorityQueue -- java.util.PriorityQueue
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data Route = Route
    { header_ :: JavaHeader
    , points :: IORef (ArrayList.ArrayList)
    , x :: IORef (Double)
    , y :: IORef (Double)
    , speed :: IORef (Double)
    , angle :: IORef (Double)
    , heading :: IORef (Double)
    , targetX :: IORef (Int)
    , targetY :: IORef (Int)
    , next :: IORef (Int)
    , pending :: IORef (Bool)
    , failedRefresh :: IORef (Bool)
    }

instance JavaNull Route where
    javaNull = javaNullRecord "Route"

instance JavaEquals Route where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Route where
    (==) = jrecordEquals

instance JavaObjectClass Route where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Route"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "points" Route a where
    jfieldOf object = object.points

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" Route a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" Route a where
    jfieldOf object = object.y

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" Route a where
    jfieldOf object = object.speed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "angle" Route a where
    jfieldOf object = object.angle

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "heading" Route a where
    jfieldOf object = object.heading

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "targetX" Route a where
    jfieldOf object = object.targetX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "targetY" Route a where
    jfieldOf object = object.targetY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "next" Route a where
    jfieldOf object = object.next

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pending" Route a where
    jfieldOf object = object.pending

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "failedRefresh" Route a where
    jfieldOf object = object.failedRefresh

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Route
newRecord_ = do
    header_ <- newJavaHeader
    points <- newIORef javaNull
    x <- newIORef 0.0
    y <- newIORef 0.0
    speed <- newIORef 0.0
    angle <- newIORef 0.0
    heading <- newIORef 0.0
    targetX <- newIORef 0
    targetY <- newIORef 0
    next <- newIORef 0
    pending <- newIORef False
    failedRefresh <- newIORef False
    let this = Route header_ points x y speed angle heading targetX targetY next pending failedRefresh
    jregisterLevel header_ this
    pure this

initFields_ :: Route -> IO ()
initFields_ this = do
    jset this.points =<< (ArrayList.new_)
    jset this.pending (True)
    pure ()

new_3 :: GDObject.GDObject -> Int -> Int -> IO Route
new_3 anyType x y = do
    this <- newRecord_
    init_3 this anyType x y
    pure this

init_3 :: Route -> GDObject.GDObject -> Int -> Int -> IO ()
init_3 this anyType x y = do
        initFields_ this
        assignedValue <- (fmap Prelude.fromIntegral (GDObject.x anyType))
        jset (this).x (assignedValue)
        assignedValue <- (fmap Prelude.fromIntegral (GDObject.y anyType))
        jset (this).y (assignedValue)
        assignedValue <- (fmap Prelude.fromIntegral (GDObject.angle_j0 anyType))
        jset (this).angle (assignedValue)
        jset (this).targetX (x)
        jset (this).targetY (y)
        pure ()


