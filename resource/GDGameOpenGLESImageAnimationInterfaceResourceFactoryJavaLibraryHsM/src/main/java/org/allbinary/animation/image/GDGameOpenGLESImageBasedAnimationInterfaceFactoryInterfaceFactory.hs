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
module GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory (module GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, module GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) where

import GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl, isFeature, isFeature_super, isFeature_impl)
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
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified OpenGLImageCacheFactory -- org.allbinary.image.opengles.OpenGLImageCacheFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GraphicsFeatureFactory -- org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import qualified GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory

default (Int, Int64, Double)

data GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
    { header_ :: JavaHeader
    , base :: GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
    }

instance JavaNull GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaNull = javaNullRecord "GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance JavaEquals GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) a => JavaFieldOf.JFieldOf n GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
newRecord_ = do
    base <- GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.newRecord_
    let header_ = base.header_
    let this = GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "isFeature" (\() -> isFeature_impl this)
    pure this

initFields_ :: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory -> IO ()
init_ this = do
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.init_1 this.base ("OpenGL Image Animations")
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
init :: (JavaObjectClass this_) => this_ -> Int -> IO (())
init object_ a1 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

init_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
init_super object_ a1 = (init_impl (javaCast object_ :: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

init_impl :: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory -> Int -> IO (())
init_impl this level = do
        Control.Monad.void (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.initImageCache_super this.base (jio (OpenGLImageCacheFactory.getInstance)) level)
        pure ()


isFeature :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFeature object_ = jmethod object_ "isFeature" (\() -> (isFeature_impl (javaCast object_ :: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

isFeature_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFeature_super object_ = (isFeature_impl (javaCast object_ :: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory))

isFeature_impl :: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory -> IO (Bool)
isFeature_impl this = do
    javaCatchReturn $ do
        features <- (Features.getInstance)
        if (((jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_GRAPHICS)))) && (jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_TO_ARRAY_GRAPHICS))))) && (jio (Features.isDefault features (javaCast (jget ((jio (OpenGLFeatureFactory.getInstance))).oPENGL))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


