;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Mutable state shared by the instruction nodes of one scene. 
(ns GDInstructionState)

(JR/register 'GDInstructionState nil '[])

(def jsv_RETURN_TWEEN (atom nil))
(def jsv_orientationSource (atom nil))
(def jsv_NO_PHYSICS_POINTER (atom 0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_RETURN_TWEEN [] (JR/ensure-init jclinit-state jclinit) @jsv_RETURN_TWEEN)
(defn jstatic_set_RETURN_TWEEN [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_RETURN_TWEEN v))
(defn jstatic_orientationSource [] (JR/ensure-init jclinit-state jclinit) @jsv_orientationSource)
(defn jstatic_set_orientationSource [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_orientationSource v))
(defn jstatic_NO_PHYSICS_POINTER [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_PHYSICS_POINTER)
(defn jstatic_set_NO_PHYSICS_POINTER [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_PHYSICS_POINTER v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_RETURN_TWEEN "__CancellableDraggable")
    (reset! jsv_orientationSource (GDInstructionState_OrientationSource/jnew_0))
    (reset! jsv_NO_PHYSICS_POINTER java.lang.Integer/MIN_VALUE)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :dialogue nil)
  (JR/fdefault this :layerManager nil)
  (JR/fdefault this :variables nil)
  (JR/fdefault this :quests nil)
  (JR/fdefault this :layerTimeScale nil)
  (JR/fdefault this :cameraZooms nil)
  (JR/fdefault this :dungeonLayers nil)
  (JR/fdefault this :cameraAngles nil)
  (JR/fdefault this :cameraX nil)
  (JR/fdefault this :cameraY nil)
  (JR/fdefault this :originalColors nil)
  (JR/fdefault this :effects nil)
  (JR/fdefault this :storage nil)
  (JR/fdefault this :down nil)
  (JR/fdefault this :pressed nil)
  (JR/fdefault this :released nil)
  (JR/fdefault this :releasedControllers nil)
  (JR/fdefault this :voiceRecognition nil)
  (JR/fdefault this :controllerPresses nil)
  (JR/fdefault this :controllerReleases nil)
  (JR/fdefault this :heldButtons nil)
  (JR/fdefault this :controllerDown nil)
  (JR/fdefault this :sceneStarted false)
  (JR/fdefault this :fades nil)
  (JR/fdefault this :responses nil)
  (JR/fdefault this :heldEvents nil)
  (JR/fdefault this :opened false)
  (JR/fdefault this :resumed false)
  (JR/fdefault this :touchStarted false)
  (JR/fdefault this :attracted nil)
  (JR/fdefault this :curves nil)
  (JR/fdefault this :swipe nil)
  (JR/fdefault this :objectSwipe nil)
  (JR/fdefault this :touchStarts nil)
  (JR/fdefault this :touchEnds nil)
  (JR/fdefault this :layerListMap nil)
  (JR/fdefault this :touchPoints nil)
  (JR/fdefault this :structureStrings nil)
  (JR/fdefault this :clickedObject nil)
  (JR/fdefault this :pressedPoints nil)
  (JR/fdefault this :clickStarts nil)
  (JR/fdefault this :clickEnds nil)
  (JR/fdefault this :layersVisible nil)
  (JR/fdefault this :disabledBehaviors nil)
  (JR/fdefault this :bombCandidates nil)
  (JR/fdefault this :stacks nil)
  (JR/fdefault this :flipNames nil)
  (JR/fdefault this :spritePoints nil)
  (JR/fdefault this :reflections nil)
  (JR/fdefault this :pressedButton 0)
  (JR/fdefault this :pressNumber 0)
  (JR/fdefault this :randomIndex 0)
  (JR/fdefault this :selectorStart 0)
  (JR/fdefault this :switches nil)
  (JR/fdefault this :previousSwitches nil)
  (JR/fdefault this :selectedTool nil)
  (JR/fdefault this :shadows nil)
  (JR/fdefault this :panelControls nil)
  (JR/fdefault this :eventForces nil)
  (JR/fdefault this :joystickPads nil)
  (JR/fdefault this :stickAngles nil)
  (JR/fdefault this :touchSticks nil)
  (JR/fdefault this :idlePoint nil)
  (JR/fdefault this :dialogs nil)
  (JR/fdefault this :titleClicks nil)
  (JR/fdefault this :orbits nil)
  (JR/fdefault this :sceneFractions nil)
  (JR/fdefault this :eventNumbers nil)
  (JR/fdefault this :groupCamera false)
  (JR/fdefault this :drags nil)
  (JR/fdefault this :dropped nil)
  (JR/fdefault this :dragOrigins nil)
  (JR/fdefault this :dragReturns nil)
  (JR/fdefault this :cancelledDrags nil)
  (JR/fdefault this :spawners nil)
  (JR/fdefault this :linkMotion nil)
  (JR/fdefault this :sliderValues nil)
  (JR/fdefault this :sliderMaximum nil)
  (JR/fdefault this :viewControls nil)
  (JR/fdefault this :controlPointers nil)
  (JR/fdefault this :sampledX 0)
  (JR/fdefault this :sampledY 0)
  (JR/fdefault this :sampledColor 0)
  (JR/fdefault this :sampled false)
  (JR/fdefault this :strokeLayers nil)
  (JR/fdefault this :strokeBackground 0)
  (JR/fdefault this :displayImageUnavailable false)
  (JR/fdefault this :noise nil)
  (JR/fdefault this :fieldPaths nil)
  (JR/fdefault this :noiseFrequencies nil)
  (JR/fdefault this :noiseOctaves nil)
  (JR/fdefault this :noisePersistence nil)
  (JR/fdefault this :noiseLacunarity nil)
  (JR/fdefault this :rayX 0.0)
  (JR/fdefault this :rayY 0.0)
  (JR/fdefault this :rayZ 0.0)
  (JR/fdefault this :rayDX 0.0)
  (JR/fdefault this :rayDY 0.0)
  (JR/fdefault this :rayDZ 0.0)
  (JR/fdefault this :intersectionX 0.0)
  (JR/fdefault this :intersectionY 0.0)
  (JR/fdefault this :hasViewRay false)
  (JR/fdefault this :cameraPitch 0.0)
  (JR/fdefault this :cameraYaw 0.0)
  (JR/fdefault this :relativePointer nil)
  (JR/fdefault this :timeScale 0.0)
  (JR/fdefault this :dialogueDelta 0.0)
  (JR/fdefault this :orientationListening false)
  (JR/fdefault this :orientationAvailable false)
  (JR/fdefault this :orientationFromDevice false)
  (JR/fdefault this :alpha 0.0)
  (JR/fdefault this :beta 0.0)
  (JR/fdefault this :gamma 0.0)
  (JR/fdefault this :saves nil)
  (JR/fdefault this :flock nil)
  (JR/fdefault this :vibration nil)
  (JR/fdefault this :sceneMillis 0)
  (JR/fdefault this :objectTimers nil)
  (JR/fdefault this :tweens nil)
  (JR/fdefault this :cursorSampleFrame 0)
  (JR/fdefault this :lastCursorMotion 0)
  (JR/fdefault this :cursorX 0)
  (JR/fdefault this :cursorY 0)
  (JR/fdefault this :movedCursor false)
  (JR/fdefault this :deferred nil)
  (JR/fdefault this :timerStarts nil)
  (JR/fdefault this :pausedTimers nil)
  (JR/fdefault this :sceneRemainder 0.0)
  (JR/fdefault this :layerRemainders nil)
  (JR/fdefault this :layerDeltas nil)
  (JR/fdefault this :frameTimes nil)
  (JR/fdefault this :framesPerSecond 0.0)
  (JR/fdefault this :frameIndex 0)
  (JR/fdefault this :generation 0)
  (JR/fdefault this :lights nil)
  (JR/fdefault this :topDown nil)
  (JR/fdefault this :roomCamera nil)
  (JR/fdefault this :unitSelection nil)
  (JR/fdefault this :sliderNumbers nil)
  (JR/fdefault this :paths nil)
  (JR/fdefault this :navigation nil)
  (JR/fdefault this :flashes nil)
  (JR/fdefault this :platforms nil)
  (JR/fdefault this :hedgehog nil)
  (JR/fdefault this :worlds nil)
  (JR/fdefault this :jointConnectors nil)
  (JR/fdefault this :externalX 0)
  (JR/fdefault this :externalY 0)
  (JR/fdefault this :worldImages nil)
  (JR/fdefault this :followedViews nil)
  (JR/fdefault this :followLimits nil)
  (JR/fdefault this :lastPressedCode 0)
  (JR/fdefault this :keySeen false)
  (JR/fdefault this :polledLetters 0)
  (JR/fdefault this :controllerNames nil)
  (JR/fdefault this :controllerButtons nil)
  (JR/fdefault this :lastButtonIds nil)
  (JR/fdefault this :stickPositions nil)
  (JR/fdefault this :pollsSpace false)
  (JR/fdefault this :pollsControl false)
  (JR/fdefault this :releasedGroups nil)
  (JR/fdefault this :linkedPresses nil)
  (JR/fdefault this :nearestByNode nil)
  (JR/fdefault this :instanceRandom nil)
  (JR/fdefault this :instancePicks nil)
  (JR/fdefault this :oscillations nil)
  (JR/fdefault this :attachments nil)
  (JR/fdefault this :depthOffsets nil)
  (JR/fdefault this :creationDepths nil)
  (JR/fdefault this :initialDepthPending false)
  (JR/fdefault this :initialDepthChecked false)
    (JR/fset this :dialogue (GDDialogueTree/jnew_0))
    (JR/fset this :layerManager (JR/scall 'AllBinaryGameLayerManager :jm_getNullInstance_0))
    (JR/fset this :variables (GDInstructionVariables/jnew_0))
    (JR/fset this :quests (GDQuestUI/jnew_0))
    (JR/fset this :layerTimeScale (JR/jvm-new java.util.HashMap))
    (JR/fset this :cameraZooms (JR/jvm-new java.util.HashMap))
    (JR/fset this :dungeonLayers (JR/jvm-new java.util.HashSet))
    (JR/fset this :cameraAngles (JR/jvm-new java.util.HashMap))
    (JR/fset this :cameraX (JR/jvm-new java.util.HashMap))
    (JR/fset this :cameraY (JR/jvm-new java.util.HashMap))
    (JR/fset this :originalColors (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :effects (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :storage (JR/jvm-new java.util.HashMap))
    (JR/fset this :down (JR/jvm-new java.util.HashSet))
    (JR/fset this :pressed (JR/jvm-new java.util.HashSet))
    (JR/fset this :released (JR/jvm-new java.util.HashSet))
    (JR/fset this :releasedControllers (JR/jvm-new java.util.HashSet))
    (JR/fset this :voiceRecognition (GDVoiceRecognition/jnew_0))
    (JR/fset this :controllerPresses (JR/jvm-new java.util.HashMap))
    (JR/fset this :controllerReleases (JR/jvm-new java.util.HashMap))
    (JR/fset this :heldButtons (JR/jvm-new java.util.HashMap))
    (JR/fset this :controllerDown (JR/jvm-new java.util.HashMap))
    (JR/fset this :fades (JR/jvm-new java.util.ArrayList))
    (JR/fset this :responses (JR/jvm-new java.util.concurrent.ConcurrentLinkedQueue))
    (JR/fset this :heldEvents (JR/jvm-new java.util.HashSet))
    (JR/fset this :attracted (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :curves (GDCurvePath/jnew_0))
    (JR/fset this :swipe (GDInstructionState_Swipe/jnew_0))
    (JR/fset this :objectSwipe (GDInstructionState_Swipe/jnew_0))
    (JR/fset this :touchStarts (JR/jvm-new java.util.ArrayList))
    (JR/fset this :touchEnds (JR/jvm-new java.util.HashSet))
    (JR/fset this :layerListMap (JR/jvm-new java.util.HashMap))
    (JR/fset this :touchPoints (JR/jvm-new java.util.HashMap))
    (JR/fset this :structureStrings (JR/jvm-new java.util.HashMap))
    (JR/fset this :clickedObject "")
    (JR/fset this :pressedPoints (JR/jvm-new java.util.HashMap))
    (JR/fset this :clickStarts (JR/jvm-new java.util.ArrayList))
    (JR/fset this :clickEnds (JR/jvm-new java.util.ArrayList))
    (JR/fset this :layersVisible (JR/jvm-new java.util.HashMap))
    (JR/fset this :disabledBehaviors (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :bombCandidates (JR/jvm-new java.util.ArrayList))
    (JR/fset this :stacks (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :flipNames (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :spritePoints (JR/jvm-new java.util.HashMap))
    (JR/fset this :reflections (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :pressedButton 1)
    (JR/fset this :selectorStart (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :switches (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :previousSwitches (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :selectedTool "None")
    (JR/fset this :shadows (JR/jvm-new java.util.HashMap))
    (JR/fset this :panelControls (GDPanelControls/jnew_0))
    (JR/fset this :eventForces (GDEventForces/jnew_0))
    (JR/fset this :joystickPads (JR/jvm-new java.util.HashMap))
    (JR/fset this :stickAngles (JR/jvm-new java.util.HashMap))
    (JR/fset this :touchSticks (JR/jvm-new java.util.HashMap))
    (JR/fset this :idlePoint (GPoint/jnew_3 0 0 0))
    (JR/fset this :dialogs (GDSettingsDialog_Values/jnew_0))
    (JR/fset this :titleClicks (JR/jvm-new java.util.HashMap))
    (JR/fset this :orbits (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :sceneFractions (JR/jvm-new java.util.HashMap))
    (JR/fset this :eventNumbers (JR/jvm-new java.util.HashMap))
    (JR/fset this :drags (JR/jvm-new java.util.HashMap))
    (JR/fset this :dropped (JR/jvm-new java.util.HashSet))
    (JR/fset this :dragOrigins (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :dragReturns (JR/jvm-new java.util.HashMap))
    (JR/fset this :cancelledDrags (JR/jvm-new java.util.HashSet))
    (JR/fset this :spawners (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :linkMotion (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :sliderValues (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :sliderMaximum (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :viewControls (JR/jvm-new java.util.ArrayList))
    (JR/fset this :controlPointers (JR/jvm-new java.util.HashMap))
    (JR/fset this :strokeLayers (JR/jvm-new java.util.ArrayList))
    (JR/fset this :noise (GDNoise2D/jnew_0))
    (JR/fset this :fieldPaths (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :noiseFrequencies (JR/jvm-new java.util.HashMap))
    (JR/fset this :noiseOctaves (JR/jvm-new java.util.HashMap))
    (JR/fset this :noisePersistence (JR/jvm-new java.util.HashMap))
    (JR/fset this :noiseLacunarity (JR/jvm-new java.util.HashMap))
    (JR/fset this :relativePointer (GDRelativePointer/jnew_0))
    (JR/fset this :timeScale 1.0)
    (JR/fset this :saves (GDSceneSave/jnew_0))
    (JR/fset this :flock (GDFlock/jnew_0))
    (JR/fset this :vibration (GDDeviceVibration/jnew_0))
    (JR/fset this :objectTimers (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :tweens (GDPositionTweens/jnew_0))
    (JR/fset this :cursorSampleFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :deferred (JR/jvm-new java.util.ArrayList))
    (JR/fset this :timerStarts (JR/jvm-new java.util.HashMap))
    (JR/fset this :pausedTimers (JR/jvm-new java.util.HashMap))
    (JR/fset this :layerRemainders (JR/jvm-new java.util.HashMap))
    (JR/fset this :layerDeltas (JR/jvm-new java.util.HashMap))
    (JR/fset this :frameTimes (JR/jvm-new java.util.ArrayDeque))
    (JR/fset this :lights (GDLightMap/jnew_0))
    (JR/fset this :topDown (GDTopDownMotion/jnew_0))
    (JR/fset this :roomCamera (GDRoomCamera/jnew_0))
    (JR/fset this :unitSelection (GDRtsSelection/jnew_0))
    (JR/fset this :sliderNumbers (JR/jvm-new java.util.HashMap))
    (JR/fset this :paths (GDPathMotion/jnew_0))
    (JR/fset this :navigation (GDPathMotion/jnew_0))
    (JR/fset this :flashes (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :platforms (GDPlatformMotion/jnew_0))
    (JR/fset this :hedgehog (GDHedgehogMotion/jnew_0))
    (JR/fset this :worlds (JR/jvm-new java.util.ArrayList 1))
    (JR/fset this :jointConnectors (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :worldImages (JR/jvm-new java.util.HashMap))
    (JR/fset this :followedViews (JR/jvm-new java.util.HashMap))
    (JR/fset this :followLimits (JR/jvm-new java.util.HashMap))
    (JR/fset this :controllerNames (JR/jvm-new java.util.HashMap))
    (JR/fset this :controllerButtons (JR/jvm-new java.util.HashMap))
    (JR/fset this :lastButtonIds (JR/jvm-new java.util.HashMap))
    (JR/fset this :stickPositions (JR/jvm-new java.util.HashMap))
    (JR/fset this :releasedGroups (JR/jvm-new java.util.HashMap))
    (JR/fset this :linkedPresses (JR/jvm-new java.util.ArrayDeque))
    (JR/fset this :nearestByNode (JR/jvm-new java.util.HashMap))
    (JR/fset this :instanceRandom (JR/jvm-new java.util.Random))
    (JR/fset this :instancePicks (JR/jvm-new java.util.HashMap))
    (JR/fset this :oscillations (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :attachments (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :depthOffsets (JR/jvm-new java.util.HashMap))
    (JR/fset this :creationDepths (JR/jvm-new java.util.HashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDInstructionState)] (jinit_0 o) o))

    
(defn jm_cameraZoom_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :cameraZooms) :jm_getOrDefault_2 l_layer 1.0)))
(JR/signature 'GDInstructionState :jm_cameraZoom_1 "Ljava/lang/String;" 'jm_cameraZoom_1)

    
(defn jm_setCameraZoom_2 [this p_layer p_zoom]
  (let [ l_layer p_layer l_zoom p_zoom]
        (if (and (> l_zoom 0.0) (java.lang.Double/isFinite l_zoom))
            (do
            (JR/invoke (JR/fget this :cameraZooms) :jm_put_2 l_layer l_zoom)
            (if (JR/invoke (JR/fget this :dungeonLayers) :jm_contains_1 l_layer)
                (do
                (GDInstructionState/jm_projectView_3 this l_layer (GDInstructionState/jm_cameraLeft_1 this l_layer) (GDInstructionState/jm_cameraTop_1 this l_layer))))))))
(JR/signature 'GDInstructionState :jm_setCameraZoom_2 "Ljava/lang/String;D" 'jm_setCameraZoom_2)

    
(defn jm_copyCameraAngle_2 [this p_source p_destination]
  (let [ l_source p_source l_destination p_destination]
        (JR/invoke (JR/fget this :cameraAngles) :jm_put_2 l_destination (JR/invoke (JR/fget this :cameraAngles) :jm_getOrDefault_2 l_source 0.0))))
(JR/signature 'GDInstructionState :jm_copyCameraAngle_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_copyCameraAngle_2)

    
(defn jm_cameraLeft_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :cameraX) :jm_getOrDefault_2 l_layer 0)))
(JR/signature 'GDInstructionState :jm_cameraLeft_1 "Ljava/lang/String;" 'jm_cameraLeft_1)

    
(defn jm_cameraTop_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :cameraY) :jm_getOrDefault_2 l_layer 0)))
(JR/signature 'GDInstructionState :jm_cameraTop_1 "Ljava/lang/String;" 'jm_cameraTop_1)

    
(defn jm_installVoiceRecognition_1 [this p_service]
  (let [ l_service p_service]
        (JR/fset this :voiceRecognition l_service)))
(JR/signature 'GDInstructionState :jm_installVoiceRecognition_1 "Lorg/allbinary/game/canvas/GDVoiceRecognition;" 'jm_installVoiceRecognition_1)

    
(defn jm_firstMatch_2 [this p_event p_active]
  (let [ l_event p_event l_active p_active](JR/method
        (if l_active
            (do
            (JR/jreturn (JR/invoke (JR/fget this :heldEvents) :jm_add_1 l_event))))
        (JR/invoke (JR/fget this :heldEvents) :jm_remove_1 l_event)
        false)))
(JR/signature 'GDInstructionState :jm_firstMatch_2 "IZ" 'jm_firstMatch_2)

    
(defn jm_booleanArgument_3 [this p_values p_numbers p_index]
  (let [ l_values p_values l_numbers p_numbers l_index p_index l_value (volatile! nil)](JR/method
        (if (and (and (some? l_values) (< l_index (JR/alen l_values))) (some? (JR/aget* l_values l_index)))
            (do
            (vreset! l_value (JR/to-string-of (JR/aget* l_values l_index)))
            (JR/jreturn (or (or (java.lang.Boolean/parseBoolean @l_value) (JR/sequals "1" @l_value)) (JR/invoke "yes" :jm_equalsIgnoreCase_1 @l_value)))))
        (and (and (some? l_numbers) (< l_index (JR/alen l_numbers))) (not (== (JR/aget* l_numbers l_index) 0))))))
(JR/signature 'GDInstructionState :jm_booleanArgument_3 "[Ljava/lang/Object;[II" 'jm_booleanArgument_3)

    
(defn jm_swipePoint_1 [this p_expression]
  (let [ l_expression p_expression]
        (JR/i32 (JR/invoke (JR/fget this :objectSwipe) :jm_measure_1 l_expression))))
(JR/signature 'GDInstructionState :jm_swipePoint_1 "Ljava/lang/String;" 'jm_swipePoint_1)

    
(defn jm_layerVisible_1 [this p_name]
  (let [ l_name p_name]
        (JR/invoke (JR/fget this :layersVisible) :jm_getOrDefault_2 l_name true)))
(JR/signature 'GDInstructionState :jm_layerVisible_1 "Ljava/lang/String;" 'jm_layerVisible_1)

    
(defn jm_setLayerVisible_2 [this p_name p_visible]
  (let [ l_name p_name l_visible p_visible]
        (JR/invoke (JR/fget this :layersVisible) :jm_put_2 l_name l_visible)))
(JR/signature 'GDInstructionState :jm_setLayerVisible_2 "Ljava/lang/String;Z" 'jm_setLayerVisible_2)

    
(defn jm_initiallyHidden_1 [this p_name]
  (let [ l_name p_name]
        (JR/invoke (JR/fget this :layersVisible) :jm_putIfAbsent_2 l_name false)))
(JR/signature 'GDInstructionState :jm_initiallyHidden_1 "Ljava/lang/String;" 'jm_initiallyHidden_1)

    
(defn jm_inside_2 [this p_layer p_point]
  (let [ l_layer p_layer l_point p_point]
        (GDInstructionState/jm_inside_3 this l_layer (GDInstructionState/jm_groupCoordinate_3 this l_layer (JR/invoke l_point :jm_getX_0) true) (GDInstructionState/jm_groupCoordinate_3 this l_layer (JR/invoke l_point :jm_getY_0) false))))
(JR/signature 'GDInstructionState :jm_inside_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/graphics/GPoint;" 'jm_inside_2)

    
(defn jm_inside_3 [this p_layer p_x p_y]
  (let [ l_layer p_layer l_x p_x l_y p_y](JR/method
        (if (not (GDInstructionState/jm_layerVisible_1 this (JR/fget (JR/fget l_layer :gdObject) :gdLayerName)))
            (do
            (JR/jreturn false)))
        (if (JR/invoke l_layer :jm_hasPathOrigin_0)
            (do
            (JR/jreturn (JR/invoke l_layer :jm_pathContains_2 l_x l_y))))
        (JR/invoke (JR/scall 'RectangleCollisionUtil :jm_getInstance_0) :jm_isInside_6 (JR/invoke l_layer :jm_getXP_0) (JR/invoke l_layer :jm_hitTop_0) (JR/invoke l_layer :jm_getX2_0) (JR/invoke l_layer :jm_hitBottom_0) (JR/invoke l_layer :jm_sliderCoordinate_3 l_x l_y true) (JR/invoke l_layer :jm_sliderCoordinate_3 l_x l_y false)))))
(JR/signature 'GDInstructionState :jm_inside_3 "Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_inside_3)

    
(defn jm_enableBehavior_3 [this p_layer p_behavior p_enabled]
  (let [ l_layer p_layer l_behavior p_behavior l_enabled p_enabled]
        (if l_enabled
            (do
            (if (JR/invoke (JR/fget this :disabledBehaviors) :jm_containsKey_1 l_layer)
                (do
                (JR/invoke (JR/invoke (JR/fget this :disabledBehaviors) :jm_get_1 l_layer) :jm_remove_1 l_behavior))))
            (do
            (if (not (JR/invoke (JR/fget this :disabledBehaviors) :jm_containsKey_1 l_layer))
                (do
                (JR/invoke (JR/fget this :disabledBehaviors) :jm_put_2 l_layer (JR/jvm-new java.util.HashSet))))
            (JR/invoke (JR/invoke (JR/fget this :disabledBehaviors) :jm_get_1 l_layer) :jm_add_1 l_behavior)))))
(JR/signature 'GDInstructionState :jm_enableBehavior_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Z" 'jm_enableBehavior_3)

    
(defn jm_initializeBombPlayer_6 [this p_layer p_behavior p_id p_capacity p_range p_bombKey]
  (let [ l_layer p_layer l_behavior p_behavior l_id p_id l_capacity p_capacity l_range p_range l_bombKey p_bombKey l_prefix (volatile! nil)]
        (vreset! l_prefix (str (JR/s (str (JR/s "__behavior.") (JR/s l_behavior))) (JR/s ".")))
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (str (JR/s @l_prefix) (JR/s "Id")) l_id)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (str (JR/s @l_prefix) (JR/s "InitialBombCapacity")) l_capacity)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (str (JR/s @l_prefix) (JR/s "InitialBombRange")) l_range)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (str (JR/s @l_prefix) (JR/s "BombCapacity")) l_capacity)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (str (JR/s @l_prefix) (JR/s "BombRange")) l_range)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (str (JR/s @l_prefix) (JR/s "IsDead")) false)
        (if (not (JR/invoke l_bombKey :jm_isEmpty_0))
            (do
            (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) "Keys.Bomb" l_bombKey)))))
(JR/signature 'GDInstructionState :jm_initializeBombPlayer_6 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;DDDLjava/lang/String;" 'jm_initializeBombPlayer_6)

    
(defn jm_enabled_2 [this p_layer p_behavior]
  (let [ l_layer p_layer l_behavior p_behavior]
        (or (not (JR/invoke (JR/fget this :disabledBehaviors) :jm_containsKey_1 l_layer)) (not (JR/invoke (JR/invoke (JR/fget this :disabledBehaviors) :jm_get_1 l_layer) :jm_contains_1 l_behavior)))))
(JR/signature 'GDInstructionState :jm_enabled_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_enabled_2)

    
(defn jm_stack_1 [this p_owner]
  (let [ l_owner p_owner l_stack (volatile! nil) l_i (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :stacks) :jm_containsKey_1 l_owner))
            (do
            (JR/invoke (JR/fget this :stacks) :jm_put_2 l_owner (JR/jvm-new java.util.ArrayList))))
        (vreset! l_stack (JR/invoke (JR/fget this :stacks) :jm_get_1 l_owner))
        (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke @l_stack :jm_size_0) 1)))
            (JR/jfor false false (>= @l_i 0) (do (JR/vinc l_i -1 :int false))
            (if (JR/invoke (JR/invoke @l_stack :jm_get_1 @l_i) :jm_isDestroyed_0)
                (do
                (JR/remove-at @l_stack (int @l_i))))))
        @l_stack))
(JR/signature 'GDInstructionState :jm_stack_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_stack_1)

    
(defn jm_configureFlip_3 [this p_layer p_front p_back]
  (let [ l_layer p_layer l_front p_front l_back p_back]
        (if (not (JR/invoke (JR/fget this :flipNames) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :flipNames) :jm_put_2 l_layer (JR/afrom "String" 1 [l_front l_back]))))))
(JR/signature 'GDInstructionState :jm_configureFlip_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;" 'jm_configureFlip_3)

    
(defn jm_flipped_1 [this p_layer]
  (let [ l_layer p_layer]
        (and (JR/invoke (JR/fget this :flipNames) :jm_containsKey_1 l_layer) (JR/invoke (JR/aget* (JR/invoke (JR/fget this :flipNames) :jm_get_1 l_layer) 1) :jm_equals_1 (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimationFromIndex_1 (JR/fget (JR/fget l_layer :gdObject) :animation))))))
(JR/signature 'GDInstructionState :jm_flipped_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_flipped_1)

    
(defn jm_flip_2 [this p_layer p_back]
  (let [ l_layer p_layer l_back p_back l_name (volatile! nil)]
        (if (JR/invoke (JR/fget this :flipNames) :jm_containsKey_1 l_layer)
            (do
            (vreset! l_name (JR/aget* (JR/invoke (JR/fget this :flipNames) :jm_get_1 l_layer) (if l_back 1 0)))
            (if (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimation_1 (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimation_1 @l_name))
                (do
                (JR/invoke l_layer :jm_resetAnimation_0)))))))
(JR/signature 'GDInstructionState :jm_flip_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_flip_2)

    
(defn jm_needsSpritePoints_0 [this]
  (let []
        (JR/invoke (JR/fget this :spritePoints) :jm_isEmpty_0)))

    
(defn jm_registerPoint_5 [this p_name p_animation p_point p_x p_y]
  (let [ l_name p_name l_animation p_animation l_point p_point l_x p_x l_y p_y]
        (GDInstructionState/jm_registerPoint_7 this l_name l_animation l_point l_x l_y 0 0)))
(JR/signature 'GDInstructionState :jm_registerPoint_5 "Ljava/lang/String;ILjava/lang/String;II" 'jm_registerPoint_5)

    
(defn jm_registerPoint_7 [this p_name p_animation p_point p_x p_y p_originX p_originY]
  (let [ l_name p_name l_animation p_animation l_point p_point l_x p_x l_y p_y l_originX p_originX l_originY p_originY]
        (JR/invoke (JR/fget this :spritePoints) :jm_put_2 (str (JR/s (str (JR/s (str (JR/s (str (JR/s l_name) (JR/s "/"))) (JR/s l_animation))) (JR/s "/"))) (JR/s l_point)) (JR/afrom "INT" 1 [l_x l_y l_originX l_originY]))))
(JR/signature 'GDInstructionState :jm_registerPoint_7 "Ljava/lang/String;ILjava/lang/String;IIII" 'jm_registerPoint_7)

    
(defn jm_hasOffsetOrigin_2 [this p_anyType p_point]
  (let [ l_anyType p_anyType l_point p_point l_xy (volatile! nil)]
        (vreset! l_xy (JR/invoke (JR/fget this :spritePoints) :jm_get_1 (str (JR/s (str (JR/s (str (JR/s (str (JR/s (JR/fget l_anyType :name)) (JR/s "/"))) (JR/s (JR/fget l_anyType :animation)))) (JR/s "/"))) (JR/s l_point))))
        (and (some? @l_xy) (or (not (== (JR/aget* @l_xy 2) 0)) (not (== (JR/aget* @l_xy 3) 0))))))
(JR/signature 'GDInstructionState :jm_hasOffsetOrigin_2 "Lorg/allbinary/game/layout/GDObject;Ljava/lang/String;" 'jm_hasOffsetOrigin_2)

    
(defn jm_spriteWorldPoint_3 [this p_anyType p_point p_horizontal]
  (let [ l_anyType p_anyType l_point p_point l_horizontal p_horizontal l_xy (volatile! nil) l_base (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_angle (volatile! nil) l_offset (volatile! nil)](JR/method
        (vreset! l_xy (JR/invoke (JR/fget this :spritePoints) :jm_get_1 (str (JR/s (str (JR/s (str (JR/s (str (JR/s (JR/fget l_anyType :name)) (JR/s "/"))) (JR/s (JR/fget l_anyType :animation)))) (JR/s "/"))) (JR/s l_point))))
        (vreset! l_base (if l_horizontal (JR/invoke l_anyType :jm_X_0) (JR/invoke l_anyType :jm_Y_0)))
        (if (nil? @l_xy)
            (do
            (JR/jreturn @l_base)))
        (vreset! l_x (double (JR/c2i (* (JR/f32 (unchecked-int (unchecked-subtract (JR/aget* @l_xy 0) (JR/aget* @l_xy 2)))) (JR/fget l_anyType :scaleX)))))
        (vreset! l_y (double (JR/c2i (* (JR/f32 (unchecked-int (unchecked-subtract (JR/aget* @l_xy 1) (JR/aget* @l_xy 3)))) (JR/fget l_anyType :scaleY)))))
        (vreset! l_angle (java.lang.Math/toRadians (double (JR/invoke l_anyType :jm_Angle_0))))
        (vreset! l_offset (if l_horizontal (- (* @l_x (java.lang.Math/cos (double @l_angle))) (* @l_y (java.lang.Math/sin (double @l_angle)))) (JR/add (* @l_x (java.lang.Math/sin (double @l_angle))) (* @l_y (java.lang.Math/cos (double @l_angle))))))
        (unchecked-int (unchecked-add @l_base (JR/i32 (java.lang.Math/round (double @l_offset))))))))
(JR/signature 'GDInstructionState :jm_spriteWorldPoint_3 "Lorg/allbinary/game/layout/GDObject;Ljava/lang/String;Z" 'jm_spriteWorldPoint_3)

    
(defn jm_pointOffset_4 [this p_layer p_point p_axis p_fallback]
  (let [ l_layer p_layer l_point p_point l_axis p_axis l_fallback p_fallback l_key (volatile! nil)](JR/method
        (if (JR/invoke (JR/fget this :spritePoints) :jm_isEmpty_0)
            (do
            (JR/jreturn l_fallback)))
        (vreset! l_key (str (JR/s (str (JR/s (str (JR/s (str (JR/s (JR/fget (JR/fget l_layer :gdObject) :name)) (JR/s "/"))) (JR/s (JR/fget (JR/fget l_layer :gdObject) :animation)))) (JR/s "/"))) (JR/s l_point)))
        (if (JR/invoke (JR/fget this :spritePoints) :jm_containsKey_1 @l_key) (JR/aget* (JR/invoke (JR/fget this :spritePoints) :jm_get_1 @l_key) l_axis) l_fallback))))
(JR/signature 'GDInstructionState :jm_pointOffset_4 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;II" 'jm_pointOffset_4)

    
(defn jm_pointerDown_1 [this p_name]
  (let [ l_name p_name l_code (volatile! nil)]
        (vreset! l_code (if (JR/invoke "Right" :jm_equalsIgnoreCase_1 l_name) 3 (if (JR/invoke "Middle" :jm_equalsIgnoreCase_1 l_name) 2 1)))
        (and (GDInstructionState/jm_pointerDown_0 this) (== (JR/fget this :pressedButton) @l_code))))
(JR/signature 'GDInstructionState :jm_pointerDown_1 "Ljava/lang/String;" 'jm_pointerDown_1)

    
(defn jm_pressNumber_0 [this]
  (let []
        (JR/fget this :pressNumber)))

    
(defn jm_touchBeganOnSide_2 [this p_left p_width]
  (let [ l_left p_left l_width p_width l_ (volatile! nil) l_id (volatile! nil)](JR/method
        (let [jfe_N129887 (JR/invoke (JR/fget this :touchStarts) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N129887 :jm_hasNext_0) (vreset! l_id (JR/invoke jfe_N129887 :jm_next_0))
            (if (and (JR/invoke (JR/fget this :pressedPoints) :jm_containsKey_1 @l_id) (= (< (JR/invoke (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 @l_id) :jm_getX_0) (JR/idiv l_width 2)) l_left))
                (do
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDInstructionState :jm_touchBeganOnSide_2 "ZI" 'jm_touchBeganOnSide_2)

    
(defn jm_pointerDown_0 [this]
  (let []
        (not (JR/invoke (JR/fget this :pressedPoints) :jm_isEmpty_0))))

    
(defn jm_randomIndex_0 [this]
  (let []
        (JR/fget this :randomIndex)))

    
(defn jm_chooseRandom_2 [this p_layers p_visibility]
  (let [ l_layers p_layers l_visibility p_visibility l_count (volatile! nil) l_layer (volatile! nil) l_index (volatile! nil)]
        (vreset! l_count 0)
        (JR/fset this :randomIndex 0)
        (do (vreset! l_index 0)
            (JR/jfor false true (< @l_index (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_index))
            (if (or (JR/invoke @l_layer :jm_isDestroyed_0) (and (not (== l_visibility 0)) (not= (> l_visibility 0) (JR/invoke @l_layer :jm_isVisible_0))))
                (do
                (JR/jcontinue)))
            (JR/vinc l_count 1 :int false)
            (if (< (* (java.lang.Math/random) (double (JR/c2i @l_count))) 1.0)
                (do
                (JR/fset this :randomIndex @l_index)))))
        (> @l_count 0)))
(JR/signature 'GDInstructionState :jm_chooseRandom_2 "Lorg/allbinary/util/BasicArrayList;I" 'jm_chooseRandom_2)

    
(defn jm_pressedCenter_3 [this p_objects p_horizontal p_fallback]
  (let [ l_objects p_objects l_horizontal p_horizontal l_fallback p_fallback l_layer (volatile! nil) l_index (volatile! nil)](JR/method
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/invoke l_objects :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_layer (JR/invoke l_objects :jm_get_1 @l_index))
            (if (GDInstructionState/jm_pressing_1 this @l_layer)
                (do
                (JR/jreturn (if l_horizontal (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterY_0)))))))
        l_fallback)))
(JR/signature 'GDInstructionState :jm_pressedCenter_3 "Lorg/allbinary/util/BasicArrayList;ZI" 'jm_pressedCenter_3)

    
(defn jm_startingSelectors_0 [this]
  (let []
        (and (>= (JR/fget this :selectorStart) 0) (== (JR/fget this :selectorStart) (JR/fget this :frameIndex)))))

    
(defn jm_updateSelector_1 [this p_layer]
  (let [ l_layer p_layer l_point (volatile! nil) l_index (volatile! nil)]
        (if (< (JR/fget this :selectorStart) 0)
            (do
            (JR/fset this :selectorStart (JR/fget this :frameIndex))))
        (JR/fset (JR/fget l_layer :selector) :chosen 0)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/invoke (JR/fget this :clickEnds) :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_point (JR/invoke (JR/fget this :clickEnds) :jm_get_1 @l_index))
            (if (and (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :clickStarts) :jm_get_1 @l_index)) (GDInstructionState/jm_inside_2 this l_layer @l_point))
                (do
                (JR/invoke (JR/fget l_layer :selector) :jm_click_2 (unchecked-int (unchecked-subtract (JR/invoke @l_point :jm_getX_0) (JR/invoke l_layer :jm_getXP_0))) (unchecked-int (unchecked-subtract (JR/invoke @l_point :jm_getY_0) (JR/invoke l_layer :jm_getYP_0))))))))))
(JR/signature 'GDInstructionState :jm_updateSelector_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_updateSelector_1)

    
(defn jm_pressingAny_1 [this p_objects]
  (let [ l_objects p_objects l_i (volatile! nil)](JR/method
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_objects :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (if (GDInstructionState/jm_pressing_1 this (JR/invoke l_objects :jm_get_1 @l_i))
                (do
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDInstructionState :jm_pressingAny_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_pressingAny_1)

    
(defn jm_hasPointerInput_0 [this]
  (let []
        (or (not (JR/invoke (JR/fget this :pressedPoints) :jm_isEmpty_0)) (not (JR/invoke (JR/fget this :clickEnds) :jm_isEmpty_0)))))

    
(defn jm_updateSwitch_2 [this p_layer p_initial]
  (let [ l_layer p_layer l_initial p_initial l_value (volatile! nil)]
        (vreset! l_value (JR/invoke (JR/fget this :switches) :jm_getOrDefault_2 l_layer l_initial))
        (JR/invoke (JR/fget this :previousSwitches) :jm_put_2 l_layer @l_value)
        (if (not (JR/invoke (JR/fget this :switches) :jm_containsKey_1 l_layer))
            (do
            (GDInstructionState/jm_setSwitch_2 this l_layer @l_value)))
        (if (GDInstructionState/jm_clicked_1 this l_layer)
            (do
            (GDInstructionState/jm_setSwitch_2 this l_layer (not @l_value))))))
(JR/signature 'GDInstructionState :jm_updateSwitch_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_updateSwitch_2)

    
(defn jm_setSwitch_2 [this p_layer p_checked]
  (let [ l_layer p_layer l_checked p_checked]
        (JR/invoke (JR/fget this :switches) :jm_put_2 l_layer l_checked)
        (if (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimation_1 (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimationFromIndex_1 (if l_checked 1 0)))
            (do
            (JR/invoke l_layer :jm_resetAnimation_0)))))
(JR/signature 'GDInstructionState :jm_setSwitch_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_setSwitch_2)

    
(defn jm_checked_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :switches) :jm_getOrDefault_2 l_layer false)))
(JR/signature 'GDInstructionState :jm_checked_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_checked_1)

    
(defn jm_justSwitched_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value]
        (and (= (GDInstructionState/jm_checked_1 this l_layer) l_value) (not= (JR/invoke (JR/fget this :previousSwitches) :jm_getOrDefault_2 l_layer false) l_value))))
(JR/signature 'GDInstructionState :jm_justSwitched_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_justSwitched_2)

    
(defn jm_registerTouchStick_3 [this p_player p_identifier p_layers]
  (let [ l_player p_player l_identifier p_identifier l_layers p_layers]
        (JR/invoke (JR/fget this :touchSticks) :jm_put_2 (str (JR/s (str (JR/s l_player) (JR/s ":"))) (JR/s l_identifier)) l_layers)))
(JR/signature 'GDInstructionState :jm_registerTouchStick_3 "ILjava/lang/String;Lorg/allbinary/util/BasicArrayList;" 'jm_registerTouchStick_3)

    
(defn jm_touchStick_3 [this p_player p_identifier p_angle]
  (let [ l_player p_player l_identifier p_identifier l_angle p_angle l_layers (volatile! nil) l_layer (volatile! nil) l_index (volatile! nil)](JR/method
        (vreset! l_layers (JR/invoke (JR/fget this :touchSticks) :jm_get_1 (str (JR/s (str (JR/s l_player) (JR/s ":"))) (JR/s l_identifier))))
        (if (or (nil? @l_layers) (== (JR/invoke @l_layers :jm_size_0) 0))
            (do
            (JR/jreturn 0.0)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/invoke @l_layers :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_layer (JR/invoke @l_layers :jm_get_1 @l_index))
            (if (not (JR/eq (GDInstructionState/jm_stickPosition_1 this @l_layer) (JR/fget this :idlePoint)))
                (do
                (JR/jreturn (GDInstructionState/jm_joystick_2 this @l_layer l_angle))))))
        (if l_angle (GDInstructionState/jm_joystick_2 this (JR/invoke @l_layers :jm_get_1 0) true) 0))))
(JR/signature 'GDInstructionState :jm_touchStick_3 "ILjava/lang/String;Z" 'jm_touchStick_3)

    
(defn jm_stickPosition_1 [this p_layer]
  (let [ l_layer p_layer l_ (volatile! nil) l_id (volatile! nil)](JR/method
        (let [jfe_N134068 (JR/invoke (JR/invoke (JR/fget this :pressedPoints) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N134068 :jm_hasNext_0) (vreset! l_id (JR/invoke jfe_N134068 :jm_next_0))
            (if (and (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 @l_id)) (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 @l_id))
                (do
                (JR/jreturn (JR/invoke (JR/fget this :touchPoints) :jm_get_1 @l_id))))))
        (JR/fget this :idlePoint))))
(JR/signature 'GDInstructionState :jm_stickPosition_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_stickPosition_1)

    
(defn jm_joystick_2 [this p_layer p_angle]
  (let [ l_layer p_layer l_angle p_angle l_point (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_radius (volatile! nil)](JR/method
        (vreset! l_point (GDInstructionState/jm_stickPosition_1 this l_layer))
        (if (JR/eq @l_point (JR/fget this :idlePoint))
            (do
            (JR/jreturn (if l_angle (JR/invoke (JR/fget this :stickAngles) :jm_getOrDefault_2 l_layer 0.0) 0))))
        (vreset! l_x (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke @l_point :jm_getX_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0))))))
        (vreset! l_y (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke @l_point :jm_getY_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0))))))
        (vreset! l_radius (max 1 (* (min (JR/fget (JR/fget l_layer :gdObject) :width) (JR/fget (JR/fget l_layer :gdObject) :height)) 0.5)))
        (if (or (not (== @l_x 0.0)) (not (== @l_y 0.0)))
            (do
            (JR/invoke (JR/fget this :stickAngles) :jm_put_2 l_layer (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_y) (double @l_x)))))))
        (if l_angle (JR/invoke (JR/fget this :stickAngles) :jm_getOrDefault_2 l_layer 0.0) (min 1 (/ (double (java.lang.Math/hypot (double @l_x) (double @l_y))) @l_radius))))))
(JR/signature 'GDInstructionState :jm_joystick_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_joystick_2)

    
(defn jm_activateJoystick_2 [this p_layer p_pad]
  (let [ l_layer p_layer l_pad p_pad l_handle (volatile! nil) l_radians (volatile! nil) l_distance (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :joystickPads) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :joystickPads) :jm_put_2 l_layer (JR/invoke l_pad :jm_create_4 this (JR/invoke l_layer :jm_getXP_0) (JR/invoke l_layer :jm_getYP_0) (JR/fget (JR/fget l_layer :gdObject) :gdLayerName)))))
        (vreset! l_handle (JR/invoke (JR/fget this :joystickPads) :jm_get_1 l_layer))
        (vreset! l_radians (java.lang.Math/toRadians (double (GDInstructionState/jm_joystick_2 this l_layer true))))
        (vreset! l_distance (* (* (GDInstructionState/jm_joystick_2 this l_layer false) (min (JR/fget (JR/fget l_layer :gdObject) :width) (JR/fget (JR/fget l_layer :gdObject) :height))) 0.5))
        (vreset! l_x (JR/add (- (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0) (JR/div (JR/fget (JR/fget @l_handle :gdObject) :width) 2)) (JR/i32 (java.lang.Math/round (double (* @l_distance (java.lang.Math/cos (double @l_radians))))))))
        (vreset! l_y (JR/add (- (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0) (JR/div (JR/fget (JR/fget @l_handle :gdObject) :height) 2)) (JR/i32 (java.lang.Math/round (double (* @l_distance (java.lang.Math/sin (double @l_radians))))))))
        (JR/invoke @l_handle :jm_setPosition_3 @l_x @l_y (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getZP_0) 1)))
        (JR/invoke @l_handle :jm_updateGDObject_1 0)))
(JR/signature 'GDInstructionState :jm_activateJoystick_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_activateJoystick_2)

    
(defn jm_pressingX_1 [this p_layer]
  (let [ l_layer p_layer l_point (volatile! nil) l_ (volatile! nil) l_id (volatile! nil)](JR/method
        (let [jfe_N136075 (JR/invoke (JR/invoke (JR/fget this :pressedPoints) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N136075 :jm_hasNext_0) (vreset! l_id (JR/invoke jfe_N136075 :jm_next_0))
            (if (and (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 @l_id)) (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 @l_id))
                (do
                (vreset! l_point (JR/invoke (JR/fget this :touchPoints) :jm_get_1 @l_id))
                (JR/jreturn (JR/invoke l_layer :jm_sliderCoordinate_3 (JR/invoke @l_point :jm_getX_0) (JR/invoke @l_point :jm_getY_0) true))))))
        (JR/invoke l_layer :jm_getXP_0))))
(JR/signature 'GDInstructionState :jm_pressingX_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_pressingX_1)

    
(defn jm_pressedOutside_1 [this p_layer]
  (let [ l_layer p_layer l_ (volatile! nil) l_id (volatile! nil)](JR/method
        (let [jfe_N136422 (JR/invoke (JR/invoke (JR/fget this :pressedPoints) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N136422 :jm_hasNext_0) (vreset! l_id (JR/invoke jfe_N136422 :jm_next_0))
            (if (and (and (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 @l_id)) (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 @l_id)) (not (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :touchPoints) :jm_get_1 @l_id))))
                (do
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDInstructionState :jm_pressedOutside_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_pressedOutside_1)

    
(defn jm_pressing_1 [this p_layer]
  (let [ l_layer p_layer l_ (volatile! nil) l_id (volatile! nil)](JR/method
        (let [jfe_N136704 (JR/invoke (JR/invoke (JR/fget this :pressedPoints) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N136704 :jm_hasNext_0) (vreset! l_id (JR/invoke jfe_N136704 :jm_next_0))
            (if (and (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 @l_id)) (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :touchPoints) :jm_get_1 @l_id)))
                (do
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDInstructionState :jm_pressing_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_pressing_1)

    
(defn jm_overPointer_3 [this p_layer p_x p_y]
  (let [ l_layer p_layer l_x p_x l_y p_y l_ (volatile! nil) l_point (volatile! nil)](JR/method
        (let [jfe_N136953 (JR/invoke (JR/fget this :clickEnds) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N136953 :jm_hasNext_0) (vreset! l_point (JR/invoke jfe_N136953 :jm_next_0))
            (if (GDInstructionState/jm_inside_2 this l_layer @l_point)
                (do
                (JR/jreturn true)))))
        (if (not (JR/invoke (JR/fget this :clickEnds) :jm_isEmpty_0))
            (do
            (JR/jreturn false)))
        (GDInstructionState/jm_hovered_3 this l_layer l_x l_y))))
(JR/signature 'GDInstructionState :jm_overPointer_3 "Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_overPointer_3)

    
(defn jm_hovered_3 [this p_layer p_x p_y]
  (let [ l_layer p_layer l_x p_x l_y p_y l_ (volatile! nil) l_point (volatile! nil)](JR/method
        (if (not (GDInstructionState/jm_layerVisible_1 this (JR/fget (JR/fget l_layer :gdObject) :gdLayerName)))
            (do
            (JR/jreturn false)))
        (let [jfe_N137294 (JR/invoke (JR/fget this :touchPoints) :jm_values_0) jfi_N137294 (volatile! 0)]
            (JR/jfor false false (< @jfi_N137294 (JR/alen jfe_N137294)) (vswap! jfi_N137294 inc) (vreset! l_point (JR/aget* jfe_N137294 @jfi_N137294))
            (if (GDInstructionState/jm_inside_2 this l_layer @l_point)
                (do
                (JR/jreturn true)))))
        (if (JR/invoke l_layer :jm_hasPathOrigin_0)
            (do
            (JR/jreturn (JR/invoke l_layer :jm_pathContains_2 l_x l_y))))
        (JR/invoke (JR/scall 'RectangleCollisionUtil :jm_getInstance_0) :jm_isInside_6 (JR/invoke l_layer :jm_getXP_0) (JR/invoke l_layer :jm_hitTop_0) (JR/invoke l_layer :jm_getX2_0) (JR/invoke l_layer :jm_hitBottom_0) l_x l_y))))
(JR/signature 'GDInstructionState :jm_hovered_3 "Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_hovered_3)

    
(defn jm_clickedIndex_1 [this p_layers]
  (let [ l_layers p_layers l_layer (volatile! nil) l_i (volatile! nil)](JR/method
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (and (not (JR/invoke @l_layer :jm_isDestroyed_0)) (GDInstructionState/jm_clicked_1 this @l_layer))
                (do
                (JR/jreturn @l_i)))))
        (unchecked-int (unchecked-negate (JR/c2i 1))))))
(JR/signature 'GDInstructionState :jm_clickedIndex_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_clickedIndex_1)

    
(defn jm_updateInputFocus_1 [this p_layer]
  (let [ l_layer p_layer l_last (volatile! nil) l_focused (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :clickEnds) :jm_isEmpty_0))
            (do
            (vreset! l_last (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :clickEnds) :jm_size_0) 1)))
            (vreset! l_focused (and (and (and (JR/invoke l_layer :jm_isVisible_0) (JR/fget l_layer :sceneLayerVisible)) (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :clickStarts) :jm_get_1 @l_last))) (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :clickEnds) :jm_get_1 @l_last))))
            (JR/invoke (JR/scall 'GDTextInputFocus :jm_getInstance_0) :jm_click_2 l_layer @l_focused)
            (if @l_focused
                (do
                (JR/invoke (JR/scall 'GDTextInputFocus :jm_getInstance_0) :jm_press_2 l_layer (unchecked-int (unchecked-subtract (JR/invoke (JR/invoke (JR/fget this :clickEnds) :jm_get_1 @l_last) :jm_getX_0) (JR/invoke l_layer :jm_getXP_0))))))))))
(JR/signature 'GDInstructionState :jm_updateInputFocus_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_updateInputFocus_1)

    
(defn jm_insideChoice_4 [p_layer p_point p_bounds p_start]
  (let [this nil l_layer p_layer l_point p_point l_bounds p_bounds l_start p_start l_x (volatile! nil) l_y (volatile! nil) l_width (volatile! nil) l_height (volatile! nil)]
        (vreset! l_x (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getX_0) (JR/invoke l_layer :jm_getXP_0))) (JR/aget* l_bounds 0))))
        (vreset! l_y (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getY_0) (JR/invoke l_layer :jm_getYP_0))) (JR/aget* l_bounds 1))))
        (vreset! l_width (JR/fget (JR/fget l_layer :gdObject) :width))
        (vreset! l_height (JR/fget (JR/fget l_layer :gdObject) :height))
        (and (and (and (>= @l_x (unchecked-int (unchecked-multiply (JR/aget* l_bounds l_start) @l_width))) (< @l_x (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (JR/aget* l_bounds l_start) (JR/aget* l_bounds (unchecked-int (unchecked-add l_start 2))))) @l_width)))) (>= @l_y (unchecked-int (unchecked-multiply (JR/aget* l_bounds (unchecked-int (unchecked-add l_start 1))) @l_height)))) (< @l_y (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (JR/aget* l_bounds (unchecked-int (unchecked-add l_start 1))) (JR/aget* l_bounds (unchecked-int (unchecked-add l_start 3))))) @l_height))))))

    
(defn jm_dialogCoordinate_2 [this p_layer p_horizontal]
  (let [ l_layer p_layer l_horizontal p_horizontal l_index (volatile! nil) l_start (volatile! nil) l_end (volatile! nil)](JR/method
        (if (JR/invoke (JR/fget this :clickEnds) :jm_isEmpty_0)
            (do
            (JR/jreturn (unchecked-int (unchecked-negate (JR/c2i 1))))))
        (vreset! l_index (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :clickEnds) :jm_size_0) 1)))
        (vreset! l_start (JR/invoke (JR/fget this :clickStarts) :jm_get_1 @l_index))
        (if (or (or (or (< (JR/invoke @l_start :jm_getX_0) (JR/invoke l_layer :jm_getXP_0)) (>= (JR/invoke @l_start :jm_getX_0) (JR/invoke l_layer :jm_getX2_0))) (< (JR/invoke @l_start :jm_getY_0) (JR/invoke l_layer :jm_getYP_0))) (>= (JR/invoke @l_start :jm_getY_0) (JR/invoke l_layer :jm_getY2_0)))
            (do
            (JR/jreturn (unchecked-int (unchecked-negate (JR/c2i 1))))))
        (vreset! l_end (JR/invoke (JR/fget this :clickEnds) :jm_get_1 @l_index))
        (if l_horizontal (unchecked-int (unchecked-subtract (JR/invoke @l_end :jm_getX_0) (JR/invoke l_layer :jm_getXP_0))) (unchecked-int (unchecked-subtract (JR/invoke @l_end :jm_getY_0) (JR/invoke l_layer :jm_getYP_0)))))))
(JR/signature 'GDInstructionState :jm_dialogCoordinate_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_dialogCoordinate_2)

    
(defn jm_titleHit_2 [this p_layer p_bounds]
  (let [ l_layer p_layer l_bounds p_bounds l_start (volatile! nil) l_i (volatile! nil)](JR/method
        (if (not (GDInstructionState/jm_layerVisible_1 this (JR/fget (JR/fget l_layer :gdObject) :gdLayerName)))
            (do
            (JR/jreturn (unchecked-int (unchecked-negate (JR/c2i 1))))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :clickEnds) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (do (vreset! l_start 2)
                (JR/jfor false false (< (unchecked-int (unchecked-add @l_start 3)) (JR/alen l_bounds)) (do (vreset! l_start (unchecked-int (unchecked-add @l_start 4))))
                (if (and (GDInstructionState/jm_insideChoice_4 l_layer (JR/invoke (JR/fget this :clickStarts) :jm_get_1 @l_i) l_bounds @l_start) (GDInstructionState/jm_insideChoice_4 l_layer (JR/invoke (JR/fget this :clickEnds) :jm_get_1 @l_i) l_bounds @l_start))
                    (do
                    (JR/jreturn (JR/idiv (unchecked-int (unchecked-subtract @l_start 2)) 4))))))))
        (unchecked-int (unchecked-negate (JR/c2i 1))))))
(JR/signature 'GDInstructionState :jm_titleHit_2 "Lorg/allbinary/game/layer/GDGameLayer;[I" 'jm_titleHit_2)

    
(defn jm_choiceClicked_2 [this p_layer p_bounds]
  (let [ l_layer p_layer l_bounds p_bounds l_start (volatile! nil) l_i (volatile! nil)](JR/method
        (if (not (GDInstructionState/jm_layerVisible_1 this (JR/fget (JR/fget l_layer :gdObject) :gdLayerName)))
            (do
            (JR/jreturn false)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :clickEnds) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (do (vreset! l_start 2)
                (JR/jfor false false (< (unchecked-int (unchecked-add @l_start 3)) (JR/alen l_bounds)) (do (vreset! l_start (unchecked-int (unchecked-add @l_start 4))))
                (if (and (GDInstructionState/jm_insideChoice_4 l_layer (JR/invoke (JR/fget this :clickStarts) :jm_get_1 @l_i) l_bounds @l_start) (GDInstructionState/jm_insideChoice_4 l_layer (JR/invoke (JR/fget this :clickEnds) :jm_get_1 @l_i) l_bounds @l_start))
                    (do
                    (JR/jreturn true)))))))
        false)))
(JR/signature 'GDInstructionState :jm_choiceClicked_2 "Lorg/allbinary/game/layer/GDGameLayer;[I" 'jm_choiceClicked_2)

    
(defn jm_hasDialogueClick_0 [this]
  (let []
        (not (JR/invoke (JR/fget this :clickEnds) :jm_isEmpty_0))))

    
(defn jm_clicked_1 [this p_layer]
  (let [ l_layer p_layer l_i (volatile! nil)](JR/method
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :clickEnds) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (if (and (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :clickStarts) :jm_get_1 @l_i)) (GDInstructionState/jm_inside_2 this l_layer (JR/invoke (JR/fget this :clickEnds) :jm_get_1 @l_i)))
                (do
                (JR/fset this :clickedObject (JR/fget (JR/fget l_layer :gdObject) :name))
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDInstructionState :jm_clicked_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_clicked_1)

    
(defn jm_groupCoordinate_3 [this p_layer p_pixel p_horizontal]
  (let [ l_layer p_layer l_pixel p_pixel l_horizontal p_horizontal l_name (volatile! nil) l_util (volatile! nil) l_center (volatile! nil)](JR/method
        (vreset! l_name (JR/fget (JR/fget l_layer :gdObject) :gdLayerName))
        (if (or (not (JR/fget this :groupCamera)) (not (JR/invoke (JR/fget this :followedViews) :jm_containsKey_1 @l_name)))
            (do
            (JR/jreturn l_pixel)))
        (vreset! l_util (JR/scall 'GDUtil :jm_getInstance_0))
        (vreset! l_center (JR/idiv (if l_horizontal (JR/invoke @l_util :jm_SceneWindowWidth_0) (JR/invoke @l_util :jm_SceneWindowHeight_0)) 2))
        (unchecked-int (unchecked-add (unchecked-int (unchecked-add (GDInstructionState/jm_projectedOrigin_2 this @l_name l_horizontal) @l_center)) (JR/i32 (java.lang.Math/round (double (/ (double (double (JR/c2i (unchecked-int (unchecked-subtract l_pixel @l_center))))) (GDInstructionState/jm_cameraZoom_1 this @l_name))))))))))
(JR/signature 'GDInstructionState :jm_groupCoordinate_3 "Lorg/allbinary/game/layer/GDGameLayer;IZ" 'jm_groupCoordinate_3)

    
(defn jm_overNamedObjects_4 [this p_scene p_game p_name p_point]
  (let [ l_scene p_scene l_game p_game l_name p_name l_point p_point l_members (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_ (volatile! nil) l_item (volatile! nil)](JR/method
        (vreset! l_members (JR/jvm-new java.util.ArrayList))
        (JR/invoke (JR/fget this :variables) :jm_collect_3 l_scene l_name @l_members)
        (if (JR/invoke @l_members :jm_isEmpty_0)
            (do
            (JR/invoke (JR/fget this :variables) :jm_collect_3 l_game l_name @l_members)))
        (let [jfe_N144711 (JR/invoke @l_members :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N144711 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N144711 :jm_next_0))
            (if (or (or (JR/invoke @l_item :jm_isDestroyed_0) (not (JR/invoke @l_item :jm_isVisible_0))) (not (GDInstructionState/jm_layerVisible_1 this (JR/fget (JR/fget @l_item :gdObject) :gdLayerName))))
                (do
                (JR/jcontinue)))
            (vreset! l_x (GDInstructionState/jm_groupCoordinate_3 this @l_item (JR/invoke l_point :jm_getX_0) true))
            (vreset! l_y (GDInstructionState/jm_groupCoordinate_3 this @l_item (JR/invoke l_point :jm_getY_0) false))
            (if (not (JR/eq (JR/fget @l_item :viewControl) (JR/sget 'GDViewControl "EMPTY")))
                (do
                (if (JR/invoke (JR/fget @l_item :viewControl) :jm_contains_2 (unchecked-int (unchecked-subtract @l_x (JR/invoke @l_item :jm_getXP_0))) (unchecked-int (unchecked-subtract @l_y (JR/invoke @l_item :jm_getYP_0))))
                    (do
                    (JR/jreturn true))))
                (if (and (and (and (>= @l_x (JR/invoke @l_item :jm_getXP_0)) (< @l_x (JR/invoke @l_item :jm_getX2_0))) (>= @l_y (JR/invoke @l_item :jm_getYP_0))) (< @l_y (JR/invoke @l_item :jm_getY2_0)))
                (do
                (JR/jreturn true))))))
        false)))
(JR/signature 'GDInstructionState :jm_overNamedObjects_4 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Ljava/lang/String;Lorg/allbinary/graphics/GPoint;" 'jm_overNamedObjects_4)

    
(defn jm_usesGroupCamera_1 [this p_layer]
  (let [ l_layer p_layer]
        (and (JR/fget this :groupCamera) (JR/invoke (JR/fget this :followedViews) :jm_containsKey_1 l_layer))))
(JR/signature 'GDInstructionState :jm_usesGroupCamera_1 "Ljava/lang/String;" 'jm_usesGroupCamera_1)

    
(defn jm_dragCancelled_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :cancelledDrags) :jm_contains_1 l_layer)))
(JR/signature 'GDInstructionState :jm_dragCancelled_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_dragCancelled_1)

    
(defn jm_cancelDrag_3 [this p_layer p_duration p_easing]
  (let [ l_layer p_layer l_duration p_duration l_easing p_easing l_origin (volatile! nil)](JR/method
        (vreset! l_origin (JR/invoke (JR/fget this :dragOrigins) :jm_get_1 l_layer))
        (if (or (or (or (or (nil? @l_origin) (not (JR/eq (JR/fget @l_origin :anyType) (JR/fget l_layer :gdObject)))) (JR/invoke l_layer :jm_isDestroyed_0)) (GDInstructionState/jm_dragging_2 this l_layer (JR/fget @l_origin :behavior))) (JR/invoke (JR/fget this :dragReturns) :jm_containsKey_1 l_layer))
            (do
            (JR/jreturn)))
        (JR/invoke (JR/fget this :tweens) :jm_startPosition_8 l_layer (GDInstructionState/jstatic_RETURN_TWEEN) (JR/fget @l_origin :x) (JR/fget @l_origin :y) l_easing (GDInstructionState/jm_sceneTime_0 this) (max 0 l_duration) false)
        (GDInstructionState/jm_enableBehavior_3 this l_layer (JR/fget @l_origin :behavior) false)
        (JR/invoke (JR/fget this :dragReturns) :jm_put_2 l_layer @l_origin)
        (JR/invoke (JR/fget this :dragOrigins) :jm_remove_1 l_layer))))
(JR/signature 'GDInstructionState :jm_cancelDrag_3 "Lorg/allbinary/game/layer/GDGameLayer;JLjava/lang/String;" 'jm_cancelDrag_3)

    
(defn jm_finishDragReturns_0 [this]
  (let [ l_layers (volatile! nil) l_layer (volatile! nil) l_origin (volatile! nil)](JR/method
        (if (JR/invoke (JR/fget this :dragReturns) :jm_isEmpty_0)
            (do
            (JR/jreturn)))
        (vreset! l_layers (JR/invoke (JR/invoke (JR/fget this :dragReturns) :jm_keySet_0) :jm_iterator_0))
        (JR/jwhile false false (JR/invoke @l_layers :jm_hasNext_0)
            (vreset! l_layer (JR/invoke @l_layers :jm_next_0))
            (vreset! l_origin (JR/invoke (JR/fget this :dragReturns) :jm_get_1 @l_layer))
            (if (or (JR/invoke @l_layer :jm_isDestroyed_0) (not (JR/eq (JR/fget @l_layer :gdObject) (JR/fget @l_origin :anyType))))
                (do
                (JR/invoke @l_layers :jm_remove_0))
                (if (JR/invoke (JR/fget this :tweens) :jm_finished_2 @l_layer (GDInstructionState/jstatic_RETURN_TWEEN))
                (do
                (GDInstructionState/jm_enableBehavior_3 this @l_layer (JR/fget @l_origin :behavior) true)
                (JR/invoke (JR/fget this :cancelledDrags) :jm_add_1 @l_layer)
                (JR/invoke @l_layers :jm_remove_0))))))))

    
(defn jm_dragging_2 [this p_layer p_behavior]
  (let [ l_layer p_layer l_behavior p_behavior l_ (volatile! nil) l_drag (volatile! nil)](JR/method
        (let [jfe_N147878 (JR/invoke (JR/fget this :drags) :jm_values_0) jfi_N147878 (volatile! 0)]
            (JR/jfor false false (< @jfi_N147878 (JR/alen jfe_N147878)) (vswap! jfi_N147878 inc) (vreset! l_drag (JR/aget* jfe_N147878 @jfi_N147878))
            (if (and (JR/eq (JR/fget @l_drag :layer) l_layer) (JR/sequals l_behavior (JR/fget @l_drag :behavior)))
                (do
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDInstructionState :jm_dragging_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_dragging_2)

    
(defn jm_dropped_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :dropped) :jm_contains_1 l_layer)))
(JR/signature 'GDInstructionState :jm_dropped_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_dropped_1)

    
(defn jm_beginDrag_5 [this p_id p_candidates p_behavior p_originX p_originY]
  (let [ l_id p_id l_candidates p_candidates l_behavior p_behavior l_originX p_originX l_originY p_originY l_point (volatile! nil) l_selected (volatile! nil) l_layer (volatile! nil) l_ (volatile! nil) l_active (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :pressedPoints) :jm_containsKey_1 l_id))
            (do
            (JR/jreturn)))
        (vreset! l_point (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 l_id))
        (vreset! l_selected (GDInstructionState/jm_pickAt_3 this l_candidates (unchecked-int (unchecked-add (JR/invoke @l_point :jm_getX_0) (JR/i32 (java.lang.Math/round (double l_originX))))) (unchecked-int (unchecked-add (JR/invoke @l_point :jm_getY_0) (JR/i32 (java.lang.Math/round (double l_originY)))))))
        (if (< @l_selected 0)
            (do
            (JR/jreturn)))
        (vreset! l_layer (JR/invoke l_candidates :jm_get_1 @l_selected))
        (if (or (not (GDInstructionState/jm_enabled_2 this @l_layer l_behavior)) (not (JR/invoke @l_layer :jm_isVisible_0)))
            (do
            (JR/jreturn)))
        (if (and (JR/invoke (JR/fget this :drags) :jm_containsKey_1 l_id) (> (JR/invoke (JR/fget (JR/invoke (JR/fget this :drags) :jm_get_1 l_id) :layer) :jm_getZP_0) (JR/invoke @l_layer :jm_getZP_0)))
            (do
            (JR/jreturn)))
        (let [jfe_N148756 (JR/invoke (JR/fget this :drags) :jm_values_0) jfi_N148756 (volatile! 0)]
            (JR/jfor false false (< @jfi_N148756 (JR/alen jfe_N148756)) (vswap! jfi_N148756 inc) (vreset! l_active (JR/aget* jfe_N148756 @jfi_N148756))
            (if (JR/eq (JR/fget @l_active :layer) @l_layer)
                (do
                (JR/jreturn)))))
        (JR/invoke (JR/fget this :dragOrigins) :jm_put_2 @l_layer (GDInstructionState_DragOrigin/jnew_2 @l_layer l_behavior))
        (JR/invoke (JR/fget this :drags) :jm_put_2 l_id (GDInstructionState_Drag/jnew_4 @l_layer l_behavior (GDInstructionState/jm_groupCoordinate_3 this @l_layer (JR/invoke @l_point :jm_getX_0) true) (GDInstructionState/jm_groupCoordinate_3 this @l_layer (JR/invoke @l_point :jm_getY_0) false))))))
(JR/signature 'GDInstructionState :jm_beginDrag_5 "ILorg/allbinary/util/BasicArrayList;Ljava/lang/String;DD" 'jm_beginDrag_5)

    
(defn jm_startTouch_2 [this p_id p_point]
  (let [ l_id p_id l_point p_point]
        (JR/invoke (JR/fget this :relativePointer) :jm_pressed_2 l_id l_point)
        (JR/invoke (JR/fget this :drags) :jm_remove_1 l_id)
        (JR/fset this :pressedButton (JR/invoke (JR/scall 'GDPointer :jm_getInstance_0) :jm_latestButton_0))
        (if (== (JR/fget this :pressedButton) 1)
            (do
            (GDInstructionState/jm_controlInput_4 this l_id l_point true false)))
        (JR/finc this :pressNumber 1 :long false)
        (JR/fset this :touchStarted true)
        (if (== (JR/fget this :pressedButton) 1)
            (do
            (JR/invoke (JR/fget this :swipe) :jm_begin_3 l_id l_point (JR/fget this :sceneMillis))
            (JR/invoke (JR/fget this :objectSwipe) :jm_begin_3 l_id l_point (JR/fget this :sceneMillis))))
        (JR/invoke (JR/fget this :touchStarts) :jm_add_1 l_id)
        (JR/invoke (JR/fget this :pressedPoints) :jm_put_2 l_id l_point)
        (JR/invoke (JR/fget this :touchPoints) :jm_put_2 l_id l_point)))
(JR/signature 'GDInstructionState :jm_startTouch_2 "ILorg/allbinary/graphics/GPoint;" 'jm_startTouch_2)

    
(defn jm_moveTouch_3 [this p_id p_point p_ended]
  (let [ l_id p_id l_point p_point l_ended p_ended l_drag (volatile! nil) l_previous (volatile! nil)]
        (GDInstructionState/jm_controlInput_4 this l_id l_point false l_ended)
        (JR/invoke (JR/fget this :swipe) :jm_move_5 l_id l_point l_ended (JR/fget this :sceneMillis) (JR/fget this :frameIndex))
        (JR/invoke (JR/fget this :objectSwipe) :jm_move_5 l_id l_point l_ended (JR/fget this :sceneMillis) (JR/fget this :frameIndex))
        (if (JR/invoke (JR/fget this :drags) :jm_containsKey_1 l_id)
            (do
            (vreset! l_drag (JR/invoke (JR/fget this :drags) :jm_get_1 l_id))
            (if (and (not (JR/invoke (JR/fget @l_drag :layer) :jm_isDestroyed_0)) (GDInstructionState/jm_enabled_2 this (JR/fget @l_drag :layer) (JR/fget @l_drag :behavior)))
                (do
                (vreset! l_previous (JR/invoke (JR/fget this :touchPoints) :jm_getOrDefault_2 l_id l_point))
                (if (or (or (not l_ended) (not (== (JR/invoke @l_previous :jm_getX_0) (JR/invoke l_point :jm_getX_0)))) (not (== (JR/invoke @l_previous :jm_getY_0) (JR/invoke l_point :jm_getY_0))))
                    (do
                    (JR/invoke (JR/fget @l_drag :layer) :jm_setPosition_3 (- (GDInstructionState/jm_groupCoordinate_3 this (JR/fget @l_drag :layer) (JR/invoke l_point :jm_getX_0) true) (JR/fget @l_drag :offsetX)) (- (GDInstructionState/jm_groupCoordinate_3 this (JR/fget @l_drag :layer) (JR/invoke l_point :jm_getY_0) false) (JR/fget @l_drag :offsetY)) (JR/invoke (JR/fget @l_drag :layer) :jm_getZP_0))
                    (JR/invoke (JR/fget @l_drag :layer) :jm_updateGDObject_1 0)))
                (if l_ended
                    (do
                    (JR/invoke (JR/fget this :dropped) :jm_add_1 (JR/fget @l_drag :layer)))))
                (do
                (JR/invoke (JR/fget this :drags) :jm_remove_1 l_id)))
            (if l_ended
                (do
                (JR/invoke (JR/fget this :drags) :jm_remove_1 l_id)))))
        (JR/invoke (JR/fget this :relativePointer) :jm_moved_3 l_id l_point l_ended)
        (if l_ended
            (do
            (JR/invoke (JR/fget this :touchEnds) :jm_add_1 l_id)
            (if (JR/invoke (JR/fget this :pressedPoints) :jm_containsKey_1 l_id)
                (do
                (JR/invoke (JR/fget this :clickStarts) :jm_add_1 (JR/invoke (JR/fget this :pressedPoints) :jm_remove_1 l_id))
                (JR/invoke (JR/fget this :clickEnds) :jm_add_1 l_point)))
            (JR/invoke (JR/fget this :touchPoints) :jm_remove_1 l_id))
            (if (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 l_id)
            (do
            (JR/invoke (JR/fget this :touchPoints) :jm_put_2 l_id l_point))))))
(JR/signature 'GDInstructionState :jm_moveTouch_3 "ILorg/allbinary/graphics/GPoint;Z" 'jm_moveTouch_3)

    
(defn jm_updateButton_14 [this p_layer p_type p_asset p_idle p_focused p_pressed p_easeIn p_easeOut p_fadeIn p_fadeOut p_thickness p_outline p_x p_y]
  (let [ l_layer p_layer l_type p_type l_asset p_asset l_idle p_idle l_focused p_focused l_pressed p_pressed l_easeIn p_easeIn l_easeOut p_easeOut l_fadeIn p_fadeIn l_fadeOut p_fadeOut l_thickness p_thickness l_outline p_outline l_x p_x l_y p_y l_down (volatile! nil) l_over (volatile! nil) l_active (volatile! nil) l_effect (volatile! nil)](JR/method
        (if (or (not (JR/fget l_layer :sceneLayerVisible)) (JR/invoke l_layer :jm_isDestroyed_0))
            (do
            (JR/jreturn)))
        (if (and (and (and (not (JR/eq (JR/fget l_layer :bitmapText) (JR/sget 'GDBitmapText "EMPTY"))) (> (JR/invoke (JR/fget l_layer :bitmapText) :jm_width_0) 0)) (> (JR/invoke (JR/fget l_layer :bitmapText) :jm_height_0) 0)) (or (or (or (not (JR/eq (JR/fget (JR/fget l_layer :gdObject) :width) (JR/invoke (JR/fget l_layer :bitmapText) :jm_width_0))) (not (JR/eq (JR/fget (JR/fget l_layer :gdObject) :height) (JR/invoke (JR/fget l_layer :bitmapText) :jm_height_0)))) (not (== (JR/invoke l_layer :jm_getWidth_0) (JR/invoke (JR/fget l_layer :bitmapText) :jm_width_0)))) (not (== (JR/invoke l_layer :jm_getHeight_0) (JR/invoke (JR/fget l_layer :bitmapText) :jm_height_0)))))
            (do
            (JR/invoke l_layer :jm_setTextGeometry_2 (JR/invoke (JR/fget l_layer :bitmapText) :jm_width_0) (JR/invoke (JR/fget l_layer :bitmapText) :jm_height_0))))
        (vreset! l_down (GDInstructionState/jm_pressing_1 this l_layer))
        (vreset! l_over (and (not (GDInstructionState/jm_pressedOutside_1 this l_layer)) (GDInstructionState/jm_hovered_3 this l_layer l_x l_y)))
        (vreset! l_active (or @l_down @l_over))
        (if (not (JR/eq (JR/fget l_layer :bitmapText) (JR/sget 'GDBitmapText "EMPTY")))
            (do
            (vreset! l_effect (if @l_down l_pressed (if @l_over l_focused l_idle)))
            (if (JR/invoke l_type :jm_endsWith_1 "ButtonObjectEffects")
                (do
                (JR/invoke (JR/fget l_layer :bitmapText) :jm_buttonOutline_2 (if (JR/invoke @l_effect :jm_isEmpty_0) 0 l_thickness) l_outline))
                (if (and (JR/invoke l_type :jm_endsWith_1 "ButtonColorTintTween") (not (JR/invoke @l_effect :jm_isEmpty_0)))
                (do
                (JR/invoke (JR/fget l_layer :bitmapText) :jm_setTint_1 (JR/scall 'GDRichText :jm_rgb_1 @l_effect)))))
            (JR/jreturn)))
        (if (JR/eq (JR/fget l_layer :buttonEffect) (JR/sget 'GDButtonEffect "EMPTY"))
            (do
            (JR/fset l_layer :buttonEffect (GDButtonEffect/jnew_4 l_type l_asset l_thickness l_outline))))
        (JR/invoke (JR/fget l_layer :buttonEffect) :jm_update_6 l_layer (if @l_down "Pressed" (if @l_over "Focused" "Idle")) (if @l_down l_pressed (if @l_over l_focused l_idle)) (GDInstructionState/jm_sceneTime_0 this) (if @l_active l_easeIn l_easeOut) (if @l_active l_fadeIn l_fadeOut)))))
(JR/signature 'GDInstructionState :jm_updateButton_14 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJILjava/lang/String;II" 'jm_updateButton_14)

    
(defn jm_spawner_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (not (JR/invoke (JR/fget this :spawners) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :spawners) :jm_put_2 l_layer (GDObjectSpawner/jnew_0))))
        (JR/invoke (JR/fget this :spawners) :jm_get_1 l_layer)))
(JR/signature 'GDInstructionState :jm_spawner_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_spawner_1)

    
(defn jm_stepLinkedPaths_8 [this p_layers p_behavior p_elapsed p_acceleration p_maximum p_rotate p_rotationSpeed p_offset]
  (let [ l_layers p_layers l_behavior p_behavior l_elapsed p_elapsed l_acceleration p_acceleration l_maximum p_maximum l_rotate p_rotate l_rotationSpeed p_rotationSpeed l_offset p_offset l_actor (volatile! nil) l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_actor (JR/invoke l_layers :jm_get_1 @l_i))
            (if (JR/invoke @l_actor :jm_isDestroyed_0)
                (do
                (JR/invoke (JR/fget this :linkMotion) :jm_remove_1 @l_actor))
                (if (and (JR/invoke (JR/fget this :linkMotion) :jm_containsKey_1 @l_actor) (GDInstructionState/jm_enabled_2 this @l_actor l_behavior))
                (do
                (JR/invoke (JR/invoke (JR/fget this :linkMotion) :jm_get_1 @l_actor) :jm_step_7 @l_actor (GDInstructionState/jm_layerDelta_2 this (JR/fget (JR/fget @l_actor :gdObject) :gdLayerName) l_elapsed) l_acceleration l_maximum l_rotate l_rotationSpeed l_offset))))))))
(JR/signature 'GDInstructionState :jm_stepLinkedPaths_8 "Lorg/allbinary/util/BasicArrayList;Ljava/lang/String;JDDZDD" 'jm_stepLinkedPaths_8)

    
(defn jm_stepTurrets_3 [this p_layers p_name p_elapsed]
  (let [ l_layers p_layers l_name p_name l_elapsed p_elapsed l_layer (volatile! nil) l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (and (not (JR/invoke @l_layer :jm_isDestroyed_0)) (GDInstructionState/jm_enabled_2 this @l_layer l_name))
                (do
                (JR/invoke (JR/invoke (JR/fget @l_layer :gdObject) :jm_turret_1 l_name) :jm_step_2 @l_layer (GDInstructionState/jm_layerDelta_2 this (JR/fget (JR/fget @l_layer :gdObject) :gdLayerName) l_elapsed))))))))
(JR/signature 'GDInstructionState :jm_stepTurrets_3 "Lorg/allbinary/util/BasicArrayList;Ljava/lang/String;J" 'jm_stepTurrets_3)

    
(defn jm_updateAbilities_1 [this p_layer]
  (let [ l_layer p_layer l_key (volatile! nil) l_index (volatile! nil) l_down (volatile! nil) l_up (volatile! nil)](JR/method
        (JR/invoke (JR/fget l_layer :abilities) :jm_begin_1 (GDInstructionState/jm_sceneTime_0 this))
        (if (or (or (JR/invoke l_layer :jm_isDestroyed_0) (not (JR/fget l_layer :sceneLayerVisible))) (not (JR/invoke l_layer :jm_isVisible_0)))
            (do
            (JR/jreturn)))
        (if (JR/invoke (JR/fget l_layer :abilities) :jm_keys_0)
            (do
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index (JR/invoke (JR/fget l_layer :abilities) :jm_count_0)) (do (JR/vinc l_index 1 :int false))
                (vreset! l_key (JR/invoke (JR/fget l_layer :abilities) :jm_key_1 @l_index))
                (if (not (JR/invoke @l_key :jm_isEmpty_0))
                    (do
                    (JR/invoke (JR/fget l_layer :abilities) :jm_input_3 @l_index (GDInstructionState/jm_held_1 this @l_key) (GDInstructionState/jm_justPressed_1 this @l_key))))))))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/invoke (JR/fget this :clickStarts) :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_down (JR/invoke (JR/fget this :clickStarts) :jm_get_1 @l_index))
            (vreset! l_up (JR/invoke (JR/fget this :clickEnds) :jm_get_1 @l_index))
            (JR/invoke (JR/fget l_layer :abilities) :jm_click_4 (unchecked-int (unchecked-subtract (JR/invoke @l_down :jm_getX_0) (JR/invoke l_layer :jm_getXP_0))) (unchecked-int (unchecked-subtract (JR/invoke @l_down :jm_getY_0) (JR/invoke l_layer :jm_getYP_0))) (unchecked-int (unchecked-subtract (JR/invoke @l_up :jm_getX_0) (JR/invoke l_layer :jm_getXP_0))) (unchecked-int (unchecked-subtract (JR/invoke @l_up :jm_getY_0) (JR/invoke l_layer :jm_getYP_0)))))))))
(JR/signature 'GDInstructionState :jm_updateAbilities_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_updateAbilities_1)

    
(defn jm_updateScroll_1 [this p_layer]
  (let [ l_layer p_layer l_x (volatile! nil) l_y (volatile! nil) l_start (volatile! nil) l_ (volatile! nil) l_id (volatile! nil) l_i (volatile! nil)](JR/method
        (if (or (not (JR/fget l_layer :sceneLayerVisible)) (JR/invoke l_layer :jm_isDestroyed_0))
            (do
            (JR/invoke (JR/fget l_layer :scrollView) :jm_end_0)
            (JR/jreturn)))
        (vreset! l_x (JR/invoke l_layer :jm_getXP_0))
        (vreset! l_y (JR/invoke l_layer :jm_getYP_0))
        (let [jfe_N155361 (JR/invoke (JR/invoke (JR/fget this :pressedPoints) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N155361 :jm_hasNext_0) (vreset! l_id (JR/invoke jfe_N155361 :jm_next_0))
            (vreset! l_start (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 @l_id))
            (if (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 @l_id)
                (do
                (JR/invoke (JR/fget l_layer :scrollView) :jm_drag_5 @l_id (unchecked-int (unchecked-subtract (JR/invoke @l_start :jm_getX_0) @l_x)) (unchecked-int (unchecked-subtract (JR/invoke @l_start :jm_getY_0) @l_y)) (unchecked-int (unchecked-subtract (JR/invoke (JR/invoke (JR/fget this :touchPoints) :jm_get_1 @l_id) :jm_getY_0) @l_y)) false)))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :clickStarts) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_start (JR/invoke (JR/fget this :clickStarts) :jm_get_1 @l_i))
            (JR/invoke (JR/fget l_layer :scrollView) :jm_drag_5 0 (unchecked-int (unchecked-subtract (JR/invoke @l_start :jm_getX_0) @l_x)) (unchecked-int (unchecked-subtract (JR/invoke @l_start :jm_getY_0) @l_y)) (unchecked-int (unchecked-subtract (JR/invoke (JR/invoke (JR/fget this :clickEnds) :jm_get_1 @l_i) :jm_getY_0) @l_y)) true)))
        (if (JR/invoke (JR/fget this :pressedPoints) :jm_isEmpty_0)
            (do
            (JR/invoke (JR/fget l_layer :scrollView) :jm_end_0))))))
(JR/signature 'GDInstructionState :jm_updateScroll_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_updateScroll_1)

    
(defn jm_pinching_0 [this]
  (let []
        (== (JR/invoke (JR/fget this :touchPoints) :jm_size_0) 2)))

    
(defn jm_pinchCenter_2 [this p_horizontal p_layer]
  (let [ l_horizontal p_horizontal l_layer p_layer l_sum (volatile! nil) l_ (volatile! nil) l_point (volatile! nil)](JR/method
        (if (not (GDInstructionState/jm_pinching_0 this))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_sum 0.0)
        (let [jfe_N156212 (JR/invoke (JR/fget this :touchPoints) :jm_values_0) jfi_N156212 (volatile! 0)]
            (JR/jfor false false (< @jfi_N156212 (JR/alen jfe_N156212)) (vswap! jfi_N156212 inc) (vreset! l_point (JR/aget* jfe_N156212 @jfi_N156212))
            (vreset! l_sum (JR/add @l_sum (double (JR/c2i (if l_horizontal (JR/invoke @l_point :jm_getX_0) (JR/invoke @l_point :jm_getY_0))))))))
        (JR/add (/ (double @l_sum) 2.0) (double (JR/c2i (if l_horizontal (GDInstructionState/jm_cameraLeft_1 this l_layer) (GDInstructionState/jm_cameraTop_1 this l_layer))))))))
(JR/signature 'GDInstructionState :jm_pinchCenter_2 "ZLjava/lang/String;" 'jm_pinchCenter_2)

    
(defn jm_startedTouches_0 [this]
  (let []
        (JR/invoke (JR/fget this :touchStarts) :jm_size_0)))

    
(defn jm_hasPointer_1 [this p_id]
  (let [ l_id p_id]
        (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 l_id)))
(JR/signature 'GDInstructionState :jm_hasPointer_1 "I" 'jm_hasPointer_1)

    
(defn jm_startedId_1 [this p_index]
  (let [ l_index p_index](JR/method
        (if (or (< l_index 0) (>= l_index (JR/invoke (JR/fget this :touchStarts) :jm_size_0)))
            (do
            (JR/jreturn (unchecked-int (unchecked-negate (JR/c2i 1))))))
        (JR/invoke (JR/fget this :touchStarts) :jm_get_1 l_index))))
(JR/signature 'GDInstructionState :jm_startedId_1 "I" 'jm_startedId_1)

    
(defn jm_hasTouchEnded_0 [this]
  (let []
        (not (JR/invoke (JR/fget this :touchEnds) :jm_isEmpty_0))))

    
(defn jm_ended_1 [this p_id]
  (let [ l_id p_id]
        (JR/invoke (JR/fget this :touchEnds) :jm_contains_1 l_id)))
(JR/signature 'GDInstructionState :jm_ended_1 "I" 'jm_ended_1)

    
(defn jm_touchCoordinate_2 [this p_id p_horizontal]
  (let [ l_id p_id l_horizontal p_horizontal l_point (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 l_id))
            (do
            (JR/jreturn 0)))
        (vreset! l_point (JR/invoke (JR/fget this :touchPoints) :jm_get_1 l_id))
        (if l_horizontal (JR/invoke @l_point :jm_getX_0) (JR/invoke @l_point :jm_getY_0)))))
(JR/signature 'GDInstructionState :jm_touchCoordinate_2 "IZ" 'jm_touchCoordinate_2)

    
(defn jm_draggingControl_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :controlPointers) :jm_containsValue_1 l_layer)))
(JR/signature 'GDInstructionState :jm_draggingControl_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_draggingControl_1)

    
(defn jm_hasViewControl_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :viewControls) :jm_contains_1 l_layer)))
(JR/signature 'GDInstructionState :jm_hasViewControl_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_hasViewControl_1)

    
(defn jm_addViewControl_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (not (JR/invoke (JR/fget this :viewControls) :jm_contains_1 l_layer))
            (do
            (JR/invoke (JR/fget this :viewControls) :jm_add_1 l_layer)))))
(JR/signature 'GDInstructionState :jm_addViewControl_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_addViewControl_1)

    
(defn jm_controlInput_4 [this p_id p_point p_press p_ended]
  (let [ l_id p_id l_point p_point l_press p_press l_ended p_ended l_ (volatile! nil) l_control (volatile! nil)]
        (if l_press
            (do
            (JR/invoke (JR/fget this :controlPointers) :jm_remove_1 l_id)
            (let [jfe_N157744 (JR/invoke (JR/fget this :viewControls) :jm_iterator_0)]
                (JR/jwhile true false (JR/invoke jfe_N157744 :jm_hasNext_0) (vreset! l_control (JR/invoke jfe_N157744 :jm_next_0))
                (if (and (and (and (JR/invoke @l_control :jm_isVisible_0) (not (JR/invoke @l_control :jm_isDestroyed_0))) (GDInstructionState/jm_layerVisible_1 this (JR/fget (JR/fget @l_control :gdObject) :gdLayerName))) (JR/invoke (JR/fget @l_control :viewControl) :jm_contains_2 (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getX_0) (JR/invoke @l_control :jm_getXP_0))) (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getY_0) (JR/invoke @l_control :jm_getYP_0)))))
                    (do
                    (JR/invoke (JR/fget this :controlPointers) :jm_put_2 l_id @l_control)
                    (JR/jbreak)))))))
        (if (JR/invoke (JR/fget this :controlPointers) :jm_containsKey_1 l_id)
            (do
            (vreset! l_control (JR/invoke (JR/fget this :controlPointers) :jm_get_1 l_id))
            (JR/invoke (JR/fget @l_control :viewControl) :jm_input_2 (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getX_0) (JR/invoke @l_control :jm_getXP_0))) l_press)
            (JR/invoke (JR/fget this :sliderValues) :jm_put_2 @l_control (JR/invoke (JR/fget @l_control :viewControl) :jm_value_0))
            (if l_ended
                (do
                (JR/invoke (JR/fget this :controlPointers) :jm_remove_1 l_id)))))))
(JR/signature 'GDInstructionState :jm_controlInput_4 "ILorg/allbinary/graphics/GPoint;ZZ" 'jm_controlInput_4)

    
(defn jm_addStrokeSurface_5 [this p_layer p_width p_height p_background p_color]
  (let [ l_layer p_layer l_width p_width l_height p_height l_background p_background l_color p_color](JR/method
        (if (or (<= l_width 0) (<= l_height 0))
            (do
            (JR/jreturn)))
        (JR/fset l_layer :strokeSurface (GDStrokeSurface/jnew_2 l_width l_height))
        (JR/invoke (JR/fget l_layer :strokeSurface) :jm_setColor_1 l_color)
        (JR/fset this :strokeBackground (bit-or (unchecked-int 0xff000000) l_background))
        (if (not (JR/invoke (JR/fget this :strokeLayers) :jm_contains_1 l_layer))
            (do
            (JR/invoke (JR/fget this :strokeLayers) :jm_add_1 l_layer))))))
(JR/signature 'GDInstructionState :jm_addStrokeSurface_5 "Lorg/allbinary/game/layer/GDGameLayer;IIII" 'jm_addStrokeSurface_5)

    
(defn jm_renderStroke_2 [this p_source p_target]
  (let [ l_source p_source l_target p_target l_copy (volatile! nil)](JR/method
        (if (or (== (JR/invoke (JR/fget l_source :strokeSurface) :jm_width_0) 0) (JR/eq l_source l_target))
            (do
            (JR/jreturn false)))
        (vreset! l_copy (JR/invoke (JR/fget l_source :strokeSurface) :jm_snapshot_0))
        (JR/fset l_target :strokeSurface @l_copy)
        (JR/invoke (JR/fget l_target :gdObject) :jm_setX_1 (JR/add (JR/invoke l_source :jm_getXP_0) (JR/invoke (JR/fget l_source :strokeSurface) :jm_left_0)))
        (JR/invoke (JR/fget l_target :gdObject) :jm_setY_1 (JR/add (JR/invoke l_source :jm_getYP_0) (JR/invoke (JR/fget l_source :strokeSurface) :jm_top_0)))
        (JR/invoke (JR/fget l_target :gdObject) :jm_updateSize_2 (JR/invoke @l_copy :jm_width_0) (JR/invoke @l_copy :jm_height_0))
        (JR/invoke l_target :jm_updateSize_0)
        (JR/invoke l_target :jm_updatePosition_0)
        (JR/invoke (JR/fget this :strokeLayers) :jm_remove_1 l_target)
        (JR/invoke (JR/fget this :strokeLayers) :jm_add_1 l_target)
        true)))
(JR/signature 'GDInstructionState :jm_renderStroke_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_renderStroke_2)

    
(defn jm_forgetStroke_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (not (JR/eq (JR/fget l_layer :strokeSurface) (JR/sget 'GDStrokeSurface "EMPTY")))
            (do
            (JR/invoke (JR/fget this :strokeLayers) :jm_remove_1 l_layer)))))
(JR/signature 'GDInstructionState :jm_forgetStroke_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_forgetStroke_1)

    
(defn jm_strokePixel_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_color (volatile! nil) l_depth (volatile! nil) l_layer (volatile! nil) l_sample (volatile! nil) l_i (volatile! nil)]
        (vreset! l_color (JR/fget this :strokeBackground))
        (vreset! l_depth java.lang.Integer/MIN_VALUE)
        (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :strokeLayers) :jm_size_0) 1)))
            (JR/jfor false true (>= @l_i 0) (do (JR/vinc l_i -1 :int false))
            (vreset! l_layer (JR/invoke (JR/fget this :strokeLayers) :jm_get_1 @l_i))
            (if (or (JR/invoke @l_layer :jm_isDestroyed_0) (JR/eq (JR/fget @l_layer :strokeSurface) (JR/sget 'GDStrokeSurface "EMPTY")))
                (do
                (JR/remove-at (JR/fget this :strokeLayers) (int @l_i))
                (JR/jcontinue)))
            (if (or (or (not (JR/invoke @l_layer :jm_isVisible_0)) (not (GDInstructionState/jm_layerVisible_1 this (JR/fget (JR/fget @l_layer :gdObject) :gdLayerName)))) (<= (JR/invoke @l_layer :jm_getZP_0) @l_depth))
                (do
                (JR/jcontinue)))
            (vreset! l_sample (JR/invoke (JR/fget @l_layer :strokeSurface) :jm_pixel_2 (unchecked-int (unchecked-subtract l_x (JR/invoke @l_layer :jm_getXP_0))) (unchecked-int (unchecked-subtract l_y (JR/invoke @l_layer :jm_getYP_0)))))
            (if (not (== (JR/urshift @l_sample 24) 0))
                (do
                (vreset! l_color @l_sample)
                (vreset! l_depth (JR/invoke @l_layer :jm_getZP_0))))))
        @l_color))
