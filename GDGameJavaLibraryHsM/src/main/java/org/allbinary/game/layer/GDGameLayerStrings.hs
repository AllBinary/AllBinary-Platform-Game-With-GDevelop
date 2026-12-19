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
-- package org.allbinary.game.layer
module GDGameLayerStrings where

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

data GDGameLayerStrings = GDGameLayerStrings
    { header_ :: JavaHeader
    , aDD_FORCE_AL :: IORef (String)
    , lENGTH :: IORef (String)
    , mULTIPLE_TIMES :: IORef (String)
    }

instance JavaNull GDGameLayerStrings where
    javaNull = javaNullRecord "GDGameLayerStrings"

instance JavaEquals GDGameLayerStrings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameLayerStrings where
    (==) = jrecordEquals

instance JavaObjectClass GDGameLayerStrings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDGameLayerStrings"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDD_FORCE_AL" GDGameLayerStrings a where
    jfieldOf object = object.aDD_FORCE_AL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lENGTH" GDGameLayerStrings a where
    jfieldOf object = object.lENGTH

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mULTIPLE_TIMES" GDGameLayerStrings a where
    jfieldOf object = object.mULTIPLE_TIMES

instance_ :: GDGameLayerStrings
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameLayerStrings
newRecord_ = do
    header_ <- newJavaHeader
    aDD_FORCE_AL <- newIORef ""
    lENGTH <- newIORef ""
    mULTIPLE_TIMES <- newIORef ""
    let this = GDGameLayerStrings header_ aDD_FORCE_AL lENGTH mULTIPLE_TIMES
    jregisterLevel header_ this
    pure this

initFields_ :: GDGameLayerStrings -> IO ()
initFields_ this = do
    jset this.aDD_FORCE_AL ("AddForceUsingPolarCoordinates")
    jset this.lENGTH ("length: ")
    jset this.mULTIPLE_TIMES ("Attempting to add to cache more than 1 time: ")
    pure ()

new_ :: IO GDGameLayerStrings
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameLayerStrings -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDGameLayerStrings)
getInstance = do
        jpure (GDGameLayerStrings.instance_)


