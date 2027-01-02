{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDObject where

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
import qualified GDEffect -- same package or java.lang
import qualified GDBehavior -- same package or java.lang
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDObject = GDObject
    { header_ :: JavaHeader
    , jsonObject :: IORef (JSONObject.JSONObject)
    , type_ :: IORef (String)
    , name :: IORef (String)
    , tags :: IORef (String)
    , variableList :: IORef (BasicArrayList.BasicArrayList)
    , effectsList :: IORef (BasicArrayList.BasicArrayList)
    , behaviorContentList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDObject where
    javaNull = javaNullRecord "GDObject"

instance JavaEquals GDObject where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDObject where
    (==) = jrecordEquals

instance JavaObjectClass GDObject where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDObject"

instance (a ~ (JSONObject.JSONObject)) => JavaFieldOf.JFieldOf "jsonObject" GDObject a where
    jfieldOf object = object.jsonObject

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDObject a where
    jfieldOf object = object.type_

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDObject a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tags" GDObject a where
    jfieldOf object = object.tags

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "variableList" GDObject a where
    jfieldOf object = object.variableList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "effectsList" GDObject a where
    jfieldOf object = object.effectsList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "behaviorContentList" GDObject a where
    jfieldOf object = object.behaviorContentList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDObject
newRecord_ = do
    header_ <- newJavaHeader
    jsonObject <- newIORef javaNull
    type_ <- newIORef ""
    name <- newIORef ""
    tags <- newIORef ""
    variableList <- newIORef javaNull
    effectsList <- newIORef javaNull
    behaviorContentList <- newIORef javaNull
    let this = GDObject header_ jsonObject type_ name tags variableList effectsList behaviorContentList
    jregisterLevel header_ this
    pure this

initFields_ :: GDObject -> IO ()
initFields_ this = do
    jset this.variableList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.effectsList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.behaviorContentList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDObject
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDObject -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        initFields_ this
        jset (this).jsonObject (jsonObject)
        gdProjectStrings <- (GDProjectStrings.getInstance)
        jset (this).type_ (jforceString (type_))
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        (JSONObject.has jsonObject (jget (gdProjectStrings).tAGS)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).tAGS))
            jset (this).tags (assignedValue)
        else do
            hoisted_N66218 <- (StringUtil.getInstance)
            jset (this).tags (jforceString ((jget (hoisted_N66218).eMPTY_STRING)))
        hoisted_N66323 <- (JSONObject.has jsonObject (jget (gdProjectStrings).vARIABLES))
        variableJSONArray <- jpure ((if hoisted_N66323 then (jio (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).vARIABLES))) else (jio (JSONArray.new_))))
        size <- newIORef =<< (JSONArray.length variableJSONArray)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N66505 <- (JSONArray.getJSONObject variableJSONArray index)
            hoisted_N66492 <- (GDVariable.new_1 (hoisted_N66505))
            Control.Monad.void (BasicArrayList.add ((jget (this).variableList)) (hoisted_N66492))
        (JSONObject.has jsonObject (jget (gdProjectStrings).eFFECTS)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            effectsJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).eFFECTS))
            assignedValue <- (JSONArray.length effectsJSONArray)
            jset size (assignedValue)
            forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
                hoisted_N66792 <- (JSONArray.getJSONObject effectsJSONArray index)
                hoisted_N66779 <- (GDEffect.new_1 (hoisted_N66792))
                Control.Monad.void (BasicArrayList.add ((jget (this).effectsList)) (hoisted_N66779))
        hoisted_N66914 <- (JSONObject.has jsonObject (jget (gdProjectStrings).bEHAVIORS))
        behaviorsJSONArray <- jpure ((if hoisted_N66914 then (jio (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).bEHAVIORS))) else (jio (JSONArray.new_))))
        assignedValue <- (JSONArray.length behaviorsJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N67090 <- (JSONArray.getJSONObject behaviorsJSONArray index)
            hoisted_N67077 <- (GDBehavior.new_1 (hoisted_N67090))
            Control.Monad.void (BasicArrayList.add ((jget (this).behaviorContentList)) (hoisted_N67077))
        pure ()


