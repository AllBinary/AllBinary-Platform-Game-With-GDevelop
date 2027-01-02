{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Range where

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
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data Range = Range
    { header_ :: JavaHeader
    , min :: IORef (Double)
    , max :: IORef (Double)
    , step :: IORef (Double)
    , value :: IORef (Double)
    , percent :: IORef (Int)
    }

instance JavaNull Range where
    javaNull = javaNullRecord "Range"

instance JavaEquals Range where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Range where
    (==) = jrecordEquals

instance JavaObjectClass Range where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Range"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "min" Range a where
    jfieldOf object = object.min

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "max" Range a where
    jfieldOf object = object.max

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "step" Range a where
    jfieldOf object = object.step

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "value" Range a where
    jfieldOf object = object.value

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "percent" Range a where
    jfieldOf object = object.percent

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Range
newRecord_ = do
    header_ <- newJavaHeader
    min <- newIORef 0.0
    max <- newIORef 0.0
    step <- newIORef 0.0
    value <- newIORef 0.0
    percent <- newIORef 0
    let this = Range header_ min max step value percent
    jregisterLevel header_ this
    jregisterMethod header_ "assign" (\() -> assign_impl this)
    pure this

initFields_ :: Range -> IO ()
initFields_ this = do
    pure ()

new_3 :: Double -> Double -> Double -> IO Range
new_3 min max step = do
    this <- newRecord_
    init_3 this min max step
    pure this

init_3 :: Range -> Double -> Double -> Double -> IO ()
init_3 this min max step = do
        initFields_ this
        jset (this).min (min)
        jset (this).max (max)
        jset (this).step (step)
        pure ()


assign :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
assign object_ a1 a2 = jmethod object_ "assign" (\() -> (assign_impl (javaCast object_ :: Range))) () a1 a2

assign_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
assign_super object_ a1 a2 = (assign_impl (javaCast object_ :: Range)) a1 a2

assign_impl :: Range -> GDGameLayer.GDGameLayer -> Double -> IO (())
assign_impl this layer !input = do
        hoisted_N65987 <- jpure ((jget (this).step))
        normalized <- jpure ((if (hoisted_N65987 > ((0 :: Double))) then ((jget (this).min) + (((Prelude.fromIntegral (jroundd (((input - (jget (this).min))) / (jget (this).step))))) * (jget (this).step))) else input))
        hoisted_N66197 <- jpure ((jget (this).min))
        jset (this).value ((jmax (hoisted_N66197) (jmin (jget (this).max) (normalized))))
        hoisted_N66289 <- jpure ((jget (this).max))
        hoisted_N66303 <- jpure ((jget (this).min))
        jset (this).percent ((if (hoisted_N66289 > hoisted_N66303) then (jint (Prelude.fromIntegral (jroundd (((((jget (this).value) - (jget (this).min))) * ((100 :: Double))) / (((jget (this).max) - (jget (this).min))))))) else 0))
        Control.Monad.void (GDGameLayer.setValue layer (jget (this).percent))
        pure ()


