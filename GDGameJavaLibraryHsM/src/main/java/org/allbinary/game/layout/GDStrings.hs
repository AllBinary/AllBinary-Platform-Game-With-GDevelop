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
-- package org.allbinary.game.layout
module GDStrings where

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

data GDStrings = GDStrings
    { header_ :: JavaHeader
    , cANVAS_NEW :: IORef (String)
    , sCENE_NEW :: IORef (String)
    , lONG_RUNNING_WHILE_LOOP :: IORef (String)
    }

instance JavaNull GDStrings where
    javaNull = javaNullRecord "GDStrings"

instance JavaEquals GDStrings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDStrings where
    (==) = jrecordEquals

instance JavaObjectClass GDStrings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDStrings"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cANVAS_NEW" GDStrings a where
    jfieldOf object = object.cANVAS_NEW

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCENE_NEW" GDStrings a where
    jfieldOf object = object.sCENE_NEW

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lONG_RUNNING_WHILE_LOOP" GDStrings a where
    jfieldOf object = object.lONG_RUNNING_WHILE_LOOP

instance_ :: GDStrings
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDStrings
newRecord_ = do
    header_ <- newJavaHeader
    cANVAS_NEW <- newIORef ""
    sCENE_NEW <- newIORef ""
    lONG_RUNNING_WHILE_LOOP <- newIORef ""
    let this = GDStrings header_ cANVAS_NEW sCENE_NEW lONG_RUNNING_WHILE_LOOP
    jregisterLevel header_ this
    pure this

initFields_ :: GDStrings -> IO ()
initFields_ this = do
    jset this.cANVAS_NEW ("Canvas is to new to process this action: ")
    jset this.sCENE_NEW ("Scene is to new to process this action: ")
    jset this.lONG_RUNNING_WHILE_LOOP (" Long Running While Loop: ")
    pure ()

new_ :: IO GDStrings
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDStrings -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDStrings)
getInstance = do
        jpure (GDStrings.instance_)


