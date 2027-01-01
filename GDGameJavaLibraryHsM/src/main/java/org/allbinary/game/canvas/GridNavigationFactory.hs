{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GridNavigationFactory where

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
import qualified GDPathMotion -- same package or java.lang
import qualified Navigation -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified ArrayList -- java.util.ArrayList
import qualified Collections -- java.util.Collections
import qualified PriorityQueue -- java.util.PriorityQueue
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified NavigationFactory

default (Int, Int64, Double)

-- implements NavigationFactory
data GridNavigationFactory = GridNavigationFactory
    { header_ :: JavaHeader
    }

instance JavaNull GridNavigationFactory where
    javaNull = javaNullRecord "GridNavigationFactory"

instance JavaEquals GridNavigationFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GridNavigationFactory where
    (==) = jrecordEquals

instance JavaObjectClass GridNavigationFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GridNavigationFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GridNavigationFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = GridNavigationFactory header_
    jregisterLevel header_ this
    NavigationFactory.registerInterface_ header_
    jregisterMethod header_ "bake" (\() -> bake_impl this)
    pure this

initFields_ :: GridNavigationFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GridNavigationFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GridNavigationFactory -> IO ()
init_ this = do
    initFields_ this


bake :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Navigation.Navigation)
bake object_ a1 a2 a3 = jmethod object_ "bake" (\() -> (bake_impl (javaCast object_ :: GridNavigationFactory))) () a1 a2 a3

bake_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Navigation.Navigation)
bake_super object_ a1 a2 a3 = (bake_impl (javaCast object_ :: GridNavigationFactory)) a1 a2 a3

bake_impl :: GridNavigationFactory -> String -> Int -> Int -> IO (Navigation.Navigation)
bake_impl this !cells !columns !rows = do
        jpure (GDPathMotion.gRID)


