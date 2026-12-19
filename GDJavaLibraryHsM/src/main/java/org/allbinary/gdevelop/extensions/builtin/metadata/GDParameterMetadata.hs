{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
module GDParameterMetadata where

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
import qualified StringUtil -- org.allbinary.logic.string.StringUtil

default (Int, Int64, Double)

data GDParameterMetadata = GDParameterMetadata
    { header_ :: JavaHeader
    , type_ :: IORef (String)
    , supplementaryInformation :: IORef (String)
    , optional :: IORef (Bool)
    , description :: IORef (String)
    , codeOnly :: IORef (Bool)
    , longDescription :: IORef (String)
    , defaultValue :: IORef (String)
    , name :: IORef (String)
    }

instance JavaNull GDParameterMetadata where
    javaNull = javaNullRecord "GDParameterMetadata"

instance JavaEquals GDParameterMetadata where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDParameterMetadata where
    (==) = jrecordEquals

instance JavaObjectClass GDParameterMetadata where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDParameterMetadata a where
    jfieldOf object = object.type_

instance (a ~ (String)) => JavaFieldOf.JFieldOf "supplementaryInformation" GDParameterMetadata a where
    jfieldOf object = object.supplementaryInformation

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "optional" GDParameterMetadata a where
    jfieldOf object = object.optional

instance (a ~ (String)) => JavaFieldOf.JFieldOf "description" GDParameterMetadata a where
    jfieldOf object = object.description

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "codeOnly" GDParameterMetadata a where
    jfieldOf object = object.codeOnly

instance (a ~ (String)) => JavaFieldOf.JFieldOf "longDescription" GDParameterMetadata a where
    jfieldOf object = object.longDescription

instance (a ~ (String)) => JavaFieldOf.JFieldOf "defaultValue" GDParameterMetadata a where
    jfieldOf object = object.defaultValue

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDParameterMetadata a where
    jfieldOf object = object.name

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDParameterMetadata
newRecord_ = do
    header_ <- newJavaHeader
    type_ <- newIORef ""
    supplementaryInformation <- newIORef ""
    optional <- newIORef False
    description <- newIORef ""
    codeOnly <- newIORef False
    longDescription <- newIORef ""
    defaultValue <- newIORef ""
    name <- newIORef ""
    let this = GDParameterMetadata header_ type_ supplementaryInformation optional description codeOnly longDescription defaultValue name
    jregisterLevel header_ this
    jregisterMethod header_ "setLongDescription" (\() -> setLongDescription_impl this)
    jregisterMethod header_ "setDefaultValue" (\() -> setDefaultValue_impl this)
    pure this

initFields_ :: GDParameterMetadata -> IO ()
initFields_ this = do
    jset this.longDescription ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.defaultValue ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.name ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    pure ()

new_5 :: String -> String -> Bool -> String -> Bool -> IO GDParameterMetadata
new_5 type_ supplementaryInformation optional description codeOnly = do
    this <- newRecord_
    init_5 this type_ supplementaryInformation optional description codeOnly
    pure this

init_5 :: GDParameterMetadata -> String -> String -> Bool -> String -> Bool -> IO ()
init_5 this type_ supplementaryInformation optional description codeOnly = do
        initFields_ this
        jset (this).type_ (type_)
        jset (this).supplementaryInformation (supplementaryInformation)
        jset (this).optional (optional)
        jset (this).description (description)
        jset (this).codeOnly (codeOnly)
        pure ()


setLongDescription :: (JavaObjectClass this_) => this_ -> String -> IO (GDParameterMetadata)
setLongDescription object_ a1 = jmethod object_ "setLongDescription" (\() -> (setLongDescription_impl (javaCast object_ :: GDParameterMetadata))) () a1

setLongDescription_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDParameterMetadata)
setLongDescription_super object_ a1 = (setLongDescription_impl (javaCast object_ :: GDParameterMetadata)) a1

setLongDescription_impl :: GDParameterMetadata -> String -> IO (GDParameterMetadata)
setLongDescription_impl this longDescription = do
        jset (this).longDescription (longDescription)
        jpure (this)


setDefaultValue :: (JavaObjectClass this_) => this_ -> String -> IO (GDParameterMetadata)
setDefaultValue object_ a1 = jmethod object_ "setDefaultValue" (\() -> (setDefaultValue_impl (javaCast object_ :: GDParameterMetadata))) () a1

setDefaultValue_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDParameterMetadata)
setDefaultValue_super object_ a1 = (setDefaultValue_impl (javaCast object_ :: GDParameterMetadata)) a1

setDefaultValue_impl :: GDParameterMetadata -> String -> IO (GDParameterMetadata)
setDefaultValue_impl this defaultValue = do
        jset (this).defaultValue (defaultValue)
        jpure (this)


