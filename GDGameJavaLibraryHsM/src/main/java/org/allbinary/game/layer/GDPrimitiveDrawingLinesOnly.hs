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
module GDPrimitiveDrawingLinesOnly (module GDPrimitiveDrawingLinesOnly, module Animation) where

import Animation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, nextFrame, nextFrame_super, nextFrame_impl, clear, clear_super, clear_impl, addFillColor, addFillColor_super, addFillColor_impl, addLineV2, addLineV2_super, addLineV2_impl, paintXY, paintXY_super, paintXY_impl, paintThreedXYZ, paintThreedXYZ_super, paintThreedXYZ_impl, logUtil, pointFactory, nULL_ALLBINARY_LAYER, colorAnimation, linePathAnimation, pointList)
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
import qualified LinePathAnimation -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Animation -- org.allbinary.animation.Animation
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data GDPrimitiveDrawingLinesOnly = GDPrimitiveDrawingLinesOnly
    { header_ :: JavaHeader
    , base :: Animation.Animation
    , logUtil :: IORef (LogUtil.LogUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , nULL_ALLBINARY_LAYER :: IORef (AllBinaryLayer.AllBinaryLayer)
    , colorAnimation :: IORef (Animation.Animation)
    , linePathAnimation :: IORef (LinePathAnimation.LinePathAnimation)
    , pointList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDPrimitiveDrawingLinesOnly where
    javaNull = javaNullRecord "GDPrimitiveDrawingLinesOnly"

instance JavaEquals GDPrimitiveDrawingLinesOnly where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPrimitiveDrawingLinesOnly where
    (==) = jrecordEquals

instance JavaObjectClass GDPrimitiveDrawingLinesOnly where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Animation.Animation) a => JavaFieldOf.JFieldOf n GDPrimitiveDrawingLinesOnly a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDPrimitiveDrawingLinesOnly a where
    jfieldOf object = object.logUtil

instance (a ~ (PointFactory.PointFactory)) => JavaFieldOf.JFieldOf "pointFactory" GDPrimitiveDrawingLinesOnly a where
    jfieldOf object = object.pointFactory

instance (a ~ (AllBinaryLayer.AllBinaryLayer)) => JavaFieldOf.JFieldOf "nULL_ALLBINARY_LAYER" GDPrimitiveDrawingLinesOnly a where
    jfieldOf object = object.nULL_ALLBINARY_LAYER

instance (a ~ (Animation.Animation)) => JavaFieldOf.JFieldOf "colorAnimation" GDPrimitiveDrawingLinesOnly a where
    jfieldOf object = object.colorAnimation

instance (a ~ (LinePathAnimation.LinePathAnimation)) => JavaFieldOf.JFieldOf "linePathAnimation" GDPrimitiveDrawingLinesOnly a where
    jfieldOf object = object.linePathAnimation

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "pointList" GDPrimitiveDrawingLinesOnly a where
    jfieldOf object = object.pointList

newRecord_ :: IO GDPrimitiveDrawingLinesOnly
newRecord_ = do
    base <- Animation.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    pointFactory <- newIORef javaNull
    nULL_ALLBINARY_LAYER <- newIORef javaNull
    colorAnimation <- newIORef javaNull
    linePathAnimation <- newIORef javaNull
    pointList <- newIORef javaNull
    let this = GDPrimitiveDrawingLinesOnly header_ base logUtil pointFactory nULL_ALLBINARY_LAYER colorAnimation linePathAnimation pointList
    jregisterLevel header_ this
    jregisterMethod header_ "nextFrame" (\() -> nextFrame_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "addFillColor" (\() -> addFillColor_impl this)
    jregisterMethod header_ "addLineV2" (\() -> addLineV2_impl this)
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    jregisterMethod header_ "paintThreedXYZ" (\() -> paintThreedXYZ_impl this)
    pure this

initFields_ :: GDPrimitiveDrawingLinesOnly -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.pointFactory =<< (PointFactory.getInstance)
    jset this.nULL_ALLBINARY_LAYER (AllBinaryLayer.nULL_ALLBINARY_LAYER)
    jset this.colorAnimation =<< (Animation.new_)
    jset this.linePathAnimation =<< (LinePathAnimation.new_)
    jset this.pointList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_ :: IO GDPrimitiveDrawingLinesOnly
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPrimitiveDrawingLinesOnly -> IO ()
init_ this = do
    Animation.init_ this.base
    initFields_ this


nextFrame :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame object_ = jmethod object_ "nextFrame" (\() -> (nextFrame_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly))) ()

nextFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame_super object_ = (nextFrame_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly))

