{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDGamepadTester where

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
import qualified GDGamepadTesterControl -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Image -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage

default (Int, Int64, Double)

data GDGamepadTester = GDGamepadTester
    { header_ :: JavaHeader
    , state :: IORef (GDInstructionState.GDInstructionState)
    , controls :: IORef (ArrayList.ArrayList)
    , sceneWidth :: IORef (Int)
    , sceneHeight :: IORef (Int)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , player :: IORef (Int)
    }

instance JavaNull GDGamepadTester where
    javaNull = javaNullRecord "GDGamepadTester"

instance JavaEquals GDGamepadTester where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGamepadTester where
    (==) = jrecordEquals

instance JavaObjectClass GDGamepadTester where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGamepadTester"

instance (a ~ (GDInstructionState.GDInstructionState)) => JavaFieldOf.JFieldOf "state" GDGamepadTester a where
    jfieldOf object = object.state

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "controls" GDGamepadTester a where
    jfieldOf object = object.controls

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sceneWidth" GDGamepadTester a where
    jfieldOf object = object.sceneWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sceneHeight" GDGamepadTester a where
    jfieldOf object = object.sceneHeight

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDGamepadTester a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDGamepadTester a where
    jfieldOf object = object.height

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "player" GDGamepadTester a where
    jfieldOf object = object.player

nONE :: JavaArray (GDGamepadTester)
nONE = (jnewArray (0) javaNull)

cELL :: Int
cELL = 100

mARKER :: Int
mARKER = 16

tRAVEL :: Int
tRAVEL = 34

wHITE :: Int
wHITE = 0xffffff

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGamepadTester
newRecord_ = do
    header_ <- newJavaHeader
    state <- newIORef javaNull
    controls <- newIORef javaNull
    sceneWidth <- newIORef 0
    sceneHeight <- newIORef 0
    width <- newIORef 0
    height <- newIORef 0
    player <- newIORef 0
    let this = GDGamepadTester header_ state controls sceneWidth sceneHeight width height player
    jregisterLevel header_ this
    jregisterMethod header_ "connected" (\() -> connected_impl this)
    jregisterMethod header_ "direction" (\() -> direction_impl this)
    jregisterMethod header_ "offset" (\() -> offset_impl this)
    jregisterMethod header_ "draw" (\() -> draw_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDGamepadTester -> IO ()
initFields_ this = do
    jset this.controls =<< (ArrayList.new_)
    pure ()

new_7 :: GDInstructionState.GDInstructionState -> Int -> JavaArray (JavaArray (String)) -> Int -> Int -> Int -> Int -> IO GDGamepadTester
new_7 state player specs width height sceneWidth sceneHeight = do
    this <- newRecord_
    init_7 this state player specs width height sceneWidth sceneHeight
    pure this

init_7 :: GDGamepadTester -> GDInstructionState.GDInstructionState -> Int -> JavaArray (JavaArray (String)) -> Int -> Int -> Int -> Int -> IO ()
init_7 this state player specs width height sceneWidth sceneHeight = do
        initFields_ this
        jset (this).state (state)
        jset (this).player (player)
        jset (this).width (width)
        jset (this).height (height)
        jset (this).sceneWidth (sceneWidth)
        jset (this).sceneHeight (sceneHeight)
        jpure (specs) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \spec -> javaIteration (pure ()) $ do
            when (((jlength (jget spec)) == 5) && (Prelude.not (Prelude.null (jindex ((jget spec)) (2))))) $ do
                hoisted_N67472 <- (GDGamepadTesterControl.new_2 state (jget spec))
                Control.Monad.void (ArrayList.add ((jget (this).controls)) (hoisted_N67472))
        pure ()


connected :: (JavaObjectClass this_) => this_ -> IO (Bool)
connected object_ = jmethod object_ "connected" (\() -> (connected_impl (javaCast object_ :: GDGamepadTester))) ()

connected_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
connected_super object_ = (connected_impl (javaCast object_ :: GDGamepadTester))

connected_impl :: GDGamepadTester -> IO (Bool)
connected_impl this = do
        jpure ((Prelude.not (Prelude.null (jio (GDInstructionState.gamepadType ((jget (this).state)) (jget (this).player))))))


direction :: (JavaObjectClass this_) => this_ -> IO (String)
direction object_ = jmethod object_ "direction" (\() -> (direction_impl (javaCast object_ :: GDGamepadTester))) ()

direction_super :: (JavaObjectClass this_) => this_ -> IO (String)
direction_super object_ = (direction_impl (javaCast object_ :: GDGamepadTester))

direction_impl :: GDGamepadTester -> IO (String)
direction_impl this = do
    javaCatchReturn $ do
        (GDInstructionState.buttonHeld ((jget (this).state)) (jget (this).player) "Right") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ("Right")
        (GDInstructionState.buttonHeld ((jget (this).state)) (jget (this).player) "Left") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ("Left")
        (GDInstructionState.buttonHeld ((jget (this).state)) (jget (this).player) "Down") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ("Down")
        (GDInstructionState.buttonHeld ((jget (this).state)) (jget (this).player) "Up") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ("Up")
        jpure ("Default")


offset :: (JavaObjectClass this_) => this_ -> Bool -> Bool -> IO (Int)
offset object_ a1 a2 = jmethod object_ "offset" (\() -> (offset_impl (javaCast object_ :: GDGamepadTester))) () a1 a2

offset_super :: (JavaObjectClass this_) => this_ -> Bool -> Bool -> IO (Int)
offset_super object_ a1 a2 = (offset_impl (javaCast object_ :: GDGamepadTester)) a1 a2

offset_impl :: GDGamepadTester -> Bool -> Bool -> IO (Int)
offset_impl this !right !vertical = do
        hoisted_N68194 <- (GDInstructionState.axisValue ((jget (this).state)) (jget (this).player) (if right then "Right" else "Left") (if vertical then "Vertical" else "Horizontal"))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jroundf (((Prelude.fromIntegral GDGamepadTester.tRAVEL)) * hoisted_N68194))) :: Int32) :: Int))


