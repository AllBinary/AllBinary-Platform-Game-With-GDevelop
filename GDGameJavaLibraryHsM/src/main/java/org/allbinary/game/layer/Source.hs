{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module Source where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data Source = Source
    { header_ :: JavaHeader
    }

instance JavaNull Source where
    javaNull = javaNullRecord "Source"

instance JavaEquals Source where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Source where
    (==) = jrecordEquals

instance JavaObjectClass Source where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.Source"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Source
newRecord_ = do
    header_ <- newJavaHeader
    let this = Source header_
    jregisterLevel header_ this
    jregisterMethod header_ "load" (\() -> load_impl this)
    pure this

initFields_ :: Source -> IO ()
initFields_ this = do
    pure ()

new_ :: IO Source
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Source -> IO ()
init_ this = do
    initFields_ this


-- throws Exception
load :: (JavaObjectClass this_) => this_ -> String -> IO (Image.Image)
load object_ a1 = jmethod object_ "load" (\() -> (load_impl (javaCast object_ :: Source))) () a1

load_super :: (JavaObjectClass this_) => this_ -> String -> IO (Image.Image)
load_super object_ a1 = (load_impl (javaCast object_ :: Source)) a1

load_impl :: Source -> String -> IO (Image.Image)
load_impl this !resource = do
        (Image.createImage_j1 (jconcatStrings [("/"), (resource)]))


