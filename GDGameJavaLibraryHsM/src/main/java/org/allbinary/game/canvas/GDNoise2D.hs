{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDNoise2D where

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
import qualified Random -- java.util.Random

default (Int, Int64, Double)

data GDNoise2D = GDNoise2D
    { header_ :: JavaHeader
    , permutation :: IORef (JavaArray (Int))
    , seedField :: IORef (Int)
    }

instance JavaNull GDNoise2D where
    javaNull = javaNullRecord "GDNoise2D"

instance JavaEquals GDNoise2D where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDNoise2D where
    (==) = jrecordEquals

instance JavaObjectClass GDNoise2D where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDNoise2D"

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "permutation" GDNoise2D a where
    jfieldOf object = object.permutation

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "seedField" GDNoise2D a where
    jfieldOf object = object.seedField

sKEW :: Double
sKEW = ((((Prelude.sqrt (3 :: Double)) - ((1 :: Double)))) / ((2 :: Double)))

uNSKEW :: Double
uNSKEW = (((((3 :: Double)) - (Prelude.sqrt (3 :: Double)))) / ((6 :: Double)))

x :: JavaArray (Int)
x = (jarrayFromList [1, (Prelude.negate 1), 1, (Prelude.negate 1), 1, (Prelude.negate 1), 1, (Prelude.negate 1), 0, 0, 0, 0] :: JavaArray Int)

y :: JavaArray (Int)
y = (jarrayFromList [1, 1, (Prelude.negate 1), (Prelude.negate 1), 0, 0, 0, 0, 1, (Prelude.negate 1), 1, (Prelude.negate 1)] :: JavaArray Int)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDNoise2D
newRecord_ = do
    header_ <- newJavaHeader
    permutation <- newIORef javaNull
    seedField <- newIORef 0
    let this = GDNoise2D header_ permutation seedField
    jregisterLevel header_ this
    jregisterMethod header_ "seed" (\() -> seed_impl this)
    jregisterMethod header_ "setSeed" (\() -> setSeed_impl this)
    jregisterMethod header_ "contribution" (\() -> contribution_impl this)
    jregisterMethod header_ "value" (\() -> value_impl this)
    pure this

initFields_ :: GDNoise2D -> IO ()
initFields_ this = do
    jset this.permutation ((jnewArray (256) 0 :: JavaArray (Int)))
    pure ()

new_ :: IO GDNoise2D
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDNoise2D -> IO ()
init_ this = do
        initFields_ this
        Control.Monad.void (GDNoise2D.setSeed this 0)
        pure ()


seed :: (JavaObjectClass this_) => this_ -> IO (Int)
seed object_ = jmethod object_ "seed" (\() -> (seed_impl (javaCast object_ :: GDNoise2D))) ()

seed_super :: (JavaObjectClass this_) => this_ -> IO (Int)
seed_super object_ = (seed_impl (javaCast object_ :: GDNoise2D))

seed_impl :: GDNoise2D -> IO (Int)
seed_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).seedField)) :: Int32) :: Int))


setSeed :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setSeed object_ a1 = jmethod object_ "setSeed" (\() -> (setSeed_impl (javaCast object_ :: GDNoise2D))) () a1

setSeed_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setSeed_super object_ a1 = (setSeed_impl (javaCast object_ :: GDNoise2D)) a1

setSeed_impl :: GDNoise2D -> Int -> IO (())
setSeed_impl this !seed = do
        jset (this).seedField (seed)
        random <- (Random.new_1 (Prelude.fromIntegral seed))
        forM_ [0 .. (jlength (jget (this).permutation)) - 1] $ \i -> javaIteration (pure ()) $ do
            j <- (Random.nextInt random (jint (i + 1)))
            jsetIndex ((jget (this).permutation)) (i) ((jindex ((jget (this).permutation)) (j)))
            jsetIndex ((jget (this).permutation)) (j) (i)
        pure ()


contribution :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> Double -> IO (Double)
contribution object_ a1 a2 a3 a4 = jmethod object_ "contribution" (\() -> (contribution_impl (javaCast object_ :: GDNoise2D))) () a1 a2 a3 a4

contribution_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> Double -> IO (Double)
contribution_super object_ a1 a2 a3 a4 = (contribution_impl (javaCast object_ :: GDNoise2D)) a1 a2 a3 a4

contribution_impl :: GDNoise2D -> Int -> Int -> Double -> Double -> IO (Double)
contribution_impl this !i !j !x_Local !y_Local = do
    javaCatchReturn $ do
        weight <- jpure (((0.5 - (x_Local * x_Local)) - (y_Local * y_Local)))
        when (weight <= ((0 :: Double))) $ do
            javaReturn ((0 :: Double) :: Double)
        gradient <- jpure ((jirem (jindex ((jget (this).permutation)) ((((jint (i + (jindex ((jget (this).permutation)) ((j Data.Bits..&. 255)))))) Data.Bits..&. 255))) (jlength GDNoise2D.x)))
        square <- jpure ((weight * weight))
        jpure (((square * square) * (((x_Local * ((Prelude.fromIntegral (jindex GDNoise2D.x (gradient))))) + (y_Local * ((Prelude.fromIntegral (jindex GDNoise2D.y (gradient)))))))))


value :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
value object_ a1 a2 = jmethod object_ "value" (\() -> (value_impl (javaCast object_ :: GDNoise2D))) () a1 a2

value_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
value_super object_ a1 a2 = (value_impl (javaCast object_ :: GDNoise2D)) a1 a2

value_impl :: GDNoise2D -> Double -> Double -> IO (Double)
value_impl this !x_Local !y_Local = do
        skew <- jpure ((((x_Local + y_Local)) * GDNoise2D.sKEW))
        i <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor (x_Local + skew) :: Integer) :: Double)))
        j <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor (y_Local + skew) :: Integer) :: Double)))
        unskew <- jpure ((((Prelude.fromIntegral ((jint (i + j))))) * GDNoise2D.uNSKEW))
        a <- jpure (((x_Local - ((Prelude.fromIntegral i))) + unskew))
        b <- jpure (((y_Local - ((Prelude.fromIntegral j))) + unskew))
        stepX <- jpure ((if (a > b) then 1 else 0))
        stepY <- jpure ((jint (1 - stepX)))
        far <- jpure (((((2 :: Double)) * GDNoise2D.uNSKEW) - ((1 :: Double))))
        hoisted_N68038 <- (GDNoise2D.contribution this i j (a) (b))
        hoisted_N68101 <- (GDNoise2D.contribution this (jint (i + stepX)) (jint (j + stepY)) ((a - ((Prelude.fromIntegral stepX))) + GDNoise2D.uNSKEW) ((b - ((Prelude.fromIntegral stepY))) + GDNoise2D.uNSKEW))
        hoisted_N68285 <- (GDNoise2D.contribution this (jint (i + 1)) (jint (j + 1)) (a + far) (b + far))
        total <- jpure (((hoisted_N68038 + hoisted_N68101) + hoisted_N68285))
        jpure ((jmax (Prelude.negate 1.0) (jmin (1.0) (((70 :: Double)) * total))))


