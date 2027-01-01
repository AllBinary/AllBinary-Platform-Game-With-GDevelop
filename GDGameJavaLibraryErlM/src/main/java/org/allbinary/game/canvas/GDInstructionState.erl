% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.io.ByteArrayOutputStream
% import java.io.InputStream
% import java.io.OutputStream
% import java.net.HttpURLConnection
% import java.net.URL
% import java.util.ArrayList
% import java.util.ArrayDeque
% import java.util.HashMap
% import java.util.Iterator
% import java.util.HashSet
% import java.util.Random
% import java.util.WeakHashMap
% import java.util.concurrent.ConcurrentLinkedQueue
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDStrokeSurface
% import org.allbinary.game.layer.GDLightMap
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.game.layer.GDViewControl
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.layer.GDButtonEffect
% import org.allbinary.game.layer.GDBitmapText
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDPointer
% import org.allbinary.graphics.GPoint
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.game.canvas.GDDialogueTree
% import org.allbinary.game.canvas.GDInstructionVariables
% import org.allbinary.game.canvas.GDQuestUI
% import org.allbinary.game.canvas.GDVoiceRecognition
% import org.allbinary.game.canvas.GDInstructionState.Fade
% import org.allbinary.game.canvas.GDInstructionState.Response
% import org.allbinary.game.canvas.GDCurvePath
% import org.allbinary.game.canvas.GDInstructionState.Swipe
% import org.allbinary.game.canvas.GDShadowClones
% import org.allbinary.game.canvas.GDPanelControls
% import org.allbinary.game.canvas.GDEventForces
% import org.allbinary.game.canvas.GDExtensionObjectList
% import org.allbinary.game.canvas.GDSettingsDialog.Values
% import org.allbinary.game.canvas.GDSettingsDialog
% import org.allbinary.game.canvas.GDInstructionState.Orbit
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.canvas.GDGlobals
% import org.allbinary.game.canvas.GDInstructionState.Drag
% import org.allbinary.game.canvas.GDInstructionState.DragOrigin
% import org.allbinary.game.canvas.GDObjectSpawner
% import org.allbinary.game.canvas.GDLinkedGrid.GDLinkedGrid_Motion
% import org.allbinary.game.canvas.GDLinkedGrid
% import org.allbinary.game.canvas.GDNoise2D
% import org.allbinary.game.canvas.GDFieldPath
% import org.allbinary.game.canvas.GDRelativePointer
% import org.allbinary.game.canvas.GDInstructionState.OrientationSource
% import org.allbinary.game.canvas.GDSceneSave
% import org.allbinary.game.canvas.GDFlock
% import org.allbinary.game.canvas.GDDeviceVibration
% import org.allbinary.game.canvas.GDInstructionState.ObjectTimer
% import org.allbinary.game.canvas.GDPositionTweens
% import org.allbinary.game.canvas.GDInstructionState.DeferredCall
% import org.allbinary.game.canvas.GDInstructionState.GDInstructionState_Anon_afterSeconds_1
% import org.allbinary.game.canvas.GDTopDownMotion
% import org.allbinary.game.canvas.GDRoomCamera
% import org.allbinary.game.canvas.GDRtsSelection
% import org.allbinary.game.canvas.GDPathMotion
% import org.allbinary.game.canvas.GDFlash
% import org.allbinary.game.canvas.GDPlatformMotion
% import org.allbinary.game.canvas.GDHedgehogMotion
% import org.allbinary.game.canvas.GDPhysicsWorld
% import org.allbinary.game.canvas.GDJointConnector
% import org.allbinary.game.canvas.GDInstructionState.LinkedPress
% import org.allbinary.game.canvas.GDInstanceSelection
% import org.allbinary.game.canvas.GDInstructionOperands
% import org.allbinary.game.canvas.GDInstructionState.Attachment
% import org.allbinary.game.canvas.GDGlobals.Channel
% import org.allbinary.game.canvas.GDInstructionState.GDInstructionState_Anon_request_1
% import org.allbinary.game.canvas.GDTextInputFocus
% import org.allbinary.game.canvas.GDInstruction

-module('GDInstructionState').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'RETURN_TWEEN'}, "__CancellableDraggable"),
    allbinary_java:rput({?MODULE, orientationSource}, 'OrientationSource':new()),
    allbinary_java:rput({?MODULE, 'NO_PHYSICS_POINTER'}, 'Integer':'MIN_VALUE'()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,dialogue}, 'GDDialogueTree':new()),
    allbinary_java:rput({This,layerManager}, 'AllBinaryGameLayerManager':getNullInstance()),
    allbinary_java:rput({This,variables}, 'GDInstructionVariables':new()),
    allbinary_java:rput({This,quests}, 'GDQuestUI':new()),
    allbinary_java:rput({This,layerTimeScale}, 'HashMap':new()),
    allbinary_java:rput({This,'cameraZooms_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,dungeonLayers}, 'HashSet':new()),
    allbinary_java:rput({This,cameraAngles}, 'HashMap':new()),
    allbinary_java:rput({This,cameraX}, 'HashMap':new()),
    allbinary_java:rput({This,cameraY}, 'HashMap':new()),
    allbinary_java:rput({This,originalColors}, 'WeakHashMap':new()),
    allbinary_java:rput({This,effects}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'storage_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'down_pGDInstructionState'}, 'HashSet':new()),
    allbinary_java:rput({This,'pressed_pGDInstructionState'}, 'HashSet':new()),
    allbinary_java:rput({This,'released_pGDInstructionState'}, 'HashSet':new()),
    allbinary_java:rput({This,'releasedControllers_pGDInstructionState'}, 'HashSet':new()),
    allbinary_java:rput({This,voiceRecognition}, 'GDVoiceRecognition':new()),
    allbinary_java:rput({This,'controllerPresses_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'controllerReleases_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'heldButtons_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'controllerDown_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:init_field(This, sceneStarted, false),
    allbinary_java:rput({This,'fades_pGDInstructionState'}, 'ArrayList':new()),
    allbinary_java:rput({This,'responses_pGDInstructionState'}, 'ConcurrentLinkedQueue':new()),
    allbinary_java:rput({This,'heldEvents_pGDInstructionState'}, 'HashSet':new()),
    allbinary_java:init_field(This, 'opened_pGDInstructionState', false),
    allbinary_java:init_field(This, resumed, false),
    allbinary_java:init_field(This, touchStarted, false),
    allbinary_java:rput({This,attracted}, 'WeakHashMap':new()),
    allbinary_java:rput({This,curves}, 'GDCurvePath':new()),
    allbinary_java:rput({This,swipe}, 'Swipe':new()),
    allbinary_java:rput({This,objectSwipe}, 'Swipe':new()),
    allbinary_java:rput({This,'touchStarts_pGDInstructionState'}, 'ArrayList':new()),
    allbinary_java:rput({This,'touchEnds_pGDInstructionState'}, 'HashSet':new()),
    allbinary_java:rput({This,layerListMap}, 'HashMap':new()),
    allbinary_java:rput({This,'touchPoints_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,structureStrings}, 'HashMap':new()),
    erlang:put({This,clickedObject}, ""),
    allbinary_java:rput({This,'pressedPoints_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'clickStarts_pGDInstructionState'}, 'ArrayList':new()),
    allbinary_java:rput({This,'clickEnds_pGDInstructionState'}, 'ArrayList':new()),
    allbinary_java:rput({This,'layersVisible_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'disabledBehaviors_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,bombCandidates}, 'ArrayList':new()),
    allbinary_java:rput({This,'stacks_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'flipNames_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'spritePoints_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,reflections}, 'WeakHashMap':new()),
    erlang:put({This,'pressedButton_pGDInstructionState'}, 1),
    allbinary_java:init_field(This, 'pressNumber_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'randomIndex_pGDInstructionState', 0),
    allbinary_java:rput({This,'selectorStart_pGDInstructionState'}, (-1)),
    allbinary_java:rput({This,'switches_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'previousSwitches_pGDInstructionState'}, 'WeakHashMap':new()),
    erlang:put({This,selectedTool}, "None"),
    allbinary_java:rput({This,shadows}, 'HashMap':new()),
    allbinary_java:rput({This,panelControls}, 'GDPanelControls':new()),
    allbinary_java:rput({This,eventForces}, 'GDEventForces':new()),
    allbinary_java:rput({This,'joystickPads_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'stickAngles_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'touchSticks_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'idlePoint_pGDInstructionState'}, 'GPoint':new(0, 0, 0)),
    allbinary_java:rput({This,dialogs}, 'Values':new()),
    allbinary_java:rput({This,titleClicks}, 'HashMap':new()),
    allbinary_java:rput({This,orbits}, 'WeakHashMap':new()),
    allbinary_java:rput({This,sceneFractions}, 'HashMap':new()),
    allbinary_java:rput({This,eventNumbers}, 'HashMap':new()),
    allbinary_java:init_field(This, 'groupCamera_pGDInstructionState', false),
    allbinary_java:rput({This,'drags_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'dropped_pGDInstructionState'}, 'HashSet':new()),
    allbinary_java:rput({This,'dragOrigins_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'dragReturns_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'cancelledDrags_pGDInstructionState'}, 'HashSet':new()),
    allbinary_java:rput({This,'spawners_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,linkMotion}, 'WeakHashMap':new()),
    allbinary_java:rput({This,sliderValues}, 'WeakHashMap':new()),
    allbinary_java:rput({This,sliderMaximum}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'viewControls_pGDInstructionState'}, 'ArrayList':new()),
    allbinary_java:rput({This,'controlPointers_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'sampledX_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'sampledY_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'sampledColor_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'sampled_pGDInstructionState', false),
    allbinary_java:rput({This,'strokeLayers_pGDInstructionState'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'strokeBackground_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'displayImageUnavailable_pGDInstructionState', false),
    allbinary_java:rput({This,noise}, 'GDNoise2D':new()),
    allbinary_java:rput({This,fieldPaths}, 'WeakHashMap':new()),
    allbinary_java:rput({This,noiseFrequencies}, 'HashMap':new()),
    allbinary_java:rput({This,noiseOctaves}, 'HashMap':new()),
    allbinary_java:rput({This,noisePersistence}, 'HashMap':new()),
    allbinary_java:rput({This,noiseLacunarity}, 'HashMap':new()),
    allbinary_java:init_field(This, rayX, 0.0),
    allbinary_java:init_field(This, rayY, 0.0),
    allbinary_java:init_field(This, rayZ, 0.0),
    allbinary_java:init_field(This, rayDX, 0.0),
    allbinary_java:init_field(This, rayDY, 0.0),
    allbinary_java:init_field(This, rayDZ, 0.0),
    allbinary_java:init_field(This, intersectionX, 0.0),
    allbinary_java:init_field(This, intersectionY, 0.0),
    allbinary_java:init_field(This, hasViewRay, false),
    allbinary_java:init_field(This, cameraPitch, 0.0),
    allbinary_java:init_field(This, cameraYaw, 0.0),
    allbinary_java:rput({This,relativePointer}, 'GDRelativePointer':new()),
    erlang:put({This,timeScale}, 1.0),
    allbinary_java:init_field(This, dialogueDelta, 0.0),
    allbinary_java:init_field(This, 'orientationListening_pGDInstructionState', false),
    allbinary_java:init_field(This, 'orientationAvailable_pGDInstructionState', false),
    allbinary_java:init_field(This, 'orientationFromDevice_pGDInstructionState', false),
    allbinary_java:init_field(This, 'alpha_pGDInstructionState', 0.0),
    allbinary_java:init_field(This, 'beta_pGDInstructionState', 0.0),
    allbinary_java:init_field(This, 'gamma_pGDInstructionState', 0.0),
    allbinary_java:rput({This,saves}, 'GDSceneSave':new()),
    allbinary_java:rput({This,flock}, 'GDFlock':new()),
    allbinary_java:rput({This,vibration}, 'GDDeviceVibration':new()),
    allbinary_java:init_field(This, 'sceneMillis_pGDInstructionState', 0),
    allbinary_java:rput({This,'objectTimers_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,tweens}, 'GDPositionTweens':new()),
    allbinary_java:rput({This,'cursorSampleFrame_pGDInstructionState'}, (-1)),
    allbinary_java:init_field(This, 'lastCursorMotion_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'cursorX_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'cursorY_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'movedCursor_pGDInstructionState', false),
    allbinary_java:rput({This,'deferred_pGDInstructionState'}, 'ArrayList':new()),
    allbinary_java:rput({This,'timerStarts_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'pausedTimers_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'sceneRemainder_pGDInstructionState', 0.0),
    allbinary_java:rput({This,'layerRemainders_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'layerDeltas_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'frameTimes_pGDInstructionState'}, 'ArrayDeque':new()),
    allbinary_java:init_field(This, 'framesPerSecond_pGDInstructionState', 0.0),
    allbinary_java:init_field(This, 'frameIndex_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'generation_pGDInstructionState', 0),
    allbinary_java:rput({This,lights}, 'GDLightMap':new()),
    allbinary_java:rput({This,topDown}, 'GDTopDownMotion':new()),
    allbinary_java:rput({This,roomCamera}, 'GDRoomCamera':new()),
    allbinary_java:rput({This,unitSelection}, 'GDRtsSelection':new()),
    allbinary_java:rput({This,sliderNumbers}, 'HashMap':new()),
    allbinary_java:rput({This,paths}, 'GDPathMotion':new()),
    allbinary_java:rput({This,navigation}, 'GDPathMotion':new()),
    allbinary_java:rput({This,'flashes_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,platforms}, 'GDPlatformMotion':new()),
    allbinary_java:rput({This,hedgehog}, 'GDHedgehogMotion':new()),
    allbinary_java:rput({This,'worlds_pGDInstructionState'}, 'ArrayList':new(1)),
    allbinary_java:rput({This,'jointConnectors_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:init_field(This, 'externalX_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'externalY_pGDInstructionState', 0),
    allbinary_java:rput({This,'worldImages_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'followedViews_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'followLimits_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'lastPressedCode_pGDInstructionState', 0),
    allbinary_java:init_field(This, 'keySeen_pGDInstructionState', false),
    allbinary_java:init_field(This, 'polledLetters_pGDInstructionState', 0),
    allbinary_java:rput({This,'controllerNames_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'controllerButtons_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'lastButtonIds_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'stickPositions_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'pollsSpace_pGDInstructionState', false),
    allbinary_java:init_field(This, 'pollsControl_pGDInstructionState', false),
    allbinary_java:rput({This,releasedGroups}, 'HashMap':new()),
    allbinary_java:rput({This,'linkedPresses_pGDInstructionState'}, 'ArrayDeque':new()),
    allbinary_java:rput({This,nearestByNode}, 'HashMap':new()),
    allbinary_java:rput({This,instanceRandom}, 'JavaRandom':new()),
    allbinary_java:rput({This,'instancePicks_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'oscillations_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'attachments_pGDInstructionState'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'depthOffsets_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:rput({This,'creationDepths_pGDInstructionState'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'initialDepthPending_pGDInstructionState', false),
    allbinary_java:init_field(This, 'initialDepthChecked_pGDInstructionState', false),
    ok.

'$fields'() -> [dialogue, layerManager, variables, quests, layerTimeScale, 'cameraZooms_pGDInstructionState', dungeonLayers, cameraAngles, cameraX, cameraY, originalColors, effects, 'storage_pGDInstructionState', 'down_pGDInstructionState', 'pressed_pGDInstructionState', 'released_pGDInstructionState', 'releasedControllers_pGDInstructionState', voiceRecognition, 'controllerPresses_pGDInstructionState', 'controllerReleases_pGDInstructionState', 'heldButtons_pGDInstructionState', 'controllerDown_pGDInstructionState', sceneStarted, 'fades_pGDInstructionState', 'responses_pGDInstructionState', 'heldEvents_pGDInstructionState', 'opened_pGDInstructionState', resumed, touchStarted, attracted, curves, swipe, objectSwipe, 'touchStarts_pGDInstructionState', 'touchEnds_pGDInstructionState', layerListMap, 'touchPoints_pGDInstructionState', structureStrings, clickedObject, 'pressedPoints_pGDInstructionState', 'clickStarts_pGDInstructionState', 'clickEnds_pGDInstructionState', 'layersVisible_pGDInstructionState', 'disabledBehaviors_pGDInstructionState', bombCandidates, 'stacks_pGDInstructionState', 'flipNames_pGDInstructionState', 'spritePoints_pGDInstructionState', reflections, 'pressedButton_pGDInstructionState', 'pressNumber_pGDInstructionState', 'randomIndex_pGDInstructionState', 'selectorStart_pGDInstructionState', 'switches_pGDInstructionState', 'previousSwitches_pGDInstructionState', selectedTool, shadows, panelControls, eventForces, 'joystickPads_pGDInstructionState', 'stickAngles_pGDInstructionState', 'touchSticks_pGDInstructionState', 'idlePoint_pGDInstructionState', dialogs, titleClicks, orbits, sceneFractions, eventNumbers, 'groupCamera_pGDInstructionState', 'drags_pGDInstructionState', 'dropped_pGDInstructionState', 'dragOrigins_pGDInstructionState', 'dragReturns_pGDInstructionState', 'cancelledDrags_pGDInstructionState', 'spawners_pGDInstructionState', linkMotion, sliderValues, sliderMaximum, 'viewControls_pGDInstructionState', 'controlPointers_pGDInstructionState', 'sampledX_pGDInstructionState', 'sampledY_pGDInstructionState', 'sampledColor_pGDInstructionState', 'sampled_pGDInstructionState', 'strokeLayers_pGDInstructionState', 'strokeBackground_pGDInstructionState', 'displayImageUnavailable_pGDInstructionState', noise, fieldPaths, noiseFrequencies, noiseOctaves, noisePersistence, noiseLacunarity, rayX, rayY, rayZ, rayDX, rayDY, rayDZ, intersectionX, intersectionY, hasViewRay, cameraPitch, cameraYaw, relativePointer, timeScale, dialogueDelta, 'orientationListening_pGDInstructionState', 'orientationAvailable_pGDInstructionState', 'orientationFromDevice_pGDInstructionState', 'alpha_pGDInstructionState', 'beta_pGDInstructionState', 'gamma_pGDInstructionState', saves, flock, vibration, 'sceneMillis_pGDInstructionState', 'objectTimers_pGDInstructionState', tweens, 'cursorSampleFrame_pGDInstructionState', 'lastCursorMotion_pGDInstructionState', 'cursorX_pGDInstructionState', 'cursorY_pGDInstructionState', 'movedCursor_pGDInstructionState', 'deferred_pGDInstructionState', 'timerStarts_pGDInstructionState', 'pausedTimers_pGDInstructionState', 'sceneRemainder_pGDInstructionState', 'layerRemainders_pGDInstructionState', 'layerDeltas_pGDInstructionState', 'frameTimes_pGDInstructionState', 'framesPerSecond_pGDInstructionState', 'frameIndex_pGDInstructionState', 'generation_pGDInstructionState', lights, topDown, roomCamera, unitSelection, sliderNumbers, paths, navigation, 'flashes_pGDInstructionState', platforms, hedgehog, 'worlds_pGDInstructionState', 'jointConnectors_pGDInstructionState', 'externalX_pGDInstructionState', 'externalY_pGDInstructionState', 'worldImages_pGDInstructionState', 'followedViews_pGDInstructionState', 'followLimits_pGDInstructionState', 'lastPressedCode_pGDInstructionState', 'keySeen_pGDInstructionState', 'polledLetters_pGDInstructionState', 'controllerNames_pGDInstructionState', 'controllerButtons_pGDInstructionState', 'lastButtonIds_pGDInstructionState', 'stickPositions_pGDInstructionState', 'pollsSpace_pGDInstructionState', 'pollsControl_pGDInstructionState', releasedGroups, 'linkedPresses_pGDInstructionState', nearestByNode, instanceRandom, 'instancePicks_pGDInstructionState', 'oscillations_pGDInstructionState', 'attachments_pGDInstructionState', 'depthOffsets_pGDInstructionState', 'creationDepths_pGDInstructionState', 'initialDepthPending_pGDInstructionState', 'initialDepthChecked_pGDInstructionState'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


cameraZoom(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (fun(Target_N67890) -> (erlang:get({Target_N67890, '$class'})):getOrDefault(Target_N67890, Layer, 1.0) end)(erlang:get({This, 'cameraZooms_pGDInstructionState'})).

setCameraZoom(This, Layer, Zoom) when (is_list(Layer) orelse Layer =:= undefined), is_number(Zoom) ->
        case ((Zoom > 0.0) andalso 'Double':isFinite(Zoom)) of
            true ->
            (fun(Target_N68038) -> (erlang:get({Target_N68038, '$class'})):put(Target_N68038, Layer, Zoom) end)(erlang:get({This, 'cameraZooms_pGDInstructionState'})),
            case (fun(Target_N68080) -> (erlang:get({Target_N68080, '$class'})):contains(Target_N68080, Layer) end)(erlang:get({This, dungeonLayers})) of
                true ->
                (erlang:get({This, '$class'})):projectView(This, Layer, (erlang:get({This, '$class'})):cameraLeft(This, Layer), (erlang:get({This, '$class'})):cameraTop(This, Layer));
                false -> ok
            end;
            false -> ok
        end.

copyCameraAngle(This, Source, Destination) when (is_list(Source) orelse Source =:= undefined), (is_list(Destination) orelse Destination =:= undefined) ->
        (fun(Target_N68329) -> (erlang:get({Target_N68329, '$class'})):put(Target_N68329, Destination, (fun(Target_N68357) -> (erlang:get({Target_N68357, '$class'})):getOrDefault(Target_N68357, Source, 0.0) end)(erlang:get({This, cameraAngles}))) end)(erlang:get({This, cameraAngles})).

cameraLeft(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (fun(Target_N68599) -> (erlang:get({Target_N68599, '$class'})):getOrDefault(Target_N68599, Layer, 0) end)(erlang:get({This, cameraX})).

cameraTop(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (fun(Target_N68690) -> (erlang:get({Target_N68690, '$class'})):getOrDefault(Target_N68690, Layer, 0) end)(erlang:get({This, cameraY})).

installVoiceRecognition(This, Service) ->
        allbinary_java:rput({This, voiceRecognition}, Service).

firstMatch(This, Event, Active) when is_integer(Event), is_boolean(Active) ->
        try
        case Active of
            true ->
            throw({'$return', (fun(Target_N69868) -> (erlang:get({Target_N69868, '$class'})):add(Target_N69868, Event) end)(erlang:get({This, 'heldEvents_pGDInstructionState'}))});
            false -> ok
        end,
        (fun(Target_N69905) -> (erlang:get({Target_N69905, '$class'})):remove(Target_N69905, Event) end)(erlang:get({This, 'heldEvents_pGDInstructionState'})),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

booleanArgument(This, Values, Numbers, Index) when (is_tuple(Values) orelse Values =:= undefined), (is_tuple(Numbers) orelse Numbers =:= undefined), is_integer(Index) ->
        try
        case (((Values =/= undefined) andalso (Index < array:size(Values))) andalso (array:get(Index, Values) =/= undefined)) of
            true ->
            Value = (fun(Target_N70174) -> (erlang:get({Target_N70174, '$class'})):toString(Target_N70174) end)(array:get(Index, Values)),
            throw({'$return', (((string:lowercase(Value) =:= "true") orelse ("1" =:= Value)) orelse string:equal("yes", Value, true))});
            false -> ok
        end,
        (((Numbers =/= undefined) andalso (Index < array:size(Numbers))) andalso (array:get(Index, Numbers) =/= 0))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

swipePoint(This, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        trunc((fun(Target_N70724) -> (erlang:get({Target_N70724, '$class'})):measure(Target_N70724, Expression) end)(erlang:get({This, objectSwipe}))).

layerVisible(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N71418) -> (erlang:get({Target_N71418, '$class'})):getOrDefault(Target_N71418, Name, true) end)(erlang:get({This, 'layersVisible_pGDInstructionState'})).

setLayerVisible(This, Name, Visible) when (is_list(Name) orelse Name =:= undefined), is_boolean(Visible) ->
        (fun(Target_N71509) -> (erlang:get({Target_N71509, '$class'})):put(Target_N71509, Name, Visible) end)(erlang:get({This, 'layersVisible_pGDInstructionState'})).

initiallyHidden(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N71623) -> (erlang:get({Target_N71623, '$class'})):putIfAbsent(Target_N71623, Name, false) end)(erlang:get({This, 'layersVisible_pGDInstructionState'})).

inside(This, Layer, Point) ->
        (erlang:get({This, '$class'})):inside(This, Layer, (erlang:get({This, '$class'})):groupCoordinate(This, Layer, (erlang:get({Point, '$class'})):getX(Point), true), (erlang:get({This, '$class'})):groupCoordinate(This, Layer, (erlang:get({Point, '$class'})):getY(Point), false)).

inside(This, Layer, X, Y) when is_integer(X), is_integer(Y) ->
        try
        case (not (erlang:get({This, '$class'})):layerVisible(This, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (erlang:get({Layer, '$class'})):hasPathOrigin(Layer) of
            true ->
            throw({'$return', (erlang:get({Layer, '$class'})):pathContains(Layer, X, Y)});
            false -> ok
        end,
        (fun(Target_N72028) -> (erlang:get({Target_N72028, '$class'})):isInside(Target_N72028, (erlang:get({Layer, '$class'})):getXP(Layer), (erlang:get({Layer, '$class'})):hitTop(Layer), (erlang:get({Layer, '$class'})):getX2(Layer), (erlang:get({Layer, '$class'})):hitBottom(Layer), (erlang:get({Layer, '$class'})):sliderCoordinate(Layer, X, Y, true), (erlang:get({Layer, '$class'})):sliderCoordinate(Layer, X, Y, false)) end)('RectangleCollisionUtil':getInstance())
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

enableBehavior(This, Layer, Behavior, Enabled) when (is_list(Behavior) orelse Behavior =:= undefined), is_boolean(Enabled) ->
        case Enabled of
            true ->
            case (fun(Target_N72551) -> (erlang:get({Target_N72551, '$class'})):containsKey(Target_N72551, Layer) end)(erlang:get({This, 'disabledBehaviors_pGDInstructionState'})) of
                true ->
                (fun(Target_N72589) -> (erlang:get({Target_N72589, '$class'})):remove(Target_N72589, Behavior) end)((fun(Target_N72596) -> (erlang:get({Target_N72596, '$class'})):get(Target_N72596, Layer) end)(erlang:get({This, 'disabledBehaviors_pGDInstructionState'})));
                false -> ok
            end;
            false ->
            case (not (fun(Target_N72392) -> (erlang:get({Target_N72392, '$class'})):containsKey(Target_N72392, Layer) end)(erlang:get({This, 'disabledBehaviors_pGDInstructionState'}))) of
                true ->
                (fun(Target_N72431) -> (erlang:get({Target_N72431, '$class'})):put(Target_N72431, Layer, 'HashSet':new()) end)(erlang:get({This, 'disabledBehaviors_pGDInstructionState'}));
                false -> ok
            end,
            (fun(Target_N72491) -> (erlang:get({Target_N72491, '$class'})):add(Target_N72491, Behavior) end)((fun(Target_N72498) -> (erlang:get({Target_N72498, '$class'})):get(Target_N72498, Layer) end)(erlang:get({This, 'disabledBehaviors_pGDInstructionState'})))
        end.

% throws Exception
initializeBombPlayer(This, Layer, Behavior, Id, Capacity, Range, BombKey) when (is_list(Behavior) orelse Behavior =:= undefined), is_number(Id), is_number(Capacity), is_number(Range), (is_list(BombKey) orelse BombKey =:= undefined) ->
        Prefix = allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", Behavior]), "."]),
        (fun(Target_N72852) -> (erlang:get({Target_N72852, '$class'})):set(Target_N72852, allbinary_java:handout({Layer, gdObject}), allbinary_java:string_concat([Prefix, "Id"]), Id) end)(erlang:get({This, variables})),
        (fun(Target_N72919) -> (erlang:get({Target_N72919, '$class'})):set(Target_N72919, allbinary_java:handout({Layer, gdObject}), allbinary_java:string_concat([Prefix, "InitialBombCapacity"]), Capacity) end)(erlang:get({This, variables})),
        (fun(Target_N72986) -> (erlang:get({Target_N72986, '$class'})):set(Target_N72986, allbinary_java:handout({Layer, gdObject}), allbinary_java:string_concat([Prefix, "InitialBombRange"]), Range) end)(erlang:get({This, variables})),
        (fun(Target_N73053) -> (erlang:get({Target_N73053, '$class'})):set(Target_N73053, allbinary_java:handout({Layer, gdObject}), allbinary_java:string_concat([Prefix, "BombCapacity"]), Capacity) end)(erlang:get({This, variables})),
        (fun(Target_N73120) -> (erlang:get({Target_N73120, '$class'})):set(Target_N73120, allbinary_java:handout({Layer, gdObject}), allbinary_java:string_concat([Prefix, "BombRange"]), Range) end)(erlang:get({This, variables})),
        (fun(Target_N73187) -> (erlang:get({Target_N73187, '$class'})):set(Target_N73187, allbinary_java:handout({Layer, gdObject}), allbinary_java:string_concat([Prefix, "IsDead"]), false) end)(erlang:get({This, variables})),
        case (not (BombKey =:= "")) of
            true ->
            (fun(Target_N73279) -> (erlang:get({Target_N73279, '$class'})):set(Target_N73279, allbinary_java:handout({Layer, gdObject}), "Keys.Bomb", BombKey) end)(erlang:get({This, variables}));
            false -> ok
        end.

enabled(This, Layer, Behavior) when (is_list(Behavior) orelse Behavior =:= undefined) ->
        ((not (fun(Target_N73519) -> (erlang:get({Target_N73519, '$class'})):containsKey(Target_N73519, Layer) end)(erlang:get({This, 'disabledBehaviors_pGDInstructionState'}))) orelse (not (fun(Target_N73554) -> (erlang:get({Target_N73554, '$class'})):contains(Target_N73554, Behavior) end)((fun(Target_N73561) -> (erlang:get({Target_N73561, '$class'})):get(Target_N73561, Layer) end)(erlang:get({This, 'disabledBehaviors_pGDInstructionState'}))))).

% throws Exception
stack(This, Owner) ->
        case (not (fun(Target_N73833) -> (erlang:get({Target_N73833, '$class'})):containsKey(Target_N73833, Owner) end)(erlang:get({This, 'stacks_pGDInstructionState'}))) of
            true ->
            (fun(Target_N73872) -> (erlang:get({Target_N73872, '$class'})):put(Target_N73872, Owner, 'ArrayList':new()) end)(erlang:get({This, 'stacks_pGDInstructionState'}));
            false -> ok
        end,
        Stack = (fun(Target_N73938) -> (erlang:get({Target_N73938, '$class'})):get(Target_N73938, Owner) end)(erlang:get({This, 'stacks_pGDInstructionState'})),
        lists:foreach(fun(I) ->
            case (fun(Target_N74006) -> (erlang:get({Target_N74006, '$class'})):isDestroyed(Target_N74006) end)((erlang:get({Stack, '$class'})):get(Stack, I)) of
                true ->
                (erlang:get({Stack, '$class'})):remove(Stack, I);
                false -> ok
            end
        end, allbinary_java:seq(((((erlang:get({Stack, '$class'})):size(Stack) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
        Stack.

configureFlip(This, Layer, Front, Back) when (is_list(Front) orelse Front =:= undefined), (is_list(Back) orelse Back =:= undefined) ->
        case (not (fun(Target_N74254) -> (erlang:get({Target_N74254, '$class'})):containsKey(Target_N74254, Layer) end)(erlang:get({This, 'flipNames_pGDInstructionState'}))) of
            true ->
            (fun(Target_N74293) -> (erlang:get({Target_N74293, '$class'})):put(Target_N74293, Layer, array:from_list([allbinary_java:rc_slot(Front), allbinary_java:rc_slot(Back)])) end)(erlang:get({This, 'flipNames_pGDInstructionState'}));
            false -> ok
        end.

flipped(This, Layer) ->
        ((fun(Target_N74475) -> (erlang:get({Target_N74475, '$class'})):containsKey(Target_N74475, Layer) end)(erlang:get({This, 'flipNames_pGDInstructionState'})) andalso (fun(Target_N74505) -> (erlang:get({Target_N74505, '$class'})):equals(Target_N74505, (fun(Target_N74552) -> (erlang:get({Target_N74552, '$class'})):getAnimationFromIndex(Target_N74552, erlang:get({erlang:get({Layer, gdObject}), animation})) end)(erlang:get({Layer, gdObject}))) end)(array:get(1, (fun(Target_N74519) -> (erlang:get({Target_N74519, '$class'})):get(Target_N74519, Layer) end)(erlang:get({This, 'flipNames_pGDInstructionState'}))))).

% throws Exception
flip(This, Layer, Back) when is_boolean(Back) ->
        case (fun(Target_N74656) -> (erlang:get({Target_N74656, '$class'})):containsKey(Target_N74656, Layer) end)(erlang:get({This, 'flipNames_pGDInstructionState'})) of
            true ->
            Name = array:get(case Back of true -> 1; false -> 0 end, (fun(Target_N74732) -> (erlang:get({Target_N74732, '$class'})):get(Target_N74732, Layer) end)(erlang:get({This, 'flipNames_pGDInstructionState'}))),
            case (fun(Target_N74782) -> (erlang:get({Target_N74782, '$class'})):setAnimation(Target_N74782, (fun(Target_N74807) -> (erlang:get({Target_N74807, '$class'})):getAnimation(Target_N74807, Name) end)(erlang:get({Layer, gdObject}))) end)(erlang:get({Layer, gdObject})) of
                true ->
                (erlang:get({Layer, '$class'})):resetAnimation(Layer);
                false -> ok
            end;
            false -> ok
        end.

needsSpritePoints(This) ->
        (fun(Target_N75022) -> (erlang:get({Target_N75022, '$class'})):isEmpty(Target_N75022) end)(erlang:get({This, 'spritePoints_pGDInstructionState'})).

registerPoint(This, Name, Animation, Point, X, Y) when (is_list(Name) orelse Name =:= undefined), is_integer(Animation), (is_list(Point) orelse Point =:= undefined), is_integer(X), is_integer(Y) ->
        (erlang:get({This, '$class'})):registerPoint(This, Name, Animation, Point, X, Y, 0, 0).

registerPoint(This, Name, Animation, Point, X, Y, OriginX, OriginY) when (is_list(Name) orelse Name =:= undefined), is_integer(Animation), (is_list(Point) orelse Point =:= undefined), is_integer(X), is_integer(Y), is_integer(OriginX), is_integer(OriginY) ->
        (fun(Target_N75273) -> (erlang:get({Target_N75273, '$class'})):put(Target_N75273, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Name, "/"]), Animation]), "/"]), Point]), array:from_list([X, Y, OriginX, OriginY])) end)(erlang:get({This, 'spritePoints_pGDInstructionState'})).

hasOffsetOrigin(This, AnyType, Point) when (is_list(Point) orelse Point =:= undefined) ->
        Xy = (fun(Target_N75595) -> (erlang:get({Target_N75595, '$class'})):get(Target_N75595, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({AnyType, name}), "/"]), erlang:get({AnyType, animation})]), "/"]), Point])) end)(erlang:get({This, 'spritePoints_pGDInstructionState'})),
        ((Xy =/= undefined) andalso (((array:get(2, Xy) =/= 0) orelse (array:get(3, Xy) =/= 0)))).

spriteWorldPoint(This, AnyType, Point, Horizontal) when (is_list(Point) orelse Point =:= undefined), is_boolean(Horizontal) ->
        try
        allbinary_java:took({local, ?MODULE, 'N75848', xy}, (fun(Target_N75874) -> (erlang:get({Target_N75874, '$class'})):get(Target_N75874, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({AnyType, name}), "/"]), erlang:get({AnyType, animation})]), "/"]), Point])) end)(erlang:get({This, 'spritePoints_pGDInstructionState'}))),
        Base = case Horizontal of true -> (erlang:get({AnyType, '$class'})):'X'(AnyType); false -> (erlang:get({AnyType, '$class'})):'Y'(AnyType) end,
        case (erlang:get({local, ?MODULE, 'N75848', xy}) =:= undefined) of
            true ->
            throw({'$return', Base});
            false -> ok
        end,
        X = (((((array:get(0, erlang:get({local, ?MODULE, 'N75848', xy})) - array:get(2, erlang:get({local, ?MODULE, 'N75848', xy}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * erlang:get({AnyType, scaleX})),
        Y = (((((array:get(1, erlang:get({local, ?MODULE, 'N75848', xy})) - array:get(3, erlang:get({local, ?MODULE, 'N75848', xy}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * erlang:get({AnyType, scaleY})),
        Angle = (((erlang:get({AnyType, '$class'})):'Angle'(AnyType)) * math:pi() / 180),
        Offset = case Horizontal of true -> ((X * math:cos(Angle)) - (Y * math:sin(Angle))); false -> ((X * math:sin(Angle)) + (Y * math:cos(Angle))) end,
        (((Base + trunc(erlang:round(Offset))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

pointOffset(This, Layer, Point, Axis, Fallback) when (is_list(Point) orelse Point =:= undefined), is_integer(Axis), is_integer(Fallback) ->
        try
        case (fun(Target_N76707) -> (erlang:get({Target_N76707, '$class'})):isEmpty(Target_N76707) end)(erlang:get({This, 'spritePoints_pGDInstructionState'})) of
            true ->
            throw({'$return', Fallback});
            false -> ok
        end,
        Key = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({erlang:get({Layer, gdObject}), name}), "/"]), erlang:get({erlang:get({Layer, gdObject}), animation})]), "/"]), Point]),
        case (fun(Target_N76870) -> (erlang:get({Target_N76870, '$class'})):containsKey(Target_N76870, Key) end)(erlang:get({This, 'spritePoints_pGDInstructionState'})) of true -> array:get(Axis, (fun(Target_N76919) -> (erlang:get({Target_N76919, '$class'})):get(Target_N76919, Key) end)(erlang:get({This, 'spritePoints_pGDInstructionState'}))); false -> Fallback end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

pointerDown(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        Code = case string:equal("Right", Name, true) of true -> 3; false -> case string:equal("Middle", Name, true) of true -> 2; false -> 1 end end,
        ((erlang:get({This, '$class'})):pointerDown(This) andalso (erlang:get({This, 'pressedButton_pGDInstructionState'}) =:= Code)).

pressNumber(This) ->
        erlang:get({This, 'pressNumber_pGDInstructionState'}).

touchBeganOnSide(This, Left, Width) when is_boolean(Left), is_integer(Width) ->
        try
        lists:foreach(fun(Id) ->
            case ((fun(Target_N77449) -> (erlang:get({Target_N77449, '$class'})):containsKey(Target_N77449, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})) andalso ((((fun(Target_N77490) -> (erlang:get({Target_N77490, '$class'})):getX(Target_N77490) end)((fun(Target_N77497) -> (erlang:get({Target_N77497, '$class'})):get(Target_N77497, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))) < (Width div 2))) =:= Left)) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'touchStarts_pGDInstructionState'}))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

pointerDown(This) ->
        (not (fun(Target_N77694) -> (erlang:get({Target_N77694, '$class'})):isEmpty(Target_N77694) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))).

randomIndex(This) ->
        erlang:get({This, 'randomIndex_pGDInstructionState'}).

% throws Exception
chooseRandom(This, Layers, Visibility) when is_integer(Visibility) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N77793'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N77793'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N77793', count}]] end,
        try
        erlang:put({local, ?MODULE, 'N77793', count}, 0),
        erlang:put({This, 'randomIndex_pGDInstructionState'}, 0),
        lists:foreach(fun(Index) ->
            try
            Layer = (erlang:get({Layers, '$class'})):get(Layers, Index),
            case ((erlang:get({Layer, '$class'})):isDestroyed(Layer) orelse (((Visibility =/= 0) andalso (((Visibility > 0)) =/= (erlang:get({Layer, '$class'})):isVisible(Layer))))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N77793', count}, ((erlang:get({local, ?MODULE, 'N77793', count}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case ((rand:uniform() * erlang:get({local, ?MODULE, 'N77793', count})) < 1) of
                true ->
                erlang:put({This, 'randomIndex_pGDInstructionState'}, Index);
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1)),
        (erlang:get({local, ?MODULE, 'N77793', count}) > 0)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N77793'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

pressedCenter(This, Objects, Horizontal, Fallback) when is_boolean(Horizontal), is_integer(Fallback) ->
        try
        lists:foreach(fun(Index) ->
            Layer = (erlang:get({Objects, '$class'})):get(Objects, Index),
            case (erlang:get({This, '$class'})):pressing(This, Layer) of
                true ->
                throw({'$return', case Horizontal of true -> (fun(Target_N78458) -> (erlang:get({Target_N78458, '$class'})):'CenterX'(Target_N78458) end)(erlang:get({Layer, gdObject})); false -> (fun(Target_N78434) -> (erlang:get({Target_N78434, '$class'})):'CenterY'(Target_N78434) end)(erlang:get({Layer, gdObject})) end});
                false -> ok
            end
        end, allbinary_java:seq(0, (erlang:get({Objects, '$class'})):size(Objects) - 1)),
        Fallback
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

startingSelectors(This) ->
        ((erlang:get({This, 'selectorStart_pGDInstructionState'}) >= 0) andalso (erlang:get({This, 'selectorStart_pGDInstructionState'}) =:= erlang:get({This, 'frameIndex_pGDInstructionState'}))).

updateSelector(This, Layer) ->
        case (erlang:get({This, 'selectorStart_pGDInstructionState'}) < 0) of
            true ->
            erlang:put({This, 'selectorStart_pGDInstructionState'}, erlang:get({This, 'frameIndex_pGDInstructionState'}));
            false -> ok
        end,
        erlang:put({erlang:get({Layer, selector}), chosen}, 0),
        lists:foreach(fun(Index) ->
            Point = (fun(Target_N78908) -> (erlang:get({Target_N78908, '$class'})):get(Target_N78908, Index) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})),
            case ((erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N78981) -> (erlang:get({Target_N78981, '$class'})):get(Target_N78981, Index) end)(erlang:get({This, 'clickStarts_pGDInstructionState'}))) andalso (erlang:get({This, '$class'})):inside(This, Layer, Point)) of
                true ->
                (fun(Target_N79052) -> (erlang:get({Target_N79052, '$class'})):click(Target_N79052, ((erlang:get({Point, '$class'})):getX(Point) - (erlang:get({Layer, '$class'})):getXP(Layer)), ((erlang:get({Point, '$class'})):getY(Point) - (erlang:get({Layer, '$class'})):getYP(Layer))) end)(erlang:get({Layer, selector}));
                false -> ok
            end
        end, allbinary_java:seq(0, (fun(Target_N79171) -> (erlang:get({Target_N79171, '$class'})):size(Target_N79171) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})) - 1)).

pressingAny(This, Objects) ->
        try
        lists:foreach(fun(I) ->
            case (erlang:get({This, '$class'})):pressing(This, (erlang:get({Objects, '$class'})):get(Objects, I)) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:seq(0, (erlang:get({Objects, '$class'})):size(Objects) - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

hasPointerInput(This) ->
        ((not (fun(Target_N79512) -> (erlang:get({Target_N79512, '$class'})):isEmpty(Target_N79512) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))) orelse (not (fun(Target_N79536) -> (erlang:get({Target_N79536, '$class'})):isEmpty(Target_N79536) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})))).

% throws Exception
updateSwitch(This, Layer, Initial) when is_boolean(Initial) ->
        Value = (fun(Target_N79819) -> (erlang:get({Target_N79819, '$class'})):getOrDefault(Target_N79819, Layer, Initial) end)(erlang:get({This, 'switches_pGDInstructionState'})),
        (fun(Target_N79872) -> (erlang:get({Target_N79872, '$class'})):put(Target_N79872, Layer, Value) end)(erlang:get({This, 'previousSwitches_pGDInstructionState'})),
        case (not (fun(Target_N79922) -> (erlang:get({Target_N79922, '$class'})):containsKey(Target_N79922, Layer) end)(erlang:get({This, 'switches_pGDInstructionState'}))) of
            true ->
            (erlang:get({This, '$class'})):setSwitch(This, Layer, Value);
            false -> ok
        end,
        case (erlang:get({This, '$class'})):clicked(This, Layer) of
            true ->
            (erlang:get({This, '$class'})):setSwitch(This, Layer, (not Value));
            false -> ok
        end.

% throws Exception
setSwitch(This, Layer, Checked) when is_boolean(Checked) ->
        (fun(Target_N80153) -> (erlang:get({Target_N80153, '$class'})):put(Target_N80153, Layer, Checked) end)(erlang:get({This, 'switches_pGDInstructionState'})),
        case (fun(Target_N80195) -> (erlang:get({Target_N80195, '$class'})):setAnimation(Target_N80195, (fun(Target_N80220) -> (erlang:get({Target_N80220, '$class'})):getAnimationFromIndex(Target_N80220, case Checked of true -> 1; false -> 0 end) end)(erlang:get({Layer, gdObject}))) end)(erlang:get({Layer, gdObject})) of
            true ->
            (erlang:get({Layer, '$class'})):resetAnimation(Layer);
            false -> ok
        end.

checked(This, Layer) ->
        (fun(Target_N80376) -> (erlang:get({Target_N80376, '$class'})):getOrDefault(Target_N80376, Layer, false) end)(erlang:get({This, 'switches_pGDInstructionState'})).

justSwitched(This, Layer, Value) when is_boolean(Value) ->
        (((erlang:get({This, '$class'})):checked(This, Layer) =:= Value) andalso ((fun(Target_N80503) -> (erlang:get({Target_N80503, '$class'})):getOrDefault(Target_N80503, Layer, false) end)(erlang:get({This, 'previousSwitches_pGDInstructionState'})) =/= Value)).

registerTouchStick(This, Player, Identifier, Layers) when is_integer(Player), (is_list(Identifier) orelse Identifier =:= undefined) ->
        (fun(Target_N80910) -> (erlang:get({Target_N80910, '$class'})):put(Target_N80910, allbinary_java:string_concat([allbinary_java:string_concat([Player, ":"]), Identifier]), Layers) end)(erlang:get({This, 'touchSticks_pGDInstructionState'})).

touchStick(This, Player, Identifier, Angle) when is_integer(Player), (is_list(Identifier) orelse Identifier =:= undefined), is_boolean(Angle) ->
        try
        Layers = (fun(Target_N81085) -> (erlang:get({Target_N81085, '$class'})):get(Target_N81085, allbinary_java:string_concat([allbinary_java:string_concat([Player, ":"]), Identifier])) end)(erlang:get({This, 'touchSticks_pGDInstructionState'})),
        case ((Layers =:= undefined) orelse ((erlang:get({Layers, '$class'})):size(Layers) =:= 0)) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            Layer = (erlang:get({Layers, '$class'})):get(Layers, Index),
            case ((erlang:get({This, '$class'})):stickPosition(This, Layer) =/= erlang:get({This, 'idlePoint_pGDInstructionState'})) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):joystick(This, Layer, Angle)});
                false -> ok
            end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1)),
        case Angle of true -> (erlang:get({This, '$class'})):joystick(This, (erlang:get({Layers, '$class'})):get(Layers, 0), true); false -> 0 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

stickPosition(This, Layer) ->
        try
        lists:foreach(fun(Id) ->
            case ((erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N81650) -> (erlang:get({Target_N81650, '$class'})):get(Target_N81650, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))) andalso (fun(Target_N81682) -> (erlang:get({Target_N81682, '$class'})):containsKey(Target_N81682, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}))) of
                true ->
                throw({'$return', (fun(Target_N81721) -> (erlang:get({Target_N81721, '$class'})):get(Target_N81721, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}))});
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N81757) -> (erlang:get({Target_N81757, '$class'})):keySet(Target_N81757) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})))),
        erlang:get({This, 'idlePoint_pGDInstructionState'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

joystick(This, Layer, Angle) when is_boolean(Angle) ->
        try
        Point = (erlang:get({This, '$class'})):stickPosition(This, Layer),
        case (Point =:= erlang:get({This, 'idlePoint_pGDInstructionState'})) of
            true ->
            throw({'$return', case Angle of true -> (fun(Target_N82046) -> (erlang:get({Target_N82046, '$class'})):getOrDefault(Target_N82046, Layer, 0.0) end)(erlang:get({This, 'stickAngles_pGDInstructionState'})); false -> 0 end});
            false -> ok
        end,
        X = ((erlang:get({Point, '$class'})):getX(Point) - (fun(Target_N82123) -> (erlang:get({Target_N82123, '$class'})):'CenterX'(Target_N82123) end)(erlang:get({Layer, gdObject}))),
        Y = ((erlang:get({Point, '$class'})):getY(Point) - (fun(Target_N82198) -> (erlang:get({Target_N82198, '$class'})):'CenterY'(Target_N82198) end)(erlang:get({Layer, gdObject}))),
        Radius = erlang:max(1, (erlang:min(erlang:get({erlang:get({Layer, gdObject}), width}), erlang:get({erlang:get({Layer, gdObject}), height})) * 0.5)),
        case ((X /= 0.0) orelse (Y /= 0.0)) of
            true ->
            (fun(Target_N82414) -> (erlang:get({Target_N82414, '$class'})):put(Target_N82414, Layer, ((math:atan2(Y, X)) * 180 / math:pi())) end)(erlang:get({This, 'stickAngles_pGDInstructionState'}));
            false -> ok
        end,
        case Angle of true -> (fun(Target_N82587) -> (erlang:get({Target_N82587, '$class'})):getOrDefault(Target_N82587, Layer, 0.0) end)(erlang:get({This, 'stickAngles_pGDInstructionState'})); false -> erlang:min(1, (allbinary_java:math_hypot(X, Y) / Radius)) end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
activateJoystick(This, Layer, Pad) ->
        case (not (fun(Target_N82696) -> (erlang:get({Target_N82696, '$class'})):containsKey(Target_N82696, Layer) end)(erlang:get({This, 'joystickPads_pGDInstructionState'}))) of
            true ->
            (fun(Target_N82735) -> (erlang:get({Target_N82735, '$class'})):put(Target_N82735, Layer, (erlang:get({Pad, '$class'})):create(Pad, This, (erlang:get({Layer, '$class'})):getXP(Layer), (erlang:get({Layer, '$class'})):getYP(Layer), allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName}))) end)(erlang:get({This, 'joystickPads_pGDInstructionState'}));
            false -> ok
        end,
        Handle = (fun(Target_N82865) -> (erlang:get({Target_N82865, '$class'})):get(Target_N82865, Layer) end)(erlang:get({This, 'joystickPads_pGDInstructionState'})),
        Radians = (((erlang:get({This, '$class'})):joystick(This, Layer, true)) * math:pi() / 180),
        Distance = (((erlang:get({This, '$class'})):joystick(This, Layer, false) * erlang:min(erlang:get({erlang:get({Layer, gdObject}), width}), erlang:get({erlang:get({Layer, gdObject}), height}))) * 0.5),
        X = (((fun(Target_N83149) -> (erlang:get({Target_N83149, '$class'})):'CenterX'(Target_N83149) end)(erlang:get({Layer, gdObject})) - allbinary_java:divide(erlang:get({erlang:get({Handle, gdObject}), width}), 2)) + trunc(erlang:round((Distance * math:cos(Radians))))),
        Y = (((fun(Target_N83313) -> (erlang:get({Target_N83313, '$class'})):'CenterY'(Target_N83313) end)(erlang:get({Layer, gdObject})) - allbinary_java:divide(erlang:get({erlang:get({Handle, gdObject}), height}), 2)) + trunc(erlang:round((Distance * math:sin(Radians))))),
        (erlang:get({Handle, '$class'})):setPosition(Handle, X, Y, ((erlang:get({Layer, '$class'})):getZP(Layer) + 1)),
        (erlang:get({Handle, '$class'})):updateGDObject(Handle, 0).

pressingX(This, Layer) ->
        try
        lists:foreach(fun(Id) ->
            case ((erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N83657) -> (erlang:get({Target_N83657, '$class'})):get(Target_N83657, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))) andalso (fun(Target_N83689) -> (erlang:get({Target_N83689, '$class'})):containsKey(Target_N83689, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}))) of
                true ->
                Point = (fun(Target_N83743) -> (erlang:get({Target_N83743, '$class'})):get(Target_N83743, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})),
                throw({'$return', (erlang:get({Layer, '$class'})):sliderCoordinate(Layer, (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point), true)});
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N83853) -> (erlang:get({Target_N83853, '$class'})):keySet(Target_N83853) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})))),
        (erlang:get({Layer, '$class'})):getXP(Layer)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

