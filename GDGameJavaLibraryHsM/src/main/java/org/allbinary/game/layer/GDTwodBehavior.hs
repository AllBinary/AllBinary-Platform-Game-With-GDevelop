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
module GDTwodBehavior where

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
import qualified GDAnimationBehaviorBase -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified RotationAnimation -- org.allbinary.animation.RotationAnimation
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker

default (Int, Int64, Double)

data GDTwodBehavior = GDTwodBehavior
    { header_ :: JavaHeader
    , animationBehavior :: IORef (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
    , rotationRemainder :: IORef (Float)
    }

instance JavaNull GDTwodBehavior where
    javaNull = javaNullRecord "GDTwodBehavior"

instance JavaEquals GDTwodBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTwodBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDTwodBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDTwodBehavior"

instance (a ~ (GDAnimationBehaviorBase.GDAnimationBehaviorBase)) => JavaFieldOf.JFieldOf "animationBehavior" GDTwodBehavior a where
    jfieldOf object = object.animationBehavior

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "rotationRemainder" GDTwodBehavior a where
    jfieldOf object = object.rotationRemainder

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTwodBehavior
newRecord_ = do
    header_ <- newJavaHeader
    animationBehavior <- newIORef javaNull
    rotationRemainder <- newIORef 0.0
    let this = GDTwodBehavior header_ animationBehavior rotationRemainder
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "updateRotation" (\() -> updateRotation_impl this)
    jregisterMethod header_ "getAnimationBehavior" (\() -> getAnimationBehavior_impl this)
    pure this

initFields_ :: GDTwodBehavior -> IO ()
initFields_ this = do
    pure ()

new_1 :: GDAnimationBehaviorBase.GDAnimationBehaviorBase -> IO GDTwodBehavior
new_1 animationBehavior = do
    this <- newRecord_
    init_1 this animationBehavior
    pure this

init_1 :: GDTwodBehavior -> GDAnimationBehaviorBase.GDAnimationBehaviorBase -> IO ()
init_1 this animationBehavior = do
        initFields_ this
        jset (this).animationBehavior (animationBehavior)
        pure ()


process :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> RotationAnimation.RotationAnimation -> IO (())
process object_ a1 a2 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: GDTwodBehavior))) () a1 a2

process_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> RotationAnimation.RotationAnimation -> IO (())
process_super object_ a1 a2 = (process_impl (javaCast object_ :: GDTwodBehavior)) a1 a2

process_impl :: GDTwodBehavior -> GDObject.GDObject -> RotationAnimation.RotationAnimation -> IO (())
process_impl this gdObject rotationAnimation = do
        pure ()


-- throws Exception
reset :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
reset object_ a1 a2 = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDTwodBehavior))) () a1 a2

reset_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
reset_super object_ a1 a2 = (reset_impl (javaCast object_ :: GDTwodBehavior)) a1 a2

reset_impl :: GDTwodBehavior -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
reset_impl this gameLayer gdObject = do
        jset (this).rotationRemainder (0.0)
        Control.Monad.void (GDAnimationBehaviorBase.set ((jget (this).animationBehavior)) gameLayer gdObject)
        pure ()


updateRotation :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
updateRotation object_ a1 a2 = jmethod object_ "updateRotation" (\() -> (updateRotation_impl (javaCast object_ :: GDTwodBehavior))) () a1 a2

updateRotation_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
updateRotation_super object_ a1 a2 = (updateRotation_impl (javaCast object_ :: GDTwodBehavior)) a1 a2

updateRotation_impl :: GDTwodBehavior -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
updateRotation_impl this gameLayer timeDelta = do
        gdObject <- jpure ((jget (gameLayer).gdObject))
        newPortion <- jpure (((((jget (gdObject).rotationP) * (Prelude.fromIntegral timeDelta)) / 1000.0)))
        jset (this).rotationRemainder (((jget (this).rotationRemainder) + newPortion))
        angleAdjustment <- jpure ((Prelude.truncate (jget (this).rotationRemainder)))
        if ((Prelude.fromIntegral angleAdjustment :: Int) /= 0) then do
            adjustedAngle2 <- newIORef =<< jpure ((((Prelude.fromIntegral (jget (gdObject).angleP) :: Int) + (Prelude.fromIntegral angleAdjustment :: Int)) :: Int) :: Int)
            fix $ \loop -> pure () >>= \() -> readIORef adjustedAngle2 >>= \javaGuardValue_ -> when (javaGuardValue_ > 359) $ javaIteration (loop) $ do
                jset adjustedAngle2 (((jget adjustedAngle2) - 360))
            fix $ \loop -> pure () >>= \() -> readIORef adjustedAngle2 >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ javaIteration (loop) $ do
                jset adjustedAngle2 (((jget adjustedAngle2) + 360))
            Control.Monad.void (GDObject.setAngle_j1 gdObject (Prelude.fromIntegral (jget adjustedAngle2)))
            jset (gdObject).angleP ((Prelude.fromIntegral (jget adjustedAngle2)))
            Control.Monad.void (GDAnimationBehaviorBase.setRotation ((jio (GDTwodBehavior.getAnimationBehavior this))) gameLayer angleAdjustment)
            jset (this).rotationRemainder (((jget (this).rotationRemainder) - (Prelude.fromIntegral angleAdjustment)))
        else do
            pure ()
        pure ()


getAnimationBehavior :: (JavaObjectClass this_) => this_ -> IO (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
getAnimationBehavior object_ = jmethod object_ "getAnimationBehavior" (\() -> (getAnimationBehavior_impl (javaCast object_ :: GDTwodBehavior))) ()

getAnimationBehavior_super :: (JavaObjectClass this_) => this_ -> IO (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
getAnimationBehavior_super object_ = (getAnimationBehavior_impl (javaCast object_ :: GDTwodBehavior))

getAnimationBehavior_impl :: GDTwodBehavior -> IO (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
getAnimationBehavior_impl this = do
        jpure ((jget (this).animationBehavior))


