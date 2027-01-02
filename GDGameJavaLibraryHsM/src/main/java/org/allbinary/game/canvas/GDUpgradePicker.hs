{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDUpgradePicker where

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
import qualified GDUpgradePickerCard -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDSettingsDialog -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDUpgradePicker = GDUpgradePicker
    { header_ :: JavaHeader
    , cards :: IORef (ArrayList.ArrayList)
    , originalTitle :: IORef (String)
    , originalSubtitle :: IORef (String)
    , originalRerollText :: IORef (String)
    , originalCount :: IORef (Int)
    , spacing :: IORef (Int)
    , pause :: IORef (Bool)
    , darken :: IORef (Bool)
    , escape :: IORef (Bool)
    , lastFrame :: IORef (Int64)
    , pickedFrame :: IORef (Int64)
    , rerollFrame :: IORef (Int64)
    , pickedField :: IORef (String)
    , focused :: IORef (Int)
    , bounds :: IORef (JavaArray (Int))
    , opened :: IORef (Bool)
    , previousScale :: IORef (Double)
    , title :: IORef (String)
    , subtitle :: IORef (String)
    , rerollText :: IORef (String)
    , rerolls :: IORef (Int)
    }

instance JavaNull GDUpgradePicker where
    javaNull = javaNullRecord "GDUpgradePicker"

instance JavaEquals GDUpgradePicker where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDUpgradePicker where
    (==) = jrecordEquals

instance JavaObjectClass GDUpgradePicker where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDUpgradePicker"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "cards" GDUpgradePicker a where
    jfieldOf object = object.cards

instance (a ~ (String)) => JavaFieldOf.JFieldOf "originalTitle" GDUpgradePicker a where
    jfieldOf object = object.originalTitle

instance (a ~ (String)) => JavaFieldOf.JFieldOf "originalSubtitle" GDUpgradePicker a where
    jfieldOf object = object.originalSubtitle

instance (a ~ (String)) => JavaFieldOf.JFieldOf "originalRerollText" GDUpgradePicker a where
    jfieldOf object = object.originalRerollText

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "originalCount" GDUpgradePicker a where
    jfieldOf object = object.originalCount

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "spacing" GDUpgradePicker a where
    jfieldOf object = object.spacing

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pause" GDUpgradePicker a where
    jfieldOf object = object.pause

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "darken" GDUpgradePicker a where
    jfieldOf object = object.darken

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "escape" GDUpgradePicker a where
    jfieldOf object = object.escape

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "lastFrame" GDUpgradePicker a where
    jfieldOf object = object.lastFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "pickedFrame" GDUpgradePicker a where
    jfieldOf object = object.pickedFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "rerollFrame" GDUpgradePicker a where
    jfieldOf object = object.rerollFrame

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pickedField" GDUpgradePicker a where
    jfieldOf object = object.pickedField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "focused" GDUpgradePicker a where
    jfieldOf object = object.focused

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDUpgradePicker a where
    jfieldOf object = object.bounds

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "opened" GDUpgradePicker a where
    jfieldOf object = object.opened

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "previousScale" GDUpgradePicker a where
    jfieldOf object = object.previousScale

instance (a ~ (String)) => JavaFieldOf.JFieldOf "title" GDUpgradePicker a where
    jfieldOf object = object.title

instance (a ~ (String)) => JavaFieldOf.JFieldOf "subtitle" GDUpgradePicker a where
    jfieldOf object = object.subtitle

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rerollText" GDUpgradePicker a where
    jfieldOf object = object.rerollText

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "rerolls" GDUpgradePicker a where
    jfieldOf object = object.rerolls

eMPTY :: GDUpgradePicker
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_8 "" "" "" 0 0 False False False))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDUpgradePicker
newRecord_ = do
    header_ <- newJavaHeader
    cards <- newIORef javaNull
    originalTitle <- newIORef ""
    originalSubtitle <- newIORef ""
    originalRerollText <- newIORef ""
    originalCount <- newIORef 0
    spacing <- newIORef 0
    pause <- newIORef False
    darken <- newIORef False
    escape <- newIORef False
    lastFrame <- newIORef 0
    pickedFrame <- newIORef 0
    rerollFrame <- newIORef 0
    pickedField <- newIORef ""
    focused <- newIORef 0
    bounds <- newIORef javaNull
    opened <- newIORef False
    previousScale <- newIORef 0.0
    title <- newIORef ""
    subtitle <- newIORef ""
    rerollText <- newIORef ""
    rerolls <- newIORef 0
    let this = GDUpgradePicker header_ cards originalTitle originalSubtitle originalRerollText originalCount spacing pause darken escape lastFrame pickedFrame rerollFrame pickedField focused bounds opened previousScale title subtitle rerollText rerolls
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "count" (\() -> count_impl this)
    jregisterMethod header_ "isOpen" (\() -> isOpen_impl this)
    jregisterMethod header_ "rerolled" (\() -> rerolled_impl this)
    jregisterMethod header_ "wasPicked" (\() -> wasPicked_impl this)
    jregisterMethod header_ "picked" (\() -> picked_impl this)
    jregisterMethod header_ "open" (\() -> open_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    jregisterMethod header_ "layout" (\() -> layout_impl this)
    jregisterMethod header_ "input" (\() -> input_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDUpgradePicker -> IO ()
initFields_ this = do
    jset this.cards =<< (ArrayList.new_)
    jset this.lastFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.pickedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.rerollFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.pickedField ("")
    jset this.bounds ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.previousScale ((1 :: Double))
    pure ()

new_8 :: String -> String -> String -> Int -> Int -> Bool -> Bool -> Bool -> IO GDUpgradePicker
new_8 title subtitle rerollText rerolls spacing pause darken escape = do
    this <- newRecord_
    init_8 this title subtitle rerollText rerolls spacing pause darken escape
    pure this

init_8 :: GDUpgradePicker -> String -> String -> String -> Int -> Int -> Bool -> Bool -> Bool -> IO ()
init_8 this title subtitle rerollText rerolls spacing pause darken escape = do
        initFields_ this
        jset (this).originalTitle (jforceString (title))
        jset (this).originalSubtitle (jforceString (subtitle))
        jset (this).originalRerollText (jforceString (rerollText))
        jset (this).originalCount ((jmax (0) (rerolls)))
        jset (this).spacing ((jmax (0) (spacing)))
        jset (this).pause (pause)
        jset (this).darken (darken)
        jset (this).escape (escape)
        Control.Monad.void (GDUpgradePicker.reset this)
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDUpgradePicker))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDUpgradePicker))

