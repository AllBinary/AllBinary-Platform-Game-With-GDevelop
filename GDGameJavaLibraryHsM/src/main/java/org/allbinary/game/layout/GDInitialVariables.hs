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
module GDInitialVariables where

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

data GDInitialVariables = GDInitialVariables
    { header_ :: JavaHeader
    }

instance JavaNull GDInitialVariables where
    javaNull = javaNullRecord "GDInitialVariables"

instance JavaEquals GDInitialVariables where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDInitialVariables where
    (==) = jrecordEquals

instance JavaObjectClass GDInitialVariables where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDInitialVariables"

instance_ :: GDInitialVariables
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDInitialVariables
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDInitialVariables header_
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    pure this

initFields_ :: GDInitialVariables -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDInitialVariables
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDInitialVariables -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDInitialVariables)
getInstance = do
        jpure (GDInitialVariables.instance_)


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDInitialVariables))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDInitialVariables))

reset_impl :: GDInitialVariables -> IO (())
reset_impl this = do
        pure ()


