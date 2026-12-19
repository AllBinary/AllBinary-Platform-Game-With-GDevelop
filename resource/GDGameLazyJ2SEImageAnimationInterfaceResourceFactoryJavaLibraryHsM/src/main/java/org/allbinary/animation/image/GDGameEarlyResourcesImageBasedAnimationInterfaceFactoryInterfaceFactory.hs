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
-- package org.allbinary.animation.image
module GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (module GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, module BaseResourceAnimationInterfaceFactoryInterfaceFactory) where

import BaseResourceAnimationInterfaceFactoryInterfaceFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl, initImageCache, initImageCache_super, initImageCache_impl, isFeature, isFeature_super, isFeature_impl, isLoadingLevel, isLoadingLevel_super, isLoadingLevel_impl, addRectangles, addRectangles_super, addRectangles_impl, dEFAULT_EARLY_IMAGE_ANIMATIONS)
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
import qualified ResourceLoadingLevel -- same package or java.lang
import qualified ResourceLoadingLevelFactory -- org.allbinary.game.resource.ResourceLoadingLevelFactory
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified BaseResourceAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GraphicsFeatureFactory -- org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified StdUtil -- org.allbinary.logic.StdUtil

default (Int, Int64, Double)

data GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    { header_ :: JavaHeader
    , base :: BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory
    }

instance JavaNull GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaNull = javaNullRecord "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance JavaEquals GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory) a => JavaFieldOf.JFieldOf n GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

dEFAULT_EARLY_IMAGE_ANIMATIONS :: String
dEFAULT_EARLY_IMAGE_ANIMATIONS = "Early Image Animations"

newRecord_ :: IO GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
newRecord_ = do
    base <- BaseResourceAnimationInterfaceFactoryInterfaceFactory.newRecord_
    let header_ = base.header_
    let this = GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "initImageCache" (\() -> initImageCache_impl this)
    jregisterMethod header_ "isFeature" (\() -> isFeature_impl this)
    jregisterMethod header_ "isLoadingLevel" (\() -> isLoadingLevel_impl this)
    jregisterMethod header_ "addRectangles" (\() -> addRectangles_impl this)
    pure this

initFields_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -> IO ()
initFields_ this = do
    pure ()

new_1 :: String -> IO GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
new_1 name = do
    this <- newRecord_
    init_1 this name
    pure this

init_1 :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -> String -> IO ()
init_1 this name = do
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_4 this.base (name) (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance))))) (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance))))) (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance)))))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
init :: (JavaObjectClass this_) => this_ -> Int -> IO (())
init object_ a1 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

init_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
init_super object_ a1 = (init_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

init_impl :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -> Int -> IO (())
init_impl this level = do
        Control.Monad.void (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.initImageCache this (jio (ImageCacheFactory.getInstance)) level)
        pure ()


-- throws Exception
initImageCache :: (JavaObjectClass this_) => this_ -> ImageCache.ImageCache -> Int -> IO (())
initImageCache object_ a1 a2 = jmethod object_ "initImageCache" (\() -> (initImageCache_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1 a2

initImageCache_super :: (JavaObjectClass this_) => this_ -> ImageCache.ImageCache -> Int -> IO (())
initImageCache_super object_ a1 a2 = (initImageCache_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1 a2

initImageCache_impl :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -> ImageCache.ImageCache -> Int -> IO (())
initImageCache_impl this imageCache level = do
    javaCatchReturn $ do
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_super this.base level)
    pure ()


isFeature :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFeature object_ = jmethod object_ "isFeature" (\() -> (isFeature_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

isFeature_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFeature_super object_ = (isFeature_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

isFeature_impl :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -> IO (Bool)
isFeature_impl this = do
    javaCatchReturn $ do
        features <- (Features.getInstance)
        if (((jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_GRAPHICS)))) && (jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_TO_ARRAY_GRAPHICS))))) && (Prelude.not (jio (Features.isDefault features (javaCast (jget ((jio (OpenGLFeatureFactory.getInstance))).oPENGL)))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


isLoadingLevel :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
isLoadingLevel object_ a1 = jmethod object_ "isLoadingLevel" (\() -> (isLoadingLevel_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

isLoadingLevel_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
isLoadingLevel_super object_ a1 = (isLoadingLevel_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

isLoadingLevel_impl :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -> Int -> IO (Bool)
isLoadingLevel_impl this level = do
    javaCatchReturn $ do
        if (level == (jio (ResourceLoadingLevel.getLevel ((jget ((jio (ResourceLoadingLevelFactory.getInstance))).lOAD_EARLY))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn =<< (BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel_super this.base level)


-- throws Exception
addRectangles :: (JavaObjectClass this_) => this_ -> IO (())
addRectangles object_ = jmethod object_ "addRectangles" (\() -> (addRectangles_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

addRectangles_super :: (JavaObjectClass this_) => this_ -> IO (())
addRectangles_super object_ = (addRectangles_impl (javaCast object_ :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

addRectangles_impl :: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -> IO (())
addRectangles_impl this = do
        pure ()


