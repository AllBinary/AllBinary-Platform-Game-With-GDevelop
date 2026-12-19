{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.game.layout
module BaseOffsetBehavior where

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

default (Int, Int64, Double)

data BaseOffsetBehavior = BaseOffsetBehavior
    { header_ :: JavaHeader
    }

instance JavaNull BaseOffsetBehavior where
    javaNull = javaNullRecord "BaseOffsetBehavior"

instance JavaEquals BaseOffsetBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BaseOffsetBehavior where
    (==) = jrecordEquals

instance JavaObjectClass BaseOffsetBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.BaseOffsetBehavior"

instance_ :: BaseOffsetBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO BaseOffsetBehavior
newRecord_ = do
    header_ <- newJavaHeader
    let this = BaseOffsetBehavior header_
    jregisterLevel header_ this
    jregisterMethod header_ "pointX" (\() -> pointX_impl this)
    jregisterMethod header_ "pointY" (\() -> pointY_impl this)
    pure this

initFields_ :: BaseOffsetBehavior -> IO ()
initFields_ this = do
    pure ()

new_ :: IO BaseOffsetBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BaseOffsetBehavior -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (BaseOffsetBehavior)
getInstance = do
        jpure (BaseOffsetBehavior.instance_)


pointX :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
pointX object_ a1 = jmethod object_ "pointX" (\() -> (pointX_impl (javaCast object_ :: BaseOffsetBehavior))) () a1

pointX_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
pointX_super object_ a1 = (pointX_impl (javaCast object_ :: BaseOffsetBehavior)) a1

pointX_impl :: BaseOffsetBehavior -> Int -> IO (Int)
pointX_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


pointY :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
pointY object_ a1 = jmethod object_ "pointY" (\() -> (pointY_impl (javaCast object_ :: BaseOffsetBehavior))) () a1

pointY_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
pointY_super object_ a1 = (pointY_impl (javaCast object_ :: BaseOffsetBehavior)) a1

pointY_impl :: BaseOffsetBehavior -> Int -> IO (Int)
pointY_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


