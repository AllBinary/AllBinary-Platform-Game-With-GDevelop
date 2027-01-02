{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDCameraProjection where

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
import qualified GDGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDCameraProjection = GDCameraProjection
    { header_ :: JavaHeader
    }

instance JavaNull GDCameraProjection where
    javaNull = javaNullRecord "GDCameraProjection"

instance JavaEquals GDCameraProjection where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCameraProjection where
    (==) = jrecordEquals

instance JavaObjectClass GDCameraProjection where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDCameraProjection"

instance_ :: IORef (GDCameraProjection)
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDCameraProjection
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDCameraProjection header_
    jregisterLevel header_ this
    jregisterMethod header_ "prepareSprite" (\() -> prepareSprite_impl this)
    jregisterMethod header_ "beginOpacity" (\() -> beginOpacity_impl this)
    jregisterMethod header_ "endOpacity" (\() -> endOpacity_impl this)
    jregisterMethod header_ "textBackdrop" (\() -> textBackdrop_impl this)
    jregisterMethod header_ "labelButtons" (\() -> labelButtons_impl this)
    jregisterMethod header_ "beginLighting" (\() -> beginLighting_impl this)
    jregisterMethod header_ "finishLighting" (\() -> finishLighting_impl this)
    jregisterMethod header_ "publishFrame" (\() -> publishFrame_impl this)
    jregisterMethod header_ "readFrame" (\() -> readFrame_impl this)
    jregisterMethod header_ "clipViewport" (\() -> clipViewport_impl this)
    jregisterMethod header_ "restoreViewport" (\() -> restoreViewport_impl this)
    jregisterMethod header_ "viewport" (\() -> viewport_impl this)
    jregisterMethod header_ "supportsSliderRotation" (\() -> supportsSliderRotation_impl this)
    jregisterMethod header_ "rotateSlider" (\() -> rotateSlider_impl this)
    jregisterMethod header_ "supportsWidthScale" (\() -> supportsWidthScale_impl this)
    jregisterMethod header_ "scaleWidth" (\() -> scaleWidth_impl this)
    jregisterMethod header_ "reflect" (\() -> reflect_impl this)
    jregisterMethod header_ "transform" (\() -> transform_impl this)
    pure this

initFields_ :: GDCameraProjection -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDCameraProjection
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDCameraProjection -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDCameraProjection)
getInstance = do
        jpure ((jget GDCameraProjection.instance_))


install :: GDCameraProjection -> IO (())
install projection = do
        jset GDCameraProjection.instance_ (projection)
        pure ()


prepareSprite :: (JavaObjectClass this_) => this_ -> IndexedAnimation.IndexedAnimation -> IO (())
prepareSprite object_ a1 = jmethod object_ "prepareSprite" (\() -> (prepareSprite_impl (javaCast object_ :: GDCameraProjection))) () a1

prepareSprite_super :: (JavaObjectClass this_) => this_ -> IndexedAnimation.IndexedAnimation -> IO (())
prepareSprite_super object_ a1 = (prepareSprite_impl (javaCast object_ :: GDCameraProjection)) a1

prepareSprite_impl :: GDCameraProjection -> IndexedAnimation.IndexedAnimation -> IO (())
prepareSprite_impl this animation = do
        pure ()


beginOpacity :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Float -> IO (Float)
beginOpacity object_ a1 a2 = jmethod object_ "beginOpacity" (\() -> (beginOpacity_impl (javaCast object_ :: GDCameraProjection))) () a1 a2

beginOpacity_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Float -> IO (Float)
beginOpacity_super object_ a1 a2 = (beginOpacity_impl (javaCast object_ :: GDCameraProjection)) a1 a2

beginOpacity_impl :: GDCameraProjection -> Graphics.Graphics -> Float -> IO (Float)
beginOpacity_impl this graphics !fraction = do
        jpure (1.0)


endOpacity :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Float -> IO (())
endOpacity object_ a1 a2 = jmethod object_ "endOpacity" (\() -> (endOpacity_impl (javaCast object_ :: GDCameraProjection))) () a1 a2

endOpacity_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Float -> IO (())
endOpacity_super object_ a1 a2 = (endOpacity_impl (javaCast object_ :: GDCameraProjection)) a1 a2

endOpacity_impl :: GDCameraProjection -> Graphics.Graphics -> Float -> IO (())
endOpacity_impl this graphics !previous = do
        pure ()


-- throws Exception
textBackdrop :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
textBackdrop object_ a1 a2 = jmethod object_ "textBackdrop" (\() -> (textBackdrop_impl (javaCast object_ :: GDCameraProjection))) () a1 a2

