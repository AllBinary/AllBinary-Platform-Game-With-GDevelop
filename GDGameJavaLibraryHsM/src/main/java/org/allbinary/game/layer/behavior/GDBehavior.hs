{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.game.layer.behavior
module GDBehavior where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDBehavior = GDBehavior
    { header_ :: JavaHeader
    }

instance JavaNull GDBehavior where
    javaNull = javaNullRecord "GDBehavior"

instance JavaEquals GDBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.behavior.GDBehavior"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDBehavior
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDBehavior header_
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: GDBehavior -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDBehavior -> IO ()
init_ this = do
    initFields_ this


process :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process object_ a1 a2 a3 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: GDBehavior))) () a1 a2 a3

process_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process_super object_ a1 a2 a3 = (process_impl (javaCast object_ :: GDBehavior)) a1 a2 a3

process_impl :: GDBehavior -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process_impl this gameLayerList index graphics = do
        jpure (False)


