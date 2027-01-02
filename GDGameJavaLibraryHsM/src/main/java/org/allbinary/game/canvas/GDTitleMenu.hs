{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDTitleMenu where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDTitleMenu = GDTitleMenu
    { header_ :: JavaHeader
    , horizontal :: IORef (Bool)
    , keyboard :: IORef (Bool)
    , names :: IORef (JavaArray (String))
    , disabled :: IORef (JavaArray (Bool))
    , bounds :: IORef (JavaArray (Int))
    , selected :: IORef (Int)
    , clickedField :: IORef (String)
    , lastFrame :: IORef (Int64)
    , focused :: IORef (Bool)
    , initialized :: IORef (Bool)
    , initialVisibility :: IORef (Bool)
    }

instance JavaNull GDTitleMenu where
    javaNull = javaNullRecord "GDTitleMenu"

instance JavaEquals GDTitleMenu where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTitleMenu where
    (==) = jrecordEquals

instance JavaObjectClass GDTitleMenu where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDTitleMenu"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "horizontal" GDTitleMenu a where
    jfieldOf object = object.horizontal

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "keyboard" GDTitleMenu a where
    jfieldOf object = object.keyboard

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "names" GDTitleMenu a where
    jfieldOf object = object.names

instance (a ~ (JavaArray (Bool))) => JavaFieldOf.JFieldOf "disabled" GDTitleMenu a where
    jfieldOf object = object.disabled

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDTitleMenu a where
    jfieldOf object = object.bounds

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "selected" GDTitleMenu a where
    jfieldOf object = object.selected

instance (a ~ (String)) => JavaFieldOf.JFieldOf "clickedField" GDTitleMenu a where
    jfieldOf object = object.clickedField

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "lastFrame" GDTitleMenu a where
    jfieldOf object = object.lastFrame

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "focused" GDTitleMenu a where
    jfieldOf object = object.focused

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialized" GDTitleMenu a where
    jfieldOf object = object.initialized

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialVisibility" GDTitleMenu a where
    jfieldOf object = object.initialVisibility

eMPTY :: GDTitleMenu
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_4 False False (jnewArray (0) javaNull) (jnewArray (0) 0 :: JavaArray (Int))))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTitleMenu
newRecord_ = do
    header_ <- newJavaHeader
    horizontal <- newIORef False
    keyboard <- newIORef False
    names <- newIORef javaNull
    disabled <- newIORef javaNull
    bounds <- newIORef javaNull
    selected <- newIORef 0
    clickedField <- newIORef ""
    lastFrame <- newIORef 0
    focused <- newIORef False
    initialized <- newIORef False
    initialVisibility <- newIORef False
    let this = GDTitleMenu header_ horizontal keyboard names disabled bounds selected clickedField lastFrame focused initialized initialVisibility
    jregisterLevel header_ this
    jregisterMethod header_ "clicked" (\() -> clicked_impl this)
    jregisterMethod header_ "move" (\() -> move_impl this)
    jregisterMethod header_ "enable" (\() -> enable_impl this)
    jregisterMethod header_ "show" (\() -> show_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "input" (\() -> input_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDTitleMenu -> IO ()
initFields_ this = do
    jset this.clickedField ("")
    jset this.lastFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_4 :: Bool -> Bool -> JavaArray (String) -> JavaArray (Int) -> IO GDTitleMenu
new_4 horizontal keyboard names bounds = do
    this <- newRecord_
    init_4 this horizontal keyboard names bounds
    pure this

init_4 :: GDTitleMenu -> Bool -> Bool -> JavaArray (String) -> JavaArray (Int) -> IO ()
init_4 this horizontal keyboard names bounds = do
        initFields_ this
        jset (this).horizontal (horizontal)
        jset (this).keyboard (keyboard)
        jset (this).names (names)
        jset (this).disabled ((jnewArray ((jlength names)) False :: JavaArray (Bool)))
        jset (this).bounds (bounds)
        pure ()


clicked :: (JavaObjectClass this_) => this_ -> IO (String)
clicked object_ = jmethod object_ "clicked" (\() -> (clicked_impl (javaCast object_ :: GDTitleMenu))) ()

clicked_super :: (JavaObjectClass this_) => this_ -> IO (String)
clicked_super object_ = (clicked_impl (javaCast object_ :: GDTitleMenu))

clicked_impl :: GDTitleMenu -> IO (String)
clicked_impl this = do
        jpure ((jget (this).clickedField))


move :: (JavaObjectClass this_) => this_ -> Int -> IO (())
move object_ a1 = jmethod object_ "move" (\() -> (move_impl (javaCast object_ :: GDTitleMenu))) () a1

move_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
move_super object_ a1 = (move_impl (javaCast object_ :: GDTitleMenu)) a1

move_impl :: GDTitleMenu -> Int -> IO (())
move_impl this !step = do
        Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [0 .. (jlength (jget (this).names)) - 1] $ \i -> javaIteration (pure ()) $ do
            jset (this).selected ((jirem ((jint ((jint ((jget (this).selected) + step)) + (jlength (jget (this).names))))) (jlength (jget (this).names))))
            when (Prelude.not (jindex ((jget (this).disabled)) ((jget (this).selected)))) $ do
                throwIO JavaBreak
        pure ()


enable :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
enable object_ a1 a2 = jmethod object_ "enable" (\() -> (enable_impl (javaCast object_ :: GDTitleMenu))) () a1 a2

enable_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
enable_super object_ a1 a2 = (enable_impl (javaCast object_ :: GDTitleMenu)) a1 a2

enable_impl :: GDTitleMenu -> String -> Bool -> IO (())
enable_impl this !name !enabled = do
        forM_ [0 .. (jlength (jget (this).names)) - 1] $ \i -> javaIteration (pure ()) $ do
            when ((jindex ((jget (this).names)) (i)) == name) $ do
                jsetIndex ((jget (this).disabled)) (i) ((Prelude.not enabled))
                when ((Prelude.not enabled) && ((jget (this).selected) == i)) $ do
                    Control.Monad.void (GDTitleMenu.move this 1)
        pure ()


show :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
show object_ a1 a2 = jmethod object_ "show" (\() -> (show_impl (javaCast object_ :: GDTitleMenu))) () a1 a2

show_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
show_super object_ a1 a2 = (show_impl (javaCast object_ :: GDTitleMenu)) a1 a2

show_impl :: GDTitleMenu -> GDGameLayer.GDGameLayer -> Bool -> IO (())
show_impl this layer !visible = do
        readIORef (this).initialized >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (this).initialVisibility (visible)
            jset (this).initialized (True)
        Control.Monad.void (GDGameLayer.setVisible layer visible)
        jset (this).clickedField (jforceString (""))
        jset (this).focused (False)
        jset (this).selected (0)
        when (((jlength (jget (this).disabled)) > 0) && (jindex ((jget (this).disabled)) (0))) $ do
            Control.Monad.void (GDTitleMenu.move this 1)
        pure ()


reset :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
reset object_ a1 = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDTitleMenu))) () a1

