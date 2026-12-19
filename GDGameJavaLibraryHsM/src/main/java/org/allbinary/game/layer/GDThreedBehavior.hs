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
module GDThreedBehavior (module GDThreedBehavior, module GDTwodBehavior) where

import GDTwodBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, updateRotation, updateRotation_super, updateRotation_impl, setRotationZ, setRotationZ_super, setRotationZ_impl, rotationAnimationInterfaceArray, rotationRemainderZ)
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
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified GDTwodBehavior

default (Int, Int64, Double)

data GDThreedBehavior = GDThreedBehavior
    { header_ :: JavaHeader
    , base :: GDTwodBehavior.GDTwodBehavior
    , rotationAnimationInterfaceArray :: IORef (JavaArray (RotationAnimation.RotationAnimation))
    , rotationRemainderZ :: IORef (Float)
    }

instance JavaNull GDThreedBehavior where
    javaNull = javaNullRecord "GDThreedBehavior"

instance JavaEquals GDThreedBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDThreedBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDThreedBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDThreedBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDTwodBehavior.GDTwodBehavior) a => JavaFieldOf.JFieldOf n GDThreedBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (JavaArray (RotationAnimation.RotationAnimation))) => JavaFieldOf.JFieldOf "rotationAnimationInterfaceArray" GDThreedBehavior a where
    jfieldOf object = object.rotationAnimationInterfaceArray

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "rotationRemainderZ" GDThreedBehavior a where
    jfieldOf object = object.rotationRemainderZ

newRecord_ :: IO GDThreedBehavior
newRecord_ = do
    base <- GDTwodBehavior.newRecord_
    let header_ = base.header_
    rotationAnimationInterfaceArray <- newIORef javaNull
    rotationRemainderZ <- newIORef 0.0
    let this = GDThreedBehavior header_ base rotationAnimationInterfaceArray rotationRemainderZ
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "updateRotation" (\() -> updateRotation_impl this)
    jregisterMethod header_ "setRotationZ" (\() -> setRotationZ_impl this)
    pure this

initFields_ :: GDThreedBehavior -> IO ()
initFields_ this = do
    pure ()

new_2 :: GDAnimationBehaviorBase.GDAnimationBehaviorBase -> JavaArray (RotationAnimation.RotationAnimation) -> IO GDThreedBehavior
new_2 animationBehavior rotationAnimationInterfaceArray = do
    this <- newRecord_
    init_2 this animationBehavior rotationAnimationInterfaceArray
    pure this

init_2 :: GDThreedBehavior -> GDAnimationBehaviorBase.GDAnimationBehaviorBase -> JavaArray (RotationAnimation.RotationAnimation) -> IO ()
init_2 this animationBehavior rotationAnimationInterfaceArray = do
        GDTwodBehavior.init_1 this.base (animationBehavior)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).rotationAnimationInterfaceArray (rotationAnimationInterfaceArray)
        pure ()


-- throws Exception
reset :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
reset object_ a1 a2 = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDThreedBehavior))) () a1 a2

reset_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
reset_super object_ a1 a2 = (reset_impl (javaCast object_ :: GDThreedBehavior)) a1 a2

reset_impl :: GDThreedBehavior -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
reset_impl this gameLayer gdObject = do
        Control.Monad.void (GDTwodBehavior.reset_super this.base gameLayer gdObject)
        jset (this).rotationRemainderZ (0.0)
        pure ()


updateRotation :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
updateRotation object_ a1 a2 = jmethod object_ "updateRotation" (\() -> (updateRotation_impl (javaCast object_ :: GDThreedBehavior))) () a1 a2

updateRotation_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
updateRotation_super object_ a1 a2 = (updateRotation_impl (javaCast object_ :: GDThreedBehavior)) a1 a2

updateRotation_impl :: GDThreedBehavior -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
updateRotation_impl this gameLayer timeDelta = do
        Control.Monad.void (GDTwodBehavior.updateRotation_super this.base gameLayer timeDelta)
        gdObject <- jpure ((jget (gameLayer).gdObject))
        newPortion <- jpure (((((jget (gdObject).rotationZP) * (Prelude.fromIntegral timeDelta)) / 1000.0)))
        jset (this).rotationRemainderZ (((jget (this).rotationRemainderZ) + newPortion))
        angleAdjustment <- jpure ((Prelude.truncate (jget (this).rotationRemainderZ)))
        if ((Prelude.fromIntegral angleAdjustment :: Int) /= 0) then do
            jset (gdObject).angleP ((Prelude.fromIntegral ((((Prelude.fromIntegral (jget (gdObject).angleP) :: Int) + (Prelude.fromIntegral angleAdjustment :: Int)) :: Int))))
            Control.Monad.void (GDThreedBehavior.setRotationZ this gdObject angleAdjustment)
            jset (this).rotationRemainderZ (((jget (this).rotationRemainderZ) - (Prelude.fromIntegral angleAdjustment)))
        else do
            pure ()
        pure ()


setRotationZ :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Int16 -> IO (())
setRotationZ object_ a1 a2 = jmethod object_ "setRotationZ" (\() -> (setRotationZ_impl (javaCast object_ :: GDThreedBehavior))) () a1 a2

setRotationZ_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Int16 -> IO (())
setRotationZ_super object_ a1 a2 = (setRotationZ_impl (javaCast object_ :: GDThreedBehavior)) a1 a2

setRotationZ_impl :: GDThreedBehavior -> GDObject.GDObject -> Int16 -> IO (())
setRotationZ_impl this gdObject angleAdjustment = do
        rotationAnimation <- jpure ((jindex ((jget (this).rotationAnimationInterfaceArray)) ((jget (gdObject).animation))))
        if ((Prelude.fromIntegral angleAdjustment :: Int) > 0) then do
            value <- newIORef =<< jpure (angleAdjustment :: Int16)
            fix $ \loop -> pure () >>= \() -> readIORef value >>= \javaGuardValue_ -> when ((Prelude.fromIntegral javaGuardValue_ :: Int) > 0) $ javaIteration (loop) $ do
                Control.Monad.void (RotationAnimation.nextRotationZ rotationAnimation)
                jset value ((jget value) - 1)
        else do
            value <- newIORef =<< jpure (angleAdjustment :: Int16)
            fix $ \loop -> pure () >>= \() -> readIORef value >>= \javaGuardValue_ -> when ((Prelude.fromIntegral javaGuardValue_ :: Int) < 0) $ javaIteration (loop) $ do
                Control.Monad.void (RotationAnimation.previousRotationZ rotationAnimation)
                jset value ((jget value) + 1)
        pure ()


