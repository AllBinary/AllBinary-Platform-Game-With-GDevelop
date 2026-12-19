{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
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
module GDRectOnlyPrimitiveDrawing (module GDRectOnlyPrimitiveDrawing, module Animation) where

import Animation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, nextFrame, nextFrame_super, nextFrame_impl, addFillColor, addFillColor_super, addFillColor_impl, addFillRectangle, addFillRectangle_super, addFillRectangle_impl, paintXY, paintXY_super, paintXY_impl, paintThreedXYZ, paintThreedXYZ_super, paintThreedXYZ_impl, logUtil, rectangleFilledAnimation, x, y)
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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Animation -- org.allbinary.animation.Animation
import qualified ARectangleFilledAnimation -- org.allbinary.animation.vector.ARectangleFilledAnimation
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil

default (Int, Int64, Double)

data GDRectOnlyPrimitiveDrawing = GDRectOnlyPrimitiveDrawing
    { header_ :: JavaHeader
    , base :: Animation.Animation
    , logUtil :: IORef (LogUtil.LogUtil)
    , rectangleFilledAnimation :: IORef (ARectangleFilledAnimation.ARectangleFilledAnimation)
    , x :: IORef (Int)
    , y :: IORef (Int)
    }

instance JavaNull GDRectOnlyPrimitiveDrawing where
    javaNull = javaNullRecord "GDRectOnlyPrimitiveDrawing"

instance JavaEquals GDRectOnlyPrimitiveDrawing where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRectOnlyPrimitiveDrawing where
    (==) = jrecordEquals

instance JavaObjectClass GDRectOnlyPrimitiveDrawing where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Animation.Animation) a => JavaFieldOf.JFieldOf n GDRectOnlyPrimitiveDrawing a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDRectOnlyPrimitiveDrawing a where
    jfieldOf object = object.logUtil

instance (a ~ (ARectangleFilledAnimation.ARectangleFilledAnimation)) => JavaFieldOf.JFieldOf "rectangleFilledAnimation" GDRectOnlyPrimitiveDrawing a where
    jfieldOf object = object.rectangleFilledAnimation

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x" GDRectOnlyPrimitiveDrawing a where
    jfieldOf object = object.x

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y" GDRectOnlyPrimitiveDrawing a where
    jfieldOf object = object.y

newRecord_ :: IO GDRectOnlyPrimitiveDrawing
newRecord_ = do
    base <- Animation.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    rectangleFilledAnimation <- newIORef javaNull
    x <- newIORef 0
    y <- newIORef 0
    let this = GDRectOnlyPrimitiveDrawing header_ base logUtil rectangleFilledAnimation x y
    jregisterLevel header_ this
    jregisterMethod header_ "nextFrame" (\() -> nextFrame_impl this)
    jregisterMethod header_ "addFillColor" (\() -> addFillColor_impl this)
    jregisterMethod header_ "addFillRectangle" (\() -> addFillRectangle_impl this)
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    jregisterMethod header_ "paintThreedXYZ" (\() -> paintThreedXYZ_impl this)
    pure this

initFields_ :: GDRectOnlyPrimitiveDrawing -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.rectangleFilledAnimation =<< (ARectangleFilledAnimation.new_)
    pure ()

new_ :: IO GDRectOnlyPrimitiveDrawing
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRectOnlyPrimitiveDrawing -> IO ()
init_ this = do
    Animation.init_ this.base
    initFields_ this


nextFrame :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame object_ = jmethod object_ "nextFrame" (\() -> (nextFrame_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing))) ()

nextFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame_super object_ = (nextFrame_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing))

nextFrame_impl :: GDRectOnlyPrimitiveDrawing -> IO (())
nextFrame_impl this = do
        pure ()


addFillColor :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
addFillColor object_ a1 = jmethod object_ "addFillColor" (\() -> (addFillColor_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing))) () a1

addFillColor_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
addFillColor_super object_ a1 = (addFillColor_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing)) a1

addFillColor_impl :: GDRectOnlyPrimitiveDrawing -> BasicColor.BasicColor -> IO (())
addFillColor_impl this basicColor = do
        Control.Monad.void (ARectangleFilledAnimation.setBasicColorP ((jget (this).rectangleFilledAnimation)) basicColor)
        pure ()


addFillRectangle :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
addFillRectangle object_ a1 a2 a3 a4 = jmethod object_ "addFillRectangle" (\() -> (addFillRectangle_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing))) () a1 a2 a3 a4

addFillRectangle_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
addFillRectangle_super object_ a1 a2 a3 a4 = (addFillRectangle_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing)) a1 a2 a3 a4

addFillRectangle_impl :: GDRectOnlyPrimitiveDrawing -> Int -> Int -> Int -> Int -> IO (())
addFillRectangle_impl this x y x2 y2 = do
        jset ((jget (this).rectangleFilledAnimation)).x (x)
        jset ((jget (this).rectangleFilledAnimation)).y (y)
        Control.Monad.void (ARectangleFilledAnimation.setWidth ((jget (this).rectangleFilledAnimation)) (x2 - x))
        Control.Monad.void (ARectangleFilledAnimation.setHeight ((jget (this).rectangleFilledAnimation)) (y2 - y))
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing)) a1 a2 a3

paintXY_impl :: GDRectOnlyPrimitiveDrawing -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        Control.Monad.void (ARectangleFilledAnimation.paintXY ((jget (this).rectangleFilledAnimation)) graphics (jget (this).x) (jget (this).y))
        pure ()


paintThreedXYZ :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ object_ a1 a2 a3 a4 = jmethod object_ "paintThreedXYZ" (\() -> (paintThreedXYZ_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing))) () a1 a2 a3 a4

paintThreedXYZ_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_super object_ a1 a2 a3 a4 = (paintThreedXYZ_impl (javaCast object_ :: GDRectOnlyPrimitiveDrawing)) a1 a2 a3 a4

paintThreedXYZ_impl :: GDRectOnlyPrimitiveDrawing -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_impl this graphics x y z = do
        pure ()