(JR/signature 'GDInstructionState :jm_strokePixel_2 "II" 'jm_strokePixel_2)

    
(defn jm_channel_3 [this p_function p_x p_y]
  (let [ l_function p_function l_x p_x l_y p_y l_component (volatile! nil) l_frame (volatile! nil) l_device (volatile! nil) l_display (volatile! nil) l_unavailable (volatile! nil) l_image (volatile! nil) l_data (volatile! nil) l_type (volatile! nil) l_pixel (volatile! nil) l_palette (volatile! nil) l_rgb (volatile! nil) l_alpha (volatile! nil) l_shift (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :strokeLayers) :jm_isEmpty_0))
            (do
            (vreset! l_component (if (JR/invoke l_function :jm_endsWith_1 "Alpha") 24 (if (JR/invoke l_function :jm_endsWith_1 "Red") 16 (if (JR/invoke l_function :jm_endsWith_1 "Green") 8 0))))
            (JR/jreturn (bit-and (JR/urshift (GDInstructionState/jm_strokePixel_2 this l_x l_y) @l_component) 255))))
        (if (JR/fget this :displayImageUnavailable)
            (do
            (JR/jreturn 0)))
        (if (or (or (not (JR/fget this :sampled)) (not (== (JR/fget this :sampledX) l_x))) (not (== (JR/fget this :sampledY) l_y)))
            (do
            (vreset! l_frame nil)
            (try (do
                (vreset! l_device (JR/invoke (JR/invoke (JR/for-name "org.microemu.device.DeviceFactory") :jm_getMethod_1 "getDevice") :jm_invoke_1 nil))
                (vreset! l_display (JR/invoke (JR/invoke (JR/class-name @l_device) :jm_getMethod_1 "getDeviceDisplay") :jm_invoke_1 @l_device))
                (vreset! l_frame (JR/invoke (JR/invoke (JR/class-name @l_display) :jm_getMethod_1 "getDisplayImage") :jm_invoke_1 @l_display)))
                (catch Throwable jt (let [je (JR/caught jt)] (cond
                    (JR/instance-of je java.lang.ClassNotFoundException) (do (vreset! l_unavailable je)
                (JR/fset this :displayImageUnavailable true)
                (JR/jreturn 0))
                    (JR/instance-of je java.lang.NoSuchMethodException) (do (vreset! l_unavailable je)
                (JR/fset this :displayImageUnavailable true)
                (JR/jreturn 0)) :else (throw jt)))))
            (vreset! l_image (JR/invoke (JR/invoke (JR/class-name @l_frame) :jm_getField_1 "image") :jm_get_1 @l_frame))
            (vreset! l_data (JR/invoke (JR/invoke (JR/class-name @l_image) :jm_getMethod_1 "getImageData") :jm_invoke_1 @l_image))
            (vreset! l_type (JR/class-name @l_data))
            (if (or (or (or (< l_x 0) (< l_y 0)) (>= l_x (JR/invoke (JR/invoke @l_type :jm_getField_1 "width") :jm_getInt_1 @l_data))) (>= l_y (JR/invoke (JR/invoke @l_type :jm_getField_1 "height") :jm_getInt_1 @l_data)))
                (do
                (JR/jreturn 0)))
            (vreset! l_pixel (JR/invoke (JR/invoke @l_type :jm_getMethod_3 "getPixel" java.lang.Integer/TYPE java.lang.Integer/TYPE) :jm_invoke_3 @l_data l_x l_y))
            (vreset! l_palette (JR/invoke (JR/invoke @l_type :jm_getField_1 "palette") :jm_get_1 @l_data))
            (vreset! l_rgb (JR/invoke (JR/invoke (JR/class-name @l_palette) :jm_getMethod_2 "getRGB" java.lang.Integer/TYPE) :jm_invoke_2 @l_palette @l_pixel))
            (vreset! l_alpha (JR/invoke (JR/invoke @l_type :jm_getMethod_3 "getAlpha" java.lang.Integer/TYPE java.lang.Integer/TYPE) :jm_invoke_3 @l_data l_x l_y))
            (JR/fset this :sampledColor (bit-or (bit-or (bit-or (JR/ishl @l_alpha 24) (JR/ishl (JR/invoke (JR/invoke (JR/class-name @l_rgb) :jm_getField_1 "red") :jm_getInt_1 @l_rgb) 16)) (JR/ishl (JR/invoke (JR/invoke (JR/class-name @l_rgb) :jm_getField_1 "green") :jm_getInt_1 @l_rgb) 8)) (JR/invoke (JR/invoke (JR/class-name @l_rgb) :jm_getField_1 "blue") :jm_getInt_1 @l_rgb)))
            (JR/fset this :sampledX l_x)
            (JR/fset this :sampledY l_y)
            (JR/fset this :sampled true)))
        (vreset! l_shift (if (JR/invoke l_function :jm_endsWith_1 "Alpha") 24 (if (JR/invoke l_function :jm_endsWith_1 "Red") 16 (if (JR/invoke l_function :jm_endsWith_1 "Green") 8 0))))
        (bit-and (JR/urshift (JR/fget this :sampledColor) @l_shift) 255))))
