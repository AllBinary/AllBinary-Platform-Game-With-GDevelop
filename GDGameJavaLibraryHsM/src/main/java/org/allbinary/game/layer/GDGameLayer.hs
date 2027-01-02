{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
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

import MultiPlayerGameLayer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, clipToSprite, clipToSprite_super, clipToSprite_impl, initPathDrawing_j4, initPathDrawing_j4_super, initPathDrawing_j4_impl, initPathDrawing, initPathDrawing_j5, initPathDrawing_j5_super, initPathDrawing_j5_impl, initPathDrawing, initRectanglePath, initRectanglePath_super, initRectanglePath_impl, rectangleCoordinate, rectangleCoordinate_super, rectangleCoordinate_impl, initAbilityBar, initAbilityBar_super, initAbilityBar_impl, control, control_super, control_impl, initField, initField_super, initField_impl, initResourceBar, initResourceBar_super, initResourceBar_impl, barValue, barValue_super, barValue_impl, setBarValue, setBarValue_super, setBarValue_impl, score, score_super, score_impl, setScore, setScore_super, setScore_impl, initScore, initScore_super, initScore_impl, initScrollView, initScrollView_super, initScrollView_impl, textStyle, textStyle_super, textStyle_impl, setTextGeometry, setTextGeometry_super, setTextGeometry_impl, initBitmapText, initBitmapText_super, initBitmapText_impl, reflect, reflect_super, reflect_impl, configureUnits, configureUnits_super, configureUnits_impl, setUnits, setUnits_super, setUnits_impl, configurePanel, configurePanel_super, configurePanel_impl, initGrid, initGrid_super, initGrid_impl, initTiledScene, initTiledScene_super, initTiledScene_impl, pathBox, pathBox_super, pathBox_impl, hasPathBox, hasPathBox_super, hasPathBox_impl, pathContact, pathContact_super, pathContact_impl, hasPathOrigin, hasPathOrigin_super, hasPathOrigin_impl, spriteOriginX, spriteOriginX_super, spriteOriginX_impl, spriteOriginY, spriteOriginY_super, spriteOriginY_impl, pathContains, pathContains_super, pathContains_impl, pathFrame, pathFrame_super, pathFrame_impl, setSliderAngle, setSliderAngle_super, setSliderAngle_impl, sliderCoordinate, sliderCoordinate_super, sliderCoordinate_impl, initSelector, initSelector_super, initSelector_impl, beginMap, beginMap_super, beginMap_impl, configureCharacterSelector, configureCharacterSelector_super, configureCharacterSelector_impl, configureWeaponHud, configureWeaponHud_super, configureWeaponHud_impl, configureUpgradePicker, configureUpgradePicker_super, configureUpgradePicker_impl, configureCenteredText, configureCenteredText_super, configureCenteredText_impl, hitTop, hitTop_super, hitTop_impl, hitBottom, hitBottom_super, hitBottom_impl, configureTextBackdrop, configureTextBackdrop_super, configureTextBackdrop_impl, hasCollisionMask, hasCollisionMask_super, hasCollisionMask_impl, setGDObject, setGDObject_super, setGDObject_impl, set, set_super, set_impl, getVelocityProperties, getVelocityProperties_super, getVelocityProperties_impl, setRotation, setRotation_super, setRotation_impl, getInitIndexedAnimationInterfaceArray, getInitIndexedAnimationInterfaceArray_super, getInitIndexedAnimationInterfaceArray_impl, setIndexedAnimationInterfaceArray, setIndexedAnimationInterfaceArray_super, setIndexedAnimationInterfaceArray_impl, getIndexedAnimationInterfaceArray, getIndexedAnimationInterfaceArray_super, getIndexedAnimationInterfaceArray_impl, getIndexedAnimationInterface, getIndexedAnimationInterface_super, getIndexedAnimationInterface_impl, getCombatBaseBehavior, getCombatBaseBehavior_super, getCombatBaseBehavior_impl, damage, damage_super, damage_impl, getDamage, getDamage_super, getDamage_impl, isDestroyed, isDestroyed_super, isDestroyed_impl, setDestroyed, setDestroyed_super, setDestroyed_impl, move, move_super, move_impl, isMovingX, isMovingX_super, isMovingX_impl, isMovingY, isMovingY_super, isMovingY_impl, setPosition, setPosition_super, setPosition_impl, addForceUsingPolarCoordinates_overload1, addForceUsingPolarCoordinates_overload1_super, addForceUsingPolarCoordinates_overload1_impl, addForceUsingPolarCoordinates, addForceUsingPolarCoordinates_overload2, addForceUsingPolarCoordinates_overload2_super, addForceUsingPolarCoordinates_overload2_impl, addForceUsingPolarCoordinates, linearVelocityAngle, linearVelocityAngle_super, linearVelocityAngle_impl, stopForce, stopForce_super, stopForce_impl, addForce_overload1, addForce_overload1_super, addForce_overload1_impl, addForce, addForce_overload2, addForce_overload2_super, addForce_overload2_impl, addForce, rememberPlacement, rememberPlacement_super, rememberPlacement_impl, restorePlacement, restorePlacement_super, restorePlacement_impl, updatePosition, updatePosition_super, updatePosition_impl, updateSize, updateSize_super, updateSize_impl, process, process_super, process_impl, updateGDObject, updateGDObject_super, updateGDObject_impl, hasAnimationEnded, hasAnimationEnded_super, hasAnimationEnded_impl, resetFrameTime, resetFrameTime_super, resetFrameTime_impl, pauseAnimation, pauseAnimation_super, pauseAnimation_impl, changeFrame, changeFrame_super, changeFrame_impl, advanceSingleFrame, advanceSingleFrame_super, advanceSingleFrame_impl, singleFrameEnded, singleFrameEnded_super, singleFrameEnded_impl, resetAnimation, resetAnimation_super, resetAnimation_impl, animate, animate_super, animate_impl, updateRotation, updateRotation_super, updateRotation_impl, setScaleWidth, setScaleWidth_super, setScaleWidth_impl, setScalable, setScalable_super, setScalable_impl, isDestination, isDestination_super, isDestination_impl, animationFrameCount, animationFrameCount_super, animationFrameCount_impl, paint, paint_super, paint_impl, paintView, paintView_super, paintView_impl, paintContents, paintContents_super, paintContents_impl, paintThreed, paintThreed_super, paintThreed_impl, paintPoints, paintPoints_super, paintPoints_impl, paintAngle, paintAngle_super, paintAngle_impl, paintDebug, paintDebug_super, paintDebug_impl, setBasicColor, setBasicColor_super, setBasicColor_impl, setBackgroundBasicColor, setBackgroundBasicColor_super, setBackgroundBasicColor_impl, setText_overload1, setText_overload1_super, setText_overload1_impl, setText, setText_overload2, setText_overload2_super, setText_overload2_impl, setText, onMeasure, onMeasure_super, onMeasure_impl, text, text_super, text_impl, getDimensionalBehavior, getDimensionalBehavior_super, getDimensionalBehavior_impl, setValue, setValue_super, setValue_impl, value, value_super, value_impl, toStringAppend, toStringAppend_super, toStringAppend_impl, toString, toString_super, toString_impl, stringUtil, frameUtil, hACK_ANIMATION_NAME, scaleFactorFactory, sCALE_FACTOR, sCALE_FACTOR2, quarterWidth, quarterHeight, combatBaseBehaviorP, initIndexedAnimationInterfaceArrayP, indexedAnimationInterfaceArrayP, resetAnimationBehavior, velocityInterface, realX, realY, dimensionalBehavior, gameLayerList, gameLayerDestroyedList, behaviorList, rectangleArrayOfArrays, linkedGDGameLayerList, nO_TILE_SURFACES, tileSurfaces, spriteMask, maskSource, assignment, maskAssignment, bitmapText, rectanglePath, strokeSurface, abilities, scoreField, viewControl, field, fieldMask, barMaximum, barValueField, scrollView, buttonEffect, styledText, pathOverlay, nO_WORLD_IMAGE, sHARED_FRAME_FACTORY, nO_EMITTERS, emitters, tiledImage, mirrored, unitWidth, fullWidth, panelMargins, panelTiled, textureOffsetX, textureOffsetY, worldImage, recolorizer, skeleton, tiledScene, grid, pathFrameField, pathOriginX, pathOriginY, hasPathBoxField, pathLeft, pathTop, pathRight, pathBottom, sliderAngle, viewOriginX, renderView, lightMap, selector, minimap, chatBubble, viewOriginY, viewZoom, mAX_ANDROID_SPRITE_EDGE, spriteRasterWidth, spriteRasterHeight, projectWidth, titleMenu, upgradePicker, gamepadTester, weaponHud, characterSelector, questPanel, gameOverDialog, dialogueBox, transition, dialog, shop, floatingLabel, sceneLayerVisible, gdObject, primitiveDrawing, scalableProcessor, moveProcessor, processor, velocityBehavior, centeredTextBox, textChangeListener, placementX, placementY, hasPlacement, timedAnimation, animationPaused, pausedFrame, singleFrameElapsed, singleFrameDuration, textEntryActive, textEntryValue)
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
import qualified JavaForEach
import qualified ResetAnimationBehavior -- same package or java.lang
import qualified GDTwodBehavior -- same package or java.lang
import qualified GDBitmapText -- same package or java.lang
import qualified GDRectanglePath -- same package or java.lang
import qualified GDStrokeSurface -- same package or java.lang
import qualified GDPrimitiveDrawing -- same package or java.lang
import qualified GDAbilityBar -- same package or java.lang
import qualified GDViewControl -- same package or java.lang
import qualified GDMarchingField -- same package or java.lang
import qualified GDScrollView -- same package or java.lang
import qualified GDButtonEffect -- same package or java.lang
import qualified GDRichText -- same package or java.lang
import qualified GDWorldImage -- same package or java.lang
import qualified GDParticleEmitter -- same package or java.lang
import qualified GDSkeletalSprite -- same package or java.lang
import qualified GDTiledScene -- same package or java.lang
import qualified GDMutableGrid -- same package or java.lang
import qualified GDCameraProjection -- same package or java.lang
import qualified GDRenderView -- same package or java.lang
import qualified GDLightMap -- same package or java.lang
import qualified GDLevelSelector -- same package or java.lang
import qualified GDMinimap -- same package or java.lang
import qualified GDChatBubble -- same package or java.lang
import qualified Panel -- same package or java.lang
import qualified ScalableBaseProcessor -- same package or java.lang
import qualified MoveProcessor -- same package or java.lang
import qualified GDTextChangeListener -- same package or java.lang
import qualified ResetRotationAnimationBehavior -- same package or java.lang
import qualified GDThreedBehavior -- same package or java.lang
import qualified GDAnimationBehaviorBase -- same package or java.lang
import qualified MoveAndUpdateProcessor -- same package or java.lang
import qualified GDIndividualAnimationBehavior -- same package or java.lang
import qualified ScalableProcessor -- same package or java.lang
import qualified LogUtil -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified DestroyableBaseBehavior -- same package or java.lang
import qualified BasicDecimal -- same package or java.lang
import qualified Image -- same package or java.lang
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
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDPathMotion -- org.allbinary.game.canvas.GDPathMotion
import qualified GDTitleMenu -- org.allbinary.game.canvas.GDTitleMenu
import qualified GDUpgradePicker -- org.allbinary.game.canvas.GDUpgradePicker
import qualified GDGamepadTester -- org.allbinary.game.canvas.GDGamepadTester
import qualified GDWeaponHud -- org.allbinary.game.canvas.GDWeaponHud
import qualified GDCharacterSelector -- org.allbinary.game.canvas.GDCharacterSelector
import qualified GDQuestUI -- org.allbinary.game.canvas.GDQuestUI
import qualified GDGameOverDialog -- org.allbinary.game.canvas.GDGameOverDialog
import qualified GDDialogueBox -- org.allbinary.game.canvas.GDDialogueBox
import qualified GDFlashTransition -- org.allbinary.game.canvas.GDFlashTransition
import qualified GDRecolorizer -- org.allbinary.game.canvas.GDRecolorizer
import qualified GDSettingsDialog -- org.allbinary.game.canvas.GDSettingsDialog
import qualified GDShopDialog -- org.allbinary.game.canvas.GDShopDialog
import qualified NullGraphics -- javax.microedition.lcdui.NullGraphics
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified IndexedAnimationBehavior -- org.allbinary.animation.IndexedAnimationBehavior
import qualified NullIndexedAnimationFactory -- org.allbinary.animation.NullIndexedAnimationFactory
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified RotationAnimation -- org.allbinary.animation.RotationAnimation
import qualified CustomTextBoxIndexedAnimationFactory -- org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
import qualified TextChangeListener -- org.allbinary.animation.text.TextChangeListener
import qualified Processor -- org.allbinary.canvas.Processor
import qualified CombatBaseBehavior -- org.allbinary.game.combat.CombatBaseBehavior
import qualified DamageableBaseBehavior -- org.allbinary.game.combat.damage.DamageableBaseBehavior
import qualified GDDestroyableSimpleBehavior -- org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDVideoTimeline -- org.allbinary.game.layout.GDVideoTimeline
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
    , tileSurfaces :: IORef (JavaArray (Int))
    , spriteMask :: IORef (GDGameLayer)
    , maskSource :: IORef (Bool)
    , assignment :: IORef (Int)
    , maskAssignment :: IORef (Int)
    , bitmapText :: IORef (GDBitmapText.GDBitmapText)
    , rectanglePath :: IORef (GDRectanglePath.GDRectanglePath)
    , strokeSurface :: IORef (GDStrokeSurface.GDStrokeSurface)
    , abilities :: IORef (GDAbilityBar.GDAbilityBar)
    , scoreField :: IORef (Double)
    , viewControl :: IORef (GDViewControl.GDViewControl)
    , field :: IORef (GDMarchingField.GDMarchingField)
    , fieldMask :: IORef (GDMarchingField.GDMarchingField)
    , barMaximum :: IORef (Int)
    , barValueField :: IORef (Double)
    , scrollView :: IORef (GDScrollView.GDScrollView)
    , buttonEffect :: IORef (GDButtonEffect.GDButtonEffect)
    , styledText :: IORef (GDRichText.GDRichText)
    , pathOverlay :: IORef (GDPathMotion.GDPathMotion)
    , emitters :: IORef (JavaArray (GDParticleEmitter.GDParticleEmitter))
    , tiledImage :: IORef (Bool)
    , mirrored :: IORef (Bool)
    , unitWidth :: IORef (Int)
    , fullWidth :: IORef (Int)
    , panelMargins :: IORef (JavaArray (Int))
    , panelTiled :: IORef (Bool)
    , textureOffsetX :: IORef (Double)
    , textureOffsetY :: IORef (Double)
    , worldImage :: IORef (JavaArray (GDWorldImage.GDWorldImage))
    , recolorizer :: IORef (GDRecolorizer.GDRecolorizer)
    , skeleton :: IORef (GDSkeletalSprite.GDSkeletalSprite)
    , tiledScene :: IORef (GDTiledScene.GDTiledScene)
    , grid :: IORef (GDMutableGrid.GDMutableGrid)
    , pathFrameField :: IORef (Bool)
    , pathOriginX :: IORef (Double)
    , pathOriginY :: IORef (Double)
    , hasPathBoxField :: IORef (Bool)
    , pathLeft :: IORef (Double)
    , pathTop :: IORef (Double)
    , pathRight :: IORef (Double)
    , pathBottom :: IORef (Double)
    , sliderAngle :: IORef (Int)
    , viewOriginX :: IORef (Int)
    , renderView :: IORef (GDRenderView.GDRenderView)
    , lightMap :: IORef (GDLightMap.GDLightMap)
    , selector :: IORef (GDLevelSelector.GDLevelSelector)
    , minimap :: IORef (GDMinimap.GDMinimap)
    , chatBubble :: IORef (GDChatBubble.GDChatBubble)
    , viewOriginY :: IORef (Int)
    , viewZoom :: IORef (Double)
    , spriteRasterWidth :: IORef (Int)
    , spriteRasterHeight :: IORef (Int)
    , projectWidth :: IORef (Bool)
    , titleMenu :: IORef (GDTitleMenu.GDTitleMenu)
    , upgradePicker :: IORef (GDUpgradePicker.GDUpgradePicker)
    , gamepadTester :: IORef (JavaArray (GDGamepadTester.GDGamepadTester))
    , weaponHud :: IORef (GDWeaponHud.GDWeaponHud)
    , characterSelector :: IORef (GDCharacterSelector.GDCharacterSelector)
    , questPanel :: IORef (Panel.Panel)
    , gameOverDialog :: IORef (GDGameOverDialog.GDGameOverDialog)
    , dialogueBox :: IORef (GDDialogueBox.GDDialogueBox)
    , transition :: IORef (JavaArray (GDFlashTransition.GDFlashTransition))
    , dialog :: IORef (GDSettingsDialog.GDSettingsDialog)
    , shop :: IORef (GDShopDialog.GDShopDialog)
    , floatingLabel :: IORef (String)
    , sceneLayerVisible :: IORef (Bool)
    , gdObject :: IORef (GDObject.GDObject)
    , primitiveDrawing :: IORef (Animation.Animation)
    , scalableProcessor :: IORef (ScalableBaseProcessor.ScalableBaseProcessor)
    , moveProcessor :: IORef (Processor.Processor)
    , processor :: IORef (Processor.Processor)
    , velocityBehavior :: IORef (VelocityBehaviorBase.VelocityBehaviorBase)
    , centeredTextBox :: IORef (Bool)
    , textChangeListener :: IORef (TextChangeListener.TextChangeListener)
    , placementX :: IORef (Int)
    , placementY :: IORef (Int)
    , hasPlacement :: IORef (Bool)
    , timedAnimation :: IORef (Int)
    , animationPaused :: IORef (Bool)
    , pausedFrame :: IORef (Int)
    , singleFrameElapsed :: IORef (Int64)
    , singleFrameDuration :: IORef (Int)
    , textEntryActive :: IORef (Bool)
    , textEntryValue :: IORef (String)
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

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "tileSurfaces" GDGameLayer a where
    jfieldOf object = object.tileSurfaces

