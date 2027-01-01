{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
module GDEventTypeFactory where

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
import qualified StringUtil -- org.allbinary.logic.string.StringUtil

default (Int, Int64, Double)

data GDEventTypeFactory = GDEventTypeFactory
    { header_ :: JavaHeader
    , cOMMENT :: IORef (String)
    , fOR_EACH :: IORef (String)
    , fOR_EACH_CHILD :: IORef (String)
    , gROUP :: IORef (String)
    , lINK :: IORef (String)
    , rEPEAT :: IORef (String)
    , sTANDARD :: IORef (String)
    , wHILE :: IORef (String)
    }

instance JavaNull GDEventTypeFactory where
    javaNull = javaNullRecord "GDEventTypeFactory"

instance JavaEquals GDEventTypeFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDEventTypeFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDEventTypeFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOMMENT" GDEventTypeFactory a where
    jfieldOf object = object.cOMMENT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fOR_EACH" GDEventTypeFactory a where
    jfieldOf object = object.fOR_EACH

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fOR_EACH_CHILD" GDEventTypeFactory a where
    jfieldOf object = object.fOR_EACH_CHILD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gROUP" GDEventTypeFactory a where
    jfieldOf object = object.gROUP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lINK" GDEventTypeFactory a where
    jfieldOf object = object.lINK

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rEPEAT" GDEventTypeFactory a where
    jfieldOf object = object.rEPEAT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTANDARD" GDEventTypeFactory a where
    jfieldOf object = object.sTANDARD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wHILE" GDEventTypeFactory a where
    jfieldOf object = object.wHILE

instance_ :: GDEventTypeFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDEventTypeFactory
newRecord_ = do
    header_ <- newJavaHeader
    cOMMENT <- newIORef ""
    fOR_EACH <- newIORef ""
    fOR_EACH_CHILD <- newIORef ""
    gROUP <- newIORef ""
    lINK <- newIORef ""
    rEPEAT <- newIORef ""
    sTANDARD <- newIORef ""
    wHILE <- newIORef ""
    let this = GDEventTypeFactory header_ cOMMENT fOR_EACH fOR_EACH_CHILD gROUP lINK rEPEAT sTANDARD wHILE
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -> get_impl this)
    pure this

initFields_ :: GDEventTypeFactory -> IO ()
initFields_ this = do
    jset this.cOMMENT ("BuiltinCommonInstructions::Comment")
    jset this.fOR_EACH ("BuiltinCommonInstructions::ForEach")
    jset this.fOR_EACH_CHILD ("BuiltinCommonInstructions::ForEachChild")
    jset this.gROUP ("BuiltinCommonInstructions::Group")
    jset this.lINK ("BuiltinCommonInstructions::Link")
    jset this.rEPEAT ("BuiltinCommonInstructions::Repeat")
    jset this.sTANDARD ("BuiltinCommonInstructions::Standard")
    jset this.wHILE ("BuiltinCommonInstructions::While")
    pure ()

new_ :: IO GDEventTypeFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDEventTypeFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDEventTypeFactory)
getInstance = do
        jpure (GDEventTypeFactory.instance_)


get :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get object_ a1 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GDEventTypeFactory))) () a1

get_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get_super object_ a1 = (get_impl (javaCast object_ :: GDEventTypeFactory)) a1

get_impl :: GDEventTypeFactory -> String -> IO (String)
get_impl this !type_ = do
    javaCatchReturn $ do
        if ((Prelude.fromEnum (Prelude.compare type_ (jget (this).cOMMENT)) - 1) == 0) then do
            javaReturn ((jget (this).cOMMENT))
        else if ((Prelude.fromEnum (Prelude.compare type_ (jget (this).fOR_EACH)) - 1) == 0) then do
            javaReturn ((jget (this).fOR_EACH))
        else if (((jget (this).fOR_EACH_CHILD) == type_) || ("BuiltinCommonInstructions::ForEachChildVariable" == type_)) then do
            javaReturn ((jget (this).fOR_EACH_CHILD))
        else if ((Prelude.fromEnum (Prelude.compare type_ (jget (this).gROUP)) - 1) == 0) then do
            javaReturn ((jget (this).gROUP))
        else if ((Prelude.fromEnum (Prelude.compare type_ (jget (this).lINK)) - 1) == 0) then do
            javaReturn ((jget (this).lINK))
        else if ((Prelude.fromEnum (Prelude.compare type_ (jget (this).rEPEAT)) - 1) == 0) then do
            javaReturn ((jget (this).rEPEAT))
        else if ((Prelude.fromEnum (Prelude.compare type_ (jget (this).sTANDARD)) - 1) == 0) then do
            javaReturn ((jget (this).sTANDARD))
        else when ((Prelude.fromEnum (Prelude.compare type_ (jget (this).wHILE)) - 1) == 0) $ do
            javaReturn ((jget (this).wHILE))
        hoisted_N66596 <- (StringUtil.getInstance)
        jpure ((jget (hoisted_N66596).nULL_STRING))


