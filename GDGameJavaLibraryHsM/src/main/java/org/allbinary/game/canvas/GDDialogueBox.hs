{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDDialogueBox where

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
import qualified GDDialogueBoxLine -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDSettingsDialog -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDDialogueBox = GDDialogueBox
    { header_ :: JavaHeader
    , lines :: IORef (ArrayList.ArrayList)
    , ids :: IORef (ArrayList.ArrayList)
    , labels :: IORef (ArrayList.ArrayList)
    , starts :: IORef (ArrayList.ArrayList)
    , ends :: IORef (ArrayList.ArrayList)
    , initialSpeed :: IORef (Double)
    , openOnAdd :: IORef (Bool)
    , anywhere :: IORef (Bool)
    , initialPause :: IORef (Bool)
    , escape :: IORef (Bool)
    , initialPortrait :: IORef (Bool)
    , closeAtEnd :: IORef (Bool)
    , controls :: IORef (Bool)
    , widthMode :: IORef (String)
    , spacing :: IORef (Int)
    , style :: IORef (JavaArray (Int))
    , bounds :: IORef (JavaArray (Int))
    , current :: IORef (Int)
    , focused :: IORef (Int)
    , speed :: IORef (Double)
    , revealed :: IORef (Double)
    , priorScale :: IORef (Double)
    , openField :: IORef (Bool)
    , pause :: IORef (Bool)
    , portraitField :: IORef (Bool)
    , pendingClose :: IORef (Bool)
    , layoutDirty :: IORef (Bool)
    , pickedField :: IORef (String)
    , inputFrame :: IORef (Int64)
    , openedFrame :: IORef (Int64)
    , pickedFrame :: IORef (Int64)
    , advancedFrame :: IORef (Int64)
    , typedFrame :: IORef (Int64)
    , finishedFrame :: IORef (Int64)
    }

instance JavaNull GDDialogueBox where
    javaNull = javaNullRecord "GDDialogueBox"

instance JavaEquals GDDialogueBox where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDDialogueBox where
    (==) = jrecordEquals

instance JavaObjectClass GDDialogueBox where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDDialogueBox"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "lines" GDDialogueBox a where
    jfieldOf object = object.lines

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "ids" GDDialogueBox a where
    jfieldOf object = object.ids

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "labels" GDDialogueBox a where
    jfieldOf object = object.labels

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "starts" GDDialogueBox a where
    jfieldOf object = object.starts

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "ends" GDDialogueBox a where
    jfieldOf object = object.ends

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "initialSpeed" GDDialogueBox a where
    jfieldOf object = object.initialSpeed

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "openOnAdd" GDDialogueBox a where
    jfieldOf object = object.openOnAdd

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "anywhere" GDDialogueBox a where
    jfieldOf object = object.anywhere

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialPause" GDDialogueBox a where
    jfieldOf object = object.initialPause

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "escape" GDDialogueBox a where
    jfieldOf object = object.escape

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialPortrait" GDDialogueBox a where
    jfieldOf object = object.initialPortrait

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "closeAtEnd" GDDialogueBox a where
    jfieldOf object = object.closeAtEnd

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "controls" GDDialogueBox a where
    jfieldOf object = object.controls

instance (a ~ (String)) => JavaFieldOf.JFieldOf "widthMode" GDDialogueBox a where
    jfieldOf object = object.widthMode

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "spacing" GDDialogueBox a where
    jfieldOf object = object.spacing

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "style" GDDialogueBox a where
    jfieldOf object = object.style

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDDialogueBox a where
    jfieldOf object = object.bounds

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "current" GDDialogueBox a where
    jfieldOf object = object.current

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "focused" GDDialogueBox a where
    jfieldOf object = object.focused

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" GDDialogueBox a where
    jfieldOf object = object.speed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "revealed" GDDialogueBox a where
    jfieldOf object = object.revealed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "priorScale" GDDialogueBox a where
    jfieldOf object = object.priorScale

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "openField" GDDialogueBox a where
    jfieldOf object = object.openField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pause" GDDialogueBox a where
    jfieldOf object = object.pause

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "portraitField" GDDialogueBox a where
    jfieldOf object = object.portraitField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pendingClose" GDDialogueBox a where
    jfieldOf object = object.pendingClose

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "layoutDirty" GDDialogueBox a where
    jfieldOf object = object.layoutDirty

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pickedField" GDDialogueBox a where
    jfieldOf object = object.pickedField

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "inputFrame" GDDialogueBox a where
    jfieldOf object = object.inputFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "openedFrame" GDDialogueBox a where
    jfieldOf object = object.openedFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "pickedFrame" GDDialogueBox a where
    jfieldOf object = object.pickedFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "advancedFrame" GDDialogueBox a where
    jfieldOf object = object.advancedFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "typedFrame" GDDialogueBox a where
    jfieldOf object = object.typedFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "finishedFrame" GDDialogueBox a where
    jfieldOf object = object.finishedFrame

eMPTY :: GDDialogueBox
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_11 (0 :: Double) False False False False False False False "" 0 (jnewArray (0) 0 :: JavaArray (Int))))

wIDTH :: Int
wIDTH = 0

hEIGHT :: Int
hEIGHT = 1

bODY_LEFT :: Int
bODY_LEFT = 2

bODY_TOP :: Int
bODY_TOP = 3

bODY_WIDTH :: Int
bODY_WIDTH = 4

fULL_LEFT :: Int
fULL_LEFT = 5

bUTTON_WIDTH :: Int
bUTTON_WIDTH = 6

bUTTON_HEIGHT :: Int
bUTTON_HEIGHT = 7

sIDE_MARGIN :: Int
sIDE_MARGIN = 8

mINIMUM_WIDTH :: Int
mINIMUM_WIDTH = 9

