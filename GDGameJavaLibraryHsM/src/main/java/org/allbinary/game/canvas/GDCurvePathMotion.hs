{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDCurvePathMotion where

import Prelude hiding (repeat)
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
import qualified Track -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDCurvePathMotion = GDCurvePathMotion
    { header_ :: JavaHeader
    , track :: IORef (Track.Track)
    , x :: IORef (Double)
    , y :: IORef (Double)
    , repeat :: IORef (Bool)
    , speed :: IORef (Double)
    , target :: IORef (Double)
    , acceleration :: IORef (Double)
    , offset :: IORef (Double)
    , angle :: IORef (Double)
    }

instance JavaNull GDCurvePathMotion where
    javaNull = javaNullRecord "GDCurvePathMotion"

instance JavaEquals GDCurvePathMotion where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCurvePathMotion where
    (==) = jrecordEquals

instance JavaObjectClass GDCurvePathMotion where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDCurvePathMotion"

instance (a ~ (Track.Track)) => JavaFieldOf.JFieldOf "track" GDCurvePathMotion a where
    jfieldOf object = object.track

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" GDCurvePathMotion a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" GDCurvePathMotion a where
    jfieldOf object = object.y

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "repeat" GDCurvePathMotion a where
    jfieldOf object = object.repeat

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" GDCurvePathMotion a where
    jfieldOf object = object.speed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "target" GDCurvePathMotion a where
    jfieldOf object = object.target

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "acceleration" GDCurvePathMotion a where
    jfieldOf object = object.acceleration

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "offset" GDCurvePathMotion a where
    jfieldOf object = object.offset

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "angle" GDCurvePathMotion a where
    jfieldOf object = object.angle

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDCurvePathMotion
newRecord_ = do
    header_ <- newJavaHeader
    track <- newIORef javaNull
    x <- newIORef 0.0
    y <- newIORef 0.0
    repeat <- newIORef False
    speed <- newIORef 0.0
    target <- newIORef 0.0
    acceleration <- newIORef 0.0
    offset <- newIORef 0.0
    angle <- newIORef 0.0
    let this = GDCurvePathMotion header_ track x y repeat speed target acceleration offset angle
    jregisterLevel header_ this
    pure this

initFields_ :: GDCurvePathMotion -> IO ()
initFields_ this = do
    pure ()

new_3 :: Track.Track -> GDGameLayer.GDGameLayer -> Bool -> IO GDCurvePathMotion
new_3 track layer repeat = do
    this <- newRecord_
    init_3 this track layer repeat
    pure this

init_3 :: GDCurvePathMotion -> Track.Track -> GDGameLayer.GDGameLayer -> Bool -> IO ()
init_3 this track layer repeat = do
        initFields_ this
        jset (this).track (track)
        hoisted_N65953 <- (GDGameLayer.getXP layer)
        hoisted_N65988 <- (ArrayList.get ((jget (track).points)) 0)
        jset (this).x ((((Prelude.fromIntegral hoisted_N65953)) - (jindex (((javaCast hoisted_N65988 :: JavaArray (Double)))) (0))))
        hoisted_N66066 <- (GDGameLayer.getYP layer)
        hoisted_N66101 <- (ArrayList.get ((jget (track).points)) 0)
        jset (this).y ((((Prelude.fromIntegral hoisted_N66066)) - (jindex (((javaCast hoisted_N66101 :: JavaArray (Double)))) (1))))
        jset (this).repeat (repeat)
        pure ()


