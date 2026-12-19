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
module CallStackGDNodeStats where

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
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonSeps -- org.allbinary.string.CommonSeps

default (Int, Int64, Double)

data CallStackGDNodeStats = CallStackGDNodeStats
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , sIZE :: IORef (Int)
    , callStack :: IORef (JavaArray (JavaArray (Int)))
    , total :: IORef (Int)
    }

instance JavaNull CallStackGDNodeStats where
    javaNull = javaNullRecord "CallStackGDNodeStats"

instance JavaEquals CallStackGDNodeStats where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CallStackGDNodeStats where
    (==) = jrecordEquals

instance JavaObjectClass CallStackGDNodeStats where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.CallStackGDNodeStats"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" CallStackGDNodeStats a where
    jfieldOf object = object.logUtil

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sIZE" CallStackGDNodeStats a where
    jfieldOf object = object.sIZE

instance (a ~ (JavaArray (JavaArray (Int)))) => JavaFieldOf.JFieldOf "callStack" CallStackGDNodeStats a where
    jfieldOf object = object.callStack

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "total" CallStackGDNodeStats a where
    jfieldOf object = object.total

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CallStackGDNodeStats
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    sIZE <- newIORef 0
    callStack <- newIORef javaNull
    total <- newIORef 0
    let this = CallStackGDNodeStats header_ logUtil sIZE callStack total
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "push" (\() -> push_impl this)
    jregisterMethod header_ "log" (\() -> log_impl this)
    pure this

initFields_ :: CallStackGDNodeStats -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.sIZE (16)
    jset this.callStack ((jnewArray2 ((jget (this).sIZE)) (6000) 0))
    jset this.total (0)
    pure ()

new_ :: IO CallStackGDNodeStats
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CallStackGDNodeStats -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: CallStackGDNodeStats))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: CallStackGDNodeStats))

reset_impl :: CallStackGDNodeStats -> IO (())
reset_impl this = do
        forM_ [0 .. (jget (this).sIZE) - 1] $ \index2 -> javaIteration (pure ()) $ do
            forM_ [0 .. (jget (this).total) - 1] $ \index -> javaIteration (pure ()) $ do
                jsetIndex ((jindex ((jget (this).callStack)) (index2))) (index) (0)
        jset (this).total (0)
        pure ()


push :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
push object_ a1 a2 = jmethod object_ "push" (\() -> (push_impl (javaCast object_ :: CallStackGDNodeStats))) () a1 a2

push_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
push_super object_ a1 a2 = (push_impl (javaCast object_ :: CallStackGDNodeStats)) a1 a2

push_impl :: CallStackGDNodeStats -> Int -> Int -> IO (())
push_impl this index name = do
        jsetIndex ((jindex ((jget (this).callStack)) (index))) ((jpostIncrement (this).total (+ 1))) (name)
        pure ()


log :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> StringMaker.StringMaker -> o2 -> IO (())
log object_ a1 a2 = jmethod object_ "log" (\() -> (log_impl (javaCast object_ :: CallStackGDNodeStats))) () a1 (jtoObject a2)

log_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> StringMaker.StringMaker -> o2 -> IO (())
log_super object_ a1 a2 = (log_impl (javaCast object_ :: CallStackGDNodeStats)) a1 (jtoObject a2)

log_impl :: CallStackGDNodeStats -> StringMaker.StringMaker -> JavaObject -> IO (())
log_impl this stringBuilder anyTypeObject_ = do
        let anyType = jtoObject anyTypeObject_
        commonStrings <- (CommonStrings.getInstance)
        commonSeps <- (CommonSeps.getInstance)
        Control.Monad.void (StringMaker.delete stringBuilder 0 (jio (StringMaker.length stringBuilder)))
        forM_ [0 .. (jget (this).total) - 1] $ \index2 -> javaIteration (pure ()) $ do
            forM_ [0 .. (jget (this).sIZE) - 1] $ \index -> javaIteration (pure ()) $ do
                when ((Prelude.fromInteger (jnumericInteger (jindex ((jindex ((jget (this).callStack)) (index))) (index2)))) /= 0) $ do
                    Control.Monad.void (StringMaker.appendint stringBuilder index2)
                    Control.Monad.void (StringMaker.append stringBuilder (jget (commonSeps).cOLON))
                    Control.Monad.void (StringMaker.appendint stringBuilder index)
                    Control.Monad.void (StringMaker.append stringBuilder (jget (commonSeps).cOLON))
                    Control.Monad.void (StringMaker.appendint stringBuilder (Prelude.fromInteger (jnumericInteger (jindex ((jindex ((jget (this).callStack)) (index))) (index2)))))
                    Control.Monad.void (StringMaker.append stringBuilder (jget (commonSeps).sEMICOLON))
                    (StringMaker.length stringBuilder) >>= \javaGuardValue_ -> when (javaGuardValue_ > 256) $ do
                        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuilder)) anyType (jget (commonStrings).pROCESS))
                        Control.Monad.void (StringMaker.delete stringBuilder 0 (jio (StringMaker.length stringBuilder)))
        (StringMaker.length stringBuilder) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuilder)) anyType (jget (commonStrings).pROCESS))
        pure ()