gAP :: Int
gAP = 10

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDDialogueBox
newRecord_ = do
    header_ <- newJavaHeader
    lines <- newIORef javaNull
    ids <- newIORef javaNull
    labels <- newIORef javaNull
    starts <- newIORef javaNull
    ends <- newIORef javaNull
    initialSpeed <- newIORef 0.0
    openOnAdd <- newIORef False
    anywhere <- newIORef False
    initialPause <- newIORef False
    escape <- newIORef False
    initialPortrait <- newIORef False
    closeAtEnd <- newIORef False
    controls <- newIORef False
    widthMode <- newIORef ""
    spacing <- newIORef 0
    style <- newIORef javaNull
    bounds <- newIORef javaNull
    current <- newIORef 0
    focused <- newIORef 0
    speed <- newIORef 0.0
    revealed <- newIORef 0.0
    priorScale <- newIORef 0.0
    openField <- newIORef False
    pause <- newIORef False
    portraitField <- newIORef False
    pendingClose <- newIORef False
    layoutDirty <- newIORef False
    pickedField <- newIORef ""
    inputFrame <- newIORef 0
    openedFrame <- newIORef 0
    pickedFrame <- newIORef 0
    advancedFrame <- newIORef 0
    typedFrame <- newIORef 0
    finishedFrame <- newIORef 0
    let this = GDDialogueBox header_ lines ids labels starts ends initialSpeed openOnAdd anywhere initialPause escape initialPortrait closeAtEnd controls widthMode spacing style bounds current focused speed revealed priorScale openField pause portraitField pendingClose layoutDirty pickedField inputFrame openedFrame pickedFrame advancedFrame typedFrame finishedFrame
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "setPause" (\() -> setPause_impl this)
    jregisterMethod header_ "setPortrait" (\() -> setPortrait_impl this)
    jregisterMethod header_ "setSpeed" (\() -> setSpeed_impl this)
    jregisterMethod header_ "open" (\() -> open_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    jregisterMethod header_ "addLine" (\() -> addLine_impl this)
    jregisterMethod header_ "addChoice" (\() -> addChoice_impl this)
    jregisterMethod header_ "loadLine" (\() -> loadLine_impl this)
    jregisterMethod header_ "skip" (\() -> skip_impl this)
    jregisterMethod header_ "typing" (\() -> typing_impl this)
    jregisterMethod header_ "waiting" (\() -> waiting_impl this)
    jregisterMethod header_ "isOpen" (\() -> isOpen_impl this)
    jregisterMethod header_ "finished" (\() -> finished_impl this)
    jregisterMethod header_ "advanced" (\() -> advanced_impl this)
    jregisterMethod header_ "typed" (\() -> typed_impl this)
    jregisterMethod header_ "chose" (\() -> chose_impl this)
    jregisterMethod header_ "picked" (\() -> picked_impl this)
    jregisterMethod header_ "focusedChoice" (\() -> focusedChoice_impl this)
    jregisterMethod header_ "speaker" (\() -> speaker_impl this)
    jregisterMethod header_ "portrait" (\() -> portrait_impl this)
    jregisterMethod header_ "lineIndex" (\() -> lineIndex_impl this)
    jregisterMethod header_ "lineCount" (\() -> lineCount_impl this)
    jregisterMethod header_ "advance" (\() -> advance_impl this)
    jregisterMethod header_ "input" (\() -> input_impl this)
    jregisterMethod header_ "choiceBounds" (\() -> choiceBounds_impl this)
    jregisterMethod header_ "layoutBodyText" (\() -> layoutBodyText_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDDialogueBox -> IO ()
initFields_ this = do
    jset this.lines =<< (ArrayList.new_)
    jset this.ids =<< (ArrayList.new_)
    jset this.labels =<< (ArrayList.new_)
    jset this.starts =<< (ArrayList.new_)
    jset this.ends =<< (ArrayList.new_)
    jset this.bounds ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.priorScale ((1 :: Double))
    jset this.pickedField ("")
    jset this.inputFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.openedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.pickedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.advancedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.typedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.finishedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_11 :: Double -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> String -> Int -> JavaArray (Int) -> IO GDDialogueBox
new_11 speed openOnAdd anywhere pause escape portrait closeAtEnd controls widthMode spacing style = do
    this <- newRecord_
    init_11 this speed openOnAdd anywhere pause escape portrait closeAtEnd controls widthMode spacing style
    pure this

init_11 :: GDDialogueBox -> Double -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> String -> Int -> JavaArray (Int) -> IO ()
init_11 this speed openOnAdd anywhere pause escape portrait closeAtEnd controls widthMode spacing style = do
        initFields_ this
        jset (this).initialSpeed (speed)
        jset (this).openOnAdd (openOnAdd)
        jset (this).anywhere (anywhere)
        jset (this).initialPause (pause)
        jset (this).escape (escape)
        jset (this).initialPortrait (portrait)
        jset (this).closeAtEnd (closeAtEnd)
        jset (this).controls (controls)
        jset (this).widthMode (jforceString (widthMode))
        jset (this).spacing (spacing)
        jset (this).style (style)
        Control.Monad.void (GDDialogueBox.reset this)
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDDialogueBox))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDDialogueBox))

reset_impl :: GDDialogueBox -> IO (())
reset_impl this = do
        Control.Monad.void (GDDialogueBox.clear this)
        jset (this).openField (False)
        jset (this).pause ((jget (this).initialPause))
        jset (this).portraitField ((jget (this).initialPortrait))
        jset (this).speed ((jget (this).initialSpeed))
        jset (this).inputFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).openedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).pickedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).finishedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).advancedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).typedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).pickedField (jforceString (""))
        pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDDialogueBox))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDDialogueBox))

clear_impl :: GDDialogueBox -> IO (())
clear_impl this = do
        Control.Monad.void (ArrayList.clear ((jget (this).lines)))
        Control.Monad.void (ArrayList.clear ((jget (this).ids)))
        Control.Monad.void (ArrayList.clear ((jget (this).labels)))
        jset (this).current (0)
        jset (this).focused (0)
        jset (this).revealed ((0 :: Double))
        jset (this).layoutDirty (True)
        jset (this).bounds ((jnewArray (0) 0 :: JavaArray (Int)))
        pure ()