textBackdrop_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
textBackdrop_super object_ a1 a2 = (textBackdrop_impl (javaCast object_ :: GDCameraProjection)) a1 a2

textBackdrop_impl :: GDCameraProjection -> GDGameLayer.GDGameLayer -> String -> IO (())
textBackdrop_impl this layer !resource = do
        pure ()


labelButtons :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
labelButtons object_ a1 = jmethod object_ "labelButtons" (\() -> (labelButtons_impl (javaCast object_ :: GDCameraProjection))) () a1

labelButtons_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
labelButtons_super object_ a1 = (labelButtons_impl (javaCast object_ :: GDCameraProjection)) a1

labelButtons_impl :: GDCameraProjection -> BasicArrayList.BasicArrayList -> IO (())
labelButtons_impl this buttons = do
        pure ()


beginLighting :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (Graphics.Graphics)
beginLighting object_ a1 = jmethod object_ "beginLighting" (\() -> (beginLighting_impl (javaCast object_ :: GDCameraProjection))) () a1

beginLighting_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (Graphics.Graphics)
beginLighting_super object_ a1 = (beginLighting_impl (javaCast object_ :: GDCameraProjection)) a1

beginLighting_impl :: GDCameraProjection -> Graphics.Graphics -> IO (Graphics.Graphics)
beginLighting_impl this graphics = do
        jpure (graphics)


finishLighting :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Graphics.Graphics -> IO (())
finishLighting object_ a1 a2 = jmethod object_ "finishLighting" (\() -> (finishLighting_impl (javaCast object_ :: GDCameraProjection))) () a1 a2

finishLighting_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Graphics.Graphics -> IO (())
finishLighting_super object_ a1 a2 = (finishLighting_impl (javaCast object_ :: GDCameraProjection)) a1 a2

finishLighting_impl :: GDCameraProjection -> Graphics.Graphics -> Graphics.Graphics -> IO (())
finishLighting_impl this screen scene = do
        pure ()


publishFrame :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
publishFrame object_ a1 = jmethod object_ "publishFrame" (\() -> (publishFrame_impl (javaCast object_ :: GDCameraProjection))) () a1

publishFrame_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
publishFrame_super object_ a1 = (publishFrame_impl (javaCast object_ :: GDCameraProjection)) a1

publishFrame_impl :: GDCameraProjection -> Graphics.Graphics -> IO (())
publishFrame_impl this scene = do
        pure ()


readFrame :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> JavaArray (Int) -> Int -> Int -> IO (Bool)
readFrame object_ a1 a2 a3 a4 = jmethod object_ "readFrame" (\() -> (readFrame_impl (javaCast object_ :: GDCameraProjection))) () a1 a2 a3 a4

readFrame_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> JavaArray (Int) -> Int -> Int -> IO (Bool)
readFrame_super object_ a1 a2 a3 a4 = (readFrame_impl (javaCast object_ :: GDCameraProjection)) a1 a2 a3 a4

readFrame_impl :: GDCameraProjection -> Graphics.Graphics -> JavaArray (Int) -> Int -> Int -> IO (Bool)
readFrame_impl this graphics pixels !width !height = do
        jpure (False)


clipViewport :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (Int)
clipViewport object_ a1 a2 a3 a4 a5 = jmethod object_ "clipViewport" (\() -> (clipViewport_impl (javaCast object_ :: GDCameraProjection))) () a1 a2 a3 a4 a5

clipViewport_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (Int)
clipViewport_super object_ a1 a2 a3 a4 a5 = (clipViewport_impl (javaCast object_ :: GDCameraProjection)) a1 a2 a3 a4 a5

clipViewport_impl :: GDCameraProjection -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (Int)
clipViewport_impl this graphics !x !y !width !height = do
        Control.Monad.void (Graphics.clipRect graphics x y width height)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


restoreViewport :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
restoreViewport object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "restoreViewport" (\() -> (restoreViewport_impl (javaCast object_ :: GDCameraProjection))) () a1 a2 a3 a4 a5 a6

restoreViewport_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
restoreViewport_super object_ a1 a2 a3 a4 a5 a6 = (restoreViewport_impl (javaCast object_ :: GDCameraProjection)) a1 a2 a3 a4 a5 a6

restoreViewport_impl :: GDCameraProjection -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
restoreViewport_impl this graphics !saved !x !y !width !height = do
        Control.Monad.void (Graphics.setClip graphics x y width height)
        pure ()


