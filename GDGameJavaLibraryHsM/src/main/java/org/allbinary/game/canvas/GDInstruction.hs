{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDInstruction (module GDInstruction, module GDInstructionOperands) where

import GDInstructionOperands hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, isSubmitted, isSubmitted_super, isSubmitted_impl, withDungeonObject, withDungeonObject_super, withDungeonObject_impl, withRecolorFrames, withRecolorFrames_super, withRecolorFrames_impl, recolor, recolor_super, recolor_impl, withSliceSource, withSliceSource_super, withSliceSource_impl, sliceObjects, sliceObjects_super, sliceObjects_impl, withNamedObject, withNamedObject_super, withNamedObject_impl, withMaskAnchor, withMaskAnchor_super, withMaskAnchor_impl, withCreateSource, withCreateSource_super, withCreateSource_impl, withCollisionActionContext, withCollisionActionContext_super, withCollisionActionContext_impl, withCollisionTargets, withCollisionTargets_super, withCollisionTargets_impl, withChoices, withChoices_super, withChoices_impl, withDrawingStyle, withDrawingStyle_super, withDrawingStyle_impl, withSelectionBox, withSelectionBox_super, withSelectionBox_impl, gridCell, gridCell_super, gridCell_impl, withMotionSetting, withMotionSetting_super, withMotionSetting_impl, withRoomView, withRoomView_super, withRoomView_impl, withFloodTiles, withFloodTiles_super, withFloodTiles_impl, withBubbleText, withBubbleText_super, withBubbleText_impl, withBubbleColor, withBubbleColor_super, withBubbleColor_impl, bubbleString, bubbleString_super, bubbleString_impl, withSatellite, withSatellite_super, withSatellite_impl, withOrbit, withOrbit_super, withOrbit_impl, orbit, orbit_super, orbit_impl, withJoystick, withJoystick_super, withJoystick_impl, withPoint, withPoint_super, withPoint_impl, withInstanceFilters, withInstanceFilters_super, withInstanceFilters_impl, withPositionFilter, withPositionFilter_super, withPositionFilter_impl, parameterCount, parameterCount_super, parameterCount_impl, p, p_super, p_impl, n, n_super, n_impl, s, s_super, s_impl, executeAwaited, executeAwaited_super, executeAwaited_impl, execute_j0, execute_j0_super, execute_j0_impl, execute, executeIndex, executeIndex_super, executeIndex_impl, executePicked, executePicked_super, executePicked_impl, executeLinkSource, executeLinkSource_super, executeLinkSource_impl, linkCreated, linkCreated_super, linkCreated_impl, scaleCreatedText, scaleCreatedText_super, scaleCreatedText_impl, executeExtension, executeExtension_super, executeExtension_impl, storagePicked, storagePicked_super, storagePicked_impl, storageExists, storageExists_super, storageExists_impl, withSavedVariable, withSavedVariable_super, withSavedVariable_impl, withSavedSprite, withSavedSprite_super, withSavedSprite_impl, storage, storage_super, storage_impl, storageJson, storageJson_super, storageJson_impl, readNumber, readNumber_super, readNumber_impl, copyValue, copyValue_super, copyValue_impl, copyToArgument, copyToArgument_super, copyToArgument_impl, adjusted_j1, adjusted_j1_super, adjusted_j1_impl, adjusted, adjusted_j2, adjusted_j2_super, adjusted_j2_impl, adjusted, adjustAudioChannel, adjustAudioChannel_super, adjustAudioChannel_impl, flag, flag_super, flag_impl, toggle, toggle_super, toggle_impl, matches, matches_super, matches_impl, readStructure, readStructure_super, readStructure_impl, jsonValue, jsonValue_super, jsonValue_impl, followGroup, followGroup_super, followGroup_impl, copyView, copyView_super, copyView_impl, copySetting, copySetting_super, copySetting_impl, travel, travel_super, travel_impl, sourceLayerForTravel, sourceLayerForTravel_super, sourceLayerForTravel_impl, withSceneCondition, withSceneCondition_super, withSceneCondition_impl, evaluateSceneCondition, evaluateSceneCondition_super, evaluateSceneCondition_impl, withSettingsClient, withSettingsClient_super, withSettingsClient_impl, withFloatingLabel, withFloatingLabel_super, withFloatingLabel_impl, afterDirectoryCreation, afterDirectoryCreation_super, afterDirectoryCreation_impl, transition, transition_super, transition_impl, dialogueBox, dialogueBox_super, dialogueBox_impl, withGamepadTester, withGamepadTester_super, withGamepadTester_impl, weaponHud, weaponHud_super, weaponHud_impl, upgradePicker, upgradePicker_super, upgradePicker_impl, inventory, inventory_super, inventory_impl, dialog, dialog_super, dialog_impl, withAbsorptionSlots, withAbsorptionSlots_super, withAbsorptionSlots_impl, execute_j2, execute_j2_super, execute_j2_impl, execute, withNumberFilter, withNumberFilter_super, withNumberFilter_impl, matchesNumbers, matchesNumbers_super, matchesNumbers_impl, withStringFilter, withStringFilter_super, withStringFilter_impl, withCaptionFilter, withCaptionFilter_super, withCaptionFilter_impl, matchesCaptions, matchesCaptions_super, matchesCaptions_impl, matchesStrings, matchesStrings_super, matchesStrings_impl, withAccumulatedForce, withAccumulatedForce_super, withAccumulatedForce_impl, withBehaviorAction, withBehaviorAction_super, withBehaviorAction_impl, withHealthDefaults, withHealthDefaults_super, withHealthDefaults_impl, withSwipe, withSwipe_super, withSwipe_impl, withBehaviorExpression, withBehaviorExpression_super, withBehaviorExpression_impl, behaviorValue, behaviorValue_super, behaviorValue_impl, withButtonFilter, withButtonFilter_super, withButtonFilter_impl, buttonMatches, buttonMatches_super, buttonMatches_impl, withPointerSelection, withPointerSelection_super, withPointerSelection_impl, withCollisionOrigin, withCollisionOrigin_super, withCollisionOrigin_impl, withPointerSource, withPointerSource_super, withPointerSource_impl, withPointerFilter, withPointerFilter_super, withPointerFilter_impl, withCreatedMarchingField, withCreatedMarchingField_super, withCreatedMarchingField_impl, withNewestStackMember, withNewestStackMember_super, withNewestStackMember_impl, withCreatedOrbitTarget, withCreatedOrbitTarget_super, withCreatedOrbitTarget_impl, withNewestInstance, withNewestInstance_super, withNewestInstance_impl, withPlatformCollisionSelection, withPlatformCollisionSelection_super, withPlatformCollisionSelection_impl, withIteratedCollisionTarget, withIteratedCollisionTarget_super, withIteratedCollisionTarget_impl, withCollisionSlot, withCollisionSlot_super, withCollisionSlot_impl, tileOverlap, tileOverlap_super, tileOverlap_impl, intersectsTiles, intersectsTiles_super, intersectsTiles_impl, orbitContact, orbitContact_super, orbitContact_impl, fieldContact, fieldContact_super, fieldContact_impl, intersects, intersects_super, intersects_impl, restrictLinkSource, restrictLinkSource_super, restrictLinkSource_impl, followRectangleBorder, followRectangleBorder_super, followRectangleBorder_impl, withUnlinkOnDelete, withUnlinkOnDelete_super, withUnlinkOnDelete_impl, unlinkAll, unlinkAll_super, unlinkAll_impl, link, link_super, link_impl, bombCoordinate, bombCoordinate_super, bombCoordinate_impl, canPutBomb, canPutBomb_super, canPutBomb_impl, putBomb, putBomb_super, putBomb_impl, bombContact, bombContact_super, bombContact_impl, calculateGridNeighbors, calculateGridNeighbors_super, calculateGridNeighbors_impl, linkHexagonalNeighbors, linkHexagonalNeighbors_super, linkHexagonalNeighbors_impl, linkPoint, linkPoint_super, linkPoint_impl, canReach, canReach_super, canReach_impl, withCollisionPair, withCollisionPair_super, withCollisionPair_impl, selectPhysicsPairs, selectPhysicsPairs_super, selectPhysicsPairs_impl, selectPair, selectPair_super, selectPair_impl, saveActionPair, saveActionPair_super, saveActionPair_impl, filteredContact, filteredContact_super, filteredContact_impl, collisionSelection, collisionSelection_super, collisionSelection_impl, colliding, colliding_super, colliding_impl, dragCamera, dragCamera_super, dragCamera_impl, withDistanceTargets, withDistanceTargets_super, withDistanceTargets_impl, selectDistanceTargets, selectDistanceTargets_super, selectDistanceTargets_impl, withNearestNode, withNearestNode_super, withNearestNode_impl, withObjectSlot, withObjectSlot_super, withObjectSlot_impl, pick, pick_super, pick_impl, objects, objects_super, objects_impl, test, test_super, test_impl, around, around_super, around_impl, centerPosition, centerPosition_super, centerPosition_impl, reflect, reflect_super, reflect_impl, bounce, bounce_super, bounce_impl, speedValue, speedValue_super, speedValue_impl, spawn, spawn_super, spawn_impl, moveStackRange, moveStackRange_super, moveStackRange_impl, change, change_super, change_impl, tintColor, tintColor_super, tintColor_impl, applyEffectColor, applyEffectColor_super, applyEffectColor_impl, clamp, clamp_super, clamp_impl, expressionProperty, expressionProperty_super, expressionProperty_impl, pickedViewLayer, pickedViewLayer_super, pickedViewLayer_impl, clampCamera, clampCamera_super, clampCamera_impl, moveCamera, moveCamera_super, moveCamera_impl, setCameraOrigin, setCameraOrigin_super, setCameraOrigin_impl, hit, hit_super, hit_impl, boxHit, boxHit_super, boxHit_impl, castViewRay, castViewRay_super, castViewRay_impl, withRayMask, withRayMask_super, withRayMask_impl, hitPolygon, hitPolygon_super, hitPolygon_impl, spriteHit, spriteHit_super, spriteHit_impl, raycast, raycast_super, raycast_impl, type_, parameters, inverted, channels, nO_PICK, seenSubmissions, creationBindings, nO_ORBIT, orbitDefaults, namedObjects, dungeonImages, sliceImages, nO_RECOLOR_IMAGES, nO_RECOLOR_NAMES, recolorImages, recolorNames, targetCollision, maskAnchorX, maskAnchorY, collisionContext, createSource, collisionActionOffset, choiceBounds, choiceName, selectionBoxes, boxColor, drawingStyle, roomView, initialMotionSetting, floodTiles, bubble, bubbleText, bubbleInitial, resultNode, nO_SAVE_BINDINGS, saveBindings, sceneConditionArguments, noticeDistance, noticeSeconds, directoryResult, nO_TESTER_CONTROLS, testerControls, testerWidth, testerHeight, testerSceneWidth, testerSceneHeight, absorptionSource, absorptionTarget, numberFilters, stringFilters, captionFilters, behaviorExpressions, behaviorAction, nO_DEFAULTS, behaviorDefaults, accumulatedForce, nO_HEALTH_DEFAULTS, healthDefaults, swipeSeconds, swipeDistance, pointerFilter, buttonFilter, buttonInverted, originX, originY, objectSlot, createdOrbitTarget, fieldCellWidth, fieldCellHeight, newestStackMember, platformCollisionSelection, collisionSlot, iteratedCollisionTarget, nO_CONTACT, pairSelection, movingPair, pairFrame, previousPairX, previousPairY, unlinkOnDelete, bOMB_CELL, bOMB_CLEARANCE, bOMB_DEPTH, cameraPointer, previousPointerX, previousPointerY, distanceTargets, spawnTarget, nO_MASKS, rayMasks)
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
import qualified GDGameInputProcessor -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified GDTextInputFocus -- same package or java.lang
import qualified GDExtensionObjectList -- same package or java.lang
import qualified Orbit -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDRecolorizer -- same package or java.lang
import qualified Rule -- same package or java.lang
import qualified Runnable -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified Definition -- same package or java.lang
import qualified GDSceneSave -- same package or java.lang
import qualified Entry -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified Channel -- same package or java.lang
import qualified GDFlashTransition -- same package or java.lang
import qualified GDDialogueBox -- same package or java.lang
import qualified GDWeaponHud -- same package or java.lang
import qualified GDUpgradePicker -- same package or java.lang
import qualified GDShopDialog -- same package or java.lang
import qualified GDShopDialogItem -- same package or java.lang
import qualified GDSettingsDialog -- same package or java.lang
import qualified GDDirectories -- same package or java.lang
import qualified GDAbsorbus -- same package or java.lang
import qualified GDJointConnector -- same package or java.lang
import qualified GDDungeonGenerator -- same package or java.lang
import qualified GDGameOverDialog -- same package or java.lang
import qualified GDCharacterSelector -- same package or java.lang
import qualified GDTitleMenu -- same package or java.lang
import qualified GDInstanceSelection -- same package or java.lang
import qualified ABToGBUtil -- same package or java.lang
import qualified Swipe -- same package or java.lang
import qualified GDLinkedGrid -- same package or java.lang
import qualified GDExtensionExpression -- same package or java.lang
import qualified GDFieldPath -- same package or java.lang
import qualified GDFlash -- same package or java.lang
import qualified GDObjectSpawner -- same package or java.lang
import qualified GDPhysicsWorld -- same package or java.lang
import qualified GDGamepadTester -- same package or java.lang
import qualified BasicColor -- same package or java.lang
import qualified RayMask -- same package or java.lang
import qualified Canvas -- same package or java.lang
import qualified GDBitmapText -- same package or java.lang
import qualified GDAbilityBar -- same package or java.lang
import qualified GDViewControl -- same package or java.lang
import qualified GDTiledScene -- same package or java.lang
import qualified GDMutableGrid -- same package or java.lang
import qualified GDLevelSelector -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified GDUtil -- same package or java.lang
import qualified GDDialogueTree -- same package or java.lang
import qualified GDQuestUI -- same package or java.lang
import qualified WeakHashMap -- same package or java.lang
import qualified GDVoiceRecognition -- same package or java.lang
import qualified GDCurvePath -- same package or java.lang
import qualified GDPanelControls -- same package or java.lang
import qualified GDEventForces -- same package or java.lang
import qualified Values -- same package or java.lang
import qualified GDNoise2D -- same package or java.lang
import qualified GDRelativePointer -- same package or java.lang
import qualified GDFlock -- same package or java.lang
import qualified GDDeviceVibration -- same package or java.lang
import qualified GDPositionTweens -- same package or java.lang
import qualified GDTopDownMotion -- same package or java.lang
import qualified GDRoomCamera -- same package or java.lang
import qualified GDRtsSelection -- same package or java.lang
import qualified GDPathMotion -- same package or java.lang
import qualified GDPlatformMotion -- same package or java.lang
import qualified GDHedgehogMotion -- same package or java.lang
import qualified GDVideoTimeline -- same package or java.lang
import qualified GameTickTimeDelayHelper -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified PlayerComposite -- same package or java.lang
import qualified Item -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified JavaList -- same package or java.lang
import qualified CollidableBaseBehavior -- same package or java.lang
import qualified BasicDecimal -- same package or java.lang
import qualified VelocityProperties -- same package or java.lang
import qualified GDAnimationBehaviorBase -- same package or java.lang
import qualified GDTwodBehavior -- same package or java.lang
import qualified GDTurret -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified Displayable -- same package or java.lang
import qualified Array -- java.lang.reflect.Array
import qualified Field -- java.lang.reflect.Field
import qualified Modifier -- java.lang.reflect.Modifier
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified HashMap -- java.util.HashMap
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified Map -- java.util.Map
import qualified ArrayList -- java.util.ArrayList
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDMarchingField -- org.allbinary.game.layer.GDMarchingField
import qualified GDRectanglePath -- org.allbinary.game.layer.GDRectanglePath
import qualified GDStrokeSurface -- org.allbinary.game.layer.GDStrokeSurface
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified Image -- javax.microedition.lcdui.Image
import qualified GDRenderView -- org.allbinary.game.layer.GDRenderView
import qualified GDChatBubble -- org.allbinary.game.layer.GDChatBubble
import qualified GDRichText -- org.allbinary.game.layer.GDRichText
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDScreenshot -- org.allbinary.game.layout.GDScreenshot
import qualified GDPointer -- org.allbinary.game.layout.GDPointer
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified TouchScreenFactory -- org.allbinary.input.motion.button.TouchScreenFactory
import qualified TouchScreenTypesFactory -- org.allbinary.input.motion.button.TouchScreenTypesFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified GDInstructionOperands

default (Int, Int64, Double)

data GDInstruction = GDInstruction
    { header_ :: JavaHeader
    , base :: GDInstructionOperands.GDInstructionOperands
    , type_ :: IORef (String)
    , parameters :: IORef (JavaArray (String))
    , inverted :: IORef (Bool)
    , channels :: IORef (JavaArray (BasicArrayList.BasicArrayList))
    , seenSubmissions :: IORef (Int)
    , creationBindings :: IORef (ArrayList.ArrayList)
    , orbitDefaults :: IORef (Orbit.Orbit)
    , namedObjects :: IORef (HashMap.HashMap)
    , dungeonImages :: IORef (HashMap.HashMap)
    , sliceImages :: IORef (HashMap.HashMap)
    , recolorImages :: IORef (JavaArray (JavaArray (GDWorldImage.GDWorldImage)))
    , recolorNames :: IORef (JavaArray (JavaArray (String)))
    , targetCollision :: IORef (Int)
    , maskAnchorX :: IORef (Double)
    , maskAnchorY :: IORef (Double)
    , collisionContext :: IORef (JavaArray (GDGameLayer.GDGameLayer))
    , createSource :: IORef (JavaArray (GDGameLayer.GDGameLayer))
    , collisionActionOffset :: IORef (Int)
    , choiceBounds :: IORef (JavaArray (Int))
    , choiceName :: IORef (String)
    , selectionBoxes :: IORef (JavaArray (GDExtensionObjectList.GDExtensionObjectList))
    , boxColor :: IORef (Int)
    , drawingStyle :: IORef (Bool)
    , roomView :: IORef (Bool)
    , initialMotionSetting :: IORef (Double)
    , floodTiles :: IORef (JavaArray (GDExtensionObjectList.GDExtensionObjectList))
    , bubble :: IORef (GDChatBubble.GDChatBubble)
    , bubbleText :: IORef (JavaArray (GDExtensionObjectList.GDExtensionObjectList))
    , bubbleInitial :: IORef (JavaArray (String))
    , resultNode :: IORef (Int)
    , saveBindings :: IORef (Definition.Definition)
    , sceneConditionArguments :: IORef (Int)
    , noticeDistance :: IORef (Double)
    , noticeSeconds :: IORef (Double)
    , directoryResult :: IORef (String)
    , testerControls :: IORef (JavaArray (JavaArray (String)))
    , testerWidth :: IORef (Int)
    , testerHeight :: IORef (Int)
    , testerSceneWidth :: IORef (Int)
    , testerSceneHeight :: IORef (Int)
    , absorptionSource :: IORef (Int)
    , absorptionTarget :: IORef (Int)
    , numberFilters :: IORef (ArrayList.ArrayList)
    , stringFilters :: IORef (ArrayList.ArrayList)
    , captionFilters :: IORef (ArrayList.ArrayList)
    , behaviorExpressions :: IORef (HashMap.HashMap)
    , behaviorAction :: IORef (Bool)
    , behaviorDefaults :: IORef (JavaArray (String))
    , accumulatedForce :: IORef (Bool)
    , healthDefaults :: IORef (JavaArray (JavaArray (String)))
    , swipeSeconds :: IORef (Double)
    , swipeDistance :: IORef (Double)
    , pointerFilter :: IORef (Bool)
    , buttonFilter :: IORef (String)
    , buttonInverted :: IORef (Bool)
    , originX :: IORef (Double)
    , originY :: IORef (Double)
    , objectSlot :: IORef (Int)
    , createdOrbitTarget :: IORef (Bool)
    , fieldCellWidth :: IORef (Int)
    , fieldCellHeight :: IORef (Int)
    , newestStackMember :: IORef (Bool)
    , platformCollisionSelection :: IORef (Bool)
    , collisionSlot :: IORef (Int)
    , iteratedCollisionTarget :: IORef (Bool)
    , pairSelection :: IORef (Bool)
    , movingPair :: IORef (Bool)
    , pairFrame :: IORef (Int64)
    , previousPairX :: IORef (Int)
    , previousPairY :: IORef (Int)
    , unlinkOnDelete :: IORef (Bool)
    , cameraPointer :: IORef (Int)
    , previousPointerX :: IORef (Int)
    , previousPointerY :: IORef (Int)
    , distanceTargets :: IORef (Bool)
    , spawnTarget :: IORef (JavaArray (GDExtensionObjectList.GDExtensionObjectList))
    , rayMasks :: IORef (JavaArray (RayMask.RayMask))
    }

instance JavaNull GDInstruction where
    javaNull = javaNullRecord "GDInstruction"

instance JavaEquals GDInstruction where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDInstruction where
    (==) = jrecordEquals

instance JavaObjectClass GDInstruction where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDInstruction"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDInstructionOperands.GDInstructionOperands) a => JavaFieldOf.JFieldOf n GDInstruction a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDInstruction a where
    jfieldOf object = object.type_

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "parameters" GDInstruction a where
    jfieldOf object = object.parameters

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "inverted" GDInstruction a where
    jfieldOf object = object.inverted

instance (a ~ (JavaArray (BasicArrayList.BasicArrayList))) => JavaFieldOf.JFieldOf "channels" GDInstruction a where
    jfieldOf object = object.channels

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "seenSubmissions" GDInstruction a where
    jfieldOf object = object.seenSubmissions

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "creationBindings" GDInstruction a where
    jfieldOf object = object.creationBindings

instance (a ~ (Orbit.Orbit)) => JavaFieldOf.JFieldOf "orbitDefaults" GDInstruction a where
    jfieldOf object = object.orbitDefaults

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "namedObjects" GDInstruction a where
    jfieldOf object = object.namedObjects

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "dungeonImages" GDInstruction a where
    jfieldOf object = object.dungeonImages

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "sliceImages" GDInstruction a where
    jfieldOf object = object.sliceImages

instance (a ~ (JavaArray (JavaArray (GDWorldImage.GDWorldImage)))) => JavaFieldOf.JFieldOf "recolorImages" GDInstruction a where
    jfieldOf object = object.recolorImages

instance (a ~ (JavaArray (JavaArray (String)))) => JavaFieldOf.JFieldOf "recolorNames" GDInstruction a where
    jfieldOf object = object.recolorNames

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "targetCollision" GDInstruction a where
    jfieldOf object = object.targetCollision

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "maskAnchorX" GDInstruction a where
    jfieldOf object = object.maskAnchorX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "maskAnchorY" GDInstruction a where
    jfieldOf object = object.maskAnchorY

instance (a ~ (JavaArray (GDGameLayer.GDGameLayer))) => JavaFieldOf.JFieldOf "collisionContext" GDInstruction a where
    jfieldOf object = object.collisionContext

instance (a ~ (JavaArray (GDGameLayer.GDGameLayer))) => JavaFieldOf.JFieldOf "createSource" GDInstruction a where
    jfieldOf object = object.createSource

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "collisionActionOffset" GDInstruction a where
    jfieldOf object = object.collisionActionOffset

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "choiceBounds" GDInstruction a where
    jfieldOf object = object.choiceBounds

instance (a ~ (String)) => JavaFieldOf.JFieldOf "choiceName" GDInstruction a where
    jfieldOf object = object.choiceName

instance (a ~ (JavaArray (GDExtensionObjectList.GDExtensionObjectList))) => JavaFieldOf.JFieldOf "selectionBoxes" GDInstruction a where
    jfieldOf object = object.selectionBoxes

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "boxColor" GDInstruction a where
    jfieldOf object = object.boxColor

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "drawingStyle" GDInstruction a where
    jfieldOf object = object.drawingStyle

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "roomView" GDInstruction a where
    jfieldOf object = object.roomView

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "initialMotionSetting" GDInstruction a where
    jfieldOf object = object.initialMotionSetting

instance (a ~ (JavaArray (GDExtensionObjectList.GDExtensionObjectList))) => JavaFieldOf.JFieldOf "floodTiles" GDInstruction a where
    jfieldOf object = object.floodTiles

instance (a ~ (GDChatBubble.GDChatBubble)) => JavaFieldOf.JFieldOf "bubble" GDInstruction a where
    jfieldOf object = object.bubble

instance (a ~ (JavaArray (GDExtensionObjectList.GDExtensionObjectList))) => JavaFieldOf.JFieldOf "bubbleText" GDInstruction a where
    jfieldOf object = object.bubbleText

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "bubbleInitial" GDInstruction a where
    jfieldOf object = object.bubbleInitial

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "resultNode" GDInstruction a where
    jfieldOf object = object.resultNode

instance (a ~ (Definition.Definition)) => JavaFieldOf.JFieldOf "saveBindings" GDInstruction a where
    jfieldOf object = object.saveBindings

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sceneConditionArguments" GDInstruction a where
    jfieldOf object = object.sceneConditionArguments

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "noticeDistance" GDInstruction a where
    jfieldOf object = object.noticeDistance

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "noticeSeconds" GDInstruction a where
    jfieldOf object = object.noticeSeconds

instance (a ~ (String)) => JavaFieldOf.JFieldOf "directoryResult" GDInstruction a where
    jfieldOf object = object.directoryResult

instance (a ~ (JavaArray (JavaArray (String)))) => JavaFieldOf.JFieldOf "testerControls" GDInstruction a where
    jfieldOf object = object.testerControls

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "testerWidth" GDInstruction a where
    jfieldOf object = object.testerWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "testerHeight" GDInstruction a where
    jfieldOf object = object.testerHeight

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "testerSceneWidth" GDInstruction a where
    jfieldOf object = object.testerSceneWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "testerSceneHeight" GDInstruction a where
    jfieldOf object = object.testerSceneHeight

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "absorptionSource" GDInstruction a where
    jfieldOf object = object.absorptionSource

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "absorptionTarget" GDInstruction a where
    jfieldOf object = object.absorptionTarget

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "numberFilters" GDInstruction a where
    jfieldOf object = object.numberFilters

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "stringFilters" GDInstruction a where
    jfieldOf object = object.stringFilters

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "captionFilters" GDInstruction a where
    jfieldOf object = object.captionFilters

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "behaviorExpressions" GDInstruction a where
    jfieldOf object = object.behaviorExpressions

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "behaviorAction" GDInstruction a where
    jfieldOf object = object.behaviorAction

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "behaviorDefaults" GDInstruction a where
    jfieldOf object = object.behaviorDefaults

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "accumulatedForce" GDInstruction a where
    jfieldOf object = object.accumulatedForce

instance (a ~ (JavaArray (JavaArray (String)))) => JavaFieldOf.JFieldOf "healthDefaults" GDInstruction a where
    jfieldOf object = object.healthDefaults

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "swipeSeconds" GDInstruction a where
    jfieldOf object = object.swipeSeconds

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "swipeDistance" GDInstruction a where
    jfieldOf object = object.swipeDistance

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pointerFilter" GDInstruction a where
    jfieldOf object = object.pointerFilter

instance (a ~ (String)) => JavaFieldOf.JFieldOf "buttonFilter" GDInstruction a where
    jfieldOf object = object.buttonFilter

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "buttonInverted" GDInstruction a where
    jfieldOf object = object.buttonInverted

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "originX" GDInstruction a where
    jfieldOf object = object.originX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "originY" GDInstruction a where
    jfieldOf object = object.originY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "objectSlot" GDInstruction a where
    jfieldOf object = object.objectSlot

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "createdOrbitTarget" GDInstruction a where
    jfieldOf object = object.createdOrbitTarget

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fieldCellWidth" GDInstruction a where
    jfieldOf object = object.fieldCellWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fieldCellHeight" GDInstruction a where
    jfieldOf object = object.fieldCellHeight

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "newestStackMember" GDInstruction a where
    jfieldOf object = object.newestStackMember

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "platformCollisionSelection" GDInstruction a where
    jfieldOf object = object.platformCollisionSelection

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "collisionSlot" GDInstruction a where
    jfieldOf object = object.collisionSlot

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "iteratedCollisionTarget" GDInstruction a where
    jfieldOf object = object.iteratedCollisionTarget

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pairSelection" GDInstruction a where
    jfieldOf object = object.pairSelection

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "movingPair" GDInstruction a where
    jfieldOf object = object.movingPair

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "pairFrame" GDInstruction a where
    jfieldOf object = object.pairFrame

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "previousPairX" GDInstruction a where
    jfieldOf object = object.previousPairX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "previousPairY" GDInstruction a where
    jfieldOf object = object.previousPairY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "unlinkOnDelete" GDInstruction a where
    jfieldOf object = object.unlinkOnDelete

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "cameraPointer" GDInstruction a where
    jfieldOf object = object.cameraPointer

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "previousPointerX" GDInstruction a where
    jfieldOf object = object.previousPointerX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "previousPointerY" GDInstruction a where
    jfieldOf object = object.previousPointerY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "distanceTargets" GDInstruction a where
    jfieldOf object = object.distanceTargets

instance (a ~ (JavaArray (GDExtensionObjectList.GDExtensionObjectList))) => JavaFieldOf.JFieldOf "spawnTarget" GDInstruction a where
    jfieldOf object = object.spawnTarget

instance (a ~ (JavaArray (RayMask.RayMask))) => JavaFieldOf.JFieldOf "rayMasks" GDInstruction a where
    jfieldOf object = object.rayMasks

nO_PICK :: JavaArray (GDGameLayer.GDGameLayer)
nO_PICK = (jnewArray (0) javaNull)

nO_ORBIT :: Orbit.Orbit
{-# NOINLINE nO_ORBIT #-}
nO_ORBIT = unsafePerformIO ((Orbit.new_))

nO_RECOLOR_IMAGES :: JavaArray (JavaArray (GDWorldImage.GDWorldImage))
nO_RECOLOR_IMAGES = (jnewArray2 (0) (0) javaNull)

nO_RECOLOR_NAMES :: JavaArray (JavaArray (String))
nO_RECOLOR_NAMES = (jnewArray2 (0) (0) javaNull)

nO_SAVE_BINDINGS :: Definition.Definition
{-# NOINLINE nO_SAVE_BINDINGS #-}
nO_SAVE_BINDINGS = unsafePerformIO ((Definition.new_))

nO_TESTER_CONTROLS :: JavaArray (JavaArray (String))
nO_TESTER_CONTROLS = (jnewArray2 (0) (0) javaNull)

nO_DEFAULTS :: JavaArray (String)
nO_DEFAULTS = (jnewArray (0) javaNull)

nO_HEALTH_DEFAULTS :: JavaArray (JavaArray (String))
nO_HEALTH_DEFAULTS = (jnewArray2 (0) (0) javaNull)

nO_CONTACT :: JavaArray (Double)
nO_CONTACT = (jnewArray (0) 0.0 :: JavaArray (Double))

bOMB_CELL :: Int
bOMB_CELL = 48

bOMB_CLEARANCE :: Int
bOMB_CLEARANCE = 59

bOMB_DEPTH :: Int
bOMB_DEPTH = 10

nO_MASKS :: JavaArray (RayMask.RayMask)
nO_MASKS = (jnewArray (0) javaNull)

newRecord_ :: IO GDInstruction
newRecord_ = do
    base <- GDInstructionOperands.newRecord_
    let header_ = base.header_
    type_ <- newIORef ""
    parameters <- newIORef javaNull
    inverted <- newIORef False
    channels <- newIORef javaNull
    seenSubmissions <- newIORef 0
    creationBindings <- newIORef javaNull
    orbitDefaults <- newIORef javaNull
    namedObjects <- newIORef javaNull
    dungeonImages <- newIORef javaNull
    sliceImages <- newIORef javaNull
    recolorImages <- newIORef javaNull
    recolorNames <- newIORef javaNull
    targetCollision <- newIORef 0
    maskAnchorX <- newIORef 0.0
    maskAnchorY <- newIORef 0.0
    collisionContext <- newIORef javaNull
    createSource <- newIORef javaNull
    collisionActionOffset <- newIORef 0
    choiceBounds <- newIORef javaNull
    choiceName <- newIORef ""
    selectionBoxes <- newIORef javaNull
    boxColor <- newIORef 0
    drawingStyle <- newIORef False
    roomView <- newIORef False
    initialMotionSetting <- newIORef 0.0
    floodTiles <- newIORef javaNull
    bubble <- newIORef javaNull
    bubbleText <- newIORef javaNull
    bubbleInitial <- newIORef javaNull
    resultNode <- newIORef 0
    saveBindings <- newIORef javaNull
    sceneConditionArguments <- newIORef 0
    noticeDistance <- newIORef 0.0
    noticeSeconds <- newIORef 0.0
    directoryResult <- newIORef ""
    testerControls <- newIORef javaNull
    testerWidth <- newIORef 0
    testerHeight <- newIORef 0
    testerSceneWidth <- newIORef 0
    testerSceneHeight <- newIORef 0
    absorptionSource <- newIORef 0
    absorptionTarget <- newIORef 0
    numberFilters <- newIORef javaNull
    stringFilters <- newIORef javaNull
    captionFilters <- newIORef javaNull
    behaviorExpressions <- newIORef javaNull
    behaviorAction <- newIORef False
    behaviorDefaults <- newIORef javaNull
    accumulatedForce <- newIORef False
    healthDefaults <- newIORef javaNull
    swipeSeconds <- newIORef 0.0
    swipeDistance <- newIORef 0.0
    pointerFilter <- newIORef False
    buttonFilter <- newIORef ""
    buttonInverted <- newIORef False
    originX <- newIORef 0.0
    originY <- newIORef 0.0
    objectSlot <- newIORef 0
    createdOrbitTarget <- newIORef False
    fieldCellWidth <- newIORef 0
    fieldCellHeight <- newIORef 0
    newestStackMember <- newIORef False
    platformCollisionSelection <- newIORef False
    collisionSlot <- newIORef 0
    iteratedCollisionTarget <- newIORef False
    pairSelection <- newIORef False
    movingPair <- newIORef False
    pairFrame <- newIORef 0
    previousPairX <- newIORef 0
    previousPairY <- newIORef 0
    unlinkOnDelete <- newIORef False
    cameraPointer <- newIORef 0
    previousPointerX <- newIORef 0
    previousPointerY <- newIORef 0
    distanceTargets <- newIORef False
    spawnTarget <- newIORef javaNull
    rayMasks <- newIORef javaNull
    let this = GDInstruction header_ base type_ parameters inverted channels seenSubmissions creationBindings orbitDefaults namedObjects dungeonImages sliceImages recolorImages recolorNames targetCollision maskAnchorX maskAnchorY collisionContext createSource collisionActionOffset choiceBounds choiceName selectionBoxes boxColor drawingStyle roomView initialMotionSetting floodTiles bubble bubbleText bubbleInitial resultNode saveBindings sceneConditionArguments noticeDistance noticeSeconds directoryResult testerControls testerWidth testerHeight testerSceneWidth testerSceneHeight absorptionSource absorptionTarget numberFilters stringFilters captionFilters behaviorExpressions behaviorAction behaviorDefaults accumulatedForce healthDefaults swipeSeconds swipeDistance pointerFilter buttonFilter buttonInverted originX originY objectSlot createdOrbitTarget fieldCellWidth fieldCellHeight newestStackMember platformCollisionSelection collisionSlot iteratedCollisionTarget pairSelection movingPair pairFrame previousPairX previousPairY unlinkOnDelete cameraPointer previousPointerX previousPointerY distanceTargets spawnTarget rayMasks
    jregisterLevel header_ this
    jregisterMethod header_ "isSubmitted" (\() -> isSubmitted_impl this)
    jregisterMethod header_ "withDungeonObject" (\() -> withDungeonObject_impl this)
    jregisterMethod header_ "withRecolorFrames" (\() -> withRecolorFrames_impl this)
    jregisterMethod header_ "recolor" (\() -> recolor_impl this)
    jregisterMethod header_ "withSliceSource" (\() -> withSliceSource_impl this)
    jregisterMethod header_ "sliceObjects" (\() -> sliceObjects_impl this)
    jregisterMethod header_ "withNamedObject" (\() -> withNamedObject_impl this)
    jregisterMethod header_ "withMaskAnchor" (\() -> withMaskAnchor_impl this)
    jregisterMethod header_ "withCreateSource" (\() -> withCreateSource_impl this)
    jregisterMethod header_ "withCollisionActionContext" (\() -> withCollisionActionContext_impl this)
    jregisterMethod header_ "withCollisionTargets" (\() -> withCollisionTargets_impl this)
    jregisterMethod header_ "withChoices" (\() -> withChoices_impl this)
    jregisterMethod header_ "withDrawingStyle" (\() -> withDrawingStyle_impl this)
    jregisterMethod header_ "withSelectionBox" (\() -> withSelectionBox_impl this)
    jregisterMethod header_ "gridCell" (\() -> gridCell_impl this)
    jregisterMethod header_ "withMotionSetting" (\() -> withMotionSetting_impl this)
    jregisterMethod header_ "withRoomView" (\() -> withRoomView_impl this)
    jregisterMethod header_ "withFloodTiles" (\() -> withFloodTiles_impl this)
    jregisterMethod header_ "withBubbleText" (\() -> withBubbleText_impl this)
    jregisterMethod header_ "withBubbleColor" (\() -> withBubbleColor_impl this)
    jregisterMethod header_ "bubbleString" (\() -> bubbleString_impl this)
    jregisterMethod header_ "withSatellite" (\() -> withSatellite_impl this)
    jregisterMethod header_ "withOrbit" (\() -> withOrbit_impl this)
    jregisterMethod header_ "orbit" (\() -> orbit_impl this)
    jregisterMethod header_ "withJoystick" (\() -> withJoystick_impl this)
    jregisterMethod header_ "withPoint" (\() -> withPoint_impl this)
    jregisterMethod header_ "withInstanceFilters" (\() -> withInstanceFilters_impl this)
    jregisterMethod header_ "withPositionFilter" (\() -> withPositionFilter_impl this)
    jregisterMethod header_ "parameterCount" (\() -> parameterCount_impl this)
    jregisterMethod header_ "p" (\() -> p_impl this)
    jregisterMethod header_ "n" (\() -> n_impl this)
    jregisterMethod header_ "s" (\() -> s_impl this)
    jregisterMethod header_ "executeAwaited" (\() -> executeAwaited_impl this)
    jregisterMethod header_ "execute" (\() -> execute_j0_impl this)
    jregisterMethod header_ "executeIndex" (\() -> executeIndex_impl this)
    jregisterMethod header_ "executePicked" (\() -> executePicked_impl this)
    jregisterMethod header_ "executeLinkSource" (\() -> executeLinkSource_impl this)
    jregisterMethod header_ "linkCreated" (\() -> linkCreated_impl this)
    jregisterMethod header_ "scaleCreatedText" (\() -> scaleCreatedText_impl this)
    jregisterMethod header_ "executeExtension" (\() -> executeExtension_impl this)
    jregisterMethod header_ "storagePicked" (\() -> storagePicked_impl this)
    jregisterMethod header_ "storageExists" (\() -> storageExists_impl this)
    jregisterMethod header_ "withSavedVariable" (\() -> withSavedVariable_impl this)
    jregisterMethod header_ "withSavedSprite" (\() -> withSavedSprite_impl this)
    jregisterMethod header_ "storage" (\() -> storage_impl this)
    jregisterMethod header_ "storageJson" (\() -> storageJson_impl this)
    jregisterMethod header_ "readNumber" (\() -> readNumber_impl this)
    jregisterMethod header_ "copyToArgument" (\() -> copyToArgument_impl this)
    jregisterMethod header_ "adjusted" (\() -> adjusted_j1_impl this)
    jregisterMethod header_ "adjusted_2" (\() -> adjusted_j2_impl this)
    jregisterMethod header_ "adjustAudioChannel" (\() -> adjustAudioChannel_impl this)
    jregisterMethod header_ "flag" (\() -> flag_impl this)
    jregisterMethod header_ "toggle" (\() -> toggle_impl this)
    jregisterMethod header_ "matches" (\() -> matches_impl this)
    jregisterMethod header_ "readStructure" (\() -> readStructure_impl this)
    jregisterMethod header_ "jsonValue" (\() -> jsonValue_impl this)
    jregisterMethod header_ "followGroup" (\() -> followGroup_impl this)
    jregisterMethod header_ "copyView" (\() -> copyView_impl this)
    jregisterMethod header_ "copySetting" (\() -> copySetting_impl this)
    jregisterMethod header_ "travel" (\() -> travel_impl this)
    jregisterMethod header_ "sourceLayerForTravel" (\() -> sourceLayerForTravel_impl this)
    jregisterMethod header_ "withSceneCondition" (\() -> withSceneCondition_impl this)
    jregisterMethod header_ "evaluateSceneCondition" (\() -> evaluateSceneCondition_impl this)
    jregisterMethod header_ "withSettingsClient" (\() -> withSettingsClient_impl this)
    jregisterMethod header_ "withFloatingLabel" (\() -> withFloatingLabel_impl this)
    jregisterMethod header_ "afterDirectoryCreation" (\() -> afterDirectoryCreation_impl this)
    jregisterMethod header_ "transition" (\() -> transition_impl this)
    jregisterMethod header_ "dialogueBox" (\() -> dialogueBox_impl this)
    jregisterMethod header_ "withGamepadTester" (\() -> withGamepadTester_impl this)
    jregisterMethod header_ "weaponHud" (\() -> weaponHud_impl this)
    jregisterMethod header_ "upgradePicker" (\() -> upgradePicker_impl this)
    jregisterMethod header_ "inventory" (\() -> inventory_impl this)
    jregisterMethod header_ "dialog" (\() -> dialog_impl this)
    jregisterMethod header_ "withAbsorptionSlots" (\() -> withAbsorptionSlots_impl this)
    jregisterMethod header_ "execute_2" (\() -> execute_j2_impl this)
    jregisterMethod header_ "withNumberFilter" (\() -> withNumberFilter_impl this)
    jregisterMethod header_ "matchesNumbers" (\() -> matchesNumbers_impl this)
    jregisterMethod header_ "withStringFilter" (\() -> withStringFilter_impl this)
    jregisterMethod header_ "withCaptionFilter" (\() -> withCaptionFilter_impl this)
    jregisterMethod header_ "matchesCaptions" (\() -> matchesCaptions_impl this)
    jregisterMethod header_ "matchesStrings" (\() -> matchesStrings_impl this)
    jregisterMethod header_ "withAccumulatedForce" (\() -> withAccumulatedForce_impl this)
    jregisterMethod header_ "withBehaviorAction" (\() -> withBehaviorAction_impl this)
    jregisterMethod header_ "withHealthDefaults" (\() -> withHealthDefaults_impl this)
    jregisterMethod header_ "withSwipe" (\() -> withSwipe_impl this)
    jregisterMethod header_ "withBehaviorExpression" (\() -> withBehaviorExpression_impl this)
    jregisterMethod header_ "behaviorValue" (\() -> behaviorValue_impl this)
    jregisterMethod header_ "withButtonFilter" (\() -> withButtonFilter_impl this)
    jregisterMethod header_ "buttonMatches" (\() -> buttonMatches_impl this)
    jregisterMethod header_ "withPointerSelection" (\() -> withPointerSelection_impl this)
    jregisterMethod header_ "withCollisionOrigin" (\() -> withCollisionOrigin_impl this)
    jregisterMethod header_ "withPointerSource" (\() -> withPointerSource_impl this)
    jregisterMethod header_ "withPointerFilter" (\() -> withPointerFilter_impl this)
    jregisterMethod header_ "withCreatedMarchingField" (\() -> withCreatedMarchingField_impl this)
    jregisterMethod header_ "withNewestStackMember" (\() -> withNewestStackMember_impl this)
    jregisterMethod header_ "withCreatedOrbitTarget" (\() -> withCreatedOrbitTarget_impl this)
    jregisterMethod header_ "withNewestInstance" (\() -> withNewestInstance_impl this)
    jregisterMethod header_ "withPlatformCollisionSelection" (\() -> withPlatformCollisionSelection_impl this)
    jregisterMethod header_ "withIteratedCollisionTarget" (\() -> withIteratedCollisionTarget_impl this)
    jregisterMethod header_ "withCollisionSlot" (\() -> withCollisionSlot_impl this)
    jregisterMethod header_ "followRectangleBorder" (\() -> followRectangleBorder_impl this)
    jregisterMethod header_ "withUnlinkOnDelete" (\() -> withUnlinkOnDelete_impl this)
    jregisterMethod header_ "canPutBomb" (\() -> canPutBomb_impl this)
    jregisterMethod header_ "putBomb" (\() -> putBomb_impl this)
    jregisterMethod header_ "bombContact" (\() -> bombContact_impl this)
    jregisterMethod header_ "calculateGridNeighbors" (\() -> calculateGridNeighbors_impl this)
    jregisterMethod header_ "linkHexagonalNeighbors" (\() -> linkHexagonalNeighbors_impl this)
    jregisterMethod header_ "linkPoint" (\() -> linkPoint_impl this)
    jregisterMethod header_ "canReach" (\() -> canReach_impl this)
    jregisterMethod header_ "withCollisionPair" (\() -> withCollisionPair_impl this)
    jregisterMethod header_ "selectPhysicsPairs" (\() -> selectPhysicsPairs_impl this)
    jregisterMethod header_ "selectPair" (\() -> selectPair_impl this)
    jregisterMethod header_ "saveActionPair" (\() -> saveActionPair_impl this)
    jregisterMethod header_ "filteredContact" (\() -> filteredContact_impl this)
    jregisterMethod header_ "collisionSelection" (\() -> collisionSelection_impl this)
    jregisterMethod header_ "colliding" (\() -> colliding_impl this)
    jregisterMethod header_ "dragCamera" (\() -> dragCamera_impl this)
    jregisterMethod header_ "withDistanceTargets" (\() -> withDistanceTargets_impl this)
    jregisterMethod header_ "selectDistanceTargets" (\() -> selectDistanceTargets_impl this)
    jregisterMethod header_ "withNearestNode" (\() -> withNearestNode_impl this)
    jregisterMethod header_ "withObjectSlot" (\() -> withObjectSlot_impl this)
    jregisterMethod header_ "pick" (\() -> pick_impl this)
    jregisterMethod header_ "objects" (\() -> objects_impl this)
    jregisterMethod header_ "test" (\() -> test_impl this)
    jregisterMethod header_ "centerPosition" (\() -> centerPosition_impl this)
    jregisterMethod header_ "reflect" (\() -> reflect_impl this)
    jregisterMethod header_ "bounce" (\() -> bounce_impl this)
    jregisterMethod header_ "speedValue" (\() -> speedValue_impl this)
    jregisterMethod header_ "spawn" (\() -> spawn_impl this)
    jregisterMethod header_ "change" (\() -> change_impl this)
    jregisterMethod header_ "applyEffectColor" (\() -> applyEffectColor_impl this)
    jregisterMethod header_ "expressionProperty" (\() -> expressionProperty_impl this)
    jregisterMethod header_ "pickedViewLayer" (\() -> pickedViewLayer_impl this)
    jregisterMethod header_ "clampCamera" (\() -> clampCamera_impl this)
    jregisterMethod header_ "moveCamera" (\() -> moveCamera_impl this)
    jregisterMethod header_ "setCameraOrigin" (\() -> setCameraOrigin_impl this)
    jregisterMethod header_ "castViewRay" (\() -> castViewRay_impl this)
    jregisterMethod header_ "withRayMask" (\() -> withRayMask_impl this)
    jregisterMethod header_ "spriteHit" (\() -> spriteHit_impl this)
    jregisterMethod header_ "raycast" (\() -> raycast_impl this)
    pure this

initFields_ :: GDInstruction -> IO ()
initFields_ this = do
    jset this.creationBindings =<< (ArrayList.new_)
    jset this.orbitDefaults (GDInstruction.nO_ORBIT)
    jset this.namedObjects =<< (HashMap.new_)
    jset this.dungeonImages =<< (HashMap.new_)
    jset this.sliceImages =<< (HashMap.new_)
    jset this.recolorImages (GDInstruction.nO_RECOLOR_IMAGES)
    jset this.recolorNames (GDInstruction.nO_RECOLOR_NAMES)
    jset this.targetCollision ((Prelude.negate 1))
    jset this.collisionContext (GDInstruction.nO_PICK)
    jset this.createSource (GDInstruction.nO_PICK)
    jset this.collisionActionOffset ((Prelude.negate 1))
    jset this.choiceBounds ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.choiceName ("")
    jset this.selectionBoxes ((jnewArray (0) javaNull))
    jset this.floodTiles ((jnewArray (0) javaNull))
    jset this.bubble (GDChatBubble.nONE)
    jset this.bubbleText ((jnewArray (0) javaNull))
    jset this.bubbleInitial ((jnewArray (0) javaNull))
    jset this.resultNode ((Prelude.negate 1))
    jset this.saveBindings (GDInstruction.nO_SAVE_BINDINGS)
    jset this.sceneConditionArguments ((Prelude.negate 1))
    jset this.directoryResult ("")
    jset this.testerControls (GDInstruction.nO_TESTER_CONTROLS)
    jset this.absorptionSource ((Prelude.negate 1))
    jset this.absorptionTarget ((Prelude.negate 1))
    jset this.numberFilters =<< (ArrayList.new_)
    jset this.stringFilters =<< (ArrayList.new_)
    jset this.captionFilters =<< (ArrayList.new_)
    jset this.behaviorExpressions =<< (HashMap.new_)
    jset this.behaviorDefaults (GDInstruction.nO_DEFAULTS)
    jset this.healthDefaults (GDInstruction.nO_HEALTH_DEFAULTS)
    jset this.buttonFilter ("")
    jset this.objectSlot ((Prelude.negate 1))
    jset this.collisionSlot ((Prelude.negate 1))
    jset this.pairFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.cameraPointer ((Prelude.negate 1))
    jset this.spawnTarget ((jnewArray (1) javaNull))
    jset this.rayMasks (GDInstruction.nO_MASKS)
    pure ()

new_6 :: GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> JavaArray (BasicArrayList.BasicArrayList) -> String -> Bool -> JavaArray (String) -> IO GDInstruction
new_6 scene game channels type_ inverted parameters = do
    this <- newRecord_
    init_6 this scene game channels type_ inverted parameters
    pure this

init_6 :: GDInstruction -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> JavaArray (BasicArrayList.BasicArrayList) -> String -> Bool -> JavaArray (String) -> IO ()
init_6 this scene game channels type_ inverted parameters = do
        GDInstructionOperands.init_2 this.base (scene) (game)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).type_ (jforceString (type_))
        when (((((("DialogueTree::KeyPressed" == type_) || ("DialogueTree::KeyReleased" == type_)) || ("KeyFromTextPressed" == type_)) || ("KeyFromTextReleased" == type_)) || ("AnyKeyPressed" == type_)) || ("AnyKeyReleased" == type_)) $ do
            Control.Monad.void (GDGameInputProcessor.registerLetterInput scene)
        jset (this).inverted (inverted)
        jset (this).channels (channels)
        jset (this).parameters (parameters)
        pure ()


isSubmitted :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
isSubmitted object_ a1 = jmethod object_ "isSubmitted" (\() -> (isSubmitted_impl (javaCast object_ :: GDInstruction))) () a1

isSubmitted_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
isSubmitted_super object_ a1 = (isSubmitted_impl (javaCast object_ :: GDInstruction)) a1

isSubmitted_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> IO (Bool)
isSubmitted_impl this layer = do
        submissions <- (GDTextInputFocus.submissions ((jio (GDTextInputFocus.getInstance))) layer)
        submitted <- jpure ((submissions > (jget (this).seenSubmissions)))
        jset (this).seenSubmissions (submissions)
        jpure (submitted)


withDungeonObject :: (JavaObjectClass this_) => this_ -> String -> String -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withDungeonObject object_ a1 a2 a3 = jmethod object_ "withDungeonObject" (\() -> (withDungeonObject_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

withDungeonObject_super :: (JavaObjectClass this_) => this_ -> String -> String -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withDungeonObject_super object_ a1 a2 a3 = (withDungeonObject_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

withDungeonObject_impl :: GDInstruction -> String -> String -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withDungeonObject_impl this !name !image binding = do
        Control.Monad.void (HashMap.put ((jget (this).dungeonImages)) name image)
        (GDInstruction.withNamedObject this name binding)


withRecolorFrames :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (String)) -> IO (GDInstruction)
withRecolorFrames object_ a1 = jmethod object_ "withRecolorFrames" (\() -> (withRecolorFrames_impl (javaCast object_ :: GDInstruction))) () a1

withRecolorFrames_super :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (String)) -> IO (GDInstruction)
withRecolorFrames_super object_ a1 = (withRecolorFrames_impl (javaCast object_ :: GDInstruction)) a1

withRecolorFrames_impl :: GDInstruction -> JavaArray (JavaArray (String)) -> IO (GDInstruction)
withRecolorFrames_impl this names = do
        jset (this).recolorNames (names)
        jpure (this)


-- throws Exception
recolor :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
recolor object_ a1 = jmethod object_ "recolor" (\() -> (recolor_impl (javaCast object_ :: GDInstruction))) () a1

recolor_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
recolor_super object_ a1 = (recolor_impl (javaCast object_ :: GDInstruction)) a1

recolor_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> IO (())
recolor_impl this layer = do
        when ((jlength (jget (this).recolorImages)) == 0) $ do
            when ((jlength (jget (this).recolorNames)) == 0) $ do
                javaThrow ((JavaException "IllegalStateException" (jconcatStrings [("Missing Recolorizer frames "), ((jget ((jget (layer).gdObject)).name))])))
            images <- jpure ((jnewArray ((jlength (jget (this).recolorNames))) javaNull))
            forM_ [0 .. (jlength (jget (this).recolorNames)) - 1] $ \i -> javaIteration (pure ()) $ do
                names <- jpure ((jindex ((jget (this).recolorNames)) (i)))
                when ((jlength names) == 0) $ do
                    javaThrow ((JavaException "IllegalStateException" (jconcatStrings [("Empty Recolorizer animation "), (javaToString i)])))
                jsetIndex images (i) ((jnewArray ((jlength names)) javaNull))
                forM_ [0 .. (jlength names) - 1] $ \j -> javaIteration (pure ()) $ do
                    hoisted_N69124 <- jpure ((jindex images (i)))
                    hoisted_N69160 <- (GDInstructionState.worldImage ((jget (this).base.state)) (jindex names (j)))
                    jsetIndex hoisted_N69124 (j) ((jindex hoisted_N69160 (0)))
            jset (this).recolorImages (images)
        hoisted_N69463 <- (GDInstruction.s this 2)
        from <- (GDInstruction.tintColor (hoisted_N69463))
        to <- jpure ((if (Data.List.isInfixOf "RandomColor::" (jio (GDInstruction.p this 3))) then (jio (fmap (\value_ -> javaCast value_ :: Int) (GDUtil.random ((jget (this).base.util)) 0xffffff))) else (jio (GDInstruction.tintColor (jio (GDInstruction.s this 3))))))
        hoisted_N69697 <- jpure ((jget (layer).recolorizer))
        hoisted_N69718 <- jpure ((jget (this).recolorImages))
        hoisted_N69774 <- (GDInstruction.n this 4)
        hoisted_N69796 <- (GDInstruction.n this 5)
        hoisted_N69818 <- (GDInstruction.n this 6)
        hoisted_N69734 <- (Rule.new_5 from to (hoisted_N69774) (hoisted_N69796) (hoisted_N69818))
        assignedValue <- (GDRecolorizer.new_3 (hoisted_N69697) hoisted_N69718 (hoisted_N69734))
        jset (layer).recolorizer (assignedValue)
        pure ()


withSliceSource :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDInstruction)
withSliceSource object_ a1 a2 = jmethod object_ "withSliceSource" (\() -> (withSliceSource_impl (javaCast object_ :: GDInstruction))) () a1 a2

withSliceSource_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDInstruction)
withSliceSource_super object_ a1 a2 = (withSliceSource_impl (javaCast object_ :: GDInstruction)) a1 a2

withSliceSource_impl :: GDInstruction -> String -> String -> IO (GDInstruction)
withSliceSource_impl this !name !resource = do
        Control.Monad.void (HashMap.put ((jget (this).sliceImages)) name resource)
        jpure (this)


-- throws Exception
sliceObjects :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
sliceObjects object_ a1 = jmethod object_ "sliceObjects" (\() -> (sliceObjects_impl (javaCast object_ :: GDInstruction))) () a1

sliceObjects_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
sliceObjects_super object_ a1 = (sliceObjects_impl (javaCast object_ :: GDInstruction)) a1

sliceObjects_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
sliceObjects_impl this picked = do
    javaCatchReturn $ do
        hoisted_N70100 <- (GDInstruction.p this 2)
        hoisted_N70073 <- (HashMap.get ((jget (this).namedObjects)) (hoisted_N70100))
        factory <- jpure ((javaCast hoisted_N70073 :: GDExtensionObjectList.GDExtensionObjectList))
        when (factory == javaNull) $ do
            javaReturn (False :: Bool)
        hoisted_N70202 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N70202) (jget (this).base.selection))
        (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        source <- (GDInstructionOperands.sourceLayer this (jget (this).base.selection))
        when ((source == javaNull) || (Prelude.not (jio (GDGameLayer.isVisible source)))) $ do
            javaReturn (False :: Bool)
        hoisted_N70447 <- (HashMap.get ((jget (this).sliceImages)) (jget ((jget (source).gdObject)).name))
        path <- jpure ((javaCast hoisted_N70447 :: String))
        when ((path == javaNull) || (Prelude.null path)) $ do
            javaReturn (False :: Bool)
        image <- (GDWorldImage.load path)
        width <- jpure ((jget ((jget (source).gdObject)).width))
        height <- jpure ((jget ((jget (source).gdObject)).height))
        hoisted_N70825 <- (GDInstruction.n this 3)
        columns <- jpure ((jmax (1) (jd2i hoisted_N70825)))
        hoisted_N70911 <- (GDInstruction.n this (if (Prelude.null (jio (GDInstruction.p this 6))) then 4 else 6))
        rows <- jpure ((jmax (1) (jd2i hoisted_N70911)))
        dx <- jpure ((jmax (1) (jroundf ((Prelude.fromIntegral width) / ((Prelude.fromIntegral columns))))))
        dy <- jpure ((jmax (1) (jroundf ((Prelude.fromIntegral height) / ((Prelude.fromIntegral rows))))))
        hoisted_N71261 <- (Image.getWidth image)
        hoisted_N71280 <- (Image.getHeight image)
        pixels <- jpure ((jnewArray ((jint (hoisted_N71261 * hoisted_N71280))) 0 :: JavaArray (Int)))
        hoisted_N71357 <- (Image.getWidth image)
        hoisted_N71386 <- (Image.getWidth image)
        hoisted_N71405 <- (Image.getHeight image)
        Control.Monad.void (Image.getRGB image pixels 0 (hoisted_N71357) 0 0 (hoisted_N71386) (hoisted_N71405))
        hoisted_N71467 <- (Image.createRGBImage (jarrayFromList [(0xffffffff - 0x100000000)] :: JavaArray Int) 1 1 True)
        hoisted_N71452 <- (GDWorldImage.new_1 (hoisted_N71467))
        surface <- jpure ((jarrayFromList [hoisted_N71452]))
        created <- newIORef =<< jpure (False :: Bool)
        forM_ [0, 0 + (dy) .. height - 1] $ \y -> javaIteration (pure ()) $ do
            h <- jpure ((jmin (jint (height - y)) (dy)))
            hoisted_N71754 <- (Image.getHeight image)
            hoisted_N71784 <- (Image.getWidth image)
            scan <- jpure ((jint ((jidiv (jint (((jint (y + (jidiv h 2)))) * hoisted_N71754)) height) * hoisted_N71784)))
            forM_ [0, 0 + (dx) .. width - 1] $ \x -> javaIteration (pure ()) $ do
                w <- jpure ((jmin (jint (width - x)) (dx)))
                hoisted_N71993 <- (Image.getWidth image)
                pixel <- jpure ((jindex pixels ((jint (scan + (jidiv (jint (((jint (x + (jidiv w 2)))) * hoisted_N71993)) width))))))
                when (((jiushr pixel 24)) == 0) $ do
                    throwIO JavaContinue
                hoisted_N72136 <- jpure ((jget (this).base.state))
                hoisted_N72157 <- (GDObject.x ((jget (source).gdObject)))
                hoisted_N72202 <- (GDObject.y ((jget (source).gdObject)))
                part <- (GDExtensionObjectList.create factory hoisted_N72136 (jint (hoisted_N72157 + x)) (jint (hoisted_N72202 + y)) (jget ((jget (source).gdObject)).gdLayerName))
                Control.Monad.void (GDObject.updateSize ((jget (part).gdObject)) w h)
                Control.Monad.void (GDGameLayer.updateSize part)
                jset (part).worldImage (surface)
                hoisted_N72429 <- jpure ((jget (part).gdObject))
                assignedValue <- (GDUtil.createTint ((jget (this).base.util)) pixel)
                jset (hoisted_N72429).basicColor (assignedValue)
                Control.Monad.void (GDGameLayer.setBasicColor part (jget ((jget (part).gdObject)).basicColor))
                Control.Monad.void (BasicArrayList.add ((jget (part).linkedGDGameLayerList)) source)
                Control.Monad.void (BasicArrayList.add ((jget (source).linkedGDGameLayerList)) part)
                Control.Monad.void (GDInstruction.pick this picked part)
                jset created (True)
        jpure ((jget created))


withNamedObject :: (JavaObjectClass this_) => this_ -> String -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withNamedObject object_ a1 a2 = jmethod object_ "withNamedObject" (\() -> (withNamedObject_impl (javaCast object_ :: GDInstruction))) () a1 a2

withNamedObject_super :: (JavaObjectClass this_) => this_ -> String -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withNamedObject_super object_ a1 a2 = (withNamedObject_impl (javaCast object_ :: GDInstruction)) a1 a2

withNamedObject_impl :: GDInstruction -> String -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withNamedObject_impl this !name binding = do
        Control.Monad.void (HashMap.put ((jget (this).namedObjects)) name binding)
        jpure (this)


withMaskAnchor :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (GDInstruction)
withMaskAnchor object_ a1 a2 = jmethod object_ "withMaskAnchor" (\() -> (withMaskAnchor_impl (javaCast object_ :: GDInstruction))) () a1 a2

withMaskAnchor_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (GDInstruction)
withMaskAnchor_super object_ a1 a2 = (withMaskAnchor_impl (javaCast object_ :: GDInstruction)) a1 a2

withMaskAnchor_impl :: GDInstruction -> Double -> Double -> IO (GDInstruction)
withMaskAnchor_impl this !x !y = do
        jset (this).maskAnchorX (x)
        jset (this).maskAnchorY (y)
        jpure (this)


withCreateSource :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (GDInstruction)
withCreateSource object_ a1 = jmethod object_ "withCreateSource" (\() -> (withCreateSource_impl (javaCast object_ :: GDInstruction))) () a1

withCreateSource_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (GDInstruction)
withCreateSource_super object_ a1 = (withCreateSource_impl (javaCast object_ :: GDInstruction)) a1

withCreateSource_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (GDInstruction)
withCreateSource_impl this context = do
        jset (this).createSource (context)
        jpure (this)


withCollisionActionContext :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> IO (GDInstruction)
withCollisionActionContext object_ a1 a2 = jmethod object_ "withCollisionActionContext" (\() -> (withCollisionActionContext_impl (javaCast object_ :: GDInstruction))) () a1 a2

withCollisionActionContext_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> IO (GDInstruction)
withCollisionActionContext_super object_ a1 a2 = (withCollisionActionContext_impl (javaCast object_ :: GDInstruction)) a1 a2

withCollisionActionContext_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> IO (GDInstruction)
withCollisionActionContext_impl this context !secondOffset = do
        jset (this).collisionContext (context)
        jset (this).collisionActionOffset (secondOffset)
        jpure (this)


withCollisionTargets :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (GDInstruction)
withCollisionTargets object_ a1 a2 = jmethod object_ "withCollisionTargets" (\() -> (withCollisionTargets_impl (javaCast object_ :: GDInstruction))) () a1 a2

withCollisionTargets_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (GDInstruction)
withCollisionTargets_super object_ a1 a2 = (withCollisionTargets_impl (javaCast object_ :: GDInstruction)) a1 a2

withCollisionTargets_impl :: GDInstruction -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (GDInstruction)
withCollisionTargets_impl this !node context = do
        jset (this).targetCollision (node)
        jset (this).collisionContext (context)
        jpure (this)


withChoices :: (JavaObjectClass this_) => this_ -> String -> JavaArray (Int) -> IO (GDInstruction)
withChoices object_ a1 a2 = jmethod object_ "withChoices" (\() -> (withChoices_impl (javaCast object_ :: GDInstruction))) () a1 a2

withChoices_super :: (JavaObjectClass this_) => this_ -> String -> JavaArray (Int) -> IO (GDInstruction)
withChoices_super object_ a1 a2 = (withChoices_impl (javaCast object_ :: GDInstruction)) a1 a2

withChoices_impl :: GDInstruction -> String -> JavaArray (Int) -> IO (GDInstruction)
withChoices_impl this !name bounds = do
        jset (this).choiceName (jforceString (name))
        jset (this).choiceBounds (bounds)
        jpure (this)


withDrawingStyle :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withDrawingStyle object_ = jmethod object_ "withDrawingStyle" (\() -> (withDrawingStyle_impl (javaCast object_ :: GDInstruction))) ()

withDrawingStyle_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withDrawingStyle_super object_ = (withDrawingStyle_impl (javaCast object_ :: GDInstruction))

withDrawingStyle_impl :: GDInstruction -> IO (GDInstruction)
withDrawingStyle_impl this = do
        jset (this).drawingStyle (True)
        jpure (this)


withSelectionBox :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> Int -> IO (GDInstruction)
withSelectionBox object_ a1 a2 = jmethod object_ "withSelectionBox" (\() -> (withSelectionBox_impl (javaCast object_ :: GDInstruction))) () a1 a2

withSelectionBox_super :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> Int -> IO (GDInstruction)
withSelectionBox_super object_ a1 a2 = (withSelectionBox_impl (javaCast object_ :: GDInstruction)) a1 a2

withSelectionBox_impl :: GDInstruction -> GDExtensionObjectList.GDExtensionObjectList -> Int -> IO (GDInstruction)
withSelectionBox_impl this binding !color = do
        jset (this).selectionBoxes ((jarrayFromList [binding]))
        jset (this).boxColor (color)
        jpure (this)


-- throws Exception
gridCell :: (JavaObjectClass this_) => this_ -> IO (Bool)
gridCell object_ = jmethod object_ "gridCell" (\() -> (gridCell_impl (javaCast object_ :: GDInstruction))) ()

gridCell_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
gridCell_super object_ = (gridCell_impl (javaCast object_ :: GDInstruction))

gridCell_impl :: GDInstruction -> IO (Bool)
gridCell_impl this = do
    javaCatchReturn $ do
        snap <- jpure (((jget (this).type_) == "TileMapTools::SnapOnTile"))
        remove <- jpure (((jget (this).type_) == "TileMapTools::RemoveTileAtObject"))
        cursorIndex <- jpure ((if (snap || remove) then 1 else 3))
        hoisted_N74757 <- (GDInstruction.p this cursorIndex)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N74757) (jget (this).base.selection))
        maps <- (ArrayList.new_)
        hoisted_N74881 <- (GDInstruction.p this (jint (cursorIndex + 1)))
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N74881) maps)
        (ArrayList.isEmpty maps) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (ArrayList.isEmpty ((jget (this).base.selection))))) $ do
            javaReturn (False :: Bool)
        hoisted_N75022 <- (ArrayList.get maps 0)
        map <- jpure ((javaCast hoisted_N75022 :: GDGameLayer.GDGameLayer))
        cursor <- (GDInstructionOperands.sourceLayer this (jget (this).base.selection))
        cell <- (GDMutableGrid.at ((jget (map).grid)) map cursor)
        if snap then do
            Control.Monad.void (GDMutableGrid.snap ((jget (map).grid)) map cursor cell)
        else if remove then do
            Control.Monad.void (GDMutableGrid.set ((jget (map).grid)) map cell (Prelude.negate 1))
        else if ((jget (this).type_) == "TileMapTools::TileIdAtObject") then do
            hoisted_N75436 <- jpure ((jget (this).inverted))
            javaReturn ((hoisted_N75436 /= (((cell >= 0) && (jio (GDInstruction.matches this (Prelude.fromIntegral (jio (GDMutableGrid.id ((jget (map).grid)) cell))) 1))))) :: Bool)
        else do
            hoisted_N75361 <- (GDMutableGrid.id ((jget (map).grid)) cell)
            hoisted_N75344 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral hoisted_N75361) 1)
            Control.Monad.void (GDMutableGrid.set ((jget (map).grid)) map cell (jd2i hoisted_N75344))
        jpure (True)


withMotionSetting :: (JavaObjectClass this_) => this_ -> Double -> IO (GDInstruction)
withMotionSetting object_ a1 = jmethod object_ "withMotionSetting" (\() -> (withMotionSetting_impl (javaCast object_ :: GDInstruction))) () a1

withMotionSetting_super :: (JavaObjectClass this_) => this_ -> Double -> IO (GDInstruction)
withMotionSetting_super object_ a1 = (withMotionSetting_impl (javaCast object_ :: GDInstruction)) a1

withMotionSetting_impl :: GDInstruction -> Double -> IO (GDInstruction)
withMotionSetting_impl this !initial = do
        jset (this).initialMotionSetting (initial)
        jpure (this)


withRoomView :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withRoomView object_ = jmethod object_ "withRoomView" (\() -> (withRoomView_impl (javaCast object_ :: GDInstruction))) ()

withRoomView_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withRoomView_super object_ = (withRoomView_impl (javaCast object_ :: GDInstruction))

withRoomView_impl :: GDInstruction -> IO (GDInstruction)
withRoomView_impl this = do
        jset (this).roomView (True)
        jpure (this)


withFloodTiles :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withFloodTiles object_ a1 = jmethod object_ "withFloodTiles" (\() -> (withFloodTiles_impl (javaCast object_ :: GDInstruction))) () a1

withFloodTiles_super :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withFloodTiles_super object_ a1 = (withFloodTiles_impl (javaCast object_ :: GDInstruction)) a1

withFloodTiles_impl :: GDInstruction -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withFloodTiles_impl this tiles = do
        jset (this).floodTiles ((jarrayFromList [tiles]))
        jpure (this)


withBubbleText :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> String -> IO (GDInstruction)
withBubbleText object_ a1 a2 = jmethod object_ "withBubbleText" (\() -> (withBubbleText_impl (javaCast object_ :: GDInstruction))) () a1 a2

withBubbleText_super :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> String -> IO (GDInstruction)
withBubbleText_super object_ a1 a2 = (withBubbleText_impl (javaCast object_ :: GDInstruction)) a1 a2

withBubbleText_impl :: GDInstruction -> GDExtensionObjectList.GDExtensionObjectList -> String -> IO (GDInstruction)
withBubbleText_impl this binding !initial = do
        count <- jpure ((jlength (jget (this).bubbleText)))
        labels <- jpure ((jnewArray ((jint (count + 1))) javaNull))
        initialValues <- jpure ((jnewArray ((jint (count + 1))) javaNull))
        Control.Monad.void (jarraycopy (jget (this).bubbleText) 0 labels 0 count)
        Control.Monad.void (jarraycopy (jget (this).bubbleInitial) 0 initialValues 0 count)
        jsetIndex labels (count) (binding)
        jsetIndex initialValues (count) (jforceString (initial))
        jset (this).bubbleText (labels)
        jset (this).bubbleInitial (initialValues)
        jpure (this)


withBubbleColor :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDInstruction)
withBubbleColor object_ a1 a2 = jmethod object_ "withBubbleColor" (\() -> (withBubbleColor_impl (javaCast object_ :: GDInstruction))) () a1 a2

withBubbleColor_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDInstruction)
withBubbleColor_super object_ a1 a2 = (withBubbleColor_impl (javaCast object_ :: GDInstruction)) a1 a2

withBubbleColor_impl :: GDInstruction -> String -> String -> IO (GDInstruction)
withBubbleColor_impl this !background !tag = do
        assignedValue <- (GDChatBubble.new_2 background tag)
        jset (this).bubble (assignedValue)
        jpure (this)


-- throws Exception
bubbleString :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
bubbleString object_ a1 = jmethod object_ "bubbleString" (\() -> (bubbleString_impl (javaCast object_ :: GDInstruction))) () a1

bubbleString_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
bubbleString_super object_ a1 = (bubbleString_impl (javaCast object_ :: GDInstruction)) a1

bubbleString_impl :: GDInstruction -> Int -> IO (String)
bubbleString_impl this !index = do
    javaCatchReturn $ do
        when (index >= (jlength (jget (this).bubbleText))) $ do
            javaReturn ("")
        label <- jpure ((jindex ((jget (this).bubbleText)) (index)))
        (BasicArrayList.size ((jget (label).instances))) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            hoisted_N77310 <- jpure ((jget (this).base.state))
            hoisted_N77336 <- (GDInstruction.s this 5)
            layer <- (GDExtensionObjectList.create label hoisted_N77310 0 0 (hoisted_N77336))
            Control.Monad.void (GDGameLayer.setText layer (jindex ((jget (this).bubbleInitial)) (index)))
        hoisted_N77459 <- (BasicArrayList.get ((jget (label).instances)) 0)
        layer <- jpure ((javaCast hoisted_N77459 :: GDGameLayer.GDGameLayer))
        if (index == 0) then do
            jset (layer).chatBubble ((jget (this).bubble))
        else do
            Control.Monad.void (GDChatBubble.nameLayer ((jget (this).bubble)) layer)
            Control.Monad.void (GDObject.setX ((jget (layer).gdObject)) (jint ((jint (Prelude.negate (jget ((jget (layer).gdObject)).width))) - 32)))
            Control.Monad.void (GDGameLayer.updatePosition layer)
        (GDGameLayer.text layer)


withSatellite :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withSatellite object_ a1 = jmethod object_ "withSatellite" (\() -> (withSatellite_impl (javaCast object_ :: GDInstruction))) () a1

withSatellite_super :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withSatellite_super object_ a1 = (withSatellite_impl (javaCast object_ :: GDInstruction)) a1

withSatellite_impl :: GDInstruction -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withSatellite_impl this binding = do
        Control.Monad.void (ArrayList.add ((jget (this).creationBindings)) binding)
        jpure (this)


withOrbit :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (GDInstruction)
withOrbit object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "withOrbit" (\() -> (withOrbit_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3 a4 a5 a6 a7 a8

withOrbit_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (GDInstruction)
withOrbit_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (withOrbit_impl (javaCast object_ :: GDInstruction)) a1 a2 a3 a4 a5 a6 a7 a8

withOrbit_impl :: GDInstruction -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (GDInstruction)
withOrbit_impl this !quantity !speed !radiusX !radiusY !spin !offset !depth !fillGap = do
        defaults <- (Orbit.new_)
        jset (defaults).quantity (quantity)
        jset (defaults).speed (speed)
        jset (defaults).radiusX (radiusX)
        jset (defaults).radiusY (radiusY)
        jset (defaults).spin (spin)
        jset (defaults).angle (offset)
        jset (defaults).depth ((jd2i depth))
        jset (defaults).fillGap (fillGap)
        jset (this).orbitDefaults (defaults)
        jpure (this)


-- throws Exception
orbit :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
orbit object_ a1 = jmethod object_ "orbit" (\() -> (orbit_impl (javaCast object_ :: GDInstruction))) () a1

orbit_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
orbit_super object_ a1 = (orbit_impl (javaCast object_ :: GDInstruction)) a1

orbit_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> IO (())
orbit_impl this layer = do
        (WeakHashMap.containsKey ((jget ((jget (this).base.state)).orbits)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N78655 <- jpure ((jget (this).base.state))
            hoisted_N78684 <- (HashMap.new_)
            Control.Monad.void (WeakHashMap.put ((jget (hoisted_N78655).orbits)) layer (hoisted_N78684))
        hoisted_N78751 <- (WeakHashMap.get ((jget ((jget (this).base.state)).orbits)) layer)
        behaviors <- jpure ((javaCast hoisted_N78751 :: HashMap.HashMap))
        name <- (GDInstruction.p this 1)
        (HashMap.containsKey behaviors name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            defaults <- jpure ((jget (this).orbitDefaults))
            initial <- (Orbit.new_)
            jset (initial).quantity ((jget (defaults).quantity))
            jset (initial).speed ((jget (defaults).speed))
            jset (initial).radiusX ((jget (defaults).radiusX))
            jset (initial).radiusY ((jget (defaults).radiusY))
            jset (initial).spin ((jget (defaults).spin))
            jset (initial).angle ((jget (defaults).angle))
            jset (initial).depth ((jget (defaults).depth))
            jset (initial).fillGap ((jget (defaults).fillGap))
            Control.Monad.void (HashMap.put behaviors name initial)
        hoisted_N79525 <- (HashMap.get behaviors name)
        orbit <- jpure ((javaCast hoisted_N79525 :: Orbit.Orbit))
        case (Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)) of
            switchValue | switchValue == "SetRadiusX" -> do
                assignedValue <- (GDInstruction.adjusted_j2 this (jget (orbit).radiusX) 2)
                jset (orbit).radiusX (assignedValue)
                pure ()
            switchValue | switchValue == "SetRadiusY" -> do
                assignedValue <- (GDInstruction.adjusted_j2 this (jget (orbit).radiusY) 2)
                jset (orbit).radiusY (assignedValue)
                pure ()
            switchValue | switchValue == "SetQuantity" -> do
                assignedValue <- (GDInstruction.adjusted_j2 this (jget (orbit).quantity) 2)
                jset (orbit).quantity (assignedValue)
                pure ()
            switchValue | switchValue == "SetOrbitAngularSpeed" -> do
                assignedValue <- (GDInstruction.adjusted_j2 this (jget (orbit).speed) 2)
                jset (orbit).speed (assignedValue)
                pure ()
            switchValue | switchValue == "SetSpiningSpeed" -> do
                assignedValue <- (GDInstruction.adjusted_j2 this (jget (orbit).spin) 2)
                jset (orbit).spin (assignedValue)
                pure ()
            switchValue | switchValue == "AnimateOrbitingObjects" -> do
                (ArrayList.isEmpty ((jget (this).creationBindings))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    hoisted_N80226 <- jpure ((jget (this).base.state))
                    hoisted_N80254 <- (ArrayList.get ((jget (this).creationBindings)) 0)
                    hoisted_N80293 <- (GDUtil.timeDelta ((jget (this).base.util)))
                    Control.Monad.void (Orbit.animate orbit hoisted_N80226 layer (javaCast hoisted_N80254 :: GDExtensionObjectList.GDExtensionObjectList) (hoisted_N80293))
                pure ()
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" (jget (this).type_)))
        pure ()


withJoystick :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withJoystick object_ a1 = jmethod object_ "withJoystick" (\() -> (withJoystick_impl (javaCast object_ :: GDInstruction))) () a1

withJoystick_super :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withJoystick_super object_ a1 = (withJoystick_impl (javaCast object_ :: GDInstruction)) a1

withJoystick_impl :: GDInstruction -> GDExtensionObjectList.GDExtensionObjectList -> IO (GDInstruction)
withJoystick_impl this binding = do
        Control.Monad.void (ArrayList.add ((jget (this).creationBindings)) binding)
        jpure (this)


withPoint :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDInstruction)
withPoint object_ a1 a2 = jmethod object_ "withPoint" (\() -> (withPoint_impl (javaCast object_ :: GDInstruction))) () a1 a2

withPoint_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDInstruction)
withPoint_super object_ a1 a2 = (withPoint_impl (javaCast object_ :: GDInstruction)) a1 a2

withPoint_impl :: GDInstruction -> Int -> Int -> IO (GDInstruction)
withPoint_impl this !x !y = do
        jset (this).base.pointOffsetX (x)
        jset (this).base.pointOffsetY (y)
        jpure (this)


withInstanceFilters :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> IO (GDInstruction)
withInstanceFilters object_ a1 a2 = jmethod object_ "withInstanceFilters" (\() -> (withInstanceFilters_impl (javaCast object_ :: GDInstruction))) () a1 a2

withInstanceFilters_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> IO (GDInstruction)
withInstanceFilters_super object_ a1 a2 = (withInstanceFilters_impl (javaCast object_ :: GDInstruction)) a1 a2

withInstanceFilters_impl :: GDInstruction -> Int -> JavaArray (Int) -> IO (GDInstruction)
withInstanceFilters_impl this !outputNode inputs = do
        when (outputNode >= 0) $ do
            jset (this).resultNode (outputNode)
        if ((jlength (jget (this).base.instanceFilters)) == 0) then do
            jset (this).base.instanceFilters (inputs)
        else when ((jlength inputs) > 0) $ do
            combined <- jpure ((jnewArray ((jint ((jlength (jget (this).base.instanceFilters)) + (jlength inputs)))) 0 :: JavaArray (Int)))
            Control.Monad.void (jarraycopy (jget (this).base.instanceFilters) 0 combined 0 (jlength (jget (this).base.instanceFilters)))
            Control.Monad.void (jarraycopy inputs 0 combined (jlength (jget (this).base.instanceFilters)) (jlength inputs))
            jset (this).base.instanceFilters (combined)
        jpure (this)


withPositionFilter :: (JavaObjectClass this_) => this_ -> String -> Bool -> String -> String -> Bool -> IO (GDInstruction)
withPositionFilter object_ a1 a2 a3 a4 a5 = jmethod object_ "withPositionFilter" (\() -> (withPositionFilter_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3 a4 a5

withPositionFilter_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> String -> String -> Bool -> IO (GDInstruction)
withPositionFilter_super object_ a1 a2 a3 a4 a5 = (withPositionFilter_impl (javaCast object_ :: GDInstruction)) a1 a2 a3 a4 a5

withPositionFilter_impl :: GDInstruction -> String -> Bool -> String -> String -> Bool -> IO (GDInstruction)
withPositionFilter_impl this !target !horizontal !op !threshold !inverted = do
        Control.Monad.void (GDInstructionOperands.addPositionFilter this target horizontal op threshold inverted)
        jpure (this)


parameterCount :: (JavaObjectClass this_) => this_ -> IO (Int)
parameterCount object_ = jmethod object_ "parameterCount" (\() -> (parameterCount_impl (javaCast object_ :: GDInstruction))) ()

parameterCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
parameterCount_super object_ = (parameterCount_impl (javaCast object_ :: GDInstruction))

parameterCount_impl :: GDInstruction -> IO (Int)
parameterCount_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength (jget (this).parameters))) :: Int32) :: Int))


p :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
p object_ a1 = jmethod object_ "p" (\() -> (p_impl (javaCast object_ :: GDInstruction))) () a1

p_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
p_super object_ a1 = (p_impl (javaCast object_ :: GDInstruction)) a1

p_impl :: GDInstruction -> Int -> IO (String)
p_impl this !index = do
    javaCatchReturn $ do
        value <- jpure ((if (index < (jlength (jget (this).parameters))) then (jindex ((jget (this).parameters)) (index)) else ""))
        when ((Prelude.null value) && (index < (jlength (jget (this).behaviorDefaults)))) $ do
            javaReturn ((jindex ((jget (this).behaviorDefaults)) (index)))
        jpure (value)


-- throws Exception
n :: (JavaObjectClass this_) => this_ -> Int -> IO (Double)
n object_ a1 = jmethod object_ "n" (\() -> (n_impl (javaCast object_ :: GDInstruction))) () a1

n_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Double)
n_super object_ a1 = (n_impl (javaCast object_ :: GDInstruction)) a1

n_impl :: GDInstruction -> Int -> IO (Double)
n_impl this !index = do
        hoisted_N81909 <- (GDInstruction.p this index)
        (GDInstructionOperands.number this (hoisted_N81909))


-- throws Exception
s :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
s object_ a1 = jmethod object_ "s" (\() -> (s_impl (javaCast object_ :: GDInstruction))) () a1

s_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
s_super object_ a1 = (s_impl (javaCast object_ :: GDInstruction)) a1

s_impl :: GDInstruction -> Int -> IO (String)
s_impl this !index = do
    javaCatchReturn $ do
        expression <- (GDInstruction.p this index)
        when ((((Data.List.isPrefixOf "ObjectVarToJSON(" expression) || (Data.List.isPrefixOf "this.gdUtil.ObjectVarToJSON(" expression))) && (Data.List.isSuffixOf ")" expression)) $ do
            comma <- jpure ((jstringIndexOf expression ',' 0))
            when (comma > 0) $ do
                source <- (GDInstructionOperands.structurePath this (Prelude.take ((comma) - ((jint ((jstringIndexOf expression '(' 0) + 1)))) (Prelude.drop ((jint ((jstringIndexOf expression '(' 0) + 1))) expression)))
                path <- (GDInstructionOperands.structurePath this (Prelude.take (((jint ((Prelude.length expression) - 1))) - ((jint (comma + 1)))) (Prelude.drop ((jint (comma + 1))) expression)))
                layers <- (ArrayList.new_)
                Control.Monad.void (GDInstructionOperands.collect this source layers)
                (ArrayList.isEmpty layers) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn ("")
                hoisted_N82663 <- (GDInstructionOperands.sourceLayer this layers)
                anyType <- jpure ((jget (hoisted_N82663).gdObject))
                (GDInstructionVariables.has ((jget (this).base.variables)) anyType path) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    javaReturn ("")
                wrapper <- (JSONArray.new_)
                hoisted_N82872 <- (GDInstructionVariables.get ((jget (this).base.variables)) anyType path)
                hoisted_N82856 <- (GDInstruction.storageJson this (hoisted_N82872))
                Control.Monad.void (JSONArray.put_j1 wrapper (hoisted_N82856))
                encoded <- (JSONArray.toString_j0 wrapper)
                javaReturn ((Prelude.take (((jint ((Prelude.length encoded) - 1))) - (1)) (Prelude.drop (1) encoded)))
        when ((((Data.List.isPrefixOf "GlobalVarToJSON(" expression) || (Data.List.isPrefixOf "this.gdUtil.GlobalVarToJSON(" expression))) && (Data.List.isSuffixOf ")" expression)) $ do
            path <- (GDInstructionOperands.structurePath this (Prelude.take (((jint ((Prelude.length expression) - 1))) - ((jint ((jstringIndexOf expression '(' 0) + 1)))) (Prelude.drop ((jint ((jstringIndexOf expression '(' 0) + 1))) expression)))
            hoisted_N83334 <- jpure ((jget (this).base.game))
            hoisted_N83308 <- (GDInstructionVariables.has ((jget (this).base.variables)) hoisted_N83334 path)
            javaReturn ((if hoisted_N83308 then (jio (GDInstructionOperands.stringValue (jio (GDInstruction.storageJson this (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.game) path)))))) else ""))
        (GDInstructionOperands.text this expression)


-- throws Exception
executeAwaited :: (JavaObjectClass this_) => this_ -> JavaArray (GDNode.GDNode) -> IO (Bool)
executeAwaited object_ a1 = jmethod object_ "executeAwaited" (\() -> (executeAwaited_impl (javaCast object_ :: GDInstruction))) () a1

executeAwaited_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDNode.GDNode) -> IO (Bool)
executeAwaited_super object_ a1 = (executeAwaited_impl (javaCast object_ :: GDInstruction)) a1

executeAwaited_impl :: GDInstruction -> JavaArray (GDNode.GDNode) -> IO (Bool)
executeAwaited_impl this continuation = do
        hoisted_N83595 <- (GDInstruction.s this 0)
        hoisted_N83618 <- (GDInstruction.s this 1)
        hoisted_N83641 <- (GDInstruction.s this 2)
        hoisted_N83664 <- (GDInstruction.s this 3)
        hoisted_N83687 <- (GDInstruction.p this 4)
        hoisted_N83710 <- (GDInstruction.p this 5)
        Control.Monad.void (GDInstructionState.request ((jget (this).base.state)) (hoisted_N83595) (hoisted_N83618) (hoisted_N83641) (hoisted_N83664) (hoisted_N83687) (hoisted_N83710) continuation)
        jpure (True)


-- throws Exception
execute_j0 :: (JavaObjectClass this_) => this_ -> IO (Bool)
execute_j0 object_ = jmethod object_ "execute" (\() -> (execute_j0_impl (javaCast object_ :: GDInstruction))) ()

execute_j0_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
execute_j0_super object_ = (execute_j0_impl (javaCast object_ :: GDInstruction))

execute_j0_impl :: GDInstruction -> IO (Bool)
execute_j0_impl this = do
        (GDInstruction.execute_j2 this (Prelude.negate 1) (GDInstruction.nO_PICK))


-- throws Exception
executeIndex :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
executeIndex object_ a1 = jmethod object_ "executeIndex" (\() -> (executeIndex_impl (javaCast object_ :: GDInstruction))) () a1

executeIndex_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
executeIndex_super object_ a1 = (executeIndex_impl (javaCast object_ :: GDInstruction)) a1

executeIndex_impl :: GDInstruction -> Int -> IO (Bool)
executeIndex_impl this !index = do
        (GDInstruction.execute_j2 this index (GDInstruction.nO_PICK))


-- throws Exception
executePicked :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
executePicked object_ a1 = jmethod object_ "executePicked" (\() -> (executePicked_impl (javaCast object_ :: GDInstruction))) () a1

executePicked_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
executePicked_super object_ a1 = (executePicked_impl (javaCast object_ :: GDInstruction)) a1

executePicked_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
executePicked_impl this picked = do
        (GDInstruction.execute_j2 this (Prelude.negate 1) picked)


-- throws Exception
executeLinkSource :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> IO (Bool)
executeLinkSource object_ a1 a2 = jmethod object_ "executeLinkSource" (\() -> (executeLinkSource_impl (javaCast object_ :: GDInstruction))) () a1 a2

executeLinkSource_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> IO (Bool)
executeLinkSource_super object_ a1 a2 = (executeLinkSource_impl (javaCast object_ :: GDInstruction)) a1 a2

executeLinkSource_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> IO (Bool)
executeLinkSource_impl this picked !slot = do
    javaCatchReturn $ do
        when ((((slot < 0) || (slot >= (jlength picked))) || ((jindex picked (slot)) == javaNull)) || (jio (GDGameLayer.isDestroyed ((jindex picked (slot)))))) $ do
            javaReturn (False :: Bool)
        (GDInstruction.execute_j2 this (Prelude.negate 1) (jarrayFromList [(jindex picked (slot))]))


-- throws Exception
linkCreated :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
linkCreated object_ a1 a2 = jmethod object_ "linkCreated" (\() -> (linkCreated_impl (javaCast object_ :: GDInstruction))) () a1 a2

linkCreated_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
linkCreated_super object_ a1 a2 = (linkCreated_impl (javaCast object_ :: GDInstruction)) a1 a2

linkCreated_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
linkCreated_impl this created source = do
    javaCatchReturn $ do
        when ((((created == javaNull) || (source == javaNull)) || (jio (GDGameLayer.isDestroyed created))) || (jio (GDGameLayer.isDestroyed source))) $ do
            javaReturn (False :: Bool)
        Control.Monad.void (GDInstruction.link created source)
        jpure (True)


-- throws Exception
scaleCreatedText :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
scaleCreatedText object_ a1 = jmethod object_ "scaleCreatedText" (\() -> (scaleCreatedText_impl (javaCast object_ :: GDInstruction))) () a1

scaleCreatedText_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
scaleCreatedText_super object_ a1 = (scaleCreatedText_impl (javaCast object_ :: GDInstruction)) a1

scaleCreatedText_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
scaleCreatedText_impl this created = do
        jset (this).base.context (GDInstruction.nO_PICK)
        Control.Monad.void (ArrayList.clear ((jget (this).base.selection)))
        jpure (created) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \layer -> javaIteration (pure ()) $ do
            when (((jget layer) /= javaNull) && (Prelude.not (jio (GDGameLayer.isDestroyed ((jget layer)))))) $ do
                Control.Monad.void (ArrayList.add ((jget (this).base.selection)) (jget layer))
        jset (this).base.selected (0)
        fix $ \loop -> pure () >>= \() -> when ((jget (this).base.selected) < (jio (ArrayList.size ((jget (this).base.selection))))) $ javaIteration (do { jset (this).base.selected (jint ((jget (this).base.selected) + 1)); loop }) $ do
            hoisted_N84982 <- (ArrayList.get ((jget (this).base.selection)) (jget (this).base.selected))
            Control.Monad.void (GDInstruction.change this (javaCast hoisted_N84982 :: GDGameLayer.GDGameLayer))
        hoisted_N85144 <- (ArrayList.isEmpty ((jget (this).base.selection)))
        jpure ((Prelude.not hoisted_N85144))


-- throws Exception
executeExtension :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> JavaArray (Any.Any) -> JavaArray (Int) -> JavaArray (Int64) -> JavaArray (Float) -> IO (Bool)
executeExtension object_ a1 a2 a3 a4 a5 = jmethod object_ "executeExtension" (\() -> (executeExtension_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3 a4 a5

executeExtension_super :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> JavaArray (Any.Any) -> JavaArray (Int) -> JavaArray (Int64) -> JavaArray (Float) -> IO (Bool)
executeExtension_super object_ a1 a2 a3 a4 a5 = (executeExtension_impl (javaCast object_ :: GDInstruction)) a1 a2 a3 a4 a5

executeExtension_impl :: GDInstruction -> JavaArray (String) -> JavaArray (Any.Any) -> JavaArray (Int) -> JavaArray (Int64) -> JavaArray (Float) -> IO (Bool)
executeExtension_impl this names objects ints longs floats = do
    javaCatchReturn $ do
        Control.Monad.void (HashMap.clear ((jget (this).base.arguments)))
        hoisted_N85300 <- jpure ((jlength names))
        first <- jpure ((if ((hoisted_N85300 > 0) && (Prelude.null (jindex names (0)))) then 1 else 0))
        when ((jget (this).type_) == "BuiltinAsync::ResolveAsyncEventsFunction") $ do
            when ((((first == 1) && (objects /= javaNull)) && ((jlength objects) > 0)) && (javaInstanceOf (jindex objects (0)) "Runnable")) $ do
                Control.Monad.void (Runnable.run (((javaCast (jindex objects (0)) :: Runnable.Runnable))))
            javaReturn (True :: Bool)
        forM_ [first .. (jlength names) - 1] $ \i -> javaIteration (pure ()) $ do
            if (((objects /= javaNull) && (i < (jlength objects))) && ((jindex objects (i)) /= javaNull)) then do
                argument <- jpure ((jindex objects (i)))
                if (((jget (this).type_) == "CopyArgumentToVariable2") && (jio (Class.isArray ((jio (jobjectGetClass argument)))))) then do
                    length <- (Array.getLength argument)
                    hoisted_N86538 <- (Class.getComponentType ((jio (jobjectGetClass argument))))
                    copy <- (Array.newInstance (hoisted_N86538) length)
                    Control.Monad.void (jarraycopy argument 0 copy 0 length)
                    Control.Monad.void (HashMap.put ((jget (this).base.arguments)) (jindex names (i)) copy)
                else do
                    Control.Monad.void (HashMap.put ((jget (this).base.arguments)) (jindex names (i)) argument)
            else if ((ints /= javaNull) && (i < (jlength ints))) then do
                hoisted_N86158 <- jpure ((jindex names (i)))
                Control.Monad.void (HashMap.put ((jget (this).base.arguments)) (hoisted_N86158) ((jindex ints (i))))
            else if ((floats /= javaNull) && (i < (jlength floats))) then do
                hoisted_N86056 <- jpure ((jindex names (i)))
                Control.Monad.void (HashMap.put ((jget (this).base.arguments)) (hoisted_N86056) (Prelude.realToFrac (jindex floats (i)) :: Float))
            else when ((longs /= javaNull) && (i < (jlength longs))) $ do
                hoisted_N85954 <- jpure ((jindex names (i)))
                Control.Monad.void (HashMap.put ((jget (this).base.arguments)) (hoisted_N85954) (Prelude.fromIntegral (jindex longs (i)) :: Int64))
        (GDInstruction.execute_j0 this)


-- throws Exception
storagePicked :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
storagePicked object_ a1 a2 = jmethod object_ "storagePicked" (\() -> (storagePicked_impl (javaCast object_ :: GDInstruction))) () (jtoObject a1) a2

storagePicked_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
storagePicked_super object_ a1 a2 = (storagePicked_impl (javaCast object_ :: GDInstruction)) (jtoObject a1) a2

storagePicked_impl :: GDInstruction -> JavaObject -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
storagePicked_impl this clientObject_ layers = do
    let client = jtoObject clientObject_
    javaCatchReturn $ do
        jset (this).base.context (layers)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            jset (this).base.context (GDInstruction.nO_PICK)
            ) $ do
            javaReturn =<< (GDInstruction.storage this (javaCast client :: AbeClientInformationInterface.AbeClientInformationInterface))


-- throws Exception
storageExists :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Bool)
storageExists object_ a1 = jmethod object_ "storageExists" (\() -> (storageExists_impl (javaCast object_ :: GDInstruction))) () (jtoObject a1)

storageExists_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Bool)
storageExists_super object_ a1 = (storageExists_impl (javaCast object_ :: GDInstruction)) (jtoObject a1)

storageExists_impl :: GDInstruction -> JavaObject -> IO (Bool)
storageExists_impl this clientObject_ = do
        let client = jtoObject clientObject_
        (GDInstruction.storagePicked this client (GDInstruction.nO_PICK))


withSavedVariable :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (GDInstruction)
withSavedVariable object_ a1 a2 = jmethod object_ "withSavedVariable" (\() -> (withSavedVariable_impl (javaCast object_ :: GDInstruction))) () a1 a2

withSavedVariable_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (GDInstruction)
withSavedVariable_super object_ a1 a2 = (withSavedVariable_impl (javaCast object_ :: GDInstruction)) a1 a2

withSavedVariable_impl :: GDInstruction -> String -> Bool -> IO (GDInstruction)
withSavedVariable_impl this !name !global = do
        readIORef (this).saveBindings >>= \javaGuardValue_ -> when (javaGuardValue_ == GDInstruction.nO_SAVE_BINDINGS) $ do
            assignedValue <- (Definition.new_)
            jset (this).saveBindings (assignedValue)
        Control.Monad.void (Definition.variable ((jget (this).saveBindings)) name global)
        jpure (this)


withSavedSprite :: (JavaObjectClass this_) => this_ -> String -> GDExtensionObjectList.GDExtensionObjectList -> Bool -> String -> IO (GDInstruction)
withSavedSprite object_ a1 a2 a3 a4 = jmethod object_ "withSavedSprite" (\() -> (withSavedSprite_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3 a4

withSavedSprite_super :: (JavaObjectClass this_) => this_ -> String -> GDExtensionObjectList.GDExtensionObjectList -> Bool -> String -> IO (GDInstruction)
withSavedSprite_super object_ a1 a2 a3 a4 = (withSavedSprite_impl (javaCast object_ :: GDInstruction)) a1 a2 a3 a4

withSavedSprite_impl :: GDInstruction -> String -> GDExtensionObjectList.GDExtensionObjectList -> Bool -> String -> IO (GDInstruction)
withSavedSprite_impl this !name factory !standard !profiles = do
        readIORef (this).saveBindings >>= \javaGuardValue_ -> when (javaGuardValue_ == GDInstruction.nO_SAVE_BINDINGS) $ do
            assignedValue <- (Definition.new_)
            jset (this).saveBindings (assignedValue)
        Control.Monad.void (Definition.anyType ((jget (this).saveBindings)) name factory standard profiles)
        jpure (this)


-- throws Exception
storage :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (Bool)
storage object_ a1 = jmethod object_ "storage" (\() -> (storage_impl (javaCast object_ :: GDInstruction))) () a1

storage_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (Bool)
storage_super object_ a1 = (storage_impl (javaCast object_ :: GDInstruction)) a1

storage_impl :: GDInstruction -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (Bool)
storage_impl this client = do
    javaCatchReturn $ do
        when (("SaveState::CreateGameSaveStateInStorage" == (jget (this).type_)) || ("SaveState::RestoreGameSaveStateFromStorage" == (jget (this).type_))) $ do
            hoisted_N88116 <- jpure ((jget (this).base.state))
            hoisted_N88135 <- jpure ((jget (this).base.state))
            hoisted_N88151 <- jpure ((jget (this).base.scene))
            hoisted_N88167 <- jpure ((jget (this).base.game))
            hoisted_N88183 <- jpure ((jget (this).saveBindings))
            hoisted_N88198 <- (GDInstruction.s this 1)
            hoisted_N88221 <- (GDInstruction.s this 2)
            Control.Monad.void (GDSceneSave.run ((jget (hoisted_N88116).saves)) hoisted_N88135 hoisted_N88151 hoisted_N88167 hoisted_N88183 (hoisted_N88198) (hoisted_N88221) ("SaveState::CreateGameSaveStateInStorage" == (jget (this).type_)) client)
            javaReturn (True :: Bool)
        when ("DeleteFichier" == (jget (this).type_)) $ do
            hoisted_N88373 <- (GDInstruction.s this 0)
            Control.Monad.void (GDInstructionState.deleteStorage ((jget (this).base.state)) (hoisted_N88373) client)
            javaReturn (True :: Bool)
        cache <- jpure (((jget (this).type_) == "LoadFile"))
        hoisted_N88530 <- (GDInstruction.s this 0)
        record <- (GDInstructionState.load ((jget (this).base.state)) (hoisted_N88530) client cache)
        when ("GroupExists" == (jget (this).type_)) $ do
            current <- newIORef =<< jpure (record)
            key <- newIORef =<< (GDInstruction.s this 1)
            fix $ \loop -> pure () >>= \() -> (JSONObject.has ((jget current)) (jget key)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ javaIteration (loop) $ do
                split <- jpure ((jstringIndexOf (jget key) '/' 0))
                when (split < 0) $ do
                    javaReturn (False :: Bool)
                group <- jpure ((Prelude.take ((split) - (0)) (Prelude.drop (0) (jget key))))
                when ((Prelude.not (jio (JSONObject.has ((jget current)) group))) || (Prelude.not ((javaInstanceOf (jio (JSONObject.get ((jget current)) group)) "JSONObject")))) $ do
                    javaReturn (False :: Bool)
                assignedValue <- (JSONObject.getJSONObject ((jget current)) group)
                jset current (assignedValue)
                jset key (jforceString ((Prelude.drop (jint (split + 1)) (jget key))))
            javaReturn (True :: Bool)
        when ("EcrireFichierExp" == (jget (this).type_)) $ do
            hoisted_N89257 <- (GDInstruction.s this 0)
            hoisted_N89290 <- (GDInstruction.s this 1)
            hoisted_N89324 <- (GDInstruction.n this 2)
            Control.Monad.void (GDInstructionState.storeValue ((jget (this).base.state)) (hoisted_N89257) record (hoisted_N89290) (Prelude.realToFrac (hoisted_N89324) :: Double) client)
            javaReturn (True :: Bool)
        when ("EcrireFichierTxt" == (jget (this).type_)) $ do
            text <- (GDInstruction.p this 2)
            serialized <- newIORef =<< jpure ("")
            if ((((Data.List.isPrefixOf "ToJSON(" text) || (Data.List.isPrefixOf "this.gdUtil.ToJSON(" text))) && (Data.List.isSuffixOf ")" text)) then do
                path <- (GDInstructionOperands.structurePath this (Prelude.take (((jint ((Prelude.length text) - 1))) - ((jint ((jstringIndexOf text '(' 0) + 1)))) (Prelude.drop ((jint ((jstringIndexOf text '(' 0) + 1))) text)))
                hoisted_N89878 <- (GDInstructionOperands.owner this path)
                hoisted_N89851 <- (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N89878) path)
                assignedValue <- (Any.toString ((jio (GDInstruction.storageJson this (hoisted_N89851)))))
                jset serialized (assignedValue)
            else do
                assignedValue <- (GDInstruction.s this 2)
                jset serialized (assignedValue)
            hoisted_N89954 <- (GDInstruction.s this 0)
            hoisted_N89987 <- (GDInstruction.s this 1)
            Control.Monad.void (GDInstructionState.storeValue ((jget (this).base.state)) (hoisted_N89954) record (hoisted_N89987) (jget serialized) client)
            javaReturn (True :: Bool)
        jpure ((cache || (jio (GDInstruction.readNumber this record (jio (GDInstruction.s this 1))))))


-- throws Exception
storageJson :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
storageJson object_ a1 = jmethod object_ "storageJson" (\() -> (storageJson_impl (javaCast object_ :: GDInstruction))) () (jtoObject a1)

storageJson_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
storageJson_super object_ a1 = (storageJson_impl (javaCast object_ :: GDInstruction)) (jtoObject a1)

storageJson_impl :: GDInstruction -> JavaObject -> IO (Any.Any)
storageJson_impl this valueObject_ = do
    let value = jtoObject valueObject_
    javaCatchReturn $ do
        when (value == javaNull) $ do
            javaReturn ((jtoObject (0)))
        when (javaInstanceOf value "Map") $ do
            fields <- (JSONObject.new_)
            (Map.entrySet (((javaCast value :: Map.Map)))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Entry.Entry) >>= \entry -> javaIteration (pure ()) $ do
                hoisted_N90381 <- (Entry.getValue ((jget entry)))
                hoisted_N90365 <- (GDInstruction.storageJson this (hoisted_N90381))
                Control.Monad.void (JSONObject.put fields (javaObjectToString (jio (Entry.getKey ((jget entry))))) (hoisted_N90365))
            javaReturn ((jtoObject fields))
        (Class.isArray ((jio (jobjectGetClass value)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            items <- (JSONArray.new_)
            forM_ [0 .. (jio (Array.getLength value)) - 1] $ \index -> javaIteration (pure ()) $ do
                hoisted_N90653 <- (Array.get value index)
                hoisted_N90637 <- (GDInstruction.storageJson this (hoisted_N90653))
                Control.Monad.void (JSONArray.put_j1 items (hoisted_N90637))
            javaReturn ((jtoObject items))
        when (javaInstanceOf value "GDStructure") $ do
            fields <- (JSONObject.new_)
            (Class.getDeclaredFields ((jio (jobjectGetClass value)))) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \field -> javaIteration (pure ()) $ do
                key <- (Field.getName ((jget field)))
                when ((((Prelude.not (jio (Modifier.isPublic (jio (Field.getModifiers ((jget field))))))) || (jio (Modifier.isStatic (jio (Field.getModifiers ((jget field))))))) || (jio (Field.isSynthetic ((jget field))))) || (((Data.List.isSuffixOf "Index" key) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) value (Prelude.take (((jint ((Prelude.length key) - 5))) - (0)) (Prelude.drop (0) key))))))) $ do
                    throwIO JavaContinue
                when ((Prelude.not (Data.List.isSuffixOf "JSONObject" key)) && (Prelude.not (Data.List.isSuffixOf "JSONArray" key))) $ do
                    hoisted_N91352 <- (Field.get ((jget field)) value)
                    hoisted_N91336 <- (GDInstruction.storageJson this (hoisted_N91352))
                    Control.Monad.void (JSONObject.put fields key (hoisted_N91336))
            (GDInstructionVariables.structureKeys ((jget (this).base.variables)) value (jnewArray (0) javaNull)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \member -> javaIteration (pure ()) $ do
                (JSONObject.has fields (jget member)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    hoisted_N91561 <- (GDInstructionVariables.get ((jget (this).base.variables)) value (jget member))
                    hoisted_N91545 <- (GDInstruction.storageJson this (hoisted_N91561))
                    Control.Monad.void (JSONObject.put fields (jget member) (hoisted_N91545))
            javaReturn ((jtoObject fields))
        jpure ((jtoObject value))


-- throws Exception
readNumber :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> String -> IO (Bool)
readNumber object_ a1 a2 = jmethod object_ "readNumber" (\() -> (readNumber_impl (javaCast object_ :: GDInstruction))) () a1 a2

readNumber_super :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> String -> IO (Bool)
readNumber_super object_ a1 a2 = (readNumber_impl (javaCast object_ :: GDInstruction)) a1 a2

readNumber_impl :: GDInstruction -> JSONObject.JSONObject -> String -> IO (Bool)
readNumber_impl this record !path = do
    javaCatchReturn $ do
        current <- newIORef =<< jpure (record)
        key <- newIORef =<< jpure (path)
        fix $ \loop -> pure () >>= \() -> (JSONObject.has ((jget current)) (jget key)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ javaIteration (loop) $ do
            slash <- jpure ((jstringIndexOf (jget key) '/' 0))
            when (slash < 0) $ do
                javaReturn (False :: Bool)
            segment <- jpure ((Prelude.take ((slash) - (0)) (Prelude.drop (0) (jget key))))
            when ((Prelude.not (jio (JSONObject.has ((jget current)) segment))) || (Prelude.not ((javaInstanceOf (jio (JSONObject.get ((jget current)) segment)) "JSONObject")))) $ do
                javaReturn (False :: Bool)
            assignedValue <- (JSONObject.getJSONObject ((jget current)) segment)
            jset current (assignedValue)
            jset key (jforceString ((Prelude.drop (jint (slash + 1)) (jget key))))
        when (javaInstanceOf (jio (JSONObject.get ((jget current)) (jget key))) "JSONObject") $ do
            assignedValue <- (JSONObject.getJSONObject ((jget current)) (jget key))
            jset current (assignedValue)
            jset key (jforceString ("value"))
            (JSONObject.has ((jget current)) (jget key)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn (False :: Bool)
        value <- (JSONObject.get ((jget current)) (jget key))
        when (("ReadStringFromStorage" == (jget (this).type_)) || ("LireFichierTxt" == (jget (this).type_))) $ do
            hoisted_N92738 <- (GDInstruction.p this 3)
            hoisted_N92722 <- (GDInstructionOperands.owner this (hoisted_N92738))
            hoisted_N92763 <- (GDInstruction.p this 3)
            hoisted_N92786 <- (Any.toString value)
            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N92722) (hoisted_N92763) (hoisted_N92786))
            javaReturn (True :: Bool)
        when ((Prelude.not ((javaInstanceOf value "Number"))) && (Prelude.not ((javaInstanceOf value "String")))) $ do
            javaReturn (False :: Bool)
        number <- newIORef =<< jpure (0.0 :: Double)
        Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "NumberFormatException" then (let invalid = javaCaught_ in do
            javaReturn (False :: Bool)
            ) else throwIO javaCaught_) $ do
            hoisted_N92988 <- (Any.toString value)
            assignedValue <- (jparseDouble (hoisted_N92988))
            jset number (assignedValue)
        when ((Prelude.isNaN (jget number)) || (Prelude.isInfinite (jget number))) $ do
            javaReturn (False :: Bool)
        hoisted_N93174 <- jpure ((jget (this).base.scene))
        hoisted_N93190 <- (GDInstruction.p this 3)
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N93174 (hoisted_N93190) (Prelude.realToFrac (jget number) :: Double))
        jpure (True)


copyValue :: (JavaObjectClass o1) => o1 -> IO (Any.Any)
copyValue sourceObject_ = do
    let source = jtoObject sourceObject_
    javaCatchReturn $ do
        when (javaInstanceOf source "Map") $ do
            result <- (HashMap.new_)
            values <- jpure ((javaCast source :: Map.Map))
            (Map.keySet values) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef element_ >>= \key -> javaIteration (pure ()) $ do
                hoisted_N93535 <- (Any.toString ((jget key)))
                hoisted_N93574 <- (Map.get values (jget key))
                hoisted_N93555 <- (GDInstruction.copyValue (hoisted_N93574))
                Control.Monad.void (HashMap.put result (hoisted_N93535) (hoisted_N93555))
            javaReturn ((jtoObject result))
        when (javaInstanceOf source "ArrayList") $ do
            copy <- (ArrayList.new_)
            jpure ((javaCast source :: ArrayList.ArrayList)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef element_ >>= \child -> javaIteration (pure ()) $ do
                hoisted_N93804 <- (GDInstruction.copyValue (jget child))
                Control.Monad.void (ArrayList.add copy (hoisted_N93804))
            javaReturn ((jtoObject copy))
        (Class.isArray ((jio (jobjectGetClass source)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            length <- (Array.getLength source)
            component <- (Class.getComponentType ((jio (jobjectGetClass source))))
            copy <- (Array.newInstance component length)
            (Class.isPrimitive component) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (jarraycopy source 0 copy 0 length)
            else do
                forM_ [0 .. length - 1] $ \i -> javaIteration (pure ()) $ do
                    child <- newIORef =<< (Array.get source i)
                    readIORef child >>= \javaGuardValue_ -> when (javaGuardValue_ /= javaNull) $ do
                        hoisted_N94334 <- (GDInstruction.copyValue (jget child))
                        Control.Monad.void (Array.set copy i (hoisted_N94334))
            javaReturn ((jtoObject copy))
        jpure ((jtoObject source))


-- throws Exception
copyToArgument :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
copyToArgument object_ a1 a2 = jmethod object_ "copyToArgument" (\() -> (copyToArgument_impl (javaCast object_ :: GDInstruction))) () a1 a2

copyToArgument_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
copyToArgument_super object_ a1 a2 = (copyToArgument_impl (javaCast object_ :: GDInstruction)) a1 a2

copyToArgument_impl :: GDInstruction -> String -> String -> IO (Bool)
copyToArgument_impl this !argument !source = do
    javaCatchReturn $ do
        hoisted_N94652 <- (GDInstructionOperands.unquote argument)
        target <- (HashMap.get ((jget (this).base.arguments)) (hoisted_N94652))
        when (target == javaNull) $ do
            javaReturn (False :: Bool)
        owner <- jpure ((if ((jget (this).type_) == "CopyVariableToArgument") then (javaCast (jget (this).base.scene) :: JavaObject) else (javaCast (jio (GDInstructionOperands.owner this source)) :: JavaObject)))
        (GDInstructionVariables.has ((jget (this).base.variables)) owner source) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        hoisted_N94983 <- (GDInstructionVariables.get ((jget (this).base.variables)) owner source)
        copy <- (GDInstruction.copyValue (hoisted_N94983))
        when (javaInstanceOf target "String") $ do
            path <- jpure ((javaCast target :: String))
            hoisted_N95167 <- (GDInstructionOperands.owner this path)
            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N95167) path copy)
            javaReturn (True :: Bool)
        when ((javaInstanceOf target "Map") && (javaInstanceOf copy "Map")) $ do
            destination <- jpure ((javaCast target :: Map.Map))
            Control.Monad.void (Map.clear destination)
            Control.Monad.void (Map.putAll destination (javaCast copy :: Map.Map))
            javaReturn (True :: Bool)
        when ((javaInstanceOf target "ArrayList") && (javaInstanceOf copy "ArrayList")) $ do
            destination <- jpure ((javaCast target :: ArrayList.ArrayList))
            Control.Monad.void (ArrayList.clear destination)
            Control.Monad.void (ArrayList.addAll destination (javaCast copy :: ArrayList.ArrayList))
            javaReturn (True :: Bool)
        when ((((jio (jobjectGetClass target)) == (jio (jobjectGetClass copy))) && (jio (Class.isArray ((jio (jobjectGetClass target)))))) && ((jio (Array.getLength target)) == (jio (Array.getLength copy)))) $ do
            hoisted_N95924 <- (Array.getLength copy)
            Control.Monad.void (jarraycopy copy 0 target 0 (hoisted_N95924))
            javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
adjusted_j1 :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
adjusted_j1 object_ a1 = jmethod object_ "adjusted" (\() -> (adjusted_j1_impl (javaCast object_ :: GDInstruction))) () a1

adjusted_j1_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
adjusted_j1_super object_ a1 = (adjusted_j1_impl (javaCast object_ :: GDInstruction)) a1

adjusted_j1_impl :: GDInstruction -> Double -> IO (Double)
adjusted_j1_impl this !original = do
        (GDInstruction.adjusted_j2 this (original) 2)


-- throws Exception
adjusted_j2 :: (JavaObjectClass this_) => this_ -> Double -> Int -> IO (Double)
adjusted_j2 object_ a1 a2 = jmethod object_ "adjusted_2" (\() -> (adjusted_j2_impl (javaCast object_ :: GDInstruction))) () a1 a2

adjusted_j2_super :: (JavaObjectClass this_) => this_ -> Double -> Int -> IO (Double)
adjusted_j2_super object_ a1 a2 = (adjusted_j2_impl (javaCast object_ :: GDInstruction)) a1 a2

adjusted_j2_impl :: GDInstruction -> Double -> Int -> IO (Double)
adjusted_j2_impl this !original !operator = do
    javaCatchReturn $ do
        delta <- (GDInstruction.n this (jint (operator + 1)))
        case (jio (GDInstruction.p this operator)) of
            switchValue | switchValue == "+" -> do
                javaReturn ((original + delta) :: Double)
            switchValue | switchValue == "-" -> do
                javaReturn ((original - delta) :: Double)
            switchValue | switchValue == "*" -> do
                javaReturn ((original * delta) :: Double)
            switchValue | switchValue == "/" -> do
                javaReturn ((if (delta == ((0 :: Double))) then original else (original / delta)) :: Double)
            switchValue | switchValue == "=" -> do
                javaReturn (delta :: Double)
            _ -> do
                hoisted_N96573 <- (GDInstruction.p this operator)
                javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Audio operator "), (hoisted_N96573)])))

-- The Java overloads of adjusted by their parameter count
class JArity_GDInstruction_adjusted f_ where
    adjusted :: f_
instance (JavaObjectClass this_, a1 ~ (Double), r_ ~ (Double)) => JArity_GDInstruction_adjusted (this_ -> a1 -> IO r_) where
    adjusted = adjusted_j1
instance (JavaObjectClass this_, a1 ~ (Double), a2 ~ (Int), r_ ~ (Double)) => JArity_GDInstruction_adjusted (this_ -> a1 -> a2 -> IO r_) where
    adjusted = adjusted_j2


-- throws Exception
adjustAudioChannel :: (JavaObjectClass this_) => this_ -> IO (Bool)
adjustAudioChannel object_ = jmethod object_ "adjustAudioChannel" (\() -> (adjustAudioChannel_impl (javaCast object_ :: GDInstruction))) ()

adjustAudioChannel_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
adjustAudioChannel_super object_ = (adjustAudioChannel_impl (javaCast object_ :: GDInstruction))

adjustAudioChannel_impl :: GDInstruction -> IO (Bool)
adjustAudioChannel_impl this = do
    javaCatchReturn $ do
        hoisted_N96710 <- (GDInstruction.n this 1)
        index <- jpure ((jd2i hoisted_N96710))
        hoisted_N96813 <- jpure ((jget (this).type_))
        hoisted_N96769 <- (HashMap.get (((if ((("ModPlayingOffsetSoundChannel" == hoisted_N96813) || ("SetSoundChannelPitch" == (jget (this).type_))) || ("SetSoundChannelVolume" == (jget (this).type_))) then (jget ((jget (this).base.game)).soundChannels) else (jget ((jget (this).base.game)).musicChannels)))) (index))
        channel <- jpure ((javaCast hoisted_N96769 :: Channel.Channel))
        when (channel == javaNull) $ do
            javaReturn (False :: Bool)
        if (("ModPitchMusicChannel" == (jget (this).type_)) || ("SetSoundChannelPitch" == (jget (this).type_))) then do
            hoisted_N97872 <- jpure ((jget (channel).player))
            hoisted_N97911 <- (GDGlobals.pitch channel)
            hoisted_N97894 <- (GDInstruction.adjusted_j1 this (hoisted_N97911))
            Control.Monad.void (GDGlobals.applyPitch (hoisted_N97872) (hoisted_N97894))
        else if (Data.List.isPrefixOf "ModPlayingOffset" (jget (this).type_)) then do
            hoisted_N97681 <- (PlayerComposite.getMediaTime ((jget (channel).player)))
            position <- (GDInstruction.adjusted_j1 this (((Prelude.fromIntegral hoisted_N97681)) / 1000000.0))
            Control.Monad.void (PlayerComposite.setMediaTime ((jget (channel).player)) (jd2l (((jmax (0 :: Double) (position)) * ((1000000 :: Double))))))
        else do
            music <- jpure (channel)
            hoisted_N97297 <- (GDInstruction.adjusted_j1 this (((Prelude.fromIntegral (jget (music).volume))) + (jget (music).volumeFraction)))
            volume <- jpure ((jmax (0 :: Double) (jmin (100 :: Double) (hoisted_N97297))))
            rounded <- jpure ((jint (Prelude.fromIntegral (jroundd volume))))
            when (rounded /= (jget (music).volume)) $ do
                Control.Monad.void (Channel.setVolume music rounded)
            jset (music).volume (rounded)
            jset (music).volumeFraction ((volume - ((Prelude.fromIntegral rounded))))
        jpure (True)


-- throws Exception
flag :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
flag object_ a1 = jmethod object_ "flag" (\() -> (flag_impl (javaCast object_ :: GDInstruction))) () a1

flag_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
flag_super object_ a1 = (flag_impl (javaCast object_ :: GDInstruction)) a1

flag_impl :: GDInstruction -> Bool -> IO (Bool)
flag_impl this !current = do
        hoisted_N98023 <- (GDInstruction.p this 1)
        jpure ((if ("Toggle" == (hoisted_N98023)) then (Prelude.not current) else (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)) == "true")))


-- throws Exception
toggle :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (())
toggle object_ a1 a2 = jmethod object_ "toggle" (\() -> (toggle_impl (javaCast object_ :: GDInstruction))) () (jtoObject a1) a2

toggle_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (())
toggle_super object_ a1 a2 = (toggle_impl (javaCast object_ :: GDInstruction)) (jtoObject a1) a2

toggle_impl :: GDInstruction -> JavaObject -> String -> IO (())
toggle_impl this ownerObject_ !path = do
        let owner = jtoObject ownerObject_
        hoisted_N98264 <- (GDInstructionVariables.get ((jget (this).base.variables)) owner path)
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path ((Prelude.not (jtoObject (True) == jtoObject ((hoisted_N98264))))))
        pure ()


-- throws Exception
matches :: (JavaObjectClass this_) => this_ -> Double -> Int -> IO (Bool)
matches object_ a1 a2 = jmethod object_ "matches" (\() -> (matches_impl (javaCast object_ :: GDInstruction))) () a1 a2

matches_super :: (JavaObjectClass this_) => this_ -> Double -> Int -> IO (Bool)
matches_super object_ a1 a2 = (matches_impl (javaCast object_ :: GDInstruction)) a1 a2

matches_impl :: GDInstruction -> Double -> Int -> IO (Bool)
matches_impl this !left !op = do
        hoisted_N98441 <- (GDInstruction.p this op)
        hoisted_N98470 <- (GDInstruction.n this (jint (op + 1)))
        (GDInstructionOperands.compare (left) (hoisted_N98441) (hoisted_N98470))


-- throws Exception
readStructure :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> JSONObject.JSONObject -> IO (())
readStructure object_ a1 a2 = jmethod object_ "readStructure" (\() -> (readStructure_impl (javaCast object_ :: GDInstruction))) () (jtoObject a1) a2

readStructure_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> JSONObject.JSONObject -> IO (())
readStructure_super object_ a1 a2 = (readStructure_impl (javaCast object_ :: GDInstruction)) (jtoObject a1) a2

readStructure_impl :: GDInstruction -> JavaObject -> JSONObject.JSONObject -> IO (())
readStructure_impl this destinationObject_ source = do
        let destination = jtoObject destinationObject_
        (JSONObject.keysAsArray source) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \key -> javaIteration (pure ()) $ do
            child <- (Any.toString ((jget key)))
            value <- (JSONObject.get source child)
            when ((javaInstanceOf value "JSONObject") && (jio (GDInstructionVariables.has ((jget (this).base.variables)) destination child))) $ do
                nested <- (GDInstructionVariables.get ((jget (this).base.variables)) destination child)
                when (((Prelude.not ((javaInstanceOf nested "String"))) && (Prelude.not ((javaInstanceOf nested "Number")))) && (Prelude.not ((javaInstanceOf nested "Boolean")))) $ do
                    Control.Monad.void (GDInstruction.readStructure this nested (javaCast value :: JSONObject.JSONObject))
                    throwIO JavaContinue
            hoisted_N99123 <- (GDInstruction.jsonValue this value)
            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) destination child (hoisted_N99123))
        pure ()


-- throws Exception
jsonValue :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
jsonValue object_ a1 = jmethod object_ "jsonValue" (\() -> (jsonValue_impl (javaCast object_ :: GDInstruction))) () (jtoObject a1)

jsonValue_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
jsonValue_super object_ a1 = (jsonValue_impl (javaCast object_ :: GDInstruction)) (jtoObject a1)

jsonValue_impl :: GDInstruction -> JavaObject -> IO (Any.Any)
jsonValue_impl this itemObject_ = do
    let item = jtoObject itemObject_
    javaCatchReturn $ do
        when (item == JSONObject.nULL) $ do
            javaReturn ((jtoObject ""))
        when (javaInstanceOf item "JSONObject") $ do
            structure <- (HashMap.new_)
            Control.Monad.void (GDInstruction.readStructure this structure (javaCast item :: JSONObject.JSONObject))
            javaReturn ((jtoObject structure))
        when (javaInstanceOf item "JSONArray") $ do
            array <- jpure ((javaCast item :: JSONArray.JSONArray))
            hoisted_N99645 <- (JSONArray.length array)
            values <- jpure ((jnewArray (hoisted_N99645) javaNull))
            forM_ [0 .. (jio (JSONArray.length array)) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N99746 <- (JSONArray.get array i)
                assignedValue <- (fmap jtoObject (GDInstruction.jsonValue this (hoisted_N99746)))
                jsetIndex values (i) (assignedValue)
            javaReturn ((jtoObject values))
        jpure ((jtoObject item))


-- throws Exception
followGroup :: (JavaObjectClass this_) => this_ -> IO (Bool)
followGroup object_ = jmethod object_ "followGroup" (\() -> (followGroup_impl (javaCast object_ :: GDInstruction))) ()

followGroup_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
followGroup_super object_ = (followGroup_impl (javaCast object_ :: GDInstruction))

followGroup_impl :: GDInstruction -> IO (Bool)
followGroup_impl this = do
    javaCatchReturn $ do
        hoisted_N99980 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N99980) (jget (this).base.selection))
        (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        hoisted_N100109 <- (ArrayList.get ((jget (this).base.selection)) 0)
        layerName <- jpure ((jget ((jget (((javaCast hoisted_N100109 :: GDGameLayer.GDGameLayer))).gdObject)).gdLayerName))
        left <- newIORef =<< jpure ((1 / 0 :: Double) :: Double)
        top <- newIORef =<< jpure ((1 / 0 :: Double) :: Double)
        right <- newIORef =<< jpure (((-1) / 0 :: Double) :: Double)
        bottom <- newIORef =<< jpure (((-1) / 0 :: Double) :: Double)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget layer))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            anyType <- jpure ((jget ((jget layer)).gdObject))
            hoisted_N100466 <- (GDInstructionOperands.property anyType "BoundingBoxLeft")
            jset left ((jmin (jget left) (hoisted_N100466)))
            hoisted_N100550 <- (GDInstructionOperands.property anyType "BoundingBoxTop")
            jset top ((jmin (jget top) (hoisted_N100550)))
            hoisted_N100634 <- (GDInstructionOperands.property anyType "BoundingBoxRight")
            jset right ((jmax (jget right) (hoisted_N100634)))
            hoisted_N100718 <- (GDInstructionOperands.property anyType "BoundingBoxBottom")
            jset bottom ((jmax (jget bottom) (hoisted_N100718)))
        when (Prelude.not (jisFinite (jget left))) $ do
            javaReturn (False :: Bool)
        hoisted_N100926 <- (GDInstruction.n this 2)
        width <- jpure ((((jget right) - (jget left)) + (((2 :: Double)) * hoisted_N100926)))
        hoisted_N101026 <- (GDInstruction.n this 3)
        height <- jpure ((((jget bottom) - (jget top)) + (((2 :: Double)) * hoisted_N101026)))
        wrapper <- jpure (((jget (this).type_) == "FollowObjectsWithCamera::FollowObjectsWithCamera"))
        maximum <- (GDInstruction.n this (if wrapper then 5 else 4))
        speed <- (GDInstruction.n this (if wrapper then 8 else 5))
        ratio <- jpure ((if (speed > ((0 :: Double))) then speed else 0.05))
        screenWidth <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
        screenHeight <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
        targetZoom <- jpure ((jmin (if (maximum == ((0 :: Double))) then (1 :: Double) else maximum) (jmin (((Prelude.fromIntegral screenWidth)) / (jmax (1 :: Double) (width))) (((Prelude.fromIntegral screenHeight)) / (jmax (1 :: Double) (height))))))
        hoisted_N101725 <- jpure ((jget (this).base.scene))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N101725 "__FollowObjects.CameraWidth" (Prelude.realToFrac width :: Double))
        hoisted_N101798 <- jpure ((jget (this).base.scene))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N101798 "__FollowObjects.CameraHeight" (Prelude.realToFrac height :: Double))
        hoisted_N101871 <- jpure ((jget (this).base.scene))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N101871 "__FollowObjects.CameraZoom" (Prelude.realToFrac targetZoom :: Double))
        Control.Monad.void (GDInstructionState.easeView ((jget (this).base.state)) layerName (((((jget left) + (jget right)) - ((Prelude.fromIntegral screenWidth)))) / ((2 :: Double))) (((((jget top) + (jget bottom)) - ((Prelude.fromIntegral screenHeight)))) / ((2 :: Double))) targetZoom ratio)
        jpure (True)


-- throws Exception
copyView :: (JavaObjectClass this_) => this_ -> IO (Bool)
copyView object_ = jmethod object_ "copyView" (\() -> (copyView_impl (javaCast object_ :: GDInstruction))) ()

copyView_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
copyView_super object_ = (copyView_impl (javaCast object_ :: GDInstruction))

copyView_impl :: GDInstruction -> IO (Bool)
copyView_impl this = do
        source <- (GDInstruction.s this 1)
        destination <- (GDInstruction.s this 3)
        hoisted_N102295 <- (GDInstruction.copySetting this 5)
        left <- jpure ((if hoisted_N102295 then (jio (GDInstructionState.cameraLeft ((jget (this).base.state)) source)) else (jio (GDInstructionState.cameraLeft ((jget (this).base.state)) destination))))
        hoisted_N102428 <- (GDInstruction.copySetting this 6)
        top <- jpure ((if hoisted_N102428 then (jio (GDInstructionState.cameraTop ((jget (this).base.state)) source)) else (jio (GDInstructionState.cameraTop ((jget (this).base.state)) destination))))
        Control.Monad.void (GDInstructionState.centerWorldView ((jget (this).base.state)) destination left top)
        (GDInstruction.copySetting this 7) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N102666 <- (GDInstructionState.cameraZoom ((jget (this).base.state)) source)
            Control.Monad.void (GDInstructionState.setCameraZoom ((jget (this).base.state)) destination (hoisted_N102666))
        (GDInstruction.copySetting this 8) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N102763 <- jpure ((jget (this).base.state))
            hoisted_N102813 <- jpure ((jget (this).base.state))
            hoisted_N102794 <- (HashMap.getOrDefault ((jget (hoisted_N102813).cameraAngles)) source (Prelude.realToFrac (0.0) :: Double))
            Control.Monad.void (HashMap.put ((jget (hoisted_N102763).cameraAngles)) destination (javaCast hoisted_N102794 :: Double))
        jpure (True)


copySetting :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
copySetting object_ a1 = jmethod object_ "copySetting" (\() -> (copySetting_impl (javaCast object_ :: GDInstruction))) () a1

copySetting_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
copySetting_super object_ a1 = (copySetting_impl (javaCast object_ :: GDInstruction)) a1

copySetting_impl :: GDInstruction -> Int -> IO (Bool)
copySetting_impl this !index = do
        flag <- (GDInstruction.p this index)
        jpure (((((Prelude.null flag) || (Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower flag)) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower flag)) || (Prelude.map Data.Char.toLower "oui" == Prelude.map Data.Char.toLower flag)))


-- throws Exception
travel :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
travel object_ a1 a2 = jmethod object_ "travel" (\() -> (travel_impl (javaCast object_ :: GDInstruction))) () a1 a2

travel_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
travel_super object_ a1 a2 = (travel_impl (javaCast object_ :: GDInstruction)) a1 a2

travel_impl :: GDInstruction -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
travel_impl this !index picked = do
    javaCatchReturn $ do
        hoisted_N103169 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N103169) (jget (this).base.selection))
        (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        jset (this).base.selected (0)
        fix $ \loop -> pure () >>= \() -> when ((jget (this).base.selected) < (jio (ArrayList.size ((jget (this).base.selection))))) $ javaIteration (do { jset (this).base.selected (jint ((jget (this).base.selected) + 1)); loop }) $ do
            hoisted_N103284 <- (ArrayList.get ((jget (this).base.selection)) (jget (this).base.selected))
            actor <- jpure ((javaCast hoisted_N103284 :: GDGameLayer.GDGameLayer))
            when ((index >= 0) && (index /= (jget (this).base.selected))) $ do
                throwIO JavaContinue
            when (((jlength picked) > 0) && (actor /= (jio (GDInstruction.sourceLayerForTravel this picked)))) $ do
                throwIO JavaContinue
            when (((jio (GDPathMotion.speed ((jget ((jget (this).base.state)).paths)) actor)) > ((0 :: Double))) || (jio (GDPathMotion.found ((jget ((jget (this).base.state)).paths)) actor))) $ do
                throwIO JavaContinue
            hoisted_N103689 <- (GDInstruction.n this 3)
            minimum <- jpure ((jd2i (Prelude.abs (hoisted_N103689))))
            hoisted_N103770 <- (GDInstruction.n this 4)
            maximum <- jpure ((jd2i (Prelude.abs (hoisted_N103770))))
            distance <- (GDUtil.randomInRange ((jget (this).base.util)) (if (minimum == 0) then 100 else minimum) (if (maximum == 0) then 200 else maximum))
            hoisted_N104011 <- (GDInstruction.n this 6)
            spread <- jpure ((jd2i ((((180 :: Double)) * ((((1 :: Double)) - hoisted_N104011))))))
            hoisted_N104095 <- (GDInstruction.n this 5)
            hoisted_N104121 <- (GDUtil.randomInRange ((jget (this).base.util)) (jint (Prelude.negate spread)) spread)
            direction <- jpure (((hoisted_N104095 + ((Prelude.fromIntegral hoisted_N104121))) * pi / 180))
            hoisted_N104211 <- jpure ((jget (this).base.state))
            hoisted_N104245 <- (GDGameLayer.getXP actor)
            hoisted_N104350 <- (GDGameLayer.getYP actor)
            Control.Monad.void (GDPathMotion.destination ((jget (hoisted_N104211).paths)) actor (jint (hoisted_N104245 + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral distance)) * (Prelude.cos direction))))))) (jint (hoisted_N104350 + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral distance)) * (Prelude.sin direction))))))))
        jpure (True)


sourceLayerForTravel :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (GDGameLayer.GDGameLayer)
sourceLayerForTravel object_ a1 = jmethod object_ "sourceLayerForTravel" (\() -> (sourceLayerForTravel_impl (javaCast object_ :: GDInstruction))) () a1

sourceLayerForTravel_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (GDGameLayer.GDGameLayer)
sourceLayerForTravel_super object_ a1 = (sourceLayerForTravel_impl (javaCast object_ :: GDInstruction)) a1

sourceLayerForTravel_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (GDGameLayer.GDGameLayer)
sourceLayerForTravel_impl this picked = do
    javaCatchReturn $ do
        jpure (picked) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \layer -> javaIteration (pure ()) $ do
            when (((jget layer) /= javaNull) && (jio (ArrayList.contains ((jget (this).base.selection)) (jget layer)))) $ do
                javaReturn ((jget layer))
        hoisted_N104797 <- (ArrayList.get ((jget (this).base.selection)) (jget (this).base.selected))
        jpure ((javaCast hoisted_N104797 :: GDGameLayer.GDGameLayer))


withSceneCondition :: (JavaObjectClass this_) => this_ -> GDNode.GDNode -> Int -> IO (GDInstruction)
withSceneCondition object_ a1 a2 = jmethod object_ "withSceneCondition" (\() -> (withSceneCondition_impl (javaCast object_ :: GDInstruction))) () a1 a2

withSceneCondition_super :: (JavaObjectClass this_) => this_ -> GDNode.GDNode -> Int -> IO (GDInstruction)
withSceneCondition_super object_ a1 a2 = (withSceneCondition_impl (javaCast object_ :: GDInstruction)) a1 a2

withSceneCondition_impl :: GDInstruction -> GDNode.GDNode -> Int -> IO (GDInstruction)
withSceneCondition_impl this node !count = do
        Control.Monad.void (HashMap.put ((jget (this).behaviorExpressions)) (jget (this).type_) node)
        jset (this).sceneConditionArguments (count)
        jpure (this)


-- throws Exception
evaluateSceneCondition :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
evaluateSceneCondition object_ a1 a2 = jmethod object_ "evaluateSceneCondition" (\() -> (evaluateSceneCondition_impl (javaCast object_ :: GDInstruction))) () a1 a2

evaluateSceneCondition_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
evaluateSceneCondition_super object_ a1 a2 = (evaluateSceneCondition_impl (javaCast object_ :: GDInstruction)) a1 a2

evaluateSceneCondition_impl :: GDInstruction -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
evaluateSceneCondition_impl this !index picked = do
    javaCatchReturn $ do
        hoisted_N105147 <- (HashMap.get ((jget (this).behaviorExpressions)) (jget (this).type_))
        node <- jpure ((javaCast hoisted_N105147 :: GDNode.GDNode))
        readIORef (this).sceneConditionArguments >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            Control.Monad.void (GDNode.processExtensionParams node (jnewArray (1) javaNull) (jnewArray (1) 0 :: JavaArray (Int)) (jnewArray (1) 0 :: JavaArray (Int64)) (jnewArray (1) 0.0 :: JavaArray (Float)))
            hoisted_N105374 <- jpure ((jget (this).inverted))
            hoisted_N105417 <- (GDNode.getReturnValue node)
            javaReturn ((hoisted_N105374 /= (jtoObject (True) == jtoObject ((hoisted_N105417)))) :: Bool)
        hoisted_N105461 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N105461) (jget (this).base.selection))
        forM_ [0 .. (jio (ArrayList.size ((jget (this).base.selection)))) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N105531 <- (ArrayList.get ((jget (this).base.selection)) i)
            layer <- jpure ((javaCast hoisted_N105531 :: GDGameLayer.GDGameLayer))
            when ((index >= 0) && (index /= i)) $ do
                throwIO JavaContinue
            when (((jlength picked) > 0) && ((jio (GDInstructionOperands.sourceLayer this (jget (this).base.selection))) /= layer)) $ do
                throwIO JavaContinue
            Control.Monad.void (GDNode.processExtensionParams node (jarrayFromList [(jtoObject ""), (jtoObject layer)]) (jnewArray (2) 0 :: JavaArray (Int)) (jnewArray (2) 0 :: JavaArray (Int64)) (jnewArray (2) 0.0 :: JavaArray (Float)))
            when (jtoObject (True) == jtoObject ((jio (GDNode.getReturnValue node)))) $ do
                javaReturn ((Prelude.not (jget (this).inverted)) :: Bool)
        jpure ((jget (this).inverted))


withSettingsClient :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (GDInstruction)
withSettingsClient object_ a1 = jmethod object_ "withSettingsClient" (\() -> (withSettingsClient_impl (javaCast object_ :: GDInstruction))) () a1

withSettingsClient_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (GDInstruction)
withSettingsClient_super object_ a1 = (withSettingsClient_impl (javaCast object_ :: GDInstruction)) a1

withSettingsClient_impl :: GDInstruction -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (GDInstruction)
withSettingsClient_impl this client = do
        Control.Monad.void (Values.bind ((jget ((jget (this).base.state)).dialogs)) client)
        jpure (this)


withFloatingLabel :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (GDInstruction)
withFloatingLabel object_ a1 a2 = jmethod object_ "withFloatingLabel" (\() -> (withFloatingLabel_impl (javaCast object_ :: GDInstruction))) () a1 a2

withFloatingLabel_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (GDInstruction)
withFloatingLabel_super object_ a1 a2 = (withFloatingLabel_impl (javaCast object_ :: GDInstruction)) a1 a2

withFloatingLabel_impl :: GDInstruction -> Double -> Double -> IO (GDInstruction)
withFloatingLabel_impl this !distance !seconds = do
        jset (this).noticeDistance (distance)
        jset (this).noticeSeconds (seconds)
        jpure (this)


afterDirectoryCreation :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstruction)
afterDirectoryCreation object_ a1 = jmethod object_ "afterDirectoryCreation" (\() -> (afterDirectoryCreation_impl (javaCast object_ :: GDInstruction))) () a1

afterDirectoryCreation_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstruction)
afterDirectoryCreation_super object_ a1 = (afterDirectoryCreation_impl (javaCast object_ :: GDInstruction)) a1

afterDirectoryCreation_impl :: GDInstruction -> String -> IO (GDInstruction)
afterDirectoryCreation_impl this !result = do
        jset (this).directoryResult (jforceString (result))
        jpure (this)


-- throws Exception
transition :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
transition object_ a1 = jmethod object_ "transition" (\() -> (transition_impl (javaCast object_ :: GDInstruction))) () a1

transition_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
transition_super object_ a1 = (transition_impl (javaCast object_ :: GDInstruction)) a1

transition_impl :: GDInstruction -> Bool -> IO (Bool)
transition_impl this !start = do
        hoisted_N106652 <- (GDInstruction.p this 0)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N106652) (jget (this).base.selection))
        matched <- newIORef =<< jpure (False :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget layer))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            if (Prelude.not start) then do
                hoisted_N107292 <- jpure ((jlength (jget ((jget layer)).transition)))
                jset matched (((jget matched) || ((hoisted_N107292 /= 0) && (jio (GDFlashTransition.ended ((jindex ((jget ((jget layer)).transition)) (0))))))))
            else when (((jlength (jget ((jget layer)).transition)) == 0) || (jio (GDFlashTransition.ended ((jindex ((jget ((jget layer)).transition)) (0)))))) $ do
                color <- (GDInstruction.s this 2)
                hoisted_N106999 <- jpure ((jget (this).base.state))
                hoisted_N107076 <- (GDInstruction.n this 3)
                hoisted_N107101 <- (GDInstruction.s this 4)
                hoisted_N107124 <- (GDInstruction.s this 5)
                hoisted_N106984 <- (GDFlashTransition.new_6 hoisted_N106999 (if (Prelude.null color) then 0 else (jio (GDRichText.rgb color))) (hoisted_N107076) (hoisted_N107101) (hoisted_N107124) (if (Prelude.null (jio (GDInstruction.p this 6))) then 255 else (jd2i (jio (GDInstruction.n this 6)))))
                jset ((jget layer)).transition ((jarrayFromList [hoisted_N106984]))
                jset matched (True)
        jpure (((jget (this).inverted) /= (jget matched)))


-- throws Exception
dialogueBox :: (JavaObjectClass this_) => this_ -> IO (Bool)
dialogueBox object_ = jmethod object_ "dialogueBox" (\() -> (dialogueBox_impl (javaCast object_ :: GDInstruction))) ()

dialogueBox_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
dialogueBox_super object_ = (dialogueBox_impl (javaCast object_ :: GDInstruction))

dialogueBox_impl :: GDInstruction -> IO (Bool)
dialogueBox_impl this = do
    javaCatchReturn $ do
        hoisted_N107535 <- (GDInstruction.p this 0)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N107535) (jget (this).base.selection))
        operation <- jpure ((Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)))
        frame <- (GDInstructionState.frameIndex ((jget (this).base.state)))
        matches <- newIORef =<< jpure (False :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            box <- jpure ((jget ((jget layer)).dialogueBox))
            when (box == GDDialogueBox.eMPTY) $ do
                throwIO JavaContinue
            Control.Monad.void (GDDialogueBox.input box (jget (this).base.state) (jget layer))
            case operation of
                switchValue | switchValue == "IsOpen" -> do
                    assignedValue <- (GDDialogueBox.isOpen box)
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "IsTyping" -> do
                    assignedValue <- (GDDialogueBox.typing box)
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "IsWaitingForChoice" -> do
                    assignedValue <- (GDDialogueBox.waiting box)
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "WasFinished" -> do
                    assignedValue <- (GDDialogueBox.finished box (frame))
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "HasJustAdvanced" -> do
                    assignedValue <- (GDDialogueBox.advanced box (frame))
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "WasTypedCharacter" -> do
                    assignedValue <- (GDDialogueBox.typed box (frame))
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "WasChoicePicked" -> do
                    assignedValue <- (GDDialogueBox.chose box (frame))
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "IsChoicePicked" -> do
                    hoisted_N108464 <- (GDDialogueBox.chose box (frame))
                    jset matches (((jget matches) || (hoisted_N108464 && ((jio (GDDialogueBox.picked box (frame))) == (jio (GDInstruction.s this 1))))))
                    throwIO JavaContinue
                switchValue | switchValue == "Open" -> do
                    Control.Monad.void (GDDialogueBox.open box (jget (this).base.state))
                    pure ()
                switchValue | switchValue == "Close" -> do
                    Control.Monad.void (GDDialogueBox.close box (jget (this).base.state))
                    pure ()
                switchValue | switchValue == "Clear" -> do
                    Control.Monad.void (GDDialogueBox.clear box)
                    pure ()
                switchValue | switchValue == "SkipTyping" -> do
                    Control.Monad.void (GDDialogueBox.skip box)
                    pure ()
                switchValue | switchValue == "Advance" -> do
                    Control.Monad.void (GDDialogueBox.advance box (jget (this).base.state))
                    pure ()
                switchValue | switchValue == "AddLine" || switchValue == "ShowLine" -> do
                    hoisted_N108905 <- jpure ((jget (this).base.state))
                    hoisted_N108921 <- (GDInstruction.s this 1)
                    hoisted_N108944 <- (GDInstruction.s this 2)
                    hoisted_N108967 <- (GDInstruction.s this 3)
                    Control.Monad.void (GDDialogueBox.addLine box hoisted_N108905 (hoisted_N108921) (hoisted_N108944) (hoisted_N108967) (operation == "ShowLine"))
                    pure ()
                switchValue | switchValue == "AddChoice" -> do
                    hoisted_N109064 <- (GDInstruction.s this 1)
                    hoisted_N109087 <- (GDInstruction.s this 2)
                    Control.Monad.void (GDDialogueBox.addChoice box (hoisted_N109064) (hoisted_N109087))
                    pure ()
                switchValue | switchValue == "SetTypingSpeed" -> do
                    hoisted_N109158 <- (GDInstruction.n this 1)
                    Control.Monad.void (GDDialogueBox.setSpeed box (hoisted_N109158))
                    pure ()
                switchValue | switchValue == "SetShouldPauseGame" -> do
                    hoisted_N109229 <- jpure ((jget (this).base.state))
                    hoisted_N109266 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDDialogueBox.setPause box hoisted_N109229 ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N109266)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)) == "true")))
                    pure ()
                switchValue | switchValue == "SetShouldShowPortrait" -> do
                    hoisted_N109402 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDDialogueBox.setPortrait box ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N109402)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)) == "true")))
                    pure ()
                _ -> do
                    javaReturn (False :: Bool)
            jset matches (True)
        jpure (((jget (this).inverted) /= (jget matches)))


withGamepadTester :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (String)) -> Int -> Int -> Int -> Int -> IO (GDInstruction)
withGamepadTester object_ a1 a2 a3 a4 a5 = jmethod object_ "withGamepadTester" (\() -> (withGamepadTester_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3 a4 a5

withGamepadTester_super :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (String)) -> Int -> Int -> Int -> Int -> IO (GDInstruction)
withGamepadTester_super object_ a1 a2 a3 a4 a5 = (withGamepadTester_impl (javaCast object_ :: GDInstruction)) a1 a2 a3 a4 a5

withGamepadTester_impl :: GDInstruction -> JavaArray (JavaArray (String)) -> Int -> Int -> Int -> Int -> IO (GDInstruction)
withGamepadTester_impl this controls !width !height !sceneWidth !sceneHeight = do
        jset (this).testerControls (controls)
        jset (this).testerWidth (width)
        jset (this).testerHeight (height)
        jset (this).testerSceneWidth (sceneWidth)
        jset (this).testerSceneHeight (sceneHeight)
        jpure (this)


-- throws Exception
weaponHud :: (JavaObjectClass this_) => this_ -> IO (Bool)
weaponHud object_ = jmethod object_ "weaponHud" (\() -> (weaponHud_impl (javaCast object_ :: GDInstruction))) ()

weaponHud_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
weaponHud_super object_ = (weaponHud_impl (javaCast object_ :: GDInstruction))

weaponHud_impl :: GDInstruction -> IO (Bool)
weaponHud_impl this = do
    javaCatchReturn $ do
        hoisted_N110240 <- (GDInstruction.p this 0)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N110240) (jget (this).base.selection))
        operation <- jpure ((Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)))
        matched <- newIORef =<< jpure (False :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            hud <- jpure ((jget ((jget layer)).weaponHud))
            when (hud == GDWeaponHud.eMPTY) $ do
                throwIO JavaContinue
            case operation of
                switchValue | switchValue == "WasWeaponChanged" -> do
                    assignedValue <- (GDWeaponHud.changed hud (jget (this).base.state) (jget layer))
                    jset matched (((jget matched) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "SetSlot" -> do
                    hoisted_N110674 <- (GDInstruction.n this 1)
                    hoisted_N110701 <- (GDInstruction.s this 3)
                    hoisted_N110728 <- (GDInstruction.n this 5)
                    hoisted_N110759 <- (GDInstruction.n this 6)
                    hoisted_N110790 <- (GDInstruction.n this 7)
                    hoisted_N110838 <- (GDInstruction.p this 8)
                    Control.Monad.void (GDWeaponHud.setSlot hud (jd2i hoisted_N110674) (hoisted_N110701) (jd2i hoisted_N110728) (jd2i hoisted_N110759) (jd2i hoisted_N110790) (("yes" == (hoisted_N110838)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 8)) == "true")))
                    pure ()
                switchValue | switchValue == "SelectSlot" -> do
                    hoisted_N110957 <- (GDInstruction.n this 1)
                    hoisted_N110986 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                    Control.Monad.void (GDWeaponHud.select hud (jd2i hoisted_N110957) (hoisted_N110986))
                    pure ()
                switchValue | switchValue == "SetAmmo" -> do
                    hoisted_N111064 <- (GDInstruction.n this 1)
                    hoisted_N111095 <- (GDInstruction.n this 2)
                    hoisted_N111126 <- (GDInstruction.n this 3)
                    Control.Monad.void (GDWeaponHud.ammo_j3 hud (jd2i hoisted_N111064) (jd2i hoisted_N111095) (jd2i hoisted_N111126))
                    pure ()
                switchValue | switchValue == "SetReloadTimeLeft" -> do
                    hoisted_N111201 <- (GDInstruction.n this 1)
                    hoisted_N111228 <- (GDInstruction.n this 2)
                    Control.Monad.void (GDWeaponHud.reload hud (hoisted_N111201) (hoisted_N111228))
                    pure ()
                switchValue | switchValue == "TriggerFireFlash" || switchValue == "TriggerEmptyFlash" -> do
                    hoisted_N111316 <- jcurrentTimeMillis
                    Control.Monad.void (GDWeaponHud.flash hud (hoisted_N111316) (operation == "TriggerEmptyFlash"))
                    pure ()
                _ -> do
                    javaReturn (False :: Bool)
            jset matched (True)
        jpure (((jget (this).inverted) /= (jget matched)))


-- throws Exception
upgradePicker :: (JavaObjectClass this_) => this_ -> IO (Bool)
upgradePicker object_ = jmethod object_ "upgradePicker" (\() -> (upgradePicker_impl (javaCast object_ :: GDInstruction))) ()

upgradePicker_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
upgradePicker_super object_ = (upgradePicker_impl (javaCast object_ :: GDInstruction))

upgradePicker_impl :: GDInstruction -> IO (Bool)
upgradePicker_impl this = do
    javaCatchReturn $ do
        hoisted_N111553 <- (GDInstruction.p this 0)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N111553) (jget (this).base.selection))
        operation <- jpure ((Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)))
        frame <- (GDInstructionState.frameIndex ((jget (this).base.state)))
        matches <- newIORef =<< jpure (False :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            picker <- jpure ((jget ((jget layer)).upgradePicker))
            when (picker == GDUpgradePicker.eMPTY) $ do
                throwIO JavaContinue
            Control.Monad.void (GDUpgradePicker.input picker (jget (this).base.state) (jget layer))
            case operation of
                switchValue | switchValue == "IsOpen" -> do
                    assignedValue <- (GDUpgradePicker.isOpen picker)
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "WasCardPicked" -> do
                    assignedValue <- (GDUpgradePicker.wasPicked picker (frame))
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "IsCardPicked" -> do
                    hoisted_N112165 <- (GDInstruction.s this 1)
                    assignedValue <- (GDUpgradePicker.picked picker (frame) (hoisted_N112165))
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "WasRerolled" -> do
                    assignedValue <- (GDUpgradePicker.rerolled picker (frame))
                    jset matches (((jget matches) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "Clear" -> do
                    Control.Monad.void (GDUpgradePicker.clear picker)
                    pure ()
                switchValue | switchValue == "AddCard" -> do
                    hoisted_N112354 <- (GDInstruction.s this 1)
                    hoisted_N112377 <- (GDInstruction.s this 2)
                    hoisted_N112400 <- (GDInstruction.s this 3)
                    hoisted_N112423 <- (GDInstruction.s this 4)
                    hoisted_N112446 <- (GDInstruction.s this 5)
                    hoisted_N112469 <- (GDInstruction.s this 6)
                    hoisted_N112492 <- (GDInstruction.s this 7)
                    Control.Monad.void (GDUpgradePicker.add picker (hoisted_N112354) (hoisted_N112377) (hoisted_N112400) (hoisted_N112423) (hoisted_N112446) (hoisted_N112469) (hoisted_N112492))
                    pure ()
                switchValue | switchValue == "SetTitle" -> do
                    assignedValue <- (GDInstruction.s this 1)
                    jset (picker).title (assignedValue)
                    pure ()
                switchValue | switchValue == "SetSubtitle" -> do
                    assignedValue <- (GDInstruction.s this 1)
                    jset (picker).subtitle (assignedValue)
                    pure ()
                switchValue | switchValue == "SetRerollText" -> do
                    assignedValue <- (GDInstruction.s this 1)
                    jset (picker).rerollText (assignedValue)
                    pure ()
                switchValue | switchValue == "SetRerollCount" -> do
                    hoisted_N112822 <- (GDInstruction.n this 1)
                    jset (picker).rerolls ((jmax (0) (jd2i hoisted_N112822)))
                    pure ()
                switchValue | switchValue == "Open" -> do
                    Control.Monad.void (GDUpgradePicker.open picker (jget (this).base.state))
                    pure ()
                switchValue | switchValue == "Close" -> do
                    Control.Monad.void (GDUpgradePicker.close picker (jget (this).base.state))
                    pure ()
                _ -> do
                    javaReturn (False :: Bool)
            jset matches (True)
        jpure (((jget (this).inverted) /= (jget matches)))


-- throws Exception
inventory :: (JavaObjectClass this_) => this_ -> IO (Bool)
inventory object_ = jmethod object_ "inventory" (\() -> (inventory_impl (javaCast object_ :: GDInstruction))) ()

inventory_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
inventory_super object_ = (inventory_impl (javaCast object_ :: GDInstruction))

inventory_impl :: GDInstruction -> IO (Bool)
inventory_impl this = do
    javaCatchReturn $ do
        hoisted_N113163 <- (GDInstruction.p this 0)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N113163) (jget (this).base.selection))
        op <- jpure ((Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)))
        matched <- newIORef =<< jpure (False :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            shop <- jpure ((jget ((jget layer)).shop))
            when (shop == GDShopDialog.eMPTY) $ do
                throwIO JavaContinue
            Control.Monad.void (GDShopDialog.input shop (jget (this).base.state) (jget layer))
            source <- newIORef =<< jpure ("")
            values <- newIORef =<< jpure (javaNull)
            path <- newIORef =<< jpure ("")
            id <- newIORef =<< jpure ("")
            item <- newIORef =<< jpure (javaNull)
            case op of
                switchValue | switchValue == "IsOpen" -> do
                    assignedValue <- (GDGameLayer.isVisible ((jget layer)))
                    jset matched (((jget matched) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "IsItemBought" -> do
                    jset matched (((jget matched) || (Prelude.not (Prelude.null (jio (GDShopDialog.bought shop))))))
                    throwIO JavaContinue
                switchValue | switchValue == "WasItemBought" -> do
                    hoisted_N113866 <- (GDShopDialog.bought shop)
                    hoisted_N113888 <- (GDInstruction.s this 1)
                    jset matched (((jget matched) || (hoisted_N113866 == (hoisted_N113888))))
                    throwIO JavaContinue
                switchValue | switchValue == "IsPurchaseFailed" -> do
                    jset matched (((jget matched) || (Prelude.not (Prelude.null (jio (GDShopDialog.failure shop))))))
                    throwIO JavaContinue
                switchValue | switchValue == "WasClosed" -> do
                    hoisted_N114050 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                    assignedValue <- (GDShopDialog.closed shop (hoisted_N114050))
                    jset matched (((jget matched) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "IsItemLocked" -> do
                    hoisted_N114145 <- (GDInstruction.s this 1)
                    hoisted_N114125 <- (GDShopDialog.known shop (hoisted_N114145))
                    jset matched (((jget matched) || (hoisted_N114125 && (jget ((jio (GDShopDialog.item shop (jio (GDInstruction.s this 1))))).locked))))
                    throwIO JavaContinue
                switchValue | switchValue == "Open" -> do
                    hoisted_N114283 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                    Control.Monad.void (GDShopDialog.open shop (jget layer) (hoisted_N114283))
                    pure ()
                switchValue | switchValue == "Amount" -> do
                    hoisted_N114369 <- (GDShopDialog.amount_j0 shop)
                    assignedValue <- (GDInstruction.matches this (Prelude.fromIntegral hoisted_N114369) 1)
                    jset matched (((jget matched) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "SetAmount" -> do
                    hoisted_N114464 <- (GDShopDialog.amount_j0 shop)
                    hoisted_N114447 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral hoisted_N114464) 1)
                    Control.Monad.void (GDShopDialog.amount_j1 shop (jd2i hoisted_N114447))
                    pure ()
                switchValue | switchValue == "SetAmountInstantly" -> do
                    hoisted_N114548 <- (GDInstruction.n this 1)
                    Control.Monad.void (GDShopDialog.amount_j1 shop (jd2i hoisted_N114548))
                    pure ()
                switchValue | switchValue == "SetMoney" -> do
                    hoisted_N114621 <- (GDInstruction.s this 1)
                    hoisted_N114648 <- (GDInstruction.n this 2)
                    Control.Monad.void (GDShopDialog.money_j2 shop (hoisted_N114621) (jd2i hoisted_N114648))
                    pure ()
                switchValue | switchValue == "AddItem" -> do
                    hoisted_N114721 <- (GDInstruction.s this 1)
                    hoisted_N114744 <- (GDInstruction.s this 2)
                    hoisted_N114767 <- (GDInstruction.s this 3)
                    hoisted_N114794 <- (GDInstruction.n this 4)
                    hoisted_N114821 <- (GDInstruction.s this 5)
                    hoisted_N114844 <- (GDInstruction.s this 6)
                    Control.Monad.void (GDShopDialog.add shop (hoisted_N114721) (hoisted_N114744) (hoisted_N114767) (jd2i hoisted_N114794) (hoisted_N114821) (hoisted_N114844))
                    pure ()
                switchValue | switchValue == "AddItemsFromVariable" -> do
                    assignedValue <- (GDInstruction.p this 1)
                    jset source (assignedValue)
                    hoisted_N114961 <- (GDInstructionOperands.owner this (jget source))
                    assignedValue <- (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N114961) (jget source))
                    jset values (assignedValue)
                    i <- newIORef =<< jpure (0 :: Int)
                    fix $ \loop -> pure () >>= \() -> when (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget values) (javaToString (jget i)))) $ javaIteration (do { jset i (jint ((jget i) + 1)); loop }) $ do
                        row <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget values) (javaToString (jget i)))
                        hoisted_N115134 <- (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) row "Id"))))
                        hoisted_N115189 <- (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) row "Title"))))
                        hoisted_N115244 <- (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) row "Description"))))
                        hoisted_N115303 <- (GDInstructionOperands.numericVariable this row "Price")
                        hoisted_N115341 <- (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) row "Icon"))))
                        hoisted_N115396 <- (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) row "Category"))))
                        Control.Monad.void (GDShopDialog.add shop (hoisted_N115134) (hoisted_N115189) (hoisted_N115244) (jd2i hoisted_N115303) (hoisted_N115341) (hoisted_N115396))
                    pure ()
                switchValue | switchValue == "SaveToVariable" || switchValue == "LoadFromVariable" -> do
                    hoisted_N115622 <- (GDInstruction.p this 1)
                    jset path ((jconcatStrings [(hoisted_N115622), (".ShopInventory")]))
                    if ("SaveToVariable" == op) then do
                        hoisted_N115895 <- (GDInstructionOperands.owner this (jget path))
                        hoisted_N115933 <- (GDShopDialog.save shop)
                        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N115895) (jget path) (hoisted_N115933))
                    else (GDInstructionVariables.has ((jget (this).base.variables)) (jio (GDInstructionOperands.owner this (jget path))) (jget path)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        hoisted_N115815 <- (GDInstructionOperands.owner this (jget path))
                        hoisted_N115779 <- (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N115815) (jget path)))))
                        Control.Monad.void (GDShopDialog.load shop (hoisted_N115779))
                    pure ()
                _ -> do
                    assignedValue <- (GDInstruction.s this 1)
                    jset id (assignedValue)
                    (GDShopDialog.known shop (jget id)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        throwIO JavaContinue
                    assignedValue <- (fmap (\value_ -> javaCast value_ :: GDShopDialogItem.GDShopDialogItem) (GDShopDialog.item shop (jget id)))
                    jset item (assignedValue)
                    case op of
                        switchValue | switchValue == "SetItemMaxLevel" -> do
                            hoisted_N116183 <- (GDInstruction.n this 2)
                            jset ((jget item)).max ((jmax (0) (jd2i hoisted_N116183)))
                            pure ()
                        switchValue | switchValue == "SetItemLevel" -> do
                            hoisted_N116289 <- (GDInstruction.n this 2)
                            jset ((jget item)).level ((jmax (0) (jd2i hoisted_N116289)))
                            pure ()
                        switchValue | switchValue == "SetItemPriceMultiplier" -> do
                            hoisted_N116396 <- (GDInstruction.n this 2)
                            jset ((jget item)).multiplier ((jmax (0 :: Double) (hoisted_N116396)))
                            pure ()
                        switchValue | switchValue == "SetItemCurrency" -> do
                            assignedValue <- (GDInstruction.s this 2)
                            jset ((jget item)).currency (assignedValue)
                            pure ()
                        switchValue | switchValue == "SetItemCanBeEquipped" -> do
                            hoisted_N116566 <- (GDInstruction.p this 2)
                            jset ((jget item)).equip ((("yes" == (hoisted_N116566)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)) == "true")))
                            pure ()
                        switchValue | switchValue == "EquipItem" -> do
                            Control.Monad.void (GDShopDialog.equip shop (javaCast (jget item)))
                            pure ()
                        switchValue | switchValue == "LockItem" -> do
                            hoisted_N116761 <- (GDInstruction.p this 2)
                            jset ((jget item)).locked ((("yes" == (hoisted_N116761)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)) == "true")))
                            assignedValue <- (GDInstruction.s this 3)
                            jset ((jget item)).lockReason (assignedValue)
                            pure ()
                        _ -> do
                            javaReturn (False :: Bool)
                    pure ()
            jset matched (True)
        jpure (((jget (this).inverted) /= (jget matched)))


-- throws Exception
dialog :: (JavaObjectClass this_) => this_ -> IO (Bool)
dialog object_ = jmethod object_ "dialog" (\() -> (dialog_impl (javaCast object_ :: GDInstruction))) ()

dialog_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
dialog_super object_ = (dialog_impl (javaCast object_ :: GDInstruction))

dialog_impl :: GDInstruction -> IO (Bool)
dialog_impl this = do
    javaCatchReturn $ do
        when ((jget (this).type_) == "SettingsDialog::IsToggleOn") $ do
            hoisted_N117112 <- jpure ((jget (this).inverted))
            hoisted_N117153 <- jpure ((jget (this).base.state))
            hoisted_N117172 <- (GDInstruction.s this 1)
            hoisted_N117136 <- (Values.number ((jget (hoisted_N117153).dialogs)) (hoisted_N117172))
            javaReturn ((hoisted_N117112 /= ((hoisted_N117136 >= 0.5))) :: Bool)
        when ((jget (this).type_) == "SettingsDialog::ChoiceValue") $ do
            hoisted_N117259 <- jpure ((jget (this).inverted))
            hoisted_N117320 <- jpure ((jget (this).base.state))
            hoisted_N117339 <- (GDInstruction.s this 3)
            hoisted_N117302 <- (Values.label ((jget (hoisted_N117320).dialogs)) (hoisted_N117339))
            hoisted_N117366 <- (GDInstruction.s this 2)
            hoisted_N117394 <- (GDInstruction.p this 1)
            hoisted_N117274 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare hoisted_N117302 (hoisted_N117366)) - 1)) (hoisted_N117394) (0 :: Double))
            javaReturn ((hoisted_N117259 /= hoisted_N117274) :: Bool)
        hoisted_N117451 <- (GDInstruction.p this 0)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N117451) (jget (this).base.selection))
        operation <- jpure ((Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)))
        matched <- newIORef =<< jpure (False :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            dialog <- jpure ((jget ((jget layer)).dialog))
            when (dialog == GDSettingsDialog.eMPTY) $ do
                throwIO JavaContinue
            Control.Monad.void (GDSettingsDialog.input dialog (jget (this).base.state) (jget layer))
            case operation of
                switchValue | switchValue == "AddSlider" -> do
                    hoisted_N117844 <- jpure ((jget (this).base.state))
                    hoisted_N117860 <- (GDInstruction.s this 1)
                    hoisted_N117883 <- (GDInstruction.s this 2)
                    hoisted_N117908 <- (GDInstruction.n this 3)
                    hoisted_N117935 <- (GDInstruction.n this 4)
                    hoisted_N117962 <- (GDInstruction.n this 5)
                    hoisted_N117989 <- (GDInstruction.n this 6)
                    hoisted_N118014 <- (GDInstruction.s this 7)
                    hoisted_N118037 <- (GDInstruction.s this 8)
                    Control.Monad.void (GDSettingsDialog.slider dialog hoisted_N117844 (hoisted_N117860) (hoisted_N117883) (hoisted_N117908) (hoisted_N117935) (hoisted_N117962) (hoisted_N117989) (hoisted_N118014) (hoisted_N118037))
                    pure ()
                switchValue | switchValue == "AddChoice" -> do
                    hoisted_N118106 <- jpure ((jget (this).base.state))
                    hoisted_N118122 <- (GDInstruction.s this 1)
                    hoisted_N118145 <- (GDInstruction.s this 2)
                    hoisted_N118168 <- (GDInstruction.s this 3)
                    hoisted_N118195 <- (GDInstruction.n this 4)
                    hoisted_N118222 <- (GDInstruction.s this 5)
                    Control.Monad.void (GDSettingsDialog.choice dialog hoisted_N118106 (hoisted_N118122) (hoisted_N118145) (hoisted_N118168) (jd2i hoisted_N118195) (hoisted_N118222))
                    pure ()
                switchValue | switchValue == "AddToggle" -> do
                    hoisted_N118291 <- jpure ((jget (this).base.state))
                    hoisted_N118307 <- (GDInstruction.s this 1)
                    hoisted_N118330 <- (GDInstruction.s this 2)
                    hoisted_N118374 <- (GDInstruction.p this 3)
                    hoisted_N118443 <- (GDInstruction.s this 4)
                    Control.Monad.void (GDSettingsDialog.toggle dialog hoisted_N118291 (hoisted_N118307) (hoisted_N118330) ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N118374)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 3)) == "true")) (hoisted_N118443))
                    pure ()
                switchValue | switchValue == "SetDescription" -> do
                    hoisted_N118512 <- (GDInstruction.s this 1)
                    hoisted_N118535 <- (GDInstruction.s this 2)
                    Control.Monad.void (GDSettingsDialog.describe dialog (hoisted_N118512) (hoisted_N118535))
                    pure ()
                switchValue | switchValue == "Open" -> do
                    Control.Monad.void (GDSettingsDialog.open dialog (jget (this).base.state) (jget layer))
                    pure ()
                switchValue | switchValue == "IsOpen" -> do
                    assignedValue <- (GDGameLayer.isVisible ((jget layer)))
                    jset matched (((jget matched) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "WasClosed" -> do
                    hoisted_N118752 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                    assignedValue <- (GDSettingsDialog.wasClosed dialog (hoisted_N118752))
                    jset matched (((jget matched) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "WasAnySettingChanged" -> do
                    hoisted_N118844 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                    assignedValue <- (GDSettingsDialog.changed dialog (hoisted_N118844))
                    jset matched (((jget matched) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "IsSelectionMoved" -> do
                    hoisted_N118936 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                    assignedValue <- (GDSettingsDialog.moved dialog (hoisted_N118936))
                    jset matched (((jget matched) || assignedValue))
                    throwIO JavaContinue
                switchValue | switchValue == "IsButtonClicked" -> do
                    hoisted_N119026 <- (GDInstruction.s this 1)
                    assignedValue <- (GDSettingsDialog.clicked dialog (hoisted_N119026))
                    jset matched (((jget matched) || assignedValue))
                    throwIO JavaContinue
                _ -> do
                    javaReturn (False :: Bool)
            jset matched (True)
        jpure (((jget (this).inverted) /= (jget matched)))


withAbsorptionSlots :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDInstruction)
withAbsorptionSlots object_ a1 a2 = jmethod object_ "withAbsorptionSlots" (\() -> (withAbsorptionSlots_impl (javaCast object_ :: GDInstruction))) () a1 a2

withAbsorptionSlots_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDInstruction)
withAbsorptionSlots_super object_ a1 a2 = (withAbsorptionSlots_impl (javaCast object_ :: GDInstruction)) a1 a2

withAbsorptionSlots_impl :: GDInstruction -> Int -> Int -> IO (GDInstruction)
withAbsorptionSlots_impl this !source !target = do
        jset (this).absorptionSource (source)
        jset (this).absorptionTarget (target)
        jpure (this)


-- throws Exception
execute_j2 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
execute_j2 object_ a1 a2 = jmethod object_ "execute_2" (\() -> (execute_j2_impl (javaCast object_ :: GDInstruction))) () a1 a2

execute_j2_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
execute_j2_super object_ a1 a2 = (execute_j2_impl (javaCast object_ :: GDInstruction)) a1 a2

execute_j2_impl :: GDInstruction -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
execute_j2_impl this !index picked = do
    javaCatchReturn $ do
        jset (this).base.context (picked)
        Control.Monad.void (ArrayList.clear ((jget (this).base.selection)))
        jset (this).base.selected (0)
        when ((Prelude.not (Prelude.null (jget (this).directoryResult))) && (Prelude.not (jtoObject (GDDirectories.oK) == jtoObject ((jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) (jget (this).directoryResult))))))) $ do
            javaReturn (False :: Bool)
        when (((((jget (this).type_) == "Absorbus::PlaceImage") || ((jget (this).type_) == "Absorbus::RemoveWithImage")) || ((jget (this).type_) == "Absorbus::Absorb")) || ((jget (this).type_) == "Absorbus::AreGoingNearer")) $ do
            hoisted_N119867 <- jpure ((jget (this).inverted))
            hoisted_N119882 <- (GDAbsorbus.execute this (jget (this).type_) picked (jget (this).absorptionSource) (jget (this).absorptionTarget))
            javaReturn ((hoisted_N119867 /= hoisted_N119882) :: Bool)
        when (Data.List.isPrefixOf "JointConnector::" (jget (this).type_)) $ do
            javaReturn =<< (GDJointConnector.execute this (jget (this).type_) picked index)
        when (((jget (this).type_) == "DungeonGenerator::GenerateDungeonRooms") || ((jget (this).type_) == "DungeonGenerator::GenerateDungeonCave")) $ do
            javaReturn =<< (GDDungeonGenerator.generate this (Data.List.isSuffixOf "Cave" (jget (this).type_)) (jget (this).namedObjects) (jget (this).dungeonImages))
        when ((jget (this).type_) == "DungeonGenerator::IsRoomEntrance") $ do
            hoisted_N120316 <- (GDInstruction.p this 1)
            Control.Monad.void (GDInstructionOperands.collect this (hoisted_N120316) (jget (this).base.selection))
            hoisted_N120366 <- jpure ((jget (this).inverted))
            hoisted_N120395 <- (ArrayList.isEmpty ((jget (this).base.selection)))
            javaReturn ((hoisted_N120366 /= (((Prelude.not hoisted_N120395) && ((jio (GDInstructionOperands.numericVariable this (jget ((jio (GDInstructionOperands.sourceLayer this (jget (this).base.selection)))).gdObject) "__DungeonGenerator.IsRoomEntrance")) /= ((0 :: Double)))))) :: Bool)
        when (Data.List.isPrefixOf "DialogueTree::" (jget (this).type_)) $ do
            hoisted_N120564 <- jpure ((jget (this).inverted))
            hoisted_N120597 <- jpure ((jget (this).base.state))
            hoisted_N120665 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
            hoisted_N120579 <- (GDDialogueTree.execute ((jget (hoisted_N120597).dialogue)) this (Prelude.drop (Prelude.length "DialogueTree::") (jget (this).type_)) (hoisted_N120665))
            javaReturn ((hoisted_N120564 /= hoisted_N120579) :: Bool)
        when (Data.List.isPrefixOf "BoidsMovement::BoidsMovement::" (jget (this).type_)) $ do
            operation <- jpure ((Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)))
            if ("MoveToObject" == operation) then do
                hoisted_N122231 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N122231) (jget (this).base.selection))
                (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn (False :: Bool)
                hoisted_N122338 <- (ArrayList.get ((jget (this).base.selection)) 0)
                target <- newIORef =<< jpure ((javaCast hoisted_N122338 :: GDGameLayer.GDGameLayer))
                hoisted_N122410 <- (GDInstruction.p this 0)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N122410) (jget (this).base.selection))
                weight <- (GDInstruction.n this 3)
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \bird -> javaIteration (pure ()) $ do
                    Control.Monad.void (GDFlock.seek_j3 ((jget ((jget (this).base.state)).flock)) (jget bird) (jget target) weight)
            else if ("MoveToPosition" == operation) then do
                x <- (GDInstruction.n this 2)
                y <- (GDInstruction.n this 3)
                weight <- (GDInstruction.n this 4)
                hoisted_N122028 <- (GDInstruction.p this 0)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N122028) (jget (this).base.selection))
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \bird -> javaIteration (pure ()) $ do
                    Control.Monad.void (GDFlock.seek_j4 ((jget ((jget (this).base.state)).flock)) (jget bird) x y weight)
            else if ("AvoidObject" == operation) then do
                radius <- (GDInstruction.n this 3)
                weight <- (GDInstruction.n this 4)
                obstacles <- (ArrayList.new_)
                hoisted_N121467 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N121467) obstacles)
                hoisted_N121520 <- (GDInstruction.p this 0)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N121520) (jget (this).base.selection))
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \bird -> javaIteration (pure ()) $ do
                    jpure (obstacles) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \obstacle -> javaIteration (pure ()) $ do
                        readIORef bird >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget obstacle)) $ do
                            hoisted_N121632 <- jpure ((jget (this).base.state))
                            hoisted_N121663 <- (GDObject.centerX ((jget ((jget obstacle)).gdObject)))
                            hoisted_N121698 <- (GDObject.centerY ((jget ((jget obstacle)).gdObject)))
                            Control.Monad.void (GDFlock.avoid ((jget (hoisted_N121632).flock)) (jget bird) (Prelude.fromIntegral hoisted_N121663) (Prelude.fromIntegral hoisted_N121698) radius weight)
            else when (Data.List.isPrefixOf "Set" operation) $ do
                hoisted_N120993 <- (GDInstruction.p this 0)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N120993) (jget (this).base.selection))
                key <- newIORef =<< jpure ((Prelude.drop 3 operation))
                value <- (GDInstruction.n this 2)
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \bird -> javaIteration (pure ()) $ do
                    Control.Monad.void (GDFlock.set ((jget ((jget (this).base.state)).flock)) (jget bird) (jget key) value)
            javaReturn (True :: Bool)
        when (((jget (this).type_) == "GameOverDialog::GameOverDialog::SetScore") || ((jget (this).type_) == "GameOverDialog::GameOverDialog::IsRetryClicked")) $ do
            hoisted_N122746 <- (GDInstruction.p this 0)
            Control.Monad.void (GDInstructionOperands.collect this (hoisted_N122746) (jget (this).base.selection))
            accepted <- newIORef =<< jpure (False :: Bool)
            jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \dialogLayer -> javaIteration (pure ()) $ do
                gameOver <- jpure ((jget ((jget dialogLayer)).gameOverDialog))
                when (gameOver == GDGameOverDialog.eMPTY) $ do
                    throwIO JavaContinue
                if (Data.List.isSuffixOf "::SetScore" (jget (this).type_)) then do
                    hoisted_N123069 <- (GDInstruction.n this 1)
                    Control.Monad.void (GDGameOverDialog.setScore gameOver (jd2i hoisted_N123069))
                    jset accepted (True)
                else do
                    assignedValue <- (GDGameOverDialog.retryClicked gameOver (jget (this).base.state) (jget dialogLayer))
                    jset accepted (((jget accepted) || assignedValue))
            javaReturn (((jget (this).inverted) /= (jget accepted)) :: Bool)
        readIORef ((jget ((jget (this).base.state)).quests)).enabled >>= \javaGuardValue_ -> when (javaGuardValue_ && ((((((((Data.List.isPrefixOf "InventoryUI::" (jget (this).type_)) || (Data.List.isPrefixOf "Objectives::" (jget (this).type_))) || (Data.List.isPrefixOf "ObjectiveMarker::" (jget (this).type_))) || (Data.List.isPrefixOf "PauseMenu::PauseDialog::" (jget (this).type_))) || ((jget (this).type_) == "Inventories::SetItemCount")) || ((jget (this).type_) == "Inventories::SetIsItemEquipped")) || ((jget (this).type_) == "Inventories::RemoveItem")))) $ do
            hoisted_N123550 <- jpure ((jget (this).inverted))
            hoisted_N123565 <- (GDQuestUI.process ((jget ((jget (this).base.state)).quests)) this (jget (this).type_))
            javaReturn ((hoisted_N123550 /= hoisted_N123565) :: Bool)
        when (Data.List.isPrefixOf "CharacterSelector::CharacterSelector::" (jget (this).type_)) $ do
            hoisted_N123689 <- (GDInstruction.p this 0)
            Control.Monad.void (GDInstructionOperands.collect this (hoisted_N123689) (jget (this).base.selection))
            operation <- jpure ((Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)))
            matched <- newIORef =<< jpure (False :: Bool)
            jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
                readIORef ((jget layer)).characterSelector >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDCharacterSelector.eMPTY) $ do
                    assignedValue <- (GDCharacterSelector.process ((jget ((jget layer)).characterSelector)) this (jget layer) operation)
                    jset matched (((jget matched) || assignedValue))
            javaReturn (((jget (this).inverted) /= (jget matched)) :: Bool)
        when (Data.List.isPrefixOf "WeaponHUD::WeaponHUD::" (jget (this).type_)) $ do
            javaReturn =<< (GDInstruction.weaponHud this)
        when (Data.List.isPrefixOf "UpgradePicker::UpgradePicker::" (jget (this).type_)) $ do
            javaReturn =<< (GDInstruction.upgradePicker this)
        when (Data.List.isPrefixOf "DialogueBox::DialogueBox::" (jget (this).type_)) $ do
            javaReturn =<< (GDInstruction.dialogueBox this)
        when ((jget (this).type_) == "FlashTransitionPainter::FlashTransitionPainter::PaintEffect") $ do
            javaReturn =<< (GDInstruction.transition this True)
        when ((jget (this).type_) == "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd") $ do
            javaReturn =<< (GDInstruction.transition this False)
        when ((Data.List.isPrefixOf "Shop::ShopDialog::" (jget (this).type_)) || (Data.List.isPrefixOf "Shop::CurrencyCounter::" (jget (this).type_))) $ do
            javaReturn =<< (GDInstruction.inventory this)
        when ((jget (this).type_) == "FloatingText::FloatingText::SetText") $ do
            hoisted_N124587 <- (GDInstruction.p this 0)
            Control.Monad.void (GDInstructionOperands.collect this (hoisted_N124587) (jget (this).base.selection))
            (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (False :: Bool)
            hoisted_N124726 <- (ArrayList.size ((jget (this).base.selection)))
            hoisted_N124694 <- (ArrayList.get ((jget (this).base.selection)) (jint (hoisted_N124726 - 1)))
            label <- jpure ((javaCast hoisted_N124694 :: GDGameLayer.GDGameLayer))
            assignedValue <- (GDInstruction.s this 2)
            jset (label).floatingLabel (assignedValue)
            hoisted_N124855 <- jpure ((jget (this).base.state))
            hoisted_N124904 <- (GDGameLayer.getYP label)
            hoisted_N124926 <- jpure ((jget (this).noticeDistance))
            hoisted_N124948 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
            Control.Monad.void (GDPositionTweens.start ((jget (hoisted_N124855).tweens)) label "Notice" False (((Prelude.fromIntegral hoisted_N124904)) - hoisted_N124926) "easeOutQuad" (hoisted_N124948) (jd2l ((((1000 :: Double)) * (jget (this).noticeSeconds)))) True)
            javaReturn (True :: Bool)
        when ((Data.List.isPrefixOf "SettingsDialog::" (jget (this).type_)) || (Data.List.isPrefixOf "PauseMenu::PauseDialog::" (jget (this).type_))) $ do
            javaReturn =<< (GDInstruction.dialog this)
        when (Data.List.isPrefixOf "TitleMenu::TitleMenu::" (jget (this).type_)) $ do
            name <- (GDInstruction.p this 0)
            Control.Monad.void (GDInstructionOperands.collect this name (jget (this).base.selection))
            check <- jpure ((Data.List.isSuffixOf "::WasAnyButtonClicked" (jget (this).type_)))
            clicked <- newIORef =<< jpure (False :: Bool)
            jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
                menu <- jpure ((jget ((jget layer)).titleMenu))
                when (menu == GDTitleMenu.eMPTY) $ do
                    throwIO JavaContinue
                if (check && (jio (GDTitleMenu.input menu (jget (this).base.state) (jget layer)))) then do
                    hoisted_N125920 <- jpure ((jget (this).base.state))
                    hoisted_N125949 <- (GDTitleMenu.clicked menu)
                    Control.Monad.void (HashMap.put ((jget (hoisted_N125920).titleClicks)) name (hoisted_N125949))
                    jset clicked (True)
                else if (Data.List.isSuffixOf "::SetButtonEnabled" (jget (this).type_)) then do
                    hoisted_N125775 <- (GDInstruction.s this 1)
                    hoisted_N125819 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDTitleMenu.enable menu (hoisted_N125775) ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N125819)) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)))))
                else when ((Data.List.isSuffixOf "::ShowMenu" (jget (this).type_)) || (Data.List.isSuffixOf "::HideMenu" (jget (this).type_))) $ do
                    Control.Monad.void (GDTitleMenu.show menu (jget layer) (Data.List.isSuffixOf "::ShowMenu" (jget (this).type_)))
            when (check && (Prelude.not (jget clicked))) $ do
                Control.Monad.void (HashMap.remove ((jget ((jget (this).base.state)).titleClicks)) name)
            javaReturn (((Prelude.not check) || ((jget (this).inverted) /= (jget clicked))) :: Bool)
        when ((jlength (jget (this).choiceBounds)) > 0) $ do
            Control.Monad.void (GDInstructionOperands.collect this (jget (this).choiceName) (jget (this).base.selection))
            jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \choice -> javaIteration (pure ()) $ do
                (GDInstructionState.choiceClicked ((jget (this).base.state)) (jget choice) (jget (this).choiceBounds)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn ((Prelude.not (jget (this).inverted)) :: Bool)
            javaReturn ((jget (this).inverted) :: Bool)
        when (("RTSUnitSelection::IsSelected" == (jget (this).type_)) || ("RTSUnitSelection::IsPreSelected" == (jget (this).type_))) $ do
            hoisted_N126566 <- (GDInstruction.p this 1)
            Control.Monad.void (GDInstructionOperands.collect this (hoisted_N126566) (jget (this).base.selection))
            pending <- jpure ((Data.List.isSuffixOf "::IsPreSelected" (jget (this).type_)))
            jpure (picked) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \unit -> javaIteration (pure ()) $ do
                when (((jget unit) /= javaNull) && (jio (ArrayList.contains ((jget (this).base.selection)) (jget unit)))) $ do
                    hoisted_N126759 <- jpure ((jget (this).inverted))
                    hoisted_N126774 <- (GDRtsSelection.contains ((jget ((jget (this).base.state)).unitSelection)) (jget unit) pending)
                    javaReturn ((hoisted_N126759 /= hoisted_N126774) :: Bool)
            forM_ [0 .. (jio (ArrayList.size ((jget (this).base.selection)))) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N126908 <- (ArrayList.get ((jget (this).base.selection)) i)
                candidate <- newIORef =<< jpure ((javaCast hoisted_N126908 :: GDGameLayer.GDGameLayer))
                when ((index >= 0) && (i /= index)) $ do
                    throwIO JavaContinue
                readIORef (this).inverted >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jio (GDRtsSelection.contains ((jget ((jget (this).base.state)).unitSelection)) (jget candidate) pending))) $ do
                    javaReturn (True :: Bool)
            javaReturn (False :: Bool)
        when ((jget (this).type_) == "TileMapTools::TileIdAtObject") $ do
            javaReturn =<< (GDInstruction.gridCell this)
        readIORef (this).sceneConditionArguments >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
            javaReturn =<< (GDInstruction.evaluateSceneCondition this index picked)
        name <- (GDInstruction.p this 0)
        masks <- newIORef =<< jpure (javaNull)
        painters <- newIORef =<< jpure (javaNull)
        beforeFlag <- newIORef =<< jpure (javaNull)
        sceneFlag <- newIORef =<< jpure (False :: Bool)
        flagValue <- newIORef =<< jpure (javaNull)
        actualFlag <- newIORef =<< jpure (False :: Bool)
        owner <- newIORef =<< jpure (javaNull)
        children <- newIORef =<< jpure (javaNull)
        key <- newIORef =<< jpure ("")
        destination <- newIORef =<< jpure ("")
        globalFlag <- newIORef =<< jpure (javaNull)
        activeFlag <- newIORef =<< jpure (False :: Bool)
        playback <- newIORef =<< jpure (javaNull)
        music <- newIORef =<< jpure (javaNull)
        angleLayer <- newIORef =<< jpure ("")
        previousAngle <- newIORef =<< jpure (0.0 :: Double)
        angleValue <- newIORef =<< jpure (0.0 :: Double)
        channel <- newIORef =<< jpure (0 :: Int)
        soundIndex <- newIORef =<< jpure (0 :: Int)
        stringField <- newIORef =<< jpure ("")
        stringOwner <- newIORef =<< jpure (javaNull)
        currentText <- newIORef =<< jpure ("")
        serialized <- newIORef =<< jpure ("")
        parsed <- newIORef =<< jpure (javaNull)
        destinationPath <- newIORef =<< jpure ("")
        destinationOwner <- newIORef =<< jpure (javaNull)
        globalTextPath <- newIORef =<< jpure ("")
        fieldDot <- newIORef =<< jpure (0 :: Int)
        rootField <- newIORef =<< jpure ("")
        textPath <- newIORef =<< jpure ("")
        textPrefix <- newIORef =<< jpure ("")
        numericPath <- newIORef =<< jpure ("")
        next <- newIORef =<< jpure (0.0 :: Double)
        accumulate <- newIORef =<< jpure (False :: Bool)
        stored <- newIORef =<< jpure (0.0 :: Double)
        prior <- newIORef =<< jpure (0.0 :: Double)
        result <- newIORef =<< jpure (0.0 :: Double)
        previous <- newIORef =<< jpure (0.0 :: Double)
        operand <- newIORef =<< jpure (0.0 :: Double)
        horizontal <- newIORef =<< jpure (False :: Bool)
        touchScreenFactory <- newIORef =<< jpure (javaNull)
        matchRequired <- newIORef =<< jpure (False :: Bool)
        visibleOnly <- newIORef =<< jpure (False :: Bool)
        joystickPressed <- newIORef =<< jpure (False :: Bool)
        item <- newIORef =<< jpure ("")
        itemCount <- newIORef =<< jpure ("")
        destinationsForDistance <- newIORef =<< jpure (javaNull)
        distanceLimit <- newIORef =<< jpure (0.0 :: Double)
        sources <- newIORef =<< jpure (javaNull)
        linked <- newIORef =<< jpure (javaNull)
        foundLink <- newIORef =<< jpure (False :: Bool)
        linkedPartners <- newIORef =<< jpure (javaNull)
        partners <- newIORef =<< jpure (javaNull)
        sign <- newIORef =<< jpure (0 :: Int)
        scale <- newIORef =<< jpure (0.0 :: Double)
        layerScale <- newIORef =<< jpure (0.0 :: Double)
        (\switchAction_ -> switchAction_ >> javaThrow (JavaException "InternalError" "end of a value method")) $ Control.Exception.handle (\JavaBreak -> pure ()) $ do
            let switchStart_ = (case (jget (this).type_) of { switchValue | switchValue == "ObjectSlicer::SliceObjectIntoPieces" -> 0; switchValue | switchValue == "CreateByName" -> 1; switchValue | switchValue == "TileMapTools::SnapOnTile" || switchValue == "TileMapTools::SetTileIdAtObject" || switchValue == "TileMapTools::RemoveTileAtObject" -> 2; switchValue | switchValue == "RTSUnitSelection::RTSUnitSelection" -> 3; switchValue | switchValue == "RoomBasedCameraMovement::ActiveRoomChanged" -> 4; switchValue | switchValue == "RoomBasedCameraMovement::IsCameraMoving" -> 5; switchValue | switchValue == "RoomBasedCameraMovement::IsCameraZooming" -> 6; switchValue | switchValue == "RoomBasedCameraMovement::MoveCameraToActiveRoom" -> 7; switchValue | switchValue == "Noise::Create" -> 8; switchValue | switchValue == "Noise::SetSeed" -> 9; switchValue | switchValue == "Noise::SetFrequency" -> 10; switchValue | switchValue == "Noise::SetOctaves" -> 11; switchValue | switchValue == "Noise::SetPersistence" -> 12; switchValue | switchValue == "Noise::SetLacunarity" -> 13; switchValue | switchValue == "Checkpoints::SaveCheckpoint" || switchValue == "Checkpoints::CheckpointExist" || switchValue == "Checkpoints::LoadCheckpoint" -> 14; switchValue | switchValue == "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject" -> 15; switchValue | switchValue == "RectangularFloodFill::RectangularFloodFill" -> 16; switchValue | switchValue == "ChatBubble::ChatBubble::DrawChatBubble" || switchValue == "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag" -> 17; switchValue | switchValue == "SpriteMasking::Mask" -> 18; switchValue | switchValue == "SpriteMasking::MaskWithShapePainter" -> 19; switchValue | switchValue == "CurvedMovement::CreatePathFromSvg" -> 20; switchValue | switchValue == "CurvedMovement::ScalePath" -> 21; switchValue | switchValue == "SetSceneVariableAsBoolean" -> 22; switchValue | switchValue == "SceneVariableAsBoolean" -> 23; switchValue | switchValue == "ToggleSceneVariableAsBoolean" -> 24; switchValue | switchValue == "ToggleGlobalVariableAsBoolean" -> 25; switchValue | switchValue == "PushNumber" || switchValue == "SceneVariablePushNumber" -> 26; switchValue | switchValue == "GlobalVariablePushString" || switchValue == "PushString" -> 27; switchValue | switchValue == "ArrayTools::AppendAll" -> 28; switchValue | switchValue == "ArrayTools::ObjectShuffle" -> 29; switchValue | switchValue == "ArrayTools::Shuffle" || switchValue == "ArrayTools::Sort" -> 30; switchValue | switchValue == "VariableClearChildren" || switchValue == "ClearVariableChildren" -> 31; switchValue | switchValue == "SceneVariableRemoveAt" || switchValue == "GlobalVariableRemoveAt" -> 32; switchValue | switchValue == "SceneVariableChildCount" -> 33; switchValue | switchValue == "RemoveVariableAt" -> 34; switchValue | switchValue == "VariableRemoveChild" -> 35; switchValue | switchValue == "VariableChildExists2" -> 36; switchValue | switchValue == "VariableChildCount" -> 37; switchValue | switchValue == "CompareArgumentAsNumber" -> 38; switchValue | switchValue == "CopyVariableToArgument" || switchValue == "CopyVariableToArgument2" -> 39; switchValue | switchValue == "CopyArgumentToVariable2" -> 40; switchValue | switchValue == "SendAsyncRequest" -> 41; switchValue | switchValue == "UnloadFile" -> 42; switchValue | switchValue == "SpatialSound::SetSoundPosition" -> 43; switchValue | switchValue == "SpatialSound::SetListenerPosition" -> 44; switchValue | switchValue == "GlobalVariableAsBoolean" -> 45; switchValue | switchValue == "SetGlobalVariableAsBoolean" -> 46; switchValue | switchValue == "GlobalVolume" -> 47; switchValue | switchValue == "Toolbar::SelectedTool" -> 48; switchValue | switchValue == "Toolbar::SetTool" -> 49; switchValue | switchValue == "Toolbar::UpdateToolSelection" -> 50; switchValue | switchValue == "SetGlobalVolume" || switchValue == "ModGlobalVolume" -> 51; switchValue | switchValue == "SetSoundChannelPitch" || switchValue == "SetSoundChannelVolume" || switchValue == "SetMusicChannelVolume" || switchValue == "ModVolumeMusicCanal" || switchValue == "ModPitchMusicChannel" || switchValue == "ModPlayingOffsetMusicChannel" || switchValue == "ModPlayingOffsetSoundChannel" -> 52; switchValue | switchValue == "SoundChannelPlayingOffset" || switchValue == "MusicChannelPlayingOffset" -> 53; switchValue | switchValue == "SoundChannelPitch" -> 54; switchValue | switchValue == "StopSoundChannel" -> 55; switchValue | switchValue == "StopMusicChannel" -> 56; switchValue | switchValue == "UnloadAllAudio" -> 57; switchValue | switchValue == "MusicPlaying" -> 58; switchValue | switchValue == "MusicPaused" -> 59; switchValue | switchValue == "SoundChannelVolume" -> 60; switchValue | switchValue == "MusicChannelVolume" || switchValue == "MusicCanalVolume" -> 61; switchValue | switchValue == "FileSystem::MakeDirectory" || switchValue == "FileSystem.MakeDirectory" -> 62; switchValue | switchValue == "Screenshot::TakeScreenshot" -> 63; switchValue | switchValue == "ShowLayer" || switchValue == "HideLayer" -> 64; switchValue | switchValue == "LayerVisible" -> 65; switchValue | switchValue == "SetWindowTitle" -> 66; switchValue | switchValue == "SetAdaptGameResolutionAtRuntime" -> 67; switchValue | switchValue == "SetGameResolutionResizeMode" -> 68; switchValue | switchValue == "HideCursor" || switchValue == "CacheSouris" -> 69; switchValue | switchValue == "ShowCursor" || switchValue == "MontreSouris" -> 70; switchValue | switchValue == "IsMouseInsideCanvas" -> 71; switchValue | switchValue == "CameraBorderLeft" -> 72; switchValue | switchValue == "CameraBorderTop" -> 73; switchValue | switchValue == "CameraBorderRight" -> 74; switchValue | switchValue == "CameraBorderBottom" -> 75; switchValue | switchValue == "CameraAngle" -> 76; switchValue | switchValue == "SetCameraAngle" || switchValue == "RotateCamera" -> 77; switchValue | switchValue == "SetGameResolutionSize" -> 78; switchValue | switchValue == "FollowObjectsWithCamera::FollowObjectsWithCamera" || switchValue == "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera" -> 79; switchValue | switchValue == "CopyCameraSettings::CopyCameraSettings" -> 80; switchValue | switchValue == "TravelToRandomPositions::TravelToRandomPositions" -> 81; switchValue | switchValue == "Tween::TweenSceneVariableNumber3" -> 82; switchValue | switchValue == "Tween::TweenCameraPosition" -> 83; switchValue | switchValue == "ZoomCamera" -> 84; switchValue | switchValue == "SetCameraCenterX" -> 85; switchValue | switchValue == "SetCameraCenterY" -> 86; switchValue | switchValue == "ClampCamera" -> 87; switchValue | switchValue == "DragCameraWithPointer::DragCameraWithPointer" -> 88; switchValue | switchValue == "PauseMusicChannel" || switchValue == "ResumeMusicChannel" || switchValue == "RePlaySoundCanal" || switchValue == "PauseSoundCanal" || switchValue == "FadeMusicVolume" || switchValue == "FadeSoundVolume" -> 89; switchValue | switchValue == "MouseX" || switchValue == "CursorX" -> 90; switchValue | switchValue == "MouseY" || switchValue == "SourisY" -> 91; switchValue | switchValue == "SoundPaused" -> 92; switchValue | switchValue == "SoundStopped" -> 93; switchValue | switchValue == "SoundPlaying" -> 94; switchValue | switchValue == "VarScene" -> 95; switchValue | switchValue == "NumberVariable" -> 96; switchValue | switchValue == "StringVariable" -> 97; switchValue | switchValue == "SetStringVariable" -> 98; switchValue | switchValue == "JSONToVariableStructure2" || switchValue == "JSONToGlobalVariableStructure" -> 99; switchValue | switchValue == "ModVarGlobalTxt" -> 100; switchValue | switchValue == "ModVarGlobal" -> 101; switchValue | switchValue == "ModVarSceneTxt" -> 102; switchValue | switchValue == "ModVarScene" -> 103; switchValue | switchValue == "SetNumberVariable" -> 104; switchValue | switchValue == "PinchGesture::IsPinching" -> 105; switchValue | switchValue == "TouchX" || switchValue == "TouchY" -> 106; switchValue | switchValue == "HasTouchEnded" -> 107; switchValue | switchValue == "SystemInfo::HasTouchScreen" -> 108; switchValue | switchValue == "SystemInfo::IsPreview" -> 109; switchValue | switchValue == "AnyKeyReleased" -> 110; switchValue | switchValue == "VoiceRecognition::StartListening" -> 111; switchValue | switchValue == "VoiceRecognition::OnSuccess" -> 112; switchValue | switchValue == "VoiceRecognition::OnError" -> 113; switchValue | switchValue == "Gamepads::C_Any_Button_pressed" -> 114; switchValue | switchValue == "Gamepads::C_Button_released" -> 115; switchValue | switchValue == "SpriteMultitouchJoystick::StickForce" || switchValue == "SpriteMultitouchJoystick::StickAngle" -> 116; switchValue | switchValue == "Gamepads::StickForce" -> 117; switchValue | switchValue == "Gamepads::IsButtonJustPressed" -> 118; switchValue | switchValue == "Gamepads::C_any_button_released" -> 119; switchValue | switchValue == "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide" -> 120; switchValue | switchValue == "Player::IsSteppingOnFloor" -> 121; switchValue | switchValue == "MousePointerLock::RequestPointerLock" -> 122; switchValue | switchValue == "MousePointerLock::ExitPointerLock" -> 123; switchValue | switchValue == "MousePointerLock::isPointerActuallyLocked" -> 124; switchValue | switchValue == "MousePointerLock::isPointerLockUnavailable" -> 125; switchValue | switchValue == "MousePointerLock::isPointerLocked" || switchValue == "MousePointerLock::isEmulatingPointerLock" -> 126; switchValue | switchValue == "MousePointerLock::IsMoving" -> 127; switchValue | switchValue == "MousePointerLock::MovementX" || switchValue == "MousePointerLock::MovementY" -> 128; switchValue | switchValue == "MousePointerLock::TouchSpeedFactor" -> 129; switchValue | switchValue == "MousePointerLock::SetMovementX" -> 130; switchValue | switchValue == "MousePointerLock::SetMovementY" -> 131; switchValue | switchValue == "MousePointerLock::SetTouchSpeedFactor" -> 132; switchValue | switchValue == "CursorMovement::CursorIsMoving" -> 133; switchValue | switchValue == "CursorMovement::CursorStayStill" -> 134; switchValue | switchValue == "Gamepads::C_Controller_X_is_connected" -> 135; switchValue | switchValue == "Gamepads::C_Controller_type" -> 136; switchValue | switchValue == "Gamepads::C_Axis_pushed" || switchValue == "SpriteMultitouchJoystick::IsDirectionPushed4Way" -> 137; switchValue | switchValue == "Gamepads::C_Button_pressed" -> 138; switchValue | switchValue == "SpriteMultitouchJoystick::IsButtonPressed" -> 139; switchValue | switchValue == "BackButton::onBackButtonPressed" -> 140; switchValue | switchValue == "KeyFromTextPressed" || switchValue == "KeyPressed" -> 141; switchValue | switchValue == "DeviceVibration::StartVibration" -> 142; switchValue | switchValue == "DeviceVibration::StartVibrationPattern" -> 143; switchValue | switchValue == "SaveState::SetVariableSaveConfiguration" -> 144; switchValue | switchValue == "SaveState::SaveJustSucceeded" || switchValue == "SaveState::SaveJustFailed" || switchValue == "SaveState::LoadJustSucceeded" || switchValue == "SaveState::LoadJustFailed" -> 145; switchValue | switchValue == "SaveState::TimeSinceLastSave" || switchValue == "SaveState::TimeSinceLastLoad" -> 146; switchValue | switchValue == "DeviceSensors::ActivateOrientationListener" -> 147; switchValue | switchValue == "DeviceSensors::DeactivateOrientationListener" -> 148; switchValue | switchValue == "DeviceSensors::OrientationSensorActive" -> 149; switchValue | switchValue == "DeviceVibration::StopVibration" -> 150; switchValue | switchValue == "ResetTimer" -> 151; switchValue | switchValue == "NoCollisionPoint" || switchValue == "AnyCollisionPoint" -> 152; switchValue | switchValue == "NoCursorOnVisibleObject" || switchValue == "NoCursorOnObject" || switchValue == "CursorOnAny" -> 153; switchValue | switchValue == "NoJoystickPressed" || switchValue == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed" -> 154; switchValue | switchValue == "MouseButtonFromTextPressed" || switchValue == "SourisBouton" || switchValue == "MouseButtonPressed" -> 155; switchValue | switchValue == "SwipeGesture::EnableSwipeDetection" -> 156; switchValue | switchValue == "SwipeGesture::SetLayer" -> 157; switchValue | switchValue == "SwipeGesture::DrawSwipe" -> 158; switchValue | switchValue == "SwipeGesture::IsSwipeInProgress" -> 159; switchValue | switchValue == "SwipeGesture::HasSwipeJustEnded" -> 160; switchValue | switchValue == "SwipeGesture::SwipeDirection_4way" -> 161; switchValue | switchValue == "SwipeGesture::Distance" || switchValue == "SwipeGesture::Duration" -> 162; switchValue | switchValue == "AnyKeyPressed" -> 163; switchValue | switchValue == "NbObjet" -> 164; switchValue | switchValue == "KeyReleased" -> 165; switchValue | switchValue == "MouseButtonReleased" -> 166; switchValue | switchValue == "Physics2::GravityY" -> 167; switchValue | switchValue == "Physics2::PrismaticJointLimitsEnabled" || switchValue == "Physics2::PrismaticJointMotorEnabled" || switchValue == "Physics2::RevoluteJointLimitsEnabled" || switchValue == "Physics2::RevoluteJointMotorEnabled" || switchValue == "Physics2::WheelJointMotorEnabled" -> 168; switchValue | switchValue == "Physics2::DistanceJointDampingRatio" || switchValue == "Physics2::DistanceJointFrequency" || switchValue == "Physics2::DistanceJointLength" || switchValue == "Physics2::EnablePrismaticJointLimits" || switchValue == "Physics2::EnablePrismaticJointMotor" || switchValue == "Physics2::EnableRevoluteJointMotor" || switchValue == "Physics2::EnableWheelJointMotor" || switchValue == "Physics2::FrictionJointMaxForce" || switchValue == "Physics2::FrictionJointMaxTorque" || switchValue == "Physics2::GearJointRatio" || switchValue == "Physics2::MotorJointAngularOffset" || switchValue == "Physics2::MotorJointCorrectionFactor" || switchValue == "Physics2::MotorJointMaxForce" || switchValue == "Physics2::MotorJointMaxTorque" || switchValue == "Physics2::MotorJointOffset" || switchValue == "Physics2::MouseJointDampingRatio" || switchValue == "Physics2::MouseJointFrequency" || switchValue == "Physics2::MouseJointMaxForce" || switchValue == "Physics2::PrismaticJointLimits" || switchValue == "Physics2::PrismaticJointMaxMotorForce" || switchValue == "Physics2::PrismaticJointMotorSpeed" || switchValue == "Physics2::RevoluteJointLimits" || switchValue == "Physics2::RevoluteJointMaxMotorTorque" || switchValue == "Physics2::RopeJointMaxLength" || switchValue == "Physics2::WeldJointDampingRatio" || switchValue == "Physics2::WeldJointFrequency" || switchValue == "Physics2::WheelJointDampingRatio" || switchValue == "Physics2::WheelJointFrequency" || switchValue == "Physics2::RevoluteJointMotorSpeed" || switchValue == "Physics2::EnableRevoluteJointLimits" || switchValue == "Physics2::WheelJointMaxMotorTorque" || switchValue == "Physics2::WheelJointMotorSpeed" -> 169; switchValue | switchValue == "Physics2::Gravity" -> 170; switchValue | switchValue == "Physics2::TimeScale" -> 171; switchValue | switchValue == "Physics2::JointReactionForce" -> 172; switchValue | switchValue == "Physics2::MouseJointTarget" -> 173; switchValue | switchValue == "Physics2::Remove joint" -> 174; switchValue | switchValue == "HasAnyTouchOrMouseStarted" || switchValue == "HasAnyTouchStarted" -> 175; switchValue | switchValue == "KeyFromTextJustPressed" -> 176; switchValue | switchValue == "SetBooleanVariable" -> 177; switchValue | switchValue == "BooleanVariable" -> 178; switchValue | switchValue == "VarGlobalTxt" -> 179; switchValue | switchValue == "BuiltinCommonInstructions::CompareStrings" -> 180; switchValue | switchValue == "TimerPaused" -> 181; switchValue | switchValue == "PauseTimer" -> 182; switchValue | switchValue == "UnPauseTimer" -> 183; switchValue | switchValue == "RepeatEveryXSeconds::Repeat" -> 184; switchValue | switchValue == "Timer" -> 185; switchValue | switchValue == "KeyFromTextReleased" -> 186; switchValue | switchValue == "CompareTimer" -> 187; switchValue | switchValue == "Inventories::HasItem" -> 188; switchValue | switchValue == "Inventories::AddItem" || switchValue == "Inventories::RemoveItem" -> 189; switchValue | switchValue == "Sticker::IsStuck" || switchValue == "Sticker::Sticker::IsStuck" -> 190; switchValue | switchValue == "Distance" -> 191; switchValue | switchValue == "LinkTools::LinkPathFinding::MoveTo" || switchValue == "LinkTools::LinkPathFinding::ForgetPath" || switchValue == "LinkTools::LinkPathFinding::HasReachedNode" || switchValue == "LinkTools::LinkPathFinding::HasReachedDestination" || switchValue == "LinkTools::LinkPathFinding::IsMoving" -> 192; switchValue | switchValue == "LinkTools::CanReach" -> 193; switchValue | switchValue == "LinkTools::CanReachWithMaxWeight" || switchValue == "LinkTools::CanReachWithMaxLength" -> 194; switchValue | switchValue == "Isometry::SnapObjectToIsometricVirtualGrid" -> 195; switchValue | switchValue == "LinkTools::LinkIsometricRectangularNeighbors" -> 196; switchValue | switchValue == "MinesweeperFunctions::CalculateGridNeighbors" -> 197; switchValue | switchValue == "LinkTools::LinkHexagonalNeighbors" -> 198; switchValue | switchValue == "LinkedObjects::PickObjectsLinkedTo" -> 199; switchValue | switchValue == "LinkedObjects::RemoveLinkBetween" -> 200; switchValue | switchValue == "LinkedObjects::RemoveAllLinksOf" -> 201; switchValue | switchValue == "RectangleMovement::MoveToNearestCorner" || switchValue == "RectangleMovement::MoveAlongBorderOfObject" -> 202; switchValue | switchValue == "LinkedObjects::LinkObjects" -> 203; switchValue | switchValue == "CharacterMovement::ChooseAnimationDirection" -> 204; switchValue | switchValue == "PickRandomInstance" || switchValue == "AjoutHasard" -> 205; switchValue | switchValue == "ObjectStack::Contains" || switchValue == "ObjectStack::ContainsAt" || switchValue == "ObjectStack::HasOnTop" || switchValue == "ObjectStack::ContainsBetween" -> 206; switchValue | switchValue == "SnapToGrid::SnapObjectToVirtualGrid" -> 207; switchValue | switchValue == "AjoutObjConcern" || switchValue == "PickAllInstances" -> 208; switchValue | switchValue == "Raycaster3D::RaycastFromCameraCenter" -> 209; switchValue | switchValue == "SceneInstancesCount" -> 210; switchValue | switchValue == "BuiltinCommonInstructions::CompareNumbers" || switchValue == "Egal" -> 211; switchValue | switchValue == "RenderToSprite::RenderObject" -> 212; switchValue | switchValue == "AllBinaryProject::Show" -> 213; switchValue | switchValue == "RenderToSprite::RenderScene" -> 214; switchValue | switchValue == "FixCamera" -> 215; switchValue | switchValue == "CentreCamera" || switchValue == "CenterCameraOnObject" -> 216; switchValue | switchValue == "SceneJustResumed" -> 217; switchValue | switchValue == "WithThreeJS::Rotate3DCameraLikeHead" -> 218; switchValue | switchValue == "ChangeTimeScale" -> 219; switchValue | switchValue == "ChangeLayerTimeScale" -> 220; switchValue | switchValue == "TimeScale" -> 221; switchValue | switchValue == "CameraCenterX" -> 222; switchValue | switchValue == "CameraCenterY" -> 223; switchValue | switchValue == "LayerTimeScale" -> 224; _ -> 225 }) :: Int
            when (switchStart_ <= 0) $ do
                javaReturn =<< (GDInstruction.sliceObjects this picked)
            when (switchStart_ <= 1) $ do
                do
                    requested <- (GDInstruction.s this 2)
                    (HashMap.containsKey ((jget (this).namedObjects)) requested) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        javaReturn (False :: Bool)
                    hoisted_N129491 <- (HashMap.get ((jget (this).namedObjects)) requested)
                    hoisted_N129537 <- jpure ((jget (this).base.state))
                    hoisted_N129557 <- (GDInstruction.n this 3)
                    hoisted_N129588 <- (GDInstruction.n this 4)
                    hoisted_N129615 <- (GDInstruction.s this 5)
                    created <- (GDExtensionObjectList.create (((javaCast hoisted_N129491 :: GDExtensionObjectList.GDExtensionObjectList))) hoisted_N129537 (jd2i hoisted_N129557) (jd2i hoisted_N129588) (hoisted_N129615))
                    Control.Monad.void (GDInstruction.pick this picked created)
                    javaReturn (True :: Bool)
            when (switchStart_ <= 2) $ do
                javaReturn =<< (GDInstruction.gridCell this)
            when (switchStart_ <= 3) $ do
                do
                    when ((jlength (jget (this).selectionBoxes)) == 0) $ do
                        javaReturn (False :: Bool)
                    boxes <- jpure ((jindex ((jget (this).selectionBoxes)) (0)))
                    (BasicArrayList.size ((jget (boxes).instances))) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
                        hoisted_N129987 <- jpure ((jget (this).base.state))
                        hoisted_N130013 <- (GDInstruction.s this 3)
                        Control.Monad.void (GDExtensionObjectList.create boxes hoisted_N129987 0 0 (hoisted_N130013))
                    hoisted_N130065 <- (BasicArrayList.get ((jget (boxes).instances)) 0)
                    painter <- newIORef =<< jpure ((javaCast hoisted_N130065 :: GDGameLayer.GDGameLayer))
                    hoisted_N130146 <- jpure ((jget ((jget painter)).gdObject))
                    hoisted_N130172 <- (GDInstruction.n this 4)
                    jset (hoisted_N130146).zOrder ((jd2i hoisted_N130172))
                    hoisted_N130223 <- (GDGameLayer.getXP ((jget painter)))
                    hoisted_N130242 <- (GDGameLayer.getYP ((jget painter)))
                    Control.Monad.void (GDGameLayer.setPosition ((jget painter)) (hoisted_N130223) (hoisted_N130242) (jget ((jget ((jget painter)).gdObject)).zOrder))
                    Control.Monad.void (GDInstructionState.updateDepth ((jget (this).base.state)) (jget painter))
                    hoisted_N130353 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N130353) (jget (this).base.selection))
                    hoisted_N130415 <- jpure ((jget (this).base.state))
                    hoisted_N130434 <- jpure ((jget (this).base.state))
                    hoisted_N130450 <- jpure ((jget (this).base.selection))
                    hoisted_N130476 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                    hoisted_N130501 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                    hoisted_N130526 <- (GDInstruction.p this 7)
                    hoisted_N130549 <- (GDInstruction.p this 5)
                    hoisted_N130572 <- (GDInstruction.p this 6)
                    Control.Monad.void (GDRtsSelection.update ((jget (hoisted_N130415).unitSelection)) hoisted_N130434 hoisted_N130450 (jget painter) (hoisted_N130476) (hoisted_N130501) (hoisted_N130526) (hoisted_N130549) (hoisted_N130572) (jget (this).boxColor))
                    javaReturn (True :: Bool)
            when (switchStart_ <= 4) $ do
                javaReturn (((jget (this).inverted) /= (jget ((jget ((jget (this).base.state)).roomCamera)).changed)) :: Bool)
            when (switchStart_ <= 5) $ do
                javaReturn (((jget (this).inverted) /= (jget ((jget ((jget (this).base.state)).roomCamera)).moving)) :: Bool)
            when (switchStart_ <= 6) $ do
                javaReturn (((jget (this).inverted) /= (jget ((jget ((jget (this).base.state)).roomCamera)).zooming)) :: Bool)
            when (switchStart_ <= 7) $ do
                do
                    hoisted_N130904 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N130904) (jget (this).base.selection))
                    triggers <- (ArrayList.new_)
                    hoisted_N131024 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N131024) triggers)
                    (ArrayList.isEmpty triggers) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn (False :: Bool)
                    hoisted_N131119 <- jpure ((jget (this).base.state))
                    hoisted_N131138 <- jpure ((jget (this).base.state))
                    hoisted_N131154 <- jpure ((jget (this).base.selection))
                    hoisted_N131184 <- (ArrayList.get triggers 0)
                    hoisted_N131170 <- jpure ((jget (((javaCast hoisted_N131184 :: GDGameLayer.GDGameLayer))).gdObject))
                    hoisted_N131218 <- (GDInstruction.s this 3)
                    hoisted_N131241 <- (GDInstruction.n this 4)
                    hoisted_N131263 <- (GDInstruction.n this 5)
                    hoisted_N131285 <- (GDInstruction.n this 6)
                    hoisted_N131307 <- (GDInstruction.n this 7)
                    hoisted_N131329 <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
                    hoisted_N131354 <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
                    Control.Monad.void (GDRoomCamera.follow ((jget (hoisted_N131119).roomCamera)) hoisted_N131138 hoisted_N131154 (hoisted_N131170) (hoisted_N131218) (hoisted_N131241) (hoisted_N131263) (hoisted_N131285) (hoisted_N131307) (hoisted_N131329) (hoisted_N131354))
                    javaReturn (True :: Bool)
            when (switchStart_ <= 8) $ do
                hoisted_N131434 <- jpure ((jget (this).base.state))
                hoisted_N131453 <- (GDInstruction.s this 1)
                Control.Monad.void (HashMap.putIfAbsent ((jget (hoisted_N131434).noiseFrequencies)) (hoisted_N131453) (Prelude.realToFrac (1.0) :: Double))
                javaReturn (True :: Bool)
            when (switchStart_ <= 9) $ do
                hoisted_N131542 <- jpure ((jget (this).base.state))
                hoisted_N131565 <- (GDInstruction.n this 1)
                Control.Monad.void (GDNoise2D.setSeed ((jget (hoisted_N131542).noise)) (jd2i hoisted_N131565))
                javaReturn (True :: Bool)
            when (switchStart_ <= 10) $ do
                hoisted_N131645 <- jpure ((jget (this).base.state))
                hoisted_N131664 <- (GDInstruction.s this 2)
                hoisted_N131698 <- (GDInstruction.n this 1)
                Control.Monad.void (HashMap.put ((jget (hoisted_N131645).noiseFrequencies)) (hoisted_N131664) (Prelude.realToFrac (hoisted_N131698) :: Double))
                javaReturn (True :: Bool)
            when (switchStart_ <= 11) $ do
                hoisted_N131773 <- jpure ((jget (this).base.state))
                hoisted_N131792 <- (GDInstruction.s this 2)
                hoisted_N131853 <- (GDInstruction.n this 1)
                Control.Monad.void (HashMap.put ((jget (hoisted_N131773).noiseOctaves)) (hoisted_N131792) ((jmax (1) (jd2i hoisted_N131853))))
                javaReturn (True :: Bool)
            when (switchStart_ <= 12) $ do
                hoisted_N131935 <- jpure ((jget (this).base.state))
                hoisted_N131954 <- (GDInstruction.s this 2)
                hoisted_N131988 <- (GDInstruction.n this 1)
                Control.Monad.void (HashMap.put ((jget (hoisted_N131935).noisePersistence)) (hoisted_N131954) (Prelude.realToFrac (hoisted_N131988) :: Double))
                javaReturn (True :: Bool)
            when (switchStart_ <= 13) $ do
                hoisted_N132063 <- jpure ((jget (this).base.state))
                hoisted_N132082 <- (GDInstruction.s this 2)
                hoisted_N132116 <- (GDInstruction.n this 1)
                Control.Monad.void (HashMap.put ((jget (hoisted_N132063).noiseLacunarity)) (hoisted_N132082) (Prelude.realToFrac (hoisted_N132116) :: Double))
                javaReturn (True :: Bool)
            when (switchStart_ <= 14) $ do
                do
                    hoisted_N132220 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N132220) (jget (this).base.selection))
                    save <- jpure ((Data.List.isSuffixOf "::SaveCheckpoint" (jget (this).type_)))
                    exists <- jpure ((Data.List.isSuffixOf "::CheckpointExist" (jget (this).type_)))
                    (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn ((exists && (jget (this).inverted)) :: Bool)
                    key <- newIORef =<< (GDInstruction.s this (if save then 4 else (if exists then 2 else 3)))
                    horizontal <- newIORef =<< jpure ((jconcatStrings [("__Checkpoints.Position.X"), ((jget key))]))
                    vertical <- jpure ((jconcatStrings [("__Checkpoints.Position.Y"), ((jget key))]))
                    when save $ do
                        x <- (GDInstruction.n this 2)
                        y <- (GDInstruction.n this 3)
                        selectedOwner <- newIORef =<< jpure (False :: Bool)
                        Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).base.context)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \candidate -> javaIteration (pure ()) $ do
                            (ArrayList.contains ((jget (this).base.selection)) (jget candidate)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                                jset selectedOwner (True)
                                pure ()
                        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \owner -> javaIteration (pure ()) $ do
                            readIORef selectedOwner >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jget owner) /= (jio (GDInstructionOperands.sourceLayer this (jget (this).base.selection))))) $ do
                                throwIO JavaContinue
                            hoisted_N133066 <- jpure ((jget ((jget owner)).gdObject))
                            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N133066) (jget horizontal) (Prelude.realToFrac x :: Double))
                            hoisted_N133148 <- jpure ((jget ((jget owner)).gdObject))
                            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N133148) vertical (Prelude.realToFrac y :: Double))
                        javaReturn (True :: Bool)
                    hoisted_N133291 <- (GDInstructionOperands.sourceLayer this (jget (this).base.selection))
                    owner <- newIORef =<< jpure ((jget (hoisted_N133291).gdObject))
                    hoisted_N133365 <- (GDInstructionVariables.has ((jget (this).base.variables)) (jget owner) (jget horizontal))
                    present <- jpure ((hoisted_N133365 && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget owner) vertical))))
                    when exists $ do
                        javaReturn (((jget (this).inverted) /= present) :: Bool)
                    when ((Prelude.not present) && (((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (jio (GDInstruction.p this 4))) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jio (GDInstruction.p this 4)))))) $ do
                        javaReturn (True :: Bool)
                    x <- jpure ((if present then (jd2i (jio (GDInstructionOperands.numericVariable this (jget owner) (jget horizontal)))) else 0))
                    y <- jpure ((if present then (jd2i (jio (GDInstructionOperands.numericVariable this (jget owner) vertical))) else 0))
                    targets <- (ArrayList.new_)
                    hoisted_N133930 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N133930) targets)
                    jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \target -> javaIteration (pure ()) $ do
                        hoisted_N134014 <- (GDGameLayer.getZP ((jget target)))
                        Control.Monad.void (GDGameLayer.setPosition ((jget target)) x y (hoisted_N134014))
                        Control.Monad.void (GDGameLayer.updateGDObject ((jget target)) (0 :: Int64))
                    javaReturn (True :: Bool)
            when (switchStart_ <= 15) $ do
                do
                    hoisted_N134195 <- (GDInstruction.p this 1)
                    hoisted_N134168 <- (HashMap.get ((jget (this).namedObjects)) (hoisted_N134195))
                    copies <- jpure ((javaCast hoisted_N134168 :: GDExtensionObjectList.GDExtensionObjectList))
                    when (copies == javaNull) $ do
                        javaReturn (False :: Bool)
                    hoisted_N134302 <- jpure ((jget (this).base.state))
                    hoisted_N134322 <- (GDInstruction.n this 2)
                    hoisted_N134353 <- (GDInstruction.n this 3)
                    hoisted_N134382 <- (GDInstruction.n this 4)
                    hoisted_N134409 <- (GDInstruction.n this 5)
                    hoisted_N134436 <- (GDInstruction.n this 6)
                    hoisted_N134463 <- (GDInstruction.n this 7)
                    hoisted_N134488 <- (GDInstruction.s this 8)
                    hoisted_N134511 <- (GDInstruction.s this 9)
                    hoisted_N134538 <- (GDInstruction.n this 10)
                    Control.Monad.void (GDExtensionObjectList.createGrid copies hoisted_N134302 (jd2i hoisted_N134322) (jd2i hoisted_N134353) (hoisted_N134382) (hoisted_N134409) (hoisted_N134436) (hoisted_N134463) (hoisted_N134488) (hoisted_N134511) (jd2i hoisted_N134538))
                    javaReturn (True :: Bool)
            when (switchStart_ <= 16) $ do
                do
                    when ((jlength (jget (this).floodTiles)) == 0) $ do
                        javaReturn (False :: Bool)
                    hoisted_N134675 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N134675) (jget (this).base.selection))
                    jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \rectangle -> javaIteration (pure ()) $ do
                        hoisted_N134745 <- jpure ((jget (this).floodTiles))
                        hoisted_N134764 <- jpure ((jget (this).base.state))
                        hoisted_N134780 <- jpure ((jget ((jget rectangle)).gdObject))
                        hoisted_N134801 <- (GDInstruction.n this 3)
                        hoisted_N134823 <- (GDInstruction.n this 4)
                        hoisted_N134845 <- (GDInstruction.s this 5)
                        hoisted_N134872 <- (GDInstruction.n this 6)
                        Control.Monad.void (GDExtensionObjectList.fill ((jindex hoisted_N134745 (0))) hoisted_N134764 (hoisted_N134780) (hoisted_N134801) (hoisted_N134823) (hoisted_N134845) (jd2i hoisted_N134872))
                    javaReturn (True :: Bool)
            when (switchStart_ <= 17) $ do
                Control.Monad.void (GDInstructionOperands.collect this name (jget (this).base.selection))
                (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when (javaGuardValue_ || ((jget (this).bubble) == GDChatBubble.nONE)) $ do
                    javaReturn (False :: Bool)
                hoisted_N135164 <- (GDInstruction.n this 2)
                hoisted_N135195 <- (GDInstruction.n this 3)
                hoisted_N135222 <- (GDInstruction.bubbleString this 0)
                hoisted_N135245 <- (GDInstruction.bubbleString this 1)
                Control.Monad.void (GDChatBubble.update ((jget (this).bubble)) (jd2i hoisted_N135164) (jd2i hoisted_N135195) (hoisted_N135222) (hoisted_N135245))
                javaReturn (True :: Bool)
            when (switchStart_ <= 18) $ do
                assignedValue <- (ArrayList.new_)
                jset masks (assignedValue)
                hoisted_N135341 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N135341) (jget masks))
                (ArrayList.isEmpty ((jget masks))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn (False :: Bool)
                hoisted_N135433 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N135433) (jget (this).base.selection))
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \masked -> javaIteration (pure ()) $ do
                    hoisted_N135507 <- (ArrayList.get ((jget masks)) 0)
                    Control.Monad.void (GDGameLayer.clipToSprite ((jget masked)) (javaCast hoisted_N135507 :: GDGameLayer.GDGameLayer) (jget (this).maskAnchorX) (jget (this).maskAnchorY))
                hoisted_N135640 <- (ArrayList.isEmpty ((jget (this).base.selection)))
                javaReturn ((Prelude.not hoisted_N135640) :: Bool)
            when (switchStart_ <= 19) $ do
                assignedValue <- (ArrayList.new_)
                jset painters (assignedValue)
                hoisted_N135728 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N135728) (jget painters))
                (ArrayList.isEmpty ((jget painters))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn (False :: Bool)
                hoisted_N135820 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N135820) (jget (this).base.selection))
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \masked -> javaIteration (pure ()) $ do
                    hoisted_N135914 <- (ArrayList.get ((jget painters)) 0)
                    jset ((jget masked)).fieldMask ((jget (((javaCast hoisted_N135914 :: GDGameLayer.GDGameLayer))).field))
                hoisted_N136007 <- (ArrayList.isEmpty ((jget (this).base.selection)))
                javaReturn ((Prelude.not hoisted_N136007) :: Bool)
            when (switchStart_ <= 20) $ do
                hoisted_N136072 <- jpure ((jget (this).base.state))
                hoisted_N136091 <- (GDInstruction.s this 1)
                hoisted_N136114 <- (GDInstruction.s this 2)
                Control.Monad.void (GDCurvePath.create ((jget (hoisted_N136072).curves)) (hoisted_N136091) (hoisted_N136114))
                javaReturn (True :: Bool)
            when (switchStart_ <= 21) $ do
                hoisted_N136187 <- jpure ((jget (this).base.state))
                hoisted_N136206 <- (GDInstruction.s this 1)
                hoisted_N136229 <- (GDInstruction.n this 2)
                hoisted_N136251 <- (GDInstruction.n this 3)
                Control.Monad.void (GDCurvePath.scale ((jget (hoisted_N136187).curves)) (hoisted_N136206) (hoisted_N136229) (hoisted_N136251))
                javaReturn (True :: Bool)
            when (switchStart_ <= 22) $ do
                hoisted_N136344 <- jpure ((jget (this).base.scene))
                hoisted_N136318 <- (GDInstructionVariables.has ((jget (this).base.variables)) hoisted_N136344 name)
                jset beforeFlag ((if hoisted_N136318 then (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) name)) else javaNull))
                assignedValue <- (GDInstruction.flag this (if (javaInstanceOf (jget beforeFlag) "Number") then ((jio (Number.doubleValue (((javaCast (jget beforeFlag) :: Number.Number))))) /= ((0 :: Double))) else (jtoObject (True) == jtoObject ((jget beforeFlag)))))
                jset sceneFlag (assignedValue)
                if (javaInstanceOf (jget beforeFlag) "Number") then do
                    hoisted_N136726 <- jpure ((jget (this).base.scene))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N136726 name ((if (jget sceneFlag) then 1 else 0)))
                else do
                    hoisted_N136642 <- jpure ((jget (this).base.scene))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N136642 name ((jget sceneFlag)))
                javaReturn (True :: Bool)
            when (switchStart_ <= 23) $ do
                assignedValue <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) name)
                jset flagValue (assignedValue)
                jset actualFlag ((if (javaInstanceOf (jget flagValue) "Number") then ((jio (Number.doubleValue (((javaCast (jget flagValue) :: Number.Number))))) /= ((0 :: Double))) else (jtoObject (True) == jtoObject ((jget flagValue)))))
                hoisted_N137028 <- jpure ((jget (this).inverted))
                hoisted_N137079 <- (GDInstruction.p this 1)
                javaReturn ((hoisted_N137028 /= (((jget actualFlag) == (Prelude.map Data.Char.toLower (hoisted_N137079) == "true")))) :: Bool)
            when (switchStart_ <= 24) $ do
                Control.Monad.void (GDInstruction.toggle this (jget (this).base.scene) name)
                javaReturn (True :: Bool)
            when (switchStart_ <= 25) $ do
                Control.Monad.void (GDInstruction.toggle this (jget (this).base.game) name)
                javaReturn (True :: Bool)
            when (switchStart_ <= 26) $ do
                hoisted_N137428 <- (GDInstruction.n this 1)
                Control.Monad.void (GDInstructionVariables.resize ((jget (this).base.variables)) (if ((jget (this).type_) == "PushNumber") then (javaCast (jio (GDInstructionOperands.owner this name)) :: JavaObject) else (javaCast (jget (this).base.scene) :: JavaObject)) name 0 (hoisted_N137428) True)
                javaReturn (True :: Bool)
            when (switchStart_ <= 27) $ do
                hoisted_N137636 <- (GDInstruction.s this 1)
                Control.Monad.void (GDInstructionVariables.pushString ((jget (this).base.variables)) (if ((jget (this).type_) == "GlobalVariablePushString") then (javaCast (jget (this).base.game) :: JavaObject) else (javaCast (jio (GDInstructionOperands.owner this name)) :: JavaObject)) name (hoisted_N137636))
                javaReturn (True :: Bool)
            when (switchStart_ <= 28) $ do
                hoisted_N137717 <- jpure ((jget (this).base.scene))
                hoisted_N137733 <- (GDInstruction.p this 1)
                hoisted_N137756 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionVariables.appendAll ((jget (this).base.variables)) hoisted_N137717 (hoisted_N137733) (hoisted_N137756))
                javaReturn (True :: Bool)
            when (switchStart_ <= 29) $ do
                hoisted_N137826 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N137826) (jget (this).base.selection))
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \targetLayer -> javaIteration (pure ()) $ do
                    hoisted_N137904 <- jpure ((jget ((jget targetLayer)).gdObject))
                    hoisted_N137925 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDInstructionVariables.reorder ((jget (this).base.variables)) (hoisted_N137904) (hoisted_N137925) True)
                javaReturn (True :: Bool)
            when (switchStart_ <= 30) $ do
                hoisted_N138075 <- jpure ((jget (this).base.scene))
                hoisted_N138091 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionVariables.reorder ((jget (this).base.variables)) hoisted_N138075 (hoisted_N138091) ((jget (this).type_) == "ArrayTools::Shuffle"))
                javaReturn (True :: Bool)
            when (switchStart_ <= 31) $ do
                assignedValue <- (GDInstructionOperands.owner this name)
                jset owner (assignedValue)
                assignedValue <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget owner) name)
                jset children (assignedValue)
                if (javaInstanceOf (jget children) "") then do
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (jget owner) name (jnewArray2 (0) (0) javaNull :: JavaArray (JavaArray (String))))
                else if (((jget children) /= javaNull) && (jio (Class.isArray ((jio (jobjectGetClass (jget children))))))) then do
                    hoisted_N138540 <- (Class.getComponentType ((jio (jobjectGetClass (jget children)))))
                    hoisted_N138521 <- (Array.newInstance (hoisted_N138540) 0)
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (jget owner) name (hoisted_N138521))
                else when (javaInstanceOf (jget children) "HashMap") $ do
                    Control.Monad.void (HashMap.clear (((javaCast (jget children) :: HashMap.HashMap))))
                javaReturn (True :: Bool)
            when (switchStart_ <= 32) $ do
                hoisted_N138847 <- (GDInstruction.n this 1)
                Control.Monad.void (GDInstructionVariables.removeAt ((jget (this).base.variables)) (if ((jget (this).type_) == "GlobalVariableRemoveAt") then (javaCast (jget (this).base.game) :: JavaObject) else (javaCast (jget (this).base.scene) :: JavaObject)) name (jd2i hoisted_N138847))
                javaReturn (True :: Bool)
            when (switchStart_ <= 33) $ do
                hoisted_N138912 <- jpure ((jget (this).inverted))
                hoisted_N138944 <- (GDInstructionVariables.count ((jget (this).base.variables)) (jget (this).base.scene) name)
                hoisted_N138927 <- (GDInstruction.matches this (Prelude.fromIntegral hoisted_N138944) 1)
                javaReturn ((hoisted_N138912 /= hoisted_N138927) :: Bool)
            when (switchStart_ <= 34) $ do
                hoisted_N139056 <- (GDInstructionOperands.owner this name)
                hoisted_N139098 <- (GDInstruction.n this 1)
                Control.Monad.void (GDInstructionVariables.resize ((jget (this).base.variables)) (hoisted_N139056) name (jd2i hoisted_N139098) (0 :: Double) False)
                javaReturn (True :: Bool)
            when (switchStart_ <= 35) $ do
                hoisted_N139198 <- (GDInstructionOperands.owner this name)
                hoisted_N139236 <- (GDInstruction.s this 1)
                Control.Monad.void (GDInstructionVariables.removeChild ((jget (this).base.variables)) (hoisted_N139198) name (hoisted_N139236))
                javaReturn (True :: Bool)
            when (switchStart_ <= 36) $ do
                hoisted_N139297 <- jpure ((jget (this).inverted))
                hoisted_N139338 <- (GDInstructionOperands.owner this name)
                hoisted_N139395 <- (GDInstruction.s this 1)
                hoisted_N139312 <- (GDInstructionVariables.has ((jget (this).base.variables)) (hoisted_N139338) (jconcatStrings [(name), ("."), (hoisted_N139395)]))
                javaReturn ((hoisted_N139297 /= hoisted_N139312) :: Bool)
            when (switchStart_ <= 37) $ do
                hoisted_N139449 <- jpure ((jget (this).inverted))
                hoisted_N139507 <- (GDInstructionOperands.owner this name)
                hoisted_N139481 <- (GDInstructionVariables.count ((jget (this).base.variables)) (hoisted_N139507) name)
                hoisted_N139464 <- (GDInstruction.matches this (Prelude.fromIntegral hoisted_N139481) 1)
                javaReturn ((hoisted_N139449 /= hoisted_N139464) :: Bool)
            when (switchStart_ <= 38) $ do
                hoisted_N139585 <- jpure ((jget (this).inverted))
                hoisted_N139632 <- (GDInstructionOperands.unquote name)
                hoisted_N139617 <- (GDInstructionOperands.number this (hoisted_N139632))
                hoisted_N139600 <- (GDInstruction.matches this (hoisted_N139617) 1)
                javaReturn ((hoisted_N139585 /= hoisted_N139600) :: Bool)
            when (switchStart_ <= 39) $ do
                hoisted_N139754 <- (GDInstruction.p this 1)
                hoisted_N139738 <- (GDInstructionOperands.structurePath this (hoisted_N139754))
                javaReturn =<< (GDInstruction.copyToArgument this name (hoisted_N139738))
            when (switchStart_ <= 40) $ do
                assignedValue <- (GDInstructionOperands.unquote name)
                jset key (assignedValue)
                (HashMap.containsKey ((jget (this).base.arguments)) (jget key)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    javaReturn (False :: Bool)
                hoisted_N139931 <- (GDInstruction.p this 1)
                assignedValue <- (GDInstructionOperands.structurePath this (hoisted_N139931))
                jset destination (assignedValue)
                hoisted_N139984 <- (GDInstructionOperands.owner this (jget destination))
                hoisted_N140041 <- (HashMap.get ((jget (this).base.arguments)) (jget key))
                hoisted_N140022 <- (GDInstruction.copyValue (hoisted_N140041))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N139984) (jget destination) (hoisted_N140022))
                javaReturn (True :: Bool)
            when (switchStart_ <= 41) $ do
                hoisted_N140140 <- (GDInstruction.s this 0)
                hoisted_N140163 <- (GDInstruction.s this 1)
                hoisted_N140186 <- (GDInstruction.s this 2)
                hoisted_N140209 <- (GDInstruction.s this 3)
                hoisted_N140232 <- (GDInstruction.p this 4)
                hoisted_N140255 <- (GDInstruction.p this 5)
                Control.Monad.void (GDInstructionState.request ((jget (this).base.state)) (hoisted_N140140) (hoisted_N140163) (hoisted_N140186) (hoisted_N140209) (hoisted_N140232) (hoisted_N140255) (jnewArray (0) javaNull))
                javaReturn (True :: Bool)
            when (switchStart_ <= 42) $ do
                hoisted_N140362 <- (GDInstruction.s this 0)
                Control.Monad.void (GDInstructionState.unloadStorage ((jget (this).base.state)) (hoisted_N140362))
                javaReturn (True :: Bool)
            when (switchStart_ <= 43) $ do
                hoisted_N140447 <- (GDInstruction.n this 1)
                hoisted_N140474 <- (GDInstruction.n this 2)
                hoisted_N140496 <- (GDInstruction.n this 3)
                hoisted_N140518 <- (GDInstruction.n this 4)
                Control.Monad.void (GDGlobals.positionSound ((jget (this).base.game)) (jd2i hoisted_N140447) (hoisted_N140474) (hoisted_N140496) (hoisted_N140518))
                javaReturn (True :: Bool)
            when (switchStart_ <= 44) $ do
                hoisted_N140598 <- (GDInstruction.n this 0)
                hoisted_N140620 <- (GDInstruction.n this 1)
                hoisted_N140642 <- (GDInstruction.n this 2)
                Control.Monad.void (GDGlobals.moveListener ((jget (this).base.game)) (hoisted_N140598) (hoisted_N140620) (hoisted_N140642))
                javaReturn (True :: Bool)
            when (switchStart_ <= 45) $ do
                assignedValue <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.game) name)
                jset globalFlag (assignedValue)
                jset activeFlag ((if (javaInstanceOf (jget globalFlag) "Number") then ((jio (Number.doubleValue (((javaCast (jget globalFlag) :: Number.Number))))) /= ((0 :: Double))) else (jtoObject (True) == jtoObject ((jget globalFlag)))))
                hoisted_N140902 <- jpure ((jget (this).inverted))
                hoisted_N140953 <- (GDInstruction.p this 1)
                javaReturn ((hoisted_N140902 /= (((jget activeFlag) == (Prelude.map Data.Char.toLower (hoisted_N140953) == "true")))) :: Bool)
            when (switchStart_ <= 46) $ do
                hoisted_N141028 <- jpure ((jget (this).base.game))
                hoisted_N141083 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N141028 name ((Prelude.map Data.Char.toLower (hoisted_N141083) == "true")))
                javaReturn (True :: Bool)
            when (switchStart_ <= 47) $ do
                hoisted_N141146 <- jpure ((jget (this).inverted))
                hoisted_N141178 <- (GDGlobals.masterVolume ((jget (this).base.game)))
                hoisted_N141161 <- (GDInstruction.matches this (hoisted_N141178) 1)
                javaReturn ((hoisted_N141146 /= hoisted_N141161) :: Bool)
            when (switchStart_ <= 48) $ do
                hoisted_N141241 <- jpure ((jget (this).inverted))
                hoisted_N141294 <- jpure ((jget (this).base.state))
                hoisted_N141313 <- (GDInstruction.s this 2)
                hoisted_N141341 <- (GDInstruction.p this 1)
                hoisted_N141256 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare (jget (hoisted_N141294).selectedTool) (hoisted_N141313)) - 1)) (hoisted_N141341) (0 :: Double))
                javaReturn ((hoisted_N141241 /= hoisted_N141256) :: Bool)
            when (switchStart_ <= 49) $ do
                hoisted_N141415 <- jpure ((jget (this).base.state))
                assignedValue <- (GDInstruction.s this 2)
                jset (hoisted_N141415).selectedTool (assignedValue)
                hoisted_N141474 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N141474) (jget (this).base.selection))
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \button -> javaIteration (pure ()) $ do
                    hoisted_N141580 <- jpure ((jget (this).base.state))
                    hoisted_N141599 <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget ((jget button)).gdObject) "BuildingName")
                    Control.Monad.void (GDInstructionState.setSwitch ((jget (this).base.state)) (jget button) (jtoObject ((jget (hoisted_N141580).selectedTool)) == jtoObject ((hoisted_N141599))))
                javaReturn (True :: Bool)
            when (switchStart_ <= 50) $ do
                hoisted_N141753 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N141753) (jget (this).base.selection))
                Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \button -> javaIteration (pure ()) $ do
                    (GDInstructionState.justSwitched ((jget (this).base.state)) (jget button) True) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \otherButton -> javaIteration (pure ()) $ do
                            readIORef otherButton >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget button)) $ do
                                Control.Monad.void (GDInstructionState.setSwitch ((jget (this).base.state)) (jget otherButton) False)
                        pure ()
                jset ((jget (this).base.state)).selectedTool (jforceString ("None"))
                Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \button -> javaIteration (pure ()) $ do
                    (GDInstructionState.checked ((jget (this).base.state)) (jget button)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        hoisted_N142166 <- jpure ((jget (this).base.state))
                        hoisted_N142202 <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget ((jget button)).gdObject) "BuildingName")
                        jset (hoisted_N142166).selectedTool (jforceString ((javaToString (hoisted_N142202))))
                        pure ()
                javaReturn (True :: Bool)
            when (switchStart_ <= 51) $ do
                hoisted_N142404 <- (GDGlobals.masterVolume ((jget (this).base.game)))
                hoisted_N142387 <- (GDInstruction.adjusted_j2 this (hoisted_N142404) 1)
                Control.Monad.void (GDGlobals.setMasterVolume ((jget (this).base.game)) (hoisted_N142387))
                javaReturn (True :: Bool)
            when (switchStart_ <= 52) $ do
                javaReturn =<< (GDInstruction.adjustAudioChannel this)
            when (switchStart_ <= 53) $ do
                hoisted_N142656 <- jpure ((jget (this).type_))
                hoisted_N142747 <- (GDInstruction.n this 1)
                hoisted_N142622 <- (HashMap.get (((if ("SoundChannelPlayingOffset" == hoisted_N142656) then (jget ((jget (this).base.game)).soundChannels) else (jget ((jget (this).base.game)).musicChannels)))) ((jd2i hoisted_N142747)))
                jset playback ((javaCast hoisted_N142622 :: Channel.Channel))
                hoisted_N142794 <- jpure ((jget (this).inverted))
                hoisted_N142809 <- (GDInstruction.matches this (if ((jget playback) == javaNull) then (0 :: Double) else (((Prelude.fromIntegral (jio (PlayerComposite.getMediaTime ((jget ((jget playback)).player)))))) / 1000000.0)) 2)
                javaReturn ((hoisted_N142794 /= hoisted_N142809) :: Bool)
            when (switchStart_ <= 54) $ do
                hoisted_N142944 <- jpure ((jget (this).inverted))
                hoisted_N143014 <- jpure ((jget (this).base.game))
                hoisted_N143048 <- (GDInstruction.n this 1)
                hoisted_N142996 <- (HashMap.get ((jget (hoisted_N143014).soundChannels)) ((jd2i hoisted_N143048)))
                hoisted_N142976 <- (GDGlobals.pitch (javaCast hoisted_N142996 :: Channel.Channel))
                hoisted_N142959 <- (GDInstruction.matches this (hoisted_N142976) 2)
                javaReturn ((hoisted_N142944 /= hoisted_N142959) :: Bool)
            when (switchStart_ <= 55) $ do
                hoisted_N143151 <- (GDInstruction.n this 1)
                Control.Monad.void (GDGlobals.stopSoundChannel ((jget (this).base.game)) (jd2i hoisted_N143151))
                javaReturn (True :: Bool)
            when (switchStart_ <= 56) $ do
                hoisted_N143240 <- (GDInstruction.n this 1)
                Control.Monad.void (GDGlobals.stopMusicChannel ((jget (this).base.game)) (jd2i hoisted_N143240))
                javaReturn (True :: Bool)
            when (switchStart_ <= 57) $ do
                Control.Monad.void (GDGlobals.unloadAllAudio ((jget (this).base.game)) (jget (this).channels))
                javaReturn (True :: Bool)
            when (switchStart_ <= 58) $ do
                hoisted_N143379 <- jpure ((jget (this).inverted))
                hoisted_N143424 <- (GDInstruction.n this 1)
                hoisted_N143394 <- (GDGlobals.musicPlaying ((jget (this).base.game)) (jd2i hoisted_N143424))
                javaReturn ((hoisted_N143379 /= hoisted_N143394) :: Bool)
            when (switchStart_ <= 59) $ do
                hoisted_N143481 <- jpure ((jget (this).inverted))
                hoisted_N143526 <- (GDInstruction.n this 1)
                hoisted_N143496 <- (GDGlobals.musicPaused ((jget (this).base.game)) (jd2i hoisted_N143526))
                javaReturn ((hoisted_N143481 /= hoisted_N143496) :: Bool)
            when (switchStart_ <= 60) $ do
                do
                    hoisted_N143618 <- jpure ((jget (this).base.game))
                    hoisted_N143652 <- (GDInstruction.n this 1)
                    hoisted_N143600 <- (HashMap.get ((jget (hoisted_N143618).soundChannels)) ((jd2i hoisted_N143652)))
                    channel <- newIORef =<< jpure ((javaCast hoisted_N143600 :: Channel.Channel))
                    hoisted_N143723 <- jpure ((jget (this).inverted))
                    hoisted_N143738 <- (GDInstruction.matches this (if ((jget channel) == javaNull) then (0 :: Double) else (((Prelude.fromIntegral (jget ((jget channel)).volume))) + (jget ((jget channel)).volumeFraction))) 2)
                    javaReturn ((hoisted_N143723 /= hoisted_N143738) :: Bool)
            when (switchStart_ <= 61) $ do
                hoisted_N143916 <- jpure ((jget (this).base.game))
                hoisted_N143950 <- (GDInstruction.n this 1)
                hoisted_N143898 <- (HashMap.get ((jget (hoisted_N143916).musicChannels)) ((jd2i hoisted_N143950)))
                jset music ((javaCast hoisted_N143898 :: Channel.Channel))
                hoisted_N143997 <- jpure ((jget (this).inverted))
                hoisted_N144012 <- (GDInstruction.matches this (if ((jget music) == javaNull) then (0 :: Double) else (((Prelude.fromIntegral (jget ((jget music)).volume))) + (jget ((jget music)).volumeFraction))) 2)
                javaReturn ((hoisted_N143997 /= hoisted_N144012) :: Bool)
            when (switchStart_ <= 62) $ do
                do
                    hoisted_N144189 <- (GDDirectories.getInstance)
                    hoisted_N144209 <- (GDInstruction.s this 0)
                    created <- (GDDirectories.makeDirectory hoisted_N144189 (hoisted_N144209))
                    when (Prelude.not (Prelude.null (jio (GDInstruction.p this 1)))) $ do
                        hoisted_N144320 <- jpure ((jget (this).base.scene))
                        hoisted_N144336 <- (GDInstruction.p this 1)
                        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N144320 (hoisted_N144336) (if created then GDDirectories.oK else GDDirectories.eRROR))
                    javaReturn (created :: Bool)
            when (switchStart_ <= 63) $ do
                hoisted_N144459 <- (GDScreenshot.getInstance)
                hoisted_N144479 <- (GDInstruction.s this 1)
                Control.Monad.void (GDScreenshot.save hoisted_N144459 (hoisted_N144479))
                javaReturn (True :: Bool)
            when (switchStart_ <= 64) $ do
                hoisted_N144575 <- (GDInstruction.s this 1)
                Control.Monad.void (GDInstructionState.setLayerVisible ((jget (this).base.state)) (hoisted_N144575) ((jget (this).type_) == "ShowLayer"))
                javaReturn (True :: Bool)
            when (switchStart_ <= 65) $ do
                hoisted_N144670 <- jpure ((jget (this).inverted))
                hoisted_N144711 <- (GDInstruction.s this 1)
                hoisted_N144685 <- (GDInstructionState.layerVisible ((jget (this).base.state)) (hoisted_N144711))
                javaReturn ((hoisted_N144670 /= hoisted_N144685) :: Bool)
            when (switchStart_ <= 66) $ do
                hoisted_N144776 <- (ABToGBUtil.getInstance)
                hoisted_N144797 <- (GDInstruction.s this 1)
                Control.Monad.void (Canvas.setTitle ((jget (hoisted_N144776).abCanvas)) (hoisted_N144797))
                javaReturn (True :: Bool)
            when (switchStart_ <= 67) $ do
                hoisted_N144904 <- (GDInstruction.p this 1)
                hoisted_N145024 <- jpure ((jlength (jget (this).parameters)))
                hoisted_N145101 <- jpure ((jlength (jget (this).parameters)))
                Control.Monad.void (GDUtil.setAdaptResolution ((jget (this).base.util)) ((("yes" == (hoisted_N144904)) || ("oui" == (jio (GDInstruction.p this 1)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)) == "true")) (if (hoisted_N145024 >= 4) then (jd2i (jio (GDInstruction.n this 2))) else 0) (if (hoisted_N145101 >= 4) then (jd2i (jio (GDInstruction.n this 3))) else 0))
                javaReturn (True :: Bool)
            when (switchStart_ <= 68) $ do
                hoisted_N145227 <- (GDInstruction.s this 1)
                Control.Monad.void (GDUtil.setResizeMode ((jget (this).base.util)) (hoisted_N145227))
                javaReturn (True :: Bool)
            when (switchStart_ <= 69) $ do
                Control.Monad.void (GDPointer.setVisible ((jio (GDPointer.getInstance))) False)
                javaReturn (True :: Bool)
            when (switchStart_ <= 70) $ do
                Control.Monad.void (GDPointer.setVisible ((jio (GDPointer.getInstance))) True)
                javaReturn (True :: Bool)
            when (switchStart_ <= 71) $ do
                hoisted_N145448 <- jpure ((jget (this).inverted))
                hoisted_N145463 <- (GDUtil.mouseInsideCanvas ((jget (this).base.util)))
                javaReturn ((hoisted_N145448 /= hoisted_N145463) :: Bool)
            when (switchStart_ <= 72) $ do
                hoisted_N145516 <- jpure ((jget (this).inverted))
                hoisted_N145574 <- (GDInstruction.s this 1)
                hoisted_N145548 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) (hoisted_N145574))
                hoisted_N145531 <- (GDInstruction.matches this (Prelude.fromIntegral hoisted_N145548) 3)
                javaReturn ((hoisted_N145516 /= hoisted_N145531) :: Bool)
            when (switchStart_ <= 73) $ do
                hoisted_N145637 <- jpure ((jget (this).inverted))
                hoisted_N145695 <- (GDInstruction.s this 1)
                hoisted_N145669 <- (GDInstructionState.cameraTop ((jget (this).base.state)) (hoisted_N145695))
                hoisted_N145652 <- (GDInstruction.matches this (Prelude.fromIntegral hoisted_N145669) 3)
                javaReturn ((hoisted_N145637 /= hoisted_N145652) :: Bool)
            when (switchStart_ <= 74) $ do
                hoisted_N145758 <- jpure ((jget (this).inverted))
                hoisted_N145821 <- (GDInstruction.s this 1)
                hoisted_N145795 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) (hoisted_N145821))
                hoisted_N145846 <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
                hoisted_N145773 <- (GDInstruction.matches this (Prelude.fromIntegral (jint (hoisted_N145795 + hoisted_N145846))) 3)
                javaReturn ((hoisted_N145758 /= hoisted_N145773) :: Bool)
            when (switchStart_ <= 75) $ do
                hoisted_N145910 <- jpure ((jget (this).inverted))
                hoisted_N145973 <- (GDInstruction.s this 1)
                hoisted_N145947 <- (GDInstructionState.cameraTop ((jget (this).base.state)) (hoisted_N145973))
                hoisted_N145998 <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
                hoisted_N145925 <- (GDInstruction.matches this (Prelude.fromIntegral (jint (hoisted_N145947 + hoisted_N145998))) 3)
                javaReturn ((hoisted_N145910 /= hoisted_N145925) :: Bool)
            when (switchStart_ <= 76) $ do
                hoisted_N146062 <- jpure ((jget (this).inverted))
                hoisted_N146123 <- jpure ((jget (this).base.state))
                hoisted_N146142 <- (GDInstruction.s this 3)
                hoisted_N146104 <- (HashMap.getOrDefault ((jget (hoisted_N146123).cameraAngles)) (hoisted_N146142) (Prelude.realToFrac (0.0) :: Double))
                hoisted_N146077 <- (GDInstruction.matches this ((javaCast hoisted_N146104 :: Double)) 1)
                javaReturn ((hoisted_N146062 /= hoisted_N146077) :: Bool)
            when (switchStart_ <= 77) $ do
                assignedValue <- (GDInstruction.s this 3)
                jset angleLayer (assignedValue)
                hoisted_N146305 <- jpure ((jget (this).base.state))
                hoisted_N146286 <- (HashMap.getOrDefault ((jget (hoisted_N146305).cameraAngles)) (jget angleLayer) (Prelude.realToFrac (0.0) :: Double))
                jset previousAngle (((javaCast hoisted_N146286 :: Double)))
                assignedValue <- (GDInstruction.n this 2)
                jset angleValue (assignedValue)
                case (jio (GDInstruction.p this 1)) of
                    switchValue | switchValue == "+" -> do
                        jset angleValue (((jget previousAngle) + (jget angleValue)))
                        pure ()
                    switchValue | switchValue == "-" -> do
                        jset angleValue (((jget previousAngle) - (jget angleValue)))
                        pure ()
                    switchValue | switchValue == "*" -> do
                        jset angleValue (((jget previousAngle) * (jget angleValue)))
                        pure ()
                    switchValue | switchValue == "/" -> do
                        readIORef angleValue >>= \javaGuardValue_ -> when (javaGuardValue_ == ((0 :: Double))) $ do
                            javaReturn (False :: Bool)
                        jset angleValue (((jget previousAngle) / (jget angleValue)))
                        pure ()
                    switchValue | switchValue == "=" || switchValue == "" -> do
                        pure ()
                    _ -> do
                        hoisted_N146793 <- (GDInstruction.p this 1)
                        javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Camera rotation operator "), (hoisted_N146793)])))
                hoisted_N146847 <- jpure ((jget (this).base.state))
                Control.Monad.void (HashMap.put ((jget (hoisted_N146847).cameraAngles)) (jget angleLayer) (Prelude.realToFrac (jget angleValue) :: Double))
                javaReturn (True :: Bool)
            when (switchStart_ <= 78) $ do
                hoisted_N146958 <- (GDInstruction.n this 1)
                hoisted_N146989 <- (GDInstruction.n this 2)
                Control.Monad.void (GDUtil.setResolution ((jget (this).base.util)) (jd2i hoisted_N146958) (jd2i hoisted_N146989))
                javaReturn (True :: Bool)
            when (switchStart_ <= 79) $ do
                javaReturn =<< (GDInstruction.followGroup this)
            when (switchStart_ <= 80) $ do
                javaReturn =<< (GDInstruction.copyView this)
            when (switchStart_ <= 81) $ do
                javaReturn =<< (GDInstruction.travel this index picked)
            when (switchStart_ <= 82) $ do
                hoisted_N147211 <- jpure ((jget (this).base.state))
                hoisted_N147230 <- jpure ((jget (this).base.scene))
                hoisted_N147246 <- jpure ((jget (this).base.variables))
                hoisted_N147262 <- (GDInstruction.s this 1)
                hoisted_N147301 <- (GDInstruction.p this 2)
                hoisted_N147285 <- (GDInstructionOperands.structurePath this (hoisted_N147301))
                hoisted_N147326 <- (GDInstruction.n this 3)
                hoisted_N147348 <- (GDInstruction.s this 4)
                hoisted_N147371 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N147431 <- (GDInstruction.n this 5)
                Control.Monad.void (GDPositionTweens.startSceneVariable ((jget (hoisted_N147211).tweens)) hoisted_N147230 hoisted_N147246 (hoisted_N147262) (hoisted_N147285) (hoisted_N147326) (hoisted_N147348) (hoisted_N147371) (jroundd (((1000 :: Double)) * hoisted_N147431)))
                javaReturn (True :: Bool)
            when (switchStart_ <= 83) $ do
                hoisted_N147506 <- jpure ((jget (this).base.state))
                hoisted_N147525 <- jpure ((jget (this).base.state))
                hoisted_N147541 <- (GDInstruction.s this 1)
                hoisted_N147564 <- (GDInstruction.s this 4)
                hoisted_N147592 <- (GDInstruction.n this 2)
                hoisted_N147623 <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
                hoisted_N147663 <- (GDInstruction.n this 3)
                hoisted_N147694 <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
                hoisted_N147729 <- (GDInstruction.s this 6)
                hoisted_N147770 <- (GDInstruction.n this 5)
                Control.Monad.void (GDPositionTweens.startCamera ((jget (hoisted_N147506).tweens)) hoisted_N147525 (hoisted_N147541) (hoisted_N147564) (hoisted_N147592 - (((Prelude.fromIntegral hoisted_N147623)) / 2.0)) (hoisted_N147663 - (((Prelude.fromIntegral hoisted_N147694)) / 2.0)) (hoisted_N147729) (jroundd (hoisted_N147770)))
                javaReturn (True :: Bool)
            when (switchStart_ <= 84) $ do
                hoisted_N147852 <- (GDInstruction.s this 2)
                hoisted_N147875 <- (GDInstruction.n this 1)
                Control.Monad.void (GDInstructionState.setCameraZoom ((jget (this).base.state)) (hoisted_N147852) (hoisted_N147875))
                javaReturn (True :: Bool)
            when (switchStart_ <= 85) $ do
                javaReturn =<< (GDInstruction.moveCamera this True)
            when (switchStart_ <= 86) $ do
                javaReturn =<< (GDInstruction.moveCamera this False)
            when (switchStart_ <= 87) $ do
                Control.Monad.void (GDInstruction.clampCamera this)
                javaReturn (True :: Bool)
            when (switchStart_ <= 88) $ do
                Control.Monad.void (GDInstruction.dragCamera this)
                javaReturn (True :: Bool)
            when (switchStart_ <= 89) $ do
                hoisted_N148192 <- (GDInstruction.n this 1)
                jset channel ((jd2i hoisted_N148192))
                readIORef channel >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                    hoisted_N148275 <- jpure ((jget (this).base.game))
                    hoisted_N148300 <- jpure ((jget (this).type_))
                    hoisted_N148320 <- (GDInstruction.n this 2)
                    hoisted_N148347 <- (GDInstruction.n this 3)
                    Control.Monad.void (GDInstructionState.channel_j5 ((jget (this).base.state)) hoisted_N148275 (jget channel) hoisted_N148300 (jd2i hoisted_N148320) (hoisted_N148347))
                javaReturn (True :: Bool)
            when (switchStart_ <= 90) $ do
                hoisted_N148425 <- jpure ((jget (this).inverted))
                hoisted_N148462 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N148516 <- jpure ((jget (this).base.state))
                hoisted_N148535 <- (GDInstruction.s this 3)
                hoisted_N148497 <- (HashMap.getOrDefault ((jget (hoisted_N148516).cameraX)) (hoisted_N148535) (0))
                hoisted_N148440 <- (GDInstruction.matches this (Prelude.fromIntegral (jint (hoisted_N148462 + ((javaCast hoisted_N148497 :: Int))))) 1)
                javaReturn ((hoisted_N148425 /= hoisted_N148440) :: Bool)
            when (switchStart_ <= 91) $ do
                hoisted_N148635 <- jpure ((jget (this).inverted))
                hoisted_N148672 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                hoisted_N148726 <- jpure ((jget (this).base.state))
                hoisted_N148745 <- (GDInstruction.s this 3)
                hoisted_N148707 <- (HashMap.getOrDefault ((jget (hoisted_N148726).cameraY)) (hoisted_N148745) (0))
                hoisted_N148650 <- (GDInstruction.matches this (Prelude.fromIntegral (jint (hoisted_N148672 + ((javaCast hoisted_N148707 :: Int))))) 1)
                javaReturn ((hoisted_N148635 /= hoisted_N148650) :: Bool)
            when (switchStart_ <= 92) $ do
                hoisted_N148830 <- jpure ((jget (this).inverted))
                hoisted_N148875 <- (GDInstruction.n this 1)
                hoisted_N148845 <- (GDGlobals.soundPaused ((jget (this).base.game)) (jd2i hoisted_N148875))
                javaReturn ((hoisted_N148830 /= hoisted_N148845) :: Bool)
            when (switchStart_ <= 93) $ do
                hoisted_N148932 <- jpure ((jget (this).inverted))
                hoisted_N148977 <- (GDInstruction.n this 1)
                hoisted_N148947 <- (GDGlobals.soundStopped ((jget (this).base.game)) (jd2i hoisted_N148977))
                javaReturn ((hoisted_N148932 /= hoisted_N148947) :: Bool)
            when (switchStart_ <= 94) $ do
                hoisted_N149040 <- (GDInstruction.n this 1)
                jset soundIndex ((jd2i hoisted_N149040))
                hoisted_N149075 <- jpure ((jget (this).inverted))
                hoisted_N149104 <- (GDGlobals.soundPaused ((jget (this).base.game)) (jget soundIndex))
                javaReturn ((hoisted_N149075 /= (((Prelude.not hoisted_N149104) && (Prelude.not (jio (GDGlobals.soundStopped ((jget (this).base.game)) (jget soundIndex))))))) :: Bool)
            when (switchStart_ <= 95) $ do
                when (Data.List.isInfixOf "[" name) $ do
                    reference <- (GDInstructionOperands.structurePath this name)
                    hoisted_N149353 <- jpure ((jget (this).base.scene))
                    hoisted_N149327 <- (GDInstructionVariables.has ((jget (this).base.variables)) hoisted_N149353 reference)
                    left <- jpure ((if hoisted_N149327 then (jio (Number.doubleValue (((javaCast (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) reference)) :: Number.Number))))) else (0 :: Double)))
                    hoisted_N149496 <- jpure ((jget (this).inverted))
                    hoisted_N149511 <- (GDInstruction.matches this (left) 1)
                    javaReturn ((hoisted_N149496 /= hoisted_N149511) :: Bool)
            when (switchStart_ <= 96) $ do
                hoisted_N149578 <- jpure ((jget (this).inverted))
                hoisted_N149610 <- (GDInstructionOperands.number this name)
                hoisted_N149593 <- (GDInstruction.matches this (hoisted_N149610) 1)
                javaReturn ((hoisted_N149578 /= hoisted_N149593) :: Bool)
            when (switchStart_ <= 97) $ do
                jset stringField (jforceString ((if (Data.List.isInfixOf "]." name) then (jio (GDInstructionOperands.structurePath this name)) else name)))
                assignedValue <- (GDInstructionOperands.owner this (jget stringField))
                jset stringOwner (assignedValue)
                hoisted_N149802 <- (GDInstructionVariables.has ((jget (this).base.variables)) (jget stringOwner) (jget stringField))
                jset currentText (jforceString ((if hoisted_N149802 then (jio (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget stringOwner) (jget stringField)))))) else "")))
                hoisted_N149924 <- jpure ((jget (this).inverted))
                hoisted_N149979 <- (GDInstruction.s this 2)
                hoisted_N150007 <- (GDInstruction.p this 1)
                hoisted_N149939 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare (jget currentText) (hoisted_N149979)) - 1)) (hoisted_N150007) (0 :: Double))
                javaReturn ((hoisted_N149924 /= hoisted_N149939) :: Bool)
            when (switchStart_ <= 98) $ do
                hoisted_N150090 <- (GDInstructionOperands.owner this name)
                hoisted_N150190 <- (GDInstruction.s this 2)
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N150090) (if (Data.List.isInfixOf "]." name) then (jio (GDInstructionOperands.structurePath this name)) else name) (hoisted_N150190))
                javaReturn (True :: Bool)
            when (switchStart_ <= 99) $ do
                assignedValue <- (GDInstruction.s this 0)
                jset serialized (assignedValue)
                when (Prelude.null (jget serialized)) $ do
                    javaReturn (False :: Bool)
                assignedValue <- (JSONObject.new_1 (jget serialized))
                jset parsed (assignedValue)
                assignedValue <- (GDInstruction.p this 1)
                jset destinationPath (assignedValue)
                jset destinationOwner ((if ((jget (this).type_) == "JSONToVariableStructure2") then (javaCast (jget (this).base.scene) :: JavaObject) else (javaCast (jget (this).base.game) :: JavaObject)))
                (GDInstructionVariables.has ((jget (this).base.variables)) (jget destinationOwner) (jget destinationPath)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    hoisted_N150655 <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget destinationOwner) (jget destinationPath))
                    Control.Monad.void (GDInstruction.readStructure this (hoisted_N150655) (jget parsed))
                else do
                    hoisted_N150600 <- (GDInstruction.jsonValue this (jget parsed))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (jget destinationOwner) (jget destinationPath) (hoisted_N150600))
                javaReturn (True :: Bool)
            when (switchStart_ <= 100) $ do
                assignedValue <- (GDInstructionOperands.structurePath this name)
                jset globalTextPath (assignedValue)
                jset fieldDot ((jstringIndexOf (jget globalTextPath) '.' 0))
                jset rootField (jforceString ((if ((jget fieldDot) > 0) then (Prelude.take (((jget fieldDot)) - (0)) (Prelude.drop (0) (jget globalTextPath))) else (jget globalTextPath))))
                (HashMap.containsKey ((jget ((jget (this).base.game)).implicitStructureStrings)) (jget globalTextPath)) >>= \javaGuardValue_ -> when (javaGuardValue_ || (Prelude.not (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget (this).base.game) (jget rootField))))) $ do
                    hoisted_N151051 <- jpure ((jget (this).base.game))
                    hoisted_N151080 <- (GDInstruction.s this 2)
                    Control.Monad.void (HashMap.put ((jget (hoisted_N151051).implicitStructureStrings)) (jget globalTextPath) (hoisted_N151080))
                    javaReturn (True :: Bool)
                hoisted_N151146 <- jpure ((jget (this).base.game))
                hoisted_N151172 <- (GDInstruction.s this 2)
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N151146 (jget globalTextPath) (hoisted_N151172))
                javaReturn (True :: Bool)
            when (switchStart_ <= 101) $ do
                hoisted_N151253 <- jpure ((jget (this).base.game))
                hoisted_N151307 <- (GDInstructionOperands.numericVariable this (jget (this).base.game) name)
                hoisted_N151290 <- (GDInstruction.adjusted_j2 this (hoisted_N151307) 1)
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N151253 name (Prelude.realToFrac (hoisted_N151290) :: Double))
                javaReturn (True :: Bool)
            when (switchStart_ <= 102) $ do
                assignedValue <- (GDInstructionOperands.structurePath this name)
                jset textPath (assignedValue)
                hoisted_N151464 <- (GDInstruction.p this 1)
                jset textPrefix (jforceString ((if (("+" == (hoisted_N151464)) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget (this).base.scene) (jget textPath)))) then (javaToString (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) (jget textPath)))) else "")))
                hoisted_N151655 <- jpure ((jget (this).base.scene))
                hoisted_N151697 <- (GDInstruction.s this 2)
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N151655 (jget textPath) (jconcatStrings [((jget textPrefix)), (hoisted_N151697)]))
                javaReturn (True :: Bool)
            when (switchStart_ <= 103) $ do
                assignedValue <- (GDInstructionOperands.structurePath this name)
                jset numericPath (assignedValue)
                assignedValue <- (GDInstruction.n this 2)
                jset next (assignedValue)
                jset accumulate (((Data.List.isInfixOf "TimeDelta(" (jio (GDInstruction.p this 2))) && ((("+" == (jio (GDInstruction.p this 1))) || ("-" == (jio (GDInstruction.p this 1)))))))
                hoisted_N152006 <- (GDInstruction.p this 1)
                jset stored ((if (("=" == (hoisted_N152006)) || (Prelude.not (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget (this).base.scene) (jget numericPath))))) then (0 :: Double) else (jio (Number.doubleValue (((javaCast (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) (jget numericPath))) :: Number.Number)))))))
                jset prior ((if (jget accumulate) then ((jget stored) + ((javaCast (jio (HashMap.getOrDefault ((jget ((jget (this).base.state)).sceneFractions)) (jget numericPath) (Prelude.realToFrac (0.0) :: Double))) :: Double))) else (jget stored)))
                case (jio (GDInstruction.p this 1)) of
                    switchValue | switchValue == "+" -> do
                        jset result (((jget prior) + (jget next)))
                        pure ()
                    switchValue | switchValue == "-" -> do
                        jset result (((jget prior) - (jget next)))
                        pure ()
                    switchValue | switchValue == "*" -> do
                        jset result (((jget prior) * (jget next)))
                        pure ()
                    switchValue | switchValue == "/" -> do
                        jset result (((jget prior) / (jget next)))
                        pure ()
                    _ -> do
                        jset result ((jget next))
                hoisted_N152667 <- jpure ((jget (this).base.scene))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N152667 (jget numericPath) (Prelude.realToFrac (jget result) :: Double))
                if ((Data.List.isInfixOf ".DraggableSliderControl::" (jio (GDInstruction.p this 2))) || (((("=" == (jio (GDInstruction.p this 1))) && (((Data.List.isInfixOf "/" (jio (GDInstruction.p this 2))) || (Data.List.isInfixOf "ExtendedMath::" (jio (GDInstruction.p this 2)))))) && ((jget result) /= (jrint (jget result)))))) then do
                    hoisted_N153051 <- jpure ((jget (this).base.state))
                    Control.Monad.void (HashMap.put ((jget (hoisted_N153051).sliderNumbers)) (jget numericPath) (Prelude.realToFrac (jget result) :: Double))
                else do
                    Control.Monad.void (HashMap.remove ((jget ((jget (this).base.state)).sliderNumbers)) (jget numericPath))
                readIORef accumulate >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    hoisted_N153225 <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) (jget numericPath))
                    written <- (Number.doubleValue (((javaCast hoisted_N153225 :: Number.Number))))
                    hoisted_N153326 <- jpure ((jget (this).base.state))
                    Control.Monad.void (HashMap.put ((jget (hoisted_N153326).sceneFractions)) (jget numericPath) (Prelude.realToFrac ((jget result) - written) :: Double))
                else do
                    Control.Monad.void (HashMap.remove ((jget ((jget (this).base.state)).sceneFractions)) (jget numericPath))
                javaReturn (True :: Bool)
            when (switchStart_ <= 104) $ do
                when ((Data.List.isInfixOf "]." name) && ((jstringIndexOf name '[' 0) > 0)) $ do
                    field <- (GDInstructionOperands.structurePath this name)
                    root <- (GDInstructionOperands.owner this field)
                    hoisted_N153665 <- (GDInstruction.p this 1)
                    priorChildValue <- jpure ((if ("=" == (hoisted_N153665)) then (0 :: Double) else (jio (GDInstructionOperands.numericVariable this root field))))
                    hoisted_N153809 <- (GDInstruction.adjusted_j2 this (priorChildValue) 1)
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) root field (Prelude.realToFrac (hoisted_N153809) :: Double))
                    javaReturn (True :: Bool)
                when (((((Data.List.isInfixOf "." name) && (Prelude.not (Data.List.isPrefixOf "this." name))) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jio (GDInstructionOperands.owner this name)) (Prelude.take (((jstringIndexOf name '.' 0)) - (0)) (Prelude.drop (0) name)))))) || (((((jstringIndexOf name '[' 0) > 0) && (Data.List.isSuffixOf "]" name)) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jio (GDInstructionOperands.owner this name)) (Prelude.take (((jstringIndexOf name '[' 0)) - (0)) (Prelude.drop (0) name))))))) $ do
                    path <- (GDInstructionOperands.structurePath this name)
                    variableOwner <- (GDInstructionOperands.owner this path)
                    hoisted_N154420 <- (GDInstruction.p this 1)
                    oldValue <- jpure ((if ("=" == (hoisted_N154420)) then (0 :: Double) else (jio (GDInstructionOperands.numericVariable this variableOwner path))))
                    hoisted_N154564 <- (GDInstruction.adjusted_j2 this (oldValue) 1)
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) variableOwner path (Prelude.realToFrac (hoisted_N154564) :: Double))
                    javaReturn (True :: Bool)
                when (("=" == (jio (GDInstruction.p this 1))) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jio (GDInstructionOperands.owner this name)) name))) $ do
                    hoisted_N154764 <- (GDInstructionOperands.owner this name)
                    hoisted_N154813 <- (GDInstruction.n this 2)
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N154764) name (Prelude.realToFrac (hoisted_N154813) :: Double))
                    javaReturn (True :: Bool)
                hoisted_N154889 <- jpure ((jget (this).base.state))
                hoisted_N154870 <- (HashMap.getOrDefault ((jget (hoisted_N154889).eventNumbers)) name (Prelude.realToFrac (0.0) :: Double))
                jset previous (((javaCast hoisted_N154870 :: Double)))
                assignedValue <- (GDInstruction.n this 2)
                jset operand (assignedValue)
                case (jio (GDInstruction.p this 1)) of
                    switchValue | switchValue == "+" -> do
                        hoisted_N155040 <- jpure ((jget (this).base.state))
                        Control.Monad.void (HashMap.put ((jget (hoisted_N155040).eventNumbers)) name (Prelude.realToFrac ((jget previous) + (jget operand)) :: Double))
                        pure ()
                    switchValue | switchValue == "-" -> do
                        hoisted_N155151 <- jpure ((jget (this).base.state))
                        Control.Monad.void (HashMap.put ((jget (hoisted_N155151).eventNumbers)) name (Prelude.realToFrac ((jget previous) - (jget operand)) :: Double))
                        pure ()
                    switchValue | switchValue == "*" -> do
                        hoisted_N155262 <- jpure ((jget (this).base.state))
                        Control.Monad.void (HashMap.put ((jget (hoisted_N155262).eventNumbers)) name (Prelude.realToFrac ((jget previous) * (jget operand)) :: Double))
                        pure ()
                    switchValue | switchValue == "/" -> do
                        hoisted_N155373 <- jpure ((jget (this).base.state))
                        Control.Monad.void (HashMap.put ((jget (hoisted_N155373).eventNumbers)) name (Prelude.realToFrac ((jget previous) / (jget operand)) :: Double))
                        pure ()
                    _ -> do
                        hoisted_N155475 <- jpure ((jget (this).base.state))
                        Control.Monad.void (HashMap.put ((jget (hoisted_N155475).eventNumbers)) name (Prelude.realToFrac (jget operand) :: Double))
                javaReturn (True :: Bool)
            when (switchStart_ <= 105) $ do
                hoisted_N155566 <- jpure ((jget (this).inverted))
                hoisted_N155581 <- (GDInstructionState.pinching ((jget (this).base.state)))
                javaReturn ((hoisted_N155566 /= hoisted_N155581) :: Bool)
            when (switchStart_ <= 106) $ do
                jset horizontal (((jget (this).type_) == "TouchX"))
                hoisted_N155693 <- jpure ((jget (this).inverted))
                hoisted_N155760 <- (GDInstruction.n this 1)
                hoisted_N155730 <- (GDInstructionState.touchCoordinate ((jget (this).base.state)) (jd2i hoisted_N155760) (jget horizontal))
                hoisted_N155708 <- (GDInstruction.matches this (Prelude.fromIntegral (jint (hoisted_N155730 + ((if (jget horizontal) then (jio (GDInstructionState.cameraLeft ((jget (this).base.state)) (jio (GDInstruction.s this 4)))) else (jio (GDInstructionState.cameraTop ((jget (this).base.state)) (jio (GDInstruction.s this 4))))))))) 2)
                javaReturn ((hoisted_N155693 /= hoisted_N155708) :: Bool)
            when (switchStart_ <= 107) $ do
                hoisted_N155958 <- jpure ((jget (this).inverted))
                hoisted_N156003 <- (GDInstruction.n this 1)
                hoisted_N155973 <- (GDInstructionState.ended ((jget (this).base.state)) (jd2i hoisted_N156003))
                javaReturn ((hoisted_N155958 /= hoisted_N155973) :: Bool)
            when (switchStart_ <= 108) $ do
                assignedValue <- (TouchScreenFactory.getInstance)
                jset touchScreenFactory (assignedValue)
                hoisted_N156088 <- jpure ((jget (this).inverted))
                hoisted_N156112 <- (TouchScreenFactory.isTouch ((jget touchScreenFactory)))
                javaReturn ((hoisted_N156088 /= ((hoisted_N156112 && (((Prelude.not (jio (GDConfig.isFingerControls ((jio (GDConfig.getInstance)))))) || ((jio (TouchScreenFactory.getTouchScreenType ((jget touchScreenFactory)))) /= (jget ((jio (TouchScreenTypesFactory.getInstance))).nOTOUCH))))))) :: Bool)
            when (switchStart_ <= 109) $ do
                javaReturn ((jget (this).inverted) :: Bool)
            when (switchStart_ <= 110) $ do
                hoisted_N156297 <- jpure ((jget (this).inverted))
                hoisted_N156312 <- (GDInstructionState.anyKeyReleased ((jget (this).base.state)))
                javaReturn ((hoisted_N156297 /= hoisted_N156312) :: Bool)
            when (switchStart_ <= 111) $ do
                hoisted_N156377 <- jpure ((jget (this).base.state))
                hoisted_N156396 <- (GDInstruction.s this 1)
                Control.Monad.void (GDVoiceRecognition.listen ((jget (hoisted_N156377).voiceRecognition)) (hoisted_N156396))
                javaReturn (True :: Bool)
            when (switchStart_ <= 112) $ do
                hoisted_N156457 <- jpure ((jget (this).inverted))
                hoisted_N156472 <- (GDVoiceRecognition.success ((jget ((jget (this).base.state)).voiceRecognition)))
                javaReturn ((hoisted_N156457 /= hoisted_N156472) :: Bool)
            when (switchStart_ <= 113) $ do
                hoisted_N156536 <- jpure ((jget (this).inverted))
                hoisted_N156551 <- (GDVoiceRecognition.failed ((jget ((jget (this).base.state)).voiceRecognition)))
                javaReturn ((hoisted_N156536 /= hoisted_N156551) :: Bool)
            when (switchStart_ <= 114) $ do
                hoisted_N156615 <- jpure ((jget (this).inverted))
                hoisted_N156660 <- (GDInstruction.n this 1)
                hoisted_N156630 <- (GDInstructionState.buttonHeld ((jget (this).base.state)) (jd2i hoisted_N156660) "")
                javaReturn ((hoisted_N156615 /= hoisted_N156630) :: Bool)
            when (switchStart_ <= 115) $ do
                hoisted_N156723 <- jpure ((jget (this).inverted))
                hoisted_N156768 <- (GDInstruction.n this 1)
                hoisted_N156795 <- (GDInstruction.s this 2)
                hoisted_N156738 <- (GDInstructionState.buttonReleased ((jget (this).base.state)) (jd2i hoisted_N156768) (hoisted_N156795))
                javaReturn ((hoisted_N156723 /= hoisted_N156738) :: Bool)
            when (switchStart_ <= 116) $ do
                hoisted_N156863 <- jpure ((jget (this).inverted))
                hoisted_N156928 <- (GDInstruction.n this 3)
                hoisted_N156955 <- (GDInstruction.s this 4)
                hoisted_N156898 <- (GDInstructionState.touchStick ((jget (this).base.state)) (jd2i hoisted_N156928) (hoisted_N156955) (Data.List.isSuffixOf "StickAngle" (jget (this).type_)))
                hoisted_N157017 <- (GDInstruction.p this 1)
                hoisted_N157042 <- (GDInstruction.n this 2)
                hoisted_N156878 <- (GDInstructionOperands.compare (hoisted_N156898) (hoisted_N157017) (hoisted_N157042))
                javaReturn ((hoisted_N156863 /= hoisted_N156878) :: Bool)
            when (switchStart_ <= 117) $ do
                hoisted_N157097 <- jpure ((jget (this).inverted))
                hoisted_N157162 <- (GDInstruction.n this 3)
                hoisted_N157189 <- (GDInstruction.s this 4)
                hoisted_N157132 <- (GDInstructionState.stick_j3 ((jget (this).base.state)) (jd2i hoisted_N157162) (hoisted_N157189) False)
                hoisted_N157222 <- (GDInstruction.p this 1)
                hoisted_N157247 <- (GDInstruction.n this 2)
                hoisted_N157112 <- (GDInstructionOperands.compare (hoisted_N157132) (hoisted_N157222) (hoisted_N157247))
                javaReturn ((hoisted_N157097 /= hoisted_N157112) :: Bool)
            when (switchStart_ <= 118) $ do
                hoisted_N157302 <- jpure ((jget (this).inverted))
                hoisted_N157347 <- (GDInstruction.n this 1)
                hoisted_N157374 <- (GDInstruction.s this 2)
                hoisted_N157317 <- (GDInstructionState.gamepadJustPressed ((jget (this).base.state)) (jd2i hoisted_N157347) (hoisted_N157374))
                javaReturn ((hoisted_N157302 /= hoisted_N157317) :: Bool)
            when (switchStart_ <= 119) $ do
                hoisted_N157427 <- jpure ((jget (this).inverted))
                hoisted_N157472 <- (GDInstruction.n this 1)
                hoisted_N157442 <- (GDInstructionState.anyGamepadButtonReleased ((jget (this).base.state)) (jd2i hoisted_N157472))
                javaReturn ((hoisted_N157427 /= hoisted_N157442) :: Bool)
            when (switchStart_ <= 120) $ do
                hoisted_N157529 <- jpure ((jget (this).inverted))
                hoisted_N157586 <- (GDInstruction.s this 2)
                hoisted_N157611 <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
                hoisted_N157544 <- (GDInstructionState.touchBeganOnSide ((jget (this).base.state)) (Prelude.map Data.Char.toLower "Left" == Prelude.map Data.Char.toLower (hoisted_N157586)) (hoisted_N157611))
                javaReturn ((hoisted_N157529 /= hoisted_N157544) :: Bool)
            when (switchStart_ <= 121) $ do
                do
                    end <- jpure ((jint ((jlength (jget (this).parameters)) - 1)))
                    hoisted_N157765 <- (GDInstruction.p this end)
                    animationIndex <- (jparseInt (hoisted_N157765))
                    hoisted_N157823 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N157823) (jget (this).base.selection))
                    jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \player -> javaIteration (pure ()) $ do
                        when ((Prelude.not (jio (GDPlatformMotion.grounded ((jget ((jget (this).base.state)).platforms)) (jget player)))) || (Prelude.not ((jio (GDInstruction.p this animationIndex)) == (jio (GDObject.getAnimationFromIndex ((jget ((jget player)).gdObject)) (jget ((jget ((jget player)).gdObject)).animation)))))) $ do
                            throwIO JavaContinue
                        frame <- (IndexedAnimation.getFrame ((jio (GDGameLayer.getIndexedAnimationInterface ((jget player))))))
                        forM_ [(jint (animationIndex + 1)) .. end - 1] $ \i -> javaIteration (pure ()) $ do
                            when (frame == (jio (jparseInt (jio (GDInstruction.p this i))))) $ do
                                javaReturn ((Prelude.not (jget (this).inverted)) :: Bool)
                    javaReturn ((jget (this).inverted) :: Bool)
            when (switchStart_ <= 122) $ do
                hoisted_N158418 <- jpure ((jget (this).base.state))
                hoisted_N158437 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N158462 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                Control.Monad.void (GDRelativePointer.request ((jget (hoisted_N158418).relativePointer)) (hoisted_N158437) (hoisted_N158462))
                javaReturn (True :: Bool)
            when (switchStart_ <= 123) $ do
                Control.Monad.void (GDRelativePointer.exit ((jget ((jget (this).base.state)).relativePointer)))
                javaReturn (True :: Bool)
            when (switchStart_ <= 124) $ do
                javaReturn ((jget (this).inverted) :: Bool)
            when (switchStart_ <= 125) $ do
                javaReturn ((Prelude.not (jget (this).inverted)) :: Bool)
            when (switchStart_ <= 126) $ do
                hoisted_N158686 <- jpure ((jget (this).inverted))
                hoisted_N158701 <- (GDRelativePointer.active ((jget ((jget (this).base.state)).relativePointer)))
                javaReturn ((hoisted_N158686 /= hoisted_N158701) :: Bool)
            when (switchStart_ <= 127) $ do
                hoisted_N158777 <- jpure ((jget (this).base.state))
                hoisted_N158796 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N158821 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                Control.Monad.void (GDRelativePointer.hover ((jget (hoisted_N158777).relativePointer)) (hoisted_N158796) (hoisted_N158821))
                javaReturn (((jget (this).inverted) /= ((((jget ((jget ((jget (this).base.state)).relativePointer)).dx) /= ((0 :: Double))) || ((jget ((jget ((jget (this).base.state)).relativePointer)).dy) /= ((0 :: Double)))))) :: Bool)
            when (switchStart_ <= 128) $ do
                hoisted_N159048 <- jpure ((jget (this).base.state))
                hoisted_N159067 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N159092 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                Control.Monad.void (GDRelativePointer.hover ((jget (hoisted_N159048).relativePointer)) (hoisted_N159067) (hoisted_N159092))
                hoisted_N159128 <- jpure ((jget (this).inverted))
                hoisted_N159143 <- (GDInstruction.matches this (if (Data.List.isSuffixOf "MovementX" (jget (this).type_)) then (jget ((jget ((jget (this).base.state)).relativePointer)).dx) else (jget ((jget ((jget (this).base.state)).relativePointer)).dy)) 1)
                javaReturn ((hoisted_N159128 /= hoisted_N159143) :: Bool)
            when (switchStart_ <= 129) $ do
                hoisted_N159311 <- jpure ((jget (this).inverted))
                hoisted_N159326 <- (GDInstruction.matches this (jget ((jget ((jget (this).base.state)).relativePointer)).touchSpeed) 1)
                javaReturn ((hoisted_N159311 /= hoisted_N159326) :: Bool)
            when (switchStart_ <= 130) $ do
                hoisted_N159427 <- jpure ((jget ((jget (this).base.state)).relativePointer))
                assignedValue <- (GDInstruction.adjusted_j2 this (jget ((jget ((jget (this).base.state)).relativePointer)).dx) 1)
                jset (hoisted_N159427).dx (assignedValue)
                javaReturn (True :: Bool)
            when (switchStart_ <= 131) $ do
                hoisted_N159565 <- jpure ((jget ((jget (this).base.state)).relativePointer))
                assignedValue <- (GDInstruction.adjusted_j2 this (jget ((jget ((jget (this).base.state)).relativePointer)).dy) 1)
                jset (hoisted_N159565).dy (assignedValue)
                javaReturn (True :: Bool)
            when (switchStart_ <= 132) $ do
                hoisted_N159703 <- jpure ((jget ((jget (this).base.state)).relativePointer))
                assignedValue <- (GDInstruction.adjusted_j2 this (jget ((jget ((jget (this).base.state)).relativePointer)).touchSpeed) 1)
                jset (hoisted_N159703).touchSpeed (assignedValue)
                javaReturn (True :: Bool)
            when (switchStart_ <= 133) $ do
                hoisted_N159832 <- jpure ((jget (this).inverted))
                hoisted_N159873 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N159898 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                hoisted_N159847 <- (GDInstructionState.cursorMoving ((jget (this).base.state)) (hoisted_N159873) (hoisted_N159898))
                javaReturn ((hoisted_N159832 /= hoisted_N159847) :: Bool)
            when (switchStart_ <= 134) $ do
                hoisted_N159953 <- jpure ((jget (this).inverted))
                hoisted_N159994 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N160019 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                hoisted_N160044 <- (GDInstruction.n this 1)
                hoisted_N159968 <- (GDInstructionState.cursorStill ((jget (this).base.state)) (hoisted_N159994) (hoisted_N160019) (hoisted_N160044))
                javaReturn ((hoisted_N159953 /= hoisted_N159968) :: Bool)
            when (switchStart_ <= 135) $ do
                hoisted_N160096 <- jpure ((jget (this).inverted))
                hoisted_N160155 <- (GDInstruction.n this 1)
                javaReturn ((hoisted_N160096 /= (Prelude.not (Prelude.null (jio (GDInstructionState.gamepadType ((jget (this).base.state)) (jd2i hoisted_N160155)))))) :: Bool)
            when (switchStart_ <= 136) $ do
                do
                    controllerPlayer <- (GDInstruction.n this 1)
                    controllerType <- (GDInstruction.s this 2)
                    when ((((controllerPlayer < ((1 :: Double))) || (controllerPlayer > ((5 :: Double)))) || (controllerPlayer /= ((Prelude.fromIntegral (jd2i controllerPlayer))))) || (Prelude.null controllerType)) $ do
                        javaReturn ((jget (this).inverted) :: Bool)
                    controllerName <- (GDInstructionState.gamepadType ((jget (this).base.state)) (jd2i controllerPlayer))
                    length <- jpure ((Prelude.length controllerType))
                    forM_ [0 .. (jint ((Prelude.length controllerName) - length))] $ \offset -> javaIteration (pure ()) $ do
                        when (jstringRegionMatches controllerName True offset controllerType 0 length) $ do
                            javaReturn ((Prelude.not (jget (this).inverted)) :: Bool)
                    javaReturn ((jget (this).inverted) :: Bool)
            when (switchStart_ <= 137) $ do
                hoisted_N160878 <- jpure ((jget (this).inverted))
                hoisted_N160919 <- (GDInstruction.s this 3)
                hoisted_N160893 <- (GDInstructionState.held ((jget (this).base.state)) (hoisted_N160919))
                javaReturn ((hoisted_N160878 /= hoisted_N160893) :: Bool)
            when (switchStart_ <= 138) $ do
                (GDInstructionState.gamepadCount ((jget (this).base.state))) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
                    hoisted_N161016 <- jpure ((jget (this).inverted))
                    hoisted_N161061 <- (GDInstruction.n this 1)
                    hoisted_N161088 <- (GDInstruction.s this 2)
                    hoisted_N161031 <- (GDInstructionState.buttonHeld ((jget (this).base.state)) (jd2i hoisted_N161061) (hoisted_N161088))
                    javaReturn ((hoisted_N161016 /= hoisted_N161031) :: Bool)
                hoisted_N161126 <- jpure ((jget (this).inverted))
                hoisted_N161167 <- (GDInstruction.s this 2)
                hoisted_N161141 <- (GDInstructionState.held ((jget (this).base.state)) (hoisted_N161167))
                javaReturn ((hoisted_N161126 /= hoisted_N161141) :: Bool)
            when (switchStart_ <= 139) $ do
                hoisted_N161220 <- jpure ((jget (this).inverted))
                hoisted_N161261 <- (GDInstruction.s this 2)
                hoisted_N161235 <- (GDInstructionState.held ((jget (this).base.state)) (hoisted_N161261))
                javaReturn ((hoisted_N161220 /= hoisted_N161235) :: Bool)
            when (switchStart_ <= 140) $ do
                hoisted_N161314 <- jpure ((jget (this).inverted))
                hoisted_N161329 <- (GDInstructionState.justPressed ((jget (this).base.state)) "Escape")
                javaReturn ((hoisted_N161314 /= hoisted_N161329) :: Bool)
            when (switchStart_ <= 141) $ do
                hoisted_N161406 <- jpure ((jget (this).inverted))
                hoisted_N161447 <- (GDInstruction.s this 1)
                hoisted_N161421 <- (GDInstructionState.held ((jget (this).base.state)) (hoisted_N161447))
                javaReturn ((hoisted_N161406 /= hoisted_N161421) :: Bool)
            when (switchStart_ <= 142) $ do
                hoisted_N161512 <- jpure ((jget (this).base.state))
                hoisted_N161535 <- (GDInstruction.n this 0)
                Control.Monad.void (GDDeviceVibration.start ((jget (hoisted_N161512).vibration)) (jd2i hoisted_N161535))
                javaReturn (True :: Bool)
            when (switchStart_ <= 143) $ do
                hoisted_N161612 <- jpure ((jget (this).base.state))
                hoisted_N161631 <- (GDInstruction.s this 0)
                Control.Monad.void (GDDeviceVibration.startPattern ((jget (hoisted_N161612).vibration)) (hoisted_N161631))
                javaReturn (True :: Bool)
            when (switchStart_ <= 144) $ do
                hoisted_N161704 <- jpure ((jget (this).base.state))
                hoisted_N161723 <- (GDInstruction.p this 1)
                hoisted_N161767 <- (GDInstruction.p this 2)
                hoisted_N161836 <- (GDInstruction.s this 3)
                Control.Monad.void (GDSceneSave.configure ((jget (hoisted_N161704).saves)) (hoisted_N161723) ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N161767)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)) == "true")) (hoisted_N161836))
                javaReturn (True :: Bool)
            when (switchStart_ <= 145) $ do
                hoisted_N161942 <- jpure ((jget (this).inverted))
                hoisted_N161975 <- jpure ((jget (this).base.state))
                hoisted_N162062 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                hoisted_N161957 <- (GDSceneSave.completed ((jget (hoisted_N161975).saves)) (Data.List.isPrefixOf "SaveState::Save" (jget (this).type_)) (Data.List.isSuffixOf "Succeeded" (jget (this).type_)) (hoisted_N162062))
                javaReturn ((hoisted_N161942 /= hoisted_N161957) :: Bool)
            when (switchStart_ <= 146) $ do
                hoisted_N162132 <- jpure ((jget (this).inverted))
                hoisted_N162182 <- jpure ((jget (this).base.state))
                hoisted_N162235 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N162164 <- (GDSceneSave.elapsed ((jget (hoisted_N162182).saves)) (Data.List.isSuffixOf "Save" (jget (this).type_)) (hoisted_N162235))
                hoisted_N162147 <- (GDInstruction.matches this (hoisted_N162164) 1)
                javaReturn ((hoisted_N162132 /= hoisted_N162147) :: Bool)
            when (switchStart_ <= 147) $ do
                Control.Monad.void (GDInstructionState.listenForOrientation ((jget (this).base.state)) True)
                javaReturn (True :: Bool)
            when (switchStart_ <= 148) $ do
                Control.Monad.void (GDInstructionState.listenForOrientation ((jget (this).base.state)) False)
                javaReturn (True :: Bool)
            when (switchStart_ <= 149) $ do
                hoisted_N162426 <- jpure ((jget (this).inverted))
                hoisted_N162441 <- (GDInstructionState.orientationActive ((jget (this).base.state)))
                javaReturn ((hoisted_N162426 /= hoisted_N162441) :: Bool)
            when (switchStart_ <= 150) $ do
                Control.Monad.void (GDDeviceVibration.stop ((jget ((jget (this).base.state)).vibration)))
                javaReturn (True :: Bool)
            when (switchStart_ <= 151) $ do
                hoisted_N162580 <- (GDInstruction.s this 1)
                Control.Monad.void (GDInstructionState.resetTimer ((jget (this).base.state)) (hoisted_N162580))
                javaReturn (True :: Bool)
            when (switchStart_ <= 152) $ do
                do
                    requireHit <- jpure (((jget (this).type_) == "AnyCollisionPoint"))
                    pointX <- (GDInstruction.n this 1)
                    pointY <- (GDInstruction.n this 2)
                    Control.Monad.void (GDInstructionOperands.collect this name (jget (this).base.selection))
                    jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
                        when ((Prelude.not (jio (GDGameLayer.isDestroyed ((jget candidate))))) && (jio (GDPlatformMotion.contains ((jget ((jget (this).base.state)).platforms)) (jget candidate) (jint (Prelude.fromIntegral (jroundd (pointX + ((jget (this).originX) * ((jf2d (Prelude.abs (jget ((jget ((jget candidate)).gdObject)).scaleX))))))))) (jint (Prelude.fromIntegral (jroundd (pointY + ((jget (this).originY) * ((jf2d (Prelude.abs (jget ((jget ((jget candidate)).gdObject)).scaleY)))))))))))) $ do
                            javaReturn (((jget (this).inverted) /= requireHit) :: Bool)
                    javaReturn (((jget (this).inverted) == requireHit) :: Bool)
            when (switchStart_ <= 153) $ do
                jset matchRequired (((jget (this).type_) == "CursorOnAny"))
                jset visibleOnly (((jget (this).type_) == "NoCursorOnVisibleObject"))
                Control.Monad.void (GDInstructionOperands.collect this name (jget (this).base.selection))
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
                    readIORef visibleOnly >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not (jio (GDGameLayer.isVisible ((jget candidate)))))) $ do
                        throwIO JavaContinue
                    when ((Prelude.not (jio (GDGameLayer.isDestroyed ((jget candidate))))) && (jio (GDInstructionState.overPointer ((jget (this).base.state)) (jget candidate) (jio (GDUtil.mouseX_j0 ((jget (this).base.util)))) (jio (GDUtil.mouseY_j0 ((jget (this).base.util))))))) $ do
                        javaReturn (((jget (this).inverted) /= (jget matchRequired)) :: Bool)
                javaReturn (((jget (this).inverted) == (jget matchRequired)) :: Bool)
            when (switchStart_ <= 154) $ do
                Control.Monad.void (GDInstructionOperands.collect this name (jget (this).base.selection))
                jset joystickPressed (False)
                Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \joystick -> javaIteration (pure ()) $ do
                    (GDInstructionState.pressing ((jget (this).base.state)) (jget joystick)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        jset joystickPressed (True)
                        pure ()
                hoisted_N164061 <- jpure ((jget (this).inverted))
                javaReturn ((hoisted_N164061 /= ((if ("NoJoystickPressed" == (jget (this).type_)) then (Prelude.not (jget joystickPressed)) else (jget joystickPressed)))) :: Bool)
            when (switchStart_ <= 155) $ do
                hoisted_N164202 <- jpure ((jget (this).inverted))
                hoisted_N164243 <- (GDInstruction.s this 1)
                hoisted_N164217 <- (GDInstructionState.pointerDown_j1 ((jget (this).base.state)) (hoisted_N164243))
                javaReturn ((hoisted_N164202 /= hoisted_N164217) :: Bool)
            when (switchStart_ <= 156) $ do
                hoisted_N164305 <- jpure ((jget ((jget (this).base.state)).swipe))
                hoisted_N164350 <- (GDInstruction.p this 1)
                jset (hoisted_N164305).enabled ((Prelude.map Data.Char.toLower (hoisted_N164350) == "true"))
                readIORef ((jget ((jget (this).base.state)).swipe)).enabled >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    jset ((jget ((jget (this).base.state)).swipe)).active (False)
                javaReturn (True :: Bool)
            when (switchStart_ <= 157) $ do
                hoisted_N164527 <- jpure ((jget ((jget (this).base.state)).swipe))
                assignedValue <- (GDInstruction.s this 2)
                jset (hoisted_N164527).layer (assignedValue)
                javaReturn (True :: Bool)
            when (switchStart_ <= 158) $ do
                hoisted_N164623 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N164623) (jget (this).base.selection))
                readIORef ((jget ((jget (this).base.state)).swipe)).active >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \painter -> javaIteration (pure ()) $ do
                        when (javaInstanceOf (jget ((jget painter)).primitiveDrawing) "GDPrimitiveDrawing") $ do
                            swipe <- jpure ((jget ((jget (this).base.state)).swipe))
                            hoisted_N164847 <- jpure ((jget ((jget painter)).primitiveDrawing))
                            hoisted_N164890 <- jpure ((jget (swipe).x))
                            hoisted_N164909 <- (GDGameLayer.getXP ((jget painter)))
                            hoisted_N164934 <- jpure ((jget (swipe).y))
                            hoisted_N164953 <- (GDGameLayer.getYP ((jget painter)))
                            hoisted_N164978 <- jpure ((jget (swipe).lastX))
                            hoisted_N164997 <- (GDGameLayer.getXP ((jget painter)))
                            hoisted_N165022 <- jpure ((jget (swipe).lastY))
                            hoisted_N165041 <- (GDGameLayer.getYP ((jget painter)))
                            hoisted_N165065 <- (GDInstruction.n this 2)
                            Control.Monad.void (GDPrimitiveDrawing.draw (((javaCast hoisted_N164847 :: GDPrimitiveDrawing.GDPrimitiveDrawing))) False (jint (hoisted_N164890 - hoisted_N164909)) (jint (hoisted_N164934 - hoisted_N164953)) (jint (hoisted_N164978 - hoisted_N164997)) (jint (hoisted_N165022 - hoisted_N165041)) (jd2i hoisted_N165065))
                javaReturn (True :: Bool)
            when (switchStart_ <= 159) $ do
                javaReturn (((jget (this).inverted) /= (jget ((jget ((jget (this).base.state)).swipe)).active)) :: Bool)
            when (switchStart_ <= 160) $ do
                hoisted_N165264 <- jpure ((jget (this).inverted))
                hoisted_N165288 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                javaReturn ((hoisted_N165264 /= ((hoisted_N165288 == (jget ((jget ((jget (this).base.state)).swipe)).endFrame)))) :: Bool)
            when (switchStart_ <= 161) $ do
                hoisted_N165379 <- jpure ((jget (this).inverted))
                hoisted_N165411 <- jpure ((jget (this).base.state))
                hoisted_N165430 <- (GDInstruction.s this 1)
                hoisted_N165394 <- (Swipe.direction ((jget (hoisted_N165411).swipe)) (hoisted_N165430))
                javaReturn ((hoisted_N165379 /= hoisted_N165394) :: Bool)
            when (switchStart_ <= 162) $ do
                hoisted_N165498 <- jpure ((jget (this).inverted))
                hoisted_N165547 <- jpure ((jget (this).base.state))
                hoisted_N165566 <- jpure ((jget (this).type_))
                hoisted_N165582 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N165530 <- (Swipe.value ((jget (hoisted_N165547).swipe)) hoisted_N165566 (hoisted_N165582))
                hoisted_N165513 <- (GDInstruction.matches this (hoisted_N165530) 1)
                javaReturn ((hoisted_N165498 /= hoisted_N165513) :: Bool)
            when (switchStart_ <= 163) $ do
                hoisted_N165647 <- jpure ((jget (this).inverted))
                hoisted_N165662 <- (GDInstructionState.anyKeyPressed ((jget (this).base.state)))
                javaReturn ((hoisted_N165647 /= hoisted_N165662) :: Bool)
            when (switchStart_ <= 164) $ do
                hoisted_N165715 <- jpure ((jget (this).inverted))
                hoisted_N165747 <- (GDInstructionOperands.countInstances this name ((jlength (jget (this).base.instanceFilters)) > 0))
                hoisted_N165730 <- (GDInstruction.matches this (Prelude.fromIntegral hoisted_N165747) 1)
                javaReturn ((hoisted_N165715 /= hoisted_N165730) :: Bool)
            when (switchStart_ <= 165) $ do
                hoisted_N165848 <- jpure ((jget (this).inverted))
                hoisted_N165889 <- (GDInstruction.s this 1)
                hoisted_N165863 <- (GDInstructionState.justReleased ((jget (this).base.state)) (hoisted_N165889))
                javaReturn ((hoisted_N165848 /= hoisted_N165863) :: Bool)
            when (switchStart_ <= 166) $ do
                hoisted_N165942 <- jpure ((jget (this).inverted))
                hoisted_N165983 <- (GDInstruction.s this 1)
                hoisted_N165957 <- (GDInstructionState.pointerReleased ((jget (this).base.state)) (hoisted_N165983))
                javaReturn ((hoisted_N165942 /= hoisted_N165957) :: Bool)
            when (switchStart_ <= 167) $ do
                Control.Monad.void (GDPhysicsWorld.changeGravityY ((jio (GDInstructionState.physics ((jget (this).base.state))))) this)
                javaReturn (True :: Bool)
            when (switchStart_ <= 168) $ do
                hoisted_N166169 <- jpure ((jget (this).inverted))
                hoisted_N166201 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N166277 <- (GDInstruction.n this 2)
                hoisted_N166193 <- (GDPhysicsWorld.jointValue hoisted_N166201 (Prelude.drop (Prelude.length "Physics2::") (jget (this).type_)) (jd2i hoisted_N166277))
                javaReturn ((hoisted_N166169 /= ((hoisted_N166193 /= ((0 :: Double))))) :: Bool)
            when (switchStart_ <= 169) $ do
                Control.Monad.void (GDPhysicsWorld.adjustJoint ((jio (GDInstructionState.physics ((jget (this).base.state))))) (jget (this).type_) this)
                javaReturn (True :: Bool)
            when (switchStart_ <= 170) $ do
                hoisted_N166904 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N166932 <- (GDInstruction.n this 2)
                hoisted_N166954 <- (GDInstruction.n this 3)
                Control.Monad.void (GDPhysicsWorld.gravity hoisted_N166904 (hoisted_N166932) (hoisted_N166954))
                javaReturn (True :: Bool)
            when (switchStart_ <= 171) $ do
                hoisted_N167016 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N167044 <- (GDInstruction.n this 2)
                Control.Monad.void (GDPhysicsWorld.timeScale_j1 hoisted_N167016 (hoisted_N167044))
                javaReturn (True :: Bool)
            when (switchStart_ <= 172) $ do
                hoisted_N167104 <- jpure ((jget (this).inverted))
                hoisted_N167144 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N167176 <- (GDInstruction.n this 2)
                hoisted_N167136 <- (GDPhysicsWorld.reactionForce hoisted_N167144 (jd2i hoisted_N167176))
                hoisted_N167119 <- (GDInstruction.matches this (hoisted_N167136) 3)
                javaReturn ((hoisted_N167104 /= hoisted_N167119) :: Bool)
            when (switchStart_ <= 173) $ do
                hoisted_N167245 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N167277 <- (GDInstruction.n this 2)
                hoisted_N167304 <- (GDInstruction.n this 3)
                hoisted_N167326 <- (GDInstruction.n this 4)
                Control.Monad.void (GDPhysicsWorld.target hoisted_N167245 (jd2i hoisted_N167277) (hoisted_N167304) (hoisted_N167326))
                javaReturn (True :: Bool)
            when (switchStart_ <= 174) $ do
                hoisted_N167388 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N167420 <- (GDInstruction.n this 2)
                Control.Monad.void (GDPhysicsWorld.remove hoisted_N167388 (jd2i hoisted_N167420))
                javaReturn (True :: Bool)
            when (switchStart_ <= 175) $ do
                javaReturn (((jget (this).inverted) /= (jget ((jget (this).base.state)).touchStarted)) :: Bool)
            when (switchStart_ <= 176) $ do
                hoisted_N167569 <- jpure ((jget (this).inverted))
                hoisted_N167610 <- (GDInstruction.s this 1)
                hoisted_N167584 <- (GDInstructionState.justPressed ((jget (this).base.state)) (hoisted_N167610))
                javaReturn ((hoisted_N167569 /= hoisted_N167584) :: Bool)
            when (switchStart_ <= 177) $ do
                when (Data.List.isInfixOf "." name) $ do
                    booleanOwner <- (GDInstructionOperands.owner this name)
                    hoisted_N167776 <- (GDInstructionVariables.has ((jget (this).base.variables)) booleanOwner name)
                    current <- jpure ((hoisted_N167776 && (jtoObject (True) == jtoObject ((jio (GDInstructionVariables.get ((jget (this).base.variables)) booleanOwner name))))))
                    hoisted_N167975 <- (GDInstruction.flag this current)
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) booleanOwner name ((hoisted_N167975)))
                    javaReturn (True :: Bool)
                hoisted_N168039 <- jpure ((jget (this).base.state))
                hoisted_N168132 <- jpure ((jget (this).base.state))
                hoisted_N168113 <- (HashMap.getOrDefault ((jget (hoisted_N168132).eventNumbers)) name (Prelude.realToFrac (0.0) :: Double))
                hoisted_N168083 <- (GDInstruction.flag this (((javaCast hoisted_N168113 :: Double)) /= ((0 :: Double))))
                Control.Monad.void (HashMap.put ((jget (hoisted_N168039).eventNumbers)) name (Prelude.realToFrac (if hoisted_N168083 then 1.0 else 0.0) :: Double))
                javaReturn (True :: Bool)
            when (switchStart_ <= 178) $ do
                when (Data.List.isInfixOf "." name) $ do
                    booleanOwner <- (GDInstructionOperands.owner this name)
                    hoisted_N168361 <- (GDInstructionVariables.has ((jget (this).base.variables)) booleanOwner name)
                    current <- jpure ((hoisted_N168361 && (jtoObject (True) == jtoObject ((jio (GDInstructionVariables.get ((jget (this).base.variables)) booleanOwner name))))))
                    hoisted_N168509 <- jpure ((jget (this).inverted))
                    hoisted_N168560 <- (GDInstruction.p this 1)
                    javaReturn ((hoisted_N168509 /= ((current == (Prelude.map Data.Char.toLower (hoisted_N168560) == "true")))) :: Bool)
                hoisted_N168600 <- jpure ((jget (this).inverted))
                hoisted_N168662 <- jpure ((jget (this).base.state))
                hoisted_N168643 <- (HashMap.getOrDefault ((jget (hoisted_N168662).eventNumbers)) name (Prelude.realToFrac (0.0) :: Double))
                hoisted_N168746 <- (GDInstruction.p this 1)
                javaReturn ((hoisted_N168600 /= ((((((javaCast hoisted_N168643 :: Double)) /= ((0 :: Double)))) == (Prelude.map Data.Char.toLower (hoisted_N168746) == "true")))) :: Bool)
            when (switchStart_ <= 179) $ do
                do
                    variable <- (GDInstructionOperands.structurePath this name)
                    hoisted_N168909 <- jpure ((jget (this).base.game))
                    hoisted_N168883 <- (GDInstructionVariables.has ((jget (this).base.variables)) hoisted_N168909 variable)
                    value <- jpure ((if hoisted_N168883 then (javaToString (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.game) variable))) else ((javaCast (jio (HashMap.getOrDefault ((jget ((jget (this).base.game)).implicitStructureStrings)) variable "")) :: String))))
                    hoisted_N169103 <- jpure ((jget (this).inverted))
                    hoisted_N169158 <- (GDInstruction.s this 2)
                    hoisted_N169186 <- (GDInstruction.p this 1)
                    hoisted_N169118 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare value (hoisted_N169158)) - 1)) (hoisted_N169186) (0 :: Double))
                    javaReturn ((hoisted_N169103 /= hoisted_N169118) :: Bool)
            when (switchStart_ <= 180) $ do
                when ((Data.List.isSuffixOf ".ObjectName()" name) && (jio (GDInstructionState.hasPointerInput ((jget (this).base.state))))) $ do
                    Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jint ((Prelude.length name) - (Prelude.length ".ObjectName()")))) - (0)) (Prelude.drop (0) name)) (jget (this).base.selection))
                    jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
                        when ((((jio (GDInstructionState.pressing ((jget (this).base.state)) (jget candidate))) || (jio (GDInstructionState.clicked ((jget (this).base.state)) (jget candidate))))) && (jio (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare (jget ((jget ((jget candidate)).gdObject)).name) (jio (GDInstruction.s this 2))) - 1)) (jio (GDInstruction.p this 1)) (0 :: Double)))) $ do
                            javaReturn ((Prelude.not (jget (this).inverted)) :: Bool)
                    javaReturn ((jget (this).inverted) :: Bool)
                hoisted_N169755 <- jpure ((jget (this).inverted))
                hoisted_N169798 <- (GDInstruction.s this 0)
                hoisted_N169823 <- (GDInstruction.s this 2)
                hoisted_N169851 <- (GDInstruction.p this 1)
                hoisted_N169770 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare hoisted_N169798 (hoisted_N169823)) - 1)) (hoisted_N169851) (0 :: Double))
                javaReturn ((hoisted_N169755 /= hoisted_N169770) :: Bool)
            when (switchStart_ <= 181) $ do
                hoisted_N169914 <- jpure ((jget (this).inverted))
                hoisted_N169955 <- (GDInstruction.s this 1)
                hoisted_N169929 <- (GDInstructionState.timerPaused ((jget (this).base.state)) (hoisted_N169955))
                javaReturn ((hoisted_N169914 /= hoisted_N169929) :: Bool)
            when (switchStart_ <= 182) $ do
                hoisted_N170028 <- (GDInstruction.s this 1)
                Control.Monad.void (GDInstructionState.pauseTimer ((jget (this).base.state)) (hoisted_N170028) True)
                javaReturn (True :: Bool)
            when (switchStart_ <= 183) $ do
                hoisted_N170114 <- (GDInstruction.s this 1)
                Control.Monad.void (GDInstructionState.pauseTimer ((jget (this).base.state)) (hoisted_N170114) False)
                javaReturn (True :: Bool)
            when (switchStart_ <= 184) $ do
                hoisted_N170180 <- jpure ((jget (this).inverted))
                hoisted_N170221 <- (GDInstruction.s this 1)
                hoisted_N170244 <- (GDInstruction.n this 2)
                hoisted_N170195 <- (GDInstructionState.repeatEvery ((jget (this).base.state)) (hoisted_N170221) (hoisted_N170244))
                javaReturn ((hoisted_N170180 /= hoisted_N170195) :: Bool)
            when (switchStart_ <= 185) $ do
                hoisted_N170296 <- jpure ((jget (this).inverted))
                hoisted_N170346 <- (GDInstruction.s this 2)
                hoisted_N170320 <- (GDInstructionState.timerSeconds ((jget (this).base.state)) (hoisted_N170346))
                hoisted_N170371 <- (GDInstruction.n this 1)
                javaReturn ((hoisted_N170296 /= ((hoisted_N170320 >= hoisted_N170371))) :: Bool)
            when (switchStart_ <= 186) $ do
                hoisted_N170423 <- jpure ((jget (this).inverted))
                hoisted_N170464 <- (GDInstruction.s this 1)
                hoisted_N170438 <- (GDInstructionState.justReleased ((jget (this).base.state)) (hoisted_N170464))
                javaReturn ((hoisted_N170423 /= hoisted_N170438) :: Bool)
            when (switchStart_ <= 187) $ do
                hoisted_N170517 <- jpure ((jget (this).inverted))
                hoisted_N170575 <- (GDInstruction.s this 1)
                hoisted_N170549 <- (GDInstructionState.timerSeconds ((jget (this).base.state)) (hoisted_N170575))
                hoisted_N170532 <- (GDInstruction.matches this (hoisted_N170549) 2)
                javaReturn ((hoisted_N170517 /= hoisted_N170532) :: Bool)
            when (switchStart_ <= 188) $ do
                assignedValue <- (GDInstruction.s this 2)
                jset item (assignedValue)
                hoisted_N170703 <- (GDInstruction.s this 1)
                jset itemCount ((jconcatStrings [("Inventories."), (hoisted_N170703), ("."), ((jget item)), (".Count")]))
                hoisted_N170760 <- jpure ((jget (this).inverted))
                javaReturn ((hoisted_N170760 /= ((((Prelude.not (Prelude.null (jget item))) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget (this).base.scene) (jget itemCount)))) && ((jio (Number.doubleValue (((javaCast (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) (jget itemCount))) :: Number.Number))))) > ((0 :: Double)))))) :: Bool)
            when (switchStart_ <= 189) $ do
                hoisted_N171050 <- jpure ((jget (this).type_))
                hoisted_N171023 <- (HashMap.get ((jget (this).behaviorExpressions)) hoisted_N171050)
                hoisted_N171101 <- (GDInstruction.s this 1)
                hoisted_N171124 <- (GDInstruction.s this 2)
                javaReturn =<< (GDNode.processExtensionParams (((javaCast hoisted_N171023 :: GDNode.GDNode))) (jarrayFromList [(jtoObject ""), (jtoObject hoisted_N171101), (jtoObject hoisted_N171124)]) (jnewArray (3) 0 :: JavaArray (Int)) (jnewArray (3) 0 :: JavaArray (Int64)) (jnewArray (3) 0.0 :: JavaArray (Float)))
            when (switchStart_ <= 190) $ do
                do
                    first <- newIORef =<< jpure ((if ((jget (this).type_) == "Sticker::IsStuck") then 1 else 0) :: Int)
                    hoisted_N171359 <- (GDInstruction.p this (jget first))
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N171359) (jget (this).base.selection))
                    parents <- (ArrayList.new_)
                    hoisted_N171483 <- (GDInstruction.p this (jint ((jget first) + 2)))
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N171483) parents)
                    readIORef (this).resultNode >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                        matches <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode))
                        Control.Monad.void (GDInstanceSelection.reset matches)
                        found <- newIORef =<< jpure (False :: Bool)
                        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \child -> javaIteration (pure ()) $ do
                            Control.Monad.void (GDInstanceSelection.consider matches (jget child))
                            attached <- newIORef =<< jpure (False :: Bool)
                            Control.Exception.handle (\JavaBreak -> pure ()) $ jpure (parents) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \parent -> javaIteration (pure ()) $ do
                                (GDInstructionState.attached ((jget (this).base.state)) (jget child) (jget parent)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                                    jset attached (True)
                                    pure ()
                            readIORef attached >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget (this).inverted)) $ do
                                Control.Monad.void (GDInstanceSelection.include matches (jget child))
                                jset found (True)
                        javaReturn ((jget found) :: Bool)
                    jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \child -> javaIteration (pure ()) $ do
                        jpure (parents) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \parent -> javaIteration (pure ()) $ do
                            (GDInstructionState.attached ((jget (this).base.state)) (jget child) (jget parent)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                                javaReturn ((Prelude.not (jget (this).inverted)) :: Bool)
                    javaReturn ((jget (this).inverted) :: Bool)
            when (switchStart_ <= 191) $ do
                readIORef (this).distanceTargets >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn =<< (GDInstruction.selectDistanceTargets this)
                readIORef (this).resultNode >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                    javaReturn =<< (GDInstruction.objects this name index picked)
                Control.Monad.void (GDInstructionOperands.collect this name (jget (this).base.selection))
                assignedValue <- (ArrayList.new_)
                jset destinationsForDistance (assignedValue)
                hoisted_N172520 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N172520) (jget destinationsForDistance))
                assignedValue <- (GDInstruction.n this 2)
                jset distanceLimit (assignedValue)
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \from -> javaIteration (pure ()) $ do
                    (GDGameLayer.isDestroyed ((jget from))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        throwIO JavaContinue
                    jpure ((jget destinationsForDistance)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \to -> javaIteration (pure ()) $ do
                        when (((jget from) == (jget to)) || (jio (GDGameLayer.isDestroyed ((jget to))))) $ do
                            throwIO JavaContinue
                        hoisted_N172727 <- (GDObject.centerX ((jget ((jget to)).gdObject)))
                        hoisted_N172757 <- (GDObject.centerX ((jget ((jget from)).gdObject)))
                        dx <- jpure ((Prelude.fromIntegral (jint (hoisted_N172727 - hoisted_N172757))))
                        hoisted_N172828 <- (GDObject.centerY ((jget ((jget to)).gdObject)))
                        hoisted_N172858 <- (GDObject.centerY ((jget ((jget from)).gdObject)))
                        dy <- jpure ((Prelude.fromIntegral (jint (hoisted_N172828 - hoisted_N172858))))
                        readIORef (this).inverted >>= \javaGuardValue_ -> when (javaGuardValue_ /= (((Prelude.sqrt ((dx * dx) + (dy * dy))) < (jget distanceLimit)))) $ do
                            Control.Monad.void (GDInstruction.pick this picked (jget from))
                            javaReturn (True :: Bool)
                javaReturn (False :: Bool)
            when (switchStart_ <= 192) $ do
                hoisted_N173266 <- jpure ((jget (this).inverted))
                hoisted_N173281 <- (GDLinkedGrid.pathAction this (Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)))
                javaReturn ((hoisted_N173266 /= hoisted_N173281) :: Bool)
            when (switchStart_ <= 193) $ do
                javaReturn =<< (GDInstruction.canReach this picked)
            when (switchStart_ <= 194) $ do
                hoisted_N173472 <- jpure ((jget (this).inverted))
                hoisted_N173510 <- jpure ((jget (this).resultNode))
                hoisted_N173487 <- (GDLinkedGrid.reach this hoisted_N173510 ((jget (this).type_) == "LinkTools::CanReachWithMaxWeight"))
                javaReturn ((hoisted_N173472 /= hoisted_N173487) :: Bool)
            when (switchStart_ <= 195) $ do
                javaReturn =<< (GDLinkedGrid.snap this)
            when (switchStart_ <= 196) $ do
                javaReturn =<< (GDLinkedGrid.linkIsometric this)
            when (switchStart_ <= 197) $ do
                javaReturn =<< (GDInstruction.calculateGridNeighbors this)
            when (switchStart_ <= 198) $ do
                javaReturn =<< (GDInstruction.linkHexagonalNeighbors this picked)
            when (switchStart_ <= 199) $ do
                hoisted_N173777 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N173777) (jget (this).base.selection))
                assignedValue <- (ArrayList.new_)
                jset sources (assignedValue)
                hoisted_N173862 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N173862) (jget sources))
                when ((Prelude.not (jio (ArrayList.isEmpty ((jget sources))))) && ((jlength picked) > 0)) $ do
                    source <- newIORef =<< (GDInstructionOperands.sourceLayer this (jget sources))
                    Control.Monad.void (ArrayList.clear ((jget sources)))
                    Control.Monad.void (ArrayList.add ((jget sources)) (jget source))
                assignedValue <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode))
                jset linked (assignedValue)
                Control.Monad.void (GDInstanceSelection.reset ((jget linked)))
                jset foundLink (False)
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
                    Control.Monad.void (GDInstanceSelection.consider ((jget linked)) (jget candidate))
                    Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget sources)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \source -> javaIteration (pure ()) $ do
                        (BasicArrayList.contains ((jget ((jget candidate)).linkedGDGameLayerList)) (jget source)) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (BasicArrayList.contains ((jget ((jget source)).linkedGDGameLayerList)) (jget candidate)))) $ do
                            Control.Monad.void (GDInstanceSelection.include ((jget linked)) (jget candidate))
                            readIORef foundLink >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                                Control.Monad.void (GDInstruction.pick this picked (jget candidate))
                            jset foundLink (True)
                            pure ()
                javaReturn (((jget (this).inverted) /= (jget foundLink)) :: Bool)
            when (switchStart_ <= 200) $ do
                hoisted_N174625 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N174625) (jget (this).base.selection))
                assignedValue <- (ArrayList.new_)
                jset linkedPartners (assignedValue)
                hoisted_N174710 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N174710) (jget linkedPartners))
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \source -> javaIteration (pure ()) $ do
                    jpure ((jget linkedPartners)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \partner -> javaIteration (pure ()) $ do
                        Control.Monad.void (BasicArrayList.remove ((jget ((jget source)).linkedGDGameLayerList)) (jget partner))
                        Control.Monad.void (BasicArrayList.remove ((jget ((jget partner)).linkedGDGameLayerList)) (jget source))
                javaReturn (True :: Bool)
            when (switchStart_ <= 201) $ do
                hoisted_N174994 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N174994) (jget (this).base.selection))
                Control.Exception.handle (\JavaBreak -> pure ()) $ jpure (picked) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \selectedOwner -> javaIteration (pure ()) $ do
                    when (((jget selectedOwner) /= javaNull) && (jio (ArrayList.contains ((jget (this).base.selection)) (jget selectedOwner)))) $ do
                        Control.Monad.void (ArrayList.clear ((jget (this).base.selection)))
                        Control.Monad.void (ArrayList.add ((jget (this).base.selection)) (jget selectedOwner))
                        pure ()
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \linkedOwner -> javaIteration (pure ()) $ do
                    Control.Monad.void (GDInstruction.unlinkAll (jget linkedOwner))
                javaReturn (True :: Bool)
            when (switchStart_ <= 202) $ do
                javaReturn =<< (GDInstruction.followRectangleBorder this picked)
            when (switchStart_ <= 203) $ do
                hoisted_N175433 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N175433) (jget (this).base.selection))
                readIORef (this).createdOrbitTarget >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jio (ArrayList.size ((jget (this).base.selection)))) > 1)) $ do
                    hoisted_N175591 <- (ArrayList.size ((jget (this).base.selection)))
                    Control.Monad.void (ArrayList.removeRange ((jget (this).base.selection)) 0 (jint (hoisted_N175591 - 1)))
                assignedValue <- (ArrayList.new_)
                jset partners (assignedValue)
                hoisted_N175672 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N175672) (jget partners))
                when (((jlength (jget (this).base.instanceFilters)) > 0) && ((jlength picked) == 1)) $ do
                    Control.Monad.void (GDInstruction.restrictLinkSource (jget (this).base.selection) (jindex picked (0)))
                    Control.Monad.void (GDInstruction.restrictLinkSource (jget partners) (jindex picked (0)))
                when (((jget (this).base.nearestNode) >= 0) && (jio (HashMap.containsKey ((jget ((jget (this).base.state)).nearestByNode)) ((jget (this).base.nearestNode))))) $ do
                    hoisted_N176049 <- jpure ((jget (this).base.state))
                    hoisted_N176030 <- (HashMap.get ((jget (hoisted_N176049).nearestByNode)) ((jget (this).base.nearestNode)))
                    nearest <- jpure ((javaCast hoisted_N176030 :: GDGameLayer.GDGameLayer))
                    (ArrayList.contains ((jget (this).base.selection)) nearest) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        Control.Monad.void (ArrayList.clear ((jget (this).base.selection)))
                        Control.Monad.void (ArrayList.add ((jget (this).base.selection)) nearest)
                    (ArrayList.contains ((jget partners)) nearest) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        Control.Monad.void (ArrayList.clear ((jget partners)))
                        Control.Monad.void (ArrayList.add ((jget partners)) nearest)
                jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \first -> javaIteration (pure ()) $ do
                    jpure ((jget partners)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \second -> javaIteration (pure ()) $ do
                        Control.Monad.void (GDInstruction.link (jget first) (jget second))
                javaReturn (True :: Bool)
            when (switchStart_ <= 204) $ do
                hoisted_N176538 <- (GDInstruction.p this 1)
                javaReturn =<< (GDInstruction.objects this (hoisted_N176538) index picked)
            when (switchStart_ <= 205) $ do
                javaReturn =<< (GDInstruction.objects this (if (Prelude.null (jio (GDInstruction.p this 1))) then name else (jio (GDInstruction.p this 1))) index picked)
            when (switchStart_ <= 206) $ do
                hoisted_N176808 <- (GDInstruction.p this 3)
                javaReturn =<< (GDInstruction.objects this (hoisted_N176808) index picked)
            when (switchStart_ <= 207) $ do
                hoisted_N176889 <- (GDInstruction.p this 1)
                javaReturn =<< (GDInstruction.objects this (hoisted_N176889) index picked)
            when (switchStart_ <= 208) $ do
                Control.Monad.void (GDInstructionOperands.collect this (if (Prelude.null (jio (GDInstruction.p this 1))) then name else (jio (GDInstruction.p this 1))) (jget (this).base.selection))
                javaReturn ((Prelude.not (jget (this).inverted)) :: Bool)
            when (switchStart_ <= 209) $ do
                hoisted_N177129 <- jpure ((jget (this).inverted))
                hoisted_N177144 <- (GDInstruction.castViewRay this picked)
                javaReturn ((hoisted_N177129 /= hoisted_N177144) :: Bool)
            when (switchStart_ <= 210) $ do
                hoisted_N177199 <- jpure ((jget (this).inverted))
                hoisted_N177246 <- (GDInstruction.p this 1)
                hoisted_N177231 <- (GDInstructionOperands.countInstances this (hoisted_N177246) False)
                hoisted_N177214 <- (GDInstruction.matches this (Prelude.fromIntegral hoisted_N177231) 2)
                javaReturn ((hoisted_N177199 /= hoisted_N177214) :: Bool)
            when (switchStart_ <= 211) $ do
                hoisted_N177329 <- jpure ((jget (this).inverted))
                hoisted_N177361 <- (GDInstruction.n this 0)
                hoisted_N177344 <- (GDInstruction.matches this (hoisted_N177361) 1)
                javaReturn ((hoisted_N177329 /= hoisted_N177344) :: Bool)
            when (switchStart_ <= 212) $ do
                do
                    hoisted_N177435 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N177435) (jget (this).base.selection))
                    (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn (False :: Bool)
                    sprites <- (ArrayList.new_)
                    hoisted_N177600 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N177600) sprites)
                    (ArrayList.isEmpty sprites) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn (False :: Bool)
                    hoisted_N177698 <- jpure ((jget (this).createdOrbitTarget))
                    target <- newIORef =<< jpure ((if hoisted_N177698 then ((javaCast (jio (ArrayList.get sprites (jint ((jio (ArrayList.size sprites)) - 1)))) :: GDGameLayer.GDGameLayer)) else (jio (GDInstructionOperands.sourceLayer this sprites))))
                    hoisted_N177849 <- (GDInstructionOperands.sourceLayer this (jget (this).base.selection))
                    javaReturn =<< (GDInstructionState.renderStroke ((jget (this).base.state)) (hoisted_N177849) (jget target))
            when (switchStart_ <= 213) $ do
                do
                    hoisted_N177938 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N177938) (jget (this).base.selection))
                    (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn (True :: Bool)
                    canvas <- (GDInstruction.pickedViewLayer this)
                    readIORef (canvas).renderView >>= \javaGuardValue_ -> when (javaGuardValue_ == GDRenderView.eMPTY) $ do
                        assignedValue <- (GDRenderView.new_)
                        jset (canvas).renderView (assignedValue)
                    hoisted_N178209 <- (GDInstruction.s this 2)
                    hoisted_N178236 <- (GDInstruction.n this 3)
                    hoisted_N178267 <- (GDInstruction.n this 4)
                    Control.Monad.void (GDRenderView.showProject ((jget (canvas).renderView)) (hoisted_N178209) (jd2i hoisted_N178236) (jd2i hoisted_N178267))
                    javaReturn (True :: Bool)
            when (switchStart_ <= 214) $ do
                do
                    hoisted_N178348 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N178348) (jget (this).base.selection))
                    (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn (True :: Bool)
                    target <- newIORef =<< (GDInstruction.pickedViewLayer this)
                    readIORef ((jget target)).renderView >>= \javaGuardValue_ -> when (javaGuardValue_ == GDRenderView.eMPTY) $ do
                        assignedValue <- (GDRenderView.new_)
                        jset ((jget target)).renderView (assignedValue)
                    hoisted_N178619 <- jpure ((jget ((jget (this).base.state)).layerManager))
                    hoisted_N178646 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) "")
                    hoisted_N178680 <- (GDInstructionState.cameraTop ((jget (this).base.state)) "")
                    hoisted_N178714 <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
                    hoisted_N178739 <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
                    hoisted_N178764 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDRenderView.capture ((jget ((jget target)).renderView)) (hoisted_N178619) (hoisted_N178646) (hoisted_N178680) (hoisted_N178714) (hoisted_N178739) (hoisted_N178764))
                    javaReturn (True :: Bool)
            when (switchStart_ <= 215) $ do
                do
                    hoisted_N178841 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N178841) (jget (this).base.selection))
                    (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn (True :: Bool)
                    hoisted_N178956 <- (GDInstruction.pickedViewLayer this)
                    focus <- jpure ((jget (hoisted_N178956).gdObject))
                    camera <- (GDInstruction.s this 6)
                    width <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
                    height <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
                    hoisted_N179195 <- (GDInstruction.n this 2)
                    hoisted_N179249 <- (GDInstruction.n this 4)
                    hoisted_N179291 <- (GDObject.x focus)
                    left <- jpure ((jmax (jd2i hoisted_N179195) (jmin (jint ((jd2i hoisted_N179249) - width)) (jint (hoisted_N179291 + (jidiv ((jint ((jget (focus).width) - width))) 2))))))
                    hoisted_N179418 <- (GDInstruction.n this 3)
                    hoisted_N179472 <- (GDInstruction.n this 5)
                    hoisted_N179514 <- (GDObject.y focus)
                    top <- jpure ((jmax (jd2i hoisted_N179418) (jmin (jint ((jd2i hoisted_N179472) - height)) (jint (hoisted_N179514 + (jidiv ((jint ((jget (focus).height) - height))) 2))))))
                    Control.Monad.void (GDInstructionState.centerWorldView ((jget (this).base.state)) camera left top)
                    javaReturn (True :: Bool)
            when (switchStart_ <= 216) $ do
                hoisted_N179721 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N179721) (jget (this).base.selection))
                (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    hoisted_N179834 <- (ArrayList.get ((jget (this).base.selection)) 0)
                    focus <- jpure ((jget (((javaCast hoisted_N179834 :: GDGameLayer.GDGameLayer))).gdObject))
                    camera <- (GDInstruction.s this 3)
                    hoisted_N179975 <- (GDObject.x focus)
                    hoisted_N179999 <- jpure ((jget (focus).width))
                    hoisted_N180031 <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
                    left <- jpure ((jint ((jint (hoisted_N179975 + (jidiv hoisted_N179999 2))) - (jidiv hoisted_N180031 2))))
                    hoisted_N180103 <- (GDObject.y focus)
                    hoisted_N180127 <- jpure ((jget (focus).height))
                    hoisted_N180159 <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
                    top <- jpure ((jint ((jint (hoisted_N180103 + (jidiv hoisted_N180127 2))) - (jidiv hoisted_N180159 2))))
                    readIORef (this).roomView >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        Control.Monad.void (GDInstructionState.centerWorldView ((jget (this).base.state)) camera left top)
                        javaReturn (True :: Bool)
                    hoisted_N180320 <- (GDInstructionState.hasPhysics ((jget (this).base.state)))
                    physicsTarget <- jpure ((hoisted_N180320 && (jio (GDPhysicsWorld.hasAnchor ((jio (GDInstructionState.physics ((jget (this).base.state))))) (javaCast (jio (ArrayList.get ((jget (this).base.selection)) 0)) :: GDGameLayer.GDGameLayer) "Center"))))
                    when (physicsTarget && (((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2))) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)))))) $ do
                        hoisted_N180569 <- (GDInstructionState.physics ((jget (this).base.state)))
                        hoisted_N180609 <- (ArrayList.get ((jget (this).base.selection)) 0)
                        Control.Monad.void (GDPhysicsWorld.followCamera hoisted_N180569 camera (javaCast hoisted_N180609 :: GDGameLayer.GDGameLayer))
                    if ((((jio (GDInstructionState.usesGroupCamera ((jget (this).base.state)) camera)) || (jio (GDPlatformMotion.hasBodies ((jget ((jget (this).base.state)).platforms))))) || (jio (GDTopDownMotion.usesGrid ((jget ((jget (this).base.state)).topDown)) (javaCast (jio (ArrayList.get ((jget (this).base.selection)) 0)) :: GDGameLayer.GDGameLayer)))) || (jio (GDInstructionState.hasPhysics ((jget (this).base.state))))) then do
                        Control.Monad.void (GDInstructionState.centerWorldView ((jget (this).base.state)) camera left top)
                    else do
                        hoisted_N180891 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) camera)
                        hoisted_N180944 <- (GDInstructionState.cameraTop ((jget (this).base.state)) camera)
                        Control.Monad.void (GDInstruction.setCameraOrigin this camera (jint (hoisted_N180891 + left)) (jint (hoisted_N180944 + top)))
                javaReturn (True :: Bool)
            when (switchStart_ <= 217) $ do
                javaReturn (((jget (this).inverted) /= (jget ((jget (this).base.state)).resumed)) :: Bool)
            when (switchStart_ <= 218) $ do
                hoisted_N181197 <- (GDInstruction.p this 1)
                jset sign ((if ("-" == (hoisted_N181197)) then (Prelude.negate 1) else 1))
                when ("=" == (jio (GDInstruction.p this 1))) $ do
                    jset ((jget (this).base.state)).cameraPitch ((0 :: Double))
                    jset ((jget (this).base.state)).cameraYaw ((0 :: Double))
                when (Prelude.not (Prelude.null (jio (GDInstruction.p this 2)))) $ do
                    hoisted_N181446 <- jpure ((jget (this).base.state))
                    hoisted_N181484 <- (GDInstruction.n this 2)
                    jset (hoisted_N181446).cameraPitch (((jget (hoisted_N181446).cameraPitch) + (((Prelude.fromIntegral (jget sign))) * hoisted_N181484)))
                when (Prelude.not (Prelude.null (jio (GDInstruction.p this 3)))) $ do
                    hoisted_N181575 <- jpure ((jget (this).base.state))
                    hoisted_N181613 <- (GDInstruction.n this 3)
                    jset (hoisted_N181575).cameraYaw (((jget (hoisted_N181575).cameraYaw) + (((Prelude.fromIntegral (jget sign))) * hoisted_N181613)))
                javaReturn (True :: Bool)
            when (switchStart_ <= 219) $ do
                assignedValue <- (GDInstruction.n this 1)
                jset scale (assignedValue)
                when (((jget scale) >= ((0 :: Double))) && (jisFinite (jget scale))) $ do
                    jset ((jget (this).base.state)).timeScale ((jget scale))
                javaReturn (True :: Bool)
            when (switchStart_ <= 220) $ do
                assignedValue <- (GDInstruction.n this 2)
                jset layerScale (assignedValue)
                when (((jget layerScale) >= ((0 :: Double))) && (jisFinite (jget layerScale))) $ do
                    hoisted_N181970 <- jpure ((jget (this).base.state))
                    hoisted_N181989 <- (GDInstruction.s this 1)
                    Control.Monad.void (HashMap.put ((jget (hoisted_N181970).layerTimeScale)) (hoisted_N181989) (Prelude.realToFrac (jget layerScale) :: Double))
                javaReturn (True :: Bool)
            when (switchStart_ <= 221) $ do
                hoisted_N182073 <- jpure ((jget (this).inverted))
                hoisted_N182088 <- (GDInstruction.matches this (jget ((jget (this).base.state)).timeScale) 1)
                javaReturn ((hoisted_N182073 /= hoisted_N182088) :: Bool)
            when (switchStart_ <= 222) $ do
                hoisted_N182169 <- jpure ((jget (this).inverted))
                hoisted_N182236 <- (GDInstruction.s this 3)
                hoisted_N182210 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) (hoisted_N182236))
                hoisted_N182273 <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
                hoisted_N182184 <- (GDInstruction.matches this (((Prelude.fromIntegral hoisted_N182210)) + (((Prelude.fromIntegral hoisted_N182273)) / 2.0)) 1)
                javaReturn ((hoisted_N182169 /= hoisted_N182184) :: Bool)
            when (switchStart_ <= 223) $ do
                hoisted_N182346 <- jpure ((jget (this).inverted))
                hoisted_N182413 <- (GDInstruction.s this 3)
                hoisted_N182387 <- (GDInstructionState.cameraTop ((jget (this).base.state)) (hoisted_N182413))
                hoisted_N182450 <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
                hoisted_N182361 <- (GDInstruction.matches this (((Prelude.fromIntegral hoisted_N182387)) + (((Prelude.fromIntegral hoisted_N182450)) / 2.0)) 1)
                javaReturn ((hoisted_N182346 /= hoisted_N182361) :: Bool)
            when (switchStart_ <= 224) $ do
                hoisted_N182523 <- jpure ((jget (this).inverted))
                hoisted_N182584 <- jpure ((jget (this).base.state))
                hoisted_N182603 <- (GDInstruction.s this 1)
                hoisted_N182565 <- (HashMap.getOrDefault ((jget (hoisted_N182584).layerTimeScale)) (hoisted_N182603) (Prelude.realToFrac (1.0) :: Double))
                hoisted_N182538 <- (GDInstruction.matches this ((javaCast hoisted_N182565 :: Double)) 2)
                javaReturn ((hoisted_N182523 /= hoisted_N182538) :: Bool)
            when (switchStart_ <= 225) $ do
                javaReturn =<< (GDInstruction.objects this name index picked)

-- The Java overloads of execute by their parameter count
class JArity_GDInstruction_execute f_ where
    execute :: f_
instance (JavaObjectClass this_, r_ ~ (Bool)) => JArity_GDInstruction_execute (this_ -> IO r_) where
    execute = execute_j0
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (GDGameLayer.GDGameLayer)), r_ ~ (Bool)) => JArity_GDInstruction_execute (this_ -> a1 -> a2 -> IO r_) where
    execute = execute_j2


withNumberFilter :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDInstruction)
withNumberFilter object_ a1 a2 a3 a4 = jmethod object_ "withNumberFilter" (\() -> (withNumberFilter_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3 a4

withNumberFilter_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDInstruction)
withNumberFilter_super object_ a1 a2 a3 a4 = (withNumberFilter_impl (javaCast object_ :: GDInstruction)) a1 a2 a3 a4

withNumberFilter_impl :: GDInstruction -> String -> String -> String -> Bool -> IO (GDInstruction)
withNumberFilter_impl this !name !operator !value !inverted = do
        Control.Monad.void (ArrayList.add ((jget (this).numberFilters)) (jarrayFromList [name, operator, value, (javaToString inverted)]))
        jpure (this)


-- throws Exception
matchesNumbers :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (Bool)
matchesNumbers object_ a1 = jmethod object_ "matchesNumbers" (\() -> (matchesNumbers_impl (javaCast object_ :: GDInstruction))) () a1

matchesNumbers_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (Bool)
matchesNumbers_super object_ a1 = (matchesNumbers_impl (javaCast object_ :: GDInstruction)) a1

matchesNumbers_impl :: GDInstruction -> GDObject.GDObject -> IO (Bool)
matchesNumbers_impl this anyType = do
    javaCatchReturn $ do
        jpure ((jget (this).numberFilters)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: JavaArray (String)) >>= \filter -> javaIteration (pure ()) $ do
            value <- (GDInstructionOperands.numericVariable this anyType (jindex ((jget filter)) (0)))
            when ((Prelude.map Data.Char.toLower (jindex ((jget filter)) (3)) == "true") == (jio (GDInstructionOperands.compare (value) (jindex ((jget filter)) (1)) (jio (GDInstructionOperands.number this (jindex ((jget filter)) (2))))))) $ do
                javaReturn (False :: Bool)
        jpure (True)


withStringFilter :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDInstruction)
withStringFilter object_ a1 a2 a3 a4 = jmethod object_ "withStringFilter" (\() -> (withStringFilter_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3 a4

withStringFilter_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDInstruction)
withStringFilter_super object_ a1 a2 a3 a4 = (withStringFilter_impl (javaCast object_ :: GDInstruction)) a1 a2 a3 a4

withStringFilter_impl :: GDInstruction -> String -> String -> String -> Bool -> IO (GDInstruction)
withStringFilter_impl this !name !operator !text !inverted = do
        Control.Monad.void (ArrayList.add ((jget (this).stringFilters)) (jarrayFromList [name, operator, text, (javaToString inverted)]))
        jpure (this)


withCaptionFilter :: (JavaObjectClass this_) => this_ -> String -> String -> Bool -> IO (GDInstruction)
withCaptionFilter object_ a1 a2 a3 = jmethod object_ "withCaptionFilter" (\() -> (withCaptionFilter_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

withCaptionFilter_super :: (JavaObjectClass this_) => this_ -> String -> String -> Bool -> IO (GDInstruction)
withCaptionFilter_super object_ a1 a2 a3 = (withCaptionFilter_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

withCaptionFilter_impl :: GDInstruction -> String -> String -> Bool -> IO (GDInstruction)
withCaptionFilter_impl this !operator !text !inverted = do
        Control.Monad.void (ArrayList.add ((jget (this).captionFilters)) (jarrayFromList [operator, text, (javaToString inverted)]))
        jpure (this)


-- throws Exception
matchesCaptions :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
matchesCaptions object_ a1 = jmethod object_ "matchesCaptions" (\() -> (matchesCaptions_impl (javaCast object_ :: GDInstruction))) () a1

matchesCaptions_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
matchesCaptions_super object_ a1 = (matchesCaptions_impl (javaCast object_ :: GDInstruction)) a1

matchesCaptions_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> IO (Bool)
matchesCaptions_impl this layer = do
    javaCatchReturn $ do
        jpure ((jget (this).captionFilters)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: JavaArray (String)) >>= \filter -> javaIteration (pure ()) $ do
            hoisted_N184160 <- (GDGameLayer.text layer)
            hoisted_N184182 <- (GDInstructionOperands.text this (jindex ((jget filter)) (1)))
            comparison <- jpure ((Prelude.fromEnum (Prelude.compare hoisted_N184160 (hoisted_N184182)) - 1))
            when ((Prelude.map Data.Char.toLower (jindex ((jget filter)) (2)) == "true") == (jio (GDInstructionOperands.compare (Prelude.fromIntegral comparison) (jindex ((jget filter)) (0)) (0 :: Double)))) $ do
                javaReturn (False :: Bool)
        jpure (True)


-- throws Exception
matchesStrings :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (Bool)
matchesStrings object_ a1 = jmethod object_ "matchesStrings" (\() -> (matchesStrings_impl (javaCast object_ :: GDInstruction))) () a1

matchesStrings_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (Bool)
matchesStrings_super object_ a1 = (matchesStrings_impl (javaCast object_ :: GDInstruction)) a1

matchesStrings_impl :: GDInstruction -> GDObject.GDObject -> IO (Bool)
matchesStrings_impl this anyType = do
    javaCatchReturn $ do
        jpure ((jget (this).stringFilters)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: JavaArray (String)) >>= \filter -> javaIteration (pure ()) $ do
            hoisted_N184561 <- jpure ((jindex ((jget filter)) (0)))
            hoisted_N184525 <- (GDInstructionVariables.has ((jget (this).base.variables)) anyType (hoisted_N184561))
            stored <- jpure ((if hoisted_N184525 then (jio (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) anyType (jindex ((jget filter)) (0))))))) else ""))
            when ((Prelude.map Data.Char.toLower (jindex ((jget filter)) (3)) == "true") == (jio (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare stored (jio (GDInstructionOperands.text this (jindex ((jget filter)) (2))))) - 1)) (jindex ((jget filter)) (1)) (0 :: Double)))) $ do
                javaReturn (False :: Bool)
        jpure (True)


withAccumulatedForce :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withAccumulatedForce object_ = jmethod object_ "withAccumulatedForce" (\() -> (withAccumulatedForce_impl (javaCast object_ :: GDInstruction))) ()

withAccumulatedForce_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withAccumulatedForce_super object_ = (withAccumulatedForce_impl (javaCast object_ :: GDInstruction))

withAccumulatedForce_impl :: GDInstruction -> IO (GDInstruction)
withAccumulatedForce_impl this = do
        jset (this).accumulatedForce (True)
        jpure (this)


withBehaviorAction :: (JavaObjectClass this_) => this_ -> GDNode.GDNode -> JavaArray (String) -> IO (GDInstruction)
withBehaviorAction object_ a1 a2 = jmethod object_ "withBehaviorAction" (\() -> (withBehaviorAction_impl (javaCast object_ :: GDInstruction))) () a1 a2

withBehaviorAction_super :: (JavaObjectClass this_) => this_ -> GDNode.GDNode -> JavaArray (String) -> IO (GDInstruction)
withBehaviorAction_super object_ a1 a2 = (withBehaviorAction_impl (javaCast object_ :: GDInstruction)) a1 a2

withBehaviorAction_impl :: GDInstruction -> GDNode.GDNode -> JavaArray (String) -> IO (GDInstruction)
withBehaviorAction_impl this node defaults = do
        jset (this).behaviorAction (True)
        Control.Monad.void (HashMap.put ((jget (this).behaviorExpressions)) (jget (this).type_) node)
        jset (this).behaviorDefaults (defaults)
        jpure (this)


withHealthDefaults :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDInstruction)
withHealthDefaults object_ a1 a2 = jmethod object_ "withHealthDefaults" (\() -> (withHealthDefaults_impl (javaCast object_ :: GDInstruction))) () a1 a2

withHealthDefaults_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDInstruction)
withHealthDefaults_super object_ a1 a2 = (withHealthDefaults_impl (javaCast object_ :: GDInstruction)) a1 a2

withHealthDefaults_impl :: GDInstruction -> String -> String -> IO (GDInstruction)
withHealthDefaults_impl this !initial !maximum = do
        jset (this).healthDefaults ((jarrayFromList [(jarrayFromList ["Health", "Number", initial]), (jarrayFromList ["CurrentHealth", "Number", initial]), (jarrayFromList ["MaxHealth", "Number", maximum])]))
        jpure (this)


withSwipe :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (GDInstruction)
withSwipe object_ a1 a2 = jmethod object_ "withSwipe" (\() -> (withSwipe_impl (javaCast object_ :: GDInstruction))) () a1 a2

withSwipe_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (GDInstruction)
withSwipe_super object_ a1 a2 = (withSwipe_impl (javaCast object_ :: GDInstruction)) a1 a2

withSwipe_impl :: GDInstruction -> Double -> Double -> IO (GDInstruction)
withSwipe_impl this !seconds !distance = do
        jset (this).swipeSeconds (seconds)
        jset (this).swipeDistance (distance)
        jpure (this)


withBehaviorExpression :: (JavaObjectClass this_) => this_ -> String -> GDNode.GDNode -> IO (GDInstruction)
withBehaviorExpression object_ a1 a2 = jmethod object_ "withBehaviorExpression" (\() -> (withBehaviorExpression_impl (javaCast object_ :: GDInstruction))) () a1 a2

withBehaviorExpression_super :: (JavaObjectClass this_) => this_ -> String -> GDNode.GDNode -> IO (GDInstruction)
withBehaviorExpression_super object_ a1 a2 = (withBehaviorExpression_impl (javaCast object_ :: GDInstruction)) a1 a2

withBehaviorExpression_impl :: GDInstruction -> String -> GDNode.GDNode -> IO (GDInstruction)
withBehaviorExpression_impl this !function node = do
        Control.Monad.void (HashMap.put ((jget (this).behaviorExpressions)) function node)
        jpure (this)


-- throws Exception
behaviorValue :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> IO (Double)
behaviorValue object_ a1 a2 a3 = jmethod object_ "behaviorValue" (\() -> (behaviorValue_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

behaviorValue_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> IO (Double)
behaviorValue_super object_ a1 a2 a3 = (behaviorValue_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

behaviorValue_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> String -> String -> IO (Double)
behaviorValue_impl this layer !function !argument = do
    javaCatchReturn $ do
        name <- jpure ((jstringReplace function "::this.gdUtil." "::"))
        when (Data.List.isSuffixOf "::JoystickAngle" name) $ do
            javaReturn =<< (GDInstructionState.joystick ((jget (this).base.state)) layer True)
        when (Data.List.isSuffixOf "::JoystickForce" name) $ do
            javaReturn =<< (GDInstructionState.joystick ((jget (this).base.state)) layer False)
        when (Data.List.isSuffixOf ".ObjectStack::Height" name) $ do
            hoisted_N186537 <- (ArrayList.size ((jio (GDInstructionState.stack ((jget (this).base.state)) layer))))
            javaReturn ((Prelude.fromIntegral hoisted_N186537) :: Double)
        when (Data.List.isSuffixOf ".ObjectStack::HeightOf" name) $ do
            elements <- (ArrayList.new_)
            Control.Monad.void (GDInstructionOperands.collect this (jstringTrim argument) elements)
            (ArrayList.isEmpty elements) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)) :: Double)
            stack <- (GDInstructionState.stack ((jget (this).base.state)) layer)
            when (((jget (this).base.selected) < (jio (ArrayList.size ((jget (this).base.selection))))) && (jio (ArrayList.contains elements (javaCast (jio (ArrayList.get ((jget (this).base.selection)) (jget (this).base.selected))) :: GDGameLayer.GDGameLayer)))) $ do
                hoisted_N187033 <- (ArrayList.get ((jget (this).base.selection)) (jget (this).base.selected))
                hoisted_N187011 <- (ArrayList.indexOf stack (javaCast hoisted_N187033 :: GDGameLayer.GDGameLayer))
                javaReturn ((Prelude.fromIntegral hoisted_N187011) :: Double)
            hoisted_N187116 <- (GDInstructionOperands.sourceLayer this elements)
            hoisted_N187096 <- (ArrayList.indexOf stack (hoisted_N187116))
            javaReturn ((Prelude.fromIntegral hoisted_N187096) :: Double)
        when (Data.List.isSuffixOf ".ObjectSpawner::SpawnerCapacity" name) $ do
            hoisted_N187203 <- (GDInstructionState.spawner ((jget (this).base.state)) layer)
            javaReturn ((Prelude.fromIntegral (jget (hoisted_N187203).capacity)) :: Double)
        when (Data.List.isSuffixOf ".ObjectSpawner::SpawnPeriod" name) $ do
            hoisted_N187298 <- (GDInstructionState.spawner ((jget (this).base.state)) layer)
            javaReturn ((jget (hoisted_N187298).period) :: Double)
        when ((Data.List.isSuffixOf "::AimingAngle" name) || (Data.List.isInfixOf ".PlayingCard::" name)) $ do
            javaReturn =<< (GDInstructionOperands.behaviorValue_super this.base layer function argument)
        hoisted_N187486 <- (HashMap.get ((jget (this).behaviorExpressions)) name)
        expression <- jpure ((javaCast hoisted_N187486 :: GDNode.GDNode))
        when (expression == javaNull) $ do
            javaReturn =<< (GDInstructionOperands.behaviorValue_super this.base layer function argument)
        behavior <- jpure ((Prelude.take (((jstringIndexOf name "::" 0)) - ((jint ((jstringIndexOf name '.' 0) + 1)))) (Prelude.drop ((jint ((jstringIndexOf name '.' 0) + 1))) name)))
        arguments <- jpure ((if (Prelude.null argument) then (jarrayFromList [(jtoObject ""), (jtoObject layer), (jtoObject behavior)]) else (jarrayFromList [(jtoObject ""), (jtoObject layer), (jtoObject behavior), (jtoObject (Prelude.realToFrac (jio (GDInstructionOperands.number this argument)) :: Double))])))
        Control.Monad.void (GDNode.processExtensionParams expression arguments (jnewArray ((jlength arguments)) 0 :: JavaArray (Int)) (jnewArray ((jlength arguments)) 0 :: JavaArray (Int64)) (jnewArray ((jlength arguments)) 0.0 :: JavaArray (Float)))
        hoisted_N188128 <- (GDNode.getReturnValue expression)
        (Number.doubleValue (((javaCast hoisted_N188128 :: Number.Number))))


withButtonFilter :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (GDInstruction)
withButtonFilter object_ a1 a2 = jmethod object_ "withButtonFilter" (\() -> (withButtonFilter_impl (javaCast object_ :: GDInstruction))) () a1 a2

withButtonFilter_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (GDInstruction)
withButtonFilter_super object_ a1 a2 = (withButtonFilter_impl (javaCast object_ :: GDInstruction)) a1 a2

withButtonFilter_impl :: GDInstruction -> String -> Bool -> IO (GDInstruction)
withButtonFilter_impl this !type_ !inverted = do
        jset (this).buttonFilter (jforceString (type_))
        jset (this).buttonInverted (inverted)
        jpure (this)


-- throws Exception
buttonMatches :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
buttonMatches object_ a1 a2 = jmethod object_ "buttonMatches" (\() -> (buttonMatches_impl (javaCast object_ :: GDInstruction))) () a1 a2

buttonMatches_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
buttonMatches_super object_ a1 a2 = (buttonMatches_impl (javaCast object_ :: GDInstruction)) a1 a2

buttonMatches_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
buttonMatches_impl this layer !type_ = do
    javaCatchReturn $ do
        (GDInstructionState.layerVisible ((jget (this).base.state)) (jget ((jget (layer).gdObject)).gdLayerName)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        when (Data.List.isSuffixOf "::IsClicked" type_) $ do
            javaReturn =<< (GDInstructionState.clicked ((jget (this).base.state)) layer)
        when (Data.List.isSuffixOf "::IsPressed" type_) $ do
            javaReturn =<< (GDInstructionState.pressing ((jget (this).base.state)) layer)
        when (Data.List.isSuffixOf "::IsPressedOutside" type_) $ do
            javaReturn =<< (GDInstructionState.pressedOutside ((jget (this).base.state)) layer)
        hoisted_N188907 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
        hoisted_N188932 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
        over <- (GDInstructionState.hovered ((jget (this).base.state)) layer (hoisted_N188907) (hoisted_N188932))
        when (Data.List.isSuffixOf "::IsHovered" type_) $ do
            javaReturn ((over && (Prelude.not (jio (GDInstructionState.pressing ((jget (this).base.state)) layer)))) :: Bool)
        jpure ((((Prelude.not over) && (Prelude.not (jio (GDInstructionState.pressing ((jget (this).base.state)) layer)))) && (Prelude.not (jio (GDInstructionState.pressedOutside ((jget (this).base.state)) layer)))))


withPointerSelection :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstruction)
withPointerSelection object_ a1 = jmethod object_ "withPointerSelection" (\() -> (withPointerSelection_impl (javaCast object_ :: GDInstruction))) () a1

withPointerSelection_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstruction)
withPointerSelection_super object_ a1 = (withPointerSelection_impl (javaCast object_ :: GDInstruction)) a1

withPointerSelection_impl :: GDInstruction -> String -> IO (GDInstruction)
withPointerSelection_impl this !name = do
        jset (this).base.pointerSelection (jforceString (name))
        jpure (this)


withCollisionOrigin :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (GDInstruction)
withCollisionOrigin object_ a1 a2 = jmethod object_ "withCollisionOrigin" (\() -> (withCollisionOrigin_impl (javaCast object_ :: GDInstruction))) () a1 a2

withCollisionOrigin_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (GDInstruction)
withCollisionOrigin_super object_ a1 a2 = (withCollisionOrigin_impl (javaCast object_ :: GDInstruction)) a1 a2

withCollisionOrigin_impl :: GDInstruction -> Double -> Double -> IO (GDInstruction)
withCollisionOrigin_impl this !x !y = do
        jset (this).originX (x)
        jset (this).originY (y)
        jpure (this)


withPointerSource :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withPointerSource object_ = jmethod object_ "withPointerSource" (\() -> (withPointerSource_impl (javaCast object_ :: GDInstruction))) ()

withPointerSource_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withPointerSource_super object_ = (withPointerSource_impl (javaCast object_ :: GDInstruction))

withPointerSource_impl :: GDInstruction -> IO (GDInstruction)
withPointerSource_impl this = do
        jset (this).base.pointerSource (True)
        jpure (this)


withPointerFilter :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withPointerFilter object_ = jmethod object_ "withPointerFilter" (\() -> (withPointerFilter_impl (javaCast object_ :: GDInstruction))) ()

withPointerFilter_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withPointerFilter_super object_ = (withPointerFilter_impl (javaCast object_ :: GDInstruction))

withPointerFilter_impl :: GDInstruction -> IO (GDInstruction)
withPointerFilter_impl this = do
        jset (this).pointerFilter (True)
        jpure (this)


withCreatedMarchingField :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDInstruction)
withCreatedMarchingField object_ a1 a2 = jmethod object_ "withCreatedMarchingField" (\() -> (withCreatedMarchingField_impl (javaCast object_ :: GDInstruction))) () a1 a2

withCreatedMarchingField_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDInstruction)
withCreatedMarchingField_super object_ a1 a2 = (withCreatedMarchingField_impl (javaCast object_ :: GDInstruction)) a1 a2

withCreatedMarchingField_impl :: GDInstruction -> Int -> Int -> IO (GDInstruction)
withCreatedMarchingField_impl this !width !height = do
        jset (this).fieldCellWidth (width)
        jset (this).fieldCellHeight (height)
        (GDInstruction.withNewestInstance this)


withNewestStackMember :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withNewestStackMember object_ = jmethod object_ "withNewestStackMember" (\() -> (withNewestStackMember_impl (javaCast object_ :: GDInstruction))) ()

withNewestStackMember_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withNewestStackMember_super object_ = (withNewestStackMember_impl (javaCast object_ :: GDInstruction))

withNewestStackMember_impl :: GDInstruction -> IO (GDInstruction)
withNewestStackMember_impl this = do
        jset (this).newestStackMember (True)
        jpure (this)


withCreatedOrbitTarget :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withCreatedOrbitTarget object_ = jmethod object_ "withCreatedOrbitTarget" (\() -> (withCreatedOrbitTarget_impl (javaCast object_ :: GDInstruction))) ()

withCreatedOrbitTarget_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withCreatedOrbitTarget_super object_ = (withCreatedOrbitTarget_impl (javaCast object_ :: GDInstruction))

withCreatedOrbitTarget_impl :: GDInstruction -> IO (GDInstruction)
withCreatedOrbitTarget_impl this = do
        (GDInstruction.withNewestInstance this)


withNewestInstance :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withNewestInstance object_ = jmethod object_ "withNewestInstance" (\() -> (withNewestInstance_impl (javaCast object_ :: GDInstruction))) ()

withNewestInstance_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withNewestInstance_super object_ = (withNewestInstance_impl (javaCast object_ :: GDInstruction))

withNewestInstance_impl :: GDInstruction -> IO (GDInstruction)
withNewestInstance_impl this = do
        jset (this).createdOrbitTarget (True)
        jpure (this)


withPlatformCollisionSelection :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withPlatformCollisionSelection object_ = jmethod object_ "withPlatformCollisionSelection" (\() -> (withPlatformCollisionSelection_impl (javaCast object_ :: GDInstruction))) ()

withPlatformCollisionSelection_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withPlatformCollisionSelection_super object_ = (withPlatformCollisionSelection_impl (javaCast object_ :: GDInstruction))

withPlatformCollisionSelection_impl :: GDInstruction -> IO (GDInstruction)
withPlatformCollisionSelection_impl this = do
        jset (this).platformCollisionSelection (True)
        jpure (this)


withIteratedCollisionTarget :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withIteratedCollisionTarget object_ = jmethod object_ "withIteratedCollisionTarget" (\() -> (withIteratedCollisionTarget_impl (javaCast object_ :: GDInstruction))) ()

withIteratedCollisionTarget_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withIteratedCollisionTarget_super object_ = (withIteratedCollisionTarget_impl (javaCast object_ :: GDInstruction))

withIteratedCollisionTarget_impl :: GDInstruction -> IO (GDInstruction)
withIteratedCollisionTarget_impl this = do
        jset (this).iteratedCollisionTarget (True)
        jpure (this)


withCollisionSlot :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstruction)
withCollisionSlot object_ a1 = jmethod object_ "withCollisionSlot" (\() -> (withCollisionSlot_impl (javaCast object_ :: GDInstruction))) () a1

withCollisionSlot_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstruction)
withCollisionSlot_super object_ a1 = (withCollisionSlot_impl (javaCast object_ :: GDInstruction)) a1

withCollisionSlot_impl :: GDInstruction -> Int -> IO (GDInstruction)
withCollisionSlot_impl this !slot = do
        jset (this).collisionSlot (slot)
        jpure (this)


tileOverlap :: GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (Bool)
tileOverlap map !left !top !right !bottom = do
    javaCatchReturn $ do
        surfaces <- jpure ((jget (map).tileSurfaces))
        forM_ [0, 0 + (4) .. (jlength surfaces) - 1] $ \i -> javaIteration (pure ()) $ do
            when ((((right > ((Prelude.fromIntegral (jint ((jio (GDGameLayer.getXP map)) + (jindex surfaces (i))))))) && (bottom > ((Prelude.fromIntegral (jint ((jio (GDGameLayer.getYP map)) + (jindex surfaces ((jint (i + 1)))))))))) && (left < ((Prelude.fromIntegral (jint ((jio (GDGameLayer.getXP map)) + (jindex surfaces ((jint (i + 2)))))))))) && (top < ((Prelude.fromIntegral (jint ((jio (GDGameLayer.getYP map)) + (jindex surfaces ((jint (i + 3)))))))))) $ do
                javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
intersectsTiles :: GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
intersectsTiles map other = do
    javaCatchReturn $ do
        surfaces <- jpure ((jget (other).tileSurfaces))
        when (surfaces == GDGameLayer.nO_TILE_SURFACES) $ do
            hoisted_N191345 <- jpure ((jget (other).gdObject))
            hoisted_N191327 <- (GDInstructionOperands.property (hoisted_N191345) "BoundingBoxLeft")
            hoisted_N191397 <- jpure ((jget (other).gdObject))
            hoisted_N191379 <- (GDInstructionOperands.property (hoisted_N191397) "BoundingBoxTop")
            hoisted_N191449 <- jpure ((jget (other).gdObject))
            hoisted_N191431 <- (GDInstructionOperands.property (hoisted_N191449) "BoundingBoxRight")
            hoisted_N191483 <- (GDInstructionOperands.property (jget (other).gdObject) "BoundingBoxBottom")
            javaReturn =<< (GDInstruction.tileOverlap map (hoisted_N191327) (hoisted_N191379) (hoisted_N191431) (hoisted_N191483))
        forM_ [0, 0 + (4) .. (jlength surfaces) - 1] $ \i -> javaIteration (pure ()) $ do
            (GDInstruction.tileOverlap map (Prelude.fromIntegral (jint ((jio (GDGameLayer.getXP other)) + (jindex surfaces (i))))) (Prelude.fromIntegral (jint ((jio (GDGameLayer.getYP other)) + (jindex surfaces ((jint (i + 1))))))) (Prelude.fromIntegral (jint ((jio (GDGameLayer.getXP other)) + (jindex surfaces ((jint (i + 2))))))) (Prelude.fromIntegral (jint ((jio (GDGameLayer.getYP other)) + (jindex surfaces ((jint (i + 3)))))))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        jpure (False)


orbitContact :: GDObject.GDObject -> GDObject.GDObject -> JavaArray (Double) -> IO (Bool)
orbitContact surface moving contact = do
    javaCatchReturn $ do
        hoisted_N192134 <- (GDObject.angle_j0 surface)
        angle <- jpure (((Prelude.fromIntegral hoisted_N192134) * pi / 180))
        cos <- jpure ((Prelude.cos angle))
        sin <- jpure ((Prelude.sin angle))
        hoisted_N192313 <- (GDObject.centerX moving)
        hoisted_N192332 <- (GDObject.centerX surface)
        dx <- jpure ((Prelude.fromIntegral (jint (hoisted_N192313 - hoisted_N192332))))
        hoisted_N192392 <- (GDObject.centerY moving)
        hoisted_N192411 <- (GDObject.centerY surface)
        dy <- jpure ((Prelude.fromIntegral (jint (hoisted_N192392 - hoisted_N192411))))
        c <- jpure ((Prelude.abs cos))
        s <- jpure ((Prelude.abs sin))
        when (((((2 :: Double)) * (Prelude.abs dx)) > ((((Prelude.fromIntegral (jget (moving).width))) + (c * ((Prelude.fromIntegral (jget (surface).width))))) + (s * ((Prelude.fromIntegral (jget (surface).height)))))) || ((((2 :: Double)) * (Prelude.abs dy)) > ((((Prelude.fromIntegral (jget (moving).height))) + (s * ((Prelude.fromIntegral (jget (surface).width))))) + (c * ((Prelude.fromIntegral (jget (surface).height))))))) $ do
            javaReturn (False :: Bool)
        u <- jpure (((dx * cos) + (dy * sin)))
        v <- jpure (((dy * cos) - (dx * sin)))
        hoisted_N193156 <- jpure ((jget (surface).width))
        hoisted_N193197 <- jpure ((jget (moving).width))
        hoisted_N193240 <- jpure ((jget (moving).height))
        along <- jpure ((((((((Prelude.fromIntegral hoisted_N193156)) + (c * ((Prelude.fromIntegral hoisted_N193197)))) + (s * ((Prelude.fromIntegral hoisted_N193240))))) * 0.5) - (Prelude.abs u)))
        hoisted_N193360 <- jpure ((jget (surface).height))
        hoisted_N193401 <- jpure ((jget (moving).width))
        hoisted_N193444 <- jpure ((jget (moving).height))
        across <- jpure ((((((((Prelude.fromIntegral hoisted_N193360)) + (s * ((Prelude.fromIntegral hoisted_N193401)))) + (c * ((Prelude.fromIntegral hoisted_N193444))))) * 0.5) - (Prelude.abs v)))
        when ((along < ((0 :: Double))) || (across < ((0 :: Double)))) $ do
            javaReturn (False :: Bool)
        when ((jlength contact) == 3) $ do
            sign <- jpure ((jcopySign (1.0) (if (along < across) then u else v)))
            jsetIndex contact (0) ((sign * ((if (along < across) then cos else (Prelude.negate sin)))))
            jsetIndex contact (1) ((sign * ((if (along < across) then sin else cos))))
            jsetIndex contact (2) (((jmin (along) (across)) + ((1 :: Double))))
        jpure (True)


fieldContact :: GDMarchingField.GDMarchingField -> GDGameLayer.GDGameLayer -> JavaArray (Double) -> IO (Bool)
fieldContact field body displacement = do
    javaCatchReturn $ do
        left <- (GDInstructionOperands.edgeCoordinate body "BoundingBoxLeft")
        right <- (GDInstructionOperands.edgeCoordinate body "BoundingBoxRight")
        top <- (GDInstructionOperands.edgeCoordinate body "BoundingBoxTop")
        bottom <- (GDInstructionOperands.edgeCoordinate body "BoundingBoxBottom")
        west <- newIORef =<< jpure ((0 :: Double) :: Double)
        east <- newIORef =<< jpure ((0 :: Double) :: Double)
        north <- newIORef =<< jpure ((0 :: Double) :: Double)
        south <- newIORef =<< jpure ((0 :: Double) :: Double)
        bounds <- (GDMarchingField.hitboxes field)
        forM_ [0, 0 + (4) .. (jlength bounds) - 1] $ \i -> javaIteration (pure ()) $ do
            x <- jpure ((jindex bounds (i)))
            y <- jpure ((jindex bounds ((jint (i + 1)))))
            endX <- jpure ((jint (x + (jindex bounds ((jint (i + 2)))))))
            endY <- jpure ((jint (y + (jindex bounds ((jint (i + 3)))))))
            when ((((right <= ((Prelude.fromIntegral x))) || (left >= ((Prelude.fromIntegral endX)))) || (top >= ((Prelude.fromIntegral endY)))) || (bottom <= ((Prelude.fromIntegral y)))) $ do
                throwIO JavaContinue
            when ((jlength displacement) == 0) $ do
                javaReturn (True :: Bool)
            jset west ((jmax (jget west) (right - ((Prelude.fromIntegral x)))))
            jset east ((jmax (jget east) (((Prelude.fromIntegral endX)) - left)))
            jset north ((jmax (jget north) (bottom - ((Prelude.fromIntegral y)))))
            jset south ((jmax (jget south) (((Prelude.fromIntegral endY)) - top)))
        readIORef west >>= \javaGuardValue_ -> when (javaGuardValue_ == ((0 :: Double))) $ do
            javaReturn (False :: Bool)
        dx <- jpure ((if ((jget west) < (jget east)) then (Prelude.negate (Prelude.fromIntegral (Prelude.ceiling (jget west) :: Integer) :: Double)) else (Prelude.fromIntegral (Prelude.ceiling (jget east) :: Integer) :: Double)))
        dy <- jpure ((if ((jget north) < (jget south)) then (Prelude.negate (Prelude.fromIntegral (Prelude.ceiling (jget north) :: Integer) :: Double)) else (Prelude.fromIntegral (Prelude.ceiling (jget south) :: Integer) :: Double)))
        jsetIndex displacement (0) ((if ((Prelude.abs dx) < (Prelude.abs dy)) then dx else (0 :: Double)))
        jsetIndex displacement (1) ((if ((Prelude.abs dx) < (Prelude.abs dy)) then (0 :: Double) else dy))
        jpure (True)


-- throws Exception
intersects :: GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
intersects first second = do
    javaCatchReturn $ do
        when (((first == second) || (jio (GDGameLayer.isDestroyed first))) || (jio (GDGameLayer.isDestroyed second))) $ do
            javaReturn (False :: Bool)
        readIORef (first).field >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDMarchingField.eMPTY) $ do
            javaReturn =<< (GDInstruction.fieldContact (jget (first).field) second (GDInstruction.nO_CONTACT))
        readIORef (second).field >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDMarchingField.eMPTY) $ do
            javaReturn =<< (GDInstruction.fieldContact (jget (second).field) first (GDInstruction.nO_CONTACT))
        (GDGameLayer.hasPathBox first) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (GDGameLayer.hasPathBox second))) $ do
            javaReturn =<< (GDGameLayer.pathContact first second)
        a <- jpure ((jget (first).gdObject))
        b <- jpure ((jget (second).gdObject))
        readIORef (b).orbitSurface >>= \javaGuardValue_ -> when (javaGuardValue_ && (((Prelude.fromIntegral (Prelude.fromIntegral (jio (GDObject.angle_j0 a)) :: Int))) == 0)) $ do
            javaReturn =<< (GDInstruction.orbitContact b a (GDInstruction.nO_CONTACT))
        readIORef (a).orbitSurface >>= \javaGuardValue_ -> when (javaGuardValue_ && (((Prelude.fromIntegral (Prelude.fromIntegral (jio (GDObject.angle_j0 b)) :: Int))) == 0)) $ do
            javaReturn =<< (GDInstruction.orbitContact a b (GDInstruction.nO_CONTACT))
        when ((((((((Prelude.fromIntegral (Prelude.fromIntegral (jio (GDObject.angle_j0 a)) :: Int))) == 0) && (((Prelude.fromIntegral (Prelude.fromIntegral (jio (GDObject.angle_j0 b)) :: Int))) == 0)) && ((jget (a).width) > 0)) && ((jget (a).height) > 0)) && ((jget (b).width) > 0)) && ((jget (b).height) > 0)) $ do
            when (((jlength (jio (GDObject.collisionParts a))) > 0) && ((jlength (jio (GDObject.collisionParts b))) == 0)) $ do
                javaReturn =<< (GDObject.intersectsCenteredParts a b)
            when (((jlength (jio (GDObject.collisionParts b))) > 0) && ((jlength (jio (GDObject.collisionParts a))) == 0)) $ do
                javaReturn =<< (GDObject.intersectsCenteredParts b a)
        when ((((((jget (a).width) > 0) && ((jget (b).width) > 0)) && ((jget (a).height) > 0)) && ((jget (b).height) > 0)) && ((((((jio (GDInstructionOperands.property a "BoundingBoxRight")) < (jio (GDInstructionOperands.property b "BoundingBoxLeft"))) || ((jio (GDInstructionOperands.property b "BoundingBoxRight")) < (jio (GDInstructionOperands.property a "BoundingBoxLeft")))) || ((jio (GDInstructionOperands.property a "BoundingBoxBottom")) < (jio (GDInstructionOperands.property b "BoundingBoxTop")))) || ((jio (GDInstructionOperands.property b "BoundingBoxBottom")) < (jio (GDInstructionOperands.property a "BoundingBoxTop")))))) $ do
            javaReturn (False :: Bool)
        readIORef (first).tileSurfaces >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDGameLayer.nO_TILE_SURFACES) $ do
            javaReturn =<< (GDInstruction.intersectsTiles first second)
        readIORef (second).tileSurfaces >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDGameLayer.nO_TILE_SURFACES) $ do
            javaReturn =<< (GDInstruction.intersectsTiles second first)
        when (((((jget (b).width) == 0) && ((jget (b).height) == 0)) && ((jget (a).width) > 0)) && ((jget (a).height) > 0)) $ do
            javaReturn =<< (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface second))) (javaCast second) (javaCast first))
        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface first))) (javaCast first) (javaCast second))


restrictLinkSource :: ArrayList.ArrayList -> GDGameLayer.GDGameLayer -> IO (())
restrictLinkSource layers source = do
        (ArrayList.contains layers source) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (ArrayList.clear layers)
            Control.Monad.void (ArrayList.add layers source)
        pure ()


-- throws Exception
followRectangleBorder :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
followRectangleBorder object_ a1 = jmethod object_ "followRectangleBorder" (\() -> (followRectangleBorder_impl (javaCast object_ :: GDInstruction))) () a1

followRectangleBorder_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
followRectangleBorder_super object_ a1 = (followRectangleBorder_impl (javaCast object_ :: GDInstruction)) a1

followRectangleBorder_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
followRectangleBorder_impl this picked = do
        hoisted_N198898 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N198898) (jget (this).base.selection))
        when ((jlength picked) == 1) $ do
            Control.Monad.void (GDInstruction.restrictLinkSource (jget (this).base.selection) (jindex picked (0)))
        centers <- (ArrayList.new_)
        hoisted_N199119 <- (GDInstruction.p this 3)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N199119) centers)
        chooseCorner <- jpure (((jget (this).type_) == "RectangleMovement::MoveToNearestCorner"))
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \moving -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget moving))) >>= \javaGuardValue_ -> when (javaGuardValue_ || ((jget ((jget moving)).rectanglePath) == GDRectanglePath.eMPTY)) $ do
                throwIO JavaContinue
            selectedCenter <- newIORef =<< jpure ((Prelude.negate 1) :: Int)
            distance <- newIORef =<< jpure ((1 / 0 :: Double) :: Double)
            Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [0 .. (jio (ArrayList.size centers)) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N199413 <- (ArrayList.get centers i)
                center <- jpure ((javaCast hoisted_N199413 :: GDGameLayer.GDGameLayer))
                when (((jget moving) == center) || (jio (GDGameLayer.isDestroyed center))) $ do
                    throwIO JavaContinue
                (BasicArrayList.contains ((jget ((jget moving)).linkedGDGameLayerList)) center) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    jset selectedCenter (i)
                    throwIO JavaBreak
                nextDistance <- (GDInstructionOperands.distanceToClosestEdge center (jget moving))
                when (nextDistance < (jget distance)) $ do
                    jset distance (nextDistance)
                    jset selectedCenter (i)
            readIORef selectedCenter >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
                throwIO JavaContinue
            hoisted_N199913 <- (ArrayList.get centers (jget selectedCenter))
            center <- jpure ((javaCast hoisted_N199913 :: GDGameLayer.GDGameLayer))
            (BasicArrayList.contains ((jget ((jget moving)).linkedGDGameLayerList)) center) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (GDInstruction.link (jget moving) center)
                hoisted_N200094 <- jpure ((jget ((jget moving)).gdObject))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N200094) "__RectangleMovement.Linked" (True))
                hoisted_N200168 <- jpure ((jget ((jget moving)).gdObject))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N200168) "__RectangleMovement.DistanceToClosestEdge" (Prelude.realToFrac (jget distance) :: Double))
            path <- jpure ((jget ((jget moving)).rectanglePath))
            hoisted_N200306 <- (GDInstructionOperands.edgeCoordinate center "BoundingBoxLeft")
            Control.Monad.void (GDRectanglePath.set path "SetLeft" (hoisted_N200306))
            hoisted_N200378 <- (GDInstructionOperands.edgeCoordinate center "BoundingBoxRight")
            Control.Monad.void (GDRectanglePath.set path "SetRight" (hoisted_N200378))
            hoisted_N200450 <- (GDInstructionOperands.edgeCoordinate center "BoundingBoxTop")
            Control.Monad.void (GDRectanglePath.set path "SetTop" (hoisted_N200450))
            hoisted_N200522 <- (GDInstructionOperands.edgeCoordinate center "BoundingBoxBottom")
            Control.Monad.void (GDRectanglePath.set path "SetBottom" (hoisted_N200522))
            when chooseCorner $ do
                hoisted_N200605 <- (GDInstructionOperands.movingCenter (jget moving) True)
                hoisted_N200645 <- (GDInstructionOperands.movingCenter (jget moving) False)
                Control.Monad.void (GDRectanglePath.nearestCorner path (hoisted_N200605) (hoisted_N200645))
        jpure (True)


withUnlinkOnDelete :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withUnlinkOnDelete object_ = jmethod object_ "withUnlinkOnDelete" (\() -> (withUnlinkOnDelete_impl (javaCast object_ :: GDInstruction))) ()

withUnlinkOnDelete_super :: (JavaObjectClass this_) => this_ -> IO (GDInstruction)
withUnlinkOnDelete_super object_ = (withUnlinkOnDelete_impl (javaCast object_ :: GDInstruction))

withUnlinkOnDelete_impl :: GDInstruction -> IO (GDInstruction)
withUnlinkOnDelete_impl this = do
        jset (this).unlinkOnDelete (True)
        jpure (this)


-- throws Exception
unlinkAll :: GDGameLayer.GDGameLayer -> IO (())
unlinkAll owner = do
        links <- jpure ((jget (owner).linkedGDGameLayerList))
        forM_ [(jint ((jio (BasicArrayList.size links)) - 1)), (jint ((jio (BasicArrayList.size links)) - 1)) + (-1) .. 0] $ \n -> javaIteration (pure ()) $ do
            hoisted_N200998 <- (BasicArrayList.get links n)
            partner <- jpure ((javaCast hoisted_N200998 :: GDGameLayer.GDGameLayer))
            Control.Monad.void (BasicArrayList.remove ((jget (partner).linkedGDGameLayerList)) owner)
        Control.Monad.void (BasicArrayList.clear links)
        pure ()


-- throws Exception
link :: GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
link first second = do
    javaCatchReturn $ do
        when (((first == second) || (jio (GDGameLayer.isDestroyed first))) || (jio (GDGameLayer.isDestroyed second))) $ do
            javaReturn (())
        (BasicArrayList.contains ((jget (first).linkedGDGameLayerList)) second) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (BasicArrayList.add ((jget (first).linkedGDGameLayerList)) second)
        (BasicArrayList.contains ((jget (second).linkedGDGameLayerList)) first) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (BasicArrayList.add ((jget (second).linkedGDGameLayerList)) first)
    pure ()


bombCoordinate :: Int -> IO (Int)
bombCoordinate !position = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral position)) / (Prelude.fromIntegral GDInstruction.bOMB_CELL))))) * GDInstruction.bOMB_CELL))) :: Int32) :: Int))


-- throws Exception
canPutBomb :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
canPutBomb object_ a1 = jmethod object_ "canPutBomb" (\() -> (canPutBomb_impl (javaCast object_ :: GDInstruction))) () a1

canPutBomb_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
canPutBomb_super object_ a1 = (canPutBomb_impl (javaCast object_ :: GDInstruction)) a1

canPutBomb_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> IO (Bool)
canPutBomb_impl this player = do
    javaCatchReturn $ do
        hoisted_N201995 <- (GDInstruction.p this 1)
        settings <- jpure ((jconcatStrings [("__behavior."), (hoisted_N201995), (".")]))
        hoisted_N202064 <- (GDInstructionOperands.numericVariable this (jget (player).gdObject) (jconcatStrings [(settings), ("BombCapacity")]))
        capacity <- jpure ((jd2i hoisted_N202064))
        hoisted_N202164 <- (GDInstructionOperands.numericVariable this (jget (player).gdObject) (jconcatStrings [(settings), ("Id")]))
        id <- jpure ((jd2i hoisted_N202164))
        hoisted_N202278 <- (GDObject.x ((jget (player).gdObject)))
        x <- (GDInstruction.bombCoordinate (hoisted_N202278))
        hoisted_N202358 <- (GDObject.y ((jget (player).gdObject)))
        y <- (GDInstruction.bombCoordinate (hoisted_N202358))
        hoisted_N202419 <- (GDInstruction.p this 2)
        Control.Monad.void (GDInstructionOperands.collectScene this (hoisted_N202419) (jget ((jget (this).base.state)).bombCandidates))
        owned <- newIORef =<< jpure (0 :: Int)
        jpure ((jget ((jget (this).base.state)).bombCandidates)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \bomb -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget bomb))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            when (((jio (GDObject.x ((jget ((jget bomb)).gdObject)))) == x) && ((jio (GDObject.y ((jget ((jget bomb)).gdObject)))) == y)) $ do
                javaReturn (False :: Bool)
            (GDInstructionOperands.numericVariable this (jget ((jget bomb)).gdObject) (jconcatStrings [("__behavior."), ((jio (GDInstruction.p this 3))), (".PlayerId")])) >>= \javaGuardValue_ -> when (javaGuardValue_ == ((Prelude.fromIntegral id))) $ do
                jset owned (jint ((jget owned) + 1))
        jpure (((jget owned) < capacity))


-- throws Exception
putBomb :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
putBomb object_ a1 = jmethod object_ "putBomb" (\() -> (putBomb_impl (javaCast object_ :: GDInstruction))) () a1

putBomb_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
putBomb_super object_ a1 = (putBomb_impl (javaCast object_ :: GDInstruction)) a1

putBomb_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> IO (())
putBomb_impl this player = do
    javaCatchReturn $ do
        hoisted_N202995 <- (GDInstruction.p this 2)
        hoisted_N202968 <- (HashMap.get ((jget (this).namedObjects)) (hoisted_N202995))
        factory <- jpure ((javaCast hoisted_N202968 :: GDExtensionObjectList.GDExtensionObjectList))
        when ((factory == javaNull) || (Prelude.not (jio (GDInstruction.canPutBomb this player)))) $ do
            javaReturn (())
        hoisted_N203149 <- (GDInstruction.p this 1)
        settings <- jpure ((jconcatStrings [("__behavior."), (hoisted_N203149), (".")]))
        hoisted_N203218 <- (GDInstructionOperands.numericVariable this (jget (player).gdObject) (jconcatStrings [(settings), ("Id")]))
        id <- jpure ((jd2i hoisted_N203218))
        hoisted_N203318 <- (GDInstructionOperands.numericVariable this (jget (player).gdObject) (jconcatStrings [(settings), ("BombRange")]))
        range <- jpure ((jd2i hoisted_N203318))
        hoisted_N203432 <- (GDObject.x ((jget (player).gdObject)))
        x <- (GDInstruction.bombCoordinate (hoisted_N203432))
        hoisted_N203512 <- (GDObject.y ((jget (player).gdObject)))
        y <- (GDInstruction.bombCoordinate (hoisted_N203512))
        bomb <- (GDExtensionObjectList.create factory (jget (this).base.state) x y "")
        hoisted_N203689 <- (GDInstruction.p this 3)
        behavior <- jpure ((jconcatStrings [("__behavior."), (hoisted_N203689), (".")]))
        hoisted_N203764 <- jpure ((jget (bomb).gdObject))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N203764) (jconcatStrings [(behavior), ("PlayerId")]) (id))
        hoisted_N203859 <- jpure ((jget (bomb).gdObject))
        hoisted_N203886 <- (GDInstruction.p this 3)
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N203859) (jconcatStrings [(hoisted_N203886), ("::PlayerId")]) (id))
        hoisted_N203967 <- jpure ((jget (bomb).gdObject))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N203967) (jconcatStrings [(behavior), ("ExplosionRange")]) (range))
        hoisted_N204062 <- jpure ((jget (bomb).gdObject))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N204062) (jconcatStrings [("IsOverlaping."), (javaToString id)]) (True))
        Control.Monad.void (GDInstructionState.resetObjectTimer ((jget (this).base.state)) bomb "Detonator")
        jset ((jget (bomb).gdObject)).zOrder ((jint ((jint ((jget ((jget (bomb).gdObject)).placementDepthBase) + y)) + GDInstruction.bOMB_DEPTH)))
        hoisted_N204318 <- jpure ((jget ((jget (bomb).gdObject)).zOrder))
        hoisted_N204349 <- (GDGameLayer.getZP bomb)
        Control.Monad.void (GDGameLayer.moveDXYZ bomb 0 0 (jint (hoisted_N204318 - hoisted_N204349)))
        Control.Monad.void (GDInstructionState.updateDepth ((jget (this).base.state)) bomb)
    pure ()


-- throws Exception
bombContact :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
bombContact object_ a1 a2 = jmethod object_ "bombContact" (\() -> (bombContact_impl (javaCast object_ :: GDInstruction))) () a1 a2

bombContact_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
bombContact_super object_ a1 a2 = (bombContact_impl (javaCast object_ :: GDInstruction)) a1 a2

bombContact_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> Bool -> IO (())
bombContact_impl this player !allow = do
        hoisted_N204525 <- jpure ((jget (player).gdObject))
        hoisted_N204564 <- (GDInstruction.p this 1)
        hoisted_N204510 <- (GDInstructionOperands.numericVariable this (hoisted_N204525) (jconcatStrings [("__behavior."), (hoisted_N204564), (".Id")]))
        key <- jpure ((jconcatStrings [("IsOverlaping."), (javaToString (jd2i hoisted_N204510))]))
        hoisted_N204636 <- (GDInstruction.p this 2)
        Control.Monad.void (GDInstructionOperands.collectScene this (hoisted_N204636) (jget ((jget (this).base.state)).bombCandidates))
        jpure ((jget ((jget (this).base.state)).bombCandidates)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \bomb -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget bomb))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            touching <- (GDInstruction.intersects player (jget bomb))
            when allow $ do
                when touching $ do
                    hoisted_N204862 <- jpure ((jget ((jget bomb)).gdObject))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N204862) key (True))
                throwIO JavaContinue
            when (jtoObject (True) == jtoObject ((jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget ((jget bomb)).gdObject) key)))) $ do
                hoisted_N205062 <- (GDObject.centerX ((jget (player).gdObject)))
                hoisted_N205092 <- (GDObject.centerX ((jget ((jget bomb)).gdObject)))
                hoisted_N205133 <- (GDObject.centerY ((jget (player).gdObject)))
                hoisted_N205163 <- (GDObject.centerY ((jget ((jget bomb)).gdObject)))
                distance <- jpure ((jhypot (Prelude.fromIntegral (jint (hoisted_N205062 - hoisted_N205092))) (Prelude.fromIntegral (jint (hoisted_N205133 - hoisted_N205163)))))
                when (distance <= ((Prelude.fromIntegral GDInstruction.bOMB_CLEARANCE))) $ do
                    throwIO JavaContinue
                hoisted_N205292 <- jpure ((jget ((jget bomb)).gdObject))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N205292) key (False))
            when touching $ do
                Control.Monad.void (GDTopDownMotion.separate ((jget ((jget (this).base.state)).topDown)) player (jget bomb))
        pure ()


-- throws Exception
calculateGridNeighbors :: (JavaObjectClass this_) => this_ -> IO (Bool)
calculateGridNeighbors object_ = jmethod object_ "calculateGridNeighbors" (\() -> (calculateGridNeighbors_impl (javaCast object_ :: GDInstruction))) ()

calculateGridNeighbors_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
calculateGridNeighbors_super object_ = (calculateGridNeighbors_impl (javaCast object_ :: GDInstruction))

calculateGridNeighbors_impl :: GDInstruction -> IO (Bool)
calculateGridNeighbors_impl this = do
        hoisted_N205587 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N205587) (jget (this).base.selection))
        neighbors <- (ArrayList.new_)
        hoisted_N205707 <- (GDInstruction.p this 2)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N205707) neighbors)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \cell -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget cell))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            tile <- jpure ((jget ((jget cell)).gdObject))
            centerX <- (GDObject.centerX tile)
            centerY <- (GDObject.centerY tile)
            count <- newIORef =<< jpure (0 :: Int)
            forM_ [(Prelude.negate 1) .. 1] $ \row -> javaIteration (pure ()) $ do
                forM_ [(Prelude.negate 1) .. 1] $ \column -> javaIteration (pure ()) $ do
                    x <- jpure ((jint (centerX + (jint (column * (jget (tile).width))))))
                    y <- jpure ((jint (centerY + (jint (row * (jget (tile).width))))))
                    Control.Exception.handle (\JavaBreak -> pure ()) $ jpure (neighbors) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \neighbor -> javaIteration (pure ()) $ do
                        when (((jget neighbor) == (jget cell)) || (jio (GDGameLayer.isDestroyed ((jget neighbor))))) $ do
                            throwIO JavaContinue
                        (GDInstruction.linkPoint this (jget neighbor) (((Prelude.fromIntegral x)) + ((jget (this).originX) * ((jf2d (Prelude.abs (jget ((jget ((jget neighbor)).gdObject)).scaleX)))))) (((Prelude.fromIntegral y)) + ((jget (this).originY) * ((jf2d (Prelude.abs (jget ((jget ((jget neighbor)).gdObject)).scaleY))))))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                            jset count (jint ((jget count) + 1))
                            throwIO JavaBreak
            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) tile (GDInstructionOperands.gRID_NEIGHBORS) ((jget count)))
        jpure (True)


-- throws Exception
linkHexagonalNeighbors :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
linkHexagonalNeighbors object_ a1 = jmethod object_ "linkHexagonalNeighbors" (\() -> (linkHexagonalNeighbors_impl (javaCast object_ :: GDInstruction))) () a1

linkHexagonalNeighbors_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
linkHexagonalNeighbors_super object_ a1 = (linkHexagonalNeighbors_impl (javaCast object_ :: GDInstruction)) a1

linkHexagonalNeighbors_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
linkHexagonalNeighbors_impl this picked = do
        hoisted_N206872 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N206872) (jget (this).base.selection))
        when ((jlength picked) == 1) $ do
            Control.Monad.void (GDInstruction.restrictLinkSource (jget (this).base.selection) (jindex picked (0)))
        neighbors <- (ArrayList.new_)
        hoisted_N207093 <- (GDInstruction.p this 2)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N207093) neighbors)
        width <- (GDInstruction.n this 3)
        hoisted_N207204 <- (GDInstruction.n this 4)
        row <- jpure ((hoisted_N207204 * 0.75))
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \source -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget source))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            jpure (neighbors) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \neighbor -> javaIteration (pure ()) $ do
                when (((jget neighbor) == (jget source)) || (jio (GDGameLayer.isDestroyed ((jget neighbor))))) $ do
                    throwIO JavaContinue
                hoisted_N207385 <- (GDObject.x ((jget ((jget source)).gdObject)))
                hoisted_N207423 <- jpure ((jget (this).originX))
                x <- jpure ((((Prelude.fromIntegral hoisted_N207385)) + (hoisted_N207423 * ((jf2d (Prelude.abs (jget ((jget ((jget neighbor)).gdObject)).scaleX)))))))
                hoisted_N207537 <- (GDObject.y ((jget ((jget source)).gdObject)))
                hoisted_N207575 <- jpure ((jget (this).originY))
                y <- jpure ((((Prelude.fromIntegral hoisted_N207537)) + (hoisted_N207575 * ((jf2d (Prelude.abs (jget ((jget ((jget neighbor)).gdObject)).scaleY)))))))
                when ((((((jio (GDInstruction.linkPoint this (jget neighbor) (x + width) (y))) || (jio (GDInstruction.linkPoint this (jget neighbor) (x - width) (y)))) || (jio (GDInstruction.linkPoint this (jget neighbor) (x + (width / ((2 :: Double)))) (y + row)))) || (jio (GDInstruction.linkPoint this (jget neighbor) (x - (width / ((2 :: Double)))) (y + row)))) || (jio (GDInstruction.linkPoint this (jget neighbor) (x + (width / ((2 :: Double)))) (y - row)))) || (jio (GDInstruction.linkPoint this (jget neighbor) (x - (width / ((2 :: Double)))) (y - row)))) $ do
                    Control.Monad.void (GDInstruction.link (jget source) (jget neighbor))
        jpure (True)


linkPoint :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (Bool)
linkPoint object_ a1 a2 a3 = jmethod object_ "linkPoint" (\() -> (linkPoint_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

linkPoint_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (Bool)
linkPoint_super object_ a1 a2 a3 = (linkPoint_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

linkPoint_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (Bool)
linkPoint_impl this neighbor !x !y = do
        hoisted_N208489 <- jpure ((jget (this).base.state))
        (GDPlatformMotion.contains ((jget (hoisted_N208489).platforms)) neighbor (jint (Prelude.fromIntegral (jroundd x))) (jint (Prelude.fromIntegral (jroundd y))))


-- throws Exception
canReach :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
canReach object_ a1 = jmethod object_ "canReach" (\() -> (canReach_impl (javaCast object_ :: GDInstruction))) () a1

canReach_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
canReach_super object_ a1 = (canReach_impl (javaCast object_ :: GDInstruction)) a1

canReach_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
canReach_impl this picked = do
        result <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode))
        Control.Monad.void (GDInstanceSelection.reset result)
        hoisted_N208807 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collectScene this (hoisted_N208807) (jget (this).base.selection))
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
            Control.Monad.void (GDInstanceSelection.consider result (jget candidate))
        hoisted_N208958 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N208958) (jget (this).base.selection))
        remaining <- (IdentityHashMap.new_)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget candidate))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (IdentityHashMap.put remaining (jget candidate) (True))
        queue <- (ArrayList.new_)
        hoisted_N209296 <- (GDInstruction.p this 2)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N209296) queue)
        head <- newIORef =<< jpure (0 :: Int)
        distance <- newIORef =<< jpure (0 :: Int)
        found <- newIORef =<< jpure (False :: Bool)
        fix $ \loop -> pure () >>= \() -> readIORef head >>= \javaGuardValue_ -> when (javaGuardValue_ < (jio (ArrayList.size queue))) $ javaIteration (loop) $ do
            end <- (ArrayList.size queue)
            fix $ \loop -> pure () >>= \() -> readIORef head >>= \javaGuardValue_ -> when (javaGuardValue_ < end) $ javaIteration (loop) $ do
                hoisted_N209522 <- jpure ((jpostIncrement head (jint . (+ 1))))
                hoisted_N209501 <- (ArrayList.get queue (hoisted_N209522))
                source <- jpure ((javaCast hoisted_N209501 :: GDGameLayer.GDGameLayer))
                (GDGameLayer.isDestroyed source) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    throwIO JavaContinue
                readIORef distance >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
                    hoisted_N209649 <- jpure ((jget (source).gdObject))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N209649) "__linkTools.weightSum" (0))
                links <- jpure ((jget (source).linkedGDGameLayerList))
                forM_ [0 .. (jio (BasicArrayList.size links)) - 1] $ \i -> javaIteration (pure ()) $ do
                    hoisted_N209784 <- (BasicArrayList.get links i)
                    adjacent <- jpure ((javaCast hoisted_N209784 :: GDGameLayer.GDGameLayer))
                    when (((javaCast (jio (IdentityHashMap.remove remaining adjacent)) :: Bool)) == javaNull) $ do
                        throwIO JavaContinue
                    Control.Monad.void (GDInstanceSelection.include result adjacent)
                    hoisted_N209969 <- jpure ((jget (adjacent).gdObject))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N209969) "__linkTools.weightSum" ((jint ((jget distance) + 1))))
                    Control.Monad.void (ArrayList.add queue adjacent)
                    readIORef found >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        Control.Monad.void (GDInstruction.pick this picked adjacent)
                    jset found (True)
            jset distance (jint ((jget distance) + 1))
        jpure (((jget (this).inverted) /= (jget found)))


withCollisionPair :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (GDInstruction)
withCollisionPair object_ a1 a2 = jmethod object_ "withCollisionPair" (\() -> (withCollisionPair_impl (javaCast object_ :: GDInstruction))) () a1 a2

withCollisionPair_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (GDInstruction)
withCollisionPair_super object_ a1 a2 = (withCollisionPair_impl (javaCast object_ :: GDInstruction)) a1 a2

withCollisionPair_impl :: GDInstruction -> Int -> Bool -> IO (GDInstruction)
withCollisionPair_impl this !output !moving = do
        jset (this).resultNode (output)
        jset (this).pairSelection (True)
        jset (this).movingPair (moving)
        jpure (this)


-- throws Exception
selectPhysicsPairs :: (JavaObjectClass this_) => this_ -> IO (Bool)
selectPhysicsPairs object_ = jmethod object_ "selectPhysicsPairs" (\() -> (selectPhysicsPairs_impl (javaCast object_ :: GDInstruction))) ()

selectPhysicsPairs_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
selectPhysicsPairs_super object_ = (selectPhysicsPairs_impl (javaCast object_ :: GDInstruction))

selectPhysicsPairs_impl :: GDInstruction -> IO (Bool)
selectPhysicsPairs_impl this = do
        matches <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode))
        Control.Monad.void (GDInstanceSelection.reset matches)
        targets <- (ArrayList.new_)
        hoisted_N210787 <- (GDInstruction.p this 2)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N210787) targets)
        started <- jpure (((jget (this).type_) == "Physics2::CollisionStarted"))
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            Control.Monad.void (GDInstanceSelection.consider matches (jget layer))
        readIORef (this).inverted >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \target -> javaIteration (pure ()) $ do
                Control.Monad.void (GDInstanceSelection.consider matches (jget target))
        found <- newIORef =<< jpure (False :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget layer))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            hit <- newIORef =<< jpure (False :: Bool)
            jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \target -> javaIteration (pure ()) $ do
                when ((((jget layer) /= (jget target)) && (Prelude.not (jio (GDGameLayer.isDestroyed ((jget target)))))) && (jio (GDPhysicsWorld.touching ((jio (GDInstructionState.physics ((jget (this).base.state))))) (jget layer) (jget target) started))) $ do
                    jset hit (True)
                    readIORef (this).inverted >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        Control.Monad.void (GDInstanceSelection.include matches (jget target))
            readIORef hit >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget (this).inverted)) $ do
                Control.Monad.void (GDInstanceSelection.include matches (jget layer))
                jset found (True)
        jpure ((jget found))


-- throws Exception
selectPair :: (JavaObjectClass this_) => this_ -> IO (Bool)
selectPair object_ = jmethod object_ "selectPair" (\() -> (selectPair_impl (javaCast object_ :: GDInstruction))) ()

selectPair_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
selectPair_super object_ = (selectPair_impl (javaCast object_ :: GDInstruction))

selectPair_impl :: GDInstruction -> IO (Bool)
selectPair_impl this = do
    javaCatchReturn $ do
        matches <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode))
        Control.Monad.void (GDInstanceSelection.reset matches)
        targets <- (ArrayList.new_)
        hoisted_N211854 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N211854) targets)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            Control.Monad.void (GDInstanceSelection.consider matches (jget layer))
        jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            Control.Monad.void (GDInstanceSelection.consider matches (jget layer))
        found <- newIORef =<< jpure (False :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \source -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget source))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            blocked <- newIORef =<< jpure (False :: Bool)
            Control.Exception.handle (\JavaBreak -> pure ()) $ jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \target -> javaIteration (pure ()) $ do
                when (((jget source) == (jget target)) || (jio (GDGameLayer.isDestroyed ((jget target))))) $ do
                    throwIO JavaContinue
                a <- jpure ((jget ((jget source)).gdObject))
                b <- jpure ((jget ((jget target)).gdObject))
                hoisted_N212375 <- (GDObject.x a)
                hoisted_N212402 <- jpure ((jget (a).boxOriginX))
                x <- jpure ((((Prelude.fromIntegral hoisted_N212375)) - (hoisted_N212402 * ((jf2d (Prelude.abs (jget (a).scaleX)))))))
                hoisted_N212510 <- (GDObject.y a)
                hoisted_N212537 <- jpure ((jget (a).boxOriginY))
                y <- jpure ((((Prelude.fromIntegral hoisted_N212510)) - (hoisted_N212537 * ((jf2d (Prelude.abs (jget (a).scaleY)))))))
                hoisted_N212645 <- (GDObject.x b)
                hoisted_N212672 <- jpure ((jget (b).boxOriginX))
                u <- jpure ((((Prelude.fromIntegral hoisted_N212645)) - (hoisted_N212672 * ((jf2d (Prelude.abs (jget (b).scaleX)))))))
                hoisted_N212780 <- (GDObject.y b)
                hoisted_N212807 <- jpure ((jget (b).boxOriginY))
                v <- jpure ((((Prelude.fromIntegral hoisted_N212780)) - (hoisted_N212807 * ((jf2d (Prelude.abs (jget (b).scaleY)))))))
                when (((((x + ((Prelude.fromIntegral (jget (a).width)))) <= u) || (x >= (u + ((Prelude.fromIntegral (jget (b).width)))))) || ((y + ((Prelude.fromIntegral (jget (a).height)))) <= v)) || (y >= (v + ((Prelude.fromIntegral (jget (b).height)))))) $ do
                    throwIO JavaContinue
                readIORef (this).inverted >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    jset blocked (True)
                    throwIO JavaBreak
                readIORef (this).movingPair >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    when ((((jget (this).pairFrame) == (jio (GDInstructionState.frameIndex ((jget (this).base.state))))) && ((jget (this).previousPairX) == (jio (GDObject.x a)))) && ((jget (this).previousPairY) == (jio (GDObject.y a)))) $ do
                        javaThrow ((JavaException "IllegalStateException" (jconcatStrings [("Collision loop did not move "), ((jget (a).name))])))
                    assignedValue <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                    jset (this).pairFrame (assignedValue)
                    assignedValue <- (GDObject.x a)
                    jset (this).previousPairX (assignedValue)
                    assignedValue <- (GDObject.y a)
                    jset (this).previousPairY (assignedValue)
                Control.Monad.void (GDInstanceSelection.include matches (jget source))
                Control.Monad.void (GDInstanceSelection.include matches (jget target))
                javaReturn (True :: Bool)
            readIORef (this).inverted >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not (jget blocked))) $ do
                Control.Monad.void (GDInstanceSelection.include matches (jget source))
                jset found (True)
        jpure ((jget found))


saveActionPair :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
saveActionPair object_ a1 a2 = jmethod object_ "saveActionPair" (\() -> (saveActionPair_impl (javaCast object_ :: GDInstruction))) () a1 a2

saveActionPair_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
saveActionPair_super object_ a1 a2 = (saveActionPair_impl (javaCast object_ :: GDInstruction)) a1 a2

saveActionPair_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
saveActionPair_impl this source target = do
        jsetIndex ((jget (this).collisionContext)) (0) (source)
        jsetIndex ((jget (this).collisionContext)) (1) (target)
        Control.Monad.void (GDInstruction.pick this (jget (this).collisionContext) source)
        targetIndex <- jpure ((jint ((jget (this).collisionActionOffset) + (jget (this).collisionSlot))))
        when (((jget (this).collisionSlot) >= 0) && (targetIndex < (jlength (jget (this).collisionContext)))) $ do
            jsetIndex ((jget (this).collisionContext)) (targetIndex) (target)
        pure ()


-- throws Exception
filteredContact :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
filteredContact object_ a1 a2 = jmethod object_ "filteredContact" (\() -> (filteredContact_impl (javaCast object_ :: GDInstruction))) () a1 a2

filteredContact_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
filteredContact_super object_ a1 a2 = (filteredContact_impl (javaCast object_ :: GDInstruction)) a1 a2

filteredContact_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
filteredContact_impl this source target = do
    javaCatchReturn $ do
        a <- jpure ((jget (source).gdObject))
        b <- jpure ((jget (target).gdObject))
        when ((((jlength (jget (this).parameters)) > 4) && (((Prelude.fromIntegral (Prelude.fromIntegral (jio (GDObject.angle_j0 a)) :: Int))) == 0)) && (((Prelude.fromIntegral (Prelude.fromIntegral (jio (GDObject.angle_j0 b)) :: Int))) == 0)) $ do
            hoisted_N214593 <- (GDInstruction.p this 4)
            tolerance <- jpure ((if ("yes" == (hoisted_N214593)) then 1 else 0))
            hoisted_N214669 <- (GDObject.x a)
            hoisted_N214688 <- jpure ((jget (a).width))
            hoisted_N214714 <- (GDObject.x b)
            javaReturn ((((((jint (hoisted_N214669 + hoisted_N214688)) >= (jint (hoisted_N214714 + tolerance))) && ((jint ((jio (GDObject.x b)) + (jget (b).width))) >= (jint ((jio (GDObject.x a)) + tolerance)))) && ((jint ((jio (GDObject.y a)) + (jget (a).height))) >= (jint ((jio (GDObject.y b)) + tolerance)))) && ((jint ((jio (GDObject.y b)) + (jget (b).height))) >= (jint ((jio (GDObject.y a)) + tolerance)))) :: Bool)
        (GDInstruction.intersects source target)


-- throws Exception
collisionSelection :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
collisionSelection object_ a1 = jmethod object_ "collisionSelection" (\() -> (collisionSelection_impl (javaCast object_ :: GDInstruction))) () a1

collisionSelection_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
collisionSelection_super object_ a1 = (collisionSelection_impl (javaCast object_ :: GDInstruction)) a1

collisionSelection_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
collisionSelection_impl this picked = do
    javaCatchReturn $ do
        targets <- (ArrayList.new_)
        hoisted_N215216 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N215216) targets)
        filter <- jpure (((jget (this).type_) == "CollisionNP"))
        selection <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode))
        when filter $ do
            Control.Monad.void (GDInstanceSelection.reset selection)
        matched <- newIORef =<< jpure (False :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \source -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget source))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            overlap <- newIORef =<< jpure (False :: Bool)
            Control.Exception.handle (\JavaBreak -> pure ()) $ jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \target -> javaIteration (pure ()) $ do
                when (((jget source) == (jget target)) || (jio (GDGameLayer.isDestroyed ((jget target))))) $ do
                    throwIO JavaContinue
                jset overlap ((if filter then (jio (GDInstruction.filteredContact this (jget source) (jget target))) else (jio (GDInstruction.intersects (jget source) (jget target)))))
                readIORef overlap >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    when (((filter && (Prelude.not (jget matched))) && (Prelude.not (jget (this).inverted))) && ((jget (this).collisionActionOffset) >= 0)) $ do
                        Control.Monad.void (GDInstruction.saveActionPair this (jget source) (jget target))
                    throwIO JavaBreak
            if filter then do
                Control.Monad.void (GDInstanceSelection.consider selection (jget source))
                readIORef (this).inverted >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget overlap)) $ do
                    readIORef matched >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        Control.Monad.void (GDInstruction.pick this picked (jget source))
                        Control.Monad.void (GDInstruction.pick this (jget (this).createSource) (jget source))
                    Control.Monad.void (GDInstanceSelection.include selection (jget source))
                    jset matched (True)
            else readIORef overlap >>= \javaGuardValue_ -> when (javaGuardValue_ /= ((jget (this).type_) == "AllCollide")) $ do
                javaReturn ((jget (this).inverted) :: Bool)
        jpure ((if filter then (jget matched) else (Prelude.not (jget (this).inverted))))


-- throws Exception
colliding :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
colliding object_ a1 = jmethod object_ "colliding" (\() -> (colliding_impl (javaCast object_ :: GDInstruction))) () a1

colliding_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
colliding_super object_ a1 = (colliding_impl (javaCast object_ :: GDInstruction)) a1

colliding_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
colliding_impl this picked = do
    javaCatchReturn $ do
        candidates <- (ArrayList.new_)
        hoisted_N216516 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N216516) candidates)
        when (((jget (this).iteratedCollisionTarget) && ((jget (this).collisionSlot) >= 0)) && ((jget (this).collisionSlot) < (jlength picked))) $ do
            iteration <- jpure ((jindex picked ((jget (this).collisionSlot))))
            (ArrayList.contains candidates iteration) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn ((jget (this).inverted) :: Bool)
            Control.Monad.void (ArrayList.clear candidates)
            Control.Monad.void (ArrayList.add candidates iteration)
        readIORef (this).targetCollision >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
            hits <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).targetCollision))
            Control.Monad.void (GDInstanceSelection.reset hits)
            found <- newIORef =<< jpure (False :: Bool)
            jpure (candidates) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \second -> javaIteration (pure ()) $ do
                Control.Monad.void (GDInstanceSelection.consider hits (jget second))
                (GDGameLayer.isDestroyed ((jget second))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    throwIO JavaContinue
                contact <- newIORef =<< jpure (False :: Bool)
                Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \first -> javaIteration (pure ()) $ do
                    when ((((jget first) /= (jget second)) && (Prelude.not (jio (GDGameLayer.isDestroyed ((jget first)))))) && (jio (GDInstruction.filteredContact this (jget first) (jget second)))) $ do
                        jset contact (True)
                        readIORef (this).collisionActionOffset >>= \javaGuardValue_ -> if (javaGuardValue_ >= 0) then do
                            Control.Monad.void (GDInstruction.saveActionPair this (jget first) (jget second))
                        else do
                            Control.Monad.void (GDInstruction.pick this (jget (this).collisionContext) (jget first))
                        when (((jget (this).collisionSlot) >= 0) && ((jget (this).collisionSlot) < (jlength (jget (this).collisionContext)))) $ do
                            jsetIndex ((jget (this).collisionContext)) ((jget (this).collisionSlot)) ((jget second))
                        throwIO JavaBreak
                readIORef contact >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget (this).inverted)) $ do
                    Control.Monad.void (GDInstanceSelection.include hits (jget second))
                    jset found (True)
            javaReturn ((jget found) :: Bool)
        jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \first -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget first))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            jpure (candidates) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \second -> javaIteration (pure ()) $ do
                when (((jget first) == (jget second)) || (jio (GDGameLayer.isDestroyed ((jget second))))) $ do
                    throwIO JavaContinue
                (GDInstruction.intersects (jget first) (jget second)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    readIORef (this).inverted >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn (False :: Bool)
                    readIORef (this).collisionActionOffset >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                        Control.Monad.void (GDInstruction.saveActionPair this (jget first) (jget second))
                    Control.Monad.void (GDInstruction.pick this picked (jget first))
                    when (((jget (this).collisionSlot) >= 0) && ((jget (this).collisionSlot) < (jlength picked))) $ do
                        jsetIndex picked ((jget (this).collisionSlot)) ((jget second))
                    javaReturn (True :: Bool)
        jpure ((jget (this).inverted))


-- throws Exception
dragCamera :: (JavaObjectClass this_) => this_ -> IO (())
dragCamera object_ = jmethod object_ "dragCamera" (\() -> (dragCamera_impl (javaCast object_ :: GDInstruction))) ()

dragCamera_super :: (JavaObjectClass this_) => this_ -> IO (())
dragCamera_super object_ = (dragCamera_impl (javaCast object_ :: GDInstruction))

dragCamera_impl :: GDInstruction -> IO (())
dragCamera_impl this = do
    javaCatchReturn $ do
        when (((jio (GDInstructionState.startedTouches ((jget (this).base.state)))) > 0) && (Prelude.not (jio (GDInstructionState.hasPointer ((jget (this).base.state)) (jget (this).cameraPointer))))) $ do
            assignedValue <- (GDInstructionState.startedId ((jget (this).base.state)) 0)
            jset (this).cameraPointer (assignedValue)
            assignedValue <- (GDInstructionState.touchCoordinate ((jget (this).base.state)) (jget (this).cameraPointer) True)
            jset (this).previousPointerX (assignedValue)
            assignedValue <- (GDInstructionState.touchCoordinate ((jget (this).base.state)) (jget (this).cameraPointer) False)
            jset (this).previousPointerY (assignedValue)
        (GDInstructionState.hasPointer ((jget (this).base.state)) (jget (this).cameraPointer)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (this).cameraPointer ((Prelude.negate 1))
            javaReturn (())
        name <- (GDInstruction.s this 2)
        direction <- (GDInstruction.s this 3)
        x <- (GDInstructionState.touchCoordinate ((jget (this).base.state)) (jget (this).cameraPointer) True)
        y <- (GDInstructionState.touchCoordinate ((jget (this).base.state)) (jget (this).cameraPointer) False)
        dx <- jpure ((if (direction == "vertical") then 0 else (jint ((jget (this).previousPointerX) - x))))
        dy <- jpure ((if (direction == "horizontal") then 0 else (jint ((jget (this).previousPointerY) - y))))
        jset (this).previousPointerX (x)
        jset (this).previousPointerY (y)
        readIORef (this).roomView >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            zoom <- (GDInstructionState.cameraZoom ((jget (this).base.state)) name)
            hoisted_N219551 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) name)
            hoisted_N219655 <- (GDInstructionState.cameraTop ((jget (this).base.state)) name)
            Control.Monad.void (GDInstructionState.centerWorldView ((jget (this).base.state)) name (jint (hoisted_N219551 + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral dx)) / zoom)))))) (jint (hoisted_N219655 + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral dy)) / zoom)))))))
            javaReturn (())
        hoisted_N219795 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) name)
        hoisted_N219848 <- (GDInstructionState.cameraTop ((jget (this).base.state)) name)
        Control.Monad.void (GDInstruction.setCameraOrigin this name (jint (hoisted_N219795 + dx)) (jint (hoisted_N219848 + dy)))
    pure ()


withDistanceTargets :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstruction)
withDistanceTargets object_ a1 = jmethod object_ "withDistanceTargets" (\() -> (withDistanceTargets_impl (javaCast object_ :: GDInstruction))) () a1

withDistanceTargets_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstruction)
withDistanceTargets_super object_ a1 = (withDistanceTargets_impl (javaCast object_ :: GDInstruction)) a1

withDistanceTargets_impl :: GDInstruction -> Int -> IO (GDInstruction)
withDistanceTargets_impl this !output = do
        jset (this).distanceTargets (True)
        jset (this).resultNode (output)
        jpure (this)


-- throws Exception
selectDistanceTargets :: (JavaObjectClass this_) => this_ -> IO (Bool)
selectDistanceTargets object_ = jmethod object_ "selectDistanceTargets" (\() -> (selectDistanceTargets_impl (javaCast object_ :: GDInstruction))) ()

selectDistanceTargets_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
selectDistanceTargets_super object_ = (selectDistanceTargets_impl (javaCast object_ :: GDInstruction))

selectDistanceTargets_impl :: GDInstruction -> IO (Bool)
selectDistanceTargets_impl this = do
        result <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode))
        Control.Monad.void (GDInstanceSelection.reset result)
        hoisted_N220205 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N220205) (jget (this).base.selection))
        hoisted_N220286 <- jpure ((jget (this).base.state))
        hoisted_N220267 <- (HashMap.get ((jget (hoisted_N220286).nearestByNode)) ((jget (this).base.nearestNode)))
        nearest <- jpure ((javaCast hoisted_N220267 :: GDGameLayer.GDGameLayer))
        matched <- newIORef =<< jpure (False :: Bool)
        jset (this).base.selected (0)
        fix $ \loop -> pure () >>= \() -> when ((jget (this).base.selected) < (jio (ArrayList.size ((jget (this).base.selection))))) $ javaIteration (do { jset (this).base.selected (jint ((jget (this).base.selected) + 1)); loop }) $ do
            hoisted_N220410 <- (ArrayList.get ((jget (this).base.selection)) (jget (this).base.selected))
            target <- jpure ((javaCast hoisted_N220410 :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDInstanceSelection.consider result target)
            when ((((nearest == javaNull) || (nearest == target)) || (jio (GDGameLayer.isDestroyed nearest))) || (jio (GDGameLayer.isDestroyed target))) $ do
                throwIO JavaContinue
            hoisted_N220650 <- (GDObject.centerX ((jget (target).gdObject)))
            hoisted_N220680 <- (GDObject.centerX ((jget (nearest).gdObject)))
            dx <- jpure ((Prelude.fromIntegral (jint (hoisted_N220650 - hoisted_N220680))))
            hoisted_N220751 <- (GDObject.centerY ((jget (target).gdObject)))
            hoisted_N220781 <- (GDObject.centerY ((jget (nearest).gdObject)))
            dy <- jpure ((Prelude.fromIntegral (jint (hoisted_N220751 - hoisted_N220781))))
            readIORef (this).inverted >>= \javaGuardValue_ -> when (javaGuardValue_ /= (((jhypot dx dy) < (jio (GDInstruction.n this 2))))) $ do
                Control.Monad.void (GDInstanceSelection.include result target)
                jset matched (True)
        jpure ((jget matched))


withNearestNode :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstruction)
withNearestNode object_ a1 = jmethod object_ "withNearestNode" (\() -> (withNearestNode_impl (javaCast object_ :: GDInstruction))) () a1

withNearestNode_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstruction)
withNearestNode_super object_ a1 = (withNearestNode_impl (javaCast object_ :: GDInstruction)) a1

withNearestNode_impl :: GDInstruction -> Int -> IO (GDInstruction)
withNearestNode_impl this !node = do
        jset (this).base.nearestNode (node)
        jpure (this)


withObjectSlot :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstruction)
withObjectSlot object_ a1 = jmethod object_ "withObjectSlot" (\() -> (withObjectSlot_impl (javaCast object_ :: GDInstruction))) () a1

withObjectSlot_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstruction)
withObjectSlot_super object_ a1 = (withObjectSlot_impl (javaCast object_ :: GDInstruction)) a1

withObjectSlot_impl :: GDInstruction -> Int -> IO (GDInstruction)
withObjectSlot_impl this !slot = do
        jset (this).objectSlot (slot)
        jpure (this)


pick :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> GDGameLayer.GDGameLayer -> IO (())
pick object_ a1 a2 = jmethod object_ "pick" (\() -> (pick_impl (javaCast object_ :: GDInstruction))) () a1 a2

pick_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> GDGameLayer.GDGameLayer -> IO (())
pick_super object_ a1 a2 = (pick_impl (javaCast object_ :: GDInstruction)) a1 a2

pick_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> GDGameLayer.GDGameLayer -> IO (())
pick_impl this picked layer = do
        when (((jget (this).objectSlot) >= 0) && ((jget (this).objectSlot) < (jlength picked))) $ do
            jsetIndex picked ((jget (this).objectSlot)) (layer)
        pure ()


-- throws Exception
objects :: (JavaObjectClass this_) => this_ -> String -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
objects object_ a1 a2 a3 = jmethod object_ "objects" (\() -> (objects_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

objects_super :: (JavaObjectClass this_) => this_ -> String -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
objects_super object_ a1 a2 a3 = (objects_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

objects_impl :: GDInstruction -> String -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
objects_impl this !name !index picked = do
    javaCatchReturn $ do
        sceneIndex <- jpure ((((index >= 0) && (name == (jget (this).base.pointerSelection))) && (Prelude.not (Prelude.null name))))
        if (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) name)) "GDGameLayer") then do
            hoisted_N221892 <- (HashMap.get ((jget (this).base.arguments)) name)
            Control.Monad.void (ArrayList.add ((jget (this).base.selection)) (javaCast hoisted_N221892 :: GDGameLayer.GDGameLayer))
        else if sceneIndex then do
            Control.Monad.void (GDInstructionOperands.collectScene this name (jget (this).base.selection))
        else do
            Control.Monad.void (GDInstructionOperands.collect this name (jget (this).base.selection))
        if (((((((((((((jget (this).type_) == "VarObjet") && (Data.List.isInfixOf ".Variable(" (jio (GDInstruction.p this 3)))) && (Prelude.not (Data.List.isPrefixOf (jconcatStrings [(name), (".")]) (jio (GDInstruction.p this 3)))))) || (jget (this).platformCollisionSelection)) || ((jget (this).type_) == "Raycast")) || ((jget (this).type_) == "RaycastToPosition")) || ((jget (this).type_) == "CollisionPoint")) || ((jget (this).type_) == "PickRandomInstance")) || ((jget (this).type_) == "AjoutHasard")) || (Data.List.isPrefixOf "ObjectStack::Contains" (jget (this).type_))) || ((jget (this).type_) == "ObjectStack::HasOnTop")) then do
            pure ()
        else if (((jget (this).objectSlot) >= 0) && ((jget (this).objectSlot) < (jlength picked))) then do
            layer <- newIORef =<< jpure ((jindex picked ((jget (this).objectSlot))))
            when (((((jget layer) /= javaNull) && ((jlength (jget (this).base.instanceFilters)) > 0)) && (name == (jget ((jget ((jget layer)).gdObject)).name))) && (Prelude.not (jio (ArrayList.contains ((jget (this).base.selection)) (jget layer))))) $ do
                javaReturn (False :: Bool)
            when (((jget layer) /= javaNull) && (((name == (jget ((jget ((jget layer)).gdObject)).name)) || (jio (ArrayList.contains ((jget (this).base.selection)) (jget layer)))))) $ do
                Control.Monad.void (ArrayList.clear ((jget (this).base.selection)))
                Control.Monad.void (ArrayList.add ((jget (this).base.selection)) (jget layer))
        else do
            Control.Exception.handle (\JavaBreak -> pure ()) $ jpure (picked) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \layer -> javaIteration (pure ()) $ do
                when (((((jget layer) /= javaNull) && ((jlength (jget (this).base.instanceFilters)) > 0)) && (name == (jget ((jget ((jget layer)).gdObject)).name))) && (Prelude.not (jio (ArrayList.contains ((jget (this).base.selection)) (jget layer))))) $ do
                    javaReturn (False :: Bool)
                when (((jget layer) /= javaNull) && (((name == (jget ((jget ((jget layer)).gdObject)).name)) || (jio (ArrayList.contains ((jget (this).base.selection)) (jget layer)))))) $ do
                    Control.Monad.void (ArrayList.clear ((jget (this).base.selection)))
                    Control.Monad.void (ArrayList.add ((jget (this).base.selection)) (jget layer))
                    throwIO JavaBreak
        when (((jget (this).createdOrbitTarget) && (index < 0)) && ((jio (ArrayList.size ((jget (this).base.selection)))) > 1)) $ do
            hoisted_N223563 <- (ArrayList.size ((jget (this).base.selection)))
            Control.Monad.void (ArrayList.removeRange ((jget (this).base.selection)) 0 (jint (hoisted_N223563 - 1)))
        when (index >= 0) $ do
            if (index >= (jio (ArrayList.size ((jget (this).base.selection))))) then do
                Control.Monad.void (ArrayList.clear ((jget (this).base.selection)))
            else do
                hoisted_N223701 <- (ArrayList.get ((jget (this).base.selection)) index)
                layer <- newIORef =<< jpure ((javaCast hoisted_N223701 :: GDGameLayer.GDGameLayer))
                Control.Monad.void (ArrayList.clear ((jget (this).base.selection)))
                when ((Prelude.not sceneIndex) || (jio (GDInstructionState.overPointer ((jget (this).base.state)) (jget layer) (jio (GDUtil.mouseX_j0 ((jget (this).base.util)))) (jio (GDUtil.mouseY_j0 ((jget (this).base.util))))))) $ do
                    Control.Monad.void (ArrayList.add ((jget (this).base.selection)) (jget layer))
                    when sceneIndex $ do
                        jpure ((jget (this).base.instanceFilters)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \node -> javaIteration (pure ()) $ do
                            Control.Monad.void (GDInstanceSelection.restrict ((jio (GDInstructionState.picks ((jget (this).base.state)) (jget node)))) (jget (this).base.selection))
        readIORef (this).behaviorAction >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N224180 <- (HashMap.get ((jget (this).behaviorExpressions)) (jget (this).type_))
            action <- jpure ((javaCast hoisted_N224180 :: GDExtensionExpression.GDExtensionExpression))
            forM_ [0 .. (jio (ArrayList.size ((jget (this).base.selection)))) - 1] $ \i -> javaIteration (pure ()) $ do
                jset (this).base.selected (i)
                hoisted_N224321 <- (ArrayList.get ((jget (this).base.selection)) i)
                Control.Monad.void (GDExtensionExpression.applyTo action this (javaCast hoisted_N224321 :: GDGameLayer.GDGameLayer) (jget (this).healthDefaults))
            javaReturn (True :: Bool)
        readIORef (this).pairSelection >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn =<< (GDInstruction.selectPair this)
        when (((jget (this).resultNode) >= 0) && ((((jget (this).type_) == "Physics2::Collision") || ((jget (this).type_) == "Physics2::CollisionStarted")))) $ do
            javaReturn =<< (GDInstruction.selectPhysicsPairs this)
        when ((((jget (this).type_) == "NoneCollide") || ((jget (this).type_) == "AllCollide")) || ((((jget (this).type_) == "CollisionNP") && ((jget (this).resultNode) >= 0)))) $ do
            javaReturn =<< (GDInstruction.collisionSelection this picked)
        when ((jget (this).type_) == "CollisionNP") $ do
            javaReturn =<< (GDInstruction.colliding this picked)
        when (((jget (this).type_) == "RaycastToPosition") || ((jget (this).type_) == "Raycast")) $ do
            readIORef (this).resultNode >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                Control.Monad.void (GDInstanceSelection.reset ((jio (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode)))))
            javaReturn =<< (GDInstruction.raycast this picked)
        when (((((jget (this).resultNode) >= 0) || ((jget (this).type_) == "PickRandomInstance")) || ((jget (this).type_) == "AjoutHasard")) || ((jget (this).type_) == "EstTourne")) $ do
            matches <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode))
            Control.Monad.void (GDInstanceSelection.reset matches)
            when (((jget (this).type_) == "PickRandomInstance") || ((jget (this).type_) == "AjoutHasard")) $ do
                chosen <- (GDInstanceSelection.choose matches (jget (this).base.selection) (jget ((jget (this).base.state)).instanceRandom))
                when (chosen && (Prelude.not (jget (this).inverted))) $ do
                    Control.Monad.void (GDInstanceSelection.restrict matches (jget (this).base.selection))
                    hoisted_N225690 <- (ArrayList.get ((jget (this).base.selection)) 0)
                    Control.Monad.void (GDInstruction.pick this picked (javaCast hoisted_N225690 :: GDGameLayer.GDGameLayer))
                javaReturn (((jget (this).inverted) /= chosen) :: Bool)
            when ((jget (this).type_) == "EstTourne") $ do
                targets <- (ArrayList.new_)
                hoisted_N225892 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N225892) targets)
                hoisted_N225951 <- jpure ((jget (this).base.selection))
                hoisted_N225979 <- (GDInstruction.n this 2)
                javaReturn =<< (GDInstanceSelection.facing matches hoisted_N225951 targets (hoisted_N225979) (jget (this).inverted))
            found <- newIORef =<< jpure (False :: Bool)
            jset (this).base.selected (0)
            fix $ \loop -> pure () >>= \() -> when ((jget (this).base.selected) < (jio (ArrayList.size ((jget (this).base.selection))))) $ javaIteration (do { jset (this).base.selected (jint ((jget (this).base.selected) + 1)); loop }) $ do
                hoisted_N226081 <- (ArrayList.get ((jget (this).base.selection)) (jget (this).base.selected))
                layer <- newIORef =<< jpure ((javaCast hoisted_N226081 :: GDGameLayer.GDGameLayer))
                Control.Monad.void (GDInstanceSelection.consider matches (jget layer))
                when ((Prelude.not (jio (GDGameLayer.isDestroyed ((jget layer))))) && ((jget (this).inverted) /= (jio (GDInstruction.test this (jget layer))))) $ do
                    Control.Monad.void (GDInstanceSelection.include matches (jget layer))
                    readIORef found >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        when ("CollisionPoint" == (jget (this).type_)) $ do
                            Control.Monad.void (GDInstruction.pick this picked (jget layer))
                        Control.Monad.void (GDInstruction.pick this (jget (this).createSource) (jget layer))
                    jset found (True)
            javaReturn ((jget found) :: Bool)
        when ((jget (this).type_) == "PickNearest") $ do
            hoisted_N226670 <- jpure ((jget (this).base.state))
            Control.Monad.void (HashMap.remove ((jget (hoisted_N226670).nearestByNode)) ((jget (this).base.nearestNode)))
            (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (False :: Bool)
            x <- (GDInstruction.n this 1)
            y <- (GDInstruction.n this 2)
            hoisted_N226880 <- (ArrayList.get ((jget (this).base.selection)) 0)
            nearest <- newIORef =<< jpure ((javaCast hoisted_N226880 :: GDGameLayer.GDGameLayer))
            hoisted_N226973 <- (GDObject.centerX ((jget ((jget nearest)).gdObject)))
            hoisted_N227025 <- (GDObject.centerY ((jget ((jget nearest)).gdObject)))
            best <- newIORef =<< jpure ((jhypot (((Prelude.fromIntegral hoisted_N226973)) - x) (((Prelude.fromIntegral hoisted_N227025)) - y)) :: Double)
            jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
                hoisted_N227135 <- (GDObject.centerX ((jget ((jget candidate)).gdObject)))
                hoisted_N227187 <- (GDObject.centerY ((jget ((jget candidate)).gdObject)))
                distance <- jpure ((jhypot (((Prelude.fromIntegral hoisted_N227135)) - x) (((Prelude.fromIntegral hoisted_N227187)) - y)))
                when (if (jget (this).inverted) then (distance > (jget best)) else (distance < (jget best))) $ do
                    jset nearest ((jget candidate))
                    jset best (distance)
            Control.Monad.void (GDInstruction.pick this picked (jget nearest))
            readIORef (this).base.nearestNode >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                hoisted_N227528 <- jpure ((jget (this).base.state))
                Control.Monad.void (HashMap.put ((jget (hoisted_N227528).nearestByNode)) ((jget (this).base.nearestNode)) (jget nearest))
            javaReturn (True :: Bool)
        when (((jget (this).base.nearestNode) >= 0) && (jio (ArrayList.contains ((jget (this).base.selection)) (javaCast (jio (HashMap.get ((jget ((jget (this).base.state)).nearestByNode)) ((jget (this).base.nearestNode)))) :: GDGameLayer.GDGameLayer)))) $ do
            Control.Monad.void (ArrayList.clear ((jget (this).base.selection)))
            hoisted_N227821 <- jpure ((jget (this).base.state))
            hoisted_N227802 <- (HashMap.get ((jget (hoisted_N227821).nearestByNode)) ((jget (this).base.nearestNode)))
            Control.Monad.void (ArrayList.add ((jget (this).base.selection)) (javaCast hoisted_N227802 :: GDGameLayer.GDGameLayer))
        when ((jget (this).type_) == "PickedInstancesCount") $ do
            hoisted_N227929 <- jpure ((jget (this).inverted))
            hoisted_N227961 <- (GDInstructionOperands.pickedCount this name (jget (this).base.selection))
            hoisted_N227944 <- (GDInstruction.matches this (Prelude.fromIntegral hoisted_N227961) 1)
            javaReturn ((hoisted_N227929 /= hoisted_N227944) :: Bool)
        action <- jpure (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((Data.List.isPrefixOf "LevelSelector::LevelSelector::" (jget (this).type_)) && (Prelude.not (Data.List.isSuffixOf "::IsAnyLevelChosen" (jget (this).type_))))) || ((jget (this).orbitDefaults) /= GDInstruction.nO_ORBIT)) || ((jget (this).type_) == "ObjectStack::ObjectStack::AddOnTop")) || ((jget (this).type_) == "ObjectStack::ObjectStack::Remove")) || ((jget (this).type_) == "ObjectStack::ObjectStack::Clear")) || (Data.List.isPrefixOf "Recolorizer::" (jget (this).type_))) || ((jget (this).type_) == "PlayingCard::PlayingCard::SetCardId")) || ((jget (this).type_) == "GamepadTester::GamepadTester::SetPlayerId")) || ((jget (this).type_) == "CancellableDraggable::CancellableDraggable::CancelLastDragging")) || ((jget (this).type_) == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) || ((jget (this).type_) == "Sticker::Sticker::Unstick")) || ((jget (this).type_) == "ObjectStack::ObjectStack::MoveInto")) || ((jget (this).type_) == "ObjectStack::ObjectStack::Shuffle")) || ((jget (this).type_) == "ThreeDFlip::ThreeDFlip::Flip")) || ((jget (this).type_) == "Territory::Territory::Initialize")) || ((jget (this).type_) == "PathPainter::PathPainter::Abort")) || ((jget (this).type_) == "PathPainter::PathPainter::Reset")) || ((jget (this).type_) == "PathPainter::PathPainter::DrawPathOnField")) || ((jget (this).type_) == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) || (((Data.List.isPrefixOf "Turret::Turret::" (jget (this).type_)) && (Prelude.not ((jget (this).type_) == "Turret::Turret::IsMoving"))))) || ((jget (this).type_) == "ThreeDFlip::ThreeDFlip::FlipToSecond")) || (((Data.List.isPrefixOf "Flash::Flash" (jget (this).type_)) && (Prelude.not (Data.List.isSuffixOf "::IsFlashing" (jget (this).type_)))))) || ((jget (this).type_) == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) || (Data.List.isPrefixOf "VideoAction::" (jget (this).type_))) || ((jget (this).type_) == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) || ((jget (this).type_) == "ObjectSpawner::ObjectSpawner::SpawnObject")) || (((((Data.List.isPrefixOf "MarchingSquares::MarchingSquaresBehavior::" (jget (this).type_)) && (Prelude.not (Data.List.isSuffixOf "::ContainsPoint" (jget (this).type_)))) && (Prelude.not (Data.List.isSuffixOf "::CheckFieldValue" (jget (this).type_)))) && (Prelude.not (Data.List.isSuffixOf "::CheckFillOutside" (jget (this).type_)))))) || (Data.List.isPrefixOf "PrimitiveDrawing::" (jget (this).type_))) || (((Data.List.isPrefixOf "Physics2::Add" (jget (this).type_)) && (Data.List.isInfixOf "Joint" (jget (this).type_))))) || ((jget (this).type_) == "Physics2::SetFixedRotation")) || ((jget (this).type_) == "Physics2::SetDynamic")) || ((jget (this).type_) == "Physics2::ApplyImpulse")) || ((jget (this).type_) == "Physics2::ApplyForceTowardPosition")) || ((jget (this).type_) == "Physics2::SetStatic")) || ((jget (this).type_) == "Physics2::LinearVelocityX")) || ((jget (this).type_) == "Physics2::LinearVelocityY")) || ((jget (this).type_) == "Physics2::LinearVelocityAngle")) || ((jget (this).type_) == "Physics2::LinearDamping")) || ((jget (this).type_) == "Physics2::ApplyForce")) || ((jget (this).type_) == "Physics2::ApplyImpulseTowardPosition")) || ((jget (this).type_) == "Physics2::ApplyPolarImpulse")) || ((jget (this).type_) == "Physics2::ApplyPolarForce")) || ((jget (this).type_) == "Physics2::ApplyTorque")) || ((jget (this).type_) == "ModVarObjet")) || ((jget (this).type_) == "OpacityCapability::OpacityBehavior::SetValue")) || ((jget (this).type_) == "Player::PlayerBehavior::PutBomb")) || ((jget (this).type_) == "Player::PlayerBehavior::AllowToWalkOnBomb")) || ((jget (this).type_) == "Player::PlayerBehavior::SeparateFromBomb")) || ((jget (this).type_) == "PauseObjectTimer")) || ((jget (this).type_) == "UnPauseObjectTimer")) || ((jget (this).type_) == "RemoveObjectTimer")) || ((jget (this).type_) == "Delete")) || ((jget (this).type_) == "ResetObjectTimer")) || ((jget (this).type_) == "SetNumberObjectVariable")) || ((jget (this).type_) == "Tween::TweenBehavior::AddObjectPositionTween2")) || ((jget (this).type_) == "Tween::TweenBehavior::AddObjectOpacityTween2")) || ((jget (this).type_) == "Tween::AddObjectOpacityTween")) || ((jget (this).type_) == "Tween::AddObjectScaleTween")) || ((jget (this).type_) == "Tween::AddObjectAngleTween")) || ((jget (this).type_) == "Tween::AddObjectPositionTween")) || ((jget (this).type_) == "Tween::AddObjectPositionXTween")) || ((jget (this).type_) == "Tween::AddObjectPositionYTween")) || ((jget (this).type_) == "Tween::TweenBehavior::AddObjectPositionXTween2")) || ((jget (this).type_) == "Tween::TweenBehavior::AddObjectPositionYTween2")) || ((jget (this).type_) == "Tween::TweenBehavior::AddObjectScaleTween2")) || ((jget (this).type_) == "SetCenter")) || ((jget (this).type_) == "SetCenterX")) || ((jget (this).type_) == "SetCenterY")) || ((jget (this).type_) == "FlippableCapability::FlippableBehavior::FlipY")) || ((jget (this).type_) == "FlippableCapability::FlippableBehavior::FlipX")) || ((jget (this).type_) == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) || ((jget (this).type_) == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) || ((jget (this).type_) == "ActivateBehavior")) || (Data.List.isPrefixOf "TopDownMovementBehavior::Simulate" (jget (this).type_))) || ((jget (this).type_) == "AdvancedJump::HorizontalDash::SimulateDashKey")) || ((jget (this).type_) == "AdvancedJump::DiveDash::SimulateDiveKey")) || (Data.List.isPrefixOf "HedgehogPlatformer::HedgehogCharacter::Simulate" (jget (this).type_))) || ((jget (this).type_) == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) || ((jget (this).type_) == "PlatformBehavior::SimulateLeftKey")) || ((jget (this).type_) == "PlatformBehavior::SimulateRightKey")) || ((jget (this).type_) == "PlatformBehavior::SimulateJumpKey")) || ((jget (this).type_) == "PlatformBehavior::SimulateUpKey")) || ((jget (this).type_) == "PlatformBehavior::SimulateDownKey")) || ((jget (this).type_) == "PlatformBehavior::SimulateLadderKey")) || ((jget (this).type_) == "TextContainerCapability::TextContainerBehavior::SetValue")) || ((jget (this).type_) == "TextInput::TextInputObject::SetText")) || ((jget (this).type_) == "TextInput::TextInputObject::Focus")) || ((jget (this).type_) == "TextObject::String")) || ((jget (this).type_) == "EnableEffect")) || ((jget (this).type_) == "SetEffectStringParameter")) || ((jget (this).type_) == "SetEffectDoubleParameter")) || ((jget (this).type_) == "SnapToGrid::SnapObjectToVirtualGrid")) || ((jget (this).type_) == "SetStringObjectVariable")) || ((jget (this).type_) == "SetBooleanObjectVariable")) || ((jget (this).type_) == "SetObjectVariableAsBoolean")) || ((jget (this).type_) == "Sticker::Sticker::Stick")) || ((jget (this).type_) == "ToggleObjectVariableAsBoolean")) || ((jget (this).type_) == "PushStringToObjectVariable")) || ((jget (this).type_) == "PushNumberToObjectVariable")) || ((jget (this).type_) == "ObjectVariableRemoveAt")) || ((jget (this).type_) == "PlatformBehavior::SetCanJump")) || ((jget (this).type_) == "PlatformBehavior::JumpSpeed")) || ((jget (this).type_) == "PlatformBehavior::SimulateControl")) || ((jget (this).type_) == "PlatformBehavior::JumpSustainTime")) || ((jget (this).type_) == "PlatformBehavior::Gravity")) || ((jget (this).type_) == "PlatformBehavior::MaxFallingSpeed")) || ((jget (this).type_) == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) || ((jget (this).type_) == "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) || ((jget (this).type_) == "SetX")) || ((jget (this).type_) == "SetY")) || ((jget (this).type_) == "Show")) || ((jget (this).type_) == "Hide")) || ((jget (this).type_) == "BehaviorRemapper::RemapForPlatformer::SetCustom")) || ((jget (this).type_) == "PauseAnimation")) || ((jget (this).type_) == "PlayAnimation")) || ((jget (this).type_) == "AnimatableCapability::AnimatableBehavior::PauseAnimation")) || ((jget (this).type_) == "AnimatableCapability::AnimatableBehavior::PlayAnimation")) || ((jget (this).type_) == "BBText::SetWrappingWidth")) || ((jget (this).type_) == "BBText::SetColor")) || ((jget (this).type_) == "TextObject::Text::SetFontSize")) || ((jget (this).type_) == "TextObject::Scale")) || ((jget (this).type_) == "TextObject::WrappingWidth")) || ((jget (this).type_) == "ResourceBar::ResourceBar::SetValue")) || ((jget (this).type_) == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) || ((jget (this).type_) == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) || ((jget (this).type_) == "Tween::StopTween")) || ((jget (this).type_) == "Tween::TweenBehavior::AddObjectVariableTween3")) || ((jget (this).type_) == "Tween::TweenBehavior::AddObjectOpacityTween3")) || (((Data.List.isPrefixOf "AbilityBar::AbilityBar::" (jget (this).type_)) && (Prelude.not (Data.List.isSuffixOf "::WasTriggered" (jget (this).type_)))))) || ((jget (this).type_) == "ScoreCounter::ScoreCounter::SetScore")) || ((jget (this).type_) == "PanelSpriteButton::PanelSpriteButton::SetLabelText")) || ((jget (this).type_) == "PanelSpriteButton::PanelSpriteButton::SetOpacity")) || ((jget (this).type_) == "PanelSpriteButton::PanelSpriteButton::Activate")) || ((jget (this).type_) == "TopDownMovementBehavior::MaxSpeed")) || ((jget (this).type_) == "TopDownMovementBehavior::Deceleration")) || (Data.List.isPrefixOf "TileMap::Set" (jget (this).type_))) || ((jget (this).type_) == "TopDownMovementBehavior::IgnoreDefaultControls")) || ((jget (this).type_) == "ChangeLayer")) || ((jget (this).type_) == "ChangeScaleWidth")) || ((jget (this).type_) == "ChangeScaleHeight")) || ((jget (this).type_) == "SetXY")) || ((jget (this).type_) == "MettreXY")) || ((jget (this).type_) == "MettreX")) || ((jget (this).type_) == "MettreY")) || ((jget (this).type_) == "Health::Health::Hit")) || ((jget (this).type_) == "Health::Health::SetHealth")) || ((jget (this).type_) == "MagneticEffect::MagneticEffect::Attraction")) || ((jget (this).type_) == "MagneticEffect::MagneticEffect::StopAttraction")) || (((Data.List.isPrefixOf "RectangleMovement::RectangleMovement::" (jget (this).type_)) && (Prelude.not (Data.List.isInfixOf "::Is" (jget (this).type_)))))) || ((jget (this).type_) == "CurvedMovement::SpeedPathMovement::SetPath")) || ((jget (this).type_) == "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) || ((jget (this).type_) == "CurvedMovement::SpeedPathMovement::AccelarateAt")) || ((jget (this).type_) == "AddForceVers")) || ((jget (this).type_) == "AddForceTowardObject")) || ((jget (this).type_) == "PutAroundPosition")) || ((jget (this).type_) == "PutAroundObject")) || ((jget (this).type_) == "AddForceAL")) || ((jget (this).type_) == "AddForceXY")) || ((jget (this).type_) == "ChangeScale")) || ((jget (this).type_) == "ChangePlan")) || ((jget (this).type_) == "SetZOrder")) || ((jget (this).type_) == "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) || ((jget (this).type_) == "SpineObject::SpineObject::SetAnimation")) || ((jget (this).type_) == "ChangeAnimationSpeedScale")) || ((jget (this).type_) == "PlatformBehavior::MaxSpeed")) || ((jget (this).type_) == "FlipX")) || ((jget (this).type_) == "AnimatableCapability::AnimatableBehavior::SetName")) || (Data.List.isPrefixOf "Bounce::Bounce::BounceOff" (jget (this).type_))) || ((jget (this).type_) == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) || ((jget (this).type_) == "DraggablePhysics::DraggablePhysics::SetMaxForce")) || ((jget (this).type_) == "DraggablePhysics::DraggablePhysics::SetMouseButton")) || ((jget (this).type_) == "DraggablePhysics::DraggablePhysics::SetFrequency")) || ((jget (this).type_) == "DraggablePhysics::DraggablePhysics::SetDamping")) || ((jget (this).type_) == "DraggablePhysics::DraggablePhysics::ReleaseDrag")) || ((jget (this).type_) == "PanelSpriteSlider::PanelSpriteSlider::SetValue")) || ((jget (this).type_) == "PanelSpriteSlider::PanelSpriteSlider::Activate")) || ((jget (this).type_) == "ScalableCapability::ScalableBehavior::SetX")) || ((jget (this).type_) == "ScalableCapability::ScalableBehavior::SetY")) || ((jget (this).type_) == "ResizableCapability::ResizableBehavior::SetWidth")) || ((jget (this).type_) == "ResizableCapability::ResizableBehavior::SetHeight")) || ((jget (this).type_) == "FaceForward::FaceForward::SetRotationSpeed")) || ((jget (this).type_) == "Checkbox::Checkbox::SetChecked")) || ((jget (this).type_) == "DraggableSliderControl::DraggableSliderControl::SetValue")) || ((jget (this).type_) == "DraggableSliderControl::DraggableSliderControl::SetValueMax")) || ((jget (this).type_) == "BitmapText::SetTint")) || ((jget (this).type_) == "BitmapText::BitmapTextObject::SetText")) || ((jget (this).type_) == "BitmapText::BitmapTextObject::SetOpacity")) || ((jget (this).type_) == "ScalableCapability::ScalableBehavior::SetValue")) || ((jget (this).type_) == "ChangeColor")) || ((jget (this).type_) == "Opacity")) || ((jget (this).type_) == "Rotate")) || ((jget (this).type_) == "RotateTowardPosition")) || ((jget (this).type_) == "TourneVersPos")) || ((jget (this).type_) == "TourneVers")) || ((jget (this).type_) == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) || ((jget (this).type_) == "RotateTowardAngle")) || ((jget (this).type_) == "TiledUnitsBar::TiledUnitsBar::SetValue")) || ((jget (this).type_) == "TiledSpriteObject::Width")) || ((jget (this).type_) == "TiledSpriteObject::SetOpacity")) || ((jget (this).type_) == "TiledSpriteObject::XOffset")) || ((jget (this).type_) == "TiledSpriteObject::YOffset")) || ((jget (this).type_) == "SeparateFromObjects")) || ((jget (this).type_) == "AddForceTowardPosition")) || ((jget (this).type_) == "PathfindingBehavior::MaxSpeed")) || ((jget (this).type_) == "PathfindingBehavior::SetDestination")) || ((jget (this).type_) == "NavMeshPathfinding::MoveTo")) || ((jget (this).type_) == "CharacterMovement::ChooseAnimationDirection")) || ((jget (this).type_) == "DrawPathfinding::DrawPathfinding::DrawPathfinding")) || ((jget (this).type_) == "SetAngle")) || ((jget (this).type_) == "ChangeDirection")) || ((jget (this).type_) == "Arreter")) || ((jget (this).type_) == "ClearForces")) || ((jget (this).type_) == "ChangeSprite")) || ((jget (this).type_) == "ChangeAnimation")) || ((jget (this).type_) == "SetAnimationName")) || ((jget (this).type_) == "AnimatableCapability::AnimatableBehavior::SetIndex")))
        end <- (ArrayList.size ((jget (this).base.selection)))
        jset (this).base.selected (0)
        fix $ \loop -> pure () >>= \() -> when ((jget (this).base.selected) < end) $ javaIteration (do { jset (this).base.selected (jint ((jget (this).base.selected) + 1)); loop }) $ do
            hoisted_N237213 <- (ArrayList.get ((jget (this).base.selection)) (jget (this).base.selected))
            layer <- newIORef =<< jpure ((javaCast hoisted_N237213 :: GDGameLayer.GDGameLayer))
            if action then do
                when ((Prelude.not (Prelude.null (jget (this).buttonFilter))) && ((jget (this).buttonInverted) == (jio (GDInstruction.buttonMatches this (jget layer) (jget (this).buttonFilter))))) $ do
                    throwIO JavaContinue
                when (((jio (GDInstruction.matchesNumbers this (jget ((jget layer)).gdObject))) && (jio (GDInstruction.matchesStrings this (jget ((jget layer)).gdObject)))) && (jio (GDInstruction.matchesCaptions this (jget layer)))) $ do
                    Control.Monad.void (GDInstruction.change this (jget layer))
            else readIORef (this).pointerFilter >>= \javaGuardValue_ -> if (javaGuardValue_ && (Prelude.not (jio (GDInstructionState.overPointer ((jget (this).base.state)) (jget layer) (jio (GDUtil.mouseX_j0 ((jget (this).base.util)))) (jio (GDUtil.mouseY_j0 ((jget (this).base.util)))))))) then do
                throwIO JavaContinue
            else readIORef (this).inverted >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jio (GDInstruction.test this (jget layer)))) $ do
                Control.Monad.void (GDInstruction.pick this picked (jget layer))
                javaReturn (True :: Bool)
        jpure (action)


-- throws Exception
test :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
test object_ a1 = jmethod object_ "test" (\() -> (test_impl (javaCast object_ :: GDInstruction))) () a1

test_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
test_super object_ a1 = (test_impl (javaCast object_ :: GDInstruction)) a1

test_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> IO (Bool)
test_impl this layer = do
    javaCatchReturn $ do
        when ("GamepadTester::GamepadTester::PlayerId" == (jget (this).type_)) $ do
            hoisted_N238073 <- jpure ((jlength (jget (layer).gamepadTester)))
            javaReturn (((hoisted_N238073 > 0) && (jio (GDInstruction.matches this (Prelude.fromIntegral (jget ((jindex ((jget (layer).gamepadTester)) (0))).player)) 1))) :: Bool)
        when ("ResizableCapability::ResizableBehavior::Width" == (jget (this).type_)) $ do
            hoisted_N238254 <- jpure ((jget (layer).strokeSurface))
            javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral (if (hoisted_N238254 == GDStrokeSurface.eMPTY) then (jget ((jget (layer).gdObject)).width) else (jio (GDStrokeSurface.width ((jget (layer).strokeSurface)))))) 2)
        when ("ResizableCapability::ResizableBehavior::Height" == (jget (this).type_)) $ do
            hoisted_N238441 <- jpure ((jget (layer).strokeSurface))
            javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral (if (hoisted_N238441 == GDStrokeSurface.eMPTY) then (jget ((jget (layer).gdObject)).height) else (jio (GDStrokeSurface.height ((jget (layer).strokeSurface)))))) 2)
        when (Data.List.isPrefixOf "PathPainter::PathPainter::" (jget (this).type_)) $ do
            (WeakHashMap.containsKey ((jget ((jget (this).base.state)).fieldPaths)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn (False :: Bool)
            hoisted_N238694 <- (WeakHashMap.get ((jget ((jget (this).base.state)).fieldPaths)) layer)
            path <- jpure ((javaCast hoisted_N238694 :: GDFieldPath.GDFieldPath))
            x <- (GDInstructionOperands.number this "CursorX()")
            y <- (GDInstructionOperands.number this "CursorY()")
            (GDFieldPath.step path (jio (GDInstructionState.frameIndex ((jget (this).base.state)))) (jio (GDInstructionState.pointerDown_j1 ((jget (this).base.state)) "Left")) (x) (y)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDFieldPath.display path layer (x) (y))
            when (Data.List.isSuffixOf "::HasIntersectionWithBall" (jget (this).type_)) $ do
                fields <- (ArrayList.new_)
                hoisted_N239179 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N239179) fields)
                jpure (fields) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \field -> javaIteration (pure ()) $ do
                    when ((Prelude.not (jio (GDGameLayer.isDestroyed ((jget field))))) && (jio (GDFieldPath.intersects path (jget ((jget field)).field) (x) (y)))) $ do
                        javaReturn (True :: Bool)
                javaReturn (False :: Bool)
            javaReturn =<< (GDFieldPath.condition path (jget (this).type_))
        anyType <- jpure ((jget (layer).gdObject))
        when (Data.List.isPrefixOf "PlayingCard::PlayingCard::Check" (jget (this).type_)) $ do
            hoisted_N239570 <- jpure ((jget (this).type_))
            hoisted_N239586 <- (GDInstruction.p this 1)
            hoisted_N239609 <- (GDInstruction.p this 2)
            javaReturn =<< (GDInstructionOperands.checkCard this layer hoisted_N239570 (hoisted_N239586) (hoisted_N239609))
        when ("ObjectStack::ObjectStack::CheckHeight" == (jget (this).type_)) $ do
            hoisted_N239692 <- (ArrayList.size ((jio (GDInstructionState.stack ((jget (this).base.state)) layer))))
            hoisted_N239743 <- (GDInstruction.n this 2)
            javaReturn ((((Prelude.fromIntegral hoisted_N239692)) == hoisted_N239743) :: Bool)
        when ("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" == (jget (this).type_)) $ do
            hoisted_N239846 <- (GDInstruction.n this 2)
            hoisted_N239868 <- (GDInstruction.n this 3)
            javaReturn =<< (GDMarchingField.contains ((jget (layer).field)) (hoisted_N239846) (hoisted_N239868))
        when ("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" == (jget (this).type_)) $ do
            hoisted_N239977 <- (GDInstruction.n this 2)
            hoisted_N239999 <- (GDInstruction.n this 3)
            hoisted_N239946 <- (GDMarchingField.valueAt ((jget (layer).field)) (hoisted_N239977) (hoisted_N239999))
            hoisted_N240023 <- (GDInstruction.n this 4)
            javaReturn ((hoisted_N239946 > hoisted_N240023) :: Bool)
        when ("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" == (jget (this).type_)) $ do
            hoisted_N240100 <- (GDMarchingField.fillOutside ((jget (layer).field)))
            hoisted_N240130 <- (GDInstruction.copySetting this 2)
            javaReturn ((hoisted_N240100 == hoisted_N240130) :: Bool)
        when ("ToggleSwitch::ToggleSwitch::IsChecked" == (jget (this).type_)) $ do
            javaReturn =<< (GDViewControl.checked ((jio (GDGameLayer.control layer))))
        when ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" == (jget (this).type_)) $ do
            hoisted_N240316 <- (GDInstructionState.checked ((jget (this).base.state)) layer)
            javaReturn =<< (GDInstructionState.justSwitched ((jget (this).base.state)) layer (hoisted_N240316))
        when ("PanelSpriteButton::PanelSpriteButton::IsActivated" == (jget (this).type_)) $ do
            javaReturn =<< (GDInstructionState.enabled ((jget (this).base.state)) layer "ButtonFSM")
        when ((((Data.List.isPrefixOf "ButtonStates::ButtonFSM::" (jget (this).type_)) || (Data.List.isPrefixOf "PanelSpriteButton::PanelSpriteButton::" (jget (this).type_)))) && ((((((Data.List.isSuffixOf "::IsIdle" (jget (this).type_)) || (Data.List.isSuffixOf "::IsClicked" (jget (this).type_))) || (Data.List.isSuffixOf "::IsPressed" (jget (this).type_))) || (Data.List.isSuffixOf "::IsPressedOutside" (jget (this).type_))) || (Data.List.isSuffixOf "::IsHovered" (jget (this).type_))))) $ do
            buttonBehavior <- jpure ((if (Data.List.isPrefixOf "PanelSpriteButton::" (jget (this).type_)) then "ButtonFSM" else (jio (GDInstruction.p this 1))))
            hoisted_N240856 <- (GDInstructionState.enabled ((jget (this).base.state)) layer buttonBehavior)
            javaReturn ((hoisted_N240856 && (jio (GDInstruction.buttonMatches this layer (jget (this).type_)))) :: Bool)
        when ((jget (this).type_) == "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned") $ do
            hoisted_N241006 <- (GDInstructionState.spawner ((jget (this).base.state)) layer)
            javaReturn ((jget (hoisted_N241006).spawned) :: Bool)
        when ("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" == (jget (this).type_)) $ do
            javaReturn =<< (GDInstructionState.checked ((jget (this).base.state)) layer)
        when ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == (jget (this).type_)) $ do
            javaReturn =<< (GDInstructionState.justSwitched ((jget (this).base.state)) layer True)
        when ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == (jget (this).type_)) $ do
            javaReturn =<< (GDInstructionState.justSwitched ((jget (this).base.state)) layer False)
        when ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == (jget (this).type_)) $ do
            hoisted_N241371 <- (GDGameLayer.isVisible layer)
            javaReturn ((hoisted_N241371 && (jio (GDInstructionState.hovered ((jget (this).base.state)) layer (jio (GDUtil.mouseX_j0 ((jget (this).base.util)))) (jio (GDUtil.mouseY_j0 ((jget (this).base.util))))))) :: Bool)
        when ("DraggablePhysics::DraggablePhysics::IsBeingDragged" == (jget (this).type_)) $ do
            javaReturn =<< (GDPhysicsWorld.dragging ((jio (GDInstructionState.physics ((jget (this).base.state))))) layer)
        when (("MultitouchJoystick::MultitouchJoystick::IsPressed" == (jget (this).type_)) || ("MultitouchJoystick::MultitouchButton::IsPressed" == (jget (this).type_))) $ do
            javaReturn =<< (GDInstructionState.pressing ((jget (this).base.state)) layer)
        when ("MultitouchJoystick::MultitouchButton::IsReleased" == (jget (this).type_)) $ do
            javaReturn =<< (GDInstructionState.clicked ((jget (this).base.state)) layer)
        when ("ObjectStack::ObjectStack::Height" == (jget (this).type_)) $ do
            hoisted_N241856 <- (ArrayList.size ((jio (GDInstructionState.stack ((jget (this).base.state)) layer))))
            javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral hoisted_N241856) 2)
        when ("ObjectStack::ObjectStack::IsEmpty" == (jget (this).type_)) $ do
            javaReturn =<< (ArrayList.isEmpty ((jio (GDInstructionState.stack ((jget (this).base.state)) layer))))
        when (((("ObjectStack::Contains" == (jget (this).type_)) || ("ObjectStack::ContainsAt" == (jget (this).type_))) || ("ObjectStack::HasOnTop" == (jget (this).type_))) || ("ObjectStack::ContainsBetween" == (jget (this).type_))) $ do
            owners <- (ArrayList.new_)
            hoisted_N242255 <- (GDInstruction.p this 1)
            Control.Monad.void (GDInstructionOperands.collect this (hoisted_N242255) owners)
            Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).base.context)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \candidate -> javaIteration (pure ()) $ do
                when (((jget candidate) /= javaNull) && (jio (ArrayList.contains owners (jget candidate)))) $ do
                    Control.Monad.void (ArrayList.clear owners)
                    Control.Monad.void (ArrayList.add owners (jget candidate))
                    throwIO JavaBreak
            interval <- jpure (((jget (this).type_) == "ObjectStack::ContainsBetween"))
            at <- jpure (((jget (this).type_) == "ObjectStack::ContainsAt"))
            low <- jpure ((if (interval || at) then (jd2i (jio (GDInstruction.n this 4))) else 0))
            high <- jpure ((if interval then (jd2i (jio (GDInstruction.n this 5))) else (if at then low else (2147483647 :: Int))))
            jpure (owners) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \owner -> javaIteration (pure ()) $ do
                stack <- (GDInstructionState.stack ((jget (this).base.state)) (jget owner))
                position <- (ArrayList.indexOf stack layer)
                when (position < 0) $ do
                    throwIO JavaContinue
                if ((jget (this).type_) == "ObjectStack::HasOnTop") then do
                    when (position == (jint ((jio (ArrayList.size stack)) - 1))) $ do
                        javaReturn (True :: Bool)
                else when ((position >= low) && (position <= high)) $ do
                    javaReturn (True :: Bool)
            javaReturn (False :: Bool)
        when ("ThreeDFlip::ThreeDFlip::IsFlipped" == (jget (this).type_)) $ do
            javaReturn =<< (GDInstructionState.flipped ((jget (this).base.state)) layer)
        when ("AdvancedJump::AdvancedJump::CanCoyoteJump" == (jget (this).type_)) $ do
            javaReturn =<< (GDPlatformMotion.canCoyoteJump ((jget ((jget (this).base.state)).platforms)) layer)
        when ("AbilityBar::AbilityBar::WasTriggered" == (jget (this).type_)) $ do
            hoisted_N243508 <- (GDInstruction.s this 1)
            javaReturn =<< (GDAbilityBar.triggered ((jget (layer).abilities)) (hoisted_N243508))
        when ("ScoreCounter::ScoreCounter::Score" == (jget (this).type_)) $ do
            hoisted_N243599 <- (GDGameLayer.score layer)
            javaReturn =<< (GDInstruction.matches this (hoisted_N243599) 1)
        when ((jget (this).type_) == "Swipe::Swipe::IsDone") $ do
            gesture <- jpure ((jget ((jget (this).base.state)).objectSwipe))
            jset (gesture).enabled (True)
            hoisted_N243794 <- jpure ((jget (gesture).endFrame))
            hoisted_N243813 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
            javaReturn ((((hoisted_N243794 == hoisted_N243813) && (((Prelude.fromIntegral ((jget (gesture).end) - (jget (gesture).start)))) <= ((jget (this).swipeSeconds) * ((1000 :: Double))))) && ((jio (Swipe.measure gesture "Length")) >= (jget (this).swipeDistance))) :: Bool)
        when (("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" == (jget (this).type_)) && (jio (GDInstructionState.hasViewControl ((jget (this).base.state)) layer))) $ do
            javaReturn =<< (GDInstructionState.draggingControl ((jget (this).base.state)) layer)
        when (Data.List.isPrefixOf "RectangleMovement::RectangleMovement::Is" (jget (this).type_)) $ do
            javaReturn =<< (GDRectanglePath.matches ((jget (layer).rectanglePath)) (Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) ':') + 1)) (jget (this).type_)))
        when ((Data.List.isPrefixOf "Flash::Flash" (jget (this).type_)) && (Data.List.isSuffixOf "::IsFlashing" (jget (this).type_))) $ do
            kind <- jpure ((Prelude.take (((jstringLastIndexOf (jget (this).type_) "::")) - (7)) (Prelude.drop (7) (jget (this).type_))))
            hoisted_N244501 <- (GDInstruction.p this 1)
            javaReturn =<< (GDFlash.running ((jio (GDInstructionState.flash ((jget (this).base.state)) layer (hoisted_N244501) kind (0.1)))))
        when ((jget (this).type_) == "CurvedMovement::SpeedPathMovement::Speed") $ do
            hoisted_N244608 <- (GDCurvePath.speed ((jget ((jget (this).base.state)).curves)) layer)
            javaReturn =<< (GDInstruction.matches this (hoisted_N244608) 2)
        when ((jget (this).type_) == "Player::PlayerBehavior::CanPutBomb") $ do
            javaReturn =<< (GDInstruction.canPutBomb this layer)
        (HashMap.containsKey ((jget (this).behaviorExpressions)) (jget (this).type_)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N244819 <- (HashMap.get ((jget (this).behaviorExpressions)) (jget (this).type_))
            node <- jpure ((javaCast hoisted_N244819 :: GDNode.GDNode))
            args <- jpure ((jnewArray ((jint ((jlength (jget (this).parameters)) + 1))) javaNull))
            jsetIndex args (1) ((jtoObject layer))
            assignedValue <- (fmap jtoObject (GDInstruction.p this 1))
            jsetIndex args (2) (assignedValue)
            others <- (ArrayList.new_)
            forM_ [2 .. (jlength (jget (this).parameters)) - 1] $ \p -> javaIteration (pure ()) $ do
                hoisted_N245164 <- (GDInstruction.p this p)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N245164) others)
                hoisted_N245254 <- (ArrayList.isEmpty others)
                jsetIndex args ((jint (p + 1))) ((jtoObject (if hoisted_N245254 then (javaCast (jio (GDInstruction.s this p)) :: JavaObject) else (javaCast (jio (ArrayList.get others 0)) :: JavaObject))))
            Control.Monad.void (GDNode.processExtensionParams node args (jnewArray ((jlength args)) 0 :: JavaArray (Int)) (jnewArray ((jlength args)) 0 :: JavaArray (Int64)) (jnewArray ((jlength args)) 0.0 :: JavaArray (Float)))
            result <- (GDNode.getReturnValue node)
            when ((javaInstanceOf result "String") && ((jlength (jget (this).parameters)) >= 4)) $ do
                hoisted_N245768 <- (GDInstruction.s this 3)
                hoisted_N245796 <- (GDInstruction.p this 2)
                javaReturn =<< (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare ((javaCast result :: String)) (hoisted_N245768)) - 1)) (hoisted_N245796) (0 :: Double))
            when (((javaInstanceOf result "Number") && ((jlength (jget (this).parameters)) >= 4)) && ((((("=" == (jio (GDInstruction.p this 2))) || ("!=" == (jio (GDInstruction.p this 2)))) || (Data.List.isPrefixOf "<" (jio (GDInstruction.p this 2)))) || (Data.List.isPrefixOf ">" (jio (GDInstruction.p this 2)))))) $ do
                hoisted_N246121 <- (Number.doubleValue (((javaCast result :: Number.Number))))
                javaReturn =<< (GDInstruction.matches this (hoisted_N246121) 2)
            javaReturn ((jtoObject (True) == jtoObject (result)) :: Bool)
        stick <- newIORef =<< jpure (javaNull)
        stickX <- newIORef =<< jpure (0.0 :: Double)
        stickY <- newIORef =<< jpure (0.0 :: Double)
        pushed <- newIORef =<< jpure ("")
        distanceTargets <- newIORef =<< jpure (javaNull)
        limit <- newIORef =<< jpure (0.0 :: Double)
        booleanPath <- newIORef =<< jpure ("")
        objectNumber <- newIORef =<< jpure (javaNull)
        value <- newIORef =<< jpure ("")
        effect <- newIORef =<< jpure ("")
        colliders <- newIORef =<< jpure (javaNull)
        vx <- newIORef =<< jpure (0.0 :: Double)
        vy <- newIORef =<< jpure (0.0 :: Double)
        angle <- newIORef =<< jpure (0.0 :: Double)
        (\switchAction_ -> switchAction_ >> javaThrow (JavaException "InternalError" "end of a value method")) $ Control.Exception.handle (\JavaBreak -> pure ()) $ do
            let switchStart_ = (case (jget (this).type_) of { switchValue | switchValue == "Tween::Exists" || switchValue == "Tween::HasFinished" -> 0; switchValue | switchValue == "Tween::IsPlaying" -> 1; switchValue | switchValue == "CompareObjectTimer" -> 2; switchValue | switchValue == "AnimatableCapability::AnimatableBehavior::Index" -> 3; switchValue | switchValue == "OpacityCapability::OpacityBehavior::Value" -> 4; switchValue | switchValue == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way" || switchValue == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way" -> 5; switchValue | switchValue == "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround" -> 6; switchValue | switchValue == "TopDownMovementBehavior::IsMoving" -> 7; switchValue | switchValue == "Distance" -> 8; switchValue | switchValue == "ZOrder" || switchValue == "Plan" -> 9; switchValue | switchValue == "TileMap::TilemapJsonFile" -> 10; switchValue | switchValue == "TileMap::DisplayMode" -> 11; switchValue | switchValue == "TileMap::LayerIndex" -> 12; switchValue | switchValue == "Sprite" -> 13; switchValue | switchValue == "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround" -> 14; switchValue | switchValue == "PathfindingBehavior::Speed" -> 15; switchValue | switchValue == "BehaviorActivated" -> 16; switchValue | switchValue == "CharacterMovement::IsMoving" -> 17; switchValue | switchValue == "NavMeshPathfinding::DestinationReached" -> 18; switchValue | switchValue == "NavMeshPathfinding::PathFound" -> 19; switchValue | switchValue == "Physics2::IsSleeping" -> 20; switchValue | switchValue == "Physics2::JointFirstObject" -> 21; switchValue | switchValue == "PathfindingBehavior::PathFound" -> 22; switchValue | switchValue == "ScalableCapability::ScalableBehavior::X" -> 23; switchValue | switchValue == "ScalableCapability::ScalableBehavior::Y" -> 24; switchValue | switchValue == "ResizableCapability::ResizableBehavior::Width" -> 25; switchValue | switchValue == "ResizableCapability::ResizableBehavior::Height" -> 26; switchValue | switchValue == "ScaleWidth" -> 27; switchValue | switchValue == "BBText::IsWrappingWidth" -> 28; switchValue | switchValue == "Video::ToggleRequested" -> 29; switchValue | switchValue == "Video::WasPlaying" -> 30; switchValue | switchValue == "Video::WasPaused" -> 31; switchValue | switchValue == "Video::Play" -> 32; switchValue | switchValue == "Video::Pause" -> 33; switchValue | switchValue == "Video::Mute" -> 34; switchValue | switchValue == "Video::Loop" -> 35; switchValue | switchValue == "Video::Volume" -> 36; switchValue | switchValue == "Video::CurrentTime" -> 37; switchValue | switchValue == "Opacity" || switchValue == "CompareOpacity" || switchValue == "TextObject::Opacity" -> 38; switchValue | switchValue == "PosX" -> 39; switchValue | switchValue == "PosY" -> 40; switchValue | switchValue == "ObjectVariableChildCount" -> 41; switchValue | switchValue == "BooleanObjectVariable" -> 42; switchValue | switchValue == "ObjectVariableAsBoolean" -> 43; switchValue | switchValue == "TextInput::TextInputObject::IsInputSubmitted" -> 44; switchValue | switchValue == "TextInput::TextInputObject::Focused" -> 45; switchValue | switchValue == "CompareObjectText" || switchValue == "TextInput::TextInputObject::Text" -> 46; switchValue | switchValue == "TextContainerCapability::TextContainerBehavior::Value" -> 47; switchValue | switchValue == "VarObjet" -> 48; switchValue | switchValue == "NumberObjectVariable" -> 49; switchValue | switchValue == "StringObjectVariable" -> 50; switchValue | switchValue == "IsEffectEnabled" -> 51; switchValue | switchValue == "Checkbox::Checkbox::IsChecked" -> 52; switchValue | switchValue == "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged" -> 53; switchValue | switchValue == "LevelSelector::LevelSelector::IsAnyLevelChosen" -> 54; switchValue | switchValue == "TopDownMovementBehavior::XVelocity" -> 55; switchValue | switchValue == "TopDownMovementBehavior::YVelocity" -> 56; switchValue | switchValue == "Visible" -> 57; switchValue | switchValue == "Invisible" -> 58; switchValue | switchValue == "Arret" -> 59; switchValue | switchValue == "Animation" -> 60; switchValue | switchValue == "PlatformBehavior::CanJump" -> 61; switchValue | switchValue == "PlatformBehavior::IsJumping" -> 62; switchValue | switchValue == "Turret::Turret::IsMoving" -> 63; switchValue | switchValue == "PlatformBehavior::IsMoving" -> 64; switchValue | switchValue == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" -> 65; switchValue | switchValue == "PlatformBehavior::IsFalling" -> 66; switchValue | switchValue == "PlatformBehavior::IsOnLadder" -> 67; switchValue | switchValue == "PlatformBehavior::IsOnFloor" -> 68; switchValue | switchValue == "PanelSpriteButton::PanelSpriteButton::IsClicked" || switchValue == "ButtonStates::ButtonFSM::IsClicked" -> 69; switchValue | switchValue == "ObjectTimerPaused" -> 70; switchValue | switchValue == "ObjectTimer" -> 71; switchValue | switchValue == "ButtonStates::ButtonFSM::IsHovered" -> 72; switchValue | switchValue == "PanelSpriteButton::PanelSpriteButton::IsPressed" || switchValue == "ButtonStates::ButtonFSM::IsPressed" -> 73; switchValue | switchValue == "FlippableCapability::FlippableBehavior::FlippedX" -> 74; switchValue | switchValue == "FlippableCapability::FlippableBehavior::FlippedY" -> 75; switchValue | switchValue == "HasNoForces" -> 76; switchValue | switchValue == "DraggableBehavior::Dragged" -> 77; switchValue | switchValue == "CancellableDraggable::CancellableDraggable::DraggingIsCancelled" -> 78; switchValue | switchValue == "DraggableBehavior::Dropped" -> 79; switchValue | switchValue == "Physics2::IsStatic" -> 80; switchValue | switchValue == "Physics2::LinearVelocityLength" -> 81; switchValue | switchValue == "Physics2::CollisionStarted" || switchValue == "Physics2::Collision" -> 82; switchValue | switchValue == "CollisionPoint" -> 83; switchValue | switchValue == "SpineObject::SpineObject::Animation" -> 84; switchValue | switchValue == "AnimatableCapability::AnimatableBehavior::Name" -> 85; switchValue | switchValue == "AnimationName" -> 86; switchValue | switchValue == "SourisSurObjet" || switchValue == "IsCursorOnObject" -> 87; switchValue | switchValue == "AnimatableCapability::AnimatableBehavior::HasAnimationEnded" -> 88; switchValue | switchValue == "AnimationEnded" || switchValue == "AnimationEnded2" -> 89; switchValue | switchValue == "AngleOfDisplacement" || switchValue == "IsTotalForceAngleAround" -> 90; _ -> 91 }) :: Int
            when (switchStart_ <= 0) $ do
                hoisted_N246754 <- jpure ((jget (this).base.state))
                hoisted_N246783 <- (GDInstruction.s this 2)
                javaReturn =<< (GDPositionTweens.finished ((jget (hoisted_N246754).tweens)) layer (hoisted_N246783))
            when (switchStart_ <= 1) $ do
                hoisted_N246848 <- jpure ((jget (this).base.state))
                hoisted_N246877 <- (GDInstruction.s this 2)
                javaReturn =<< (GDPositionTweens.playing ((jget (hoisted_N246848).tweens)) layer (hoisted_N246877))
            when (switchStart_ <= 2) $ do
                hoisted_N246977 <- (GDInstruction.s this 1)
                hoisted_N246941 <- (GDInstructionState.objectSeconds ((jget (this).base.state)) layer (hoisted_N246977))
                javaReturn =<< (GDInstruction.matches this (hoisted_N246941) 2)
            when (switchStart_ <= 3) $ do
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral (jget (anyType).animation)) 2)
            when (switchStart_ <= 4) $ do
                javaReturn =<< (GDInstruction.matches this (jf2d (jget (anyType).opacity)) 2)
            when (switchStart_ <= 5) $ do
                when ((Prelude.not ((javaInstanceOf anyType "SoftJoystickInterface"))) || (Prelude.not (jio (GDInstructionState.pointerDown_j0 ((jget (this).base.state)))))) $ do
                    javaReturn (False :: Bool)
                jset stick ((javaCast anyType :: SoftJoystickInterface.SoftJoystickInterface))
                (GDInstructionState.hasPointer ((jget (this).base.state)) (jio (SoftJoystickInterface.getId ((jget stick))))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    javaReturn (False :: Bool)
                hoisted_N247394 <- (SoftJoystickInterface.stickForceX ((jget stick)))
                jset stickX ((jf2d hoisted_N247394))
                hoisted_N247428 <- (SoftJoystickInterface.stickForceY ((jget stick)))
                jset stickY ((jf2d hoisted_N247428))
                when ((jmax (Prelude.abs (jget stickX)) (Prelude.abs (jget stickY))) < 0.1) $ do
                    javaReturn (False :: Bool)
                when (Data.List.isSuffixOf "8Way" (jget (this).type_)) $ do
                    vertical <- jpure ((if ((Prelude.abs (jget stickY)) > (0.4142 * (Prelude.abs (jget stickX)))) then ((if ((jget stickY) < ((0 :: Double))) then "Down" else "Up")) else ""))
                    horizontal <- jpure ((if ((Prelude.abs (jget stickX)) > (0.4142 * (Prelude.abs (jget stickY)))) then ((if ((jget stickX) < ((0 :: Double))) then "Left" else "Right")) else ""))
                    hoisted_N247995 <- (GDInstruction.s this 1)
                    javaReturn ((Prelude.map Data.Char.toLower ((jconcatStrings [(vertical), (horizontal)])) == Prelude.map Data.Char.toLower (hoisted_N247995)) :: Bool)
                jset pushed (jforceString ((if ((Prelude.abs (jget stickX)) > (Prelude.abs (jget stickY))) then ((if ((jget stickX) < ((0 :: Double))) then "Left" else "Right")) else ((if ((jget stickY) < ((0 :: Double))) then "Down" else "Up")))))
                hoisted_N248229 <- (GDInstruction.s this 1)
                javaReturn ((Prelude.map Data.Char.toLower (jget pushed) == Prelude.map Data.Char.toLower (hoisted_N248229)) :: Bool)
            when (switchStart_ <= 6) $ do
                hoisted_N248294 <- jpure ((jget (this).base.state))
                hoisted_N248323 <- (GDInstruction.n this 2)
                hoisted_N248345 <- (GDInstruction.n this 3)
                javaReturn =<< (GDTopDownMotion.movingAround ((jget (hoisted_N248294).topDown)) layer (hoisted_N248323) (hoisted_N248345))
            when (switchStart_ <= 7) $ do
                hoisted_N248419 <- jpure ((jget (this).base.state))
                hoisted_N248401 <- (GDTopDownMotion.moving ((jget (hoisted_N248419).topDown)) layer)
                javaReturn (((hoisted_N248401 || ((jio (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))) /= ((0 :: Int64)))) || ((jio (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))) /= ((0 :: Int64)))) :: Bool)
            when (switchStart_ <= 8) $ do
                assignedValue <- (ArrayList.new_)
                jset distanceTargets (assignedValue)
                hoisted_N248628 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N248628) (jget distanceTargets))
                assignedValue <- (GDInstruction.n this 2)
                jset limit (assignedValue)
                jpure ((jget distanceTargets)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \otherLayer -> javaIteration (pure ()) $ do
                    when (((layer /= (jget otherLayer)) && (Prelude.not (jio (GDGameLayer.isDestroyed ((jget otherLayer)))))) && ((jhypot (Prelude.fromIntegral (jint ((jio (GDObject.centerX ((jget ((jget otherLayer)).gdObject)))) - (jio (GDObject.centerX anyType))))) (Prelude.fromIntegral (jint ((jio (GDObject.centerY ((jget ((jget otherLayer)).gdObject)))) - (jio (GDObject.centerY anyType)))))) < (jget limit))) $ do
                        javaReturn (True :: Bool)
                javaReturn (False :: Bool)
            when (switchStart_ <= 9) $ do
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral (jint ((jget (anyType).zOrder) - (jget (anyType).placementDepthBase)))) 1)
            when (switchStart_ <= 10) $ do
                hoisted_N249143 <- jpure ((jget (layer).tiledScene))
                hoisted_N249167 <- (GDInstruction.p this 1)
                javaReturn (((jget (hoisted_N249143).file) == (hoisted_N249167)) :: Bool)
            when (switchStart_ <= 11) $ do
                hoisted_N249232 <- jpure ((jget (layer).tiledScene))
                hoisted_N249256 <- (GDInstruction.s this 1)
                javaReturn (((jget (hoisted_N249232).mode) == (hoisted_N249256)) :: Bool)
            when (switchStart_ <= 12) $ do
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral (jget ((jget (layer).tiledScene)).index)) 1)
            when (switchStart_ <= 13) $ do
                hoisted_N249400 <- (IndexedAnimation.getFrame ((jio (GDGameLayer.getIndexedAnimationInterface layer))))
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral hoisted_N249400) 1)
            when (switchStart_ <= 14) $ do
                hoisted_N249479 <- jpure ((jget (this).base.state))
                hoisted_N249508 <- (GDInstruction.n this 2)
                hoisted_N249530 <- (GDInstruction.n this 3)
                javaReturn =<< (GDPathMotion.movingAround ((jget (hoisted_N249479).paths)) layer (hoisted_N249508) (hoisted_N249530))
            when (switchStart_ <= 15) $ do
                hoisted_N249593 <- (GDPathMotion.speed ((jget ((jget (this).base.state)).paths)) layer)
                javaReturn =<< (GDInstruction.matches this (hoisted_N249593) 2)
            when (switchStart_ <= 16) $ do
                hoisted_N249710 <- (GDInstruction.p this 1)
                javaReturn =<< (GDInstructionState.enabled ((jget (this).base.state)) layer (hoisted_N249710))
            when (switchStart_ <= 17) $ do
                hoisted_N249780 <- jpure ((jget (this).base.state))
                hoisted_N249762 <- (GDTopDownMotion.moving ((jget (hoisted_N249780).topDown)) layer)
                javaReturn ((hoisted_N249762 || ((jio (GDInstructionState.enabled ((jget (this).base.state)) layer (jio (GDInstruction.p this 2)))) && ((jio (GDPathMotion.distanceSquared ((jget ((jget (this).base.state)).navigation)) layer)) > 9))) :: Bool)
            when (switchStart_ <= 18) $ do
                javaReturn =<< (GDPathMotion.reached ((jget ((jget (this).base.state)).navigation)) layer)
            when (switchStart_ <= 19) $ do
                javaReturn =<< (GDPathMotion.found ((jget ((jget (this).base.state)).navigation)) layer)
            when (switchStart_ <= 20) $ do
                javaReturn =<< (GDPhysicsWorld.sleeping ((jio (GDInstructionState.physics ((jget (this).base.state))))) layer)
            when (switchStart_ <= 21) $ do
                hoisted_N250181 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N250223 <- (GDInstruction.n this 2)
                javaReturn =<< (GDPhysicsWorld.firstJointBody hoisted_N250181 layer (jd2i hoisted_N250223))
            when (switchStart_ <= 22) $ do
                javaReturn =<< (GDPathMotion.found ((jget ((jget (this).base.state)).paths)) layer)
            when (switchStart_ <= 23) $ do
                javaReturn =<< (GDInstruction.matches this (jf2d (jget (anyType).scaleX)) 2)
            when (switchStart_ <= 24) $ do
                javaReturn =<< (GDInstruction.matches this (jf2d (jget (anyType).scaleY)) 2)
            when (switchStart_ <= 25) $ do
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral (jget (anyType).width)) 2)
            when (switchStart_ <= 26) $ do
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral (jget (anyType).height)) 2)
            when (switchStart_ <= 27) $ do
                javaReturn =<< (GDInstruction.matches this (jf2d (jget (anyType).scaleX)) 1)
            when (switchStart_ <= 28) $ do
                hoisted_N250716 <- (GDGameLayer.textStyle layer)
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral (jget (hoisted_N250716).wrap)) 1)
            when (switchStart_ <= 29) $ do
                do
                    (GDInstructionState.overPointer ((jget (this).base.state)) layer (jio (GDUtil.mouseX_j0 ((jget (this).base.util)))) (jio (GDUtil.mouseY_j0 ((jget (this).base.util))))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        javaReturn =<< (GDVideoTimeline.toggleRequested ((jget (anyType).video)) False)
                    (GDInstructionState.held ((jget (this).base.state)) "Space") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn =<< (GDVideoTimeline.toggleRequested ((jget (anyType).video)) True)
                    (GDInstructionState.pointerReleased ((jget (this).base.state)) "Left") >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        javaReturn =<< (GDVideoTimeline.toggleRequested ((jget (anyType).video)) False)
                    videoControls <- (ArrayList.new_)
                    hoisted_N251176 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N251176) videoControls)
                    jpure (videoControls) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \button -> javaIteration (pure ()) $ do
                        (GDInstructionState.clicked ((jget (this).base.state)) (jget button)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                            javaReturn =<< (GDVideoTimeline.toggleRequested ((jget (anyType).video)) True)
                    hoisted_N251371 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N251371) videoControls)
                    jpure (videoControls) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \control -> javaIteration (pure ()) $ do
                        (GDInstructionState.clicked ((jget (this).base.state)) (jget control)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                            javaReturn =<< (GDVideoTimeline.toggleRequested ((jget (anyType).video)) False)
                    hoisted_N251583 <- (GDInstructionState.clicked ((jget (this).base.state)) layer)
                    javaReturn =<< (GDVideoTimeline.toggleRequested ((jget (anyType).video)) (hoisted_N251583))
            when (switchStart_ <= 30) $ do
                javaReturn =<< (GDVideoTimeline.wasPlaying ((jget (anyType).video)))
            when (switchStart_ <= 31) $ do
                hoisted_N251704 <- (GDVideoTimeline.wasPlaying ((jget (anyType).video)))
                javaReturn ((Prelude.not hoisted_N251704) :: Bool)
            when (switchStart_ <= 32) $ do
                javaReturn =<< (GDVideoTimeline.playing ((jget (anyType).video)))
            when (switchStart_ <= 33) $ do
                hoisted_N251814 <- (GDVideoTimeline.playing ((jget (anyType).video)))
                javaReturn ((Prelude.not hoisted_N251814) :: Bool)
            when (switchStart_ <= 34) $ do
                javaReturn =<< (GDVideoTimeline.muted ((jget (anyType).video)))
            when (switchStart_ <= 35) $ do
                javaReturn =<< (GDVideoTimeline.looping ((jget (anyType).video)))
            when (switchStart_ <= 36) $ do
                hoisted_N251988 <- (GDVideoTimeline.volume_j0 ((jget (anyType).video)))
                javaReturn =<< (GDInstruction.matches this (hoisted_N251988) 1)
            when (switchStart_ <= 37) $ do
                hoisted_N252067 <- (GDVideoTimeline.time ((jget (anyType).video)))
                javaReturn =<< (GDInstruction.matches this (hoisted_N252067) 1)
            when (switchStart_ <= 38) $ do
                javaReturn =<< (GDInstruction.matches this (jf2d (jget (anyType).opacity)) 1)
            when (switchStart_ <= 39) $ do
                hoisted_N252245 <- (GDObject.x anyType)
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral hoisted_N252245) 1)
            when (switchStart_ <= 40) $ do
                hoisted_N252313 <- (GDObject.y anyType)
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral hoisted_N252313) 1)
            when (switchStart_ <= 41) $ do
                hoisted_N252433 <- (GDInstruction.p this 1)
                hoisted_N252417 <- (GDInstructionOperands.structurePath this (hoisted_N252433))
                hoisted_N252381 <- (GDInstructionVariables.count ((jget (this).base.variables)) anyType (hoisted_N252417))
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral hoisted_N252381) 2)
            when (switchStart_ <= 42) $ do
                jset booleanPath (jforceString ((if (Data.List.isInfixOf "[" (jio (GDInstruction.p this 1))) then (jio (GDInstructionOperands.structurePath this (jio (GDInstruction.p this 1)))) else (jio (GDInstruction.p this 1)))))
                hoisted_N252627 <- (GDInstructionVariables.has ((jget (this).base.variables)) anyType (jget booleanPath))
                hoisted_N252774 <- (GDInstruction.p this 2)
                javaReturn ((((hoisted_N252627 && (jtoObject (True) == jtoObject ((jio (GDInstructionVariables.get ((jget (this).base.variables)) anyType (jget booleanPath))))))) == (Prelude.map Data.Char.toLower (hoisted_N252774) == "true")) :: Bool)
            when (switchStart_ <= 43) $ do
                hoisted_N252892 <- (GDInstruction.p this 1)
                hoisted_N252855 <- (GDInstructionVariables.get ((jget (this).base.variables)) anyType (hoisted_N252892))
                hoisted_N252937 <- (GDInstruction.p this 2)
                javaReturn (((jtoObject (True) == jtoObject ((hoisted_N252855))) == (Prelude.map Data.Char.toLower (hoisted_N252937) == "true")) :: Bool)
            when (switchStart_ <= 44) $ do
                javaReturn =<< (GDInstruction.isSubmitted this layer)
            when (switchStart_ <= 45) $ do
                javaReturn =<< (GDAnimationBehaviorBase.hasFocus ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior layer)))))))
            when (switchStart_ <= 46) $ do
                hoisted_N253138 <- (GDGameLayer.text layer)
                hoisted_N253160 <- (GDInstruction.s this 2)
                hoisted_N253188 <- (GDInstruction.p this 1)
                javaReturn =<< (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare hoisted_N253138 (hoisted_N253160)) - 1)) (hoisted_N253188) (0 :: Double))
            when (switchStart_ <= 47) $ do
                hoisted_N253273 <- (GDGameLayer.text layer)
                hoisted_N253295 <- (GDInstruction.s this 3)
                hoisted_N253323 <- (GDInstruction.p this 2)
                javaReturn =<< (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare hoisted_N253273 (hoisted_N253295)) - 1)) (hoisted_N253323) (0 :: Double))
            when (switchStart_ <= 48) $ do
                when ((Data.List.isInfixOf ".Variable(" (jio (GDInstruction.p this 3))) || (javaInstanceOf (jio (GDInstructionVariables.get ((jget (this).base.variables)) anyType (jio (GDInstruction.p this 1)))) "String")) $ do
                    hoisted_N253552 <- (GDInstruction.p this 1)
                    hoisted_N253527 <- (GDInstructionOperands.numericVariable this anyType (hoisted_N253552))
                    javaReturn =<< (GDInstruction.matches this (hoisted_N253527) 2)
            when (switchStart_ <= 49) $ do
                hoisted_N253660 <- (GDInstruction.p this 1)
                assignedValue <- (GDInstructionVariables.get ((jget (this).base.variables)) anyType (hoisted_N253660))
                jset objectNumber (assignedValue)
                javaReturn =<< (GDInstruction.matches this (if (javaInstanceOf (jget objectNumber) "Number") then (jio (Number.doubleValue (((javaCast (jget objectNumber) :: Number.Number))))) else (0 :: Double)) 2)
            when (switchStart_ <= 50) $ do
                hoisted_N253862 <- (GDInstruction.p this 1)
                hoisted_N253826 <- (GDInstructionVariables.has ((jget (this).base.variables)) anyType (hoisted_N253862))
                jset value (jforceString ((if hoisted_N253826 then (jio (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) anyType (jio (GDInstruction.p this 1))))))) else "")))
                hoisted_N254009 <- (GDInstruction.s this 3)
                hoisted_N254037 <- (GDInstruction.p this 2)
                javaReturn =<< (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare (jget value) (hoisted_N254009)) - 1)) (hoisted_N254037) (0 :: Double))
            when (switchStart_ <= 51) $ do
                assignedValue <- (GDInstruction.s this 1)
                jset effect (assignedValue)
                hoisted_N254132 <- (GDObject.hasEffect anyType (jget effect))
                javaReturn ((hoisted_N254132 && (Prelude.not ("false" == (javaCast (jio (HashMap.get ((jio (GDInstructionState.effects_Method ((jget (this).base.state)) layer))) (jget effect))) :: String)))) :: Bool)
            when (switchStart_ <= 52) $ do
                javaReturn =<< (GDViewControl.checked ((jio (GDGameLayer.control layer))))
            when (switchStart_ <= 53) $ do
                hoisted_N254336 <- (GDInstructionState.enabled ((jget (this).base.state)) layer "PanelSpriteSlider")
                javaReturn ((hoisted_N254336 && (jio (GDInstructionState.pressing ((jget (this).base.state)) layer))) :: Bool)
            when (switchStart_ <= 54) $ do
                javaReturn (((jget ((jget (layer).selector)).chosen) > 0) :: Bool)
            when (switchStart_ <= 55) $ do
                hoisted_N254522 <- (GDTopDownMotion.velocity ((jget ((jget (this).base.state)).topDown)) layer True)
                javaReturn =<< (GDInstruction.matches this (hoisted_N254522) 2)
            when (switchStart_ <= 56) $ do
                hoisted_N254625 <- (GDTopDownMotion.velocity ((jget ((jget (this).base.state)).topDown)) layer False)
                javaReturn =<< (GDInstruction.matches this (hoisted_N254625) 2)
            when (switchStart_ <= 57) $ do
                javaReturn =<< (GDGameLayer.isVisible layer)
            when (switchStart_ <= 58) $ do
                hoisted_N254757 <- (GDGameLayer.isVisible layer)
                javaReturn ((Prelude.not hoisted_N254757) :: Bool)
            when (switchStart_ <= 59) $ do
                hoisted_N254814 <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))
                javaReturn ((((hoisted_N254814 == ((0 :: Int64))) && ((jio (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))) == ((0 :: Int64)))) && ((jio (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityZBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))) == ((0 :: Int64)))) :: Bool)
            when (switchStart_ <= 60) $ do
                javaReturn =<< (GDInstruction.matches this (Prelude.fromIntegral (jget (anyType).animation)) 1)
            when (switchStart_ <= 61) $ do
                javaReturn =<< (GDPlatformMotion.canJump ((jget ((jget (this).base.state)).platforms)) layer)
            when (switchStart_ <= 62) $ do
                javaReturn =<< (GDPlatformMotion.jumping ((jget ((jget (this).base.state)).platforms)) layer)
            when (switchStart_ <= 63) $ do
                hoisted_N255255 <- (GDInstruction.p this 1)
                javaReturn =<< (GDTurret.moving ((jio (GDObject.turret ((jget (layer).gdObject)) (hoisted_N255255)))))
            when (switchStart_ <= 64) $ do
                javaReturn =<< (GDPlatformMotion.moving ((jget ((jget (this).base.state)).platforms)) layer)
            when (switchStart_ <= 65) $ do
                javaReturn =<< (GDPlatformMotion.movingEvenALittle ((jget ((jget (this).base.state)).platforms)) layer)
            when (switchStart_ <= 66) $ do
                javaReturn =<< (GDPlatformMotion.falling ((jget ((jget (this).base.state)).platforms)) layer)
            when (switchStart_ <= 67) $ do
                javaReturn =<< (GDPlatformMotion.onLadder ((jget ((jget (this).base.state)).platforms)) layer)
            when (switchStart_ <= 68) $ do
                javaReturn =<< (GDPlatformMotion.grounded ((jget ((jget (this).base.state)).platforms)) layer)
            when (switchStart_ <= 69) $ do
                javaReturn =<< (GDInstructionState.clicked ((jget (this).base.state)) layer)
            when (switchStart_ <= 70) $ do
                hoisted_N255769 <- (GDInstruction.s this 1)
                javaReturn =<< (GDInstructionState.objectTimerPaused ((jget (this).base.state)) layer (hoisted_N255769))
            when (switchStart_ <= 71) $ do
                hoisted_N255852 <- (GDInstruction.s this 1)
                hoisted_N255875 <- (GDInstruction.n this 2)
                javaReturn =<< (GDInstructionState.objectTimerReached ((jget (this).base.state)) layer (hoisted_N255852) (hoisted_N255875))
            when (switchStart_ <= 72) $ do
                hoisted_N255957 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N255982 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                javaReturn =<< (GDInstructionState.hovered ((jget (this).base.state)) layer (hoisted_N255957) (hoisted_N255982))
            when (switchStart_ <= 73) $ do
                javaReturn =<< (GDInstructionState.pressing ((jget (this).base.state)) layer)
            when (switchStart_ <= 74) $ do
                javaReturn (((jget (anyType).scaleX) < ((0 :: Float))) :: Bool)
            when (switchStart_ <= 75) $ do
                javaReturn (((jget (anyType).scaleY) < ((0 :: Float))) :: Bool)
            when (switchStart_ <= 76) $ do
                hoisted_N256259 <- jpure ((jget (this).base.state))
                hoisted_N256241 <- (GDEventForces.speed ((jget (hoisted_N256259).eventForces)) layer)
                javaReturn ((((hoisted_N256241 == ((0 :: Double))) && ((jio (GDGameLayer.isMovingX layer)) == 0)) && ((jio (GDGameLayer.isMovingY layer)) == 0)) :: Bool)
            when (switchStart_ <= 77) $ do
                hoisted_N256423 <- (GDInstruction.p this 1)
                javaReturn =<< (GDInstructionState.dragging ((jget (this).base.state)) layer (hoisted_N256423))
            when (switchStart_ <= 78) $ do
                javaReturn =<< (GDInstructionState.dragCancelled ((jget (this).base.state)) layer)
            when (switchStart_ <= 79) $ do
                javaReturn =<< (GDInstructionState.dropped ((jget (this).base.state)) layer)
            when (switchStart_ <= 80) $ do
                javaReturn =<< (GDPhysicsWorld.stationary ((jio (GDInstructionState.physics ((jget (this).base.state))))) layer)
            when (switchStart_ <= 81) $ do
                hoisted_N256695 <- (GDPhysicsWorld.velocity_j2 ((jio (GDInstructionState.physics ((jget (this).base.state))))) layer True)
                hoisted_N256748 <- (GDPhysicsWorld.velocity_j2 ((jio (GDInstructionState.physics ((jget (this).base.state))))) layer False)
                javaReturn =<< (GDInstruction.matches this (jhypot (hoisted_N256695) (hoisted_N256748)) 2)
            when (switchStart_ <= 82) $ do
                assignedValue <- (ArrayList.new_)
                jset colliders (assignedValue)
                hoisted_N256890 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N256890) (jget colliders))
                hoisted_N256937 <- (GDInstructionState.physics ((jget (this).base.state)))
                javaReturn =<< (GDPhysicsWorld.touching hoisted_N256937 layer (jget colliders) ("Physics2::CollisionStarted" == (jget (this).type_)))
            when (switchStart_ <= 83) $ do
                hoisted_N257061 <- jpure ((jget (this).base.state))
                hoisted_N257117 <- (GDInstruction.n this 1)
                hoisted_N257144 <- jpure ((jget (this).originX))
                hoisted_N257181 <- jpure ((jget (anyType).scaleX))
                hoisted_N257242 <- (GDInstruction.n this 2)
                hoisted_N257269 <- jpure ((jget (this).originY))
                javaReturn =<< (GDPlatformMotion.contains ((jget (hoisted_N257061).platforms)) layer (jint (Prelude.fromIntegral (jroundd (hoisted_N257117 + (hoisted_N257144 * ((jf2d (Prelude.abs (hoisted_N257181))))))))) (jint (Prelude.fromIntegral (jroundd (hoisted_N257242 + (hoisted_N257269 * ((jf2d (Prelude.abs (jget (anyType).scaleY))))))))))
            when (switchStart_ <= 84) $ do
                hoisted_N257384 <- jpure ((jget (anyType).animationMixingDuration))
                hoisted_N257407 <- (GDInstruction.p this 1)
                hoisted_N257436 <- (GDInstruction.n this 2)
                javaReturn =<< (GDInstructionOperands.compare (jf2d hoisted_N257384) (hoisted_N257407) (jf2d (jd2f hoisted_N257436)))
            when (switchStart_ <= 85) $ do
                hoisted_N257541 <- jpure ((jget (anyType).animation))
                hoisted_N257518 <- (GDObject.getAnimationFromIndex anyType (hoisted_N257541))
                hoisted_N257568 <- (GDInstruction.s this 3)
                hoisted_N257596 <- (GDInstruction.p this 2)
                javaReturn =<< (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare hoisted_N257518 (hoisted_N257568)) - 1)) (hoisted_N257596) (0 :: Double))
            when (switchStart_ <= 86) $ do
                hoisted_N257661 <- (GDInstruction.s this 1)
                hoisted_N257686 <- (GDObject.getAnimationFromIndex anyType (jget (anyType).animation))
                javaReturn ((hoisted_N257661 == (hoisted_N257686)) :: Bool)
            when (switchStart_ <= 87) $ do
                hoisted_N257809 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N257834 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                javaReturn =<< (GDInstructionState.hovered ((jget (this).base.state)) layer (hoisted_N257809) (hoisted_N257834))
            when (switchStart_ <= 88) $ do
                hoisted_N257888 <- (GDGameLayer.singleFrameEnded layer)
                javaReturn ((hoisted_N257888 || (jio (GDGameLayer.hasAnimationEnded layer))) :: Bool)
            when (switchStart_ <= 89) $ do
                javaReturn =<< (GDGameLayer.hasAnimationEnded layer)
            when (switchStart_ <= 90) $ do
                hoisted_N258029 <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))
                jset vx ((Prelude.fromIntegral hoisted_N258029))
                hoisted_N258083 <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))
                jset vy ((Prelude.fromIntegral hoisted_N258083))
                hoisted_N258162 <- jpure ((jget (this).base.state))
                hoisted_N258144 <- (GDEventForces.speed ((jget (hoisted_N258162).eventForces)) layer)
                jset angle ((if (hoisted_N258144 > ((0 :: Double))) then (jio (GDEventForces.angle ((jget ((jget (this).base.state)).eventForces)) layer)) else ((Prelude.atan2 ((jget vy)) ((jget vx))) * 180 / pi)))
                when ("AngleOfDisplacement" == (jget (this).type_)) $ do
                    hoisted_N258387 <- (GDInstruction.n this 1)
                    hoisted_N258490 <- (GDInstruction.n this 2)
                    javaReturn (((Prelude.abs (hoisted_N258387 - ((if ((jget angle) < ((0 :: Double))) then ((jget angle) + ((360 :: Double))) else (jget angle))))) < (hoisted_N258490 / ((2 :: Double)))) :: Bool)
                hoisted_N258571 <- (GDInstruction.n this 1)
                hoisted_N258598 <- (GDInstruction.n this 2)
                javaReturn =<< (GDInstruction.around (jget angle) (hoisted_N258571) (hoisted_N258598))
            when (switchStart_ <= 91) $ do
                hoisted_N258655 <- (GDInstructionOperands.property anyType (jget (this).type_))
                javaReturn =<< (GDInstruction.matches this (hoisted_N258655) 1)


around :: Double -> Double -> Double -> IO (Bool)
around !angle !target !tolerance = do
        jpure (((Prelude.abs (jieeeRemainder (angle - target) (360 :: Double))) <= tolerance))


-- throws Exception
centerPosition :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (Int)
centerPosition object_ a1 a2 a3 = jmethod object_ "centerPosition" (\() -> (centerPosition_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

centerPosition_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (Int)
centerPosition_super object_ a1 a2 a3 = (centerPosition_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

centerPosition_impl :: GDInstruction -> Int -> Int -> Int -> IO (Int)
centerPosition_impl this !position !size !op = do
    javaCatchReturn $ do
        center <- jpure ((((Prelude.fromIntegral position)) + (((Prelude.fromIntegral size)) * 0.5)))
        value <- (GDInstruction.n this (jint (op + 1)))
        case (jio (GDInstruction.p this op)) of
            switchValue | switchValue == "+" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (position + (jd2i value)))) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "-" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (position - (jd2i value)))) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "*" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i (((center * value) - (((Prelude.fromIntegral size)) * 0.5))))) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "/" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((if (value == ((0 :: Double))) then position else (jd2i (((center / value) - (((Prelude.fromIntegral size)) * 0.5)))))) :: Int32) :: Int) :: Int)
            _ -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i ((value - (((Prelude.fromIntegral size)) * 0.5))))) :: Int32) :: Int) :: Int)


-- throws Exception
reflect :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> IO (Bool)
reflect object_ a1 = jmethod object_ "reflect" (\() -> (reflect_impl (javaCast object_ :: GDInstruction))) () a1

reflect_super :: (JavaObjectClass this_) => this_ -> GDExtensionObjectList.GDExtensionObjectList -> IO (Bool)
reflect_super object_ a1 = (reflect_impl (javaCast object_ :: GDInstruction)) a1

reflect_impl :: GDInstruction -> GDExtensionObjectList.GDExtensionObjectList -> IO (Bool)
reflect_impl this factory = do
    javaCatchReturn $ do
        hoisted_N259665 <- (GDInstruction.p this 5)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N259665) (jget (this).base.selection))
        (ArrayList.isEmpty ((jget (this).base.selection))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        hoisted_N259782 <- (ArrayList.get ((jget (this).base.selection)) 0)
        surface <- (GDGameLayer.getYP (((javaCast hoisted_N259782 :: GDGameLayer.GDGameLayer))))
        hoisted_N259851 <- (GDInstruction.p this 2)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N259851) (jget (this).base.selection))
        jset (this).base.selected (0)
        fix $ \loop -> pure () >>= \() -> when ((jget (this).base.selected) < (jio (ArrayList.size ((jget (this).base.selection))))) $ javaIteration (do { jset (this).base.selected (jint ((jget (this).base.selected) + 1)); loop }) $ do
            hoisted_N259921 <- (ArrayList.get ((jget (this).base.selection)) (jget (this).base.selected))
            source <- jpure ((javaCast hoisted_N259921 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed source) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            (WeakHashMap.containsKey ((jget ((jget (this).base.state)).reflections)) source) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N260105 <- jpure ((jget (this).base.state))
                hoisted_N260134 <- (HashMap.new_)
                Control.Monad.void (WeakHashMap.put ((jget (hoisted_N260105).reflections)) source (hoisted_N260134))
            hoisted_N260176 <- (WeakHashMap.get ((jget ((jget (this).base.state)).reflections)) source)
            copies <- jpure ((javaCast hoisted_N260176 :: HashMap.HashMap))
            target <- (GDInstruction.p this 1)
            x <- (GDGameLayer.getXP source)
            hoisted_N260425 <- (GDGameLayer.getYP source)
            hoisted_N260445 <- jpure ((jget ((jget (source).gdObject)).height))
            hoisted_N260481 <- (GDInstruction.n this 3)
            y <- jpure ((jint ((jint ((jint ((jint (2 * surface)) - hoisted_N260425)) - hoisted_N260445)) + (jd2i hoisted_N260481))))
            when ((Prelude.not (jio (HashMap.containsKey copies target))) || (jio (GDGameLayer.isDestroyed (((javaCast (jio (HashMap.get copies target)) :: GDGameLayer.GDGameLayer)))))) $ do
                hoisted_N260680 <- jpure ((jget (this).base.state))
                hoisted_N260714 <- (GDInstruction.s this 7)
                hoisted_N260659 <- (GDExtensionObjectList.create factory hoisted_N260680 x y (hoisted_N260714))
                Control.Monad.void (HashMap.put copies target (hoisted_N260659))
            hoisted_N260765 <- (HashMap.get copies target)
            mirror <- jpure ((javaCast hoisted_N260765 :: GDGameLayer.GDGameLayer))
            when (("yes" == (jio (GDInstruction.p this 8))) || ("true" == (jio (GDInstruction.p this 8)))) $ do
                Control.Monad.void (GDGameLayer.setDestroyed mirror True)
                Control.Monad.void (HashMap.remove copies target)
                throwIO JavaContinue
            hoisted_N261016 <- (GDGameLayer.isVisible source)
            Control.Monad.void (GDGameLayer.setVisible mirror (hoisted_N261016 && (((Prelude.fromIntegral y)) >= (((Prelude.fromIntegral (jio (GDGameLayer.getYP source)))) + (jio (GDInstruction.n this 9))))))
            hoisted_N261169 <- (GDInstruction.n this 4)
            Control.Monad.void (GDGameLayer.reflect mirror source x y (jd2i hoisted_N261169))
        jpure (True)


-- throws Exception
bounce :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
bounce object_ a1 = jmethod object_ "bounce" (\() -> (bounce_impl (javaCast object_ :: GDInstruction))) () a1

bounce_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
bounce_super object_ a1 = (bounce_impl (javaCast object_ :: GDInstruction)) a1

bounce_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> IO (())
bounce_impl this layer = do
        obstacles <- (ArrayList.new_)
        hoisted_N261452 <- (GDInstruction.p this 2)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N261452) obstacles)
        Control.Exception.handle (\JavaBreak -> pure ()) $ jpure (obstacles) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \obstacle -> javaIteration (pure ()) $ do
            when (((jget obstacle) == layer) || (jio (GDGameLayer.isDestroyed ((jget obstacle))))) $ do
                throwIO JavaContinue
            readIORef ((jget obstacle)).field >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDMarchingField.eMPTY) $ do
                shift <- jpure ((jnewArray (2) 0.0 :: JavaArray (Double)))
                (GDInstruction.fieldContact (jget ((jget obstacle)).field) layer shift) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    throwIO JavaContinue
                horizontal <- jpure (((jindex shift (0)) /= ((0 :: Double))))
                sign <- jpure ((if (((if horizontal then (jindex shift (0)) else (jindex shift (1)))) < ((0 :: Double))) then (Prelude.negate 1) else 1))
                if horizontal then do
                    value <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))
                    hoisted_N262218 <- (VelocityProperties.getVelocityXBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer))))
                    Control.Monad.void (BasicDecimal.setint hoisted_N262218 (jint (sign * (jint (Prelude.fromIntegral (Prelude.abs value))))))
                else do
                    value <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))
                    hoisted_N262044 <- (VelocityProperties.getVelocityYBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer))))
                    Control.Monad.void (BasicDecimal.setint hoisted_N262044 (jint (sign * (jint (Prelude.fromIntegral (Prelude.abs value))))))
                Control.Monad.void (GDEventForces.reflect ((jget ((jget (this).base.state)).eventForces)) layer horizontal sign)
                hoisted_N262406 <- (GDGameLayer.getXP layer)
                hoisted_N262429 <- jpure ((jindex shift (0)))
                hoisted_N262460 <- (GDGameLayer.getYP layer)
                hoisted_N262483 <- jpure ((jindex shift (1)))
                hoisted_N262509 <- (GDGameLayer.getZP layer)
                Control.Monad.void (GDGameLayer.setPosition layer (jint (hoisted_N262406 + (jd2i hoisted_N262429))) (jint (hoisted_N262460 + (jd2i hoisted_N262483))) (hoisted_N262509))
                hoisted_N262548 <- jpure ((jget (layer).gdObject))
                assignedValue <- (GDGameLayer.linearVelocityAngle layer)
                jset (hoisted_N262548).forceAngle (assignedValue)
                Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
                throwIO JavaBreak
            when ((((jget ((jget ((jget obstacle)).gdObject)).orbitSurface) && (((Prelude.fromIntegral (Prelude.fromIntegral (jio (GDObject.angle_j0 ((jget (layer).gdObject)))) :: Int))) == 0)) && ((jio (GDEventForces.speed ((jget ((jget (this).base.state)).eventForces)) layer)) > ((0 :: Double)))) && ((jget (this).type_) == "Bounce::Bounce::BounceOff")) $ do
                contact <- jpure ((jnewArray (3) 0.0 :: JavaArray (Double)))
                (GDInstruction.orbitContact (jget ((jget obstacle)).gdObject) (jget (layer).gdObject) contact) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    throwIO JavaContinue
                Control.Monad.void (GDEventForces.reflectNormal ((jget ((jget (this).base.state)).eventForces)) layer (jindex contact (0)) (jindex contact (1)))
                hoisted_N263106 <- (GDGameLayer.getXP layer)
                hoisted_N263152 <- jpure ((jindex contact (0)))
                hoisted_N263172 <- jpure ((jindex contact (2)))
                hoisted_N263206 <- (GDGameLayer.getYP layer)
                hoisted_N263252 <- jpure ((jindex contact (1)))
                hoisted_N263272 <- jpure ((jindex contact (2)))
                hoisted_N263301 <- (GDGameLayer.getZP layer)
                Control.Monad.void (GDGameLayer.setPosition layer (jint (hoisted_N263106 + (jint (Prelude.fromIntegral (jroundd (hoisted_N263152 * hoisted_N263172)))))) (jint (hoisted_N263206 + (jint (Prelude.fromIntegral (jroundd (hoisted_N263252 * hoisted_N263272)))))) (hoisted_N263301))
                Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
                throwIO JavaBreak
            hoisted_N263405 <- (GDGameLayer.getX2 layer)
            hoisted_N263424 <- (GDGameLayer.getX2 ((jget obstacle)))
            hoisted_N263463 <- (GDGameLayer.getXP layer)
            hoisted_N263482 <- (GDGameLayer.getXP ((jget obstacle)))
            dx <- jpure ((jint ((jmin (hoisted_N263405) (hoisted_N263424)) - (jmax (hoisted_N263463) (hoisted_N263482)))))
            hoisted_N263557 <- (GDGameLayer.getY2 layer)
            hoisted_N263576 <- (GDGameLayer.getY2 ((jget obstacle)))
            hoisted_N263615 <- (GDGameLayer.getYP layer)
            hoisted_N263634 <- (GDGameLayer.getYP ((jget obstacle)))
            dy <- jpure ((jint ((jmin (hoisted_N263557) (hoisted_N263576)) - (jmax (hoisted_N263615) (hoisted_N263634)))))
            when ((dx < 0) || (dy < 0)) $ do
                throwIO JavaContinue
            horizontal <- jpure (((Data.List.isSuffixOf "Horizontally" (jget (this).type_)) || (((Prelude.not (Data.List.isSuffixOf "Vertically" (jget (this).type_))) && (dx < dy)))))
            x <- (GDGameLayer.getXP layer)
            y <- (GDGameLayer.getYP layer)
            if horizontal then do
                hoisted_N264512 <- (GDGameLayer.getX2 layer)
                hoisted_N264537 <- (GDGameLayer.getXP ((jget obstacle)))
                hoisted_N264556 <- (GDGameLayer.getX2 ((jget obstacle)))
                sign <- jpure ((if ((jint (x + hoisted_N264512)) < (jint (hoisted_N264537 + hoisted_N264556))) then (Prelude.negate 1) else 1))
                value <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityXBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))
                hoisted_N264685 <- (VelocityProperties.getVelocityXBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer))))
                Control.Monad.void (BasicDecimal.setint hoisted_N264685 (jint (sign * (jint (Prelude.fromIntegral (Prelude.abs value))))))
                Control.Monad.void (GDEventForces.reflect ((jget ((jget (this).base.state)).eventForces)) layer True sign)
                hoisted_N264925 <- (GDGameLayer.getZP layer)
                Control.Monad.void (GDGameLayer.setPosition layer (jint (x + (jint (sign * ((jint (dx + 1))))))) y (hoisted_N264925))
            else do
                hoisted_N264029 <- (GDGameLayer.getY2 layer)
                hoisted_N264054 <- (GDGameLayer.getYP ((jget obstacle)))
                hoisted_N264073 <- (GDGameLayer.getY2 ((jget obstacle)))
                sign <- jpure ((if ((jint (y + hoisted_N264029)) < (jint (hoisted_N264054 + hoisted_N264073))) then (Prelude.negate 1) else 1))
                value <- (BasicDecimal.getUnscaled ((jio (VelocityProperties.getVelocityYBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer)))))))
                hoisted_N264202 <- (VelocityProperties.getVelocityYBasicDecimalP ((jio (GDGameLayer.getVelocityProperties layer))))
                Control.Monad.void (BasicDecimal.setint hoisted_N264202 (jint (sign * (jint (Prelude.fromIntegral (Prelude.abs value))))))
                Control.Monad.void (GDEventForces.reflect ((jget ((jget (this).base.state)).eventForces)) layer False sign)
                hoisted_N264442 <- (GDGameLayer.getZP layer)
                Control.Monad.void (GDGameLayer.setPosition layer x (jint (y + (jint (sign * ((jint (dy + 1))))))) (hoisted_N264442))
            hoisted_N264967 <- jpure ((jget (layer).gdObject))
            assignedValue <- (GDGameLayer.linearVelocityAngle layer)
            jset (hoisted_N264967).forceAngle (assignedValue)
            Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
            throwIO JavaBreak
        pure ()


-- throws Exception
speedValue :: (JavaObjectClass this_) => this_ -> Double -> Int -> IO (Double)
speedValue object_ a1 a2 = jmethod object_ "speedValue" (\() -> (speedValue_impl (javaCast object_ :: GDInstruction))) () a1 a2

speedValue_super :: (JavaObjectClass this_) => this_ -> Double -> Int -> IO (Double)
speedValue_super object_ a1 a2 = (speedValue_impl (javaCast object_ :: GDInstruction)) a1 a2

speedValue_impl :: GDInstruction -> Double -> Int -> IO (Double)
speedValue_impl this !current !operator = do
    javaCatchReturn $ do
        operand <- (GDInstruction.n this (jint (operator + 1)))
        case (jio (GDInstruction.p this operator)) of
            switchValue | switchValue == "+" -> do
                javaReturn ((current + operand) :: Double)
            switchValue | switchValue == "-" -> do
                javaReturn ((current - operand) :: Double)
            switchValue | switchValue == "*" -> do
                javaReturn ((current * operand) :: Double)
            switchValue | switchValue == "/" -> do
                javaReturn ((if (operand == ((0 :: Double))) then current else (current / operand)) :: Double)
            _ -> do
                javaReturn (operand :: Double)


-- throws Exception
spawn :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> GDExtensionObjectList.GDExtensionObjectList -> IO (Bool)
spawn object_ a1 a2 a3 = jmethod object_ "spawn" (\() -> (spawn_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

spawn_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> GDExtensionObjectList.GDExtensionObjectList -> IO (Bool)
spawn_super object_ a1 a2 a3 = (spawn_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

spawn_impl :: GDInstruction -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> GDExtensionObjectList.GDExtensionObjectList -> IO (Bool)
spawn_impl this !index picked target = do
        jsetIndex ((jget (this).spawnTarget)) (0) (target)
        (GDInstruction.execute_j2 this index picked)


moveStackRange :: ArrayList.ArrayList -> Int -> ArrayList.ArrayList -> Int -> Int -> IO (())
moveStackRange destination !height source !lower !upper = do
    javaCatchReturn $ do
        first <- jpure ((jmax (0) (lower)))
        hoisted_N265956 <- (ArrayList.size source)
        last <- jpure ((jmin (upper) (jint (hoisted_N265956 - 1))))
        when (first > last) $ do
            javaReturn (())
        position <- jpure ((if (height < 0) then (jmax (0) (jint ((jio (ArrayList.size destination)) + height))) else (jmin (height) (jio (ArrayList.size destination)))))
        hoisted_N266230 <- (ArrayList.subList source first (jint (last + 1)))
        moved <- (ArrayList.new_ >>= \copy_ -> ArrayList.addAll copy_ (hoisted_N266230) >> pure copy_)
        Control.Monad.void (ArrayList.removeRange (source) first (jint (last + 1)))
        hoisted_N266426 <- (ArrayList.size destination)
        Control.Monad.void (ArrayList.addAll_2 destination (jmin (position) (hoisted_N266426)) moved)
    pure ()


-- throws Exception
change :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
change object_ a1 = jmethod object_ "change" (\() -> (change_impl (javaCast object_ :: GDInstruction))) () a1

change_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
change_super object_ a1 = (change_impl (javaCast object_ :: GDInstruction)) a1

change_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> IO (())
change_impl this layer = do
    javaCatchReturn $ do
        when (((jget (layer).strokeSurface) /= GDStrokeSurface.eMPTY) && (Data.List.isPrefixOf "PrimitiveDrawing::" (jget (this).type_))) $ do
            surface <- jpure ((jget (layer).strokeSurface))
            centerX <- newIORef =<< jpure (0.0 :: Double)
            centerY <- newIORef =<< jpure (0.0 :: Double)
            Control.Exception.handle (\JavaBreak -> pure ()) $ do
                let switchStart_ = (case (jget (this).type_) of { switchValue | switchValue == "PrimitiveDrawing::Drawer::ClearShapes" -> 0; switchValue | switchValue == "PrimitiveDrawing::OutlineColor" || switchValue == "PrimitiveDrawing::FillColor" -> 1; switchValue | switchValue == "PrimitiveDrawing::LineV2" -> 2; switchValue | switchValue == "PrimitiveDrawing::Circle" -> 3; _ -> 4 }) :: Int
                when (switchStart_ <= 0) $ do
                    Control.Monad.void (GDStrokeSurface.clear surface)
                    javaReturn (())
                when (switchStart_ <= 1) $ do
                    hoisted_N266959 <- (GDInstruction.s this 1)
                    hoisted_N266941 <- (GDRichText.rgb (hoisted_N266959))
                    Control.Monad.void (GDStrokeSurface.setColor surface (hoisted_N266941))
                    javaReturn (())
                when (switchStart_ <= 2) $ do
                    do
                        x <- newIORef =<< (GDInstruction.n this 3)
                        y <- newIORef =<< (GDInstruction.n this 4)
                        hoisted_N267145 <- (GDStrokeSurface.width surface)
                        start <- jpure (((hoisted_N267145 == 0) && ((jio (GDInstructionState.pressNumber ((jget (this).base.state)))) > ((0 :: Int64)))))
                        priorX <- jpure ((if start then (jget x) else (jio (GDInstruction.n this 1))))
                        priorY <- jpure ((if start then (jget y) else (jio (GDInstruction.n this 2))))
                        hoisted_N267422 <- (GDGameLayer.getXP layer)
                        hoisted_N267468 <- (GDGameLayer.getYP layer)
                        hoisted_N267514 <- (GDGameLayer.getXP layer)
                        hoisted_N267560 <- (GDGameLayer.getYP layer)
                        hoisted_N267588 <- (GDInstruction.n this 5)
                        Control.Monad.void (GDStrokeSurface.stroke surface (priorX - ((Prelude.fromIntegral hoisted_N267422))) (priorY - ((Prelude.fromIntegral hoisted_N267468))) ((jget x) - ((Prelude.fromIntegral hoisted_N267514))) ((jget y) - ((Prelude.fromIntegral hoisted_N267560))) (hoisted_N267588))
                        javaReturn (())
                when (switchStart_ <= 3) $ do
                    hoisted_N267654 <- (GDInstruction.n this 1)
                    hoisted_N267680 <- (GDGameLayer.getXP layer)
                    jset centerX ((hoisted_N267654 - ((Prelude.fromIntegral hoisted_N267680))))
                    hoisted_N267718 <- (GDInstruction.n this 2)
                    hoisted_N267744 <- (GDGameLayer.getYP layer)
                    jset centerY ((hoisted_N267718 - ((Prelude.fromIntegral hoisted_N267744))))
                    hoisted_N267864 <- (GDInstruction.n this 3)
                    Control.Monad.void (GDStrokeSurface.stroke surface (jget centerX) (jget centerY) (jget centerX) (jget centerY) (((2 :: Double)) * hoisted_N267864))
                    javaReturn (())
                when (switchStart_ <= 4) $ do
                    throwIO JavaBreak
        when (((jget (this).fieldCellWidth) > 0) && ((jget (layer).field) == GDMarchingField.eMPTY)) $ do
            hoisted_N268022 <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
            hoisted_N268047 <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
            Control.Monad.void (GDGameLayer.initField layer (hoisted_N268022) (hoisted_N268047) (jget (this).fieldCellWidth) (jget (this).fieldCellHeight))
            Control.Monad.void (GDMarchingField.setInterpolated ((jget (layer).field)) True)
            Control.Monad.void (GDMarchingField.setFill ((jget (layer).field)) 255 255 255 255)
        when (Data.List.isPrefixOf "Flash::Flash" (jget (this).type_)) $ do
            kind <- jpure ((Prelude.take (((jstringLastIndexOf (jget (this).type_) "::")) - (7)) (Prelude.drop (7) (jget (this).type_))))
            hoisted_N268404 <- (GDInstruction.p this 1)
            flash <- (GDInstructionState.flash ((jget (this).base.state)) layer (hoisted_N268404) kind (0.1))
            if (Data.List.isSuffixOf "::Stop" (jget (this).type_)) then do
                Control.Monad.void (GDFlash.stop flash layer (jget (this).base.state))
            else if (Data.List.isSuffixOf "::SetHalfPeriodTime" (jget (this).type_)) then do
                hoisted_N269032 <- (GDFlash.period_j0 flash)
                hoisted_N269015 <- (GDInstruction.adjusted_j2 this (hoisted_N269032) 2)
                Control.Monad.void (GDFlash.period_j1 flash (hoisted_N269015))
            else when (Data.List.isSuffixOf "::Flash" (jget (this).type_)) $ do
                opacity <- newIORef =<< jpure ((kind == "FlashOpacity") :: Bool)
                hoisted_N268666 <- jpure ((jget (this).base.state))
                hoisted_N268684 <- (GDInstruction.n this (if (jget opacity) then 3 else 2))
                Control.Monad.void (GDFlash.start flash layer hoisted_N268666 (hoisted_N268684) (if (kind == "FlashColor") then (jio (GDUtil.createTint ((jget (this).base.util)) (jio (GDInstruction.tintColor (jio (GDInstruction.s this 3)))))) else (jget ((jget (layer).gdObject)).basicColor)) (if (jget opacity) then (jio (GDInstruction.n this 4)) else (0 :: Double)) (if (kind == "FlashEffect") then (jio (GDInstruction.s this 3)) else ""))
            javaReturn (())
        priorId <- newIORef =<< jpure (0 :: Int)
        playerId <- newIORef =<< jpure (0 :: Int)
        additions <- newIORef =<< jpure (javaNull)
        stack <- newIORef =<< jpure (javaNull)
        removals <- newIORef =<< jpure (javaNull)
        owner <- newIORef =<< jpure (javaNull)
        legacyFlip <- newIORef =<< jpure (False :: Bool)
        flip <- newIORef =<< jpure (False :: Bool)
        diskX <- newIORef =<< jpure (0.0 :: Double)
        diskY <- newIORef =<< jpure (0.0 :: Double)
        absolute <- newIORef =<< jpure (False :: Bool)
        shiftX <- newIORef =<< jpure (0 :: Int)
        shiftY <- newIORef =<< jpure (0 :: Int)
        jointId <- newIORef =<< jpure (0 :: Int)
        output <- newIORef =<< jpure ("")
        handle <- newIORef =<< jpure (0 :: Int)
        joint <- newIORef =<< jpure (0 :: Int)
        physics <- newIORef =<< jpure (javaNull)
        velocityX <- newIORef =<< jpure (False :: Bool)
        v <- newIORef =<< jpure (0.0 :: Double)
        radians <- newIORef =<< jpure (0.0 :: Double)
        velocity <- newIORef =<< jpure (0.0 :: Double)
        forceAngleRadians <- newIORef =<< jpure (0.0 :: Double)
        magnitude <- newIORef =<< jpure (0.0 :: Double)
        enabled <- newIORef =<< jpure (False :: Bool)
        speedSetting <- newIORef =<< jpure (False :: Bool)
        motionSetting <- newIORef =<< jpure (0.0 :: Double)
        x <- newIORef =<< jpure (0 :: Int)
        y <- newIORef =<< jpure (0 :: Int)
        duration <- newIORef =<< jpure (0.0 :: Float)
        animationOperand <- newIORef =<< jpure (0 :: Int)
        oldAnimation <- newIORef =<< jpure (0 :: Int)
        change <- newIORef =<< jpure (0 :: Int)
        nextAnimation <- newIORef =<< jpure (0 :: Int)
        nameIndex <- newIORef =<< jpure (0 :: Int)
        nextX <- newIORef =<< jpure (0 :: Int)
        nextY <- newIORef =<< jpure (0 :: Int)
        horizontal <- newIORef =<< jpure (False :: Bool)
        current <- newIORef =<< jpure (0 :: Int)
        operand <- newIORef =<< jpure (0.0 :: Double)
        result <- newIORef =<< jpure (0 :: Int)
        field <- newIORef =<< jpure ("")
        number <- newIORef =<< jpure (0.0 :: Double)
        priorNumber <- newIORef =<< jpure (0.0 :: Double)
        updated <- newIORef =<< jpure (0.0 :: Double)
        scaleValue <- newIORef =<< jpure (0.0 :: Float)
        starPath <- newIORef =<< jpure ("")
        stars <- newIORef =<< jpure (javaNull)
        operandZ <- newIORef =<< jpure (0.0 :: Double)
        hitArgs <- newIORef =<< jpure (javaNull)
        healthArgs <- newIORef =<< jpure (javaNull)
        magnets <- newIORef =<< jpure (javaNull)
        magnet <- newIORef =<< jpure (javaNull)
        magneticX <- newIORef =<< jpure (0.0 :: Double)
        magneticY <- newIORef =<< jpure (0.0 :: Double)
        separation <- newIORef =<< jpure (0.0 :: Double)
        destinations <- newIORef =<< jpure (javaNull)
        target <- newIORef =<< jpure (javaNull)
        heading <- newIORef =<< jpure (0.0 :: Double)
        forceX <- newIORef =<< jpure (0.0 :: Double)
        forceY <- newIORef =<< jpure (0.0 :: Double)
        walking <- newIORef =<< jpure (False :: Bool)
        navigating <- newIORef =<< jpure (False :: Bool)
        fromAngle <- newIORef =<< jpure (0.0 :: Double)
        angleDistance <- newIORef =<< jpure (0.0 :: Double)
        turnLimit <- newIORef =<< jpure (0.0 :: Double)
        barriers <- newIORef =<< jpure (javaNull)
        aimX <- newIORef =<< jpure (0.0 :: Double)
        aimY <- newIORef =<< jpure (0.0 :: Double)
        dx <- newIORef =<< jpure (0.0 :: Double)
        dy <- newIORef =<< jpure (0.0 :: Double)
        setting <- newIORef =<< jpure ("")
        inputValue <- newIORef =<< jpure (0.0 :: Double)
        tint <- newIORef =<< jpure (0 :: Int)
        changeWidth <- newIORef =<< jpure (False :: Bool)
        dimension <- newIORef =<< jpure (0 :: Int)
        operatorIndex <- newIORef =<< jpure (0 :: Int)
        value <- newIORef =<< jpure (0.0 :: Double)
        opacity <- newIORef =<< jpure (0.0 :: Double)
        scale <- newIORef =<< jpure (0.0 :: Float)
        delta <- newIORef =<< jpure (0.0 :: Double)
        previous <- newIORef =<< jpure (0 :: Int16)
        prefix <- newIORef =<< jpure ("")
        bases <- newIORef =<< jpure (javaNull)
        effect <- newIORef =<< jpure ("")
        effects <- newIORef =<< jpure (javaNull)
        Control.Exception.handle (\JavaBreak -> pure ()) $ do
            let switchStart_ = (case (jget (this).type_) of { switchValue | switchValue == "PlayingCard::PlayingCard::SetCardId" -> 0; switchValue | switchValue == "GamepadTester::GamepadTester::SetPlayerId" -> 1; switchValue | switchValue == "Player::PlayerBehavior::PutBomb" -> 2; switchValue | switchValue == "Player::PlayerBehavior::AllowToWalkOnBomb" -> 3; switchValue | switchValue == "Player::PlayerBehavior::SeparateFromBomb" -> 4; switchValue | switchValue == "ObjectStack::ObjectStack::MoveInto" -> 5; switchValue | switchValue == "ObjectStack::ObjectStack::AddOnTop" -> 6; switchValue | switchValue == "ObjectStack::ObjectStack::Remove" -> 7; switchValue | switchValue == "ObjectStack::ObjectStack::Clear" -> 8; switchValue | switchValue == "ObjectStack::ObjectStack::Shuffle" -> 9; switchValue | switchValue == "ThreeDFlip::ThreeDFlip::Flip" -> 10; switchValue | switchValue == "ThreeDFlip::ThreeDFlip::FlipToSecond" -> 11; switchValue | switchValue == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity" -> 12; switchValue | switchValue == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod" -> 13; switchValue | switchValue == "ObjectSpawner::ObjectSpawner::SpawnObject" -> 14; switchValue | switchValue == "FlipX" -> 15; switchValue | switchValue == "FlippableCapability::FlippableBehavior::FlipX" || switchValue == "FlippableCapability::FlippableBehavior::FlipY" -> 16; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::ClearField" -> 17; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::SetCellWidth" -> 18; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::SetCellHeight" -> 19; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::SetFillOutside" -> 20; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::SetThreshold" -> 21; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::MergeField" -> 22; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::TransformField" -> 23; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::FloodFrom" || switchValue == "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom" -> 24; switchValue | switchValue == "Territory::Territory::Initialize" -> 25; switchValue | switchValue == "PathPainter::PathPainter::DrawPathOnField" -> 26; switchValue | switchValue == "PathPainter::PathPainter::Abort" || switchValue == "PathPainter::PathPainter::Reset" -> 27; switchValue | switchValue == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked" -> 28; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::ClampField" -> 29; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::SetGridValue" -> 30; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::AddHill" -> 31; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::AddLine" -> 32; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::AddDisk" || switchValue == "MarchingSquares::MarchingSquaresBehavior::MaskDisk" -> 33; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::DrawField" -> 34; switchValue | switchValue == "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes" -> 35; switchValue | switchValue == "SnapToGrid::SnapObjectToVirtualGrid" -> 36; switchValue | switchValue == "PrimitiveDrawing::OutlineOpacity" -> 37; switchValue | switchValue == "PrimitiveDrawing::OutlineSize" -> 38; switchValue | switchValue == "PrimitiveDrawing::Rectangle" -> 39; switchValue | switchValue == "PrimitiveDrawing::FillOpacity" -> 40; switchValue | switchValue == "PrimitiveDrawing::OutlineColor" || switchValue == "PrimitiveDrawing::FillColor" || switchValue == "PrimitiveDrawing::LineV2" || switchValue == "PrimitiveDrawing::Line" || switchValue == "PrimitiveDrawing::Circle" -> 41; switchValue | switchValue == "Physics2::AddDistanceJoint" || switchValue == "Physics2::AddRevoluteJointBetweenTwoBodies" || switchValue == "Physics2::AddPrismaticJoint" || switchValue == "Physics2::AddPulleyJoint" || switchValue == "Physics2::AddGearJoint" || switchValue == "Physics2::AddWheelJoint" || switchValue == "Physics2::AddWeldJoint" || switchValue == "Physics2::AddRopeJoint" || switchValue == "Physics2::AddFrictionJoint" || switchValue == "Physics2::AddMotorJoint" -> 42; switchValue | switchValue == "Physics2::AddMouseJoint" -> 43; switchValue | switchValue == "Physics2::AddRevoluteJoint" -> 44; switchValue | switchValue == "Physics2::SetFixedRotation" -> 45; switchValue | switchValue == "Physics2::SetDynamic" -> 46; switchValue | switchValue == "Physics2::SetStatic" -> 47; switchValue | switchValue == "Physics2::LinearVelocityX" || switchValue == "Physics2::LinearVelocityY" -> 48; switchValue | switchValue == "Physics2::LinearVelocityAngle" -> 49; switchValue | switchValue == "Physics2::LinearDamping" -> 50; switchValue | switchValue == "Physics2::ApplyForce" -> 51; switchValue | switchValue == "Physics2::ApplyPolarImpulse" || switchValue == "Physics2::ApplyPolarForce" -> 52; switchValue | switchValue == "Physics2::ApplyTorque" -> 53; switchValue | switchValue == "Physics2::ApplyImpulse" -> 54; switchValue | switchValue == "Physics2::ApplyImpulseTowardPosition" -> 55; switchValue | switchValue == "Physics2::ApplyForceTowardPosition" -> 56; switchValue | switchValue == "ActivateBehavior" -> 57; switchValue | switchValue == "PanelSpriteButton::PanelSpriteButton::Activate" -> 58; switchValue | switchValue == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl" -> 59; switchValue | switchValue == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress" -> 60; switchValue | switchValue == "TileMap::SetAnimationSpeedScale" -> 61; switchValue | switchValue == "TileMap::SetDisplayMode" -> 62; switchValue | switchValue == "TileMap::SetLayerIndex" -> 63; switchValue | switchValue == "TileMap::SetTilemapJsonFile" -> 64; switchValue | switchValue == "TopDownMovementBehavior::IgnoreDefaultControls" -> 65; switchValue | switchValue == "TopDownMovementBehavior::MaxSpeed" || switchValue == "TopDownMovementBehavior::Deceleration" -> 66; switchValue | switchValue == "TopDownMovementBehavior::SimulateLeftKey" -> 67; switchValue | switchValue == "TopDownMovementBehavior::SimulateRightKey" -> 68; switchValue | switchValue == "TopDownMovementBehavior::SimulateUpKey" -> 69; switchValue | switchValue == "TopDownMovementBehavior::SimulateDownKey" -> 70; switchValue | switchValue == "TopDownMovementBehavior::SimulateControl" -> 71; switchValue | switchValue == "AdvancedJump::HorizontalDash::SimulateDashKey" -> 72; switchValue | switchValue == "AdvancedJump::DiveDash::SimulateDiveKey" -> 73; switchValue | switchValue == "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey" -> 74; switchValue | switchValue == "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey" -> 75; switchValue | switchValue == "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey" || switchValue == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey" -> 76; switchValue | switchValue == "PlatformBehavior::SimulateLeftKey" -> 77; switchValue | switchValue == "PlatformBehavior::SimulateRightKey" -> 78; switchValue | switchValue == "PlatformBehavior::SimulateUpKey" -> 79; switchValue | switchValue == "PlatformBehavior::SimulateDownKey" -> 80; switchValue | switchValue == "PlatformBehavior::SimulateLadderKey" -> 81; switchValue | switchValue == "PlatformBehavior::SimulateJumpKey" -> 82; switchValue | switchValue == "Tween::StopTween" -> 83; switchValue | switchValue == "Tween::TweenBehavior::AddObjectVariableTween3" -> 84; switchValue | switchValue == "Tween::TweenBehavior::AddObjectOpacityTween3" -> 85; switchValue | switchValue == "Tween::TweenBehavior::AddObjectOpacityTween2" || switchValue == "Tween::AddObjectOpacityTween" -> 86; switchValue | switchValue == "Tween::TweenBehavior::AddObjectScaleTween2" || switchValue == "Tween::AddObjectScaleTween" -> 87; switchValue | switchValue == "Tween::AddObjectAngleTween" -> 88; switchValue | switchValue == "Tween::TweenBehavior::AddObjectPositionTween2" || switchValue == "Tween::AddObjectPositionTween" -> 89; switchValue | switchValue == "Tween::TweenBehavior::AddObjectPositionXTween2" || switchValue == "Tween::TweenBehavior::AddObjectPositionYTween2" -> 90; switchValue | switchValue == "Tween::AddObjectPositionXTween" || switchValue == "Tween::AddObjectPositionYTween" -> 91; switchValue | switchValue == "SetCenter" || switchValue == "SetCenterX" || switchValue == "SetCenterY" -> 92; switchValue | switchValue == "PlatformBehavior::MaxSpeed" -> 93; switchValue | switchValue == "SpineObject::SpineObject::SetAnimation" -> 94; switchValue | switchValue == "ChangeAnimationSpeedScale" || switchValue == "AnimatableCapability::AnimatableBehavior::SetSpeedScale" -> 95; switchValue | switchValue == "Show" || switchValue == "Hide" -> 96; switchValue | switchValue == "PauseAnimation" || switchValue == "AnimatableCapability::AnimatableBehavior::PauseAnimation" -> 97; switchValue | switchValue == "PlayAnimation" || switchValue == "AnimatableCapability::AnimatableBehavior::PlayAnimation" -> 98; switchValue | switchValue == "ChangeSprite" -> 99; switchValue | switchValue == "ChangeAnimation" || switchValue == "AnimatableCapability::AnimatableBehavior::SetIndex" -> 100; switchValue | switchValue == "AnimatableCapability::AnimatableBehavior::SetName" || switchValue == "SetAnimationName" -> 101; switchValue | switchValue == "TextContainerCapability::TextContainerBehavior::SetValue" -> 102; switchValue | switchValue == "TextInput::TextInputObject::Focus" -> 103; switchValue | switchValue == "TextInput::TextInputObject::SetText" || switchValue == "TextObject::String" -> 104; switchValue | switchValue == "PlatformBehavior::JumpSpeed" -> 105; switchValue | switchValue == "PlatformBehavior::Gravity" -> 106; switchValue | switchValue == "PlatformBehavior::MaxFallingSpeed" -> 107; switchValue | switchValue == "PlatformBehavior::JumpSustainTime" -> 108; switchValue | switchValue == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight" -> 109; switchValue | switchValue == "PlatformerTrajectory::PlatformerEvaluator::DrawJump" -> 110; switchValue | switchValue == "PrimitiveDrawing::Drawer::ClearShapes" -> 111; switchValue | switchValue == "PlatformBehavior::SetCanJump" -> 112; switchValue | switchValue == "PlatformBehavior::SimulateControl" -> 113; switchValue | switchValue == "ChangeLayer" -> 114; switchValue | switchValue == "SetXY" || switchValue == "MettreXY" -> 115; switchValue | switchValue == "SetX" || switchValue == "SetY" || switchValue == "MettreX" || switchValue == "MettreY" -> 116; switchValue | switchValue == "VideoAction::Play" -> 117; switchValue | switchValue == "VideoAction::Pause" -> 118; switchValue | switchValue == "VideoAction::Mute" -> 119; switchValue | switchValue == "VideoAction::Loop" -> 120; switchValue | switchValue == "VideoAction::SetVolume" -> 121; switchValue | switchValue == "VideoAction::SetTime" -> 122; switchValue | switchValue == "ModVarObjet" || switchValue == "SetNumberObjectVariable" -> 123; switchValue | switchValue == "Bounce::Bounce::BounceOff" || switchValue == "Bounce::Bounce::BounceOffHorizontally" || switchValue == "Bounce::Bounce::BounceOffVertically" -> 124; switchValue | switchValue == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue" -> 125; switchValue | switchValue == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue" -> 126; switchValue | switchValue == "ResourceBar::ResourceBar::SetValue" -> 127; switchValue | switchValue == "AbilityBar::AbilityBar::AddAbility" -> 128; switchValue | switchValue == "AbilityBar::AbilityBar::SetLocked" -> 129; switchValue | switchValue == "AbilityBar::AbilityBar::SetHighlighted" -> 130; switchValue | switchValue == "AbilityBar::AbilityBar::ResetAllCooldowns" -> 131; switchValue | switchValue == "ScoreCounter::ScoreCounter::SetScore" -> 132; switchValue | switchValue == "PanelSpriteButton::PanelSpriteButton::SetLabelText" -> 133; switchValue | switchValue == "TextObject::Text::SetFontSize" -> 134; switchValue | switchValue == "TextObject::Scale" -> 135; switchValue | switchValue == "TextObject::WrappingWidth" -> 136; switchValue | switchValue == "BBText::SetWrappingWidth" -> 137; switchValue | switchValue == "BBText::SetColor" -> 138; switchValue | switchValue == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX" || switchValue == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY" || switchValue == "OrbitingObjects::OrbitingObjectEmitter::SetQuantity" || switchValue == "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed" || switchValue == "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed" || switchValue == "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects" -> 139; switchValue | switchValue == "ScalableCapability::ScalableBehavior::SetY" || switchValue == "ChangeScaleHeight" -> 140; switchValue | switchValue == "ScalableCapability::ScalableBehavior::SetX" || switchValue == "ChangeScaleWidth" -> 141; switchValue | switchValue == "ChangeScale" -> 142; switchValue | switchValue == "LevelSelector::LevelSelector::SetUnlockedLevelCount" -> 143; switchValue | switchValue == "LevelSelector::LevelSelector::SetStarsFromArray" -> 144; switchValue | switchValue == "LevelSelector::LevelSelector::GoToPageOfLevel" -> 145; switchValue | switchValue == "SetZOrder" || switchValue == "ChangePlan" -> 146; switchValue | switchValue == "Health::Health::Hit" -> 147; switchValue | switchValue == "Health::Health::SetHealth" -> 148; switchValue | switchValue == "Turret::Turret::MoveClockwise" -> 149; switchValue | switchValue == "Turret::Turret::MoveCounterClockwise" -> 150; switchValue | switchValue == "Turret::Turret::MoveToward" -> 151; switchValue | switchValue == "Turret::Turret::SetAimingAngleToward" -> 152; switchValue | switchValue == "Turret::Turret::SetAimingAngle" -> 153; switchValue | switchValue == "PutAroundObject" -> 154; switchValue | switchValue == "PutAroundPosition" -> 155; switchValue | switchValue == "MagneticEffect::MagneticEffect::StopAttraction" -> 156; switchValue | switchValue == "MagneticEffect::MagneticEffect::Attraction" -> 157; switchValue | switchValue == "RectangleMovement::RectangleMovement::ToogleClockwise" -> 158; switchValue | switchValue == "RectangleMovement::RectangleMovement::TeleportToCorner" -> 159; switchValue | switchValue == "RectangleMovement::RectangleMovement::SetLeft" || switchValue == "RectangleMovement::RectangleMovement::SetRight" || switchValue == "RectangleMovement::RectangleMovement::SetTop" || switchValue == "RectangleMovement::RectangleMovement::SetBottom" || switchValue == "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration" || switchValue == "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration" -> 160; switchValue | switchValue == "CurvedMovement::SpeedPathMovement::SetPath" -> 161; switchValue | switchValue == "CurvedMovement::SpeedPathMovement::SetPositionOnPath" -> 162; switchValue | switchValue == "CurvedMovement::SpeedPathMovement::AccelarateAt" -> 163; switchValue | switchValue == "TourneVers" || switchValue == "AddForceTowardObject" || switchValue == "AddForceVers" -> 164; switchValue | switchValue == "AddForceAL" -> 165; switchValue | switchValue == "AddForceXY" -> 166; switchValue | switchValue == "Delete" -> 167; switchValue | switchValue == "PauseObjectTimer" || switchValue == "UnPauseObjectTimer" -> 168; switchValue | switchValue == "RemoveObjectTimer" -> 169; switchValue | switchValue == "ResetObjectTimer" -> 170; switchValue | switchValue == "DrawPathfinding::DrawPathfinding::DrawPathfinding" -> 171; switchValue | switchValue == "PathfindingBehavior::MaxSpeed" -> 172; switchValue | switchValue == "CharacterMovement::ChooseAnimationDirection" -> 173; switchValue | switchValue == "NavMeshPathfinding::MoveTo" -> 174; switchValue | switchValue == "PathfindingBehavior::SetDestination" -> 175; switchValue | switchValue == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick" -> 176; switchValue | switchValue == "RotateTowardAngle" -> 177; switchValue | switchValue == "TiledUnitsBar::TiledUnitsBar::SetValue" -> 178; switchValue | switchValue == "TiledSpriteObject::XOffset" -> 179; switchValue | switchValue == "TiledSpriteObject::YOffset" -> 180; switchValue | switchValue == "SeparateFromObjects" -> 181; switchValue | switchValue == "AddForceTowardPosition" -> 182; switchValue | switchValue == "TourneVersPos" || switchValue == "RotateTowardPosition" -> 183; switchValue | switchValue == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked" -> 184; switchValue | switchValue == "DraggablePhysics::DraggablePhysics::SetMouseButton" -> 185; switchValue | switchValue == "DraggablePhysics::DraggablePhysics::ReleaseDrag" -> 186; switchValue | switchValue == "DraggablePhysics::DraggablePhysics::SetMaxForce" || switchValue == "DraggablePhysics::DraggablePhysics::SetFrequency" || switchValue == "DraggablePhysics::DraggablePhysics::SetDamping" -> 187; switchValue | switchValue == "FaceForward::FaceForward::SetRotationSpeed" -> 188; switchValue | switchValue == "PanelSpriteSlider::PanelSpriteSlider::SetValue" -> 189; switchValue | switchValue == "PanelSpriteSlider::PanelSpriteSlider::Activate" -> 190; switchValue | switchValue == "Checkbox::Checkbox::SetChecked" -> 191; switchValue | switchValue == "DraggableSliderControl::DraggableSliderControl::SetValue" -> 192; switchValue | switchValue == "DraggableSliderControl::DraggableSliderControl::SetValueMax" -> 193; switchValue | switchValue == "BitmapText::SetTint" -> 194; switchValue | switchValue == "BitmapText::BitmapTextObject::SetText" -> 195; switchValue | switchValue == "BehaviorRemapper::RemapForPlatformer::SetCustom" -> 196; switchValue | switchValue == "Recolorizer::SpriteRecolorizer::Recolorize" || switchValue == "Recolorizer::PanelSpriteRecolorizer::Recolorize" || switchValue == "Recolorizer::TiledSpriteRecolorizer::Recolorize" -> 197; switchValue | switchValue == "Recolorizer::SpriteRecolorizer::ResetColor" || switchValue == "Recolorizer::PanelSpriteRecolorizer::ResetColor" || switchValue == "Recolorizer::TiledSpriteRecolorizer::ResetColor" -> 198; switchValue | switchValue == "ChangeColor" -> 199; switchValue | switchValue == "ResizableCapability::ResizableBehavior::SetWidth" || switchValue == "ResizableCapability::ResizableBehavior::SetHeight" -> 200; switchValue | switchValue == "TiledSpriteObject::Width" -> 201; switchValue | switchValue == "OpacityCapability::OpacityBehavior::SetValue" || switchValue == "TiledSpriteObject::SetOpacity" || switchValue == "PanelSpriteButton::PanelSpriteButton::SetOpacity" || switchValue == "BitmapText::BitmapTextObject::SetOpacity" || switchValue == "Opacity" -> 202; switchValue | switchValue == "ScalableCapability::ScalableBehavior::SetValue" -> 203; switchValue | switchValue == "Rotate" -> 204; switchValue | switchValue == "ChangeDirection" || switchValue == "SetAngle" -> 205; switchValue | switchValue == "Arreter" || switchValue == "ClearForces" -> 206; switchValue | switchValue == "SetStringObjectVariable" -> 207; switchValue | switchValue == "CancellableDraggable::CancellableDraggable::CancelLastDragging" || switchValue == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS" -> 208; switchValue | switchValue == "Sticker::Sticker::Unstick" -> 209; switchValue | switchValue == "Sticker::Sticker::Stick" -> 210; switchValue | switchValue == "SetObjectVariableAsBoolean" || switchValue == "SetBooleanObjectVariable" -> 211; switchValue | switchValue == "ToggleObjectVariableAsBoolean" -> 212; switchValue | switchValue == "PushStringToObjectVariable" -> 213; switchValue | switchValue == "ObjectVariableRemoveAt" -> 214; switchValue | switchValue == "PushNumberToObjectVariable" -> 215; _ -> 216 }) :: Int
            when (switchStart_ <= 0) $ do
                hoisted_N271887 <- (GDInstruction.p this 1)
                hoisted_N271910 <- (GDInstruction.n this 2)
                Control.Monad.void (GDInstructionOperands.setCardId this layer (hoisted_N271887) (hoisted_N271910))
                throwIO JavaBreak
            when (switchStart_ <= 1) $ do
                jset priorId ((if ((jlength (jget (layer).gamepadTester)) == 0) then 1 else (jget ((jindex ((jget (layer).gamepadTester)) (0))).player)))
                hoisted_N272073 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget priorId)) 1)
                jset playerId ((jd2i hoisted_N272073))
                hoisted_N272164 <- (GDGamepadTester.new_7 (jget (this).base.state) (jget playerId) (jget (this).testerControls) (jget (this).testerWidth) (jget (this).testerHeight) (jget (this).testerSceneWidth) (jget (this).testerSceneHeight))
                jset (layer).gamepadTester ((jarrayFromList [hoisted_N272164]))
                Control.Monad.void (GDGameLayer.setTextGeometry layer (jget (this).testerWidth) (jget (this).testerHeight))
                throwIO JavaBreak
            when (switchStart_ <= 2) $ do
                Control.Monad.void (GDInstruction.putBomb this layer)
                throwIO JavaBreak
            when (switchStart_ <= 3) $ do
                Control.Monad.void (GDInstruction.bombContact this layer True)
                throwIO JavaBreak
            when (switchStart_ <= 4) $ do
                Control.Monad.void (GDInstruction.bombContact this layer False)
                throwIO JavaBreak
            when (switchStart_ <= 5) $ do
                do
                    sources <- (ArrayList.new_)
                    hoisted_N272615 <- (GDInstruction.p this 3)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N272615) sources)
                    hoisted_N272673 <- (GDInstruction.n this 2)
                    height <- jpure ((jd2i hoisted_N272673))
                    hoisted_N272734 <- (GDInstruction.n this 5)
                    lower <- jpure ((jd2i hoisted_N272734))
                    hoisted_N272795 <- (GDInstruction.n this 6)
                    upper <- jpure ((jd2i hoisted_N272795))
                    jpure (sources) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \source -> javaIteration (pure ()) $ do
                        hoisted_N272862 <- (GDInstructionState.stack ((jget (this).base.state)) layer)
                        hoisted_N272910 <- (GDInstructionState.stack ((jget (this).base.state)) (jget source))
                        Control.Monad.void (GDInstruction.moveStackRange (hoisted_N272862) height (hoisted_N272910) lower upper)
                    throwIO JavaBreak
            when (switchStart_ <= 6) $ do
                assignedValue <- (ArrayList.new_)
                jset additions (assignedValue)
                hoisted_N273079 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N273079) (jget additions))
                readIORef (this).newestStackMember >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jio (ArrayList.size ((jget additions)))) > 1)) $ do
                    hoisted_N273215 <- (ArrayList.size ((jget additions)))
                    Control.Monad.void (ArrayList.removeRange ((jget additions)) 0 (jint (hoisted_N273215 - 1)))
                assignedValue <- (GDInstructionState.stack ((jget (this).base.state)) layer)
                jset stack (assignedValue)
                jpure ((jget additions)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \addition -> javaIteration (pure ()) $ do
                    (ArrayList.contains ((jget stack)) (jget addition)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        Control.Monad.void (ArrayList.add ((jget stack)) (jget addition))
                throwIO JavaBreak
            when (switchStart_ <= 7) $ do
                assignedValue <- (ArrayList.new_)
                jset removals (assignedValue)
                hoisted_N273497 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N273497) (jget removals))
                Control.Monad.void (ArrayList.removeAll ((jio (GDInstructionState.stack ((jget (this).base.state)) layer))) (jget removals))
                throwIO JavaBreak
            when (switchStart_ <= 8) $ do
                Control.Monad.void (ArrayList.clear ((jio (GDInstructionState.stack ((jget (this).base.state)) layer))))
                throwIO JavaBreak
            when (switchStart_ <= 9) $ do
                do
                    cards <- (GDInstructionState.stack ((jget (this).base.state)) layer)
                    forM_ [(jint ((jio (ArrayList.size cards)) - 1)), (jint ((jio (ArrayList.size cards)) - 1)) + (-1) .. 0 + 1] $ \i -> javaIteration (pure ()) $ do
                        hoisted_N273820 <- jrandom
                        otherIndex <- jpure ((jd2i ((hoisted_N273820 * ((Prelude.fromIntegral ((jint (i + 1)))))))))
                        hoisted_N273908 <- (ArrayList.get cards i)
                        card <- jpure ((javaCast hoisted_N273908 :: GDGameLayer.GDGameLayer))
                        hoisted_N273997 <- (ArrayList.get cards otherIndex)
                        Control.Monad.void (ArrayList.set cards i (javaCast hoisted_N273997 :: GDGameLayer.GDGameLayer))
                        Control.Monad.void (ArrayList.set cards otherIndex card)
                    throwIO JavaBreak
            when (switchStart_ <= 10) $ do
                jset ((jget (layer).gdObject)).scaleX ((Prelude.negate (jget ((jget (layer).gdObject)).scaleX)))
                throwIO JavaBreak
            when (switchStart_ <= 11) $ do
                hoisted_N274358 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionState.flip ((jget (this).base.state)) layer (("yes" == (hoisted_N274358)) || ("true" == (jio (GDInstruction.p this 2)))))
                throwIO JavaBreak
            when (switchStart_ <= 12) $ do
                assignedValue <- (GDInstructionState.spawner ((jget (this).base.state)) layer)
                jset owner (assignedValue)
                hoisted_N274530 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget ((jget owner)).capacity)) 2)
                jset ((jget owner)).capacity ((jd2i hoisted_N274530))
                throwIO JavaBreak
            when (switchStart_ <= 13) $ do
                hoisted_N274622 <- (GDInstructionState.spawner ((jget (this).base.state)) layer)
                hoisted_N274690 <- (GDInstruction.n this 2)
                jset (hoisted_N274622).period ((jmax (0 :: Double) (hoisted_N274690)))
                throwIO JavaBreak
            when (switchStart_ <= 14) $ do
                Control.Monad.void (GDObjectSpawner.spawn ((jio (GDInstructionState.spawner ((jget (this).base.state)) layer))) (jget (this).base.state) layer (jindex ((jget (this).spawnTarget)) (0)))
                throwIO JavaBreak
            when (switchStart_ <= 15) $ do
                hoisted_N274901 <- (GDInstruction.p this 1)
                jset legacyFlip (((("yes" == (hoisted_N274901)) || ("oui" == (jio (GDInstruction.p this 1)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)) == "true")))
                hoisted_N275029 <- jpure ((jget (layer).gdObject))
                jset (hoisted_N275029).scaleX (((Prelude.abs (jget ((jget (layer).gdObject)).scaleX)) * ((Prelude.fromIntegral ((if (jget legacyFlip) then (Prelude.negate 1) else 1))))))
                throwIO JavaBreak
            when (switchStart_ <= 16) $ do
                hoisted_N275224 <- (GDInstruction.p this 2)
                jset flip (((("yes" == (hoisted_N275224)) || ("oui" == (jio (GDInstruction.p this 2)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)) == "true")))
                if (Data.List.isSuffixOf "FlipY" (jget (this).type_)) then do
                    hoisted_N275541 <- jpure ((jget (layer).gdObject))
                    jset (hoisted_N275541).scaleY (((Prelude.abs (jget ((jget (layer).gdObject)).scaleY)) * ((Prelude.fromIntegral ((if (jget flip) then (Prelude.negate 1) else 1))))))
                else do
                    hoisted_N275394 <- jpure ((jget (layer).gdObject))
                    jset (hoisted_N275394).scaleX (((Prelude.abs (jget ((jget (layer).gdObject)).scaleX)) * ((Prelude.fromIntegral ((if (jget flip) then (Prelude.negate 1) else 1))))))
                throwIO JavaBreak
            when (switchStart_ <= 17) $ do
                Control.Monad.void (GDMarchingField.clear ((jget (layer).field)))
                throwIO JavaBreak
            when (switchStart_ <= 18) $ do
                hoisted_N275775 <- (GDInstruction.n this 2)
                hoisted_N275797 <- (GDMarchingField.cellHeight ((jget (layer).field)))
                Control.Monad.void (GDMarchingField.setCellSize ((jget (layer).field)) (hoisted_N275775) (hoisted_N275797))
                throwIO JavaBreak
            when (switchStart_ <= 19) $ do
                hoisted_N275884 <- (GDMarchingField.cellWidth ((jget (layer).field)))
                hoisted_N275914 <- (GDInstruction.n this 2)
                Control.Monad.void (GDMarchingField.setCellSize ((jget (layer).field)) (hoisted_N275884) (hoisted_N275914))
                throwIO JavaBreak
            when (switchStart_ <= 20) $ do
                hoisted_N275993 <- (GDInstruction.copySetting this 2)
                Control.Monad.void (GDMarchingField.setFillOutside ((jget (layer).field)) (hoisted_N275993))
                throwIO JavaBreak
            when (switchStart_ <= 21) $ do
                hoisted_N276072 <- (GDInstruction.n this 2)
                Control.Monad.void (GDMarchingField.setThreshold ((jget (layer).field)) (hoisted_N276072))
                throwIO JavaBreak
            when (switchStart_ <= 22) $ do
                do
                    fields <- (ArrayList.new_)
                    hoisted_N276201 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N276201) fields)
                    operation <- (GDInstruction.s this 4)
                    jpure (fields) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \field -> javaIteration (pure ()) $ do
                        (GDGameLayer.isDestroyed ((jget field))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                            Control.Monad.void (GDMarchingField.merge ((jget (layer).field)) (jget ((jget field)).field) operation)
                    throwIO JavaBreak
            when (switchStart_ <= 23) $ do
                hoisted_N276504 <- (GDInstruction.n this 2)
                hoisted_N276526 <- (GDInstruction.n this 3)
                Control.Monad.void (GDMarchingField.transform ((jget (layer).field)) (hoisted_N276504) (hoisted_N276526))
                throwIO JavaBreak
            when (switchStart_ <= 24) $ do
                hoisted_N276620 <- (GDInstruction.n this 2)
                hoisted_N276642 <- (GDInstruction.n this 3)
                hoisted_N276664 <- (GDInstruction.n this 4)
                hoisted_N276686 <- (GDInstruction.n this 5)
                Control.Monad.void (GDMarchingField.flood ((jget (layer).field)) (hoisted_N276620) (hoisted_N276642) (hoisted_N276664) (hoisted_N276686) (if (Prelude.null (jio (GDInstruction.p this 6))) then (0 :: Double) else (jio (GDInstruction.n this 6))) (Data.List.isSuffixOf "::UpsidedownFloodFrom" (jget (this).type_)))
                throwIO JavaBreak
            when (switchStart_ <= 25) $ do
                Control.Monad.void (GDMarchingField.initializeTerritory ((jget (layer).field)) (19 :: Double))
                throwIO JavaBreak
            when (switchStart_ <= 26) $ do
                do
                    (WeakHashMap.containsKey ((jget ((jget (this).base.state)).fieldPaths)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        throwIO JavaBreak
                    fields <- (ArrayList.new_)
                    hoisted_N277054 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N277054) fields)
                    jpure (fields) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \field -> javaIteration (pure ()) $ do
                        (GDGameLayer.isDestroyed ((jget field))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                            hoisted_N277145 <- (WeakHashMap.get ((jget ((jget (this).base.state)).fieldPaths)) layer)
                            Control.Monad.void (GDFieldPath.deposit (((javaCast hoisted_N277145 :: GDFieldPath.GDFieldPath))) (jget ((jget field)).field))
                    throwIO JavaBreak
            when (switchStart_ <= 27) $ do
                do
                    (WeakHashMap.containsKey ((jget ((jget (this).base.state)).fieldPaths)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        throwIO JavaBreak
                    hoisted_N277404 <- (WeakHashMap.get ((jget ((jget (this).base.state)).fieldPaths)) layer)
                    path <- jpure ((javaCast hoisted_N277404 :: GDFieldPath.GDFieldPath))
                    cursorX <- (GDInstructionOperands.number this "CursorX()")
                    cursorY <- (GDInstructionOperands.number this "CursorY()")
                    Control.Monad.void (GDFieldPath.reset path ((Data.List.isSuffixOf "::Reset" (jget (this).type_)) && (jio (GDInstructionState.pointerDown_j1 ((jget (this).base.state)) "Left"))) (cursorX) (cursorY))
                    Control.Monad.void (GDFieldPath.display path layer (cursorX) (cursorY))
                    throwIO JavaBreak
            when (switchStart_ <= 28) $ do
                hoisted_N277837 <- (GDInstructionState.checked ((jget (this).base.state)) layer)
                Control.Monad.void (GDInstructionState.setSwitch ((jget (this).base.state)) layer (Prelude.not hoisted_N277837))
                throwIO JavaBreak
            when (switchStart_ <= 29) $ do
                hoisted_N277933 <- (GDInstruction.n this 2)
                hoisted_N277955 <- (GDInstruction.n this 3)
                Control.Monad.void (GDMarchingField.clamp ((jget (layer).field)) (hoisted_N277933) (hoisted_N277955))
                throwIO JavaBreak
            when (switchStart_ <= 30) $ do
                hoisted_N278038 <- (GDInstruction.n this 2)
                hoisted_N278069 <- (GDInstruction.n this 3)
                hoisted_N278096 <- (GDInstruction.n this 4)
                Control.Monad.void (GDMarchingField.setGridValue ((jget (layer).field)) (jd2i hoisted_N278038) (jd2i hoisted_N278069) (hoisted_N278096))
                throwIO JavaBreak
            when (switchStart_ <= 31) $ do
                hoisted_N278175 <- (GDInstruction.n this 2)
                hoisted_N278197 <- (GDInstruction.n this 3)
                hoisted_N278219 <- (GDInstruction.n this 4)
                hoisted_N278241 <- (GDInstruction.n this 5)
                hoisted_N278263 <- (GDInstruction.n this 6)
                hoisted_N278285 <- (GDInstruction.n this 7)
                hoisted_N278307 <- (GDInstruction.s this 8)
                Control.Monad.void (GDMarchingField.hill ((jget (layer).field)) (hoisted_N278175) (hoisted_N278197) (hoisted_N278219) (hoisted_N278241) (hoisted_N278263) (hoisted_N278285) (hoisted_N278307))
                throwIO JavaBreak
            when (switchStart_ <= 32) $ do
                hoisted_N278387 <- (GDInstruction.n this 2)
                hoisted_N278409 <- (GDInstruction.n this 3)
                hoisted_N278431 <- (GDInstruction.n this 4)
                hoisted_N278453 <- (GDInstruction.n this 5)
                hoisted_N278475 <- (GDInstruction.n this 6)
                hoisted_N278497 <- (GDInstruction.n this 7)
                Control.Monad.void (GDMarchingField.stroke_j7 ((jget (layer).field)) (hoisted_N278387) (hoisted_N278409) (hoisted_N278431) (hoisted_N278453) (hoisted_N278475) (hoisted_N278497) False)
                throwIO JavaBreak
            when (switchStart_ <= 33) $ do
                assignedValue <- (GDInstruction.n this 2)
                jset diskX (assignedValue)
                assignedValue <- (GDInstruction.n this 3)
                jset diskY (assignedValue)
                hoisted_N278696 <- (GDInstruction.n this 4)
                hoisted_N278718 <- (GDInstruction.n this 5)
                Control.Monad.void (GDMarchingField.stroke_j8 ((jget (layer).field)) (jget diskX) (jget diskY) (jget diskX) (jget diskY) (hoisted_N278696) (hoisted_N278718) (Data.List.isSuffixOf "MaskDisk" (jget (this).type_)) ((Data.List.isSuffixOf "AddDisk" (jget (this).type_)) && ("Addition" == (jio (GDInstruction.s this 6)))))
                throwIO JavaBreak
            when (switchStart_ <= 34) $ do
                Control.Monad.void (GDMarchingField.draw ((jget (layer).field)))
                throwIO JavaBreak
            when (switchStart_ <= 35) $ do
                Control.Monad.void (GDMarchingField.updateHitboxes ((jget (layer).field)))
                throwIO JavaBreak
            when (switchStart_ <= 36) $ do
                do
                    cellWidth <- (GDInstruction.n this 2)
                    cellHeight <- (GDInstruction.n this 3)
                    when ((cellWidth <= ((0 :: Double))) || (cellHeight <= ((0 :: Double)))) $ do
                        throwIO JavaBreak
                    offsetX <- (GDInstruction.n this 4)
                    offsetY <- (GDInstruction.n this 5)
                    hoisted_N279374 <- (GDObject.x ((jget (layer).gdObject)))
                    x <- newIORef =<< jpure ((jint (Prelude.fromIntegral (jroundd ((cellWidth * (Prelude.fromIntegral (Prelude.floor ((((((Prelude.fromIntegral hoisted_N279374)) - offsetX)) / cellWidth) + 0.5) :: Integer) :: Double)) + offsetX)))) :: Int)
                    hoisted_N279566 <- (GDObject.y ((jget (layer).gdObject)))
                    y <- newIORef =<< jpure ((jint (Prelude.fromIntegral (jroundd ((cellHeight * (Prelude.fromIntegral (Prelude.floor ((((((Prelude.fromIntegral hoisted_N279566)) - offsetY)) / cellHeight) + 0.5) :: Integer) :: Double)) + offsetY)))) :: Int)
                    hoisted_N279698 <- (GDGameLayer.getZP layer)
                    Control.Monad.void (GDGameLayer.setPosition layer (jget x) (jget y) (hoisted_N279698))
                    Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
                    throwIO JavaBreak
            when (switchStart_ <= 37) $ do
                when (javaInstanceOf (jget (layer).primitiveDrawing) "GDPrimitiveDrawing") $ do
                    outline <- jpure ((javaCast (jget (layer).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))
                    hoisted_N279967 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget (outline).outlineOpacity)) 1)
                    jset (outline).outlineOpacity ((jmax (0) (jmin (255) (jd2i hoisted_N279967))))
                throwIO JavaBreak
            when (switchStart_ <= 38) $ do
                readIORef (this).drawingStyle >>= \javaGuardValue_ -> when (javaGuardValue_ && (javaInstanceOf (jget (layer).primitiveDrawing) "GDPrimitiveDrawing")) $ do
                    outlines <- jpure ((javaCast (jget (layer).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))
                    hoisted_N280236 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget (outlines).outlineSize)) 1)
                    jset (outlines).outlineSize ((jmax (0) (jd2i hoisted_N280236)))
                    throwIO JavaBreak
                hoisted_N280315 <- (GDGameLayer.control layer)
                hoisted_N280407 <- (GDGameLayer.control layer)
                hoisted_N280381 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget (hoisted_N280407).thickness)) 1)
                jset (hoisted_N280315).thickness ((jmax (0) (jint (Prelude.fromIntegral (jroundd (hoisted_N280381))))))
                throwIO JavaBreak
            when (switchStart_ <= 39) $ do
                readIORef (this).drawingStyle >>= \javaGuardValue_ -> when (javaGuardValue_ && (javaInstanceOf (jget (layer).primitiveDrawing) "GDPrimitiveDrawing")) $ do
                    rectangles <- jpure ((javaCast (jget (layer).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))
                    hoisted_N280624 <- jpure ((jget (rectangles).absolute))
                    ox <- jpure ((if hoisted_N280624 then (jio (GDGameLayer.getXP layer)) else 0))
                    hoisted_N280703 <- jpure ((jget (rectangles).absolute))
                    oy <- jpure ((if hoisted_N280703 then (jio (GDGameLayer.getYP layer)) else 0))
                    hoisted_N280791 <- (GDInstruction.n this 1)
                    hoisted_N280837 <- (GDInstruction.n this 2)
                    hoisted_N280883 <- (GDInstruction.n this 3)
                    hoisted_N280929 <- (GDInstruction.n this 4)
                    Control.Monad.void (GDPrimitiveDrawing.rectangle rectangles (jint ((jd2i hoisted_N280791) - ox)) (jint ((jd2i hoisted_N280837) - oy)) (jint ((jd2i hoisted_N280883) - ox)) (jint ((jd2i hoisted_N280929) - oy)))
                    throwIO JavaBreak
                Control.Monad.void (GDInstructionState.addViewControl ((jget (this).base.state)) layer)
                jset absolute (((javaInstanceOf (jget (layer).primitiveDrawing) "GDPrimitiveDrawing") && (jget (((javaCast (jget (layer).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))).absolute)))
                jset shiftX ((if (jget absolute) then (jio (GDGameLayer.getXP layer)) else 0))
                jset shiftY ((if (jget absolute) then (jio (GDGameLayer.getYP layer)) else 0))
                hoisted_N281223 <- (GDGameLayer.control layer)
                hoisted_N281254 <- (GDInstruction.n this 1)
                hoisted_N281300 <- (GDInstruction.n this 2)
                hoisted_N281346 <- (GDInstruction.n this 3)
                hoisted_N281392 <- (GDInstruction.n this 4)
                hoisted_N281438 <- (GDGameLayer.control layer)
                Control.Monad.void (GDViewControl.rectangle hoisted_N281223 (jint ((jd2i hoisted_N281254) - (jget shiftX))) (jint ((jd2i hoisted_N281300) - (jget shiftY))) (jint ((jd2i hoisted_N281346) - (jget shiftX))) (jint ((jd2i hoisted_N281392) - (jget shiftY))) (jget (hoisted_N281438).outline))
                throwIO JavaBreak
            when (switchStart_ <= 40) $ do
                readIORef (layer).field >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDMarchingField.eMPTY) $ do
                    hoisted_N281590 <- (GDMarchingField.fillOpacity ((jget (layer).field)))
                    hoisted_N281573 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral hoisted_N281590) 1)
                    Control.Monad.void (GDMarchingField.setFillOpacity ((jget (layer).field)) (jd2i hoisted_N281573))
                when (javaInstanceOf (jget (layer).primitiveDrawing) "GDPrimitiveDrawing") $ do
                    painter <- jpure ((javaCast (jget (layer).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))
                    hoisted_N281830 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget (painter).fillOpacity)) 1)
                    jset (painter).fillOpacity ((jmax (0) (jmin (255) (jd2i hoisted_N281830))))
                throwIO JavaBreak
            when (switchStart_ <= 41) $ do
                when (((jget (layer).field) /= GDMarchingField.eMPTY) && ((jget (this).type_) == "PrimitiveDrawing::FillColor")) $ do
                    hoisted_N282116 <- (GDInstruction.s this 1)
                    hoisted_N282098 <- (GDRichText.rgb (hoisted_N282116))
                    Control.Monad.void (GDMarchingField.setFillColor ((jget (layer).field)) (hoisted_N282098))
                    throwIO JavaBreak
                when (javaInstanceOf (jget (layer).primitiveDrawing) "GDPrimitiveDrawing") $ do
                    drawing <- jpure ((javaCast (jget (layer).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))
                    if (Data.List.isSuffixOf "Color" (jget (this).type_)) then do
                        rgb <- (GDInstruction.s this 1)
                        Control.Monad.void (GDPrimitiveDrawing.color drawing (Data.List.isSuffixOf "FillColor" (jget (this).type_)) (if (";;" == rgb) then 0 else (jio (GDRichText.rgb rgb))))
                    else do
                        hoisted_N282325 <- jpure ((jget (drawing).absolute))
                        originX <- jpure ((if hoisted_N282325 then (jio (GDGameLayer.getXP layer)) else 0))
                        hoisted_N282404 <- jpure ((jget (drawing).absolute))
                        originY <- jpure ((if hoisted_N282404 then (jio (GDGameLayer.getYP layer)) else 0))
                        circle <- jpure ((Data.List.isSuffixOf "Circle" (jget (this).type_)))
                        hoisted_N282583 <- (GDInstruction.n this 1)
                        hoisted_N282649 <- (GDInstruction.n this 2)
                        hoisted_N282880 <- (GDInstruction.n this (if circle then 3 else 5))
                        Control.Monad.void (GDPrimitiveDrawing.draw drawing circle (jint ((jint (Prelude.fromIntegral (jroundd (hoisted_N282583)))) - originX)) (jint ((jint (Prelude.fromIntegral (jroundd (hoisted_N282649)))) - originY)) (if circle then 0 else (jint ((jint (Prelude.fromIntegral (jroundd (jio (GDInstruction.n this 3))))) - originX))) (if circle then 0 else (jint ((jint (Prelude.fromIntegral (jroundd (jio (GDInstruction.n this 4))))) - originY))) (jint (Prelude.fromIntegral (jroundd (hoisted_N282880)))))
                throwIO JavaBreak
            when (switchStart_ <= 42) $ do
                if ("Physics2::AddGearJoint" == (jget (this).type_)) then do
                    assignedValue <- (GDPhysicsWorld.gear ((jio (GDInstructionState.physics ((jget (this).base.state))))) this)
                    jset jointId (assignedValue)
                else do
                    partners <- (ArrayList.new_)
                    hoisted_N283404 <- (GDInstruction.p this (if ("Physics2::AddMotorJoint" == (jget (this).type_)) then 2 else 4))
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N283404) partners)
                    (ArrayList.isEmpty partners) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        throwIO JavaBreak
                    hoisted_N283542 <- (GDInstructionState.physics ((jget (this).base.state)))
                    hoisted_N283570 <- jpure ((jget (this).type_))
                    hoisted_N283596 <- (GDInstructionOperands.sourceLayer this partners)
                    assignedValue <- (GDPhysicsWorld.connect hoisted_N283542 hoisted_N283570 layer (hoisted_N283596) this)
                    jset jointId (assignedValue)
                assignedValue <- (GDInstruction.p this (jint ((jlength (jget (this).parameters)) - 1)))
                jset output (assignedValue)
                when (((jget jointId) > 0) && (Prelude.not (Prelude.null (jget output)))) $ do
                    hoisted_N283856 <- jpure ((jget (this).base.scene))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N283856 (jget output) ((jget jointId)))
                throwIO JavaBreak
            when (switchStart_ <= 43) $ do
                hoisted_N283947 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N283985 <- (GDInstruction.n this 2)
                hoisted_N284007 <- (GDInstruction.n this 3)
                assignedValue <- (GDPhysicsWorld.mouse hoisted_N283947 layer (hoisted_N283985) (hoisted_N284007) (if (Prelude.null (jio (GDInstruction.p this 4))) then (500 :: Double) else (jio (GDInstruction.n this 4))) (if (Prelude.null (jio (GDInstruction.p this 5))) then (10 :: Double) else (jio (GDInstruction.n this 5))) (if (Prelude.null (jio (GDInstruction.p this 6))) then (1 :: Double) else (jio (GDInstruction.n this 6))))
                jset handle (assignedValue)
                when (Prelude.not (Prelude.null (jio (GDInstruction.p this 7)))) $ do
                    hoisted_N284312 <- jpure ((jget (this).base.scene))
                    hoisted_N284328 <- (GDInstruction.p this 7)
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N284312 (hoisted_N284328) ((jget handle)))
                throwIO JavaBreak
            when (switchStart_ <= 44) $ do
                (GDPhysicsWorld.ready ((jio (GDInstructionState.physics ((jget (this).base.state)))))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    Control.Monad.void (GDInstructionState.afterSeconds ((jget (this).base.state)) (0 :: Double) (jio (jnewInterfaceObject Runnable.registerInterface_ Runnable.fromHeader_ >>= anonymousGDInstruction0_ this)))
                    throwIO JavaBreak
                hoisted_N284669 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N284707 <- (GDInstruction.n this 2)
                hoisted_N284729 <- (GDInstruction.n this 3)
                hoisted_N284767 <- (GDInstruction.p this 4)
                hoisted_N284792 <- (GDInstruction.n this 5)
                hoisted_N284814 <- (GDInstruction.n this 6)
                hoisted_N284836 <- (GDInstruction.n this 7)
                hoisted_N284874 <- (GDInstruction.p this 8)
                hoisted_N284899 <- (GDInstruction.n this 9)
                hoisted_N284921 <- (GDInstruction.n this 10)
                assignedValue <- (GDPhysicsWorld.pivot hoisted_N284669 layer (hoisted_N284707) (hoisted_N284729) ("yes" == (hoisted_N284767)) (hoisted_N284792) (hoisted_N284814) (hoisted_N284836) ("yes" == (hoisted_N284874)) (hoisted_N284899) (hoisted_N284921))
                jset joint (assignedValue)
                when (Prelude.not (Prelude.null (jio (GDInstruction.p this 11)))) $ do
                    hoisted_N285019 <- jpure ((jget (this).base.scene))
                    hoisted_N285035 <- (GDInstruction.p this 11)
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N285019 (hoisted_N285035) ((jget joint)))
                throwIO JavaBreak
            when (switchStart_ <= 45) $ do
                hoisted_N285115 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N285174 <- (GDInstruction.p this 2)
                Control.Monad.void (GDPhysicsWorld.fixedRotation hoisted_N285115 layer (("yes" == (hoisted_N285174)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 46) $ do
                Control.Monad.void (GDPhysicsWorld.dynamic ((jio (GDInstructionState.physics ((jget (this).base.state))))) layer)
                throwIO JavaBreak
            when (switchStart_ <= 47) $ do
                Control.Monad.void (GDPhysicsWorld.stationaryMode ((jio (GDInstructionState.physics ((jget (this).base.state))))) layer)
                throwIO JavaBreak
            when (switchStart_ <= 48) $ do
                assignedValue <- (GDInstructionState.physics ((jget (this).base.state)))
                jset physics (assignedValue)
                jset velocityX ((Data.List.isSuffixOf "X" (jget (this).type_)))
                hoisted_N285533 <- (GDPhysicsWorld.velocity_j2 ((jget physics)) layer (jget velocityX))
                assignedValue <- (GDInstruction.speedValue this (hoisted_N285533) 2)
                jset v (assignedValue)
                Control.Monad.void (GDPhysicsWorld.velocity_j3 ((jget physics)) layer (if (jget velocityX) then (jget v) else (jio (GDPhysicsWorld.velocity_j2 ((jget physics)) layer True))) (if (jget velocityX) then (jio (GDPhysicsWorld.velocity_j2 ((jget physics)) layer False)) else (jget v)))
                throwIO JavaBreak
            when (switchStart_ <= 49) $ do
                hoisted_N285798 <- (GDInstruction.n this 2)
                jset radians (((hoisted_N285798) * pi / 180))
                assignedValue <- (GDInstruction.n this 3)
                jset velocity (assignedValue)
                hoisted_N285864 <- (GDInstructionState.physics ((jget (this).base.state)))
                Control.Monad.void (GDPhysicsWorld.velocity_j3 hoisted_N285864 layer ((jget velocity) * (Prelude.cos (jget radians))) ((jget velocity) * (Prelude.sin (jget radians))))
                throwIO JavaBreak
            when (switchStart_ <= 50) $ do
                hoisted_N286024 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N286079 <- (GDPhysicsWorld.damping_j1 ((jio (GDInstructionState.physics ((jget (this).base.state))))) layer)
                hoisted_N286062 <- (GDInstruction.speedValue this (hoisted_N286079) 2)
                Control.Monad.void (GDPhysicsWorld.damping_j2 hoisted_N286024 layer (hoisted_N286062))
                throwIO JavaBreak
            when (switchStart_ <= 51) $ do
                hoisted_N286171 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N286209 <- (GDInstruction.n this 2)
                hoisted_N286231 <- (GDInstruction.n this 3)
                hoisted_N286253 <- (GDInstruction.n this 4)
                hoisted_N286275 <- (GDInstruction.n this 5)
                Control.Monad.void (GDPhysicsWorld.forceAt hoisted_N286171 layer (hoisted_N286209) (hoisted_N286231) (hoisted_N286253) (hoisted_N286275))
                throwIO JavaBreak
            when (switchStart_ <= 52) $ do
                hoisted_N286364 <- (GDInstruction.n this 2)
                jset forceAngleRadians (((hoisted_N286364) * pi / 180))
                assignedValue <- (GDInstruction.n this 3)
                jset magnitude (assignedValue)
                if ((jget (this).type_) == "Physics2::ApplyPolarImpulse") then do
                    hoisted_N286662 <- (GDInstructionState.physics ((jget (this).base.state)))
                    hoisted_N286788 <- (GDInstruction.n this 4)
                    hoisted_N286810 <- (GDInstruction.n this 5)
                    Control.Monad.void (GDPhysicsWorld.impulseAt hoisted_N286662 layer ((Prelude.cos (jget forceAngleRadians)) * (jget magnitude)) ((Prelude.sin (jget forceAngleRadians)) * (jget magnitude)) (hoisted_N286788) (hoisted_N286810))
                else do
                    hoisted_N286472 <- (GDInstructionState.physics ((jget (this).base.state)))
                    hoisted_N286598 <- (GDInstruction.n this 4)
                    hoisted_N286620 <- (GDInstruction.n this 5)
                    Control.Monad.void (GDPhysicsWorld.forceAt hoisted_N286472 layer ((Prelude.cos (jget forceAngleRadians)) * (jget magnitude)) ((Prelude.sin (jget forceAngleRadians)) * (jget magnitude)) (hoisted_N286598) (hoisted_N286620))
                throwIO JavaBreak
            when (switchStart_ <= 53) $ do
                hoisted_N286869 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N286907 <- (GDInstruction.n this 2)
                Control.Monad.void (GDPhysicsWorld.torque hoisted_N286869 layer (hoisted_N286907))
                throwIO JavaBreak
            when (switchStart_ <= 54) $ do
                hoisted_N286963 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N287001 <- (GDInstruction.n this 2)
                hoisted_N287023 <- (GDInstruction.n this 3)
                hoisted_N287045 <- (GDInstruction.n this 4)
                hoisted_N287067 <- (GDInstruction.n this 5)
                Control.Monad.void (GDPhysicsWorld.impulseAt hoisted_N286963 layer (hoisted_N287001) (hoisted_N287023) (hoisted_N287045) (hoisted_N287067))
                throwIO JavaBreak
            when (switchStart_ <= 55) $ do
                hoisted_N287123 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N287161 <- (GDInstruction.n this 2)
                hoisted_N287183 <- (GDInstruction.n this 3)
                hoisted_N287205 <- (GDInstruction.n this 4)
                hoisted_N287227 <- (GDInstruction.n this 5)
                hoisted_N287249 <- (GDInstruction.n this 6)
                Control.Monad.void (GDPhysicsWorld.impulseToward hoisted_N287123 layer (hoisted_N287161) (hoisted_N287183) (hoisted_N287205) (hoisted_N287227) (hoisted_N287249))
                throwIO JavaBreak
            when (switchStart_ <= 56) $ do
                hoisted_N287305 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N287343 <- (GDInstruction.n this 2)
                hoisted_N287365 <- (GDInstruction.n this 3)
                hoisted_N287387 <- (GDInstruction.n this 4)
                hoisted_N287409 <- (GDInstruction.n this 5)
                hoisted_N287431 <- (GDInstruction.n this 6)
                Control.Monad.void (GDPhysicsWorld.force hoisted_N287305 layer (hoisted_N287343) (hoisted_N287365) (hoisted_N287387) (hoisted_N287409) (hoisted_N287431))
                throwIO JavaBreak
            when (switchStart_ <= 57) $ do
                hoisted_N287513 <- (GDInstruction.p this 2)
                jset enabled (((("yes" == (hoisted_N287513)) || ("oui" == (jio (GDInstruction.p this 2)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)) == "true")))
                if ("PlatformerObject" == (jio (GDInstruction.p this 1))) then do
                    Control.Monad.void (GDPlatformMotion.active ((jget ((jget (this).base.state)).platforms)) layer (jget enabled))
                else do
                    hoisted_N287711 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionState.enableBehavior ((jget (this).base.state)) layer (hoisted_N287711) (jget enabled))
                throwIO JavaBreak
            when (switchStart_ <= 58) $ do
                hoisted_N287908 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionState.enableBehavior ((jget (this).base.state)) layer "ButtonFSM" ((("yes" == (hoisted_N287908)) || ("oui" == (jio (GDInstruction.p this 1)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 59) $ do
                hoisted_N288108 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionState.enableBehavior ((jget (this).base.state)) layer "Joystick" (("yes" == (hoisted_N288108)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 60) $ do
                when ((javaInstanceOf (jget (layer).gdObject) "SoftJoystickInterface") && ((jio (GDInstructionState.startedTouches ((jget (this).base.state)))) > 0)) $ do
                    id <- (GDInstructionState.startedId ((jget (this).base.state)) 0)
                    Control.Monad.void (SoftJoystickInterface.setId (((javaCast (jget (layer).gdObject) :: SoftJoystickInterface.SoftJoystickInterface))) id)
                    hoisted_N288440 <- (GDInstructionState.touchCoordinate ((jget (this).base.state)) id True)
                    hoisted_N288487 <- jpure ((jget ((jget (layer).gdObject)).width))
                    hoisted_N288530 <- (GDInstructionState.touchCoordinate ((jget (this).base.state)) id False)
                    hoisted_N288577 <- jpure ((jget ((jget (layer).gdObject)).height))
                    hoisted_N288615 <- (GDGameLayer.getZP layer)
                    Control.Monad.void (GDGameLayer.setPosition layer (jint (hoisted_N288440 - (jidiv hoisted_N288487 2))) (jint (hoisted_N288530 - (jidiv hoisted_N288577 2))) (hoisted_N288615))
                    Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
                    Control.Monad.void (GDInstructionState.enableBehavior ((jget (this).base.state)) layer "Joystick" True)
                throwIO JavaBreak
            when (switchStart_ <= 61) $ do
                hoisted_N288765 <- jpure ((jget (layer).tiledScene))
                assignedValue <- (GDInstruction.adjusted_j2 this (jget ((jget (layer).tiledScene)).speed) 1)
                jset (hoisted_N288765).speed (assignedValue)
                throwIO JavaBreak
            when (switchStart_ <= 62) $ do
                hoisted_N288887 <- jpure ((jget (layer).tiledScene))
                assignedValue <- (GDInstruction.s this 1)
                jset (hoisted_N288887).mode (assignedValue)
                throwIO JavaBreak
            when (switchStart_ <= 63) $ do
                hoisted_N288972 <- jpure ((jget (layer).tiledScene))
                hoisted_N288998 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget ((jget (layer).tiledScene)).index)) 1)
                jset (hoisted_N288972).index ((jd2i hoisted_N288998))
                throwIO JavaBreak
            when (switchStart_ <= 64) $ do
                hoisted_N289103 <- jpure ((jget (layer).tiledScene))
                assignedValue <- (GDInstruction.p this 1)
                jset (hoisted_N289103).file (assignedValue)
                throwIO JavaBreak
            when (switchStart_ <= 65) $ do
                hoisted_N289191 <- jpure ((jget (this).base.state))
                hoisted_N289241 <- (GDInstruction.p this 2)
                Control.Monad.void (GDTopDownMotion.ignoreDefaultControls ((jget (hoisted_N289191).topDown)) layer (("yes" == (hoisted_N289241)) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)))))
                throwIO JavaBreak
            when (switchStart_ <= 66) $ do
                jset speedSetting ((Data.List.isSuffixOf "::MaxSpeed" (jget (this).type_)))
                assignedValue <- (GDTopDownMotion.setting ((jget ((jget (this).base.state)).topDown)) layer (jget speedSetting) (jget (this).initialMotionSetting))
                jset motionSetting (assignedValue)
                hoisted_N289494 <- jpure ((jget (this).base.state))
                hoisted_N289532 <- (GDInstruction.adjusted_j2 this (jget motionSetting) 2)
                Control.Monad.void (GDTopDownMotion.configure ((jget (hoisted_N289494).topDown)) layer (jget speedSetting) (hoisted_N289532))
                throwIO JavaBreak
            when (switchStart_ <= 67) $ do
                Control.Monad.void (GDTopDownMotion.control ((jget ((jget (this).base.state)).topDown)) layer "Left")
                throwIO JavaBreak
            when (switchStart_ <= 68) $ do
                Control.Monad.void (GDTopDownMotion.control ((jget ((jget (this).base.state)).topDown)) layer "Right")
                throwIO JavaBreak
            when (switchStart_ <= 69) $ do
                Control.Monad.void (GDTopDownMotion.control ((jget ((jget (this).base.state)).topDown)) layer "Up")
                throwIO JavaBreak
            when (switchStart_ <= 70) $ do
                Control.Monad.void (GDTopDownMotion.control ((jget ((jget (this).base.state)).topDown)) layer "Down")
                throwIO JavaBreak
            when (switchStart_ <= 71) $ do
                hoisted_N289928 <- jpure ((jget (this).base.state))
                hoisted_N289957 <- (GDInstruction.s this 2)
                Control.Monad.void (GDTopDownMotion.control ((jget (hoisted_N289928).topDown)) layer (hoisted_N289957))
                throwIO JavaBreak
            when (switchStart_ <= 72) $ do
                (GDInstructionState.enabled ((jget (this).base.state)) layer (jio (GDInstruction.p this 1))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (GDPlatformMotion.dash ((jget ((jget (this).base.state)).platforms)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 73) $ do
                (GDInstructionState.enabled ((jget (this).base.state)) layer (jio (GDInstruction.p this 1))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (GDPlatformMotion.dive ((jget ((jget (this).base.state)).platforms)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 74) $ do
                Control.Monad.void (GDHedgehogMotion.control ((jget ((jget (this).base.state)).hedgehog)) layer "Left")
                throwIO JavaBreak
            when (switchStart_ <= 75) $ do
                Control.Monad.void (GDHedgehogMotion.control ((jget ((jget (this).base.state)).hedgehog)) layer "Right")
                throwIO JavaBreak
            when (switchStart_ <= 76) $ do
                Control.Monad.void (GDHedgehogMotion.control ((jget ((jget (this).base.state)).hedgehog)) layer "Jump")
                throwIO JavaBreak
            when (switchStart_ <= 77) $ do
                Control.Monad.void (GDPlatformMotion.control ((jget ((jget (this).base.state)).platforms)) layer "Left")
                throwIO JavaBreak
            when (switchStart_ <= 78) $ do
                Control.Monad.void (GDPlatformMotion.control ((jget ((jget (this).base.state)).platforms)) layer "Right")
                throwIO JavaBreak
            when (switchStart_ <= 79) $ do
                Control.Monad.void (GDPlatformMotion.control ((jget ((jget (this).base.state)).platforms)) layer "Up")
                throwIO JavaBreak
            when (switchStart_ <= 80) $ do
                Control.Monad.void (GDPlatformMotion.control ((jget ((jget (this).base.state)).platforms)) layer "Down")
                throwIO JavaBreak
            when (switchStart_ <= 81) $ do
                Control.Monad.void (GDPlatformMotion.control ((jget ((jget (this).base.state)).platforms)) layer "Ladder")
                throwIO JavaBreak
            when (switchStart_ <= 82) $ do
                Control.Monad.void (GDPlatformMotion.control ((jget ((jget (this).base.state)).platforms)) layer "Jump")
                throwIO JavaBreak
            when (switchStart_ <= 83) $ do
                hoisted_N291040 <- jpure ((jget (this).base.state))
                hoisted_N291069 <- (GDInstruction.s this 2)
                hoisted_N291113 <- (GDInstruction.p this 3)
                Control.Monad.void (GDPositionTweens.stop ((jget (hoisted_N291040).tweens)) layer (hoisted_N291069) (("yes" == (hoisted_N291113)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 3)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 84) $ do
                hoisted_N291226 <- jpure ((jget (this).base.state))
                hoisted_N291255 <- (GDInstruction.s this 2)
                hoisted_N291294 <- (GDInstruction.p this 3)
                hoisted_N291278 <- (GDInstructionOperands.structurePath this (hoisted_N291294))
                hoisted_N291319 <- jpure ((jget (this).base.variables))
                hoisted_N291335 <- (GDInstruction.n this 4)
                hoisted_N291357 <- (GDInstruction.s this 5)
                hoisted_N291380 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N291430 <- (GDInstruction.n this 6)
                hoisted_N291480 <- (GDInstruction.p this 7)
                Control.Monad.void (GDPositionTweens.startVariable ((jget (hoisted_N291226).tweens)) layer (hoisted_N291255) (hoisted_N291278) hoisted_N291319 (hoisted_N291335) (hoisted_N291357) (hoisted_N291380) (jd2l ((((1000 :: Double)) * hoisted_N291430))) (("yes" == (hoisted_N291480)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 7)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 85) $ do
                hoisted_N291593 <- jpure ((jget (this).base.state))
                hoisted_N291622 <- (GDInstruction.s this 3)
                hoisted_N291645 <- (GDInstruction.n this 4)
                hoisted_N291667 <- (GDInstruction.s this 5)
                hoisted_N291690 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N291740 <- (GDInstruction.n this 6)
                hoisted_N291790 <- (GDInstruction.p this 7)
                Control.Monad.void (GDPositionTweens.startOpacity ((jget (hoisted_N291593).tweens)) layer (hoisted_N291622) (hoisted_N291645) (hoisted_N291667) (hoisted_N291690) (jd2l ((((1000 :: Double)) * hoisted_N291740))) (("yes" == (hoisted_N291790)) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 7)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 86) $ do
                hoisted_N291918 <- jpure ((jget (this).base.state))
                hoisted_N291947 <- (GDInstruction.s this 2)
                hoisted_N291970 <- (GDInstruction.n this 3)
                hoisted_N291992 <- (GDInstruction.s this 4)
                hoisted_N292015 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N292053 <- (GDInstruction.n this 5)
                hoisted_N292169 <- (GDInstruction.p this 6)
                Control.Monad.void (GDPositionTweens.startOpacity ((jget (hoisted_N291918).tweens)) layer (hoisted_N291947) (hoisted_N291970) (hoisted_N291992) (hoisted_N292015) (jd2l ((hoisted_N292053 * ((Prelude.fromIntegral ((if (Data.List.isSuffixOf "Tween2" (jget (this).type_)) then 1000 else 1))))))) ((("yes" == (hoisted_N292169)) || ("oui" == (jio (GDInstruction.p this 6)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 6)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 87) $ do
                hoisted_N292339 <- jpure ((jget (this).base.state))
                hoisted_N292368 <- (GDInstruction.s this 2)
                hoisted_N292391 <- (GDInstruction.n this 3)
                hoisted_N292413 <- (GDInstruction.n this 4)
                hoisted_N292435 <- (GDInstruction.s this 5)
                hoisted_N292458 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N292506 <- (GDInstruction.n this 6)
                hoisted_N292618 <- (GDInstruction.p this 7)
                Control.Monad.void (GDPositionTweens.startScale ((jget (hoisted_N292339).tweens)) layer (hoisted_N292368) (hoisted_N292391) (hoisted_N292413) (hoisted_N292435) (hoisted_N292458) (jroundd (hoisted_N292506 * ((Prelude.fromIntegral ((if (Data.List.isSuffixOf "Tween2" (jget (this).type_)) then 1000 else 1)))))) ((("yes" == (hoisted_N292618)) || ("oui" == (jio (GDInstruction.p this 7)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 7)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 88) $ do
                hoisted_N292773 <- jpure ((jget (this).base.state))
                hoisted_N292802 <- (GDInstruction.s this 2)
                hoisted_N292825 <- (GDInstruction.n this 3)
                hoisted_N292847 <- (GDInstruction.s this 4)
                hoisted_N292870 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N292899 <- (GDInstruction.n this 5)
                hoisted_N292947 <- (GDInstruction.p this 6)
                Control.Monad.void (GDPositionTweens.startAngle ((jget (hoisted_N292773).tweens)) layer (hoisted_N292802) (hoisted_N292825) (hoisted_N292847) (hoisted_N292870) (jd2l hoisted_N292899) (("yes" == (hoisted_N292947)) || ("oui" == (jio (GDInstruction.p this 6)))))
                throwIO JavaBreak
            when (switchStart_ <= 89) $ do
                hoisted_N293073 <- jpure ((jget (this).base.state))
                hoisted_N293102 <- (GDInstruction.s this 2)
                hoisted_N293125 <- (GDInstruction.n this 3)
                hoisted_N293147 <- (GDInstruction.n this 4)
                hoisted_N293169 <- (GDInstruction.s this 5)
                hoisted_N293192 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N293230 <- (GDInstruction.n this 6)
                hoisted_N293341 <- (GDInstruction.p this 7)
                Control.Monad.void (GDPositionTweens.startPosition ((jget (hoisted_N293073).tweens)) layer (hoisted_N293102) (hoisted_N293125) (hoisted_N293147) (hoisted_N293169) (hoisted_N293192) (jd2l ((hoisted_N293230 * ((Prelude.fromIntegral ((if (Data.List.isSuffixOf "Tween2" (jget (this).type_)) then 1000 else 1))))))) (("yes" == (hoisted_N293341)) || ("oui" == (jio (GDInstruction.p this 7)))))
                throwIO JavaBreak
            when (switchStart_ <= 90) $ do
                hoisted_N293467 <- jpure ((jget (this).base.state))
                hoisted_N293496 <- (GDInstruction.s this 2)
                hoisted_N293553 <- (GDInstruction.n this 3)
                hoisted_N293575 <- (GDInstruction.s this 4)
                hoisted_N293598 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N293636 <- (GDInstruction.n this 5)
                hoisted_N293703 <- (GDInstruction.p this 6)
                Control.Monad.void (GDPositionTweens.start ((jget (hoisted_N293467).tweens)) layer (hoisted_N293496) (Data.List.isSuffixOf "XTween2" (jget (this).type_)) (hoisted_N293553) (hoisted_N293575) (hoisted_N293598) (jd2l ((hoisted_N293636 * ((1000 :: Double))))) ((("yes" == (hoisted_N293703)) || ("oui" == (jio (GDInstruction.p this 6)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 6)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 91) $ do
                hoisted_N293873 <- jpure ((jget (this).base.state))
                hoisted_N293902 <- (GDInstruction.s this 2)
                hoisted_N293959 <- (GDInstruction.n this 3)
                hoisted_N293981 <- (GDInstruction.s this 4)
                hoisted_N294004 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N294033 <- (GDInstruction.n this 5)
                hoisted_N294081 <- (GDInstruction.p this 6)
                Control.Monad.void (GDPositionTweens.start ((jget (hoisted_N293873).tweens)) layer (hoisted_N293902) (Data.List.isSuffixOf "XTween" (jget (this).type_)) (hoisted_N293959) (hoisted_N293981) (hoisted_N294004) (jd2l hoisted_N294033) (("yes" == (hoisted_N294081)) || ("oui" == (jio (GDInstruction.p this 6)))))
                throwIO JavaBreak
            when (switchStart_ <= 92) $ do
                jset x ((if ((jget (this).type_) == "SetCenterY") then (jio (GDGameLayer.getXP layer)) else (jio (GDInstruction.centerPosition this (jio (GDGameLayer.getXP layer)) (jget ((jget (layer).gdObject)).width) 1))))
                jset y ((if ((jget (this).type_) == "SetCenterX") then (jio (GDGameLayer.getYP layer)) else (jio (GDInstruction.centerPosition this (jio (GDGameLayer.getYP layer)) (jget ((jget (layer).gdObject)).height) (if ((jget (this).type_) == "SetCenter") then 3 else 1)))))
                hoisted_N294566 <- (GDGameLayer.getZP layer)
                Control.Monad.void (GDGameLayer.setPosition layer (jget x) (jget y) (hoisted_N294566))
                Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
                throwIO JavaBreak
            when (switchStart_ <= 93) $ do
                hoisted_N294664 <- jpure ((jget (this).base.state))
                hoisted_N294710 <- (GDPlatformMotion.maximumSpeed ((jget ((jget (this).base.state)).platforms)) layer)
                hoisted_N294693 <- (GDInstruction.speedValue this (hoisted_N294710) 2)
                Control.Monad.void (GDPlatformMotion.setMaximumSpeed ((jget (hoisted_N294664).platforms)) layer (hoisted_N294693))
                throwIO JavaBreak
            when (switchStart_ <= 94) $ do
                hoisted_N294807 <- (GDInstruction.adjusted_j2 this (jf2d (jget ((jget (layer).gdObject)).animationMixingDuration)) 1)
                jset duration ((jd2f hoisted_N294807))
                when (jisFinite (jget duration)) $ do
                    hoisted_N294924 <- jpure ((jget (layer).gdObject))
                    jset (hoisted_N294924).animationMixingDuration ((jmax (0.0) (jget duration)))
                throwIO JavaBreak
            when (switchStart_ <= 95) $ do
                hoisted_N295038 <- jpure ((jget (layer).gdObject))
                hoisted_N295081 <- jpure ((jget ((jget (layer).gdObject)).timeScale))
                hoisted_N295064 <- (GDInstruction.speedValue this (jf2d hoisted_N295081) (if ("ChangeAnimationSpeedScale" == (jget (this).type_)) then 1 else 2))
                jset (hoisted_N295038).timeScale ((jd2f hoisted_N295064))
                throwIO JavaBreak
            when (switchStart_ <= 96) $ do
                Control.Monad.void (GDGameLayer.setVisible layer ((jget (this).type_) == "Show"))
                throwIO JavaBreak
            when (switchStart_ <= 97) $ do
                Control.Monad.void (GDGameLayer.pauseAnimation layer)
                throwIO JavaBreak
            when (switchStart_ <= 98) $ do
                jset (layer).animationPaused (False)
                throwIO JavaBreak
            when (switchStart_ <= 99) $ do
                hoisted_N295444 <- (GDInstruction.n this 2)
                Control.Monad.void (GDGameLayer.changeFrame layer (jd2i hoisted_N295444))
                throwIO JavaBreak
            when (switchStart_ <= 100) $ do
                jset animationOperand ((if ("ChangeAnimation" == (jget (this).type_)) then 2 else 3))
                when (("=" == (jio (GDInstruction.p this (jint ((jget animationOperand) - 1))))) && (Data.List.isPrefixOf "\"" (jio (GDInstruction.p this (jget animationOperand))))) $ do
                    (GDObject.setAnimation ((jget (layer).gdObject)) (jio (GDObject.getAnimation ((jget (layer).gdObject)) (jio (GDInstruction.s this (jget animationOperand)))))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        Control.Monad.void (GDGameLayer.resetAnimation layer)
                    throwIO JavaBreak
                jset oldAnimation ((jget ((jget (layer).gdObject)).animation))
                hoisted_N295872 <- (GDInstruction.n this (jget animationOperand))
                jset change ((jd2i hoisted_N295872))
                case (jio (GDInstruction.p this (jint ((jget animationOperand) - 1)))) of
                    switchValue | switchValue == "+" -> do
                        jset nextAnimation ((jint ((jget oldAnimation) + (jget change))))
                        pure ()
                    switchValue | switchValue == "-" -> do
                        jset nextAnimation ((jint ((jget oldAnimation) - (jget change))))
                        pure ()
                    switchValue | switchValue == "*" -> do
                        jset nextAnimation ((jint ((jget oldAnimation) * (jget change))))
                        pure ()
                    switchValue | switchValue == "/" -> do
                        readIORef change >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
                            javaReturn (())
                        jset nextAnimation ((jidiv (jget oldAnimation) (jget change)))
                        pure ()
                    _ -> do
                        jset nextAnimation ((jget change))
                (GDObject.setAnimationByIndex ((jget (layer).gdObject)) (jget nextAnimation)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (GDGameLayer.resetAnimation layer)
                throwIO JavaBreak
            when (switchStart_ <= 101) $ do
                jset nameIndex ((if ((jget (this).type_) == "SetAnimationName") then 1 else 3))
                (GDObject.setAnimation ((jget (layer).gdObject)) (jio (GDObject.getAnimation ((jget (layer).gdObject)) (jio (GDInstruction.s this (jget nameIndex)))))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (GDGameLayer.resetAnimation layer)
                throwIO JavaBreak
            when (switchStart_ <= 102) $ do
                hoisted_N296615 <- (GDInstruction.s this 3)
                Control.Monad.void (GDGameLayer.setText layer (hoisted_N296615))
                throwIO JavaBreak
            when (switchStart_ <= 103) $ do
                Control.Monad.void (GDTextInputFocus.focus ((jio (GDTextInputFocus.getInstance))) layer)
                throwIO JavaBreak
            when (switchStart_ <= 104) $ do
                hoisted_N296784 <- (GDInstruction.p this 1)
                Control.Monad.void (GDGameLayer.setText layer (if ("+" == (hoisted_N296784)) then (jconcatStrings [((jio (GDGameLayer.text layer))), ((jio (GDInstruction.s this 2)))]) else (jio (GDInstruction.s this 2))))
                throwIO JavaBreak
            when (switchStart_ <= 105) $ do
                hoisted_N296927 <- jpure ((jget (this).base.state))
                hoisted_N296973 <- (GDPlatformMotion.jumpSpeed_j1 ((jget ((jget (this).base.state)).platforms)) layer)
                hoisted_N296956 <- (GDInstruction.adjusted_j2 this (hoisted_N296973) 2)
                Control.Monad.void (GDPlatformMotion.jumpSpeed_j2 ((jget (hoisted_N296927).platforms)) layer (hoisted_N296956))
                throwIO JavaBreak
            when (switchStart_ <= 106) $ do
                hoisted_N297076 <- jpure ((jget (this).base.state))
                hoisted_N297122 <- (GDPlatformMotion.gravity_j1 ((jget ((jget (this).base.state)).platforms)) layer)
                hoisted_N297105 <- (GDInstruction.adjusted_j2 this (hoisted_N297122) 2)
                Control.Monad.void (GDPlatformMotion.gravity_j2 ((jget (hoisted_N297076).platforms)) layer (hoisted_N297105))
                throwIO JavaBreak
            when (switchStart_ <= 107) $ do
                hoisted_N297225 <- jpure ((jget (this).base.state))
                hoisted_N297271 <- (GDPlatformMotion.maxFall_j1 ((jget ((jget (this).base.state)).platforms)) layer)
                hoisted_N297254 <- (GDInstruction.adjusted_j2 this (hoisted_N297271) 2)
                Control.Monad.void (GDPlatformMotion.maxFall_j2 ((jget (hoisted_N297225).platforms)) layer (hoisted_N297254))
                throwIO JavaBreak
            when (switchStart_ <= 108) $ do
                hoisted_N297374 <- jpure ((jget (this).base.state))
                hoisted_N297420 <- (GDPlatformMotion.sustain_j1 ((jget ((jget (this).base.state)).platforms)) layer)
                hoisted_N297403 <- (GDInstruction.adjusted_j2 this (hoisted_N297420) 2)
                Control.Monad.void (GDPlatformMotion.sustain_j2 ((jget (hoisted_N297374).platforms)) layer (hoisted_N297403))
                throwIO JavaBreak
            when (switchStart_ <= 109) $ do
                hoisted_N297523 <- jpure ((jget (this).base.state))
                hoisted_N297552 <- (GDInstruction.n this 2)
                Control.Monad.void (GDPlatformMotion.jumpHeight ((jget (hoisted_N297523).platforms)) layer (hoisted_N297552))
                throwIO JavaBreak
            when (switchStart_ <= 110) $ do
                do
                    jumpPainters <- (ArrayList.new_)
                    hoisted_N297681 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N297681) jumpPainters)
                    jpure (jumpPainters) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \jumpPainter -> javaIteration (pure ()) $ do
                        when (javaInstanceOf (jget ((jget jumpPainter)).primitiveDrawing) "GDPrimitiveDrawing") $ do
                            Control.Monad.void (GDPlatformMotion.drawJump ((jget ((jget (this).base.state)).platforms)) layer (javaCast (jget ((jget jumpPainter)).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))
                    throwIO JavaBreak
            when (switchStart_ <= 111) $ do
                when (javaInstanceOf (jget (layer).primitiveDrawing) "GDPrimitiveDrawing") $ do
                    Control.Monad.void (GDPrimitiveDrawing.clearShapes (((javaCast (jget (layer).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))))
                throwIO JavaBreak
            when (switchStart_ <= 112) $ do
                Control.Monad.void (GDPlatformMotion.allowJump ((jget ((jget (this).base.state)).platforms)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 113) $ do
                hoisted_N298135 <- jpure ((jget (this).base.state))
                hoisted_N298164 <- (GDInstruction.s this 2)
                Control.Monad.void (GDPlatformMotion.control ((jget (hoisted_N298135).platforms)) layer (hoisted_N298164))
                throwIO JavaBreak
            when (switchStart_ <= 114) $ do
                do
                    destination <- (GDInstruction.s this 1)
                    anyType <- jpure ((jget (layer).gdObject))
                    when (destination == (jget (anyType).gdLayerName)) $ do
                        throwIO JavaBreak
                    offset <- (GDInstructionState.layerDepthOffset ((jget (this).base.state)) destination)
                    jset (anyType).gdLayerName (jforceString (destination))
                    when ((offset > 200) || ((jget (anyType).placementDepthBase) > 200)) $ do
                        logical <- jpure ((jint ((jget (anyType).zOrder) - (jget (anyType).placementDepthBase))))
                        jset (anyType).placementDepthBase (offset)
                        jset (anyType).zOrder ((jint (logical + offset)))
                        (GDGameLayer.getZP layer) >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget (anyType).zOrder)) $ do
                            hoisted_N298804 <- (GDGameLayer.getXP layer)
                            hoisted_N298823 <- (GDGameLayer.getYP layer)
                            Control.Monad.void (GDGameLayer.setPosition layer (hoisted_N298804) (hoisted_N298823) (jget (anyType).zOrder))
                            Control.Monad.void (GDInstructionState.updateDepth ((jget (this).base.state)) layer)
                    throwIO JavaBreak
            when (switchStart_ <= 115) $ do
                when (("+" == (jio (GDInstruction.p this 1))) && ("+" == (jio (GDInstruction.p this 3)))) $ do
                    hoisted_N299075 <- jpure ((jget (this).base.state))
                    hoisted_N299104 <- (GDInstruction.n this 2)
                    hoisted_N299126 <- (GDInstruction.n this 4)
                    Control.Monad.void (GDEventForces.moveBy ((jget (hoisted_N299075).eventForces)) layer (hoisted_N299104) (hoisted_N299126) (jget ((jget ((jget (this).base.util)).globalsGameTickTimeDelayHelper)).timeDelta))
                    throwIO JavaBreak
                hoisted_N299217 <- (GDInstruction.n this 2)
                hoisted_N299267 <- (GDInstruction.p this 1)
                jset nextX ((jd2i ((hoisted_N299217 * ((Prelude.fromIntegral ((if ("*" == (hoisted_N299267)) then (jio (GDObject.x ((jget (layer).gdObject)))) else 1))))))))
                hoisted_N299362 <- (GDInstruction.n this 4)
                hoisted_N299412 <- (GDInstruction.p this 3)
                jset nextY ((jd2i ((hoisted_N299362 * ((Prelude.fromIntegral ((if ("*" == (hoisted_N299412)) then (jio (GDObject.y ((jget (layer).gdObject)))) else 1))))))))
                Control.Monad.void (GDObject.setX ((jget (layer).gdObject)) (jget nextX))
                Control.Monad.void (GDObject.setY ((jget (layer).gdObject)) (jget nextY))
                Control.Monad.void (GDGameLayer.updatePosition layer)
                throwIO JavaBreak
            when (switchStart_ <= 116) $ do
                jset horizontal ((((jget (this).type_) == "MettreX") || ((jget (this).type_) == "SetX")))
                jset current ((if (jget horizontal) then (jio (GDObject.x ((jget (layer).gdObject)))) else (jio (GDObject.y ((jget (layer).gdObject))))))
                assignedValue <- (GDInstruction.n this 2)
                jset operand (assignedValue)
                case (jio (GDInstruction.p this 1)) of
                    switchValue | switchValue == "=" || switchValue == "" -> do
                        jset result ((jd2i (jget operand)))
                        pure ()
                    switchValue | switchValue == "+" -> do
                        jset result ((jd2i ((((Prelude.fromIntegral (jget current))) + (jget operand)))))
                        pure ()
                    switchValue | switchValue == "-" -> do
                        jset result ((jd2i ((((Prelude.fromIntegral (jget current))) - (jget operand)))))
                        pure ()
                    switchValue | switchValue == "*" -> do
                        jset result ((jd2i ((((Prelude.fromIntegral (jget current))) * (jget operand)))))
                        pure ()
                    switchValue | switchValue == "/" -> do
                        readIORef operand >>= \javaGuardValue_ -> when (javaGuardValue_ == ((0 :: Double))) $ do
                            javaReturn (())
                        jset result ((jd2i ((((Prelude.fromIntegral (jget current))) / (jget operand)))))
                        pure ()
                    _ -> do
                        hoisted_N300369 <- (GDInstruction.p this 1)
                        javaThrow ((JavaException "IllegalArgumentException" (hoisted_N300369)))
                readIORef horizontal >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    Control.Monad.void (GDObject.setX ((jget (layer).gdObject)) (jget result))
                else do
                    Control.Monad.void (GDObject.setY ((jget (layer).gdObject)) (jget result))
                Control.Monad.void (GDGameLayer.updatePosition layer)
                throwIO JavaBreak
            when (switchStart_ <= 117) $ do
                Control.Monad.void (GDVideoTimeline.play ((jget ((jget (layer).gdObject)).video)))
                throwIO JavaBreak
            when (switchStart_ <= 118) $ do
                Control.Monad.void (GDVideoTimeline.pause ((jget ((jget (layer).gdObject)).video)))
                throwIO JavaBreak
            when (switchStart_ <= 119) $ do
                hoisted_N300709 <- jpure ((jget (layer).gdObject))
                hoisted_N300754 <- (GDInstruction.p this 1)
                Control.Monad.void (GDVideoTimeline.mute ((jget (hoisted_N300709).video)) ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N300754)) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)))))
                throwIO JavaBreak
            when (switchStart_ <= 120) $ do
                hoisted_N300865 <- jpure ((jget (layer).gdObject))
                hoisted_N300910 <- (GDInstruction.p this 1)
                Control.Monad.void (GDVideoTimeline.loop_ ((jget (hoisted_N300865).video)) ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N300910)) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)))))
                throwIO JavaBreak
            when (switchStart_ <= 121) $ do
                hoisted_N301021 <- jpure ((jget (layer).gdObject))
                hoisted_N301062 <- (GDVideoTimeline.volume_j0 ((jget ((jget (layer).gdObject)).video)))
                hoisted_N301045 <- (GDInstruction.adjusted_j2 this (hoisted_N301062) 1)
                Control.Monad.void (GDVideoTimeline.volume_j1 ((jget (hoisted_N301021).video)) (hoisted_N301045))
                throwIO JavaBreak
            when (switchStart_ <= 122) $ do
                hoisted_N301157 <- jpure ((jget (layer).gdObject))
                hoisted_N301198 <- (GDVideoTimeline.time ((jget ((jget (layer).gdObject)).video)))
                hoisted_N301181 <- (GDInstruction.adjusted_j2 this (hoisted_N301198) 1)
                Control.Monad.void (GDVideoTimeline.seek ((jget (hoisted_N301157).video)) (hoisted_N301181))
                throwIO JavaBreak
            when (switchStart_ <= 123) $ do
                jset field (jforceString ((if (Data.List.isInfixOf "[" (jio (GDInstruction.p this 1))) then (jio (GDInstructionOperands.structurePath this (jio (GDInstruction.p this 1)))) else (jio (GDInstruction.p this 1)))))
                assignedValue <- (GDInstruction.n this 3)
                jset number (assignedValue)
                hoisted_N301476 <- (GDInstruction.p this 2)
                jset priorNumber ((if (("=" == (hoisted_N301476)) || (Prelude.not (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget (layer).gdObject) (jget field))))) then (0 :: Double) else (jio (Number.doubleValue (((javaCast (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (layer).gdObject) (jget field))) :: Number.Number)))))))
                case (jio (GDInstruction.p this 2)) of
                    switchValue | switchValue == "+" -> do
                        jset updated (((jget priorNumber) + (jget number)))
                        pure ()
                    switchValue | switchValue == "-" -> do
                        jset updated (((jget priorNumber) - (jget number)))
                        pure ()
                    switchValue | switchValue == "*" -> do
                        jset updated (((jget priorNumber) * (jget number)))
                        pure ()
                    switchValue | switchValue == "/" -> do
                        readIORef number >>= \javaGuardValue_ -> when (javaGuardValue_ == ((0 :: Double))) $ do
                            javaReturn (())
                        jset updated (((jget priorNumber) / (jget number)))
                        pure ()
                    _ -> do
                        jset updated ((jget number))
                hoisted_N302059 <- jpure ((jget (layer).gdObject))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N302059) (jget field) (Prelude.realToFrac (jget updated) :: Double))
                throwIO JavaBreak
            when (switchStart_ <= 124) $ do
                Control.Monad.void (GDInstruction.bounce this layer)
                throwIO JavaBreak
            when (switchStart_ <= 125) $ do
                hoisted_N302225 <- (GDGameLayer.control layer)
                hoisted_N302264 <- (GDViewControl.maximum ((jio (GDGameLayer.control layer))))
                hoisted_N302247 <- (GDInstruction.adjusted_j2 this (hoisted_N302264) 1)
                Control.Monad.void (GDViewControl.setMaximum hoisted_N302225 (hoisted_N302247))
                throwIO JavaBreak
            when (switchStart_ <= 126) $ do
                (GDViewControl.isMeter ((jget (layer).viewControl))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N302375 <- (GDGameLayer.control layer)
                    hoisted_N302414 <- (GDViewControl.value ((jio (GDGameLayer.control layer))))
                    hoisted_N302397 <- (GDInstruction.adjusted_j2 this (hoisted_N302414) 1)
                    Control.Monad.void (GDViewControl.setValue hoisted_N302375 (hoisted_N302397))
                    throwIO JavaBreak
                hoisted_N302503 <- (GDGameLayer.barValue layer)
                hoisted_N302486 <- (GDInstruction.adjusted_j2 this (hoisted_N302503) 1)
                Control.Monad.void (GDGameLayer.setBarValue layer (hoisted_N302486))
                throwIO JavaBreak
            when (switchStart_ <= 127) $ do
                hoisted_N302600 <- (GDGameLayer.barValue layer)
                hoisted_N302583 <- (GDInstruction.adjusted_j2 this (hoisted_N302600) 1)
                Control.Monad.void (GDGameLayer.setBarValue layer (hoisted_N302583))
                throwIO JavaBreak
            when (switchStart_ <= 128) $ do
                hoisted_N302689 <- (GDInstruction.s this 1)
                hoisted_N302712 <- (GDInstruction.s this 2)
                hoisted_N302735 <- (GDInstruction.s this 3)
                hoisted_N302758 <- (GDInstruction.s this 4)
                hoisted_N302781 <- (GDInstruction.n this 5)
                hoisted_N302807 <- (GDInstruction.n this 6)
                Control.Monad.void (GDAbilityBar.add ((jget (layer).abilities)) (hoisted_N302689) (hoisted_N302712) (hoisted_N302735) (hoisted_N302758) (hoisted_N302781) (jd2i hoisted_N302807))
                throwIO JavaBreak
            when (switchStart_ <= 129) $ do
                hoisted_N302891 <- (GDInstruction.s this 1)
                hoisted_N302940 <- (GDInstruction.p this 2)
                Control.Monad.void (GDAbilityBar.lock ((jget (layer).abilities)) (hoisted_N302891) ((("yes" == (hoisted_N302940)) || ("oui" == (jio (GDInstruction.p this 2)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 130) $ do
                hoisted_N303108 <- (GDInstruction.s this 1)
                hoisted_N303157 <- (GDInstruction.p this 2)
                Control.Monad.void (GDAbilityBar.highlight ((jget (layer).abilities)) (hoisted_N303108) ((("yes" == (hoisted_N303157)) || ("oui" == (jio (GDInstruction.p this 2)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 131) $ do
                Control.Monad.void (GDAbilityBar.reset ((jget (layer).abilities)))
                throwIO JavaBreak
            when (switchStart_ <= 132) $ do
                hoisted_N303387 <- (GDGameLayer.score layer)
                hoisted_N303370 <- (GDInstruction.adjusted_j2 this (hoisted_N303387) 1)
                Control.Monad.void (GDGameLayer.setScore layer (hoisted_N303370))
                throwIO JavaBreak
            when (switchStart_ <= 133) $ do
                (GDObject.setAnimation ((jget (layer).gdObject)) (jio (GDObject.getAnimation ((jget (layer).gdObject)) (jio (GDInstruction.s this 1))))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (GDGameLayer.resetAnimation layer)
                throwIO JavaBreak
            when (switchStart_ <= 134) $ do
                hoisted_N303604 <- (GDGameLayer.textStyle layer)
                hoisted_N303651 <- (GDGameLayer.textStyle layer)
                assignedValue <- (GDInstruction.adjusted_j2 this (jget (hoisted_N303651).fontPixels) 1)
                jset (hoisted_N303604).fontPixels (assignedValue)
                Control.Monad.void (GDRichText.refreshDimensions ((jio (GDGameLayer.textStyle layer))))
                throwIO JavaBreak
            when (switchStart_ <= 135) $ do
                hoisted_N303754 <- (GDGameLayer.textStyle layer)
                hoisted_N303819 <- (GDGameLayer.textStyle layer)
                hoisted_N303793 <- (GDInstruction.adjusted_j2 this (jget (hoisted_N303819).fontScale) 1)
                jset (hoisted_N303754).fontScale ((Prelude.abs (hoisted_N303793)))
                Control.Monad.void (GDRichText.refreshDimensions ((jio (GDGameLayer.textStyle layer))))
                throwIO JavaBreak
            when (switchStart_ <= 136) $ do
                hoisted_N303924 <- (GDGameLayer.textStyle layer)
                hoisted_N303971 <- (GDGameLayer.textStyle layer)
                assignedValue <- (GDInstruction.adjusted_j2 this (jget (hoisted_N303971).naturalWrap) 1)
                jset (hoisted_N303924).naturalWrap (assignedValue)
                Control.Monad.void (GDRichText.refreshDimensions ((jio (GDGameLayer.textStyle layer))))
                throwIO JavaBreak
            when (switchStart_ <= 137) $ do
                hoisted_N304074 <- (GDGameLayer.textStyle layer)
                hoisted_N304148 <- (GDGameLayer.textStyle layer)
                hoisted_N304122 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget (hoisted_N304148).wrap)) 1)
                jset (hoisted_N304074).wrap ((jmax (0) (jd2i hoisted_N304122)))
                throwIO JavaBreak
            when (switchStart_ <= 138) $ do
                hoisted_N304226 <- (GDGameLayer.textStyle layer)
                hoisted_N304265 <- (GDInstruction.s this 1)
                assignedValue <- (GDRichText.rgb (hoisted_N304265))
                jset (hoisted_N304226).color (assignedValue)
                throwIO JavaBreak
            when (switchStart_ <= 139) $ do
                Control.Monad.void (GDInstruction.orbit this layer)
                throwIO JavaBreak
            when (switchStart_ <= 140) $ do
                hoisted_N304471 <- jpure ((jget (layer).gdObject))
                hoisted_N304542 <- jpure ((jget ((jget (layer).gdObject)).scaleY))
                hoisted_N304525 <- (GDInstruction.adjusted_j2 this (jf2d hoisted_N304542) (if ((jget (this).type_) == "ChangeScaleHeight") then 1 else 2))
                jset (hoisted_N304471).scaleY ((jd2f (jmax (0 :: Double) (hoisted_N304525))))
                Control.Monad.void (GDGameLayer.setScalable layer)
                Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
                Control.Monad.void (GDGameLayer.updateSize layer)
                throwIO JavaBreak
            when (switchStart_ <= 141) $ do
                hoisted_N304822 <- jpure ((jget ((jget (layer).gdObject)).scaleX))
                hoisted_N304805 <- (GDInstruction.adjusted_j2 this (jf2d hoisted_N304822) (if ((jget (this).type_) == "ChangeScaleWidth") then 1 else 2))
                Control.Monad.void (GDGameLayer.setScaleWidth layer (jd2f (jmax (0 :: Double) (hoisted_N304805))))
                throwIO JavaBreak
            when (switchStart_ <= 142) $ do
                hoisted_N304952 <- (GDInstruction.n this 2)
                jset scaleValue ((jd2f hoisted_N304952))
                jset ((jget (layer).gdObject)).scaleX ((jget scaleValue))
                jset ((jget (layer).gdObject)).scaleY ((jget scaleValue))
                Control.Monad.void (GDGameLayer.updateSize layer)
                throwIO JavaBreak
            when (switchStart_ <= 143) $ do
                hoisted_N305139 <- jpure ((jget (layer).selector))
                hoisted_N305165 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget ((jget (layer).selector)).unlocked)) 1)
                jset (hoisted_N305139).unlocked ((jd2i hoisted_N305165))
                throwIO JavaBreak
            when (switchStart_ <= 144) $ do
                hoisted_N305277 <- (GDInstruction.p this 1)
                assignedValue <- (GDInstructionOperands.structurePath this (hoisted_N305277))
                jset starPath (assignedValue)
                hoisted_N305339 <- (GDInstructionOperands.owner this (jget starPath))
                assignedValue <- (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N305339) (jget starPath))
                jset stars (assignedValue)
                when (javaInstanceOf (jget stars) "") $ do
                    Control.Monad.void (GDLevelSelector.setStars ((jget (layer).selector)) (javaCast (jget stars) :: JavaArray (Any.Any)))
                throwIO JavaBreak
            when (switchStart_ <= 145) $ do
                hoisted_N305541 <- (GDInstruction.n this 1)
                Control.Monad.void (GDLevelSelector.goToLevel ((jget (layer).selector)) (jd2i hoisted_N305541))
                throwIO JavaBreak
            when (switchStart_ <= 146) $ do
                assignedValue <- (GDInstruction.n this 2)
                jset operandZ (assignedValue)
                hoisted_N305656 <- jpure ((jget (layer).gdObject))
                hoisted_N305706 <- (GDInstruction.p this 1)
                jset (hoisted_N305656).zOrder ((jd2i ((if ("+" == (hoisted_N305706)) then (((Prelude.fromIntegral (jget ((jget (layer).gdObject)).zOrder))) + (jget operandZ)) else (if ("-" == (jio (GDInstruction.p this 1))) then (((Prelude.fromIntegral (jget ((jget (layer).gdObject)).zOrder))) - (jget operandZ)) else (jget operandZ))))))
                when ("=" == (jio (GDInstruction.p this 1))) $ do
                    jset ((jget (layer).gdObject)).zOrder ((jint ((jget ((jget (layer).gdObject)).zOrder) + (jget ((jget (layer).gdObject)).placementDepthBase))))
                (GDGameLayer.getZP layer) >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget ((jget (layer).gdObject)).zOrder)) $ do
                    hoisted_N306126 <- jpure ((jget ((jget (layer).gdObject)).zOrder))
                    hoisted_N306157 <- (GDGameLayer.getZP layer)
                    Control.Monad.void (GDGameLayer.moveDXYZ layer 0 0 (jint (hoisted_N306126 - hoisted_N306157)))
                    Control.Monad.void (GDInstructionState.updateDepth ((jget (this).base.state)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 147) $ do
                hoisted_N306262 <- jpure ((jget (this).healthDefaults))
                hoisted_N306288 <- (GDInstruction.p this 1)
                hoisted_N306322 <- (GDInstruction.n this 2)
                hoisted_N306344 <- (GDInstruction.p this 3)
                hoisted_N306367 <- (GDInstruction.p this 4)
                jset hitArgs ((jarrayFromList [(jtoObject hoisted_N306262), (jtoObject layer), (jtoObject hoisted_N306288), (jtoObject (Prelude.realToFrac (hoisted_N306322) :: Double)), (jtoObject hoisted_N306344), (jtoObject hoisted_N306367)]))
                hoisted_N306408 <- (HashMap.get ((jget (this).behaviorExpressions)) (jget (this).type_))
                Control.Monad.void (GDNode.processExtensionParams (((javaCast hoisted_N306408 :: GDNode.GDNode))) (jget hitArgs) (jnewArray (6) 0 :: JavaArray (Int)) (jnewArray (6) 0 :: JavaArray (Int64)) (jnewArray (6) 0.0 :: JavaArray (Float)))
                throwIO JavaBreak
            when (switchStart_ <= 148) $ do
                hoisted_N306593 <- (GDInstruction.p this 1)
                hoisted_N306627 <- (GDInstruction.n this 2)
                jset healthArgs ((jarrayFromList [(jtoObject ""), (jtoObject layer), (jtoObject hoisted_N306593), (jtoObject (Prelude.realToFrac (hoisted_N306627) :: Double))]))
                hoisted_N306667 <- (HashMap.get ((jget (this).behaviorExpressions)) (jget (this).type_))
                Control.Monad.void (GDNode.processExtensionParams (((javaCast hoisted_N306667 :: GDNode.GDNode))) (jget healthArgs) (jnewArray (4) 0 :: JavaArray (Int)) (jnewArray (4) 0 :: JavaArray (Int64)) (jnewArray (4) 0.0 :: JavaArray (Float)))
                throwIO JavaBreak
            when (switchStart_ <= 149) $ do
                hoisted_N306861 <- (GDInstruction.p this 1)
                Control.Monad.void (GDTurret.moveClockwise ((jio (GDObject.turret ((jget (layer).gdObject)) (hoisted_N306861)))))
                throwIO JavaBreak
            when (switchStart_ <= 150) $ do
                hoisted_N306951 <- (GDInstruction.p this 1)
                Control.Monad.void (GDTurret.moveCounterClockwise ((jio (GDObject.turret ((jget (layer).gdObject)) (hoisted_N306951)))))
                throwIO JavaBreak
            when (switchStart_ <= 151) $ do
                hoisted_N307041 <- (GDInstruction.p this 1)
                hoisted_N307009 <- (GDObject.turret ((jget (layer).gdObject)) (hoisted_N307041))
                hoisted_N307068 <- jpure ((jget (layer).gdObject))
                hoisted_N307089 <- (GDInstruction.n this 2)
                hoisted_N307111 <- (GDInstruction.n this 3)
                hoisted_N307133 <- (GDInstruction.n this 4)
                Control.Monad.void (GDTurret.moveToward hoisted_N307009 (hoisted_N307068) (hoisted_N307089) (hoisted_N307111) (hoisted_N307133))
                throwIO JavaBreak
            when (switchStart_ <= 152) $ do
                hoisted_N307221 <- (GDInstruction.p this 1)
                hoisted_N307189 <- (GDObject.turret ((jget (layer).gdObject)) (hoisted_N307221))
                hoisted_N307258 <- (GDInstruction.n this 2)
                hoisted_N307280 <- (GDInstruction.n this 3)
                Control.Monad.void (GDTurret.aimToward hoisted_N307189 layer (hoisted_N307258) (hoisted_N307280))
                throwIO JavaBreak
            when (switchStart_ <= 153) $ do
                hoisted_N307368 <- (GDInstruction.p this 1)
                hoisted_N307336 <- (GDObject.turret ((jget (layer).gdObject)) (hoisted_N307368))
                hoisted_N307405 <- (GDInstruction.n this 2)
                Control.Monad.void (GDTurret.aim hoisted_N307336 layer (hoisted_N307405))
                throwIO JavaBreak
            when (switchStart_ <= 154) $ do
                do
                    centers <- (ArrayList.new_)
                    hoisted_N307534 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N307534) centers)
                    (ArrayList.isEmpty centers) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        throwIO JavaBreak
                    hoisted_N307631 <- (GDInstructionOperands.sourceLayer this centers)
                    pivot <- jpure ((jget (hoisted_N307631).gdObject))
                    radius <- (GDInstruction.n this 2)
                    hoisted_N307764 <- (GDInstruction.n this 3)
                    bearing <- jpure (((hoisted_N307764) * pi / 180))
                    hoisted_N307858 <- (GDObject.centerX pivot)
                    hoisted_N307937 <- jpure ((jget ((jget (layer).gdObject)).width))
                    hoisted_N308011 <- (GDObject.centerY pivot)
                    hoisted_N308090 <- jpure ((jget ((jget (layer).gdObject)).height))
                    hoisted_N308128 <- (GDGameLayer.getZP layer)
                    Control.Monad.void (GDGameLayer.setPosition layer (jint ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral hoisted_N307858)) + (radius * (Prelude.cos bearing)))))) - (jidiv hoisted_N307937 2))) (jint ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral hoisted_N308011)) + (radius * (Prelude.sin bearing)))))) - (jidiv hoisted_N308090 2))) (hoisted_N308128))
                    Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
                    throwIO JavaBreak
            when (switchStart_ <= 155) $ do
                do
                    radius <- (GDInstruction.n this 3)
                    hoisted_N308301 <- (GDInstruction.n this 4)
                    bearing <- jpure (((hoisted_N308301) * pi / 180))
                    hoisted_N308391 <- (GDInstruction.n this 1)
                    hoisted_N308470 <- jpure ((jget ((jget (layer).gdObject)).width))
                    hoisted_N308540 <- (GDInstruction.n this 2)
                    hoisted_N308619 <- jpure ((jget ((jget (layer).gdObject)).height))
                    hoisted_N308657 <- (GDGameLayer.getZP layer)
                    Control.Monad.void (GDGameLayer.setPosition layer (jint ((jint (Prelude.fromIntegral (jroundd (hoisted_N308391 + (radius * (Prelude.cos bearing)))))) - (jidiv hoisted_N308470 2))) (jint ((jint (Prelude.fromIntegral (jroundd (hoisted_N308540 + (radius * (Prelude.sin bearing)))))) - (jidiv hoisted_N308619 2))) (hoisted_N308657))
                    Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
                    throwIO JavaBreak
            when (switchStart_ <= 156) $ do
                Control.Monad.void (WeakHashMap.remove ((jget ((jget (this).base.state)).attracted)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 157) $ do
                assignedValue <- (ArrayList.new_)
                jset magnets (assignedValue)
                hoisted_N308856 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N308856) (jget magnets))
                (ArrayList.isEmpty ((jget magnets))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    throwIO JavaBreak
                assignedValue <- (GDInstructionOperands.sourceLayer this (jget magnets))
                jset magnet (assignedValue)
                hoisted_N308980 <- (GDObject.centerX ((jget ((jget magnet)).gdObject)))
                hoisted_N309010 <- (GDObject.centerX ((jget (layer).gdObject)))
                jset magneticX ((Prelude.fromIntegral (jint (hoisted_N308980 - hoisted_N309010))))
                hoisted_N309061 <- (GDObject.centerY ((jget ((jget magnet)).gdObject)))
                hoisted_N309091 <- (GDObject.centerY ((jget (layer).gdObject)))
                jset magneticY ((Prelude.fromIntegral (jint (hoisted_N309061 - hoisted_N309091))))
                jset separation ((jhypot (jget magneticX) (jget magneticY)))
                readIORef separation >>= \javaGuardValue_ -> when (javaGuardValue_ < (jio (GDInstruction.n this 3))) $ do
                    Control.Monad.void (WeakHashMap.put ((jget ((jget (this).base.state)).attracted)) layer (True))
                (WeakHashMap.containsKey ((jget ((jget (this).base.state)).attracted)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    if (((jget separation) == ((0 :: Double))) || (jio (GDInstruction.intersects layer (jget magnet)))) then do
                        Control.Monad.void (GDEventForces.stop ((jget ((jget (this).base.state)).eventForces)) layer)
                    else do
                        speed <- (GDInstruction.n this 4)
                        when (jisFinite speed) $ do
                            hoisted_N309541 <- jpure ((jget (this).base.state))
                            Control.Monad.void (GDEventForces.impulse ((jget (hoisted_N309541).eventForces)) layer ((Prelude.atan2 ((jget magneticY)) ((jget magneticX))) * 180 / pi) speed (jget ((jget ((jget (this).base.util)).globalsGameTickTimeDelayHelper)).timeDelta))
                    when (((Prelude.not ("yes" == (jio (GDInstruction.p this 5)))) && (Prelude.not (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 5)) == "true"))) && ((jget separation) >= (jio (GDInstruction.n this 3)))) $ do
                        Control.Monad.void (WeakHashMap.remove ((jget ((jget (this).base.state)).attracted)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 158) $ do
                Control.Monad.void (GDRectanglePath.toggle ((jget (layer).rectanglePath)))
                throwIO JavaBreak
            when (switchStart_ <= 159) $ do
                hoisted_N310064 <- (GDInstruction.s this 2)
                Control.Monad.void (GDRectanglePath.corner ((jget (layer).rectanglePath)) (hoisted_N310064))
                throwIO JavaBreak
            when (switchStart_ <= 160) $ do
                hoisted_N310292 <- (GDInstruction.n this 2)
                Control.Monad.void (GDRectanglePath.set ((jget (layer).rectanglePath)) (Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) ':') + 1)) (jget (this).type_)) (hoisted_N310292))
                throwIO JavaBreak
            when (switchStart_ <= 161) $ do
                hoisted_N310358 <- jpure ((jget (this).base.state))
                hoisted_N310387 <- (GDInstruction.s this 2)
                hoisted_N310431 <- (GDInstruction.p this 4)
                Control.Monad.void (GDCurvePath.assign ((jget (hoisted_N310358).curves)) layer (hoisted_N310387) (("yes" == (hoisted_N310431)) || ("true" == (jio (GDInstruction.p this 4)))))
                throwIO JavaBreak
            when (switchStart_ <= 162) $ do
                hoisted_N310542 <- jpure ((jget (this).base.state))
                hoisted_N310571 <- (GDInstruction.n this 3)
                Control.Monad.void (GDCurvePath.position ((jget (hoisted_N310542).curves)) layer (hoisted_N310571))
                throwIO JavaBreak
            when (switchStart_ <= 163) $ do
                hoisted_N310637 <- jpure ((jget (this).base.state))
                hoisted_N310666 <- (GDInstruction.n this 2)
                hoisted_N310688 <- (GDInstruction.n this 3)
                Control.Monad.void (GDCurvePath.accelerate ((jget (hoisted_N310637).curves)) layer (hoisted_N310666) (hoisted_N310688))
                throwIO JavaBreak
            when (switchStart_ <= 164) $ do
                assignedValue <- (ArrayList.new_)
                jset destinations (assignedValue)
                hoisted_N310807 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N310807) (jget destinations))
                (ArrayList.isEmpty ((jget destinations))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    throwIO JavaBreak
                hoisted_N310900 <- (ArrayList.get ((jget destinations)) 0)
                jset target ((jget (((javaCast hoisted_N310900 :: GDGameLayer.GDGameLayer))).gdObject))
                hoisted_N310987 <- (GDObject.centerY ((jget target)))
                hoisted_N311006 <- (GDObject.centerY ((jget (layer).gdObject)))
                hoisted_N311047 <- (GDObject.centerX ((jget target)))
                hoisted_N311066 <- (GDObject.centerX ((jget (layer).gdObject)))
                jset heading (((Prelude.atan2 ((Prelude.fromIntegral (jint (hoisted_N310987 - hoisted_N311006)))) ((Prelude.fromIntegral (jint (hoisted_N311047 - hoisted_N311066))))) * 180 / pi))
                when ("TourneVers" == (jget (this).type_)) $ do
                    when (((jio (GDObject.centerX ((jget target)))) /= (jio (GDObject.centerX ((jget (layer).gdObject))))) || ((jio (GDObject.centerY ((jget target)))) /= (jio (GDObject.centerY ((jget (layer).gdObject)))))) $ do
                        Control.Monad.void (GDObject.setAngle_j2 ((jget (layer).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral (jroundd (jget heading)) :: Int16)) layer)
                    throwIO JavaBreak
                (GDInstruction.n this 3) >>= \javaGuardValue_ -> if (javaGuardValue_ == ((0 :: Double))) then do
                    hoisted_N311691 <- jpure ((jget (this).base.state))
                    hoisted_N311729 <- (GDInstruction.n this 2)
                    Control.Monad.void (GDEventForces.impulse ((jget (hoisted_N311691).eventForces)) layer (jget heading) (hoisted_N311729) (jget ((jget ((jget (this).base.util)).globalsGameTickTimeDelayHelper)).timeDelta))
                else if (((jget (this).type_) == "AddForceTowardObject") && ("1" == (jio (GDInstruction.p this 3)))) then do
                    hoisted_N311600 <- jpure ((jget (this).base.state))
                    hoisted_N311638 <- (GDInstruction.n this 2)
                    Control.Monad.void (GDEventForces.add ((jget (hoisted_N311600).eventForces)) layer (jget heading) (hoisted_N311638))
                else do
                    hoisted_N311526 <- (GDInstruction.n this 2)
                    hoisted_N311548 <- (GDInstruction.n this 3)
                    Control.Monad.void (GDGameLayer.addForceUsingPolarCoordinates layer (jget heading) (hoisted_N311526) (hoisted_N311548))
                throwIO JavaBreak
            when (switchStart_ <= 165) $ do
                if (((((jget (this).accumulatedForce) || (jget (this).createdOrbitTarget)) || (Data.List.isInfixOf ".Value(" (jio (GDInstruction.p this 2))))) && ((jio (GDInstruction.n this 3)) /= ((0 :: Double)))) then do
                    hoisted_N312382 <- jpure ((jget (this).base.state))
                    hoisted_N312411 <- (GDInstruction.n this 1)
                    hoisted_N312433 <- (GDInstruction.n this 2)
                    Control.Monad.void (GDEventForces.add ((jget (hoisted_N312382).eventForces)) layer (hoisted_N312411) (hoisted_N312433))
                else if (((jio (GDInstruction.n this 3)) == ((0 :: Double))) && (Prelude.not (Data.List.isInfixOf "LinearVelocityAngle(" (jio (GDInstruction.p this 1))))) then do
                    hoisted_N312241 <- jpure ((jget (this).base.state))
                    hoisted_N312270 <- (GDInstruction.n this 1)
                    hoisted_N312292 <- (GDInstruction.n this 2)
                    Control.Monad.void (GDEventForces.impulse ((jget (hoisted_N312241).eventForces)) layer (hoisted_N312270) (hoisted_N312292) (jget ((jget ((jget (this).base.util)).globalsGameTickTimeDelayHelper)).timeDelta))
                else do
                    hoisted_N312167 <- (GDInstruction.n this 2)
                    hoisted_N312189 <- (GDInstruction.n this 3)
                    Control.Monad.void (GDGameLayer.addForceUsingPolarCoordinates layer (if (Data.List.isInfixOf "LinearVelocityAngle(" (jio (GDInstruction.p this 1))) then (Prelude.fromIntegral (jio (GDGameLayer.linearVelocityAngle layer))) else (jio (GDInstruction.n this 1))) (hoisted_N312167) (hoisted_N312189))
                throwIO JavaBreak
            when (switchStart_ <= 166) $ do
                assignedValue <- (GDInstruction.n this 1)
                jset forceX (assignedValue)
                assignedValue <- (GDInstruction.n this 2)
                jset forceY (assignedValue)
                if ("1" == (jio (GDInstruction.p this 3))) then do
                    Control.Monad.void (GDEventForces.setVelocity ((jget ((jget (this).base.state)).eventForces)) layer (jget forceX) (jget forceY))
                else do
                    hoisted_N312615 <- jpure ((jget (this).base.state))
                    hoisted_N312681 <- jpure ((jget (this).base.util))
                    hoisted_N312662 <- jpure ((jget ((jget (hoisted_N312681).globalsGameTickTimeDelayHelper)).timeDelta))
                    hoisted_N312699 <- (GDInstructionState.frameIndex ((jget (this).base.state)))
                    Control.Monad.void (GDEventForces.impulseXY_j5 ((jget (hoisted_N312615).eventForces)) layer (jget forceX) (jget forceY) (hoisted_N312662) (hoisted_N312699))
                throwIO JavaBreak
            when (switchStart_ <= 167) $ do
                readIORef (this).unlinkOnDelete >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (GDInstruction.unlinkAll layer)
                Control.Monad.void (GDInstructionState.forgetStroke ((jget (this).base.state)) layer)
                Control.Monad.void (GDFlock.remove ((jget ((jget (this).base.state)).flock)) layer)
                Control.Monad.void (GDGameLayer.setDestroyed layer True)
                throwIO JavaBreak
            when (switchStart_ <= 168) $ do
                hoisted_N313084 <- (GDInstruction.s this 1)
                Control.Monad.void (GDInstructionState.pauseObjectTimer ((jget (this).base.state)) layer (hoisted_N313084) ("PauseObjectTimer" == (jget (this).type_)))
                throwIO JavaBreak
            when (switchStart_ <= 169) $ do
                hoisted_N313203 <- (GDInstruction.s this 1)
                Control.Monad.void (GDInstructionState.removeObjectTimer ((jget (this).base.state)) layer (hoisted_N313203))
                throwIO JavaBreak
            when (switchStart_ <= 170) $ do
                hoisted_N313288 <- (GDInstruction.s this 1)
                Control.Monad.void (GDInstructionState.resetObjectTimer ((jget (this).base.state)) layer (hoisted_N313288))
                throwIO JavaBreak
            when (switchStart_ <= 171) $ do
                jset (layer).pathOverlay ((jget ((jget (this).base.state)).paths))
                throwIO JavaBreak
            when (switchStart_ <= 172) $ do
                hoisted_N313435 <- jpure ((jget (this).base.state))
                hoisted_N313481 <- (GDPathMotion.limit ((jget ((jget (this).base.state)).paths)) layer)
                hoisted_N313464 <- (GDInstruction.adjusted_j2 this (hoisted_N313481) 2)
                Control.Monad.void (GDPathMotion.setSpeedLimit ((jget (hoisted_N313435).paths)) layer (hoisted_N313464))
                throwIO JavaBreak
            when (switchStart_ <= 173) $ do
                assignedValue <- (GDTopDownMotion.moving ((jget ((jget (this).base.state)).topDown)) layer)
                jset walking (assignedValue)
                hoisted_N313674 <- (GDInstruction.p this 2)
                hoisted_N313638 <- (GDInstructionState.enabled ((jget (this).base.state)) layer (hoisted_N313674))
                jset navigating ((hoisted_N313638 && ((jio (GDPathMotion.distanceSquared ((jget ((jget (this).base.state)).navigation)) layer)) > 9)))
                hoisted_N313798 <- (GDInstruction.p this 4)
                Control.Monad.void (GDInstructionState.enableBehavior ((jget (this).base.state)) layer (hoisted_N313798) (jget walking))
                hoisted_N313871 <- (GDInstruction.p this 5)
                Control.Monad.void (GDInstructionState.enableBehavior ((jget (this).base.state)) layer (hoisted_N313871) (jget navigating))
                when (((Prelude.not (jget walking)) && (Prelude.not (jget navigating))) && (jio (GDObject.setAnimation ((jget (layer).gdObject)) (jio (GDObject.getAnimation ((jget (layer).gdObject)) "Idle"))))) $ do
                    Control.Monad.void (GDGameLayer.resetAnimation layer)
                throwIO JavaBreak
            when (switchStart_ <= 174) $ do
                (GDInstructionState.enabled ((jget (this).base.state)) layer (jio (GDInstruction.p this 1))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N314164 <- jpure ((jget (this).base.state))
                    hoisted_N314215 <- (GDInstruction.n this 2)
                    hoisted_N314266 <- (GDInstruction.n this 3)
                    Control.Monad.void (GDPathMotion.destination ((jget (hoisted_N314164).navigation)) layer (jint (Prelude.fromIntegral (jroundd (hoisted_N314215)))) (jint (Prelude.fromIntegral (jroundd (hoisted_N314266)))))
                throwIO JavaBreak
            when (switchStart_ <= 175) $ do
                hoisted_N314342 <- jpure ((jget (this).base.state))
                hoisted_N314375 <- (GDInstruction.n this 3)
                hoisted_N314406 <- (GDInstruction.n this 4)
                Control.Monad.void (GDPathMotion.destination ((jget (hoisted_N314342).paths)) layer (jd2i hoisted_N314375) (jd2i hoisted_N314406))
                throwIO JavaBreak
            when (switchStart_ <= 176) $ do
                (ArrayList.isEmpty ((jget (this).creationBindings))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    hoisted_N314536 <- (ArrayList.get ((jget (this).creationBindings)) 0)
                    Control.Monad.void (GDInstructionState.activateJoystick ((jget (this).base.state)) layer (javaCast hoisted_N314536 :: GDExtensionObjectList.GDExtensionObjectList))
                throwIO JavaBreak
            when (switchStart_ <= 177) $ do
                hoisted_N314614 <- (GDObject.angle_j0 ((jget (layer).gdObject)))
                jset fromAngle ((Prelude.fromIntegral hoisted_N314614))
                hoisted_N314680 <- (GDInstruction.n this 1)
                jset angleDistance ((jieeeRemainder (hoisted_N314680 - (jget fromAngle)) (360 :: Double)))
                hoisted_N314743 <- (GDInstruction.n this 2)
                jset turnLimit ((if (hoisted_N314743 == ((0 :: Double))) then (180 :: Double) else ((Prelude.abs (jio (GDInstruction.n this 2))) * (jio (GDUtil.timeDelta ((jget (this).base.util)))))))
                Control.Monad.void (GDObject.setAngle_j2 ((jget (layer).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral (jroundd ((jget fromAngle) + (jmax (Prelude.negate (jget turnLimit)) (jmin (jget turnLimit) (jget angleDistance))))) :: Int16)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 178) $ do
                hoisted_N315070 <- (GDInstruction.n this 2)
                Control.Monad.void (GDGameLayer.setUnits layer (hoisted_N315070))
                throwIO JavaBreak
            when (switchStart_ <= 179) $ do
                assignedValue <- (GDInstruction.adjusted_j2 this (jget (layer).textureOffsetX) 1)
                jset (layer).textureOffsetX (assignedValue)
                throwIO JavaBreak
            when (switchStart_ <= 180) $ do
                assignedValue <- (GDInstruction.adjusted_j2 this (jget (layer).textureOffsetY) 1)
                jset (layer).textureOffsetY (assignedValue)
                throwIO JavaBreak
            when (switchStart_ <= 181) $ do
                assignedValue <- (ArrayList.new_)
                jset barriers (assignedValue)
                hoisted_N315358 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N315358) (jget barriers))
                jpure ((jget barriers)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \barrier -> javaIteration (pure ()) $ do
                    when (((jget barrier) /= layer) && (Prelude.not (jio (GDGameLayer.isDestroyed ((jget barrier)))))) $ do
                        (GDPathMotion.containsObstacle ((jget ((jget (this).base.state)).navigation)) (jget barrier)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                            Control.Monad.void (GDTopDownMotion.useNavigationCollision ((jget ((jget (this).base.state)).topDown)) layer)
                        else do
                            Control.Monad.void (GDTopDownMotion.separate ((jget ((jget (this).base.state)).topDown)) layer (jget barrier))
                throwIO JavaBreak
            when (switchStart_ <= 182) $ do
                hoisted_N315730 <- (GDInstruction.n this 1)
                hoisted_N315756 <- (GDObject.centerX ((jget (layer).gdObject)))
                jset aimX ((hoisted_N315730 - ((Prelude.fromIntegral hoisted_N315756))))
                hoisted_N315805 <- (GDInstruction.n this 2)
                hoisted_N315831 <- (GDObject.centerY ((jget (layer).gdObject)))
                jset aimY ((hoisted_N315805 - ((Prelude.fromIntegral hoisted_N315831))))
                when (((jget aimX) /= ((0 :: Double))) || ((jget aimY) /= ((0 :: Double)))) $ do
                    targetHeading <- jpure (((Prelude.atan2 ((jget aimY)) ((jget aimX))) * 180 / pi))
                    if ("1" == (jio (GDInstruction.p this 4))) then do
                        hoisted_N316217 <- jpure ((jget (this).base.state))
                        hoisted_N316255 <- (GDInstruction.n this 3)
                        Control.Monad.void (GDEventForces.add ((jget (hoisted_N316217).eventForces)) layer targetHeading (hoisted_N316255))
                    else do
                        hoisted_N316090 <- jpure ((jget (this).base.state))
                        hoisted_N316128 <- (GDInstruction.n this 3)
                        Control.Monad.void (GDEventForces.impulse ((jget (hoisted_N316090).eventForces)) layer targetHeading (hoisted_N316128) (jget ((jget ((jget (this).base.util)).globalsGameTickTimeDelayHelper)).timeDelta))
                throwIO JavaBreak
            when (switchStart_ <= 183) $ do
                hoisted_N316342 <- (GDInstruction.n this 1)
                hoisted_N316368 <- (GDObject.x ((jget (layer).gdObject)))
                jset dx (((hoisted_N316342 - ((Prelude.fromIntegral hoisted_N316368))) - (((Prelude.fromIntegral (jget ((jget (layer).gdObject)).width))) * 0.5)))
                hoisted_N316472 <- (GDInstruction.n this 2)
                hoisted_N316498 <- (GDObject.y ((jget (layer).gdObject)))
                jset dy (((hoisted_N316472 - ((Prelude.fromIntegral hoisted_N316498))) - (((Prelude.fromIntegral (jget ((jget (layer).gdObject)).height))) * 0.5)))
                when (((jget dx) /= ((0 :: Double))) || ((jget dy) /= ((0 :: Double)))) $ do
                    destination <- jpure (((Prelude.atan2 ((jget dy)) ((jget dx))) * 180 / pi))
                    hoisted_N316774 <- (GDInstruction.n this 3)
                    speed <- jpure ((Prelude.abs (hoisted_N316774)))
                    limit <- jpure ((if (speed == ((0 :: Double))) then (180 :: Double) else (speed * (jio (GDUtil.timeDelta ((jget (this).base.util)))))))
                    hoisted_N316976 <- (GDObject.angle_j0 ((jget (layer).gdObject)))
                    rotation <- jpure ((jieeeRemainder (destination - ((Prelude.fromIntegral hoisted_N316976))) (360 :: Double)))
                    hoisted_N317061 <- (GDObject.angle_j0 ((jget (layer).gdObject)))
                    angle <- jpure ((((Prelude.fromIntegral hoisted_N317061)) + (jmax (Prelude.negate limit) (jmin (limit) (rotation)))))
                    Control.Monad.void (GDObject.setAngle_j2 ((jget (layer).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral (jroundd angle) :: Int16)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 184) $ do
                hoisted_N317313 <- jpure ((jlength (jget (this).parameters)))
                jset setting (jforceString ((if ((hoisted_N317313 > 2) && (Prelude.not (Prelude.null (jio (GDInstruction.p this 2))))) then (jio (GDInstruction.p this 2)) else (jio (GDInstruction.p this 1)))))
                Control.Monad.void (GDInstructionState.setSwitch ((jget (this).base.state)) layer ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (jget setting)) || (Prelude.map Data.Char.toLower (jget setting) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 185) $ do
                hoisted_N317566 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N317604 <- (GDInstruction.s this 3)
                Control.Monad.void (GDPhysicsWorld.dragButton hoisted_N317566 layer (hoisted_N317604))
                throwIO JavaBreak
            when (switchStart_ <= 186) $ do
                Control.Monad.void (GDPhysicsWorld.release ((jio (GDInstructionState.physics ((jget (this).base.state))))) layer)
                throwIO JavaBreak
            when (switchStart_ <= 187) $ do
                hoisted_N317763 <- (GDInstructionState.physics ((jget (this).base.state)))
                hoisted_N317875 <- (GDInstruction.n this 3)
                Control.Monad.void (GDPhysicsWorld.dragSetting hoisted_N317763 layer (Prelude.drop (jint ((jstringLastIndexOf (jget (this).type_) "::") + 2)) (jget (this).type_)) (hoisted_N317875))
                throwIO JavaBreak
            when (switchStart_ <= 188) $ do
                hoisted_N317949 <- jpure ((jget (layer).gdObject))
                hoisted_N317988 <- (GDInstruction.p this 1)
                hoisted_N318030 <- (GDInstruction.n this 2)
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N317949) (jconcatStrings [("__behavior."), (hoisted_N317988), (".RotationSpeed")]) (Prelude.realToFrac (hoisted_N318030) :: Double))
                throwIO JavaBreak
            when (switchStart_ <= 189) $ do
                hoisted_N318096 <- jpure ((jget (this).base.state))
                hoisted_N318125 <- (GDInstruction.n this 2)
                Control.Monad.void (GDPanelControls.set ((jget (hoisted_N318096).panelControls)) layer (hoisted_N318125))
                throwIO JavaBreak
            when (switchStart_ <= 190) $ do
                hoisted_N318241 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstructionState.enableBehavior ((jget (this).base.state)) layer "PanelSpriteSlider" ((("yes" == (hoisted_N318241)) || ("oui" == (jio (GDInstruction.p this 1)))) || (Prelude.map Data.Char.toLower (jio (GDInstruction.p this 1)) == "true")))
                throwIO JavaBreak
            when (switchStart_ <= 191) $ do
                hoisted_N318386 <- (GDGameLayer.control layer)
                hoisted_N318408 <- (GDInstruction.copySetting this 2)
                Control.Monad.void (GDViewControl.setChecked hoisted_N318386 (hoisted_N318408))
                throwIO JavaBreak
            when (switchStart_ <= 192) $ do
                hoisted_N318482 <- (GDInstruction.n this 2)
                hoisted_N318533 <- jpure ((jget (this).base.state))
                hoisted_N318514 <- (WeakHashMap.getOrDefault ((jget (hoisted_N318533).sliderMaximum)) layer (Prelude.realToFrac (1.7976931348623157e308 :: Double) :: Double))
                jset inputValue ((jmin (hoisted_N318482) ((javaCast hoisted_N318514 :: Double))))
                hoisted_N318622 <- jpure ((jget (this).base.state))
                Control.Monad.void (WeakHashMap.put ((jget (hoisted_N318622).sliderValues)) layer (Prelude.realToFrac (jget inputValue) :: Double))
                (GDInstructionState.hasViewControl ((jget (this).base.state)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (GDViewControl.setValue ((jio (GDGameLayer.control layer))) (jget inputValue))
                throwIO JavaBreak
            when (switchStart_ <= 193) $ do
                do
                    maximum <- (GDInstruction.n this 2)
                    hoisted_N318868 <- jpure ((jget (this).base.state))
                    Control.Monad.void (WeakHashMap.put ((jget (hoisted_N318868).sliderMaximum)) layer (Prelude.realToFrac maximum :: Double))
                    hoisted_N318943 <- jpure ((jget (this).base.state))
                    hoisted_N319039 <- jpure ((jget (this).base.state))
                    hoisted_N319020 <- (WeakHashMap.getOrDefault ((jget (hoisted_N319039).sliderValues)) layer (Prelude.realToFrac (0.0) :: Double))
                    Control.Monad.void (WeakHashMap.put ((jget (hoisted_N318943).sliderValues)) layer (Prelude.realToFrac (jmin (maximum) ((javaCast hoisted_N319020 :: Double))) :: Double))
                    (GDInstructionState.hasViewControl ((jget (this).base.state)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        Control.Monad.void (GDViewControl.setMaximum ((jio (GDGameLayer.control layer))) maximum)
                    throwIO JavaBreak
            when (switchStart_ <= 194) $ do
                hoisted_N319263 <- (GDInstruction.s this 1)
                hoisted_N319245 <- (GDInstruction.tintColor (hoisted_N319263))
                Control.Monad.void (GDBitmapText.setTint ((jget (layer).bitmapText)) (hoisted_N319245))
                throwIO JavaBreak
            when (switchStart_ <= 195) $ do
                hoisted_N319377 <- (GDInstruction.p this 1)
                hoisted_N319441 <- (GDInstruction.s this 2)
                Control.Monad.void (GDBitmapText.setText ((jget (layer).bitmapText)) (jconcatStrings [(((if ("+" == (hoisted_N319377)) then (jio (GDBitmapText.text ((jget (layer).bitmapText)))) else ""))), (hoisted_N319441)]))
                throwIO JavaBreak
            when (switchStart_ <= 196) $ do
                hoisted_N319509 <- jpure ((jget (this).base.state))
                hoisted_N319538 <- (GDInstruction.p this 2)
                hoisted_N319561 <- (GDInstruction.p this 3)
                hoisted_N319584 <- (GDInstruction.p this 4)
                hoisted_N319607 <- (GDInstruction.p this 5)
                hoisted_N319630 <- (GDInstruction.p this 6)
                Control.Monad.void (GDPlatformMotion.mapControls ((jget (hoisted_N319509).platforms)) layer (hoisted_N319538) (hoisted_N319561) (hoisted_N319584) (hoisted_N319607) (hoisted_N319630))
                throwIO JavaBreak
            when (switchStart_ <= 197) $ do
                Control.Monad.void (GDInstruction.recolor this layer)
                throwIO JavaBreak
            when (switchStart_ <= 198) $ do
                jset (layer).recolorizer (GDRecolorizer.eMPTY)
                throwIO JavaBreak
            when (switchStart_ <= 199) $ do
                jset tint ((if (Data.List.isInfixOf "RandomColor::" (jio (GDInstruction.p this 1))) then (((0xff000000 - 0x100000000) Data.Bits..|. (jio (fmap (\value_ -> javaCast value_ :: Int) (GDUtil.random ((jget (this).base.util)) 0xffffff))))) else (jio (GDInstruction.tintColor (jio (GDInstruction.s this 1))))))
                hoisted_N320026 <- jpure ((jget (layer).gdObject))
                assignedValue <- (GDUtil.createTint ((jget (this).base.util)) (jget tint))
                jset (hoisted_N320026).basicColor (assignedValue)
                Control.Monad.void (GDGameLayer.setBasicColor layer (jget ((jget (layer).gdObject)).basicColor))
                throwIO JavaBreak
            when (switchStart_ <= 200) $ do
                jset changeWidth ((Data.List.isSuffixOf "::SetWidth" (jget (this).type_)))
                hoisted_N320280 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (if (jget changeWidth) then (jget ((jget (layer).gdObject)).width) else (jget ((jget (layer).gdObject)).height))) 2)
                jset dimension ((jmax (0) (jint (Prelude.fromIntegral (jroundd (hoisted_N320280))))))
                Control.Monad.void (GDObject.updateSize ((jget (layer).gdObject)) (if (jget changeWidth) then (jget dimension) else (jget ((jget (layer).gdObject)).width)) (if (jget changeWidth) then (jget ((jget (layer).gdObject)).height) else (jget dimension)))
                Control.Monad.void (GDGameLayer.updateSize layer)
                throwIO JavaBreak
            when (switchStart_ <= 201) $ do
                hoisted_N320657 <- (GDInstruction.adjusted_j2 this (Prelude.fromIntegral (jget ((jget (layer).gdObject)).width)) 1)
                Control.Monad.void (GDObject.updateSize ((jget (layer).gdObject)) (jmax (0) (jint (Prelude.fromIntegral (jroundd (hoisted_N320657))))) (jget ((jget (layer).gdObject)).height))
                Control.Monad.void (GDGameLayer.updateSize layer)
                throwIO JavaBreak
            when (switchStart_ <= 202) $ do
                jset operatorIndex ((if ((jget (this).type_) == "OpacityCapability::OpacityBehavior::SetValue") then 2 else 1))
                assignedValue <- (GDInstruction.n this (jint ((jget operatorIndex) + 1)))
                jset value (assignedValue)
                case (jio (GDInstruction.p this (jget operatorIndex))) of
                    switchValue | switchValue == "+" -> do
                        jset opacity ((((jf2d (jget ((jget (layer).gdObject)).opacity))) + (jget value)))
                        pure ()
                    switchValue | switchValue == "-" -> do
                        jset opacity ((((jf2d (jget ((jget (layer).gdObject)).opacity))) - (jget value)))
                        pure ()
                    switchValue | switchValue == "*" -> do
                        jset opacity ((((jf2d (jget ((jget (layer).gdObject)).opacity))) * (jget value)))
                        pure ()
                    switchValue | switchValue == "/" -> do
                        jset opacity ((if ((jget value) == ((0 :: Double))) then (jf2d (jget ((jget (layer).gdObject)).opacity)) else (((jf2d (jget ((jget (layer).gdObject)).opacity))) / (jget value))))
                        pure ()
                    _ -> do
                        jset opacity ((jget value))
                hoisted_N321495 <- jpure ((jget (layer).gdObject))
                jset (hoisted_N321495).opacity ((jd2f (jmax (0 :: Double) (jmin (255 :: Double) (jget opacity)))))
                Control.Monad.void (GDGameLayer.updateGDObject layer (jget ((jget ((jget (this).base.util)).globalsGameTickTimeDelayHelper)).timeDelta))
                throwIO JavaBreak
            when (switchStart_ <= 203) $ do
                hoisted_N321699 <- (GDInstruction.adjusted_j2 this (jf2d (jget ((jget (layer).gdObject)).scaleX)) 2)
                jset scale ((jd2f hoisted_N321699))
                jset ((jget (layer).gdObject)).scaleX ((jget scale))
                jset ((jget (layer).gdObject)).scaleY ((jget scale))
                Control.Monad.void (GDGameLayer.setScalable layer)
                Control.Monad.void (GDGameLayer.updateGDObject layer (jget ((jget ((jget (this).base.util)).globalsGameTickTimeDelayHelper)).timeDelta))
                throwIO JavaBreak
            when (switchStart_ <= 204) $ do
                hoisted_N321992 <- jpure ((jget (this).base.state))
                hoisted_N322026 <- (GDInstruction.n this 1)
                hoisted_N322048 <- (GDUtil.timeDelta ((jget (this).base.util)))
                Control.Monad.void (GDEventForces.rotate ((jget (hoisted_N321992).eventForces)) layer (hoisted_N322026 * hoisted_N322048))
                throwIO JavaBreak
            when (switchStart_ <= 205) $ do
                assignedValue <- (GDInstruction.n this 2)
                jset delta (assignedValue)
                assignedValue <- (GDObject.angle_j0 ((jget (layer).gdObject)))
                jset previous (assignedValue)
                hoisted_N322246 <- (GDInstruction.p this 1)
                Control.Monad.void (GDObject.setAngle_j2 ((jget (layer).gdObject)) (Prelude.fromIntegral (jd2i ((if ("+" == (hoisted_N322246)) then (((Prelude.fromIntegral (jget previous))) + (jget delta)) else (if ("-" == (jio (GDInstruction.p this 1))) then (((Prelude.fromIntegral (jget previous))) - (jget delta)) else (jget delta))))) :: Int16) layer)
                throwIO JavaBreak
            when (switchStart_ <= 206) $ do
                Control.Monad.void (GDEventForces.stop ((jget ((jget (this).base.state)).eventForces)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 207) $ do
                hoisted_N322553 <- (GDInstruction.p this 2)
                jset prefix (jforceString ((if (("+" == (hoisted_N322553)) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget (layer).gdObject) (jio (GDInstruction.p this 1))))) then (jio (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (layer).gdObject) (jio (GDInstruction.p this 1))))))) else "")))
                hoisted_N322769 <- jpure ((jget (layer).gdObject))
                hoisted_N322790 <- (GDInstruction.p this 1)
                hoisted_N322829 <- (GDInstruction.s this 3)
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N322769) (hoisted_N322790) (jconcatStrings [((jget prefix)), (hoisted_N322829)]))
                throwIO JavaBreak
            when (switchStart_ <= 208) $ do
                when (((jio (ArrayList.size ((jget (this).base.selection)))) == 1) || (jio (GDInstructionState.dropped ((jget (this).base.state)) layer))) $ do
                    hoisted_N323003 <- (GDInstruction.n this 2)
                    milliseconds <- jpure ((hoisted_N323003 * ((Prelude.fromIntegral ((if (Data.List.isSuffixOf "DraggingS" (jget (this).type_)) then 1000 else 1))))))
                    hoisted_N323166 <- (GDInstruction.s this 3)
                    Control.Monad.void (GDInstructionState.cancelDrag ((jget (this).base.state)) layer (jroundd milliseconds) (hoisted_N323166))
                throwIO JavaBreak
            when (switchStart_ <= 209) $ do
                Control.Monad.void (GDInstructionState.unstick ((jget (this).base.state)) layer)
                throwIO JavaBreak
            when (switchStart_ <= 210) $ do
                assignedValue <- (ArrayList.new_)
                jset bases (assignedValue)
                hoisted_N323321 <- (GDInstruction.p this 2)
                Control.Monad.void (GDInstructionOperands.collect this (hoisted_N323321) (jget bases))
                (ArrayList.isEmpty ((jget bases))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    base_ <- newIORef =<< (GDInstructionOperands.sourceLayer this (jget bases))
                    when (((jlength (jget (this).base.instanceFilters)) > 0) && ((jio (ArrayList.size ((jget bases)))) > 1)) $ do
                        Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget bases)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
                            (GDInstruction.intersects layer (jget candidate)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                                jset base_ ((jget candidate))
                                pure ()
                    Control.Monad.void (GDInstructionState.stick_j2 ((jget (this).base.state)) layer (jget base_))
                throwIO JavaBreak
            when (switchStart_ <= 211) $ do
                if (Prelude.map Data.Char.toLower "Toggle" == Prelude.map Data.Char.toLower (jio (GDInstruction.p this 2))) then do
                    hoisted_N324003 <- jpure ((jget (layer).gdObject))
                    hoisted_N324024 <- (GDInstruction.p this 1)
                    Control.Monad.void (GDInstruction.toggle this (hoisted_N324003) (hoisted_N324024))
                else do
                    hoisted_N323831 <- jpure ((jget (layer).gdObject))
                    hoisted_N323852 <- (GDInstruction.p this 1)
                    hoisted_N323909 <- (GDInstruction.p this 2)
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N323831) (hoisted_N323852) (((Prelude.map Data.Char.toLower (hoisted_N323909) == "true") || ("yes" == (jio (GDInstruction.p this 2))))))
                throwIO JavaBreak
            when (switchStart_ <= 212) $ do
                hoisted_N324091 <- jpure ((jget (layer).gdObject))
                hoisted_N324112 <- (GDInstruction.p this 1)
                Control.Monad.void (GDInstruction.toggle this (hoisted_N324091) (hoisted_N324112))
                throwIO JavaBreak
            when (switchStart_ <= 213) $ do
                hoisted_N324187 <- jpure ((jget (layer).gdObject))
                hoisted_N324208 <- (GDInstruction.p this 1)
                hoisted_N324231 <- (GDInstruction.s this 2)
                Control.Monad.void (GDInstructionVariables.pushString ((jget (this).base.variables)) (hoisted_N324187) (hoisted_N324208) (hoisted_N324231))
                throwIO JavaBreak
            when (switchStart_ <= 214) $ do
                hoisted_N324306 <- jpure ((jget (layer).gdObject))
                hoisted_N324327 <- (GDInstruction.p this 1)
                hoisted_N324354 <- (GDInstruction.n this 2)
                Control.Monad.void (GDInstructionVariables.resize ((jget (this).base.variables)) (hoisted_N324306) (hoisted_N324327) (jd2i hoisted_N324354) (0 :: Double) False)
                throwIO JavaBreak
            when (switchStart_ <= 215) $ do
                hoisted_N324448 <- jpure ((jget (layer).gdObject))
                hoisted_N324469 <- (GDInstruction.p this 1)
                hoisted_N324497 <- (GDInstruction.n this 2)
                Control.Monad.void (GDInstructionVariables.resize ((jget (this).base.variables)) (hoisted_N324448) (hoisted_N324469) 0 (hoisted_N324497) True)
                throwIO JavaBreak
            when (switchStart_ <= 216) $ do
                assignedValue <- (GDInstruction.s this 1)
                jset effect (assignedValue)
                (GDObject.hasEffect ((jget (layer).gdObject)) (jget effect)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    javaReturn (())
                assignedValue <- (GDInstructionState.effects_Method ((jget (this).base.state)) layer)
                jset effects (assignedValue)
                if ((jget (this).type_) == "EnableEffect") then do
                    hoisted_N324995 <- (GDInstruction.p this 2)
                    Control.Monad.void (HashMap.put ((jget effects)) (jget effect) (javaToString (("yes" == (hoisted_N324995)) || ("oui" == (jio (GDInstruction.p this 2))))))
                else do
                    hoisted_N324780 <- (GDInstruction.s this 2)
                    Control.Monad.void (HashMap.put ((jget effects)) (jconcatStrings [((jget effect)), ("/"), (hoisted_N324780)]) (if ((jget (this).type_) == "SetEffectDoubleParameter") then (javaToString (jio (GDInstruction.n this 3))) else (jio (GDInstruction.s this 3))))
                Control.Monad.void (GDInstruction.applyEffectColor this layer (jget effect) (jget effects))
    pure ()


tintColor :: String -> IO (Int)
tintColor !color = do
    javaCatchReturn $ do
        when (((Prelude.length color) == 7) && (Data.List.isPrefixOf "#" color)) $ do
            hoisted_N325272 <- (pure (Prelude.foldl (\accumulator_ digit_ -> accumulator_ * (16) + Data.Char.digitToInt digit_) 0 ((Prelude.drop 1 color)) :: Int))
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (((0xff000000 - 0x100000000) Data.Bits..|. hoisted_N325272)) :: Int32) :: Int) :: Int)
        first <- jpure ((jstringIndexOf color ';' 0))
        last <- jpure ((jstringLastIndexOf color ';'))
        when ((first < 1) || (last <= first)) $ do
            javaThrow ((JavaException "NumberFormatException" color))
        hoisted_N325547 <- (BasicColorUtil.getInstance)
        hoisted_N325572 <- (jparseInt (jstringTrim (Prelude.take ((first) - (0)) (Prelude.drop (0) color))))
        hoisted_N325639 <- (jparseInt (jstringTrim (Prelude.take ((last) - ((jint (first + 1)))) (Prelude.drop ((jint (first + 1))) color))))
        hoisted_N325721 <- (jparseInt (jstringTrim (Prelude.drop (jint (last + 1)) color)))
        (BasicColorUtil.getARGB hoisted_N325547 255 (hoisted_N325572) (hoisted_N325639) (hoisted_N325721))


applyEffectColor :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> HashMap.HashMap -> IO (())
applyEffectColor object_ a1 a2 a3 = jmethod object_ "applyEffectColor" (\() -> (applyEffectColor_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

applyEffectColor_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> HashMap.HashMap -> IO (())
applyEffectColor_super object_ a1 a2 a3 = (applyEffectColor_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

applyEffectColor_impl :: GDInstruction -> GDGameLayer.GDGameLayer -> String -> HashMap.HashMap -> IO (())
applyEffectColor_impl this layer !effect effects = do
    javaCatchReturn $ do
        hoisted_N325874 <- (HashMap.getOrDefault effects (jconcatStrings [(effect), ("/color")]) "")
        color <- jpure ((javaCast hoisted_N325874 :: String))
        when ("false" == (javaCast (jio (HashMap.get effects effect)) :: String)) $ do
            when ((effect == (javaCast (jio (HashMap.get effects "/activeColor")) :: String)) && (jio (WeakHashMap.containsKey ((jget ((jget (this).base.state)).originalColors)) layer))) $ do
                hoisted_N326153 <- jpure ((jget (layer).gdObject))
                hoisted_N326177 <- (WeakHashMap.remove ((jget ((jget (this).base.state)).originalColors)) layer)
                jset (hoisted_N326153).basicColor ((javaCast hoisted_N326177 :: BasicColor.BasicColor))
                Control.Monad.void (GDGameLayer.setBasicColor layer (jget ((jget (layer).gdObject)).basicColor))
                Control.Monad.void (HashMap.remove effects "/activeColor")
            javaReturn (())
        when (Prelude.null color) $ do
            javaReturn (())
        argb <- newIORef =<< jpure (0 :: Int)
        Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "NumberFormatException" then (let invalidColor = javaCaught_ in do
            javaReturn (())
            ) else throwIO javaCaught_) $ do
            assignedValue <- (GDInstruction.tintColor color)
            jset argb (assignedValue)
        (WeakHashMap.containsKey ((jget ((jget (this).base.state)).originalColors)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (WeakHashMap.put ((jget ((jget (this).base.state)).originalColors)) layer (jget ((jget (layer).gdObject)).basicColor))
        Control.Monad.void (HashMap.put effects "/activeColor" effect)
        hoisted_N326714 <- jpure ((jget (layer).gdObject))
        assignedValue <- (SmallBasicColorCacheFactory.getAndOrCreate ((jio (SmallBasicColorCacheFactory.getInstance))) (jget argb))
        jset (hoisted_N326714).basicColor (assignedValue)
        Control.Monad.void (GDGameLayer.setBasicColor layer (jget ((jget (layer).gdObject)).basicColor))
    pure ()


clamp :: Int -> Int -> Int -> Int -> IO (Int)
clamp !offset !min !max !size = do
    javaCatchReturn $ do
        when ((jint (max - min)) < size) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (min + (jidiv ((jint ((jint (max - min)) - size))) 2)))) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (min) (jmin (offset) (jint (max - size))))) :: Int32) :: Int))


expressionProperty :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> IO (Double)
expressionProperty object_ a1 a2 = jmethod object_ "expressionProperty" (\() -> (expressionProperty_impl (javaCast object_ :: GDInstruction))) () a1 a2

expressionProperty_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> IO (Double)
expressionProperty_super object_ a1 a2 = (expressionProperty_impl (javaCast object_ :: GDInstruction)) a1 a2

expressionProperty_impl :: GDInstruction -> GDObject.GDObject -> String -> IO (Double)
expressionProperty_impl this anyType !name = do
    javaCatchReturn $ do
        when ((("ClampCamera" == (jget (this).type_)) || ("SetCameraCenterX" == (jget (this).type_))) || ("SetCameraCenterY" == (jget (this).type_))) $ do
            when ("X" == name) $ do
                hoisted_N327446 <- (GDObject.x anyType)
                hoisted_N327491 <- jpure ((jget (anyType).gdLayerName))
                hoisted_N327465 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) (hoisted_N327491))
                hoisted_N327515 <- (GDInstructionState.projectedOrigin ((jget (this).base.state)) (jget (anyType).gdLayerName) True)
                javaReturn ((Prelude.fromIntegral (jint ((jint (hoisted_N327446 + hoisted_N327465)) - hoisted_N327515))) :: Double)
            when ("Y" == name) $ do
                hoisted_N327628 <- (GDObject.y anyType)
                hoisted_N327673 <- jpure ((jget (anyType).gdLayerName))
                hoisted_N327647 <- (GDInstructionState.cameraTop ((jget (this).base.state)) (hoisted_N327673))
                hoisted_N327697 <- (GDInstructionState.projectedOrigin ((jget (this).base.state)) (jget (anyType).gdLayerName) False)
                javaReturn ((Prelude.fromIntegral (jint ((jint (hoisted_N327628 + hoisted_N327647)) - hoisted_N327697))) :: Double)
        (GDInstructionOperands.expressionProperty_super this.base anyType name)


pickedViewLayer :: (JavaObjectClass this_) => this_ -> IO (GDGameLayer.GDGameLayer)
pickedViewLayer object_ = jmethod object_ "pickedViewLayer" (\() -> (pickedViewLayer_impl (javaCast object_ :: GDInstruction))) ()

pickedViewLayer_super :: (JavaObjectClass this_) => this_ -> IO (GDGameLayer.GDGameLayer)
pickedViewLayer_super object_ = (pickedViewLayer_impl (javaCast object_ :: GDInstruction))

pickedViewLayer_impl :: GDInstruction -> IO (GDGameLayer.GDGameLayer)
pickedViewLayer_impl this = do
    javaCatchReturn $ do
        jpure ((jget (this).base.context)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \layer -> javaIteration (pure ()) $ do
            when (((jget layer) /= javaNull) && (jio (ArrayList.contains ((jget (this).base.selection)) (jget layer)))) $ do
                javaReturn ((jget layer))
        hoisted_N328038 <- (ArrayList.get ((jget (this).base.selection)) 0)
        jpure ((javaCast hoisted_N328038 :: GDGameLayer.GDGameLayer))


-- throws Exception
clampCamera :: (JavaObjectClass this_) => this_ -> IO (())
clampCamera object_ = jmethod object_ "clampCamera" (\() -> (clampCamera_impl (javaCast object_ :: GDInstruction))) ()

clampCamera_super :: (JavaObjectClass this_) => this_ -> IO (())
clampCamera_super object_ = (clampCamera_impl (javaCast object_ :: GDInstruction))

clampCamera_impl :: GDInstruction -> IO (())
clampCamera_impl this = do
        name <- (GDInstruction.s this 5)
        width <- (GDUtil.sceneWindowWidth ((jget (this).base.util)))
        height <- (GDUtil.sceneWindowHeight ((jget (this).base.util)))
        zoom <- (GDInstructionState.cameraZoom ((jget (this).base.state)) name)
        visibleWidth <- jpure ((jmax (1) (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral width)) / zoom))))))
        visibleHeight <- jpure ((jmax (1) (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral height)) / zoom))))))
        dx <- jpure ((jidiv ((jint (width - visibleWidth))) 2))
        dy <- jpure ((jidiv ((jint (height - visibleHeight))) 2))
        hoisted_N328744 <- (GDInstruction.n this 1)
        left <- jpure ((jint ((jd2i hoisted_N328744) - dx)))
        hoisted_N328820 <- (GDInstruction.n this 2)
        top <- jpure ((jint ((jd2i hoisted_N328820) - dy)))
        hoisted_N328896 <- (GDInstruction.n this 3)
        right <- jpure ((jint ((jd2i hoisted_N328896) - dx)))
        hoisted_N328972 <- (GDInstruction.n this 4)
        bottom <- jpure ((jint ((jd2i hoisted_N328972) - dy)))
        Control.Monad.void (GDInstructionState.limitFollow ((jget (this).base.state)) name left top right bottom visibleWidth visibleHeight)
        hoisted_N329161 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) name)
        hoisted_N329143 <- (GDInstruction.clamp (hoisted_N329161) left right visibleWidth)
        hoisted_N329246 <- (GDInstructionState.cameraTop ((jget (this).base.state)) name)
        hoisted_N329228 <- (GDInstruction.clamp (hoisted_N329246) top bottom visibleHeight)
        Control.Monad.void (GDInstruction.setCameraOrigin this name (hoisted_N329143) (hoisted_N329228))
        pure ()


-- throws Exception
moveCamera :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
moveCamera object_ a1 = jmethod object_ "moveCamera" (\() -> (moveCamera_impl (javaCast object_ :: GDInstruction))) () a1

moveCamera_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
moveCamera_super object_ a1 = (moveCamera_impl (javaCast object_ :: GDInstruction)) a1

moveCamera_impl :: GDInstruction -> Bool -> IO (Bool)
moveCamera_impl this !horizontal = do
    javaCatchReturn $ do
        name <- (GDInstruction.s this 3)
        left <- (GDInstructionState.cameraLeft ((jget (this).base.state)) name)
        top <- (GDInstructionState.cameraTop ((jget (this).base.state)) name)
        halfSize <- jpure ((jidiv ((if horizontal then (jio (GDUtil.sceneWindowWidth ((jget (this).base.util)))) else (jio (GDUtil.sceneWindowHeight ((jget (this).base.util)))))) 2))
        center <- jpure ((jint (((if horizontal then left else top)) + halfSize)))
        operand <- (GDInstruction.n this 2)
        next <- newIORef =<< jpure (0 :: Int)
        case (jio (GDInstruction.p this 1)) of
            switchValue | switchValue == "+" -> do
                jset next ((jd2i ((((Prelude.fromIntegral center)) + operand))))
                pure ()
            switchValue | switchValue == "-" -> do
                jset next ((jd2i ((((Prelude.fromIntegral center)) - operand))))
                pure ()
            switchValue | switchValue == "*" -> do
                jset next ((jd2i ((((Prelude.fromIntegral center)) * operand))))
                pure ()
            switchValue | switchValue == "/" -> do
                when (operand == ((0 :: Double))) $ do
                    javaReturn (False :: Bool)
                jset next ((jd2i ((((Prelude.fromIntegral center)) / operand))))
                pure ()
            switchValue | switchValue == "=" || switchValue == "" -> do
                jset next ((jd2i operand))
                pure ()
            _ -> do
                hoisted_N330344 <- (GDInstruction.p this 1)
                javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Camera operator "), (hoisted_N330344)])))
        readIORef (this).roomView >>= \javaGuardValue_ -> if javaGuardValue_ then do
            Control.Monad.void (GDInstructionState.centerWorldView ((jget (this).base.state)) name (if horizontal then (jint ((jget next) - halfSize)) else left) (if horizontal then top else (jint ((jget next) - halfSize))))
        else do
            Control.Monad.void (GDInstruction.setCameraOrigin this name (if horizontal then (jint ((jget next) - halfSize)) else left) (if horizontal then top else (jint ((jget next) - halfSize))))
        jpure (True)


-- throws Exception
setCameraOrigin :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (())
setCameraOrigin object_ a1 a2 a3 = jmethod object_ "setCameraOrigin" (\() -> (setCameraOrigin_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

setCameraOrigin_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (())
setCameraOrigin_super object_ a1 a2 a3 = (setCameraOrigin_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

setCameraOrigin_impl :: GDInstruction -> String -> Int -> Int -> IO (())
setCameraOrigin_impl this !name !nextX !nextY = do
    javaCatchReturn $ do
        (GDInstructionState.hasPhysics ((jget (this).base.state))) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (GDPlatformMotion.hasBodies ((jget ((jget (this).base.state)).platforms))))) $ do
            Control.Monad.void (GDInstructionState.centerWorldView ((jget (this).base.state)) name nextX nextY)
            javaReturn (())
        hoisted_N330907 <- (GDInstructionState.cameraLeft ((jget (this).base.state)) name)
        deltaX <- jpure ((jint (hoisted_N330907 - nextX)))
        hoisted_N330990 <- (GDInstructionState.cameraTop ((jget (this).base.state)) name)
        deltaY <- jpure ((jint (hoisted_N330990 - nextY)))
        when ((deltaX == 0) && (deltaY == 0)) $ do
            javaReturn (())
        manager <- jpure ((jget ((jget (this).base.state)).layerManager))
        when (manager /= javaNull) $ do
            forM_ [0 .. (jio (AllBinaryGameLayerManager.getSize manager)) - 1] $ \i -> javaIteration (pure ()) $ do
                when (javaInstanceOf (jio (AllBinaryGameLayerManager.getLayerAt manager i)) "GDGameLayer") $ do
                    hoisted_N331282 <- (AllBinaryGameLayerManager.getLayerAt manager i)
                    layer <- jpure ((javaCast hoisted_N331282 :: GDGameLayer.GDGameLayer))
                    when (name == (jget ((jget (layer).gdObject)).gdLayerName)) $ do
                        hoisted_N331428 <- (GDGameLayer.getXP layer)
                        hoisted_N331462 <- (GDGameLayer.getYP layer)
                        hoisted_N331491 <- (GDGameLayer.getZP layer)
                        Control.Monad.void (GDGameLayer.setPosition layer (jint (hoisted_N331428 + deltaX)) (jint (hoisted_N331462 + deltaY)) (hoisted_N331491))
                        Control.Monad.void (GDGameLayer.updateGDObject layer (jget ((jget ((jget (this).base.util)).globalsGameTickTimeDelayHelper)).timeDelta))
        hoisted_N331694 <- jpure ((jget (this).base.state))
        Control.Monad.void (HashMap.put ((jget (hoisted_N331694).cameraX)) name (nextX))
        hoisted_N331769 <- jpure ((jget (this).base.state))
        Control.Monad.void (HashMap.put ((jget (hoisted_N331769).cameraY)) name (nextY))
    pure ()


hit :: Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (Double)
hit !x !y !dx !dy !left !top !right !bottom !far = do
    javaCatchReturn $ do
        enter <- newIORef =<< jpure ((0 :: Double) :: Double)
        exit <- newIORef =<< jpure ((1 :: Double) :: Double)
        if (dx == ((0 :: Double))) then do
            when ((x < left) || (x > right)) $ do
                javaReturn ((0 / 0 :: Double) :: Double)
        else do
            jset enter ((jmax (jget enter) (((((if (dx > ((0 :: Double))) then left else right)) - x)) / dx)))
            jset exit ((jmin (jget exit) (((((if (dx > ((0 :: Double))) then right else left)) - x)) / dx)))
        if (dy == ((0 :: Double))) then do
            when ((y < top) || (y > bottom)) $ do
                javaReturn ((0 / 0 :: Double) :: Double)
        else do
            jset enter ((jmax (jget enter) (((((if (dy > ((0 :: Double))) then top else bottom)) - y)) / dy)))
            jset exit ((jmin (jget exit) (((((if (dy > ((0 :: Double))) then bottom else top)) - y)) / dy)))
        jpure ((if ((jget enter) > (jget exit)) then (0 / 0 :: Double) else (if far then (jget exit) else (jget enter))))


boxHit :: GDInstructionState.GDInstructionState -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> IO (Double)
boxHit state !distance !left !top !right !bottom !z !depth = do
    javaCatchReturn $ do
        dx <- jpure (((jget (state).rayDX) * distance))
        dy <- jpure (((jget (state).rayDY) * distance))
        entry <- newIORef =<< (GDInstruction.hit (jget (state).rayX) (jget (state).rayY) (dx) (dy) (left) (top) (right) (bottom) False)
        exit <- newIORef =<< (GDInstruction.hit (jget (state).rayX) (jget (state).rayY) (dx) (dy) (left) (top) (right) (bottom) True)
        dz <- jpure (((jget (state).rayDZ) * distance))
        if (dz == ((0 :: Double))) then do
            when (((jget (state).rayZ) < z) || ((jget (state).rayZ) > (z + depth))) $ do
                javaReturn ((0 / 0 :: Double) :: Double)
        else do
            jset entry ((jmax (jget entry) (((((if (dz > ((0 :: Double))) then z else (z + depth))) - (jget (state).rayZ))) / dz)))
            jset exit ((jmin (jget exit) (((((if (dz > ((0 :: Double))) then (z + depth) else z)) - (jget (state).rayZ))) / dz)))
        jpure ((if ((jget entry) <= (jget exit)) then ((jget entry) * distance) else (0 / 0 :: Double)))


-- throws Exception
castViewRay :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
castViewRay object_ a1 = jmethod object_ "castViewRay" (\() -> (castViewRay_impl (javaCast object_ :: GDInstruction))) () a1

castViewRay_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
castViewRay_super object_ a1 = (castViewRay_impl (javaCast object_ :: GDInstruction)) a1

castViewRay_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
castViewRay_impl this picked = do
    javaCatchReturn $ do
        readIORef ((jget (this).base.state)).hasViewRay >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaThrow ((JavaException "IllegalStateException" "Camera view ray unavailable"))
        range <- (GDInstruction.n this 2)
        when (Prelude.not ((range > ((0 :: Double))))) $ do
            javaReturn (False :: Bool)
        hoisted_N334618 <- (GDInstruction.p this 1)
        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N334618) (jget (this).base.selection))
        best <- newIORef =<< jpure ((Prelude.negate 1) :: Int)
        nearest <- newIORef =<< jpure ((1 / 0 :: Double) :: Double)
        forM_ [0 .. (jio (ArrayList.size ((jget (this).base.selection)))) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N334762 <- (ArrayList.get ((jget (this).base.selection)) index)
            layer <- jpure ((javaCast hoisted_N334762 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            anyType <- jpure ((jget (layer).gdObject))
            (GDInstructionVariables.has ((jget (this).base.variables)) anyType "ProjectionDepth") >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                throwIO JavaContinue
            hoisted_N335009 <- (GDInstructionVariables.get ((jget (this).base.variables)) anyType "ProjectionZ")
            z <- (Number.doubleValue (((javaCast hoisted_N335009 :: Number.Number))))
            hoisted_N335113 <- (GDInstructionVariables.get ((jget (this).base.variables)) anyType "ProjectionDepth")
            depth <- (Number.doubleValue (((javaCast hoisted_N335113 :: Number.Number))))
            hoisted_N335217 <- jpure ((jget (this).base.state))
            hoisted_N335249 <- (GDObject.x anyType)
            hoisted_N335273 <- (GDObject.y anyType)
            hoisted_N335297 <- (GDObject.x2 anyType)
            hoisted_N335321 <- (GDObject.y2 anyType)
            hit <- (GDInstruction.boxHit hoisted_N335217 (range) (Prelude.fromIntegral hoisted_N335249) (Prelude.fromIntegral hoisted_N335273) (Prelude.fromIntegral hoisted_N335297) (Prelude.fromIntegral hoisted_N335321) (z) (depth))
            when (hit < (jget nearest)) $ do
                jset nearest (hit)
                jset best (index)
        readIORef best >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            javaReturn (False :: Bool)
        jset ((jget (this).base.state)).intersectionX (((jget ((jget (this).base.state)).rayX) + ((jget nearest) * (jget ((jget (this).base.state)).rayDX))))
        jset ((jget (this).base.state)).intersectionY (((jget ((jget (this).base.state)).rayY) + ((jget nearest) * (jget ((jget (this).base.state)).rayDY))))
        hoisted_N335851 <- (ArrayList.get ((jget (this).base.selection)) (jget best))
        Control.Monad.void (GDInstruction.pick this picked (javaCast hoisted_N335851 :: GDGameLayer.GDGameLayer))
        jpure (True)


withRayMask :: (JavaObjectClass this_) => this_ -> String -> Int -> JavaArray (JavaArray (Double)) -> IO (GDInstruction)
withRayMask object_ a1 a2 a3 = jmethod object_ "withRayMask" (\() -> (withRayMask_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3

withRayMask_super :: (JavaObjectClass this_) => this_ -> String -> Int -> JavaArray (JavaArray (Double)) -> IO (GDInstruction)
withRayMask_super object_ a1 a2 a3 = (withRayMask_impl (javaCast object_ :: GDInstruction)) a1 a2 a3

withRayMask_impl :: GDInstruction -> String -> Int -> JavaArray (JavaArray (Double)) -> IO (GDInstruction)
withRayMask_impl this !name !animation polygons = do
        masks <- jpure ((jnewArray ((jint ((jlength (jget (this).rayMasks)) + 1))) javaNull))
        Control.Monad.void (jarraycopy (jget (this).rayMasks) 0 masks 0 (jlength (jget (this).rayMasks)))
        hoisted_N336610 <- jpure ((jlength (jget (this).rayMasks)))
        assignedValue <- (RayMask.new_3 name animation polygons)
        jsetIndex masks (hoisted_N336610) (assignedValue)
        jset (this).rayMasks (masks)
        jpure (this)


hitPolygon :: JavaArray (Double) -> Double -> Double -> Double -> Double -> Bool -> IO (Double)
hitPolygon points !x !y !dx !dy !far = do
        best <- newIORef =<< jpure ((0 / 0 :: Double) :: Double)
        forM_ [0, 0 + (2) .. (jlength points) - 1] $ \i -> javaIteration (pure ()) $ do
            next <- jpure ((jirem ((jint (i + 2))) (jlength points)))
            edgeX <- jpure (((jindex points (next)) - (jindex points (i))))
            edgeY <- jpure (((jindex points ((jint (next + 1)))) - (jindex points ((jint (i + 1))))))
            cross <- jpure (((dx * edgeY) - (dy * edgeX)))
            when ((Prelude.abs cross) < 1e-10) $ do
                throwIO JavaContinue
            px <- jpure (((jindex points (i)) - x))
            py <- jpure (((jindex points ((jint (i + 1)))) - y))
            t <- jpure (((((px * edgeY) - (py * edgeX))) / cross))
            u <- jpure (((((px * dy) - (py * dx))) / cross))
            when ((((u < ((0 :: Double))) || (u > ((1 :: Double)))) || (t < ((0 :: Double)))) || (t > ((1 :: Double)))) $ do
                throwIO JavaContinue
            when ((Prelude.isNaN (jget best)) || ((if far then (t > (jget best)) else (t < (jget best))))) $ do
                jset best (t)
        jpure ((jget best))


spriteHit :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Double -> Double -> Double -> Double -> Bool -> IO (Double)
spriteHit object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "spriteHit" (\() -> (spriteHit_impl (javaCast object_ :: GDInstruction))) () a1 a2 a3 a4 a5 a6

spriteHit_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Double -> Double -> Double -> Double -> Bool -> IO (Double)
spriteHit_super object_ a1 a2 a3 a4 a5 a6 = (spriteHit_impl (javaCast object_ :: GDInstruction)) a1 a2 a3 a4 a5 a6

spriteHit_impl :: GDInstruction -> GDObject.GDObject -> Double -> Double -> Double -> Double -> Bool -> IO (Double)
spriteHit_impl this anyType !x !y !dx !dy !far = do
    javaCatchReturn $ do
        jpure ((jget (this).rayMasks)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \mask -> javaIteration (pure ()) $ do
            when ((Prelude.not ((jget ((jget mask)).name) == (jget (anyType).name))) || ((jget ((jget mask)).animation) /= (jget (anyType).animation))) $ do
                throwIO JavaContinue
            when (((jget (anyType).scaleX) == ((0 :: Float))) || ((jget (anyType).scaleY) == ((0 :: Float)))) $ do
                javaReturn ((0 / 0 :: Double) :: Double)
            hoisted_N338473 <- jpure ((jget (anyType).scaleX))
            originX <- jpure ((Prelude.fromIntegral (if (hoisted_N338473 < ((0 :: Float))) then (jio (GDObject.x2 anyType)) else (jio (GDObject.x anyType)))))
            hoisted_N338589 <- jpure ((jget (anyType).scaleY))
            originY <- jpure ((Prelude.fromIntegral (if (hoisted_N338589 < ((0 :: Float))) then (jio (GDObject.y2 anyType)) else (jio (GDObject.y anyType)))))
            best <- newIORef =<< jpure ((0 / 0 :: Double) :: Double)
            jpure ((jget ((jget mask)).polygons)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \polygon -> javaIteration (pure ()) $ do
                t <- (GDInstruction.hitPolygon (jget polygon) (((x - originX)) / ((jf2d (jget (anyType).scaleX)))) (((y - originY)) / ((jf2d (jget (anyType).scaleY)))) (dx / ((jf2d (jget (anyType).scaleX)))) (dy / ((jf2d (jget (anyType).scaleY)))) far)
                when ((Prelude.isNaN (jget best)) || ((if far then (t > (jget best)) else (t < (jget best))))) $ do
                    jset best (t)
            javaReturn ((jget best) :: Double)
        hoisted_N339357 <- (GDObject.x anyType)
        hoisted_N339381 <- (GDObject.y anyType)
        hoisted_N339405 <- (GDObject.x2 anyType)
        hoisted_N339429 <- (GDObject.y2 anyType)
        (GDInstruction.hit (x) (y) (dx) (dy) (Prelude.fromIntegral hoisted_N339357) (Prelude.fromIntegral hoisted_N339381) (Prelude.fromIntegral hoisted_N339405) (Prelude.fromIntegral hoisted_N339429) far)


-- throws Exception
raycast :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
raycast object_ a1 = jmethod object_ "raycast" (\() -> (raycast_impl (javaCast object_ :: GDInstruction))) () a1

raycast_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
raycast_super object_ a1 = (raycast_impl (javaCast object_ :: GDInstruction)) a1

raycast_impl :: GDInstruction -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
raycast_impl this picked = do
    javaCatchReturn $ do
        x <- (GDInstruction.n this 1)
        y <- (GDInstruction.n this 2)
        polar <- jpure (((jget (this).type_) == "Raycast"))
        first <- (GDInstruction.n this 3)
        second <- (GDInstruction.n this 4)
        dx <- jpure ((if polar then ((Prelude.cos (first * pi / 180)) * second) else (first - x)))
        dy <- jpure ((if polar then ((Prelude.sin (first * pi / 180)) * second) else (second - y)))
        far <- jpure ((jget (this).inverted))
        best <- newIORef =<< jpure ((Prelude.fromIntegral (if far then (Prelude.negate 1) else 2)) :: Double)
        found <- newIORef =<< jpure ((Prelude.negate 1) :: Int)
        forM_ [0 .. (jio (ArrayList.size ((jget (this).base.selection)))) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N340333 <- (ArrayList.get ((jget (this).base.selection)) i)
            anyType <- jpure ((jget (((javaCast hoisted_N340333 :: GDGameLayer.GDGameLayer))).gdObject))
            radians <- jpure (((Prelude.fromIntegral (if polar then (jio (GDObject.angle_j0 anyType)) else 0)) * pi / 180))
            cos <- jpure ((Prelude.cos radians))
            sin <- jpure ((Prelude.sin radians))
            hoisted_N340650 <- jpure ((jget (this).originX))
            hoisted_N340687 <- jpure ((jget (anyType).scaleX))
            hoisted_N340718 <- (GDObject.centerX anyType)
            ox <- jpure (((x + (hoisted_N340650 * ((jf2d (Prelude.abs (hoisted_N340687)))))) - ((Prelude.fromIntegral hoisted_N340718))))
            hoisted_N340795 <- jpure ((jget (this).originY))
            hoisted_N340832 <- jpure ((jget (anyType).scaleY))
            hoisted_N340863 <- (GDObject.centerY anyType)
            oy <- jpure (((y + (hoisted_N340795 * ((jf2d (Prelude.abs (hoisted_N340832)))))) - ((Prelude.fromIntegral hoisted_N340863))))
            hoisted_N340957 <- (GDObject.centerX anyType)
            hoisted_N341048 <- (GDObject.centerY anyType)
            fraction <- (GDInstruction.spriteHit this anyType ((((Prelude.fromIntegral hoisted_N340957)) + (ox * cos)) + (oy * sin)) ((((Prelude.fromIntegral hoisted_N341048)) + (oy * cos)) - (ox * sin)) ((dx * cos) + (dy * sin)) ((dy * cos) - (dx * sin)) far)
            when (if far then (fraction >= (jget best)) else (fraction <= (jget best))) $ do
                jset best (fraction)
                jset found (i)
        readIORef found >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            javaReturn (False :: Bool)
        hoisted_N341549 <- jpure ((jget (this).base.scene))
        hoisted_N341565 <- (GDInstruction.p this 5)
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N341549 (hoisted_N341565) (Prelude.realToFrac (x + ((jget best) * dx)) :: Double))
        hoisted_N341669 <- jpure ((jget (this).base.scene))
        hoisted_N341685 <- (GDInstruction.p this 6)
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N341669 (hoisted_N341685) (Prelude.realToFrac (y + ((jget best) * dy)) :: Double))
        readIORef (this).resultNode >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
            hits <- (GDInstructionState.picks ((jget (this).base.state)) (jget (this).resultNode))
            jpure ((jget (this).base.selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \target -> javaIteration (pure ()) $ do
                Control.Monad.void (GDInstanceSelection.consider hits (jget target))
            hoisted_N341989 <- (ArrayList.get ((jget (this).base.selection)) (jget found))
            Control.Monad.void (GDInstanceSelection.include hits (javaCast hoisted_N341989 :: GDGameLayer.GDGameLayer))
        hoisted_N342067 <- (ArrayList.get ((jget (this).base.selection)) (jget found))
        Control.Monad.void (GDInstruction.pick this picked (javaCast hoisted_N342067 :: GDGameLayer.GDGameLayer))
        jpure (True)


-- Java anonymous class new Runnable() {...}
anonymousGDInstruction0_ (this :: GDInstruction) (anonymous_ :: Runnable.Runnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousGDInstruction0_run this anonymous_)
    pure anonymous_

anonymousGDInstruction0_run (this :: GDInstruction) (anonymous_ :: Runnable.Runnable) = ( do
                            Control.Exception.handle (\(error :: JavaException) -> do
                                javaThrow ((JavaException "IllegalStateException" (Control.Exception.displayException error)))
                                ) $ do
                                Control.Monad.void (GDInstruction.execute_j0 this)
                            pure ()
 ) :: IO (())
-- Java nested class RayMask: move it to its own module RayMask