instance (a ~ (GDGameLayer)) => JavaFieldOf.JFieldOf "spriteMask" GDGameLayer a where
    jfieldOf object = object.spriteMask

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "maskSource" GDGameLayer a where
    jfieldOf object = object.maskSource

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "assignment" GDGameLayer a where
    jfieldOf object = object.assignment

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "maskAssignment" GDGameLayer a where
    jfieldOf object = object.maskAssignment

instance (a ~ (GDBitmapText.GDBitmapText)) => JavaFieldOf.JFieldOf "bitmapText" GDGameLayer a where
    jfieldOf object = object.bitmapText

instance (a ~ (GDRectanglePath.GDRectanglePath)) => JavaFieldOf.JFieldOf "rectanglePath" GDGameLayer a where
    jfieldOf object = object.rectanglePath

instance (a ~ (GDStrokeSurface.GDStrokeSurface)) => JavaFieldOf.JFieldOf "strokeSurface" GDGameLayer a where
    jfieldOf object = object.strokeSurface

instance (a ~ (GDAbilityBar.GDAbilityBar)) => JavaFieldOf.JFieldOf "abilities" GDGameLayer a where
    jfieldOf object = object.abilities

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "scoreField" GDGameLayer a where
    jfieldOf object = object.scoreField

instance (a ~ (GDViewControl.GDViewControl)) => JavaFieldOf.JFieldOf "viewControl" GDGameLayer a where
    jfieldOf object = object.viewControl

instance (a ~ (GDMarchingField.GDMarchingField)) => JavaFieldOf.JFieldOf "field" GDGameLayer a where
    jfieldOf object = object.field

instance (a ~ (GDMarchingField.GDMarchingField)) => JavaFieldOf.JFieldOf "fieldMask" GDGameLayer a where
    jfieldOf object = object.fieldMask

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "barMaximum" GDGameLayer a where
    jfieldOf object = object.barMaximum

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "barValueField" GDGameLayer a where
    jfieldOf object = object.barValueField

instance (a ~ (GDScrollView.GDScrollView)) => JavaFieldOf.JFieldOf "scrollView" GDGameLayer a where
    jfieldOf object = object.scrollView

instance (a ~ (GDButtonEffect.GDButtonEffect)) => JavaFieldOf.JFieldOf "buttonEffect" GDGameLayer a where
    jfieldOf object = object.buttonEffect

instance (a ~ (GDRichText.GDRichText)) => JavaFieldOf.JFieldOf "styledText" GDGameLayer a where
    jfieldOf object = object.styledText

instance (a ~ (GDPathMotion.GDPathMotion)) => JavaFieldOf.JFieldOf "pathOverlay" GDGameLayer a where
    jfieldOf object = object.pathOverlay

instance (a ~ (JavaArray (GDParticleEmitter.GDParticleEmitter))) => JavaFieldOf.JFieldOf "emitters" GDGameLayer a where
    jfieldOf object = object.emitters

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "tiledImage" GDGameLayer a where
    jfieldOf object = object.tiledImage

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "mirrored" GDGameLayer a where
    jfieldOf object = object.mirrored

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "unitWidth" GDGameLayer a where
    jfieldOf object = object.unitWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fullWidth" GDGameLayer a where
    jfieldOf object = object.fullWidth

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "panelMargins" GDGameLayer a where
    jfieldOf object = object.panelMargins

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "panelTiled" GDGameLayer a where
    jfieldOf object = object.panelTiled

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "textureOffsetX" GDGameLayer a where
    jfieldOf object = object.textureOffsetX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "textureOffsetY" GDGameLayer a where
    jfieldOf object = object.textureOffsetY

instance (a ~ (JavaArray (GDWorldImage.GDWorldImage))) => JavaFieldOf.JFieldOf "worldImage" GDGameLayer a where
    jfieldOf object = object.worldImage

instance (a ~ (GDRecolorizer.GDRecolorizer)) => JavaFieldOf.JFieldOf "recolorizer" GDGameLayer a where
    jfieldOf object = object.recolorizer

instance (a ~ (GDSkeletalSprite.GDSkeletalSprite)) => JavaFieldOf.JFieldOf "skeleton" GDGameLayer a where
    jfieldOf object = object.skeleton

instance (a ~ (GDTiledScene.GDTiledScene)) => JavaFieldOf.JFieldOf "tiledScene" GDGameLayer a where
    jfieldOf object = object.tiledScene

instance (a ~ (GDMutableGrid.GDMutableGrid)) => JavaFieldOf.JFieldOf "grid" GDGameLayer a where
    jfieldOf object = object.grid

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pathFrameField" GDGameLayer a where
    jfieldOf object = object.pathFrameField

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "pathOriginX" GDGameLayer a where
    jfieldOf object = object.pathOriginX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "pathOriginY" GDGameLayer a where
    jfieldOf object = object.pathOriginY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hasPathBoxField" GDGameLayer a where
    jfieldOf object = object.hasPathBoxField

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "pathLeft" GDGameLayer a where
    jfieldOf object = object.pathLeft

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "pathTop" GDGameLayer a where
    jfieldOf object = object.pathTop

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "pathRight" GDGameLayer a where
    jfieldOf object = object.pathRight

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "pathBottom" GDGameLayer a where
    jfieldOf object = object.pathBottom

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sliderAngle" GDGameLayer a where
    jfieldOf object = object.sliderAngle

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "viewOriginX" GDGameLayer a where
    jfieldOf object = object.viewOriginX

instance (a ~ (GDRenderView.GDRenderView)) => JavaFieldOf.JFieldOf "renderView" GDGameLayer a where
    jfieldOf object = object.renderView

instance (a ~ (GDLightMap.GDLightMap)) => JavaFieldOf.JFieldOf "lightMap" GDGameLayer a where
    jfieldOf object = object.lightMap

instance (a ~ (GDLevelSelector.GDLevelSelector)) => JavaFieldOf.JFieldOf "selector" GDGameLayer a where
    jfieldOf object = object.selector

instance (a ~ (GDMinimap.GDMinimap)) => JavaFieldOf.JFieldOf "minimap" GDGameLayer a where
    jfieldOf object = object.minimap

instance (a ~ (GDChatBubble.GDChatBubble)) => JavaFieldOf.JFieldOf "chatBubble" GDGameLayer a where
    jfieldOf object = object.chatBubble

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "viewOriginY" GDGameLayer a where
    jfieldOf object = object.viewOriginY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "viewZoom" GDGameLayer a where
    jfieldOf object = object.viewZoom

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "spriteRasterWidth" GDGameLayer a where
    jfieldOf object = object.spriteRasterWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "spriteRasterHeight" GDGameLayer a where
    jfieldOf object = object.spriteRasterHeight

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "projectWidth" GDGameLayer a where
    jfieldOf object = object.projectWidth

instance (a ~ (GDTitleMenu.GDTitleMenu)) => JavaFieldOf.JFieldOf "titleMenu" GDGameLayer a where
    jfieldOf object = object.titleMenu

instance (a ~ (GDUpgradePicker.GDUpgradePicker)) => JavaFieldOf.JFieldOf "upgradePicker" GDGameLayer a where
    jfieldOf object = object.upgradePicker

instance (a ~ (JavaArray (GDGamepadTester.GDGamepadTester))) => JavaFieldOf.JFieldOf "gamepadTester" GDGameLayer a where
    jfieldOf object = object.gamepadTester

instance (a ~ (GDWeaponHud.GDWeaponHud)) => JavaFieldOf.JFieldOf "weaponHud" GDGameLayer a where
    jfieldOf object = object.weaponHud

instance (a ~ (GDCharacterSelector.GDCharacterSelector)) => JavaFieldOf.JFieldOf "characterSelector" GDGameLayer a where
    jfieldOf object = object.characterSelector

instance (a ~ (Panel.Panel)) => JavaFieldOf.JFieldOf "questPanel" GDGameLayer a where
    jfieldOf object = object.questPanel

instance (a ~ (GDGameOverDialog.GDGameOverDialog)) => JavaFieldOf.JFieldOf "gameOverDialog" GDGameLayer a where
    jfieldOf object = object.gameOverDialog

instance (a ~ (GDDialogueBox.GDDialogueBox)) => JavaFieldOf.JFieldOf "dialogueBox" GDGameLayer a where
    jfieldOf object = object.dialogueBox

instance (a ~ (JavaArray (GDFlashTransition.GDFlashTransition))) => JavaFieldOf.JFieldOf "transition" GDGameLayer a where
    jfieldOf object = object.transition

instance (a ~ (GDSettingsDialog.GDSettingsDialog)) => JavaFieldOf.JFieldOf "dialog" GDGameLayer a where
    jfieldOf object = object.dialog

instance (a ~ (GDShopDialog.GDShopDialog)) => JavaFieldOf.JFieldOf "shop" GDGameLayer a where
    jfieldOf object = object.shop

instance (a ~ (String)) => JavaFieldOf.JFieldOf "floatingLabel" GDGameLayer a where
    jfieldOf object = object.floatingLabel

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "sceneLayerVisible" GDGameLayer a where
    jfieldOf object = object.sceneLayerVisible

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

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "centeredTextBox" GDGameLayer a where
    jfieldOf object = object.centeredTextBox

instance (a ~ (TextChangeListener.TextChangeListener)) => JavaFieldOf.JFieldOf "textChangeListener" GDGameLayer a where
    jfieldOf object = object.textChangeListener

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "placementX" GDGameLayer a where
    jfieldOf object = object.placementX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "placementY" GDGameLayer a where
    jfieldOf object = object.placementY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hasPlacement" GDGameLayer a where
    jfieldOf object = object.hasPlacement

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "timedAnimation" GDGameLayer a where
    jfieldOf object = object.timedAnimation

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "animationPaused" GDGameLayer a where
    jfieldOf object = object.animationPaused

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pausedFrame" GDGameLayer a where
    jfieldOf object = object.pausedFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "singleFrameElapsed" GDGameLayer a where
    jfieldOf object = object.singleFrameElapsed

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "singleFrameDuration" GDGameLayer a where
    jfieldOf object = object.singleFrameDuration

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "textEntryActive" GDGameLayer a where
    jfieldOf object = object.textEntryActive

instance (a ~ (String)) => JavaFieldOf.JFieldOf "textEntryValue" GDGameLayer a where
    jfieldOf object = object.textEntryValue

hACK_ANIMATION_NAME :: String
hACK_ANIMATION_NAME = "ttack"

nO_TILE_SURFACES :: JavaArray (Int)
nO_TILE_SURFACES = (jnewArray (0) 0 :: JavaArray (Int))

nO_WORLD_IMAGE :: JavaArray (GDWorldImage.GDWorldImage)
nO_WORLD_IMAGE = (jnewArray (0) javaNull)

sHARED_FRAME_FACTORY :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)
sHARED_FRAME_FACTORY = (jarrayFromList [(javaCast (jio (NullRotationAnimationFactory.getFactoryInstance)) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)])

nO_EMITTERS :: JavaArray (GDParticleEmitter.GDParticleEmitter)
nO_EMITTERS = (jnewArray (0) javaNull)

