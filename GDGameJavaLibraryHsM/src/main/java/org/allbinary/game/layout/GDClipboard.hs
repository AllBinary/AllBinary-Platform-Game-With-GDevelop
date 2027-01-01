{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
module GDClipboard where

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

data GDClipboard = GDClipboard
    { header_ :: JavaHeader
    }

instance JavaNull GDClipboard where
    javaNull = javaNullRecord "GDClipboard"

instance JavaEquals GDClipboard where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDClipboard where
    (==) = jrecordEquals

instance JavaObjectClass GDClipboard where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDClipboard"

instance_ :: IORef (GDClipboard)
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDClipboard
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDClipboard header_
    jregisterLevel header_ this
    jregisterMethod header_ "watchPaste" (\() -> watchPaste_impl this)
    pure this

initFields_ :: GDClipboard -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDClipboard
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDClipboard -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDClipboard)
getInstance = do
        jpure ((jget GDClipboard.instance_))


install :: GDClipboard -> IO (())
install clipboard = do
        jset GDClipboard.instance_ (clipboard)
        pure ()


watchPaste :: (JavaObjectClass this_) => this_ -> IO (())
watchPaste object_ = jmethod object_ "watchPaste" (\() -> (watchPaste_impl (javaCast object_ :: GDClipboard))) ()

watchPaste_super :: (JavaObjectClass this_) => this_ -> IO (())
watchPaste_super object_ = (watchPaste_impl (javaCast object_ :: GDClipboard))

watchPaste_impl :: GDClipboard -> IO (())
watchPaste_impl this = do
        pure ()


