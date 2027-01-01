{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module Slot where

import Prelude hiding (id)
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
import qualified ArrayList -- java.util.ArrayList
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data Slot = Slot
    { header_ :: JavaHeader
    , id :: IORef (String)
    , name :: IORef (String)
    , key :: IORef (String)
    , icon :: IORef (Int)
    , interval :: IORef (Int64)
    , deadline :: IORef (Int64)
    , maximum :: IORef (Int)
    , charges :: IORef (Int)
    , locked :: IORef (Bool)
    , highlighted :: IORef (Bool)
    , triggered :: IORef (Bool)
    , held :: IORef (Bool)
    }

instance JavaNull Slot where
    javaNull = javaNullRecord "Slot"

instance JavaEquals Slot where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Slot where
    (==) = jrecordEquals

instance JavaObjectClass Slot where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.Slot"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "id" Slot a where
    jfieldOf object = object.id

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" Slot a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "key" Slot a where
    jfieldOf object = object.key

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "icon" Slot a where
    jfieldOf object = object.icon

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "interval" Slot a where
    jfieldOf object = object.interval

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "deadline" Slot a where
    jfieldOf object = object.deadline

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "maximum" Slot a where
    jfieldOf object = object.maximum

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "charges" Slot a where
    jfieldOf object = object.charges

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "locked" Slot a where
    jfieldOf object = object.locked

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "highlighted" Slot a where
    jfieldOf object = object.highlighted

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "triggered" Slot a where
    jfieldOf object = object.triggered

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "held" Slot a where
    jfieldOf object = object.held

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Slot
newRecord_ = do
    header_ <- newJavaHeader
    id <- newIORef ""
    name <- newIORef ""
    key <- newIORef ""
    icon <- newIORef 0
    interval <- newIORef 0
    deadline <- newIORef 0
    maximum <- newIORef 0
    charges <- newIORef 0
    locked <- newIORef False
    highlighted <- newIORef False
    triggered <- newIORef False
    held <- newIORef False
    let this = Slot header_ id name key icon interval deadline maximum charges locked highlighted triggered held
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "advance" (\() -> advance_impl this)
    jregisterMethod header_ "trigger" (\() -> trigger_impl this)
    pure this

initFields_ :: Slot -> IO ()
initFields_ this = do
    jset this.id ("")
    jset this.name ("")
    jset this.key ("")
    pure ()

new_ :: IO Slot
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Slot -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: Slot))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: Slot))

reset_impl :: Slot -> IO (())
reset_impl this = do
        jset (this).deadline (0)
        jset (this).charges ((jget (this).maximum))
        pure ()


advance :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
advance object_ a1 = jmethod object_ "advance" (\() -> (advance_impl (javaCast object_ :: Slot))) () a1

advance_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
advance_super object_ a1 = (advance_impl (javaCast object_ :: Slot)) a1

advance_impl :: Slot -> Int64 -> IO (())
advance_impl this !now = do
    javaCatchReturn $ do
        jset (this).triggered (False)
        when (((jget (this).deadline) == 0) || ((jget (this).deadline) > now)) $ do
            javaReturn (())
        when (((jget (this).maximum) > 0) && ((jget (this).charges) < (jget (this).maximum))) $ do
            jset (this).charges (jint ((jget (this).charges) + 1))
        jset (this).deadline ((if ((jget (this).charges) < (jget (this).maximum)) then (now + (jget (this).interval)) else 0))
    pure ()


trigger :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
trigger object_ a1 = jmethod object_ "trigger" (\() -> (trigger_impl (javaCast object_ :: Slot))) () a1

trigger_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
trigger_super object_ a1 = (trigger_impl (javaCast object_ :: Slot)) a1

trigger_impl :: Slot -> Int64 -> IO (())
trigger_impl this !now = do
    javaCatchReturn $ do
        when (((jget (this).locked) || (jget (this).triggered)) || ((if ((jget (this).maximum) == 0) then ((jget (this).deadline) > now) else ((jget (this).charges) == 0)))) $ do
            javaReturn (())
        readIORef (this).maximum >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            jset (this).charges (jint ((jget (this).charges) - 1))
        when (((jget (this).interval) > 0) && ((jget (this).deadline) == 0)) $ do
            jset (this).deadline ((now + (jget (this).interval)))
        jset (this).triggered (True)
    pure ()


