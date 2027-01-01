{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module GDSwtCameraProjection (module GDSwtCameraProjection, module GDCameraProjection) where

import GDCameraProjection hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, readFrame, readFrame_super, readFrame_impl, viewport, viewport_super, viewport_impl, supportsSliderRotation, supportsSliderRotation_super, supportsSliderRotation_impl, rotateSlider, rotateSlider_super, rotateSlider_impl, supportsWidthScale, supportsWidthScale_super, supportsWidthScale_impl, scaleWidth, scaleWidth_super, scaleWidth_impl, reflect, reflect_super, reflect_impl, transform, transform_super, transform_impl)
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
import qualified WidthGraphics -- same package or java.lang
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

data GDSwtCameraProjection = GDSwtCameraProjection
    { header_ :: JavaHeader
    , base :: GDCameraProjection.GDCameraProjection
    }

instance JavaNull GDSwtCameraProjection where
    javaNull = javaNullRecord "GDSwtCameraProjection"

instance JavaEquals GDSwtCameraProjection where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSwtCameraProjection where
    (==) = jrecordEquals

instance JavaObjectClass GDSwtCameraProjection where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDSwtCameraProjection"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDCameraProjection.GDCameraProjection) a => JavaFieldOf.JFieldOf n GDSwtCameraProjection a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO GDSwtCameraProjection
newRecord_ = do
    base <- GDCameraProjection.newRecord_
    let header_ = base.header_
    let this = GDSwtCameraProjection header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "readFrame" (\() -> readFrame_impl this)
    jregisterMethod header_ "viewport" (\() -> viewport_impl this)
    jregisterMethod header_ "supportsSliderRotation" (\() -> supportsSliderRotation_impl this)
    jregisterMethod header_ "rotateSlider" (\() -> rotateSlider_impl this)
    jregisterMethod header_ "supportsWidthScale" (\() -> supportsWidthScale_impl this)
    jregisterMethod header_ "scaleWidth" (\() -> scaleWidth_impl this)
    jregisterMethod header_ "reflect" (\() -> reflect_impl this)
    jregisterMethod header_ "transform" (\() -> transform_impl this)
    pure this

initFields_ :: GDSwtCameraProjection -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDSwtCameraProjection
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSwtCameraProjection -> IO ()
init_ this = do
    GDCameraProjection.init_ this.base
    initFields_ this


readFrame :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> JavaArray (Int) -> Int -> Int -> IO (Bool)
readFrame object_ a1 a2 a3 a4 = jmethod object_ "readFrame" (\() -> (readFrame_impl (javaCast object_ :: GDSwtCameraProjection))) () a1 a2 a3 a4

readFrame_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> JavaArray (Int) -> Int -> Int -> IO (Bool)
readFrame_super object_ a1 a2 a3 a4 = (readFrame_impl (javaCast object_ :: GDSwtCameraProjection)) a1 a2 a3 a4

readFrame_impl :: GDSwtCameraProjection -> Graphics.Graphics -> JavaArray (Int) -> Int -> Int -> IO (Bool)
readFrame_impl this graphics pixels !width !height = do
    javaCatchReturn $ do
        when (Prelude.not ((javaInstanceOf graphics "SwtDisplayGraphics"))) $ do
            javaReturn (False :: Bool)
        display <- jpure ((javaCast graphics :: SwtDisplayGraphics.SwtDisplayGraphics))
        when (Prelude.not ((javaInstanceOf (jio (SwtDisplayGraphics.getImage display)) "SwtMutableImage"))) $ do
            javaReturn (False :: Bool)
        hoisted_N66037 <- (SwtDisplayGraphics.getImage display)
        image <- jpure ((javaCast hoisted_N66037 :: SwtMutableImage.SwtMutableImage))
        when (((jio (SwtMutableImage.getWidth image)) < width) || ((jio (SwtMutableImage.getHeight image)) < height)) $ do
            javaReturn (False :: Bool)
        hoisted_N66191 <- (SwtMutableImage.getImage image)
        data_ <- (EclipseImage.getImageData (((javaCast hoisted_N66191 :: EclipseImage.EclipseImage))))
        readIORef ((jget (data_).palette)).isDirect >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        forM_ [0 .. height - 1] $ \y -> javaIteration (pure ()) $ do
            Control.Monad.void (ImageData.getPixels data_ 0 y width pixels (jint (y * width)))
        red <- jpure ((jget ((jget (data_).palette)).redMask))
        green <- jpure ((jget ((jget (data_).palette)).greenMask))
        blue <- jpure ((jget ((jget (data_).palette)).blueMask))
        when (((red /= 0xff0000) || (green /= 0xff00)) || (blue /= 0xff)) $ do
            r <- (Integer.numberOfTrailingZeros red)
            g <- (Integer.numberOfTrailingZeros green)
            b <- (Integer.numberOfTrailingZeros blue)
            forM_ [0 .. (jint (width * height)) - 1] $ \i -> javaIteration (pure ()) $ do
                pixel <- jpure ((jindex pixels (i)))
                jsetIndex pixels (i) (((((jishl ((jiushr ((pixel Data.Bits..&. red)) r)) 16)) Data.Bits..|. ((jishl ((jiushr ((pixel Data.Bits..&. green)) g)) 8))) Data.Bits..|. ((jiushr ((pixel Data.Bits..&. blue)) b))))
        jpure (True)


