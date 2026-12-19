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
-- package org.allbinary.game.layer
module GDGameLayer (module GDGameLayer, module MultiPlayerGameLayer) where

import MultiPlayerGameLayer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, hasCollisionMask, hasCollisionMask_super, hasCollisionMask_impl, setGDObject, setGDObject_super, setGDObject_impl, set, set_super, set_impl, getVelocityProperties, getVelocityProperties_super, getVelocityProperties_impl, setRotation, setRotation_super, setRotation_impl, getInitIndexedAnimationInterfaceArray, getInitIndexedAnimationInterfaceArray_super, getInitIndexedAnimationInterfaceArray_impl, setIndexedAnimationInterfaceArray, setIndexedAnimationInterfaceArray_super, setIndexedAnimationInterfaceArray_impl, getIndexedAnimationInterfaceArray, getIndexedAnimationInterfaceArray_super, getIndexedAnimationInterfaceArray_impl, getIndexedAnimationInterface, getIndexedAnimationInterface_super, getIndexedAnimationInterface_impl, getCombatBaseBehavior, getCombatBaseBehavior_super, getCombatBaseBehavior_impl, damage, damage_super, damage_impl, getDamage, getDamage_super, getDamage_impl, isDestroyed, isDestroyed_super, isDestroyed_impl, setDestroyed, setDestroyed_super, setDestroyed_impl, move, move_super, move_impl, isMovingX, isMovingX_super, isMovingX_impl, isMovingY, isMovingY_super, isMovingY_impl, setPosition, setPosition_super, setPosition_impl, addForceUsingPolarCoordinates, addForceUsingPolarCoordinates_super, addForceUsingPolarCoordinates_impl, stopForce, stopForce_super, stopForce_impl, addForce, addForce_super, addForce_impl, updatePosition, updatePosition_super, updatePosition_impl, updateSize, updateSize_super, updateSize_impl, process, process_super, process_impl, updateGDObject, updateGDObject_super, updateGDObject_impl, resetAnimation, resetAnimation_super, resetAnimation_impl, animate, animate_super, animate_impl, updateRotation, updateRotation_super, updateRotation_impl, setScalable, setScalable_super, setScalable_impl, isDestination, isDestination_super, isDestination_impl, animationFrameCount, animationFrameCount_super, animationFrameCount_impl, paint, paint_super, paint_impl, paintThreed, paintThreed_super, paintThreed_impl, paintPoints, paintPoints_super, paintPoints_impl, paintAngle, paintAngle_super, paintAngle_impl, paintDebug, paintDebug_super, paintDebug_impl, setBasicColor, setBasicColor_super, setBasicColor_impl, setBackgroundBasicColor, setBackgroundBasicColor_super, setBackgroundBasicColor_impl, setText_overload1, setText_overload1_super, setText_overload1_impl, setText, setText_overload2, setText_overload2_super, setText_overload2_impl, setText, onMeasure, onMeasure_super, onMeasure_impl, text, text_super, text_impl, getDimensionalBehavior, getDimensionalBehavior_super, getDimensionalBehavior_impl, setValue, setValue_super, setValue_impl, value, value_super, value_impl, toStringAppend, toStringAppend_super, toStringAppend_impl, toString, toString_super, toString_impl, stringUtil, frameUtil, hACK_ANIMATION_NAME, scaleFactorFactory, sCALE_FACTOR, sCALE_FACTOR2, quarterWidth, quarterHeight, combatBaseBehaviorP, initIndexedAnimationInterfaceArrayP, indexedAnimationInterfaceArrayP, resetAnimationBehavior, velocityInterface, realX, realY, dimensionalBehavior, gameLayerList, gameLayerDestroyedList, behaviorList, rectangleArrayOfArrays, linkedGDGameLayerList, gdObject, primitiveDrawing, scalableProcessor, moveProcessor, processor, velocityBehavior, textChangeListener)
import qualified GDLayerDebug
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
import qualified ResetAnimationBehavior -- same package or java.lang
import qualified GDTwodBehavior -- same package or java.lang
import qualified ScalableBaseProcessor -- same package or java.lang
import qualified MoveProcessor -- same package or java.lang
import qualified GDTextChangeListener -- same package or java.lang
import qualified ResetRotationAnimationBehavior -- same package or java.lang
import qualified GDThreedBehavior -- same package or java.lang
import qualified GDAnimationBehaviorBase -- same package or java.lang
import qualified MoveAndUpdateProcessor -- same package or java.lang
import qualified ScalableProcessor -- same package or java.lang
import qualified LogUtil -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified DestroyableBaseBehavior -- same package or java.lang
import qualified BasicDecimal -- same package or java.lang
import qualified CollidableBaseBehavior -- same package or java.lang
import qualified CollidableDestroyableDamageableLayer -- same package or java.lang
import qualified CollidableCompositeLayer -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified AllBinaryLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified GL -- javax.microedition.khronos.opengles.GL
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified NullGraphics -- javax.microedition.lcdui.NullGraphics
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified NullIndexedAnimationFactory -- org.allbinary.animation.NullIndexedAnimationFactory
import qualified RotationAnimation -- org.allbinary.animation.RotationAnimation
import qualified TextChangeListener -- org.allbinary.animation.text.TextChangeListener
import qualified Processor -- org.allbinary.canvas.Processor
import qualified CombatBaseBehavior -- org.allbinary.game.combat.CombatBaseBehavior
import qualified DamageableBaseBehavior -- org.allbinary.game.combat.damage.DamageableBaseBehavior
import qualified GDDestroyableSimpleBehavior -- org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified Group -- org.allbinary.game.identification.Group
import qualified MultiPlayerGameLayer -- org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
import qualified RemoteInfo -- org.allbinary.game.multiplayer.layer.RemoteInfo
import qualified VelocityProperties -- org.allbinary.game.physics.velocity.VelocityProperties
import qualified DragVelocityBehavior -- org.allbinary.game.physics.velocity.DragVelocityBehavior
import qualified VelocityBehaviorBase -- org.allbinary.game.physics.velocity.VelocityBehaviorBase
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified OpenGLSurfaceChangedInterface -- org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified ScaleFactorFactory -- org.allbinary.logic.math.ScaleFactorFactory
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified FrameUtil -- org.allbinary.math.FrameUtil
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified ViewPosition -- org.allbinary.view.ViewPosition
import qualified ViewPositionBase -- org.allbinary.view.ViewPositionBase
import qualified TextInterface -- org.allbinary.animation.text.TextInterface
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory

default (Int, Int64, Double)

data GDGameLayer = GDGameLayer
    { header_ :: JavaHeader
    , base :: MultiPlayerGameLayer.MultiPlayerGameLayer
    , stringUtil :: IORef (StringUtil.StringUtil)
    , frameUtil :: IORef (FrameUtil.FrameUtil)
    , scaleFactorFactory :: IORef (ScaleFactorFactory.ScaleFactorFactory)
    , sCALE_FACTOR :: IORef (Int)
    , sCALE_FACTOR2 :: IORef (Int)
    , quarterWidth :: IORef (Int)
    , quarterHeight :: IORef (Int)
    , combatBaseBehaviorP :: IORef (CombatBaseBehavior.CombatBaseBehavior)
    , initIndexedAnimationInterfaceArrayP :: IORef (JavaArray (IndexedAnimation.IndexedAnimation))
    , indexedAnimationInterfaceArrayP :: IORef (JavaArray (IndexedAnimation.IndexedAnimation))
    , resetAnimationBehavior :: IORef (ResetAnimationBehavior.ResetAnimationBehavior)
    , velocityInterface :: IORef (VelocityProperties.VelocityProperties)
    , realX :: IORef (Int64)
    , realY :: IORef (Int64)
    , dimensionalBehavior :: IORef (GDTwodBehavior.GDTwodBehavior)
    , gameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , gameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , behaviorList :: IORef (BasicArrayList.BasicArrayList)
    , rectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , linkedGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , gdObject :: IORef (GDObject.GDObject)
    , primitiveDrawing :: IORef (Animation.Animation)
    , scalableProcessor :: IORef (ScalableBaseProcessor.ScalableBaseProcessor)
    , moveProcessor :: IORef (Processor.Processor)
    , processor :: IORef (Processor.Processor)
    , velocityBehavior :: IORef (VelocityBehaviorBase.VelocityBehaviorBase)
    , textChangeListener :: IORef (TextChangeListener.TextChangeListener)
    }

