{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDStrokeSurface where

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
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics

default (Int, Int64, Double)

data GDStrokeSurface = GDStrokeSurface
    { header_ :: JavaHeader
    , stride :: IORef (Int)
    , rows :: IORef (Int)
    , pixels :: IORef (JavaArray (Int))
    , leftField :: IORef (Int)
    , topField :: IORef (Int)
    , right :: IORef (Int)
    , bottom :: IORef (Int)
    , color :: IORef (Int)
    }

instance JavaNull GDStrokeSurface where
    javaNull = javaNullRecord "GDStrokeSurface"

instance JavaEquals GDStrokeSurface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDStrokeSurface where
    (==) = jrecordEquals

instance JavaObjectClass GDStrokeSurface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDStrokeSurface"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "stride" GDStrokeSurface a where
    jfieldOf object = object.stride

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "rows" GDStrokeSurface a where
    jfieldOf object = object.rows

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDStrokeSurface a where
    jfieldOf object = object.pixels

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "leftField" GDStrokeSurface a where
    jfieldOf object = object.leftField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "topField" GDStrokeSurface a where
    jfieldOf object = object.topField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "right" GDStrokeSurface a where
    jfieldOf object = object.right

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "bottom" GDStrokeSurface a where
    jfieldOf object = object.bottom

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "color" GDStrokeSurface a where
    jfieldOf object = object.color

eMPTY :: GDStrokeSurface
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_2 0 0))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDStrokeSurface
newRecord_ = do
    header_ <- newJavaHeader
    stride <- newIORef 0
    rows <- newIORef 0
    pixels <- newIORef javaNull
    leftField <- newIORef 0
    topField <- newIORef 0
    right <- newIORef 0
    bottom <- newIORef 0
    color <- newIORef 0
    let this = GDStrokeSurface header_ stride rows pixels leftField topField right bottom color
    jregisterLevel header_ this
    jregisterMethod header_ "width" (\() -> width_impl this)
    jregisterMethod header_ "height" (\() -> height_impl this)
    jregisterMethod header_ "left" (\() -> left_impl this)
    jregisterMethod header_ "top" (\() -> top_impl this)
    jregisterMethod header_ "setColor" (\() -> setColor_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "stroke" (\() -> stroke_impl this)
    jregisterMethod header_ "pixel" (\() -> pixel_impl this)
    jregisterMethod header_ "snapshot" (\() -> snapshot_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDStrokeSurface -> IO ()
initFields_ this = do
    jset this.color ((0xff000000 - 0x100000000))
    pure ()

new_2 :: Int -> Int -> IO GDStrokeSurface
new_2 width height = do
    this <- newRecord_
    init_2 this width height
    pure this

init_2 :: GDStrokeSurface -> Int -> Int -> IO ()
init_2 this width height = do
        initFields_ this
        jset (this).stride (width)
        jset (this).rows (height)
        jset (this).pixels ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
        jset (this).leftField (width)
        jset (this).topField (height)
        pure ()


width :: (JavaObjectClass this_) => this_ -> IO (Int)
width object_ = jmethod object_ "width" (\() -> (width_impl (javaCast object_ :: GDStrokeSurface))) ()

width_super :: (JavaObjectClass this_) => this_ -> IO (Int)
width_super object_ = (width_impl (javaCast object_ :: GDStrokeSurface))

width_impl :: GDStrokeSurface -> IO (Int)
width_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (0) (jint ((jget (this).right) - (jget (this).leftField))))) :: Int32) :: Int))


height :: (JavaObjectClass this_) => this_ -> IO (Int)
height object_ = jmethod object_ "height" (\() -> (height_impl (javaCast object_ :: GDStrokeSurface))) ()

height_super :: (JavaObjectClass this_) => this_ -> IO (Int)
height_super object_ = (height_impl (javaCast object_ :: GDStrokeSurface))

height_impl :: GDStrokeSurface -> IO (Int)
height_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (0) (jint ((jget (this).bottom) - (jget (this).topField))))) :: Int32) :: Int))


left :: (JavaObjectClass this_) => this_ -> IO (Int)
left object_ = jmethod object_ "left" (\() -> (left_impl (javaCast object_ :: GDStrokeSurface))) ()

left_super :: (JavaObjectClass this_) => this_ -> IO (Int)
left_super object_ = (left_impl (javaCast object_ :: GDStrokeSurface))

