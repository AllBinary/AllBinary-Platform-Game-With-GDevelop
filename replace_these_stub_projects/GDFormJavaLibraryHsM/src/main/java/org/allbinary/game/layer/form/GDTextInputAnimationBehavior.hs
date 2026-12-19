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
-- package org.allbinary.game.layer.form
module GDTextInputAnimationBehavior (module GDTextInputAnimationBehavior, module GDItemAnimationBehavior) where

import GDItemAnimationBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl, setAnimationArray, setAnimationArray_super, setAnimationArray_impl, add, add_super, add_impl, itemStateChanged, itemStateChanged_super, itemStateChanged_impl, onMotionGestureEvent, onMotionGestureEvent_super, onMotionGestureEvent_impl, keyPressed, keyPressed_super, keyPressed_impl, setFocus, setFocus_super, setFocus_impl)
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
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified GDItemAnimationBehavior
import qualified GDGameLayerItemStateListener

default (Int, Int64, Double)

-- implements GDGameLayerItemStateListener
data GDTextInputAnimationBehavior = GDTextInputAnimationBehavior
    { header_ :: JavaHeader
    , base :: GDItemAnimationBehavior.GDItemAnimationBehavior
    }

instance JavaNull GDTextInputAnimationBehavior where
    javaNull = javaNullRecord "GDTextInputAnimationBehavior"

instance JavaEquals GDTextInputAnimationBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTextInputAnimationBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDTextInputAnimationBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.form.GDTextInputAnimationBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDItemAnimationBehavior.GDItemAnimationBehavior) a => JavaFieldOf.JFieldOf n GDTextInputAnimationBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO GDTextInputAnimationBehavior
newRecord_ = do
    base <- GDItemAnimationBehavior.newRecord_
    let header_ = base.header_
    let this = GDTextInputAnimationBehavior header_ base
    jregisterLevel header_ this
    GDGameLayerItemStateListener.registerInterface_ header_
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "setAnimationArray" (\() -> setAnimationArray_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "itemStateChanged" (\() -> itemStateChanged_impl this)
    jregisterMethod header_ "onMotionGestureEvent" (\() -> onMotionGestureEvent_impl this)
    jregisterMethod header_ "keyPressed" (\() -> keyPressed_impl this)
    jregisterMethod header_ "setFocus" (\() -> setFocus_impl this)
    pure this

initFields_ :: GDTextInputAnimationBehavior -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDTextInputAnimationBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDTextInputAnimationBehavior -> IO ()
init_ this = do
        GDItemAnimationBehavior.init_ this.base
        initFields_ this
        pure ()
        pure ()


init :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init object_ a1 a2 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDTextInputAnimationBehavior))) () a1 a2

init_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init_super object_ a1 a2 = (init_impl (javaCast object_ :: GDTextInputAnimationBehavior)) a1 a2

init_impl :: GDTextInputAnimationBehavior -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init_impl this gdObject animationInterfaceFactoryInterfaceArray = do
        javaThrow ((JavaException "RuntimeException" ""))


setAnimationArray :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationArray object_ a1 = jmethod object_ "setAnimationArray" (\() -> (setAnimationArray_impl (javaCast object_ :: GDTextInputAnimationBehavior))) () a1

setAnimationArray_super :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationArray_super object_ a1 = (setAnimationArray_impl (javaCast object_ :: GDTextInputAnimationBehavior)) a1

setAnimationArray_impl :: GDTextInputAnimationBehavior -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationArray_impl this animationArray = do
        pure ()


add :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
add object_ a1 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDTextInputAnimationBehavior))) () a1

add_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
add_super object_ a1 = (add_impl (javaCast object_ :: GDTextInputAnimationBehavior)) a1

add_impl :: GDTextInputAnimationBehavior -> GDGameLayer.GDGameLayer -> IO (())
add_impl this gameLayer = do
        pure ()


itemStateChanged :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
itemStateChanged object_ a1 = jmethod object_ "itemStateChanged" (\() -> (itemStateChanged_impl (javaCast object_ :: GDTextInputAnimationBehavior))) () a1

itemStateChanged_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
itemStateChanged_super object_ a1 = (itemStateChanged_impl (javaCast object_ :: GDTextInputAnimationBehavior)) a1

itemStateChanged_impl :: GDTextInputAnimationBehavior -> GDGameLayer.GDGameLayer -> IO (())
itemStateChanged_impl this gameLayerAsItem = do
        pure ()


onMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent object_ a1 = jmethod object_ "onMotionGestureEvent" (\() -> (onMotionGestureEvent_impl (javaCast object_ :: GDTextInputAnimationBehavior))) () a1

onMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_super object_ a1 = (onMotionGestureEvent_impl (javaCast object_ :: GDTextInputAnimationBehavior)) a1

onMotionGestureEvent_impl :: GDTextInputAnimationBehavior -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_impl this motionGestureEvent = do
        pure ()


keyPressed :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed object_ a1 = jmethod object_ "keyPressed" (\() -> (keyPressed_impl (javaCast object_ :: GDTextInputAnimationBehavior))) () a1

keyPressed_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed_super object_ a1 = (keyPressed_impl (javaCast object_ :: GDTextInputAnimationBehavior)) a1

keyPressed_impl :: GDTextInputAnimationBehavior -> Int -> IO (())
keyPressed_impl this keyCode = do
        pure ()


setFocus :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFocus object_ a1 = jmethod object_ "setFocus" (\() -> (setFocus_impl (javaCast object_ :: GDTextInputAnimationBehavior))) () a1

setFocus_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFocus_super object_ a1 = (setFocus_impl (javaCast object_ :: GDTextInputAnimationBehavior)) a1

setFocus_impl :: GDTextInputAnimationBehavior -> Bool -> IO (())
setFocus_impl this hasFocus = do
        pure ()