instance JavaNull GDGameLayer where
    javaNull = javaNullRecord "GDGameLayer"

instance JavaEquals GDGameLayer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameLayer where
    (==) = jrecordEquals

instance JavaObjectClass GDGameLayer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDGameLayer"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (MultiPlayerGameLayer.MultiPlayerGameLayer) a => JavaFieldOf.JFieldOf n GDGameLayer a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) => JavaFieldOf.JFieldOf "stringUtil" GDGameLayer a where
    jfieldOf object = object.stringUtil

instance (a ~ (FrameUtil.FrameUtil)) => JavaFieldOf.JFieldOf "frameUtil" GDGameLayer a where
    jfieldOf object = object.frameUtil

instance (a ~ (ScaleFactorFactory.ScaleFactorFactory)) => JavaFieldOf.JFieldOf "scaleFactorFactory" GDGameLayer a where
    jfieldOf object = object.scaleFactorFactory

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sCALE_FACTOR" GDGameLayer a where
    jfieldOf object = object.sCALE_FACTOR

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sCALE_FACTOR2" GDGameLayer a where
    jfieldOf object = object.sCALE_FACTOR2

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "quarterWidth" GDGameLayer a where
    jfieldOf object = object.quarterWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "quarterHeight" GDGameLayer a where
    jfieldOf object = object.quarterHeight

instance (a ~ (CombatBaseBehavior.CombatBaseBehavior)) => JavaFieldOf.JFieldOf "combatBaseBehaviorP" GDGameLayer a where
    jfieldOf object = object.combatBaseBehaviorP

instance (a ~ (JavaArray (IndexedAnimation.IndexedAnimation))) => JavaFieldOf.JFieldOf "initIndexedAnimationInterfaceArrayP" GDGameLayer a where
    jfieldOf object = object.initIndexedAnimationInterfaceArrayP

instance (a ~ (JavaArray (IndexedAnimation.IndexedAnimation))) => JavaFieldOf.JFieldOf "indexedAnimationInterfaceArrayP" GDGameLayer a where
    jfieldOf object = object.indexedAnimationInterfaceArrayP

instance (a ~ (ResetAnimationBehavior.ResetAnimationBehavior)) => JavaFieldOf.JFieldOf "resetAnimationBehavior" GDGameLayer a where
    jfieldOf object = object.resetAnimationBehavior

instance (a ~ (VelocityProperties.VelocityProperties)) => JavaFieldOf.JFieldOf "velocityInterface" GDGameLayer a where
    jfieldOf object = object.velocityInterface

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "realX" GDGameLayer a where
    jfieldOf object = object.realX

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "realY" GDGameLayer a where
    jfieldOf object = object.realY

instance (a ~ (GDTwodBehavior.GDTwodBehavior)) => JavaFieldOf.JFieldOf "dimensionalBehavior" GDGameLayer a where
    jfieldOf object = object.dimensionalBehavior

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "gameLayerList" GDGameLayer a where
    jfieldOf object = object.gameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "gameLayerDestroyedList" GDGameLayer a where
    jfieldOf object = object.gameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "behaviorList" GDGameLayer a where
    jfieldOf object = object.behaviorList

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) => JavaFieldOf.JFieldOf "rectangleArrayOfArrays" GDGameLayer a where
    jfieldOf object = object.rectangleArrayOfArrays

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "linkedGDGameLayerList" GDGameLayer a where
    jfieldOf object = object.linkedGDGameLayerList

instance (a ~ (GDObject.GDObject)) => JavaFieldOf.JFieldOf "gdObject" GDGameLayer a where
    jfieldOf object = object.gdObject

instance (a ~ (Animation.Animation)) => JavaFieldOf.JFieldOf "primitiveDrawing" GDGameLayer a where
    jfieldOf object = object.primitiveDrawing

instance (a ~ (ScalableBaseProcessor.ScalableBaseProcessor)) => JavaFieldOf.JFieldOf "scalableProcessor" GDGameLayer a where
    jfieldOf object = object.scalableProcessor

instance (a ~ (Processor.Processor)) => JavaFieldOf.JFieldOf "moveProcessor" GDGameLayer a where
    jfieldOf object = object.moveProcessor

instance (a ~ (Processor.Processor)) => JavaFieldOf.JFieldOf "processor" GDGameLayer a where
    jfieldOf object = object.processor

instance (a ~ (VelocityBehaviorBase.VelocityBehaviorBase)) => JavaFieldOf.JFieldOf "velocityBehavior" GDGameLayer a where
    jfieldOf object = object.velocityBehavior

instance (a ~ (TextChangeListener.TextChangeListener)) => JavaFieldOf.JFieldOf "textChangeListener" GDGameLayer a where
    jfieldOf object = object.textChangeListener

hACK_ANIMATION_NAME :: String
hACK_ANIMATION_NAME = "ttack"