(JR/signature 'GDInstructionState :jm_channel_3 "Ljava/lang/String;II" 'jm_channel_3)

    
(defn jm_addFieldPath_4 [this p_layer p_width p_height p_minimumLength]
  (let [ l_layer p_layer l_width p_width l_height p_height l_minimumLength p_minimumLength]
        (JR/invoke (JR/fget this :fieldPaths) :jm_put_2 l_layer (GDFieldPath/jnew_3 l_width l_height l_minimumLength))))
(JR/signature 'GDInstructionState :jm_addFieldPath_4 "Lorg/allbinary/game/layer/GDGameLayer;DDD" 'jm_addFieldPath_4)

    
(defn jm_noise2d_3 [this p_generator p_x p_y]
  (let [ l_generator p_generator l_x p_x l_y p_y l_frequency (volatile! nil) l_persistence (volatile! nil) l_lacunarity (volatile! nil) l_octaves (volatile! nil) l_amplitude (volatile! nil) l_weights (volatile! nil) l_total (volatile! nil) l_i (volatile! nil)]
        (vreset! l_frequency (JR/invoke (JR/fget this :noiseFrequencies) :jm_getOrDefault_2 l_generator 1.0))
        (vreset! l_persistence (JR/invoke (JR/fget this :noisePersistence) :jm_getOrDefault_2 l_generator 0.5))
        (vreset! l_lacunarity (JR/invoke (JR/fget this :noiseLacunarity) :jm_getOrDefault_2 l_generator 2.0))
        (vreset! l_octaves (JR/invoke (JR/fget this :noiseOctaves) :jm_getOrDefault_2 l_generator 1))
        (vreset! l_amplitude 1.0)
        (vreset! l_weights 0.0)
        (vreset! l_total 0.0)
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_octaves) (do (JR/vinc l_i 1 :int false))
            (vreset! l_total (JR/add @l_total (* @l_amplitude (JR/invoke (JR/fget this :noise) :jm_value_2 (* l_x @l_frequency) (* l_y @l_frequency)))))
            (vreset! l_weights (JR/add @l_weights (abs @l_amplitude)))
            (vreset! l_amplitude (* @l_amplitude @l_persistence))
            (vreset! l_frequency (* @l_frequency @l_lacunarity))))
        (if (== @l_weights 0.0) 0 (/ (double @l_total) @l_weights))))
