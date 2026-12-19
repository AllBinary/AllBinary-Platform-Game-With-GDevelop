{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.animation.compound
module SliderAnimation (module SliderAnimation, module IndexedAnimation) where

import IndexedAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, dxhack, dxhack_super, dxhack_impl, setFrame, setFrame_super, setFrame_impl, getFrame, getFrame_super, getFrame_impl, getSize, getSize_super, getSize_impl, previousFrame, previousFrame_super, previousFrame_impl, setSequence, setSequence_super, setSequence_impl, getSequence, getSequence_super, getSequence_impl, nextFrame, nextFrame_super, nextFrame_impl, paintXY, paintXY_super, paintXY_impl, paintThreedXYZ, paintThreedXYZ_super, paintThreedXYZ_impl, getAnimationInterfaceArray, getAnimationInterfaceArray_super, getAnimationInterfaceArray_impl, setAnimationInterfaceArray, setAnimationInterfaceArray_super, setAnimationInterfaceArray_impl, setValue, setValue_super, setValue_impl, setValue2, setValue2_super, setValue2_impl, getThumbDx, getThumbDx_super, getThumbDx_impl, getThumbWidth, getThumbWidth_super, getThumbWidth_impl, getValue, getValue_super, getValue_impl, setFocus, setFocus_super, setFocus_impl, animationInterfaceArray, width, height, dx, value, hasFocus)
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
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified CustomTextAnimation -- org.allbinary.animation.text.CustomTextAnimation
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified PrimitiveIntUtil -- org.allbinary.logic.math.PrimitiveIntUtil

default (Int, Int64, Double)

data SliderAnimation = SliderAnimation
    { header_ :: JavaHeader
    , base :: IndexedAnimation.IndexedAnimation
    , animationInterfaceArray :: IORef (JavaArray (IndexedAnimation.IndexedAnimation))
    , width :: IORef (Int)
    , height :: IORef (Int)
    , dx :: IORef (Int)
    , value :: IORef (Int)
    , hasFocus :: IORef (Bool)
    }

instance JavaNull SliderAnimation where
    javaNull = javaNullRecord "SliderAnimation"

instance JavaEquals SliderAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SliderAnimation where
    (==) = jrecordEquals

instance JavaObjectClass SliderAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.compound.SliderAnimation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (IndexedAnimation.IndexedAnimation) a => JavaFieldOf.JFieldOf n SliderAnimation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (JavaArray (IndexedAnimation.IndexedAnimation))) => JavaFieldOf.JFieldOf "animationInterfaceArray" SliderAnimation a where
    jfieldOf object = object.animationInterfaceArray

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" SliderAnimation a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" SliderAnimation a where
    jfieldOf object = object.height

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dx" SliderAnimation a where
    jfieldOf object = object.dx

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "value" SliderAnimation a where
    jfieldOf object = object.value

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hasFocus" SliderAnimation a where
    jfieldOf object = object.hasFocus

newRecord_ :: IO SliderAnimation
newRecord_ = do
    base <- IndexedAnimation.newRecord_
    let header_ = base.header_
    animationInterfaceArray <- newIORef javaNull
    width <- newIORef 0
    height <- newIORef 0
    dx <- newIORef 0
    value <- newIORef 0
    hasFocus <- newIORef False
    let this = SliderAnimation header_ base animationInterfaceArray width height dx value hasFocus
    jregisterLevel header_ this
    jregisterMethod header_ "dxhack" (\() -> dxhack_impl this)
    jregisterMethod header_ "setFrame" (\() -> setFrame_impl this)
    jregisterMethod header_ "getFrame" (\() -> getFrame_impl this)
    jregisterMethod header_ "getSize" (\() -> getSize_impl this)
    jregisterMethod header_ "previousFrame" (\() -> previousFrame_impl this)
    jregisterMethod header_ "setSequence" (\() -> setSequence_impl this)
    jregisterMethod header_ "getSequence" (\() -> getSequence_impl this)
    jregisterMethod header_ "nextFrame" (\() -> nextFrame_impl this)
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    jregisterMethod header_ "paintThreedXYZ" (\() -> paintThreedXYZ_impl this)
    jregisterMethod header_ "getAnimationInterfaceArray" (\() -> getAnimationInterfaceArray_impl this)
    jregisterMethod header_ "setAnimationInterfaceArray" (\() -> setAnimationInterfaceArray_impl this)
    jregisterMethod header_ "setValue" (\() -> setValue_impl this)
    jregisterMethod header_ "setValue2" (\() -> setValue2_impl this)
    jregisterMethod header_ "getThumbDx" (\() -> getThumbDx_impl this)
    jregisterMethod header_ "getThumbWidth" (\() -> getThumbWidth_impl this)
    jregisterMethod header_ "getValue" (\() -> getValue_impl this)
    jregisterMethod header_ "setFocus" (\() -> setFocus_impl this)
    pure this

