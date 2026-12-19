{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form
module GDGameLayerItemStateListener where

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
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data GDGameLayerItemStateListener = GDGameLayerItemStateListener
    { header_ :: JavaHeader
    }

instance JavaNull GDGameLayerItemStateListener where
    javaNull = javaNullRecord "GDGameLayerItemStateListener"

instance JavaEquals GDGameLayerItemStateListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameLayerItemStateListener where
    (==) = jrecordEquals

instance JavaObjectClass GDGameLayerItemStateListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.form.GDGameLayerItemStateListener"

fromHeader_ :: JavaHeader -> GDGameLayerItemStateListener
fromHeader_ header = GDGameLayerItemStateListener header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (GDGameLayerItemStateListener header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


itemStateChanged :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
itemStateChanged object_ a1 = jmethod object_ "itemStateChanged" (\() -> (itemStateChanged_impl (javaCast object_ :: GDGameLayerItemStateListener))) () a1

itemStateChanged_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
itemStateChanged_super object_ a1 = (itemStateChanged_impl (javaCast object_ :: GDGameLayerItemStateListener)) a1

itemStateChanged_impl :: GDGameLayerItemStateListener -> GDGameLayer.GDGameLayer -> IO (())
itemStateChanged_impl this gameLayerAsItem = javaAbstractMethod "itemStateChanged"


