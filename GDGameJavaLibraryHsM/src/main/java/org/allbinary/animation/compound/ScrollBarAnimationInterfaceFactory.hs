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
-- package org.allbinary.animation.compound
module ScrollBarAnimationInterfaceFactory (module ScrollBarAnimationInterfaceFactory, module CompoundAnimationInterfaceFactory) where

import CompoundAnimationInterfaceFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, createArray, createArray_super, createArray_impl, createAnimation, createAnimation_super, createAnimation_impl, setInitialScale, setInitialScale_super, setInitialScale_impl, width, height, scaleProperties)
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
import qualified ScrollBarAnimation -- same package or java.lang
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationBehaviorFactory -- org.allbinary.animation.AnimationBehaviorFactory
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified CompoundAnimationInterfaceFactory

default (Int, Int64, Double)

data ScrollBarAnimationInterfaceFactory = ScrollBarAnimationInterfaceFactory
    { header_ :: JavaHeader
    , base :: CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory
    , width :: IORef (Int)
    , height :: IORef (Int)
    , scaleProperties :: IORef (ScaleProperties.ScaleProperties)
    }

instance JavaNull ScrollBarAnimationInterfaceFactory where
    javaNull = javaNullRecord "ScrollBarAnimationInterfaceFactory"

instance JavaEquals ScrollBarAnimationInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ScrollBarAnimationInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass ScrollBarAnimationInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory) a => JavaFieldOf.JFieldOf n ScrollBarAnimationInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" ScrollBarAnimationInterfaceFactory a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" ScrollBarAnimationInterfaceFactory a where
    jfieldOf object = object.height

instance (a ~ (ScaleProperties.ScaleProperties)) => JavaFieldOf.JFieldOf "scaleProperties" ScrollBarAnimationInterfaceFactory a where
    jfieldOf object = object.scaleProperties

newRecord_ :: IO ScrollBarAnimationInterfaceFactory
newRecord_ = do
    base <- CompoundAnimationInterfaceFactory.newRecord_
    let header_ = base.header_
    width <- newIORef 0
    height <- newIORef 0
    scaleProperties <- newIORef javaNull
    let this = ScrollBarAnimationInterfaceFactory header_ base width height scaleProperties
    jregisterLevel header_ this
    jregisterMethod header_ "createArray" (\() -> createArray_impl this)
    jregisterMethod header_ "createAnimation" (\() -> createAnimation_impl this)
    jregisterMethod header_ "setInitialScale" (\() -> setInitialScale_impl this)
    pure this

initFields_ :: ScrollBarAnimationInterfaceFactory -> IO ()
initFields_ this = do
    jset this.scaleProperties (ScaleProperties.instance_)
    pure ()

new_4 :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> Int -> Int -> AnimationBehaviorFactory.AnimationBehaviorFactory -> IO ScrollBarAnimationInterfaceFactory
new_4 basicAnimationInterfaceFactoryInterfaceArray width height animationBehaviorFactory = do
    this <- newRecord_
    init_4 this basicAnimationInterfaceFactoryInterfaceArray width height animationBehaviorFactory
    pure this

init_4 :: ScrollBarAnimationInterfaceFactory -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> Int -> Int -> AnimationBehaviorFactory.AnimationBehaviorFactory -> IO ()
init_4 this basicAnimationInterfaceFactoryInterfaceArray width height animationBehaviorFactory = do
        CompoundAnimationInterfaceFactory.init_2 this.base (basicAnimationInterfaceFactoryInterfaceArray) (animationBehaviorFactory)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).width (width)
        jset (this).height (height)
        pure ()


createArray :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Animation.Animation))
createArray object_ a1 = jmethod object_ "createArray" (\() -> (createArray_impl (javaCast object_ :: ScrollBarAnimationInterfaceFactory))) () a1

createArray_super :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Animation.Animation))
createArray_super object_ a1 = (createArray_impl (javaCast object_ :: ScrollBarAnimationInterfaceFactory)) a1

createArray_impl :: ScrollBarAnimationInterfaceFactory -> Int -> IO (JavaArray (Animation.Animation))
createArray_impl this size = do
        jpure ((jnewArray (size) javaNull :: JavaArray (Animation.Animation)))


createAnimation :: (JavaObjectClass this_) => this_ -> JavaArray (Animation.Animation) -> IO (Animation.Animation)
createAnimation object_ a1 = jmethod object_ "createAnimation" (\() -> (createAnimation_impl (javaCast object_ :: ScrollBarAnimationInterfaceFactory))) () a1

createAnimation_super :: (JavaObjectClass this_) => this_ -> JavaArray (Animation.Animation) -> IO (Animation.Animation)
createAnimation_super object_ a1 = (createAnimation_impl (javaCast object_ :: ScrollBarAnimationInterfaceFactory)) a1

createAnimation_impl :: ScrollBarAnimationInterfaceFactory -> JavaArray (Animation.Animation) -> IO (Animation.Animation)
createAnimation_impl this animationInterfaceArray = do
        (fmap (\value_ -> javaCast value_ :: Animation.Animation) (ScrollBarAnimation.new_4 (javaCast animationInterfaceArray :: JavaArray (IndexedAnimation.IndexedAnimation)) (jget ((jget (this).scaleProperties)).scaleWidth) (jget ((jget (this).scaleProperties)).scaleHeight) (jio (AnimationBehaviorFactory.getOrCreateInstance ((jget (JavaFieldOf.jfieldOf @"animationBehaviorFactory" (this))))))))


setInitialScale :: (JavaObjectClass this_) => this_ -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale object_ a1 = jmethod object_ "setInitialScale" (\() -> (setInitialScale_impl (javaCast object_ :: ScrollBarAnimationInterfaceFactory))) () a1

setInitialScale_super :: (JavaObjectClass this_) => this_ -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale_super object_ a1 = (setInitialScale_impl (javaCast object_ :: ScrollBarAnimationInterfaceFactory)) a1

setInitialScale_impl :: ScrollBarAnimationInterfaceFactory -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale_impl this scaleProperties = do
        jset (this).scaleProperties (scaleProperties)
        pure ()


