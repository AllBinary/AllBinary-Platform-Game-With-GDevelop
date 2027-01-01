{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.game.canvas
module GDVariableNames where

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
import qualified Any -- same package or java.lang

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data GDVariableNames = GDVariableNames
    { header_ :: JavaHeader
    }

instance JavaNull GDVariableNames where
    javaNull = javaNullRecord "GDVariableNames"

instance JavaEquals GDVariableNames where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDVariableNames where
    (==) = jrecordEquals

instance JavaObjectClass GDVariableNames where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDVariableNames"

fromHeader_ :: JavaHeader -> GDVariableNames
fromHeader_ header = GDVariableNames header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (GDVariableNames header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


getVariableByName :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
getVariableByName object_ a1 = jmethod object_ "getVariableByName" (\() -> (getVariableByName_impl (javaCast object_ :: GDVariableNames))) () a1

getVariableByName_super :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
getVariableByName_super object_ a1 = (getVariableByName_impl (javaCast object_ :: GDVariableNames)) a1

getVariableByName_impl :: GDVariableNames -> String -> IO (Any.Any)
getVariableByName_impl this !name = javaAbstractMethod "getVariableByName"


setVariableByName :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (Bool)
setVariableByName object_ a1 a2 = jmethod object_ "setVariableByName" (\() -> (setVariableByName_impl (javaCast object_ :: GDVariableNames))) () a1 (jtoObject a2)

setVariableByName_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (Bool)
setVariableByName_super object_ a1 a2 = (setVariableByName_impl (javaCast object_ :: GDVariableNames)) a1 (jtoObject a2)

setVariableByName_impl :: GDVariableNames -> String -> JavaObject -> IO (Bool)
setVariableByName_impl this !name valueObject_ = javaAbstractMethod "setVariableByName"


