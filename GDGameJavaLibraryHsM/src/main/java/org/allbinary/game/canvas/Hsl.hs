{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Hsl where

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
import qualified HashMap -- java.util.HashMap
import qualified Image -- javax.microedition.lcdui.Image
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage

default (Int, Int64, Double)

data Hsl = Hsl
    { header_ :: JavaHeader
    , hue :: IORef (Double)
    , saturation :: IORef (Double)
    , lightness :: IORef (Double)
    }

instance JavaNull Hsl where
    javaNull = javaNullRecord "Hsl"

instance JavaEquals Hsl where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Hsl where
    (==) = jrecordEquals

instance JavaObjectClass Hsl where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Hsl"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "hue" Hsl a where
    jfieldOf object = object.hue

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "saturation" Hsl a where
    jfieldOf object = object.saturation

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "lightness" Hsl a where
    jfieldOf object = object.lightness

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Hsl
newRecord_ = do
    header_ <- newJavaHeader
    hue <- newIORef 0.0
    saturation <- newIORef 0.0
    lightness <- newIORef 0.0
    let this = Hsl header_ hue saturation lightness
    jregisterLevel header_ this
    jregisterMethod header_ "set" (\() -> set_impl this)
    pure this

initFields_ :: Hsl -> IO ()
initFields_ this = do
    pure ()

new_1 :: Int -> IO Hsl
new_1 color = do
    this <- newRecord_
    init_1 this color
    pure this

init_1 :: Hsl -> Int -> IO ()
init_1 this color = do
        initFields_ this
        Control.Monad.void (Hsl.set this color)
        pure ()


set :: (JavaObjectClass this_) => this_ -> Int -> IO (())
set object_ a1 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: Hsl))) () a1

set_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
set_super object_ a1 = (set_impl (javaCast object_ :: Hsl)) a1

set_impl :: Hsl -> Int -> IO (())
set_impl this !color = do
        r <- jpure ((((Prelude.fromIntegral (((jishr color 16) Data.Bits..&. 255)))) / 255.0))
        g <- jpure ((((Prelude.fromIntegral (((jishr color 8) Data.Bits..&. 255)))) / 255.0))
        b <- jpure ((((Prelude.fromIntegral ((color Data.Bits..&. 255)))) / 255.0))
        high <- jpure ((jmax (r) (jmax (g) (b))))
        low <- jpure ((jmin (r) (jmin (g) (b))))
        range <- jpure ((high - low))
        jset (this).lightness ((((high + low)) / ((2 :: Double))))
        if (range == ((0 :: Double))) then do
            jset (this).hue ((0 :: Double))
            jset (this).saturation ((0 :: Double))
        else do
            jset (this).saturation ((range / ((if ((jget (this).lightness) > 0.5) then ((((2 :: Double)) - high) - low) else (high + low)))))
            if (high == r) then do
                jset (this).hue (((((g - b)) / range) + ((Prelude.fromIntegral ((if (g < b) then 6 else 0))))))
            else if (high == g) then do
                jset (this).hue (((((b - r)) / range) + ((2 :: Double))))
            else do
                jset (this).hue (((((r - g)) / range) + ((4 :: Double))))
            jset (this).hue (((jget (this).hue) / 6.0))
        pure ()