newRecord_ :: IO GDGameLayer
newRecord_ = do
    base <- MultiPlayerGameLayer.newRecord_
    let header_ = base.header_
    stringUtil <- newIORef javaNull
    frameUtil <- newIORef javaNull
    scaleFactorFactory <- newIORef javaNull
    sCALE_FACTOR <- newIORef 0
    sCALE_FACTOR2 <- newIORef 0
    quarterWidth <- newIORef 0
    quarterHeight <- newIORef 0
    combatBaseBehaviorP <- newIORef javaNull
    initIndexedAnimationInterfaceArrayP <- newIORef javaNull
    indexedAnimationInterfaceArrayP <- newIORef javaNull
    resetAnimationBehavior <- newIORef javaNull
    velocityInterface <- newIORef javaNull
    realX <- newIORef 0
    realY <- newIORef 0
    dimensionalBehavior <- newIORef javaNull
    gameLayerList <- newIORef javaNull
    gameLayerDestroyedList <- newIORef javaNull
    behaviorList <- newIORef javaNull
    rectangleArrayOfArrays <- newIORef javaNull
    linkedGDGameLayerList <- newIORef javaNull
    gdObject <- newIORef javaNull
    primitiveDrawing <- newIORef javaNull
    scalableProcessor <- newIORef javaNull
    moveProcessor <- newIORef javaNull
    processor <- newIORef javaNull
    velocityBehavior <- newIORef javaNull
    textChangeListener <- newIORef javaNull
    let this = GDGameLayer header_ base stringUtil frameUtil scaleFactorFactory sCALE_FACTOR sCALE_FACTOR2 quarterWidth quarterHeight combatBaseBehaviorP initIndexedAnimationInterfaceArrayP indexedAnimationInterfaceArrayP resetAnimationBehavior velocityInterface realX realY dimensionalBehavior gameLayerList gameLayerDestroyedList behaviorList rectangleArrayOfArrays linkedGDGameLayerList gdObject primitiveDrawing scalableProcessor moveProcessor processor velocityBehavior textChangeListener
    jregisterLevel header_ this
    jregisterMethod header_ "hasCollisionMask" (\() -> hasCollisionMask_impl this)
    jregisterMethod header_ "setGDObject" (\() -> setGDObject_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "getVelocityProperties" (\() -> getVelocityProperties_impl this)
    jregisterMethod header_ "setRotation" (\() -> setRotation_impl this)
    jregisterMethod header_ "getInitIndexedAnimationInterfaceArray" (\() -> getInitIndexedAnimationInterfaceArray_impl this)
    jregisterMethod header_ "setIndexedAnimationInterfaceArray" (\() -> setIndexedAnimationInterfaceArray_impl this)
    jregisterMethod header_ "getIndexedAnimationInterfaceArray" (\() -> getIndexedAnimationInterfaceArray_impl this)
    jregisterMethod header_ "getIndexedAnimationInterface" (\() -> getIndexedAnimationInterface_impl this)
    jregisterMethod header_ "getCombatBaseBehavior" (\() -> getCombatBaseBehavior_impl this)
    jregisterMethod header_ "damage" (\() -> damage_impl this)
    jregisterMethod header_ "getDamage" (\() -> getDamage_impl this)
    jregisterMethod header_ "isDestroyed" (\() -> isDestroyed_impl this)
    jregisterMethod header_ "setDestroyed" (\() -> setDestroyed_impl this)
    jregisterMethod header_ "move" (\() -> move_impl this)
    jregisterMethod header_ "isMovingX" (\() -> isMovingX_impl this)
    jregisterMethod header_ "isMovingY" (\() -> isMovingY_impl this)
    jregisterMethod header_ "setPosition" (\() -> setPosition_impl this)
    jregisterMethod header_ "addForceUsingPolarCoordinates" (\() -> addForceUsingPolarCoordinates_impl this)
    jregisterMethod header_ "stopForce" (\() -> stopForce_impl this)
    jregisterMethod header_ "addForce" (\() -> addForce_impl this)
    jregisterMethod header_ "updatePosition" (\() -> updatePosition_impl this)
    jregisterMethod header_ "updateSize" (\() -> updateSize_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "updateGDObject" (\() -> updateGDObject_impl this)
    jregisterMethod header_ "resetAnimation" (\() -> resetAnimation_impl this)
    jregisterMethod header_ "animate" (\() -> animate_impl this)
    jregisterMethod header_ "updateRotation" (\() -> updateRotation_impl this)
    jregisterMethod header_ "setScalable" (\() -> setScalable_impl this)
    jregisterMethod header_ "isDestination" (\() -> isDestination_impl this)
    jregisterMethod header_ "animationFrameCount" (\() -> animationFrameCount_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    jregisterMethod header_ "paintThreed" (\() -> paintThreed_impl this)
    jregisterMethod header_ "paintPoints" (\() -> paintPoints_impl this)
    jregisterMethod header_ "paintAngle" (\() -> paintAngle_impl this)
    jregisterMethod header_ "paintDebug" (\() -> paintDebug_impl this)
    jregisterMethod header_ "setBasicColor" (\() -> setBasicColor_impl this)
    jregisterMethod header_ "setBackgroundBasicColor" (\() -> setBackgroundBasicColor_impl this)
    jregisterMethod header_ "setText_overload1" (\() -> setText_overload1_impl this)
    jregisterMethod header_ "setText_overload2" (\() -> setText_overload2_impl this)
    jregisterMethod header_ "onMeasure" (\() -> onMeasure_impl this)
    jregisterMethod header_ "text" (\() -> text_impl this)
    jregisterMethod header_ "getDimensionalBehavior" (\() -> getDimensionalBehavior_impl this)
    jregisterMethod header_ "setValue" (\() -> setValue_impl this)
    jregisterMethod header_ "value" (\() -> value_impl this)
    jregisterMethod header_ "toStringAppend" (\() -> toStringAppend_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: GDGameLayer -> IO ()
initFields_ this = do
    jset this.stringUtil =<< (StringUtil.getInstance)
    jset this.frameUtil =<< (FrameUtil.getInstance)
    jset this.scaleFactorFactory =<< (ScaleFactorFactory.getInstance)
    jset this.sCALE_FACTOR ((jget ((jget (this).scaleFactorFactory)).dEFAULT_SCALE_FACTOR))
    jset this.sCALE_FACTOR2 (((jget (this).sCALE_FACTOR) * 2))
    jset this.quarterWidth (((((jio (MultiPlayerGameLayer.getHalfWidth this)) `Data.Bits.shiftR` 1)) - 1))
    jset this.quarterHeight (((((jio (MultiPlayerGameLayer.getHalfHeight this)) `Data.Bits.shiftR` 1)) - 1))
    jset this.indexedAnimationInterfaceArrayP (NullIndexedAnimationFactory.nULL_INDEXED_ANIMATION_ARRAY)
    jset this.linkedGDGameLayerList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.scalableProcessor =<< (ScalableBaseProcessor.getInstance)
    jset this.moveProcessor =<< (fmap (\value_ -> javaCast value_ :: Processor.Processor) (MoveProcessor.new_2 this this))
    jset this.processor ((jget (this).moveProcessor))
    jset this.velocityBehavior ((javaCast DragVelocityBehavior.instance_ :: VelocityBehaviorBase.VelocityBehaviorBase))
    jset this.textChangeListener =<< (fmap (\value_ -> javaCast value_ :: TextChangeListener.TextChangeListener) (GDTextChangeListener.new_2 this this))
    pure ()

new_16 :: Animation.Animation -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> VelocityProperties.VelocityProperties -> RemoteInfo.RemoteInfo -> JavaArray (Group.Group) -> String -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface) -> Rectangle.Rectangle -> JavaArray (JavaArray (Rectangle.Rectangle)) -> ViewPosition.ViewPosition -> GDObject.GDObject -> GDAnimationBehaviorBase.GDAnimationBehaviorBase -> Bool -> IO GDGameLayer
new_16 primitiveDrawing gameLayerList gameLayerDestroyedList behaviorList velocityInterface remoteInfo groupInterface gdName animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays viewPosition gdObject animationBehavior rotationAdjustment = do
    this <- newRecord_
    init_16 this primitiveDrawing gameLayerList gameLayerDestroyedList behaviorList velocityInterface remoteInfo groupInterface gdName animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays viewPosition gdObject animationBehavior rotationAdjustment
    pure this

init_16 :: GDGameLayer -> Animation.Animation -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> VelocityProperties.VelocityProperties -> RemoteInfo.RemoteInfo -> JavaArray (Group.Group) -> String -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface) -> Rectangle.Rectangle -> JavaArray (JavaArray (Rectangle.Rectangle)) -> ViewPosition.ViewPosition -> GDObject.GDObject -> GDAnimationBehaviorBase.GDAnimationBehaviorBase -> Bool -> IO ()
init_16 this primitiveDrawing gameLayerList gameLayerDestroyedList behaviorList velocityInterface remoteInfo groupInterface gdName animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays viewPosition gdObject animationBehavior rotationAdjustment = do
        MultiPlayerGameLayer.init_5 this.base (remoteInfo) (groupInterface) (gdName) (layerInfo) (javaCast viewPosition)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).primitiveDrawing (primitiveDrawing)
        jset (this).gameLayerList (gameLayerList)
        jset (this).gameLayerDestroyedList (gameLayerDestroyedList)
        jset (this).behaviorList (behaviorList)
        jset (this).gdObject (gdObject)
        jset (this).velocityInterface (velocityInterface)
        Control.Monad.void (MultiPlayerGameLayer.initPositionXYZ this (jget ((jget (this).gdObject)).xP) (jget ((jget (this).gdObject)).yP) (jget ((jget (this).gdObject)).zOrder))
        Control.Monad.void (MultiPlayerGameLayer.initPosition this)
        size <- jpure ((jlength animationInterfaceFactoryInterfaceArray))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            animationName <- (GDObject.getAnimationFromIndex ((jget (this).gdObject)) index)
            scaleProperties <- (ScaleProperties.new_)
            jset (scaleProperties).scaleX (((jget ((jget (this).gdObject)).initScaleX) * (jget ((jget (this).gdObject)).customScale)))
            jset (scaleProperties).scaleY (((jget ((jget (this).gdObject)).initScaleY) * (jget ((jget (this).gdObject)).customScale)))
            assignedValue <- (GDObject.width_Method ((jget (this).gdObject)) (NullGraphics.nULL_GRAPHICS))
            jset (scaleProperties).scaleWidth (assignedValue)
            assignedValue <- (GDObject.height_Method ((jget (this).gdObject)) (NullGraphics.nULL_GRAPHICS))
            jset (scaleProperties).scaleHeight (assignedValue)
            when ((animationName /= (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)) && ((jstringIndexOf animationName (GDGameLayer.hACK_ANIMATION_NAME) 0) >= 0)) $ do
                jset (scaleProperties).shouldScale (True)
            Control.Monad.void (AnimationInterfaceFactoryInterface.setInitialScale ((jindex animationInterfaceFactoryInterfaceArray (index))) scaleProperties)
        assignedValue <- (GDAnimationBehaviorBase.init animationBehavior (jget (this).gdObject) animationInterfaceFactoryInterfaceArray)
        jset (this).initIndexedAnimationInterfaceArrayP (assignedValue)
        Control.Monad.void (GDGameLayer.setIndexedAnimationInterfaceArray this (jget (this).initIndexedAnimationInterfaceArrayP))
        if (((jio (IndexedAnimation.getSize ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (0))))) >= 90) && rotationAdjustment) then do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: ResetAnimationBehavior.ResetAnimationBehavior) (ResetRotationAnimationBehavior.getInstance))
            jset (this).resetAnimationBehavior (assignedValue)
        else do
            assignedValue <- (ResetAnimationBehavior.getInstance)
            jset (this).resetAnimationBehavior (assignedValue)
        Control.Monad.void (GDAnimationBehaviorBase.add animationBehavior this)
        dimensionalBehavior <- newIORef =<< jpure (javaNull)
        if (((jlength (jget (this).initIndexedAnimationInterfaceArrayP)) > 0) && (jio (IndexedAnimation.isThreed ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (0)))))) then do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: GDTwodBehavior.GDTwodBehavior) (GDThreedBehavior.new_2 animationBehavior (jarrayFromList [javaCast (jindex (jget (this).initIndexedAnimationInterfaceArrayP) i) | i <- [0 .. jlength (jget (this).initIndexedAnimationInterfaceArrayP) - 1]])))
            jset dimensionalBehavior (assignedValue)
        else do
            assignedValue <- (GDTwodBehavior.new_1 animationBehavior)
            jset dimensionalBehavior (assignedValue)
        jset (this).dimensionalBehavior ((jget dimensionalBehavior))
        assignedValue <- (CombatBaseBehavior.new_2 (jio (DamageableBaseBehavior.getInstance)) (javaCast (jio (GDDestroyableSimpleBehavior.new_1 (javaCast this)))))
        jset (this).combatBaseBehaviorP (assignedValue)
        Control.Monad.void (GDTwodBehavior.reset ((jget (this).dimensionalBehavior)) this gdObject)
        jset (this).rectangleArrayOfArrays (rectangleArrayOfArrays)
        pure ()


