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
-- package org.allbinary.game.resource
module GDGameJ2MEResourceInitialization (module GDGameJ2MEResourceInitialization, module GDGameResourceInitialization) where

import GDGameResourceInitialization hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl)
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
import qualified GDGameResourceInitialization -- org.allbinary.game.init.GDGameResourceInitialization

default (Int, Int64, Double)

data GDGameJ2MEResourceInitialization = GDGameJ2MEResourceInitialization
    { header_ :: JavaHeader
    , base :: GDGameResourceInitialization.GDGameResourceInitialization
    }

instance JavaNull GDGameJ2MEResourceInitialization where
    javaNull = javaNullRecord "GDGameJ2MEResourceInitialization"

instance JavaEquals GDGameJ2MEResourceInitialization where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameJ2MEResourceInitialization where
    (==) = jrecordEquals

instance JavaObjectClass GDGameJ2MEResourceInitialization where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.resource.GDGameJ2MEResourceInitialization"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDGameResourceInitialization.GDGameResourceInitialization) a => JavaFieldOf.JFieldOf n GDGameJ2MEResourceInitialization a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO GDGameJ2MEResourceInitialization
newRecord_ = do
    base <- GDGameResourceInitialization.newRecord_
    let header_ = base.header_
    let this = GDGameJ2MEResourceInitialization header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    pure this

initFields_ :: GDGameJ2MEResourceInitialization -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDGameJ2MEResourceInitialization
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameJ2MEResourceInitialization -> IO ()
init_ this = do
    GDGameResourceInitialization.init_ this.base
    initFields_ this


-- throws Exception
init :: (JavaObjectClass this_) => this_ -> IO (())
init object_ = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDGameJ2MEResourceInitialization))) ()

init_super :: (JavaObjectClass this_) => this_ -> IO (())
init_super object_ = (init_impl (javaCast object_ :: GDGameJ2MEResourceInitialization))

init_impl :: GDGameJ2MEResourceInitialization -> IO (())
init_impl this = do
        Control.Monad.void (GDGameResourceInitialization.init_super this.base)
        pure ()


