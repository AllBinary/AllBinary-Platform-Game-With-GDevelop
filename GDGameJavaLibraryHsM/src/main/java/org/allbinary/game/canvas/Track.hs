{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Track where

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

data Track = Track
    { header_ :: JavaHeader
    , points :: IORef (ArrayList.ArrayList)
    , length :: IORef (Double)
    , x :: IORef (Double)
    , y :: IORef (Double)
    , cx :: IORef (Double)
    , cy :: IORef (Double)
    }

instance JavaNull Track where
    javaNull = javaNullRecord "Track"

instance JavaEquals Track where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Track where
    (==) = jrecordEquals

instance JavaObjectClass Track where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Track"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "points" Track a where
    jfieldOf object = object.points

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "length" Track a where
    jfieldOf object = object.length

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" Track a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" Track a where
    jfieldOf object = object.y

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cx" Track a where
    jfieldOf object = object.cx

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cy" Track a where
    jfieldOf object = object.cy

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Track
newRecord_ = do
    header_ <- newJavaHeader
    points <- newIORef javaNull
    length <- newIORef 0.0
    x <- newIORef 0.0
    y <- newIORef 0.0
    cx <- newIORef 0.0
    cy <- newIORef 0.0
    let this = Track header_ points length x y cx cy
    jregisterLevel header_ this
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "cubic" (\() -> cubic_impl this)
    jregisterMethod header_ "parse" (\() -> parse_impl this)
    pure this

initFields_ :: Track -> IO ()
initFields_ this = do
    jset this.points =<< (ArrayList.new_)
    pure ()

new_ :: IO Track
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Track -> IO ()
init_ this = do
    initFields_ this


add :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
add object_ a1 a2 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: Track))) () a1 a2

add_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
add_super object_ a1 a2 = (add_impl (javaCast object_ :: Track)) a1 a2

