{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDTopDownMotionMotion where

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
import qualified HashMap -- java.util.HashMap
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDTopDownMotionMotion = GDTopDownMotionMotion
    { header_ :: JavaHeader
    , vx :: IORef (Double)
    , vy :: IORef (Double)
    , remainderX :: IORef (Double)
    , remainderY :: IORef (Double)
    , remainderAngle :: IORef (Double)
    , movementAngle :: IORef (Double)
    , speedSetting :: IORef (Double)
    , decelerationSetting :: IORef (Double)
    , defaultControls :: IORef (Int)
    , controls :: IORef (Int)
    , cellSize :: IORef (Int)
    , offsetX :: IORef (Int)
    , offsetY :: IORef (Int)
    , brakingX :: IORef (Bool)
    , brakingY :: IORef (Bool)
    , pixelIsometric :: IORef (Bool)
    , navigationCollision :: IORef (Bool)
    , targetX :: IORef (Int)
    , targetY :: IORef (Int)
    , barriers :: IORef (ArrayList.ArrayList)
    }

instance JavaNull GDTopDownMotionMotion where
    javaNull = javaNullRecord "GDTopDownMotionMotion"

instance JavaEquals GDTopDownMotionMotion where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTopDownMotionMotion where
    (==) = jrecordEquals

instance JavaObjectClass GDTopDownMotionMotion where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDTopDownMotionMotion"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vx" GDTopDownMotionMotion a where
    jfieldOf object = object.vx

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vy" GDTopDownMotionMotion a where
    jfieldOf object = object.vy

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "remainderX" GDTopDownMotionMotion a where
    jfieldOf object = object.remainderX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "remainderY" GDTopDownMotionMotion a where
    jfieldOf object = object.remainderY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "remainderAngle" GDTopDownMotionMotion a where
    jfieldOf object = object.remainderAngle

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "movementAngle" GDTopDownMotionMotion a where
    jfieldOf object = object.movementAngle

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speedSetting" GDTopDownMotionMotion a where
    jfieldOf object = object.speedSetting

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "decelerationSetting" GDTopDownMotionMotion a where
    jfieldOf object = object.decelerationSetting

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "defaultControls" GDTopDownMotionMotion a where
    jfieldOf object = object.defaultControls

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "controls" GDTopDownMotionMotion a where
    jfieldOf object = object.controls

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "cellSize" GDTopDownMotionMotion a where
    jfieldOf object = object.cellSize

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "offsetX" GDTopDownMotionMotion a where
    jfieldOf object = object.offsetX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "offsetY" GDTopDownMotionMotion a where
    jfieldOf object = object.offsetY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "brakingX" GDTopDownMotionMotion a where
    jfieldOf object = object.brakingX

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "brakingY" GDTopDownMotionMotion a where
    jfieldOf object = object.brakingY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pixelIsometric" GDTopDownMotionMotion a where
    jfieldOf object = object.pixelIsometric

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "navigationCollision" GDTopDownMotionMotion a where
    jfieldOf object = object.navigationCollision

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "targetX" GDTopDownMotionMotion a where
    jfieldOf object = object.targetX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "targetY" GDTopDownMotionMotion a where
    jfieldOf object = object.targetY

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "barriers" GDTopDownMotionMotion a where
    jfieldOf object = object.barriers

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTopDownMotionMotion
newRecord_ = do
    header_ <- newJavaHeader
    vx <- newIORef 0.0
    vy <- newIORef 0.0
    remainderX <- newIORef 0.0
    remainderY <- newIORef 0.0
    remainderAngle <- newIORef 0.0
    movementAngle <- newIORef 0.0
    speedSetting <- newIORef 0.0
    decelerationSetting <- newIORef 0.0
    defaultControls <- newIORef 0
    controls <- newIORef 0
    cellSize <- newIORef 0
    offsetX <- newIORef 0
    offsetY <- newIORef 0
    brakingX <- newIORef False
    brakingY <- newIORef False
    pixelIsometric <- newIORef False
    navigationCollision <- newIORef False
    targetX <- newIORef 0
    targetY <- newIORef 0
    barriers <- newIORef javaNull
    let this = GDTopDownMotionMotion header_ vx vy remainderX remainderY remainderAngle movementAngle speedSetting decelerationSetting defaultControls controls cellSize offsetX offsetY brakingX brakingY pixelIsometric navigationCollision targetX targetY barriers
    jregisterLevel header_ this
    pure this

initFields_ :: GDTopDownMotionMotion -> IO ()
initFields_ this = do
    jset this.speedSetting ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.decelerationSetting ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.defaultControls ((Prelude.negate 1))
    jset this.barriers =<< (ArrayList.new_)
    pure ()

new_ :: IO GDTopDownMotionMotion
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDTopDownMotionMotion -> IO ()
init_ this = do
    initFields_ this