viewport :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Float -> Float -> IO (Bool)
viewport object_ a1 a2 a3 a4 a5 = jmethod object_ "viewport" (\() -> (viewport_impl (javaCast object_ :: GDCameraProjection))) () a1 a2 a3 a4 a5

viewport_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Float -> Float -> IO (Bool)
viewport_super object_ a1 a2 a3 a4 a5 = (viewport_impl (javaCast object_ :: GDCameraProjection)) a1 a2 a3 a4 a5

viewport_impl :: GDCameraProjection -> Graphics.Graphics -> Int -> Int -> Float -> Float -> IO (Bool)
viewport_impl this graphics !x !y !scaleX !scaleY = do
        jpure (False)


supportsSliderRotation :: (JavaObjectClass this_) => this_ -> IO (Bool)
supportsSliderRotation object_ = jmethod object_ "supportsSliderRotation" (\() -> (supportsSliderRotation_impl (javaCast object_ :: GDCameraProjection))) ()

supportsSliderRotation_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
supportsSliderRotation_super object_ = (supportsSliderRotation_impl (javaCast object_ :: GDCameraProjection))

supportsSliderRotation_impl :: GDCameraProjection -> IO (Bool)
supportsSliderRotation_impl this = do
        jpure (False)


rotateSlider :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> Int -> Int -> Int -> IO (())
rotateSlider object_ a1 a2 a3 a4 a5 = jmethod object_ "rotateSlider" (\() -> (rotateSlider_impl (javaCast object_ :: GDCameraProjection))) () a1 a2 a3 a4 a5

rotateSlider_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> Int -> Int -> Int -> IO (())
rotateSlider_super object_ a1 a2 a3 a4 a5 = (rotateSlider_impl (javaCast object_ :: GDCameraProjection)) a1 a2 a3 a4 a5

rotateSlider_impl :: GDCameraProjection -> Graphics.Graphics -> Double -> Int -> Int -> Int -> IO (())
rotateSlider_impl this graphics !zoom !angle !centerX !centerY = do
        pure ()


supportsWidthScale :: (JavaObjectClass this_) => this_ -> IO (Bool)
supportsWidthScale object_ = jmethod object_ "supportsWidthScale" (\() -> (supportsWidthScale_impl (javaCast object_ :: GDCameraProjection))) ()

supportsWidthScale_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
supportsWidthScale_super object_ = (supportsWidthScale_impl (javaCast object_ :: GDCameraProjection))

supportsWidthScale_impl :: GDCameraProjection -> IO (Bool)
supportsWidthScale_impl this = do
        jpure (False)


scaleWidth :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Float -> Int -> IO (Graphics.Graphics)
scaleWidth object_ a1 a2 a3 = jmethod object_ "scaleWidth" (\() -> (scaleWidth_impl (javaCast object_ :: GDCameraProjection))) () a1 a2 a3

scaleWidth_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Float -> Int -> IO (Graphics.Graphics)
scaleWidth_super object_ a1 a2 a3 = (scaleWidth_impl (javaCast object_ :: GDCameraProjection)) a1 a2 a3

scaleWidth_impl :: GDCameraProjection -> Graphics.Graphics -> Float -> Int -> IO (Graphics.Graphics)
scaleWidth_impl this graphics !widthScale !originX = do
        jpure (graphics)


reflect :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> Int -> Int -> IO (())
reflect object_ a1 a2 a3 a4 = jmethod object_ "reflect" (\() -> (reflect_impl (javaCast object_ :: GDCameraProjection))) () a1 a2 a3 a4

reflect_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> Int -> Int -> IO (())
reflect_super object_ a1 a2 a3 a4 = (reflect_impl (javaCast object_ :: GDCameraProjection)) a1 a2 a3 a4

reflect_impl :: GDCameraProjection -> Graphics.Graphics -> Double -> Int -> Int -> IO (())
reflect_impl this graphics !zoom !y !height = do
        Control.Monad.void (GDCameraProjection.transform this graphics (zoom))
        pure ()


transform :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> IO (())
transform object_ a1 a2 = jmethod object_ "transform" (\() -> (transform_impl (javaCast object_ :: GDCameraProjection))) () a1 a2

transform_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Double -> IO (())
transform_super object_ a1 a2 = (transform_impl (javaCast object_ :: GDCameraProjection)) a1 a2

transform_impl :: GDCameraProjection -> Graphics.Graphics -> Double -> IO (())
transform_impl this graphics !zoom = do
        pure ()


