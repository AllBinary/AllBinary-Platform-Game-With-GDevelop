{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDRoomCamera where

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
import qualified JavaForEach
import qualified GDInstructionState -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDRoomCamera = GDRoomCamera
    { header_ :: JavaHeader
    , active :: IORef (ArrayList.ArrayList)
    , centerX :: IORef (Double)
    , centerY :: IORef (Double)
    , changed :: IORef (Bool)
    , moving :: IORef (Bool)
    , zooming :: IORef (Bool)
    }

instance JavaNull GDRoomCamera where
    javaNull = javaNullRecord "GDRoomCamera"

instance JavaEquals GDRoomCamera where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRoomCamera where
    (==) = jrecordEquals

instance JavaObjectClass GDRoomCamera where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDRoomCamera"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "active" GDRoomCamera a where
    jfieldOf object = object.active

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "centerX" GDRoomCamera a where
    jfieldOf object = object.centerX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "centerY" GDRoomCamera a where
    jfieldOf object = object.centerY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "changed" GDRoomCamera a where
    jfieldOf object = object.changed

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "moving" GDRoomCamera a where
    jfieldOf object = object.moving

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "zooming" GDRoomCamera a where
    jfieldOf object = object.zooming

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDRoomCamera
newRecord_ = do
    header_ <- newJavaHeader
    active <- newIORef javaNull
    centerX <- newIORef 0.0
    centerY <- newIORef 0.0
    changed <- newIORef False
    moving <- newIORef False
    zooming <- newIORef False
    let this = GDRoomCamera header_ active centerX centerY changed moving zooming
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "follow" (\() -> follow_impl this)
    pure this

initFields_ :: GDRoomCamera -> IO ()
initFields_ this = do
    jset this.active =<< (ArrayList.new_)
    pure ()

new_ :: IO GDRoomCamera
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRoomCamera -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDRoomCamera))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDRoomCamera))

reset_impl :: GDRoomCamera -> IO (())
reset_impl this = do
        Control.Monad.void (ArrayList.clear ((jget (this).active)))
        jset (this).changed (False)
        jset (this).moving (False)
        jset (this).zooming (False)
        pure ()


target :: Double -> Int -> Int -> Int -> Double -> IO (Double)
target !position !start !size !view !margin = do
    javaCatchReturn $ do
        when ((((Prelude.fromIntegral size)) + (((2 :: Double)) * margin)) <= ((Prelude.fromIntegral view))) $ do
            javaReturn ((((Prelude.fromIntegral start)) + (((Prelude.fromIntegral size)) * 0.5)) :: Double)
        jpure ((jmax ((((Prelude.fromIntegral start)) - margin) + (((Prelude.fromIntegral view)) * 0.5)) (jmin (position) ((((Prelude.fromIntegral (jint (start + size)))) + margin) - (((Prelude.fromIntegral view)) * 0.5)))))


-- throws Exception
follow :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> ArrayList.ArrayList -> GDObject.GDObject -> String -> Double -> Double -> Double -> Double -> Int -> Int -> IO (())
follow object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = jmethod object_ "follow" (\() -> (follow_impl (javaCast object_ :: GDRoomCamera))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

follow_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> ArrayList.ArrayList -> GDObject.GDObject -> String -> Double -> Double -> Double -> Double -> Int -> Int -> IO (())
follow_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = (follow_impl (javaCast object_ :: GDRoomCamera)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

follow_impl :: GDRoomCamera -> GDInstructionState.GDInstructionState -> ArrayList.ArrayList -> GDObject.GDObject -> String -> Double -> Double -> Double -> Double -> Int -> Int -> IO (())
follow_impl this state rooms trigger !camera !speed !maxZoom !minZoom !margin !width !height = do
    javaCatchReturn $ do
        jset (this).changed (False)
        jset (this).moving (False)
        jset (this).zooming (False)
        x <- (GDObject.centerX trigger)
        y <- (GDObject.centerY trigger)
        jpure (rooms) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            room <- jpure ((jget ((jget layer)).gdObject))
            when (((((jio (GDGameLayer.isDestroyed ((jget layer)))) || (x < (jio (GDObject.x room)))) || (x >= (jint ((jio (GDObject.x room)) + (jget (room).width))))) || (y < (jio (GDObject.y room)))) || (y >= (jint ((jio (GDObject.y room)) + (jget (room).height))))) $ do
                throwIO JavaContinue
            (ArrayList.isEmpty ((jget (this).active))) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                hoisted_N67108 <- (GDInstructionState.cameraLeft state camera)
                jset (this).centerX ((((Prelude.fromIntegral hoisted_N67108)) + (((Prelude.fromIntegral width)) * 0.5)))
                hoisted_N67205 <- (GDInstructionState.cameraTop state camera)
                jset (this).centerY ((((Prelude.fromIntegral hoisted_N67205)) + (((Prelude.fromIntegral height)) * 0.5)))
            else when (((javaCast (jio (ArrayList.get ((jget (this).active)) 0)) :: GDGameLayer.GDGameLayer)) /= (jget layer)) $ do
                jset (this).changed (True)
            Control.Monad.void (ArrayList.clear ((jget (this).active)))
            Control.Monad.void (ArrayList.add ((jget (this).active)) (jget layer))
            hoisted_N67394 <- (GDObject.x room)
            goalX <- (GDRoomCamera.target (Prelude.fromIntegral x) (hoisted_N67394) (jget (room).width) width (margin))
            hoisted_N67525 <- (GDObject.y room)
            goalY <- (GDRoomCamera.target (Prelude.fromIntegral y) (hoisted_N67525) (jget (room).height) height (margin))
            fit <- jpure ((jmin (((Prelude.fromIntegral width)) / ((((Prelude.fromIntegral (jget (room).width))) + (((2 :: Double)) * margin)))) (((Prelude.fromIntegral height)) / ((((Prelude.fromIntegral (jget (room).height))) + (((2 :: Double)) * margin))))))
            goalZoom <- jpure ((jmax (minZoom) (jmin (if (maxZoom > ((0 :: Double))) then maxZoom else (1 :: Double)) (fit))))
            ratio <- jpure ((if (speed > ((0 :: Double))) then speed else 0.1))
            zoom <- (GDInstructionState.cameraZoom state camera)
            nextZoom <- jpure (((Prelude.fromIntegral (Prelude.ceiling (((zoom + (((goalZoom - zoom)) * ratio))) * ((1000 :: Double))) :: Integer) :: Double) / ((1000 :: Double))))
            nextX <- jpure (((Prelude.fromIntegral (Prelude.ceiling ((((jget (this).centerX) + (((goalX - (jget (this).centerX))) * ratio))) * ((100 :: Double))) :: Integer) :: Double) / ((100 :: Double))))
            nextY <- jpure (((Prelude.fromIntegral (Prelude.ceiling ((((jget (this).centerY) + (((goalY - (jget (this).centerY))) * ratio))) * ((100 :: Double))) :: Integer) :: Double) / ((100 :: Double))))
            jset (this).moving (((nextX /= (jget (this).centerX)) || (nextY /= (jget (this).centerY))))
            jset (this).zooming ((nextZoom /= zoom))
            jset (this).centerX (nextX)
            jset (this).centerY (nextY)
            Control.Monad.void (GDInstructionState.easeView state camera (nextX - (((Prelude.fromIntegral width)) * 0.5)) (nextY - (((Prelude.fromIntegral height)) * 0.5)) (nextZoom) (1 :: Double))
            javaReturn (())
    pure ()


