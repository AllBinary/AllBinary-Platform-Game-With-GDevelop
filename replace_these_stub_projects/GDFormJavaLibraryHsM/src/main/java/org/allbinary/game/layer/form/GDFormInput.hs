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
module GDFormInput where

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
import qualified KeyInterface -- org.allbinary.game.input.KeyInterface
import qualified DownGameKeyEventListenerInterface -- org.allbinary.game.input.event.DownGameKeyEventListenerInterface
import qualified DownKeyEventListenerInterface -- org.allbinary.game.input.event.DownKeyEventListenerInterface
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified GameKeyEventListenerInterface -- org.allbinary.game.input.event.GameKeyEventListenerInterface
import qualified RawKeyEventListener -- org.allbinary.game.input.event.RawKeyEventListener
import qualified UpGameKeyEventListenerInterface -- org.allbinary.game.input.event.UpGameKeyEventListenerInterface
import qualified BaseMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject

default (Int, Int64, Double)

-- implements KeyInterface
-- implements DownGameKeyEventListenerInterface
-- implements BaseMotionGestureEventListener
-- implements RawKeyEventListener
-- implements DownKeyEventListenerInterface
data GDFormInput = GDFormInput
    { header_ :: JavaHeader
    }

instance JavaNull GDFormInput where
    javaNull = javaNullRecord "GDFormInput"

instance JavaEquals GDFormInput where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDFormInput where
    (==) = jrecordEquals

