{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDExternalLayout where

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
import qualified GDInitialInstance -- same package or java.lang
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDExternalLayout = GDExternalLayout
    { header_ :: JavaHeader
    , name :: IORef (String)
    , initialInstanceList :: IORef (BasicArrayList.BasicArrayList)
    , associatedLayout :: IORef (String)
    }

instance JavaNull GDExternalLayout where
    javaNull = javaNullRecord "GDExternalLayout"

instance JavaEquals GDExternalLayout where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDExternalLayout where
    (==) = jrecordEquals

instance JavaObjectClass GDExternalLayout where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDExternalLayout"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDExternalLayout a where
    jfieldOf object = object.name

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "initialInstanceList" GDExternalLayout a where
    jfieldOf object = object.initialInstanceList

instance (a ~ (String)) => JavaFieldOf.JFieldOf "associatedLayout" GDExternalLayout a where
    jfieldOf object = object.associatedLayout

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDExternalLayout
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    initialInstanceList <- newIORef javaNull
    associatedLayout <- newIORef ""
    let this = GDExternalLayout header_ name initialInstanceList associatedLayout
    jregisterLevel header_ this
    pure this

initFields_ :: GDExternalLayout -> IO ()
initFields_ this = do
    jset this.initialInstanceList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDExternalLayout
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDExternalLayout -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        initialInstancesJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).iNSTANCES))
        size <- (JSONArray.length initialInstancesJSONArray)
        nextJSONObject <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject initialInstancesJSONArray index)
            jset nextJSONObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).initialInstanceList)) (jio (GDInitialInstance.new_1 (jget nextJSONObject))))
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).aSSOCIATED_LAYOUT))
        jset (this).associatedLayout (assignedValue)
        pure ()