hasCollisionMask :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasCollisionMask object_ = jmethod object_ "hasCollisionMask" (\() -> (hasCollisionMask_impl (javaCast object_ :: GDGameLayer))) ()

hasCollisionMask_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasCollisionMask_super object_ = (hasCollisionMask_impl (javaCast object_ :: GDGameLayer))

hasCollisionMask_impl :: GDGameLayer -> IO (Bool)
hasCollisionMask_impl this = do
    javaCatchReturn $ do
        if ((((jget (this).rectangleArrayOfArrays) /= javaNull) && ((jlength (jget (this).rectangleArrayOfArrays)) > 0)) && ((jlength (jindex ((jget (this).rectangleArrayOfArrays)) (0))) > 0)) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


-- throws Exception
setGDObject :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (())
setGDObject object_ a1 = jmethod object_ "setGDObject" (\() -> (setGDObject_impl (javaCast object_ :: GDGameLayer))) () a1

setGDObject_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (())
setGDObject_super object_ a1 = (setGDObject_impl (javaCast object_ :: GDGameLayer)) a1

setGDObject_impl :: GDGameLayer -> GDObject.GDObject -> IO (())
setGDObject_impl this gdObject = do
        size <- jpure ((jlength (jget (this).initIndexedAnimationInterfaceArrayP)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (IndexedAnimation.setFrame ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index))) (jio (FrameUtil.getFrameForAngle ((jget (this).frameUtil)) (Prelude.fromIntegral (0 :: Int)) 1)))
        jset (gdObject).angleP ((jget ((jget (this).gdObject)).angleP))
        Control.Monad.void (GDAnimationBehaviorBase.setAnimationArray ((jio (GDTwodBehavior.getAnimationBehavior ((jget (this).dimensionalBehavior))))) (jget (this).initIndexedAnimationInterfaceArrayP))
        Control.Monad.void (GDGameLayer.setIndexedAnimationInterfaceArray this (jget (this).initIndexedAnimationInterfaceArrayP))
        Control.Monad.void (GDTwodBehavior.reset ((jget (this).dimensionalBehavior)) this gdObject)
        jset (this).gdObject (gdObject)
        Control.Monad.void (MultiPlayerGameLayer.initPositionXYZ this (jget ((jget (this).gdObject)).xP) (jget ((jget (this).gdObject)).yP) (jget ((jget (this).gdObject)).zOrder))
        Control.Monad.void (MultiPlayerGameLayer.initPosition this)
        Control.Monad.void (GDGameLayer.setDestroyed this False)
        pure ()


-- throws Exception
set :: (JavaObjectClass this_) => this_ -> GL.GL -> IO (())
set object_ a1 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDGameLayer))) () a1

set_super :: (JavaObjectClass this_) => this_ -> GL.GL -> IO (())
set_super object_ a1 = (set_impl (javaCast object_ :: GDGameLayer)) a1

set_impl :: GDGameLayer -> GL.GL -> IO (())
set_impl this gl = do
        size <- jpure ((jlength (jget (this).initIndexedAnimationInterfaceArrayP)))
        openGLSurfaceChangedInterface <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset openGLSurfaceChangedInterface ((javaCast (jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index)) :: OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface))
            Control.Monad.void (OpenGLSurfaceChangedInterface.set ((jget openGLSurfaceChangedInterface)) gl)
        pure ()


getVelocityProperties :: (JavaObjectClass this_) => this_ -> IO (VelocityProperties.VelocityProperties)
getVelocityProperties object_ = jmethod object_ "getVelocityProperties" (\() -> (getVelocityProperties_impl (javaCast object_ :: GDGameLayer))) ()

getVelocityProperties_super :: (JavaObjectClass this_) => this_ -> IO (VelocityProperties.VelocityProperties)
getVelocityProperties_super object_ = (getVelocityProperties_impl (javaCast object_ :: GDGameLayer))

getVelocityProperties_impl :: GDGameLayer -> IO (VelocityProperties.VelocityProperties)
getVelocityProperties_impl this = do
        jpure ((jget (this).velocityInterface))


setRotation :: (JavaObjectClass this_) => this_ -> Int16 -> IO (())
setRotation object_ a1 = jmethod object_ "setRotation" (\() -> (setRotation_impl (javaCast object_ :: GDGameLayer))) () a1

setRotation_super :: (JavaObjectClass this_) => this_ -> Int16 -> IO (())
setRotation_super object_ a1 = (setRotation_impl (javaCast object_ :: GDGameLayer)) a1

setRotation_impl :: GDGameLayer -> Int16 -> IO (())
setRotation_impl this angleAdjustment = do
        Control.Monad.void (GDAnimationBehaviorBase.setRotation ((jio (GDTwodBehavior.getAnimationBehavior ((jget (this).dimensionalBehavior))))) this angleAdjustment)
        pure ()


getInitIndexedAnimationInterfaceArray :: (JavaObjectClass this_) => this_ -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
getInitIndexedAnimationInterfaceArray object_ = jmethod object_ "getInitIndexedAnimationInterfaceArray" (\() -> (getInitIndexedAnimationInterfaceArray_impl (javaCast object_ :: GDGameLayer))) ()

getInitIndexedAnimationInterfaceArray_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
getInitIndexedAnimationInterfaceArray_super object_ = (getInitIndexedAnimationInterfaceArray_impl (javaCast object_ :: GDGameLayer))

getInitIndexedAnimationInterfaceArray_impl :: GDGameLayer -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
getInitIndexedAnimationInterfaceArray_impl this = do
        jpure ((jget (this).initIndexedAnimationInterfaceArrayP))


setIndexedAnimationInterfaceArray :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setIndexedAnimationInterfaceArray object_ a1 = jmethod object_ "setIndexedAnimationInterfaceArray" (\() -> (setIndexedAnimationInterfaceArray_impl (javaCast object_ :: GDGameLayer))) () a1

