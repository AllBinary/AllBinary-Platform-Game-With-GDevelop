# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Mutable state shared by the instruction nodes of one scene. 
defmodule GDInstructionState do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_insideChoice, 4), do: true
  def jstatic_method?(:jm_followAxis, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_cameraZoom), do: String
  def jparam_type(:jm_cameraLeft), do: String
  def jparam_type(:jm_cameraTop), do: String
  def jparam_type(:jm_installVoiceRecognition), do: GDVoiceRecognition
  def jparam_type(:jm_swipePoint), do: String
  def jparam_type(:jm_layerVisible), do: String
  def jparam_type(:jm_initiallyHidden), do: String
  def jparam_type(:jm_stack), do: GDGameLayer
  def jparam_type(:jm_flipped), do: GDGameLayer
  def jparam_type(:jm_pointerDown), do: String
  def jparam_type(:jm_updateSelector), do: GDGameLayer
  def jparam_type(:jm_pressingAny), do: BasicArrayList
  def jparam_type(:jm_checked), do: GDGameLayer
  def jparam_type(:jm_stickPosition), do: GDGameLayer
  def jparam_type(:jm_pressingX), do: GDGameLayer
  def jparam_type(:jm_pressedOutside), do: GDGameLayer
  def jparam_type(:jm_pressing), do: GDGameLayer
  def jparam_type(:jm_clickedIndex), do: BasicArrayList
  def jparam_type(:jm_updateInputFocus), do: GDGameLayer
  def jparam_type(:jm_clicked), do: GDGameLayer
  def jparam_type(:jm_usesGroupCamera), do: String
  def jparam_type(:jm_dragCancelled), do: GDGameLayer
  def jparam_type(:jm_dropped), do: GDGameLayer
  def jparam_type(:jm_spawner), do: GDGameLayer
  def jparam_type(:jm_updateAbilities), do: GDGameLayer
  def jparam_type(:jm_updateScroll), do: GDGameLayer
  def jparam_type(:jm_draggingControl), do: GDGameLayer
  def jparam_type(:jm_hasViewControl), do: GDGameLayer
  def jparam_type(:jm_addViewControl), do: GDGameLayer
  def jparam_type(:jm_forgetStroke), do: GDGameLayer
  def jparam_type(:jm_removeTimer), do: String
  def jparam_type(:jm_timerPaused), do: String
  def jparam_type(:jm_resetTimer), do: String
  def jparam_type(:jm_timerSeconds), do: String
  def jparam_type(:jm_jointConnector), do: GDGameLayer
  def jparam_type(:jm_offsetExternalObject), do: GDObject
  def jparam_type(:jm_physicsPress), do: GDGameLayer
  def jparam_type(:jm_pointerReleased), do: String
  def jparam_type(:jm_worldImage), do: String
  def jparam_type(:jm_updateTextEntries), do: BasicArrayList
  def jparam_type(:jm_justPressed), do: String
  def jparam_type(:jm_held), do: String
  def jparam_type(:jm_justReleased), do: String
  def jparam_type(:jm_groupPick), do: String
  def jparam_type(:jm_endGroupPick), do: String
  def jparam_type(:jm_deleteGroupPick), do: String
  def jparam_type(:jm_eventNumber), do: String
  def jparam_type(:jm_unstick), do: GDGameLayer
  def jparam_type(:jm_layerDepthOffset), do: String
  def jparam_type(:jm_creationDepth), do: String
  def jparam_type(:jm_sortByY), do: GDGameLayer
  def jparam_type(:jm_updateDepth), do: GDGameLayer
  def jparam_type(:jm_update), do: GDSceneGlobals
  def jparam_type(:jm_effects), do: GDGameLayer
  def jparam_type(:jm_unloadStorage), do: String
  def jparam_type(_), do: nil

def jstatic_RETURN_TWEEN(), do: "__CancellableDraggable"
  def jstatic_set_RETURN_TWEEN(value), do: JR.static_put(__MODULE__, :RETURN_TWEEN, value)
def jstatic_orientationSource(), do: JR.static_get(__MODULE__, :orientationSource, fn -> nil end)
  def jstatic_set_orientationSource(value), do: JR.static_put(__MODULE__, :orientationSource, value)
