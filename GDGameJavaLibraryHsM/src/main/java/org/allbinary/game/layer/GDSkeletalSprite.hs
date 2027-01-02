{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDSkeletalSprite where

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
import qualified Factory -- same package or java.lang
import qualified GDWorldImage -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDSkeletalSprite = GDSkeletalSprite
    { header_ :: JavaHeader
    , fractionalMillis :: IORef (Double)
    , horizontalAnchor :: IORef (Float)
    , verticalAnchor :: IORef (Float)
    }

instance JavaNull GDSkeletalSprite where
    javaNull = javaNullRecord "GDSkeletalSprite"

instance JavaEquals GDSkeletalSprite where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSkeletalSprite where
    (==) = jrecordEquals

instance JavaObjectClass GDSkeletalSprite where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDSkeletalSprite"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "fractionalMillis" GDSkeletalSprite a where
    jfieldOf object = object.fractionalMillis

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "horizontalAnchor" GDSkeletalSprite a where
    jfieldOf object = object.horizontalAnchor

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "verticalAnchor" GDSkeletalSprite a where
    jfieldOf object = object.verticalAnchor

eMPTY :: GDSkeletalSprite
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

fACTORIES :: HashMap.HashMap
{-# NOINLINE fACTORIES #-}
fACTORIES = unsafePerformIO ((HashMap.new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDSkeletalSprite
newRecord_ = do
    header_ <- newJavaHeader
    fractionalMillis <- newIORef 0.0
    horizontalAnchor <- newIORef 0.0
    verticalAnchor <- newIORef 0.0
    let this = GDSkeletalSprite header_ fractionalMillis horizontalAnchor verticalAnchor
    jregisterLevel header_ this
    jregisterMethod header_ "offsetX" (\() -> offsetX_impl this)
    jregisterMethod header_ "offsetY" (\() -> offsetY_impl this)
    jregisterMethod header_ "scaledMillis" (\() -> scaledMillis_impl this)
    jregisterMethod header_ "setMixDuration" (\() -> setMixDuration_impl this)
    jregisterMethod header_ "advance" (\() -> advance_impl this)
    pure this

initFields_ :: GDSkeletalSprite -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDSkeletalSprite
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSkeletalSprite -> IO ()
init_ this = do
    initFields_ this


offsetX :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
offsetX object_ a1 = jmethod object_ "offsetX" (\() -> (offsetX_impl (javaCast object_ :: GDSkeletalSprite))) () a1

offsetX_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
offsetX_super object_ a1 = (offsetX_impl (javaCast object_ :: GDSkeletalSprite)) a1

offsetX_impl :: GDSkeletalSprite -> Int -> IO (Int)
offsetX_impl this !width = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jroundf (((Prelude.fromIntegral width)) * (jget (this).horizontalAnchor)))) :: Int32) :: Int))


offsetY :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
offsetY object_ a1 = jmethod object_ "offsetY" (\() -> (offsetY_impl (javaCast object_ :: GDSkeletalSprite))) () a1

offsetY_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
offsetY_super object_ a1 = (offsetY_impl (javaCast object_ :: GDSkeletalSprite)) a1

offsetY_impl :: GDSkeletalSprite -> Int -> IO (Int)
offsetY_impl this !height = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jroundf (((Prelude.fromIntegral height)) * (jget (this).verticalAnchor)))) :: Int32) :: Int))


scaledMillis :: (JavaObjectClass this_) => this_ -> Int64 -> Float -> IO (Int64)
scaledMillis object_ a1 a2 = jmethod object_ "scaledMillis" (\() -> (scaledMillis_impl (javaCast object_ :: GDSkeletalSprite))) () a1 a2

scaledMillis_super :: (JavaObjectClass this_) => this_ -> Int64 -> Float -> IO (Int64)
scaledMillis_super object_ a1 a2 = (scaledMillis_impl (javaCast object_ :: GDSkeletalSprite)) a1 a2

