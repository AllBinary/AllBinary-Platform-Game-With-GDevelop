{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDTypeFactory where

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

data GDTypeFactory = GDTypeFactory
    { header_ :: JavaHeader
    , sTRING :: IORef (String)
    , nUMBER :: IORef (String)
    , bOOLEAN :: IORef (String)
    , sTRUCTURE :: IORef (String)
    , aRRAY :: IORef (String)
    }

instance JavaNull GDTypeFactory where
    javaNull = javaNullRecord "GDTypeFactory"

instance JavaEquals GDTypeFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTypeFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDTypeFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDTypeFactory"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTRING" GDTypeFactory a where
    jfieldOf object = object.sTRING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nUMBER" GDTypeFactory a where
    jfieldOf object = object.nUMBER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bOOLEAN" GDTypeFactory a where
    jfieldOf object = object.bOOLEAN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTRUCTURE" GDTypeFactory a where
    jfieldOf object = object.sTRUCTURE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aRRAY" GDTypeFactory a where
    jfieldOf object = object.aRRAY

instance_ :: GDTypeFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTypeFactory
newRecord_ = do
    header_ <- newJavaHeader
    sTRING <- newIORef ""
    nUMBER <- newIORef ""
    bOOLEAN <- newIORef ""
    sTRUCTURE <- newIORef ""
    aRRAY <- newIORef ""
    let this = GDTypeFactory header_ sTRING nUMBER bOOLEAN sTRUCTURE aRRAY
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "isPrimitive" (\() -> isPrimitive_impl this)
    pure this

initFields_ :: GDTypeFactory -> IO ()
initFields_ this = do
    jset this.sTRING ("String")
    jset this.nUMBER ("Number")
    jset this.bOOLEAN ("Boolean")
    jset this.sTRUCTURE ("Structure")
    jset this.aRRAY ("Array")
    pure ()

new_ :: IO GDTypeFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDTypeFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDTypeFactory)
getInstance = do
        jpure (GDTypeFactory.instance_)


get :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get object_ a1 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GDTypeFactory))) () a1

get_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get_super object_ a1 = (get_impl (javaCast object_ :: GDTypeFactory)) a1

get_impl :: GDTypeFactory -> String -> IO (String)
get_impl this type_ = do
    javaCatchReturn $ do
        if ((Prelude.fromEnum (Prelude.compare (jget (this).sTRING) type_) - 1) == 0) then do
            javaReturn ((jget (this).sTRING))
        else if ((Prelude.fromEnum (Prelude.compare (jget (this).nUMBER) type_) - 1) == 0) then do
            javaReturn ((jget (this).nUMBER))
        else if ((Prelude.fromEnum (Prelude.compare (jget (this).bOOLEAN) type_) - 1) == 0) then do
            javaReturn ((jget (this).bOOLEAN))
        else if ((Prelude.fromEnum (Prelude.compare (jget (this).sTRUCTURE) type_) - 1) == 0) then do
            javaReturn ((jget (this).sTRUCTURE))
        else when ((Prelude.fromEnum (Prelude.compare (jget (this).aRRAY) type_) - 1) == 0) $ do
            javaReturn ((jget (this).aRRAY))
        jpure ((jget ((jio (StringUtil.getInstance))).nULL_STRING))


isPrimitive :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isPrimitive object_ a1 = jmethod object_ "isPrimitive" (\() -> (isPrimitive_impl (javaCast object_ :: GDTypeFactory))) () a1

isPrimitive_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isPrimitive_super object_ a1 = (isPrimitive_impl (javaCast object_ :: GDTypeFactory)) a1

isPrimitive_impl :: GDTypeFactory -> String -> IO (Bool)
isPrimitive_impl this type_ = do
    javaCatchReturn $ do
        readIORef (this).sTRING >>= \javaGuardValue_ -> if (javaGuardValue_ == type_) then do
            javaReturn (True :: Bool)
        else readIORef (this).nUMBER >>= \javaGuardValue_ -> if (javaGuardValue_ == type_) then do
            javaReturn (True :: Bool)
        else readIORef (this).bOOLEAN >>= \javaGuardValue_ -> when (javaGuardValue_ == type_) $ do
            javaReturn (True :: Bool)
        jpure (False)