(JR/signature 'GDInstructionState :jm_noise2d_3 "Ljava/lang/String;DD" 'jm_noise2d_3)

    
(defn jm_setViewRay_6 [this p_x p_y p_z p_dx p_dy p_dz]
  (let [ l_x p_x l_y p_y l_z p_z l_dx p_dx l_dy p_dy l_dz p_dz l_length (volatile! nil)]
        (vreset! l_length (java.lang.Math/sqrt (double (JR/add (JR/add (* l_dx l_dx) (* l_dy l_dy)) (* l_dz l_dz)))))
        (if (or (not (> @l_length 0.0)) (not (java.lang.Double/isFinite @l_length)))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Invalid view direction"))))
        (JR/fset this :rayX l_x)
        (JR/fset this :rayY l_y)
        (JR/fset this :rayZ l_z)
        (JR/fset this :rayDX (/ (double l_dx) @l_length))
        (JR/fset this :rayDY (/ (double l_dy) @l_length))
        (JR/fset this :rayDZ (/ (double l_dz) @l_length))
        (JR/fset this :hasViewRay true)))
(JR/signature 'GDInstructionState :jm_setViewRay_6 "DDDDDD" 'jm_setViewRay_6)

    
(defn jm_listenForOrientation_1 [this p_enabled]
  (let [ l_enabled p_enabled]
        (JR/fset this :orientationListening l_enabled)
        (if (not l_enabled)
            (do
            (JR/fset this :orientationAvailable false)
            (JR/fset this :orientationFromDevice false)
            (JR/fset this :alpha 0.0)
            (JR/fset this :beta 0.0)
            (JR/fset this :gamma 0.0)))))
(JR/signature 'GDInstructionState :jm_listenForOrientation_1 "Z" 'jm_listenForOrientation_1)

    
(defn jm_orientationActive_0 [this]
  (let []
        (and (JR/fget this :orientationListening) (JR/fget this :orientationAvailable))))

    
(defn jm_orientationSample_3 [this p_heading p_pitch p_roll]
  (let [ l_heading p_heading l_pitch p_pitch l_roll p_roll](JR/method
        (if (or (or (or (not (JR/fget this :orientationListening)) (not (java.lang.Double/isFinite l_heading))) (not (java.lang.Double/isFinite l_pitch))) (not (java.lang.Double/isFinite l_roll)))
            (do
            (JR/jreturn)))
        (JR/fset this :orientationFromDevice true)
        (JR/fset this :alpha (rem (JR/add (rem l_heading 360.0) 360.0) 360.0))
        (JR/fset this :beta l_pitch)
        (JR/fset this :gamma l_roll)
        (JR/fset this :orientationAvailable true))))
(JR/signature 'GDInstructionState :jm_orientationSample_3 "DDD" 'jm_orientationSample_3)

    
(defn jm_keyboardOrientation_1 [this p_elapsed]
  (let [ l_elapsed p_elapsed l_spin (volatile! nil) l_roll (volatile! nil) l_pitch (volatile! nil)](JR/method
        (if (or (not (JR/fget this :orientationListening)) (JR/fget this :orientationFromDevice))
            (do
            (JR/jreturn)))
        (vreset! l_spin (unchecked-int (unchecked-subtract (if (GDInstructionState/jm_held_1 this "E") 1 0) (if (GDInstructionState/jm_held_1 this "Q") 1 0))))
        (vreset! l_roll (unchecked-int (unchecked-subtract (if (GDInstructionState/jm_held_1 this "Right") 1 0) (if (GDInstructionState/jm_held_1 this "Left") 1 0))))
        (vreset! l_pitch (unchecked-int (unchecked-subtract (if (GDInstructionState/jm_held_1 this "Down") 1 0) (if (GDInstructionState/jm_held_1 this "Up") 1 0))))
        (if (or (or (not (== @l_spin 0)) (not (== @l_roll 0))) (not (== @l_pitch 0)))
            (do
            (JR/fset this :orientationAvailable true)))
        (JR/fset this :alpha (rem (JR/add (JR/add (JR/fget this :alpha) 360.0) (* (* @l_spin (min 100 l_elapsed)) 0.12)) 360))
        (JR/fset this :beta (double (JR/c2i (unchecked-int (unchecked-multiply 20 @l_pitch)))))
        (JR/fset this :gamma (double (JR/c2i (unchecked-int (unchecked-multiply 20 @l_roll))))))))
(JR/signature 'GDInstructionState :jm_keyboardOrientation_1 "J" 'jm_keyboardOrientation_1)

    
(defn jm_orientationAlpha_0 [this]
  (let []
        (JR/fget this :alpha)))

    
(defn jm_orientationBeta_0 [this]
  (let []
        (JR/fget this :beta)))

    
(defn jm_orientationGamma_0 [this]
  (let []
        (JR/fget this :gamma)))

    
(defn jm_objectTimer_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name l_clocks (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :objectTimers) :jm_containsKey_1 (JR/fget l_layer :gdObject)))
            (do
            (JR/invoke (JR/fget this :objectTimers) :jm_put_2 (JR/fget l_layer :gdObject) (JR/jvm-new java.util.HashMap))))
        (vreset! l_clocks (JR/invoke (JR/fget this :objectTimers) :jm_get_1 (JR/fget l_layer :gdObject)))
        (if (not (JR/invoke @l_clocks :jm_containsKey_1 l_name))
            (do
            (JR/invoke @l_clocks :jm_put_2 l_name (GDInstructionState_ObjectTimer/jnew_1 (JR/fget this :sceneMillis)))))
        (JR/invoke @l_clocks :jm_get_1 l_name)))
(JR/signature 'GDInstructionState :jm_objectTimer_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_objectTimer_2)

    
(defn jm_resetObjectTimer_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name l_clock (volatile! nil)]
        (vreset! l_clock (GDInstructionState/jm_objectTimer_2 this l_layer l_name))
        (JR/fset @l_clock :start (JR/fget this :sceneMillis))
        (if (>= (JR/fget @l_clock :pausedAt) 0)
            (do
            (JR/fset @l_clock :pausedAt (JR/fget @l_clock :start))))))
(JR/signature 'GDInstructionState :jm_resetObjectTimer_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_resetObjectTimer_2)

    
(defn jm_pauseObjectTimer_3 [this p_layer p_name p_paused]
  (let [ l_layer p_layer l_name p_name l_paused p_paused l_clock (volatile! nil)]
        (vreset! l_clock (GDInstructionState/jm_objectTimer_2 this l_layer l_name))
        (if (and l_paused (< (JR/fget @l_clock :pausedAt) 0))
            (do
            (JR/fset @l_clock :pausedAt (JR/fget this :sceneMillis)))
            (if (and (not l_paused) (>= (JR/fget @l_clock :pausedAt) 0))
            (do
            (JR/fset @l_clock :start (JR/add (JR/fget @l_clock :start) (unchecked-subtract (JR/fget this :sceneMillis) (JR/fget @l_clock :pausedAt))))
            (JR/fset @l_clock :pausedAt (unchecked-int (unchecked-negate (JR/c2i 1)))))))))
(JR/signature 'GDInstructionState :jm_pauseObjectTimer_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Z" 'jm_pauseObjectTimer_3)

    
(defn jm_hasObjectTimer_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name]
        (and (JR/invoke (JR/fget this :objectTimers) :jm_containsKey_1 (JR/fget l_layer :gdObject)) (JR/invoke (JR/invoke (JR/fget this :objectTimers) :jm_get_1 (JR/fget l_layer :gdObject)) :jm_containsKey_1 l_name))))
(JR/signature 'GDInstructionState :jm_hasObjectTimer_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_hasObjectTimer_2)

    
(defn jm_objectTimerPaused_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name]
        (and (GDInstructionState/jm_hasObjectTimer_2 this l_layer l_name) (>= (JR/fget (JR/invoke (JR/invoke (JR/fget this :objectTimers) :jm_get_1 (JR/fget l_layer :gdObject)) :jm_get_1 l_name) :pausedAt) 0))))
(JR/signature 'GDInstructionState :jm_objectTimerPaused_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_objectTimerPaused_2)

    
(defn jm_objectTimerReached_3 [this p_layer p_name p_seconds]
  (let [ l_layer p_layer l_name p_name l_seconds p_seconds](JR/method
        (if (not (GDInstructionState/jm_hasObjectTimer_2 this l_layer l_name))
            (do
            (GDInstructionState/jm_resetObjectTimer_2 this l_layer l_name)
            (JR/jreturn false)))
        (>= (GDInstructionState/jm_objectSeconds_2 this l_layer l_name) l_seconds))))
(JR/signature 'GDInstructionState :jm_objectTimerReached_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;D" 'jm_objectTimerReached_3)

    
(defn jm_readObjectTimer_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name]
        (if (GDInstructionState/jm_hasObjectTimer_2 this l_layer l_name) (GDInstructionState/jm_objectSeconds_2 this l_layer l_name) 0)))
(JR/signature 'GDInstructionState :jm_readObjectTimer_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_readObjectTimer_2)

    
(defn jm_removeObjectTimer_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name]
        (if (JR/invoke (JR/fget this :objectTimers) :jm_containsKey_1 (JR/fget l_layer :gdObject))
            (do
            (JR/invoke (JR/invoke (JR/fget this :objectTimers) :jm_get_1 (JR/fget l_layer :gdObject)) :jm_remove_1 l_name)))))
(JR/signature 'GDInstructionState :jm_removeObjectTimer_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_removeObjectTimer_2)

    
(defn jm_objectSeconds_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name]
        (* (JR/invoke (GDInstructionState/jm_objectTimer_2 this l_layer l_name) :jm_elapsed_1 (JR/fget this :sceneMillis)) 0.001)))
(JR/signature 'GDInstructionState :jm_objectSeconds_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_objectSeconds_2)

    
(defn jm_sceneTime_0 [this]
  (let []
        (JR/fget this :sceneMillis)))

    
(defn jm_cursorMoving_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (if (not (== (JR/fget this :cursorSampleFrame) (JR/fget this :frameIndex)))
            (do
            (JR/fset this :cursorSampleFrame (JR/fget this :frameIndex))
            (JR/fset this :movedCursor (or (not (== (JR/fget this :cursorX) l_x)) (not (== (JR/fget this :cursorY) l_y))))
            (JR/fset this :cursorX l_x)
            (JR/fset this :cursorY l_y)
            (if (JR/fget this :movedCursor)
                (do
                (JR/fset this :lastCursorMotion (JR/fget this :sceneMillis))))))
        (JR/fget this :movedCursor)))
(JR/signature 'GDInstructionState :jm_cursorMoving_2 "II" 'jm_cursorMoving_2)

    
(defn jm_cursorStill_3 [this p_x p_y p_seconds]
  (let [ l_x p_x l_y p_y l_seconds p_seconds]
        (and (not (GDInstructionState/jm_cursorMoving_2 this l_x l_y)) (>= (double (JR/c2i (unchecked-subtract (JR/fget this :sceneMillis) (JR/fget this :lastCursorMotion)))) (* l_seconds 1000.0)))))
(JR/signature 'GDInstructionState :jm_cursorStill_3 "IID" 'jm_cursorStill_3)

    
(defn jm_afterSeconds_2_oDLjava_lang_Runnable_ [this p_seconds p_action]
  (locking this (let [ l_seconds p_seconds l_action p_action]
        (JR/invoke (JR/fget this :deferred) :jm_add_1 (GDInstructionState_DeferredCall/jnew_2 (unchecked-add (JR/fget this :sceneMillis) (max 0 (java.lang.Math/round (double (* l_seconds 1000.0))))) l_action)))))
(JR/signature 'GDInstructionState :jm_afterSeconds_2 "DLjava/lang/Runnable;" 'jm_afterSeconds_2_oDLjava_lang_Runnable_)

(declare jm_afterSeconds_2_oDLjava_lang_Runnable_ jm_afterSeconds_2_oDLorg_allbinary_game_layout_GDNode_)
(defn jm_afterSeconds_2 [& jargs]
  (JR/overload "jm_afterSeconds_2" [["DLjava/lang/Runnable;" jm_afterSeconds_2_oDLjava_lang_Runnable_]["DLorg/allbinary/game/layout/GDNode;" jm_afterSeconds_2_oDLorg_allbinary_game_layout_GDNode_]] (rest jargs) jargs))

    
(defn jm_afterSeconds_2_oDLorg_allbinary_game_layout_GDNode_ [this p_seconds p_action]
  (let [ l_seconds p_seconds l_action p_action]
        (GDInstructionState/jm_afterSeconds_2 this l_seconds (let [ jthis (JR/anon java.lang.Runnable this {
            :jm_run_0 (fn [jthis] (let [ l_failure (volatile! nil)]
                (try (do
                    (JR/invoke l_action :jm_process_0))
                    (catch Throwable jt (let [je (JR/caught jt)] (cond
                        (JR/instance-of je java.lang.Exception) (do (vreset! l_failure je)
                    (JR/jthrow (JR/jvm-new java.lang.IllegalStateException @l_failure))) :else (throw jt)))))))} [])] jthis))))
(JR/signature 'GDInstructionState :jm_afterSeconds_2 "DLorg/allbinary/game/layout/GDNode;" 'jm_afterSeconds_2_oDLorg_allbinary_game_layout_GDNode_)

    
(defn jm_resumeDueCalls_0 [this]
  (let [ l_ready (volatile! nil) l_i (volatile! nil) l_ (volatile! nil) l_call (volatile! nil)](JR/method
        (vreset! l_ready nil)
        (locking this
            (if (JR/invoke (JR/fget this :deferred) :jm_isEmpty_0)
                (do
                (JR/jreturn)))
            (vreset! l_ready (JR/jvm-new java.util.ArrayList))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :deferred) :jm_size_0)) (do )
                (if (<= (JR/fget (JR/invoke (JR/fget this :deferred) :jm_get_1 @l_i) :due) (JR/fget this :sceneMillis))
                    (do
                    (JR/invoke @l_ready :jm_add_1 (JR/remove-at (JR/fget this :deferred) (int @l_i))))
                    (do
                    (JR/vinc l_i 1 :int false))))))
        (let [jfe_N171056 (JR/invoke @l_ready :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N171056 :jm_hasNext_0) (vreset! l_call (JR/invoke jfe_N171056 :jm_next_0))
            (JR/invoke (JR/fget @l_call :action) :jm_run_0))))))

    
(defn jm_removeTimer_1 [this p_timer]
  (let [ l_timer p_timer]
        (JR/invoke (JR/fget this :timerStarts) :jm_remove_1 l_timer)
        (JR/invoke (JR/fget this :pausedTimers) :jm_remove_1 l_timer)))
(JR/signature 'GDInstructionState :jm_removeTimer_1 "Ljava/lang/String;" 'jm_removeTimer_1)

    
(defn jm_timerPaused_1 [this p_timer]
  (let [ l_timer p_timer]
        (JR/invoke (JR/fget this :pausedTimers) :jm_containsKey_1 l_timer)))
(JR/signature 'GDInstructionState :jm_timerPaused_1 "Ljava/lang/String;" 'jm_timerPaused_1)

    
(defn jm_pauseTimer_2 [this p_timer p_paused]
  (let [ l_timer p_timer l_paused p_paused l_duration (volatile! nil)]
        (if l_paused
            (do
            (JR/invoke (JR/fget this :pausedTimers) :jm_putIfAbsent_2 l_timer (JR/fget this :sceneMillis)))
            (if (JR/invoke (JR/fget this :pausedTimers) :jm_containsKey_1 l_timer)
            (do
            (vreset! l_duration (unchecked-subtract (JR/fget this :sceneMillis) (JR/invoke (JR/fget this :pausedTimers) :jm_remove_1 l_timer)))
            (JR/invoke (JR/fget this :timerStarts) :jm_put_2 l_timer (unchecked-add (JR/invoke (JR/fget this :timerStarts) :jm_getOrDefault_2 l_timer 0) @l_duration)))))))
(JR/signature 'GDInstructionState :jm_pauseTimer_2 "Ljava/lang/String;Z" 'jm_pauseTimer_2)

    
(defn jm_resetTimer_1 [this p_timer]
  (let [ l_timer p_timer]
        (JR/invoke (JR/fget this :pausedTimers) :jm_remove_1 l_timer)
        (JR/invoke (JR/fget this :timerStarts) :jm_put_2 l_timer (JR/fget this :sceneMillis))))
(JR/signature 'GDInstructionState :jm_resetTimer_1 "Ljava/lang/String;" 'jm_resetTimer_1)

    
(defn jm_repeatEvery_2 [this p_timer p_interval]
  (let [ l_timer p_timer l_interval p_interval](JR/method
        (JR/invoke (JR/fget this :timerStarts) :jm_putIfAbsent_2 l_timer (JR/fget this :sceneMillis))
        (if (< (GDInstructionState/jm_timerSeconds_1 this l_timer) l_interval)
            (do
            (JR/jreturn false)))
        (GDInstructionState/jm_resetTimer_1 this l_timer)
        true)))
(JR/signature 'GDInstructionState :jm_repeatEvery_2 "Ljava/lang/String;D" 'jm_repeatEvery_2)

    
(defn jm_timerSeconds_1 [this p_timer]
  (let [ l_timer p_timer]
        (* (- (JR/invoke (JR/fget this :pausedTimers) :jm_getOrDefault_2 l_timer (JR/fget this :sceneMillis)) (JR/invoke (JR/fget this :timerStarts) :jm_getOrDefault_2 l_timer 0)) 0.001)))
(JR/signature 'GDInstructionState :jm_timerSeconds_1 "Ljava/lang/String;" 'jm_timerSeconds_1)

    
(defn jm_recordFrame_1 [this p_now]
  (let [ l_now p_now l_duration (volatile! nil)]
        (if (and (not (JR/invoke (JR/fget this :frameTimes) :jm_isEmpty_0)) (< l_now (JR/invoke (JR/fget this :frameTimes) :jm_getLast_0)))
            (do
            (JR/invoke (JR/fget this :frameTimes) :jm_clear_0)))
        (vreset! l_duration (if (JR/invoke (JR/fget this :frameTimes) :jm_isEmpty_0) 0 (unchecked-subtract l_now (JR/invoke (JR/fget this :frameTimes) :jm_getFirst_0))))
        (if (> @l_duration 0)
            (do
            (JR/fset this :framesPerSecond (/ (double (* (double (JR/c2i (JR/invoke (JR/fget this :frameTimes) :jm_size_0))) 1000.0)) (double (JR/c2i @l_duration))))))
        (JR/jwhile false false (and (not (JR/invoke (JR/fget this :frameTimes) :jm_isEmpty_0)) (< (JR/invoke (JR/fget this :frameTimes) :jm_getFirst_0) (unchecked-subtract l_now 1000)))
            (JR/invoke (JR/fget this :frameTimes) :jm_removeFirst_0))
        (JR/invoke (JR/fget this :frameTimes) :jm_addLast_1 l_now)))
(JR/signature 'GDInstructionState :jm_recordFrame_1 "J" 'jm_recordFrame_1)

    
(defn jm_frameRate_0 [this]
  (let []
        (JR/fget this :framesPerSecond)))

    
(defn jm_showFrameRate_3 [this p_labels p_prefix p_decimals]
  (let [ l_labels p_labels l_prefix p_prefix l_decimals p_decimals l_factor (volatile! nil) l_rounded (volatile! nil) l_value (volatile! nil) l_text (volatile! nil) l_label (volatile! nil) l_i (volatile! nil)]
        (vreset! l_factor (java.lang.Math/pow (double 10) (double (max 0 l_decimals))))
        (vreset! l_rounded (/ (double (java.lang.Math/round (double (* (JR/fget this :framesPerSecond) @l_factor)))) @l_factor))
        (vreset! l_value (if (<= l_decimals 0) (JR/s (JR/d2l @l_rounded)) (JR/s @l_rounded)))
        (if (and (> l_decimals 0) (>= (JR/invoke @l_value :jm_indexOf_1 \.) 0))
            (do
            (JR/jwhile false false (< (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (JR/slength @l_value) (JR/invoke @l_value :jm_indexOf_1 \.))) 1)) l_decimals)
                (vreset! l_value (str (JR/s @l_value) (JR/s "0"))))))
        (vreset! l_text (str (JR/s l_prefix) (JR/s @l_value)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_labels :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_label (JR/invoke l_labels :jm_get_1 @l_i))
            (if (not (JR/sequals @l_text (JR/invoke @l_label :jm_Text_0)))
                (do
                (JR/invoke @l_label :jm_setText_1 @l_text)))))))
(JR/signature 'GDInstructionState :jm_showFrameRate_3 "Lorg/allbinary/util/BasicArrayList;Ljava/lang/String;I" 'jm_showFrameRate_3)

    
(defn jm_frameIndex_0 [this]
  (let []
        (JR/fget this :frameIndex)))

    
(defn jm_beginFrame_1 [this p_elapsed]
  (let [ l_elapsed p_elapsed]
        (GDInstructionState/jm_beginFrame_2 this l_elapsed 0)))
(JR/signature 'GDInstructionState :jm_beginFrame_1 "J" 'jm_beginFrame_1)

    
(defn jm_beginFrame_2 [this p_elapsed p_minimumFPS]
  (let [ l_elapsed p_elapsed l_minimumFPS p_minimumFPS l_ (volatile! nil) l_control (volatile! nil) l_bounded (volatile! nil) l_scaled (volatile! nil) l_delta (volatile! nil)]
        (JR/finc this :frameIndex 1 :long false)
        (JR/fset this :dialogueDelta (/ (double (max 0 (min l_elapsed 100))) 1000.0))
        (let [jfe_N174118 (JR/invoke (JR/fget this :viewControls) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N174118 :jm_hasNext_0) (vreset! l_control (JR/invoke jfe_N174118 :jm_next_0))
            (JR/invoke (JR/fget @l_control :viewControl) :jm_beginFrame_0)))
        (JR/fset this :sampled false)
        (JR/invoke (JR/fget this :layerDeltas) :jm_clear_0)
        (vreset! l_bounded (if (> l_minimumFPS 0) (min l_elapsed (/ (double 1000.0) (double (JR/c2i l_minimumFPS)))) l_elapsed))
        (vreset! l_scaled (JR/add (* @l_bounded (JR/fget this :timeScale)) (JR/fget this :sceneRemainder)))
        (vreset! l_delta (JR/d2l @l_scaled))
        (JR/fset this :sceneRemainder (- @l_scaled (double (JR/c2i @l_delta))))
        (JR/fset this :sceneMillis (unchecked-add (JR/fget this :sceneMillis) @l_delta))
        (JR/invoke (JR/fget this :vibration) :jm_advance_1 l_elapsed)
        (JR/invoke (GDInstructionState/jstatic_orientationSource) :jm_update_2 this (JR/fget this :orientationListening))
        (GDInstructionState/jm_keyboardOrientation_1 this l_elapsed)
        @l_delta))
