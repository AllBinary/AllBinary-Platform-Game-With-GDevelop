{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDEffect where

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
import qualified ABHashMap -- org.allbinary.util.ABHashMap
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDEffect = GDEffect
    { header_ :: JavaHeader
    , name :: IORef (String)
    , effectType :: IORef (String)
    , doubleParameterMap :: IORef (ABHashMap.ABHashMap)
    , stringParameterMap :: IORef (ABHashMap.ABHashMap)
    , booleanParameterMap :: IORef (ABHashMap.ABHashMap)
    }

instance JavaNull GDEffect where
    javaNull = javaNullRecord "GDEffect"

instance JavaEquals GDEffect where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDEffect where
    (==) = jrecordEquals

instance JavaObjectClass GDEffect where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDEffect"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDEffect a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "effectType" GDEffect a where
    jfieldOf object = object.effectType

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "doubleParameterMap" GDEffect a where
    jfieldOf object = object.doubleParameterMap

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "stringParameterMap" GDEffect a where
    jfieldOf object = object.stringParameterMap

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "booleanParameterMap" GDEffect a where
    jfieldOf object = object.booleanParameterMap

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDEffect
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    effectType <- newIORef ""
    doubleParameterMap <- newIORef javaNull
    stringParameterMap <- newIORef javaNull
    booleanParameterMap <- newIORef javaNull
    let this = GDEffect header_ name effectType doubleParameterMap stringParameterMap booleanParameterMap
    jregisterLevel header_ this
    pure this

initFields_ :: GDEffect -> IO ()
initFields_ this = do
    jset this.doubleParameterMap =<< (ABHashMap.new_)
    jset this.stringParameterMap =<< (ABHashMap.new_)
    jset this.booleanParameterMap =<< (ABHashMap.new_)
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDEffect
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDEffect -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).eFFECT_TYPE))
        jset (this).effectType (assignedValue)
        pure ()


