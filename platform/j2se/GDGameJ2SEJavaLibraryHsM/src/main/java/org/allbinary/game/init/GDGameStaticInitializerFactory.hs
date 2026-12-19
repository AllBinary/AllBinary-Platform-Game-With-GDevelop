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
module GDGameStaticInitializerFactory (module GDGameStaticInitializerFactory, module BasicBuildGameInitializerFactory) where

import BasicBuildGameInitializerFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, sTATIC)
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
import qualified J2MEGDGameStaticInitializer -- same package or java.lang
import qualified GDGameResourceInitialization -- same package or java.lang
import qualified GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization -- same package or java.lang
import qualified GDGameJ2MEAnimationInterfaceFactoryResourceInitialization -- same package or java.lang
import qualified GameInitializationInterface -- same package or java.lang
import qualified ResourceInitialization -- org.allbinary.game.resource.ResourceInitialization
import qualified GDGameJ2MEEarlyResourceInitialization -- org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization
import qualified BasicBuildGameInitializerFactory

default (Int, Int64, Double)

data GDGameStaticInitializerFactory = GDGameStaticInitializerFactory
    { header_ :: JavaHeader
    , base :: BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory
    }

instance JavaNull GDGameStaticInitializerFactory where
    javaNull = javaNullRecord "GDGameStaticInitializerFactory"

instance JavaEquals GDGameStaticInitializerFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameStaticInitializerFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDGameStaticInitializerFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDGameStaticInitializerFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory) a => JavaFieldOf.JFieldOf n GDGameStaticInitializerFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

sTATIC :: IORef (GameInitializationInterface.GameInitializationInterface)
{-# NOINLINE sTATIC #-}
sTATIC = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: GameInitializationInterface.GameInitializationInterface) (J2MEGDGameStaticInitializer.new_2 (jarrayFromList [(javaCast (jio (GDGameJ2MEEarlyResourceInitialization.new_)) :: ResourceInitialization.ResourceInitialization), (javaCast (jio (GDGameResourceInitialization.new_)) :: ResourceInitialization.ResourceInitialization), (javaCast (jio (GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.new_)) :: ResourceInitialization.ResourceInitialization), (javaCast (jio (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.new_)) :: ResourceInitialization.ResourceInitialization)]) 15)) >>= newIORef)

newRecord_ :: IO GDGameStaticInitializerFactory
newRecord_ = do
    base <- BasicBuildGameInitializerFactory.newRecord_
    let header_ = base.header_
    let this = GDGameStaticInitializerFactory header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance" (\() -> getInstance_impl this)
    pure this

initFields_ :: GDGameStaticInitializerFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDGameStaticInitializerFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameStaticInitializerFactory -> IO ()
init_ this = do
    BasicBuildGameInitializerFactory.init_ this.base
    initFields_ this


getInstance :: (JavaObjectClass this_) => this_ -> IO (GameInitializationInterface.GameInitializationInterface)
getInstance object_ = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: GDGameStaticInitializerFactory))) ()

getInstance_super :: (JavaObjectClass this_) => this_ -> IO (GameInitializationInterface.GameInitializationInterface)
getInstance_super object_ = (getInstance_impl (javaCast object_ :: GDGameStaticInitializerFactory))

getInstance_impl :: GDGameStaticInitializerFactory -> IO (GameInitializationInterface.GameInitializationInterface)
getInstance_impl this = do
        jpure ((jget GDGameStaticInitializerFactory.sTATIC))


