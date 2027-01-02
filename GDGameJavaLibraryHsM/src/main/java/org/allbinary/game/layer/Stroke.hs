{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module Stroke (module Stroke, module Animation) where

import Animation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, paintWithOutline, paintWithOutline_super, paintWithOutline_impl, paintFill, paintFill_super, paintFill_impl, raster, raster_super, raster_impl, paintXY, paintXY_super, paintXY_impl, x1, y1, x2, y2, size, fill, outline, thickness, opacity, circle, rectangle, outlineAlpha, pixels)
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
import qualified GDPrimitiveDrawing -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Animation -- org.allbinary.animation.Animation
import qualified ARectangleFilledAnimation -- org.allbinary.animation.vector.ARectangleFilledAnimation
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified CircularIndexUtil -- org.allbinary.util.CircularIndexUtil

default (Int, Int64, Double)

data Stroke = Stroke
    { header_ :: JavaHeader
    , base :: Animation.Animation
    , x1 :: IORef (Int)
    , y1 :: IORef (Int)
    , x2 :: IORef (Int)
    , y2 :: IORef (Int)
    , size :: IORef (Int)
    , fill :: IORef (Int)
    , outline :: IORef (Int)
    , thickness :: IORef (Int)
    , opacity :: IORef (Int)
    , circle :: IORef (Bool)
    , rectangle :: IORef (Bool)
    , outlineAlpha :: IORef (Int)
    , pixels :: IORef (JavaArray (Int))
    }

instance JavaNull Stroke where
    javaNull = javaNullRecord "Stroke"

instance JavaEquals Stroke where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Stroke where
    (==) = jrecordEquals

instance JavaObjectClass Stroke where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.Stroke"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Animation.Animation) a => JavaFieldOf.JFieldOf n Stroke a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x1" Stroke a where
    jfieldOf object = object.x1

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y1" Stroke a where
    jfieldOf object = object.y1

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x2" Stroke a where
    jfieldOf object = object.x2

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y2" Stroke a where
    jfieldOf object = object.y2

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "size" Stroke a where
    jfieldOf object = object.size

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fill" Stroke a where
    jfieldOf object = object.fill

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outline" Stroke a where
    jfieldOf object = object.outline

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "thickness" Stroke a where
    jfieldOf object = object.thickness

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "opacity" Stroke a where
    jfieldOf object = object.opacity

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "circle" Stroke a where
    jfieldOf object = object.circle

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "rectangle" Stroke a where
    jfieldOf object = object.rectangle

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineAlpha" Stroke a where
    jfieldOf object = object.outlineAlpha

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" Stroke a where
    jfieldOf object = object.pixels

newRecord_ :: IO Stroke
newRecord_ = do
    base <- Animation.newRecord_
    let header_ = base.header_
    x1 <- newIORef 0
    y1 <- newIORef 0
    x2 <- newIORef 0
    y2 <- newIORef 0
    size <- newIORef 0
    fill <- newIORef 0
    outline <- newIORef 0
    thickness <- newIORef 0
    opacity <- newIORef 0
    circle <- newIORef False
    rectangle <- newIORef False
    outlineAlpha <- newIORef 0
    pixels <- newIORef javaNull
    let this = Stroke header_ base x1 y1 x2 y2 size fill outline thickness opacity circle rectangle outlineAlpha pixels
    jregisterLevel header_ this
    jregisterMethod header_ "paintWithOutline" (\() -> paintWithOutline_impl this)
    jregisterMethod header_ "paintFill" (\() -> paintFill_impl this)
    jregisterMethod header_ "raster" (\() -> raster_impl this)
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    pure this

initFields_ :: Stroke -> IO ()
initFields_ this = do
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()

new_ :: IO Stroke
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Stroke -> IO ()
init_ this = do
    Animation.init_ this.base
    initFields_ this


paintWithOutline :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paintWithOutline object_ a1 a2 a3 a4 a5 = jmethod object_ "paintWithOutline" (\() -> (paintWithOutline_impl (javaCast object_ :: Stroke))) () a1 a2 a3 a4 a5

paintWithOutline_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paintWithOutline_super object_ a1 a2 a3 a4 a5 = (paintWithOutline_impl (javaCast object_ :: Stroke)) a1 a2 a3 a4 a5

