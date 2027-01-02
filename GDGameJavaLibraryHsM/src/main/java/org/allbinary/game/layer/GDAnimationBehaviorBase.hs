{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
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
module GDAnimationBehaviorBase where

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
import qualified GDGameLayer -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil

default (Int, Int64, Double)

data GDAnimationBehaviorBase = GDAnimationBehaviorBase
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull GDAnimationBehaviorBase where
    javaNull = javaNullRecord "GDAnimationBehaviorBase"

instance JavaEquals GDAnimationBehaviorBase where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDAnimationBehaviorBase where
    (==) = jrecordEquals

instance JavaObjectClass GDAnimationBehaviorBase where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDAnimationBehaviorBase"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDAnimationBehaviorBase a where
    jfieldOf object = object.logUtil

instance_ :: GDAnimationBehaviorBase
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDAnimationBehaviorBase
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = GDAnimationBehaviorBase header_ logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "setAnimationArray" (\() -> setAnimationArray_impl this)
    jregisterMethod header_ "hasFocus" (\() -> hasFocus_impl this)
    jregisterMethod header_ "setFocus" (\() -> setFocus_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "setRotation" (\() -> setRotation_impl this)
    jregisterMethod header_ "animate" (\() -> animate_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: GDAnimationBehaviorBase -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO GDAnimationBehaviorBase
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDAnimationBehaviorBase -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDAnimationBehaviorBase)
getInstance = do
        jpure (GDAnimationBehaviorBase.instance_)


init :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init object_ a1 a2 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDAnimationBehaviorBase))) () a1 a2

init_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init_super object_ a1 a2 = (init_impl (javaCast object_ :: GDAnimationBehaviorBase)) a1 a2

init_impl :: GDAnimationBehaviorBase -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init_impl this gdObject animationInterfaceFactoryInterfaceArray = do
        size <- jpure ((jlength animationInterfaceFactoryInterfaceArray))
        initIndexedAnimationInterfaceArray <- jpure ((jnewArray (size) javaNull))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Exception.handle (\(e :: JavaException) -> do
                commonStrings <- (CommonStrings.getInstance)
                hoisted_N66304 <- (StringMaker.new_)
                hoisted_N66320 <- (AnimationInterfaceFactoryInterface.toString ((jindex animationInterfaceFactoryInterfaceArray (index))))
                hoisted_N66268 <- (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append hoisted_N66304 (hoisted_N66320)))) " index: "))) index))))
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (hoisted_N66268) this (jget (commonStrings).cONSTRUCTOR) e)
                hoisted_N66448 <- (GDObject.toString gdObject)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (hoisted_N66448) this (jget (commonStrings).cONSTRUCTOR) e)
                ) $ do
                hoisted_N66104 <- (AnimationInterfaceFactoryInterface.getInstance ((jindex animationInterfaceFactoryInterfaceArray (index))) (javaHashCode gdObject))
                jsetIndex initIndexedAnimationInterfaceArray (index) ((javaCast hoisted_N66104 :: IndexedAnimation.IndexedAnimation))
        jpure (initIndexedAnimationInterfaceArray)


setAnimationArray :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationArray object_ a1 = jmethod object_ "setAnimationArray" (\() -> (setAnimationArray_impl (javaCast object_ :: GDAnimationBehaviorBase))) () a1

setAnimationArray_super :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationArray_super object_ a1 = (setAnimationArray_impl (javaCast object_ :: GDAnimationBehaviorBase)) a1

setAnimationArray_impl :: GDAnimationBehaviorBase -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationArray_impl this rotationAnimationInterfaceArray = do
        pure ()


hasFocus :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasFocus object_ = jmethod object_ "hasFocus" (\() -> (hasFocus_impl (javaCast object_ :: GDAnimationBehaviorBase))) ()

hasFocus_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasFocus_super object_ = (hasFocus_impl (javaCast object_ :: GDAnimationBehaviorBase))

hasFocus_impl :: GDAnimationBehaviorBase -> IO (Bool)
hasFocus_impl this = do
        jpure (False)


setFocus :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFocus object_ a1 = jmethod object_ "setFocus" (\() -> (setFocus_impl (javaCast object_ :: GDAnimationBehaviorBase))) () a1

setFocus_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFocus_super object_ a1 = (setFocus_impl (javaCast object_ :: GDAnimationBehaviorBase)) a1

setFocus_impl :: GDAnimationBehaviorBase -> Bool -> IO (())
setFocus_impl this !focused = do
        pure ()


add :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
add object_ a1 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDAnimationBehaviorBase))) () a1

add_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
add_super object_ a1 = (add_impl (javaCast object_ :: GDAnimationBehaviorBase)) a1

add_impl :: GDAnimationBehaviorBase -> GDGameLayer.GDGameLayer -> IO (())
add_impl this gameLayer = do
        pure ()


-- throws Exception
set :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
set object_ a1 a2 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDAnimationBehaviorBase))) () a1 a2

set_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
set_super object_ a1 a2 = (set_impl (javaCast object_ :: GDAnimationBehaviorBase)) a1 a2

set_impl :: GDAnimationBehaviorBase -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
set_impl this gameLayer gdObject = do
        pure ()


setRotation :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int16 -> IO (())
setRotation object_ a1 a2 = jmethod object_ "setRotation" (\() -> (setRotation_impl (javaCast object_ :: GDAnimationBehaviorBase))) () a1 a2

setRotation_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int16 -> IO (())
setRotation_super object_ a1 a2 = (setRotation_impl (javaCast object_ :: GDAnimationBehaviorBase)) a1 a2

setRotation_impl :: GDAnimationBehaviorBase -> GDGameLayer.GDGameLayer -> Int16 -> IO (())
setRotation_impl this gameLayer !angleAdjustment = do
        pure ()


animate :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int64 -> IO (())
animate object_ a1 a2 a3 = jmethod object_ "animate" (\() -> (animate_impl (javaCast object_ :: GDAnimationBehaviorBase))) () a1 a2 a3

animate_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int64 -> IO (())
animate_super object_ a1 a2 a3 = (animate_impl (javaCast object_ :: GDAnimationBehaviorBase)) a1 a2 a3

animate_impl :: GDAnimationBehaviorBase -> GDObject.GDObject -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int64 -> IO (())
animate_impl this gdObject initIndexedAnimationInterfaceArray !timeDelta = do
        pure ()


toString :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> StringMaker.StringMaker -> IO (())
toString object_ a1 a2 = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: GDAnimationBehaviorBase))) () a1 a2

toString_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> StringMaker.StringMaker -> IO (())
toString_super object_ a1 a2 = (toString_impl (javaCast object_ :: GDAnimationBehaviorBase)) a1 a2

toString_impl :: GDAnimationBehaviorBase -> GDObject.GDObject -> StringMaker.StringMaker -> IO (())
toString_impl this gdObject stringBuffer = do
        pure ()


