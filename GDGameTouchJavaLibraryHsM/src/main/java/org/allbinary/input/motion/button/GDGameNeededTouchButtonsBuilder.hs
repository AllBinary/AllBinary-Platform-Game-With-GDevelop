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
module GDGameNeededTouchButtonsBuilder where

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
import qualified TouchScreenFactory -- same package or java.lang
import qualified GDGameNeededMultiTouchButtonsBuilder -- same package or java.lang
import qualified GDGameNeededWithSensorTouchButtonsBuilder -- same package or java.lang
import qualified BaseTouchInput -- same package or java.lang
import qualified SensorGameUpdateProcessor -- org.allbinary.input.gyro.SensorGameUpdateProcessor

default (Int, Int64, Double)

data GDGameNeededTouchButtonsBuilder = GDGameNeededTouchButtonsBuilder
    { header_ :: JavaHeader
    }

instance JavaNull GDGameNeededTouchButtonsBuilder where
    javaNull = javaNullRecord "GDGameNeededTouchButtonsBuilder"

instance JavaEquals GDGameNeededTouchButtonsBuilder where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameNeededTouchButtonsBuilder where
    (==) = jrecordEquals

instance JavaObjectClass GDGameNeededTouchButtonsBuilder where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameNeededTouchButtonsBuilder
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDGameNeededTouchButtonsBuilder header_
    jregisterLevel header_ this
    pure this

initFields_ :: GDGameNeededTouchButtonsBuilder -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDGameNeededTouchButtonsBuilder
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameNeededTouchButtonsBuilder -> IO ()
init_ this = do
    initFields_ this


getInstance :: SensorGameUpdateProcessor.SensorGameUpdateProcessor -> IO (BaseTouchInput.BaseTouchInput)
getInstance sensorGameUpdateProcessor = do
    javaCatchReturn $ do
        (SensorGameUpdateProcessor.isAnySensor sensorGameUpdateProcessor) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: BaseTouchInput.BaseTouchInput) (GDGameNeededWithSensorTouchButtonsBuilder.new_))
        else (TouchScreenFactory.isMultiTouch ((jio (TouchScreenFactory.getInstance)))) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: BaseTouchInput.BaseTouchInput) (GDGameNeededMultiTouchButtonsBuilder.new_))
        else do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: BaseTouchInput.BaseTouchInput) (GDGameNeededMultiTouchButtonsBuilder.new_))