paintWithOutline_impl :: Stroke -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paintWithOutline_impl this graphics !ax !ay !bx !by = do
    javaCatchReturn $ do
        sizeRadius <- jpure ((if (jget (this).rectangle) then (0 :: Double) else ((if (jget (this).circle) then (Prelude.fromIntegral (jget (this).size)) else (((Prelude.fromIntegral (jget (this).size))) * 0.5)))))
        extent <- jpure ((jint ((jd2i (Prelude.fromIntegral (Prelude.ceiling sizeRadius :: Integer) :: Double)) + (jget (this).thickness))))
        minX <- jpure ((jmin (ax) (bx)))
        minY <- jpure ((jmin (ay) (by)))
        maxX <- jpure ((jmax (ax) (bx)))
        maxY <- jpure ((jmax (ay) (by)))
        hoisted_N66662 <- (Graphics.getClipX graphics)
        left <- jpure ((jmax (hoisted_N66662) (jint (minX - extent))))
        hoisted_N66755 <- (Graphics.getClipY graphics)
        top <- jpure ((jmax (hoisted_N66755) (jint (minY - extent))))
        hoisted_N66853 <- (Graphics.getClipX graphics)
        hoisted_N66872 <- (Graphics.getClipWidth graphics)
        right <- jpure ((jmin (jint (hoisted_N66853 + hoisted_N66872)) (jint ((jint (maxX + extent)) + 1))))
        hoisted_N66982 <- (Graphics.getClipY graphics)
        hoisted_N67001 <- (Graphics.getClipHeight graphics)
        bottom <- jpure ((jmin (jint (hoisted_N66982 + hoisted_N67001)) (jint ((jint (maxY + extent)) + 1))))
        width <- jpure ((jint (right - left)))
        height <- jpure ((jint (bottom - top)))
        when ((width <= 0) || (height <= 0)) $ do
            javaReturn (())
        when ((jlength (jget (this).pixels)) < (jint (width * height))) $ do
            jset (this).pixels ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
        inside <- jpure ((if ((jget (this).fill) < 0) then 0 else (((jishl (jget (this).opacity) 24)) Data.Bits..|. (((jget (this).fill) Data.Bits..&. 0xffffff)))))
        outside <- jpure ((if ((jget (this).outline) < 0) then 0 else (((jishl (jget (this).outlineAlpha) 24)) Data.Bits..|. (((jget (this).outline) Data.Bits..&. 0xffffff)))))
        dx <- jpure ((Prelude.fromIntegral (jint (bx - ax))))
        dy <- jpure ((Prelude.fromIntegral (jint (by - ay))))
        length <- jpure (((dx * dx) + (dy * dy)))
        edge <- jpure ((sizeRadius + ((Prelude.fromIntegral (jget (this).thickness)))))
        index <- newIORef =<< jpure (0 :: Int)
        forM_ [top .. bottom - 1] $ \row -> javaIteration (pure ()) $ do
            forM_ [left .. right - 1] $ \col -> javaIteration (pure ()) $ do
                readIORef (this).rectangle >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    distance <- jpure ((jmax (jmax (jint (minX - col)) (jint ((jint (col - maxX)) + 1))) (jmax (jint (minY - row)) (jint ((jint (row - maxY)) + 1)))))
                    hoisted_N68890 <- jpure ((jget (this).pixels))
                    hoisted_N68875 <- jpure ((jpostIncrement index (jint . (+ 1))))
                    jsetIndex hoisted_N68890 (hoisted_N68875) ((if (distance <= 0) then inside else (if (distance <= (jget (this).thickness)) then outside else 0)))
                else do
                    s <- jpure ((if (length == ((0 :: Double))) then (0 :: Double) else (jmin (1 :: Double) (jmax (0 :: Double) ((((((Prelude.fromIntegral ((jint (col - ax))))) * dx) + (((Prelude.fromIntegral ((jint (row - ay))))) * dy))) / length)))))
                    x <- jpure ((((Prelude.fromIntegral (jint (col - ax)))) - (s * dx)))
                    y <- jpure ((((Prelude.fromIntegral (jint (row - ay)))) - (s * dy)))
                    square <- jpure (((x * x) + (y * y)))
                    hoisted_N68519 <- jpure ((jget (this).pixels))
                    hoisted_N68504 <- jpure ((jpostIncrement index (jint . (+ 1))))
                    jsetIndex hoisted_N68519 (hoisted_N68504) ((if (square <= (sizeRadius * sizeRadius)) then inside else (if (square <= (edge * edge)) then outside else 0)))
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 width left top width height True)
    pure ()


