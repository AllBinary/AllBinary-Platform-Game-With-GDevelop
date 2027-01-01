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
-- package org.allbinary.game.layer.form
module GDFormInputProcessor where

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
import qualified GDForm -- same package or java.lang
import qualified GDFormInput -- same package or java.lang

default (Int, Int64, Double)

data GDFormInputProcessor = GDFormInputProcessor
    { header_ :: JavaHeader
    }

instance JavaNull GDFormInputProcessor where
    javaNull = javaNullRecord "GDFormInputProcessor"

instance JavaEquals GDFormInputProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDFormInputProcessor where
    (==) = jrecordEquals

instance JavaObjectClass GDFormInputProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.form.GDFormInputProcessor"

instance_ :: GDFormInputProcessor
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

gdForm :: GDForm.GDForm
{-# NOINLINE gdForm #-}
gdForm = unsafePerformIO ((GDForm.new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDFormInputProcessor
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDFormInputProcessor header_
    jregisterLevel header_ this
    jregisterMethod header_ "append" (\() -> append_impl this)
    jregisterMethod header_ "open" (\() -> open_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    pure this

initFields_ :: GDFormInputProcessor -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDFormInputProcessor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDFormInputProcessor -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDFormInputProcessor)
getInstance = do
        jpure (GDFormInputProcessor.instance_)


append :: (JavaObjectClass this_) => this_ -> GDFormInput.GDFormInput -> IO (())
append object_ a1 = jmethod object_ "append" (\() -> (append_impl (javaCast object_ :: GDFormInputProcessor))) () a1

append_super :: (JavaObjectClass this_) => this_ -> GDFormInput.GDFormInput -> IO (())
append_super object_ a1 = (append_impl (javaCast object_ :: GDFormInputProcessor)) a1

append_impl :: GDFormInputProcessor -> GDFormInput.GDFormInput -> IO (())
append_impl this gdFormInput = do
        pure ()


open :: (JavaObjectClass this_) => this_ -> IO (())
open object_ = jmethod object_ "open" (\() -> (open_impl (javaCast object_ :: GDFormInputProcessor))) ()

open_super :: (JavaObjectClass this_) => this_ -> IO (())
open_super object_ = (open_impl (javaCast object_ :: GDFormInputProcessor))

open_impl :: GDFormInputProcessor -> IO (())
open_impl this = do
        pure ()


close :: (JavaObjectClass this_) => this_ -> IO (())
close object_ = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: GDFormInputProcessor))) ()

close_super :: (JavaObjectClass this_) => this_ -> IO (())
close_super object_ = (close_impl (javaCast object_ :: GDFormInputProcessor))

close_impl :: GDFormInputProcessor -> IO (())
close_impl this = do
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDFormInputProcessor))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDFormInputProcessor))

reset_impl :: GDFormInputProcessor -> IO (())
reset_impl this = do
        pure ()


