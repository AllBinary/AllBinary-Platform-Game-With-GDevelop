{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDWeaponHud where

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
import qualified Slot -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDSettingsDialog -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDWeaponHud = GDWeaponHud
    { header_ :: JavaHeader
    , slots :: IORef (ArrayList.ArrayList)
    , hotkeys :: IORef (Bool)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , bounds :: IORef (JavaArray (Int))
    , selectedField :: IORef (Int)
    , changedFrame :: IORef (Int64)
    , lastInput :: IORef (Int64)
    , flashUntil :: IORef (Int64)
    , flashColor :: IORef (Int)
    , remaining :: IORef (Double)
    , duration :: IORef (Double)
    }

instance JavaNull GDWeaponHud where
    javaNull = javaNullRecord "GDWeaponHud"

instance JavaEquals GDWeaponHud where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDWeaponHud where
    (==) = jrecordEquals

instance JavaObjectClass GDWeaponHud where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDWeaponHud"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "slots" GDWeaponHud a where
    jfieldOf object = object.slots

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hotkeys" GDWeaponHud a where
    jfieldOf object = object.hotkeys

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDWeaponHud a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDWeaponHud a where
    jfieldOf object = object.height

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDWeaponHud a where
    jfieldOf object = object.bounds

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "selectedField" GDWeaponHud a where
    jfieldOf object = object.selectedField

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "changedFrame" GDWeaponHud a where
    jfieldOf object = object.changedFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "lastInput" GDWeaponHud a where
    jfieldOf object = object.lastInput

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "flashUntil" GDWeaponHud a where
    jfieldOf object = object.flashUntil

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "flashColor" GDWeaponHud a where
    jfieldOf object = object.flashColor

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "remaining" GDWeaponHud a where
    jfieldOf object = object.remaining

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "duration" GDWeaponHud a where
    jfieldOf object = object.duration

eMPTY :: GDWeaponHud
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_3 0 0 False))

pANEL :: Int
pANEL = 0x142231

tEXT :: Int
tEXT = 0xf3f6ff

aCTIVE :: Int
aCTIVE = 0x52dcff

lOW :: Int
lOW = 0xff9455

dISABLED :: Int
dISABLED = 0x405063