mAX_ANDROID_SPRITE_EDGE :: Int
mAX_ANDROID_SPRITE_EDGE = 2048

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
    tileSurfaces <- newIORef javaNull
    spriteMask <- newIORef javaNull
    maskSource <- newIORef False
    assignment <- newIORef 0
    maskAssignment <- newIORef 0
    bitmapText <- newIORef javaNull
    rectanglePath <- newIORef javaNull
    strokeSurface <- newIORef javaNull
    abilities <- newIORef javaNull
    scoreField <- newIORef 0.0
    viewControl <- newIORef javaNull
    field <- newIORef javaNull
    fieldMask <- newIORef javaNull
    barMaximum <- newIORef 0
    barValueField <- newIORef 0.0
    scrollView <- newIORef javaNull
    buttonEffect <- newIORef javaNull
    styledText <- newIORef javaNull
    pathOverlay <- newIORef javaNull
    emitters <- newIORef javaNull
    tiledImage <- newIORef False
    mirrored <- newIORef False
    unitWidth <- newIORef 0
    fullWidth <- newIORef 0
    panelMargins <- newIORef javaNull
    panelTiled <- newIORef False
    textureOffsetX <- newIORef 0.0
    textureOffsetY <- newIORef 0.0
    worldImage <- newIORef javaNull
    recolorizer <- newIORef javaNull
    skeleton <- newIORef javaNull
    tiledScene <- newIORef javaNull
    grid <- newIORef javaNull
    pathFrameField <- newIORef False
    pathOriginX <- newIORef 0.0
    pathOriginY <- newIORef 0.0
    hasPathBoxField <- newIORef False
    pathLeft <- newIORef 0.0
    pathTop <- newIORef 0.0
    pathRight <- newIORef 0.0
    pathBottom <- newIORef 0.0
    sliderAngle <- newIORef 0
    viewOriginX <- newIORef 0
    renderView <- newIORef javaNull
    lightMap <- newIORef javaNull
    selector <- newIORef javaNull
    minimap <- newIORef javaNull
    chatBubble <- newIORef javaNull
    viewOriginY <- newIORef 0
    viewZoom <- newIORef 0.0
    spriteRasterWidth <- newIORef 0
    spriteRasterHeight <- newIORef 0
    projectWidth <- newIORef False
    titleMenu <- newIORef javaNull
    upgradePicker <- newIORef javaNull
    gamepadTester <- newIORef javaNull
    weaponHud <- newIORef javaNull
    characterSelector <- newIORef javaNull
    questPanel <- newIORef javaNull
    gameOverDialog <- newIORef javaNull
    dialogueBox <- newIORef javaNull
    transition <- newIORef javaNull
    dialog <- newIORef javaNull
    shop <- newIORef javaNull
    floatingLabel <- newIORef ""
    sceneLayerVisible <- newIORef False
    gdObject <- newIORef javaNull
    primitiveDrawing <- newIORef javaNull
    scalableProcessor <- newIORef javaNull
    moveProcessor <- newIORef javaNull
    processor <- newIORef javaNull
    velocityBehavior <- newIORef javaNull
    centeredTextBox <- newIORef False
    textChangeListener <- newIORef javaNull
    placementX <- newIORef 0
    placementY <- newIORef 0
    hasPlacement <- newIORef False
    timedAnimation <- newIORef 0
    animationPaused <- newIORef False
    pausedFrame <- newIORef 0
    singleFrameElapsed <- newIORef 0
    singleFrameDuration <- newIORef 0
    textEntryActive <- newIORef False
    textEntryValue <- newIORef ""
    let this = GDGameLayer header_ base stringUtil frameUtil scaleFactorFactory sCALE_FACTOR sCALE_FACTOR2 quarterWidth quarterHeight combatBaseBehaviorP initIndexedAnimationInterfaceArrayP indexedAnimationInterfaceArrayP resetAnimationBehavior velocityInterface realX realY dimensionalBehavior gameLayerList gameLayerDestroyedList behaviorList rectangleArrayOfArrays linkedGDGameLayerList tileSurfaces spriteMask maskSource assignment maskAssignment bitmapText rectanglePath strokeSurface abilities scoreField viewControl field fieldMask barMaximum barValueField scrollView buttonEffect styledText pathOverlay emitters tiledImage mirrored unitWidth fullWidth panelMargins panelTiled textureOffsetX textureOffsetY worldImage recolorizer skeleton tiledScene grid pathFrameField pathOriginX pathOriginY hasPathBoxField pathLeft pathTop pathRight pathBottom sliderAngle viewOriginX renderView lightMap selector minimap chatBubble viewOriginY viewZoom spriteRasterWidth spriteRasterHeight projectWidth titleMenu upgradePicker gamepadTester weaponHud characterSelector questPanel gameOverDialog dialogueBox transition dialog shop floatingLabel sceneLayerVisible gdObject primitiveDrawing scalableProcessor moveProcessor processor velocityBehavior centeredTextBox textChangeListener placementX placementY hasPlacement timedAnimation animationPaused pausedFrame singleFrameElapsed singleFrameDuration textEntryActive textEntryValue
    jregisterLevel header_ this
    jregisterMethod header_ "clipToSprite" (\() -> clipToSprite_impl this)
    jregisterMethod header_ "initPathDrawing" (\() -> initPathDrawing_j4_impl this)
    jregisterMethod header_ "initPathDrawing_5" (\() -> initPathDrawing_j5_impl this)
    jregisterMethod header_ "initRectanglePath" (\() -> initRectanglePath_impl this)
    jregisterMethod header_ "initAbilityBar" (\() -> initAbilityBar_impl this)
    jregisterMethod header_ "control" (\() -> control_impl this)
    jregisterMethod header_ "initField" (\() -> initField_impl this)
    jregisterMethod header_ "initResourceBar" (\() -> initResourceBar_impl this)
    jregisterMethod header_ "barValue" (\() -> barValue_impl this)
    jregisterMethod header_ "setBarValue" (\() -> setBarValue_impl this)
    jregisterMethod header_ "score" (\() -> score_impl this)
    jregisterMethod header_ "setScore" (\() -> setScore_impl this)
    jregisterMethod header_ "initScore" (\() -> initScore_impl this)
    jregisterMethod header_ "initScrollView" (\() -> initScrollView_impl this)
    jregisterMethod header_ "textStyle" (\() -> textStyle_impl this)
    jregisterMethod header_ "setTextGeometry" (\() -> setTextGeometry_impl this)
    jregisterMethod header_ "initBitmapText" (\() -> initBitmapText_impl this)
    jregisterMethod header_ "reflect" (\() -> reflect_impl this)
    jregisterMethod header_ "configureUnits" (\() -> configureUnits_impl this)
    jregisterMethod header_ "setUnits" (\() -> setUnits_impl this)
    jregisterMethod header_ "configurePanel" (\() -> configurePanel_impl this)
    jregisterMethod header_ "initGrid" (\() -> initGrid_impl this)
    jregisterMethod header_ "initTiledScene" (\() -> initTiledScene_impl this)
    jregisterMethod header_ "pathBox" (\() -> pathBox_impl this)
    jregisterMethod header_ "hasPathBox" (\() -> hasPathBox_impl this)
    jregisterMethod header_ "pathContact" (\() -> pathContact_impl this)
    jregisterMethod header_ "hasPathOrigin" (\() -> hasPathOrigin_impl this)
    jregisterMethod header_ "spriteOriginX" (\() -> spriteOriginX_impl this)
    jregisterMethod header_ "spriteOriginY" (\() -> spriteOriginY_impl this)
    jregisterMethod header_ "pathContains" (\() -> pathContains_impl this)
    jregisterMethod header_ "pathFrame" (\() -> pathFrame_impl this)
    jregisterMethod header_ "setSliderAngle" (\() -> setSliderAngle_impl this)
    jregisterMethod header_ "sliderCoordinate" (\() -> sliderCoordinate_impl this)
    jregisterMethod header_ "initSelector" (\() -> initSelector_impl this)
    jregisterMethod header_ "beginMap" (\() -> beginMap_impl this)
    jregisterMethod header_ "configureCharacterSelector" (\() -> configureCharacterSelector_impl this)
    jregisterMethod header_ "configureWeaponHud" (\() -> configureWeaponHud_impl this)
    jregisterMethod header_ "configureUpgradePicker" (\() -> configureUpgradePicker_impl this)
    jregisterMethod header_ "configureCenteredText" (\() -> configureCenteredText_impl this)
    jregisterMethod header_ "hitTop" (\() -> hitTop_impl this)
    jregisterMethod header_ "hitBottom" (\() -> hitBottom_impl this)
    jregisterMethod header_ "configureTextBackdrop" (\() -> configureTextBackdrop_impl this)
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
    jregisterMethod header_ "addForceUsingPolarCoordinates_overload1" (\() -> addForceUsingPolarCoordinates_overload1_impl this)
    jregisterMethod header_ "addForceUsingPolarCoordinates_overload2" (\() -> addForceUsingPolarCoordinates_overload2_impl this)
    jregisterMethod header_ "linearVelocityAngle" (\() -> linearVelocityAngle_impl this)
    jregisterMethod header_ "stopForce" (\() -> stopForce_impl this)
    jregisterMethod header_ "addForce_overload1" (\() -> addForce_overload1_impl this)
    jregisterMethod header_ "addForce_overload2" (\() -> addForce_overload2_impl this)
    jregisterMethod header_ "rememberPlacement" (\() -> rememberPlacement_impl this)
    jregisterMethod header_ "restorePlacement" (\() -> restorePlacement_impl this)
    jregisterMethod header_ "updatePosition" (\() -> updatePosition_impl this)
    jregisterMethod header_ "updateSize" (\() -> updateSize_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "updateGDObject" (\() -> updateGDObject_impl this)
    jregisterMethod header_ "hasAnimationEnded" (\() -> hasAnimationEnded_impl this)
    jregisterMethod header_ "resetFrameTime" (\() -> resetFrameTime_impl this)
    jregisterMethod header_ "pauseAnimation" (\() -> pauseAnimation_impl this)
    jregisterMethod header_ "changeFrame" (\() -> changeFrame_impl this)
    jregisterMethod header_ "advanceSingleFrame" (\() -> advanceSingleFrame_impl this)
    jregisterMethod header_ "singleFrameEnded" (\() -> singleFrameEnded_impl this)
    jregisterMethod header_ "resetAnimation" (\() -> resetAnimation_impl this)
    jregisterMethod header_ "animate" (\() -> animate_impl this)
    jregisterMethod header_ "updateRotation" (\() -> updateRotation_impl this)
    jregisterMethod header_ "setScaleWidth" (\() -> setScaleWidth_impl this)
    jregisterMethod header_ "setScalable" (\() -> setScalable_impl this)
    jregisterMethod header_ "isDestination" (\() -> isDestination_impl this)
    jregisterMethod header_ "animationFrameCount" (\() -> animationFrameCount_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    jregisterMethod header_ "paintView" (\() -> paintView_impl this)
    jregisterMethod header_ "paintContents" (\() -> paintContents_impl this)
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
    jset this.sCALE_FACTOR2 ((jint ((jget (this).sCALE_FACTOR) * 2)))
    jset this.quarterWidth ((jint (((jishr (jio (MultiPlayerGameLayer.getHalfWidth this)) 1)) - 1)))
    jset this.quarterHeight ((jint (((jishr (jio (MultiPlayerGameLayer.getHalfHeight this)) 1)) - 1)))
    jset this.indexedAnimationInterfaceArrayP (NullIndexedAnimationFactory.nULL_INDEXED_ANIMATION_ARRAY)
    jset this.linkedGDGameLayerList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.tileSurfaces (GDGameLayer.nO_TILE_SURFACES)
    jset this.spriteMask (this)
    jset this.bitmapText (GDBitmapText.eMPTY)
    jset this.rectanglePath (GDRectanglePath.eMPTY)
    jset this.strokeSurface (GDStrokeSurface.eMPTY)
    jset this.abilities (GDAbilityBar.eMPTY)
    jset this.viewControl (GDViewControl.eMPTY)
    jset this.field (GDMarchingField.eMPTY)
    jset this.fieldMask (GDMarchingField.eMPTY)
    jset this.scrollView (GDScrollView.eMPTY)
    jset this.buttonEffect (GDButtonEffect.eMPTY)
    jset this.styledText (GDRichText.nONE)
    jset this.pathOverlay (GDPathMotion.eMPTY)
    jset this.emitters (GDGameLayer.nO_EMITTERS)
    jset this.panelMargins ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.worldImage (GDGameLayer.nO_WORLD_IMAGE)
    jset this.recolorizer (GDRecolorizer.eMPTY)
    jset this.skeleton (GDSkeletalSprite.eMPTY)
    jset this.tiledScene (GDTiledScene.eMPTY)
    jset this.grid (GDMutableGrid.eMPTY)
    jset this.renderView (GDRenderView.eMPTY)
    jset this.lightMap (GDLightMap.nONE)
    jset this.selector (GDLevelSelector.nONE)
    jset this.minimap (GDMinimap.nONE)
    jset this.chatBubble (GDChatBubble.nONE)
    jset this.viewZoom (1.0)
    jset this.titleMenu (GDTitleMenu.eMPTY)
    jset this.upgradePicker (GDUpgradePicker.eMPTY)
    jset this.gamepadTester (GDGamepadTester.nONE)
    jset this.weaponHud (GDWeaponHud.eMPTY)
    jset this.characterSelector (GDCharacterSelector.eMPTY)
    jset this.questPanel (Panel.eMPTY)
    jset this.gameOverDialog (GDGameOverDialog.eMPTY)
    jset this.dialogueBox (GDDialogueBox.eMPTY)
    jset this.transition (GDFlashTransition.nONE)
    jset this.dialog (GDSettingsDialog.eMPTY)
    jset this.shop (GDShopDialog.eMPTY)
    jset this.floatingLabel ("")
    jset this.sceneLayerVisible (True)
    jset this.scalableProcessor =<< (ScalableBaseProcessor.getInstance)
    jset this.moveProcessor =<< (fmap (\value_ -> javaCast value_ :: Processor.Processor) (MoveProcessor.new_2 this this))
    jset this.processor ((jget (this).moveProcessor))
    jset this.velocityBehavior ((javaCast DragVelocityBehavior.instance_ :: VelocityBehaviorBase.VelocityBehaviorBase))
    jset this.textChangeListener =<< (fmap (\value_ -> javaCast value_ :: TextChangeListener.TextChangeListener) (GDTextChangeListener.new_2 this this))
    jset this.timedAnimation ((Prelude.negate 1))
    jset this.textEntryValue ("")
    pure ()


clipToSprite :: (JavaObjectClass this_) => this_ -> GDGameLayer -> Double -> Double -> IO (())
clipToSprite object_ a1 a2 a3 = jmethod object_ "clipToSprite" (\() -> (clipToSprite_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

clipToSprite_super :: (JavaObjectClass this_) => this_ -> GDGameLayer -> Double -> Double -> IO (())
clipToSprite_super object_ a1 a2 a3 = (clipToSprite_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

clipToSprite_impl :: GDGameLayer -> GDGameLayer -> Double -> Double -> IO (())
clipToSprite_impl this source !anchorX !anchorY = do
    javaCatchReturn $ do
        when (source == this) $ do
            javaReturn (())
        jset (this).spriteMask (source)
        jset (this).maskAssignment ((jget (source).assignment))
        jset (source).maskSource (True)
        jset ((jget (source).gdObject)).maskAnchorX (anchorX)
        jset ((jget (source).gdObject)).maskAnchorY (anchorY)
    pure ()


initPathDrawing_j4 :: (JavaObjectClass this_) => this_ -> Bool -> Int -> Int -> Int -> IO (())
initPathDrawing_j4 object_ a1 a2 a3 a4 = jmethod object_ "initPathDrawing" (\() -> (initPathDrawing_j4_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4

initPathDrawing_j4_super :: (JavaObjectClass this_) => this_ -> Bool -> Int -> Int -> Int -> IO (())
initPathDrawing_j4_super object_ a1 a2 a3 a4 = (initPathDrawing_j4_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4

initPathDrawing_j4_impl :: GDGameLayer -> Bool -> Int -> Int -> Int -> IO (())
initPathDrawing_j4_impl this !absolute !fill !outline !thickness = do
        Control.Monad.void (GDGameLayer.initPathDrawing_j5 this absolute fill outline thickness True)
        pure ()


initPathDrawing_j5 :: (JavaObjectClass this_) => this_ -> Bool -> Int -> Int -> Int -> Bool -> IO (())
initPathDrawing_j5 object_ a1 a2 a3 a4 a5 = jmethod object_ "initPathDrawing_5" (\() -> (initPathDrawing_j5_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5

initPathDrawing_j5_super :: (JavaObjectClass this_) => this_ -> Bool -> Int -> Int -> Int -> Bool -> IO (())
initPathDrawing_j5_super object_ a1 a2 a3 a4 a5 = (initPathDrawing_j5_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5

initPathDrawing_j5_impl :: GDGameLayer -> Bool -> Int -> Int -> Int -> Bool -> IO (())
initPathDrawing_j5_impl this !absolute !fill !outline !thickness !clearBetweenFrames = do
        drawing <- (GDPrimitiveDrawing.new_)
        jset (drawing).clearBetweenFrames (clearBetweenFrames)
        jset (drawing).absolute (absolute)
        Control.Monad.void (GDPrimitiveDrawing.color drawing True fill)
        Control.Monad.void (GDPrimitiveDrawing.color drawing False outline)
        jset (drawing).outlineSize (thickness)
        jset (this).primitiveDrawing ((javaCast drawing :: Animation.Animation))
        pure ()

-- The Java overloads of initPathDrawing by their parameter count
class JArity_GDGameLayer_initPathDrawing f_ where
    initPathDrawing :: f_
instance (JavaObjectClass this_, a1 ~ (Bool), a2 ~ (Int), a3 ~ (Int), a4 ~ (Int), r_ ~ (())) => JArity_GDGameLayer_initPathDrawing (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    initPathDrawing = initPathDrawing_j4
instance (JavaObjectClass this_, a1 ~ (Bool), a2 ~ (Int), a3 ~ (Int), a4 ~ (Int), a5 ~ (Bool), r_ ~ (())) => JArity_GDGameLayer_initPathDrawing (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> IO r_) where
    initPathDrawing = initPathDrawing_j5


initRectanglePath :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Bool -> String -> String -> IO (())
initRectanglePath object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "initRectanglePath" (\() -> (initRectanglePath_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5 a6 a7

initRectanglePath_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Bool -> String -> String -> IO (())
initRectanglePath_super object_ a1 a2 a3 a4 a5 a6 a7 = (initRectanglePath_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5 a6 a7

initRectanglePath_impl :: GDGameLayer -> Double -> Double -> Double -> Double -> Bool -> String -> String -> IO (())
initRectanglePath_impl this !width !height !horizontal !vertical !clockwise !corner !easing = do
        assignedValue <- (GDRectanglePath.new_8 this (width) (height) (horizontal) (vertical) clockwise corner easing)
        jset (this).rectanglePath (assignedValue)
        pure ()


-- throws Exception
rectangleCoordinate :: BasicArrayList.BasicArrayList -> String -> IO (Int)
rectangleCoordinate owners !property = do
    javaCatchReturn $ do
        (BasicArrayList.size owners) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        hoisted_N69784 <- (BasicArrayList.get owners 0)
        owner <- jpure ((javaCast hoisted_N69784 :: GDGameLayer))
        hoisted_N69862 <- (GDRectanglePath.value ((jget (owner).rectanglePath)) property)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral (jroundd (hoisted_N69862))))) :: Int32) :: Int))


-- throws Exception
initAbilityBar :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> Int -> Int -> Int -> Bool -> Bool -> IO (())
initAbilityBar object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = jmethod object_ "initAbilityBar" (\() -> (initAbilityBar_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

initAbilityBar_super :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> Int -> Int -> Int -> Bool -> Bool -> IO (())
initAbilityBar_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = (initAbilityBar_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

initAbilityBar_impl :: GDGameLayer -> String -> String -> Int -> Int -> Int -> Int -> Int -> Int -> Bool -> Bool -> IO (())
initAbilityBar_impl this !atlas !names !width !height !x !y !size !spacing !vertical !keys = do
        assignedValue <- (GDAbilityBar.new_10 atlas names width height x y size spacing vertical keys)
        jset (this).abilities (assignedValue)
        Control.Monad.void (GDObject.updateSize ((jget (this).gdObject)) width height)
        Control.Monad.void (MultiPlayerGameLayer.setWidth this width)
        Control.Monad.void (MultiPlayerGameLayer.setHeight this height)
        pure ()


control :: (JavaObjectClass this_) => this_ -> IO (GDViewControl.GDViewControl)
control object_ = jmethod object_ "control" (\() -> (control_impl (javaCast object_ :: GDGameLayer))) ()

control_super :: (JavaObjectClass this_) => this_ -> IO (GDViewControl.GDViewControl)
control_super object_ = (control_impl (javaCast object_ :: GDGameLayer))

control_impl :: GDGameLayer -> IO (GDViewControl.GDViewControl)
control_impl this = do
        readIORef (this).viewControl >>= \javaGuardValue_ -> when (javaGuardValue_ == GDViewControl.eMPTY) $ do
            assignedValue <- (GDViewControl.new_)
            jset (this).viewControl (assignedValue)
        jpure ((jget (this).viewControl))


initField :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
initField object_ a1 a2 a3 a4 = jmethod object_ "initField" (\() -> (initField_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4

initField_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
initField_super object_ a1 a2 a3 a4 = (initField_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4

initField_impl :: GDGameLayer -> Int -> Int -> Int -> Int -> IO (())
initField_impl this !width !height !cellWidth !cellHeight = do
        assignedValue <- (GDMarchingField.new_4 width height cellWidth cellHeight)
        jset (this).field (assignedValue)
        pure ()


-- throws Exception
initResourceBar :: (JavaObjectClass this_) => this_ -> Int -> Double -> IO (())
initResourceBar object_ a1 a2 = jmethod object_ "initResourceBar" (\() -> (initResourceBar_impl (javaCast object_ :: GDGameLayer))) () a1 a2

initResourceBar_super :: (JavaObjectClass this_) => this_ -> Int -> Double -> IO (())
initResourceBar_super object_ a1 a2 = (initResourceBar_impl (javaCast object_ :: GDGameLayer)) a1 a2

initResourceBar_impl :: GDGameLayer -> Int -> Double -> IO (())
initResourceBar_impl this !maximum !value = do
        jset (this).barMaximum (maximum)
        Control.Monad.void (GDGameLayer.setBarValue this (value))
        pure ()


barValue :: (JavaObjectClass this_) => this_ -> IO (Double)
barValue object_ = jmethod object_ "barValue" (\() -> (barValue_impl (javaCast object_ :: GDGameLayer))) ()

barValue_super :: (JavaObjectClass this_) => this_ -> IO (Double)
barValue_super object_ = (barValue_impl (javaCast object_ :: GDGameLayer))

barValue_impl :: GDGameLayer -> IO (Double)
barValue_impl this = do
        jpure ((jget (this).barValueField))


-- throws Exception
setBarValue :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setBarValue object_ a1 = jmethod object_ "setBarValue" (\() -> (setBarValue_impl (javaCast object_ :: GDGameLayer))) () a1

setBarValue_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setBarValue_super object_ a1 = (setBarValue_impl (javaCast object_ :: GDGameLayer)) a1

setBarValue_impl :: GDGameLayer -> Double -> IO (())
setBarValue_impl this !value = do
        jset (this).barValueField ((jmax (0 :: Double) (jmin (value) (Prelude.fromIntegral (jget (this).barMaximum)))))
        frame <- jpure ((jint (Prelude.fromIntegral (jroundd (jget (this).barValueField)))))
        (GDObject.setAnimationByIndex ((jget (this).gdObject)) frame) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDGameLayer.resetAnimation this)
        pure ()


score :: (JavaObjectClass this_) => this_ -> IO (Double)
score object_ = jmethod object_ "score" (\() -> (score_impl (javaCast object_ :: GDGameLayer))) ()

score_super :: (JavaObjectClass this_) => this_ -> IO (Double)
score_super object_ = (score_impl (javaCast object_ :: GDGameLayer))

score_impl :: GDGameLayer -> IO (Double)
score_impl this = do
        jpure ((jget (this).scoreField))


setScore :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setScore object_ a1 = jmethod object_ "setScore" (\() -> (setScore_impl (javaCast object_ :: GDGameLayer))) () a1

setScore_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setScore_super object_ a1 = (setScore_impl (javaCast object_ :: GDGameLayer)) a1

setScore_impl :: GDGameLayer -> Double -> IO (())
setScore_impl this !value = do
        jset (this).scoreField (value)
        Control.Monad.void (GDBitmapText.setText ((jget (this).bitmapText)) (jconcatStrings [("@"), (((if (value == ((Prelude.fromIntegral (jd2l value)))) then (javaToString (jd2l value)) else (javaToString value))))]))
        pure ()


-- throws Exception
initScore :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> Double -> IO (())
initScore object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "initScore" (\() -> (initScore_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5 a6

initScore_super :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> Double -> IO (())
initScore_super object_ a1 a2 a3 a4 a5 a6 = (initScore_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5 a6

initScore_impl :: GDGameLayer -> String -> String -> Int -> Int -> Int -> Double -> IO (())
initScore_impl this !asset !metrics !width !height !rgb !value = do
        Control.Monad.void (GDGameLayer.initBitmapText this asset metrics (1.0) 0 0xffffff "")
        Control.Monad.void (GDBitmapText.colorGlyphs ((jget (this).bitmapText)) "0123456789-." rgb)
        Control.Monad.void (GDObject.updateSize ((jget (this).gdObject)) width height)
        Control.Monad.void (MultiPlayerGameLayer.setWidth this width)
        Control.Monad.void (MultiPlayerGameLayer.setHeight this height)
        Control.Monad.void (GDGameLayer.setScore this (value))
        pure ()


-- throws Exception
initScrollView :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> Int -> IO (())
initScrollView object_ a1 a2 a3 a4 a5 = jmethod object_ "initScrollView" (\() -> (initScrollView_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5

initScrollView_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> Int -> IO (())
initScrollView_super object_ a1 a2 a3 a4 a5 = (initScrollView_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5

initScrollView_impl :: GDGameLayer -> String -> Int -> Int -> Int -> Int -> IO (())
initScrollView_impl this !asset !width !height !track !thumb = do
        assignedValue <- (GDScrollView.new_5 asset width height track thumb)
        jset (this).scrollView (assignedValue)
        Control.Monad.void (GDObject.updateSize ((jget (this).gdObject)) width height)
        Control.Monad.void (MultiPlayerGameLayer.setWidth this width)
        Control.Monad.void (MultiPlayerGameLayer.setHeight this height)
        pure ()


textStyle :: (JavaObjectClass this_) => this_ -> IO (GDRichText.GDRichText)
textStyle object_ = jmethod object_ "textStyle" (\() -> (textStyle_impl (javaCast object_ :: GDGameLayer))) ()

textStyle_super :: (JavaObjectClass this_) => this_ -> IO (GDRichText.GDRichText)
textStyle_super object_ = (textStyle_impl (javaCast object_ :: GDGameLayer))

textStyle_impl :: GDGameLayer -> IO (GDRichText.GDRichText)
textStyle_impl this = do
        readIORef (this).styledText >>= \javaGuardValue_ -> when (javaGuardValue_ == GDRichText.nONE) $ do
            assignedValue <- (GDRichText.new_)
            jset (this).styledText (assignedValue)
        jpure ((jget (this).styledText))


setTextGeometry :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
setTextGeometry object_ a1 a2 = jmethod object_ "setTextGeometry" (\() -> (setTextGeometry_impl (javaCast object_ :: GDGameLayer))) () a1 a2

setTextGeometry_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
setTextGeometry_super object_ a1 a2 = (setTextGeometry_impl (javaCast object_ :: GDGameLayer)) a1 a2

setTextGeometry_impl :: GDGameLayer -> Int -> Int -> IO (())
setTextGeometry_impl this !width !height = do
        Control.Monad.void (GDObject.updateSize ((jget (this).gdObject)) width height)
        Control.Monad.void (MultiPlayerGameLayer.setWidth this width)
        Control.Monad.void (MultiPlayerGameLayer.setHeight this height)
        pure ()


-- throws Exception
initBitmapText :: (JavaObjectClass this_) => this_ -> String -> String -> Double -> Int -> Int -> String -> IO (())
initBitmapText object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "initBitmapText" (\() -> (initBitmapText_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5 a6

initBitmapText_super :: (JavaObjectClass this_) => this_ -> String -> String -> Double -> Int -> Int -> String -> IO (())
initBitmapText_super object_ a1 a2 a3 a4 a5 a6 = (initBitmapText_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5 a6

initBitmapText_impl :: GDGameLayer -> String -> String -> Double -> Int -> Int -> String -> IO (())
initBitmapText_impl this !image !metrics !scale !wrap !tint !initial = do
        readIORef (this).bitmapText >>= \javaGuardValue_ -> when (javaGuardValue_ == GDBitmapText.eMPTY) $ do
            assignedValue <- (GDBitmapText.new_6 image metrics (scale) wrap tint initial)
            jset (this).bitmapText (assignedValue)
        pure ()


-- throws Exception
reflect :: (JavaObjectClass this_) => this_ -> GDGameLayer -> Int -> Int -> Int -> IO (())
reflect object_ a1 a2 a3 a4 = jmethod object_ "reflect" (\() -> (reflect_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4

reflect_super :: (JavaObjectClass this_) => this_ -> GDGameLayer -> Int -> Int -> Int -> IO (())
reflect_super object_ a1 a2 a3 a4 = (reflect_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4

reflect_impl :: GDGameLayer -> GDGameLayer -> Int -> Int -> Int -> IO (())
reflect_impl this source !x !y !opacity = do
        jset (this).mirrored (True)
        original <- jpure ((jget (source).gdObject))
        jset ((jget (this).gdObject)).zOrder ((jint ((jget (original).zOrder) - 1)))
        Control.Monad.void (GDGameLayer.setPosition this x y (jget ((jget (this).gdObject)).zOrder))
        hoisted_N74041 <- jpure ((jget (this).gdObject))
        jset (hoisted_N74041).opacity ((Prelude.fromIntegral (jmax (0) (jmin (255) (opacity)))))
        jset ((jget (this).gdObject)).scaleX ((jget (original).scaleX))
        readIORef (original).animation >>= \javaGuardValue_ -> when (javaGuardValue_ < (jlength (jget (this).initIndexedAnimationInterfaceArrayP))) $ do
            jset ((jget (this).gdObject)).animation ((jget (original).animation))
            hoisted_N74330 <- jpure ((jget (this).initIndexedAnimationInterfaceArrayP))
            hoisted_N74310 <- jpure ((jget (original).animation))
            hoisted_N74349 <- (IndexedAnimation.getFrame ((jindex ((jget (source).initIndexedAnimationInterfaceArrayP)) ((jget (original).animation)))))
            Control.Monad.void (IndexedAnimation.setFrame ((jindex hoisted_N74330 (hoisted_N74310))) (hoisted_N74349))
        hoisted_N74448 <- (GDObject.angle_j0 original)
        Control.Monad.void (GDObject.setAngle_j2 ((jget (this).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral (Prelude.negate (Prelude.fromIntegral hoisted_N74448 :: Int)) :: Int16)) this)
        Control.Monad.void (GDGameLayer.updateGDObject this (0 :: Int64))
        pure ()


configureUnits :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
configureUnits object_ a1 a2 a3 = jmethod object_ "configureUnits" (\() -> (configureUnits_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

configureUnits_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
configureUnits_super object_ a1 a2 a3 = (configureUnits_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

configureUnits_impl :: GDGameLayer -> Int -> Int -> Int -> IO (())
configureUnits_impl this !unitWidth !width !height = do
        readIORef (this).unitWidth >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            jset (this).unitWidth (unitWidth)
            jset (this).fullWidth (width)
            Control.Monad.void (GDObject.updateSize ((jget (this).gdObject)) width height)
        pure ()


setUnits :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setUnits object_ a1 = jmethod object_ "setUnits" (\() -> (setUnits_impl (javaCast object_ :: GDGameLayer))) () a1

setUnits_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setUnits_super object_ a1 = (setUnits_impl (javaCast object_ :: GDGameLayer)) a1

setUnits_impl :: GDGameLayer -> Double -> IO (())
setUnits_impl this !value = do
        readIORef (this).unitWidth >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            Control.Monad.void (GDObject.updateSize ((jget (this).gdObject)) (jd2i (jmax (0 :: Double) (jmin (Prelude.fromIntegral (jget (this).fullWidth)) (value * ((Prelude.fromIntegral (jget (this).unitWidth))))))) (jget ((jget (this).gdObject)).height))
        pure ()


configurePanel :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Bool -> IO (())
configurePanel object_ a1 a2 a3 a4 a5 = jmethod object_ "configurePanel" (\() -> (configurePanel_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5

configurePanel_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Bool -> IO (())
configurePanel_super object_ a1 a2 a3 a4 a5 = (configurePanel_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5

configurePanel_impl :: GDGameLayer -> Int -> Int -> Int -> Int -> Bool -> IO (())
configurePanel_impl this !left !top !right !bottom !tiled = do
        when ((jlength (jget (this).panelMargins)) == 0) $ do
            jset (this).panelMargins ((jarrayFromList [left, top, right, bottom] :: JavaArray Int))
            jset (this).panelTiled (tiled)
        pure ()


-- throws Exception
initGrid :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> String -> String -> IO (())
initGrid object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "initGrid" (\() -> (initGrid_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5 a6 a7

initGrid_super :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> String -> String -> IO (())
initGrid_super object_ a1 a2 a3 a4 a5 a6 a7 = (initGrid_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5 a6 a7

initGrid_impl :: GDGameLayer -> String -> String -> Int -> Int -> Int -> String -> String -> IO (())
initGrid_impl this !image !atlas !columns !rows !size !cells !solid = do
        hoisted_N75919 <- (GDWorldImage.new_1 image)
        jset (this).worldImage ((jarrayFromList [hoisted_N75919]))
        assignedValue <- (GDMutableGrid.new_7 this atlas columns rows size cells solid)
        jset (this).grid (assignedValue)
        pure ()


-- throws Exception
initTiledScene :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Int -> Double -> Double -> IO (())
initTiledScene object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "initTiledScene" (\() -> (initTiledScene_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5 a6

initTiledScene_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Int -> Double -> Double -> IO (())
initTiledScene_super object_ a1 a2 a3 a4 a5 a6 = (initTiledScene_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5 a6

initTiledScene_impl :: GDGameLayer -> String -> String -> String -> Int -> Double -> Double -> IO (())
initTiledScene_impl this !image !map !mode !index !fps !speed = do
        hoisted_N76303 <- (GDWorldImage.new_1 image)
        jset (this).worldImage ((jarrayFromList [hoisted_N76303]))
        assignedValue <- (GDTiledScene.new_5 map mode index (fps) (speed))
        jset (this).tiledScene (assignedValue)
        pure ()


pathBox :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
pathBox object_ a1 a2 a3 a4 = jmethod object_ "pathBox" (\() -> (pathBox_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4

pathBox_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
pathBox_super object_ a1 a2 a3 a4 = (pathBox_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4

pathBox_impl :: GDGameLayer -> Int -> Int -> Int -> Int -> IO (())
pathBox_impl this !x1 !y1 !x2 !y2 = do
        sx <- jpure ((jf2d (Prelude.abs (jget ((jget (this).gdObject)).scaleX))))
        sy <- jpure ((jf2d (Prelude.abs (jget ((jget (this).gdObject)).scaleY))))
        jset (this).pathLeft ((((((Prelude.fromIntegral (jmin (x1) (x2)))) - (jget (this).pathOriginX))) * sx))
        jset (this).pathTop ((((((Prelude.fromIntegral (jmin (y1) (y2)))) - (jget (this).pathOriginY))) * sy))
        jset (this).pathRight ((((((Prelude.fromIntegral (jmax (x1) (x2)))) - (jget (this).pathOriginX))) * sx))
        jset (this).pathBottom ((((((Prelude.fromIntegral (jmax (y1) (y2)))) - (jget (this).pathOriginY))) * sy))
        jset (this).hasPathBoxField (True)
        pure ()


hasPathBox :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasPathBox object_ = jmethod object_ "hasPathBox" (\() -> (hasPathBox_impl (javaCast object_ :: GDGameLayer))) ()

hasPathBox_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasPathBox_super object_ = (hasPathBox_impl (javaCast object_ :: GDGameLayer))

hasPathBox_impl :: GDGameLayer -> IO (Bool)
hasPathBox_impl this = do
        hoisted_N77581 <- jpure ((jget (this).hasPathBoxField))
        jpure ((hoisted_N77581 && (((Prelude.fromIntegral (Prelude.fromIntegral (jio (GDObject.angle_j0 ((jget (this).gdObject)))) :: Int))) == 0)))


pathContact :: (JavaObjectClass this_) => this_ -> GDGameLayer -> IO (Bool)
pathContact object_ a1 = jmethod object_ "pathContact" (\() -> (pathContact_impl (javaCast object_ :: GDGameLayer))) () a1

pathContact_super :: (JavaObjectClass this_) => this_ -> GDGameLayer -> IO (Bool)
pathContact_super object_ a1 = (pathContact_impl (javaCast object_ :: GDGameLayer)) a1

pathContact_impl :: GDGameLayer -> GDGameLayer -> IO (Bool)
pathContact_impl this other = do
        hoisted_N77699 <- (MultiPlayerGameLayer.getXP this)
        hoisted_N77716 <- jpure ((jget (this).pathRight))
        hoisted_N77741 <- (MultiPlayerGameLayer.getXP other)
        hoisted_N77763 <- jpure ((jget (other).pathLeft))
        jpure ((((((((Prelude.fromIntegral hoisted_N77699)) + hoisted_N77716) >= (((Prelude.fromIntegral hoisted_N77741)) + hoisted_N77763)) && ((((Prelude.fromIntegral (jio (MultiPlayerGameLayer.getXP other)))) + (jget (other).pathRight)) >= (((Prelude.fromIntegral (jio (MultiPlayerGameLayer.getXP this)))) + (jget (this).pathLeft)))) && ((((Prelude.fromIntegral (jio (MultiPlayerGameLayer.getYP this)))) + (jget (this).pathBottom)) >= (((Prelude.fromIntegral (jio (MultiPlayerGameLayer.getYP other)))) + (jget (other).pathTop)))) && ((((Prelude.fromIntegral (jio (MultiPlayerGameLayer.getYP other)))) + (jget (other).pathBottom)) >= (((Prelude.fromIntegral (jio (MultiPlayerGameLayer.getYP this)))) + (jget (this).pathTop)))))


hasPathOrigin :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasPathOrigin object_ = jmethod object_ "hasPathOrigin" (\() -> (hasPathOrigin_impl (javaCast object_ :: GDGameLayer))) ()

hasPathOrigin_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasPathOrigin_super object_ = (hasPathOrigin_impl (javaCast object_ :: GDGameLayer))

hasPathOrigin_impl :: GDGameLayer -> IO (Bool)
hasPathOrigin_impl this = do
        jpure (((jget (this).pathFrameField) && ((((jget (this).pathOriginX) /= ((0 :: Double))) || ((jget (this).pathOriginY) /= ((0 :: Double)))))))


spriteOriginX :: (JavaObjectClass this_) => this_ -> IO (Int)
spriteOriginX object_ = jmethod object_ "spriteOriginX" (\() -> (spriteOriginX_impl (javaCast object_ :: GDGameLayer))) ()

spriteOriginX_super :: (JavaObjectClass this_) => this_ -> IO (Int)
spriteOriginX_super object_ = (spriteOriginX_impl (javaCast object_ :: GDGameLayer))

spriteOriginX_impl :: GDGameLayer -> IO (Int)
spriteOriginX_impl this = do
        hoisted_N78300 <- jpure ((jget (this).pathOriginX))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral (jroundd (hoisted_N78300 * ((jf2d (Prelude.abs (jget ((jget (this).gdObject)).scaleX))))))))) :: Int32) :: Int))


spriteOriginY :: (JavaObjectClass this_) => this_ -> IO (Int)
spriteOriginY object_ = jmethod object_ "spriteOriginY" (\() -> (spriteOriginY_impl (javaCast object_ :: GDGameLayer))) ()

spriteOriginY_super :: (JavaObjectClass this_) => this_ -> IO (Int)
spriteOriginY_super object_ = (spriteOriginY_impl (javaCast object_ :: GDGameLayer))

spriteOriginY_impl :: GDGameLayer -> IO (Int)
spriteOriginY_impl this = do
        hoisted_N78433 <- jpure ((jget (this).pathOriginY))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral (jroundd (hoisted_N78433 * ((jf2d (Prelude.abs (jget ((jget (this).gdObject)).scaleY))))))))) :: Int32) :: Int))


pathContains :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Bool)
pathContains object_ a1 a2 = jmethod object_ "pathContains" (\() -> (pathContains_impl (javaCast object_ :: GDGameLayer))) () a1 a2

pathContains_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Bool)
pathContains_super object_ a1 a2 = (pathContains_impl (javaCast object_ :: GDGameLayer)) a1 a2

pathContains_impl :: GDGameLayer -> Int -> Int -> IO (Bool)
pathContains_impl this !x !y = do
        sx <- jpure ((jf2d (Prelude.abs (jget ((jget (this).gdObject)).scaleX))))
        sy <- jpure ((jf2d (Prelude.abs (jget ((jget (this).gdObject)).scaleY))))
        hoisted_N78739 <- (MultiPlayerGameLayer.getXP this)
        dx <- jpure ((((Prelude.fromIntegral (jint (x - hoisted_N78739)))) + ((jget (this).pathOriginX) * sx)))
        hoisted_N78841 <- (MultiPlayerGameLayer.getYP this)
        dy <- jpure ((((Prelude.fromIntegral (jint (y - hoisted_N78841)))) + ((jget (this).pathOriginY) * sy)))
        jpure (((((dx >= ((0 :: Double))) && (dx < (((Prelude.fromIntegral (jget ((jget (this).gdObject)).width))) * sx))) && (dy >= ((0 :: Double)))) && (dy < (((Prelude.fromIntegral (jget ((jget (this).gdObject)).height))) * sy))))


pathFrame :: (JavaObjectClass this_) => this_ -> JavaArray (GDWorldImage.GDWorldImage) -> Double -> Double -> IO (())
pathFrame object_ a1 a2 a3 = jmethod object_ "pathFrame" (\() -> (pathFrame_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

pathFrame_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDWorldImage.GDWorldImage) -> Double -> Double -> IO (())
pathFrame_super object_ a1 a2 a3 = (pathFrame_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

pathFrame_impl :: GDGameLayer -> JavaArray (GDWorldImage.GDWorldImage) -> Double -> Double -> IO (())
pathFrame_impl this frame !originX !originY = do
        jset (this).hasPathBoxField (False)
        jset (this).worldImage (frame)
        jset (this).pathFrameField (True)
        jset (this).pathOriginX (originX)
        jset (this).pathOriginY (originY)
        pure ()


setSliderAngle :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setSliderAngle object_ a1 = jmethod object_ "setSliderAngle" (\() -> (setSliderAngle_impl (javaCast object_ :: GDGameLayer))) () a1

setSliderAngle_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setSliderAngle_super object_ a1 = (setSliderAngle_impl (javaCast object_ :: GDGameLayer)) a1

setSliderAngle_impl :: GDGameLayer -> Int -> IO (())
setSliderAngle_impl this !angle = do
        hoisted_N79489 <- (GDCameraProjection.supportsSliderRotation ((jio (GDCameraProjection.getInstance))))
        jset (this).sliderAngle ((if hoisted_N79489 then angle else 0))
        pure ()


sliderCoordinate :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (Int)
sliderCoordinate object_ a1 a2 a3 = jmethod object_ "sliderCoordinate" (\() -> (sliderCoordinate_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

sliderCoordinate_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (Int)
sliderCoordinate_super object_ a1 a2 a3 = (sliderCoordinate_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

sliderCoordinate_impl :: GDGameLayer -> Int -> Int -> Bool -> IO (Int)
sliderCoordinate_impl this !x !y !horizontal = do
    javaCatchReturn $ do
        readIORef (this).sliderAngle >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((if horizontal then x else y)) :: Int32) :: Int) :: Int)
        hoisted_N79690 <- (MultiPlayerGameLayer.getXP this)
        hoisted_N79704 <- (MultiPlayerGameLayer.getX2 this)
        centerX <- jpure ((((Prelude.fromIntegral ((jint (hoisted_N79690 + hoisted_N79704))))) * 0.5))
        hoisted_N79777 <- (MultiPlayerGameLayer.getYP this)
        hoisted_N79791 <- (MultiPlayerGameLayer.getY2 this)
        centerY <- jpure ((((Prelude.fromIntegral ((jint (hoisted_N79777 + hoisted_N79791))))) * 0.5))
        angle <- jpure (((Prelude.fromIntegral (jget (this).sliderAngle)) * pi / 180))
        dx <- jpure ((((Prelude.fromIntegral x)) - centerX))
        dy <- jpure ((((Prelude.fromIntegral y)) - centerY))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral (jroundd (if horizontal then ((centerX + (dx * (Prelude.cos angle))) + (dy * (Prelude.sin angle))) else ((centerY - (dx * (Prelude.sin angle))) + (dy * (Prelude.cos angle)))))))) :: Int32) :: Int))


-- throws Exception
initSelector :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Bool -> JavaArray (Int) -> IO (())
initSelector object_ a1 a2 a3 a4 a5 = jmethod object_ "initSelector" (\() -> (initSelector_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5

initSelector_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Bool -> JavaArray (Int) -> IO (())
initSelector_super object_ a1 a2 a3 a4 a5 = (initSelector_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5

initSelector_impl :: GDGameLayer -> String -> Int -> Int -> Bool -> JavaArray (Int) -> IO (())
initSelector_impl this !resource !total !unlocked !showStars positions = do
        readIORef (this).selector >>= \javaGuardValue_ -> when (javaGuardValue_ == GDLevelSelector.nONE) $ do
            assignedValue <- (GDLevelSelector.new_5 resource total unlocked showStars positions)
            jset (this).selector (assignedValue)
        pure ()


beginMap :: (JavaObjectClass this_) => this_ -> Bool -> Bool -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Int -> Int -> Int64 -> IO (())
beginMap object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 = jmethod object_ "beginMap" (\() -> (beginMap_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13

beginMap_super :: (JavaObjectClass this_) => this_ -> Bool -> Bool -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Int -> Int -> Int64 -> IO (())
beginMap_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 = (beginMap_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13

beginMap_impl :: GDGameLayer -> Bool -> Bool -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Int -> Int -> Int64 -> IO (())
beginMap_impl this !follow !round !rotate !padding !range !speed !left !top !areaWidth !areaHeight !shiftX !shiftY !elapsed = do
        readIORef (this).minimap >>= \javaGuardValue_ -> when (javaGuardValue_ == GDMinimap.nONE) $ do
            assignedValue <- (GDMinimap.new_)
            jset (this).minimap (assignedValue)
        Control.Monad.void (GDMinimap.begin ((jget (this).minimap)) this follow round rotate (padding) (range) (speed) (left) (top) (areaWidth) (areaHeight) shiftX shiftY (elapsed))
        pure ()


configureCharacterSelector :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> JavaArray (Int) -> JavaArray (JavaArray (String)) -> IO (())
configureCharacterSelector object_ a1 a2 a3 = jmethod object_ "configureCharacterSelector" (\() -> (configureCharacterSelector_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

configureCharacterSelector_super :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> JavaArray (Int) -> JavaArray (JavaArray (String)) -> IO (())
configureCharacterSelector_super object_ a1 a2 a3 = (configureCharacterSelector_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

configureCharacterSelector_impl :: GDGameLayer -> JavaArray (String) -> JavaArray (Int) -> JavaArray (JavaArray (String)) -> IO (())
configureCharacterSelector_impl this labels bounds animations = do
        Control.Monad.void (GDObject.updateSize ((jget (this).gdObject)) (jindex bounds (0)) (jindex bounds (1)))
        Control.Monad.void (GDGameLayer.updateSize this)
        assignedValue <- (GDCharacterSelector.new_3 labels bounds animations)
        jset (this).characterSelector (assignedValue)
        pure ()


configureWeaponHud :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (())
configureWeaponHud object_ a1 a2 a3 = jmethod object_ "configureWeaponHud" (\() -> (configureWeaponHud_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

configureWeaponHud_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (())
configureWeaponHud_super object_ a1 a2 a3 = (configureWeaponHud_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

configureWeaponHud_impl :: GDGameLayer -> Int -> Int -> Bool -> IO (())
configureWeaponHud_impl this !width !height !hotkeys = do
        jset ((jget (this).gdObject)).width (width)
        jset ((jget (this).gdObject)).height (height)
        assignedValue <- (GDWeaponHud.new_3 width height hotkeys)
        jset (this).weaponHud (assignedValue)
        pure ()


configureUpgradePicker :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Int -> Int -> Bool -> Bool -> Bool -> IO (())
configureUpgradePicker object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "configureUpgradePicker" (\() -> (configureUpgradePicker_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4 a5 a6 a7 a8

configureUpgradePicker_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Int -> Int -> Bool -> Bool -> Bool -> IO (())
configureUpgradePicker_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (configureUpgradePicker_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4 a5 a6 a7 a8

configureUpgradePicker_impl :: GDGameLayer -> String -> String -> String -> Int -> Int -> Bool -> Bool -> Bool -> IO (())
configureUpgradePicker_impl this !title !subtitle !rerollText !rerolls !spacing !pause !darken !escape = do
        assignedValue <- (GDUpgradePicker.new_8 title subtitle rerollText rerolls spacing pause darken escape)
        jset (this).upgradePicker (assignedValue)
        pure ()


configureCenteredText :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
configureCenteredText object_ a1 a2 = jmethod object_ "configureCenteredText" (\() -> (configureCenteredText_impl (javaCast object_ :: GDGameLayer))) () a1 a2

configureCenteredText_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
configureCenteredText_super object_ a1 a2 = (configureCenteredText_impl (javaCast object_ :: GDGameLayer)) a1 a2

configureCenteredText_impl :: GDGameLayer -> Int -> Int -> IO (())
configureCenteredText_impl this !width !height = do
        jset (this).centeredTextBox (True)
        jset ((jget (this).gdObject)).width (width)
        jset ((jget (this).gdObject)).height (height)
        Control.Monad.void (GDGameLayer.updateSize this)
        pure ()


hitTop :: (JavaObjectClass this_) => this_ -> IO (Int)
hitTop object_ = jmethod object_ "hitTop" (\() -> (hitTop_impl (javaCast object_ :: GDGameLayer))) ()

hitTop_super :: (JavaObjectClass this_) => this_ -> IO (Int)
hitTop_super object_ = (hitTop_impl (javaCast object_ :: GDGameLayer))

hitTop_impl :: GDGameLayer -> IO (Int)
hitTop_impl this = do
        hoisted_N84277 <- (MultiPlayerGameLayer.getYP this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N84277 - ((if (jget (this).centeredTextBox) then (jidiv (jget ((jget (this).gdObject)).height) 2) else 0))))) :: Int32) :: Int))


hitBottom :: (JavaObjectClass this_) => this_ -> IO (Int)
hitBottom object_ = jmethod object_ "hitBottom" (\() -> (hitBottom_impl (javaCast object_ :: GDGameLayer))) ()

hitBottom_super :: (JavaObjectClass this_) => this_ -> IO (Int)
hitBottom_super object_ = (hitBottom_impl (javaCast object_ :: GDGameLayer))

hitBottom_impl :: GDGameLayer -> IO (Int)
hitBottom_impl this = do
        hoisted_N84394 <- (MultiPlayerGameLayer.getY2 this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N84394 - ((if (jget (this).centeredTextBox) then (jidiv (jget ((jget (this).gdObject)).height) 2) else 0))))) :: Int32) :: Int))


-- throws Exception
configureTextBackdrop :: (JavaObjectClass this_) => this_ -> String -> IO (())
configureTextBackdrop object_ a1 = jmethod object_ "configureTextBackdrop" (\() -> (configureTextBackdrop_impl (javaCast object_ :: GDGameLayer))) () a1

configureTextBackdrop_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
configureTextBackdrop_super object_ a1 = (configureTextBackdrop_impl (javaCast object_ :: GDGameLayer)) a1

configureTextBackdrop_impl :: GDGameLayer -> String -> IO (())
configureTextBackdrop_impl this !resource = do
        Control.Monad.void (GDCameraProjection.textBackdrop ((jio (GDCameraProjection.getInstance))) this resource)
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
        jset (this).animationPaused (False)
        jset (this).projectWidth (False)
        jset (this).velocityInterface (velocityInterface)
        Control.Monad.void (MultiPlayerGameLayer.initPositionXYZ this (jget ((jget (this).gdObject)).xP) (jget ((jget (this).gdObject)).yP) (jget ((jget (this).gdObject)).zOrder))
        Control.Monad.void (MultiPlayerGameLayer.initPosition this)
        jset (this).worldImage ((jget (gdObject).sharedFrame))
        factories <- jpure ((if ((jlength (jget (this).worldImage)) == 0) then animationInterfaceFactoryInterfaceArray else GDGameLayer.sHARED_FRAME_FACTORY))
        size <- jpure ((jlength factories))
        spriteProjection <- (GDCameraProjection.getInstance)
        hoisted_N85701 <- (AndroidUtil.isAndroid)
        rasterLimit <- jpure ((if hoisted_N85701 then GDGameLayer.mAX_ANDROID_SPRITE_EDGE else (2147483647 :: Int)))
        targetWidth <- (GDObject.width_Method ((jget (this).gdObject)) (NullGraphics.nULL_GRAPHICS))
        targetHeight <- (GDObject.height_Method ((jget (this).gdObject)) (NullGraphics.nULL_GRAPHICS))
        longestSide <- jpure ((jmax (targetWidth) (targetHeight)))
        if (((longestSide > rasterLimit) && (targetWidth > 0)) && (targetHeight > 0)) then do
            jset (this).spriteRasterWidth ((jmax (1) (jint (Prelude.fromIntegral ((jldiv ((Prelude.fromIntegral targetWidth) * ((Prelude.fromIntegral rasterLimit))) ((Prelude.fromIntegral longestSide))))))))
            jset (this).spriteRasterHeight ((jmax (1) (jint (Prelude.fromIntegral ((jldiv ((Prelude.fromIntegral targetHeight) * ((Prelude.fromIntegral rasterLimit))) ((Prelude.fromIntegral longestSide))))))))
        else do
            jset (this).spriteRasterWidth (0)
            jset (this).spriteRasterHeight (0)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            animationName <- (GDObject.getAnimationFromIndex ((jget (this).gdObject)) index)
            scaleProperties <- (ScaleProperties.new_)
            jset (scaleProperties).scaleX (((jget ((jget (this).gdObject)).initScaleX) * (jget ((jget (this).gdObject)).customScale)))
            jset (scaleProperties).scaleY (((jget ((jget (this).gdObject)).initScaleY) * (jget ((jget (this).gdObject)).customScale)))
            jset (scaleProperties).scaleWidth ((if ((jget (this).spriteRasterWidth) > 0) then (jget (this).spriteRasterWidth) else targetWidth))
            jset (scaleProperties).scaleHeight ((if ((jget (this).spriteRasterHeight) > 0) then (jget (this).spriteRasterHeight) else targetHeight))
            when ((((jget (this).spriteRasterWidth) == 0) && (animationName /= (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))) && ((jstringIndexOf animationName (GDGameLayer.hACK_ANIMATION_NAME) 0) >= 0)) $ do
                jset (scaleProperties).shouldScale (True)
            when (Prelude.not ((javaInstanceOf (jindex factories (index)) "CustomTextBoxIndexedAnimationFactory"))) $ do
                Control.Monad.void (AnimationInterfaceFactoryInterface.setInitialScale ((jindex factories (index))) scaleProperties)
        assignedValue <- (GDAnimationBehaviorBase.init animationBehavior (jget (this).gdObject) factories)
        jset (this).initIndexedAnimationInterfaceArrayP (assignedValue)
        jpure ((jget (this).initIndexedAnimationInterfaceArrayP)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \animation -> javaIteration (pure ()) $ do
            Control.Monad.void (GDCameraProjection.prepareSprite spriteProjection (jget animation))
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
            assignedValue <- (fmap (\value_ -> javaCast value_ :: GDTwodBehavior.GDTwodBehavior) (GDThreedBehavior.new_2 animationBehavior (javaCast (jget (this).initIndexedAnimationInterfaceArrayP) :: JavaArray (RotationAnimation.RotationAnimation))))
            jset dimensionalBehavior (assignedValue)
        else do
            assignedValue <- (GDTwodBehavior.new_1 animationBehavior)
            jset dimensionalBehavior (assignedValue)
        jset (this).dimensionalBehavior ((jget dimensionalBehavior))
        hoisted_N87978 <- (DamageableBaseBehavior.getInstance)
        hoisted_N87996 <- (GDDestroyableSimpleBehavior.new_1 (javaCast this))
        assignedValue <- (CombatBaseBehavior.new_2 (hoisted_N87978) (javaCast hoisted_N87996))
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
        jset (this).assignment (jint ((jget (this).assignment) + 1))
        jset (this).gamepadTester (GDGamepadTester.nONE)
        jset (this).strokeSurface (GDStrokeSurface.eMPTY)
        readIORef (this).skeleton >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDSkeletalSprite.eMPTY) $ do
            jset (this).skeleton (GDSkeletalSprite.eMPTY)
            jset (this).worldImage (GDGameLayer.nO_WORLD_IMAGE)
        jset (this).spriteMask (this)
        jset (this).maskSource (False)
        size <- jpure ((jlength (jget (this).initIndexedAnimationInterfaceArrayP)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (GDGameLayer.resetFrameTime this (jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index)))
            hoisted_N89188 <- jpure ((jget (this).initIndexedAnimationInterfaceArrayP))
            hoisted_N89207 <- (FrameUtil.getFrameForAngle ((jget (this).frameUtil)) (Prelude.fromIntegral (Prelude.fromIntegral (0 :: Int) :: Int16)) 1)
            Control.Monad.void (IndexedAnimation.setFrame ((jindex hoisted_N89188 (index))) (hoisted_N89207))
        jset (gdObject).angleP ((jget ((jget (this).gdObject)).angleP))
        Control.Monad.void (GDAnimationBehaviorBase.setAnimationArray ((jio (GDTwodBehavior.getAnimationBehavior ((jget (this).dimensionalBehavior))))) (jget (this).initIndexedAnimationInterfaceArrayP))
        Control.Monad.void (GDGameLayer.setIndexedAnimationInterfaceArray this (jget (this).initIndexedAnimationInterfaceArrayP))
        Control.Monad.void (GDTwodBehavior.reset ((jget (this).dimensionalBehavior)) this gdObject)
        jset (this).gdObject (gdObject)
        jset (this).animationPaused (False)
        jset (this).projectWidth (False)
        jset (this).recolorizer (GDRecolorizer.eMPTY)
        jset (this).mirrored (False)
        jset (this).emitters (GDGameLayer.nO_EMITTERS)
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
setRotation_impl this !angleAdjustment = do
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
damage_impl this !damage !damageType = do
        Control.Monad.void (DamageableBaseBehavior.damage ((jio (CombatBaseBehavior.getDamageableBaseBehavior ((jget (this).combatBaseBehaviorP))))) damage damageType)
        pure ()


-- throws Exception
getDamage :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getDamage object_ a1 = jmethod object_ "getDamage" (\() -> (getDamage_impl (javaCast object_ :: GDGameLayer))) () a1

getDamage_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getDamage_super object_ a1 = (getDamage_impl (javaCast object_ :: GDGameLayer)) a1

getDamage_impl :: GDGameLayer -> Int -> IO (Int)
getDamage_impl this !damageType = do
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
setDestroyed_impl this !destroyed = do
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
        x <- jpure ((jint (Prelude.fromIntegral ((jldiv (jget (this).realX) ((Prelude.fromIntegral scaleFactorValue)))))))
        y <- jpure ((jint (Prelude.fromIntegral ((jldiv (jget (this).realY) ((Prelude.fromIntegral scaleFactorValue)))))))
        Control.Monad.void (MultiPlayerGameLayer.setPosition_super this.base x y (jget (JavaFieldOf.jfieldOf @"z" (this))))
        pure ()


isMovingX :: (JavaObjectClass this_) => this_ -> IO (Int)
isMovingX object_ = jmethod object_ "isMovingX" (\() -> (isMovingX_impl (javaCast object_ :: GDGameLayer))) ()

isMovingX_super :: (JavaObjectClass this_) => this_ -> IO (Int)
isMovingX_super object_ = (isMovingX_impl (javaCast object_ :: GDGameLayer))

isMovingX_impl :: GDGameLayer -> IO (Int)
isMovingX_impl this = do
        hoisted_N91912 <- (BasicDecimal.getScaled ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jget (this).velocityInterface))))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((jidiv hoisted_N91912 (jget (this).sCALE_FACTOR)))) :: Int32) :: Int))


isMovingY :: (JavaObjectClass this_) => this_ -> IO (Int)
isMovingY object_ = jmethod object_ "isMovingY" (\() -> (isMovingY_impl (javaCast object_ :: GDGameLayer))) ()

isMovingY_super :: (JavaObjectClass this_) => this_ -> IO (Int)
isMovingY_super object_ = (isMovingY_impl (javaCast object_ :: GDGameLayer))

isMovingY_impl :: GDGameLayer -> IO (Int)
isMovingY_impl this = do
        hoisted_N92012 <- (BasicDecimal.getScaled ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jget (this).velocityInterface))))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((jidiv hoisted_N92012 (jget (this).sCALE_FACTOR)))) :: Int32) :: Int))


setPosition :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
setPosition object_ a1 a2 a3 = jmethod object_ "setPosition" (\() -> (setPosition_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

setPosition_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
setPosition_super object_ a1 a2 a3 = (setPosition_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

setPosition_impl :: GDGameLayer -> Int -> Int -> Int -> IO (())
setPosition_impl this !x !y !z = do
        Control.Monad.void (MultiPlayerGameLayer.setPosition_super this.base x y z)
        hoisted_N92170 <- (ScaleFactorFactory.getInstance)
        scaleFactorValue <- jpure ((jget (hoisted_N92170).dEFAULT_SCALE_VALUE))
        jset (this).realX ((Prelude.fromIntegral (jint (x * scaleFactorValue))))
        jset (this).realY ((Prelude.fromIntegral (jint (y * scaleFactorValue))))
        pure ()


-- Java overloads of AddForceUsingPolarCoordinates: calls the overload for the types of the arguments
addForceUsingPolarCoordinates :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2, JavaObjectClass o3) => this_ -> o1 -> o2 -> o3 -> IO (())
addForceUsingPolarCoordinates this a1 a2 a3
    | joverloadMatches a1 (javaNull :: Double) && joverloadMatches a2 (javaNull :: Double) && joverloadMatches a3 (javaNull :: Double) = addForceUsingPolarCoordinates_overload1 this (javaCast a1 :: Double) (javaCast a2 :: Double) (javaCast a3 :: Double)
    | joverloadMatches a1 (javaNull :: Float) && joverloadMatches a2 (javaNull :: Float) && joverloadMatches a3 (javaNull :: Float) = addForceUsingPolarCoordinates_overload2 this (javaCast a1 :: Float) (javaCast a2 :: Float) (javaCast a3 :: Float)
    | jisWidenedArgument a1 (javaNull :: Double) && jisWidenedArgument a2 (javaNull :: Double) && jisWidenedArgument a3 (javaNull :: Double) = addForceUsingPolarCoordinates_overload1 this (jwidenArgument a1 :: Double) (jwidenArgument a2 :: Double) (jwidenArgument a3 :: Double)
    | jisWidenedArgument a1 (javaNull :: Float) && jisWidenedArgument a2 (javaNull :: Float) && jisWidenedArgument a3 (javaNull :: Float) = addForceUsingPolarCoordinates_overload2 this (jwidenArgument a1 :: Float) (jwidenArgument a2 :: Float) (jwidenArgument a3 :: Float)
    | otherwise = addForceUsingPolarCoordinates_overload2 this (javaCast a1 :: Float) (javaCast a2 :: Float) (javaCast a3 :: Float)

addForceUsingPolarCoordinates_overload1 :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
addForceUsingPolarCoordinates_overload1 object_ a1 a2 a3 = jmethod object_ "addForceUsingPolarCoordinates_overload1" (\() -> (addForceUsingPolarCoordinates_overload1_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

addForceUsingPolarCoordinates_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
addForceUsingPolarCoordinates_overload1_super object_ a1 a2 a3 = (addForceUsingPolarCoordinates_overload1_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

addForceUsingPolarCoordinates_overload1_impl :: GDGameLayer -> Double -> Double -> Double -> IO (())
addForceUsingPolarCoordinates_overload1_impl this !angle !length !clearing = do
        Control.Monad.void (GDGameLayer.addForceUsingPolarCoordinates_overload2 this (jd2f angle) (jd2f length) (jd2f clearing))
        pure ()


addForceUsingPolarCoordinates_overload2 :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
addForceUsingPolarCoordinates_overload2 object_ a1 a2 a3 = jmethod object_ "addForceUsingPolarCoordinates_overload2" (\() -> (addForceUsingPolarCoordinates_overload2_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3

addForceUsingPolarCoordinates_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
addForceUsingPolarCoordinates_overload2_super object_ a1 a2 a3 = (addForceUsingPolarCoordinates_overload2_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3

addForceUsingPolarCoordinates_overload2_impl :: GDGameLayer -> Float -> Float -> Float -> IO (())
addForceUsingPolarCoordinates_overload2_impl this !angle !length !clearing = do
        adjustedAngle <- newIORef =<< jpure ((Prelude.fromIntegral (jd2i angle) :: Int16) :: Int16)
        fix $ \loop -> pure () >>= \() -> when (((Prelude.fromIntegral (Prelude.fromIntegral (jget adjustedAngle) :: Int))) > 359) $ javaIteration (loop) $ do
            jset adjustedAngle ((Prelude.fromIntegral (jint ((Prelude.fromIntegral (jget adjustedAngle) :: Int) - 360))))
        fix $ \loop -> pure () >>= \() -> when (((Prelude.fromIntegral (Prelude.fromIntegral (jget adjustedAngle) :: Int))) < 0) $ javaIteration (loop) $ do
            jset adjustedAngle ((Prelude.fromIntegral (jint ((Prelude.fromIntegral (jget adjustedAngle) :: Int) + 360))))
        jset ((jget (this).gdObject)).forceAngle ((Prelude.fromIntegral (Prelude.fromIntegral (jget adjustedAngle) :: Int)))
        Control.Monad.void (VelocityProperties.setVelocityi ((jget (this).velocityInterface)) ((jd2l length) * ((Prelude.fromIntegral (jget (this).sCALE_FACTOR2)))) (Prelude.fromIntegral (Prelude.fromIntegral (jget adjustedAngle) :: Int)) 0)
        when (clearing == ((1 :: Float))) $ do
            readIORef (this).processor >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget (this).moveProcessor)) $ do
                assignedValue <- (fmap (\value_ -> javaCast value_ :: Processor.Processor) (MoveAndUpdateProcessor.new_2 this this))
                jset (this).processor (assignedValue)
        pure ()


linearVelocityAngle :: (JavaObjectClass this_) => this_ -> IO (Int)
linearVelocityAngle object_ = jmethod object_ "linearVelocityAngle" (\() -> (linearVelocityAngle_impl (javaCast object_ :: GDGameLayer))) ()

linearVelocityAngle_super :: (JavaObjectClass this_) => this_ -> IO (Int)
linearVelocityAngle_super object_ = (linearVelocityAngle_impl (javaCast object_ :: GDGameLayer))

linearVelocityAngle_impl :: GDGameLayer -> IO (Int)
linearVelocityAngle_impl this = do
        vx <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jio (GDGameLayer.getVelocityProperties this)))))))
        vy <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jio (GDGameLayer.getVelocityProperties this)))))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral (jroundd ((Prelude.atan2 ((Prelude.fromIntegral vy)) ((Prelude.fromIntegral vx))) * 180 / pi))))) :: Int32) :: Int))


stopForce :: (JavaObjectClass this_) => this_ -> IO (())
stopForce object_ = jmethod object_ "stopForce" (\() -> (stopForce_impl (javaCast object_ :: GDGameLayer))) ()

stopForce_super :: (JavaObjectClass this_) => this_ -> IO (())
stopForce_super object_ = (stopForce_impl (javaCast object_ :: GDGameLayer))

stopForce_impl :: GDGameLayer -> IO (())
stopForce_impl this = do
        Control.Monad.void (VelocityProperties.setVelocityi ((jget (this).velocityInterface)) (0 :: Int64) 0 0)
        pure ()


-- Java overloads of AddForce: calls the overload for the types of the arguments
addForce :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2) => this_ -> o1 -> o2 -> IO (())
addForce this a1 a2
    | joverloadMatches a1 (javaNull :: Double) && joverloadMatches a2 (javaNull :: Double) = addForce_overload1 this (javaCast a1 :: Double) (javaCast a2 :: Double)
    | joverloadMatches a1 (javaNull :: Int) && joverloadMatches a2 (javaNull :: Int) = addForce_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int)
    | jisWidenedArgument a1 (javaNull :: Double) && jisWidenedArgument a2 (javaNull :: Double) = addForce_overload1 this (jwidenArgument a1 :: Double) (jwidenArgument a2 :: Double)
    | otherwise = addForce_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int)

addForce_overload1 :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
addForce_overload1 object_ a1 a2 = jmethod object_ "addForce_overload1" (\() -> (addForce_overload1_impl (javaCast object_ :: GDGameLayer))) () a1 a2

addForce_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
addForce_overload1_super object_ a1 a2 = (addForce_overload1_impl (javaCast object_ :: GDGameLayer)) a1 a2

addForce_overload1_impl :: GDGameLayer -> Double -> Double -> IO (())
addForce_overload1_impl this !x !y = do
        Control.Monad.void (GDGameLayer.addForce_overload2 this (jint (Prelude.fromIntegral (jroundd x))) (jint (Prelude.fromIntegral (jroundd y))))
        pure ()


addForce_overload2 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
addForce_overload2 object_ a1 a2 = jmethod object_ "addForce_overload2" (\() -> (addForce_overload2_impl (javaCast object_ :: GDGameLayer))) () a1 a2

addForce_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
addForce_overload2_super object_ a1 a2 = (addForce_overload2_impl (javaCast object_ :: GDGameLayer)) a1 a2

addForce_overload2_impl :: GDGameLayer -> Int -> Int -> IO (())
addForce_overload2_impl this !x !y = do
        Control.Monad.void (BasicDecimal.setint ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jget (this).velocityInterface))))) (jint (x * (jget (this).sCALE_FACTOR2))))
        Control.Monad.void (BasicDecimal.setint ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jget (this).velocityInterface))))) (jint (y * (jget (this).sCALE_FACTOR2))))
        pure ()


