{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDFlashTransition where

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
import qualified GDInstructionState -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics

default (Int, Int64, Double)

data GDFlashTransition = GDFlashTransition
    { header_ :: JavaHeader
    , clock :: IORef (GDInstructionState.GDInstructionState)
    , start :: IORef (Int64)
    , duration :: IORef (Int64)
    , color :: IORef (Int)
    , opacity :: IORef (Int)
    , type_ :: IORef (String)
    , direction :: IORef (String)
    , row :: IORef (JavaArray (Int))
    }

instance JavaNull GDFlashTransition where
    javaNull = javaNullRecord "GDFlashTransition"

instance JavaEquals GDFlashTransition where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDFlashTransition where
    (==) = jrecordEquals

instance JavaObjectClass GDFlashTransition where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDFlashTransition"

instance (a ~ (GDInstructionState.GDInstructionState)) => JavaFieldOf.JFieldOf "clock" GDFlashTransition a where
    jfieldOf object = object.clock

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "start" GDFlashTransition a where
    jfieldOf object = object.start

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "duration" GDFlashTransition a where
    jfieldOf object = object.duration

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "color" GDFlashTransition a where
    jfieldOf object = object.color

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "opacity" GDFlashTransition a where
    jfieldOf object = object.opacity

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDFlashTransition a where
    jfieldOf object = object.type_

instance (a ~ (String)) => JavaFieldOf.JFieldOf "direction" GDFlashTransition a where
    jfieldOf object = object.direction

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "row" GDFlashTransition a where
    jfieldOf object = object.row

nONE :: JavaArray (GDFlashTransition)
nONE = (jnewArray (0) javaNull)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDFlashTransition
newRecord_ = do
    header_ <- newJavaHeader
    clock <- newIORef javaNull
    start <- newIORef 0
    duration <- newIORef 0
    color <- newIORef 0
    opacity <- newIORef 0
    type_ <- newIORef ""
    direction <- newIORef ""
    row <- newIORef javaNull
    let this = GDFlashTransition header_ clock start duration color opacity type_ direction row
    jregisterLevel header_ this
    jregisterMethod header_ "ended" (\() -> ended_impl this)
    jregisterMethod header_ "progress" (\() -> progress_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDFlashTransition -> IO ()
initFields_ this = do
    jset this.row ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()

new_6 :: GDInstructionState.GDInstructionState -> Int -> Double -> String -> String -> Int -> IO GDFlashTransition
new_6 clock color seconds type_ direction opacity = do
    this <- newRecord_
    init_6 this clock color seconds type_ direction opacity
    pure this

init_6 :: GDFlashTransition -> GDInstructionState.GDInstructionState -> Int -> Double -> String -> String -> Int -> IO ()
init_6 this clock color seconds type_ direction opacity = do
        initFields_ this
        jset (this).clock (clock)
        assignedValue <- (GDInstructionState.sceneTime clock)
        jset (this).start (assignedValue)
        jset (this).duration ((jmax (0) (jroundd (seconds * ((1000 :: Double))))))
        jset (this).color ((color Data.Bits..&. 0xffffff))
        jset (this).opacity ((if (opacity <= 0) then 255 else (jmin (255) (opacity))))
        jset (this).type_ (jforceString ((if (Prelude.null type_) then "Flash" else type_)))
        jset (this).direction (jforceString (direction))
        pure ()


ended :: (JavaObjectClass this_) => this_ -> IO (Bool)
ended object_ = jmethod object_ "ended" (\() -> (ended_impl (javaCast object_ :: GDFlashTransition))) ()

ended_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
ended_super object_ = (ended_impl (javaCast object_ :: GDFlashTransition))

ended_impl :: GDFlashTransition -> IO (Bool)
ended_impl this = do
        hoisted_N66569 <- (GDInstructionState.sceneTime ((jget (this).clock)))
        jpure (((hoisted_N66569 - (jget (this).start)) >= (jget (this).duration)))


progress :: (JavaObjectClass this_) => this_ -> IO (Double)
progress object_ = jmethod object_ "progress" (\() -> (progress_impl (javaCast object_ :: GDFlashTransition))) ()

progress_super :: (JavaObjectClass this_) => this_ -> IO (Double)
progress_super object_ = (progress_impl (javaCast object_ :: GDFlashTransition))

progress_impl :: GDFlashTransition -> IO (Double)
progress_impl this = do
    javaCatchReturn $ do
        hoisted_N66692 <- (GDInstructionState.sceneTime ((jget (this).clock)))
        elapsed <- jpure ((jmax (0) (hoisted_N66692 - (jget (this).start))))
        hoisted_N66774 <- jpure ((jget (this).duration))
        t <- jpure ((if (hoisted_N66774 == ((0 :: Int64))) then (1 :: Double) else (jmin (1.0) ((Prelude.fromIntegral elapsed) / ((Prelude.fromIntegral (jget (this).duration)))))))
        when ((jget (this).direction) == "Backward") $ do
            javaReturn ((((1 :: Double)) - t) :: Double)
        when ((jget (this).direction) == "Both") $ do
            javaReturn ((jmin (((2 :: Double)) * t) (((2 :: Double)) * ((((1 :: Double)) - t)))) :: Double)
        jpure (t)


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint object_ a1 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDFlashTransition))) () a1

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint_super object_ a1 = (paint_impl (javaCast object_ :: GDFlashTransition)) a1

