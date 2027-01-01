{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDTextInputFocus where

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
import qualified GDAnimationBehaviorBase -- same package or java.lang
import qualified GDTwodBehavior -- same package or java.lang
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDTextInputFocus = GDTextInputFocus
    { header_ :: JavaHeader
    }

instance JavaNull GDTextInputFocus where
    javaNull = javaNullRecord "GDTextInputFocus"

instance JavaEquals GDTextInputFocus where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTextInputFocus where
    (==) = jrecordEquals

instance JavaObjectClass GDTextInputFocus where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDTextInputFocus"

kEY_NONE :: Int
kEY_NONE = 0

kEY_BACKSPACE :: Int
kEY_BACKSPACE = 1

kEY_DELETE :: Int
kEY_DELETE = 2

kEY_LEFT :: Int
kEY_LEFT = 3

kEY_RIGHT :: Int
kEY_RIGHT = 4

kEY_HOME :: Int
kEY_HOME = 5

kEY_END :: Int
kEY_END = 6

kEY_ENTER :: Int
kEY_ENTER = 7

kEY_ESCAPE :: Int
kEY_ESCAPE = 8

service :: IORef (GDTextInputFocus)
{-# NOINLINE service #-}
service = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTextInputFocus
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDTextInputFocus header_
    jregisterLevel header_ this
    jregisterMethod header_ "focus" (\() -> focus_impl this)
    jregisterMethod header_ "click" (\() -> click_impl this)
    jregisterMethod header_ "submissions" (\() -> submissions_impl this)
    jregisterMethod header_ "press" (\() -> press_impl this)
    jregisterMethod header_ "key" (\() -> key_impl this)
    jregisterMethod header_ "copy" (\() -> copy_impl this)
    jregisterMethod header_ "paste" (\() -> paste_impl this)
    pure this

initFields_ :: GDTextInputFocus -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDTextInputFocus
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDTextInputFocus -> IO ()
init_ this = do
    initFields_ this


install :: GDTextInputFocus -> IO (())
install service = do
        jset GDTextInputFocus.service (service)
        pure ()


getInstance :: IO (GDTextInputFocus)
getInstance = do
        jpure ((jget GDTextInputFocus.service))


focus :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
focus object_ a1 = jmethod object_ "focus" (\() -> (focus_impl (javaCast object_ :: GDTextInputFocus))) () a1

focus_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
focus_super object_ a1 = (focus_impl (javaCast object_ :: GDTextInputFocus)) a1

focus_impl :: GDTextInputFocus -> GDGameLayer.GDGameLayer -> IO (())
focus_impl this layer = do
        Control.Monad.void (GDAnimationBehaviorBase.setFocus ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior layer)))))) True)
        pure ()


click :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
click object_ a1 a2 = jmethod object_ "click" (\() -> (click_impl (javaCast object_ :: GDTextInputFocus))) () a1 a2

click_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
click_super object_ a1 a2 = (click_impl (javaCast object_ :: GDTextInputFocus)) a1 a2

click_impl :: GDTextInputFocus -> GDGameLayer.GDGameLayer -> Bool -> IO (())
click_impl this layer !inside = do
        Control.Monad.void (GDAnimationBehaviorBase.setFocus ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior layer)))))) inside)
        pure ()


submissions :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
submissions object_ a1 = jmethod object_ "submissions" (\() -> (submissions_impl (javaCast object_ :: GDTextInputFocus))) () a1

submissions_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
submissions_super object_ a1 = (submissions_impl (javaCast object_ :: GDTextInputFocus)) a1

submissions_impl :: GDTextInputFocus -> GDGameLayer.GDGameLayer -> IO (Int)
submissions_impl this layer = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


press :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> IO (())
press object_ a1 a2 = jmethod object_ "press" (\() -> (press_impl (javaCast object_ :: GDTextInputFocus))) () a1 a2

press_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> IO (())
press_super object_ a1 a2 = (press_impl (javaCast object_ :: GDTextInputFocus)) a1 a2

press_impl :: GDTextInputFocus -> GDGameLayer.GDGameLayer -> Int -> IO (())
press_impl this layer !x = do
        pure ()


key :: (JavaObjectClass this_) => this_ -> Int -> Char -> Bool -> Bool -> IO (Bool)
key object_ a1 a2 a3 a4 = jmethod object_ "key" (\() -> (key_impl (javaCast object_ :: GDTextInputFocus))) () a1 a2 a3 a4

key_super :: (JavaObjectClass this_) => this_ -> Int -> Char -> Bool -> Bool -> IO (Bool)
key_super object_ a1 a2 a3 a4 = (key_impl (javaCast object_ :: GDTextInputFocus)) a1 a2 a3 a4

key_impl :: GDTextInputFocus -> Int -> Char -> Bool -> Bool -> IO (Bool)
key_impl this !key !character !isShift !isControl = do
        jpure (False)


copy :: (JavaObjectClass this_) => this_ -> Bool -> IO (String)
copy object_ a1 = jmethod object_ "copy" (\() -> (copy_impl (javaCast object_ :: GDTextInputFocus))) () a1

copy_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (String)
copy_super object_ a1 = (copy_impl (javaCast object_ :: GDTextInputFocus)) a1

copy_impl :: GDTextInputFocus -> Bool -> IO (String)
copy_impl this !isCut = do
        jpure ("")


paste :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
paste object_ a1 = jmethod object_ "paste" (\() -> (paste_impl (javaCast object_ :: GDTextInputFocus))) () a1

paste_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
paste_super object_ a1 = (paste_impl (javaCast object_ :: GDTextInputFocus)) a1

paste_impl :: GDTextInputFocus -> String -> IO (Bool)
paste_impl this !text = do
        jpure (False)