reset_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
reset_super object_ a1 = (reset_impl (javaCast object_ :: GDTitleMenu)) a1

reset_impl :: GDTitleMenu -> GDGameLayer.GDGameLayer -> IO (())
reset_impl this layer = do
        jset (this).lastFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        forM_ [0 .. (jlength (jget (this).disabled)) - 1] $ \i -> javaIteration (pure ()) $ do
            jsetIndex ((jget (this).disabled)) (i) (False)
        Control.Monad.void (GDTitleMenu.show this layer (jget (this).initialVisibility))
        pure ()


input :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
input object_ a1 a2 = jmethod object_ "input" (\() -> (input_impl (javaCast object_ :: GDTitleMenu))) () a1 a2

input_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
input_super object_ a1 a2 = (input_impl (javaCast object_ :: GDTitleMenu)) a1 a2

input_impl :: GDTitleMenu -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
input_impl this state layer = do
    javaCatchReturn $ do
        when ((Prelude.not (jio (GDGameLayer.isVisible layer))) || ((jlength (jget (this).names)) == 0)) $ do
            javaReturn (False :: Bool)
        readIORef (this).lastFrame >>= \javaGuardValue_ -> when (javaGuardValue_ == (jio (GDInstructionState.frameIndex state))) $ do
            javaReturn ((Prelude.not (Prelude.null (jget (this).clickedField))) :: Bool)
        assignedValue <- (GDInstructionState.frameIndex state)
        jset (this).lastFrame (assignedValue)
        jset (this).clickedField (jforceString (""))
        hit <- (GDInstructionState.titleHit state layer (jget (this).bounds))
        if ((hit >= 0) && (Prelude.not (jindex ((jget (this).disabled)) (hit)))) then do
            jset (this).selected (hit)
            jset (this).focused (True)
            jset (this).clickedField ((jindex ((jget (this).names)) (hit)))
        else readIORef (this).keyboard >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N67972 <- jpure ((jget (this).horizontal))
            hoisted_N67952 <- (GDInstructionState.justPressed state (if hoisted_N67972 then "Right" else "Down"))
            next <- jpure ((hoisted_N67952 || (jio (GDInstructionState.justPressed state (if (jget (this).horizontal) then "d" else "s")))))
            hoisted_N68091 <- jpure ((jget (this).horizontal))
            hoisted_N68071 <- (GDInstructionState.justPressed state (if hoisted_N68091 then "Left" else "Up"))
            previous <- jpure ((hoisted_N68071 || (jio (GDInstructionState.justPressed state (if (jget (this).horizontal) then "a" else "w")))))
            when (next || previous) $ do
                Control.Monad.void (GDTitleMenu.move this (if next then 1 else (Prelude.negate 1)))
                jset (this).focused (True)
            when ((Prelude.not (jindex ((jget (this).disabled)) ((jget (this).selected)))) && (((jio (GDInstructionState.justPressed state "Return")) || (jio (GDInstructionState.justPressed state "Space"))))) $ do
                jset (this).clickedField ((jindex ((jget (this).names)) ((jget (this).selected))))
        jpure ((Prelude.not (Prelude.null (jget (this).clickedField))))


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDTitleMenu))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDTitleMenu)) a1 a2 a3

