{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDForEachChildVariableEvent (module GDForEachChildVariableEvent, module GDStandardEvent) where

import GDStandardEvent hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, valueIteratorVariableName, keyIteratorVariableName, iterableVariableName)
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
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified GDEvent -- org.allbinary.gdevelop.json.event.GDEvent
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject
import qualified GDStandardEvent

default (Int, Int64, Double)

data GDForEachChildVariableEvent = GDForEachChildVariableEvent
    { header_ :: JavaHeader
    , base :: GDStandardEvent.GDStandardEvent
    , valueIteratorVariableName :: IORef (String)
    , keyIteratorVariableName :: IORef (String)
    , iterableVariableName :: IORef (String)
    }

instance JavaNull GDForEachChildVariableEvent where
    javaNull = javaNullRecord "GDForEachChildVariableEvent"

instance JavaEquals GDForEachChildVariableEvent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDForEachChildVariableEvent where
    (==) = jrecordEquals

instance JavaObjectClass GDForEachChildVariableEvent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDStandardEvent.GDStandardEvent) a => JavaFieldOf.JFieldOf n GDForEachChildVariableEvent a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "valueIteratorVariableName" GDForEachChildVariableEvent a where
    jfieldOf object = object.valueIteratorVariableName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "keyIteratorVariableName" GDForEachChildVariableEvent a where
    jfieldOf object = object.keyIteratorVariableName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iterableVariableName" GDForEachChildVariableEvent a where
    jfieldOf object = object.iterableVariableName

newRecord_ :: IO GDForEachChildVariableEvent
newRecord_ = do
    base <- GDStandardEvent.newRecord_
    let header_ = base.header_
    valueIteratorVariableName <- newIORef ""
    keyIteratorVariableName <- newIORef ""
    iterableVariableName <- newIORef ""
    let this = GDForEachChildVariableEvent header_ base valueIteratorVariableName keyIteratorVariableName iterableVariableName
    jregisterLevel header_ this
    pure this

initFields_ :: GDForEachChildVariableEvent -> IO ()
initFields_ this = do
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDForEachChildVariableEvent
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDForEachChildVariableEvent -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        GDStandardEvent.init_2 this.base (type_) (jsonObject)
        initFields_ this
        pure () -- super(...) is in the record above
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).vALUE_ITERATOR_VARIABLE_NAME))
        jset (this).valueIteratorVariableName (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).kEY_ITERATOR_VARIABLE_NAME))
        jset (this).keyIteratorVariableName (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).iTERABLE_VARIABLE_NAME))
        jset (this).iterableVariableName (assignedValue)
        pure ()


