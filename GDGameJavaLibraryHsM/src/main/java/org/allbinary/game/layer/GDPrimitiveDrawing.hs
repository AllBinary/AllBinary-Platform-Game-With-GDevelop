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
module GDPrimitiveDrawing (module GDPrimitiveDrawing, module Animation) where

import Animation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, nextFrame, nextFrame_super, nextFrame_impl, addFillColor, addFillColor_super, addFillColor_impl, addFillRectangle, addFillRectangle_super, addFillRectangle_impl, paintXY, paintXY_super, paintXY_impl, paintThreedXYZ, paintThreedXYZ_super, paintThreedXYZ_impl, logUtil, animationListArray, circularIndexUtil, colorAnimationInUseList, colorAnimationCacheList, aRetangleFilledAnimationInUseList, aRetangleFilledAnimationCacheList, animationList)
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
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified CircularIndexUtil -- org.allbinary.util.CircularIndexUtil

default (Int, Int64, Double)

data GDPrimitiveDrawing = GDPrimitiveDrawing
    { header_ :: JavaHeader
    , base :: Animation.Animation
    , logUtil :: IORef (LogUtil.LogUtil)
    , animationListArray :: IORef (JavaArray (BasicArrayList.BasicArrayList))
    , circularIndexUtil :: IORef (CircularIndexUtil.CircularIndexUtil)
    , colorAnimationInUseList :: IORef (BasicArrayList.BasicArrayList)
    , colorAnimationCacheList :: IORef (BasicArrayList.BasicArrayList)
    , aRetangleFilledAnimationInUseList :: IORef (BasicArrayList.BasicArrayList)
    , aRetangleFilledAnimationCacheList :: IORef (BasicArrayList.BasicArrayList)
    , animationList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDPrimitiveDrawing where
    javaNull = javaNullRecord "GDPrimitiveDrawing"

instance JavaEquals GDPrimitiveDrawing where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPrimitiveDrawing where
    (==) = jrecordEquals

instance JavaObjectClass GDPrimitiveDrawing where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDPrimitiveDrawing"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Animation.Animation) a => JavaFieldOf.JFieldOf n GDPrimitiveDrawing a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDPrimitiveDrawing a where
    jfieldOf object = object.logUtil

instance (a ~ (JavaArray (BasicArrayList.BasicArrayList))) => JavaFieldOf.JFieldOf "animationListArray" GDPrimitiveDrawing a where
    jfieldOf object = object.animationListArray

instance (a ~ (CircularIndexUtil.CircularIndexUtil)) => JavaFieldOf.JFieldOf "circularIndexUtil" GDPrimitiveDrawing a where
    jfieldOf object = object.circularIndexUtil

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "colorAnimationInUseList" GDPrimitiveDrawing a where
    jfieldOf object = object.colorAnimationInUseList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "colorAnimationCacheList" GDPrimitiveDrawing a where
    jfieldOf object = object.colorAnimationCacheList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "aRetangleFilledAnimationInUseList" GDPrimitiveDrawing a where
    jfieldOf object = object.aRetangleFilledAnimationInUseList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "aRetangleFilledAnimationCacheList" GDPrimitiveDrawing a where
    jfieldOf object = object.aRetangleFilledAnimationCacheList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "animationList" GDPrimitiveDrawing a where
    jfieldOf object = object.animationList

newRecord_ :: IO GDPrimitiveDrawing
newRecord_ = do
    base <- Animation.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    animationListArray <- newIORef javaNull
    circularIndexUtil <- newIORef javaNull
    colorAnimationInUseList <- newIORef javaNull
    colorAnimationCacheList <- newIORef javaNull
    aRetangleFilledAnimationInUseList <- newIORef javaNull
    aRetangleFilledAnimationCacheList <- newIORef javaNull
    animationList <- newIORef javaNull
    let this = GDPrimitiveDrawing header_ base logUtil animationListArray circularIndexUtil colorAnimationInUseList colorAnimationCacheList aRetangleFilledAnimationInUseList aRetangleFilledAnimationCacheList animationList
    jregisterLevel header_ this
    jregisterMethod header_ "nextFrame" (\() -> nextFrame_impl this)
    jregisterMethod header_ "addFillColor" (\() -> addFillColor_impl this)
    jregisterMethod header_ "addFillRectangle" (\() -> addFillRectangle_impl this)
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    jregisterMethod header_ "paintThreedXYZ" (\() -> paintThreedXYZ_impl this)
    pure this

initFields_ :: GDPrimitiveDrawing -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.animationListArray ((jarrayFromList [(javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList)]))
    jset this.circularIndexUtil =<< (CircularIndexUtil.createInstance (jlength (jget (this).animationListArray)))
    jset this.colorAnimationInUseList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.colorAnimationCacheList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.aRetangleFilledAnimationInUseList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.aRetangleFilledAnimationCacheList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.animationList ((jindex ((jget (this).animationListArray)) (((jlength (jget (this).animationListArray)) - 1))))
    pure ()

new_ :: IO GDPrimitiveDrawing
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPrimitiveDrawing -> IO ()
init_ this = do
    Animation.init_ this.base
    initFields_ this


nextFrame :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame object_ = jmethod object_ "nextFrame" (\() -> (nextFrame_impl (javaCast object_ :: GDPrimitiveDrawing))) ()

nextFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame_super object_ = (nextFrame_impl (javaCast object_ :: GDPrimitiveDrawing))

nextFrame_impl :: GDPrimitiveDrawing -> IO (())
nextFrame_impl this = do
        jset (this).animationList ((jindex ((jget (this).animationListArray)) ((jio (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))))))
        Control.Monad.void (CircularIndexUtil.next ((jget (this).circularIndexUtil)))
        Control.Monad.void (BasicArrayList.clear ((jindex ((jget (this).animationListArray)) ((jio (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil))))))))
        Control.Monad.void (BasicArrayList.addAllList ((jget (this).colorAnimationCacheList)) (jget (this).colorAnimationInUseList))
        Control.Monad.void (BasicArrayList.clear ((jget (this).colorAnimationInUseList)))
        Control.Monad.void (BasicArrayList.addAllList ((jget (this).aRetangleFilledAnimationCacheList)) (jget (this).aRetangleFilledAnimationInUseList))
        Control.Monad.void (BasicArrayList.clear ((jget (this).aRetangleFilledAnimationInUseList)))
        pure ()


