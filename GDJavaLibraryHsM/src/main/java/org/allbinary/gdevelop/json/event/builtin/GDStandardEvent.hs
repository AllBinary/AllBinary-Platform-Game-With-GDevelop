{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDStandardEvent (module GDStandardEvent, module GDEvent) where

import GDEvent hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, conditionList, actionList, eventList)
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
import qualified GDEventFactory -- same package or java.lang
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified GDEvent -- org.allbinary.gdevelop.json.event.GDEvent
import qualified GDInstruction -- org.allbinary.gdevelop.json.event.GDInstruction
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDStandardEvent = GDStandardEvent
    { header_ :: JavaHeader
    , base :: GDEvent.GDEvent
    , conditionList :: IORef (BasicArrayList.BasicArrayList)
    , actionList :: IORef (BasicArrayList.BasicArrayList)
    , eventList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDStandardEvent where
    javaNull = javaNullRecord "GDStandardEvent"

instance JavaEquals GDStandardEvent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDStandardEvent where
    (==) = jrecordEquals

instance JavaObjectClass GDStandardEvent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDStandardEvent"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDEvent.GDEvent) a => JavaFieldOf.JFieldOf n GDStandardEvent a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "conditionList" GDStandardEvent a where
    jfieldOf object = object.conditionList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "actionList" GDStandardEvent a where
    jfieldOf object = object.actionList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "eventList" GDStandardEvent a where
    jfieldOf object = object.eventList

newRecord_ :: IO GDStandardEvent
newRecord_ = do
    base <- GDEvent.newRecord_
    let header_ = base.header_
    conditionList <- newIORef javaNull
    actionList <- newIORef javaNull
    eventList <- newIORef javaNull
    let this = GDStandardEvent header_ base conditionList actionList eventList
    jregisterLevel header_ this
    pure this

initFields_ :: GDStandardEvent -> IO ()
initFields_ this = do
    jset this.conditionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.actionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.eventList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDStandardEvent
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDStandardEvent -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        GDEvent.init_2 this.base (type_) (jsonObject)
        initFields_ this
        pure () -- super(...) is in the record above
        gdProjectStrings <- (GDProjectStrings.getInstance)
        eventFactory <- (GDEventFactory.getInstance)
        conditionJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).cONDITIIONS))
        size <- newIORef =<< (JSONArray.length conditionJSONArray)
        nextJSONObject <- newIORef =<< jpure (javaNull)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject conditionJSONArray index)
            jset nextJSONObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).conditionList)) (jio (GDInstruction.new_1 (jget nextJSONObject))))
        actionJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).aCTIONS))
        assignedValue <- (JSONArray.length actionJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject actionJSONArray index)
            jset nextJSONObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).actionList)) (jio (GDInstruction.new_1 (jget nextJSONObject))))
        (JSONObject.has jsonObject (jget (gdProjectStrings).eVENTS)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            eventJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).eVENTS))
            assignedValue <- (JSONArray.length eventJSONArray)
            jset size (assignedValue)
            forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
                assignedValue <- (JSONArray.getJSONObject eventJSONArray index)
                jset nextJSONObject (assignedValue)
                Control.Monad.void (BasicArrayList.add ((jget (this).eventList)) (jio (GDEventFactory.create eventFactory (jget nextJSONObject))))
        pure ()


