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
module Band (module Band, module Animation) where

import Animation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, paintXY, paintXY_super, paintXY_impl, x, upper, lower, fill, outline, thickness)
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

data Band = Band
    { header_ :: JavaHeader
    , base :: Animation.Animation
    , x :: IORef (JavaArray (Int))
    , upper :: IORef (JavaArray (Int))
    , lower :: IORef (JavaArray (Int))
    , fill :: IORef (Int)
    , outline :: IORef (Int)
    , thickness :: IORef (Int)
    }

instance JavaNull Band where
    javaNull = javaNullRecord "Band"

instance JavaEquals Band where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Band where
    (==) = jrecordEquals

instance JavaObjectClass Band where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.Band"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Animation.Animation) a => JavaFieldOf.JFieldOf n Band a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "x" Band a where
    jfieldOf object = object.x

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "upper" Band a where
    jfieldOf object = object.upper

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "lower" Band a where
    jfieldOf object = object.lower

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fill" Band a where
    jfieldOf object = object.fill

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outline" Band a where
    jfieldOf object = object.outline

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "thickness" Band a where
    jfieldOf object = object.thickness

newRecord_ :: IO Band
newRecord_ = do
    base <- Animation.newRecord_
    let header_ = base.header_
    x <- newIORef javaNull
    upper <- newIORef javaNull
    lower <- newIORef javaNull
    fill <- newIORef 0
    outline <- newIORef 0
    thickness <- newIORef 0
    let this = Band header_ base x upper lower fill outline thickness
    jregisterLevel header_ this
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    pure this

initFields_ :: Band -> IO ()
initFields_ this = do
    pure ()

new_4 :: JavaArray (Int) -> JavaArray (Int) -> JavaArray (Int) -> GDPrimitiveDrawing.GDPrimitiveDrawing -> IO Band
new_4 x upper lower painter = do
    this <- newRecord_
    init_4 this x upper lower painter
    pure this

init_4 :: Band -> JavaArray (Int) -> JavaArray (Int) -> JavaArray (Int) -> GDPrimitiveDrawing.GDPrimitiveDrawing -> IO ()
init_4 this x upper lower painter = do
        Animation.init_ this.base
        initFields_ this
        jset (this).x (x)
        jset (this).upper (upper)
        jset (this).lower (lower)
        jset (this).fill ((if ((jget (painter).filled) && ((jget (painter).fillOpacity) > 0)) then (jget (painter).fill) else (Prelude.negate 1)))
        jset (this).outline ((if ((jget (painter).outlineOpacity) > 0) then (jget (painter).outline) else (Prelude.negate 1)))
        jset (this).thickness ((jget (painter).outlineSize))
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: Band))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: Band)) a1 a2 a3

paintXY_impl :: Band -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics !left !top = do
    javaCatchReturn $ do
        readIORef (this).fill >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
            Control.Monad.void (Graphics.setColor_j1 graphics ((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).fill)))
            hoisted_N66680 <- (Graphics.getClipX graphics)
            min <- jpure ((jint (hoisted_N66680 - left)))
            hoisted_N66753 <- (Graphics.getClipWidth graphics)
            max <- jpure ((jint (min + hoisted_N66753)))
            forM_ [1 .. (jlength (jget (this).x)) - 1] $ \i -> javaIteration (pure ()) $ do
                start <- jpure ((jindex ((jget (this).x)) ((jint (i - 1)))))
                width <- jpure ((jint ((jindex ((jget (this).x)) (i)) - start)))
                end <- jpure ((jmin (max) (jindex ((jget (this).x)) (i))))
                forM_ [(jmax (min) (start)) .. end - 1] $ \column -> javaIteration (pure ()) $ do
                    fraction <- jpure ((((Prelude.fromIntegral ((jint (column - start))))) / (Prelude.fromIntegral width)))
                    hoisted_N67146 <- jpure ((jindex ((jget (this).upper)) ((jint (i - 1)))))
                    a <- jpure ((jint (hoisted_N67146 + (jint (Prelude.fromIntegral (jroundd (fraction * ((Prelude.fromIntegral ((jint ((jindex ((jget (this).upper)) (i)) - (jindex ((jget (this).upper)) ((jint (i - 1))))))))))))))))
                    hoisted_N67353 <- jpure ((jindex ((jget (this).lower)) ((jint (i - 1)))))
                    b <- jpure ((jint (hoisted_N67353 + (jint (Prelude.fromIntegral (jroundd (fraction * ((Prelude.fromIntegral ((jint ((jindex ((jget (this).lower)) (i)) - (jindex ((jget (this).lower)) ((jint (i - 1))))))))))))))))
                    Control.Monad.void (Graphics.drawLine graphics (jint (left + column)) (jint (top + a)) (jint (left + column)) (jint (top + b)))
        readIORef (this).outline >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            javaReturn (())
        Control.Monad.void (Graphics.setColor_j1 graphics ((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).outline)))
        forM_ [0 .. (jget (this).thickness) - 1] $ \offset -> javaIteration (pure ()) $ do
            forM_ [1 .. (jlength (jget (this).x)) - 1] $ \i -> javaIteration (pure ()) $ do
                Control.Monad.void (Graphics.drawLine graphics (jint (left + (jindex ((jget (this).x)) ((jint (i - 1)))))) (jint ((jint (top + (jindex ((jget (this).upper)) ((jint (i - 1)))))) - offset)) (jint (left + (jindex ((jget (this).x)) (i)))) (jint ((jint (top + (jindex ((jget (this).upper)) (i)))) - offset)))
                Control.Monad.void (Graphics.drawLine graphics (jint (left + (jindex ((jget (this).x)) ((jint (i - 1)))))) (jint ((jint (top + (jindex ((jget (this).lower)) ((jint (i - 1)))))) + offset)) (jint (left + (jindex ((jget (this).x)) (i)))) (jint ((jint (top + (jindex ((jget (this).lower)) (i)))) + offset)))
            last <- jpure ((jint ((jlength (jget (this).x)) - 1)))
            Control.Monad.void (Graphics.drawLine graphics (jint ((jint (left + (jindex ((jget (this).x)) (last)))) + offset)) (jint (top + (jindex ((jget (this).upper)) (last)))) (jint ((jint (left + (jindex ((jget (this).x)) (last)))) + offset)) (jint (top + (jindex ((jget (this).lower)) (last)))))
    pure ()


