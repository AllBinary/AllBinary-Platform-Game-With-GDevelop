{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
module GDSoftJoystickAnimationBehavior (module GDSoftJoystickAnimationBehavior, module GDAnimationBehaviorBase) where

import GDAnimationBehaviorBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl, set, set_super, set_impl, touchMotionGestureFactory, initialX, initialY)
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
import qualified SoftJoystickInterface -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified SimultaneousCompoundIndexedAnimation -- org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified GDAnimationBehaviorBase

default (Int, Int64, Double)

data GDSoftJoystickAnimationBehavior = GDSoftJoystickAnimationBehavior
    { header_ :: JavaHeader
    , base :: GDAnimationBehaviorBase.GDAnimationBehaviorBase
    , touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)
    , initialX :: IORef (Int)
    , initialY :: IORef (Int)
    }

instance JavaNull GDSoftJoystickAnimationBehavior where
    javaNull = javaNullRecord "GDSoftJoystickAnimationBehavior"

instance JavaEquals GDSoftJoystickAnimationBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSoftJoystickAnimationBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDSoftJoystickAnimationBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDAnimationBehaviorBase.GDAnimationBehaviorBase) a => JavaFieldOf.JFieldOf n GDSoftJoystickAnimationBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (TouchMotionGestureFactory.TouchMotionGestureFactory)) => JavaFieldOf.JFieldOf "touchMotionGestureFactory" GDSoftJoystickAnimationBehavior a where
    jfieldOf object = object.touchMotionGestureFactory

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "initialX" GDSoftJoystickAnimationBehavior a where
    jfieldOf object = object.initialX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "initialY" GDSoftJoystickAnimationBehavior a where
    jfieldOf object = object.initialY

newRecord_ :: IO GDSoftJoystickAnimationBehavior
newRecord_ = do
    base <- GDAnimationBehaviorBase.newRecord_
    let header_ = base.header_
    touchMotionGestureFactory <- newIORef javaNull
    initialX <- newIORef 0
    initialY <- newIORef 0
    let this = GDSoftJoystickAnimationBehavior header_ base touchMotionGestureFactory initialX initialY
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    pure this

initFields_ :: GDSoftJoystickAnimationBehavior -> IO ()
initFields_ this = do
    jset this.touchMotionGestureFactory =<< (TouchMotionGestureFactory.getInstance)
    pure ()

new_ :: IO GDSoftJoystickAnimationBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSoftJoystickAnimationBehavior -> IO ()
init_ this = do
    GDAnimationBehaviorBase.init_ this.base
    initFields_ this


init :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init object_ a1 a2 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDSoftJoystickAnimationBehavior))) () a1 a2

init_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init_super object_ a1 a2 = (init_impl (javaCast object_ :: GDSoftJoystickAnimationBehavior)) a1 a2

init_impl :: GDSoftJoystickAnimationBehavior -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init_impl this gdObject animationInterfaceFactoryInterfaceArray = do
        indexedAnimationArray <- (GDAnimationBehaviorBase.init_super this.base gdObject animationInterfaceFactoryInterfaceArray)
        simultaneousCompoundIndexedAnimation <- jpure ((javaCast (jindex indexedAnimationArray (0)) :: SimultaneousCompoundIndexedAnimation.SimultaneousCompoundIndexedAnimation))
        hoisted_N66114 <- (SimultaneousCompoundIndexedAnimation.getAnimationInterfaceArray simultaneousCompoundIndexedAnimation)
        animation <- jpure ((jindex hoisted_N66114 (1)))
        (GDConfig.isFingerControls ((jio (GDConfig.getInstance)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (Animation.setDx animation (jishr (jget (gdObject).width) 2))
            Control.Monad.void (Animation.setDy animation (jishr (jget (gdObject).height) 2))
        assignedValue <- (Animation.getDx animation)
        jset (this).initialX (assignedValue)
        assignedValue <- (Animation.getDy animation)
        jset (this).initialY (assignedValue)
        jpure (indexedAnimationArray)


-- throws Exception
set :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
set object_ a1 a2 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDSoftJoystickAnimationBehavior))) () a1 a2

set_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
set_super object_ a1 a2 = (set_impl (javaCast object_ :: GDSoftJoystickAnimationBehavior)) a1 a2

set_impl :: GDSoftJoystickAnimationBehavior -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
set_impl this gameLayer gdObject = do
        hoisted_N66496 <- (GDGameLayer.getIndexedAnimationInterfaceArray gameLayer)
        simultaneousCompoundIndexedAnimation <- jpure ((javaCast (jindex hoisted_N66496 (0)) :: SimultaneousCompoundIndexedAnimation.SimultaneousCompoundIndexedAnimation))
        hoisted_N66563 <- (SimultaneousCompoundIndexedAnimation.getAnimationInterfaceArray simultaneousCompoundIndexedAnimation)
        animation <- jpure ((jindex hoisted_N66563 (1)))
        softJoystickInterface <- jpure ((javaCast gdObject :: SoftJoystickInterface.SoftJoystickInterface))
        point <- (SoftJoystickInterface.getPoint softJoystickInterface)
        if (point == (jget ((jio (PointFactory.getInstance))).zERO_ZERO)) then do
            Control.Monad.void (Animation.setDx animation (jget (this).initialX))
            Control.Monad.void (Animation.setDy animation (jget (this).initialY))
        else do
            hoisted_N66777 <- (GPoint.getX point)
            hoisted_N66793 <- (GDGameLayer.getXP gameLayer)
            hoisted_N66817 <- (GDGameLayer.getWidth gameLayer)
            Control.Monad.void (Animation.setDx animation (jint ((jint (hoisted_N66777 - hoisted_N66793)) - ((jishr hoisted_N66817 2)))))
            hoisted_N66871 <- (GPoint.getY point)
            hoisted_N66887 <- (GDGameLayer.getYP gameLayer)
            hoisted_N66911 <- (GDGameLayer.getHeight gameLayer)
            Control.Monad.void (Animation.setDy animation (jint ((jint (hoisted_N66871 - hoisted_N66887)) - ((jishr hoisted_N66911 2)))))
        pure ()