setPause :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Bool -> IO (())
setPause object_ a1 a2 = jmethod object_ "setPause" (\() -> (setPause_impl (javaCast object_ :: GDDialogueBox))) () a1 a2

setPause_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Bool -> IO (())
setPause_super object_ a1 a2 = (setPause_impl (javaCast object_ :: GDDialogueBox)) a1 a2

setPause_impl :: GDDialogueBox -> GDInstructionState.GDInstructionState -> Bool -> IO (())
setPause_impl this state !pause = do
        readIORef (this).openField >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jget (this).pause) /= pause)) $ do
            if pause then do
                jset (this).priorScale ((jget (state).timeScale))
                jset (state).timeScale ((0 :: Double))
            else do
                jset (state).timeScale ((jget (this).priorScale))
        jset (this).pause (pause)
        pure ()


setPortrait :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setPortrait object_ a1 = jmethod object_ "setPortrait" (\() -> (setPortrait_impl (javaCast object_ :: GDDialogueBox))) () a1

setPortrait_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setPortrait_super object_ a1 = (setPortrait_impl (javaCast object_ :: GDDialogueBox)) a1

setPortrait_impl :: GDDialogueBox -> Bool -> IO (())
setPortrait_impl this !portrait = do
        jset (this).portraitField (portrait)
        jset (this).layoutDirty (True)
        pure ()


setSpeed :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setSpeed object_ a1 = jmethod object_ "setSpeed" (\() -> (setSpeed_impl (javaCast object_ :: GDDialogueBox))) () a1

setSpeed_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setSpeed_super object_ a1 = (setSpeed_impl (javaCast object_ :: GDDialogueBox)) a1

setSpeed_impl :: GDDialogueBox -> Double -> IO (())
setSpeed_impl this !speed = do
        jset (this).speed (speed)
        when (speed <= ((0 :: Double))) $ do
            Control.Monad.void (GDDialogueBox.skip this)
        pure ()


open :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
open object_ a1 = jmethod object_ "open" (\() -> (open_impl (javaCast object_ :: GDDialogueBox))) () a1

open_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
open_super object_ a1 = (open_impl (javaCast object_ :: GDDialogueBox)) a1

open_impl :: GDDialogueBox -> GDInstructionState.GDInstructionState -> IO (())
open_impl this state = do
        when ((Prelude.not (jget (this).openField)) && (jget (this).pause)) $ do
            jset (this).priorScale ((jget (state).timeScale))
            jset (state).timeScale ((0 :: Double))
        jset (this).openField (True)
        assignedValue <- (GDInstructionState.frameIndex state)
        jset (this).openedFrame (assignedValue)
        jset (this).inputFrame ((jget (this).openedFrame))
        jset (this).pendingClose (False)
        jset (this).current (0)
        Control.Monad.void (GDDialogueBox.loadLine this)
        pure ()


close :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
close object_ a1 = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: GDDialogueBox))) () a1

close_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
close_super object_ a1 = (close_impl (javaCast object_ :: GDDialogueBox)) a1

close_impl :: GDDialogueBox -> GDInstructionState.GDInstructionState -> IO (())
close_impl this state = do
        readIORef (this).openField >>= \javaGuardValue_ -> when (javaGuardValue_ && (jget (this).pause)) $ do
            jset (state).timeScale ((jget (this).priorScale))
        jset (this).openField (False)
        jset (this).pendingClose (False)
        pure ()


addLine :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> String -> Bool -> IO (())
addLine object_ a1 a2 a3 a4 a5 = jmethod object_ "addLine" (\() -> (addLine_impl (javaCast object_ :: GDDialogueBox))) () a1 a2 a3 a4 a5

addLine_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> String -> Bool -> IO (())
addLine_super object_ a1 a2 a3 a4 a5 = (addLine_impl (javaCast object_ :: GDDialogueBox)) a1 a2 a3 a4 a5

addLine_impl :: GDDialogueBox -> GDInstructionState.GDInstructionState -> String -> String -> String -> Bool -> IO (())
addLine_impl this state !speaker !body !portrait !replace = do
        when replace $ do
            Control.Monad.void (GDDialogueBox.clear this)
        hoisted_N70033 <- (GDDialogueBoxLine.new_3 speaker body portrait)
        Control.Monad.void (ArrayList.add ((jget (this).lines)) (hoisted_N70033))
        jset (this).pendingClose (False)
        if ((Prelude.not (jget (this).openField)) && (((jget (this).openOnAdd) || replace))) then do
            Control.Monad.void (GDDialogueBox.open this state)
        else (ArrayList.size ((jget (this).lines))) >>= \javaGuardValue_ -> when (javaGuardValue_ == 1) $ do
            Control.Monad.void (GDDialogueBox.loadLine this)
        pure ()


addChoice :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
addChoice object_ a1 a2 = jmethod object_ "addChoice" (\() -> (addChoice_impl (javaCast object_ :: GDDialogueBox))) () a1 a2

addChoice_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
addChoice_super object_ a1 a2 = (addChoice_impl (javaCast object_ :: GDDialogueBox)) a1 a2

addChoice_impl :: GDDialogueBox -> String -> String -> IO (())
addChoice_impl this !id !label = do
        Control.Monad.void (ArrayList.add ((jget (this).ids)) id)
        Control.Monad.void (ArrayList.add ((jget (this).labels)) label)
        jset (this).layoutDirty (True)
        pure ()


loadLine :: (JavaObjectClass this_) => this_ -> IO (())
loadLine object_ = jmethod object_ "loadLine" (\() -> (loadLine_impl (javaCast object_ :: GDDialogueBox))) ()

