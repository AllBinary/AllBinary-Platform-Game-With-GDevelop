{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDLayer where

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
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDLayer = GDLayer
    { header_ :: JavaHeader
    , name :: IORef (String)
    , isVisible :: IORef (Bool)
    , isLightingLayer :: IORef (Bool)
    , followBaseLayerCamera :: IORef (Bool)
    , ambientLightBasicColor :: IORef (BasicColor.BasicColor)
    , cameraList :: IORef (BasicArrayList.BasicArrayList)
    , effectsList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDLayer where
    javaNull = javaNullRecord "GDLayer"

instance JavaEquals GDLayer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDLayer where
    (==) = jrecordEquals

instance JavaObjectClass GDLayer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDLayer"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDLayer a where
    jfieldOf object = object.name

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isVisible" GDLayer a where
    jfieldOf object = object.isVisible

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isLightingLayer" GDLayer a where
    jfieldOf object = object.isLightingLayer

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "followBaseLayerCamera" GDLayer a where
    jfieldOf object = object.followBaseLayerCamera

instance (a ~ (BasicColor.BasicColor)) => JavaFieldOf.JFieldOf "ambientLightBasicColor" GDLayer a where
    jfieldOf object = object.ambientLightBasicColor

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "cameraList" GDLayer a where
    jfieldOf object = object.cameraList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "effectsList" GDLayer a where
    jfieldOf object = object.effectsList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDLayer
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    isVisible <- newIORef False
    isLightingLayer <- newIORef False
    followBaseLayerCamera <- newIORef False
    ambientLightBasicColor <- newIORef javaNull
    cameraList <- newIORef javaNull
    effectsList <- newIORef javaNull
    let this = GDLayer header_ name isVisible isLightingLayer followBaseLayerCamera ambientLightBasicColor cameraList effectsList
    jregisterLevel header_ this
    pure this

initFields_ :: GDLayer -> IO ()
initFields_ this = do
    jset this.cameraList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.effectsList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDLayer
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDLayer -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        name <- newIORef =<< jpure ("")
        (JSONObject.has jsonObject (jget (gdProjectStrings).nAME)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
            jset name (assignedValue)
        else do
            hoisted_N66177 <- (GDLayer.hashCode this)
            jset name (jforceString ((Numeric.showHex (Prelude.fromIntegral (hoisted_N66177) :: Data.Word.Word32) "")))
        jset (this).name (jforceString ((jget name)))
        isVisible <- newIORef =<< jpure (False :: Bool)
        (JSONObject.has jsonObject (jget (gdProjectStrings).vISIBILITY)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).vISIBILITY))
            jset isVisible (assignedValue)
        else do
            jset isVisible (False)
        jset (this).isVisible ((jget isVisible))
        isLightingLayer <- newIORef =<< jpure (False :: Bool)
        (JSONObject.has jsonObject (jget (gdProjectStrings).iS_LIGHTING_LAYER)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).iS_LIGHTING_LAYER))
            jset isLightingLayer (assignedValue)
        else do
            jset isLightingLayer (False)
        jset (this).isLightingLayer ((jget isLightingLayer))
        followBaseLayerCamera <- newIORef =<< jpure (False :: Bool)
        (JSONObject.has jsonObject (jget (gdProjectStrings).fOLLOW_BASE_LAYER_CAMERA)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).fOLLOW_BASE_LAYER_CAMERA))
            jset followBaseLayerCamera (assignedValue)
        else do
            jset followBaseLayerCamera (False)
        jset (this).followBaseLayerCamera ((jget followBaseLayerCamera))
        ambientLightBasicColor <- newIORef =<< jpure (javaNull)
        (JSONObject.has jsonObject (jget (gdProjectStrings).aMBIENT_LIGHT_COLOR_R)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            hoisted_N66960 <- (BasicColorFactory.getInstance)
            hoisted_N66985 <- (BasicColorUtil.getInstance)
            hoisted_N67002 <- (JSONObject.getInt jsonObject (jget (gdProjectStrings).aMBIENT_LIGHT_COLOR_R))
            hoisted_N67037 <- (JSONObject.getInt jsonObject (jget (gdProjectStrings).aMBIENT_LIGHT_COLOR_G))
            hoisted_N67072 <- (JSONObject.getInt jsonObject (jget (gdProjectStrings).aMBIENT_LIGHT_COLOR_B))
            assignedValue <- (BasicColorFactory.createInstanceARGB hoisted_N66960 (jget (hoisted_N66985).aLPHA) (hoisted_N67002) (hoisted_N67037) (hoisted_N67072) (jget (this).name))
            jset ambientLightBasicColor (assignedValue)
        else do
            hoisted_N66912 <- (BasicColorFactory.getInstance)
            jset ambientLightBasicColor ((jget (hoisted_N66912).bLACK))
        jset (this).ambientLightBasicColor ((jget ambientLightBasicColor))
        (JSONObject.has jsonObject (jget (gdProjectStrings).cAMERAS)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            camerasJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).cAMERAS))
            size <- (JSONArray.length camerasJSONArray)
            nextJSONObject <- newIORef =<< jpure (javaNull)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                assignedValue <- (JSONArray.getJSONObject camerasJSONArray index)
                jset nextJSONObject (assignedValue)
                hoisted_N67406 <- (new_1 (jget nextJSONObject))
                Control.Monad.void (BasicArrayList.add ((jget (this).cameraList)) (hoisted_N67406))
        pure ()