paintFill :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paintFill object_ a1 a2 a3 a4 a5 = jmethod object_ "paintFill" (\() -> (paintFill_impl (javaCast object_ :: Stroke))) () a1 a2 a3 a4 a5

paintFill_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paintFill_super object_ a1 a2 a3 a4 a5 = (paintFill_impl (javaCast object_ :: Stroke)) a1 a2 a3 a4 a5

paintFill_impl :: Stroke -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
paintFill_impl this graphics !ax !ay !bx !by = do
    javaCatchReturn $ do
        when (((jget (this).opacity) == 0) || ((jget (this).fill) < 0)) $ do
            javaReturn (())
        radius <- jpure ((if (jget (this).circle) then (jget (this).size) else (jidiv ((jint ((jget (this).size) + 1))) 2)))
        hoisted_N69636 <- (Graphics.getClipX graphics)
        left <- jpure ((jmax (hoisted_N69636) (jint ((jmin (ax) (bx)) - radius))))
        hoisted_N69758 <- (Graphics.getClipY graphics)
        top <- jpure ((jmax (hoisted_N69758) (jint ((jmin (ay) (by)) - radius))))
        hoisted_N69885 <- (Graphics.getClipX graphics)
        hoisted_N69904 <- (Graphics.getClipWidth graphics)
        right <- jpure ((jmin (jint (hoisted_N69885 + hoisted_N69904)) (jint ((jint ((jmax (ax) (bx)) + radius)) + 1))))
        hoisted_N70043 <- (Graphics.getClipY graphics)
        hoisted_N70062 <- (Graphics.getClipHeight graphics)
        bottom <- jpure ((jmin (jint (hoisted_N70043 + hoisted_N70062)) (jint ((jint ((jmax (ay) (by)) + radius)) + 1))))
        width <- jpure ((jint (right - left)))
        height <- jpure ((jint (bottom - top)))
        when ((width <= 0) || (height <= 0)) $ do
            javaReturn (())
        when ((jlength (jget (this).pixels)) < (jint (width * height))) $ do
            jset (this).pixels ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
        Control.Monad.void (Arrays.fill (jget (this).pixels) 0 (jint (width * height)) 0)
        Control.Monad.void (Stroke.raster this (jget (this).pixels) left top width height (jint (ax - (jget (this).x1))) (jint (ay - (jget (this).y1))))
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 width left top width height True)
    pure ()


raster :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
raster object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "raster" (\() -> (raster_impl (javaCast object_ :: Stroke))) () a1 a2 a3 a4 a5 a6 a7

raster_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
raster_super object_ a1 a2 a3 a4 a5 a6 a7 = (raster_impl (javaCast object_ :: Stroke)) a1 a2 a3 a4 a5 a6 a7

raster_impl :: Stroke -> JavaArray (Int) -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
raster_impl this buffer !minX !minY !width !height !originX !originY = do
    javaCatchReturn $ do
        when (((jget (this).opacity) == 0) || ((jget (this).fill) < 0)) $ do
            javaReturn (())
        ax <- jpure ((jint (originX + (jget (this).x1))))
        ay <- jpure ((jint (originY + (jget (this).y1))))
        bx <- jpure ((if (jget (this).circle) then ax else (jint (originX + (jget (this).x2)))))
        by <- jpure ((if (jget (this).circle) then ay else (jint (originY + (jget (this).y2)))))
        radius <- jpure ((if (jget (this).circle) then (jget (this).size) else (jidiv ((jint ((jget (this).size) + 1))) 2)))
        left <- jpure ((jmax (minX) (jint ((jmin (ax) (bx)) - radius))))
        top <- jpure ((jmax (minY) (jint ((jmin (ay) (by)) - radius))))
        right <- jpure ((jmin (jint (minX + width)) (jint ((jint ((jmax (ax) (bx)) + radius)) + 1))))
        bottom <- jpure ((jmin (jint (minY + height)) (jint ((jint ((jmax (ay) (by)) + radius)) + 1))))
        color <- jpure ((((jishl (jget (this).opacity) 24)) Data.Bits..|. (((jget (this).fill) Data.Bits..&. 0xffffff))))
        dx <- jpure ((Prelude.fromIntegral (jint (bx - ax))))
        dy <- jpure ((Prelude.fromIntegral (jint (by - ay))))
        length <- jpure (((dx * dx) + (dy * dy)))
        extent <- jpure ((if (jget (this).circle) then (Prelude.fromIntegral (jget (this).size)) else (((Prelude.fromIntegral (jget (this).size))) * 0.5)))
        forM_ [top .. bottom - 1] $ \row -> javaIteration (pure ()) $ do
            index <- newIORef =<< jpure ((jint ((jint ((jint (((jint (row - minY))) * width)) + left)) - minX)) :: Int)
            forM_ [left .. right - 1] $ \col -> javaIteration (pure ()) $ do
                t <- jpure ((if (length == ((0 :: Double))) then (0 :: Double) else (jmax (0 :: Double) (jmin (1 :: Double) ((((((Prelude.fromIntegral ((jint (col - ax))))) * dx) + (((Prelude.fromIntegral ((jint (row - ay))))) * dy))) / length)))))
                x <- jpure ((((Prelude.fromIntegral (jint (col - ax)))) - (t * dx)))
                y <- jpure ((((Prelude.fromIntegral (jint (row - ay)))) - (t * dy)))
                when (((x * x) + (y * y)) <= (extent * extent)) $ do
                    assignedValue <- (GDPrimitiveDrawing.over color (jindex buffer ((jget index))))
                    jsetIndex buffer ((jget index)) (assignedValue)
                jset index (jint ((jget index) + 1))
    pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: Stroke))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: Stroke)) a1 a2 a3