reset_impl :: GDUpgradePicker -> IO (())
reset_impl this = do
        Control.Monad.void (GDUpgradePicker.clear this)
        jset (this).title (jforceString ((jget (this).originalTitle)))
        jset (this).subtitle (jforceString ((jget (this).originalSubtitle)))
        jset (this).rerollText (jforceString ((jget (this).originalRerollText)))
        jset (this).rerolls ((jget (this).originalCount))
        jset (this).opened (False)
        jset (this).lastFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).pickedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).rerollFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).pickedField (jforceString (""))
        pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDUpgradePicker))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDUpgradePicker))

clear_impl :: GDUpgradePicker -> IO (())
clear_impl this = do
        Control.Monad.void (ArrayList.clear ((jget (this).cards)))
        jset (this).focused (0)
        jset (this).bounds ((jnewArray (0) 0 :: JavaArray (Int)))
        pure ()


add :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (())
add object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDUpgradePicker))) () a1 a2 a3 a4 a5 a6 a7

add_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (())
add_super object_ a1 a2 a3 a4 a5 a6 a7 = (add_impl (javaCast object_ :: GDUpgradePicker)) a1 a2 a3 a4 a5 a6 a7

add_impl :: GDUpgradePicker -> String -> String -> String -> String -> String -> String -> String -> IO (())
add_impl this !id !title !description !icon !rarity !badge !stat = do
        hoisted_N68481 <- (GDUpgradePickerCard.new_7 id title description icon rarity badge stat)
        Control.Monad.void (ArrayList.add ((jget (this).cards)) (hoisted_N68481))
        pure ()


