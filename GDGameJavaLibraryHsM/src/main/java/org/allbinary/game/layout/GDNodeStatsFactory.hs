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
module GDNodeStatsFactory (module GDNodeStatsFactory, module BaseGDNodeStats) where

import BaseGDNodeStats hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, reset, reset_super, reset_impl, push, push_super, push_impl, log, log_super, log_impl, instance_, callCountGDNodeStats, callStackGDNodeStats)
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
import qualified CallCountGDNodeStats -- same package or java.lang
import qualified CallStackGDNodeStats -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified BaseGDNodeStats

default (Int, Int64, Double)

data GDNodeStatsFactory = GDNodeStatsFactory
    { header_ :: JavaHeader
    , base :: BaseGDNodeStats.BaseGDNodeStats
    , callCountGDNodeStats :: IORef (CallCountGDNodeStats.CallCountGDNodeStats)
    , callStackGDNodeStats :: IORef (CallStackGDNodeStats.CallStackGDNodeStats)
    }

instance JavaNull GDNodeStatsFactory where
    javaNull = javaNullRecord "GDNodeStatsFactory"

instance JavaEquals GDNodeStatsFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDNodeStatsFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDNodeStatsFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDNodeStatsFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseGDNodeStats.BaseGDNodeStats) a => JavaFieldOf.JFieldOf n GDNodeStatsFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (CallCountGDNodeStats.CallCountGDNodeStats)) => JavaFieldOf.JFieldOf "callCountGDNodeStats" GDNodeStatsFactory a where
    jfieldOf object = object.callCountGDNodeStats

instance (a ~ (CallStackGDNodeStats.CallStackGDNodeStats)) => JavaFieldOf.JFieldOf "callStackGDNodeStats" GDNodeStatsFactory a where
    jfieldOf object = object.callStackGDNodeStats

instance_ :: BaseGDNodeStats.BaseGDNodeStats
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((BaseGDNodeStats.new_))

newRecord_ :: IO GDNodeStatsFactory
newRecord_ = do
    base <- BaseGDNodeStats.newRecord_
    let header_ = base.header_
    callCountGDNodeStats <- newIORef javaNull
    callStackGDNodeStats <- newIORef javaNull
    let this = GDNodeStatsFactory header_ base callCountGDNodeStats callStackGDNodeStats
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "push" (\() -> push_impl this)
    jregisterMethod header_ "log" (\() -> log_impl this)
    pure this

initFields_ :: GDNodeStatsFactory -> IO ()
initFields_ this = do
    jset this.callCountGDNodeStats =<< (CallCountGDNodeStats.new_)
    jset this.callStackGDNodeStats =<< (CallStackGDNodeStats.new_)
    pure ()

new_ :: IO GDNodeStatsFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDNodeStatsFactory -> IO ()
init_ this = do
    BaseGDNodeStats.init_ this.base
    initFields_ this


getInstance :: IO (BaseGDNodeStats.BaseGDNodeStats)
getInstance = do
        jpure (GDNodeStatsFactory.instance_)


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDNodeStatsFactory))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDNodeStatsFactory))

reset_impl :: GDNodeStatsFactory -> IO (())
reset_impl this = do
        Control.Monad.void (CallCountGDNodeStats.reset ((jget (this).callCountGDNodeStats)))
        Control.Monad.void (CallStackGDNodeStats.reset ((jget (this).callStackGDNodeStats)))
        pure ()


push :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
push object_ a1 a2 = jmethod object_ "push" (\() -> (push_impl (javaCast object_ :: GDNodeStatsFactory))) () a1 a2

push_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
push_super object_ a1 a2 = (push_impl (javaCast object_ :: GDNodeStatsFactory)) a1 a2

push_impl :: GDNodeStatsFactory -> Int -> Int -> IO (())
push_impl this index name = do
        Control.Monad.void (CallCountGDNodeStats.push ((jget (this).callCountGDNodeStats)) index name)
        Control.Monad.void (CallStackGDNodeStats.push ((jget (this).callStackGDNodeStats)) index name)
        pure ()


log :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> StringMaker.StringMaker -> o2 -> IO (())
log object_ a1 a2 = jmethod object_ "log" (\() -> (log_impl (javaCast object_ :: GDNodeStatsFactory))) () a1 (jtoObject a2)

log_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> StringMaker.StringMaker -> o2 -> IO (())
log_super object_ a1 a2 = (log_impl (javaCast object_ :: GDNodeStatsFactory)) a1 (jtoObject a2)

log_impl :: GDNodeStatsFactory -> StringMaker.StringMaker -> JavaObject -> IO (())
log_impl this stringBuilder anyTypeObject_ = do
        let anyType = jtoObject anyTypeObject_
        Control.Monad.void (CallCountGDNodeStats.log ((jget (this).callCountGDNodeStats)) stringBuilder)
        Control.Monad.void (CallStackGDNodeStats.log ((jget (this).callStackGDNodeStats)) stringBuilder anyType)
        pure ()


