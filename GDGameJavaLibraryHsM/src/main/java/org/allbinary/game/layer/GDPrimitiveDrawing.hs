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
module GDPrimitiveDrawing (module GDPrimitiveDrawing, module Animation) where

import Animation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, over, over_super, over_impl, paintStrokes, paintStrokes_super, paintStrokes_impl, drawBand, drawBand_super, drawBand_impl, clearShapes, clearShapes_super, clearShapes_impl, rectangle, rectangle_super, rectangle_impl, color, color_super, color_impl, draw, draw_super, draw_impl, nextFrame, nextFrame_super, nextFrame_impl, addFillColor, addFillColor_super, addFillColor_impl, addFillRectangle, addFillRectangle_super, addFillRectangle_impl, paintXY, paintXY_super, paintXY_impl, paintThreedXYZ, paintThreedXYZ_super, paintThreedXYZ_impl, logUtil, animationListArray, circularIndexUtil, colorAnimationInUseList, colorAnimationCacheList, aRetangleFilledAnimationInUseList, aRetangleFilledAnimationCacheList, animationList, composite, fill, outline, clearBetweenFrames, strokes, strokeIndex, nextStroke, absolute, filled, fillOpacity, outlineSize, outlineOpacity)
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
import qualified Stroke -- same package or java.lang
import qualified Band -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Arrays -- java.util.Arrays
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
    , composite :: IORef (JavaArray (Int))
    , fill :: IORef (Int)
    , outline :: IORef (Int)
    , clearBetweenFrames :: IORef (Bool)
    , strokes :: IORef (ArrayList.ArrayList)
    , strokeIndex :: IORef (Int)
    , nextStroke :: IORef (Int)
    , absolute :: IORef (Bool)
    , filled :: IORef (Bool)
    , fillOpacity :: IORef (Int)
    , outlineSize :: IORef (Int)
    , outlineOpacity :: IORef (Int)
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

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "composite" GDPrimitiveDrawing a where
    jfieldOf object = object.composite

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fill" GDPrimitiveDrawing a where
    jfieldOf object = object.fill

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outline" GDPrimitiveDrawing a where
    jfieldOf object = object.outline

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "clearBetweenFrames" GDPrimitiveDrawing a where
    jfieldOf object = object.clearBetweenFrames

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "strokes" GDPrimitiveDrawing a where
    jfieldOf object = object.strokes

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "strokeIndex" GDPrimitiveDrawing a where
    jfieldOf object = object.strokeIndex

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "nextStroke" GDPrimitiveDrawing a where
    jfieldOf object = object.nextStroke

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "absolute" GDPrimitiveDrawing a where
    jfieldOf object = object.absolute

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "filled" GDPrimitiveDrawing a where
    jfieldOf object = object.filled

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fillOpacity" GDPrimitiveDrawing a where
    jfieldOf object = object.fillOpacity

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineSize" GDPrimitiveDrawing a where
    jfieldOf object = object.outlineSize

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineOpacity" GDPrimitiveDrawing a where
    jfieldOf object = object.outlineOpacity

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
    composite <- newIORef javaNull
    fill <- newIORef 0
    outline <- newIORef 0
    clearBetweenFrames <- newIORef False
    strokes <- newIORef javaNull
    strokeIndex <- newIORef 0
    nextStroke <- newIORef 0
    absolute <- newIORef False
    filled <- newIORef False
    fillOpacity <- newIORef 0
    outlineSize <- newIORef 0
    outlineOpacity <- newIORef 0
    let this = GDPrimitiveDrawing header_ base logUtil animationListArray circularIndexUtil colorAnimationInUseList colorAnimationCacheList aRetangleFilledAnimationInUseList aRetangleFilledAnimationCacheList animationList composite fill outline clearBetweenFrames strokes strokeIndex nextStroke absolute filled fillOpacity outlineSize outlineOpacity
    jregisterLevel header_ this
    jregisterMethod header_ "paintStrokes" (\() -> paintStrokes_impl this)
    jregisterMethod header_ "drawBand" (\() -> drawBand_impl this)
    jregisterMethod header_ "clearShapes" (\() -> clearShapes_impl this)
    jregisterMethod header_ "rectangle" (\() -> rectangle_impl this)
    jregisterMethod header_ "color" (\() -> color_impl this)
    jregisterMethod header_ "draw" (\() -> draw_impl this)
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
    jset this.animationList ((jindex ((jget (this).animationListArray)) ((jint ((jlength (jget (this).animationListArray)) - 1)))))
    jset this.composite ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.fill (0xffffff)
    jset this.clearBetweenFrames (True)
    jset this.strokes =<< (ArrayList.new_)
    jset this.filled (True)
    jset this.fillOpacity (255)
    jset this.outlineSize (1)
    jset this.outlineOpacity (255)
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