addFillColor :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
addFillColor object_ a1 = jmethod object_ "addFillColor" (\() -> (addFillColor_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1

addFillColor_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
addFillColor_super object_ a1 = (addFillColor_impl (javaCast object_ :: GDPrimitiveDrawing)) a1

addFillColor_impl :: GDPrimitiveDrawing -> BasicColor.BasicColor -> IO (())
addFillColor_impl this basicColor = do
        (BasicArrayList.size ((jget (this).colorAnimationCacheList))) >>= \javaGuardValue_ -> if (javaGuardValue_ == 0) then do
            colorAnimation <- (Animation.new_)
            Control.Monad.void (Animation.setBasicColorP colorAnimation basicColor)
            Control.Monad.void (BasicArrayList.add ((jindex ((jget (this).animationListArray)) ((jio (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil))))))) colorAnimation)
            Control.Monad.void (BasicArrayList.add ((jget (this).colorAnimationInUseList)) colorAnimation)
        else do
            colorAnimation <- jpure ((javaCast (jio (BasicArrayList.removeAt ((jget (this).colorAnimationCacheList)) ((jio (BasicArrayList.size ((jget (this).colorAnimationCacheList)))) - 1))) :: Animation.Animation))
            Control.Monad.void (Animation.setBasicColorP colorAnimation basicColor)
            Control.Monad.void (BasicArrayList.add ((jindex ((jget (this).animationListArray)) ((jio (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil))))))) colorAnimation)
            Control.Monad.void (BasicArrayList.add ((jget (this).colorAnimationInUseList)) colorAnimation)
        pure ()


addFillRectangle :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
addFillRectangle object_ a1 a2 a3 a4 = jmethod object_ "addFillRectangle" (\() -> (addFillRectangle_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3 a4

addFillRectangle_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
addFillRectangle_super object_ a1 a2 a3 a4 = (addFillRectangle_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3 a4

addFillRectangle_impl :: GDPrimitiveDrawing -> Int -> Int -> Int -> Int -> IO (())
addFillRectangle_impl this x y x2 y2 = do
        (BasicArrayList.size ((jget (this).aRetangleFilledAnimationCacheList))) >>= \javaGuardValue_ -> if (javaGuardValue_ == 0) then do
            rectangleFilledAnimation <- (ARectangleFilledAnimation.new_)
            jset (rectangleFilledAnimation).x (x)
            jset (rectangleFilledAnimation).y (y)
            Control.Monad.void (ARectangleFilledAnimation.setWidth rectangleFilledAnimation (x2 - x))
            Control.Monad.void (ARectangleFilledAnimation.setHeight rectangleFilledAnimation (y2 - y))
            Control.Monad.void (BasicArrayList.add ((jindex ((jget (this).animationListArray)) ((jio (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil))))))) rectangleFilledAnimation)
            Control.Monad.void (BasicArrayList.add ((jget (this).aRetangleFilledAnimationInUseList)) rectangleFilledAnimation)
        else do
            rectangleFilledAnimation <- jpure ((javaCast (jio (BasicArrayList.removeAt ((jget (this).aRetangleFilledAnimationCacheList)) ((jio (BasicArrayList.size ((jget (this).aRetangleFilledAnimationCacheList)))) - 1))) :: ARectangleFilledAnimation.ARectangleFilledAnimation))
            jset (rectangleFilledAnimation).x (x)
            jset (rectangleFilledAnimation).y (y)
            Control.Monad.void (ARectangleFilledAnimation.setWidth rectangleFilledAnimation (x2 - x))
            Control.Monad.void (ARectangleFilledAnimation.setHeight rectangleFilledAnimation (y2 - y))
            Control.Monad.void (BasicArrayList.add ((jindex ((jget (this).animationListArray)) ((jio (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil))))))) rectangleFilledAnimation)
            Control.Monad.void (BasicArrayList.add ((jget (this).aRetangleFilledAnimationInUseList)) rectangleFilledAnimation)
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3

paintXY_impl :: GDPrimitiveDrawing -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        animationList <- jpure ((jget (this).animationList))
        size <- (BasicArrayList.size animationList)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (Animation.paintXY (((javaCast (jio (BasicArrayList.get animationList index)) :: Animation.Animation))) graphics x y)
        pure ()


paintThreedXYZ :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ object_ a1 a2 a3 a4 = jmethod object_ "paintThreedXYZ" (\() -> (paintThreedXYZ_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3 a4

paintThreedXYZ_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_super object_ a1 a2 a3 a4 = (paintThreedXYZ_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3 a4

paintThreedXYZ_impl :: GDPrimitiveDrawing -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_impl this graphics x y z = do
        animationList <- jpure ((jget (this).animationList))
        size <- (BasicArrayList.size animationList)
        animation <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset animation ((javaCast (jio (BasicArrayList.get animationList index)) :: Animation.Animation))
            Control.Monad.void (Animation.paintThreedXYZ ((jget animation)) graphics x y z)
        pure ()