setIndexedAnimationInterfaceArray_super :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setIndexedAnimationInterfaceArray_super object_ a1 = (setIndexedAnimationInterfaceArray_impl (javaCast object_ :: GDGameLayer)) a1

setIndexedAnimationInterfaceArray_impl :: GDGameLayer -> JavaArray (IndexedAnimation.IndexedAnimation) -> IO (())
setIndexedAnimationInterfaceArray_impl this animationInterface = do
        jset (this).indexedAnimationInterfaceArrayP (animationInterface)
        pure ()


getIndexedAnimationInterfaceArray :: (JavaObjectClass this_) => this_ -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
getIndexedAnimationInterfaceArray object_ = jmethod object_ "getIndexedAnimationInterfaceArray" (\() -> (getIndexedAnimationInterfaceArray_impl (javaCast object_ :: GDGameLayer))) ()

getIndexedAnimationInterfaceArray_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
getIndexedAnimationInterfaceArray_super object_ = (getIndexedAnimationInterfaceArray_impl (javaCast object_ :: GDGameLayer))

getIndexedAnimationInterfaceArray_impl :: GDGameLayer -> IO (JavaArray (IndexedAnimation.IndexedAnimation))
getIndexedAnimationInterfaceArray_impl this = do
        jpure ((jget (this).indexedAnimationInterfaceArrayP))


getIndexedAnimationInterface :: (JavaObjectClass this_) => this_ -> IO (IndexedAnimation.IndexedAnimation)
getIndexedAnimationInterface object_ = jmethod object_ "getIndexedAnimationInterface" (\() -> (getIndexedAnimationInterface_impl (javaCast object_ :: GDGameLayer))) ()

getIndexedAnimationInterface_super :: (JavaObjectClass this_) => this_ -> IO (IndexedAnimation.IndexedAnimation)
getIndexedAnimationInterface_super object_ = (getIndexedAnimationInterface_impl (javaCast object_ :: GDGameLayer))

getIndexedAnimationInterface_impl :: GDGameLayer -> IO (IndexedAnimation.IndexedAnimation)
getIndexedAnimationInterface_impl this = do
        jpure ((jindex ((jget (this).indexedAnimationInterfaceArrayP)) ((jget ((jget (this).gdObject)).animation))))


getCombatBaseBehavior :: (JavaObjectClass this_) => this_ -> IO (CombatBaseBehavior.CombatBaseBehavior)
getCombatBaseBehavior object_ = jmethod object_ "getCombatBaseBehavior" (\() -> (getCombatBaseBehavior_impl (javaCast object_ :: GDGameLayer))) ()

getCombatBaseBehavior_super :: (JavaObjectClass this_) => this_ -> IO (CombatBaseBehavior.CombatBaseBehavior)
getCombatBaseBehavior_super object_ = (getCombatBaseBehavior_impl (javaCast object_ :: GDGameLayer))

getCombatBaseBehavior_impl :: GDGameLayer -> IO (CombatBaseBehavior.CombatBaseBehavior)
getCombatBaseBehavior_impl this = do
        jpure ((jget (this).combatBaseBehaviorP))


-- throws Exception
damage :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
damage object_ a1 a2 = jmethod object_ "damage" (\() -> (damage_impl (javaCast object_ :: GDGameLayer))) () a1 a2

damage_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
damage_super object_ a1 a2 = (damage_impl (javaCast object_ :: GDGameLayer)) a1 a2

damage_impl :: GDGameLayer -> Int -> Int -> IO (())
damage_impl this damage damageType = do
        Control.Monad.void (DamageableBaseBehavior.damage ((jio (CombatBaseBehavior.getDamageableBaseBehavior ((jget (this).combatBaseBehaviorP))))) damage damageType)
        pure ()


-- throws Exception
getDamage :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getDamage object_ a1 = jmethod object_ "getDamage" (\() -> (getDamage_impl (javaCast object_ :: GDGameLayer))) () a1

getDamage_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getDamage_super object_ a1 = (getDamage_impl (javaCast object_ :: GDGameLayer)) a1

getDamage_impl :: GDGameLayer -> Int -> IO (Int)
getDamage_impl this damageType = do
        (DamageableBaseBehavior.getDamage ((jio (CombatBaseBehavior.getDamageableBaseBehavior ((jget (this).combatBaseBehaviorP))))) damageType)


-- throws Exception
isDestroyed :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDestroyed object_ = jmethod object_ "isDestroyed" (\() -> (isDestroyed_impl (javaCast object_ :: GDGameLayer))) ()

isDestroyed_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDestroyed_super object_ = (isDestroyed_impl (javaCast object_ :: GDGameLayer))

isDestroyed_impl :: GDGameLayer -> IO (Bool)
isDestroyed_impl this = do
        (DestroyableBaseBehavior.isDestroyed ((jio (CombatBaseBehavior.getDestroyableBaseBehavior ((jget (this).combatBaseBehaviorP))))))


-- throws Exception
setDestroyed :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setDestroyed object_ a1 = jmethod object_ "setDestroyed" (\() -> (setDestroyed_impl (javaCast object_ :: GDGameLayer))) () a1

setDestroyed_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setDestroyed_super object_ a1 = (setDestroyed_impl (javaCast object_ :: GDGameLayer)) a1

setDestroyed_impl :: GDGameLayer -> Bool -> IO (())
setDestroyed_impl this destroyed = do
        Control.Monad.void (BasicArrayList.remove ((jget (this).gameLayerList)) this)
        Control.Monad.void (BasicArrayList.add ((jget (this).gameLayerDestroyedList)) this)
        Control.Monad.void (DestroyableBaseBehavior.setDestroyed ((jio (CombatBaseBehavior.getDestroyableBaseBehavior ((jget (this).combatBaseBehaviorP))))) destroyed)
        pure ()


move :: (JavaObjectClass this_) => this_ -> IO (())
move object_ = jmethod object_ "move" (\() -> (move_impl (javaCast object_ :: GDGameLayer))) ()

move_super :: (JavaObjectClass this_) => this_ -> IO (())
move_super object_ = (move_impl (javaCast object_ :: GDGameLayer))

move_impl :: GDGameLayer -> IO (())
move_impl this = do
        velocityX <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jget (this).velocityInterface))))))
        velocityY <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jget (this).velocityInterface))))))
        jset (this).realX (((jget (this).realX) + velocityX))
        jset (this).realY (((jget (this).realY) + velocityY))
        scaleFactorValue <- jpure ((jget ((jget (this).scaleFactorFactory)).dEFAULT_SCALE_VALUE))
        x <- jpure ((Prelude.fromIntegral (((jget (this).realX) `quot` (Prelude.fromIntegral scaleFactorValue)))))
        y <- jpure ((Prelude.fromIntegral (((jget (this).realY) `quot` (Prelude.fromIntegral scaleFactorValue)))))
        Control.Monad.void (MultiPlayerGameLayer.setPosition_super this.base x y (jget (JavaFieldOf.jfieldOf @"z" (this))))
        pure ()


isMovingX :: (JavaObjectClass this_) => this_ -> IO (Int)
isMovingX object_ = jmethod object_ "isMovingX" (\() -> (isMovingX_impl (javaCast object_ :: GDGameLayer))) ()

isMovingX_super :: (JavaObjectClass this_) => this_ -> IO (Int)
isMovingX_super object_ = (isMovingX_impl (javaCast object_ :: GDGameLayer))

isMovingX_impl :: GDGameLayer -> IO (Int)
isMovingX_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((((jio (BasicDecimal.getScaled ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jget (this).velocityInterface))))))) `quot` (jget (this).sCALE_FACTOR)))) :: Int32) :: Int))


isMovingY :: (JavaObjectClass this_) => this_ -> IO (Int)
isMovingY object_ = jmethod object_ "isMovingY" (\() -> (isMovingY_impl (javaCast object_ :: GDGameLayer))) ()

isMovingY_super :: (JavaObjectClass this_) => this_ -> IO (Int)
isMovingY_super object_ = (isMovingY_impl (javaCast object_ :: GDGameLayer))

isMovingY_impl :: GDGameLayer -> IO (Int)
isMovingY_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((((jio (BasicDecimal.getScaled ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jget (this).velocityInterface))))))) `quot` (jget (this).sCALE_FACTOR)))) :: Int32) :: Int))


