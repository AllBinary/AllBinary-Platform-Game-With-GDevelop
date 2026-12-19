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
-- package org.allbinary.game.init
module GDGameStaticInitializer (module GDGameStaticInitializer, module CommonGameInitialization) where

import CommonGameInitialization hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, initGame, initGame_super, initGame_impl)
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
import qualified BaseGameInitialization -- same package or java.lang
import qualified ResourceInitialization -- org.allbinary.game.resource.ResourceInitialization
import qualified CommonGameInitialization

default (Int, Int64, Double)

data GDGameStaticInitializer = GDGameStaticInitializer
    { header_ :: JavaHeader
    , base :: CommonGameInitialization.CommonGameInitialization
    }

instance JavaNull GDGameStaticInitializer where
    javaNull = javaNullRecord "GDGameStaticInitializer"

instance JavaEquals GDGameStaticInitializer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameStaticInitializer where
    (==) = jrecordEquals

instance JavaObjectClass GDGameStaticInitializer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDGameStaticInitializer"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CommonGameInitialization.CommonGameInitialization) a => JavaFieldOf.JFieldOf n GDGameStaticInitializer a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO GDGameStaticInitializer
newRecord_ = do
    base <- CommonGameInitialization.newRecord_
    let header_ = base.header_
    let this = GDGameStaticInitializer header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "initGame" (\() -> initGame_impl this)
    pure this

initFields_ :: GDGameStaticInitializer -> IO ()
initFields_ this = do
    pure ()

new_2 :: JavaArray (ResourceInitialization.ResourceInitialization) -> Int -> IO GDGameStaticInitializer
new_2 resourceInitializationArray portion = do
    this <- newRecord_
    init_2 this resourceInitializationArray portion
    pure this

init_2 :: GDGameStaticInitializer -> JavaArray (ResourceInitialization.ResourceInitialization) -> Int -> IO ()
init_2 this resourceInitializationArray portion = do
        CommonGameInitialization.init_2 this.base (resourceInitializationArray) (portion)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
initGame :: (JavaObjectClass this_) => this_ -> IO (())
initGame object_ = jmethod object_ "initGame" (\() -> (initGame_impl (javaCast object_ :: GDGameStaticInitializer))) ()

initGame_super :: (JavaObjectClass this_) => this_ -> IO (())
initGame_super object_ = (initGame_impl (javaCast object_ :: GDGameStaticInitializer))

initGame_impl :: GDGameStaticInitializer -> IO (())
initGame_impl this = do
        pure ()