nextFrame_impl :: GDPrimitiveDrawingLinesOnly -> IO (())
nextFrame_impl this = do
        pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly))

clear_impl :: GDPrimitiveDrawingLinesOnly -> IO (())
clear_impl this = do
        Control.Monad.void (BasicArrayList.clear ((jget (this).pointList)))
        pure ()


addFillColor :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
addFillColor object_ a1 = jmethod object_ "addFillColor" (\() -> (addFillColor_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly))) () a1

addFillColor_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
addFillColor_super object_ a1 = (addFillColor_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly)) a1

addFillColor_impl :: GDPrimitiveDrawingLinesOnly -> BasicColor.BasicColor -> IO (())
addFillColor_impl this basicColor = do
        Control.Monad.void (Animation.setBasicColorP ((jget (this).colorAnimation)) basicColor)
        pure ()


addLineV2 :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
addLineV2 object_ a1 a2 a3 a4 a5 = jmethod object_ "addLineV2" (\() -> (addLineV2_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly))) () a1 a2 a3 a4 a5

addLineV2_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
addLineV2_super object_ a1 a2 a3 a4 a5 = (addLineV2_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly)) a1 a2 a3 a4 a5

addLineV2_impl :: GDPrimitiveDrawingLinesOnly -> Int -> Int -> Int -> Int -> Int -> IO (())
addLineV2_impl this x y x2 y2 thickness = do
        Control.Monad.void (BasicArrayList.add ((jget (this).pointList)) (jio (PointFactory.createXY ((jget (this).pointFactory)) x y)))
        Control.Monad.void (BasicArrayList.add ((jget (this).pointList)) (jio (PointFactory.createXY ((jget (this).pointFactory)) x2 y2)))
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly)) a1 a2 a3

paintXY_impl :: GDPrimitiveDrawingLinesOnly -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        Control.Monad.void (Animation.paintXY ((jget (this).colorAnimation)) graphics x y)
        size <- (BasicArrayList.size ((jget (this).pointList)))
        point <- newIORef =<< jpure (javaNull)
        nextPoint <- newIORef =<< jpure (javaNull)
        forM_ [1, 1 + (2) .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset point ((javaCast (jio (BasicArrayList.get ((jget (this).pointList)) (index - 1))) :: GPoint.GPoint))
            jset nextPoint ((javaCast (jio (BasicArrayList.get ((jget (this).pointList)) index)) :: GPoint.GPoint))
            Control.Monad.void (LinePathAnimation.paint ((jget (this).linePathAnimation)) graphics (jget point) (jget nextPoint) (javaCast (jget (this).nULL_ALLBINARY_LAYER)))
        pure ()


paintThreedXYZ :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ object_ a1 a2 a3 a4 = jmethod object_ "paintThreedXYZ" (\() -> (paintThreedXYZ_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly))) () a1 a2 a3 a4

paintThreedXYZ_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_super object_ a1 a2 a3 a4 = (paintThreedXYZ_impl (javaCast object_ :: GDPrimitiveDrawingLinesOnly)) a1 a2 a3 a4

paintThreedXYZ_impl :: GDPrimitiveDrawingLinesOnly -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_impl this graphics x y z = do
        pure ()


