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
-- package org.allbinary.game.configuration
module GDGameGameFeatures where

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
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified GameConfigurationCentral -- org.allbinary.game.configuration.GameConfigurationCentral
import qualified GameConfigurationSingleton -- org.allbinary.game.configuration.GameConfigurationSingleton
import qualified GameFeatureChoiceGroups -- org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
import qualified GameFeatureFactory -- org.allbinary.game.configuration.feature.GameFeatureFactory
import qualified SensorFeatureFactory -- org.allbinary.game.configuration.feature.SensorFeatureFactory
import qualified InitInterface -- org.allbinary.init.InitInterface

default (Int, Int64, Double)

-- implements InitInterface
data GDGameGameFeatures = GDGameGameFeatures
    { header_ :: JavaHeader
    , gRAPHICS_OPTIONS :: IORef (String)
    }

instance JavaNull GDGameGameFeatures where
    javaNull = javaNullRecord "GDGameGameFeatures"

instance JavaEquals GDGameGameFeatures where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameGameFeatures where
    (==) = jrecordEquals

instance JavaObjectClass GDGameGameFeatures where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.configuration.GDGameGameFeatures"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRAPHICS_OPTIONS" GDGameGameFeatures a where
    jfieldOf object = object.gRAPHICS_OPTIONS

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameGameFeatures
newRecord_ = do
    header_ <- newJavaHeader
    gRAPHICS_OPTIONS <- newIORef ""
    let this = GDGameGameFeatures header_ gRAPHICS_OPTIONS
    jregisterLevel header_ this
    InitInterface.registerInterface_ header_
    jregisterMethod header_ "init" (\() -> init_impl this)
    pure this

initFields_ :: GDGameGameFeatures -> IO ()
initFields_ this = do
    jset this.gRAPHICS_OPTIONS ("Graphics Options")
    pure ()

new_ :: IO GDGameGameFeatures
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameGameFeatures -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


init :: (JavaObjectClass this_) => this_ -> IO (())
init object_ = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDGameGameFeatures))) ()

init_super :: (JavaObjectClass this_) => this_ -> IO (())
init_super object_ = (init_impl (javaCast object_ :: GDGameGameFeatures))

init_impl :: GDGameGameFeatures -> IO (())
init_impl this = do
        sensorFeatureFactory <- (SensorFeatureFactory.getInstance)
        gameFeatureFactory <- (GameFeatureFactory.getInstance)
        gameConfigurationSingleton <- (GameConfigurationSingleton.getInstance)
        gameConfigurationCentral <- (GameConfigurationCentral.getInstance)
        Control.Monad.void (GameConfigurationSingleton.add gameConfigurationSingleton (jget (gameConfigurationCentral).vIBRATION))
        Control.Monad.void (GameConfigurationSingleton.add gameConfigurationSingleton (jget (gameConfigurationCentral).oRIENTATION))
        Control.Monad.void (GameConfigurationSingleton.add gameConfigurationSingleton (jget (gameConfigurationCentral).sPEED))
        multipleList <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        Control.Monad.void (BasicArrayList.add multipleList (jget (gameFeatureFactory).sOUND))
        Control.Monad.void (BasicArrayList.add multipleList (jget (gameFeatureFactory).sCREEN_SHAKE))
        Control.Monad.void (GameFeatureChoiceGroups.add ((jio (GameFeatureChoiceGroups.getMultipleInstance))) (jget (this).gRAPHICS_OPTIONS) multipleList)
        pure ()