initFields_ :: SliderAnimation -> IO ()
initFields_ this = do
    pure ()

new_4 :: JavaArray (IndexedAnimation.IndexedAnimation) -> Int -> Int -> AnimationBehavior.AnimationBehavior -> IO SliderAnimation
new_4 animationInterfaceArray width height animationBehavior = do
    this <- newRecord_
    init_4 this animationInterfaceArray width height animationBehavior
    pure this

init_4 :: SliderAnimation -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int -> Int -> AnimationBehavior.AnimationBehavior -> IO ()
init_4 this animationInterfaceArray width height animationBehavior = do
        IndexedAnimation.init_1 this.base (animationBehavior)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).animationInterfaceArray (animationInterfaceArray)
        assignedValue <- (IndexedAnimation.getDx ((jindex ((jget (this).animationInterfaceArray)) (3))))
        jset (this).dx (assignedValue)
        jset (this).width (width)
        jset (this).height (height)
        animation <- jpure ((javaCast (jindex ((jget (this).animationInterfaceArray)) (4)) :: Animation.Animation))
        readIORef SWTUtil.isSWT >>= \javaGuardValue_ -> if javaGuardValue_ then do
            h <- (SliderAnimation.dxhack this)
            Control.Monad.void (Animation.setDy animation (((Prelude.negate h) `quot` 3) * 2))
        else do
            h <- (SliderAnimation.dxhack this)
            Control.Monad.void (Animation.setDy animation ((Prelude.negate h) + ((h `quot` 10))))
        pure ()


dxhack :: (JavaObjectClass this_) => this_ -> IO (Int)
dxhack object_ = jmethod object_ "dxhack" (\() -> (dxhack_impl (javaCast object_ :: SliderAnimation))) ()

dxhack_super :: (JavaObjectClass this_) => this_ -> IO (Int)
dxhack_super object_ = (dxhack_impl (javaCast object_ :: SliderAnimation))

dxhack_impl :: SliderAnimation -> IO (Int)
dxhack_impl this = do
    javaCatchReturn $ do
        (J2MEUtil.isHTML) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((((jget (this).height) * 2) `quot` 3)) :: Int32) :: Int) :: Int)
        else do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).height)) :: Int32) :: Int) :: Int)


setFrame :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFrame object_ a1 = jmethod object_ "setFrame" (\() -> (setFrame_impl (javaCast object_ :: SliderAnimation))) () a1

setFrame_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFrame_super object_ a1 = (setFrame_impl (javaCast object_ :: SliderAnimation)) a1

setFrame_impl :: SliderAnimation -> Int -> IO (())
setFrame_impl this frameIndex = do
        index <- newIORef =<< jpure ((jlength (jget (this).animationInterfaceArray)) :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jpreIncrement index (Prelude.subtract 1)) >= 0) $ javaIteration (do { loop }) $ do
            Control.Monad.void (IndexedAnimation.setFrame ((jindex ((jget (this).animationInterfaceArray)) ((jget index)))) frameIndex)
        pure ()


getFrame :: (JavaObjectClass this_) => this_ -> IO (Int)
getFrame object_ = jmethod object_ "getFrame" (\() -> (getFrame_impl (javaCast object_ :: SliderAnimation))) ()

getFrame_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getFrame_super object_ = (getFrame_impl (javaCast object_ :: SliderAnimation))

getFrame_impl :: SliderAnimation -> IO (Int)
getFrame_impl this = do
        (IndexedAnimation.getFrame ((jindex ((jget (this).animationInterfaceArray)) (0))))


getSize :: (JavaObjectClass this_) => this_ -> IO (Int)
getSize object_ = jmethod object_ "getSize" (\() -> (getSize_impl (javaCast object_ :: SliderAnimation))) ()

getSize_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getSize_super object_ = (getSize_impl (javaCast object_ :: SliderAnimation))

getSize_impl :: SliderAnimation -> IO (Int)
getSize_impl this = do
        (IndexedAnimation.getSize ((jindex ((jget (this).animationInterfaceArray)) (0))))


previousFrame :: (JavaObjectClass this_) => this_ -> IO (())
previousFrame object_ = jmethod object_ "previousFrame" (\() -> (previousFrame_impl (javaCast object_ :: SliderAnimation))) ()

previousFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
previousFrame_super object_ = (previousFrame_impl (javaCast object_ :: SliderAnimation))

previousFrame_impl :: SliderAnimation -> IO (())
previousFrame_impl this = do
        index <- newIORef =<< jpure ((jlength (jget (this).animationInterfaceArray)) :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jpreIncrement index (Prelude.subtract 1)) >= 0) $ javaIteration (do { loop }) $ do
            Control.Monad.void (IndexedAnimation.previousFrame ((jindex ((jget (this).animationInterfaceArray)) ((jget index)))))
        pure ()


setSequence :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (())
setSequence object_ a1 = jmethod object_ "setSequence" (\() -> (setSequence_impl (javaCast object_ :: SliderAnimation))) () a1

setSequence_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (())
setSequence_super object_ a1 = (setSequence_impl (javaCast object_ :: SliderAnimation)) a1

setSequence_impl :: SliderAnimation -> JavaArray (Int) -> IO (())
setSequence_impl this sequence = do
        pure ()


getSequence :: (JavaObjectClass this_) => this_ -> IO (JavaArray (Int))
getSequence object_ = jmethod object_ "getSequence" (\() -> (getSequence_impl (javaCast object_ :: SliderAnimation))) ()

getSequence_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (Int))
getSequence_super object_ = (getSequence_impl (javaCast object_ :: SliderAnimation))

getSequence_impl :: SliderAnimation -> IO (JavaArray (Int))
getSequence_impl this = do
        (PrimitiveIntUtil.getArrayInstance)


-- throws Exception
nextFrame :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame object_ = jmethod object_ "nextFrame" (\() -> (nextFrame_impl (javaCast object_ :: SliderAnimation))) ()

nextFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame_super object_ = (nextFrame_impl (javaCast object_ :: SliderAnimation))

nextFrame_impl :: SliderAnimation -> IO (())
nextFrame_impl this = do
        index <- newIORef =<< jpure ((jlength (jget (this).animationInterfaceArray)) :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jpreIncrement index (Prelude.subtract 1)) >= 0) $ javaIteration (do { loop }) $ do
            Control.Monad.void (IndexedAnimation.nextFrame ((jindex ((jget (this).animationInterfaceArray)) ((jget index)))))
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: SliderAnimation))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: SliderAnimation)) a1 a2 a3

