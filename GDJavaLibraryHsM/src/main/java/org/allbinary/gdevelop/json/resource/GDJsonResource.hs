{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.resource
module GDJsonResource (module GDJsonResource, module GDResource) where

import GDResource hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, disablePreload)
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
import qualified JSONObject -- org.json.JSONObject
import qualified GDResource

default (Int, Int64, Double)

data GDJsonResource = GDJsonResource
    { header_ :: JavaHeader
    , base :: GDResource.GDResource
    , disablePreload :: IORef (Bool)
    }

instance JavaNull GDJsonResource where
    javaNull = javaNullRecord "GDJsonResource"

instance JavaEquals GDJsonResource where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDJsonResource where
    (==) = jrecordEquals

instance JavaObjectClass GDJsonResource where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.resource.GDJsonResource"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDResource.GDResource) a => JavaFieldOf.JFieldOf n GDJsonResource a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "disablePreload" GDJsonResource a where
    jfieldOf object = object.disablePreload

newRecord_ :: IO GDJsonResource
newRecord_ = do
    base <- GDResource.newRecord_
    let header_ = base.header_
    disablePreload <- newIORef False
    let this = GDJsonResource header_ base disablePreload
    jregisterLevel header_ this
    pure this

initFields_ :: GDJsonResource -> IO ()
initFields_ this = do
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDJsonResource
new_2 kind jsonObject = do
    this <- newRecord_
    init_2 this kind jsonObject
    pure this

init_2 :: GDJsonResource -> String -> JSONObject.JSONObject -> IO ()
init_2 this kind jsonObject = do
        GDResource.init_2 this.base (kind) (jsonObject)
        initFields_ this
        pure () -- super(...) is in the record above
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).dISABLE_PRELOAD))
        jset (this).disablePreload (assignedValue)
        pure ()


