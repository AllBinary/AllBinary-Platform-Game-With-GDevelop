// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.io.ByteArrayOutputStream
// jimport java.io.InputStream
// jimport java.io.OutputStream
// jimport java.net.HttpURLConnection
// jimport java.net.URL
// jimport java.util.ArrayList
// jimport java.util.ArrayDeque
// jimport java.util.HashMap
// jimport java.util.Iterator
// jimport java.util.HashSet
// jimport java.util.Random
// jimport java.util.WeakHashMap
// jimport java.util.concurrent.ConcurrentLinkedQueue
// jimport javax.microedition.lcdui.Canvas
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDStrokeSurface
// jimport org.allbinary.game.layer.GDLightMap
// jimport org.allbinary.game.layer.GDRichText
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.game.layer.GDViewControl
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.GDWorldImage
// jimport org.allbinary.game.layer.GDButtonEffect
// jimport org.allbinary.game.layer.GDBitmapText
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDPointer
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.math.RectangleCollisionUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.json.me.JSONObject
// jimport org.json.me.JSONTokener

// jclass GDInstructionState extends Object
// jfield GDInstructionState dialogue layerManager variables quests layerTimeScale cameraZooms dungeonLayers cameraAngles cameraX cameraY originalColors effects storage down pressed released releasedControllers voiceRecognition controllerPresses controllerReleases heldButtons controllerDown sceneStarted fades responses heldEvents opened resumed touchStarted attracted curves swipe objectSwipe touchStarts touchEnds layerListMap touchPoints structureStrings clickedObject pressedPoints clickStarts clickEnds layersVisible disabledBehaviors bombCandidates stacks flipNames spritePoints reflections pressedButton pressNumber randomIndex selectorStart switches previousSwitches selectedTool shadows panelControls eventForces joystickPads stickAngles touchSticks idlePoint dialogs titleClicks orbits sceneFractions eventNumbers groupCamera drags dropped dragOrigins dragReturns cancelledDrags spawners linkMotion sliderValues sliderMaximum viewControls controlPointers sampledX sampledY sampledColor sampled strokeLayers strokeBackground displayImageUnavailable noise fieldPaths noiseFrequencies noiseOctaves noisePersistence noiseLacunarity rayX rayY rayZ rayDX rayDY rayDZ intersectionX intersectionY hasViewRay cameraPitch cameraYaw relativePointer timeScale dialogueDelta orientationListening orientationAvailable orientationFromDevice alpha beta gamma saves flock vibration sceneMillis objectTimers tweens cursorSampleFrame lastCursorMotion cursorX cursorY movedCursor deferred timerStarts pausedTimers sceneRemainder layerRemainders layerDeltas frameTimes framesPerSecond frameIndex generation lights topDown roomCamera unitSelection sliderNumbers paths navigation flashes platforms hedgehog worlds jointConnectors externalX externalY worldImages followedViews followLimits lastPressedCode keySeen polledLetters controllerNames controllerButtons lastButtonIds stickPositions pollsSpace pollsControl releasedGroups linkedPresses nearestByNode instanceRandom instancePicks oscillations attachments depthOffsets creationDepths initialDepthPending initialDepthChecked
// jref GDInstructionState dialogue layerManager variables quests layerTimeScale cameraZooms dungeonLayers cameraAngles cameraX cameraY originalColors effects storage down pressed released releasedControllers voiceRecognition controllerPresses controllerReleases heldButtons controllerDown fades responses heldEvents attracted curves swipe objectSwipe touchStarts touchEnds layerListMap touchPoints structureStrings clickedObject pressedPoints clickStarts clickEnds layersVisible disabledBehaviors bombCandidates stacks flipNames spritePoints reflections switches previousSwitches selectedTool shadows panelControls eventForces joystickPads stickAngles touchSticks idlePoint dialogs titleClicks orbits sceneFractions eventNumbers drags dropped dragOrigins dragReturns cancelledDrags spawners linkMotion sliderValues sliderMaximum viewControls controlPointers strokeLayers noise fieldPaths noiseFrequencies noiseOctaves noisePersistence noiseLacunarity relativePointer saves flock vibration objectTimers tweens deferred timerStarts pausedTimers layerRemainders layerDeltas frameTimes lights topDown roomCamera unitSelection sliderNumbers paths navigation flashes platforms hedgehog worlds jointConnectors worldImages followedViews followLimits controllerNames controllerButtons lastButtonIds stickPositions releasedGroups linkedPresses nearestByNode instanceRandom instancePicks oscillations attachments depthOffsets creationDepths
// jprivate GDInstructionState inside_2
// jprivate GDInstructionState inside_3
// jprivate GDInstructionState stickPosition_1
// jprivate GDInstructionState groupCoordinate_3
// jprivate GDInstructionState finishDragReturns_0
// jprivate GDInstructionState controlInput_4
// jprivate GDInstructionState strokePixel_2
// jprivate GDInstructionState keyboardOrientation_1
// jprivate GDInstructionState objectTimer_2
// jprivate GDInstructionState hasObjectTimer_2
// jprivate GDInstructionState resumeDueCalls_0
// jprivate GDInstructionState physicsCoordinate_3
// jprivate GDInstructionState projectView_3
// jprivate GDInstructionState hasKey_2
// jprivate GDInstructionState initializeDepthOrder_0
GDInstructionState__sinit: i64 = 0;
GDInstructionState__sv_RETURN_TWEEN: i64 = 0;
GDInstructionState__sget_RETURN_TWEEN :: proc() -> i64 { return jr_str("__CancellableDraggable"); }
GDInstructionState__sset_RETURN_TWEEN :: proc(v: i64) -> i64 { if GDInstructionState__sinit != 1 { GDInstructionState__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstructionState__sv_RETURN_TWEEN, v); return v; }
GDInstructionState__sv_orientationSource: i64 = 0;
GDInstructionState__sget_orientationSource :: proc() -> i64 { if GDInstructionState__sinit != 1 { GDInstructionState__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstructionState__sv_orientationSource); }
GDInstructionState__sset_orientationSource :: proc(v: i64) -> i64 { if GDInstructionState__sinit != 1 { GDInstructionState__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstructionState__sv_orientationSource, v); return v; }
GDInstructionState__sv_NO_PHYSICS_POINTER: i64 = 0;
GDInstructionState__sget_NO_PHYSICS_POINTER :: proc() -> i64 { if GDInstructionState__sinit != 1 { GDInstructionState__clinit(); if jexc != 0 { return 0; } } return GDInstructionState__sv_NO_PHYSICS_POINTER; }
GDInstructionState__sset_NO_PHYSICS_POINTER :: proc(v: i64) -> i64 { if GDInstructionState__sinit != 1 { GDInstructionState__clinit(); if jexc != 0 { return 0; } } GDInstructionState__sv_NO_PHYSICS_POINTER = v; return v; }
GDInstructionState__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDInstructionState__sv_RETURN_TWEEN, jr_str("__CancellableDraggable"));
    jr_tpop(jfm);
    jr_sset(&GDInstructionState__sv_orientationSource, OrientationSource__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__sv_NO_PHYSICS_POINTER = Integer__sget_MIN_VALUE();
    jr_tpop(jfm);
    return 0;
}
GDInstructionState__clinit :: proc() -> i64 {
    if GDInstructionState__sinit != 0 { return jr_classInitAgain(GDInstructionState__sinit, "org.allbinary.game.canvas.GDInstructionState"); }
    GDInstructionState__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDInstructionState__sinit = 2; return 0; }
    GDInstructionState__sbody();
    if jexc != 0 { GDInstructionState__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDInstructionState__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDInstructionState__uset_dialogue(this, GDDialogueTree__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_layerManager(this, AllBinaryGameLayerManager__s_getNullInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_variables(this, GDInstructionVariables__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_quests(this, GDQuestUI__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_layerTimeScale(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_cameraZooms(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_dungeonLayers(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_cameraAngles(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_cameraX(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_cameraY(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_originalColors(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_effects(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_storage(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_down(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_pressed(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_released(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_releasedControllers(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_voiceRecognition(this, GDVoiceRecognition__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_controllerPresses(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_controllerReleases(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_heldButtons(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_controllerDown(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_fades(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_responses(this, ConcurrentLinkedQueue__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_heldEvents(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_attracted(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_curves(this, GDCurvePath__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_swipe(this, Swipe__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_objectSwipe(this, Swipe__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_touchStarts(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_touchEnds(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_layerListMap(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_touchPoints(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_structureStrings(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_clickedObject(this, jr_str(""));
    jr_tpop(jfm);
    GDInstructionState__uset_pressedPoints(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_clickStarts(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_clickEnds(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_layersVisible(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_disabledBehaviors(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_bombCandidates(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_stacks(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_flipNames(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_spritePoints(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_reflections(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_pressedButton(this, 1);
    jr_tpop(jfm);
    GDInstructionState__uset_selectorStart(this, (-1));
    jr_tpop(jfm);
    GDInstructionState__uset_switches(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_previousSwitches(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_selectedTool(this, jr_str("None"));
    jr_tpop(jfm);
    GDInstructionState__uset_shadows(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_panelControls(this, GDPanelControls__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_eventForces(this, GDEventForces__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_joystickPads(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_stickAngles(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_touchSticks(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_idlePoint(this, GPoint__new_3(0, 0, 0));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_dialogs(this, Values__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_titleClicks(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_orbits(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_sceneFractions(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_eventNumbers(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_drags(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_dropped(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_dragOrigins(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_dragReturns(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_cancelledDrags(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_spawners(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_linkMotion(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_sliderValues(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_sliderMaximum(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_viewControls(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_controlPointers(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_strokeLayers(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_noise(this, GDNoise2D__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_fieldPaths(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_noiseFrequencies(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_noiseOctaves(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_noisePersistence(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_noiseLacunarity(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_relativePointer(this, GDRelativePointer__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_timeScale(this, jd(1.0));
    jr_tpop(jfm);
    GDInstructionState__uset_saves(this, GDSceneSave__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_flock(this, GDFlock__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_vibration(this, GDDeviceVibration__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_objectTimers(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_tweens(this, GDPositionTweens__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_cursorSampleFrame(this, (-1));
    jr_tpop(jfm);
    GDInstructionState__uset_deferred(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_timerStarts(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_pausedTimers(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_layerRemainders(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_layerDeltas(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_frameTimes(this, ArrayDeque__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_lights(this, GDLightMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_topDown(this, GDTopDownMotion__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_roomCamera(this, GDRoomCamera__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_unitSelection(this, GDRtsSelection__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_sliderNumbers(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_paths(this, GDPathMotion__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_navigation(this, GDPathMotion__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_flashes(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_platforms(this, GDPlatformMotion__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_hedgehog(this, GDHedgehogMotion__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_worlds(this, ArrayList__new_1(1));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_jointConnectors(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_worldImages(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_followedViews(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_followLimits(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_controllerNames(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_controllerButtons(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_lastButtonIds(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_stickPositions(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_releasedGroups(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_linkedPresses(this, ArrayDeque__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_nearestByNode(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_instanceRandom(this, Random__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_instancePicks(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_oscillations(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_attachments(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_depthOffsets(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionState__uset_creationDepths(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDInstructionState__initFields(this);
}
GDInstructionState__new_0 :: proc() -> i64 {
    if GDInstructionState__sinit != 1 { GDInstructionState__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDInstructionState, jsize_GDInstructionState);
    GDInstructionState__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDInstructionState__m_cameraZoom_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_doubleValue_0(jm_getOrDefault_2(GDInstructionState__uget_cameraZooms(this), l_layer, Double__s_valueOf_1(jd(1.0)))), jfm); }
    return 0;
}
GDInstructionState__m_setCameraZoom_2 :: proc(this: i64, p_layer: i64, p_zoom: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_zoom: i64 = p_zoom;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jf(l_zoom) > jf(jd(0.0)))) && jt((jx(Double__s_isFinite_1(l_zoom)) or_break jbody)))), jfm) {
            jm_put_2(GDInstructionState__uget_cameraZooms(this), l_layer, Double__s_valueOf_1(l_zoom));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_contains_1(GDInstructionState__uget_dungeonLayers(this), l_layer)) or_break jbody)), jfm) {
                jm_projectView_3(this, l_layer, (jx(jm_cameraLeft_1(this, l_layer)) or_break jbody), (jx(jm_cameraTop_1(this, l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__m_copyCameraAngle_2 :: proc(this: i64, p_source: i64, p_destination: i64) -> i64 {
    l_source: i64 = p_source;
    l_destination: i64 = p_destination;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDInstructionState__uget_cameraAngles(this), l_destination, (jx(jm_getOrDefault_2(GDInstructionState__uget_cameraAngles(this), l_source, Double__s_valueOf_1(jd(0.0)))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_cameraLeft_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_intValue_0(jm_getOrDefault_2(GDInstructionState__uget_cameraX(this), l_layer, Integer__s_valueOf_1(0))), jfm); }
    return 0;
}
GDInstructionState__m_cameraTop_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_intValue_0(jm_getOrDefault_2(GDInstructionState__uget_cameraY(this), l_layer, Integer__s_valueOf_1(0))), jfm); }
    return 0;
}
GDInstructionState__m_installVoiceRecognition_1 :: proc(this: i64, p_service: i64) -> i64 {
    l_service: i64 = p_service;
    jfm := jr_enter();
        GDInstructionState__uset_voiceRecognition(this, l_service);
        jr_tpop(jfm);
    return 0;
}
GDInstructionState__m_firstMatch_2 :: proc(this: i64, p_event: i64, p_active: i64) -> i64 {
    l_event: i64 = p_event;
    l_active: i64 = p_active;
    jfm := jr_enter();
        if jr_tv(jt(l_active), jfm) {
            { return jr_tv(jm_add_1(GDInstructionState__uget_heldEvents(this), Integer__s_valueOf_1(l_event)), jfm); }
        }
        jm_remove_1(GDInstructionState__uget_heldEvents(this), Integer__s_valueOf_1(l_event));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GDInstructionState__m_booleanArgument_3 :: proc(this: i64, p_values: i64, p_numbers: i64, p_index: i64) -> i64 {
    l_values: i64 = p_values;
    l_numbers: i64 = p_numbers;
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(l_values != 0)) && jt(jb(l_index < (jx(jr_alen(l_values)) or_break jbody))))) && jt(jb((jx(jr_aget(l_values, l_index)) or_break jbody) != 0)))), jfm) {
            l_value: i64 = jr_own(jm_toString_0((jx(jr_aget(l_values, l_index)) or_break jbody))); defer jr_ldrop(&l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(jt(jb(jt((jx(Boolean__s_parseBoolean_1(l_value)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("1"), l_value)) or_break jbody)))) || jt(jm_equalsIgnoreCase_1(jr_str("yes"), l_value))), jfm); }
        }
        { return jr_tv(jb(jt(jb(jt(jb(l_numbers != 0)) && jt(jb(l_index < jr_alen(l_numbers))))) && jt(jb(jr_aget(l_numbers, l_index) != 0))), jfm); }
    }
    return 0;
}
GDInstructionState__m_swipePoint_1 :: proc(this: i64, p_expression: i64) -> i64 {
    l_expression: i64 = p_expression;
    jfm := jr_enter();
        { return jr_tv(jr_d2i(jm_measure_1(GDInstructionState__uget_objectSwipe(this), l_expression)), jfm); }
    return 0;
}
GDInstructionState__m_layerVisible_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
        { return jr_tv(jm_booleanValue_0(jm_getOrDefault_2(GDInstructionState__uget_layersVisible(this), l_name, Boolean__s_valueOf_1(1))), jfm); }
    return 0;
}
GDInstructionState__m_setLayerVisible_2 :: proc(this: i64, p_name: i64, p_visible: i64) -> i64 {
    l_name: i64 = p_name;
    l_visible: i64 = p_visible;
    jfm := jr_enter();
        jm_put_2(GDInstructionState__uget_layersVisible(this), l_name, Boolean__s_valueOf_1(l_visible));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_initiallyHidden_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
        jm_putIfAbsent_2(GDInstructionState__uget_layersVisible(this), l_name, Boolean__s_valueOf_1(0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_inside_2 :: proc(this: i64, p_layer: i64, p_point: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_point: i64 = p_point;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_inside_3(this, l_layer, (jx(jm_groupCoordinate_3(this, l_layer, (jx(jm_getX_0(l_point)) or_break jbody), 1)) or_break jbody), (jx(jm_groupCoordinate_3(this, l_layer, (jx(jm_getY_0(l_point)) or_break jbody), 0)) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstructionState__m_inside_3 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_layerVisible_1(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody))), jfm) {
            { return 0; }
        }
        if jr_tv(jt((jx(jm_hasPathOrigin_0(l_layer)) or_break jbody)), jfm) {
            { return jr_tv(jm_pathContains_2(l_layer, l_x, l_y), jfm); }
        }
        { return jr_tv(jm_isInside_6((jx(RectangleCollisionUtil__s_getInstance_0()) or_break jbody), (jx(jm_getXP_0(l_layer)) or_break jbody), (jx(jm_hitTop_0(l_layer)) or_break jbody), (jx(jm_getX2_0(l_layer)) or_break jbody), (jx(jm_hitBottom_0(l_layer)) or_break jbody), (jx(jm_sliderCoordinate_3(l_layer, l_x, l_y, 1)) or_break jbody), (jx(jm_sliderCoordinate_3(l_layer, l_x, l_y, 0)) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstructionState__m_enableBehavior_3 :: proc(this: i64, p_layer: i64, p_behavior: i64, p_enabled: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    l_enabled: i64 = p_enabled;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(l_enabled), jfm) {
            if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_disabledBehaviors(this), l_layer)) or_break jbody)), jfm) {
                jm_remove_1((jx(jm_get_1(GDInstructionState__uget_disabledBehaviors(this), l_layer)) or_break jbody), l_behavior);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else {
            if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_disabledBehaviors(this), l_layer)) or_break jbody))), jfm) {
                jm_put_2(GDInstructionState__uget_disabledBehaviors(this), l_layer, (jx(HashSet__new_0()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_add_1((jx(jm_get_1(GDInstructionState__uget_disabledBehaviors(this), l_layer)) or_break jbody), l_behavior);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_initializeBombPlayer_6 :: proc(this: i64, p_layer: i64, p_behavior: i64, p_id: i64, p_capacity: i64, p_range: i64, p_bombKey: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    l_id: i64 = p_id;
    l_capacity: i64 = p_capacity;
    l_range: i64 = p_range;
    l_bombKey: i64 = p_bombKey;
    jfm := jr_enter();
    jbody: {
        l_prefix: i64 = jr_own(jr_concat(jr_concat(jr_str("__behavior."), l_behavior), jr_str("."))); defer jr_ldrop(&l_prefix);
        jr_tpop(jfm);
        jm_set_3(GDInstructionState__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(l_prefix, jr_str("Id")), Double__s_valueOf_1(l_id));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstructionState__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(l_prefix, jr_str("InitialBombCapacity")), Double__s_valueOf_1(l_capacity));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstructionState__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(l_prefix, jr_str("InitialBombRange")), Double__s_valueOf_1(l_range));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstructionState__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(l_prefix, jr_str("BombCapacity")), Double__s_valueOf_1(l_capacity));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstructionState__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(l_prefix, jr_str("BombRange")), Double__s_valueOf_1(l_range));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstructionState__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(l_prefix, jr_str("IsDead")), Boolean__s_valueOf_1(0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_bombKey)) or_break jbody))), jfm) {
            jm_set_3(GDInstructionState__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_str("Keys.Bomb"), l_bombKey);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_enabled_2 :: proc(this: i64, p_layer: i64, p_behavior: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_disabledBehaviors(this), l_layer)) or_break jbody))) || jt(jnot(jm_contains_1((jx(jm_get_1(GDInstructionState__uget_disabledBehaviors(this), l_layer)) or_break jbody), l_behavior)))), jfm); }
    }
    return 0;
}
GDInstructionState__m_stack_1 :: proc(this: i64, p_owner: i64) -> i64 {
    l_owner: i64 = p_owner;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_stacks(this), l_owner)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_stacks(this), l_owner, (jx(ArrayList__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_stack: i64 = jr_own(jm_get_1(GDInstructionState__uget_stacks(this), l_owner)); defer jr_ldrop(&l_stack);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = ji(jm_size_0(l_stack) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_i = ji(l_i - 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_i >= 0)), jfm) { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0((jx(jm_get_1(l_stack, l_i)) or_break jbody))) or_break jbody)), jfm) {
                jm_removeAt_1(l_stack, l_i);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        { return jr_ret(l_stack, jfm); }
    }
    return 0;
}
GDInstructionState__m_configureFlip_3 :: proc(this: i64, p_layer: i64, p_front: i64, p_back: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_front: i64 = p_front;
    l_back: i64 = p_back;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_flipNames(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_flipNames(this), l_layer, jr_arrayOfR([]i64{l_front, l_back}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_flipped_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_flipNames(this), l_layer)) or_break jbody)) && jt(jm_equals_1(jr_aget(jm_get_1(GDInstructionState__uget_flipNames(this), l_layer), 1), (jx(jm_getAnimationFromIndex_1(jgetf_gdObject(l_layer), (jx(jgetf_animation(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody)))), jfm); }
    }
    return 0;
}
GDInstructionState__m_flip_2 :: proc(this: i64, p_layer: i64, p_back: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_back: i64 = p_back;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_flipNames(this), l_layer)) or_break jbody)), jfm) {
            l_name: i64 = jr_own(jr_aget(jm_get_1(GDInstructionState__uget_flipNames(this), l_layer), (1 if jt(l_back) else 0))); defer jr_ldrop(&l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_setAnimation_1(jgetf_gdObject(l_layer), (jx(jm_getAnimation_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_name)) or_break jbody))) or_break jbody)), jfm) {
                jm_resetAnimation_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__m_needsSpritePoints_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_isEmpty_0(GDInstructionState__uget_spritePoints(this)), jfm); }
    return 0;
}
GDInstructionState__m_registerPoint_5 :: proc(this: i64, p_name: i64, p_animation: i64, p_point: i64, p_x: i64, p_y: i64) -> i64 {
    l_name: i64 = p_name;
    l_animation: i64 = p_animation;
    l_point: i64 = p_point;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        jm_registerPoint_7(this, l_name, l_animation, l_point, l_x, l_y, 0, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_registerPoint_7 :: proc(this: i64, p_name: i64, p_animation: i64, p_point: i64, p_x: i64, p_y: i64, p_originX: i64, p_originY: i64) -> i64 {
    l_name: i64 = p_name;
    l_animation: i64 = p_animation;
    l_point: i64 = p_point;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    jfm := jr_enter();
        jm_put_2(GDInstructionState__uget_spritePoints(this), jr_concat(jr_concat(jr_concat(jr_concat(l_name, jr_str("/")), jr_strOfLong(l_animation)), jr_str("/")), l_point), jr_arrayOf([]i64{l_x, l_y, l_originX, l_originY}));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_hasOffsetOrigin_2 :: proc(this: i64, p_anyType: i64, p_point: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    l_point: i64 = p_point;
    jfm := jr_enter();
    jbody: {
        l_xy: i64 = jr_own(jm_get_1(GDInstructionState__uget_spritePoints(this), jr_concat(jr_concat(jr_concat(jr_concat(jgetf_name(l_anyType), jr_str("/")), jr_strOfLong((jx(jgetf_animation(l_anyType)) or_break jbody))), jr_str("/")), l_point))); defer jr_ldrop(&l_xy);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(l_xy != 0)) && jt((jb(jt(jb(jr_aget(l_xy, 2) != 0)) || jt(jb(jr_aget(l_xy, 3) != 0)))))), jfm); }
    }
    return 0;
}
GDInstructionState__m_spriteWorldPoint_3 :: proc(this: i64, p_anyType: i64, p_point: i64, p_horizontal: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    l_point: i64 = p_point;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        l_xy: i64 = jr_own(jm_get_1(GDInstructionState__uget_spritePoints(this), jr_concat(jr_concat(jr_concat(jr_concat(jgetf_name(l_anyType), jr_str("/")), jr_strOfLong((jx(jgetf_animation(l_anyType)) or_break jbody))), jr_str("/")), l_point))); defer jr_ldrop(&l_xy);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_base: i64 = (jm_X_0(l_anyType) if jt(l_horizontal) else jm_Y_0(l_anyType));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_xy == 0)), jfm) {
            { return jr_tv(l_base, jfm); }
        }
        l_x: i64 = jd2f(jd(jf(jd2f(jl2d((ji(jr_aget(l_xy, 0) - jr_aget(l_xy, 2)))))) * jf(jgetf_scaleX(l_anyType))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jd2f(jd(jf(jd2f(jl2d((ji(jr_aget(l_xy, 1) - jr_aget(l_xy, 3)))))) * jf(jgetf_scaleY(l_anyType))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_angle: i64 = Math__s_toRadians_1(jl2d(jm_Angle_0(l_anyType)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_offset: i64 = (jd(jf(jd(jf(l_x) * jf(Math__s_cos_1(l_angle)))) - jf(jd(jf(l_y) * jf(Math__s_sin_1(l_angle))))) if jt(l_horizontal) else jd(jf(jd(jf(l_x) * jf(Math__s_sin_1(l_angle)))) + jf(jd(jf(l_y) * jf(Math__s_cos_1(l_angle))))));
        jr_tpop(jfm);
        { return jr_tv(ji(l_base + ji(Math__s_round_1(l_offset))), jfm); }
    }
    return 0;
}
GDInstructionState__m_pointOffset_4 :: proc(this: i64, p_layer: i64, p_point: i64, p_axis: i64, p_fallback: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_point: i64 = p_point;
    l_axis: i64 = p_axis;
    l_fallback: i64 = p_fallback;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionState__uget_spritePoints(this))) or_break jbody)), jfm) {
            { return jr_tv(l_fallback, jfm); }
        }
        l_key: i64 = jr_own(jr_concat(jr_concat(jr_concat(jr_concat(jgetf_name(jgetf_gdObject(l_layer)), jr_str("/")), jr_strOfLong(jgetf_animation(jgetf_gdObject(l_layer)))), jr_str("/")), l_point)); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((jr_aget(jm_get_1(GDInstructionState__uget_spritePoints(this), l_key), l_axis) if jt((jx(jm_containsKey_1(GDInstructionState__uget_spritePoints(this), l_key)) or_break jbody)) else l_fallback), jfm); }
    }
    return 0;
}
GDInstructionState__m_pointerDown_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        l_code: i64 = (3 if jt((jx(jm_equalsIgnoreCase_1(jr_str("Right"), l_name)) or_break jbody)) else (2 if jt(jm_equalsIgnoreCase_1(jr_str("Middle"), l_name)) else 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jm_pointerDown_0(this)) && jt(jb(GDInstructionState__uget_pressedButton(this) == l_code))), jfm); }
    }
    return 0;
}
GDInstructionState__m_pressNumber_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDInstructionState__uget_pressNumber(this), jfm); }
    return 0;
}
GDInstructionState__m_touchBeganOnSide_2 :: proc(this: i64, p_left: i64, p_width: i64) -> i64 {
    l_left: i64 = p_left;
    l_width: i64 = p_width;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_4 := jr_own(GDInstructionState__uget_touchStarts(this)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
            jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                l_id: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_id); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_pressedPoints(this), l_id)) or_break jbody)) && jt(jb((jb((jx(jm_getX_0((jx(jm_get_1(GDInstructionState__uget_pressedPoints(this), l_id)) or_break jbody))) or_break jbody) < jidiv(l_width, 2))) == l_left)))), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_pointerDown_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jnot(jm_isEmpty_0(GDInstructionState__uget_pressedPoints(this))), jfm); }
    return 0;
}
GDInstructionState__m_randomIndex_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDInstructionState__uget_randomIndex(this), jfm); }
    return 0;
}
GDInstructionState__m_chooseRandom_2 :: proc(this: i64, p_layers: i64, p_visibility: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_visibility: i64 = p_visibility;
    jfm := jr_enter();
    jbody: {
        l_count: i64 = 0;
        GDInstructionState__uset_randomIndex(this, 0);
        jr_tpop(jfm);
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_index)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)) || jt((jb(jt(jb(l_visibility != 0)) && jt(jb((jb(l_visibility > 0)) != (jx(jm_isVisible_0(l_layer)) or_break jbody)))))))), jfm) {
                { continue; }
            }
            l_count = ji(l_count + 1);
            if jr_tv(jt(jb(jf(jd(jf(Math__s_random_0()) * jf(jl2d(l_count)))) < jf(jd(1.0)))), jfm) {
                GDInstructionState__uset_randomIndex(this, l_index);
                jr_tpop(jfm);
            }
            }
        }
        { return jr_tv(jb(l_count > 0), jfm); }
    }
    return 0;
}
GDInstructionState__m_pressedCenter_3 :: proc(this: i64, p_objects: i64, p_horizontal: i64, p_fallback: i64) -> i64 {
    l_objects: i64 = p_objects;
    l_horizontal: i64 = p_horizontal;
    l_fallback: i64 = p_fallback;
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_6 := true;
            for {
                if !jfirst_6 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_6 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(l_objects)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_objects, l_index)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_pressing_1(this, l_layer)) or_break jbody)), jfm) {
                { return jr_tv((jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) if jt(l_horizontal) else jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody))), jfm); }
            }
            }
        }
        { return jr_tv(l_fallback, jfm); }
    }
    return 0;
}
GDInstructionState__m_startingSelectors_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jb(jt(jb(GDInstructionState__uget_selectorStart(this) >= 0)) && jt(jb(GDInstructionState__uget_selectorStart(this) == GDInstructionState__uget_frameIndex(this)))), jfm); }
    return 0;
}
GDInstructionState__m_updateSelector_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDInstructionState__uget_selectorStart(this) < 0)), jfm) {
            GDInstructionState__uset_selectorStart(this, GDInstructionState__uget_frameIndex(this));
            jr_tpop(jfm);
        }
        jsetf_chosen((jx(jgetf_selector(l_layer)) or_break jbody), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(GDInstructionState__uget_clickEnds(this))) or_break jbody))), jfm) { break; }
            l_point: i64 = jr_own(jm_get_1(GDInstructionState__uget_clickEnds(this), l_index)); defer jr_ldrop(&l_point);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_clickStarts(this), l_index)) or_break jbody))) or_break jbody)) && jt((jx(jm_inside_2(this, l_layer, l_point)) or_break jbody)))), jfm) {
                jm_click_2((jx(jgetf_selector(l_layer)) or_break jbody), ji((jx(jm_getX_0(l_point)) or_break jbody) - (jx(jm_getXP_0(l_layer)) or_break jbody)), ji((jx(jm_getY_0(l_point)) or_break jbody) - (jx(jm_getYP_0(l_layer)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDInstructionState__m_pressingAny_1 :: proc(this: i64, p_objects: i64) -> i64 {
    l_objects: i64 = p_objects;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_8 := true;
            for {
                if !jfirst_8 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_8 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_objects)) or_break jbody))), jfm) { break; }
            if jr_tv(jt((jx(jm_pressing_1(this, (jx(jm_get_1(l_objects, l_i)) or_break jbody))) or_break jbody)), jfm) {
                { return 1; }
            }
            }
        }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_hasPointerInput_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jnot((jx(jm_isEmpty_0(GDInstructionState__uget_pressedPoints(this))) or_break jbody))) || jt(jnot(jm_isEmpty_0(GDInstructionState__uget_clickEnds(this))))), jfm); }
    }
    return 0;
}
GDInstructionState__m_updateSwitch_2 :: proc(this: i64, p_layer: i64, p_initial: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_initial: i64 = p_initial;
    jfm := jr_enter();
    jbody: {
        l_value: i64 = jm_booleanValue_0(jm_getOrDefault_2(GDInstructionState__uget_switches(this), l_layer, Boolean__s_valueOf_1(l_initial)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_previousSwitches(this), l_layer, Boolean__s_valueOf_1(l_value));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_switches(this), l_layer)) or_break jbody))), jfm) {
            jm_setSwitch_2(this, l_layer, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_clicked_1(this, l_layer)) or_break jbody)), jfm) {
            jm_setSwitch_2(this, l_layer, jnot(l_value));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_setSwitch_2 :: proc(this: i64, p_layer: i64, p_checked: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_checked: i64 = p_checked;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDInstructionState__uget_switches(this), l_layer, Boolean__s_valueOf_1(l_checked));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_setAnimation_1(jgetf_gdObject(l_layer), (jx(jm_getAnimationFromIndex_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (1 if jt(l_checked) else 0))) or_break jbody))) or_break jbody)), jfm) {
            jm_resetAnimation_0(l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_checked_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_booleanValue_0(jm_getOrDefault_2(GDInstructionState__uget_switches(this), l_layer, Boolean__s_valueOf_1(0))), jfm); }
    return 0;
}
GDInstructionState__m_justSwitched_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jb((jx(jm_checked_1(this, l_layer)) or_break jbody) == l_value)) && jt(jb(jm_booleanValue_0(jm_getOrDefault_2(GDInstructionState__uget_previousSwitches(this), l_layer, Boolean__s_valueOf_1(0))) != l_value))), jfm); }
    }
    return 0;
}
GDInstructionState__m_registerTouchStick_3 :: proc(this: i64, p_player: i64, p_identifier: i64, p_layers: i64) -> i64 {
    l_player: i64 = p_player;
    l_identifier: i64 = p_identifier;
    l_layers: i64 = p_layers;
    jfm := jr_enter();
        jm_put_2(GDInstructionState__uget_touchSticks(this), jr_concat(jr_concat(jr_strOfLong(l_player), jr_str(":")), l_identifier), l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_touchStick_3 :: proc(this: i64, p_player: i64, p_identifier: i64, p_angle: i64) -> i64 {
    l_player: i64 = p_player;
    l_identifier: i64 = p_identifier;
    l_angle: i64 = p_angle;
    jfm := jr_enter();
    jbody: {
        l_layers: i64 = jr_own(jm_get_1(GDInstructionState__uget_touchSticks(this), jr_concat(jr_concat(jr_strOfLong(l_player), jr_str(":")), l_identifier))); defer jr_ldrop(&l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_layers == 0)) || jt(jb((jx(jm_size_0(l_layers)) or_break jbody) == 0)))), jfm) {
            { return jd(0.0); }
        }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_9 := true;
            for {
                if !jfirst_9 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_9 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_index)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(jm_stickPosition_1(this, l_layer)) or_break jbody) != GDInstructionState__uget_idlePoint(this))), jfm) {
                { return jr_tv(jm_joystick_2(this, l_layer, l_angle), jfm); }
            }
            }
        }
        { return jr_tv((jm_joystick_2(this, (jx(jm_get_1(l_layers, 0)) or_break jbody), 1) if jt(l_angle) else jd(0.0)), jfm); }
    }
    return 0;
}
GDInstructionState__m_stickPosition_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_10 := jr_own((jx(jm_keySet_0(GDInstructionState__uget_pressedPoints(this))) or_break jbody)); defer jr_ldrop(&jiterable_10); jr_tpop(jfm);
            jiterator_10 := jr_own(jm_iterator_0(jiterable_10)); defer jr_ldrop(&jiterator_10); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_10), jfm) != 0 {
                l_id: i64 = jr_own(jm_next_0(jiterator_10)); defer jr_ldrop(&l_id); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_pressedPoints(this), l_id)) or_break jbody))) or_break jbody)) && jt((jx(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), l_id)) or_break jbody)))), jfm) {
                { return jr_ret(jm_get_1(GDInstructionState__uget_touchPoints(this), l_id), jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_ret(GDInstructionState__uget_idlePoint(this), jfm); }
    }
    return 0;
}
GDInstructionState__m_joystick_2 :: proc(this: i64, p_layer: i64, p_angle: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_angle: i64 = p_angle;
    jfm := jr_enter();
    jbody: {
        l_point: i64 = jr_own(jm_stickPosition_1(this, l_layer)); defer jr_ldrop(&l_point);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_point == GDInstructionState__uget_idlePoint(this))), jfm) {
            { return jr_tv((jm_doubleValue_0(jm_getOrDefault_2(GDInstructionState__uget_stickAngles(this), l_layer, Double__s_valueOf_1(jd(0.0)))) if jt(l_angle) else jd(0.0)), jfm); }
        }
        l_x: i64 = jl2d(ji(jm_getX_0(l_point) - jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jl2d(ji(jm_getY_0(l_point) - jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_radius: i64 = jr_dmax(jd(1.0), jd(jf(jl2d(jr_lmin(jgetf_width(jgetf_gdObject(l_layer)), jgetf_height(jgetf_gdObject(l_layer))))) * jf(jd(0.5))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jf(l_x) != jf(jd(0.0)))) || jt(jb(jf(l_y) != jf(jd(0.0)))))), jfm) {
            jm_put_2(GDInstructionState__uget_stickAngles(this), l_layer, Double__s_valueOf_1(Math__s_toDegrees_1(Math__s_atan2_2(l_y, l_x))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_tv((jm_doubleValue_0(jm_getOrDefault_2(GDInstructionState__uget_stickAngles(this), l_layer, Double__s_valueOf_1(jd(0.0)))) if jt(l_angle) else jr_dmin(jd(1.0), jd(jf(Math__s_hypot_2(l_x, l_y)) / jf(l_radius)))), jfm); }
    }
    return 0;
}
GDInstructionState__m_activateJoystick_2 :: proc(this: i64, p_layer: i64, p_pad: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_pad: i64 = p_pad;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_joystickPads(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_joystickPads(this), l_layer, (jx(jm_create_4(l_pad, this, (jx(jm_getXP_0(l_layer)) or_break jbody), jm_getYP_0(l_layer), (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_handle: i64 = jr_own(jm_get_1(GDInstructionState__uget_joystickPads(this), l_layer)); defer jr_ldrop(&l_handle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_radians: i64 = Math__s_toRadians_1(jm_joystick_2(this, l_layer, 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_distance: i64 = jd(jf(jd(jf(jm_joystick_2(this, l_layer, 0)) * jf(jl2d(jr_lmin(jgetf_width(jgetf_gdObject(l_layer)), jgetf_height(jgetf_gdObject(l_layer))))))) * jf(jd(0.5)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = ji(ji(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) - jidiv(jgetf_width(jgetf_gdObject(l_handle)), 2)) + ji(Math__s_round_1(jd(jf(l_distance) * jf(Math__s_cos_1(l_radians))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = ji(ji(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) - jidiv(jgetf_height(jgetf_gdObject(l_handle)), 2)) + ji(Math__s_round_1(jd(jf(l_distance) * jf(Math__s_sin_1(l_radians))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPosition_3(l_handle, l_x, l_y, ji((jx(jm_getZP_0(l_layer)) or_break jbody) + 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateGDObject_1(l_handle, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_pressingX_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_11 := jr_own((jx(jm_keySet_0(GDInstructionState__uget_pressedPoints(this))) or_break jbody)); defer jr_ldrop(&jiterable_11); jr_tpop(jfm);
            jiterator_11 := jr_own(jm_iterator_0(jiterable_11)); defer jr_ldrop(&jiterator_11); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_11), jfm) != 0 {
                l_id: i64 = jr_own(jm_next_0(jiterator_11)); defer jr_ldrop(&l_id); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_pressedPoints(this), l_id)) or_break jbody))) or_break jbody)) && jt((jx(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), l_id)) or_break jbody)))), jfm) {
                l_point: i64 = jr_own(jm_get_1(GDInstructionState__uget_touchPoints(this), l_id)); defer jr_ldrop(&l_point);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jm_sliderCoordinate_3(l_layer, (jx(jm_getX_0(l_point)) or_break jbody), (jx(jm_getY_0(l_point)) or_break jbody), 1), jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jm_getXP_0(l_layer), jfm); }
    }
    return 0;
}
GDInstructionState__m_pressedOutside_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_12 := jr_own((jx(jm_keySet_0(GDInstructionState__uget_pressedPoints(this))) or_break jbody)); defer jr_ldrop(&jiterable_12); jr_tpop(jfm);
            jiterator_12 := jr_own(jm_iterator_0(jiterable_12)); defer jr_ldrop(&jiterator_12); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_12), jfm) != 0 {
                l_id: i64 = jr_own(jm_next_0(jiterator_12)); defer jr_ldrop(&l_id); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt(jb(jt((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_pressedPoints(this), l_id)) or_break jbody))) or_break jbody)) && jt((jx(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), l_id)) or_break jbody)))) && jt(jnot((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_touchPoints(this), l_id)) or_break jbody))) or_break jbody))))), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_pressing_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_13 := jr_own((jx(jm_keySet_0(GDInstructionState__uget_pressedPoints(this))) or_break jbody)); defer jr_ldrop(&jiterable_13); jr_tpop(jfm);
            jiterator_13 := jr_own(jm_iterator_0(jiterable_13)); defer jr_ldrop(&jiterator_13); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_13), jfm) != 0 {
                l_id: i64 = jr_own(jm_next_0(jiterator_13)); defer jr_ldrop(&l_id); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_pressedPoints(this), l_id)) or_break jbody))) or_break jbody)) && jt((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_touchPoints(this), l_id)) or_break jbody))) or_break jbody)))), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_overPointer_3 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_14 := jr_own(GDInstructionState__uget_clickEnds(this)); defer jr_ldrop(&jiterable_14); jr_tpop(jfm);
            jiterator_14 := jr_own(jm_iterator_0(jiterable_14)); defer jr_ldrop(&jiterator_14); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_14), jfm) != 0 {
                l_point: i64 = jr_own(jm_next_0(jiterator_14)); defer jr_ldrop(&l_point); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_inside_2(this, l_layer, l_point)) or_break jbody)), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstructionState__uget_clickEnds(this))) or_break jbody))), jfm) {
            { return 0; }
        }
        { return jr_tv(jm_hovered_3(this, l_layer, l_x, l_y), jfm); }
    }
    return 0;
}
GDInstructionState__m_hovered_3 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_layerVisible_1(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody))), jfm) {
            { return 0; }
        }
        if true {
            jiterable_15 := jr_own((jx(jm_values_0(GDInstructionState__uget_touchPoints(this))) or_break jbody)); defer jr_ldrop(&jiterable_15); jr_tpop(jfm);
            jiterator_15 := jr_own(jm_iterator_0(jiterable_15)); defer jr_ldrop(&jiterator_15); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_15), jfm) != 0 {
                l_point: i64 = jr_own(jm_next_0(jiterator_15)); defer jr_ldrop(&l_point); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_inside_2(this, l_layer, l_point)) or_break jbody)), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_hasPathOrigin_0(l_layer)) or_break jbody)), jfm) {
            { return jr_tv(jm_pathContains_2(l_layer, l_x, l_y), jfm); }
        }
        { return jr_tv(jm_isInside_6((jx(RectangleCollisionUtil__s_getInstance_0()) or_break jbody), (jx(jm_getXP_0(l_layer)) or_break jbody), (jx(jm_hitTop_0(l_layer)) or_break jbody), (jx(jm_getX2_0(l_layer)) or_break jbody), (jx(jm_hitBottom_0(l_layer)) or_break jbody), l_x, l_y), jfm); }
    }
    return 0;
}
GDInstructionState__m_clickedIndex_1 :: proc(this: i64, p_layers: i64) -> i64 {
    l_layers: i64 = p_layers;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_16 := true;
            for {
                if !jfirst_16 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_16 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_layer)) or_break jbody))) && jt((jx(jm_clicked_1(this, l_layer)) or_break jbody)))), jfm) {
                { return jr_tv(l_i, jfm); }
            }
            }
        }
        { return (-1); }
    }
    return 0;
}
GDInstructionState__m_updateInputFocus_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstructionState__uget_clickEnds(this))) or_break jbody))), jfm) {
            l_last: i64 = ji(jm_size_0(GDInstructionState__uget_clickEnds(this)) - 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_focused: i64 = jb(jt(jb(jt(jb(jt((jx(jm_isVisible_0(l_layer)) or_break jbody)) && jt((jx(jgetf_sceneLayerVisible(l_layer)) or_break jbody)))) && jt((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_clickStarts(this), l_last)) or_break jbody))) or_break jbody)))) && jt(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_clickEnds(this), l_last)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_click_2((jx(GDTextInputFocus__s_getInstance_0()) or_break jbody), l_layer, l_focused);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_focused), jfm) {
                jm_press_2((jx(GDTextInputFocus__s_getInstance_0()) or_break jbody), l_layer, ji((jx(jm_getX_0((jx(jm_get_1(GDInstructionState__uget_clickEnds(this), l_last)) or_break jbody))) or_break jbody) - (jx(jm_getXP_0(l_layer)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__s_insideChoice_4 :: proc(p_layer: i64, p_point: i64, p_bounds: i64, p_start: i64) -> i64 {
    if GDInstructionState__sinit != 1 { GDInstructionState__clinit(); if jexc != 0 { return 0; } }
    l_layer: i64 = p_layer;
    l_point: i64 = p_point;
    l_bounds: i64 = p_bounds;
    l_start: i64 = p_start;
    jfm := jr_enter();
    jbody: {
        l_x: i64 = ji((ji((jx(jm_getX_0(l_point)) or_break jbody) - jm_getXP_0(l_layer))) * jr_aget(l_bounds, 0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = ji((ji((jx(jm_getY_0(l_point)) or_break jbody) - jm_getYP_0(l_layer))) * jr_aget(l_bounds, 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jgetf_width(jgetf_gdObject(l_layer));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jgetf_height(jgetf_gdObject(l_layer));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jt(jb(jt(jb(l_x >= ji(jr_aget(l_bounds, l_start) * l_width))) && jt(jb(l_x < ji((ji(jr_aget(l_bounds, l_start) + jr_aget(l_bounds, ji(l_start + 2)))) * l_width))))) && jt(jb(l_y >= ji(jr_aget(l_bounds, ji(l_start + 1)) * l_height))))) && jt(jb(l_y < ji((ji(jr_aget(l_bounds, ji(l_start + 1)) + jr_aget(l_bounds, ji(l_start + 3)))) * l_height)))), jfm); }
    }
    return 0;
}
GDInstructionState__m_dialogCoordinate_2 :: proc(this: i64, p_layer: i64, p_horizontal: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionState__uget_clickEnds(this))) or_break jbody)), jfm) {
            { return (-1); }
        }
        l_index: i64 = ji(jm_size_0(GDInstructionState__uget_clickEnds(this)) - 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_start: i64 = jr_own(jm_get_1(GDInstructionState__uget_clickStarts(this), l_index)); defer jr_ldrop(&l_start);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb((jx(jm_getX_0(l_start)) or_break jbody) < (jx(jm_getXP_0(l_layer)) or_break jbody))) || jt(jb((jx(jm_getX_0(l_start)) or_break jbody) >= (jx(jm_getX2_0(l_layer)) or_break jbody))))) || jt(jb((jx(jm_getY_0(l_start)) or_break jbody) < (jx(jm_getYP_0(l_layer)) or_break jbody))))) || jt(jb((jx(jm_getY_0(l_start)) or_break jbody) >= (jx(jm_getY2_0(l_layer)) or_break jbody))))), jfm) {
            { return (-1); }
        }
        l_end: i64 = jr_own(jm_get_1(GDInstructionState__uget_clickEnds(this), l_index)); defer jr_ldrop(&l_end);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((ji((jx(jm_getX_0(l_end)) or_break jbody) - jm_getXP_0(l_layer)) if jt(l_horizontal) else ji((jx(jm_getY_0(l_end)) or_break jbody) - jm_getYP_0(l_layer))), jfm); }
    }
    return 0;
}
GDInstructionState__m_titleHit_2 :: proc(this: i64, p_layer: i64, p_bounds: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_bounds: i64 = p_bounds;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_layerVisible_1(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody))), jfm) {
            { return (-1); }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_17 := true;
            for {
                if !jfirst_17 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_17 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDInstructionState__uget_clickEnds(this))) or_break jbody))), jfm) { break; }
            if true {
                l_start: i64 = 2; jr_tpop(jfm);
                jfirst_18 := true;
                for {
                    if !jfirst_18 {
                        l_start = ji(l_start + 4); jr_tpop(jfm);
                    }
                    jfirst_18 = false;
                    if !jr_tv(jt(jb(ji(l_start + 3) < (jx(jr_alen(l_bounds)) or_break jbody))), jfm) { break; }
                if jr_tv(jt(jb(jt((jx(GDInstructionState__s_insideChoice_4(l_layer, (jx(jm_get_1(GDInstructionState__uget_clickStarts(this), l_i)) or_break jbody), l_bounds, l_start)) or_break jbody)) && jt((jx(GDInstructionState__s_insideChoice_4(l_layer, (jx(jm_get_1(GDInstructionState__uget_clickEnds(this), l_i)) or_break jbody), l_bounds, l_start)) or_break jbody)))), jfm) {
                    { return jr_tv(jidiv((ji(l_start - 2)), 4), jfm); }
                }
                }
            }
            }
        }
        { return (-1); }
    }
    return 0;
}
GDInstructionState__m_choiceClicked_2 :: proc(this: i64, p_layer: i64, p_bounds: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_bounds: i64 = p_bounds;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_layerVisible_1(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody))), jfm) {
            { return 0; }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_19 := true;
            for {
                if !jfirst_19 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_19 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDInstructionState__uget_clickEnds(this))) or_break jbody))), jfm) { break; }
            if true {
                l_start: i64 = 2; jr_tpop(jfm);
                jfirst_20 := true;
                for {
                    if !jfirst_20 {
                        l_start = ji(l_start + 4); jr_tpop(jfm);
                    }
                    jfirst_20 = false;
                    if !jr_tv(jt(jb(ji(l_start + 3) < (jx(jr_alen(l_bounds)) or_break jbody))), jfm) { break; }
                if jr_tv(jt(jb(jt((jx(GDInstructionState__s_insideChoice_4(l_layer, (jx(jm_get_1(GDInstructionState__uget_clickStarts(this), l_i)) or_break jbody), l_bounds, l_start)) or_break jbody)) && jt((jx(GDInstructionState__s_insideChoice_4(l_layer, (jx(jm_get_1(GDInstructionState__uget_clickEnds(this), l_i)) or_break jbody), l_bounds, l_start)) or_break jbody)))), jfm) {
                    { return 1; }
                }
                }
            }
            }
        }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_hasDialogueClick_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jnot(jm_isEmpty_0(GDInstructionState__uget_clickEnds(this))), jfm); }
    return 0;
}
GDInstructionState__m_clicked_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_21 := true;
            for {
                if !jfirst_21 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_21 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDInstructionState__uget_clickEnds(this))) or_break jbody))), jfm) { break; }
            if jr_tv(jt(jb(jt((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_clickStarts(this), l_i)) or_break jbody))) or_break jbody)) && jt((jx(jm_inside_2(this, l_layer, (jx(jm_get_1(GDInstructionState__uget_clickEnds(this), l_i)) or_break jbody))) or_break jbody)))), jfm) {
                GDInstructionState__uset_clickedObject(this, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody));
                jr_tpop(jfm);
                { return 1; }
            }
            }
        }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_groupCoordinate_3 :: proc(this: i64, p_layer: i64, p_pixel: i64, p_horizontal: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_pixel: i64 = p_pixel;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        l_name: i64 = jr_own(jgetf_gdLayerName(jgetf_gdObject(l_layer))); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot(GDInstructionState__uget_groupCamera(this))) || jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_followedViews(this), l_name)) or_break jbody))))), jfm) {
            { return jr_tv(l_pixel, jfm); }
        }
        l_util: i64 = jr_own(GDUtil__s_getInstance_0()); defer jr_ldrop(&l_util);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_center: i64 = jidiv(((jm_SceneWindowWidth_0(l_util) if jt(l_horizontal) else jm_SceneWindowHeight_0(l_util))), 2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(ji(ji((jx(jm_projectedOrigin_2(this, l_name, l_horizontal)) or_break jbody) + l_center) + ji(Math__s_round_1(jd(jf(jl2d((ji(l_pixel - l_center)))) / jf(jm_cameraZoom_1(this, l_name)))))), jfm); }
    }
    return 0;
}
GDInstructionState__m_overNamedObjects_4 :: proc(this: i64, p_scene: i64, p_game: i64, p_name: i64, p_point: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_name: i64 = p_name;
    l_point: i64 = p_point;
    jfm := jr_enter();
    jbody: {
        l_members: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_members);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_3(GDInstructionState__uget_variables(this), l_scene, l_name, l_members);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(l_members)) or_break jbody)), jfm) {
            jm_collect_3(GDInstructionState__uget_variables(this), l_game, l_name, l_members);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if true {
            jiterable_26 := jr_own(l_members); defer jr_ldrop(&jiterable_26); jr_tpop(jfm);
            jiterator_26 := jr_own(jm_iterator_0(jiterable_26)); defer jr_ldrop(&jiterator_26); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_26), jfm) != 0 {
                l_item: i64 = jr_own(jm_next_0(jiterator_26)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt(jb(jt((jx(jm_isDestroyed_0(l_item)) or_break jbody)) || jt(jnot((jx(jm_isVisible_0(l_item)) or_break jbody))))) || jt(jnot((jx(jm_layerVisible_1(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_item))) or_break jbody))) or_break jbody))))), jfm) {
                { continue; }
            }
            l_x: i64 = jm_groupCoordinate_3(this, l_item, (jx(jm_getX_0(l_point)) or_break jbody), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jm_groupCoordinate_3(this, l_item, (jx(jm_getY_0(l_point)) or_break jbody), 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(jgetf_viewControl(l_item)) or_break jbody) != (jx(GDViewControl__sget_EMPTY()) or_break jbody))), jfm) {
                if jr_tv(jt((jx(jm_contains_2((jx(jgetf_viewControl(l_item)) or_break jbody), ji(l_x - (jx(jm_getXP_0(l_item)) or_break jbody)), ji(l_y - (jx(jm_getYP_0(l_item)) or_break jbody)))) or_break jbody)), jfm) {
                    { return 1; }
                }
            } else if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x >= (jx(jm_getXP_0(l_item)) or_break jbody))) && jt(jb(l_x < (jx(jm_getX2_0(l_item)) or_break jbody))))) && jt(jb(l_y >= (jx(jm_getYP_0(l_item)) or_break jbody))))) && jt(jb(l_y < (jx(jm_getY2_0(l_item)) or_break jbody))))), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_usesGroupCamera_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jb(jt(GDInstructionState__uget_groupCamera(this)) && jt(jm_containsKey_1(GDInstructionState__uget_followedViews(this), l_layer))), jfm); }
    return 0;
}
GDInstructionState__m_dragCancelled_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_contains_1(GDInstructionState__uget_cancelledDrags(this), l_layer), jfm); }
    return 0;
}
GDInstructionState__m_cancelDrag_3 :: proc(this: i64, p_layer: i64, p_duration: i64, p_easing: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_duration: i64 = p_duration;
    l_easing: i64 = p_easing;
    jfm := jr_enter();
    jbody: {
        l_origin: i64 = jr_own(jm_get_1(GDInstructionState__uget_dragOrigins(this), l_layer)); defer jr_ldrop(&l_origin);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_origin == 0)) || jt(jb(jgetf_anyType(l_origin) != (jx(jgetf_gdObject(l_layer)) or_break jbody))))) || jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)))) || jt((jx(jm_dragging_2(this, l_layer, (jx(jgetf_behavior(l_origin)) or_break jbody))) or_break jbody)))) || jt((jx(jm_containsKey_1(GDInstructionState__uget_dragReturns(this), l_layer)) or_break jbody)))), jfm) {
            { return 0; }
        }
        jm_startPosition_8(GDInstructionState__uget_tweens(this), l_layer, GDInstructionState__sget_RETURN_TWEEN(), jl2d(jgetf_x(l_origin)), (jx(jl2d(jgetf_y(l_origin))) or_break jbody), l_easing, (jx(jm_sceneTime_0(this)) or_break jbody), jr_lmax(0, l_duration), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_enableBehavior_3(this, l_layer, (jx(jgetf_behavior(l_origin)) or_break jbody), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_dragReturns(this), l_layer, l_origin);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_dragOrigins(this), l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_finishDragReturns_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionState__uget_dragReturns(this))) or_break jbody)), jfm) {
            { return 0; }
        }
        l_layers: i64 = jr_own(jm_iterator_0((jx(jm_keySet_0(GDInstructionState__uget_dragReturns(this))) or_break jbody))); defer jr_ldrop(&l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        for jr_tv(jt((jx(jm_hasNext_0(l_layers)) or_break jbody)), jfm) {
            l_layer: i64 = jr_own(jm_next_0(l_layers)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_origin: i64 = jr_own(jm_get_1(GDInstructionState__uget_dragReturns(this), l_layer)); defer jr_ldrop(&l_origin);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)) || jt(jb(jgetf_gdObject(l_layer) != (jx(jgetf_anyType(l_origin)) or_break jbody))))), jfm) {
                jm_remove_0(l_layers);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_finished_2(GDInstructionState__uget_tweens(this), l_layer, GDInstructionState__sget_RETURN_TWEEN())) or_break jbody)), jfm) {
                jm_enableBehavior_3(this, l_layer, (jx(jgetf_behavior(l_origin)) or_break jbody), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(GDInstructionState__uget_cancelledDrags(this), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_remove_0(l_layers);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__m_dragging_2 :: proc(this: i64, p_layer: i64, p_behavior: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_28 := jr_own((jx(jm_values_0(GDInstructionState__uget_drags(this))) or_break jbody)); defer jr_ldrop(&jiterable_28); jr_tpop(jfm);
            jiterator_28 := jr_own(jm_iterator_0(jiterable_28)); defer jr_ldrop(&jiterator_28); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_28), jfm) != 0 {
                l_drag: i64 = jr_own(jm_next_0(jiterator_28)); defer jr_ldrop(&l_drag); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt(jb((jx(jgetf_layer(l_drag)) or_break jbody) == l_layer)) && jt((jx(jm_equals_1(l_behavior, (jx(jgetf_behavior(l_drag)) or_break jbody))) or_break jbody)))), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_dropped_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_contains_1(GDInstructionState__uget_dropped(this), l_layer), jfm); }
    return 0;
}
GDInstructionState__m_beginDrag_5 :: proc(this: i64, p_id: i64, p_candidates: i64, p_behavior: i64, p_originX: i64, p_originY: i64) -> i64 {
    l_id: i64 = p_id;
    l_candidates: i64 = p_candidates;
    l_behavior: i64 = p_behavior;
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_pressedPoints(this), Integer__s_valueOf_1(l_id))) or_break jbody))), jfm) {
            { return 0; }
        }
        l_point: i64 = jr_own(jm_get_1(GDInstructionState__uget_pressedPoints(this), Integer__s_valueOf_1(l_id))); defer jr_ldrop(&l_point);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_selected: i64 = jm_pickAt_3(this, l_candidates, ji((jx(jm_getX_0(l_point)) or_break jbody) + ji(Math__s_round_1(l_originX))), ji((jx(jm_getY_0(l_point)) or_break jbody) + ji(Math__s_round_1(l_originY))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_selected < 0)), jfm) {
            { return 0; }
        }
        l_layer: i64 = jr_own(jm_get_1(l_candidates, l_selected)); defer jr_ldrop(&l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot((jx(jm_enabled_2(this, l_layer, l_behavior)) or_break jbody))) || jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_drags(this), Integer__s_valueOf_1(l_id))) or_break jbody)) && jt(jb((jx(jm_getZP_0((jx(jgetf_layer(jm_get_1(GDInstructionState__uget_drags(this), Integer__s_valueOf_1(l_id)))) or_break jbody))) or_break jbody) > (jx(jm_getZP_0(l_layer)) or_break jbody))))), jfm) {
            { return 0; }
        }
        if true {
            jiterable_29 := jr_own((jx(jm_values_0(GDInstructionState__uget_drags(this))) or_break jbody)); defer jr_ldrop(&jiterable_29); jr_tpop(jfm);
            jiterator_29 := jr_own(jm_iterator_0(jiterable_29)); defer jr_ldrop(&jiterator_29); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_29), jfm) != 0 {
                l_active: i64 = jr_own(jm_next_0(jiterator_29)); defer jr_ldrop(&l_active); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb((jx(jgetf_layer(l_active)) or_break jbody) == l_layer)), jfm) {
                { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_dragOrigins(this), l_layer, (jx(DragOrigin__new_2(l_layer, l_behavior)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_drags(this), Integer__s_valueOf_1(l_id), (jx(Drag__new_4(l_layer, l_behavior, (jx(jm_groupCoordinate_3(this, l_layer, (jx(jm_getX_0(l_point)) or_break jbody), 1)) or_break jbody), (jx(jm_groupCoordinate_3(this, l_layer, (jx(jm_getY_0(l_point)) or_break jbody), 0)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_startTouch_2 :: proc(this: i64, p_id: i64, p_point: i64) -> i64 {
    l_id: i64 = p_id;
    l_point: i64 = p_point;
    jfm := jr_enter();
    jbody: {
        jm_pressed_2(GDInstructionState__uget_relativePointer(this), l_id, l_point);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_drags(this), Integer__s_valueOf_1(l_id));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_pressedButton(this, (jx(jm_latestButton_0((jx(GDPointer__s_getInstance_0()) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jr_tv(jt(jb(GDInstructionState__uget_pressedButton(this) == 1)), jfm) {
            jm_controlInput_4(this, l_id, l_point, 1, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDInstructionState__uset_pressNumber(this, jladd(GDInstructionState__uget_pressNumber(this), 1));
        jr_tpop(jfm);
        GDInstructionState__uset_touchStarted(this, 1);
        jr_tpop(jfm);
        if jr_tv(jt(jb(GDInstructionState__uget_pressedButton(this) == 1)), jfm) {
            jm_begin_3(GDInstructionState__uget_swipe(this), l_id, l_point, GDInstructionState__uget_sceneMillis(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_begin_3(GDInstructionState__uget_objectSwipe(this), l_id, l_point, GDInstructionState__uget_sceneMillis(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_add_1(GDInstructionState__uget_touchStarts(this), Integer__s_valueOf_1(l_id));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_pressedPoints(this), Integer__s_valueOf_1(l_id), l_point);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id), l_point);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_moveTouch_3 :: proc(this: i64, p_id: i64, p_point: i64, p_ended: i64) -> i64 {
    l_id: i64 = p_id;
    l_point: i64 = p_point;
    l_ended: i64 = p_ended;
    jfm := jr_enter();
    jbody: {
        jm_controlInput_4(this, l_id, l_point, 0, l_ended);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_move_5(GDInstructionState__uget_swipe(this), l_id, l_point, l_ended, GDInstructionState__uget_sceneMillis(this), GDInstructionState__uget_frameIndex(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_move_5(GDInstructionState__uget_objectSwipe(this), l_id, l_point, l_ended, GDInstructionState__uget_sceneMillis(this), GDInstructionState__uget_frameIndex(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_drags(this), Integer__s_valueOf_1(l_id))) or_break jbody)), jfm) {
            l_drag: i64 = jr_own(jm_get_1(GDInstructionState__uget_drags(this), Integer__s_valueOf_1(l_id))); defer jr_ldrop(&l_drag);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0((jx(jgetf_layer(l_drag)) or_break jbody))) or_break jbody))) && jt((jx(jm_enabled_2(this, jgetf_layer(l_drag), (jx(jgetf_behavior(l_drag)) or_break jbody))) or_break jbody)))), jfm) {
                l_previous: i64 = jr_own(jm_getOrDefault_2(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id), l_point)); defer jr_ldrop(&l_previous);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jnot(l_ended)) || jt(jb((jx(jm_getX_0(l_previous)) or_break jbody) != (jx(jm_getX_0(l_point)) or_break jbody))))) || jt(jb((jx(jm_getY_0(l_previous)) or_break jbody) != (jx(jm_getY_0(l_point)) or_break jbody))))), jfm) {
                    jm_setPosition_3(jgetf_layer(l_drag), ji(jm_groupCoordinate_3(this, (jx(jgetf_layer(l_drag)) or_break jbody), (jx(jm_getX_0(l_point)) or_break jbody), 1) - jgetf_offsetX(l_drag)), ji(jm_groupCoordinate_3(this, (jx(jgetf_layer(l_drag)) or_break jbody), (jx(jm_getY_0(l_point)) or_break jbody), 0) - jgetf_offsetY(l_drag)), (jx(jm_getZP_0((jx(jgetf_layer(l_drag)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_updateGDObject_1((jx(jgetf_layer(l_drag)) or_break jbody), 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(l_ended), jfm) {
                    jm_add_1(GDInstructionState__uget_dropped(this), (jx(jgetf_layer(l_drag)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else {
                jm_remove_1(GDInstructionState__uget_drags(this), Integer__s_valueOf_1(l_id));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(l_ended), jfm) {
                jm_remove_1(GDInstructionState__uget_drags(this), Integer__s_valueOf_1(l_id));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        jm_moved_3(GDInstructionState__uget_relativePointer(this), l_id, l_point, l_ended);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_ended), jfm) {
            jm_add_1(GDInstructionState__uget_touchEnds(this), Integer__s_valueOf_1(l_id));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_pressedPoints(this), Integer__s_valueOf_1(l_id))) or_break jbody)), jfm) {
                jm_add_1(GDInstructionState__uget_clickStarts(this), (jx(jm_remove_1(GDInstructionState__uget_pressedPoints(this), Integer__s_valueOf_1(l_id))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(GDInstructionState__uget_clickEnds(this), l_point);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_remove_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id))) or_break jbody)), jfm) {
            jm_put_2(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id), l_point);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_updateButton_14 :: proc(this: i64, p_layer: i64, p_type: i64, p_asset: i64, p_idle: i64, p_focused: i64, p_pressed: i64, p_easeIn: i64, p_easeOut: i64, p_fadeIn: i64, p_fadeOut: i64, p_thickness: i64, p_outline: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_type: i64 = p_type;
    l_asset: i64 = p_asset;
    l_idle: i64 = p_idle;
    l_focused: i64 = p_focused;
    l_pressed: i64 = p_pressed;
    l_easeIn: i64 = p_easeIn;
    l_easeOut: i64 = p_easeOut;
    l_fadeIn: i64 = p_fadeIn;
    l_fadeOut: i64 = p_fadeOut;
    l_thickness: i64 = p_thickness;
    l_outline: i64 = p_outline;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jgetf_sceneLayerVisible(l_layer)) or_break jbody))) || jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb((jx(jgetf_bitmapText(l_layer)) or_break jbody) != (jx(GDBitmapText__sget_EMPTY()) or_break jbody))) && jt(jb((jx(jm_width_0((jx(jgetf_bitmapText(l_layer)) or_break jbody))) or_break jbody) > 0)))) && jt(jb((jx(jm_height_0((jx(jgetf_bitmapText(l_layer)) or_break jbody))) or_break jbody) > 0)))) && jt((jb(jt(jb(jt(jb(jt(jb(jgetf_width(jgetf_gdObject(l_layer)) != (jx(jm_width_0((jx(jgetf_bitmapText(l_layer)) or_break jbody))) or_break jbody))) || jt(jb(jgetf_height(jgetf_gdObject(l_layer)) != (jx(jm_height_0((jx(jgetf_bitmapText(l_layer)) or_break jbody))) or_break jbody))))) || jt(jb(jm_getWidth_0(l_layer) != (jx(jm_width_0((jx(jgetf_bitmapText(l_layer)) or_break jbody))) or_break jbody))))) || jt(jb(jm_getHeight_0(l_layer) != (jx(jm_height_0((jx(jgetf_bitmapText(l_layer)) or_break jbody))) or_break jbody)))))))), jfm) {
            jm_setTextGeometry_2(l_layer, jm_width_0((jx(jgetf_bitmapText(l_layer)) or_break jbody)), (jx(jm_height_0((jx(jgetf_bitmapText(l_layer)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_down: i64 = jm_pressing_1(this, l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_over: i64 = jb(jt(jnot((jx(jm_pressedOutside_1(this, l_layer)) or_break jbody))) && jt(jm_hovered_3(this, l_layer, l_x, l_y)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_active: i64 = jb(jt(l_down) || jt(l_over));
        jr_tpop(jfm);
        if jr_tv(jt(jb((jx(jgetf_bitmapText(l_layer)) or_break jbody) != (jx(GDBitmapText__sget_EMPTY()) or_break jbody))), jfm) {
            l_effect: i64 = jr_own((l_pressed if jt(l_down) else (l_focused if jt(l_over) else l_idle))); defer jr_ldrop(&l_effect);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("ButtonObjectEffects"))) or_break jbody)), jfm) {
                jm_buttonOutline_2((jx(jgetf_bitmapText(l_layer)) or_break jbody), (0 if jt((jx(jm_isEmpty_0(l_effect)) or_break jbody)) else l_thickness), l_outline);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_endsWith_1(l_type, jr_str("ButtonColorTintTween"))) or_break jbody)) && jt(jnot((jx(jm_isEmpty_0(l_effect)) or_break jbody))))), jfm) {
                jm_setTint_1((jx(jgetf_bitmapText(l_layer)) or_break jbody), (jx(GDRichText__s_rgb_1(l_effect)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jgetf_buttonEffect(l_layer)) or_break jbody) == (jx(GDButtonEffect__sget_EMPTY()) or_break jbody))), jfm) {
            jsetf_buttonEffect(l_layer, (jx(GDButtonEffect__new_4(l_type, l_asset, l_thickness, l_outline)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_update_6((jx(jgetf_buttonEffect(l_layer)) or_break jbody), l_layer, (jr_str("Pressed") if jt(l_down) else (jr_str("Focused") if jt(l_over) else jr_str("Idle"))), (l_pressed if jt(l_down) else (l_focused if jt(l_over) else l_idle)), (jx(jm_sceneTime_0(this)) or_break jbody), (l_easeIn if jt(l_active) else l_easeOut), (l_fadeIn if jt(l_active) else l_fadeOut));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_spawner_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_spawners(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_spawners(this), l_layer, (jx(GDObjectSpawner__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDInstructionState__uget_spawners(this), l_layer), jfm); }
    }
    return 0;
}
GDInstructionState__m_stepLinkedPaths_8 :: proc(this: i64, p_layers: i64, p_behavior: i64, p_elapsed: i64, p_acceleration: i64, p_maximum: i64, p_rotate: i64, p_rotationSpeed: i64, p_offset: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_behavior: i64 = p_behavior;
    l_elapsed: i64 = p_elapsed;
    l_acceleration: i64 = p_acceleration;
    l_maximum: i64 = p_maximum;
    l_rotate: i64 = p_rotate;
    l_rotationSpeed: i64 = p_rotationSpeed;
    l_offset: i64 = p_offset;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_30 := true;
            for {
                if !jfirst_30 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_30 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_actor: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_actor);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_actor)) or_break jbody)), jfm) {
                jm_remove_1(GDInstructionState__uget_linkMotion(this), l_actor);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_linkMotion(this), l_actor)) or_break jbody)) && jt((jx(jm_enabled_2(this, l_actor, l_behavior)) or_break jbody)))), jfm) {
                jm_step_7(jm_get_1(GDInstructionState__uget_linkMotion(this), l_actor), l_actor, (jx(jm_layerDelta_2(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_actor))) or_break jbody), l_elapsed)) or_break jbody), l_acceleration, l_maximum, l_rotate, l_rotationSpeed, l_offset);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDInstructionState__m_stepTurrets_3 :: proc(this: i64, p_layers: i64, p_name: i64, p_elapsed: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_name: i64 = p_name;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_31 := true;
            for {
                if !jfirst_31 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_31 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_layer)) or_break jbody))) && jt((jx(jm_enabled_2(this, l_layer, l_name)) or_break jbody)))), jfm) {
                jm_step_2(jm_turret_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_name), l_layer, (jx(jm_layerDelta_2(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody), l_elapsed)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDInstructionState__m_updateAbilities_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        jm_begin_1((jx(jgetf_abilities(l_layer)) or_break jbody), (jx(jm_sceneTime_0(this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)) || jt(jnot((jx(jgetf_sceneLayerVisible(l_layer)) or_break jbody))))) || jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt((jx(jm_keys_0((jx(jgetf_abilities(l_layer)) or_break jbody))) or_break jbody)), jfm) {
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_32 := true;
                for {
                    if !jfirst_32 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_32 = false;
                    if !jr_tv(jt(jb(l_index < (jx(jm_count_0((jx(jgetf_abilities(l_layer)) or_break jbody))) or_break jbody))), jfm) { break; }
                l_key: i64 = jr_own(jm_key_1((jx(jgetf_abilities(l_layer)) or_break jbody), l_index)); defer jr_ldrop(&l_key);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_key)) or_break jbody))), jfm) {
                    jm_input_3((jx(jgetf_abilities(l_layer)) or_break jbody), l_index, (jx(jm_held_1(this, l_key)) or_break jbody), (jx(jm_justPressed_1(this, l_key)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
        }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_33 := true;
            for {
                if !jfirst_33 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_33 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(GDInstructionState__uget_clickStarts(this))) or_break jbody))), jfm) { break; }
            l_down: i64 = jr_own(jm_get_1(GDInstructionState__uget_clickStarts(this), l_index)); defer jr_ldrop(&l_down);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_up: i64 = jr_own(jm_get_1(GDInstructionState__uget_clickEnds(this), l_index)); defer jr_ldrop(&l_up);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_click_4((jx(jgetf_abilities(l_layer)) or_break jbody), ji((jx(jm_getX_0(l_down)) or_break jbody) - (jx(jm_getXP_0(l_layer)) or_break jbody)), ji((jx(jm_getY_0(l_down)) or_break jbody) - (jx(jm_getYP_0(l_layer)) or_break jbody)), ji((jx(jm_getX_0(l_up)) or_break jbody) - (jx(jm_getXP_0(l_layer)) or_break jbody)), ji((jx(jm_getY_0(l_up)) or_break jbody) - (jx(jm_getYP_0(l_layer)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__m_updateScroll_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jgetf_sceneLayerVisible(l_layer)) or_break jbody))) || jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)))), jfm) {
            jm_end_0((jx(jgetf_scrollView(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_x: i64 = jm_getXP_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_getYP_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_34 := jr_own((jx(jm_keySet_0(GDInstructionState__uget_pressedPoints(this))) or_break jbody)); defer jr_ldrop(&jiterable_34); jr_tpop(jfm);
            jiterator_34 := jr_own(jm_iterator_0(jiterable_34)); defer jr_ldrop(&jiterator_34); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_34), jfm) != 0 {
                l_id: i64 = jm_intValue_0(jm_next_0(jiterator_34)); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_start: i64 = jr_own(jm_get_1(GDInstructionState__uget_pressedPoints(this), Integer__s_valueOf_1(l_id))); defer jr_ldrop(&l_start);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id))) or_break jbody)), jfm) {
                jm_drag_5((jx(jgetf_scrollView(l_layer)) or_break jbody), l_id, ji((jx(jm_getX_0(l_start)) or_break jbody) - l_x), ji((jx(jm_getY_0(l_start)) or_break jbody) - l_y), ji((jx(jm_getY_0((jx(jm_get_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id))) or_break jbody))) or_break jbody) - l_y), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_35 := true;
            for {
                if !jfirst_35 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_35 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDInstructionState__uget_clickStarts(this))) or_break jbody))), jfm) { break; }
            l_start: i64 = jr_own(jm_get_1(GDInstructionState__uget_clickStarts(this), l_i)); defer jr_ldrop(&l_start);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_drag_5((jx(jgetf_scrollView(l_layer)) or_break jbody), 0, ji((jx(jm_getX_0(l_start)) or_break jbody) - l_x), ji((jx(jm_getY_0(l_start)) or_break jbody) - l_y), ji((jx(jm_getY_0((jx(jm_get_1(GDInstructionState__uget_clickEnds(this), l_i)) or_break jbody))) or_break jbody) - l_y), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionState__uget_pressedPoints(this))) or_break jbody)), jfm) {
            jm_end_0((jx(jgetf_scrollView(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_pinching_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jb(jm_size_0(GDInstructionState__uget_touchPoints(this)) == 2), jfm); }
    return 0;
}
GDInstructionState__m_pinchCenter_2 :: proc(this: i64, p_horizontal: i64, p_layer: i64) -> i64 {
    l_horizontal: i64 = p_horizontal;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_pinching_0(this)) or_break jbody))), jfm) {
            { return jd(0.0); }
        }
        l_sum: i64 = jd(0.0);
        if true {
            jiterable_36 := jr_own((jx(jm_values_0(GDInstructionState__uget_touchPoints(this))) or_break jbody)); defer jr_ldrop(&jiterable_36); jr_tpop(jfm);
            jiterator_36 := jr_own(jm_iterator_0(jiterable_36)); defer jr_ldrop(&jiterator_36); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_36), jfm) != 0 {
                l_point: i64 = jr_own(jm_next_0(jiterator_36)); defer jr_ldrop(&l_point); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_sum = jd(jf(l_sum) + jf(jl2d((jm_getX_0(l_point) if jt(l_horizontal) else jm_getY_0(l_point)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jd(jf(jd(jf(l_sum) / jf(jd(2.0)))) + jf(jl2d(((jm_cameraLeft_1(this, l_layer) if jt(l_horizontal) else jm_cameraTop_1(this, l_layer)))))), jfm); }
    }
    return 0;
}
GDInstructionState__m_startedTouches_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_size_0(GDInstructionState__uget_touchStarts(this)), jfm); }
    return 0;
}
GDInstructionState__m_hasPointer_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_tv(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id)), jfm); }
    return 0;
}
GDInstructionState__m_startedId_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_index < 0)) || jt(jb(l_index >= (jx(jm_size_0(GDInstructionState__uget_touchStarts(this))) or_break jbody))))), jfm) {
            { return (-1); }
        }
        { return jr_tv(jm_intValue_0(jm_get_1(GDInstructionState__uget_touchStarts(this), l_index)), jfm); }
    }
    return 0;
}
GDInstructionState__m_hasTouchEnded_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jnot(jm_isEmpty_0(GDInstructionState__uget_touchEnds(this))), jfm); }
    return 0;
}
GDInstructionState__m_ended_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_tv(jm_contains_1(GDInstructionState__uget_touchEnds(this), Integer__s_valueOf_1(l_id)), jfm); }
    return 0;
}
GDInstructionState__m_touchCoordinate_2 :: proc(this: i64, p_id: i64, p_horizontal: i64) -> i64 {
    l_id: i64 = p_id;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id))) or_break jbody))), jfm) {
            { return 0; }
        }
        l_point: i64 = jr_own(jm_get_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id))); defer jr_ldrop(&l_point);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((jm_getX_0(l_point) if jt(l_horizontal) else jm_getY_0(l_point)), jfm); }
    }
    return 0;
}
GDInstructionState__m_draggingControl_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_containsValue_1(GDInstructionState__uget_controlPointers(this), l_layer), jfm); }
    return 0;
}
GDInstructionState__m_hasViewControl_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_contains_1(GDInstructionState__uget_viewControls(this), l_layer), jfm); }
    return 0;
}
GDInstructionState__m_addViewControl_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_contains_1(GDInstructionState__uget_viewControls(this), l_layer)) or_break jbody))), jfm) {
            jm_add_1(GDInstructionState__uget_viewControls(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_controlInput_4 :: proc(this: i64, p_id: i64, p_point: i64, p_press: i64, p_ended: i64) -> i64 {
    l_id: i64 = p_id;
    l_point: i64 = p_point;
    l_press: i64 = p_press;
    l_ended: i64 = p_ended;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(l_press), jfm) {
            jm_remove_1(GDInstructionState__uget_controlPointers(this), Integer__s_valueOf_1(l_id));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_37 := jr_own(GDInstructionState__uget_viewControls(this)); defer jr_ldrop(&jiterable_37); jr_tpop(jfm);
                jiterator_37 := jr_own(jm_iterator_0(jiterable_37)); defer jr_ldrop(&jiterator_37); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_37), jfm) != 0 {
                    l_control: i64 = jr_own(jm_next_0(jiterator_37)); defer jr_ldrop(&l_control); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_isVisible_0(l_control)) or_break jbody)) && jt(jnot((jx(jm_isDestroyed_0(l_control)) or_break jbody))))) && jt((jx(jm_layerVisible_1(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_control))) or_break jbody))) or_break jbody)))) && jt((jx(jm_contains_2((jx(jgetf_viewControl(l_control)) or_break jbody), ji((jx(jm_getX_0(l_point)) or_break jbody) - (jx(jm_getXP_0(l_control)) or_break jbody)), ji((jx(jm_getY_0(l_point)) or_break jbody) - (jx(jm_getYP_0(l_control)) or_break jbody)))) or_break jbody)))), jfm) {
                    jm_put_2(GDInstructionState__uget_controlPointers(this), Integer__s_valueOf_1(l_id), l_control);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break; }
                }
                }
            }
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_controlPointers(this), Integer__s_valueOf_1(l_id))) or_break jbody)), jfm) {
            l_control: i64 = jr_own(jm_get_1(GDInstructionState__uget_controlPointers(this), Integer__s_valueOf_1(l_id))); defer jr_ldrop(&l_control);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_input_2((jx(jgetf_viewControl(l_control)) or_break jbody), ji((jx(jm_getX_0(l_point)) or_break jbody) - (jx(jm_getXP_0(l_control)) or_break jbody)), l_press);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDInstructionState__uget_sliderValues(this), l_control, (jx(Double__s_valueOf_1(jm_value_0((jx(jgetf_viewControl(l_control)) or_break jbody)))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_ended), jfm) {
                jm_remove_1(GDInstructionState__uget_controlPointers(this), Integer__s_valueOf_1(l_id));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__m_addStrokeSurface_5 :: proc(this: i64, p_layer: i64, p_width: i64, p_height: i64, p_background: i64, p_color: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_background: i64 = p_background;
    l_color: i64 = p_color;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_width <= 0)) || jt(jb(l_height <= 0)))), jfm) {
            { return 0; }
        }
        jsetf_strokeSurface(l_layer, (jx(GDStrokeSurface__new_2(l_width, l_height)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setColor_1((jx(jgetf_strokeSurface(l_layer)) or_break jbody), l_color);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_strokeBackground(this, (ji(0xff000000) | l_background));
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jx(jm_contains_1(GDInstructionState__uget_strokeLayers(this), l_layer)) or_break jbody))), jfm) {
            jm_add_1(GDInstructionState__uget_strokeLayers(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_renderStroke_2 :: proc(this: i64, p_source: i64, p_target: i64) -> i64 {
    l_source: i64 = p_source;
    l_target: i64 = jr_own(p_target); defer jr_ldrop(&l_target);
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb((jx(jm_width_0((jx(jgetf_strokeSurface(l_source)) or_break jbody))) or_break jbody) == 0)) || jt(jb(l_source == l_target)))), jfm) {
            { return 0; }
        }
        l_copy: i64 = jr_own(jm_snapshot_0((jx(jgetf_strokeSurface(l_source)) or_break jbody))); defer jr_ldrop(&l_copy);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_strokeSurface(l_target, l_copy);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setX_b_1((jx(jgetf_gdObject(l_target)) or_break jbody), ji(jm_getXP_0(l_source) + (jx(jm_left_0((jx(jgetf_strokeSurface(l_source)) or_break jbody))) or_break jbody)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setY_b_1((jx(jgetf_gdObject(l_target)) or_break jbody), ji(jm_getYP_0(l_source) + (jx(jm_top_0((jx(jgetf_strokeSurface(l_source)) or_break jbody))) or_break jbody)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateSize_2((jx(jgetf_gdObject(l_target)) or_break jbody), (jx(jm_width_0(l_copy)) or_break jbody), (jx(jm_height_0(l_copy)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateSize_0(l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updatePosition_0(l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_strokeLayers(this), l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(GDInstructionState__uget_strokeLayers(this), l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstructionState__m_forgetStroke_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jgetf_strokeSurface(l_layer)) or_break jbody) != (jx(GDStrokeSurface__sget_EMPTY()) or_break jbody))), jfm) {
            jm_remove_1(GDInstructionState__uget_strokeLayers(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_strokePixel_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_color: i64 = GDInstructionState__uget_strokeBackground(this);
        jr_tpop(jfm);
        l_depth: i64 = Integer__sget_MIN_VALUE();
        jr_tpop(jfm);
        if true {
            l_i: i64 = ji(jm_size_0(GDInstructionState__uget_strokeLayers(this)) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_38 := true;
            for {
                if !jfirst_38 {
                    l_i = ji(l_i - 1); jr_tpop(jfm);
                }
                jfirst_38 = false;
                if !jr_tv(jt(jb(l_i >= 0)), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(GDInstructionState__uget_strokeLayers(this), l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)) || jt(jb((jx(jgetf_strokeSurface(l_layer)) or_break jbody) == (jx(GDStrokeSurface__sget_EMPTY()) or_break jbody))))), jfm) {
                jm_removeAt_1(GDInstructionState__uget_strokeLayers(this), l_i);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { continue; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))) || jt(jnot((jx(jm_layerVisible_1(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody))))) || jt(jb((jx(jm_getZP_0(l_layer)) or_break jbody) <= l_depth)))), jfm) {
                { continue; }
            }
            l_sample: i64 = jm_pixel_2((jx(jgetf_strokeSurface(l_layer)) or_break jbody), ji(l_x - (jx(jm_getXP_0(l_layer)) or_break jbody)), ji(l_y - (jx(jm_getYP_0(l_layer)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jiushr(l_sample, 24)) != 0)), jfm) {
                l_color = l_sample;
                jr_tpop(jfm);
                l_depth = jm_getZP_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        { return jr_tv(l_color, jfm); }
    }
    return 0;
}
GDInstructionState__m_channel_3 :: proc(this: i64, p_function: i64, p_x: i64, p_y: i64) -> i64 {
    l_function: i64 = p_function;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstructionState__uget_strokeLayers(this))) or_break jbody))), jfm) {
            l_component: i64 = (24 if jt((jx(jm_endsWith_1(l_function, jr_str("Alpha"))) or_break jbody)) else (16 if jt((jx(jm_endsWith_1(l_function, jr_str("Red"))) or_break jbody)) else (8 if jt(jm_endsWith_1(l_function, jr_str("Green"))) else 0)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(((jiushr(jm_strokePixel_2(this, l_x, l_y), l_component)) & 255), jfm); }
        }
        if jr_tv(jt(GDInstructionState__uget_displayImageUnavailable(this)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jnot(GDInstructionState__uget_sampled(this))) || jt(jb(GDInstructionState__uget_sampledX(this) != l_x)))) || jt(jb(GDInstructionState__uget_sampledY(this) != l_y)))), jfm) {
            l_frame: i64 = 0; defer jr_ldrop(&l_frame);
            jtry_39: {
                l_device: i64 = jr_own(jm_invoke_1((jx(jm_getMethod_1((jx(Class__s_forName_1(jr_str("org.microemu.device.DeviceFactory"))) or_break jtry_39), jr_str("getDevice"))) or_break jtry_39), 0)); defer jr_ldrop(&l_device);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_39; }
                l_display: i64 = jr_own(jm_invoke_1((jx(jm_getMethod_1((jx(Object__m_getClass_0(l_device)) or_break jtry_39), jr_str("getDeviceDisplay"))) or_break jtry_39), l_device)); defer jr_ldrop(&l_display);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_39; }
                jr_lset(&l_frame, (jx(jm_invoke_1((jx(jm_getMethod_1((jx(Object__m_getClass_0(l_display)) or_break jtry_39), jr_str("getDisplayImage"))) or_break jtry_39), l_display)) or_break jtry_39));
                jr_tpop(jfm);
            }
            if jexc != 0 && (jr_catch(jcid_ClassNotFoundException)) {
                l_unavailable: i64 = jr_excTake(); defer jr_ldrop(&l_unavailable); jr_tpop(jfm);
                GDInstructionState__uset_displayImageUnavailable(this, 1);
                jr_tpop(jfm);
                { return 0; }
            }
            else if jexc != 0 && (jr_catch(jcid_NoSuchMethodException)) {
                l_unavailable: i64 = jr_excTake(); defer jr_ldrop(&l_unavailable); jr_tpop(jfm);
                GDInstructionState__uset_displayImageUnavailable(this, 1);
                jr_tpop(jfm);
                { return 0; }
            }
            if jexc != 0 { return 0; }
            l_image: i64 = jr_own(jm_get_1((jx(jm_getField_1((jx(Object__m_getClass_0(l_frame)) or_break jbody), jr_str("image"))) or_break jbody), l_frame)); defer jr_ldrop(&l_image);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_data: i64 = jr_own(jm_invoke_1((jx(jm_getMethod_1((jx(Object__m_getClass_0(l_image)) or_break jbody), jr_str("getImageData"))) or_break jbody), l_image)); defer jr_ldrop(&l_data);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_type: i64 = jr_own(Object__m_getClass_0(l_data)); defer jr_ldrop(&l_type);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x < 0)) || jt(jb(l_y < 0)))) || jt(jb(l_x >= (jx(jm_getInt_1((jx(jm_getField_1(l_type, jr_str("width"))) or_break jbody), l_data)) or_break jbody))))) || jt(jb(l_y >= (jx(jm_getInt_1((jx(jm_getField_1(l_type, jr_str("height"))) or_break jbody), l_data)) or_break jbody))))), jfm) {
                { return 0; }
            }
            l_pixel: i64 = jm_intValue_0(jm_invoke_3((jx(jm_getMethod_3(l_type, jr_str("getPixel"), Integer__sget_TYPE(), Integer__sget_TYPE())) or_break jbody), l_data, Integer__s_valueOf_1(l_x), Integer__s_valueOf_1(l_y)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_palette: i64 = jr_own(jm_get_1((jx(jm_getField_1(l_type, jr_str("palette"))) or_break jbody), l_data)); defer jr_ldrop(&l_palette);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_rgb: i64 = jr_own(jm_invoke_2((jx(jm_getMethod_2((jx(Object__m_getClass_0(l_palette)) or_break jbody), jr_str("getRGB"), Integer__sget_TYPE())) or_break jbody), l_palette, Integer__s_valueOf_1(l_pixel))); defer jr_ldrop(&l_rgb);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_alpha: i64 = jm_intValue_0(jm_invoke_3((jx(jm_getMethod_3(l_type, jr_str("getAlpha"), Integer__sget_TYPE(), Integer__sget_TYPE())) or_break jbody), l_data, Integer__s_valueOf_1(l_x), Integer__s_valueOf_1(l_y)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDInstructionState__uset_sampledColor(this, ((((jishl(l_alpha, 24)) | (jishl((jx(jm_getInt_1((jx(jm_getField_1((jx(Object__m_getClass_0(l_rgb)) or_break jbody), jr_str("red"))) or_break jbody), l_rgb)) or_break jbody), 16))) | (jishl((jx(jm_getInt_1((jx(jm_getField_1((jx(Object__m_getClass_0(l_rgb)) or_break jbody), jr_str("green"))) or_break jbody), l_rgb)) or_break jbody), 8))) | (jx(jm_getInt_1((jx(jm_getField_1((jx(Object__m_getClass_0(l_rgb)) or_break jbody), jr_str("blue"))) or_break jbody), l_rgb)) or_break jbody)));
            jr_tpop(jfm);
            GDInstructionState__uset_sampledX(this, l_x);
            jr_tpop(jfm);
            GDInstructionState__uset_sampledY(this, l_y);
            jr_tpop(jfm);
            GDInstructionState__uset_sampled(this, 1);
            jr_tpop(jfm);
        }
        l_shift: i64 = (24 if jt((jx(jm_endsWith_1(l_function, jr_str("Alpha"))) or_break jbody)) else (16 if jt((jx(jm_endsWith_1(l_function, jr_str("Red"))) or_break jbody)) else (8 if jt(jm_endsWith_1(l_function, jr_str("Green"))) else 0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(((jiushr(GDInstructionState__uget_sampledColor(this), l_shift)) & 255), jfm); }
    }
    return 0;
}
GDInstructionState__m_addFieldPath_4 :: proc(this: i64, p_layer: i64, p_width: i64, p_height: i64, p_minimumLength: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_minimumLength: i64 = p_minimumLength;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDInstructionState__uget_fieldPaths(this), l_layer, (jx(GDFieldPath__new_3(l_width, l_height, l_minimumLength)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_noise2d_3 :: proc(this: i64, p_generator: i64, p_x: i64, p_y: i64) -> i64 {
    l_generator: i64 = p_generator;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        l_frequency: i64 = jm_doubleValue_0(jm_getOrDefault_2(GDInstructionState__uget_noiseFrequencies(this), l_generator, Double__s_valueOf_1(jd(1.0))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_persistence: i64 = jm_doubleValue_0(jm_getOrDefault_2(GDInstructionState__uget_noisePersistence(this), l_generator, Double__s_valueOf_1(jd(0.5))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_lacunarity: i64 = jm_doubleValue_0(jm_getOrDefault_2(GDInstructionState__uget_noiseLacunarity(this), l_generator, Double__s_valueOf_1(jd(2.0))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_octaves: i64 = jm_intValue_0(jm_getOrDefault_2(GDInstructionState__uget_noiseOctaves(this), l_generator, Integer__s_valueOf_1(1)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_amplitude: i64 = jd(1.0);
        l_weights: i64 = jd(0.0);
        l_total: i64 = jd(0.0);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_41 := true;
            for {
                if !jfirst_41 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_41 = false;
                if !jr_tv(jt(jb(l_i < l_octaves)), jfm) { break; }
            l_total = jd(jf(l_total) + jf(jd(jf(l_amplitude) * jf(jm_value_2(GDInstructionState__uget_noise(this), jd(jf(l_x) * jf(l_frequency)), jd(jf(l_y) * jf(l_frequency)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_weights = jd(jf(l_weights) + jf(jr_dabs(l_amplitude)));
            jr_tpop(jfm);
            l_amplitude = jd(jf(l_amplitude) * jf(l_persistence));
            jr_tpop(jfm);
            l_frequency = jd(jf(l_frequency) * jf(l_lacunarity));
            jr_tpop(jfm);
            }
        }
        { return jr_tv((jd(0.0) if jt(jb(jf(l_weights) == jf(jd(0.0)))) else jd(jf(l_total) / jf(l_weights))), jfm); }
    return 0;
}
GDInstructionState__m_setViewRay_6 :: proc(this: i64, p_x: i64, p_y: i64, p_z: i64, p_dx: i64, p_dy: i64, p_dz: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    l_dz: i64 = p_dz;
    jfm := jr_enter();
    jbody: {
        l_length: i64 = Math__s_sqrt_1(jd(jf(jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy))))) + jf(jd(jf(l_dz) * jf(l_dz)))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jnot((jb(jf(l_length) > jf(jd(0.0)))))) || jt(jnot((jx(Double__s_isFinite_1(l_length)) or_break jbody))))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Invalid view direction")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDInstructionState__uset_rayX(this, l_x);
        jr_tpop(jfm);
        GDInstructionState__uset_rayY(this, l_y);
        jr_tpop(jfm);
        GDInstructionState__uset_rayZ(this, l_z);
        jr_tpop(jfm);
        GDInstructionState__uset_rayDX(this, jd(jf(l_dx) / jf(l_length)));
        jr_tpop(jfm);
        GDInstructionState__uset_rayDY(this, jd(jf(l_dy) / jf(l_length)));
        jr_tpop(jfm);
        GDInstructionState__uset_rayDZ(this, jd(jf(l_dz) / jf(l_length)));
        jr_tpop(jfm);
        GDInstructionState__uset_hasViewRay(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDInstructionState__m_listenForOrientation_1 :: proc(this: i64, p_enabled: i64) -> i64 {
    l_enabled: i64 = p_enabled;
    jfm := jr_enter();
        GDInstructionState__uset_orientationListening(this, l_enabled);
        jr_tpop(jfm);
        if jr_tv(jt(jnot(l_enabled)), jfm) {
            GDInstructionState__uset_orientationAvailable(this, 0);
            jr_tpop(jfm);
            GDInstructionState__uset_orientationFromDevice(this, 0);
            jr_tpop(jfm);
            GDInstructionState__uset_alpha(this, jd(0.0));
            jr_tpop(jfm);
            GDInstructionState__uset_beta(this, jd(0.0));
            jr_tpop(jfm);
            GDInstructionState__uset_gamma(this, jd(0.0));
            jr_tpop(jfm);
        }
    return 0;
}
GDInstructionState__m_orientationActive_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jb(jt(GDInstructionState__uget_orientationListening(this)) && jt(GDInstructionState__uget_orientationAvailable(this))), jfm); }
    return 0;
}
GDInstructionState__m_orientationSample_3 :: proc(this: i64, p_heading: i64, p_pitch: i64, p_roll: i64) -> i64 {
    l_heading: i64 = p_heading;
    l_pitch: i64 = p_pitch;
    l_roll: i64 = p_roll;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot(GDInstructionState__uget_orientationListening(this))) || jt(jnot((jx(Double__s_isFinite_1(l_heading)) or_break jbody))))) || jt(jnot((jx(Double__s_isFinite_1(l_pitch)) or_break jbody))))) || jt(jnot((jx(Double__s_isFinite_1(l_roll)) or_break jbody))))), jfm) {
            { return 0; }
        }
        GDInstructionState__uset_orientationFromDevice(this, 1);
        jr_tpop(jfm);
        GDInstructionState__uset_alpha(this, jr_drem((jd(jf((jr_drem(l_heading, jd(360.0)))) + jf(jd(360.0)))), jd(360.0)));
        jr_tpop(jfm);
        GDInstructionState__uset_beta(this, l_pitch);
        jr_tpop(jfm);
        GDInstructionState__uset_gamma(this, l_roll);
        jr_tpop(jfm);
        GDInstructionState__uset_orientationAvailable(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDInstructionState__m_keyboardOrientation_1 :: proc(this: i64, p_elapsed: i64) -> i64 {
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot(GDInstructionState__uget_orientationListening(this))) || jt(GDInstructionState__uget_orientationFromDevice(this)))), jfm) {
            { return 0; }
        }
        l_spin: i64 = ji(((1 if jt((jx(jm_held_1(this, jr_str("E"))) or_break jbody)) else 0)) - ((1 if jt(jm_held_1(this, jr_str("Q"))) else 0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_roll: i64 = ji(((1 if jt((jx(jm_held_1(this, jr_str("Right"))) or_break jbody)) else 0)) - ((1 if jt(jm_held_1(this, jr_str("Left"))) else 0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_pitch: i64 = ji(((1 if jt((jx(jm_held_1(this, jr_str("Down"))) or_break jbody)) else 0)) - ((1 if jt(jm_held_1(this, jr_str("Up"))) else 0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_spin != 0)) || jt(jb(l_roll != 0)))) || jt(jb(l_pitch != 0)))), jfm) {
            GDInstructionState__uset_orientationAvailable(this, 1);
            jr_tpop(jfm);
        }
        GDInstructionState__uset_alpha(this, jr_drem((jd(jf(jd(jf(GDInstructionState__uget_alpha(this)) + jf(jd(360.0)))) + jf(jd(jf(jl2d(jlmul(l_spin, jr_lmin(100, l_elapsed)))) * jf(jd(0.12)))))), jd(360.0)));
        jr_tpop(jfm);
        GDInstructionState__uset_beta(this, jl2d(ji(20 * l_pitch)));
        jr_tpop(jfm);
        GDInstructionState__uset_gamma(this, jl2d(ji(20 * l_roll)));
        jr_tpop(jfm);
    }
    return 0;
}
GDInstructionState__m_orientationAlpha_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDInstructionState__uget_alpha(this), jfm); }
    return 0;
}
GDInstructionState__m_orientationBeta_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDInstructionState__uget_beta(this), jfm); }
    return 0;
}
GDInstructionState__m_orientationGamma_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDInstructionState__uget_gamma(this), jfm); }
    return 0;
}
GDInstructionState__m_objectTimer_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_objectTimers(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_objectTimers(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(HashMap__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_clocks: i64 = jr_own(jm_get_1(GDInstructionState__uget_objectTimers(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))); defer jr_ldrop(&l_clocks);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(l_clocks, l_name)) or_break jbody))), jfm) {
            jm_put_2(l_clocks, l_name, (jx(ObjectTimer__new_1(GDInstructionState__uget_sceneMillis(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(l_clocks, l_name), jfm); }
    }
    return 0;
}
GDInstructionState__m_resetObjectTimer_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        l_clock: i64 = jr_own(jm_objectTimer_2(this, l_layer, l_name)); defer jr_ldrop(&l_clock);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_start(l_clock, GDInstructionState__uget_sceneMillis(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jgetf_pausedAt(l_clock)) or_break jbody) >= 0)), jfm) {
            jsetf_pausedAt(l_clock, (jx(jgetf_start(l_clock)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_pauseObjectTimer_3 :: proc(this: i64, p_layer: i64, p_name: i64, p_paused: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_paused: i64 = p_paused;
    jfm := jr_enter();
    jbody: {
        l_clock: i64 = jr_own(jm_objectTimer_2(this, l_layer, l_name)); defer jr_ldrop(&l_clock);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(l_paused) && jt(jb((jx(jgetf_pausedAt(l_clock)) or_break jbody) < 0)))), jfm) {
            jsetf_pausedAt(l_clock, GDInstructionState__uget_sceneMillis(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jt(jnot(l_paused)) && jt(jb((jx(jgetf_pausedAt(l_clock)) or_break jbody) >= 0)))), jfm) {
            jsetf_start(l_clock, jladd(jgetf_start(l_clock), jlsub(GDInstructionState__uget_sceneMillis(this), (jx(jgetf_pausedAt(l_clock)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_pausedAt(l_clock, (-1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_hasObjectTimer_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jm_containsKey_1(GDInstructionState__uget_objectTimers(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) && jt(jm_containsKey_1((jx(jm_get_1(GDInstructionState__uget_objectTimers(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody), l_name))), jfm); }
    }
    return 0;
}
GDInstructionState__m_objectTimerPaused_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jm_hasObjectTimer_2(this, l_layer, l_name)) && jt(jb(jgetf_pausedAt(jm_get_1((jx(jm_get_1(GDInstructionState__uget_objectTimers(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody), l_name)) >= 0))), jfm); }
    }
    return 0;
}
GDInstructionState__m_objectTimerReached_3 :: proc(this: i64, p_layer: i64, p_name: i64, p_seconds: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_hasObjectTimer_2(this, l_layer, l_name)) or_break jbody))), jfm) {
            jm_resetObjectTimer_2(this, l_layer, l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        { return jr_tv(jb(jf(jm_objectSeconds_2(this, l_layer, l_name)) >= jf(l_seconds)), jfm); }
    }
    return 0;
}
GDInstructionState__m_readObjectTimer_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        { return jr_tv((jm_objectSeconds_2(this, l_layer, l_name) if jt((jx(jm_hasObjectTimer_2(this, l_layer, l_name)) or_break jbody)) else jd(0.0)), jfm); }
    }
    return 0;
}
GDInstructionState__m_removeObjectTimer_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_objectTimers(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody)), jfm) {
            jm_remove_1((jx(jm_get_1(GDInstructionState__uget_objectTimers(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody), l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_objectSeconds_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jd(jf(jl2d(jm_elapsed_1((jx(jm_objectTimer_2(this, l_layer, l_name)) or_break jbody), GDInstructionState__uget_sceneMillis(this)))) * jf(jd(0.001))), jfm); }
    }
    return 0;
}
GDInstructionState__m_sceneTime_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDInstructionState__uget_sceneMillis(this), jfm); }
    return 0;
}
GDInstructionState__m_cursorMoving_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        if jr_tv(jt(jb(GDInstructionState__uget_cursorSampleFrame(this) != GDInstructionState__uget_frameIndex(this))), jfm) {
            GDInstructionState__uset_cursorSampleFrame(this, GDInstructionState__uget_frameIndex(this));
            jr_tpop(jfm);
            GDInstructionState__uset_movedCursor(this, jb(jt(jb(GDInstructionState__uget_cursorX(this) != l_x)) || jt(jb(GDInstructionState__uget_cursorY(this) != l_y))));
            jr_tpop(jfm);
            GDInstructionState__uset_cursorX(this, l_x);
            jr_tpop(jfm);
            GDInstructionState__uset_cursorY(this, l_y);
            jr_tpop(jfm);
            if jr_tv(jt(GDInstructionState__uget_movedCursor(this)), jfm) {
                GDInstructionState__uset_lastCursorMotion(this, GDInstructionState__uget_sceneMillis(this));
                jr_tpop(jfm);
            }
        }
        { return jr_tv(GDInstructionState__uget_movedCursor(this), jfm); }
    return 0;
}
GDInstructionState__m_cursorStill_3 :: proc(this: i64, p_x: i64, p_y: i64, p_seconds: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
        { return jr_tv(jb(jt(jnot(jm_cursorMoving_2(this, l_x, l_y))) && jt(jb(jf(jl2d(jlsub(GDInstructionState__uget_sceneMillis(this), GDInstructionState__uget_lastCursorMotion(this)))) >= jf(jd(jf(l_seconds) * jf(jd(1000.0))))))), jfm); }
    return 0;
}
GDInstructionState__m_afterSeconds_2 :: proc(this: i64, p_seconds: i64, p_action: i64) -> i64 {
    l_seconds: i64 = p_seconds;
    l_action: i64 = p_action;
    jfm := jr_enter();
    jbody: {
        jm_add_1(GDInstructionState__uget_deferred(this), (jx(DeferredCall__new_2(jladd(GDInstructionState__uget_sceneMillis(this), jr_lmax(0, Math__s_round_1(jd(jf(l_seconds) * jf(jd(1000.0)))))), l_action)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_afterSeconds_b_2 :: proc(this: i64, p_seconds: i64, p_action: i64) -> i64 {
    l_seconds: i64 = p_seconds;
    l_action: i64 = p_action;
    jfm := jr_enter();
    jbody: {
        jm_afterSeconds_2(this, l_seconds, (jx(GDInstructionState_1__new_2(this, l_action)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_resumeDueCalls_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_ready: i64 = 0; defer jr_ldrop(&l_ready);
        if true {
            if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionState__uget_deferred(this))) or_break jbody)), jfm) {
                { return 0; }
            }
            jr_lset(&l_ready, ArrayList__new_0());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_44 := true;
                for {
                    jfirst_44 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDInstructionState__uget_deferred(this))) or_break jbody))), jfm) { break; }
                if jr_tv(jt(jb((jx(jgetf_due(jm_get_1(GDInstructionState__uget_deferred(this), l_i))) or_break jbody) <= GDInstructionState__uget_sceneMillis(this))), jfm) {
                    jm_add_1(l_ready, (jx(jm_removeAt_1(GDInstructionState__uget_deferred(this), l_i)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    l_i = ji(l_i + 1);
                }
                }
            }
        }
        if true {
            jiterable_45 := jr_own(l_ready); defer jr_ldrop(&jiterable_45); jr_tpop(jfm);
            jiterator_45 := jr_own(jm_iterator_0(jiterable_45)); defer jr_ldrop(&jiterator_45); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_45), jfm) != 0 {
                l_call: i64 = jr_own(jm_next_0(jiterator_45)); defer jr_ldrop(&l_call); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_run_0((jx(jgetf_action(l_call)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_removeTimer_1 :: proc(this: i64, p_timer: i64) -> i64 {
    l_timer: i64 = p_timer;
    jfm := jr_enter();
        jm_remove_1(GDInstructionState__uget_timerStarts(this), l_timer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_pausedTimers(this), l_timer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_timerPaused_1 :: proc(this: i64, p_timer: i64) -> i64 {
    l_timer: i64 = p_timer;
    jfm := jr_enter();
        { return jr_tv(jm_containsKey_1(GDInstructionState__uget_pausedTimers(this), l_timer), jfm); }
    return 0;
}
GDInstructionState__m_pauseTimer_2 :: proc(this: i64, p_timer: i64, p_paused: i64) -> i64 {
    l_timer: i64 = p_timer;
    l_paused: i64 = p_paused;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(l_paused), jfm) {
            jm_putIfAbsent_2(GDInstructionState__uget_pausedTimers(this), l_timer, Long__s_valueOf_1(GDInstructionState__uget_sceneMillis(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_pausedTimers(this), l_timer)) or_break jbody)), jfm) {
            l_duration: i64 = jlsub(GDInstructionState__uget_sceneMillis(this), jm_longValue_0(jm_remove_1(GDInstructionState__uget_pausedTimers(this), l_timer)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDInstructionState__uget_timerStarts(this), l_timer, Long__s_valueOf_1(jladd((jx(jm_longValue_0(jm_getOrDefault_2(GDInstructionState__uget_timerStarts(this), l_timer, Long__s_valueOf_1(0)))) or_break jbody), l_duration)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_resetTimer_1 :: proc(this: i64, p_timer: i64) -> i64 {
    l_timer: i64 = p_timer;
    jfm := jr_enter();
        jm_remove_1(GDInstructionState__uget_pausedTimers(this), l_timer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_timerStarts(this), l_timer, Long__s_valueOf_1(GDInstructionState__uget_sceneMillis(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_repeatEvery_2 :: proc(this: i64, p_timer: i64, p_interval: i64) -> i64 {
    l_timer: i64 = p_timer;
    l_interval: i64 = p_interval;
    jfm := jr_enter();
    jbody: {
        jm_putIfAbsent_2(GDInstructionState__uget_timerStarts(this), l_timer, Long__s_valueOf_1(GDInstructionState__uget_sceneMillis(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf((jx(jm_timerSeconds_1(this, l_timer)) or_break jbody)) < jf(l_interval))), jfm) {
            { return 0; }
        }
        jm_resetTimer_1(this, l_timer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstructionState__m_timerSeconds_1 :: proc(this: i64, p_timer: i64) -> i64 {
    l_timer: i64 = p_timer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jd(jf(jl2d((jlsub((jx(jm_longValue_0(jm_getOrDefault_2(GDInstructionState__uget_pausedTimers(this), l_timer, Long__s_valueOf_1(GDInstructionState__uget_sceneMillis(this))))) or_break jbody), jm_longValue_0(jm_getOrDefault_2(GDInstructionState__uget_timerStarts(this), l_timer, Long__s_valueOf_1(0))))))) * jf(jd(0.001))), jfm); }
    }
    return 0;
}
GDInstructionState__m_recordFrame_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(GDInstructionState__uget_frameTimes(this))) or_break jbody))) && jt(jb(l_now < (jx(jm_longValue_0(jm_getLast_0(GDInstructionState__uget_frameTimes(this)))) or_break jbody))))), jfm) {
            jm_clear_0(GDInstructionState__uget_frameTimes(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_duration: i64 = (0 if jt((jx(jm_isEmpty_0(GDInstructionState__uget_frameTimes(this))) or_break jbody)) else jlsub(l_now, jm_longValue_0(jm_getFirst_0(GDInstructionState__uget_frameTimes(this)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_duration > 0)), jfm) {
            GDInstructionState__uset_framesPerSecond(this, jd(jf(jd(jf((jx(jl2d(jm_size_0(GDInstructionState__uget_frameTimes(this)))) or_break jbody)) * jf(jd(1000.0)))) / jf(jl2d(l_duration))));
            jr_tpop(jfm);
        }
        for jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(GDInstructionState__uget_frameTimes(this))) or_break jbody))) && jt(jb((jx(jm_longValue_0(jm_getFirst_0(GDInstructionState__uget_frameTimes(this)))) or_break jbody) < jlsub(l_now, 1000))))), jfm) {
            jm_removeFirst_0(GDInstructionState__uget_frameTimes(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_addLast_1(GDInstructionState__uget_frameTimes(this), Long__s_valueOf_1(l_now));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_frameRate_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDInstructionState__uget_framesPerSecond(this), jfm); }
    return 0;
}
GDInstructionState__m_showFrameRate_3 :: proc(this: i64, p_labels: i64, p_prefix: i64, p_decimals: i64) -> i64 {
    l_labels: i64 = p_labels;
    l_prefix: i64 = p_prefix;
    l_decimals: i64 = p_decimals;
    jfm := jr_enter();
    jbody: {
        l_factor: i64 = Math__s_pow_2(jd(10.0), jl2d(jr_lmax(0, l_decimals)));
        jr_tpop(jfm);
        l_rounded: i64 = jd(jf(jl2d(Math__s_round_1(jd(jf(GDInstructionState__uget_framesPerSecond(this)) * jf(l_factor))))) / jf(l_factor));
        jr_tpop(jfm);
        l_value: i64 = jr_own((jr_strOfLong(jr_d2l(l_rounded)) if jt(jb(l_decimals <= 0)) else jr_strOfDouble(l_rounded))); defer jr_ldrop(&l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_decimals > 0)) && jt(jb((jx(String__m_indexOfChar_1(l_value, 46)) or_break jbody) >= 0)))), jfm) {
            for jr_tv(jt(jb(ji(ji((jx(jm_length_0(l_value)) or_break jbody) - (jx(String__m_indexOfChar_1(l_value, 46)) or_break jbody)) - 1) < l_decimals)), jfm) {
                jr_lset(&l_value, jr_concat(l_value, jr_str("0")));
                jr_tpop(jfm);
            }
        }
        l_text: i64 = jr_own(jr_concat(l_prefix, l_value)); defer jr_ldrop(&l_text);
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_48 := true;
            for {
                if !jfirst_48 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_48 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_labels)) or_break jbody))), jfm) { break; }
            l_label: i64 = jr_own(jm_get_1(l_labels, l_i)); defer jr_ldrop(&l_label);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_equals_1(l_text, (jx(jm_Text_0(l_label)) or_break jbody))) or_break jbody))), jfm) {
                jm_setText_b_1(l_label, l_text);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDInstructionState__m_frameIndex_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDInstructionState__uget_frameIndex(this), jfm); }
    return 0;
}
GDInstructionState__m_beginFrame_1 :: proc(this: i64, p_elapsed: i64) -> i64 {
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
        { return jr_tv(jm_beginFrame_2(this, l_elapsed, 0), jfm); }
    return 0;
}
GDInstructionState__m_beginFrame_2 :: proc(this: i64, p_elapsed: i64, p_minimumFPS: i64) -> i64 {
    l_elapsed: i64 = p_elapsed;
    l_minimumFPS: i64 = p_minimumFPS;
    jfm := jr_enter();
    jbody: {
        GDInstructionState__uset_frameIndex(this, jladd(GDInstructionState__uget_frameIndex(this), 1));
        jr_tpop(jfm);
        GDInstructionState__uset_dialogueDelta(this, jd(jf(jl2d(jr_lmax(0, jr_lmin(l_elapsed, 100)))) / jf(jd(1000.0))));
        jr_tpop(jfm);
        if true {
            jiterable_49 := jr_own(GDInstructionState__uget_viewControls(this)); defer jr_ldrop(&jiterable_49); jr_tpop(jfm);
            jiterator_49 := jr_own(jm_iterator_0(jiterable_49)); defer jr_ldrop(&jiterator_49); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_49), jfm) != 0 {
                l_control: i64 = jr_own(jm_next_0(jiterator_49)); defer jr_ldrop(&l_control); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_beginFrame_0((jx(jgetf_viewControl(l_control)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        GDInstructionState__uset_sampled(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_layerDeltas(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bounded: i64 = (jr_dmin(jl2d(l_elapsed), jd(jf(jd(1000.0)) / jf(jl2d(l_minimumFPS)))) if jt(jb(l_minimumFPS > 0)) else jl2d(l_elapsed));
        jr_tpop(jfm);
        l_scaled: i64 = jd(jf(jd(jf(l_bounded) * jf(GDInstructionState__uget_timeScale(this)))) + jf(GDInstructionState__uget_sceneRemainder(this)));
        jr_tpop(jfm);
        l_delta: i64 = jr_d2l(l_scaled);
        GDInstructionState__uset_sceneRemainder(this, jd(jf(l_scaled) - jf(jl2d(l_delta))));
        jr_tpop(jfm);
        GDInstructionState__uset_sceneMillis(this, jladd(GDInstructionState__uget_sceneMillis(this), l_delta));
        jr_tpop(jfm);
        jm_advance_1(GDInstructionState__uget_vibration(this), l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_update_2(GDInstructionState__sget_orientationSource(), this, GDInstructionState__uget_orientationListening(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_keyboardOrientation_1(this, l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(l_delta, jfm); }
    }
    return 0;
}
GDInstructionState__m_layerDelta_2 :: proc(this: i64, p_layer: i64, p_elapsed: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_layerTimeScale(this), l_layer)) or_break jbody))), jfm) {
            { return jr_tv(l_elapsed, jfm); }
        }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_layerDeltas(this), l_layer)) or_break jbody))), jfm) {
            l_scaled: i64 = jd(jf(jd(jf(jl2d(l_elapsed)) * jf((jx(jm_doubleValue_0(jm_get_1(GDInstructionState__uget_layerTimeScale(this), l_layer))) or_break jbody)))) + jf(jm_doubleValue_0(jm_getOrDefault_2(GDInstructionState__uget_layerRemainders(this), l_layer, Double__s_valueOf_1(jd(0.0))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_delta: i64 = jr_d2l(l_scaled);
            jm_put_2(GDInstructionState__uget_layerRemainders(this), l_layer, Double__s_valueOf_1(jd(jf(l_scaled) - jf(jl2d(l_delta)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDInstructionState__uget_layerDeltas(this), l_layer, Long__s_valueOf_1(l_delta));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_tv(jm_longValue_0(jm_get_1(GDInstructionState__uget_layerDeltas(this), l_layer)), jfm); }
    }
    return 0;
}
GDInstructionState__m_open_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_watchButtons_0((jx(GDPointer__s_getInstance_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_sceneStarted(this, jnot(GDInstructionState__uget_opened(this)));
        jr_tpop(jfm);
        GDInstructionState__uset_resumed(this, GDInstructionState__uget_opened(this));
        jr_tpop(jfm);
        GDInstructionState__uset_opened(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDInstructionState__m_flash_4 :: proc(this: i64, p_layer: i64, p_behavior: i64, p_kind: i64, p_period: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    l_kind: i64 = p_kind;
    l_period: i64 = p_period;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_flashes(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_flashes(this), l_layer, (jx(HashMap__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_group: i64 = jr_own(jm_get_1(GDInstructionState__uget_flashes(this), l_layer)); defer jr_ldrop(&l_group);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(l_group, l_behavior)) or_break jbody))), jfm) {
            jm_put_2(l_group, l_behavior, (jx(GDFlash__new_2(l_kind, l_period)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(l_group, l_behavior), jfm); }
    }
    return 0;
}
GDInstructionState__m_updateFlash_5 :: proc(this: i64, p_layer: i64, p_behavior: i64, p_kind: i64, p_period: i64, p_delta: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    l_kind: i64 = p_kind;
    l_period: i64 = p_period;
    l_delta: i64 = p_delta;
    jfm := jr_enter();
    jbody: {
        jm_step_3((jx(jm_flash_4(this, l_layer, l_behavior, l_kind, l_period)) or_break jbody), l_layer, this, l_delta);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_childKeys_2 :: proc(this: i64, p_scene: i64, p_path: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_path: i64 = p_path;
    jfm := jr_enter();
        { return jr_ret(jm_childKeys_2(GDInstructionState__uget_variables(this), l_scene, l_path), jfm); }
    return 0;
}
GDInstructionState__m_bindNestedChild_5 :: proc(this: i64, p_scene: i64, p_path: i64, p_key: i64, p_keyVariable: i64, p_valueVariable: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_path: i64 = p_path;
    l_key: i64 = p_key;
    l_keyVariable: i64 = p_keyVariable;
    l_valueVariable: i64 = p_valueVariable;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_bindChild_5(this, l_scene, (jx(jm_get_2(GDInstructionState__uget_variables(this), l_scene, l_path)) or_break jbody), l_key, l_keyVariable, l_valueVariable), jfm); }
    }
    return 0;
}
GDInstructionState__m_structureKeys_2 :: proc(this: i64, p_structure: i64, p_declared: i64) -> i64 {
    l_structure: i64 = p_structure;
    l_declared: i64 = p_declared;
    jfm := jr_enter();
        { return jr_ret(jm_structureKeys_2(GDInstructionState__uget_variables(this), l_structure, l_declared), jfm); }
    return 0;
}
GDInstructionState__m_childCount_2 :: proc(this: i64, p_scene: i64, p_name: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_name: i64 = p_name;
    jfm := jr_enter();
        { return jr_tv(jm_count_2(GDInstructionState__uget_variables(this), l_scene, l_name), jfm); }
    return 0;
}
GDInstructionState__m_bindArrayChild_5 :: proc(this: i64, p_scene: i64, p_name: i64, p_index: i64, p_keyVariable: i64, p_valueVariable: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_name: i64 = p_name;
    l_index: i64 = p_index;
    l_keyVariable: i64 = p_keyVariable;
    l_valueVariable: i64 = p_valueVariable;
    jfm := jr_enter();
    jbody: {
        l_children: i64 = jr_own(jm_get_2(GDInstructionState__uget_variables(this), l_scene, l_name)); defer jr_ldrop(&l_children);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_key: i64 = jr_own(jr_strOfLong(l_index)); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_has_2(GDInstructionState__uget_variables(this), l_children, l_key)) or_break jbody))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_keyVariable)) or_break jbody))), jfm) {
            jm_set_3(GDInstructionState__uget_variables(this), l_scene, l_keyVariable, Integer__s_valueOf_1(l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_valueVariable)) or_break jbody))), jfm) {
            jm_set_3(GDInstructionState__uget_variables(this), l_scene, l_valueVariable, (jx(jm_get_2(GDInstructionState__uget_variables(this), l_children, l_key)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return 1; }
    }
    return 0;
}
GDInstructionState__m_bindChild_5 :: proc(this: i64, p_scene: i64, p_structure: i64, p_key: i64, p_keyVariable: i64, p_valueVariable: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_structure: i64 = p_structure;
    l_key: i64 = p_key;
    l_keyVariable: i64 = p_keyVariable;
    l_valueVariable: i64 = p_valueVariable;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_has_2(GDInstructionState__uget_variables(this), l_structure, l_key)) or_break jbody))), jfm) {
            { return 0; }
        }
        jm_set_3(GDInstructionState__uget_variables(this), l_scene, l_keyVariable, l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstructionState__uget_variables(this), l_scene, l_valueVariable, (jx(jm_get_2(GDInstructionState__uget_variables(this), l_structure, l_key)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstructionState__m_hasPhysics_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jnot(jm_isEmpty_0(GDInstructionState__uget_worlds(this))), jfm); }
    return 0;
}
GDInstructionState__m_jointConnector_1 :: proc(this: i64, p_marker: i64) -> i64 {
    l_marker: i64 = p_marker;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_jointConnectors(this), l_marker)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_jointConnectors(this), l_marker, (jx(GDJointConnector__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDInstructionState__uget_jointConnectors(this), l_marker), jfm); }
    }
    return 0;
}
GDInstructionState__m_placeExternalLayout_5 :: proc(this: i64, p_scene: i64, p_game: i64, p_layout: i64, p_x: i64, p_y: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_layout: i64 = p_layout;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        l_priorX: i64 = GDInstructionState__uget_externalX(this);
        jr_tpop(jfm);
        l_priorY: i64 = GDInstructionState__uget_externalY(this);
        jr_tpop(jfm);
        jfin_50: {
        jtry_50: {
            GDInstructionState__uset_externalX(this, ji(Math__s_round_1((jx(jm_readDecimal_3(this, l_scene, l_game, l_x)) or_break jtry_50))));
            jr_tpop(jfm);
            GDInstructionState__uset_externalY(this, ji(Math__s_round_1((jx(jm_readDecimal_3(this, l_scene, l_game, l_y)) or_break jtry_50))));
            jr_tpop(jfm);
            jm_process_0(l_layout);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_50; }
        }
        }
        if true {
            jsave_50 := jr_excTake(); defer jr_ldrop(&jsave_50); jr_tpop(jfm);
            GDInstructionState__uset_externalX(this, l_priorX);
            jr_tpop(jfm);
            GDInstructionState__uset_externalY(this, l_priorY);
            jr_tpop(jfm);
            if jexc == 0 { jexc = jsave_50; jsave_50 = 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_offsetExternalObject_1 :: proc(this: i64, p_anyType: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    jfm := jr_enter();
    jbody: {
        jm_setX_b_1(l_anyType, ji((jx(jm_X_0(l_anyType)) or_break jbody) + GDInstructionState__uget_externalX(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setY_b_1(l_anyType, ji((jx(jm_Y_0(l_anyType)) or_break jbody) + GDInstructionState__uget_externalY(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_physics_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionState__uget_worlds(this))) or_break jbody)), jfm) {
            jm_add_1(GDInstructionState__uget_worlds(this), (jx(GDPhysicsWorld__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDInstructionState__uget_worlds(this), 0), jfm); }
    }
    return 0;
}
GDInstructionState__m_physicsCoordinate_3 :: proc(this: i64, p_layer: i64, p_point: i64, p_horizontal: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_point: i64 = p_point;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        l_pixel: i64 = (jm_getX_0(l_point) if jt(l_horizontal) else jm_getY_0(l_point));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_origin: i64 = (jgetf_viewOriginX(l_layer) if jt(l_horizontal) else jgetf_viewOriginY(l_layer));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf((jx(jgetf_viewZoom(l_layer)) or_break jbody)) == jf(jd(1.0)))), jfm) {
            { return jr_tv(jl2d(ji(l_origin + l_pixel)), jfm); }
        }
        l_util: i64 = jr_own(GDUtil__s_getInstance_0()); defer jr_ldrop(&l_util);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_center: i64 = jd(jf(jl2d(((jm_SceneWindowWidth_0(l_util) if jt(l_horizontal) else jm_SceneWindowHeight_0(l_util))))) * jf(jd(0.5)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jd(jf(jd(jf(jl2d(l_origin)) + jf(l_center))) + jf(jd(jf((jd(jf(jl2d(l_pixel)) - jf(l_center)))) / jf(jgetf_viewZoom(l_layer))))), jfm); }
    }
    return 0;
}
GDInstructionState__m_physicsPress_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_52 := jr_own(GDInstructionState__uget_touchStarts(this)); defer jr_ldrop(&jiterable_52); jr_tpop(jfm);
            jiterator_52 := jr_own(jm_iterator_0(jiterable_52)); defer jr_ldrop(&jiterator_52); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_52), jfm) != 0 {
                l_id: i64 = jr_own(jm_next_0(jiterator_52)); defer jr_ldrop(&l_id); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), l_id)) or_break jbody))), jfm) {
                { continue; }
            }
            l_start: i64 = jr_own(jm_get_1(GDInstructionState__uget_pressedPoints(this), l_id)); defer jr_ldrop(&l_start);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_x: i64 = ji(Math__s_round_1(jm_physicsCoordinate_3(this, l_layer, l_start, 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = ji(Math__s_round_1(jm_physicsCoordinate_3(this, l_layer, l_start, 0)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_inside_3(this, l_layer, l_x, l_y)) or_break jbody)), jfm) {
                { return jr_tv(jm_intValue_0(l_id), jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(GDInstructionState__sget_NO_PHYSICS_POINTER(), jfm); }
    }
    return 0;
}
GDInstructionState__m_physicsHeld_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_tv(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id)), jfm); }
    return 0;
}
GDInstructionState__m_physicsPointer_4 :: proc(this: i64, p_layer: i64, p_id: i64, p_start: i64, p_horizontal: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_id: i64 = p_id;
    l_start: i64 = p_start;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_physicsCoordinate_3(this, l_layer, ((jx(jm_get_1(GDInstructionState__uget_pressedPoints(this), Integer__s_valueOf_1(l_id))) or_break jbody) if jt(l_start) else (jx(jm_get_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_id))) or_break jbody)), l_horizontal), jfm); }
    }
    return 0;
}
GDInstructionState__m_pointerReleased_1 :: proc(this: i64, p_button: i64) -> i64 {
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        l_code: i64 = (3 if jt((jx(jm_equalsIgnoreCase_1(jr_str("Right"), l_button)) or_break jbody)) else (2 if jt(jm_equalsIgnoreCase_1(jr_str("Middle"), l_button)) else 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jm_hasTouchEnded_0(this)) && jt(jb(GDInstructionState__uget_pressedButton(this) == l_code))), jfm); }
    }
    return 0;
}
GDInstructionState__s_followAxis_4 :: proc(p_current: i64, p_desired: i64, p_rate: i64, p_elapsed: i64) -> i64 {
    if GDInstructionState__sinit != 1 { GDInstructionState__clinit(); if jexc != 0 { return 0; } }
    l_current: i64 = p_current;
    l_desired: i64 = p_desired;
    l_rate: i64 = p_rate;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
        l_speed: i64 = jr_dmax(jd(0.0), jr_dmin(jd(1.0), l_rate));
        jr_tpop(jfm);
        { return jr_tv(jd(jf(l_desired) + jf(jd(jf((jd(jf(l_current) - jf(l_desired)))) * jf(Math__s_pow_2(jd(jf(jd(1.0)) - jf(l_speed)), jd(jf(jl2d(l_elapsed)) * jf(jd(0.001)))))))), jfm); }
    return 0;
}
GDInstructionState__m_worldImage_1 :: proc(this: i64, p_resource: i64) -> i64 {
    l_resource: i64 = p_resource;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_worldImages(this), l_resource)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_worldImages(this), l_resource, jr_arrayOfR([]i64{(jx(GDWorldImage__new_1(l_resource)) or_break jbody)}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDInstructionState__uget_worldImages(this), l_resource), jfm); }
    }
    return 0;
}
GDInstructionState__m_spriteEffect_6 :: proc(this: i64, p_layer: i64, p_resource: i64, p_name: i64, p_type: i64, p_size: i64, p_color: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_resource: i64 = p_resource;
    l_name: i64 = p_name;
    l_type: i64 = p_type;
    l_size: i64 = p_size;
    l_color: i64 = p_color;
    jfm := jr_enter();
    jbody: {
        l_base: i64 = jr_own(jm_worldImage_1(this, l_resource)); defer jr_ldrop(&l_base);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(Boolean__s_parseBoolean_1((jx(jm_getOrDefault_2((jx(jm_effects_1(this, l_layer)) or_break jbody), l_name, jr_str("false"))) or_break jbody))) or_break jbody))), jfm) {
            jsetf_worldImage(l_layer, l_base);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_key: i64 = jr_own(jr_concat(jr_concat(jr_concat(jr_concat(jr_concat(jr_concat(l_resource, jr_str("/")), l_type), jr_str("/")), jr_strOfDouble(l_size)), jr_str("/")), l_color)); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_worldImages(this), l_key)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_worldImages(this), l_key, jr_arrayOfR([]i64{(jx(jm_filter_3((jx(jr_aget(l_base, 0)) or_break jbody), l_type, ji(Math__s_round_1(l_size)), (jx(GDInstruction__s_tintColor_1(l_color)) or_break jbody))) or_break jbody)}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_worldImage(l_layer, (jx(jm_get_1(GDInstructionState__uget_worldImages(this), l_key)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_limitFollow_7 :: proc(this: i64, p_layer: i64, p_left: i64, p_top: i64, p_right: i64, p_bottom: i64, p_width: i64, p_height: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_right: i64 = p_right;
    l_bottom: i64 = p_bottom;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_followLimits(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_followLimits(this), l_layer, jr_newArray(7));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_limits: i64 = jr_own(jm_get_1(GDInstructionState__uget_followLimits(this), l_layer)); defer jr_ldrop(&l_limits);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_limits, 0, l_left);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_limits, 1, l_top);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_limits, 2, l_right);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_limits, 3, l_bottom);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_limits, 4, l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_limits, 5, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_limits, 6, ji(GDInstructionState__uget_frameIndex(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_projectedOrigin_2 :: proc(this: i64, p_layer: i64, p_horizontal: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_followedViews(this), l_layer)) or_break jbody))), jfm) {
            { return 0; }
        }
        { return jr_tv((jm_cameraLeft_1(this, l_layer) if jt(l_horizontal) else jm_cameraTop_1(this, l_layer)), jfm); }
    }
    return 0;
}
GDInstructionState__m_follow_12 :: proc(this: i64, p_layers: i64, p_halfWidth: i64, p_halfHeight: i64, p_elapsed: i64, p_horizontal: i64, p_vertical: i64, p_offsetX: i64, p_offsetY: i64, p_left: i64, p_right: i64, p_up: i64, p_down: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_halfWidth: i64 = p_halfWidth;
    l_halfHeight: i64 = p_halfHeight;
    l_elapsed: i64 = p_elapsed;
    l_horizontal: i64 = p_horizontal;
    l_vertical: i64 = p_vertical;
    l_offsetX: i64 = p_offsetX;
    l_offsetY: i64 = p_offsetY;
    l_left: i64 = p_left;
    l_right: i64 = p_right;
    l_up: i64 = p_up;
    l_down: i64 = p_down;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_size_0(l_layers)) or_break jbody) == 0)), jfm) {
            { return 0; }
        }
        l_target: i64 = jr_own(jm_get_1(l_layers, 0)); defer jr_ldrop(&l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_name: i64 = jr_own(jgetf_gdLayerName(jgetf_gdObject(l_target))); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = (jd(jf(jd(jf(jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_target)) or_break jbody)))) + jf(l_offsetX))) - jf(jl2d(l_halfWidth))) if jt(l_horizontal) else jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = (jd(jf(jd(jf(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_target)) or_break jbody)))) + jf(l_offsetY))) - jf(jl2d(l_halfHeight))) if jt(l_vertical) else jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_followedViews(this), l_name)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_followedViews(this), l_name, jr_arrayOf([]i64{l_x, l_y}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_view: i64 = jr_own(jm_get_1(GDInstructionState__uget_followedViews(this), l_name)); defer jr_ldrop(&l_view);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_view, 0, (jx(GDInstructionState__s_followAxis_4(jr_aget(l_view, 0), l_x, (l_left if jt(jb(jf((jx(jr_aget(l_view, 0)) or_break jbody)) > jf(l_x))) else l_right), l_elapsed)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_view, 1, (jx(GDInstructionState__s_followAxis_4(jr_aget(l_view, 1), l_y, (l_up if jt(jb(jf((jx(jr_aget(l_view, 1)) or_break jbody)) > jf(l_y))) else l_down), l_elapsed)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_followLimits(this), l_name)) or_break jbody)) && jt(jb((jx(jr_aget(jm_get_1(GDInstructionState__uget_followLimits(this), l_name), 6)) or_break jbody) == ji(GDInstructionState__uget_frameIndex(this)))))), jfm) {
            l_limits: i64 = jr_own(jm_get_1(GDInstructionState__uget_followLimits(this), l_name)); defer jr_ldrop(&l_limits);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_view, 0, (jx(jl2d(GDInstruction__s_clamp_4(ji(Math__s_round_1(jr_aget(l_view, 0))), jr_aget(l_limits, 0), jr_aget(l_limits, 2), (jx(jr_aget(l_limits, 4)) or_break jbody)))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_view, 1, (jx(jl2d(GDInstruction__s_clamp_4(ji(Math__s_round_1(jr_aget(l_view, 1))), jr_aget(l_limits, 1), jr_aget(l_limits, 3), (jx(jr_aget(l_limits, 5)) or_break jbody)))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_projectView_3(this, l_name, ji(Math__s_round_1(jr_aget(l_view, 0))), ji(Math__s_round_1((jx(jr_aget(l_view, 1)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_easeView_5 :: proc(this: i64, p_name: i64, p_left: i64, p_top: i64, p_targetZoom: i64, p_ratio: i64) -> i64 {
    l_name: i64 = p_name;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_targetZoom: i64 = p_targetZoom;
    l_ratio: i64 = p_ratio;
    jfm := jr_enter();
    jbody: {
        GDInstructionState__uset_groupCamera(this, 1);
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_followedViews(this), l_name)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_followedViews(this), l_name, jr_arrayOf([]i64{(jx(jl2d(jm_cameraLeft_1(this, l_name))) or_break jbody), (jx(jl2d(jm_cameraTop_1(this, l_name))) or_break jbody)}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_view: i64 = jr_own(jm_get_1(GDInstructionState__uget_followedViews(this), l_name)); defer jr_ldrop(&l_view);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_view, 0, jd(jf(jr_aget(l_view, 0)) + jf(jd(jf((jd(jf(l_left) - jf((jx(jr_aget(l_view, 0)) or_break jbody))))) * jf(l_ratio)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_view, 1, jd(jf(jr_aget(l_view, 1)) + jf(jd(jf((jd(jf(l_top) - jf((jx(jr_aget(l_view, 1)) or_break jbody))))) * jf(l_ratio)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_projectView_3(this, l_name, ji(Math__s_round_1(jr_aget(l_view, 0))), ji(Math__s_round_1((jx(jr_aget(l_view, 1)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_zoom: i64 = jm_cameraZoom_1(this, l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setCameraZoom_2(this, l_name, jd(jf(l_zoom) + jf(jd(jf((jd(jf(l_targetZoom) - jf(l_zoom)))) * jf(l_ratio)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_centerWorldView_3 :: proc(this: i64, p_name: i64, p_x: i64, p_y: i64) -> i64 {
    l_name: i64 = p_name;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_followedViews(this), l_name)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_followedViews(this), l_name, jr_newArray(2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_view: i64 = jr_own(jm_get_1(GDInstructionState__uget_followedViews(this), l_name)); defer jr_ldrop(&l_view);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_view, 0, jl2d(l_x));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_view, 1, jl2d(l_y));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_projectView_3(this, l_name, l_x, l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_projectView_3 :: proc(this: i64, p_name: i64, p_originX: i64, p_originY: i64) -> i64 {
    l_name: i64 = p_name;
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDInstructionState__uget_cameraX(this), l_name, Integer__s_valueOf_1(l_originX));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_cameraY(this), l_name, Integer__s_valueOf_1(l_originY));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_53 := true;
            for {
                if !jfirst_53 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_53 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_getSize_0(GDInstructionState__uget_layerManager(this))) or_break jbody))), jfm) { break; }
            if jr_tv(jt(jb(jisa(jclass((jx(jm_getLayerAt_1(GDInstructionState__uget_layerManager(this), l_index)) or_break jbody)), jcid_GDGameLayer))), jfm) {
                l_item: i64 = jr_own(jm_getLayerAt_1(GDInstructionState__uget_layerManager(this), l_index)); defer jr_ldrop(&l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(l_name, (jx(jgetf_gdLayerName(jgetf_gdObject(l_item))) or_break jbody))) or_break jbody)), jfm) {
                    jsetf_viewOriginX(l_item, l_originX);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_viewOriginY(l_item, l_originY);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_contains_1(GDInstructionState__uget_dungeonLayers(this), l_name)) or_break jbody)), jfm) {
                        jsetf_viewZoom(l_item, (jx(jm_cameraZoom_1(this, l_name)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
            }
            }
        }
    }
    return 0;
}
GDInstructionState__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        GDInstructionState__uset_frameIndex(this, jladd(GDInstructionState__uget_frameIndex(this), 1));
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_touchSticks(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_initialDepthChecked(this, 0);
        jr_tpop(jfm);
        GDInstructionState__uset_initialDepthPending(this, 0);
        jr_tpop(jfm);
        GDInstructionState__uset_selectorStart(this, (-1));
        jr_tpop(jfm);
        jm_reset_0(GDInstructionState__uget_quests(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_orbits(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_sceneFractions(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_attachments(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_oscillations(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_enabled(GDInstructionState__uget_objectSwipe(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_active(GDInstructionState__uget_objectSwipe(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_endFrame(GDInstructionState__uget_objectSwipe(this), (-1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_attracted(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_enabled(GDInstructionState__uget_swipe(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_active(GDInstructionState__uget_swipe(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_endFrame(GDInstructionState__uget_swipe(this), (-1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_start(GDInstructionState__uget_swipe(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_end(GDInstructionState__uget_swipe(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_x(GDInstructionState__uget_swipe(this), (jx(jsetf_lastX(GDInstructionState__uget_swipe(this), 0)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_y(GDInstructionState__uget_swipe(this), (jx(jsetf_lastY(GDInstructionState__uget_swipe(this), 0)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_layer(GDInstructionState__uget_swipe(this), jr_str(""));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_groupCamera(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_followedViews(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_followLimits(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_worldImages(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setSeed_1(GDInstructionState__uget_noise(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_noiseFrequencies(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_noiseOctaves(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_fieldPaths(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_strokeLayers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_noisePersistence(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_noiseLacunarity(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_cameraPitch(this, jd(0.0));
        jr_tpop(jfm);
        GDInstructionState__uset_cameraYaw(this, jd(0.0));
        jr_tpop(jfm);
        GDInstructionState__uset_hasViewRay(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_switches(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_previousSwitches(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_selectedTool(this, jr_str("None"));
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_shadows(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_panelControls(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_joystickPads(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_stickAngles(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_eventForces(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_sliderValues(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_sliderMaximum(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_controlPointers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_viewControls(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_sampled(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_disabledBehaviors(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_lights(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_topDown(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_roomCamera(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_unitSelection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_sliderNumbers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_paths(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_navigation(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_spritePoints(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_reflections(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_releasedGroups(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_stacks(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_dialogs(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_bombCandidates(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_flipNames(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_flashes(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_platforms(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_hedgehog(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_worlds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_generation(this, ji(GDInstructionState__uget_generation(this) + 1));
        jr_tpop(jfm);
        GDInstructionState__uset_opened(this, 0);
        jr_tpop(jfm);
        GDInstructionState__uset_resumed(this, 0);
        jr_tpop(jfm);
        GDInstructionState__uset_touchStarted(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_touchStarts(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_touchEnds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_dropped(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_eventNumbers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_clickStarts(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_clickEnds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_clickedObject(this, jr_str(""));
        jr_tpop(jfm);
        GDInstructionState__uset_timeScale(this, jd(1.0));
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_drags(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_dragOrigins(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_dragReturns(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_cancelledDrags(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_touchPoints(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_relativePointer(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_down(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_heldEvents(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_pressed(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_released(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_releasedControllers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_controllerPresses(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_controllerReleases(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_heldButtons(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_controllerDown(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_sceneStarted(this, 0);
        jr_tpop(jfm);
        if true {
            jiterable_54 := jr_own((jx(jm_keySet_0(GDInstructionState__uget_originalColors(this))) or_break jbody)); defer jr_ldrop(&jiterable_54); jr_tpop(jfm);
            jiterator_54 := jr_own(jm_iterator_0(jiterable_54)); defer jr_ldrop(&jiterator_54); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_54), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_54)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            jsetf_basicColor((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_get_1(GDInstructionState__uget_originalColors(this), l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setBasicColor_1(l_layer, (jx(jgetf_basicColor(jgetf_gdObject(l_layer))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_originalColors(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_effects(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_cameraZooms(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_dungeonLayers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_layersVisible(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_spawners(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_linkMotion(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_cameraAngles(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_cameraX(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_cameraY(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_tweens(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_layerTimeScale(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_layerDeltas(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_layerRemainders(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_sceneRemainder(this, jd(0.0));
        jr_tpop(jfm);
        jm_listenForOrientation_1(this, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_saves(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_flock(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_titleClicks(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_stop_0(GDInstructionState__uget_vibration(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_sceneMillis(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_jointConnectors(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_cursorSampleFrame(this, (-1));
        jr_tpop(jfm);
        GDInstructionState__uset_lastCursorMotion(this, 0);
        jr_tpop(jfm);
        GDInstructionState__uset_cursorX(this, 0);
        jr_tpop(jfm);
        GDInstructionState__uset_cursorY(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_frameTimes(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_framesPerSecond(this, jd(0.0));
        jr_tpop(jfm);
        if true {
            jm_clear_0(GDInstructionState__uget_deferred(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_clear_0(GDInstructionState__uget_timerStarts(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_pausedTimers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_pressedPoints(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_objectTimers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_storage(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_fades(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_responses(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDInstructionState__uget_variables(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_polledLetterMask_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDInstructionState__uget_polledLetters(this), jfm); }
    return 0;
}
GDInstructionState__m_lastPressedKey_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        GDInstructionState__uset_polledLetters(this, ji((jishl(1, 26)) - 1));
        jr_tpop(jfm);
        if jr_tv(jt(jnot(GDInstructionState__uget_keySeen(this))), jfm) {
            { return jr_ret(jr_str(""), jfm); }
        }
        if jr_tv(jt(jb(GDInstructionState__uget_lastPressedCode(this) == Canvas__sget_UP())), jfm) {
            { return jr_ret(jr_str("Up"), jfm); }
        }
        if jr_tv(jt(jb(GDInstructionState__uget_lastPressedCode(this) == Canvas__sget_DOWN())), jfm) {
            { return jr_ret(jr_str("Down"), jfm); }
        }
        if jr_tv(jt(jb(GDInstructionState__uget_lastPressedCode(this) == Canvas__sget_LEFT())), jfm) {
            { return jr_ret(jr_str("Left"), jfm); }
        }
        if jr_tv(jt(jb(GDInstructionState__uget_lastPressedCode(this) == Canvas__sget_RIGHT())), jfm) {
            { return jr_ret(jr_str("Right"), jfm); }
        }
        if jr_tv(jt(jb(GDInstructionState__uget_lastPressedCode(this) == 32)), jfm) {
            { return jr_ret(jr_str("Space"), jfm); }
        }
        if jr_tv(jt(jb((jx(jgetf_abCanvas(ABToGBUtil__s_getInstance_0())) or_break jbody) != 0)), jfm) {
            jtry_55: {
                { return jr_ret((jx(jm_getKeyName_1((jx(jgetf_abCanvas(ABToGBUtil__s_getInstance_0())) or_break jtry_55), GDInstructionState__uget_lastPressedCode(this))) or_break jtry_55), jfm); }
            }
            if jexc != 0 && (jr_catch(jcid_Exception)) {
                l_unmapped: i64 = jr_excTake(); defer jr_ldrop(&l_unmapped); jr_tpop(jfm);
            }
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jr_strOfChar(jr_c16(GDInstructionState__uget_lastPressedCode(this))), jfm); }
    }
    return 0;
}
GDInstructionState__m_gamepadButtonState_6 :: proc(this: i64, p_player: i64, p_controller: i64, p_layout: i64, p_button: i64, p_id: i64, p_held: i64) -> i64 {
    l_player: i64 = p_player;
    l_controller: i64 = p_controller;
    l_layout: i64 = p_layout;
    l_button: i64 = p_button;
    l_id: i64 = p_id;
    l_held: i64 = p_held;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(l_held), jfm) {
            jm_gamepadButton_5(this, l_player, l_controller, l_layout, l_button, l_id);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_controllerDown(this), Integer__s_valueOf_1(l_player))) or_break jbody)) && jt((jx(jm_remove_1((jx(jm_get_1(GDInstructionState__uget_controllerDown(this), Integer__s_valueOf_1(l_player))) or_break jbody), Integer__s_valueOf_1(l_id))) or_break jbody)))), jfm) {
            jm_add_1(GDInstructionState__uget_releasedControllers(this), Integer__s_valueOf_1(l_player));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_remove_1((jx(jm_get_1(GDInstructionState__uget_heldButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody), l_button);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_controllerReleases(this), Integer__s_valueOf_1(l_player))) or_break jbody))), jfm) {
                jm_put_2(GDInstructionState__uget_controllerReleases(this), Integer__s_valueOf_1(l_player), (jx(HashSet__new_0()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_add_1((jx(jm_get_1(GDInstructionState__uget_controllerReleases(this), Integer__s_valueOf_1(l_player))) or_break jbody), l_button);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_gamepadCount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_size_0(GDInstructionState__uget_controllerNames(this)), jfm); }
    return 0;
}
GDInstructionState__m_buttonHeld_2 :: proc(this: i64, p_player: i64, p_button: i64) -> i64 {
    l_player: i64 = p_player;
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_heldButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody)) && jt(((jnot(jm_isEmpty_0((jx(jm_get_1(GDInstructionState__uget_heldButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody))) if jt((jx(jm_isEmpty_0(l_button)) or_break jbody)) else jm_contains_1((jx(jm_get_1(GDInstructionState__uget_heldButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody), l_button))))), jfm); }
    }
    return 0;
}
GDInstructionState__m_buttonReleased_2 :: proc(this: i64, p_player: i64, p_button: i64) -> i64 {
    l_player: i64 = p_player;
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_controllerReleases(this), Integer__s_valueOf_1(l_player))) or_break jbody)) && jt(jm_contains_1((jx(jm_get_1(GDInstructionState__uget_controllerReleases(this), Integer__s_valueOf_1(l_player))) or_break jbody), l_button))), jfm); }
    }
    return 0;
}
GDInstructionState__m_stick_3 :: proc(this: i64, p_player: i64, p_name: i64, p_angle: i64) -> i64 {
    l_player: i64 = p_player;
    l_name: i64 = p_name;
    l_angle: i64 = p_angle;
    jfm := jr_enter();
        l_x: i64 = jm_axisValue_3(this, l_player, l_name, jr_str("Horizontal"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_axisValue_3(this, l_player, l_name, jr_str("Vertical"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((Math__s_toDegrees_1(Math__s_atan2_2(l_y, l_x)) if jt(l_angle) else jr_dmin(jd(1.0), Math__s_sqrt_1(jd(jf(jd(jf(l_x) * jf(l_x))) + jf(jd(jf(l_y) * jf(l_y))))))), jfm); }
    return 0;
}
GDInstructionState__m_anyGamepadButtonReleased_1 :: proc(this: i64, p_player: i64) -> i64 {
    l_player: i64 = p_player;
    jfm := jr_enter();
        { return jr_tv(jm_contains_1(GDInstructionState__uget_releasedControllers(this), Integer__s_valueOf_1(l_player)), jfm); }
    return 0;
}
GDInstructionState__m_gamepadJustPressed_2 :: proc(this: i64, p_player: i64, p_button: i64) -> i64 {
    l_player: i64 = p_player;
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_controllerPresses(this), Integer__s_valueOf_1(l_player))) or_break jbody)) && jt(jm_contains_1((jx(jm_get_1(GDInstructionState__uget_controllerPresses(this), Integer__s_valueOf_1(l_player))) or_break jbody), l_button))), jfm); }
    }
    return 0;
}
GDInstructionState__m_gamepadButton_5 :: proc(this: i64, p_player: i64, p_controller: i64, p_layout: i64, p_button: i64, p_id: i64) -> i64 {
    l_player: i64 = p_player;
    l_controller: i64 = p_controller;
    l_layout: i64 = p_layout;
    l_button: i64 = p_button;
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        jm_gamepadButton_4(this, l_player, l_controller, l_layout, l_button);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_lastButtonIds(this), Integer__s_valueOf_1(l_player), Integer__s_valueOf_1(l_id));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_controllerDown(this), Integer__s_valueOf_1(l_player))) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_controllerDown(this), Integer__s_valueOf_1(l_player), (jx(HashSet__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_add_1((jx(jm_get_1(GDInstructionState__uget_controllerDown(this), Integer__s_valueOf_1(l_player))) or_break jbody), Integer__s_valueOf_1(l_id))) or_break jbody)), jfm) {
            if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_heldButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody))), jfm) {
                jm_put_2(GDInstructionState__uget_heldButtons(this), Integer__s_valueOf_1(l_player), (jx(HashSet__new_0()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_add_1((jx(jm_get_1(GDInstructionState__uget_heldButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody), l_button);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_controllerPresses(this), Integer__s_valueOf_1(l_player))) or_break jbody))), jfm) {
                jm_put_2(GDInstructionState__uget_controllerPresses(this), Integer__s_valueOf_1(l_player), (jx(HashSet__new_0()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_add_1((jx(jm_get_1(GDInstructionState__uget_controllerPresses(this), Integer__s_valueOf_1(l_player))) or_break jbody), l_button);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_lastButtonId_1 :: proc(this: i64, p_player: i64) -> i64 {
    l_player: i64 = p_player;
    jfm := jr_enter();
        { return jr_tv(jm_intValue_0(jm_getOrDefault_2(GDInstructionState__uget_lastButtonIds(this), Integer__s_valueOf_1(l_player), Integer__s_valueOf_1((-1)))), jfm); }
    return 0;
}
GDInstructionState__m_gamepadStick_5 :: proc(this: i64, p_player: i64, p_controller: i64, p_right: i64, p_x: i64, p_y: i64) -> i64 {
    l_player: i64 = p_player;
    l_controller: i64 = p_controller;
    l_right: i64 = p_right;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDInstructionState__uget_controllerNames(this), Integer__s_valueOf_1(l_player), l_controller);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_stickPositions(this), Integer__s_valueOf_1(l_player))) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_stickPositions(this), Integer__s_valueOf_1(l_player), jr_newArray(4));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_axes: i64 = jr_own(jm_get_1(GDInstructionState__uget_stickPositions(this), Integer__s_valueOf_1(l_player))); defer jr_ldrop(&l_axes);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_index: i64 = (2 if jt(l_right) else 0);
        jr_aset(l_axes, l_index, jr_dmax(jd2f(jl2d((-1))), jr_dmin(jd(1.0), l_x)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_axes, ji(l_index + 1), jr_dmax(jd2f(jl2d((-1))), jr_dmin(jd(1.0), l_y)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_axisValue_3 :: proc(this: i64, p_player: i64, p_stick: i64, p_direction: i64) -> i64 {
    l_player: i64 = p_player;
    l_stick: i64 = p_stick;
    l_direction: i64 = p_direction;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_stickPositions(this), Integer__s_valueOf_1(l_player))) or_break jbody))), jfm) {
            { return jd(0.0); }
        }
        l_axes: i64 = jr_own(jm_get_1(GDInstructionState__uget_stickPositions(this), Integer__s_valueOf_1(l_player))); defer jr_ldrop(&l_axes);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_index: i64 = (2 if jt(jm_equalsIgnoreCase_1(jr_str("right"), l_stick)) else 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("horizontal"), l_direction)) or_break jbody)), jfm) {
            { return jr_tv(jr_aget(l_axes, l_index), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("vertical"), l_direction)) or_break jbody)), jfm) {
            { return jr_tv(jr_aget(l_axes, ji(l_index + 1)), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("left"), l_direction)) or_break jbody)), jfm) {
            { return jr_tv(jr_dmax(jd(0.0), jd(-jf(jr_aget(l_axes, l_index)))), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("right"), l_direction)) or_break jbody)), jfm) {
            { return jr_tv(jr_dmax(jd(0.0), jr_aget(l_axes, l_index)), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("up"), l_direction)) or_break jbody)), jfm) {
            { return jr_tv(jr_dmax(jd(0.0), jd(-jf(jr_aget(l_axes, ji(l_index + 1))))), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("down"), l_direction)) or_break jbody)), jfm) {
            { return jr_tv(jr_dmax(jd(0.0), jr_aget(l_axes, ji(l_index + 1))), jfm); }
        }
        { return jd(0.0); }
    }
    return 0;
}
GDInstructionState__m_gamepadButton_4 :: proc(this: i64, p_player: i64, p_controller: i64, p_layout: i64, p_button: i64) -> i64 {
    l_player: i64 = p_player;
    l_controller: i64 = p_controller;
    l_layout: i64 = p_layout;
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDInstructionState__uget_controllerNames(this), Integer__s_valueOf_1(l_player), l_controller);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_controllerButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_controllerButtons(this), Integer__s_valueOf_1(l_player), (jx(HashMap__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_put_2((jx(jm_get_1(GDInstructionState__uget_controllerButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody), l_layout, l_button);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_disconnectGamepad_1 :: proc(this: i64, p_player: i64) -> i64 {
    l_player: i64 = p_player;
    jfm := jr_enter();
        jm_remove_1(GDInstructionState__uget_lastButtonIds(this), Integer__s_valueOf_1(l_player));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_controllerDown(this), Integer__s_valueOf_1(l_player));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_controllerPresses(this), Integer__s_valueOf_1(l_player));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_controllerReleases(this), Integer__s_valueOf_1(l_player));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_heldButtons(this), Integer__s_valueOf_1(l_player));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_releasedControllers(this), Integer__s_valueOf_1(l_player));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_stickPositions(this), Integer__s_valueOf_1(l_player));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_controllerNames(this), Integer__s_valueOf_1(l_player));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDInstructionState__uget_controllerButtons(this), Integer__s_valueOf_1(l_player));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_gamepadType_1 :: proc(this: i64, p_player: i64) -> i64 {
    l_player: i64 = p_player;
    jfm := jr_enter();
        { return jr_ret(jm_getOrDefault_2(GDInstructionState__uget_controllerNames(this), Integer__s_valueOf_1(l_player), jr_str("")), jfm); }
    return 0;
}
GDInstructionState__m_lastGamepadButton_2 :: proc(this: i64, p_player: i64, p_layout: i64) -> i64 {
    l_player: i64 = p_player;
    l_layout: i64 = p_layout;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_controllerButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody))), jfm) {
            { return jr_ret(jr_str(""), jfm); }
        }
        { return jr_ret(jm_getOrDefault_2((jx(jm_get_1(GDInstructionState__uget_controllerButtons(this), Integer__s_valueOf_1(l_player))) or_break jbody), l_layout, jr_str("")), jfm); }
    }
    return 0;
}
GDInstructionState__m_updateTextEntries_1 :: proc(this: i64, p_entries: i64) -> i64 {
    l_entries: i64 = p_entries;
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_57 := true;
            for {
                if !jfirst_57 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_57 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(l_entries)) or_break jbody))), jfm) { break; }
            l_entry: i64 = jr_own(jm_get_1(l_entries, l_index)); defer jr_ldrop(&l_entry);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jgetf_textEntryActive(l_entry)) or_break jbody))), jfm) {
                jsetf_textEntryActive(l_entry, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_textEntryValue(l_entry, jr_str(""));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { continue; }
            }
            if true {
                jiterable_58 := jr_own(GDInstructionState__uget_pressed(this)); defer jr_ldrop(&jiterable_58); jr_tpop(jfm);
                jiterator_58 := jr_own(jm_iterator_0(jiterable_58)); defer jr_ldrop(&jiterator_58); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_58), jfm) != 0 {
                    l_code: i64 = jm_intValue_0(jm_next_0(jiterator_58)); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(l_code == 8)) && jt(jnot((jx(jm_isEmpty_0((jx(jgetf_textEntryValue(l_entry)) or_break jbody))) or_break jbody))))), jfm) {
                    jsetf_textEntryValue(l_entry, (jx(jm_substring_2(jgetf_textEntryValue(l_entry), 0, ji((jx(jm_length_0((jx(jgetf_textEntryValue(l_entry)) or_break jbody))) or_break jbody) - 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jt(jb(l_code >= 32)) && jt(jb(l_code <= 126)))), jfm) {
                    jsetf_textEntryValue(l_entry, jr_concat(jgetf_textEntryValue(l_entry), jr_strOfChar(jr_c16(l_code))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__m_key_2 :: proc(this: i64, p_code: i64, p_held: i64) -> i64 {
    l_code: i64 = p_code;
    l_held: i64 = p_held;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(l_held), jfm) {
            if jr_tv(jt((jx(jm_add_1(GDInstructionState__uget_down(this), Integer__s_valueOf_1(l_code))) or_break jbody)), jfm) {
                jm_add_1(GDInstructionState__uget_pressed(this), Integer__s_valueOf_1(l_code));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                GDInstructionState__uset_lastPressedCode(this, l_code);
                jr_tpop(jfm);
                GDInstructionState__uset_keySeen(this, 1);
                jr_tpop(jfm);
            }
        } else {
            if jr_tv(jt((jx(jm_remove_1(GDInstructionState__uget_down(this), Integer__s_valueOf_1(l_code))) or_break jbody)), jfm) {
                jm_add_1(GDInstructionState__uget_released(this), Integer__s_valueOf_1(l_code));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__m_justPressed_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
        { return jr_tv(jm_hasKey_2(this, GDInstructionState__uget_pressed(this), l_name), jfm); }
    return 0;
}
GDInstructionState__m_held_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
        { return jr_tv(jm_hasKey_2(this, GDInstructionState__uget_down(this), l_name), jfm); }
    return 0;
}
GDInstructionState__m_anyKeyPressed_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jnot(jm_isEmpty_0(GDInstructionState__uget_down(this))), jfm); }
    return 0;
}
GDInstructionState__m_anyKeyReleased_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jnot(jm_isEmpty_0(GDInstructionState__uget_released(this))), jfm); }
    return 0;
}
GDInstructionState__m_justReleased_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
        { return jr_tv(jm_hasKey_2(this, GDInstructionState__uget_released(this), l_name), jfm); }
    return 0;
}
GDInstructionState__m_pollsPhysicalKey_1 :: proc(this: i64, p_code: i64) -> i64 {
    l_code: i64 = p_code;
    jfm := jr_enter();
        { return jr_tv(jb(jt((jb(jt(jb(l_code == 32)) && jt(GDInstructionState__uget_pollsSpace(this))))) || jt((jb(jt(jb(l_code == 17)) && jt(GDInstructionState__uget_pollsControl(this)))))), jfm); }
    return 0;
}
GDInstructionState__m_hasKey_2 :: proc(this: i64, p_keys: i64, p_name: i64) -> i64 {
    l_keys: i64 = p_keys;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_length_0(l_name)) or_break jbody) == 1)), jfm) {
            l_letter: i64 = Character__s_toUpperCase_1((jx(jm_charAt_1(l_name, 0)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_letter >= 65)) && jt(jb(l_letter <= 90)))), jfm) {
                GDInstructionState__uset_polledLetters(this, (GDInstructionState__uget_polledLetters(this) | jishl(1, (ji(l_letter - 65)))));
                jr_tpop(jfm);
            }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Add"), l_name)) or_break jbody)), jfm) {
            { return jr_tv(jb(jt((jx(jm_contains_1(l_keys, Integer__s_valueOf_1(107))) or_break jbody)) || jt(jm_contains_1(l_keys, Integer__s_valueOf_1(43)))), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Subtract"), l_name)) or_break jbody)), jfm) {
            { return jr_tv(jb(jt((jx(jm_contains_1(l_keys, Integer__s_valueOf_1(109))) or_break jbody)) || jt(jm_contains_1(l_keys, Integer__s_valueOf_1(45)))), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("LShift"), l_name)) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("RShift"), l_name)) or_break jbody)))), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(16)), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("LControl"), l_name)) or_break jbody)), jfm) {
            GDInstructionState__uset_pollsControl(this, 1);
            jr_tpop(jfm);
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(17)), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("Back"), l_name)) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("Backspace"), l_name)) or_break jbody)))), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(8)), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb((jx(jm_length_0(l_name)) or_break jbody) == 4)) && jt((jx(jm_startsWith_1(l_name, jr_str("Num"))) or_break jbody)))) && jt((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_name, 3)) or_break jbody))) or_break jbody)))), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1((jx(jm_charAt_1(l_name, 3)) or_break jbody))), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb((jx(jm_length_0(l_name)) or_break jbody) == 7)) && jt((jx(jm_startsWith_1(l_name, jr_str("Numpad"))) or_break jbody)))) && jt((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_name, 6)) or_break jbody))) or_break jbody)))), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1((jx(jm_charAt_1(l_name, 6)) or_break jbody))), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Escape"), l_name)) or_break jbody)), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(27)), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Delete"), l_name)) or_break jbody)), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(127)), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Space"), l_name)) or_break jbody)), jfm) {
            GDInstructionState__uset_pollsSpace(this, 1);
            jr_tpop(jfm);
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(32)), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Up"), l_name)) or_break jbody)), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(Canvas__sget_UP())), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Down"), l_name)) or_break jbody)), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(Canvas__sget_DOWN())), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Left"), l_name)) or_break jbody)), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(Canvas__sget_LEFT())), jfm); }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Right"), l_name)) or_break jbody)), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(Canvas__sget_RIGHT())), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("Return"), l_name)) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("NumpadReturn"), l_name)) or_break jbody)))) || jt((jx(jm_equalsIgnoreCase_1(jr_str("Fire"), l_name)) or_break jbody)))), jfm) {
            { return jr_tv(jm_contains_1(l_keys, Integer__s_valueOf_1(Canvas__sget_KEY_NUM0())), jfm); }
        }
        if true {
            jiterable_59 := jr_own(l_keys); defer jr_ldrop(&jiterable_59); jr_tpop(jfm);
            jiterator_59 := jr_own(jm_iterator_0(jiterable_59)); defer jr_ldrop(&jiterator_59); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_59), jfm) != 0 {
                l_code: i64 = jr_own(jm_next_0(jiterator_59)); defer jr_ldrop(&l_code); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt(jb((jx(jm_length_0(l_name)) or_break jbody) == 1)) && jt(jb((jx(Character__s_toLowerCase_1(jr_c16((jx(jm_intValue_0(l_code)) or_break jbody)))) or_break jbody) == (jx(Character__s_toLowerCase_1((jx(jm_charAt_1(l_name, 0)) or_break jbody))) or_break jbody))))), jfm) {
                { return 1; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb((jx(jm_length_0(l_name)) or_break jbody) == 1)) && jt(jb((jx(jm_intValue_0(l_code)) or_break jbody) >= 32)))) && jt(jb((jx(jm_intValue_0(l_code)) or_break jbody) <= 126)))), jfm) {
                { continue; }
            }
            jtry_60: {
                if jr_tv(jt(jb(jt(jb((jx(jgetf_abCanvas(ABToGBUtil__s_getInstance_0())) or_break jtry_60) != 0)) && jt((jx(jm_equalsIgnoreCase_1(l_name, (jx(jm_getKeyName_1(jgetf_abCanvas(ABToGBUtil__s_getInstance_0()), (jx(jm_intValue_0(l_code)) or_break jtry_60))) or_break jtry_60))) or_break jtry_60)))), jfm) {
                    { return 1; }
                }
            }
            if jexc != 0 && (jr_catch(jcid_Exception)) {
                l_unmapped: i64 = jr_excTake(); defer jr_ldrop(&l_unmapped); jr_tpop(jfm);
            }
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_beginLinkedPress_7 :: proc(this: i64, p_scene: i64, p_sourceName: i64, p_targetName: i64, p_pointerId: i64, p_slots: i64, p_sourceSlot: i64, p_targetSlot: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_sourceName: i64 = p_sourceName;
    l_targetName: i64 = p_targetName;
    l_pointerId: i64 = p_pointerId;
    l_slots: i64 = jr_own(p_slots); defer jr_ldrop(&l_slots);
    l_sourceSlot: i64 = p_sourceSlot;
    l_targetSlot: i64 = p_targetSlot;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_pressedPoints(this), Integer__s_valueOf_1(l_pointerId))) or_break jbody))) || jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_pointerId))) or_break jbody))))), jfm) {
            { return 0; }
        }
        l_sources: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_sources);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_3(GDInstructionState__uget_variables(this), l_scene, l_sourceName, l_sources);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targets: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_3(GDInstructionState__uget_variables(this), l_scene, l_targetName, l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = ji(jm_size_0(l_sources) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_62 := true;
            for {
                if !jfirst_62 {
                    l_index = ji(l_index - 1); jr_tpop(jfm);
                }
                jfirst_62 = false;
                if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
            l_source: i64 = jr_own(jm_get_1(l_sources, l_index)); defer jr_ldrop(&l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)) || jt(jnot((jx(jm_isVisible_0(l_source)) or_break jbody))))) || jt(jnot((jx(jgetf_sceneLayerVisible(l_source)) or_break jbody))))) || jt(jnot((jx(jm_inside_2(this, l_source, (jx(jm_get_1(GDInstructionState__uget_pressedPoints(this), Integer__s_valueOf_1(l_pointerId))) or_break jbody))) or_break jbody))))) || jt(jnot((jx(jm_inside_2(this, l_source, (jx(jm_get_1(GDInstructionState__uget_touchPoints(this), Integer__s_valueOf_1(l_pointerId))) or_break jbody))) or_break jbody))))), jfm) {
                { continue; }
            }
            if true {
                jiterable_63 := jr_own(l_targets); defer jr_ldrop(&jiterable_63); jr_tpop(jfm);
                jiterator_63 := jr_own(jm_iterator_0(jiterable_63)); defer jr_ldrop(&jiterator_63); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_63), jfm) != 0 {
                    l_target: i64 = jr_own(jm_next_0(jiterator_63)); defer jr_ldrop(&l_target); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt((jx(jm_isDestroyed_0(l_target)) or_break jbody)) || jt(jnot((jb(jt((jx(jm_contains_1((jx(jgetf_linkedGDGameLayerList(l_source)) or_break jbody), l_target)) or_break jbody)) || jt((jx(jm_contains_1((jx(jgetf_linkedGDGameLayerList(l_target)) or_break jbody), l_source)) or_break jbody)))))))), jfm) {
                    { continue; }
                }
                jm_push_1(GDInstructionState__uget_linkedPresses(this), (jx(LinkedPress__new_4(l_slots, l_sourceSlot, l_targetSlot, GDInstructionState__uget_releasedGroups(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_2(GDInstructionState__uget_releasedGroups(this), l_sourceName, l_source);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_2(GDInstructionState__uget_releasedGroups(this), l_targetName, l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(l_slots, l_sourceSlot, l_source);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(l_slots, l_targetSlot, l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
            }
        }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_endLinkedPress_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_saved: i64 = jr_own(jm_pop_0(GDInstructionState__uget_linkedPresses(this))); defer jr_ldrop(&l_saved);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(jgetf_slots(l_saved), jgetf_sourceSlot(l_saved), (jx(jgetf_previousSource(l_saved)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(jgetf_slots(l_saved), jgetf_targetSlot(l_saved), (jx(jgetf_previousTarget(l_saved)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_releasedGroups(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_putAll_1(GDInstructionState__uget_releasedGroups(this), (jx(jgetf_previousPicks(l_saved)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_pickPressedGroup_4 :: proc(this: i64, p_scene: i64, p_game: i64, p_group: i64, p_button: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_group: i64 = p_group;
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_pointerDown_1(this, l_button)) or_break jbody))), jfm) {
            { return 0; }
        }
        if true {
            jiterable_64 := jr_own((jx(jm_values_0(GDInstructionState__uget_pressedPoints(this))) or_break jbody)); defer jr_ldrop(&jiterable_64); jr_tpop(jfm);
            jiterator_64 := jr_own(jm_iterator_0(jiterable_64)); defer jr_ldrop(&jiterator_64); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_64), jfm) != 0 {
                l_start: i64 = jr_own(jm_next_0(jiterator_64)); defer jr_ldrop(&l_start); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_pickGroupAt_5(this, l_scene, l_game, l_group, (jx(jm_getX_0(l_start)) or_break jbody), (jx(jm_getY_0(l_start)) or_break jbody))) or_break jbody)), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDInstructionState__m_pickGroupAt_5 :: proc(this: i64, p_scene: i64, p_game: i64, p_group: i64, p_x: i64, p_y: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_group: i64 = p_group;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_objects: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_objects);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_3(GDInstructionState__uget_variables(this), l_scene, l_group, l_objects);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(l_objects)) or_break jbody)), jfm) {
            jm_collect_3(GDInstructionState__uget_variables(this), l_game, l_group, l_objects);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_rectangles: i64 = jr_own(RectangleCollisionUtil__s_getInstance_0()); defer jr_ldrop(&l_rectangles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = ji(jm_size_0(l_objects) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_65 := true;
            for {
                if !jfirst_65 {
                    l_index = ji(l_index - 1); jr_tpop(jfm);
                }
                jfirst_65 = false;
                if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
            l_anyType: i64 = jr_own(jm_get_1(l_objects, l_index)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_anyType)) or_break jbody))) && jt((jx(jm_layerVisible_1(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_anyType))) or_break jbody))) or_break jbody)))) && jt((jx(jm_isInside_6(l_rectangles, (jx(jm_getXP_0(l_anyType)) or_break jbody), (jx(jm_getYP_0(l_anyType)) or_break jbody), (jx(jm_getX2_0(l_anyType)) or_break jbody), (jx(jm_getY2_0(l_anyType)) or_break jbody), (jx(jm_groupCoordinate_3(this, l_anyType, l_x, 1)) or_break jbody), (jx(jm_groupCoordinate_3(this, l_anyType, l_y, 0)) or_break jbody))) or_break jbody)))) && jt((jb(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_releasedGroups(this), l_group)) or_break jbody))) || jt(jb((jx(jm_getZP_0((jx(jm_get_1(GDInstructionState__uget_releasedGroups(this), l_group)) or_break jbody))) or_break jbody) < (jx(jm_getZP_0(l_anyType)) or_break jbody)))))))), jfm) {
                jm_put_2(GDInstructionState__uget_releasedGroups(this), l_group, l_anyType);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        { return jr_tv(jm_containsKey_1(GDInstructionState__uget_releasedGroups(this), l_group), jfm); }
    }
    return 0;
}
GDInstructionState__m_groupPick_1 :: proc(this: i64, p_group: i64) -> i64 {
    l_group: i64 = p_group;
    jfm := jr_enter();
        { return jr_ret(jm_get_1(GDInstructionState__uget_releasedGroups(this), l_group), jfm); }
    return 0;
}
GDInstructionState__m_endGroupPick_1 :: proc(this: i64, p_group: i64) -> i64 {
    l_group: i64 = p_group;
    jfm := jr_enter();
        jm_remove_1(GDInstructionState__uget_releasedGroups(this), l_group);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_deleteGroupPick_1 :: proc(this: i64, p_group: i64) -> i64 {
    l_group: i64 = p_group;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_releasedGroups(this), l_group)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_picked: i64 = jr_own(jm_get_1(GDInstructionState__uget_releasedGroups(this), l_group)); defer jr_ldrop(&l_picked);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_picked)) or_break jbody))), jfm) {
            jm_setDestroyed_1(l_picked, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return 1; }
    }
    return 0;
}
GDInstructionState__m_pickAt_3 :: proc(this: i64, p_layers: i64, p_x: i64, p_y: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_rectangles: i64 = jr_own(RectangleCollisionUtil__s_getInstance_0()); defer jr_ldrop(&l_rectangles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_selected: i64 = (-1);
        l_top: i64 = Integer__sget_MIN_VALUE();
        jr_tpop(jfm);
        if true {
            l_i: i64 = ji(jm_size_0(l_layers) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_66 := true;
            for {
                if !jfirst_66 {
                    l_i = ji(l_i - 1); jr_tpop(jfm);
                }
                jfirst_66 = false;
                if !jr_tv(jt(jb(l_i >= 0)), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_layerVisible_1(this, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody)) && jt((jb(jt(jb(l_selected < 0)) || jt(jb((jx(jm_getZP_0(l_layer)) or_break jbody) > l_top))))))) && jt(jnot((jx(jm_isDestroyed_0(l_layer)) or_break jbody))))) && jt((jx(jm_isInside_6(l_rectangles, (jx(jm_getXP_0(l_layer)) or_break jbody), (jx(jm_hitTop_0(l_layer)) or_break jbody), (jx(jm_getX2_0(l_layer)) or_break jbody), (jx(jm_hitBottom_0(l_layer)) or_break jbody), (jx(jm_groupCoordinate_3(this, l_layer, l_x, 1)) or_break jbody), (jx(jm_groupCoordinate_3(this, l_layer, l_y, 0)) or_break jbody))) or_break jbody)))), jfm) {
                l_selected = l_i;
                jr_tpop(jfm);
                l_top = jm_getZP_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        { return jr_tv(l_selected, jfm); }
    }
    return 0;
}
GDInstructionState__m_selectedLayers_3 :: proc(this: i64, p_scene: i64, p_name: i64, p_node: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_name: i64 = p_name;
    l_node: i64 = p_node;
    jfm := jr_enter();
    jbody: {
        l_layers: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_3(GDInstructionState__uget_variables(this), l_scene, l_name, l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_restrict_1((jx(jm_picks_1(this, l_node)) or_break jbody), l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_toArray_1(l_layers, jr_newArrayR(0)), jfm); }
    }
    return 0;
}
GDInstructionState__m_picks_1 :: proc(this: i64, p_node: i64) -> i64 {
    l_node: i64 = p_node;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_instancePicks(this), Integer__s_valueOf_1(l_node))) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_instancePicks(this), Integer__s_valueOf_1(l_node), (jx(GDInstanceSelection__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDInstructionState__uget_instancePicks(this), Integer__s_valueOf_1(l_node)), jfm); }
    }
    return 0;
}
GDInstructionState__m_isPicked_2 :: proc(this: i64, p_node: i64, p_layer: i64) -> i64 {
    l_node: i64 = p_node;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_includes_1((jx(jm_picks_1(this, l_node)) or_break jbody), l_layer), jfm); }
    }
    return 0;
}
GDInstructionState__m_pickedLayer_3 :: proc(this: i64, p_scene: i64, p_name: i64, p_node: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_name: i64 = p_name;
    l_node: i64 = p_node;
    jfm := jr_enter();
    jbody: {
        l_candidates: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_candidates);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_3(GDInstructionState__uget_variables(this), l_scene, l_name, l_candidates);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_67 := jr_own(l_candidates); defer jr_ldrop(&jiterable_67); jr_tpop(jfm);
            jiterator_67 := jr_own(jm_iterator_0(jiterable_67)); defer jr_ldrop(&jiterator_67); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_67), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_67)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isPicked_2(this, l_node, l_layer)) or_break jbody)), jfm) {
                { return jr_ret(l_layer, jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        jthrow(IllegalStateException__new_1(jr_concat(jr_str("No selected instance of "), l_name)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_finishFrame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_clear_0(GDInstructionState__uget_cancelledDrags(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_finishFrame_0(GDInstructionState__uget_relativePointer(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_nearestByNode(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_68 := jr_own((jx(jm_values_0(GDInstructionState__uget_instancePicks(this))) or_break jbody)); defer jr_ldrop(&jiterable_68); jr_tpop(jfm);
            jiterator_68 := jr_own(jm_iterator_0(jiterable_68)); defer jr_ldrop(&jiterator_68); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_68), jfm) != 0 {
                l_selection: i64 = jr_own(jm_next_0(jiterator_68)); defer jr_ldrop(&l_selection); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_reset_0(l_selection);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        GDInstructionState__uset_touchStarted(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_touchStarts(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_touchEnds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_dropped(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_eventNumbers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_clickStarts(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_clickEnds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_clickedObject(this, jr_str(""));
        jr_tpop(jfm);
        GDInstructionState__uset_resumed(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDInstructionState__uget_pressed(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_released(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_releasedControllers(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_controllerPresses(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDInstructionState__uget_controllerReleases(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstructionState__uset_sceneStarted(this, 0);
        jr_tpop(jfm);
    }
    return 0;
}
GDInstructionState__m_setLoopIndex_2 :: proc(this: i64, p_key: i64, p_index: i64) -> i64 {
    l_key: i64 = p_key;
    l_index: i64 = p_index;
    jfm := jr_enter();
        jm_put_2(GDInstructionState__uget_eventNumbers(this), l_key, Double__s_valueOf_1(jl2d(l_index)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_eventNumber_1 :: proc(this: i64, p_key: i64) -> i64 {
    l_key: i64 = p_key;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_intValue_0((jx(jm_getOrDefault_2(GDInstructionState__uget_eventNumbers(this), l_key, Double__s_valueOf_1(jd(0.0)))) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstructionState__m_structureNumber_3 :: proc(this: i64, p_array: i64, p_index: i64, p_key: i64) -> i64 {
    l_array: i64 = p_array;
    l_index: i64 = p_index;
    l_key: i64 = p_key;
    jfm := jr_enter();
    jbody: {
        l_path: i64 = jr_own(jr_concat(jr_concat(jr_concat(jr_concat(l_array, jr_str("[")), jr_strOfLong(jm_eventNumber_1(this, l_index))), jr_str("].")), l_key)); defer jr_ldrop(&l_path);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jr_d2i(Double__s_parseDouble_1((jx(jm_getOrDefault_2(GDInstructionState__uget_structureStrings(this), l_path, jr_str("0"))) or_break jbody))), jfm); }
    }
    return 0;
}
GDInstructionState__m_readText_3 :: proc(this: i64, p_scene: i64, p_game: i64, p_expression: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_expression: i64 = p_expression;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(jm_text_1((jx(GDInstructionOperands__new_2(l_scene, l_game)) or_break jbody), l_expression), jfm); }
    }
    return 0;
}
GDInstructionState__m_readColor_3 :: proc(this: i64, p_scene: i64, p_game: i64, p_expression: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_expression: i64 = p_expression;
    jfm := jr_enter();
    jbody: {
        { return jr_tv((ji(0xff000000) | GDRichText__s_rgb_1((jx(jm_readText_3(this, l_scene, l_game, l_expression)) or_break jbody))), jfm); }
    }
    return 0;
}
GDInstructionState__m_readNumber_3 :: proc(this: i64, p_scene: i64, p_game: i64, p_expression: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_expression: i64 = p_expression;
    jfm := jr_enter();
        { return jr_tv(jr_d2i(jm_readDecimal_3(this, l_scene, l_game, l_expression)), jfm); }
    return 0;
}
GDInstructionState__m_readDecimal_3 :: proc(this: i64, p_scene: i64, p_game: i64, p_expression: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_expression: i64 = p_expression;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_number_1((jx(GDInstructionOperands__new_2(l_scene, l_game)) or_break jbody), l_expression), jfm); }
    }
    return 0;
}
GDInstructionState__m_repeatExtensionCount_4 :: proc(this: i64, p_scene: i64, p_game: i64, p_expression: i64, p_argument: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_expression: i64 = p_expression;
    l_argument: i64 = p_argument;
    jfm := jr_enter();
    jbody: {
        l_operands: i64 = jr_own(GDInstructionOperands__new_2(l_scene, l_game)); defer jr_ldrop(&l_operands);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_args: i64 = jr_own((jr_newArrayR(1) if jt((jx(jm_isEmpty_0(l_argument)) or_break jbody)) else jr_arrayOfR([]i64{jr_str(""), Double__s_valueOf_1(jm_number_1(l_operands, l_argument))}))); defer jr_ldrop(&l_args);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_processExtensionParams_4(l_expression, l_args, jr_newArray(jr_alen(l_args)), jr_newArray(jr_alen(l_args)), (jx(jr_newArray(jr_alen(l_args))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_intValue_0(((jx(jm_getReturnValue_0(l_expression)) or_break jbody))), jfm); }
    }
    return 0;
}
GDInstructionState__m_repeatCount_3 :: proc(this: i64, p_scene: i64, p_game: i64, p_expression: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_expression: i64 = p_expression;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jr_d2i(jm_number_1((jx(GDInstructionOperands__new_2(l_scene, l_game)) or_break jbody), l_expression)), jfm); }
    }
    return 0;
}
GDInstructionState__m_sineMotion_11 :: proc(this: i64, p_layers: i64, p_behavior: i64, p_x: i64, p_y: i64, p_horizontal: i64, p_vertical: i64, p_speedX: i64, p_speedY: i64, p_phaseX: i64, p_phaseY: i64, p_elapsed: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_behavior: i64 = p_behavior;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_horizontal: i64 = p_horizontal;
    l_vertical: i64 = p_vertical;
    l_speedX: i64 = p_speedX;
    l_speedY: i64 = p_speedY;
    l_phaseX: i64 = p_phaseX;
    l_phaseY: i64 = p_phaseY;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_69 := true;
            for {
                if !jfirst_69 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_69 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)) || jt(jnot((jx(jm_enabled_2(this, l_layer, l_behavior)) or_break jbody))))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_oscillations(this), l_layer)) or_break jbody))), jfm) {
                l_initial: i64 = jb(jt(jb(jf(l_x) == jf(jd(0.0)))) && jt(jb(jf(l_y) == jf(jd(0.0)))));
                jr_tpop(jfm);
                jm_put_2(GDInstructionState__uget_oscillations(this), l_layer, jr_arrayOf([]i64{((jx(jl2d(jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) or_break jbody) if jt(l_initial) else l_x), ((jx(jl2d(jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) or_break jbody) if jt(l_initial) else l_y), l_phaseX, l_phaseY}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_location: i64 = jr_own(jm_get_1(GDInstructionState__uget_oscillations(this), l_layer)); defer jr_ldrop(&l_location);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_left: i64 = (jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) if jt(jb(jf(l_horizontal) == jf(jd(0.0)))) else ji(Math__s_round_1(jd(jf(jr_aget(l_location, 0)) + jf(jd(jf(Math__s_cos_1(Math__s_toRadians_1(jr_aget(l_location, 2)))) * jf(l_horizontal)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = (jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) if jt(jb(jf(l_vertical) == jf(jd(0.0)))) else ji(Math__s_round_1(jd(jf(jr_aget(l_location, 1)) + jf(jd(jf(Math__s_sin_1(Math__s_toRadians_1(jr_aget(l_location, 3)))) * jf(l_vertical)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setPosition_3(l_layer, l_left, l_top, (jx(jm_getZP_0(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(l_layer, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_location, 2, jr_drem((jd(jf((jx(jr_aget(l_location, 2)) or_break jbody)) + jf(jd(jf(jd(jf(l_speedX) * jf(jl2d(l_elapsed)))) * jf(jd(0.001)))))), jd(360.0)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_location, 3, jr_drem((jd(jf((jx(jr_aget(l_location, 3)) or_break jbody)) + jf(jd(jf(jd(jf(l_speedY) * jf(jl2d(l_elapsed)))) * jf(jd(0.001)))))), jd(360.0)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__m_attached_2 :: proc(this: i64, p_child: i64, p_base: i64) -> i64 {
    l_child: i64 = p_child;
    l_base: i64 = p_base;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jb(jt((jx(jm_containsKey_1(GDInstructionState__uget_attachments(this), l_child)) or_break jbody)) && jt(jb((jx(jgetf_base(jm_get_1(GDInstructionState__uget_attachments(this), l_child))) or_break jbody) == l_base)))) && jt(jnot(jm_isDestroyed_0(l_base)))), jfm); }
    }
    return 0;
}
GDInstructionState__m_stick_2 :: proc(this: i64, p_child: i64, p_base: i64) -> i64 {
    l_child: i64 = p_child;
    l_base: i64 = p_base;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_child != l_base)), jfm) {
            jm_put_2(GDInstructionState__uget_attachments(this), l_child, (jx(Attachment__new_2(l_child, l_base)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_unstick_1 :: proc(this: i64, p_child: i64) -> i64 {
    l_child: i64 = p_child;
    jfm := jr_enter();
        jm_remove_1(GDInstructionState__uget_attachments(this), l_child);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_updateAttachments_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstructionState__uget_attachments(this))) or_break jbody))), jfm) {
            if true {
                jiterable_70 := jr_own((jx(jm_keySet_0(GDInstructionState__uget_attachments(this))) or_break jbody)); defer jr_ldrop(&jiterable_70); jr_tpop(jfm);
                jiterator_70 := jr_own(jm_iterator_0(jiterable_70)); defer jr_ldrop(&jiterator_70); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_70), jfm) != 0 {
                    l_child: i64 = jr_own(jm_next_0(jiterator_70)); defer jr_ldrop(&l_child); jr_tpop(jfm);
                    if jexc != 0 { break; }
                l_attachment: i64 = jr_own(jm_get_1(GDInstructionState__uget_attachments(this), l_child)); defer jr_ldrop(&l_attachment);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_child)) or_break jbody))) && jt(jnot((jx(jm_isDestroyed_0((jx(jgetf_base(l_attachment)) or_break jbody))) or_break jbody))))), jfm) {
                    jm_apply_1(l_attachment, l_child);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_registerPlacementDepth_3 :: proc(this: i64, p_anyType: i64, p_logicalDepth: i64, p_zeroDefault: i64) -> i64 {
    l_anyType: i64 = jr_own(p_anyType); defer jr_ldrop(&l_anyType);
    l_logicalDepth: i64 = p_logicalDepth;
    l_zeroDefault: i64 = p_zeroDefault;
    jfm := jr_enter();
    jbody: {
        l_layer: i64 = jr_own(jgetf_gdLayerName(l_anyType)); defer jr_ldrop(&l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_offset: i64 = ji(jgetf_zOrder(l_anyType) - l_logicalDepth);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_placementDepthBase(l_anyType, l_offset);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDInstructionState__uget_depthOffsets(this), l_layer, Integer__s_valueOf_1(l_offset));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_next: i64 = (l_offset if jt(l_zeroDefault) else (Integer__sget_MAX_VALUE() if jt(jb(jgetf_zOrder(l_anyType) == Integer__sget_MAX_VALUE())) else ji(jgetf_zOrder(l_anyType) + 1)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_creationDepths(this), l_layer)) or_break jbody))) || jt(jb(l_next > (jx(jm_intValue_0(jm_get_1(GDInstructionState__uget_creationDepths(this), l_layer))) or_break jbody))))), jfm) {
            jm_put_2(GDInstructionState__uget_creationDepths(this), l_layer, Integer__s_valueOf_1(l_next));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_layerDepthOffset_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_intValue_0(jm_getOrDefault_2(GDInstructionState__uget_depthOffsets(this), l_layer, Integer__s_valueOf_1((200 if jt((jx(jm_isEmpty_0(l_layer)) or_break jbody)) else 0)))), jfm); }
    }
    return 0;
}
GDInstructionState__m_creationDepth_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_intValue_0(jm_getOrDefault_2(GDInstructionState__uget_creationDepths(this), l_layer, (jx(Integer__s_valueOf_1(jm_layerDepthOffset_1(this, l_layer))) or_break jbody))), jfm); }
    }
    return 0;
}
GDInstructionState__m_sortByY_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        l_depth: i64 = ji((jx(jgetf_placementDepthBase(jgetf_gdObject(l_layer))) or_break jbody) + jm_getYP_0(l_layer));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_depth != (jx(jm_getZP_0(l_layer)) or_break jbody))), jfm) {
            jsetf_zOrder((jx(jgetf_gdObject(l_layer)) or_break jbody), l_depth);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setPosition_3(l_layer, (jx(jm_getXP_0(l_layer)) or_break jbody), (jx(jm_getYP_0(l_layer)) or_break jbody), l_depth);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateDepth_1(this, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_updateDepth_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        if jr_tv(jt(jnot(GDInstructionState__uget_initialDepthChecked(this))), jfm) {
            GDInstructionState__uset_initialDepthPending(this, 1);
            jr_tpop(jfm);
        }
        jm_update_1(GDInstructionState__uget_layerManager(this), l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_initializeDepthOrder_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_count: i64 = jm_getSize_0(GDInstructionState__uget_layerManager(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_count == 0)), jfm) {
            { return 0; }
        }
        l_previous: i64 = Integer__sget_MAX_VALUE();
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_71 := true;
            for {
                if !jfirst_71 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_71 = false;
                if !jr_tv(jt(jb(l_i < l_count)), jfm) { break; }
            if jr_tv(jt(jb(jisa(jclass((jx(jm_getLayerAt_1(GDInstructionState__uget_layerManager(this), l_i)) or_break jbody)), jcid_AllBinaryLayer))), jfm) {
                l_item: i64 = jr_own(jm_getLayerAt_1(GDInstructionState__uget_layerManager(this), l_i)); defer jr_ldrop(&l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jx(jm_getZP_0(l_item)) or_break jbody) > l_previous)), jfm) {
                    jm_update_1(GDInstructionState__uget_layerManager(this), l_item);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    l_previous = jm_getZP_0(l_item);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            }
        }
        GDInstructionState__uset_initialDepthChecked(this, 1);
        jr_tpop(jfm);
        GDInstructionState__uset_initialDepthPending(this, 0);
        jr_tpop(jfm);
    }
    return 0;
}
GDInstructionState__m_update_1 :: proc(this: i64, p_scene: i64) -> i64 {
    l_scene: i64 = p_scene;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstructionState__uget_shadows(this))) or_break jbody))), jfm) {
            l_trails: i64 = jr_own(jm_iterator_0((jx(jm_values_0(GDInstructionState__uget_shadows(this))) or_break jbody))); defer jr_ldrop(&l_trails);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            for jr_tv(jt((jx(jm_hasNext_0(l_trails)) or_break jbody)), jfm) {
                if jr_tv(jt((jx(jm_expired_0((jx(jm_next_0(l_trails)) or_break jbody))) or_break jbody)), jfm) {
                    jm_remove_0(l_trails);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
        }
        if jr_tv(jt(GDInstructionState__uget_initialDepthPending(this)), jfm) {
            jm_initializeDepthOrder_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_resumeDueCalls_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_update_1(GDInstructionState__uget_tweens(this), GDInstructionState__uget_sceneMillis(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_finishDragReturns_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_now: i64 = System__s_currentTimeMillis_0();
        jr_tpop(jfm);
        if true {
            l_i: i64 = ji(jm_size_0(GDInstructionState__uget_fades(this)) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_73 := true;
            for {
                if !jfirst_73 {
                    l_i = ji(l_i - 1); jr_tpop(jfm);
                }
                jfirst_73 = false;
                if !jr_tv(jt(jb(l_i >= 0)), jfm) { break; }
            if jr_tv(jt((jx(jm_step_1((jx(jm_get_1(GDInstructionState__uget_fades(this), l_i)) or_break jbody), l_now)) or_break jbody)), jfm) {
                jm_removeAt_1(GDInstructionState__uget_fades(this), l_i);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        l_response: i64 = 0; defer jr_ldrop(&l_response);
        for jr_tv(jt(jb((jr_lset(&l_response, (jx(jm_poll_0(GDInstructionState__uget_responses(this))) or_break jbody))) != 0)), jfm) {
            if jr_tv(jt(jb((jx(jgetf_generation(l_response)) or_break jbody) == GDInstructionState__uget_generation(this))), jfm) {
                jm_set_3(GDInstructionState__uget_variables(this), l_scene, jgetf_destination(l_response), (jx(jgetf_body(l_response)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_75 := jr_own((jx(jgetf_continuation(l_response)) or_break jbody)); defer jr_ldrop(&jiterable_75); jr_tpop(jfm);
                    jindex_75: i64 = 0;
                    for jindex_75 < jr_alen(jiterable_75) {
                        l_action: i64 = jr_own(jr_aget(jiterable_75, jindex_75)); defer jr_ldrop(&l_action); jr_tpop(jfm);
                        jindex_75 += 1;
                    jm_process_0(l_action);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionState__m_channel_5 :: proc(this: i64, p_game: i64, p_index: i64, p_action: i64, p_volume: i64, p_seconds: i64) -> i64 {
    l_game: i64 = p_game;
    l_index: i64 = p_index;
    l_action: i64 = p_action;
    l_volume: i64 = p_volume;
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("FadeMusicVolume"), l_action)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("FadeSoundVolume"), l_action)) or_break jbody)))), jfm) {
            l_channels: i64 = jr_own((jgetf_soundChannels(l_game) if jt(jm_equals_1(jr_str("FadeSoundVolume"), l_action)) else jgetf_musicChannels(l_game))); defer jr_ldrop(&l_channels);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_containsKey_1(l_channels, Integer__s_valueOf_1(l_index))) or_break jbody))), jfm) {
                { return 0; }
            }
            if true {
                l_j: i64 = ji(jm_size_0(GDInstructionState__uget_fades(this)) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_76 := true;
                for {
                    if !jfirst_76 {
                        l_j = ji(l_j - 1); jr_tpop(jfm);
                    }
                    jfirst_76 = false;
                    if !jr_tv(jt(jb(l_j >= 0)), jfm) { break; }
                l_current: i64 = jr_own(jm_get_1(GDInstructionState__uget_fades(this), l_j)); defer jr_ldrop(&l_current);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb((jx(jgetf_channels(l_current)) or_break jbody) == l_channels)) && jt(jb((jx(jgetf_index(l_current)) or_break jbody) == l_index)))), jfm) {
                    jm_removeAt_1(GDInstructionState__uget_fades(this), l_j);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            l_fade: i64 = jr_own(Fade__new_4(l_channels, l_index, l_volume, jr_d2l((jd(jf(l_seconds) * jf(jd(1000.0))))))); defer jr_ldrop(&l_fade);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_step_1(l_fade, System__s_currentTimeMillis_0())) or_break jbody))), jfm) {
                jm_add_1(GDInstructionState__uget_fades(this), l_fade);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        l_music: i64 = jb(jt((jx(jm_equals_1(jr_str("PauseMusicChannel"), l_action)) or_break jbody)) || jt(jm_equals_1(jr_str("ResumeMusicChannel"), l_action)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_sound: i64 = jr_own(jm_get_1((((jx(jgetf_musicChannels(l_game)) or_break jbody) if jt(l_music) else (jx(jgetf_soundChannels(l_game)) or_break jbody))), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_sound);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_sound == 0)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("PauseSoundCanal"), l_action)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("PauseMusicChannel"), l_action)) or_break jbody)))), jfm) {
            if jr_tv(jt(jnot((jx(jgetf_paused(l_sound)) or_break jbody))), jfm) {
                jm_stop_0((jx(jgetf_player(l_sound)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_paused(l_sound, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt((jx(jgetf_paused(l_sound)) or_break jbody)), jfm) {
            l_pausedAt: i64 = jm_getMediaTime_0((jx(jgetf_player(l_sound)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_pausedAt > 0)), jfm) {
                jm_setMediaTime_1((jx(jgetf_player(l_sound)) or_break jbody), l_pausedAt);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_start_0((jx(jm_getPlayerP_0((jx(jgetf_player(l_sound)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_start_0((jx(jgetf_player(l_sound)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jsetf_paused(l_sound, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_effects_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionState__uget_effects(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionState__uget_effects(this), l_layer, (jx(HashMap__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDInstructionState__uget_effects(this), l_layer), jfm); }
    }
    return 0;
}
GDInstructionState__m_deleteStorage_2 :: proc(this: i64, p_name: i64, p_client: i64) -> i64 {
    l_name: i64 = p_name;
    l_client: i64 = p_client;
    jfm := jr_enter();
        l_storageFile: i64 = jr_own(JSONPersistance__new_1(l_name)); defer jr_ldrop(&l_storageFile);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_loadAll_1(l_storageFile, l_client);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_deleteAll_1(l_storageFile, l_client);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_unloadStorage_1(this, l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_unloadStorage_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
        jm_remove_1(GDInstructionState__uget_storage(this), l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionState__m_storeValue_5 :: proc(this: i64, p_name: i64, p_record: i64, p_path: i64, p_value: i64, p_client: i64) -> i64 {
    l_name: i64 = p_name;
    l_record: i64 = p_record;
    l_path: i64 = p_path;
    l_value: i64 = p_value;
    l_client: i64 = p_client;
    jfm := jr_enter();
    jbody: {
        l_parent: i64 = jr_own(l_record); defer jr_ldrop(&l_parent);
        jr_tpop(jfm);
        l_begin: i64 = 0;
        l_slash: i64 = String__m_indexOfChar_1(l_path, 47);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        for jr_tv(jt(jb(l_slash >= 0)), jfm) {
            l_key: i64 = jr_own(jm_substring_2(l_path, l_begin, l_slash)); defer jr_ldrop(&l_key);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_has_1(l_parent, l_key)) or_break jbody))), jfm) {
                jm_put_g_2(l_parent, l_key, (jx(JSONObject__new_0()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jr_lset(&l_parent, jm_getJSONObject_1(l_parent, l_key));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_begin = ji(l_slash + 1);
            jr_tpop(jfm);
            l_slash = String__m_indexOfChar_2(l_path, 47, l_begin);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_key: i64 = jr_own(jm_substring_1(l_path, l_begin)); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_has_1(l_parent, l_key)) or_break jbody)) && jt(jnot((jb(jisa(jclass((jx(jm_get_1(l_parent, l_key)) or_break jbody)), jcid_JSONObject))))))), jfm) {
            jm_put_g_2(l_parent, l_key, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            if jr_tv(jt(jnot((jx(jm_has_1(l_parent, l_key)) or_break jbody))), jfm) {
                jm_put_g_2(l_parent, l_key, (jx(JSONObject__new_0()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_put_g_2((jx(jm_getJSONObject_1(l_parent, l_key)) or_break jbody), jr_str("value"), l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_save_2((jx(JSONPersistance__new_1(l_name)) or_break jbody), l_client, (jx(jm_toString_0(l_record)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_refreshStorage_2(this, l_name, l_record);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionState__m_refreshStorage_2 :: proc(this: i64, p_name: i64, p_record: i64) -> i64 {
    l_name: i64 = p_name;
    l_record: i64 = p_record;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDInstructionState__uget_storage(this), l_name)) or_break jbody)), jfm) {
            jm_put_2(GDInstructionState__uget_storage(this), l_name, l_record);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionState__m_load_3 :: proc(this: i64, p_name: i64, p_client: i64, p_cache: i64) -> i64 {
    l_name: i64 = p_name;
    l_client: i64 = p_client;
    l_cache: i64 = p_cache;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot(l_cache)) && jt((jx(jm_containsKey_1(GDInstructionState__uget_storage(this), l_name)) or_break jbody)))), jfm) {
            { return jr_ret(jm_get_1(GDInstructionState__uget_storage(this), l_name), jfm); }
        }
        l_persistence: i64 = jr_own(JSONPersistance__new_1(l_name)); defer jr_ldrop(&l_persistence);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_loadAll_1(l_persistence, l_client);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_json: i64 = jr_own(jm_getJSONAsString_0(l_persistence)); defer jr_ldrop(&l_json);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_result: i64 = jr_own((JSONObject__new_0() if jt((jx(jm_isEmpty_0(l_json)) or_break jbody)) else jm_nextValue_0((jx(JSONTokener__new_1(l_json)) or_break jbody)))); defer jr_ldrop(&l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_cache), jfm) {
            jm_put_2(GDInstructionState__uget_storage(this), l_name, l_result);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(l_result, jfm); }
    }
    return 0;
}
GDInstructionState__m_request_7 :: proc(this: i64, p_url: i64, p_body: i64, p_method: i64, p_contentType: i64, p_result: i64, p_error: i64, p_continuation: i64) -> i64 {
    l_url: i64 = p_url;
    l_body: i64 = p_body;
    l_method: i64 = p_method;
    l_contentType: i64 = p_contentType;
    l_result: i64 = p_result;
    l_error: i64 = p_error;
    l_continuation: i64 = p_continuation;
    jfm := jr_enter();
    jbody: {
        l_token: i64 = GDInstructionState__uget_generation(this);
        jr_tpop(jfm);
        l_worker: i64 = jr_own(Thread__new_2((jx(GDInstructionState_2__new_9(this, l_url, l_method, l_contentType, l_body, l_token, l_result, l_continuation, l_error)) or_break jbody), jr_str("GD request"))); defer jr_ldrop(&l_worker);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setDaemon_1(l_worker, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_start_0(l_worker);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Swipe extends Object
// jfield Swipe enabled active pointer start end endFrame x y lastX lastY layer
// jref Swipe layer
// jouter Swipe GDInstructionState
Swipe__sinit: i64 = 0;
Swipe__clinit :: proc() -> i64 {
    if Swipe__sinit != 0 { return jr_classInitAgain(Swipe__sinit, "org.allbinary.game.canvas.GDInstructionState$Swipe"); }
    Swipe__sinit = 1;
    Object__clinit();
    if jexc != 0 { Swipe__sinit = 2; }
    return 0;
}
Swipe__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Swipe__uset_endFrame(this, (-1));
    jr_tpop(jfm);
    Swipe__uset_layer(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
Swipe__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Swipe__initFields(this);
}
Swipe__new_0 :: proc() -> i64 {
    if Swipe__sinit != 1 { Swipe__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Swipe, jsize_Swipe);
    Swipe__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Swipe__m_begin_3 :: proc(this: i64, p_pointer: i64, p_point: i64, p_now: i64) -> i64 {
    l_pointer: i64 = p_pointer;
    l_point: i64 = p_point;
    l_now: i64 = p_now;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb(jt(jnot(Swipe__uget_enabled(this))) || jt(Swipe__uget_active(this)))), jfm) {
                { return 0; }
            }
            Swipe__uset_active(this, 1);
            jr_tpop(jfm);
            Swipe__uset_pointer(this, l_pointer);
            jr_tpop(jfm);
            Swipe__uset_start(this, l_now);
            jr_tpop(jfm);
            Swipe__uset_x(this, (jx(jm_getX_0(l_point)) or_break jbody));
            jr_tpop(jfm);
            Swipe__uset_y(this, (jx(jm_getY_0(l_point)) or_break jbody));
            jr_tpop(jfm);
            Swipe__uset_lastX(this, Swipe__uget_x(this));
            jr_tpop(jfm);
            Swipe__uset_lastY(this, Swipe__uget_y(this));
            jr_tpop(jfm);
    }
    return 0;
}
Swipe__m_move_5 :: proc(this: i64, p_pointer: i64, p_point: i64, p_ended: i64, p_now: i64, p_frame: i64) -> i64 {
    l_pointer: i64 = p_pointer;
    l_point: i64 = p_point;
    l_ended: i64 = p_ended;
    l_now: i64 = p_now;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb(jt(jnot(Swipe__uget_active(this))) || jt(jb(l_pointer != Swipe__uget_pointer(this))))), jfm) {
                { return 0; }
            }
            Swipe__uset_lastX(this, (jx(jm_getX_0(l_point)) or_break jbody));
            jr_tpop(jfm);
            Swipe__uset_lastY(this, (jx(jm_getY_0(l_point)) or_break jbody));
            jr_tpop(jfm);
            if jr_tv(jt(l_ended), jfm) {
                Swipe__uset_active(this, 0);
                jr_tpop(jfm);
                Swipe__uset_end(this, l_now);
                jr_tpop(jfm);
                Swipe__uset_endFrame(this, l_frame);
                jr_tpop(jfm);
            }
    }
    return 0;
}
Swipe__m_measure_1 :: proc(this: i64, p_expression: i64) -> i64 {
    l_expression: i64 = p_expression;
    jfm := jr_enter();
    jbody: {
            l_dx: i64 = ji(Swipe__uget_lastX(this) - Swipe__uget_x(this));
            jr_tpop(jfm);
            l_dy: i64 = ji(Swipe__uget_lastY(this) - Swipe__uget_y(this));
            jr_tpop(jfm);
            l_length: i64 = Math__s_ceil_1(Math__s_hypot_2(jl2d(l_dx), jl2d(l_dy)));
            jr_tpop(jfm);
            jsw_1: {
                jswitch_1 := jr_own((jx(jm_replace_2((jx(jm_replace_2((jx(jm_substring_1(l_expression, ji((jx(String__m_lastIndexOfChar_1(l_expression, 58)) or_break jbody) + 1))) or_break jbody), jr_str("this.gdUtil."), jr_str(""))) or_break jbody), jr_str("()"), jr_str(""))) or_break jbody)); defer jr_ldrop(&jswitch_1); jr_tpop(jfm);
                if jr_seq(jswitch_1, jr_str("StartPointX")) {
                    { return jr_tv(jl2d(Swipe__uget_x(this)), jfm); }
                } else if jr_seq(jswitch_1, jr_str("StartPointY")) {
                    { return jr_tv(jl2d(Swipe__uget_y(this)), jfm); }
                } else if jr_seq(jswitch_1, jr_str("EndPointX")) {
                    { return jr_tv(jl2d(Swipe__uget_lastX(this)), jfm); }
                } else if jr_seq(jswitch_1, jr_str("EndPointY")) {
                    { return jr_tv(jl2d(Swipe__uget_lastY(this)), jfm); }
                } else if jr_seq(jswitch_1, jr_str("DirectionX")) {
                    { return jr_tv(jl2d(l_dx), jfm); }
                } else if jr_seq(jswitch_1, jr_str("DirectionY")) {
                    { return jr_tv(jl2d(l_dy), jfm); }
                } else if jr_seq(jswitch_1, jr_str("DirectionNormX")) {
                    { return jr_tv((jd(0.0) if jt(jb(jf(l_length) == jf(jd(0.0)))) else jd(jf(jl2d(l_dx)) / jf(l_length))), jfm); }
                } else if jr_seq(jswitch_1, jr_str("DirectionNormY")) {
                    { return jr_tv((jd(0.0) if jt(jb(jf(l_length) == jf(jd(0.0)))) else jd(jf(jl2d(l_dy)) / jf(l_length))), jfm); }
                } else if jr_seq(jswitch_1, jr_str("Length")) {
                    { return jr_tv(l_length, jfm); }
                } else if jr_seq(jswitch_1, jr_str("Angle")) {
                    { return jr_tv(Math__s_toDegrees_1(Math__s_atan2_2(jl2d(l_dy), jl2d(l_dx))), jfm); }
                } else {
                    jthrow(IllegalArgumentException__new_1(l_expression));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
    }
    return 0;
}
Swipe__m_average_1 :: proc(this: i64, p_diagonal: i64) -> i64 {
    l_diagonal: i64 = p_diagonal;
    jfm := jr_enter();
            l_index: i64 = Math__s_floorMod_2(jr_d2i(Math__s_floor_1(jd(jf(jd(jf(jm_measure_1(this, jr_str("Angle"))) / jf(jl2d(((45 if jt(l_diagonal) else 90)))))) + jf(jd(0.5))))), (8 if jt(l_diagonal) else 4));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_ret((jr_aget(jr_arrayOfR([]i64{jr_str("RIGHT"), jr_str("DOWN-RIGHT"), jr_str("DOWN"), jr_str("DOWN-LEFT"), jr_str("LEFT"), jr_str("UP-LEFT"), jr_str("UP"), jr_str("UP-RIGHT")}), l_index) if jt(l_diagonal) else jr_aget(jr_arrayOfR([]i64{jr_str("RIGHT"), jr_str("DOWN"), jr_str("LEFT"), jr_str("UP")}), l_index)), jfm); }
    return 0;
}
Swipe__m_value_2 :: proc(this: i64, p_function: i64, p_now: i64) -> i64 {
    l_function: i64 = p_function;
    l_now: i64 = p_now;
    jfm := jr_enter();
    jbody: {
            l_dx: i64 = ji(Swipe__uget_lastX(this) - Swipe__uget_x(this));
            jr_tpop(jfm);
            l_dy: i64 = ji(Swipe__uget_lastY(this) - Swipe__uget_y(this));
            jr_tpop(jfm);
            jsw_2: {
                jswitch_2 := jr_own((jx(jm_replace_2((jx(jm_substring_1(l_function, ji((jx(String__m_lastIndexOfChar_1(l_function, 58)) or_break jbody) + 1))) or_break jbody), jr_str("this.gdUtil."), jr_str(""))) or_break jbody)); defer jr_ldrop(&jswitch_2); jr_tpop(jfm);
                if jr_seq(jswitch_2, jr_str("StartX")) {
                    { return jr_tv(jl2d(Swipe__uget_x(this)), jfm); }
                } else if jr_seq(jswitch_2, jr_str("StartY")) {
                    { return jr_tv(jl2d(Swipe__uget_y(this)), jfm); }
                } else if jr_seq(jswitch_2, jr_str("EndX")) {
                    { return jr_tv(jl2d((0 if jt(Swipe__uget_active(this)) else Swipe__uget_lastX(this))), jfm); }
                } else if jr_seq(jswitch_2, jr_str("EndY")) {
                    { return jr_tv(jl2d((0 if jt(Swipe__uget_active(this)) else Swipe__uget_lastY(this))), jfm); }
                } else if jr_seq(jswitch_2, jr_str("DistanceX")) {
                    { return jr_tv(jl2d(jr_iabs(l_dx)), jfm); }
                } else if jr_seq(jswitch_2, jr_str("DistanceY")) {
                    { return jr_tv(jl2d(jr_iabs(l_dy)), jfm); }
                } else if jr_seq(jswitch_2, jr_str("Distance")) {
                    { return jr_tv(Math__s_sqrt_1(jd(jf(jd(jf(jl2d(l_dx)) * jf(jl2d(l_dx)))) + jf(jd(jf(jl2d(l_dy)) * jf(jl2d(l_dy)))))), jfm); }
                } else if jr_seq(jswitch_2, jr_str("Angle")) {
                    { return jr_tv(Math__s_toDegrees_1(Math__s_atan2_2(jl2d(l_dy), jl2d(l_dx))), jfm); }
                } else if jr_seq(jswitch_2, jr_str("Duration")) {
                    { return jr_tv(jd(jf(jl2d((jlsub(((l_now if jt(Swipe__uget_active(this)) else Swipe__uget_end(this))), Swipe__uget_start(this))))) * jf(jd(0.001))), jfm); }
                } else {
                    jthrow(IllegalArgumentException__new_1(l_function));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
    }
    return 0;
}
Swipe__m_direction_1 :: proc(this: i64, p_expected: i64) -> i64 {
    l_expected: i64 = p_expected;
    jfm := jr_enter();
            l_dx: i64 = ji(Swipe__uget_lastX(this) - Swipe__uget_x(this));
            jr_tpop(jfm);
            l_dy: i64 = ji(Swipe__uget_lastY(this) - Swipe__uget_y(this));
            jr_tpop(jfm);
            { return jr_tv(jm_equals_1(l_expected, (((jr_str("Left") if jt(jb(l_dx < 0)) else jr_str("Right"))) if jt(jb(jr_iabs(l_dx) > jr_iabs(l_dy))) else ((jr_str("Up") if jt(jb(l_dy < 0)) else jr_str("Down"))))), jfm); }
    return 0;
}

// jclass Orbit extends Object
// jfield Orbit quantity speed radiusX radiusY spin angle depth fillGap offsets
// jref Orbit offsets
// jouter Orbit GDInstructionState
Orbit__sinit: i64 = 0;
Orbit__clinit :: proc() -> i64 {
    if Orbit__sinit != 0 { return jr_classInitAgain(Orbit__sinit, "org.allbinary.game.canvas.GDInstructionState$Orbit"); }
    Orbit__sinit = 1;
    Object__clinit();
    if jexc != 0 { Orbit__sinit = 2; }
    return 0;
}
Orbit__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Orbit__uset_offsets(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
Orbit__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Orbit__initFields(this);
}
Orbit__new_0 :: proc() -> i64 {
    if Orbit__sinit != 1 { Orbit__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Orbit, jsize_Orbit);
    Orbit__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Orbit__m_animate_4 :: proc(this: i64, p_state: i64, p_center: i64, p_factory: i64, p_seconds: i64) -> i64 {
    l_state: i64 = p_state;
    l_center: i64 = p_center;
    l_factory: i64 = p_factory;
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
    jbody: {
            l_children: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_children);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_22 := true;
                for {
                    if !jfirst_22 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_22 = false;
                    if !jr_tv(jt(jb(l_index < (jx(jm_size_0((jx(jgetf_instances(l_factory)) or_break jbody))) or_break jbody))), jfm) { break; }
                l_child: i64 = jr_own(jm_get_1((jx(jgetf_instances(l_factory)) or_break jbody), l_index)); defer jr_ldrop(&l_child);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_child)) or_break jbody))) && jt((jx(jm_contains_1((jx(jgetf_linkedGDGameLayerList(l_center)) or_break jbody), l_child)) or_break jbody)))), jfm) {
                    jm_add_1(l_children, l_child);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            l_count: i64 = jr_lmax(0, jr_d2i(Orbit__uget_quantity(this)));
            jr_tpop(jfm);
            l_changed: i64 = jb(l_count != jm_size_0(l_children));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            for jr_tv(jt(jb((jx(jm_size_0(l_children)) or_break jbody) > l_count)), jfm) {
                l_removed: i64 = jr_own(jm_removeAt_1(l_children, ji((jx(jm_size_0(l_children)) or_break jbody) - 1))); defer jr_ldrop(&l_removed);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_remove_1((jx(jgetf_linkedGDGameLayerList(l_center)) or_break jbody), l_removed);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_remove_1((jx(jgetf_linkedGDGameLayerList(l_removed)) or_break jbody), l_center);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_remove_1(Orbit__uget_offsets(this), l_removed);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setDestroyed_1(l_removed, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            for jr_tv(jt(jb((jx(jm_size_0(l_children)) or_break jbody) < l_count)), jfm) {
                l_child: i64 = jr_own(jm_create_4(l_factory, l_state, (jx(jm_getXP_0(l_center)) or_break jbody), jm_getYP_0(l_center), (jx(jgetf_gdLayerName(jgetf_gdObject(l_center))) or_break jbody))); defer jr_ldrop(&l_child);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1((jx(jgetf_linkedGDGameLayerList(l_center)) or_break jbody), l_child);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1((jx(jgetf_linkedGDGameLayerList(l_child)) or_break jbody), l_center);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(l_children, l_child);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            Orbit__uset_angle(this, jr_drem((jd(jf(Orbit__uget_angle(this)) + jf(jd(jf(Orbit__uget_speed(this)) * jf(l_seconds))))), jd(360.0)));
            jr_tpop(jfm);
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_25 := true;
                for {
                    if !jfirst_25 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_25 = false;
                    if !jr_tv(jt(jb(l_index < l_count)), jfm) { break; }
                l_child: i64 = jr_own(jm_get_1(l_children, l_index)); defer jr_ldrop(&l_child);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jnot((jx(jm_containsKey_1(Orbit__uget_offsets(this), l_child)) or_break jbody))) || jt((jb(jt(l_changed) && jt(Orbit__uget_fillGap(this))))))), jfm) {
                    jm_put_2(Orbit__uget_offsets(this), l_child, Double__s_valueOf_1(jd(jf(jd(jf(jd(360.0)) * jf(jl2d((ji(l_index + 1)))))) / jf(jl2d(l_count)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                l_radians: i64 = Math__s_toRadians_1(jd(jf(Orbit__uget_angle(this)) + jf(jm_doubleValue_0(jm_get_1(Orbit__uget_offsets(this), l_child)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_x: i64 = ji(jm_getXP_0(l_center) + ji(Math__s_round_1(jd(jf(jd(jf(jl2d((ji(jgetf_width(jgetf_gdObject(l_center)) - jgetf_width(jgetf_gdObject(l_child)))))) * jf(jd(0.5)))) + jf(jd(jf(Orbit__uget_radiusX(this)) * jf(Math__s_cos_1(l_radians))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = ji(jm_getYP_0(l_center) + ji(Math__s_round_1(jd(jf(jd(jf(jl2d((ji(jgetf_height(jgetf_gdObject(l_center)) - jgetf_height(jgetf_gdObject(l_child)))))) * jf(jd(0.5)))) + jf(jd(jf(Orbit__uget_radiusY(this)) * jf(Math__s_sin_1(l_radians))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_z: i64 = ji(jm_getZP_0(l_center) + Orbit__uget_depth(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_reorder: i64 = jb(jm_getZP_0(l_child) != l_z);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setPosition_3(l_child, l_x, l_y, l_z);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_zOrder((jx(jgetf_gdObject(l_child)) or_break jbody), l_z);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(l_child, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(l_reorder), jfm) {
                    jm_updateDepth_1(l_state, l_child);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jb(jf(Orbit__uget_spin(this)) != jf(jd(0.0)))), jfm) {
                    jm_rotate_2((jx(jgetf_eventForces(l_state)) or_break jbody), l_child, jd(jf(Orbit__uget_spin(this)) * jf(l_seconds)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
    }
    return 0;
}

// jclass Drag extends Object
// jfield Drag layer behavior offsetX offsetY
// jref Drag layer behavior
// jouter Drag GDInstructionState
Drag__sinit: i64 = 0;
Drag__clinit :: proc() -> i64 {
    if Drag__sinit != 0 { return jr_classInitAgain(Drag__sinit, "org.allbinary.game.canvas.GDInstructionState$Drag"); }
    Drag__sinit = 1;
    Object__clinit();
    if jexc != 0 { Drag__sinit = 2; }
    return 0;
}
Drag__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Drag__init_4 :: proc(this: i64, p_layer: i64, p_behavior: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Drag__initFields(this);
    jfm := jr_enter();
    jbody: {
            Drag__uset_layer(this, l_layer);
            jr_tpop(jfm);
            Drag__uset_behavior(this, l_behavior);
            jr_tpop(jfm);
            Drag__uset_offsetX(this, ji(l_x - (jx(jm_getXP_0(l_layer)) or_break jbody)));
            jr_tpop(jfm);
            Drag__uset_offsetY(this, ji(l_y - (jx(jm_getYP_0(l_layer)) or_break jbody)));
            jr_tpop(jfm);
    }
    return 0;
}
Drag__new_4 :: proc(p_layer: i64, p_behavior: i64, p_x: i64, p_y: i64) -> i64 {
    if Drag__sinit != 1 { Drag__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Drag, jsize_Drag);
    Drag__init_4(this, p_layer, p_behavior, p_x, p_y);
    if jexc != 0 { return 0; }
    return this;
}

// jclass DragOrigin extends Object
// jfield DragOrigin anyType behavior x y
// jref DragOrigin anyType behavior
// jouter DragOrigin GDInstructionState
DragOrigin__sinit: i64 = 0;
DragOrigin__clinit :: proc() -> i64 {
    if DragOrigin__sinit != 0 { return jr_classInitAgain(DragOrigin__sinit, "org.allbinary.game.canvas.GDInstructionState$DragOrigin"); }
    DragOrigin__sinit = 1;
    Object__clinit();
    if jexc != 0 { DragOrigin__sinit = 2; }
    return 0;
}
DragOrigin__initFields :: proc(this: i64) -> i64 {
    return 0;
}
DragOrigin__init_2 :: proc(this: i64, p_layer: i64, p_behavior: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    DragOrigin__initFields(this);
    jfm := jr_enter();
    jbody: {
            DragOrigin__uset_anyType(this, (jx(jgetf_gdObject(l_layer)) or_break jbody));
            jr_tpop(jfm);
            DragOrigin__uset_behavior(this, l_behavior);
            jr_tpop(jfm);
            DragOrigin__uset_x(this, (jx(jm_getXP_0(l_layer)) or_break jbody));
            jr_tpop(jfm);
            DragOrigin__uset_y(this, (jx(jm_getYP_0(l_layer)) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
DragOrigin__new_2 :: proc(p_layer: i64, p_behavior: i64) -> i64 {
    if DragOrigin__sinit != 1 { DragOrigin__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_DragOrigin, jsize_DragOrigin);
    DragOrigin__init_2(this, p_layer, p_behavior);
    if jexc != 0 { return 0; }
    return this;
}

// jclass OrientationSource extends Object
// jouter OrientationSource GDInstructionState
OrientationSource__sinit: i64 = 0;
OrientationSource__clinit :: proc() -> i64 {
    if OrientationSource__sinit != 0 { return jr_classInitAgain(OrientationSource__sinit, "org.allbinary.game.canvas.GDInstructionState$OrientationSource"); }
    OrientationSource__sinit = 1;
    Object__clinit();
    if jexc != 0 { OrientationSource__sinit = 2; }
    return 0;
}
OrientationSource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
OrientationSource__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return OrientationSource__initFields(this);
}
OrientationSource__new_0 :: proc() -> i64 {
    if OrientationSource__sinit != 1 { OrientationSource__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_OrientationSource, jsize_OrientationSource);
    OrientationSource__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
OrientationSource__m_update_2 :: proc(this: i64, p_state: i64, p_listening: i64) -> i64 {
    l_state: i64 = p_state;
    l_listening: i64 = p_listening;
    return 0;
}

// jclass ObjectTimer extends Object
// jfield ObjectTimer start pausedAt
// jouter ObjectTimer GDInstructionState
ObjectTimer__sinit: i64 = 0;
ObjectTimer__clinit :: proc() -> i64 {
    if ObjectTimer__sinit != 0 { return jr_classInitAgain(ObjectTimer__sinit, "org.allbinary.game.canvas.GDInstructionState$ObjectTimer"); }
    ObjectTimer__sinit = 1;
    Object__clinit();
    if jexc != 0 { ObjectTimer__sinit = 2; }
    return 0;
}
ObjectTimer__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    ObjectTimer__uset_pausedAt(this, (-1));
    jr_tpop(jfm);
    return 0;
}
ObjectTimer__init_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    ObjectTimer__initFields(this);
    jfm := jr_enter();
            ObjectTimer__uset_start(this, l_now);
            jr_tpop(jfm);
    return 0;
}
ObjectTimer__new_1 :: proc(p_now: i64) -> i64 {
    if ObjectTimer__sinit != 1 { ObjectTimer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_ObjectTimer, jsize_ObjectTimer);
    ObjectTimer__init_1(this, p_now);
    if jexc != 0 { return 0; }
    return this;
}
ObjectTimer__m_elapsed_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
            { return jr_tv(jlsub(((l_now if jt(jb(ObjectTimer__uget_pausedAt(this) < 0)) else ObjectTimer__uget_pausedAt(this))), ObjectTimer__uget_start(this)), jfm); }
    return 0;
}

// jclass DeferredCall extends Object
// jfield DeferredCall due action
// jref DeferredCall action
// jouter DeferredCall GDInstructionState
DeferredCall__sinit: i64 = 0;
DeferredCall__clinit :: proc() -> i64 {
    if DeferredCall__sinit != 0 { return jr_classInitAgain(DeferredCall__sinit, "org.allbinary.game.canvas.GDInstructionState$DeferredCall"); }
    DeferredCall__sinit = 1;
    Object__clinit();
    if jexc != 0 { DeferredCall__sinit = 2; }
    return 0;
}
DeferredCall__initFields :: proc(this: i64) -> i64 {
    return 0;
}
DeferredCall__init_2 :: proc(this: i64, p_due: i64, p_action: i64) -> i64 {
    l_due: i64 = p_due;
    l_action: i64 = p_action;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    DeferredCall__initFields(this);
    jfm := jr_enter();
            DeferredCall__uset_due(this, l_due);
            jr_tpop(jfm);
            DeferredCall__uset_action(this, l_action);
            jr_tpop(jfm);
    return 0;
}
DeferredCall__new_2 :: proc(p_due: i64, p_action: i64) -> i64 {
    if DeferredCall__sinit != 1 { DeferredCall__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_DeferredCall, jsize_DeferredCall);
    DeferredCall__init_2(this, p_due, p_action);
    if jexc != 0 { return 0; }
    return this;
}

// jclass LinkedPress extends Object
// jfield LinkedPress slots sourceSlot targetSlot previousSource previousTarget previousPicks
// jref LinkedPress slots previousSource previousTarget previousPicks
// jouter LinkedPress GDInstructionState
LinkedPress__sinit: i64 = 0;
LinkedPress__clinit :: proc() -> i64 {
    if LinkedPress__sinit != 0 { return jr_classInitAgain(LinkedPress__sinit, "org.allbinary.game.canvas.GDInstructionState$LinkedPress"); }
    LinkedPress__sinit = 1;
    Object__clinit();
    if jexc != 0 { LinkedPress__sinit = 2; }
    return 0;
}
LinkedPress__initFields :: proc(this: i64) -> i64 {
    return 0;
}
LinkedPress__init_4 :: proc(this: i64, p_slots: i64, p_sourceSlot: i64, p_targetSlot: i64, p_picks: i64) -> i64 {
    l_slots: i64 = p_slots;
    l_sourceSlot: i64 = p_sourceSlot;
    l_targetSlot: i64 = p_targetSlot;
    l_picks: i64 = p_picks;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    LinkedPress__initFields(this);
    jfm := jr_enter();
    jbody: {
            LinkedPress__uset_slots(this, l_slots);
            jr_tpop(jfm);
            LinkedPress__uset_sourceSlot(this, l_sourceSlot);
            jr_tpop(jfm);
            LinkedPress__uset_targetSlot(this, l_targetSlot);
            jr_tpop(jfm);
            LinkedPress__uset_previousSource(this, (jx(jr_aget(l_slots, l_sourceSlot)) or_break jbody));
            jr_tpop(jfm);
            LinkedPress__uset_previousTarget(this, (jx(jr_aget(l_slots, l_targetSlot)) or_break jbody));
            jr_tpop(jfm);
            LinkedPress__uset_previousPicks(this, (jx(jr_copyInto(HashMap__new_0(), l_picks)) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
LinkedPress__new_4 :: proc(p_slots: i64, p_sourceSlot: i64, p_targetSlot: i64, p_picks: i64) -> i64 {
    if LinkedPress__sinit != 1 { LinkedPress__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_LinkedPress, jsize_LinkedPress);
    LinkedPress__init_4(this, p_slots, p_sourceSlot, p_targetSlot, p_picks);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Attachment extends Object
// jfield Attachment base dx dy start offset baseX baseY lastX lastY
// jref Attachment base
// jouter Attachment GDInstructionState
Attachment__sinit: i64 = 0;
Attachment__clinit :: proc() -> i64 {
    if Attachment__sinit != 0 { return jr_classInitAgain(Attachment__sinit, "org.allbinary.game.canvas.GDInstructionState$Attachment"); }
    Attachment__sinit = 1;
    Object__clinit();
    if jexc != 0 { Attachment__sinit = 2; }
    return 0;
}
Attachment__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Attachment__init_2 :: proc(this: i64, p_child: i64, p_base: i64) -> i64 {
    l_child: i64 = p_child;
    l_base: i64 = p_base;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Attachment__initFields(this);
    jfm := jr_enter();
    jbody: {
            Attachment__uset_base(this, l_base);
            jr_tpop(jfm);
            Attachment__uset_start(this, (jx(jm_Angle_0((jx(jgetf_gdObject(l_base)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            Attachment__uset_baseX(this, jr_dmax(jd(f64(f32(0.0001))), jr_dabs((jx(jgetf_scaleX(jgetf_gdObject(l_base))) or_break jbody))));
            jr_tpop(jfm);
            Attachment__uset_baseY(this, jr_dmax(jd(f64(f32(0.0001))), jr_dabs((jx(jgetf_scaleY(jgetf_gdObject(l_base))) or_break jbody))));
            jr_tpop(jfm);
            Attachment__uset_lastX(this, Attachment__uget_baseX(this));
            jr_tpop(jfm);
            Attachment__uset_lastY(this, Attachment__uget_baseY(this));
            jr_tpop(jfm);
            Attachment__uset_offset(this, ji((jx(jm_Angle_0((jx(jgetf_gdObject(l_child)) or_break jbody))) or_break jbody) - Attachment__uget_start(this)));
            jr_tpop(jfm);
            Attachment__uset_dx(this, ji(jm_CenterX_0((jx(jgetf_gdObject(l_child)) or_break jbody)) - (jx(jm_CenterX_0((jx(jgetf_gdObject(l_base)) or_break jbody))) or_break jbody)));
            jr_tpop(jfm);
            Attachment__uset_dy(this, ji(jm_CenterY_0((jx(jgetf_gdObject(l_child)) or_break jbody)) - (jx(jm_CenterY_0((jx(jgetf_gdObject(l_base)) or_break jbody))) or_break jbody)));
            jr_tpop(jfm);
    }
    return 0;
}
Attachment__new_2 :: proc(p_child: i64, p_base: i64) -> i64 {
    if Attachment__sinit != 1 { Attachment__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Attachment, jsize_Attachment);
    Attachment__init_2(this, p_child, p_base);
    if jexc != 0 { return 0; }
    return this;
}
Attachment__m_apply_1 :: proc(this: i64, p_child: i64) -> i64 {
    l_child: i64 = jr_own(p_child); defer jr_ldrop(&l_child);
    jfm := jr_enter();
    jbody: {
            l_angle: i64 = jm_Angle_0((jx(jgetf_gdObject(Attachment__uget_base(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_radians: i64 = Math__s_toRadians_1(jl2d(ji(l_angle - Attachment__uget_start(this))));
            jr_tpop(jfm);
            l_cos: i64 = Math__s_cos_1(l_radians);
            jr_tpop(jfm);
            l_sin: i64 = Math__s_sin_1(l_radians);
            jr_tpop(jfm);
            l_sx: i64 = jr_dmax(jd(f64(f32(0.0001))), jr_dabs(jgetf_scaleX(jgetf_gdObject(Attachment__uget_base(this)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_sy: i64 = jr_dmax(jd(f64(f32(0.0001))), jr_dabs(jgetf_scaleY(jgetf_gdObject(Attachment__uget_base(this)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dx: i64 = jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(Attachment__uget_dx(this)))) * jf(l_sx)))) / jf(Attachment__uget_baseX(this))));
            jr_tpop(jfm);
            l_dy: i64 = jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(Attachment__uget_dy(this)))) * jf(l_sy)))) / jf(Attachment__uget_baseY(this))));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(jf(l_sx) != jf(Attachment__uget_lastX(this)))) || jt(jb(jf(l_sy) != jf(Attachment__uget_lastY(this)))))), jfm) {
                jsetf_scaleX((jx(jgetf_gdObject(l_child)) or_break jbody), jd2f(jd(jf(jgetf_scaleX((jx(jgetf_gdObject(l_child)) or_break jbody))) * jf(jd2f(jd(jf(l_sx) / jf(Attachment__uget_lastX(this))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_scaleY((jx(jgetf_gdObject(l_child)) or_break jbody), jd2f(jd(jf(jgetf_scaleY((jx(jgetf_gdObject(l_child)) or_break jbody))) * jf(jd2f(jd(jf(l_sy) / jf(Attachment__uget_lastY(this))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateSize_0(l_child);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                Attachment__uset_lastX(this, l_sx);
                jr_tpop(jfm);
                Attachment__uset_lastY(this, l_sy);
                jr_tpop(jfm);
            }
            jm_setPosition_3(l_child, ji(ji(jm_CenterX_0((jx(jgetf_gdObject(Attachment__uget_base(this))) or_break jbody)) + ji(Math__s_round_1(jd(jf(jd(jf(l_dx) * jf(l_cos))) - jf(jd(jf(l_dy) * jf(l_sin))))))) - jidiv(jgetf_width(jgetf_gdObject(l_child)), 2)), ji(ji(jm_CenterY_0((jx(jgetf_gdObject(Attachment__uget_base(this))) or_break jbody)) + ji(Math__s_round_1(jd(jf(jd(jf(l_dx) * jf(l_sin))) + jf(jd(jf(l_dy) * jf(l_cos))))))) - jidiv((jx(jgetf_height(jgetf_gdObject(l_child))) or_break jbody), 2)), (jx(jm_getZP_0(l_child)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setAngle_2((jx(jgetf_gdObject(l_child)) or_break jbody), jr_i16((ji(l_angle + Attachment__uget_offset(this)))), l_child);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(l_child, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Fade extends Object
// jfield Fade channels index channel initial target start duration
// jref Fade channels channel
// jouter Fade GDInstructionState
Fade__sinit: i64 = 0;
Fade__clinit :: proc() -> i64 {
    if Fade__sinit != 0 { return jr_classInitAgain(Fade__sinit, "org.allbinary.game.canvas.GDInstructionState$Fade"); }
    Fade__sinit = 1;
    Object__clinit();
    if jexc != 0 { Fade__sinit = 2; }
    return 0;
}
Fade__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Fade__uset_start(this, System__s_currentTimeMillis_0());
    jr_tpop(jfm);
    return 0;
}
Fade__init_4 :: proc(this: i64, p_channels: i64, p_index: i64, p_target: i64, p_duration: i64) -> i64 {
    l_channels: i64 = p_channels;
    l_index: i64 = p_index;
    l_target: i64 = p_target;
    l_duration: i64 = p_duration;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Fade__initFields(this);
    jfm := jr_enter();
    jbody: {
            Fade__uset_channels(this, l_channels);
            jr_tpop(jfm);
            Fade__uset_index(this, l_index);
            jr_tpop(jfm);
            Fade__uset_channel(this, (jx(jm_get_1(l_channels, Integer__s_valueOf_1(l_index))) or_break jbody));
            jr_tpop(jfm);
            Fade__uset_initial(this, (jx(jgetf_volume(Fade__uget_channel(this))) or_break jbody));
            jr_tpop(jfm);
            Fade__uset_target(this, jr_lmax(0, jr_lmin(100, l_target)));
            jr_tpop(jfm);
            Fade__uset_duration(this, l_duration);
            jr_tpop(jfm);
    }
    return 0;
}
Fade__new_4 :: proc(p_channels: i64, p_index: i64, p_target: i64, p_duration: i64) -> i64 {
    if Fade__sinit != 1 { Fade__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Fade, jsize_Fade);
    Fade__init_4(this, p_channels, p_index, p_target, p_duration);
    if jexc != 0 { return 0; }
    return this;
}
Fade__m_step_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb((jx(jm_get_1(Fade__uget_channels(this), Integer__s_valueOf_1(Fade__uget_index(this)))) or_break jbody) != Fade__uget_channel(this))), jfm) {
                { return 1; }
            }
            l_ratio: i64 = (jd(1.0) if jt(jb(Fade__uget_duration(this) <= 0)) else jr_dmin(jd(1.0), jd(jf(jl2d(jr_lmax(0, jlsub(l_now, Fade__uget_start(this))))) / jf(jl2d(Fade__uget_duration(this))))));
            jr_tpop(jfm);
            l_volume: i64 = ji(Math__s_round_1(jd(jf(jl2d(Fade__uget_initial(this))) + jf(jd(jf(jl2d((ji(Fade__uget_target(this) - Fade__uget_initial(this))))) * jf(l_ratio))))));
            jr_tpop(jfm);
            jm_setVolume_1(Fade__uget_channel(this), l_volume);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_volumeFraction(Fade__uget_channel(this), jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(jf(l_ratio) >= jf(jd(1.0))), jfm); }
    }
    return 0;
}

// jclass Response extends Object
// jfield Response generation destination body continuation
// jref Response destination body continuation
// jouter Response GDInstructionState
Response__sinit: i64 = 0;
Response__clinit :: proc() -> i64 {
    if Response__sinit != 0 { return jr_classInitAgain(Response__sinit, "org.allbinary.game.canvas.GDInstructionState$Response"); }
    Response__sinit = 1;
    Object__clinit();
    if jexc != 0 { Response__sinit = 2; }
    return 0;
}
Response__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Response__init_4 :: proc(this: i64, p_generation: i64, p_destination: i64, p_body: i64, p_continuation: i64) -> i64 {
    l_generation: i64 = p_generation;
    l_destination: i64 = p_destination;
    l_body: i64 = p_body;
    l_continuation: i64 = p_continuation;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Response__initFields(this);
    jfm := jr_enter();
            Response__uset_continuation(this, l_continuation);
            jr_tpop(jfm);
            Response__uset_generation(this, l_generation);
            jr_tpop(jfm);
            Response__uset_destination(this, l_destination);
            jr_tpop(jfm);
            Response__uset_body(this, l_body);
            jr_tpop(jfm);
    return 0;
}
Response__new_4 :: proc(p_generation: i64, p_destination: i64, p_body: i64, p_continuation: i64) -> i64 {
    if Response__sinit != 1 { Response__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Response, jsize_Response);
    Response__init_4(this, p_generation, p_destination, p_body, p_continuation);
    if jexc != 0 { return 0; }
    return this;
}

// jclass GDInstructionState_1 extends Runnable
// jfield GDInstructionState_1 jouter c_action
// jref GDInstructionState_1 jouter c_action
// jouter GDInstructionState_1 GDInstructionState
GDInstructionState_1__clinit :: proc() -> i64 { return 0; }
GDInstructionState_1__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDInstructionState_1__new_2 :: proc(p_jouter: i64, p_c_action: i64) -> i64 {
    Runnable__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDInstructionState_1, jsize_GDInstructionState_1);
    GDInstructionState_1__uset_jouter(this, p_jouter);
    GDInstructionState_1__uset_c_action(this, p_c_action);
    Runnable__init_0(this);
    if jexc != 0 { return 0; }
    GDInstructionState_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDInstructionState_1__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
                jtry_42: {
                    jm_process_0(GDInstructionState_1__uget_c_action(this));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_42; }
                }
                if jexc != 0 && (jr_catch(jcid_Exception)) {
                    l_failure: i64 = jr_excTake(); defer jr_ldrop(&l_failure); jr_tpop(jfm);
                    jthrow(IllegalStateException__new_1(l_failure));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jexc != 0 { return 0; }
    return 0;
}

// jclass GDInstructionState_2 extends Runnable
// jfield GDInstructionState_2 jouter c_url c_method c_contentType c_body c_token c_result c_continuation c_error
// jref GDInstructionState_2 jouter c_url c_method c_contentType c_body c_result c_continuation c_error
// jouter GDInstructionState_2 GDInstructionState
GDInstructionState_2__clinit :: proc() -> i64 { return 0; }
GDInstructionState_2__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDInstructionState_2__new_9 :: proc(p_jouter: i64, p_c_url: i64, p_c_method: i64, p_c_contentType: i64, p_c_body: i64, p_c_token: i64, p_c_result: i64, p_c_continuation: i64, p_c_error: i64) -> i64 {
    Runnable__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDInstructionState_2, jsize_GDInstructionState_2);
    GDInstructionState_2__uset_jouter(this, p_jouter);
    GDInstructionState_2__uset_c_url(this, p_c_url);
    GDInstructionState_2__uset_c_method(this, p_c_method);
    GDInstructionState_2__uset_c_contentType(this, p_c_contentType);
    GDInstructionState_2__uset_c_body(this, p_c_body);
    GDInstructionState_2__uset_c_token(this, p_c_token);
    GDInstructionState_2__uset_c_result(this, p_c_result);
    GDInstructionState_2__uset_c_continuation(this, p_c_continuation);
    GDInstructionState_2__uset_c_error(this, p_c_error);
    Runnable__init_0(this);
    if jexc != 0 { return 0; }
    GDInstructionState_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDInstructionState_2__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
                jtry_78: {
                    l_connection: i64 = jr_own(jm_openConnection_0((jx(URL__new_1(GDInstructionState_2__uget_c_url(this))) or_break jtry_78))); defer jr_ldrop(&l_connection);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_78; }
                    jfin_80: {
                    jtry_80: {
                        jm_setConnectTimeout_1(l_connection, 10000);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_80; }
                        jm_setReadTimeout_1(l_connection, 15000);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_80; }
                        jm_setRequestMethod_1(l_connection, (jr_str("GET") if jt(jb((jx(jm_length_0(GDInstructionState_2__uget_c_method(this))) or_break jtry_80) == 0)) else GDInstructionState_2__uget_c_method(this)));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_80; }
                        jm_setRequestProperty_2(l_connection, jr_str("Content-Type"), (jr_str("application/x-www-form-urlencoded") if jt(jb((jx(jm_length_0(GDInstructionState_2__uget_c_contentType(this))) or_break jtry_80) == 0)) else GDInstructionState_2__uget_c_contentType(this)));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_80; }
                        if jr_tv(jt(jb(jt(jb((jx(jm_length_0(GDInstructionState_2__uget_c_body(this))) or_break jtry_80) != 0)) && jt(jnot((jx(jm_equalsIgnoreCase_1(jr_str("GET"), (jx(jm_getRequestMethod_0(l_connection)) or_break jtry_80))) or_break jtry_80))))), jfm) {
                            jm_setDoOutput_1(l_connection, 1);
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_80; }
                            l_output: i64 = jr_own(jm_getOutputStream_0(l_connection)); defer jr_ldrop(&l_output);
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_80; }
                            jfin_82: {
                            jtry_82: {
                                jr_writeArray(l_output, (jx(jm_getBytes_1(GDInstructionState_2__uget_c_body(this), jr_str("UTF-8"))) or_break jtry_82));
                                jr_tpop(jfm);
                                if jexc != 0 { break jtry_82; }
                            }
                            }
                            if true {
                                jsave_82 := jr_excTake(); defer jr_ldrop(&jsave_82); jr_tpop(jfm);
                                jm_close_0(l_output);
                                jr_tpop(jfm);
                                if jexc != 0 { break jtry_80; }
                                if jexc == 0 { jexc = jsave_82; jsave_82 = 0; }
                            }
                            if jexc != 0 { break jtry_80; }
                        }
                        l_input: i64 = jr_own(jm_getInputStream_0(l_connection)); defer jr_ldrop(&l_input);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_80; }
                        jfin_84: {
                        jtry_84: {
                            l_data: i64 = jr_own(ByteArrayOutputStream__new_0()); defer jr_ldrop(&l_data);
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_84; }
                            l_buffer: i64 = jr_own(jr_newArray(4096)); defer jr_ldrop(&l_buffer);
                            jr_tpop(jfm);
                            l_length: i64 = 0;
                            for jr_tv(jt(jb((jasg(&l_length, (jx(jm_read_1(l_input, l_buffer)) or_break jtry_84))) != (-1))), jfm) {
                                jm_write_3(l_data, l_buffer, 0, l_length);
                                jr_tpop(jfm);
                                if jexc != 0 { break jtry_84; }
                            }
                            jm_add_1(jgetf_responses(GDInstructionState_2__uget_jouter(this)), (jx(Response__new_4(GDInstructionState_2__uget_c_token(this), GDInstructionState_2__uget_c_result(this), (jx(jm_toString_1(l_data, jr_str("UTF-8"))) or_break jtry_84), GDInstructionState_2__uget_c_continuation(this))) or_break jtry_84));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_84; }
                        }
                        }
                        if true {
                            jsave_84 := jr_excTake(); defer jr_ldrop(&jsave_84); jr_tpop(jfm);
                            jm_close_0(l_input);
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_80; }
                            if jexc == 0 { jexc = jsave_84; jsave_84 = 0; }
                        }
                        if jexc != 0 { break jtry_80; }
                    }
                    }
                    if true {
                        jsave_80 := jr_excTake(); defer jr_ldrop(&jsave_80); jr_tpop(jfm);
                        jm_disconnect_0(l_connection);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_78; }
                        if jexc == 0 { jexc = jsave_80; jsave_80 = 0; }
                    }
                    if jexc != 0 { break jtry_78; }
                }
                if jexc != 0 && (jr_catch(jcid_Exception)) {
                    l_problem: i64 = jr_excTake(); defer jr_ldrop(&l_problem); jr_tpop(jfm);
                    jm_add_1(jgetf_responses(GDInstructionState_2__uget_jouter(this)), (jx(Response__new_4(GDInstructionState_2__uget_c_token(this), GDInstructionState_2__uget_c_error(this), (jx(jm_toString_0(l_problem)) or_break jbody), GDInstructionState_2__uget_c_continuation(this))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jexc != 0 { return 0; }
    }
    return 0;
}

