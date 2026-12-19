{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDExternalEvents where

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

data GDExternalEvents = GDExternalEvents
    { header_ :: JavaHeader
    }

instance JavaNull GDExternalEvents where
    javaNull = javaNullRecord "GDExternalEvents"

instance JavaEquals GDExternalEvents where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDExternalEvents where
    (==) = jrecordEquals

instance JavaObjectClass GDExternalEvents where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDExternalEvents"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDExternalEvents
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDExternalEvents header_
    jregisterLevel header_ this
    pure this

initFields_ :: GDExternalEvents -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDExternalEvents
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDExternalEvents -> IO ()
init_ this = do
    initFields_ this