over :: Int -> Int -> IO (Int)
over !foreground !background = do
    javaCatchReturn $ do
        front <- jpure ((jiushr foreground 24))
        back <- jpure ((jidiv (jint (((jiushr background 24)) * ((jint (255 - front))))) 255))
        when (back == 0) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (foreground) :: Int32) :: Int) :: Int)
        alpha <- jpure ((jint (front + back)))
        result <- newIORef =<< jpure ((jishl alpha 24) :: Int)
        forM_ [0, 0 + (8) .. 16] $ \shift -> javaIteration (pure ()) $ do
            channel <- jpure ((jidiv ((jint ((jint ((((jishr foreground shift) Data.Bits..&. 255)) * front)) + (jint ((((jishr background shift) Data.Bits..&. 255)) * back))))) alpha))
            jset result (((jget result) Data.Bits..|. (jishl channel shift)))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget result)) :: Int32) :: Int))


paintStrokes :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> BasicArrayList.BasicArrayList -> Int -> Int -> Int -> IO (Int)
paintStrokes object_ a1 a2 a3 a4 a5 = jmethod object_ "paintStrokes" (\() -> (paintStrokes_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3 a4 a5

paintStrokes_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> BasicArrayList.BasicArrayList -> Int -> Int -> Int -> IO (Int)
paintStrokes_super object_ a1 a2 a3 a4 a5 = (paintStrokes_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3 a4 a5

paintStrokes_impl :: GDPrimitiveDrawing -> Graphics.Graphics -> BasicArrayList.BasicArrayList -> Int -> Int -> Int -> IO (Int)
paintStrokes_impl this graphics list !start !x !y = do
    javaCatchReturn $ do
        end <- newIORef =<< jpure (start :: Int)
        left <- newIORef =<< jpure ((2147483647 :: Int) :: Int)
        top <- newIORef =<< jpure ((2147483647 :: Int) :: Int)
        right <- newIORef =<< jpure (((-2147483648) :: Int) :: Int)
        bottom <- newIORef =<< jpure (((-2147483648) :: Int) :: Int)
        Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> when (((jget end) < (jio (BasicArrayList.size list))) && (javaInstanceOf (jio (BasicArrayList.get list (jget end))) "Stroke")) $ javaIteration (loop) $ do
            hoisted_N77179 <- (BasicArrayList.get list (jget end))
            stroke <- jpure ((javaCast hoisted_N77179 :: Stroke.Stroke))
            when (((((jget (stroke).rectangle) || ((jget (stroke).outlineAlpha) < 255)) || ((((jget (stroke).opacity) == 255) && (jget (this).clearBetweenFrames)))) || ((jget (stroke).thickness) > 0)) || ((jget (stroke).fill) < 0)) $ do
                throwIO JavaBreak
            radius <- jpure ((if (jget (stroke).circle) then (jget (stroke).size) else (jidiv ((jint ((jget (stroke).size) + 1))) 2)))
            bx <- jpure ((if (jget (stroke).circle) then (jget (stroke).x1) else (jget (stroke).x2)))
            by <- jpure ((if (jget (stroke).circle) then (jget (stroke).y1) else (jget (stroke).y2)))
            jset left ((jmin (jget left) (jint ((jint (x + (jmin (jget (stroke).x1) (bx)))) - radius))))
            jset right ((jmax (jget right) (jint ((jint ((jint (x + (jmax (jget (stroke).x1) (bx)))) + radius)) + 1))))
            jset top ((jmin (jget top) (jint ((jint (y + (jmin (jget (stroke).y1) (by)))) - radius))))
            jset bottom ((jmax (jget bottom) (jint ((jint ((jint (y + (jmax (jget (stroke).y1) (by)))) + radius)) + 1))))
            jset end (jint ((jget end) + 1))
        readIORef end >>= \javaGuardValue_ -> when (javaGuardValue_ <= (jint (start + 1))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (start) :: Int32) :: Int) :: Int)
        hoisted_N78478 <- (Graphics.getClipX graphics)
        jset left ((jmax (jget left) (hoisted_N78478)))
        hoisted_N78545 <- (Graphics.getClipY graphics)
        jset top ((jmax (jget top) (hoisted_N78545)))
        hoisted_N78617 <- (Graphics.getClipX graphics)
        hoisted_N78636 <- (Graphics.getClipWidth graphics)
        jset right ((jmin (jget right) (jint (hoisted_N78617 + hoisted_N78636))))
        hoisted_N78709 <- (Graphics.getClipY graphics)
        hoisted_N78728 <- (Graphics.getClipHeight graphics)
        jset bottom ((jmin (jget bottom) (jint (hoisted_N78709 + hoisted_N78728))))
        width <- jpure ((jint ((jget right) - (jget left))))
        height <- jpure ((jint ((jget bottom) - (jget top))))
        when ((width <= 0) || (height <= 0)) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jget end)) :: Int32) :: Int) :: Int)
        when ((jlength (jget (this).composite)) < (jint (width * height))) $ do
            jset (this).composite ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
        Control.Monad.void (Arrays.fill (jget (this).composite) 0 (jint (width * height)) 0)
        forM_ [start .. (jget end) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N79167 <- (BasicArrayList.get list i)
            stroke <- jpure ((javaCast hoisted_N79167 :: Stroke.Stroke))
            Control.Monad.void (Stroke.raster stroke (jget (this).composite) (jget left) (jget top) width height x y)
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).composite) 0 width (jget left) (jget top) width height True)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget end)) :: Int32) :: Int))


