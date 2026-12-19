{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDLinkEvent (module GDLinkEvent, module GDEvent) where

import GDEvent hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, logUtil, target, includeConfig, eventsGroupName, includeStart, includeEnd, linkWasInvalid)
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
import qualified GDIncludeConfigFactory -- same package or java.lang
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified GDEvent -- org.allbinary.gdevelop.json.event.GDEvent
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDLinkEvent = GDLinkEvent
    { header_ :: JavaHeader
    , base :: GDEvent.GDEvent
    , logUtil :: IORef (LogUtil.LogUtil)
    , target :: IORef (String)
    , includeConfig :: IORef (Int)
    , eventsGroupName :: IORef (String)
    , includeStart :: IORef (Int)
    , includeEnd :: IORef (Int)
    , linkWasInvalid :: IORef (Bool)
    }

instance JavaNull GDLinkEvent where
    javaNull = javaNullRecord "GDLinkEvent"

instance JavaEquals GDLinkEvent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDLinkEvent where
    (==) = jrecordEquals

instance JavaObjectClass GDLinkEvent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDLinkEvent"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDEvent.GDEvent) a => JavaFieldOf.JFieldOf n GDLinkEvent a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDLinkEvent a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "target" GDLinkEvent a where
    jfieldOf object = object.target

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "includeConfig" GDLinkEvent a where
    jfieldOf object = object.includeConfig

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eventsGroupName" GDLinkEvent a where
    jfieldOf object = object.eventsGroupName

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "includeStart" GDLinkEvent a where
    jfieldOf object = object.includeStart

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "includeEnd" GDLinkEvent a where
    jfieldOf object = object.includeEnd

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "linkWasInvalid" GDLinkEvent a where
    jfieldOf object = object.linkWasInvalid

newRecord_ :: IO GDLinkEvent
newRecord_ = do
    base <- GDEvent.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    target <- newIORef ""
    includeConfig <- newIORef 0
    eventsGroupName <- newIORef ""
    includeStart <- newIORef 0
    includeEnd <- newIORef 0
    linkWasInvalid <- newIORef False
    let this = GDLinkEvent header_ base logUtil target includeConfig eventsGroupName includeStart includeEnd linkWasInvalid
    jregisterLevel header_ this
    pure this

initFields_ :: GDLinkEvent -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDLinkEvent
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDLinkEvent -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        GDEvent.init_2 this.base (type_) (jsonObject)
        initFields_ this
        pure () -- super(...) is in the record above
        gdProjectStrings <- (GDProjectStrings.getInstance)
        includeConfigFactory <- (GDIncludeConfigFactory.getInstance)
        includeJSONObject <- (JSONObject.getJSONObject jsonObject (jget (gdProjectStrings).iNCLUDE))
        assignedValue <- (JSONObject.getInt includeJSONObject (jget (gdProjectStrings).iNCLUDE_CONFIG))
        jset (this).includeConfig (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (gdProjectStrings).tARGET))
        jset (this).target (assignedValue)
        readIORef (this).includeConfig >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (includeConfigFactory).iNCLUDE_ALL)) then do
            jset (this).eventsGroupName ((jget ((jio (StringUtil.getInstance))).nULL_STRING))
        else readIORef (this).includeConfig >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (includeConfigFactory).iNCLUDE_EVENTS_GROUP)) then do
            assignedValue <- (JSONObject.getString includeJSONObject (jget (gdProjectStrings).eVENTS_GROUP))
            jset (this).eventsGroupName (assignedValue)
        else do
            jset (this).eventsGroupName ((jget ((jio (StringUtil.getInstance))).nULL_STRING))
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).cONSTRUCTOR) (JavaException "Exception" ""))
        jset (this).includeStart (0)
        jset (this).includeEnd (0)
        jset (this).linkWasInvalid (False)
        pure ()


