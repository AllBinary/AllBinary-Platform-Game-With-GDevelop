{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
module GDWindow where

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

data GDWindow = GDWindow
    { header_ :: JavaHeader
    }

instance JavaNull GDWindow where
    javaNull = javaNullRecord "GDWindow"

instance JavaEquals GDWindow where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDWindow where
    (==) = jrecordEquals

instance JavaObjectClass GDWindow where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDWindow"

instance_ :: IORef (GDWindow)
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDWindow
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDWindow header_
    jregisterLevel header_ this
    jregisterMethod header_ "watchClose" (\() -> watchClose_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    pure this

initFields_ :: GDWindow -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDWindow
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDWindow -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDWindow)
getInstance = do
        jpure ((jget GDWindow.instance_))


install :: GDWindow -> IO (())
install window = do
        jset GDWindow.instance_ (window)
        pure ()


watchClose :: (JavaObjectClass this_) => this_ -> IO (())
watchClose object_ = jmethod object_ "watchClose" (\() -> (watchClose_impl (javaCast object_ :: GDWindow))) ()

watchClose_super :: (JavaObjectClass this_) => this_ -> IO (())
watchClose_super object_ = (watchClose_impl (javaCast object_ :: GDWindow))

watchClose_impl :: GDWindow -> IO (())
watchClose_impl this = do
        pure ()


close :: (JavaObjectClass this_) => this_ -> IO (())
close object_ = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: GDWindow))) ()

close_super :: (JavaObjectClass this_) => this_ -> IO (())
close_super object_ = (close_impl (javaCast object_ :: GDWindow))

close_impl :: GDWindow -> IO (())
close_impl this = do
        pure ()


