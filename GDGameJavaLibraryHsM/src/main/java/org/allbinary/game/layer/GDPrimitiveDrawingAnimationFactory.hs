{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDPrimitiveDrawingAnimationFactory where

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
import qualified GDPrimitiveDrawing -- same package or java.lang
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties

default (Int, Int64, Double)

-- implements AnimationInterfaceFactoryInterface
-- implements ProceduralAnimationInterfaceFactoryInterface
data GDPrimitiveDrawingAnimationFactory = GDPrimitiveDrawingAnimationFactory
    { header_ :: JavaHeader
    , clearBetweenFrames :: IORef (Bool)
    , absolute :: IORef (Bool)
    , filled :: IORef (Bool)
    , outlineSize :: IORef (Int)
    , outlineColor :: IORef (Int)
    , fillColor :: IORef (Int)
    }

instance JavaNull GDPrimitiveDrawingAnimationFactory where
    javaNull = javaNullRecord "GDPrimitiveDrawingAnimationFactory"

instance JavaEquals GDPrimitiveDrawingAnimationFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPrimitiveDrawingAnimationFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDPrimitiveDrawingAnimationFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "clearBetweenFrames" GDPrimitiveDrawingAnimationFactory a where
    jfieldOf object = object.clearBetweenFrames

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "absolute" GDPrimitiveDrawingAnimationFactory a where
    jfieldOf object = object.absolute

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "filled" GDPrimitiveDrawingAnimationFactory a where
    jfieldOf object = object.filled

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineSize" GDPrimitiveDrawingAnimationFactory a where
    jfieldOf object = object.outlineSize

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineColor" GDPrimitiveDrawingAnimationFactory a where
    jfieldOf object = object.outlineColor

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fillColor" GDPrimitiveDrawingAnimationFactory a where
    jfieldOf object = object.fillColor

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPrimitiveDrawingAnimationFactory
newRecord_ = do
    header_ <- newJavaHeader
    clearBetweenFrames <- newIORef False
    absolute <- newIORef False
    filled <- newIORef False
    outlineSize <- newIORef 0
    outlineColor <- newIORef 0
    fillColor <- newIORef 0
    let this = GDPrimitiveDrawingAnimationFactory header_ clearBetweenFrames absolute filled outlineSize outlineColor fillColor
    jregisterLevel header_ this
    AnimationInterfaceFactoryInterface.registerInterface_ header_
    ProceduralAnimationInterfaceFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "drawing" (\() -> drawing_impl this)
    jregisterMethod header_ "getInstance" (\() -> getInstance_impl this)
    jregisterMethod header_ "getInstanceAnimation" (\() -> getInstanceAnimation_impl this)
    jregisterMethod header_ "setInitialScale" (\() -> setInitialScale_impl this)
    pure this

initFields_ :: GDPrimitiveDrawingAnimationFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDPrimitiveDrawingAnimationFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPrimitiveDrawingAnimationFactory -> IO ()
init_ this = do
        init_5 this (False) (True) (1) (0) (0xffffff)
        pure () -- this(...) is in the record above
        pure ()

new_5 :: Bool -> Bool -> Int -> Int -> Int -> IO GDPrimitiveDrawingAnimationFactory
new_5 absolute filled outlineSize outlineColor fillColor = do
    this <- newRecord_
    init_5 this absolute filled outlineSize outlineColor fillColor
    pure this

init_5 :: GDPrimitiveDrawingAnimationFactory -> Bool -> Bool -> Int -> Int -> Int -> IO ()
init_5 this absolute filled outlineSize outlineColor fillColor = do
        init_6 this (absolute) (filled) (outlineSize) (outlineColor) (fillColor) (True)
        pure () -- this(...) is in the record above
        pure ()

new_6 :: Bool -> Bool -> Int -> Int -> Int -> Bool -> IO GDPrimitiveDrawingAnimationFactory
new_6 absolute filled outlineSize outlineColor fillColor clearBetweenFrames = do
    this <- newRecord_
    init_6 this absolute filled outlineSize outlineColor fillColor clearBetweenFrames
    pure this

init_6 :: GDPrimitiveDrawingAnimationFactory -> Bool -> Bool -> Int -> Int -> Int -> Bool -> IO ()
init_6 this absolute filled outlineSize outlineColor fillColor clearBetweenFrames = do
        initFields_ this
        jset (this).clearBetweenFrames (clearBetweenFrames)
        jset (this).absolute (absolute)
        jset (this).filled (filled)
        jset (this).outlineSize ((jmax (0) (outlineSize)))
        jset (this).outlineColor (outlineColor)
        jset (this).fillColor (fillColor)
        pure ()


drawing :: (JavaObjectClass this_) => this_ -> IO (GDPrimitiveDrawing.GDPrimitiveDrawing)
drawing object_ = jmethod object_ "drawing" (\() -> (drawing_impl (javaCast object_ :: GDPrimitiveDrawingAnimationFactory))) ()

drawing_super :: (JavaObjectClass this_) => this_ -> IO (GDPrimitiveDrawing.GDPrimitiveDrawing)
drawing_super object_ = (drawing_impl (javaCast object_ :: GDPrimitiveDrawingAnimationFactory))

drawing_impl :: GDPrimitiveDrawingAnimationFactory -> IO (GDPrimitiveDrawing.GDPrimitiveDrawing)
drawing_impl this = do
        drawing <- (GDPrimitiveDrawing.new_)
        jset (drawing).clearBetweenFrames ((jget (this).clearBetweenFrames))
        jset (drawing).absolute ((jget (this).absolute))
        jset (drawing).filled ((jget (this).filled))
        jset (drawing).outlineSize ((jget (this).outlineSize))
        Control.Monad.void (GDPrimitiveDrawing.color drawing False (jget (this).outlineColor))
        Control.Monad.void (GDPrimitiveDrawing.color drawing True (jget (this).fillColor))
        jpure (drawing)


-- throws Exception
getInstance :: (JavaObjectClass this_) => this_ -> Int -> IO (Animation.Animation)
getInstance object_ a1 = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: GDPrimitiveDrawingAnimationFactory))) () a1

