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
module CallCountGDNodeStats where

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
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonSeps -- org.allbinary.string.CommonSeps

default (Int, Int64, Double)

data CallCountGDNodeStats = CallCountGDNodeStats
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , tOTAL_CALLS :: IORef (String)
    , sIZE :: IORef (Int)
    , totalCalls :: IORef (JavaArray (JavaArray (Int64)))
    }

instance JavaNull CallCountGDNodeStats where
    javaNull = javaNullRecord "CallCountGDNodeStats"

instance JavaEquals CallCountGDNodeStats where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CallCountGDNodeStats where
    (==) = jrecordEquals

instance JavaObjectClass CallCountGDNodeStats where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.CallCountGDNodeStats"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" CallCountGDNodeStats a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tOTAL_CALLS" CallCountGDNodeStats a where
    jfieldOf object = object.tOTAL_CALLS

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sIZE" CallCountGDNodeStats a where
    jfieldOf object = object.sIZE

instance (a ~ (JavaArray (JavaArray (Int64)))) => JavaFieldOf.JFieldOf "totalCalls" CallCountGDNodeStats a where
    jfieldOf object = object.totalCalls

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CallCountGDNodeStats
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    tOTAL_CALLS <- newIORef ""
    sIZE <- newIORef 0
    totalCalls <- newIORef javaNull
    let this = CallCountGDNodeStats header_ logUtil tOTAL_CALLS sIZE totalCalls
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "push" (\() -> push_impl this)
    jregisterMethod header_ "log" (\() -> log_impl this)
    pure this

initFields_ :: CallCountGDNodeStats -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.tOTAL_CALLS ("total calls: ")
    jset this.sIZE (16)
    jset this.totalCalls ((jnewArray2 ((jget (this).sIZE)) (15000) 0))
    pure ()

new_ :: IO CallCountGDNodeStats
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CallCountGDNodeStats -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: CallCountGDNodeStats))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: CallCountGDNodeStats))

reset_impl :: CallCountGDNodeStats -> IO (())
reset_impl this = do
        forM_ [0 .. (jget (this).sIZE) - 1] $ \index2 -> javaIteration (pure ()) $ do
            forM_ [0 .. 15000 - 1] $ \index -> javaIteration (pure ()) $ do
                jsetIndex ((jindex ((jget (this).totalCalls)) (index2))) (index) (0)
        pure ()


push :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
push object_ a1 a2 = jmethod object_ "push" (\() -> (push_impl (javaCast object_ :: CallCountGDNodeStats))) () a1 a2

push_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
push_super object_ a1 a2 = (push_impl (javaCast object_ :: CallCountGDNodeStats)) a1 a2

push_impl :: CallCountGDNodeStats -> Int -> Int -> IO (())
push_impl this index name = do
        jsetIndex ((jindex ((jget (this).totalCalls)) (index))) (name) ((jindex ((jindex ((jget (this).totalCalls)) (index))) (name)) + 1)
        pure ()


log :: (JavaObjectClass this_) => this_ -> StringMaker.StringMaker -> IO (())
log object_ a1 = jmethod object_ "log" (\() -> (log_impl (javaCast object_ :: CallCountGDNodeStats))) () a1

log_super :: (JavaObjectClass this_) => this_ -> StringMaker.StringMaker -> IO (())
log_super object_ a1 = (log_impl (javaCast object_ :: CallCountGDNodeStats)) a1

log_impl :: CallCountGDNodeStats -> StringMaker.StringMaker -> IO (())
log_impl this stringBuilder = do
        commonStrings <- (CommonStrings.getInstance)
        commonSeps <- (CommonSeps.getInstance)
        Control.Monad.void (StringMaker.delete stringBuilder 0 (jio (StringMaker.length stringBuilder)))
        Control.Monad.void (StringMaker.append stringBuilder (jget (this).tOTAL_CALLS))
        forM_ [0 .. (jget (this).sIZE) - 1] $ \index -> javaIteration (pure ()) $ do
            forM_ [0 .. 15000 - 1] $ \index2 -> javaIteration (pure ()) $ do
                when ((Prelude.fromInteger (jnumericInteger (jindex ((jindex ((jget (this).totalCalls)) (index))) (index2)))) > 20) $ do
                    Control.Monad.void (StringMaker.appendint stringBuilder index)
                    Control.Monad.void (StringMaker.append stringBuilder (jget (commonSeps).cOLON))
                    Control.Monad.void (StringMaker.appendint stringBuilder index2)
                    Control.Monad.void (StringMaker.append stringBuilder (jget (commonSeps).cOLON))
                    Control.Monad.void (StringMaker.appendlong stringBuilder (Prelude.fromInteger (jnumericInteger (jindex ((jindex ((jget (this).totalCalls)) (index))) (index2)))))
        Control.Monad.void (StringMaker.append stringBuilder (jget (commonSeps).nEW_LINE))
        (StringMaker.length stringBuilder) >>= \javaGuardValue_ -> when (javaGuardValue_ > ((Prelude.length (jget (this).tOTAL_CALLS)) + 1)) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuilder)) this (jget (commonStrings).pROCESS))
        pure ()


