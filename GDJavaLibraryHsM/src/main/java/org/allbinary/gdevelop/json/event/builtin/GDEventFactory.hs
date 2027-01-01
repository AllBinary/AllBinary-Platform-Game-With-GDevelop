{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDEventFactory where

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
import qualified GDEventTypeFactory -- same package or java.lang
import qualified GDWhileEvent -- same package or java.lang
import qualified GDStandardEvent -- same package or java.lang
import qualified GDRepeatEvent -- same package or java.lang
import qualified GDLinkEvent -- same package or java.lang
import qualified GDGroupEvent -- same package or java.lang
import qualified GDForEachChildVariableEvent -- same package or java.lang
import qualified GDForEachEvent -- same package or java.lang
import qualified GDCommentEvent -- same package or java.lang
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified GDEvent -- org.allbinary.gdevelop.json.event.GDEvent
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDEventFactory = GDEventFactory
    { header_ :: JavaHeader
    }

instance JavaNull GDEventFactory where
    javaNull = javaNullRecord "GDEventFactory"

instance JavaEquals GDEventFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDEventFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDEventFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDEventFactory"

instance_ :: GDEventFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDEventFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDEventFactory header_
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -> create_impl this)
    pure this

initFields_ :: GDEventFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDEventFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDEventFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDEventFactory)
getInstance = do
        jpure (GDEventFactory.instance_)


create :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (GDEvent.GDEvent)
create object_ a1 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: GDEventFactory))) () a1

create_super :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (GDEvent.GDEvent)
create_super object_ a1 = (create_impl (javaCast object_ :: GDEventFactory)) a1

create_impl :: GDEventFactory -> JSONObject.JSONObject -> IO (GDEvent.GDEvent)
create_impl this jsonObject = do
    javaCatchReturn $ do
        gdProjectStrings <- (GDProjectStrings.getInstance)
        eventTypeFactory <- (GDEventTypeFactory.getInstance)
        type_ <- newIORef =<< (JSONObject.getString jsonObject (jget (gdProjectStrings).tYPE))
        when ("BuiltinCommonInstructions::JsCode" == (jget type_)) $ do
            javaReturn =<< (GDEvent.new_2 (jget type_) jsonObject)
        assignedValue <- (GDEventTypeFactory.get eventTypeFactory (jget type_))
        jset type_ (assignedValue)
        readIORef type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (eventTypeFactory).cOMMENT)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDEvent.GDEvent) (GDCommentEvent.new_2 (jget type_) jsonObject))
        else readIORef type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (eventTypeFactory).fOR_EACH)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDEvent.GDEvent) (GDForEachEvent.new_2 (jget type_) jsonObject))
        else readIORef type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (eventTypeFactory).fOR_EACH_CHILD)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDEvent.GDEvent) (GDForEachChildVariableEvent.new_2 (jget type_) jsonObject))
        else readIORef type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (eventTypeFactory).gROUP)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDEvent.GDEvent) (GDGroupEvent.new_2 (jget type_) jsonObject))
        else readIORef type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (eventTypeFactory).lINK)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDEvent.GDEvent) (GDLinkEvent.new_2 (jget type_) jsonObject))
        else readIORef type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (eventTypeFactory).rEPEAT)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDEvent.GDEvent) (GDRepeatEvent.new_2 (jget type_) jsonObject))
        else readIORef type_ >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget (eventTypeFactory).sTANDARD)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDEvent.GDEvent) (GDStandardEvent.new_2 (jget type_) jsonObject))
        else readIORef type_ >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget (eventTypeFactory).wHILE)) $ do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDEvent.GDEvent) (GDWhileEvent.new_2 (jget type_) jsonObject))
        jpure (GDEvent.nULL_GDEVENT)