instance JavaObjectClass GDFormInput where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.form.GDFormInput"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDFormInput
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDFormInput header_
    jregisterLevel header_ this
    KeyInterface.registerInterface_ header_
    DownGameKeyEventListenerInterface.registerInterface_ header_
    BaseMotionGestureEventListener.registerInterface_ header_
    RawKeyEventListener.registerInterface_ header_
    DownKeyEventListenerInterface.registerInterface_ header_
    jregisterMethod header_ "onEventRaw" (\() -> onEventRaw_impl this)
    jregisterMethod header_ "onEvent" (\() -> onEvent_impl this)
    jregisterMethod header_ "onPressGameKeyEvent" (\() -> onPressGameKeyEvent_impl this)
    jregisterMethod header_ "onDownGameKeyEvent" (\() -> onDownGameKeyEvent_impl this)
    jregisterMethod header_ "onDownKeyEvent" (\() -> onDownKeyEvent_impl this)
    jregisterMethod header_ "onDownKey" (\() -> onDownKey_impl this)
    jregisterMethod header_ "onUpGameKeyEvent" (\() -> onUpGameKeyEvent_impl this)
    jregisterMethod header_ "onMotionGestureEvent" (\() -> onMotionGestureEvent_impl this)
    jregisterMethod header_ "onScrolledMotionGestureEvent" (\() -> onScrolledMotionGestureEvent_impl this)
    jregisterMethod header_ "keyPressed" (\() -> keyPressed_impl this)
    jregisterMethod header_ "keyReleased" (\() -> keyReleased_impl this)
    jregisterMethod header_ "keyPressedByDevice" (\() -> keyPressedByDevice_impl this)
    jregisterMethod header_ "keyReleasedByDevice" (\() -> keyReleasedByDevice_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    pure this

initFields_ :: GDFormInput -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDFormInput
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDFormInput -> IO ()
init_ this = do
    initFields_ this


onEventRaw :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (())
onEventRaw object_ a1 a2 a3 = jmethod object_ "onEventRaw" (\() -> (onEventRaw_impl (javaCast object_ :: GDFormInput))) () a1 a2 a3

onEventRaw_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (())
onEventRaw_super object_ a1 a2 a3 = (onEventRaw_impl (javaCast object_ :: GDFormInput)) a1 a2 a3

onEventRaw_impl :: GDFormInput -> Int -> Int -> Bool -> IO (())
onEventRaw_impl this keyCode deviceId repeated = do
        pure ()


onEvent :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent object_ a1 = jmethod object_ "onEvent" (\() -> (onEvent_impl (javaCast object_ :: GDFormInput))) () a1

onEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_super object_ a1 = (onEvent_impl (javaCast object_ :: GDFormInput)) a1

onEvent_impl :: GDFormInput -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_impl this eventObject = do
        pure ()


onPressGameKeyEvent :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onPressGameKeyEvent object_ a1 = jmethod object_ "onPressGameKeyEvent" (\() -> (onPressGameKeyEvent_impl (javaCast object_ :: GDFormInput))) () a1

onPressGameKeyEvent_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onPressGameKeyEvent_super object_ a1 = (onPressGameKeyEvent_impl (javaCast object_ :: GDFormInput)) a1

onPressGameKeyEvent_impl :: GDFormInput -> GameKeyEvent.GameKeyEvent -> IO (())
onPressGameKeyEvent_impl this gameKeyEvent = do
        pure ()


onDownGameKeyEvent :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onDownGameKeyEvent object_ a1 = jmethod object_ "onDownGameKeyEvent" (\() -> (onDownGameKeyEvent_impl (javaCast object_ :: GDFormInput))) () a1

onDownGameKeyEvent_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onDownGameKeyEvent_super object_ a1 = (onDownGameKeyEvent_impl (javaCast object_ :: GDFormInput)) a1

onDownGameKeyEvent_impl :: GDFormInput -> GameKeyEvent.GameKeyEvent -> IO (())
onDownGameKeyEvent_impl this gameKeyEvent = do
        pure ()


-- throws Exception
onDownKeyEvent :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onDownKeyEvent object_ a1 = jmethod object_ "onDownKeyEvent" (\() -> (onDownKeyEvent_impl (javaCast object_ :: GDFormInput))) () a1

onDownKeyEvent_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onDownKeyEvent_super object_ a1 = (onDownKeyEvent_impl (javaCast object_ :: GDFormInput)) a1

onDownKeyEvent_impl :: GDFormInput -> GameKeyEvent.GameKeyEvent -> IO (())
onDownKeyEvent_impl this keyInteger = do
        pure ()


-- throws Exception
onDownKey :: (JavaObjectClass this_) => this_ -> Int -> IO (())
onDownKey object_ a1 = jmethod object_ "onDownKey" (\() -> (onDownKey_impl (javaCast object_ :: GDFormInput))) () a1

onDownKey_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
onDownKey_super object_ a1 = (onDownKey_impl (javaCast object_ :: GDFormInput)) a1

onDownKey_impl :: GDFormInput -> Int -> IO (())
onDownKey_impl this keyInteger = do
        pure ()


onUpGameKeyEvent :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onUpGameKeyEvent object_ a1 = jmethod object_ "onUpGameKeyEvent" (\() -> (onUpGameKeyEvent_impl (javaCast object_ :: GDFormInput))) () a1

onUpGameKeyEvent_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onUpGameKeyEvent_super object_ a1 = (onUpGameKeyEvent_impl (javaCast object_ :: GDFormInput)) a1

onUpGameKeyEvent_impl :: GDFormInput -> GameKeyEvent.GameKeyEvent -> IO (())
onUpGameKeyEvent_impl this gameKeyEvent = do
        pure ()


onMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent object_ a1 = jmethod object_ "onMotionGestureEvent" (\() -> (onMotionGestureEvent_impl (javaCast object_ :: GDFormInput))) () a1

onMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_super object_ a1 = (onMotionGestureEvent_impl (javaCast object_ :: GDFormInput)) a1

onMotionGestureEvent_impl :: GDFormInput -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_impl this motionGestureEvent = do
        pure ()


onScrolledMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent object_ a1 = jmethod object_ "onScrolledMotionGestureEvent" (\() -> (onScrolledMotionGestureEvent_impl (javaCast object_ :: GDFormInput))) () a1

onScrolledMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent_super object_ a1 = (onScrolledMotionGestureEvent_impl (javaCast object_ :: GDFormInput)) a1

onScrolledMotionGestureEvent_impl :: GDFormInput -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent_impl this motionGestureEvent = do
        pure ()


keyPressed :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed object_ a1 = jmethod object_ "keyPressed" (\() -> (keyPressed_impl (javaCast object_ :: GDFormInput))) () a1

keyPressed_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed_super object_ a1 = (keyPressed_impl (javaCast object_ :: GDFormInput)) a1

keyPressed_impl :: GDFormInput -> Int -> IO (())
keyPressed_impl this keyCode = do
        pure ()


keyReleased :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyReleased object_ a1 = jmethod object_ "keyReleased" (\() -> (keyReleased_impl (javaCast object_ :: GDFormInput))) () a1

keyReleased_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyReleased_super object_ a1 = (keyReleased_impl (javaCast object_ :: GDFormInput)) a1

keyReleased_impl :: GDFormInput -> Int -> IO (())
keyReleased_impl this keyCode = do
        pure ()


keyPressedByDevice :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyPressedByDevice object_ a1 a2 = jmethod object_ "keyPressedByDevice" (\() -> (keyPressedByDevice_impl (javaCast object_ :: GDFormInput))) () a1 a2

keyPressedByDevice_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyPressedByDevice_super object_ a1 a2 = (keyPressedByDevice_impl (javaCast object_ :: GDFormInput)) a1 a2

keyPressedByDevice_impl :: GDFormInput -> Int -> Int -> IO (())
keyPressedByDevice_impl this keyCode deviceId = do
        pure ()


keyReleasedByDevice :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyReleasedByDevice object_ a1 a2 = jmethod object_ "keyReleasedByDevice" (\() -> (keyReleasedByDevice_impl (javaCast object_ :: GDFormInput))) () a1 a2

keyReleasedByDevice_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyReleasedByDevice_super object_ a1 a2 = (keyReleasedByDevice_impl (javaCast object_ :: GDFormInput)) a1 a2

keyReleasedByDevice_impl :: GDFormInput -> Int -> Int -> IO (())
keyReleasedByDevice_impl this keyCode deviceId = do
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDFormInput))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDFormInput))

reset_impl :: GDFormInput -> IO (())
reset_impl this = do
        pure ()


