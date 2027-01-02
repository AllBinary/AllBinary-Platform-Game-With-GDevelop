{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDInstructionState where

import Prelude hiding (flip)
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
import qualified GDDialogueTree -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified GDQuestUI -- same package or java.lang
import qualified GDVoiceRecognition -- same package or java.lang
import qualified Fade -- same package or java.lang
import qualified Response -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified GDCurvePath -- same package or java.lang
import qualified Swipe -- same package or java.lang
import qualified GDShadowClones -- same package or java.lang
import qualified GDPanelControls -- same package or java.lang
import qualified GDEventForces -- same package or java.lang
import qualified GDExtensionObjectList -- same package or java.lang
import qualified GDTextInputFocus -- same package or java.lang
import qualified Values -- same package or java.lang
import qualified GDSettingsDialog -- same package or java.lang
import qualified Orbit -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Drag -- same package or java.lang
import qualified DragOrigin -- same package or java.lang
import qualified GDObjectSpawner -- same package or java.lang
import qualified Motion -- same package or java.lang
import qualified GDLinkedGrid -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified GDNoise2D -- same package or java.lang
import qualified GDFieldPath -- same package or java.lang
import qualified GDRelativePointer -- same package or java.lang
import qualified OrientationSource -- same package or java.lang
import qualified GDSceneSave -- same package or java.lang
import qualified GDFlock -- same package or java.lang
import qualified GDDeviceVibration -- same package or java.lang
import qualified ObjectTimer -- same package or java.lang
import qualified GDPositionTweens -- same package or java.lang
import qualified DeferredCall -- same package or java.lang
import qualified Runnable -- same package or java.lang
import qualified GDTopDownMotion -- same package or java.lang
import qualified GDRoomCamera -- same package or java.lang
import qualified GDRtsSelection -- same package or java.lang
import qualified GDPathMotion -- same package or java.lang
import qualified GDFlash -- same package or java.lang
import qualified GDPlatformMotion -- same package or java.lang
import qualified GDHedgehogMotion -- same package or java.lang
import qualified GDPhysicsWorld -- same package or java.lang
import qualified GDJointConnector -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified ABToGBUtil -- same package or java.lang
import qualified LinkedPress -- same package or java.lang
import qualified GDInstanceSelection -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified Attachment -- same package or java.lang
import qualified Channel -- same package or java.lang
import qualified Thread -- same package or java.lang
import qualified GDAbilityBar -- same package or java.lang
import qualified GDScrollView -- same package or java.lang
import qualified GDLevelSelector -- same package or java.lang
import qualified Set -- same package or java.lang
import qualified GDTurret -- same package or java.lang
import qualified Method -- same package or java.lang
import qualified Field -- same package or java.lang
import qualified Collection -- same package or java.lang
import qualified PlayerComposite -- same package or java.lang
import qualified Player -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Displayable -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified ByteArrayOutputStream -- java.io.ByteArrayOutputStream
import qualified InputStream -- java.io.InputStream
import qualified OutputStream -- java.io.OutputStream
import qualified HttpURLConnection -- java.net.HttpURLConnection
import qualified URL -- java.net.URL
import qualified ArrayList -- java.util.ArrayList
import qualified ArrayDeque -- java.util.ArrayDeque
import qualified HashMap -- java.util.HashMap
import qualified Iterator -- java.util.Iterator
import qualified HashSet -- java.util.HashSet
import qualified Random -- java.util.Random
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified ConcurrentLinkedQueue -- java.util.concurrent.ConcurrentLinkedQueue
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDStrokeSurface -- org.allbinary.game.layer.GDStrokeSurface
import qualified GDLightMap -- org.allbinary.game.layer.GDLightMap
import qualified GDRichText -- org.allbinary.game.layer.GDRichText
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified GDViewControl -- org.allbinary.game.layer.GDViewControl
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified GDButtonEffect -- org.allbinary.game.layer.GDButtonEffect
import qualified GDBitmapText -- org.allbinary.game.layer.GDBitmapText
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDPointer -- org.allbinary.game.layout.GDPointer
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener

default (Int, Int64, Double)

data GDInstructionState = GDInstructionState
    { header_ :: JavaHeader
    , dialogue :: IORef (GDDialogueTree.GDDialogueTree)
    , layerManager :: IORef (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
    , variables :: IORef (GDInstructionVariables.GDInstructionVariables)
    , quests :: IORef (GDQuestUI.GDQuestUI)
    , layerTimeScale :: IORef (HashMap.HashMap)
    , cameraZooms :: IORef (HashMap.HashMap)
    , dungeonLayers :: IORef (HashSet.HashSet)
    , cameraAngles :: IORef (HashMap.HashMap)
    , cameraX :: IORef (HashMap.HashMap)
    , cameraY :: IORef (HashMap.HashMap)
    , originalColors :: IORef (WeakHashMap.WeakHashMap)
    , effects :: IORef (WeakHashMap.WeakHashMap)
    , storage :: IORef (HashMap.HashMap)
    , down :: IORef (HashSet.HashSet)
    , pressed :: IORef (HashSet.HashSet)
    , released :: IORef (HashSet.HashSet)
    , releasedControllers :: IORef (HashSet.HashSet)
    , voiceRecognition :: IORef (GDVoiceRecognition.GDVoiceRecognition)
    , controllerPresses :: IORef (HashMap.HashMap)
    , controllerReleases :: IORef (HashMap.HashMap)
    , heldButtons :: IORef (HashMap.HashMap)
    , controllerDown :: IORef (HashMap.HashMap)
    , sceneStarted :: IORef (Bool)
    , fades :: IORef (ArrayList.ArrayList)
    , responses :: IORef (ConcurrentLinkedQueue.ConcurrentLinkedQueue)
    , heldEvents :: IORef (HashSet.HashSet)
    , opened :: IORef (Bool)
    , resumed :: IORef (Bool)
    , touchStarted :: IORef (Bool)
    , attracted :: IORef (WeakHashMap.WeakHashMap)
    , curves :: IORef (GDCurvePath.GDCurvePath)
    , swipe :: IORef (Swipe.Swipe)
    , objectSwipe :: IORef (Swipe.Swipe)
    , touchStarts :: IORef (ArrayList.ArrayList)
    , touchEnds :: IORef (HashSet.HashSet)
    , layerListMap :: IORef (HashMap.HashMap)
    , touchPoints :: IORef (HashMap.HashMap)
    , structureStrings :: IORef (HashMap.HashMap)
    , clickedObject :: IORef (String)
    , pressedPoints :: IORef (HashMap.HashMap)
    , clickStarts :: IORef (ArrayList.ArrayList)
    , clickEnds :: IORef (ArrayList.ArrayList)
    , layersVisible :: IORef (HashMap.HashMap)
    , disabledBehaviors :: IORef (WeakHashMap.WeakHashMap)
    , bombCandidates :: IORef (ArrayList.ArrayList)
    , stacks :: IORef (WeakHashMap.WeakHashMap)
    , flipNames :: IORef (WeakHashMap.WeakHashMap)
    , spritePoints :: IORef (HashMap.HashMap)
    , reflections :: IORef (WeakHashMap.WeakHashMap)
    , pressedButton :: IORef (Int)
    , pressNumberField :: IORef (Int64)
    , randomIndexField :: IORef (Int)
    , selectorStart :: IORef (Int64)
    , switches :: IORef (WeakHashMap.WeakHashMap)
    , previousSwitches :: IORef (WeakHashMap.WeakHashMap)
    , selectedTool :: IORef (String)
    , shadows :: IORef (HashMap.HashMap)
    , panelControls :: IORef (GDPanelControls.GDPanelControls)
    , eventForces :: IORef (GDEventForces.GDEventForces)
    , joystickPads :: IORef (HashMap.HashMap)
    , stickAngles :: IORef (HashMap.HashMap)
    , touchSticks :: IORef (HashMap.HashMap)
    , idlePoint :: IORef (GPoint.GPoint)
    , dialogs :: IORef (Values.Values)
    , titleClicks :: IORef (HashMap.HashMap)
    , orbits :: IORef (WeakHashMap.WeakHashMap)
    , sceneFractions :: IORef (HashMap.HashMap)
    , eventNumbers :: IORef (HashMap.HashMap)
    , groupCamera :: IORef (Bool)
    , drags :: IORef (HashMap.HashMap)
    , droppedField :: IORef (HashSet.HashSet)
    , dragOrigins :: IORef (WeakHashMap.WeakHashMap)
    , dragReturns :: IORef (HashMap.HashMap)
    , cancelledDrags :: IORef (HashSet.HashSet)
    , spawners :: IORef (WeakHashMap.WeakHashMap)
    , linkMotion :: IORef (WeakHashMap.WeakHashMap)
    , sliderValues :: IORef (WeakHashMap.WeakHashMap)
    , sliderMaximum :: IORef (WeakHashMap.WeakHashMap)
    , viewControls :: IORef (ArrayList.ArrayList)
    , controlPointers :: IORef (HashMap.HashMap)
    , sampledX :: IORef (Int)
    , sampledY :: IORef (Int)
    , sampledColor :: IORef (Int)
    , sampled :: IORef (Bool)
    , strokeLayers :: IORef (ArrayList.ArrayList)
    , strokeBackground :: IORef (Int)
    , displayImageUnavailable :: IORef (Bool)
    , noise :: IORef (GDNoise2D.GDNoise2D)
    , fieldPaths :: IORef (WeakHashMap.WeakHashMap)
    , noiseFrequencies :: IORef (HashMap.HashMap)
    , noiseOctaves :: IORef (HashMap.HashMap)
    , noisePersistence :: IORef (HashMap.HashMap)
    , noiseLacunarity :: IORef (HashMap.HashMap)
    , rayX :: IORef (Double)
    , rayY :: IORef (Double)
    , rayZ :: IORef (Double)
    , rayDX :: IORef (Double)
    , rayDY :: IORef (Double)
    , rayDZ :: IORef (Double)
    , intersectionX :: IORef (Double)
    , intersectionY :: IORef (Double)
    , hasViewRay :: IORef (Bool)
    , cameraPitch :: IORef (Double)
    , cameraYaw :: IORef (Double)
    , relativePointer :: IORef (GDRelativePointer.GDRelativePointer)
    , timeScale :: IORef (Double)
    , dialogueDelta :: IORef (Double)
    , orientationListening :: IORef (Bool)
    , orientationAvailable :: IORef (Bool)
    , orientationFromDevice :: IORef (Bool)
    , alpha :: IORef (Double)
    , beta :: IORef (Double)
    , gamma :: IORef (Double)
    , saves :: IORef (GDSceneSave.GDSceneSave)
    , flock :: IORef (GDFlock.GDFlock)
    , vibration :: IORef (GDDeviceVibration.GDDeviceVibration)
    , sceneMillis :: IORef (Int64)
    , objectTimers :: IORef (WeakHashMap.WeakHashMap)
    , tweens :: IORef (GDPositionTweens.GDPositionTweens)
    , cursorSampleFrame :: IORef (Int64)
    , lastCursorMotion :: IORef (Int64)
    , cursorX :: IORef (Int)
    , cursorY :: IORef (Int)
    , movedCursor :: IORef (Bool)
    , deferred :: IORef (ArrayList.ArrayList)
    , timerStarts :: IORef (HashMap.HashMap)
    , pausedTimers :: IORef (HashMap.HashMap)
    , sceneRemainder :: IORef (Double)
    , layerRemainders :: IORef (HashMap.HashMap)
    , layerDeltas :: IORef (HashMap.HashMap)
    , frameTimes :: IORef (ArrayDeque.ArrayDeque)
    , framesPerSecond :: IORef (Double)
    , frameIndexField :: IORef (Int64)
    , generation :: IORef (Int)
    , lights :: IORef (GDLightMap.GDLightMap)
    , topDown :: IORef (GDTopDownMotion.GDTopDownMotion)
    , roomCamera :: IORef (GDRoomCamera.GDRoomCamera)
    , unitSelection :: IORef (GDRtsSelection.GDRtsSelection)
    , sliderNumbers :: IORef (HashMap.HashMap)
    , paths :: IORef (GDPathMotion.GDPathMotion)
    , navigation :: IORef (GDPathMotion.GDPathMotion)
    , flashes :: IORef (WeakHashMap.WeakHashMap)
    , platforms :: IORef (GDPlatformMotion.GDPlatformMotion)
    , hedgehog :: IORef (GDHedgehogMotion.GDHedgehogMotion)
    , worlds :: IORef (ArrayList.ArrayList)
    , jointConnectors :: IORef (WeakHashMap.WeakHashMap)
    , externalX :: IORef (Int)
    , externalY :: IORef (Int)
    , worldImages :: IORef (HashMap.HashMap)
    , followedViews :: IORef (HashMap.HashMap)
    , followLimits :: IORef (HashMap.HashMap)
    , lastPressedCode :: IORef (Int)
    , keySeen :: IORef (Bool)
    , polledLetters :: IORef (Int)
    , controllerNames :: IORef (HashMap.HashMap)
    , controllerButtons :: IORef (HashMap.HashMap)
    , lastButtonIds :: IORef (HashMap.HashMap)
    , stickPositions :: IORef (HashMap.HashMap)
    , pollsSpace :: IORef (Bool)
    , pollsControl :: IORef (Bool)
    , releasedGroups :: IORef (HashMap.HashMap)
    , linkedPresses :: IORef (ArrayDeque.ArrayDeque)
    , nearestByNode :: IORef (HashMap.HashMap)
    , instanceRandom :: IORef (Random.Random)
    , instancePicks :: IORef (HashMap.HashMap)
    , oscillations :: IORef (WeakHashMap.WeakHashMap)
    , attachments :: IORef (WeakHashMap.WeakHashMap)
    , depthOffsets :: IORef (HashMap.HashMap)
    , creationDepths :: IORef (HashMap.HashMap)
    , initialDepthPending :: IORef (Bool)
    , initialDepthChecked :: IORef (Bool)
    }

instance JavaNull GDInstructionState where
    javaNull = javaNullRecord "GDInstructionState"

instance JavaEquals GDInstructionState where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDInstructionState where
    (==) = jrecordEquals

instance JavaObjectClass GDInstructionState where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDInstructionState"

instance (a ~ (GDDialogueTree.GDDialogueTree)) => JavaFieldOf.JFieldOf "dialogue" GDInstructionState a where
    jfieldOf object = object.dialogue

instance (a ~ (AllBinaryGameLayerManager.AllBinaryGameLayerManager)) => JavaFieldOf.JFieldOf "layerManager" GDInstructionState a where
    jfieldOf object = object.layerManager

instance (a ~ (GDInstructionVariables.GDInstructionVariables)) => JavaFieldOf.JFieldOf "variables" GDInstructionState a where
    jfieldOf object = object.variables

instance (a ~ (GDQuestUI.GDQuestUI)) => JavaFieldOf.JFieldOf "quests" GDInstructionState a where
    jfieldOf object = object.quests

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "layerTimeScale" GDInstructionState a where
    jfieldOf object = object.layerTimeScale

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "cameraZooms" GDInstructionState a where
    jfieldOf object = object.cameraZooms

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "dungeonLayers" GDInstructionState a where
    jfieldOf object = object.dungeonLayers

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "cameraAngles" GDInstructionState a where
    jfieldOf object = object.cameraAngles

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "cameraX" GDInstructionState a where
    jfieldOf object = object.cameraX

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "cameraY" GDInstructionState a where
    jfieldOf object = object.cameraY

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "originalColors" GDInstructionState a where
    jfieldOf object = object.originalColors

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "effects" GDInstructionState a where
    jfieldOf object = object.effects

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "storage" GDInstructionState a where
    jfieldOf object = object.storage

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "down" GDInstructionState a where
    jfieldOf object = object.down

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "pressed" GDInstructionState a where
    jfieldOf object = object.pressed

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "released" GDInstructionState a where
    jfieldOf object = object.released

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "releasedControllers" GDInstructionState a where
    jfieldOf object = object.releasedControllers

instance (a ~ (GDVoiceRecognition.GDVoiceRecognition)) => JavaFieldOf.JFieldOf "voiceRecognition" GDInstructionState a where
    jfieldOf object = object.voiceRecognition

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "controllerPresses" GDInstructionState a where
    jfieldOf object = object.controllerPresses

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "controllerReleases" GDInstructionState a where
    jfieldOf object = object.controllerReleases

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "heldButtons" GDInstructionState a where
    jfieldOf object = object.heldButtons

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "controllerDown" GDInstructionState a where
    jfieldOf object = object.controllerDown

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "sceneStarted" GDInstructionState a where
    jfieldOf object = object.sceneStarted

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "fades" GDInstructionState a where
    jfieldOf object = object.fades

instance (a ~ (ConcurrentLinkedQueue.ConcurrentLinkedQueue)) => JavaFieldOf.JFieldOf "responses" GDInstructionState a where
    jfieldOf object = object.responses

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "heldEvents" GDInstructionState a where
    jfieldOf object = object.heldEvents

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "opened" GDInstructionState a where
    jfieldOf object = object.opened

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "resumed" GDInstructionState a where
    jfieldOf object = object.resumed

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "touchStarted" GDInstructionState a where
    jfieldOf object = object.touchStarted

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "attracted" GDInstructionState a where
    jfieldOf object = object.attracted

instance (a ~ (GDCurvePath.GDCurvePath)) => JavaFieldOf.JFieldOf "curves" GDInstructionState a where
    jfieldOf object = object.curves

instance (a ~ (Swipe.Swipe)) => JavaFieldOf.JFieldOf "swipe" GDInstructionState a where
    jfieldOf object = object.swipe

instance (a ~ (Swipe.Swipe)) => JavaFieldOf.JFieldOf "objectSwipe" GDInstructionState a where
    jfieldOf object = object.objectSwipe

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "touchStarts" GDInstructionState a where
    jfieldOf object = object.touchStarts

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "touchEnds" GDInstructionState a where
    jfieldOf object = object.touchEnds

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "layerListMap" GDInstructionState a where
    jfieldOf object = object.layerListMap

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "touchPoints" GDInstructionState a where
    jfieldOf object = object.touchPoints

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "structureStrings" GDInstructionState a where
    jfieldOf object = object.structureStrings

instance (a ~ (String)) => JavaFieldOf.JFieldOf "clickedObject" GDInstructionState a where
    jfieldOf object = object.clickedObject

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "pressedPoints" GDInstructionState a where
    jfieldOf object = object.pressedPoints

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "clickStarts" GDInstructionState a where
    jfieldOf object = object.clickStarts

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "clickEnds" GDInstructionState a where
    jfieldOf object = object.clickEnds

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "layersVisible" GDInstructionState a where
    jfieldOf object = object.layersVisible

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "disabledBehaviors" GDInstructionState a where
    jfieldOf object = object.disabledBehaviors

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "bombCandidates" GDInstructionState a where
    jfieldOf object = object.bombCandidates

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "stacks" GDInstructionState a where
    jfieldOf object = object.stacks

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "flipNames" GDInstructionState a where
    jfieldOf object = object.flipNames

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "spritePoints" GDInstructionState a where
    jfieldOf object = object.spritePoints

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "reflections" GDInstructionState a where
    jfieldOf object = object.reflections

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pressedButton" GDInstructionState a where
    jfieldOf object = object.pressedButton

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "pressNumberField" GDInstructionState a where
    jfieldOf object = object.pressNumberField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "randomIndexField" GDInstructionState a where
    jfieldOf object = object.randomIndexField

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "selectorStart" GDInstructionState a where
    jfieldOf object = object.selectorStart

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "switches" GDInstructionState a where
    jfieldOf object = object.switches

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "previousSwitches" GDInstructionState a where
    jfieldOf object = object.previousSwitches

instance (a ~ (String)) => JavaFieldOf.JFieldOf "selectedTool" GDInstructionState a where
    jfieldOf object = object.selectedTool

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "shadows" GDInstructionState a where
    jfieldOf object = object.shadows

instance (a ~ (GDPanelControls.GDPanelControls)) => JavaFieldOf.JFieldOf "panelControls" GDInstructionState a where
    jfieldOf object = object.panelControls

instance (a ~ (GDEventForces.GDEventForces)) => JavaFieldOf.JFieldOf "eventForces" GDInstructionState a where
    jfieldOf object = object.eventForces

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "joystickPads" GDInstructionState a where
    jfieldOf object = object.joystickPads

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "stickAngles" GDInstructionState a where
    jfieldOf object = object.stickAngles

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "touchSticks" GDInstructionState a where
    jfieldOf object = object.touchSticks

instance (a ~ (GPoint.GPoint)) => JavaFieldOf.JFieldOf "idlePoint" GDInstructionState a where
    jfieldOf object = object.idlePoint

instance (a ~ (Values.Values)) => JavaFieldOf.JFieldOf "dialogs" GDInstructionState a where
    jfieldOf object = object.dialogs

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "titleClicks" GDInstructionState a where
    jfieldOf object = object.titleClicks

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "orbits" GDInstructionState a where
    jfieldOf object = object.orbits

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "sceneFractions" GDInstructionState a where
    jfieldOf object = object.sceneFractions

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "eventNumbers" GDInstructionState a where
    jfieldOf object = object.eventNumbers

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "groupCamera" GDInstructionState a where
    jfieldOf object = object.groupCamera

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "drags" GDInstructionState a where
    jfieldOf object = object.drags

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "droppedField" GDInstructionState a where
    jfieldOf object = object.droppedField

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "dragOrigins" GDInstructionState a where
    jfieldOf object = object.dragOrigins

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "dragReturns" GDInstructionState a where
    jfieldOf object = object.dragReturns

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "cancelledDrags" GDInstructionState a where
    jfieldOf object = object.cancelledDrags

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "spawners" GDInstructionState a where
    jfieldOf object = object.spawners

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "linkMotion" GDInstructionState a where
    jfieldOf object = object.linkMotion

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "sliderValues" GDInstructionState a where
    jfieldOf object = object.sliderValues

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "sliderMaximum" GDInstructionState a where
    jfieldOf object = object.sliderMaximum

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "viewControls" GDInstructionState a where
    jfieldOf object = object.viewControls

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "controlPointers" GDInstructionState a where
    jfieldOf object = object.controlPointers

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sampledX" GDInstructionState a where
    jfieldOf object = object.sampledX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sampledY" GDInstructionState a where
    jfieldOf object = object.sampledY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sampledColor" GDInstructionState a where
    jfieldOf object = object.sampledColor

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "sampled" GDInstructionState a where
    jfieldOf object = object.sampled

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "strokeLayers" GDInstructionState a where
    jfieldOf object = object.strokeLayers

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "strokeBackground" GDInstructionState a where
    jfieldOf object = object.strokeBackground

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "displayImageUnavailable" GDInstructionState a where
    jfieldOf object = object.displayImageUnavailable

instance (a ~ (GDNoise2D.GDNoise2D)) => JavaFieldOf.JFieldOf "noise" GDInstructionState a where
    jfieldOf object = object.noise

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "fieldPaths" GDInstructionState a where
    jfieldOf object = object.fieldPaths

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "noiseFrequencies" GDInstructionState a where
    jfieldOf object = object.noiseFrequencies

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "noiseOctaves" GDInstructionState a where
    jfieldOf object = object.noiseOctaves

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "noisePersistence" GDInstructionState a where
    jfieldOf object = object.noisePersistence

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "noiseLacunarity" GDInstructionState a where
    jfieldOf object = object.noiseLacunarity

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "rayX" GDInstructionState a where
    jfieldOf object = object.rayX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "rayY" GDInstructionState a where
    jfieldOf object = object.rayY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "rayZ" GDInstructionState a where
    jfieldOf object = object.rayZ

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "rayDX" GDInstructionState a where
    jfieldOf object = object.rayDX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "rayDY" GDInstructionState a where
    jfieldOf object = object.rayDY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "rayDZ" GDInstructionState a where
    jfieldOf object = object.rayDZ

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "intersectionX" GDInstructionState a where
    jfieldOf object = object.intersectionX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "intersectionY" GDInstructionState a where
    jfieldOf object = object.intersectionY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hasViewRay" GDInstructionState a where
    jfieldOf object = object.hasViewRay

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cameraPitch" GDInstructionState a where
    jfieldOf object = object.cameraPitch

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cameraYaw" GDInstructionState a where
    jfieldOf object = object.cameraYaw

instance (a ~ (GDRelativePointer.GDRelativePointer)) => JavaFieldOf.JFieldOf "relativePointer" GDInstructionState a where
    jfieldOf object = object.relativePointer

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "timeScale" GDInstructionState a where
    jfieldOf object = object.timeScale

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "dialogueDelta" GDInstructionState a where
    jfieldOf object = object.dialogueDelta

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "orientationListening" GDInstructionState a where
    jfieldOf object = object.orientationListening

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "orientationAvailable" GDInstructionState a where
    jfieldOf object = object.orientationAvailable

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "orientationFromDevice" GDInstructionState a where
    jfieldOf object = object.orientationFromDevice

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "alpha" GDInstructionState a where
    jfieldOf object = object.alpha

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "beta" GDInstructionState a where
    jfieldOf object = object.beta

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "gamma" GDInstructionState a where
    jfieldOf object = object.gamma

instance (a ~ (GDSceneSave.GDSceneSave)) => JavaFieldOf.JFieldOf "saves" GDInstructionState a where
    jfieldOf object = object.saves

instance (a ~ (GDFlock.GDFlock)) => JavaFieldOf.JFieldOf "flock" GDInstructionState a where
    jfieldOf object = object.flock

instance (a ~ (GDDeviceVibration.GDDeviceVibration)) => JavaFieldOf.JFieldOf "vibration" GDInstructionState a where
    jfieldOf object = object.vibration

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "sceneMillis" GDInstructionState a where
    jfieldOf object = object.sceneMillis

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "objectTimers" GDInstructionState a where
    jfieldOf object = object.objectTimers

instance (a ~ (GDPositionTweens.GDPositionTweens)) => JavaFieldOf.JFieldOf "tweens" GDInstructionState a where
    jfieldOf object = object.tweens

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "cursorSampleFrame" GDInstructionState a where
    jfieldOf object = object.cursorSampleFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "lastCursorMotion" GDInstructionState a where
    jfieldOf object = object.lastCursorMotion

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "cursorX" GDInstructionState a where
    jfieldOf object = object.cursorX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "cursorY" GDInstructionState a where
    jfieldOf object = object.cursorY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "movedCursor" GDInstructionState a where
    jfieldOf object = object.movedCursor

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "deferred" GDInstructionState a where
    jfieldOf object = object.deferred

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "timerStarts" GDInstructionState a where
    jfieldOf object = object.timerStarts

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "pausedTimers" GDInstructionState a where
    jfieldOf object = object.pausedTimers

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "sceneRemainder" GDInstructionState a where
    jfieldOf object = object.sceneRemainder

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "layerRemainders" GDInstructionState a where
    jfieldOf object = object.layerRemainders

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "layerDeltas" GDInstructionState a where
    jfieldOf object = object.layerDeltas

instance (a ~ (ArrayDeque.ArrayDeque)) => JavaFieldOf.JFieldOf "frameTimes" GDInstructionState a where
    jfieldOf object = object.frameTimes

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "framesPerSecond" GDInstructionState a where
    jfieldOf object = object.framesPerSecond

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "frameIndexField" GDInstructionState a where
    jfieldOf object = object.frameIndexField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "generation" GDInstructionState a where
    jfieldOf object = object.generation

instance (a ~ (GDLightMap.GDLightMap)) => JavaFieldOf.JFieldOf "lights" GDInstructionState a where
    jfieldOf object = object.lights

instance (a ~ (GDTopDownMotion.GDTopDownMotion)) => JavaFieldOf.JFieldOf "topDown" GDInstructionState a where
    jfieldOf object = object.topDown

instance (a ~ (GDRoomCamera.GDRoomCamera)) => JavaFieldOf.JFieldOf "roomCamera" GDInstructionState a where
    jfieldOf object = object.roomCamera

instance (a ~ (GDRtsSelection.GDRtsSelection)) => JavaFieldOf.JFieldOf "unitSelection" GDInstructionState a where
    jfieldOf object = object.unitSelection

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "sliderNumbers" GDInstructionState a where
    jfieldOf object = object.sliderNumbers

instance (a ~ (GDPathMotion.GDPathMotion)) => JavaFieldOf.JFieldOf "paths" GDInstructionState a where
    jfieldOf object = object.paths

instance (a ~ (GDPathMotion.GDPathMotion)) => JavaFieldOf.JFieldOf "navigation" GDInstructionState a where
    jfieldOf object = object.navigation

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "flashes" GDInstructionState a where
    jfieldOf object = object.flashes

instance (a ~ (GDPlatformMotion.GDPlatformMotion)) => JavaFieldOf.JFieldOf "platforms" GDInstructionState a where
    jfieldOf object = object.platforms

instance (a ~ (GDHedgehogMotion.GDHedgehogMotion)) => JavaFieldOf.JFieldOf "hedgehog" GDInstructionState a where
    jfieldOf object = object.hedgehog

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "worlds" GDInstructionState a where
    jfieldOf object = object.worlds

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "jointConnectors" GDInstructionState a where
    jfieldOf object = object.jointConnectors

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "externalX" GDInstructionState a where
    jfieldOf object = object.externalX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "externalY" GDInstructionState a where
    jfieldOf object = object.externalY

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "worldImages" GDInstructionState a where
    jfieldOf object = object.worldImages

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "followedViews" GDInstructionState a where
    jfieldOf object = object.followedViews

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "followLimits" GDInstructionState a where
    jfieldOf object = object.followLimits

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastPressedCode" GDInstructionState a where
    jfieldOf object = object.lastPressedCode

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "keySeen" GDInstructionState a where
    jfieldOf object = object.keySeen

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "polledLetters" GDInstructionState a where
    jfieldOf object = object.polledLetters

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "controllerNames" GDInstructionState a where
    jfieldOf object = object.controllerNames

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "controllerButtons" GDInstructionState a where
    jfieldOf object = object.controllerButtons

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "lastButtonIds" GDInstructionState a where
    jfieldOf object = object.lastButtonIds

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "stickPositions" GDInstructionState a where
    jfieldOf object = object.stickPositions

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pollsSpace" GDInstructionState a where
    jfieldOf object = object.pollsSpace

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pollsControl" GDInstructionState a where
    jfieldOf object = object.pollsControl

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "releasedGroups" GDInstructionState a where
    jfieldOf object = object.releasedGroups

instance (a ~ (ArrayDeque.ArrayDeque)) => JavaFieldOf.JFieldOf "linkedPresses" GDInstructionState a where
    jfieldOf object = object.linkedPresses

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "nearestByNode" GDInstructionState a where
    jfieldOf object = object.nearestByNode

instance (a ~ (Random.Random)) => JavaFieldOf.JFieldOf "instanceRandom" GDInstructionState a where
    jfieldOf object = object.instanceRandom

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "instancePicks" GDInstructionState a where
    jfieldOf object = object.instancePicks

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "oscillations" GDInstructionState a where
    jfieldOf object = object.oscillations

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "attachments" GDInstructionState a where
    jfieldOf object = object.attachments

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "depthOffsets" GDInstructionState a where
    jfieldOf object = object.depthOffsets

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "creationDepths" GDInstructionState a where
    jfieldOf object = object.creationDepths

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialDepthPending" GDInstructionState a where
    jfieldOf object = object.initialDepthPending

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialDepthChecked" GDInstructionState a where
    jfieldOf object = object.initialDepthChecked

rETURN_TWEEN :: String
rETURN_TWEEN = "__CancellableDraggable"

orientationSource :: IORef (OrientationSource.OrientationSource)
{-# NOINLINE orientationSource #-}
orientationSource = unsafePerformIO ((OrientationSource.new_) >>= newIORef)

nO_PHYSICS_POINTER :: Int
nO_PHYSICS_POINTER = ((-2147483648) :: Int)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDInstructionState
newRecord_ = do
    header_ <- newJavaHeader
    dialogue <- newIORef javaNull
    layerManager <- newIORef javaNull
    variables <- newIORef javaNull
    quests <- newIORef javaNull
    layerTimeScale <- newIORef javaNull
    cameraZooms <- newIORef javaNull
    dungeonLayers <- newIORef javaNull
    cameraAngles <- newIORef javaNull
    cameraX <- newIORef javaNull
    cameraY <- newIORef javaNull
    originalColors <- newIORef javaNull
    effects <- newIORef javaNull
    storage <- newIORef javaNull
    down <- newIORef javaNull
    pressed <- newIORef javaNull
    released <- newIORef javaNull
    releasedControllers <- newIORef javaNull
    voiceRecognition <- newIORef javaNull
    controllerPresses <- newIORef javaNull
    controllerReleases <- newIORef javaNull
    heldButtons <- newIORef javaNull
    controllerDown <- newIORef javaNull
    sceneStarted <- newIORef False
    fades <- newIORef javaNull
    responses <- newIORef javaNull
    heldEvents <- newIORef javaNull
    opened <- newIORef False
    resumed <- newIORef False
    touchStarted <- newIORef False
    attracted <- newIORef javaNull
    curves <- newIORef javaNull
    swipe <- newIORef javaNull
    objectSwipe <- newIORef javaNull
    touchStarts <- newIORef javaNull
    touchEnds <- newIORef javaNull
    layerListMap <- newIORef javaNull
    touchPoints <- newIORef javaNull
    structureStrings <- newIORef javaNull
    clickedObject <- newIORef ""
    pressedPoints <- newIORef javaNull
    clickStarts <- newIORef javaNull
    clickEnds <- newIORef javaNull
    layersVisible <- newIORef javaNull
    disabledBehaviors <- newIORef javaNull
    bombCandidates <- newIORef javaNull
    stacks <- newIORef javaNull
    flipNames <- newIORef javaNull
    spritePoints <- newIORef javaNull
    reflections <- newIORef javaNull
    pressedButton <- newIORef 0
    pressNumberField <- newIORef 0
    randomIndexField <- newIORef 0
    selectorStart <- newIORef 0
    switches <- newIORef javaNull
    previousSwitches <- newIORef javaNull
    selectedTool <- newIORef ""
    shadows <- newIORef javaNull
    panelControls <- newIORef javaNull
    eventForces <- newIORef javaNull
    joystickPads <- newIORef javaNull
    stickAngles <- newIORef javaNull
    touchSticks <- newIORef javaNull
    idlePoint <- newIORef javaNull
    dialogs <- newIORef javaNull
    titleClicks <- newIORef javaNull
    orbits <- newIORef javaNull
    sceneFractions <- newIORef javaNull
    eventNumbers <- newIORef javaNull
    groupCamera <- newIORef False
    drags <- newIORef javaNull
    droppedField <- newIORef javaNull
    dragOrigins <- newIORef javaNull
    dragReturns <- newIORef javaNull
    cancelledDrags <- newIORef javaNull
    spawners <- newIORef javaNull
    linkMotion <- newIORef javaNull
    sliderValues <- newIORef javaNull
    sliderMaximum <- newIORef javaNull
    viewControls <- newIORef javaNull
    controlPointers <- newIORef javaNull
    sampledX <- newIORef 0
    sampledY <- newIORef 0
    sampledColor <- newIORef 0
    sampled <- newIORef False
    strokeLayers <- newIORef javaNull
    strokeBackground <- newIORef 0
    displayImageUnavailable <- newIORef False
    noise <- newIORef javaNull
    fieldPaths <- newIORef javaNull
    noiseFrequencies <- newIORef javaNull
    noiseOctaves <- newIORef javaNull
    noisePersistence <- newIORef javaNull
    noiseLacunarity <- newIORef javaNull
    rayX <- newIORef 0.0
    rayY <- newIORef 0.0
    rayZ <- newIORef 0.0
    rayDX <- newIORef 0.0
    rayDY <- newIORef 0.0
    rayDZ <- newIORef 0.0
    intersectionX <- newIORef 0.0
    intersectionY <- newIORef 0.0
    hasViewRay <- newIORef False
    cameraPitch <- newIORef 0.0
    cameraYaw <- newIORef 0.0
    relativePointer <- newIORef javaNull
    timeScale <- newIORef 0.0
    dialogueDelta <- newIORef 0.0
    orientationListening <- newIORef False
    orientationAvailable <- newIORef False
    orientationFromDevice <- newIORef False
    alpha <- newIORef 0.0
    beta <- newIORef 0.0
    gamma <- newIORef 0.0
    saves <- newIORef javaNull
    flock <- newIORef javaNull
    vibration <- newIORef javaNull
    sceneMillis <- newIORef 0
    objectTimers <- newIORef javaNull
    tweens <- newIORef javaNull
    cursorSampleFrame <- newIORef 0
    lastCursorMotion <- newIORef 0
    cursorX <- newIORef 0
    cursorY <- newIORef 0
    movedCursor <- newIORef False
    deferred <- newIORef javaNull
    timerStarts <- newIORef javaNull
    pausedTimers <- newIORef javaNull
    sceneRemainder <- newIORef 0.0
    layerRemainders <- newIORef javaNull
    layerDeltas <- newIORef javaNull
    frameTimes <- newIORef javaNull
    framesPerSecond <- newIORef 0.0
    frameIndexField <- newIORef 0
    generation <- newIORef 0
    lights <- newIORef javaNull
    topDown <- newIORef javaNull
    roomCamera <- newIORef javaNull
    unitSelection <- newIORef javaNull
    sliderNumbers <- newIORef javaNull
    paths <- newIORef javaNull
    navigation <- newIORef javaNull
    flashes <- newIORef javaNull
    platforms <- newIORef javaNull
    hedgehog <- newIORef javaNull
    worlds <- newIORef javaNull
    jointConnectors <- newIORef javaNull
    externalX <- newIORef 0
    externalY <- newIORef 0
    worldImages <- newIORef javaNull
    followedViews <- newIORef javaNull
    followLimits <- newIORef javaNull
    lastPressedCode <- newIORef 0
    keySeen <- newIORef False
    polledLetters <- newIORef 0
    controllerNames <- newIORef javaNull
    controllerButtons <- newIORef javaNull
    lastButtonIds <- newIORef javaNull
    stickPositions <- newIORef javaNull
    pollsSpace <- newIORef False
    pollsControl <- newIORef False
    releasedGroups <- newIORef javaNull
    linkedPresses <- newIORef javaNull
    nearestByNode <- newIORef javaNull
    instanceRandom <- newIORef javaNull
    instancePicks <- newIORef javaNull
    oscillations <- newIORef javaNull
    attachments <- newIORef javaNull
    depthOffsets <- newIORef javaNull
    creationDepths <- newIORef javaNull
    initialDepthPending <- newIORef False
    initialDepthChecked <- newIORef False
    let this = GDInstructionState header_ dialogue layerManager variables quests layerTimeScale cameraZooms dungeonLayers cameraAngles cameraX cameraY originalColors effects storage down pressed released releasedControllers voiceRecognition controllerPresses controllerReleases heldButtons controllerDown sceneStarted fades responses heldEvents opened resumed touchStarted attracted curves swipe objectSwipe touchStarts touchEnds layerListMap touchPoints structureStrings clickedObject pressedPoints clickStarts clickEnds layersVisible disabledBehaviors bombCandidates stacks flipNames spritePoints reflections pressedButton pressNumberField randomIndexField selectorStart switches previousSwitches selectedTool shadows panelControls eventForces joystickPads stickAngles touchSticks idlePoint dialogs titleClicks orbits sceneFractions eventNumbers groupCamera drags droppedField dragOrigins dragReturns cancelledDrags spawners linkMotion sliderValues sliderMaximum viewControls controlPointers sampledX sampledY sampledColor sampled strokeLayers strokeBackground displayImageUnavailable noise fieldPaths noiseFrequencies noiseOctaves noisePersistence noiseLacunarity rayX rayY rayZ rayDX rayDY rayDZ intersectionX intersectionY hasViewRay cameraPitch cameraYaw relativePointer timeScale dialogueDelta orientationListening orientationAvailable orientationFromDevice alpha beta gamma saves flock vibration sceneMillis objectTimers tweens cursorSampleFrame lastCursorMotion cursorX cursorY movedCursor deferred timerStarts pausedTimers sceneRemainder layerRemainders layerDeltas frameTimes framesPerSecond frameIndexField generation lights topDown roomCamera unitSelection sliderNumbers paths navigation flashes platforms hedgehog worlds jointConnectors externalX externalY worldImages followedViews followLimits lastPressedCode keySeen polledLetters controllerNames controllerButtons lastButtonIds stickPositions pollsSpace pollsControl releasedGroups linkedPresses nearestByNode instanceRandom instancePicks oscillations attachments depthOffsets creationDepths initialDepthPending initialDepthChecked
    jregisterLevel header_ this
    jregisterMethod header_ "cameraZoom" (\() -> cameraZoom_impl this)
    jregisterMethod header_ "setCameraZoom" (\() -> setCameraZoom_impl this)
    jregisterMethod header_ "copyCameraAngle" (\() -> copyCameraAngle_impl this)
    jregisterMethod header_ "cameraLeft" (\() -> cameraLeft_impl this)
    jregisterMethod header_ "cameraTop" (\() -> cameraTop_impl this)
    jregisterMethod header_ "installVoiceRecognition" (\() -> installVoiceRecognition_impl this)
    jregisterMethod header_ "firstMatch" (\() -> firstMatch_impl this)
    jregisterMethod header_ "booleanArgument" (\() -> booleanArgument_impl this)
    jregisterMethod header_ "swipePoint" (\() -> swipePoint_impl this)
    jregisterMethod header_ "layerVisible" (\() -> layerVisible_impl this)
    jregisterMethod header_ "setLayerVisible" (\() -> setLayerVisible_impl this)
    jregisterMethod header_ "initiallyHidden" (\() -> initiallyHidden_impl this)
    jregisterMethod header_ "inside" (\() -> inside_j2_impl this)
    jregisterMethod header_ "inside_3" (\() -> inside_j3_impl this)
    jregisterMethod header_ "enableBehavior" (\() -> enableBehavior_impl this)
    jregisterMethod header_ "initializeBombPlayer" (\() -> initializeBombPlayer_impl this)
    jregisterMethod header_ "enabled" (\() -> enabled_impl this)
    jregisterMethod header_ "stack" (\() -> stack_impl this)
    jregisterMethod header_ "configureFlip" (\() -> configureFlip_impl this)
    jregisterMethod header_ "flipped" (\() -> flipped_impl this)
    jregisterMethod header_ "flip" (\() -> flip_impl this)
    jregisterMethod header_ "needsSpritePoints" (\() -> needsSpritePoints_impl this)
    jregisterMethod header_ "registerPoint" (\() -> registerPoint_j5_impl this)
    jregisterMethod header_ "registerPoint_7" (\() -> registerPoint_j7_impl this)
    jregisterMethod header_ "hasOffsetOrigin" (\() -> hasOffsetOrigin_impl this)
    jregisterMethod header_ "spriteWorldPoint" (\() -> spriteWorldPoint_impl this)
    jregisterMethod header_ "pointOffset" (\() -> pointOffset_impl this)
    jregisterMethod header_ "pointerDown" (\() -> pointerDown_j1_impl this)
    jregisterMethod header_ "pressNumber" (\() -> pressNumber_impl this)
    jregisterMethod header_ "touchBeganOnSide" (\() -> touchBeganOnSide_impl this)
    jregisterMethod header_ "pointerDown_0" (\() -> pointerDown_j0_impl this)
    jregisterMethod header_ "randomIndex" (\() -> randomIndex_impl this)
    jregisterMethod header_ "chooseRandom" (\() -> chooseRandom_impl this)
    jregisterMethod header_ "pressedCenter" (\() -> pressedCenter_impl this)
    jregisterMethod header_ "startingSelectors" (\() -> startingSelectors_impl this)
    jregisterMethod header_ "updateSelector" (\() -> updateSelector_impl this)
    jregisterMethod header_ "pressingAny" (\() -> pressingAny_impl this)
    jregisterMethod header_ "hasPointerInput" (\() -> hasPointerInput_impl this)
    jregisterMethod header_ "updateSwitch" (\() -> updateSwitch_impl this)
    jregisterMethod header_ "setSwitch" (\() -> setSwitch_impl this)
    jregisterMethod header_ "checked" (\() -> checked_impl this)
    jregisterMethod header_ "justSwitched" (\() -> justSwitched_impl this)
    jregisterMethod header_ "registerTouchStick" (\() -> registerTouchStick_impl this)
    jregisterMethod header_ "touchStick" (\() -> touchStick_impl this)
    jregisterMethod header_ "stickPosition" (\() -> stickPosition_impl this)
    jregisterMethod header_ "joystick" (\() -> joystick_impl this)
    jregisterMethod header_ "activateJoystick" (\() -> activateJoystick_impl this)
    jregisterMethod header_ "pressingX" (\() -> pressingX_impl this)
    jregisterMethod header_ "pressedOutside" (\() -> pressedOutside_impl this)
    jregisterMethod header_ "pressing" (\() -> pressing_impl this)
    jregisterMethod header_ "overPointer" (\() -> overPointer_impl this)
    jregisterMethod header_ "hovered" (\() -> hovered_impl this)
    jregisterMethod header_ "clickedIndex" (\() -> clickedIndex_impl this)
    jregisterMethod header_ "updateInputFocus" (\() -> updateInputFocus_impl this)
    jregisterMethod header_ "dialogCoordinate" (\() -> dialogCoordinate_impl this)
    jregisterMethod header_ "titleHit" (\() -> titleHit_impl this)
    jregisterMethod header_ "choiceClicked" (\() -> choiceClicked_impl this)
    jregisterMethod header_ "hasDialogueClick" (\() -> hasDialogueClick_impl this)
    jregisterMethod header_ "clicked" (\() -> clicked_impl this)
    jregisterMethod header_ "groupCoordinate" (\() -> groupCoordinate_impl this)
    jregisterMethod header_ "overNamedObjects" (\() -> overNamedObjects_impl this)
    jregisterMethod header_ "usesGroupCamera" (\() -> usesGroupCamera_impl this)
    jregisterMethod header_ "dragCancelled" (\() -> dragCancelled_impl this)
    jregisterMethod header_ "cancelDrag" (\() -> cancelDrag_impl this)
    jregisterMethod header_ "finishDragReturns" (\() -> finishDragReturns_impl this)
    jregisterMethod header_ "dragging" (\() -> dragging_impl this)
    jregisterMethod header_ "dropped" (\() -> dropped_impl this)
    jregisterMethod header_ "beginDrag" (\() -> beginDrag_impl this)
    jregisterMethod header_ "startTouch" (\() -> startTouch_impl this)
    jregisterMethod header_ "moveTouch" (\() -> moveTouch_impl this)
    jregisterMethod header_ "updateButton" (\() -> updateButton_impl this)
    jregisterMethod header_ "spawner" (\() -> spawner_impl this)
    jregisterMethod header_ "stepLinkedPaths" (\() -> stepLinkedPaths_impl this)
    jregisterMethod header_ "stepTurrets" (\() -> stepTurrets_impl this)
    jregisterMethod header_ "updateAbilities" (\() -> updateAbilities_impl this)
    jregisterMethod header_ "updateScroll" (\() -> updateScroll_impl this)
    jregisterMethod header_ "pinching" (\() -> pinching_impl this)
    jregisterMethod header_ "pinchCenter" (\() -> pinchCenter_impl this)
    jregisterMethod header_ "startedTouches" (\() -> startedTouches_impl this)
    jregisterMethod header_ "hasPointer" (\() -> hasPointer_impl this)
    jregisterMethod header_ "startedId" (\() -> startedId_impl this)
    jregisterMethod header_ "hasTouchEnded" (\() -> hasTouchEnded_impl this)
    jregisterMethod header_ "ended" (\() -> ended_impl this)
    jregisterMethod header_ "touchCoordinate" (\() -> touchCoordinate_impl this)
    jregisterMethod header_ "draggingControl" (\() -> draggingControl_impl this)
    jregisterMethod header_ "hasViewControl" (\() -> hasViewControl_impl this)
    jregisterMethod header_ "addViewControl" (\() -> addViewControl_impl this)
    jregisterMethod header_ "controlInput" (\() -> controlInput_impl this)
    jregisterMethod header_ "addStrokeSurface" (\() -> addStrokeSurface_impl this)
    jregisterMethod header_ "renderStroke" (\() -> renderStroke_impl this)
    jregisterMethod header_ "forgetStroke" (\() -> forgetStroke_impl this)
    jregisterMethod header_ "strokePixel" (\() -> strokePixel_impl this)
    jregisterMethod header_ "channel" (\() -> channel_j3_impl this)
    jregisterMethod header_ "addFieldPath" (\() -> addFieldPath_impl this)
    jregisterMethod header_ "noise2d" (\() -> noise2d_impl this)
    jregisterMethod header_ "setViewRay" (\() -> setViewRay_impl this)
    jregisterMethod header_ "listenForOrientation" (\() -> listenForOrientation_impl this)
    jregisterMethod header_ "orientationActive" (\() -> orientationActive_impl this)
    jregisterMethod header_ "orientationSample" (\() -> orientationSample_impl this)
    jregisterMethod header_ "keyboardOrientation" (\() -> keyboardOrientation_impl this)
    jregisterMethod header_ "orientationAlpha" (\() -> orientationAlpha_impl this)
    jregisterMethod header_ "orientationBeta" (\() -> orientationBeta_impl this)
    jregisterMethod header_ "orientationGamma" (\() -> orientationGamma_impl this)
    jregisterMethod header_ "objectTimer" (\() -> objectTimer_impl this)
    jregisterMethod header_ "resetObjectTimer" (\() -> resetObjectTimer_impl this)
    jregisterMethod header_ "pauseObjectTimer" (\() -> pauseObjectTimer_impl this)
    jregisterMethod header_ "hasObjectTimer" (\() -> hasObjectTimer_impl this)
    jregisterMethod header_ "objectTimerPaused" (\() -> objectTimerPaused_impl this)
    jregisterMethod header_ "objectTimerReached" (\() -> objectTimerReached_impl this)
    jregisterMethod header_ "readObjectTimer" (\() -> readObjectTimer_impl this)
    jregisterMethod header_ "removeObjectTimer" (\() -> removeObjectTimer_impl this)
    jregisterMethod header_ "objectSeconds" (\() -> objectSeconds_impl this)
    jregisterMethod header_ "sceneTime" (\() -> sceneTime_impl this)
    jregisterMethod header_ "cursorMoving" (\() -> cursorMoving_impl this)
    jregisterMethod header_ "cursorStill" (\() -> cursorStill_impl this)
    jregisterMethod header_ "afterSeconds_overload1" (\() -> afterSeconds_overload1_impl this)
    jregisterMethod header_ "afterSeconds_overload2" (\() -> afterSeconds_overload2_impl this)
    jregisterMethod header_ "resumeDueCalls" (\() -> resumeDueCalls_impl this)
    jregisterMethod header_ "removeTimer" (\() -> removeTimer_impl this)
    jregisterMethod header_ "timerPaused" (\() -> timerPaused_impl this)
    jregisterMethod header_ "pauseTimer" (\() -> pauseTimer_impl this)
    jregisterMethod header_ "resetTimer" (\() -> resetTimer_impl this)
    jregisterMethod header_ "repeatEvery" (\() -> repeatEvery_impl this)
    jregisterMethod header_ "timerSeconds" (\() -> timerSeconds_impl this)
    jregisterMethod header_ "recordFrame" (\() -> recordFrame_impl this)
    jregisterMethod header_ "frameRate" (\() -> frameRate_impl this)
    jregisterMethod header_ "showFrameRate" (\() -> showFrameRate_impl this)
    jregisterMethod header_ "frameIndex" (\() -> frameIndex_impl this)
    jregisterMethod header_ "beginFrame" (\() -> beginFrame_j1_impl this)
    jregisterMethod header_ "beginFrame_2" (\() -> beginFrame_j2_impl this)
    jregisterMethod header_ "layerDelta" (\() -> layerDelta_impl this)
    jregisterMethod header_ "open" (\() -> open_impl this)
    jregisterMethod header_ "flash" (\() -> flash_impl this)
    jregisterMethod header_ "updateFlash" (\() -> updateFlash_impl this)
    jregisterMethod header_ "childKeys" (\() -> childKeys_impl this)
    jregisterMethod header_ "bindNestedChild" (\() -> bindNestedChild_impl this)
    jregisterMethod header_ "structureKeys" (\() -> structureKeys_impl this)
    jregisterMethod header_ "childCount" (\() -> childCount_impl this)
    jregisterMethod header_ "bindArrayChild" (\() -> bindArrayChild_impl this)
    jregisterMethod header_ "bindChild" (\() -> bindChild_impl this)
    jregisterMethod header_ "hasPhysics" (\() -> hasPhysics_impl this)
    jregisterMethod header_ "jointConnector" (\() -> jointConnector_impl this)
    jregisterMethod header_ "placeExternalLayout" (\() -> placeExternalLayout_impl this)
    jregisterMethod header_ "offsetExternalObject" (\() -> offsetExternalObject_impl this)
    jregisterMethod header_ "physics" (\() -> physics_impl this)
    jregisterMethod header_ "physicsCoordinate" (\() -> physicsCoordinate_impl this)
    jregisterMethod header_ "physicsPress" (\() -> physicsPress_impl this)
    jregisterMethod header_ "physicsHeld" (\() -> physicsHeld_impl this)
    jregisterMethod header_ "physicsPointer" (\() -> physicsPointer_impl this)
    jregisterMethod header_ "pointerReleased" (\() -> pointerReleased_impl this)
    jregisterMethod header_ "worldImage" (\() -> worldImage_impl this)
    jregisterMethod header_ "spriteEffect" (\() -> spriteEffect_impl this)
    jregisterMethod header_ "limitFollow" (\() -> limitFollow_impl this)
    jregisterMethod header_ "projectedOrigin" (\() -> projectedOrigin_impl this)
    jregisterMethod header_ "follow" (\() -> follow_impl this)
    jregisterMethod header_ "easeView" (\() -> easeView_impl this)
    jregisterMethod header_ "centerWorldView" (\() -> centerWorldView_impl this)
    jregisterMethod header_ "projectView" (\() -> projectView_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "polledLetterMask" (\() -> polledLetterMask_impl this)
    jregisterMethod header_ "lastPressedKey" (\() -> lastPressedKey_impl this)
    jregisterMethod header_ "gamepadButtonState" (\() -> gamepadButtonState_impl this)
    jregisterMethod header_ "gamepadCount" (\() -> gamepadCount_impl this)
    jregisterMethod header_ "buttonHeld" (\() -> buttonHeld_impl this)
    jregisterMethod header_ "buttonReleased" (\() -> buttonReleased_impl this)
    jregisterMethod header_ "stick" (\() -> stick_j3_impl this)
    jregisterMethod header_ "anyGamepadButtonReleased" (\() -> anyGamepadButtonReleased_impl this)
    jregisterMethod header_ "gamepadJustPressed" (\() -> gamepadJustPressed_impl this)
    jregisterMethod header_ "gamepadButton" (\() -> gamepadButton_j5_impl this)
    jregisterMethod header_ "lastButtonId" (\() -> lastButtonId_impl this)
    jregisterMethod header_ "gamepadStick" (\() -> gamepadStick_impl this)
    jregisterMethod header_ "axisValue" (\() -> axisValue_impl this)
    jregisterMethod header_ "gamepadButton_4" (\() -> gamepadButton_j4_impl this)
    jregisterMethod header_ "disconnectGamepad" (\() -> disconnectGamepad_impl this)
    jregisterMethod header_ "gamepadType" (\() -> gamepadType_impl this)
    jregisterMethod header_ "lastGamepadButton" (\() -> lastGamepadButton_impl this)
    jregisterMethod header_ "updateTextEntries" (\() -> updateTextEntries_impl this)
    jregisterMethod header_ "key" (\() -> key_impl this)
    jregisterMethod header_ "justPressed" (\() -> justPressed_impl this)
    jregisterMethod header_ "held" (\() -> held_impl this)
    jregisterMethod header_ "anyKeyPressed" (\() -> anyKeyPressed_impl this)
    jregisterMethod header_ "anyKeyReleased" (\() -> anyKeyReleased_impl this)
    jregisterMethod header_ "justReleased" (\() -> justReleased_impl this)
    jregisterMethod header_ "pollsPhysicalKey" (\() -> pollsPhysicalKey_impl this)
    jregisterMethod header_ "hasKey" (\() -> hasKey_impl this)
    jregisterMethod header_ "beginLinkedPress" (\() -> beginLinkedPress_impl this)
    jregisterMethod header_ "endLinkedPress" (\() -> endLinkedPress_impl this)
    jregisterMethod header_ "pickPressedGroup" (\() -> pickPressedGroup_impl this)
    jregisterMethod header_ "pickGroupAt" (\() -> pickGroupAt_impl this)
    jregisterMethod header_ "groupPick" (\() -> groupPick_impl this)
    jregisterMethod header_ "endGroupPick" (\() -> endGroupPick_impl this)
    jregisterMethod header_ "deleteGroupPick" (\() -> deleteGroupPick_impl this)
    jregisterMethod header_ "pickAt" (\() -> pickAt_impl this)
    jregisterMethod header_ "selectedLayers" (\() -> selectedLayers_impl this)
    jregisterMethod header_ "picks" (\() -> picks_impl this)
    jregisterMethod header_ "isPicked" (\() -> isPicked_impl this)
    jregisterMethod header_ "pickedLayer" (\() -> pickedLayer_impl this)
    jregisterMethod header_ "finishFrame" (\() -> finishFrame_impl this)
    jregisterMethod header_ "setLoopIndex" (\() -> setLoopIndex_impl this)
    jregisterMethod header_ "eventNumber" (\() -> eventNumber_impl this)
    jregisterMethod header_ "structureNumber" (\() -> structureNumber_impl this)
    jregisterMethod header_ "readText" (\() -> readText_impl this)
    jregisterMethod header_ "readColor" (\() -> readColor_impl this)
    jregisterMethod header_ "readNumber" (\() -> readNumber_impl this)
    jregisterMethod header_ "readDecimal" (\() -> readDecimal_impl this)
    jregisterMethod header_ "repeatExtensionCount" (\() -> repeatExtensionCount_impl this)
    jregisterMethod header_ "repeatCount" (\() -> repeatCount_impl this)
    jregisterMethod header_ "sineMotion" (\() -> sineMotion_impl this)
    jregisterMethod header_ "attached" (\() -> attached_impl this)
    jregisterMethod header_ "stick_2" (\() -> stick_j2_impl this)
    jregisterMethod header_ "unstick" (\() -> unstick_impl this)
    jregisterMethod header_ "updateAttachments" (\() -> updateAttachments_impl this)
    jregisterMethod header_ "registerPlacementDepth" (\() -> registerPlacementDepth_impl this)
    jregisterMethod header_ "layerDepthOffset" (\() -> layerDepthOffset_impl this)
    jregisterMethod header_ "creationDepth" (\() -> creationDepth_impl this)
    jregisterMethod header_ "sortByY" (\() -> sortByY_impl this)
    jregisterMethod header_ "updateDepth" (\() -> updateDepth_impl this)
    jregisterMethod header_ "initializeDepthOrder" (\() -> initializeDepthOrder_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "channel_5" (\() -> channel_j5_impl this)
    jregisterMethod header_ "effects" (\() -> effects_Method_impl this)
    jregisterMethod header_ "deleteStorage" (\() -> deleteStorage_impl this)
    jregisterMethod header_ "unloadStorage" (\() -> unloadStorage_impl this)
    jregisterMethod header_ "storeValue" (\() -> storeValue_impl this)
    jregisterMethod header_ "refreshStorage" (\() -> refreshStorage_impl this)
    jregisterMethod header_ "load" (\() -> load_impl this)
    jregisterMethod header_ "request" (\() -> request_impl this)
    pure this

initFields_ :: GDInstructionState -> IO ()
initFields_ this = do
    jset this.dialogue =<< (GDDialogueTree.new_)
    jset this.layerManager =<< (AllBinaryGameLayerManager.getNullInstance)
    jset this.variables =<< (GDInstructionVariables.new_)
    jset this.quests =<< (GDQuestUI.new_)
    jset this.layerTimeScale =<< (HashMap.new_)
    jset this.cameraZooms =<< (HashMap.new_)
    jset this.dungeonLayers =<< (HashSet.new_)
    jset this.cameraAngles =<< (HashMap.new_)
    jset this.cameraX =<< (HashMap.new_)
    jset this.cameraY =<< (HashMap.new_)
    jset this.originalColors =<< (WeakHashMap.new_)
    jset this.effects =<< (WeakHashMap.new_)
    jset this.storage =<< (HashMap.new_)
    jset this.down =<< (HashSet.new_)
    jset this.pressed =<< (HashSet.new_)
    jset this.released =<< (HashSet.new_)
    jset this.releasedControllers =<< (HashSet.new_)
    jset this.voiceRecognition =<< (GDVoiceRecognition.new_)
    jset this.controllerPresses =<< (HashMap.new_)
    jset this.controllerReleases =<< (HashMap.new_)
    jset this.heldButtons =<< (HashMap.new_)
    jset this.controllerDown =<< (HashMap.new_)
    jset this.fades =<< (ArrayList.new_)
    jset this.responses =<< (ConcurrentLinkedQueue.new_)
    jset this.heldEvents =<< (HashSet.new_)
    jset this.attracted =<< (WeakHashMap.new_)
    jset this.curves =<< (GDCurvePath.new_)
    jset this.swipe =<< (Swipe.new_)
    jset this.objectSwipe =<< (Swipe.new_)
    jset this.touchStarts =<< (ArrayList.new_)
    jset this.touchEnds =<< (HashSet.new_)
    jset this.layerListMap =<< (HashMap.new_)
    jset this.touchPoints =<< (HashMap.new_)
    jset this.structureStrings =<< (HashMap.new_)
    jset this.clickedObject ("")
    jset this.pressedPoints =<< (HashMap.new_)
    jset this.clickStarts =<< (ArrayList.new_)
    jset this.clickEnds =<< (ArrayList.new_)
    jset this.layersVisible =<< (HashMap.new_)
    jset this.disabledBehaviors =<< (WeakHashMap.new_)
    jset this.bombCandidates =<< (ArrayList.new_)
    jset this.stacks =<< (WeakHashMap.new_)
    jset this.flipNames =<< (WeakHashMap.new_)
    jset this.spritePoints =<< (HashMap.new_)
    jset this.reflections =<< (WeakHashMap.new_)
    jset this.pressedButton (1)
    jset this.selectorStart ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.switches =<< (WeakHashMap.new_)
    jset this.previousSwitches =<< (WeakHashMap.new_)
    jset this.selectedTool ("None")
    jset this.shadows =<< (HashMap.new_)
    jset this.panelControls =<< (GDPanelControls.new_)
    jset this.eventForces =<< (GDEventForces.new_)
    jset this.joystickPads =<< (HashMap.new_)
    jset this.stickAngles =<< (HashMap.new_)
    jset this.touchSticks =<< (HashMap.new_)
    jset this.idlePoint =<< (GPoint.new_3 0 0 0)
    jset this.dialogs =<< (Values.new_)
    jset this.titleClicks =<< (HashMap.new_)
    jset this.orbits =<< (WeakHashMap.new_)
    jset this.sceneFractions =<< (HashMap.new_)
    jset this.eventNumbers =<< (HashMap.new_)
    jset this.drags =<< (HashMap.new_)
    jset this.droppedField =<< (HashSet.new_)
    jset this.dragOrigins =<< (WeakHashMap.new_)
    jset this.dragReturns =<< (HashMap.new_)
    jset this.cancelledDrags =<< (HashSet.new_)
    jset this.spawners =<< (WeakHashMap.new_)
    jset this.linkMotion =<< (WeakHashMap.new_)
    jset this.sliderValues =<< (WeakHashMap.new_)
    jset this.sliderMaximum =<< (WeakHashMap.new_)
    jset this.viewControls =<< (ArrayList.new_)
    jset this.controlPointers =<< (HashMap.new_)
    jset this.strokeLayers =<< (ArrayList.new_)
    jset this.noise =<< (GDNoise2D.new_)
    jset this.fieldPaths =<< (WeakHashMap.new_)
    jset this.noiseFrequencies =<< (HashMap.new_)
    jset this.noiseOctaves =<< (HashMap.new_)
    jset this.noisePersistence =<< (HashMap.new_)
    jset this.noiseLacunarity =<< (HashMap.new_)
    jset this.relativePointer =<< (GDRelativePointer.new_)
    jset this.timeScale ((1 :: Double))
    jset this.saves =<< (GDSceneSave.new_)
    jset this.flock =<< (GDFlock.new_)
    jset this.vibration =<< (GDDeviceVibration.new_)
    jset this.objectTimers =<< (WeakHashMap.new_)
    jset this.tweens =<< (GDPositionTweens.new_)
    jset this.cursorSampleFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.deferred =<< (ArrayList.new_)
    jset this.timerStarts =<< (HashMap.new_)
    jset this.pausedTimers =<< (HashMap.new_)
    jset this.layerRemainders =<< (HashMap.new_)
    jset this.layerDeltas =<< (HashMap.new_)
    jset this.frameTimes =<< (ArrayDeque.new_)
    jset this.lights =<< (GDLightMap.new_)
    jset this.topDown =<< (GDTopDownMotion.new_)
    jset this.roomCamera =<< (GDRoomCamera.new_)
    jset this.unitSelection =<< (GDRtsSelection.new_)
    jset this.sliderNumbers =<< (HashMap.new_)
    jset this.paths =<< (GDPathMotion.new_)
    jset this.navigation =<< (GDPathMotion.new_)
    jset this.flashes =<< (WeakHashMap.new_)
    jset this.platforms =<< (GDPlatformMotion.new_)
    jset this.hedgehog =<< (GDHedgehogMotion.new_)
    jset this.worlds =<< (ArrayList.new_1 1)
    jset this.jointConnectors =<< (WeakHashMap.new_)
    jset this.worldImages =<< (HashMap.new_)
    jset this.followedViews =<< (HashMap.new_)
    jset this.followLimits =<< (HashMap.new_)
    jset this.controllerNames =<< (HashMap.new_)
    jset this.controllerButtons =<< (HashMap.new_)
    jset this.lastButtonIds =<< (HashMap.new_)
    jset this.stickPositions =<< (HashMap.new_)
    jset this.releasedGroups =<< (HashMap.new_)
    jset this.linkedPresses =<< (ArrayDeque.new_)
    jset this.nearestByNode =<< (HashMap.new_)
    jset this.instanceRandom =<< (Random.new_)
    jset this.instancePicks =<< (HashMap.new_)
    jset this.oscillations =<< (WeakHashMap.new_)
    jset this.attachments =<< (WeakHashMap.new_)
    jset this.depthOffsets =<< (HashMap.new_)
    jset this.creationDepths =<< (HashMap.new_)
    pure ()

new_ :: IO GDInstructionState
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDInstructionState -> IO ()
init_ this = do
    initFields_ this


cameraZoom :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
cameraZoom object_ a1 = jmethod object_ "cameraZoom" (\() -> (cameraZoom_impl (javaCast object_ :: GDInstructionState))) () a1

cameraZoom_super :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
cameraZoom_super object_ a1 = (cameraZoom_impl (javaCast object_ :: GDInstructionState)) a1

cameraZoom_impl :: GDInstructionState -> String -> IO (Double)
cameraZoom_impl this !layer = do
        hoisted_N66921 <- (HashMap.getOrDefault ((jget (this).cameraZooms)) layer (Prelude.realToFrac (1.0) :: Double))
        jpure (((javaCast hoisted_N66921 :: Double)))


setCameraZoom :: (JavaObjectClass this_) => this_ -> String -> Double -> IO (())
setCameraZoom object_ a1 a2 = jmethod object_ "setCameraZoom" (\() -> (setCameraZoom_impl (javaCast object_ :: GDInstructionState))) () a1 a2

setCameraZoom_super :: (JavaObjectClass this_) => this_ -> String -> Double -> IO (())
setCameraZoom_super object_ a1 a2 = (setCameraZoom_impl (javaCast object_ :: GDInstructionState)) a1 a2

setCameraZoom_impl :: GDInstructionState -> String -> Double -> IO (())
setCameraZoom_impl this !layer !zoom = do
        when ((zoom > ((0 :: Double))) && (jisFinite zoom)) $ do
            Control.Monad.void (HashMap.put ((jget (this).cameraZooms)) layer (Prelude.realToFrac zoom :: Double))
            (HashSet.contains ((jget (this).dungeonLayers)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N67242 <- (GDInstructionState.cameraLeft this layer)
                hoisted_N67269 <- (GDInstructionState.cameraTop this layer)
                Control.Monad.void (GDInstructionState.projectView this layer (hoisted_N67242) (hoisted_N67269))
        pure ()


copyCameraAngle :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
copyCameraAngle object_ a1 a2 = jmethod object_ "copyCameraAngle" (\() -> (copyCameraAngle_impl (javaCast object_ :: GDInstructionState))) () a1 a2

copyCameraAngle_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
copyCameraAngle_super object_ a1 a2 = (copyCameraAngle_impl (javaCast object_ :: GDInstructionState)) a1 a2

copyCameraAngle_impl :: GDInstructionState -> String -> String -> IO (())
copyCameraAngle_impl this !source !destination = do
        hoisted_N67486 <- (HashMap.getOrDefault ((jget (this).cameraAngles)) source (Prelude.realToFrac (0.0) :: Double))
        Control.Monad.void (HashMap.put ((jget (this).cameraAngles)) destination (javaCast hoisted_N67486 :: Double))
        pure ()


cameraLeft :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraLeft object_ a1 = jmethod object_ "cameraLeft" (\() -> (cameraLeft_impl (javaCast object_ :: GDInstructionState))) () a1

cameraLeft_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraLeft_super object_ a1 = (cameraLeft_impl (javaCast object_ :: GDInstructionState)) a1

cameraLeft_impl :: GDInstructionState -> String -> IO (Int)
cameraLeft_impl this !layer = do
        hoisted_N67770 <- (HashMap.getOrDefault ((jget (this).cameraX)) layer (0))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((javaCast hoisted_N67770 :: Int))) :: Int32) :: Int))


cameraTop :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraTop object_ a1 = jmethod object_ "cameraTop" (\() -> (cameraTop_impl (javaCast object_ :: GDInstructionState))) () a1

cameraTop_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraTop_super object_ a1 = (cameraTop_impl (javaCast object_ :: GDInstructionState)) a1

cameraTop_impl :: GDInstructionState -> String -> IO (Int)
cameraTop_impl this !layer = do
        hoisted_N67897 <- (HashMap.getOrDefault ((jget (this).cameraY)) layer (0))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((javaCast hoisted_N67897 :: Int))) :: Int32) :: Int))


installVoiceRecognition :: (JavaObjectClass this_) => this_ -> GDVoiceRecognition.GDVoiceRecognition -> IO (())
installVoiceRecognition object_ a1 = jmethod object_ "installVoiceRecognition" (\() -> (installVoiceRecognition_impl (javaCast object_ :: GDInstructionState))) () a1

installVoiceRecognition_super :: (JavaObjectClass this_) => this_ -> GDVoiceRecognition.GDVoiceRecognition -> IO (())
installVoiceRecognition_super object_ a1 = (installVoiceRecognition_impl (javaCast object_ :: GDInstructionState)) a1

installVoiceRecognition_impl :: GDInstructionState -> GDVoiceRecognition.GDVoiceRecognition -> IO (())
installVoiceRecognition_impl this service = do
        jset (this).voiceRecognition (service)
        pure ()


firstMatch :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (Bool)
firstMatch object_ a1 a2 = jmethod object_ "firstMatch" (\() -> (firstMatch_impl (javaCast object_ :: GDInstructionState))) () a1 a2

firstMatch_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (Bool)
firstMatch_super object_ a1 a2 = (firstMatch_impl (javaCast object_ :: GDInstructionState)) a1 a2

firstMatch_impl :: GDInstructionState -> Int -> Bool -> IO (Bool)
firstMatch_impl this !event !active = do
    javaCatchReturn $ do
        when active $ do
            javaReturn =<< (HashSet.add ((jget (this).heldEvents)) (event))
        Control.Monad.void (HashSet.remove ((jget (this).heldEvents)) (event))
        jpure (False)


booleanArgument :: (JavaObjectClass this_) => this_ -> JavaArray (Any.Any) -> JavaArray (Int) -> Int -> IO (Bool)
booleanArgument object_ a1 a2 a3 = jmethod object_ "booleanArgument" (\() -> (booleanArgument_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

booleanArgument_super :: (JavaObjectClass this_) => this_ -> JavaArray (Any.Any) -> JavaArray (Int) -> Int -> IO (Bool)
booleanArgument_super object_ a1 a2 a3 = (booleanArgument_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

booleanArgument_impl :: GDInstructionState -> JavaArray (Any.Any) -> JavaArray (Int) -> Int -> IO (Bool)
booleanArgument_impl this values numbers !index = do
    javaCatchReturn $ do
        when (((values /= javaNull) && (index < (jlength values))) && ((jindex values (index)) /= javaNull)) $ do
            value <- (Any.toString ((jindex values (index))))
            javaReturn ((((Prelude.map Data.Char.toLower value == "true") || ("1" == value)) || (Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower value)) :: Bool)
        jpure ((((numbers /= javaNull) && (index < (jlength numbers))) && ((jindex numbers (index)) /= 0)))


swipePoint :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
swipePoint object_ a1 = jmethod object_ "swipePoint" (\() -> (swipePoint_impl (javaCast object_ :: GDInstructionState))) () a1

swipePoint_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
swipePoint_super object_ a1 = (swipePoint_impl (javaCast object_ :: GDInstructionState)) a1

swipePoint_impl :: GDInstructionState -> String -> IO (Int)
swipePoint_impl this !expression = do
        hoisted_N70119 <- (Swipe.measure ((jget (this).objectSwipe)) expression)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i hoisted_N70119)) :: Int32) :: Int))


layerVisible :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
layerVisible object_ a1 = jmethod object_ "layerVisible" (\() -> (layerVisible_impl (javaCast object_ :: GDInstructionState))) () a1

layerVisible_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
layerVisible_super object_ a1 = (layerVisible_impl (javaCast object_ :: GDInstructionState)) a1

layerVisible_impl :: GDInstructionState -> String -> IO (Bool)
layerVisible_impl this !name = do
        hoisted_N74643 <- (HashMap.getOrDefault ((jget (this).layersVisible)) name (True))
        jpure (((javaCast hoisted_N74643 :: Bool)))


setLayerVisible :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
setLayerVisible object_ a1 a2 = jmethod object_ "setLayerVisible" (\() -> (setLayerVisible_impl (javaCast object_ :: GDInstructionState))) () a1 a2

setLayerVisible_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
setLayerVisible_super object_ a1 a2 = (setLayerVisible_impl (javaCast object_ :: GDInstructionState)) a1 a2

setLayerVisible_impl :: GDInstructionState -> String -> Bool -> IO (())
setLayerVisible_impl this !name !visible = do
        Control.Monad.void (HashMap.put ((jget (this).layersVisible)) name (visible))
        pure ()


initiallyHidden :: (JavaObjectClass this_) => this_ -> String -> IO (())
initiallyHidden object_ a1 = jmethod object_ "initiallyHidden" (\() -> (initiallyHidden_impl (javaCast object_ :: GDInstructionState))) () a1

initiallyHidden_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
initiallyHidden_super object_ a1 = (initiallyHidden_impl (javaCast object_ :: GDInstructionState)) a1

initiallyHidden_impl :: GDInstructionState -> String -> IO (())
initiallyHidden_impl this !name = do
        Control.Monad.void (HashMap.putIfAbsent ((jget (this).layersVisible)) name (False))
        pure ()


inside_j2 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GPoint.GPoint -> IO (Bool)
inside_j2 object_ a1 a2 = jmethod object_ "inside" (\() -> (inside_j2_impl (javaCast object_ :: GDInstructionState))) () a1 a2

inside_j2_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GPoint.GPoint -> IO (Bool)
inside_j2_super object_ a1 a2 = (inside_j2_impl (javaCast object_ :: GDInstructionState)) a1 a2

inside_j2_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> GPoint.GPoint -> IO (Bool)
inside_j2_impl this layer point = do
        hoisted_N75058 <- (GPoint.getX point)
        hoisted_N75033 <- (GDInstructionState.groupCoordinate this layer (hoisted_N75058) True)
        hoisted_N75109 <- (GPoint.getY point)
        hoisted_N75084 <- (GDInstructionState.groupCoordinate this layer (hoisted_N75109) False)
        (GDInstructionState.inside_j3 this layer (hoisted_N75033) (hoisted_N75084))


inside_j3 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
inside_j3 object_ a1 a2 a3 = jmethod object_ "inside_3" (\() -> (inside_j3_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

inside_j3_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
inside_j3_super object_ a1 a2 a3 = (inside_j3_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

inside_j3_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
inside_j3_impl this layer !x !y = do
    javaCatchReturn $ do
        (GDInstructionState.layerVisible this (jget ((jget (layer).gdObject)).gdLayerName)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        (GDGameLayer.hasPathOrigin layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn =<< (GDGameLayer.pathContains layer x y)
        hoisted_N75375 <- (RectangleCollisionUtil.getInstance)
        hoisted_N75395 <- (GDGameLayer.getXP layer)
        hoisted_N75414 <- (GDGameLayer.hitTop layer)
        hoisted_N75433 <- (GDGameLayer.getX2 layer)
        hoisted_N75452 <- (GDGameLayer.hitBottom layer)
        hoisted_N75471 <- (GDGameLayer.sliderCoordinate layer x y True)
        hoisted_N75516 <- (GDGameLayer.sliderCoordinate layer x y False)
        (RectangleCollisionUtil.isInside hoisted_N75375 (hoisted_N75395) (hoisted_N75414) (hoisted_N75433) (hoisted_N75452) (hoisted_N75471) (hoisted_N75516))

-- The Java overloads of inside by their parameter count
class JArity_GDInstructionState_inside f_ where
    inside :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (GPoint.GPoint), r_ ~ (Bool)) => JArity_GDInstructionState_inside (this_ -> a1 -> a2 -> IO r_) where
    inside = inside_j2
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Int), a3 ~ (Int), r_ ~ (Bool)) => JArity_GDInstructionState_inside (this_ -> a1 -> a2 -> a3 -> IO r_) where
    inside = inside_j3


enableBehavior :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
enableBehavior object_ a1 a2 a3 = jmethod object_ "enableBehavior" (\() -> (enableBehavior_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

enableBehavior_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
enableBehavior_super object_ a1 a2 a3 = (enableBehavior_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

enableBehavior_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
enableBehavior_impl this layer !behavior !enabled = do
        if enabled then do
            (WeakHashMap.containsKey ((jget (this).disabledBehaviors)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N76023 <- (WeakHashMap.get ((jget (this).disabledBehaviors)) layer)
                Control.Monad.void (HashSet.remove (((javaCast hoisted_N76023 :: HashSet.HashSet))) behavior)
        else do
            (WeakHashMap.containsKey ((jget (this).disabledBehaviors)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N75848 <- (HashSet.new_)
                Control.Monad.void (WeakHashMap.put ((jget (this).disabledBehaviors)) layer (hoisted_N75848))
            hoisted_N75895 <- (WeakHashMap.get ((jget (this).disabledBehaviors)) layer)
            Control.Monad.void (HashSet.add (((javaCast hoisted_N75895 :: HashSet.HashSet))) behavior)
        pure ()


-- throws Exception
initializeBombPlayer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> Double -> String -> IO (())
initializeBombPlayer object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "initializeBombPlayer" (\() -> (initializeBombPlayer_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6

initializeBombPlayer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> Double -> String -> IO (())
initializeBombPlayer_super object_ a1 a2 a3 a4 a5 a6 = (initializeBombPlayer_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6

initializeBombPlayer_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> Double -> String -> IO (())
initializeBombPlayer_impl this layer !behavior !id !capacity !range !bombKey = do
        prefix <- jpure ((jconcatStrings [("__behavior."), (behavior), (".")]))
        hoisted_N76333 <- jpure ((jget (layer).gdObject))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) (hoisted_N76333) (jconcatStrings [(prefix), ("Id")]) (Prelude.realToFrac id :: Double))
        hoisted_N76428 <- jpure ((jget (layer).gdObject))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) (hoisted_N76428) (jconcatStrings [(prefix), ("InitialBombCapacity")]) (Prelude.realToFrac capacity :: Double))
        hoisted_N76523 <- jpure ((jget (layer).gdObject))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) (hoisted_N76523) (jconcatStrings [(prefix), ("InitialBombRange")]) (Prelude.realToFrac range :: Double))
        hoisted_N76618 <- jpure ((jget (layer).gdObject))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) (hoisted_N76618) (jconcatStrings [(prefix), ("BombCapacity")]) (Prelude.realToFrac capacity :: Double))
        hoisted_N76713 <- jpure ((jget (layer).gdObject))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) (hoisted_N76713) (jconcatStrings [(prefix), ("BombRange")]) (Prelude.realToFrac range :: Double))
        hoisted_N76808 <- jpure ((jget (layer).gdObject))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) (hoisted_N76808) (jconcatStrings [(prefix), ("IsDead")]) (False))
        when (Prelude.not (Prelude.null bombKey)) $ do
            Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) (jget (layer).gdObject) "Keys.Bomb" bombKey)
        pure ()


enabled :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
enabled object_ a1 a2 = jmethod object_ "enabled" (\() -> (enabled_impl (javaCast object_ :: GDInstructionState))) () a1 a2

enabled_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
enabled_super object_ a1 a2 = (enabled_impl (javaCast object_ :: GDInstructionState)) a1 a2

enabled_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
enabled_impl this layer !behavior = do
        hoisted_N77163 <- (WeakHashMap.containsKey ((jget (this).disabledBehaviors)) layer)
        jpure (((Prelude.not hoisted_N77163) || (Prelude.not (jio (HashSet.contains (((javaCast (jio (WeakHashMap.get ((jget (this).disabledBehaviors)) layer)) :: HashSet.HashSet))) behavior)))))


-- throws Exception
stack :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (ArrayList.ArrayList)
stack object_ a1 = jmethod object_ "stack" (\() -> (stack_impl (javaCast object_ :: GDInstructionState))) () a1

stack_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (ArrayList.ArrayList)
stack_super object_ a1 = (stack_impl (javaCast object_ :: GDInstructionState)) a1

stack_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (ArrayList.ArrayList)
stack_impl this owner = do
        (WeakHashMap.containsKey ((jget (this).stacks)) owner) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N77599 <- (ArrayList.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).stacks)) owner (hoisted_N77599))
        hoisted_N77641 <- (WeakHashMap.get ((jget (this).stacks)) owner)
        stack <- jpure ((javaCast hoisted_N77641 :: ArrayList.ArrayList))
        forM_ [(jint ((jio (ArrayList.size stack)) - 1)), (jint ((jio (ArrayList.size stack)) - 1)) + (-1) .. 0] $ \i -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed (((javaCast (jio (ArrayList.get stack i)) :: GDGameLayer.GDGameLayer)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (ArrayList.remove stack i)
        jpure (stack)


configureFlip :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> IO (())
configureFlip object_ a1 a2 a3 = jmethod object_ "configureFlip" (\() -> (configureFlip_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

configureFlip_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> IO (())
configureFlip_super object_ a1 a2 a3 = (configureFlip_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

configureFlip_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> String -> IO (())
configureFlip_impl this layer !front !back = do
        (WeakHashMap.containsKey ((jget (this).flipNames)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (WeakHashMap.put ((jget (this).flipNames)) layer (jarrayFromList [front, back]))
        pure ()


flipped :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
flipped object_ a1 = jmethod object_ "flipped" (\() -> (flipped_impl (javaCast object_ :: GDInstructionState))) () a1

flipped_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
flipped_super object_ a1 = (flipped_impl (javaCast object_ :: GDInstructionState)) a1

flipped_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
flipped_impl this layer = do
        hoisted_N78253 <- (WeakHashMap.containsKey ((jget (this).flipNames)) layer)
        jpure ((hoisted_N78253 && ((jindex (((javaCast (jio (WeakHashMap.get ((jget (this).flipNames)) layer)) :: JavaArray (String)))) (1)) == (jio (GDObject.getAnimationFromIndex ((jget (layer).gdObject)) (jget ((jget (layer).gdObject)).animation))))))


-- throws Exception
flip :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
flip object_ a1 a2 = jmethod object_ "flip" (\() -> (flip_impl (javaCast object_ :: GDInstructionState))) () a1 a2

flip_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
flip_super object_ a1 a2 = (flip_impl (javaCast object_ :: GDInstructionState)) a1 a2

flip_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Bool -> IO (())
flip_impl this layer !back = do
        (WeakHashMap.containsKey ((jget (this).flipNames)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N78574 <- (WeakHashMap.get ((jget (this).flipNames)) layer)
            name <- jpure ((jindex (((javaCast hoisted_N78574 :: JavaArray (String)))) ((if back then 1 else 0))))
            (GDObject.setAnimation ((jget (layer).gdObject)) (jio (GDObject.getAnimation ((jget (layer).gdObject)) name))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDGameLayer.resetAnimation layer)
        pure ()


needsSpritePoints :: (JavaObjectClass this_) => this_ -> IO (Bool)
needsSpritePoints object_ = jmethod object_ "needsSpritePoints" (\() -> (needsSpritePoints_impl (javaCast object_ :: GDInstructionState))) ()

needsSpritePoints_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
needsSpritePoints_super object_ = (needsSpritePoints_impl (javaCast object_ :: GDInstructionState))

needsSpritePoints_impl :: GDInstructionState -> IO (Bool)
needsSpritePoints_impl this = do
        (HashMap.isEmpty ((jget (this).spritePoints)))


registerPoint_j5 :: (JavaObjectClass this_) => this_ -> String -> Int -> String -> Int -> Int -> IO (())
registerPoint_j5 object_ a1 a2 a3 a4 a5 = jmethod object_ "registerPoint" (\() -> (registerPoint_j5_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

registerPoint_j5_super :: (JavaObjectClass this_) => this_ -> String -> Int -> String -> Int -> Int -> IO (())
registerPoint_j5_super object_ a1 a2 a3 a4 a5 = (registerPoint_j5_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

registerPoint_j5_impl :: GDInstructionState -> String -> Int -> String -> Int -> Int -> IO (())
registerPoint_j5_impl this !name !animation !point !x !y = do
        Control.Monad.void (GDInstructionState.registerPoint_j7 this name animation point x y 0 0)
        pure ()


registerPoint_j7 :: (JavaObjectClass this_) => this_ -> String -> Int -> String -> Int -> Int -> Int -> Int -> IO (())
registerPoint_j7 object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "registerPoint_7" (\() -> (registerPoint_j7_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6 a7

registerPoint_j7_super :: (JavaObjectClass this_) => this_ -> String -> Int -> String -> Int -> Int -> Int -> Int -> IO (())
registerPoint_j7_super object_ a1 a2 a3 a4 a5 a6 a7 = (registerPoint_j7_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6 a7

registerPoint_j7_impl :: GDInstructionState -> String -> Int -> String -> Int -> Int -> Int -> Int -> IO (())
registerPoint_j7_impl this !name !animation !point !x !y !originX !originY = do
        Control.Monad.void (HashMap.put ((jget (this).spritePoints)) (jconcatStrings [(name), ("/"), (javaToString animation), ("/"), (point)]) (jarrayFromList [x, y, originX, originY] :: JavaArray Int))
        pure ()

-- The Java overloads of registerPoint by their parameter count
class JArity_GDInstructionState_registerPoint f_ where
    registerPoint :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), a3 ~ (String), a4 ~ (Int), a5 ~ (Int), r_ ~ (())) => JArity_GDInstructionState_registerPoint (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> IO r_) where
    registerPoint = registerPoint_j5
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), a3 ~ (String), a4 ~ (Int), a5 ~ (Int), a6 ~ (Int), a7 ~ (Int), r_ ~ (())) => JArity_GDInstructionState_registerPoint (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> a6 -> a7 -> IO r_) where
    registerPoint = registerPoint_j7


hasOffsetOrigin :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> IO (Bool)
hasOffsetOrigin object_ a1 a2 = jmethod object_ "hasOffsetOrigin" (\() -> (hasOffsetOrigin_impl (javaCast object_ :: GDInstructionState))) () a1 a2

hasOffsetOrigin_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> IO (Bool)
hasOffsetOrigin_super object_ a1 a2 = (hasOffsetOrigin_impl (javaCast object_ :: GDInstructionState)) a1 a2

hasOffsetOrigin_impl :: GDInstructionState -> GDObject.GDObject -> String -> IO (Bool)
hasOffsetOrigin_impl this anyType !point = do
        hoisted_N79525 <- (HashMap.get ((jget (this).spritePoints)) (jconcatStrings [((jget (anyType).name)), ("/"), (javaToString (jget (anyType).animation)), ("/"), (point)]))
        xy <- jpure ((javaCast hoisted_N79525 :: JavaArray (Int)))
        jpure (((xy /= javaNull) && ((((jindex xy (2)) /= 0) || ((jindex xy (3)) /= 0)))))


spriteWorldPoint :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> Bool -> IO (Int)
spriteWorldPoint object_ a1 a2 a3 = jmethod object_ "spriteWorldPoint" (\() -> (spriteWorldPoint_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

spriteWorldPoint_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> Bool -> IO (Int)
spriteWorldPoint_super object_ a1 a2 a3 = (spriteWorldPoint_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

spriteWorldPoint_impl :: GDInstructionState -> GDObject.GDObject -> String -> Bool -> IO (Int)
spriteWorldPoint_impl this anyType !point !horizontal = do
    javaCatchReturn $ do
        hoisted_N79859 <- (HashMap.get ((jget (this).spritePoints)) (jconcatStrings [((jget (anyType).name)), ("/"), (javaToString (jget (anyType).animation)), ("/"), (point)]))
        xy <- jpure ((javaCast hoisted_N79859 :: JavaArray (Int)))
        base_ <- jpure ((if horizontal then (jio (GDObject.x anyType)) else (jio (GDObject.y anyType))))
        when (xy == javaNull) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (base_) :: Int32) :: Int) :: Int)
        x <- jpure ((jf2d (((Prelude.fromIntegral ((jint ((jindex xy (0)) - (jindex xy (2))))))) * (jget (anyType).scaleX))))
        y <- jpure ((jf2d (((Prelude.fromIntegral ((jint ((jindex xy (1)) - (jindex xy (3))))))) * (jget (anyType).scaleY))))
        hoisted_N80402 <- (GDObject.angle_j0 anyType)
        angle <- jpure (((Prelude.fromIntegral hoisted_N80402) * pi / 180))
        offset <- jpure ((if horizontal then ((x * (Prelude.cos angle)) - (y * (Prelude.sin angle))) else ((x * (Prelude.sin angle)) + (y * (Prelude.cos angle)))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (base_ + (jint (Prelude.fromIntegral (jroundd offset)))))) :: Int32) :: Int))


pointOffset :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Int -> Int -> IO (Int)
pointOffset object_ a1 a2 a3 a4 = jmethod object_ "pointOffset" (\() -> (pointOffset_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4

pointOffset_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Int -> Int -> IO (Int)
pointOffset_super object_ a1 a2 a3 a4 = (pointOffset_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4

pointOffset_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> Int -> Int -> IO (Int)
pointOffset_impl this layer !point !axis !fallback = do
    javaCatchReturn $ do
        (HashMap.isEmpty ((jget (this).spritePoints))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (fallback) :: Int32) :: Int) :: Int)
        key <- jpure ((jconcatStrings [((jget ((jget (layer).gdObject)).name)), ("/"), (javaToString (jget ((jget (layer).gdObject)).animation)), ("/"), (point)]))
        hoisted_N81027 <- (HashMap.containsKey ((jget (this).spritePoints)) key)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if hoisted_N81027 then (jindex (((javaCast (jio (HashMap.get ((jget (this).spritePoints)) key)) :: JavaArray (Int)))) (axis)) else fallback)) :: Int32) :: Int))


pointerDown_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
pointerDown_j1 object_ a1 = jmethod object_ "pointerDown" (\() -> (pointerDown_j1_impl (javaCast object_ :: GDInstructionState))) () a1

pointerDown_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
pointerDown_j1_super object_ a1 = (pointerDown_j1_impl (javaCast object_ :: GDInstructionState)) a1

pointerDown_j1_impl :: GDInstructionState -> String -> IO (Bool)
pointerDown_j1_impl this !name = do
        code <- jpure ((if (Prelude.map Data.Char.toLower "Right" == Prelude.map Data.Char.toLower name) then 3 else (if (Prelude.map Data.Char.toLower "Middle" == Prelude.map Data.Char.toLower name) then 2 else 1)))
        hoisted_N81484 <- (GDInstructionState.pointerDown_j0 this)
        jpure ((hoisted_N81484 && ((jget (this).pressedButton) == code)))


pressNumber :: (JavaObjectClass this_) => this_ -> IO (Int64)
pressNumber object_ = jmethod object_ "pressNumber" (\() -> (pressNumber_impl (javaCast object_ :: GDInstructionState))) ()

pressNumber_super :: (JavaObjectClass this_) => this_ -> IO (Int64)
pressNumber_super object_ = (pressNumber_impl (javaCast object_ :: GDInstructionState))

pressNumber_impl :: GDInstructionState -> IO (Int64)
pressNumber_impl this = do
        jpure ((jget (this).pressNumberField))


touchBeganOnSide :: (JavaObjectClass this_) => this_ -> Bool -> Int -> IO (Bool)
touchBeganOnSide object_ a1 a2 = jmethod object_ "touchBeganOnSide" (\() -> (touchBeganOnSide_impl (javaCast object_ :: GDInstructionState))) () a1 a2

touchBeganOnSide_super :: (JavaObjectClass this_) => this_ -> Bool -> Int -> IO (Bool)
touchBeganOnSide_super object_ a1 a2 = (touchBeganOnSide_impl (javaCast object_ :: GDInstructionState)) a1 a2

touchBeganOnSide_impl :: GDInstructionState -> Bool -> Int -> IO (Bool)
touchBeganOnSide_impl this !left !width = do
    javaCatchReturn $ do
        jpure ((jget (this).touchStarts)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \id -> javaIteration (pure ()) $ do
            (HashMap.containsKey ((jget (this).pressedPoints)) (jget id)) >>= \javaGuardValue_ -> when (javaGuardValue_ && ((((jio (GPoint.getX (((javaCast (jio (HashMap.get ((jget (this).pressedPoints)) (jget id))) :: GPoint.GPoint))))) < (jidiv width 2))) == left)) $ do
                javaReturn (True :: Bool)
        jpure (False)


pointerDown_j0 :: (JavaObjectClass this_) => this_ -> IO (Bool)
pointerDown_j0 object_ = jmethod object_ "pointerDown_0" (\() -> (pointerDown_j0_impl (javaCast object_ :: GDInstructionState))) ()

pointerDown_j0_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
pointerDown_j0_super object_ = (pointerDown_j0_impl (javaCast object_ :: GDInstructionState))

pointerDown_j0_impl :: GDInstructionState -> IO (Bool)
pointerDown_j0_impl this = do
        hoisted_N81958 <- (HashMap.isEmpty ((jget (this).pressedPoints)))
        jpure ((Prelude.not hoisted_N81958))

-- The Java overloads of pointerDown by their parameter count
class JArity_GDInstructionState_pointerDown f_ where
    pointerDown :: f_
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Bool)) => JArity_GDInstructionState_pointerDown (this_ -> a1 -> IO r_) where
    pointerDown = pointerDown_j1
instance (JavaObjectClass this_, r_ ~ (Bool)) => JArity_GDInstructionState_pointerDown (this_ -> IO r_) where
    pointerDown = pointerDown_j0


randomIndex :: (JavaObjectClass this_) => this_ -> IO (Int)
randomIndex object_ = jmethod object_ "randomIndex" (\() -> (randomIndex_impl (javaCast object_ :: GDInstructionState))) ()

randomIndex_super :: (JavaObjectClass this_) => this_ -> IO (Int)
randomIndex_super object_ = (randomIndex_impl (javaCast object_ :: GDInstructionState))

randomIndex_impl :: GDInstructionState -> IO (Int)
randomIndex_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).randomIndexField)) :: Int32) :: Int))


-- throws Exception
chooseRandom :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> IO (Bool)
chooseRandom object_ a1 a2 = jmethod object_ "chooseRandom" (\() -> (chooseRandom_impl (javaCast object_ :: GDInstructionState))) () a1 a2

chooseRandom_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> IO (Bool)
chooseRandom_super object_ a1 a2 = (chooseRandom_impl (javaCast object_ :: GDInstructionState)) a1 a2

chooseRandom_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> Int -> IO (Bool)
chooseRandom_impl this layers !visibility = do
        count <- newIORef =<< jpure (0 :: Int)
        jset (this).randomIndexField (0)
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N82165 <- (BasicArrayList.get layers index)
            layer <- jpure ((javaCast hoisted_N82165 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed layer) >>= \javaGuardValue_ -> when (javaGuardValue_ || (((visibility /= 0) && (((visibility > 0)) /= (jio (GDGameLayer.isVisible layer)))))) $ do
                throwIO JavaContinue
            jset count (jint ((jget count) + 1))
            when (((jio jrandom) * ((Prelude.fromIntegral (jget count)))) < ((1 :: Double))) $ do
                jset (this).randomIndexField (index)
        jpure (((jget count) > 0))


pressedCenter :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Bool -> Int -> IO (Int)
pressedCenter object_ a1 a2 a3 = jmethod object_ "pressedCenter" (\() -> (pressedCenter_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

pressedCenter_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Bool -> Int -> IO (Int)
pressedCenter_super object_ a1 a2 a3 = (pressedCenter_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

pressedCenter_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> Bool -> Int -> IO (Int)
pressedCenter_impl this objects !horizontal !fallback = do
    javaCatchReturn $ do
        forM_ [0 .. (jio (BasicArrayList.size objects)) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N82684 <- (BasicArrayList.get objects index)
            layer <- jpure ((javaCast hoisted_N82684 :: GDGameLayer.GDGameLayer))
            (GDInstructionState.pressing this layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((if horizontal then (jio (GDObject.centerX ((jget (layer).gdObject)))) else (jio (GDObject.centerY ((jget (layer).gdObject)))))) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (fallback) :: Int32) :: Int))


startingSelectors :: (JavaObjectClass this_) => this_ -> IO (Bool)
startingSelectors object_ = jmethod object_ "startingSelectors" (\() -> (startingSelectors_impl (javaCast object_ :: GDInstructionState))) ()

startingSelectors_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
startingSelectors_super object_ = (startingSelectors_impl (javaCast object_ :: GDInstructionState))

startingSelectors_impl :: GDInstructionState -> IO (Bool)
startingSelectors_impl this = do
        jpure ((((jget (this).selectorStart) >= ((0 :: Int64))) && ((jget (this).selectorStart) == (jget (this).frameIndexField))))


updateSelector :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateSelector object_ a1 = jmethod object_ "updateSelector" (\() -> (updateSelector_impl (javaCast object_ :: GDInstructionState))) () a1

updateSelector_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateSelector_super object_ a1 = (updateSelector_impl (javaCast object_ :: GDInstructionState)) a1

updateSelector_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
updateSelector_impl this layer = do
        readIORef (this).selectorStart >>= \javaGuardValue_ -> when (javaGuardValue_ < ((0 :: Int64))) $ do
            jset (this).selectorStart ((jget (this).frameIndexField))
        jset ((jget (layer).selector)).chosen (0)
        forM_ [0 .. (jio (ArrayList.size ((jget (this).clickEnds)))) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N83351 <- (ArrayList.get ((jget (this).clickEnds)) index)
            point <- jpure ((javaCast hoisted_N83351 :: GPoint.GPoint))
            (GDInstructionState.inside_j2 this layer (javaCast (jio (ArrayList.get ((jget (this).clickStarts)) index)) :: GPoint.GPoint)) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (GDInstructionState.inside_j2 this layer point))) $ do
                hoisted_N83571 <- (GPoint.getX point)
                hoisted_N83590 <- (GDGameLayer.getXP layer)
                hoisted_N83615 <- (GPoint.getY point)
                hoisted_N83634 <- (GDGameLayer.getYP layer)
                Control.Monad.void (GDLevelSelector.click ((jget (layer).selector)) (jint (hoisted_N83571 - hoisted_N83590)) (jint (hoisted_N83615 - hoisted_N83634)))
        pure ()


pressingAny :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (Bool)
pressingAny object_ a1 = jmethod object_ "pressingAny" (\() -> (pressingAny_impl (javaCast object_ :: GDInstructionState))) () a1

pressingAny_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (Bool)
pressingAny_super object_ a1 = (pressingAny_impl (javaCast object_ :: GDInstructionState)) a1

pressingAny_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> IO (Bool)
pressingAny_impl this objects = do
    javaCatchReturn $ do
        forM_ [0 .. (jio (BasicArrayList.size objects)) - 1] $ \i -> javaIteration (pure ()) $ do
            (GDInstructionState.pressing this (javaCast (jio (BasicArrayList.get objects i)) :: GDGameLayer.GDGameLayer)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        jpure (False)


hasPointerInput :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasPointerInput object_ = jmethod object_ "hasPointerInput" (\() -> (hasPointerInput_impl (javaCast object_ :: GDInstructionState))) ()

hasPointerInput_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasPointerInput_super object_ = (hasPointerInput_impl (javaCast object_ :: GDInstructionState))

hasPointerInput_impl :: GDInstructionState -> IO (Bool)
hasPointerInput_impl this = do
        hoisted_N84048 <- (HashMap.isEmpty ((jget (this).pressedPoints)))
        jpure (((Prelude.not hoisted_N84048) || (Prelude.not (jio (ArrayList.isEmpty ((jget (this).clickEnds)))))))


-- throws Exception
updateSwitch :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
updateSwitch object_ a1 a2 = jmethod object_ "updateSwitch" (\() -> (updateSwitch_impl (javaCast object_ :: GDInstructionState))) () a1 a2

updateSwitch_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
updateSwitch_super object_ a1 a2 = (updateSwitch_impl (javaCast object_ :: GDInstructionState)) a1 a2

updateSwitch_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Bool -> IO (())
updateSwitch_impl this layer !initial = do
        hoisted_N84390 <- (WeakHashMap.getOrDefault ((jget (this).switches)) layer (initial))
        value <- jpure (((javaCast hoisted_N84390 :: Bool)))
        Control.Monad.void (WeakHashMap.put ((jget (this).previousSwitches)) layer (value))
        (WeakHashMap.containsKey ((jget (this).switches)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (GDInstructionState.setSwitch this layer value)
        (GDInstructionState.clicked this layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDInstructionState.setSwitch this layer (Prelude.not value))
        pure ()


-- throws Exception
setSwitch :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
setSwitch object_ a1 a2 = jmethod object_ "setSwitch" (\() -> (setSwitch_impl (javaCast object_ :: GDInstructionState))) () a1 a2

setSwitch_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
setSwitch_super object_ a1 a2 = (setSwitch_impl (javaCast object_ :: GDInstructionState)) a1 a2

setSwitch_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Bool -> IO (())
setSwitch_impl this layer !checked = do
        Control.Monad.void (WeakHashMap.put ((jget (this).switches)) layer (checked))
        (GDObject.setAnimation ((jget (layer).gdObject)) (jio (GDObject.getAnimationFromIndex ((jget (layer).gdObject)) (if checked then 1 else 0)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDGameLayer.resetAnimation layer)
        pure ()


checked :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
checked object_ a1 = jmethod object_ "checked" (\() -> (checked_impl (javaCast object_ :: GDInstructionState))) () a1

checked_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
checked_super object_ a1 = (checked_impl (javaCast object_ :: GDInstructionState)) a1

checked_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
checked_impl this layer = do
        hoisted_N85071 <- (WeakHashMap.getOrDefault ((jget (this).switches)) layer (False))
        jpure (((javaCast hoisted_N85071 :: Bool)))


justSwitched :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Bool)
justSwitched object_ a1 a2 = jmethod object_ "justSwitched" (\() -> (justSwitched_impl (javaCast object_ :: GDInstructionState))) () a1 a2

justSwitched_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Bool)
justSwitched_super object_ a1 a2 = (justSwitched_impl (javaCast object_ :: GDInstructionState)) a1 a2

justSwitched_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Bool -> IO (Bool)
justSwitched_impl this layer !value = do
        hoisted_N85191 <- (GDInstructionState.checked this layer)
        jpure (((hoisted_N85191 == value) && (((javaCast (jio (WeakHashMap.getOrDefault ((jget (this).previousSwitches)) layer (False))) :: Bool)) /= value)))


registerTouchStick :: (JavaObjectClass this_) => this_ -> Int -> String -> BasicArrayList.BasicArrayList -> IO (())
registerTouchStick object_ a1 a2 a3 = jmethod object_ "registerTouchStick" (\() -> (registerTouchStick_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

registerTouchStick_super :: (JavaObjectClass this_) => this_ -> Int -> String -> BasicArrayList.BasicArrayList -> IO (())
registerTouchStick_super object_ a1 a2 a3 = (registerTouchStick_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

registerTouchStick_impl :: GDInstructionState -> Int -> String -> BasicArrayList.BasicArrayList -> IO (())
registerTouchStick_impl this !player !identifier layers = do
        Control.Monad.void (HashMap.put ((jget (this).touchSticks)) (jconcatStrings [(javaToString player), (":"), (identifier)]) layers)
        pure ()


touchStick :: (JavaObjectClass this_) => this_ -> Int -> String -> Bool -> IO (Double)
touchStick object_ a1 a2 a3 = jmethod object_ "touchStick" (\() -> (touchStick_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

touchStick_super :: (JavaObjectClass this_) => this_ -> Int -> String -> Bool -> IO (Double)
touchStick_super object_ a1 a2 a3 = (touchStick_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

touchStick_impl :: GDInstructionState -> Int -> String -> Bool -> IO (Double)
touchStick_impl this !player !identifier !angle = do
    javaCatchReturn $ do
        hoisted_N85888 <- (HashMap.get ((jget (this).touchSticks)) (jconcatStrings [(javaToString player), (":"), (identifier)]))
        layers <- jpure ((javaCast hoisted_N85888 :: BasicArrayList.BasicArrayList))
        when ((layers == javaNull) || ((jio (BasicArrayList.size layers)) == 0)) $ do
            javaReturn ((0 :: Double) :: Double)
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N86088 <- (BasicArrayList.get layers index)
            layer <- jpure ((javaCast hoisted_N86088 :: GDGameLayer.GDGameLayer))
            (GDInstructionState.stickPosition this layer) >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget (this).idlePoint)) $ do
                javaReturn =<< (GDInstructionState.joystick this layer angle)
        jpure ((if angle then (jio (GDInstructionState.joystick this (javaCast (jio (BasicArrayList.get layers 0)) :: GDGameLayer.GDGameLayer) True)) else (0 :: Double)))


stickPosition :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GPoint.GPoint)
stickPosition object_ a1 = jmethod object_ "stickPosition" (\() -> (stickPosition_impl (javaCast object_ :: GDInstructionState))) () a1

stickPosition_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GPoint.GPoint)
stickPosition_super object_ a1 = (stickPosition_impl (javaCast object_ :: GDInstructionState)) a1

stickPosition_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (GPoint.GPoint)
stickPosition_impl this layer = do
    javaCatchReturn $ do
        (HashMap.keySet ((jget (this).pressedPoints))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \id -> javaIteration (pure ()) $ do
            (GDInstructionState.inside_j2 this layer (javaCast (jio (HashMap.get ((jget (this).pressedPoints)) (jget id))) :: GPoint.GPoint)) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (HashMap.containsKey ((jget (this).touchPoints)) (jget id)))) $ do
                hoisted_N86644 <- (HashMap.get ((jget (this).touchPoints)) (jget id))
                javaReturn ((javaCast hoisted_N86644 :: GPoint.GPoint))
        jpure ((jget (this).idlePoint))


joystick :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
joystick object_ a1 a2 = jmethod object_ "joystick" (\() -> (joystick_impl (javaCast object_ :: GDInstructionState))) () a1 a2

joystick_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
joystick_super object_ a1 a2 = (joystick_impl (javaCast object_ :: GDInstructionState)) a1 a2

joystick_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Bool -> IO (Double)
joystick_impl this layer !angle = do
    javaCatchReturn $ do
        point <- (GDInstructionState.stickPosition this layer)
        when (point == (jget (this).idlePoint)) $ do
            javaReturn ((if angle then ((javaCast (jio (HashMap.getOrDefault ((jget (this).stickAngles)) layer (Prelude.realToFrac (0.0) :: Double))) :: Double)) else (0 :: Double)) :: Double)
        hoisted_N87123 <- (GPoint.getX point)
        hoisted_N87142 <- (GDObject.centerX ((jget (layer).gdObject)))
        x <- jpure ((Prelude.fromIntegral (jint (hoisted_N87123 - hoisted_N87142))))
        hoisted_N87213 <- (GPoint.getY point)
        hoisted_N87232 <- (GDObject.centerY ((jget (layer).gdObject)))
        y <- jpure ((Prelude.fromIntegral (jint (hoisted_N87213 - hoisted_N87232))))
        radius <- jpure ((jmax (1 :: Double) (((Prelude.fromIntegral (jmin (jget ((jget (layer).gdObject)).width) (jget ((jget (layer).gdObject)).height)))) * 0.5)))
        when ((x /= ((0 :: Double))) || (y /= ((0 :: Double)))) $ do
            Control.Monad.void (HashMap.put ((jget (this).stickAngles)) layer (Prelude.realToFrac ((Prelude.atan2 (y) (x)) * 180 / pi) :: Double))
        jpure ((if angle then ((javaCast (jio (HashMap.getOrDefault ((jget (this).stickAngles)) layer (Prelude.realToFrac (0.0) :: Double))) :: Double)) else (jmin (1 :: Double) ((jhypot x y) / radius))))


-- throws Exception
activateJoystick :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDExtensionObjectList.GDExtensionObjectList -> IO (())
activateJoystick object_ a1 a2 = jmethod object_ "activateJoystick" (\() -> (activateJoystick_impl (javaCast object_ :: GDInstructionState))) () a1 a2

activateJoystick_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDExtensionObjectList.GDExtensionObjectList -> IO (())
activateJoystick_super object_ a1 a2 = (activateJoystick_impl (javaCast object_ :: GDInstructionState)) a1 a2

activateJoystick_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> GDExtensionObjectList.GDExtensionObjectList -> IO (())
activateJoystick_impl this layer pad = do
        (HashMap.containsKey ((jget (this).joystickPads)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N87978 <- (GDGameLayer.getXP layer)
            hoisted_N87997 <- (GDGameLayer.getYP layer)
            hoisted_N87952 <- (GDExtensionObjectList.create pad this (hoisted_N87978) (hoisted_N87997) (jget ((jget (layer).gdObject)).gdLayerName))
            Control.Monad.void (HashMap.put ((jget (this).joystickPads)) layer (hoisted_N87952))
        hoisted_N88076 <- (HashMap.get ((jget (this).joystickPads)) layer)
        handle <- jpure ((javaCast hoisted_N88076 :: GDGameLayer.GDGameLayer))
        hoisted_N88172 <- (GDInstructionState.joystick this layer True)
        radians <- jpure (((hoisted_N88172) * pi / 180))
        hoisted_N88246 <- (GDInstructionState.joystick this layer False)
        distance <- jpure (((hoisted_N88246 * ((Prelude.fromIntegral (jmin (jget ((jget (layer).gdObject)).width) (jget ((jget (layer).gdObject)).height))))) * 0.5))
        hoisted_N88414 <- (GDObject.centerX ((jget (layer).gdObject)))
        hoisted_N88449 <- jpure ((jget ((jget (handle).gdObject)).width))
        x <- jpure ((jint ((jint (hoisted_N88414 - (jidiv hoisted_N88449 2))) + (jint (Prelude.fromIntegral (jroundd (distance * (Prelude.cos radians))))))))
        hoisted_N88601 <- (GDObject.centerY ((jget (layer).gdObject)))
        hoisted_N88636 <- jpure ((jget ((jget (handle).gdObject)).height))
        y <- jpure ((jint ((jint (hoisted_N88601 - (jidiv hoisted_N88636 2))) + (jint (Prelude.fromIntegral (jroundd (distance * (Prelude.sin radians))))))))
        hoisted_N88805 <- (GDGameLayer.getZP layer)
        Control.Monad.void (GDGameLayer.setPosition handle x y (jint (hoisted_N88805 + 1)))
        Control.Monad.void (GDGameLayer.updateGDObject handle (0 :: Int64))
        pure ()


pressingX :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
pressingX object_ a1 = jmethod object_ "pressingX" (\() -> (pressingX_impl (javaCast object_ :: GDInstructionState))) () a1

pressingX_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
pressingX_super object_ a1 = (pressingX_impl (javaCast object_ :: GDInstructionState)) a1

pressingX_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Int)
pressingX_impl this layer = do
    javaCatchReturn $ do
        (HashMap.keySet ((jget (this).pressedPoints))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \id -> javaIteration (pure ()) $ do
            (GDInstructionState.inside_j2 this layer (javaCast (jio (HashMap.get ((jget (this).pressedPoints)) (jget id))) :: GPoint.GPoint)) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (HashMap.containsKey ((jget (this).touchPoints)) (jget id)))) $ do
                hoisted_N89101 <- (HashMap.get ((jget (this).touchPoints)) (jget id))
                point <- jpure ((javaCast hoisted_N89101 :: GPoint.GPoint))
                hoisted_N89184 <- (GPoint.getX point)
                hoisted_N89203 <- (GPoint.getY point)
                javaReturn =<< (GDGameLayer.sliderCoordinate layer (hoisted_N89184) (hoisted_N89203) True)
        (GDGameLayer.getXP layer)


pressedOutside :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
pressedOutside object_ a1 = jmethod object_ "pressedOutside" (\() -> (pressedOutside_impl (javaCast object_ :: GDInstructionState))) () a1

pressedOutside_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
pressedOutside_super object_ a1 = (pressedOutside_impl (javaCast object_ :: GDInstructionState)) a1

pressedOutside_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
pressedOutside_impl this layer = do
    javaCatchReturn $ do
        (HashMap.keySet ((jget (this).pressedPoints))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \id -> javaIteration (pure ()) $ do
            when (((jio (GDInstructionState.inside_j2 this layer (javaCast (jio (HashMap.get ((jget (this).pressedPoints)) (jget id))) :: GPoint.GPoint))) && (jio (HashMap.containsKey ((jget (this).touchPoints)) (jget id)))) && (Prelude.not (jio (GDInstructionState.inside_j2 this layer (javaCast (jio (HashMap.get ((jget (this).touchPoints)) (jget id))) :: GPoint.GPoint))))) $ do
                javaReturn (True :: Bool)
        jpure (False)


pressing :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
pressing object_ a1 = jmethod object_ "pressing" (\() -> (pressing_impl (javaCast object_ :: GDInstructionState))) () a1

pressing_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
pressing_super object_ a1 = (pressing_impl (javaCast object_ :: GDInstructionState)) a1

pressing_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
pressing_impl this layer = do
    javaCatchReturn $ do
        (HashMap.keySet ((jget (this).pressedPoints))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \id -> javaIteration (pure ()) $ do
            (GDInstructionState.inside_j2 this layer (javaCast (jio (HashMap.get ((jget (this).pressedPoints)) (jget id))) :: GPoint.GPoint)) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (GDInstructionState.inside_j2 this layer (javaCast (jio (HashMap.get ((jget (this).touchPoints)) (jget id))) :: GPoint.GPoint)))) $ do
                javaReturn (True :: Bool)
        jpure (False)


overPointer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
overPointer object_ a1 a2 a3 = jmethod object_ "overPointer" (\() -> (overPointer_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

overPointer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
overPointer_super object_ a1 a2 a3 = (overPointer_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

overPointer_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
overPointer_impl this layer !x !y = do
    javaCatchReturn $ do
        jpure ((jget (this).clickEnds)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GPoint.GPoint) >>= \point -> javaIteration (pure ()) $ do
            (GDInstructionState.inside_j2 this layer (jget point)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        (ArrayList.isEmpty ((jget (this).clickEnds))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        (GDInstructionState.hovered this layer x y)


hovered :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
hovered object_ a1 a2 a3 = jmethod object_ "hovered" (\() -> (hovered_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

hovered_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
hovered_super object_ a1 a2 a3 = (hovered_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

hovered_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
hovered_impl this layer !x !y = do
    javaCatchReturn $ do
        (GDInstructionState.layerVisible this (jget ((jget (layer).gdObject)).gdLayerName)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        (HashMap.values ((jget (this).touchPoints))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GPoint.GPoint) >>= \point -> javaIteration (pure ()) $ do
            (GDInstructionState.inside_j2 this layer (jget point)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        (GDGameLayer.hasPathOrigin layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn =<< (GDGameLayer.pathContains layer x y)
        hoisted_N90597 <- (RectangleCollisionUtil.getInstance)
        hoisted_N90617 <- (GDGameLayer.getXP layer)
        hoisted_N90636 <- (GDGameLayer.hitTop layer)
        hoisted_N90655 <- (GDGameLayer.getX2 layer)
        hoisted_N90674 <- (GDGameLayer.hitBottom layer)
        (RectangleCollisionUtil.isInside hoisted_N90597 (hoisted_N90617) (hoisted_N90636) (hoisted_N90655) (hoisted_N90674) x y)


-- throws Exception
clickedIndex :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (Int)
clickedIndex object_ a1 = jmethod object_ "clickedIndex" (\() -> (clickedIndex_impl (javaCast object_ :: GDInstructionState))) () a1

clickedIndex_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (Int)
clickedIndex_super object_ a1 = (clickedIndex_impl (javaCast object_ :: GDInstructionState)) a1

clickedIndex_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> IO (Int)
clickedIndex_impl this layers = do
    javaCatchReturn $ do
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N90831 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N90831 :: GDGameLayer.GDGameLayer))
            when ((Prelude.not (jio (GDGameLayer.isDestroyed layer))) && (jio (GDInstructionState.clicked this layer))) $ do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (i) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


updateInputFocus :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateInputFocus object_ a1 = jmethod object_ "updateInputFocus" (\() -> (updateInputFocus_impl (javaCast object_ :: GDInstructionState))) () a1

updateInputFocus_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateInputFocus_super object_ a1 = (updateInputFocus_impl (javaCast object_ :: GDInstructionState)) a1

updateInputFocus_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
updateInputFocus_impl this layer = do
        (ArrayList.isEmpty ((jget (this).clickEnds))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N91193 <- (ArrayList.size ((jget (this).clickEnds)))
            last <- jpure ((jint (hoisted_N91193 - 1)))
            hoisted_N91269 <- (GDGameLayer.isVisible layer)
            focused <- jpure ((((hoisted_N91269 && (jget (layer).sceneLayerVisible)) && (jio (GDInstructionState.inside_j2 this layer (javaCast (jio (ArrayList.get ((jget (this).clickStarts)) last)) :: GPoint.GPoint)))) && (jio (GDInstructionState.inside_j2 this layer (javaCast (jio (ArrayList.get ((jget (this).clickEnds)) last)) :: GPoint.GPoint)))))
            Control.Monad.void (GDTextInputFocus.click ((jio (GDTextInputFocus.getInstance))) layer focused)
            when focused $ do
                hoisted_N91546 <- (GDTextInputFocus.getInstance)
                hoisted_N91593 <- (ArrayList.get ((jget (this).clickEnds)) last)
                hoisted_N91581 <- (GPoint.getX (((javaCast hoisted_N91593 :: GPoint.GPoint))))
                hoisted_N91637 <- (GDGameLayer.getXP layer)
                Control.Monad.void (GDTextInputFocus.press hoisted_N91546 layer (jint (hoisted_N91581 - hoisted_N91637)))
        pure ()


insideChoice :: GDGameLayer.GDGameLayer -> GPoint.GPoint -> JavaArray (Int) -> Int -> IO (Bool)
insideChoice layer point bounds !start = do
        hoisted_N91750 <- (GPoint.getX point)
        hoisted_N91769 <- (GDGameLayer.getXP layer)
        x <- jpure ((jint (((jint (hoisted_N91750 - hoisted_N91769))) * (jindex bounds (0)))))
        hoisted_N91855 <- (GPoint.getY point)
        hoisted_N91874 <- (GDGameLayer.getYP layer)
        y <- jpure ((jint (((jint (hoisted_N91855 - hoisted_N91874))) * (jindex bounds (1)))))
        width <- jpure ((jget ((jget (layer).gdObject)).width))
        height <- jpure ((jget ((jget (layer).gdObject)).height))
        jpure (((((x >= (jint ((jindex bounds (start)) * width))) && (x < (jint (((jint ((jindex bounds (start)) + (jindex bounds ((jint (start + 2))))))) * width)))) && (y >= (jint ((jindex bounds ((jint (start + 1)))) * height)))) && (y < (jint (((jint ((jindex bounds ((jint (start + 1)))) + (jindex bounds ((jint (start + 3))))))) * height)))))


dialogCoordinate :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Int)
dialogCoordinate object_ a1 a2 = jmethod object_ "dialogCoordinate" (\() -> (dialogCoordinate_impl (javaCast object_ :: GDInstructionState))) () a1 a2

dialogCoordinate_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Int)
dialogCoordinate_super object_ a1 a2 = (dialogCoordinate_impl (javaCast object_ :: GDInstructionState)) a1 a2

dialogCoordinate_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Bool -> IO (Int)
dialogCoordinate_impl this layer !horizontal = do
    javaCatchReturn $ do
        (ArrayList.isEmpty ((jget (this).clickEnds))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int) :: Int)
        hoisted_N92666 <- (ArrayList.size ((jget (this).clickEnds)))
        index <- jpure ((jint (hoisted_N92666 - 1)))
        hoisted_N92729 <- (ArrayList.get ((jget (this).clickStarts)) index)
        start <- jpure ((javaCast hoisted_N92729 :: GPoint.GPoint))
        when (((((jio (GPoint.getX start)) < (jio (GDGameLayer.getXP layer))) || ((jio (GPoint.getX start)) >= (jio (GDGameLayer.getX2 layer)))) || ((jio (GPoint.getY start)) < (jio (GDGameLayer.getYP layer)))) || ((jio (GPoint.getY start)) >= (jio (GDGameLayer.getY2 layer)))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int) :: Int)
        hoisted_N93028 <- (ArrayList.get ((jget (this).clickEnds)) index)
        end <- jpure ((javaCast hoisted_N93028 :: GPoint.GPoint))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if horizontal then (jint ((jio (GPoint.getX end)) - (jio (GDGameLayer.getXP layer)))) else (jint ((jio (GPoint.getY end)) - (jio (GDGameLayer.getYP layer)))))) :: Int32) :: Int))


titleHit :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> JavaArray (Int) -> IO (Int)
titleHit object_ a1 a2 = jmethod object_ "titleHit" (\() -> (titleHit_impl (javaCast object_ :: GDInstructionState))) () a1 a2

titleHit_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> JavaArray (Int) -> IO (Int)
titleHit_super object_ a1 a2 = (titleHit_impl (javaCast object_ :: GDInstructionState)) a1 a2

titleHit_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> JavaArray (Int) -> IO (Int)
titleHit_impl this layer bounds = do
    javaCatchReturn $ do
        (GDInstructionState.layerVisible this (jget ((jget (layer).gdObject)).gdLayerName)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int) :: Int)
        forM_ [0 .. (jio (ArrayList.size ((jget (this).clickEnds)))) - 1] $ \i -> javaIteration (pure ()) $ do
            start <- newIORef =<< jpure (2 :: Int)
            fix $ \loop -> pure () >>= \() -> when ((jint ((jget start) + 3)) < (jlength bounds)) $ javaIteration (do { jset start ((jint ((jget start) + 4))); loop }) $ do
                (GDInstructionState.insideChoice layer (javaCast (jio (ArrayList.get ((jget (this).clickStarts)) i)) :: GPoint.GPoint) bounds (jget start)) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (GDInstructionState.insideChoice layer (javaCast (jio (ArrayList.get ((jget (this).clickEnds)) i)) :: GPoint.GPoint) bounds (jget start)))) $ do
                    javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jidiv ((jint ((jget start) - 2))) 4)) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


choiceClicked :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> JavaArray (Int) -> IO (Bool)
choiceClicked object_ a1 a2 = jmethod object_ "choiceClicked" (\() -> (choiceClicked_impl (javaCast object_ :: GDInstructionState))) () a1 a2

choiceClicked_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> JavaArray (Int) -> IO (Bool)
choiceClicked_super object_ a1 a2 = (choiceClicked_impl (javaCast object_ :: GDInstructionState)) a1 a2

choiceClicked_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> JavaArray (Int) -> IO (Bool)
choiceClicked_impl this layer bounds = do
    javaCatchReturn $ do
        (GDInstructionState.layerVisible this (jget ((jget (layer).gdObject)).gdLayerName)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        forM_ [0 .. (jio (ArrayList.size ((jget (this).clickEnds)))) - 1] $ \i -> javaIteration (pure ()) $ do
            start <- newIORef =<< jpure (2 :: Int)
            fix $ \loop -> pure () >>= \() -> when ((jint ((jget start) + 3)) < (jlength bounds)) $ javaIteration (do { jset start ((jint ((jget start) + 4))); loop }) $ do
                (GDInstructionState.insideChoice layer (javaCast (jio (ArrayList.get ((jget (this).clickStarts)) i)) :: GPoint.GPoint) bounds (jget start)) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (GDInstructionState.insideChoice layer (javaCast (jio (ArrayList.get ((jget (this).clickEnds)) i)) :: GPoint.GPoint) bounds (jget start)))) $ do
                    javaReturn (True :: Bool)
        jpure (False)


hasDialogueClick :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasDialogueClick object_ = jmethod object_ "hasDialogueClick" (\() -> (hasDialogueClick_impl (javaCast object_ :: GDInstructionState))) ()

hasDialogueClick_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasDialogueClick_super object_ = (hasDialogueClick_impl (javaCast object_ :: GDInstructionState))

hasDialogueClick_impl :: GDInstructionState -> IO (Bool)
hasDialogueClick_impl this = do
        hoisted_N94518 <- (ArrayList.isEmpty ((jget (this).clickEnds)))
        jpure ((Prelude.not hoisted_N94518))


clicked :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
clicked object_ a1 = jmethod object_ "clicked" (\() -> (clicked_impl (javaCast object_ :: GDInstructionState))) () a1

clicked_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
clicked_super object_ a1 = (clicked_impl (javaCast object_ :: GDInstructionState)) a1

clicked_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
clicked_impl this layer = do
    javaCatchReturn $ do
        forM_ [0 .. (jio (ArrayList.size ((jget (this).clickEnds)))) - 1] $ \i -> javaIteration (pure ()) $ do
            (GDInstructionState.inside_j2 this layer (javaCast (jio (ArrayList.get ((jget (this).clickStarts)) i)) :: GPoint.GPoint)) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (GDInstructionState.inside_j2 this layer (javaCast (jio (ArrayList.get ((jget (this).clickEnds)) i)) :: GPoint.GPoint)))) $ do
                jset (this).clickedObject (jforceString ((jget ((jget (layer).gdObject)).name)))
                javaReturn (True :: Bool)
        jpure (False)


groupCoordinate :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Bool -> IO (Int)
groupCoordinate object_ a1 a2 a3 = jmethod object_ "groupCoordinate" (\() -> (groupCoordinate_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

groupCoordinate_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Bool -> IO (Int)
groupCoordinate_super object_ a1 a2 a3 = (groupCoordinate_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

groupCoordinate_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Int -> Bool -> IO (Int)
groupCoordinate_impl this layer !pixel !horizontal = do
    javaCatchReturn $ do
        name <- jpure ((jget ((jget (layer).gdObject)).gdLayerName))
        when ((Prelude.not (jget (this).groupCamera)) || (Prelude.not (jio (HashMap.containsKey ((jget (this).followedViews)) name)))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (pixel) :: Int32) :: Int) :: Int)
        util <- (GDUtil.getInstance)
        center <- jpure ((jidiv ((if horizontal then (jio (GDUtil.sceneWindowWidth util)) else (jio (GDUtil.sceneWindowHeight util)))) 2))
        hoisted_N98486 <- (GDInstructionState.projectedOrigin this name horizontal)
        hoisted_N98595 <- (GDInstructionState.cameraZoom this name)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint ((jint (hoisted_N98486 + center)) + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral ((jint (pixel - center))))) / hoisted_N98595))))))) :: Int32) :: Int))


-- throws Exception
overNamedObjects :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> GPoint.GPoint -> IO (Bool)
overNamedObjects object_ a1 a2 a3 a4 = jmethod object_ "overNamedObjects" (\() -> (overNamedObjects_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4

overNamedObjects_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> GPoint.GPoint -> IO (Bool)
overNamedObjects_super object_ a1 a2 a3 a4 = (overNamedObjects_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4

overNamedObjects_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> GPoint.GPoint -> IO (Bool)
overNamedObjects_impl this scene game !name point = do
    javaCatchReturn $ do
        members <- (ArrayList.new_)
        Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) scene name members)
        (ArrayList.isEmpty members) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) game name members)
        jpure (members) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \item -> javaIteration (pure ()) $ do
            when (((jio (GDGameLayer.isDestroyed ((jget item)))) || (Prelude.not (jio (GDGameLayer.isVisible ((jget item)))))) || (Prelude.not (jio (GDInstructionState.layerVisible this (jget ((jget ((jget item)).gdObject)).gdLayerName))))) $ do
                throwIO JavaContinue
            hoisted_N99114 <- (GPoint.getX point)
            x <- (GDInstructionState.groupCoordinate this (jget item) (hoisted_N99114) True)
            hoisted_N99195 <- (GPoint.getY point)
            y <- (GDInstructionState.groupCoordinate this (jget item) (hoisted_N99195) False)
            readIORef ((jget item)).viewControl >>= \javaGuardValue_ -> if (javaGuardValue_ /= GDViewControl.eMPTY) then do
                (GDViewControl.contains ((jget ((jget item)).viewControl)) (jint (x - (jio (GDGameLayer.getXP ((jget item)))))) (jint (y - (jio (GDGameLayer.getYP ((jget item))))))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn (True :: Bool)
            else when ((((x >= (jio (GDGameLayer.getXP ((jget item))))) && (x < (jio (GDGameLayer.getX2 ((jget item)))))) && (y >= (jio (GDGameLayer.getYP ((jget item)))))) && (y < (jio (GDGameLayer.getY2 ((jget item)))))) $ do
                javaReturn (True :: Bool)
        jpure (False)


usesGroupCamera :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
usesGroupCamera object_ a1 = jmethod object_ "usesGroupCamera" (\() -> (usesGroupCamera_impl (javaCast object_ :: GDInstructionState))) () a1

usesGroupCamera_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
usesGroupCamera_super object_ a1 = (usesGroupCamera_impl (javaCast object_ :: GDInstructionState)) a1

usesGroupCamera_impl :: GDInstructionState -> String -> IO (Bool)
usesGroupCamera_impl this !layer = do
        hoisted_N99807 <- jpure ((jget (this).groupCamera))
        jpure ((hoisted_N99807 && (jio (HashMap.containsKey ((jget (this).followedViews)) layer))))


dragCancelled :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
dragCancelled object_ a1 = jmethod object_ "dragCancelled" (\() -> (dragCancelled_impl (javaCast object_ :: GDInstructionState))) () a1

dragCancelled_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
dragCancelled_super object_ a1 = (dragCancelled_impl (javaCast object_ :: GDInstructionState)) a1

dragCancelled_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
dragCancelled_impl this layer = do
        (HashSet.contains ((jget (this).cancelledDrags)) layer)


-- throws Exception
cancelDrag :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> String -> IO (())
cancelDrag object_ a1 a2 a3 = jmethod object_ "cancelDrag" (\() -> (cancelDrag_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

cancelDrag_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> String -> IO (())
cancelDrag_super object_ a1 a2 a3 = (cancelDrag_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

cancelDrag_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Int64 -> String -> IO (())
cancelDrag_impl this layer !duration !easing = do
    javaCatchReturn $ do
        hoisted_N101210 <- (WeakHashMap.get ((jget (this).dragOrigins)) layer)
        origin <- jpure ((javaCast hoisted_N101210 :: DragOrigin.DragOrigin))
        when (((((origin == javaNull) || ((jget (origin).anyType) /= (jget (layer).gdObject))) || (jio (GDGameLayer.isDestroyed layer))) || (jio (GDInstructionState.dragging this layer (jget (origin).behavior)))) || (jio (HashMap.containsKey ((jget (this).dragReturns)) layer))) $ do
            javaReturn (())
        hoisted_N101539 <- jpure ((jget (origin).x))
        hoisted_N101563 <- jpure ((jget (origin).y))
        hoisted_N101597 <- (GDInstructionState.sceneTime this)
        Control.Monad.void (GDPositionTweens.startPosition ((jget (this).tweens)) layer (GDInstructionState.rETURN_TWEEN) (Prelude.fromIntegral hoisted_N101539) (Prelude.fromIntegral hoisted_N101563) easing (hoisted_N101597) (jmax (0 :: Int64) (duration)) False)
        Control.Monad.void (GDInstructionState.enableBehavior this layer (jget (origin).behavior) False)
        Control.Monad.void (HashMap.put ((jget (this).dragReturns)) layer origin)
        Control.Monad.void (WeakHashMap.remove ((jget (this).dragOrigins)) layer)
    pure ()


-- throws Exception
finishDragReturns :: (JavaObjectClass this_) => this_ -> IO (())
finishDragReturns object_ = jmethod object_ "finishDragReturns" (\() -> (finishDragReturns_impl (javaCast object_ :: GDInstructionState))) ()

finishDragReturns_super :: (JavaObjectClass this_) => this_ -> IO (())
finishDragReturns_super object_ = (finishDragReturns_impl (javaCast object_ :: GDInstructionState))

finishDragReturns_impl :: GDInstructionState -> IO (())
finishDragReturns_impl this = do
    javaCatchReturn $ do
        (HashMap.isEmpty ((jget (this).dragReturns))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        layers <- (Set.iterator ((jio (HashMap.keySet ((jget (this).dragReturns))))))
        fix $ \loop -> pure () >>= \() -> (Iterator.hasNext layers) >>= \javaGuardValue_ -> when javaGuardValue_ $ javaIteration (loop) $ do
            hoisted_N102064 <- (Iterator.next layers)
            layer <- jpure ((javaCast hoisted_N102064 :: GDGameLayer.GDGameLayer))
            hoisted_N102125 <- (HashMap.get ((jget (this).dragReturns)) layer)
            origin <- jpure ((javaCast hoisted_N102125 :: DragOrigin.DragOrigin))
            (GDGameLayer.isDestroyed layer) >>= \javaGuardValue_ -> if (javaGuardValue_ || ((jget (layer).gdObject) /= (jget (origin).anyType))) then do
                Control.Monad.void (Iterator.remove layers)
            else (GDPositionTweens.finished ((jget (this).tweens)) layer (GDInstructionState.rETURN_TWEEN)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDInstructionState.enableBehavior this layer (jget (origin).behavior) True)
                Control.Monad.void (HashSet.add ((jget (this).cancelledDrags)) layer)
                Control.Monad.void (Iterator.remove layers)
    pure ()


dragging :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
dragging object_ a1 a2 = jmethod object_ "dragging" (\() -> (dragging_impl (javaCast object_ :: GDInstructionState))) () a1 a2

dragging_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
dragging_super object_ a1 a2 = (dragging_impl (javaCast object_ :: GDInstructionState)) a1 a2

dragging_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
dragging_impl this layer !behavior = do
    javaCatchReturn $ do
        (HashMap.values ((jget (this).drags))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Drag.Drag) >>= \drag -> javaIteration (pure ()) $ do
            when (((jget ((jget drag)).layer) == layer) && (behavior == (jget ((jget drag)).behavior))) $ do
                javaReturn (True :: Bool)
        jpure (False)


dropped :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
dropped object_ a1 = jmethod object_ "dropped" (\() -> (dropped_impl (javaCast object_ :: GDInstructionState))) () a1

dropped_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
dropped_super object_ a1 = (dropped_impl (javaCast object_ :: GDInstructionState)) a1

dropped_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
dropped_impl this layer = do
        (HashSet.contains ((jget (this).droppedField)) layer)


-- throws Exception
beginDrag :: (JavaObjectClass this_) => this_ -> Int -> BasicArrayList.BasicArrayList -> String -> Double -> Double -> IO (())
beginDrag object_ a1 a2 a3 a4 a5 = jmethod object_ "beginDrag" (\() -> (beginDrag_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

beginDrag_super :: (JavaObjectClass this_) => this_ -> Int -> BasicArrayList.BasicArrayList -> String -> Double -> Double -> IO (())
beginDrag_super object_ a1 a2 a3 a4 a5 = (beginDrag_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

beginDrag_impl :: GDInstructionState -> Int -> BasicArrayList.BasicArrayList -> String -> Double -> Double -> IO (())
beginDrag_impl this !id candidates !behavior !originX !originY = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).pressedPoints)) (id)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        hoisted_N102965 <- (HashMap.get ((jget (this).pressedPoints)) (id))
        point <- jpure ((javaCast hoisted_N102965 :: GPoint.GPoint))
        hoisted_N103083 <- (GPoint.getX point)
        hoisted_N103146 <- (GPoint.getY point)
        selected <- (GDInstructionState.pickAt this candidates (jint (hoisted_N103083 + (jint (Prelude.fromIntegral (jroundd originX))))) (jint (hoisted_N103146 + (jint (Prelude.fromIntegral (jroundd originY))))))
        when (selected < 0) $ do
            javaReturn (())
        hoisted_N103275 <- (BasicArrayList.get candidates selected)
        layer <- jpure ((javaCast hoisted_N103275 :: GDGameLayer.GDGameLayer))
        when ((Prelude.not (jio (GDInstructionState.enabled this layer behavior))) || (Prelude.not (jio (GDGameLayer.isVisible layer)))) $ do
            javaReturn (())
        (HashMap.containsKey ((jget (this).drags)) (id)) >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jio (GDGameLayer.getZP ((jget (((javaCast (jio (HashMap.get ((jget (this).drags)) (id))) :: Drag.Drag))).layer)))) > (jio (GDGameLayer.getZP layer)))) $ do
            javaReturn (())
        (HashMap.values ((jget (this).drags))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Drag.Drag) >>= \active -> javaIteration (pure ()) $ do
            readIORef ((jget active)).layer >>= \javaGuardValue_ -> when (javaGuardValue_ == layer) $ do
                javaReturn (())
        hoisted_N103752 <- (DragOrigin.new_2 layer behavior)
        Control.Monad.void (WeakHashMap.put ((jget (this).dragOrigins)) layer (hoisted_N103752))
        hoisted_N103900 <- (GPoint.getX point)
        hoisted_N103875 <- (GDInstructionState.groupCoordinate this layer (hoisted_N103900) True)
        hoisted_N103951 <- (GPoint.getY point)
        hoisted_N103926 <- (GDInstructionState.groupCoordinate this layer (hoisted_N103951) False)
        hoisted_N103841 <- (Drag.new_4 layer behavior (hoisted_N103875) (hoisted_N103926))
        Control.Monad.void (HashMap.put ((jget (this).drags)) (id) (hoisted_N103841))
    pure ()


-- throws Exception
startTouch :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> IO (())
startTouch object_ a1 a2 = jmethod object_ "startTouch" (\() -> (startTouch_impl (javaCast object_ :: GDInstructionState))) () a1 a2

startTouch_super :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> IO (())
startTouch_super object_ a1 a2 = (startTouch_impl (javaCast object_ :: GDInstructionState)) a1 a2

startTouch_impl :: GDInstructionState -> Int -> GPoint.GPoint -> IO (())
startTouch_impl this !id point = do
        Control.Monad.void (GDRelativePointer.pressed ((jget (this).relativePointer)) id point)
        Control.Monad.void (HashMap.remove ((jget (this).drags)) (id))
        assignedValue <- (GDPointer.latestButton ((jio (GDPointer.getInstance))))
        jset (this).pressedButton (assignedValue)
        readIORef (this).pressedButton >>= \javaGuardValue_ -> when (javaGuardValue_ == 1) $ do
            Control.Monad.void (GDInstructionState.controlInput this id point True False)
        jset (this).pressNumberField ((jget (this).pressNumberField) + 1)
        jset (this).touchStarted (True)
        readIORef (this).pressedButton >>= \javaGuardValue_ -> when (javaGuardValue_ == 1) $ do
            Control.Monad.void (Swipe.begin ((jget (this).swipe)) id point (jget (this).sceneMillis))
            Control.Monad.void (Swipe.begin ((jget (this).objectSwipe)) id point (jget (this).sceneMillis))
        Control.Monad.void (ArrayList.add ((jget (this).touchStarts)) (id))
        Control.Monad.void (HashMap.put ((jget (this).pressedPoints)) (id) point)
        Control.Monad.void (HashMap.put ((jget (this).touchPoints)) (id) point)
        pure ()


-- throws Exception
moveTouch :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Bool -> IO (())
moveTouch object_ a1 a2 a3 = jmethod object_ "moveTouch" (\() -> (moveTouch_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

moveTouch_super :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Bool -> IO (())
moveTouch_super object_ a1 a2 a3 = (moveTouch_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

moveTouch_impl :: GDInstructionState -> Int -> GPoint.GPoint -> Bool -> IO (())
moveTouch_impl this !id point !ended = do
        Control.Monad.void (GDInstructionState.controlInput this id point False ended)
        Control.Monad.void (Swipe.move ((jget (this).swipe)) id point ended (jget (this).sceneMillis) (jget (this).frameIndexField))
        Control.Monad.void (Swipe.move ((jget (this).objectSwipe)) id point ended (jget (this).sceneMillis) (jget (this).frameIndexField))
        (HashMap.containsKey ((jget (this).drags)) (id)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N105159 <- (HashMap.get ((jget (this).drags)) (id))
            drag <- jpure ((javaCast hoisted_N105159 :: Drag.Drag))
            if ((Prelude.not (jio (GDGameLayer.isDestroyed ((jget (drag).layer))))) && (jio (GDInstructionState.enabled this (jget (drag).layer) (jget (drag).behavior)))) then do
                hoisted_N105419 <- (HashMap.getOrDefault ((jget (this).touchPoints)) (id) point)
                previous <- jpure ((javaCast hoisted_N105419 :: GPoint.GPoint))
                when (((Prelude.not ended) || ((jio (GPoint.getX previous)) /= (jio (GPoint.getX point)))) || ((jio (GPoint.getY previous)) /= (jio (GPoint.getY point)))) $ do
                    hoisted_N105678 <- jpure ((jget (drag).layer))
                    hoisted_N105698 <- (GPoint.getX point)
                    hoisted_N105663 <- (GDInstructionState.groupCoordinate this (hoisted_N105678) (hoisted_N105698) True)
                    hoisted_N105724 <- jpure ((jget (drag).offsetX))
                    hoisted_N105764 <- jpure ((jget (drag).layer))
                    hoisted_N105784 <- (GPoint.getY point)
                    hoisted_N105749 <- (GDInstructionState.groupCoordinate this (hoisted_N105764) (hoisted_N105784) False)
                    hoisted_N105810 <- jpure ((jget (drag).offsetY))
                    hoisted_N105830 <- (GDGameLayer.getZP ((jget (drag).layer)))
                    Control.Monad.void (GDGameLayer.setPosition ((jget (drag).layer)) (jint (hoisted_N105663 - hoisted_N105724)) (jint (hoisted_N105749 - hoisted_N105810)) (hoisted_N105830))
                    Control.Monad.void (GDGameLayer.updateGDObject ((jget (drag).layer)) (0 :: Int64))
                when ended $ do
                    Control.Monad.void (HashSet.add ((jget (this).droppedField)) (jget (drag).layer))
            else do
                Control.Monad.void (HashMap.remove ((jget (this).drags)) (id))
            when ended $ do
                Control.Monad.void (HashMap.remove ((jget (this).drags)) (id))
        Control.Monad.void (GDRelativePointer.moved ((jget (this).relativePointer)) id point ended)
        if ended then do
            Control.Monad.void (HashSet.add ((jget (this).touchEnds)) (id))
            (HashMap.containsKey ((jget (this).pressedPoints)) (id)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N106402 <- (HashMap.remove ((jget (this).pressedPoints)) (id))
                Control.Monad.void (ArrayList.add ((jget (this).clickStarts)) (javaCast hoisted_N106402 :: GPoint.GPoint))
                Control.Monad.void (ArrayList.add ((jget (this).clickEnds)) point)
            Control.Monad.void (HashMap.remove ((jget (this).touchPoints)) (id))
        else (HashMap.containsKey ((jget (this).touchPoints)) (id)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (HashMap.put ((jget (this).touchPoints)) (id) point)
        pure ()


-- throws Exception
updateButton :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> String -> String -> String -> String -> String -> Int64 -> Int64 -> Int -> String -> Int -> Int -> IO (())
updateButton object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 = jmethod object_ "updateButton" (\() -> (updateButton_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14

updateButton_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> String -> String -> String -> String -> String -> Int64 -> Int64 -> Int -> String -> Int -> Int -> IO (())
updateButton_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 = (updateButton_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14

updateButton_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> String -> String -> String -> String -> String -> String -> Int64 -> Int64 -> Int -> String -> Int -> Int -> IO (())
updateButton_impl this layer !type_ !asset !idle !focused !pressed !easeIn !easeOut !fadeIn !fadeOut !thickness !outline !x !y = do
    javaCatchReturn $ do
        when ((Prelude.not (jget (layer).sceneLayerVisible)) || (jio (GDGameLayer.isDestroyed layer))) $ do
            javaReturn (())
        when (((((jget (layer).bitmapText) /= GDBitmapText.eMPTY) && ((jio (GDBitmapText.width ((jget (layer).bitmapText)))) > 0)) && ((jio (GDBitmapText.height ((jget (layer).bitmapText)))) > 0)) && ((((((jget ((jget (layer).gdObject)).width) /= (jio (GDBitmapText.width ((jget (layer).bitmapText))))) || ((jget ((jget (layer).gdObject)).height) /= (jio (GDBitmapText.height ((jget (layer).bitmapText)))))) || ((jio (GDGameLayer.getWidth layer)) /= (jio (GDBitmapText.width ((jget (layer).bitmapText)))))) || ((jio (GDGameLayer.getHeight layer)) /= (jio (GDBitmapText.height ((jget (layer).bitmapText)))))))) $ do
            hoisted_N107172 <- (GDBitmapText.width ((jget (layer).bitmapText)))
            hoisted_N107202 <- (GDBitmapText.height ((jget (layer).bitmapText)))
            Control.Monad.void (GDGameLayer.setTextGeometry layer (hoisted_N107172) (hoisted_N107202))
        down <- (GDInstructionState.pressing this layer)
        hoisted_N107327 <- (GDInstructionState.pressedOutside this layer)
        over <- jpure (((Prelude.not hoisted_N107327) && (jio (GDInstructionState.hovered this layer x y))))
        active <- jpure ((down || over))
        readIORef (layer).bitmapText >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDBitmapText.eMPTY) $ do
            effect <- jpure ((if down then pressed else (if over then focused else idle)))
            if (Data.List.isSuffixOf "ButtonObjectEffects" type_) then do
                Control.Monad.void (GDBitmapText.buttonOutline ((jget (layer).bitmapText)) (if (Prelude.null effect) then 0 else thickness) outline)
            else when ((Data.List.isSuffixOf "ButtonColorTintTween" type_) && (Prelude.not (Prelude.null effect))) $ do
                hoisted_N107745 <- (GDRichText.rgb effect)
                Control.Monad.void (GDBitmapText.setTint ((jget (layer).bitmapText)) (hoisted_N107745))
            javaReturn (())
        readIORef (layer).buttonEffect >>= \javaGuardValue_ -> when (javaGuardValue_ == GDButtonEffect.eMPTY) $ do
            assignedValue <- (GDButtonEffect.new_4 type_ asset thickness outline)
            jset (layer).buttonEffect (assignedValue)
        hoisted_N108174 <- (GDInstructionState.sceneTime this)
        Control.Monad.void (GDButtonEffect.update ((jget (layer).buttonEffect)) layer (if down then "Pressed" else (if over then "Focused" else "Idle")) (if down then pressed else (if over then focused else idle)) (hoisted_N108174) (if active then easeIn else easeOut) (if active then fadeIn else fadeOut))
    pure ()


spawner :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDObjectSpawner.GDObjectSpawner)
spawner object_ a1 = jmethod object_ "spawner" (\() -> (spawner_impl (javaCast object_ :: GDInstructionState))) () a1

spawner_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDObjectSpawner.GDObjectSpawner)
spawner_super object_ a1 = (spawner_impl (javaCast object_ :: GDInstructionState)) a1

spawner_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (GDObjectSpawner.GDObjectSpawner)
spawner_impl this layer = do
        (WeakHashMap.containsKey ((jget (this).spawners)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N108776 <- (GDObjectSpawner.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).spawners)) layer (hoisted_N108776))
        hoisted_N108801 <- (WeakHashMap.get ((jget (this).spawners)) layer)
        jpure ((javaCast hoisted_N108801 :: GDObjectSpawner.GDObjectSpawner))


-- throws Exception
stepLinkedPaths :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> Int64 -> Double -> Double -> Bool -> Double -> Double -> IO (())
stepLinkedPaths object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "stepLinkedPaths" (\() -> (stepLinkedPaths_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6 a7 a8

stepLinkedPaths_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> Int64 -> Double -> Double -> Bool -> Double -> Double -> IO (())
stepLinkedPaths_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (stepLinkedPaths_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6 a7 a8

stepLinkedPaths_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> String -> Int64 -> Double -> Double -> Bool -> Double -> Double -> IO (())
stepLinkedPaths_impl this layers !behavior !elapsed !acceleration !maximum !rotate !rotationSpeed !offset = do
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N109008 <- (BasicArrayList.get layers i)
            actor <- jpure ((javaCast hoisted_N109008 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed actor) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (WeakHashMap.remove ((jget (this).linkMotion)) actor)
            else (WeakHashMap.containsKey ((jget (this).linkMotion)) actor) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (GDInstructionState.enabled this actor behavior))) $ do
                hoisted_N109190 <- (WeakHashMap.get ((jget (this).linkMotion)) actor)
                hoisted_N109250 <- (GDInstructionState.layerDelta this (jget ((jget (actor).gdObject)).gdLayerName) (elapsed))
                Control.Monad.void (Motion.step (((javaCast hoisted_N109190 :: Motion.Motion))) actor (hoisted_N109250) acceleration maximum rotate rotationSpeed offset)
        pure ()


-- throws Exception
stepTurrets :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> Int64 -> IO (())
stepTurrets object_ a1 a2 a3 = jmethod object_ "stepTurrets" (\() -> (stepTurrets_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

stepTurrets_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> Int64 -> IO (())
stepTurrets_super object_ a1 a2 a3 = (stepTurrets_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

stepTurrets_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> String -> Int64 -> IO (())
stepTurrets_impl this layers !name !elapsed = do
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N109735 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N109735 :: GDGameLayer.GDGameLayer))
            when ((Prelude.not (jio (GDGameLayer.isDestroyed layer))) && (jio (GDInstructionState.enabled this layer name))) $ do
                hoisted_N109878 <- (GDObject.turret ((jget (layer).gdObject)) name)
                hoisted_N109934 <- (GDInstructionState.layerDelta this (jget ((jget (layer).gdObject)).gdLayerName) (elapsed))
                Control.Monad.void (GDTurret.step hoisted_N109878 layer (hoisted_N109934))
        pure ()


-- throws Exception
updateAbilities :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateAbilities object_ a1 = jmethod object_ "updateAbilities" (\() -> (updateAbilities_impl (javaCast object_ :: GDInstructionState))) () a1

updateAbilities_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateAbilities_super object_ a1 = (updateAbilities_impl (javaCast object_ :: GDInstructionState)) a1

updateAbilities_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
updateAbilities_impl this layer = do
    javaCatchReturn $ do
        hoisted_N110225 <- (GDInstructionState.sceneTime this)
        Control.Monad.void (GDAbilityBar.begin ((jget (layer).abilities)) (hoisted_N110225))
        when (((jio (GDGameLayer.isDestroyed layer)) || (Prelude.not (jget (layer).sceneLayerVisible))) || (Prelude.not (jio (GDGameLayer.isVisible layer)))) $ do
            javaReturn (())
        (GDAbilityBar.keys ((jget (layer).abilities))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            forM_ [0 .. (jio (GDAbilityBar.count ((jget (layer).abilities)))) - 1] $ \index -> javaIteration (pure ()) $ do
                key <- (GDAbilityBar.key ((jget (layer).abilities)) index)
                when (Prelude.not (Prelude.null key)) $ do
                    hoisted_N110536 <- (GDInstructionState.held this key)
                    hoisted_N110563 <- (GDInstructionState.justPressed this key)
                    Control.Monad.void (GDAbilityBar.input ((jget (layer).abilities)) index (hoisted_N110536) (hoisted_N110563))
        forM_ [0 .. (jio (ArrayList.size ((jget (this).clickStarts)))) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N110720 <- (ArrayList.get ((jget (this).clickStarts)) index)
            down <- jpure ((javaCast hoisted_N110720 :: GPoint.GPoint))
            hoisted_N110799 <- (ArrayList.get ((jget (this).clickEnds)) index)
            up <- jpure ((javaCast hoisted_N110799 :: GPoint.GPoint))
            hoisted_N110896 <- (GPoint.getX down)
            hoisted_N110915 <- (GDGameLayer.getXP layer)
            hoisted_N110940 <- (GPoint.getY down)
            hoisted_N110959 <- (GDGameLayer.getYP layer)
            hoisted_N110984 <- (GPoint.getX up)
            hoisted_N111003 <- (GDGameLayer.getXP layer)
            hoisted_N111028 <- (GPoint.getY up)
            hoisted_N111047 <- (GDGameLayer.getYP layer)
            Control.Monad.void (GDAbilityBar.click ((jget (layer).abilities)) (jint (hoisted_N110896 - hoisted_N110915)) (jint (hoisted_N110940 - hoisted_N110959)) (jint (hoisted_N110984 - hoisted_N111003)) (jint (hoisted_N111028 - hoisted_N111047)))
    pure ()


-- throws Exception
updateScroll :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateScroll object_ a1 = jmethod object_ "updateScroll" (\() -> (updateScroll_impl (javaCast object_ :: GDInstructionState))) () a1

updateScroll_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateScroll_super object_ a1 = (updateScroll_impl (javaCast object_ :: GDInstructionState)) a1

updateScroll_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
updateScroll_impl this layer = do
    javaCatchReturn $ do
        when ((Prelude.not (jget (layer).sceneLayerVisible)) || (jio (GDGameLayer.isDestroyed layer))) $ do
            Control.Monad.void (GDScrollView.end ((jget (layer).scrollView)))
            javaReturn (())
        x <- (GDGameLayer.getXP layer)
        y <- (GDGameLayer.getYP layer)
        (HashMap.keySet ((jget (this).pressedPoints))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \id -> javaIteration (pure ()) $ do
            hoisted_N111445 <- (HashMap.get ((jget (this).pressedPoints)) ((jget id)))
            start <- jpure ((javaCast hoisted_N111445 :: GPoint.GPoint))
            (HashMap.containsKey ((jget (this).touchPoints)) ((jget id))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N111618 <- (GPoint.getX start)
                hoisted_N111652 <- (GPoint.getY start)
                hoisted_N111698 <- (HashMap.get ((jget (this).touchPoints)) ((jget id)))
                hoisted_N111686 <- (GPoint.getY (((javaCast hoisted_N111698 :: GPoint.GPoint))))
                Control.Monad.void (GDScrollView.drag ((jget (layer).scrollView)) (jget id) (jint (hoisted_N111618 - x)) (jint (hoisted_N111652 - y)) (jint (hoisted_N111686 - y)) False)
        forM_ [0 .. (jio (ArrayList.size ((jget (this).clickStarts)))) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N111857 <- (ArrayList.get ((jget (this).clickStarts)) i)
            start <- jpure ((javaCast hoisted_N111857 :: GPoint.GPoint))
            hoisted_N111959 <- (GPoint.getX start)
            hoisted_N111993 <- (GPoint.getY start)
            hoisted_N112039 <- (ArrayList.get ((jget (this).clickEnds)) i)
            hoisted_N112027 <- (GPoint.getY (((javaCast hoisted_N112039 :: GPoint.GPoint))))
            Control.Monad.void (GDScrollView.drag ((jget (layer).scrollView)) 0 (jint (hoisted_N111959 - x)) (jint (hoisted_N111993 - y)) (jint (hoisted_N112027 - y)) True)
        (HashMap.isEmpty ((jget (this).pressedPoints))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDScrollView.end ((jget (layer).scrollView)))
    pure ()


pinching :: (JavaObjectClass this_) => this_ -> IO (Bool)
pinching object_ = jmethod object_ "pinching" (\() -> (pinching_impl (javaCast object_ :: GDInstructionState))) ()

pinching_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
pinching_super object_ = (pinching_impl (javaCast object_ :: GDInstructionState))

pinching_impl :: GDInstructionState -> IO (Bool)
pinching_impl this = do
        hoisted_N112329 <- (HashMap.size ((jget (this).touchPoints)))
        jpure ((hoisted_N112329 == 2))


pinchCenter :: (JavaObjectClass this_) => this_ -> Bool -> String -> IO (Double)
pinchCenter object_ a1 a2 = jmethod object_ "pinchCenter" (\() -> (pinchCenter_impl (javaCast object_ :: GDInstructionState))) () a1 a2

pinchCenter_super :: (JavaObjectClass this_) => this_ -> Bool -> String -> IO (Double)
pinchCenter_super object_ a1 a2 = (pinchCenter_impl (javaCast object_ :: GDInstructionState)) a1 a2

pinchCenter_impl :: GDInstructionState -> Bool -> String -> IO (Double)
pinchCenter_impl this !horizontal !layer = do
    javaCatchReturn $ do
        (GDInstructionState.pinching this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((0 :: Double) :: Double)
        sum <- newIORef =<< jpure ((0 :: Double) :: Double)
        (HashMap.values ((jget (this).touchPoints))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GPoint.GPoint) >>= \point -> javaIteration (pure ()) $ do
            jset sum (((jget sum) + (Prelude.fromIntegral (if horizontal then (jio (GPoint.getX ((jget point)))) else (jio (GPoint.getY ((jget point))))))))
        jpure ((((jget sum) / ((2 :: Double))) + ((Prelude.fromIntegral ((if horizontal then (jio (GDInstructionState.cameraLeft this layer)) else (jio (GDInstructionState.cameraTop this layer))))))))


startedTouches :: (JavaObjectClass this_) => this_ -> IO (Int)
startedTouches object_ = jmethod object_ "startedTouches" (\() -> (startedTouches_impl (javaCast object_ :: GDInstructionState))) ()

startedTouches_super :: (JavaObjectClass this_) => this_ -> IO (Int)
startedTouches_super object_ = (startedTouches_impl (javaCast object_ :: GDInstructionState))

startedTouches_impl :: GDInstructionState -> IO (Int)
startedTouches_impl this = do
        (ArrayList.size ((jget (this).touchStarts)))


hasPointer :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
hasPointer object_ a1 = jmethod object_ "hasPointer" (\() -> (hasPointer_impl (javaCast object_ :: GDInstructionState))) () a1

hasPointer_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
hasPointer_super object_ a1 = (hasPointer_impl (javaCast object_ :: GDInstructionState)) a1

hasPointer_impl :: GDInstructionState -> Int -> IO (Bool)
hasPointer_impl this !id = do
        (HashMap.containsKey ((jget (this).touchPoints)) (id))


startedId :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
startedId object_ a1 = jmethod object_ "startedId" (\() -> (startedId_impl (javaCast object_ :: GDInstructionState))) () a1

startedId_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
startedId_super object_ a1 = (startedId_impl (javaCast object_ :: GDInstructionState)) a1

startedId_impl :: GDInstructionState -> Int -> IO (Int)
startedId_impl this !index = do
    javaCatchReturn $ do
        when ((index < 0) || (index >= (jio (ArrayList.size ((jget (this).touchStarts)))))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int) :: Int)
        hoisted_N113047 <- (ArrayList.get ((jget (this).touchStarts)) index)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((javaCast hoisted_N113047 :: Int))) :: Int32) :: Int))


hasTouchEnded :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasTouchEnded object_ = jmethod object_ "hasTouchEnded" (\() -> (hasTouchEnded_impl (javaCast object_ :: GDInstructionState))) ()

hasTouchEnded_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasTouchEnded_super object_ = (hasTouchEnded_impl (javaCast object_ :: GDInstructionState))

hasTouchEnded_impl :: GDInstructionState -> IO (Bool)
hasTouchEnded_impl this = do
        hoisted_N113148 <- (HashSet.isEmpty ((jget (this).touchEnds)))
        jpure ((Prelude.not hoisted_N113148))


ended :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
ended object_ a1 = jmethod object_ "ended" (\() -> (ended_impl (javaCast object_ :: GDInstructionState))) () a1

ended_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
ended_super object_ a1 = (ended_impl (javaCast object_ :: GDInstructionState)) a1

ended_impl :: GDInstructionState -> Int -> IO (Bool)
ended_impl this !id = do
        (HashSet.contains ((jget (this).touchEnds)) (id))


touchCoordinate :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (Int)
touchCoordinate object_ a1 a2 = jmethod object_ "touchCoordinate" (\() -> (touchCoordinate_impl (javaCast object_ :: GDInstructionState))) () a1 a2

touchCoordinate_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (Int)
touchCoordinate_super object_ a1 a2 = (touchCoordinate_impl (javaCast object_ :: GDInstructionState)) a1 a2

touchCoordinate_impl :: GDInstructionState -> Int -> Bool -> IO (Int)
touchCoordinate_impl this !id !horizontal = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).touchPoints)) (id)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        hoisted_N113396 <- (HashMap.get ((jget (this).touchPoints)) (id))
        point <- jpure ((javaCast hoisted_N113396 :: GPoint.GPoint))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if horizontal then (jio (GPoint.getX point)) else (jio (GPoint.getY point)))) :: Int32) :: Int))


draggingControl :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
draggingControl object_ a1 = jmethod object_ "draggingControl" (\() -> (draggingControl_impl (javaCast object_ :: GDInstructionState))) () a1

draggingControl_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
draggingControl_super object_ a1 = (draggingControl_impl (javaCast object_ :: GDInstructionState)) a1

draggingControl_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
draggingControl_impl this layer = do
        (HashMap.containsValue ((jget (this).controlPointers)) layer)


hasViewControl :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
hasViewControl object_ a1 = jmethod object_ "hasViewControl" (\() -> (hasViewControl_impl (javaCast object_ :: GDInstructionState))) () a1

hasViewControl_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
hasViewControl_super object_ a1 = (hasViewControl_impl (javaCast object_ :: GDInstructionState)) a1

hasViewControl_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Bool)
hasViewControl_impl this layer = do
        (ArrayList.contains ((jget (this).viewControls)) layer)


addViewControl :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
addViewControl object_ a1 = jmethod object_ "addViewControl" (\() -> (addViewControl_impl (javaCast object_ :: GDInstructionState))) () a1

addViewControl_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
addViewControl_super object_ a1 = (addViewControl_impl (javaCast object_ :: GDInstructionState)) a1

addViewControl_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
addViewControl_impl this layer = do
        (ArrayList.contains ((jget (this).viewControls)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (ArrayList.add ((jget (this).viewControls)) layer)
        pure ()


-- throws Exception
controlInput :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Bool -> Bool -> IO (())
controlInput object_ a1 a2 a3 a4 = jmethod object_ "controlInput" (\() -> (controlInput_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4

controlInput_super :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Bool -> Bool -> IO (())
controlInput_super object_ a1 a2 a3 a4 = (controlInput_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4

controlInput_impl :: GDInstructionState -> Int -> GPoint.GPoint -> Bool -> Bool -> IO (())
controlInput_impl this !id point !press !ended = do
        when press $ do
            Control.Monad.void (HashMap.remove ((jget (this).controlPointers)) (id))
            Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).viewControls)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \control -> javaIteration (pure ()) $ do
                when ((((jio (GDGameLayer.isVisible ((jget control)))) && (Prelude.not (jio (GDGameLayer.isDestroyed ((jget control)))))) && (jio (GDInstructionState.layerVisible this (jget ((jget ((jget control)).gdObject)).gdLayerName)))) && (jio (GDViewControl.contains ((jget ((jget control)).viewControl)) (jint ((jio (GPoint.getX point)) - (jio (GDGameLayer.getXP ((jget control)))))) (jint ((jio (GPoint.getY point)) - (jio (GDGameLayer.getYP ((jget control))))))))) $ do
                    Control.Monad.void (HashMap.put ((jget (this).controlPointers)) (id) (jget control))
                    throwIO JavaBreak
        (HashMap.containsKey ((jget (this).controlPointers)) (id)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N114698 <- (HashMap.get ((jget (this).controlPointers)) (id))
            control <- newIORef =<< jpure ((javaCast hoisted_N114698 :: GDGameLayer.GDGameLayer))
            hoisted_N114806 <- (GPoint.getX point)
            hoisted_N114825 <- (GDGameLayer.getXP ((jget control)))
            Control.Monad.void (GDViewControl.input ((jget ((jget control)).viewControl)) (jint (hoisted_N114806 - hoisted_N114825)) press)
            hoisted_N114909 <- (GDViewControl.value ((jget ((jget control)).viewControl)))
            Control.Monad.void (WeakHashMap.put ((jget (this).sliderValues)) (jget control) (Prelude.realToFrac (hoisted_N114909) :: Double))
            when ended $ do
                Control.Monad.void (HashMap.remove ((jget (this).controlPointers)) (id))
        pure ()


addStrokeSurface :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> Int -> Int -> IO (())
addStrokeSurface object_ a1 a2 a3 a4 a5 = jmethod object_ "addStrokeSurface" (\() -> (addStrokeSurface_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

addStrokeSurface_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> Int -> Int -> IO (())
addStrokeSurface_super object_ a1 a2 a3 a4 a5 = (addStrokeSurface_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

addStrokeSurface_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Int -> Int -> Int -> Int -> IO (())
addStrokeSurface_impl this layer !width !height !background !color = do
    javaCatchReturn $ do
        when ((width <= 0) || (height <= 0)) $ do
            javaReturn (())
        assignedValue <- (GDStrokeSurface.new_2 width height)
        jset (layer).strokeSurface (assignedValue)
        Control.Monad.void (GDStrokeSurface.setColor ((jget (layer).strokeSurface)) color)
        jset (this).strokeBackground (((0xff000000 - 0x100000000) Data.Bits..|. background))
        (ArrayList.contains ((jget (this).strokeLayers)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (ArrayList.add ((jget (this).strokeLayers)) layer)
    pure ()


-- throws Exception
renderStroke :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
renderStroke object_ a1 a2 = jmethod object_ "renderStroke" (\() -> (renderStroke_impl (javaCast object_ :: GDInstructionState))) () a1 a2

renderStroke_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
renderStroke_super object_ a1 a2 = (renderStroke_impl (javaCast object_ :: GDInstructionState)) a1 a2

renderStroke_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
renderStroke_impl this source target = do
    javaCatchReturn $ do
        when (((jio (GDStrokeSurface.width ((jget (source).strokeSurface)))) == 0) || (source == target)) $ do
            javaReturn (False :: Bool)
        copy <- (GDStrokeSurface.snapshot ((jget (source).strokeSurface)))
        jset (target).strokeSurface (copy)
        hoisted_N116024 <- (GDGameLayer.getXP source)
        hoisted_N116043 <- (GDStrokeSurface.left ((jget (source).strokeSurface)))
        Control.Monad.void (GDObject.setX ((jget (target).gdObject)) (jint (hoisted_N116024 + hoisted_N116043)))
        hoisted_N116115 <- (GDGameLayer.getYP source)
        hoisted_N116134 <- (GDStrokeSurface.top ((jget (source).strokeSurface)))
        Control.Monad.void (GDObject.setY ((jget (target).gdObject)) (jint (hoisted_N116115 + hoisted_N116134)))
        hoisted_N116201 <- (GDStrokeSurface.width copy)
        hoisted_N116220 <- (GDStrokeSurface.height copy)
        Control.Monad.void (GDObject.updateSize ((jget (target).gdObject)) (hoisted_N116201) (hoisted_N116220))
        Control.Monad.void (GDGameLayer.updateSize target)
        Control.Monad.void (GDGameLayer.updatePosition target)
        Control.Monad.void (ArrayList.remove ((jget (this).strokeLayers)) target)
        Control.Monad.void (ArrayList.add ((jget (this).strokeLayers)) target)
        jpure (True)


forgetStroke :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
forgetStroke object_ a1 = jmethod object_ "forgetStroke" (\() -> (forgetStroke_impl (javaCast object_ :: GDInstructionState))) () a1

forgetStroke_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
forgetStroke_super object_ a1 = (forgetStroke_impl (javaCast object_ :: GDInstructionState)) a1

forgetStroke_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
forgetStroke_impl this layer = do
        readIORef (layer).strokeSurface >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDStrokeSurface.eMPTY) $ do
            Control.Monad.void (ArrayList.remove ((jget (this).strokeLayers)) layer)
        pure ()


-- throws Exception
strokePixel :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
strokePixel object_ a1 a2 = jmethod object_ "strokePixel" (\() -> (strokePixel_impl (javaCast object_ :: GDInstructionState))) () a1 a2

strokePixel_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
strokePixel_super object_ a1 a2 = (strokePixel_impl (javaCast object_ :: GDInstructionState)) a1 a2

strokePixel_impl :: GDInstructionState -> Int -> Int -> IO (Int)
strokePixel_impl this !x !y = do
        color <- newIORef =<< jpure ((jget (this).strokeBackground) :: Int)
        depth <- newIORef =<< jpure (((-2147483648) :: Int) :: Int)
        forM_ [(jint ((jio (ArrayList.size ((jget (this).strokeLayers)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).strokeLayers)))) - 1)) + (-1) .. 0] $ \i -> javaIteration (pure ()) $ do
            hoisted_N116712 <- (ArrayList.get ((jget (this).strokeLayers)) i)
            layer <- jpure ((javaCast hoisted_N116712 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed layer) >>= \javaGuardValue_ -> when (javaGuardValue_ || ((jget (layer).strokeSurface) == GDStrokeSurface.eMPTY)) $ do
                Control.Monad.void (ArrayList.remove ((jget (this).strokeLayers)) i)
                throwIO JavaContinue
            when (((Prelude.not (jio (GDGameLayer.isVisible layer))) || (Prelude.not (jio (GDInstructionState.layerVisible this (jget ((jget (layer).gdObject)).gdLayerName))))) || ((jio (GDGameLayer.getZP layer)) <= (jget depth))) $ do
                throwIO JavaContinue
            hoisted_N117101 <- (GDGameLayer.getXP layer)
            hoisted_N117135 <- (GDGameLayer.getYP layer)
            sample <- (GDStrokeSurface.pixel ((jget (layer).strokeSurface)) (jint (x - hoisted_N117101)) (jint (y - hoisted_N117135)))
            when (((jiushr sample 24)) /= 0) $ do
                jset color (sample)
                assignedValue <- (GDGameLayer.getZP layer)
                jset depth (assignedValue)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget color)) :: Int32) :: Int))


-- throws Exception
channel_j3 :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Int)
channel_j3 object_ a1 a2 a3 = jmethod object_ "channel" (\() -> (channel_j3_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

channel_j3_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Int)
channel_j3_super object_ a1 a2 a3 = (channel_j3_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

channel_j3_impl :: GDInstructionState -> String -> Int -> Int -> IO (Int)
channel_j3_impl this !function !x !y = do
    javaCatchReturn $ do
        (ArrayList.isEmpty ((jget (this).strokeLayers))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            component <- jpure ((if (Data.List.isSuffixOf "Alpha" function) then 24 else (if (Data.List.isSuffixOf "Red" function) then 16 else (if (Data.List.isSuffixOf "Green" function) then 8 else 0))))
            hoisted_N117706 <- (GDInstructionState.strokePixel this x y)
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((((jiushr hoisted_N117706 component)) Data.Bits..&. 255)) :: Int32) :: Int) :: Int)
        readIORef (this).displayImageUnavailable >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        when (((Prelude.not (jget (this).sampled)) || ((jget (this).sampledX) /= x)) || ((jget (this).sampledY) /= y)) $ do
            frame <- newIORef =<< jpure (javaNull)
            Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "ClassNotFoundException" then (let unavailable = javaCaught_ in do
                jset (this).displayImageUnavailable (True)
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
                ) else if jexceptionIs javaCaught_ "NoSuchMethodException" then (let unavailable = javaCaught_ in do
                jset (this).displayImageUnavailable (True)
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
                ) else throwIO javaCaught_) $ do
                device <- (Method.invoke (jio (Class.getMethod ((jio (Class.forName "org.microemu.device.DeviceFactory"))) "getDevice")) JavaNullObject (jarrayFromList []))
                display <- (Method.invoke (jio (Class.getMethod ((jio (jobjectGetClass device))) "getDeviceDisplay")) (jtoObject (device)) (jarrayFromList []))
                assignedValue <- (Method.invoke (jio (Class.getMethod ((jio (jobjectGetClass display))) "getDisplayImage")) (jtoObject (display)) (jarrayFromList []))
                jset frame (assignedValue)
            image <- (Field.get ((jio (Class.getField ((jio (jobjectGetClass (jget frame)))) "image"))) (jget frame))
            data_ <- (Method.invoke (jio (Class.getMethod ((jio (jobjectGetClass image))) "getImageData")) (jtoObject (image)) (jarrayFromList []))
            type_ <- (jobjectGetClass data_)
            when ((((x < 0) || (y < 0)) || (x >= (jio (Field.getInt ((jio (Class.getField type_ "width"))) data_)))) || (y >= (jio (Field.getInt ((jio (Class.getField type_ "height"))) data_)))) $ do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
            hoisted_N118875 <- (Class.getMethod type_ "getPixel" (JavaClass "int") (JavaClass "int"))
            hoisted_N118866 <- (Method.invoke hoisted_N118875 data_ (x) (y))
            pixel <- jpure (((javaCast hoisted_N118866 :: Int)))
            palette <- (Field.get ((jio (Class.getField type_ "palette"))) data_)
            hoisted_N119128 <- (Class.getMethod ((jio (jobjectGetClass palette))) "getRGB" (JavaClass "int"))
            rgb <- (Method.invoke hoisted_N119128 (jtoObject (palette)) ((pixel)))
            hoisted_N119275 <- (Class.getMethod type_ "getAlpha" (JavaClass "int") (JavaClass "int"))
            hoisted_N119266 <- (Method.invoke hoisted_N119275 data_ (x) (y))
            alpha <- jpure (((javaCast hoisted_N119266 :: Int)))
            hoisted_N119487 <- (Field.getInt ((jio (Class.getField ((jio (jobjectGetClass rgb))) "red"))) rgb)
            hoisted_N119565 <- (Field.getInt ((jio (Class.getField ((jio (jobjectGetClass rgb))) "green"))) rgb)
            hoisted_N119634 <- (Field.getInt ((jio (Class.getField ((jio (jobjectGetClass rgb))) "blue"))) rgb)
            jset (this).sampledColor ((((((jishl alpha 24)) Data.Bits..|. ((jishl hoisted_N119487 16))) Data.Bits..|. ((jishl hoisted_N119565 8))) Data.Bits..|. hoisted_N119634))
            jset (this).sampledX (x)
            jset (this).sampledY (y)
            jset (this).sampled (True)
        shift <- jpure ((if (Data.List.isSuffixOf "Alpha" function) then 24 else (if (Data.List.isSuffixOf "Red" function) then 16 else (if (Data.List.isSuffixOf "Green" function) then 8 else 0))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((((jiushr (jget (this).sampledColor) shift)) Data.Bits..&. 255)) :: Int32) :: Int))


addFieldPath :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> IO (())
addFieldPath object_ a1 a2 a3 a4 = jmethod object_ "addFieldPath" (\() -> (addFieldPath_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4

addFieldPath_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> IO (())
addFieldPath_super object_ a1 a2 a3 a4 = (addFieldPath_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4

addFieldPath_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> IO (())
addFieldPath_impl this layer !width !height !minimumLength = do
        hoisted_N120251 <- (GDFieldPath.new_3 (width) (height) (minimumLength))
        Control.Monad.void (WeakHashMap.put ((jget (this).fieldPaths)) layer (hoisted_N120251))
        pure ()


noise2d :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> IO (Double)
noise2d object_ a1 a2 a3 = jmethod object_ "noise2d" (\() -> (noise2d_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

noise2d_super :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> IO (Double)
noise2d_super object_ a1 a2 a3 = (noise2d_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

noise2d_impl :: GDInstructionState -> String -> Double -> Double -> IO (Double)
noise2d_impl this !generator !x !y = do
        hoisted_N120710 <- (HashMap.getOrDefault ((jget (this).noiseFrequencies)) generator (Prelude.realToFrac (1.0) :: Double))
        frequency <- newIORef =<< jpure (((javaCast hoisted_N120710 :: Double)) :: Double)
        hoisted_N120810 <- (HashMap.getOrDefault ((jget (this).noisePersistence)) generator (Prelude.realToFrac (0.5) :: Double))
        persistence <- jpure (((javaCast hoisted_N120810 :: Double)))
        hoisted_N120910 <- (HashMap.getOrDefault ((jget (this).noiseLacunarity)) generator (Prelude.realToFrac (2.0) :: Double))
        lacunarity <- jpure (((javaCast hoisted_N120910 :: Double)))
        hoisted_N121010 <- (HashMap.getOrDefault ((jget (this).noiseOctaves)) generator (1))
        octaves <- jpure (((javaCast hoisted_N121010 :: Int)))
        amplitude <- newIORef =<< jpure ((1 :: Double) :: Double)
        weights <- newIORef =<< jpure ((0 :: Double) :: Double)
        total <- newIORef =<< jpure ((0 :: Double) :: Double)
        forM_ [0 .. octaves - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N121220 <- (GDNoise2D.value ((jget (this).noise)) (x * (jget frequency)) (y * (jget frequency)))
            jset total (((jget total) + ((jget amplitude) * hoisted_N121220)))
            jset weights (((jget weights) + (Prelude.abs (jget amplitude))))
            jset amplitude (((jget amplitude) * persistence))
            jset frequency (((jget frequency) * lacunarity))
        jpure ((if ((jget weights) == ((0 :: Double))) then (0 :: Double) else ((jget total) / (jget weights))))


setViewRay :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
setViewRay object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "setViewRay" (\() -> (setViewRay_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6

setViewRay_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
setViewRay_super object_ a1 a2 a3 a4 a5 a6 = (setViewRay_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6

setViewRay_impl :: GDInstructionState -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
setViewRay_impl this !x !y !z !dx !dy !dz = do
        length <- jpure ((Prelude.sqrt (((dx * dx) + (dy * dy)) + (dz * dz))))
        when ((Prelude.not ((length > ((0 :: Double))))) || (Prelude.not (jisFinite length))) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Invalid view direction"))
        jset (this).rayX (x)
        jset (this).rayY (y)
        jset (this).rayZ (z)
        jset (this).rayDX ((dx / length))
        jset (this).rayDY ((dy / length))
        jset (this).rayDZ ((dz / length))
        jset (this).hasViewRay (True)
        pure ()


listenForOrientation :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
listenForOrientation object_ a1 = jmethod object_ "listenForOrientation" (\() -> (listenForOrientation_impl (javaCast object_ :: GDInstructionState))) () a1

listenForOrientation_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
listenForOrientation_super object_ a1 = (listenForOrientation_impl (javaCast object_ :: GDInstructionState)) a1

listenForOrientation_impl :: GDInstructionState -> Bool -> IO (())
listenForOrientation_impl this !enabled = do
        jset (this).orientationListening (enabled)
        when (Prelude.not enabled) $ do
            jset (this).orientationAvailable (False)
            jset (this).orientationFromDevice (False)
            jset (this).alpha ((0 :: Double))
            jset (this).beta ((0 :: Double))
            jset (this).gamma ((0 :: Double))
        pure ()


orientationActive :: (JavaObjectClass this_) => this_ -> IO (Bool)
orientationActive object_ = jmethod object_ "orientationActive" (\() -> (orientationActive_impl (javaCast object_ :: GDInstructionState))) ()

orientationActive_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
orientationActive_super object_ = (orientationActive_impl (javaCast object_ :: GDInstructionState))

orientationActive_impl :: GDInstructionState -> IO (Bool)
orientationActive_impl this = do
        jpure (((jget (this).orientationListening) && (jget (this).orientationAvailable)))


orientationSample :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
orientationSample object_ a1 a2 a3 = jmethod object_ "orientationSample" (\() -> (orientationSample_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

orientationSample_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
orientationSample_super object_ a1 a2 a3 = (orientationSample_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

orientationSample_impl :: GDInstructionState -> Double -> Double -> Double -> IO (())
orientationSample_impl this !heading !pitch !roll = do
    javaCatchReturn $ do
        when ((((Prelude.not (jget (this).orientationListening)) || (Prelude.not (jisFinite heading))) || (Prelude.not (jisFinite pitch))) || (Prelude.not (jisFinite roll))) $ do
            javaReturn (())
        jset (this).orientationFromDevice (True)
        jset (this).alpha (((let { remainderLeft_ = (((((let { remainderLeft_ = heading; remainderRight_ = ((360 :: Double)) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_))) + ((360 :: Double)))); remainderRight_ = ((360 :: Double)) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
        jset (this).beta (pitch)
        jset (this).gamma (roll)
        jset (this).orientationAvailable (True)
    pure ()


keyboardOrientation :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
keyboardOrientation object_ a1 = jmethod object_ "keyboardOrientation" (\() -> (keyboardOrientation_impl (javaCast object_ :: GDInstructionState))) () a1

keyboardOrientation_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
keyboardOrientation_super object_ a1 = (keyboardOrientation_impl (javaCast object_ :: GDInstructionState)) a1

keyboardOrientation_impl :: GDInstructionState -> Int64 -> IO (())
keyboardOrientation_impl this !elapsed = do
    javaCatchReturn $ do
        when ((Prelude.not (jget (this).orientationListening)) || (jget (this).orientationFromDevice)) $ do
            javaReturn (())
        hoisted_N123872 <- (GDInstructionState.held this "E")
        hoisted_N123915 <- (GDInstructionState.held this "Q")
        spin <- jpure ((jint (((if hoisted_N123872 then 1 else 0)) - ((if hoisted_N123915 then 1 else 0)))))
        hoisted_N123994 <- (GDInstructionState.held this "Right")
        hoisted_N124037 <- (GDInstructionState.held this "Left")
        roll <- jpure ((jint (((if hoisted_N123994 then 1 else 0)) - ((if hoisted_N124037 then 1 else 0)))))
        hoisted_N124116 <- (GDInstructionState.held this "Down")
        hoisted_N124159 <- (GDInstructionState.held this "Up")
        pitch <- jpure ((jint (((if hoisted_N124116 then 1 else 0)) - ((if hoisted_N124159 then 1 else 0)))))
        when (((spin /= 0) || (roll /= 0)) || (pitch /= 0)) $ do
            jset (this).orientationAvailable (True)
        hoisted_N124362 <- jpure ((jget (this).alpha))
        jset (this).alpha (((let { remainderLeft_ = (((hoisted_N124362 + ((360 :: Double))) + (((Prelude.fromIntegral (((Prelude.fromIntegral spin)) * (jmin (100) (elapsed))))) * 0.12))); remainderRight_ = ((360 :: Double)) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
        jset (this).beta ((Prelude.fromIntegral (jint (20 * pitch))))
        jset (this).gamma ((Prelude.fromIntegral (jint (20 * roll))))
    pure ()


orientationAlpha :: (JavaObjectClass this_) => this_ -> IO (Double)
orientationAlpha object_ = jmethod object_ "orientationAlpha" (\() -> (orientationAlpha_impl (javaCast object_ :: GDInstructionState))) ()

orientationAlpha_super :: (JavaObjectClass this_) => this_ -> IO (Double)
orientationAlpha_super object_ = (orientationAlpha_impl (javaCast object_ :: GDInstructionState))

orientationAlpha_impl :: GDInstructionState -> IO (Double)
orientationAlpha_impl this = do
        jpure ((jget (this).alpha))


orientationBeta :: (JavaObjectClass this_) => this_ -> IO (Double)
orientationBeta object_ = jmethod object_ "orientationBeta" (\() -> (orientationBeta_impl (javaCast object_ :: GDInstructionState))) ()

orientationBeta_super :: (JavaObjectClass this_) => this_ -> IO (Double)
orientationBeta_super object_ = (orientationBeta_impl (javaCast object_ :: GDInstructionState))

orientationBeta_impl :: GDInstructionState -> IO (Double)
orientationBeta_impl this = do
        jpure ((jget (this).beta))


orientationGamma :: (JavaObjectClass this_) => this_ -> IO (Double)
orientationGamma object_ = jmethod object_ "orientationGamma" (\() -> (orientationGamma_impl (javaCast object_ :: GDInstructionState))) ()

orientationGamma_super :: (JavaObjectClass this_) => this_ -> IO (Double)
orientationGamma_super object_ = (orientationGamma_impl (javaCast object_ :: GDInstructionState))

orientationGamma_impl :: GDInstructionState -> IO (Double)
orientationGamma_impl this = do
        jpure ((jget (this).gamma))


objectTimer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (ObjectTimer.ObjectTimer)
objectTimer object_ a1 a2 = jmethod object_ "objectTimer" (\() -> (objectTimer_impl (javaCast object_ :: GDInstructionState))) () a1 a2

objectTimer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (ObjectTimer.ObjectTimer)
objectTimer_super object_ a1 a2 = (objectTimer_impl (javaCast object_ :: GDInstructionState)) a1 a2

objectTimer_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> IO (ObjectTimer.ObjectTimer)
objectTimer_impl this layer !name = do
        (WeakHashMap.containsKey ((jget (this).objectTimers)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N125389 <- jpure ((jget (layer).gdObject))
            hoisted_N125410 <- (HashMap.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).objectTimers)) (hoisted_N125389) (hoisted_N125410))
        hoisted_N125469 <- (WeakHashMap.get ((jget (this).objectTimers)) (jget (layer).gdObject))
        clocks <- jpure ((javaCast hoisted_N125469 :: HashMap.HashMap))
        (HashMap.containsKey clocks name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N125639 <- (ObjectTimer.new_1 (jget (this).sceneMillis))
            Control.Monad.void (HashMap.put clocks name (hoisted_N125639))
        hoisted_N125681 <- (HashMap.get clocks name)
        jpure ((javaCast hoisted_N125681 :: ObjectTimer.ObjectTimer))


resetObjectTimer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
resetObjectTimer object_ a1 a2 = jmethod object_ "resetObjectTimer" (\() -> (resetObjectTimer_impl (javaCast object_ :: GDInstructionState))) () a1 a2

resetObjectTimer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
resetObjectTimer_super object_ a1 a2 = (resetObjectTimer_impl (javaCast object_ :: GDInstructionState)) a1 a2

resetObjectTimer_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> IO (())
resetObjectTimer_impl this layer !name = do
        clock <- (GDInstructionState.objectTimer this layer name)
        jset (clock).start ((jget (this).sceneMillis))
        readIORef (clock).pausedAt >>= \javaGuardValue_ -> when (javaGuardValue_ >= ((0 :: Int64))) $ do
            jset (clock).pausedAt ((jget (clock).start))
        pure ()


pauseObjectTimer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
pauseObjectTimer object_ a1 a2 a3 = jmethod object_ "pauseObjectTimer" (\() -> (pauseObjectTimer_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

pauseObjectTimer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
pauseObjectTimer_super object_ a1 a2 a3 = (pauseObjectTimer_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

pauseObjectTimer_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
pauseObjectTimer_impl this layer !name !paused = do
        clock <- (GDInstructionState.objectTimer this layer name)
        if (paused && ((jget (clock).pausedAt) < ((0 :: Int64)))) then do
            jset (clock).pausedAt ((jget (this).sceneMillis))
        else when ((Prelude.not paused) && ((jget (clock).pausedAt) >= ((0 :: Int64)))) $ do
            jset (clock).start (((jget (clock).start) + ((jget (this).sceneMillis) - (jget (clock).pausedAt))))
            jset (clock).pausedAt ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        pure ()


hasObjectTimer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
hasObjectTimer object_ a1 a2 = jmethod object_ "hasObjectTimer" (\() -> (hasObjectTimer_impl (javaCast object_ :: GDInstructionState))) () a1 a2

hasObjectTimer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
hasObjectTimer_super object_ a1 a2 = (hasObjectTimer_impl (javaCast object_ :: GDInstructionState)) a1 a2

hasObjectTimer_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
hasObjectTimer_impl this layer !name = do
        hoisted_N126569 <- jpure ((jget (layer).gdObject))
        hoisted_N126543 <- (WeakHashMap.containsKey ((jget (this).objectTimers)) (hoisted_N126569))
        jpure ((hoisted_N126543 && (jio (HashMap.containsKey (((javaCast (jio (WeakHashMap.get ((jget (this).objectTimers)) (jget (layer).gdObject))) :: HashMap.HashMap))) name))))


objectTimerPaused :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
objectTimerPaused object_ a1 a2 = jmethod object_ "objectTimerPaused" (\() -> (objectTimerPaused_impl (javaCast object_ :: GDInstructionState))) () a1 a2

objectTimerPaused_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
objectTimerPaused_super object_ a1 a2 = (objectTimerPaused_impl (javaCast object_ :: GDInstructionState)) a1 a2

objectTimerPaused_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
objectTimerPaused_impl this layer !name = do
        hoisted_N126760 <- (GDInstructionState.hasObjectTimer this layer name)
        jpure ((hoisted_N126760 && ((jget (((javaCast (jio (HashMap.get (((javaCast (jio (WeakHashMap.get ((jget (this).objectTimers)) (jget (layer).gdObject))) :: HashMap.HashMap))) name)) :: ObjectTimer.ObjectTimer))).pausedAt) >= ((0 :: Int64)))))


objectTimerReached :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (Bool)
objectTimerReached object_ a1 a2 a3 = jmethod object_ "objectTimerReached" (\() -> (objectTimerReached_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

objectTimerReached_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (Bool)
objectTimerReached_super object_ a1 a2 a3 = (objectTimerReached_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

objectTimerReached_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> Double -> IO (Bool)
objectTimerReached_impl this layer !name !seconds = do
    javaCatchReturn $ do
        (GDInstructionState.hasObjectTimer this layer name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (GDInstructionState.resetObjectTimer this layer name)
            javaReturn (False :: Bool)
        hoisted_N127107 <- (GDInstructionState.objectSeconds this layer name)
        jpure ((hoisted_N127107 >= seconds))


readObjectTimer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Double)
readObjectTimer object_ a1 a2 = jmethod object_ "readObjectTimer" (\() -> (readObjectTimer_impl (javaCast object_ :: GDInstructionState))) () a1 a2

readObjectTimer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Double)
readObjectTimer_super object_ a1 a2 = (readObjectTimer_impl (javaCast object_ :: GDInstructionState)) a1 a2

readObjectTimer_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> IO (Double)
readObjectTimer_impl this layer !name = do
        hoisted_N127252 <- (GDInstructionState.hasObjectTimer this layer name)
        jpure ((if hoisted_N127252 then (jio (GDInstructionState.objectSeconds this layer name)) else (0 :: Double)))


removeObjectTimer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
removeObjectTimer object_ a1 a2 = jmethod object_ "removeObjectTimer" (\() -> (removeObjectTimer_impl (javaCast object_ :: GDInstructionState))) () a1 a2

removeObjectTimer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
removeObjectTimer_super object_ a1 a2 = (removeObjectTimer_impl (javaCast object_ :: GDInstructionState)) a1 a2

removeObjectTimer_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> IO (())
removeObjectTimer_impl this layer !name = do
        (WeakHashMap.containsKey ((jget (this).objectTimers)) (jget (layer).gdObject)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N127481 <- (WeakHashMap.get ((jget (this).objectTimers)) (jget (layer).gdObject))
            Control.Monad.void (HashMap.remove (((javaCast hoisted_N127481 :: HashMap.HashMap))) name)
        pure ()


objectSeconds :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Double)
objectSeconds object_ a1 a2 = jmethod object_ "objectSeconds" (\() -> (objectSeconds_impl (javaCast object_ :: GDInstructionState))) () a1 a2

objectSeconds_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Double)
objectSeconds_super object_ a1 a2 = (objectSeconds_impl (javaCast object_ :: GDInstructionState)) a1 a2

objectSeconds_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> IO (Double)
objectSeconds_impl this layer !name = do
        hoisted_N127635 <- (ObjectTimer.elapsed ((jio (GDInstructionState.objectTimer this layer name))) (jget (this).sceneMillis))
        jpure ((((Prelude.fromIntegral hoisted_N127635)) * 0.001))


sceneTime :: (JavaObjectClass this_) => this_ -> IO (Int64)
sceneTime object_ = jmethod object_ "sceneTime" (\() -> (sceneTime_impl (javaCast object_ :: GDInstructionState))) ()

sceneTime_super :: (JavaObjectClass this_) => this_ -> IO (Int64)
sceneTime_super object_ = (sceneTime_impl (javaCast object_ :: GDInstructionState))

sceneTime_impl :: GDInstructionState -> IO (Int64)
sceneTime_impl this = do
        jpure ((jget (this).sceneMillis))


cursorMoving :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Bool)
cursorMoving object_ a1 a2 = jmethod object_ "cursorMoving" (\() -> (cursorMoving_impl (javaCast object_ :: GDInstructionState))) () a1 a2

cursorMoving_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Bool)
cursorMoving_super object_ a1 a2 = (cursorMoving_impl (javaCast object_ :: GDInstructionState)) a1 a2

cursorMoving_impl :: GDInstructionState -> Int -> Int -> IO (Bool)
cursorMoving_impl this !x !y = do
        readIORef (this).cursorSampleFrame >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget (this).frameIndexField)) $ do
            jset (this).cursorSampleFrame ((jget (this).frameIndexField))
            jset (this).movedCursor ((((jget (this).cursorX) /= x) || ((jget (this).cursorY) /= y)))
            jset (this).cursorX (x)
            jset (this).cursorY (y)
            readIORef (this).movedCursor >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jset (this).lastCursorMotion ((jget (this).sceneMillis))
        jpure ((jget (this).movedCursor))


cursorStill :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> IO (Bool)
cursorStill object_ a1 a2 a3 = jmethod object_ "cursorStill" (\() -> (cursorStill_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

cursorStill_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> IO (Bool)
cursorStill_super object_ a1 a2 a3 = (cursorStill_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

cursorStill_impl :: GDInstructionState -> Int -> Int -> Double -> IO (Bool)
cursorStill_impl this !x !y !seconds = do
        hoisted_N128419 <- (GDInstructionState.cursorMoving this x y)
        jpure (((Prelude.not hoisted_N128419) && (((Prelude.fromIntegral ((jget (this).sceneMillis) - (jget (this).lastCursorMotion)))) >= (seconds * ((1000 :: Double))))))


-- Java overloads of afterSeconds: calls the overload for the types of the arguments
afterSeconds :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Double -> o2 -> IO (())
afterSeconds this a1 a2
    | joverloadExact a2 (javaNull :: Runnable.Runnable) = afterSeconds_overload1 this a1 (javaCast a2 :: Runnable.Runnable)
    | joverloadExact a2 (javaNull :: GDNode.GDNode) = afterSeconds_overload2 this a1 (javaCast a2 :: GDNode.GDNode)
    | joverloadMatches a2 (javaNull :: Runnable.Runnable) = afterSeconds_overload1 this a1 (javaCast a2 :: Runnable.Runnable)
    | joverloadMatches a2 (javaNull :: GDNode.GDNode) = afterSeconds_overload2 this a1 (javaCast a2 :: GDNode.GDNode)
    | otherwise = afterSeconds_overload2 this a1 (javaCast a2 :: GDNode.GDNode)

afterSeconds_overload1 :: (JavaObjectClass this_) => this_ -> Double -> Runnable.Runnable -> IO (())
afterSeconds_overload1 object_ a1 a2 = jmethod object_ "afterSeconds_overload1" (\() -> (afterSeconds_overload1_impl (javaCast object_ :: GDInstructionState))) () a1 a2

afterSeconds_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> Runnable.Runnable -> IO (())
afterSeconds_overload1_super object_ a1 a2 = (afterSeconds_overload1_impl (javaCast object_ :: GDInstructionState)) a1 a2

afterSeconds_overload1_impl :: GDInstructionState -> Double -> Runnable.Runnable -> IO (())
afterSeconds_overload1_impl this !seconds action = do
        hoisted_N128942 <- jpure ((jget (this).sceneMillis))
        hoisted_N128923 <- (DeferredCall.new_2 (hoisted_N128942 + (jmax (0) (jroundd (seconds * ((1000 :: Double)))))) action)
        Control.Monad.void (ArrayList.add ((jget (this).deferred)) (hoisted_N128923))
        pure ()


afterSeconds_overload2 :: (JavaObjectClass this_) => this_ -> Double -> GDNode.GDNode -> IO (())
afterSeconds_overload2 object_ a1 a2 = jmethod object_ "afterSeconds_overload2" (\() -> (afterSeconds_overload2_impl (javaCast object_ :: GDInstructionState))) () a1 a2

afterSeconds_overload2_super :: (JavaObjectClass this_) => this_ -> Double -> GDNode.GDNode -> IO (())
afterSeconds_overload2_super object_ a1 a2 = (afterSeconds_overload2_impl (javaCast object_ :: GDInstructionState)) a1 a2

afterSeconds_overload2_impl :: GDInstructionState -> Double -> GDNode.GDNode -> IO (())
afterSeconds_overload2_impl this !seconds action = do
        Control.Monad.void (GDInstructionState.afterSeconds this (seconds) (jio (jnewInterfaceObject Runnable.registerInterface_ Runnable.fromHeader_ >>= anonymousGDInstructionState0_ this action)))
        pure ()


resumeDueCalls :: (JavaObjectClass this_) => this_ -> IO (())
resumeDueCalls object_ = jmethod object_ "resumeDueCalls" (\() -> (resumeDueCalls_impl (javaCast object_ :: GDInstructionState))) ()

resumeDueCalls_super :: (JavaObjectClass this_) => this_ -> IO (())
resumeDueCalls_super object_ = (resumeDueCalls_impl (javaCast object_ :: GDInstructionState))

resumeDueCalls_impl :: GDInstructionState -> IO (())
resumeDueCalls_impl this = do
    javaCatchReturn $ do
        ready <- newIORef =<< jpure (javaNull)
        jsynchronized (this) $ do -- synchronized
            (ArrayList.isEmpty ((jget (this).deferred))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (())
            assignedValue <- (ArrayList.new_)
            jset ready (assignedValue)
            i <- newIORef =<< jpure (0 :: Int)
            fix $ \loop -> pure () >>= \() -> when ((jget i) < (jio (ArrayList.size ((jget (this).deferred))))) $ javaIteration (do { loop }) $ do
                readIORef (((javaCast (jio (ArrayList.get ((jget (this).deferred)) (jget i))) :: DeferredCall.DeferredCall))).due >>= \javaGuardValue_ -> if (javaGuardValue_ <= (jget (this).sceneMillis)) then do
                    hoisted_N129667 <- (ArrayList.remove ((jget (this).deferred)) (jget i))
                    Control.Monad.void (ArrayList.add ((jget ready)) (javaCast hoisted_N129667 :: DeferredCall.DeferredCall))
                else do
                    jset i (jint ((jget i) + 1))
        jpure ((jget ready)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: DeferredCall.DeferredCall) >>= \call -> javaIteration (pure ()) $ do
            Control.Monad.void (Runnable.run ((jget ((jget call)).action)))
    pure ()


removeTimer :: (JavaObjectClass this_) => this_ -> String -> IO (())
removeTimer object_ a1 = jmethod object_ "removeTimer" (\() -> (removeTimer_impl (javaCast object_ :: GDInstructionState))) () a1

removeTimer_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
removeTimer_super object_ a1 = (removeTimer_impl (javaCast object_ :: GDInstructionState)) a1

removeTimer_impl :: GDInstructionState -> String -> IO (())
removeTimer_impl this !timer = do
        Control.Monad.void (HashMap.remove ((jget (this).timerStarts)) timer)
        Control.Monad.void (HashMap.remove ((jget (this).pausedTimers)) timer)
        pure ()


timerPaused :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
timerPaused object_ a1 = jmethod object_ "timerPaused" (\() -> (timerPaused_impl (javaCast object_ :: GDInstructionState))) () a1

timerPaused_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
timerPaused_super object_ a1 = (timerPaused_impl (javaCast object_ :: GDInstructionState)) a1

timerPaused_impl :: GDInstructionState -> String -> IO (Bool)
timerPaused_impl this !timer = do
        (HashMap.containsKey ((jget (this).pausedTimers)) timer)


pauseTimer :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
pauseTimer object_ a1 a2 = jmethod object_ "pauseTimer" (\() -> (pauseTimer_impl (javaCast object_ :: GDInstructionState))) () a1 a2

pauseTimer_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
pauseTimer_super object_ a1 a2 = (pauseTimer_impl (javaCast object_ :: GDInstructionState)) a1 a2

pauseTimer_impl :: GDInstructionState -> String -> Bool -> IO (())
pauseTimer_impl this !timer !paused = do
        if paused then do
            Control.Monad.void (HashMap.putIfAbsent ((jget (this).pausedTimers)) timer (Prelude.fromIntegral (jget (this).sceneMillis) :: Int64))
        else (HashMap.containsKey ((jget (this).pausedTimers)) timer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N130346 <- jpure ((jget (this).sceneMillis))
            hoisted_N130371 <- (HashMap.remove ((jget (this).pausedTimers)) timer)
            duration <- jpure ((hoisted_N130346 - ((javaCast hoisted_N130371 :: Int64))))
            hoisted_N130495 <- (HashMap.getOrDefault ((jget (this).timerStarts)) timer (Prelude.fromIntegral (0) :: Int64))
            Control.Monad.void (HashMap.put ((jget (this).timerStarts)) timer (Prelude.fromIntegral (((javaCast hoisted_N130495 :: Int64)) + duration) :: Int64))
        pure ()


resetTimer :: (JavaObjectClass this_) => this_ -> String -> IO (())
resetTimer object_ a1 = jmethod object_ "resetTimer" (\() -> (resetTimer_impl (javaCast object_ :: GDInstructionState))) () a1

resetTimer_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
resetTimer_super object_ a1 = (resetTimer_impl (javaCast object_ :: GDInstructionState)) a1

resetTimer_impl :: GDInstructionState -> String -> IO (())
resetTimer_impl this !timer = do
        Control.Monad.void (HashMap.remove ((jget (this).pausedTimers)) timer)
        Control.Monad.void (HashMap.put ((jget (this).timerStarts)) timer (Prelude.fromIntegral (jget (this).sceneMillis) :: Int64))
        pure ()


repeatEvery :: (JavaObjectClass this_) => this_ -> String -> Double -> IO (Bool)
repeatEvery object_ a1 a2 = jmethod object_ "repeatEvery" (\() -> (repeatEvery_impl (javaCast object_ :: GDInstructionState))) () a1 a2

repeatEvery_super :: (JavaObjectClass this_) => this_ -> String -> Double -> IO (Bool)
repeatEvery_super object_ a1 a2 = (repeatEvery_impl (javaCast object_ :: GDInstructionState)) a1 a2

repeatEvery_impl :: GDInstructionState -> String -> Double -> IO (Bool)
repeatEvery_impl this !timer !interval = do
    javaCatchReturn $ do
        Control.Monad.void (HashMap.putIfAbsent ((jget (this).timerStarts)) timer (Prelude.fromIntegral (jget (this).sceneMillis) :: Int64))
        (GDInstructionState.timerSeconds this timer) >>= \javaGuardValue_ -> when (javaGuardValue_ < interval) $ do
            javaReturn (False :: Bool)
        Control.Monad.void (GDInstructionState.resetTimer this timer)
        jpure (True)


timerSeconds :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
timerSeconds object_ a1 = jmethod object_ "timerSeconds" (\() -> (timerSeconds_impl (javaCast object_ :: GDInstructionState))) () a1

timerSeconds_super :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
timerSeconds_super object_ a1 = (timerSeconds_impl (javaCast object_ :: GDInstructionState)) a1

timerSeconds_impl :: GDInstructionState -> String -> IO (Double)
timerSeconds_impl this !timer = do
        hoisted_N131196 <- jpure ((jget (this).sceneMillis))
        hoisted_N131148 <- (HashMap.getOrDefault ((jget (this).pausedTimers)) timer (Prelude.fromIntegral hoisted_N131196 :: Int64))
        hoisted_N131228 <- (HashMap.getOrDefault ((jget (this).timerStarts)) timer (Prelude.fromIntegral (0) :: Int64))
        jpure ((((Prelude.fromIntegral ((((javaCast hoisted_N131148 :: Int64)) - ((javaCast hoisted_N131228 :: Int64)))))) * 0.001))


recordFrame :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
recordFrame object_ a1 = jmethod object_ "recordFrame" (\() -> (recordFrame_impl (javaCast object_ :: GDInstructionState))) () a1

recordFrame_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
recordFrame_super object_ a1 = (recordFrame_impl (javaCast object_ :: GDInstructionState)) a1

recordFrame_impl :: GDInstructionState -> Int64 -> IO (())
recordFrame_impl this !now = do
        when ((Prelude.not (jio (ArrayDeque.isEmpty ((jget (this).frameTimes))))) && (now < ((javaCast (jio (ArrayDeque.getLast ((jget (this).frameTimes)))) :: Int64)))) $ do
            Control.Monad.void (ArrayDeque.clear ((jget (this).frameTimes)))
        hoisted_N131760 <- (ArrayDeque.isEmpty ((jget (this).frameTimes)))
        duration <- jpure ((if hoisted_N131760 then (0 :: Int64) else (now - ((javaCast (jio (ArrayDeque.getFirst ((jget (this).frameTimes)))) :: Int64)))))
        when (duration > ((0 :: Int64))) $ do
            hoisted_N131936 <- (ArrayDeque.size ((jget (this).frameTimes)))
            jset (this).framesPerSecond (((((Prelude.fromIntegral hoisted_N131936)) * 1000.0) / ((Prelude.fromIntegral duration))))
        fix $ \loop -> pure () >>= \() -> when ((Prelude.not (jio (ArrayDeque.isEmpty ((jget (this).frameTimes))))) && (((javaCast (jio (ArrayDeque.getFirst ((jget (this).frameTimes)))) :: Int64)) < (now - ((1000 :: Int64))))) $ javaIteration (loop) $ do
            Control.Monad.void (ArrayDeque.removeFirst ((jget (this).frameTimes)))
        Control.Monad.void (ArrayDeque.addLast ((jget (this).frameTimes)) (Prelude.fromIntegral now :: Int64))
        pure ()


frameRate :: (JavaObjectClass this_) => this_ -> IO (Double)
frameRate object_ = jmethod object_ "frameRate" (\() -> (frameRate_impl (javaCast object_ :: GDInstructionState))) ()

frameRate_super :: (JavaObjectClass this_) => this_ -> IO (Double)
frameRate_super object_ = (frameRate_impl (javaCast object_ :: GDInstructionState))

frameRate_impl :: GDInstructionState -> IO (Double)
frameRate_impl this = do
        jpure ((jget (this).framesPerSecond))


-- throws Exception
showFrameRate :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> Int -> IO (())
showFrameRate object_ a1 a2 a3 = jmethod object_ "showFrameRate" (\() -> (showFrameRate_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

showFrameRate_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> Int -> IO (())
showFrameRate_super object_ a1 a2 a3 = (showFrameRate_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

showFrameRate_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> String -> Int -> IO (())
showFrameRate_impl this labels !prefix !decimals = do
        factor <- jpure ((((10 :: Double)) ** ((Prelude.fromIntegral (jmax (0) (decimals))))))
        rounded <- jpure ((((Prelude.fromIntegral (jroundd ((jget (this).framesPerSecond) * factor)))) / factor))
        value <- newIORef =<< jpure ((if (decimals <= 0) then (javaToString (jd2l rounded)) else (javaToString rounded)))
        when ((decimals > 0) && ((jstringIndexOf (jget value) '.' 0) >= 0)) $ do
            fix $ \loop -> pure () >>= \() -> when ((jint ((jint ((Prelude.length (jget value)) - (jstringIndexOf (jget value) '.' 0))) - 1)) < decimals) $ javaIteration (loop) $ do
                jset value ((jconcatStrings [((jget value)), (javaToString "0")]))
        text <- jpure ((jconcatStrings [(prefix), ((jget value))]))
        forM_ [0 .. (jio (BasicArrayList.size labels)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N132888 <- (BasicArrayList.get labels i)
            label <- jpure ((javaCast hoisted_N132888 :: GDGameLayer.GDGameLayer))
            when (Prelude.not (text == (jio (GDGameLayer.text label)))) $ do
                Control.Monad.void (GDGameLayer.setText label text)
        pure ()


frameIndex :: (JavaObjectClass this_) => this_ -> IO (Int64)
frameIndex object_ = jmethod object_ "frameIndex" (\() -> (frameIndex_impl (javaCast object_ :: GDInstructionState))) ()

frameIndex_super :: (JavaObjectClass this_) => this_ -> IO (Int64)
frameIndex_super object_ = (frameIndex_impl (javaCast object_ :: GDInstructionState))

frameIndex_impl :: GDInstructionState -> IO (Int64)
frameIndex_impl this = do
        jpure ((jget (this).frameIndexField))


beginFrame_j1 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
beginFrame_j1 object_ a1 = jmethod object_ "beginFrame" (\() -> (beginFrame_j1_impl (javaCast object_ :: GDInstructionState))) () a1

beginFrame_j1_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
beginFrame_j1_super object_ a1 = (beginFrame_j1_impl (javaCast object_ :: GDInstructionState)) a1

beginFrame_j1_impl :: GDInstructionState -> Int64 -> IO (Int64)
beginFrame_j1_impl this !elapsed = do
        (GDInstructionState.beginFrame_j2 this (elapsed) 0)


beginFrame_j2 :: (JavaObjectClass this_) => this_ -> Int64 -> Int -> IO (Int64)
beginFrame_j2 object_ a1 a2 = jmethod object_ "beginFrame_2" (\() -> (beginFrame_j2_impl (javaCast object_ :: GDInstructionState))) () a1 a2

beginFrame_j2_super :: (JavaObjectClass this_) => this_ -> Int64 -> Int -> IO (Int64)
beginFrame_j2_super object_ a1 a2 = (beginFrame_j2_impl (javaCast object_ :: GDInstructionState)) a1 a2

beginFrame_j2_impl :: GDInstructionState -> Int64 -> Int -> IO (Int64)
beginFrame_j2_impl this !elapsed !minimumFPS = do
        jset (this).frameIndexField ((jget (this).frameIndexField) + 1)
        jset (this).dialogueDelta ((((Prelude.fromIntegral (jmax (0 :: Int64) (jmin (elapsed) (100 :: Int64))))) / 1000.0))
        jpure ((jget (this).viewControls)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \control -> javaIteration (pure ()) $ do
            Control.Monad.void (GDViewControl.beginFrame ((jget ((jget control)).viewControl)))
        jset (this).sampled (False)
        Control.Monad.void (HashMap.clear ((jget (this).layerDeltas)))
        bounded <- jpure ((if (minimumFPS > 0) then (jmin (Prelude.fromIntegral elapsed) (1000.0 / ((Prelude.fromIntegral minimumFPS)))) else (Prelude.fromIntegral elapsed)))
        scaled <- jpure (((bounded * (jget (this).timeScale)) + (jget (this).sceneRemainder)))
        delta <- jpure ((jd2l scaled))
        jset (this).sceneRemainder ((scaled - ((Prelude.fromIntegral delta))))
        jset (this).sceneMillis (((jget (this).sceneMillis) + delta))
        Control.Monad.void (GDDeviceVibration.advance_j1 ((jget (this).vibration)) (elapsed))
        Control.Monad.void (OrientationSource.update ((jget GDInstructionState.orientationSource)) this (jget (this).orientationListening))
        Control.Monad.void (GDInstructionState.keyboardOrientation this (elapsed))
        jpure (delta)

-- The Java overloads of beginFrame by their parameter count
class JArity_GDInstructionState_beginFrame f_ where
    beginFrame :: f_
instance (JavaObjectClass this_, a1 ~ (Int64), r_ ~ (Int64)) => JArity_GDInstructionState_beginFrame (this_ -> a1 -> IO r_) where
    beginFrame = beginFrame_j1
instance (JavaObjectClass this_, a1 ~ (Int64), a2 ~ (Int), r_ ~ (Int64)) => JArity_GDInstructionState_beginFrame (this_ -> a1 -> a2 -> IO r_) where
    beginFrame = beginFrame_j2


layerDelta :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (Int64)
layerDelta object_ a1 a2 = jmethod object_ "layerDelta" (\() -> (layerDelta_impl (javaCast object_ :: GDInstructionState))) () a1 a2

layerDelta_super :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (Int64)
layerDelta_super object_ a1 a2 = (layerDelta_impl (javaCast object_ :: GDInstructionState)) a1 a2

layerDelta_impl :: GDInstructionState -> String -> Int64 -> IO (Int64)
layerDelta_impl this !layer !elapsed = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).layerTimeScale)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (elapsed :: Int64)
        (HashMap.containsKey ((jget (this).layerDeltas)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N134414 <- (HashMap.get ((jget (this).layerTimeScale)) layer)
            hoisted_N134469 <- (HashMap.getOrDefault ((jget (this).layerRemainders)) layer (Prelude.realToFrac (0.0) :: Double))
            scaled <- jpure (((((Prelude.fromIntegral elapsed)) * ((javaCast hoisted_N134414 :: Double))) + ((javaCast hoisted_N134469 :: Double))))
            delta <- jpure ((jd2l scaled))
            Control.Monad.void (HashMap.put ((jget (this).layerRemainders)) layer (Prelude.realToFrac (scaled - ((Prelude.fromIntegral delta))) :: Double))
            Control.Monad.void (HashMap.put ((jget (this).layerDeltas)) layer (Prelude.fromIntegral delta :: Int64))
        hoisted_N134756 <- (HashMap.get ((jget (this).layerDeltas)) layer)
        jpure (((javaCast hoisted_N134756 :: Int64)))


open :: (JavaObjectClass this_) => this_ -> IO (())
open object_ = jmethod object_ "open" (\() -> (open_impl (javaCast object_ :: GDInstructionState))) ()

open_super :: (JavaObjectClass this_) => this_ -> IO (())
open_super object_ = (open_impl (javaCast object_ :: GDInstructionState))

open_impl :: GDInstructionState -> IO (())
open_impl this = do
        Control.Monad.void (GDPointer.watchButtons ((jio (GDPointer.getInstance))))
        jset (this).sceneStarted ((Prelude.not (jget (this).opened)))
        jset (this).resumed ((jget (this).opened))
        jset (this).opened (True)
        pure ()


flash :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> Double -> IO (GDFlash.GDFlash)
flash object_ a1 a2 a3 a4 = jmethod object_ "flash" (\() -> (flash_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4

flash_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> Double -> IO (GDFlash.GDFlash)
flash_super object_ a1 a2 a3 a4 = (flash_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4

flash_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> String -> Double -> IO (GDFlash.GDFlash)
flash_impl this layer !behavior !kind !period = do
        (WeakHashMap.containsKey ((jget (this).flashes)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N135606 <- (HashMap.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).flashes)) layer (hoisted_N135606))
        hoisted_N135648 <- (WeakHashMap.get ((jget (this).flashes)) layer)
        group <- jpure ((javaCast hoisted_N135648 :: HashMap.HashMap))
        (HashMap.containsKey group behavior) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N135808 <- (GDFlash.new_2 kind (period))
            Control.Monad.void (HashMap.put group behavior (hoisted_N135808))
        hoisted_N135860 <- (HashMap.get group behavior)
        jpure ((javaCast hoisted_N135860 :: GDFlash.GDFlash))


-- throws Exception
updateFlash :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> Double -> Int64 -> IO (())
updateFlash object_ a1 a2 a3 a4 a5 = jmethod object_ "updateFlash" (\() -> (updateFlash_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

updateFlash_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> Double -> Int64 -> IO (())
updateFlash_super object_ a1 a2 a3 a4 a5 = (updateFlash_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

updateFlash_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> String -> Double -> Int64 -> IO (())
updateFlash_impl this layer !behavior !kind !period !delta = do
        Control.Monad.void (GDFlash.step ((jio (GDInstructionState.flash this layer behavior kind (period)))) layer this delta)
        pure ()


-- throws Exception
childKeys :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> IO (JavaArray (String))
childKeys object_ a1 a2 = jmethod object_ "childKeys" (\() -> (childKeys_impl (javaCast object_ :: GDInstructionState))) () a1 a2

childKeys_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> IO (JavaArray (String))
childKeys_super object_ a1 a2 = (childKeys_impl (javaCast object_ :: GDInstructionState)) a1 a2

childKeys_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> String -> IO (JavaArray (String))
childKeys_impl this scene !path = do
        (GDInstructionVariables.childKeys ((jget (this).variables)) scene path)


-- throws Exception
bindNestedChild :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> String -> String -> String -> IO (Bool)
bindNestedChild object_ a1 a2 a3 a4 a5 = jmethod object_ "bindNestedChild" (\() -> (bindNestedChild_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

bindNestedChild_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> String -> String -> String -> IO (Bool)
bindNestedChild_super object_ a1 a2 a3 a4 a5 = (bindNestedChild_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

bindNestedChild_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> String -> String -> String -> String -> IO (Bool)
bindNestedChild_impl this scene !path !key !keyVariable !valueVariable = do
        hoisted_N136447 <- (GDInstructionVariables.get ((jget (this).variables)) scene path)
        (GDInstructionState.bindChild this scene (hoisted_N136447) key keyVariable valueVariable)


-- throws Exception
structureKeys :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> JavaArray (String) -> IO (JavaArray (String))
structureKeys object_ a1 a2 = jmethod object_ "structureKeys" (\() -> (structureKeys_impl (javaCast object_ :: GDInstructionState))) () (jtoObject a1) a2

structureKeys_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> JavaArray (String) -> IO (JavaArray (String))
structureKeys_super object_ a1 a2 = (structureKeys_impl (javaCast object_ :: GDInstructionState)) (jtoObject a1) a2

structureKeys_impl :: GDInstructionState -> JavaObject -> JavaArray (String) -> IO (JavaArray (String))
structureKeys_impl this structureObject_ declared = do
        let structure = jtoObject structureObject_
        (GDInstructionVariables.structureKeys ((jget (this).variables)) structure declared)


-- throws Exception
childCount :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> IO (Int)
childCount object_ a1 a2 = jmethod object_ "childCount" (\() -> (childCount_impl (javaCast object_ :: GDInstructionState))) () a1 a2

childCount_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> IO (Int)
childCount_super object_ a1 a2 = (childCount_impl (javaCast object_ :: GDInstructionState)) a1 a2

childCount_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> String -> IO (Int)
childCount_impl this scene !name = do
        (GDInstructionVariables.count ((jget (this).variables)) scene name)


-- throws Exception
bindArrayChild :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> Int -> String -> String -> IO (Bool)
bindArrayChild object_ a1 a2 a3 a4 a5 = jmethod object_ "bindArrayChild" (\() -> (bindArrayChild_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

bindArrayChild_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> Int -> String -> String -> IO (Bool)
bindArrayChild_super object_ a1 a2 a3 a4 a5 = (bindArrayChild_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

bindArrayChild_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> String -> Int -> String -> String -> IO (Bool)
bindArrayChild_impl this scene !name !index !keyVariable !valueVariable = do
    javaCatchReturn $ do
        children <- (GDInstructionVariables.get ((jget (this).variables)) scene name)
        key <- jpure ((javaToString index))
        (GDInstructionVariables.has ((jget (this).variables)) children key) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        when (Prelude.not (Prelude.null keyVariable)) $ do
            Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) scene keyVariable (index))
        when (Prelude.not (Prelude.null valueVariable)) $ do
            hoisted_N137393 <- (GDInstructionVariables.get ((jget (this).variables)) children key)
            Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) scene valueVariable (hoisted_N137393))
        jpure (True)


-- throws Exception
bindChild :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GDSceneGlobals.GDSceneGlobals -> o2 -> String -> String -> String -> IO (Bool)
bindChild object_ a1 a2 a3 a4 a5 = jmethod object_ "bindChild" (\() -> (bindChild_impl (javaCast object_ :: GDInstructionState))) () a1 (jtoObject a2) a3 a4 a5

bindChild_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GDSceneGlobals.GDSceneGlobals -> o2 -> String -> String -> String -> IO (Bool)
bindChild_super object_ a1 a2 a3 a4 a5 = (bindChild_impl (javaCast object_ :: GDInstructionState)) a1 (jtoObject a2) a3 a4 a5

bindChild_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> JavaObject -> String -> String -> String -> IO (Bool)
bindChild_impl this scene structureObject_ !key !keyVariable !valueVariable = do
    let structure = jtoObject structureObject_
    javaCatchReturn $ do
        (GDInstructionVariables.has ((jget (this).variables)) structure key) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) scene keyVariable key)
        hoisted_N137796 <- (GDInstructionVariables.get ((jget (this).variables)) structure key)
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) scene valueVariable (hoisted_N137796))
        jpure (True)


hasPhysics :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasPhysics object_ = jmethod object_ "hasPhysics" (\() -> (hasPhysics_impl (javaCast object_ :: GDInstructionState))) ()

hasPhysics_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasPhysics_super object_ = (hasPhysics_impl (javaCast object_ :: GDInstructionState))

hasPhysics_impl :: GDInstructionState -> IO (Bool)
hasPhysics_impl this = do
        hoisted_N138193 <- (ArrayList.isEmpty ((jget (this).worlds)))
        jpure ((Prelude.not hoisted_N138193))


jointConnector :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDJointConnector.GDJointConnector)
jointConnector object_ a1 = jmethod object_ "jointConnector" (\() -> (jointConnector_impl (javaCast object_ :: GDInstructionState))) () a1

jointConnector_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDJointConnector.GDJointConnector)
jointConnector_super object_ a1 = (jointConnector_impl (javaCast object_ :: GDInstructionState)) a1

jointConnector_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (GDJointConnector.GDJointConnector)
jointConnector_impl this marker = do
        (WeakHashMap.containsKey ((jget (this).jointConnectors)) marker) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N138456 <- (GDJointConnector.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).jointConnectors)) marker (hoisted_N138456))
        hoisted_N138481 <- (WeakHashMap.get ((jget (this).jointConnectors)) marker)
        jpure ((javaCast hoisted_N138481 :: GDJointConnector.GDJointConnector))


-- throws Exception
placeExternalLayout :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> GDNode.GDNode -> String -> String -> IO (())
placeExternalLayout object_ a1 a2 a3 a4 a5 = jmethod object_ "placeExternalLayout" (\() -> (placeExternalLayout_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

placeExternalLayout_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> GDNode.GDNode -> String -> String -> IO (())
placeExternalLayout_super object_ a1 a2 a3 a4 a5 = (placeExternalLayout_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

placeExternalLayout_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> GDNode.GDNode -> String -> String -> IO (())
placeExternalLayout_impl this scene game layout !x !y = do
        priorX <- jpure ((jget (this).externalX))
        priorY <- jpure ((jget (this).externalY))
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            jset (this).externalX (priorX)
            jset (this).externalY (priorY)
            ) $ do
            hoisted_N138801 <- (GDInstructionState.readDecimal this scene game x)
            jset (this).externalX ((jint (Prelude.fromIntegral (jroundd (hoisted_N138801)))))
            hoisted_N138902 <- (GDInstructionState.readDecimal this scene game y)
            jset (this).externalY ((jint (Prelude.fromIntegral (jroundd (hoisted_N138902)))))
            Control.Monad.void (GDNode.process layout)
        pure ()


offsetExternalObject :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (())
offsetExternalObject object_ a1 = jmethod object_ "offsetExternalObject" (\() -> (offsetExternalObject_impl (javaCast object_ :: GDInstructionState))) () a1

offsetExternalObject_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (())
offsetExternalObject_super object_ a1 = (offsetExternalObject_impl (javaCast object_ :: GDInstructionState)) a1

offsetExternalObject_impl :: GDInstructionState -> GDObject.GDObject -> IO (())
offsetExternalObject_impl this anyType = do
        hoisted_N139171 <- (GDObject.x anyType)
        Control.Monad.void (GDObject.setX anyType (jint (hoisted_N139171 + (jget (this).externalX))))
        hoisted_N139236 <- (GDObject.y anyType)
        Control.Monad.void (GDObject.setY anyType (jint (hoisted_N139236 + (jget (this).externalY))))
        pure ()


physics :: (JavaObjectClass this_) => this_ -> IO (GDPhysicsWorld.GDPhysicsWorld)
physics object_ = jmethod object_ "physics" (\() -> (physics_impl (javaCast object_ :: GDInstructionState))) ()

physics_super :: (JavaObjectClass this_) => this_ -> IO (GDPhysicsWorld.GDPhysicsWorld)
physics_super object_ = (physics_impl (javaCast object_ :: GDInstructionState))

physics_impl :: GDInstructionState -> IO (GDPhysicsWorld.GDPhysicsWorld)
physics_impl this = do
        (ArrayList.isEmpty ((jget (this).worlds))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N139389 <- (GDPhysicsWorld.new_)
            Control.Monad.void (ArrayList.add ((jget (this).worlds)) (hoisted_N139389))
        hoisted_N139414 <- (ArrayList.get ((jget (this).worlds)) 0)
        jpure ((javaCast hoisted_N139414 :: GDPhysicsWorld.GDPhysicsWorld))


physicsCoordinate :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GPoint.GPoint -> Bool -> IO (Double)
physicsCoordinate object_ a1 a2 a3 = jmethod object_ "physicsCoordinate" (\() -> (physicsCoordinate_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

physicsCoordinate_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GPoint.GPoint -> Bool -> IO (Double)
physicsCoordinate_super object_ a1 a2 a3 = (physicsCoordinate_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

physicsCoordinate_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> GPoint.GPoint -> Bool -> IO (Double)
physicsCoordinate_impl this layer point !horizontal = do
    javaCatchReturn $ do
        pixel <- jpure ((if horizontal then (jio (GPoint.getX point)) else (jio (GPoint.getY point))))
        origin <- jpure ((if horizontal then (jget (layer).viewOriginX) else (jget (layer).viewOriginY)))
        readIORef (layer).viewZoom >>= \javaGuardValue_ -> when (javaGuardValue_ == 1.0) $ do
            javaReturn ((Prelude.fromIntegral (jint (origin + pixel))) :: Double)
        util <- (GDUtil.getInstance)
        center <- jpure ((((Prelude.fromIntegral ((if horizontal then (jio (GDUtil.sceneWindowWidth util)) else (jio (GDUtil.sceneWindowHeight util)))))) * 0.5))
        jpure (((((Prelude.fromIntegral origin)) + center) + (((((Prelude.fromIntegral pixel)) - center)) / (jget (layer).viewZoom))))


physicsPress :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
physicsPress object_ a1 = jmethod object_ "physicsPress" (\() -> (physicsPress_impl (javaCast object_ :: GDInstructionState))) () a1

physicsPress_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
physicsPress_super object_ a1 = (physicsPress_impl (javaCast object_ :: GDInstructionState)) a1

physicsPress_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (Int)
physicsPress_impl this layer = do
    javaCatchReturn $ do
        jpure ((jget (this).touchStarts)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \id -> javaIteration (pure ()) $ do
            (HashMap.containsKey ((jget (this).touchPoints)) (jget id)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                throwIO JavaContinue
            hoisted_N140220 <- (HashMap.get ((jget (this).pressedPoints)) (jget id))
            start <- jpure ((javaCast hoisted_N140220 :: GPoint.GPoint))
            hoisted_N140320 <- (GDInstructionState.physicsCoordinate this layer start True)
            x <- jpure ((jint (Prelude.fromIntegral (jroundd (hoisted_N140320)))))
            hoisted_N140421 <- (GDInstructionState.physicsCoordinate this layer start False)
            y <- jpure ((jint (Prelude.fromIntegral (jroundd (hoisted_N140421)))))
            (GDInstructionState.inside_j3 this layer x y) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (((jget id))) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (GDInstructionState.nO_PHYSICS_POINTER) :: Int32) :: Int))


physicsHeld :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
physicsHeld object_ a1 = jmethod object_ "physicsHeld" (\() -> (physicsHeld_impl (javaCast object_ :: GDInstructionState))) () a1

physicsHeld_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
physicsHeld_super object_ a1 = (physicsHeld_impl (javaCast object_ :: GDInstructionState)) a1

physicsHeld_impl :: GDInstructionState -> Int -> IO (Bool)
physicsHeld_impl this !id = do
        (HashMap.containsKey ((jget (this).touchPoints)) (id))


physicsPointer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Bool -> Bool -> IO (Double)
physicsPointer object_ a1 a2 a3 a4 = jmethod object_ "physicsPointer" (\() -> (physicsPointer_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4

physicsPointer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Bool -> Bool -> IO (Double)
physicsPointer_super object_ a1 a2 a3 a4 = (physicsPointer_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4

physicsPointer_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> Int -> Bool -> Bool -> IO (Double)
physicsPointer_impl this layer !id !start !horizontal = do
        (GDInstructionState.physicsCoordinate this layer (if start then ((javaCast (jio (HashMap.get ((jget (this).pressedPoints)) (id))) :: GPoint.GPoint)) else ((javaCast (jio (HashMap.get ((jget (this).touchPoints)) (id))) :: GPoint.GPoint))) horizontal)


pointerReleased :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
pointerReleased object_ a1 = jmethod object_ "pointerReleased" (\() -> (pointerReleased_impl (javaCast object_ :: GDInstructionState))) () a1

pointerReleased_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
pointerReleased_super object_ a1 = (pointerReleased_impl (javaCast object_ :: GDInstructionState)) a1

pointerReleased_impl :: GDInstructionState -> String -> IO (Bool)
pointerReleased_impl this !button = do
        code <- jpure ((if (Prelude.map Data.Char.toLower "Right" == Prelude.map Data.Char.toLower button) then 3 else (if (Prelude.map Data.Char.toLower "Middle" == Prelude.map Data.Char.toLower button) then 2 else 1)))
        hoisted_N141166 <- (GDInstructionState.hasTouchEnded this)
        jpure ((hoisted_N141166 && ((jget (this).pressedButton) == code)))


followAxis :: Double -> Double -> Double -> Int64 -> IO (Double)
followAxis !current !desired !rate !elapsed = do
        speed <- jpure ((jmax (0 :: Double) (jmin (1 :: Double) (rate))))
        jpure ((desired + (((current - desired)) * (((((1 :: Double)) - speed)) ** ((((Prelude.fromIntegral elapsed)) * 0.001))))))


-- throws Exception
worldImage :: (JavaObjectClass this_) => this_ -> String -> IO (JavaArray (GDWorldImage.GDWorldImage))
worldImage object_ a1 = jmethod object_ "worldImage" (\() -> (worldImage_impl (javaCast object_ :: GDInstructionState))) () a1

worldImage_super :: (JavaObjectClass this_) => this_ -> String -> IO (JavaArray (GDWorldImage.GDWorldImage))
worldImage_super object_ a1 = (worldImage_impl (javaCast object_ :: GDInstructionState)) a1

worldImage_impl :: GDInstructionState -> String -> IO (JavaArray (GDWorldImage.GDWorldImage))
worldImage_impl this !resource = do
        (HashMap.containsKey ((jget (this).worldImages)) resource) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N141793 <- (GDWorldImage.new_1 resource)
            Control.Monad.void (HashMap.put ((jget (this).worldImages)) resource (jarrayFromList [hoisted_N141793]))
        hoisted_N141840 <- (HashMap.get ((jget (this).worldImages)) resource)
        jpure ((javaCast hoisted_N141840 :: JavaArray (GDWorldImage.GDWorldImage)))


-- throws Exception
spriteEffect :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> String -> Double -> String -> IO (())
spriteEffect object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "spriteEffect" (\() -> (spriteEffect_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6

spriteEffect_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> String -> Double -> String -> IO (())
spriteEffect_super object_ a1 a2 a3 a4 a5 a6 = (spriteEffect_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6

spriteEffect_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> String -> String -> String -> Double -> String -> IO (())
spriteEffect_impl this layer !resource !name !type_ !size !color = do
    javaCatchReturn $ do
        base_ <- (GDInstructionState.worldImage this resource)
        when (Prelude.not (Prelude.map Data.Char.toLower (javaCast (jio (HashMap.getOrDefault ((jio (GDInstructionState.effects_Method this layer))) name "false")) :: String) == "true")) $ do
            jset (layer).worldImage (base_)
            javaReturn (())
        key <- jpure ((jconcatStrings [(resource), ("/"), (type_), ("/"), (javaToString size), ("/"), (color)]))
        (HashMap.containsKey ((jget (this).worldImages)) key) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N142499 <- (GDInstruction.tintColor color)
            hoisted_N142419 <- (GDWorldImage.filter ((jindex base_ (0))) type_ (jint (Prelude.fromIntegral (jroundd size))) (hoisted_N142499))
            Control.Monad.void (HashMap.put ((jget (this).worldImages)) key (jarrayFromList [hoisted_N142419]))
        hoisted_N142578 <- (HashMap.get ((jget (this).worldImages)) key)
        jset (layer).worldImage ((javaCast hoisted_N142578 :: JavaArray (GDWorldImage.GDWorldImage)))
    pure ()


limitFollow :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
limitFollow object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "limitFollow" (\() -> (limitFollow_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6 a7

limitFollow_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
limitFollow_super object_ a1 a2 a3 a4 a5 a6 a7 = (limitFollow_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6 a7

limitFollow_impl :: GDInstructionState -> String -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
limitFollow_impl this !layer !left !top !right !bottom !width !height = do
        (HashMap.containsKey ((jget (this).followLimits)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (HashMap.put ((jget (this).followLimits)) layer (jnewArray (7) 0 :: JavaArray (Int)))
        hoisted_N143088 <- (HashMap.get ((jget (this).followLimits)) layer)
        limits <- jpure ((javaCast hoisted_N143088 :: JavaArray (Int)))
        jsetIndex limits (0) (left)
        jsetIndex limits (1) (top)
        jsetIndex limits (2) (right)
        jsetIndex limits (3) (bottom)
        jsetIndex limits (4) (width)
        jsetIndex limits (5) (height)
        jsetIndex limits (6) ((jint (Prelude.fromIntegral (jget (this).frameIndexField))))
        pure ()


projectedOrigin :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Int)
projectedOrigin object_ a1 a2 = jmethod object_ "projectedOrigin" (\() -> (projectedOrigin_impl (javaCast object_ :: GDInstructionState))) () a1 a2

projectedOrigin_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Int)
projectedOrigin_super object_ a1 a2 = (projectedOrigin_impl (javaCast object_ :: GDInstructionState)) a1 a2

projectedOrigin_impl :: GDInstructionState -> String -> Bool -> IO (Int)
projectedOrigin_impl this !layer !horizontal = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).followedViews)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if horizontal then (jio (GDInstructionState.cameraLeft this layer)) else (jio (GDInstructionState.cameraTop this layer)))) :: Int32) :: Int))


-- throws Exception
follow :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Int -> Int64 -> Bool -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
follow object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 = jmethod object_ "follow" (\() -> (follow_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12

follow_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Int -> Int64 -> Bool -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
follow_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 = (follow_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12

follow_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> Int -> Int -> Int64 -> Bool -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
follow_impl this layers !halfWidth !halfHeight !elapsed !horizontal !vertical !offsetX !offsetY !left !right !up !down = do
    javaCatchReturn $ do
        (BasicArrayList.size layers) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn (())
        hoisted_N143871 <- (BasicArrayList.get layers 0)
        target <- jpure ((javaCast hoisted_N143871 :: GDGameLayer.GDGameLayer))
        name <- jpure ((jget ((jget (target).gdObject)).gdLayerName))
        x <- jpure ((if horizontal then ((((Prelude.fromIntegral (jio (GDObject.centerX ((jget (target).gdObject)))))) + offsetX) - ((Prelude.fromIntegral halfWidth))) else (0 :: Double)))
        y <- jpure ((if vertical then ((((Prelude.fromIntegral (jio (GDObject.centerY ((jget (target).gdObject)))))) + offsetY) - ((Prelude.fromIntegral halfHeight))) else (0 :: Double)))
        (HashMap.containsKey ((jget (this).followedViews)) name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (HashMap.put ((jget (this).followedViews)) name (jarrayFromList [x, y] :: JavaArray Double))
        hoisted_N144408 <- (HashMap.get ((jget (this).followedViews)) name)
        view <- jpure ((javaCast hoisted_N144408 :: JavaArray (Double)))
        assignedValue <- (GDInstructionState.followAxis (jindex view (0)) (x) (if ((jindex view (0)) > x) then left else right) (elapsed))
        jsetIndex view (0) (assignedValue)
        assignedValue <- (GDInstructionState.followAxis (jindex view (1)) (y) (if ((jindex view (1)) > y) then up else down) (elapsed))
        jsetIndex view (1) (assignedValue)
        (HashMap.containsKey ((jget (this).followLimits)) name) >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jindex (((javaCast (jio (HashMap.get ((jget (this).followLimits)) name)) :: JavaArray (Int)))) (6)) == (jint (Prelude.fromIntegral (jget (this).frameIndexField))))) $ do
            hoisted_N144961 <- (HashMap.get ((jget (this).followLimits)) name)
            limits <- jpure ((javaCast hoisted_N144961 :: JavaArray (Int)))
            hoisted_N145052 <- (GDInstruction.clamp (jint (Prelude.fromIntegral (jroundd (jindex view (0))))) (jindex limits (0)) (jindex limits (2)) (jindex limits (4)))
            jsetIndex view (0) ((Prelude.fromIntegral hoisted_N145052))
            hoisted_N145216 <- (GDInstruction.clamp (jint (Prelude.fromIntegral (jroundd (jindex view (1))))) (jindex limits (1)) (jindex limits (3)) (jindex limits (5)))
            jsetIndex view (1) ((Prelude.fromIntegral hoisted_N145216))
        hoisted_N145406 <- jpure ((jindex view (0)))
        Control.Monad.void (GDInstructionState.projectView this name (jint (Prelude.fromIntegral (jroundd (hoisted_N145406)))) (jint (Prelude.fromIntegral (jroundd (jindex view (1))))))
    pure ()


easeView :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> Double -> Double -> IO (())
easeView object_ a1 a2 a3 a4 a5 = jmethod object_ "easeView" (\() -> (easeView_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

easeView_super :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> Double -> Double -> IO (())
easeView_super object_ a1 a2 a3 a4 a5 = (easeView_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

easeView_impl :: GDInstructionState -> String -> Double -> Double -> Double -> Double -> IO (())
easeView_impl this !name !left !top !targetZoom !ratio = do
        jset (this).groupCamera (True)
        (HashMap.containsKey ((jget (this).followedViews)) name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N145909 <- (GDInstructionState.cameraLeft this name)
            hoisted_N145941 <- (GDInstructionState.cameraTop this name)
            Control.Monad.void (HashMap.put ((jget (this).followedViews)) name (jarrayFromList [(Prelude.fromIntegral hoisted_N145909), (Prelude.fromIntegral hoisted_N145941)] :: JavaArray Double))
        hoisted_N146006 <- (HashMap.get ((jget (this).followedViews)) name)
        view <- jpure ((javaCast hoisted_N146006 :: JavaArray (Double)))
        jsetIndex view (0) (((jindex view (0)) + (((left - (jindex view (0)))) * ratio)))
        jsetIndex view (1) (((jindex view (1)) + (((top - (jindex view (1)))) * ratio)))
        hoisted_N146286 <- jpure ((jindex view (0)))
        Control.Monad.void (GDInstructionState.projectView this name (jint (Prelude.fromIntegral (jroundd (hoisted_N146286)))) (jint (Prelude.fromIntegral (jroundd (jindex view (1))))))
        zoom <- (GDInstructionState.cameraZoom this name)
        Control.Monad.void (GDInstructionState.setCameraZoom this name (zoom + (((targetZoom - zoom)) * ratio)))
        pure ()


centerWorldView :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (())
centerWorldView object_ a1 a2 a3 = jmethod object_ "centerWorldView" (\() -> (centerWorldView_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

centerWorldView_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (())
centerWorldView_super object_ a1 a2 a3 = (centerWorldView_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

centerWorldView_impl :: GDInstructionState -> String -> Int -> Int -> IO (())
centerWorldView_impl this !name !x !y = do
        (HashMap.containsKey ((jget (this).followedViews)) name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (HashMap.put ((jget (this).followedViews)) name (jnewArray (2) 0.0 :: JavaArray (Double)))
        hoisted_N146782 <- (HashMap.get ((jget (this).followedViews)) name)
        view <- jpure ((javaCast hoisted_N146782 :: JavaArray (Double)))
        jsetIndex view (0) ((Prelude.fromIntegral x))
        jsetIndex view (1) ((Prelude.fromIntegral y))
        Control.Monad.void (GDInstructionState.projectView this name x y)
        pure ()


projectView :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (())
projectView object_ a1 a2 a3 = jmethod object_ "projectView" (\() -> (projectView_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

projectView_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (())
projectView_super object_ a1 a2 a3 = (projectView_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

projectView_impl :: GDInstructionState -> String -> Int -> Int -> IO (())
projectView_impl this !name !originX !originY = do
        Control.Monad.void (HashMap.put ((jget (this).cameraX)) name (originX))
        Control.Monad.void (HashMap.put ((jget (this).cameraY)) name (originY))
        forM_ [0 .. (jio (AllBinaryGameLayerManager.getSize ((jget (this).layerManager)))) - 1] $ \index -> javaIteration (pure ()) $ do
            when (javaInstanceOf (jio (AllBinaryGameLayerManager.getLayerAt ((jget (this).layerManager)) index)) "GDGameLayer") $ do
                hoisted_N147282 <- (AllBinaryGameLayerManager.getLayerAt ((jget (this).layerManager)) index)
                item <- jpure ((javaCast hoisted_N147282 :: GDGameLayer.GDGameLayer))
                when (name == (jget ((jget (item).gdObject)).gdLayerName)) $ do
                    jset (item).viewOriginX (originX)
                    jset (item).viewOriginY (originY)
                    (HashSet.contains ((jget (this).dungeonLayers)) name) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        assignedValue <- (GDInstructionState.cameraZoom this name)
                        jset (item).viewZoom (assignedValue)
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDInstructionState))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDInstructionState))

reset_impl :: GDInstructionState -> IO (())
reset_impl this = do
        jset (this).frameIndexField ((jget (this).frameIndexField) + 1)
        Control.Monad.void (HashMap.clear ((jget (this).touchSticks)))
        jset (this).initialDepthChecked (False)
        jset (this).initialDepthPending (False)
        jset (this).selectorStart ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        Control.Monad.void (GDQuestUI.reset ((jget (this).quests)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).orbits)))
        Control.Monad.void (HashMap.clear ((jget (this).sceneFractions)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).attachments)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).oscillations)))
        jset ((jget (this).objectSwipe)).enabled (False)
        jset ((jget (this).objectSwipe)).active (False)
        jset ((jget (this).objectSwipe)).endFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).attracted)))
        jset ((jget (this).swipe)).enabled (False)
        jset ((jget (this).swipe)).active (False)
        jset ((jget (this).swipe)).endFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset ((jget (this).swipe)).start ((0 :: Int64))
        jset ((jget (this).swipe)).end ((0 :: Int64))
        hoisted_N148476 <- jpure ((jget (this).swipe))
        jset ((jget (this).swipe)).lastX (0)
        jset (hoisted_N148476).x (0)
        hoisted_N148547 <- jpure ((jget (this).swipe))
        jset ((jget (this).swipe)).lastY (0)
        jset (hoisted_N148547).y (0)
        jset ((jget (this).swipe)).layer (jforceString (""))
        jset (this).groupCamera (False)
        Control.Monad.void (HashMap.clear ((jget (this).followedViews)))
        Control.Monad.void (HashMap.clear ((jget (this).followLimits)))
        Control.Monad.void (HashMap.clear ((jget (this).worldImages)))
        Control.Monad.void (GDNoise2D.setSeed ((jget (this).noise)) 0)
        Control.Monad.void (HashMap.clear ((jget (this).noiseFrequencies)))
        Control.Monad.void (HashMap.clear ((jget (this).noiseOctaves)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).fieldPaths)))
        Control.Monad.void (ArrayList.clear ((jget (this).strokeLayers)))
        Control.Monad.void (HashMap.clear ((jget (this).noisePersistence)))
        Control.Monad.void (HashMap.clear ((jget (this).noiseLacunarity)))
        jset (this).cameraPitch ((0 :: Double))
        jset (this).cameraYaw ((0 :: Double))
        jset (this).hasViewRay (False)
        Control.Monad.void (WeakHashMap.clear ((jget (this).switches)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).previousSwitches)))
        jset (this).selectedTool (jforceString ("None"))
        Control.Monad.void (HashMap.clear ((jget (this).shadows)))
        Control.Monad.void (GDPanelControls.reset ((jget (this).panelControls)))
        Control.Monad.void (HashMap.clear ((jget (this).joystickPads)))
        Control.Monad.void (HashMap.clear ((jget (this).stickAngles)))
        Control.Monad.void (GDEventForces.reset ((jget (this).eventForces)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).sliderValues)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).sliderMaximum)))
        Control.Monad.void (HashMap.clear ((jget (this).controlPointers)))
        Control.Monad.void (ArrayList.clear ((jget (this).viewControls)))
        jset (this).sampled (False)
        Control.Monad.void (WeakHashMap.clear ((jget (this).disabledBehaviors)))
        Control.Monad.void (GDLightMap.reset ((jget (this).lights)))
        Control.Monad.void (GDTopDownMotion.reset ((jget (this).topDown)))
        Control.Monad.void (GDRoomCamera.reset ((jget (this).roomCamera)))
        Control.Monad.void (GDRtsSelection.reset ((jget (this).unitSelection)))
        Control.Monad.void (HashMap.clear ((jget (this).sliderNumbers)))
        Control.Monad.void (GDPathMotion.clear ((jget (this).paths)))
        Control.Monad.void (GDPathMotion.clear ((jget (this).navigation)))
        Control.Monad.void (HashMap.clear ((jget (this).spritePoints)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).reflections)))
        Control.Monad.void (HashMap.clear ((jget (this).releasedGroups)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).stacks)))
        Control.Monad.void (Values.clear ((jget (this).dialogs)))
        Control.Monad.void (ArrayList.clear ((jget (this).bombCandidates)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).flipNames)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).flashes)))
        Control.Monad.void (GDPlatformMotion.reset ((jget (this).platforms)))
        Control.Monad.void (GDHedgehogMotion.reset ((jget (this).hedgehog)))
        Control.Monad.void (ArrayList.clear ((jget (this).worlds)))
        jset (this).generation (jint ((jget (this).generation) + 1))
        jset (this).opened (False)
        jset (this).resumed (False)
        jset (this).touchStarted (False)
        Control.Monad.void (ArrayList.clear ((jget (this).touchStarts)))
        Control.Monad.void (HashSet.clear ((jget (this).touchEnds)))
        Control.Monad.void (HashSet.clear ((jget (this).droppedField)))
        Control.Monad.void (HashMap.clear ((jget (this).eventNumbers)))
        Control.Monad.void (ArrayList.clear ((jget (this).clickStarts)))
        Control.Monad.void (ArrayList.clear ((jget (this).clickEnds)))
        jset (this).clickedObject (jforceString (""))
        jset (this).timeScale ((1 :: Double))
        Control.Monad.void (HashMap.clear ((jget (this).drags)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).dragOrigins)))
        Control.Monad.void (HashMap.clear ((jget (this).dragReturns)))
        Control.Monad.void (HashSet.clear ((jget (this).cancelledDrags)))
        Control.Monad.void (HashMap.clear ((jget (this).touchPoints)))
        Control.Monad.void (GDRelativePointer.reset ((jget (this).relativePointer)))
        Control.Monad.void (HashSet.clear ((jget (this).down)))
        Control.Monad.void (HashSet.clear ((jget (this).heldEvents)))
        Control.Monad.void (HashSet.clear ((jget (this).pressed)))
        Control.Monad.void (HashSet.clear ((jget (this).released)))
        Control.Monad.void (HashSet.clear ((jget (this).releasedControllers)))
        Control.Monad.void (HashMap.clear ((jget (this).controllerPresses)))
        Control.Monad.void (HashMap.clear ((jget (this).controllerReleases)))
        Control.Monad.void (HashMap.clear ((jget (this).heldButtons)))
        Control.Monad.void (HashMap.clear ((jget (this).controllerDown)))
        jset (this).sceneStarted (False)
        (WeakHashMap.keySet ((jget (this).originalColors))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            hoisted_N150792 <- jpure ((jget ((jget layer)).gdObject))
            hoisted_N150816 <- (WeakHashMap.get ((jget (this).originalColors)) (jget layer))
            jset (hoisted_N150792).basicColor ((javaCast hoisted_N150816 :: BasicColor.BasicColor))
            Control.Monad.void (GDGameLayer.setBasicColor ((jget layer)) (jget ((jget ((jget layer)).gdObject)).basicColor))
        Control.Monad.void (WeakHashMap.clear ((jget (this).originalColors)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).effects)))
        Control.Monad.void (HashMap.clear ((jget (this).cameraZooms)))
        Control.Monad.void (HashSet.clear ((jget (this).dungeonLayers)))
        Control.Monad.void (HashMap.clear ((jget (this).layersVisible)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).spawners)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).linkMotion)))
        Control.Monad.void (HashMap.clear ((jget (this).cameraAngles)))
        Control.Monad.void (HashMap.clear ((jget (this).cameraX)))
        Control.Monad.void (HashMap.clear ((jget (this).cameraY)))
        Control.Monad.void (GDPositionTweens.clear ((jget (this).tweens)))
        Control.Monad.void (HashMap.clear ((jget (this).layerTimeScale)))
        Control.Monad.void (HashMap.clear ((jget (this).layerDeltas)))
        Control.Monad.void (HashMap.clear ((jget (this).layerRemainders)))
        jset (this).sceneRemainder ((0 :: Double))
        Control.Monad.void (GDInstructionState.listenForOrientation this False)
        Control.Monad.void (GDSceneSave.clear ((jget (this).saves)))
        Control.Monad.void (GDFlock.clear ((jget (this).flock)))
        Control.Monad.void (HashMap.clear ((jget (this).titleClicks)))
        Control.Monad.void (GDDeviceVibration.stop ((jget (this).vibration)))
        jset (this).sceneMillis ((0 :: Int64))
        Control.Monad.void (WeakHashMap.clear ((jget (this).jointConnectors)))
        jset (this).cursorSampleFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).lastCursorMotion ((0 :: Int64))
        jset (this).cursorX (0)
        jset (this).cursorY (0)
        Control.Monad.void (ArrayDeque.clear ((jget (this).frameTimes)))
        jset (this).framesPerSecond ((0 :: Double))
        jsynchronized (this) $ do -- synchronized
            Control.Monad.void (ArrayList.clear ((jget (this).deferred)))
        Control.Monad.void (HashMap.clear ((jget (this).timerStarts)))
        Control.Monad.void (HashMap.clear ((jget (this).pausedTimers)))
        Control.Monad.void (HashMap.clear ((jget (this).pressedPoints)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).objectTimers)))
        Control.Monad.void (HashMap.clear ((jget (this).storage)))
        Control.Monad.void (ArrayList.clear ((jget (this).fades)))
        Control.Monad.void (ConcurrentLinkedQueue.clear ((jget (this).responses)))
        Control.Monad.void (GDInstructionVariables.reset ((jget (this).variables)))
        pure ()


polledLetterMask :: (JavaObjectClass this_) => this_ -> IO (Int)
polledLetterMask object_ = jmethod object_ "polledLetterMask" (\() -> (polledLetterMask_impl (javaCast object_ :: GDInstructionState))) ()

polledLetterMask_super :: (JavaObjectClass this_) => this_ -> IO (Int)
polledLetterMask_super object_ = (polledLetterMask_impl (javaCast object_ :: GDInstructionState))

polledLetterMask_impl :: GDInstructionState -> IO (Int)
polledLetterMask_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).polledLetters)) :: Int32) :: Int))


lastPressedKey :: (JavaObjectClass this_) => this_ -> IO (String)
lastPressedKey object_ = jmethod object_ "lastPressedKey" (\() -> (lastPressedKey_impl (javaCast object_ :: GDInstructionState))) ()

lastPressedKey_super :: (JavaObjectClass this_) => this_ -> IO (String)
lastPressedKey_super object_ = (lastPressedKey_impl (javaCast object_ :: GDInstructionState))

lastPressedKey_impl :: GDInstructionState -> IO (String)
lastPressedKey_impl this = do
    javaCatchReturn $ do
        jset (this).polledLetters ((jint (((jishl 1 26)) - 1)))
        readIORef (this).keySeen >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ("")
        readIORef (this).lastPressedCode >>= \javaGuardValue_ -> when (javaGuardValue_ == Canvas.uP) $ do
            javaReturn ("Up")
        readIORef (this).lastPressedCode >>= \javaGuardValue_ -> when (javaGuardValue_ == Canvas.dOWN) $ do
            javaReturn ("Down")
        readIORef (this).lastPressedCode >>= \javaGuardValue_ -> when (javaGuardValue_ == Canvas.lEFT) $ do
            javaReturn ("Left")
        readIORef (this).lastPressedCode >>= \javaGuardValue_ -> when (javaGuardValue_ == Canvas.rIGHT) $ do
            javaReturn ("Right")
        readIORef (this).lastPressedCode >>= \javaGuardValue_ -> when (javaGuardValue_ == 32) $ do
            javaReturn ("Space")
        readIORef ((jio (ABToGBUtil.getInstance))).abCanvas >>= \javaGuardValue_ -> when (javaGuardValue_ /= javaNull) $ do
            Control.Exception.handle (\(unmapped :: JavaException) -> do
                pure ()
                ) $ do
                hoisted_N152680 <- (ABToGBUtil.getInstance)
                javaReturn =<< (Canvas.getKeyName ((jget (hoisted_N152680).abCanvas)) (jget (this).lastPressedCode))
        jpure ((javaToString ((Prelude.toEnum (Prelude.fromIntegral (jget (this).lastPressedCode)) :: Char) :: Char)))


gamepadButtonState :: (JavaObjectClass this_) => this_ -> Int -> String -> String -> String -> Int -> Bool -> IO (())
gamepadButtonState object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "gamepadButtonState" (\() -> (gamepadButtonState_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6

gamepadButtonState_super :: (JavaObjectClass this_) => this_ -> Int -> String -> String -> String -> Int -> Bool -> IO (())
gamepadButtonState_super object_ a1 a2 a3 a4 a5 a6 = (gamepadButtonState_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6

gamepadButtonState_impl :: GDInstructionState -> Int -> String -> String -> String -> Int -> Bool -> IO (())
gamepadButtonState_impl this !player !controller !layout !button !id !held = do
        if held then do
            Control.Monad.void (GDInstructionState.gamepadButton_j5 this player controller layout button id)
        else (HashMap.containsKey ((jget (this).controllerDown)) (player)) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (HashSet.remove (((javaCast (jio (HashMap.get ((jget (this).controllerDown)) (player))) :: HashSet.HashSet))) (id)))) $ do
            Control.Monad.void (HashSet.add ((jget (this).releasedControllers)) (player))
            hoisted_N153293 <- (HashMap.get ((jget (this).heldButtons)) (player))
            Control.Monad.void (HashSet.remove (((javaCast hoisted_N153293 :: HashSet.HashSet))) button)
            (HashMap.containsKey ((jget (this).controllerReleases)) (player)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N153475 <- (HashSet.new_)
                Control.Monad.void (HashMap.put ((jget (this).controllerReleases)) (player) (hoisted_N153475))
            hoisted_N153513 <- (HashMap.get ((jget (this).controllerReleases)) (player))
            Control.Monad.void (HashSet.add (((javaCast hoisted_N153513 :: HashSet.HashSet))) button)
        pure ()


gamepadCount :: (JavaObjectClass this_) => this_ -> IO (Int)
gamepadCount object_ = jmethod object_ "gamepadCount" (\() -> (gamepadCount_impl (javaCast object_ :: GDInstructionState))) ()

gamepadCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
gamepadCount_super object_ = (gamepadCount_impl (javaCast object_ :: GDInstructionState))

gamepadCount_impl :: GDInstructionState -> IO (Int)
gamepadCount_impl this = do
        (HashMap.size ((jget (this).controllerNames)))


buttonHeld :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (Bool)
buttonHeld object_ a1 a2 = jmethod object_ "buttonHeld" (\() -> (buttonHeld_impl (javaCast object_ :: GDInstructionState))) () a1 a2

buttonHeld_super :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (Bool)
buttonHeld_super object_ a1 a2 = (buttonHeld_impl (javaCast object_ :: GDInstructionState)) a1 a2

buttonHeld_impl :: GDInstructionState -> Int -> String -> IO (Bool)
buttonHeld_impl this !player !button = do
        hoisted_N153877 <- (HashMap.containsKey ((jget (this).heldButtons)) (player))
        jpure ((hoisted_N153877 && ((if (Prelude.null button) then (Prelude.not (jio (HashSet.isEmpty (((javaCast (jio (HashMap.get ((jget (this).heldButtons)) (player))) :: HashSet.HashSet)))))) else (jio (HashSet.contains (((javaCast (jio (HashMap.get ((jget (this).heldButtons)) (player))) :: HashSet.HashSet))) button))))))


buttonReleased :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (Bool)
buttonReleased object_ a1 a2 = jmethod object_ "buttonReleased" (\() -> (buttonReleased_impl (javaCast object_ :: GDInstructionState))) () a1 a2

buttonReleased_super :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (Bool)
buttonReleased_super object_ a1 a2 = (buttonReleased_impl (javaCast object_ :: GDInstructionState)) a1 a2

buttonReleased_impl :: GDInstructionState -> Int -> String -> IO (Bool)
buttonReleased_impl this !player !button = do
        hoisted_N154183 <- (HashMap.containsKey ((jget (this).controllerReleases)) (player))
        jpure ((hoisted_N154183 && (jio (HashSet.contains (((javaCast (jio (HashMap.get ((jget (this).controllerReleases)) (player))) :: HashSet.HashSet))) button))))


stick_j3 :: (JavaObjectClass this_) => this_ -> Int -> String -> Bool -> IO (Double)
stick_j3 object_ a1 a2 a3 = jmethod object_ "stick" (\() -> (stick_j3_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

stick_j3_super :: (JavaObjectClass this_) => this_ -> Int -> String -> Bool -> IO (Double)
stick_j3_super object_ a1 a2 a3 = (stick_j3_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

stick_j3_impl :: GDInstructionState -> Int -> String -> Bool -> IO (Double)
stick_j3_impl this !player !name !angle = do
        hoisted_N154399 <- (GDInstructionState.axisValue this player name "Horizontal")
        x <- jpure ((jf2d hoisted_N154399))
        hoisted_N154476 <- (GDInstructionState.axisValue this player name "Vertical")
        y <- jpure ((jf2d hoisted_N154476))
        jpure ((if angle then ((Prelude.atan2 (y) (x)) * 180 / pi) else (jmin (1 :: Double) (Prelude.sqrt ((x * x) + (y * y))))))


anyGamepadButtonReleased :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
anyGamepadButtonReleased object_ a1 = jmethod object_ "anyGamepadButtonReleased" (\() -> (anyGamepadButtonReleased_impl (javaCast object_ :: GDInstructionState))) () a1

anyGamepadButtonReleased_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
anyGamepadButtonReleased_super object_ a1 = (anyGamepadButtonReleased_impl (javaCast object_ :: GDInstructionState)) a1

anyGamepadButtonReleased_impl :: GDInstructionState -> Int -> IO (Bool)
anyGamepadButtonReleased_impl this !player = do
        (HashSet.contains ((jget (this).releasedControllers)) (player))


gamepadJustPressed :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (Bool)
gamepadJustPressed object_ a1 a2 = jmethod object_ "gamepadJustPressed" (\() -> (gamepadJustPressed_impl (javaCast object_ :: GDInstructionState))) () a1 a2

gamepadJustPressed_super :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (Bool)
gamepadJustPressed_super object_ a1 a2 = (gamepadJustPressed_impl (javaCast object_ :: GDInstructionState)) a1 a2

gamepadJustPressed_impl :: GDInstructionState -> Int -> String -> IO (Bool)
gamepadJustPressed_impl this !player !button = do
        hoisted_N154901 <- (HashMap.containsKey ((jget (this).controllerPresses)) (player))
        jpure ((hoisted_N154901 && (jio (HashSet.contains (((javaCast (jio (HashMap.get ((jget (this).controllerPresses)) (player))) :: HashSet.HashSet))) button))))


gamepadButton_j5 :: (JavaObjectClass this_) => this_ -> Int -> String -> String -> String -> Int -> IO (())
gamepadButton_j5 object_ a1 a2 a3 a4 a5 = jmethod object_ "gamepadButton" (\() -> (gamepadButton_j5_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

gamepadButton_j5_super :: (JavaObjectClass this_) => this_ -> Int -> String -> String -> String -> Int -> IO (())
gamepadButton_j5_super object_ a1 a2 a3 a4 a5 = (gamepadButton_j5_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

gamepadButton_j5_impl :: GDInstructionState -> Int -> String -> String -> String -> Int -> IO (())
gamepadButton_j5_impl this !player !controller !layout !button !id = do
        Control.Monad.void (GDInstructionState.gamepadButton_j4 this player controller layout button)
        Control.Monad.void (HashMap.put ((jget (this).lastButtonIds)) (player) (id))
        (HashMap.containsKey ((jget (this).controllerDown)) (player)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N155414 <- (HashSet.new_)
            Control.Monad.void (HashMap.put ((jget (this).controllerDown)) (player) (hoisted_N155414))
        (HashSet.add (((javaCast (jio (HashMap.get ((jget (this).controllerDown)) (player))) :: HashSet.HashSet))) (id)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            (HashMap.containsKey ((jget (this).heldButtons)) (player)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N155647 <- (HashSet.new_)
                Control.Monad.void (HashMap.put ((jget (this).heldButtons)) (player) (hoisted_N155647))
            hoisted_N155685 <- (HashMap.get ((jget (this).heldButtons)) (player))
            Control.Monad.void (HashSet.add (((javaCast hoisted_N155685 :: HashSet.HashSet))) button)
            (HashMap.containsKey ((jget (this).controllerPresses)) (player)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N155867 <- (HashSet.new_)
                Control.Monad.void (HashMap.put ((jget (this).controllerPresses)) (player) (hoisted_N155867))
            hoisted_N155905 <- (HashMap.get ((jget (this).controllerPresses)) (player))
            Control.Monad.void (HashSet.add (((javaCast hoisted_N155905 :: HashSet.HashSet))) button)
        pure ()


lastButtonId :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
lastButtonId object_ a1 = jmethod object_ "lastButtonId" (\() -> (lastButtonId_impl (javaCast object_ :: GDInstructionState))) () a1

lastButtonId_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
lastButtonId_super object_ a1 = (lastButtonId_impl (javaCast object_ :: GDInstructionState)) a1

lastButtonId_impl :: GDInstructionState -> Int -> IO (Int)
lastButtonId_impl this !player = do
        hoisted_N156130 <- (HashMap.getOrDefault ((jget (this).lastButtonIds)) (player) ((Prelude.negate 1)))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((javaCast hoisted_N156130 :: Int))) :: Int32) :: Int))


gamepadStick :: (JavaObjectClass this_) => this_ -> Int -> String -> Bool -> Float -> Float -> IO (())
gamepadStick object_ a1 a2 a3 a4 a5 = jmethod object_ "gamepadStick" (\() -> (gamepadStick_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

gamepadStick_super :: (JavaObjectClass this_) => this_ -> Int -> String -> Bool -> Float -> Float -> IO (())
gamepadStick_super object_ a1 a2 a3 a4 a5 = (gamepadStick_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

gamepadStick_impl :: GDInstructionState -> Int -> String -> Bool -> Float -> Float -> IO (())
gamepadStick_impl this !player !controller !right !x !y = do
        Control.Monad.void (HashMap.put ((jget (this).controllerNames)) (player) controller)
        (HashMap.containsKey ((jget (this).stickPositions)) (player)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (HashMap.put ((jget (this).stickPositions)) (player) (jnewArray (4) 0.0 :: JavaArray (Float)))
        hoisted_N156474 <- (HashMap.get ((jget (this).stickPositions)) (player))
        axes <- jpure ((javaCast hoisted_N156474 :: JavaArray (Float)))
        index <- jpure ((if right then 2 else 0))
        jsetIndex axes (index) ((jmax (Prelude.fromIntegral ((Prelude.negate 1) :: Int)) (jmin (1 :: Float) (x))))
        jsetIndex axes ((jint (index + 1))) ((jmax (Prelude.fromIntegral ((Prelude.negate 1) :: Int)) (jmin (1 :: Float) (y))))
        pure ()


axisValue :: (JavaObjectClass this_) => this_ -> Int -> String -> String -> IO (Float)
axisValue object_ a1 a2 a3 = jmethod object_ "axisValue" (\() -> (axisValue_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

axisValue_super :: (JavaObjectClass this_) => this_ -> Int -> String -> String -> IO (Float)
axisValue_super object_ a1 a2 a3 = (axisValue_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

axisValue_impl :: GDInstructionState -> Int -> String -> String -> IO (Float)
axisValue_impl this !player !stick !direction = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).stickPositions)) (player)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((0 :: Float) :: Float)
        hoisted_N157059 <- (HashMap.get ((jget (this).stickPositions)) (player))
        axes <- jpure ((javaCast hoisted_N157059 :: JavaArray (Float)))
        index <- jpure ((if (Prelude.map Data.Char.toLower "right" == Prelude.map Data.Char.toLower stick) then 2 else 0))
        when (Prelude.map Data.Char.toLower "horizontal" == Prelude.map Data.Char.toLower direction) $ do
            javaReturn ((jindex axes (index)) :: Float)
        when (Prelude.map Data.Char.toLower "vertical" == Prelude.map Data.Char.toLower direction) $ do
            javaReturn ((jindex axes ((jint (index + 1)))) :: Float)
        when (Prelude.map Data.Char.toLower "left" == Prelude.map Data.Char.toLower direction) $ do
            javaReturn ((jmax (0 :: Float) (Prelude.negate (jindex axes (index)))) :: Float)
        when (Prelude.map Data.Char.toLower "right" == Prelude.map Data.Char.toLower direction) $ do
            javaReturn ((jmax (0 :: Float) (jindex axes (index))) :: Float)
        when (Prelude.map Data.Char.toLower "up" == Prelude.map Data.Char.toLower direction) $ do
            javaReturn ((jmax (0 :: Float) (Prelude.negate (jindex axes ((jint (index + 1)))))) :: Float)
        when (Prelude.map Data.Char.toLower "down" == Prelude.map Data.Char.toLower direction) $ do
            javaReturn ((jmax (0 :: Float) (jindex axes ((jint (index + 1))))) :: Float)
        jpure ((0 :: Float))


gamepadButton_j4 :: (JavaObjectClass this_) => this_ -> Int -> String -> String -> String -> IO (())
gamepadButton_j4 object_ a1 a2 a3 a4 = jmethod object_ "gamepadButton_4" (\() -> (gamepadButton_j4_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4

gamepadButton_j4_super :: (JavaObjectClass this_) => this_ -> Int -> String -> String -> String -> IO (())
gamepadButton_j4_super object_ a1 a2 a3 a4 = (gamepadButton_j4_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4

gamepadButton_j4_impl :: GDInstructionState -> Int -> String -> String -> String -> IO (())
gamepadButton_j4_impl this !player !controller !layout !button = do
        Control.Monad.void (HashMap.put ((jget (this).controllerNames)) (player) controller)
        (HashMap.containsKey ((jget (this).controllerButtons)) (player)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N158051 <- (HashMap.new_)
            Control.Monad.void (HashMap.put ((jget (this).controllerButtons)) (player) (hoisted_N158051))
        hoisted_N158090 <- (HashMap.get ((jget (this).controllerButtons)) (player))
        Control.Monad.void (HashMap.put (((javaCast hoisted_N158090 :: HashMap.HashMap))) layout button)
        pure ()

-- The Java overloads of gamepadButton by their parameter count
class JArity_GDInstructionState_gamepadButton f_ where
    gamepadButton :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (String), a3 ~ (String), a4 ~ (String), a5 ~ (Int), r_ ~ (())) => JArity_GDInstructionState_gamepadButton (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> IO r_) where
    gamepadButton = gamepadButton_j5
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (String), a3 ~ (String), a4 ~ (String), r_ ~ (())) => JArity_GDInstructionState_gamepadButton (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    gamepadButton = gamepadButton_j4


disconnectGamepad :: (JavaObjectClass this_) => this_ -> Int -> IO (())
disconnectGamepad object_ a1 = jmethod object_ "disconnectGamepad" (\() -> (disconnectGamepad_impl (javaCast object_ :: GDInstructionState))) () a1

disconnectGamepad_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
disconnectGamepad_super object_ a1 = (disconnectGamepad_impl (javaCast object_ :: GDInstructionState)) a1

disconnectGamepad_impl :: GDInstructionState -> Int -> IO (())
disconnectGamepad_impl this !player = do
        Control.Monad.void (HashMap.remove ((jget (this).lastButtonIds)) (player))
        Control.Monad.void (HashMap.remove ((jget (this).controllerDown)) (player))
        Control.Monad.void (HashMap.remove ((jget (this).controllerPresses)) (player))
        Control.Monad.void (HashMap.remove ((jget (this).controllerReleases)) (player))
        Control.Monad.void (HashMap.remove ((jget (this).heldButtons)) (player))
        Control.Monad.void (HashSet.remove ((jget (this).releasedControllers)) (player))
        Control.Monad.void (HashMap.remove ((jget (this).stickPositions)) (player))
        Control.Monad.void (HashMap.remove ((jget (this).controllerNames)) (player))
        Control.Monad.void (HashMap.remove ((jget (this).controllerButtons)) (player))
        pure ()


gamepadType :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
gamepadType object_ a1 = jmethod object_ "gamepadType" (\() -> (gamepadType_impl (javaCast object_ :: GDInstructionState))) () a1

gamepadType_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
gamepadType_super object_ a1 = (gamepadType_impl (javaCast object_ :: GDInstructionState)) a1

gamepadType_impl :: GDInstructionState -> Int -> IO (String)
gamepadType_impl this !player = do
        hoisted_N158827 <- (HashMap.getOrDefault ((jget (this).controllerNames)) (player) "")
        jpure ((javaCast hoisted_N158827 :: String))


lastGamepadButton :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (String)
lastGamepadButton object_ a1 a2 = jmethod object_ "lastGamepadButton" (\() -> (lastGamepadButton_impl (javaCast object_ :: GDInstructionState))) () a1 a2

lastGamepadButton_super :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (String)
lastGamepadButton_super object_ a1 a2 = (lastGamepadButton_impl (javaCast object_ :: GDInstructionState)) a1 a2

lastGamepadButton_impl :: GDInstructionState -> Int -> String -> IO (String)
lastGamepadButton_impl this !player !layout = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).controllerButtons)) (player)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ("")
        hoisted_N159027 <- (HashMap.get ((jget (this).controllerButtons)) (player))
        hoisted_N159014 <- (HashMap.getOrDefault (((javaCast hoisted_N159027 :: HashMap.HashMap))) layout "")
        jpure ((javaCast hoisted_N159014 :: String))


updateTextEntries :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
updateTextEntries object_ a1 = jmethod object_ "updateTextEntries" (\() -> (updateTextEntries_impl (javaCast object_ :: GDInstructionState))) () a1

updateTextEntries_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
updateTextEntries_super object_ a1 = (updateTextEntries_impl (javaCast object_ :: GDInstructionState)) a1

updateTextEntries_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> IO (())
updateTextEntries_impl this entries = do
        forM_ [0 .. (jio (BasicArrayList.size entries)) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N159208 <- (BasicArrayList.get entries index)
            entry <- jpure ((javaCast hoisted_N159208 :: GDGameLayer.GDGameLayer))
            readIORef (entry).textEntryActive >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                jset (entry).textEntryActive (True)
                jset (entry).textEntryValue (jforceString (""))
                throwIO JavaContinue
            jpure ((jget (this).pressed)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \code -> javaIteration (pure ()) $ do
                if (((jget code) == 8) && (Prelude.not (Prelude.null (jget (entry).textEntryValue)))) then do
                    jset (entry).textEntryValue (jforceString ((Prelude.take (((jint ((Prelude.length (jget (entry).textEntryValue)) - 1))) - (0)) (Prelude.drop (0) (jget (entry).textEntryValue)))))
                else when (((jget code) >= 32) && ((jget code) <= 126)) $ do
                    jset (entry).textEntryValue ((jconcatStrings [((jget (entry).textEntryValue)), (javaToString (Prelude.toEnum (Prelude.fromIntegral (jget code)) :: Char))]))
        pure ()


key :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
key object_ a1 a2 = jmethod object_ "key" (\() -> (key_impl (javaCast object_ :: GDInstructionState))) () a1 a2

key_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
key_super object_ a1 a2 = (key_impl (javaCast object_ :: GDInstructionState)) a1 a2

key_impl :: GDInstructionState -> Int -> Bool -> IO (())
key_impl this !code !held = do
        if held then do
            (HashSet.add ((jget (this).down)) (code)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (HashSet.add ((jget (this).pressed)) (code))
                jset (this).lastPressedCode (code)
                jset (this).keySeen (True)
        else do
            (HashSet.remove ((jget (this).down)) (code)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (HashSet.add ((jget (this).released)) (code))
        pure ()


justPressed :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
justPressed object_ a1 = jmethod object_ "justPressed" (\() -> (justPressed_impl (javaCast object_ :: GDInstructionState))) () a1

justPressed_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
justPressed_super object_ a1 = (justPressed_impl (javaCast object_ :: GDInstructionState)) a1

justPressed_impl :: GDInstructionState -> String -> IO (Bool)
justPressed_impl this !name = do
        (GDInstructionState.hasKey this (jget (this).pressed) name)


held :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
held object_ a1 = jmethod object_ "held" (\() -> (held_impl (javaCast object_ :: GDInstructionState))) () a1

held_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
held_super object_ a1 = (held_impl (javaCast object_ :: GDInstructionState)) a1

held_impl :: GDInstructionState -> String -> IO (Bool)
held_impl this !name = do
        (GDInstructionState.hasKey this (jget (this).down) name)


anyKeyPressed :: (JavaObjectClass this_) => this_ -> IO (Bool)
anyKeyPressed object_ = jmethod object_ "anyKeyPressed" (\() -> (anyKeyPressed_impl (javaCast object_ :: GDInstructionState))) ()

anyKeyPressed_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
anyKeyPressed_super object_ = (anyKeyPressed_impl (javaCast object_ :: GDInstructionState))

anyKeyPressed_impl :: GDInstructionState -> IO (Bool)
anyKeyPressed_impl this = do
        hoisted_N160438 <- (HashSet.isEmpty ((jget (this).down)))
        jpure ((Prelude.not hoisted_N160438))


anyKeyReleased :: (JavaObjectClass this_) => this_ -> IO (Bool)
anyKeyReleased object_ = jmethod object_ "anyKeyReleased" (\() -> (anyKeyReleased_impl (javaCast object_ :: GDInstructionState))) ()

anyKeyReleased_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
anyKeyReleased_super object_ = (anyKeyReleased_impl (javaCast object_ :: GDInstructionState))

anyKeyReleased_impl :: GDInstructionState -> IO (Bool)
anyKeyReleased_impl this = do
        hoisted_N160492 <- (HashSet.isEmpty ((jget (this).released)))
        jpure ((Prelude.not hoisted_N160492))


justReleased :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
justReleased object_ a1 = jmethod object_ "justReleased" (\() -> (justReleased_impl (javaCast object_ :: GDInstructionState))) () a1

justReleased_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
justReleased_super object_ a1 = (justReleased_impl (javaCast object_ :: GDInstructionState)) a1

justReleased_impl :: GDInstructionState -> String -> IO (Bool)
justReleased_impl this !name = do
        (GDInstructionState.hasKey this (jget (this).released) name)


pollsPhysicalKey :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
pollsPhysicalKey object_ a1 = jmethod object_ "pollsPhysicalKey" (\() -> (pollsPhysicalKey_impl (javaCast object_ :: GDInstructionState))) () a1

pollsPhysicalKey_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
pollsPhysicalKey_super object_ a1 = (pollsPhysicalKey_impl (javaCast object_ :: GDInstructionState)) a1

pollsPhysicalKey_impl :: GDInstructionState -> Int -> IO (Bool)
pollsPhysicalKey_impl this !code = do
        jpure (((((code == 32) && (jget (this).pollsSpace))) || (((code == 17) && (jget (this).pollsControl)))))


hasKey :: (JavaObjectClass this_) => this_ -> HashSet.HashSet -> String -> IO (Bool)
hasKey object_ a1 a2 = jmethod object_ "hasKey" (\() -> (hasKey_impl (javaCast object_ :: GDInstructionState))) () a1 a2

hasKey_super :: (JavaObjectClass this_) => this_ -> HashSet.HashSet -> String -> IO (Bool)
hasKey_super object_ a1 a2 = (hasKey_impl (javaCast object_ :: GDInstructionState)) a1 a2

hasKey_impl :: GDInstructionState -> HashSet.HashSet -> String -> IO (Bool)
hasKey_impl this keys !name = do
    javaCatchReturn $ do
        when ((Prelude.length name) == 1) $ do
            letter <- jpure ((Data.Char.toUpper (name Prelude.!! 0)))
            when ((((Prelude.fromIntegral (Prelude.fromEnum letter))) >= (Prelude.fromIntegral (Prelude.fromEnum ('A' :: Char)))) && (((Prelude.fromIntegral (Prelude.fromEnum letter))) <= (Prelude.fromIntegral (Prelude.fromEnum ('Z' :: Char))))) $ do
                jset (this).polledLetters (((jget (this).polledLetters) Data.Bits..|. (jishl 1 ((jint (((Prelude.fromIntegral (Prelude.fromEnum letter))) - (Prelude.fromIntegral (Prelude.fromEnum ('A' :: Char)))))))))
        when (Prelude.map Data.Char.toLower "Add" == Prelude.map Data.Char.toLower name) $ do
            hoisted_N161134 <- (HashSet.contains keys (107))
            javaReturn ((hoisted_N161134 || (jio (HashSet.contains keys (43)))) :: Bool)
        when (Prelude.map Data.Char.toLower "Subtract" == Prelude.map Data.Char.toLower name) $ do
            hoisted_N161259 <- (HashSet.contains keys (109))
            javaReturn ((hoisted_N161259 || (jio (HashSet.contains keys (45)))) :: Bool)
        when ((Prelude.map Data.Char.toLower "LShift" == Prelude.map Data.Char.toLower name) || (Prelude.map Data.Char.toLower "RShift" == Prelude.map Data.Char.toLower name)) $ do
            javaReturn =<< (HashSet.contains keys (16))
        when (Prelude.map Data.Char.toLower "LControl" == Prelude.map Data.Char.toLower name) $ do
            jset (this).pollsControl (True)
            javaReturn =<< (HashSet.contains keys (17))
        when ((Prelude.map Data.Char.toLower "Back" == Prelude.map Data.Char.toLower name) || (Prelude.map Data.Char.toLower "Backspace" == Prelude.map Data.Char.toLower name)) $ do
            javaReturn =<< (HashSet.contains keys (8))
        when ((((Prelude.length name) == 4) && (Data.List.isPrefixOf "Num" name)) && (Data.Char.isDigit (name Prelude.!! 3))) $ do
            javaReturn =<< (HashSet.contains keys ((Prelude.fromIntegral (Prelude.fromEnum (name Prelude.!! 3)))))
        when ((((Prelude.length name) == 7) && (Data.List.isPrefixOf "Numpad" name)) && (Data.Char.isDigit (name Prelude.!! 6))) $ do
            javaReturn =<< (HashSet.contains keys ((Prelude.fromIntegral (Prelude.fromEnum (name Prelude.!! 6)))))
        when (Prelude.map Data.Char.toLower "Escape" == Prelude.map Data.Char.toLower name) $ do
            javaReturn =<< (HashSet.contains keys (27))
        when (Prelude.map Data.Char.toLower "Delete" == Prelude.map Data.Char.toLower name) $ do
            javaReturn =<< (HashSet.contains keys (127))
        when (Prelude.map Data.Char.toLower "Space" == Prelude.map Data.Char.toLower name) $ do
            jset (this).pollsSpace (True)
            javaReturn =<< (HashSet.contains keys (32))
        when (Prelude.map Data.Char.toLower "Up" == Prelude.map Data.Char.toLower name) $ do
            javaReturn =<< (HashSet.contains keys ((Canvas.uP)))
        when (Prelude.map Data.Char.toLower "Down" == Prelude.map Data.Char.toLower name) $ do
            javaReturn =<< (HashSet.contains keys ((Canvas.dOWN)))
        when (Prelude.map Data.Char.toLower "Left" == Prelude.map Data.Char.toLower name) $ do
            javaReturn =<< (HashSet.contains keys ((Canvas.lEFT)))
        when (Prelude.map Data.Char.toLower "Right" == Prelude.map Data.Char.toLower name) $ do
            javaReturn =<< (HashSet.contains keys ((Canvas.rIGHT)))
        when (((Prelude.map Data.Char.toLower "Return" == Prelude.map Data.Char.toLower name) || (Prelude.map Data.Char.toLower "NumpadReturn" == Prelude.map Data.Char.toLower name)) || (Prelude.map Data.Char.toLower "Fire" == Prelude.map Data.Char.toLower name)) $ do
            javaReturn =<< (HashSet.contains keys ((Canvas.kEY_NUM0)))
        jpure (keys) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \code -> javaIteration (pure ()) $ do
            when (((Prelude.length name) == 1) && (((Prelude.fromIntegral (Prelude.fromEnum (Data.Char.toLower (Prelude.toEnum (Prelude.fromIntegral (jget code)) :: Char))))) == ((Prelude.fromIntegral (Prelude.fromEnum (Data.Char.toLower (name Prelude.!! 0))))))) $ do
                javaReturn (True :: Bool)
            when ((((Prelude.length name) == 1) && (((jget code)) >= 32)) && (((jget code)) <= 126)) $ do
                throwIO JavaContinue
            Control.Exception.handle (\(unmapped :: JavaException) -> do
                pure ()
                ) $ do
                when (((jget ((jio (ABToGBUtil.getInstance))).abCanvas) /= javaNull) && (Prelude.map Data.Char.toLower name == Prelude.map Data.Char.toLower (jio (Canvas.getKeyName ((jget ((jio (ABToGBUtil.getInstance))).abCanvas)) ((jget code)))))) $ do
                    javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
beginLinkedPress :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> String -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> Int -> IO (Bool)
beginLinkedPress object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "beginLinkedPress" (\() -> (beginLinkedPress_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6 a7

beginLinkedPress_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> String -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> Int -> IO (Bool)
beginLinkedPress_super object_ a1 a2 a3 a4 a5 a6 a7 = (beginLinkedPress_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6 a7

beginLinkedPress_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> String -> String -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> Int -> IO (Bool)
beginLinkedPress_impl this scene !sourceName !targetName !pointerId slots !sourceSlot !targetSlot = do
    javaCatchReturn $ do
        when ((Prelude.not (jio (HashMap.containsKey ((jget (this).pressedPoints)) (pointerId)))) || (Prelude.not (jio (HashMap.containsKey ((jget (this).touchPoints)) (pointerId))))) $ do
            javaReturn (False :: Bool)
        sources <- (ArrayList.new_)
        Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) scene sourceName sources)
        targets <- (ArrayList.new_)
        Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) scene targetName targets)
        forM_ [(jint ((jio (ArrayList.size sources)) - 1)), (jint ((jio (ArrayList.size sources)) - 1)) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
            hoisted_N164708 <- (ArrayList.get sources index)
            source <- jpure ((javaCast hoisted_N164708 :: GDGameLayer.GDGameLayer))
            when (((((jio (GDGameLayer.isDestroyed source)) || (Prelude.not (jio (GDGameLayer.isVisible source)))) || (Prelude.not (jget (source).sceneLayerVisible))) || (Prelude.not (jio (GDInstructionState.inside_j2 this source (javaCast (jio (HashMap.get ((jget (this).pressedPoints)) (pointerId))) :: GPoint.GPoint))))) || (Prelude.not (jio (GDInstructionState.inside_j2 this source (javaCast (jio (HashMap.get ((jget (this).touchPoints)) (pointerId))) :: GPoint.GPoint))))) $ do
                throwIO JavaContinue
            jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \target -> javaIteration (pure ()) $ do
                (GDGameLayer.isDestroyed ((jget target))) >>= \javaGuardValue_ -> when (javaGuardValue_ || (Prelude.not (((jio (BasicArrayList.contains ((jget (source).linkedGDGameLayerList)) (jget target))) || (jio (BasicArrayList.contains ((jget ((jget target)).linkedGDGameLayerList)) source)))))) $ do
                    throwIO JavaContinue
                hoisted_N165225 <- (LinkedPress.new_4 slots sourceSlot targetSlot (jget (this).releasedGroups))
                Control.Monad.void (ArrayDeque.push ((jget (this).linkedPresses)) (hoisted_N165225))
                Control.Monad.void (HashMap.put ((jget (this).releasedGroups)) sourceName source)
                Control.Monad.void (HashMap.put ((jget (this).releasedGroups)) targetName (jget target))
                jsetIndex slots (sourceSlot) (source)
                jsetIndex slots (targetSlot) ((jget target))
                javaReturn (True :: Bool)
            javaReturn (False :: Bool)
        jpure (False)


endLinkedPress :: (JavaObjectClass this_) => this_ -> IO (())
endLinkedPress object_ = jmethod object_ "endLinkedPress" (\() -> (endLinkedPress_impl (javaCast object_ :: GDInstructionState))) ()

endLinkedPress_super :: (JavaObjectClass this_) => this_ -> IO (())
endLinkedPress_super object_ = (endLinkedPress_impl (javaCast object_ :: GDInstructionState))

endLinkedPress_impl :: GDInstructionState -> IO (())
endLinkedPress_impl this = do
        hoisted_N165872 <- (ArrayDeque.pop ((jget (this).linkedPresses)))
        saved <- jpure ((javaCast hoisted_N165872 :: LinkedPress.LinkedPress))
        jsetIndex ((jget (saved).slots)) ((jget (saved).sourceSlot)) ((jget (saved).previousSource))
        jsetIndex ((jget (saved).slots)) ((jget (saved).targetSlot)) ((jget (saved).previousTarget))
        Control.Monad.void (HashMap.clear ((jget (this).releasedGroups)))
        Control.Monad.void (HashMap.putAll ((jget (this).releasedGroups)) (jget (saved).previousPicks))
        pure ()


-- throws Exception
pickPressedGroup :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> String -> IO (Bool)
pickPressedGroup object_ a1 a2 a3 a4 = jmethod object_ "pickPressedGroup" (\() -> (pickPressedGroup_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4

pickPressedGroup_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> String -> IO (Bool)
pickPressedGroup_super object_ a1 a2 a3 a4 = (pickPressedGroup_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4

pickPressedGroup_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> String -> IO (Bool)
pickPressedGroup_impl this scene game !group !button = do
    javaCatchReturn $ do
        (GDInstructionState.pointerDown_j1 this button) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        (HashMap.values ((jget (this).pressedPoints))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GPoint.GPoint) >>= \start -> javaIteration (pure ()) $ do
            (GDInstructionState.pickGroupAt this scene game group (jio (GPoint.getX ((jget start)))) (jio (GPoint.getY ((jget start))))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
pickGroupAt :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> Int -> Int -> IO (Bool)
pickGroupAt object_ a1 a2 a3 a4 a5 = jmethod object_ "pickGroupAt" (\() -> (pickGroupAt_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

pickGroupAt_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> Int -> Int -> IO (Bool)
pickGroupAt_super object_ a1 a2 a3 a4 a5 = (pickGroupAt_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

pickGroupAt_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> Int -> Int -> IO (Bool)
pickGroupAt_impl this scene game !group !x !y = do
        objects <- (ArrayList.new_)
        Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) scene group objects)
        (ArrayList.isEmpty objects) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) game group objects)
        rectangles <- (RectangleCollisionUtil.getInstance)
        forM_ [(jint ((jio (ArrayList.size objects)) - 1)), (jint ((jio (ArrayList.size objects)) - 1)) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
            hoisted_N166842 <- (ArrayList.get objects index)
            anyType <- jpure ((javaCast hoisted_N166842 :: GDGameLayer.GDGameLayer))
            when ((((Prelude.not (jio (GDGameLayer.isDestroyed anyType))) && (jio (GDInstructionState.layerVisible this (jget ((jget (anyType).gdObject)).gdLayerName)))) && (jio (RectangleCollisionUtil.isInside rectangles (jio (GDGameLayer.getXP anyType)) (jio (GDGameLayer.getYP anyType)) (jio (GDGameLayer.getX2 anyType)) (jio (GDGameLayer.getY2 anyType)) (jio (GDInstructionState.groupCoordinate this anyType x True)) (jio (GDInstructionState.groupCoordinate this anyType y False))))) && (((Prelude.not (jio (HashMap.containsKey ((jget (this).releasedGroups)) group))) || ((jio (GDGameLayer.getZP (((javaCast (jio (HashMap.get ((jget (this).releasedGroups)) group)) :: GDGameLayer.GDGameLayer))))) < (jio (GDGameLayer.getZP anyType)))))) $ do
                Control.Monad.void (HashMap.put ((jget (this).releasedGroups)) group anyType)
        (HashMap.containsKey ((jget (this).releasedGroups)) group)


groupPick :: (JavaObjectClass this_) => this_ -> String -> IO (GDGameLayer.GDGameLayer)
groupPick object_ a1 = jmethod object_ "groupPick" (\() -> (groupPick_impl (javaCast object_ :: GDInstructionState))) () a1

groupPick_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDGameLayer.GDGameLayer)
groupPick_super object_ a1 = (groupPick_impl (javaCast object_ :: GDInstructionState)) a1

groupPick_impl :: GDInstructionState -> String -> IO (GDGameLayer.GDGameLayer)
groupPick_impl this !group = do
        hoisted_N167661 <- (HashMap.get ((jget (this).releasedGroups)) group)
        jpure ((javaCast hoisted_N167661 :: GDGameLayer.GDGameLayer))


endGroupPick :: (JavaObjectClass this_) => this_ -> String -> IO (())
endGroupPick object_ a1 = jmethod object_ "endGroupPick" (\() -> (endGroupPick_impl (javaCast object_ :: GDInstructionState))) () a1

endGroupPick_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
endGroupPick_super object_ a1 = (endGroupPick_impl (javaCast object_ :: GDInstructionState)) a1

endGroupPick_impl :: GDInstructionState -> String -> IO (())
endGroupPick_impl this !group = do
        Control.Monad.void (HashMap.remove ((jget (this).releasedGroups)) group)
        pure ()


-- throws Exception
deleteGroupPick :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
deleteGroupPick object_ a1 = jmethod object_ "deleteGroupPick" (\() -> (deleteGroupPick_impl (javaCast object_ :: GDInstructionState))) () a1

deleteGroupPick_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
deleteGroupPick_super object_ a1 = (deleteGroupPick_impl (javaCast object_ :: GDInstructionState)) a1

deleteGroupPick_impl :: GDInstructionState -> String -> IO (Bool)
deleteGroupPick_impl this !group = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).releasedGroups)) group) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        hoisted_N167943 <- (HashMap.get ((jget (this).releasedGroups)) group)
        picked <- jpure ((javaCast hoisted_N167943 :: GDGameLayer.GDGameLayer))
        (GDGameLayer.isDestroyed picked) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (GDGameLayer.setDestroyed picked True)
        jpure (True)


-- throws Exception
pickAt :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Int -> IO (Int)
pickAt object_ a1 a2 a3 = jmethod object_ "pickAt" (\() -> (pickAt_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

pickAt_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Int -> IO (Int)
pickAt_super object_ a1 a2 a3 = (pickAt_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

pickAt_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> Int -> Int -> IO (Int)
pickAt_impl this layers !x !y = do
        rectangles <- (RectangleCollisionUtil.getInstance)
        selected <- newIORef =<< jpure ((Prelude.negate 1) :: Int)
        top <- newIORef =<< jpure (((-2147483648) :: Int) :: Int)
        forM_ [(jint ((jio (BasicArrayList.size layers)) - 1)), (jint ((jio (BasicArrayList.size layers)) - 1)) + (-1) .. 0] $ \i -> javaIteration (pure ()) $ do
            hoisted_N168299 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N168299 :: GDGameLayer.GDGameLayer))
            when ((((jio (GDInstructionState.layerVisible this (jget ((jget (layer).gdObject)).gdLayerName))) && ((((jget selected) < 0) || ((jio (GDGameLayer.getZP layer)) > (jget top))))) && (Prelude.not (jio (GDGameLayer.isDestroyed layer)))) && (jio (RectangleCollisionUtil.isInside rectangles (jio (GDGameLayer.getXP layer)) (jio (GDGameLayer.hitTop layer)) (jio (GDGameLayer.getX2 layer)) (jio (GDGameLayer.hitBottom layer)) (jio (GDInstructionState.groupCoordinate this layer x True)) (jio (GDInstructionState.groupCoordinate this layer y False))))) $ do
                jset selected (i)
                assignedValue <- (GDGameLayer.getZP layer)
                jset top (assignedValue)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget selected)) :: Int32) :: Int))


-- throws Exception
selectedLayers :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> Int -> IO (JavaArray (GDGameLayer.GDGameLayer))
selectedLayers object_ a1 a2 a3 = jmethod object_ "selectedLayers" (\() -> (selectedLayers_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

selectedLayers_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> Int -> IO (JavaArray (GDGameLayer.GDGameLayer))
selectedLayers_super object_ a1 a2 a3 = (selectedLayers_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

selectedLayers_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> String -> Int -> IO (JavaArray (GDGameLayer.GDGameLayer))
selectedLayers_impl this scene !name !node = do
        layers <- (ArrayList.new_)
        Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) scene name layers)
        Control.Monad.void (GDInstanceSelection.restrict ((jio (GDInstructionState.picks this node))) layers)
        hoisted_N169342 <- (ArrayList.toArray layers (javaCast (jnewArray (0) javaNull :: JavaArray (GDGameLayer.GDGameLayer)) :: JavaArray (JavaObject)))
        jpure ((javaCast ((javaCast hoisted_N169342 :: JavaArray (GDGameLayer.GDGameLayer))) :: JavaArray (GDGameLayer.GDGameLayer)))


picks :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstanceSelection.GDInstanceSelection)
picks object_ a1 = jmethod object_ "picks" (\() -> (picks_impl (javaCast object_ :: GDInstructionState))) () a1

picks_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GDInstanceSelection.GDInstanceSelection)
picks_super object_ a1 = (picks_impl (javaCast object_ :: GDInstructionState)) a1

picks_impl :: GDInstructionState -> Int -> IO (GDInstanceSelection.GDInstanceSelection)
picks_impl this !node = do
        (HashMap.containsKey ((jget (this).instancePicks)) (node)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N169645 <- (GDInstanceSelection.new_)
            Control.Monad.void (HashMap.put ((jget (this).instancePicks)) (node) (hoisted_N169645))
        hoisted_N169670 <- (HashMap.get ((jget (this).instancePicks)) (node))
        jpure ((javaCast hoisted_N169670 :: GDInstanceSelection.GDInstanceSelection))


isPicked :: (JavaObjectClass this_) => this_ -> Int -> GDGameLayer.GDGameLayer -> IO (Bool)
isPicked object_ a1 a2 = jmethod object_ "isPicked" (\() -> (isPicked_impl (javaCast object_ :: GDInstructionState))) () a1 a2

isPicked_super :: (JavaObjectClass this_) => this_ -> Int -> GDGameLayer.GDGameLayer -> IO (Bool)
isPicked_super object_ a1 a2 = (isPicked_impl (javaCast object_ :: GDInstructionState)) a1 a2

isPicked_impl :: GDInstructionState -> Int -> GDGameLayer.GDGameLayer -> IO (Bool)
isPicked_impl this !node layer = do
        (GDInstanceSelection.includes ((jio (GDInstructionState.picks this node))) layer)


-- throws Exception
pickedLayer :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> Int -> IO (GDGameLayer.GDGameLayer)
pickedLayer object_ a1 a2 a3 = jmethod object_ "pickedLayer" (\() -> (pickedLayer_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

pickedLayer_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> String -> Int -> IO (GDGameLayer.GDGameLayer)
pickedLayer_super object_ a1 a2 a3 = (pickedLayer_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

pickedLayer_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> String -> Int -> IO (GDGameLayer.GDGameLayer)
pickedLayer_impl this scene !name !node = do
    javaCatchReturn $ do
        candidates <- (ArrayList.new_)
        Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) scene name candidates)
        jpure (candidates) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            (GDInstructionState.isPicked this node (jget layer)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn ((jget layer))
        javaThrow ((JavaException "IllegalStateException" (jconcatStrings [("No selected instance of "), (name)])))


finishFrame :: (JavaObjectClass this_) => this_ -> IO (())
finishFrame object_ = jmethod object_ "finishFrame" (\() -> (finishFrame_impl (javaCast object_ :: GDInstructionState))) ()

finishFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
finishFrame_super object_ = (finishFrame_impl (javaCast object_ :: GDInstructionState))

finishFrame_impl :: GDInstructionState -> IO (())
finishFrame_impl this = do
        Control.Monad.void (HashSet.clear ((jget (this).cancelledDrags)))
        Control.Monad.void (GDRelativePointer.finishFrame ((jget (this).relativePointer)))
        Control.Monad.void (HashMap.clear ((jget (this).nearestByNode)))
        (HashMap.values ((jget (this).instancePicks))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDInstanceSelection.GDInstanceSelection) >>= \selection -> javaIteration (pure ()) $ do
            Control.Monad.void (GDInstanceSelection.reset ((jget selection)))
        jset (this).touchStarted (False)
        Control.Monad.void (ArrayList.clear ((jget (this).touchStarts)))
        Control.Monad.void (HashSet.clear ((jget (this).touchEnds)))
        Control.Monad.void (HashSet.clear ((jget (this).droppedField)))
        Control.Monad.void (HashMap.clear ((jget (this).eventNumbers)))
        Control.Monad.void (ArrayList.clear ((jget (this).clickStarts)))
        Control.Monad.void (ArrayList.clear ((jget (this).clickEnds)))
        jset (this).clickedObject (jforceString (""))
        jset (this).resumed (False)
        Control.Monad.void (HashSet.clear ((jget (this).pressed)))
        Control.Monad.void (HashSet.clear ((jget (this).released)))
        Control.Monad.void (HashSet.clear ((jget (this).releasedControllers)))
        Control.Monad.void (HashMap.clear ((jget (this).controllerPresses)))
        Control.Monad.void (HashMap.clear ((jget (this).controllerReleases)))
        jset (this).sceneStarted (False)
        pure ()


setLoopIndex :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (())
setLoopIndex object_ a1 a2 = jmethod object_ "setLoopIndex" (\() -> (setLoopIndex_impl (javaCast object_ :: GDInstructionState))) () a1 a2

setLoopIndex_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (())
setLoopIndex_super object_ a1 a2 = (setLoopIndex_impl (javaCast object_ :: GDInstructionState)) a1 a2

setLoopIndex_impl :: GDInstructionState -> String -> Int -> IO (())
setLoopIndex_impl this !key !index = do
        Control.Monad.void (HashMap.put ((jget (this).eventNumbers)) key (Prelude.realToFrac (Prelude.fromIntegral index) :: Double))
        pure ()


eventNumber :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
eventNumber object_ a1 = jmethod object_ "eventNumber" (\() -> (eventNumber_impl (javaCast object_ :: GDInstructionState))) () a1

eventNumber_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
eventNumber_super object_ a1 = (eventNumber_impl (javaCast object_ :: GDInstructionState)) a1

eventNumber_impl :: GDInstructionState -> String -> IO (Int)
eventNumber_impl this !key = do
        hoisted_N171076 <- (HashMap.getOrDefault ((jget (this).eventNumbers)) key (Prelude.realToFrac (0.0) :: Double))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.truncate ((javaCast hoisted_N171076 :: Double)))) :: Int32) :: Int))


structureNumber :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (Int)
structureNumber object_ a1 a2 a3 = jmethod object_ "structureNumber" (\() -> (structureNumber_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

structureNumber_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (Int)
structureNumber_super object_ a1 a2 a3 = (structureNumber_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

structureNumber_impl :: GDInstructionState -> String -> String -> String -> IO (Int)
structureNumber_impl this !array !index !key = do
        hoisted_N171250 <- (GDInstructionState.eventNumber this index)
        path <- jpure ((jconcatStrings [(array), ("["), (javaToString hoisted_N171250), ("]."), (key)]))
        hoisted_N171339 <- (HashMap.getOrDefault ((jget (this).structureStrings)) path "0")
        hoisted_N171319 <- (jparseDouble (javaCast hoisted_N171339 :: String))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i hoisted_N171319)) :: Int32) :: Int))


-- throws Exception
readText :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (String)
readText object_ a1 a2 a3 = jmethod object_ "readText" (\() -> (readText_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

readText_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (String)
readText_super object_ a1 a2 a3 = (readText_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

readText_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (String)
readText_impl this scene game !expression = do
        (GDInstructionOperands.text ((jio (GDInstructionOperands.new_2 scene game))) expression)


-- throws Exception
readColor :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Int)
readColor object_ a1 a2 a3 = jmethod object_ "readColor" (\() -> (readColor_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

readColor_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Int)
readColor_super object_ a1 a2 a3 = (readColor_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

readColor_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Int)
readColor_impl this scene game !expression = do
        hoisted_N171709 <- (GDInstructionState.readText this scene game expression)
        hoisted_N171691 <- (GDRichText.rgb (hoisted_N171709))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((0xff000000 - 0x100000000) Data.Bits..|. hoisted_N171691)) :: Int32) :: Int))


-- throws Exception
readNumber :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Int)
readNumber object_ a1 a2 a3 = jmethod object_ "readNumber" (\() -> (readNumber_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

readNumber_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Int)
readNumber_super object_ a1 a2 a3 = (readNumber_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

readNumber_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Int)
readNumber_impl this scene game !expression = do
        hoisted_N171880 <- (GDInstructionState.readDecimal this scene game expression)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i hoisted_N171880)) :: Int32) :: Int))


-- throws Exception
readDecimal :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Double)
readDecimal object_ a1 a2 a3 = jmethod object_ "readDecimal" (\() -> (readDecimal_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

readDecimal_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Double)
readDecimal_super object_ a1 a2 a3 = (readDecimal_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

readDecimal_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Double)
readDecimal_impl this scene game !expression = do
        (GDInstructionOperands.number ((jio (GDInstructionOperands.new_2 scene game))) expression)


-- throws Exception
repeatExtensionCount :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> GDNode.GDNode -> String -> IO (Int)
repeatExtensionCount object_ a1 a2 a3 a4 = jmethod object_ "repeatExtensionCount" (\() -> (repeatExtensionCount_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4

repeatExtensionCount_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> GDNode.GDNode -> String -> IO (Int)
repeatExtensionCount_super object_ a1 a2 a3 a4 = (repeatExtensionCount_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4

repeatExtensionCount_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> GDNode.GDNode -> String -> IO (Int)
repeatExtensionCount_impl this scene game expression !argument = do
        operands <- (GDInstructionOperands.new_2 scene game)
        args <- jpure ((if (Prelude.null argument) then (jnewArray (1) javaNull) else (jarrayFromList [(jtoObject ""), (jtoObject (Prelude.realToFrac (jio (GDInstructionOperands.number operands argument)) :: Double))])))
        Control.Monad.void (GDNode.processExtensionParams expression args (jnewArray ((jlength args)) 0 :: JavaArray (Int)) (jnewArray ((jlength args)) 0 :: JavaArray (Int64)) (jnewArray ((jlength args)) 0.0 :: JavaArray (Float)))
        hoisted_N172625 <- (GDNode.getReturnValue expression)
        (Number.intValue (((javaCast hoisted_N172625 :: Number.Number))))


-- throws Exception
repeatCount :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Int)
repeatCount object_ a1 a2 a3 = jmethod object_ "repeatCount" (\() -> (repeatCount_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

repeatCount_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Int)
repeatCount_super object_ a1 a2 a3 = (repeatCount_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

repeatCount_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> String -> IO (Int)
repeatCount_impl this scene game !expression = do
        hoisted_N172800 <- (GDInstructionOperands.number ((jio (GDInstructionOperands.new_2 scene game))) expression)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i hoisted_N172800)) :: Int32) :: Int))


-- throws Exception
sineMotion :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Int64 -> IO (())
sineMotion object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 = jmethod object_ "sineMotion" (\() -> (sineMotion_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11

sineMotion_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Int64 -> IO (())
sineMotion_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 = (sineMotion_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11

sineMotion_impl :: GDInstructionState -> BasicArrayList.BasicArrayList -> String -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Int64 -> IO (())
sineMotion_impl this layers !behavior !x !y !horizontal !vertical !speedX !speedY !phaseX !phaseY !elapsed = do
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N173079 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N173079 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed layer) >>= \javaGuardValue_ -> when (javaGuardValue_ || (Prelude.not (jio (GDInstructionState.enabled this layer behavior)))) $ do
                throwIO JavaContinue
            (WeakHashMap.containsKey ((jget (this).oscillations)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                initial <- jpure (((x == ((0 :: Double))) && (y == ((0 :: Double)))))
                Control.Monad.void (WeakHashMap.put ((jget (this).oscillations)) layer (jarrayFromList [(if initial then (Prelude.fromIntegral (jio (GDObject.x ((jget (layer).gdObject))))) else x), (if initial then (Prelude.fromIntegral (jio (GDObject.y ((jget (layer).gdObject))))) else y), phaseX, phaseY] :: JavaArray Double))
            hoisted_N173586 <- (WeakHashMap.get ((jget (this).oscillations)) layer)
            location <- jpure ((javaCast hoisted_N173586 :: JavaArray (Double)))
            left <- jpure ((if (horizontal == ((0 :: Double))) then (jio (GDObject.x ((jget (layer).gdObject)))) else (jint (Prelude.fromIntegral (jroundd ((jindex location (0)) + ((Prelude.cos ((jindex location (2)) * pi / 180)) * horizontal)))))))
            top <- jpure ((if (vertical == ((0 :: Double))) then (jio (GDObject.y ((jget (layer).gdObject)))) else (jint (Prelude.fromIntegral (jroundd ((jindex location (1)) + ((Prelude.sin ((jindex location (3)) * pi / 180)) * vertical)))))))
            hoisted_N174131 <- (GDGameLayer.getZP layer)
            Control.Monad.void (GDGameLayer.setPosition layer left top (hoisted_N174131))
            Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
            jsetIndex location (2) (((let { remainderLeft_ = (((jindex location (2)) + ((speedX * ((Prelude.fromIntegral elapsed))) * 0.001))); remainderRight_ = ((360 :: Double)) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
            jsetIndex location (3) (((let { remainderLeft_ = (((jindex location (3)) + ((speedY * ((Prelude.fromIntegral elapsed))) * 0.001))); remainderRight_ = ((360 :: Double)) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
        pure ()


-- throws Exception
attached :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
attached object_ a1 a2 = jmethod object_ "attached" (\() -> (attached_impl (javaCast object_ :: GDInstructionState))) () a1 a2

attached_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
attached_super object_ a1 a2 = (attached_impl (javaCast object_ :: GDInstructionState)) a1 a2

attached_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
attached_impl this child base_ = do
        hoisted_N174792 <- (WeakHashMap.containsKey ((jget (this).attachments)) child)
        jpure (((hoisted_N174792 && ((jget (((javaCast (jio (WeakHashMap.get ((jget (this).attachments)) child)) :: Attachment.Attachment))).base_) == base_)) && (Prelude.not (jio (GDGameLayer.isDestroyed base_)))))


stick_j2 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
stick_j2 object_ a1 a2 = jmethod object_ "stick_2" (\() -> (stick_j2_impl (javaCast object_ :: GDInstructionState))) () a1 a2

stick_j2_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
stick_j2_super object_ a1 a2 = (stick_j2_impl (javaCast object_ :: GDInstructionState)) a1 a2

stick_j2_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
stick_j2_impl this child base_ = do
        when (child /= base_) $ do
            hoisted_N177667 <- (Attachment.new_2 child base_)
            Control.Monad.void (WeakHashMap.put ((jget (this).attachments)) child (hoisted_N177667))
        pure ()

-- The Java overloads of stick by their parameter count
class JArity_GDInstructionState_stick f_ where
    stick :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (String), a3 ~ (Bool), r_ ~ (Double)) => JArity_GDInstructionState_stick (this_ -> a1 -> a2 -> a3 -> IO r_) where
    stick = stick_j3
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (GDGameLayer.GDGameLayer), r_ ~ (())) => JArity_GDInstructionState_stick (this_ -> a1 -> a2 -> IO r_) where
    stick = stick_j2


unstick :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
unstick object_ a1 = jmethod object_ "unstick" (\() -> (unstick_impl (javaCast object_ :: GDInstructionState))) () a1

unstick_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
unstick_super object_ a1 = (unstick_impl (javaCast object_ :: GDInstructionState)) a1

unstick_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
unstick_impl this child = do
        Control.Monad.void (WeakHashMap.remove ((jget (this).attachments)) child)
        pure ()


-- throws Exception
updateAttachments :: (JavaObjectClass this_) => this_ -> IO (())
updateAttachments object_ = jmethod object_ "updateAttachments" (\() -> (updateAttachments_impl (javaCast object_ :: GDInstructionState))) ()

updateAttachments_super :: (JavaObjectClass this_) => this_ -> IO (())
updateAttachments_super object_ = (updateAttachments_impl (javaCast object_ :: GDInstructionState))

updateAttachments_impl :: GDInstructionState -> IO (())
updateAttachments_impl this = do
        (WeakHashMap.isEmpty ((jget (this).attachments))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            (WeakHashMap.keySet ((jget (this).attachments))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \child -> javaIteration (pure ()) $ do
                hoisted_N177933 <- (WeakHashMap.get ((jget (this).attachments)) (jget child))
                attachment <- jpure ((javaCast hoisted_N177933 :: Attachment.Attachment))
                when ((Prelude.not (jio (GDGameLayer.isDestroyed ((jget child))))) && (Prelude.not (jio (GDGameLayer.isDestroyed ((jget (attachment).base_)))))) $ do
                    Control.Monad.void (Attachment.apply attachment (jget child))
        pure ()


registerPlacementDepth :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Int -> Bool -> IO (())
registerPlacementDepth object_ a1 a2 a3 = jmethod object_ "registerPlacementDepth" (\() -> (registerPlacementDepth_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

registerPlacementDepth_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Int -> Bool -> IO (())
registerPlacementDepth_super object_ a1 a2 a3 = (registerPlacementDepth_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

registerPlacementDepth_impl :: GDInstructionState -> GDObject.GDObject -> Int -> Bool -> IO (())
registerPlacementDepth_impl this anyType !logicalDepth !zeroDefault = do
        layer <- jpure ((jget (anyType).gdLayerName))
        offset <- jpure ((jint ((jget (anyType).zOrder) - logicalDepth)))
        jset (anyType).placementDepthBase (offset)
        Control.Monad.void (HashMap.put ((jget (this).depthOffsets)) layer (offset))
        next <- jpure ((if zeroDefault then offset else (if ((jget (anyType).zOrder) == (2147483647 :: Int)) then (2147483647 :: Int) else (jint ((jget (anyType).zOrder) + 1)))))
        when ((Prelude.not (jio (HashMap.containsKey ((jget (this).creationDepths)) layer))) || (next > ((javaCast (jio (HashMap.get ((jget (this).creationDepths)) layer)) :: Int)))) $ do
            Control.Monad.void (HashMap.put ((jget (this).creationDepths)) layer (next))
        pure ()


layerDepthOffset :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
layerDepthOffset object_ a1 = jmethod object_ "layerDepthOffset" (\() -> (layerDepthOffset_impl (javaCast object_ :: GDInstructionState))) () a1

layerDepthOffset_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
layerDepthOffset_super object_ a1 = (layerDepthOffset_impl (javaCast object_ :: GDInstructionState)) a1

layerDepthOffset_impl :: GDInstructionState -> String -> IO (Int)
layerDepthOffset_impl this !layer = do
        hoisted_N179021 <- (HashMap.getOrDefault ((jget (this).depthOffsets)) layer ((if (Prelude.null layer) then 200 else 0)))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((javaCast hoisted_N179021 :: Int))) :: Int32) :: Int))


creationDepth :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
creationDepth object_ a1 = jmethod object_ "creationDepth" (\() -> (creationDepth_impl (javaCast object_ :: GDInstructionState))) () a1

creationDepth_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
creationDepth_super object_ a1 = (creationDepth_impl (javaCast object_ :: GDInstructionState)) a1

creationDepth_impl :: GDInstructionState -> String -> IO (Int)
creationDepth_impl this !layer = do
        hoisted_N179225 <- (GDInstructionState.layerDepthOffset this layer)
        hoisted_N179177 <- (HashMap.getOrDefault ((jget (this).creationDepths)) layer ((hoisted_N179225)))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((javaCast hoisted_N179177 :: Int))) :: Int32) :: Int))


-- throws Exception
sortByY :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
sortByY object_ a1 = jmethod object_ "sortByY" (\() -> (sortByY_impl (javaCast object_ :: GDInstructionState))) () a1

sortByY_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
sortByY_super object_ a1 = (sortByY_impl (javaCast object_ :: GDInstructionState)) a1

sortByY_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
sortByY_impl this layer = do
        hoisted_N179383 <- jpure ((jget ((jget (layer).gdObject)).placementDepthBase))
        hoisted_N179414 <- (GDGameLayer.getYP layer)
        depth <- jpure ((jint (hoisted_N179383 + hoisted_N179414)))
        when (depth /= (jio (GDGameLayer.getZP layer))) $ do
            jset ((jget (layer).gdObject)).zOrder (depth)
            hoisted_N179560 <- (GDGameLayer.getXP layer)
            hoisted_N179579 <- (GDGameLayer.getYP layer)
            Control.Monad.void (GDGameLayer.setPosition layer (hoisted_N179560) (hoisted_N179579) depth)
            Control.Monad.void (GDInstructionState.updateDepth this layer)
        pure ()


-- throws Exception
updateDepth :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateDepth object_ a1 = jmethod object_ "updateDepth" (\() -> (updateDepth_impl (javaCast object_ :: GDInstructionState))) () a1

updateDepth_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
updateDepth_super object_ a1 = (updateDepth_impl (javaCast object_ :: GDInstructionState)) a1

updateDepth_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
updateDepth_impl this layer = do
        readIORef (this).initialDepthChecked >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (this).initialDepthPending (True)
        Control.Monad.void (AllBinaryGameLayerManager.update ((jget (this).layerManager)) (javaCast layer))
        pure ()


-- throws Exception
initializeDepthOrder :: (JavaObjectClass this_) => this_ -> IO (())
initializeDepthOrder object_ = jmethod object_ "initializeDepthOrder" (\() -> (initializeDepthOrder_impl (javaCast object_ :: GDInstructionState))) ()

initializeDepthOrder_super :: (JavaObjectClass this_) => this_ -> IO (())
initializeDepthOrder_super object_ = (initializeDepthOrder_impl (javaCast object_ :: GDInstructionState))

initializeDepthOrder_impl :: GDInstructionState -> IO (())
initializeDepthOrder_impl this = do
    javaCatchReturn $ do
        count <- (AllBinaryGameLayerManager.getSize ((jget (this).layerManager)))
        when (count == 0) $ do
            javaReturn (())
        previous <- newIORef =<< jpure ((2147483647 :: Int) :: Int)
        forM_ [0 .. count - 1] $ \i -> javaIteration (pure ()) $ do
            when (javaInstanceOf (jio (AllBinaryGameLayerManager.getLayerAt ((jget (this).layerManager)) i)) "AllBinaryLayer") $ do
                hoisted_N180084 <- (AllBinaryGameLayerManager.getLayerAt ((jget (this).layerManager)) i)
                item <- jpure ((javaCast hoisted_N180084 :: AllBinaryLayer.AllBinaryLayer))
                (AllBinaryLayer.getZP item) >>= \javaGuardValue_ -> if (javaGuardValue_ > (jget previous)) then do
                    Control.Monad.void (AllBinaryGameLayerManager.update ((jget (this).layerManager)) item)
                else do
                    assignedValue <- (AllBinaryLayer.getZP item)
                    jset previous (assignedValue)
        jset (this).initialDepthChecked (True)
        jset (this).initialDepthPending (False)
    pure ()


-- throws Exception
update :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> IO (())
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDInstructionState))) () a1

update_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> IO (())
update_super object_ a1 = (update_impl (javaCast object_ :: GDInstructionState)) a1

update_impl :: GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> IO (())
update_impl this scene = do
        (HashMap.isEmpty ((jget (this).shadows))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            trails <- (Collection.iterator ((jio (HashMap.values ((jget (this).shadows))))))
            fix $ \loop -> pure () >>= \() -> (Iterator.hasNext trails) >>= \javaGuardValue_ -> when javaGuardValue_ $ javaIteration (loop) $ do
                (GDShadowClones.expired (((javaCast (jio (Iterator.next trails)) :: GDShadowClones.GDShadowClones)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (Iterator.remove trails)
        readIORef (this).initialDepthPending >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDInstructionState.initializeDepthOrder this)
        Control.Monad.void (GDInstructionState.resumeDueCalls this)
        Control.Monad.void (GDPositionTweens.update ((jget (this).tweens)) (jget (this).sceneMillis))
        Control.Monad.void (GDInstructionState.finishDragReturns this)
        now <- jcurrentTimeMillis
        forM_ [(jint ((jio (ArrayList.size ((jget (this).fades)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).fades)))) - 1)) + (-1) .. 0] $ \i -> javaIteration (pure ()) $ do
            (Fade.step (((javaCast (jio (ArrayList.get ((jget (this).fades)) i)) :: Fade.Fade))) now) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (ArrayList.remove ((jget (this).fades)) i)
        response <- newIORef =<< jpure (javaNull)
        fix $ \loop -> pure () >>= \() -> when (((jassign response ((javaCast (jio (ConcurrentLinkedQueue.poll ((jget (this).responses)))) :: Response.Response)))) /= javaNull) $ javaIteration (loop) $ do
            readIORef ((jget response)).generation >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget (this).generation)) $ do
                Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) scene (jget ((jget response)).destination) (jget ((jget response)).body))
                jpure ((jget ((jget response)).continuation)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \action -> javaIteration (pure ()) $ do
                    Control.Monad.void (GDNode.process ((jget action)))
        pure ()


-- throws Exception
channel_j5 :: (JavaObjectClass this_) => this_ -> GDGlobals.GDGlobals -> Int -> String -> Int -> Double -> IO (())
channel_j5 object_ a1 a2 a3 a4 a5 = jmethod object_ "channel_5" (\() -> (channel_j5_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5

channel_j5_super :: (JavaObjectClass this_) => this_ -> GDGlobals.GDGlobals -> Int -> String -> Int -> Double -> IO (())
channel_j5_super object_ a1 a2 a3 a4 a5 = (channel_j5_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5

channel_j5_impl :: GDInstructionState -> GDGlobals.GDGlobals -> Int -> String -> Int -> Double -> IO (())
channel_j5_impl this game !index !action !volume !seconds = do
    javaCatchReturn $ do
        when (("FadeMusicVolume" == action) || ("FadeSoundVolume" == action)) $ do
            channels <- jpure ((if ("FadeSoundVolume" == action) then (jget (game).soundChannels) else (jget (game).musicChannels)))
            (HashMap.containsKey channels (index)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn (())
            forM_ [(jint ((jio (ArrayList.size ((jget (this).fades)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).fades)))) - 1)) + (-1) .. 0] $ \j -> javaIteration (pure ()) $ do
                hoisted_N183119 <- (ArrayList.get ((jget (this).fades)) j)
                current <- jpure ((javaCast hoisted_N183119 :: Fade.Fade))
                when (((jget (current).channels) == channels) && ((jget (current).index) == index)) $ do
                    Control.Monad.void (ArrayList.remove ((jget (this).fades)) j)
            fade <- (Fade.new_4 channels index volume (jd2l ((seconds * ((1000 :: Double))))))
            (Fade.step fade (jio jcurrentTimeMillis)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (ArrayList.add ((jget (this).fades)) fade)
            javaReturn (())
        music <- jpure ((("PauseMusicChannel" == action) || ("ResumeMusicChannel" == action)))
        hoisted_N183744 <- (HashMap.get (((if music then (jget (game).musicChannels) else (jget (game).soundChannels)))) (index))
        sound <- jpure ((javaCast hoisted_N183744 :: Channel.Channel))
        when (sound == javaNull) $ do
            javaReturn (())
        if (("PauseSoundCanal" == action) || ("PauseMusicChannel" == action)) then do
            readIORef (sound).paused >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (PlayerComposite.stop ((jget (sound).player)))
                jset (sound).paused (True)
        else readIORef (sound).paused >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            pausedAt <- (PlayerComposite.getMediaTime ((jget (sound).player)))
            if (pausedAt > ((0 :: Int64))) then do
                Control.Monad.void (PlayerComposite.setMediaTime ((jget (sound).player)) pausedAt)
                Control.Monad.void (Player.start ((jio (PlayerComposite.getPlayerP ((jget (sound).player))))))
            else do
                Control.Monad.void (PlayerComposite.start ((jget (sound).player)))
            jset (sound).paused (False)
    pure ()

-- The Java overloads of channel by their parameter count
class JArity_GDInstructionState_channel f_ where
    channel :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), a3 ~ (Int), r_ ~ (Int)) => JArity_GDInstructionState_channel (this_ -> a1 -> a2 -> a3 -> IO r_) where
    channel = channel_j3
instance (JavaObjectClass this_, a1 ~ (GDGlobals.GDGlobals), a2 ~ (Int), a3 ~ (String), a4 ~ (Int), a5 ~ (Double), r_ ~ (())) => JArity_GDInstructionState_channel (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> IO r_) where
    channel = channel_j5


effects_Method :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (HashMap.HashMap)
effects_Method object_ a1 = jmethod object_ "effects" (\() -> (effects_Method_impl (javaCast object_ :: GDInstructionState))) () a1

effects_Method_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (HashMap.HashMap)
effects_Method_super object_ a1 = (effects_Method_impl (javaCast object_ :: GDInstructionState)) a1

effects_Method_impl :: GDInstructionState -> GDGameLayer.GDGameLayer -> IO (HashMap.HashMap)
effects_Method_impl this layer = do
        (WeakHashMap.containsKey ((jget (this).effects)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N184605 <- (HashMap.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).effects)) layer (hoisted_N184605))
        hoisted_N184649 <- (WeakHashMap.get ((jget (this).effects)) layer)
        jpure ((javaCast hoisted_N184649 :: HashMap.HashMap))


-- throws Exception
deleteStorage :: (JavaObjectClass this_) => this_ -> String -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
deleteStorage object_ a1 a2 = jmethod object_ "deleteStorage" (\() -> (deleteStorage_impl (javaCast object_ :: GDInstructionState))) () a1 a2

deleteStorage_super :: (JavaObjectClass this_) => this_ -> String -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
deleteStorage_super object_ a1 a2 = (deleteStorage_impl (javaCast object_ :: GDInstructionState)) a1 a2

deleteStorage_impl :: GDInstructionState -> String -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
deleteStorage_impl this !name client = do
        storageFile <- (JSONPersistance.new_1 name)
        Control.Monad.void (JSONPersistance.loadAll_j1 storageFile client)
        Control.Monad.void (JSONPersistance.deleteAll storageFile client)
        Control.Monad.void (GDInstructionState.unloadStorage this name)
        pure ()


unloadStorage :: (JavaObjectClass this_) => this_ -> String -> IO (())
unloadStorage object_ a1 = jmethod object_ "unloadStorage" (\() -> (unloadStorage_impl (javaCast object_ :: GDInstructionState))) () a1

unloadStorage_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
unloadStorage_super object_ a1 = (unloadStorage_impl (javaCast object_ :: GDInstructionState)) a1

unloadStorage_impl :: GDInstructionState -> String -> IO (())
unloadStorage_impl this !name = do
        Control.Monad.void (HashMap.remove ((jget (this).storage)) name)
        pure ()


-- throws Exception
storeValue :: (JavaObjectClass this_, JavaObjectClass o4) => this_ -> String -> JSONObject.JSONObject -> String -> o4 -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
storeValue object_ a1 a2 a3 a4 a5 = jmethod object_ "storeValue" (\() -> (storeValue_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 (jtoObject a4) a5

storeValue_super :: (JavaObjectClass this_, JavaObjectClass o4) => this_ -> String -> JSONObject.JSONObject -> String -> o4 -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
storeValue_super object_ a1 a2 a3 a4 a5 = (storeValue_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 (jtoObject a4) a5

storeValue_impl :: GDInstructionState -> String -> JSONObject.JSONObject -> String -> JavaObject -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
storeValue_impl this !name record !path valueObject_ client = do
        let value = jtoObject valueObject_
        parent <- newIORef =<< jpure (record)
        begin <- newIORef =<< jpure (0 :: Int)
        slash <- newIORef =<< jpure ((jstringIndexOf path '/' 0) :: Int)
        fix $ \loop -> pure () >>= \() -> readIORef slash >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ javaIteration (loop) $ do
            key <- jpure ((Prelude.take (((jget slash)) - ((jget begin))) (Prelude.drop ((jget begin)) path)))
            (JSONObject.has ((jget parent)) key) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N185376 <- (JSONObject.new_)
                Control.Monad.void (JSONObject.put ((jget parent)) key (hoisted_N185376))
            assignedValue <- (JSONObject.getJSONObject ((jget parent)) key)
            jset parent (assignedValue)
            jset begin ((jint ((jget slash) + 1)))
            jset slash ((jstringIndexOf path '/' (jget begin)))
        key <- jpure ((Prelude.drop (jget begin) path))
        (JSONObject.has ((jget parent)) key) >>= \javaGuardValue_ -> if (javaGuardValue_ && (Prelude.not ((javaInstanceOf (jio (JSONObject.get ((jget parent)) key)) "JSONObject")))) then do
            Control.Monad.void (JSONObject.put ((jget parent)) key value)
        else do
            (JSONObject.has ((jget parent)) key) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N185817 <- (JSONObject.new_)
                Control.Monad.void (JSONObject.put ((jget parent)) key (hoisted_N185817))
            Control.Monad.void (JSONObject.put ((jio (JSONObject.getJSONObject ((jget parent)) key))) "value" value)
        hoisted_N185976 <- (JSONPersistance.new_1 name)
        hoisted_N186015 <- (JSONObject.toString_j0 record)
        Control.Monad.void (JSONPersistance.save hoisted_N185976 client (hoisted_N186015))
        Control.Monad.void (GDInstructionState.refreshStorage this name record)
        pure ()


refreshStorage :: (JavaObjectClass this_) => this_ -> String -> JSONObject.JSONObject -> IO (())
refreshStorage object_ a1 a2 = jmethod object_ "refreshStorage" (\() -> (refreshStorage_impl (javaCast object_ :: GDInstructionState))) () a1 a2

refreshStorage_super :: (JavaObjectClass this_) => this_ -> String -> JSONObject.JSONObject -> IO (())
refreshStorage_super object_ a1 a2 = (refreshStorage_impl (javaCast object_ :: GDInstructionState)) a1 a2

refreshStorage_impl :: GDInstructionState -> String -> JSONObject.JSONObject -> IO (())
refreshStorage_impl this !name record = do
        (HashMap.containsKey ((jget (this).storage)) name) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (HashMap.put ((jget (this).storage)) name record)
        pure ()


-- throws Exception
load :: (JavaObjectClass this_) => this_ -> String -> AbeClientInformationInterface.AbeClientInformationInterface -> Bool -> IO (JSONObject.JSONObject)
load object_ a1 a2 a3 = jmethod object_ "load" (\() -> (load_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3

load_super :: (JavaObjectClass this_) => this_ -> String -> AbeClientInformationInterface.AbeClientInformationInterface -> Bool -> IO (JSONObject.JSONObject)
load_super object_ a1 a2 a3 = (load_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3

load_impl :: GDInstructionState -> String -> AbeClientInformationInterface.AbeClientInformationInterface -> Bool -> IO (JSONObject.JSONObject)
load_impl this !name client !cache = do
    javaCatchReturn $ do
        when ((Prelude.not cache) && (jio (HashMap.containsKey ((jget (this).storage)) name))) $ do
            hoisted_N186481 <- (HashMap.get ((jget (this).storage)) name)
            javaReturn ((javaCast hoisted_N186481 :: JSONObject.JSONObject))
        persistence <- (JSONPersistance.new_1 name)
        Control.Monad.void (JSONPersistance.loadAll_j1 persistence client)
        json <- (JSONPersistance.getJSONAsString persistence)
        result <- jpure ((if (Prelude.null json) then (jio (JSONObject.new_)) else (javaCast (jio (JSONTokener.nextValue ((jio (JSONTokener.new_1 json))))) :: JSONObject.JSONObject)))
        when cache $ do
            Control.Monad.void (HashMap.put ((jget (this).storage)) name result)
        jpure (result)


request :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> JavaArray (GDNode.GDNode) -> IO (())
request object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "request" (\() -> (request_impl (javaCast object_ :: GDInstructionState))) () a1 a2 a3 a4 a5 a6 a7

request_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> JavaArray (GDNode.GDNode) -> IO (())
request_super object_ a1 a2 a3 a4 a5 a6 a7 = (request_impl (javaCast object_ :: GDInstructionState)) a1 a2 a3 a4 a5 a6 a7

request_impl :: GDInstructionState -> String -> String -> String -> String -> String -> String -> JavaArray (GDNode.GDNode) -> IO (())
request_impl this !url !body !method !contentType !result !error continuation = do
        token <- jpure ((jget (this).generation))
        worker <- (Thread.new_2 (jio (jnewInterfaceObject Runnable.registerInterface_ Runnable.fromHeader_ >>= anonymousGDInstructionState1_ this token url body method contentType result error continuation)) "GD request")
        Control.Monad.void (Thread.setDaemon worker True)
        Control.Monad.void (Thread.start worker)
        pure ()


-- Java anonymous class new Runnable() {...}
anonymousGDInstructionState0_ (this :: GDInstructionState) (action :: GDNode.GDNode) (anonymous_ :: Runnable.Runnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousGDInstructionState0_run this action anonymous_)
    pure anonymous_

anonymousGDInstructionState0_run (this :: GDInstructionState) (action :: GDNode.GDNode) (anonymous_ :: Runnable.Runnable) = ( do
                Control.Exception.handle (\(failure :: JavaException) -> do
                    javaThrow ((JavaException "IllegalStateException" (Control.Exception.displayException failure)))
                    ) $ do
                    Control.Monad.void (GDNode.process action)
                pure ()
 ) :: IO (())

-- Java anonymous class new Runnable() {...}
anonymousGDInstructionState1_ (this :: GDInstructionState) (token :: Int) (url :: String) (body :: String) (method :: String) (contentType :: String) (result :: String) (error :: String) (continuation :: JavaArray (GDNode.GDNode)) (anonymous_ :: Runnable.Runnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousGDInstructionState1_run this token url body method contentType result error continuation anonymous_)
    pure anonymous_

anonymousGDInstructionState1_run (this :: GDInstructionState) (token :: Int) (url :: String) (body :: String) (method :: String) (contentType :: String) (result :: String) (error :: String) (continuation :: JavaArray (GDNode.GDNode)) (anonymous_ :: Runnable.Runnable) = ( do
                Control.Exception.handle (\(problem :: JavaException) -> do
                    hoisted_N188637 <- (Response.new_4 token error (Prelude.show problem) continuation)
                    Control.Monad.void (ConcurrentLinkedQueue.add ((jget (this).responses)) (hoisted_N188637))
                    ) $ do
                    hoisted_N187536 <- (URL.openConnection ((jio (URL.new_1 url))))
                    connection <- jpure ((javaCast hoisted_N187536 :: HttpURLConnection.HttpURLConnection))
                    (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
                        Control.Monad.void (HttpURLConnection.disconnect connection)
                        ) $ do
                        Control.Monad.void (HttpURLConnection.setConnectTimeout connection 10000)
                        Control.Monad.void (HttpURLConnection.setReadTimeout connection 15000)
                        Control.Monad.void (HttpURLConnection.setRequestMethod connection (if ((Prelude.length method) == 0) then "GET" else method))
                        Control.Monad.void (HttpURLConnection.setRequestProperty connection "Content-Type" (if ((Prelude.length contentType) == 0) then "application/x-www-form-urlencoded" else contentType))
                        when (((Prelude.length body) /= 0) && (Prelude.not (Prelude.map Data.Char.toLower "GET" == Prelude.map Data.Char.toLower (jio (HttpURLConnection.getRequestMethod connection))))) $ do
                            Control.Monad.void (HttpURLConnection.setDoOutput connection True)
                            output <- (HttpURLConnection.getOutputStream connection)
                            (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
                                Control.Monad.void (OutputStream.close output)
                                ) $ do
                                Control.Monad.void (OutputStream.write output (jgetBytes body))
                        input <- (fmap (\value_ -> javaCast value_ :: InputStream.InputStream) (HttpURLConnection.getInputStream connection))
                        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
                            Control.Monad.void (InputStream.close input)
                            ) $ do
                            data_ <- (ByteArrayOutputStream.new_)
                            buffer <- jpure ((jnewArray (4096) 0 :: JavaArray (Int8)))
                            length <- newIORef =<< jpure (0 :: Int)
                            fix $ \loop -> pure () >>= \() -> when (((jassign length ((jio (InputStream.read input buffer))))) /= (Prelude.negate 1)) $ javaIteration (loop) $ do
                                Control.Monad.void (ByteArrayOutputStream.write data_ buffer 0 (jget length))
                            hoisted_N188540 <- (ByteArrayOutputStream.toString data_)
                            hoisted_N188507 <- (Response.new_4 token result (hoisted_N188540) continuation)
                            Control.Monad.void (ConcurrentLinkedQueue.add ((jget (this).responses)) (hoisted_N188507))
                pure ()
 ) :: IO (())
-- Java nested class Swipe: move it to its own module Swipe
-- Java nested class Orbit: move it to its own module Orbit
-- Java nested class Drag: move it to its own module Drag
-- Java nested class DragOrigin: move it to its own module DragOrigin
-- Java nested class OrientationSource: move it to its own module OrientationSource
-- Java nested class ObjectTimer: move it to its own module ObjectTimer
-- Java nested class DeferredCall: move it to its own module DeferredCall
-- Java nested class LinkedPress: move it to its own module LinkedPress
-- Java nested class Attachment: move it to its own module Attachment
-- Java nested class Fade: move it to its own module Fade
-- Java nested class Response: move it to its own module Response