loadLine_super :: (JavaObjectClass this_) => this_ -> IO (())
loadLine_super object_ = (loadLine_impl (javaCast object_ :: GDDialogueBox))

loadLine_impl :: GDDialogueBox -> IO (())
loadLine_impl this = do
        jset (this).focused (0)
        jset (this).revealed ((0 :: Double))
        jset (this).layoutDirty (True)
        readIORef (this).speed >>= \javaGuardValue_ -> when (javaGuardValue_ <= ((0 :: Double))) $ do
            Control.Monad.void (GDDialogueBox.skip this)
        pure ()


skip :: (JavaObjectClass this_) => this_ -> IO (())
skip object_ = jmethod object_ "skip" (\() -> (skip_impl (javaCast object_ :: GDDialogueBox))) ()

skip_super :: (JavaObjectClass this_) => this_ -> IO (())
skip_super object_ = (skip_impl (javaCast object_ :: GDDialogueBox))

skip_impl :: GDDialogueBox -> IO (())
skip_impl this = do
        readIORef (this).current >>= \javaGuardValue_ -> when (javaGuardValue_ < (jio (ArrayList.size ((jget (this).lines))))) $ do
            hoisted_N70883 <- (ArrayList.get ((jget (this).lines)) (jget (this).current))
            jset (this).revealed ((Prelude.fromIntegral (Prelude.length (jget (((javaCast hoisted_N70883 :: GDDialogueBoxLine.GDDialogueBoxLine))).body))))
        pure ()


typing :: (JavaObjectClass this_) => this_ -> IO (Bool)
typing object_ = jmethod object_ "typing" (\() -> (typing_impl (javaCast object_ :: GDDialogueBox))) ()

typing_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
typing_super object_ = (typing_impl (javaCast object_ :: GDDialogueBox))

typing_impl :: GDDialogueBox -> IO (Bool)
typing_impl this = do
        hoisted_N70977 <- jpure ((jget (this).openField))
        jpure (((hoisted_N70977 && ((jget (this).current) < (jio (ArrayList.size ((jget (this).lines)))))) && ((jget (this).revealed) < ((Prelude.fromIntegral (Prelude.length (jget (((javaCast (jio (ArrayList.get ((jget (this).lines)) (jget (this).current))) :: GDDialogueBoxLine.GDDialogueBoxLine))).body)))))))


waiting :: (JavaObjectClass this_) => this_ -> IO (Bool)
waiting object_ = jmethod object_ "waiting" (\() -> (waiting_impl (javaCast object_ :: GDDialogueBox))) ()

waiting_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
waiting_super object_ = (waiting_impl (javaCast object_ :: GDDialogueBox))

waiting_impl :: GDDialogueBox -> IO (Bool)
waiting_impl this = do
        hoisted_N71183 <- jpure ((jget (this).openField))
        jpure ((((hoisted_N71183 && (Prelude.not (jio (GDDialogueBox.typing this)))) && ((jint ((jget (this).current) + 1)) == (jio (ArrayList.size ((jget (this).lines)))))) && (Prelude.not (jio (ArrayList.isEmpty ((jget (this).ids)))))))


isOpen :: (JavaObjectClass this_) => this_ -> IO (Bool)
isOpen object_ = jmethod object_ "isOpen" (\() -> (isOpen_impl (javaCast object_ :: GDDialogueBox))) ()

isOpen_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isOpen_super object_ = (isOpen_impl (javaCast object_ :: GDDialogueBox))

isOpen_impl :: GDDialogueBox -> IO (Bool)
isOpen_impl this = do
        jpure ((jget (this).openField))


finished :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
finished object_ a1 = jmethod object_ "finished" (\() -> (finished_impl (javaCast object_ :: GDDialogueBox))) () a1

finished_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
finished_super object_ a1 = (finished_impl (javaCast object_ :: GDDialogueBox)) a1

finished_impl :: GDDialogueBox -> Int64 -> IO (Bool)
finished_impl this !frame = do
        jpure (((jget (this).finishedFrame) == frame))


advanced :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
advanced object_ a1 = jmethod object_ "advanced" (\() -> (advanced_impl (javaCast object_ :: GDDialogueBox))) () a1

advanced_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
advanced_super object_ a1 = (advanced_impl (javaCast object_ :: GDDialogueBox)) a1

advanced_impl :: GDDialogueBox -> Int64 -> IO (Bool)
advanced_impl this !frame = do
        jpure (((jget (this).advancedFrame) == frame))


typed :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
typed object_ a1 = jmethod object_ "typed" (\() -> (typed_impl (javaCast object_ :: GDDialogueBox))) () a1

typed_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
typed_super object_ a1 = (typed_impl (javaCast object_ :: GDDialogueBox)) a1

typed_impl :: GDDialogueBox -> Int64 -> IO (Bool)
typed_impl this !frame = do
        jpure (((jget (this).typedFrame) == frame))


chose :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
chose object_ a1 = jmethod object_ "chose" (\() -> (chose_impl (javaCast object_ :: GDDialogueBox))) () a1

chose_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
chose_super object_ a1 = (chose_impl (javaCast object_ :: GDDialogueBox)) a1

chose_impl :: GDDialogueBox -> Int64 -> IO (Bool)
chose_impl this !frame = do
        jpure (((jget (this).pickedFrame) == frame))


picked :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
picked object_ a1 = jmethod object_ "picked" (\() -> (picked_impl (javaCast object_ :: GDDialogueBox))) () a1

picked_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
picked_super object_ a1 = (picked_impl (javaCast object_ :: GDDialogueBox)) a1

picked_impl :: GDDialogueBox -> Int64 -> IO (String)
picked_impl this !frame = do
        hoisted_N71679 <- (GDDialogueBox.chose this (frame))
        jpure ((if hoisted_N71679 then (jget (this).pickedField) else ""))


