{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDDeviceVibration where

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
import qualified Output -- same package or java.lang

default (Int, Int64, Double)

data GDDeviceVibration = GDDeviceVibration
    { header_ :: JavaHeader
    , pattern :: IORef (JavaArray (Int))
    , index :: IORef (Int)
    , remaining :: IORef (Int)
    , pulseCountField :: IORef (Int)
    , lastPulseField :: IORef (Int)
    }

instance JavaNull GDDeviceVibration where
    javaNull = javaNullRecord "GDDeviceVibration"

instance JavaEquals GDDeviceVibration where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDDeviceVibration where
    (==) = jrecordEquals

instance JavaObjectClass GDDeviceVibration where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDDeviceVibration"

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pattern" GDDeviceVibration a where
    jfieldOf object = object.pattern

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "index" GDDeviceVibration a where
    jfieldOf object = object.index

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "remaining" GDDeviceVibration a where
    jfieldOf object = object.remaining

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pulseCountField" GDDeviceVibration a where
    jfieldOf object = object.pulseCountField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastPulseField" GDDeviceVibration a where
    jfieldOf object = object.lastPulseField

output :: IORef (Output.Output)
{-# NOINLINE output #-}
output = unsafePerformIO ((Output.new_) >>= newIORef)

platformInstalled :: IORef (Bool)
{-# NOINLINE platformInstalled #-}
platformInstalled = unsafePerformIO (newIORef (False))

eMPTY :: JavaArray (Int)
eMPTY = (jnewArray (0) 0 :: JavaArray (Int))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDDeviceVibration
newRecord_ = do
    header_ <- newJavaHeader
    pattern <- newIORef javaNull
    index <- newIORef 0
    remaining <- newIORef 0
    pulseCountField <- newIORef 0
    lastPulseField <- newIORef 0
    let this = GDDeviceVibration header_ pattern index remaining pulseCountField lastPulseField
    jregisterLevel header_ this
    jregisterMethod header_ "pulseCount" (\() -> pulseCount_impl this)
    jregisterMethod header_ "lastPulse" (\() -> lastPulse_impl this)
    jregisterMethod header_ "active" (\() -> active_impl this)
    jregisterMethod header_ "stop" (\() -> stop_impl this)
    jregisterMethod header_ "start" (\() -> start_impl this)
    jregisterMethod header_ "startPattern" (\() -> startPattern_impl this)
    jregisterMethod header_ "play" (\() -> play_impl this)
    jregisterMethod header_ "advance" (\() -> advance_j1_impl this)
    jregisterMethod header_ "advance_2" (\() -> advance_j2_impl this)
    pure this

initFields_ :: GDDeviceVibration -> IO ()
initFields_ this = do
    jset this.pattern (GDDeviceVibration.eMPTY)
    pure ()

new_ :: IO GDDeviceVibration
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDDeviceVibration -> IO ()
init_ this = do
    initFields_ this


installPlatform :: Output.Output -> IO (())
installPlatform output = do
        jset GDDeviceVibration.output (output)
        jset GDDeviceVibration.platformInstalled (True)
        pure ()


installDisplay :: Output.Output -> IO (())
installDisplay output = do
        readIORef GDDeviceVibration.platformInstalled >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset GDDeviceVibration.output (output)
        pure ()


pulseCount :: (JavaObjectClass this_) => this_ -> IO (Int)
pulseCount object_ = jmethod object_ "pulseCount" (\() -> (pulseCount_impl (javaCast object_ :: GDDeviceVibration))) ()

pulseCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
pulseCount_super object_ = (pulseCount_impl (javaCast object_ :: GDDeviceVibration))

pulseCount_impl :: GDDeviceVibration -> IO (Int)
pulseCount_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).pulseCountField)) :: Int32) :: Int))


lastPulse :: (JavaObjectClass this_) => this_ -> IO (Int)
lastPulse object_ = jmethod object_ "lastPulse" (\() -> (lastPulse_impl (javaCast object_ :: GDDeviceVibration))) ()

lastPulse_super :: (JavaObjectClass this_) => this_ -> IO (Int)
lastPulse_super object_ = (lastPulse_impl (javaCast object_ :: GDDeviceVibration))

lastPulse_impl :: GDDeviceVibration -> IO (Int)
lastPulse_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).lastPulseField)) :: Int32) :: Int))


active :: (JavaObjectClass this_) => this_ -> IO (Bool)
active object_ = jmethod object_ "active" (\() -> (active_impl (javaCast object_ :: GDDeviceVibration))) ()

active_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
active_super object_ = (active_impl (javaCast object_ :: GDDeviceVibration))

active_impl :: GDDeviceVibration -> IO (Bool)
active_impl this = do
        jpure (((jget (this).index) < (jlength (jget (this).pattern))))


stop :: (JavaObjectClass this_) => this_ -> IO (())
stop object_ = jmethod object_ "stop" (\() -> (stop_impl (javaCast object_ :: GDDeviceVibration))) ()

stop_super :: (JavaObjectClass this_) => this_ -> IO (())
stop_super object_ = (stop_impl (javaCast object_ :: GDDeviceVibration))