count :: (JavaObjectClass this_) => this_ -> IO (Int)
count object_ = jmethod object_ "count" (\() -> (count_impl (javaCast object_ :: GDUpgradePicker))) ()

count_super :: (JavaObjectClass this_) => this_ -> IO (Int)
count_super object_ = (count_impl (javaCast object_ :: GDUpgradePicker))

count_impl :: GDUpgradePicker -> IO (Int)
count_impl this = do
        (ArrayList.size ((jget (this).cards)))


isOpen :: (JavaObjectClass this_) => this_ -> IO (Bool)
isOpen object_ = jmethod object_ "isOpen" (\() -> (isOpen_impl (javaCast object_ :: GDUpgradePicker))) ()

isOpen_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isOpen_super object_ = (isOpen_impl (javaCast object_ :: GDUpgradePicker))

isOpen_impl :: GDUpgradePicker -> IO (Bool)
isOpen_impl this = do
        jpure ((jget (this).opened))


rerolled :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
rerolled object_ a1 = jmethod object_ "rerolled" (\() -> (rerolled_impl (javaCast object_ :: GDUpgradePicker))) () a1

rerolled_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
rerolled_super object_ a1 = (rerolled_impl (javaCast object_ :: GDUpgradePicker)) a1

rerolled_impl :: GDUpgradePicker -> Int64 -> IO (Bool)
rerolled_impl this !frame = do
        jpure (((jget (this).rerollFrame) == frame))


wasPicked :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
wasPicked object_ a1 = jmethod object_ "wasPicked" (\() -> (wasPicked_impl (javaCast object_ :: GDUpgradePicker))) () a1

wasPicked_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
wasPicked_super object_ a1 = (wasPicked_impl (javaCast object_ :: GDUpgradePicker)) a1

wasPicked_impl :: GDUpgradePicker -> Int64 -> IO (Bool)
wasPicked_impl this !frame = do
        jpure (((jget (this).pickedFrame) == frame))


picked :: (JavaObjectClass this_) => this_ -> Int64 -> String -> IO (Bool)
picked object_ a1 a2 = jmethod object_ "picked" (\() -> (picked_impl (javaCast object_ :: GDUpgradePicker))) () a1 a2

picked_super :: (JavaObjectClass this_) => this_ -> Int64 -> String -> IO (Bool)
picked_super object_ a1 a2 = (picked_impl (javaCast object_ :: GDUpgradePicker)) a1 a2

picked_impl :: GDUpgradePicker -> Int64 -> String -> IO (Bool)
picked_impl this !frame !id = do
        hoisted_N69005 <- (GDUpgradePicker.wasPicked this (frame))
        jpure ((hoisted_N69005 && ((jget (this).pickedField) == id)))


open :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
open object_ a1 = jmethod object_ "open" (\() -> (open_impl (javaCast object_ :: GDUpgradePicker))) () a1

open_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
open_super object_ a1 = (open_impl (javaCast object_ :: GDUpgradePicker)) a1

open_impl :: GDUpgradePicker -> GDInstructionState.GDInstructionState -> IO (())
open_impl this state = do
        when ((Prelude.not (jget (this).opened)) && (jget (this).pause)) $ do
            jset (this).previousScale ((jget (state).timeScale))
            jset (state).timeScale ((0 :: Double))
        jset (this).opened (True)
        assignedValue <- (GDInstructionState.frameIndex state)
        jset (this).lastFrame (assignedValue)
        jset (this).focused (0)
        pure ()


close :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
close object_ a1 = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: GDUpgradePicker))) () a1

close_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
close_super object_ a1 = (close_impl (javaCast object_ :: GDUpgradePicker)) a1

close_impl :: GDUpgradePicker -> GDInstructionState.GDInstructionState -> IO (())
close_impl this state = do
        readIORef (this).opened >>= \javaGuardValue_ -> when (javaGuardValue_ && (jget (this).pause)) $ do
            jset (state).timeScale ((jget (this).previousScale))
        jset (this).opened (False)
        pure ()