drawBand :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> JavaArray (Int) -> JavaArray (Int) -> IO (())
drawBand object_ a1 a2 a3 = jmethod object_ "drawBand" (\() -> (drawBand_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3

drawBand_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> JavaArray (Int) -> JavaArray (Int) -> IO (())
drawBand_super object_ a1 a2 a3 = (drawBand_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3

drawBand_impl :: GDPrimitiveDrawing -> JavaArray (Int) -> JavaArray (Int) -> JavaArray (Int) -> IO (())
drawBand_impl this x upper lower = do
    javaCatchReturn $ do
        when ((((jlength x) < 2) || ((jlength x) /= (jlength upper))) || ((jlength x) /= (jlength lower))) $ do
            javaReturn (())
        hoisted_N83354 <- jpure ((jget (this).animationListArray))
        hoisted_N83329 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
        hoisted_N83373 <- (Band.new_4 x upper lower this)
        Control.Monad.void (BasicArrayList.add ((jindex hoisted_N83354 (hoisted_N83329))) (hoisted_N83373))
    pure ()


clearShapes :: (JavaObjectClass this_) => this_ -> IO (())
clearShapes object_ = jmethod object_ "clearShapes" (\() -> (clearShapes_impl (javaCast object_ :: GDPrimitiveDrawing))) ()

clearShapes_super :: (JavaObjectClass this_) => this_ -> IO (())
clearShapes_super object_ = (clearShapes_impl (javaCast object_ :: GDPrimitiveDrawing))

clearShapes_impl :: GDPrimitiveDrawing -> IO (())
clearShapes_impl this = do
        hoisted_N83570 <- jpure ((jget (this).animationListArray))
        hoisted_N83545 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
        Control.Monad.void (BasicArrayList.clear ((jindex hoisted_N83570 (hoisted_N83545))))
        jset (this).strokeIndex ((jget (this).nextStroke))
        pure ()


rectangle :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
rectangle object_ a1 a2 a3 a4 = jmethod object_ "rectangle" (\() -> (rectangle_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3 a4

rectangle_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
rectangle_super object_ a1 a2 a3 a4 = (rectangle_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3 a4

rectangle_impl :: GDPrimitiveDrawing -> Int -> Int -> Int -> Int -> IO (())
rectangle_impl this !x !y !x2 !y2 = do
        Control.Monad.void (GDPrimitiveDrawing.draw this False x y x2 y2 1)
        hoisted_N83741 <- (ArrayList.get ((jget (this).strokes)) (jint ((jget (this).strokeIndex) - 2)))
        jset (((javaCast hoisted_N83741 :: Stroke.Stroke))).rectangle (True)
        pure ()


color :: (JavaObjectClass this_) => this_ -> Bool -> Int -> IO (())
color object_ a1 a2 = jmethod object_ "color" (\() -> (color_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2

color_super :: (JavaObjectClass this_) => this_ -> Bool -> Int -> IO (())
color_super object_ a1 a2 = (color_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2

color_impl :: GDPrimitiveDrawing -> Bool -> Int -> IO (())
color_impl this !changeFill !value = do
        if changeFill then do
            jset (this).fill (value)
        else do
            jset (this).outline (value)
        pure ()


draw :: (JavaObjectClass this_) => this_ -> Bool -> Int -> Int -> Int -> Int -> Int -> IO (())
draw object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "draw" (\() -> (draw_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3 a4 a5 a6

draw_super :: (JavaObjectClass this_) => this_ -> Bool -> Int -> Int -> Int -> Int -> Int -> IO (())
draw_super object_ a1 a2 a3 a4 a5 a6 = (draw_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3 a4 a5 a6

draw_impl :: GDPrimitiveDrawing -> Bool -> Int -> Int -> Int -> Int -> Int -> IO (())
draw_impl this !circle !x !y !endX !endY !size = do
        fix $ \loop -> pure () >>= \() -> (ArrayList.size ((jget (this).strokes))) >>= \javaGuardValue_ -> when (javaGuardValue_ <= (jget (this).strokeIndex)) $ javaIteration (loop) $ do
            hoisted_N84122 <- (Stroke.new_)
            Control.Monad.void (ArrayList.add ((jget (this).strokes)) (hoisted_N84122))
        hoisted_N84211 <- (ArrayList.get ((jget (this).strokes)) (jget (this).strokeIndex))
        stroke <- jpure ((javaCast hoisted_N84211 :: Stroke.Stroke))
        jset (this).strokeIndex ((jint ((jget (this).strokeIndex) + 2)))
        jset (stroke).circle (circle)
        jset (stroke).rectangle (False)
        jset (stroke).outlineAlpha ((jget (this).outlineOpacity))
        jset (stroke).x1 (x)
        jset (stroke).y1 (y)
        jset (stroke).x2 (endX)
        jset (stroke).y2 (endY)
        jset (stroke).size ((jmax (1) (size)))
        jset (stroke).fill ((if (jget (this).filled) then (jget (this).fill) else (Prelude.negate 1)))
        jset (stroke).opacity ((jget (this).fillOpacity))
        jset (stroke).outline ((jget (this).outline))
        jset (stroke).thickness ((jget (this).outlineSize))
        hoisted_N84890 <- jpure ((jget (this).animationListArray))
        hoisted_N84865 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
        Control.Monad.void (BasicArrayList.add ((jindex hoisted_N84890 (hoisted_N84865))) stroke)
        pure ()


nextFrame :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame object_ = jmethod object_ "nextFrame" (\() -> (nextFrame_impl (javaCast object_ :: GDPrimitiveDrawing))) ()

nextFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame_super object_ = (nextFrame_impl (javaCast object_ :: GDPrimitiveDrawing))

nextFrame_impl :: GDPrimitiveDrawing -> IO (())
nextFrame_impl this = do
    javaCatchReturn $ do
        readIORef (this).clearBetweenFrames >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N85153 <- jpure ((jget (this).animationListArray))
            hoisted_N85128 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
            jset (this).animationList ((jindex hoisted_N85153 (hoisted_N85128)))
            javaReturn (())
        jset (this).nextStroke (((jget (this).nextStroke) `Data.Bits.xor` 1))
        jset (this).strokeIndex ((jget (this).nextStroke))
        hoisted_N85303 <- jpure ((jget (this).animationListArray))
        hoisted_N85278 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
        jset (this).animationList ((jindex hoisted_N85303 (hoisted_N85278)))
        Control.Monad.void (CircularIndexUtil.next ((jget (this).circularIndexUtil)))
        hoisted_N85392 <- jpure ((jget (this).animationListArray))
        hoisted_N85367 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
        Control.Monad.void (BasicArrayList.clear ((jindex hoisted_N85392 (hoisted_N85367))))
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
            hoisted_N86046 <- jpure ((jget (this).animationListArray))
            hoisted_N86021 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
            Control.Monad.void (BasicArrayList.add ((jindex hoisted_N86046 (hoisted_N86021))) colorAnimation)
            Control.Monad.void (BasicArrayList.add ((jget (this).colorAnimationInUseList)) colorAnimation)
        else do
            hoisted_N85704 <- (BasicArrayList.size ((jget (this).colorAnimationCacheList)))
            hoisted_N85672 <- (BasicArrayList.removeAt ((jget (this).colorAnimationCacheList)) (jint (hoisted_N85704 - 1)))
            colorAnimation <- jpure ((javaCast hoisted_N85672 :: Animation.Animation))
            Control.Monad.void (Animation.setBasicColorP colorAnimation basicColor)
            hoisted_N85839 <- jpure ((jget (this).animationListArray))
            hoisted_N85814 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
            Control.Monad.void (BasicArrayList.add ((jindex hoisted_N85839 (hoisted_N85814))) colorAnimation)
            Control.Monad.void (BasicArrayList.add ((jget (this).colorAnimationInUseList)) colorAnimation)
        pure ()


addFillRectangle :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
addFillRectangle object_ a1 a2 a3 a4 = jmethod object_ "addFillRectangle" (\() -> (addFillRectangle_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3 a4

addFillRectangle_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
addFillRectangle_super object_ a1 a2 a3 a4 = (addFillRectangle_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3 a4

addFillRectangle_impl :: GDPrimitiveDrawing -> Int -> Int -> Int -> Int -> IO (())
addFillRectangle_impl this !x !y !x2 !y2 = do
        (BasicArrayList.size ((jget (this).aRetangleFilledAnimationCacheList))) >>= \javaGuardValue_ -> if (javaGuardValue_ == 0) then do
            rectangleFilledAnimation <- (ARectangleFilledAnimation.new_)
            jset (rectangleFilledAnimation).x (x)
            jset (rectangleFilledAnimation).y (y)
            Control.Monad.void (ARectangleFilledAnimation.setWidth rectangleFilledAnimation (jint (x2 - x)))
            Control.Monad.void (ARectangleFilledAnimation.setHeight rectangleFilledAnimation (jint (y2 - y)))
            hoisted_N86899 <- jpure ((jget (this).animationListArray))
            hoisted_N86874 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
            Control.Monad.void (BasicArrayList.add ((jindex hoisted_N86899 (hoisted_N86874))) rectangleFilledAnimation)
            Control.Monad.void (BasicArrayList.add ((jget (this).aRetangleFilledAnimationInUseList)) rectangleFilledAnimation)
        else do
            hoisted_N86275 <- (BasicArrayList.size ((jget (this).aRetangleFilledAnimationCacheList)))
            hoisted_N86243 <- (BasicArrayList.removeAt ((jget (this).aRetangleFilledAnimationCacheList)) (jint (hoisted_N86275 - 1)))
            rectangleFilledAnimation <- jpure ((javaCast hoisted_N86243 :: ARectangleFilledAnimation.ARectangleFilledAnimation))
            jset (rectangleFilledAnimation).x (x)
            jset (rectangleFilledAnimation).y (y)
            Control.Monad.void (ARectangleFilledAnimation.setWidth rectangleFilledAnimation (jint (x2 - x)))
            Control.Monad.void (ARectangleFilledAnimation.setHeight rectangleFilledAnimation (jint (y2 - y)))
            hoisted_N86551 <- jpure ((jget (this).animationListArray))
            hoisted_N86526 <- (CircularIndexUtil.getIndex ((jget (this).circularIndexUtil)))
            Control.Monad.void (BasicArrayList.add ((jindex hoisted_N86551 (hoisted_N86526))) rectangleFilledAnimation)
            Control.Monad.void (BasicArrayList.add ((jget (this).aRetangleFilledAnimationInUseList)) rectangleFilledAnimation)
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3

paintXY_impl :: GDPrimitiveDrawing -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics !x !y = do
        animationList <- jpure ((jget (this).animationList))
        size <- (BasicArrayList.size animationList)
        index <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jget index) < size) $ javaIteration (do { jset index (jint ((jget index) + 1)); loop }) $ do
            when (javaInstanceOf (jio (BasicArrayList.get animationList (jget index))) "Stroke") $ do
                end <- (GDPrimitiveDrawing.paintStrokes this graphics animationList (jget index) x y)
                when (end > (jget index)) $ do
                    jset index ((jint (end - 1)))
                    throwIO JavaContinue
            hoisted_N87439 <- (BasicArrayList.get animationList (jget index))
            Control.Monad.void (Animation.paintXY (((javaCast hoisted_N87439 :: Animation.Animation))) graphics x y)
        pure ()


paintThreedXYZ :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ object_ a1 a2 a3 a4 = jmethod object_ "paintThreedXYZ" (\() -> (paintThreedXYZ_impl (javaCast object_ :: GDPrimitiveDrawing))) () a1 a2 a3 a4

paintThreedXYZ_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_super object_ a1 a2 a3 a4 = (paintThreedXYZ_impl (javaCast object_ :: GDPrimitiveDrawing)) a1 a2 a3 a4

paintThreedXYZ_impl :: GDPrimitiveDrawing -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_impl this graphics !x !y !z = do
        animationList <- jpure ((jget (this).animationList))
        size <- (BasicArrayList.size animationList)
        animation <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N87855 <- (BasicArrayList.get animationList index)
            jset animation ((javaCast hoisted_N87855 :: Animation.Animation))
            Control.Monad.void (Animation.paintThreedXYZ ((jget animation)) graphics x y z)
        pure ()

-- Java nested class Stroke: move it to its own module Stroke
-- Java nested class Band: move it to its own module Band

