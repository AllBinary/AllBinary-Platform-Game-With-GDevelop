{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDViewControl where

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
import qualified GDRichText -- same package or java.lang
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics

default (Int, Int64, Double)

data GDViewControl = GDViewControl
    { header_ :: JavaHeader
    , width :: IORef (Int)
    , size :: IORef (Int)
    , color :: IORef (Int)
    , trackHeight :: IORef (Int)
    , low :: IORef (Double)
    , high :: IORef (Double)
    , spacing :: IORef (Double)
    , valueField :: IORef (Double)
    , checkboxField :: IORef (Bool)
    , checkedField :: IORef (Bool)
    , readOnly :: IORef (Bool)
    , topAligned :: IORef (Bool)
    , border :: IORef (Bool)
    , left :: IORef (Int)
    , top :: IORef (Int)
    , right :: IORef (Int)
    , bottom :: IORef (Int)
    , outline :: IORef (Int)
    , thickness :: IORef (Int)
    , drawBorder :: IORef (Bool)
    , pixels :: IORef (JavaArray (Int))
    , lineColor :: IORef (Int)
    , filledWidth :: IORef (Int)
    }

instance JavaNull GDViewControl where
    javaNull = javaNullRecord "GDViewControl"

instance JavaEquals GDViewControl where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDViewControl where
    (==) = jrecordEquals

instance JavaObjectClass GDViewControl where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDViewControl"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDViewControl a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "size" GDViewControl a where
    jfieldOf object = object.size

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "color" GDViewControl a where
    jfieldOf object = object.color

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "trackHeight" GDViewControl a where
    jfieldOf object = object.trackHeight

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "low" GDViewControl a where
    jfieldOf object = object.low

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "high" GDViewControl a where
    jfieldOf object = object.high

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "spacing" GDViewControl a where
    jfieldOf object = object.spacing

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "valueField" GDViewControl a where
    jfieldOf object = object.valueField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "checkboxField" GDViewControl a where
    jfieldOf object = object.checkboxField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "checkedField" GDViewControl a where
    jfieldOf object = object.checkedField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "readOnly" GDViewControl a where
    jfieldOf object = object.readOnly

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "topAligned" GDViewControl a where
    jfieldOf object = object.topAligned

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "border" GDViewControl a where
    jfieldOf object = object.border

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "left" GDViewControl a where
    jfieldOf object = object.left

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "top" GDViewControl a where
    jfieldOf object = object.top

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "right" GDViewControl a where
    jfieldOf object = object.right

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "bottom" GDViewControl a where
    jfieldOf object = object.bottom

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outline" GDViewControl a where
    jfieldOf object = object.outline

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "thickness" GDViewControl a where
    jfieldOf object = object.thickness

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "drawBorder" GDViewControl a where
    jfieldOf object = object.drawBorder

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDViewControl a where
    jfieldOf object = object.pixels

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lineColor" GDViewControl a where
    jfieldOf object = object.lineColor

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "filledWidth" GDViewControl a where
    jfieldOf object = object.filledWidth

eMPTY :: GDViewControl
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDViewControl
newRecord_ = do
    header_ <- newJavaHeader
    width <- newIORef 0
    size <- newIORef 0
    color <- newIORef 0
    trackHeight <- newIORef 0
    low <- newIORef 0.0
    high <- newIORef 0.0
    spacing <- newIORef 0.0
    valueField <- newIORef 0.0
    checkboxField <- newIORef False
    checkedField <- newIORef False
    readOnly <- newIORef False
    topAligned <- newIORef False
    border <- newIORef False
    left <- newIORef 0
    top <- newIORef 0
    right <- newIORef 0
    bottom <- newIORef 0
    outline <- newIORef 0
    thickness <- newIORef 0
    drawBorder <- newIORef False
    pixels <- newIORef javaNull
    lineColor <- newIORef 0
    filledWidth <- newIORef 0
    let this = GDViewControl header_ width size color trackHeight low high spacing valueField checkboxField checkedField readOnly topAligned border left top right bottom outline thickness drawBorder pixels lineColor filledWidth
    jregisterLevel header_ this
    jregisterMethod header_ "meter" (\() -> meter_impl this)
    jregisterMethod header_ "maximum" (\() -> maximum_impl this)
    jregisterMethod header_ "isMeter" (\() -> isMeter_impl this)
    jregisterMethod header_ "parseColor" (\() -> parseColor_impl this)
    jregisterMethod header_ "slider" (\() -> slider_impl this)
    jregisterMethod header_ "checkbox" (\() -> checkbox_impl this)
    jregisterMethod header_ "setChecked" (\() -> setChecked_impl this)
    jregisterMethod header_ "setReadOnly" (\() -> setReadOnly_impl this)
    jregisterMethod header_ "checked" (\() -> checked_impl this)
    jregisterMethod header_ "setValue" (\() -> setValue_impl this)
    jregisterMethod header_ "setMaximum" (\() -> setMaximum_impl this)
    jregisterMethod header_ "value" (\() -> value_impl this)
    jregisterMethod header_ "contains" (\() -> contains_impl this)
    jregisterMethod header_ "input" (\() -> input_impl this)
    jregisterMethod header_ "rectangle" (\() -> rectangle_impl this)
    jregisterMethod header_ "beginFrame" (\() -> beginFrame_impl this)
    jregisterMethod header_ "paintMeter" (\() -> paintMeter_impl this)
    jregisterMethod header_ "edge" (\() -> edge_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDViewControl -> IO ()
initFields_ this = do
    jset this.thickness (1)
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.filledWidth ((Prelude.negate 1))
    pure ()

new_ :: IO GDViewControl
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDViewControl -> IO ()
init_ this = do
    initFields_ this


meter :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> Double -> IO (())
meter object_ a1 a2 a3 a4 = jmethod object_ "meter" (\() -> (meter_impl (javaCast object_ :: GDViewControl))) () a1 a2 a3 a4

meter_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> Double -> IO (())
meter_super object_ a1 a2 a3 a4 = (meter_impl (javaCast object_ :: GDViewControl)) a1 a2 a3 a4

meter_impl :: GDViewControl -> Int -> Int -> Double -> Double -> IO (())
meter_impl this !width !height !maximum !value = do
        when (((((width < 1) || (height < 1)) || (width > 4096)) || (height > 4096)) || ((jint (width * height)) > 4194304)) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Invalid continuous bar dimensions"))
        Control.Monad.void (GDViewControl.slider this width height 1 0x1877d3 (0 :: Double) (maximum) (0 :: Double) (value))
        jset (this).readOnly (True)
        jset (this).topAligned (True)
        pure ()


maximum :: (JavaObjectClass this_) => this_ -> IO (Double)
maximum object_ = jmethod object_ "maximum" (\() -> (maximum_impl (javaCast object_ :: GDViewControl))) ()

maximum_super :: (JavaObjectClass this_) => this_ -> IO (Double)
maximum_super object_ = (maximum_impl (javaCast object_ :: GDViewControl))

maximum_impl :: GDViewControl -> IO (Double)
maximum_impl this = do
        jpure ((jget (this).high))


isMeter :: (JavaObjectClass this_) => this_ -> IO (Bool)
isMeter object_ = jmethod object_ "isMeter" (\() -> (isMeter_impl (javaCast object_ :: GDViewControl))) ()

isMeter_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isMeter_super object_ = (isMeter_impl (javaCast object_ :: GDViewControl))

isMeter_impl :: GDViewControl -> IO (Bool)
isMeter_impl this = do
        jpure ((jget (this).topAligned))


parseColor :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
parseColor object_ a1 = jmethod object_ "parseColor" (\() -> (parseColor_impl (javaCast object_ :: GDViewControl))) () a1

parseColor_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
parseColor_super object_ a1 = (parseColor_impl (javaCast object_ :: GDViewControl)) a1

parseColor_impl :: GDViewControl -> String -> IO (Int)
parseColor_impl this !tint = do
        (GDRichText.rgb (jstringReplace tint " " ""))


slider :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Double -> Double -> Double -> Double -> IO (())
slider object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "slider" (\() -> (slider_impl (javaCast object_ :: GDViewControl))) () a1 a2 a3 a4 a5 a6 a7 a8

slider_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Double -> Double -> Double -> Double -> IO (())
slider_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (slider_impl (javaCast object_ :: GDViewControl)) a1 a2 a3 a4 a5 a6 a7 a8

slider_impl :: GDViewControl -> Int -> Int -> Int -> Int -> Double -> Double -> Double -> Double -> IO (())
slider_impl this !length !height !thumb !tint !minimum !maximum !interval !initial = do
        jset (this).width ((jmax (1) (length)))
        jset (this).trackHeight ((jmax (1) (height)))
        jset (this).size ((jmax (1) (thumb)))
        jset (this).color (tint)
        jset (this).low (minimum)
        jset (this).high (maximum)
        jset (this).spacing (interval)
        Control.Monad.void (GDViewControl.setValue this (initial))
        pure ()


checkbox :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (())
checkbox object_ a1 a2 a3 = jmethod object_ "checkbox" (\() -> (checkbox_impl (javaCast object_ :: GDViewControl))) () a1 a2 a3

checkbox_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (())
checkbox_super object_ a1 a2 a3 = (checkbox_impl (javaCast object_ :: GDViewControl)) a1 a2 a3

checkbox_impl :: GDViewControl -> Int -> Int -> Bool -> IO (())
checkbox_impl this !side !tint !initial = do
        jset (this).checkboxField (True)
        jset (this).color (tint)
        jset (this).size (side)
        jset (this).checkedField (initial)
        pure ()


setChecked :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setChecked object_ a1 = jmethod object_ "setChecked" (\() -> (setChecked_impl (javaCast object_ :: GDViewControl))) () a1

setChecked_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setChecked_super object_ a1 = (setChecked_impl (javaCast object_ :: GDViewControl)) a1

setChecked_impl :: GDViewControl -> Bool -> IO (())
setChecked_impl this !value = do
        jset (this).checkedField (value)
        pure ()


setReadOnly :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setReadOnly object_ a1 = jmethod object_ "setReadOnly" (\() -> (setReadOnly_impl (javaCast object_ :: GDViewControl))) () a1

setReadOnly_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setReadOnly_super object_ a1 = (setReadOnly_impl (javaCast object_ :: GDViewControl)) a1

setReadOnly_impl :: GDViewControl -> Bool -> IO (())
setReadOnly_impl this !readOnly = do
        jset (this).readOnly (readOnly)
        pure ()


checked :: (JavaObjectClass this_) => this_ -> IO (Bool)
checked object_ = jmethod object_ "checked" (\() -> (checked_impl (javaCast object_ :: GDViewControl))) ()

checked_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
checked_super object_ = (checked_impl (javaCast object_ :: GDViewControl))

checked_impl :: GDViewControl -> IO (Bool)
checked_impl this = do
        jpure ((jget (this).checkedField))


setValue :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setValue object_ a1 = jmethod object_ "setValue" (\() -> (setValue_impl (javaCast object_ :: GDViewControl))) () a1

setValue_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setValue_super object_ a1 = (setValue_impl (javaCast object_ :: GDViewControl)) a1

setValue_impl :: GDViewControl -> Double -> IO (())
setValue_impl this !next = do
        hoisted_N67697 <- jpure ((jget (this).high))
        jset (this).valueField ((jmin (hoisted_N67697) (jmax (jget (this).low) (next))))
        pure ()


setMaximum :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setMaximum object_ a1 = jmethod object_ "setMaximum" (\() -> (setMaximum_impl (javaCast object_ :: GDViewControl))) () a1

setMaximum_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setMaximum_super object_ a1 = (setMaximum_impl (javaCast object_ :: GDViewControl)) a1

setMaximum_impl :: GDViewControl -> Double -> IO (())
setMaximum_impl this !maximum = do
        jset (this).high ((jmax (jget (this).low) (maximum)))
        Control.Monad.void (GDViewControl.setValue this (jget (this).valueField))
        pure ()


value :: (JavaObjectClass this_) => this_ -> IO (Double)
value object_ = jmethod object_ "value" (\() -> (value_impl (javaCast object_ :: GDViewControl))) ()

value_super :: (JavaObjectClass this_) => this_ -> IO (Double)
value_super object_ = (value_impl (javaCast object_ :: GDViewControl))

value_impl :: GDViewControl -> IO (Double)
value_impl this = do
        jpure ((jget (this).valueField))


contains :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Bool)
contains object_ a1 a2 = jmethod object_ "contains" (\() -> (contains_impl (javaCast object_ :: GDViewControl))) () a1 a2

contains_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Bool)
contains_super object_ a1 a2 = (contains_impl (javaCast object_ :: GDViewControl)) a1 a2