focusedChoice :: (JavaObjectClass this_) => this_ -> IO (String)
focusedChoice object_ = jmethod object_ "focusedChoice" (\() -> (focusedChoice_impl (javaCast object_ :: GDDialogueBox))) ()

focusedChoice_super :: (JavaObjectClass this_) => this_ -> IO (String)
focusedChoice_super object_ = (focusedChoice_impl (javaCast object_ :: GDDialogueBox))

focusedChoice_impl :: GDDialogueBox -> IO (String)
focusedChoice_impl this = do
        hoisted_N71788 <- (GDDialogueBox.waiting this)
        jpure ((if hoisted_N71788 then ((javaCast (jio (ArrayList.get ((jget (this).ids)) (jget (this).focused))) :: String)) else ""))


speaker :: (JavaObjectClass this_) => this_ -> IO (String)
speaker object_ = jmethod object_ "speaker" (\() -> (speaker_impl (javaCast object_ :: GDDialogueBox))) ()

speaker_super :: (JavaObjectClass this_) => this_ -> IO (String)
speaker_super object_ = (speaker_impl (javaCast object_ :: GDDialogueBox))

speaker_impl :: GDDialogueBox -> IO (String)
speaker_impl this = do
        hoisted_N71894 <- (ArrayList.isEmpty ((jget (this).lines)))
        jpure ((if hoisted_N71894 then "" else (jget (((javaCast (jio (ArrayList.get ((jget (this).lines)) (jget (this).current))) :: GDDialogueBoxLine.GDDialogueBoxLine))).speaker)))


portrait :: (JavaObjectClass this_) => this_ -> IO (String)
portrait object_ = jmethod object_ "portrait" (\() -> (portrait_impl (javaCast object_ :: GDDialogueBox))) ()

portrait_super :: (JavaObjectClass this_) => this_ -> IO (String)
portrait_super object_ = (portrait_impl (javaCast object_ :: GDDialogueBox))

portrait_impl :: GDDialogueBox -> IO (String)
portrait_impl this = do
        hoisted_N72026 <- (ArrayList.isEmpty ((jget (this).lines)))
        jpure ((if hoisted_N72026 then "" else (jget (((javaCast (jio (ArrayList.get ((jget (this).lines)) (jget (this).current))) :: GDDialogueBoxLine.GDDialogueBoxLine))).portrait)))


lineIndex :: (JavaObjectClass this_) => this_ -> IO (Int)
lineIndex object_ = jmethod object_ "lineIndex" (\() -> (lineIndex_impl (javaCast object_ :: GDDialogueBox))) ()

lineIndex_super :: (JavaObjectClass this_) => this_ -> IO (Int)
lineIndex_super object_ = (lineIndex_impl (javaCast object_ :: GDDialogueBox))

lineIndex_impl :: GDDialogueBox -> IO (Int)
lineIndex_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).current)) :: Int32) :: Int))


lineCount :: (JavaObjectClass this_) => this_ -> IO (Int)
lineCount object_ = jmethod object_ "lineCount" (\() -> (lineCount_impl (javaCast object_ :: GDDialogueBox))) ()

lineCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
lineCount_super object_ = (lineCount_impl (javaCast object_ :: GDDialogueBox))

lineCount_impl :: GDDialogueBox -> IO (Int)
lineCount_impl this = do
        (ArrayList.size ((jget (this).lines)))


advance :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
advance object_ a1 = jmethod object_ "advance" (\() -> (advance_impl (javaCast object_ :: GDDialogueBox))) () a1

advance_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> IO (())
advance_super object_ a1 = (advance_impl (javaCast object_ :: GDDialogueBox)) a1

advance_impl :: GDDialogueBox -> GDInstructionState.GDInstructionState -> IO (())
advance_impl this state = do
    javaCatchReturn $ do
        when ((Prelude.not (jget (this).openField)) || (jio (ArrayList.isEmpty ((jget (this).lines))))) $ do
            javaReturn (())
        (GDDialogueBox.typing this) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            Control.Monad.void (GDDialogueBox.skip this)
        else (GDDialogueBox.waiting this) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            hoisted_N72646 <- (ArrayList.get ((jget (this).ids)) (jget (this).focused))
            jset (this).pickedField ((javaCast hoisted_N72646 :: String))
            assignedValue <- (GDInstructionState.frameIndex state)
            jset (this).pickedFrame (assignedValue)
            Control.Monad.void (GDDialogueBox.clear this)
            jset (this).pendingClose ((jget (this).closeAtEnd))
        else if ((jint ((jget (this).current) + 1)) < (jio (ArrayList.size ((jget (this).lines))))) then do
            jset (this).current (jint ((jget (this).current) + 1))
            assignedValue <- (GDInstructionState.frameIndex state)
            jset (this).advancedFrame (assignedValue)
            Control.Monad.void (GDDialogueBox.loadLine this)
        else do
            assignedValue <- (GDInstructionState.frameIndex state)
            jset (this).finishedFrame (assignedValue)
            Control.Monad.void (GDDialogueBox.clear this)
            readIORef (this).closeAtEnd >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDDialogueBox.close this state)
    pure ()


input :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input object_ a1 a2 = jmethod object_ "input" (\() -> (input_impl (javaCast object_ :: GDDialogueBox))) () a1 a2

input_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_super object_ a1 a2 = (input_impl (javaCast object_ :: GDDialogueBox)) a1 a2

