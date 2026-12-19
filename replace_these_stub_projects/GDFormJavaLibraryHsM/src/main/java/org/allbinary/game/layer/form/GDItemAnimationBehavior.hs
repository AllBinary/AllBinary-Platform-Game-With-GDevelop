{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form
module GDItemAnimationBehavior (module GDItemAnimationBehavior, module GDAnimationBehaviorBase) where

import GDAnimationBehaviorBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, select, select_super, select_impl, onMotionGestureEvent, onMotionGestureEvent_super, onMotionGestureEvent_impl, keyPressed, keyPressed_super, keyPressed_impl, isFocusable, isFocusable_super, isFocusable_impl, setFocus, setFocus_super, setFocus_impl, hasFocus_Method, hasFocus_Method_super, hasFocus_Method_impl, traverse, traverse_super, traverse_impl, gameKeyFactory, hasFocus)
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
import qualified GameKey -- org.allbinary.game.input.GameKey
import qualified GameKeyFactory -- org.allbinary.game.input.GameKeyFactory
import qualified GDAnimationBehaviorBase -- org.allbinary.game.layer.GDAnimationBehaviorBase
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent

default (Int, Int64, Double)

data GDItemAnimationBehavior = GDItemAnimationBehavior
    { header_ :: JavaHeader
    , base :: GDAnimationBehaviorBase.GDAnimationBehaviorBase
    , gameKeyFactory :: IORef (GameKeyFactory.GameKeyFactory)
    , hasFocus :: IORef (Bool)
    }

instance JavaNull GDItemAnimationBehavior where
    javaNull = javaNullRecord "GDItemAnimationBehavior"

instance JavaEquals GDItemAnimationBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDItemAnimationBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDItemAnimationBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.form.GDItemAnimationBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDAnimationBehaviorBase.GDAnimationBehaviorBase) a => JavaFieldOf.JFieldOf n GDItemAnimationBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GameKeyFactory.GameKeyFactory)) => JavaFieldOf.JFieldOf "gameKeyFactory" GDItemAnimationBehavior a where
    jfieldOf object = object.gameKeyFactory

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hasFocus" GDItemAnimationBehavior a where
    jfieldOf object = object.hasFocus

newRecord_ :: IO GDItemAnimationBehavior
newRecord_ = do
    base <- GDAnimationBehaviorBase.newRecord_
    let header_ = base.header_
    gameKeyFactory <- newIORef javaNull
    hasFocus <- newIORef False
    let this = GDItemAnimationBehavior header_ base gameKeyFactory hasFocus
    jregisterLevel header_ this
    jregisterMethod header_ "select" (\() -> select_impl this)
    jregisterMethod header_ "onMotionGestureEvent" (\() -> onMotionGestureEvent_impl this)
    jregisterMethod header_ "keyPressed" (\() -> keyPressed_impl this)
    jregisterMethod header_ "isFocusable" (\() -> isFocusable_impl this)
    jregisterMethod header_ "setFocus" (\() -> setFocus_impl this)
    jregisterMethod header_ "hasFocus" (\() -> hasFocus_Method_impl this)
    jregisterMethod header_ "traverse" (\() -> traverse_impl this)
    pure this

initFields_ :: GDItemAnimationBehavior -> IO ()
initFields_ this = do
    jset this.gameKeyFactory =<< (GameKeyFactory.getInstance)
    pure ()

new_ :: IO GDItemAnimationBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDItemAnimationBehavior -> IO ()
init_ this = do
    GDAnimationBehaviorBase.init_ this.base
    initFields_ this


select :: (JavaObjectClass this_) => this_ -> GameKey.GameKey -> Int -> IO (Int)
select object_ a1 a2 = jmethod object_ "select" (\() -> (select_impl (javaCast object_ :: GDItemAnimationBehavior))) () a1 a2

select_super :: (JavaObjectClass this_) => this_ -> GameKey.GameKey -> Int -> IO (Int)
select_super object_ a1 a2 = (select_impl (javaCast object_ :: GDItemAnimationBehavior)) a1 a2

select_impl :: GDItemAnimationBehavior -> GameKey.GameKey -> Int -> IO (Int)
select_impl this gameKey keyCode = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


onMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent object_ a1 = jmethod object_ "onMotionGestureEvent" (\() -> (onMotionGestureEvent_impl (javaCast object_ :: GDItemAnimationBehavior))) () a1

onMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_super object_ a1 = (onMotionGestureEvent_impl (javaCast object_ :: GDItemAnimationBehavior)) a1

onMotionGestureEvent_impl :: GDItemAnimationBehavior -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_impl this motionGestureEvent = do
        pure ()


keyPressed :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed object_ a1 = jmethod object_ "keyPressed" (\() -> (keyPressed_impl (javaCast object_ :: GDItemAnimationBehavior))) () a1

keyPressed_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed_super object_ a1 = (keyPressed_impl (javaCast object_ :: GDItemAnimationBehavior)) a1

keyPressed_impl :: GDItemAnimationBehavior -> Int -> IO (())
keyPressed_impl this keyCode = do
        pure ()


isFocusable :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFocusable object_ = jmethod object_ "isFocusable" (\() -> (isFocusable_impl (javaCast object_ :: GDItemAnimationBehavior))) ()

isFocusable_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFocusable_super object_ = (isFocusable_impl (javaCast object_ :: GDItemAnimationBehavior))

isFocusable_impl :: GDItemAnimationBehavior -> IO (Bool)
isFocusable_impl this = do
        jpure (True)


setFocus :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFocus object_ a1 = jmethod object_ "setFocus" (\() -> (setFocus_impl (javaCast object_ :: GDItemAnimationBehavior))) () a1

setFocus_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFocus_super object_ a1 = (setFocus_impl (javaCast object_ :: GDItemAnimationBehavior)) a1

setFocus_impl :: GDItemAnimationBehavior -> Bool -> IO (())
setFocus_impl this hasFocus = do
        jset (this).hasFocus (hasFocus)
        pure ()


hasFocus_Method :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasFocus_Method object_ = jmethod object_ "hasFocus" (\() -> (hasFocus_Method_impl (javaCast object_ :: GDItemAnimationBehavior))) ()

hasFocus_Method_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasFocus_Method_super object_ = (hasFocus_Method_impl (javaCast object_ :: GDItemAnimationBehavior))

hasFocus_Method_impl :: GDItemAnimationBehavior -> IO (Bool)
hasFocus_Method_impl this = do
        jpure ((jget (this).hasFocus))


traverse :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Bool -> IO (Int)
traverse object_ a1 a2 a3 a4 = jmethod object_ "traverse" (\() -> (traverse_impl (javaCast object_ :: GDItemAnimationBehavior))) () a1 a2 a3 a4

traverse_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Bool -> IO (Int)
traverse_super object_ a1 a2 a3 a4 = (traverse_impl (javaCast object_ :: GDItemAnimationBehavior)) a1 a2 a3 a4

traverse_impl :: GDItemAnimationBehavior -> Int -> Int -> Int -> Bool -> IO (Int)
traverse_impl this gameKeyCode top bottom action = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