contains_impl :: GDViewControl -> Int -> Int -> IO (Bool)
contains_impl this !x !y = do
    javaCatchReturn $ do
        readIORef (this).readOnly >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        readIORef (this).checkboxField >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (((((x >= 0) && (y >= 0)) && (x < (jget (this).size))) && (y < (jget (this).size))) :: Bool)
        jpure (((((Prelude.not (jget (this).border)) && (x >= (jidiv (jint (Prelude.negate (jget (this).size))) 2))) && (x <= (jint ((jget (this).width) + (jidiv (jget (this).size) 2))))) && ((Prelude.abs y) <= (jget (this).size))))


input :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
input object_ a1 a2 = jmethod object_ "input" (\() -> (input_impl (javaCast object_ :: GDViewControl))) () a1 a2

input_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
input_super object_ a1 a2 = (input_impl (javaCast object_ :: GDViewControl)) a1 a2

input_impl :: GDViewControl -> Int -> Bool -> IO (())
input_impl this !x !press = do
    javaCatchReturn $ do
        readIORef (this).readOnly >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        readIORef (this).checkboxField >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            when press $ do
                jset (this).checkedField ((Prelude.not (jget (this).checkedField)))
            javaReturn (())
        offset <- jpure ((((Prelude.fromIntegral x) * (((jget (this).high) - (jget (this).low)))) / (Prelude.fromIntegral (jget (this).width))))
        readIORef (this).spacing >>= \javaGuardValue_ -> if (javaGuardValue_ > 0.0) then do
            ticks <- jpure ((jroundd (offset / (jget (this).spacing))))
            inverse <- jpure ((1.0 / (jget (this).spacing)))
            hoisted_N68787 <- jpure ((jget (this).low))
            hoisted_N68816 <- (Math.rint inverse)
            Control.Monad.void (GDViewControl.setValue this (hoisted_N68787 + ((if (inverse == hoisted_N68816) then ((Prelude.fromIntegral ticks) / inverse) else ((Prelude.fromIntegral ticks) * (jget (this).spacing))))))
        else do
            Control.Monad.void (GDViewControl.setValue this ((jget (this).low) + offset))
    pure ()