input_impl :: GDDialogueBox -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_impl this state layer = do
    javaCatchReturn $ do
        frame <- (GDInstructionState.frameIndex state)
        when ((Prelude.not (jget (this).openField)) || ((jget (this).inputFrame) == frame)) $ do
            javaReturn (())
        jset (this).inputFrame (frame)
        readIORef (this).pendingClose >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDDialogueBox.close this state)
            javaReturn (())
        (GDDialogueBox.typing this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            before <- jpure ((jd2i (jget (this).revealed)))
            hoisted_N73225 <- (ArrayList.get ((jget (this).lines)) (jget (this).current))
            jset (this).revealed ((jmin (Prelude.fromIntegral (Prelude.length (jget (((javaCast hoisted_N73225 :: GDDialogueBoxLine.GDDialogueBoxLine))).body))) ((jget (this).revealed) + ((jget (this).speed) * (jget (state).dialogueDelta)))))
            when ((jd2i (jget (this).revealed)) > before) $ do
                jset (this).typedFrame (frame)
        when ((((Prelude.not (jget (this).controls)) || (Prelude.not (jio (GDGameLayer.isVisible layer)))) || (Prelude.not (jio (GDInstructionState.layerVisible state (jget ((jget (layer).gdObject)).gdLayerName))))) || ((frame - (jget (this).openedFrame)) < ((2 :: Int64)))) $ do
            javaReturn (())
        readIORef (this).escape >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (GDInstructionState.justPressed state "Escape"))) $ do
            Control.Monad.void (GDDialogueBox.close this state)
            javaReturn (())
        (GDDialogueBox.waiting this) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            when ((jlength (jget (this).bounds)) /= (jint (2 + (jint (4 * (jio (ArrayList.size ((jget (this).ids))))))))) $ do
                hoisted_N73955 <- (GDGameLayer.getYP layer)
                Control.Monad.void (GDDialogueBox.choiceBounds this (hoisted_N73955) (jnewArray (0) 0 :: JavaArray (Int)))
            hit <- (GDInstructionState.titleHit state layer (jget (this).bounds))
            when (hit >= 0) $ do
                jset (this).focused (hit)
                Control.Monad.void (GDDialogueBox.advance this state)
                javaReturn (())
            (GDInstructionState.justPressed state "Up") >>= \javaGuardValue_ -> if (javaGuardValue_ || (jio (GDInstructionState.justPressed state "w"))) then do
                hoisted_N74450 <- jpure ((jget (this).focused))
                hoisted_N74465 <- (ArrayList.size ((jget (this).ids)))
                hoisted_N74498 <- (ArrayList.size ((jget (this).ids)))
                jset (this).focused ((jirem ((jint ((jint (hoisted_N74450 + hoisted_N74465)) - 1))) hoisted_N74498))
            else (GDInstructionState.justPressed state "Down") >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (GDInstructionState.justPressed state "s"))) $ do
                hoisted_N74350 <- jpure ((jget (this).focused))
                hoisted_N74372 <- (ArrayList.size ((jget (this).ids)))
                jset (this).focused ((jirem ((jint (hoisted_N74350 + 1))) hoisted_N74372))
        else when (if (jget (this).anywhere) then (jio (GDInstructionState.hasDialogueClick state)) else (jio (GDInstructionState.clicked state layer))) $ do
            Control.Monad.void (GDDialogueBox.advance this state)
            javaReturn (())
        (GDInstructionState.justPressed state "Space") >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (GDInstructionState.justPressed state "Return"))) $ do
            Control.Monad.void (GDDialogueBox.advance this state)
    pure ()


choiceBounds :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> IO (())
choiceBounds object_ a1 a2 = jmethod object_ "choiceBounds" (\() -> (choiceBounds_impl (javaCast object_ :: GDDialogueBox))) () a1 a2

choiceBounds_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> IO (())
choiceBounds_super object_ a1 a2 = (choiceBounds_impl (javaCast object_ :: GDDialogueBox)) a1 a2

choiceBounds_impl :: GDDialogueBox -> Int -> JavaArray (Int) -> IO (())
choiceBounds_impl this !originY measured = do
        width <- jpure ((jindex ((jget (this).style)) (GDDialogueBox.wIDTH)))
        height <- jpure ((jindex ((jget (this).style)) (GDDialogueBox.hEIGHT)))
        margin <- jpure ((jindex ((jget (this).style)) (GDDialogueBox.sIDE_MARGIN)))
        h <- jpure ((jindex ((jget (this).style)) (GDDialogueBox.bUTTON_HEIGHT)))
        hoisted_N75444 <- (ArrayList.size ((jget (this).ids)))
        stack <- jpure ((jint ((jint (hoisted_N75444 * ((jint (h + (jget (this).spacing)))))) - (jget (this).spacing))))
        gap <- jpure ((jindex ((jget (this).style)) (GDDialogueBox.gAP)))
        top <- jpure ((if (originY >= (jint ((jint (stack + gap)) + 8))) then (jint ((jint (Prelude.negate stack)) - gap)) else (jint (height + gap))))
        hoisted_N75792 <- (ArrayList.size ((jget (this).ids)))
        shape <- jpure ((jnewArray ((jint (2 + (jint (4 * hoisted_N75792))))) 0 :: JavaArray (Int)))
        jsetIndex shape (0) (width)
        jsetIndex shape (1) (height)
        widest <- newIORef =<< jpure (0 :: Int)
        jpure (measured) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \label -> javaIteration (pure ()) $ do
            jset widest ((jmax (jget widest) (jget label)))
        forM_ [0 .. (jio (ArrayList.size ((jget (this).ids)))) - 1] $ \i -> javaIteration (pure ()) $ do
            w <- newIORef =<< jpure ((jindex ((jget (this).style)) (GDDialogueBox.bUTTON_WIDTH)) :: Int)
            when ((i < (jlength measured)) && (Data.List.isPrefixOf "Fit to" (jget (this).widthMode))) $ do
                text <- jpure ((if ((jget (this).widthMode) == "Fit to each label") then (jindex measured (i)) else (jget widest)))
                jset w ((jmin (jint (width - (jint (2 * margin)))) (jmax (jindex ((jget (this).style)) (GDDialogueBox.mINIMUM_WIDTH)) (jint (text + h)))))
            start <- jpure ((jint (2 + (jint (i * 4)))))
            jsetIndex shape (start) ((jint ((jint (width - margin)) - (jget w))))
            jsetIndex shape ((jint (start + 1))) ((jint (top + (jint (i * ((jint (h + (jget (this).spacing)))))))))
            jsetIndex shape ((jint (start + 2))) ((jget w))
            jsetIndex shape ((jint (start + 3))) (h)
        jset (this).bounds (shape)
        pure ()


