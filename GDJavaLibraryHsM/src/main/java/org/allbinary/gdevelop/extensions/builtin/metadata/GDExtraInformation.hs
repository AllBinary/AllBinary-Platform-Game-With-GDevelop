{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
module GDExtraInformation where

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

data GDExtraInformation = GDExtraInformation
    { header_ :: JavaHeader
    , type_ :: IORef (String)
    }

instance JavaNull GDExtraInformation where
    javaNull = javaNullRecord "GDExtraInformation"

instance JavaEquals GDExtraInformation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDExtraInformation where
    (==) = jrecordEquals

instance JavaObjectClass GDExtraInformation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.metadata.GDExtraInformation"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDExtraInformation a where
    jfieldOf object = object.type_

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDExtraInformation
newRecord_ = do
    header_ <- newJavaHeader
    type_ <- newIORef ""
    let this = GDExtraInformation header_ type_
    jregisterLevel header_ this
    jregisterMethod header_ "setManipulatedType" (\() -> setManipulatedType_impl this)
    pure this

initFields_ :: GDExtraInformation -> IO ()
initFields_ this = do
    jset this.type_ ((jget ((jio (StringUtil.getInstance))).nULL_STRING))
    pure ()

new_ :: IO GDExtraInformation
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDExtraInformation -> IO ()
init_ this = do
    initFields_ this


setManipulatedType :: (JavaObjectClass this_) => this_ -> String -> IO (())
setManipulatedType object_ a1 = jmethod object_ "setManipulatedType" (\() -> (setManipulatedType_impl (javaCast object_ :: GDExtraInformation))) () a1

setManipulatedType_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setManipulatedType_super object_ a1 = (setManipulatedType_impl (javaCast object_ :: GDExtraInformation)) a1

setManipulatedType_impl :: GDExtraInformation -> String -> IO (())
setManipulatedType_impl this type_ = do
        jset (this).type_ (type_)
        pure ()


