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
module J2MEGDGameStaticInitializer (module J2MEGDGameStaticInitializer, module GDGameStaticInitializer) where

import GDGameStaticInitializer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, initFeatureResources, initFeatureResources_super, initFeatureResources_impl)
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
import qualified CommonGameInitialization -- same package or java.lang
import qualified BaseGameInitialization -- same package or java.lang
import qualified GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
import qualified FeaturedAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
import qualified ResourceInitialization -- org.allbinary.game.resource.ResourceInitialization
import qualified GDGameStaticInitializer -- org.allbinary.game.init.GDGameStaticInitializer

default (Int, Int64, Double)

data J2MEGDGameStaticInitializer = J2MEGDGameStaticInitializer
    { header_ :: JavaHeader
    , base :: GDGameStaticInitializer.GDGameStaticInitializer
    }

instance JavaNull J2MEGDGameStaticInitializer where
    javaNull = javaNullRecord "J2MEGDGameStaticInitializer"

instance JavaEquals J2MEGDGameStaticInitializer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq J2MEGDGameStaticInitializer where
    (==) = jrecordEquals

instance JavaObjectClass J2MEGDGameStaticInitializer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.J2MEGDGameStaticInitializer"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDGameStaticInitializer.GDGameStaticInitializer) a => JavaFieldOf.JFieldOf n J2MEGDGameStaticInitializer a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO J2MEGDGameStaticInitializer
newRecord_ = do
    base <- GDGameStaticInitializer.newRecord_
    let header_ = base.header_
    let this = J2MEGDGameStaticInitializer header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "initFeatureResources" (\() -> initFeatureResources_impl this)
    pure this

initFields_ :: J2MEGDGameStaticInitializer -> IO ()
initFields_ this = do
    pure ()

new_2 :: JavaArray (ResourceInitialization.ResourceInitialization) -> Int -> IO J2MEGDGameStaticInitializer
new_2 resourceInitializationArray portion = do
    this <- newRecord_
    init_2 this resourceInitializationArray portion
    pure this

init_2 :: J2MEGDGameStaticInitializer -> JavaArray (ResourceInitialization.ResourceInitialization) -> Int -> IO ()
init_2 this resourceInitializationArray portion = do
        GDGameStaticInitializer.init_2 this.base (resourceInitializationArray) (portion)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
initFeatureResources :: (JavaObjectClass this_) => this_ -> IO (())
initFeatureResources object_ = jmethod object_ "initFeatureResources" (\() -> (initFeatureResources_impl (javaCast object_ :: J2MEGDGameStaticInitializer))) ()

initFeatureResources_super :: (JavaObjectClass this_) => this_ -> IO (())
initFeatureResources_super object_ = (initFeatureResources_impl (javaCast object_ :: J2MEGDGameStaticInitializer))

initFeatureResources_impl :: J2MEGDGameStaticInitializer -> IO (())
initFeatureResources_impl this = do
        Control.Monad.void (FeaturedAnimationInterfaceFactoryInterfaceFactory.add ((jio (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance))) (javaCast (jio (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.new_1 (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.dEFAULT_IMAGE_ANIMATIONS)))))
        pure ()