add_impl :: Track -> Double -> Double -> IO (())
add_impl this !x !y = do
        (ArrayList.isEmpty ((jget (this).points))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (this).length (((jget (this).length) + (jhypot (x - (jget (this).x)) (y - (jget (this).y)))))
        jset (this).x (x)
        jset (this).y (y)
        Control.Monad.void (ArrayList.add ((jget (this).points)) (jarrayFromList [x, y, (jget (this).length)] :: JavaArray Double))
        pure ()


cubic :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
cubic object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "cubic" (\() -> (cubic_impl (javaCast object_ :: Track))) () a1 a2 a3 a4 a5 a6

cubic_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
cubic_super object_ a1 a2 a3 a4 a5 a6 = (cubic_impl (javaCast object_ :: Track)) a1 a2 a3 a4 a5 a6

cubic_impl :: Track -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
cubic_impl this !a !b !c !d !e !f = do
        startX <- jpure ((jget (this).x))
        startY <- jpure ((jget (this).y))
        forM_ [1 .. 48] $ \i -> javaIteration (pure ()) $ do
            t <- jpure ((((Prelude.fromIntegral i)) / 48.0))
            u <- jpure ((((1 :: Double)) - t))
            Control.Monad.void (Track.add this ((((((u * u) * u) * startX) + ((((((3 :: Double)) * u) * u) * t) * a)) + ((((((3 :: Double)) * u) * t) * t) * c)) + (((t * t) * t) * e)) ((((((u * u) * u) * startY) + ((((((3 :: Double)) * u) * u) * t) * b)) + ((((((3 :: Double)) * u) * t) * t) * d)) + (((t * t) * t) * f)))
        jset (this).cx (c)
        jset (this).cy (d)
        pure ()


parse :: (JavaObjectClass this_) => this_ -> String -> IO (())
parse object_ a1 = jmethod object_ "parse" (\() -> (parse_impl (javaCast object_ :: Track))) () a1

parse_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
parse_super object_ a1 = (parse_impl (javaCast object_ :: Track)) a1

parse_impl :: Track -> String -> IO (())
parse_impl this !svg = do
        index <- newIORef =<< jpure (0 :: Int)
        mode <- newIORef =<< jpure ('M' :: Char)
        values <- jpure ((jnewArray (6) 0.0 :: JavaArray (Double)))
        count <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> readIORef index >>= \javaGuardValue_ -> when (javaGuardValue_ < (Prelude.length svg)) $ javaIteration (loop) $ do
            first <- jpure ((svg Prelude.!! (jget index)))
            when ((Data.Char.isSpace first) || (((Prelude.fromIntegral (Prelude.fromEnum first))) == (Prelude.fromIntegral (Prelude.fromEnum (',' :: Char))))) $ do
                jset index (jint ((jget index) + 1))
                throwIO JavaContinue
            when (Data.Char.isAlpha first) $ do
                jset mode (first)
                jset index (jint ((jget index) + 1))
                when ((((Prelude.fromIntegral (Prelude.fromEnum (jget mode)))) == (Prelude.fromIntegral (Prelude.fromEnum ('z' :: Char)))) || (((Prelude.fromIntegral (Prelude.fromEnum (jget mode)))) == (Prelude.fromIntegral (Prelude.fromEnum ('Z' :: Char))))) $ do
                    hoisted_N67725 <- (ArrayList.get ((jget (this).points)) 0)
                    hoisted_N67712 <- jpure ((jindex (((javaCast hoisted_N67725 :: JavaArray (Double)))) (0)))
                    hoisted_N67777 <- (ArrayList.get ((jget (this).points)) 0)
                    Control.Monad.void (Track.add this (hoisted_N67712) (jindex (((javaCast hoisted_N67777 :: JavaArray (Double)))) (1)))
                throwIO JavaContinue
            start <- jpure ((jget index))
            when ((((Prelude.fromIntegral (Prelude.fromEnum first))) == (Prelude.fromIntegral (Prelude.fromEnum ('-' :: Char)))) || (((Prelude.fromIntegral (Prelude.fromEnum first))) == (Prelude.fromIntegral (Prelude.fromEnum ('+' :: Char))))) $ do
                jset index (jint ((jget index) + 1))
            fix $ \loop -> pure () >>= \() -> when (((jget index) < (Prelude.length svg)) && (Data.Char.isDigit (svg Prelude.!! (jget index)))) $ javaIteration (loop) $ do
                jset index (jint ((jget index) + 1))
            when (((jget index) < (Prelude.length svg)) && (((Prelude.fromIntegral (Prelude.fromEnum (svg Prelude.!! (jget index))))) == (Prelude.fromIntegral (Prelude.fromEnum ('.' :: Char))))) $ do
                jset index (jint ((jget index) + 1))
                fix $ \loop -> pure () >>= \() -> when (((jget index) < (Prelude.length svg)) && (Data.Char.isDigit (svg Prelude.!! (jget index)))) $ javaIteration (loop) $ do
                    jset index (jint ((jget index) + 1))
            base_ <- jpure ((if (Data.Char.isLower (jget mode)) then ((if ((jirem (jget count) 2) == 0) then (jget (this).x) else (jget (this).y))) else (0 :: Double)))
            hoisted_N68488 <- jpure (values)
            hoisted_N68473 <- jpure ((jpostIncrement count (jint . (+ 1))))
            hoisted_N68513 <- (jparseDouble (Prelude.take (((jget index)) - (start)) (Prelude.drop (start) svg)))
            jsetIndex hoisted_N68488 (hoisted_N68473) ((base_ + hoisted_N68513))
            case (Data.Char.toUpper (jget mode)) of
                switchValue | switchValue == 'M' || switchValue == 'L' -> do
                    readIORef count >>= \javaGuardValue_ -> when (javaGuardValue_ == 2) $ do
                        Control.Monad.void (Track.add this (jindex values (0)) (jindex values (1)))
                        jset count (0)
                    pure ()
                switchValue | switchValue == 'C' -> do
                    readIORef count >>= \javaGuardValue_ -> when (javaGuardValue_ == 6) $ do
                        Control.Monad.void (Track.cubic this (jindex values (0)) (jindex values (1)) (jindex values (2)) (jindex values (3)) (jindex values (4)) (jindex values (5)))
                        jset count (0)
                    pure ()
                switchValue | switchValue == 'S' -> do
                    readIORef count >>= \javaGuardValue_ -> when (javaGuardValue_ == 4) $ do
                        Control.Monad.void (Track.cubic this ((((2 :: Double)) * (jget (this).x)) - (jget (this).cx)) ((((2 :: Double)) * (jget (this).y)) - (jget (this).cy)) (jindex values (0)) (jindex values (1)) (jindex values (2)) (jindex values (3)))
                        jset count (0)
                    pure ()
                _ -> do
                    javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unsupported SVG command "), (javaToString (jget mode))])))
        when (((jget count) /= 0) || ((jget (this).length) == ((0 :: Double)))) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Incomplete SVG path"))
        pure ()