viewport :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Float -> Float -> IO (Bool)
viewport object_ a1 a2 a3 a4 a5 = jmethod object_ "viewport" (\() -> (viewport_impl (javaCast object_ :: GDSwtCameraProjection))) () a1 a2 a3 a4 a5

viewport_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Float -> Float -> IO (Bool)
viewport_super object_ a1 a2 a3 a4 a5 = (viewport_impl (javaCast object_ :: GDSwtCameraProjection)) a1 a2 a3 a4 a5

viewport_impl :: GDSwtCameraProjection -> Graphics.Graphics -> Int -> Int -> Float -> Float -> IO (Bool)
viewport_impl this graphics !x !y !scaleX !scaleY = do
    javaCatchReturn $ do
        when (Prelude.not ((javaInstanceOf graphics "SwtDisplayGraphics"))) $ do
            javaReturn (False :: Bool)
        hoisted_N67413 <- (EclipseDisplay.getDefault)
        transform <- (Transform.new_1 (hoisted_N67413))
        flip Control.Exception.finally (do
            Control.Monad.void (Transform.dispose transform)
            ) $ do
            Control.Monad.void (Transform.setElements transform scaleX 0 0 scaleY x y)
            Control.Monad.void (setTransform ((jget (((javaCast graphics :: SwtDisplayGraphics.SwtDisplayGraphics))).g)) transform)
        jpure (True)


supportsSliderRotation :: (JavaObjectClass this_) => this_ -> IO (Bool)
supportsSliderRotation object_ = jmethod object_ "supportsSliderRotation" (\() -> (supportsSliderRotation_impl (javaCast object_ :: GDSwtCameraProjection))) ()

supportsSliderRotation_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
supportsSliderRotation_super object_ = (supportsSliderRotation_impl (javaCast object_ :: GDSwtCameraProjection))

supportsSliderRotation_impl :: GDSwtCameraProjection -> IO (Bool)
supportsSliderRotation_impl this = do
        jpure (True)


rotateSlider :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> Int -> Int -> Int -> IO (())
rotateSlider object_ a1 a2 a3 a4 a5 = jmethod object_ "rotateSlider" (\() -> (rotateSlider_impl (javaCast object_ :: GDSwtCameraProjection))) () a1 a2 a3 a4 a5

rotateSlider_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> Int -> Int -> Int -> IO (())
rotateSlider_super object_ a1 a2 a3 a4 a5 = (rotateSlider_impl (javaCast object_ :: GDSwtCameraProjection)) a1 a2 a3 a4 a5

rotateSlider_impl :: GDSwtCameraProjection -> Graphics.Graphics -> Double -> Int -> Int -> Int -> IO (())
rotateSlider_impl this graphics !zoom !angle !centerX !centerY = do
    javaCatchReturn $ do
        when (Prelude.not ((javaInstanceOf graphics "SwtDisplayGraphics"))) $ do
            javaReturn (())
        hoisted_N67874 <- (EclipseDisplay.getDefault)
        matrix <- (Transform.new_1 (hoisted_N67874))
        flip Control.Exception.finally (do
            Control.Monad.void (Transform.dispose matrix)
            ) $ do
            swt <- jpure ((javaCast graphics :: SwtDisplayGraphics.SwtDisplayGraphics))
            util <- (GDUtil.getInstance)
            scale <- jpure ((jd2f zoom))
            hoisted_N68145 <- (GDUtil.sceneWindowWidth util)
            hoisted_N68196 <- (GDUtil.sceneWindowHeight util)
            Control.Monad.void (Transform.setElements matrix scale 0 0 scale ((hoisted_N68145 * ((1.0 - scale))) / 2) ((hoisted_N68196 * ((1.0 - scale))) / 2))
            Control.Monad.void (Transform.translate matrix centerX centerY)
            Control.Monad.void (Transform.rotate matrix angle)
            Control.Monad.void (Transform.translate matrix (jint (Prelude.negate centerX)) (jint (Prelude.negate centerY)))
            Control.Monad.void (setTransform ((jget (swt).g)) matrix)
    pure ()


supportsWidthScale :: (JavaObjectClass this_) => this_ -> IO (Bool)
supportsWidthScale object_ = jmethod object_ "supportsWidthScale" (\() -> (supportsWidthScale_impl (javaCast object_ :: GDSwtCameraProjection))) ()

