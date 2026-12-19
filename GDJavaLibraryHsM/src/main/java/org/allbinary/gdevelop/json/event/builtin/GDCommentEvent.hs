{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDCommentEvent (module GDCommentEvent, module GDEvent) where

import GDEvent hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, r, g, b, textR, textG, textB, comment1, comment2)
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
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDCommentEvent = GDCommentEvent
    { header_ :: JavaHeader
    , base :: GDEvent.GDEvent
    , r :: IORef (Int)
    , g :: IORef (Int)
    , b :: IORef (Int)
    , textR :: IORef (Int)
    , textG :: IORef (Int)
    , textB :: IORef (Int)
    , comment1 :: IORef (String)
    , comment2 :: IORef (String)
    }

instance JavaNull GDCommentEvent where
    javaNull = javaNullRecord "GDCommentEvent"

instance JavaEquals GDCommentEvent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCommentEvent where
    (==) = jrecordEquals

instance JavaObjectClass GDCommentEvent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDCommentEvent"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDEvent.GDEvent) a => JavaFieldOf.JFieldOf n GDCommentEvent a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "r" GDCommentEvent a where
    jfieldOf object = object.r

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "g" GDCommentEvent a where
    jfieldOf object = object.g

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "b" GDCommentEvent a where
    jfieldOf object = object.b

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "textR" GDCommentEvent a where
    jfieldOf object = object.textR

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "textG" GDCommentEvent a where
    jfieldOf object = object.textG

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "textB" GDCommentEvent a where
    jfieldOf object = object.textB

instance (a ~ (String)) => JavaFieldOf.JFieldOf "comment1" GDCommentEvent a where
    jfieldOf object = object.comment1

instance (a ~ (String)) => JavaFieldOf.JFieldOf "comment2" GDCommentEvent a where
    jfieldOf object = object.comment2

newRecord_ :: IO GDCommentEvent
newRecord_ = do
    base <- GDEvent.newRecord_
    let header_ = base.header_
    r <- newIORef 0
    g <- newIORef 0
    b <- newIORef 0
    textR <- newIORef 0
    textG <- newIORef 0
    textB <- newIORef 0
    comment1 <- newIORef ""
    comment2 <- newIORef ""
    let this = GDCommentEvent header_ base r g b textR textG textB comment1 comment2
    jregisterLevel header_ this
    pure this

initFields_ :: GDCommentEvent -> IO ()
initFields_ this = do
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDCommentEvent
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDCommentEvent -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        GDEvent.init_2 this.base (type_) (jsonObject)
        initFields_ this
        pure () -- super(...) is in the record above
        gdProjectStrings <- (GDProjectStrings.getInstance)
        colorJSONObject <- (JSONObject.getJSONObject jsonObject (jget (gdProjectStrings).cOLOR))
        assignedValue <- (JSONObject.getInt colorJSONObject (jget (gdProjectStrings).r))
        jset (this).r (assignedValue)
        assignedValue <- (JSONObject.getInt colorJSONObject (jget (gdProjectStrings).g))
        jset (this).g (assignedValue)
        assignedValue <- (JSONObject.getInt colorJSONObject (jget (gdProjectStrings).b))
        jset (this).b (assignedValue)
        assignedValue <- (JSONObject.getInt colorJSONObject (jget (gdProjectStrings).tEXT_R))
        jset (this).textR (assignedValue)
        assignedValue <- (JSONObject.getInt colorJSONObject (jget (gdProjectStrings).tEXT_G))
        jset (this).textG (assignedValue)
        assignedValue <- (JSONObject.getInt colorJSONObject (jget (gdProjectStrings).tEXT_B))
        jset (this).textB (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).cOMMENT))
        jset (this).comment1 (assignedValue)
        (JSONObject.has jsonObject (jget (gdProjectStrings).cOMMENT2)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).cOMMENT2))
            jset (this).comment2 (assignedValue)
        else do
            jset (this).comment2 ((jget ((jio (StringUtil.getInstance))).nULL_STRING))
        pure ()