draw :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDGamepadTesterControl.GDGamepadTesterControl -> Int -> Int -> Double -> Int -> String -> IO (())
draw object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "draw" (\() -> (draw_impl (javaCast object_ :: GDGamepadTester))) () a1 a2 a3 a4 a5 a6 a7

draw_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDGamepadTesterControl.GDGamepadTesterControl -> Int -> Int -> Double -> Int -> String -> IO (())
draw_super object_ a1 a2 a3 a4 a5 a6 a7 = (draw_impl (javaCast object_ :: GDGamepadTester)) a1 a2 a3 a4 a5 a6 a7

draw_impl :: GDGamepadTester -> Graphics.Graphics -> GDGamepadTesterControl.GDGamepadTesterControl -> Int -> Int -> Double -> Int -> String -> IO (())
draw_impl this graphics control !left !top !scale !alpha !direction = do
    javaCatchReturn $ do
        when (("Dpad" == (jget (control).name)) && (Prelude.not (direction == (jget (control).frame)))) $ do
            javaReturn (())
        down <- (GDInstructionState.buttonHeld ((jget (this).state)) (jget (this).player) (jget (control).button))
        x <- newIORef =<< jpure ((jget (control).x) :: Int)
        y <- newIORef =<< jpure ((jget (control).y) :: Int)
        w <- newIORef =<< jpure (GDGamepadTester.cELL :: Int)
        h <- newIORef =<< jpure (GDGamepadTester.cELL :: Int)
        if ("Cursor" == (jget (control).frame)) then do
            right <- jpure (("RightStick" == (jget (control).name)))
            jset w (GDGamepadTester.mARKER)
            jset h (GDGamepadTester.mARKER)
            hoisted_N69154 <- (GDGamepadTester.offset this right False)
            jset x ((jint ((jget x) + (jint ((jidiv ((jint (GDGamepadTester.cELL - (jget w)))) 2) + hoisted_N69154)))))
            hoisted_N69258 <- (GDGamepadTester.offset this right True)
            jset y ((jint ((jget y) + (jint ((jidiv ((jint (GDGamepadTester.cELL - (jget h)))) 2) + hoisted_N69258)))))
        else when ("Bar" == (jget (control).frame)) $ do
            when (Prelude.not down) $ do
                javaReturn (())
            jset x ((jint ((jget x) + 14)))
            jset y ((jint ((jget y) + 90)))
            jset w (72)
            jset h (6)
        screenX <- jpure ((jint (left + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral (jget x))) * scale)))))))
        screenY <- jpure ((jint (top + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral (jget y))) * scale)))))))
        screenW <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral (jget w))) * scale)))))
        screenH <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral (jget h))) * scale)))))
        when (down && (Prelude.not ("Bar" == (jget (control).frame)))) $ do
            Control.Monad.void (Graphics.setColor_j1 graphics (0xfff7bd53 - 0x100000000))
            Control.Monad.void (Graphics.fillRect graphics screenX screenY screenW screenH)
        if (((alpha == 255) && (screenW == (jio (Image.getWidth ((jio (GDWorldImage.getSource ((jget (control).image))))))))) && (screenH == (jio (Image.getHeight ((jio (GDWorldImage.getSource ((jget (control).image))))))))) then do
            hoisted_N70152 <- (GDWorldImage.getSource ((jget (control).image)))
            Control.Monad.void (Graphics.drawImage graphics (hoisted_N70152) screenX screenY (Graphics.lEFT Data.Bits..|. Graphics.tOP))
        else do
            Control.Monad.void (GDWorldImage.draw_j7 ((jget (control).image)) graphics screenX screenY 0 screenW screenH ((jishl alpha 24) Data.Bits..|. GDGamepadTester.wHITE))
    pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