rememberPlacement :: (JavaObjectClass this_) => this_ -> IO (())
rememberPlacement object_ = jmethod object_ "rememberPlacement" (\() -> (rememberPlacement_impl (javaCast object_ :: GDGameLayer))) ()

rememberPlacement_super :: (JavaObjectClass this_) => this_ -> IO (())
rememberPlacement_super object_ = (rememberPlacement_impl (javaCast object_ :: GDGameLayer))

rememberPlacement_impl :: GDGameLayer -> IO (())
rememberPlacement_impl this = do
        jset (this).placementX ((jget ((jget (this).gdObject)).xP))
        jset (this).placementY ((jget ((jget (this).gdObject)).yP))
        jset (this).hasPlacement (True)
        pure ()


restorePlacement :: (JavaObjectClass this_) => this_ -> IO (())
restorePlacement object_ = jmethod object_ "restorePlacement" (\() -> (restorePlacement_impl (javaCast object_ :: GDGameLayer))) ()

restorePlacement_super :: (JavaObjectClass this_) => this_ -> IO (())
restorePlacement_super object_ = (restorePlacement_impl (javaCast object_ :: GDGameLayer))

restorePlacement_impl :: GDGameLayer -> IO (())
restorePlacement_impl this = do
        readIORef (this).titleMenu >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDTitleMenu.eMPTY) $ do
            Control.Monad.void (GDTitleMenu.reset ((jget (this).titleMenu)) this)
        readIORef (this).upgradePicker >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDUpgradePicker.eMPTY) $ do
            Control.Monad.void (GDUpgradePicker.reset ((jget (this).upgradePicker)))
        readIORef (this).characterSelector >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDCharacterSelector.eMPTY) $ do
            Control.Monad.void (GDCharacterSelector.reset ((jget (this).characterSelector)))
        readIORef (this).gameOverDialog >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDGameOverDialog.eMPTY) $ do
            Control.Monad.void (GDGameOverDialog.reset ((jget (this).gameOverDialog)))
        readIORef (this).dialogueBox >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDDialogueBox.eMPTY) $ do
            Control.Monad.void (GDDialogueBox.reset ((jget (this).dialogueBox)))
        jset (this).transition (GDFlashTransition.nONE)
        jset (this).textEntryActive (False)
        jset (this).textEntryValue (jforceString (""))
        readIORef (this).dialog >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDSettingsDialog.eMPTY) $ do
            Control.Monad.void (GDSettingsDialog.reset ((jget (this).dialog)) this)
        readIORef (this).shop >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDShopDialog.eMPTY) $ do
            Control.Monad.void (GDShopDialog.reset ((jget (this).shop)) this)
        jset (this).floatingLabel (jforceString (""))
        readIORef (this).hasPlacement >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDObject.setX ((jget (this).gdObject)) (jget (this).placementX))
            Control.Monad.void (GDObject.setY ((jget (this).gdObject)) (jget (this).placementY))
            Control.Monad.void (GDGameLayer.updatePosition this)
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
process_impl this !timeDelta = do
        Control.Monad.void (Processor.processt ((jget (this).processor)) (timeDelta))
        pure ()


