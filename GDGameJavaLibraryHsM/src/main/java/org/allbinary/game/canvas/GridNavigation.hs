{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GridNavigation where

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
import qualified Navigation

default (Int, Int64, Double)

-- implements Navigation
data GridNavigation = GridNavigation
    { header_ :: JavaHeader
    }

instance JavaNull GridNavigation where
    javaNull = javaNullRecord "GridNavigation"

instance JavaEquals GridNavigation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GridNavigation where
    (==) = jrecordEquals

instance JavaObjectClass GridNavigation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GridNavigation"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GridNavigation
newRecord_ = do
    header_ <- newJavaHeader
    let this = GridNavigation header_
    jregisterLevel header_ this
    Navigation.registerInterface_ header_
    jregisterMethod header_ "findPath" (\() -> findPath_impl this)
    pure this

initFields_ :: GridNavigation -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GridNavigation
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GridNavigation -> IO ()
init_ this = do
    initFields_ this


findPath :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (JavaArray (Float))
findPath object_ a1 a2 a3 a4 = jmethod object_ "findPath" (\() -> (findPath_impl (javaCast object_ :: GridNavigation))) () a1 a2 a3 a4

findPath_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (JavaArray (Float))
findPath_super object_ a1 a2 a3 a4 = (findPath_impl (javaCast object_ :: GridNavigation)) a1 a2 a3 a4

findPath_impl :: GridNavigation -> Float -> Float -> Float -> Float -> IO (JavaArray (Float))
findPath_impl this !startX !startY !endX !endY = do
        jpure ((jnewArray (0) 0.0 :: JavaArray (Float)))