paint object_ a1 a2 a3 a4 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDGamepadTester))) () a1 a2 a3 a4

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 a4 = (paint_impl (javaCast object_ :: GDGamepadTester)) a1 a2 a3 a4

paint_impl :: GDGamepadTester -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
paint_impl this graphics layer !x !y = do
    javaCatchReturn $ do
        alpha <- jpure ((jd2i (jget ((jget (layer).gdObject)).opacity)))
        when (alpha <= 0) $ do
            javaReturn (())
        availableWidth <- (Graphics.getClipWidth graphics)
        availableHeight <- (Graphics.getClipHeight graphics)
        hoisted_N70670 <- jpure ((jget (this).sceneWidth))
        scale <- jpure ((if ((((hoisted_N70670 > 0) && ((jget (this).sceneHeight) > 0)) && (availableWidth > 0)) && (availableHeight > 0)) then (jmin (1.0) (jmin ((Prelude.fromIntegral availableWidth) / ((Prelude.fromIntegral (jget (this).sceneWidth)))) ((Prelude.fromIntegral availableHeight) / ((Prelude.fromIntegral (jget (this).sceneHeight)))))) else (1 :: Double)))
        left <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral x)) * scale)))))
        top <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral y)) * scale)))))
        oldColor <- (Graphics.getColor graphics)
        oldFont <- (Graphics.getFont graphics)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Graphics.setFont graphics oldFont)
            Control.Monad.void (Graphics.setColor_j1 graphics oldColor)
            ) $ do
            online <- (GDGamepadTester.connected this)
            Control.Monad.void (Graphics.setColor_j1 graphics (if online then (0xff404040 - 0x100000000) else (0xff292929 - 0x100000000)))
            hoisted_N71455 <- jpure ((jget (this).width))
            Control.Monad.void (Graphics.fillRect graphics left top (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral hoisted_N71455)) * scale)))) (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral (jget (this).height))) * scale)))))
            direction <- (GDGamepadTester.direction this)
            jpure ((jget (this).controls)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGamepadTesterControl.GDGamepadTesterControl) >>= \control -> javaIteration (pure ()) $ do
                Control.Monad.void (GDGamepadTester.draw this graphics (jget control) left top (scale) alpha direction)
            center <- jpure ((jint (left + (jint (Prelude.fromIntegral (jroundd (((65 :: Double)) * scale)))))))
            Control.Monad.void (Graphics.setColor_j1 graphics (if online then (0xffe4e4e4 - 0x100000000) else (0xff989898 - 0x100000000)))
            hoisted_N71927 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) (jmax (12) (jd2i ((((46 :: Double)) * scale)))))
            Control.Monad.void (Graphics.setFont graphics (hoisted_N71927))
            Control.Monad.void (Graphics.drawString graphics (jconcatStrings [("P"), (javaToString (jget (this).player))]) center (jint (top + (jd2i ((((53 :: Double)) * scale))))) (Graphics.hCENTER Data.Bits..|. Graphics.tOP))
            hoisted_N72231 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_PLAIN) (jmax (9) (jd2i ((((16 :: Double)) * scale)))))
            Control.Monad.void (Graphics.setFont graphics (hoisted_N72231))
            Control.Monad.void (Graphics.drawString graphics (if online then "Connected" else "Disconnected") center (jint (top + (jd2i ((((123 :: Double)) * scale))))) (Graphics.hCENTER Data.Bits..|. Graphics.tOP))
    pure ()

-- Java nested class GDGamepadTesterControl: move it to its own module GDGamepadTesterControl