layout :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
layout object_ a1 a2 = jmethod object_ "layout" (\() -> (layout_impl (javaCast object_ :: GDUpgradePicker))) () a1 a2

layout_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
layout_super object_ a1 a2 = (layout_impl (javaCast object_ :: GDUpgradePicker)) a1 a2

layout_impl :: GDUpgradePicker -> Int -> Int -> IO (())
layout_impl this !width !height = do
    javaCatchReturn $ do
        count <- (ArrayList.size ((jget (this).cards)))
        length <- jpure ((jint (2 + (jint (4 * ((jint (count + 1))))))))
        when ((((jlength (jget (this).bounds)) == length) && ((jindex ((jget (this).bounds)) (0)) == width)) && ((jindex ((jget (this).bounds)) (1)) == height)) $ do
            javaReturn (())
        jset (this).bounds ((jnewArray (length) 0 :: JavaArray (Int)))
        jsetIndex ((jget (this).bounds)) (0) (width)
        jsetIndex ((jget (this).bounds)) (1) (height)
        gap <- jpure ((jmin (jget (this).spacing) (jidiv width ((jint (3 * ((jint (count + 1)))))))))
        cardWidth <- jpure ((jidiv ((jint (width - (jint (((jint (count + 1))) * gap))))) (jmax (1) (count))))
        forM_ [0 .. count - 1] $ \i -> javaIteration (pure ()) $ do
            start <- jpure ((jint (2 + (jint (4 * i)))))
            jsetIndex ((jget (this).bounds)) (start) ((jint (gap + (jint (i * ((jint (cardWidth + gap))))))))
            jsetIndex ((jget (this).bounds)) ((jint (start + 1))) ((jidiv height 5))
            jsetIndex ((jget (this).bounds)) ((jint (start + 2))) (cardWidth)
            jsetIndex ((jget (this).bounds)) ((jint (start + 3))) ((jidiv (jint (height * 3)) 5))
        jsetIndex ((jget (this).bounds)) ((jint (length - 4))) ((jidiv width 3))
        jsetIndex ((jget (this).bounds)) ((jint (length - 3))) ((jidiv (jint (height * 5)) 6))
        jsetIndex ((jget (this).bounds)) ((jint (length - 2))) ((jidiv width 3))
        jsetIndex ((jget (this).bounds)) ((jint (length - 1))) ((jidiv height 8))
    pure ()


input :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input object_ a1 a2 = jmethod object_ "input" (\() -> (input_impl (javaCast object_ :: GDUpgradePicker))) () a1 a2

input_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_super object_ a1 a2 = (input_impl (javaCast object_ :: GDUpgradePicker)) a1 a2

input_impl :: GDUpgradePicker -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_impl this state layer = do
    javaCatchReturn $ do
        frame <- (GDInstructionState.frameIndex state)
        when ((((Prelude.not (jget (this).opened)) || ((jget (this).lastFrame) == frame)) || (jio (ArrayList.isEmpty ((jget (this).cards))))) || (Prelude.not (jio (GDGameLayer.isVisible layer)))) $ do
            javaReturn (())
        jset (this).lastFrame (frame)
        Control.Monad.void (GDUpgradePicker.layout this (jget ((jget (layer).gdObject)).width) (jget ((jget (layer).gdObject)).height))
        hit <- (GDInstructionState.titleHit state layer (jget (this).bounds))
        count <- (ArrayList.size ((jget (this).cards)))
        readIORef (this).escape >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (GDInstructionState.justPressed state "Escape"))) $ do
            Control.Monad.void (GDUpgradePicker.close this state)
            javaReturn (())
        selection <- newIORef =<< jpure (hit :: Int)
        readIORef selection >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [0 .. (jmin (4) (count)) - 1] $ \i -> javaIteration (pure ()) $ do
                (GDInstructionState.justPressed state (jconcatStrings [("Num"), (javaToString ((jint (i + 1))))])) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    jset selection (i)
                    throwIO JavaBreak
        when (((jget (this).rerolls) > 0) && (((hit == count) || ((((jget selection) < 0) && (jio (GDInstructionState.justPressed state "r"))))))) $ do
            jset (this).rerolls (jint ((jget (this).rerolls) - 1))
            jset (this).rerollFrame (frame)
            javaReturn (())
        readIORef selection >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            (GDInstructionState.justPressed state "Right") >>= \javaGuardValue_ -> if (javaGuardValue_ || (jio (GDInstructionState.justPressed state "d"))) then do
                jset (this).focused ((jirem ((jint ((jget (this).focused) + 1))) count))
            else (GDInstructionState.justPressed state "Left") >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (GDInstructionState.justPressed state "a"))) $ do
                jset (this).focused ((jirem ((jint ((jint ((jget (this).focused) + count)) - 1))) count))
            (GDInstructionState.justPressed state "Space") >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (GDInstructionState.justPressed state "Return"))) $ do
                jset selection ((jget (this).focused))
        when (((jget selection) >= 0) && ((jget selection) < count)) $ do
            hoisted_N72617 <- (ArrayList.get ((jget (this).cards)) (jget selection))
            jset (this).pickedField (jforceString ((jget (((javaCast hoisted_N72617 :: GDUpgradePickerCard.GDUpgradePickerCard))).id)))
            jset (this).pickedFrame (frame)
            Control.Monad.void (GDUpgradePicker.close this state)
    pure ()