rectangle :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
rectangle object_ a1 a2 a3 a4 a5 = jmethod object_ "rectangle" (\() -> (rectangle_impl (javaCast object_ :: GDViewControl))) () a1 a2 a3 a4 a5

rectangle_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
rectangle_super object_ a1 a2 a3 a4 a5 = (rectangle_impl (javaCast object_ :: GDViewControl)) a1 a2 a3 a4 a5

rectangle_impl :: GDViewControl -> Int -> Int -> Int -> Int -> Int -> IO (())
rectangle_impl this !x1 !y1 !x2 !y2 !tint = do
        jset (this).border (True)
        jset (this).drawBorder (True)
        jset (this).left (x1)
        jset (this).top (y1)
        jset (this).right (x2)
        jset (this).bottom (y2)
        jset (this).color (tint)
        pure ()


beginFrame :: (JavaObjectClass this_) => this_ -> IO (())
beginFrame object_ = jmethod object_ "beginFrame" (\() -> (beginFrame_impl (javaCast object_ :: GDViewControl))) ()

beginFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
beginFrame_super object_ = (beginFrame_impl (javaCast object_ :: GDViewControl))

beginFrame_impl :: GDViewControl -> IO (())
beginFrame_impl this = do
        jset (this).drawBorder (False)
        pure ()


