{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDIncludeConfigFactory where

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

data GDIncludeConfigFactory = GDIncludeConfigFactory
    { header_ :: JavaHeader
    , iNCLUDE_ALL :: IORef (Int)
    , iNCLUDE_EVENTS_GROUP :: IORef (Int)
    }

instance JavaNull GDIncludeConfigFactory where
    javaNull = javaNullRecord "GDIncludeConfigFactory"

instance JavaEquals GDIncludeConfigFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDIncludeConfigFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDIncludeConfigFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "iNCLUDE_ALL" GDIncludeConfigFactory a where
    jfieldOf object = object.iNCLUDE_ALL

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "iNCLUDE_EVENTS_GROUP" GDIncludeConfigFactory a where
    jfieldOf object = object.iNCLUDE_EVENTS_GROUP

instance_ :: GDIncludeConfigFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDIncludeConfigFactory
newRecord_ = do
    header_ <- newJavaHeader
    iNCLUDE_ALL <- newIORef 0
    iNCLUDE_EVENTS_GROUP <- newIORef 0
    let this = GDIncludeConfigFactory header_ iNCLUDE_ALL iNCLUDE_EVENTS_GROUP
    jregisterLevel header_ this
    pure this

initFields_ :: GDIncludeConfigFactory -> IO ()
initFields_ this = do
    jset this.iNCLUDE_ALL (0)
    jset this.iNCLUDE_EVENTS_GROUP (1)
    pure ()

new_ :: IO GDIncludeConfigFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDIncludeConfigFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDIncludeConfigFactory)
getInstance = do
        jpure (GDIncludeConfigFactory.instance_)