pressedOutside(This, Layer) ->
        try
        lists:foreach(fun(Id) ->
            case (((erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N84008) -> (erlang:get({Target_N84008, '$class'})):get(Target_N84008, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))) andalso (fun(Target_N84040) -> (erlang:get({Target_N84040, '$class'})):containsKey(Target_N84040, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}))) andalso (not (erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N84095) -> (erlang:get({Target_N84095, '$class'})):get(Target_N84095, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}))))) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N84147) -> (erlang:get({Target_N84147, '$class'})):keySet(Target_N84147) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

pressing(This, Layer) ->
        try
        lists:foreach(fun(Id) ->
            case ((erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N84286) -> (erlang:get({Target_N84286, '$class'})):get(Target_N84286, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))) andalso (erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N84338) -> (erlang:get({Target_N84338, '$class'})):get(Target_N84338, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})))) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N84389) -> (erlang:get({Target_N84389, '$class'})):keySet(Target_N84389) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

overPointer(This, Layer, X, Y) when is_integer(X), is_integer(Y) ->
        try
        lists:foreach(fun(Point) ->
            case (erlang:get({This, '$class'})):inside(This, Layer, Point) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'clickEnds_pGDInstructionState'}))),
        case (not (fun(Target_N84608) -> (erlang:get({Target_N84608, '$class'})):isEmpty(Target_N84608) end)(erlang:get({This, 'clickEnds_pGDInstructionState'}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (erlang:get({This, '$class'})):hovered(This, Layer, X, Y)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

hovered(This, Layer, X, Y) when is_integer(X), is_integer(Y) ->
        try
        case (not (erlang:get({This, '$class'})):layerVisible(This, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        lists:foreach(fun(Point) ->
            case (erlang:get({This, '$class'})):inside(This, Layer, Point) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N84900) -> (erlang:get({Target_N84900, '$class'})):values(Target_N84900) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})))),
        case (erlang:get({Layer, '$class'})):hasPathOrigin(Layer) of
            true ->
            throw({'$return', (erlang:get({Layer, '$class'})):pathContains(Layer, X, Y)});
            false -> ok
        end,
        (fun(Target_N85019) -> (erlang:get({Target_N85019, '$class'})):isInside(Target_N85019, (erlang:get({Layer, '$class'})):getXP(Layer), (erlang:get({Layer, '$class'})):hitTop(Layer), (erlang:get({Layer, '$class'})):getX2(Layer), (erlang:get({Layer, '$class'})):hitBottom(Layer), X, Y) end)('RectangleCollisionUtil':getInstance())
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
clickedIndex(This, Layers) ->
        try
        lists:foreach(fun(I) ->
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case ((not (erlang:get({Layer, '$class'})):isDestroyed(Layer)) andalso (erlang:get({This, '$class'})):clicked(This, Layer)) of
                true ->
                throw({'$return', I});
                false -> ok
            end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1)),
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateInputFocus(This, Layer) ->
        case (not (fun(Target_N85523) -> (erlang:get({Target_N85523, '$class'})):isEmpty(Target_N85523) end)(erlang:get({This, 'clickEnds_pGDInstructionState'}))) of
            true ->
            Last = ((((fun(Target_N85570) -> (erlang:get({Target_N85570, '$class'})):size(Target_N85570) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Focused = ((((erlang:get({Layer, '$class'})):isVisible(Layer) andalso erlang:get({Layer, sceneLayerVisible})) andalso (erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N85689) -> (erlang:get({Target_N85689, '$class'})):get(Target_N85689, Last) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})))) andalso (erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N85742) -> (erlang:get({Target_N85742, '$class'})):get(Target_N85742, Last) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})))),
            (fun(Target_N85790) -> (erlang:get({Target_N85790, '$class'})):click(Target_N85790, Layer, Focused) end)('GDTextInputFocus':getInstance()),
            case Focused of
                true ->
                (fun(Target_N85853) -> (erlang:get({Target_N85853, '$class'})):press(Target_N85853, Layer, ((fun(Target_N85890) -> (erlang:get({Target_N85890, '$class'})):getX(Target_N85890) end)((fun(Target_N85897) -> (erlang:get({Target_N85897, '$class'})):get(Target_N85897, Last) end)(erlang:get({This, 'clickEnds_pGDInstructionState'}))) - (erlang:get({Layer, '$class'})):getXP(Layer))) end)('GDTextInputFocus':getInstance());
                false -> ok
            end;
            false -> ok
        end.

