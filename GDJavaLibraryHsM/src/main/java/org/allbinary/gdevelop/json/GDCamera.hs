{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDCamera where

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

data GDCamera = GDCamera
    { header_ :: JavaHeader
    , defaultSize :: IORef (Bool)
    , defaultViewport :: IORef (Bool)
    , x1 :: IORef (Double)
    , y1 :: IORef (Double)
    , x2 :: IORef (Double)
    , y2 :: IORef (Double)
    , width :: IORef (Double)
    , height :: IORef (Double)
    }

instance JavaNull GDCamera where
    javaNull = javaNullRecord "GDCamera"

instance JavaEquals GDCamera where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCamera where
    (==) = jrecordEquals

instance JavaObjectClass GDCamera where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDCamera"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "defaultSize" GDCamera a where
    jfieldOf object = object.defaultSize

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "defaultViewport" GDCamera a where
    jfieldOf object = object.defaultViewport

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x1" GDCamera a where
    jfieldOf object = object.x1

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y1" GDCamera a where
    jfieldOf object = object.y1

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x2" GDCamera a where
    jfieldOf object = object.x2

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y2" GDCamera a where
    jfieldOf object = object.y2

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "width" GDCamera a where
    jfieldOf object = object.width

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "height" GDCamera a where
    jfieldOf object = object.height

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDCamera
newRecord_ = do
    header_ <- newJavaHeader
    defaultSize <- newIORef False
    defaultViewport <- newIORef False
    x1 <- newIORef 0.0
    y1 <- newIORef 0.0
    x2 <- newIORef 0.0
    y2 <- newIORef 0.0
    width <- newIORef 0.0
    height <- newIORef 0.0
    let this = GDCamera header_ defaultSize defaultViewport x1 y1 x2 y2 width height
    jregisterLevel header_ this
    pure this

initFields_ :: GDCamera -> IO ()
initFields_ this = do
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDCamera
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDCamera -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).dEFAULT_SIZE))
        jset (this).defaultSize (assignedValue)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).dEFAULT_VIEWPORT))
        jset (this).defaultViewport (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).wIDTH))
        jset (this).width (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).hEIGHT))
        jset (this).height (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).vIEWPORT_LEFT))
        jset (this).x1 (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).vIEWPORT_TOP))
        jset (this).y1 (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).vIEWPORT_RIGHT))
        jset (this).x2 (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).vIEWPORT_BOTTOM))
        jset (this).y2 (assignedValue)
        pure ()


