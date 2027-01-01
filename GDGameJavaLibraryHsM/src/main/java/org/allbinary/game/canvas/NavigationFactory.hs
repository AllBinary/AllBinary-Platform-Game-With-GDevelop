{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module NavigationFactory where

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
import qualified Navigation -- same package or java.lang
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
data NavigationFactory = NavigationFactory
    { header_ :: JavaHeader
    }

instance JavaNull NavigationFactory where
    javaNull = javaNullRecord "NavigationFactory"

instance JavaEquals NavigationFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NavigationFactory where
    (==) = jrecordEquals

instance JavaObjectClass NavigationFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.NavigationFactory"

fromHeader_ :: JavaHeader -> NavigationFactory
fromHeader_ header = NavigationFactory header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (NavigationFactory header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


bake :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Navigation.Navigation)
bake object_ a1 a2 a3 = jmethod object_ "bake" (\() -> (bake_impl (javaCast object_ :: NavigationFactory))) () a1 a2 a3

bake_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Navigation.Navigation)
bake_super object_ a1 a2 a3 = (bake_impl (javaCast object_ :: NavigationFactory)) a1 a2 a3

bake_impl :: NavigationFactory -> String -> Int -> Int -> IO (Navigation.Navigation)
bake_impl this !cells !columns !rows = javaAbstractMethod "bake"


