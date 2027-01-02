{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDWeaponHudSlot where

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
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDWeaponHudSlot = GDWeaponHudSlot
    { header_ :: JavaHeader
    , name :: IORef (String)
    , magazine :: IORef (Int)
    , capacity :: IORef (Int)
    , reserve :: IORef (Int)
    , locked :: IORef (Bool)
    }

instance JavaNull GDWeaponHudSlot where
    javaNull = javaNullRecord "GDWeaponHudSlot"

instance JavaEquals GDWeaponHudSlot where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDWeaponHudSlot where
    (==) = jrecordEquals

instance JavaObjectClass GDWeaponHudSlot where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDWeaponHudSlot"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDWeaponHudSlot a where
    jfieldOf object = object.name

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "magazine" GDWeaponHudSlot a where
    jfieldOf object = object.magazine

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "capacity" GDWeaponHudSlot a where
    jfieldOf object = object.capacity

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "reserve" GDWeaponHudSlot a where
    jfieldOf object = object.reserve

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "locked" GDWeaponHudSlot a where
    jfieldOf object = object.locked

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDWeaponHudSlot
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    magazine <- newIORef 0
    capacity <- newIORef 0
    reserve <- newIORef 0
    locked <- newIORef False
    let this = GDWeaponHudSlot header_ name magazine capacity reserve locked
    jregisterLevel header_ this
    pure this

initFields_ :: GDWeaponHudSlot -> IO ()
initFields_ this = do
    jset this.name ("")
    pure ()

new_ :: IO GDWeaponHudSlot
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDWeaponHudSlot -> IO ()
init_ this = do
    initFields_ this