paint_impl :: GDFlashTransition -> Graphics.Graphics -> IO (())
paint_impl this graphics = do
    javaCatchReturn $ do
        progress <- (GDFlashTransition.progress this)
        when (progress <= ((0 :: Double))) $ do
            javaReturn (())
        left <- (Graphics.getClipX graphics)
        top <- (Graphics.getClipY graphics)
        width <- (Graphics.getClipWidth graphics)
        height <- (Graphics.getClipHeight graphics)
        when ((width <= 0) || (height <= 0)) $ do
            javaReturn (())
        alpha <- jpure ((if ((jget (this).type_) == "Flash") then (jint (Prelude.fromIntegral (jroundd (progress * ((Prelude.fromIntegral (jget (this).opacity))))))) else (jget (this).opacity)))
        when (alpha == 0) $ do
            javaReturn (())
        w <- jpure ((if ((jget (this).type_) == "Horizontal") then (jint (Prelude.fromIntegral (jroundd (progress * ((Prelude.fromIntegral width)))))) else width))
        h <- jpure ((if ((jget (this).type_) == "Vertical") then (jint (Prelude.fromIntegral (jroundd (progress * ((Prelude.fromIntegral height)))))) else height))
        when ((w == 0) || (h == 0)) $ do
            javaReturn (())
        circle <- jpure ((((jget (this).type_) == "Circular") && (progress < ((1 :: Double)))))
        radius <- jpure ((jd2i (Prelude.fromIntegral (Prelude.ceiling (((((jhypot (Prelude.fromIntegral width) (Prelude.fromIntegral height)) * 0.5) + ((1 :: Double)))) * progress) :: Integer) :: Double)))
        when (alpha == 255) $ do
            original <- (Graphics.getColor graphics)
            (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
                Control.Monad.void (Graphics.setColor_j1 graphics original)
                ) $ do
                Control.Monad.void (Graphics.setColor_j1 graphics ((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).color)))
                if circle then do
                    Control.Monad.void (Graphics.fillArc graphics (jint ((jint (left + (jidiv width 2))) - radius)) (jint ((jint (top + (jidiv height 2))) - radius)) (jint (radius * 2)) (jint (radius * 2)) 0 360)
                else do
                    Control.Monad.void (Graphics.fillRect graphics left top w h)
            javaReturn (())
        when ((jlength (jget (this).row)) < w) $ do
            jset (this).row ((jnewArray (w) 0 :: JavaArray (Int)))
        Control.Monad.void (Arrays.fill (jget (this).row) (((jishl alpha 24)) Data.Bits..|. (jget (this).color)))
        forM_ [0 .. h - 1] $ \y -> javaIteration (pure ()) $ do
            inset <- newIORef =<< jpure (0 :: Int)
            when circle $ do
                dy <- jpure ((jint (y - (jidiv height 2))))
                when ((Prelude.abs dy) >= radius) $ do
                    throwIO JavaContinue
                half <- jpure ((jd2i (Prelude.sqrt (((Prelude.fromIntegral radius) * ((Prelude.fromIntegral radius))) - ((Prelude.fromIntegral dy) * ((Prelude.fromIntegral dy)))))))
                jset inset ((jmax (0) (jint ((jidiv width 2) - half))))
            Control.Monad.void (Graphics.drawRGB graphics (jget (this).row) 0 w (jint (left + (jget inset))) (jint (top + y)) (jint (w - (jint (2 * (jget inset))))) 1 True)
    pure ()


