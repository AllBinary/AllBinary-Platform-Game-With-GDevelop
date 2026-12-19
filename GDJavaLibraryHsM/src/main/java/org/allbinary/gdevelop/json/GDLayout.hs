{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDLayout where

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
import qualified GDObjectFactory -- same package or java.lang
import qualified GDInitialInstance -- same package or java.lang
import qualified GDVariable -- same package or java.lang
import qualified GDLayer -- same package or java.lang
import qualified GDBehavior -- same package or java.lang
import qualified GDEvent -- org.allbinary.gdevelop.json.event.GDEvent
import qualified GDEventFactory -- org.allbinary.gdevelop.json.event.builtin.GDEventFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDLayout = GDLayout
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , name :: IORef (String)
    , basicColor :: IORef (BasicColor.BasicColor)
    , title :: IORef (String)
    , standardSortMethod :: IORef (Bool)
    , stopSoundsOnStartup :: IORef (Bool)
    , disableInputWhenNotFocused :: IORef (Bool)
    , objectList :: IORef (BasicArrayList.BasicArrayList)
    , initialInstanceList :: IORef (BasicArrayList.BasicArrayList)
    , layerList :: IORef (BasicArrayList.BasicArrayList)
    , variableList :: IORef (BasicArrayList.BasicArrayList)
    , behaviorContentList :: IORef (BasicArrayList.BasicArrayList)
    , eventList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDLayout where
    javaNull = javaNullRecord "GDLayout"

instance JavaEquals GDLayout where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDLayout where
    (==) = jrecordEquals

instance JavaObjectClass GDLayout where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDLayout"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDLayout a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDLayout a where
    jfieldOf object = object.name

instance (a ~ (BasicColor.BasicColor)) => JavaFieldOf.JFieldOf "basicColor" GDLayout a where
    jfieldOf object = object.basicColor

instance (a ~ (String)) => JavaFieldOf.JFieldOf "title" GDLayout a where
    jfieldOf object = object.title

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "standardSortMethod" GDLayout a where
    jfieldOf object = object.standardSortMethod

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "stopSoundsOnStartup" GDLayout a where
    jfieldOf object = object.stopSoundsOnStartup

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "disableInputWhenNotFocused" GDLayout a where
    jfieldOf object = object.disableInputWhenNotFocused

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "objectList" GDLayout a where
    jfieldOf object = object.objectList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "initialInstanceList" GDLayout a where
    jfieldOf object = object.initialInstanceList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "layerList" GDLayout a where
    jfieldOf object = object.layerList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "variableList" GDLayout a where
    jfieldOf object = object.variableList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "behaviorContentList" GDLayout a where
    jfieldOf object = object.behaviorContentList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "eventList" GDLayout a where
    jfieldOf object = object.eventList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDLayout
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    name <- newIORef ""
    basicColor <- newIORef javaNull
    title <- newIORef ""
    standardSortMethod <- newIORef False
    stopSoundsOnStartup <- newIORef False
    disableInputWhenNotFocused <- newIORef False
    objectList <- newIORef javaNull
    initialInstanceList <- newIORef javaNull
    layerList <- newIORef javaNull
    variableList <- newIORef javaNull
    behaviorContentList <- newIORef javaNull
    eventList <- newIORef javaNull
    let this = GDLayout header_ logUtil name basicColor title standardSortMethod stopSoundsOnStartup disableInputWhenNotFocused objectList initialInstanceList layerList variableList behaviorContentList eventList
    jregisterLevel header_ this
    pure this

initFields_ :: GDLayout -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.objectList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.initialInstanceList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.layerList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.variableList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.behaviorContentList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.eventList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDLayout
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDLayout -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        assignedValue <- (BasicColorFactory.createInstanceARGB ((jio (BasicColorFactory.getInstance))) (jget ((jio (BasicColorUtil.getInstance))).aLPHA) (jio (JSONObject.getInt jsonObject (jget (gdProjectStrings).r))) (jio (JSONObject.getInt jsonObject (jget (gdProjectStrings).g_V))) (jio (JSONObject.getInt jsonObject (jget (gdProjectStrings).b))) (jget (this).name))
        jset (this).basicColor (assignedValue)
        (JSONObject.has jsonObject (jget (gdProjectStrings).tITLE)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).tITLE))
            jset (this).title (assignedValue)
        else do
            jset (this).title ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).sTANDARD_SORT_METHOD))
        jset (this).standardSortMethod (assignedValue)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).sTOP_SOUNDS_ON_STARTUP))
        jset (this).stopSoundsOnStartup (assignedValue)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).dISABLE_INPUT_WHEN_NOT_FOCUSED))
        jset (this).disableInputWhenNotFocused (assignedValue)
        objectFactory <- (GDObjectFactory.getInstance)
        objectJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).oBJECTS))
        size <- newIORef =<< (JSONArray.length objectJSONArray)
        nextJSONObject <- newIORef =<< jpure (javaNull)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject objectJSONArray index)
            jset nextJSONObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).objectList)) (jio (GDObjectFactory.create objectFactory (jget nextJSONObject))))
        initialInstancesJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).iNSTANCES))
        assignedValue <- (JSONArray.length initialInstancesJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject initialInstancesJSONArray index)
            jset nextJSONObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).initialInstanceList)) (jio (GDInitialInstance.new_1 (jget nextJSONObject))))
        variableJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).vARIABLES))
        assignedValue <- (JSONArray.length variableJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).variableList)) (jio (GDVariable.new_1 (jio (JSONArray.getJSONObject variableJSONArray index)))))
        layersJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).lAYERS))
        assignedValue <- (JSONArray.length layersJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject layersJSONArray index)
            jset nextJSONObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).layerList)) (jio (GDLayer.new_1 (jget nextJSONObject))))
        behaviorsJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).bEHAVIORS_SHARED_DATA))
        assignedValue <- (JSONArray.length behaviorsJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject behaviorsJSONArray index)
            jset nextJSONObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).behaviorContentList)) (jio (GDBehavior.new_1 (jget nextJSONObject))))
        eventFactory <- (GDEventFactory.getInstance)
        eventJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).eVENTS))
        assignedValue <- (JSONArray.length eventJSONArray)
        jset size (assignedValue)
        event <- newIORef =<< jpure (javaNull)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (GDEventFactory.create eventFactory (jio (JSONArray.getJSONObject eventJSONArray index)))
            jset event (assignedValue)
            readIORef event >>= \javaGuardValue_ -> if (javaGuardValue_ /= GDEvent.nULL_GDEVENT) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).eventList)) (jget event))
            else do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).cONSTRUCTOR) (JavaException "Exception" ""))
        pure ()


