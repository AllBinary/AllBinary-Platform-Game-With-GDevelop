{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDRelativePointer where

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
import qualified GPoint -- org.allbinary.graphics.GPoint

default (Int, Int64, Double)

data GDRelativePointer = GDRelativePointer
    { header_ :: JavaHeader
    , activeField :: IORef (Bool)
    , contact :: IORef (Bool)
    , releaseWithContact :: IORef (Bool)
    , contactId :: IORef (Int)
    , x :: IORef (Int)
    , y :: IORef (Int)
    , sampled :: IORef (Bool)
    , dx :: IORef (Double)
    , dy :: IORef (Double)
    , touchSpeed :: IORef (Double)
    }

instance JavaNull GDRelativePointer where
    javaNull = javaNullRecord "GDRelativePointer"

instance JavaEquals GDRelativePointer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRelativePointer where
    (==) = jrecordEquals

instance JavaObjectClass GDRelativePointer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDRelativePointer"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "activeField" GDRelativePointer a where
    jfieldOf object = object.activeField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "contact" GDRelativePointer a where
    jfieldOf object = object.contact

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "releaseWithContact" GDRelativePointer a where
    jfieldOf object = object.releaseWithContact

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "contactId" GDRelativePointer a where
    jfieldOf object = object.contactId

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x" GDRelativePointer a where
    jfieldOf object = object.x

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y" GDRelativePointer a where
    jfieldOf object = object.y

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "sampled" GDRelativePointer a where
    jfieldOf object = object.sampled

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "dx" GDRelativePointer a where
    jfieldOf object = object.dx

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "dy" GDRelativePointer a where
    jfieldOf object = object.dy

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "touchSpeed" GDRelativePointer a where
    jfieldOf object = object.touchSpeed

dEFAULT_TOUCH_SPEED :: Double
dEFAULT_TOUCH_SPEED = (2 :: Double)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDRelativePointer
newRecord_ = do
    header_ <- newJavaHeader
    activeField <- newIORef False
    contact <- newIORef False
    releaseWithContact <- newIORef False
    contactId <- newIORef 0
    x <- newIORef 0
    y <- newIORef 0
    sampled <- newIORef False
    dx <- newIORef 0.0
    dy <- newIORef 0.0
    touchSpeed <- newIORef 0.0
    let this = GDRelativePointer header_ activeField contact releaseWithContact contactId x y sampled dx dy touchSpeed
    jregisterLevel header_ this
    jregisterMethod header_ "active" (\() -> active_impl this)
    jregisterMethod header_ "request" (\() -> request_impl this)
    jregisterMethod header_ "exit" (\() -> exit_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "pressed" (\() -> pressed_impl this)
    jregisterMethod header_ "moved" (\() -> moved_impl this)
    jregisterMethod header_ "hover" (\() -> hover_impl this)
    jregisterMethod header_ "finishFrame" (\() -> finishFrame_impl this)
    pure this

initFields_ :: GDRelativePointer -> IO ()
initFields_ this = do
    jset this.touchSpeed (GDRelativePointer.dEFAULT_TOUCH_SPEED)
    pure ()

new_ :: IO GDRelativePointer
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRelativePointer -> IO ()
init_ this = do
    initFields_ this


active :: (JavaObjectClass this_) => this_ -> IO (Bool)
active object_ = jmethod object_ "active" (\() -> (active_impl (javaCast object_ :: GDRelativePointer))) ()

active_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
active_super object_ = (active_impl (javaCast object_ :: GDRelativePointer))

active_impl :: GDRelativePointer -> IO (Bool)
active_impl this = do
        jpure ((jget (this).activeField))


request :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
request object_ a1 a2 = jmethod object_ "request" (\() -> (request_impl (javaCast object_ :: GDRelativePointer))) () a1 a2

request_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
request_super object_ a1 a2 = (request_impl (javaCast object_ :: GDRelativePointer)) a1 a2

request_impl :: GDRelativePointer -> Int -> Int -> IO (())
request_impl this !mouseX !mouseY = do
    javaCatchReturn $ do
        readIORef (this).activeField >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        jset (this).activeField (True)
        jset (this).releaseWithContact ((jget (this).contact))
        readIORef (this).contact >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (this).x (mouseX)
            jset (this).y (mouseY)
        jset (this).sampled (True)
        jset (this).dx ((0 :: Double))
        jset (this).dy ((0 :: Double))
    pure ()


exit :: (JavaObjectClass this_) => this_ -> IO (())
exit object_ = jmethod object_ "exit" (\() -> (exit_impl (javaCast object_ :: GDRelativePointer))) ()

exit_super :: (JavaObjectClass this_) => this_ -> IO (())
exit_super object_ = (exit_impl (javaCast object_ :: GDRelativePointer))

exit_impl :: GDRelativePointer -> IO (())
exit_impl this = do
        jset (this).activeField (False)
        jset (this).releaseWithContact (False)
        jset (this).dx ((0 :: Double))
        jset (this).dy ((0 :: Double))
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDRelativePointer))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDRelativePointer))