setPosition :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
setPosition object_ a1 a2 a3 = jmethod object_ "setPosition" (\() -> (setPosition_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

setPosition_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
setPosition_super object_ a1 a2 a3 = (setPosition_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

setPosition_impl :: GDGameLayer -> Int -> Int -> Int -> IO (())
setPosition_impl this x y z = do
        Control.Monad.void (MultiPlayerGameLayer.setPosition_super this.base x y z)
        scaleFactorValue <- jpure ((jget ((jio (ScaleFactorFactory.getInstance))).dEFAULT_SCALE_VALUE))
        jset (this).realX ((Prelude.fromIntegral (x * scaleFactorValue)))
        jset (this).realY ((Prelude.fromIntegral (y * scaleFactorValue)))
        pure ()


addForceUsingPolarCoordinates :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
addForceUsingPolarCoordinates object_ a1 a2 a3 = jmethod object_ "addForceUsingPolarCoordinates" (\() -> (addForceUsingPolarCoordinates_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

addForceUsingPolarCoordinates_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
addForceUsingPolarCoordinates_super object_ a1 a2 a3 = (addForceUsingPolarCoordinates_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

addForceUsingPolarCoordinates_impl :: GDGameLayer -> Float -> Float -> Float -> IO (())
addForceUsingPolarCoordinates_impl this angle length clearing = do
        adjustedAngle <- newIORef =<< jpure ((Prelude.truncate angle) :: Int16)
        fix $ \loop -> pure () >>= \() -> readIORef adjustedAngle >>= \javaGuardValue_ -> when ((Prelude.fromIntegral javaGuardValue_ :: Int) > 359) $ javaIteration (loop) $ do
            jset adjustedAngle ((Prelude.fromIntegral ((Prelude.fromIntegral (jget adjustedAngle) :: Int) - 360)))
        fix $ \loop -> pure () >>= \() -> readIORef adjustedAngle >>= \javaGuardValue_ -> when ((Prelude.fromIntegral javaGuardValue_ :: Int) < 0) $ javaIteration (loop) $ do
            jset adjustedAngle ((Prelude.fromIntegral ((Prelude.fromIntegral (jget adjustedAngle) :: Int) + 360)))
        jset ((jget (this).gdObject)).forceAngle ((Prelude.fromIntegral (jget adjustedAngle) :: Int))
        Control.Monad.void (VelocityProperties.setVelocityi ((jget (this).velocityInterface)) ((Prelude.truncate length) * (Prelude.fromIntegral (jget (this).sCALE_FACTOR2))) (Prelude.fromIntegral (jget adjustedAngle) :: Int) 0)
        when (clearing == 1.0) $ do
            readIORef (this).processor >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget (this).moveProcessor)) $ do
                assignedValue <- (fmap (\value_ -> javaCast value_ :: Processor.Processor) (MoveAndUpdateProcessor.new_2 this this))
                jset (this).processor (assignedValue)
        pure ()


stopForce :: (JavaObjectClass this_) => this_ -> IO (())
stopForce object_ = jmethod object_ "stopForce" (\() -> (stopForce_impl (javaCast object_ :: GDGameLayer))) ()

stopForce_super :: (JavaObjectClass this_) => this_ -> IO (())
stopForce_super object_ = (stopForce_impl (javaCast object_ :: GDGameLayer))

stopForce_impl :: GDGameLayer -> IO (())
stopForce_impl this = do
        Control.Monad.void (VelocityProperties.setVelocityi ((jget (this).velocityInterface)) (0 :: Int64) 0 0)
        pure ()


addForce :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
addForce object_ a1 a2 = jmethod object_ "addForce" (\() -> (addForce_impl (javaCast object_ :: GDGameLayer))) () a1 a2

addForce_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
addForce_super object_ a1 a2 = (addForce_impl (javaCast object_ :: GDGameLayer)) a1 a2

addForce_impl :: GDGameLayer -> Int -> Int -> IO (())
addForce_impl this x y = do
        Control.Monad.void (BasicDecimal.setint ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jget (this).velocityInterface))))) (x * (jget (this).sCALE_FACTOR2)))
        Control.Monad.void (BasicDecimal.setint ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jget (this).velocityInterface))))) (y * (jget (this).sCALE_FACTOR2)))
        pure ()


updatePosition :: (JavaObjectClass this_) => this_ -> IO (())
updatePosition object_ = jmethod object_ "updatePosition" (\() -> (updatePosition_impl (javaCast object_ :: GDGameLayer))) ()

updatePosition_super :: (JavaObjectClass this_) => this_ -> IO (())
updatePosition_super object_ = (updatePosition_impl (javaCast object_ :: GDGameLayer))

updatePosition_impl :: GDGameLayer -> IO (())
updatePosition_impl this = do
        Control.Monad.void (GDGameLayer.setPosition this (jget ((jget (this).gdObject)).xP) (jget ((jget (this).gdObject)).yP) (jget ((jget (this).gdObject)).zOrder))
        pure ()


updateSize :: (JavaObjectClass this_) => this_ -> IO (())
updateSize object_ = jmethod object_ "updateSize" (\() -> (updateSize_impl (javaCast object_ :: GDGameLayer))) ()

updateSize_super :: (JavaObjectClass this_) => this_ -> IO (())
updateSize_super object_ = (updateSize_impl (javaCast object_ :: GDGameLayer))

updateSize_impl :: GDGameLayer -> IO (())
updateSize_impl this = do
        Control.Monad.void (MultiPlayerGameLayer.setWidth this (jget ((jget (this).gdObject)).width))
        Control.Monad.void (MultiPlayerGameLayer.setHeight this (jget ((jget (this).gdObject)).height))
        pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
process object_ a1 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: GDGameLayer))) () a1

process_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
process_super object_ a1 = (process_impl (javaCast object_ :: GDGameLayer)) a1

process_impl :: GDGameLayer -> Int64 -> IO (())
process_impl this timeDelta = do
        Control.Monad.void (Processor.processt ((jget (this).processor)) (timeDelta))
        pure ()


updateGDObject :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
updateGDObject object_ a1 = jmethod object_ "updateGDObject" (\() -> (updateGDObject_impl (javaCast object_ :: GDGameLayer))) () a1

updateGDObject_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
updateGDObject_super object_ a1 = (updateGDObject_impl (javaCast object_ :: GDGameLayer)) a1

updateGDObject_impl :: GDGameLayer -> Int64 -> IO (())
updateGDObject_impl this timeDelta = do
        Control.Monad.void (GDObject.setX ((jget (this).gdObject)) (jget (JavaFieldOf.jfieldOf @"x" (this))))
        Control.Monad.void (GDObject.setY ((jget (this).gdObject)) (jget (JavaFieldOf.jfieldOf @"y" (this))))
        Control.Monad.void (GDGameLayer.updateRotation this (timeDelta))
        opacity <- newIORef =<< jpure ((Prelude.truncate (jget ((jget (this).gdObject)).opacity)) :: Int)
        readIORef opacity >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            jset opacity (0)
        size <- jpure ((jlength (jget (this).initIndexedAnimationInterfaceArrayP)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (IndexedAnimation.setAlpha ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index))) (jget opacity))
            Control.Monad.void (ScalableBaseProcessor.process ((jget (this).scalableProcessor)) this (jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index)))
            readIORef ((jget (this).gdObject)).basicColor >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget ((jio (BasicColorFactory.getInstance))).nULL_COLOR)) $ do
                Control.Monad.void (IndexedAnimation.changeBasicColor ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index))) (jget ((jget (this).gdObject)).basicColor))
        pure ()


resetAnimation :: (JavaObjectClass this_) => this_ -> IO (())
resetAnimation object_ = jmethod object_ "resetAnimation" (\() -> (resetAnimation_impl (javaCast object_ :: GDGameLayer))) ()

resetAnimation_super :: (JavaObjectClass this_) => this_ -> IO (())
resetAnimation_super object_ = (resetAnimation_impl (javaCast object_ :: GDGameLayer))

