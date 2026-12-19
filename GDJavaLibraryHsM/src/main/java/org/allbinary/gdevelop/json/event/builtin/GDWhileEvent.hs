{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDWhileEvent (module GDWhileEvent, module GDStandardEvent) where

import GDStandardEvent hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, whileConditionInstructionList, infiniteLoopWarning, justCreatedByTheUser)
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
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified GDExpression -- org.allbinary.gdevelop.json.event.GDExpression
import qualified GDInstruction -- org.allbinary.gdevelop.json.event.GDInstruction
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONObject -- org.json.JSONObject
import qualified JSONArray -- org.json.JSONArray
import qualified GDStandardEvent

default (Int, Int64, Double)

data GDWhileEvent = GDWhileEvent
    { header_ :: JavaHeader
    , base :: GDStandardEvent.GDStandardEvent
    , whileConditionInstructionList :: IORef (BasicArrayList.BasicArrayList)
    , infiniteLoopWarning :: IORef (Bool)
    , justCreatedByTheUser :: IORef (Bool)
    }

instance JavaNull GDWhileEvent where
    javaNull = javaNullRecord "GDWhileEvent"

instance JavaEquals GDWhileEvent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDWhileEvent where
    (==) = jrecordEquals

instance JavaObjectClass GDWhileEvent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDWhileEvent"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDStandardEvent.GDStandardEvent) a => JavaFieldOf.JFieldOf n GDWhileEvent a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "whileConditionInstructionList" GDWhileEvent a where
    jfieldOf object = object.whileConditionInstructionList

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "infiniteLoopWarning" GDWhileEvent a where
    jfieldOf object = object.infiniteLoopWarning

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "justCreatedByTheUser" GDWhileEvent a where
    jfieldOf object = object.justCreatedByTheUser

newRecord_ :: IO GDWhileEvent
newRecord_ = do
    base <- GDStandardEvent.newRecord_
    let header_ = base.header_
    whileConditionInstructionList <- newIORef javaNull
    infiniteLoopWarning <- newIORef False
    justCreatedByTheUser <- newIORef False
    let this = GDWhileEvent header_ base whileConditionInstructionList infiniteLoopWarning justCreatedByTheUser
    jregisterLevel header_ this
    pure this

initFields_ :: GDWhileEvent -> IO ()
initFields_ this = do
    jset this.whileConditionInstructionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDWhileEvent
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDWhileEvent -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        GDStandardEvent.init_2 this.base (type_) (jsonObject)
        initFields_ this
        pure () -- super(...) is in the record above
        gdProjectStrings <- (GDProjectStrings.getInstance)
        jset (this).justCreatedByTheUser (False)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (gdProjectStrings).iNFINITE_LOOP_WARNING))
        jset (this).infiniteLoopWarning (assignedValue)
        whileConditionJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).wHILE_CONDITIONS))
        size <- (JSONArray.length whileConditionJSONArray)
        nextJSONObject <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject whileConditionJSONArray index)
            jset nextJSONObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).whileConditionInstructionList)) (jio (GDInstruction.new_1 (jget nextJSONObject))))
        pure ()