updateGDObject :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
updateGDObject object_ a1 = jmethod object_ "updateGDObject" (\() -> (updateGDObject_impl (javaCast object_ :: GDGameLayer))) () a1

updateGDObject_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
updateGDObject_super object_ a1 = (updateGDObject_impl (javaCast object_ :: GDGameLayer)) a1

updateGDObject_impl :: GDGameLayer -> Int64 -> IO (())
updateGDObject_impl this !timeDelta = do
        Control.Monad.void (GDObject.setX ((jget (this).gdObject)) (jget (JavaFieldOf.jfieldOf @"x" (this))))
        Control.Monad.void (GDObject.setY ((jget (this).gdObject)) (jget (JavaFieldOf.jfieldOf @"y" (this))))
        Control.Monad.void (GDGameLayer.updateRotation this (timeDelta))
        opacity <- newIORef =<< jpure ((jd2i (jget ((jget (this).gdObject)).opacity)) :: Int)
        readIORef opacity >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            jset opacity (0)
        size <- jpure ((jlength (jget (this).initIndexedAnimationInterfaceArrayP)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (IndexedAnimation.setAlpha ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index))) (jget opacity))
            Control.Monad.void (ScalableBaseProcessor.process ((jget (this).scalableProcessor)) this (jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index)))
            readIORef ((jget (this).gdObject)).basicColor >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget ((jio (BasicColorFactory.getInstance))).nULL_COLOR)) $ do
                Control.Monad.void (IndexedAnimation.changeBasicColor ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (index))) (jget ((jget (this).gdObject)).basicColor))
        pure ()