paintXY_impl :: Stroke -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics !x !y = do
    javaCatchReturn $ do
        ax <- jpure ((jint (x + (jget (this).x1))))
        ay <- jpure ((jint (y + (jget (this).y1))))
        readIORef (this).rectangle >>= \javaGuardValue_ -> when (javaGuardValue_ || ((jget (this).outlineAlpha) < 255)) $ do
            Control.Monad.void (Stroke.paintWithOutline this graphics ax ay (if (jget (this).circle) then ax else (jint (x + (jget (this).x2)))) (if (jget (this).circle) then ay else (jint (y + (jget (this).y2)))))
            javaReturn (())
        readIORef (this).opacity >>= \javaGuardValue_ -> when (javaGuardValue_ < 255) $ do
            Control.Monad.void (Stroke.paintFill this graphics ax ay (if (jget (this).circle) then ax else (jint (x + (jget (this).x2)))) (if (jget (this).circle) then ay else (jint (y + (jget (this).y2)))))
        readIORef (this).circle >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            when (((jget (this).fill) >= 0) && ((jget (this).opacity) == 255)) $ do
                Control.Monad.void (Graphics.setColor_j1 graphics ((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).fill)))
                Control.Monad.void (Graphics.fillArc graphics (jint (ax - (jget (this).size))) (jint (ay - (jget (this).size))) (jint (2 * (jget (this).size))) (jint (2 * (jget (this).size))) 0 360)
            readIORef (this).outline >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                Control.Monad.void (Graphics.setColor_j1 graphics ((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).outline)))
                forM_ [0 .. (jget (this).thickness) - 1] $ \i -> javaIteration (pure ()) $ do
                    radius <- jpure ((jint ((jget (this).size) + i)))
                    Control.Monad.void (Graphics.drawArc graphics (jint (ax - radius)) (jint (ay - radius)) (jint (2 * radius)) (jint (2 * radius)) 0 360)
            javaReturn (())
        bx <- jpure ((jint (x + (jget (this).x2))))
        by <- jpure ((jint (y + (jget (this).y2))))
        horizontal <- jpure (((Prelude.abs (jint (bx - ax))) >= (Prelude.abs (jint (by - ay)))))
        first <- jpure ((jint (Prelude.negate ((jidiv (jget (this).size) 2)))))
        forM_ [(jint (Prelude.negate (jget (this).thickness))) .. (jint ((jget (this).size) + (jget (this).thickness))) - 1] $ \index -> javaIteration (pure ()) $ do
            when (((index >= 0) && (index < (jget (this).size))) && ((jget (this).opacity) < 255)) $ do
                throwIO JavaContinue
            color <- jpure ((if ((index < 0) || (index >= (jget (this).size))) then (jget (this).outline) else (jget (this).fill)))
            when (color < 0) $ do
                throwIO JavaContinue
            Control.Monad.void (Graphics.setColor_j1 graphics ((0xff000000 - 0x100000000) Data.Bits..|. color))
            dx <- jpure ((if horizontal then 0 else (jint (first + index))))
            dy <- jpure ((if horizontal then (jint (first + index)) else 0))
            Control.Monad.void (Graphics.drawLine graphics (jint (ax + dx)) (jint (ay + dy)) (jint (bx + dx)) (jint (by + dy)))
    pure ()


