{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDEventForcesMotion where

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
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDEventForcesMotion = GDEventForcesMotion
    { header_ :: JavaHeader
    , vx :: IORef (Double)
    , vy :: IORef (Double)
    , xFraction :: IORef (Double)
    , yFraction :: IORef (Double)
    , angleFraction :: IORef (Double)
    , impulseFrame :: IORef (Int64)
    , frameX :: IORef (Double)
    , frameY :: IORef (Double)
    }

instance JavaNull GDEventForcesMotion where
    javaNull = javaNullRecord "GDEventForcesMotion"

instance JavaEquals GDEventForcesMotion where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDEventForcesMotion where
    (==) = jrecordEquals

instance JavaObjectClass GDEventForcesMotion where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDEventForcesMotion"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vx" GDEventForcesMotion a where
    jfieldOf object = object.vx

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vy" GDEventForcesMotion a where
    jfieldOf object = object.vy

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "xFraction" GDEventForcesMotion a where
    jfieldOf object = object.xFraction

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "yFraction" GDEventForcesMotion a where
    jfieldOf object = object.yFraction

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "angleFraction" GDEventForcesMotion a where
    jfieldOf object = object.angleFraction

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "impulseFrame" GDEventForcesMotion a where
    jfieldOf object = object.impulseFrame

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "frameX" GDEventForcesMotion a where
    jfieldOf object = object.frameX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "frameY" GDEventForcesMotion a where
    jfieldOf object = object.frameY

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDEventForcesMotion
newRecord_ = do
    header_ <- newJavaHeader
    vx <- newIORef 0.0
    vy <- newIORef 0.0
    xFraction <- newIORef 0.0
    yFraction <- newIORef 0.0
    angleFraction <- newIORef 0.0
    impulseFrame <- newIORef 0
    frameX <- newIORef 0.0
    frameY <- newIORef 0.0
    let this = GDEventForcesMotion header_ vx vy xFraction yFraction angleFraction impulseFrame frameX frameY
    jregisterLevel header_ this
    pure this

initFields_ :: GDEventForcesMotion -> IO ()
initFields_ this = do
    jset this.impulseFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_ :: IO GDEventForcesMotion
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDEventForcesMotion -> IO ()
init_ this = do
    initFields_ this