fLASH_MILLIS :: Int
fLASH_MILLIS = 120

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDWeaponHud
newRecord_ = do
    header_ <- newJavaHeader
    slots <- newIORef javaNull
    hotkeys <- newIORef False
    width <- newIORef 0
    height <- newIORef 0
    bounds <- newIORef javaNull
    selectedField <- newIORef 0
    changedFrame <- newIORef 0
    lastInput <- newIORef 0
    flashUntil <- newIORef 0
    flashColor <- newIORef 0
    remaining <- newIORef 0.0
    duration <- newIORef 0.0
    let this = GDWeaponHud header_ slots hotkeys width height bounds selectedField changedFrame lastInput flashUntil flashColor remaining duration
    jregisterLevel header_ this
    jregisterMethod header_ "setSlot" (\() -> setSlot_impl this)
    jregisterMethod header_ "select" (\() -> select_impl this)
    jregisterMethod header_ "selected" (\() -> selected_impl this)
    jregisterMethod header_ "changed" (\() -> changed_impl this)
    jregisterMethod header_ "ammo_3" (\() -> ammo_j3_impl this)
    jregisterMethod header_ "reload" (\() -> reload_impl this)
    jregisterMethod header_ "flash" (\() -> flash_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDWeaponHud -> IO ()
initFields_ this = do
    jset this.slots =<< (ArrayList.new_)
    jset this.bounds ((jnewArray (2) 0 :: JavaArray (Int)))
    jset this.changedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.lastInput ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_3 :: Int -> Int -> Bool -> IO GDWeaponHud
new_3 width height hotkeys = do
    this <- newRecord_
    init_3 this width height hotkeys
    pure this

init_3 :: GDWeaponHud -> Int -> Int -> Bool -> IO ()
init_3 this width height hotkeys = do
        initFields_ this
        jset (this).width (width)
        jset (this).height (height)
        jset (this).hotkeys (hotkeys)
        pure ()


setSlot :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> Int -> Int -> Bool -> IO (())
setSlot object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "setSlot" (\() -> (setSlot_impl (javaCast object_ :: GDWeaponHud))) () a1 a2 a3 a4 a5 a6

setSlot_super :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> Int -> Int -> Bool -> IO (())
setSlot_super object_ a1 a2 a3 a4 a5 a6 = (setSlot_impl (javaCast object_ :: GDWeaponHud)) a1 a2 a3 a4 a5 a6

setSlot_impl :: GDWeaponHud -> Int -> String -> Int -> Int -> Int -> Bool -> IO (())
setSlot_impl this !index !name !magazine !capacity !reserve !locked = do
    javaCatchReturn $ do
        when ((index < 1) || (index > 64)) $ do
            javaReturn (())
        fix $ \loop -> pure () >>= \() -> (ArrayList.size ((jget (this).slots))) >>= \javaGuardValue_ -> when (javaGuardValue_ < index) $ javaIteration (loop) $ do
            hoisted_N66741 <- (Slot.new_)
            Control.Monad.void (ArrayList.add ((jget (this).slots)) (hoisted_N66741))
        slot <- (fmap (\value_ -> javaCast value_ :: Slot.Slot) (ArrayList.get ((jget (this).slots)) (jint (index - 1))))
        jset (slot).name (jforceString (name))
        jset (slot).locked (locked)
        Control.Monad.void (GDWeaponHud.ammo_j4 slot magazine capacity reserve)
        when (((jget (this).selectedField) == 0) && (Prelude.not locked)) $ do
            jset (this).selectedField (index)
        hoisted_N67104 <- (ArrayList.size ((jget (this).slots)))
        jset (this).bounds ((jnewArray ((jint (2 + (jint (hoisted_N67104 * 4))))) 0 :: JavaArray (Int)))
        hoisted_N67156 <- jpure ((jget (this).width))
        hoisted_N67167 <- (ArrayList.size ((jget (this).slots)))
        step <- jpure ((jidiv hoisted_N67156 hoisted_N67167))
        forM_ [0 .. (jio (ArrayList.size ((jget (this).slots)))) - 1] $ \i -> javaIteration (pure ()) $ do
            at <- jpure ((jint (2 + (jint (4 * i)))))
            jsetIndex ((jget (this).bounds)) (at) ((jint (step * i)))
            jsetIndex ((jget (this).bounds)) ((jint (at + 1))) ((jidiv (jint ((jget (this).height) * 2)) 3))
            jsetIndex ((jget (this).bounds)) ((jint (at + 2))) ((jint (step - 2)))
            jsetIndex ((jget (this).bounds)) ((jint (at + 3))) ((jidiv (jget (this).height) 3))
    pure ()


ammo_j4 :: Slot.Slot -> Int -> Int -> Int -> IO (())
ammo_j4 slot !magazine !capacity !reserve = do
        jset (slot).capacity ((jmax (1) (capacity)))
        jset (slot).magazine ((jmin (jget (slot).capacity) (magazine)))
        jset (slot).reserve (reserve)
        pure ()


select :: (JavaObjectClass this_) => this_ -> Int -> Int64 -> IO (())
select object_ a1 a2 = jmethod object_ "select" (\() -> (select_impl (javaCast object_ :: GDWeaponHud))) () a1 a2

select_super :: (JavaObjectClass this_) => this_ -> Int -> Int64 -> IO (())
select_super object_ a1 a2 = (select_impl (javaCast object_ :: GDWeaponHud)) a1 a2

select_impl :: GDWeaponHud -> Int -> Int64 -> IO (())
select_impl this !index !frame = do
    javaCatchReturn $ do
        when ((((index < 1) || (index > (jio (ArrayList.size ((jget (this).slots)))))) || ((jget (this).selectedField) == index)) || (jget ((jio (ArrayList.get ((jget (this).slots)) (jint (index - 1))))).locked)) $ do
            javaReturn (())
        jset (this).selectedField (index)
        jset (this).changedFrame (frame)
    pure ()


selected :: (JavaObjectClass this_) => this_ -> IO (Int)
selected object_ = jmethod object_ "selected" (\() -> (selected_impl (javaCast object_ :: GDWeaponHud))) ()

selected_super :: (JavaObjectClass this_) => this_ -> IO (Int)
selected_super object_ = (selected_impl (javaCast object_ :: GDWeaponHud))

selected_impl :: GDWeaponHud -> IO (Int)
selected_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).selectedField)) :: Int32) :: Int))


