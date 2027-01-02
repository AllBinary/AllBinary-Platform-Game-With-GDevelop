{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
module GDVideoTimeline where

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

default (Int, Int64, Double)

data GDVideoTimeline = GDVideoTimeline
    { header_ :: JavaHeader
    , frames :: IORef (Int)
    , stripSize :: IORef (Int)
    , rate :: IORef (Double)
    , timeField :: IORef (Double)
    , playingField :: IORef (Bool)
    , loopField :: IORef (Bool)
    , mutedField :: IORef (Bool)
    , toggleHeld :: IORef (Bool)
    , playingAtToggle :: IORef (Bool)
    , volumeField :: IORef (Double)
    }

instance JavaNull GDVideoTimeline where
    javaNull = javaNullRecord "GDVideoTimeline"

instance JavaEquals GDVideoTimeline where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDVideoTimeline where
    (==) = jrecordEquals

instance JavaObjectClass GDVideoTimeline where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDVideoTimeline"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "frames" GDVideoTimeline a where
    jfieldOf object = object.frames

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "stripSize" GDVideoTimeline a where
    jfieldOf object = object.stripSize

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "rate" GDVideoTimeline a where
    jfieldOf object = object.rate

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "timeField" GDVideoTimeline a where
    jfieldOf object = object.timeField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "playingField" GDVideoTimeline a where
    jfieldOf object = object.playingField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "loopField" GDVideoTimeline a where
    jfieldOf object = object.loopField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "mutedField" GDVideoTimeline a where
    jfieldOf object = object.mutedField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "toggleHeld" GDVideoTimeline a where
    jfieldOf object = object.toggleHeld

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "playingAtToggle" GDVideoTimeline a where
    jfieldOf object = object.playingAtToggle

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "volumeField" GDVideoTimeline a where
    jfieldOf object = object.volumeField

eMPTY :: GDVideoTimeline
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_5 0 1 (1 :: Double) False (0 :: Double)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDVideoTimeline
newRecord_ = do
    header_ <- newJavaHeader
    frames <- newIORef 0
    stripSize <- newIORef 0
    rate <- newIORef 0.0
    timeField <- newIORef 0.0
    playingField <- newIORef False
    loopField <- newIORef False
    mutedField <- newIORef False
    toggleHeld <- newIORef False
    playingAtToggle <- newIORef False
    volumeField <- newIORef 0.0
    let this = GDVideoTimeline header_ frames stripSize rate timeField playingField loopField mutedField toggleHeld playingAtToggle volumeField
    jregisterLevel header_ this
    jregisterMethod header_ "toggleRequested" (\() -> toggleRequested_impl this)
    jregisterMethod header_ "play" (\() -> play_impl this)
    jregisterMethod header_ "pause" (\() -> pause_impl this)
    jregisterMethod header_ "playing" (\() -> playing_impl this)
    jregisterMethod header_ "wasPlaying" (\() -> wasPlaying_impl this)
    jregisterMethod header_ "looping" (\() -> looping_impl this)
    jregisterMethod header_ "muted" (\() -> muted_impl this)
    jregisterMethod header_ "loop_" (\() -> loop__impl this)
    jregisterMethod header_ "mute" (\() -> mute_impl this)
    jregisterMethod header_ "volume" (\() -> volume_j1_impl this)
    jregisterMethod header_ "volume_0" (\() -> volume_j0_impl this)
    jregisterMethod header_ "duration" (\() -> duration_impl this)
    jregisterMethod header_ "time" (\() -> time_impl this)
    jregisterMethod header_ "seek" (\() -> seek_impl this)
    jregisterMethod header_ "advance" (\() -> advance_impl this)
    jregisterMethod header_ "frame" (\() -> frame_impl this)
    jregisterMethod header_ "strip" (\() -> strip_impl this)
    jregisterMethod header_ "offset" (\() -> offset_impl this)
    pure this

initFields_ :: GDVideoTimeline -> IO ()
initFields_ this = do
    pure ()

new_5 :: Int -> Int -> Double -> Bool -> Double -> IO GDVideoTimeline
new_5 frames stripSize rate loop_ volume = do
    this <- newRecord_
    init_5 this frames stripSize rate loop_ volume
    pure this

init_5 :: GDVideoTimeline -> Int -> Int -> Double -> Bool -> Double -> IO ()
init_5 this frames stripSize rate loop_ volume = do
        initFields_ this
        when (((frames < 0) || (stripSize < 1)) || (Prelude.not ((rate > ((0 :: Double)))))) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Invalid video dimensions"))
        jset (this).frames (frames)
        jset (this).stripSize (stripSize)
        jset (this).rate (rate)
        jset (this).loopField (loop_)
        jset (this).volumeField ((jmax (0 :: Double) (jmin (100 :: Double) (volume))))
        pure ()


toggleRequested :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
toggleRequested object_ a1 = jmethod object_ "toggleRequested" (\() -> (toggleRequested_impl (javaCast object_ :: GDVideoTimeline))) () a1

toggleRequested_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
toggleRequested_super object_ a1 = (toggleRequested_impl (javaCast object_ :: GDVideoTimeline)) a1

toggleRequested_impl :: GDVideoTimeline -> Bool -> IO (Bool)
toggleRequested_impl this !down = do
        edge <- jpure (((down && (Prelude.not (jget (this).toggleHeld))) && ((jget (this).frames) > 0)))
        when edge $ do
            jset (this).playingAtToggle ((jget (this).playingField))
        jset (this).toggleHeld ((down && ((jget (this).frames) > 0)))
        jpure (edge)


play :: (JavaObjectClass this_) => this_ -> IO (())
play object_ = jmethod object_ "play" (\() -> (play_impl (javaCast object_ :: GDVideoTimeline))) ()

play_super :: (JavaObjectClass this_) => this_ -> IO (())
play_super object_ = (play_impl (javaCast object_ :: GDVideoTimeline))

play_impl :: GDVideoTimeline -> IO (())
play_impl this = do
    javaCatchReturn $ do
        readIORef (this).frames >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn (())
        readIORef (this).timeField >>= \javaGuardValue_ -> when (javaGuardValue_ >= (jio (GDVideoTimeline.duration this))) $ do
            jset (this).timeField ((0 :: Double))
        jset (this).playingField (True)
    pure ()


pause :: (JavaObjectClass this_) => this_ -> IO (())
pause object_ = jmethod object_ "pause" (\() -> (pause_impl (javaCast object_ :: GDVideoTimeline))) ()

pause_super :: (JavaObjectClass this_) => this_ -> IO (())
pause_super object_ = (pause_impl (javaCast object_ :: GDVideoTimeline))

pause_impl :: GDVideoTimeline -> IO (())
pause_impl this = do
        jset (this).playingField (False)
        pure ()


playing :: (JavaObjectClass this_) => this_ -> IO (Bool)
playing object_ = jmethod object_ "playing" (\() -> (playing_impl (javaCast object_ :: GDVideoTimeline))) ()

playing_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
playing_super object_ = (playing_impl (javaCast object_ :: GDVideoTimeline))

playing_impl :: GDVideoTimeline -> IO (Bool)
playing_impl this = do
        jpure ((jget (this).playingField))


wasPlaying :: (JavaObjectClass this_) => this_ -> IO (Bool)
wasPlaying object_ = jmethod object_ "wasPlaying" (\() -> (wasPlaying_impl (javaCast object_ :: GDVideoTimeline))) ()

wasPlaying_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
wasPlaying_super object_ = (wasPlaying_impl (javaCast object_ :: GDVideoTimeline))

wasPlaying_impl :: GDVideoTimeline -> IO (Bool)
wasPlaying_impl this = do
        jpure ((jget (this).playingAtToggle))


looping :: (JavaObjectClass this_) => this_ -> IO (Bool)
looping object_ = jmethod object_ "looping" (\() -> (looping_impl (javaCast object_ :: GDVideoTimeline))) ()

looping_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
looping_super object_ = (looping_impl (javaCast object_ :: GDVideoTimeline))

looping_impl :: GDVideoTimeline -> IO (Bool)
looping_impl this = do
        jpure ((jget (this).loopField))


muted :: (JavaObjectClass this_) => this_ -> IO (Bool)
muted object_ = jmethod object_ "muted" (\() -> (muted_impl (javaCast object_ :: GDVideoTimeline))) ()

muted_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
muted_super object_ = (muted_impl (javaCast object_ :: GDVideoTimeline))

muted_impl :: GDVideoTimeline -> IO (Bool)
muted_impl this = do
        jpure ((jget (this).mutedField))


loop_ :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
loop_ object_ a1 = jmethod object_ "loop_" (\() -> (loop__impl (javaCast object_ :: GDVideoTimeline))) () a1

loop__super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
loop__super object_ a1 = (loop__impl (javaCast object_ :: GDVideoTimeline)) a1

loop__impl :: GDVideoTimeline -> Bool -> IO (())
loop__impl this !enabled = do
        readIORef (this).frames >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            jset (this).loopField (enabled)
        pure ()


mute :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
mute object_ a1 = jmethod object_ "mute" (\() -> (mute_impl (javaCast object_ :: GDVideoTimeline))) () a1

mute_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
mute_super object_ a1 = (mute_impl (javaCast object_ :: GDVideoTimeline)) a1

mute_impl :: GDVideoTimeline -> Bool -> IO (())
mute_impl this !enabled = do
        readIORef (this).frames >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            jset (this).mutedField (enabled)
        pure ()


volume_j1 :: (JavaObjectClass this_) => this_ -> Double -> IO (())
volume_j1 object_ a1 = jmethod object_ "volume" (\() -> (volume_j1_impl (javaCast object_ :: GDVideoTimeline))) () a1

volume_j1_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
volume_j1_super object_ a1 = (volume_j1_impl (javaCast object_ :: GDVideoTimeline)) a1

volume_j1_impl :: GDVideoTimeline -> Double -> IO (())
volume_j1_impl this !value = do
        readIORef (this).frames >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            jset (this).volumeField ((jmax (0 :: Double) (jmin (100 :: Double) (value))))
        pure ()


volume_j0 :: (JavaObjectClass this_) => this_ -> IO (Double)
volume_j0 object_ = jmethod object_ "volume_0" (\() -> (volume_j0_impl (javaCast object_ :: GDVideoTimeline))) ()

volume_j0_super :: (JavaObjectClass this_) => this_ -> IO (Double)
volume_j0_super object_ = (volume_j0_impl (javaCast object_ :: GDVideoTimeline))

volume_j0_impl :: GDVideoTimeline -> IO (Double)
volume_j0_impl this = do
        jpure ((jget (this).volumeField))

-- The Java overloads of volume by their parameter count
class JArity_GDVideoTimeline_volume f_ where
    volume :: f_
instance (JavaObjectClass this_, a1 ~ (Double), r_ ~ (())) => JArity_GDVideoTimeline_volume (this_ -> a1 -> IO r_) where
    volume = volume_j1
instance (JavaObjectClass this_, r_ ~ (Double)) => JArity_GDVideoTimeline_volume (this_ -> IO r_) where
    volume = volume_j0


duration :: (JavaObjectClass this_) => this_ -> IO (Double)
duration object_ = jmethod object_ "duration" (\() -> (duration_impl (javaCast object_ :: GDVideoTimeline))) ()

duration_super :: (JavaObjectClass this_) => this_ -> IO (Double)
duration_super object_ = (duration_impl (javaCast object_ :: GDVideoTimeline))

duration_impl :: GDVideoTimeline -> IO (Double)
duration_impl this = do
        jpure ((((Prelude.fromIntegral (jget (this).frames))) / (jget (this).rate)))


time :: (JavaObjectClass this_) => this_ -> IO (Double)
time object_ = jmethod object_ "time" (\() -> (time_impl (javaCast object_ :: GDVideoTimeline))) ()

time_super :: (JavaObjectClass this_) => this_ -> IO (Double)
time_super object_ = (time_impl (javaCast object_ :: GDVideoTimeline))

time_impl :: GDVideoTimeline -> IO (Double)
time_impl this = do
        jpure ((jget (this).timeField))


seek :: (JavaObjectClass this_) => this_ -> Double -> IO (())
seek object_ a1 = jmethod object_ "seek" (\() -> (seek_impl (javaCast object_ :: GDVideoTimeline))) () a1

seek_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
seek_super object_ a1 = (seek_impl (javaCast object_ :: GDVideoTimeline)) a1

seek_impl :: GDVideoTimeline -> Double -> IO (())
seek_impl this !seconds = do
        when (((jget (this).frames) > 0) && (Prelude.not (Prelude.isNaN seconds))) $ do
            hoisted_N67865 <- (GDVideoTimeline.duration this)
            jset (this).timeField ((jmax (0 :: Double) (jmin (hoisted_N67865) (seconds))))
        pure ()


advance :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
advance object_ a1 = jmethod object_ "advance" (\() -> (advance_impl (javaCast object_ :: GDVideoTimeline))) () a1

advance_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
advance_super object_ a1 = (advance_impl (javaCast object_ :: GDVideoTimeline)) a1

advance_impl :: GDVideoTimeline -> Int64 -> IO (())
advance_impl this !milliseconds = do
    javaCatchReturn $ do
        when ((Prelude.not (jget (this).playingField)) || (milliseconds <= ((0 :: Int64)))) $ do
            javaReturn (())
        jset (this).timeField (((jget (this).timeField) + (((Prelude.fromIntegral milliseconds)) * 0.001)))
        readIORef (this).timeField >>= \javaGuardValue_ -> when (javaGuardValue_ >= (jio (GDVideoTimeline.duration this))) $ do
            readIORef (this).loopField >>= \javaGuardValue_ -> if javaGuardValue_ then do
                assignedValue <- (GDVideoTimeline.duration this)
                jset (this).timeField (((let { remainderLeft_ = (jget (this).timeField); remainderRight_ = assignedValue } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
            else do
                assignedValue <- (GDVideoTimeline.duration this)
                jset (this).timeField (assignedValue)
                jset (this).playingField (False)
    pure ()


frame :: (JavaObjectClass this_) => this_ -> IO (Int)
frame object_ = jmethod object_ "frame" (\() -> (frame_impl (javaCast object_ :: GDVideoTimeline))) ()

frame_super :: (JavaObjectClass this_) => this_ -> IO (Int)
frame_super object_ = (frame_impl (javaCast object_ :: GDVideoTimeline))

frame_impl :: GDVideoTimeline -> IO (Int)
frame_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (0) (jmin (jint ((jget (this).frames) - 1)) (jd2i (((jget (this).timeField) * (jget (this).rate))))))) :: Int32) :: Int))


strip :: (JavaObjectClass this_) => this_ -> IO (Int)
strip object_ = jmethod object_ "strip" (\() -> (strip_impl (javaCast object_ :: GDVideoTimeline))) ()

strip_super :: (JavaObjectClass this_) => this_ -> IO (Int)
strip_super object_ = (strip_impl (javaCast object_ :: GDVideoTimeline))

strip_impl :: GDVideoTimeline -> IO (Int)
strip_impl this = do
        hoisted_N68459 <- (GDVideoTimeline.frame this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jidiv hoisted_N68459 (jget (this).stripSize))) :: Int32) :: Int))


offset :: (JavaObjectClass this_) => this_ -> IO (Int)
offset object_ = jmethod object_ "offset" (\() -> (offset_impl (javaCast object_ :: GDVideoTimeline))) ()

offset_super :: (JavaObjectClass this_) => this_ -> IO (Int)
offset_super object_ = (offset_impl (javaCast object_ :: GDVideoTimeline))

offset_impl :: GDVideoTimeline -> IO (Int)
offset_impl this = do
        hoisted_N68524 <- (GDVideoTimeline.frame this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jirem hoisted_N68524 (jget (this).stripSize))) :: Int32) :: Int))


