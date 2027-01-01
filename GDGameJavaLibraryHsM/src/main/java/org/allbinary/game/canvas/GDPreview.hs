{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPreview where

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

data GDPreview = GDPreview
    { header_ :: JavaHeader
    }

instance JavaNull GDPreview where
    javaNull = javaNullRecord "GDPreview"

instance JavaEquals GDPreview where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPreview where
    (==) = jrecordEquals

instance JavaObjectClass GDPreview where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPreview"

service :: IORef (GDPreview)
{-# NOINLINE service #-}
service = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPreview
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDPreview header_
    jregisterLevel header_ this
    jregisterMethod header_ "load" (\() -> load_impl this)
    jregisterMethod header_ "show" (\() -> show_j0_impl this)
    jregisterMethod header_ "show_2" (\() -> show_j2_impl this)
    pure this

initFields_ :: GDPreview -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDPreview
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPreview -> IO ()
init_ this = do
    initFields_ this


install :: GDPreview -> IO (())
install service = do
        jset GDPreview.service (service)
        pure ()


getInstance :: IO (GDPreview)
getInstance = do
        jpure ((jget GDPreview.service))


load :: (JavaObjectClass this_) => this_ -> String -> IO (())
load object_ a1 = jmethod object_ "load" (\() -> (load_impl (javaCast object_ :: GDPreview))) () a1

load_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
load_super object_ a1 = (load_impl (javaCast object_ :: GDPreview)) a1

load_impl :: GDPreview -> String -> IO (())
load_impl this !path = do
        pure ()


show_j0 :: (JavaObjectClass this_) => this_ -> IO (())
show_j0 object_ = jmethod object_ "show" (\() -> (show_j0_impl (javaCast object_ :: GDPreview))) ()

show_j0_super :: (JavaObjectClass this_) => this_ -> IO (())
show_j0_super object_ = (show_j0_impl (javaCast object_ :: GDPreview))

show_j0_impl :: GDPreview -> IO (())
show_j0_impl this = do
        pure ()


show_j2 :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
show_j2 object_ a1 a2 = jmethod object_ "show_2" (\() -> (show_j2_impl (javaCast object_ :: GDPreview))) () a1 a2

show_j2_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
show_j2_super object_ a1 a2 = (show_j2_impl (javaCast object_ :: GDPreview)) a1 a2

show_j2_impl :: GDPreview -> String -> String -> IO (())
show_j2_impl this !path !text = do
        pure ()

-- The Java overloads of show by their parameter count
class JArity_GDPreview_show f_ where
    show :: f_
instance (JavaObjectClass this_, r_ ~ (())) => JArity_GDPreview_show (this_ -> IO r_) where
    show = show_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), r_ ~ (())) => JArity_GDPreview_show (this_ -> a1 -> a2 -> IO r_) where
    show = show_j2