paintMeter :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintMeter object_ a1 a2 a3 = jmethod object_ "paintMeter" (\() -> (paintMeter_impl (javaCast object_ :: GDViewControl))) () a1 a2 a3

paintMeter_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintMeter_super object_ a1 a2 a3 = (paintMeter_impl (javaCast object_ :: GDViewControl)) a1 a2 a3

paintMeter_impl :: GDViewControl -> Graphics.Graphics -> Int -> Int -> IO (())
paintMeter_impl this graphics !x !y = do
        hoisted_N69474 <- jpure ((jget (this).high))
        hoisted_N69485 <- jpure ((jget (this).low))
        filled <- jpure ((if (hoisted_N69474 > hoisted_N69485) then (Prelude.fromInteger (jnumericInteger (jroundd (((Prelude.fromIntegral (jget (this).width)) * (((jget (this).valueField) - (jget (this).low)))) / (((jget (this).high) - (jget (this).low))))))) else 0))
        length <- jpure ((jint ((jget (this).width) * (jget (this).trackHeight))))
        when (((length /= (jlength (jget (this).pixels))) || (filled /= (jget (this).filledWidth))) || ((jget (this).lineColor) /= (jget (this).color))) $ do
            when ((jlength (jget (this).pixels)) /= length) $ do
                jset (this).pixels ((jnewArray (length) 0 :: JavaArray (Int)))
            jset (this).lineColor ((jget (this).color))
            jset (this).filledWidth (filled)
            paint <- jpure (((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).color)))
            forM_ [0 .. (jget (this).width) - 1] $ \column -> javaIteration (pure ()) $ do
                jsetIndex ((jget (this).pixels)) (column) ((if (column < filled) then paint else 0x609ba9b8))
            forM_ [(jget (this).width), (jget (this).width) + ((jget (this).width)) .. length - 1] $ \offset -> javaIteration (pure ()) $ do
                Control.Monad.void (jarraycopy (jget (this).pixels) 0 (jget (this).pixels) offset (jget (this).width))
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 (jget (this).width) x (if (jget (this).topAligned) then y else (jint (y - (jidiv (jget (this).trackHeight) 2)))) (jget (this).width) (jget (this).trackHeight) True)
        pure ()