-- throws Exception
hasAnimationEnded :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasAnimationEnded object_ = jmethod object_ "hasAnimationEnded" (\() -> (hasAnimationEnded_impl (javaCast object_ :: GDGameLayer))) ()

hasAnimationEnded_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasAnimationEnded_super object_ = (hasAnimationEnded_impl (javaCast object_ :: GDGameLayer))

hasAnimationEnded_impl :: GDGameLayer -> IO (Bool)
hasAnimationEnded_impl this = do
        current <- jpure ((jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) ((jget ((jget (this).gdObject)).animation))))
        (GDIndividualAnimationBehavior.hasAnimationEnded current)


resetFrameTime :: (JavaObjectClass this_) => this_ -> IndexedAnimation.IndexedAnimation -> IO (())
resetFrameTime object_ a1 = jmethod object_ "resetFrameTime" (\() -> (resetFrameTime_impl (javaCast object_ :: GDGameLayer))) () a1

resetFrameTime_super :: (JavaObjectClass this_) => this_ -> IndexedAnimation.IndexedAnimation -> IO (())
resetFrameTime_super object_ a1 = (resetFrameTime_impl (javaCast object_ :: GDGameLayer)) a1

resetFrameTime_impl :: GDGameLayer -> IndexedAnimation.IndexedAnimation -> IO (())
resetFrameTime_impl this animation = do
        when (javaInstanceOf (jio (IndexedAnimation.getAnimationBehavior animation)) "IndexedAnimationBehavior") $ do
            hoisted_N96223 <- (IndexedAnimation.getAnimationBehavior animation)
            behavior <- jpure ((javaCast hoisted_N96223 :: IndexedAnimationBehavior.IndexedAnimationBehavior))
            jset (behavior).elapsedTime ((0 :: Int64))
        pure ()


