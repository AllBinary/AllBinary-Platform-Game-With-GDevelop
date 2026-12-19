{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event
module GDEvent where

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
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDEvent = GDEvent
    { header_ :: JavaHeader
    , type_ :: IORef (String)
    }

instance JavaNull GDEvent where
    javaNull = javaNullRecord "GDEvent"

instance JavaEquals GDEvent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDEvent where
    (==) = jrecordEquals

instance JavaObjectClass GDEvent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.GDEvent"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDEvent a where
    jfieldOf object = object.type_

nULL_GDEVENT :: GDEvent
{-# NOINLINE nULL_GDEVENT #-}
nULL_GDEVENT = unsafePerformIO ((new_2 (jget ((jio (StringUtil.getInstance))).nULL_STRING) (JSONObject.nULL_JSONOBJECT)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDEvent
newRecord_ = do
    header_ <- newJavaHeader
    type_ <- newIORef ""
    let this = GDEvent header_ type_
    jregisterLevel header_ this
    pure this

initFields_ :: GDEvent -> IO ()
initFields_ this = do
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDEvent
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDEvent -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        jset (this).type_ (type_)
        pure ()