layoutBodyText :: (JavaObjectClass this_) => this_ -> String -> Font.Font -> Int -> IO (())
layoutBodyText object_ a1 a2 a3 = jmethod object_ "layoutBodyText" (\() -> (layoutBodyText_impl (javaCast object_ :: GDDialogueBox))) () a1 a2 a3

layoutBodyText_super :: (JavaObjectClass this_) => this_ -> String -> Font.Font -> Int -> IO (())
layoutBodyText_super object_ a1 a2 a3 = (layoutBodyText_impl (javaCast object_ :: GDDialogueBox)) a1 a2 a3

layoutBodyText_impl :: GDDialogueBox -> String -> Font.Font -> Int -> IO (())
layoutBodyText_impl this !text font !width = do
        Control.Monad.void (ArrayList.clear ((jget (this).starts)))
        Control.Monad.void (ArrayList.clear ((jget (this).ends)))
        first <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> readIORef first >>= \javaGuardValue_ -> when (javaGuardValue_ < (Prelude.length text)) $ javaIteration (loop) $ do
            end <- newIORef =<< jpure ((jget first) :: Int)
            space <- newIORef =<< jpure ((Prelude.negate 1) :: Int)
            Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> when (((jget end) < (Prelude.length text)) && (((Prelude.fromIntegral (Prelude.fromEnum (text Prelude.!! (jget end))))) /= (Prelude.fromIntegral (Prelude.fromEnum ('\n' :: Char))))) $ javaIteration (loop) $ do
                when (((jget end) > (jget first)) && ((jio (Font.stringWidth font (Prelude.take (((jint ((jget end) + 1))) - ((jget first))) (Prelude.drop ((jget first)) text)))) > width)) $ do
                    throwIO JavaBreak
                when (((Prelude.fromIntegral (Prelude.fromEnum (text Prelude.!! (jget end))))) == (Prelude.fromIntegral (Prelude.fromEnum (' ' :: Char)))) $ do
                    jset space ((jget end))
                jset end (jint ((jget end) + 1))
            when ((((jget end) < (Prelude.length text)) && (((Prelude.fromIntegral (Prelude.fromEnum (text Prelude.!! (jget end))))) /= (Prelude.fromIntegral (Prelude.fromEnum ('\n' :: Char))))) && ((jget space) > (jget first))) $ do
                jset end ((jget space))
            Control.Monad.void (ArrayList.add ((jget (this).starts)) ((jget first)))
            Control.Monad.void (ArrayList.add ((jget (this).ends)) ((jget end)))
            jset first ((jget end))
            fix $ \loop -> pure () >>= \() -> when (((jget first) < (Prelude.length text)) && (((Prelude.fromIntegral (Prelude.fromEnum (text Prelude.!! (jget first))))) == (Prelude.fromIntegral (Prelude.fromEnum (' ' :: Char))))) $ javaIteration (loop) $ do
                jset first (jint ((jget first) + 1))
            when (((jget first) < (Prelude.length text)) && (((Prelude.fromIntegral (Prelude.fromEnum (text Prelude.!! (jget first))))) == (Prelude.fromIntegral (Prelude.fromEnum ('\n' :: Char))))) $ do
                jset first (jint ((jget first) + 1))
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paint object_ a1 a2 a3 a4 a5 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDDialogueBox))) () a1 a2 a3 a4 a5

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 a4 a5 = (paint_impl (javaCast object_ :: GDDialogueBox)) a1 a2 a3 a4 a5