changed :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
changed object_ a1 a2 = jmethod object_ "changed" (\() -> (changed_impl (javaCast object_ :: GDWeaponHud))) () a1 a2

changed_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
changed_super object_ a1 a2 = (changed_impl (javaCast object_ :: GDWeaponHud)) a1 a2

changed_impl :: GDWeaponHud -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
changed_impl this state layer = do
        frame <- (GDInstructionState.frameIndex state)
        when (((jget (this).lastInput) /= frame) && (jio (GDInstructionState.layerVisible state (jget ((jget (layer).gdObject)).gdLayerName)))) $ do
            jset (this).lastInput (frame)
            hit <- (GDInstructionState.titleHit state layer (jget (this).bounds))
            if (hit >= 0) then do
                Control.Monad.void (GDWeaponHud.select this (jint (hit + 1)) (frame))
            else readIORef (this).hotkeys >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                (GDInstructionState.justPressed state "q") >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not (jio (ArrayList.isEmpty ((jget (this).slots)))))) $ do
                    hoisted_N68644 <- jpure ((jget (this).selectedField))
                    hoisted_N68655 <- (ArrayList.size ((jget (this).slots)))
                    Control.Monad.void (GDWeaponHud.select this (jint ((jirem hoisted_N68644 hoisted_N68655) + 1)) (frame))
                forM_ [1 .. (jio (ArrayList.size ((jget (this).slots))))] $ \i -> javaIteration (pure ()) $ do
                    (GDInstructionState.justPressed state (jconcatStrings [("Num"), (javaToString i)])) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        Control.Monad.void (GDWeaponHud.select this i (frame))
        jpure (((jget (this).changedFrame) == frame))


ammo_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
ammo_j3 object_ a1 a2 a3 = jmethod object_ "ammo_3" (\() -> (ammo_j3_impl (javaCast object_ :: GDWeaponHud))) () a1 a2 a3

ammo_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
ammo_j3_super object_ a1 a2 a3 = (ammo_j3_impl (javaCast object_ :: GDWeaponHud)) a1 a2 a3

ammo_j3_impl :: GDWeaponHud -> Int -> Int -> Int -> IO (())
ammo_j3_impl this !magazine !capacity !reserve = do
        readIORef (this).selectedField >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            hoisted_N69078 <- (ArrayList.get ((jget (this).slots)) (jint ((jget (this).selectedField) - 1)))
            Control.Monad.void (GDWeaponHud.ammo_j4 (hoisted_N69078) magazine capacity reserve)
        pure ()

-- The Java overloads of ammo by their parameter count
class JArity_GDWeaponHud_ammo f_ where
    ammo :: f_


reload :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
reload object_ a1 a2 = jmethod object_ "reload" (\() -> (reload_impl (javaCast object_ :: GDWeaponHud))) () a1 a2

reload_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
reload_super object_ a1 a2 = (reload_impl (javaCast object_ :: GDWeaponHud)) a1 a2

reload_impl :: GDWeaponHud -> Double -> Double -> IO (())
reload_impl this !remaining !duration = do
        jset (this).remaining ((jmax (0) (remaining)))
        jset (this).duration ((jmax (0) (duration)))
        pure ()


flash :: (JavaObjectClass this_) => this_ -> Int64 -> Bool -> IO (())
flash object_ a1 a2 = jmethod object_ "flash" (\() -> (flash_impl (javaCast object_ :: GDWeaponHud))) () a1 a2

flash_super :: (JavaObjectClass this_) => this_ -> Int64 -> Bool -> IO (())
flash_super object_ a1 a2 = (flash_impl (javaCast object_ :: GDWeaponHud)) a1 a2

flash_impl :: GDWeaponHud -> Int64 -> Bool -> IO (())
flash_impl this !now !empty = do
        jset (this).flashUntil ((now + (Prelude.fromIntegral GDWeaponHud.fLASH_MILLIS)))
        jset (this).flashColor ((if empty then GDWeaponHud.lOW else GDWeaponHud.tEXT))
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int64 -> IO (())
paint object_ a1 a2 a3 a4 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDWeaponHud))) () a1 a2 a3 a4

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int64 -> IO (())
paint_super object_ a1 a2 a3 a4 = (paint_impl (javaCast object_ :: GDWeaponHud)) a1 a2 a3 a4

