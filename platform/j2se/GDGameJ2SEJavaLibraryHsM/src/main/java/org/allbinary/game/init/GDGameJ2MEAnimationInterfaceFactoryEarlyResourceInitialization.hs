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
module GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization (module GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization, module ResourceInitialization) where

import ResourceInitialization hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl)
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
import qualified GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
import qualified GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
import qualified FeaturedAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
import qualified ResourceInitialization -- org.allbinary.game.resource.ResourceInitialization

default (Int, Int64, Double)

data GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization = GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization
    { header_ :: JavaHeader
    , base :: ResourceInitialization.ResourceInitialization
    }

instance JavaNull GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization where
    javaNull = javaNullRecord "GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization"

instance JavaEquals GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization where
    (==) = jrecordEquals

instance JavaObjectClass GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ResourceInitialization.ResourceInitialization) a => JavaFieldOf.JFieldOf n GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization
newRecord_ = do
    base <- ResourceInitialization.newRecord_
    let header_ = base.header_
    let this = GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    pure this

initFields_ :: GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization -> IO ()
init_ this = do
        ResourceInitialization.init_ this.base
        initFields_ this
        pure ()
        pure ()


-- throws Exception
init :: (JavaObjectClass this_) => this_ -> IO (())
init object_ = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization))) ()

init_super :: (JavaObjectClass this_) => this_ -> IO (())
init_super object_ = (init_impl (javaCast object_ :: GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization))

init_impl :: GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization -> IO (())
init_impl this = do
        featuredAnimationInterfaceFactoryInterfaceFactory <- (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance)
        Control.Monad.void (FeaturedAnimationInterfaceFactoryInterfaceFactory.add featuredAnimationInterfaceFactoryInterfaceFactory (javaCast (jio (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new_1 (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.dEFAULT_EARLY_IMAGE_ANIMATIONS)))))
        Control.Monad.void (FeaturedAnimationInterfaceFactoryInterfaceFactory.add featuredAnimationInterfaceFactoryInterfaceFactory (javaCast (jio (GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.new_))))
        pure ()


