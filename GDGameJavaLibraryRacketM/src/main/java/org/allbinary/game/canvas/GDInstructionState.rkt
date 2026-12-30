#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../java/io/InputStream.rkt"
  "../../../../java/io/OutputStream.rkt"
  "../../../../java/net/HttpURLConnection.rkt"
  "../../../../java/net/URL.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/ArrayDeque.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/Iterator.rkt"
  "../../../../java/util/HashSet.rkt"
  "../../../../java/util/Random.rkt"
  "../../../../java/util/WeakHashMap.rkt"
  "../../../../java/util/concurrent/ConcurrentLinkedQueue.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Long.rkt"
  "../../../../java/lang/Character.rkt"
  "../../../../java/lang/Double.rkt"
  "../../../../java/lang/Boolean.rkt"
  "../../../../java/lang/Thread.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_UP Canvas.jstatic_DOWN Canvas.jstatic_LEFT Canvas.jstatic_RIGHT Canvas.jstatic_KEY_NUM0)])
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/JSONPersistance.rkt" (JSONPersistance.jnew_1)])
(lazy-require ["../../../../org/allbinary/game/layer/GDGameLayer.rkt" (GDGameLayer.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/layer/GDStrokeSurface.rkt" (GDStrokeSurface.jnew_2 GDStrokeSurface.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/layer/GDLightMap.rkt" (GDLightMap.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/layer/GDRichText.rkt" (GDRichText.jm_rgb_1)])
(lazy-require ["../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/layer/GDViewControl.rkt" (GDViewControl.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/GDWorldImage.rkt" (GDWorldImage.jnew_1)])
(lazy-require ["../../../../org/allbinary/game/layer/GDButtonEffect.rkt" (GDButtonEffect.jnew_4 GDButtonEffect.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/layer/GDBitmapText.rkt" (GDBitmapText.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/layout/GDPointer.rkt" (GDPointer.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/GPoint.rkt" (GPoint.jnew_3)])
(lazy-require ["../../../../org/allbinary/math/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jm_getNullInstance_0)])
(lazy-require ["../../../../org/json/me/JSONObject.rkt" (JSONObject.jnew_0 JSONObject.jclassValue)])
(lazy-require ["../../../../org/json/me/JSONTokener.rkt" (JSONTokener.jnew_1)])
(lazy-require ["./GDDialogueTree.rkt" (GDDialogueTree.jnew_0)])
(lazy-require ["./GDInstructionVariables.rkt" (GDInstructionVariables.jnew_0)])
(lazy-require ["./GDQuestUI.rkt" (GDQuestUI.jnew_0)])
(lazy-require ["./GDVoiceRecognition.rkt" (GDVoiceRecognition.jnew_0)])
(lazy-require ["./GDCurvePath.rkt" (GDCurvePath.jnew_0)])
(lazy-require ["./GDPanelControls.rkt" (GDPanelControls.jnew_0)])
(lazy-require ["./GDEventForces.rkt" (GDEventForces.jnew_0)])
(lazy-require ["./GDSettingsDialog.rkt" (GDSettingsDialog_Values.jnew_0)])
(lazy-require ["./GDObjectSpawner.rkt" (GDObjectSpawner.jnew_0)])
(lazy-require ["./GDNoise2D.rkt" (GDNoise2D.jnew_0)])
(lazy-require ["./GDFieldPath.rkt" (GDFieldPath.jnew_3)])
(lazy-require ["./GDRelativePointer.rkt" (GDRelativePointer.jnew_0)])
(lazy-require ["./GDSceneSave.rkt" (GDSceneSave.jnew_0)])
(lazy-require ["./GDFlock.rkt" (GDFlock.jnew_0)])
(lazy-require ["./GDDeviceVibration.rkt" (GDDeviceVibration.jnew_0)])
(lazy-require ["./GDPositionTweens.rkt" (GDPositionTweens.jnew_0)])
(lazy-require ["./GDTopDownMotion.rkt" (GDTopDownMotion.jnew_0)])
(lazy-require ["./GDRoomCamera.rkt" (GDRoomCamera.jnew_0)])
(lazy-require ["./GDRtsSelection.rkt" (GDRtsSelection.jnew_0)])
(lazy-require ["./GDPathMotion.rkt" (GDPathMotion.jnew_0)])
(lazy-require ["./GDFlash.rkt" (GDFlash.jnew_2)])
(lazy-require ["./GDPlatformMotion.rkt" (GDPlatformMotion.jnew_0)])
(lazy-require ["./GDHedgehogMotion.rkt" (GDHedgehogMotion.jnew_0)])
(lazy-require ["./GDPhysicsWorld.rkt" (GDPhysicsWorld.jnew_0)])
(lazy-require ["./GDJointConnector.rkt" (GDJointConnector.jnew_0)])
(lazy-require ["./GDInstruction.rkt" (GDInstruction.jm_tintColor_1 GDInstruction.jm_clamp_4)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(lazy-require ["./GDInstanceSelection.rkt" (GDInstanceSelection.jnew_0)])
(lazy-require ["./GDInstructionOperands.rkt" (GDInstructionOperands.jnew_2)])
(provide (all-defined-out))

; Mutable state shared by the instruction nodes of one scene. 
(define GDInstructionState%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState")
    (field [f_dialogue JR.null])
    (field [f_layerManager JR.null])
    (field [f_variables JR.null])
    (field [f_quests JR.null])
    (field [f_layerTimeScale JR.null])
    (field [f_cameraZooms JR.null])
    (field [f_dungeonLayers JR.null])
    (field [f_cameraAngles JR.null])
    (field [f_cameraX JR.null])
    (field [f_cameraY JR.null])
    (field [f_originalColors JR.null])
    (field [f_effects JR.null])
    (field [f_storage JR.null])
    (field [f_down JR.null])
    (field [f_pressed JR.null])
    (field [f_released JR.null])
    (field [f_releasedControllers JR.null])
    (field [f_voiceRecognition JR.null])
    (field [f_controllerPresses JR.null])
    (field [f_controllerReleases JR.null])
    (field [f_heldButtons JR.null])
    (field [f_controllerDown JR.null])
    (field [f_sceneStarted #f])
    (field [f_fades JR.null])
    (field [f_responses JR.null])
    (field [f_heldEvents JR.null])
    (field [f_opened #f])
    (field [f_resumed #f])
    (field [f_touchStarted #f])
    (field [f_attracted JR.null])
    (field [f_curves JR.null])
    (field [f_swipe JR.null])
    (field [f_objectSwipe JR.null])
    (field [f_touchStarts JR.null])
    (field [f_touchEnds JR.null])
    (field [f_layerListMap JR.null])
    (field [f_touchPoints JR.null])
    (field [f_structureStrings JR.null])
    (field [f_clickedObject JR.null])
    (field [f_pressedPoints JR.null])
    (field [f_clickStarts JR.null])
    (field [f_clickEnds JR.null])
    (field [f_layersVisible JR.null])
    (field [f_disabledBehaviors JR.null])
    (field [f_bombCandidates JR.null])
    (field [f_stacks JR.null])
    (field [f_flipNames JR.null])
    (field [f_spritePoints JR.null])
    (field [f_reflections JR.null])
    (field [f_pressedButton 0])
    (field [f_pressNumber 0])
    (field [f_randomIndex 0])
    (field [f_selectorStart 0])
    (field [f_switches JR.null])
    (field [f_previousSwitches JR.null])
    (field [f_selectedTool JR.null])
    (field [f_shadows JR.null])
    (field [f_panelControls JR.null])
    (field [f_eventForces JR.null])
    (field [f_joystickPads JR.null])
    (field [f_stickAngles JR.null])
    (field [f_touchSticks JR.null])
    (field [f_idlePoint JR.null])
    (field [f_dialogs JR.null])
    (field [f_titleClicks JR.null])
    (field [f_orbits JR.null])
    (field [f_sceneFractions JR.null])
    (field [f_eventNumbers JR.null])
    (field [f_groupCamera #f])
    (field [f_drags JR.null])
    (field [f_dropped JR.null])
    (field [f_dragOrigins JR.null])
    (field [f_dragReturns JR.null])
    (field [f_cancelledDrags JR.null])
    (field [f_spawners JR.null])
    (field [f_linkMotion JR.null])
    (field [f_sliderValues JR.null])
    (field [f_sliderMaximum JR.null])
    (field [f_viewControls JR.null])
    (field [f_controlPointers JR.null])
    (field [f_sampledX 0])
    (field [f_sampledY 0])
    (field [f_sampledColor 0])
    (field [f_sampled #f])
    (field [f_strokeLayers JR.null])
    (field [f_strokeBackground 0])
    (field [f_displayImageUnavailable #f])
    (field [f_noise JR.null])
    (field [f_fieldPaths JR.null])
    (field [f_noiseFrequencies JR.null])
    (field [f_noiseOctaves JR.null])
    (field [f_noisePersistence JR.null])
    (field [f_noiseLacunarity JR.null])
    (field [f_rayX 0.0])
    (field [f_rayY 0.0])
    (field [f_rayZ 0.0])
    (field [f_rayDX 0.0])
    (field [f_rayDY 0.0])
    (field [f_rayDZ 0.0])
    (field [f_intersectionX 0.0])
    (field [f_intersectionY 0.0])
    (field [f_hasViewRay #f])
    (field [f_cameraPitch 0.0])
    (field [f_cameraYaw 0.0])
    (field [f_relativePointer JR.null])
    (field [f_timeScale 0.0])
    (field [f_dialogueDelta 0.0])
    (field [f_orientationListening #f])
    (field [f_orientationAvailable #f])
    (field [f_orientationFromDevice #f])
    (field [f_alpha 0.0])
    (field [f_beta 0.0])
    (field [f_gamma 0.0])
    (field [f_saves JR.null])
    (field [f_flock JR.null])
    (field [f_vibration JR.null])
    (field [f_sceneMillis 0])
    (field [f_objectTimers JR.null])
    (field [f_tweens JR.null])
    (field [f_cursorSampleFrame 0])
    (field [f_lastCursorMotion 0])
    (field [f_cursorX 0])
    (field [f_cursorY 0])
    (field [f_movedCursor #f])
    (field [f_deferred JR.null])
    (field [f_timerStarts JR.null])
    (field [f_pausedTimers JR.null])
    (field [f_sceneRemainder 0.0])
    (field [f_layerRemainders JR.null])
    (field [f_layerDeltas JR.null])
    (field [f_frameTimes JR.null])
    (field [f_framesPerSecond 0.0])
    (field [f_frameIndex 0])
    (field [f_generation 0])
    (field [f_lights JR.null])
    (field [f_topDown JR.null])
    (field [f_roomCamera JR.null])
    (field [f_unitSelection JR.null])
    (field [f_sliderNumbers JR.null])
    (field [f_paths JR.null])
    (field [f_navigation JR.null])
    (field [f_flashes JR.null])
    (field [f_platforms JR.null])
    (field [f_hedgehog JR.null])
    (field [f_worlds JR.null])
    (field [f_jointConnectors JR.null])
    (field [f_externalX 0])
    (field [f_externalY 0])
    (field [f_worldImages JR.null])
    (field [f_followedViews JR.null])
    (field [f_followLimits JR.null])
    (field [f_lastPressedCode 0])
    (field [f_keySeen #f])
    (field [f_polledLetters 0])
    (field [f_controllerNames JR.null])
    (field [f_controllerButtons JR.null])
    (field [f_lastButtonIds JR.null])
    (field [f_stickPositions JR.null])
    (field [f_pollsSpace #f])
    (field [f_pollsControl #f])
    (field [f_releasedGroups JR.null])
    (field [f_linkedPresses JR.null])
    (field [f_nearestByNode JR.null])
    (field [f_instanceRandom JR.null])
    (field [f_instancePicks JR.null])
    (field [f_oscillations JR.null])
    (field [f_attachments JR.null])
    (field [f_depthOffsets JR.null])
    (field [f_creationDepths JR.null])
    (field [f_initialDepthPending #f])
    (field [f_initialDepthChecked #f])
    (define/public (jm_cameraZoom_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cameraZooms this) jm_getOrDefault_2 _layer 1.0)))))
    (define/public (jm_setCameraZoom_2 _layer _zoom)
    (let ()
      (let/ec jreturn
        (when (and (> _zoom 0.0) (Double.jm_isFinite_1 _zoom))
            (begin
            (JR.send (JR.get-field f_cameraZooms this) jm_put_2 _layer _zoom)
            (when (JR.send (JR.get-field f_dungeonLayers this) jm_contains_1 _layer)
                (begin
                (JR.send this jm_projectView_3 _layer (JR.send this jm_cameraLeft_1 _layer) (JR.send this jm_cameraTop_1 _layer)))))))))
    (define/public (jm_copyCameraAngle_2 _source _destination)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_cameraAngles this) jm_put_2 _destination (JR.send (JR.get-field f_cameraAngles this) jm_getOrDefault_2 _source 0.0)))))
    (define/public (jm_cameraLeft_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cameraX this) jm_getOrDefault_2 _layer 0)))))
    (define/public (jm_cameraTop_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cameraY this) jm_getOrDefault_2 _layer 0)))))
    (define/public (jm_installVoiceRecognition_1 _service)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_voiceRecognition this _service))))
    (define/public (jm_firstMatch_2 _event _active)
    (let ()
      (let/ec jreturn
        (when _active
            (begin
            (jreturn (JR.send (JR.get-field f_heldEvents this) jm_add_1 _event))))
        (JR.send (JR.get-field f_heldEvents this) jm_remove_1 _event)
        (jreturn #f))))
    (define/public (jm_booleanArgument_3 _values _numbers _index)
    (let ([_value JR.null])
      (let/ec jreturn
        (when (and (and (not (JR.null? _values)) (< _index (JR.length _values))) (not (JR.null? (vector-ref _values _index))))
            (begin
            (set! _value (JR.toString (vector-ref _values _index)))
            (jreturn (or (or (Boolean.jm_parseBoolean_1 _value) (equal? "1" _value)) (JR.equalsIgnoreCase "yes" _value)))))
        (jreturn (and (and (not (JR.null? _numbers)) (< _index (JR.length _numbers))) (not (= (vector-ref _numbers _index) 0)))))))
    (define/public (jm_swipePoint_1 _expression)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.send (JR.get-field f_objectSwipe this) jm_measure_1 _expression))))))
    (define/public (jm_layerVisible_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_layersVisible this) jm_getOrDefault_2 _name #t)))))
    (define/public (jm_setLayerVisible_2 _name _visible)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_layersVisible this) jm_put_2 _name _visible))))
    (define/public (jm_initiallyHidden_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_layersVisible this) jm_putIfAbsent_2 _name #f))))
    (define/public (jm_inside_2 _layer _point)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_inside_3 _layer (JR.send this jm_groupCoordinate_3 _layer (JR.send _point jm_getX_0) #t) (JR.send this jm_groupCoordinate_3 _layer (JR.send _point jm_getY_0) #f))))))
    (define/public (jm_inside_3 _layer _x _y)
    (let ()
      (let/ec jreturn
        (when (not (JR.send this jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))))
            (begin
            (jreturn #f)))
        (when (JR.send _layer jm_hasPathOrigin_0)
            (begin
            (jreturn (JR.send _layer jm_pathContains_2 _x _y))))
        (jreturn (JR.send (RectangleCollisionUtil.jm_getInstance_0) jm_isInside_6 (JR.send _layer jm_getXP_0) (JR.send _layer jm_hitTop_0) (JR.send _layer jm_getX2_0) (JR.send _layer jm_hitBottom_0) (JR.send _layer jm_sliderCoordinate_3 _x _y #t) (JR.send _layer jm_sliderCoordinate_3 _x _y #f))))))
    (define/public (jm_enableBehavior_3 _layer _behavior _enabled)
    (let ()
      (let/ec jreturn
        (if _enabled
            (begin
            (when (JR.send (JR.get-field f_disabledBehaviors this) jm_containsKey_1 _layer)
                (begin
                (JR.send (JR.send (JR.get-field f_disabledBehaviors this) jm_get_1 _layer) jm_remove_1 _behavior))))
            (begin
            (when (not (JR.send (JR.get-field f_disabledBehaviors this) jm_containsKey_1 _layer))
                (begin
                (JR.send (JR.get-field f_disabledBehaviors this) jm_put_2 _layer (HashSet.jnew_0))))
            (JR.send (JR.send (JR.get-field f_disabledBehaviors this) jm_get_1 _layer) jm_add_1 _behavior))))))
    (define/public (jm_initializeBombPlayer_6 _layer _behavior _id _capacity _range _bombKey)
    (let ([_prefix JR.null])
      (let/ec jreturn
        (set! _prefix (JR.concat (JR.concat "__behavior." _behavior) "."))
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.concat _prefix "Id") _id)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.concat _prefix "InitialBombCapacity") _capacity)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.concat _prefix "InitialBombRange") _range)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.concat _prefix "BombCapacity") _capacity)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.concat _prefix "BombRange") _range)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.concat _prefix "IsDead") #f)
        (when (not (= (string-length _bombKey) 0))
            (begin
            (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) "Keys.Bomb" _bombKey))))))
    (define/public (jm_enabled_2 _layer _behavior)
    (let ()
      (let/ec jreturn
        (jreturn (or (not (JR.send (JR.get-field f_disabledBehaviors this) jm_containsKey_1 _layer)) (not (JR.send (JR.send (JR.get-field f_disabledBehaviors this) jm_get_1 _layer) jm_contains_1 _behavior)))))))
    (define/public (jm_stack_1 _owner)
    (let ([_stack JR.null][_i JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_stacks this) jm_containsKey_1 _owner))
            (begin
            (JR.send (JR.get-field f_stacks this) jm_put_2 _owner (ArrayList.jnew_0))))
        (set! _stack (JR.send (JR.get-field f_stacks this) jm_get_1 _owner))
        (begin
            (set! _i (JR.i32 (- (JR.send _stack jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _i 0)
                (let/ec jcontinue
            (when (JR.send (JR.send _stack jm_get_1 _i) jm_isDestroyed_0)
                (begin
                (JR.send _stack jm_remove_1 _i))))
                (set! _i (JR.i32 (- _i 1))) (jloop)))))
        (jreturn _stack))))
    (define/public (jm_configureFlip_3 _layer _front _back)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_flipNames this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_flipNames this) jm_put_2 _layer (vector _front _back)))))))
    (define/public (jm_flipped_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_flipNames this) jm_containsKey_1 _layer) (JR.equals (vector-ref (JR.send (JR.get-field f_flipNames this) jm_get_1 _layer) 1) (JR.send (JR.get-field f_gdObject _layer) jm_getAnimationFromIndex_1 (JR.get-field f_animation (JR.get-field f_gdObject _layer)))))))))
    (define/public (jm_flip_2 _layer _back)
    (let ([_name JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_flipNames this) jm_containsKey_1 _layer)
            (begin
            (set! _name (vector-ref (JR.send (JR.get-field f_flipNames this) jm_get_1 _layer) (if _back 1 0)))
            (when (JR.send (JR.get-field f_gdObject _layer) jm_setAnimation_1 (JR.send (JR.get-field f_gdObject _layer) jm_getAnimation_1 _name))
                (begin
                (JR.send _layer jm_resetAnimation_0))))))))
    (define/public (jm_needsSpritePoints_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_spritePoints this) jm_isEmpty_0)))))
    (define/public (jm_registerPoint_5 _name _animation _point _x _y)
    (let ()
      (let/ec jreturn
        (JR.send this jm_registerPoint_7 _name _animation _point _x _y 0 0))))
    (define/public (jm_registerPoint_7 _name _animation _point _x _y _originX _originY)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_spritePoints this) jm_put_2 (JR.concat (JR.concat (JR.concat (JR.concat _name "/") (JR.str _animation)) "/") _point) (JR.typedArray #\I (vector _x _y _originX _originY))))))
    (define/public (jm_hasOffsetOrigin_2 _anyType _point)
    (let ([_xy JR.null])
      (let/ec jreturn
        (set! _xy (JR.send (JR.get-field f_spritePoints this) jm_get_1 (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (JR.get-field f_name _anyType)) "/") (JR.str (JR.get-field f_animation _anyType))) "/") _point)))
        (jreturn (and (not (JR.null? _xy)) (or (not (= (vector-ref _xy 2) 0)) (not (= (vector-ref _xy 3) 0))))))))
    (define/public (jm_spriteWorldPoint_3 _anyType _point _horizontal)
    (let ([_xy JR.null][_base JR.null][_x JR.null][_y JR.null][_angle JR.null][_offset JR.null])
      (let/ec jreturn
        (set! _xy (JR.send (JR.get-field f_spritePoints this) jm_get_1 (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (JR.get-field f_name _anyType)) "/") (JR.str (JR.get-field f_animation _anyType))) "/") _point)))
        (set! _base (if _horizontal (JR.send _anyType jm_X_0) (JR.send _anyType jm_Y_0)))
        (when (JR.null? _xy)
            (begin
            (jreturn _base)))
        (set! _x (JR.f32 (* (JR.f32 (JR.i32 (- (vector-ref _xy 0) (vector-ref _xy 2)))) (JR.get-field f_scaleX _anyType))))
        (set! _y (JR.f32 (* (JR.f32 (JR.i32 (- (vector-ref _xy 1) (vector-ref _xy 3)))) (JR.get-field f_scaleY _anyType))))
        (set! _angle (toRadians (JR.send _anyType jm_Angle_0)))
        (set! _offset (if _horizontal (- (* _x (cos _angle)) (* _y (sin _angle))) (+ (* _x (sin _angle)) (* _y (cos _angle)))))
        (jreturn (JR.i32 (+ _base (JR.castIntegral 'INT (JR.round JR.d2l _offset))))))))
    (define/public (jm_pointOffset_4 _layer _point _axis _fallback)
    (let ([_key JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_spritePoints this) jm_isEmpty_0)
            (begin
            (jreturn _fallback)))
        (set! _key (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (JR.get-field f_name (JR.get-field f_gdObject _layer))) "/") (JR.str (JR.get-field f_animation (JR.get-field f_gdObject _layer)))) "/") _point))
        (jreturn (if (JR.send (JR.get-field f_spritePoints this) jm_containsKey_1 _key) (vector-ref (JR.send (JR.get-field f_spritePoints this) jm_get_1 _key) _axis) _fallback)))))
    (define/public (jm_pointerDown_1 _name)
    (let ([_code JR.null])
      (let/ec jreturn
        (set! _code (if (JR.equalsIgnoreCase "Right" _name) 3 (if (JR.equalsIgnoreCase "Middle" _name) 2 1)))
        (jreturn (and (JR.send this jm_pointerDown_0) (= (JR.get-field f_pressedButton this) _code))))))
    (define/public (jm_pressNumber_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pressNumber this)))))
    (define/public (jm_touchBeganOnSide_2 _left _width)
    (let ([_id JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_touchStarts this) (lambda (_id)
                (let/ec jcontinue
            (when (and (JR.send (JR.get-field f_pressedPoints this) jm_containsKey_1 _id) (eq? (< (JR.send (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _id) jm_getX_0) (JR.idiv _width 2)) _left))
                (begin
                (jreturn #t)))))))
        (jreturn #f))))
    (define/public (jm_pointerDown_0)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.send (JR.get-field f_pressedPoints this) jm_isEmpty_0))))))
    (define/public (jm_randomIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_randomIndex this)))))
    (define/public (jm_chooseRandom_2 _layers _visibility)
    (let ([_count JR.null][_layer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _count 0)
        (JR.set-field! f_randomIndex this 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _index))
            (when (or (JR.send _layer jm_isDestroyed_0) (and (not (= _visibility 0)) (not (eq? (> _visibility 0) (JR.send _layer jm_isVisible_0)))))
                (begin
                (jcontinue (void))))
            (set! _count (JR.i32 (+ _count 1)))
            (when (< (* (random) (JR.toDouble _count)) 1.0)
                (begin
                (JR.set-field! f_randomIndex this _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (> _count 0)))))
    (define/public (jm_pressedCenter_3 _objects _horizontal _fallback)
    (let ([_layer JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _objects jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _objects jm_get_1 _index))
            (when (JR.send this jm_pressing_1 _layer)
                (begin
                (jreturn (if _horizontal (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _fallback))))
    (define/public (jm_startingSelectors_0)
    (let ()
      (let/ec jreturn
        (jreturn (and (>= (JR.get-field f_selectorStart this) 0) (= (JR.get-field f_selectorStart this) (JR.get-field f_frameIndex this)))))))
    (define/public (jm_updateSelector_1 _layer)
    (let ([_point JR.null][_index JR.null])
      (let/ec jreturn
        (when (< (JR.get-field f_selectorStart this) 0)
            (begin
            (JR.set-field! f_selectorStart this (JR.get-field f_frameIndex this))))
        (JR.set-field! f_chosen (JR.get-field f_selector _layer) 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_clickEnds this) jm_size_0))
                (let/ec jcontinue
            (set! _point (JR.send (JR.get-field f_clickEnds this) jm_get_1 _index))
            (when (and (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_clickStarts this) jm_get_1 _index)) (JR.send this jm_inside_2 _layer _point))
                (begin
                (JR.send (JR.get-field f_selector _layer) jm_click_2 (JR.i32 (- (JR.send _point jm_getX_0) (JR.send _layer jm_getXP_0))) (JR.i32 (- (JR.send _point jm_getY_0) (JR.send _layer jm_getYP_0)))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_pressingAny_1 _objects)
    (let ([_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _objects jm_size_0))
                (let/ec jcontinue
            (when (JR.send this jm_pressing_1 (JR.send _objects jm_get_1 _i))
                (begin
                (jreturn #t))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_hasPointerInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (or (not (JR.send (JR.get-field f_pressedPoints this) jm_isEmpty_0)) (not (JR.send (JR.get-field f_clickEnds this) jm_isEmpty_0)))))))
    (define/public (jm_updateSwitch_2 _layer _initial)
    (let ([_value JR.null])
      (let/ec jreturn
        (set! _value (JR.send (JR.get-field f_switches this) jm_getOrDefault_2 _layer _initial))
        (JR.send (JR.get-field f_previousSwitches this) jm_put_2 _layer _value)
        (when (not (JR.send (JR.get-field f_switches this) jm_containsKey_1 _layer))
            (begin
            (JR.send this jm_setSwitch_2 _layer _value)))
        (when (JR.send this jm_clicked_1 _layer)
            (begin
            (JR.send this jm_setSwitch_2 _layer (not _value)))))))
    (define/public (jm_setSwitch_2 _layer _checked)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_switches this) jm_put_2 _layer _checked)
        (when (JR.send (JR.get-field f_gdObject _layer) jm_setAnimation_1 (JR.send (JR.get-field f_gdObject _layer) jm_getAnimationFromIndex_1 (if _checked 1 0)))
            (begin
            (JR.send _layer jm_resetAnimation_0))))))
    (define/public (jm_checked_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_switches this) jm_getOrDefault_2 _layer #f)))))
    (define/public (jm_justSwitched_2 _layer _value)
    (let ()
      (let/ec jreturn
        (jreturn (and (eq? (JR.send this jm_checked_1 _layer) _value) (not (eq? (JR.send (JR.get-field f_previousSwitches this) jm_getOrDefault_2 _layer #f) _value)))))))
    (define/public (jm_registerTouchStick_3 _player _identifier _layers)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_touchSticks this) jm_put_2 (JR.concat (JR.concat (JR.str _player) ":") _identifier) _layers))))
    (define/public (jm_touchStick_3 _player _identifier _angle)
    (let ([_layers JR.null][_layer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _layers (JR.send (JR.get-field f_touchSticks this) jm_get_1 (JR.concat (JR.concat (JR.str _player) ":") _identifier)))
        (when (or (JR.null? _layers) (= (JR.send _layers jm_size_0) 0))
            (begin
            (jreturn 0.0)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _index))
            (when (not (eq? (JR.send this jm_stickPosition_1 _layer) (JR.get-field f_idlePoint this)))
                (begin
                (jreturn (JR.send this jm_joystick_2 _layer _angle)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (if _angle (JR.send this jm_joystick_2 (JR.send _layers jm_get_1 0) #t) (JR.toDouble 0))))))
    (define/public (jm_stickPosition_1 _layer)
    (let ([_id JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_pressedPoints this) jm_keySet_0) (lambda (_id)
                (let/ec jcontinue
            (when (and (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _id)) (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _id))
                (begin
                (jreturn (JR.send (JR.get-field f_touchPoints this) jm_get_1 _id))))))))
        (jreturn (JR.get-field f_idlePoint this)))))
    (define/public (jm_joystick_2 _layer _angle)
    (let ([_point JR.null][_x JR.null][_y JR.null][_radius JR.null])
      (let/ec jreturn
        (set! _point (JR.send this jm_stickPosition_1 _layer))
        (when (eq? _point (JR.get-field f_idlePoint this))
            (begin
            (jreturn (if _angle (JR.send (JR.get-field f_stickAngles this) jm_getOrDefault_2 _layer 0.0) 0))))
        (set! _x (JR.toDouble (JR.i32 (- (JR.send _point jm_getX_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0)))))
        (set! _y (JR.toDouble (JR.i32 (- (JR.send _point jm_getY_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0)))))
        (set! _radius (max 1 (* (min (JR.get-field f_width (JR.get-field f_gdObject _layer)) (JR.get-field f_height (JR.get-field f_gdObject _layer))) 0.5)))
        (when (or (not (= _x 0.0)) (not (= _y 0.0)))
            (begin
            (JR.send (JR.get-field f_stickAngles this) jm_put_2 _layer (toDegrees (atan2 _y _x)))))
        (jreturn (if _angle (JR.send (JR.get-field f_stickAngles this) jm_getOrDefault_2 _layer 0.0) (min 1 (JR.fdiv (hypot _x _y) _radius)))))))
    (define/public (jm_activateJoystick_2 _layer _pad)
    (let ([_handle JR.null][_radians JR.null][_distance JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_joystickPads this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_joystickPads this) jm_put_2 _layer (JR.send _pad jm_create_4 this (JR.send _layer jm_getXP_0) (JR.send _layer jm_getYP_0) (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))))))
        (set! _handle (JR.send (JR.get-field f_joystickPads this) jm_get_1 _layer))
        (set! _radians (toRadians (JR.send this jm_joystick_2 _layer #t)))
        (set! _distance (* (* (JR.send this jm_joystick_2 _layer #f) (min (JR.get-field f_width (JR.get-field f_gdObject _layer)) (JR.get-field f_height (JR.get-field f_gdObject _layer)))) 0.5))
        (set! _x (JR.i32 (+ (JR.i32 (- (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0) (JR.idiv (JR.get-field f_width (JR.get-field f_gdObject _handle)) 2))) (JR.castIntegral 'INT (JR.round JR.d2l (* _distance (cos _radians)))))))
        (set! _y (JR.i32 (+ (JR.i32 (- (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0) (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject _handle)) 2))) (JR.castIntegral 'INT (JR.round JR.d2l (* _distance (sin _radians)))))))
        (JR.send _handle jm_setPosition_3 _x _y (JR.i32 (+ (JR.send _layer jm_getZP_0) 1)))
        (JR.send _handle jm_updateGDObject_1 0))))
    (define/public (jm_pressingX_1 _layer)
    (let ([_point JR.null][_id JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_pressedPoints this) jm_keySet_0) (lambda (_id)
                (let/ec jcontinue
            (when (and (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _id)) (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _id))
                (begin
                (set! _point (JR.send (JR.get-field f_touchPoints this) jm_get_1 _id))
                (jreturn (JR.send _layer jm_sliderCoordinate_3 (JR.send _point jm_getX_0) (JR.send _point jm_getY_0) #t))))))))
        (jreturn (JR.send _layer jm_getXP_0)))))
    (define/public (jm_pressedOutside_1 _layer)
    (let ([_id JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_pressedPoints this) jm_keySet_0) (lambda (_id)
                (let/ec jcontinue
            (when (and (and (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _id)) (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _id)) (not (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_touchPoints this) jm_get_1 _id))))
                (begin
                (jreturn #t)))))))
        (jreturn #f))))
    (define/public (jm_pressing_1 _layer)
    (let ([_id JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_pressedPoints this) jm_keySet_0) (lambda (_id)
                (let/ec jcontinue
            (when (and (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _id)) (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_touchPoints this) jm_get_1 _id)))
                (begin
                (jreturn #t)))))))
        (jreturn #f))))
    (define/public (jm_overPointer_3 _layer _x _y)
    (let ([_point JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_clickEnds this) (lambda (_point)
                (let/ec jcontinue
            (when (JR.send this jm_inside_2 _layer _point)
                (begin
                (jreturn #t)))))))
        (when (not (JR.send (JR.get-field f_clickEnds this) jm_isEmpty_0))
            (begin
            (jreturn #f)))
        (jreturn (JR.send this jm_hovered_3 _layer _x _y)))))
    (define/public (jm_hovered_3 _layer _x _y)
    (let ([_point JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))))
            (begin
            (jreturn #f)))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_touchPoints this) jm_values_0) (lambda (_point)
                (let/ec jcontinue
            (when (JR.send this jm_inside_2 _layer _point)
                (begin
                (jreturn #t)))))))
        (when (JR.send _layer jm_hasPathOrigin_0)
            (begin
            (jreturn (JR.send _layer jm_pathContains_2 _x _y))))
        (jreturn (JR.send (RectangleCollisionUtil.jm_getInstance_0) jm_isInside_6 (JR.send _layer jm_getXP_0) (JR.send _layer jm_hitTop_0) (JR.send _layer jm_getX2_0) (JR.send _layer jm_hitBottom_0) _x _y)))))
    (define/public (jm_clickedIndex_1 _layers)
    (let ([_layer JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (and (not (JR.send _layer jm_isDestroyed_0)) (JR.send this jm_clicked_1 _layer))
                (begin
                (jreturn _i))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_updateInputFocus_1 _layer)
    (let ([_last JR.null][_focused JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_clickEnds this) jm_isEmpty_0))
            (begin
            (set! _last (JR.i32 (- (JR.send (JR.get-field f_clickEnds this) jm_size_0) 1)))
            (set! _focused (and (and (and (JR.send _layer jm_isVisible_0) (JR.get-field f_sceneLayerVisible _layer)) (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_clickStarts this) jm_get_1 _last))) (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_clickEnds this) jm_get_1 _last))))
            (JR.send (JR.send (JR.send _layer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_setFocus_1 _focused))))))
    (define/public (jm_dialogCoordinate_2 _layer _horizontal)
    (let ([_index JR.null][_start JR.null][_end JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_clickEnds this) jm_isEmpty_0)
            (begin
            (jreturn (JR.i32 (- 1)))))
        (set! _index (JR.i32 (- (JR.send (JR.get-field f_clickEnds this) jm_size_0) 1)))
        (set! _start (JR.send (JR.get-field f_clickStarts this) jm_get_1 _index))
        (when (or (or (or (< (JR.send _start jm_getX_0) (JR.send _layer jm_getXP_0)) (>= (JR.send _start jm_getX_0) (JR.send _layer jm_getX2_0))) (< (JR.send _start jm_getY_0) (JR.send _layer jm_getYP_0))) (>= (JR.send _start jm_getY_0) (JR.send _layer jm_getY2_0)))
            (begin
            (jreturn (JR.i32 (- 1)))))
        (set! _end (JR.send (JR.get-field f_clickEnds this) jm_get_1 _index))
        (jreturn (if _horizontal (JR.i32 (- (JR.send _end jm_getX_0) (JR.send _layer jm_getXP_0))) (JR.i32 (- (JR.send _end jm_getY_0) (JR.send _layer jm_getYP_0))))))))
    (define/public (jm_titleHit_2 _layer _bounds)
    (let ([_start JR.null][_i JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))))
            (begin
            (jreturn (JR.i32 (- 1)))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_clickEnds this) jm_size_0))
                (let/ec jcontinue
            (begin
                (set! _start 2)
                (let/ec jbreak (let jloop () (when (< (JR.i32 (+ _start 3)) (JR.length _bounds))
                    (let/ec jcontinue
                (when (and (GDInstructionState.jm_insideChoice_4 _layer (JR.send (JR.get-field f_clickStarts this) jm_get_1 _i) _bounds _start) (GDInstructionState.jm_insideChoice_4 _layer (JR.send (JR.get-field f_clickEnds this) jm_get_1 _i) _bounds _start))
                    (begin
                    (jreturn (JR.idiv (JR.i32 (- _start 2)) 4)))))
                    (set! _start (JR.i32 (+ _start 4))) (jloop))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_choiceClicked_2 _layer _bounds)
    (let ([_start JR.null][_i JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))))
            (begin
            (jreturn #f)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_clickEnds this) jm_size_0))
                (let/ec jcontinue
            (begin
                (set! _start 2)
                (let/ec jbreak (let jloop () (when (< (JR.i32 (+ _start 3)) (JR.length _bounds))
                    (let/ec jcontinue
                (when (and (GDInstructionState.jm_insideChoice_4 _layer (JR.send (JR.get-field f_clickStarts this) jm_get_1 _i) _bounds _start) (GDInstructionState.jm_insideChoice_4 _layer (JR.send (JR.get-field f_clickEnds this) jm_get_1 _i) _bounds _start))
                    (begin
                    (jreturn #t))))
                    (set! _start (JR.i32 (+ _start 4))) (jloop))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_hasDialogueClick_0)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.send (JR.get-field f_clickEnds this) jm_isEmpty_0))))))
    (define/public (jm_clicked_1 _layer)
    (let ([_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_clickEnds this) jm_size_0))
                (let/ec jcontinue
            (when (and (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_clickStarts this) jm_get_1 _i)) (JR.send this jm_inside_2 _layer (JR.send (JR.get-field f_clickEnds this) jm_get_1 _i)))
                (begin
                (JR.set-field! f_clickedObject this (JR.get-field f_name (JR.get-field f_gdObject _layer)))
                (jreturn #t))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_groupCoordinate_3 _layer _pixel _horizontal)
    (let ([_name JR.null][_util JR.null][_center JR.null])
      (let/ec jreturn
        (set! _name (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer)))
        (when (or (not (JR.get-field f_groupCamera this)) (not (JR.send (JR.get-field f_followedViews this) jm_containsKey_1 _name)))
            (begin
            (jreturn _pixel)))
        (set! _util (GDUtil.jm_getInstance_0))
        (set! _center (JR.idiv (if _horizontal (JR.send _util jm_SceneWindowWidth_0) (JR.send _util jm_SceneWindowHeight_0)) 2))
        (jreturn (JR.i32 (+ (JR.i32 (+ (JR.send this jm_projectedOrigin_2 _name _horizontal) _center)) (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (JR.toDouble (JR.i32 (- _pixel _center))) (JR.send this jm_cameraZoom_1 _name))))))))))
    (define/public (jm_overNamedObjects_4 _scene _game _name _point)
    (let ([_members JR.null][_x JR.null][_y JR.null][_item JR.null])
      (let/ec jreturn
        (set! _members (ArrayList.jnew_0))
        (JR.send (JR.get-field f_variables this) jm_collect_3 _scene _name _members)
        (when (JR.send _members jm_isEmpty_0)
            (begin
            (JR.send (JR.get-field f_variables this) jm_collect_3 _game _name _members)))
        (let/ec jbreak (JR.forEach _members (lambda (_item)
                (let/ec jcontinue
            (when (or (or (JR.send _item jm_isDestroyed_0) (not (JR.send _item jm_isVisible_0))) (not (JR.send this jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _item)))))
                (begin
                (jcontinue (void))))
            (set! _x (JR.send this jm_groupCoordinate_3 _item (JR.send _point jm_getX_0) #t))
            (set! _y (JR.send this jm_groupCoordinate_3 _item (JR.send _point jm_getY_0) #f))
            (if (not (eq? (JR.get-field f_viewControl _item) (GDViewControl.jstatic_EMPTY)))
                (begin
                (when (JR.send (JR.get-field f_viewControl _item) jm_contains_2 (JR.i32 (- _x (JR.send _item jm_getXP_0))) (JR.i32 (- _y (JR.send _item jm_getYP_0))))
                    (begin
                    (jreturn #t))))
                (when (and (and (and (>= _x (JR.send _item jm_getXP_0)) (< _x (JR.send _item jm_getX2_0))) (>= _y (JR.send _item jm_getYP_0))) (< _y (JR.send _item jm_getY2_0)))
                (begin
                (jreturn #t))))))))
        (jreturn #f))))
    (define/public (jm_usesGroupCamera_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.get-field f_groupCamera this) (JR.send (JR.get-field f_followedViews this) jm_containsKey_1 _layer))))))
    (define/public (jm_dragCancelled_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cancelledDrags this) jm_contains_1 _layer)))))
    (define/public (jm_cancelDrag_3 _layer _duration _easing)
    (let ([_origin JR.null])
      (let/ec jreturn
        (set! _origin (JR.send (JR.get-field f_dragOrigins this) jm_get_1 _layer))
        (when (or (or (or (or (JR.null? _origin) (not (eq? (JR.get-field f_anyType _origin) (JR.get-field f_gdObject _layer)))) (JR.send _layer jm_isDestroyed_0)) (JR.send this jm_dragging_2 _layer (JR.get-field f_behavior _origin))) (JR.send (JR.get-field f_dragReturns this) jm_containsKey_1 _layer))
            (begin
            (jreturn (void))))
        (JR.send (JR.get-field f_tweens this) jm_startPosition_8 _layer (GDInstructionState.jstatic_RETURN_TWEEN) (JR.get-field f_x _origin) (JR.get-field f_y _origin) _easing (JR.send this jm_sceneTime_0) (max 0 _duration) #f)
        (JR.send this jm_enableBehavior_3 _layer (JR.get-field f_behavior _origin) #f)
        (JR.send (JR.get-field f_dragReturns this) jm_put_2 _layer _origin)
        (JR.send (JR.get-field f_dragOrigins this) jm_remove_1 _layer))))
    (define/public (jm_finishDragReturns_0)
    (let ([_layers JR.null][_layer JR.null][_origin JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_dragReturns this) jm_isEmpty_0)
            (begin
            (jreturn (void))))
        (set! _layers (JR.send (JR.send (JR.get-field f_dragReturns this) jm_keySet_0) jm_iterator_0))
        (let/ec jbreak (let jloop () (when (JR.send _layers jm_hasNext_0)
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_next_0))
            (set! _origin (JR.send (JR.get-field f_dragReturns this) jm_get_1 _layer))
            (if (or (JR.send _layer jm_isDestroyed_0) (not (eq? (JR.get-field f_gdObject _layer) (JR.get-field f_anyType _origin))))
                (begin
                (JR.send _layers jm_remove_0))
                (when (JR.send (JR.get-field f_tweens this) jm_finished_2 _layer (GDInstructionState.jstatic_RETURN_TWEEN))
                (begin
                (JR.send this jm_enableBehavior_3 _layer (JR.get-field f_behavior _origin) #t)
                (JR.send (JR.get-field f_cancelledDrags this) jm_add_1 _layer)
                (JR.send _layers jm_remove_0))))) (jloop)))))))
    (define/public (jm_dragging_2 _layer _behavior)
    (let ([_drag JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_drags this) jm_values_0) (lambda (_drag)
                (let/ec jcontinue
            (when (and (eq? (JR.get-field f_layer _drag) _layer) (equal? _behavior (JR.get-field f_behavior _drag)))
                (begin
                (jreturn #t)))))))
        (jreturn #f))))
    (define/public (jm_dropped_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_dropped this) jm_contains_1 _layer)))))
    (define/public (jm_beginDrag_5 _id _candidates _behavior _originX _originY)
    (let ([_point JR.null][_selected JR.null][_layer JR.null][_active JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_pressedPoints this) jm_containsKey_1 _id))
            (begin
            (jreturn (void))))
        (set! _point (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _id))
        (set! _selected (JR.send this jm_pickAt_3 _candidates (JR.i32 (+ (JR.send _point jm_getX_0) (JR.castIntegral 'INT (JR.round JR.d2l _originX)))) (JR.i32 (+ (JR.send _point jm_getY_0) (JR.castIntegral 'INT (JR.round JR.d2l _originY))))))
        (when (< _selected 0)
            (begin
            (jreturn (void))))
        (set! _layer (JR.send _candidates jm_get_1 _selected))
        (when (or (not (JR.send this jm_enabled_2 _layer _behavior)) (not (JR.send _layer jm_isVisible_0)))
            (begin
            (jreturn (void))))
        (when (and (JR.send (JR.get-field f_drags this) jm_containsKey_1 _id) (> (JR.send (JR.get-field f_layer (JR.send (JR.get-field f_drags this) jm_get_1 _id)) jm_getZP_0) (JR.send _layer jm_getZP_0)))
            (begin
            (jreturn (void))))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_drags this) jm_values_0) (lambda (_active)
                (let/ec jcontinue
            (when (eq? (JR.get-field f_layer _active) _layer)
                (begin
                (jreturn (void))))))))
        (JR.send (JR.get-field f_dragOrigins this) jm_put_2 _layer (GDInstructionState_DragOrigin.jnew_2 _layer _behavior))
        (JR.send (JR.get-field f_drags this) jm_put_2 _id (GDInstructionState_Drag.jnew_4 _layer _behavior (JR.send this jm_groupCoordinate_3 _layer (JR.send _point jm_getX_0) #t) (JR.send this jm_groupCoordinate_3 _layer (JR.send _point jm_getY_0) #f))))))
    (define/public (jm_startTouch_2 _id _point)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_relativePointer this) jm_pressed_2 _id _point)
        (JR.send (JR.get-field f_drags this) jm_remove_1 _id)
        (JR.set-field! f_pressedButton this (JR.send (GDPointer.jm_getInstance_0) jm_latestButton_0))
        (when (= (JR.get-field f_pressedButton this) 1)
            (begin
            (JR.send this jm_controlInput_4 _id _point #t #f)))
        (JR.update! (JR.get-field f_pressNumber this) jold (JR.i64 (+ jold 1)))
        (JR.set-field! f_touchStarted this #t)
        (when (= (JR.get-field f_pressedButton this) 1)
            (begin
            (JR.send (JR.get-field f_swipe this) jm_begin_3 _id _point (JR.get-field f_sceneMillis this))
            (JR.send (JR.get-field f_objectSwipe this) jm_begin_3 _id _point (JR.get-field f_sceneMillis this))))
        (JR.send (JR.get-field f_touchStarts this) jm_add_1 _id)
        (JR.send (JR.get-field f_pressedPoints this) jm_put_2 _id _point)
        (JR.send (JR.get-field f_touchPoints this) jm_put_2 _id _point))))
    (define/public (jm_moveTouch_3 _id _point _ended)
    (let ([_drag JR.null][_previous JR.null])
      (let/ec jreturn
        (JR.send this jm_controlInput_4 _id _point #f _ended)
        (JR.send (JR.get-field f_swipe this) jm_move_5 _id _point _ended (JR.get-field f_sceneMillis this) (JR.get-field f_frameIndex this))
        (JR.send (JR.get-field f_objectSwipe this) jm_move_5 _id _point _ended (JR.get-field f_sceneMillis this) (JR.get-field f_frameIndex this))
        (when (JR.send (JR.get-field f_drags this) jm_containsKey_1 _id)
            (begin
            (set! _drag (JR.send (JR.get-field f_drags this) jm_get_1 _id))
            (if (and (not (JR.send (JR.get-field f_layer _drag) jm_isDestroyed_0)) (JR.send this jm_enabled_2 (JR.get-field f_layer _drag) (JR.get-field f_behavior _drag)))
                (begin
                (set! _previous (JR.send (JR.get-field f_touchPoints this) jm_getOrDefault_2 _id _point))
                (when (or (or (not _ended) (not (= (JR.send _previous jm_getX_0) (JR.send _point jm_getX_0)))) (not (= (JR.send _previous jm_getY_0) (JR.send _point jm_getY_0))))
                    (begin
                    (JR.send (JR.get-field f_layer _drag) jm_setPosition_3 (JR.i32 (- (JR.send this jm_groupCoordinate_3 (JR.get-field f_layer _drag) (JR.send _point jm_getX_0) #t) (JR.get-field f_offsetX _drag))) (JR.i32 (- (JR.send this jm_groupCoordinate_3 (JR.get-field f_layer _drag) (JR.send _point jm_getY_0) #f) (JR.get-field f_offsetY _drag))) (JR.send (JR.get-field f_layer _drag) jm_getZP_0))
                    (JR.send (JR.get-field f_layer _drag) jm_updateGDObject_1 0)))
                (when _ended
                    (begin
                    (JR.send (JR.get-field f_dropped this) jm_add_1 (JR.get-field f_layer _drag)))))
                (begin
                (JR.send (JR.get-field f_drags this) jm_remove_1 _id)))
            (when _ended
                (begin
                (JR.send (JR.get-field f_drags this) jm_remove_1 _id)))))
        (JR.send (JR.get-field f_relativePointer this) jm_moved_3 _id _point _ended)
        (if _ended
            (begin
            (JR.send (JR.get-field f_touchEnds this) jm_add_1 _id)
            (when (JR.send (JR.get-field f_pressedPoints this) jm_containsKey_1 _id)
                (begin
                (JR.send (JR.get-field f_clickStarts this) jm_add_1 (JR.send (JR.get-field f_pressedPoints this) jm_remove_1 _id))
                (JR.send (JR.get-field f_clickEnds this) jm_add_1 _point)))
            (JR.send (JR.get-field f_touchPoints this) jm_remove_1 _id))
            (when (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _id)
            (begin
            (JR.send (JR.get-field f_touchPoints this) jm_put_2 _id _point)))))))
    (define/public (jm_updateButton_14 _layer _type _asset _idle _focused _pressed _easeIn _easeOut _fadeIn _fadeOut _thickness _outline _x _y)
    (let ([_down JR.null][_over JR.null][_active JR.null][_effect JR.null])
      (let/ec jreturn
        (when (or (not (JR.get-field f_sceneLayerVisible _layer)) (JR.send _layer jm_isDestroyed_0))
            (begin
            (jreturn (void))))
        (when (and (and (and (not (eq? (JR.get-field f_bitmapText _layer) (GDBitmapText.jstatic_EMPTY))) (> (JR.send (JR.get-field f_bitmapText _layer) jm_width_0) 0)) (> (JR.send (JR.get-field f_bitmapText _layer) jm_height_0) 0)) (or (or (or (not (= (JR.get-field f_width (JR.get-field f_gdObject _layer)) (JR.send (JR.get-field f_bitmapText _layer) jm_width_0))) (not (= (JR.get-field f_height (JR.get-field f_gdObject _layer)) (JR.send (JR.get-field f_bitmapText _layer) jm_height_0)))) (not (= (JR.send _layer jm_getWidth_0) (JR.send (JR.get-field f_bitmapText _layer) jm_width_0)))) (not (= (JR.send _layer jm_getHeight_0) (JR.send (JR.get-field f_bitmapText _layer) jm_height_0)))))
            (begin
            (JR.send _layer jm_setTextGeometry_2 (JR.send (JR.get-field f_bitmapText _layer) jm_width_0) (JR.send (JR.get-field f_bitmapText _layer) jm_height_0))))
        (set! _down (JR.send this jm_pressing_1 _layer))
        (set! _over (and (not (JR.send this jm_pressedOutside_1 _layer)) (JR.send this jm_hovered_3 _layer _x _y)))
        (set! _active (or _down _over))
        (when (not (eq? (JR.get-field f_bitmapText _layer) (GDBitmapText.jstatic_EMPTY)))
            (begin
            (set! _effect (if _down _pressed (if _over _focused _idle)))
            (if (JR.endsWith _type "ButtonObjectEffects")
                (begin
                (JR.send (JR.get-field f_bitmapText _layer) jm_buttonOutline_2 (if (= (string-length _effect) 0) 0 _thickness) _outline))
                (when (and (JR.endsWith _type "ButtonColorTintTween") (not (= (string-length _effect) 0)))
                (begin
                (JR.send (JR.get-field f_bitmapText _layer) jm_setTint_1 (GDRichText.jm_rgb_1 _effect)))))
            (jreturn (void))))
        (when (eq? (JR.get-field f_buttonEffect _layer) (GDButtonEffect.jstatic_EMPTY))
            (begin
            (JR.set-field! f_buttonEffect _layer (GDButtonEffect.jnew_4 _type _asset _thickness _outline))))
        (JR.send (JR.get-field f_buttonEffect _layer) jm_update_6 _layer (if _down "Pressed" (if _over "Focused" "Idle")) (if _down _pressed (if _over _focused _idle)) (JR.send this jm_sceneTime_0) (if _active _easeIn _easeOut) (if _active _fadeIn _fadeOut)))))
    (define/public (jm_spawner_1 _layer)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_spawners this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_spawners this) jm_put_2 _layer (GDObjectSpawner.jnew_0))))
        (jreturn (JR.send (JR.get-field f_spawners this) jm_get_1 _layer)))))
    (define/public (jm_stepLinkedPaths_8 _layers _behavior _elapsed _acceleration _maximum _rotate _rotationSpeed _offset)
    (let ([_actor JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _actor (JR.send _layers jm_get_1 _i))
            (if (JR.send _actor jm_isDestroyed_0)
                (begin
                (JR.send (JR.get-field f_linkMotion this) jm_remove_1 _actor))
                (when (and (JR.send (JR.get-field f_linkMotion this) jm_containsKey_1 _actor) (JR.send this jm_enabled_2 _actor _behavior))
                (begin
                (JR.send (JR.send (JR.get-field f_linkMotion this) jm_get_1 _actor) jm_step_7 _actor (JR.send this jm_layerDelta_2 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _actor)) _elapsed) _acceleration _maximum _rotate _rotationSpeed _offset)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_stepTurrets_3 _layers _name _elapsed)
    (let ([_layer JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (and (not (JR.send _layer jm_isDestroyed_0)) (JR.send this jm_enabled_2 _layer _name))
                (begin
                (JR.send (JR.send (JR.get-field f_gdObject _layer) jm_turret_1 _name) jm_step_2 _layer (JR.send this jm_layerDelta_2 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer)) _elapsed)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_updateAbilities_1 _layer)
    (let ([_key JR.null][_index JR.null][_down JR.null][_up JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_abilities _layer) jm_begin_1 (JR.send this jm_sceneTime_0))
        (when (or (or (JR.send _layer jm_isDestroyed_0) (not (JR.get-field f_sceneLayerVisible _layer))) (not (JR.send _layer jm_isVisible_0)))
            (begin
            (jreturn (void))))
        (when (JR.send (JR.get-field f_abilities _layer) jm_keys_0)
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_abilities _layer) jm_count_0))
                    (let/ec jcontinue
                (set! _key (JR.send (JR.get-field f_abilities _layer) jm_key_1 _index))
                (when (not (= (string-length _key) 0))
                    (begin
                    (JR.send (JR.get-field f_abilities _layer) jm_input_3 _index (JR.send this jm_held_1 _key) (JR.send this jm_justPressed_1 _key)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_clickStarts this) jm_size_0))
                (let/ec jcontinue
            (set! _down (JR.send (JR.get-field f_clickStarts this) jm_get_1 _index))
            (set! _up (JR.send (JR.get-field f_clickEnds this) jm_get_1 _index))
            (JR.send (JR.get-field f_abilities _layer) jm_click_4 (JR.i32 (- (JR.send _down jm_getX_0) (JR.send _layer jm_getXP_0))) (JR.i32 (- (JR.send _down jm_getY_0) (JR.send _layer jm_getYP_0))) (JR.i32 (- (JR.send _up jm_getX_0) (JR.send _layer jm_getXP_0))) (JR.i32 (- (JR.send _up jm_getY_0) (JR.send _layer jm_getYP_0)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_updateScroll_1 _layer)
    (let ([_x JR.null][_y JR.null][_start JR.null][_id JR.null][_i JR.null])
      (let/ec jreturn
        (when (or (not (JR.get-field f_sceneLayerVisible _layer)) (JR.send _layer jm_isDestroyed_0))
            (begin
            (JR.send (JR.get-field f_scrollView _layer) jm_end_0)
            (jreturn (void))))
        (set! _x (JR.send _layer jm_getXP_0))
        (set! _y (JR.send _layer jm_getYP_0))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_pressedPoints this) jm_keySet_0) (lambda (_id)
                (let/ec jcontinue
            (set! _start (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _id))
            (when (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _id)
                (begin
                (JR.send (JR.get-field f_scrollView _layer) jm_drag_5 _id (JR.i32 (- (JR.send _start jm_getX_0) _x)) (JR.i32 (- (JR.send _start jm_getY_0) _y)) (JR.i32 (- (JR.send (JR.send (JR.get-field f_touchPoints this) jm_get_1 _id) jm_getY_0) _y)) #f)))))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_clickStarts this) jm_size_0))
                (let/ec jcontinue
            (set! _start (JR.send (JR.get-field f_clickStarts this) jm_get_1 _i))
            (JR.send (JR.get-field f_scrollView _layer) jm_drag_5 0 (JR.i32 (- (JR.send _start jm_getX_0) _x)) (JR.i32 (- (JR.send _start jm_getY_0) _y)) (JR.i32 (- (JR.send (JR.send (JR.get-field f_clickEnds this) jm_get_1 _i) jm_getY_0) _y)) #t))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (when (JR.send (JR.get-field f_pressedPoints this) jm_isEmpty_0)
            (begin
            (JR.send (JR.get-field f_scrollView _layer) jm_end_0))))))
    (define/public (jm_pinching_0)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.send (JR.get-field f_touchPoints this) jm_size_0) 2)))))
    (define/public (jm_pinchCenter_2 _horizontal _layer)
    (let ([_sum JR.null][_point JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_pinching_0))
            (begin
            (jreturn 0.0)))
        (set! _sum 0.0)
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_touchPoints this) jm_values_0) (lambda (_point)
                (let/ec jcontinue
            (set! _sum (+ _sum (JR.toDouble (if _horizontal (JR.send _point jm_getX_0) (JR.send _point jm_getY_0)))))))))
        (jreturn (+ (/ _sum 2.0) (JR.toDouble (if _horizontal (JR.send this jm_cameraLeft_1 _layer) (JR.send this jm_cameraTop_1 _layer))))))))
    (define/public (jm_startedTouches_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_touchStarts this) jm_size_0)))))
    (define/public (jm_hasPointer_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _id)))))
    (define/public (jm_startedId_1 _index)
    (let ()
      (let/ec jreturn
        (when (or (< _index 0) (>= _index (JR.send (JR.get-field f_touchStarts this) jm_size_0)))
            (begin
            (jreturn (JR.i32 (- 1)))))
        (jreturn (JR.send (JR.get-field f_touchStarts this) jm_get_1 _index)))))
    (define/public (jm_hasTouchEnded_0)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.send (JR.get-field f_touchEnds this) jm_isEmpty_0))))))
    (define/public (jm_ended_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_touchEnds this) jm_contains_1 _id)))))
    (define/public (jm_touchCoordinate_2 _id _horizontal)
    (let ([_point JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _id))
            (begin
            (jreturn 0)))
        (set! _point (JR.send (JR.get-field f_touchPoints this) jm_get_1 _id))
        (jreturn (if _horizontal (JR.send _point jm_getX_0) (JR.send _point jm_getY_0))))))
    (define/public (jm_draggingControl_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_controlPointers this) jm_containsValue_1 _layer)))))
    (define/public (jm_hasViewControl_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_viewControls this) jm_contains_1 _layer)))))
    (define/public (jm_addViewControl_1 _layer)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_viewControls this) jm_contains_1 _layer))
            (begin
            (JR.send (JR.get-field f_viewControls this) jm_add_1 _layer))))))
    (define/public (jm_controlInput_4 _id _point _press _ended)
    (let ([_control JR.null])
      (let/ec jreturn
        (when _press
            (begin
            (JR.send (JR.get-field f_controlPointers this) jm_remove_1 _id)
            (let/ec jbreak (JR.forEach (JR.get-field f_viewControls this) (lambda (_control)
                    (let/ec jcontinue
                (when (and (and (and (JR.send _control jm_isVisible_0) (not (JR.send _control jm_isDestroyed_0))) (JR.send this jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _control)))) (JR.send (JR.get-field f_viewControl _control) jm_contains_2 (JR.i32 (- (JR.send _point jm_getX_0) (JR.send _control jm_getXP_0))) (JR.i32 (- (JR.send _point jm_getY_0) (JR.send _control jm_getYP_0)))))
                    (begin
                    (JR.send (JR.get-field f_controlPointers this) jm_put_2 _id _control)
                    (jbreak (void))))))))))
        (when (JR.send (JR.get-field f_controlPointers this) jm_containsKey_1 _id)
            (begin
            (set! _control (JR.send (JR.get-field f_controlPointers this) jm_get_1 _id))
            (JR.send (JR.get-field f_viewControl _control) jm_input_2 (JR.i32 (- (JR.send _point jm_getX_0) (JR.send _control jm_getXP_0))) _press)
            (JR.send (JR.get-field f_sliderValues this) jm_put_2 _control (JR.send (JR.get-field f_viewControl _control) jm_value_0))
            (when _ended
                (begin
                (JR.send (JR.get-field f_controlPointers this) jm_remove_1 _id))))))))
    (define/public (jm_addStrokeSurface_5 _layer _width _height _background _color)
    (let ()
      (let/ec jreturn
        (when (or (<= _width 0) (<= _height 0))
            (begin
            (jreturn (void))))
        (JR.set-field! f_strokeSurface _layer (GDStrokeSurface.jnew_2 _width _height))
        (JR.send (JR.get-field f_strokeSurface _layer) jm_setColor_1 _color)
        (JR.set-field! f_strokeBackground this (bitwise-ior (JR.i32 #xff000000) _background))
        (when (not (JR.send (JR.get-field f_strokeLayers this) jm_contains_1 _layer))
            (begin
            (JR.send (JR.get-field f_strokeLayers this) jm_add_1 _layer))))))
    (define/public (jm_renderStroke_2 _source _target)
    (let ([_copy JR.null])
      (let/ec jreturn
        (when (or (= (JR.send (JR.get-field f_strokeSurface _source) jm_width_0) 0) (eq? _source _target))
            (begin
            (jreturn #f)))
        (set! _copy (JR.send (JR.get-field f_strokeSurface _source) jm_snapshot_0))
        (JR.set-field! f_strokeSurface _target _copy)
        (JR.send (JR.get-field f_gdObject _target) jm_setX_1 (JR.i32 (+ (JR.send _source jm_getXP_0) (JR.send (JR.get-field f_strokeSurface _source) jm_left_0))))
        (JR.send (JR.get-field f_gdObject _target) jm_setY_1 (JR.i32 (+ (JR.send _source jm_getYP_0) (JR.send (JR.get-field f_strokeSurface _source) jm_top_0))))
        (JR.send (JR.get-field f_gdObject _target) jm_updateSize_2 (JR.send _copy jm_width_0) (JR.send _copy jm_height_0))
        (JR.send _target jm_updateSize_0)
        (JR.send _target jm_updatePosition_0)
        (JR.send (JR.get-field f_strokeLayers this) jm_remove_1 _target)
        (JR.send (JR.get-field f_strokeLayers this) jm_add_1 _target)
        (jreturn #t))))
    (define/public (jm_forgetStroke_1 _layer)
    (let ()
      (let/ec jreturn
        (when (not (eq? (JR.get-field f_strokeSurface _layer) (GDStrokeSurface.jstatic_EMPTY)))
            (begin
            (JR.send (JR.get-field f_strokeLayers this) jm_remove_1 _layer))))))
    (define/public (jm_strokePixel_2 _x _y)
    (let ([_color JR.null][_depth JR.null][_layer JR.null][_sample JR.null][_i JR.null])
      (let/ec jreturn
        (set! _color (JR.get-field f_strokeBackground this))
        (set! _depth (Integer.jstatic_MIN_VALUE))
        (begin
            (set! _i (JR.i32 (- (JR.send (JR.get-field f_strokeLayers this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _i 0)
                (let/ec jcontinue
            (set! _layer (JR.send (JR.get-field f_strokeLayers this) jm_get_1 _i))
            (when (or (JR.send _layer jm_isDestroyed_0) (eq? (JR.get-field f_strokeSurface _layer) (GDStrokeSurface.jstatic_EMPTY)))
                (begin
                (JR.send (JR.get-field f_strokeLayers this) jm_remove_1 _i)
                (jcontinue (void))))
            (when (or (or (not (JR.send _layer jm_isVisible_0)) (not (JR.send this jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))))) (<= (JR.send _layer jm_getZP_0) _depth))
                (begin
                (jcontinue (void))))
            (set! _sample (JR.send (JR.get-field f_strokeSurface _layer) jm_pixel_2 (JR.i32 (- _x (JR.send _layer jm_getXP_0))) (JR.i32 (- _y (JR.send _layer jm_getYP_0)))))
            (when (not (= (JR.urshift _sample 24) 0))
                (begin
                (set! _color _sample)
                (set! _depth (JR.send _layer jm_getZP_0)))))
                (set! _i (JR.i32 (- _i 1))) (jloop)))))
        (jreturn _color))))
    (define/public (jm_channel_3 _function _x _y)
    (let ([_component JR.null][_frame JR.null][_device JR.null][_display JR.null][_image JR.null][_data JR.null][_type JR.null][_pixel JR.null][_palette JR.null][_rgb JR.null][_alpha JR.null][_shift JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_strokeLayers this) jm_isEmpty_0))
            (begin
            (set! _component (if (JR.endsWith _function "Alpha") 24 (if (JR.endsWith _function "Red") 16 (if (JR.endsWith _function "Green") 8 0))))
            (jreturn (bitwise-and (JR.urshift (JR.send this jm_strokePixel_2 _x _y) _component) 255))))
        (when (JR.get-field f_displayImageUnavailable this)
            (begin
            (jreturn 0)))
        (when (or (or (not (JR.get-field f_sampled this)) (not (= (JR.get-field f_sampledX this) _x))) (not (= (JR.get-field f_sampledY this) _y)))
            (begin
            (set! _frame JR.null)
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "ClassNotFoundException")) (lambda (jerror) (let ([_unavailable (JR.caughtThrowable jerror)])
                (JR.set-field! f_displayImageUnavailable this #t)
                (jreturn 0)))][(lambda (jerror) (JR.catches? jerror "NoSuchMethodException")) (lambda (jerror) (let ([_unavailable (JR.caughtThrowable jerror)])
                (JR.set-field! f_displayImageUnavailable this #t)
                (jreturn 0)))])
                (set! _device (JR.send (JR.send (Class.jm_forName_1 "org.microemu.device.DeviceFactory") jm_getMethod_1 "getDevice") jm_invoke_1 JR.null))
                (set! _display (JR.send (JR.send (JR.javaClass _device) jm_getMethod_1 "getDeviceDisplay") jm_invoke_1 _device))
                (set! _frame (JR.send (JR.send (JR.javaClass _display) jm_getMethod_1 "getDisplayImage") jm_invoke_1 _display)))
            (set! _image (JR.send (JR.send (JR.javaClass _frame) jm_getField_1 "image") jm_get_1 _frame))
            (set! _data (JR.send (JR.send (JR.javaClass _image) jm_getMethod_1 "getImageData") jm_invoke_1 _image))
            (set! _type (JR.javaClass _data))
            (when (or (or (or (< _x 0) (< _y 0)) (>= _x (JR.send (JR.send _type jm_getField_1 "width") jm_getInt_1 _data))) (>= _y (JR.send (JR.send _type jm_getField_1 "height") jm_getInt_1 _data)))
                (begin
                (jreturn 0)))
            (set! _pixel (JR.send (JR.send _type jm_getMethod_3 "getPixel" (Integer.jstatic_TYPE) (Integer.jstatic_TYPE)) jm_invoke_3 _data _x _y))
            (set! _palette (JR.send (JR.send _type jm_getField_1 "palette") jm_get_1 _data))
            (set! _rgb (JR.send (JR.send (JR.javaClass _palette) jm_getMethod_2 "getRGB" (Integer.jstatic_TYPE)) jm_invoke_2 _palette _pixel))
            (set! _alpha (JR.send (JR.send _type jm_getMethod_3 "getAlpha" (Integer.jstatic_TYPE) (Integer.jstatic_TYPE)) jm_invoke_3 _data _x _y))
            (JR.set-field! f_sampledColor this (bitwise-ior (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift _alpha (bitwise-and 24 31))) (JR.i32 (arithmetic-shift (JR.send (JR.send (JR.javaClass _rgb) jm_getField_1 "red") jm_getInt_1 _rgb) (bitwise-and 16 31)))) (JR.i32 (arithmetic-shift (JR.send (JR.send (JR.javaClass _rgb) jm_getField_1 "green") jm_getInt_1 _rgb) (bitwise-and 8 31)))) (JR.send (JR.send (JR.javaClass _rgb) jm_getField_1 "blue") jm_getInt_1 _rgb)))
            (JR.set-field! f_sampledX this _x)
            (JR.set-field! f_sampledY this _y)
            (JR.set-field! f_sampled this #t)))
        (set! _shift (if (JR.endsWith _function "Alpha") 24 (if (JR.endsWith _function "Red") 16 (if (JR.endsWith _function "Green") 8 0))))
        (jreturn (bitwise-and (JR.urshift (JR.get-field f_sampledColor this) _shift) 255)))))
    (define/public (jm_addFieldPath_4 _layer _width _height _minimumLength)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_fieldPaths this) jm_put_2 _layer (GDFieldPath.jnew_3 _width _height _minimumLength)))))
    (define/public (jm_noise2d_3 _generator _x _y)
    (let ([_frequency JR.null][_persistence JR.null][_lacunarity JR.null][_octaves JR.null][_amplitude JR.null][_weights JR.null][_total JR.null][_i JR.null])
      (let/ec jreturn
        (set! _frequency (JR.send (JR.get-field f_noiseFrequencies this) jm_getOrDefault_2 _generator 1.0))
        (set! _persistence (JR.send (JR.get-field f_noisePersistence this) jm_getOrDefault_2 _generator 0.5))
        (set! _lacunarity (JR.send (JR.get-field f_noiseLacunarity this) jm_getOrDefault_2 _generator 2.0))
        (set! _octaves (JR.send (JR.get-field f_noiseOctaves this) jm_getOrDefault_2 _generator 1))
        (set! _amplitude 1.0)
        (set! _weights 0.0)
        (set! _total 0.0)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _octaves)
                (let/ec jcontinue
            (set! _total (+ _total (* _amplitude (JR.send (JR.get-field f_noise this) jm_value_2 (* _x _frequency) (* _y _frequency)))))
            (set! _weights (+ _weights (abs _amplitude)))
            (set! _amplitude (* _amplitude _persistence))
            (set! _frequency (* _frequency _lacunarity)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn (if (= _weights 0.0) (JR.toDouble 0) (JR.fdiv _total _weights))))))
    (define/public (jm_setViewRay_6 _x _y _z _dx _dy _dz)
    (let ([_length JR.null])
      (let/ec jreturn
        (set! _length (sqrt (+ (+ (* _dx _dx) (* _dy _dy)) (* _dz _dz))))
        (when (or (not (> _length 0.0)) (not (Double.jm_isFinite_1 _length)))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Invalid view direction"))))
        (JR.set-field! f_rayX this _x)
        (JR.set-field! f_rayY this _y)
        (JR.set-field! f_rayZ this _z)
        (JR.set-field! f_rayDX this (JR.fdiv _dx _length))
        (JR.set-field! f_rayDY this (JR.fdiv _dy _length))
        (JR.set-field! f_rayDZ this (JR.fdiv _dz _length))
        (JR.set-field! f_hasViewRay this #t))))
    (define/public (jm_listenForOrientation_1 _enabled)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_orientationListening this _enabled)
        (when (not _enabled)
            (begin
            (JR.set-field! f_orientationAvailable this #f)
            (JR.set-field! f_orientationFromDevice this #f)
            (JR.set-field! f_alpha this 0.0)
            (JR.set-field! f_beta this 0.0)
            (JR.set-field! f_gamma this 0.0))))))
    (define/public (jm_orientationActive_0)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.get-field f_orientationListening this) (JR.get-field f_orientationAvailable this))))))
    (define/public (jm_orientationSample_3 _heading _pitch _roll)
    (let ()
      (let/ec jreturn
        (when (or (or (or (not (JR.get-field f_orientationListening this)) (not (Double.jm_isFinite_1 _heading))) (not (Double.jm_isFinite_1 _pitch))) (not (Double.jm_isFinite_1 _roll)))
            (begin
            (jreturn (void))))
        (JR.set-field! f_orientationFromDevice this #t)
        (JR.set-field! f_alpha this (JR.frem (+ (JR.frem _heading 360.0) 360.0) 360.0))
        (JR.set-field! f_beta this _pitch)
        (JR.set-field! f_gamma this _roll)
        (JR.set-field! f_orientationAvailable this #t))))
    (define/public (jm_keyboardOrientation_1 _elapsed)
    (let ([_spin JR.null][_roll JR.null][_pitch JR.null])
      (let/ec jreturn
        (when (or (not (JR.get-field f_orientationListening this)) (JR.get-field f_orientationFromDevice this))
            (begin
            (jreturn (void))))
        (set! _spin (JR.i32 (- (if (JR.send this jm_held_1 "E") 1 0) (if (JR.send this jm_held_1 "Q") 1 0))))
        (set! _roll (JR.i32 (- (if (JR.send this jm_held_1 "Right") 1 0) (if (JR.send this jm_held_1 "Left") 1 0))))
        (set! _pitch (JR.i32 (- (if (JR.send this jm_held_1 "Down") 1 0) (if (JR.send this jm_held_1 "Up") 1 0))))
        (when (or (or (not (= _spin 0)) (not (= _roll 0))) (not (= _pitch 0)))
            (begin
            (JR.set-field! f_orientationAvailable this #t)))
        (JR.set-field! f_alpha this (remainder (+ (+ (JR.get-field f_alpha this) 360.0) (* (JR.i32 (* _spin (min 100 _elapsed))) 0.12)) 360))
        (JR.set-field! f_beta this (JR.toDouble (JR.i32 (* 20 _pitch))))
        (JR.set-field! f_gamma this (JR.toDouble (JR.i32 (* 20 _roll)))))))
    (define/public (jm_orientationAlpha_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_alpha this)))))
    (define/public (jm_orientationBeta_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_beta this)))))
    (define/public (jm_orientationGamma_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gamma this)))))
    (define/public (jm_objectTimer_2 _layer _name)
    (let ([_clocks JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_objectTimers this) jm_containsKey_1 (JR.get-field f_gdObject _layer)))
            (begin
            (JR.send (JR.get-field f_objectTimers this) jm_put_2 (JR.get-field f_gdObject _layer) (HashMap.jnew_0))))
        (set! _clocks (JR.send (JR.get-field f_objectTimers this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (when (not (JR.send _clocks jm_containsKey_1 _name))
            (begin
            (JR.send _clocks jm_put_2 _name (GDInstructionState_ObjectTimer.jnew_1 (JR.get-field f_sceneMillis this)))))
        (jreturn (JR.send _clocks jm_get_1 _name)))))
    (define/public (jm_resetObjectTimer_2 _layer _name)
    (let ([_clock JR.null])
      (let/ec jreturn
        (set! _clock (JR.send this jm_objectTimer_2 _layer _name))
        (JR.set-field! f_start _clock (JR.get-field f_sceneMillis this))
        (when (>= (JR.get-field f_pausedAt _clock) 0)
            (begin
            (JR.set-field! f_pausedAt _clock (JR.get-field f_start _clock)))))))
    (define/public (jm_pauseObjectTimer_3 _layer _name _paused)
    (let ([_clock JR.null])
      (let/ec jreturn
        (set! _clock (JR.send this jm_objectTimer_2 _layer _name))
        (if (and _paused (< (JR.get-field f_pausedAt _clock) 0))
            (begin
            (JR.set-field! f_pausedAt _clock (JR.get-field f_sceneMillis this)))
            (when (and (not _paused) (>= (JR.get-field f_pausedAt _clock) 0))
            (begin
            (JR.update! (JR.get-field f_start _clock) jold (JR.i64 (+ jold (JR.i64 (- (JR.get-field f_sceneMillis this) (JR.get-field f_pausedAt _clock))))))
            (JR.set-field! f_pausedAt _clock (JR.i32 (- 1)))))))))
    (define/public (jm_hasObjectTimer_2 _layer _name)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_objectTimers this) jm_containsKey_1 (JR.get-field f_gdObject _layer)) (JR.send (JR.send (JR.get-field f_objectTimers this) jm_get_1 (JR.get-field f_gdObject _layer)) jm_containsKey_1 _name))))))
    (define/public (jm_objectTimerPaused_2 _layer _name)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send this jm_hasObjectTimer_2 _layer _name) (>= (JR.get-field f_pausedAt (JR.send (JR.send (JR.get-field f_objectTimers this) jm_get_1 (JR.get-field f_gdObject _layer)) jm_get_1 _name)) 0))))))
    (define/public (jm_objectTimerReached_3 _layer _name _seconds)
    (let ()
      (let/ec jreturn
        (when (not (JR.send this jm_hasObjectTimer_2 _layer _name))
            (begin
            (JR.send this jm_resetObjectTimer_2 _layer _name)
            (jreturn #f)))
        (jreturn (>= (JR.send this jm_objectSeconds_2 _layer _name) _seconds)))))
    (define/public (jm_readObjectTimer_2 _layer _name)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send this jm_hasObjectTimer_2 _layer _name) (JR.send this jm_objectSeconds_2 _layer _name) (JR.toDouble 0))))))
    (define/public (jm_removeObjectTimer_2 _layer _name)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_objectTimers this) jm_containsKey_1 (JR.get-field f_gdObject _layer))
            (begin
            (JR.send (JR.send (JR.get-field f_objectTimers this) jm_get_1 (JR.get-field f_gdObject _layer)) jm_remove_1 _name))))))
    (define/public (jm_objectSeconds_2 _layer _name)
    (let ()
      (let/ec jreturn
        (jreturn (* (JR.send (JR.send this jm_objectTimer_2 _layer _name) jm_elapsed_1 (JR.get-field f_sceneMillis this)) 0.001)))))
    (define/public (jm_sceneTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sceneMillis this)))))
    (define/public (jm_cursorMoving_2 _x _y)
    (let ()
      (let/ec jreturn
        (when (not (= (JR.get-field f_cursorSampleFrame this) (JR.get-field f_frameIndex this)))
            (begin
            (JR.set-field! f_cursorSampleFrame this (JR.get-field f_frameIndex this))
            (JR.set-field! f_movedCursor this (or (not (= (JR.get-field f_cursorX this) _x)) (not (= (JR.get-field f_cursorY this) _y))))
            (JR.set-field! f_cursorX this _x)
            (JR.set-field! f_cursorY this _y)
            (when (JR.get-field f_movedCursor this)
                (begin
                (JR.set-field! f_lastCursorMotion this (JR.get-field f_sceneMillis this))))))
        (jreturn (JR.get-field f_movedCursor this)))))
    (define/public (jm_cursorStill_3 _x _y _seconds)
    (let ()
      (let/ec jreturn
        (jreturn (and (not (JR.send this jm_cursorMoving_2 _x _y)) (>= (JR.toDouble (JR.i64 (- (JR.get-field f_sceneMillis this) (JR.get-field f_lastCursorMotion this)))) (* _seconds 1000.0)))))))
    (define/public (jm_afterSeconds_2 jp1 jp2)
      (cond
        [(and (real? jp1) (JR.namedInstance? jp2 "Runnable"))
         ((lambda (_seconds _action)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_deferred this) jm_add_1 (GDInstructionState_DeferredCall.jnew_2 (JR.i64 (+ (JR.get-field f_sceneMillis this) (max 0 (JR.round JR.d2l (* _seconds 1000.0))))) _action))))) jp1 jp2)]
        [else
         ((lambda (_seconds _action)
    (let ()
      (let/ec jreturn
        (JR.send this jm_afterSeconds_2 _seconds (let* (
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_failure (JR.caughtThrowable jerror)])
                    (raise (JR.newException "IllegalStateException" _failure))))])
                    (send _action jm_process_0)))))]
      [janon (new (class Runnable% (super-new)
        (define/public (jm_run_0) (janon_m1 janonThis))) [jclass "Runnable"])])
    janon))))) jp1 jp2)]))
    (define/public (jm_resumeDueCalls_0)
    (let ([_ready JR.null][_i JR.null][_call JR.null])
      (let/ec jreturn
        (set! _ready JR.null)
        (JR.synchronized this (lambda () (void)
            (when (JR.send (JR.get-field f_deferred this) jm_isEmpty_0)
                (begin
                (jreturn (void))))
            (set! _ready (ArrayList.jnew_0))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_deferred this) jm_size_0))
                    (let/ec jcontinue
                (if (<= (JR.get-field f_due (JR.send (JR.get-field f_deferred this) jm_get_1 _i)) (JR.get-field f_sceneMillis this))
                    (begin
                    (JR.send _ready jm_add_1 (JR.send (JR.get-field f_deferred this) jm_remove_1 _i)))
                    (begin
                    (set! _i (JR.i32 (+ _i 1)))))) (jloop)))))))
        (let/ec jbreak (JR.forEach _ready (lambda (_call)
                (let/ec jcontinue
            (JR.send (JR.get-field f_action _call) jm_run_0))))))))
    (define/public (jm_removeTimer_1 _timer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_timerStarts this) jm_remove_1 _timer)
        (JR.send (JR.get-field f_pausedTimers this) jm_remove_1 _timer))))
    (define/public (jm_timerPaused_1 _timer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pausedTimers this) jm_containsKey_1 _timer)))))
    (define/public (jm_pauseTimer_2 _timer _paused)
    (let ([_duration JR.null])
      (let/ec jreturn
        (if _paused
            (begin
            (JR.send (JR.get-field f_pausedTimers this) jm_putIfAbsent_2 _timer (JR.get-field f_sceneMillis this)))
            (when (JR.send (JR.get-field f_pausedTimers this) jm_containsKey_1 _timer)
            (begin
            (set! _duration (JR.i64 (- (JR.get-field f_sceneMillis this) (JR.send (JR.get-field f_pausedTimers this) jm_remove_1 _timer))))
            (JR.send (JR.get-field f_timerStarts this) jm_put_2 _timer (JR.i64 (+ (JR.send (JR.get-field f_timerStarts this) jm_getOrDefault_2 _timer 0) _duration)))))))))
    (define/public (jm_resetTimer_1 _timer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pausedTimers this) jm_remove_1 _timer)
        (JR.send (JR.get-field f_timerStarts this) jm_put_2 _timer (JR.get-field f_sceneMillis this)))))
    (define/public (jm_repeatEvery_2 _timer _interval)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_timerStarts this) jm_putIfAbsent_2 _timer (JR.get-field f_sceneMillis this))
        (when (< (JR.send this jm_timerSeconds_1 _timer) _interval)
            (begin
            (jreturn #f)))
        (JR.send this jm_resetTimer_1 _timer)
        (jreturn #t))))
    (define/public (jm_timerSeconds_1 _timer)
    (let ()
      (let/ec jreturn
        (jreturn (* (JR.i32 (- (JR.send (JR.get-field f_pausedTimers this) jm_getOrDefault_2 _timer (JR.get-field f_sceneMillis this)) (JR.send (JR.get-field f_timerStarts this) jm_getOrDefault_2 _timer 0))) 0.001)))))
    (define/public (jm_recordFrame_1 _now)
    (let ([_duration JR.null])
      (let/ec jreturn
        (when (and (not (JR.send (JR.get-field f_frameTimes this) jm_isEmpty_0)) (< _now (JR.send (JR.get-field f_frameTimes this) jm_getLast_0)))
            (begin
            (JR.send (JR.get-field f_frameTimes this) jm_clear_0)))
        (set! _duration (if (JR.send (JR.get-field f_frameTimes this) jm_isEmpty_0) 0 (JR.i64 (- _now (JR.send (JR.get-field f_frameTimes this) jm_getFirst_0)))))
        (when (> _duration 0)
            (begin
            (JR.set-field! f_framesPerSecond this (JR.fdiv (* (JR.toDouble (JR.send (JR.get-field f_frameTimes this) jm_size_0)) 1000.0) (JR.toDouble _duration)))))
        (let/ec jbreak (let jloop () (when (and (not (JR.send (JR.get-field f_frameTimes this) jm_isEmpty_0)) (< (JR.send (JR.get-field f_frameTimes this) jm_getFirst_0) (JR.i64 (- _now 1000))))
                (let/ec jcontinue
            (JR.send (JR.get-field f_frameTimes this) jm_removeFirst_0)) (jloop))))
        (JR.send (JR.get-field f_frameTimes this) jm_addLast_1 _now))))
    (define/public (jm_frameRate_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_framesPerSecond this)))))
    (define/public (jm_showFrameRate_3 _labels _prefix _decimals)
    (let ([_factor JR.null][_rounded JR.null][_value JR.null][_text JR.null][_label JR.null][_i JR.null])
      (let/ec jreturn
        (set! _factor (pow 10 (max 0 _decimals)))
        (set! _rounded (JR.fdiv (JR.round JR.d2l (* (JR.get-field f_framesPerSecond this) _factor)) _factor))
        (set! _value (if (<= _decimals 0) (JR.str (JR.castIntegral 'LONG _rounded)) (JR.float _rounded)))
        (when (and (> _decimals 0) (>= (JR.indexOf _value (char->integer #\.)) 0))
            (begin
            (let/ec jbreak (let jloop () (when (< (JR.i32 (- (JR.i32 (- (string-length _value) (JR.indexOf _value (char->integer #\.)))) 1)) _decimals)
                    (let/ec jcontinue
                (set! _value (JR.concat _value (JR.str "0")))) (jloop))))))
        (set! _text (JR.concat _prefix _value))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _labels jm_size_0))
                (let/ec jcontinue
            (set! _label (JR.send _labels jm_get_1 _i))
            (when (not (equal? _text (JR.send _label jm_Text_0)))
                (begin
                (JR.send _label jm_setText_1 _text))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_frameIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_frameIndex this)))))
    (define/public (jm_beginFrame_1 _elapsed)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_beginFrame_2 _elapsed 0)))))
    (define/public (jm_beginFrame_2 _elapsed _minimumFPS)
    (let ([_control JR.null][_bounded JR.null][_scaled JR.null][_delta JR.null])
      (let/ec jreturn
        (JR.update! (JR.get-field f_frameIndex this) jold (JR.i64 (+ jold 1)))
        (JR.set-field! f_dialogueDelta this (/ (max 0 (min _elapsed 100)) 1000.0))
        (let/ec jbreak (JR.forEach (JR.get-field f_viewControls this) (lambda (_control)
                (let/ec jcontinue
            (JR.send (JR.get-field f_viewControl _control) jm_beginFrame_0)))))
        (JR.set-field! f_sampled this #f)
        (JR.send (JR.get-field f_layerDeltas this) jm_clear_0)
        (set! _bounded (if (> _minimumFPS 0) (min _elapsed (JR.fdiv 1000.0 (JR.toDouble _minimumFPS))) _elapsed))
        (set! _scaled (+ (* _bounded (JR.get-field f_timeScale this)) (JR.get-field f_sceneRemainder this)))
        (set! _delta (JR.castIntegral 'LONG _scaled))
        (JR.set-field! f_sceneRemainder this (- _scaled (JR.toDouble _delta)))
        (JR.update! (JR.get-field f_sceneMillis this) jold (JR.i64 (+ jold _delta)))
        (JR.send (JR.get-field f_vibration this) jm_advance_1 _elapsed)
        (JR.send (GDInstructionState.jstatic_orientationSource) jm_update_2 this (JR.get-field f_orientationListening this))
        (JR.send this jm_keyboardOrientation_1 _elapsed)
        (jreturn _delta))))
    (define/public (jm_layerDelta_2 _layer _elapsed)
    (let ([_scaled JR.null][_delta JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_layerTimeScale this) jm_containsKey_1 _layer))
            (begin
            (jreturn _elapsed)))
        (when (not (JR.send (JR.get-field f_layerDeltas this) jm_containsKey_1 _layer))
            (begin
            (set! _scaled (JR.i32 (+ (JR.i64 (* _elapsed (JR.send (JR.get-field f_layerTimeScale this) jm_get_1 _layer))) (JR.send (JR.get-field f_layerRemainders this) jm_getOrDefault_2 _layer 0.0))))
            (set! _delta (JR.castIntegral 'LONG _scaled))
            (JR.send (JR.get-field f_layerRemainders this) jm_put_2 _layer (- _scaled (JR.toDouble _delta)))
            (JR.send (JR.get-field f_layerDeltas this) jm_put_2 _layer _delta)))
        (jreturn (JR.send (JR.get-field f_layerDeltas this) jm_get_1 _layer)))))
    (define/public (jm_open_0)
    (let ()
      (let/ec jreturn
        (JR.send (GDPointer.jm_getInstance_0) jm_watchButtons_0)
        (JR.set-field! f_sceneStarted this (not (JR.get-field f_opened this)))
        (JR.set-field! f_resumed this (JR.get-field f_opened this))
        (JR.set-field! f_opened this #t))))
    (define/public (jm_flash_4 _layer _behavior _kind _period)
    (let ([_group JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_flashes this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_flashes this) jm_put_2 _layer (HashMap.jnew_0))))
        (set! _group (JR.send (JR.get-field f_flashes this) jm_get_1 _layer))
        (when (not (JR.send _group jm_containsKey_1 _behavior))
            (begin
            (JR.send _group jm_put_2 _behavior (GDFlash.jnew_2 _kind _period))))
        (jreturn (JR.send _group jm_get_1 _behavior)))))
    (define/public (jm_updateFlash_5 _layer _behavior _kind _period _delta)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_flash_4 _layer _behavior _kind _period) jm_step_3 _layer this _delta))))
    (define/public (jm_childKeys_2 _scene _path)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_variables this) jm_childKeys_2 _scene _path)))))
    (define/public (jm_bindNestedChild_5 _scene _path _key _keyVariable _valueVariable)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_bindChild_5 _scene (JR.send (JR.get-field f_variables this) jm_get_2 _scene _path) _key _keyVariable _valueVariable)))))
    (define/public (jm_structureKeys_2 _structure _declared)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_variables this) jm_structureKeys_2 _structure _declared)))))
    (define/public (jm_childCount_2 _scene _name)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_variables this) jm_count_2 _scene _name)))))
    (define/public (jm_bindArrayChild_5 _scene _name _index _keyVariable _valueVariable)
    (let ([_children JR.null][_key JR.null])
      (let/ec jreturn
        (set! _children (JR.send (JR.get-field f_variables this) jm_get_2 _scene _name))
        (set! _key (JR.str _index))
        (when (not (JR.send (JR.get-field f_variables this) jm_has_2 _children _key))
            (begin
            (jreturn #f)))
        (when (not (= (string-length _keyVariable) 0))
            (begin
            (JR.send (JR.get-field f_variables this) jm_set_3 _scene _keyVariable _index)))
        (when (not (= (string-length _valueVariable) 0))
            (begin
            (JR.send (JR.get-field f_variables this) jm_set_3 _scene _valueVariable (JR.send (JR.get-field f_variables this) jm_get_2 _children _key))))
        (jreturn #t))))
    (define/public (jm_bindChild_5 _scene _structure _key _keyVariable _valueVariable)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_variables this) jm_has_2 _structure _key))
            (begin
            (jreturn #f)))
        (JR.send (JR.get-field f_variables this) jm_set_3 _scene _keyVariable _key)
        (JR.send (JR.get-field f_variables this) jm_set_3 _scene _valueVariable (JR.send (JR.get-field f_variables this) jm_get_2 _structure _key))
        (jreturn #t))))
    (define/public (jm_hasPhysics_0)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.send (JR.get-field f_worlds this) jm_isEmpty_0))))))
    (define/public (jm_jointConnector_1 _marker)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_jointConnectors this) jm_containsKey_1 _marker))
            (begin
            (JR.send (JR.get-field f_jointConnectors this) jm_put_2 _marker (GDJointConnector.jnew_0))))
        (jreturn (JR.send (JR.get-field f_jointConnectors this) jm_get_1 _marker)))))
    (define/public (jm_placeExternalLayout_5 _scene _game _layout _x _y)
    (let ([_priorX JR.null][_priorY JR.null])
      (let/ec jreturn
        (set! _priorX (JR.get-field f_externalX this))
        (set! _priorY (JR.get-field f_externalY this))
        (dynamic-wind void (lambda () (begin
            (JR.set-field! f_externalX this (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_readDecimal_3 _scene _game _x))))
            (JR.set-field! f_externalY this (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_readDecimal_3 _scene _game _y))))
            (JR.send _layout jm_process_0)))
            (lambda ()
            (JR.set-field! f_externalX this _priorX)
            (JR.set-field! f_externalY this _priorY))))))
    (define/public (jm_offsetExternalObject_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send _anyType jm_setX_1 (JR.i32 (+ (JR.send _anyType jm_X_0) (JR.get-field f_externalX this))))
        (JR.send _anyType jm_setY_1 (JR.i32 (+ (JR.send _anyType jm_Y_0) (JR.get-field f_externalY this)))))))
    (define/public (jm_physics_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_worlds this) jm_isEmpty_0)
            (begin
            (JR.send (JR.get-field f_worlds this) jm_add_1 (GDPhysicsWorld.jnew_0))))
        (jreturn (JR.send (JR.get-field f_worlds this) jm_get_1 0)))))
    (define/public (jm_physicsCoordinate_3 _layer _point _horizontal)
    (let ([_pixel JR.null][_origin JR.null][_util JR.null][_center JR.null])
      (let/ec jreturn
        (set! _pixel (if _horizontal (JR.send _point jm_getX_0) (JR.send _point jm_getY_0)))
        (set! _origin (if _horizontal (JR.get-field f_viewOriginX _layer) (JR.get-field f_viewOriginY _layer)))
        (when (= (JR.get-field f_viewZoom _layer) 1.0)
            (begin
            (jreturn (JR.toDouble (JR.i32 (+ _origin _pixel))))))
        (set! _util (GDUtil.jm_getInstance_0))
        (set! _center (* (JR.toDouble (if _horizontal (JR.send _util jm_SceneWindowWidth_0) (JR.send _util jm_SceneWindowHeight_0))) 0.5))
        (jreturn (+ (+ (JR.toDouble _origin) _center) (JR.fdiv (- (JR.toDouble _pixel) _center) (JR.get-field f_viewZoom _layer)))))))
    (define/public (jm_physicsPress_1 _layer)
    (let ([_start JR.null][_x JR.null][_y JR.null][_id JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_touchStarts this) (lambda (_id)
                (let/ec jcontinue
            (when (not (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _id))
                (begin
                (jcontinue (void))))
            (set! _start (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _id))
            (set! _x (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_physicsCoordinate_3 _layer _start #t))))
            (set! _y (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_physicsCoordinate_3 _layer _start #f))))
            (when (JR.send this jm_inside_3 _layer _x _y)
                (begin
                (jreturn _id)))))))
        (jreturn (GDInstructionState.jstatic_NO_PHYSICS_POINTER)))))
    (define/public (jm_physicsHeld_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _id)))))
    (define/public (jm_physicsPointer_4 _layer _id _start _horizontal)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_physicsCoordinate_3 _layer (if _start (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _id) (JR.send (JR.get-field f_touchPoints this) jm_get_1 _id)) _horizontal)))))
    (define/public (jm_pointerReleased_1 _button)
    (let ([_code JR.null])
      (let/ec jreturn
        (set! _code (if (JR.equalsIgnoreCase "Right" _button) 3 (if (JR.equalsIgnoreCase "Middle" _button) 2 1)))
        (jreturn (and (JR.send this jm_hasTouchEnded_0) (= (JR.get-field f_pressedButton this) _code))))))
    (define/public (jm_worldImage_1 _resource)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_worldImages this) jm_containsKey_1 _resource))
            (begin
            (JR.send (JR.get-field f_worldImages this) jm_put_2 _resource (vector (GDWorldImage.jnew_1 _resource)))))
        (jreturn (JR.send (JR.get-field f_worldImages this) jm_get_1 _resource)))))
    (define/public (jm_spriteEffect_6 _layer _resource _name _type _size _color)
    (let ([_base JR.null][_key JR.null])
      (let/ec jreturn
        (set! _base (JR.send this jm_worldImage_1 _resource))
        (when (not (Boolean.jm_parseBoolean_1 (JR.send (JR.send this jm_effects_1 _layer) jm_getOrDefault_2 _name "false")))
            (begin
            (JR.set-field! f_worldImage _layer _base)
            (jreturn (void))))
        (set! _key (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat _resource "/") _type) "/") (JR.float _size)) "/") _color))
        (when (not (JR.send (JR.get-field f_worldImages this) jm_containsKey_1 _key))
            (begin
            (JR.send (JR.get-field f_worldImages this) jm_put_2 _key (vector (JR.send (vector-ref _base 0) jm_filter_3 _type (JR.castIntegral 'INT (JR.round JR.d2l _size)) (GDInstruction.jm_tintColor_1 _color))))))
        (JR.set-field! f_worldImage _layer (JR.send (JR.get-field f_worldImages this) jm_get_1 _key)))))
    (define/public (jm_limitFollow_7 _layer _left _top _right _bottom _width _height)
    (let ([_limits JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_followLimits this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_followLimits this) jm_put_2 _layer (JR.newTypedArray #\I 0 7))))
        (set! _limits (JR.send (JR.get-field f_followLimits this) jm_get_1 _layer))
        (vector-set! _limits 0 _left)
        (vector-set! _limits 1 _top)
        (vector-set! _limits 2 _right)
        (vector-set! _limits 3 _bottom)
        (vector-set! _limits 4 _width)
        (vector-set! _limits 5 _height)
        (vector-set! _limits 6 (JR.castIntegral 'INT (JR.get-field f_frameIndex this))))))
    (define/public (jm_projectedOrigin_2 _layer _horizontal)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_followedViews this) jm_containsKey_1 _layer))
            (begin
            (jreturn 0)))
        (jreturn (if _horizontal (JR.send this jm_cameraLeft_1 _layer) (JR.send this jm_cameraTop_1 _layer))))))
    (define/public (jm_follow_12 _layers _halfWidth _halfHeight _elapsed _horizontal _vertical _offsetX _offsetY _left _right _up _down)
    (let ([_target JR.null][_name JR.null][_x JR.null][_y JR.null][_view JR.null][_limits JR.null])
      (let/ec jreturn
        (when (= (JR.send _layers jm_size_0) 0)
            (begin
            (jreturn (void))))
        (set! _target (JR.send _layers jm_get_1 0))
        (set! _name (JR.get-field f_gdLayerName (JR.get-field f_gdObject _target)))
        (set! _x (if _horizontal (- (+ (JR.toDouble (JR.send (JR.get-field f_gdObject _target) jm_CenterX_0)) _offsetX) (JR.toDouble _halfWidth)) (JR.toDouble 0)))
        (set! _y (if _vertical (- (+ (JR.toDouble (JR.send (JR.get-field f_gdObject _target) jm_CenterY_0)) _offsetY) (JR.toDouble _halfHeight)) (JR.toDouble 0)))
        (when (not (JR.send (JR.get-field f_followedViews this) jm_containsKey_1 _name))
            (begin
            (JR.send (JR.get-field f_followedViews this) jm_put_2 _name (JR.typedArray #\D (vector _x _y)))))
        (set! _view (JR.send (JR.get-field f_followedViews this) jm_get_1 _name))
        (vector-set! _view 0 (GDInstructionState.jm_followAxis_4 (vector-ref _view 0) _x (if (> (vector-ref _view 0) _x) _left _right) _elapsed))
        (vector-set! _view 1 (GDInstructionState.jm_followAxis_4 (vector-ref _view 1) _y (if (> (vector-ref _view 1) _y) _up _down) _elapsed))
        (when (and (JR.send (JR.get-field f_followLimits this) jm_containsKey_1 _name) (eq? (vector-ref (JR.send (JR.get-field f_followLimits this) jm_get_1 _name) 6) (JR.castIntegral 'INT (JR.get-field f_frameIndex this))))
            (begin
            (set! _limits (JR.send (JR.get-field f_followLimits this) jm_get_1 _name))
            (vector-set! _view 0 (JR.toDouble (GDInstruction.jm_clamp_4 (JR.castIntegral 'INT (JR.round JR.d2l (vector-ref _view 0))) (vector-ref _limits 0) (vector-ref _limits 2) (vector-ref _limits 4))))
            (vector-set! _view 1 (JR.toDouble (GDInstruction.jm_clamp_4 (JR.castIntegral 'INT (JR.round JR.d2l (vector-ref _view 1))) (vector-ref _limits 1) (vector-ref _limits 3) (vector-ref _limits 5))))))
        (JR.send this jm_projectView_3 _name (JR.castIntegral 'INT (JR.round JR.d2l (vector-ref _view 0))) (JR.castIntegral 'INT (JR.round JR.d2l (vector-ref _view 1)))))))
    (define/public (jm_easeView_5 _name _left _top _targetZoom _ratio)
    (let ([_view JR.null][_zoom JR.null])
      (let/ec jreturn
        (JR.set-field! f_groupCamera this #t)
        (when (not (JR.send (JR.get-field f_followedViews this) jm_containsKey_1 _name))
            (begin
            (JR.send (JR.get-field f_followedViews this) jm_put_2 _name (JR.typedArray #\D (vector (JR.toDouble (JR.send this jm_cameraLeft_1 _name)) (JR.toDouble (JR.send this jm_cameraTop_1 _name)))))))
        (set! _view (JR.send (JR.get-field f_followedViews this) jm_get_1 _name))
        (JR.update! (vector-ref _view 0) jold (+ jold (* (- _left (vector-ref _view 0)) _ratio)))
        (JR.update! (vector-ref _view 1) jold (+ jold (* (- _top (vector-ref _view 1)) _ratio)))
        (JR.send this jm_projectView_3 _name (JR.castIntegral 'INT (JR.round JR.d2l (vector-ref _view 0))) (JR.castIntegral 'INT (JR.round JR.d2l (vector-ref _view 1))))
        (set! _zoom (JR.send this jm_cameraZoom_1 _name))
        (JR.send this jm_setCameraZoom_2 _name (+ _zoom (* (- _targetZoom _zoom) _ratio))))))
    (define/public (jm_centerWorldView_3 _name _x _y)
    (let ([_view JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_followedViews this) jm_containsKey_1 _name))
            (begin
            (JR.send (JR.get-field f_followedViews this) jm_put_2 _name (JR.newTypedArray #\D 0.0 2))))
        (set! _view (JR.send (JR.get-field f_followedViews this) jm_get_1 _name))
        (vector-set! _view 0 (JR.toDouble _x))
        (vector-set! _view 1 (JR.toDouble _y))
        (JR.send this jm_projectView_3 _name _x _y))))
    (define/public (jm_projectView_3 _name _originX _originY)
    (let ([_item JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_cameraX this) jm_put_2 _name _originX)
        (JR.send (JR.get-field f_cameraY this) jm_put_2 _name _originY)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_layerManager this) jm_getSize_0))
                (let/ec jcontinue
            (when (is-a? (JR.send (JR.get-field f_layerManager this) jm_getLayerAt_1 _index) (GDGameLayer.jclassValue))
                (begin
                (set! _item (JR.send (JR.get-field f_layerManager this) jm_getLayerAt_1 _index))
                (when (equal? _name (JR.get-field f_gdLayerName (JR.get-field f_gdObject _item)))
                    (begin
                    (JR.set-field! f_viewOriginX _item _originX)
                    (JR.set-field! f_viewOriginY _item _originY)
                    (when (JR.send (JR.get-field f_dungeonLayers this) jm_contains_1 _name)
                        (begin
                        (JR.set-field! f_viewZoom _item (JR.send this jm_cameraZoom_1 _name)))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_reset_0)
    (let ([_layer JR.null])
      (let/ec jreturn
        (JR.update! (JR.get-field f_frameIndex this) jold (JR.i64 (+ jold 1)))
        (JR.send (JR.get-field f_touchSticks this) jm_clear_0)
        (JR.set-field! f_initialDepthChecked this #f)
        (JR.set-field! f_initialDepthPending this #f)
        (JR.set-field! f_selectorStart this (JR.i32 (- 1)))
        (JR.send (JR.get-field f_quests this) jm_reset_0)
        (JR.send (JR.get-field f_orbits this) jm_clear_0)
        (JR.send (JR.get-field f_sceneFractions this) jm_clear_0)
        (JR.send (JR.get-field f_attachments this) jm_clear_0)
        (JR.send (JR.get-field f_oscillations this) jm_clear_0)
        (JR.set-field! f_enabled (JR.get-field f_objectSwipe this) #f)
        (JR.set-field! f_active (JR.get-field f_objectSwipe this) #f)
        (JR.set-field! f_endFrame (JR.get-field f_objectSwipe this) (JR.i32 (- 1)))
        (JR.send (JR.get-field f_attracted this) jm_clear_0)
        (JR.set-field! f_enabled (JR.get-field f_swipe this) #f)
        (JR.set-field! f_active (JR.get-field f_swipe this) #f)
        (JR.set-field! f_endFrame (JR.get-field f_swipe this) (JR.i32 (- 1)))
        (JR.set-field! f_start (JR.get-field f_swipe this) 0)
        (JR.set-field! f_end (JR.get-field f_swipe this) 0)
        (JR.set-field! f_x (JR.get-field f_swipe this) (JR.assign! (JR.get-field f_lastX (JR.get-field f_swipe this)) 0))
        (JR.set-field! f_y (JR.get-field f_swipe this) (JR.assign! (JR.get-field f_lastY (JR.get-field f_swipe this)) 0))
        (JR.set-field! f_layer (JR.get-field f_swipe this) "")
        (JR.set-field! f_groupCamera this #f)
        (JR.send (JR.get-field f_followedViews this) jm_clear_0)
        (JR.send (JR.get-field f_followLimits this) jm_clear_0)
        (JR.send (JR.get-field f_worldImages this) jm_clear_0)
        (JR.send (JR.get-field f_noise this) jm_setSeed_1 0)
        (JR.send (JR.get-field f_noiseFrequencies this) jm_clear_0)
        (JR.send (JR.get-field f_noiseOctaves this) jm_clear_0)
        (JR.send (JR.get-field f_fieldPaths this) jm_clear_0)
        (JR.send (JR.get-field f_strokeLayers this) jm_clear_0)
        (JR.send (JR.get-field f_noisePersistence this) jm_clear_0)
        (JR.send (JR.get-field f_noiseLacunarity this) jm_clear_0)
        (JR.set-field! f_cameraPitch this 0.0)
        (JR.set-field! f_cameraYaw this 0.0)
        (JR.set-field! f_hasViewRay this #f)
        (JR.send (JR.get-field f_switches this) jm_clear_0)
        (JR.send (JR.get-field f_previousSwitches this) jm_clear_0)
        (JR.set-field! f_selectedTool this "None")
        (JR.send (JR.get-field f_shadows this) jm_clear_0)
        (JR.send (JR.get-field f_panelControls this) jm_reset_0)
        (JR.send (JR.get-field f_joystickPads this) jm_clear_0)
        (JR.send (JR.get-field f_stickAngles this) jm_clear_0)
        (JR.send (JR.get-field f_eventForces this) jm_reset_0)
        (JR.send (JR.get-field f_sliderValues this) jm_clear_0)
        (JR.send (JR.get-field f_sliderMaximum this) jm_clear_0)
        (JR.send (JR.get-field f_controlPointers this) jm_clear_0)
        (JR.send (JR.get-field f_viewControls this) jm_clear_0)
        (JR.set-field! f_sampled this #f)
        (JR.send (JR.get-field f_disabledBehaviors this) jm_clear_0)
        (JR.send (JR.get-field f_lights this) jm_reset_0)
        (JR.send (JR.get-field f_topDown this) jm_reset_0)
        (JR.send (JR.get-field f_roomCamera this) jm_reset_0)
        (JR.send (JR.get-field f_unitSelection this) jm_reset_0)
        (JR.send (JR.get-field f_sliderNumbers this) jm_clear_0)
        (JR.send (JR.get-field f_paths this) jm_clear_0)
        (JR.send (JR.get-field f_navigation this) jm_clear_0)
        (JR.send (JR.get-field f_spritePoints this) jm_clear_0)
        (JR.send (JR.get-field f_reflections this) jm_clear_0)
        (JR.send (JR.get-field f_releasedGroups this) jm_clear_0)
        (JR.send (JR.get-field f_stacks this) jm_clear_0)
        (JR.send (JR.get-field f_dialogs this) jm_clear_0)
        (JR.send (JR.get-field f_bombCandidates this) jm_clear_0)
        (JR.send (JR.get-field f_flipNames this) jm_clear_0)
        (JR.send (JR.get-field f_flashes this) jm_clear_0)
        (JR.send (JR.get-field f_platforms this) jm_reset_0)
        (JR.send (JR.get-field f_hedgehog this) jm_reset_0)
        (JR.send (JR.get-field f_worlds this) jm_clear_0)
        (JR.update! (JR.get-field f_generation this) jold (JR.i32 (+ jold 1)))
        (JR.set-field! f_opened this #f)
        (JR.set-field! f_resumed this #f)
        (JR.set-field! f_touchStarted this #f)
        (JR.send (JR.get-field f_touchStarts this) jm_clear_0)
        (JR.send (JR.get-field f_touchEnds this) jm_clear_0)
        (JR.send (JR.get-field f_dropped this) jm_clear_0)
        (JR.send (JR.get-field f_eventNumbers this) jm_clear_0)
        (JR.send (JR.get-field f_clickStarts this) jm_clear_0)
        (JR.send (JR.get-field f_clickEnds this) jm_clear_0)
        (JR.set-field! f_clickedObject this "")
        (JR.set-field! f_timeScale this 1.0)
        (JR.send (JR.get-field f_drags this) jm_clear_0)
        (JR.send (JR.get-field f_dragOrigins this) jm_clear_0)
        (JR.send (JR.get-field f_dragReturns this) jm_clear_0)
        (JR.send (JR.get-field f_cancelledDrags this) jm_clear_0)
        (JR.send (JR.get-field f_touchPoints this) jm_clear_0)
        (JR.send (JR.get-field f_relativePointer this) jm_reset_0)
        (JR.send (JR.get-field f_down this) jm_clear_0)
        (JR.send (JR.get-field f_heldEvents this) jm_clear_0)
        (JR.send (JR.get-field f_pressed this) jm_clear_0)
        (JR.send (JR.get-field f_released this) jm_clear_0)
        (JR.send (JR.get-field f_releasedControllers this) jm_clear_0)
        (JR.send (JR.get-field f_controllerPresses this) jm_clear_0)
        (JR.send (JR.get-field f_controllerReleases this) jm_clear_0)
        (JR.send (JR.get-field f_heldButtons this) jm_clear_0)
        (JR.send (JR.get-field f_controllerDown this) jm_clear_0)
        (JR.set-field! f_sceneStarted this #f)
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_originalColors this) jm_keySet_0) (lambda (_layer)
                (let/ec jcontinue
            (JR.set-field! f_basicColor (JR.get-field f_gdObject _layer) (JR.send (JR.get-field f_originalColors this) jm_get_1 _layer))
            (JR.send _layer jm_setBasicColor_1 (JR.get-field f_basicColor (JR.get-field f_gdObject _layer)))))))
        (JR.send (JR.get-field f_originalColors this) jm_clear_0)
        (JR.send (JR.get-field f_effects this) jm_clear_0)
        (JR.send (JR.get-field f_cameraZooms this) jm_clear_0)
        (JR.send (JR.get-field f_dungeonLayers this) jm_clear_0)
        (JR.send (JR.get-field f_layersVisible this) jm_clear_0)
        (JR.send (JR.get-field f_spawners this) jm_clear_0)
        (JR.send (JR.get-field f_linkMotion this) jm_clear_0)
        (JR.send (JR.get-field f_cameraAngles this) jm_clear_0)
        (JR.send (JR.get-field f_cameraX this) jm_clear_0)
        (JR.send (JR.get-field f_cameraY this) jm_clear_0)
        (JR.send (JR.get-field f_tweens this) jm_clear_0)
        (JR.send (JR.get-field f_layerTimeScale this) jm_clear_0)
        (JR.send (JR.get-field f_layerDeltas this) jm_clear_0)
        (JR.send (JR.get-field f_layerRemainders this) jm_clear_0)
        (JR.set-field! f_sceneRemainder this 0.0)
        (JR.send this jm_listenForOrientation_1 #f)
        (JR.send (JR.get-field f_saves this) jm_clear_0)
        (JR.send (JR.get-field f_flock this) jm_clear_0)
        (JR.send (JR.get-field f_titleClicks this) jm_clear_0)
        (JR.send (JR.get-field f_vibration this) jm_stop_0)
        (JR.set-field! f_sceneMillis this 0)
        (JR.send (JR.get-field f_jointConnectors this) jm_clear_0)
        (JR.set-field! f_cursorSampleFrame this (JR.i32 (- 1)))
        (JR.set-field! f_lastCursorMotion this 0)
        (JR.set-field! f_cursorX this 0)
        (JR.set-field! f_cursorY this 0)
        (JR.send (JR.get-field f_frameTimes this) jm_clear_0)
        (JR.set-field! f_framesPerSecond this 0.0)
        (JR.synchronized this (lambda () (void)
            (JR.send (JR.get-field f_deferred this) jm_clear_0)))
        (JR.send (JR.get-field f_timerStarts this) jm_clear_0)
        (JR.send (JR.get-field f_pausedTimers this) jm_clear_0)
        (JR.send (JR.get-field f_pressedPoints this) jm_clear_0)
        (JR.send (JR.get-field f_objectTimers this) jm_clear_0)
        (JR.send (JR.get-field f_storage this) jm_clear_0)
        (JR.send (JR.get-field f_fades this) jm_clear_0)
        (JR.send (JR.get-field f_responses this) jm_clear_0)
        (JR.send (JR.get-field f_variables this) jm_reset_0))))
    (define/public (jm_polledLetterMask_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_polledLetters this)))))
    (define/public (jm_lastPressedKey_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_polledLetters this (JR.i32 (- (JR.i32 (arithmetic-shift 1 (bitwise-and 26 31))) 1)))
        (when (not (JR.get-field f_keySeen this))
            (begin
            (jreturn "")))
        (when (= (JR.get-field f_lastPressedCode this) (Canvas.jstatic_UP))
            (begin
            (jreturn "Up")))
        (when (= (JR.get-field f_lastPressedCode this) (Canvas.jstatic_DOWN))
            (begin
            (jreturn "Down")))
        (when (= (JR.get-field f_lastPressedCode this) (Canvas.jstatic_LEFT))
            (begin
            (jreturn "Left")))
        (when (= (JR.get-field f_lastPressedCode this) (Canvas.jstatic_RIGHT))
            (begin
            (jreturn "Right")))
        (when (= (JR.get-field f_lastPressedCode this) 32)
            (begin
            (jreturn "Space")))
        (when (not (JR.null? (JR.get-field f_abCanvas (ABToGBUtil.jm_getInstance_0))))
            (begin
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_unmapped (JR.caughtThrowable jerror)])
                (void)))])
                (jreturn (JR.send (JR.get-field f_abCanvas (ABToGBUtil.jm_getInstance_0)) jm_getKeyName_1 (JR.get-field f_lastPressedCode this))))))
        (jreturn (JR.charString (JR.castIntegral 'CHAR (JR.get-field f_lastPressedCode this)))))))
    (define/public (jm_gamepadButtonState_6 _player _controller _layout _button _id _held)
    (let ()
      (let/ec jreturn
        (if _held
            (begin
            (JR.send this jm_gamepadButton_5 _player _controller _layout _button _id))
            (when (and (JR.send (JR.get-field f_controllerDown this) jm_containsKey_1 _player) (JR.send (JR.send (JR.get-field f_controllerDown this) jm_get_1 _player) jm_remove_1 _id))
            (begin
            (JR.send (JR.get-field f_releasedControllers this) jm_add_1 _player)
            (JR.send (JR.send (JR.get-field f_heldButtons this) jm_get_1 _player) jm_remove_1 _button)
            (when (not (JR.send (JR.get-field f_controllerReleases this) jm_containsKey_1 _player))
                (begin
                (JR.send (JR.get-field f_controllerReleases this) jm_put_2 _player (HashSet.jnew_0))))
            (JR.send (JR.send (JR.get-field f_controllerReleases this) jm_get_1 _player) jm_add_1 _button)))))))
    (define/public (jm_gamepadCount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_controllerNames this) jm_size_0)))))
    (define/public (jm_buttonHeld_2 _player _button)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_heldButtons this) jm_containsKey_1 _player) (if (= (string-length _button) 0) (not (JR.send (JR.send (JR.get-field f_heldButtons this) jm_get_1 _player) jm_isEmpty_0)) (JR.send (JR.send (JR.get-field f_heldButtons this) jm_get_1 _player) jm_contains_1 _button)))))))
    (define/public (jm_buttonReleased_2 _player _button)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_controllerReleases this) jm_containsKey_1 _player) (JR.send (JR.send (JR.get-field f_controllerReleases this) jm_get_1 _player) jm_contains_1 _button))))))
    (define/public (jm_stick_3 _player _name _angle)
    (let ([_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _x (JR.send this jm_axisValue_3 _player _name "Horizontal"))
        (set! _y (JR.send this jm_axisValue_3 _player _name "Vertical"))
        (jreturn (if _angle (toDegrees (atan2 _y _x)) (min 1 (sqrt (+ (* _x _x) (* _y _y)))))))))
    (define/public (jm_anyGamepadButtonReleased_1 _player)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_releasedControllers this) jm_contains_1 _player)))))
    (define/public (jm_gamepadJustPressed_2 _player _button)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_controllerPresses this) jm_containsKey_1 _player) (JR.send (JR.send (JR.get-field f_controllerPresses this) jm_get_1 _player) jm_contains_1 _button))))))
    (define/public (jm_gamepadButton_5 _player _controller _layout _button _id)
    (let ()
      (let/ec jreturn
        (JR.send this jm_gamepadButton_4 _player _controller _layout _button)
        (JR.send (JR.get-field f_lastButtonIds this) jm_put_2 _player _id)
        (when (not (JR.send (JR.get-field f_controllerDown this) jm_containsKey_1 _player))
            (begin
            (JR.send (JR.get-field f_controllerDown this) jm_put_2 _player (HashSet.jnew_0))))
        (when (JR.send (JR.send (JR.get-field f_controllerDown this) jm_get_1 _player) jm_add_1 _id)
            (begin
            (when (not (JR.send (JR.get-field f_heldButtons this) jm_containsKey_1 _player))
                (begin
                (JR.send (JR.get-field f_heldButtons this) jm_put_2 _player (HashSet.jnew_0))))
            (JR.send (JR.send (JR.get-field f_heldButtons this) jm_get_1 _player) jm_add_1 _button)
            (when (not (JR.send (JR.get-field f_controllerPresses this) jm_containsKey_1 _player))
                (begin
                (JR.send (JR.get-field f_controllerPresses this) jm_put_2 _player (HashSet.jnew_0))))
            (JR.send (JR.send (JR.get-field f_controllerPresses this) jm_get_1 _player) jm_add_1 _button))))))
    (define/public (jm_lastButtonId_1 _player)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_lastButtonIds this) jm_getOrDefault_2 _player (JR.i32 (- 1)))))))
    (define/public (jm_gamepadStick_5 _player _controller _right _x _y)
    (let ([_axes JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_controllerNames this) jm_put_2 _player _controller)
        (when (not (JR.send (JR.get-field f_stickPositions this) jm_containsKey_1 _player))
            (begin
            (JR.send (JR.get-field f_stickPositions this) jm_put_2 _player (JR.newTypedArray #\F 0.0 4))))
        (set! _axes (JR.send (JR.get-field f_stickPositions this) jm_get_1 _player))
        (set! _index (if _right 2 0))
        (vector-set! _axes _index (max (JR.i32 (- 1)) (min 1 _x)))
        (vector-set! _axes (JR.i32 (+ _index 1)) (max (JR.i32 (- 1)) (min 1 _y))))))
    (define/public (jm_axisValue_3 _player _stick _direction)
    (let ([_axes JR.null][_index JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_stickPositions this) jm_containsKey_1 _player))
            (begin
            (jreturn 0.0)))
        (set! _axes (JR.send (JR.get-field f_stickPositions this) jm_get_1 _player))
        (set! _index (if (JR.equalsIgnoreCase "right" _stick) 2 0))
        (when (JR.equalsIgnoreCase "horizontal" _direction)
            (begin
            (jreturn (vector-ref _axes _index))))
        (when (JR.equalsIgnoreCase "vertical" _direction)
            (begin
            (jreturn (vector-ref _axes (JR.i32 (+ _index 1))))))
        (when (JR.equalsIgnoreCase "left" _direction)
            (begin
            (jreturn (max 0 (- (vector-ref _axes _index))))))
        (when (JR.equalsIgnoreCase "right" _direction)
            (begin
            (jreturn (max 0 (vector-ref _axes _index)))))
        (when (JR.equalsIgnoreCase "up" _direction)
            (begin
            (jreturn (max 0 (- (vector-ref _axes (JR.i32 (+ _index 1))))))))
        (when (JR.equalsIgnoreCase "down" _direction)
            (begin
            (jreturn (max 0 (vector-ref _axes (JR.i32 (+ _index 1)))))))
        (jreturn 0.0))))
    (define/public (jm_gamepadButton_4 _player _controller _layout _button)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_controllerNames this) jm_put_2 _player _controller)
        (when (not (JR.send (JR.get-field f_controllerButtons this) jm_containsKey_1 _player))
            (begin
            (JR.send (JR.get-field f_controllerButtons this) jm_put_2 _player (HashMap.jnew_0))))
        (JR.send (JR.send (JR.get-field f_controllerButtons this) jm_get_1 _player) jm_put_2 _layout _button))))
    (define/public (jm_disconnectGamepad_1 _player)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_lastButtonIds this) jm_remove_1 _player)
        (JR.send (JR.get-field f_controllerDown this) jm_remove_1 _player)
        (JR.send (JR.get-field f_controllerPresses this) jm_remove_1 _player)
        (JR.send (JR.get-field f_controllerReleases this) jm_remove_1 _player)
        (JR.send (JR.get-field f_heldButtons this) jm_remove_1 _player)
        (JR.send (JR.get-field f_releasedControllers this) jm_remove_1 _player)
        (JR.send (JR.get-field f_stickPositions this) jm_remove_1 _player)
        (JR.send (JR.get-field f_controllerNames this) jm_remove_1 _player)
        (JR.send (JR.get-field f_controllerButtons this) jm_remove_1 _player))))
    (define/public (jm_gamepadType_1 _player)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_controllerNames this) jm_getOrDefault_2 _player "")))))
    (define/public (jm_lastGamepadButton_2 _player _layout)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_controllerButtons this) jm_containsKey_1 _player))
            (begin
            (jreturn "")))
        (jreturn (JR.send (JR.send (JR.get-field f_controllerButtons this) jm_get_1 _player) jm_getOrDefault_2 _layout "")))))
    (define/public (jm_updateTextEntries_1 _entries)
    (let ([_entry JR.null][_code JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _entries jm_size_0))
                (let/ec jcontinue
            (set! _entry (JR.send _entries jm_get_1 _index))
            (when (not (JR.get-field f_textEntryActive _entry))
                (begin
                (JR.set-field! f_textEntryActive _entry #t)
                (JR.set-field! f_textEntryValue _entry "")
                (jcontinue (void))))
            (let/ec jbreak (JR.forEach (JR.get-field f_pressed this) (lambda (_code)
                    (let/ec jcontinue
                (if (and (= _code 8) (not (JR.send (JR.get-field f_textEntryValue _entry) jm_isEmpty_0)))
                    (begin
                    (JR.set-field! f_textEntryValue _entry (JR.send (JR.get-field f_textEntryValue _entry) jm_substring_2 0 (JR.i32 (- (JR.valueCall (JR.get-field f_textEntryValue _entry) 'jm_length_0) 1)))))
                    (when (and (>= _code 32) (<= _code 126))
                    (begin
                    (JR.update! (JR.get-field f_textEntryValue _entry) jold (JR.concat jold (JR.charString (JR.castIntegral 'CHAR _code))))))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_key_2 _code _held)
    (let ()
      (let/ec jreturn
        (if _held
            (begin
            (when (JR.send (JR.get-field f_down this) jm_add_1 _code)
                (begin
                (JR.send (JR.get-field f_pressed this) jm_add_1 _code)
                (JR.set-field! f_lastPressedCode this _code)
                (JR.set-field! f_keySeen this #t))))
            (begin
            (when (JR.send (JR.get-field f_down this) jm_remove_1 _code)
                (begin
                (JR.send (JR.get-field f_released this) jm_add_1 _code))))))))
    (define/public (jm_justPressed_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_hasKey_2 (JR.get-field f_pressed this) _name)))))
    (define/public (jm_held_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_hasKey_2 (JR.get-field f_down this) _name)))))
    (define/public (jm_anyKeyPressed_0)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.send (JR.get-field f_down this) jm_isEmpty_0))))))
    (define/public (jm_anyKeyReleased_0)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.send (JR.get-field f_released this) jm_isEmpty_0))))))
    (define/public (jm_justReleased_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_hasKey_2 (JR.get-field f_released this) _name)))))
    (define/public (jm_pollsPhysicalKey_1 _code)
    (let ()
      (let/ec jreturn
        (jreturn (or (and (= _code 32) (JR.get-field f_pollsSpace this)) (and (= _code 17) (JR.get-field f_pollsControl this)))))))
    (define/public (jm_hasKey_2 _keys _name)
    (let ([_letter JR.null][_code JR.null])
      (let/ec jreturn
        (when (= (string-length _name) 1)
            (begin
            (set! _letter (Character.jm_toUpperCase_1 (JR.charAt _name 0)))
            (when (and (>= _letter (char->integer #\A)) (<= _letter (char->integer #\Z)))
                (begin
                (JR.update! (JR.get-field f_polledLetters this) jold (bitwise-ior jold (JR.i32 (arithmetic-shift 1 (bitwise-and (JR.i32 (- _letter (char->integer #\A))) 31)))))))))
        (when (JR.equalsIgnoreCase "Add" _name)
            (begin
            (jreturn (or (JR.send _keys jm_contains_1 107) (JR.send _keys jm_contains_1 43)))))
        (when (JR.equalsIgnoreCase "Subtract" _name)
            (begin
            (jreturn (or (JR.send _keys jm_contains_1 109) (JR.send _keys jm_contains_1 45)))))
        (when (or (JR.equalsIgnoreCase "LShift" _name) (JR.equalsIgnoreCase "RShift" _name))
            (begin
            (jreturn (JR.send _keys jm_contains_1 16))))
        (when (JR.equalsIgnoreCase "LControl" _name)
            (begin
            (JR.set-field! f_pollsControl this #t)
            (jreturn (JR.send _keys jm_contains_1 17))))
        (when (or (JR.equalsIgnoreCase "Back" _name) (JR.equalsIgnoreCase "Backspace" _name))
            (begin
            (jreturn (JR.send _keys jm_contains_1 8))))
        (when (and (and (= (string-length _name) 4) (JR.startsWith _name "Num")) (Character.jm_isDigit_1 (JR.charAt _name 3)))
            (begin
            (jreturn (JR.send _keys jm_contains_1 (JR.castIntegral 'INT (JR.charAt _name 3))))))
        (when (and (and (= (string-length _name) 7) (JR.startsWith _name "Numpad")) (Character.jm_isDigit_1 (JR.charAt _name 6)))
            (begin
            (jreturn (JR.send _keys jm_contains_1 (JR.castIntegral 'INT (JR.charAt _name 6))))))
        (when (JR.equalsIgnoreCase "Escape" _name)
            (begin
            (jreturn (JR.send _keys jm_contains_1 27))))
        (when (JR.equalsIgnoreCase "Delete" _name)
            (begin
            (jreturn (JR.send _keys jm_contains_1 127))))
        (when (JR.equalsIgnoreCase "Space" _name)
            (begin
            (JR.set-field! f_pollsSpace this #t)
            (jreturn (JR.send _keys jm_contains_1 32))))
        (when (JR.equalsIgnoreCase "Up" _name)
            (begin
            (jreturn (JR.send _keys jm_contains_1 (Canvas.jstatic_UP)))))
        (when (JR.equalsIgnoreCase "Down" _name)
            (begin
            (jreturn (JR.send _keys jm_contains_1 (Canvas.jstatic_DOWN)))))
        (when (JR.equalsIgnoreCase "Left" _name)
            (begin
            (jreturn (JR.send _keys jm_contains_1 (Canvas.jstatic_LEFT)))))
        (when (JR.equalsIgnoreCase "Right" _name)
            (begin
            (jreturn (JR.send _keys jm_contains_1 (Canvas.jstatic_RIGHT)))))
        (when (or (or (JR.equalsIgnoreCase "Return" _name) (JR.equalsIgnoreCase "NumpadReturn" _name)) (JR.equalsIgnoreCase "Fire" _name))
            (begin
            (jreturn (JR.send _keys jm_contains_1 (Canvas.jstatic_KEY_NUM0)))))
        (let/ec jbreak (JR.forEach _keys (lambda (_code)
                (let/ec jcontinue
            (when (and (= (string-length _name) 1) (eq? (Character.jm_toLowerCase_1 (JR.castIntegral 'CHAR (JR.i32 (JR.toIntegral _code)))) (Character.jm_toLowerCase_1 (JR.charAt _name 0))))
                (begin
                (jreturn #t)))
            (when (and (and (= (string-length _name) 1) (>= _code 32)) (<= _code 126))
                (begin
                (jcontinue (void))))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_unmapped (JR.caughtThrowable jerror)])
                (void)))])
                (when (and (not (JR.null? (JR.get-field f_abCanvas (ABToGBUtil.jm_getInstance_0)))) (JR.equalsIgnoreCase _name (JR.send (JR.get-field f_abCanvas (ABToGBUtil.jm_getInstance_0)) jm_getKeyName_1 _code)))
                    (begin
                    (jreturn #t))))))))
        (jreturn #f))))
    (define/public (jm_beginLinkedPress_7 _scene _sourceName _targetName _pointerId _slots _sourceSlot _targetSlot)
    (let ([_sources JR.null][_targets JR.null][_source JR.null][_target JR.null][_index JR.null])
      (let/ec jreturn
        (when (or (not (JR.send (JR.get-field f_pressedPoints this) jm_containsKey_1 _pointerId)) (not (JR.send (JR.get-field f_touchPoints this) jm_containsKey_1 _pointerId)))
            (begin
            (jreturn #f)))
        (set! _sources (ArrayList.jnew_0))
        (JR.send (JR.get-field f_variables this) jm_collect_3 _scene _sourceName _sources)
        (set! _targets (ArrayList.jnew_0))
        (JR.send (JR.get-field f_variables this) jm_collect_3 _scene _targetName _targets)
        (begin
            (set! _index (JR.i32 (- (JR.send _sources jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _source (JR.send _sources jm_get_1 _index))
            (when (or (or (or (or (JR.send _source jm_isDestroyed_0) (not (JR.send _source jm_isVisible_0))) (not (JR.get-field f_sceneLayerVisible _source))) (not (JR.send this jm_inside_2 _source (JR.send (JR.get-field f_pressedPoints this) jm_get_1 _pointerId)))) (not (JR.send this jm_inside_2 _source (JR.send (JR.get-field f_touchPoints this) jm_get_1 _pointerId))))
                (begin
                (jcontinue (void))))
            (let/ec jbreak (JR.forEach _targets (lambda (_target)
                    (let/ec jcontinue
                (when (or (JR.send _target jm_isDestroyed_0) (not (or (JR.send (JR.get-field f_linkedGDGameLayerList _source) jm_contains_1 _target) (JR.send (JR.get-field f_linkedGDGameLayerList _target) jm_contains_1 _source))))
                    (begin
                    (jcontinue (void))))
                (JR.send (JR.get-field f_linkedPresses this) jm_push_1 (GDInstructionState_LinkedPress.jnew_4 _slots _sourceSlot _targetSlot (JR.get-field f_releasedGroups this)))
                (JR.send (JR.get-field f_releasedGroups this) jm_put_2 _sourceName _source)
                (JR.send (JR.get-field f_releasedGroups this) jm_put_2 _targetName _target)
                (vector-set! _slots _sourceSlot _source)
                (vector-set! _slots _targetSlot _target)
                (jreturn #t)))))
            (jreturn #f))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_endLinkedPress_0)
    (let ([_saved JR.null])
      (let/ec jreturn
        (set! _saved (JR.send (JR.get-field f_linkedPresses this) jm_pop_0))
        (vector-set! (JR.get-field f_slots _saved) (JR.get-field f_sourceSlot _saved) (JR.get-field f_previousSource _saved))
        (vector-set! (JR.get-field f_slots _saved) (JR.get-field f_targetSlot _saved) (JR.get-field f_previousTarget _saved))
        (JR.send (JR.get-field f_releasedGroups this) jm_clear_0)
        (JR.send (JR.get-field f_releasedGroups this) jm_putAll_1 (JR.get-field f_previousPicks _saved)))))
    (define/public (jm_pickPressedGroup_4 _scene _game _group _button)
    (let ([_start JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_pointerDown_1 _button))
            (begin
            (jreturn #f)))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_pressedPoints this) jm_values_0) (lambda (_start)
                (let/ec jcontinue
            (when (JR.send this jm_pickGroupAt_5 _scene _game _group (JR.send _start jm_getX_0) (JR.send _start jm_getY_0))
                (begin
                (jreturn #t)))))))
        (jreturn #f))))
    (define/public (jm_pickGroupAt_5 _scene _game _group _x _y)
    (let ([_objects JR.null][_rectangles JR.null][_anyType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _objects (ArrayList.jnew_0))
        (JR.send (JR.get-field f_variables this) jm_collect_3 _scene _group _objects)
        (when (JR.send _objects jm_isEmpty_0)
            (begin
            (JR.send (JR.get-field f_variables this) jm_collect_3 _game _group _objects)))
        (set! _rectangles (RectangleCollisionUtil.jm_getInstance_0))
        (begin
            (set! _index (JR.i32 (- (JR.send _objects jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _anyType (JR.send _objects jm_get_1 _index))
            (when (and (and (and (not (JR.send _anyType jm_isDestroyed_0)) (JR.send this jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _anyType)))) (JR.send _rectangles jm_isInside_6 (JR.send _anyType jm_getXP_0) (JR.send _anyType jm_getYP_0) (JR.send _anyType jm_getX2_0) (JR.send _anyType jm_getY2_0) (JR.send this jm_groupCoordinate_3 _anyType _x #t) (JR.send this jm_groupCoordinate_3 _anyType _y #f))) (or (not (JR.send (JR.get-field f_releasedGroups this) jm_containsKey_1 _group)) (< (JR.send (JR.send (JR.get-field f_releasedGroups this) jm_get_1 _group) jm_getZP_0) (JR.send _anyType jm_getZP_0))))
                (begin
                (JR.send (JR.get-field f_releasedGroups this) jm_put_2 _group _anyType))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn (JR.send (JR.get-field f_releasedGroups this) jm_containsKey_1 _group)))))
    (define/public (jm_groupPick_1 _group)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_releasedGroups this) jm_get_1 _group)))))
    (define/public (jm_endGroupPick_1 _group)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_releasedGroups this) jm_remove_1 _group))))
    (define/public (jm_deleteGroupPick_1 _group)
    (let ([_picked JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_releasedGroups this) jm_containsKey_1 _group))
            (begin
            (jreturn #f)))
        (set! _picked (JR.send (JR.get-field f_releasedGroups this) jm_get_1 _group))
        (when (not (JR.send _picked jm_isDestroyed_0))
            (begin
            (JR.send _picked jm_setDestroyed_1 #t)))
        (jreturn #t))))
    (define/public (jm_pickAt_3 _layers _x _y)
    (let ([_rectangles JR.null][_selected JR.null][_top JR.null][_layer JR.null][_i JR.null])
      (let/ec jreturn
        (set! _rectangles (RectangleCollisionUtil.jm_getInstance_0))
        (set! _selected (JR.i32 (- 1)))
        (set! _top (Integer.jstatic_MIN_VALUE))
        (begin
            (set! _i (JR.i32 (- (JR.send _layers jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _i 0)
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (and (and (and (JR.send this jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))) (or (< _selected 0) (> (JR.send _layer jm_getZP_0) _top))) (not (JR.send _layer jm_isDestroyed_0))) (JR.send _rectangles jm_isInside_6 (JR.send _layer jm_getXP_0) (JR.send _layer jm_hitTop_0) (JR.send _layer jm_getX2_0) (JR.send _layer jm_hitBottom_0) (JR.send this jm_groupCoordinate_3 _layer _x #t) (JR.send this jm_groupCoordinate_3 _layer _y #f)))
                (begin
                (set! _selected _i)
                (set! _top (JR.send _layer jm_getZP_0)))))
                (set! _i (JR.i32 (- _i 1))) (jloop)))))
        (jreturn _selected))))
    (define/public (jm_selectedLayers_3 _scene _name _node)
    (let ([_layers JR.null])
      (let/ec jreturn
        (set! _layers (ArrayList.jnew_0))
        (JR.send (JR.get-field f_variables this) jm_collect_3 _scene _name _layers)
        (JR.send (JR.send this jm_picks_1 _node) jm_restrict_1 _layers)
        (jreturn (JR.send _layers jm_toArray_1 (JR.newArray JR.null 0))))))
    (define/public (jm_picks_1 _node)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_instancePicks this) jm_containsKey_1 _node))
            (begin
            (JR.send (JR.get-field f_instancePicks this) jm_put_2 _node (GDInstanceSelection.jnew_0))))
        (jreturn (JR.send (JR.get-field f_instancePicks this) jm_get_1 _node)))))
    (define/public (jm_isPicked_2 _node _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send this jm_picks_1 _node) jm_includes_1 _layer)))))
    (define/public (jm_pickedLayer_3 _scene _name _node)
    (let ([_candidates JR.null][_layer JR.null])
      (let/ec jreturn
        (set! _candidates (ArrayList.jnew_0))
        (JR.send (JR.get-field f_variables this) jm_collect_3 _scene _name _candidates)
        (let/ec jbreak (JR.forEach _candidates (lambda (_layer)
                (let/ec jcontinue
            (when (JR.send this jm_isPicked_2 _node _layer)
                (begin
                (jreturn _layer)))))))
        (raise (JR.newException "IllegalStateException" (JR.concat "No selected instance of " _name))))))
    (define/public (jm_finishFrame_0)
    (let ([_selection JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_cancelledDrags this) jm_clear_0)
        (JR.send (JR.get-field f_relativePointer this) jm_finishFrame_0)
        (JR.send (JR.get-field f_nearestByNode this) jm_clear_0)
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_instancePicks this) jm_values_0) (lambda (_selection)
                (let/ec jcontinue
            (JR.send _selection jm_reset_0)))))
        (JR.set-field! f_touchStarted this #f)
        (JR.send (JR.get-field f_touchStarts this) jm_clear_0)
        (JR.send (JR.get-field f_touchEnds this) jm_clear_0)
        (JR.send (JR.get-field f_dropped this) jm_clear_0)
        (JR.send (JR.get-field f_eventNumbers this) jm_clear_0)
        (JR.send (JR.get-field f_clickStarts this) jm_clear_0)
        (JR.send (JR.get-field f_clickEnds this) jm_clear_0)
        (JR.set-field! f_clickedObject this "")
        (JR.set-field! f_resumed this #f)
        (JR.send (JR.get-field f_pressed this) jm_clear_0)
        (JR.send (JR.get-field f_released this) jm_clear_0)
        (JR.send (JR.get-field f_releasedControllers this) jm_clear_0)
        (JR.send (JR.get-field f_controllerPresses this) jm_clear_0)
        (JR.send (JR.get-field f_controllerReleases this) jm_clear_0)
        (JR.set-field! f_sceneStarted this #f))))
    (define/public (jm_setLoopIndex_2 _key _index)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_eventNumbers this) jm_put_2 _key (JR.toDouble _index)))))
    (define/public (jm_eventNumber_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (JR.valueCall (JR.send (JR.get-field f_eventNumbers this) jm_getOrDefault_2 _key 0.0) 'jm_intValue_0)))))
    (define/public (jm_structureNumber_3 _array _index _key)
    (let ([_path JR.null])
      (let/ec jreturn
        (set! _path (JR.concat (JR.concat (JR.concat (JR.concat _array "[") (JR.str (JR.send this jm_eventNumber_1 _index))) "].") _key))
        (jreturn (JR.castIntegral 'INT (Double.jm_parseDouble_1 (JR.send (JR.get-field f_structureStrings this) jm_getOrDefault_2 _path "0")))))))
    (define/public (jm_readText_3 _scene _game _expression)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (GDInstructionOperands.jnew_2 _scene _game) jm_text_1 _expression)))))
    (define/public (jm_readColor_3 _scene _game _expression)
    (let ()
      (let/ec jreturn
        (jreturn (bitwise-ior (JR.i32 #xff000000) (GDRichText.jm_rgb_1 (JR.send this jm_readText_3 _scene _game _expression)))))))
    (define/public (jm_readNumber_3 _scene _game _expression)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.send this jm_readDecimal_3 _scene _game _expression))))))
    (define/public (jm_readDecimal_3 _scene _game _expression)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (GDInstructionOperands.jnew_2 _scene _game) jm_number_1 _expression)))))
    (define/public (jm_repeatExtensionCount_4 _scene _game _expression _argument)
    (let ([_operands JR.null][_args JR.null])
      (let/ec jreturn
        (set! _operands (GDInstructionOperands.jnew_2 _scene _game))
        (set! _args (if (= (string-length _argument) 0) (JR.newArray JR.null 1) (vector "" (JR.send _operands jm_number_1 _argument))))
        (JR.send _expression jm_processExtensionParams_4 _args (JR.newTypedArray #\I 0 (JR.length _args)) (JR.newTypedArray #\J 0 (JR.length _args)) (JR.newTypedArray #\F 0.0 (JR.length _args)))
        (jreturn (JR.i32 (JR.toIntegral (JR.send _expression jm_getReturnValue_0)))))))
    (define/public (jm_repeatCount_3 _scene _game _expression)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.send (GDInstructionOperands.jnew_2 _scene _game) jm_number_1 _expression))))))
    (define/public (jm_sineMotion_11 _layers _behavior _x _y _horizontal _vertical _speedX _speedY _phaseX _phaseY _elapsed)
    (let ([_layer JR.null][_initial JR.null][_location JR.null][_left JR.null][_top JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (or (JR.send _layer jm_isDestroyed_0) (not (JR.send this jm_enabled_2 _layer _behavior)))
                (begin
                (jcontinue (void))))
            (when (not (JR.send (JR.get-field f_oscillations this) jm_containsKey_1 _layer))
                (begin
                (set! _initial (and (= _x 0.0) (= _y 0.0)))
                (JR.send (JR.get-field f_oscillations this) jm_put_2 _layer (JR.typedArray #\D (vector (if _initial (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_X_0)) _x) (if _initial (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_Y_0)) _y) _phaseX _phaseY)))))
            (set! _location (JR.send (JR.get-field f_oscillations this) jm_get_1 _layer))
            (set! _left (if (= _horizontal 0.0) (JR.send (JR.get-field f_gdObject _layer) jm_X_0) (JR.castIntegral 'INT (JR.round JR.d2l (+ (vector-ref _location 0) (* (cos (toRadians (vector-ref _location 2))) _horizontal))))))
            (set! _top (if (= _vertical 0.0) (JR.send (JR.get-field f_gdObject _layer) jm_Y_0) (JR.castIntegral 'INT (JR.round JR.d2l (+ (vector-ref _location 1) (* (sin (toRadians (vector-ref _location 3))) _vertical))))))
            (JR.send _layer jm_setPosition_3 _left _top (JR.send _layer jm_getZP_0))
            (JR.send _layer jm_updateGDObject_1 0)
            (vector-set! _location 2 (JR.frem (+ (vector-ref _location 2) (* (* _speedX (JR.toDouble _elapsed)) 0.001)) 360.0))
            (vector-set! _location 3 (JR.frem (+ (vector-ref _location 3) (* (* _speedY (JR.toDouble _elapsed)) 0.001)) 360.0)))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_attached_2 _child _base)
    (let ()
      (let/ec jreturn
        (jreturn (and (and (JR.send (JR.get-field f_attachments this) jm_containsKey_1 _child) (eq? (JR.get-field f_base (JR.send (JR.get-field f_attachments this) jm_get_1 _child)) _base)) (not (JR.send _base jm_isDestroyed_0)))))))
    (define/public (jm_stick_2 _child _base)
    (let ()
      (let/ec jreturn
        (when (not (eq? _child _base))
            (begin
            (JR.send (JR.get-field f_attachments this) jm_put_2 _child (GDInstructionState_Attachment.jnew_2 _child _base)))))))
    (define/public (jm_unstick_1 _child)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_attachments this) jm_remove_1 _child))))
    (define/public (jm_updateAttachments_0)
    (let ([_attachment JR.null][_child JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_attachments this) jm_isEmpty_0))
            (begin
            (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_attachments this) jm_keySet_0) (lambda (_child)
                    (let/ec jcontinue
                (set! _attachment (JR.send (JR.get-field f_attachments this) jm_get_1 _child))
                (when (and (not (JR.send _child jm_isDestroyed_0)) (not (JR.send (JR.get-field f_base _attachment) jm_isDestroyed_0)))
                    (begin
                    (JR.send _attachment jm_apply_1 _child))))))))))))
    (define/public (jm_registerPlacementDepth_3 _anyType _logicalDepth _zeroDefault)
    (let ([_layer JR.null][_offset JR.null][_next JR.null])
      (let/ec jreturn
        (set! _layer (JR.get-field f_gdLayerName _anyType))
        (set! _offset (JR.i32 (- (JR.get-field f_zOrder _anyType) _logicalDepth)))
        (JR.set-field! f_placementDepthBase _anyType _offset)
        (JR.send (JR.get-field f_depthOffsets this) jm_put_2 _layer _offset)
        (set! _next (if _zeroDefault _offset (if (= (JR.get-field f_zOrder _anyType) (Integer.jstatic_MAX_VALUE)) (Integer.jstatic_MAX_VALUE) (JR.i32 (+ (JR.get-field f_zOrder _anyType) 1)))))
        (when (or (not (JR.send (JR.get-field f_creationDepths this) jm_containsKey_1 _layer)) (> _next (JR.send (JR.get-field f_creationDepths this) jm_get_1 _layer)))
            (begin
            (JR.send (JR.get-field f_creationDepths this) jm_put_2 _layer _next))))))
    (define/public (jm_layerDepthOffset_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_depthOffsets this) jm_getOrDefault_2 _layer (if (= (string-length _layer) 0) 200 0))))))
    (define/public (jm_creationDepth_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_creationDepths this) jm_getOrDefault_2 _layer (JR.send this jm_layerDepthOffset_1 _layer))))))
    (define/public (jm_sortByY_1 _layer)
    (let ([_depth JR.null])
      (let/ec jreturn
        (set! _depth (JR.i32 (+ (JR.get-field f_placementDepthBase (JR.get-field f_gdObject _layer)) (JR.send _layer jm_getYP_0))))
        (when (not (= _depth (JR.send _layer jm_getZP_0)))
            (begin
            (JR.set-field! f_zOrder (JR.get-field f_gdObject _layer) _depth)
            (JR.send _layer jm_setPosition_3 (JR.send _layer jm_getXP_0) (JR.send _layer jm_getYP_0) _depth)
            (JR.send this jm_updateDepth_1 _layer))))))
    (define/public (jm_updateDepth_1 _layer)
    (let ()
      (let/ec jreturn
        (when (not (JR.get-field f_initialDepthChecked this))
            (begin
            (JR.set-field! f_initialDepthPending this #t)))
        (JR.send (JR.get-field f_layerManager this) jm_update_1 _layer))))
    (define/public (jm_initializeDepthOrder_0)
    (let ([_count JR.null][_previous JR.null][_item JR.null][_i JR.null])
      (let/ec jreturn
        (set! _count (JR.send (JR.get-field f_layerManager this) jm_getSize_0))
        (when (= _count 0)
            (begin
            (jreturn (void))))
        (set! _previous (Integer.jstatic_MAX_VALUE))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _count)
                (let/ec jcontinue
            (when (is-a? (JR.send (JR.get-field f_layerManager this) jm_getLayerAt_1 _i) (AllBinaryLayer.jclassValue))
                (begin
                (set! _item (JR.send (JR.get-field f_layerManager this) jm_getLayerAt_1 _i))
                (if (> (JR.send _item jm_getZP_0) _previous)
                    (begin
                    (JR.send (JR.get-field f_layerManager this) jm_update_1 _item))
                    (begin
                    (set! _previous (JR.send _item jm_getZP_0)))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.set-field! f_initialDepthChecked this #t)
        (JR.set-field! f_initialDepthPending this #f))))
    (define/public (jm_update_1 _scene)
    (let ([_trails JR.null][_now JR.null][_i JR.null][_response JR.null][_action JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_shadows this) jm_isEmpty_0))
            (begin
            (set! _trails (JR.send (JR.send (JR.get-field f_shadows this) jm_values_0) jm_iterator_0))
            (let/ec jbreak (let jloop () (when (JR.send _trails jm_hasNext_0)
                    (let/ec jcontinue
                (when (JR.send (JR.send _trails jm_next_0) jm_expired_0)
                    (begin
                    (JR.send _trails jm_remove_0)))) (jloop))))))
        (when (JR.get-field f_initialDepthPending this)
            (begin
            (JR.send this jm_initializeDepthOrder_0)))
        (JR.send this jm_resumeDueCalls_0)
        (JR.send (JR.get-field f_tweens this) jm_update_1 (JR.get-field f_sceneMillis this))
        (JR.send this jm_finishDragReturns_0)
        (set! _now (JR.currentTimeMillis))
        (begin
            (set! _i (JR.i32 (- (JR.send (JR.get-field f_fades this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _i 0)
                (let/ec jcontinue
            (when (JR.send (JR.send (JR.get-field f_fades this) jm_get_1 _i) jm_step_1 _now)
                (begin
                (JR.send (JR.get-field f_fades this) jm_remove_1 _i))))
                (set! _i (JR.i32 (- _i 1))) (jloop)))))
        (set! _response JR.null)
        (let/ec jbreak (let jloop () (when (not (JR.null? (let ([jvalue (JR.send (JR.get-field f_responses this) jm_poll_0)]) (set! _response jvalue) jvalue)))
                (let/ec jcontinue
            (when (= (JR.get-field f_generation _response) (JR.get-field f_generation this))
                (begin
                (JR.send (JR.get-field f_variables this) jm_set_3 _scene (JR.get-field f_destination _response) (JR.get-field f_body _response))
                (let/ec jbreak (JR.forEach (JR.get-field f_continuation _response) (lambda (_action)
                        (let/ec jcontinue
                    (JR.send _action jm_process_0)))))))) (jloop)))))))
    (define/public (jm_channel_5 _game _index _action _volume _seconds)
    (let ([_channels JR.null][_current JR.null][_j JR.null][_fade JR.null][_music JR.null][_sound JR.null][_pausedAt JR.null])
      (let/ec jreturn
        (when (or (equal? "FadeMusicVolume" _action) (equal? "FadeSoundVolume" _action))
            (begin
            (set! _channels (if (equal? "FadeSoundVolume" _action) (JR.get-field f_soundChannels _game) (JR.get-field f_musicChannels _game)))
            (when (not (JR.send _channels jm_containsKey_1 _index))
                (begin
                (jreturn (void))))
            (begin
                (set! _j (JR.i32 (- (JR.send (JR.get-field f_fades this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _j 0)
                    (let/ec jcontinue
                (set! _current (JR.send (JR.get-field f_fades this) jm_get_1 _j))
                (when (and (eq? (JR.get-field f_channels _current) _channels) (= (JR.get-field f_index _current) _index))
                    (begin
                    (JR.send (JR.get-field f_fades this) jm_remove_1 _j))))
                    (set! _j (JR.i32 (- _j 1))) (jloop)))))
            (set! _fade (GDInstructionState_Fade.jnew_4 _channels _index _volume (JR.castIntegral 'LONG (* _seconds 1000.0))))
            (when (not (JR.send _fade jm_step_1 (JR.currentTimeMillis)))
                (begin
                (JR.send (JR.get-field f_fades this) jm_add_1 _fade)))
            (jreturn (void))))
        (set! _music (or (equal? "PauseMusicChannel" _action) (equal? "ResumeMusicChannel" _action)))
        (set! _sound (JR.send (if _music (JR.get-field f_musicChannels _game) (JR.get-field f_soundChannels _game)) jm_get_1 _index))
        (when (JR.null? _sound)
            (begin
            (jreturn (void))))
        (if (or (equal? "PauseSoundCanal" _action) (equal? "PauseMusicChannel" _action))
            (begin
            (when (not (JR.get-field f_paused _sound))
                (begin
                (JR.send (JR.get-field f_player _sound) jm_stop_0)
                (JR.set-field! f_paused _sound #t))))
            (when (JR.get-field f_paused _sound)
            (begin
            (set! _pausedAt (JR.send (JR.get-field f_player _sound) jm_getMediaTime_0))
            (if (> _pausedAt 0)
                (begin
                (JR.send (JR.get-field f_player _sound) jm_setMediaTime_1 _pausedAt)
                (JR.send (JR.send (JR.get-field f_player _sound) jm_getPlayerP_0) jm_start_0))
                (begin
                (JR.send (JR.get-field f_player _sound) jm_start_0)))
            (JR.set-field! f_paused _sound #f)))))))
    (define/public (jm_effects_1 _layer)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_effects this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_effects this) jm_put_2 _layer (HashMap.jnew_0))))
        (jreturn (JR.send (JR.get-field f_effects this) jm_get_1 _layer)))))
    (define/public (jm_deleteStorage_2 _name _client)
    (let ([_storageFile JR.null])
      (let/ec jreturn
        (set! _storageFile (JSONPersistance.jnew_1 _name))
        (JR.send _storageFile jm_loadAll_1 _client)
        (JR.send _storageFile jm_deleteAll_1 _client)
        (JR.send this jm_unloadStorage_1 _name))))
    (define/public (jm_unloadStorage_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_storage this) jm_remove_1 _name))))
    (define/public (jm_storeValue_5 _name _record _path _value _client)
    (let ([_parent JR.null][_begin JR.null][_slash JR.null][_key JR.null])
      (let/ec jreturn
        (set! _parent _record)
        (set! _begin 0)
        (set! _slash (JR.indexOf _path (char->integer #\/)))
        (let/ec jbreak (let jloop () (when (>= _slash 0)
                (let/ec jcontinue
            (set! _key (JR.substring _path _begin _slash))
            (when (not (JR.send _parent jm_has_1 _key))
                (begin
                (JR.send _parent jm_put_2 _key (JSONObject.jnew_0))))
            (set! _parent (JR.send _parent jm_getJSONObject_1 _key))
            (set! _begin (JR.i32 (+ _slash 1)))
            (set! _slash (JR.indexOf _path (char->integer #\/) _begin))) (jloop))))
        (set! _key (JR.substring _path _begin))
        (if (and (JR.send _parent jm_has_1 _key) (not (is-a? (JR.send _parent jm_get_1 _key) (JSONObject.jclassValue))))
            (begin
            (JR.send _parent jm_put_2 _key _value))
            (begin
            (when (not (JR.send _parent jm_has_1 _key))
                (begin
                (JR.send _parent jm_put_2 _key (JSONObject.jnew_0))))
            (JR.send (JR.send _parent jm_getJSONObject_1 _key) jm_put_2 "value" _value)))
        (JR.send (JSONPersistance.jnew_1 _name) jm_save_2 _client (JR.send _record jm_toString_0))
        (JR.send this jm_refreshStorage_2 _name _record))))
    (define/public (jm_refreshStorage_2 _name _record)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_storage this) jm_containsKey_1 _name)
            (begin
            (JR.send (JR.get-field f_storage this) jm_put_2 _name _record))))))
    (define/public (jm_load_3 _name _client _cache)
    (let ([_persistence JR.null][_json JR.null][_result JR.null])
      (let/ec jreturn
        (when (and (not _cache) (JR.send (JR.get-field f_storage this) jm_containsKey_1 _name))
            (begin
            (jreturn (JR.send (JR.get-field f_storage this) jm_get_1 _name))))
        (set! _persistence (JSONPersistance.jnew_1 _name))
        (JR.send _persistence jm_loadAll_1 _client)
        (set! _json (JR.send _persistence jm_getJSONAsString_0))
        (set! _result (if (= (string-length _json) 0) (JSONObject.jnew_0) (JR.send (JSONTokener.jnew_1 _json) jm_nextValue_0)))
        (when _cache
            (begin
            (JR.send (JR.get-field f_storage this) jm_put_2 _name _result)))
        (jreturn _result))))
    (define/public (jm_request_7 _url _body _method _contentType _result _error _continuation)
    (let ([_token JR.null][_connection JR.null][_output JR.null][_input JR.null][_data JR.null][_buffer JR.null][_length JR.null][_worker JR.null])
      (let/ec jreturn
        (set! _token (JR.get-field f_generation this))
        (set! _worker (Thread.jnew_2 (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_connection JR.null][_output JR.null][_input JR.null][_data JR.null][_buffer JR.null][_length JR.null])
      (let/ec jreturn
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_problem (JR.caughtThrowable jerror)])
                    (send (get-field f_responses this) jm_add_1 (GDInstructionState_Response.jnew_4 _token _error (JR.toString _problem) _continuation))))])
                    (set! _connection (send (URL.jnew_1 _url) jm_openConnection_0))
                    (dynamic-wind void (lambda () (begin
                        (send _connection jm_setConnectTimeout_1 10000)
                        (send _connection jm_setReadTimeout_1 15000)
                        (send _connection jm_setRequestMethod_1 (if (= (string-length _method) 0) "GET" _method))
                        (send _connection jm_setRequestProperty_2 "Content-Type" (if (= (string-length _contentType) 0) "application/x-www-form-urlencoded" _contentType))
                        (when (and (not (= (string-length _body) 0)) (not (JR.equalsIgnoreCase "GET" (send _connection jm_getRequestMethod_0))))
                            (begin
                            (send _connection jm_setDoOutput_1 #t)
                            (set! _output (send _connection jm_getOutputStream_0))
                            (dynamic-wind void (lambda () (begin
                                (send _output jm_write_1 (JR.getBytes _body "UTF-8"))))
                                (lambda ()
                                (send _output jm_close_0)))))
                        (set! _input (send _connection jm_getInputStream_0))
                        (dynamic-wind void (lambda () (begin
                            (set! _data (ByteArrayOutputStream.jnew_0))
                            (set! _buffer (JR.newTypedArray #\B 0 4096))
                            (set! _length 0)
                            (let/ec jbreak (let jloop () (when (not (eq? (let ([jvalue (send _input jm_read_1 _buffer)]) (set! _length jvalue) jvalue) (JR.i32 (- 1))))
                                    (let/ec jcontinue
                                (send _data jm_write_3 _buffer 0 _length)) (jloop))))
                            (send (get-field f_responses this) jm_add_1 (GDInstructionState_Response.jnew_4 _token _result (send _data jm_toString_1 "UTF-8") _continuation))))
                            (lambda ()
                            (send _input jm_close_0)))))
                        (lambda ()
                        (send _connection jm_disconnect_0)))))))]
      [janon (new (class Runnable% (super-new)
        (define/public (jm_run_0) (janon_m1 janonThis))) [jclass "Runnable"])])
    janon) "GD request"))
        (JR.send _worker jm_setDaemon_1 #t)
        (JR.send _worker jm_start_0))))))
(define (GDInstructionState.jclassValue) GDInstructionState%)
(JR.registerType "GDInstructionState" GDInstructionState%)

(define GDInstructionState.jcell_RETURN_TWEEN 'jnone)
(define (GDInstructionState.jstatic_RETURN_TWEEN)
  (when (eq? GDInstructionState.jcell_RETURN_TWEEN 'jnone) (set! GDInstructionState.jcell_RETURN_TWEEN "__CancellableDraggable"))
  GDInstructionState.jcell_RETURN_TWEEN)
(define (GDInstructionState.jsetstatic_RETURN_TWEEN value) (set! GDInstructionState.jcell_RETURN_TWEEN value))

(define GDInstructionState.jcell_orientationSource 'jnone)
(define (GDInstructionState.jstatic_orientationSource)
  (when (eq? GDInstructionState.jcell_orientationSource 'jnone) (set! GDInstructionState.jcell_orientationSource (GDInstructionState_OrientationSource.jnew_0)))
  GDInstructionState.jcell_orientationSource)
(define (GDInstructionState.jsetstatic_orientationSource value) (set! GDInstructionState.jcell_orientationSource value))

(define GDInstructionState.jcell_NO_PHYSICS_POINTER 'jnone)
(define (GDInstructionState.jstatic_NO_PHYSICS_POINTER)
  (when (eq? GDInstructionState.jcell_NO_PHYSICS_POINTER 'jnone) (set! GDInstructionState.jcell_NO_PHYSICS_POINTER (Integer.jstatic_MIN_VALUE)))
  GDInstructionState.jcell_NO_PHYSICS_POINTER)
(define (GDInstructionState.jsetstatic_NO_PHYSICS_POINTER value) (set! GDInstructionState.jcell_NO_PHYSICS_POINTER value))

(define (GDInstructionState.jinit_0 this)
    (set-field! f_dialogue this (GDDialogueTree.jnew_0))
    (set-field! f_layerManager this (AllBinaryGameLayerManager.jm_getNullInstance_0))
    (set-field! f_variables this (GDInstructionVariables.jnew_0))
    (set-field! f_quests this (GDQuestUI.jnew_0))
    (set-field! f_layerTimeScale this (HashMap.jnew_0))
    (set-field! f_cameraZooms this (HashMap.jnew_0))
    (set-field! f_dungeonLayers this (HashSet.jnew_0))
    (set-field! f_cameraAngles this (HashMap.jnew_0))
    (set-field! f_cameraX this (HashMap.jnew_0))
    (set-field! f_cameraY this (HashMap.jnew_0))
    (set-field! f_originalColors this (WeakHashMap.jnew_0))
    (set-field! f_effects this (WeakHashMap.jnew_0))
    (set-field! f_storage this (HashMap.jnew_0))
    (set-field! f_down this (HashSet.jnew_0))
    (set-field! f_pressed this (HashSet.jnew_0))
    (set-field! f_released this (HashSet.jnew_0))
    (set-field! f_releasedControllers this (HashSet.jnew_0))
    (set-field! f_voiceRecognition this (GDVoiceRecognition.jnew_0))
    (set-field! f_controllerPresses this (HashMap.jnew_0))
    (set-field! f_controllerReleases this (HashMap.jnew_0))
    (set-field! f_heldButtons this (HashMap.jnew_0))
    (set-field! f_controllerDown this (HashMap.jnew_0))
    
    (set-field! f_fades this (ArrayList.jnew_0))
    (set-field! f_responses this (ConcurrentLinkedQueue.jnew_0))
    (set-field! f_heldEvents this (HashSet.jnew_0))
    
    
    
    (set-field! f_attracted this (WeakHashMap.jnew_0))
    (set-field! f_curves this (GDCurvePath.jnew_0))
    (set-field! f_swipe this (GDInstructionState_Swipe.jnew_0))
    (set-field! f_objectSwipe this (GDInstructionState_Swipe.jnew_0))
    (set-field! f_touchStarts this (ArrayList.jnew_0))
    (set-field! f_touchEnds this (HashSet.jnew_0))
    (set-field! f_layerListMap this (HashMap.jnew_0))
    (set-field! f_touchPoints this (HashMap.jnew_0))
    (set-field! f_structureStrings this (HashMap.jnew_0))
    (set-field! f_clickedObject this "")
    (set-field! f_pressedPoints this (HashMap.jnew_0))
    (set-field! f_clickStarts this (ArrayList.jnew_0))
    (set-field! f_clickEnds this (ArrayList.jnew_0))
    (set-field! f_layersVisible this (HashMap.jnew_0))
    (set-field! f_disabledBehaviors this (WeakHashMap.jnew_0))
    (set-field! f_bombCandidates this (ArrayList.jnew_0))
    (set-field! f_stacks this (WeakHashMap.jnew_0))
    (set-field! f_flipNames this (WeakHashMap.jnew_0))
    (set-field! f_spritePoints this (HashMap.jnew_0))
    (set-field! f_reflections this (WeakHashMap.jnew_0))
    (set-field! f_pressedButton this 1)
    
    
    (set-field! f_selectorStart this (JR.i32 (- 1)))
    (set-field! f_switches this (WeakHashMap.jnew_0))
    (set-field! f_previousSwitches this (WeakHashMap.jnew_0))
    (set-field! f_selectedTool this "None")
    (set-field! f_shadows this (HashMap.jnew_0))
    (set-field! f_panelControls this (GDPanelControls.jnew_0))
    (set-field! f_eventForces this (GDEventForces.jnew_0))
    (set-field! f_joystickPads this (HashMap.jnew_0))
    (set-field! f_stickAngles this (HashMap.jnew_0))
    (set-field! f_touchSticks this (HashMap.jnew_0))
    (set-field! f_idlePoint this (GPoint.jnew_3 0 0 0))
    (set-field! f_dialogs this (GDSettingsDialog_Values.jnew_0))
    (set-field! f_titleClicks this (HashMap.jnew_0))
    (set-field! f_orbits this (WeakHashMap.jnew_0))
    (set-field! f_sceneFractions this (HashMap.jnew_0))
    (set-field! f_eventNumbers this (HashMap.jnew_0))
    
    (set-field! f_drags this (HashMap.jnew_0))
    (set-field! f_dropped this (HashSet.jnew_0))
    (set-field! f_dragOrigins this (WeakHashMap.jnew_0))
    (set-field! f_dragReturns this (HashMap.jnew_0))
    (set-field! f_cancelledDrags this (HashSet.jnew_0))
    (set-field! f_spawners this (WeakHashMap.jnew_0))
    (set-field! f_linkMotion this (WeakHashMap.jnew_0))
    (set-field! f_sliderValues this (WeakHashMap.jnew_0))
    (set-field! f_sliderMaximum this (WeakHashMap.jnew_0))
    (set-field! f_viewControls this (ArrayList.jnew_0))
    (set-field! f_controlPointers this (HashMap.jnew_0))
    
    
    
    
    (set-field! f_strokeLayers this (ArrayList.jnew_0))
    
    
    (set-field! f_noise this (GDNoise2D.jnew_0))
    (set-field! f_fieldPaths this (WeakHashMap.jnew_0))
    (set-field! f_noiseFrequencies this (HashMap.jnew_0))
    (set-field! f_noiseOctaves this (HashMap.jnew_0))
    (set-field! f_noisePersistence this (HashMap.jnew_0))
    (set-field! f_noiseLacunarity this (HashMap.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_relativePointer this (GDRelativePointer.jnew_0))
    (set-field! f_timeScale this 1.0)
    
    
    
    
    
    
    
    (set-field! f_saves this (GDSceneSave.jnew_0))
    (set-field! f_flock this (GDFlock.jnew_0))
    (set-field! f_vibration this (GDDeviceVibration.jnew_0))
    
    (set-field! f_objectTimers this (WeakHashMap.jnew_0))
    (set-field! f_tweens this (GDPositionTweens.jnew_0))
    (set-field! f_cursorSampleFrame this (JR.i32 (- 1)))
    
    
    
    
    (set-field! f_deferred this (ArrayList.jnew_0))
    (set-field! f_timerStarts this (HashMap.jnew_0))
    (set-field! f_pausedTimers this (HashMap.jnew_0))
    
    (set-field! f_layerRemainders this (HashMap.jnew_0))
    (set-field! f_layerDeltas this (HashMap.jnew_0))
    (set-field! f_frameTimes this (ArrayDeque.jnew_0))
    
    
    
    (set-field! f_lights this (GDLightMap.jnew_0))
    (set-field! f_topDown this (GDTopDownMotion.jnew_0))
    (set-field! f_roomCamera this (GDRoomCamera.jnew_0))
    (set-field! f_unitSelection this (GDRtsSelection.jnew_0))
    (set-field! f_sliderNumbers this (HashMap.jnew_0))
    (set-field! f_paths this (GDPathMotion.jnew_0))
    (set-field! f_navigation this (GDPathMotion.jnew_0))
    (set-field! f_flashes this (WeakHashMap.jnew_0))
    (set-field! f_platforms this (GDPlatformMotion.jnew_0))
    (set-field! f_hedgehog this (GDHedgehogMotion.jnew_0))
    (set-field! f_worlds this (ArrayList.jnew_1 1))
    (set-field! f_jointConnectors this (WeakHashMap.jnew_0))
    
    
    (set-field! f_worldImages this (HashMap.jnew_0))
    (set-field! f_followedViews this (HashMap.jnew_0))
    (set-field! f_followLimits this (HashMap.jnew_0))
    
    
    
    (set-field! f_controllerNames this (HashMap.jnew_0))
    (set-field! f_controllerButtons this (HashMap.jnew_0))
    (set-field! f_lastButtonIds this (HashMap.jnew_0))
    (set-field! f_stickPositions this (HashMap.jnew_0))
    
    
    (set-field! f_releasedGroups this (HashMap.jnew_0))
    (set-field! f_linkedPresses this (ArrayDeque.jnew_0))
    (set-field! f_nearestByNode this (HashMap.jnew_0))
    (set-field! f_instanceRandom this (Random.jnew_0))
    (set-field! f_instancePicks this (HashMap.jnew_0))
    (set-field! f_oscillations this (WeakHashMap.jnew_0))
    (set-field! f_attachments this (WeakHashMap.jnew_0))
    (set-field! f_depthOffsets this (HashMap.jnew_0))
    (set-field! f_creationDepths this (HashMap.jnew_0))
    
    
  (void))
(define (GDInstructionState.jnew_0)
  (define this (new GDInstructionState% [jclass "GDInstructionState"]))
  (GDInstructionState.jinit_0 this)
  this)

(define (GDInstructionState.jm_insideChoice_4 _layer _point _bounds _start)
    (let ([_x JR.null][_y JR.null][_width JR.null][_height JR.null])
      (let/ec jreturn
        (set! _x (JR.i32 (* (JR.i32 (- (JR.send _point jm_getX_0) (JR.send _layer jm_getXP_0))) (vector-ref _bounds 0))))
        (set! _y (JR.i32 (* (JR.i32 (- (JR.send _point jm_getY_0) (JR.send _layer jm_getYP_0))) (vector-ref _bounds 1))))
        (set! _width (JR.get-field f_width (JR.get-field f_gdObject _layer)))
        (set! _height (JR.get-field f_height (JR.get-field f_gdObject _layer)))
        (jreturn (and (and (and (>= _x (JR.i32 (* (vector-ref _bounds _start) _width))) (< _x (JR.i32 (* (JR.i32 (+ (vector-ref _bounds _start) (vector-ref _bounds (JR.i32 (+ _start 2))))) _width)))) (>= _y (JR.i32 (* (vector-ref _bounds (JR.i32 (+ _start 1))) _height)))) (< _y (JR.i32 (* (JR.i32 (+ (vector-ref _bounds (JR.i32 (+ _start 1))) (vector-ref _bounds (JR.i32 (+ _start 3))))) _height))))))))

(define (GDInstructionState.jm_followAxis_4 _current _desired _rate _elapsed)
    (let ([_speed JR.null])
      (let/ec jreturn
        (set! _speed (max 0 (min 1 _rate)))
        (jreturn (+ _desired (* (- _current _desired) (pow (- 1.0 _speed) (* (JR.toDouble _elapsed) 0.001))))))))

; The SwipeGesture extension tracks a single left button or touch in scene time.
(define GDInstructionState_Swipe%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_Swipe")
    (field [f_enabled #f])
    (field [f_active #f])
    (field [f_pointer 0])
    (field [f_start 0])
    (field [f_end 0])
    (field [f_endFrame 0])
    (field [f_x 0])
    (field [f_y 0])
    (field [f_lastX 0])
    (field [f_lastY 0])
    (field [f_layer JR.null])
    (define/public (jm_begin_3 _pointer _point _now)
    (let ()
      (let/ec jreturn
            (when (or (not (JR.get-field f_enabled this)) (JR.get-field f_active this))
                (begin
                (jreturn (void))))
            (JR.set-field! f_active this #t)
            (JR.set-field! f_pointer this _pointer)
            (JR.set-field! f_start this _now)
            (JR.set-field! f_x this (JR.send _point jm_getX_0))
            (JR.set-field! f_y this (JR.send _point jm_getY_0))
            (JR.set-field! f_lastX this (JR.get-field f_x this))
            (JR.set-field! f_lastY this (JR.get-field f_y this)))))
    (define/public (jm_move_5 _pointer _point _ended _now _frame)
    (let ()
      (let/ec jreturn
            (when (or (not (JR.get-field f_active this)) (not (= _pointer (JR.get-field f_pointer this))))
                (begin
                (jreturn (void))))
            (JR.set-field! f_lastX this (JR.send _point jm_getX_0))
            (JR.set-field! f_lastY this (JR.send _point jm_getY_0))
            (when _ended
                (begin
                (JR.set-field! f_active this #f)
                (JR.set-field! f_end this _now)
                (JR.set-field! f_endFrame this _frame))))))
    (define/public (jm_measure_1 _expression)
    (let ([_dx JR.null][_dy JR.null][_length JR.null])
      (let/ec jreturn
            (set! _dx (JR.i32 (- (JR.get-field f_lastX this) (JR.get-field f_x this))))
            (set! _dy (JR.i32 (- (JR.get-field f_lastY this) (JR.get-field f_y this))))
            (set! _length (ceil (hypot _dx _dy)))
            (let ([jswitch (JR.replace (JR.replace (JR.substring _expression (JR.i32 (+ (JR.lastIndexOf _expression (char->integer #\:)) 1))) "this.gdUtil." "") "()" "")]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (jreturn (JR.toDouble (JR.get-field f_x this))) (jcase2))]
            [jcase2 (lambda () (void)
                    (jreturn (JR.toDouble (JR.get-field f_y this))) (jcase3))]
            [jcase3 (lambda () (void)
                    (jreturn (JR.get-field f_lastX this)) (jcase4))]
            [jcase4 (lambda () (void)
                    (jreturn (JR.get-field f_lastY this)) (jcase5))]
            [jcase5 (lambda () (void)
                    (jreturn (JR.toDouble _dx)) (jcase6))]
            [jcase6 (lambda () (void)
                    (jreturn (JR.toDouble _dy)) (jcase7))]
            [jcase7 (lambda () (void)
                    (jreturn (if (= _length 0.0) (JR.toDouble 0) (JR.fdiv (JR.toDouble _dx) _length))) (jcase8))]
            [jcase8 (lambda () (void)
                    (jreturn (if (= _length 0.0) (JR.toDouble 0) (JR.fdiv (JR.toDouble _dy) _length))) (jcase9))]
            [jcase9 (lambda () (void)
                    (jreturn _length) (jcase10))]
            [jcase10 (lambda () (void)
                    (jreturn (toDegrees (atan2 _dy _dx))) (jcase11))]
            [jcase11 (lambda () (void)
                    (raise (JR.newException "IllegalArgumentException" _expression)))]) (cond
            [(or (equal? jswitch "StartPointX")) (jcase1)]
            [(or (equal? jswitch "StartPointY")) (jcase2)]
            [(or (equal? jswitch "EndPointX")) (jcase3)]
            [(or (equal? jswitch "EndPointY")) (jcase4)]
            [(or (equal? jswitch "DirectionX")) (jcase5)]
            [(or (equal? jswitch "DirectionY")) (jcase6)]
            [(or (equal? jswitch "DirectionNormX")) (jcase7)]
            [(or (equal? jswitch "DirectionNormY")) (jcase8)]
            [(or (equal? jswitch "Length")) (jcase9)]
            [(or (equal? jswitch "Angle")) (jcase10)] [else (jcase11)])))))))
    (define/public (jm_average_1 _diagonal)
    (let ([_index JR.null])
      (let/ec jreturn
            (set! _index (floorMod (JR.castIntegral 'INT (floor (+ (JR.fdiv (JR.send this jm_measure_1 "Angle") (JR.toDouble (if _diagonal 45 90))) 0.5))) (if _diagonal 8 4)))
            (jreturn (if _diagonal (vector-ref (vector "RIGHT" "DOWN-RIGHT" "DOWN" "DOWN-LEFT" "LEFT" "UP-LEFT" "UP" "UP-RIGHT") _index) (vector-ref (vector "RIGHT" "DOWN" "LEFT" "UP") _index))))))
    (define/public (jm_value_2 _function _now)
    (let ([_dx JR.null][_dy JR.null])
      (let/ec jreturn
            (set! _dx (JR.i32 (- (JR.get-field f_lastX this) (JR.get-field f_x this))))
            (set! _dy (JR.i32 (- (JR.get-field f_lastY this) (JR.get-field f_y this))))
            (let ([jswitch (JR.replace (JR.substring _function (JR.i32 (+ (JR.lastIndexOf _function (char->integer #\:)) 1))) "this.gdUtil." "")]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (jreturn (JR.toDouble (JR.get-field f_x this))) (jcase2))]
            [jcase2 (lambda () (void)
                    (jreturn (JR.toDouble (JR.get-field f_y this))) (jcase3))]
            [jcase3 (lambda () (void)
                    (jreturn (if (JR.get-field f_active this) 0 (JR.get-field f_lastX this))) (jcase4))]
            [jcase4 (lambda () (void)
                    (jreturn (if (JR.get-field f_active this) 0 (JR.get-field f_lastY this))) (jcase5))]
            [jcase5 (lambda () (void)
                    (jreturn (JR.i32 (abs _dx))) (jcase6))]
            [jcase6 (lambda () (void)
                    (jreturn (JR.i32 (abs _dy))) (jcase7))]
            [jcase7 (lambda () (void)
                    (jreturn (sqrt (+ (* (JR.toDouble _dx) (JR.toDouble _dx)) (* (JR.toDouble _dy) (JR.toDouble _dy))))) (jcase8))]
            [jcase8 (lambda () (void)
                    (jreturn (toDegrees (atan2 _dy _dx))) (jcase9))]
            [jcase9 (lambda () (void)
                    (jreturn (* (JR.i64 (- (if (JR.get-field f_active this) _now (JR.get-field f_end this)) (JR.get-field f_start this))) 0.001)) (jcase10))]
            [jcase10 (lambda () (void)
                    (raise (JR.newException "IllegalArgumentException" _function)))]) (cond
            [(or (equal? jswitch "StartX")) (jcase1)]
            [(or (equal? jswitch "StartY")) (jcase2)]
            [(or (equal? jswitch "EndX")) (jcase3)]
            [(or (equal? jswitch "EndY")) (jcase4)]
            [(or (equal? jswitch "DistanceX")) (jcase5)]
            [(or (equal? jswitch "DistanceY")) (jcase6)]
            [(or (equal? jswitch "Distance")) (jcase7)]
            [(or (equal? jswitch "Angle")) (jcase8)]
            [(or (equal? jswitch "Duration")) (jcase9)] [else (jcase10)])))))))
    (define/public (jm_direction_1 _expected)
    (let ([_dx JR.null][_dy JR.null])
      (let/ec jreturn
            (set! _dx (JR.i32 (- (JR.get-field f_lastX this) (JR.get-field f_x this))))
            (set! _dy (JR.i32 (- (JR.get-field f_lastY this) (JR.get-field f_y this))))
            (jreturn (equal? _expected (if (> (JR.i32 (abs _dx)) (JR.i32 (abs _dy))) (if (< _dx 0) "Left" "Right") (if (< _dy 0) "Up" "Down")))))))))
(define (GDInstructionState_Swipe.jclassValue) GDInstructionState_Swipe%)
(JR.registerType "GDInstructionState_Swipe" GDInstructionState_Swipe%)

(define (GDInstructionState_Swipe.jinit_0 this)
        
        
        
        
        
        (set-field! f_endFrame this (JR.i32 (- 1)))
        
        
        
        
        (set-field! f_layer this "")
  (void))
(define (GDInstructionState_Swipe.jnew_0)
  (define this (new GDInstructionState_Swipe% [jclass "GDInstructionState_Swipe"]))
  (GDInstructionState_Swipe.jinit_0 this)
  this)


(define GDInstructionState_Orbit%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_Orbit")
    (field [f_quantity 0.0])
    (field [f_speed 0.0])
    (field [f_radiusX 0.0])
    (field [f_radiusY 0.0])
    (field [f_spin 0.0])
    (field [f_angle 0.0])
    (field [f_depth 0])
    (field [f_fillGap #f])
    (field [f_offsets JR.null])
    (define/public (jm_animate_4 _state _center _factory _seconds)
    (let ([_children JR.null][_child JR.null][_index JR.null][_count JR.null][_changed JR.null][_removed JR.null][_radians JR.null][_x JR.null][_y JR.null][_z JR.null][_reorder JR.null])
      (let/ec jreturn
            (set! _children (ArrayList.jnew_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_instances _factory) jm_size_0))
                    (let/ec jcontinue
                (set! _child (JR.send (JR.get-field f_instances _factory) jm_get_1 _index))
                (when (and (not (JR.send _child jm_isDestroyed_0)) (JR.send (JR.get-field f_linkedGDGameLayerList _center) jm_contains_1 _child))
                    (begin
                    (JR.send _children jm_add_1 _child))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _count (max 0 (JR.castIntegral 'INT (JR.get-field f_quantity this))))
            (set! _changed (not (= _count (JR.send _children jm_size_0))))
            (let/ec jbreak (let jloop () (when (> (JR.send _children jm_size_0) _count)
                    (let/ec jcontinue
                (set! _removed (JR.send _children jm_remove_1 (JR.i32 (- (JR.send _children jm_size_0) 1))))
                (JR.send (JR.get-field f_linkedGDGameLayerList _center) jm_remove_1 _removed)
                (JR.send (JR.get-field f_linkedGDGameLayerList _removed) jm_remove_1 _center)
                (JR.send (JR.get-field f_offsets this) jm_remove_1 _removed)
                (JR.send _removed jm_setDestroyed_1 #t)) (jloop))))
            (let/ec jbreak (let jloop () (when (< (JR.send _children jm_size_0) _count)
                    (let/ec jcontinue
                (set! _child (JR.send _factory jm_create_4 _state (JR.send _center jm_getXP_0) (JR.send _center jm_getYP_0) (JR.get-field f_gdLayerName (JR.get-field f_gdObject _center))))
                (JR.send (JR.get-field f_linkedGDGameLayerList _center) jm_add_1 _child)
                (JR.send (JR.get-field f_linkedGDGameLayerList _child) jm_add_1 _center)
                (JR.send _children jm_add_1 _child)) (jloop))))
            (JR.set-field! f_angle this (JR.frem (+ (JR.get-field f_angle this) (* (JR.get-field f_speed this) _seconds)) 360.0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _count)
                    (let/ec jcontinue
                (set! _child (JR.send _children jm_get_1 _index))
                (when (or (not (JR.send (JR.get-field f_offsets this) jm_containsKey_1 _child)) (and _changed (JR.get-field f_fillGap this)))
                    (begin
                    (JR.send (JR.get-field f_offsets this) jm_put_2 _child (JR.fdiv (* 360.0 (JR.toDouble (JR.i32 (+ _index 1)))) (JR.toDouble _count)))))
                (set! _radians (toRadians (+ (JR.get-field f_angle this) (JR.send (JR.get-field f_offsets this) jm_get_1 _child))))
                (set! _x (JR.i32 (+ (JR.send _center jm_getXP_0) (JR.castIntegral 'INT (JR.round JR.d2i (+ (* (JR.i32 (- (JR.get-field f_width (JR.get-field f_gdObject _center)) (JR.get-field f_width (JR.get-field f_gdObject _child)))) 0.5) (* (JR.get-field f_radiusX this) (cos _radians))))))))
                (set! _y (JR.i32 (+ (JR.send _center jm_getYP_0) (JR.castIntegral 'INT (JR.round JR.d2i (+ (* (JR.i32 (- (JR.get-field f_height (JR.get-field f_gdObject _center)) (JR.get-field f_height (JR.get-field f_gdObject _child)))) 0.5) (* (JR.get-field f_radiusY this) (sin _radians))))))))
                (set! _z (JR.i32 (+ (JR.send _center jm_getZP_0) (JR.get-field f_depth this))))
                (set! _reorder (not (= (JR.send _child jm_getZP_0) _z)))
                (JR.send _child jm_setPosition_3 _x _y _z)
                (JR.set-field! f_zOrder (JR.get-field f_gdObject _child) _z)
                (JR.send _child jm_updateGDObject_1 0)
                (when _reorder
                    (begin
                    (JR.send _state jm_updateDepth_1 _child)))
                (when (not (= (JR.get-field f_spin this) 0.0))
                    (begin
                    (JR.send (JR.get-field f_eventForces _state) jm_rotate_2 _child (* (JR.get-field f_spin this) _seconds)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GDInstructionState_Orbit.jclassValue) GDInstructionState_Orbit%)
(JR.registerType "GDInstructionState_Orbit" GDInstructionState_Orbit%)

(define (GDInstructionState_Orbit.jinit_0 this)
        
        
        
        
        
        
        
        
        (set-field! f_offsets this (WeakHashMap.jnew_0))
  (void))
(define (GDInstructionState_Orbit.jnew_0)
  (define this (new GDInstructionState_Orbit% [jclass "GDInstructionState_Orbit"]))
  (GDInstructionState_Orbit.jinit_0 this)
  this)


(define GDInstructionState_Drag%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_Drag")
    (field [f_layer JR.null])
    (field [f_behavior JR.null])
    (field [f_offsetX 0])
    (field [f_offsetY 0])))
(define (GDInstructionState_Drag.jclassValue) GDInstructionState_Drag%)
(JR.registerType "GDInstructionState_Drag" GDInstructionState_Drag%)

(define (GDInstructionState_Drag.jinit_4 this _layer _behavior _x _y)
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_layer this _layer)
            (JR.set-field! f_behavior this _behavior)
            (JR.set-field! f_offsetX this (JR.i32 (- _x (JR.send _layer jm_getXP_0))))
            (JR.set-field! f_offsetY this (JR.i32 (- _y (JR.send _layer jm_getYP_0)))))))
(define (GDInstructionState_Drag.jnew_4 _layer _behavior _x _y)
  (define this (new GDInstructionState_Drag% [jclass "GDInstructionState_Drag"]))
  (GDInstructionState_Drag.jinit_4 this _layer _behavior _x _y)
  this)


(define GDInstructionState_DragOrigin%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_DragOrigin")
    (field [f_anyType JR.null])
    (field [f_behavior JR.null])
    (field [f_x 0])
    (field [f_y 0])))
(define (GDInstructionState_DragOrigin.jclassValue) GDInstructionState_DragOrigin%)
(JR.registerType "GDInstructionState_DragOrigin" GDInstructionState_DragOrigin%)

(define (GDInstructionState_DragOrigin.jinit_2 this _layer _behavior)
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_anyType this (JR.get-field f_gdObject _layer))
            (JR.set-field! f_behavior this _behavior)
            (JR.set-field! f_x this (JR.send _layer jm_getXP_0))
            (JR.set-field! f_y this (JR.send _layer jm_getYP_0)))))
(define (GDInstructionState_DragOrigin.jnew_2 _layer _behavior)
  (define this (new GDInstructionState_DragOrigin% [jclass "GDInstructionState_DragOrigin"]))
  (GDInstructionState_DragOrigin.jinit_2 this _layer _behavior)
  this)


(define GDInstructionState_OrientationSource%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_OrientationSource")
    (define/public (jm_update_2 _state _listening)
    (let ()
      (let/ec jreturn (void))))))
(define (GDInstructionState_OrientationSource.jclassValue) GDInstructionState_OrientationSource%)
(JR.registerType "GDInstructionState_OrientationSource" GDInstructionState_OrientationSource%)

(define (GDInstructionState_OrientationSource.jinit_0 this)
  (void))
(define (GDInstructionState_OrientationSource.jnew_0)
  (define this (new GDInstructionState_OrientationSource% [jclass "GDInstructionState_OrientationSource"]))
  (GDInstructionState_OrientationSource.jinit_0 this)
  this)


(define GDInstructionState_ObjectTimer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_ObjectTimer")
    (field [f_start 0])
    (field [f_pausedAt 0])
    (define/public (jm_elapsed_1 _now)
    (let ()
      (let/ec jreturn
            (jreturn (JR.i64 (- (if (< (JR.get-field f_pausedAt this) 0) _now (JR.get-field f_pausedAt this)) (JR.get-field f_start this)))))))))
(define (GDInstructionState_ObjectTimer.jclassValue) GDInstructionState_ObjectTimer%)
(JR.registerType "GDInstructionState_ObjectTimer" GDInstructionState_ObjectTimer%)

(define (GDInstructionState_ObjectTimer.jinit_1 this _now)
        
        (set-field! f_pausedAt this (JR.i32 (- 1)))
    (let ()
      (let/ec jreturn
            (JR.set-field! f_start this _now))))
(define (GDInstructionState_ObjectTimer.jnew_1 _now)
  (define this (new GDInstructionState_ObjectTimer% [jclass "GDInstructionState_ObjectTimer"]))
  (GDInstructionState_ObjectTimer.jinit_1 this _now)
  this)


(define GDInstructionState_DeferredCall%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_DeferredCall")
    (field [f_due 0])
    (field [f_action JR.null])))
(define (GDInstructionState_DeferredCall.jclassValue) GDInstructionState_DeferredCall%)
(JR.registerType "GDInstructionState_DeferredCall" GDInstructionState_DeferredCall%)

(define (GDInstructionState_DeferredCall.jinit_2 this _due _action)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_due this _due)
            (JR.set-field! f_action this _action))))
(define (GDInstructionState_DeferredCall.jnew_2 _due _action)
  (define this (new GDInstructionState_DeferredCall% [jclass "GDInstructionState_DeferredCall"]))
  (GDInstructionState_DeferredCall.jinit_2 this _due _action)
  this)


(define GDInstructionState_LinkedPress%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_LinkedPress")
    (field [f_slots JR.null])
    (field [f_sourceSlot 0])
    (field [f_targetSlot 0])
    (field [f_previousSource JR.null])
    (field [f_previousTarget JR.null])
    (field [f_previousPicks JR.null])))
(define (GDInstructionState_LinkedPress.jclassValue) GDInstructionState_LinkedPress%)
(JR.registerType "GDInstructionState_LinkedPress" GDInstructionState_LinkedPress%)

(define (GDInstructionState_LinkedPress.jinit_4 this _slots _sourceSlot _targetSlot _picks)
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_slots this _slots)
            (JR.set-field! f_sourceSlot this _sourceSlot)
            (JR.set-field! f_targetSlot this _targetSlot)
            (JR.set-field! f_previousSource this (vector-ref _slots _sourceSlot))
            (JR.set-field! f_previousTarget this (vector-ref _slots _targetSlot))
            (JR.set-field! f_previousPicks this (HashMap.jnew_1 _picks)))))
(define (GDInstructionState_LinkedPress.jnew_4 _slots _sourceSlot _targetSlot _picks)
  (define this (new GDInstructionState_LinkedPress% [jclass "GDInstructionState_LinkedPress"]))
  (GDInstructionState_LinkedPress.jinit_4 this _slots _sourceSlot _targetSlot _picks)
  this)


(define GDInstructionState_Attachment%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_Attachment")
    (field [f_base JR.null])
    (field [f_dx 0])
    (field [f_dy 0])
    (field [f_start 0])
    (field [f_offset 0])
    (field [f_baseX 0.0])
    (field [f_baseY 0.0])
    (field [f_lastX 0.0])
    (field [f_lastY 0.0])
    (define/public (jm_apply_1 _child)
    (let ([_angle JR.null][_radians JR.null][_cos JR.null][_sin JR.null][_sx JR.null][_sy JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
            (set! _angle (JR.send (JR.get-field f_gdObject (JR.get-field f_base this)) jm_Angle_0))
            (set! _radians (toRadians (JR.i32 (- _angle (JR.get-field f_start this)))))
            (set! _cos (cos _radians))
            (set! _sin (sin _radians))
            (set! _sx (max (JR.f32 0.0001) (abs (JR.get-field f_scaleX (JR.get-field f_gdObject (JR.get-field f_base this))))))
            (set! _sy (max (JR.f32 0.0001) (abs (JR.get-field f_scaleY (JR.get-field f_gdObject (JR.get-field f_base this))))))
            (set! _dx (JR.f32 (JR.fdiv (JR.f32 (* (JR.f32 (JR.get-field f_dx this)) _sx)) (JR.get-field f_baseX this))))
            (set! _dy (JR.f32 (JR.fdiv (JR.f32 (* (JR.f32 (JR.get-field f_dy this)) _sy)) (JR.get-field f_baseY this))))
            (when (or (not (= _sx (JR.get-field f_lastX this))) (not (= _sy (JR.get-field f_lastY this))))
                (begin
                (JR.update! (JR.get-field f_scaleX (JR.get-field f_gdObject _child)) jold (JR.f32 (* jold (JR.fdiv _sx (JR.get-field f_lastX this)))))
                (JR.update! (JR.get-field f_scaleY (JR.get-field f_gdObject _child)) jold (JR.f32 (* jold (JR.fdiv _sy (JR.get-field f_lastY this)))))
                (JR.send _child jm_updateSize_0)
                (JR.set-field! f_lastX this _sx)
                (JR.set-field! f_lastY this _sy)))
            (JR.send _child jm_setPosition_3 (JR.i32 (- (JR.i32 (+ (JR.send (JR.get-field f_gdObject (JR.get-field f_base this)) jm_CenterX_0) (JR.castIntegral 'INT (JR.round JR.d2l (- (* _dx _cos) (* _dy _sin)))))) (JR.idiv (JR.get-field f_width (JR.get-field f_gdObject _child)) 2))) (JR.i32 (- (JR.i32 (+ (JR.send (JR.get-field f_gdObject (JR.get-field f_base this)) jm_CenterY_0) (JR.castIntegral 'INT (JR.round JR.d2l (+ (* _dx _sin) (* _dy _cos)))))) (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject _child)) 2))) (JR.send _child jm_getZP_0))
            (JR.send (JR.get-field f_gdObject _child) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.i32 (+ _angle (JR.get-field f_offset this)))) _child)
            (JR.send _child jm_updateGDObject_1 0))))))
(define (GDInstructionState_Attachment.jclassValue) GDInstructionState_Attachment%)
(JR.registerType "GDInstructionState_Attachment" GDInstructionState_Attachment%)

(define (GDInstructionState_Attachment.jinit_2 this _child _base)
        
        
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_base this _base)
            (JR.set-field! f_start this (JR.send (JR.get-field f_gdObject _base) jm_Angle_0))
            (JR.set-field! f_baseX this (max (JR.f32 0.0001) (abs (JR.get-field f_scaleX (JR.get-field f_gdObject _base)))))
            (JR.set-field! f_baseY this (max (JR.f32 0.0001) (abs (JR.get-field f_scaleY (JR.get-field f_gdObject _base)))))
            (JR.set-field! f_lastX this (JR.get-field f_baseX this))
            (JR.set-field! f_lastY this (JR.get-field f_baseY this))
            (JR.set-field! f_offset this (JR.i32 (- (JR.send (JR.get-field f_gdObject _child) jm_Angle_0) (JR.get-field f_start this))))
            (JR.set-field! f_dx this (JR.i32 (- (JR.send (JR.get-field f_gdObject _child) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _base) jm_CenterX_0))))
            (JR.set-field! f_dy this (JR.i32 (- (JR.send (JR.get-field f_gdObject _child) jm_CenterY_0) (JR.send (JR.get-field f_gdObject _base) jm_CenterY_0)))))))
(define (GDInstructionState_Attachment.jnew_2 _child _base)
  (define this (new GDInstructionState_Attachment% [jclass "GDInstructionState_Attachment"]))
  (GDInstructionState_Attachment.jinit_2 this _child _base)
  this)


(define GDInstructionState_Fade%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_Fade")
    (field [f_channels JR.null])
    (field [f_index 0])
    (field [f_channel JR.null])
    (field [f_initial 0])
    (field [f_target 0])
    (field [f_start 0])
    (field [f_duration 0])
    (define/public (jm_step_1 _now)
    (let ([_ratio JR.null][_volume JR.null])
      (let/ec jreturn
            (when (not (eq? (JR.send (JR.get-field f_channels this) jm_get_1 (JR.get-field f_index this)) (JR.get-field f_channel this)))
                (begin
                (jreturn #t)))
            (set! _ratio (if (<= (JR.get-field f_duration this) 0) 1 (min 1 (JR.fdiv (max 0 (JR.i64 (- _now (JR.get-field f_start this)))) (JR.toDouble (JR.get-field f_duration this))))))
            (set! _volume (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble (JR.get-field f_initial this)) (* (JR.toDouble (JR.i32 (- (JR.get-field f_target this) (JR.get-field f_initial this)))) _ratio)))))
            (JR.send (JR.get-field f_channel this) jm_setVolume_1 _volume)
            (JR.set-field! f_volumeFraction (JR.get-field f_channel this) 0.0)
            (jreturn (>= _ratio 1.0)))))))
(define (GDInstructionState_Fade.jclassValue) GDInstructionState_Fade%)
(JR.registerType "GDInstructionState_Fade" GDInstructionState_Fade%)

(define (GDInstructionState_Fade.jinit_4 this _channels _index _target _duration)
        
        
        
        
        
        (set-field! f_start this (JR.currentTimeMillis))
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_channels this _channels)
            (JR.set-field! f_index this _index)
            (JR.set-field! f_channel this (JR.send _channels jm_get_1 _index))
            (JR.set-field! f_initial this (JR.get-field f_volume (JR.get-field f_channel this)))
            (JR.set-field! f_target this (max 0 (min 100 _target)))
            (JR.set-field! f_duration this _duration))))
(define (GDInstructionState_Fade.jnew_4 _channels _index _target _duration)
  (define this (new GDInstructionState_Fade% [jclass "GDInstructionState_Fade"]))
  (GDInstructionState_Fade.jinit_4 this _channels _index _target _duration)
  this)


(define GDInstructionState_Response%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionState_Response")
    (field [f_generation 0])
    (field [f_destination JR.null])
    (field [f_body JR.null])
    (field [f_continuation JR.null])))
(define (GDInstructionState_Response.jclassValue) GDInstructionState_Response%)
(JR.registerType "GDInstructionState_Response" GDInstructionState_Response%)

(define (GDInstructionState_Response.jinit_4 this _generation _destination _body _continuation)
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_continuation this _continuation)
            (JR.set-field! f_generation this _generation)
            (JR.set-field! f_destination this _destination)
            (JR.set-field! f_body this _body))))
(define (GDInstructionState_Response.jnew_4 _generation _destination _body _continuation)
  (define this (new GDInstructionState_Response% [jclass "GDInstructionState_Response"]))
  (GDInstructionState_Response.jinit_4 this _generation _destination _body _continuation)
  this)