getInstance_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Animation.Animation)
getInstance_super object_ a1 = (getInstance_impl (javaCast object_ :: GDPrimitiveDrawingAnimationFactory)) a1

getInstance_impl :: GDPrimitiveDrawingAnimationFactory -> Int -> IO (Animation.Animation)
getInstance_impl this !instanceId = do
        (fmap (\value_ -> javaCast value_ :: Animation.Animation) (GDPrimitiveDrawingAnimationFactory.drawing this))


-- throws Exception
getInstanceAnimation :: (JavaObjectClass this_) => this_ -> Animation.Animation -> IO (Animation.Animation)
getInstanceAnimation object_ a1 = jmethod object_ "getInstanceAnimation" (\() -> (getInstanceAnimation_impl (javaCast object_ :: GDPrimitiveDrawingAnimationFactory))) () a1

getInstanceAnimation_super :: (JavaObjectClass this_) => this_ -> Animation.Animation -> IO (Animation.Animation)
getInstanceAnimation_super object_ a1 = (getInstanceAnimation_impl (javaCast object_ :: GDPrimitiveDrawingAnimationFactory)) a1

getInstanceAnimation_impl :: GDPrimitiveDrawingAnimationFactory -> Animation.Animation -> IO (Animation.Animation)
getInstanceAnimation_impl this animationInterface = do
        (fmap (\value_ -> javaCast value_ :: Animation.Animation) (GDPrimitiveDrawingAnimationFactory.drawing this))


setInitialScale :: (JavaObjectClass this_) => this_ -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale object_ a1 = jmethod object_ "setInitialScale" (\() -> (setInitialScale_impl (javaCast object_ :: GDPrimitiveDrawingAnimationFactory))) () a1

setInitialScale_super :: (JavaObjectClass this_) => this_ -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale_super object_ a1 = (setInitialScale_impl (javaCast object_ :: GDPrimitiveDrawingAnimationFactory)) a1

setInitialScale_impl :: GDPrimitiveDrawingAnimationFactory -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale_impl this scaleProperties = do
        pure ()


