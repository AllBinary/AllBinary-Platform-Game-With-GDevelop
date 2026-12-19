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
module GDNodes where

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
import qualified GDNode -- same package or java.lang
import qualified Runnable -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified NullRunnable -- org.allbinary.thread.NullRunnable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data GDNodes = GDNodes
    { header_ :: JavaHeader
    , runnableList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDNodes where
    javaNull = javaNullRecord "GDNodes"

instance JavaEquals GDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDNodes"

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "runnableList" GDNodes a where
    jfieldOf object = object.runnableList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDNodes
newRecord_ = do
    header_ <- newJavaHeader
    runnableList <- newIORef javaNull
    let this = GDNodes header_ runnableList
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    pure this

initFields_ :: GDNodes -> IO ()
initFields_ this = do
    jset this.runnableList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_ :: IO GDNodes
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDNodes -> IO ()
init_ this = do
    initFields_ this


process :: (JavaObjectClass this_) => this_ -> IO (())
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: GDNodes))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (())
process_super object_ = (process_impl (javaCast object_ :: GDNodes))

process_impl :: GDNodes -> IO (())
process_impl this = do
        gdNode <- newIORef =<< jpure (javaNull)
        size2 <- (BasicArrayList.size ((jget (this).runnableList)))
        forM_ [0 .. size2 - 1] $ \index -> javaIteration (pure ()) $ do
            jset gdNode ((javaCast (jio (BasicArrayList.get ((jget (this).runnableList)) index)) :: GDNode.GDNode))
            Control.Monad.void (Runnable.run ((jget ((jget gdNode)).currentRunnable)))
        pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDNodes))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDNodes))

clear_impl :: GDNodes -> IO (())
clear_impl this = do
        gdNode <- newIORef =<< jpure (javaNull)
        size2 <- (BasicArrayList.size ((jget (this).runnableList)))
        forM_ [0 .. size2 - 1] $ \index -> javaIteration (pure ()) $ do
            jset gdNode ((javaCast (jio (BasicArrayList.get ((jget (this).runnableList)) index)) :: GDNode.GDNode))
            assignedValue <- (fmap javaCast (NullRunnable.getInstance))
            jset ((jget gdNode)).currentRunnable (assignedValue)
        pure ()


