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
module OffsetBehavior (module OffsetBehavior, module BaseOffsetBehavior) where

import BaseOffsetBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, pointX, pointX_super, pointX_impl, pointY, pointY_super, pointY_impl, instance_)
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
import qualified BaseOffsetBehavior

default (Int, Int64, Double)

data OffsetBehavior = OffsetBehavior
    { header_ :: JavaHeader
    , base :: BaseOffsetBehavior.BaseOffsetBehavior
    }

instance JavaNull OffsetBehavior where
    javaNull = javaNullRecord "OffsetBehavior"

instance JavaEquals OffsetBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OffsetBehavior where
    (==) = jrecordEquals

instance JavaObjectClass OffsetBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.OffsetBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseOffsetBehavior.BaseOffsetBehavior) a => JavaFieldOf.JFieldOf n OffsetBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: OffsetBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO OffsetBehavior
newRecord_ = do
    base <- BaseOffsetBehavior.newRecord_
    let header_ = base.header_
    let this = OffsetBehavior header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "pointX" (\() -> pointX_impl this)
    jregisterMethod header_ "pointY" (\() -> pointY_impl this)
    pure this

initFields_ :: OffsetBehavior -> IO ()
initFields_ this = do
    pure ()

new_ :: IO OffsetBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: OffsetBehavior -> IO ()
init_ this = do
    BaseOffsetBehavior.init_ this.base
    initFields_ this


getInstance :: IO (OffsetBehavior)
getInstance = do
        jpure (OffsetBehavior.instance_)


pointX :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
pointX object_ a1 = jmethod object_ "pointX" (\() -> (pointX_impl (javaCast object_ :: OffsetBehavior))) () a1

pointX_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
pointX_super object_ a1 = (pointX_impl (javaCast object_ :: OffsetBehavior)) a1

pointX_impl :: OffsetBehavior -> Int -> IO (Int)
pointX_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


pointY :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
pointY object_ a1 = jmethod object_ "pointY" (\() -> (pointY_impl (javaCast object_ :: OffsetBehavior))) () a1

pointY_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
pointY_super object_ a1 = (pointY_impl (javaCast object_ :: OffsetBehavior)) a1

pointY_impl :: OffsetBehavior -> Int -> IO (Int)
pointY_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


