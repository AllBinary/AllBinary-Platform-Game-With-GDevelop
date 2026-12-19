{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDGroupEvent (module GDGroupEvent, module GDEvent) where

import GDEvent hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, name, source, creationTime, colorR, colorG, colorB, parametersExpressionList, eventList)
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
import qualified GDExpression -- org.allbinary.gdevelop.json.event.GDExpression
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDGroupEvent = GDGroupEvent
    { header_ :: JavaHeader
    , base :: GDEvent.GDEvent
    , name :: IORef (String)
    , source :: IORef (String)
    , creationTime :: IORef (Int)
    , colorR :: IORef (Int)
    , colorG :: IORef (Int)
    , colorB :: IORef (Int)
    , parametersExpressionList :: IORef (BasicArrayList.BasicArrayList)
    , eventList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDGroupEvent where
    javaNull = javaNullRecord "GDGroupEvent"

instance JavaEquals GDGroupEvent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGroupEvent where
    (==) = jrecordEquals

instance JavaObjectClass GDGroupEvent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDGroupEvent"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDEvent.GDEvent) a => JavaFieldOf.JFieldOf n GDGroupEvent a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDGroupEvent a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "source" GDGroupEvent a where
    jfieldOf object = object.source

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "creationTime" GDGroupEvent a where
    jfieldOf object = object.creationTime

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "colorR" GDGroupEvent a where
    jfieldOf object = object.colorR

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "colorG" GDGroupEvent a where
    jfieldOf object = object.colorG

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "colorB" GDGroupEvent a where
    jfieldOf object = object.colorB

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "parametersExpressionList" GDGroupEvent a where
    jfieldOf object = object.parametersExpressionList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "eventList" GDGroupEvent a where
    jfieldOf object = object.eventList

newRecord_ :: IO GDGroupEvent
newRecord_ = do
    base <- GDEvent.newRecord_
    let header_ = base.header_
    name <- newIORef ""
    source <- newIORef ""
    creationTime <- newIORef 0
    colorR <- newIORef 0
    colorG <- newIORef 0
    colorB <- newIORef 0
    parametersExpressionList <- newIORef javaNull
    eventList <- newIORef javaNull
    let this = GDGroupEvent header_ base name source creationTime colorR colorG colorB parametersExpressionList eventList
    jregisterLevel header_ this
    pure this

initFields_ :: GDGroupEvent -> IO ()
initFields_ this = do
    jset this.parametersExpressionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.eventList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDGroupEvent
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDGroupEvent -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        GDEvent.init_2 this.base (type_) (jsonObject)
        initFields_ this
        pure () -- super(...) is in the record above
        gdProjectStrings <- (GDProjectStrings.getInstance)
        eventFactory <- (GDEventFactory.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).sOURCE))
        jset (this).source (assignedValue)
        assignedValue <- (JSONObject.getInt jsonObject (jget (gdProjectStrings).cREATION_TIME))
        jset (this).creationTime (assignedValue)
        assignedValue <- (JSONObject.getInt jsonObject (jget (gdProjectStrings).cOLOR_R))
        jset (this).colorR (assignedValue)
        assignedValue <- (JSONObject.getInt jsonObject (jget (gdProjectStrings).cOLOR_G))
        jset (this).colorG (assignedValue)
        assignedValue <- (JSONObject.getInt jsonObject (jget (gdProjectStrings).cOLOR_B))
        jset (this).colorB (assignedValue)
        expressionJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).pARAMETERS))
        size <- newIORef =<< (JSONArray.length expressionJSONArray)
        nextJSONObject <- newIORef =<< jpure (javaNull)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).parametersExpressionList)) (jio (GDExpression.new_1 (jio (JSONArray.getString expressionJSONArray index)))))
        eventJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).eVENTS))
        assignedValue <- (JSONArray.length eventJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject eventJSONArray index)
            jset nextJSONObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).eventList)) (jio (GDEventFactory.create eventFactory (jget nextJSONObject))))
        pure ()