edge :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
edge object_ a1 a2 a3 a4 a5 = jmethod object_ "edge" (\() -> (edge_impl (javaCast object_ :: GDViewControl))) () a1 a2 a3 a4 a5

edge_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
edge_super object_ a1 a2 a3 a4 a5 = (edge_impl (javaCast object_ :: GDViewControl)) a1 a2 a3 a4 a5

edge_impl :: GDViewControl -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
edge_impl this graphics !x !y !width !height = do
    javaCatchReturn $ do
        hoisted_N70560 <- (Graphics.getClipX graphics)
        left <- jpure ((jmax (x) (hoisted_N70560)))
        hoisted_N70633 <- (Graphics.getClipY graphics)
        top <- jpure ((jmax (y) (hoisted_N70633)))
        hoisted_N70723 <- (Graphics.getClipX graphics)
        hoisted_N70739 <- (Graphics.getClipWidth graphics)
        right <- jpure ((jmin (jint (x + width)) (hoisted_N70723 + hoisted_N70739)))
        hoisted_N70830 <- (Graphics.getClipY graphics)
        hoisted_N70846 <- (Graphics.getClipHeight graphics)
        bottom <- jpure ((jmin (jint (y + height)) (hoisted_N70830 + hoisted_N70846)))
        when ((left >= right) || (top >= bottom)) $ do
            javaReturn (())
        length <- jpure ((jint (((jint (right - left))) * ((jint (bottom - top))))))
        when ((length > (jlength (jget (this).pixels))) || ((jget (this).lineColor) /= (jget (this).color))) $ do
            jset (this).pixels ((jnewArray (length) 0 :: JavaArray (Int)))
            jset (this).lineColor ((jget (this).color))
            Control.Monad.void (Arrays.fill (jget (this).pixels) ((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).color)))
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 (jint (right - left)) left top (jint (right - left)) (jint (bottom - top)) True)
    pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDViewControl))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDViewControl)) a1 a2 a3