description :: Graphics.Graphics -> String -> Int -> Int -> Int -> IO (())
description graphics !text !center !y !width = do
        font <- (Graphics.getFont graphics)
        start <- newIORef =<< jpure (0 :: Int)
        row <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when (((jget row) < 3) && ((jget start) < (Prelude.length text))) $ javaIteration (do { jset row (jint ((jget row) + 1)); loop }) $ do
            end <- newIORef =<< jpure ((Prelude.length text) :: Int)
            fix $ \loop -> pure () >>= \() -> when (((jget end) > (jint ((jget start) + 1))) && ((jio (Font.stringWidth font (Prelude.take (((jget end)) - ((jget start))) (Prelude.drop ((jget start)) text)))) > width)) $ javaIteration (loop) $ do
                jset end (jint ((jget end) - 1))
            readIORef end >>= \javaGuardValue_ -> when (javaGuardValue_ < (Prelude.length text)) $ do
                space <- jpure ((jstringLastIndexOfFrom text ' ' (jget end)))
                when (space > (jget start)) $ do
                    jset end (space)
            hoisted_N73366 <- (Font.getHeight font)
            Control.Monad.void (GDSettingsDialog.center graphics (Prelude.take (((jget end)) - ((jget start))) (Prelude.drop ((jget start)) text)) center (jint (y + (jint ((jget row) * hoisted_N73366)))))
            jset start ((jget end))
            fix $ \loop -> pure () >>= \() -> when (((jget start) < (Prelude.length text)) && (((Prelude.fromIntegral (Prelude.fromEnum (text Prelude.!! (jget start))))) == (Prelude.fromIntegral (Prelude.fromEnum (' ' :: Char))))) $ javaIteration (loop) $ do
                jset start (jint ((jget start) + 1))
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paint object_ a1 a2 a3 a4 a5 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDUpgradePicker))) () a1 a2 a3 a4 a5

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 a4 a5 = (paint_impl (javaCast object_ :: GDUpgradePicker)) a1 a2 a3 a4 a5

