{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDResourceFolder where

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
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDResourceFolder = GDResourceFolder
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , name :: IORef (String)
    , resourceList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDResourceFolder where
    javaNull = javaNullRecord "GDResourceFolder"

instance JavaEquals GDResourceFolder where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDResourceFolder where
    (==) = jrecordEquals

instance JavaObjectClass GDResourceFolder where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDResourceFolder"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDResourceFolder a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDResourceFolder a where
    jfieldOf object = object.name

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "resourceList" GDResourceFolder a where
    jfieldOf object = object.resourceList

rESOURCES :: String
rESOURCES = "Resources: "

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDResourceFolder
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    name <- newIORef ""
    resourceList <- newIORef javaNull
    let this = GDResourceFolder header_ logUtil name resourceList
    jregisterLevel header_ this
    pure this

initFields_ :: GDResourceFolder -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.resourceList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDResourceFolder
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDResourceFolder -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        jsonArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).rESOURCES))
        size <- (JSONArray.length jsonArray)
        nextJSONObject <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject jsonArray index)
            jset nextJSONObject (assignedValue)
            hoisted_N66239 <- (JSONObject.getString ((jget nextJSONObject)) (jget (gdProjectStrings).nAME))
            Control.Monad.void (BasicArrayList.add ((jget (this).resourceList)) (hoisted_N66239))
        commonStrings <- (CommonStrings.getInstance)
        hoisted_N66436 <- (BasicArrayList.size ((jget (this).resourceList)))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jconcatStrings [(GDResourceFolder.rESOURCES), (javaToString hoisted_N66436)]) this (jget (commonStrings).cONSTRUCTOR))
        pure ()