resetAnimation_impl :: GDGameLayer -> IO (())
resetAnimation_impl this = do
        Control.Monad.void (ResetAnimationBehavior.resetAnimation ((jget (this).resetAnimationBehavior)) (jget (this).indexedAnimationInterfaceArrayP) (jget ((jget (this).gdObject)).animation))
        pure ()


-- throws Exception
animate :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
animate object_ a1 = jmethod object_ "animate" (\() -> (animate_impl (javaCast object_ :: GDGameLayer))) () a1

animate_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
animate_super object_ a1 = (animate_impl (javaCast object_ :: GDGameLayer)) a1

animate_impl :: GDGameLayer -> Int64 -> IO (())
animate_impl this timeDelta = do
        Control.Monad.void (VelocityBehaviorBase.reduce ((jget (this).velocityBehavior)) (javaCast (jget (this).velocityInterface)) 30 100)
        Control.Monad.void (GDAnimationBehaviorBase.animate ((jio (GDTwodBehavior.getAnimationBehavior ((jget (this).dimensionalBehavior))))) (jget (this).gdObject) (jget (this).initIndexedAnimationInterfaceArrayP) timeDelta)
        Control.Monad.void (Animation.nextFrame ((jget (this).primitiveDrawing)))
        pure ()


updateRotation :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
updateRotation object_ a1 = jmethod object_ "updateRotation" (\() -> (updateRotation_impl (javaCast object_ :: GDGameLayer))) () a1

updateRotation_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
updateRotation_super object_ a1 = (updateRotation_impl (javaCast object_ :: GDGameLayer)) a1

updateRotation_impl :: GDGameLayer -> Int64 -> IO (())
updateRotation_impl this timeDelta = do
        Control.Monad.void (GDTwodBehavior.updateRotation ((jget (this).dimensionalBehavior)) this (timeDelta))
        pure ()


setScalable :: (JavaObjectClass this_) => this_ -> IO (())
setScalable object_ = jmethod object_ "setScalable" (\() -> (setScalable_impl (javaCast object_ :: GDGameLayer))) ()

setScalable_super :: (JavaObjectClass this_) => this_ -> IO (())
setScalable_super object_ = (setScalable_impl (javaCast object_ :: GDGameLayer))

setScalable_impl :: GDGameLayer -> IO (())
setScalable_impl this = do
        readIORef (this).scalableProcessor >>= \javaGuardValue_ -> when (javaGuardValue_ == (jio (ScalableBaseProcessor.getInstance))) $ do
            size <- jpure ((jlength (jget (this).initIndexedAnimationInterfaceArrayP)))
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                Control.Monad.void (IndexedAnimation.setMaxScale ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index))) (5.0) (5.0))
        assignedValue <- (fmap (\value_ -> javaCast value_ :: ScalableBaseProcessor.ScalableBaseProcessor) (ScalableProcessor.getInstance))
        jset (this).scalableProcessor (assignedValue)
        pure ()


-- throws Exception
isDestination :: (JavaObjectClass this_) => this_ -> GDGameLayer -> IO (Bool)
isDestination object_ a1 = jmethod object_ "isDestination" (\() -> (isDestination_impl (javaCast object_ :: GDGameLayer))) () a1

isDestination_super :: (JavaObjectClass this_) => this_ -> GDGameLayer -> IO (Bool)
isDestination_super object_ a1 = (isDestination_impl (javaCast object_ :: GDGameLayer)) a1

isDestination_impl :: GDGameLayer -> GDGameLayer -> IO (Bool)
isDestination_impl this gdGameLayer = do
        javaThrow ((JavaException "RuntimeException" ""))


-- throws Exception
animationFrameCount :: (JavaObjectClass this_) => this_ -> IO (Int)
animationFrameCount object_ = jmethod object_ "animationFrameCount" (\() -> (animationFrameCount_impl (javaCast object_ :: GDGameLayer))) ()

animationFrameCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
animationFrameCount_super object_ = (animationFrameCount_impl (javaCast object_ :: GDGameLayer))

animationFrameCount_impl :: GDGameLayer -> IO (Int)
animationFrameCount_impl this = do
        (IndexedAnimation.getSize ((jio (GDGameLayer.getIndexedAnimationInterface this))))


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint object_ a1 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDGameLayer))) () a1

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint_super object_ a1 = (paint_impl (javaCast object_ :: GDGameLayer)) a1

paint_impl :: GDGameLayer -> Graphics.Graphics -> IO (())
paint_impl this graphics = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "paint" e)
            ) $ do
            Control.Monad.void (MultiPlayerGameLayer.paintFirst_super this.base graphics)
            viewPosition <- (MultiPlayerGameLayer.getViewPosition this)
            x <- (ViewPositionBase.getX viewPosition)
            y <- (ViewPositionBase.getY viewPosition)
            Control.Monad.void (IndexedAnimation.paintXY ((jindex ((jget (this).indexedAnimationInterfaceArrayP)) ((jget ((jget (this).gdObject)).animation)))) graphics x y)
            Control.Monad.void (Animation.paintXY ((jget (this).primitiveDrawing)) graphics x y)
            maskPresent <- GDGameLayer.hasCollisionMask this
            if not maskPresent then GDGameLayer.paintDebug this graphics else do
                w <- MultiPlayerGameLayer.getWidth this
                h <- MultiPlayerGameLayer.getHeight this
                obj <- readIORef this.gdObject
                animation <- readIORef obj.animation
                frame <- GDGameLayer.getIndexedAnimationInterface this >>= IndexedAnimation.getFrame
                masks <- readIORef this.rectangleArrayOfArrays
                let mask = jindex (jindex masks animation) frame
                GDLayerDebug.draw graphics x y w h mask (GDGameLayer.paintDebug this graphics)
        pure ()


paintThreed :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintThreed object_ a1 = jmethod object_ "paintThreed" (\() -> (paintThreed_impl (javaCast object_ :: GDGameLayer))) () a1

paintThreed_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintThreed_super object_ a1 = (paintThreed_impl (javaCast object_ :: GDGameLayer)) a1

paintThreed_impl :: GDGameLayer -> Graphics.Graphics -> IO (())
paintThreed_impl this graphics = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "paintThreed" e)
            ) $ do
            viewPosition <- (MultiPlayerGameLayer.getViewPosition this)
            x <- (ViewPositionBase.getX viewPosition)
            y <- (ViewPositionBase.getY viewPosition)
            z <- (ViewPositionBase.getZ viewPosition)
            Control.Monad.void (IndexedAnimation.paintThreedXYZ ((jindex ((jget (this).indexedAnimationInterfaceArrayP)) ((jget ((jget (this).gdObject)).animation)))) graphics x y z)
            Control.Monad.void (Animation.paintThreedXYZ ((jget (this).primitiveDrawing)) graphics x y z)
        pure ()


paintPoints :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintPoints object_ a1 = jmethod object_ "paintPoints" (\() -> (paintPoints_impl (javaCast object_ :: GDGameLayer))) () a1

paintPoints_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintPoints_super object_ a1 = (paintPoints_impl (javaCast object_ :: GDGameLayer)) a1

paintPoints_impl :: GDGameLayer -> Graphics.Graphics -> IO (())
paintPoints_impl this graphics = do
        pure ()


paintAngle :: (JavaObjectClass this_) => this_ -> Int16 -> Graphics.Graphics -> IO (())
paintAngle object_ a1 a2 = jmethod object_ "paintAngle" (\() -> (paintAngle_impl (javaCast object_ :: GDGameLayer))) () a1 a2

paintAngle_super :: (JavaObjectClass this_) => this_ -> Int16 -> Graphics.Graphics -> IO (())
paintAngle_super object_ a1 a2 = (paintAngle_impl (javaCast object_ :: GDGameLayer)) a1 a2

paintAngle_impl :: GDGameLayer -> Int16 -> Graphics.Graphics -> IO (())
paintAngle_impl this angle graphics = do
        adjustedAngle <- jpure ((Prelude.fromIntegral angle :: Int))
        pure ()
        pure ()


paintDebug :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintDebug object_ a1 = jmethod object_ "paintDebug" (\() -> (paintDebug_impl (javaCast object_ :: GDGameLayer))) () a1

