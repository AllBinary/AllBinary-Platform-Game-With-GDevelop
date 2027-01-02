{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module Light where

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
import qualified GDLightMap -- same package or java.lang
import qualified GDWorldImage -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data Light = Light
    { header_ :: JavaHeader
    , layer :: IORef (GDGameLayer.GDGameLayer)
    , textured :: IORef (Bool)
    , radius :: IORef (Int)
    , tint :: IORef (JavaArray (Int))
    , ray :: IORef (JavaArray (Int16))
    , reach :: IORef (JavaArray (Double))
    , dx :: IORef (JavaArray (Double))
    , dy :: IORef (JavaArray (Double))
    }

instance JavaNull Light where
    javaNull = javaNullRecord "Light"

instance JavaEquals Light where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Light where
    (==) = jrecordEquals

instance JavaObjectClass Light where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.Light"

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "layer" Light a where
    jfieldOf object = object.layer

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "textured" Light a where
    jfieldOf object = object.textured

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "radius" Light a where
    jfieldOf object = object.radius

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "tint" Light a where
    jfieldOf object = object.tint

instance (a ~ (JavaArray (Int16))) => JavaFieldOf.JFieldOf "ray" Light a where
    jfieldOf object = object.ray

instance (a ~ (JavaArray (Double))) => JavaFieldOf.JFieldOf "reach" Light a where
    jfieldOf object = object.reach

instance (a ~ (JavaArray (Double))) => JavaFieldOf.JFieldOf "dx" Light a where
    jfieldOf object = object.dx

instance (a ~ (JavaArray (Double))) => JavaFieldOf.JFieldOf "dy" Light a where
    jfieldOf object = object.dy

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Light
newRecord_ = do
    header_ <- newJavaHeader
    layer <- newIORef javaNull
    textured <- newIORef False
    radius <- newIORef 0
    tint <- newIORef javaNull
    ray <- newIORef javaNull
    reach <- newIORef javaNull
    dx <- newIORef javaNull
    dy <- newIORef javaNull
    let this = Light header_ layer textured radius tint ray reach dx dy
    jregisterLevel header_ this
    jregisterMethod header_ "shadow" (\() -> shadow_impl this)
    pure this

initFields_ :: Light -> IO ()
initFields_ this = do
    jset this.reach ((jnewArray (GDLightMap.rAYS) 0.0 :: JavaArray (Double)))
    jset this.dx ((jnewArray (GDLightMap.rAYS) 0.0 :: JavaArray (Double)))
    jset this.dy ((jnewArray (GDLightMap.rAYS) 0.0 :: JavaArray (Double)))
    pure ()

new_6 :: GDGameLayer.GDGameLayer -> Int -> Int -> Int -> Int -> String -> IO Light
new_6 layer radius red green blue texture = do
    this <- newRecord_
    init_6 this layer radius red green blue texture
    pure this

init_6 :: Light -> GDGameLayer.GDGameLayer -> Int -> Int -> Int -> Int -> String -> IO ()
init_6 this layer radius red green blue texture = do
        initFields_ this
        jset (this).layer (layer)
        jset (this).textured ((Prelude.not (Prelude.null texture)))
        jset (this).radius (radius)
        side <- jpure ((jint (radius * 2)))
        jset (this).tint ((jnewArray ((jint (side * side))) 0 :: JavaArray (Int)))
        jset (this).ray ((jnewArray ((jint (side * side))) 0 :: JavaArray (Int16)))
        width <- newIORef =<< jpure (1 :: Int)
        height <- newIORef =<< jpure (1 :: Int)
        source <- newIORef =<< jpure ((jarrayFromList [(Prelude.negate 1)] :: JavaArray Int))
        when (Prelude.not (Prelude.null texture)) $ do
            image <- (GDWorldImage.load texture)
            assignedValue <- (Image.getWidth image)
            jset width (assignedValue)
            assignedValue <- (Image.getHeight image)
            jset height (assignedValue)
            jset source ((jnewArray ((jint ((jget width) * (jget height)))) 0 :: JavaArray (Int)))
            Control.Monad.void (Image.getRGB image (jget source) 0 (jget width) 0 0 (jget width) (jget height))
        forM_ [0 .. GDLightMap.rAYS - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N66816 <- jpure ((jget (this).dx))
            jsetIndex hoisted_N66816 (i) ((Prelude.cos (((Prelude.fromIntegral i)) * GDLightMap.aNGLE)))
            hoisted_N66914 <- jpure ((jget (this).dy))
            jsetIndex hoisted_N66914 (i) ((Prelude.sin (((Prelude.fromIntegral i)) * GDLightMap.aNGLE)))
        forM_ [0 .. side - 1] $ \y -> javaIteration (pure ()) $ do
            forM_ [0 .. side - 1] $ \x -> javaIteration (pure ()) $ do
                index <- jpure ((jint ((jint (y * side)) + x)))
                distance <- jpure ((jhypot (Prelude.fromIntegral (jint (x - radius))) (Prelude.fromIntegral (jint (y - radius)))))
                when (distance >= ((Prelude.fromIntegral radius))) $ do
                    throwIO JavaContinue
                angle <- jpure ((Prelude.atan2 ((Prelude.fromIntegral (jint (y - radius)))) ((Prelude.fromIntegral (jint (x - radius))))))
                hoisted_N67438 <- jpure ((jget (this).ray))
                jsetIndex hoisted_N67438 (index) ((Prelude.fromIntegral (Prelude.fromIntegral (((jint (Prelude.fromIntegral (jroundd (angle / GDLightMap.aNGLE)))) Data.Bits..&. ((jint (GDLightMap.rAYS - 1))))) :: Int16)))
                pixel <- jpure ((jindex ((jget source)) ((jint ((jint (((jidiv (jint (y * (jget height))) side)) * (jget width))) + (jidiv (jint (x * (jget width))) side))))))
                strength <- jpure ((((((((1 :: Double)) - (distance / ((Prelude.fromIntegral radius))))) * ((Prelude.fromIntegral ((jiushr pixel 24))))) * ((Prelude.fromIntegral ((pixel Data.Bits..&. 255))))) / 65025.0))
                jsetIndex ((jget (this).tint)) (index) (((((jishl (jd2i ((((Prelude.fromIntegral red)) * strength))) 16)) Data.Bits..|. ((jishl (jd2i ((((Prelude.fromIntegral green)) * strength))) 8))) Data.Bits..|. (jd2i ((((Prelude.fromIntegral blue)) * strength)))))
        pure ()


shadow :: (JavaObjectClass this_) => this_ -> JavaArray (Double) -> IO (())
shadow object_ a1 = jmethod object_ "shadow" (\() -> (shadow_impl (javaCast object_ :: Light))) () a1

shadow_super :: (JavaObjectClass this_) => this_ -> JavaArray (Double) -> IO (())
shadow_super object_ a1 = (shadow_impl (javaCast object_ :: Light)) a1

shadow_impl :: Light -> JavaArray (Double) -> IO (())
shadow_impl this points = do
        x <- (GDGameLayer.getXP ((jget (this).layer)))
        y <- (GDGameLayer.getYP ((jget (this).layer)))
        forM_ [0, 0 + (2) .. (jlength points) - 1] $ \i -> javaIteration (pure ()) $ do
            j <- jpure ((jirem ((jint (i + 2))) (jlength points)))
            ax <- jpure (((jindex points (i)) - ((Prelude.fromIntegral x))))
            ay <- jpure (((jindex points ((jint (i + 1)))) - ((Prelude.fromIntegral y))))
            ex <- jpure (((jindex points (j)) - (jindex points (i))))
            ey <- jpure (((jindex points ((jint (j + 1)))) - (jindex points ((jint (i + 1))))))
            cross <- jpure (((ax * ey) - (ay * ex)))
            forM_ [0 .. GDLightMap.rAYS - 1] $ \rayIndex -> javaIteration (pure ()) $ do
                determinant <- jpure ((((jindex ((jget (this).dx)) (rayIndex)) * ey) - ((jindex ((jget (this).dy)) (rayIndex)) * ex)))
                when ((Prelude.abs determinant) < 0.000001) $ do
                    throwIO JavaContinue
                distance <- jpure ((cross / determinant))
                when ((distance < ((0 :: Double))) || ((distance * distance) >= (jindex ((jget (this).reach)) (rayIndex)))) $ do
                    throwIO JavaContinue
                position <- jpure (((((ax * (jindex ((jget (this).dy)) (rayIndex))) - (ay * (jindex ((jget (this).dx)) (rayIndex))))) / determinant))
                when ((position >= ((0 :: Double))) && (position <= ((1 :: Double)))) $ do
                    jsetIndex ((jget (this).reach)) (rayIndex) ((distance * distance))
        pure ()