stop_impl :: GDDeviceVibration -> IO (())
stop_impl this = do
        (GDDeviceVibration.active this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (Output.vibrate ((jget GDDeviceVibration.output)) 0)
        jset (this).pattern (GDDeviceVibration.eMPTY)
        jset (this).index (0)
        jset (this).remaining (0)
        pure ()


start :: (JavaObjectClass this_) => this_ -> Int -> IO (())
start object_ a1 = jmethod object_ "start" (\() -> (start_impl (javaCast object_ :: GDDeviceVibration))) () a1

start_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
start_super object_ a1 = (start_impl (javaCast object_ :: GDDeviceVibration)) a1

start_impl :: GDDeviceVibration -> Int -> IO (())
start_impl this !duration = do
        Control.Monad.void (GDDeviceVibration.stop this)
        when (duration > 0) $ do
            Control.Monad.void (GDDeviceVibration.play this (jarrayFromList [duration] :: JavaArray Int))
        pure ()


startPattern :: (JavaObjectClass this_) => this_ -> String -> IO (())
startPattern object_ a1 = jmethod object_ "startPattern" (\() -> (startPattern_impl (javaCast object_ :: GDDeviceVibration))) () a1

startPattern_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
startPattern_super object_ a1 = (startPattern_impl (javaCast object_ :: GDDeviceVibration)) a1

startPattern_impl :: GDDeviceVibration -> String -> IO (())
startPattern_impl this !text = do
    javaCatchReturn $ do
        parts <- (pure (jstringSplitLimit text (",") ((Prelude.negate 1))))
        values <- jpure ((jnewArray ((jlength parts)) 0 :: JavaArray (Int)))
        forM_ [0 .. (jlength parts) - 1] $ \i -> javaIteration (pure ()) $ do
            Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "NumberFormatException" then (let invalid = javaCaught_ in do
                javaReturn (())
                ) else throwIO javaCaught_) $ do
                hoisted_N66933 <- (jparseInt (jstringTrim (jindex parts (i))))
                jsetIndex values (i) ((jmax (0) (hoisted_N66933)))
        Control.Monad.void (GDDeviceVibration.stop this)
        Control.Monad.void (GDDeviceVibration.play this values)
    pure ()


play :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (())
play object_ a1 = jmethod object_ "play" (\() -> (play_impl (javaCast object_ :: GDDeviceVibration))) () a1

play_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (())
play_super object_ a1 = (play_impl (javaCast object_ :: GDDeviceVibration)) a1

play_impl :: GDDeviceVibration -> JavaArray (Int) -> IO (())
play_impl this values = do
        jset (this).pattern (values)
        jset (this).remaining ((jindex values (0)))
        Control.Monad.void (GDDeviceVibration.advance_j2 this (0 :: Int64) True)
        pure ()


advance_j1 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
advance_j1 object_ a1 = jmethod object_ "advance" (\() -> (advance_j1_impl (javaCast object_ :: GDDeviceVibration))) () a1

advance_j1_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
advance_j1_super object_ a1 = (advance_j1_impl (javaCast object_ :: GDDeviceVibration)) a1

advance_j1_impl :: GDDeviceVibration -> Int64 -> IO (())
advance_j1_impl this !elapsed = do
        when (elapsed > ((0 :: Int64))) $ do
            Control.Monad.void (GDDeviceVibration.advance_j2 this (elapsed) False)
        pure ()


advance_j2 :: (JavaObjectClass this_) => this_ -> Int64 -> Bool -> IO (())
advance_j2 object_ a1 a2 = jmethod object_ "advance_2" (\() -> (advance_j2_impl (javaCast object_ :: GDDeviceVibration))) () a1 a2

advance_j2_super :: (JavaObjectClass this_) => this_ -> Int64 -> Bool -> IO (())
advance_j2_super object_ a1 a2 = (advance_j2_impl (javaCast object_ :: GDDeviceVibration)) a1 a2

advance_j2_impl :: GDDeviceVibration -> Int64 -> Bool -> IO (())
advance_j2_impl this !elapsed !starting = do
    javaCatchReturn $ do
        (GDDeviceVibration.active this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        previous <- jpure ((jget (this).index))
        delta <- newIORef =<< jpure ((jmax (0) (elapsed)) :: Int64)
        fix $ \loop -> pure () >>= \() -> (GDDeviceVibration.active this) >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jget delta) >= ((Prelude.fromIntegral (jget (this).remaining))))) $ javaIteration (loop) $ do
            jset delta (((jget delta) - (Prelude.fromIntegral (jget (this).remaining))))
            jset (this).index (jint ((jget (this).index) + 1))
            (GDDeviceVibration.active this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jset (this).remaining ((jindex ((jget (this).pattern)) ((jget (this).index))))
        (GDDeviceVibration.active this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        jset (this).remaining ((jint ((jget (this).remaining) - (jint (Prelude.fromIntegral (jget delta))))))
        when (((((jget (this).index) Data.Bits..&. 1)) == 0) && (((previous /= (jget (this).index)) || starting))) $ do
            jset (this).pulseCountField (jint ((jget (this).pulseCountField) + 1))
            jset (this).lastPulseField ((jindex ((jget (this).pattern)) ((jget (this).index))))
            Control.Monad.void (Output.vibrate ((jget GDDeviceVibration.output)) (jget (this).remaining))
    pure ()

-- The Java overloads of advance by their parameter count
class JArity_GDDeviceVibration_advance f_ where
    advance :: f_
instance (JavaObjectClass this_, a1 ~ (Int64), r_ ~ (())) => JArity_GDDeviceVibration_advance (this_ -> a1 -> IO r_) where
    advance = advance_j1
instance (JavaObjectClass this_, a1 ~ (Int64), a2 ~ (Bool), r_ ~ (())) => JArity_GDDeviceVibration_advance (this_ -> a1 -> a2 -> IO r_) where
    advance = advance_j2

-- Java nested class Output: move it to its own module Output