paint_impl :: GDWeaponHud -> Graphics.Graphics -> Int -> Int -> Int64 -> IO (())
paint_impl this graphics !x !y !now = do
    javaCatchReturn $ do
        readIORef (this).selectedField >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn (())
        slot <- (fmap (\value_ -> javaCast value_ :: Slot.Slot) (ArrayList.get ((jget (this).slots)) (jint ((jget (this).selectedField) - 1))))
        color <- (Graphics.getColor graphics)
        accent <- jpure ((if (now < (jget (this).flashUntil)) then (jget (this).flashColor) else (if (((jget (slot).magazine) >= 0) && ((jint ((jget (slot).magazine) * 4)) <= (jget (slot).capacity))) then GDWeaponHud.lOW else GDWeaponHud.aCTIVE)))
        Control.Monad.void (GDSettingsDialog.box graphics x y (jget (this).width) (jget (this).height) (GDWeaponHud.pANEL))
        label <- jpure ((if ((jget (slot).magazine) < 0) then "Unlimited" else (jconcatStrings [(javaToString (jget (slot).magazine)), (" / "), (((if ((jget (slot).reserve) < 0) then "Unlimited" else (jget (slot).reserve))))])))
        Control.Monad.void (GDSettingsDialog.text graphics (jget (slot).name) (jint (x + 8)) (jint (y + (jidiv (jget (this).height) 6))) (GDWeaponHud.tEXT))
        Control.Monad.void (GDSettingsDialog.text graphics label (jint (x + 8)) (jint (y + (jidiv (jint ((jget (this).height) * 2)) 5))) accent)
        hoisted_N70388 <- jpure ((jget (this).remaining))
        fill <- jpure ((if ((hoisted_N70388 > 0.0) && ((jget (this).duration) > 0.0)) then (jmax (0) (1.0 - ((jget (this).remaining) / (jget (this).duration)))) else (if ((jget (slot).magazine) < 0) then 1 else ((Prelude.fromIntegral (jget (slot).magazine)) / (Prelude.fromIntegral (jget (slot).capacity))))))
        Control.Monad.void (Graphics.setColor graphics ((0xff000000 - 0x100000000) Data.Bits..|. accent))
        Control.Monad.void (Graphics.fillRect graphics (jint (x + 8)) (jint (y + (jidiv (jint ((jget (this).height) * 11)) 20))) (jd2i (((Prelude.fromIntegral ((jint ((jget (this).width) - 16)))) * fill))) 4)
        forM_ [0 .. (jio (ArrayList.size ((jget (this).slots)))) - 1] $ \i -> javaIteration (pure ()) $ do
            at <- jpure ((jint (2 + (jint (4 * i)))))
            left <- jpure ((jint (x + (jindex ((jget (this).bounds)) (at)))))
            top <- jpure ((jint (y + (jindex ((jget (this).bounds)) ((jint (at + 1)))))))
            w <- jpure ((jindex ((jget (this).bounds)) ((jint (at + 2)))))
            h <- jpure ((jindex ((jget (this).bounds)) ((jint (at + 3)))))
            Control.Monad.void (GDSettingsDialog.box graphics left top w h (if ((jget (this).selectedField) == (jint (i + 1))) then accent else GDWeaponHud.dISABLED))
            hoisted_N71241 <- (ArrayList.get ((jget (this).slots)) i)
            hoisted_N71234 <- jpure ((jget (hoisted_N71241).locked))
            Control.Monad.void (GDSettingsDialog.text graphics (if hoisted_N71234 then "-" else (javaToString (jint (i + 1)))) (jint ((jint (left + (jidiv w 2))) - 4)) (jint (top + (jidiv h 2))) (if ((jget (this).selectedField) == (jint (i + 1))) then GDWeaponHud.pANEL else GDWeaponHud.tEXT))
        Control.Monad.void (Graphics.setColor graphics color)
    pure ()

-- Java nested class Slot: move it to its own module Slot