paintDebug_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintDebug_super object_ a1 = (paintDebug_impl (javaCast object_ :: GDGameLayer)) a1

paintDebug_impl :: GDGameLayer -> Graphics.Graphics -> IO (())
paintDebug_impl this graphics = do
        Control.Monad.void (MultiPlayerGameLayer.paintDebug_super this.base graphics)
        Control.Monad.void (CollidableBaseBehavior.paint ((jio (MultiPlayerGameLayer.getCollidableInferface this))) (javaCast this) graphics)
        pure ()


setBasicColor :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColor object_ a1 = jmethod object_ "setBasicColor" (\() -> (setBasicColor_impl (javaCast object_ :: GDGameLayer))) () a1

setBasicColor_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColor_super object_ a1 = (setBasicColor_impl (javaCast object_ :: GDGameLayer)) a1

setBasicColor_impl :: GDGameLayer -> BasicColor.BasicColor -> IO (())
setBasicColor_impl this basicColor = do
        Control.Monad.void (IndexedAnimation.setBasicColorP ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (0))) basicColor)
        pure ()


setBackgroundBasicColor :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBackgroundBasicColor object_ a1 = jmethod object_ "setBackgroundBasicColor" (\() -> (setBackgroundBasicColor_impl (javaCast object_ :: GDGameLayer))) () a1

setBackgroundBasicColor_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBackgroundBasicColor_super object_ a1 = (setBackgroundBasicColor_impl (javaCast object_ :: GDGameLayer)) a1

setBackgroundBasicColor_impl :: GDGameLayer -> BasicColor.BasicColor -> IO (())
setBackgroundBasicColor_impl this basicColor = do
        Control.Monad.void (IndexedAnimation.setBackgroundBasicColorP ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (0))) basicColor)
        pure ()


-- Java overloads of setText: calls the overload for the types of the arguments
setText :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (())
setText this a1
    | joverloadExact a1 (javaNull :: String) = setText_overload2 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Int) = setText_overload1 this (javaCast a1 :: Int)
    | joverloadMatches a1 (javaNull :: String) = setText_overload2 this (javaCast a1 :: String)
    | otherwise = setText_overload2 this (javaCast a1 :: String)

setText_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setText_overload1 object_ a1 = jmethod object_ "setText_overload1" (\() -> (setText_overload1_impl (javaCast object_ :: GDGameLayer))) () a1

setText_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setText_overload1_super object_ a1 = (setText_overload1_impl (javaCast object_ :: GDGameLayer)) a1

setText_overload1_impl :: GDGameLayer -> Int -> IO (())
setText_overload1_impl this value = do
        Control.Monad.void (GDGameLayer.setText this (javaToString value))
        pure ()


setText_overload2 :: (JavaObjectClass this_) => this_ -> String -> IO (())
setText_overload2 object_ a1 = jmethod object_ "setText_overload2" (\() -> (setText_overload2_impl (javaCast object_ :: GDGameLayer))) () a1

setText_overload2_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setText_overload2_super object_ a1 = (setText_overload2_impl (javaCast object_ :: GDGameLayer)) a1

setText_overload2_impl :: GDGameLayer -> String -> IO (())
setText_overload2_impl this text = do
        textInterface <- jpure (((javaCast (jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (0)) :: TextInterface.TextInterface)))
        if (text == javaNull) then do
            Control.Monad.void (TextInterface.setTextWithOnMeasure textInterface (jget ((jget (this).stringUtil)).eMPTY_STRING) (jget (this).textChangeListener))
        else do
            Control.Monad.void (TextInterface.setTextWithOnMeasure textInterface text (jget (this).textChangeListener))
        pure ()


onMeasure :: (JavaObjectClass this_) => this_ -> IO (())
onMeasure object_ = jmethod object_ "onMeasure" (\() -> (onMeasure_impl (javaCast object_ :: GDGameLayer))) ()

onMeasure_super :: (JavaObjectClass this_) => this_ -> IO (())
onMeasure_super object_ = (onMeasure_impl (javaCast object_ :: GDGameLayer))

onMeasure_impl :: GDGameLayer -> IO (())
onMeasure_impl this = do
        javaThrow ((JavaException "RuntimeException" ""))
        pure ()


text :: (JavaObjectClass this_) => this_ -> IO (String)
text object_ = jmethod object_ "text" (\() -> (text_impl (javaCast object_ :: GDGameLayer))) ()

text_super :: (JavaObjectClass this_) => this_ -> IO (String)
text_super object_ = (text_impl (javaCast object_ :: GDGameLayer))

text_impl :: GDGameLayer -> IO (String)
text_impl this = do
        textInterface <- jpure (((javaCast (jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (0)) :: TextInterface.TextInterface)))
        (TextInterface.getText textInterface)


getDimensionalBehavior :: (JavaObjectClass this_) => this_ -> IO (GDTwodBehavior.GDTwodBehavior)
getDimensionalBehavior object_ = jmethod object_ "getDimensionalBehavior" (\() -> (getDimensionalBehavior_impl (javaCast object_ :: GDGameLayer))) ()

getDimensionalBehavior_super :: (JavaObjectClass this_) => this_ -> IO (GDTwodBehavior.GDTwodBehavior)
getDimensionalBehavior_super object_ = (getDimensionalBehavior_impl (javaCast object_ :: GDGameLayer))

getDimensionalBehavior_impl :: GDGameLayer -> IO (GDTwodBehavior.GDTwodBehavior)
getDimensionalBehavior_impl this = do
        jpure ((jget (this).dimensionalBehavior))


setValue :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setValue object_ a1 = jmethod object_ "setValue" (\() -> (setValue_impl (javaCast object_ :: GDGameLayer))) () a1

setValue_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setValue_super object_ a1 = (setValue_impl (javaCast object_ :: GDGameLayer)) a1

setValue_impl :: GDGameLayer -> Int -> IO (())
setValue_impl this value = do
        javaThrow ((JavaException "RuntimeException" ""))
        pure ()


value :: (JavaObjectClass this_) => this_ -> IO (Int)
value object_ = jmethod object_ "value" (\() -> (value_impl (javaCast object_ :: GDGameLayer))) ()

value_super :: (JavaObjectClass this_) => this_ -> IO (Int)
value_super object_ = (value_impl (javaCast object_ :: GDGameLayer))

value_impl :: GDGameLayer -> IO (Int)
value_impl this = do
        javaThrow ((JavaException "RuntimeException" ""))


toStringAppend :: (JavaObjectClass this_) => this_ -> StringMaker.StringMaker -> IO (())
toStringAppend object_ a1 = jmethod object_ "toStringAppend" (\() -> (toStringAppend_impl (javaCast object_ :: GDGameLayer))) () a1

toStringAppend_super :: (JavaObjectClass this_) => this_ -> StringMaker.StringMaker -> IO (())
toStringAppend_super object_ a1 = (toStringAppend_impl (javaCast object_ :: GDGameLayer)) a1

toStringAppend_impl :: GDGameLayer -> StringMaker.StringMaker -> IO (())
toStringAppend_impl this stringBuffer = do
        Control.Monad.void (MultiPlayerGameLayer.toStringAppend_super this.base stringBuffer)
        readIORef (this).dimensionalBehavior >>= \javaGuardValue_ -> when (javaGuardValue_ /= javaNull) $ do
            Control.Monad.void (GDAnimationBehaviorBase.toString ((jio (GDTwodBehavior.getAnimationBehavior ((jget (this).dimensionalBehavior))))) (jget (this).gdObject) stringBuffer)
        Control.Monad.void (StringMaker.append stringBuffer (jio (GDObject.toString ((jget (this).gdObject)))))
        pure ()


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: GDGameLayer))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: GDGameLayer))

toString_impl :: GDGameLayer -> IO (String)
toString_impl this = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (GDGameLayer.toStringAppend this stringBuffer)
        (StringMaker.toString stringBuffer)

-- Java nested class MoveProcessor: move it to its own module MoveProcessor
-- Java nested class MoveAndUpdateProcessor: move it to its own module MoveAndUpdateProcessor
-- Java nested class GDTextChangeListener: move it to its own module GDTextChangeListener

