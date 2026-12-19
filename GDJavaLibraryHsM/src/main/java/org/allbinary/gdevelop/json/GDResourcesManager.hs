{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDResourcesManager where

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
import qualified GDResourceFactory -- org.allbinary.gdevelop.json.resource.GDResourceFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDResourcesManager = GDResourcesManager
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , rESOURCES :: IORef (String)
    , resourceList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDResourcesManager where
    javaNull = javaNullRecord "GDResourcesManager"

instance JavaEquals GDResourcesManager where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDResourcesManager where
    (==) = jrecordEquals

instance JavaObjectClass GDResourcesManager where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDResourcesManager"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDResourcesManager a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rESOURCES" GDResourcesManager a where
    jfieldOf object = object.rESOURCES

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "resourceList" GDResourcesManager a where
    jfieldOf object = object.resourceList

nULL_GDRESOURCEMANAGER :: GDResourcesManager
{-# NOINLINE nULL_GDRESOURCEMANAGER #-}
nULL_GDRESOURCEMANAGER = unsafePerformIO ((new_1 (JSONObject.nULL_JSONOBJECT)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDResourcesManager
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    rESOURCES <- newIORef ""
    resourceList <- newIORef javaNull
    let this = GDResourcesManager header_ logUtil rESOURCES resourceList
    jregisterLevel header_ this
    pure this

initFields_ :: GDResourcesManager -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.rESOURCES ("GDResources: ")
    jset this.resourceList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDResourcesManager
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDResourcesManager -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        if (jsonObject == JSONObject.nULL_JSONOBJECT) then do
            pure ()
        else do
            commonStrings <- (CommonStrings.getInstance)
            gdProjectStrings <- (GDProjectStrings.getInstance)
            resourceFactory <- (GDResourceFactory.getInstance)
            conditionJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).rESOURCES))
            size <- (JSONArray.length conditionJSONArray)
            nextJSONObject <- newIORef =<< jpure (javaNull)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                assignedValue <- (JSONArray.getJSONObject conditionJSONArray index)
                jset nextJSONObject (assignedValue)
                Control.Monad.void (BasicArrayList.add ((jget (this).resourceList)) (jio (GDResourceFactory.create resourceFactory (jget nextJSONObject))))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (this).rESOURCES) ++ javaToString (jio (BasicArrayList.size ((jget (this).resourceList))))) this (jget (commonStrings).cONSTRUCTOR))
        pure ()


