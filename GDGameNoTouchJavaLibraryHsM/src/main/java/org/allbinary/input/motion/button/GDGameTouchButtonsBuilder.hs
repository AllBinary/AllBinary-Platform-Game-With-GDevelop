{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.input.motion.button
module GDGameTouchButtonsBuilder (module GDGameTouchButtonsBuilder, module BaseTouchInput) where

import BaseTouchInput hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, build, build_super, build_impl, logUtil, instance_)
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
import qualified BaseTouchInput -- org.allbinary.input.motion.button.BaseTouchInput
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogFactory -- org.allbinary.logic.communication.log.LogFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified SensorGameUpdateProcessor -- org.allbinary.input.gyro.SensorGameUpdateProcessor

default (Int, Int64, Double)

data GDGameTouchButtonsBuilder = GDGameTouchButtonsBuilder
    { header_ :: JavaHeader
    , base :: BaseTouchInput.BaseTouchInput
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull GDGameTouchButtonsBuilder where
    javaNull = javaNullRecord "GDGameTouchButtonsBuilder"

instance JavaEquals GDGameTouchButtonsBuilder where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameTouchButtonsBuilder where
    (==) = jrecordEquals

instance JavaObjectClass GDGameTouchButtonsBuilder where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseTouchInput.BaseTouchInput) a => JavaFieldOf.JFieldOf n GDGameTouchButtonsBuilder a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDGameTouchButtonsBuilder a where
    jfieldOf object = object.logUtil

instance_ :: GDGameTouchButtonsBuilder
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDGameTouchButtonsBuilder
newRecord_ = do
    base <- BaseTouchInput.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = GDGameTouchButtonsBuilder header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "build" (\() -> build_impl this)
    pure this

initFields_ :: GDGameTouchButtonsBuilder -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO GDGameTouchButtonsBuilder
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameTouchButtonsBuilder -> IO ()
init_ this = do
    BaseTouchInput.init_ this.base
    initFields_ this


getInstance :: SensorGameUpdateProcessor.SensorGameUpdateProcessor -> IO (BaseTouchInput.BaseTouchInput)
getInstance sensorGameUpdateProcessor = do
        jpure ((javaCast GDGameTouchButtonsBuilder.instance_ :: BaseTouchInput.BaseTouchInput))


build :: (JavaObjectClass this_) => this_ -> IO (())
build object_ = jmethod object_ "build" (\() -> (build_impl (javaCast object_ :: GDGameTouchButtonsBuilder))) ()

build_super :: (JavaObjectClass this_) => this_ -> IO (())
build_super object_ = (build_impl (javaCast object_ :: GDGameTouchButtonsBuilder))

build_impl :: GDGameTouchButtonsBuilder -> IO (())
build_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this "build")
        pure ()


