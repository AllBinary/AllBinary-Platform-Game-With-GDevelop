{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module Particle where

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
import qualified Arrays -- java.util.Arrays
import qualified Random -- java.util.Random
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data Particle = Particle
    { header_ :: JavaHeader
    , x :: IORef (Double)
    , y :: IORef (Double)
    , vx :: IORef (Double)
    , vy :: IORef (Double)
    , age :: IORef (Double)
    , life :: IORef (Double)
    , spin :: IORef (Double)
    , bearing :: IORef (Double)
    }

instance JavaNull Particle where
    javaNull = javaNullRecord "Particle"

instance JavaEquals Particle where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Particle where
    (==) = jrecordEquals

instance JavaObjectClass Particle where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.Particle"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" Particle a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" Particle a where
    jfieldOf object = object.y

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vx" Particle a where
    jfieldOf object = object.vx

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vy" Particle a where
    jfieldOf object = object.vy

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "age" Particle a where
    jfieldOf object = object.age

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "life" Particle a where
    jfieldOf object = object.life

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "spin" Particle a where
    jfieldOf object = object.spin

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "bearing" Particle a where
    jfieldOf object = object.bearing

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Particle
newRecord_ = do
    header_ <- newJavaHeader
    x <- newIORef 0.0
    y <- newIORef 0.0
    vx <- newIORef 0.0
    vy <- newIORef 0.0
    age <- newIORef 0.0
    life <- newIORef 0.0
    spin <- newIORef 0.0
    bearing <- newIORef 0.0
    let this = Particle header_ x y vx vy age life spin bearing
    jregisterLevel header_ this
    pure this

initFields_ :: Particle -> IO ()
initFields_ this = do
    pure ()

new_ :: IO Particle
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Particle -> IO ()
init_ this = do
    initFields_ this


