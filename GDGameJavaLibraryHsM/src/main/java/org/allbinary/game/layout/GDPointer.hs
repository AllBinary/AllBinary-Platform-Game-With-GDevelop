{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
module GDPointer where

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

default (Int, Int64, Double)

data GDPointer = GDPointer
    { header_ :: JavaHeader
    , visible :: IORef (Bool)
    , latestButtonField :: IORef (Int)
    , rightPressesField :: IORef (Int)
    }

instance JavaNull GDPointer where
    javaNull = javaNullRecord "GDPointer"

instance JavaEquals GDPointer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPointer where
    (==) = jrecordEquals

instance JavaObjectClass GDPointer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDPointer"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "visible" GDPointer a where
    jfieldOf object = object.visible

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "latestButtonField" GDPointer a where
    jfieldOf object = object.latestButtonField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "rightPressesField" GDPointer a where
    jfieldOf object = object.rightPressesField

instance_ :: IORef (GDPointer)
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPointer
newRecord_ = do
    header_ <- newJavaHeader
    visible <- newIORef False
    latestButtonField <- newIORef 0
    rightPressesField <- newIORef 0
    let this = GDPointer header_ visible latestButtonField rightPressesField
    jregisterLevel header_ this
    jregisterMethod header_ "watchButtons" (\() -> watchButtons_impl this)
    jregisterMethod header_ "recordButton" (\() -> recordButton_impl this)
    jregisterMethod header_ "rightPresses" (\() -> rightPresses_impl this)
    jregisterMethod header_ "latestButton" (\() -> latestButton_impl this)
    jregisterMethod header_ "setVisible" (\() -> setVisible_impl this)
    jregisterMethod header_ "updateCursor" (\() -> updateCursor_impl this)
    pure this

initFields_ :: GDPointer -> IO ()
initFields_ this = do
    jset this.visible (True)
    jset this.latestButtonField (1)
    pure ()

new_ :: IO GDPointer
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPointer -> IO ()
init_ this = do
    initFields_ this


watchButtons :: (JavaObjectClass this_) => this_ -> IO (())
watchButtons object_ = jmethod object_ "watchButtons" (\() -> (watchButtons_impl (javaCast object_ :: GDPointer))) ()

watchButtons_super :: (JavaObjectClass this_) => this_ -> IO (())
watchButtons_super object_ = (watchButtons_impl (javaCast object_ :: GDPointer))

watchButtons_impl :: GDPointer -> IO (())
watchButtons_impl this = do
        pure ()


recordButton :: (JavaObjectClass this_) => this_ -> Int -> IO (())
recordButton object_ a1 = jmethod object_ "recordButton" (\() -> (recordButton_impl (javaCast object_ :: GDPointer))) () a1

recordButton_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
recordButton_super object_ a1 = (recordButton_impl (javaCast object_ :: GDPointer)) a1

recordButton_impl :: GDPointer -> Int -> IO (())
recordButton_impl this !button = do
        when (button == 3) $ do
            jset (this).rightPressesField ((jint ((jget (this).rightPressesField) + 1)))
        jset (this).latestButtonField (button)
        pure ()


rightPresses :: (JavaObjectClass this_) => this_ -> IO (Int)
rightPresses object_ = jmethod object_ "rightPresses" (\() -> (rightPresses_impl (javaCast object_ :: GDPointer))) ()

rightPresses_super :: (JavaObjectClass this_) => this_ -> IO (Int)
rightPresses_super object_ = (rightPresses_impl (javaCast object_ :: GDPointer))

rightPresses_impl :: GDPointer -> IO (Int)
rightPresses_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).rightPressesField)) :: Int32) :: Int))


latestButton :: (JavaObjectClass this_) => this_ -> IO (Int)
latestButton object_ = jmethod object_ "latestButton" (\() -> (latestButton_impl (javaCast object_ :: GDPointer))) ()

latestButton_super :: (JavaObjectClass this_) => this_ -> IO (Int)
latestButton_super object_ = (latestButton_impl (javaCast object_ :: GDPointer))

latestButton_impl :: GDPointer -> IO (Int)
latestButton_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).latestButtonField)) :: Int32) :: Int))


getInstance :: IO (GDPointer)
getInstance = do
        jpure ((jget GDPointer.instance_))


install :: GDPointer -> IO (())
install pointer = do
        jset GDPointer.instance_ (pointer)
        pure ()


setVisible :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setVisible object_ a1 = jmethod object_ "setVisible" (\() -> (setVisible_impl (javaCast object_ :: GDPointer))) () a1

setVisible_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setVisible_super object_ a1 = (setVisible_impl (javaCast object_ :: GDPointer)) a1

setVisible_impl :: GDPointer -> Bool -> IO (())
setVisible_impl this !show = do
        readIORef (this).visible >>= \javaGuardValue_ -> when (javaGuardValue_ /= show) $ do
            jset (this).visible (show)
            Control.Monad.void (GDPointer.updateCursor this show)
        pure ()


updateCursor :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
updateCursor object_ a1 = jmethod object_ "updateCursor" (\() -> (updateCursor_impl (javaCast object_ :: GDPointer))) () a1

updateCursor_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
updateCursor_super object_ a1 = (updateCursor_impl (javaCast object_ :: GDPointer)) a1

updateCursor_impl :: GDPointer -> Bool -> IO (())
updateCursor_impl this !show = do
        pure ()


