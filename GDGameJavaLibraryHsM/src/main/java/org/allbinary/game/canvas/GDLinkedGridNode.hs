{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDLinkedGridNode where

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
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDLinkedGridNode = GDLinkedGridNode
    { header_ :: JavaHeader
    , layer :: IORef (GDGameLayer.GDGameLayer)
    , cost :: IORef (Double)
    , depth :: IORef (Int)
    }

instance JavaNull GDLinkedGridNode where
    javaNull = javaNullRecord "GDLinkedGridNode"

instance JavaEquals GDLinkedGridNode where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDLinkedGridNode where
    (==) = jrecordEquals

instance JavaObjectClass GDLinkedGridNode where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDLinkedGridNode"

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "layer" GDLinkedGridNode a where
    jfieldOf object = object.layer

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cost" GDLinkedGridNode a where
    jfieldOf object = object.cost

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "depth" GDLinkedGridNode a where
    jfieldOf object = object.depth

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDLinkedGridNode
newRecord_ = do
    header_ <- newJavaHeader
    layer <- newIORef javaNull
    cost <- newIORef 0.0
    depth <- newIORef 0
    let this = GDLinkedGridNode header_ layer cost depth
    jregisterLevel header_ this
    pure this

initFields_ :: GDLinkedGridNode -> IO ()
initFields_ this = do
    pure ()

new_3 :: GDGameLayer.GDGameLayer -> Double -> Int -> IO GDLinkedGridNode
new_3 layer cost depth = do
    this <- newRecord_
    init_3 this layer cost depth
    pure this

init_3 :: GDLinkedGridNode -> GDGameLayer.GDGameLayer -> Double -> Int -> IO ()
init_3 this layer cost depth = do
        initFields_ this
        jset (this).layer (layer)
        jset (this).cost (cost)
        jset (this).depth (depth)
        pure ()


