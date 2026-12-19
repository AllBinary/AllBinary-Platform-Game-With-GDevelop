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
-- package org.microemu.app
module NativeBareMain where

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
import qualified BareMain -- same package or java.lang

default (Int, Int64, Double)

data NativeBareMain = NativeBareMain
    { header_ :: JavaHeader
    }

instance JavaNull NativeBareMain where
    javaNull = javaNullRecord "NativeBareMain"

instance JavaEquals NativeBareMain where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NativeBareMain where
    (==) = jrecordEquals

instance JavaObjectClass NativeBareMain where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.microemu.app.NativeBareMain"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO NativeBareMain
newRecord_ = do
    header_ <- newJavaHeader
    let this = NativeBareMain header_
    jregisterLevel header_ this
    pure this

initFields_ :: NativeBareMain -> IO ()
initFields_ this = do
    pure ()

new_ :: IO NativeBareMain
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NativeBareMain -> IO ()
init_ this = do
    initFields_ this


main :: JavaArray (String) -> IO (())
main args = do
        Control.Monad.void (BareMain.main2_j7 args "GDGameDesktopMIDlet" "/gd_icon.ico" 1280 720 False False)
        pure ()


