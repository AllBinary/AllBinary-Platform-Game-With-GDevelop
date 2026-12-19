{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.configuration.persistance
module GDStructure where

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

default (Int, Int64, Double)

data GDStructure = GDStructure
    { header_ :: JavaHeader
    , size :: IORef (Int)
    }

instance JavaNull GDStructure where
    javaNull = javaNullRecord "GDStructure"

instance JavaEquals GDStructure where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDStructure where
    (==) = jrecordEquals

instance JavaObjectClass GDStructure where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.configuration.persistance.GDStructure"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "size" GDStructure a where
    jfieldOf object = object.size

instance_ :: GDStructure
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDStructure
newRecord_ = do
    header_ <- newJavaHeader
    size <- newIORef 0
    let this = GDStructure header_ size
    jregisterLevel header_ this
    jregisterMethod header_ "getJSONType" (\() -> getJSONType_impl this)
    jregisterMethod header_ "toJSONAsString" (\() -> toJSONAsString_impl this)
    pure this

initFields_ :: GDStructure -> IO ()
initFields_ this = do
    jset this.size ((Prelude.negate 1))
    pure ()

new_ :: IO GDStructure
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDStructure -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDStructure)
getInstance = do
        jpure (GDStructure.instance_)


getJSONType :: (JavaObjectClass this_) => this_ -> IO (Int)
getJSONType object_ = jmethod object_ "getJSONType" (\() -> (getJSONType_impl (javaCast object_ :: GDStructure))) ()

getJSONType_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getJSONType_super object_ = (getJSONType_impl (javaCast object_ :: GDStructure))

getJSONType_impl :: GDStructure -> IO (Int)
getJSONType_impl this = do
        javaThrow ((JavaException "RuntimeException" ""))


toJSONAsString :: (JavaObjectClass this_) => this_ -> IO (String)
toJSONAsString object_ = jmethod object_ "toJSONAsString" (\() -> (toJSONAsString_impl (javaCast object_ :: GDStructure))) ()

toJSONAsString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toJSONAsString_super object_ = (toJSONAsString_impl (javaCast object_ :: GDStructure))

toJSONAsString_impl :: GDStructure -> IO (String)
toJSONAsString_impl this = do
        javaThrow ((JavaException "RuntimeException" ""))