(JR/signature 'GDInstructionState :jm_beginFrame_2 "JI" 'jm_beginFrame_2)

    
(defn jm_layerDelta_2 [this p_layer p_elapsed]
  (let [ l_layer p_layer l_elapsed p_elapsed l_scaled (volatile! nil) l_delta (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :layerTimeScale) :jm_containsKey_1 l_layer))
            (do
            (JR/jreturn l_elapsed)))
        (if (not (JR/invoke (JR/fget this :layerDeltas) :jm_containsKey_1 l_layer))
            (do
            (vreset! l_scaled (JR/add (unchecked-multiply l_elapsed (JR/invoke (JR/fget this :layerTimeScale) :jm_get_1 l_layer)) (JR/invoke (JR/fget this :layerRemainders) :jm_getOrDefault_2 l_layer 0.0)))
            (vreset! l_delta (JR/d2l @l_scaled))
            (JR/invoke (JR/fget this :layerRemainders) :jm_put_2 l_layer (- @l_scaled (double (JR/c2i @l_delta))))
            (JR/invoke (JR/fget this :layerDeltas) :jm_put_2 l_layer @l_delta)))
        (JR/invoke (JR/fget this :layerDeltas) :jm_get_1 l_layer))))
(JR/signature 'GDInstructionState :jm_layerDelta_2 "Ljava/lang/String;J" 'jm_layerDelta_2)

    
(defn jm_open_0 [this]
  (let []
        (JR/invoke (JR/scall 'GDPointer :jm_getInstance_0) :jm_watchButtons_0)
        (JR/fset this :sceneStarted (not (JR/fget this :opened)))
        (JR/fset this :resumed (JR/fget this :opened))
        (JR/fset this :opened true)))

    
(defn jm_flash_4 [this p_layer p_behavior p_kind p_period]
  (let [ l_layer p_layer l_behavior p_behavior l_kind p_kind l_period p_period l_group (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :flashes) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :flashes) :jm_put_2 l_layer (JR/jvm-new java.util.HashMap))))
        (vreset! l_group (JR/invoke (JR/fget this :flashes) :jm_get_1 l_layer))
        (if (not (JR/invoke @l_group :jm_containsKey_1 l_behavior))
            (do
            (JR/invoke @l_group :jm_put_2 l_behavior (GDFlash/jnew_2 l_kind l_period))))
        (JR/invoke @l_group :jm_get_1 l_behavior)))
(JR/signature 'GDInstructionState :jm_flash_4 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;D" 'jm_flash_4)

    
(defn jm_updateFlash_5 [this p_layer p_behavior p_kind p_period p_delta]
  (let [ l_layer p_layer l_behavior p_behavior l_kind p_kind l_period p_period l_delta p_delta]
        (JR/invoke (GDInstructionState/jm_flash_4 this l_layer l_behavior l_kind l_period) :jm_step_3 l_layer this l_delta)))
(JR/signature 'GDInstructionState :jm_updateFlash_5 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;DJ" 'jm_updateFlash_5)

    
(defn jm_childKeys_2 [this p_scene p_path]
  (let [ l_scene p_scene l_path p_path]
        (JR/invoke (JR/fget this :variables) :jm_childKeys_2 l_scene l_path)))
(JR/signature 'GDInstructionState :jm_childKeys_2 "Lorg/allbinary/game/canvas/GDSceneGlobals;Ljava/lang/String;" 'jm_childKeys_2)

    
(defn jm_bindNestedChild_5 [this p_scene p_path p_key p_keyVariable p_valueVariable]
  (let [ l_scene p_scene l_path p_path l_key p_key l_keyVariable p_keyVariable l_valueVariable p_valueVariable]
        (GDInstructionState/jm_bindChild_5 this l_scene (JR/invoke (JR/fget this :variables) :jm_get_2 l_scene l_path) l_key l_keyVariable l_valueVariable)))
(JR/signature 'GDInstructionState :jm_bindNestedChild_5 "Lorg/allbinary/game/canvas/GDSceneGlobals;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_bindNestedChild_5)

    
(defn jm_structureKeys_2 [this p_structure p_declared]
  (let [ l_structure p_structure l_declared p_declared]
        (JR/invoke (JR/fget this :variables) :jm_structureKeys_2 l_structure l_declared)))
(JR/signature 'GDInstructionState :jm_structureKeys_2 "Ljava/lang/Object;[Ljava/lang/String;" 'jm_structureKeys_2)

    
(defn jm_childCount_2 [this p_scene p_name]
  (let [ l_scene p_scene l_name p_name]
        (JR/invoke (JR/fget this :variables) :jm_count_2 l_scene l_name)))
(JR/signature 'GDInstructionState :jm_childCount_2 "Lorg/allbinary/game/canvas/GDSceneGlobals;Ljava/lang/String;" 'jm_childCount_2)

    
(defn jm_bindArrayChild_5 [this p_scene p_name p_index p_keyVariable p_valueVariable]
  (let [ l_scene p_scene l_name p_name l_index p_index l_keyVariable p_keyVariable l_valueVariable p_valueVariable l_children (volatile! nil) l_key (volatile! nil)](JR/method
        (vreset! l_children (JR/invoke (JR/fget this :variables) :jm_get_2 l_scene l_name))
        (vreset! l_key (JR/s l_index))
        (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 @l_children @l_key))
            (do
            (JR/jreturn false)))
        (if (not (JR/invoke l_keyVariable :jm_isEmpty_0))
            (do
            (JR/invoke (JR/fget this :variables) :jm_set_3 l_scene l_keyVariable l_index)))
        (if (not (JR/invoke l_valueVariable :jm_isEmpty_0))
            (do
            (JR/invoke (JR/fget this :variables) :jm_set_3 l_scene l_valueVariable (JR/invoke (JR/fget this :variables) :jm_get_2 @l_children @l_key))))
        true)))
(JR/signature 'GDInstructionState :jm_bindArrayChild_5 "Lorg/allbinary/game/canvas/GDSceneGlobals;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;" 'jm_bindArrayChild_5)

    
(defn jm_bindChild_5 [this p_scene p_structure p_key p_keyVariable p_valueVariable]
  (let [ l_scene p_scene l_structure p_structure l_key p_key l_keyVariable p_keyVariable l_valueVariable p_valueVariable](JR/method
        (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 l_structure l_key))
            (do
            (JR/jreturn false)))
        (JR/invoke (JR/fget this :variables) :jm_set_3 l_scene l_keyVariable l_key)
        (JR/invoke (JR/fget this :variables) :jm_set_3 l_scene l_valueVariable (JR/invoke (JR/fget this :variables) :jm_get_2 l_structure l_key))
        true)))
