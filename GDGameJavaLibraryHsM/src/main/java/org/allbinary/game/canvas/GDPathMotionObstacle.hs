{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPathMotionObstacle where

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

data GDPathMotionObstacle = GDPathMotionObstacle
    { header_ :: JavaHeader
    , objects :: IORef (BasicArrayList.BasicArrayList)
    , cost :: IORef (Double)
    }

instance JavaNull GDPathMotionObstacle where
    javaNull = javaNullRecord "GDPathMotionObstacle"

instance JavaEquals GDPathMotionObstacle where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPathMotionObstacle where
    (==) = jrecordEquals

instance JavaObjectClass GDPathMotionObstacle where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPathMotionObstacle"

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "objects" GDPathMotionObstacle a where
    jfieldOf object = object.objects

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cost" GDPathMotionObstacle a where
    jfieldOf object = object.cost

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPathMotionObstacle
newRecord_ = do
    header_ <- newJavaHeader
    objects <- newIORef javaNull
    cost <- newIORef 0.0
    let this = GDPathMotionObstacle header_ objects cost
    jregisterLevel header_ this
    pure this

initFields_ :: GDPathMotionObstacle -> IO ()
initFields_ this = do
    pure ()

new_2 :: BasicArrayList.BasicArrayList -> Double -> IO GDPathMotionObstacle
new_2 objects cost = do
    this <- newRecord_
    init_2 this objects cost
    pure this

init_2 :: GDPathMotionObstacle -> BasicArrayList.BasicArrayList -> Double -> IO ()
init_2 this objects cost = do
        initFields_ this
        jset (this).objects (objects)
        jset (this).cost (cost)
        pure ()