paintXY_impl :: SliderAnimation -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        size <- jpure ((jlength (jget (this).animationInterfaceArray)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (IndexedAnimation.paintXY ((jindex ((jget (this).animationInterfaceArray)) (index))) graphics x y)
        pure ()


paintThreedXYZ :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ object_ a1 a2 a3 a4 = jmethod object_ "paintThreedXYZ" (\() -> (paintThreedXYZ_impl (javaCast object_ :: SliderAnimation))) () a1 a2 a3 a4

paintThreedXYZ_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_super object_ a1 a2 a3 a4 = (paintThreedXYZ_impl (javaCast object_ :: SliderAnimation)) a1 a2 a3 a4

paintThreedXYZ_impl :: SliderAnimation -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_impl this graphics x y z = do
        size <- jpure ((jlength (jget (this).animationInterfaceArray)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (IndexedAnimation.paintThreedXYZ ((jindex ((jget (this).animationInterfaceArray)) (index))) graphics x y z)
        pure ()


getAnimationInterfaceArray :: (JavaObjectClass this_) => this_ -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
getAnimationInterfaceArray object_ = jmethod object_ "getAnimationInterfaceArray" (\() -> (getAnimationInterfaceArray_impl (javaCast object_ :: SliderAnimation))) ()

getAnimationInterfaceArray_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
getAnimationInterfaceArray_super object_ = (getAnimationInterfaceArray_impl (javaCast object_ :: SliderAnimation))

getAnimationInterfaceArray_impl :: SliderAnimation -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
getAnimationInterfaceArray_impl this = do
        jpure ((jget (this).animationInterfaceArray))


setAnimationInterfaceArray :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationInterfaceArray object_ a1 = jmethod object_ "setAnimationInterfaceArray" (\() -> (setAnimationInterfaceArray_impl (javaCast object_ :: SliderAnimation))) () a1

setAnimationInterfaceArray_super :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationInterfaceArray_super object_ a1 = (setAnimationInterfaceArray_impl (javaCast object_ :: SliderAnimation)) a1

setAnimationInterfaceArray_impl :: SliderAnimation -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationInterfaceArray_impl this animationInterfaceArray = do
        jset (this).animationInterfaceArray (animationInterfaceArray)
        pure ()


setValue :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setValue object_ a1 = jmethod object_ "setValue" (\() -> (setValue_impl (javaCast object_ :: SliderAnimation))) () a1

setValue_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setValue_super object_ a1 = (setValue_impl (javaCast object_ :: SliderAnimation)) a1

setValue_impl :: SliderAnimation -> Int -> IO (())
setValue_impl this value = do
        when ((value >= 0) && (value < 101)) $ do
            jset (this).value (value)
            newDx <- jpure (((jget (this).dx) + (((value * (jget (this).width)) `quot` 100))))
            Control.Monad.void (IndexedAnimation.setDx ((jindex ((jget (this).animationInterfaceArray)) (3))) newDx)
            customTextAnimation <- jpure (((javaCast (jindex ((jget (this).animationInterfaceArray)) (4)) :: CustomTextAnimation.CustomTextAnimation)))
            Control.Monad.void (CustomTextAnimation.setText customTextAnimation (javaToString (jget (this).value)))
            Control.Monad.void (CustomTextAnimation.setDx customTextAnimation ((newDx + (((jio (SliderAnimation.getThumbWidth this)) `quot` 2))) - (((jio (CustomTextAnimation.getWidth customTextAnimation)) `quot` 2))))
        pure ()


setValue2 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setValue2 object_ a1 = jmethod object_ "setValue2" (\() -> (setValue2_impl (javaCast object_ :: SliderAnimation))) () a1

setValue2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setValue2_super object_ a1 = (setValue2_impl (javaCast object_ :: SliderAnimation)) a1

setValue2_impl :: SliderAnimation -> Int -> IO (())
setValue2_impl this thumbX = do
        usedThumbX <- newIORef =<< jpure (thumbX :: Int)
        maxX <- jpure ((jget (this).width))
        if ((thumbX >= (jget (this).dx)) && (thumbX < ((jget (this).dx) + (jget (this).width)))) then do
            pure ()
        else if (thumbX < 0) then do
            jset usedThumbX (0)
        else when (thumbX > maxX) $ do
            jset usedThumbX (maxX)
        value <- newIORef =<< jpure ((((100 * (jget usedThumbX)) `quot` (jget (this).width))) :: Int)
        readIORef value >>= \javaGuardValue_ -> when (javaGuardValue_ > 100) $ do
            jset value (100)
        Control.Monad.void (SliderAnimation.setValue this (jget value))
        pure ()


getThumbDx :: (JavaObjectClass this_) => this_ -> IO (Int)
getThumbDx object_ = jmethod object_ "getThumbDx" (\() -> (getThumbDx_impl (javaCast object_ :: SliderAnimation))) ()

getThumbDx_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getThumbDx_super object_ = (getThumbDx_impl (javaCast object_ :: SliderAnimation))

getThumbDx_impl :: SliderAnimation -> IO (Int)
getThumbDx_impl this = do
        (IndexedAnimation.getDx ((jindex ((jget (this).animationInterfaceArray)) (3))))


getThumbWidth :: (JavaObjectClass this_) => this_ -> IO (Int)
getThumbWidth object_ = jmethod object_ "getThumbWidth" (\() -> (getThumbWidth_impl (javaCast object_ :: SliderAnimation))) ()

getThumbWidth_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getThumbWidth_super object_ = (getThumbWidth_impl (javaCast object_ :: SliderAnimation))

getThumbWidth_impl :: SliderAnimation -> IO (Int)
getThumbWidth_impl this = do
        (IndexedAnimation.getWidth ((jindex ((jget (this).animationInterfaceArray)) (3))))


getValue :: (JavaObjectClass this_) => this_ -> IO (Int)
getValue object_ = jmethod object_ "getValue" (\() -> (getValue_impl (javaCast object_ :: SliderAnimation))) ()

getValue_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getValue_super object_ = (getValue_impl (javaCast object_ :: SliderAnimation))

getValue_impl :: SliderAnimation -> IO (Int)
getValue_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).value)) :: Int32) :: Int))


setFocus :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFocus object_ a1 = jmethod object_ "setFocus" (\() -> (setFocus_impl (javaCast object_ :: SliderAnimation))) () a1

setFocus_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFocus_super object_ a1 = (setFocus_impl (javaCast object_ :: SliderAnimation)) a1

setFocus_impl :: SliderAnimation -> Bool -> IO (())
setFocus_impl this hasFocus = do
        jset (this).hasFocus (hasFocus)
        pure ()