def jstatic_NO_PHYSICS_POINTER(), do: JR.static_get(__MODULE__, :NO_PHYSICS_POINTER, fn -> 0 end)
  def jstatic_set_NO_PHYSICS_POINTER(value), do: JR.static_put(__MODULE__, :NO_PHYSICS_POINTER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :orientationSource, fn -> jstatic_set_orientationSource(OrientationSource.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_PHYSICS_POINTER, fn -> jstatic_set_NO_PHYSICS_POINTER(J.Integer.jstatic_MIN_VALUE()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :dialogue, nil)
    JR.put(this, :layerManager, nil)
    JR.put(this, :variables, nil)
    JR.put(this, :quests, nil)
    JR.put(this, :layerTimeScale, nil)
    JR.put(this, :cameraZooms, nil)
    JR.put(this, :dungeonLayers, nil)
    JR.put(this, :cameraAngles, nil)
    JR.put(this, :cameraX, nil)
    JR.put(this, :cameraY, nil)
    JR.put(this, :originalColors, nil)
    JR.put(this, :effects, nil)
    JR.put(this, :storage, nil)
    JR.put(this, :down, nil)
    JR.put(this, :pressed, nil)
    JR.put(this, :released, nil)
    JR.put(this, :releasedControllers, nil)
    JR.put(this, :voiceRecognition, nil)
    JR.put(this, :controllerPresses, nil)
    JR.put(this, :controllerReleases, nil)
    JR.put(this, :heldButtons, nil)
    JR.put(this, :controllerDown, nil)
    JR.put(this, :sceneStarted, false)
    JR.put(this, :fades, nil)
    JR.put(this, :responses, nil)
    JR.put(this, :heldEvents, nil)
    JR.put(this, :opened, false)
    JR.put(this, :resumed, false)
    JR.put(this, :touchStarted, false)
    JR.put(this, :attracted, nil)
    JR.put(this, :curves, nil)
    JR.put(this, :swipe, nil)
    JR.put(this, :objectSwipe, nil)
    JR.put(this, :touchStarts, nil)
    JR.put(this, :touchEnds, nil)
    JR.put(this, :layerListMap, nil)
    JR.put(this, :touchPoints, nil)
    JR.put(this, :structureStrings, nil)
    JR.put(this, :clickedObject, nil)
    JR.put(this, :pressedPoints, nil)
    JR.put(this, :clickStarts, nil)
    JR.put(this, :clickEnds, nil)
    JR.put(this, :layersVisible, nil)
    JR.put(this, :disabledBehaviors, nil)
    JR.put(this, :bombCandidates, nil)
    JR.put(this, :stacks, nil)
    JR.put(this, :flipNames, nil)
    JR.put(this, :spritePoints, nil)
    JR.put(this, :reflections, nil)
    JR.put(this, :pressedButton, 0)
    JR.put(this, :pressNumber, 0)
    JR.put(this, :randomIndex, 0)
    JR.put(this, :selectorStart, 0)
    JR.put(this, :switches, nil)
    JR.put(this, :previousSwitches, nil)
    JR.put(this, :selectedTool, nil)
    JR.put(this, :shadows, nil)
    JR.put(this, :panelControls, nil)
    JR.put(this, :eventForces, nil)
    JR.put(this, :joystickPads, nil)
    JR.put(this, :stickAngles, nil)
    JR.put(this, :touchSticks, nil)
    JR.put(this, :idlePoint, nil)
    JR.put(this, :dialogs, nil)
    JR.put(this, :titleClicks, nil)
    JR.put(this, :orbits, nil)
    JR.put(this, :sceneFractions, nil)
    JR.put(this, :eventNumbers, nil)
    JR.put(this, :groupCamera, false)
    JR.put(this, :drags, nil)
    JR.put(this, :dropped, nil)
    JR.put(this, :dragOrigins, nil)
    JR.put(this, :dragReturns, nil)
    JR.put(this, :cancelledDrags, nil)
    JR.put(this, :spawners, nil)
    JR.put(this, :linkMotion, nil)
    JR.put(this, :sliderValues, nil)
    JR.put(this, :sliderMaximum, nil)
    JR.put(this, :viewControls, nil)
    JR.put(this, :controlPointers, nil)
    JR.put(this, :sampledX, 0)
    JR.put(this, :sampledY, 0)
    JR.put(this, :sampledColor, 0)
    JR.put(this, :sampled, false)
    JR.put(this, :strokeLayers, nil)
    JR.put(this, :strokeBackground, 0)
    JR.put(this, :displayImageUnavailable, false)
    JR.put(this, :noise, nil)
    JR.put(this, :fieldPaths, nil)
    JR.put(this, :noiseFrequencies, nil)
    JR.put(this, :noiseOctaves, nil)
    JR.put(this, :noisePersistence, nil)
    JR.put(this, :noiseLacunarity, nil)
    JR.put(this, :rayX, 0.0)
    JR.put(this, :rayY, 0.0)
    JR.put(this, :rayZ, 0.0)
    JR.put(this, :rayDX, 0.0)
    JR.put(this, :rayDY, 0.0)
    JR.put(this, :rayDZ, 0.0)
    JR.put(this, :intersectionX, 0.0)
    JR.put(this, :intersectionY, 0.0)
    JR.put(this, :hasViewRay, false)
    JR.put(this, :cameraPitch, 0.0)
    JR.put(this, :cameraYaw, 0.0)
    JR.put(this, :relativePointer, nil)
    JR.put(this, :timeScale, 0.0)
    JR.put(this, :dialogueDelta, 0.0)
    JR.put(this, :orientationListening, false)
    JR.put(this, :orientationAvailable, false)
    JR.put(this, :orientationFromDevice, false)
    JR.put(this, :alpha, 0.0)
    JR.put(this, :beta, 0.0)
    JR.put(this, :gamma, 0.0)
    JR.put(this, :saves, nil)
    JR.put(this, :flock, nil)
    JR.put(this, :vibration, nil)
    JR.put(this, :sceneMillis, 0)
    JR.put(this, :objectTimers, nil)
    JR.put(this, :tweens, nil)
    JR.put(this, :cursorSampleFrame, 0)
    JR.put(this, :lastCursorMotion, 0)
    JR.put(this, :cursorX, 0)
    JR.put(this, :cursorY, 0)
    JR.put(this, :movedCursor, false)
    JR.put(this, :deferred, nil)
    JR.put(this, :timerStarts, nil)
    JR.put(this, :pausedTimers, nil)
    JR.put(this, :sceneRemainder, 0.0)
    JR.put(this, :layerRemainders, nil)
    JR.put(this, :layerDeltas, nil)
    JR.put(this, :frameTimes, nil)
    JR.put(this, :framesPerSecond, 0.0)
    JR.put(this, :frameIndex, 0)
    JR.put(this, :generation, 0)
    JR.put(this, :lights, nil)
    JR.put(this, :topDown, nil)
    JR.put(this, :roomCamera, nil)
    JR.put(this, :unitSelection, nil)
    JR.put(this, :sliderNumbers, nil)
    JR.put(this, :paths, nil)
    JR.put(this, :navigation, nil)
    JR.put(this, :flashes, nil)
    JR.put(this, :platforms, nil)
    JR.put(this, :hedgehog, nil)
    JR.put(this, :worlds, nil)
    JR.put(this, :jointConnectors, nil)
    JR.put(this, :externalX, 0)
    JR.put(this, :externalY, 0)
    JR.put(this, :worldImages, nil)
    JR.put(this, :followedViews, nil)
    JR.put(this, :followLimits, nil)
    JR.put(this, :lastPressedCode, 0)
    JR.put(this, :keySeen, false)
    JR.put(this, :polledLetters, 0)
    JR.put(this, :controllerNames, nil)
    JR.put(this, :controllerButtons, nil)
    JR.put(this, :lastButtonIds, nil)
    JR.put(this, :stickPositions, nil)
    JR.put(this, :pollsSpace, false)
    JR.put(this, :pollsControl, false)
    JR.put(this, :releasedGroups, nil)
    JR.put(this, :linkedPresses, nil)
    JR.put(this, :nearestByNode, nil)
    JR.put(this, :instanceRandom, nil)
    JR.put(this, :instancePicks, nil)
    JR.put(this, :oscillations, nil)
    JR.put(this, :attachments, nil)
    JR.put(this, :depthOffsets, nil)
    JR.put(this, :creationDepths, nil)
    JR.put(this, :initialDepthPending, false)
    JR.put(this, :initialDepthChecked, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :dialogue, GDDialogueTree.jnew())
        JR.rput(this, :layerManager, AllBinaryGameLayerManager.jm_getNullInstance())
        JR.rput(this, :variables, GDInstructionVariables.jnew())
        JR.rput(this, :quests, GDQuestUI.jnew())
        JR.rput(this, :layerTimeScale, J.HashMap.jnew())
        JR.rput(this, :cameraZooms, J.HashMap.jnew())
        JR.rput(this, :dungeonLayers, J.HashSet.jnew())
        JR.rput(this, :cameraAngles, J.HashMap.jnew())
        JR.rput(this, :cameraX, J.HashMap.jnew())
        JR.rput(this, :cameraY, J.HashMap.jnew())
        JR.rput(this, :originalColors, WeakHashMap.jnew())
        JR.rput(this, :effects, WeakHashMap.jnew())
        JR.rput(this, :storage, J.HashMap.jnew())
        JR.rput(this, :down, J.HashSet.jnew())
        JR.rput(this, :pressed, J.HashSet.jnew())
        JR.rput(this, :released, J.HashSet.jnew())
        JR.rput(this, :releasedControllers, J.HashSet.jnew())
        JR.rput(this, :voiceRecognition, GDVoiceRecognition.jnew())
        JR.rput(this, :controllerPresses, J.HashMap.jnew())
        JR.rput(this, :controllerReleases, J.HashMap.jnew())
        JR.rput(this, :heldButtons, J.HashMap.jnew())
        JR.rput(this, :controllerDown, J.HashMap.jnew())
        
        JR.rput(this, :fades, J.ArrayList.jnew())
        JR.rput(this, :responses, ConcurrentLinkedQueue.jnew())
        JR.rput(this, :heldEvents, J.HashSet.jnew())
        
        
        
        JR.rput(this, :attracted, WeakHashMap.jnew())
        JR.rput(this, :curves, GDCurvePath.jnew())
        JR.rput(this, :swipe, Swipe.jnew())
        JR.rput(this, :objectSwipe, Swipe.jnew())
        JR.rput(this, :touchStarts, J.ArrayList.jnew())
        JR.rput(this, :touchEnds, J.HashSet.jnew())
        JR.rput(this, :layerListMap, J.HashMap.jnew())
        JR.rput(this, :touchPoints, J.HashMap.jnew())
        JR.rput(this, :structureStrings, J.HashMap.jnew())
        JR.rput(this, :clickedObject, "")
        JR.rput(this, :pressedPoints, J.HashMap.jnew())
        JR.rput(this, :clickStarts, J.ArrayList.jnew())
        JR.rput(this, :clickEnds, J.ArrayList.jnew())
        JR.rput(this, :layersVisible, J.HashMap.jnew())
        JR.rput(this, :disabledBehaviors, WeakHashMap.jnew())
        JR.rput(this, :bombCandidates, J.ArrayList.jnew())
        JR.rput(this, :stacks, WeakHashMap.jnew())
        JR.rput(this, :flipNames, WeakHashMap.jnew())
        JR.rput(this, :spritePoints, J.HashMap.jnew())
        JR.rput(this, :reflections, WeakHashMap.jnew())
        JR.put(this, :pressedButton, 1)
        
        
        JR.put(this, :selectorStart, -1)
        JR.rput(this, :switches, WeakHashMap.jnew())
        JR.rput(this, :previousSwitches, WeakHashMap.jnew())
        JR.rput(this, :selectedTool, "None")
        JR.rput(this, :shadows, J.HashMap.jnew())
        JR.rput(this, :panelControls, GDPanelControls.jnew())
        JR.rput(this, :eventForces, GDEventForces.jnew())
        JR.rput(this, :joystickPads, J.HashMap.jnew())
        JR.rput(this, :stickAngles, J.HashMap.jnew())
        JR.rput(this, :touchSticks, J.HashMap.jnew())
        JR.rput(this, :idlePoint, GPoint.jnew(0, 0, 0))
        JR.rput(this, :dialogs, Values.jnew())
        JR.rput(this, :titleClicks, J.HashMap.jnew())
        JR.rput(this, :orbits, WeakHashMap.jnew())
        JR.rput(this, :sceneFractions, J.HashMap.jnew())
        JR.rput(this, :eventNumbers, J.HashMap.jnew())
        
        JR.rput(this, :drags, J.HashMap.jnew())
        JR.rput(this, :dropped, J.HashSet.jnew())
        JR.rput(this, :dragOrigins, WeakHashMap.jnew())
        JR.rput(this, :dragReturns, J.HashMap.jnew())
        JR.rput(this, :cancelledDrags, J.HashSet.jnew())
        JR.rput(this, :spawners, WeakHashMap.jnew())
        JR.rput(this, :linkMotion, WeakHashMap.jnew())
        JR.rput(this, :sliderValues, WeakHashMap.jnew())
        JR.rput(this, :sliderMaximum, WeakHashMap.jnew())
        JR.rput(this, :viewControls, J.ArrayList.jnew())
        JR.rput(this, :controlPointers, J.HashMap.jnew())
        
        
        
        
        JR.rput(this, :strokeLayers, J.ArrayList.jnew())
        
        
        JR.rput(this, :noise, GDNoise2D.jnew())
        JR.rput(this, :fieldPaths, WeakHashMap.jnew())
        JR.rput(this, :noiseFrequencies, J.HashMap.jnew())
        JR.rput(this, :noiseOctaves, J.HashMap.jnew())
        JR.rput(this, :noisePersistence, J.HashMap.jnew())
        JR.rput(this, :noiseLacunarity, J.HashMap.jnew())
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :relativePointer, GDRelativePointer.jnew())
        JR.put(this, :timeScale, 1.0)
        
        
        
        
        
        
        
        JR.rput(this, :saves, GDSceneSave.jnew())
        JR.rput(this, :flock, GDFlock.jnew())
        JR.rput(this, :vibration, GDDeviceVibration.jnew())
        
        JR.rput(this, :objectTimers, WeakHashMap.jnew())
        JR.rput(this, :tweens, GDPositionTweens.jnew())
        JR.put(this, :cursorSampleFrame, -1)
        
        
        
        
        JR.rput(this, :deferred, J.ArrayList.jnew())
        JR.rput(this, :timerStarts, J.HashMap.jnew())
        JR.rput(this, :pausedTimers, J.HashMap.jnew())
        
        JR.rput(this, :layerRemainders, J.HashMap.jnew())
        JR.rput(this, :layerDeltas, J.HashMap.jnew())
        JR.rput(this, :frameTimes, ArrayDeque.jnew())
        
        
        
        JR.rput(this, :lights, GDLightMap.jnew())
        JR.rput(this, :topDown, GDTopDownMotion.jnew())
        JR.rput(this, :roomCamera, GDRoomCamera.jnew())
        JR.rput(this, :unitSelection, GDRtsSelection.jnew())
        JR.rput(this, :sliderNumbers, J.HashMap.jnew())
        JR.rput(this, :paths, GDPathMotion.jnew())
        JR.rput(this, :navigation, GDPathMotion.jnew())
        JR.rput(this, :flashes, WeakHashMap.jnew())
        JR.rput(this, :platforms, GDPlatformMotion.jnew())
        JR.rput(this, :hedgehog, GDHedgehogMotion.jnew())
        JR.rput(this, :worlds, J.ArrayList.jnew(1))
        JR.rput(this, :jointConnectors, WeakHashMap.jnew())
        
        
        JR.rput(this, :worldImages, J.HashMap.jnew())
        JR.rput(this, :followedViews, J.HashMap.jnew())
        JR.rput(this, :followLimits, J.HashMap.jnew())
        
        
        
        JR.rput(this, :controllerNames, J.HashMap.jnew())
        JR.rput(this, :controllerButtons, J.HashMap.jnew())
        JR.rput(this, :lastButtonIds, J.HashMap.jnew())
        JR.rput(this, :stickPositions, J.HashMap.jnew())
        
        
        JR.rput(this, :releasedGroups, J.HashMap.jnew())
        JR.rput(this, :linkedPresses, ArrayDeque.jnew())
        JR.rput(this, :nearestByNode, J.HashMap.jnew())
        JR.rput(this, :instanceRandom, J.Random.jnew())
        JR.rput(this, :instancePicks, J.HashMap.jnew())
        JR.rput(this, :oscillations, WeakHashMap.jnew())
        JR.rput(this, :attachments, WeakHashMap.jnew())
        JR.rput(this, :depthOffsets, J.HashMap.jnew())
        JR.rput(this, :creationDepths, J.HashMap.jnew())
        
        
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_cameraZoom(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    JR.call(JR.get(this, :cameraZooms), :jm_getOrDefault, [p_layer, 1.0])
  end


  def jm_setCameraZoom(this, p_layer, p_zoom) when (is_binary(p_layer) or is_nil(p_layer)) and is_number(p_zoom) do
    p_zoom = p_zoom * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_zoom > 0.0) && J.Double.jm_isFinite(p_zoom)) do
            JR.call(JR.get(this, :cameraZooms), :jm_put, [p_layer, p_zoom])
            if JR.call(JR.get(this, :dungeonLayers), :jm_contains, [p_layer]) do
                __MODULE__.jm_projectView(this, p_layer, __MODULE__.jm_cameraLeft(this, p_layer), __MODULE__.jm_cameraTop(this, p_layer))
            end
        end
    end)
  end


  def jm_copyCameraAngle(this, p_source, p_destination) when (is_binary(p_source) or is_nil(p_source)) and (is_binary(p_destination) or is_nil(p_destination)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :cameraAngles), :jm_put, [p_destination, JR.call(JR.get(this, :cameraAngles), :jm_getOrDefault, [p_source, 0.0])])
    end)
  end


  def jm_cameraLeft(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    JR.call(JR.get(this, :cameraX), :jm_getOrDefault, [p_layer, 0])
  end


  def jm_cameraTop(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    JR.call(JR.get(this, :cameraY), :jm_getOrDefault, [p_layer, 0])
  end


  def jm_installVoiceRecognition(this, p_service) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :voiceRecognition, p_service)
    end)
  end


  def jm_firstMatch(this, p_event, p_active) when is_integer(p_event) and is_boolean(p_active) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_active do
            throw({:jreturn, JR.call(JR.get(this, :heldEvents), :jm_add, [p_event])})
        end
        JR.call(JR.get(this, :heldEvents), :jm_remove, [p_event])
        throw({:jreturn, false})
    end)
  end


  def jm_booleanArgument(this, p_values, p_numbers, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((p_values != nil) && (p_index < JR.alength(p_values))) && (JR.aget(p_values, p_index) != nil)) do
            l_value = JR.call(JR.aget(p_values, p_index), :jm_toString, [])
            throw({:jreturn, (((l_value == "true") || ("1" == l_value)) || JR.call("yes", :jm_equalsIgnoreCase, [l_value]))})
        end
        throw({:jreturn, (((p_numbers != nil) && (p_index < JR.alength(p_numbers))) && (JR.aget(p_numbers, p_index) != 0))})
    end)
  end


  def jm_swipePoint(this, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    _ = this
    JR.int32(JR.d2i(JR.call(JR.get(this, :objectSwipe), :jm_measure, [p_expression])))
  end


  def jm_layerVisible(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    JR.call(JR.get(this, :layersVisible), :jm_getOrDefault, [p_name, true])
  end


  def jm_setLayerVisible(this, p_name, p_visible) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_visible) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :layersVisible), :jm_put, [p_name, p_visible])
    end)
  end


  def jm_initiallyHidden(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :layersVisible), :jm_putIfAbsent, [p_name, false])
    end)
  end


  def jm_inside(this, p_layer, p_point) do
    _ = this
    __MODULE__.jm_inside(this, p_layer, __MODULE__.jm_groupCoordinate(this, p_layer, JR.call(p_point, :jm_getX, []), true), __MODULE__.jm_groupCoordinate(this, p_layer, JR.call(p_point, :jm_getY, []), false))
  end


  def jm_inside(this, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_layerVisible(this, JR.get(JR.get(p_layer, :gdObject), :gdLayerName)) do
            throw({:jreturn, false})
        end
        if JR.call(p_layer, :jm_hasPathOrigin, []) do
            throw({:jreturn, JR.call(p_layer, :jm_pathContains, [p_x, p_y])})
        end
        throw({:jreturn, JR.call(RectangleCollisionUtil.jm_getInstance(), :jm_isInside, [JR.call(p_layer, :jm_getXP, []), JR.call(p_layer, :jm_hitTop, []), JR.call(p_layer, :jm_getX2, []), JR.call(p_layer, :jm_hitBottom, []), JR.call(p_layer, :jm_sliderCoordinate, [p_x, p_y, true]), JR.call(p_layer, :jm_sliderCoordinate, [p_x, p_y, false])])})
    end)
  end


  def jm_enableBehavior(this, p_layer, p_behavior, p_enabled) when (is_binary(p_behavior) or is_nil(p_behavior)) and is_boolean(p_enabled) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_enabled do
            if JR.call(JR.get(this, :disabledBehaviors), :jm_containsKey, [p_layer]) do
                JR.call(JR.call(JR.get(this, :disabledBehaviors), :jm_get, [p_layer]), :jm_remove, [p_behavior])
            end
        else
            if !JR.call(JR.get(this, :disabledBehaviors), :jm_containsKey, [p_layer]) do
                JR.call(JR.get(this, :disabledBehaviors), :jm_put, [p_layer, J.HashSet.jnew()])
            end
            JR.call(JR.call(JR.get(this, :disabledBehaviors), :jm_get, [p_layer]), :jm_add, [p_behavior])
        end
    end)
  end


  def jm_initializeBombPlayer(this, p_layer, p_behavior, p_id, p_capacity, p_range, p_bombKey) when (is_binary(p_behavior) or is_nil(p_behavior)) and is_number(p_id) and is_number(p_capacity) and is_number(p_range) and (is_binary(p_bombKey) or is_nil(p_bombKey)) do
    p_id = p_id * 1.0
    p_capacity = p_capacity * 1.0
    p_range = p_range * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_prefix = "__behavior." <> JR.str(p_behavior) <> "."
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), JR.str(l_prefix) <> "Id", p_id])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), JR.str(l_prefix) <> "InitialBombCapacity", p_capacity])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), JR.str(l_prefix) <> "InitialBombRange", p_range])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), JR.str(l_prefix) <> "BombCapacity", p_capacity])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), JR.str(l_prefix) <> "BombRange", p_range])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), JR.str(l_prefix) <> "IsDead", false])
        if !(p_bombKey == "") do
            JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), "Keys.Bomb", p_bombKey])
        end
    end)
  end


  def jm_enabled(this, p_layer, p_behavior) when (is_binary(p_behavior) or is_nil(p_behavior)) do
    _ = this
    (!JR.call(JR.get(this, :disabledBehaviors), :jm_containsKey, [p_layer]) || !JR.call(JR.call(JR.get(this, :disabledBehaviors), :jm_get, [p_layer]), :jm_contains, [p_behavior]))
  end


  def jm_stack(this, p_owner) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :stacks), :jm_containsKey, [p_owner]) do
            JR.call(JR.get(this, :stacks), :jm_put, [p_owner, J.ArrayList.jnew()])
        end
        l_stack = JR.call(JR.get(this, :stacks), :jm_get, [p_owner])
        (jloop_n92328 = fn jloop_n92328, l_i ->
          if (l_i >= 0) do
            if JR.call(JR.call(l_stack, :jm_get, [l_i]), :jm_isDestroyed, []) do
                JR.call(l_stack, :jm_remove, [l_i])
            end
            jloop_n92328.(jloop_n92328, JR.int32(l_i - 1))
          end
        end
        jloop_n92328.(jloop_n92328, JR.int32(JR.call(l_stack, :jm_size, []) - 1)))
        throw({:jreturn, l_stack})
    end)
  end


  def jm_configureFlip(this, p_layer, p_front, p_back) when (is_binary(p_front) or is_nil(p_front)) and (is_binary(p_back) or is_nil(p_back)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :flipNames), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :flipNames), :jm_put, [p_layer, JR.afrom([p_front, p_back])])
        end
    end)
  end


  def jm_flipped(this, p_layer) do
    _ = this
    (JR.call(JR.get(this, :flipNames), :jm_containsKey, [p_layer]) && JR.call(JR.aget(JR.call(JR.get(this, :flipNames), :jm_get, [p_layer]), 1), :jm_equals, [JR.call(JR.get(p_layer, :gdObject), :jm_getAnimationFromIndex, [JR.get(JR.get(p_layer, :gdObject), :animation)])]))
  end


  def jm_flip(this, p_layer, p_back) when is_boolean(p_back) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :flipNames), :jm_containsKey, [p_layer]) do
            l_name = JR.aget(JR.call(JR.get(this, :flipNames), :jm_get, [p_layer]), (if p_back, do: 1, else: 0))
            if JR.call(JR.get(p_layer, :gdObject), :jm_setAnimation, [JR.call(JR.get(p_layer, :gdObject), :jm_getAnimation, [l_name])]) do
                JR.call(p_layer, :jm_resetAnimation, [])
            end
        end
    end)
  end


  def jm_needsSpritePoints(this) do
    _ = this
    JR.call(JR.get(this, :spritePoints), :jm_isEmpty, [])
  end


  def jm_registerPoint(this, p_name, p_animation, p_point, p_x, p_y) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_animation) and (is_binary(p_point) or is_nil(p_point)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_registerPoint(this, p_name, p_animation, p_point, p_x, p_y, 0, 0)
    end)
  end


  def jm_registerPoint(this, p_name, p_animation, p_point, p_x, p_y, p_originX, p_originY) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_animation) and (is_binary(p_point) or is_nil(p_point)) and is_integer(p_x) and is_integer(p_y) and is_integer(p_originX) and is_integer(p_originY) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :spritePoints), :jm_put, [JR.str(p_name) <> "/" <> JR.str(p_animation) <> "/" <> JR.str(p_point), JR.afrom([p_x, p_y, p_originX, p_originY])])
    end)
  end


  def jm_hasOffsetOrigin(this, p_anyType, p_point) when (is_binary(p_point) or is_nil(p_point)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xy = JR.call(JR.get(this, :spritePoints), :jm_get, [JR.str(JR.get(p_anyType, :name)) <> "/" <> JR.str(JR.get(p_anyType, :animation)) <> "/" <> JR.str(p_point)])
        throw({:jreturn, ((l_xy != nil) && (((JR.aget(l_xy, 2) != 0) || (JR.aget(l_xy, 3) != 0))))})
    end)
  end


  def jm_spriteWorldPoint(this, p_anyType, p_point, p_horizontal) when (is_binary(p_point) or is_nil(p_point)) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_xy = JR.call(JR.get(this, :spritePoints), :jm_get, [JR.str(JR.get(p_anyType, :name)) <> "/" <> JR.str(JR.get(p_anyType, :animation)) <> "/" <> JR.str(p_point)])
        l_base = (if p_horizontal, do: JR.call(p_anyType, :jm_X, []), else: JR.call(p_anyType, :jm_Y, []))
        if (l_xy == nil) do
            throw({:jreturn, l_base})
        end
        l_x = ((JR.i2f((JR.int32(JR.aget(l_xy, 0) - JR.aget(l_xy, 2)))) * JR.get(p_anyType, :scaleX)) * 1.0)
        l_y = ((JR.i2f((JR.int32(JR.aget(l_xy, 1) - JR.aget(l_xy, 3)))) * JR.get(p_anyType, :scaleY)) * 1.0)
        l_angle = ((JR.call(p_anyType, :jm_Angle, [])) * (:math.pi() / 180.0))
        l_offset = (if p_horizontal, do: ((l_x * :math.cos(l_angle)) - (l_y * :math.sin(l_angle))), else: ((l_x * :math.sin(l_angle)) + (l_y * :math.cos(l_angle))))
        throw({:jreturn, JR.int32(l_base + JR.int32(JR.jround(l_offset)))})
    end)
  end


  def jm_pointOffset(this, p_layer, p_point, p_axis, p_fallback) when (is_binary(p_point) or is_nil(p_point)) and is_integer(p_axis) and is_integer(p_fallback) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :spritePoints), :jm_isEmpty, []) do
            throw({:jreturn, p_fallback})
        end
        l_key = JR.str(JR.get(JR.get(p_layer, :gdObject), :name)) <> "/" <> JR.str(JR.get(JR.get(p_layer, :gdObject), :animation)) <> "/" <> JR.str(p_point)
        throw({:jreturn, (if JR.call(JR.get(this, :spritePoints), :jm_containsKey, [l_key]), do: JR.aget(JR.call(JR.get(this, :spritePoints), :jm_get, [l_key]), p_axis), else: p_fallback)})
    end)
  end


  def jm_pointerDown(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_code = (if JR.call("Right", :jm_equalsIgnoreCase, [p_name]), do: 3, else: (if JR.call("Middle", :jm_equalsIgnoreCase, [p_name]), do: 2, else: 1))
        throw({:jreturn, (__MODULE__.jm_pointerDown(this) && (JR.get(this, :pressedButton) == l_code))})
    end)
  end


  def jm_pressNumber(this) do
    _ = this
    JR.get(this, :pressNumber)
  end


  def jm_touchBeganOnSide(this, p_left, p_width) when is_boolean(p_left) and is_integer(p_width) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :touchStarts), fn jitem -> JR.lset(f, :id, jitem) end, fn ->
            if (JR.call(JR.get(this, :pressedPoints), :jm_containsKey, [JR.lget(f, :id)]) && (((JR.call(JR.call(JR.get(this, :pressedPoints), :jm_get, [JR.lget(f, :id)]), :jm_getX, []) < div(p_width, 2))) == p_left)) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_pointerDown(this) do
    _ = this
    !JR.call(JR.get(this, :pressedPoints), :jm_isEmpty, [])
  end


  def jm_randomIndex(this) do
    _ = this
    JR.get(this, :randomIndex)
  end


  def jm_chooseRandom(this, p_layers, p_visibility) when is_integer(p_visibility) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :count, 0)
        JR.put(this, :randomIndex, 0)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.call(p_layers, :jm_size, [])) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_layer = JR.call(p_layers, :jm_get, [JR.lget(f, :index)])
            if (JR.call(l_layer, :jm_isDestroyed, []) || (((p_visibility != 0) && (((p_visibility > 0)) != JR.call(l_layer, :jm_isVisible, []))))) do
                throw(:jcontinue)
            end
            JR.lpostinc(f, :count, 1, :int32)
            if (((1.0 - :rand.uniform()) * (JR.lget(f, :count) * 1.0)) < 1.0) do
                JR.put(this, :randomIndex, JR.lget(f, :index))
            end
        end)
        throw({:jreturn, (JR.lget(f, :count) > 0)})
    end)
  end


  def jm_pressedCenter(this, p_objects, p_horizontal, p_fallback) when is_boolean(p_horizontal) and is_integer(p_fallback) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n96642 = fn jloop_n96642, l_index ->
          if (l_index < JR.call(p_objects, :jm_size, [])) do
            l_layer = JR.call(p_objects, :jm_get, [l_index])
            if __MODULE__.jm_pressing(this, l_layer) do
                throw({:jreturn, (if p_horizontal, do: JR.call(JR.get(l_layer, :gdObject), :jm_CenterX, []), else: JR.call(JR.get(l_layer, :gdObject), :jm_CenterY, []))})
            end
            jloop_n96642.(jloop_n96642, JR.int32(l_index + 1))
          end
        end
        jloop_n96642.(jloop_n96642, 0))
        throw({:jreturn, p_fallback})
    end)
  end


  def jm_startingSelectors(this) do
    _ = this
    ((JR.get(this, :selectorStart) >= 0) && (JR.get(this, :selectorStart) == JR.get(this, :frameIndex)))
  end


  def jm_updateSelector(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :selectorStart) < 0) do
            JR.put(this, :selectorStart, JR.get(this, :frameIndex))
        end
        JR.put(JR.get(p_layer, :selector), :chosen, 0)
        (jloop_n97215 = fn jloop_n97215, l_index ->
          if (l_index < JR.call(JR.get(this, :clickEnds), :jm_size, [])) do
            l_point = JR.call(JR.get(this, :clickEnds), :jm_get, [l_index])
            if (__MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :clickStarts), :jm_get, [l_index])) && __MODULE__.jm_inside(this, p_layer, l_point)) do
                JR.call(JR.get(p_layer, :selector), :jm_click, [(JR.call(l_point, :jm_getX, []) - JR.call(p_layer, :jm_getXP, [])), (JR.call(l_point, :jm_getY, []) - JR.call(p_layer, :jm_getYP, []))])
            end
            jloop_n97215.(jloop_n97215, JR.int32(l_index + 1))
          end
        end
        jloop_n97215.(jloop_n97215, 0))
    end)
  end


  def jm_pressingAny(this, p_objects) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n97619 = fn jloop_n97619, l_i ->
          if (l_i < JR.call(p_objects, :jm_size, [])) do
            if __MODULE__.jm_pressing(this, JR.call(p_objects, :jm_get, [l_i])) do
                throw({:jreturn, true})
            end
            jloop_n97619.(jloop_n97619, JR.int32(l_i + 1))
          end
        end
        jloop_n97619.(jloop_n97619, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_hasPointerInput(this) do
    _ = this
    (!JR.call(JR.get(this, :pressedPoints), :jm_isEmpty, []) || !JR.call(JR.get(this, :clickEnds), :jm_isEmpty, []))
  end


  def jm_updateSwitch(this, p_layer, p_initial) when is_boolean(p_initial) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_value = JR.call(JR.get(this, :switches), :jm_getOrDefault, [p_layer, p_initial])
        JR.call(JR.get(this, :previousSwitches), :jm_put, [p_layer, l_value])
        if !JR.call(JR.get(this, :switches), :jm_containsKey, [p_layer]) do
            __MODULE__.jm_setSwitch(this, p_layer, l_value)
        end
        if __MODULE__.jm_clicked(this, p_layer) do
            __MODULE__.jm_setSwitch(this, p_layer, !l_value)
        end
    end)
  end


  def jm_setSwitch(this, p_layer, p_checked) when is_boolean(p_checked) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :switches), :jm_put, [p_layer, p_checked])
        if JR.call(JR.get(p_layer, :gdObject), :jm_setAnimation, [JR.call(JR.get(p_layer, :gdObject), :jm_getAnimationFromIndex, [(if p_checked, do: 1, else: 0)])]) do
            JR.call(p_layer, :jm_resetAnimation, [])
        end
    end)
  end


  def jm_checked(this, p_layer) do
    _ = this
    JR.call(JR.get(this, :switches), :jm_getOrDefault, [p_layer, false])
  end


  def jm_justSwitched(this, p_layer, p_value) when is_boolean(p_value) do
    _ = this
    ((__MODULE__.jm_checked(this, p_layer) == p_value) && (JR.call(JR.get(this, :previousSwitches), :jm_getOrDefault, [p_layer, false]) != p_value))
  end


  def jm_registerTouchStick(this, p_player, p_identifier, p_layers) when is_integer(p_player) and (is_binary(p_identifier) or is_nil(p_identifier)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :touchSticks), :jm_put, [JR.str(p_player) <> ":" <> JR.str(p_identifier), p_layers])
    end)
  end


  def jm_touchStick(this, p_player, p_identifier, p_angle) when is_integer(p_player) and (is_binary(p_identifier) or is_nil(p_identifier)) and is_boolean(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layers = JR.call(JR.get(this, :touchSticks), :jm_get, [JR.str(p_player) <> ":" <> JR.str(p_identifier)])
        if ((l_layers == nil) || (JR.call(l_layers, :jm_size, []) == 0)) do
            throw({:jreturn, 0.0})
        end
        (jloop_n99551 = fn jloop_n99551, l_index ->
          if (l_index < JR.call(l_layers, :jm_size, [])) do
            l_layer = JR.call(l_layers, :jm_get, [l_index])
            if (__MODULE__.jm_stickPosition(this, l_layer) != JR.get(this, :idlePoint)) do
                throw({:jreturn, __MODULE__.jm_joystick(this, l_layer, p_angle)})
            end
            jloop_n99551.(jloop_n99551, JR.int32(l_index + 1))
          end
        end
        jloop_n99551.(jloop_n99551, 0))
        throw({:jreturn, (if p_angle, do: __MODULE__.jm_joystick(this, JR.call(l_layers, :jm_get, [0]), true), else: (0 * 1.0))})
    end)
  end


  def jm_stickPosition(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.call(JR.get(this, :pressedPoints), :jm_keySet, []), fn jitem -> JR.lset(f, :id, jitem) end, fn ->
            if (__MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :pressedPoints), :jm_get, [JR.lget(f, :id)])) && JR.call(JR.get(this, :touchPoints), :jm_containsKey, [JR.lget(f, :id)])) do
                throw({:jreturn, JR.call(JR.get(this, :touchPoints), :jm_get, [JR.lget(f, :id)])})
            end
        end)
        throw({:jreturn, JR.get(this, :idlePoint)})
    end)
  end


  def jm_joystick(this, p_layer, p_angle) when is_boolean(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_point = __MODULE__.jm_stickPosition(this, p_layer)
        if (l_point == JR.get(this, :idlePoint)) do
            throw({:jreturn, (if p_angle, do: JR.call(JR.get(this, :stickAngles), :jm_getOrDefault, [p_layer, 0.0]), else: 0)})
        end
        l_x = (JR.call(l_point, :jm_getX, []) - JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, []))
        l_y = (JR.call(l_point, :jm_getY, []) - JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, []))
        l_radius = max(1, (min(JR.get(JR.get(p_layer, :gdObject), :width), JR.get(JR.get(p_layer, :gdObject), :height)) * 0.5))
        if ((l_x != 0.0) || (l_y != 0.0)) do
            JR.call(JR.get(this, :stickAngles), :jm_put, [p_layer, ((:math.atan2(l_y, l_x)) * (180.0 / :math.pi()))])
        end
        throw({:jreturn, (if p_angle, do: JR.call(JR.get(this, :stickAngles), :jm_getOrDefault, [p_layer, 0.0]), else: min(1, JR.fdiv(JR.hypot(l_x, l_y), l_radius)))})
    end)
  end


  def jm_activateJoystick(this, p_layer, p_pad) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :joystickPads), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :joystickPads), :jm_put, [p_layer, JR.call(p_pad, :jm_create, [this, JR.call(p_layer, :jm_getXP, []), JR.call(p_layer, :jm_getYP, []), JR.get(JR.get(p_layer, :gdObject), :gdLayerName)])])
        end
        l_handle = JR.call(JR.get(this, :joystickPads), :jm_get, [p_layer])
        l_radians = ((__MODULE__.jm_joystick(this, p_layer, true)) * (:math.pi() / 180.0))
        l_distance = ((__MODULE__.jm_joystick(this, p_layer, false) * min(JR.get(JR.get(p_layer, :gdObject), :width), JR.get(JR.get(p_layer, :gdObject), :height))) * 0.5)
        l_x = JR.add((JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, []) - JR.divide(JR.get(JR.get(l_handle, :gdObject), :width), 2)), JR.int32(JR.jround((l_distance * :math.cos(l_radians)))))
        l_y = JR.add((JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, []) - JR.divide(JR.get(JR.get(l_handle, :gdObject), :height), 2)), JR.int32(JR.jround((l_distance * :math.sin(l_radians)))))
        JR.call(l_handle, :jm_setPosition, [l_x, l_y, JR.add(JR.call(p_layer, :jm_getZP, []), 1)])
        JR.call(l_handle, :jm_updateGDObject, [0])
    end)
  end


  def jm_pressingX(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.call(JR.get(this, :pressedPoints), :jm_keySet, []), fn jitem -> JR.lset(f, :id, jitem) end, fn ->
            if (__MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :pressedPoints), :jm_get, [JR.lget(f, :id)])) && JR.call(JR.get(this, :touchPoints), :jm_containsKey, [JR.lget(f, :id)])) do
                l_point = JR.call(JR.get(this, :touchPoints), :jm_get, [JR.lget(f, :id)])
                throw({:jreturn, JR.call(p_layer, :jm_sliderCoordinate, [JR.call(l_point, :jm_getX, []), JR.call(l_point, :jm_getY, []), true])})
            end
        end)
        throw({:jreturn, JR.call(p_layer, :jm_getXP, [])})
    end)
  end


  def jm_pressedOutside(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.call(JR.get(this, :pressedPoints), :jm_keySet, []), fn jitem -> JR.lset(f, :id, jitem) end, fn ->
            if ((__MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :pressedPoints), :jm_get, [JR.lget(f, :id)])) && JR.call(JR.get(this, :touchPoints), :jm_containsKey, [JR.lget(f, :id)])) && !__MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :touchPoints), :jm_get, [JR.lget(f, :id)]))) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_pressing(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.call(JR.get(this, :pressedPoints), :jm_keySet, []), fn jitem -> JR.lset(f, :id, jitem) end, fn ->
            if (__MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :pressedPoints), :jm_get, [JR.lget(f, :id)])) && __MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :touchPoints), :jm_get, [JR.lget(f, :id)]))) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_overPointer(this, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :clickEnds), fn jitem -> JR.lset(f, :point, jitem) end, fn ->
            if __MODULE__.jm_inside(this, p_layer, JR.lget(f, :point)) do
                throw({:jreturn, true})
            end
        end)
        if !JR.call(JR.get(this, :clickEnds), :jm_isEmpty, []) do
            throw({:jreturn, false})
        end
        throw({:jreturn, __MODULE__.jm_hovered(this, p_layer, p_x, p_y)})
    end)
  end


  def jm_hovered(this, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !__MODULE__.jm_layerVisible(this, JR.get(JR.get(p_layer, :gdObject), :gdLayerName)) do
            throw({:jreturn, false})
        end
        JR.jforeach(JR.call(JR.get(this, :touchPoints), :jm_values, []), fn jitem -> JR.lset(f, :point, jitem) end, fn ->
            if __MODULE__.jm_inside(this, p_layer, JR.lget(f, :point)) do
                throw({:jreturn, true})
            end
        end)
        if JR.call(p_layer, :jm_hasPathOrigin, []) do
            throw({:jreturn, JR.call(p_layer, :jm_pathContains, [p_x, p_y])})
        end
        throw({:jreturn, JR.call(RectangleCollisionUtil.jm_getInstance(), :jm_isInside, [JR.call(p_layer, :jm_getXP, []), JR.call(p_layer, :jm_hitTop, []), JR.call(p_layer, :jm_getX2, []), JR.call(p_layer, :jm_hitBottom, []), p_x, p_y])})
    end)
  end


  def jm_clickedIndex(this, p_layers) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n103546 = fn jloop_n103546, l_i ->
          if (l_i < JR.call(p_layers, :jm_size, [])) do
            l_layer = JR.call(p_layers, :jm_get, [l_i])
            if (!JR.call(l_layer, :jm_isDestroyed, []) && __MODULE__.jm_clicked(this, l_layer)) do
                throw({:jreturn, l_i})
            end
            jloop_n103546.(jloop_n103546, JR.int32(l_i + 1))
          end
        end
        jloop_n103546.(jloop_n103546, 0))
        throw({:jreturn, -1})
    end)
  end


  def jm_updateInputFocus(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :clickEnds), :jm_isEmpty, []) do
            l_last = JR.int32(JR.call(JR.get(this, :clickEnds), :jm_size, []) - 1)
            l_focused = (((JR.call(p_layer, :jm_isVisible, []) && JR.get(p_layer, :sceneLayerVisible)) && __MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :clickStarts), :jm_get, [l_last]))) && __MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :clickEnds), :jm_get, [l_last])))
            JR.call(JR.call(JR.call(p_layer, :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_setFocus, [l_focused])
        end
    end)
  end


  def jm_insideChoice(p_layer, p_point, p_bounds, p_start) when is_integer(p_start) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_x = (((JR.call(p_point, :jm_getX, []) - JR.call(p_layer, :jm_getXP, []))) * JR.aget(p_bounds, 0))
        l_y = (((JR.call(p_point, :jm_getY, []) - JR.call(p_layer, :jm_getYP, []))) * JR.aget(p_bounds, 1))
        l_width = JR.get(JR.get(p_layer, :gdObject), :width)
        l_height = JR.get(JR.get(p_layer, :gdObject), :height)
        throw({:jreturn, ((((l_x >= JR.int32(JR.aget(p_bounds, p_start) * l_width)) && (l_x < JR.int32((JR.int32(JR.aget(p_bounds, p_start) + JR.aget(p_bounds, JR.int32(p_start + 2)))) * l_width))) && (l_y >= JR.int32(JR.aget(p_bounds, JR.int32(p_start + 1)) * l_height))) && (l_y < JR.int32((JR.int32(JR.aget(p_bounds, JR.int32(p_start + 1)) + JR.aget(p_bounds, JR.int32(p_start + 3)))) * l_height)))})
    end)
  end


  def jm_dialogCoordinate(this, p_layer, p_horizontal) when is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :clickEnds), :jm_isEmpty, []) do
            throw({:jreturn, -1})
        end
        l_index = JR.int32(JR.call(JR.get(this, :clickEnds), :jm_size, []) - 1)
        l_start = JR.call(JR.get(this, :clickStarts), :jm_get, [l_index])
        if ((((JR.call(l_start, :jm_getX, []) < JR.call(p_layer, :jm_getXP, [])) || (JR.call(l_start, :jm_getX, []) >= JR.call(p_layer, :jm_getX2, []))) || (JR.call(l_start, :jm_getY, []) < JR.call(p_layer, :jm_getYP, []))) || (JR.call(l_start, :jm_getY, []) >= JR.call(p_layer, :jm_getY2, []))) do
            throw({:jreturn, -1})
        end
        l_end = JR.call(JR.get(this, :clickEnds), :jm_get, [l_index])
        throw({:jreturn, (if p_horizontal, do: (JR.call(l_end, :jm_getX, []) - JR.call(p_layer, :jm_getXP, [])), else: (JR.call(l_end, :jm_getY, []) - JR.call(p_layer, :jm_getYP, [])))})
    end)
  end


  def jm_titleHit(this, p_layer, p_bounds) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !__MODULE__.jm_layerVisible(this, JR.get(JR.get(p_layer, :gdObject), :gdLayerName)) do
            throw({:jreturn, -1})
        end
        (jloop_n105701 = fn jloop_n105701, l_i ->
          if (l_i < JR.call(JR.get(this, :clickEnds), :jm_size, [])) do
            JR.lset(f, :start, 2)
            JR.jfor(fn -> (JR.int32(JR.lget(f, :start) + 3) < JR.alength(p_bounds)) end, fn -> JR.lset(f, :start, JR.int32(JR.lget(f, :start) + 4)) end, fn ->
                if (GDInstructionState.jm_insideChoice(p_layer, JR.call(JR.get(this, :clickStarts), :jm_get, [l_i]), p_bounds, JR.lget(f, :start)) && GDInstructionState.jm_insideChoice(p_layer, JR.call(JR.get(this, :clickEnds), :jm_get, [l_i]), p_bounds, JR.lget(f, :start))) do
                    throw({:jreturn, div((JR.int32(JR.lget(f, :start) - 2)), 4)})
                end
            end)
            jloop_n105701.(jloop_n105701, JR.int32(l_i + 1))
          end
        end
        jloop_n105701.(jloop_n105701, 0))
        throw({:jreturn, -1})
    end)
  end


  def jm_choiceClicked(this, p_layer, p_bounds) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !__MODULE__.jm_layerVisible(this, JR.get(JR.get(p_layer, :gdObject), :gdLayerName)) do
            throw({:jreturn, false})
        end
        (jloop_n106223 = fn jloop_n106223, l_i ->
          if (l_i < JR.call(JR.get(this, :clickEnds), :jm_size, [])) do
            JR.lset(f, :start, 2)
            JR.jfor(fn -> (JR.int32(JR.lget(f, :start) + 3) < JR.alength(p_bounds)) end, fn -> JR.lset(f, :start, JR.int32(JR.lget(f, :start) + 4)) end, fn ->
                if (GDInstructionState.jm_insideChoice(p_layer, JR.call(JR.get(this, :clickStarts), :jm_get, [l_i]), p_bounds, JR.lget(f, :start)) && GDInstructionState.jm_insideChoice(p_layer, JR.call(JR.get(this, :clickEnds), :jm_get, [l_i]), p_bounds, JR.lget(f, :start))) do
                    throw({:jreturn, true})
                end
            end)
            jloop_n106223.(jloop_n106223, JR.int32(l_i + 1))
          end
        end
        jloop_n106223.(jloop_n106223, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_hasDialogueClick(this) do
    _ = this
    !JR.call(JR.get(this, :clickEnds), :jm_isEmpty, [])
  end


  def jm_clicked(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n106699 = fn jloop_n106699, l_i ->
          if (l_i < JR.call(JR.get(this, :clickEnds), :jm_size, [])) do
            if (__MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :clickStarts), :jm_get, [l_i])) && __MODULE__.jm_inside(this, p_layer, JR.call(JR.get(this, :clickEnds), :jm_get, [l_i]))) do
                JR.rput(this, :clickedObject, JR.get(JR.get(p_layer, :gdObject), :name))
                throw({:jreturn, true})
            end
            jloop_n106699.(jloop_n106699, JR.int32(l_i + 1))
          end
        end
        jloop_n106699.(jloop_n106699, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_groupCoordinate(this, p_layer, p_pixel, p_horizontal) when is_integer(p_pixel) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_name = JR.get(JR.get(p_layer, :gdObject), :gdLayerName)
        if (!JR.get(this, :groupCamera) || !JR.call(JR.get(this, :followedViews), :jm_containsKey, [l_name])) do
            throw({:jreturn, p_pixel})
        end
        l_util = GDUtil.jm_getInstance()
        l_center = div(((if p_horizontal, do: JR.call(l_util, :jm_SceneWindowWidth, []), else: JR.call(l_util, :jm_SceneWindowHeight, []))), 2)
        throw({:jreturn, JR.int32(JR.int32(__MODULE__.jm_projectedOrigin(this, l_name, p_horizontal) + l_center) + JR.int32(JR.jround(JR.fdiv(((JR.int32(p_pixel - l_center)) * 1.0), __MODULE__.jm_cameraZoom(this, l_name)))))})
    end)
  end


  def jm_overNamedObjects(this, p_scene, p_game, p_name, p_point) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_members = J.ArrayList.jnew()
        JR.call(JR.get(this, :variables), :jm_collect, [p_scene, p_name, l_members])
        if JR.call(l_members, :jm_isEmpty, []) do
            JR.call(JR.get(this, :variables), :jm_collect, [p_game, p_name, l_members])
        end
        JR.jforeach(l_members, fn jitem -> JR.lset(f, :item, jitem) end, fn ->
            if ((JR.call(JR.lget(f, :item), :jm_isDestroyed, []) || !JR.call(JR.lget(f, :item), :jm_isVisible, [])) || !__MODULE__.jm_layerVisible(this, JR.get(JR.get(JR.lget(f, :item), :gdObject), :gdLayerName))) do
                throw(:jcontinue)
            end
            l_x = __MODULE__.jm_groupCoordinate(this, JR.lget(f, :item), JR.call(p_point, :jm_getX, []), true)
            l_y = __MODULE__.jm_groupCoordinate(this, JR.lget(f, :item), JR.call(p_point, :jm_getY, []), false)
            if (JR.get(JR.lget(f, :item), :viewControl) != GDViewControl.jstatic_EMPTY()) do
                if JR.call(JR.get(JR.lget(f, :item), :viewControl), :jm_contains, [(l_x - JR.call(JR.lget(f, :item), :jm_getXP, [])), (l_y - JR.call(JR.lget(f, :item), :jm_getYP, []))]) do
                    throw({:jreturn, true})
                end
            else
                if ((((l_x >= JR.call(JR.lget(f, :item), :jm_getXP, [])) && (l_x < JR.call(JR.lget(f, :item), :jm_getX2, []))) && (l_y >= JR.call(JR.lget(f, :item), :jm_getYP, []))) && (l_y < JR.call(JR.lget(f, :item), :jm_getY2, []))) do
                throw({:jreturn, true})
            end
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_usesGroupCamera(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    (JR.get(this, :groupCamera) && JR.call(JR.get(this, :followedViews), :jm_containsKey, [p_layer]))
  end


  def jm_dragCancelled(this, p_layer) do
    _ = this
    JR.call(JR.get(this, :cancelledDrags), :jm_contains, [p_layer])
  end


  def jm_cancelDrag(this, p_layer, p_duration, p_easing) when is_integer(p_duration) and (is_binary(p_easing) or is_nil(p_easing)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_origin = JR.call(JR.get(this, :dragOrigins), :jm_get, [p_layer])
        if (((((l_origin == nil) || (JR.get(l_origin, :anyType) != JR.get(p_layer, :gdObject))) || JR.call(p_layer, :jm_isDestroyed, [])) || __MODULE__.jm_dragging(this, p_layer, JR.get(l_origin, :behavior))) || JR.call(JR.get(this, :dragReturns), :jm_containsKey, [p_layer])) do
            throw({:jreturn, nil})
        end
        JR.call(JR.get(this, :tweens), :jm_startPosition, [p_layer, GDInstructionState.jstatic_RETURN_TWEEN(), JR.get(l_origin, :x), JR.get(l_origin, :y), p_easing, __MODULE__.jm_sceneTime(this), max(0, p_duration), false])
        __MODULE__.jm_enableBehavior(this, p_layer, JR.get(l_origin, :behavior), false)
        JR.call(JR.get(this, :dragReturns), :jm_put, [p_layer, l_origin])
        JR.call(JR.get(this, :dragOrigins), :jm_remove, [p_layer])
    end)
  end


  def jm_finishDragReturns(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :dragReturns), :jm_isEmpty, []) do
            throw({:jreturn, nil})
        end
        l_layers = JR.call(JR.call(JR.get(this, :dragReturns), :jm_keySet, []), :jm_iterator, [])
        JR.jwhile(fn -> JR.call(l_layers, :jm_hasNext, []) end, fn ->
            l_layer = JR.call(l_layers, :jm_next, [])
            l_origin = JR.call(JR.get(this, :dragReturns), :jm_get, [l_layer])
            if (JR.call(l_layer, :jm_isDestroyed, []) || (JR.get(l_layer, :gdObject) != JR.get(l_origin, :anyType))) do
                JR.call(l_layers, :jm_remove, [])
            else
                if JR.call(JR.get(this, :tweens), :jm_finished, [l_layer, GDInstructionState.jstatic_RETURN_TWEEN()]) do
                __MODULE__.jm_enableBehavior(this, l_layer, JR.get(l_origin, :behavior), true)
                JR.call(JR.get(this, :cancelledDrags), :jm_add, [l_layer])
                JR.call(l_layers, :jm_remove, [])
            end
            end
        end)
    end)
  end


  def jm_dragging(this, p_layer, p_behavior) when (is_binary(p_behavior) or is_nil(p_behavior)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.call(JR.get(this, :drags), :jm_values, []), fn jitem -> JR.lset(f, :drag, jitem) end, fn ->
            if ((JR.get(JR.lget(f, :drag), :layer) == p_layer) && (p_behavior == JR.get(JR.lget(f, :drag), :behavior))) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_dropped(this, p_layer) do
    _ = this
    JR.call(JR.get(this, :dropped), :jm_contains, [p_layer])
  end


  def jm_beginDrag(this, p_id, p_candidates, p_behavior, p_originX, p_originY) when is_integer(p_id) and (is_binary(p_behavior) or is_nil(p_behavior)) and is_number(p_originX) and is_number(p_originY) do
    p_originX = p_originX * 1.0
    p_originY = p_originY * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :pressedPoints), :jm_containsKey, [p_id]) do
            throw({:jreturn, nil})
        end
        l_point = JR.call(JR.get(this, :pressedPoints), :jm_get, [p_id])
        l_selected = __MODULE__.jm_pickAt(this, p_candidates, JR.add(JR.call(l_point, :jm_getX, []), JR.int32(JR.jround(p_originX))), JR.add(JR.call(l_point, :jm_getY, []), JR.int32(JR.jround(p_originY))))
        if (l_selected < 0) do
            throw({:jreturn, nil})
        end
        l_layer = JR.call(p_candidates, :jm_get, [l_selected])
        if (!__MODULE__.jm_enabled(this, l_layer, p_behavior) || !JR.call(l_layer, :jm_isVisible, [])) do
            throw({:jreturn, nil})
        end
        if (JR.call(JR.get(this, :drags), :jm_containsKey, [p_id]) && (JR.call(JR.get(JR.call(JR.get(this, :drags), :jm_get, [p_id]), :layer), :jm_getZP, []) > JR.call(l_layer, :jm_getZP, []))) do
            throw({:jreturn, nil})
        end
        JR.jforeach(JR.call(JR.get(this, :drags), :jm_values, []), fn jitem -> JR.lset(f, :active, jitem) end, fn ->
            if (JR.get(JR.lget(f, :active), :layer) == l_layer) do
                throw({:jreturn, nil})
            end
        end)
        JR.call(JR.get(this, :dragOrigins), :jm_put, [l_layer, DragOrigin.jnew(l_layer, p_behavior)])
        JR.call(JR.get(this, :drags), :jm_put, [p_id, Drag.jnew(l_layer, p_behavior, __MODULE__.jm_groupCoordinate(this, l_layer, JR.call(l_point, :jm_getX, []), true), __MODULE__.jm_groupCoordinate(this, l_layer, JR.call(l_point, :jm_getY, []), false))])
    end)
  end


  def jm_startTouch(this, p_id, p_point) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :relativePointer), :jm_pressed, [p_id, p_point])
        JR.call(JR.get(this, :drags), :jm_remove, [p_id])
        JR.put(this, :pressedButton, JR.call(GDPointer.jm_getInstance(), :jm_latestButton, []))
        if (JR.get(this, :pressedButton) == 1) do
            __MODULE__.jm_controlInput(this, p_id, p_point, true, false)
        end
        JR.postinc(this, :pressNumber, 1, :int64)
        JR.put(this, :touchStarted, true)
        if (JR.get(this, :pressedButton) == 1) do
            JR.call(JR.get(this, :swipe), :jm_begin, [p_id, p_point, JR.get(this, :sceneMillis)])
            JR.call(JR.get(this, :objectSwipe), :jm_begin, [p_id, p_point, JR.get(this, :sceneMillis)])
        end
        JR.call(JR.get(this, :touchStarts), :jm_add, [p_id])
        JR.call(JR.get(this, :pressedPoints), :jm_put, [p_id, p_point])
        JR.call(JR.get(this, :touchPoints), :jm_put, [p_id, p_point])
    end)
  end


  def jm_moveTouch(this, p_id, p_point, p_ended) when is_integer(p_id) and is_boolean(p_ended) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_controlInput(this, p_id, p_point, false, p_ended)
        JR.call(JR.get(this, :swipe), :jm_move, [p_id, p_point, p_ended, JR.get(this, :sceneMillis), JR.get(this, :frameIndex)])
        JR.call(JR.get(this, :objectSwipe), :jm_move, [p_id, p_point, p_ended, JR.get(this, :sceneMillis), JR.get(this, :frameIndex)])
        if JR.call(JR.get(this, :drags), :jm_containsKey, [p_id]) do
            l_drag = JR.call(JR.get(this, :drags), :jm_get, [p_id])
            if (!JR.call(JR.get(l_drag, :layer), :jm_isDestroyed, []) && __MODULE__.jm_enabled(this, JR.get(l_drag, :layer), JR.get(l_drag, :behavior))) do
                l_previous = JR.call(JR.get(this, :touchPoints), :jm_getOrDefault, [p_id, p_point])
                if ((!p_ended || (JR.call(l_previous, :jm_getX, []) != JR.call(p_point, :jm_getX, []))) || (JR.call(l_previous, :jm_getY, []) != JR.call(p_point, :jm_getY, []))) do
                    JR.call(JR.get(l_drag, :layer), :jm_setPosition, [JR.int32(__MODULE__.jm_groupCoordinate(this, JR.get(l_drag, :layer), JR.call(p_point, :jm_getX, []), true) - JR.get(l_drag, :offsetX)), JR.int32(__MODULE__.jm_groupCoordinate(this, JR.get(l_drag, :layer), JR.call(p_point, :jm_getY, []), false) - JR.get(l_drag, :offsetY)), JR.call(JR.get(l_drag, :layer), :jm_getZP, [])])
                    JR.call(JR.get(l_drag, :layer), :jm_updateGDObject, [0])
                end
                if p_ended do
                    JR.call(JR.get(this, :dropped), :jm_add, [JR.get(l_drag, :layer)])
                end
            else
                JR.call(JR.get(this, :drags), :jm_remove, [p_id])
            end
            if p_ended do
                JR.call(JR.get(this, :drags), :jm_remove, [p_id])
            end
        end
        JR.call(JR.get(this, :relativePointer), :jm_moved, [p_id, p_point, p_ended])
        if p_ended do
            JR.call(JR.get(this, :touchEnds), :jm_add, [p_id])
            if JR.call(JR.get(this, :pressedPoints), :jm_containsKey, [p_id]) do
                JR.call(JR.get(this, :clickStarts), :jm_add, [JR.call(JR.get(this, :pressedPoints), :jm_remove, [p_id])])
                JR.call(JR.get(this, :clickEnds), :jm_add, [p_point])
            end
            JR.call(JR.get(this, :touchPoints), :jm_remove, [p_id])
        else
            if JR.call(JR.get(this, :touchPoints), :jm_containsKey, [p_id]) do
            JR.call(JR.get(this, :touchPoints), :jm_put, [p_id, p_point])
        end
        end
    end)
  end


  def jm_updateButton(this, p_layer, p_type, p_asset, p_idle, p_focused, p_pressed, p_easeIn, p_easeOut, p_fadeIn, p_fadeOut, p_thickness, p_outline, p_x, p_y) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_asset) or is_nil(p_asset)) and (is_binary(p_idle) or is_nil(p_idle)) and (is_binary(p_focused) or is_nil(p_focused)) and (is_binary(p_pressed) or is_nil(p_pressed)) and (is_binary(p_easeIn) or is_nil(p_easeIn)) and (is_binary(p_easeOut) or is_nil(p_easeOut)) and is_integer(p_fadeIn) and is_integer(p_fadeOut) and is_integer(p_thickness) and (is_binary(p_outline) or is_nil(p_outline)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(p_layer, :sceneLayerVisible) || JR.call(p_layer, :jm_isDestroyed, [])) do
            throw({:jreturn, nil})
        end
        if ((((JR.get(p_layer, :bitmapText) != GDBitmapText.jstatic_EMPTY()) && (JR.call(JR.get(p_layer, :bitmapText), :jm_width, []) > 0)) && (JR.call(JR.get(p_layer, :bitmapText), :jm_height, []) > 0)) && (((((JR.get(JR.get(p_layer, :gdObject), :width) != JR.call(JR.get(p_layer, :bitmapText), :jm_width, [])) || (JR.get(JR.get(p_layer, :gdObject), :height) != JR.call(JR.get(p_layer, :bitmapText), :jm_height, []))) || (JR.call(p_layer, :jm_getWidth, []) != JR.call(JR.get(p_layer, :bitmapText), :jm_width, []))) || (JR.call(p_layer, :jm_getHeight, []) != JR.call(JR.get(p_layer, :bitmapText), :jm_height, []))))) do
            JR.call(p_layer, :jm_setTextGeometry, [JR.call(JR.get(p_layer, :bitmapText), :jm_width, []), JR.call(JR.get(p_layer, :bitmapText), :jm_height, [])])
        end
        l_down = __MODULE__.jm_pressing(this, p_layer)
        l_over = (!__MODULE__.jm_pressedOutside(this, p_layer) && __MODULE__.jm_hovered(this, p_layer, p_x, p_y))
        l_active = (l_down || l_over)
        if (JR.get(p_layer, :bitmapText) != GDBitmapText.jstatic_EMPTY()) do
            l_effect = (if l_down, do: p_pressed, else: (if l_over, do: p_focused, else: p_idle))
            if String.ends_with?(p_type, "ButtonObjectEffects") do
                JR.call(JR.get(p_layer, :bitmapText), :jm_buttonOutline, [(if (l_effect == ""), do: 0, else: p_thickness), p_outline])
            else
                if (String.ends_with?(p_type, "ButtonColorTintTween") && !(l_effect == "")) do
                JR.call(JR.get(p_layer, :bitmapText), :jm_setTint, [GDRichText.jm_rgb(l_effect)])
            end
            end
            throw({:jreturn, nil})
        end
        if (JR.get(p_layer, :buttonEffect) == GDButtonEffect.jstatic_EMPTY()) do
            JR.rput(p_layer, :buttonEffect, GDButtonEffect.jnew(p_type, p_asset, p_thickness, p_outline))
        end
        JR.call(JR.get(p_layer, :buttonEffect), :jm_update, [p_layer, (if l_down, do: "Pressed", else: (if l_over, do: "Focused", else: "Idle")), (if l_down, do: p_pressed, else: (if l_over, do: p_focused, else: p_idle)), __MODULE__.jm_sceneTime(this), (if l_active, do: p_easeIn, else: p_easeOut), (if l_active, do: p_fadeIn, else: p_fadeOut)])
    end)
  end


  def jm_spawner(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :spawners), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :spawners), :jm_put, [p_layer, GDObjectSpawner.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :spawners), :jm_get, [p_layer])})
    end)
  end


  def jm_stepLinkedPaths(this, p_layers, p_behavior, p_elapsed, p_acceleration, p_maximum, p_rotate, p_rotationSpeed, p_offset) when (is_binary(p_behavior) or is_nil(p_behavior)) and is_integer(p_elapsed) and is_number(p_acceleration) and is_number(p_maximum) and is_boolean(p_rotate) and is_number(p_rotationSpeed) and is_number(p_offset) do
    p_acceleration = p_acceleration * 1.0
    p_maximum = p_maximum * 1.0
    p_rotationSpeed = p_rotationSpeed * 1.0
    p_offset = p_offset * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n115677 = fn jloop_n115677, l_i ->
          if (l_i < JR.call(p_layers, :jm_size, [])) do
            l_actor = JR.call(p_layers, :jm_get, [l_i])
            if JR.call(l_actor, :jm_isDestroyed, []) do
                JR.call(JR.get(this, :linkMotion), :jm_remove, [l_actor])
            else
                if (JR.call(JR.get(this, :linkMotion), :jm_containsKey, [l_actor]) && __MODULE__.jm_enabled(this, l_actor, p_behavior)) do
                JR.call(JR.call(JR.get(this, :linkMotion), :jm_get, [l_actor]), :jm_step, [l_actor, __MODULE__.jm_layerDelta(this, JR.get(JR.get(l_actor, :gdObject), :gdLayerName), p_elapsed), p_acceleration, p_maximum, p_rotate, p_rotationSpeed, p_offset])
            end
            end
            jloop_n115677.(jloop_n115677, JR.int32(l_i + 1))
          end
        end
        jloop_n115677.(jloop_n115677, 0))
    end)
  end


  def jm_stepTurrets(this, p_layers, p_name, p_elapsed) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_elapsed) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n116315 = fn jloop_n116315, l_i ->
          if (l_i < JR.call(p_layers, :jm_size, [])) do
            l_layer = JR.call(p_layers, :jm_get, [l_i])
            if (!JR.call(l_layer, :jm_isDestroyed, []) && __MODULE__.jm_enabled(this, l_layer, p_name)) do
                JR.call(JR.call(JR.get(l_layer, :gdObject), :jm_turret, [p_name]), :jm_step, [l_layer, __MODULE__.jm_layerDelta(this, JR.get(JR.get(l_layer, :gdObject), :gdLayerName), p_elapsed)])
            end
            jloop_n116315.(jloop_n116315, JR.int32(l_i + 1))
          end
        end
        jloop_n116315.(jloop_n116315, 0))
    end)
  end


  def jm_updateAbilities(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(p_layer, :abilities), :jm_begin, [__MODULE__.jm_sceneTime(this)])
        if ((JR.call(p_layer, :jm_isDestroyed, []) || !JR.get(p_layer, :sceneLayerVisible)) || !JR.call(p_layer, :jm_isVisible, [])) do
            throw({:jreturn, nil})
        end
        if JR.call(JR.get(p_layer, :abilities), :jm_keys, []) do
            (jloop_n116904 = fn jloop_n116904, l_index ->
              if (l_index < JR.call(JR.get(p_layer, :abilities), :jm_count, [])) do
                l_key = JR.call(JR.get(p_layer, :abilities), :jm_key, [l_index])
                if !(l_key == "") do
                    JR.call(JR.get(p_layer, :abilities), :jm_input, [l_index, __MODULE__.jm_held(this, l_key), __MODULE__.jm_justPressed(this, l_key)])
                end
                jloop_n116904.(jloop_n116904, JR.int32(l_index + 1))
              end
            end
            jloop_n116904.(jloop_n116904, 0))
        end
        (jloop_n117181 = fn jloop_n117181, l_index ->
          if (l_index < JR.call(JR.get(this, :clickStarts), :jm_size, [])) do
            l_down = JR.call(JR.get(this, :clickStarts), :jm_get, [l_index])
            l_up = JR.call(JR.get(this, :clickEnds), :jm_get, [l_index])
            JR.call(JR.get(p_layer, :abilities), :jm_click, [(JR.call(l_down, :jm_getX, []) - JR.call(p_layer, :jm_getXP, [])), (JR.call(l_down, :jm_getY, []) - JR.call(p_layer, :jm_getYP, [])), (JR.call(l_up, :jm_getX, []) - JR.call(p_layer, :jm_getXP, [])), (JR.call(l_up, :jm_getY, []) - JR.call(p_layer, :jm_getYP, []))])
            jloop_n117181.(jloop_n117181, JR.int32(l_index + 1))
          end
        end
        jloop_n117181.(jloop_n117181, 0))
    end)
  end


  def jm_updateScroll(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (!JR.get(p_layer, :sceneLayerVisible) || JR.call(p_layer, :jm_isDestroyed, [])) do
            JR.call(JR.get(p_layer, :scrollView), :jm_end, [])
            throw({:jreturn, nil})
        end
        l_x = JR.call(p_layer, :jm_getXP, [])
        l_y = JR.call(p_layer, :jm_getYP, [])
        JR.jforeach(JR.call(JR.get(this, :pressedPoints), :jm_keySet, []), fn jitem -> JR.lset(f, :id, jitem) end, fn ->
            JR.lset(f, :start, JR.call(JR.get(this, :pressedPoints), :jm_get, [JR.lget(f, :id)]))
            if JR.call(JR.get(this, :touchPoints), :jm_containsKey, [JR.lget(f, :id)]) do
                JR.call(JR.get(p_layer, :scrollView), :jm_drag, [JR.lget(f, :id), (JR.call(JR.lget(f, :start), :jm_getX, []) - l_x), (JR.call(JR.lget(f, :start), :jm_getY, []) - l_y), (JR.call(JR.call(JR.get(this, :touchPoints), :jm_get, [JR.lget(f, :id)]), :jm_getY, []) - l_y), false])
            end
        end)
        (jloop_n118125 = fn jloop_n118125, l_i ->
          if (l_i < JR.call(JR.get(this, :clickStarts), :jm_size, [])) do
            JR.lset(f, :start, JR.call(JR.get(this, :clickStarts), :jm_get, [l_i]))
            JR.call(JR.get(p_layer, :scrollView), :jm_drag, [0, (JR.call(JR.lget(f, :start), :jm_getX, []) - l_x), (JR.call(JR.lget(f, :start), :jm_getY, []) - l_y), (JR.call(JR.call(JR.get(this, :clickEnds), :jm_get, [l_i]), :jm_getY, []) - l_y), true])
            jloop_n118125.(jloop_n118125, JR.int32(l_i + 1))
          end
        end
        jloop_n118125.(jloop_n118125, 0))
        if JR.call(JR.get(this, :pressedPoints), :jm_isEmpty, []) do
            JR.call(JR.get(p_layer, :scrollView), :jm_end, [])
        end
    end)
  end


  def jm_pinching(this) do
    _ = this
    (JR.call(JR.get(this, :touchPoints), :jm_size, []) == 2)
  end


  def jm_pinchCenter(this, p_horizontal, p_layer) when is_boolean(p_horizontal) and (is_binary(p_layer) or is_nil(p_layer)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !__MODULE__.jm_pinching(this) do
            throw({:jreturn, 0.0})
        end
        JR.lset(f, :sum, 0.0)
        JR.jforeach(JR.call(JR.get(this, :touchPoints), :jm_values, []), fn jitem -> JR.lset(f, :point, jitem) end, fn ->
            JR.lset(f, :sum, (JR.lget(f, :sum) + (if p_horizontal, do: JR.call(JR.lget(f, :point), :jm_getX, []), else: JR.call(JR.lget(f, :point), :jm_getY, []))))
        end)
        throw({:jreturn, ((JR.lget(f, :sum) / 2.0) + (((if p_horizontal, do: __MODULE__.jm_cameraLeft(this, p_layer), else: __MODULE__.jm_cameraTop(this, p_layer))) * 1.0))})
    end)
  end


  def jm_startedTouches(this) do
    _ = this
    JR.call(JR.get(this, :touchStarts), :jm_size, [])
  end


  def jm_hasPointer(this, p_id) when is_integer(p_id) do
    _ = this
    JR.call(JR.get(this, :touchPoints), :jm_containsKey, [p_id])
  end


  def jm_startedId(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_index < 0) || (p_index >= JR.call(JR.get(this, :touchStarts), :jm_size, []))) do
            throw({:jreturn, -1})
        end
        throw({:jreturn, JR.int32(JR.d2i(JR.call(JR.get(this, :touchStarts), :jm_get, [p_index])))})
    end)
  end


  def jm_hasTouchEnded(this) do
    _ = this
    !JR.call(JR.get(this, :touchEnds), :jm_isEmpty, [])
  end


  def jm_ended(this, p_id) when is_integer(p_id) do
    _ = this
    JR.call(JR.get(this, :touchEnds), :jm_contains, [p_id])
  end


  def jm_touchCoordinate(this, p_id, p_horizontal) when is_integer(p_id) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :touchPoints), :jm_containsKey, [p_id]) do
            throw({:jreturn, 0})
        end
        l_point = JR.call(JR.get(this, :touchPoints), :jm_get, [p_id])
        throw({:jreturn, (if p_horizontal, do: JR.call(l_point, :jm_getX, []), else: JR.call(l_point, :jm_getY, []))})
    end)
  end


  def jm_draggingControl(this, p_layer) do
    _ = this
    JR.call(JR.get(this, :controlPointers), :jm_containsValue, [p_layer])
  end


  def jm_hasViewControl(this, p_layer) do
    _ = this
    JR.call(JR.get(this, :viewControls), :jm_contains, [p_layer])
  end


  def jm_addViewControl(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :viewControls), :jm_contains, [p_layer]) do
            JR.call(JR.get(this, :viewControls), :jm_add, [p_layer])
        end
    end)
  end


  def jm_controlInput(this, p_id, p_point, p_press, p_ended) when is_integer(p_id) and is_boolean(p_press) and is_boolean(p_ended) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if p_press do
            JR.call(JR.get(this, :controlPointers), :jm_remove, [p_id])
            JR.jforeach(JR.get(this, :viewControls), fn jitem -> JR.lset(f, :control, jitem) end, fn ->
                if (((JR.call(JR.lget(f, :control), :jm_isVisible, []) && !JR.call(JR.lget(f, :control), :jm_isDestroyed, [])) && __MODULE__.jm_layerVisible(this, JR.get(JR.get(JR.lget(f, :control), :gdObject), :gdLayerName))) && JR.call(JR.get(JR.lget(f, :control), :viewControl), :jm_contains, [(JR.call(p_point, :jm_getX, []) - JR.call(JR.lget(f, :control), :jm_getXP, [])), (JR.call(p_point, :jm_getY, []) - JR.call(JR.lget(f, :control), :jm_getYP, []))])) do
                    JR.call(JR.get(this, :controlPointers), :jm_put, [p_id, JR.lget(f, :control)])
                    throw(:jbreak)
                end
            end)
        end
        if JR.call(JR.get(this, :controlPointers), :jm_containsKey, [p_id]) do
            JR.lset(f, :control, JR.call(JR.get(this, :controlPointers), :jm_get, [p_id]))
            JR.call(JR.get(JR.lget(f, :control), :viewControl), :jm_input, [(JR.call(p_point, :jm_getX, []) - JR.call(JR.lget(f, :control), :jm_getXP, [])), p_press])
            JR.call(JR.get(this, :sliderValues), :jm_put, [JR.lget(f, :control), JR.call(JR.get(JR.lget(f, :control), :viewControl), :jm_value, [])])
            if p_ended do
                JR.call(JR.get(this, :controlPointers), :jm_remove, [p_id])
            end
        end
    end)
  end


  def jm_addStrokeSurface(this, p_layer, p_width, p_height, p_background, p_color) when is_integer(p_width) and is_integer(p_height) and is_integer(p_background) and is_integer(p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_width <= 0) || (p_height <= 0)) do
            throw({:jreturn, nil})
        end
        JR.rput(p_layer, :strokeSurface, GDStrokeSurface.jnew(p_width, p_height))
        JR.call(JR.get(p_layer, :strokeSurface), :jm_setColor, [p_color])
        JR.put(this, :strokeBackground, Bitwise.bor(JR.int32(0xff000000), p_background))
        if !JR.call(JR.get(this, :strokeLayers), :jm_contains, [p_layer]) do
            JR.call(JR.get(this, :strokeLayers), :jm_add, [p_layer])
        end
    end)
  end


  def jm_renderStroke(this, p_source, p_target) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.call(JR.get(p_source, :strokeSurface), :jm_width, []) == 0) || (p_source == p_target)) do
            throw({:jreturn, false})
        end
        l_copy = JR.call(JR.get(p_source, :strokeSurface), :jm_snapshot, [])
        JR.rput(p_target, :strokeSurface, l_copy)
        JR.call(JR.get(p_target, :gdObject), :jm_setX, [JR.add(JR.call(p_source, :jm_getXP, []), JR.call(JR.get(p_source, :strokeSurface), :jm_left, []))])
        JR.call(JR.get(p_target, :gdObject), :jm_setY, [JR.add(JR.call(p_source, :jm_getYP, []), JR.call(JR.get(p_source, :strokeSurface), :jm_top, []))])
        JR.call(JR.get(p_target, :gdObject), :jm_updateSize, [JR.call(l_copy, :jm_width, []), JR.call(l_copy, :jm_height, [])])
        JR.call(p_target, :jm_updateSize, [])
        JR.call(p_target, :jm_updatePosition, [])
        JR.call(JR.get(this, :strokeLayers), :jm_remove, [p_target])
        JR.call(JR.get(this, :strokeLayers), :jm_add, [p_target])
        throw({:jreturn, true})
    end)
  end


  def jm_forgetStroke(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(p_layer, :strokeSurface) != GDStrokeSurface.jstatic_EMPTY()) do
            JR.call(JR.get(this, :strokeLayers), :jm_remove, [p_layer])
        end
    end)
  end


  def jm_strokePixel(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :color, JR.get(this, :strokeBackground))
        JR.lset(f, :depth, J.Integer.jstatic_MIN_VALUE())
        JR.lset(f, :i, JR.int32(JR.call(JR.get(this, :strokeLayers), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :i) >= 0) end, fn -> JR.lpostinc(f, :i, -1, :int32) end, fn ->
            l_layer = JR.call(JR.get(this, :strokeLayers), :jm_get, [JR.lget(f, :i)])
            if (JR.call(l_layer, :jm_isDestroyed, []) || (JR.get(l_layer, :strokeSurface) == GDStrokeSurface.jstatic_EMPTY())) do
                JR.call(JR.get(this, :strokeLayers), :jm_remove, [JR.lget(f, :i)])
                throw(:jcontinue)
            end
            if ((!JR.call(l_layer, :jm_isVisible, []) || !__MODULE__.jm_layerVisible(this, JR.get(JR.get(l_layer, :gdObject), :gdLayerName))) || (JR.call(l_layer, :jm_getZP, []) <= JR.lget(f, :depth))) do
                throw(:jcontinue)
            end
            l_sample = JR.call(JR.get(l_layer, :strokeSurface), :jm_pixel, [(p_x - JR.call(l_layer, :jm_getXP, [])), (p_y - JR.call(l_layer, :jm_getYP, []))])
            if ((JR.ushr(l_sample, 24)) != 0) do
                JR.lset(f, :color, l_sample)
                JR.lset(f, :depth, JR.call(l_layer, :jm_getZP, []))
            end
        end)
        throw({:jreturn, JR.lget(f, :color)})
    end)
  end


  def jm_channel(this, p_function, p_x, p_y) when (is_binary(p_function) or is_nil(p_function)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :strokeLayers), :jm_isEmpty, []) do
            l_component = (if String.ends_with?(p_function, "Alpha"), do: 24, else: (if String.ends_with?(p_function, "Red"), do: 16, else: (if String.ends_with?(p_function, "Green"), do: 8, else: 0)))
            throw({:jreturn, Bitwise.band((JR.ushr(__MODULE__.jm_strokePixel(this, p_x, p_y), Bitwise.band(l_component, 31))), 255)})
        end
        if JR.get(this, :displayImageUnavailable) do
            throw({:jreturn, 0})
        end
        if ((!JR.get(this, :sampled) || (JR.get(this, :sampledX) != p_x)) || (JR.get(this, :sampledY) != p_y)) do
            JR.lset(f, :frame, nil)
            try do
                l_device = JR.call(JR.call(Class.jm_forName("org.microemu.device.DeviceFactory"), :jm_getMethod, ["getDevice"]), :jm_invoke, [nil])
                l_display = JR.call(JR.call(JR.class_name(l_device), :jm_getMethod, ["getDeviceDisplay"]), :jm_invoke, [l_device])
                JR.lset(f, :frame, JR.call(JR.call(JR.class_name(l_display), :jm_getMethod, ["getDisplayImage"]), :jm_invoke, [l_display]))
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "ClassNotFoundException", J.ClassNotFoundException) ->
                            JR.lset(f, :unavailable, jexception)
                JR.put(this, :displayImageUnavailable, true)
                throw({:jreturn, 0})
                        JR.exception_is(jexception, "NoSuchMethodException", NoSuchMethodException) ->
                            JR.lset(f, :unavailable, jexception)
                JR.put(this, :displayImageUnavailable, true)
                throw({:jreturn, 0})
                        true -> throw({:jexception, jexception})
                    end
            end
            l_image = JR.call(JR.call(JR.class_name(JR.lget(f, :frame)), :jm_getField, ["image"]), :jm_get, [JR.lget(f, :frame)])
            l_data = JR.call(JR.call(JR.class_name(l_image), :jm_getMethod, ["getImageData"]), :jm_invoke, [l_image])
            l_type = JR.class_name(l_data)
            if ((((p_x < 0) || (p_y < 0)) || (p_x >= JR.call(JR.call(l_type, :jm_getField, ["width"]), :jm_getInt, [l_data]))) || (p_y >= JR.call(JR.call(l_type, :jm_getField, ["height"]), :jm_getInt, [l_data]))) do
                throw({:jreturn, 0})
            end
            l_pixel = JR.call(JR.call(l_type, :jm_getMethod, ["getPixel", J.Integer.jstatic_TYPE(), J.Integer.jstatic_TYPE()]), :jm_invoke, [l_data, p_x, p_y])
            l_palette = JR.call(JR.call(l_type, :jm_getField, ["palette"]), :jm_get, [l_data])
            l_rgb = JR.call(JR.call(JR.class_name(l_palette), :jm_getMethod, ["getRGB", J.Integer.jstatic_TYPE()]), :jm_invoke, [l_palette, l_pixel])
            l_alpha = JR.call(JR.call(l_type, :jm_getMethod, ["getAlpha", J.Integer.jstatic_TYPE(), J.Integer.jstatic_TYPE()]), :jm_invoke, [l_data, p_x, p_y])
            JR.put(this, :sampledColor, JR.bit_or(JR.bit_or(JR.bit_or((JR.int32(Bitwise.bsl(l_alpha, 24))), (JR.int32(Bitwise.bsl(JR.call(JR.call(JR.class_name(l_rgb), :jm_getField, ["red"]), :jm_getInt, [l_rgb]), 16)))), (JR.int32(Bitwise.bsl(JR.call(JR.call(JR.class_name(l_rgb), :jm_getField, ["green"]), :jm_getInt, [l_rgb]), 8)))), JR.call(JR.call(JR.class_name(l_rgb), :jm_getField, ["blue"]), :jm_getInt, [l_rgb])))
            JR.put(this, :sampledX, p_x)
            JR.put(this, :sampledY, p_y)
            JR.put(this, :sampled, true)
        end
        l_shift = (if String.ends_with?(p_function, "Alpha"), do: 24, else: (if String.ends_with?(p_function, "Red"), do: 16, else: (if String.ends_with?(p_function, "Green"), do: 8, else: 0)))
        throw({:jreturn, Bitwise.band((JR.ushr(JR.get(this, :sampledColor), Bitwise.band(l_shift, 31))), 255)})
    end)
  end


  def jm_addFieldPath(this, p_layer, p_width, p_height, p_minimumLength) when is_number(p_width) and is_number(p_height) and is_number(p_minimumLength) do
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    p_minimumLength = p_minimumLength * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fieldPaths), :jm_put, [p_layer, GDFieldPath.jnew(p_width, p_height, p_minimumLength)])
    end)
  end


  def jm_noise2d(this, p_generator, p_x, p_y) when (is_binary(p_generator) or is_nil(p_generator)) and is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :frequency, JR.call(JR.get(this, :noiseFrequencies), :jm_getOrDefault, [p_generator, 1.0]))
        l_persistence = JR.call(JR.get(this, :noisePersistence), :jm_getOrDefault, [p_generator, 0.5])
        l_lacunarity = JR.call(JR.get(this, :noiseLacunarity), :jm_getOrDefault, [p_generator, 2.0])
        l_octaves = JR.call(JR.get(this, :noiseOctaves), :jm_getOrDefault, [p_generator, 1])
        JR.lset(f, :amplitude, 1.0)
        JR.lset(f, :weights, 0.0)
        JR.lset(f, :total, 0.0)
        (jloop_n126055 = fn jloop_n126055, l_i ->
          if (l_i < l_octaves) do
            JR.lset(f, :total, (JR.lget(f, :total) + (JR.lget(f, :amplitude) * JR.call(JR.get(this, :noise), :jm_value, [(p_x * JR.lget(f, :frequency)), (p_y * JR.lget(f, :frequency))]))))
            JR.lset(f, :weights, (JR.lget(f, :weights) + abs(JR.lget(f, :amplitude))))
            JR.lset(f, :amplitude, (JR.lget(f, :amplitude) * l_persistence))
            JR.lset(f, :frequency, (JR.lget(f, :frequency) * l_lacunarity))
            jloop_n126055.(jloop_n126055, JR.int32(l_i + 1))
          end
        end
        jloop_n126055.(jloop_n126055, 0))
        throw({:jreturn, (if (JR.lget(f, :weights) == 0.0), do: (0 * 1.0), else: JR.fdiv(JR.lget(f, :total), JR.lget(f, :weights)))})
    end)
  end


  def jm_setViewRay(this, p_x, p_y, p_z, p_dx, p_dy, p_dz) when is_number(p_x) and is_number(p_y) and is_number(p_z) and is_number(p_dx) and is_number(p_dy) and is_number(p_dz) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_z = p_z * 1.0
    p_dx = p_dx * 1.0
    p_dy = p_dy * 1.0
    p_dz = p_dz * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_length = :math.sqrt((((p_dx * p_dx) + (p_dy * p_dy)) + (p_dz * p_dz)))
        if (!((l_length > 0.0)) || !J.Double.jm_isFinite(l_length)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Invalid view direction")})
        end
        JR.put(this, :rayX, p_x)
        JR.put(this, :rayY, p_y)
        JR.put(this, :rayZ, p_z)
        JR.put(this, :rayDX, JR.fdiv(p_dx, l_length))
        JR.put(this, :rayDY, JR.fdiv(p_dy, l_length))
        JR.put(this, :rayDZ, JR.fdiv(p_dz, l_length))
        JR.put(this, :hasViewRay, true)
    end)
  end


  def jm_listenForOrientation(this, p_enabled) when is_boolean(p_enabled) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :orientationListening, p_enabled)
        if !p_enabled do
            JR.put(this, :orientationAvailable, false)
            JR.put(this, :orientationFromDevice, false)
            JR.put(this, :alpha, 0.0)
            JR.put(this, :beta, 0.0)
            JR.put(this, :gamma, 0.0)
        end
    end)
  end


  def jm_orientationActive(this) do
    _ = this
    (JR.get(this, :orientationListening) && JR.get(this, :orientationAvailable))
  end


  def jm_orientationSample(this, p_heading, p_pitch, p_roll) when is_number(p_heading) and is_number(p_pitch) and is_number(p_roll) do
    p_heading = p_heading * 1.0
    p_pitch = p_pitch * 1.0
    p_roll = p_roll * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (((!JR.get(this, :orientationListening) || !J.Double.jm_isFinite(p_heading)) || !J.Double.jm_isFinite(p_pitch)) || !J.Double.jm_isFinite(p_roll)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :orientationFromDevice, true)
        JR.put(this, :alpha, JR.jrem((((JR.jrem(p_heading, 360.0)) + 360.0)), 360.0))
        JR.put(this, :beta, p_pitch)
        JR.put(this, :gamma, p_roll)
        JR.put(this, :orientationAvailable, true)
    end)
  end


  def jm_keyboardOrientation(this, p_elapsed) when is_integer(p_elapsed) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :orientationListening) || JR.get(this, :orientationFromDevice)) do
            throw({:jreturn, nil})
        end
        l_spin = JR.int32(((if __MODULE__.jm_held(this, "E"), do: 1, else: 0)) - ((if __MODULE__.jm_held(this, "Q"), do: 1, else: 0)))
        l_roll = JR.int32(((if __MODULE__.jm_held(this, "Right"), do: 1, else: 0)) - ((if __MODULE__.jm_held(this, "Left"), do: 1, else: 0)))
        l_pitch = JR.int32(((if __MODULE__.jm_held(this, "Down"), do: 1, else: 0)) - ((if __MODULE__.jm_held(this, "Up"), do: 1, else: 0)))
        if (((l_spin != 0) || (l_roll != 0)) || (l_pitch != 0)) do
            JR.put(this, :orientationAvailable, true)
        end
        JR.put(this, :alpha, JR.jrem((JR.add((JR.get(this, :alpha) + 360.0), ((l_spin * min(100, p_elapsed)) * 0.12))), 360))
        JR.put(this, :beta, (JR.int32(20 * l_pitch) * 1.0))
        JR.put(this, :gamma, (JR.int32(20 * l_roll) * 1.0))
    end)
  end


  def jm_orientationAlpha(this) do
    _ = this
    JR.get(this, :alpha)
  end


  def jm_orientationBeta(this) do
    _ = this
    JR.get(this, :beta)
  end


  def jm_orientationGamma(this) do
    _ = this
    JR.get(this, :gamma)
  end


  def jm_objectTimer(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :objectTimers), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            JR.call(JR.get(this, :objectTimers), :jm_put, [JR.get(p_layer, :gdObject), J.HashMap.jnew()])
        end
        l_clocks = JR.call(JR.get(this, :objectTimers), :jm_get, [JR.get(p_layer, :gdObject)])
        if !JR.call(l_clocks, :jm_containsKey, [p_name]) do
            JR.call(l_clocks, :jm_put, [p_name, ObjectTimer.jnew(JR.get(this, :sceneMillis))])
        end
        throw({:jreturn, JR.call(l_clocks, :jm_get, [p_name])})
    end)
  end


  def jm_resetObjectTimer(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_clock = __MODULE__.jm_objectTimer(this, p_layer, p_name)
        JR.put(l_clock, :start, JR.get(this, :sceneMillis))
        if (JR.get(l_clock, :pausedAt) >= 0) do
            JR.put(l_clock, :pausedAt, JR.get(l_clock, :start))
        end
    end)
  end


  def jm_pauseObjectTimer(this, p_layer, p_name, p_paused) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_paused) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_clock = __MODULE__.jm_objectTimer(this, p_layer, p_name)
        if (p_paused && (JR.get(l_clock, :pausedAt) < 0)) do
            JR.put(l_clock, :pausedAt, JR.get(this, :sceneMillis))
        else
            if (!p_paused && (JR.get(l_clock, :pausedAt) >= 0)) do
            JR.put(l_clock, :start, JR.int64(JR.get(l_clock, :start) + JR.int64(JR.get(this, :sceneMillis) - JR.get(l_clock, :pausedAt))))
            JR.put(l_clock, :pausedAt, -1)
        end
        end
    end)
  end


  def jm_hasObjectTimer(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    (JR.call(JR.get(this, :objectTimers), :jm_containsKey, [JR.get(p_layer, :gdObject)]) && JR.call(JR.call(JR.get(this, :objectTimers), :jm_get, [JR.get(p_layer, :gdObject)]), :jm_containsKey, [p_name]))
  end


  def jm_objectTimerPaused(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    (__MODULE__.jm_hasObjectTimer(this, p_layer, p_name) && (JR.get(JR.call(JR.call(JR.get(this, :objectTimers), :jm_get, [JR.get(p_layer, :gdObject)]), :jm_get, [p_name]), :pausedAt) >= 0))
  end


  def jm_objectTimerReached(this, p_layer, p_name, p_seconds) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_hasObjectTimer(this, p_layer, p_name) do
            __MODULE__.jm_resetObjectTimer(this, p_layer, p_name)
            throw({:jreturn, false})
        end
        throw({:jreturn, (__MODULE__.jm_objectSeconds(this, p_layer, p_name) >= p_seconds)})
    end)
  end


  def jm_readObjectTimer(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    (if __MODULE__.jm_hasObjectTimer(this, p_layer, p_name), do: __MODULE__.jm_objectSeconds(this, p_layer, p_name), else: (0 * 1.0))
  end


  def jm_removeObjectTimer(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :objectTimers), :jm_containsKey, [JR.get(p_layer, :gdObject)]) do
            JR.call(JR.call(JR.get(this, :objectTimers), :jm_get, [JR.get(p_layer, :gdObject)]), :jm_remove, [p_name])
        end
    end)
  end


  def jm_objectSeconds(this, p_layer, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    ((JR.call(__MODULE__.jm_objectTimer(this, p_layer, p_name), :jm_elapsed, [JR.get(this, :sceneMillis)]) * 1.0) * 0.001)
  end


  def jm_sceneTime(this) do
    _ = this
    JR.get(this, :sceneMillis)
  end


  def jm_cursorMoving(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :cursorSampleFrame) != JR.get(this, :frameIndex)) do
            JR.put(this, :cursorSampleFrame, JR.get(this, :frameIndex))
            JR.put(this, :movedCursor, ((JR.get(this, :cursorX) != p_x) || (JR.get(this, :cursorY) != p_y)))
            JR.put(this, :cursorX, p_x)
            JR.put(this, :cursorY, p_y)
            if JR.get(this, :movedCursor) do
                JR.put(this, :lastCursorMotion, JR.get(this, :sceneMillis))
            end
        end
        throw({:jreturn, JR.get(this, :movedCursor)})
    end)
  end


  def jm_cursorStill(this, p_x, p_y, p_seconds) when is_integer(p_x) and is_integer(p_y) and is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    _ = this
    (!__MODULE__.jm_cursorMoving(this, p_x, p_y) && ((JR.int64(JR.get(this, :sceneMillis) - JR.get(this, :lastCursorMotion)) * 1.0) >= (p_seconds * 1000.0)))
  end


  def jm_afterSeconds(this, p_seconds, p_action) when is_number(p_seconds) do
    cond do
      JR.instance_of(p_action, J.Runnable) -> jm_afterSeconds__DLRunnable_2(this, p_seconds, p_action)
      true -> jm_afterSeconds__DLGDNode_2(this, p_seconds, p_action)
    end
  end

  # Java overload afterSeconds(DOUBLE seconds, GDNode action) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_afterSeconds__DLRunnable_2(this, p_seconds, p_action) when is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :deferred), :jm_add, [DeferredCall.jnew(JR.add(JR.get(this, :sceneMillis), max(0, JR.jround((p_seconds * 1000.0)))), p_action)])
    end)
  end

  def jm_afterSeconds__DLGDNode_2(this, p_seconds, p_action) when is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_afterSeconds(this, p_seconds, GDInstructionState_Anon_afterSeconds_1.jnew(p_action))
    end)
  end



  def jm_resumeDueCalls(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :ready, nil)
        JR.synchronized(this, fn ->
            if JR.call(JR.get(this, :deferred), :jm_isEmpty, []) do
                throw({:jreturn, nil})
            end
            JR.lset(f, :ready, J.ArrayList.jnew())
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.call(JR.get(this, :deferred), :jm_size, [])) end, fn -> nil end, fn ->
                if (JR.get(JR.call(JR.get(this, :deferred), :jm_get, [JR.lget(f, :i)]), :due) <= JR.get(this, :sceneMillis)) do
                    JR.call(JR.lget(f, :ready), :jm_add, [JR.call(JR.get(this, :deferred), :jm_remove, [JR.lget(f, :i)])])
                else
                    JR.lpostinc(f, :i, 1, :int32)
                end
            end)
        end)
        JR.jforeach(JR.lget(f, :ready), fn jitem -> JR.lset(f, :call, jitem) end, fn ->
            JR.call(JR.get(JR.lget(f, :call), :action), :jm_run, [])
        end)
    end)
  end


  def jm_removeTimer(this, p_timer) when (is_binary(p_timer) or is_nil(p_timer)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :timerStarts), :jm_remove, [p_timer])
        JR.call(JR.get(this, :pausedTimers), :jm_remove, [p_timer])
    end)
  end


  def jm_timerPaused(this, p_timer) when (is_binary(p_timer) or is_nil(p_timer)) do
    _ = this
    JR.call(JR.get(this, :pausedTimers), :jm_containsKey, [p_timer])
  end


  def jm_pauseTimer(this, p_timer, p_paused) when (is_binary(p_timer) or is_nil(p_timer)) and is_boolean(p_paused) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_paused do
            JR.call(JR.get(this, :pausedTimers), :jm_putIfAbsent, [p_timer, JR.get(this, :sceneMillis)])
        else
            if JR.call(JR.get(this, :pausedTimers), :jm_containsKey, [p_timer]) do
            l_duration = (JR.get(this, :sceneMillis) - JR.call(JR.get(this, :pausedTimers), :jm_remove, [p_timer]))
            JR.call(JR.get(this, :timerStarts), :jm_put, [p_timer, JR.add(JR.call(JR.get(this, :timerStarts), :jm_getOrDefault, [p_timer, 0]), l_duration)])
        end
        end
    end)
  end


  def jm_resetTimer(this, p_timer) when (is_binary(p_timer) or is_nil(p_timer)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pausedTimers), :jm_remove, [p_timer])
        JR.call(JR.get(this, :timerStarts), :jm_put, [p_timer, JR.get(this, :sceneMillis)])
    end)
  end


  def jm_repeatEvery(this, p_timer, p_interval) when (is_binary(p_timer) or is_nil(p_timer)) and is_number(p_interval) do
    p_interval = p_interval * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :timerStarts), :jm_putIfAbsent, [p_timer, JR.get(this, :sceneMillis)])
        if (__MODULE__.jm_timerSeconds(this, p_timer) < p_interval) do
            throw({:jreturn, false})
        end
        __MODULE__.jm_resetTimer(this, p_timer)
        throw({:jreturn, true})
    end)
  end


  def jm_timerSeconds(this, p_timer) when (is_binary(p_timer) or is_nil(p_timer)) do
    _ = this
    (((JR.call(JR.get(this, :pausedTimers), :jm_getOrDefault, [p_timer, JR.get(this, :sceneMillis)]) - JR.call(JR.get(this, :timerStarts), :jm_getOrDefault, [p_timer, 0]))) * 0.001)
  end


  def jm_recordFrame(this, p_now) when is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.call(JR.get(this, :frameTimes), :jm_isEmpty, []) && (p_now < JR.call(JR.get(this, :frameTimes), :jm_getLast, []))) do
            JR.call(JR.get(this, :frameTimes), :jm_clear, [])
        end
        l_duration = (if JR.call(JR.get(this, :frameTimes), :jm_isEmpty, []), do: 0, else: (p_now - JR.call(JR.get(this, :frameTimes), :jm_getFirst, [])))
        if (l_duration > 0) do
            JR.put(this, :framesPerSecond, JR.fdiv(((JR.call(JR.get(this, :frameTimes), :jm_size, []) * 1.0) * 1000.0), (l_duration * 1.0)))
        end
        JR.jwhile(fn -> (!JR.call(JR.get(this, :frameTimes), :jm_isEmpty, []) && (JR.call(JR.get(this, :frameTimes), :jm_getFirst, []) < JR.int64(p_now - 1000))) end, fn ->
            JR.call(JR.get(this, :frameTimes), :jm_removeFirst, [])
        end)
        JR.call(JR.get(this, :frameTimes), :jm_addLast, [p_now])
    end)
  end


  def jm_frameRate(this) do
    _ = this
    JR.get(this, :framesPerSecond)
  end


  def jm_showFrameRate(this, p_labels, p_prefix, p_decimals) when (is_binary(p_prefix) or is_nil(p_prefix)) and is_integer(p_decimals) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_factor = :math.pow(10, max(0, p_decimals))
        l_rounded = JR.fdiv(JR.jround((JR.get(this, :framesPerSecond) * l_factor)), l_factor)
        JR.lset(f, :value, (if (p_decimals <= 0), do: JR.str(JR.d2l(l_rounded)), else: JR.str(l_rounded)))
        if ((p_decimals > 0) && (JR.index_of(JR.lget(f, :value), ?.) >= 0)) do
            JR.jwhile(fn -> (((JR.string_length(JR.lget(f, :value)) - JR.index_of(JR.lget(f, :value), ?.)) - 1) < p_decimals) end, fn ->
                JR.lset(f, :value, JR.str(JR.lget(f, :value)) <> JR.str("0"))
            end)
        end
        l_text = JR.str(p_prefix) <> JR.str(JR.lget(f, :value))
        (jloop_n135306 = fn jloop_n135306, l_i ->
          if (l_i < JR.call(p_labels, :jm_size, [])) do
            l_label = JR.call(p_labels, :jm_get, [l_i])
            if !(l_text == JR.call(l_label, :jm_Text, [])) do
                JR.call(l_label, :jm_setText, [l_text])
            end
            jloop_n135306.(jloop_n135306, JR.int32(l_i + 1))
          end
        end
        jloop_n135306.(jloop_n135306, 0))
    end)
  end


  def jm_frameIndex(this) do
    _ = this
    JR.get(this, :frameIndex)
  end


  def jm_beginFrame(this, p_elapsed) when is_integer(p_elapsed) do
    _ = this
    __MODULE__.jm_beginFrame(this, p_elapsed, 0)
  end


  def jm_beginFrame(this, p_elapsed, p_minimumFPS) when is_integer(p_elapsed) and is_integer(p_minimumFPS) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.postinc(this, :frameIndex, 1, :int64)
        JR.put(this, :dialogueDelta, (max(0, min(p_elapsed, 100)) / 1000.0))
        JR.jforeach(JR.get(this, :viewControls), fn jitem -> JR.lset(f, :control, jitem) end, fn ->
            JR.call(JR.get(JR.lget(f, :control), :viewControl), :jm_beginFrame, [])
        end)
        JR.put(this, :sampled, false)
        JR.call(JR.get(this, :layerDeltas), :jm_clear, [])
        l_bounded = (if (p_minimumFPS > 0), do: min(p_elapsed, JR.fdiv(1000.0, (p_minimumFPS * 1.0))), else: p_elapsed)
        l_scaled = ((l_bounded * JR.get(this, :timeScale)) + JR.get(this, :sceneRemainder))
        l_delta = JR.d2l(l_scaled)
        JR.put(this, :sceneRemainder, (l_scaled - (l_delta * 1.0)))
        JR.put(this, :sceneMillis, JR.int64(JR.get(this, :sceneMillis) + l_delta))
        JR.call(JR.get(this, :vibration), :jm_advance, [p_elapsed])
        JR.call(GDInstructionState.jstatic_orientationSource(), :jm_update, [this, JR.get(this, :orientationListening)])
        __MODULE__.jm_keyboardOrientation(this, p_elapsed)
        throw({:jreturn, l_delta})
    end)
  end


  def jm_layerDelta(this, p_layer, p_elapsed) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_elapsed) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :layerTimeScale), :jm_containsKey, [p_layer]) do
            throw({:jreturn, p_elapsed})
        end
        if !JR.call(JR.get(this, :layerDeltas), :jm_containsKey, [p_layer]) do
            l_scaled = JR.add(((p_elapsed * 1.0) * JR.call(JR.get(this, :layerTimeScale), :jm_get, [p_layer])), JR.call(JR.get(this, :layerRemainders), :jm_getOrDefault, [p_layer, 0.0]))
            l_delta = JR.d2l(l_scaled)
            JR.call(JR.get(this, :layerRemainders), :jm_put, [p_layer, (l_scaled - (l_delta * 1.0))])
            JR.call(JR.get(this, :layerDeltas), :jm_put, [p_layer, l_delta])
        end
        throw({:jreturn, JR.d2l(JR.call(JR.get(this, :layerDeltas), :jm_get, [p_layer]))})
    end)
  end


  def jm_open(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(GDPointer.jm_getInstance(), :jm_watchButtons, [])
        JR.put(this, :sceneStarted, !JR.get(this, :opened))
        JR.put(this, :resumed, JR.get(this, :opened))
        JR.put(this, :opened, true)
    end)
  end


  def jm_flash(this, p_layer, p_behavior, p_kind, p_period) when (is_binary(p_behavior) or is_nil(p_behavior)) and (is_binary(p_kind) or is_nil(p_kind)) and is_number(p_period) do
    p_period = p_period * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :flashes), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :flashes), :jm_put, [p_layer, J.HashMap.jnew()])
        end
        l_group = JR.call(JR.get(this, :flashes), :jm_get, [p_layer])
        if !JR.call(l_group, :jm_containsKey, [p_behavior]) do
            JR.call(l_group, :jm_put, [p_behavior, GDFlash.jnew(p_kind, p_period)])
        end
        throw({:jreturn, JR.call(l_group, :jm_get, [p_behavior])})
    end)
  end


  def jm_updateFlash(this, p_layer, p_behavior, p_kind, p_period, p_delta) when (is_binary(p_behavior) or is_nil(p_behavior)) and (is_binary(p_kind) or is_nil(p_kind)) and is_number(p_period) and is_integer(p_delta) do
    p_period = p_period * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_flash(this, p_layer, p_behavior, p_kind, p_period), :jm_step, [p_layer, this, p_delta])
    end)
  end


  def jm_childKeys(this, p_scene, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    _ = this
    JR.call(JR.get(this, :variables), :jm_childKeys, [p_scene, p_path])
  end


  def jm_bindNestedChild(this, p_scene, p_path, p_key, p_keyVariable, p_valueVariable) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_keyVariable) or is_nil(p_keyVariable)) and (is_binary(p_valueVariable) or is_nil(p_valueVariable)) do
    _ = this
    __MODULE__.jm_bindChild(this, p_scene, JR.call(JR.get(this, :variables), :jm_get, [p_scene, p_path]), p_key, p_keyVariable, p_valueVariable)
  end


  def jm_structureKeys(this, p_structure, p_declared) do
    _ = this
    JR.call(JR.get(this, :variables), :jm_structureKeys, [p_structure, p_declared])
  end


  def jm_childCount(this, p_scene, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    JR.call(JR.get(this, :variables), :jm_count, [p_scene, p_name])
  end


  def jm_bindArrayChild(this, p_scene, p_name, p_index, p_keyVariable, p_valueVariable) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_index) and (is_binary(p_keyVariable) or is_nil(p_keyVariable)) and (is_binary(p_valueVariable) or is_nil(p_valueVariable)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_children = JR.call(JR.get(this, :variables), :jm_get, [p_scene, p_name])
        l_key = JR.str(p_index)
        if !JR.call(JR.get(this, :variables), :jm_has, [l_children, l_key]) do
            throw({:jreturn, false})
        end
        if !(p_keyVariable == "") do
            JR.call(JR.get(this, :variables), :jm_set, [p_scene, p_keyVariable, p_index])
        end
        if !(p_valueVariable == "") do
            JR.call(JR.get(this, :variables), :jm_set, [p_scene, p_valueVariable, JR.call(JR.get(this, :variables), :jm_get, [l_children, l_key])])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_bindChild(this, p_scene, p_structure, p_key, p_keyVariable, p_valueVariable) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_keyVariable) or is_nil(p_keyVariable)) and (is_binary(p_valueVariable) or is_nil(p_valueVariable)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :variables), :jm_has, [p_structure, p_key]) do
            throw({:jreturn, false})
        end
        JR.call(JR.get(this, :variables), :jm_set, [p_scene, p_keyVariable, p_key])
        JR.call(JR.get(this, :variables), :jm_set, [p_scene, p_valueVariable, JR.call(JR.get(this, :variables), :jm_get, [p_structure, p_key])])
        throw({:jreturn, true})
    end)
  end


  def jm_hasPhysics(this) do
    _ = this
    !JR.call(JR.get(this, :worlds), :jm_isEmpty, [])
  end


  def jm_jointConnector(this, p_marker) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :jointConnectors), :jm_containsKey, [p_marker]) do
            JR.call(JR.get(this, :jointConnectors), :jm_put, [p_marker, GDJointConnector.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :jointConnectors), :jm_get, [p_marker])})
    end)
  end


  def jm_placeExternalLayout(this, p_scene, p_game, p_layout, p_x, p_y) when (is_binary(p_x) or is_nil(p_x)) and (is_binary(p_y) or is_nil(p_y)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_priorX = JR.get(this, :externalX)
        l_priorY = JR.get(this, :externalY)
        try do
            JR.put(this, :externalX, JR.int32(JR.jround(__MODULE__.jm_readDecimal(this, p_scene, p_game, p_x))))
            JR.put(this, :externalY, JR.int32(JR.jround(__MODULE__.jm_readDecimal(this, p_scene, p_game, p_y))))
            JR.call(p_layout, :jm_process, [])
        after
            JR.put(this, :externalX, l_priorX)
            JR.put(this, :externalY, l_priorY)
        end
    end)
  end


  def jm_offsetExternalObject(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_anyType, :jm_setX, [JR.int32(JR.call(p_anyType, :jm_X, []) + JR.get(this, :externalX))])
        JR.call(p_anyType, :jm_setY, [JR.int32(JR.call(p_anyType, :jm_Y, []) + JR.get(this, :externalY))])
    end)
  end


  def jm_physics(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :worlds), :jm_isEmpty, []) do
            JR.call(JR.get(this, :worlds), :jm_add, [GDPhysicsWorld.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :worlds), :jm_get, [0])})
    end)
  end


  def jm_physicsCoordinate(this, p_layer, p_point, p_horizontal) when is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pixel = (if p_horizontal, do: JR.call(p_point, :jm_getX, []), else: JR.call(p_point, :jm_getY, []))
        l_origin = (if p_horizontal, do: JR.get(p_layer, :viewOriginX), else: JR.get(p_layer, :viewOriginY))
        if (JR.get(p_layer, :viewZoom) == 1.0) do
            throw({:jreturn, (JR.int32(l_origin + l_pixel) * 1.0)})
        end
        l_util = GDUtil.jm_getInstance()
        l_center = ((((if p_horizontal, do: JR.call(l_util, :jm_SceneWindowWidth, []), else: JR.call(l_util, :jm_SceneWindowHeight, []))) * 1.0) * 0.5)
        throw({:jreturn, (((l_origin * 1.0) + l_center) + JR.fdiv((((l_pixel * 1.0) - l_center)), JR.get(p_layer, :viewZoom)))})
    end)
  end


  def jm_physicsPress(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :touchStarts), fn jitem -> JR.lset(f, :id, jitem) end, fn ->
            if !JR.call(JR.get(this, :touchPoints), :jm_containsKey, [JR.lget(f, :id)]) do
                throw(:jcontinue)
            end
            l_start = JR.call(JR.get(this, :pressedPoints), :jm_get, [JR.lget(f, :id)])
            l_x = JR.int32(JR.jround(__MODULE__.jm_physicsCoordinate(this, p_layer, l_start, true)))
            l_y = JR.int32(JR.jround(__MODULE__.jm_physicsCoordinate(this, p_layer, l_start, false)))
            if __MODULE__.jm_inside(this, p_layer, l_x, l_y) do
                throw({:jreturn, JR.lget(f, :id)})
            end
        end)
        throw({:jreturn, GDInstructionState.jstatic_NO_PHYSICS_POINTER()})
    end)
  end


  def jm_physicsHeld(this, p_id) when is_integer(p_id) do
    _ = this
    JR.call(JR.get(this, :touchPoints), :jm_containsKey, [p_id])
  end


  def jm_physicsPointer(this, p_layer, p_id, p_start, p_horizontal) when is_integer(p_id) and is_boolean(p_start) and is_boolean(p_horizontal) do
    _ = this
    __MODULE__.jm_physicsCoordinate(this, p_layer, (if p_start, do: JR.call(JR.get(this, :pressedPoints), :jm_get, [p_id]), else: JR.call(JR.get(this, :touchPoints), :jm_get, [p_id])), p_horizontal)
  end


  def jm_pointerReleased(this, p_button) when (is_binary(p_button) or is_nil(p_button)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_code = (if JR.call("Right", :jm_equalsIgnoreCase, [p_button]), do: 3, else: (if JR.call("Middle", :jm_equalsIgnoreCase, [p_button]), do: 2, else: 1))
        throw({:jreturn, (__MODULE__.jm_hasTouchEnded(this) && (JR.get(this, :pressedButton) == l_code))})
    end)
  end


  def jm_followAxis(p_current, p_desired, p_rate, p_elapsed) when is_number(p_current) and is_number(p_desired) and is_number(p_rate) and is_integer(p_elapsed) do
    p_current = p_current * 1.0
    p_desired = p_desired * 1.0
    p_rate = p_rate * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_speed = max(0, min(1, p_rate))
        throw({:jreturn, (p_desired + (((p_current - p_desired)) * :math.pow((1.0 - l_speed), ((p_elapsed * 1.0) * 0.001))))})
    end)
  end


  def jm_worldImage(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :worldImages), :jm_containsKey, [p_resource]) do
            JR.call(JR.get(this, :worldImages), :jm_put, [p_resource, JR.afrom([GDWorldImage.jnew(p_resource)])])
        end
        throw({:jreturn, JR.call(JR.get(this, :worldImages), :jm_get, [p_resource])})
    end)
  end


  def jm_spriteEffect(this, p_layer, p_resource, p_name, p_type, p_size, p_color) when (is_binary(p_resource) or is_nil(p_resource)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) and is_number(p_size) and (is_binary(p_color) or is_nil(p_color)) do
    p_size = p_size * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_base = __MODULE__.jm_worldImage(this, p_resource)
        if !(JR.call(__MODULE__.jm_effects(this, p_layer), :jm_getOrDefault, [p_name, "false"]) == "true") do
            JR.rput(p_layer, :worldImage, l_base)
            throw({:jreturn, nil})
        end
        l_key = JR.str(p_resource) <> "/" <> JR.str(p_type) <> "/" <> JR.str(p_size) <> "/" <> JR.str(p_color)
        if !JR.call(JR.get(this, :worldImages), :jm_containsKey, [l_key]) do
            JR.call(JR.get(this, :worldImages), :jm_put, [l_key, JR.afrom([JR.call(JR.aget(l_base, 0), :jm_filter, [p_type, JR.int32(JR.jround(p_size)), GDInstruction.jm_tintColor(p_color)])])])
        end
        JR.rput(p_layer, :worldImage, JR.call(JR.get(this, :worldImages), :jm_get, [l_key]))
    end)
  end


  def jm_limitFollow(this, p_layer, p_left, p_top, p_right, p_bottom, p_width, p_height) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_left) and is_integer(p_top) and is_integer(p_right) and is_integer(p_bottom) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :followLimits), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :followLimits), :jm_put, [p_layer, JR.anew(7, 0, "I")])
        end
        l_limits = JR.call(JR.get(this, :followLimits), :jm_get, [p_layer])
        JR.aset(l_limits, 0, p_left)
        JR.aset(l_limits, 1, p_top)
        JR.aset(l_limits, 2, p_right)
        JR.aset(l_limits, 3, p_bottom)
        JR.aset(l_limits, 4, p_width)
        JR.aset(l_limits, 5, p_height)
        JR.aset(l_limits, 6, JR.int32(JR.get(this, :frameIndex)))
    end)
  end


  def jm_projectedOrigin(this, p_layer, p_horizontal) when (is_binary(p_layer) or is_nil(p_layer)) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :followedViews), :jm_containsKey, [p_layer]) do
            throw({:jreturn, 0})
        end
        throw({:jreturn, (if p_horizontal, do: __MODULE__.jm_cameraLeft(this, p_layer), else: __MODULE__.jm_cameraTop(this, p_layer))})
    end)
  end


  def jm_follow(this, p_layers, p_halfWidth, p_halfHeight, p_elapsed, p_horizontal, p_vertical, p_offsetX, p_offsetY, p_left, p_right, p_up, p_down) when is_integer(p_halfWidth) and is_integer(p_halfHeight) and is_integer(p_elapsed) and is_boolean(p_horizontal) and is_boolean(p_vertical) and is_number(p_offsetX) and is_number(p_offsetY) and is_number(p_left) and is_number(p_right) and is_number(p_up) and is_number(p_down) do
    p_offsetX = p_offsetX * 1.0
    p_offsetY = p_offsetY * 1.0
    p_left = p_left * 1.0
    p_right = p_right * 1.0
    p_up = p_up * 1.0
    p_down = p_down * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_layers, :jm_size, []) == 0) do
            throw({:jreturn, nil})
        end
        l_target = JR.call(p_layers, :jm_get, [0])
        l_name = JR.get(JR.get(l_target, :gdObject), :gdLayerName)
        l_x = (if p_horizontal, do: (((JR.call(JR.get(l_target, :gdObject), :jm_CenterX, []) * 1.0) + p_offsetX) - (p_halfWidth * 1.0)), else: (0 * 1.0))
        l_y = (if p_vertical, do: (((JR.call(JR.get(l_target, :gdObject), :jm_CenterY, []) * 1.0) + p_offsetY) - (p_halfHeight * 1.0)), else: (0 * 1.0))
        if !JR.call(JR.get(this, :followedViews), :jm_containsKey, [l_name]) do
            JR.call(JR.get(this, :followedViews), :jm_put, [l_name, JR.afloats([l_x, l_y])])
        end
        l_view = JR.call(JR.get(this, :followedViews), :jm_get, [l_name])
        JR.aset(l_view, 0, GDInstructionState.jm_followAxis(JR.aget(l_view, 0), l_x, (if (JR.aget(l_view, 0) > l_x), do: p_left, else: p_right), p_elapsed))
        JR.aset(l_view, 1, GDInstructionState.jm_followAxis(JR.aget(l_view, 1), l_y, (if (JR.aget(l_view, 1) > l_y), do: p_up, else: p_down), p_elapsed))
        if (JR.call(JR.get(this, :followLimits), :jm_containsKey, [l_name]) && (JR.aget(JR.call(JR.get(this, :followLimits), :jm_get, [l_name]), 6) == JR.int32(JR.get(this, :frameIndex)))) do
            l_limits = JR.call(JR.get(this, :followLimits), :jm_get, [l_name])
            JR.aset(l_view, 0, (GDInstruction.jm_clamp(JR.int32(JR.jround(JR.aget(l_view, 0))), JR.aget(l_limits, 0), JR.aget(l_limits, 2), JR.aget(l_limits, 4)) * 1.0))
            JR.aset(l_view, 1, (GDInstruction.jm_clamp(JR.int32(JR.jround(JR.aget(l_view, 1))), JR.aget(l_limits, 1), JR.aget(l_limits, 3), JR.aget(l_limits, 5)) * 1.0))
        end
        __MODULE__.jm_projectView(this, l_name, JR.int32(JR.jround(JR.aget(l_view, 0))), JR.int32(JR.jround(JR.aget(l_view, 1))))
    end)
  end


  def jm_easeView(this, p_name, p_left, p_top, p_targetZoom, p_ratio) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_left) and is_number(p_top) and is_number(p_targetZoom) and is_number(p_ratio) do
    p_left = p_left * 1.0
    p_top = p_top * 1.0
    p_targetZoom = p_targetZoom * 1.0
    p_ratio = p_ratio * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :groupCamera, true)
        if !JR.call(JR.get(this, :followedViews), :jm_containsKey, [p_name]) do
            JR.call(JR.get(this, :followedViews), :jm_put, [p_name, JR.afloats([(__MODULE__.jm_cameraLeft(this, p_name) * 1.0), (__MODULE__.jm_cameraTop(this, p_name) * 1.0)])])
        end
        l_view = JR.call(JR.get(this, :followedViews), :jm_get, [p_name])
        JR.aset(l_view, 0, (JR.aget(l_view, 0) + (((p_left - JR.aget(l_view, 0))) * p_ratio)))
        JR.aset(l_view, 1, (JR.aget(l_view, 1) + (((p_top - JR.aget(l_view, 1))) * p_ratio)))
        __MODULE__.jm_projectView(this, p_name, JR.int32(JR.jround(JR.aget(l_view, 0))), JR.int32(JR.jround(JR.aget(l_view, 1))))
        l_zoom = __MODULE__.jm_cameraZoom(this, p_name)
        __MODULE__.jm_setCameraZoom(this, p_name, (l_zoom + (((p_targetZoom - l_zoom)) * p_ratio)))
    end)
  end


  def jm_centerWorldView(this, p_name, p_x, p_y) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :followedViews), :jm_containsKey, [p_name]) do
            JR.call(JR.get(this, :followedViews), :jm_put, [p_name, JR.anew(2, 0.0, "D")])
        end
        l_view = JR.call(JR.get(this, :followedViews), :jm_get, [p_name])
        JR.aset(l_view, 0, (p_x * 1.0))
        JR.aset(l_view, 1, (p_y * 1.0))
        __MODULE__.jm_projectView(this, p_name, p_x, p_y)
    end)
  end


  def jm_projectView(this, p_name, p_originX, p_originY) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_originX) and is_integer(p_originY) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :cameraX), :jm_put, [p_name, p_originX])
        JR.call(JR.get(this, :cameraY), :jm_put, [p_name, p_originY])
        (jloop_n147646 = fn jloop_n147646, l_index ->
          if (l_index < JR.call(JR.get(this, :layerManager), :jm_getSize, [])) do
            if JR.instance_of(JR.call(JR.get(this, :layerManager), :jm_getLayerAt, [l_index]), GDGameLayer) do
                l_item = JR.call(JR.get(this, :layerManager), :jm_getLayerAt, [l_index])
                if (p_name == JR.get(JR.get(l_item, :gdObject), :gdLayerName)) do
                    JR.put(l_item, :viewOriginX, p_originX)
                    JR.put(l_item, :viewOriginY, p_originY)
                    if JR.call(JR.get(this, :dungeonLayers), :jm_contains, [p_name]) do
                        JR.put(l_item, :viewZoom, __MODULE__.jm_cameraZoom(this, p_name))
                    end
                end
            end
            jloop_n147646.(jloop_n147646, JR.int32(l_index + 1))
          end
        end
        jloop_n147646.(jloop_n147646, 0))
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.postinc(this, :frameIndex, 1, :int64)
        JR.call(JR.get(this, :touchSticks), :jm_clear, [])
        JR.put(this, :initialDepthChecked, false)
        JR.put(this, :initialDepthPending, false)
        JR.put(this, :selectorStart, -1)
        JR.call(JR.get(this, :quests), :jm_reset, [])
        JR.call(JR.get(this, :orbits), :jm_clear, [])
        JR.call(JR.get(this, :sceneFractions), :jm_clear, [])
        JR.call(JR.get(this, :attachments), :jm_clear, [])
        JR.call(JR.get(this, :oscillations), :jm_clear, [])
        JR.rput(JR.get(this, :objectSwipe), :enabled, false)
        JR.rput(JR.get(this, :objectSwipe), :active, false)
        JR.put(JR.get(this, :objectSwipe), :endFrame, -1)
        JR.call(JR.get(this, :attracted), :jm_clear, [])
        JR.rput(JR.get(this, :swipe), :enabled, false)
        JR.rput(JR.get(this, :swipe), :active, false)
        JR.put(JR.get(this, :swipe), :endFrame, -1)
        JR.rput(JR.get(this, :swipe), :start, 0)
        JR.rput(JR.get(this, :swipe), :end, 0)
        JR.rput(JR.get(this, :swipe), :x, JR.rput(JR.get(this, :swipe), :lastX, 0))
        JR.rput(JR.get(this, :swipe), :y, JR.rput(JR.get(this, :swipe), :lastY, 0))
        JR.rput(JR.get(this, :swipe), :layer, "")
        JR.put(this, :groupCamera, false)
        JR.call(JR.get(this, :followedViews), :jm_clear, [])
        JR.call(JR.get(this, :followLimits), :jm_clear, [])
        JR.call(JR.get(this, :worldImages), :jm_clear, [])
        JR.call(JR.get(this, :noise), :jm_setSeed, [0])
        JR.call(JR.get(this, :noiseFrequencies), :jm_clear, [])
        JR.call(JR.get(this, :noiseOctaves), :jm_clear, [])
        JR.call(JR.get(this, :fieldPaths), :jm_clear, [])
        JR.call(JR.get(this, :strokeLayers), :jm_clear, [])
        JR.call(JR.get(this, :noisePersistence), :jm_clear, [])
        JR.call(JR.get(this, :noiseLacunarity), :jm_clear, [])
        JR.put(this, :cameraPitch, 0.0)
        JR.put(this, :cameraYaw, 0.0)
        JR.put(this, :hasViewRay, false)
        JR.call(JR.get(this, :switches), :jm_clear, [])
        JR.call(JR.get(this, :previousSwitches), :jm_clear, [])
        JR.rput(this, :selectedTool, "None")
        JR.call(JR.get(this, :shadows), :jm_clear, [])
        JR.call(JR.get(this, :panelControls), :jm_reset, [])
        JR.call(JR.get(this, :joystickPads), :jm_clear, [])
        JR.call(JR.get(this, :stickAngles), :jm_clear, [])
        JR.call(JR.get(this, :eventForces), :jm_reset, [])
        JR.call(JR.get(this, :sliderValues), :jm_clear, [])
        JR.call(JR.get(this, :sliderMaximum), :jm_clear, [])
        JR.call(JR.get(this, :controlPointers), :jm_clear, [])
        JR.call(JR.get(this, :viewControls), :jm_clear, [])
        JR.put(this, :sampled, false)
        JR.call(JR.get(this, :disabledBehaviors), :jm_clear, [])
        JR.call(JR.get(this, :lights), :jm_reset, [])
        JR.call(JR.get(this, :topDown), :jm_reset, [])
        JR.call(JR.get(this, :roomCamera), :jm_reset, [])
        JR.call(JR.get(this, :unitSelection), :jm_reset, [])
        JR.call(JR.get(this, :sliderNumbers), :jm_clear, [])
        JR.call(JR.get(this, :paths), :jm_clear, [])
        JR.call(JR.get(this, :navigation), :jm_clear, [])
        JR.call(JR.get(this, :spritePoints), :jm_clear, [])
        JR.call(JR.get(this, :reflections), :jm_clear, [])
        JR.call(JR.get(this, :releasedGroups), :jm_clear, [])
        JR.call(JR.get(this, :stacks), :jm_clear, [])
        JR.call(JR.get(this, :dialogs), :jm_clear, [])
        JR.call(JR.get(this, :bombCandidates), :jm_clear, [])
        JR.call(JR.get(this, :flipNames), :jm_clear, [])
        JR.call(JR.get(this, :flashes), :jm_clear, [])
        JR.call(JR.get(this, :platforms), :jm_reset, [])
        JR.call(JR.get(this, :hedgehog), :jm_reset, [])
        JR.call(JR.get(this, :worlds), :jm_clear, [])
        JR.postinc(this, :generation, 1, :int32)
        JR.put(this, :opened, false)
        JR.put(this, :resumed, false)
        JR.put(this, :touchStarted, false)
        JR.call(JR.get(this, :touchStarts), :jm_clear, [])
        JR.call(JR.get(this, :touchEnds), :jm_clear, [])
        JR.call(JR.get(this, :dropped), :jm_clear, [])
        JR.call(JR.get(this, :eventNumbers), :jm_clear, [])
        JR.call(JR.get(this, :clickStarts), :jm_clear, [])
        JR.call(JR.get(this, :clickEnds), :jm_clear, [])
        JR.rput(this, :clickedObject, "")
        JR.put(this, :timeScale, 1.0)
        JR.call(JR.get(this, :drags), :jm_clear, [])
        JR.call(JR.get(this, :dragOrigins), :jm_clear, [])
        JR.call(JR.get(this, :dragReturns), :jm_clear, [])
        JR.call(JR.get(this, :cancelledDrags), :jm_clear, [])
        JR.call(JR.get(this, :touchPoints), :jm_clear, [])
        JR.call(JR.get(this, :relativePointer), :jm_reset, [])
        JR.call(JR.get(this, :down), :jm_clear, [])
        JR.call(JR.get(this, :heldEvents), :jm_clear, [])
        JR.call(JR.get(this, :pressed), :jm_clear, [])
        JR.call(JR.get(this, :released), :jm_clear, [])
        JR.call(JR.get(this, :releasedControllers), :jm_clear, [])
        JR.call(JR.get(this, :controllerPresses), :jm_clear, [])
        JR.call(JR.get(this, :controllerReleases), :jm_clear, [])
        JR.call(JR.get(this, :heldButtons), :jm_clear, [])
        JR.call(JR.get(this, :controllerDown), :jm_clear, [])
        JR.put(this, :sceneStarted, false)
        JR.jforeach(JR.call(JR.get(this, :originalColors), :jm_keySet, []), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            JR.rput(JR.get(JR.lget(f, :layer), :gdObject), :basicColor, JR.call(JR.get(this, :originalColors), :jm_get, [JR.lget(f, :layer)]))
            JR.call(JR.lget(f, :layer), :jm_setBasicColor, [JR.get(JR.get(JR.lget(f, :layer), :gdObject), :basicColor)])
        end)
        JR.call(JR.get(this, :originalColors), :jm_clear, [])
        JR.call(JR.get(this, :effects), :jm_clear, [])
        JR.call(JR.get(this, :cameraZooms), :jm_clear, [])
        JR.call(JR.get(this, :dungeonLayers), :jm_clear, [])
        JR.call(JR.get(this, :layersVisible), :jm_clear, [])
        JR.call(JR.get(this, :spawners), :jm_clear, [])
        JR.call(JR.get(this, :linkMotion), :jm_clear, [])
        JR.call(JR.get(this, :cameraAngles), :jm_clear, [])
        JR.call(JR.get(this, :cameraX), :jm_clear, [])
        JR.call(JR.get(this, :cameraY), :jm_clear, [])
        JR.call(JR.get(this, :tweens), :jm_clear, [])
        JR.call(JR.get(this, :layerTimeScale), :jm_clear, [])
        JR.call(JR.get(this, :layerDeltas), :jm_clear, [])
        JR.call(JR.get(this, :layerRemainders), :jm_clear, [])
        JR.put(this, :sceneRemainder, 0.0)
        __MODULE__.jm_listenForOrientation(this, false)
        JR.call(JR.get(this, :saves), :jm_clear, [])
        JR.call(JR.get(this, :flock), :jm_clear, [])
        JR.call(JR.get(this, :titleClicks), :jm_clear, [])
        JR.call(JR.get(this, :vibration), :jm_stop, [])
        JR.put(this, :sceneMillis, 0)
        JR.call(JR.get(this, :jointConnectors), :jm_clear, [])
        JR.put(this, :cursorSampleFrame, -1)
        JR.put(this, :lastCursorMotion, 0)
        JR.put(this, :cursorX, 0)
        JR.put(this, :cursorY, 0)
        JR.call(JR.get(this, :frameTimes), :jm_clear, [])
        JR.put(this, :framesPerSecond, 0.0)
        JR.synchronized(this, fn ->
            JR.call(JR.get(this, :deferred), :jm_clear, [])
        end)
        JR.call(JR.get(this, :timerStarts), :jm_clear, [])
        JR.call(JR.get(this, :pausedTimers), :jm_clear, [])
        JR.call(JR.get(this, :pressedPoints), :jm_clear, [])
        JR.call(JR.get(this, :objectTimers), :jm_clear, [])
        JR.call(JR.get(this, :storage), :jm_clear, [])
        JR.call(JR.get(this, :fades), :jm_clear, [])
        JR.call(JR.get(this, :responses), :jm_clear, [])
        JR.call(JR.get(this, :variables), :jm_reset, [])
    end)
  end


  def jm_polledLetterMask(this) do
    _ = this
    JR.get(this, :polledLetters)
  end


  def jm_lastPressedKey(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :polledLetters, JR.int32((JR.int32(Bitwise.bsl(1, 26))) - 1))
        if !JR.get(this, :keySeen) do
            throw({:jreturn, ""})
        end
        if (JR.get(this, :lastPressedCode) == MidpCanvas.jstatic_UP()) do
            throw({:jreturn, "Up"})
        end
        if (JR.get(this, :lastPressedCode) == MidpCanvas.jstatic_DOWN()) do
            throw({:jreturn, "Down"})
        end
        if (JR.get(this, :lastPressedCode) == MidpCanvas.jstatic_LEFT()) do
            throw({:jreturn, "Left"})
        end
        if (JR.get(this, :lastPressedCode) == MidpCanvas.jstatic_RIGHT()) do
            throw({:jreturn, "Right"})
        end
        if (JR.get(this, :lastPressedCode) == 32) do
            throw({:jreturn, "Space"})
        end
        if (JR.get(ABToGBUtil.jm_getInstance(), :abCanvas) != nil) do
            try do
                throw({:jreturn, JR.call(JR.get(ABToGBUtil.jm_getInstance(), :abCanvas), :jm_getKeyName, [JR.get(this, :lastPressedCode)])})
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :unmapped, jexception)
                nil
                        true -> throw({:jexception, jexception})
                    end
            end
        end
        throw({:jreturn, JR.char_str(JR.char16(JR.get(this, :lastPressedCode)))})
    end)
  end


  def jm_gamepadButtonState(this, p_player, p_controller, p_layout, p_button, p_id, p_held) when is_integer(p_player) and (is_binary(p_controller) or is_nil(p_controller)) and (is_binary(p_layout) or is_nil(p_layout)) and (is_binary(p_button) or is_nil(p_button)) and is_integer(p_id) and is_boolean(p_held) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_held do
            __MODULE__.jm_gamepadButton(this, p_player, p_controller, p_layout, p_button, p_id)
        else
            if (JR.call(JR.get(this, :controllerDown), :jm_containsKey, [p_player]) && JR.call(JR.call(JR.get(this, :controllerDown), :jm_get, [p_player]), :jm_remove, [p_id])) do
            JR.call(JR.get(this, :releasedControllers), :jm_add, [p_player])
            JR.call(JR.call(JR.get(this, :heldButtons), :jm_get, [p_player]), :jm_remove, [p_button])
            if !JR.call(JR.get(this, :controllerReleases), :jm_containsKey, [p_player]) do
                JR.call(JR.get(this, :controllerReleases), :jm_put, [p_player, J.HashSet.jnew()])
            end
            JR.call(JR.call(JR.get(this, :controllerReleases), :jm_get, [p_player]), :jm_add, [p_button])
        end
        end
    end)
  end


  def jm_gamepadCount(this) do
    _ = this
    JR.call(JR.get(this, :controllerNames), :jm_size, [])
  end


  def jm_buttonHeld(this, p_player, p_button) when is_integer(p_player) and (is_binary(p_button) or is_nil(p_button)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (JR.call(JR.get(this, :heldButtons), :jm_containsKey, [p_player]) && ((if (p_button == ""), do: !JR.call(JR.call(JR.get(this, :heldButtons), :jm_get, [p_player]), :jm_isEmpty, []), else: JR.call(JR.call(JR.get(this, :heldButtons), :jm_get, [p_player]), :jm_contains, [p_button]))))})
    end)
  end


  def jm_buttonReleased(this, p_player, p_button) when is_integer(p_player) and (is_binary(p_button) or is_nil(p_button)) do
    _ = this
    (JR.call(JR.get(this, :controllerReleases), :jm_containsKey, [p_player]) && JR.call(JR.call(JR.get(this, :controllerReleases), :jm_get, [p_player]), :jm_contains, [p_button]))
  end


  def jm_stick(this, p_player, p_name, p_angle) when is_integer(p_player) and (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = (__MODULE__.jm_axisValue(this, p_player, p_name, "Horizontal") * 1.0)
        l_y = (__MODULE__.jm_axisValue(this, p_player, p_name, "Vertical") * 1.0)
        throw({:jreturn, (if p_angle, do: ((:math.atan2(l_y, l_x)) * (180.0 / :math.pi())), else: min(1, :math.sqrt(((l_x * l_x) + (l_y * l_y)))))})
    end)
  end


  def jm_anyGamepadButtonReleased(this, p_player) when is_integer(p_player) do
    _ = this
    JR.call(JR.get(this, :releasedControllers), :jm_contains, [p_player])
  end


  def jm_gamepadJustPressed(this, p_player, p_button) when is_integer(p_player) and (is_binary(p_button) or is_nil(p_button)) do
    _ = this
    (JR.call(JR.get(this, :controllerPresses), :jm_containsKey, [p_player]) && JR.call(JR.call(JR.get(this, :controllerPresses), :jm_get, [p_player]), :jm_contains, [p_button]))
  end


  def jm_gamepadButton(this, p_player, p_controller, p_layout, p_button, p_id) when is_integer(p_player) and (is_binary(p_controller) or is_nil(p_controller)) and (is_binary(p_layout) or is_nil(p_layout)) and (is_binary(p_button) or is_nil(p_button)) and is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_gamepadButton(this, p_player, p_controller, p_layout, p_button)
        JR.call(JR.get(this, :lastButtonIds), :jm_put, [p_player, p_id])
        if !JR.call(JR.get(this, :controllerDown), :jm_containsKey, [p_player]) do
            JR.call(JR.get(this, :controllerDown), :jm_put, [p_player, J.HashSet.jnew()])
        end
        if JR.call(JR.call(JR.get(this, :controllerDown), :jm_get, [p_player]), :jm_add, [p_id]) do
            if !JR.call(JR.get(this, :heldButtons), :jm_containsKey, [p_player]) do
                JR.call(JR.get(this, :heldButtons), :jm_put, [p_player, J.HashSet.jnew()])
            end
            JR.call(JR.call(JR.get(this, :heldButtons), :jm_get, [p_player]), :jm_add, [p_button])
            if !JR.call(JR.get(this, :controllerPresses), :jm_containsKey, [p_player]) do
                JR.call(JR.get(this, :controllerPresses), :jm_put, [p_player, J.HashSet.jnew()])
            end
            JR.call(JR.call(JR.get(this, :controllerPresses), :jm_get, [p_player]), :jm_add, [p_button])
        end
    end)
  end


  def jm_lastButtonId(this, p_player) when is_integer(p_player) do
    _ = this
    JR.call(JR.get(this, :lastButtonIds), :jm_getOrDefault, [p_player, -1])
  end


  def jm_gamepadStick(this, p_player, p_controller, p_right, p_x, p_y) when is_integer(p_player) and (is_binary(p_controller) or is_nil(p_controller)) and is_boolean(p_right) and is_number(p_x) and is_number(p_y) do
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :controllerNames), :jm_put, [p_player, p_controller])
        if !JR.call(JR.get(this, :stickPositions), :jm_containsKey, [p_player]) do
            JR.call(JR.get(this, :stickPositions), :jm_put, [p_player, JR.anew(4, 0.0, "F")])
        end
        l_axes = JR.call(JR.get(this, :stickPositions), :jm_get, [p_player])
        l_index = (if p_right, do: 2, else: 0)
        JR.aset(l_axes, l_index, max(-1, min(1, p_x)))
        JR.aset(l_axes, JR.int32(l_index + 1), max(-1, min(1, p_y)))
    end)
  end


  def jm_axisValue(this, p_player, p_stick, p_direction) when is_integer(p_player) and (is_binary(p_stick) or is_nil(p_stick)) and (is_binary(p_direction) or is_nil(p_direction)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :stickPositions), :jm_containsKey, [p_player]) do
            throw({:jreturn, 0.0})
        end
        l_axes = JR.call(JR.get(this, :stickPositions), :jm_get, [p_player])
        l_index = (if JR.call("right", :jm_equalsIgnoreCase, [p_stick]), do: 2, else: 0)
        if JR.call("horizontal", :jm_equalsIgnoreCase, [p_direction]) do
            throw({:jreturn, JR.aget(l_axes, l_index)})
        end
        if JR.call("vertical", :jm_equalsIgnoreCase, [p_direction]) do
            throw({:jreturn, JR.aget(l_axes, JR.int32(l_index + 1))})
        end
        if JR.call("left", :jm_equalsIgnoreCase, [p_direction]) do
            throw({:jreturn, max(0, -JR.aget(l_axes, l_index))})
        end
        if JR.call("right", :jm_equalsIgnoreCase, [p_direction]) do
            throw({:jreturn, max(0, JR.aget(l_axes, l_index))})
        end
        if JR.call("up", :jm_equalsIgnoreCase, [p_direction]) do
            throw({:jreturn, max(0, -JR.aget(l_axes, JR.int32(l_index + 1)))})
        end
        if JR.call("down", :jm_equalsIgnoreCase, [p_direction]) do
            throw({:jreturn, max(0, JR.aget(l_axes, JR.int32(l_index + 1)))})
        end
        throw({:jreturn, 0.0})
    end)
  end


  def jm_gamepadButton(this, p_player, p_controller, p_layout, p_button) when is_integer(p_player) and (is_binary(p_controller) or is_nil(p_controller)) and (is_binary(p_layout) or is_nil(p_layout)) and (is_binary(p_button) or is_nil(p_button)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :controllerNames), :jm_put, [p_player, p_controller])
        if !JR.call(JR.get(this, :controllerButtons), :jm_containsKey, [p_player]) do
            JR.call(JR.get(this, :controllerButtons), :jm_put, [p_player, J.HashMap.jnew()])
        end
        JR.call(JR.call(JR.get(this, :controllerButtons), :jm_get, [p_player]), :jm_put, [p_layout, p_button])
    end)
  end


  def jm_disconnectGamepad(this, p_player) when is_integer(p_player) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :lastButtonIds), :jm_remove, [p_player])
        JR.call(JR.get(this, :controllerDown), :jm_remove, [p_player])
        JR.call(JR.get(this, :controllerPresses), :jm_remove, [p_player])
        JR.call(JR.get(this, :controllerReleases), :jm_remove, [p_player])
        JR.call(JR.get(this, :heldButtons), :jm_remove, [p_player])
        JR.call(JR.get(this, :releasedControllers), :jm_remove, [p_player])
        JR.call(JR.get(this, :stickPositions), :jm_remove, [p_player])
        JR.call(JR.get(this, :controllerNames), :jm_remove, [p_player])
        JR.call(JR.get(this, :controllerButtons), :jm_remove, [p_player])
    end)
  end


  def jm_gamepadType(this, p_player) when is_integer(p_player) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.get(this, :controllerNames), :jm_getOrDefault, [p_player, ""])})
    end)
  end


  def jm_lastGamepadButton(this, p_player, p_layout) when is_integer(p_player) and (is_binary(p_layout) or is_nil(p_layout)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :controllerButtons), :jm_containsKey, [p_player]) do
            throw({:jreturn, ""})
        end
        throw({:jreturn, JR.call(JR.call(JR.get(this, :controllerButtons), :jm_get, [p_player]), :jm_getOrDefault, [p_layout, ""])})
    end)
  end


  def jm_updateTextEntries(this, p_entries) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.call(p_entries, :jm_size, [])) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_entry = JR.call(p_entries, :jm_get, [JR.lget(f, :index)])
            if !JR.get(l_entry, :textEntryActive) do
                JR.put(l_entry, :textEntryActive, true)
                JR.rput(l_entry, :textEntryValue, "")
                throw(:jcontinue)
            end
            JR.jforeach(JR.get(this, :pressed), fn jitem -> JR.lset(f, :code, jitem) end, fn ->
                if ((JR.lget(f, :code) == 8) && !JR.call(JR.get(l_entry, :textEntryValue), :jm_isEmpty, [])) do
                    JR.rput(l_entry, :textEntryValue, JR.call(JR.get(l_entry, :textEntryValue), :jm_substring, [0, JR.int32(JR.call(JR.get(l_entry, :textEntryValue), :jm_length, []) - 1)]))
                else
                    if ((JR.lget(f, :code) >= 32) && (JR.lget(f, :code) <= 126)) do
                    JR.rput(l_entry, :textEntryValue, JR.like(JR.get(l_entry, :textEntryValue), JR.str(JR.get(l_entry, :textEntryValue)) <> JR.char_str(JR.char16(JR.lget(f, :code)))))
                end
                end
            end)
        end)
    end)
  end


  def jm_key(this, p_code, p_held) when is_integer(p_code) and is_boolean(p_held) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_held do
            if JR.call(JR.get(this, :down), :jm_add, [p_code]) do
                JR.call(JR.get(this, :pressed), :jm_add, [p_code])
                JR.put(this, :lastPressedCode, p_code)
                JR.put(this, :keySeen, true)
            end
        else
            if JR.call(JR.get(this, :down), :jm_remove, [p_code]) do
                JR.call(JR.get(this, :released), :jm_add, [p_code])
            end
        end
    end)
  end


  def jm_justPressed(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    __MODULE__.jm_hasKey(this, JR.get(this, :pressed), p_name)
  end


  def jm_held(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    __MODULE__.jm_hasKey(this, JR.get(this, :down), p_name)
  end


  def jm_anyKeyPressed(this) do
    _ = this
    !JR.call(JR.get(this, :down), :jm_isEmpty, [])
  end


  def jm_anyKeyReleased(this) do
    _ = this
    !JR.call(JR.get(this, :released), :jm_isEmpty, [])
  end


  def jm_justReleased(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    __MODULE__.jm_hasKey(this, JR.get(this, :released), p_name)
  end


  def jm_pollsPhysicalKey(this, p_code) when is_integer(p_code) do
    _ = this
    ((((p_code == 32) && JR.get(this, :pollsSpace))) || (((p_code == 17) && JR.get(this, :pollsControl))))
  end


  def jm_hasKey(this, p_keys, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.string_length(p_name) == 1) do
            l_letter = J.Character.jm_toUpperCase(JR.char_at(p_name, 0))
            if ((l_letter >= ?A) && (l_letter <= ?Z)) do
                JR.put(this, :polledLetters, Bitwise.bor(JR.get(this, :polledLetters), JR.int32(Bitwise.bsl(1, Bitwise.band((JR.int32(l_letter - ?A)), 31)))))
            end
        end
        if JR.call("Add", :jm_equalsIgnoreCase, [p_name]) do
            throw({:jreturn, (JR.call(p_keys, :jm_contains, [107]) || JR.call(p_keys, :jm_contains, [43]))})
        end
        if JR.call("Subtract", :jm_equalsIgnoreCase, [p_name]) do
            throw({:jreturn, (JR.call(p_keys, :jm_contains, [109]) || JR.call(p_keys, :jm_contains, [45]))})
        end
        if (JR.call("LShift", :jm_equalsIgnoreCase, [p_name]) || JR.call("RShift", :jm_equalsIgnoreCase, [p_name])) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [16])})
        end
        if JR.call("LControl", :jm_equalsIgnoreCase, [p_name]) do
            JR.put(this, :pollsControl, true)
            throw({:jreturn, JR.call(p_keys, :jm_contains, [17])})
        end
        if (JR.call("Back", :jm_equalsIgnoreCase, [p_name]) || JR.call("Backspace", :jm_equalsIgnoreCase, [p_name])) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [8])})
        end
        if (((JR.string_length(p_name) == 4) && String.starts_with?(p_name, "Num")) && J.Character.jm_isDigit(JR.char_at(p_name, 3))) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [JR.int32(JR.char_at(p_name, 3))])})
        end
        if (((JR.string_length(p_name) == 7) && String.starts_with?(p_name, "Numpad")) && J.Character.jm_isDigit(JR.char_at(p_name, 6))) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [JR.int32(JR.char_at(p_name, 6))])})
        end
        if JR.call("Escape", :jm_equalsIgnoreCase, [p_name]) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [27])})
        end
        if JR.call("Delete", :jm_equalsIgnoreCase, [p_name]) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [127])})
        end
        if JR.call("Space", :jm_equalsIgnoreCase, [p_name]) do
            JR.put(this, :pollsSpace, true)
            throw({:jreturn, JR.call(p_keys, :jm_contains, [32])})
        end
        if JR.call("Up", :jm_equalsIgnoreCase, [p_name]) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [MidpCanvas.jstatic_UP()])})
        end
        if JR.call("Down", :jm_equalsIgnoreCase, [p_name]) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [MidpCanvas.jstatic_DOWN()])})
        end
        if JR.call("Left", :jm_equalsIgnoreCase, [p_name]) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [MidpCanvas.jstatic_LEFT()])})
        end
        if JR.call("Right", :jm_equalsIgnoreCase, [p_name]) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [MidpCanvas.jstatic_RIGHT()])})
        end
        if ((JR.call("Return", :jm_equalsIgnoreCase, [p_name]) || JR.call("NumpadReturn", :jm_equalsIgnoreCase, [p_name])) || JR.call("Fire", :jm_equalsIgnoreCase, [p_name])) do
            throw({:jreturn, JR.call(p_keys, :jm_contains, [MidpCanvas.jstatic_KEY_NUM0()])})
        end
        JR.jforeach(p_keys, fn jitem -> JR.lset(f, :code, jitem) end, fn ->
            if ((JR.string_length(p_name) == 1) && (J.Character.jm_toLowerCase(JR.char16(JR.call(JR.lget(f, :code), :jm_intValue, []))) == J.Character.jm_toLowerCase(JR.char_at(p_name, 0)))) do
                throw({:jreturn, true})
            end
            if (((JR.string_length(p_name) == 1) && (JR.lget(f, :code) >= 32)) && (JR.lget(f, :code) <= 126)) do
                throw(:jcontinue)
            end
            try do
                if ((JR.get(ABToGBUtil.jm_getInstance(), :abCanvas) != nil) && JR.call(p_name, :jm_equalsIgnoreCase, [JR.call(JR.get(ABToGBUtil.jm_getInstance(), :abCanvas), :jm_getKeyName, [JR.lget(f, :code)])])) do
                    throw({:jreturn, true})
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :unmapped, jexception)
                nil
                        true -> throw({:jexception, jexception})
                    end
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_beginLinkedPress(this, p_scene, p_sourceName, p_targetName, p_pointerId, p_slots, p_sourceSlot, p_targetSlot) when (is_binary(p_sourceName) or is_nil(p_sourceName)) and (is_binary(p_targetName) or is_nil(p_targetName)) and is_integer(p_pointerId) and is_integer(p_sourceSlot) and is_integer(p_targetSlot) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (!JR.call(JR.get(this, :pressedPoints), :jm_containsKey, [p_pointerId]) || !JR.call(JR.get(this, :touchPoints), :jm_containsKey, [p_pointerId])) do
            throw({:jreturn, false})
        end
        l_sources = J.ArrayList.jnew()
        JR.call(JR.get(this, :variables), :jm_collect, [p_scene, p_sourceName, l_sources])
        l_targets = J.ArrayList.jnew()
        JR.call(JR.get(this, :variables), :jm_collect, [p_scene, p_targetName, l_targets])
        JR.lset(f, :index, JR.int32(JR.call(l_sources, :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1, :int32) end, fn ->
            l_source = JR.call(l_sources, :jm_get, [JR.lget(f, :index)])
            if ((((JR.call(l_source, :jm_isDestroyed, []) || !JR.call(l_source, :jm_isVisible, [])) || !JR.get(l_source, :sceneLayerVisible)) || !__MODULE__.jm_inside(this, l_source, JR.call(JR.get(this, :pressedPoints), :jm_get, [p_pointerId]))) || !__MODULE__.jm_inside(this, l_source, JR.call(JR.get(this, :touchPoints), :jm_get, [p_pointerId]))) do
                throw(:jcontinue)
            end
            JR.jforeach(l_targets, fn jitem -> JR.lset(f, :target, jitem) end, fn ->
                if (JR.call(JR.lget(f, :target), :jm_isDestroyed, []) || !((JR.call(JR.get(l_source, :linkedGDGameLayerList), :jm_contains, [JR.lget(f, :target)]) || JR.call(JR.get(JR.lget(f, :target), :linkedGDGameLayerList), :jm_contains, [l_source])))) do
                    throw(:jcontinue)
                end
                JR.call(JR.get(this, :linkedPresses), :jm_push, [LinkedPress.jnew(p_slots, p_sourceSlot, p_targetSlot, JR.get(this, :releasedGroups))])
                JR.call(JR.get(this, :releasedGroups), :jm_put, [p_sourceName, l_source])
                JR.call(JR.get(this, :releasedGroups), :jm_put, [p_targetName, JR.lget(f, :target)])
                JR.aset(p_slots, p_sourceSlot, l_source)
                JR.aset(p_slots, p_targetSlot, JR.lget(f, :target))
                throw({:jreturn, true})
            end)
            throw({:jreturn, false})
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_endLinkedPress(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_saved = JR.call(JR.get(this, :linkedPresses), :jm_pop, [])
        JR.aset(JR.get(l_saved, :slots), JR.get(l_saved, :sourceSlot), JR.get(l_saved, :previousSource))
        JR.aset(JR.get(l_saved, :slots), JR.get(l_saved, :targetSlot), JR.get(l_saved, :previousTarget))
        JR.call(JR.get(this, :releasedGroups), :jm_clear, [])
        JR.call(JR.get(this, :releasedGroups), :jm_putAll, [JR.get(l_saved, :previousPicks)])
    end)
  end


  def jm_pickPressedGroup(this, p_scene, p_game, p_group, p_button) when (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_button) or is_nil(p_button)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !__MODULE__.jm_pointerDown(this, p_button) do
            throw({:jreturn, false})
        end
        JR.jforeach(JR.call(JR.get(this, :pressedPoints), :jm_values, []), fn jitem -> JR.lset(f, :start, jitem) end, fn ->
            if __MODULE__.jm_pickGroupAt(this, p_scene, p_game, p_group, JR.call(JR.lget(f, :start), :jm_getX, []), JR.call(JR.lget(f, :start), :jm_getY, [])) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_pickGroupAt(this, p_scene, p_game, p_group, p_x, p_y) when (is_binary(p_group) or is_nil(p_group)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_objects = J.ArrayList.jnew()
        JR.call(JR.get(this, :variables), :jm_collect, [p_scene, p_group, l_objects])
        if JR.call(l_objects, :jm_isEmpty, []) do
            JR.call(JR.get(this, :variables), :jm_collect, [p_game, p_group, l_objects])
        end
        l_rectangles = RectangleCollisionUtil.jm_getInstance()
        (jloop_n163010 = fn jloop_n163010, l_index ->
          if (l_index >= 0) do
            l_anyType = JR.call(l_objects, :jm_get, [l_index])
            if (((!JR.call(l_anyType, :jm_isDestroyed, []) && __MODULE__.jm_layerVisible(this, JR.get(JR.get(l_anyType, :gdObject), :gdLayerName))) && JR.call(l_rectangles, :jm_isInside, [JR.call(l_anyType, :jm_getXP, []), JR.call(l_anyType, :jm_getYP, []), JR.call(l_anyType, :jm_getX2, []), JR.call(l_anyType, :jm_getY2, []), __MODULE__.jm_groupCoordinate(this, l_anyType, p_x, true), __MODULE__.jm_groupCoordinate(this, l_anyType, p_y, false)])) && ((!JR.call(JR.get(this, :releasedGroups), :jm_containsKey, [p_group]) || (JR.call(JR.call(JR.get(this, :releasedGroups), :jm_get, [p_group]), :jm_getZP, []) < JR.call(l_anyType, :jm_getZP, []))))) do
                JR.call(JR.get(this, :releasedGroups), :jm_put, [p_group, l_anyType])
            end
            jloop_n163010.(jloop_n163010, JR.int32(l_index - 1))
          end
        end
        jloop_n163010.(jloop_n163010, JR.int32(JR.call(l_objects, :jm_size, []) - 1)))
        throw({:jreturn, JR.call(JR.get(this, :releasedGroups), :jm_containsKey, [p_group])})
    end)
  end


  def jm_groupPick(this, p_group) when (is_binary(p_group) or is_nil(p_group)) do
    _ = this
    JR.call(JR.get(this, :releasedGroups), :jm_get, [p_group])
  end


  def jm_endGroupPick(this, p_group) when (is_binary(p_group) or is_nil(p_group)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :releasedGroups), :jm_remove, [p_group])
    end)
  end


  def jm_deleteGroupPick(this, p_group) when (is_binary(p_group) or is_nil(p_group)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :releasedGroups), :jm_containsKey, [p_group]) do
            throw({:jreturn, false})
        end
        l_picked = JR.call(JR.get(this, :releasedGroups), :jm_get, [p_group])
        if !JR.call(l_picked, :jm_isDestroyed, []) do
            JR.call(l_picked, :jm_setDestroyed, [true])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_pickAt(this, p_layers, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_rectangles = RectangleCollisionUtil.jm_getInstance()
        JR.lset(f, :selected, -1)
        JR.lset(f, :top, J.Integer.jstatic_MIN_VALUE())
        (jloop_n164276 = fn jloop_n164276, l_i ->
          if (l_i >= 0) do
            l_layer = JR.call(p_layers, :jm_get, [l_i])
            if (((__MODULE__.jm_layerVisible(this, JR.get(JR.get(l_layer, :gdObject), :gdLayerName)) && (((JR.lget(f, :selected) < 0) || (JR.call(l_layer, :jm_getZP, []) > JR.lget(f, :top))))) && !JR.call(l_layer, :jm_isDestroyed, [])) && JR.call(l_rectangles, :jm_isInside, [JR.call(l_layer, :jm_getXP, []), JR.call(l_layer, :jm_hitTop, []), JR.call(l_layer, :jm_getX2, []), JR.call(l_layer, :jm_hitBottom, []), __MODULE__.jm_groupCoordinate(this, l_layer, p_x, true), __MODULE__.jm_groupCoordinate(this, l_layer, p_y, false)])) do
                JR.lset(f, :selected, l_i)
                JR.lset(f, :top, JR.call(l_layer, :jm_getZP, []))
            end
            jloop_n164276.(jloop_n164276, JR.int32(l_i - 1))
          end
        end
        jloop_n164276.(jloop_n164276, JR.int32(JR.call(p_layers, :jm_size, []) - 1)))
        throw({:jreturn, JR.lget(f, :selected)})
    end)
  end


  def jm_selectedLayers(this, p_scene, p_name, p_node) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layers = J.ArrayList.jnew()
        JR.call(JR.get(this, :variables), :jm_collect, [p_scene, p_name, l_layers])
        JR.call(__MODULE__.jm_picks(this, p_node), :jm_restrict, [l_layers])
        throw({:jreturn, JR.call(l_layers, :jm_toArray, [JR.anew(0, nil)])})
    end)
  end


  def jm_picks(this, p_node) when is_integer(p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :instancePicks), :jm_containsKey, [p_node]) do
            JR.call(JR.get(this, :instancePicks), :jm_put, [p_node, GDInstanceSelection.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :instancePicks), :jm_get, [p_node])})
    end)
  end


  def jm_isPicked(this, p_node, p_layer) when is_integer(p_node) do
    _ = this
    JR.call(__MODULE__.jm_picks(this, p_node), :jm_includes, [p_layer])
  end


  def jm_pickedLayer(this, p_scene, p_name, p_node) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_node) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_candidates = J.ArrayList.jnew()
        JR.call(JR.get(this, :variables), :jm_collect, [p_scene, p_name, l_candidates])
        JR.jforeach(l_candidates, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if __MODULE__.jm_isPicked(this, p_node, JR.lget(f, :layer)) do
                throw({:jreturn, JR.lget(f, :layer)})
            end
        end)
        throw({:jexception, JR.exception("IllegalStateException", "No selected instance of " <> JR.str(p_name))})
    end)
  end


  def jm_finishFrame(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :cancelledDrags), :jm_clear, [])
        JR.call(JR.get(this, :relativePointer), :jm_finishFrame, [])
        JR.call(JR.get(this, :nearestByNode), :jm_clear, [])
        JR.jforeach(JR.call(JR.get(this, :instancePicks), :jm_values, []), fn jitem -> JR.lset(f, :selection, jitem) end, fn ->
            JR.call(JR.lget(f, :selection), :jm_reset, [])
        end)
        JR.put(this, :touchStarted, false)
        JR.call(JR.get(this, :touchStarts), :jm_clear, [])
        JR.call(JR.get(this, :touchEnds), :jm_clear, [])
        JR.call(JR.get(this, :dropped), :jm_clear, [])
        JR.call(JR.get(this, :eventNumbers), :jm_clear, [])
        JR.call(JR.get(this, :clickStarts), :jm_clear, [])
        JR.call(JR.get(this, :clickEnds), :jm_clear, [])
        JR.rput(this, :clickedObject, "")
        JR.put(this, :resumed, false)
        JR.call(JR.get(this, :pressed), :jm_clear, [])
        JR.call(JR.get(this, :released), :jm_clear, [])
        JR.call(JR.get(this, :releasedControllers), :jm_clear, [])
        JR.call(JR.get(this, :controllerPresses), :jm_clear, [])
        JR.call(JR.get(this, :controllerReleases), :jm_clear, [])
        JR.put(this, :sceneStarted, false)
    end)
  end


  def jm_setLoopIndex(this, p_key, p_index) when (is_binary(p_key) or is_nil(p_key)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :eventNumbers), :jm_put, [p_key, (p_index * 1.0)])
    end)
  end


  def jm_eventNumber(this, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    _ = this
    JR.call(JR.call(JR.get(this, :eventNumbers), :jm_getOrDefault, [p_key, 0.0]), :jm_intValue, [])
  end


  def jm_structureNumber(this, p_array, p_index, p_key) when (is_binary(p_array) or is_nil(p_array)) and (is_binary(p_index) or is_nil(p_index)) and (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_path = JR.str(p_array) <> "[" <> JR.str(__MODULE__.jm_eventNumber(this, p_index)) <> "]." <> JR.str(p_key)
        throw({:jreturn, JR.int32(String.to_float(String.trim(JR.call(JR.get(this, :structureStrings), :jm_getOrDefault, [l_path, "0"]))))})
    end)
  end


  def jm_readText(this, p_scene, p_game, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    _ = this
    JR.call(GDInstructionOperands.jnew(p_scene, p_game), :jm_text, [p_expression])
  end


  def jm_readColor(this, p_scene, p_game, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    _ = this
    Bitwise.bor(JR.int32(0xff000000), GDRichText.jm_rgb(__MODULE__.jm_readText(this, p_scene, p_game, p_expression)))
  end


  def jm_readNumber(this, p_scene, p_game, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    _ = this
    JR.int32(JR.d2i(__MODULE__.jm_readDecimal(this, p_scene, p_game, p_expression)))
  end


  def jm_readDecimal(this, p_scene, p_game, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    _ = this
    JR.call(GDInstructionOperands.jnew(p_scene, p_game), :jm_number, [p_expression])
  end


  def jm_repeatExtensionCount(this, p_scene, p_game, p_expression, p_argument) when (is_binary(p_argument) or is_nil(p_argument)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_operands = GDInstructionOperands.jnew(p_scene, p_game)
        l_args = (if (p_argument == ""), do: JR.anew(1, nil), else: JR.afrom(["", JR.call(l_operands, :jm_number, [p_argument])]))
        JR.call(p_expression, :jm_processExtensionParams, [l_args, JR.anew(JR.alength(l_args), 0, "I"), JR.anew(JR.alength(l_args), 0, "J"), JR.anew(JR.alength(l_args), 0.0, "F")])
        throw({:jreturn, JR.call((JR.call(p_expression, :jm_getReturnValue, [])), :jm_intValue, [])})
    end)
  end


  def jm_repeatCount(this, p_scene, p_game, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    _ = this
    JR.int32(JR.call(GDInstructionOperands.jnew(p_scene, p_game), :jm_number, [p_expression]))
  end


  def jm_sineMotion(this, p_layers, p_behavior, p_x, p_y, p_horizontal, p_vertical, p_speedX, p_speedY, p_phaseX, p_phaseY, p_elapsed) when (is_binary(p_behavior) or is_nil(p_behavior)) and is_number(p_x) and is_number(p_y) and is_number(p_horizontal) and is_number(p_vertical) and is_number(p_speedX) and is_number(p_speedY) and is_number(p_phaseX) and is_number(p_phaseY) and is_integer(p_elapsed) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_horizontal = p_horizontal * 1.0
    p_vertical = p_vertical * 1.0
    p_speedX = p_speedX * 1.0
    p_speedY = p_speedY * 1.0
    p_phaseX = p_phaseX * 1.0
    p_phaseY = p_phaseY * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(p_layers, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.call(p_layers, :jm_get, [JR.lget(f, :i)])
            if (JR.call(l_layer, :jm_isDestroyed, []) || !__MODULE__.jm_enabled(this, l_layer, p_behavior)) do
                throw(:jcontinue)
            end
            if !JR.call(JR.get(this, :oscillations), :jm_containsKey, [l_layer]) do
                l_initial = ((p_x == 0.0) && (p_y == 0.0))
                JR.call(JR.get(this, :oscillations), :jm_put, [l_layer, JR.afloats([(if l_initial, do: (JR.call(JR.get(l_layer, :gdObject), :jm_X, []) * 1.0), else: p_x), (if l_initial, do: (JR.call(JR.get(l_layer, :gdObject), :jm_Y, []) * 1.0), else: p_y), p_phaseX, p_phaseY])])
            end
            l_location = JR.call(JR.get(this, :oscillations), :jm_get, [l_layer])
            l_left = (if (p_horizontal == 0.0), do: JR.call(JR.get(l_layer, :gdObject), :jm_X, []), else: JR.int32(JR.jround((JR.aget(l_location, 0) + (:math.cos(((JR.aget(l_location, 2)) * (:math.pi() / 180.0))) * p_horizontal)))))
            l_top = (if (p_vertical == 0.0), do: JR.call(JR.get(l_layer, :gdObject), :jm_Y, []), else: JR.int32(JR.jround((JR.aget(l_location, 1) + (:math.sin(((JR.aget(l_location, 3)) * (:math.pi() / 180.0))) * p_vertical)))))
            JR.call(l_layer, :jm_setPosition, [l_left, l_top, JR.call(l_layer, :jm_getZP, [])])
            JR.call(l_layer, :jm_updateGDObject, [0])
            JR.aset(l_location, 2, JR.jrem(((JR.aget(l_location, 2) + ((p_speedX * (p_elapsed * 1.0)) * 0.001))), 360.0))
            JR.aset(l_location, 3, JR.jrem(((JR.aget(l_location, 3) + ((p_speedY * (p_elapsed * 1.0)) * 0.001))), 360.0))
        end)
    end)
  end


  def jm_attached(this, p_child, p_base) do
    _ = this
    ((JR.call(JR.get(this, :attachments), :jm_containsKey, [p_child]) && (JR.get(JR.call(JR.get(this, :attachments), :jm_get, [p_child]), :base) == p_base)) && !JR.call(p_base, :jm_isDestroyed, []))
  end


  def jm_stick(this, p_child, p_base) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_child != p_base) do
            JR.call(JR.get(this, :attachments), :jm_put, [p_child, Attachment.jnew(p_child, p_base)])
        end
    end)
  end


  def jm_unstick(this, p_child) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :attachments), :jm_remove, [p_child])
    end)
  end


  def jm_updateAttachments(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :attachments), :jm_isEmpty, []) do
            JR.jforeach(JR.call(JR.get(this, :attachments), :jm_keySet, []), fn jitem -> JR.lset(f, :child, jitem) end, fn ->
                l_attachment = JR.call(JR.get(this, :attachments), :jm_get, [JR.lget(f, :child)])
                if (!JR.call(JR.lget(f, :child), :jm_isDestroyed, []) && !JR.call(JR.get(l_attachment, :base), :jm_isDestroyed, [])) do
                    JR.call(l_attachment, :jm_apply, [JR.lget(f, :child)])
                end
            end)
        end
    end)
  end


  def jm_registerPlacementDepth(this, p_anyType, p_logicalDepth, p_zeroDefault) when is_integer(p_logicalDepth) and is_boolean(p_zeroDefault) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layer = JR.get(p_anyType, :gdLayerName)
        l_offset = JR.int32(JR.get(p_anyType, :zOrder) - p_logicalDepth)
        JR.put(p_anyType, :placementDepthBase, l_offset)
        JR.call(JR.get(this, :depthOffsets), :jm_put, [l_layer, l_offset])
        l_next = (if p_zeroDefault, do: l_offset, else: (if (JR.get(p_anyType, :zOrder) == J.Integer.jstatic_MAX_VALUE()), do: J.Integer.jstatic_MAX_VALUE(), else: JR.int32(JR.get(p_anyType, :zOrder) + 1)))
        if (!JR.call(JR.get(this, :creationDepths), :jm_containsKey, [l_layer]) || ((l_next * 1.0) > JR.call(JR.get(this, :creationDepths), :jm_get, [l_layer]))) do
            JR.call(JR.get(this, :creationDepths), :jm_put, [l_layer, l_next])
        end
    end)
  end


  def jm_layerDepthOffset(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.get(this, :depthOffsets), :jm_getOrDefault, [p_layer, (if (p_layer == ""), do: 200, else: 0)])})
    end)
  end


  def jm_creationDepth(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    JR.call(JR.get(this, :creationDepths), :jm_getOrDefault, [p_layer, __MODULE__.jm_layerDepthOffset(this, p_layer)])
  end


  def jm_sortByY(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_depth = JR.add(JR.get(JR.get(p_layer, :gdObject), :placementDepthBase), JR.call(p_layer, :jm_getYP, []))
        if (l_depth != JR.call(p_layer, :jm_getZP, [])) do
            JR.put(JR.get(p_layer, :gdObject), :zOrder, l_depth)
            JR.call(p_layer, :jm_setPosition, [JR.call(p_layer, :jm_getXP, []), JR.call(p_layer, :jm_getYP, []), l_depth])
            __MODULE__.jm_updateDepth(this, p_layer)
        end
    end)
  end


  def jm_updateDepth(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :initialDepthChecked) do
            JR.put(this, :initialDepthPending, true)
        end
        JR.call(JR.get(this, :layerManager), :jm_update, [p_layer])
    end)
  end


  def jm_initializeDepthOrder(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_count = JR.call(JR.get(this, :layerManager), :jm_getSize, [])
        if (l_count == 0) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :previous, J.Integer.jstatic_MAX_VALUE())
        (jloop_n172273 = fn jloop_n172273, l_i ->
          if (l_i < l_count) do
            if JR.instance_of(JR.call(JR.get(this, :layerManager), :jm_getLayerAt, [l_i]), AllBinaryLayer) do
                l_item = JR.call(JR.get(this, :layerManager), :jm_getLayerAt, [l_i])
                if (JR.call(l_item, :jm_getZP, []) > JR.lget(f, :previous)) do
                    JR.call(JR.get(this, :layerManager), :jm_update, [l_item])
                else
                    JR.lset(f, :previous, JR.call(l_item, :jm_getZP, []))
                end
            end
            jloop_n172273.(jloop_n172273, JR.int32(l_i + 1))
          end
        end
        jloop_n172273.(jloop_n172273, 0))
        JR.put(this, :initialDepthChecked, true)
        JR.put(this, :initialDepthPending, false)
    end)
  end


  def jm_update(this, p_scene) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :shadows), :jm_isEmpty, []) do
            l_trails = JR.call(JR.call(JR.get(this, :shadows), :jm_values, []), :jm_iterator, [])
            JR.jwhile(fn -> JR.call(l_trails, :jm_hasNext, []) end, fn ->
                if JR.call(JR.call(l_trails, :jm_next, []), :jm_expired, []) do
                    JR.call(l_trails, :jm_remove, [])
                end
            end)
        end
        if JR.get(this, :initialDepthPending) do
            __MODULE__.jm_initializeDepthOrder(this)
        end
        __MODULE__.jm_resumeDueCalls(this)
        JR.call(JR.get(this, :tweens), :jm_update, [JR.get(this, :sceneMillis)])
        __MODULE__.jm_finishDragReturns(this)
        l_now = :os.system_time(:millisecond)
        (jloop_n173017 = fn jloop_n173017, l_i ->
          if (l_i >= 0) do
            if JR.call(JR.call(JR.get(this, :fades), :jm_get, [l_i]), :jm_step, [l_now]) do
                JR.call(JR.get(this, :fades), :jm_remove, [l_i])
            end
            jloop_n173017.(jloop_n173017, JR.int32(l_i - 1))
          end
        end
        jloop_n173017.(jloop_n173017, JR.int32(JR.call(JR.get(this, :fades), :jm_size, []) - 1)))
        JR.lset(f, :response, nil)
        JR.jwhile(fn -> ((JR.lset(f, :response, JR.call(JR.get(this, :responses), :jm_poll, []))) != nil) end, fn ->
            if (JR.get(JR.lget(f, :response), :generation) == JR.get(this, :generation)) do
                JR.call(JR.get(this, :variables), :jm_set, [p_scene, JR.get(JR.lget(f, :response), :destination), JR.get(JR.lget(f, :response), :body)])
                JR.jforeach(JR.get(JR.lget(f, :response), :continuation), fn jitem -> JR.lset(f, :action, jitem) end, fn ->
                    JR.call(JR.lget(f, :action), :jm_process, [])
                end)
            end
        end)
    end)
  end


  def jm_channel(this, p_game, p_index, p_action, p_volume, p_seconds) when is_integer(p_index) and (is_binary(p_action) or is_nil(p_action)) and is_integer(p_volume) and is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (("FadeMusicVolume" == p_action) || ("FadeSoundVolume" == p_action)) do
            l_channels = (if ("FadeSoundVolume" == p_action), do: JR.get(p_game, :soundChannels), else: JR.get(p_game, :musicChannels))
            if !JR.call(l_channels, :jm_containsKey, [p_index]) do
                throw({:jreturn, nil})
            end
            (jloop_n173761 = fn jloop_n173761, l_j ->
              if (l_j >= 0) do
                l_current = JR.call(JR.get(this, :fades), :jm_get, [l_j])
                if ((JR.get(l_current, :channels) == l_channels) && (JR.get(l_current, :index) == p_index)) do
                    JR.call(JR.get(this, :fades), :jm_remove, [l_j])
                end
                jloop_n173761.(jloop_n173761, JR.int32(l_j - 1))
              end
            end
            jloop_n173761.(jloop_n173761, JR.int32(JR.call(JR.get(this, :fades), :jm_size, []) - 1)))
            l_fade = Fade.jnew(l_channels, p_index, p_volume, JR.d2l(((p_seconds * 1000.0))))
            if !JR.call(l_fade, :jm_step, [:os.system_time(:millisecond)]) do
                JR.call(JR.get(this, :fades), :jm_add, [l_fade])
            end
            throw({:jreturn, nil})
        end
        l_music = (("PauseMusicChannel" == p_action) || ("ResumeMusicChannel" == p_action))
        l_sound = JR.call(((if l_music, do: JR.get(p_game, :musicChannels), else: JR.get(p_game, :soundChannels))), :jm_get, [p_index])
        if (l_sound == nil) do
            throw({:jreturn, nil})
        end
        if (("PauseSoundCanal" == p_action) || ("PauseMusicChannel" == p_action)) do
            if !JR.get(l_sound, :paused) do
                JR.call(JR.get(l_sound, :player), :jm_stop, [])
                JR.put(l_sound, :paused, true)
            end
        else
            if JR.get(l_sound, :paused) do
            l_pausedAt = JR.call(JR.get(l_sound, :player), :jm_getMediaTime, [])
            if (l_pausedAt > 0) do
                JR.call(JR.get(l_sound, :player), :jm_setMediaTime, [l_pausedAt])
                JR.call(JR.call(JR.get(l_sound, :player), :jm_getPlayerP, []), :jm_start, [])
            else
                JR.call(JR.get(l_sound, :player), :jm_start, [])
            end
            JR.put(l_sound, :paused, false)
        end
        end
    end)
  end


  def jm_effects(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :effects), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :effects), :jm_put, [p_layer, J.HashMap.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :effects), :jm_get, [p_layer])})
    end)
  end


  def jm_deleteStorage(this, p_name, p_client) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_storageFile = JSONPersistance.jnew(p_name)
        JR.call(l_storageFile, :jm_loadAll, [p_client])
        JR.call(l_storageFile, :jm_deleteAll, [p_client])
        __MODULE__.jm_unloadStorage(this, p_name)
    end)
  end


  def jm_unloadStorage(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :storage), :jm_remove, [p_name])
    end)
  end


  def jm_storeValue(this, p_name, p_record, p_path, p_value, p_client) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :parent, p_record)
        JR.lset(f, :begin, 0)
        JR.lset(f, :slash, JR.index_of(p_path, ?/))
        JR.jwhile(fn -> (JR.lget(f, :slash) >= 0) end, fn ->
            JR.lset(f, :key, JR.substring(p_path, JR.lget(f, :begin), JR.lget(f, :slash)))
            if !JR.call(JR.lget(f, :parent), :jm_has, [JR.lget(f, :key)]) do
                JR.call(JR.lget(f, :parent), :jm_put, [JR.lget(f, :key), JSONObject.jnew()])
            end
            JR.lset(f, :parent, JR.call(JR.lget(f, :parent), :jm_getJSONObject, [JR.lget(f, :key)]))
            JR.lset(f, :begin, JR.int32(JR.lget(f, :slash) + 1))
            JR.lset(f, :slash, JR.index_of(p_path, ?/))
        end)
        JR.lset(f, :key, JR.substring(p_path, JR.lget(f, :begin)))
        if (JR.call(JR.lget(f, :parent), :jm_has, [JR.lget(f, :key)]) && !(JR.instance_of(JR.call(JR.lget(f, :parent), :jm_get, [JR.lget(f, :key)]), JSONObject))) do
            JR.call(JR.lget(f, :parent), :jm_put, [JR.lget(f, :key), p_value])
        else
            if !JR.call(JR.lget(f, :parent), :jm_has, [JR.lget(f, :key)]) do
                JR.call(JR.lget(f, :parent), :jm_put, [JR.lget(f, :key), JSONObject.jnew()])
            end
            JR.call(JR.call(JR.lget(f, :parent), :jm_getJSONObject, [JR.lget(f, :key)]), :jm_put, ["value", p_value])
        end
        JR.call(JSONPersistance.jnew(p_name), :jm_save, [p_client, JR.call(p_record, :jm_toString, [])])
        __MODULE__.jm_refreshStorage(this, p_name, p_record)
    end)
  end


  def jm_refreshStorage(this, p_name, p_record) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :storage), :jm_containsKey, [p_name]) do
            JR.call(JR.get(this, :storage), :jm_put, [p_name, p_record])
        end
    end)
  end


  def jm_load(this, p_name, p_client, p_cache) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_cache) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!p_cache && JR.call(JR.get(this, :storage), :jm_containsKey, [p_name])) do
            throw({:jreturn, JR.call(JR.get(this, :storage), :jm_get, [p_name])})
        end
        l_persistence = JSONPersistance.jnew(p_name)
        JR.call(l_persistence, :jm_loadAll, [p_client])
        l_json = JR.call(l_persistence, :jm_getJSONAsString, [])
        l_result = (if (l_json == ""), do: JSONObject.jnew(), else: JR.call(JSONTokener.jnew(l_json), :jm_nextValue, []))
        if p_cache do
            JR.call(JR.get(this, :storage), :jm_put, [p_name, l_result])
        end
        throw({:jreturn, l_result})
    end)
  end


  def jm_request(this, p_url, p_body, p_method, p_contentType, p_result, p_error, p_continuation) when (is_binary(p_url) or is_nil(p_url)) and (is_binary(p_body) or is_nil(p_body)) and (is_binary(p_method) or is_nil(p_method)) and (is_binary(p_contentType) or is_nil(p_contentType)) and (is_binary(p_result) or is_nil(p_result)) and (is_binary(p_error) or is_nil(p_error)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_token = JR.get(this, :generation)
        l_worker = J.Thread.jnew(GDInstructionState_Anon_request_1.jnew(p_url, p_method, p_contentType, p_body, l_token, p_result, p_continuation, p_error, this), "GD request")
        JR.call(l_worker, :jm_setDaemon, [true])
        JR.call(l_worker, :jm_start, [])
    end)
  end
end


