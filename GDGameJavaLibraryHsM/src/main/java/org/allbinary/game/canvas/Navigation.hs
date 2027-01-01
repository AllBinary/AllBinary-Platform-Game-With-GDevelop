{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Navigation where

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

-- Java interface: the classes that implement it have these functions
data Navigation = Navigation
    { header_ :: JavaHeader
    }

instance JavaNull Navigation where
    javaNull = javaNullRecord "Navigation"

instance JavaEquals Navigation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Navigation where
    (==) = jrecordEquals

instance JavaObjectClass Navigation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Navigation"

fromHeader_ :: JavaHeader -> Navigation
fromHeader_ header = Navigation header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (Navigation header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


findPath :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (JavaArray (Float))
findPath object_ a1 a2 a3 a4 = jmethod object_ "findPath" (\() -> (findPath_impl (javaCast object_ :: Navigation))) () a1 a2 a3 a4

findPath_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (JavaArray (Float))
findPath_super object_ a1 a2 a3 a4 = (findPath_impl (javaCast object_ :: Navigation)) a1 a2 a3 a4

findPath_impl :: Navigation -> Float -> Float -> Float -> Float -> IO (JavaArray (Float))
findPath_impl this !startX !startY !endX !endY = javaAbstractMethod "findPath"


