{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDInitialInstance where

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
import qualified GDVariable -- same package or java.lang
import qualified ABHashMap -- org.allbinary.util.ABHashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDInitialInstance = GDInitialInstance
    { header_ :: JavaHeader
    , numberPropertiesMap :: IORef (ABHashMap.ABHashMap)
    , stringPropertiesMap :: IORef (ABHashMap.ABHashMap)
    , name :: IORef (String)
    , x :: IORef (Double)
    , y :: IORef (Double)
    , angle :: IORef (Double)
    , zOrder :: IORef (Int)
    , layer :: IORef (String)
    , personalizedSize :: IORef (Bool)
    , width :: IORef (Double)
    , height :: IORef (Double)
    , initialVariableList :: IORef (BasicArrayList.BasicArrayList)
    , persistentUuid :: IORef (String)
    }

instance JavaNull GDInitialInstance where
    javaNull = javaNullRecord "GDInitialInstance"

instance JavaEquals GDInitialInstance where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDInitialInstance where
    (==) = jrecordEquals

instance JavaObjectClass GDInitialInstance where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDInitialInstance"

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "numberPropertiesMap" GDInitialInstance a where
    jfieldOf object = object.numberPropertiesMap

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "stringPropertiesMap" GDInitialInstance a where
    jfieldOf object = object.stringPropertiesMap

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDInitialInstance a where
    jfieldOf object = object.name

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" GDInitialInstance a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" GDInitialInstance a where
    jfieldOf object = object.y

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "angle" GDInitialInstance a where
    jfieldOf object = object.angle

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "zOrder" GDInitialInstance a where
    jfieldOf object = object.zOrder

instance (a ~ (String)) => JavaFieldOf.JFieldOf "layer" GDInitialInstance a where
    jfieldOf object = object.layer

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "personalizedSize" GDInitialInstance a where
    jfieldOf object = object.personalizedSize

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "width" GDInitialInstance a where
    jfieldOf object = object.width

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "height" GDInitialInstance a where
    jfieldOf object = object.height

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "initialVariableList" GDInitialInstance a where
    jfieldOf object = object.initialVariableList

instance (a ~ (String)) => JavaFieldOf.JFieldOf "persistentUuid" GDInitialInstance a where
    jfieldOf object = object.persistentUuid

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDInitialInstance
newRecord_ = do
    header_ <- newJavaHeader
    numberPropertiesMap <- newIORef javaNull
    stringPropertiesMap <- newIORef javaNull
    name <- newIORef ""
    x <- newIORef 0.0
    y <- newIORef 0.0
    angle <- newIORef 0.0
    zOrder <- newIORef 0
    layer <- newIORef ""
    personalizedSize <- newIORef False
    width <- newIORef 0.0
    height <- newIORef 0.0
    initialVariableList <- newIORef javaNull
    persistentUuid <- newIORef ""
    let this = GDInitialInstance header_ numberPropertiesMap stringPropertiesMap name x y angle zOrder layer personalizedSize width height initialVariableList persistentUuid
    jregisterLevel header_ this
    pure this

initFields_ :: GDInitialInstance -> IO ()
initFields_ this = do
    jset this.numberPropertiesMap =<< (ABHashMap.new_)
    jset this.stringPropertiesMap =<< (ABHashMap.new_)
    jset this.initialVariableList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDInitialInstance
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDInitialInstance -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).x))
        jset (this).x (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).y))
        jset (this).y (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).aNGLE))
        jset (this).angle (assignedValue)
        assignedValue <- (JSONObject.getInt jsonObject (jget (gdProjectStrings).z_ORDER))
        jset (this).zOrder (assignedValue)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).cUSTOM_SIZE))
        jset (this).personalizedSize (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).lAYER))
        jset (this).layer (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).wIDTH))
        jset (this).width (assignedValue)
        assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).hEIGHT))
        jset (this).height (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).pERSISTED_UUID))
        jset (this).persistentUuid (assignedValue)
        numberPropertiesJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).nUMBER_PROPERTIES))
        size <- newIORef =<< (JSONArray.length numberPropertiesJSONArray)
        nextJSONObject <- newIORef =<< jpure (javaNull)
        name <- newIORef =<< jpure ("")
        valueAsDouble <- newIORef =<< jpure (javaNull)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject numberPropertiesJSONArray index)
            jset nextJSONObject (assignedValue)
            assignedValue <- (JSONObject.getString ((jget nextJSONObject)) (jget (gdProjectStrings).nAME))
            jset name (assignedValue)
            assignedValue <- (JSONObject.getDouble ((jget nextJSONObject)) (jget (gdProjectStrings).vALUE))
            jset valueAsDouble (assignedValue)
            Control.Monad.void (ABHashMap.put ((jget (this).numberPropertiesMap)) (jget name) (jget valueAsDouble))
        stringPropertiesJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).sTRING_PROPERTIES))
        assignedValue <- (JSONArray.length stringPropertiesJSONArray)
        jset size (assignedValue)
        value <- newIORef =<< jpure ("")
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject stringPropertiesJSONArray index)
            jset nextJSONObject (assignedValue)
            assignedValue <- (JSONObject.getString ((jget nextJSONObject)) (jget (gdProjectStrings).nAME))
            jset name (assignedValue)
            assignedValue <- (JSONObject.getString ((jget nextJSONObject)) (jget (gdProjectStrings).vALUE))
            jset value (assignedValue)
            Control.Monad.void (ABHashMap.put ((jget (this).stringPropertiesMap)) (jget name) (jget value))
        variableJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).iNITIAL_VARIABLE))
        assignedValue <- (JSONArray.length variableJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).initialVariableList)) (jio (GDVariable.new_1 (jio (JSONArray.getJSONObject variableJSONArray index)))))
        pure ()


