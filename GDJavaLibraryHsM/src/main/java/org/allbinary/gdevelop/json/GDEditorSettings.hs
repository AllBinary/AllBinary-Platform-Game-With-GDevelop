{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDEditorSettings where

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
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDEditorSettings = GDEditorSettings
    { header_ :: JavaHeader
    }

instance JavaNull GDEditorSettings where
    javaNull = javaNullRecord "GDEditorSettings"

instance JavaEquals GDEditorSettings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDEditorSettings where
    (==) = jrecordEquals

instance JavaObjectClass GDEditorSettings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDEditorSettings"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDEditorSettings
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDEditorSettings header_
    jregisterLevel header_ this
    pure this

initFields_ :: GDEditorSettings -> IO ()
initFields_ this = do
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDEditorSettings
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDEditorSettings -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        pure ()
        pure ()