supportsWidthScale_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
supportsWidthScale_super object_ = (supportsWidthScale_impl (javaCast object_ :: GDSwtCameraProjection))

supportsWidthScale_impl :: GDSwtCameraProjection -> IO (Bool)
supportsWidthScale_impl this = do
        jpure (True)


scaleWidth :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Float -> Int -> IO (Graphics.Graphics)
scaleWidth object_ a1 a2 a3 = jmethod object_ "scaleWidth" (\() -> (scaleWidth_impl (javaCast object_ :: GDSwtCameraProjection))) () a1 a2 a3

scaleWidth_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Float -> Int -> IO (Graphics.Graphics)
scaleWidth_super object_ a1 a2 a3 = (scaleWidth_impl (javaCast object_ :: GDSwtCameraProjection)) a1 a2 a3

scaleWidth_impl :: GDSwtCameraProjection -> Graphics.Graphics -> Float -> Int -> IO (Graphics.Graphics)
scaleWidth_impl this graphics !widthScale !originX = do
    javaCatchReturn $ do
        when (Prelude.not ((javaInstanceOf graphics "SwtDisplayGraphics"))) $ do
            javaReturn (graphics)
        (fmap (\value_ -> javaCast value_ :: Graphics.Graphics) (WidthGraphics.new_3 (javaCast graphics :: SwtDisplayGraphics.SwtDisplayGraphics) widthScale originX))


reflect :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> Int -> Int -> IO (())
reflect object_ a1 a2 a3 a4 = jmethod object_ "reflect" (\() -> (reflect_impl (javaCast object_ :: GDSwtCameraProjection))) () a1 a2 a3 a4

reflect_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> Int -> Int -> IO (())
reflect_super object_ a1 a2 a3 a4 = (reflect_impl (javaCast object_ :: GDSwtCameraProjection)) a1 a2 a3 a4

reflect_impl :: GDSwtCameraProjection -> Graphics.Graphics -> Double -> Int -> Int -> IO (())
reflect_impl this graphics !zoom !y !height = do
    javaCatchReturn $ do
        when (Prelude.not ((javaInstanceOf graphics "SwtDisplayGraphics"))) $ do
            javaReturn (())
        hoisted_N70058 <- (EclipseDisplay.getDefault)
        matrix <- (Transform.new_1 (hoisted_N70058))
        flip Control.Exception.finally (do
            Control.Monad.void (Transform.dispose matrix)
            ) $ do
            util <- (GDUtil.getInstance)
            scale <- jpure ((jd2f zoom))
            hoisted_N70280 <- (GDUtil.sceneWindowWidth util)
            hoisted_N70335 <- (GDUtil.sceneWindowHeight util)
            Control.Monad.void (Transform.setElements matrix scale 0 0 (Prelude.negate scale) ((hoisted_N70280 * ((1.0 - scale))) / 2) (((hoisted_N70335 * ((1.0 - scale))) / 2) + ((Prelude.fromIntegral ((jint ((jint (2 * y)) + height)))) * scale)))
            Control.Monad.void (setTransform ((jget (((javaCast graphics :: SwtDisplayGraphics.SwtDisplayGraphics))).g)) matrix)
    pure ()


transform :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> IO (())
transform object_ a1 a2 = jmethod object_ "transform" (\() -> (transform_impl (javaCast object_ :: GDSwtCameraProjection))) () a1 a2

transform_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> IO (())
transform_super object_ a1 a2 = (transform_impl (javaCast object_ :: GDSwtCameraProjection)) a1 a2

transform_impl :: GDSwtCameraProjection -> Graphics.Graphics -> Double -> IO (())
transform_impl this graphics !zoom = do
    javaCatchReturn $ do
        when (Prelude.not ((javaInstanceOf graphics "SwtDisplayGraphics"))) $ do
            javaReturn (())
        hoisted_N70684 <- (EclipseDisplay.getDefault)
        matrix <- (Transform.new_1 (hoisted_N70684))
        flip Control.Exception.finally (do
            Control.Monad.void (Transform.dispose matrix)
            ) $ do
            util <- (GDUtil.getInstance)
            scale <- jpure ((jd2f zoom))
            hoisted_N70901 <- (GDUtil.sceneWindowWidth util)
            hoisted_N70952 <- (GDUtil.sceneWindowHeight util)
            Control.Monad.void (Transform.setElements matrix scale 0 0 scale ((hoisted_N70901 * ((1.0 - scale))) / 2) ((hoisted_N70952 * ((1.0 - scale))) / 2))
            Control.Monad.void (setTransform ((jget (((javaCast graphics :: SwtDisplayGraphics.SwtDisplayGraphics))).g)) matrix)
    pure ()

-- Java nested class WidthGraphics: move it to its own module WidthGraphics

