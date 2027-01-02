{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Rule where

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
import qualified Hsl -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified Image -- javax.microedition.lcdui.Image
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage

default (Int, Int64, Double)

data Rule = Rule
    { header_ :: JavaHeader
    , from :: IORef (Hsl.Hsl)
    , to :: IORef (Hsl.Hsl)
    , hueScope :: IORef (Double)
    , saturationScope :: IORef (Double)
    , lightnessScope :: IORef (Double)
    }

instance JavaNull Rule where
    javaNull = javaNullRecord "Rule"

instance JavaEquals Rule where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Rule where
    (==) = jrecordEquals

instance JavaObjectClass Rule where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Rule"

instance (a ~ (Hsl.Hsl)) => JavaFieldOf.JFieldOf "from" Rule a where
    jfieldOf object = object.from

instance (a ~ (Hsl.Hsl)) => JavaFieldOf.JFieldOf "to" Rule a where
    jfieldOf object = object.to

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "hueScope" Rule a where
    jfieldOf object = object.hueScope

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "saturationScope" Rule a where
    jfieldOf object = object.saturationScope

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "lightnessScope" Rule a where
    jfieldOf object = object.lightnessScope

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Rule
newRecord_ = do
    header_ <- newJavaHeader
    from <- newIORef javaNull
    to <- newIORef javaNull
    hueScope <- newIORef 0.0
    saturationScope <- newIORef 0.0
    lightnessScope <- newIORef 0.0
    let this = Rule header_ from to hueScope saturationScope lightnessScope
    jregisterLevel header_ this
    jregisterMethod header_ "matches" (\() -> matches_impl this)
    jregisterMethod header_ "rgb" (\() -> rgb_impl this)
    pure this

initFields_ :: Rule -> IO ()
initFields_ this = do
    pure ()

new_5 :: Int -> Int -> Double -> Double -> Double -> IO Rule
new_5 from to hue saturation lightness = do
    this <- newRecord_
    init_5 this from to hue saturation lightness
    pure this

init_5 :: Rule -> Int -> Int -> Double -> Double -> Double -> IO ()
init_5 this from to hue saturation lightness = do
        initFields_ this
        assignedValue <- (Hsl.new_1 from)
        jset (this).from (assignedValue)
        assignedValue <- (Hsl.new_1 to)
        jset (this).to (assignedValue)
        jset (this).hueScope ((jmax (0 :: Double) (hue / ((360 :: Double)))))
        jset (this).saturationScope ((jmax (0 :: Double) (saturation / ((100 :: Double)))))
        jset (this).lightnessScope ((jmax (0 :: Double) (lightness / ((100 :: Double)))))
        pure ()


clamp :: Double -> IO (Double)
clamp !value = do
        jpure ((jmax (0 :: Double) (jmin (1 :: Double) (value))))


wrap :: Double -> IO (Double)
wrap !value = do
        jpure ((value - (Prelude.fromIntegral (Prelude.floor value :: Integer) :: Double)))


matches :: (JavaObjectClass this_) => this_ -> Hsl.Hsl -> IO (Bool)
matches object_ a1 = jmethod object_ "matches" (\() -> (matches_impl (javaCast object_ :: Rule))) () a1

matches_super :: (JavaObjectClass this_) => this_ -> Hsl.Hsl -> IO (Bool)
matches_super object_ a1 = (matches_impl (javaCast object_ :: Rule)) a1

matches_impl :: Rule -> Hsl.Hsl -> IO (Bool)
matches_impl this pixel = do
        hoisted_N66534 <- (Rule.wrap (((jget (pixel).hue) - (jget ((jget (this).from)).hue)) + 0.5))
        difference <- jpure ((hoisted_N66534 - 0.5))
        hoisted_N66659 <- jpure ((jget (this).hueScope))
        jpure ((((((hoisted_N66659 >= 0.5) || ((Prelude.abs difference) <= (jget (this).hueScope)))) && ((Prelude.abs ((jget (pixel).saturation) - (jget ((jget (this).from)).saturation))) <= (jget (this).saturationScope))) && ((Prelude.abs ((jget (pixel).lightness) - (jget ((jget (this).from)).lightness))) <= (jget (this).lightnessScope))))


rgb :: (JavaObjectClass this_) => this_ -> Hsl.Hsl -> IO (Int)
rgb object_ a1 = jmethod object_ "rgb" (\() -> (rgb_impl (javaCast object_ :: Rule))) () a1

rgb_super :: (JavaObjectClass this_) => this_ -> Hsl.Hsl -> IO (Int)
rgb_super object_ a1 = (rgb_impl (javaCast object_ :: Rule)) a1

rgb_impl :: Rule -> Hsl.Hsl -> IO (Int)
rgb_impl this pixel = do
        hoisted_N67005 <- jpure ((jget (pixel).saturation))
        hue <- jpure ((((360 :: Double)) * ((if (hoisted_N67005 == ((0 :: Double))) then (jget ((jget (this).to)).hue) else (jio (Rule.wrap (((jget (pixel).hue) - (jget ((jget (this).from)).hue)) + (jget ((jget (this).to)).hue))))))))
        hoisted_N67202 <- jpure ((jget (pixel).lightness))
        saturation <- jpure ((if (hoisted_N67202 > 0.999) then (jget ((jget (this).to)).saturation) else (jio (Rule.clamp (((jget (pixel).saturation) + (jget ((jget (this).to)).saturation)) - (jget ((jget (this).from)).saturation))))))
        lightness <- (Rule.clamp (((jget (pixel).lightness) + (jget ((jget (this).to)).lightness)) - (jget ((jget (this).from)).lightness)))
        hoisted_N67510 <- (GDInstructionOperands.channel (hue) (saturation) (lightness) 0)
        hoisted_N67588 <- (GDInstructionOperands.channel (hue) (saturation) (lightness) 8)
        hoisted_N67662 <- (GDInstructionOperands.channel (hue) (saturation) (lightness) 4)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((((jishl hoisted_N67510 16) Data.Bits..|. (jishl hoisted_N67588 8)) Data.Bits..|. hoisted_N67662)) :: Int32) :: Int))


