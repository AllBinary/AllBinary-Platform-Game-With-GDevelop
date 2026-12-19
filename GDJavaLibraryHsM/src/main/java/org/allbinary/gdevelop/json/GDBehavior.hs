{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDBehavior where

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
import qualified GDProjectStrings -- same package or java.lang
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDBehavior = GDBehavior
    { header_ :: JavaHeader
    , name :: IORef (String)
    , type_ :: IORef (String)
    , jsonObject :: IORef (JSONObject.JSONObject)
    }

instance JavaNull GDBehavior where
    javaNull = javaNullRecord "GDBehavior"

instance JavaEquals GDBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDBehavior"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDBehavior a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDBehavior a where
    jfieldOf object = object.type_

instance (a ~ (JSONObject.JSONObject)) => JavaFieldOf.JFieldOf "jsonObject" GDBehavior a where
    jfieldOf object = object.jsonObject

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDBehavior
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    type_ <- newIORef ""
    jsonObject <- newIORef javaNull
    let this = GDBehavior header_ name type_ jsonObject
    jregisterLevel header_ this
    pure this

initFields_ :: GDBehavior -> IO ()
initFields_ this = do
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDBehavior
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDBehavior -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).tYPE))
        jset (this).type_ (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        jset (this).jsonObject (jsonObject)
        pure ()