insideChoice(Layer, Point, Bounds, Start) when (is_tuple(Bounds) orelse Bounds =:= undefined), is_integer(Start) ->
        X = ((((erlang:get({Point, '$class'})):getX(Point) - (erlang:get({Layer, '$class'})):getXP(Layer))) * array:get(0, Bounds)),
        Y = ((((erlang:get({Point, '$class'})):getY(Point) - (erlang:get({Layer, '$class'})):getYP(Layer))) * array:get(1, Bounds)),
        Width = erlang:get({erlang:get({Layer, gdObject}), width}),
        Height = erlang:get({erlang:get({Layer, gdObject}), height}),
        ((((X >= (((array:get(Start, Bounds) * Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) andalso (X < (((((array:get(Start, Bounds) + array:get((((Start + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds))) * Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Y >= (((array:get((((Start + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds) * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Y < (((((array:get((((Start + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds) + array:get((((Start + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Bounds))) * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000))).

dialogCoordinate(This, Layer, Horizontal) when is_boolean(Horizontal) ->
        try
        case (fun(Target_N86786) -> (erlang:get({Target_N86786, '$class'})):isEmpty(Target_N86786) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})) of
            true ->
            throw({'$return', (-1)});
            false -> ok
        end,
        Index = ((((fun(Target_N86848) -> (erlang:get({Target_N86848, '$class'})):size(Target_N86848) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Start = (fun(Target_N86902) -> (erlang:get({Target_N86902, '$class'})):get(Target_N86902, Index) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})),
        case (((((erlang:get({Start, '$class'})):getX(Start) < (erlang:get({Layer, '$class'})):getXP(Layer)) orelse ((erlang:get({Start, '$class'})):getX(Start) >= (erlang:get({Layer, '$class'})):getX2(Layer))) orelse ((erlang:get({Start, '$class'})):getY(Start) < (erlang:get({Layer, '$class'})):getYP(Layer))) orelse ((erlang:get({Start, '$class'})):getY(Start) >= (erlang:get({Layer, '$class'})):getY2(Layer))) of
            true ->
            throw({'$return', (-1)});
            false -> ok
        end,
        End = (fun(Target_N87153) -> (erlang:get({Target_N87153, '$class'})):get(Target_N87153, Index) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})),
        case Horizontal of true -> ((erlang:get({End, '$class'})):getX(End) - (erlang:get({Layer, '$class'})):getXP(Layer)); false -> ((erlang:get({End, '$class'})):getY(End) - (erlang:get({Layer, '$class'})):getYP(Layer)) end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

titleHit(This, Layer, Bounds) when (is_tuple(Bounds) orelse Bounds =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N87410'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N87410'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N87410', start}, {local, ?MODULE, 'N87410', bounds}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N87410', bounds}, Bounds),
        try
        case (not (erlang:get({This, '$class'})):layerVisible(This, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName}))) of
            true ->
            throw({'$return', (-1)});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N87410', start}, 2),
            (fun Loop() -> case ((((erlang:get({local, ?MODULE, 'N87410', start}) + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < array:size(erlang:get({local, ?MODULE, 'N87410', bounds}))) of true ->
                case (begin erlang:erase({'$out_array', 'insideChoice', 4, 3}), erlang:put({'$out_array_taking', 'insideChoice', 4, 3}, true), OutArrayCall_N87508 = 'GDInstructionState':insideChoice(Layer, (fun(Target_N87533) -> (erlang:get({Target_N87533, '$class'})):get(Target_N87533, I) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})), allbinary_java:handout({local, ?MODULE, 'N87410', bounds}), erlang:get({local, ?MODULE, 'N87410', start})), erlang:erase({'$out_array_taking', 'insideChoice', 4, 3}), case erlang:erase({'$out_array', 'insideChoice', 4, 3}) of undefined -> ok; OutArray_N87563 -> allbinary_java:out_array_back({local, ?MODULE, 'N87410', bounds}, OutArray_N87563), erlang:put({'$out_array', 'titleHit', 2, 2}, OutArray_N87563) end, OutArrayCall_N87508 end andalso begin erlang:erase({'$out_array', 'insideChoice', 4, 3}), erlang:put({'$out_array_taking', 'insideChoice', 4, 3}, true), OutArrayCall_N87581 = 'GDInstructionState':insideChoice(Layer, (fun(Target_N87606) -> (erlang:get({Target_N87606, '$class'})):get(Target_N87606, I) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})), allbinary_java:handout({local, ?MODULE, 'N87410', bounds}), erlang:get({local, ?MODULE, 'N87410', start})), erlang:erase({'$out_array_taking', 'insideChoice', 4, 3}), case erlang:erase({'$out_array', 'insideChoice', 4, 3}) of undefined -> ok; OutArray_N87636 -> allbinary_java:out_array_back({local, ?MODULE, 'N87410', bounds}, OutArray_N87636), erlang:put({'$out_array', 'titleHit', 2, 2}, OutArray_N87636) end, OutArrayCall_N87581 end) of
                    true ->
                    throw({'$return', (((((erlang:get({local, ?MODULE, 'N87410', start}) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 4)});
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N87410', start}, (((erlang:get({local, ?MODULE, 'N87410', start}) + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)()
        end, allbinary_java:seq(0, (fun(Target_N87798) -> (erlang:get({Target_N87798, '$class'})):size(Target_N87798) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})) - 1)),
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N87410'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

choiceClicked(This, Layer, Bounds) when (is_tuple(Bounds) orelse Bounds =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N87937'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N87937'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N87937', start}, {local, ?MODULE, 'N87937', bounds}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N87937', bounds}, Bounds),
        try
        case (not (erlang:get({This, '$class'})):layerVisible(This, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N87937', start}, 2),
            (fun Loop() -> case ((((erlang:get({local, ?MODULE, 'N87937', start}) + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < array:size(erlang:get({local, ?MODULE, 'N87937', bounds}))) of true ->
                case (begin erlang:erase({'$out_array', 'insideChoice', 4, 3}), erlang:put({'$out_array_taking', 'insideChoice', 4, 3}, true), OutArrayCall_N88030 = 'GDInstructionState':insideChoice(Layer, (fun(Target_N88055) -> (erlang:get({Target_N88055, '$class'})):get(Target_N88055, I) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})), allbinary_java:handout({local, ?MODULE, 'N87937', bounds}), erlang:get({local, ?MODULE, 'N87937', start})), erlang:erase({'$out_array_taking', 'insideChoice', 4, 3}), case erlang:erase({'$out_array', 'insideChoice', 4, 3}) of undefined -> ok; OutArray_N88085 -> allbinary_java:out_array_back({local, ?MODULE, 'N87937', bounds}, OutArray_N88085), erlang:put({'$out_array', 'choiceClicked', 2, 2}, OutArray_N88085) end, OutArrayCall_N88030 end andalso begin erlang:erase({'$out_array', 'insideChoice', 4, 3}), erlang:put({'$out_array_taking', 'insideChoice', 4, 3}, true), OutArrayCall_N88103 = 'GDInstructionState':insideChoice(Layer, (fun(Target_N88128) -> (erlang:get({Target_N88128, '$class'})):get(Target_N88128, I) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})), allbinary_java:handout({local, ?MODULE, 'N87937', bounds}), erlang:get({local, ?MODULE, 'N87937', start})), erlang:erase({'$out_array_taking', 'insideChoice', 4, 3}), case erlang:erase({'$out_array', 'insideChoice', 4, 3}) of undefined -> ok; OutArray_N88158 -> allbinary_java:out_array_back({local, ?MODULE, 'N87937', bounds}, OutArray_N88158), erlang:put({'$out_array', 'choiceClicked', 2, 2}, OutArray_N88158) end, OutArrayCall_N88103 end) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N87937', start}, (((erlang:get({local, ?MODULE, 'N87937', start}) + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)()
        end, allbinary_java:seq(0, (fun(Target_N88294) -> (erlang:get({Target_N88294, '$class'})):size(Target_N88294) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})) - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N87937'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

hasDialogueClick(This) ->
        (not (fun(Target_N88443) -> (erlang:get({Target_N88443, '$class'})):isEmpty(Target_N88443) end)(erlang:get({This, 'clickEnds_pGDInstructionState'}))).

clicked(This, Layer) ->
        try
        lists:foreach(fun(I) ->
            case ((erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N88518) -> (erlang:get({Target_N88518, '$class'})):get(Target_N88518, I) end)(erlang:get({This, 'clickStarts_pGDInstructionState'}))) andalso (erlang:get({This, '$class'})):inside(This, Layer, (fun(Target_N88570) -> (erlang:get({Target_N88570, '$class'})):get(Target_N88570, I) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})))) of
                true ->
                allbinary_java:rput({This, clickedObject}, erlang:get({erlang:get({Layer, gdObject}), name})),
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:seq(0, (fun(Target_N88677) -> (erlang:get({Target_N88677, '$class'})):size(Target_N88677) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})) - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

groupCoordinate(This, Layer, Pixel, Horizontal) when is_integer(Pixel), is_boolean(Horizontal) ->
        try
        Name = allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName}),
        case ((not erlang:get({This, 'groupCamera_pGDInstructionState'})) orelse (not (fun(Target_N89087) -> (erlang:get({Target_N89087, '$class'})):containsKey(Target_N89087, Name) end)(erlang:get({This, 'followedViews_pGDInstructionState'})))) of
            true ->
            throw({'$return', Pixel});
            false -> ok
        end,
        Util = 'GDUtil':getInstance(),
        Center = allbinary_java:divide((case Horizontal of true -> (erlang:get({Util, '$class'})):'SceneWindowWidth'(Util); false -> (erlang:get({Util, '$class'})):'SceneWindowHeight'(Util) end), 2),
        (((((erlang:get({This, '$class'})):projectedOrigin(This, Name, Horizontal) + Center) + trunc(erlang:round((float(((((Pixel - Center) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) / (erlang:get({This, '$class'})):cameraZoom(This, Name))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
overNamedObjects(This, Scene, Game, Name, Point) when (is_list(Name) orelse Name =:= undefined) ->
        try
        Members = 'ArrayList':new(),
        (fun(Target_N89562) -> (erlang:get({Target_N89562, '$class'})):collect(Target_N89562, Scene, Name, Members) end)(erlang:get({This, variables})),
        case (erlang:get({Members, '$class'})):isEmpty(Members) of
            true ->
            (fun(Target_N89636) -> (erlang:get({Target_N89636, '$class'})):collect(Target_N89636, Game, Name, Members) end)(erlang:get({This, variables}));
            false -> ok
        end,
        lists:foreach(fun(Item) ->
            try
            case (((erlang:get({Item, '$class'})):isDestroyed(Item) orelse (not (erlang:get({Item, '$class'})):isVisible(Item))) orelse (not (erlang:get({This, '$class'})):layerVisible(This, allbinary_java:handout({erlang:get({Item, gdObject}), gdLayerName})))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            X = (erlang:get({This, '$class'})):groupCoordinate(This, Item, (erlang:get({Point, '$class'})):getX(Point), true),
            Y = (erlang:get({This, '$class'})):groupCoordinate(This, Item, (erlang:get({Point, '$class'})):getY(Point), false),
            case (erlang:get({Item, viewControl}) =/= erlang:get(allbinary_java:static_key('GDViewControl', 'EMPTY'))) of
                true ->
                case (fun(Target_N90140) -> (erlang:get({Target_N90140, '$class'})):contains(Target_N90140, (X - (erlang:get({Item, '$class'})):getXP(Item)), (Y - (erlang:get({Item, '$class'})):getYP(Item))) end)(erlang:get({Item, viewControl})) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false ->
                case ((((X >= (erlang:get({Item, '$class'})):getXP(Item)) andalso (X < (erlang:get({Item, '$class'})):getX2(Item))) andalso (Y >= (erlang:get({Item, '$class'})):getYP(Item))) andalso (Y < (erlang:get({Item, '$class'})):getY2(Item))) of
                true ->
                throw({'$return', true});
                false -> ok
            end
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Members)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

usesGroupCamera(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (erlang:get({This, 'groupCamera_pGDInstructionState'}) andalso (fun(Target_N90473) -> (erlang:get({Target_N90473, '$class'})):containsKey(Target_N90473, Layer) end)(erlang:get({This, 'followedViews_pGDInstructionState'}))).

dragCancelled(This, Layer) ->
        (fun(Target_N90915) -> (erlang:get({Target_N90915, '$class'})):contains(Target_N90915, Layer) end)(erlang:get({This, 'cancelledDrags_pGDInstructionState'})).

% throws Exception
cancelDrag(This, Layer, Duration, Easing) when is_integer(Duration), (is_list(Easing) orelse Easing =:= undefined) ->
        try
        Origin = (fun(Target_N91010) -> (erlang:get({Target_N91010, '$class'})):get(Target_N91010, Layer) end)(erlang:get({This, 'dragOrigins_pGDInstructionState'})),
        case (((((Origin =:= undefined) orelse (erlang:get({Origin, anyType}) =/= erlang:get({Layer, gdObject}))) orelse (erlang:get({Layer, '$class'})):isDestroyed(Layer)) orelse (erlang:get({This, '$class'})):dragging(This, Layer, erlang:get({Origin, behavior}))) orelse (fun(Target_N91185) -> (erlang:get({Target_N91185, '$class'})):containsKey(Target_N91185, Layer) end)(erlang:get({This, 'dragReturns_pGDInstructionState'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N91230) -> (erlang:get({Target_N91230, '$class'})):startPosition(Target_N91230, Layer, erlang:get(allbinary_java:static_key('GDInstructionState', 'RETURN_TWEEN')), erlang:get({Origin, x}), erlang:get({Origin, y}), Easing, (erlang:get({This, '$class'})):sceneTime(This), erlang:max(0, Duration), false) end)(erlang:get({This, tweens})),
        (erlang:get({This, '$class'})):enableBehavior(This, Layer, erlang:get({Origin, behavior}), false),
        (fun(Target_N91412) -> (erlang:get({Target_N91412, '$class'})):put(Target_N91412, Layer, Origin) end)(erlang:get({This, 'dragReturns_pGDInstructionState'})),
        (fun(Target_N91454) -> (erlang:get({Target_N91454, '$class'})):remove(Target_N91454, Layer) end)(erlang:get({This, 'dragOrigins_pGDInstructionState'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
finishDragReturns(This) ->
        try
        case (fun(Target_N91588) -> (erlang:get({Target_N91588, '$class'})):isEmpty(Target_N91588) end)(erlang:get({This, 'dragReturns_pGDInstructionState'})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Layers = (fun(Target_N91636) -> (erlang:get({Target_N91636, '$class'})):iterator(Target_N91636) end)((fun(Target_N91643) -> (erlang:get({Target_N91643, '$class'})):keySet(Target_N91643) end)(erlang:get({This, 'dragReturns_pGDInstructionState'}))),
        (fun Loop() -> case (erlang:get({Layers, '$class'})):hasNext(Layers) of true ->
            Layer = (erlang:get({Layers, '$class'})):next(Layers),
            Origin = (fun(Target_N91766) -> (erlang:get({Target_N91766, '$class'})):get(Target_N91766, Layer) end)(erlang:get({This, 'dragReturns_pGDInstructionState'})),
            case ((erlang:get({Layer, '$class'})):isDestroyed(Layer) orelse (erlang:get({Layer, gdObject}) =/= erlang:get({Origin, anyType}))) of
                true ->
                (erlang:get({Layers, '$class'})):remove(Layers);
                false ->
                case (fun(Target_N91876) -> (erlang:get({Target_N91876, '$class'})):finished(Target_N91876, Layer, erlang:get(allbinary_java:static_key('GDInstructionState', 'RETURN_TWEEN'))) end)(erlang:get({This, tweens})) of
                true ->
                (erlang:get({This, '$class'})):enableBehavior(This, Layer, erlang:get({Origin, behavior}), true),
                (fun(Target_N91976) -> (erlang:get({Target_N91976, '$class'})):add(Target_N91976, Layer) end)(erlang:get({This, 'cancelledDrags_pGDInstructionState'})),
                (erlang:get({Layers, '$class'})):remove(Layers);
                false -> ok
            end
            end,
            Loop();
        false -> ok end end)()
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

dragging(This, Layer, Behavior) when (is_list(Behavior) orelse Behavior =:= undefined) ->
        try
        lists:foreach(fun(Drag) ->
            case ((erlang:get({Drag, layer}) =:= Layer) andalso (Behavior =:= erlang:get({Drag, behavior}))) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N92211) -> (erlang:get({Target_N92211, '$class'})):values(Target_N92211) end)(erlang:get({This, 'drags_pGDInstructionState'})))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

dropped(This, Layer) ->
        (fun(Target_N92342) -> (erlang:get({Target_N92342, '$class'})):contains(Target_N92342, Layer) end)(erlang:get({This, 'dropped_pGDInstructionState'})).

% throws Exception
beginDrag(This, Id, Candidates, Behavior, OriginX, OriginY) when is_integer(Id), (is_list(Behavior) orelse Behavior =:= undefined), is_number(OriginX), is_number(OriginY) ->
        try
        case (not (fun(Target_N92426) -> (erlang:get({Target_N92426, '$class'})):containsKey(Target_N92426, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Point = (fun(Target_N92486) -> (erlang:get({Target_N92486, '$class'})):get(Target_N92486, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})),
        Selected = (erlang:get({This, '$class'})):pickAt(This, Candidates, ((erlang:get({Point, '$class'})):getX(Point) + trunc(erlang:round(OriginX))), ((erlang:get({Point, '$class'})):getY(Point) + trunc(erlang:round(OriginY)))),
        case (Selected < 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Layer = (erlang:get({Candidates, '$class'})):get(Candidates, Selected),
        case ((not (erlang:get({This, '$class'})):enabled(This, Layer, Behavior)) orelse (not (erlang:get({Layer, '$class'})):isVisible(Layer))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ((fun(Target_N92882) -> (erlang:get({Target_N92882, '$class'})):containsKey(Target_N92882, Id) end)(erlang:get({This, 'drags_pGDInstructionState'})) andalso ((fun(Target_N92916) -> (erlang:get({Target_N92916, '$class'})):getZP(Target_N92916) end)(erlang:get({(fun(Target_N92930) -> (erlang:get({Target_N92930, '$class'})):get(Target_N92930, Id) end)(erlang:get({This, 'drags_pGDInstructionState'})), layer})) > (erlang:get({Layer, '$class'})):getZP(Layer))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        lists:foreach(fun(Active) ->
            case (erlang:get({Active, layer}) =:= Layer) of
                true ->
                throw({'$return', ok});
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N93044) -> (erlang:get({Target_N93044, '$class'})):values(Target_N93044) end)(erlang:get({This, 'drags_pGDInstructionState'})))),
        (fun(Target_N93097) -> (erlang:get({Target_N93097, '$class'})):put(Target_N93097, Layer, 'DragOrigin':new(Layer, Behavior)) end)(erlang:get({This, 'dragOrigins_pGDInstructionState'})),
        (fun(Target_N93162) -> (erlang:get({Target_N93162, '$class'})):put(Target_N93162, Id, 'Drag':new(Layer, Behavior, (erlang:get({This, '$class'})):groupCoordinate(This, Layer, (erlang:get({Point, '$class'})):getX(Point), true), (erlang:get({This, '$class'})):groupCoordinate(This, Layer, (erlang:get({Point, '$class'})):getY(Point), false))) end)(erlang:get({This, 'drags_pGDInstructionState'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
startTouch(This, Id, Point) when is_integer(Id) ->
        (fun(Target_N93458) -> (erlang:get({Target_N93458, '$class'})):pressed(Target_N93458, Id, Point) end)(erlang:get({This, relativePointer})),
        (fun(Target_N93500) -> (erlang:get({Target_N93500, '$class'})):remove(Target_N93500, Id) end)(erlang:get({This, 'drags_pGDInstructionState'})),
        erlang:put({This, 'pressedButton_pGDInstructionState'}, (fun(Target_N93549) -> (erlang:get({Target_N93549, '$class'})):latestButton(Target_N93549) end)('GDPointer':getInstance())),
        case (erlang:get({This, 'pressedButton_pGDInstructionState'}) =:= 1) of
            true ->
            (erlang:get({This, '$class'})):controlInput(This, Id, Point, true, false);
            false -> ok
        end,
        erlang:put({This, 'pressNumber_pGDInstructionState'}, ((erlang:get({This, 'pressNumber_pGDInstructionState'}) + 1 + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
        erlang:put({This, touchStarted}, true),
        case (erlang:get({This, 'pressedButton_pGDInstructionState'}) =:= 1) of
            true ->
            (fun(Target_N93723) -> (erlang:get({Target_N93723, '$class'})):'begin'(Target_N93723, Id, Point, erlang:get({This, 'sceneMillis_pGDInstructionState'})) end)(erlang:get({This, swipe})),
            (fun(Target_N93776) -> (erlang:get({Target_N93776, '$class'})):'begin'(Target_N93776, Id, Point, erlang:get({This, 'sceneMillis_pGDInstructionState'})) end)(erlang:get({This, objectSwipe}));
            false -> ok
        end,
        (fun(Target_N93832) -> (erlang:get({Target_N93832, '$class'})):add(Target_N93832, Id) end)(erlang:get({This, 'touchStarts_pGDInstructionState'})),
        (fun(Target_N93866) -> (erlang:get({Target_N93866, '$class'})):put(Target_N93866, Id, Point) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})),
        (fun(Target_N93908) -> (erlang:get({Target_N93908, '$class'})):put(Target_N93908, Id, Point) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})).

% throws Exception
moveTouch(This, Id, Point, Ended) when is_integer(Id), is_boolean(Ended) ->
        (erlang:get({This, '$class'})):controlInput(This, Id, Point, false, Ended),
        (fun(Target_N94079) -> (erlang:get({Target_N94079, '$class'})):move(Target_N94079, Id, Point, Ended, erlang:get({This, 'sceneMillis_pGDInstructionState'}), erlang:get({This, 'frameIndex_pGDInstructionState'})) end)(erlang:get({This, swipe})),
        (fun(Target_N94151) -> (erlang:get({Target_N94151, '$class'})):move(Target_N94151, Id, Point, Ended, erlang:get({This, 'sceneMillis_pGDInstructionState'}), erlang:get({This, 'frameIndex_pGDInstructionState'})) end)(erlang:get({This, objectSwipe})),
        case (fun(Target_N94223) -> (erlang:get({Target_N94223, '$class'})):containsKey(Target_N94223, Id) end)(erlang:get({This, 'drags_pGDInstructionState'})) of
            true ->
            Drag = (fun(Target_N94276) -> (erlang:get({Target_N94276, '$class'})):get(Target_N94276, Id) end)(erlang:get({This, 'drags_pGDInstructionState'})),
            case ((not (fun(Target_N94333) -> (erlang:get({Target_N94333, '$class'})):isDestroyed(Target_N94333) end)(erlang:get({Drag, layer}))) andalso (erlang:get({This, '$class'})):enabled(This, erlang:get({Drag, layer}), erlang:get({Drag, behavior}))) of
                true ->
                Previous = (fun(Target_N94469) -> (erlang:get({Target_N94469, '$class'})):getOrDefault(Target_N94469, Id, Point) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})),
                case (((not Ended) orelse ((erlang:get({Previous, '$class'})):getX(Previous) =/= (erlang:get({Point, '$class'})):getX(Point))) orelse ((erlang:get({Previous, '$class'})):getY(Previous) =/= (erlang:get({Point, '$class'})):getY(Point))) of
                    true ->
                    (fun(Target_N94635) -> (erlang:get({Target_N94635, '$class'})):setPosition(Target_N94635, ((erlang:get({This, '$class'})):groupCoordinate(This, erlang:get({Drag, layer}), (erlang:get({Point, '$class'})):getX(Point), true) - erlang:get({Drag, offsetX})), ((erlang:get({This, '$class'})):groupCoordinate(This, erlang:get({Drag, layer}), (erlang:get({Point, '$class'})):getY(Point), false) - erlang:get({Drag, offsetY})), (fun(Target_N94802) -> (erlang:get({Target_N94802, '$class'})):getZP(Target_N94802) end)(erlang:get({Drag, layer}))) end)(erlang:get({Drag, layer})),
                    (fun(Target_N94832) -> (erlang:get({Target_N94832, '$class'})):updateGDObject(Target_N94832, 0) end)(erlang:get({Drag, layer}));
                    false -> ok
                end,
                case Ended of
                    true ->
                    (fun(Target_N94886) -> (erlang:get({Target_N94886, '$class'})):add(Target_N94886, erlang:get({Drag, layer})) end)(erlang:get({This, 'dropped_pGDInstructionState'}));
                    false -> ok
                end;
                false ->
                (fun(Target_N94413) -> (erlang:get({Target_N94413, '$class'})):remove(Target_N94413, Id) end)(erlang:get({This, 'drags_pGDInstructionState'}))
            end,
            case Ended of
                true ->
                (fun(Target_N94950) -> (erlang:get({Target_N94950, '$class'})):remove(Target_N94950, Id) end)(erlang:get({This, 'drags_pGDInstructionState'}));
                false -> ok
            end;
            false -> ok
        end,
        (fun(Target_N94990) -> (erlang:get({Target_N94990, '$class'})):moved(Target_N94990, Id, Point, Ended) end)(erlang:get({This, relativePointer})),
        case Ended of
            true ->
            (fun(Target_N95139) -> (erlang:get({Target_N95139, '$class'})):add(Target_N95139, Id) end)(erlang:get({This, 'touchEnds_pGDInstructionState'})),
            case (fun(Target_N95173) -> (erlang:get({Target_N95173, '$class'})):containsKey(Target_N95173, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})) of
                true ->
                (fun(Target_N95211) -> (erlang:get({Target_N95211, '$class'})):add(Target_N95211, (fun(Target_N95231) -> (erlang:get({Target_N95231, '$class'})):remove(Target_N95231, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})),
                (fun(Target_N95267) -> (erlang:get({Target_N95267, '$class'})):add(Target_N95267, Point) end)(erlang:get({This, 'clickEnds_pGDInstructionState'}));
                false -> ok
            end,
            (fun(Target_N95304) -> (erlang:get({Target_N95304, '$class'})):remove(Target_N95304, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}));
            false ->
            case (fun(Target_N95051) -> (erlang:get({Target_N95051, '$class'})):containsKey(Target_N95051, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})) of
            true ->
            (fun(Target_N95089) -> (erlang:get({Target_N95089, '$class'})):put(Target_N95089, Id, Point) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}));
            false -> ok
        end
        end.

% throws Exception
updateButton(This, Layer, Type, Asset, Idle, Focused, Pressed, EaseIn, EaseOut, FadeIn, FadeOut, Thickness, Outline, X, Y) when (is_list(Type) orelse Type =:= undefined), (is_list(Asset) orelse Asset =:= undefined), (is_list(Idle) orelse Idle =:= undefined), (is_list(Focused) orelse Focused =:= undefined), (is_list(Pressed) orelse Pressed =:= undefined), (is_list(EaseIn) orelse EaseIn =:= undefined), (is_list(EaseOut) orelse EaseOut =:= undefined), is_integer(FadeIn), is_integer(FadeOut), is_integer(Thickness), (is_list(Outline) orelse Outline =:= undefined), is_integer(X), is_integer(Y) ->
        try
        case ((not erlang:get({Layer, sceneLayerVisible})) orelse (erlang:get({Layer, '$class'})):isDestroyed(Layer)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ((((erlang:get({Layer, bitmapText}) =/= erlang:get(allbinary_java:static_key('GDBitmapText', 'EMPTY'))) andalso ((fun(Target_N95553) -> (erlang:get({Target_N95553, '$class'})):width(Target_N95553) end)(erlang:get({Layer, bitmapText})) > 0)) andalso ((fun(Target_N95587) -> (erlang:get({Target_N95587, '$class'})):height(Target_N95587) end)(erlang:get({Layer, bitmapText})) > 0)) andalso (((((erlang:get({erlang:get({Layer, gdObject}), width}) =/= (fun(Target_N95660) -> (erlang:get({Target_N95660, '$class'})):width(Target_N95660) end)(erlang:get({Layer, bitmapText}))) orelse (erlang:get({erlang:get({Layer, gdObject}), height}) =/= (fun(Target_N95713) -> (erlang:get({Target_N95713, '$class'})):height(Target_N95713) end)(erlang:get({Layer, bitmapText})))) orelse ((erlang:get({Layer, '$class'})):getWidth(Layer) =/= (fun(Target_N95759) -> (erlang:get({Target_N95759, '$class'})):width(Target_N95759) end)(erlang:get({Layer, bitmapText})))) orelse ((erlang:get({Layer, '$class'})):getHeight(Layer) =/= (fun(Target_N95805) -> (erlang:get({Target_N95805, '$class'})):height(Target_N95805) end)(erlang:get({Layer, bitmapText})))))) of
            true ->
            (erlang:get({Layer, '$class'})):setTextGeometry(Layer, (fun(Target_N95858) -> (erlang:get({Target_N95858, '$class'})):width(Target_N95858) end)(erlang:get({Layer, bitmapText})), (fun(Target_N95882) -> (erlang:get({Target_N95882, '$class'})):height(Target_N95882) end)(erlang:get({Layer, bitmapText})));
            false -> ok
        end,
        Down = (erlang:get({This, '$class'})):pressing(This, Layer),
        Over = ((not (erlang:get({This, '$class'})):pressedOutside(This, Layer)) andalso (erlang:get({This, '$class'})):hovered(This, Layer, X, Y)),
        Active = (Down orelse Over),
        case (erlang:get({Layer, bitmapText}) =/= erlang:get(allbinary_java:static_key('GDBitmapText', 'EMPTY'))) of
            true ->
            Effect = case Down of true -> Pressed; false -> case Over of true -> Focused; false -> Idle end end,
            case lists:suffix("ButtonObjectEffects", Type) of
                true ->
                (fun(Target_N96398) -> (erlang:get({Target_N96398, '$class'})):buttonOutline(Target_N96398, case (Effect =:= "") of true -> 0; false -> Thickness end, Outline) end)(erlang:get({Layer, bitmapText}));
                false ->
                case (lists:suffix("ButtonColorTintTween", Type) andalso (not (Effect =:= ""))) of
                true ->
                (fun(Target_N96332) -> (erlang:get({Target_N96332, '$class'})):setTint(Target_N96332, 'GDRichText':rgb(Effect)) end)(erlang:get({Layer, bitmapText}));
                false -> ok
            end
            end,
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({Layer, buttonEffect}) =:= erlang:get(allbinary_java:static_key('GDButtonEffect', 'EMPTY'))) of
            true ->
            allbinary_java:rput({Layer, buttonEffect}, 'GDButtonEffect':new(Type, Asset, Thickness, Outline));
            false -> ok
        end,
        (fun(Target_N96598) -> (erlang:get({Target_N96598, '$class'})):update(Target_N96598, Layer, case Down of true -> "Pressed"; false -> case Over of true -> "Focused"; false -> "Idle" end end, case Down of true -> Pressed; false -> case Over of true -> Focused; false -> Idle end end, (erlang:get({This, '$class'})):sceneTime(This), case Active of true -> EaseIn; false -> EaseOut end, case Active of true -> FadeIn; false -> FadeOut end) end)(erlang:get({Layer, buttonEffect}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

spawner(This, Layer) ->
        case (not (fun(Target_N97214) -> (erlang:get({Target_N97214, '$class'})):containsKey(Target_N97214, Layer) end)(erlang:get({This, 'spawners_pGDInstructionState'}))) of
            true ->
            (fun(Target_N97253) -> (erlang:get({Target_N97253, '$class'})):put(Target_N97253, Layer, 'GDObjectSpawner':new()) end)(erlang:get({This, 'spawners_pGDInstructionState'}));
            false -> ok
        end,
        (fun(Target_N97302) -> (erlang:get({Target_N97302, '$class'})):get(Target_N97302, Layer) end)(erlang:get({This, 'spawners_pGDInstructionState'})).

% throws Exception
stepLinkedPaths(This, Layers, Behavior, Elapsed, Acceleration, Maximum, Rotate, RotationSpeed, Offset) when (is_list(Behavior) orelse Behavior =:= undefined), is_integer(Elapsed), is_number(Acceleration), is_number(Maximum), is_boolean(Rotate), is_number(RotationSpeed), is_number(Offset) ->
        lists:foreach(fun(I) ->
            Actor = (erlang:get({Layers, '$class'})):get(Layers, I),
            case (erlang:get({Actor, '$class'})):isDestroyed(Actor) of
                true ->
                (fun(Target_N97785) -> (erlang:get({Target_N97785, '$class'})):remove(Target_N97785, Actor) end)(erlang:get({This, linkMotion}));
                false ->
                case ((fun(Target_N97569) -> (erlang:get({Target_N97569, '$class'})):containsKey(Target_N97569, Actor) end)(erlang:get({This, linkMotion})) andalso (erlang:get({This, '$class'})):enabled(This, Actor, Behavior)) of
                true ->
                (fun(Target_N97638) -> (erlang:get({Target_N97638, '$class'})):step(Target_N97638, Actor, (erlang:get({This, '$class'})):layerDelta(This, allbinary_java:handout({erlang:get({Actor, gdObject}), gdLayerName}), Elapsed), Acceleration, Maximum, Rotate, RotationSpeed, Offset) end)((fun(Target_N97645) -> (erlang:get({Target_N97645, '$class'})):get(Target_N97645, Actor) end)(erlang:get({This, linkMotion})));
                false -> ok
            end
            end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1)).

% throws Exception
stepTurrets(This, Layers, Name, Elapsed) when (is_list(Name) orelse Name =:= undefined), is_integer(Elapsed) ->
        lists:foreach(fun(I) ->
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case ((not (erlang:get({Layer, '$class'})):isDestroyed(Layer)) andalso (erlang:get({This, '$class'})):enabled(This, Layer, Name)) of
                true ->
                (fun(Target_N98248) -> (erlang:get({Target_N98248, '$class'})):step(Target_N98248, Layer, (erlang:get({This, '$class'})):layerDelta(This, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName}), Elapsed)) end)((fun(Target_N98255) -> (erlang:get({Target_N98255, '$class'})):turret(Target_N98255, Name) end)(erlang:get({Layer, gdObject})));
                false -> ok
            end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1)).

% throws Exception
updateAbilities(This, Layer) ->
        try
        (fun(Target_N98536) -> (erlang:get({Target_N98536, '$class'})):'begin'(Target_N98536, (erlang:get({This, '$class'})):sceneTime(This)) end)(erlang:get({Layer, abilities})),
        case (((erlang:get({Layer, '$class'})):isDestroyed(Layer) orelse (not erlang:get({Layer, sceneLayerVisible}))) orelse (not (erlang:get({Layer, '$class'})):isVisible(Layer))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (fun(Target_N98660) -> (erlang:get({Target_N98660, '$class'})):keys(Target_N98660) end)(erlang:get({Layer, abilities})) of
            true ->
            lists:foreach(fun(Index) ->
                Key = (fun(Target_N98715) -> (erlang:get({Target_N98715, '$class'})):key(Target_N98715, Index) end)(erlang:get({Layer, abilities})),
                case (not (Key =:= "")) of
                    true ->
                    (fun(Target_N98798) -> (erlang:get({Target_N98798, '$class'})):input(Target_N98798, Index, (erlang:get({This, '$class'})):held(This, Key), (erlang:get({This, '$class'})):justPressed(This, Key)) end)(erlang:get({Layer, abilities}));
                    false -> ok
                end
            end, allbinary_java:seq(0, (fun(Target_N98895) -> (erlang:get({Target_N98895, '$class'})):count(Target_N98895) end)(erlang:get({Layer, abilities})) - 1));
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            Down = (fun(Target_N98992) -> (erlang:get({Target_N98992, '$class'})):get(Target_N98992, Index) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})),
            Up = (fun(Target_N99056) -> (erlang:get({Target_N99056, '$class'})):get(Target_N99056, Index) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})),
            (fun(Target_N99105) -> (erlang:get({Target_N99105, '$class'})):click(Target_N99105, ((erlang:get({Down, '$class'})):getX(Down) - (erlang:get({Layer, '$class'})):getXP(Layer)), ((erlang:get({Down, '$class'})):getY(Down) - (erlang:get({Layer, '$class'})):getYP(Layer)), ((erlang:get({Up, '$class'})):getX(Up) - (erlang:get({Layer, '$class'})):getXP(Layer)), ((erlang:get({Up, '$class'})):getY(Up) - (erlang:get({Layer, '$class'})):getYP(Layer))) end)(erlang:get({Layer, abilities}))
        end, allbinary_java:seq(0, (fun(Target_N99295) -> (erlang:get({Target_N99295, '$class'})):size(Target_N99295) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})) - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
updateScroll(This, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N99413'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N99413'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N99413', start}, {local, ?MODULE, 'N99413', start}]] end,
        try
        try
        case ((not erlang:get({Layer, sceneLayerVisible})) orelse (erlang:get({Layer, '$class'})):isDestroyed(Layer)) of
            true ->
            (fun(Target_N99474) -> (erlang:get({Target_N99474, '$class'})):'end'(Target_N99474) end)(erlang:get({Layer, scrollView})),
            throw({'$return', ok});
            false -> ok
        end,
        X = (erlang:get({Layer, '$class'})):getXP(Layer),
        Y = (erlang:get({Layer, '$class'})):getYP(Layer),
        lists:foreach(fun(Id) ->
            erlang:put({local, ?MODULE, 'N99413', start}, (fun(Target_N99623) -> (erlang:get({Target_N99623, '$class'})):get(Target_N99623, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))),
            case (fun(Target_N99672) -> (erlang:get({Target_N99672, '$class'})):containsKey(Target_N99672, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})) of
                true ->
                (fun(Target_N99710) -> (erlang:get({Target_N99710, '$class'})):drag(Target_N99710, Id, ((fun(Target_N99747) -> (erlang:get({Target_N99747, '$class'})):getX(Target_N99747) end)(erlang:get({local, ?MODULE, 'N99413', start})) - X), ((fun(Target_N99776) -> (erlang:get({Target_N99776, '$class'})):getY(Target_N99776) end)(erlang:get({local, ?MODULE, 'N99413', start})) - Y), ((fun(Target_N99805) -> (erlang:get({Target_N99805, '$class'})):getY(Target_N99805) end)((fun(Target_N99812) -> (erlang:get({Target_N99812, '$class'})):get(Target_N99812, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}))) - Y), false) end)(erlang:get({Layer, scrollView}));
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N99864) -> (erlang:get({Target_N99864, '$class'})):keySet(Target_N99864) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})))),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N99413', start}, (fun(Target_N99936) -> (erlang:get({Target_N99936, '$class'})):get(Target_N99936, I) end)(erlang:get({This, 'clickStarts_pGDInstructionState'}))),
            (fun(Target_N99985) -> (erlang:get({Target_N99985, '$class'})):drag(Target_N99985, 0, ((fun(Target_N100018) -> (erlang:get({Target_N100018, '$class'})):getX(Target_N100018) end)(erlang:get({local, ?MODULE, 'N99413', start})) - X), ((fun(Target_N100047) -> (erlang:get({Target_N100047, '$class'})):getY(Target_N100047) end)(erlang:get({local, ?MODULE, 'N99413', start})) - Y), ((fun(Target_N100076) -> (erlang:get({Target_N100076, '$class'})):getY(Target_N100076) end)((fun(Target_N100083) -> (erlang:get({Target_N100083, '$class'})):get(Target_N100083, I) end)(erlang:get({This, 'clickEnds_pGDInstructionState'}))) - Y), true) end)(erlang:get({Layer, scrollView}))
        end, allbinary_java:seq(0, (fun(Target_N100144) -> (erlang:get({Target_N100144, '$class'})):size(Target_N100144) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})) - 1)),
        case (fun(Target_N100210) -> (erlang:get({Target_N100210, '$class'})):isEmpty(Target_N100210) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})) of
            true ->
            (fun(Target_N100237) -> (erlang:get({Target_N100237, '$class'})):'end'(Target_N100237) end)(erlang:get({Layer, scrollView}));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N99413'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

pinching(This) ->
        ((fun(Target_N100335) -> (erlang:get({Target_N100335, '$class'})):size(Target_N100335) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})) =:= 2).

pinchCenter(This, Horizontal, Layer) when is_boolean(Horizontal), (is_list(Layer) orelse Layer =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N100378'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N100378'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N100378', sum}]] end,
        try
        try
        case (not (erlang:get({This, '$class'})):pinching(This)) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N100378', sum}, 0.0),
        lists:foreach(fun(Point) ->
            erlang:put({local, ?MODULE, 'N100378', sum}, (erlang:get({local, ?MODULE, 'N100378', sum}) + case Horizontal of true -> (erlang:get({Point, '$class'})):getX(Point); false -> (erlang:get({Point, '$class'})):getY(Point) end))
        end, allbinary_java:for_each_list((fun(Target_N100519) -> (erlang:get({Target_N100519, '$class'})):values(Target_N100519) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})))),
        ((erlang:get({local, ?MODULE, 'N100378', sum}) / 2.0) + float((case Horizontal of true -> (erlang:get({This, '$class'})):cameraLeft(This, Layer); false -> (erlang:get({This, '$class'})):cameraTop(This, Layer) end)))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N100378'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

startedTouches(This) ->
        (fun(Target_N100731) -> (erlang:get({Target_N100731, '$class'})):size(Target_N100731) end)(erlang:get({This, 'touchStarts_pGDInstructionState'})).

hasPointer(This, Id) when is_integer(Id) ->
        (fun(Target_N100780) -> (erlang:get({Target_N100780, '$class'})):containsKey(Target_N100780, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})).

startedId(This, Index) when is_integer(Index) ->
        try
        case ((Index < 0) orelse (Index >= (fun(Target_N100889) -> (erlang:get({Target_N100889, '$class'})):size(Target_N100889) end)(erlang:get({This, 'touchStarts_pGDInstructionState'})))) of
            true ->
            throw({'$return', (-1)});
            false -> ok
        end,
        (fun(Target_N100934) -> (erlang:get({Target_N100934, '$class'})):get(Target_N100934, Index) end)(erlang:get({This, 'touchStarts_pGDInstructionState'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

hasTouchEnded(This) ->
        (not (fun(Target_N101021) -> (erlang:get({Target_N101021, '$class'})):isEmpty(Target_N101021) end)(erlang:get({This, 'touchEnds_pGDInstructionState'}))).

ended(This, Id) when is_integer(Id) ->
        (fun(Target_N101071) -> (erlang:get({Target_N101071, '$class'})):contains(Target_N101071, Id) end)(erlang:get({This, 'touchEnds_pGDInstructionState'})).

touchCoordinate(This, Id, Horizontal) when is_integer(Id), is_boolean(Horizontal) ->
        try
        case (not (fun(Target_N101158) -> (erlang:get({Target_N101158, '$class'})):containsKey(Target_N101158, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}))) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        Point = (fun(Target_N101223) -> (erlang:get({Target_N101223, '$class'})):get(Target_N101223, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})),
        case Horizontal of true -> (erlang:get({Point, '$class'})):getX(Point); false -> (erlang:get({Point, '$class'})):getY(Point) end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

draggingControl(This, Layer) ->
        (fun(Target_N101641) -> (erlang:get({Target_N101641, '$class'})):containsValue(Target_N101641, Layer) end)(erlang:get({This, 'controlPointers_pGDInstructionState'})).

hasViewControl(This, Layer) ->
        (fun(Target_N101721) -> (erlang:get({Target_N101721, '$class'})):contains(Target_N101721, Layer) end)(erlang:get({This, 'viewControls_pGDInstructionState'})).

addViewControl(This, Layer) ->
        case (not (fun(Target_N101805) -> (erlang:get({Target_N101805, '$class'})):contains(Target_N101805, Layer) end)(erlang:get({This, 'viewControls_pGDInstructionState'}))) of
            true ->
            (fun(Target_N101844) -> (erlang:get({Target_N101844, '$class'})):add(Target_N101844, Layer) end)(erlang:get({This, 'viewControls_pGDInstructionState'}));
            false -> ok
        end.

% throws Exception
controlInput(This, Id, Point, Press, Ended) when is_integer(Id), is_boolean(Press), is_boolean(Ended) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N101922'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N101922'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N101922', control}, {local, ?MODULE, 'N101922', control}]] end,
        try
        case Press of
            true ->
            (fun(Target_N101949) -> (erlang:get({Target_N101949, '$class'})):remove(Target_N101949, Id) end)(erlang:get({This, 'controlPointers_pGDInstructionState'})),
            try lists:foreach(fun(Item_N101980) -> erlang:put({local, ?MODULE, 'N101922', control}, Item_N101980),
                case ((((fun(Target_N102003) -> (erlang:get({Target_N102003, '$class'})):isVisible(Target_N102003) end)(erlang:get({local, ?MODULE, 'N101922', control})) andalso (not (fun(Target_N102023) -> (erlang:get({Target_N102023, '$class'})):isDestroyed(Target_N102023) end)(erlang:get({local, ?MODULE, 'N101922', control})))) andalso (erlang:get({This, '$class'})):layerVisible(This, allbinary_java:handout({erlang:get({erlang:get({local, ?MODULE, 'N101922', control}), gdObject}), gdLayerName}))) andalso (fun(Target_N102080) -> (erlang:get({Target_N102080, '$class'})):contains(Target_N102080, ((erlang:get({Point, '$class'})):getX(Point) - (fun(Target_N102125) -> (erlang:get({Target_N102125, '$class'})):getXP(Target_N102125) end)(erlang:get({local, ?MODULE, 'N101922', control}))), ((erlang:get({Point, '$class'})):getY(Point) - (fun(Target_N102162) -> (erlang:get({Target_N102162, '$class'})):getYP(Target_N102162) end)(erlang:get({local, ?MODULE, 'N101922', control})))) end)(erlang:get({erlang:get({local, ?MODULE, 'N101922', control}), viewControl}))) of
                    true ->
                    (fun(Target_N102190) -> (erlang:get({Target_N102190, '$class'})):put(Target_N102190, Id, erlang:get({local, ?MODULE, 'N101922', control})) end)(erlang:get({This, 'controlPointers_pGDInstructionState'})),
                    throw('$break');
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, 'viewControls_pGDInstructionState'}))) catch throw:'$break' -> ok end;
            false -> ok
        end,
        case (fun(Target_N102285) -> (erlang:get({Target_N102285, '$class'})):containsKey(Target_N102285, Id) end)(erlang:get({This, 'controlPointers_pGDInstructionState'})) of
            true ->
            erlang:put({local, ?MODULE, 'N101922', control}, (fun(Target_N102338) -> (erlang:get({Target_N102338, '$class'})):get(Target_N102338, Id) end)(erlang:get({This, 'controlPointers_pGDInstructionState'}))),
            (fun(Target_N102387) -> (erlang:get({Target_N102387, '$class'})):input(Target_N102387, ((erlang:get({Point, '$class'})):getX(Point) - (fun(Target_N102432) -> (erlang:get({Target_N102432, '$class'})):getXP(Target_N102432) end)(erlang:get({local, ?MODULE, 'N101922', control}))), Press) end)(erlang:get({erlang:get({local, ?MODULE, 'N101922', control}), viewControl})),
            (fun(Target_N102463) -> (erlang:get({Target_N102463, '$class'})):put(Target_N102463, erlang:get({local, ?MODULE, 'N101922', control}), (fun(Target_N102491) -> (erlang:get({Target_N102491, '$class'})):value(Target_N102491) end)(erlang:get({erlang:get({local, ?MODULE, 'N101922', control}), viewControl}))) end)(erlang:get({This, sliderValues})),
            case Ended of
                true ->
                (fun(Target_N102537) -> (erlang:get({Target_N102537, '$class'})):remove(Target_N102537, Id) end)(erlang:get({This, 'controlPointers_pGDInstructionState'}));
                false -> ok
            end;
            false -> ok
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N101922'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

addStrokeSurface(This, Layer, Width, Height, Background, Color) when is_integer(Width), is_integer(Height), is_integer(Background), is_integer(Color) ->
        try
        case ((Width =< 0) orelse (Height =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:rput({Layer, strokeSurface}, 'GDStrokeSurface':new(Width, Height)),
        (fun(Target_N102998) -> (erlang:get({Target_N102998, '$class'})):setColor(Target_N102998, Color) end)(erlang:get({Layer, strokeSurface})),
        erlang:put({This, 'strokeBackground_pGDInstructionState'}, (16#ff000000 bor Background)),
        case (not (fun(Target_N103078) -> (erlang:get({Target_N103078, '$class'})):contains(Target_N103078, Layer) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'}))) of
            true ->
            (fun(Target_N103117) -> (erlang:get({Target_N103117, '$class'})):add(Target_N103117, Layer) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'}));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
renderStroke(This, Source, Target) ->
        try
        case (((fun(Target_N103294) -> (erlang:get({Target_N103294, '$class'})):width(Target_N103294) end)(erlang:get({Source, strokeSurface})) =:= 0) orelse (Source =:= Target)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Copy = (fun(Target_N103379) -> (erlang:get({Target_N103379, '$class'})):snapshot(Target_N103379) end)(erlang:get({Source, strokeSurface})),
        allbinary_java:rput({Target, strokeSurface}, Copy),
        (fun(Target_N103455) -> (erlang:get({Target_N103455, '$class'})):setX(Target_N103455, ((erlang:get({Source, '$class'})):getXP(Source) + (fun(Target_N103500) -> (erlang:get({Target_N103500, '$class'})):left(Target_N103500) end)(erlang:get({Source, strokeSurface})))) end)(erlang:get({Target, gdObject})),
        (fun(Target_N103531) -> (erlang:get({Target_N103531, '$class'})):setY(Target_N103531, ((erlang:get({Source, '$class'})):getYP(Source) + (fun(Target_N103576) -> (erlang:get({Target_N103576, '$class'})):top(Target_N103576) end)(erlang:get({Source, strokeSurface})))) end)(erlang:get({Target, gdObject})),
        (fun(Target_N103607) -> (erlang:get({Target_N103607, '$class'})):updateSize(Target_N103607, (erlang:get({Copy, '$class'})):width(Copy), (erlang:get({Copy, '$class'})):height(Copy)) end)(erlang:get({Target, gdObject})),
        (erlang:get({Target, '$class'})):updateSize(Target),
        (erlang:get({Target, '$class'})):updatePosition(Target),
        (fun(Target_N103710) -> (erlang:get({Target_N103710, '$class'})):remove(Target_N103710, Target) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'})),
        (fun(Target_N103744) -> (erlang:get({Target_N103744, '$class'})):add(Target_N103744, Target) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'})),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

forgetStroke(This, Layer) ->
        case (erlang:get({Layer, strokeSurface}) =/= erlang:get(allbinary_java:static_key('GDStrokeSurface', 'EMPTY'))) of
            true ->
            (fun(Target_N103912) -> (erlang:get({Target_N103912, '$class'})):remove(Target_N103912, Layer) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'}));
            false -> ok
        end.

% throws Exception
strokePixel(This, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N103983'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N103983'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N103983', color}, {local, ?MODULE, 'N103983', depth}]] end,
        try
        erlang:put({local, ?MODULE, 'N103983', color}, erlang:get({This, 'strokeBackground_pGDInstructionState'})),
        erlang:put({local, ?MODULE, 'N103983', depth}, 'Integer':'MIN_VALUE'()),
        lists:foreach(fun(I) ->
            try
            Layer = (fun(Target_N104090) -> (erlang:get({Target_N104090, '$class'})):get(Target_N104090, I) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'})),
            case ((erlang:get({Layer, '$class'})):isDestroyed(Layer) orelse (erlang:get({Layer, strokeSurface}) =:= erlang:get(allbinary_java:static_key('GDStrokeSurface', 'EMPTY')))) of
                true ->
                (fun(Target_N104205) -> (erlang:get({Target_N104205, '$class'})):remove(Target_N104205, I) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'})),
                throw('$continue');
                false -> ok
            end,
            case (((not (erlang:get({Layer, '$class'})):isVisible(Layer)) orelse (not (erlang:get({This, '$class'})):layerVisible(This, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName})))) orelse ((erlang:get({Layer, '$class'})):getZP(Layer) =< erlang:get({local, ?MODULE, 'N103983', depth}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Sample = (fun(Target_N104377) -> (erlang:get({Target_N104377, '$class'})):pixel(Target_N104377, (X - (erlang:get({Layer, '$class'})):getXP(Layer)), (Y - (erlang:get({Layer, '$class'})):getYP(Layer))) end)(erlang:get({Layer, strokeSurface})),
            case (((((Sample) band 16#FFFFFFFF) bsr (24))) =/= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N103983', color}, Sample),
                erlang:put({local, ?MODULE, 'N103983', depth}, (erlang:get({Layer, '$class'})):getZP(Layer));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(((((fun(Target_N104606) -> (erlang:get({Target_N104606, '$class'})):size(Target_N104606) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
        erlang:get({local, ?MODULE, 'N103983', color})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N103983'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
channel(This, Function, X, Y) when (is_list(Function) orelse Function =:= undefined), is_integer(X), is_integer(Y) ->
        try
        case (not (fun(Target_N104784) -> (erlang:get({Target_N104784, '$class'})):isEmpty(Target_N104784) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'}))) of
            true ->
            Component = case lists:suffix("Alpha", Function) of true -> 24; false -> case lists:suffix("Red", Function) of true -> 16; false -> case lists:suffix("Green", Function) of true -> 8; false -> 0 end end end,
            throw({'$return', ((((((erlang:get({This, '$class'})):strokePixel(This, X, Y)) band 16#FFFFFFFF) bsr (Component))) band 255)});
            false -> ok
        end,
        case erlang:get({This, 'displayImageUnavailable_pGDInstructionState'}) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        case (((not erlang:get({This, 'sampled_pGDInstructionState'})) orelse (erlang:get({This, 'sampledX_pGDInstructionState'}) =/= X)) orelse (erlang:get({This, 'sampledY_pGDInstructionState'}) =/= Y)) of
            true ->
            erlang:put({local, ?MODULE, 'N104769', frame}, undefined),
            try
                Device = (fun(Target_N105171) -> (erlang:get({Target_N105171, '$class'})):invoke(Target_N105171, undefined) end)((fun(Target_N105178) -> (erlang:get({Target_N105178, '$class'})):getMethod(Target_N105178, "getDevice") end)('Class':forName("org.microemu.device.DeviceFactory"))),
                Display = (fun(Target_N105257) -> (erlang:get({Target_N105257, '$class'})):invoke(Target_N105257, Device) end)((fun(Target_N105264) -> (erlang:get({Target_N105264, '$class'})):getMethod(Target_N105264, "getDeviceDisplay") end)(erlang:get({Device, '$class'}))),
                allbinary_java:took({local, ?MODULE, 'N104769', frame}, (fun(Target_N105338) -> (erlang:get({Target_N105338, '$class'})):invoke(Target_N105338, Display) end)((fun(Target_N105345) -> (erlang:get({Target_N105345, '$class'})):getMethod(Target_N105345, "getDisplayImage") end)(erlang:get({Display, '$class'}))))
            catch Class_N105145:Exception_N105145:Stack_N105145 when Exception_N105145 =/= '$break', Exception_N105145 =/= '$continue', (not is_tuple(Exception_N105145) orelse (element(1, Exception_N105145) =/= '$return' andalso element(1, Exception_N105145) =/= '$break' andalso element(1, Exception_N105145) =/= '$continue')) ->
                case allbinary_java:catch_index(Exception_N105145, [['ClassNotFoundException'], ['NoSuchMethodException']]) of
                1 -> Unavailable = Exception_N105145,
                erlang:put({This, 'displayImageUnavailable_pGDInstructionState'}, true),
                throw({'$return', 0});
                2 -> Unavailable_N105461 = Exception_N105145,
                erlang:put({This, 'displayImageUnavailable_pGDInstructionState'}, true),
                throw({'$return', 0});
                _ -> erlang:raise(Class_N105145, Exception_N105145, Stack_N105145) end
            end,
            Image = (fun(Target_N105552) -> (erlang:get({Target_N105552, '$class'})):get(Target_N105552, allbinary_java:handout({local, ?MODULE, 'N104769', frame})) end)((fun(Target_N105559) -> (erlang:get({Target_N105559, '$class'})):getField(Target_N105559, "image") end)(erlang:get({erlang:get({local, ?MODULE, 'N104769', frame}), '$class'}))),
            Data = (fun(Target_N105636) -> (erlang:get({Target_N105636, '$class'})):invoke(Target_N105636, Image) end)((fun(Target_N105643) -> (erlang:get({Target_N105643, '$class'})):getMethod(Target_N105643, "getImageData") end)(erlang:get({Image, '$class'}))),
            Type = erlang:get({Data, '$class'}),
            case ((((X < 0) orelse (Y < 0)) orelse (X >= (fun(Target_N105820) -> (erlang:get({Target_N105820, '$class'})):getInt(Target_N105820, Data) end)((erlang:get({Type, '$class'})):getField(Type, "width")))) orelse (Y >= (fun(Target_N105876) -> (erlang:get({Target_N105876, '$class'})):getInt(Target_N105876, Data) end)((erlang:get({Type, '$class'})):getField(Type, "height")))) of
                true ->
                throw({'$return', 0});
                false -> ok
            end,
            Pixel = (fun(Target_N105957) -> (erlang:get({Target_N105957, '$class'})):invoke(Target_N105957, Data, X, Y) end)((erlang:get({Type, '$class'})):getMethod(Type, "getPixel", 'Integer':'TYPE'(), 'Integer':'TYPE'())),
            Palette = (fun(Target_N106086) -> (erlang:get({Target_N106086, '$class'})):get(Target_N106086, Data) end)((erlang:get({Type, '$class'})):getField(Type, "palette")),
            Rgb = (fun(Target_N106162) -> (erlang:get({Target_N106162, '$class'})):invoke(Target_N106162, Palette, Pixel) end)((fun(Target_N106169) -> (erlang:get({Target_N106169, '$class'})):getMethod(Target_N106169, "getRGB", 'Integer':'TYPE'()) end)(erlang:get({Palette, '$class'}))),
            Alpha = (fun(Target_N106273) -> (erlang:get({Target_N106273, '$class'})):invoke(Target_N106273, Data, X, Y) end)((erlang:get({Type, '$class'})):getMethod(Type, "getAlpha", 'Integer':'TYPE'(), 'Integer':'TYPE'())),
            erlang:put({This, 'sampledColor_pGDInstructionState'}, (((((((Alpha bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor (((fun(Target_N106442) -> (erlang:get({Target_N106442, '$class'})):getInt(Target_N106442, Rgb) end)((fun(Target_N106449) -> (erlang:get({Target_N106449, '$class'})):getField(Target_N106449, "red") end)(erlang:get({Rgb, '$class'}))) bsl 16))) bor (((fun(Target_N106506) -> (erlang:get({Target_N106506, '$class'})):getInt(Target_N106506, Rgb) end)((fun(Target_N106513) -> (erlang:get({Target_N106513, '$class'})):getField(Target_N106513, "green") end)(erlang:get({Rgb, '$class'}))) bsl 8))) bor (fun(Target_N106563) -> (erlang:get({Target_N106563, '$class'})):getInt(Target_N106563, Rgb) end)((fun(Target_N106570) -> (erlang:get({Target_N106570, '$class'})):getField(Target_N106570, "blue") end)(erlang:get({Rgb, '$class'}))))),
            erlang:put({This, 'sampledX_pGDInstructionState'}, X),
            erlang:put({This, 'sampledY_pGDInstructionState'}, Y),
            erlang:put({This, 'sampled_pGDInstructionState'}, true);
            false -> ok
        end,
        Shift = case lists:suffix("Alpha", Function) of true -> 24; false -> case lists:suffix("Red", Function) of true -> 16; false -> case lists:suffix("Green", Function) of true -> 8; false -> 0 end end end,
        (((((erlang:get({This, 'sampledColor_pGDInstructionState'})) band 16#FFFFFFFF) bsr (Shift))) band 255)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addFieldPath(This, Layer, Width, Height, MinimumLength) when is_number(Width), is_number(Height), is_number(MinimumLength) ->
        (fun(Target_N107076) -> (erlang:get({Target_N107076, '$class'})):put(Target_N107076, Layer, 'GDFieldPath':new(Width, Height, MinimumLength)) end)(erlang:get({This, fieldPaths})).

noise2d(This, Generator, X, Y) when (is_list(Generator) orelse Generator =:= undefined), is_number(X), is_number(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N107502'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N107502'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N107502', frequency}, {local, ?MODULE, 'N107502', amplitude}, {local, ?MODULE, 'N107502', weights}, {local, ?MODULE, 'N107502', total}]] end,
        try
        erlang:put({local, ?MODULE, 'N107502', frequency}, (fun(Target_N107521) -> (erlang:get({Target_N107521, '$class'})):getOrDefault(Target_N107521, Generator, 1.0) end)(erlang:get({This, noiseFrequencies}))),
        Persistence = (fun(Target_N107585) -> (erlang:get({Target_N107585, '$class'})):getOrDefault(Target_N107585, Generator, 0.5) end)(erlang:get({This, noisePersistence})),
        Lacunarity = (fun(Target_N107649) -> (erlang:get({Target_N107649, '$class'})):getOrDefault(Target_N107649, Generator, 2.0) end)(erlang:get({This, noiseLacunarity})),
        Octaves = (fun(Target_N107713) -> (erlang:get({Target_N107713, '$class'})):getOrDefault(Target_N107713, Generator, 1) end)(erlang:get({This, noiseOctaves})),
        erlang:put({local, ?MODULE, 'N107502', amplitude}, 1.0),
        erlang:put({local, ?MODULE, 'N107502', weights}, 0.0),
        erlang:put({local, ?MODULE, 'N107502', total}, 0.0),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N107502', total}, (erlang:get({local, ?MODULE, 'N107502', total}) + (erlang:get({local, ?MODULE, 'N107502', amplitude}) * (fun(Target_N107875) -> (erlang:get({Target_N107875, '$class'})):value(Target_N107875, (X * erlang:get({local, ?MODULE, 'N107502', frequency})), (Y * erlang:get({local, ?MODULE, 'N107502', frequency}))) end)(erlang:get({This, noise}))))),
            erlang:put({local, ?MODULE, 'N107502', weights}, (erlang:get({local, ?MODULE, 'N107502', weights}) + erlang:abs(erlang:get({local, ?MODULE, 'N107502', amplitude})))),
            erlang:put({local, ?MODULE, 'N107502', amplitude}, (erlang:get({local, ?MODULE, 'N107502', amplitude}) * Persistence)),
            erlang:put({local, ?MODULE, 'N107502', frequency}, (erlang:get({local, ?MODULE, 'N107502', frequency}) * Lacunarity))
        end, allbinary_java:seq(0, Octaves - 1)),
        case (erlang:get({local, ?MODULE, 'N107502', weights}) == 0.0) of true -> 0; false -> (erlang:get({local, ?MODULE, 'N107502', total}) / erlang:get({local, ?MODULE, 'N107502', weights})) end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N107502'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

setViewRay(This, X, Y, Z, Dx, Dy, Dz) when is_number(X), is_number(Y), is_number(Z), is_number(Dx), is_number(Dy), is_number(Dz) ->
        Length = math:sqrt((((Dx * Dx) + (Dy * Dy)) + (Dz * Dz))),
        case ((not (Length > 0.0)) orelse (not 'Double':isFinite(Length))) of
            true ->
            erlang:error({'IllegalArgumentException', "Invalid view direction"});
            false -> ok
        end,
        erlang:put({This, rayX}, X),
        erlang:put({This, rayY}, Y),
        erlang:put({This, rayZ}, Z),
        erlang:put({This, rayDX}, (Dx / Length)),
        erlang:put({This, rayDY}, (Dy / Length)),
        erlang:put({This, rayDZ}, (Dz / Length)),
        erlang:put({This, hasViewRay}, true).

listenForOrientation(This, Enabled) when is_boolean(Enabled) ->
        erlang:put({This, 'orientationListening_pGDInstructionState'}, Enabled),
        case (not Enabled) of
            true ->
            erlang:put({This, 'orientationAvailable_pGDInstructionState'}, false),
            erlang:put({This, 'orientationFromDevice_pGDInstructionState'}, false),
            erlang:put({This, 'alpha_pGDInstructionState'}, 0.0),
            erlang:put({This, 'beta_pGDInstructionState'}, 0.0),
            erlang:put({This, 'gamma_pGDInstructionState'}, 0.0);
            false -> ok
        end.

orientationActive(This) ->
        (erlang:get({This, 'orientationListening_pGDInstructionState'}) andalso erlang:get({This, 'orientationAvailable_pGDInstructionState'})).

orientationSample(This, Heading, Pitch, Roll) when is_number(Heading), is_number(Pitch), is_number(Roll) ->
        try
        case ((((not erlang:get({This, 'orientationListening_pGDInstructionState'})) orelse (not 'Double':isFinite(Heading))) orelse (not 'Double':isFinite(Pitch))) orelse (not 'Double':isFinite(Roll))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'orientationFromDevice_pGDInstructionState'}, true),
        erlang:put({This, 'alpha_pGDInstructionState'}, (((((Heading rem 360.0)) + 360.0)) rem 360.0)),
        erlang:put({This, 'beta_pGDInstructionState'}, Pitch),
        erlang:put({This, 'gamma_pGDInstructionState'}, Roll),
        erlang:put({This, 'orientationAvailable_pGDInstructionState'}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

keyboardOrientation(This, Elapsed) when is_integer(Elapsed) ->
        try
        case ((not erlang:get({This, 'orientationListening_pGDInstructionState'})) orelse erlang:get({This, 'orientationFromDevice_pGDInstructionState'})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Spin = ((((case (erlang:get({This, '$class'})):held(This, "E") of true -> 1; false -> 0 end) - (case (erlang:get({This, '$class'})):held(This, "Q") of true -> 1; false -> 0 end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Roll = ((((case (erlang:get({This, '$class'})):held(This, "Right") of true -> 1; false -> 0 end) - (case (erlang:get({This, '$class'})):held(This, "Left") of true -> 1; false -> 0 end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Pitch = ((((case (erlang:get({This, '$class'})):held(This, "Down") of true -> 1; false -> 0 end) - (case (erlang:get({This, '$class'})):held(This, "Up") of true -> 1; false -> 0 end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (((Spin =/= 0) orelse (Roll =/= 0)) orelse (Pitch =/= 0)) of
            true ->
            erlang:put({This, 'orientationAvailable_pGDInstructionState'}, true);
            false -> ok
        end,
        erlang:put({This, 'alpha_pGDInstructionState'}, ((((erlang:get({This, 'alpha_pGDInstructionState'}) + 360.0) + ((Spin * erlang:min(100, Elapsed)) * 0.12))) rem 360)),
        erlang:put({This, 'beta_pGDInstructionState'}, float((((20 * Pitch) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        erlang:put({This, 'gamma_pGDInstructionState'}, float((((20 * Roll) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

orientationAlpha(This) ->
        erlang:get({This, 'alpha_pGDInstructionState'}).

orientationBeta(This) ->
        erlang:get({This, 'beta_pGDInstructionState'}).

orientationGamma(This) ->
        erlang:get({This, 'gamma_pGDInstructionState'}).

objectTimer(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        case (not (fun(Target_N111090) -> (erlang:get({Target_N111090, '$class'})):containsKey(Target_N111090, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'objectTimers_pGDInstructionState'}))) of
            true ->
            (fun(Target_N111137) -> (erlang:get({Target_N111137, '$class'})):put(Target_N111137, allbinary_java:handout({Layer, gdObject}), 'HashMap':new()) end)(erlang:get({This, 'objectTimers_pGDInstructionState'}));
            false -> ok
        end,
        Clocks = (fun(Target_N111228) -> (erlang:get({Target_N111228, '$class'})):get(Target_N111228, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'objectTimers_pGDInstructionState'})),
        case (not (erlang:get({Clocks, '$class'})):containsKey(Clocks, Name)) of
            true ->
            (erlang:get({Clocks, '$class'})):put(Clocks, Name, 'ObjectTimer':new(erlang:get({This, 'sceneMillis_pGDInstructionState'})));
            false -> ok
        end,
        (erlang:get({Clocks, '$class'})):get(Clocks, Name).

resetObjectTimer(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        Clock = (erlang:get({This, '$class'})):objectTimer(This, Layer, Name),
        allbinary_java:rput({Clock, start}, erlang:get({This, 'sceneMillis_pGDInstructionState'})),
        case (erlang:get({Clock, pausedAt}) >= 0) of
            true ->
            allbinary_java:rput({Clock, pausedAt}, erlang:get({Clock, start}));
            false -> ok
        end.

pauseObjectTimer(This, Layer, Name, Paused) when (is_list(Name) orelse Name =:= undefined), is_boolean(Paused) ->
        Clock = (erlang:get({This, '$class'})):objectTimer(This, Layer, Name),
        case (Paused andalso (erlang:get({Clock, pausedAt}) < 0)) of
            true ->
            allbinary_java:rput({Clock, pausedAt}, erlang:get({This, 'sceneMillis_pGDInstructionState'}));
            false ->
            case ((not Paused) andalso (erlang:get({Clock, pausedAt}) >= 0)) of
            true ->
            allbinary_java:rput({Clock, start}, (erlang:get({Clock, start}) + (erlang:get({This, 'sceneMillis_pGDInstructionState'}) - erlang:get({Clock, pausedAt})))),
            allbinary_java:rput({Clock, pausedAt}, (-1));
            false -> ok
        end
        end.

hasObjectTimer(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        ((fun(Target_N112149) -> (erlang:get({Target_N112149, '$class'})):containsKey(Target_N112149, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'objectTimers_pGDInstructionState'})) andalso (fun(Target_N112187) -> (erlang:get({Target_N112187, '$class'})):containsKey(Target_N112187, Name) end)((fun(Target_N112194) -> (erlang:get({Target_N112194, '$class'})):get(Target_N112194, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'objectTimers_pGDInstructionState'})))).

objectTimerPaused(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        ((erlang:get({This, '$class'})):hasObjectTimer(This, Layer, Name) andalso (erlang:get({(fun(Target_N112371) -> (erlang:get({Target_N112371, '$class'})):get(Target_N112371, Name) end)((fun(Target_N112378) -> (erlang:get({Target_N112378, '$class'})):get(Target_N112378, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'objectTimers_pGDInstructionState'}))), pausedAt}) >= 0)).

objectTimerReached(This, Layer, Name, Seconds) when (is_list(Name) orelse Name =:= undefined), is_number(Seconds) ->
        try
        case (not (erlang:get({This, '$class'})):hasObjectTimer(This, Layer, Name)) of
            true ->
            (erlang:get({This, '$class'})):resetObjectTimer(This, Layer, Name),
            throw({'$return', false});
            false -> ok
        end,
        ((erlang:get({This, '$class'})):objectSeconds(This, Layer, Name) >= Seconds)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

readObjectTimer(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        case (erlang:get({This, '$class'})):hasObjectTimer(This, Layer, Name) of true -> (erlang:get({This, '$class'})):objectSeconds(This, Layer, Name); false -> 0 end.

removeObjectTimer(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        case (fun(Target_N112880) -> (erlang:get({Target_N112880, '$class'})):containsKey(Target_N112880, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'objectTimers_pGDInstructionState'})) of
            true ->
            (fun(Target_N112926) -> (erlang:get({Target_N112926, '$class'})):remove(Target_N112926, Name) end)((fun(Target_N112933) -> (erlang:get({Target_N112933, '$class'})):get(Target_N112933, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'objectTimers_pGDInstructionState'})));
            false -> ok
        end.

objectSeconds(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        ((fun(Target_N113063) -> (erlang:get({Target_N113063, '$class'})):elapsed(Target_N113063, erlang:get({This, 'sceneMillis_pGDInstructionState'})) end)((erlang:get({This, '$class'})):objectTimer(This, Layer, Name)) * 0.001).

sceneTime(This) ->
        erlang:get({This, 'sceneMillis_pGDInstructionState'}).

cursorMoving(This, X, Y) when is_integer(X), is_integer(Y) ->
        case (erlang:get({This, 'cursorSampleFrame_pGDInstructionState'}) =/= erlang:get({This, 'frameIndex_pGDInstructionState'})) of
            true ->
            erlang:put({This, 'cursorSampleFrame_pGDInstructionState'}, erlang:get({This, 'frameIndex_pGDInstructionState'})),
            erlang:put({This, 'movedCursor_pGDInstructionState'}, ((erlang:get({This, 'cursorX_pGDInstructionState'}) =/= X) orelse (erlang:get({This, 'cursorY_pGDInstructionState'}) =/= Y))),
            erlang:put({This, 'cursorX_pGDInstructionState'}, X),
            erlang:put({This, 'cursorY_pGDInstructionState'}, Y),
            case erlang:get({This, 'movedCursor_pGDInstructionState'}) of
                true ->
                erlang:put({This, 'lastCursorMotion_pGDInstructionState'}, erlang:get({This, 'sceneMillis_pGDInstructionState'}));
                false -> ok
            end;
            false -> ok
        end,
        erlang:get({This, 'movedCursor_pGDInstructionState'}).

cursorStill(This, X, Y, Seconds) when is_integer(X), is_integer(Y), is_number(Seconds) ->
        ((not (erlang:get({This, '$class'})):cursorMoving(This, X, Y)) andalso (float((((erlang:get({This, 'sceneMillis_pGDInstructionState'}) - erlang:get({This, 'lastCursorMotion_pGDInstructionState'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) >= (Seconds * 1000.0))).

afterSeconds(This, Seconds, Action) when is_number(Seconds) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Action, 'GDNode')), afterSeconds__DLGDNode_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N113960} -> apply(?MODULE, AllBinaryOverload_N113960, [This, Seconds, Action]);
        false -> afterSeconds__DLRunnable_2(This, Seconds, Action)
    end
% unreachable Java overload afterSeconds(DOUBLE seconds, GDNode action) has the same guards as an earlier clause
.

afterSeconds__DLRunnable_2(This, Seconds, Action) when is_number(Seconds) ->
        (fun(Target_N113971) -> (erlang:get({Target_N113971, '$class'})):add(Target_N113971, 'DeferredCall':new((erlang:get({This, 'sceneMillis_pGDInstructionState'}) + erlang:max(0, erlang:round((Seconds * 1000.0)))), Action)) end)(erlang:get({This, 'deferred_pGDInstructionState'})).

afterSeconds__DLGDNode_2(This, Seconds, Action) when is_number(Seconds) ->
        (erlang:get({This, '$class'})):afterSeconds(This, Seconds, 'GDInstructionState_Anon_afterSeconds_1':new(Action)).


resumeDueCalls(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N114280'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N114280'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N114280', ready}, {local, ?MODULE, 'N114280', i}]] end,
        try
        try
        erlang:put({local, ?MODULE, 'N114280', ready}, undefined),
        begin % synchronized
            case (fun(Target_N114344) -> (erlang:get({Target_N114344, '$class'})):isEmpty(Target_N114344) end)(erlang:get({This, 'deferred_pGDInstructionState'})) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N114280', ready}, 'ArrayList':new()),
            erlang:put({local, ?MODULE, 'N114280', i}, 0),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N114280', i}) < (fun(Target_N114569) -> (erlang:get({Target_N114569, '$class'})):size(Target_N114569) end)(erlang:get({This, 'deferred_pGDInstructionState'}))) of true ->
                case (erlang:get({(fun(Target_N114427) -> (erlang:get({Target_N114427, '$class'})):get(Target_N114427, erlang:get({local, ?MODULE, 'N114280', i})) end)(erlang:get({This, 'deferred_pGDInstructionState'})), due}) =< erlang:get({This, 'sceneMillis_pGDInstructionState'})) of
                    true ->
                    (fun(Target_N114502) -> (erlang:get({Target_N114502, '$class'})):add(Target_N114502, (fun(Target_N114519) -> (erlang:get({Target_N114519, '$class'})):remove(Target_N114519, erlang:get({local, ?MODULE, 'N114280', i})) end)(erlang:get({This, 'deferred_pGDInstructionState'}))) end)(erlang:get({local, ?MODULE, 'N114280', ready}));
                    false ->
                    erlang:put({local, ?MODULE, 'N114280', i}, ((erlang:get({local, ?MODULE, 'N114280', i}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                end,
                Loop();
            false -> ok end end)()
        end,
        lists:foreach(fun(Call) ->
            (fun(Target_N114633) -> (erlang:get({Target_N114633, '$class'})):run(Target_N114633) end)(erlang:get({Call, action}))
        end, allbinary_java:for_each_list(erlang:get({local, ?MODULE, 'N114280', ready})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N114280'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

removeTimer(This, Timer) when (is_list(Timer) orelse Timer =:= undefined) ->
        (fun(Target_N114861) -> (erlang:get({Target_N114861, '$class'})):remove(Target_N114861, Timer) end)(erlang:get({This, 'timerStarts_pGDInstructionState'})),
        (fun(Target_N114895) -> (erlang:get({Target_N114895, '$class'})):remove(Target_N114895, Timer) end)(erlang:get({This, 'pausedTimers_pGDInstructionState'})).

timerPaused(This, Timer) when (is_list(Timer) orelse Timer =:= undefined) ->
        (fun(Target_N114974) -> (erlang:get({Target_N114974, '$class'})):containsKey(Target_N114974, Timer) end)(erlang:get({This, 'pausedTimers_pGDInstructionState'})).

pauseTimer(This, Timer, Paused) when (is_list(Timer) orelse Timer =:= undefined), is_boolean(Paused) ->
        case Paused of
            true ->
            (fun(Target_N115268) -> (erlang:get({Target_N115268, '$class'})):putIfAbsent(Target_N115268, Timer, erlang:get({This, 'sceneMillis_pGDInstructionState'})) end)(erlang:get({This, 'pausedTimers_pGDInstructionState'}));
            false ->
            case (fun(Target_N115065) -> (erlang:get({Target_N115065, '$class'})):containsKey(Target_N115065, Timer) end)(erlang:get({This, 'pausedTimers_pGDInstructionState'})) of
            true ->
            Duration = (erlang:get({This, 'sceneMillis_pGDInstructionState'}) - (fun(Target_N115133) -> (erlang:get({Target_N115133, '$class'})):remove(Target_N115133, Timer) end)(erlang:get({This, 'pausedTimers_pGDInstructionState'}))),
            (fun(Target_N115179) -> (erlang:get({Target_N115179, '$class'})):put(Target_N115179, Timer, ((fun(Target_N115211) -> (erlang:get({Target_N115211, '$class'})):getOrDefault(Target_N115211, Timer, 0) end)(erlang:get({This, 'timerStarts_pGDInstructionState'})) + Duration)) end)(erlang:get({This, 'timerStarts_pGDInstructionState'}));
            false -> ok
        end
        end.

resetTimer(This, Timer) when (is_list(Timer) orelse Timer =:= undefined) ->
        (fun(Target_N115381) -> (erlang:get({Target_N115381, '$class'})):remove(Target_N115381, Timer) end)(erlang:get({This, 'pausedTimers_pGDInstructionState'})),
        (fun(Target_N115415) -> (erlang:get({Target_N115415, '$class'})):put(Target_N115415, Timer, erlang:get({This, 'sceneMillis_pGDInstructionState'})) end)(erlang:get({This, 'timerStarts_pGDInstructionState'})).

repeatEvery(This, Timer, Interval) when (is_list(Timer) orelse Timer =:= undefined), is_number(Interval) ->
        try
        (fun(Target_N115512) -> (erlang:get({Target_N115512, '$class'})):putIfAbsent(Target_N115512, Timer, erlang:get({This, 'sceneMillis_pGDInstructionState'})) end)(erlang:get({This, 'timerStarts_pGDInstructionState'})),
        case ((erlang:get({This, '$class'})):timerSeconds(This, Timer) < Interval) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (erlang:get({This, '$class'})):resetTimer(This, Timer),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

timerSeconds(This, Timer) when (is_list(Timer) orelse Timer =:= undefined) ->
        ((((fun(Target_N115722) -> (erlang:get({Target_N115722, '$class'})):getOrDefault(Target_N115722, Timer, erlang:get({This, 'sceneMillis_pGDInstructionState'})) end)(erlang:get({This, 'pausedTimers_pGDInstructionState'})) - (fun(Target_N115763) -> (erlang:get({Target_N115763, '$class'})):getOrDefault(Target_N115763, Timer, 0) end)(erlang:get({This, 'timerStarts_pGDInstructionState'})))) * 0.001).

recordFrame(This, Now) when is_integer(Now) ->
        case ((not (fun(Target_N116111) -> (erlang:get({Target_N116111, '$class'})):isEmpty(Target_N116111) end)(erlang:get({This, 'frameTimes_pGDInstructionState'}))) andalso (Now < (fun(Target_N116143) -> (erlang:get({Target_N116143, '$class'})):getLast(Target_N116143) end)(erlang:get({This, 'frameTimes_pGDInstructionState'})))) of
            true ->
            (fun(Target_N116172) -> (erlang:get({Target_N116172, '$class'})):clear(Target_N116172) end)(erlang:get({This, 'frameTimes_pGDInstructionState'}));
            false -> ok
        end,
        Duration = case (fun(Target_N116216) -> (erlang:get({Target_N116216, '$class'})):isEmpty(Target_N116216) end)(erlang:get({This, 'frameTimes_pGDInstructionState'})) of true -> 0; false -> (Now - (fun(Target_N116247) -> (erlang:get({Target_N116247, '$class'})):getFirst(Target_N116247) end)(erlang:get({This, 'frameTimes_pGDInstructionState'}))) end,
        case (Duration > 0) of
            true ->
            erlang:put({This, 'framesPerSecond_pGDInstructionState'}, ((float((fun(Target_N116335) -> (erlang:get({Target_N116335, '$class'})):size(Target_N116335) end)(erlang:get({This, 'frameTimes_pGDInstructionState'}))) * 1000.0) / float(Duration)));
            false -> ok
        end,
        (fun Loop() -> case ((not (fun(Target_N116414) -> (erlang:get({Target_N116414, '$class'})):isEmpty(Target_N116414) end)(erlang:get({This, 'frameTimes_pGDInstructionState'}))) andalso ((fun(Target_N116438) -> (erlang:get({Target_N116438, '$class'})):getFirst(Target_N116438) end)(erlang:get({This, 'frameTimes_pGDInstructionState'})) < (((Now - 1000) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))) of true ->
            (fun(Target_N116384) -> (erlang:get({Target_N116384, '$class'})):removeFirst(Target_N116384) end)(erlang:get({This, 'frameTimes_pGDInstructionState'})),
            Loop();
        false -> ok end end)(),
        (fun(Target_N116480) -> (erlang:get({Target_N116480, '$class'})):addLast(Target_N116480, Now) end)(erlang:get({This, 'frameTimes_pGDInstructionState'})).

frameRate(This) ->
        erlang:get({This, 'framesPerSecond_pGDInstructionState'}).

% throws Exception
showFrameRate(This, Labels, Prefix, Decimals) when (is_list(Prefix) orelse Prefix =:= undefined), is_integer(Decimals) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N116585'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N116585'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N116585', value}]] end,
        try
        Factor = math:pow(10, erlang:max(0, Decimals)),
        Rounded = (erlang:round((erlang:get({This, 'framesPerSecond_pGDInstructionState'}) * Factor)) / Factor),
        erlang:put({local, ?MODULE, 'N116585', value}, case (Decimals =< 0) of true -> allbinary_java:to_string(allbinary_java:d2l(Rounded)); false -> allbinary_java:to_string(Rounded) end),
        case ((Decimals > 0) andalso (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N116585', value}), $.) >= 0)) of
            true ->
            (fun Loop() -> case (((string:length(erlang:get({local, ?MODULE, 'N116585', value})) - allbinary_java:index_of(erlang:get({local, ?MODULE, 'N116585', value}), $.)) - 1) < Decimals) of true ->
                erlang:put({local, ?MODULE, 'N116585', value}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N116585', value}), "0"])),
                Loop();
            false -> ok end end)();
            false -> ok
        end,
        Text = allbinary_java:string_concat([Prefix, erlang:get({local, ?MODULE, 'N116585', value})]),
        lists:foreach(fun(I) ->
            Label = (erlang:get({Labels, '$class'})):get(Labels, I),
            case (not (Text =:= (erlang:get({Label, '$class'})):'Text'(Label))) of
                true ->
                (erlang:get({Label, '$class'})):setText(Label, Text);
                false -> ok
            end
        end, allbinary_java:seq(0, (erlang:get({Labels, '$class'})):size(Labels) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N116585'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

frameIndex(This) ->
        erlang:get({This, 'frameIndex_pGDInstructionState'}).

beginFrame(This, Elapsed) when is_integer(Elapsed) ->
        (erlang:get({This, '$class'})):beginFrame(This, Elapsed, 0).

beginFrame(This, Elapsed, MinimumFPS) when is_integer(Elapsed), is_integer(MinimumFPS) ->
        erlang:put({This, 'frameIndex_pGDInstructionState'}, ((erlang:get({This, 'frameIndex_pGDInstructionState'}) + 1 + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
        erlang:put({This, dialogueDelta}, (erlang:max(0, erlang:min(Elapsed, 100)) / 1000.0)),
        lists:foreach(fun(Control) ->
            (fun(Target_N117695) -> (erlang:get({Target_N117695, '$class'})):beginFrame(Target_N117695) end)(erlang:get({Control, viewControl}))
        end, allbinary_java:for_each_list(erlang:get({This, 'viewControls_pGDInstructionState'}))),
        erlang:put({This, 'sampled_pGDInstructionState'}, false),
        (fun(Target_N117791) -> (erlang:get({Target_N117791, '$class'})):clear(Target_N117791) end)(erlang:get({This, 'layerDeltas_pGDInstructionState'})),
        Bounded = case (MinimumFPS > 0) of true -> erlang:min(Elapsed, (1000.0 / float(MinimumFPS))); false -> Elapsed end,
        Scaled = ((Bounded * erlang:get({This, timeScale})) + erlang:get({This, 'sceneRemainder_pGDInstructionState'})),
        Delta = allbinary_java:d2l(Scaled),
        erlang:put({This, 'sceneRemainder_pGDInstructionState'}, (Scaled - float(Delta))),
        erlang:put({This, 'sceneMillis_pGDInstructionState'}, (((erlang:get({This, 'sceneMillis_pGDInstructionState'}) + Delta) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
        (fun(Target_N118106) -> (erlang:get({Target_N118106, '$class'})):advance(Target_N118106, Elapsed) end)(erlang:get({This, vibration})),
        (fun(Target_N118140) -> (erlang:get({Target_N118140, '$class'})):update(Target_N118140, This, erlang:get({This, 'orientationListening_pGDInstructionState'})) end)(erlang:get(allbinary_java:static_key('GDInstructionState', orientationSource))),
        (erlang:get({This, '$class'})):keyboardOrientation(This, Elapsed),
        Delta.

layerDelta(This, Layer, Elapsed) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Elapsed) ->
        try
        case (not (fun(Target_N118296) -> (erlang:get({Target_N118296, '$class'})):containsKey(Target_N118296, Layer) end)(erlang:get({This, layerTimeScale}))) of
            true ->
            throw({'$return', Elapsed});
            false -> ok
        end,
        case (not (fun(Target_N118354) -> (erlang:get({Target_N118354, '$class'})):containsKey(Target_N118354, Layer) end)(erlang:get({This, 'layerDeltas_pGDInstructionState'}))) of
            true ->
            Scaled = ((Elapsed * (fun(Target_N118424) -> (erlang:get({Target_N118424, '$class'})):get(Target_N118424, Layer) end)(erlang:get({This, layerTimeScale}))) + (fun(Target_N118455) -> (erlang:get({Target_N118455, '$class'})):getOrDefault(Target_N118455, Layer, 0.0) end)(erlang:get({This, 'layerRemainders_pGDInstructionState'}))),
            Delta = allbinary_java:d2l(Scaled),
            (fun(Target_N118551) -> (erlang:get({Target_N118551, '$class'})):put(Target_N118551, Layer, (Scaled - float(Delta))) end)(erlang:get({This, 'layerRemainders_pGDInstructionState'})),
            (fun(Target_N118606) -> (erlang:get({Target_N118606, '$class'})):put(Target_N118606, Layer, Delta) end)(erlang:get({This, 'layerDeltas_pGDInstructionState'}));
            false -> ok
        end,
        (fun(Target_N118651) -> (erlang:get({Target_N118651, '$class'})):get(Target_N118651, Layer) end)(erlang:get({This, 'layerDeltas_pGDInstructionState'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

open(This) ->
        (fun(Target_N118784) -> (erlang:get({Target_N118784, '$class'})):watchButtons(Target_N118784) end)('GDPointer':getInstance()),
        erlang:put({This, sceneStarted}, (not erlang:get({This, 'opened_pGDInstructionState'}))),
        erlang:put({This, resumed}, erlang:get({This, 'opened_pGDInstructionState'})),
        erlang:put({This, 'opened_pGDInstructionState'}, true).

flash(This, Layer, Behavior, Kind, Period) when (is_list(Behavior) orelse Behavior =:= undefined), (is_list(Kind) orelse Kind =:= undefined), is_number(Period) ->
        case (not (fun(Target_N119349) -> (erlang:get({Target_N119349, '$class'})):containsKey(Target_N119349, Layer) end)(erlang:get({This, 'flashes_pGDInstructionState'}))) of
            true ->
            (fun(Target_N119388) -> (erlang:get({Target_N119388, '$class'})):put(Target_N119388, Layer, 'HashMap':new()) end)(erlang:get({This, 'flashes_pGDInstructionState'}));
            false -> ok
        end,
        Group = (fun(Target_N119454) -> (erlang:get({Target_N119454, '$class'})):get(Target_N119454, Layer) end)(erlang:get({This, 'flashes_pGDInstructionState'})),
        case (not (erlang:get({Group, '$class'})):containsKey(Group, Behavior)) of
            true ->
            (erlang:get({Group, '$class'})):put(Group, Behavior, 'GDFlash':new(Kind, Period));
            false -> ok
        end,
        (erlang:get({Group, '$class'})):get(Group, Behavior).

% throws Exception
updateFlash(This, Layer, Behavior, Kind, Period, Delta) when (is_list(Behavior) orelse Behavior =:= undefined), (is_list(Kind) orelse Kind =:= undefined), is_number(Period), is_integer(Delta) ->
        (fun(Target_N119776) -> (erlang:get({Target_N119776, '$class'})):step(Target_N119776, Layer, This, Delta) end)((erlang:get({This, '$class'})):flash(This, Layer, Behavior, Kind, Period)).

% throws Exception
childKeys(This, Scene, Path) when (is_list(Path) orelse Path =:= undefined) ->
        (fun(Target_N120007) -> (erlang:get({Target_N120007, '$class'})):childKeys(Target_N120007, Scene, Path) end)(erlang:get({This, variables})).

% throws Exception
bindNestedChild(This, Scene, Path, Key, KeyVariable, ValueVariable) when (is_list(Path) orelse Path =:= undefined), (is_list(Key) orelse Key =:= undefined), (is_list(KeyVariable) orelse KeyVariable =:= undefined), (is_list(ValueVariable) orelse ValueVariable =:= undefined) ->
        (erlang:get({This, '$class'})):bindChild(This, Scene, (fun(Target_N120166) -> (erlang:get({Target_N120166, '$class'})):get(Target_N120166, Scene, Path) end)(erlang:get({This, variables})), Key, KeyVariable, ValueVariable).

% throws Exception
structureKeys(This, Structure, Declared) when (is_tuple(Declared) orelse Declared =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N120383', declared}, Declared),
        begin erlang:erase({'$out_array', 'structureKeys', 2, 2}), erlang:put({'$out_array_taking', 'structureKeys', 2, 2}, true), OutArrayCall_N120394 = (fun(Target_N120394) -> (erlang:get({Target_N120394, '$class'})):structureKeys(Target_N120394, Structure, allbinary_java:handout({local, ?MODULE, 'N120383', declared})) end)(erlang:get({This, variables})), erlang:erase({'$out_array_taking', 'structureKeys', 2, 2}), case erlang:erase({'$out_array', 'structureKeys', 2, 2}) of undefined -> ok; OutArray_N120422 -> allbinary_java:out_array_back({local, ?MODULE, 'N120383', declared}, OutArray_N120422), erlang:put({'$out_array', 'structureKeys', 2, 2}, OutArray_N120422) end, OutArrayCall_N120394 end.

% throws Exception
childCount(This, Scene, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N120538) -> (erlang:get({Target_N120538, '$class'})):count(Target_N120538, Scene, Name) end)(erlang:get({This, variables})).

% throws Exception
bindArrayChild(This, Scene, Name, Index, KeyVariable, ValueVariable) when (is_list(Name) orelse Name =:= undefined), is_integer(Index), (is_list(KeyVariable) orelse KeyVariable =:= undefined), (is_list(ValueVariable) orelse ValueVariable =:= undefined) ->
        try
        Children = (fun(Target_N120683) -> (erlang:get({Target_N120683, '$class'})):get(Target_N120683, Scene, Name) end)(erlang:get({This, variables})),
        Key = allbinary_java:to_string(Index),
        case (not (fun(Target_N120805) -> (erlang:get({Target_N120805, '$class'})):has(Target_N120805, Children, Key) end)(erlang:get({This, variables}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (not (KeyVariable =:= "")) of
            true ->
            (fun(Target_N120892) -> (erlang:get({Target_N120892, '$class'})):set(Target_N120892, Scene, KeyVariable, Index) end)(erlang:get({This, variables}));
            false -> ok
        end,
        case (not (ValueVariable =:= "")) of
            true ->
            (fun(Target_N120974) -> (erlang:get({Target_N120974, '$class'})):set(Target_N120974, Scene, ValueVariable, (fun(Target_N121010) -> (erlang:get({Target_N121010, '$class'})):get(Target_N121010, Children, Key) end)(erlang:get({This, variables}))) end)(erlang:get({This, variables}));
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
bindChild(This, Scene, Structure, Key, KeyVariable, ValueVariable) when (is_list(Key) orelse Key =:= undefined), (is_list(KeyVariable) orelse KeyVariable =:= undefined), (is_list(ValueVariable) orelse ValueVariable =:= undefined) ->
        try
        case (not (fun(Target_N121225) -> (erlang:get({Target_N121225, '$class'})):has(Target_N121225, Structure, Key) end)(erlang:get({This, variables}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (fun(Target_N121283) -> (erlang:get({Target_N121283, '$class'})):set(Target_N121283, Scene, KeyVariable, Key) end)(erlang:get({This, variables})),
        (fun(Target_N121333) -> (erlang:get({Target_N121333, '$class'})):set(Target_N121333, Scene, ValueVariable, (fun(Target_N121369) -> (erlang:get({Target_N121369, '$class'})):get(Target_N121369, Structure, Key) end)(erlang:get({This, variables}))) end)(erlang:get({This, variables})),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

hasPhysics(This) ->
        (not (fun(Target_N121743) -> (erlang:get({Target_N121743, '$class'})):isEmpty(Target_N121743) end)(erlang:get({This, 'worlds_pGDInstructionState'}))).

jointConnector(This, Marker) ->
        case (not (fun(Target_N121909) -> (erlang:get({Target_N121909, '$class'})):containsKey(Target_N121909, Marker) end)(erlang:get({This, 'jointConnectors_pGDInstructionState'}))) of
            true ->
            (fun(Target_N121948) -> (erlang:get({Target_N121948, '$class'})):put(Target_N121948, Marker, 'GDJointConnector':new()) end)(erlang:get({This, 'jointConnectors_pGDInstructionState'}));
            false -> ok
        end,
        (fun(Target_N121997) -> (erlang:get({Target_N121997, '$class'})):get(Target_N121997, Marker) end)(erlang:get({This, 'jointConnectors_pGDInstructionState'})).

% throws Exception
placeExternalLayout(This, Scene, Game, Layout, X, Y) when (is_list(X) orelse X =:= undefined), (is_list(Y) orelse Y =:= undefined) ->
        PriorX = erlang:get({This, 'externalX_pGDInstructionState'}),
        PriorY = erlang:get({This, 'externalY_pGDInstructionState'}),
        try
            erlang:put({This, 'externalX_pGDInstructionState'}, trunc(erlang:round((erlang:get({This, '$class'})):readDecimal(This, Scene, Game, X)))),
            erlang:put({This, 'externalY_pGDInstructionState'}, trunc(erlang:round((erlang:get({This, '$class'})):readDecimal(This, Scene, Game, Y)))),
            (erlang:get({Layout, '$class'})):process(Layout)
        after
            erlang:put({This, 'externalX_pGDInstructionState'}, PriorX),
            erlang:put({This, 'externalY_pGDInstructionState'}, PriorY)
        end.

offsetExternalObject(This, AnyType) ->
        (erlang:get({AnyType, '$class'})):setX(AnyType, ((erlang:get({AnyType, '$class'})):'X'(AnyType) + erlang:get({This, 'externalX_pGDInstructionState'}))),
        (erlang:get({AnyType, '$class'})):setY(AnyType, ((erlang:get({AnyType, '$class'})):'Y'(AnyType) + erlang:get({This, 'externalY_pGDInstructionState'}))).

physics(This) ->
        case (fun(Target_N122755) -> (erlang:get({Target_N122755, '$class'})):isEmpty(Target_N122755) end)(erlang:get({This, 'worlds_pGDInstructionState'})) of
            true ->
            (fun(Target_N122782) -> (erlang:get({Target_N122782, '$class'})):add(Target_N122782, 'GDPhysicsWorld':new()) end)(erlang:get({This, 'worlds_pGDInstructionState'}));
            false -> ok
        end,
        (fun(Target_N122823) -> (erlang:get({Target_N122823, '$class'})):get(Target_N122823, 0) end)(erlang:get({This, 'worlds_pGDInstructionState'})).

physicsCoordinate(This, Layer, Point, Horizontal) when is_boolean(Horizontal) ->
        try
        Pixel = case Horizontal of true -> (erlang:get({Point, '$class'})):getX(Point); false -> (erlang:get({Point, '$class'})):getY(Point) end,
        Origin = case Horizontal of true -> allbinary_java:handout({Layer, viewOriginX}); false -> allbinary_java:handout({Layer, viewOriginY}) end,
        case (erlang:get({Layer, viewZoom}) == 1.0) of
            true ->
            throw({'$return', float((((Origin + Pixel) + 16#80000000) band 16#FFFFFFFF - 16#80000000))});
            false -> ok
        end,
        Util = 'GDUtil':getInstance(),
        Center = ((case Horizontal of true -> (erlang:get({Util, '$class'})):'SceneWindowWidth'(Util); false -> (erlang:get({Util, '$class'})):'SceneWindowHeight'(Util) end) * 0.5),
        ((float(Origin) + Center) + (((float(Pixel) - Center)) / erlang:get({Layer, viewZoom})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

physicsPress(This, Layer) ->
        try
        lists:foreach(fun(Id) ->
            try
            case (not (fun(Target_N123464) -> (erlang:get({Target_N123464, '$class'})):containsKey(Target_N123464, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Start = (fun(Target_N123524) -> (erlang:get({Target_N123524, '$class'})):get(Target_N123524, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})),
            X = trunc(erlang:round((erlang:get({This, '$class'})):physicsCoordinate(This, Layer, Start, true))),
            Y = trunc(erlang:round((erlang:get({This, '$class'})):physicsCoordinate(This, Layer, Start, false))),
            case (erlang:get({This, '$class'})):inside(This, Layer, X, Y) of
                true ->
                throw({'$return', Id});
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, 'touchStarts_pGDInstructionState'}))),
        erlang:get(allbinary_java:static_key('GDInstructionState', 'NO_PHYSICS_POINTER'))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

physicsHeld(This, Id) when is_integer(Id) ->
        (fun(Target_N123926) -> (erlang:get({Target_N123926, '$class'})):containsKey(Target_N123926, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})).

physicsPointer(This, Layer, Id, Start, Horizontal) when is_integer(Id), is_boolean(Start), is_boolean(Horizontal) ->
        (erlang:get({This, '$class'})):physicsCoordinate(This, Layer, case Start of true -> (fun(Target_N124063) -> (erlang:get({Target_N124063, '$class'})):get(Target_N124063, Id) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})); false -> (fun(Target_N124033) -> (erlang:get({Target_N124033, '$class'})):get(Target_N124033, Id) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})) end, Horizontal).

pointerReleased(This, Button) when (is_list(Button) orelse Button =:= undefined) ->
        Code = case string:equal("Right", Button, true) of true -> 3; false -> case string:equal("Middle", Button, true) of true -> 2; false -> 1 end end,
        ((erlang:get({This, '$class'})):hasTouchEnded(This) andalso (erlang:get({This, 'pressedButton_pGDInstructionState'}) =:= Code)).

followAxis(Current, Desired, Rate, Elapsed) when is_number(Current), is_number(Desired), is_number(Rate), is_integer(Elapsed) ->
        Speed = erlang:max(0, erlang:min(1, Rate)),
        (Desired + (((Current - Desired)) * math:pow((1.0 - Speed), (float(Elapsed) * 0.001)))).

% throws Exception
worldImage(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        case (not (fun(Target_N124780) -> (erlang:get({Target_N124780, '$class'})):containsKey(Target_N124780, Resource) end)(erlang:get({This, 'worldImages_pGDInstructionState'}))) of
            true ->
            (fun(Target_N124819) -> (erlang:get({Target_N124819, '$class'})):put(Target_N124819, Resource, array:from_list([allbinary_java:rc_slot('GDWorldImage':new(Resource))])) end)(erlang:get({This, 'worldImages_pGDInstructionState'}));
            false -> ok
        end,
        (fun(Target_N124904) -> (erlang:get({Target_N124904, '$class'})):get(Target_N124904, Resource) end)(erlang:get({This, 'worldImages_pGDInstructionState'})).

% throws Exception
spriteEffect(This, Layer, Resource, Name, Type, Size, Color) when (is_list(Resource) orelse Resource =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined), is_number(Size), (is_list(Color) orelse Color =:= undefined) ->
        try
        allbinary_java:took({local, ?MODULE, 'N125000', base}, (erlang:get({This, '$class'})):worldImage(This, Resource)),
        case (not (string:lowercase((fun(Target_N125093) -> (erlang:get({Target_N125093, '$class'})):getOrDefault(Target_N125093, Name, "false") end)((erlang:get({This, '$class'})):effects(This, Layer))) =:= "true")) of
            true ->
            allbinary_java:took({Layer, worldImage}, allbinary_java:handout({local, ?MODULE, 'N125000', base})),
            throw({'$return', ok});
            false -> ok
        end,
        Key = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Resource, "/"]), Type]), "/"]), Size]), "/"]), Color]),
        case (not (fun(Target_N125300) -> (erlang:get({Target_N125300, '$class'})):containsKey(Target_N125300, Key) end)(erlang:get({This, 'worldImages_pGDInstructionState'}))) of
            true ->
            (fun(Target_N125339) -> (erlang:get({Target_N125339, '$class'})):put(Target_N125339, Key, array:from_list([allbinary_java:rc_slot((fun(Target_N125383) -> (erlang:get({Target_N125383, '$class'})):filter(Target_N125383, Type, trunc(erlang:round(Size)), 'GDInstruction':tintColor(Color)) end)(array:get(0, erlang:get({local, ?MODULE, 'N125000', base}))))])) end)(erlang:get({This, 'worldImages_pGDInstructionState'}));
            false -> ok
        end,
        allbinary_java:took({Layer, worldImage}, (fun(Target_N125518) -> (erlang:get({Target_N125518, '$class'})):get(Target_N125518, Key) end)(erlang:get({This, 'worldImages_pGDInstructionState'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

limitFollow(This, Layer, Left, Top, Right, Bottom, Width, Height) when (is_list(Layer) orelse Layer =:= undefined), is_integer(Left), is_integer(Top), is_integer(Right), is_integer(Bottom), is_integer(Width), is_integer(Height) ->
        case (not (fun(Target_N125872) -> (erlang:get({Target_N125872, '$class'})):containsKey(Target_N125872, Layer) end)(erlang:get({This, 'followLimits_pGDInstructionState'}))) of
            true ->
            (fun(Target_N125911) -> (erlang:get({Target_N125911, '$class'})):put(Target_N125911, Layer, array:new(7, {default, 0})) end)(erlang:get({This, 'followLimits_pGDInstructionState'}));
            false -> ok
        end,
        allbinary_java:took({local, ?MODULE, 'N125857', limits}, (fun(Target_N125982) -> (erlang:get({Target_N125982, '$class'})):get(Target_N125982, Layer) end)(erlang:get({This, 'followLimits_pGDInstructionState'}))),
        OutWriterOld_N126032 = erlang:get({local, ?MODULE, 'N125857', limits}),
            erlang:put({local, ?MODULE, 'N125857', limits}, array:set(0, Left, erlang:get({local, ?MODULE, 'N125857', limits}))), allbinary_java:publish_array_update(OutWriterOld_N126032, erlang:get({local, ?MODULE, 'N125857', limits}), {local, ?MODULE, 'N125857', limits}),
        OutWriterOld_N126065 = erlang:get({local, ?MODULE, 'N125857', limits}),
            erlang:put({local, ?MODULE, 'N125857', limits}, array:set(1, Top, erlang:get({local, ?MODULE, 'N125857', limits}))), allbinary_java:publish_array_update(OutWriterOld_N126065, erlang:get({local, ?MODULE, 'N125857', limits}), {local, ?MODULE, 'N125857', limits}),
        OutWriterOld_N126098 = erlang:get({local, ?MODULE, 'N125857', limits}),
            erlang:put({local, ?MODULE, 'N125857', limits}, array:set(2, Right, erlang:get({local, ?MODULE, 'N125857', limits}))), allbinary_java:publish_array_update(OutWriterOld_N126098, erlang:get({local, ?MODULE, 'N125857', limits}), {local, ?MODULE, 'N125857', limits}),
        OutWriterOld_N126131 = erlang:get({local, ?MODULE, 'N125857', limits}),
            erlang:put({local, ?MODULE, 'N125857', limits}, array:set(3, Bottom, erlang:get({local, ?MODULE, 'N125857', limits}))), allbinary_java:publish_array_update(OutWriterOld_N126131, erlang:get({local, ?MODULE, 'N125857', limits}), {local, ?MODULE, 'N125857', limits}),
        OutWriterOld_N126164 = erlang:get({local, ?MODULE, 'N125857', limits}),
            erlang:put({local, ?MODULE, 'N125857', limits}, array:set(4, Width, erlang:get({local, ?MODULE, 'N125857', limits}))), allbinary_java:publish_array_update(OutWriterOld_N126164, erlang:get({local, ?MODULE, 'N125857', limits}), {local, ?MODULE, 'N125857', limits}),
        OutWriterOld_N126197 = erlang:get({local, ?MODULE, 'N125857', limits}),
            erlang:put({local, ?MODULE, 'N125857', limits}, array:set(5, Height, erlang:get({local, ?MODULE, 'N125857', limits}))), allbinary_java:publish_array_update(OutWriterOld_N126197, erlang:get({local, ?MODULE, 'N125857', limits}), {local, ?MODULE, 'N125857', limits}),
        OutWriterOld_N126230 = erlang:get({local, ?MODULE, 'N125857', limits}),
            erlang:put({local, ?MODULE, 'N125857', limits}, array:set(6, ((erlang:get({This, 'frameIndex_pGDInstructionState'}) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N125857', limits}))), allbinary_java:publish_array_update(OutWriterOld_N126230, erlang:get({local, ?MODULE, 'N125857', limits}), {local, ?MODULE, 'N125857', limits}).

projectedOrigin(This, Layer, Horizontal) when (is_list(Layer) orelse Layer =:= undefined), is_boolean(Horizontal) ->
        try
        case (not (fun(Target_N126443) -> (erlang:get({Target_N126443, '$class'})):containsKey(Target_N126443, Layer) end)(erlang:get({This, 'followedViews_pGDInstructionState'}))) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        case Horizontal of true -> (erlang:get({This, '$class'})):cameraLeft(This, Layer); false -> (erlang:get({This, '$class'})):cameraTop(This, Layer) end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
follow(This, Layers, HalfWidth, HalfHeight, Elapsed, Horizontal, Vertical, OffsetX, OffsetY, Left, Right, Up, Down) when is_integer(HalfWidth), is_integer(HalfHeight), is_integer(Elapsed), is_boolean(Horizontal), is_boolean(Vertical), is_number(OffsetX), is_number(OffsetY), is_number(Left), is_number(Right), is_number(Up), is_number(Down) ->
        try
        case ((erlang:get({Layers, '$class'})):size(Layers) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Target = (erlang:get({Layers, '$class'})):get(Layers, 0),
        Name = allbinary_java:handout({erlang:get({Target, gdObject}), gdLayerName}),
        X = case Horizontal of true -> (((fun(Target_N126823) -> (erlang:get({Target_N126823, '$class'})):'CenterX'(Target_N126823) end)(erlang:get({Target, gdObject})) + OffsetX) - HalfWidth); false -> 0 end,
        Y = case Vertical of true -> (((fun(Target_N126919) -> (erlang:get({Target_N126919, '$class'})):'CenterY'(Target_N126919) end)(erlang:get({Target, gdObject})) + OffsetY) - HalfHeight); false -> 0 end,
        case (not (fun(Target_N126981) -> (erlang:get({Target_N126981, '$class'})):containsKey(Target_N126981, Name) end)(erlang:get({This, 'followedViews_pGDInstructionState'}))) of
            true ->
            (fun(Target_N127020) -> (erlang:get({Target_N127020, '$class'})):put(Target_N127020, Name, array:from_list([X, Y])) end)(erlang:get({This, 'followedViews_pGDInstructionState'}));
            false -> ok
        end,
        allbinary_java:took({local, ?MODULE, 'N126608', view}, (fun(Target_N127109) -> (erlang:get({Target_N127109, '$class'})):get(Target_N127109, Name) end)(erlang:get({This, 'followedViews_pGDInstructionState'}))),
        OutWriterOld_N127159 = erlang:get({local, ?MODULE, 'N126608', view}),
            erlang:put({local, ?MODULE, 'N126608', view}, array:set(0, 'GDInstructionState':followAxis(array:get(0, erlang:get({local, ?MODULE, 'N126608', view})), X, case (array:get(0, erlang:get({local, ?MODULE, 'N126608', view})) > X) of true -> Left; false -> Right end, Elapsed), erlang:get({local, ?MODULE, 'N126608', view}))), allbinary_java:publish_array_update(OutWriterOld_N127159, erlang:get({local, ?MODULE, 'N126608', view}), {local, ?MODULE, 'N126608', view}),
        OutWriterOld_N127284 = erlang:get({local, ?MODULE, 'N126608', view}),
            erlang:put({local, ?MODULE, 'N126608', view}, array:set(1, 'GDInstructionState':followAxis(array:get(1, erlang:get({local, ?MODULE, 'N126608', view})), Y, case (array:get(1, erlang:get({local, ?MODULE, 'N126608', view})) > Y) of true -> Up; false -> Down end, Elapsed), erlang:get({local, ?MODULE, 'N126608', view}))), allbinary_java:publish_array_update(OutWriterOld_N127284, erlang:get({local, ?MODULE, 'N126608', view}), {local, ?MODULE, 'N126608', view}),
        case ((fun(Target_N127413) -> (erlang:get({Target_N127413, '$class'})):containsKey(Target_N127413, Name) end)(erlang:get({This, 'followLimits_pGDInstructionState'})) andalso (array:get(6, (fun(Target_N127454) -> (erlang:get({Target_N127454, '$class'})):get(Target_N127454, Name) end)(erlang:get({This, 'followLimits_pGDInstructionState'}))) =:= ((erlang:get({This, 'frameIndex_pGDInstructionState'}) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
            true ->
            allbinary_java:took({local, ?MODULE, 'N126608', limits}, (fun(Target_N127529) -> (erlang:get({Target_N127529, '$class'})):get(Target_N127529, Name) end)(erlang:get({This, 'followLimits_pGDInstructionState'}))),
            OutWriterOld_N127579 = erlang:get({local, ?MODULE, 'N126608', view}),
            erlang:put({local, ?MODULE, 'N126608', view}, array:set(0, 'GDInstruction':clamp(trunc(erlang:round(array:get(0, erlang:get({local, ?MODULE, 'N126608', view})))), array:get(0, erlang:get({local, ?MODULE, 'N126608', limits})), array:get(2, erlang:get({local, ?MODULE, 'N126608', limits})), array:get(4, erlang:get({local, ?MODULE, 'N126608', limits}))), erlang:get({local, ?MODULE, 'N126608', view}))), allbinary_java:publish_array_update(OutWriterOld_N127579, erlang:get({local, ?MODULE, 'N126608', view}), {local, ?MODULE, 'N126608', view}),
            OutWriterOld_N127714 = erlang:get({local, ?MODULE, 'N126608', view}),
            erlang:put({local, ?MODULE, 'N126608', view}, array:set(1, 'GDInstruction':clamp(trunc(erlang:round(array:get(1, erlang:get({local, ?MODULE, 'N126608', view})))), array:get(1, erlang:get({local, ?MODULE, 'N126608', limits})), array:get(3, erlang:get({local, ?MODULE, 'N126608', limits})), array:get(5, erlang:get({local, ?MODULE, 'N126608', limits}))), erlang:get({local, ?MODULE, 'N126608', view}))), allbinary_java:publish_array_update(OutWriterOld_N127714, erlang:get({local, ?MODULE, 'N126608', view}), {local, ?MODULE, 'N126608', view});
            false -> ok
        end,
        (erlang:get({This, '$class'})):projectView(This, Name, trunc(erlang:round(array:get(0, erlang:get({local, ?MODULE, 'N126608', view})))), trunc(erlang:round(array:get(1, erlang:get({local, ?MODULE, 'N126608', view})))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

easeView(This, Name, Left, Top, TargetZoom, Ratio) when (is_list(Name) orelse Name =:= undefined), is_number(Left), is_number(Top), is_number(TargetZoom), is_number(Ratio) ->
        erlang:put({This, 'groupCamera_pGDInstructionState'}, true),
        case (not (fun(Target_N128279) -> (erlang:get({Target_N128279, '$class'})):containsKey(Target_N128279, Name) end)(erlang:get({This, 'followedViews_pGDInstructionState'}))) of
            true ->
            (fun(Target_N128318) -> (erlang:get({Target_N128318, '$class'})):put(Target_N128318, Name, array:from_list([float((erlang:get({This, '$class'})):cameraLeft(This, Name)), float((erlang:get({This, '$class'})):cameraTop(This, Name))])) end)(erlang:get({This, 'followedViews_pGDInstructionState'}));
            false -> ok
        end,
        allbinary_java:took({local, ?MODULE, 'N128240', view}, (fun(Target_N128435) -> (erlang:get({Target_N128435, '$class'})):get(Target_N128435, Name) end)(erlang:get({This, 'followedViews_pGDInstructionState'}))),
        OutWriterOld_N128485 = erlang:get({local, ?MODULE, 'N128240', view}),
            erlang:put({local, ?MODULE, 'N128240', view}, array:set(0, (array:get(0, erlang:get({local, ?MODULE, 'N128240', view})) + (((Left - array:get(0, erlang:get({local, ?MODULE, 'N128240', view})))) * Ratio)), erlang:get({local, ?MODULE, 'N128240', view}))), allbinary_java:publish_array_update(OutWriterOld_N128485, erlang:get({local, ?MODULE, 'N128240', view}), {local, ?MODULE, 'N128240', view}),
        OutWriterOld_N128556 = erlang:get({local, ?MODULE, 'N128240', view}),
            erlang:put({local, ?MODULE, 'N128240', view}, array:set(1, (array:get(1, erlang:get({local, ?MODULE, 'N128240', view})) + (((Top - array:get(1, erlang:get({local, ?MODULE, 'N128240', view})))) * Ratio)), erlang:get({local, ?MODULE, 'N128240', view}))), allbinary_java:publish_array_update(OutWriterOld_N128556, erlang:get({local, ?MODULE, 'N128240', view}), {local, ?MODULE, 'N128240', view}),
        (erlang:get({This, '$class'})):projectView(This, Name, trunc(erlang:round(array:get(0, erlang:get({local, ?MODULE, 'N128240', view})))), trunc(erlang:round(array:get(1, erlang:get({local, ?MODULE, 'N128240', view}))))),
        Zoom = (erlang:get({This, '$class'})):cameraZoom(This, Name),
        (erlang:get({This, '$class'})):setCameraZoom(This, Name, (Zoom + (((TargetZoom - Zoom)) * Ratio))).

centerWorldView(This, Name, X, Y) when (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
        case (not (fun(Target_N128997) -> (erlang:get({Target_N128997, '$class'})):containsKey(Target_N128997, Name) end)(erlang:get({This, 'followedViews_pGDInstructionState'}))) of
            true ->
            (fun(Target_N129036) -> (erlang:get({Target_N129036, '$class'})):put(Target_N129036, Name, array:new(2, {default, 0.0})) end)(erlang:get({This, 'followedViews_pGDInstructionState'}));
            false -> ok
        end,
        allbinary_java:took({local, ?MODULE, 'N128982', view}, (fun(Target_N129107) -> (erlang:get({Target_N129107, '$class'})):get(Target_N129107, Name) end)(erlang:get({This, 'followedViews_pGDInstructionState'}))),
        OutWriterOld_N129157 = erlang:get({local, ?MODULE, 'N128982', view}),
            erlang:put({local, ?MODULE, 'N128982', view}, array:set(0, float(X), erlang:get({local, ?MODULE, 'N128982', view}))), allbinary_java:publish_array_update(OutWriterOld_N129157, erlang:get({local, ?MODULE, 'N128982', view}), {local, ?MODULE, 'N128982', view}),
        OutWriterOld_N129190 = erlang:get({local, ?MODULE, 'N128982', view}),
            erlang:put({local, ?MODULE, 'N128982', view}, array:set(1, float(Y), erlang:get({local, ?MODULE, 'N128982', view}))), allbinary_java:publish_array_update(OutWriterOld_N129190, erlang:get({local, ?MODULE, 'N128982', view}), {local, ?MODULE, 'N128982', view}),
        (erlang:get({This, '$class'})):projectView(This, Name, X, Y).

projectView(This, Name, OriginX, OriginY) when (is_list(Name) orelse Name =:= undefined), is_integer(OriginX), is_integer(OriginY) ->
        (fun(Target_N129350) -> (erlang:get({Target_N129350, '$class'})):put(Target_N129350, Name, OriginX) end)(erlang:get({This, cameraX})),
        (fun(Target_N129392) -> (erlang:get({Target_N129392, '$class'})):put(Target_N129392, Name, OriginY) end)(erlang:get({This, cameraY})),
        lists:foreach(fun(Index) ->
            case allbinary_java:instance_of((fun(Target_N129445) -> (erlang:get({Target_N129445, '$class'})):getLayerAt(Target_N129445, Index) end)(erlang:get({This, layerManager})), 'GDGameLayer') of
                true ->
                Item = (fun(Target_N129510) -> (erlang:get({Target_N129510, '$class'})):getLayerAt(Target_N129510, Index) end)(erlang:get({This, layerManager})),
                case (Name =:= allbinary_java:handout({erlang:get({Item, gdObject}), gdLayerName})) of
                    true ->
                    allbinary_java:rput({Item, viewOriginX}, OriginX),
                    allbinary_java:rput({Item, viewOriginY}, OriginY),
                    case (fun(Target_N129685) -> (erlang:get({Target_N129685, '$class'})):contains(Target_N129685, Name) end)(erlang:get({This, dungeonLayers})) of
                        true ->
                        allbinary_java:rput({Item, viewZoom}, (erlang:get({This, '$class'})):cameraZoom(This, Name));
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end
        end, allbinary_java:seq(0, (fun(Target_N129790) -> (erlang:get({Target_N129790, '$class'})):getSize(Target_N129790) end)(erlang:get({This, layerManager})) - 1)).

reset(This) ->
        erlang:put({This, 'frameIndex_pGDInstructionState'}, ((erlang:get({This, 'frameIndex_pGDInstructionState'}) + 1 + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
        (fun(Target_N129976) -> (erlang:get({Target_N129976, '$class'})):clear(Target_N129976) end)(erlang:get({This, 'touchSticks_pGDInstructionState'})),
        erlang:put({This, 'initialDepthChecked_pGDInstructionState'}, false),
        erlang:put({This, 'initialDepthPending_pGDInstructionState'}, false),
        erlang:put({This, 'selectorStart_pGDInstructionState'}, (-1)),
        (fun(Target_N130076) -> (erlang:get({Target_N130076, '$class'})):reset(Target_N130076) end)(erlang:get({This, quests})),
        (fun(Target_N130099) -> (erlang:get({Target_N130099, '$class'})):clear(Target_N130099) end)(erlang:get({This, orbits})),
        (fun(Target_N130122) -> (erlang:get({Target_N130122, '$class'})):clear(Target_N130122) end)(erlang:get({This, sceneFractions})),
        (fun(Target_N130145) -> (erlang:get({Target_N130145, '$class'})):clear(Target_N130145) end)(erlang:get({This, 'attachments_pGDInstructionState'})),
        (fun(Target_N130168) -> (erlang:get({Target_N130168, '$class'})):clear(Target_N130168) end)(erlang:get({This, 'oscillations_pGDInstructionState'})),
        erlang:put({erlang:get({This, objectSwipe}), enabled}, false),
        erlang:put({erlang:get({This, objectSwipe}), active}, false),
        allbinary_java:rput({erlang:get({This, objectSwipe}), endFrame}, (-1)),
        (fun(Target_N130292) -> (erlang:get({Target_N130292, '$class'})):clear(Target_N130292) end)(erlang:get({This, attracted})),
        erlang:put({erlang:get({This, swipe}), enabled}, false),
        erlang:put({erlang:get({This, swipe}), active}, false),
        allbinary_java:rput({erlang:get({This, swipe}), endFrame}, (-1)),
        erlang:put({erlang:get({This, swipe}), start}, 0),
        erlang:put({erlang:get({This, swipe}), 'end'}, 0),
        erlang:put({erlang:get({This, swipe}), lastX}, 0),
        allbinary_java:rput({erlang:get({This, swipe}), x}, erlang:get({erlang:get({This, swipe}), lastX})),
        erlang:put({erlang:get({This, swipe}), lastY}, 0),
        allbinary_java:rput({erlang:get({This, swipe}), y}, erlang:get({erlang:get({This, swipe}), lastY})),
        erlang:put({erlang:get({This, swipe}), layer}, ""),
        erlang:put({This, 'groupCamera_pGDInstructionState'}, false),
        (fun(Target_N130648) -> (erlang:get({Target_N130648, '$class'})):clear(Target_N130648) end)(erlang:get({This, 'followedViews_pGDInstructionState'})),
        (fun(Target_N130671) -> (erlang:get({Target_N130671, '$class'})):clear(Target_N130671) end)(erlang:get({This, 'followLimits_pGDInstructionState'})),
        (fun(Target_N130694) -> (erlang:get({Target_N130694, '$class'})):clear(Target_N130694) end)(erlang:get({This, 'worldImages_pGDInstructionState'})),
        (fun(Target_N130717) -> (erlang:get({Target_N130717, '$class'})):setSeed(Target_N130717, 0) end)(erlang:get({This, noise})),
        (fun(Target_N130747) -> (erlang:get({Target_N130747, '$class'})):clear(Target_N130747) end)(erlang:get({This, noiseFrequencies})),
        (fun(Target_N130770) -> (erlang:get({Target_N130770, '$class'})):clear(Target_N130770) end)(erlang:get({This, noiseOctaves})),
        (fun(Target_N130793) -> (erlang:get({Target_N130793, '$class'})):clear(Target_N130793) end)(erlang:get({This, fieldPaths})),
        (fun(Target_N130816) -> (erlang:get({Target_N130816, '$class'})):clear(Target_N130816) end)(erlang:get({This, 'strokeLayers_pGDInstructionState'})),
        (fun(Target_N130839) -> (erlang:get({Target_N130839, '$class'})):clear(Target_N130839) end)(erlang:get({This, noisePersistence})),
        (fun(Target_N130862) -> (erlang:get({Target_N130862, '$class'})):clear(Target_N130862) end)(erlang:get({This, noiseLacunarity})),
        erlang:put({This, cameraPitch}, 0.0),
        erlang:put({This, cameraYaw}, 0.0),
        erlang:put({This, hasViewRay}, false),
        (fun(Target_N130957) -> (erlang:get({Target_N130957, '$class'})):clear(Target_N130957) end)(erlang:get({This, 'switches_pGDInstructionState'})),
        (fun(Target_N130980) -> (erlang:get({Target_N130980, '$class'})):clear(Target_N130980) end)(erlang:get({This, 'previousSwitches_pGDInstructionState'})),
        erlang:put({This, selectedTool}, "None"),
        (fun(Target_N131027) -> (erlang:get({Target_N131027, '$class'})):clear(Target_N131027) end)(erlang:get({This, shadows})),
        (fun(Target_N131050) -> (erlang:get({Target_N131050, '$class'})):reset(Target_N131050) end)(erlang:get({This, panelControls})),
        (fun(Target_N131073) -> (erlang:get({Target_N131073, '$class'})):clear(Target_N131073) end)(erlang:get({This, 'joystickPads_pGDInstructionState'})),
        (fun(Target_N131096) -> (erlang:get({Target_N131096, '$class'})):clear(Target_N131096) end)(erlang:get({This, 'stickAngles_pGDInstructionState'})),
        (fun(Target_N131119) -> (erlang:get({Target_N131119, '$class'})):reset(Target_N131119) end)(erlang:get({This, eventForces})),
        (fun(Target_N131142) -> (erlang:get({Target_N131142, '$class'})):clear(Target_N131142) end)(erlang:get({This, sliderValues})),
        (fun(Target_N131165) -> (erlang:get({Target_N131165, '$class'})):clear(Target_N131165) end)(erlang:get({This, sliderMaximum})),
        (fun(Target_N131188) -> (erlang:get({Target_N131188, '$class'})):clear(Target_N131188) end)(erlang:get({This, 'controlPointers_pGDInstructionState'})),
        (fun(Target_N131211) -> (erlang:get({Target_N131211, '$class'})):clear(Target_N131211) end)(erlang:get({This, 'viewControls_pGDInstructionState'})),
        erlang:put({This, 'sampled_pGDInstructionState'}, false),
        (fun(Target_N131258) -> (erlang:get({Target_N131258, '$class'})):clear(Target_N131258) end)(erlang:get({This, 'disabledBehaviors_pGDInstructionState'})),
        (fun(Target_N131281) -> (erlang:get({Target_N131281, '$class'})):reset(Target_N131281) end)(erlang:get({This, lights})),
        (fun(Target_N131304) -> (erlang:get({Target_N131304, '$class'})):reset(Target_N131304) end)(erlang:get({This, topDown})),
        (fun(Target_N131327) -> (erlang:get({Target_N131327, '$class'})):reset(Target_N131327) end)(erlang:get({This, roomCamera})),
        (fun(Target_N131350) -> (erlang:get({Target_N131350, '$class'})):reset(Target_N131350) end)(erlang:get({This, unitSelection})),
        (fun(Target_N131373) -> (erlang:get({Target_N131373, '$class'})):clear(Target_N131373) end)(erlang:get({This, sliderNumbers})),
        (fun(Target_N131396) -> (erlang:get({Target_N131396, '$class'})):clear(Target_N131396) end)(erlang:get({This, paths})),
        (fun(Target_N131419) -> (erlang:get({Target_N131419, '$class'})):clear(Target_N131419) end)(erlang:get({This, navigation})),
        (fun(Target_N131442) -> (erlang:get({Target_N131442, '$class'})):clear(Target_N131442) end)(erlang:get({This, 'spritePoints_pGDInstructionState'})),
        (fun(Target_N131465) -> (erlang:get({Target_N131465, '$class'})):clear(Target_N131465) end)(erlang:get({This, reflections})),
        (fun(Target_N131488) -> (erlang:get({Target_N131488, '$class'})):clear(Target_N131488) end)(erlang:get({This, releasedGroups})),
        (fun(Target_N131511) -> (erlang:get({Target_N131511, '$class'})):clear(Target_N131511) end)(erlang:get({This, 'stacks_pGDInstructionState'})),
        (fun(Target_N131534) -> (erlang:get({Target_N131534, '$class'})):clear(Target_N131534) end)(erlang:get({This, dialogs})),
        (fun(Target_N131557) -> (erlang:get({Target_N131557, '$class'})):clear(Target_N131557) end)(erlang:get({This, bombCandidates})),
        (fun(Target_N131580) -> (erlang:get({Target_N131580, '$class'})):clear(Target_N131580) end)(erlang:get({This, 'flipNames_pGDInstructionState'})),
        (fun(Target_N131603) -> (erlang:get({Target_N131603, '$class'})):clear(Target_N131603) end)(erlang:get({This, 'flashes_pGDInstructionState'})),
        (fun(Target_N131626) -> (erlang:get({Target_N131626, '$class'})):reset(Target_N131626) end)(erlang:get({This, platforms})),
        (fun(Target_N131649) -> (erlang:get({Target_N131649, '$class'})):reset(Target_N131649) end)(erlang:get({This, hedgehog})),
        (fun(Target_N131672) -> (erlang:get({Target_N131672, '$class'})):clear(Target_N131672) end)(erlang:get({This, 'worlds_pGDInstructionState'})),
        erlang:put({This, 'generation_pGDInstructionState'}, ((erlang:get({This, 'generation_pGDInstructionState'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        erlang:put({This, 'opened_pGDInstructionState'}, false),
        erlang:put({This, resumed}, false),
        erlang:put({This, touchStarted}, false),
        (fun(Target_N131787) -> (erlang:get({Target_N131787, '$class'})):clear(Target_N131787) end)(erlang:get({This, 'touchStarts_pGDInstructionState'})),
        (fun(Target_N131810) -> (erlang:get({Target_N131810, '$class'})):clear(Target_N131810) end)(erlang:get({This, 'touchEnds_pGDInstructionState'})),
        (fun(Target_N131833) -> (erlang:get({Target_N131833, '$class'})):clear(Target_N131833) end)(erlang:get({This, 'dropped_pGDInstructionState'})),
        (fun(Target_N131856) -> (erlang:get({Target_N131856, '$class'})):clear(Target_N131856) end)(erlang:get({This, eventNumbers})),
        (fun(Target_N131879) -> (erlang:get({Target_N131879, '$class'})):clear(Target_N131879) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})),
        (fun(Target_N131902) -> (erlang:get({Target_N131902, '$class'})):clear(Target_N131902) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})),
        erlang:put({This, clickedObject}, ""),
        erlang:put({This, timeScale}, 1.0),
        (fun(Target_N131973) -> (erlang:get({Target_N131973, '$class'})):clear(Target_N131973) end)(erlang:get({This, 'drags_pGDInstructionState'})),
        (fun(Target_N131996) -> (erlang:get({Target_N131996, '$class'})):clear(Target_N131996) end)(erlang:get({This, 'dragOrigins_pGDInstructionState'})),
        (fun(Target_N132019) -> (erlang:get({Target_N132019, '$class'})):clear(Target_N132019) end)(erlang:get({This, 'dragReturns_pGDInstructionState'})),
        (fun(Target_N132042) -> (erlang:get({Target_N132042, '$class'})):clear(Target_N132042) end)(erlang:get({This, 'cancelledDrags_pGDInstructionState'})),
        (fun(Target_N132065) -> (erlang:get({Target_N132065, '$class'})):clear(Target_N132065) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})),
        (fun(Target_N132088) -> (erlang:get({Target_N132088, '$class'})):reset(Target_N132088) end)(erlang:get({This, relativePointer})),
        (fun(Target_N132111) -> (erlang:get({Target_N132111, '$class'})):clear(Target_N132111) end)(erlang:get({This, 'down_pGDInstructionState'})),
        (fun(Target_N132134) -> (erlang:get({Target_N132134, '$class'})):clear(Target_N132134) end)(erlang:get({This, 'heldEvents_pGDInstructionState'})),
        (fun(Target_N132157) -> (erlang:get({Target_N132157, '$class'})):clear(Target_N132157) end)(erlang:get({This, 'pressed_pGDInstructionState'})),
        (fun(Target_N132180) -> (erlang:get({Target_N132180, '$class'})):clear(Target_N132180) end)(erlang:get({This, 'released_pGDInstructionState'})),
        (fun(Target_N132203) -> (erlang:get({Target_N132203, '$class'})):clear(Target_N132203) end)(erlang:get({This, 'releasedControllers_pGDInstructionState'})),
        (fun(Target_N132226) -> (erlang:get({Target_N132226, '$class'})):clear(Target_N132226) end)(erlang:get({This, 'controllerPresses_pGDInstructionState'})),
        (fun(Target_N132249) -> (erlang:get({Target_N132249, '$class'})):clear(Target_N132249) end)(erlang:get({This, 'controllerReleases_pGDInstructionState'})),
        (fun(Target_N132272) -> (erlang:get({Target_N132272, '$class'})):clear(Target_N132272) end)(erlang:get({This, 'heldButtons_pGDInstructionState'})),
        (fun(Target_N132295) -> (erlang:get({Target_N132295, '$class'})):clear(Target_N132295) end)(erlang:get({This, 'controllerDown_pGDInstructionState'})),
        erlang:put({This, sceneStarted}, false),
        lists:foreach(fun(Layer) ->
            allbinary_java:took({erlang:get({Layer, gdObject}), basicColor}, (fun(Target_N132378) -> (erlang:get({Target_N132378, '$class'})):get(Target_N132378, Layer) end)(erlang:get({This, originalColors}))),
            (erlang:get({Layer, '$class'})):setBasicColor(Layer, allbinary_java:handout({erlang:get({Layer, gdObject}), basicColor}))
        end, allbinary_java:for_each_list((fun(Target_N132459) -> (erlang:get({Target_N132459, '$class'})):keySet(Target_N132459) end)(erlang:get({This, originalColors})))),
        (fun(Target_N132512) -> (erlang:get({Target_N132512, '$class'})):clear(Target_N132512) end)(erlang:get({This, originalColors})),
        (fun(Target_N132535) -> (erlang:get({Target_N132535, '$class'})):clear(Target_N132535) end)(erlang:get({This, effects})),
        (fun(Target_N132558) -> (erlang:get({Target_N132558, '$class'})):clear(Target_N132558) end)(erlang:get({This, 'cameraZooms_pGDInstructionState'})),
        (fun(Target_N132581) -> (erlang:get({Target_N132581, '$class'})):clear(Target_N132581) end)(erlang:get({This, dungeonLayers})),
        (fun(Target_N132604) -> (erlang:get({Target_N132604, '$class'})):clear(Target_N132604) end)(erlang:get({This, 'layersVisible_pGDInstructionState'})),
        (fun(Target_N132627) -> (erlang:get({Target_N132627, '$class'})):clear(Target_N132627) end)(erlang:get({This, 'spawners_pGDInstructionState'})),
        (fun(Target_N132650) -> (erlang:get({Target_N132650, '$class'})):clear(Target_N132650) end)(erlang:get({This, linkMotion})),
        (fun(Target_N132673) -> (erlang:get({Target_N132673, '$class'})):clear(Target_N132673) end)(erlang:get({This, cameraAngles})),
        (fun(Target_N132696) -> (erlang:get({Target_N132696, '$class'})):clear(Target_N132696) end)(erlang:get({This, cameraX})),
        (fun(Target_N132719) -> (erlang:get({Target_N132719, '$class'})):clear(Target_N132719) end)(erlang:get({This, cameraY})),
        (fun(Target_N132742) -> (erlang:get({Target_N132742, '$class'})):clear(Target_N132742) end)(erlang:get({This, tweens})),
        (fun(Target_N132765) -> (erlang:get({Target_N132765, '$class'})):clear(Target_N132765) end)(erlang:get({This, layerTimeScale})),
        (fun(Target_N132788) -> (erlang:get({Target_N132788, '$class'})):clear(Target_N132788) end)(erlang:get({This, 'layerDeltas_pGDInstructionState'})),
        (fun(Target_N132811) -> (erlang:get({Target_N132811, '$class'})):clear(Target_N132811) end)(erlang:get({This, 'layerRemainders_pGDInstructionState'})),
        erlang:put({This, 'sceneRemainder_pGDInstructionState'}, 0.0),
        (erlang:get({This, '$class'})):listenForOrientation(This, false),
        (fun(Target_N132880) -> (erlang:get({Target_N132880, '$class'})):clear(Target_N132880) end)(erlang:get({This, saves})),
        (fun(Target_N132903) -> (erlang:get({Target_N132903, '$class'})):clear(Target_N132903) end)(erlang:get({This, flock})),
        (fun(Target_N132926) -> (erlang:get({Target_N132926, '$class'})):clear(Target_N132926) end)(erlang:get({This, titleClicks})),
        (fun(Target_N132949) -> (erlang:get({Target_N132949, '$class'})):stop(Target_N132949) end)(erlang:get({This, vibration})),
        erlang:put({This, 'sceneMillis_pGDInstructionState'}, 0),
        (fun(Target_N132996) -> (erlang:get({Target_N132996, '$class'})):clear(Target_N132996) end)(erlang:get({This, 'jointConnectors_pGDInstructionState'})),
        erlang:put({This, 'cursorSampleFrame_pGDInstructionState'}, (-1)),
        erlang:put({This, 'lastCursorMotion_pGDInstructionState'}, 0),
        erlang:put({This, 'cursorX_pGDInstructionState'}, 0),
        erlang:put({This, 'cursorY_pGDInstructionState'}, 0),
        (fun(Target_N133120) -> (erlang:get({Target_N133120, '$class'})):clear(Target_N133120) end)(erlang:get({This, 'frameTimes_pGDInstructionState'})),
        erlang:put({This, 'framesPerSecond_pGDInstructionState'}, 0.0),
        begin % synchronized
            (fun(Target_N133175) -> (erlang:get({Target_N133175, '$class'})):clear(Target_N133175) end)(erlang:get({This, 'deferred_pGDInstructionState'}))
        end,
        (fun(Target_N133204) -> (erlang:get({Target_N133204, '$class'})):clear(Target_N133204) end)(erlang:get({This, 'timerStarts_pGDInstructionState'})),
        (fun(Target_N133227) -> (erlang:get({Target_N133227, '$class'})):clear(Target_N133227) end)(erlang:get({This, 'pausedTimers_pGDInstructionState'})),
        (fun(Target_N133250) -> (erlang:get({Target_N133250, '$class'})):clear(Target_N133250) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})),
        (fun(Target_N133273) -> (erlang:get({Target_N133273, '$class'})):clear(Target_N133273) end)(erlang:get({This, 'objectTimers_pGDInstructionState'})),
        (fun(Target_N133296) -> (erlang:get({Target_N133296, '$class'})):clear(Target_N133296) end)(erlang:get({This, 'storage_pGDInstructionState'})),
        (fun(Target_N133319) -> (erlang:get({Target_N133319, '$class'})):clear(Target_N133319) end)(erlang:get({This, 'fades_pGDInstructionState'})),
        (fun(Target_N133342) -> (erlang:get({Target_N133342, '$class'})):clear(Target_N133342) end)(erlang:get({This, 'responses_pGDInstructionState'})),
        (fun(Target_N133365) -> (erlang:get({Target_N133365, '$class'})):reset(Target_N133365) end)(erlang:get({This, variables})).

polledLetterMask(This) ->
        erlang:get({This, 'polledLetters_pGDInstructionState'}).

lastPressedKey(This) ->
        try
        erlang:put({This, 'polledLetters_pGDInstructionState'}, (((((1 bsl 26)) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        case (not erlang:get({This, 'keySeen_pGDInstructionState'})) of
            true ->
            throw({'$return', ""});
            false -> ok
        end,
        case (erlang:get({This, 'lastPressedCode_pGDInstructionState'}) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'UP'))) of
            true ->
            throw({'$return', "Up"});
            false -> ok
        end,
        case (erlang:get({This, 'lastPressedCode_pGDInstructionState'}) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN'))) of
            true ->
            throw({'$return', "Down"});
            false -> ok
        end,
        case (erlang:get({This, 'lastPressedCode_pGDInstructionState'}) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) of
            true ->
            throw({'$return', "Left"});
            false -> ok
        end,
        case (erlang:get({This, 'lastPressedCode_pGDInstructionState'}) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))) of
            true ->
            throw({'$return', "Right"});
            false -> ok
        end,
        case (erlang:get({This, 'lastPressedCode_pGDInstructionState'}) =:= 32) of
            true ->
            throw({'$return', "Space"});
            false -> ok
        end,
        case (erlang:get({'ABToGBUtil':getInstance(), abCanvas}) =/= undefined) of
            true ->
            try
                throw({'$return', (fun(Target_N133909) -> (erlang:get({Target_N133909, '$class'})):getKeyName(Target_N133909, erlang:get({This, 'lastPressedCode_pGDInstructionState'})) end)(erlang:get({'ABToGBUtil':getInstance(), abCanvas}))})
            catch Class_N133898:Exception_N133898:Stack_N133898 when Exception_N133898 =/= '$break', Exception_N133898 =/= '$continue', (not is_tuple(Exception_N133898) orelse (element(1, Exception_N133898) =/= '$return' andalso element(1, Exception_N133898) =/= '$break' andalso element(1, Exception_N133898) =/= '$continue')) ->
                case allbinary_java:catch_index(Exception_N133898, [['Exception']]) of
                1 -> Unmapped = Exception_N133898,
                ok;
                _ -> erlang:raise(Class_N133898, Exception_N133898, Stack_N133898) end
            end;
            false -> ok
        end,
        allbinary_java:to_string(((erlang:get({This, 'lastPressedCode_pGDInstructionState'})) band 16#FFFF))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

gamepadButtonState(This, Player, Controller, Layout, Button, Id, Held) when is_integer(Player), (is_list(Controller) orelse Controller =:= undefined), (is_list(Layout) orelse Layout =:= undefined), (is_list(Button) orelse Button =:= undefined), is_integer(Id), is_boolean(Held) ->
        case Held of
            true ->
            (erlang:get({This, '$class'})):gamepadButton(This, Player, Controller, Layout, Button, Id);
            false ->
            case ((fun(Target_N134299) -> (erlang:get({Target_N134299, '$class'})):containsKey(Target_N134299, Player) end)(erlang:get({This, 'controllerDown_pGDInstructionState'})) andalso (fun(Target_N134329) -> (erlang:get({Target_N134329, '$class'})):remove(Target_N134329, Id) end)((fun(Target_N134336) -> (erlang:get({Target_N134336, '$class'})):get(Target_N134336, Player) end)(erlang:get({This, 'controllerDown_pGDInstructionState'})))) of
            true ->
            (fun(Target_N134387) -> (erlang:get({Target_N134387, '$class'})):add(Target_N134387, Player) end)(erlang:get({This, 'releasedControllers_pGDInstructionState'})),
            (fun(Target_N134421) -> (erlang:get({Target_N134421, '$class'})):remove(Target_N134421, Button) end)((fun(Target_N134428) -> (erlang:get({Target_N134428, '$class'})):get(Target_N134428, Player) end)(erlang:get({This, 'heldButtons_pGDInstructionState'}))),
            case (not (fun(Target_N134478) -> (erlang:get({Target_N134478, '$class'})):containsKey(Target_N134478, Player) end)(erlang:get({This, 'controllerReleases_pGDInstructionState'}))) of
                true ->
                (fun(Target_N134517) -> (erlang:get({Target_N134517, '$class'})):put(Target_N134517, Player, 'HashSet':new()) end)(erlang:get({This, 'controllerReleases_pGDInstructionState'}));
                false -> ok
            end,
            (fun(Target_N134568) -> (erlang:get({Target_N134568, '$class'})):add(Target_N134568, Button) end)((fun(Target_N134575) -> (erlang:get({Target_N134575, '$class'})):get(Target_N134575, Player) end)(erlang:get({This, 'controllerReleases_pGDInstructionState'})));
            false -> ok
        end
        end.

gamepadCount(This) ->
        (fun(Target_N134850) -> (erlang:get({Target_N134850, '$class'})):size(Target_N134850) end)(erlang:get({This, 'controllerNames_pGDInstructionState'})).

buttonHeld(This, Player, Button) when is_integer(Player), (is_list(Button) orelse Button =:= undefined) ->
        ((fun(Target_N134896) -> (erlang:get({Target_N134896, '$class'})):containsKey(Target_N134896, Player) end)(erlang:get({This, 'heldButtons_pGDInstructionState'})) andalso (case (Button =:= "") of true -> (not (fun(Target_N135001) -> (erlang:get({Target_N135001, '$class'})):isEmpty(Target_N135001) end)((fun(Target_N135008) -> (erlang:get({Target_N135008, '$class'})):get(Target_N135008, Player) end)(erlang:get({This, 'heldButtons_pGDInstructionState'})))); false -> (fun(Target_N134948) -> (erlang:get({Target_N134948, '$class'})):contains(Target_N134948, Button) end)((fun(Target_N134955) -> (erlang:get({Target_N134955, '$class'})):get(Target_N134955, Player) end)(erlang:get({This, 'heldButtons_pGDInstructionState'}))) end)).

buttonReleased(This, Player, Button) when is_integer(Player), (is_list(Button) orelse Button =:= undefined) ->
        ((fun(Target_N135117) -> (erlang:get({Target_N135117, '$class'})):containsKey(Target_N135117, Player) end)(erlang:get({This, 'controllerReleases_pGDInstructionState'})) andalso (fun(Target_N135147) -> (erlang:get({Target_N135147, '$class'})):contains(Target_N135147, Button) end)((fun(Target_N135154) -> (erlang:get({Target_N135154, '$class'})):get(Target_N135154, Player) end)(erlang:get({This, 'controllerReleases_pGDInstructionState'})))).

stick(This, Player, Name, Angle) when is_integer(Player), (is_list(Name) orelse Name =:= undefined), is_boolean(Angle) ->
        X = (erlang:get({This, '$class'})):axisValue(This, Player, Name, "Horizontal"),
        Y = (erlang:get({This, '$class'})):axisValue(This, Player, Name, "Vertical"),
        case Angle of true -> ((math:atan2(Y, X)) * 180 / math:pi()); false -> erlang:min(1, math:sqrt(((X * X) + (Y * Y)))) end.

anyGamepadButtonReleased(This, Player) when is_integer(Player) ->
        (fun(Target_N135640) -> (erlang:get({Target_N135640, '$class'})):contains(Target_N135640, Player) end)(erlang:get({This, 'releasedControllers_pGDInstructionState'})).

gamepadJustPressed(This, Player, Button) when is_integer(Player), (is_list(Button) orelse Button =:= undefined) ->
        ((fun(Target_N135720) -> (erlang:get({Target_N135720, '$class'})):containsKey(Target_N135720, Player) end)(erlang:get({This, 'controllerPresses_pGDInstructionState'})) andalso (fun(Target_N135750) -> (erlang:get({Target_N135750, '$class'})):contains(Target_N135750, Button) end)((fun(Target_N135757) -> (erlang:get({Target_N135757, '$class'})):get(Target_N135757, Player) end)(erlang:get({This, 'controllerPresses_pGDInstructionState'})))).

gamepadButton(This, Player, Controller, Layout, Button, Id) when is_integer(Player), (is_list(Controller) orelse Controller =:= undefined), (is_list(Layout) orelse Layout =:= undefined), (is_list(Button) orelse Button =:= undefined), is_integer(Id) ->
        (erlang:get({This, '$class'})):gamepadButton(This, Player, Controller, Layout, Button),
        (fun(Target_N135988) -> (erlang:get({Target_N135988, '$class'})):put(Target_N135988, Player, Id) end)(erlang:get({This, 'lastButtonIds_pGDInstructionState'})),
        case (not (fun(Target_N136034) -> (erlang:get({Target_N136034, '$class'})):containsKey(Target_N136034, Player) end)(erlang:get({This, 'controllerDown_pGDInstructionState'}))) of
            true ->
            (fun(Target_N136073) -> (erlang:get({Target_N136073, '$class'})):put(Target_N136073, Player, 'HashSet':new()) end)(erlang:get({This, 'controllerDown_pGDInstructionState'}));
            false -> ok
        end,
        case (fun(Target_N136124) -> (erlang:get({Target_N136124, '$class'})):add(Target_N136124, Id) end)((fun(Target_N136131) -> (erlang:get({Target_N136131, '$class'})):get(Target_N136131, Player) end)(erlang:get({This, 'controllerDown_pGDInstructionState'}))) of
            true ->
            case (not (fun(Target_N136185) -> (erlang:get({Target_N136185, '$class'})):containsKey(Target_N136185, Player) end)(erlang:get({This, 'heldButtons_pGDInstructionState'}))) of
                true ->
                (fun(Target_N136224) -> (erlang:get({Target_N136224, '$class'})):put(Target_N136224, Player, 'HashSet':new()) end)(erlang:get({This, 'heldButtons_pGDInstructionState'}));
                false -> ok
            end,
            (fun(Target_N136275) -> (erlang:get({Target_N136275, '$class'})):add(Target_N136275, Button) end)((fun(Target_N136282) -> (erlang:get({Target_N136282, '$class'})):get(Target_N136282, Player) end)(erlang:get({This, 'heldButtons_pGDInstructionState'}))),
            case (not (fun(Target_N136332) -> (erlang:get({Target_N136332, '$class'})):containsKey(Target_N136332, Player) end)(erlang:get({This, 'controllerPresses_pGDInstructionState'}))) of
                true ->
                (fun(Target_N136371) -> (erlang:get({Target_N136371, '$class'})):put(Target_N136371, Player, 'HashSet':new()) end)(erlang:get({This, 'controllerPresses_pGDInstructionState'}));
                false -> ok
            end,
            (fun(Target_N136422) -> (erlang:get({Target_N136422, '$class'})):add(Target_N136422, Button) end)((fun(Target_N136429) -> (erlang:get({Target_N136429, '$class'})):get(Target_N136429, Player) end)(erlang:get({This, 'controllerPresses_pGDInstructionState'})));
            false -> ok
        end.

lastButtonId(This, Player) when is_integer(Player) ->
        (fun(Target_N136618) -> (erlang:get({Target_N136618, '$class'})):getOrDefault(Target_N136618, Player, (-1)) end)(erlang:get({This, 'lastButtonIds_pGDInstructionState'})).

gamepadStick(This, Player, Controller, Right, X, Y) when is_integer(Player), (is_list(Controller) orelse Controller =:= undefined), is_boolean(Right), is_number(X), is_number(Y) ->
        (fun(Target_N136703) -> (erlang:get({Target_N136703, '$class'})):put(Target_N136703, Player, Controller) end)(erlang:get({This, 'controllerNames_pGDInstructionState'})),
        case (not (fun(Target_N136749) -> (erlang:get({Target_N136749, '$class'})):containsKey(Target_N136749, Player) end)(erlang:get({This, 'stickPositions_pGDInstructionState'}))) of
            true ->
            (fun(Target_N136788) -> (erlang:get({Target_N136788, '$class'})):put(Target_N136788, Player, array:new(4, {default, 0.0})) end)(erlang:get({This, 'stickPositions_pGDInstructionState'}));
            false -> ok
        end,
        allbinary_java:took({local, ?MODULE, 'N136692', axes}, (fun(Target_N136859) -> (erlang:get({Target_N136859, '$class'})):get(Target_N136859, Player) end)(erlang:get({This, 'stickPositions_pGDInstructionState'}))),
        Index = case Right of true -> 2; false -> 0 end,
        OutWriterOld_N136959 = erlang:get({local, ?MODULE, 'N136692', axes}),
            erlang:put({local, ?MODULE, 'N136692', axes}, array:set(Index, erlang:max((-1), erlang:min(1, X)), erlang:get({local, ?MODULE, 'N136692', axes}))), allbinary_java:publish_array_update(OutWriterOld_N136959, erlang:get({local, ?MODULE, 'N136692', axes}), {local, ?MODULE, 'N136692', axes}),
        OutWriterOld_N137047 = erlang:get({local, ?MODULE, 'N136692', axes}),
            erlang:put({local, ?MODULE, 'N136692', axes}, array:set((((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:max((-1), erlang:min(1, Y)), erlang:get({local, ?MODULE, 'N136692', axes}))), allbinary_java:publish_array_update(OutWriterOld_N137047, erlang:get({local, ?MODULE, 'N136692', axes}), {local, ?MODULE, 'N136692', axes}).

axisValue(This, Player, Stick, Direction) when is_integer(Player), (is_list(Stick) orelse Stick =:= undefined), (is_list(Direction) orelse Direction =:= undefined) ->
        try
        case (not (fun(Target_N137280) -> (erlang:get({Target_N137280, '$class'})):containsKey(Target_N137280, Player) end)(erlang:get({This, 'stickPositions_pGDInstructionState'}))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        allbinary_java:took({local, ?MODULE, 'N137265', axes}, (fun(Target_N137345) -> (erlang:get({Target_N137345, '$class'})):get(Target_N137345, Player) end)(erlang:get({This, 'stickPositions_pGDInstructionState'}))),
        Index = case string:equal("right", Stick, true) of true -> 2; false -> 0 end,
        case string:equal("horizontal", Direction, true) of
            true ->
            throw({'$return', array:get(Index, erlang:get({local, ?MODULE, 'N137265', axes}))});
            false -> ok
        end,
        case string:equal("vertical", Direction, true) of
            true ->
            throw({'$return', array:get((((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N137265', axes}))});
            false -> ok
        end,
        case string:equal("left", Direction, true) of
            true ->
            throw({'$return', erlang:max(0, (-array:get(Index, erlang:get({local, ?MODULE, 'N137265', axes}))))});
            false -> ok
        end,
        case string:equal("right", Direction, true) of
            true ->
            throw({'$return', erlang:max(0, array:get(Index, erlang:get({local, ?MODULE, 'N137265', axes})))});
            false -> ok
        end,
        case string:equal("up", Direction, true) of
            true ->
            throw({'$return', erlang:max(0, (-array:get((((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N137265', axes}))))});
            false -> ok
        end,
        case string:equal("down", Direction, true) of
            true ->
            throw({'$return', erlang:max(0, array:get((((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N137265', axes})))});
            false -> ok
        end,
        0.0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

gamepadButton(This, Player, Controller, Layout, Button) when is_integer(Player), (is_list(Controller) orelse Controller =:= undefined), (is_list(Layout) orelse Layout =:= undefined), (is_list(Button) orelse Button =:= undefined) ->
        (fun(Target_N138035) -> (erlang:get({Target_N138035, '$class'})):put(Target_N138035, Player, Controller) end)(erlang:get({This, 'controllerNames_pGDInstructionState'})),
        case (not (fun(Target_N138081) -> (erlang:get({Target_N138081, '$class'})):containsKey(Target_N138081, Player) end)(erlang:get({This, 'controllerButtons_pGDInstructionState'}))) of
            true ->
            (fun(Target_N138120) -> (erlang:get({Target_N138120, '$class'})):put(Target_N138120, Player, 'HashMap':new()) end)(erlang:get({This, 'controllerButtons_pGDInstructionState'}));
            false -> ok
        end,
        (fun(Target_N138171) -> (erlang:get({Target_N138171, '$class'})):put(Target_N138171, Layout, Button) end)((fun(Target_N138178) -> (erlang:get({Target_N138178, '$class'})):get(Target_N138178, Player) end)(erlang:get({This, 'controllerButtons_pGDInstructionState'}))).

disconnectGamepad(This, Player) when is_integer(Player) ->
        (fun(Target_N138352) -> (erlang:get({Target_N138352, '$class'})):remove(Target_N138352, Player) end)(erlang:get({This, 'lastButtonIds_pGDInstructionState'})),
        (fun(Target_N138386) -> (erlang:get({Target_N138386, '$class'})):remove(Target_N138386, Player) end)(erlang:get({This, 'controllerDown_pGDInstructionState'})),
        (fun(Target_N138420) -> (erlang:get({Target_N138420, '$class'})):remove(Target_N138420, Player) end)(erlang:get({This, 'controllerPresses_pGDInstructionState'})),
        (fun(Target_N138454) -> (erlang:get({Target_N138454, '$class'})):remove(Target_N138454, Player) end)(erlang:get({This, 'controllerReleases_pGDInstructionState'})),
        (fun(Target_N138488) -> (erlang:get({Target_N138488, '$class'})):remove(Target_N138488, Player) end)(erlang:get({This, 'heldButtons_pGDInstructionState'})),
        (fun(Target_N138522) -> (erlang:get({Target_N138522, '$class'})):remove(Target_N138522, Player) end)(erlang:get({This, 'releasedControllers_pGDInstructionState'})),
        (fun(Target_N138556) -> (erlang:get({Target_N138556, '$class'})):remove(Target_N138556, Player) end)(erlang:get({This, 'stickPositions_pGDInstructionState'})),
        (fun(Target_N138590) -> (erlang:get({Target_N138590, '$class'})):remove(Target_N138590, Player) end)(erlang:get({This, 'controllerNames_pGDInstructionState'})),
        (fun(Target_N138624) -> (erlang:get({Target_N138624, '$class'})):remove(Target_N138624, Player) end)(erlang:get({This, 'controllerButtons_pGDInstructionState'})).

gamepadType(This, Player) when is_integer(Player) ->
        (fun(Target_N138706) -> (erlang:get({Target_N138706, '$class'})):getOrDefault(Target_N138706, Player, "") end)(erlang:get({This, 'controllerNames_pGDInstructionState'})).

lastGamepadButton(This, Player, Layout) when is_integer(Player), (is_list(Layout) orelse Layout =:= undefined) ->
        try
        case (not (fun(Target_N138794) -> (erlang:get({Target_N138794, '$class'})):containsKey(Target_N138794, Player) end)(erlang:get({This, 'controllerButtons_pGDInstructionState'}))) of
            true ->
            throw({'$return', ""});
            false -> ok
        end,
        (fun(Target_N138844) -> (erlang:get({Target_N138844, '$class'})):getOrDefault(Target_N138844, Layout, "") end)((fun(Target_N138851) -> (erlang:get({Target_N138851, '$class'})):get(Target_N138851, Player) end)(erlang:get({This, 'controllerButtons_pGDInstructionState'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateTextEntries(This, Entries) ->
        lists:foreach(fun(Index) ->
            try
            Entry = (erlang:get({Entries, '$class'})):get(Entries, Index),
            case (not erlang:get({Entry, textEntryActive})) of
                true ->
                erlang:put({Entry, textEntryActive}, true),
                erlang:put({Entry, textEntryValue}, ""),
                throw('$continue');
                false -> ok
            end,
            lists:foreach(fun(Code) ->
                case ((Code =:= 8) andalso (not (fun(Target_N139178) -> (erlang:get({Target_N139178, '$class'})):isEmpty(Target_N139178) end)(erlang:get({Entry, textEntryValue})))) of
                    true ->
                    allbinary_java:took({Entry, textEntryValue}, (fun(Target_N139323) -> (erlang:get({Target_N139323, '$class'})):substring(Target_N139323, 0, ((((fun(Target_N139356) -> (erlang:get({Target_N139356, '$class'})):length(Target_N139356) end)(erlang:get({Entry, textEntryValue})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({Entry, textEntryValue})));
                    false ->
                    case ((Code >= 32) andalso (Code =< 126)) of
                    true ->
                    allbinary_java:rput({Entry, textEntryValue}, (erlang:get({Entry, textEntryValue}) + ((Code) band 16#FFFF)));
                    false -> ok
                end
                end
            end, allbinary_java:for_each_list(erlang:get({This, 'pressed_pGDInstructionState'})))
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Entries, '$class'})):size(Entries) - 1)).

key(This, Code, Held) when is_integer(Code), is_boolean(Held) ->
        case Held of
            true ->
            case (fun(Target_N139663) -> (erlang:get({Target_N139663, '$class'})):add(Target_N139663, Code) end)(erlang:get({This, 'down_pGDInstructionState'})) of
                true ->
                (fun(Target_N139701) -> (erlang:get({Target_N139701, '$class'})):add(Target_N139701, Code) end)(erlang:get({This, 'pressed_pGDInstructionState'})),
                erlang:put({This, 'lastPressedCode_pGDInstructionState'}, Code),
                erlang:put({This, 'keySeen_pGDInstructionState'}, true);
                false -> ok
            end;
            false ->
            case (fun(Target_N139581) -> (erlang:get({Target_N139581, '$class'})):remove(Target_N139581, Code) end)(erlang:get({This, 'down_pGDInstructionState'})) of
                true ->
                (fun(Target_N139619) -> (erlang:get({Target_N139619, '$class'})):add(Target_N139619, Code) end)(erlang:get({This, 'released_pGDInstructionState'}));
                false -> ok
            end
        end.

justPressed(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (erlang:get({This, '$class'})):hasKey(This, erlang:get({This, 'pressed_pGDInstructionState'}), Name).

held(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (erlang:get({This, '$class'})):hasKey(This, erlang:get({This, 'down_pGDInstructionState'}), Name).

anyKeyPressed(This) ->
        (not (fun(Target_N140031) -> (erlang:get({Target_N140031, '$class'})):isEmpty(Target_N140031) end)(erlang:get({This, 'down_pGDInstructionState'}))).

anyKeyReleased(This) ->
        (not (fun(Target_N140078) -> (erlang:get({Target_N140078, '$class'})):isEmpty(Target_N140078) end)(erlang:get({This, 'released_pGDInstructionState'}))).

justReleased(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (erlang:get({This, '$class'})):hasKey(This, erlang:get({This, 'released_pGDInstructionState'}), Name).

pollsPhysicalKey(This, Code) when is_integer(Code) ->
        ((((Code =:= 32) andalso erlang:get({This, 'pollsSpace_pGDInstructionState'}))) orelse (((Code =:= 17) andalso erlang:get({This, 'pollsControl_pGDInstructionState'})))).

hasKey(This, Keys, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        case (string:length(Name) =:= 1) of
            true ->
            Letter = 'Character':toUpperCase(lists:nth((0) + 1, Name)),
            case ((Letter >= $A) andalso (Letter =< $Z)) of
                true ->
                erlang:put({This, 'polledLetters_pGDInstructionState'}, (erlang:get({This, 'polledLetters_pGDInstructionState'}) bor (((1 bsl ((((Letter - $A) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)));
                false -> ok
            end;
            false -> ok
        end,
        case string:equal("Add", Name, true) of
            true ->
            throw({'$return', ((erlang:get({Keys, '$class'})):contains(Keys, 107) orelse (erlang:get({Keys, '$class'})):contains(Keys, 43))});
            false -> ok
        end,
        case string:equal("Subtract", Name, true) of
            true ->
            throw({'$return', ((erlang:get({Keys, '$class'})):contains(Keys, 109) orelse (erlang:get({Keys, '$class'})):contains(Keys, 45))});
            false -> ok
        end,
        case (string:equal("LShift", Name, true) orelse string:equal("RShift", Name, true)) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, 16)});
            false -> ok
        end,
        case string:equal("LControl", Name, true) of
            true ->
            erlang:put({This, 'pollsControl_pGDInstructionState'}, true),
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, 17)});
            false -> ok
        end,
        case (string:equal("Back", Name, true) orelse string:equal("Backspace", Name, true)) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, 8)});
            false -> ok
        end,
        case (((string:length(Name) =:= 4) andalso lists:prefix("Num", Name)) andalso 'Character':isDigit(lists:nth((3) + 1, Name))) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, trunc(lists:nth((3) + 1, Name)))});
            false -> ok
        end,
        case (((string:length(Name) =:= 7) andalso lists:prefix("Numpad", Name)) andalso 'Character':isDigit(lists:nth((6) + 1, Name))) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, trunc(lists:nth((6) + 1, Name)))});
            false -> ok
        end,
        case string:equal("Escape", Name, true) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, 27)});
            false -> ok
        end,
        case string:equal("Delete", Name, true) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, 127)});
            false -> ok
        end,
        case string:equal("Space", Name, true) of
            true ->
            erlang:put({This, 'pollsSpace_pGDInstructionState'}, true),
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, 32)});
            false -> ok
        end,
        case string:equal("Up", Name, true) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, allbinary_java:handout(allbinary_java:static_key('MidpCanvas', 'UP')))});
            false -> ok
        end,
        case string:equal("Down", Name, true) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, allbinary_java:handout(allbinary_java:static_key('MidpCanvas', 'DOWN')))});
            false -> ok
        end,
        case string:equal("Left", Name, true) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, allbinary_java:handout(allbinary_java:static_key('MidpCanvas', 'LEFT')))});
            false -> ok
        end,
        case string:equal("Right", Name, true) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, allbinary_java:handout(allbinary_java:static_key('MidpCanvas', 'RIGHT')))});
            false -> ok
        end,
        case ((string:equal("Return", Name, true) orelse string:equal("NumpadReturn", Name, true)) orelse string:equal("Fire", Name, true)) of
            true ->
            throw({'$return', (erlang:get({Keys, '$class'})):contains(Keys, allbinary_java:handout(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')))});
            false -> ok
        end,
        lists:foreach(fun(Code) ->
            try
            case ((string:length(Name) =:= 1) andalso ('Character':toLowerCase(trunc((erlang:get({Code, '$class'})):intValue(Code))) =:= 'Character':toLowerCase(lists:nth((0) + 1, Name)))) of
                true ->
                throw({'$return', true});
                false -> ok
            end,
            case (((string:length(Name) =:= 1) andalso (Code >= 32)) andalso (Code =< 126)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            try
                case ((erlang:get({'ABToGBUtil':getInstance(), abCanvas}) =/= undefined) andalso string:equal(Name, (fun(Target_N142292) -> (erlang:get({Target_N142292, '$class'})):getKeyName(Target_N142292, Code) end)(erlang:get({'ABToGBUtil':getInstance(), abCanvas})), true)) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            catch Class_N142228:Exception_N142228:Stack_N142228 when Exception_N142228 =/= '$break', Exception_N142228 =/= '$continue', (not is_tuple(Exception_N142228) orelse (element(1, Exception_N142228) =/= '$return' andalso element(1, Exception_N142228) =/= '$break' andalso element(1, Exception_N142228) =/= '$continue')) ->
                case allbinary_java:catch_index(Exception_N142228, [['Exception']]) of
                1 -> Unmapped = Exception_N142228,
                ok;
                _ -> erlang:raise(Class_N142228, Exception_N142228, Stack_N142228) end
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Keys)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
beginLinkedPress(This, Scene, SourceName, TargetName, PointerId, Slots, SourceSlot, TargetSlot) when (is_list(SourceName) orelse SourceName =:= undefined), (is_list(TargetName) orelse TargetName =:= undefined), is_integer(PointerId), (is_tuple(Slots) orelse Slots =:= undefined), is_integer(SourceSlot), is_integer(TargetSlot) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N142650'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N142650'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N142650', slots}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N142650', slots}, Slots),
        try
        case ((not (fun(Target_N142669) -> (erlang:get({Target_N142669, '$class'})):containsKey(Target_N142669, PointerId) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))) orelse (not (fun(Target_N142704) -> (erlang:get({Target_N142704, '$class'})):containsKey(Target_N142704, PointerId) end)(erlang:get({This, 'touchPoints_pGDInstructionState'})))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Sources = 'ArrayList':new(),
        (fun(Target_N142814) -> (erlang:get({Target_N142814, '$class'})):collect(Target_N142814, Scene, SourceName, Sources) end)(erlang:get({This, variables})),
        Targets = 'ArrayList':new(),
        (fun(Target_N142923) -> (erlang:get({Target_N142923, '$class'})):collect(Target_N142923, Scene, TargetName, Targets) end)(erlang:get({This, variables})),
        lists:foreach(fun(Index) ->
            try
            Source = (erlang:get({Sources, '$class'})):get(Sources, Index),
            case (((((erlang:get({Source, '$class'})):isDestroyed(Source) orelse (not (erlang:get({Source, '$class'})):isVisible(Source))) orelse (not erlang:get({Source, sceneLayerVisible}))) orelse (not (erlang:get({This, '$class'})):inside(This, Source, (fun(Target_N143142) -> (erlang:get({Target_N143142, '$class'})):get(Target_N143142, PointerId) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'}))))) orelse (not (erlang:get({This, '$class'})):inside(This, Source, (fun(Target_N143200) -> (erlang:get({Target_N143200, '$class'})):get(Target_N143200, PointerId) end)(erlang:get({This, 'touchPoints_pGDInstructionState'}))))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            lists:foreach(fun(Target) ->
                try
                case ((erlang:get({Target, '$class'})):isDestroyed(Target) orelse (not ((fun(Target_N143287) -> (erlang:get({Target_N143287, '$class'})):contains(Target_N143287, Target) end)(erlang:get({Source, linkedGDGameLayerList})) orelse (fun(Target_N143322) -> (erlang:get({Target_N143322, '$class'})):contains(Target_N143322, Source) end)(erlang:get({Target, linkedGDGameLayerList}))))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                (fun(Target_N143375) -> (erlang:get({Target_N143375, '$class'})):push(Target_N143375, 'LinkedPress':new(allbinary_java:handout({local, ?MODULE, 'N142650', slots}), SourceSlot, TargetSlot, erlang:get({This, releasedGroups}))) end)(erlang:get({This, 'linkedPresses_pGDInstructionState'})),
                (fun(Target_N143451) -> (erlang:get({Target_N143451, '$class'})):put(Target_N143451, SourceName, Source) end)(erlang:get({This, releasedGroups})),
                (fun(Target_N143493) -> (erlang:get({Target_N143493, '$class'})):put(Target_N143493, TargetName, Target) end)(erlang:get({This, releasedGroups})),
                erlang:put({local, ?MODULE, 'N142650', slots}, allbinary_java:rc_set(SourceSlot, Source, erlang:get({local, ?MODULE, 'N142650', slots}))), erlang:put({'$out_array', 'beginLinkedPress', 7, 5}, erlang:get({local, ?MODULE, 'N142650', slots})),
                erlang:put({local, ?MODULE, 'N142650', slots}, allbinary_java:rc_set(TargetSlot, Target, erlang:get({local, ?MODULE, 'N142650', slots}))), erlang:put({'$out_array', 'beginLinkedPress', 7, 5}, erlang:get({local, ?MODULE, 'N142650', slots})),
                throw({'$return', true})
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(Targets)),
            throw({'$return', false})
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(((((erlang:get({Sources, '$class'})):size(Sources) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            case erlang:get({'$out_array_taking', 'beginLinkedPress', 7, 5}) of true -> erlang:put({'$out_array', 'beginLinkedPress', 7, 5}, erlang:get({local, ?MODULE, 'N142650', slots})); _ -> allbinary_java:publish_array_update(Slots, erlang:get({local, ?MODULE, 'N142650', slots})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N142650'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

endLinkedPress(This) ->
        Saved = (fun(Target_N143973) -> (erlang:get({Target_N143973, '$class'})):pop(Target_N143973) end)(erlang:get({This, 'linkedPresses_pGDInstructionState'})),
        OutWriterOld_N144011 = erlang:get({Saved, 'slots_pLinkedPress'}),
            erlang:put({Saved, 'slots_pLinkedPress'}, allbinary_java:rc_set(erlang:get({Saved, 'sourceSlot_pLinkedPress'}), allbinary_java:handout({Saved, 'previousSource_pLinkedPress'}), erlang:get({Saved, 'slots_pLinkedPress'}))), allbinary_java:publish_array_update(OutWriterOld_N144011, erlang:get({Saved, 'slots_pLinkedPress'}), {Saved, 'slots_pLinkedPress'}),
        OutWriterOld_N144072 = erlang:get({Saved, 'slots_pLinkedPress'}),
            erlang:put({Saved, 'slots_pLinkedPress'}, allbinary_java:rc_set(erlang:get({Saved, 'targetSlot_pLinkedPress'}), allbinary_java:handout({Saved, 'previousTarget_pLinkedPress'}), erlang:get({Saved, 'slots_pLinkedPress'}))), allbinary_java:publish_array_update(OutWriterOld_N144072, erlang:get({Saved, 'slots_pLinkedPress'}), {Saved, 'slots_pLinkedPress'}),
        (fun(Target_N144133) -> (erlang:get({Target_N144133, '$class'})):clear(Target_N144133) end)(erlang:get({This, releasedGroups})),
        (fun(Target_N144156) -> (erlang:get({Target_N144156, '$class'})):putAll(Target_N144156, allbinary_java:handout({Saved, 'previousPicks_pLinkedPress'})) end)(erlang:get({This, releasedGroups})).

% throws Exception
pickPressedGroup(This, Scene, Game, Group, Button) when (is_list(Group) orelse Group =:= undefined), (is_list(Button) orelse Button =:= undefined) ->
        try
        case (not (erlang:get({This, '$class'})):pointerDown(This, Button)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        lists:foreach(fun(Start) ->
            case (erlang:get({This, '$class'})):pickGroupAt(This, Scene, Game, Group, (erlang:get({Start, '$class'})):getX(Start), (erlang:get({Start, '$class'})):getY(Start)) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N144365) -> (erlang:get({Target_N144365, '$class'})):values(Target_N144365) end)(erlang:get({This, 'pressedPoints_pGDInstructionState'})))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
pickGroupAt(This, Scene, Game, Group, X, Y) when (is_list(Group) orelse Group =:= undefined), is_integer(X), is_integer(Y) ->
        Objects = 'ArrayList':new(),
        (fun(Target_N144621) -> (erlang:get({Target_N144621, '$class'})):collect(Target_N144621, Scene, Group, Objects) end)(erlang:get({This, variables})),
        case (erlang:get({Objects, '$class'})):isEmpty(Objects) of
            true ->
            (fun(Target_N144695) -> (erlang:get({Target_N144695, '$class'})):collect(Target_N144695, Game, Group, Objects) end)(erlang:get({This, variables}));
            false -> ok
        end,
        Rectangles = 'RectangleCollisionUtil':getInstance(),
        lists:foreach(fun(Index) ->
            AnyType = (erlang:get({Objects, '$class'})):get(Objects, Index),
            case ((((not (erlang:get({AnyType, '$class'})):isDestroyed(AnyType)) andalso (erlang:get({This, '$class'})):layerVisible(This, allbinary_java:handout({erlang:get({AnyType, gdObject}), gdLayerName}))) andalso (erlang:get({Rectangles, '$class'})):isInside(Rectangles, (erlang:get({AnyType, '$class'})):getXP(AnyType), (erlang:get({AnyType, '$class'})):getYP(AnyType), (erlang:get({AnyType, '$class'})):getX2(AnyType), (erlang:get({AnyType, '$class'})):getY2(AnyType), (erlang:get({This, '$class'})):groupCoordinate(This, AnyType, X, true), (erlang:get({This, '$class'})):groupCoordinate(This, AnyType, Y, false))) andalso (((not (fun(Target_N145102) -> (erlang:get({Target_N145102, '$class'})):containsKey(Target_N145102, Group) end)(erlang:get({This, releasedGroups}))) orelse ((fun(Target_N145137) -> (erlang:get({Target_N145137, '$class'})):getZP(Target_N145137) end)((fun(Target_N145144) -> (erlang:get({Target_N145144, '$class'})):get(Target_N145144, Group) end)(erlang:get({This, releasedGroups}))) < (erlang:get({AnyType, '$class'})):getZP(AnyType))))) of
                true ->
                (fun(Target_N145203) -> (erlang:get({Target_N145203, '$class'})):put(Target_N145203, Group, AnyType) end)(erlang:get({This, releasedGroups}));
                false -> ok
            end
        end, allbinary_java:seq(((((erlang:get({Objects, '$class'})):size(Objects) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
        (fun(Target_N145331) -> (erlang:get({Target_N145331, '$class'})):containsKey(Target_N145331, Group) end)(erlang:get({This, releasedGroups})).

groupPick(This, Group) when (is_list(Group) orelse Group =:= undefined) ->
        (fun(Target_N145517) -> (erlang:get({Target_N145517, '$class'})):get(Target_N145517, Group) end)(erlang:get({This, releasedGroups})).

endGroupPick(This, Group) when (is_list(Group) orelse Group =:= undefined) ->
        (fun(Target_N145608) -> (erlang:get({Target_N145608, '$class'})):remove(Target_N145608, Group) end)(erlang:get({This, releasedGroups})).

% throws Exception
deleteGroupPick(This, Group) when (is_list(Group) orelse Group =:= undefined) ->
        try
        case (not (fun(Target_N145698) -> (erlang:get({Target_N145698, '$class'})):containsKey(Target_N145698, Group) end)(erlang:get({This, releasedGroups}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Picked = (fun(Target_N145763) -> (erlang:get({Target_N145763, '$class'})):get(Target_N145763, Group) end)(erlang:get({This, releasedGroups})),
        case (not (erlang:get({Picked, '$class'})):isDestroyed(Picked)) of
            true ->
            (erlang:get({Picked, '$class'})):setDestroyed(Picked, true);
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
pickAt(This, Layers, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N145932'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N145932'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N145932', selected}, {local, ?MODULE, 'N145932', top}]] end,
        try
        Rectangles = 'RectangleCollisionUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N145932', selected}, (-1)),
        erlang:put({local, ?MODULE, 'N145932', top}, 'Integer':'MIN_VALUE'()),
        lists:foreach(fun(I) ->
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case ((((erlang:get({This, '$class'})):layerVisible(This, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName})) andalso (((erlang:get({local, ?MODULE, 'N145932', selected}) < 0) orelse ((erlang:get({Layer, '$class'})):getZP(Layer) > erlang:get({local, ?MODULE, 'N145932', top}))))) andalso (not (erlang:get({Layer, '$class'})):isDestroyed(Layer))) andalso (erlang:get({Rectangles, '$class'})):isInside(Rectangles, (erlang:get({Layer, '$class'})):getXP(Layer), (erlang:get({Layer, '$class'})):hitTop(Layer), (erlang:get({Layer, '$class'})):getX2(Layer), (erlang:get({Layer, '$class'})):hitBottom(Layer), (erlang:get({This, '$class'})):groupCoordinate(This, Layer, X, true), (erlang:get({This, '$class'})):groupCoordinate(This, Layer, Y, false))) of
                true ->
                erlang:put({local, ?MODULE, 'N145932', selected}, I),
                erlang:put({local, ?MODULE, 'N145932', top}, (erlang:get({Layer, '$class'})):getZP(Layer));
                false -> ok
            end
        end, allbinary_java:seq(((((erlang:get({Layers, '$class'})):size(Layers) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
        erlang:get({local, ?MODULE, 'N145932', selected})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N145932'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
selectedLayers(This, Scene, Name, Node) when (is_list(Name) orelse Name =:= undefined), is_integer(Node) ->
        Layers = 'ArrayList':new(),
        (fun(Target_N146924) -> (erlang:get({Target_N146924, '$class'})):collect(Target_N146924, Scene, Name, Layers) end)(erlang:get({This, variables})),
        (fun(Target_N146974) -> (erlang:get({Target_N146974, '$class'})):restrict(Target_N146974, Layers) end)((erlang:get({This, '$class'})):picks(This, Node)),
        (erlang:get({Layers, '$class'})):toArray(Layers, array:new(0, {default, undefined})).

picks(This, Node) when is_integer(Node) ->
        case (not (fun(Target_N147186) -> (erlang:get({Target_N147186, '$class'})):containsKey(Target_N147186, Node) end)(erlang:get({This, 'instancePicks_pGDInstructionState'}))) of
            true ->
            (fun(Target_N147225) -> (erlang:get({Target_N147225, '$class'})):put(Target_N147225, Node, 'GDInstanceSelection':new()) end)(erlang:get({This, 'instancePicks_pGDInstructionState'}));
            false -> ok
        end,
        (fun(Target_N147274) -> (erlang:get({Target_N147274, '$class'})):get(Target_N147274, Node) end)(erlang:get({This, 'instancePicks_pGDInstructionState'})).

isPicked(This, Node, Layer) when is_integer(Node) ->
        (fun(Target_N147354) -> (erlang:get({Target_N147354, '$class'})):includes(Target_N147354, Layer) end)((erlang:get({This, '$class'})):picks(This, Node)).

% throws Exception
pickedLayer(This, Scene, Name, Node) when (is_list(Name) orelse Name =:= undefined), is_integer(Node) ->
        try
        Candidates = 'ArrayList':new(),
        (fun(Target_N147531) -> (erlang:get({Target_N147531, '$class'})):collect(Target_N147531, Scene, Name, Candidates) end)(erlang:get({This, variables})),
        lists:foreach(fun(Layer) ->
            case (erlang:get({This, '$class'})):isPicked(This, Node, Layer) of
                true ->
                throw({'$return', Layer});
                false -> ok
            end
        end, allbinary_java:for_each_list(Candidates)),
        erlang:error({'IllegalStateException', allbinary_java:string_concat(["No selected instance of ", Name])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

finishFrame(This) ->
        (fun(Target_N147831) -> (erlang:get({Target_N147831, '$class'})):clear(Target_N147831) end)(erlang:get({This, 'cancelledDrags_pGDInstructionState'})),
        (fun(Target_N147854) -> (erlang:get({Target_N147854, '$class'})):finishFrame(Target_N147854) end)(erlang:get({This, relativePointer})),
        (fun(Target_N147877) -> (erlang:get({Target_N147877, '$class'})):clear(Target_N147877) end)(erlang:get({This, nearestByNode})),
        lists:foreach(fun(Selection) ->
            (erlang:get({Selection, '$class'})):reset(Selection)
        end, allbinary_java:for_each_list((fun(Target_N147927) -> (erlang:get({Target_N147927, '$class'})):values(Target_N147927) end)(erlang:get({This, 'instancePicks_pGDInstructionState'})))),
        erlang:put({This, touchStarted}, false),
        (fun(Target_N148004) -> (erlang:get({Target_N148004, '$class'})):clear(Target_N148004) end)(erlang:get({This, 'touchStarts_pGDInstructionState'})),
        (fun(Target_N148027) -> (erlang:get({Target_N148027, '$class'})):clear(Target_N148027) end)(erlang:get({This, 'touchEnds_pGDInstructionState'})),
        (fun(Target_N148050) -> (erlang:get({Target_N148050, '$class'})):clear(Target_N148050) end)(erlang:get({This, 'dropped_pGDInstructionState'})),
        (fun(Target_N148073) -> (erlang:get({Target_N148073, '$class'})):clear(Target_N148073) end)(erlang:get({This, eventNumbers})),
        (fun(Target_N148096) -> (erlang:get({Target_N148096, '$class'})):clear(Target_N148096) end)(erlang:get({This, 'clickStarts_pGDInstructionState'})),
        (fun(Target_N148119) -> (erlang:get({Target_N148119, '$class'})):clear(Target_N148119) end)(erlang:get({This, 'clickEnds_pGDInstructionState'})),
        erlang:put({This, clickedObject}, ""),
        erlang:put({This, resumed}, false),
        (fun(Target_N148190) -> (erlang:get({Target_N148190, '$class'})):clear(Target_N148190) end)(erlang:get({This, 'pressed_pGDInstructionState'})),
        (fun(Target_N148213) -> (erlang:get({Target_N148213, '$class'})):clear(Target_N148213) end)(erlang:get({This, 'released_pGDInstructionState'})),
        (fun(Target_N148236) -> (erlang:get({Target_N148236, '$class'})):clear(Target_N148236) end)(erlang:get({This, 'releasedControllers_pGDInstructionState'})),
        (fun(Target_N148259) -> (erlang:get({Target_N148259, '$class'})):clear(Target_N148259) end)(erlang:get({This, 'controllerPresses_pGDInstructionState'})),
        (fun(Target_N148282) -> (erlang:get({Target_N148282, '$class'})):clear(Target_N148282) end)(erlang:get({This, 'controllerReleases_pGDInstructionState'})),
        erlang:put({This, sceneStarted}, false).

setLoopIndex(This, Key, Index) when (is_list(Key) orelse Key =:= undefined), is_integer(Index) ->
        (fun(Target_N148354) -> (erlang:get({Target_N148354, '$class'})):put(Target_N148354, Key, float(Index)) end)(erlang:get({This, eventNumbers})).

eventNumber(This, Key) when (is_list(Key) orelse Key =:= undefined) ->
        (fun(Target_N148476) -> (erlang:get({Target_N148476, '$class'})):intValue(Target_N148476) end)((fun(Target_N148483) -> (erlang:get({Target_N148483, '$class'})):getOrDefault(Target_N148483, Key, 0.0) end)(erlang:get({This, eventNumbers}))).

structureNumber(This, Array, Index, Key) when (is_list(Array) orelse Array =:= undefined), (is_list(Index) orelse Index =:= undefined), (is_list(Key) orelse Key =:= undefined) ->
        Path = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([Array, "["]), (erlang:get({This, '$class'})):eventNumber(This, Index)]), "]."]), Key]),
        trunc('Double':parseDouble((fun(Target_N148695) -> (erlang:get({Target_N148695, '$class'})):getOrDefault(Target_N148695, Path, "0") end)(erlang:get({This, structureStrings})))).

% throws Exception
readText(This, Scene, Game, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        (fun(Target_N148841) -> (erlang:get({Target_N148841, '$class'})):text(Target_N148841, Expression) end)('GDInstructionOperands':new(Scene, Game)).

% throws Exception
readColor(This, Scene, Game, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        (16#ff000000 bor 'GDRichText':rgb((erlang:get({This, '$class'})):readText(This, Scene, Game, Expression))).

% throws Exception
readNumber(This, Scene, Game, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        allbinary_java:d2i((erlang:get({This, '$class'})):readDecimal(This, Scene, Game, Expression)).

% throws Exception
readDecimal(This, Scene, Game, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        (fun(Target_N149355) -> (erlang:get({Target_N149355, '$class'})):number(Target_N149355, Expression) end)('GDInstructionOperands':new(Scene, Game)).

% throws Exception
repeatExtensionCount(This, Scene, Game, Expression, Argument) when (is_list(Argument) orelse Argument =:= undefined) ->
        Operands = 'GDInstructionOperands':new(Scene, Game),
        allbinary_java:took({local, ?MODULE, 'N149510', args}, case (Argument =:= "") of true -> array:new(1, {default, undefined}); false -> array:from_list(["", allbinary_java:rc_slot((erlang:get({Operands, '$class'})):number(Operands, Argument))]) end),
        begin erlang:erase({'$out_array', 'processExtensionParams', 4, 1}), erlang:put({'$out_array_taking', 'processExtensionParams', 4, 1}, true), OutArrayCall_N149724 = (erlang:get({Expression, '$class'})):processExtensionParams(Expression, allbinary_java:handout({local, ?MODULE, 'N149510', args}), array:new(array:size(erlang:get({local, ?MODULE, 'N149510', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N149510', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N149510', args})), {default, 0.0})), erlang:erase({'$out_array_taking', 'processExtensionParams', 4, 1}), case erlang:erase({'$out_array', 'processExtensionParams', 4, 1}) of undefined -> ok; OutArray_N149741 -> allbinary_java:out_array_back({local, ?MODULE, 'N149510', args}, OutArray_N149741) end, OutArrayCall_N149724 end,
        (fun(Target_N149848) -> (erlang:get({Target_N149848, '$class'})):intValue(Target_N149848) end)(((erlang:get({Expression, '$class'})):getReturnValue(Expression))).

% throws Exception
repeatCount(This, Scene, Game, Expression) when (is_list(Expression) orelse Expression =:= undefined) ->
        trunc((fun(Target_N150031) -> (erlang:get({Target_N150031, '$class'})):number(Target_N150031, Expression) end)('GDInstructionOperands':new(Scene, Game))).

% throws Exception
sineMotion(This, Layers, Behavior, X, Y, Horizontal, Vertical, SpeedX, SpeedY, PhaseX, PhaseY, Elapsed) when (is_list(Behavior) orelse Behavior =:= undefined), is_number(X), is_number(Y), is_number(Horizontal), is_number(Vertical), is_number(SpeedX), is_number(SpeedY), is_number(PhaseX), is_number(PhaseY), is_integer(Elapsed) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N150259'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N150259'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N150259', location}]] end,
        try
        lists:foreach(fun(I) ->
            try
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case ((erlang:get({Layer, '$class'})):isDestroyed(Layer) orelse (not (erlang:get({This, '$class'})):enabled(This, Layer, Behavior))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (not (fun(Target_N150425) -> (erlang:get({Target_N150425, '$class'})):containsKey(Target_N150425, Layer) end)(erlang:get({This, 'oscillations_pGDInstructionState'}))) of
                true ->
                Initial = ((X == 0.0) andalso (Y == 0.0)),
                (fun(Target_N150533) -> (erlang:get({Target_N150533, '$class'})):put(Target_N150533, Layer, array:from_list([allbinary_java:rc_slot(case Initial of true -> (fun(Target_N150592) -> (erlang:get({Target_N150592, '$class'})):'X'(Target_N150592) end)(erlang:get({Layer, gdObject})); false -> X end), allbinary_java:rc_slot(case Initial of true -> (fun(Target_N150636) -> (erlang:get({Target_N150636, '$class'})):'Y'(Target_N150636) end)(erlang:get({Layer, gdObject})); false -> Y end), PhaseX, PhaseY])) end)(erlang:get({This, 'oscillations_pGDInstructionState'}));
                false -> ok
            end,
            allbinary_java:took({local, ?MODULE, 'N150259', location}, (fun(Target_N150710) -> (erlang:get({Target_N150710, '$class'})):get(Target_N150710, Layer) end)(erlang:get({This, 'oscillations_pGDInstructionState'}))),
            Left = case (Horizontal == 0.0) of true -> (fun(Target_N150910) -> (erlang:get({Target_N150910, '$class'})):'X'(Target_N150910) end)(erlang:get({Layer, gdObject})); false -> trunc(erlang:round((array:get(0, erlang:get({local, ?MODULE, 'N150259', location})) + (math:cos(((array:get(2, erlang:get({local, ?MODULE, 'N150259', location}))) * math:pi() / 180)) * Horizontal)))) end,
            Top = case (Vertical == 0.0) of true -> (fun(Target_N151100) -> (erlang:get({Target_N151100, '$class'})):'Y'(Target_N151100) end)(erlang:get({Layer, gdObject})); false -> trunc(erlang:round((array:get(1, erlang:get({local, ?MODULE, 'N150259', location})) + (math:sin(((array:get(3, erlang:get({local, ?MODULE, 'N150259', location}))) * math:pi() / 180)) * Vertical)))) end,
            (erlang:get({Layer, '$class'})):setPosition(Layer, Left, Top, (erlang:get({Layer, '$class'})):getZP(Layer)),
            (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
            OutWriterOld_N151222 = erlang:get({local, ?MODULE, 'N150259', location}),
            erlang:put({local, ?MODULE, 'N150259', location}, array:set(2, (((array:get(2, erlang:get({local, ?MODULE, 'N150259', location})) + ((SpeedX * float(Elapsed)) * 0.001))) rem 360.0), erlang:get({local, ?MODULE, 'N150259', location}))), allbinary_java:publish_array_update(OutWriterOld_N151222, erlang:get({local, ?MODULE, 'N150259', location}), {local, ?MODULE, 'N150259', location}),
            OutWriterOld_N151311 = erlang:get({local, ?MODULE, 'N150259', location}),
            erlang:put({local, ?MODULE, 'N150259', location}, array:set(3, (((array:get(3, erlang:get({local, ?MODULE, 'N150259', location})) + ((SpeedY * float(Elapsed)) * 0.001))) rem 360.0), erlang:get({local, ?MODULE, 'N150259', location}))), allbinary_java:publish_array_update(OutWriterOld_N151311, erlang:get({local, ?MODULE, 'N150259', location}), {local, ?MODULE, 'N150259', location})
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N150259'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
attached(This, Child, Base) ->
        (((fun(Target_N151749) -> (erlang:get({Target_N151749, '$class'})):containsKey(Target_N151749, Child) end)(erlang:get({This, 'attachments_pGDInstructionState'})) andalso (erlang:get({(fun(Target_N151790) -> (erlang:get({Target_N151790, '$class'})):get(Target_N151790, Child) end)(erlang:get({This, 'attachments_pGDInstructionState'})), base}) =:= Base)) andalso (not (erlang:get({Base, '$class'})):isDestroyed(Base))).

stick(This, Child, Base) ->
        case (Child =/= Base) of
            true ->
            (fun(Target_N152034) -> (erlang:get({Target_N152034, '$class'})):put(Target_N152034, Child, 'Attachment':new(Child, Base)) end)(erlang:get({This, 'attachments_pGDInstructionState'}));
            false -> ok
        end.

unstick(This, Child) ->
        (fun(Target_N152171) -> (erlang:get({Target_N152171, '$class'})):remove(Target_N152171, Child) end)(erlang:get({This, 'attachments_pGDInstructionState'})).

% throws Exception
updateAttachments(This) ->
        case (not (fun(Target_N152254) -> (erlang:get({Target_N152254, '$class'})):isEmpty(Target_N152254) end)(erlang:get({This, 'attachments_pGDInstructionState'}))) of
            true ->
            lists:foreach(fun(Child) ->
                Attachment = (fun(Target_N152305) -> (erlang:get({Target_N152305, '$class'})):get(Target_N152305, Child) end)(erlang:get({This, 'attachments_pGDInstructionState'})),
                case ((not (erlang:get({Child, '$class'})):isDestroyed(Child)) andalso (not (fun(Target_N152383) -> (erlang:get({Target_N152383, '$class'})):isDestroyed(Target_N152383) end)(erlang:get({Attachment, base})))) of
                    true ->
                    (erlang:get({Attachment, '$class'})):apply(Attachment, Child);
                    false -> ok
                end
            end, allbinary_java:for_each_list((fun(Target_N152450) -> (erlang:get({Target_N152450, '$class'})):keySet(Target_N152450) end)(erlang:get({This, 'attachments_pGDInstructionState'}))));
            false -> ok
        end.

registerPlacementDepth(This, AnyType, LogicalDepth, ZeroDefault) when is_integer(LogicalDepth), is_boolean(ZeroDefault) ->
        Layer = allbinary_java:handout({AnyType, gdLayerName}),
        Offset = (erlang:get({AnyType, zOrder}) - LogicalDepth),
        allbinary_java:rput({AnyType, placementDepthBase}, Offset),
        (fun(Target_N152822) -> (erlang:get({Target_N152822, '$class'})):put(Target_N152822, Layer, Offset) end)(erlang:get({This, 'depthOffsets_pGDInstructionState'})),
        Next = case ZeroDefault of true -> Offset; false -> case (erlang:get({AnyType, zOrder}) =:= 'Integer':'MAX_VALUE'()) of true -> 'Integer':'MAX_VALUE'(); false -> (erlang:get({AnyType, zOrder}) + 1) end end,
        case ((not (fun(Target_N153004) -> (erlang:get({Target_N153004, '$class'})):containsKey(Target_N153004, Layer) end)(erlang:get({This, 'creationDepths_pGDInstructionState'}))) orelse (Next > (fun(Target_N153047) -> (erlang:get({Target_N153047, '$class'})):get(Target_N153047, Layer) end)(erlang:get({This, 'creationDepths_pGDInstructionState'})))) of
            true ->
            (fun(Target_N153087) -> (erlang:get({Target_N153087, '$class'})):put(Target_N153087, Layer, Next) end)(erlang:get({This, 'creationDepths_pGDInstructionState'}));
            false -> ok
        end.

layerDepthOffset(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (fun(Target_N153224) -> (erlang:get({Target_N153224, '$class'})):getOrDefault(Target_N153224, Layer, case (Layer =:= "") of true -> 200; false -> 0 end) end)(erlang:get({This, 'depthOffsets_pGDInstructionState'})).

creationDepth(This, Layer) when (is_list(Layer) orelse Layer =:= undefined) ->
        (fun(Target_N153339) -> (erlang:get({Target_N153339, '$class'})):getOrDefault(Target_N153339, Layer, (erlang:get({This, '$class'})):layerDepthOffset(This, Layer)) end)(erlang:get({This, 'creationDepths_pGDInstructionState'})).

% throws Exception
sortByY(This, Layer) ->
        Depth = (erlang:get({erlang:get({Layer, gdObject}), placementDepthBase}) + (erlang:get({Layer, '$class'})):getYP(Layer)),
        case (Depth =/= (erlang:get({Layer, '$class'})):getZP(Layer)) of
            true ->
            allbinary_java:rput({erlang:get({Layer, gdObject}), zOrder}, Depth),
            (erlang:get({Layer, '$class'})):setPosition(Layer, (erlang:get({Layer, '$class'})):getXP(Layer), (erlang:get({Layer, '$class'})):getYP(Layer), Depth),
            (erlang:get({This, '$class'})):updateDepth(This, Layer);
            false -> ok
        end.

% throws Exception
updateDepth(This, Layer) ->
        case (not erlang:get({This, 'initialDepthChecked_pGDInstructionState'})) of
            true ->
            erlang:put({This, 'initialDepthPending_pGDInstructionState'}, true);
            false -> ok
        end,
        (fun(Target_N153852) -> (erlang:get({Target_N153852, '$class'})):update(Target_N153852, Layer) end)(erlang:get({This, layerManager})).

% throws Exception
initializeDepthOrder(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N153931'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N153931'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N153931', previous}]] end,
        try
        try
        Count = (fun(Target_N153957) -> (erlang:get({Target_N153957, '$class'})):getSize(Target_N153957) end)(erlang:get({This, layerManager})),
        case (Count =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N153931', previous}, 'Integer':'MAX_VALUE'()),
        lists:foreach(fun(I) ->
            case allbinary_java:instance_of((fun(Target_N154072) -> (erlang:get({Target_N154072, '$class'})):getLayerAt(Target_N154072, I) end)(erlang:get({This, layerManager})), 'AllBinaryLayer') of
                true ->
                Item = (fun(Target_N154137) -> (erlang:get({Target_N154137, '$class'})):getLayerAt(Target_N154137, I) end)(erlang:get({This, layerManager})),
                case ((erlang:get({Item, '$class'})):getZP(Item) > erlang:get({local, ?MODULE, 'N153931', previous})) of
                    true ->
                    (fun(Target_N154272) -> (erlang:get({Target_N154272, '$class'})):update(Target_N154272, Item) end)(erlang:get({This, layerManager}));
                    false ->
                    erlang:put({local, ?MODULE, 'N153931', previous}, (erlang:get({Item, '$class'})):getZP(Item))
                end;
                false -> ok
            end
        end, allbinary_java:seq(0, Count - 1)),
        erlang:put({This, 'initialDepthChecked_pGDInstructionState'}, true),
        erlang:put({This, 'initialDepthPending_pGDInstructionState'}, false)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N153931'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
update(This, Scene) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N154455'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N154455'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N154455', response}]] end,
        try
        case (not (fun(Target_N154470) -> (erlang:get({Target_N154470, '$class'})):isEmpty(Target_N154470) end)(erlang:get({This, shadows}))) of
            true ->
            Trails = (fun(Target_N154513) -> (erlang:get({Target_N154513, '$class'})):iterator(Target_N154513) end)((fun(Target_N154520) -> (erlang:get({Target_N154520, '$class'})):values(Target_N154520) end)(erlang:get({This, shadows}))),
            (fun Loop() -> case (erlang:get({Trails, '$class'})):hasNext(Trails) of true ->
                case (fun(Target_N154578) -> (erlang:get({Target_N154578, '$class'})):expired(Target_N154578) end)((erlang:get({Trails, '$class'})):next(Trails)) of
                    true ->
                    (erlang:get({Trails, '$class'})):remove(Trails);
                    false -> ok
                end,
                Loop();
            false -> ok end end)();
            false -> ok
        end,
        case erlang:get({This, 'initialDepthPending_pGDInstructionState'}) of
            true ->
            (erlang:get({This, '$class'})):initializeDepthOrder(This);
            false -> ok
        end,
        (erlang:get({This, '$class'})):resumeDueCalls(This),
        (fun(Target_N154707) -> (erlang:get({Target_N154707, '$class'})):update(Target_N154707, erlang:get({This, 'sceneMillis_pGDInstructionState'})) end)(erlang:get({This, tweens})),
        (erlang:get({This, '$class'})):finishDragReturns(This),
        Now = erlang:system_time(millisecond),
        lists:foreach(fun(I) ->
            case (fun(Target_N154813) -> (erlang:get({Target_N154813, '$class'})):step(Target_N154813, Now) end)((fun(Target_N154820) -> (erlang:get({Target_N154820, '$class'})):get(Target_N154820, I) end)(erlang:get({This, 'fades_pGDInstructionState'}))) of
                true ->
                (fun(Target_N154870) -> (erlang:get({Target_N154870, '$class'})):remove(Target_N154870, I) end)(erlang:get({This, 'fades_pGDInstructionState'}));
                false -> ok
            end
        end, allbinary_java:seq(((((fun(Target_N154937) -> (erlang:get({Target_N154937, '$class'})):size(Target_N154937) end)(erlang:get({This, 'fades_pGDInstructionState'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
        erlang:put({local, ?MODULE, 'N154455', response}, undefined),
        (fun Loop() -> case ((begin erlang:put({local, ?MODULE, 'N154455', response}, (fun(Target_N155232) -> (erlang:get({Target_N155232, '$class'})):poll(Target_N155232) end)(erlang:get({This, 'responses_pGDInstructionState'}))), erlang:get({local, ?MODULE, 'N154455', response}) end) =/= undefined) of true ->
            case (erlang:get({erlang:get({local, ?MODULE, 'N154455', response}), generation}) =:= erlang:get({This, 'generation_pGDInstructionState'})) of
                true ->
                (fun(Target_N155068) -> (erlang:get({Target_N155068, '$class'})):set(Target_N155068, Scene, erlang:get({erlang:get({local, ?MODULE, 'N154455', response}), destination}), erlang:get({erlang:get({local, ?MODULE, 'N154455', response}), body})) end)(erlang:get({This, variables})),
                lists:foreach(fun(Action) ->
                    (erlang:get({Action, '$class'})):process(Action)
                end, allbinary_java:for_each_list(erlang:get({erlang:get({local, ?MODULE, 'N154455', response}), continuation})));
                false -> ok
            end,
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N154455'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
channel(This, Game, Index, Action, Volume, Seconds) when is_integer(Index), (is_list(Action) orelse Action =:= undefined), is_integer(Volume), is_number(Seconds) ->
        try
        case (("FadeMusicVolume" =:= Action) orelse ("FadeSoundVolume" =:= Action)) of
            true ->
            Channels = case ("FadeSoundVolume" =:= Action) of true -> allbinary_java:handout({Game, soundChannels}); false -> allbinary_java:handout({Game, musicChannels}) end,
            case (not (erlang:get({Channels, '$class'})):containsKey(Channels, Index)) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            lists:foreach(fun(J) ->
                Current = (fun(Target_N155572) -> (erlang:get({Target_N155572, '$class'})):get(Target_N155572, J) end)(erlang:get({This, 'fades_pGDInstructionState'})),
                case ((erlang:get({Current, channels}) =:= Channels) andalso (erlang:get({Current, index}) =:= Index)) of
                    true ->
                    (fun(Target_N155692) -> (erlang:get({Target_N155692, '$class'})):remove(Target_N155692, J) end)(erlang:get({This, 'fades_pGDInstructionState'}));
                    false -> ok
                end
            end, allbinary_java:seq(((((fun(Target_N155759) -> (erlang:get({Target_N155759, '$class'})):size(Target_N155759) end)(erlang:get({This, 'fades_pGDInstructionState'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
            Fade = 'Fade':new(Channels, Index, Volume, allbinary_java:d2l(((Seconds * 1000.0)))),
            case (not (erlang:get({Fade, '$class'})):step(Fade, erlang:system_time(millisecond))) of
                true ->
                (fun(Target_N155965) -> (erlang:get({Target_N155965, '$class'})):add(Target_N155965, Fade) end)(erlang:get({This, 'fades_pGDInstructionState'}));
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Music = (("PauseMusicChannel" =:= Action) orelse ("ResumeMusicChannel" =:= Action)),
        Sound = (fun(Target_N156104) -> (erlang:get({Target_N156104, '$class'})):get(Target_N156104, Index) end)((case Music of true -> allbinary_java:handout({Game, musicChannels}); false -> allbinary_java:handout({Game, soundChannels}) end)),
        case (Sound =:= undefined) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (("PauseSoundCanal" =:= Action) orelse ("PauseMusicChannel" =:= Action)) of
            true ->
            case (not erlang:get({Sound, paused})) of
                true ->
                (fun(Target_N156568) -> (erlang:get({Target_N156568, '$class'})):stop(Target_N156568) end)(erlang:get({Sound, player})),
                erlang:put({Sound, paused}, true);
                false -> ok
            end;
            false ->
            case erlang:get({Sound, paused}) of
            true ->
            PausedAt = (fun(Target_N156321) -> (erlang:get({Target_N156321, '$class'})):getMediaTime(Target_N156321) end)(erlang:get({Sound, player})),
            case (PausedAt > 0) of
                true ->
                (fun(Target_N156420) -> (erlang:get({Target_N156420, '$class'})):setMediaTime(Target_N156420, PausedAt) end)(erlang:get({Sound, player})),
                (fun(Target_N156463) -> (erlang:get({Target_N156463, '$class'})):start(Target_N156463) end)((fun(Target_N156470) -> (erlang:get({Target_N156470, '$class'})):getPlayerP(Target_N156470) end)(erlang:get({Sound, player})));
                false ->
                (fun(Target_N156385) -> (erlang:get({Target_N156385, '$class'})):start(Target_N156385) end)(erlang:get({Sound, player}))
            end,
            erlang:put({Sound, paused}, false);
            false -> ok
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

effects(This, Layer) ->
        case (not (fun(Target_N156775) -> (erlang:get({Target_N156775, '$class'})):containsKey(Target_N156775, Layer) end)(erlang:get({This, effects}))) of
            true ->
            (fun(Target_N156814) -> (erlang:get({Target_N156814, '$class'})):put(Target_N156814, Layer, 'HashMap':new()) end)(erlang:get({This, effects}));
            false -> ok
        end,
        (fun(Target_N156882) -> (erlang:get({Target_N156882, '$class'})):get(Target_N156882, Layer) end)(erlang:get({This, effects})).

% throws Exception
deleteStorage(This, Name, Client) when (is_list(Name) orelse Name =:= undefined) ->
        StorageFile = 'JSONPersistance':new(Name),
        (erlang:get({StorageFile, '$class'})):loadAll(StorageFile, Client),
        (erlang:get({StorageFile, '$class'})):deleteAll(StorageFile, Client),
        (erlang:get({This, '$class'})):unloadStorage(This, Name).

unloadStorage(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N157214) -> (erlang:get({Target_N157214, '$class'})):remove(Target_N157214, Name) end)(erlang:get({This, 'storage_pGDInstructionState'})).

% throws Exception
storeValue(This, Name, Record, Path, Value, Client) when (is_list(Name) orelse Name =:= undefined), (is_list(Path) orelse Path =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N157282'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N157282'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N157282', parent}, {local, ?MODULE, 'N157282', 'begin'}, {local, ?MODULE, 'N157282', slash}, {local, ?MODULE, 'N157282', key}, {local, ?MODULE, 'N157282', key}]] end,
        try
        erlang:put({local, ?MODULE, 'N157282', parent}, Record),
        erlang:put({local, ?MODULE, 'N157282', 'begin'}, 0),
        erlang:put({local, ?MODULE, 'N157282', slash}, allbinary_java:index_of(Path, $/)),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N157282', slash}) >= 0) of true ->
            erlang:put({local, ?MODULE, 'N157282', key}, string:slice(Path, erlang:get({local, ?MODULE, 'N157282', 'begin'}), (erlang:get({local, ?MODULE, 'N157282', slash})) - (erlang:get({local, ?MODULE, 'N157282', 'begin'})))),
            case (not (fun(Target_N157482) -> (erlang:get({Target_N157482, '$class'})):has(Target_N157482, erlang:get({local, ?MODULE, 'N157282', key})) end)(erlang:get({local, ?MODULE, 'N157282', parent}))) of
                true ->
                (fun(Target_N157518) -> (erlang:get({Target_N157518, '$class'})):put(Target_N157518, erlang:get({local, ?MODULE, 'N157282', key}), 'JSONObject':new()) end)(erlang:get({local, ?MODULE, 'N157282', parent}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N157282', parent}, (fun(Target_N157576) -> (erlang:get({Target_N157576, '$class'})):getJSONObject(Target_N157576, erlang:get({local, ?MODULE, 'N157282', key})) end)(erlang:get({local, ?MODULE, 'N157282', parent}))),
            erlang:put({local, ?MODULE, 'N157282', 'begin'}, (((erlang:get({local, ?MODULE, 'N157282', slash}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({local, ?MODULE, 'N157282', slash}, allbinary_java:index_of(Path, $/, erlang:get({local, ?MODULE, 'N157282', 'begin'}))),
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N157282', key}, string:slice(Path, erlang:get({local, ?MODULE, 'N157282', 'begin'}))),
        case ((fun(Target_N157775) -> (erlang:get({Target_N157775, '$class'})):has(Target_N157775, erlang:get({local, ?MODULE, 'N157282', key})) end)(erlang:get({local, ?MODULE, 'N157282', parent})) andalso (not allbinary_java:instance_of((fun(Target_N157812) -> (erlang:get({Target_N157812, '$class'})):get(Target_N157812, erlang:get({local, ?MODULE, 'N157282', key})) end)(erlang:get({local, ?MODULE, 'N157282', parent})), 'JSONObject'))) of
            true ->
            (fun(Target_N158006) -> (erlang:get({Target_N158006, '$class'})):put(Target_N158006, erlang:get({local, ?MODULE, 'N157282', key}), Value) end)(erlang:get({local, ?MODULE, 'N157282', parent}));
            false ->
            case (not (fun(Target_N157863) -> (erlang:get({Target_N157863, '$class'})):has(Target_N157863, erlang:get({local, ?MODULE, 'N157282', key})) end)(erlang:get({local, ?MODULE, 'N157282', parent}))) of
                true ->
                (fun(Target_N157899) -> (erlang:get({Target_N157899, '$class'})):put(Target_N157899, erlang:get({local, ?MODULE, 'N157282', key}), 'JSONObject':new()) end)(erlang:get({local, ?MODULE, 'N157282', parent}));
                false -> ok
            end,
            (fun(Target_N157945) -> (erlang:get({Target_N157945, '$class'})):put(Target_N157945, "value", Value) end)((fun(Target_N157952) -> (erlang:get({Target_N157952, '$class'})):getJSONObject(Target_N157952, erlang:get({local, ?MODULE, 'N157282', key})) end)(erlang:get({local, ?MODULE, 'N157282', parent})))
        end,
        (fun(Target_N158052) -> (erlang:get({Target_N158052, '$class'})):save(Target_N158052, Client, (erlang:get({Record, '$class'})):toString(Record)) end)('JSONPersistance':new(Name)),
        (erlang:get({This, '$class'})):refreshStorage(This, Name, Record)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N157282'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

refreshStorage(This, Name, Record) when (is_list(Name) orelse Name =:= undefined) ->
        case (fun(Target_N158300) -> (erlang:get({Target_N158300, '$class'})):containsKey(Target_N158300, Name) end)(erlang:get({This, 'storage_pGDInstructionState'})) of
            true ->
            (fun(Target_N158338) -> (erlang:get({Target_N158338, '$class'})):put(Target_N158338, Name, Record) end)(erlang:get({This, 'storage_pGDInstructionState'}));
            false -> ok
        end.

% throws Exception
load(This, Name, Client, Cache) when (is_list(Name) orelse Name =:= undefined), is_boolean(Cache) ->
        try
        case ((not Cache) andalso (fun(Target_N158476) -> (erlang:get({Target_N158476, '$class'})):containsKey(Target_N158476, Name) end)(erlang:get({This, 'storage_pGDInstructionState'}))) of
            true ->
            throw({'$return', (fun(Target_N158515) -> (erlang:get({Target_N158515, '$class'})):get(Target_N158515, Name) end)(erlang:get({This, 'storage_pGDInstructionState'}))});
            false -> ok
        end,
        Persistence = 'JSONPersistance':new(Name),
        (erlang:get({Persistence, '$class'})):loadAll(Persistence, Client),
        Json = (erlang:get({Persistence, '$class'})):getJSONAsString(Persistence),
        Result = case (Json =:= "") of true -> 'JSONObject':new(); false -> (fun(Target_N158727) -> (erlang:get({Target_N158727, '$class'})):nextValue(Target_N158727) end)('JSONTokener':new(Json)) end,
        case Cache of
            true ->
            (fun(Target_N158815) -> (erlang:get({Target_N158815, '$class'})):put(Target_N158815, Name, Result) end)(erlang:get({This, 'storage_pGDInstructionState'}));
            false -> ok
        end,
        Result
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

request(This, Url, Body, Method, ContentType, Result, Error, Continuation) when (is_list(Url) orelse Url =:= undefined), (is_list(Body) orelse Body =:= undefined), (is_list(Method) orelse Method =:= undefined), (is_list(ContentType) orelse ContentType =:= undefined), (is_list(Result) orelse Result =:= undefined), (is_list(Error) orelse Error =:= undefined), (is_tuple(Continuation) orelse Continuation =:= undefined) ->
        Token = erlang:get({This, 'generation_pGDInstructionState'}),
        Worker = 'Thread':new('GDInstructionState_Anon_request_1':new(Url, Method, ContentType, Body, Token, Result, Continuation, Error, This), "GD request"),
        (erlang:get({Worker, '$class'})):setDaemon(Worker, true),
        (erlang:get({Worker, '$class'})):start(Worker).

