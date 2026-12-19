{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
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
-- package org.allbinary.game.layout
module BaseGDNodeStats where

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
import qualified StringMaker -- org.allbinary.logic.string.StringMaker

default (Int, Int64, Double)

data BaseGDNodeStats = BaseGDNodeStats
    { header_ :: JavaHeader
    }

instance JavaNull BaseGDNodeStats where
    javaNull = javaNullRecord "BaseGDNodeStats"

instance JavaEquals BaseGDNodeStats where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BaseGDNodeStats where
    (==) = jrecordEquals

instance JavaObjectClass BaseGDNodeStats where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.BaseGDNodeStats"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO BaseGDNodeStats
newRecord_ = do
    header_ <- newJavaHeader
    let this = BaseGDNodeStats header_
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "push" (\() -> push_impl this)
    jregisterMethod header_ "log" (\() -> log_impl this)
    pure this

initFields_ :: BaseGDNodeStats -> IO ()
initFields_ this = do
    pure ()

new_ :: IO BaseGDNodeStats
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BaseGDNodeStats -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: BaseGDNodeStats))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: BaseGDNodeStats))

reset_impl :: BaseGDNodeStats -> IO (())
reset_impl this = do
        pure ()


push :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
push object_ a1 a2 = jmethod object_ "push" (\() -> (push_impl (javaCast object_ :: BaseGDNodeStats))) () a1 a2

push_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
push_super object_ a1 a2 = (push_impl (javaCast object_ :: BaseGDNodeStats)) a1 a2

push_impl :: BaseGDNodeStats -> Int -> Int -> IO (())
push_impl this index name = do
        pure ()


log :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> StringMaker.StringMaker -> o2 -> IO (())
log object_ a1 a2 = jmethod object_ "log" (\() -> (log_impl (javaCast object_ :: BaseGDNodeStats))) () a1 (jtoObject a2)

log_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> StringMaker.StringMaker -> o2 -> IO (())
log_super object_ a1 a2 = (log_impl (javaCast object_ :: BaseGDNodeStats)) a1 (jtoObject a2)

log_impl :: BaseGDNodeStats -> StringMaker.StringMaker -> JavaObject -> IO (())
log_impl this stringBuilder anyTypeObject_ = do
        let anyType = jtoObject anyTypeObject_
        pure ()


