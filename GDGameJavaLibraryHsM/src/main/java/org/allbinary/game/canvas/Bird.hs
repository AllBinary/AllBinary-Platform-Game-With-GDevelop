{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Bird where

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
import qualified Layer -- same package or java.lang
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data Bird = Bird
    { header_ :: JavaHeader
    , x :: IORef (Double)
    , y :: IORef (Double)
    , vx :: IORef (Double)
    , vy :: IORef (Double)
    , ax :: IORef (Double)
    , ay :: IORef (Double)
    , requestX :: IORef (Double)
    , requestY :: IORef (Double)
    , speed :: IORef (Double)
    , acceleration :: IORef (Double)
    , cohesion :: IORef (Double)
    , separation :: IORef (Double)
    , alignment :: IORef (Double)
    , cohesionRadius :: IORef (Double)
    , separationRadius :: IORef (Double)
    , alignmentRadius :: IORef (Double)
    , rotate :: IORef (Bool)
    , configured :: IORef (Bool)
    , changed :: IORef (Int)
    }

instance JavaNull Bird where
    javaNull = javaNullRecord "Bird"

instance JavaEquals Bird where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Bird where
    (==) = jrecordEquals

instance JavaObjectClass Bird where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Bird"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" Bird a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" Bird a where
    jfieldOf object = object.y

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vx" Bird a where
    jfieldOf object = object.vx

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vy" Bird a where
    jfieldOf object = object.vy

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "ax" Bird a where
    jfieldOf object = object.ax

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "ay" Bird a where
    jfieldOf object = object.ay

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "requestX" Bird a where
    jfieldOf object = object.requestX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "requestY" Bird a where
    jfieldOf object = object.requestY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" Bird a where
    jfieldOf object = object.speed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "acceleration" Bird a where
    jfieldOf object = object.acceleration

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cohesion" Bird a where
    jfieldOf object = object.cohesion

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "separation" Bird a where
    jfieldOf object = object.separation

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "alignment" Bird a where
    jfieldOf object = object.alignment

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cohesionRadius" Bird a where
    jfieldOf object = object.cohesionRadius

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "separationRadius" Bird a where
    jfieldOf object = object.separationRadius

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "alignmentRadius" Bird a where
    jfieldOf object = object.alignmentRadius

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "rotate" Bird a where
    jfieldOf object = object.rotate

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "configured" Bird a where
    jfieldOf object = object.configured

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "changed" Bird a where
    jfieldOf object = object.changed

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Bird
newRecord_ = do
    header_ <- newJavaHeader
    x <- newIORef 0.0
    y <- newIORef 0.0
    vx <- newIORef 0.0
    vy <- newIORef 0.0
    ax <- newIORef 0.0
    ay <- newIORef 0.0
    requestX <- newIORef 0.0
    requestY <- newIORef 0.0
    speed <- newIORef 0.0
    acceleration <- newIORef 0.0
    cohesion <- newIORef 0.0
    separation <- newIORef 0.0
    alignment <- newIORef 0.0
    cohesionRadius <- newIORef 0.0
    separationRadius <- newIORef 0.0
    alignmentRadius <- newIORef 0.0
    rotate <- newIORef False
    configured <- newIORef False
    changed <- newIORef 0
    let this = Bird header_ x y vx vy ax ay requestX requestY speed acceleration cohesion separation alignment cohesionRadius separationRadius alignmentRadius rotate configured changed
    jregisterLevel header_ this
    jregisterMethod header_ "point" (\() -> point_impl this)
    jregisterMethod header_ "steer" (\() -> steer_impl this)
    jregisterMethod header_ "move" (\() -> move_impl this)
    pure this

initFields_ :: Bird -> IO ()
initFields_ this = do
    jset this.speed ((360 :: Double))
    jset this.acceleration ((360 :: Double))
    jset this.cohesion ((1 :: Double))
    jset this.separation ((10 :: Double))
    jset this.alignment ((1 :: Double))
    jset this.cohesionRadius ((64 :: Double))
    jset this.separationRadius ((32 :: Double))
    jset this.alignmentRadius ((48 :: Double))
    jset this.rotate (True)
    pure ()

new_ :: IO Bird
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Bird -> IO ()
init_ this = do
    initFields_ this


point :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
point object_ a1 a2 a3 = jmethod object_ "point" (\() -> (point_impl (javaCast object_ :: Bird))) () a1 a2 a3

point_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
point_super object_ a1 a2 a3 = (point_impl (javaCast object_ :: Bird)) a1 a2 a3

point_impl :: Bird -> Double -> Double -> Double -> IO (())
point_impl this !dx !dy !weight = do
        length <- jpure ((jhypot dx dy))
        when (length > ((0 :: Double))) $ do
            jset (this).requestX (((jget (this).requestX) + ((weight * dx) / length)))
            jset (this).requestY (((jget (this).requestY) + ((weight * dy) / length)))
        pure ()


steer :: (JavaObjectClass this_) => this_ -> JavaArray (Bird) -> Int -> IO (())
steer object_ a1 a2 = jmethod object_ "steer" (\() -> (steer_impl (javaCast object_ :: Bird))) () a1 a2

steer_super :: (JavaObjectClass this_) => this_ -> JavaArray (Bird) -> Int -> IO (())
steer_super object_ a1 a2 = (steer_impl (javaCast object_ :: Bird)) a1 a2

steer_impl :: Bird -> JavaArray (Bird) -> Int -> IO (())
steer_impl this neighbors !size = do
        separateX <- newIORef =<< jpure ((0 :: Double) :: Double)
        separateY <- newIORef =<< jpure ((0 :: Double) :: Double)
        alignX <- newIORef =<< jpure ((0 :: Double) :: Double)
        alignY <- newIORef =<< jpure ((0 :: Double) :: Double)
        gatherX <- newIORef =<< jpure ((0 :: Double) :: Double)
        gatherY <- newIORef =<< jpure ((0 :: Double) :: Double)
        close <- jpure (((jget (this).separationRadius) * (jget (this).separationRadius)))
        parallel <- jpure (((jget (this).alignmentRadius) * (jget (this).alignmentRadius)))
        gather <- jpure (((jget (this).cohesionRadius) * (jget (this).cohesionRadius)))
        forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
            other <- jpure ((jindex neighbors (i)))
            when (other == this) $ do
                throwIO JavaContinue
            dx <- jpure (((jget (other).x) - (jget (this).x)))
            dy <- jpure (((jget (other).y) - (jget (this).y)))
            distance <- jpure (((dx * dx) + (dy * dy)))
            when ((distance < close) && (distance > ((0 :: Double)))) $ do
                jset separateX (((jget separateX) - (dx / distance)))
                jset separateY (((jget separateY) - (dy / distance)))
            when (distance < parallel) $ do
                jset alignX (((jget alignX) + (jget (other).vx)))
                jset alignY (((jget alignY) + (jget (other).vy)))
            when (distance < gather) $ do
                jset gatherX (((jget gatherX) + dx))
                jset gatherY (((jget gatherY) + dy))
        Control.Monad.void (Bird.point this (jget separateX) (jget separateY) (jget (this).separation))
        Control.Monad.void (Bird.point this (jget alignX) (jget alignY) (jget (this).alignment))
        Control.Monad.void (Bird.point this (jget gatherX) (jget gatherY) (jget (this).cohesion))
        desired <- jpure ((jhypot (jget (this).requestX) (jget (this).requestY)))
        factor <- jpure ((if (desired > ((0 :: Double))) then ((jget (this).speed) / desired) else (0 :: Double)))
        jset (this).ax ((((jget (this).requestX) * factor) - (jget (this).vx)))
        jset (this).ay ((((jget (this).requestY) * factor) - (jget (this).vy)))
        length <- jpure ((jhypot (jget (this).ax) (jget (this).ay)))
        when (length > (jget (this).acceleration)) $ do
            jset (this).ax (((jget (this).ax) * ((jget (this).acceleration) / length)))
            jset (this).ay (((jget (this).ay) * ((jget (this).acceleration) / length)))
        jset (this).requestX ((0 :: Double))
        jset (this).requestY ((0 :: Double))
        pure ()


-- throws Exception
move :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
move object_ a1 a2 = jmethod object_ "move" (\() -> (move_impl (javaCast object_ :: Bird))) () a1 a2

move_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
move_super object_ a1 a2 = (move_impl (javaCast object_ :: Bird)) a1 a2

move_impl :: Bird -> GDGameLayer.GDGameLayer -> Double -> IO (())
move_impl this layer !seconds = do
        oldX <- jpure ((jget (this).vx))
        oldY <- jpure ((jget (this).vy))
        jset (this).vx (((jget (this).vx) + ((jget (this).ax) * seconds)))
        jset (this).vy (((jget (this).vy) + ((jget (this).ay) * seconds)))
        length <- jpure ((jhypot (jget (this).vx) (jget (this).vy)))
        when (length > (jget (this).speed)) $ do
            jset (this).vx (((jget (this).vx) * ((jget (this).speed) / length)))
            jset (this).vy (((jget (this).vy) * ((jget (this).speed) / length)))
        jset (this).x (((jget (this).x) + ((((oldX + (jget (this).vx))) * seconds) * 0.5)))
        jset (this).y (((jget (this).y) + ((((oldY + (jget (this).vy))) * seconds) * 0.5)))
        anyType <- jpure ((jget (layer).gdObject))
        Control.Monad.void (GDObject.setX anyType (jint (Prelude.fromIntegral (jroundd (jget (this).x)))))
        Control.Monad.void (GDObject.setY anyType (jint (Prelude.fromIntegral (jroundd (jget (this).y)))))
        readIORef (this).rotate >>= \javaGuardValue_ -> when (javaGuardValue_ && (length > ((0 :: Double)))) $ do
            heading <- jpure ((Prelude.fromIntegral (Prelude.fromIntegral (jfloorMod (jint (Prelude.fromIntegral (jroundd ((Prelude.atan2 ((jget (this).vy)) ((jget (this).vx))) * 180 / pi)))) 360) :: Int16)))
            if ((jlength (jget (layer).worldImage)) > 0) then do
                Control.Monad.void (GDObject.setAngle_j1 anyType heading)
            else do
                Control.Monad.void (GDObject.setAngle_j2 anyType heading layer)
        Control.Monad.void (GDGameLayer.updatePosition layer)
        pure ()