paint_impl :: GDTitleMenu -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
        forM_ [0 .. (jlength (jget (this).names)) - 1] $ \i -> javaIteration (pure ()) $ do
            index <- jpure ((jint (2 + (jint (4 * i)))))
            left <- jpure ((jint (x + (jindex ((jget (this).bounds)) (index)))))
            top <- jpure ((jint (y + (jindex ((jget (this).bounds)) ((jint (index + 1)))))))
            width <- jpure ((jindex ((jget (this).bounds)) ((jint (index + 2)))))
            height <- jpure ((jindex ((jget (this).bounds)) ((jint (index + 3)))))
            if (jindex ((jget (this).disabled)) (i)) then do
                Control.Monad.void (Graphics.setColor_j1 graphics 0x393939)
                forM_ [0, 0 + (3) .. height - 1] $ \row -> javaIteration (pure ()) $ do
                    Control.Monad.void (Graphics.fillRect graphics left (jint (top + row)) width 1)
            else readIORef (this).focused >>= \javaGuardValue_ -> when (javaGuardValue_ && (i == (jget (this).selected))) $ do
                Control.Monad.void (Graphics.setColor_j1 graphics 0xffffff)
                Control.Monad.void (Graphics.drawRect graphics (jint (left - 2)) (jint (top - 2)) (jint (width + 3)) (jint (height + 3)))
        pure ()


