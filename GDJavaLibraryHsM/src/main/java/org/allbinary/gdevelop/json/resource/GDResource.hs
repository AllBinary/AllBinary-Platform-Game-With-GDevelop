{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.resource
module GDResource where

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

data GDResource = GDResource
    { header_ :: JavaHeader
    , kind :: IORef (String)
    , name :: IORef (String)
    , metadata :: IORef (String)
    , originName :: IORef (String)
    , originIdentifier :: IORef (String)
    , userAdded :: IORef (Bool)
    , fileAsString :: IORef (String)
    }

instance JavaNull GDResource where
    javaNull = javaNullRecord "GDResource"

instance JavaEquals GDResource where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDResource where
    (==) = jrecordEquals

instance JavaObjectClass GDResource where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.resource.GDResource"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kind" GDResource a where
    jfieldOf object = object.kind

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDResource a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "metadata" GDResource a where
    jfieldOf object = object.metadata

instance (a ~ (String)) => JavaFieldOf.JFieldOf "originName" GDResource a where
    jfieldOf object = object.originName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "originIdentifier" GDResource a where
    jfieldOf object = object.originIdentifier

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "userAdded" GDResource a where
    jfieldOf object = object.userAdded

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fileAsString" GDResource a where
    jfieldOf object = object.fileAsString

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDResource
newRecord_ = do
    header_ <- newJavaHeader
    kind <- newIORef ""
    name <- newIORef ""
    metadata <- newIORef ""
    originName <- newIORef ""
    originIdentifier <- newIORef ""
    userAdded <- newIORef False
    fileAsString <- newIORef ""
    let this = GDResource header_ kind name metadata originName originIdentifier userAdded fileAsString
    jregisterLevel header_ this
    pure this

initFields_ :: GDResource -> IO ()
initFields_ this = do
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDResource
new_2 kind jsonObject = do
    this <- newRecord_
    init_2 this kind jsonObject
    pure this

init_2 :: GDResource -> String -> JSONObject.JSONObject -> IO ()
init_2 this kind jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        jset (this).kind (kind)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).mETADATA))
        jset (this).metadata (assignedValue)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).uSER_ADDED))
        jset (this).userAdded (assignedValue)
        (JSONObject.has jsonObject (jget (gdProjectStrings).oRIGIN)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            originJSONObject <- (JSONObject.getJSONObject jsonObject (jget (gdProjectStrings).oRIGIN))
            assignedValue <- (JSONObject.getString originJSONObject (jget (gdProjectStrings).nAME))
            jset (this).originName (assignedValue)
            assignedValue <- (JSONObject.getString originJSONObject (jget (gdProjectStrings).iDENTIFIER))
            jset (this).originIdentifier (assignedValue)
        else do
            jset (this).originName ((jget ((jio (StringUtil.getInstance))).nULL_STRING))
            jset (this).originIdentifier ((jget ((jio (StringUtil.getInstance))).nULL_STRING))
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).fILE))
        jset (this).fileAsString (assignedValue)
        pure ()