scaledMillis_impl :: GDSkeletalSprite -> Int64 -> Float -> IO (Int64)
scaledMillis_impl this !elapsed !speed = do
    javaCatchReturn $ do
        when ((elapsed <= ((0 :: Int64))) || (speed == ((0 :: Float)))) $ do
            javaReturn ((0 :: Int64) :: Int64)
        hoisted_N66180 <- jpure ((jget (this).fractionalMillis))
        scaled <- jpure ((hoisted_N66180 + (((Prelude.fromIntegral elapsed)) * (Prelude.abs (jf2d speed)))))
        whole <- jpure ((jd2l scaled))
        jset (this).fractionalMillis ((scaled - ((Prelude.fromIntegral whole))))
        jpure (whole)


register :: String -> Factory.Factory -> IO (())
register !key factory = do
        Control.Monad.void (HashMap.put GDSkeletalSprite.fACTORIES key factory)
        pure ()


-- throws Exception
update :: GDGameLayer.GDGameLayer -> String -> Int64 -> IO (())
update layer !key !millis = do
    javaCatchReturn $ do
        readIORef (layer).skeleton >>= \javaGuardValue_ -> when (javaGuardValue_ == GDSkeletalSprite.eMPTY) $ do
            hoisted_N67300 <- (HashMap.get GDSkeletalSprite.fACTORIES key)
            factory <- jpure ((javaCast hoisted_N67300 :: Factory.Factory))
            when (factory == javaNull) $ do
                javaThrow ((JavaException "IllegalStateException" (jconcatStrings [("Missing skeletal sprite factory "), (key)])))
            width <- jpure ((jget ((jget (layer).gdObject)).width))
            height <- jpure ((jget ((jget (layer).gdObject)).height))
            when ((width <= 0) || (height <= 0)) $ do
                javaReturn (())
            assignedValue <- (Factory.create factory width height)
            jset (layer).skeleton (assignedValue)
        clip <- (GDObject.getAnimationFromIndex ((jget (layer).gdObject)) (jget ((jget (layer).gdObject)).animation))
        Control.Monad.void (GDSkeletalSprite.setMixDuration ((jget (layer).skeleton)) (jget ((jget (layer).gdObject)).animationMixingDuration))
        hoisted_N67926 <- jpure ((jget (layer).animationPaused))
        pixels <- (GDSkeletalSprite.advance ((jget (layer).skeleton)) clip (if hoisted_N67926 then (0 :: Int64) else (jio (GDSkeletalSprite.scaledMillis ((jget (layer).skeleton)) millis (jget ((jget (layer).gdObject)).timeScale)))))
        when ((jlength pixels) /= 0) $ do
            when ((jlength (jget (layer).worldImage)) == 0) $ do
                first <- (Image.createRGBImage pixels (jget ((jget (layer).gdObject)).width) (jget ((jget (layer).gdObject)).height) True)
                hoisted_N68318 <- (GDWorldImage.new_1 first)
                jset (layer).worldImage ((jarrayFromList [hoisted_N68318]))
            Control.Monad.void (GDWorldImage.setFrame ((jindex ((jget (layer).worldImage)) (0))) pixels)
    pure ()


setMixDuration :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setMixDuration object_ a1 = jmethod object_ "setMixDuration" (\() -> (setMixDuration_impl (javaCast object_ :: GDSkeletalSprite))) () a1

setMixDuration_super :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setMixDuration_super object_ a1 = (setMixDuration_impl (javaCast object_ :: GDSkeletalSprite)) a1

setMixDuration_impl :: GDSkeletalSprite -> Float -> IO (())
setMixDuration_impl this !seconds = do
        pure ()


-- throws Exception
advance :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (JavaArray (Int))
advance object_ a1 a2 = jmethod object_ "advance" (\() -> (advance_impl (javaCast object_ :: GDSkeletalSprite))) () a1 a2

advance_super :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (JavaArray (Int))
advance_super object_ a1 a2 = (advance_impl (javaCast object_ :: GDSkeletalSprite)) a1 a2

advance_impl :: GDSkeletalSprite -> String -> Int64 -> IO (JavaArray (Int))
advance_impl this !clip !millis = do
        jpure ((jnewArray (0) 0 :: JavaArray (Int)))

-- Java nested class Factory: move it to its own module Factory
-- Java nested class GDSkeletalSpriteTexture: move it to its own module GDSkeletalSpriteTexture