left_impl :: GDStrokeSurface -> IO (Int)
left_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).leftField)) :: Int32) :: Int))


top :: (JavaObjectClass this_) => this_ -> IO (Int)
top object_ = jmethod object_ "top" (\() -> (top_impl (javaCast object_ :: GDStrokeSurface))) ()

top_super :: (JavaObjectClass this_) => this_ -> IO (Int)
top_super object_ = (top_impl (javaCast object_ :: GDStrokeSurface))

top_impl :: GDStrokeSurface -> IO (Int)
top_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).topField)) :: Int32) :: Int))


setColor :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setColor object_ a1 = jmethod object_ "setColor" (\() -> (setColor_impl (javaCast object_ :: GDStrokeSurface))) () a1

setColor_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setColor_super object_ a1 = (setColor_impl (javaCast object_ :: GDStrokeSurface)) a1

setColor_impl :: GDStrokeSurface -> Int -> IO (())
setColor_impl this !rgb = do
        when (this /= GDStrokeSurface.eMPTY) $ do
            jset (this).color (((0xff000000 - 0x100000000) Data.Bits..|. rgb))
        pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDStrokeSurface))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDStrokeSurface))

clear_impl :: GDStrokeSurface -> IO (())
clear_impl this = do
    javaCatchReturn $ do
        (GDStrokeSurface.width this) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn (())
        forM_ [(jget (this).topField) .. (jget (this).bottom) - 1] $ \y -> javaIteration (pure ()) $ do
            Control.Monad.void (Arrays.fill (jget (this).pixels) (jint ((jint (y * (jget (this).stride))) + (jget (this).leftField))) (jint ((jint (y * (jget (this).stride))) + (jget (this).right))) 0)
        jset (this).leftField ((jget (this).stride))
        jset (this).right (0)
        jset (this).topField ((jget (this).rows))
        jset (this).bottom (0)
    pure ()


stroke :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> IO (())
stroke object_ a1 a2 a3 a4 a5 = jmethod object_ "stroke" (\() -> (stroke_impl (javaCast object_ :: GDStrokeSurface))) () a1 a2 a3 a4 a5

stroke_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> IO (())
stroke_super object_ a1 a2 a3 a4 a5 = (stroke_impl (javaCast object_ :: GDStrokeSurface)) a1 a2 a3 a4 a5

stroke_impl :: GDStrokeSurface -> Double -> Double -> Double -> Double -> Double -> IO (())
stroke_impl this !x1 !y1 !x2 !y2 !diameter = do
    javaCatchReturn $ do
        when ((diameter <= ((0 :: Double))) || (this == GDStrokeSurface.eMPTY)) $ do
            javaReturn (())
        radius <- jpure ((jmax (0.5) (diameter / ((2 :: Double)))))
        minX <- jpure ((jmax (0) (jd2i (Prelude.fromIntegral (Prelude.floor ((jmin (x1) (x2)) - radius) :: Integer) :: Double))))
        minY <- jpure ((jmax (0) (jd2i (Prelude.fromIntegral (Prelude.floor ((jmin (y1) (y2)) - radius) :: Integer) :: Double))))
        hoisted_N67533 <- jpure ((jget (this).stride))
        maxX <- jpure ((jmin (jint (hoisted_N67533 - 1)) (jd2i (Prelude.fromIntegral (Prelude.ceiling ((jmax (x1) (x2)) + radius) :: Integer) :: Double))))
        hoisted_N67691 <- jpure ((jget (this).rows))
        maxY <- jpure ((jmin (jint (hoisted_N67691 - 1)) (jd2i (Prelude.fromIntegral (Prelude.ceiling ((jmax (y1) (y2)) + radius) :: Integer) :: Double))))
        dx <- jpure ((x2 - x1))
        dy <- jpure ((y2 - y1))
        squared <- jpure (((dx * dx) + (dy * dy)))
        forM_ [minY .. maxY] $ \y -> javaIteration (pure ()) $ do
            forM_ [minX .. maxX] $ \x -> javaIteration (pure ()) $ do
                t <- jpure ((if (squared == ((0 :: Double))) then (0 :: Double) else (jmax (0 :: Double) (jmin (1 :: Double) ((((((((Prelude.fromIntegral x)) - x1)) * dx) + (((((Prelude.fromIntegral y)) - y1)) * dy))) / squared)))))
                rx <- jpure (((((Prelude.fromIntegral x)) - x1) - (t * dx)))
                ry <- jpure (((((Prelude.fromIntegral y)) - y1) - (t * dy)))
                when (((rx * rx) + (ry * ry)) <= (radius * radius)) $ do
                    jsetIndex ((jget (this).pixels)) ((jint ((jint (y * (jget (this).stride))) + x))) ((jget (this).color))
                    jset (this).leftField ((jmin (jget (this).leftField) (x)))
                    jset (this).topField ((jmin (jget (this).topField) (y)))
                    jset (this).right ((jmax (jget (this).right) (jint (x + 1))))
                    jset (this).bottom ((jmax (jget (this).bottom) (jint (y + 1))))
    pure ()