(JR/signature 'GDInstructionState :jm_bindChild_5 "Lorg/allbinary/game/canvas/GDSceneGlobals;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_bindChild_5)

    
(defn jm_hasPhysics_0 [this]
  (let []
        (not (JR/invoke (JR/fget this :worlds) :jm_isEmpty_0))))

    
(defn jm_jointConnector_1 [this p_marker]
  (let [ l_marker p_marker]
        (if (not (JR/invoke (JR/fget this :jointConnectors) :jm_containsKey_1 l_marker))
            (do
            (JR/invoke (JR/fget this :jointConnectors) :jm_put_2 l_marker (GDJointConnector/jnew_0))))
        (JR/invoke (JR/fget this :jointConnectors) :jm_get_1 l_marker)))
(JR/signature 'GDInstructionState :jm_jointConnector_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_jointConnector_1)

    
(defn jm_placeExternalLayout_5 [this p_scene p_game p_layout p_x p_y]
  (let [ l_scene p_scene l_game p_game l_layout p_layout l_x p_x l_y p_y l_priorX (volatile! nil) l_priorY (volatile! nil)]
        (vreset! l_priorX (JR/fget this :externalX))
        (vreset! l_priorY (JR/fget this :externalY))
        (try (do
            (JR/fset this :externalX (JR/i32 (java.lang.Math/round (double (GDInstructionState/jm_readDecimal_3 this l_scene l_game l_x)))))
            (JR/fset this :externalY (JR/i32 (java.lang.Math/round (double (GDInstructionState/jm_readDecimal_3 this l_scene l_game l_y)))))
            (JR/invoke l_layout :jm_process_0))
            (finally
            (JR/fset this :externalX @l_priorX)
            (JR/fset this :externalY @l_priorY)))))
(JR/signature 'GDInstructionState :jm_placeExternalLayout_5 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Lorg/allbinary/game/layout/GDNode;Ljava/lang/String;Ljava/lang/String;" 'jm_placeExternalLayout_5)

    
(defn jm_offsetExternalObject_1 [this p_anyType]
  (let [ l_anyType p_anyType]
        (JR/invoke l_anyType :jm_setX_1 (unchecked-int (unchecked-add (JR/invoke l_anyType :jm_X_0) (JR/fget this :externalX))))
        (JR/invoke l_anyType :jm_setY_1 (unchecked-int (unchecked-add (JR/invoke l_anyType :jm_Y_0) (JR/fget this :externalY))))))
(JR/signature 'GDInstructionState :jm_offsetExternalObject_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_offsetExternalObject_1)

    
(defn jm_physics_0 [this]
  (let []
        (if (JR/invoke (JR/fget this :worlds) :jm_isEmpty_0)
            (do
            (JR/invoke (JR/fget this :worlds) :jm_add_1 (GDPhysicsWorld/jnew_0))))
        (JR/invoke (JR/fget this :worlds) :jm_get_1 0)))

    
(defn jm_physicsCoordinate_3 [this p_layer p_point p_horizontal]
  (let [ l_layer p_layer l_point p_point l_horizontal p_horizontal l_pixel (volatile! nil) l_origin (volatile! nil) l_util (volatile! nil) l_center (volatile! nil)](JR/method
        (vreset! l_pixel (if l_horizontal (JR/invoke l_point :jm_getX_0) (JR/invoke l_point :jm_getY_0)))
        (vreset! l_origin (if l_horizontal (JR/fget l_layer :viewOriginX) (JR/fget l_layer :viewOriginY)))
        (if (== (JR/fget l_layer :viewZoom) 1.0)
            (do
            (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-add @l_origin @l_pixel)))))))
        (vreset! l_util (JR/scall 'GDUtil :jm_getInstance_0))
        (vreset! l_center (* (double (JR/c2i (if l_horizontal (JR/invoke @l_util :jm_SceneWindowWidth_0) (JR/invoke @l_util :jm_SceneWindowHeight_0)))) 0.5))
        (JR/add (JR/add (double (JR/c2i @l_origin)) @l_center) (/ (double (- (double (JR/c2i @l_pixel)) @l_center)) (JR/fget l_layer :viewZoom))))))
(JR/signature 'GDInstructionState :jm_physicsCoordinate_3 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/graphics/GPoint;Z" 'jm_physicsCoordinate_3)

    
(defn jm_physicsPress_1 [this p_layer]
  (let [ l_layer p_layer l_start (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_ (volatile! nil) l_id (volatile! nil)](JR/method
        (let [jfe_N179883 (JR/invoke (JR/fget this :touchStarts) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N179883 :jm_hasNext_0) (vreset! l_id (JR/invoke jfe_N179883 :jm_next_0))
            (if (not (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 @l_id))
                (do
                (JR/jcontinue)))
            (vreset! l_start (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 @l_id))
            (vreset! l_x (JR/i32 (java.lang.Math/round (double (GDInstructionState/jm_physicsCoordinate_3 this l_layer @l_start true)))))
            (vreset! l_y (JR/i32 (java.lang.Math/round (double (GDInstructionState/jm_physicsCoordinate_3 this l_layer @l_start false)))))
            (if (GDInstructionState/jm_inside_3 this l_layer @l_x @l_y)
                (do
                (JR/jreturn @l_id)))))
        (GDInstructionState/jstatic_NO_PHYSICS_POINTER))))
(JR/signature 'GDInstructionState :jm_physicsPress_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_physicsPress_1)

    
(defn jm_physicsHeld_1 [this p_id]
  (let [ l_id p_id]
        (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 l_id)))
(JR/signature 'GDInstructionState :jm_physicsHeld_1 "I" 'jm_physicsHeld_1)

    
(defn jm_physicsPointer_4 [this p_layer p_id p_start p_horizontal]
  (let [ l_layer p_layer l_id p_id l_start p_start l_horizontal p_horizontal]
        (GDInstructionState/jm_physicsCoordinate_3 this l_layer (if l_start (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 l_id) (JR/invoke (JR/fget this :touchPoints) :jm_get_1 l_id)) l_horizontal)))
(JR/signature 'GDInstructionState :jm_physicsPointer_4 "Lorg/allbinary/game/layer/GDGameLayer;IZZ" 'jm_physicsPointer_4)

    
(defn jm_pointerReleased_1 [this p_button]
  (let [ l_button p_button l_code (volatile! nil)]
        (vreset! l_code (if (JR/invoke "Right" :jm_equalsIgnoreCase_1 l_button) 3 (if (JR/invoke "Middle" :jm_equalsIgnoreCase_1 l_button) 2 1)))
        (and (GDInstructionState/jm_hasTouchEnded_0 this) (== (JR/fget this :pressedButton) @l_code))))
(JR/signature 'GDInstructionState :jm_pointerReleased_1 "Ljava/lang/String;" 'jm_pointerReleased_1)

    
(defn jm_followAxis_4 [p_current p_desired p_rate p_elapsed]
  (let [this nil l_current p_current l_desired p_desired l_rate p_rate l_elapsed p_elapsed l_speed (volatile! nil)]
        (vreset! l_speed (max 0 (min 1 l_rate)))
        (JR/add l_desired (* (- l_current l_desired) (java.lang.Math/pow (double (- 1.0 @l_speed)) (double (* (double (JR/c2i l_elapsed)) 0.001)))))))

    
(defn jm_worldImage_1 [this p_resource]
  (let [ l_resource p_resource]
        (if (not (JR/invoke (JR/fget this :worldImages) :jm_containsKey_1 l_resource))
            (do
            (JR/invoke (JR/fget this :worldImages) :jm_put_2 l_resource (JR/afrom "Object" 1 [(GDWorldImage/jnew_1 l_resource)]))))
        (JR/invoke (JR/fget this :worldImages) :jm_get_1 l_resource)))
(JR/signature 'GDInstructionState :jm_worldImage_1 "Ljava/lang/String;" 'jm_worldImage_1)

    
(defn jm_spriteEffect_6 [this p_layer p_resource p_name p_type p_size p_color]
  (let [ l_layer p_layer l_resource p_resource l_name p_name l_type p_type l_size p_size l_color p_color l_base (volatile! nil) l_key (volatile! nil)](JR/method
        (vreset! l_base (GDInstructionState/jm_worldImage_1 this l_resource))
        (if (not (java.lang.Boolean/parseBoolean (JR/invoke (GDInstructionState/jm_effects_1 this l_layer) :jm_getOrDefault_2 l_name "false")))
            (do
            (JR/fset l_layer :worldImage @l_base)
            (JR/jreturn)))
        (vreset! l_key (str (JR/s (str (JR/s (str (JR/s (str (JR/s (str (JR/s (str (JR/s l_resource) (JR/s "/"))) (JR/s l_type))) (JR/s "/"))) (JR/s l_size))) (JR/s "/"))) (JR/s l_color)))
        (if (not (JR/invoke (JR/fget this :worldImages) :jm_containsKey_1 @l_key))
            (do
            (JR/invoke (JR/fget this :worldImages) :jm_put_2 @l_key (JR/afrom "Object" 1 [(JR/invoke (JR/aget* @l_base 0) :jm_filter_3 l_type (JR/i32 (java.lang.Math/round (double l_size))) (JR/scall 'GDInstruction :jm_tintColor_1 l_color))]))))
        (JR/fset l_layer :worldImage (JR/invoke (JR/fget this :worldImages) :jm_get_1 @l_key)))))
(JR/signature 'GDInstructionState :jm_spriteEffect_6 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;" 'jm_spriteEffect_6)

    
(defn jm_limitFollow_7 [this p_layer p_left p_top p_right p_bottom p_width p_height]
  (let [ l_layer p_layer l_left p_left l_top p_top l_right p_right l_bottom p_bottom l_width p_width l_height p_height l_limits (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :followLimits) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :followLimits) :jm_put_2 l_layer (JR/anew "INT" 1 7))))
        (vreset! l_limits (JR/invoke (JR/fget this :followLimits) :jm_get_1 l_layer))
        (JR/aset* @l_limits 0 l_left)
        (JR/aset* @l_limits 1 l_top)
        (JR/aset* @l_limits 2 l_right)
        (JR/aset* @l_limits 3 l_bottom)
        (JR/aset* @l_limits 4 l_width)
        (JR/aset* @l_limits 5 l_height)
        (JR/aset* @l_limits 6 (JR/i32 (JR/fget this :frameIndex)))))
(JR/signature 'GDInstructionState :jm_limitFollow_7 "Ljava/lang/String;IIIIII" 'jm_limitFollow_7)

    
(defn jm_projectedOrigin_2 [this p_layer p_horizontal]
  (let [ l_layer p_layer l_horizontal p_horizontal](JR/method
        (if (not (JR/invoke (JR/fget this :followedViews) :jm_containsKey_1 l_layer))
            (do
            (JR/jreturn 0)))
        (if l_horizontal (GDInstructionState/jm_cameraLeft_1 this l_layer) (GDInstructionState/jm_cameraTop_1 this l_layer)))))
(JR/signature 'GDInstructionState :jm_projectedOrigin_2 "Ljava/lang/String;Z" 'jm_projectedOrigin_2)

    
(defn jm_follow_12 [this p_layers p_halfWidth p_halfHeight p_elapsed p_horizontal p_vertical p_offsetX p_offsetY p_left p_right p_up p_down]
  (let [ l_layers p_layers l_halfWidth p_halfWidth l_halfHeight p_halfHeight l_elapsed p_elapsed l_horizontal p_horizontal l_vertical p_vertical l_offsetX p_offsetX l_offsetY p_offsetY l_left p_left l_right p_right l_up p_up l_down p_down l_target (volatile! nil) l_name (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_view (volatile! nil) l_limits (volatile! nil)](JR/method
        (if (== (JR/invoke l_layers :jm_size_0) 0)
            (do
            (JR/jreturn)))
        (vreset! l_target (JR/invoke l_layers :jm_get_1 0))
        (vreset! l_name (JR/fget (JR/fget @l_target :gdObject) :gdLayerName))
        (vreset! l_x (if l_horizontal (- (JR/add (double (JR/c2i (JR/invoke (JR/fget @l_target :gdObject) :jm_CenterX_0))) l_offsetX) (double (JR/c2i l_halfWidth))) 0))
        (vreset! l_y (if l_vertical (- (JR/add (double (JR/c2i (JR/invoke (JR/fget @l_target :gdObject) :jm_CenterY_0))) l_offsetY) (double (JR/c2i l_halfHeight))) 0))
        (if (not (JR/invoke (JR/fget this :followedViews) :jm_containsKey_1 @l_name))
            (do
            (JR/invoke (JR/fget this :followedViews) :jm_put_2 @l_name (JR/afrom "DOUBLE" 1 [@l_x @l_y]))))
        (vreset! l_view (JR/invoke (JR/fget this :followedViews) :jm_get_1 @l_name))
        (JR/aset* @l_view 0 (GDInstructionState/jm_followAxis_4 (JR/aget* @l_view 0) @l_x (if (> (JR/aget* @l_view 0) @l_x) l_left l_right) l_elapsed))
        (JR/aset* @l_view 1 (GDInstructionState/jm_followAxis_4 (JR/aget* @l_view 1) @l_y (if (> (JR/aget* @l_view 1) @l_y) l_up l_down) l_elapsed))
        (if (and (JR/invoke (JR/fget this :followLimits) :jm_containsKey_1 @l_name) (JR/eq (JR/aget* (JR/invoke (JR/fget this :followLimits) :jm_get_1 @l_name) 6) (JR/i32 (JR/fget this :frameIndex))))
            (do
            (vreset! l_limits (JR/invoke (JR/fget this :followLimits) :jm_get_1 @l_name))
            (JR/aset* @l_view 0 (double (JR/c2i (JR/scall 'GDInstruction :jm_clamp_4 (JR/i32 (java.lang.Math/round (double (JR/aget* @l_view 0)))) (JR/aget* @l_limits 0) (JR/aget* @l_limits 2) (JR/aget* @l_limits 4)))))
            (JR/aset* @l_view 1 (double (JR/c2i (JR/scall 'GDInstruction :jm_clamp_4 (JR/i32 (java.lang.Math/round (double (JR/aget* @l_view 1)))) (JR/aget* @l_limits 1) (JR/aget* @l_limits 3) (JR/aget* @l_limits 5)))))))
        (GDInstructionState/jm_projectView_3 this @l_name (JR/i32 (java.lang.Math/round (double (JR/aget* @l_view 0)))) (JR/i32 (java.lang.Math/round (double (JR/aget* @l_view 1))))))))
(JR/signature 'GDInstructionState :jm_follow_12 "Lorg/allbinary/util/BasicArrayList;IIJZZDDDDDD" 'jm_follow_12)

    
(defn jm_easeView_5 [this p_name p_left p_top p_targetZoom p_ratio]
  (let [ l_name p_name l_left p_left l_top p_top l_targetZoom p_targetZoom l_ratio p_ratio l_view (volatile! nil) l_zoom (volatile! nil)]
        (JR/fset this :groupCamera true)
        (if (not (JR/invoke (JR/fget this :followedViews) :jm_containsKey_1 l_name))
            (do
            (JR/invoke (JR/fget this :followedViews) :jm_put_2 l_name (JR/afrom "DOUBLE" 1 [(double (JR/c2i (GDInstructionState/jm_cameraLeft_1 this l_name))) (double (JR/c2i (GDInstructionState/jm_cameraTop_1 this l_name)))]))))
        (vreset! l_view (JR/invoke (JR/fget this :followedViews) :jm_get_1 l_name))
        (JR/aset* @l_view 0 (JR/add (JR/aget* @l_view 0) (* (- l_left (JR/aget* @l_view 0)) l_ratio)))
        (JR/aset* @l_view 1 (JR/add (JR/aget* @l_view 1) (* (- l_top (JR/aget* @l_view 1)) l_ratio)))
        (GDInstructionState/jm_projectView_3 this l_name (JR/i32 (java.lang.Math/round (double (JR/aget* @l_view 0)))) (JR/i32 (java.lang.Math/round (double (JR/aget* @l_view 1)))))
        (vreset! l_zoom (GDInstructionState/jm_cameraZoom_1 this l_name))
        (GDInstructionState/jm_setCameraZoom_2 this l_name (JR/add @l_zoom (* (- l_targetZoom @l_zoom) l_ratio)))))
(JR/signature 'GDInstructionState :jm_easeView_5 "Ljava/lang/String;DDDD" 'jm_easeView_5)

    
(defn jm_centerWorldView_3 [this p_name p_x p_y]
  (let [ l_name p_name l_x p_x l_y p_y l_view (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :followedViews) :jm_containsKey_1 l_name))
            (do
            (JR/invoke (JR/fget this :followedViews) :jm_put_2 l_name (JR/anew "DOUBLE" 1 2))))
        (vreset! l_view (JR/invoke (JR/fget this :followedViews) :jm_get_1 l_name))
        (JR/aset* @l_view 0 (double (JR/c2i l_x)))
        (JR/aset* @l_view 1 (double (JR/c2i l_y)))
        (GDInstructionState/jm_projectView_3 this l_name l_x l_y)))
(JR/signature 'GDInstructionState :jm_centerWorldView_3 "Ljava/lang/String;II" 'jm_centerWorldView_3)

    
(defn jm_projectView_3 [this p_name p_originX p_originY]
  (let [ l_name p_name l_originX p_originX l_originY p_originY l_item (volatile! nil) l_index (volatile! nil)]
        (JR/invoke (JR/fget this :cameraX) :jm_put_2 l_name l_originX)
        (JR/invoke (JR/fget this :cameraY) :jm_put_2 l_name l_originY)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/invoke (JR/fget this :layerManager) :jm_getSize_0)) (do (JR/vinc l_index 1 :int false))
            (if (JR/instance-of (JR/invoke (JR/fget this :layerManager) :jm_getLayerAt_1 @l_index) 'GDGameLayer)
                (do
                (vreset! l_item (JR/invoke (JR/fget this :layerManager) :jm_getLayerAt_1 @l_index))
                (if (JR/sequals l_name (JR/fget (JR/fget @l_item :gdObject) :gdLayerName))
                    (do
                    (JR/fset @l_item :viewOriginX l_originX)
                    (JR/fset @l_item :viewOriginY l_originY)
                    (if (JR/invoke (JR/fget this :dungeonLayers) :jm_contains_1 l_name)
                        (do
                        (JR/fset @l_item :viewZoom (GDInstructionState/jm_cameraZoom_1 this l_name))))))))))))
(JR/signature 'GDInstructionState :jm_projectView_3 "Ljava/lang/String;II" 'jm_projectView_3)

    
(defn jm_reset_0 [this]
  (let [ l_ (volatile! nil) l_layer (volatile! nil)]
        (JR/finc this :frameIndex 1 :long false)
        (JR/invoke (JR/fget this :touchSticks) :jm_clear_0)
        (JR/fset this :initialDepthChecked false)
        (JR/fset this :initialDepthPending false)
        (JR/fset this :selectorStart (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/invoke (JR/fget this :quests) :jm_reset_0)
        (JR/invoke (JR/fget this :orbits) :jm_clear_0)
        (JR/invoke (JR/fget this :sceneFractions) :jm_clear_0)
        (JR/invoke (JR/fget this :attachments) :jm_clear_0)
        (JR/invoke (JR/fget this :oscillations) :jm_clear_0)
        (JR/fset (JR/fget this :objectSwipe) :enabled false)
        (JR/fset (JR/fget this :objectSwipe) :active false)
        (JR/fset (JR/fget this :objectSwipe) :endFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/invoke (JR/fget this :attracted) :jm_clear_0)
        (JR/fset (JR/fget this :swipe) :enabled false)
        (JR/fset (JR/fget this :swipe) :active false)
        (JR/fset (JR/fget this :swipe) :endFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset (JR/fget this :swipe) :start 0)
        (JR/fset (JR/fget this :swipe) :end 0)
        (JR/fset (JR/fget this :swipe) :lastX 0)
        (JR/fset (JR/fget this :swipe) :x (JR/fget (JR/fget this :swipe) :lastX))
        (JR/fset (JR/fget this :swipe) :lastY 0)
        (JR/fset (JR/fget this :swipe) :y (JR/fget (JR/fget this :swipe) :lastY))
        (JR/fset (JR/fget this :swipe) :layer "")
        (JR/fset this :groupCamera false)
        (JR/invoke (JR/fget this :followedViews) :jm_clear_0)
        (JR/invoke (JR/fget this :followLimits) :jm_clear_0)
        (JR/invoke (JR/fget this :worldImages) :jm_clear_0)
        (JR/invoke (JR/fget this :noise) :jm_setSeed_1 0)
        (JR/invoke (JR/fget this :noiseFrequencies) :jm_clear_0)
        (JR/invoke (JR/fget this :noiseOctaves) :jm_clear_0)
        (JR/invoke (JR/fget this :fieldPaths) :jm_clear_0)
        (JR/invoke (JR/fget this :strokeLayers) :jm_clear_0)
        (JR/invoke (JR/fget this :noisePersistence) :jm_clear_0)
        (JR/invoke (JR/fget this :noiseLacunarity) :jm_clear_0)
        (JR/fset this :cameraPitch 0.0)
        (JR/fset this :cameraYaw 0.0)
        (JR/fset this :hasViewRay false)
        (JR/invoke (JR/fget this :switches) :jm_clear_0)
        (JR/invoke (JR/fget this :previousSwitches) :jm_clear_0)
        (JR/fset this :selectedTool "None")
        (JR/invoke (JR/fget this :shadows) :jm_clear_0)
        (JR/invoke (JR/fget this :panelControls) :jm_reset_0)
        (JR/invoke (JR/fget this :joystickPads) :jm_clear_0)
        (JR/invoke (JR/fget this :stickAngles) :jm_clear_0)
        (JR/invoke (JR/fget this :eventForces) :jm_reset_0)
        (JR/invoke (JR/fget this :sliderValues) :jm_clear_0)
        (JR/invoke (JR/fget this :sliderMaximum) :jm_clear_0)
        (JR/invoke (JR/fget this :controlPointers) :jm_clear_0)
        (JR/invoke (JR/fget this :viewControls) :jm_clear_0)
        (JR/fset this :sampled false)
        (JR/invoke (JR/fget this :disabledBehaviors) :jm_clear_0)
        (JR/invoke (JR/fget this :lights) :jm_reset_0)
        (JR/invoke (JR/fget this :topDown) :jm_reset_0)
        (JR/invoke (JR/fget this :roomCamera) :jm_reset_0)
        (JR/invoke (JR/fget this :unitSelection) :jm_reset_0)
        (JR/invoke (JR/fget this :sliderNumbers) :jm_clear_0)
        (JR/invoke (JR/fget this :paths) :jm_clear_0)
        (JR/invoke (JR/fget this :navigation) :jm_clear_0)
        (JR/invoke (JR/fget this :spritePoints) :jm_clear_0)
        (JR/invoke (JR/fget this :reflections) :jm_clear_0)
        (JR/invoke (JR/fget this :releasedGroups) :jm_clear_0)
        (JR/invoke (JR/fget this :stacks) :jm_clear_0)
        (JR/invoke (JR/fget this :dialogs) :jm_clear_0)
        (JR/invoke (JR/fget this :bombCandidates) :jm_clear_0)
        (JR/invoke (JR/fget this :flipNames) :jm_clear_0)
        (JR/invoke (JR/fget this :flashes) :jm_clear_0)
        (JR/invoke (JR/fget this :platforms) :jm_reset_0)
        (JR/invoke (JR/fget this :hedgehog) :jm_reset_0)
        (JR/invoke (JR/fget this :worlds) :jm_clear_0)
        (JR/finc this :generation 1 :int false)
        (JR/fset this :opened false)
        (JR/fset this :resumed false)
        (JR/fset this :touchStarted false)
        (JR/invoke (JR/fget this :touchStarts) :jm_clear_0)
        (JR/invoke (JR/fget this :touchEnds) :jm_clear_0)
        (JR/invoke (JR/fget this :dropped) :jm_clear_0)
        (JR/invoke (JR/fget this :eventNumbers) :jm_clear_0)
        (JR/invoke (JR/fget this :clickStarts) :jm_clear_0)
        (JR/invoke (JR/fget this :clickEnds) :jm_clear_0)
        (JR/fset this :clickedObject "")
        (JR/fset this :timeScale 1.0)
        (JR/invoke (JR/fget this :drags) :jm_clear_0)
        (JR/invoke (JR/fget this :dragOrigins) :jm_clear_0)
        (JR/invoke (JR/fget this :dragReturns) :jm_clear_0)
        (JR/invoke (JR/fget this :cancelledDrags) :jm_clear_0)
        (JR/invoke (JR/fget this :touchPoints) :jm_clear_0)
        (JR/invoke (JR/fget this :relativePointer) :jm_reset_0)
        (JR/invoke (JR/fget this :down) :jm_clear_0)
        (JR/invoke (JR/fget this :heldEvents) :jm_clear_0)
        (JR/invoke (JR/fget this :pressed) :jm_clear_0)
        (JR/invoke (JR/fget this :released) :jm_clear_0)
        (JR/invoke (JR/fget this :releasedControllers) :jm_clear_0)
        (JR/invoke (JR/fget this :controllerPresses) :jm_clear_0)
        (JR/invoke (JR/fget this :controllerReleases) :jm_clear_0)
        (JR/invoke (JR/fget this :heldButtons) :jm_clear_0)
        (JR/invoke (JR/fget this :controllerDown) :jm_clear_0)
        (JR/fset this :sceneStarted false)
        (let [jfe_N188773 (JR/invoke (JR/invoke (JR/fget this :originalColors) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N188773 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N188773 :jm_next_0))
            (JR/fset (JR/fget @l_layer :gdObject) :basicColor (JR/invoke (JR/fget this :originalColors) :jm_get_1 @l_layer))
            (JR/invoke @l_layer :jm_setBasicColor_1 (JR/fget (JR/fget @l_layer :gdObject) :basicColor))))
        (JR/invoke (JR/fget this :originalColors) :jm_clear_0)
        (JR/invoke (JR/fget this :effects) :jm_clear_0)
        (JR/invoke (JR/fget this :cameraZooms) :jm_clear_0)
        (JR/invoke (JR/fget this :dungeonLayers) :jm_clear_0)
        (JR/invoke (JR/fget this :layersVisible) :jm_clear_0)
        (JR/invoke (JR/fget this :spawners) :jm_clear_0)
        (JR/invoke (JR/fget this :linkMotion) :jm_clear_0)
        (JR/invoke (JR/fget this :cameraAngles) :jm_clear_0)
        (JR/invoke (JR/fget this :cameraX) :jm_clear_0)
        (JR/invoke (JR/fget this :cameraY) :jm_clear_0)
        (JR/invoke (JR/fget this :tweens) :jm_clear_0)
        (JR/invoke (JR/fget this :layerTimeScale) :jm_clear_0)
        (JR/invoke (JR/fget this :layerDeltas) :jm_clear_0)
        (JR/invoke (JR/fget this :layerRemainders) :jm_clear_0)
        (JR/fset this :sceneRemainder 0.0)
        (GDInstructionState/jm_listenForOrientation_1 this false)
        (JR/invoke (JR/fget this :saves) :jm_clear_0)
        (JR/invoke (JR/fget this :flock) :jm_clear_0)
        (JR/invoke (JR/fget this :titleClicks) :jm_clear_0)
        (JR/invoke (JR/fget this :vibration) :jm_stop_0)
        (JR/fset this :sceneMillis 0)
        (JR/invoke (JR/fget this :jointConnectors) :jm_clear_0)
        (JR/fset this :cursorSampleFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :lastCursorMotion 0)
        (JR/fset this :cursorX 0)
        (JR/fset this :cursorY 0)
        (JR/invoke (JR/fget this :frameTimes) :jm_clear_0)
        (JR/fset this :framesPerSecond 0.0)
        (locking this
            (JR/invoke (JR/fget this :deferred) :jm_clear_0))
        (JR/invoke (JR/fget this :timerStarts) :jm_clear_0)
        (JR/invoke (JR/fget this :pausedTimers) :jm_clear_0)
        (JR/invoke (JR/fget this :pressedPoints) :jm_clear_0)
        (JR/invoke (JR/fget this :objectTimers) :jm_clear_0)
        (JR/invoke (JR/fget this :storage) :jm_clear_0)
        (JR/invoke (JR/fget this :fades) :jm_clear_0)
        (JR/invoke (JR/fget this :responses) :jm_clear_0)
        (JR/invoke (JR/fget this :variables) :jm_reset_0)))

    
(defn jm_polledLetterMask_0 [this]
  (let []
        (JR/fget this :polledLetters)))

    
(defn jm_lastPressedKey_0 [this]
  (let [ l_unmapped (volatile! nil)](JR/method
        (JR/fset this :polledLetters (unchecked-int (unchecked-subtract (JR/ishl 1 26) 1)))
        (if (not (JR/fget this :keySeen))
            (do
            (JR/jreturn "")))
        (if (JR/eq (JR/fget this :lastPressedCode) (JR/sget 'Canvas "UP"))
            (do
            (JR/jreturn "Up")))
        (if (JR/eq (JR/fget this :lastPressedCode) (JR/sget 'Canvas "DOWN"))
            (do
            (JR/jreturn "Down")))
        (if (JR/eq (JR/fget this :lastPressedCode) (JR/sget 'Canvas "LEFT"))
            (do
            (JR/jreturn "Left")))
        (if (JR/eq (JR/fget this :lastPressedCode) (JR/sget 'Canvas "RIGHT"))
            (do
            (JR/jreturn "Right")))
        (if (== (JR/fget this :lastPressedCode) 32)
            (do
            (JR/jreturn "Space")))
        (if (some? (JR/fget (JR/scall 'ABToGBUtil :jm_getInstance_0) :abCanvas))
            (do
            (try (do
                (JR/jreturn (JR/invoke (JR/fget (JR/scall 'ABToGBUtil :jm_getInstance_0) :abCanvas) :jm_getKeyName_1 (JR/fget this :lastPressedCode))))
                (catch Throwable jt (let [je (JR/caught jt)] (cond
                    (JR/instance-of je java.lang.Exception) (do (vreset! l_unmapped je)
                nil) :else (throw jt)))))))
        (JR/cs (JR/i2c (JR/fget this :lastPressedCode))))))

    
(defn jm_gamepadButtonState_6 [this p_player p_controller p_layout p_button p_id p_held]
  (let [ l_player p_player l_controller p_controller l_layout p_layout l_button p_button l_id p_id l_held p_held]
        (if l_held
            (do
            (GDInstructionState/jm_gamepadButton_5 this l_player l_controller l_layout l_button l_id))
            (if (and (JR/invoke (JR/fget this :controllerDown) :jm_containsKey_1 l_player) (JR/invoke (JR/invoke (JR/fget this :controllerDown) :jm_get_1 l_player) :jm_remove_1 l_id))
            (do
            (JR/invoke (JR/fget this :releasedControllers) :jm_add_1 l_player)
            (JR/invoke (JR/invoke (JR/fget this :heldButtons) :jm_get_1 l_player) :jm_remove_1 l_button)
            (if (not (JR/invoke (JR/fget this :controllerReleases) :jm_containsKey_1 l_player))
                (do
                (JR/invoke (JR/fget this :controllerReleases) :jm_put_2 l_player (JR/jvm-new java.util.HashSet))))
            (JR/invoke (JR/invoke (JR/fget this :controllerReleases) :jm_get_1 l_player) :jm_add_1 l_button))))))
(JR/signature 'GDInstructionState :jm_gamepadButtonState_6 "ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ" 'jm_gamepadButtonState_6)

    
(defn jm_gamepadCount_0 [this]
  (let []
        (JR/invoke (JR/fget this :controllerNames) :jm_size_0)))

    
(defn jm_buttonHeld_2 [this p_player p_button]
  (let [ l_player p_player l_button p_button]
        (and (JR/invoke (JR/fget this :heldButtons) :jm_containsKey_1 l_player) (if (JR/invoke l_button :jm_isEmpty_0) (not (JR/invoke (JR/invoke (JR/fget this :heldButtons) :jm_get_1 l_player) :jm_isEmpty_0)) (JR/invoke (JR/invoke (JR/fget this :heldButtons) :jm_get_1 l_player) :jm_contains_1 l_button)))))
(JR/signature 'GDInstructionState :jm_buttonHeld_2 "ILjava/lang/String;" 'jm_buttonHeld_2)

    
(defn jm_buttonReleased_2 [this p_player p_button]
  (let [ l_player p_player l_button p_button]
        (and (JR/invoke (JR/fget this :controllerReleases) :jm_containsKey_1 l_player) (JR/invoke (JR/invoke (JR/fget this :controllerReleases) :jm_get_1 l_player) :jm_contains_1 l_button))))
(JR/signature 'GDInstructionState :jm_buttonReleased_2 "ILjava/lang/String;" 'jm_buttonReleased_2)

    
(defn jm_stick_3 [this p_player p_name p_angle]
  (let [ l_player p_player l_name p_name l_angle p_angle l_x (volatile! nil) l_y (volatile! nil)]
        (vreset! l_x (double (JR/c2i (GDInstructionState/jm_axisValue_3 this l_player l_name "Horizontal"))))
        (vreset! l_y (double (JR/c2i (GDInstructionState/jm_axisValue_3 this l_player l_name "Vertical"))))
        (if l_angle (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_y) (double @l_x)))) (min 1 (java.lang.Math/sqrt (double (JR/add (* @l_x @l_x) (* @l_y @l_y))))))))
(JR/signature 'GDInstructionState :jm_stick_3 "ILjava/lang/String;Z" 'jm_stick_3)

    
(defn jm_anyGamepadButtonReleased_1 [this p_player]
  (let [ l_player p_player]
        (JR/invoke (JR/fget this :releasedControllers) :jm_contains_1 l_player)))
(JR/signature 'GDInstructionState :jm_anyGamepadButtonReleased_1 "I" 'jm_anyGamepadButtonReleased_1)

    
(defn jm_gamepadJustPressed_2 [this p_player p_button]
  (let [ l_player p_player l_button p_button]
        (and (JR/invoke (JR/fget this :controllerPresses) :jm_containsKey_1 l_player) (JR/invoke (JR/invoke (JR/fget this :controllerPresses) :jm_get_1 l_player) :jm_contains_1 l_button))))
(JR/signature 'GDInstructionState :jm_gamepadJustPressed_2 "ILjava/lang/String;" 'jm_gamepadJustPressed_2)

    
(defn jm_gamepadButton_5 [this p_player p_controller p_layout p_button p_id]
  (let [ l_player p_player l_controller p_controller l_layout p_layout l_button p_button l_id p_id]
        (GDInstructionState/jm_gamepadButton_4 this l_player l_controller l_layout l_button)
        (JR/invoke (JR/fget this :lastButtonIds) :jm_put_2 l_player l_id)
        (if (not (JR/invoke (JR/fget this :controllerDown) :jm_containsKey_1 l_player))
            (do
            (JR/invoke (JR/fget this :controllerDown) :jm_put_2 l_player (JR/jvm-new java.util.HashSet))))
        (if (JR/invoke (JR/invoke (JR/fget this :controllerDown) :jm_get_1 l_player) :jm_add_1 l_id)
            (do
            (if (not (JR/invoke (JR/fget this :heldButtons) :jm_containsKey_1 l_player))
                (do
                (JR/invoke (JR/fget this :heldButtons) :jm_put_2 l_player (JR/jvm-new java.util.HashSet))))
            (JR/invoke (JR/invoke (JR/fget this :heldButtons) :jm_get_1 l_player) :jm_add_1 l_button)
            (if (not (JR/invoke (JR/fget this :controllerPresses) :jm_containsKey_1 l_player))
                (do
                (JR/invoke (JR/fget this :controllerPresses) :jm_put_2 l_player (JR/jvm-new java.util.HashSet))))
            (JR/invoke (JR/invoke (JR/fget this :controllerPresses) :jm_get_1 l_player) :jm_add_1 l_button)))))
(JR/signature 'GDInstructionState :jm_gamepadButton_5 "ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I" 'jm_gamepadButton_5)

    
(defn jm_lastButtonId_1 [this p_player]
  (let [ l_player p_player]
        (JR/invoke (JR/fget this :lastButtonIds) :jm_getOrDefault_2 l_player (unchecked-int (unchecked-negate (JR/c2i 1))))))
(JR/signature 'GDInstructionState :jm_lastButtonId_1 "I" 'jm_lastButtonId_1)

    
(defn jm_gamepadStick_5 [this p_player p_controller p_right p_x p_y]
  (let [ l_player p_player l_controller p_controller l_right p_right l_x p_x l_y p_y l_axes (volatile! nil) l_index (volatile! nil)]
        (JR/invoke (JR/fget this :controllerNames) :jm_put_2 l_player l_controller)
        (if (not (JR/invoke (JR/fget this :stickPositions) :jm_containsKey_1 l_player))
            (do
            (JR/invoke (JR/fget this :stickPositions) :jm_put_2 l_player (JR/anew "FLOAT" 1 4))))
        (vreset! l_axes (JR/invoke (JR/fget this :stickPositions) :jm_get_1 l_player))
        (vreset! l_index (if l_right 2 0))
        (JR/aset* @l_axes @l_index (max (unchecked-int (unchecked-negate (JR/c2i 1))) (min 1 l_x)))
        (JR/aset* @l_axes (unchecked-int (unchecked-add @l_index 1)) (max (unchecked-int (unchecked-negate (JR/c2i 1))) (min 1 l_y)))))
(JR/signature 'GDInstructionState :jm_gamepadStick_5 "ILjava/lang/String;ZFF" 'jm_gamepadStick_5)

    
(defn jm_axisValue_3 [this p_player p_stick p_direction]
  (let [ l_player p_player l_stick p_stick l_direction p_direction l_axes (volatile! nil) l_index (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :stickPositions) :jm_containsKey_1 l_player))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_axes (JR/invoke (JR/fget this :stickPositions) :jm_get_1 l_player))
        (vreset! l_index (if (JR/invoke "right" :jm_equalsIgnoreCase_1 l_stick) 2 0))
        (if (JR/invoke "horizontal" :jm_equalsIgnoreCase_1 l_direction)
            (do
            (JR/jreturn (JR/aget* @l_axes @l_index))))
        (if (JR/invoke "vertical" :jm_equalsIgnoreCase_1 l_direction)
            (do
            (JR/jreturn (JR/aget* @l_axes (unchecked-int (unchecked-add @l_index 1))))))
        (if (JR/invoke "left" :jm_equalsIgnoreCase_1 l_direction)
            (do
            (JR/jreturn (max 0 (- (JR/aget* @l_axes @l_index))))))
        (if (JR/invoke "right" :jm_equalsIgnoreCase_1 l_direction)
            (do
            (JR/jreturn (max 0 (JR/aget* @l_axes @l_index)))))
        (if (JR/invoke "up" :jm_equalsIgnoreCase_1 l_direction)
            (do
            (JR/jreturn (max 0 (- (JR/aget* @l_axes (unchecked-int (unchecked-add @l_index 1))))))))
        (if (JR/invoke "down" :jm_equalsIgnoreCase_1 l_direction)
            (do
            (JR/jreturn (max 0 (JR/aget* @l_axes (unchecked-int (unchecked-add @l_index 1)))))))
        0.0)))
(JR/signature 'GDInstructionState :jm_axisValue_3 "ILjava/lang/String;Ljava/lang/String;" 'jm_axisValue_3)

    
(defn jm_gamepadButton_4 [this p_player p_controller p_layout p_button]
  (let [ l_player p_player l_controller p_controller l_layout p_layout l_button p_button]
        (JR/invoke (JR/fget this :controllerNames) :jm_put_2 l_player l_controller)
        (if (not (JR/invoke (JR/fget this :controllerButtons) :jm_containsKey_1 l_player))
            (do
            (JR/invoke (JR/fget this :controllerButtons) :jm_put_2 l_player (JR/jvm-new java.util.HashMap))))
        (JR/invoke (JR/invoke (JR/fget this :controllerButtons) :jm_get_1 l_player) :jm_put_2 l_layout l_button)))
(JR/signature 'GDInstructionState :jm_gamepadButton_4 "ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_gamepadButton_4)

    
(defn jm_disconnectGamepad_1 [this p_player]
  (let [ l_player p_player]
        (JR/invoke (JR/fget this :lastButtonIds) :jm_remove_1 l_player)
        (JR/invoke (JR/fget this :controllerDown) :jm_remove_1 l_player)
        (JR/invoke (JR/fget this :controllerPresses) :jm_remove_1 l_player)
        (JR/invoke (JR/fget this :controllerReleases) :jm_remove_1 l_player)
        (JR/invoke (JR/fget this :heldButtons) :jm_remove_1 l_player)
        (JR/invoke (JR/fget this :releasedControllers) :jm_remove_1 l_player)
        (JR/invoke (JR/fget this :stickPositions) :jm_remove_1 l_player)
        (JR/invoke (JR/fget this :controllerNames) :jm_remove_1 l_player)
        (JR/invoke (JR/fget this :controllerButtons) :jm_remove_1 l_player)))
(JR/signature 'GDInstructionState :jm_disconnectGamepad_1 "I" 'jm_disconnectGamepad_1)

    
(defn jm_gamepadType_1 [this p_player]
  (let [ l_player p_player]
        (JR/invoke (JR/fget this :controllerNames) :jm_getOrDefault_2 l_player "")))
(JR/signature 'GDInstructionState :jm_gamepadType_1 "I" 'jm_gamepadType_1)

    
(defn jm_lastGamepadButton_2 [this p_player p_layout]
  (let [ l_player p_player l_layout p_layout](JR/method
        (if (not (JR/invoke (JR/fget this :controllerButtons) :jm_containsKey_1 l_player))
            (do
            (JR/jreturn "")))
        (JR/invoke (JR/invoke (JR/fget this :controllerButtons) :jm_get_1 l_player) :jm_getOrDefault_2 l_layout ""))))
(JR/signature 'GDInstructionState :jm_lastGamepadButton_2 "ILjava/lang/String;" 'jm_lastGamepadButton_2)

    
(defn jm_updateTextEntries_1 [this p_entries]
  (let [ l_entries p_entries l_entry (volatile! nil) l_ (volatile! nil) l_code (volatile! nil) l_index (volatile! nil)]
        (do (vreset! l_index 0)
            (JR/jfor false true (< @l_index (JR/invoke l_entries :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_entry (JR/invoke l_entries :jm_get_1 @l_index))
            (if (not (JR/fget @l_entry :textEntryActive))
                (do
                (JR/fset @l_entry :textEntryActive true)
                (JR/fset @l_entry :textEntryValue "")
                (JR/jcontinue)))
            (let [jfe_N195572 (JR/invoke (JR/fget this :pressed) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N195572 :jm_hasNext_0) (vreset! l_code (JR/invoke jfe_N195572 :jm_next_0))
                (if (and (== @l_code 8) (not (JR/invoke (JR/fget @l_entry :textEntryValue) :jm_isEmpty_0)))
                    (do
                    (JR/fset @l_entry :textEntryValue (JR/invoke (JR/fget @l_entry :textEntryValue) :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_entry :textEntryValue) :jm_length_0) 1)))))
                    (if (and (>= @l_code 32) (<= @l_code 126))
                    (do
                    (JR/fset @l_entry :textEntryValue (str (JR/s (JR/fget @l_entry :textEntryValue)) (JR/s (JR/i2c @l_code)))))))))))))
(JR/signature 'GDInstructionState :jm_updateTextEntries_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_updateTextEntries_1)

    
(defn jm_key_2 [this p_code p_held]
  (let [ l_code p_code l_held p_held]
        (if l_held
            (do
            (if (JR/invoke (JR/fget this :down) :jm_add_1 l_code)
                (do
                (JR/invoke (JR/fget this :pressed) :jm_add_1 l_code)
                (JR/fset this :lastPressedCode l_code)
                (JR/fset this :keySeen true))))
            (do
            (if (JR/invoke (JR/fget this :down) :jm_remove_1 l_code)
                (do
                (JR/invoke (JR/fget this :released) :jm_add_1 l_code)))))))
(JR/signature 'GDInstructionState :jm_key_2 "IZ" 'jm_key_2)

    
(defn jm_justPressed_1 [this p_name]
  (let [ l_name p_name]
        (GDInstructionState/jm_hasKey_2 this (JR/fget this :pressed) l_name)))
(JR/signature 'GDInstructionState :jm_justPressed_1 "Ljava/lang/String;" 'jm_justPressed_1)

    
(defn jm_held_1 [this p_name]
  (let [ l_name p_name]
        (GDInstructionState/jm_hasKey_2 this (JR/fget this :down) l_name)))
(JR/signature 'GDInstructionState :jm_held_1 "Ljava/lang/String;" 'jm_held_1)

    
(defn jm_anyKeyPressed_0 [this]
  (let []
        (not (JR/invoke (JR/fget this :down) :jm_isEmpty_0))))

    
(defn jm_anyKeyReleased_0 [this]
  (let []
        (not (JR/invoke (JR/fget this :released) :jm_isEmpty_0))))

    
(defn jm_justReleased_1 [this p_name]
  (let [ l_name p_name]
        (GDInstructionState/jm_hasKey_2 this (JR/fget this :released) l_name)))
(JR/signature 'GDInstructionState :jm_justReleased_1 "Ljava/lang/String;" 'jm_justReleased_1)

    
(defn jm_pollsPhysicalKey_1 [this p_code]
  (let [ l_code p_code]
        (or (and (== l_code 32) (JR/fget this :pollsSpace)) (and (== l_code 17) (JR/fget this :pollsControl)))))
(JR/signature 'GDInstructionState :jm_pollsPhysicalKey_1 "I" 'jm_pollsPhysicalKey_1)

    
(defn jm_hasKey_2 [this p_keys p_name]
  (let [ l_keys p_keys l_name p_name l_letter (volatile! nil) l_unmapped (volatile! nil) l_ (volatile! nil) l_code (volatile! nil)](JR/method
        (if (== (JR/slength l_name) 1)
            (do
            (vreset! l_letter (java.lang.Character/toUpperCase (JR/char-at l_name 0)))
            (if (and (>= (JR/c2i @l_letter) (JR/c2i \A)) (<= (JR/c2i @l_letter) (JR/c2i \Z)))
                (do
                (JR/fset this :polledLetters (bit-or (JR/fget this :polledLetters) (JR/ishl 1 (unchecked-int (unchecked-subtract (JR/c2i @l_letter) (JR/c2i \A))))))))))
        (if (JR/invoke "Add" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/jreturn (or (JR/invoke l_keys :jm_contains_1 107) (JR/invoke l_keys :jm_contains_1 43)))))
        (if (JR/invoke "Subtract" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/jreturn (or (JR/invoke l_keys :jm_contains_1 109) (JR/invoke l_keys :jm_contains_1 45)))))
        (if (or (JR/invoke "LShift" :jm_equalsIgnoreCase_1 l_name) (JR/invoke "RShift" :jm_equalsIgnoreCase_1 l_name))
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 16))))
        (if (JR/invoke "LControl" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/fset this :pollsControl true)
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 17))))
        (if (or (JR/invoke "Back" :jm_equalsIgnoreCase_1 l_name) (JR/invoke "Backspace" :jm_equalsIgnoreCase_1 l_name))
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 8))))
        (if (and (and (== (JR/slength l_name) 4) (JR/invoke l_name :jm_startsWith_1 "Num")) (java.lang.Character/isDigit (JR/char-at l_name 3)))
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 (JR/c2i (JR/char-at l_name 3))))))
        (if (and (and (== (JR/slength l_name) 7) (JR/invoke l_name :jm_startsWith_1 "Numpad")) (java.lang.Character/isDigit (JR/char-at l_name 6)))
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 (JR/c2i (JR/char-at l_name 6))))))
        (if (JR/invoke "Escape" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 27))))
        (if (JR/invoke "Delete" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 127))))
        (if (JR/invoke "Space" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/fset this :pollsSpace true)
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 32))))
        (if (JR/invoke "Up" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 (JR/sget 'Canvas "UP")))))
        (if (JR/invoke "Down" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 (JR/sget 'Canvas "DOWN")))))
        (if (JR/invoke "Left" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 (JR/sget 'Canvas "LEFT")))))
        (if (JR/invoke "Right" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 (JR/sget 'Canvas "RIGHT")))))
        (if (or (or (JR/invoke "Return" :jm_equalsIgnoreCase_1 l_name) (JR/invoke "NumpadReturn" :jm_equalsIgnoreCase_1 l_name)) (JR/invoke "Fire" :jm_equalsIgnoreCase_1 l_name))
            (do
            (JR/jreturn (JR/invoke l_keys :jm_contains_1 (JR/sget 'Canvas "KEY_NUM0")))))
        (let [jfe_N198419 (JR/invoke l_keys :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N198419 :jm_hasNext_0) (vreset! l_code (JR/invoke jfe_N198419 :jm_next_0))
            (if (and (== (JR/slength l_name) 1) (== (JR/c2i (java.lang.Character/toLowerCase (JR/i2c (JR/invoke @l_code :jm_intValue_0)))) (JR/c2i (java.lang.Character/toLowerCase (JR/char-at l_name 0)))))
                (do
                (JR/jreturn true)))
            (if (and (and (== (JR/slength l_name) 1) (>= @l_code 32)) (<= @l_code 126))
                (do
                (JR/jcontinue)))
            (try (do
                (if (and (some? (JR/fget (JR/scall 'ABToGBUtil :jm_getInstance_0) :abCanvas)) (JR/invoke l_name :jm_equalsIgnoreCase_1 (JR/invoke (JR/fget (JR/scall 'ABToGBUtil :jm_getInstance_0) :abCanvas) :jm_getKeyName_1 @l_code)))
                    (do
                    (JR/jreturn true))))
                (catch Throwable jt (let [je (JR/caught jt)] (cond
                    (JR/instance-of je java.lang.Exception) (do (vreset! l_unmapped je)
                nil) :else (throw jt)))))))
        false)))
(JR/signature 'GDInstructionState :jm_hasKey_2 "Ljava/util/HashSet;Ljava/lang/String;" 'jm_hasKey_2)

    
(defn jm_beginLinkedPress_7 [this p_scene p_sourceName p_targetName p_pointerId p_slots p_sourceSlot p_targetSlot]
  (let [ l_scene p_scene l_sourceName p_sourceName l_targetName p_targetName l_pointerId p_pointerId l_slots p_slots l_sourceSlot p_sourceSlot l_targetSlot p_targetSlot l_sources (volatile! nil) l_targets (volatile! nil) l_source (volatile! nil) l_ (volatile! nil) l_target (volatile! nil) l_index (volatile! nil)](JR/method
        (if (or (not (JR/invoke (JR/fget this :pressedPoints) :jm_containsKey_1 l_pointerId)) (not (JR/invoke (JR/fget this :touchPoints) :jm_containsKey_1 l_pointerId)))
            (do
            (JR/jreturn false)))
        (vreset! l_sources (JR/jvm-new java.util.ArrayList))
        (JR/invoke (JR/fget this :variables) :jm_collect_3 l_scene l_sourceName @l_sources)
        (vreset! l_targets (JR/jvm-new java.util.ArrayList))
        (JR/invoke (JR/fget this :variables) :jm_collect_3 l_scene l_targetName @l_targets)
        (do (vreset! l_index (unchecked-int (unchecked-subtract (JR/invoke @l_sources :jm_size_0) 1)))
            (JR/jfor false true (>= @l_index 0) (do (JR/vinc l_index -1 :int false))
            (vreset! l_source (JR/invoke @l_sources :jm_get_1 @l_index))
            (if (or (or (or (or (JR/invoke @l_source :jm_isDestroyed_0) (not (JR/invoke @l_source :jm_isVisible_0))) (not (JR/fget @l_source :sceneLayerVisible))) (not (GDInstructionState/jm_inside_2 this @l_source (JR/invoke (JR/fget this :pressedPoints) :jm_get_1 l_pointerId)))) (not (GDInstructionState/jm_inside_2 this @l_source (JR/invoke (JR/fget this :touchPoints) :jm_get_1 l_pointerId))))
                (do
                (JR/jcontinue)))
            (let [jfe_N200263 (JR/invoke @l_targets :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N200263 :jm_hasNext_0) (vreset! l_target (JR/invoke jfe_N200263 :jm_next_0))
                (if (or (JR/invoke @l_target :jm_isDestroyed_0) (not (or (JR/invoke (JR/fget @l_source :linkedGDGameLayerList) :jm_contains_1 @l_target) (JR/invoke (JR/fget @l_target :linkedGDGameLayerList) :jm_contains_1 @l_source))))
                    (do
                    (JR/jcontinue)))
                (JR/invoke (JR/fget this :linkedPresses) :jm_push_1 (GDInstructionState_LinkedPress/jnew_4 l_slots l_sourceSlot l_targetSlot (JR/fget this :releasedGroups)))
                (JR/invoke (JR/fget this :releasedGroups) :jm_put_2 l_sourceName @l_source)
                (JR/invoke (JR/fget this :releasedGroups) :jm_put_2 l_targetName @l_target)
                (JR/aset* l_slots l_sourceSlot @l_source)
                (JR/aset* l_slots l_targetSlot @l_target)
                (JR/jreturn true)))
            (JR/jreturn false)))
        false)))
(JR/signature 'GDInstructionState :jm_beginLinkedPress_7 "Lorg/allbinary/game/canvas/GDSceneGlobals;Ljava/lang/String;Ljava/lang/String;I[Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_beginLinkedPress_7)

    
(defn jm_endLinkedPress_0 [this]
  (let [ l_saved (volatile! nil)]
        (vreset! l_saved (JR/invoke (JR/fget this :linkedPresses) :jm_pop_0))
        (JR/aset* (JR/fget @l_saved :slots) (JR/fget @l_saved :sourceSlot) (JR/fget @l_saved :previousSource))
        (JR/aset* (JR/fget @l_saved :slots) (JR/fget @l_saved :targetSlot) (JR/fget @l_saved :previousTarget))
        (JR/invoke (JR/fget this :releasedGroups) :jm_clear_0)
        (JR/invoke (JR/fget this :releasedGroups) :jm_putAll_1 (JR/fget @l_saved :previousPicks))))

    
(defn jm_pickPressedGroup_4 [this p_scene p_game p_group p_button]
  (let [ l_scene p_scene l_game p_game l_group p_group l_button p_button l_ (volatile! nil) l_start (volatile! nil)](JR/method
        (if (not (GDInstructionState/jm_pointerDown_1 this l_button))
            (do
            (JR/jreturn false)))
        (let [jfe_N201284 (JR/invoke (JR/fget this :pressedPoints) :jm_values_0) jfi_N201284 (volatile! 0)]
            (JR/jfor false false (< @jfi_N201284 (JR/alen jfe_N201284)) (vswap! jfi_N201284 inc) (vreset! l_start (JR/aget* jfe_N201284 @jfi_N201284))
            (if (GDInstructionState/jm_pickGroupAt_5 this l_scene l_game l_group (JR/invoke @l_start :jm_getX_0) (JR/invoke @l_start :jm_getY_0))
                (do
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDInstructionState :jm_pickPressedGroup_4 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Ljava/lang/String;Ljava/lang/String;" 'jm_pickPressedGroup_4)

    
(defn jm_pickGroupAt_5 [this p_scene p_game p_group p_x p_y]
  (let [ l_scene p_scene l_game p_game l_group p_group l_x p_x l_y p_y l_objects (volatile! nil) l_rectangles (volatile! nil) l_anyType (volatile! nil) l_index (volatile! nil)]
        (vreset! l_objects (JR/jvm-new java.util.ArrayList))
        (JR/invoke (JR/fget this :variables) :jm_collect_3 l_scene l_group @l_objects)
        (if (JR/invoke @l_objects :jm_isEmpty_0)
            (do
            (JR/invoke (JR/fget this :variables) :jm_collect_3 l_game l_group @l_objects)))
        (vreset! l_rectangles (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
        (do (vreset! l_index (unchecked-int (unchecked-subtract (JR/invoke @l_objects :jm_size_0) 1)))
            (JR/jfor false false (>= @l_index 0) (do (JR/vinc l_index -1 :int false))
            (vreset! l_anyType (JR/invoke @l_objects :jm_get_1 @l_index))
            (if (and (and (and (not (JR/invoke @l_anyType :jm_isDestroyed_0)) (GDInstructionState/jm_layerVisible_1 this (JR/fget (JR/fget @l_anyType :gdObject) :gdLayerName))) (JR/invoke @l_rectangles :jm_isInside_6 (JR/invoke @l_anyType :jm_getXP_0) (JR/invoke @l_anyType :jm_getYP_0) (JR/invoke @l_anyType :jm_getX2_0) (JR/invoke @l_anyType :jm_getY2_0) (GDInstructionState/jm_groupCoordinate_3 this @l_anyType l_x true) (GDInstructionState/jm_groupCoordinate_3 this @l_anyType l_y false))) (or (not (JR/invoke (JR/fget this :releasedGroups) :jm_containsKey_1 l_group)) (< (JR/invoke (JR/invoke (JR/fget this :releasedGroups) :jm_get_1 l_group) :jm_getZP_0) (JR/invoke @l_anyType :jm_getZP_0))))
                (do
                (JR/invoke (JR/fget this :releasedGroups) :jm_put_2 l_group @l_anyType)))))
        (JR/invoke (JR/fget this :releasedGroups) :jm_containsKey_1 l_group)))
(JR/signature 'GDInstructionState :jm_pickGroupAt_5 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Ljava/lang/String;II" 'jm_pickGroupAt_5)

    
(defn jm_groupPick_1 [this p_group]
  (let [ l_group p_group]
        (JR/invoke (JR/fget this :releasedGroups) :jm_get_1 l_group)))
(JR/signature 'GDInstructionState :jm_groupPick_1 "Ljava/lang/String;" 'jm_groupPick_1)

    
(defn jm_endGroupPick_1 [this p_group]
  (let [ l_group p_group]
        (JR/invoke (JR/fget this :releasedGroups) :jm_remove_1 l_group)))
(JR/signature 'GDInstructionState :jm_endGroupPick_1 "Ljava/lang/String;" 'jm_endGroupPick_1)

    
(defn jm_deleteGroupPick_1 [this p_group]
  (let [ l_group p_group l_picked (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :releasedGroups) :jm_containsKey_1 l_group))
            (do
            (JR/jreturn false)))
        (vreset! l_picked (JR/invoke (JR/fget this :releasedGroups) :jm_get_1 l_group))
        (if (not (JR/invoke @l_picked :jm_isDestroyed_0))
            (do
            (JR/invoke @l_picked :jm_setDestroyed_1 true)))
        true)))
(JR/signature 'GDInstructionState :jm_deleteGroupPick_1 "Ljava/lang/String;" 'jm_deleteGroupPick_1)

    
(defn jm_pickAt_3 [this p_layers p_x p_y]
  (let [ l_layers p_layers l_x p_x l_y p_y l_rectangles (volatile! nil) l_selected (volatile! nil) l_top (volatile! nil) l_layer (volatile! nil) l_i (volatile! nil)]
        (vreset! l_rectangles (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
        (vreset! l_selected (unchecked-int (unchecked-negate (JR/c2i 1))))
        (vreset! l_top java.lang.Integer/MIN_VALUE)
        (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke l_layers :jm_size_0) 1)))
            (JR/jfor false false (>= @l_i 0) (do (JR/vinc l_i -1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (and (and (and (GDInstructionState/jm_layerVisible_1 this (JR/fget (JR/fget @l_layer :gdObject) :gdLayerName)) (or (< @l_selected 0) (> (JR/invoke @l_layer :jm_getZP_0) @l_top))) (not (JR/invoke @l_layer :jm_isDestroyed_0))) (JR/invoke @l_rectangles :jm_isInside_6 (JR/invoke @l_layer :jm_getXP_0) (JR/invoke @l_layer :jm_hitTop_0) (JR/invoke @l_layer :jm_getX2_0) (JR/invoke @l_layer :jm_hitBottom_0) (GDInstructionState/jm_groupCoordinate_3 this @l_layer l_x true) (GDInstructionState/jm_groupCoordinate_3 this @l_layer l_y false)))
                (do
                (vreset! l_selected @l_i)
                (vreset! l_top (JR/invoke @l_layer :jm_getZP_0))))))
        @l_selected))
(JR/signature 'GDInstructionState :jm_pickAt_3 "Lorg/allbinary/util/BasicArrayList;II" 'jm_pickAt_3)

    
(defn jm_selectedLayers_3 [this p_scene p_name p_node]
  (let [ l_scene p_scene l_name p_name l_node p_node l_layers (volatile! nil)]
        (vreset! l_layers (JR/jvm-new java.util.ArrayList))
        (JR/invoke (JR/fget this :variables) :jm_collect_3 l_scene l_name @l_layers)
        (JR/invoke (GDInstructionState/jm_picks_1 this l_node) :jm_restrict_1 @l_layers)
        (JR/invoke @l_layers :jm_toArray_1 (JR/anew "Object" 1 0))))
(JR/signature 'GDInstructionState :jm_selectedLayers_3 "Lorg/allbinary/game/canvas/GDSceneGlobals;Ljava/lang/String;I" 'jm_selectedLayers_3)

    
(defn jm_picks_1 [this p_node]
  (let [ l_node p_node]
        (if (not (JR/invoke (JR/fget this :instancePicks) :jm_containsKey_1 l_node))
            (do
            (JR/invoke (JR/fget this :instancePicks) :jm_put_2 l_node (GDInstanceSelection/jnew_0))))
        (JR/invoke (JR/fget this :instancePicks) :jm_get_1 l_node)))
(JR/signature 'GDInstructionState :jm_picks_1 "I" 'jm_picks_1)

    
(defn jm_isPicked_2 [this p_node p_layer]
  (let [ l_node p_node l_layer p_layer]
        (JR/invoke (GDInstructionState/jm_picks_1 this l_node) :jm_includes_1 l_layer)))
(JR/signature 'GDInstructionState :jm_isPicked_2 "ILorg/allbinary/game/layer/GDGameLayer;" 'jm_isPicked_2)

    
(defn jm_pickedLayer_3 [this p_scene p_name p_node]
  (let [ l_scene p_scene l_name p_name l_node p_node l_candidates (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (vreset! l_candidates (JR/jvm-new java.util.ArrayList))
        (JR/invoke (JR/fget this :variables) :jm_collect_3 l_scene l_name @l_candidates)
        (let [jfe_N204596 (JR/invoke @l_candidates :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N204596 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N204596 :jm_next_0))
            (if (GDInstructionState/jm_isPicked_2 this l_node @l_layer)
                (do
                (JR/jreturn @l_layer)))))
        (JR/jthrow (JR/jvm-new java.lang.IllegalStateException (str (JR/s "No selected instance of ") (JR/s l_name)))))))
(JR/signature 'GDInstructionState :jm_pickedLayer_3 "Lorg/allbinary/game/canvas/GDSceneGlobals;Ljava/lang/String;I" 'jm_pickedLayer_3)

    
(defn jm_finishFrame_0 [this]
  (let [ l_ (volatile! nil) l_selection (volatile! nil)]
        (JR/invoke (JR/fget this :cancelledDrags) :jm_clear_0)
        (JR/invoke (JR/fget this :relativePointer) :jm_finishFrame_0)
        (JR/invoke (JR/fget this :nearestByNode) :jm_clear_0)
        (let [jfe_N204915 (JR/invoke (JR/fget this :instancePicks) :jm_values_0) jfi_N204915 (volatile! 0)]
            (JR/jfor false false (< @jfi_N204915 (JR/alen jfe_N204915)) (vswap! jfi_N204915 inc) (vreset! l_selection (JR/aget* jfe_N204915 @jfi_N204915))
            (JR/invoke @l_selection :jm_reset_0)))
        (JR/fset this :touchStarted false)
        (JR/invoke (JR/fget this :touchStarts) :jm_clear_0)
        (JR/invoke (JR/fget this :touchEnds) :jm_clear_0)
        (JR/invoke (JR/fget this :dropped) :jm_clear_0)
        (JR/invoke (JR/fget this :eventNumbers) :jm_clear_0)
        (JR/invoke (JR/fget this :clickStarts) :jm_clear_0)
        (JR/invoke (JR/fget this :clickEnds) :jm_clear_0)
        (JR/fset this :clickedObject "")
        (JR/fset this :resumed false)
        (JR/invoke (JR/fget this :pressed) :jm_clear_0)
        (JR/invoke (JR/fget this :released) :jm_clear_0)
        (JR/invoke (JR/fget this :releasedControllers) :jm_clear_0)
        (JR/invoke (JR/fget this :controllerPresses) :jm_clear_0)
        (JR/invoke (JR/fget this :controllerReleases) :jm_clear_0)
        (JR/fset this :sceneStarted false)))

    
(defn jm_setLoopIndex_2 [this p_key p_index]
  (let [ l_key p_key l_index p_index]
        (JR/invoke (JR/fget this :eventNumbers) :jm_put_2 l_key (double (JR/c2i l_index)))))
(JR/signature 'GDInstructionState :jm_setLoopIndex_2 "Ljava/lang/String;I" 'jm_setLoopIndex_2)

    
(defn jm_eventNumber_1 [this p_key]
  (let [ l_key p_key]
        (JR/invoke (JR/invoke (JR/fget this :eventNumbers) :jm_getOrDefault_2 l_key 0.0) :jm_intValue_0)))
(JR/signature 'GDInstructionState :jm_eventNumber_1 "Ljava/lang/String;" 'jm_eventNumber_1)

    
(defn jm_structureNumber_3 [this p_array p_index p_key]
  (let [ l_array p_array l_index p_index l_key p_key l_path (volatile! nil)]
        (vreset! l_path (str (JR/s (str (JR/s (str (JR/s (str (JR/s l_array) (JR/s "["))) (JR/s (GDInstructionState/jm_eventNumber_1 this l_index)))) (JR/s "]."))) (JR/s l_key)))
        (JR/d2i (java.lang.Double/parseDouble (JR/invoke (JR/fget this :structureStrings) :jm_getOrDefault_2 @l_path "0")))))
(JR/signature 'GDInstructionState :jm_structureNumber_3 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_structureNumber_3)

    
(defn jm_readText_3 [this p_scene p_game p_expression]
  (let [ l_scene p_scene l_game p_game l_expression p_expression]
        (JR/invoke (GDInstructionOperands/jnew_2 l_scene l_game) :jm_text_1 l_expression)))
(JR/signature 'GDInstructionState :jm_readText_3 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Ljava/lang/String;" 'jm_readText_3)

    
(defn jm_readColor_3 [this p_scene p_game p_expression]
  (let [ l_scene p_scene l_game p_game l_expression p_expression]
        (bit-or (unchecked-int 0xff000000) (JR/scall 'GDRichText :jm_rgb_1 (GDInstructionState/jm_readText_3 this l_scene l_game l_expression)))))
(JR/signature 'GDInstructionState :jm_readColor_3 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Ljava/lang/String;" 'jm_readColor_3)

    
(defn jm_readNumber_3 [this p_scene p_game p_expression]
  (let [ l_scene p_scene l_game p_game l_expression p_expression]
        (JR/d2i (GDInstructionState/jm_readDecimal_3 this l_scene l_game l_expression))))
(JR/signature 'GDInstructionState :jm_readNumber_3 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Ljava/lang/String;" 'jm_readNumber_3)

    
(defn jm_readDecimal_3 [this p_scene p_game p_expression]
  (let [ l_scene p_scene l_game p_game l_expression p_expression]
        (JR/invoke (GDInstructionOperands/jnew_2 l_scene l_game) :jm_number_1 l_expression)))
(JR/signature 'GDInstructionState :jm_readDecimal_3 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Ljava/lang/String;" 'jm_readDecimal_3)

    
(defn jm_repeatExtensionCount_4 [this p_scene p_game p_expression p_argument]
  (let [ l_scene p_scene l_game p_game l_expression p_expression l_argument p_argument l_operands (volatile! nil) l_args (volatile! nil)]
        (vreset! l_operands (GDInstructionOperands/jnew_2 l_scene l_game))
        (vreset! l_args (if (JR/invoke l_argument :jm_isEmpty_0) (JR/anew "Object" 1 1) (JR/afrom "Object" 1 ["" (JR/invoke @l_operands :jm_number_1 l_argument)])))
        (JR/invoke l_expression :jm_processExtensionParams_4 @l_args (JR/anew "INT" 1 (JR/alen @l_args)) (JR/anew "LONG" 1 (JR/alen @l_args)) (JR/anew "FLOAT" 1 (JR/alen @l_args)))
        (JR/invoke (JR/invoke l_expression :jm_getReturnValue_0) :jm_intValue_0)))
(JR/signature 'GDInstructionState :jm_repeatExtensionCount_4 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Lorg/allbinary/game/layout/GDNode;Ljava/lang/String;" 'jm_repeatExtensionCount_4)

    
(defn jm_repeatCount_3 [this p_scene p_game p_expression]
  (let [ l_scene p_scene l_game p_game l_expression p_expression]
        (JR/i32 (JR/invoke (GDInstructionOperands/jnew_2 l_scene l_game) :jm_number_1 l_expression))))
(JR/signature 'GDInstructionState :jm_repeatCount_3 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Ljava/lang/String;" 'jm_repeatCount_3)

    
(defn jm_sineMotion_11 [this p_layers p_behavior p_x p_y p_horizontal p_vertical p_speedX p_speedY p_phaseX p_phaseY p_elapsed]
  (let [ l_layers p_layers l_behavior p_behavior l_x p_x l_y p_y l_horizontal p_horizontal l_vertical p_vertical l_speedX p_speedX l_speedY p_speedY l_phaseX p_phaseX l_phaseY p_phaseY l_elapsed p_elapsed l_layer (volatile! nil) l_initial (volatile! nil) l_location (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (or (JR/invoke @l_layer :jm_isDestroyed_0) (not (GDInstructionState/jm_enabled_2 this @l_layer l_behavior)))
                (do
                (JR/jcontinue)))
            (if (not (JR/invoke (JR/fget this :oscillations) :jm_containsKey_1 @l_layer))
                (do
                (vreset! l_initial (and (== l_x 0.0) (== l_y 0.0)))
                (JR/invoke (JR/fget this :oscillations) :jm_put_2 @l_layer (JR/afrom "DOUBLE" 1 [(if @l_initial (JR/invoke (JR/fget @l_layer :gdObject) :jm_X_0) l_x) (if @l_initial (JR/invoke (JR/fget @l_layer :gdObject) :jm_Y_0) l_y) l_phaseX l_phaseY]))))
            (vreset! l_location (JR/invoke (JR/fget this :oscillations) :jm_get_1 @l_layer))
            (vreset! l_left (if (== l_horizontal 0.0) (JR/invoke (JR/fget @l_layer :gdObject) :jm_X_0) (JR/i32 (java.lang.Math/round (double (JR/add (JR/aget* @l_location 0) (* (java.lang.Math/cos (double (java.lang.Math/toRadians (double (JR/aget* @l_location 2))))) l_horizontal)))))))
            (vreset! l_top (if (== l_vertical 0.0) (JR/invoke (JR/fget @l_layer :gdObject) :jm_Y_0) (JR/i32 (java.lang.Math/round (double (JR/add (JR/aget* @l_location 1) (* (java.lang.Math/sin (double (java.lang.Math/toRadians (double (JR/aget* @l_location 3))))) l_vertical)))))))
            (JR/invoke @l_layer :jm_setPosition_3 @l_left @l_top (JR/invoke @l_layer :jm_getZP_0))
            (JR/invoke @l_layer :jm_updateGDObject_1 0)
            (JR/aset* @l_location 2 (rem (JR/add (JR/aget* @l_location 2) (* (* l_speedX (double (JR/c2i l_elapsed))) 0.001)) 360.0))
            (JR/aset* @l_location 3 (rem (JR/add (JR/aget* @l_location 3) (* (* l_speedY (double (JR/c2i l_elapsed))) 0.001)) 360.0))))))
(JR/signature 'GDInstructionState :jm_sineMotion_11 "Lorg/allbinary/util/BasicArrayList;Ljava/lang/String;DDDDDDDDJ" 'jm_sineMotion_11)

    
(defn jm_attached_2 [this p_child p_base]
  (let [ l_child p_child l_base p_base]
        (and (and (JR/invoke (JR/fget this :attachments) :jm_containsKey_1 l_child) (JR/eq (JR/fget (JR/invoke (JR/fget this :attachments) :jm_get_1 l_child) :base) l_base)) (not (JR/invoke l_base :jm_isDestroyed_0)))))
(JR/signature 'GDInstructionState :jm_attached_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_attached_2)

    
(defn jm_stick_2 [this p_child p_base]
  (let [ l_child p_child l_base p_base]
        (if (not (JR/eq l_child l_base))
            (do
            (JR/invoke (JR/fget this :attachments) :jm_put_2 l_child (GDInstructionState_Attachment/jnew_2 l_child l_base))))))
(JR/signature 'GDInstructionState :jm_stick_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_stick_2)

    
(defn jm_unstick_1 [this p_child]
  (let [ l_child p_child]
        (JR/invoke (JR/fget this :attachments) :jm_remove_1 l_child)))
(JR/signature 'GDInstructionState :jm_unstick_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_unstick_1)

    
(defn jm_updateAttachments_0 [this]
  (let [ l_attachment (volatile! nil) l_ (volatile! nil) l_child (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :attachments) :jm_isEmpty_0))
            (do
            (let [jfe_N211447 (JR/invoke (JR/invoke (JR/fget this :attachments) :jm_keySet_0) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N211447 :jm_hasNext_0) (vreset! l_child (JR/invoke jfe_N211447 :jm_next_0))
                (vreset! l_attachment (JR/invoke (JR/fget this :attachments) :jm_get_1 @l_child))
                (if (and (not (JR/invoke @l_child :jm_isDestroyed_0)) (not (JR/invoke (JR/fget @l_attachment :base) :jm_isDestroyed_0)))
                    (do
                    (JR/invoke @l_attachment :jm_apply_1 @l_child)))))))))

    
(defn jm_registerPlacementDepth_3 [this p_anyType p_logicalDepth p_zeroDefault]
  (let [ l_anyType p_anyType l_logicalDepth p_logicalDepth l_zeroDefault p_zeroDefault l_layer (volatile! nil) l_offset (volatile! nil) l_next (volatile! nil)]
        (vreset! l_layer (JR/fget l_anyType :gdLayerName))
        (vreset! l_offset (unchecked-int (unchecked-subtract (JR/fget l_anyType :zOrder) l_logicalDepth)))
        (JR/fset l_anyType :placementDepthBase @l_offset)
        (JR/invoke (JR/fget this :depthOffsets) :jm_put_2 @l_layer @l_offset)
        (vreset! l_next (if l_zeroDefault @l_offset (if (== (JR/fget l_anyType :zOrder) java.lang.Integer/MAX_VALUE) java.lang.Integer/MAX_VALUE (unchecked-int (unchecked-add (JR/fget l_anyType :zOrder) 1)))))
        (if (or (not (JR/invoke (JR/fget this :creationDepths) :jm_containsKey_1 @l_layer)) (> @l_next (JR/invoke (JR/fget this :creationDepths) :jm_get_1 @l_layer)))
            (do
            (JR/invoke (JR/fget this :creationDepths) :jm_put_2 @l_layer @l_next)))))
(JR/signature 'GDInstructionState :jm_registerPlacementDepth_3 "Lorg/allbinary/game/layout/GDObject;IZ" 'jm_registerPlacementDepth_3)

    
(defn jm_layerDepthOffset_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :depthOffsets) :jm_getOrDefault_2 l_layer (if (JR/invoke l_layer :jm_isEmpty_0) 200 0))))
(JR/signature 'GDInstructionState :jm_layerDepthOffset_1 "Ljava/lang/String;" 'jm_layerDepthOffset_1)

    
(defn jm_creationDepth_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :creationDepths) :jm_getOrDefault_2 l_layer (GDInstructionState/jm_layerDepthOffset_1 this l_layer))))
(JR/signature 'GDInstructionState :jm_creationDepth_1 "Ljava/lang/String;" 'jm_creationDepth_1)

    
(defn jm_sortByY_1 [this p_layer]
  (let [ l_layer p_layer l_depth (volatile! nil)]
        (vreset! l_depth (unchecked-int (unchecked-add (JR/fget (JR/fget l_layer :gdObject) :placementDepthBase) (JR/invoke l_layer :jm_getYP_0))))
        (if (not (== @l_depth (JR/invoke l_layer :jm_getZP_0)))
            (do
            (JR/fset (JR/fget l_layer :gdObject) :zOrder @l_depth)
            (JR/invoke l_layer :jm_setPosition_3 (JR/invoke l_layer :jm_getXP_0) (JR/invoke l_layer :jm_getYP_0) @l_depth)
            (GDInstructionState/jm_updateDepth_1 this l_layer)))))
(JR/signature 'GDInstructionState :jm_sortByY_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_sortByY_1)

    
(defn jm_updateDepth_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (not (JR/fget this :initialDepthChecked))
            (do
            (JR/fset this :initialDepthPending true)))
        (JR/invoke (JR/fget this :layerManager) :jm_update_1 l_layer)))
(JR/signature 'GDInstructionState :jm_updateDepth_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_updateDepth_1)

    
(defn jm_initializeDepthOrder_0 [this]
  (let [ l_count (volatile! nil) l_previous (volatile! nil) l_item (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_count (JR/invoke (JR/fget this :layerManager) :jm_getSize_0))
        (if (== @l_count 0)
            (do
            (JR/jreturn)))
        (vreset! l_previous java.lang.Integer/MAX_VALUE)
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_count) (do (JR/vinc l_i 1 :int false))
            (if (JR/instance-of (JR/invoke (JR/fget this :layerManager) :jm_getLayerAt_1 @l_i) 'AllBinaryLayer)
                (do
                (vreset! l_item (JR/invoke (JR/fget this :layerManager) :jm_getLayerAt_1 @l_i))
                (if (> (JR/invoke @l_item :jm_getZP_0) @l_previous)
                    (do
                    (JR/invoke (JR/fget this :layerManager) :jm_update_1 @l_item))
                    (do
                    (vreset! l_previous (JR/invoke @l_item :jm_getZP_0))))))))
        (JR/fset this :initialDepthChecked true)
        (JR/fset this :initialDepthPending false))))

    
(defn jm_update_1 [this p_scene]
  (let [ l_scene p_scene l_trails (volatile! nil) l_now (volatile! nil) l_i (volatile! nil) l_response (volatile! nil) l_ (volatile! nil) l_action (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :shadows) :jm_isEmpty_0))
            (do
            (vreset! l_trails (JR/invoke (JR/invoke (JR/fget this :shadows) :jm_values_0) :jm_iterator_0))
            (JR/jwhile false false (JR/invoke @l_trails :jm_hasNext_0)
                (if (JR/invoke (JR/invoke @l_trails :jm_next_0) :jm_expired_0)
                    (do
                    (JR/invoke @l_trails :jm_remove_0))))))
        (if (JR/fget this :initialDepthPending)
            (do
            (GDInstructionState/jm_initializeDepthOrder_0 this)))
        (GDInstructionState/jm_resumeDueCalls_0 this)
        (JR/invoke (JR/fget this :tweens) :jm_update_1 (JR/fget this :sceneMillis))
        (GDInstructionState/jm_finishDragReturns_0 this)
        (vreset! l_now (java.lang.System/currentTimeMillis))
        (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :fades) :jm_size_0) 1)))
            (JR/jfor false false (>= @l_i 0) (do (JR/vinc l_i -1 :int false))
            (if (JR/invoke (JR/invoke (JR/fget this :fades) :jm_get_1 @l_i) :jm_step_1 @l_now)
                (do
                (JR/remove-at (JR/fget this :fades) (int @l_i))))))
        (vreset! l_response nil)
        (JR/jwhile false false (some? (vreset! l_response (JR/invoke (JR/fget this :responses) :jm_poll_0)))
            (if (JR/eq (JR/fget @l_response :generation) (JR/fget this :generation))
                (do
                (JR/invoke (JR/fget this :variables) :jm_set_3 l_scene (JR/fget @l_response :destination) (JR/fget @l_response :body))
                (let [jfe_N214299 (JR/fget @l_response :continuation) jfi_N214299 (volatile! 0)]
                    (JR/jfor false false (< @jfi_N214299 (JR/alen jfe_N214299)) (vswap! jfi_N214299 inc) (vreset! l_action (JR/aget* jfe_N214299 @jfi_N214299))
                    (JR/invoke @l_action :jm_process_0))))))))
(JR/signature 'GDInstructionState :jm_update_1 "Lorg/allbinary/game/canvas/GDSceneGlobals;" 'jm_update_1)

    
(defn jm_channel_5 [this p_game p_index p_action p_volume p_seconds]
  (let [ l_game p_game l_index p_index l_action p_action l_volume p_volume l_seconds p_seconds l_channels (volatile! nil) l_current (volatile! nil) l_j (volatile! nil) l_fade (volatile! nil) l_music (volatile! nil) l_sound (volatile! nil) l_pausedAt (volatile! nil)](JR/method
        (if (or (JR/sequals "FadeMusicVolume" l_action) (JR/sequals "FadeSoundVolume" l_action))
            (do
            (vreset! l_channels (if (JR/sequals "FadeSoundVolume" l_action) (JR/fget l_game :soundChannels) (JR/fget l_game :musicChannels)))
            (if (not (JR/invoke @l_channels :jm_containsKey_1 l_index))
                (do
                (JR/jreturn)))
            (do (vreset! l_j (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :fades) :jm_size_0) 1)))
                (JR/jfor false false (>= @l_j 0) (do (JR/vinc l_j -1 :int false))
                (vreset! l_current (JR/invoke (JR/fget this :fades) :jm_get_1 @l_j))
                (if (and (JR/eq (JR/fget @l_current :channels) @l_channels) (JR/eq (JR/fget @l_current :index) l_index))
                    (do
                    (JR/remove-at (JR/fget this :fades) (int @l_j))))))
            (vreset! l_fade (GDInstructionState_Fade/jnew_4 @l_channels l_index l_volume (JR/d2l (* l_seconds 1000.0))))
            (if (not (JR/invoke @l_fade :jm_step_1 (java.lang.System/currentTimeMillis)))
                (do
                (JR/invoke (JR/fget this :fades) :jm_add_1 @l_fade)))
            (JR/jreturn)))
        (vreset! l_music (or (JR/sequals "PauseMusicChannel" l_action) (JR/sequals "ResumeMusicChannel" l_action)))
        (vreset! l_sound (JR/invoke (if @l_music (JR/fget l_game :musicChannels) (JR/fget l_game :soundChannels)) :jm_get_1 l_index))
        (if (nil? @l_sound)
            (do
            (JR/jreturn)))
        (if (or (JR/sequals "PauseSoundCanal" l_action) (JR/sequals "PauseMusicChannel" l_action))
            (do
            (if (not (JR/fget @l_sound :paused))
                (do
                (JR/invoke (JR/fget @l_sound :player) :jm_stop_0)
                (JR/fset @l_sound :paused true))))
            (if (JR/fget @l_sound :paused)
            (do
            (vreset! l_pausedAt (JR/invoke (JR/fget @l_sound :player) :jm_getMediaTime_0))
            (if (> @l_pausedAt 0)
                (do
                (JR/invoke (JR/fget @l_sound :player) :jm_setMediaTime_1 @l_pausedAt)
                (JR/invoke (JR/invoke (JR/fget @l_sound :player) :jm_getPlayerP_0) :jm_start_0))
                (do
                (JR/invoke (JR/fget @l_sound :player) :jm_start_0)))
            (JR/fset @l_sound :paused false)))))))
(JR/signature 'GDInstructionState :jm_channel_5 "Lorg/allbinary/game/canvas/GDGlobals;ILjava/lang/String;ID" 'jm_channel_5)

    
(defn jm_effects_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (not (JR/invoke (JR/fget this :effects) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :effects) :jm_put_2 l_layer (JR/jvm-new java.util.HashMap))))
        (JR/invoke (JR/fget this :effects) :jm_get_1 l_layer)))
(JR/signature 'GDInstructionState :jm_effects_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_effects_1)

    
(defn jm_deleteStorage_2 [this p_name p_client]
  (let [ l_name p_name l_client p_client l_storageFile (volatile! nil)]
        (vreset! l_storageFile (JSONPersistance/jnew_1 l_name))
        (JR/invoke @l_storageFile :jm_loadAll_1 l_client)
        (JR/invoke @l_storageFile :jm_deleteAll_1 l_client)
        (GDInstructionState/jm_unloadStorage_1 this l_name)))
(JR/signature 'GDInstructionState :jm_deleteStorage_2 "Ljava/lang/String;Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_deleteStorage_2)

    
(defn jm_unloadStorage_1 [this p_name]
  (let [ l_name p_name]
        (JR/invoke (JR/fget this :storage) :jm_remove_1 l_name)))
(JR/signature 'GDInstructionState :jm_unloadStorage_1 "Ljava/lang/String;" 'jm_unloadStorage_1)

    
(defn jm_storeValue_5 [this p_name p_record p_path p_value p_client]
  (let [ l_name p_name l_record p_record l_path p_path l_value p_value l_client p_client l_parent (volatile! nil) l_begin (volatile! nil) l_slash (volatile! nil) l_key (volatile! nil)]
        (vreset! l_parent l_record)
        (vreset! l_begin 0)
        (vreset! l_slash (JR/invoke l_path :jm_indexOf_1 \/))
        (JR/jwhile false false (>= @l_slash 0)
            (vreset! l_key (JR/invoke l_path :jm_substring_2 @l_begin @l_slash))
            (if (not (JR/invoke @l_parent :jm_has_1 @l_key))
                (do
                (JR/invoke @l_parent :jm_put_2 @l_key (JSONObject/jnew_0))))
            (vreset! l_parent (JR/invoke @l_parent :jm_getJSONObject_1 @l_key))
            (vreset! l_begin (unchecked-int (unchecked-add @l_slash 1)))
            (vreset! l_slash (JR/invoke l_path :jm_indexOf_2 \/ @l_begin)))
        (vreset! l_key (JR/invoke l_path :jm_substring_1 @l_begin))
        (if (and (JR/invoke @l_parent :jm_has_1 @l_key) (not (JR/instance-of (JR/invoke @l_parent :jm_get_1 @l_key) 'JSONObject)))
            (do
            (JR/invoke @l_parent :jm_put_2 @l_key l_value))
            (do
            (if (not (JR/invoke @l_parent :jm_has_1 @l_key))
                (do
                (JR/invoke @l_parent :jm_put_2 @l_key (JSONObject/jnew_0))))
            (JR/invoke (JR/invoke @l_parent :jm_getJSONObject_1 @l_key) :jm_put_2 "value" l_value)))
        (JR/invoke (JSONPersistance/jnew_1 l_name) :jm_save_2 l_client (JR/to-string-of l_record))
        (GDInstructionState/jm_refreshStorage_2 this l_name l_record)))
(JR/signature 'GDInstructionState :jm_storeValue_5 "Ljava/lang/String;Lorg/json/me/JSONObject;Ljava/lang/String;Ljava/lang/Object;Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_storeValue_5)

    
(defn jm_refreshStorage_2 [this p_name p_record]
  (let [ l_name p_name l_record p_record]
        (if (JR/invoke (JR/fget this :storage) :jm_containsKey_1 l_name)
            (do
            (JR/invoke (JR/fget this :storage) :jm_put_2 l_name l_record)))))
(JR/signature 'GDInstructionState :jm_refreshStorage_2 "Ljava/lang/String;Lorg/json/me/JSONObject;" 'jm_refreshStorage_2)

    
(defn jm_load_3 [this p_name p_client p_cache]
  (let [ l_name p_name l_client p_client l_cache p_cache l_persistence (volatile! nil) l_json (volatile! nil) l_result (volatile! nil)](JR/method
        (if (and (not l_cache) (JR/invoke (JR/fget this :storage) :jm_containsKey_1 l_name))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :storage) :jm_get_1 l_name))))
        (vreset! l_persistence (JSONPersistance/jnew_1 l_name))
        (JR/invoke @l_persistence :jm_loadAll_1 l_client)
        (vreset! l_json (JR/invoke @l_persistence :jm_getJSONAsString_0))
        (vreset! l_result (if (JR/invoke @l_json :jm_isEmpty_0) (JSONObject/jnew_0) (JR/invoke (JSONTokener/jnew_1 @l_json) :jm_nextValue_0)))
        (if l_cache
            (do
            (JR/invoke (JR/fget this :storage) :jm_put_2 l_name @l_result)))
        @l_result)))
(JR/signature 'GDInstructionState :jm_load_3 "Ljava/lang/String;Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;Z" 'jm_load_3)

    
(defn jm_request_7 [this p_url p_body p_method p_contentType p_result p_error p_continuation]
  (let [ l_url p_url l_body p_body l_method p_method l_contentType p_contentType l_result p_result l_error p_error l_continuation p_continuation l_token (volatile! nil) l_worker (volatile! nil)]
        (vreset! l_token (JR/fget this :generation))
        (vreset! l_worker (JR/jvm-new java.lang.Thread (let [ jthis (JR/anon java.lang.Runnable this {
            :jm_run_0 (fn [jthis] (let [ l_connection (volatile! nil) l_output (volatile! nil) l_input (volatile! nil) l_data (volatile! nil) l_buffer (volatile! nil) l_length (volatile! nil) l_problem (volatile! nil)]
                (try (do
                    (vreset! l_connection (JR/invoke (JR/jvm-new java.net.URL l_url) :jm_openConnection_0))
                    (try (do
                        (JR/invoke @l_connection :jm_setConnectTimeout_1 10000)
                        (JR/invoke @l_connection :jm_setReadTimeout_1 15000)
                        (JR/invoke @l_connection :jm_setRequestMethod_1 (if (== (JR/slength l_method) 0) "GET" l_method))
                        (JR/invoke @l_connection :jm_setRequestProperty_2 "Content-Type" (if (== (JR/slength l_contentType) 0) "application/x-www-form-urlencoded" l_contentType))
                        (if (and (not (== (JR/slength l_body) 0)) (not (JR/invoke "GET" :jm_equalsIgnoreCase_1 (JR/invoke @l_connection :jm_getRequestMethod_0))))
                            (do
                            (JR/invoke @l_connection :jm_setDoOutput_1 true)
                            (vreset! l_output (JR/invoke @l_connection :jm_getOutputStream_0))
                            (try (do
                                (JR/invoke @l_output :jm_write_1 (JR/invoke l_body :jm_getBytes_1 "UTF-8")))
                                (finally
                                (JR/invoke @l_output :jm_close_0)))))
                        (vreset! l_input (JR/invoke @l_connection :jm_getInputStream_0))
                        (try (do
                            (vreset! l_data (JR/jvm-new java.io.ByteArrayOutputStream))
                            (vreset! l_buffer (JR/anew "BYTE" 1 4096))
                            (vreset! l_length 0)
                            (JR/jwhile false false (not (JR/eq (vreset! l_length (JR/invoke @l_input :jm_read_1 @l_buffer)) (unchecked-int (unchecked-negate (JR/c2i 1)))))
                                (JR/invoke @l_data :jm_write_3 @l_buffer 0 @l_length))
                            (JR/invoke (JR/fget (JR/enclosing jthis 'GDInstructionState) :responses) :jm_add_1 (GDInstructionState_Response/jnew_4 @l_token l_result (JR/invoke @l_data :jm_toString_1 "UTF-8") l_continuation)))
                            (finally
                            (JR/invoke @l_input :jm_close_0))))
                        (finally
                        (JR/invoke @l_connection :jm_disconnect_0))))
                    (catch Throwable jt (let [je (JR/caught jt)] (cond
                        (JR/instance-of je java.lang.Exception) (do (vreset! l_problem je)
                    (JR/invoke (JR/fget (JR/enclosing jthis 'GDInstructionState) :responses) :jm_add_1 (GDInstructionState_Response/jnew_4 @l_token l_error (JR/to-string-of @l_problem) l_continuation))) :else (throw jt)))))))} [])] jthis) "GD request"))
        (JR/invoke @l_worker :jm_setDaemon_1 true)
        (JR/invoke @l_worker :jm_start_0)))
(JR/signature 'GDInstructionState :jm_request_7 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lorg/allbinary/game/layout/GDNode;" 'jm_request_7)


;; The SwipeGesture extension tracks a single left button or touch in scene time.
(ns GDInstructionState_Swipe)

(JR/register 'GDInstructionState_Swipe nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :enabled false)
  (JR/fdefault this :active false)
  (JR/fdefault this :pointer 0)
  (JR/fdefault this :start 0)
  (JR/fdefault this :end 0)
  (JR/fdefault this :endFrame 0)
  (JR/fdefault this :x 0)
  (JR/fdefault this :y 0)
  (JR/fdefault this :lastX 0)
  (JR/fdefault this :lastY 0)
  (JR/fdefault this :layer nil)
        (JR/fset this :endFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :layer "")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDInstructionState_Swipe)] (jinit_0 o) o))

        
(defn jm_begin_3 [this p_pointer p_point p_now]
  (let [ l_pointer p_pointer l_point p_point l_now p_now](JR/method
            (if (or (not (JR/fget this :enabled)) (JR/fget this :active))
                (do
                (JR/jreturn)))
            (JR/fset this :active true)
            (JR/fset this :pointer l_pointer)
            (JR/fset this :start l_now)
            (JR/fset this :x (JR/invoke l_point :jm_getX_0))
            (JR/fset this :y (JR/invoke l_point :jm_getY_0))
            (JR/fset this :lastX (JR/fget this :x))
            (JR/fset this :lastY (JR/fget this :y)))))
(JR/signature 'GDInstructionState_Swipe :jm_begin_3 "ILorg/allbinary/graphics/GPoint;J" 'jm_begin_3)

        
(defn jm_move_5 [this p_pointer p_point p_ended p_now p_frame]
  (let [ l_pointer p_pointer l_point p_point l_ended p_ended l_now p_now l_frame p_frame](JR/method
            (if (or (not (JR/fget this :active)) (not (== l_pointer (JR/fget this :pointer))))
                (do
                (JR/jreturn)))
            (JR/fset this :lastX (JR/invoke l_point :jm_getX_0))
            (JR/fset this :lastY (JR/invoke l_point :jm_getY_0))
            (if l_ended
                (do
                (JR/fset this :active false)
                (JR/fset this :end l_now)
                (JR/fset this :endFrame l_frame))))))
(JR/signature 'GDInstructionState_Swipe :jm_move_5 "ILorg/allbinary/graphics/GPoint;ZJJ" 'jm_move_5)

        
(defn jm_measure_1 [this p_expression]
  (let [ l_expression p_expression l_dx (volatile! nil) l_dy (volatile! nil) l_length (volatile! nil)](JR/method
            (vreset! l_dx (- (JR/fget this :lastX) (JR/fget this :x)))
            (vreset! l_dy (- (JR/fget this :lastY) (JR/fget this :y)))
            (vreset! l_length (java.lang.Math/ceil (double (java.lang.Math/hypot (double @l_dx) (double @l_dy)))))
            (let [jswitch (JR/invoke (JR/invoke (JR/invoke l_expression :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke l_expression :jm_lastIndexOf_1 \:) 1))) :jm_replace_2 "this.gdUtil." "") :jm_replace_2 "()" "")]
                (cond
                (or (JR/case-eq jswitch "StartPointX")) (do
                    (JR/jreturn (double (JR/c2i (JR/fget this :x)))))
                (or (JR/case-eq jswitch "StartPointY")) (do
                    (JR/jreturn (double (JR/c2i (JR/fget this :y)))))
                (or (JR/case-eq jswitch "EndPointX")) (do
                    (JR/jreturn (JR/fget this :lastX)))
                (or (JR/case-eq jswitch "EndPointY")) (do
                    (JR/jreturn (JR/fget this :lastY)))
                (or (JR/case-eq jswitch "DirectionX")) (do
                    (JR/jreturn (double (JR/c2i @l_dx))))
                (or (JR/case-eq jswitch "DirectionY")) (do
                    (JR/jreturn (double (JR/c2i @l_dy))))
                (or (JR/case-eq jswitch "DirectionNormX")) (do
                    (JR/jreturn (if (== @l_length 0.0) 0 (/ (double (double (JR/c2i @l_dx))) @l_length))))
                (or (JR/case-eq jswitch "DirectionNormY")) (do
                    (JR/jreturn (if (== @l_length 0.0) 0 (/ (double (double (JR/c2i @l_dy))) @l_length))))
                (or (JR/case-eq jswitch "Length")) (do
                    (JR/jreturn @l_length))
                (or (JR/case-eq jswitch "Angle")) (do
                    (JR/jreturn (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_dy) (double @l_dx))))))
                :else (do
                    (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException l_expression))))))))
(JR/signature 'GDInstructionState_Swipe :jm_measure_1 "Ljava/lang/String;" 'jm_measure_1)

        
(defn jm_average_1 [this p_diagonal]
  (let [ l_diagonal p_diagonal l_index (volatile! nil)]
            (vreset! l_index (java.lang.Math/floorMod (double (JR/d2i (java.lang.Math/floor (double (JR/add (/ (double (GDInstructionState_Swipe/jm_measure_1 this "Angle")) (double (JR/c2i (if l_diagonal 45 90)))) 0.5))))) (double (if l_diagonal 8 4))))
            (if l_diagonal (JR/aget* (JR/afrom "String" 1 ["RIGHT" "DOWN-RIGHT" "DOWN" "DOWN-LEFT" "LEFT" "UP-LEFT" "UP" "UP-RIGHT"]) @l_index) (JR/aget* (JR/afrom "String" 1 ["RIGHT" "DOWN" "LEFT" "UP"]) @l_index))))
(JR/signature 'GDInstructionState_Swipe :jm_average_1 "Z" 'jm_average_1)

        
(defn jm_value_2 [this p_function p_now]
  (let [ l_function p_function l_now p_now l_dx (volatile! nil) l_dy (volatile! nil)](JR/method
            (vreset! l_dx (- (JR/fget this :lastX) (JR/fget this :x)))
            (vreset! l_dy (- (JR/fget this :lastY) (JR/fget this :y)))
            (let [jswitch (JR/invoke (JR/invoke l_function :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke l_function :jm_lastIndexOf_1 \:) 1))) :jm_replace_2 "this.gdUtil." "")]
                (cond
                (or (JR/case-eq jswitch "StartX")) (do
                    (JR/jreturn (double (JR/c2i (JR/fget this :x)))))
                (or (JR/case-eq jswitch "StartY")) (do
                    (JR/jreturn (double (JR/c2i (JR/fget this :y)))))
                (or (JR/case-eq jswitch "EndX")) (do
                    (JR/jreturn (if (JR/fget this :active) 0 (JR/fget this :lastX))))
                (or (JR/case-eq jswitch "EndY")) (do
                    (JR/jreturn (if (JR/fget this :active) 0 (JR/fget this :lastY))))
                (or (JR/case-eq jswitch "DistanceX")) (do
                    (JR/jreturn (abs @l_dx)))
                (or (JR/case-eq jswitch "DistanceY")) (do
                    (JR/jreturn (abs @l_dy)))
                (or (JR/case-eq jswitch "Distance")) (do
                    (JR/jreturn (java.lang.Math/sqrt (double (JR/add (* (double (JR/c2i @l_dx)) (double (JR/c2i @l_dx))) (* (double (JR/c2i @l_dy)) (double (JR/c2i @l_dy))))))))
                (or (JR/case-eq jswitch "Angle")) (do
                    (JR/jreturn (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_dy) (double @l_dx))))))
                (or (JR/case-eq jswitch "Duration")) (do
                    (JR/jreturn (* (unchecked-subtract (if (JR/fget this :active) l_now (JR/fget this :end)) (JR/fget this :start)) 0.001)))
                :else (do
                    (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException l_function))))))))
(JR/signature 'GDInstructionState_Swipe :jm_value_2 "Ljava/lang/String;J" 'jm_value_2)

        
(defn jm_direction_1 [this p_expected]
  (let [ l_expected p_expected l_dx (volatile! nil) l_dy (volatile! nil)]
            (vreset! l_dx (- (JR/fget this :lastX) (JR/fget this :x)))
            (vreset! l_dy (- (JR/fget this :lastY) (JR/fget this :y)))
            (JR/sequals l_expected (if (> (abs @l_dx) (abs @l_dy)) (if (< @l_dx 0) "Left" "Right") (if (< @l_dy 0) "Up" "Down")))))
(JR/signature 'GDInstructionState_Swipe :jm_direction_1 "Ljava/lang/String;" 'jm_direction_1)


(ns GDInstructionState_Orbit)

(JR/register 'GDInstructionState_Orbit nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :quantity 0.0)
  (JR/fdefault this :speed 0.0)
  (JR/fdefault this :radiusX 0.0)
  (JR/fdefault this :radiusY 0.0)
  (JR/fdefault this :spin 0.0)
  (JR/fdefault this :angle 0.0)
  (JR/fdefault this :depth 0)
  (JR/fdefault this :fillGap false)
  (JR/fdefault this :offsets nil)
        (JR/fset this :offsets (JR/jvm-new java.util.WeakHashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDInstructionState_Orbit)] (jinit_0 o) o))

        
(defn jm_animate_4 [this p_state p_center p_factory p_seconds]
  (let [ l_state p_state l_center p_center l_factory p_factory l_seconds p_seconds l_children (volatile! nil) l_child (volatile! nil) l_index (volatile! nil) l_count (volatile! nil) l_changed (volatile! nil) l_removed (volatile! nil) l_radians (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_z (volatile! nil) l_reorder (volatile! nil)]
            (vreset! l_children (JR/jvm-new java.util.ArrayList))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index (JR/invoke (JR/fget l_factory :instances) :jm_size_0)) (do (JR/vinc l_index 1 :int false))
                (vreset! l_child (JR/invoke (JR/fget l_factory :instances) :jm_get_1 @l_index))
                (if (and (not (JR/invoke @l_child :jm_isDestroyed_0)) (JR/invoke (JR/fget l_center :linkedGDGameLayerList) :jm_contains_1 @l_child))
                    (do
                    (JR/invoke @l_children :jm_add_1 @l_child)))))
            (vreset! l_count (max 0 (JR/d2i (JR/fget this :quantity))))
            (vreset! l_changed (not (== @l_count (JR/invoke @l_children :jm_size_0))))
            (JR/jwhile false false (> (JR/invoke @l_children :jm_size_0) @l_count)
                (vreset! l_removed (JR/remove-at @l_children (int (unchecked-int (unchecked-subtract (JR/invoke @l_children :jm_size_0) 1)))))
                (JR/invoke (JR/fget l_center :linkedGDGameLayerList) :jm_remove_1 @l_removed)
                (JR/invoke (JR/fget @l_removed :linkedGDGameLayerList) :jm_remove_1 l_center)
                (JR/invoke (JR/fget this :offsets) :jm_remove_1 @l_removed)
                (JR/invoke @l_removed :jm_setDestroyed_1 true))
            (JR/jwhile false false (< (JR/invoke @l_children :jm_size_0) @l_count)
                (vreset! l_child (JR/invoke l_factory :jm_create_4 l_state (JR/invoke l_center :jm_getXP_0) (JR/invoke l_center :jm_getYP_0) (JR/fget (JR/fget l_center :gdObject) :gdLayerName)))
                (JR/invoke (JR/fget l_center :linkedGDGameLayerList) :jm_add_1 @l_child)
                (JR/invoke (JR/fget @l_child :linkedGDGameLayerList) :jm_add_1 l_center)
                (JR/invoke @l_children :jm_add_1 @l_child))
            (JR/fset this :angle (rem (JR/add (JR/fget this :angle) (* (JR/fget this :speed) l_seconds)) 360.0))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_count) (do (JR/vinc l_index 1 :int false))
                (vreset! l_child (JR/invoke @l_children :jm_get_1 @l_index))
                (if (or (not (JR/invoke (JR/fget this :offsets) :jm_containsKey_1 @l_child)) (and @l_changed (JR/fget this :fillGap)))
                    (do
                    (JR/invoke (JR/fget this :offsets) :jm_put_2 @l_child (/ (double (* 360.0 (double (JR/c2i (unchecked-int (unchecked-add @l_index 1)))))) (double (JR/c2i @l_count))))))
                (vreset! l_radians (java.lang.Math/toRadians (double (JR/add (JR/fget this :angle) (JR/invoke (JR/fget this :offsets) :jm_get_1 @l_child)))))
                (vreset! l_x (unchecked-int (unchecked-add (JR/invoke l_center :jm_getXP_0) (JR/i32 (java.lang.Math/round (double (JR/add (* (- (JR/fget (JR/fget l_center :gdObject) :width) (JR/fget (JR/fget @l_child :gdObject) :width)) 0.5) (* (JR/fget this :radiusX) (java.lang.Math/cos (double @l_radians))))))))))
                (vreset! l_y (unchecked-int (unchecked-add (JR/invoke l_center :jm_getYP_0) (JR/i32 (java.lang.Math/round (double (JR/add (* (- (JR/fget (JR/fget l_center :gdObject) :height) (JR/fget (JR/fget @l_child :gdObject) :height)) 0.5) (* (JR/fget this :radiusY) (java.lang.Math/sin (double @l_radians))))))))))
                (vreset! l_z (unchecked-int (unchecked-add (JR/invoke l_center :jm_getZP_0) (JR/fget this :depth))))
                (vreset! l_reorder (not (== (JR/invoke @l_child :jm_getZP_0) @l_z)))
                (JR/invoke @l_child :jm_setPosition_3 @l_x @l_y @l_z)
                (JR/fset (JR/fget @l_child :gdObject) :zOrder @l_z)
                (JR/invoke @l_child :jm_updateGDObject_1 0)
                (if @l_reorder
                    (do
                    (JR/invoke l_state :jm_updateDepth_1 @l_child)))
                (if (not (== (JR/fget this :spin) 0.0))
                    (do
                    (JR/invoke (JR/fget l_state :eventForces) :jm_rotate_2 @l_child (* (JR/fget this :spin) l_seconds))))))))
(JR/signature 'GDInstructionState_Orbit :jm_animate_4 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDExtensionObjectList;D" 'jm_animate_4)


(ns GDInstructionState_Drag)

(JR/register 'GDInstructionState_Drag nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :layer nil)
  (JR/fdefault this :behavior nil)
  (JR/fdefault this :offsetX 0)
  (JR/fdefault this :offsetY 0)
  this)

        
(defn jinit_4 [this p_layer p_behavior p_x p_y]
  (let [ l_layer p_layer l_behavior p_behavior l_x p_x l_y p_y]
    nil (jinitfields this)
            (JR/fset this :layer l_layer)
            (JR/fset this :behavior l_behavior)
            (JR/fset this :offsetX (unchecked-int (unchecked-subtract l_x (JR/invoke l_layer :jm_getXP_0))))
            (JR/fset this :offsetY (unchecked-int (unchecked-subtract l_y (JR/invoke l_layer :jm_getYP_0)))))
  this)

(defn jnew_4 [p_layer p_behavior p_x p_y ]
  (let [o (JR/alloc 'GDInstructionState_Drag)] (jinit_4 o p_layer p_behavior p_x p_y) o))


(ns GDInstructionState_DragOrigin)

(JR/register 'GDInstructionState_DragOrigin nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :anyType nil)
  (JR/fdefault this :behavior nil)
  (JR/fdefault this :x 0)
  (JR/fdefault this :y 0)
  this)

        
(defn jinit_2 [this p_layer p_behavior]
  (let [ l_layer p_layer l_behavior p_behavior]
    nil (jinitfields this)
            (JR/fset this :anyType (JR/fget l_layer :gdObject))
            (JR/fset this :behavior l_behavior)
            (JR/fset this :x (JR/invoke l_layer :jm_getXP_0))
            (JR/fset this :y (JR/invoke l_layer :jm_getYP_0)))
  this)

(defn jnew_2 [p_layer p_behavior ]
  (let [o (JR/alloc 'GDInstructionState_DragOrigin)] (jinit_2 o p_layer p_behavior) o))


(ns GDInstructionState_OrientationSource)

(JR/register 'GDInstructionState_OrientationSource nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDInstructionState_OrientationSource)] (jinit_0 o) o))

        
(defn jm_update_2 [this p_state p_listening]
  (let [ l_state p_state l_listening p_listening]
            nil))
(JR/signature 'GDInstructionState_OrientationSource :jm_update_2 "Lorg/allbinary/game/canvas/GDInstructionState;Z" 'jm_update_2)


(ns GDInstructionState_ObjectTimer)

(JR/register 'GDInstructionState_ObjectTimer nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :start 0)
  (JR/fdefault this :pausedAt 0)
        (JR/fset this :pausedAt (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

        
(defn jinit_1 [this p_now]
  (let [ l_now p_now]
    nil (jinitfields this)
            (JR/fset this :start l_now))
  this)

(defn jnew_1 [p_now ]
  (let [o (JR/alloc 'GDInstructionState_ObjectTimer)] (jinit_1 o p_now) o))

        
(defn jm_elapsed_1 [this p_now]
  (let [ l_now p_now]
            (unchecked-subtract (if (< (JR/fget this :pausedAt) 0) l_now (JR/fget this :pausedAt)) (JR/fget this :start))))
(JR/signature 'GDInstructionState_ObjectTimer :jm_elapsed_1 "J" 'jm_elapsed_1)


(ns GDInstructionState_DeferredCall)

(JR/register 'GDInstructionState_DeferredCall nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :due 0)
  (JR/fdefault this :action nil)
  this)

        
(defn jinit_2 [this p_due p_action]
  (let [ l_due p_due l_action p_action]
    nil (jinitfields this)
            (JR/fset this :due l_due)
            (JR/fset this :action l_action))
  this)

(defn jnew_2 [p_due p_action ]
  (let [o (JR/alloc 'GDInstructionState_DeferredCall)] (jinit_2 o p_due p_action) o))


(ns GDInstructionState_LinkedPress)

(JR/register 'GDInstructionState_LinkedPress nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :slots nil)
  (JR/fdefault this :sourceSlot 0)
  (JR/fdefault this :targetSlot 0)
  (JR/fdefault this :previousSource nil)
  (JR/fdefault this :previousTarget nil)
  (JR/fdefault this :previousPicks nil)
  this)

        
(defn jinit_4 [this p_slots p_sourceSlot p_targetSlot p_picks]
  (let [ l_slots p_slots l_sourceSlot p_sourceSlot l_targetSlot p_targetSlot l_picks p_picks]
    nil (jinitfields this)
            (JR/fset this :slots l_slots)
            (JR/fset this :sourceSlot l_sourceSlot)
            (JR/fset this :targetSlot l_targetSlot)
            (JR/fset this :previousSource (JR/aget* l_slots l_sourceSlot))
            (JR/fset this :previousTarget (JR/aget* l_slots l_targetSlot))
            (JR/fset this :previousPicks (JR/jvm-new java.util.HashMap l_picks)))
  this)

(defn jnew_4 [p_slots p_sourceSlot p_targetSlot p_picks ]
  (let [o (JR/alloc 'GDInstructionState_LinkedPress)] (jinit_4 o p_slots p_sourceSlot p_targetSlot p_picks) o))


(ns GDInstructionState_Attachment)

(JR/register 'GDInstructionState_Attachment nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :base nil)
  (JR/fdefault this :dx 0)
  (JR/fdefault this :dy 0)
  (JR/fdefault this :start 0)
  (JR/fdefault this :offset 0)
  (JR/fdefault this :baseX 0.0)
  (JR/fdefault this :baseY 0.0)
  (JR/fdefault this :lastX 0.0)
  (JR/fdefault this :lastY 0.0)
  this)

        
(defn jinit_2 [this p_child p_base]
  (let [ l_child p_child l_base p_base]
    nil (jinitfields this)
            (JR/fset this :base l_base)
            (JR/fset this :start (JR/invoke (JR/fget l_base :gdObject) :jm_Angle_0))
            (JR/fset this :baseX (max 0.0001 (abs (JR/fget (JR/fget l_base :gdObject) :scaleX))))
            (JR/fset this :baseY (max 0.0001 (abs (JR/fget (JR/fget l_base :gdObject) :scaleY))))
            (JR/fset this :lastX (JR/fget this :baseX))
            (JR/fset this :lastY (JR/fget this :baseY))
            (JR/fset this :offset (- (JR/invoke (JR/fget l_child :gdObject) :jm_Angle_0) (JR/fget this :start)))
            (JR/fset this :dx (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_child :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget l_base :gdObject) :jm_CenterX_0))))
            (JR/fset this :dy (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_child :gdObject) :jm_CenterY_0) (JR/invoke (JR/fget l_base :gdObject) :jm_CenterY_0)))))
  this)

(defn jnew_2 [p_child p_base ]
  (let [o (JR/alloc 'GDInstructionState_Attachment)] (jinit_2 o p_child p_base) o))

        
(defn jm_apply_1 [this p_child]
  (let [ l_child p_child l_angle (volatile! nil) l_radians (volatile! nil) l_cos (volatile! nil) l_sin (volatile! nil) l_sx (volatile! nil) l_sy (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil)]
            (vreset! l_angle (JR/invoke (JR/fget (JR/fget this :base) :gdObject) :jm_Angle_0))
            (vreset! l_radians (java.lang.Math/toRadians (double (- @l_angle (JR/fget this :start)))))
            (vreset! l_cos (java.lang.Math/cos (double @l_radians)))
            (vreset! l_sin (java.lang.Math/sin (double @l_radians)))
            (vreset! l_sx (max 0.0001 (abs (JR/fget (JR/fget (JR/fget this :base) :gdObject) :scaleX))))
            (vreset! l_sy (max 0.0001 (abs (JR/fget (JR/fget (JR/fget this :base) :gdObject) :scaleY))))
            (vreset! l_dx (double (JR/c2i (/ (double (* (JR/f32 (JR/fget this :dx)) @l_sx)) (JR/fget this :baseX)))))
            (vreset! l_dy (double (JR/c2i (/ (double (* (JR/f32 (JR/fget this :dy)) @l_sy)) (JR/fget this :baseY)))))
            (if (or (not (== @l_sx (JR/fget this :lastX))) (not (== @l_sy (JR/fget this :lastY))))
                (do
                (JR/fset (JR/fget l_child :gdObject) :scaleX (* (JR/fget (JR/fget l_child :gdObject) :scaleX) (/ (double @l_sx) (JR/fget this :lastX))))
                (JR/fset (JR/fget l_child :gdObject) :scaleY (* (JR/fget (JR/fget l_child :gdObject) :scaleY) (/ (double @l_sy) (JR/fget this :lastY))))
                (JR/invoke l_child :jm_updateSize_0)
                (JR/fset this :lastX @l_sx)
                (JR/fset this :lastY @l_sy)))
            (JR/invoke l_child :jm_setPosition_3 (- (unchecked-int (unchecked-add (JR/invoke (JR/fget (JR/fget this :base) :gdObject) :jm_CenterX_0) (JR/i32 (java.lang.Math/round (double (- (* @l_dx @l_cos) (* @l_dy @l_sin))))))) (JR/div (JR/fget (JR/fget l_child :gdObject) :width) 2)) (- (unchecked-int (unchecked-add (JR/invoke (JR/fget (JR/fget this :base) :gdObject) :jm_CenterY_0) (JR/i32 (java.lang.Math/round (double (JR/add (* @l_dx @l_sin) (* @l_dy @l_cos))))))) (JR/div (JR/fget (JR/fget l_child :gdObject) :height) 2)) (JR/invoke l_child :jm_getZP_0))
            (JR/invoke (JR/fget l_child :gdObject) :jm_setAngle_2 (JR/i16 (unchecked-int (unchecked-add @l_angle (JR/fget this :offset)))) l_child)
            (JR/invoke l_child :jm_updateGDObject_1 0)))
(JR/signature 'GDInstructionState_Attachment :jm_apply_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_apply_1)


(ns GDInstructionState_Fade)

(JR/register 'GDInstructionState_Fade nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :channels nil)
  (JR/fdefault this :index 0)
  (JR/fdefault this :channel nil)
  (JR/fdefault this :initial 0)
  (JR/fdefault this :target 0)
  (JR/fdefault this :start 0)
  (JR/fdefault this :duration 0)
        (JR/fset this :start (java.lang.System/currentTimeMillis))
  this)

        
(defn jinit_4 [this p_channels p_index p_target p_duration]
  (let [ l_channels p_channels l_index p_index l_target p_target l_duration p_duration]
    nil (jinitfields this)
            (JR/fset this :channels l_channels)
            (JR/fset this :index l_index)
            (JR/fset this :channel (JR/invoke l_channels :jm_get_1 l_index))
            (JR/fset this :initial (JR/fget (JR/fget this :channel) :volume))
            (JR/fset this :target (max 0 (min 100 l_target)))
            (JR/fset this :duration l_duration))
  this)

(defn jnew_4 [p_channels p_index p_target p_duration ]
  (let [o (JR/alloc 'GDInstructionState_Fade)] (jinit_4 o p_channels p_index p_target p_duration) o))

        
(defn jm_step_1 [this p_now]
  (let [ l_now p_now l_ratio (volatile! nil) l_volume (volatile! nil)](JR/method
            (if (not (JR/eq (JR/invoke (JR/fget this :channels) :jm_get_1 (JR/fget this :index)) (JR/fget this :channel)))
                (do
                (JR/jreturn true)))
            (vreset! l_ratio (if (<= (JR/fget this :duration) 0) 1 (min 1 (/ (double (max 0 (unchecked-subtract l_now (JR/fget this :start)))) (double (JR/c2i (JR/fget this :duration)))))))
            (vreset! l_volume (JR/i32 (java.lang.Math/round (double (JR/add (double (JR/c2i (JR/fget this :initial))) (* (double (JR/c2i (unchecked-int (unchecked-subtract (JR/fget this :target) (JR/fget this :initial))))) @l_ratio))))))
            (JR/invoke (JR/fget this :channel) :jm_setVolume_1 @l_volume)
            (JR/fset (JR/fget this :channel) :volumeFraction 0.0)
            (>= @l_ratio 1.0))))
(JR/signature 'GDInstructionState_Fade :jm_step_1 "J" 'jm_step_1)


(ns GDInstructionState_Response)

(JR/register 'GDInstructionState_Response nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :generation 0)
  (JR/fdefault this :destination nil)
  (JR/fdefault this :body nil)
  (JR/fdefault this :continuation nil)
  this)

        
(defn jinit_4 [this p_generation p_destination p_body p_continuation]
  (let [ l_generation p_generation l_destination p_destination l_body p_body l_continuation p_continuation]
    nil (jinitfields this)
            (JR/fset this :continuation l_continuation)
            (JR/fset this :generation l_generation)
            (JR/fset this :destination l_destination)
            (JR/fset this :body l_body))
  this)

(defn jnew_4 [p_generation p_destination p_body p_continuation ]
  (let [o (JR/alloc 'GDInstructionState_Response)] (jinit_4 o p_generation p_destination p_body p_continuation) o))



