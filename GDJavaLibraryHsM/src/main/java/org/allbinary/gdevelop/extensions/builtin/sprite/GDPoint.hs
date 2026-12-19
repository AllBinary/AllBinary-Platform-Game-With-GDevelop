{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
module GDPoint where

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
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDPoint = GDPoint
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , name :: IORef (String)
    , automatic :: IORef (Bool)
    , x :: IORef (Int)
    , y :: IORef (Int)
    }

instance JavaNull GDPoint where
    javaNull = javaNullRecord "GDPoint"

instance JavaEquals GDPoint where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPoint where
    (==) = jrecordEquals

instance JavaObjectClass GDPoint where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDPoint a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDPoint a where
    jfieldOf object = object.name

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "automatic" GDPoint a where
    jfieldOf object = object.automatic

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x" GDPoint a where
    jfieldOf object = object.x

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y" GDPoint a where
    jfieldOf object = object.y

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPoint
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    name <- newIORef ""
    automatic <- newIORef False
    x <- newIORef 0
    y <- newIORef 0
    let this = GDPoint header_ logUtil name automatic x y
    jregisterLevel header_ this
    pure this

initFields_ :: GDPoint -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDPoint
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDPoint -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        projectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (projectStrings).nAME))
        jset (this).name (assignedValue)
        automatic <- newIORef =<< jpure (False :: Bool)
        (JSONObject.has jsonObject (jget (projectStrings).aUTOMATIC)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            assignedValue <- (JSONObject.getBoolean jsonObject (jget (projectStrings).aUTOMATIC))
            jset automatic (assignedValue)
        jset (this).automatic ((jget automatic))
        assignedValue <- (JSONObject.getInt jsonObject (jget (projectStrings).x))
        jset (this).x (assignedValue)
        assignedValue <- (JSONObject.getInt jsonObject (jget (projectStrings).y))
        jset (this).y (assignedValue)
        pure ()