pixel :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
pixel object_ a1 a2 = jmethod object_ "pixel" (\() -> (pixel_impl (javaCast object_ :: GDStrokeSurface))) () a1 a2

pixel_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
pixel_super object_ a1 a2 = (pixel_impl (javaCast object_ :: GDStrokeSurface)) a1 a2

pixel_impl :: GDStrokeSurface -> Int -> Int -> IO (Int)
pixel_impl this !x !y = do
    javaCatchReturn $ do
        when ((((x < (jget (this).leftField)) || (x >= (jget (this).right))) || (y < (jget (this).topField))) || (y >= (jget (this).bottom))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jindex ((jget (this).pixels)) ((jint ((jint (y * (jget (this).stride))) + x))))) :: Int32) :: Int))


snapshot :: (JavaObjectClass this_) => this_ -> IO (GDStrokeSurface)
snapshot object_ = jmethod object_ "snapshot" (\() -> (snapshot_impl (javaCast object_ :: GDStrokeSurface))) ()

snapshot_super :: (JavaObjectClass this_) => this_ -> IO (GDStrokeSurface)
snapshot_super object_ = (snapshot_impl (javaCast object_ :: GDStrokeSurface))

snapshot_impl :: GDStrokeSurface -> IO (GDStrokeSurface)
snapshot_impl this = do
    javaCatchReturn $ do
        (GDStrokeSurface.width this) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn (GDStrokeSurface.eMPTY)
        hoisted_N69610 <- (GDStrokeSurface.width this)
        hoisted_N69624 <- (GDStrokeSurface.height this)
        image <- (new_2 (hoisted_N69610) (hoisted_N69624))
        jset (image).leftField (0)
        jset (image).topField (0)
        jset (image).right ((jget (image).stride))
        jset (image).bottom ((jget (image).rows))
        forM_ [0 .. (jget (image).rows) - 1] $ \row -> javaIteration (pure ()) $ do
            Control.Monad.void (jarraycopy (jget (this).pixels) (jint ((jint (((jint (row + (jget (this).topField)))) * (jget (this).stride))) + (jget (this).leftField))) (jget (image).pixels) (jint (row * (jget (image).stride))) (jget (image).stride))
        jpure (image)


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDStrokeSurface))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDStrokeSurface)) a1 a2 a3

paint_impl :: GDStrokeSurface -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
        when (((jio (GDStrokeSurface.width this)) > 0) && ((jio (GDStrokeSurface.height this)) > 0)) $ do
            hoisted_N70239 <- jpure ((jget (this).pixels))
            hoisted_N70265 <- jpure ((jget (this).topField))
            hoisted_N70280 <- jpure ((jget (this).stride))
            hoisted_N70296 <- jpure ((jget (this).leftField))
            hoisted_N70312 <- jpure ((jget (this).stride))
            hoisted_N70341 <- jpure ((jget (this).leftField))
            hoisted_N70371 <- jpure ((jget (this).topField))
            hoisted_N70387 <- (GDStrokeSurface.width this)
            hoisted_N70401 <- (GDStrokeSurface.height this)
            Control.Monad.void (Graphics.drawRGB graphics hoisted_N70239 (jint ((jint (hoisted_N70265 * hoisted_N70280)) + hoisted_N70296)) hoisted_N70312 (jint (x + hoisted_N70341)) (jint (y + hoisted_N70371)) (hoisted_N70387) (hoisted_N70401) True)
        pure ()