paint_impl :: GDDialogueBox -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paint_impl this graphics !x !y !width !height = do
    javaCatchReturn $ do
        when ((((Prelude.not (jget (this).openField)) || (jio (ArrayList.isEmpty ((jget (this).lines))))) || (width <= 0)) || (height <= 0)) $ do
            javaReturn (())
        hoisted_N78314 <- (ArrayList.get ((jget (this).lines)) (jget (this).current))
        line <- jpure ((javaCast hoisted_N78314 :: GDDialogueBoxLine.GDDialogueBoxLine))
        previous <- (Graphics.getFont graphics)
        color <- (Graphics.getColor graphics)
        sx <- jpure (((Prelude.fromIntegral width) / ((Prelude.fromIntegral (jindex ((jget (this).style)) (GDDialogueBox.wIDTH))))))
        sy <- jpure (((Prelude.fromIntegral height) / ((Prelude.fromIntegral (jindex ((jget (this).style)) (GDDialogueBox.hEIGHT))))))
        hoisted_N78712 <- jpure ((jget (this).portraitField))
        hasPortrait <- jpure (((hoisted_N78712 && (Prelude.not (Prelude.null (jget (line).portrait)))) && ((jindex ((jget (this).style)) (GDDialogueBox.fULL_LEFT)) < (jindex ((jget (this).style)) (GDDialogueBox.bODY_LEFT)))))
        left <- jpure ((if hasPortrait then (jindex ((jget (this).style)) (GDDialogueBox.bODY_LEFT)) else (jindex ((jget (this).style)) (GDDialogueBox.fULL_LEFT))))
        textWidth <- jpure ((jmax (1) (jd2i ((((Prelude.fromIntegral ((jint ((jint ((jindex ((jget (this).style)) (GDDialogueBox.bODY_WIDTH)) + (jindex ((jget (this).style)) (GDDialogueBox.bODY_LEFT)))) - left))))) * sx)))))
        top <- jpure ((jint (y + (jd2i ((((Prelude.fromIntegral (jindex ((jget (this).style)) (GDDialogueBox.bODY_TOP)))) * sy))))))
        accent <- jpure ((if ((jindex ((jget (this).style)) (GDDialogueBox.wIDTH)) > 800) then 0x296451 else 0x246181))
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Graphics.setFont graphics previous)
            Control.Monad.void (Graphics.setColor_j1 graphics color)
            ) $ do
            normal <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_PLAIN) (jmax (10) (jidiv height 11)))
            bold <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) (jmax (10) (jidiv height 11)))
            readIORef (this).layoutDirty >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDDialogueBox.layoutBodyText this (jget (line).body) normal textWidth)
                hoisted_N79850 <- (ArrayList.size ((jget (this).labels)))
                widths <- jpure ((jnewArray (hoisted_N79850) 0 :: JavaArray (Int)))
                forM_ [0 .. (jlength widths) - 1] $ \i -> javaIteration (pure ()) $ do
                    hoisted_N79988 <- (ArrayList.get ((jget (this).labels)) i)
                    hoisted_N79966 <- (Font.stringWidth bold (javaCast hoisted_N79988 :: String))
                    jsetIndex widths (i) ((jd2i (Prelude.fromIntegral (Prelude.ceiling (((Prelude.fromIntegral hoisted_N79966)) / sx) :: Integer) :: Double)))
                Control.Monad.void (GDDialogueBox.choiceBounds this (jd2i ((((Prelude.fromIntegral y)) / sy))) widths)
                jset (this).layoutDirty (False)
            Control.Monad.void (GDSettingsDialog.box graphics x (jint (y + (jidiv height 8))) width (jidiv (jint (height * 7)) 8) accent)
            Control.Monad.void (GDSettingsDialog.box graphics (jint (x + 4)) (jint ((jint (y + (jidiv height 8))) + 4)) (jint (width - 8)) (jint ((jidiv (jint (height * 7)) 8) - 8)) 0x162338)
            Control.Monad.void (Graphics.setFont graphics bold)
            when (Prelude.not (Prelude.null (jget (line).speaker))) $ do
                hoisted_N80725 <- (Font.stringWidth bold (jget (line).speaker))
                plate <- jpure ((jmin (jidiv (jint (width * 4)) 5) (jmax (jidiv width 4) (jint (hoisted_N80725 + 40)))))
                Control.Monad.void (GDSettingsDialog.box graphics (jint (x + (jidiv width 16))) y plate (jidiv height 4) accent)
                Control.Monad.void (GDSettingsDialog.center graphics (jget (line).speaker) (jint ((jint (x + (jidiv width 16))) + (jidiv plate 2))) (jint (y + (jidiv height 8))))
            when hasPortrait $ do
                inset <- jpure ((jint (x + (jd2i ((((Prelude.fromIntegral (jindex ((jget (this).style)) (GDDialogueBox.fULL_LEFT)))) * sx))))))
                size <- jpure ((jint ((jd2i ((((Prelude.fromIntegral ((jint (left - (jindex ((jget (this).style)) (GDDialogueBox.fULL_LEFT))))))) * sx))) - 14)))
                Control.Monad.void (GDSettingsDialog.box graphics inset top size size accent)
                Control.Monad.void (GDSettingsDialog.center graphics (jget (line).portrait) (jint (inset + (jidiv size 2))) (jint (top + (jidiv size 2))))
            Control.Monad.void (Graphics.setFont graphics normal)
            forM_ [0 .. (jio (ArrayList.size ((jget (this).starts)))) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N81602 <- (ArrayList.get ((jget (this).starts)) i)
                start <- jpure (((javaCast hoisted_N81602 :: Int)))
                hoisted_N81703 <- (ArrayList.get ((jget (this).ends)) i)
                end <- jpure ((jmin ((javaCast hoisted_N81703 :: Int)) (jd2i (jget (this).revealed))))
                when (end <= start) $ do
                    throwIO JavaContinue
                hoisted_N81996 <- (Font.getHeight normal)
                hoisted_N82022 <- (Font.getHeight normal)
                Control.Monad.void (GDSettingsDialog.text graphics (Prelude.take ((end) - (start)) (Prelude.drop (start) (jget (line).body))) (jint (x + (jd2i ((((Prelude.fromIntegral left)) * sx))))) (jint ((jint (top + (jint (i * hoisted_N81996)))) + (jidiv hoisted_N82022 2))) 0xffffff)
            (GDDialogueBox.waiting this) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (Graphics.setFont graphics bold)
                forM_ [0 .. (jio (ArrayList.size ((jget (this).ids)))) - 1] $ \i -> javaIteration (pure ()) $ do
                    start <- jpure ((jint (2 + (jint (4 * i)))))
                    bx <- jpure ((jint (x + (jd2i ((((Prelude.fromIntegral (jindex ((jget (this).bounds)) (start)))) * sx))))))
                    by <- jpure ((jint (y + (jd2i ((((Prelude.fromIntegral (jindex ((jget (this).bounds)) ((jint (start + 1)))))) * sy))))))
                    w <- jpure ((jd2i ((((Prelude.fromIntegral (jindex ((jget (this).bounds)) ((jint (start + 2)))))) * sx))))
                    h <- jpure ((jd2i ((((Prelude.fromIntegral (jindex ((jget (this).bounds)) ((jint (start + 3)))))) * sy))))
                    Control.Monad.void (GDSettingsDialog.box graphics bx by w h (if (i == (jget (this).focused)) then 0x8c5b26 else accent))
                    hoisted_N83012 <- (ArrayList.get ((jget (this).labels)) i)
                    Control.Monad.void (GDSettingsDialog.center graphics (javaCast hoisted_N83012 :: String) (jint (bx + (jidiv w 2))) (jint (by + (jidiv h 2))))
            else (GDDialogueBox.typing this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (GDSettingsDialog.text graphics ">" (jint ((jint (x + width)) - 46)) (jint ((jint (y + height)) - 34)) 0xffdc84)
    pure ()

-- Java nested class GDDialogueBoxLine: move it to its own module GDDialogueBoxLine

