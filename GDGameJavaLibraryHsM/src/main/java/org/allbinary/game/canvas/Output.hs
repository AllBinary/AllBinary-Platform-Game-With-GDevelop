{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Output where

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

data Output = Output
    { header_ :: JavaHeader
    }

instance JavaNull Output where
    javaNull = javaNullRecord "Output"

instance JavaEquals Output where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Output where
    (==) = jrecordEquals

instance JavaObjectClass Output where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Output"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Output
newRecord_ = do
    header_ <- newJavaHeader
    let this = Output header_
    jregisterLevel header_ this
    jregisterMethod header_ "vibrate" (\() -> vibrate_impl this)
    pure this

initFields_ :: Output -> IO ()
initFields_ this = do
    pure ()

new_ :: IO Output
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Output -> IO ()
init_ this = do
    initFields_ this


vibrate :: (JavaObjectClass this_) => this_ -> Int -> IO (())
vibrate object_ a1 = jmethod object_ "vibrate" (\() -> (vibrate_impl (javaCast object_ :: Output))) () a1

vibrate_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
vibrate_super object_ a1 = (vibrate_impl (javaCast object_ :: Output)) a1

vibrate_impl :: Output -> Int -> IO (())
vibrate_impl this !milliseconds = do
        pure ()