pauseAnimation :: (JavaObjectClass this_) => this_ -> IO (())
pauseAnimation object_ = jmethod object_ "pauseAnimation" (\() -> (pauseAnimation_impl (javaCast object_ :: GDGameLayer))) ()

pauseAnimation_super :: (JavaObjectClass this_) => this_ -> IO (())
pauseAnimation_super object_ = (pauseAnimation_impl (javaCast object_ :: GDGameLayer))

pauseAnimation_impl :: GDGameLayer -> IO (())
pauseAnimation_impl this = do
        assignedValue <- (IndexedAnimation.getFrame ((jio (GDGameLayer.getIndexedAnimationInterface this))))
        jset (this).pausedFrame (assignedValue)
        jset (this).animationPaused (True)
        pure ()


changeFrame :: (JavaObjectClass this_) => this_ -> Int -> IO (())
changeFrame object_ a1 = jmethod object_ "changeFrame" (\() -> (changeFrame_impl (javaCast object_ :: GDGameLayer))) () a1

changeFrame_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
changeFrame_super object_ a1 = (changeFrame_impl (javaCast object_ :: GDGameLayer)) a1

changeFrame_impl :: GDGameLayer -> Int -> IO (())
changeFrame_impl this !frame = do
        Control.Monad.void (IndexedAnimation.setFrame ((jio (GDGameLayer.getIndexedAnimationInterface this))) frame)
        jset (this).pausedFrame (frame)
        pure ()


advanceSingleFrame :: (JavaObjectClass this_) => this_ -> Int64 -> Int -> IO (())
advanceSingleFrame object_ a1 a2 = jmethod object_ "advanceSingleFrame" (\() -> (advanceSingleFrame_impl (javaCast object_ :: GDGameLayer))) () a1 a2

advanceSingleFrame_super :: (JavaObjectClass this_) => this_ -> Int64 -> Int -> IO (())
advanceSingleFrame_super object_ a1 a2 = (advanceSingleFrame_impl (javaCast object_ :: GDGameLayer)) a1 a2

advanceSingleFrame_impl :: GDGameLayer -> Int64 -> Int -> IO (())
advanceSingleFrame_impl this !delta !duration = do
        readIORef (this).timedAnimation >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget ((jget (this).gdObject)).animation)) $ do
            jset (this).timedAnimation ((jget ((jget (this).gdObject)).animation))
            jset (this).singleFrameElapsed ((0 :: Int64))
        jset (this).singleFrameDuration (duration)
        when (((Prelude.not (jget (this).animationPaused)) && (duration >= 0)) && ((jget (this).singleFrameElapsed) < ((Prelude.fromIntegral duration)))) $ do
            jset (this).singleFrameElapsed (((jget (this).singleFrameElapsed) + (jroundd (((Prelude.fromIntegral delta)) * (Prelude.abs (jf2d (jget ((jget (this).gdObject)).timeScale)))))))
        pure ()


-- throws Exception
singleFrameEnded :: (JavaObjectClass this_) => this_ -> IO (Bool)
singleFrameEnded object_ = jmethod object_ "singleFrameEnded" (\() -> (singleFrameEnded_impl (javaCast object_ :: GDGameLayer))) ()

singleFrameEnded_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
singleFrameEnded_super object_ = (singleFrameEnded_impl (javaCast object_ :: GDGameLayer))

singleFrameEnded_impl :: GDGameLayer -> IO (Bool)
singleFrameEnded_impl this = do
    javaCatchReturn $ do
        readIORef (this).timedAnimation >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget ((jget (this).gdObject)).animation)) $ do
            javaReturn (False :: Bool)
        jpure ((((jget (this).singleFrameDuration) >= 0) && ((jget (this).singleFrameElapsed) >= ((Prelude.fromIntegral (jget (this).singleFrameDuration))))))


resetAnimation :: (JavaObjectClass this_) => this_ -> IO (())
resetAnimation object_ = jmethod object_ "resetAnimation" (\() -> (resetAnimation_impl (javaCast object_ :: GDGameLayer))) ()

resetAnimation_super :: (JavaObjectClass this_) => this_ -> IO (())
resetAnimation_super object_ = (resetAnimation_impl (javaCast object_ :: GDGameLayer))

resetAnimation_impl :: GDGameLayer -> IO (())
resetAnimation_impl this = do
        jset (this).pausedFrame (0)
        jset (this).timedAnimation ((Prelude.negate 1))
        Control.Monad.void (GDGameLayer.resetFrameTime this (jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) ((jget ((jget (this).gdObject)).animation))))
        Control.Monad.void (ResetAnimationBehavior.resetAnimation ((jget (this).resetAnimationBehavior)) (jget (this).indexedAnimationInterfaceArrayP) (jget ((jget (this).gdObject)).animation))
        pure ()


-- throws Exception
animate :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
animate object_ a1 = jmethod object_ "animate" (\() -> (animate_impl (javaCast object_ :: GDGameLayer))) () a1

animate_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
animate_super object_ a1 = (animate_impl (javaCast object_ :: GDGameLayer)) a1

animate_impl :: GDGameLayer -> Int64 -> IO (())
animate_impl this !timeDelta = do
        Control.Monad.void (VelocityBehaviorBase.reduce ((jget (this).velocityBehavior)) (javaCast (jget (this).velocityInterface)) 30 100)
        readIORef ((jget (this).gdObject)).video >>= \javaGuardValue_ -> if (javaGuardValue_ /= GDVideoTimeline.eMPTY) then do
            clip <- jpure ((jget ((jget (this).gdObject)).video))
            Control.Monad.void (GDVideoTimeline.advance clip (timeDelta))
            hoisted_N98188 <- jpure ((jget (this).gdObject))
            assignedValue <- (GDVideoTimeline.strip clip)
            jset (hoisted_N98188).animation (assignedValue)
            hoisted_N98243 <- (GDVideoTimeline.offset clip)
            Control.Monad.void (GDGameLayer.changeFrame this (hoisted_N98243))
        else readIORef (this).animationPaused >>= \javaGuardValue_ -> if javaGuardValue_ then do
            current <- (GDGameLayer.getIndexedAnimationInterface this)
            when ((((jio (IndexedAnimation.getFrame current)) /= (jget (this).pausedFrame)) && ((jget (this).pausedFrame) >= 0)) && ((jget (this).pausedFrame) < (jio (IndexedAnimation.getSize current)))) $ do
                Control.Monad.void (IndexedAnimation.setFrame current (jget (this).pausedFrame))
        else do
            Control.Monad.void (GDAnimationBehaviorBase.animate ((jio (GDTwodBehavior.getAnimationBehavior ((jget (this).dimensionalBehavior))))) (jget (this).gdObject) (jget (this).initIndexedAnimationInterfaceArrayP) timeDelta)
        Control.Monad.void (Animation.nextFrame ((jget (this).primitiveDrawing)))
        pure ()


updateRotation :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
updateRotation object_ a1 = jmethod object_ "updateRotation" (\() -> (updateRotation_impl (javaCast object_ :: GDGameLayer))) () a1

updateRotation_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
updateRotation_super object_ a1 = (updateRotation_impl (javaCast object_ :: GDGameLayer)) a1

updateRotation_impl :: GDGameLayer -> Int64 -> IO (())
updateRotation_impl this !timeDelta = do
        Control.Monad.void (GDTwodBehavior.updateRotation ((jget (this).dimensionalBehavior)) this (timeDelta))
        pure ()


setScaleWidth :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setScaleWidth object_ a1 = jmethod object_ "setScaleWidth" (\() -> (setScaleWidth_impl (javaCast object_ :: GDGameLayer))) () a1

setScaleWidth_super :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setScaleWidth_super object_ a1 = (setScaleWidth_impl (javaCast object_ :: GDGameLayer)) a1

setScaleWidth_impl :: GDGameLayer -> Float -> IO (())
setScaleWidth_impl this !value = do
        jset ((jget (this).gdObject)).scaleX (value)
        hoisted_N98526 <- (GDCameraProjection.supportsWidthScale ((jio (GDCameraProjection.getInstance))))
        jset (this).projectWidth ((hoisted_N98526 && ((jget (this).scalableProcessor) == (jio (ScalableBaseProcessor.getInstance)))))
        readIORef (this).projectWidth >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (GDGameLayer.setScalable this)
            Control.Monad.void (GDGameLayer.updateGDObject this (0 :: Int64))
        Control.Monad.void (GDGameLayer.updateSize this)
        pure ()


setScalable :: (JavaObjectClass this_) => this_ -> IO (())
setScalable object_ = jmethod object_ "setScalable" (\() -> (setScalable_impl (javaCast object_ :: GDGameLayer))) ()

setScalable_super :: (JavaObjectClass this_) => this_ -> IO (())
setScalable_super object_ = (setScalable_impl (javaCast object_ :: GDGameLayer))

setScalable_impl :: GDGameLayer -> IO (())
setScalable_impl this = do
        jset (this).projectWidth (False)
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
        Control.Monad.void (GDGameLayer.paintView this graphics (jget (this).viewOriginX) (jget (this).viewOriginY) False)
        pure ()


paintView :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Bool -> IO (())
paintView object_ a1 a2 a3 a4 = jmethod object_ "paintView" (\() -> (paintView_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4

paintView_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Bool -> IO (())
paintView_super object_ a1 a2 a3 a4 = (paintView_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4

paintView_impl :: GDGameLayer -> Graphics.Graphics -> Int -> Int -> Bool -> IO (())
paintView_impl this graphics !originX !originY !captured = do
    javaCatchReturn $ do
        readIORef (this).maskSource >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        source <- jpure ((jget (this).spriteMask))
        when (((source == this) || (Prelude.not (jget (source).maskSource))) || ((jget (source).assignment) /= (jget (this).maskAssignment))) $ do
            Control.Monad.void (GDGameLayer.paintContents this graphics originX originY captured)
            javaReturn (())
        mask <- jpure ((jget (source).gdObject))
        hoisted_N99723 <- jpure ((jget (mask).width))
        width <- jpure ((jroundf (((Prelude.fromIntegral hoisted_N99723)) * (Prelude.abs (jget (mask).scaleX)))))
        hoisted_N99846 <- jpure ((jget (mask).height))
        height <- jpure ((jroundf (((Prelude.fromIntegral hoisted_N99846)) * (Prelude.abs (jget (mask).scaleY)))))
        when ((width <= 0) || (height <= 0)) $ do
            javaReturn (())
        hoisted_N100012 <- (MultiPlayerGameLayer.getXP source)
        x <- jpure ((jint ((jint (hoisted_N100012 - ((if captured then originX else (jget (source).viewOriginX))))) - (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral width)) * (jget (mask).maskAnchorX))))))))
        hoisted_N100192 <- (MultiPlayerGameLayer.getYP source)
        y <- jpure ((jint ((jint (hoisted_N100192 - ((if captured then originY else (jget (source).viewOriginY))))) - (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral height)) * (jget (mask).maskAnchorY))))))))
        clipX <- (Graphics.getClipX graphics)
        clipY <- (Graphics.getClipY graphics)
        clipWidth <- (Graphics.getClipWidth graphics)
        clipHeight <- (Graphics.getClipHeight graphics)
        projection <- (GDCameraProjection.getInstance)
        saved <- (GDCameraProjection.clipViewport projection graphics x y width height)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (GDCameraProjection.restoreViewport projection graphics saved clipX clipY clipWidth clipHeight)
            ) $ do
            Control.Monad.void (GDGameLayer.paintContents this graphics originX originY captured)
    pure ()


paintContents :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Bool -> IO (())
paintContents object_ a1 a2 a3 a4 = jmethod object_ "paintContents" (\() -> (paintContents_impl (javaCast object_ :: GDGameLayer))) () a1 a2 a3 a4

paintContents_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Bool -> IO (())
paintContents_super object_ a1 a2 a3 a4 = (paintContents_impl (javaCast object_ :: GDGameLayer)) a1 a2 a3 a4