paint_impl :: GDViewControl -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
    javaCatchReturn $ do
        readIORef (this).border >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            readIORef (this).drawBorder >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                width <- jpure ((jint ((jget (this).right) - (jget (this).left))))
                height <- jpure ((jint ((jget (this).bottom) - (jget (this).top))))
                Control.Monad.void (GDViewControl.edge this graphics (jint (x + (jget (this).left))) (jint (y + (jget (this).top))) width (jget (this).thickness))
                Control.Monad.void (GDViewControl.edge this graphics (jint (x + (jget (this).left))) (jint ((jint (y + (jget (this).bottom))) - (jget (this).thickness))) width (jget (this).thickness))
                Control.Monad.void (GDViewControl.edge this graphics (jint (x + (jget (this).left))) (jint (y + (jget (this).top))) (jget (this).thickness) height)
                Control.Monad.void (GDViewControl.edge this graphics (jint ((jint (x + (jget (this).right))) - (jget (this).thickness))) (jint (y + (jget (this).top))) (jget (this).thickness) height)
            javaReturn (())
        when (((jget (this).readOnly) && (Prelude.not (jget (this).checkboxField))) && (((jget (this).topAligned) || ((jget (this).trackHeight) >= (jget (this).size))))) $ do
            Control.Monad.void (GDViewControl.paintMeter this graphics x y)
            javaReturn (())
        radius <- jpure ((jidiv (jget (this).size) 2))
        width <- jpure ((if (jget (this).checkboxField) then (jget (this).size) else (jint ((jget (this).width) + (jget (this).size)))))
        when ((width <= 0) || ((jget (this).size) <= 0)) $ do
            javaReturn (())
        when ((jlength (jget (this).pixels)) /= (jint (width * (jget (this).size)))) $ do
            jset (this).pixels ((jnewArray ((jint (width * (jget (this).size)))) 0 :: JavaArray (Int)))
        hoisted_N72531 <- jpure ((jget (this).high))
        hoisted_N72542 <- jpure ((jget (this).low))
        thumb <- jpure ((jint (radius + ((if (hoisted_N72531 > hoisted_N72542) then (Prelude.fromInteger (jnumericInteger (jroundd (((Prelude.fromIntegral (jget (this).width)) * (((jget (this).valueField) - (jget (this).low)))) / (((jget (this).high) - (jget (this).low))))))) else 0)))))
        ink <- jpure (((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).color)))
        forM_ [0 .. (jget (this).size) - 1] $ \row -> javaIteration (pure ()) $ do
            forM_ [0 .. width - 1] $ \column -> javaIteration (pure ()) $ do
                pixel <- newIORef =<< jpure (0 :: Int)
                readIORef (this).checkboxField >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    edge <- jpure (((((row < 2) || (column < 2)) || (row >= (jint ((jget (this).size) - 2)))) || (column >= (jint ((jget (this).size) - 2)))))
                    tick <- jpure (((((Prelude.abs (jint ((jint (row + (Prelude.abs (jint (column - (jidiv (jget (this).size) 3)))))) - (jidiv (jint ((jget (this).size) * 2)) 3)))) <= 1) && (column >= (jidiv (jget (this).size) 6))) && (column < (jidiv (jint ((jget (this).size) * 5)) 6))))
                    jset pixel ((if (edge || (((jget (this).checkedField) && (Prelude.not tick)))) then ink else (0xffffffff - 0x100000000)))
                else do
                    dx <- jpure ((jint (column - thumb)))
                    dy <- jpure ((jint (row - radius)))
                    if ((jint ((jint (dx * dx)) + (jint (dy * dy)))) <= (jint (radius * radius))) then do
                        jset pixel (ink)
                    else when ((((column >= radius) && (column < (jint (width - radius)))) && (row >= (jint (radius - (jidiv (jget (this).trackHeight) 2))))) && (row < (jint ((jint (radius - (jidiv (jget (this).trackHeight) 2))) + (jget (this).trackHeight))))) $ do
                        jset pixel ((if (column < thumb) then ink else (0xff9ba9b8 - 0x100000000)))
                jsetIndex ((jget (this).pixels)) ((jint ((jint (row * width)) + column))) ((jget pixel))
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 width (if (jget (this).checkboxField) then x else (jint (x - radius))) (if (jget (this).checkboxField) then y else (jint (y - radius))) width (jget (this).size) True)
    pure ()