paint_impl :: GDUpgradePicker -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paint_impl this graphics !x !y !width !height = do
    javaCatchReturn $ do
        when (((Prelude.not (jget (this).opened)) || (width <= 0)) || (height <= 0)) $ do
            javaReturn (())
        Control.Monad.void (GDUpgradePicker.layout this width height)
        font <- (Graphics.getFont graphics)
        color <- (Graphics.getColor graphics)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Graphics.setFont graphics font)
            Control.Monad.void (Graphics.setColor_j1 graphics color)
            ) $ do
            readIORef (this).darken >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDSettingsDialog.box graphics x y width height 0x141a30)
            hoisted_N74219 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) (jmax (12) (jidiv height 16)))
            Control.Monad.void (Graphics.setFont graphics (hoisted_N74219))
            Control.Monad.void (GDSettingsDialog.center graphics (jget (this).title) (jint (x + (jidiv width 2))) (jint (y + (jidiv height 15))))
            regular <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_PLAIN) (jmax (10) (jidiv height 30)))
            Control.Monad.void (Graphics.setFont graphics regular)
            Control.Monad.void (GDSettingsDialog.center graphics (jget (this).subtitle) (jint (x + (jidiv width 2))) (jint (y + (jidiv height 7))))
            forM_ [0 .. (jio (ArrayList.size ((jget (this).cards)))) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N74757 <- (ArrayList.get ((jget (this).cards)) i)
                card <- jpure ((javaCast hoisted_N74757 :: GDUpgradePickerCard.GDUpgradePickerCard))
                offset <- jpure ((jint (2 + (jint (4 * i)))))
                left <- jpure ((jint (x + (jindex ((jget (this).bounds)) (offset)))))
                top <- jpure ((jint (y + (jindex ((jget (this).bounds)) ((jint (offset + 1)))))))
                w <- jpure ((jindex ((jget (this).bounds)) ((jint (offset + 2)))))
                h <- jpure ((jindex ((jget (this).bounds)) ((jint (offset + 3)))))
                center <- jpure ((jint (left + (jidiv w 2))))
                hoisted_N75333 <- jpure ((jget (this).focused))
                Control.Monad.void (GDSettingsDialog.box graphics left top w h (if (i == hoisted_N75333) then 0xffffff else (jio (GDUpgradePickerCard.color card))))
                Control.Monad.void (GDSettingsDialog.box graphics (jint (left + 4)) (jint (top + 4)) (jint (w - 8)) (jint (h - 8)) (if (i == (jget (this).focused)) then 0x394575 else 0x283253))
                hoisted_N75608 <- jpure ((jget (card).rarity))
                hoisted_N75684 <- (GDUpgradePickerCard.color card)
                Control.Monad.void (GDSettingsDialog.text graphics (jconcatStrings [(javaToString ((jint (i + 1)))), ("  "), (hoisted_N75608)]) (jint (left + 14)) (jint (top + (jidiv h 10))) (hoisted_N75684))
                Control.Monad.void (GDSettingsDialog.center graphics (jget (card).badge) center (jint (top + (jidiv h 4))))
                hoisted_N75824 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) (jmax (11) (jmin (jidiv w 10) (jidiv h 13))))
                Control.Monad.void (Graphics.setFont graphics (hoisted_N75824))
                Control.Monad.void (GDSettingsDialog.center graphics (jget (card).title) center (jint (top + (jidiv (jint (h * 2)) 5))))
                Control.Monad.void (Graphics.setFont graphics regular)
                Control.Monad.void (GDUpgradePicker.description graphics (jget (card).description) center (jint (top + (jidiv (jint (h * 11)) 20))) (jint (w - 26)))
                Control.Monad.void (GDSettingsDialog.center graphics (jget (card).stat) center (jint (top + (jidiv (jint (h * 7)) 8))))
            button <- jpure ((jint ((jlength (jget (this).bounds)) - 4)))
            Control.Monad.void (GDSettingsDialog.box graphics (jint (x + (jindex ((jget (this).bounds)) (button)))) (jint (y + (jindex ((jget (this).bounds)) ((jint (button + 1)))))) (jindex ((jget (this).bounds)) ((jint (button + 2)))) (jindex ((jget (this).bounds)) ((jint (button + 3)))) (if ((jget (this).rerolls) > 0) then 0x395d90 else 0x3e4353))
            Control.Monad.void (GDSettingsDialog.center graphics (jconcatStrings [((jget (this).rerollText)), (" ("), (javaToString (jget (this).rerolls)), (")")]) (jint (x + (jidiv width 2))) (jint ((jint (y + (jindex ((jget (this).bounds)) ((jint (button + 1)))))) + (jidiv (jindex ((jget (this).bounds)) ((jint (button + 3)))) 2))))
    pure ()

-- Java nested class GDUpgradePickerCard: move it to its own module GDUpgradePickerCard

