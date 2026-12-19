{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module ScalableBaseProcessor where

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
import qualified GDGameLayer -- same package or java.lang
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation

default (Int, Int64, Double)

data ScalableBaseProcessor = ScalableBaseProcessor
    { header_ :: JavaHeader
    }

instance JavaNull ScalableBaseProcessor where
    javaNull = javaNullRecord "ScalableBaseProcessor"

instance JavaEquals ScalableBaseProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ScalableBaseProcessor where
    (==) = jrecordEquals

instance JavaObjectClass ScalableBaseProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.ScalableBaseProcessor"

instance_ :: ScalableBaseProcessor
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ScalableBaseProcessor
newRecord_ = do
    header_ <- newJavaHeader
    let this = ScalableBaseProcessor header_
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: ScalableBaseProcessor -> IO ()
initFields_ this = do
    pure ()

new_ :: IO ScalableBaseProcessor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ScalableBaseProcessor -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (ScalableBaseProcessor)
getInstance = do
        jpure (ScalableBaseProcessor.instance_)


process :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IndexedAnimation.IndexedAnimation -> IO (())
process object_ a1 a2 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: ScalableBaseProcessor))) () a1 a2

process_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IndexedAnimation.IndexedAnimation -> IO (())
process_super object_ a1 a2 = (process_impl (javaCast object_ :: ScalableBaseProcessor)) a1 a2

process_impl :: ScalableBaseProcessor -> GDGameLayer.GDGameLayer -> IndexedAnimation.IndexedAnimation -> IO (())
process_impl this gameLayer initIndexedAnimationInterface = do
        pure ()


