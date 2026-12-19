{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.graphics.threed.min3d
module PlatformAppShaderResources where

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

data PlatformAppShaderResources = PlatformAppShaderResources
    { header_ :: JavaHeader
    }

instance JavaNull PlatformAppShaderResources where
    javaNull = javaNullRecord "PlatformAppShaderResources"

instance JavaEquals PlatformAppShaderResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PlatformAppShaderResources where
    (==) = jrecordEquals

instance JavaObjectClass PlatformAppShaderResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.threed.min3d.PlatformAppShaderResources"

instance_ :: PlatformAppShaderResources
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PlatformAppShaderResources
newRecord_ = do
    header_ <- newJavaHeader
    let this = PlatformAppShaderResources header_
    jregisterLevel header_ this
    jregisterMethod header_ "add" (\() -> add_impl this)
    pure this

initFields_ :: PlatformAppShaderResources -> IO ()
initFields_ this = do
    pure ()

new_ :: IO PlatformAppShaderResources
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PlatformAppShaderResources -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (PlatformAppShaderResources)
getInstance = do
        jpure (PlatformAppShaderResources.instance_)


add :: (JavaObjectClass this_) => this_ -> IO (())
add object_ = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: PlatformAppShaderResources))) ()

add_super :: (JavaObjectClass this_) => this_ -> IO (())
add_super object_ = (add_impl (javaCast object_ :: PlatformAppShaderResources))

add_impl :: PlatformAppShaderResources -> IO (())
add_impl this = do
        pure ()


