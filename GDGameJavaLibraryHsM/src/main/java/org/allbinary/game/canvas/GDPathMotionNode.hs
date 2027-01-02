{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPathMotionNode where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified ArrayList -- java.util.ArrayList
import qualified Collections -- java.util.Collections
import qualified PriorityQueue -- java.util.PriorityQueue
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified Comparable

default (Int, Int64, Double)

-- implements Comparable
data GDPathMotionNode = GDPathMotionNode
    { header_ :: JavaHeader
    , id :: IORef (Int)
    , score :: IORef (Double)
    }

instance JavaNull GDPathMotionNode where
    javaNull = javaNullRecord "GDPathMotionNode"

instance JavaEquals GDPathMotionNode where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPathMotionNode where
    (==) = jrecordEquals

instance JavaObjectClass GDPathMotionNode where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPathMotionNode"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "id" GDPathMotionNode a where
    jfieldOf object = object.id

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "score" GDPathMotionNode a where
    jfieldOf object = object.score

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPathMotionNode
newRecord_ = do
    header_ <- newJavaHeader
    id <- newIORef 0
    score <- newIORef 0.0
    let this = GDPathMotionNode header_ id score
    jregisterLevel header_ this
    Comparable.registerInterface_ header_
    jregisterMethod header_ "compareTo" (\() -> compareTo_impl this)
    pure this

initFields_ :: GDPathMotionNode -> IO ()
initFields_ this = do
    pure ()

new_2 :: Int -> Double -> IO GDPathMotionNode
new_2 id score = do
    this <- newRecord_
    init_2 this id score
    pure this

init_2 :: GDPathMotionNode -> Int -> Double -> IO ()
init_2 this id score = do
        initFields_ this
        jset (this).id (id)
        jset (this).score (score)
        pure ()


compareTo :: (JavaObjectClass this_) => this_ -> GDPathMotionNode -> IO (Int)
compareTo object_ a1 = jmethod object_ "compareTo" (\() -> (compareTo_impl (javaCast object_ :: GDPathMotionNode))) () a1

compareTo_super :: (JavaObjectClass this_) => this_ -> GDPathMotionNode -> IO (Int)
compareTo_super object_ a1 = (compareTo_impl (javaCast object_ :: GDPathMotionNode)) a1

compareTo_impl :: GDPathMotionNode -> GDPathMotionNode -> IO (Int)
compareTo_impl this other = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jcompareNumbers (jget (this).score) (jget (other).score))) :: Int32) :: Int))


