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
module GDRotationBehavior (module GDRotationBehavior, module GDAnimationBehaviorBase) where

import GDAnimationBehaviorBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl, setAnimationArray, setAnimationArray_super, setAnimationArray_impl, getRotationAnimationInterfaceArray, getRotationAnimationInterfaceArray_super, getRotationAnimationInterfaceArray_impl, set, set_super, set_impl, setRotation, setRotation_super, setRotation_impl, toString, toString_super, toString_impl, frameUtil, rotationAnimationInterfaceArrayP)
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
import qualified GDGameLayer -- same package or java.lang
import qualified LogUtil -- same package or java.lang
import qualified AngleInfo -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified RotationAnimation -- org.allbinary.animation.RotationAnimation
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GraphicsStrings -- org.allbinary.graphics.GraphicsStrings
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified FrameUtil -- org.allbinary.math.FrameUtil
import qualified GDAnimationBehaviorBase

default (Int, Int64, Double)

data GDRotationBehavior = GDRotationBehavior
    { header_ :: JavaHeader
    , base :: GDAnimationBehaviorBase.GDAnimationBehaviorBase
    , frameUtil :: IORef (FrameUtil.FrameUtil)
    , rotationAnimationInterfaceArrayP :: IORef (JavaArray (RotationAnimation.RotationAnimation))
    }

instance JavaNull GDRotationBehavior where
    javaNull = javaNullRecord "GDRotationBehavior"

instance JavaEquals GDRotationBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRotationBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDRotationBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDRotationBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDAnimationBehaviorBase.GDAnimationBehaviorBase) a => JavaFieldOf.JFieldOf n GDRotationBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (FrameUtil.FrameUtil)) => JavaFieldOf.JFieldOf "frameUtil" GDRotationBehavior a where
    jfieldOf object = object.frameUtil

instance (a ~ (JavaArray (RotationAnimation.RotationAnimation))) => JavaFieldOf.JFieldOf "rotationAnimationInterfaceArrayP" GDRotationBehavior a where
    jfieldOf object = object.rotationAnimationInterfaceArrayP

newRecord_ :: IO GDRotationBehavior
newRecord_ = do
    base <- GDAnimationBehaviorBase.newRecord_
    let header_ = base.header_
    frameUtil <- newIORef javaNull
    rotationAnimationInterfaceArrayP <- newIORef javaNull
    let this = GDRotationBehavior header_ base frameUtil rotationAnimationInterfaceArrayP
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "setAnimationArray" (\() -> setAnimationArray_impl this)
    jregisterMethod header_ "getRotationAnimationInterfaceArray" (\() -> getRotationAnimationInterfaceArray_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "setRotation" (\() -> setRotation_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: GDRotationBehavior -> IO ()
initFields_ this = do
    jset this.frameUtil =<< (FrameUtil.getInstance)
    jset this.rotationAnimationInterfaceArrayP ((jget ((jio (NullRotationAnimationFactory.getFactoryInstance))).nULL_ROTATION_ANIMATION_ARRAY))
    pure ()

new_ :: IO GDRotationBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRotationBehavior -> IO ()
init_ this = do
    GDAnimationBehaviorBase.init_ this.base
    initFields_ this


init :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init object_ a1 a2 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDRotationBehavior))) () a1 a2

init_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init_super object_ a1 a2 = (init_impl (javaCast object_ :: GDRotationBehavior)) a1 a2

init_impl :: GDRotationBehavior -> GDObject.GDObject -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
init_impl this gdObject animationInterfaceFactoryInterfaceArray = do
        size <- jpure ((jlength animationInterfaceFactoryInterfaceArray))
        initIndexedAnimationInterfaceArray <- jpure ((jnewArray (size) javaNull))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Exception.handle (\(e :: JavaException) -> do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put ((jget (this).base.logUtil)) (jio (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jio (AnimationInterfaceFactoryInterface.toString ((jindex animationInterfaceFactoryInterfaceArray (index)))))))) " index: "))) index))))) this (jget (commonStrings).cONSTRUCTOR) e)
                Control.Monad.void (LogUtil.put ((jget (this).base.logUtil)) (jio (GDObject.toString gdObject)) this (jget (commonStrings).cONSTRUCTOR) e)
                ) $ do
                jsetIndex initIndexedAnimationInterfaceArray (index) ((javaCast (jio (AnimationInterfaceFactoryInterface.getInstance ((jindex animationInterfaceFactoryInterfaceArray (index))) 0)) :: RotationAnimation.RotationAnimation))
        jset (this).rotationAnimationInterfaceArrayP (initIndexedAnimationInterfaceArray)
        jpure (jarrayFromList [javaCast (jindex initIndexedAnimationInterfaceArray i) | i <- [0 .. size - 1]])


setAnimationArray :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationArray object_ a1 = jmethod object_ "setAnimationArray" (\() -> (setAnimationArray_impl (javaCast object_ :: GDRotationBehavior))) () a1

