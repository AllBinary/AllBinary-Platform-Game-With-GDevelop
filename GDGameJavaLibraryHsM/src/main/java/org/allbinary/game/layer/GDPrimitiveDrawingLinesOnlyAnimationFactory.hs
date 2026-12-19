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
-- package org.allbinary.game.layer
module GDPrimitiveDrawingLinesOnlyAnimationFactory where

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
import qualified GDPrimitiveDrawingLinesOnly -- same package or java.lang
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties

default (Int, Int64, Double)

-- implements AnimationInterfaceFactoryInterface
-- implements ProceduralAnimationInterfaceFactoryInterface
data GDPrimitiveDrawingLinesOnlyAnimationFactory = GDPrimitiveDrawingLinesOnlyAnimationFactory
    { header_ :: JavaHeader
    }

instance JavaNull GDPrimitiveDrawingLinesOnlyAnimationFactory where
    javaNull = javaNullRecord "GDPrimitiveDrawingLinesOnlyAnimationFactory"

instance JavaEquals GDPrimitiveDrawingLinesOnlyAnimationFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPrimitiveDrawingLinesOnlyAnimationFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDPrimitiveDrawingLinesOnlyAnimationFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPrimitiveDrawingLinesOnlyAnimationFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDPrimitiveDrawingLinesOnlyAnimationFactory header_
    jregisterLevel header_ this
    AnimationInterfaceFactoryInterface.registerInterface_ header_
    ProceduralAnimationInterfaceFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance" (\() -> getInstance_impl this)
    jregisterMethod header_ "getInstanceAnimation" (\() -> getInstanceAnimation_impl this)
    jregisterMethod header_ "setInitialScale" (\() -> setInitialScale_impl this)
    pure this

initFields_ :: GDPrimitiveDrawingLinesOnlyAnimationFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDPrimitiveDrawingLinesOnlyAnimationFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPrimitiveDrawingLinesOnlyAnimationFactory -> IO ()
init_ this = do
    initFields_ this


-- throws Exception
getInstance :: (JavaObjectClass this_) => this_ -> Int -> IO (Animation.Animation)
getInstance object_ a1 = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnlyAnimationFactory))) () a1

getInstance_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Animation.Animation)
getInstance_super object_ a1 = (getInstance_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnlyAnimationFactory)) a1

getInstance_impl :: GDPrimitiveDrawingLinesOnlyAnimationFactory -> Int -> IO (Animation.Animation)
getInstance_impl this instanceId = do
        (fmap (\value_ -> javaCast value_ :: Animation.Animation) (GDPrimitiveDrawingLinesOnly.new_))


-- throws Exception
getInstanceAnimation :: (JavaObjectClass this_) => this_ -> Animation.Animation -> IO (Animation.Animation)
getInstanceAnimation object_ a1 = jmethod object_ "getInstanceAnimation" (\() -> (getInstanceAnimation_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnlyAnimationFactory))) () a1

getInstanceAnimation_super :: (JavaObjectClass this_) => this_ -> Animation.Animation -> IO (Animation.Animation)
getInstanceAnimation_super object_ a1 = (getInstanceAnimation_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnlyAnimationFactory)) a1

getInstanceAnimation_impl :: GDPrimitiveDrawingLinesOnlyAnimationFactory -> Animation.Animation -> IO (Animation.Animation)
getInstanceAnimation_impl this animationInterface = do
        (fmap (\value_ -> javaCast value_ :: Animation.Animation) (GDPrimitiveDrawingLinesOnly.new_))


setInitialScale :: (JavaObjectClass this_) => this_ -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale object_ a1 = jmethod object_ "setInitialScale" (\() -> (setInitialScale_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnlyAnimationFactory))) () a1

setInitialScale_super :: (JavaObjectClass this_) => this_ -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale_super object_ a1 = (setInitialScale_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnlyAnimationFactory)) a1

setInitialScale_impl :: GDPrimitiveDrawingLinesOnlyAnimationFactory -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale_impl this scaleProperties = do
        pure ()


