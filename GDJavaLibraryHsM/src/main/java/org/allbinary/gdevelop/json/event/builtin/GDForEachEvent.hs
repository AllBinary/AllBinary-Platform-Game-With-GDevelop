{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDForEachEvent (module GDForEachEvent, module GDStandardEvent) where

import GDStandardEvent hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, objectsToPickExpression, objectsToPickSelected)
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
import qualified GDEvent -- same package or java.lang
import qualified GDExpression -- org.allbinary.gdevelop.json.event.GDExpression
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified JSONObject -- org.json.JSONObject
import qualified GDStandardEvent

default (Int, Int64, Double)

data GDForEachEvent = GDForEachEvent
    { header_ :: JavaHeader
    , base :: GDStandardEvent.GDStandardEvent
    , objectsToPickExpression :: IORef (GDExpression.GDExpression)
    , objectsToPickSelected :: IORef (Bool)
    }

instance JavaNull GDForEachEvent where
    javaNull = javaNullRecord "GDForEachEvent"

instance JavaEquals GDForEachEvent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDForEachEvent where
    (==) = jrecordEquals

instance JavaObjectClass GDForEachEvent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDForEachEvent"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDStandardEvent.GDStandardEvent) a => JavaFieldOf.JFieldOf n GDForEachEvent a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDExpression.GDExpression)) => JavaFieldOf.JFieldOf "objectsToPickExpression" GDForEachEvent a where
    jfieldOf object = object.objectsToPickExpression

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "objectsToPickSelected" GDForEachEvent a where
    jfieldOf object = object.objectsToPickSelected

newRecord_ :: IO GDForEachEvent
newRecord_ = do
    base <- GDStandardEvent.newRecord_
    let header_ = base.header_
    objectsToPickExpression <- newIORef javaNull
    objectsToPickSelected <- newIORef False
    let this = GDForEachEvent header_ base objectsToPickExpression objectsToPickSelected
    jregisterLevel header_ this
    pure this

initFields_ :: GDForEachEvent -> IO ()
initFields_ this = do
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDForEachEvent
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDForEachEvent -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        GDStandardEvent.init_2 this.base (type_) (jsonObject)
        initFields_ this
        pure () -- super(...) is in the record above
        assignedValue <- (GDExpression.new_1 (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
        jset (this).objectsToPickExpression (assignedValue)
        jset (this).objectsToPickSelected (False)
        pure ()


