{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module Renderer where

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
import qualified GDRichText -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics

default (Int, Int64, Double)

data Renderer = Renderer
    { header_ :: JavaHeader
    }

instance JavaNull Renderer where
    javaNull = javaNullRecord "Renderer"

instance JavaEquals Renderer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Renderer where
    (==) = jrecordEquals

instance JavaObjectClass Renderer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.Renderer"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Renderer
newRecord_ = do
    header_ <- newJavaHeader
    let this = Renderer header_
    jregisterLevel header_ this
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: Renderer -> IO ()
initFields_ this = do
    pure ()

new_ :: IO Renderer
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Renderer -> IO ()
init_ this = do
    initFields_ this


paint :: (JavaObjectClass this_) => this_ -> GDRichText.GDRichText -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
paint object_ a1 a2 a3 a4 a5 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: Renderer))) () a1 a2 a3 a4 a5

paint_super :: (JavaObjectClass this_) => this_ -> GDRichText.GDRichText -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
paint_super object_ a1 a2 a3 a4 a5 = (paint_impl (javaCast object_ :: Renderer)) a1 a2 a3 a4 a5

paint_impl :: Renderer -> GDRichText.GDRichText -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
paint_impl this style graphics layer !x !y = do
        jpure (False)


