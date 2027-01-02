{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module WidthGraphics (module WidthGraphics, module SwtDisplayGraphics) where

import SwtDisplayGraphics hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, drawImage, drawImage_super, drawImage_impl, scale, origin)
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
import qualified EclipseImage -- same package or java.lang
import qualified SwtGraphics -- same package or java.lang
import qualified MutableImage -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified GDCameraProjection -- org.allbinary.game.layer.GDCameraProjection
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified Transform -- org.eclipse.swt.graphics.Transform
import qualified ImageData -- org.eclipse.swt.graphics.ImageData
import qualified SwtMutableImage -- org.microemu.device.swt.SwtMutableImage
import qualified EclipseDisplay -- org.eclipse.swt.widgets.EclipseDisplay
import qualified SwtDisplayGraphics -- org.microemu.device.swt.SwtDisplayGraphics

default (Int, Int64, Double)

data WidthGraphics = WidthGraphics
    { header_ :: JavaHeader
    , base :: SwtDisplayGraphics.SwtDisplayGraphics
    , scale :: IORef (Float)
    , origin :: IORef (Int)
    }

instance JavaNull WidthGraphics where
    javaNull = javaNullRecord "WidthGraphics"

instance JavaEquals WidthGraphics where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq WidthGraphics where
    (==) = jrecordEquals

instance JavaObjectClass WidthGraphics where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.WidthGraphics"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SwtDisplayGraphics.SwtDisplayGraphics) a => JavaFieldOf.JFieldOf n WidthGraphics a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "scale" WidthGraphics a where
    jfieldOf object = object.scale

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "origin" WidthGraphics a where
    jfieldOf object = object.origin

newRecord_ :: IO WidthGraphics
newRecord_ = do
    base <- SwtDisplayGraphics.newRecord_
    let header_ = base.header_
    scale <- newIORef 0.0
    origin <- newIORef 0
    let this = WidthGraphics header_ base scale origin
    jregisterLevel header_ this
    jregisterMethod header_ "drawImage" (\() -> drawImage_impl this)
    pure this

initFields_ :: WidthGraphics -> IO ()
initFields_ this = do
    pure ()

new_3 :: SwtDisplayGraphics.SwtDisplayGraphics -> Float -> Int -> IO WidthGraphics
new_3 graphics scale origin = do
    this <- newRecord_
    init_3 this graphics scale origin
    pure this

init_3 :: WidthGraphics -> SwtDisplayGraphics.SwtDisplayGraphics -> Float -> Int -> IO ()
init_3 this graphics scale origin = do
        SwtDisplayGraphics.init_2 this.base (jget (graphics).g) (jio (SwtDisplayGraphics.getImage graphics))
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).scale (scale)
        jset (this).origin (origin)
        pure ()


drawImage :: (JavaObjectClass this_) => this_ -> Image.Image -> Int -> Int -> Int -> IO (())
drawImage object_ a1 a2 a3 a4 = jmethod object_ "drawImage" (\() -> (drawImage_impl (javaCast object_ :: WidthGraphics))) () a1 a2 a3 a4

drawImage_super :: (JavaObjectClass this_) => this_ -> Image.Image -> Int -> Int -> Int -> IO (())
drawImage_super object_ a1 a2 a3 a4 = (drawImage_impl (javaCast object_ :: WidthGraphics)) a1 a2 a3 a4

drawImage_impl :: WidthGraphics -> Image.Image -> Int -> Int -> Int -> IO (())
drawImage_impl this image !x !y !anchor = do
    javaCatchReturn $ do
        sourceWidth <- (Image.getWidth image)
        height <- (Image.getHeight image)
        width <- jpure ((jroundf (((Prelude.fromIntegral sourceWidth)) * (jget (this).scale))))
        when (width <= 0) $ do
            javaReturn (())
        hoisted_N66358 <- jpure ((jget (this).origin))
        left <- jpure ((jint (hoisted_N66358 + (jroundf (((Prelude.fromIntegral ((jint (x - (jget (this).origin)))))) * (jget (this).scale))))))
        dx <- jpure ((if (((anchor Data.Bits..&. Graphics.rIGHT)) /= 0) then width else (if (((anchor Data.Bits..&. Graphics.hCENTER)) /= 0) then (jidiv width 2) else 0)))
        dy <- jpure ((if (((anchor Data.Bits..&. Graphics.bOTTOM)) /= 0) then height else (if (((anchor Data.Bits..&. Graphics.vCENTER)) /= 0) then (jidiv height 2) else 0)))
        hoisted_N66838 <- (Image.getImage image)
        Control.Monad.void (SwtGraphics.drawImage_j9 ((jget (JavaFieldOf.jfieldOf @"g" (this)))) (javaCast hoisted_N66838 :: EclipseImage.EclipseImage) 0 0 sourceWidth height (jint (left - dx)) (jint (y - dy)) width height)
    pure ()