paintContents_impl :: GDGameLayer -> Graphics.Graphics -> Int -> Int -> Bool -> IO (())
paintContents_impl this graphics !originX !originY !captured = do
    javaCatchReturn $ do
        readIORef (this).sceneLayerVisible >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        when ((jlength (jget (this).transition)) /= 0) $ do
            Control.Monad.void (GDFlashTransition.paint ((jindex ((jget (this).transition)) (0))) graphics)
            javaReturn (())
        readIORef (this).lightMap >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDLightMap.nONE) $ do
            Control.Monad.void (GDLightMap.paint ((jget (this).lightMap)) graphics)
            javaReturn (())
        readIORef (this).chatBubble >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDChatBubble.nONE) $ do
            Control.Monad.void (GDChatBubble.paint ((jget (this).chatBubble)) graphics this)
            javaReturn (())
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "paint" e)
            ) $ do
            Control.Monad.void (MultiPlayerGameLayer.paintFirst_super this.base graphics)
            viewPosition <- (MultiPlayerGameLayer.getViewPosition this)
            hoisted_N101396 <- (ViewPositionBase.getX viewPosition)
            x <- jpure ((jint (hoisted_N101396 - originX)))
            hoisted_N101460 <- (ViewPositionBase.getY viewPosition)
            y <- jpure ((jint (hoisted_N101460 - originY)))
            readIORef (this).strokeSurface >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDStrokeSurface.eMPTY) $ do
                Control.Monad.void (GDStrokeSurface.paint ((jget (this).strokeSurface)) graphics x y)
                javaReturn (())
            when (((Prelude.not captured) && ((jget (this).renderView) /= GDRenderView.eMPTY)) && (jio (GDRenderView.paint ((jget (this).renderView)) graphics x y (jget ((jget (this).gdObject)).width) (jget ((jget (this).gdObject)).height)))) $ do
                javaReturn (())
            zoom <- jpure ((if captured then 1.0 else (jget (this).viewZoom)))
            projection <- (GDCameraProjection.getInstance)
            hoisted_N101945 <- jpure ((jget (this).projectWidth))
            widthScale <- jpure ((if hoisted_N101945 then (Prelude.abs (jget ((jget (this).gdObject)).scaleX)) else 1.0))
            when (widthScale == ((0 :: Float))) $ do
                javaReturn (())
            spriteGraphics <- jpure ((if (widthScale == 1.0) then graphics else (jio (GDCameraProjection.scaleWidth projection graphics (widthScale) x))))
            readIORef (this).mirrored >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (GDCameraProjection.reflect projection graphics (zoom) y (jget ((jget (this).gdObject)).height))
            else when (zoom /= 1.0) $ do
                Control.Monad.void (GDCameraProjection.transform projection graphics (zoom))
            readIORef (this).sliderAngle >>= \javaGuardValue_ -> when (javaGuardValue_ /= 0) $ do
                hoisted_N102461 <- jpure ((jget (this).sliderAngle))
                hoisted_N102504 <- (MultiPlayerGameLayer.getX2 this)
                hoisted_N102518 <- (MultiPlayerGameLayer.getXP this)
                hoisted_N102569 <- (MultiPlayerGameLayer.getY2 this)
                hoisted_N102583 <- (MultiPlayerGameLayer.getYP this)
                Control.Monad.void (GDCameraProjection.rotateSlider projection graphics (zoom) hoisted_N102461 (jint (x + (jidiv ((jint (hoisted_N102504 - hoisted_N102518))) 2))) (jint (y + (jidiv ((jint (hoisted_N102569 - hoisted_N102583))) 2))))
            palette <- jpure ((jget (this).recolorizer))
            fade <- jpure ((((jget ((jget (this).gdObject)).opacity) < ((255 :: Float))) && ((if (palette == GDRecolorizer.eMPTY) then ((jlength (jget (this).worldImage)) == 0) else ((jget (this).tiledImage) || ((jlength (jget (this).panelMargins)) > 0))))))
            previousAlpha <- jpure ((if fade then (jio (GDCameraProjection.beginOpacity projection graphics (jmax (0.0) ((jget ((jget (this).gdObject)).opacity) / 255.0)))) else 1.0))
            (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
                when fade $ do
                    Control.Monad.void (GDCameraProjection.endOpacity projection graphics (previousAlpha))
                when ((((jget (this).sliderAngle) /= 0) || (jget (this).mirrored)) || (zoom /= 1.0)) $ do
                    Control.Monad.void (GDCameraProjection.transform projection graphics (1.0))
                ) $ do
                readIORef (this).field >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDMarchingField.eMPTY) $ do
                    Control.Monad.void (GDMarchingField.paintFill ((jget (this).field)) graphics)
                when (((jget (this).fieldMask) /= GDMarchingField.eMPTY) && ((jlength (jget (this).worldImage)) > 0)) $ do
                    Control.Monad.void (GDMarchingField.paint ((jget (this).fieldMask)) spriteGraphics (jindex ((jget (this).worldImage)) (0)) x y)
                    javaReturn (())
                when ((jlength (jget (this).emitters)) /= 0) $ do
                    Control.Monad.void (GDParticleEmitter.paint ((jindex ((jget (this).emitters)) (0))) graphics x y)
                    javaReturn (())
                readIORef (this).pathOverlay >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDPathMotion.eMPTY) $ do
                    Control.Monad.void (GDPathMotion.paint ((jget (this).pathOverlay)) this graphics x y)
                readIORef (this).viewControl >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDViewControl.eMPTY) $ do
                    Control.Monad.void (GDViewControl.paint ((jget (this).viewControl)) graphics x y)
                    javaReturn (())
                readIORef (this).dialogueBox >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDDialogueBox.eMPTY) $ do
                    Control.Monad.void (GDDialogueBox.paint ((jget (this).dialogueBox)) graphics x y (jget ((jget (this).gdObject)).width) (jget ((jget (this).gdObject)).height))
                    javaReturn (())
                readIORef (this).gameOverDialog >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDGameOverDialog.eMPTY) $ do
                    Control.Monad.void (GDGameOverDialog.paint ((jget (this).gameOverDialog)) graphics x y (jget ((jget (this).gdObject)).width) (jget ((jget (this).gdObject)).height))
                    javaReturn (())
                readIORef (this).questPanel >>= \javaGuardValue_ -> when (javaGuardValue_ /= Panel.eMPTY) $ do
                    Control.Monad.void (Panel.paint ((jget (this).questPanel)) graphics x y)
                    javaReturn (())
                readIORef (this).characterSelector >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDCharacterSelector.eMPTY) $ do
                    Control.Monad.void (GDCharacterSelector.paint ((jget (this).characterSelector)) graphics x y)
                    javaReturn (())
                readIORef (this).weaponHud >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDWeaponHud.eMPTY) $ do
                    hoisted_N104525 <- jcurrentTimeMillis
                    Control.Monad.void (GDWeaponHud.paint ((jget (this).weaponHud)) graphics x y (hoisted_N104525))
                    javaReturn (())
                when ((jlength (jget (this).gamepadTester)) > 0) $ do
                    Control.Monad.void (GDGamepadTester.paint ((jindex ((jget (this).gamepadTester)) (0))) graphics this x y)
                    javaReturn (())
                readIORef (this).upgradePicker >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDUpgradePicker.eMPTY) $ do
                    Control.Monad.void (GDUpgradePicker.paint ((jget (this).upgradePicker)) graphics x y (jget ((jget (this).gdObject)).width) (jget ((jget (this).gdObject)).height))
                    javaReturn (())
                readIORef (this).abilities >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDAbilityBar.eMPTY) $ do
                    Control.Monad.void (GDAbilityBar.paint ((jget (this).abilities)) graphics x y)
                    javaReturn (())
                when (((jget (this).buttonEffect) /= GDButtonEffect.eMPTY) && (jio (GDButtonEffect.paint ((jget (this).buttonEffect)) graphics x y))) $ do
                    javaReturn (())
                readIORef (this).scrollView >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDScrollView.eMPTY) $ do
                    Control.Monad.void (GDScrollView.paint ((jget (this).scrollView)) graphics x y)
                    javaReturn (())
                if (((jget (this).styledText) /= GDRichText.nONE) && (jio (GDRichText.paint ((jget (this).styledText)) graphics this x y))) then do
                    Control.Monad.void (Animation.paintXY ((jget (this).primitiveDrawing)) graphics x y)
                else if (((jlength (jget (this).worldImage)) > 0) || (palette /= GDRecolorizer.eMPTY)) then do
                    image <- jpure ((if (palette == GDRecolorizer.eMPTY) then (jindex ((jget (this).worldImage)) (0)) else (jio (GDRecolorizer.frame palette (jget ((jget (this).gdObject)).animation) (jio (IndexedAnimation.getFrame ((jio (GDGameLayer.getIndexedAnimationInterface this)))))))))
                    readIORef (this).pathFrameField >>= \javaGuardValue_ -> if javaGuardValue_ then do
                        sx <- jpure ((Prelude.abs (jget ((jget (this).gdObject)).scaleX)))
                        sy <- jpure ((Prelude.abs (jget ((jget (this).gdObject)).scaleY)))
                        hoisted_N108844 <- jpure ((jget (this).pathOriginX))
                        hoisted_N108925 <- jpure ((jget (this).pathOriginY))
                        hoisted_N108967 <- (GDObject.angle_j0 ((jget (this).gdObject)))
                        hoisted_N109022 <- jpure ((jget ((jget (this).gdObject)).width))
                        Control.Monad.void (GDWorldImage.draw_j6 image graphics (jint (x - (jint (Prelude.fromIntegral (jroundd (hoisted_N108844 * ((jf2d sx)))))))) (jint (y - (jint (Prelude.fromIntegral (jroundd (hoisted_N108925 * ((jf2d sy)))))))) (Prelude.fromIntegral (Prelude.fromIntegral hoisted_N108967 :: Int)) (jroundf (((Prelude.fromIntegral hoisted_N109022)) * sx)) (jroundf (((Prelude.fromIntegral (jget ((jget (this).gdObject)).height))) * sy)))
                    else if ((jlength (jget (this).panelMargins)) > 0) then do
                        Control.Monad.void (GDWorldImage.panel image graphics x y (jget ((jget (this).gdObject)).width) (jget ((jget (this).gdObject)).height) (jget (this).panelMargins) (jget (this).panelTiled))
                    else readIORef (this).tiledImage >>= \javaGuardValue_ -> if javaGuardValue_ then do
                        hoisted_N108289 <- jpure ((jget ((jget (this).gdObject)).width))
                        hoisted_N108315 <- jpure ((jget ((jget (this).gdObject)).height))
                        hoisted_N108363 <- jpure ((jget (this).textureOffsetX))
                        Control.Monad.void (GDWorldImage.tile image graphics x y (hoisted_N108289) (hoisted_N108315) (jd2i (Prelude.fromIntegral (Prelude.floor hoisted_N108363 :: Integer) :: Double)) (jd2i (Prelude.fromIntegral (Prelude.floor (jget (this).textureOffsetY) :: Integer) :: Double)) (jd2i (jget ((jget (this).gdObject)).opacity)))
                    else do
                        hoisted_N107214 <- jpure ((jget ((jget (this).gdObject)).basicColor))
                        hoisted_N107251 <- (BasicColorFactory.getInstance)
                        rgb <- jpure ((if (hoisted_N107214 == (jget (hoisted_N107251).nULL_COLOR)) then 0xffffff else ((jio (BasicColor.intValue ((jget ((jget (this).gdObject)).basicColor)))) Data.Bits..&. 0xffffff)))
                        opacity <- jpure ((jmax (0) (jmin (255) (jd2i (jget ((jget (this).gdObject)).opacity)))))
                        if (((((((((jget (this).worldImage) == (jget ((jget (this).gdObject)).sharedFrame)) && ((jlength (jget (this).worldImage)) > 0)) && (palette == GDRecolorizer.eMPTY)) && (rgb == 0xffffff)) && (opacity == 255)) && (((Prelude.fromIntegral (Prelude.fromIntegral (jio (GDObject.angle_j0 ((jget (this).gdObject)))) :: Int))) == 0)) && ((jget ((jget (this).gdObject)).width) == (jio (Image.getWidth ((jio (GDWorldImage.getSource image))))))) && ((jget ((jget (this).gdObject)).height) == (jio (Image.getHeight ((jio (GDWorldImage.getSource image))))))) then do
                            hoisted_N108144 <- (GDWorldImage.getSource image)
                            Control.Monad.void (Graphics.drawImage graphics (hoisted_N108144) x y (Graphics.lEFT Data.Bits..|. Graphics.tOP))
                        else do
                            hoisted_N107897 <- jpure ((jget ((jget (this).gdObject)).width))
                            hoisted_N107871 <- (GDSkeletalSprite.offsetX ((jget (this).skeleton)) (hoisted_N107897))
                            hoisted_N107966 <- jpure ((jget ((jget (this).gdObject)).height))
                            hoisted_N107940 <- (GDSkeletalSprite.offsetY ((jget (this).skeleton)) (hoisted_N107966))
                            hoisted_N107997 <- (GDObject.angle_j0 ((jget (this).gdObject)))
                            Control.Monad.void (GDWorldImage.draw_j7 image graphics (jint (x - hoisted_N107871)) (jint (y - hoisted_N107940)) (Prelude.fromIntegral (Prelude.fromIntegral hoisted_N107997 :: Int)) (jget ((jget (this).gdObject)).width) (jget ((jget (this).gdObject)).height) ((jishl opacity 24) Data.Bits..|. rgb))
                else readIORef (this).bitmapText >>= \javaGuardValue_ -> if (javaGuardValue_ == GDBitmapText.eMPTY) then do
                    readIORef (this).centeredTextBox >>= \javaGuardValue_ -> if javaGuardValue_ then do
                        text <- jpure ((javaCast (jindex ((jget (this).initIndexedAnimationInterfaceArrayP)) (0)) :: TextInterface.TextInterface))
                        hoisted_N106631 <- jpure ((jget ((jget (this).gdObject)).width))
                        hoisted_N106657 <- (TextInterface.getWidth text)
                        textX <- jpure ((jint (x + (jidiv ((jint (hoisted_N106631 - hoisted_N106657))) 2))))
                        hoisted_N106734 <- (TextInterface.getFontHeight text)
                        textY <- jpure ((jint (y - (jidiv hoisted_N106734 2))))
                        Control.Monad.void (IndexedAnimation.paintXY ((jindex ((jget (this).indexedAnimationInterfaceArrayP)) ((jget ((jget (this).gdObject)).animation)))) spriteGraphics textX textY)
                    else readIORef (this).spriteRasterWidth >>= \javaGuardValue_ -> if (javaGuardValue_ > 0) then do
                        width <- jpure ((jget ((jget (this).gdObject)).width))
                        height <- jpure ((jget ((jget (this).gdObject)).height))
                        left <- (Graphics.getClipX spriteGraphics)
                        top <- (Graphics.getClipY spriteGraphics)
                        clipWidth <- (Graphics.getClipWidth spriteGraphics)
                        clipHeight <- (Graphics.getClipHeight spriteGraphics)
                        saved <- (GDCameraProjection.clipViewport projection spriteGraphics x y width height)
                        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
                            Control.Monad.void (GDCameraProjection.restoreViewport projection spriteGraphics saved left top clipWidth clipHeight)
                            ) $ do
                            transformed <- (GDCameraProjection.viewport projection spriteGraphics x y ((Prelude.fromIntegral width) / ((Prelude.fromIntegral (jget (this).spriteRasterWidth)))) ((Prelude.fromIntegral height) / ((Prelude.fromIntegral (jget (this).spriteRasterHeight)))))
                            Control.Monad.void (IndexedAnimation.paintXY ((jindex ((jget (this).indexedAnimationInterfaceArrayP)) ((jget ((jget (this).gdObject)).animation)))) spriteGraphics (if transformed then 0 else x) (if transformed then 0 else y))
                    else do
                        Control.Monad.void (IndexedAnimation.paintXY ((jindex ((jget (this).indexedAnimationInterfaceArrayP)) ((jget ((jget (this).gdObject)).animation)))) spriteGraphics x y)
                    Control.Monad.void (Animation.paintXY ((jget (this).primitiveDrawing)) graphics x y)
                else readIORef ((jget (this).gdObject)).opacity >>= \javaGuardValue_ -> when (javaGuardValue_ > ((0 :: Float))) $ do
                    Control.Monad.void (GDBitmapText.paint ((jget (this).bitmapText)) graphics x y)
            readIORef (this).titleMenu >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDTitleMenu.eMPTY) $ do
                Control.Monad.void (GDTitleMenu.paint ((jget (this).titleMenu)) graphics x y)
            readIORef (this).dialog >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDSettingsDialog.eMPTY) $ do
                Control.Monad.void (GDSettingsDialog.paint ((jget (this).dialog)) graphics x y)
            readIORef (this).shop >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDShopDialog.eMPTY) $ do
                Control.Monad.void (GDShopDialog.paint ((jget (this).shop)) graphics x y)
            when (Prelude.not (Prelude.null (jget (this).floatingLabel))) $ do
                Control.Monad.void (GDShopDialog.paintNotice graphics x y (jget (this).floatingLabel))
            readIORef (this).selector >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDLevelSelector.nONE) $ do
                Control.Monad.void (GDLevelSelector.paint ((jget (this).selector)) graphics x y)
            readIORef (this).minimap >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDMinimap.nONE) $ do
                Control.Monad.void (GDMinimap.paint ((jget (this).minimap)) graphics x y)
            when ((((Prelude.not captured) && (Prelude.not (jio (AndroidUtil.isAndroid)))) && ((jget (this).bitmapText) == GDBitmapText.eMPTY)) && ((jlength (jget (this).worldImage)) == 0)) $ do
                Control.Monad.void (GDGameLayer.paintDebug this graphics)
    pure ()


paintThreed :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintThreed object_ a1 = jmethod object_ "paintThreed" (\() -> (paintThreed_impl (javaCast object_ :: GDGameLayer))) () a1

paintThreed_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintThreed_super object_ a1 = (paintThreed_impl (javaCast object_ :: GDGameLayer)) a1

paintThreed_impl :: GDGameLayer -> Graphics.Graphics -> IO (())
paintThreed_impl this graphics = do
    javaCatchReturn $ do
        readIORef (this).sceneLayerVisible >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "paintThreed" e)
            ) $ do
            viewPosition <- (MultiPlayerGameLayer.getViewPosition this)
            hoisted_N110390 <- (ViewPositionBase.getX viewPosition)
            x <- jpure ((jint (hoisted_N110390 - (jget (this).viewOriginX))))
            hoisted_N110460 <- (ViewPositionBase.getY viewPosition)
            y <- jpure ((jint (hoisted_N110460 - (jget (this).viewOriginY))))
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
paintAngle_impl this !angle graphics = do
        adjustedAngle <- jpure ((Prelude.fromIntegral (Prelude.fromIntegral angle :: Int)))
        pure ()
        pure ()


paintDebug :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintDebug object_ a1 = jmethod object_ "paintDebug" (\() -> (paintDebug_impl (javaCast object_ :: GDGameLayer))) () a1

paintDebug_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintDebug_super object_ a1 = (paintDebug_impl (javaCast object_ :: GDGameLayer)) a1

paintDebug_impl :: GDGameLayer -> Graphics.Graphics -> IO (())
paintDebug_impl this graphics = do
    javaCatchReturn $ do
        readIORef (this).sceneLayerVisible >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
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
setText_overload1_impl this !value = do
        Control.Monad.void (GDGameLayer.setText this (javaToString value))
        pure ()


setText_overload2 :: (JavaObjectClass this_) => this_ -> String -> IO (())
setText_overload2 object_ a1 = jmethod object_ "setText_overload2" (\() -> (setText_overload2_impl (javaCast object_ :: GDGameLayer))) () a1

setText_overload2_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setText_overload2_super object_ a1 = (setText_overload2_impl (javaCast object_ :: GDGameLayer)) a1

setText_overload2_impl :: GDGameLayer -> String -> IO (())
setText_overload2_impl this !text = do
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
    javaCatchReturn $ do
        readIORef (this).textEntryActive >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ((jget (this).textEntryValue))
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
setValue_impl this !value = do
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
        hoisted_N112451 <- (GDObject.toString ((jget (this).gdObject)))
        Control.Monad.void (StringMaker.append stringBuffer (hoisted_N112451))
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

