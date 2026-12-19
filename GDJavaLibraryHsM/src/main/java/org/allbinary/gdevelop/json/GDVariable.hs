{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDVariable where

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
import qualified GDTypeFactory -- same package or java.lang
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified ABHashMap -- org.allbinary.util.ABHashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDVariable = GDVariable
    { header_ :: JavaHeader
    , type_ :: IORef (String)
    , string :: IORef (String)
    , value :: IORef (Double)
    , boolValue :: IORef (Bool)
    , childVariableMap :: IORef (ABHashMap.ABHashMap)
    , childVariableList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDVariable where
    javaNull = javaNullRecord "GDVariable"

instance JavaEquals GDVariable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDVariable where
    (==) = jrecordEquals

instance JavaObjectClass GDVariable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDVariable"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDVariable a where
    jfieldOf object = object.type_

instance (a ~ (String)) => JavaFieldOf.JFieldOf "string" GDVariable a where
    jfieldOf object = object.string

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "value" GDVariable a where
    jfieldOf object = object.value

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "boolValue" GDVariable a where
    jfieldOf object = object.boolValue

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "childVariableMap" GDVariable a where
    jfieldOf object = object.childVariableMap

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "childVariableList" GDVariable a where
    jfieldOf object = object.childVariableList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDVariable
newRecord_ = do
    header_ <- newJavaHeader
    type_ <- newIORef ""
    string <- newIORef ""
    value <- newIORef 0.0
    boolValue <- newIORef False
    childVariableMap <- newIORef javaNull
    childVariableList <- newIORef javaNull
    let this = GDVariable header_ type_ string value boolValue childVariableMap childVariableList
    jregisterLevel header_ this
    pure this

initFields_ :: GDVariable -> IO ()
initFields_ this = do
    jset this.childVariableMap =<< (ABHashMap.new_)
    jset this.childVariableList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDVariable
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDVariable -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        typeFactory <- (GDTypeFactory.getInstance)
        assignedValue <- (GDTypeFactory.get typeFactory (jio (JSONObject.getString jsonObject (jget (gdProjectStrings).tYPE))))
        jset (this).type_ (assignedValue)
        string <- newIORef =<< jpure ("")
        value <- newIORef =<< jpure (0.0 :: Double)
        boolValue <- newIORef =<< jpure (False :: Bool)
        (GDTypeFactory.isPrimitive typeFactory (jget (this).type_)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            readIORef (this).type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (typeFactory).sTRING)) then do
                assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).vALUE))
                jset string (assignedValue)
                jset value ((0 :: Double))
                jset boolValue (False)
            else readIORef (this).type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (typeFactory).nUMBER)) then do
                jset string ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
                assignedValue <- (JSONObject.getDouble jsonObject (jget (gdProjectStrings).vALUE))
                jset value (assignedValue)
                jset boolValue (False)
            else readIORef (this).type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (typeFactory).bOOLEAN)) then do
                jset string ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
                jset value ((0 :: Double))
                assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).vALUE))
                jset boolValue (assignedValue)
            else do
                jset string ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
                jset value ((0 :: Double))
                jset boolValue (False)
        else do
            jset string ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            jset value ((0 :: Double))
            jset boolValue (False)
            (JSONObject.has jsonObject (jget (gdProjectStrings).cHILDREN)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                variableJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).cHILDREN))
                size <- (JSONArray.length variableJSONArray)
                childJSONObject <- newIORef =<< jpure (javaNull)
                forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                    assignedValue <- (JSONArray.getJSONObject variableJSONArray index)
                    jset childJSONObject (assignedValue)
                    readIORef (this).type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (typeFactory).sTRUCTURE)) then do
                        Control.Monad.void (ABHashMap.put ((jget (this).childVariableMap)) (jio (JSONObject.getString ((jget childJSONObject)) (jget (gdProjectStrings).nAME))) (jio (new_1 (jget childJSONObject))))
                    else readIORef (this).type_ >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget (typeFactory).aRRAY)) $ do
                        Control.Monad.void (BasicArrayList.add ((jget (this).childVariableList)) (jio (new_1 (jget childJSONObject))))
        jset (this).string ((jget string))
        jset (this).value ((jget value))
        jset (this).boolValue ((jget boolValue))
        pure ()


