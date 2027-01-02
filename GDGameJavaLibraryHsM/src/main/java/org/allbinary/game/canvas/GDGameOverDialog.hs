{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDGameOverDialog where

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
import qualified GDSettingsDialog -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDGameOverDialog = GDGameOverDialog
    { header_ :: JavaHeader
    , header :: IORef (String)
    , highScore :: IORef (String)
    , retry :: IORef (String)
    , maximum :: IORef (Int)
    , bounds :: IORef (JavaArray (Int))
    , ready :: IORef (Bool)
    , scoreLabel :: IORef (String)
    , challenge :: IORef (String)
    }

instance JavaNull GDGameOverDialog where
    javaNull = javaNullRecord "GDGameOverDialog"

instance JavaEquals GDGameOverDialog where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameOverDialog where
    (==) = jrecordEquals

instance JavaObjectClass GDGameOverDialog where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGameOverDialog"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "header" GDGameOverDialog a where
    jfieldOf object = object.header

instance (a ~ (String)) => JavaFieldOf.JFieldOf "highScore" GDGameOverDialog a where
    jfieldOf object = object.highScore

instance (a ~ (String)) => JavaFieldOf.JFieldOf "retry" GDGameOverDialog a where
    jfieldOf object = object.retry

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "maximum" GDGameOverDialog a where
    jfieldOf object = object.maximum

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDGameOverDialog a where
    jfieldOf object = object.bounds

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "ready" GDGameOverDialog a where
    jfieldOf object = object.ready

instance (a ~ (String)) => JavaFieldOf.JFieldOf "scoreLabel" GDGameOverDialog a where
    jfieldOf object = object.scoreLabel

instance (a ~ (String)) => JavaFieldOf.JFieldOf "challenge" GDGameOverDialog a where
    jfieldOf object = object.challenge

eMPTY :: GDGameOverDialog
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_5 "" "" "" 0 (jnewArray (0) 0 :: JavaArray (Int))))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameOverDialog
newRecord_ = do
    header_ <- newJavaHeader
    header <- newIORef ""
    highScore <- newIORef ""
    retry <- newIORef ""
    maximum <- newIORef 0
    bounds <- newIORef javaNull
    ready <- newIORef False
    scoreLabel <- newIORef ""
    challenge <- newIORef ""
    let this = GDGameOverDialog header_ header highScore retry maximum bounds ready scoreLabel challenge
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "setScore" (\() -> setScore_impl this)
    jregisterMethod header_ "retryClicked" (\() -> retryClicked_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDGameOverDialog -> IO ()
initFields_ this = do
    jset this.scoreLabel ("")
    jset this.challenge ("")
    pure ()

new_5 :: String -> String -> String -> Int -> JavaArray (Int) -> IO GDGameOverDialog
new_5 header highScore retry maximum bounds = do
    this <- newRecord_
    init_5 this header highScore retry maximum bounds
    pure this

init_5 :: GDGameOverDialog -> String -> String -> String -> Int -> JavaArray (Int) -> IO ()
init_5 this header highScore retry maximum bounds = do
        initFields_ this
        jset (this).header (jforceString (header))
        jset (this).highScore (jforceString (highScore))
        jset (this).retry (jforceString (retry))
        jset (this).maximum (maximum)
        jset (this).bounds (bounds)
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDGameOverDialog))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDGameOverDialog))

reset_impl :: GDGameOverDialog -> IO (())
reset_impl this = do
        jset (this).ready (False)
        pure ()


setScore :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setScore object_ a1 = jmethod object_ "setScore" (\() -> (setScore_impl (javaCast object_ :: GDGameOverDialog))) () a1

setScore_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setScore_super object_ a1 = (setScore_impl (javaCast object_ :: GDGameOverDialog)) a1

setScore_impl :: GDGameOverDialog -> Int -> IO (())
setScore_impl this !score = do
        jset (this).scoreLabel ((jconcatStrings [("You got "), (javaToString score), (" points!")]))
        jset (this).challenge (jforceString ((if (score < (jget (this).maximum)) then (jconcatStrings [("Can you get "), (javaToString (jget (this).maximum)), (" points?")]) else (jget (this).highScore))))
        jset (this).ready (True)
        pure ()


retryClicked :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
retryClicked object_ a1 a2 = jmethod object_ "retryClicked" (\() -> (retryClicked_impl (javaCast object_ :: GDGameOverDialog))) () a1 a2

retryClicked_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
retryClicked_super object_ a1 a2 = (retryClicked_impl (javaCast object_ :: GDGameOverDialog)) a1 a2

retryClicked_impl :: GDGameOverDialog -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
retryClicked_impl this state layer = do
        hoisted_N66690 <- jpure ((jget (this).ready))
        jpure (((hoisted_N66690 && (jio (GDGameLayer.isVisible layer))) && ((jio (GDInstructionState.titleHit state layer (jget (this).bounds))) == 0)))


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paint object_ a1 a2 a3 a4 a5 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDGameOverDialog))) () a1 a2 a3 a4 a5

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 a4 a5 = (paint_impl (javaCast object_ :: GDGameOverDialog)) a1 a2 a3 a4 a5

paint_impl :: GDGameOverDialog -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paint_impl this graphics !x !y !width !height = do
    javaCatchReturn $ do
        when (((((Prelude.not (jget (this).ready)) || (width <= 0)) || (height <= 0)) || ((jindex ((jget (this).bounds)) (0)) <= 0)) || ((jindex ((jget (this).bounds)) (1)) <= 0)) $ do
            javaReturn (())
        font <- (Graphics.getFont graphics)
        color <- (Graphics.getColor graphics)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Graphics.setFont graphics font)
            Control.Monad.void (Graphics.setColor_j1 graphics color)
            ) $ do
            center <- jpure ((jint (x + (jidiv width 2))))
            Control.Monad.void (GDSettingsDialog.box graphics x y width height 0x20213b)
            hoisted_N67377 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) (jmax (12) (jidiv height 11)))
            Control.Monad.void (Graphics.setFont graphics (hoisted_N67377))
            Control.Monad.void (GDSettingsDialog.center graphics (jget (this).header) center (jint (y + (jidiv height 4))))
            hoisted_N67595 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_PLAIN) (jmax (10) (jidiv height 16)))
            Control.Monad.void (Graphics.setFont graphics (hoisted_N67595))
            Control.Monad.void (GDSettingsDialog.center graphics (jget (this).scoreLabel) center (jint (y + (jidiv (jint (height * 2)) 5))))
            Control.Monad.void (GDSettingsDialog.center graphics (jget (this).challenge) center (jint (y + (jidiv (jint (height * 3)) 5))))
            left <- jpure ((jint (x + (jidiv (jint ((jindex ((jget (this).bounds)) (2)) * width)) (jindex ((jget (this).bounds)) (0))))))
            top <- jpure ((jint (y + (jidiv (jint ((jindex ((jget (this).bounds)) (3)) * height)) (jindex ((jget (this).bounds)) (1))))))
            w <- jpure ((jidiv (jint ((jindex ((jget (this).bounds)) (4)) * width)) (jindex ((jget (this).bounds)) (0))))
            h <- jpure ((jidiv (jint ((jindex ((jget (this).bounds)) (5)) * height)) (jindex ((jget (this).bounds)) (1))))
            Control.Monad.void (GDSettingsDialog.box graphics left top w h 0x783ac2)
            Control.Monad.void (GDSettingsDialog.center graphics (jget (this).retry) (jint (left + (jidiv w 2))) (jint (top + (jidiv h 2))))
    pure ()


