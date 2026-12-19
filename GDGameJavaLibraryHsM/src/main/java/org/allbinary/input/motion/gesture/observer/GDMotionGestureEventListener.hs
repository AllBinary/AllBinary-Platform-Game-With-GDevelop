{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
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
-- package org.allbinary.input.motion.gesture.observer
module GDMotionGestureEventListener where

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
import qualified MotionGestureEvent -- same package or java.lang
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified BaseMotionGestureEventListener

default (Int, Int64, Double)

-- implements BaseMotionGestureEventListener
data GDMotionGestureEventListener = GDMotionGestureEventListener
    { header_ :: JavaHeader
    , initialized :: IORef (Bool)
    }

instance JavaNull GDMotionGestureEventListener where
    javaNull = javaNullRecord "GDMotionGestureEventListener"

instance JavaEquals GDMotionGestureEventListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDMotionGestureEventListener where
    (==) = jrecordEquals

instance JavaObjectClass GDMotionGestureEventListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialized" GDMotionGestureEventListener a where
    jfieldOf object = object.initialized

nULL_GD_MOTION_GESTURE_EVENT_LISTENER :: GDMotionGestureEventListener
{-# NOINLINE nULL_GD_MOTION_GESTURE_EVENT_LISTENER #-}
nULL_GD_MOTION_GESTURE_EVENT_LISTENER = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDMotionGestureEventListener
newRecord_ = do
    header_ <- newJavaHeader
    initialized <- newIORef False
    let this = GDMotionGestureEventListener header_ initialized
    jregisterLevel header_ this
    BaseMotionGestureEventListener.registerInterface_ header_
    jregisterMethod header_ "onEvent" (\() -> onEvent_impl this)
    jregisterMethod header_ "onMotionGestureEvent" (\() -> onMotionGestureEvent_impl this)
    jregisterMethod header_ "onScrolledMotionGestureEvent" (\() -> onScrolledMotionGestureEvent_impl this)
    pure this

initFields_ :: GDMotionGestureEventListener -> IO ()
initFields_ this = do
    jset this.initialized (False)
    pure ()

new_ :: IO GDMotionGestureEventListener
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDMotionGestureEventListener -> IO ()
init_ this = do
    initFields_ this


onEvent :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent object_ a1 = jmethod object_ "onEvent" (\() -> (onEvent_impl (javaCast object_ :: GDMotionGestureEventListener))) () a1

onEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_super object_ a1 = (onEvent_impl (javaCast object_ :: GDMotionGestureEventListener)) a1

onEvent_impl :: GDMotionGestureEventListener -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_impl this eventObject = do
        pure ()


onMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent object_ a1 = jmethod object_ "onMotionGestureEvent" (\() -> (onMotionGestureEvent_impl (javaCast object_ :: GDMotionGestureEventListener))) () a1

onMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_super object_ a1 = (onMotionGestureEvent_impl (javaCast object_ :: GDMotionGestureEventListener)) a1

onMotionGestureEvent_impl :: GDMotionGestureEventListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_impl this motionGestureEvent = do
        pure ()


onScrolledMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent object_ a1 = jmethod object_ "onScrolledMotionGestureEvent" (\() -> (onScrolledMotionGestureEvent_impl (javaCast object_ :: GDMotionGestureEventListener))) () a1

onScrolledMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent_super object_ a1 = (onScrolledMotionGestureEvent_impl (javaCast object_ :: GDMotionGestureEventListener)) a1

onScrolledMotionGestureEvent_impl :: GDMotionGestureEventListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent_impl this motionGestureEvent = do
        pure ()