reset_impl :: GDRelativePointer -> IO (())
reset_impl this = do
        Control.Monad.void (GDRelativePointer.exit this)
        jset (this).contact (False)
        jset (this).sampled (False)
        jset (this).touchSpeed (GDRelativePointer.dEFAULT_TOUCH_SPEED)
        pure ()


pressed :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> IO (())
pressed object_ a1 a2 = jmethod object_ "pressed" (\() -> (pressed_impl (javaCast object_ :: GDRelativePointer))) () a1 a2

pressed_super :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> IO (())
pressed_super object_ a1 a2 = (pressed_impl (javaCast object_ :: GDRelativePointer)) a1 a2

pressed_impl :: GDRelativePointer -> Int -> GPoint.GPoint -> IO (())
pressed_impl this !id point = do
    javaCatchReturn $ do
        readIORef (this).contact >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jget (this).contactId) /= id)) $ do
            javaReturn (())
        jset (this).contact (True)
        jset (this).contactId (id)
        assignedValue <- (GPoint.getX point)
        jset (this).x (assignedValue)
        assignedValue <- (GPoint.getY point)
        jset (this).y (assignedValue)
        jset (this).sampled (True)
    pure ()


moved :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Bool -> IO (())
moved object_ a1 a2 a3 = jmethod object_ "moved" (\() -> (moved_impl (javaCast object_ :: GDRelativePointer))) () a1 a2 a3

moved_super :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Bool -> IO (())
moved_super object_ a1 a2 a3 = (moved_impl (javaCast object_ :: GDRelativePointer)) a1 a2 a3

moved_impl :: GDRelativePointer -> Int -> GPoint.GPoint -> Bool -> IO (())
moved_impl this !id point !ended = do
    javaCatchReturn $ do
        when ((Prelude.not (jget (this).contact)) || (id /= (jget (this).contactId))) $ do
            javaReturn (())
        readIORef (this).activeField >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N67057 <- (GPoint.getX point)
            jset (this).dx (((jget (this).dx) + (((Prelude.fromIntegral ((jint (hoisted_N67057 - (jget (this).x)))))) * (jget (this).touchSpeed))))
            hoisted_N67155 <- (GPoint.getY point)
            jset (this).dy (((jget (this).dy) + (((Prelude.fromIntegral ((jint (hoisted_N67155 - (jget (this).y)))))) * (jget (this).touchSpeed))))
        assignedValue <- (GPoint.getX point)
        jset (this).x (assignedValue)
        assignedValue <- (GPoint.getY point)
        jset (this).y (assignedValue)
        jset (this).sampled (True)
        when ended $ do
            jset (this).contact (False)
            readIORef (this).releaseWithContact >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDRelativePointer.exit this)
    pure ()


hover :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
hover object_ a1 a2 = jmethod object_ "hover" (\() -> (hover_impl (javaCast object_ :: GDRelativePointer))) () a1 a2

hover_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
hover_super object_ a1 a2 = (hover_impl (javaCast object_ :: GDRelativePointer)) a1 a2

hover_impl :: GDRelativePointer -> Int -> Int -> IO (())
hover_impl this !mouseX !mouseY = do
    javaCatchReturn $ do
        when (((Prelude.not (jget (this).activeField)) || (jget (this).contact)) || (jget (this).sampled)) $ do
            javaReturn (())
        jset (this).dx (((jget (this).dx) + (Prelude.fromIntegral (jint (mouseX - (jget (this).x))))))
        jset (this).dy (((jget (this).dy) + (Prelude.fromIntegral (jint (mouseY - (jget (this).y))))))
        jset (this).x (mouseX)
        jset (this).y (mouseY)
        jset (this).sampled (True)
    pure ()


finishFrame :: (JavaObjectClass this_) => this_ -> IO (())
finishFrame object_ = jmethod object_ "finishFrame" (\() -> (finishFrame_impl (javaCast object_ :: GDRelativePointer))) ()

finishFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
finishFrame_super object_ = (finishFrame_impl (javaCast object_ :: GDRelativePointer))

finishFrame_impl :: GDRelativePointer -> IO (())
finishFrame_impl this = do
        jset (this).sampled (False)
        jset (this).dx ((0 :: Double))
        jset (this).dy ((0 :: Double))
        pure ()