setAnimationArray_super :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationArray_super object_ a1 = (setAnimationArray_impl (javaCast object_ :: GDRotationBehavior)) a1

setAnimationArray_impl :: GDRotationBehavior -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setAnimationArray_impl this rotationAnimationInterfaceArray = do
        jset (this).rotationAnimationInterfaceArrayP ((jarrayFromList [javaCast (jindex rotationAnimationInterfaceArray i) | i <- [0 .. jlength rotationAnimationInterfaceArray - 1]]))
        pure ()


getRotationAnimationInterfaceArray :: (JavaObjectClass this_) => this_ -> IO (JavaArray (RotationAnimation.RotationAnimation))
getRotationAnimationInterfaceArray object_ = jmethod object_ "getRotationAnimationInterfaceArray" (\() -> (getRotationAnimationInterfaceArray_impl (javaCast object_ :: GDRotationBehavior))) ()

getRotationAnimationInterfaceArray_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (RotationAnimation.RotationAnimation))
getRotationAnimationInterfaceArray_super object_ = (getRotationAnimationInterfaceArray_impl (javaCast object_ :: GDRotationBehavior))

getRotationAnimationInterfaceArray_impl :: GDRotationBehavior -> IO (JavaArray (RotationAnimation.RotationAnimation))
getRotationAnimationInterfaceArray_impl this = do
        jpure ((jget (this).rotationAnimationInterfaceArrayP))


-- throws Exception
set :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
set object_ a1 a2 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDRotationBehavior))) () a1 a2

set_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
set_super object_ a1 a2 = (set_impl (javaCast object_ :: GDRotationBehavior)) a1 a2

set_impl :: GDRotationBehavior -> GDGameLayer.GDGameLayer -> GDObject.GDObject -> IO (())
set_impl this gameLayer gdObject = do
        size <- jpure ((jlength (jget (this).rotationAnimationInterfaceArrayP)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (RotationAnimation.setFrame ((jindex ((jget (this).rotationAnimationInterfaceArrayP)) (index))) (jio (FrameUtil.getFrameForAngle ((jget (this).frameUtil)) (Prelude.fromIntegral (0 :: Int)) 1)))
        pure ()


setRotation :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int16 -> IO (())
setRotation object_ a1 a2 = jmethod object_ "setRotation" (\() -> (setRotation_impl (javaCast object_ :: GDRotationBehavior))) () a1 a2

setRotation_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int16 -> IO (())
setRotation_super object_ a1 a2 = (setRotation_impl (javaCast object_ :: GDRotationBehavior)) a1 a2

setRotation_impl :: GDRotationBehavior -> GDGameLayer.GDGameLayer -> Int16 -> IO (())
setRotation_impl this gameLayer angleAdjustment = do
        gdObject <- jpure ((jget (gameLayer).gdObject))
        rotationAnimation <- newIORef =<< jpure (javaNull)
        jset rotationAnimation ((jindex ((jget (this).rotationAnimationInterfaceArrayP)) ((jget (gdObject).animation))))
        if ((Prelude.fromIntegral angleAdjustment :: Int) > 0) then do
            value <- newIORef =<< jpure (angleAdjustment :: Int16)
            fix $ \loop -> pure () >>= \() -> readIORef value >>= \javaGuardValue_ -> when ((Prelude.fromIntegral javaGuardValue_ :: Int) > 0) $ javaIteration (loop) $ do
                Control.Monad.void (RotationAnimation.nextRotation ((jget rotationAnimation)))
                jset value ((jget value) - 1)
        else do
            value <- newIORef =<< jpure (angleAdjustment :: Int16)
            fix $ \loop -> pure () >>= \() -> readIORef value >>= \javaGuardValue_ -> when ((Prelude.fromIntegral javaGuardValue_ :: Int) < 0) $ javaIteration (loop) $ do
                Control.Monad.void (RotationAnimation.previousRotation ((jget rotationAnimation)))
                jset value ((jget value) + 1)
        pure ()


toString :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> StringMaker.StringMaker -> IO (())
toString object_ a1 a2 = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: GDRotationBehavior))) () a1 a2

toString_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> StringMaker.StringMaker -> IO (())
toString_super object_ a1 a2 = (toString_impl (javaCast object_ :: GDRotationBehavior)) a1 a2

toString_impl :: GDRotationBehavior -> GDObject.GDObject -> StringMaker.StringMaker -> IO (())
toString_impl this gdObject stringBuffer = do
        rotationAnimation <- jpure ((jindex ((jget (this).rotationAnimationInterfaceArrayP)) ((jget (gdObject).animation))))
        Control.Monad.void (StringMaker.appendint ((jio (StringMaker.append stringBuffer (jget ((jio (GraphicsStrings.getInstance))).aNGLE)))) (Prelude.fromIntegral (jio (AngleInfo.getAngle ((jio (RotationAnimation.getAngleInfoP rotationAnimation))))) :: Int))
        pure ()


