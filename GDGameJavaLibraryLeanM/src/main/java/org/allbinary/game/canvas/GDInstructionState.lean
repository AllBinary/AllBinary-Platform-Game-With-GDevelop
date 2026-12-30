-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDInstructionState

def jfields (this : JV) : JM JV := do
    JR.setField this "dialogue" (<- JR.new "GDDialogueTree" #[])
    JR.setField this "layerManager" (<- JR.callStatic "AllBinaryGameLayerManager" "getNullInstance_0" #[])
    JR.setField this "variables" (<- JR.new "GDInstructionVariables" #[])
    JR.setField this "quests" (<- JR.new "GDQuestUI" #[])
    JR.setField this "layerTimeScale" (<- JR.new "HashMap" #[])
    JR.setField this "cameraZooms" (<- JR.new "HashMap" #[])
    JR.setField this "dungeonLayers" (<- JR.new "HashSet" #[])
    JR.setField this "cameraAngles" (<- JR.new "HashMap" #[])
    JR.setField this "cameraX" (<- JR.new "HashMap" #[])
    JR.setField this "cameraY" (<- JR.new "HashMap" #[])
    JR.setField this "originalColors" (<- JR.new "WeakHashMap" #[])
    JR.setField this "effects" (<- JR.new "WeakHashMap" #[])
    JR.setField this "storage" (<- JR.new "HashMap" #[])
    JR.setField this "down" (<- JR.new "HashSet" #[])
    JR.setField this "pressed" (<- JR.new "HashSet" #[])
    JR.setField this "released" (<- JR.new "HashSet" #[])
    JR.setField this "releasedControllers" (<- JR.new "HashSet" #[])
    JR.setField this "voiceRecognition" (<- JR.new "GDVoiceRecognition" #[])
    JR.setField this "controllerPresses" (<- JR.new "HashMap" #[])
    JR.setField this "controllerReleases" (<- JR.new "HashMap" #[])
    JR.setField this "heldButtons" (<- JR.new "HashMap" #[])
    JR.setField this "controllerDown" (<- JR.new "HashMap" #[])
    JR.setField this "fades" (<- JR.new "ArrayList" #[])
    JR.setField this "responses" (<- JR.new "ConcurrentLinkedQueue" #[])
    JR.setField this "heldEvents" (<- JR.new "HashSet" #[])
    JR.setField this "attracted" (<- JR.new "WeakHashMap" #[])
    JR.setField this "curves" (<- JR.new "GDCurvePath" #[])
    JR.setField this "swipe" (<- JR.new "GDInstructionState_Swipe" #[])
    JR.setField this "objectSwipe" (<- JR.new "GDInstructionState_Swipe" #[])
    JR.setField this "touchStarts" (<- JR.new "ArrayList" #[])
    JR.setField this "touchEnds" (<- JR.new "HashSet" #[])
    JR.setField this "layerListMap" (<- JR.new "HashMap" #[])
    JR.setField this "touchPoints" (<- JR.new "HashMap" #[])
    JR.setField this "structureStrings" (<- JR.new "HashMap" #[])
    JR.setField this "clickedObject" (JV.str "")
    JR.setField this "pressedPoints" (<- JR.new "HashMap" #[])
    JR.setField this "clickStarts" (<- JR.new "ArrayList" #[])
    JR.setField this "clickEnds" (<- JR.new "ArrayList" #[])
    JR.setField this "layersVisible" (<- JR.new "HashMap" #[])
    JR.setField this "disabledBehaviors" (<- JR.new "WeakHashMap" #[])
    JR.setField this "bombCandidates" (<- JR.new "ArrayList" #[])
    JR.setField this "stacks" (<- JR.new "WeakHashMap" #[])
    JR.setField this "flipNames" (<- JR.new "WeakHashMap" #[])
    JR.setField this "spritePoints" (<- JR.new "HashMap" #[])
    JR.setField this "reflections" (<- JR.new "WeakHashMap" #[])
    JR.setField this "pressedButton" (JR.asI (JV.int 1))
    JR.setField this "selectorStart" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "switches" (<- JR.new "WeakHashMap" #[])
    JR.setField this "previousSwitches" (<- JR.new "WeakHashMap" #[])
    JR.setField this "selectedTool" (JV.str "None")
    JR.setField this "shadows" (<- JR.new "HashMap" #[])
    JR.setField this "panelControls" (<- JR.new "GDPanelControls" #[])
    JR.setField this "eventForces" (<- JR.new "GDEventForces" #[])
    JR.setField this "joystickPads" (<- JR.new "HashMap" #[])
    JR.setField this "stickAngles" (<- JR.new "HashMap" #[])
    JR.setField this "touchSticks" (<- JR.new "HashMap" #[])
    JR.setField this "idlePoint" (<- JR.new "GPoint" #[(JV.int 0), (JV.int 0), (JV.int 0)])
    JR.setField this "dialogs" (<- JR.new "GDSettingsDialog_Values" #[])
    JR.setField this "titleClicks" (<- JR.new "HashMap" #[])
    JR.setField this "orbits" (<- JR.new "WeakHashMap" #[])
    JR.setField this "sceneFractions" (<- JR.new "HashMap" #[])
    JR.setField this "eventNumbers" (<- JR.new "HashMap" #[])
    JR.setField this "drags" (<- JR.new "HashMap" #[])
    JR.setField this "dropped" (<- JR.new "HashSet" #[])
    JR.setField this "dragOrigins" (<- JR.new "WeakHashMap" #[])
    JR.setField this "dragReturns" (<- JR.new "HashMap" #[])
    JR.setField this "cancelledDrags" (<- JR.new "HashSet" #[])
    JR.setField this "spawners" (<- JR.new "WeakHashMap" #[])
    JR.setField this "linkMotion" (<- JR.new "WeakHashMap" #[])
    JR.setField this "sliderValues" (<- JR.new "WeakHashMap" #[])
    JR.setField this "sliderMaximum" (<- JR.new "WeakHashMap" #[])
    JR.setField this "viewControls" (<- JR.new "ArrayList" #[])
    JR.setField this "controlPointers" (<- JR.new "HashMap" #[])
    JR.setField this "strokeLayers" (<- JR.new "ArrayList" #[])
    JR.setField this "noise" (<- JR.new "GDNoise2D" #[])
    JR.setField this "fieldPaths" (<- JR.new "WeakHashMap" #[])
    JR.setField this "noiseFrequencies" (<- JR.new "HashMap" #[])
    JR.setField this "noiseOctaves" (<- JR.new "HashMap" #[])
    JR.setField this "noisePersistence" (<- JR.new "HashMap" #[])
    JR.setField this "noiseLacunarity" (<- JR.new "HashMap" #[])
    JR.setField this "relativePointer" (<- JR.new "GDRelativePointer" #[])
    JR.setField this "timeScale" (JR.asD (JV.double 1.0))
    JR.setField this "saves" (<- JR.new "GDSceneSave" #[])
    JR.setField this "flock" (<- JR.new "GDFlock" #[])
    JR.setField this "vibration" (<- JR.new "GDDeviceVibration" #[])
    JR.setField this "objectTimers" (<- JR.new "WeakHashMap" #[])
    JR.setField this "tweens" (<- JR.new "GDPositionTweens" #[])
    JR.setField this "cursorSampleFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "deferred" (<- JR.new "ArrayList" #[])
    JR.setField this "timerStarts" (<- JR.new "HashMap" #[])
    JR.setField this "pausedTimers" (<- JR.new "HashMap" #[])
    JR.setField this "layerRemainders" (<- JR.new "HashMap" #[])
    JR.setField this "layerDeltas" (<- JR.new "HashMap" #[])
    JR.setField this "frameTimes" (<- JR.new "ArrayDeque" #[])
    JR.setField this "lights" (<- JR.new "GDLightMap" #[])
    JR.setField this "topDown" (<- JR.new "GDTopDownMotion" #[])
    JR.setField this "roomCamera" (<- JR.new "GDRoomCamera" #[])
    JR.setField this "unitSelection" (<- JR.new "GDRtsSelection" #[])
    JR.setField this "sliderNumbers" (<- JR.new "HashMap" #[])
    JR.setField this "paths" (<- JR.new "GDPathMotion" #[])
    JR.setField this "navigation" (<- JR.new "GDPathMotion" #[])
    JR.setField this "flashes" (<- JR.new "WeakHashMap" #[])
    JR.setField this "platforms" (<- JR.new "GDPlatformMotion" #[])
    JR.setField this "hedgehog" (<- JR.new "GDHedgehogMotion" #[])
    JR.setField this "worlds" (<- JR.new "ArrayList" #[(JV.int 1)])
    JR.setField this "jointConnectors" (<- JR.new "WeakHashMap" #[])
    JR.setField this "worldImages" (<- JR.new "HashMap" #[])
    JR.setField this "followedViews" (<- JR.new "HashMap" #[])
    JR.setField this "followLimits" (<- JR.new "HashMap" #[])
    JR.setField this "controllerNames" (<- JR.new "HashMap" #[])
    JR.setField this "controllerButtons" (<- JR.new "HashMap" #[])
    JR.setField this "lastButtonIds" (<- JR.new "HashMap" #[])
    JR.setField this "stickPositions" (<- JR.new "HashMap" #[])
    JR.setField this "releasedGroups" (<- JR.new "HashMap" #[])
    JR.setField this "linkedPresses" (<- JR.new "ArrayDeque" #[])
    JR.setField this "nearestByNode" (<- JR.new "HashMap" #[])
    JR.setField this "instanceRandom" (<- JR.new "Random" #[])
    JR.setField this "instancePicks" (<- JR.new "HashMap" #[])
    JR.setField this "oscillations" (<- JR.new "WeakHashMap" #[])
    JR.setField this "attachments" (<- JR.new "WeakHashMap" #[])
    JR.setField this "depthOffsets" (<- JR.new "HashMap" #[])
    JR.setField this "creationDepths" (<- JR.new "HashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDInstructionState" "orientationSource" (<- JR.new "GDInstructionState_OrientationSource" #[])
    JR.setStatic "GDInstructionState" "NO_PHYSICS_POINTER" (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
    pure JV.null


def m_cameraZoom_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- (do let jmap := (<- JR.getField this "cameraZooms"); let ja : Array JV := #[l_layer, (JV.double 1.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))


def m_setCameraZoom_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_zoom : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (<- JR.cand (<- JR.gt l_zoom (JV.double 0.0)) (do pure (<- JR.callStatic "Double" "isFinite_1" #[l_zoom]))) then
        let _ := (<- JR.call (<- JR.getField this "cameraZooms") "put_2" #[l_layer, l_zoom])
        if JR.truth (<- JR.call (<- JR.getField this "dungeonLayers") "contains_1" #[l_layer]) then
            let _ := (<- JR.call this "projectView_3" #[l_layer, (<- JR.call this "cameraLeft_1" #[l_layer]), (<- JR.call this "cameraTop_1" #[l_layer])])
            pure ()
        pure ()
    pure JV.null


def m_copyCameraAngle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_destination : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "cameraAngles") "put_2" #[l_destination, (<- (do let jmap := (<- JR.getField this "cameraAngles"); let ja : Array JV := #[l_source, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])
    pure JV.null


def m_cameraLeft_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asI (<- (do let jmap := (<- JR.getField this "cameraX"); let ja : Array JV := #[l_layer, (JV.int 0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))


def m_cameraTop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asI (<- (do let jmap := (<- JR.getField this "cameraY"); let ja : Array JV := #[l_layer, (JV.int 0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))


def m_installVoiceRecognition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_service : JV := (JR.arg jargs 0)
    JR.setField this "voiceRecognition" l_service
    pure JV.null


def m_firstMatch_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.asI (JR.arg jargs 0))
    let mut l_active : JV := (JR.arg jargs 1)
    if JR.truth l_active then
        return (<- JR.call (<- JR.getField this "heldEvents") "add_1" #[l_event])
    let _ := (<- JR.call (<- JR.getField this "heldEvents") "remove_1" #[l_event])
    return (JV.bool false)


def m_booleanArgument_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    let mut l_numbers : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_values JV.null) (do pure (<- JR.lt l_index (<- JR.alen l_values)))) (do pure (<- JR.ne (<- JR.aget l_values l_index) JV.null))) then
        let mut l_value : JV := (<- JR.call (<- JR.aget l_values l_index) "toString_0" #[])
        return (<- JR.cor (<- JR.cor (<- JR.callStatic "Boolean" "parseBoolean_1" #[l_value]) (do pure (<- JR.call (JV.str "1") "equals_1" #[l_value]))) (do pure (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[l_value])))
    return (<- JR.cand (<- JR.cand (<- JR.ne l_numbers JV.null) (do pure (<- JR.lt l_index (<- JR.alen l_numbers)))) (do pure (<- JR.ne (<- JR.aget l_numbers l_index) (JV.int 0))))


def m_swipePoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expression : JV := (JR.arg jargs 0)
    return (JR.asI (JR.toI (<- JR.call (<- JR.getField this "objectSwipe") "measure_1" #[l_expression])))


def m_layerVisible_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (<- (do let jmap := (<- JR.getField this "layersVisible"); let ja : Array JV := #[l_name, (JV.bool true)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))


def m_setLayerVisible_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_visible : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "layersVisible") "put_2" #[l_name, l_visible])
    pure JV.null


def m_initiallyHidden_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- (do let jmap := (<- JR.getField this "layersVisible"); let ja : Array JV := #[l_name, (JV.bool false)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "putIfAbsent_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then JR.call jmap "put_2" ja else pure jv))
    pure JV.null


def m_inside_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    return (<- JR.call this "inside_3" #[l_layer, (<- JR.call this "groupCoordinate_3" #[l_layer, (<- JR.call l_point "getX_0" #[]), (JV.bool true)]), (<- JR.call this "groupCoordinate_3" #[l_layer, (<- JR.call l_point "getY_0" #[]), (JV.bool false)])])


def m_inside_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call this "layerVisible_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")])) then
        return (JV.bool false)
    if JR.truth (<- JR.call l_layer "hasPathOrigin_0" #[]) then
        return (<- JR.call l_layer "pathContains_2" #[l_x, l_y])
    return (<- JR.call (<- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[]) "isInside_6" #[(<- JR.call l_layer "getXP_0" #[]), (<- JR.call l_layer "hitTop_0" #[]), (<- JR.call l_layer "getX2_0" #[]), (<- JR.call l_layer "hitBottom_0" #[]), (<- JR.call l_layer "sliderCoordinate_3" #[l_x, l_y, (JV.bool true)]), (<- JR.call l_layer "sliderCoordinate_3" #[l_x, l_y, (JV.bool false)])])


def m_enableBehavior_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_enabled : JV := (JR.arg jargs 2)
    if JR.truth l_enabled then
        if JR.truth (<- JR.call (<- JR.getField this "disabledBehaviors") "containsKey_1" #[l_layer]) then
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "disabledBehaviors") "get_1" #[l_layer]) "remove_1" #[l_behavior])
            pure ()
        pure ()
    else
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "disabledBehaviors") "containsKey_1" #[l_layer])) then
            let _ := (<- JR.call (<- JR.getField this "disabledBehaviors") "put_2" #[l_layer, (<- JR.new "HashSet" #[])])
            pure ()
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "disabledBehaviors") "get_1" #[l_layer]) "add_1" #[l_behavior])
        pure ()
    pure JV.null


def m_initializeBombPlayer_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_id : JV := (JR.asD (JR.arg jargs 2))
    let mut l_capacity : JV := (JR.asD (JR.arg jargs 3))
    let mut l_range : JV := (JR.asD (JR.arg jargs 4))
    let mut l_bombKey : JV := (JR.arg jargs 5)
    let mut l_prefix : JV := (<- JR.concat (<- JR.concat (JV.str "__behavior.") l_behavior) (JV.str "."))
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat l_prefix (JV.str "Id")), l_id])
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat l_prefix (JV.str "InitialBombCapacity")), l_capacity])
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat l_prefix (JV.str "InitialBombRange")), l_range])
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat l_prefix (JV.str "BombCapacity")), l_capacity])
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat l_prefix (JV.str "BombRange")), l_range])
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat l_prefix (JV.str "IsDead")), (JV.bool false)])
    if JR.truth (JR.not (<- JR.call l_bombKey "isEmpty_0" #[])) then
        let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (JV.str "Keys.Bomb"), l_bombKey])
        pure ()
    pure JV.null


def m_enabled_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    return (<- JR.cor (JR.not (<- JR.call (<- JR.getField this "disabledBehaviors") "containsKey_1" #[l_layer])) (do pure (JR.not (<- JR.call (<- JR.call (<- JR.getField this "disabledBehaviors") "get_1" #[l_layer]) "contains_1" #[l_behavior]))))


def m_stack_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "stacks") "containsKey_1" #[l_owner])) then
        let _ := (<- JR.call (<- JR.getField this "stacks") "put_2" #[l_owner, (<- JR.new "ArrayList" #[])])
        pure ()
    let mut l_stack : JV := (<- JR.call (<- JR.getField this "stacks") "get_1" #[l_owner])
    if true then
        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call l_stack "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_i (JV.int 0))) then break
            if JR.truth (<- JR.call (<- JR.call l_stack "get_1" #[l_i]) "isDestroyed_0" #[]) then
                let _ := (<- JR.call l_stack "remove_1" #[l_i])
                pure ()
            l_i := (JR.dec l_i)
            pure ()
        pure ()
    return l_stack


def m_configureFlip_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_front : JV := (JR.arg jargs 1)
    let mut l_back : JV := (JR.arg jargs 2)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "flipNames") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "flipNames") "put_2" #[l_layer, (<- JR.arrayOf "L" #[l_front, l_back])])
        pure ()
    pure JV.null


def m_flipped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.call (<- JR.getField this "flipNames") "containsKey_1" #[l_layer]) (do pure (<- JR.call (<- JR.aget (<- JR.call (<- JR.getField this "flipNames") "get_1" #[l_layer]) (JV.int 1)) "equals_1" #[(<- JR.call (<- JR.getField l_layer "gdObject") "getAnimationFromIndex_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "animation")])])))


def m_flip_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_back : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "flipNames") "containsKey_1" #[l_layer]) then
        let mut l_name : JV := (<- JR.aget (<- JR.call (<- JR.getField this "flipNames") "get_1" #[l_layer]) (<- JR.cond l_back (do pure (JV.int 1)) (do pure (JV.int 0))))
        if JR.truth (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimation_1" #[(<- JR.call (<- JR.getField l_layer "gdObject") "getAnimation_1" #[l_name])]) then
            let _ := (<- JR.call l_layer "resetAnimation_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_needsSpritePoints_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "spritePoints") "isEmpty_0" #[])


def m_registerPoint_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_animation : JV := (JR.asI (JR.arg jargs 1))
    let mut l_point : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.call this "registerPoint_7" #[l_name, l_animation, l_point, l_x, l_y, (JV.int 0), (JV.int 0)])
    pure JV.null


def m_registerPoint_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_animation : JV := (JR.asI (JR.arg jargs 1))
    let mut l_point : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_originX : JV := (JR.asI (JR.arg jargs 5))
    let mut l_originY : JV := (JR.asI (JR.arg jargs 6))
    let _ := (<- JR.call (<- JR.getField this "spritePoints") "put_2" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat l_name (JV.str "/")) l_animation) (JV.str "/")) l_point), (<- JR.arrayOf "I" #[l_x, l_y, l_originX, l_originY])])
    pure JV.null


def m_hasOffsetOrigin_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_xy : JV := (<- JR.call (<- JR.getField this "spritePoints") "get_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField l_anyType "name") (JV.str "/")) (<- JR.getField l_anyType "animation")) (JV.str "/")) l_point)])
    return (<- JR.cand (<- JR.ne l_xy JV.null) (do pure ((<- JR.cor (<- JR.ne (<- JR.aget l_xy (JV.int 2)) (JV.int 0)) (do pure (<- JR.ne (<- JR.aget l_xy (JV.int 3)) (JV.int 0)))))))


def m_spriteWorldPoint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_horizontal : JV := (JR.arg jargs 2)
    let mut l_xy : JV := (<- JR.call (<- JR.getField this "spritePoints") "get_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField l_anyType "name") (JV.str "/")) (<- JR.getField l_anyType "animation")) (JV.str "/")) l_point)])
    let mut l_base : JV := (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.call l_anyType "X_0" #[])) (do pure (<- JR.call l_anyType "Y_0" #[]))))
    if JR.truth (<- JR.eq l_xy JV.null) then
        return (JR.asI l_base)
    let mut l_x : JV := (JR.asD (JR.toD (<- JR.mul (JR.toF ((<- JR.sub (<- JR.aget l_xy (JV.int 0)) (<- JR.aget l_xy (JV.int 2))))) (<- JR.getField l_anyType "scaleX"))))
    let mut l_y : JV := (JR.asD (JR.toD (<- JR.mul (JR.toF ((<- JR.sub (<- JR.aget l_xy (JV.int 1)) (<- JR.aget l_xy (JV.int 3))))) (<- JR.getField l_anyType "scaleY"))))
    let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call l_anyType "Angle_0" #[])]))
    let mut l_offset : JV := (JR.asD (<- JR.cond l_horizontal (do pure (<- JR.sub (<- JR.mul l_x (<- JR.callStatic "Math" "cos_1" #[l_angle])) (<- JR.mul l_y (<- JR.callStatic "Math" "sin_1" #[l_angle])))) (do pure (<- JR.add (<- JR.mul l_x (<- JR.callStatic "Math" "sin_1" #[l_angle])) (<- JR.mul l_y (<- JR.callStatic "Math" "cos_1" #[l_angle]))))))
    return (JR.asI (<- JR.add l_base (JR.toI (<- JR.callStatic "Math" "round_1" #[l_offset]))))


def m_pointOffset_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_axis : JV := (JR.asI (JR.arg jargs 2))
    let mut l_fallback : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (<- JR.call (<- JR.getField this "spritePoints") "isEmpty_0" #[]) then
        return (JR.asI l_fallback)
    let mut l_key : JV := (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField (<- JR.getField l_layer "gdObject") "name") (JV.str "/")) (<- JR.getField (<- JR.getField l_layer "gdObject") "animation")) (JV.str "/")) l_point)
    return (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "spritePoints") "containsKey_1" #[l_key]) (do pure (<- JR.aget (<- JR.call (<- JR.getField this "spritePoints") "get_1" #[l_key]) l_axis)) (do pure l_fallback)))


def m_pointerDown_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_code : JV := (JR.asI (<- JR.cond (<- JR.call (JV.str "Right") "equalsIgnoreCase_1" #[l_name]) (do pure (JV.int 3)) (do pure (<- JR.cond (<- JR.call (JV.str "Middle") "equalsIgnoreCase_1" #[l_name]) (do pure (JV.int 2)) (do pure (JV.int 1))))))
    return (<- JR.cand (<- JR.call this "pointerDown_0" #[]) (do pure (<- JR.eq (<- JR.getField this "pressedButton") l_code)))


def m_pressNumber_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.getField this "pressNumber"))


def m_touchBeganOnSide_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_left : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    for jeach0 in (<- JR.elements (<- JR.getField this "touchStarts")) do
        let mut l_id : JV := jeach0
        if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "pressedPoints") "containsKey_1" #[l_id]) (do pure (<- JR.eq ((<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_id]) "getX_0" #[]) (<- JR.div l_width (JV.int 2)))) l_left))) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_pointerDown_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.not (<- JR.call (<- JR.getField this "pressedPoints") "isEmpty_0" #[]))


def m_randomIndex_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "randomIndex"))


def m_chooseRandom_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_visibility : JV := (JR.asI (JR.arg jargs 1))
    let mut l_count : JV := (JR.asI (JV.int 0))
    JR.setField this "randomIndex" (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        let mut jfor1 := true
        repeat
            if !jfor1 then
                l_index := (JR.inc l_index)
                pure ()
            jfor1 := false
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_index])
            if JR.truth (<- JR.cor (<- JR.call l_layer "isDestroyed_0" #[]) (do pure ((<- JR.cand (<- JR.ne l_visibility (JV.int 0)) (do pure (<- JR.ne ((<- JR.gt l_visibility (JV.int 0))) (<- JR.call l_layer "isVisible_0" #[]))))))) then
                continue
            l_count := (JR.inc l_count)
            if JR.truth (<- JR.lt (<- JR.mul (<- JR.callStatic "Math" "random_0" #[]) (JR.toD l_count)) (JV.double 1.0)) then
                JR.setField this "randomIndex" (JR.asI l_index)
                pure ()
            pure ()
        pure ()
    return (<- JR.gt l_count (JV.int 0))


def m_pressedCenter_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objects : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_fallback : JV := (JR.asI (JR.arg jargs 2))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_objects "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_objects "get_1" #[l_index])
            if JR.truth (<- JR.call this "pressing_1" #[l_layer]) then
                return (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[])) (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[]))))
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JR.asI l_fallback)


def m_startingSelectors_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cand (<- JR.ge (<- JR.getField this "selectorStart") (JV.long 0)) (do pure (<- JR.eq (<- JR.getField this "selectorStart") (<- JR.getField this "frameIndex"))))


def m_updateSelector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.lt (<- JR.getField this "selectorStart") (JV.long 0)) then
        JR.setField this "selectorStart" (JR.asJ (<- JR.getField this "frameIndex"))
        pure ()
    JR.setField (<- JR.getField l_layer "selector") "chosen" (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField this "clickEnds") "size_0" #[]))) then break
            let mut l_point : JV := (<- JR.call (<- JR.getField this "clickEnds") "get_1" #[l_index])
            if JR.truth (<- JR.cand (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "clickStarts") "get_1" #[l_index])]) (do pure (<- JR.call this "inside_2" #[l_layer, l_point]))) then
                let _ := (<- JR.call (<- JR.getField l_layer "selector") "click_2" #[(<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.call l_layer "getXP_0" #[])), (<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.call l_layer "getYP_0" #[]))])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_pressingAny_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objects : JV := (JR.arg jargs 0)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_objects "size_0" #[]))) then break
            if JR.truth (<- JR.call this "pressing_1" #[(<- JR.call l_objects "get_1" #[l_i])]) then
                return (JV.bool true)
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (JV.bool false)


def m_hasPointerInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cor (JR.not (<- JR.call (<- JR.getField this "pressedPoints") "isEmpty_0" #[])) (do pure (JR.not (<- JR.call (<- JR.getField this "clickEnds") "isEmpty_0" #[]))))


def m_updateSwitch_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_initial : JV := (JR.arg jargs 1)
    let mut l_value : JV := (<- (do let jmap := (<- JR.getField this "switches"); let ja : Array JV := #[l_layer, l_initial]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))
    let _ := (<- JR.call (<- JR.getField this "previousSwitches") "put_2" #[l_layer, l_value])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "switches") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call this "setSwitch_2" #[l_layer, l_value])
        pure ()
    if JR.truth (<- JR.call this "clicked_1" #[l_layer]) then
        let _ := (<- JR.call this "setSwitch_2" #[l_layer, (JR.not l_value)])
        pure ()
    pure JV.null


def m_setSwitch_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_checked : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "switches") "put_2" #[l_layer, l_checked])
    if JR.truth (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimation_1" #[(<- JR.call (<- JR.getField l_layer "gdObject") "getAnimationFromIndex_1" #[(<- JR.cond l_checked (do pure (JV.int 1)) (do pure (JV.int 0)))])]) then
        let _ := (<- JR.call l_layer "resetAnimation_0" #[])
        pure ()
    pure JV.null


def m_checked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- (do let jmap := (<- JR.getField this "switches"); let ja : Array JV := #[l_layer, (JV.bool false)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))


def m_justSwitched_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.eq (<- JR.call this "checked_1" #[l_layer]) l_value) (do pure (<- JR.ne (<- (do let jmap := (<- JR.getField this "previousSwitches"); let ja : Array JV := #[l_layer, (JV.bool false)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)) l_value)))


def m_registerTouchStick_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_identifier : JV := (JR.arg jargs 1)
    let mut l_layers : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "touchSticks") "put_2" #[(<- JR.concat (<- JR.concat l_player (JV.str ":")) l_identifier), l_layers])
    pure JV.null


def m_touchStick_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_identifier : JV := (JR.arg jargs 1)
    let mut l_angle : JV := (JR.arg jargs 2)
    let mut l_layers : JV := (<- JR.call (<- JR.getField this "touchSticks") "get_1" #[(<- JR.concat (<- JR.concat l_player (JV.str ":")) l_identifier)])
    if JR.truth (<- JR.cor (<- JR.eq l_layers JV.null) (do pure (<- JR.eq (<- JR.call l_layers "size_0" #[]) (JV.int 0)))) then
        return (JR.asD (JV.double 0.0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_index])
            if JR.truth (<- JR.ne (<- JR.call this "stickPosition_1" #[l_layer]) (<- JR.getField this "idlePoint")) then
                return (JR.asD (<- JR.call this "joystick_2" #[l_layer, l_angle]))
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JR.asD (<- JR.cond l_angle (do pure (<- JR.call this "joystick_2" #[(<- JR.call l_layers "get_1" #[(JV.int 0)]), (JV.bool true)])) (do pure (JV.int 0))))


def m_stickPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    for jeach1 in (<- JR.elements (<- JR.call (<- JR.getField this "pressedPoints") "keySet_0" #[])) do
        let mut l_id : JV := jeach1
        if JR.truth (<- JR.cand (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_id])]) (do pure (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_id]))) then
            return (<- JR.call (<- JR.getField this "touchPoints") "get_1" #[l_id])
        pure ()
    return (<- JR.getField this "idlePoint")


def m_joystick_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.arg jargs 1)
    let mut l_point : JV := (<- JR.call this "stickPosition_1" #[l_layer])
    if JR.truth (<- JR.eq l_point (<- JR.getField this "idlePoint")) then
        return (JR.asD (<- JR.cond l_angle (do pure (<- (do let jmap := (<- JR.getField this "stickAngles"); let ja : Array JV := #[l_layer, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))) (do pure (JV.int 0))))
    let mut l_x : JV := (JR.asD (<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[])))
    let mut l_y : JV := (JR.asD (<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[])))
    let mut l_radius : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.mul (<- JR.callStatic "Math" "min_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "width"), (<- JR.getField (<- JR.getField l_layer "gdObject") "height")]) (JV.double 0.5))]))
    if JR.truth (<- JR.cor (<- JR.ne l_x (JV.double 0.0)) (do pure (<- JR.ne l_y (JV.double 0.0)))) then
        let _ := (<- JR.call (<- JR.getField this "stickAngles") "put_2" #[l_layer, (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_y, l_x])])])
        pure ()
    return (JR.asD (<- JR.cond l_angle (do pure (<- (do let jmap := (<- JR.getField this "stickAngles"); let ja : Array JV := #[l_layer, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))) (do pure (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.div (<- JR.callStatic "Math" "hypot_2" #[l_x, l_y]) l_radius)]))))


def m_activateJoystick_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_pad : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "joystickPads") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "joystickPads") "put_2" #[l_layer, (<- JR.call l_pad "create_4" #[this, (<- JR.call l_layer "getXP_0" #[]), (<- JR.call l_layer "getYP_0" #[]), (<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")])])
        pure ()
    let mut l_handle : JV := (<- JR.call (<- JR.getField this "joystickPads") "get_1" #[l_layer])
    let mut l_radians : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call this "joystick_2" #[l_layer, (JV.bool true)])]))
    let mut l_distance : JV := (JR.asD (<- JR.mul (<- JR.mul (<- JR.call this "joystick_2" #[l_layer, (JV.bool false)]) (<- JR.callStatic "Math" "min_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "width"), (<- JR.getField (<- JR.getField l_layer "gdObject") "height")])) (JV.double 0.5)))
    let mut l_x : JV := (JR.asI (<- JR.add (<- JR.sub (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[]) (<- JR.div (<- JR.getField (<- JR.getField l_handle "gdObject") "width") (JV.int 2))) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_distance (<- JR.callStatic "Math" "cos_1" #[l_radians]))]))))
    let mut l_y : JV := (JR.asI (<- JR.add (<- JR.sub (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[]) (<- JR.div (<- JR.getField (<- JR.getField l_handle "gdObject") "height") (JV.int 2))) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_distance (<- JR.callStatic "Math" "sin_1" #[l_radians]))]))))
    let _ := (<- JR.call l_handle "setPosition_3" #[l_x, l_y, (<- JR.add (<- JR.call l_layer "getZP_0" #[]) (JV.int 1))])
    let _ := (<- JR.call l_handle "updateGDObject_1" #[(JV.int 0)])
    pure JV.null


def m_pressingX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    for jeach2 in (<- JR.elements (<- JR.call (<- JR.getField this "pressedPoints") "keySet_0" #[])) do
        let mut l_id : JV := jeach2
        if JR.truth (<- JR.cand (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_id])]) (do pure (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_id]))) then
            let mut l_point : JV := (<- JR.call (<- JR.getField this "touchPoints") "get_1" #[l_id])
            return (JR.asI (<- JR.call l_layer "sliderCoordinate_3" #[(<- JR.call l_point "getX_0" #[]), (<- JR.call l_point "getY_0" #[]), (JV.bool true)]))
        pure ()
    return (JR.asI (<- JR.call l_layer "getXP_0" #[]))


def m_pressedOutside_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    for jeach3 in (<- JR.elements (<- JR.call (<- JR.getField this "pressedPoints") "keySet_0" #[])) do
        let mut l_id : JV := jeach3
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_id])]) (do pure (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_id]))) (do pure (JR.not (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "touchPoints") "get_1" #[l_id])])))) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_pressing_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    for jeach4 in (<- JR.elements (<- JR.call (<- JR.getField this "pressedPoints") "keySet_0" #[])) do
        let mut l_id : JV := jeach4
        if JR.truth (<- JR.cand (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_id])]) (do pure (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "touchPoints") "get_1" #[l_id])]))) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_overPointer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    for jeach5 in (<- JR.elements (<- JR.getField this "clickEnds")) do
        let mut l_point : JV := jeach5
        if JR.truth (<- JR.call this "inside_2" #[l_layer, l_point]) then
            return (JV.bool true)
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "clickEnds") "isEmpty_0" #[])) then
        return (JV.bool false)
    return (<- JR.call this "hovered_3" #[l_layer, l_x, l_y])


def m_hovered_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call this "layerVisible_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")])) then
        return (JV.bool false)
    for jeach6 in (<- JR.elements (<- JR.call (<- JR.getField this "touchPoints") "values_0" #[])) do
        let mut l_point : JV := jeach6
        if JR.truth (<- JR.call this "inside_2" #[l_layer, l_point]) then
            return (JV.bool true)
        pure ()
    if JR.truth (<- JR.call l_layer "hasPathOrigin_0" #[]) then
        return (<- JR.call l_layer "pathContains_2" #[l_x, l_y])
    return (<- JR.call (<- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[]) "isInside_6" #[(<- JR.call l_layer "getXP_0" #[]), (<- JR.call l_layer "hitTop_0" #[]), (<- JR.call l_layer "getX2_0" #[]), (<- JR.call l_layer "hitBottom_0" #[]), l_x, l_y])


def m_clickedIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.cand (JR.not (<- JR.call l_layer "isDestroyed_0" #[])) (do pure (<- JR.call this "clicked_1" #[l_layer]))) then
                return (JR.asI l_i)
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (JR.asI (JV.int (-1)))


def m_updateInputFocus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "clickEnds") "isEmpty_0" #[])) then
        let mut l_last : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "clickEnds") "size_0" #[]) (JV.int 1)))
        let mut l_focused : JV := (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.call l_layer "isVisible_0" #[]) (do pure (<- JR.getField l_layer "sceneLayerVisible"))) (do pure (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "clickStarts") "get_1" #[l_last])]))) (do pure (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "clickEnds") "get_1" #[l_last])])))
        let _ := (<- JR.call (<- JR.call (<- JR.call l_layer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "setFocus_1" #[l_focused])
        pure ()
    pure JV.null


def m_insideChoice_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_bounds : JV := (JR.arg jargs 2)
    let mut l_start : JV := (JR.asI (JR.arg jargs 3))
    let mut l_x : JV := (JR.asI (<- JR.mul ((<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.call l_layer "getXP_0" #[]))) (<- JR.aget l_bounds (JV.int 0))))
    let mut l_y : JV := (JR.asI (<- JR.mul ((<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.call l_layer "getYP_0" #[]))) (<- JR.aget l_bounds (JV.int 1))))
    let mut l_width : JV := (JR.asI (<- JR.getField (<- JR.getField l_layer "gdObject") "width"))
    let mut l_height : JV := (JR.asI (<- JR.getField (<- JR.getField l_layer "gdObject") "height"))
    return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (<- JR.mul (<- JR.aget l_bounds l_start) l_width)) (do pure (<- JR.lt l_x (<- JR.mul ((<- JR.add (<- JR.aget l_bounds l_start) (<- JR.aget l_bounds (<- JR.add l_start (JV.int 2))))) l_width)))) (do pure (<- JR.ge l_y (<- JR.mul (<- JR.aget l_bounds (<- JR.add l_start (JV.int 1))) l_height)))) (do pure (<- JR.lt l_y (<- JR.mul ((<- JR.add (<- JR.aget l_bounds (<- JR.add l_start (JV.int 1))) (<- JR.aget l_bounds (<- JR.add l_start (JV.int 3))))) l_height))))


def m_dialogCoordinate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "clickEnds") "isEmpty_0" #[]) then
        return (JR.asI (JV.int (-1)))
    let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "clickEnds") "size_0" #[]) (JV.int 1)))
    let mut l_start : JV := (<- JR.call (<- JR.getField this "clickStarts") "get_1" #[l_index])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt (<- JR.call l_start "getX_0" #[]) (<- JR.call l_layer "getXP_0" #[])) (do pure (<- JR.ge (<- JR.call l_start "getX_0" #[]) (<- JR.call l_layer "getX2_0" #[])))) (do pure (<- JR.lt (<- JR.call l_start "getY_0" #[]) (<- JR.call l_layer "getYP_0" #[])))) (do pure (<- JR.ge (<- JR.call l_start "getY_0" #[]) (<- JR.call l_layer "getY2_0" #[])))) then
        return (JR.asI (JV.int (-1)))
    let mut l_end : JV := (<- JR.call (<- JR.getField this "clickEnds") "get_1" #[l_index])
    return (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.sub (<- JR.call l_end "getX_0" #[]) (<- JR.call l_layer "getXP_0" #[]))) (do pure (<- JR.sub (<- JR.call l_end "getY_0" #[]) (<- JR.call l_layer "getYP_0" #[])))))


def m_titleHit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_bounds : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call this "layerVisible_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")])) then
        return (JR.asI (JV.int (-1)))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "clickEnds") "size_0" #[]))) then break
            if true then
                let mut l_start : JV := (JR.asI (JV.int 2))
                repeat
                    if !(JR.truth (<- JR.lt (<- JR.add l_start (JV.int 3)) (<- JR.alen l_bounds))) then break
                    if JR.truth (<- JR.cand (<- JR.callStatic "GDInstructionState" "insideChoice_4" #[l_layer, (<- JR.call (<- JR.getField this "clickStarts") "get_1" #[l_i]), l_bounds, l_start]) (do pure (<- JR.callStatic "GDInstructionState" "insideChoice_4" #[l_layer, (<- JR.call (<- JR.getField this "clickEnds") "get_1" #[l_i]), l_bounds, l_start]))) then
                        return (JR.asI (<- JR.div ((<- JR.sub l_start (JV.int 2))) (JV.int 4)))
                    l_start := (JR.castLike l_start (<- JR.add l_start (JV.int 4)))
                    pure ()
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (JR.asI (JV.int (-1)))


def m_choiceClicked_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_bounds : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call this "layerVisible_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")])) then
        return (JV.bool false)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "clickEnds") "size_0" #[]))) then break
            if true then
                let mut l_start : JV := (JR.asI (JV.int 2))
                repeat
                    if !(JR.truth (<- JR.lt (<- JR.add l_start (JV.int 3)) (<- JR.alen l_bounds))) then break
                    if JR.truth (<- JR.cand (<- JR.callStatic "GDInstructionState" "insideChoice_4" #[l_layer, (<- JR.call (<- JR.getField this "clickStarts") "get_1" #[l_i]), l_bounds, l_start]) (do pure (<- JR.callStatic "GDInstructionState" "insideChoice_4" #[l_layer, (<- JR.call (<- JR.getField this "clickEnds") "get_1" #[l_i]), l_bounds, l_start]))) then
                        return (JV.bool true)
                    l_start := (JR.castLike l_start (<- JR.add l_start (JV.int 4)))
                    pure ()
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (JV.bool false)


def m_hasDialogueClick_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.not (<- JR.call (<- JR.getField this "clickEnds") "isEmpty_0" #[]))


def m_clicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "clickEnds") "size_0" #[]))) then break
            if JR.truth (<- JR.cand (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "clickStarts") "get_1" #[l_i])]) (do pure (<- JR.call this "inside_2" #[l_layer, (<- JR.call (<- JR.getField this "clickEnds") "get_1" #[l_i])]))) then
                JR.setField this "clickedObject" (<- JR.getField (<- JR.getField l_layer "gdObject") "name")
                return (JV.bool true)
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (JV.bool false)


def m_groupCoordinate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_pixel : JV := (JR.asI (JR.arg jargs 1))
    let mut l_horizontal : JV := (JR.arg jargs 2)
    let mut l_name : JV := (<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "groupCamera")) (do pure (JR.not (<- JR.call (<- JR.getField this "followedViews") "containsKey_1" #[l_name])))) then
        return (JR.asI l_pixel)
    let mut l_util : JV := (<- JR.callStatic "GDUtil" "getInstance_0" #[])
    let mut l_center : JV := (JR.asI (<- JR.div ((<- JR.cond l_horizontal (do pure (<- JR.call l_util "SceneWindowWidth_0" #[])) (do pure (<- JR.call l_util "SceneWindowHeight_0" #[])))) (JV.int 2)))
    return (JR.asI (<- JR.add (<- JR.add (<- JR.call this "projectedOrigin_2" #[l_name, l_horizontal]) l_center) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toD ((<- JR.sub l_pixel l_center))) (<- JR.call this "cameraZoom_1" #[l_name]))]))))


def m_overNamedObjects_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_point : JV := (JR.arg jargs 3)
    let mut l_members : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[l_scene, l_name, l_members])
    if JR.truth (<- JR.call l_members "isEmpty_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[l_game, l_name, l_members])
        pure ()
    for jeach7 in (<- JR.elements l_members) do
        let mut l_item : JV := jeach7
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.call l_item "isDestroyed_0" #[]) (do pure (JR.not (<- JR.call l_item "isVisible_0" #[])))) (do pure (JR.not (<- JR.call this "layerVisible_1" #[(<- JR.getField (<- JR.getField l_item "gdObject") "gdLayerName")])))) then
            continue
        let mut l_x : JV := (JR.asI (<- JR.call this "groupCoordinate_3" #[l_item, (<- JR.call l_point "getX_0" #[]), (JV.bool true)]))
        let mut l_y : JV := (JR.asI (<- JR.call this "groupCoordinate_3" #[l_item, (<- JR.call l_point "getY_0" #[]), (JV.bool false)]))
        if JR.truth (<- JR.ne (<- JR.getField l_item "viewControl") (<- JR.getStatic "GDViewControl" "EMPTY")) then
            if JR.truth (<- JR.call (<- JR.getField l_item "viewControl") "contains_2" #[(<- JR.sub l_x (<- JR.call l_item "getXP_0" #[])), (<- JR.sub l_y (<- JR.call l_item "getYP_0" #[]))]) then
                return (JV.bool true)
            pure ()
        else
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (<- JR.call l_item "getXP_0" #[])) (do pure (<- JR.lt l_x (<- JR.call l_item "getX2_0" #[])))) (do pure (<- JR.ge l_y (<- JR.call l_item "getYP_0" #[])))) (do pure (<- JR.lt l_y (<- JR.call l_item "getY2_0" #[])))) then
                return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_usesGroupCamera_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.getField this "groupCamera") (do pure (<- JR.call (<- JR.getField this "followedViews") "containsKey_1" #[l_layer])))


def m_dragCancelled_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "cancelledDrags") "contains_1" #[l_layer])


def m_cancelDrag_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_easing : JV := (JR.arg jargs 2)
    let mut l_origin : JV := (<- JR.call (<- JR.getField this "dragOrigins") "get_1" #[l_layer])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_origin JV.null) (do pure (<- JR.ne (<- JR.getField l_origin "anyType") (<- JR.getField l_layer "gdObject")))) (do pure (<- JR.call l_layer "isDestroyed_0" #[]))) (do pure (<- JR.call this "dragging_2" #[l_layer, (<- JR.getField l_origin "behavior")]))) (do pure (<- JR.call (<- JR.getField this "dragReturns") "containsKey_1" #[l_layer]))) then
        return JV.null
    let _ := (<- JR.call (<- JR.getField this "tweens") "startPosition_8" #[l_layer, (<- JR.getStatic "GDInstructionState" "RETURN_TWEEN"), (<- JR.getField l_origin "x"), (<- JR.getField l_origin "y"), l_easing, (<- JR.call this "sceneTime_0" #[]), (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_duration]), (JV.bool false)])
    let _ := (<- JR.call this "enableBehavior_3" #[l_layer, (<- JR.getField l_origin "behavior"), (JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "dragReturns") "put_2" #[l_layer, l_origin])
    let _ := (<- JR.call (<- JR.getField this "dragOrigins") "remove_1" #[l_layer])
    pure JV.null


def m_finishDragReturns_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "dragReturns") "isEmpty_0" #[]) then
        return JV.null
    let mut l_layers : JV := (<- JR.call (<- JR.call (<- JR.getField this "dragReturns") "keySet_0" #[]) "iterator_0" #[])
    repeat
        if !(JR.truth (<- JR.call l_layers "hasNext_0" #[])) then break
        let mut l_layer : JV := (<- JR.call l_layers "next_0" #[])
        let mut l_origin : JV := (<- JR.call (<- JR.getField this "dragReturns") "get_1" #[l_layer])
        if JR.truth (<- JR.cor (<- JR.call l_layer "isDestroyed_0" #[]) (do pure (<- JR.ne (<- JR.getField l_layer "gdObject") (<- JR.getField l_origin "anyType")))) then
            let _ := (<- JR.call l_layers "remove_0" #[])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getField this "tweens") "finished_2" #[l_layer, (<- JR.getStatic "GDInstructionState" "RETURN_TWEEN")]) then
                let _ := (<- JR.call this "enableBehavior_3" #[l_layer, (<- JR.getField l_origin "behavior"), (JV.bool true)])
                let _ := (<- JR.call (<- JR.getField this "cancelledDrags") "add_1" #[l_layer])
                let _ := (<- JR.call l_layers "remove_0" #[])
                pure ()
        pure ()
    pure JV.null


def m_dragging_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    for jeach8 in (<- JR.elements (<- JR.call (<- JR.getField this "drags") "values_0" #[])) do
        let mut l_drag : JV := jeach8
        if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField l_drag "layer") l_layer) (do pure (<- JR.call l_behavior "equals_1" #[(<- JR.getField l_drag "behavior")]))) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_dropped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "dropped") "contains_1" #[l_layer])


def m_beginDrag_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_candidates : JV := (JR.arg jargs 1)
    let mut l_behavior : JV := (JR.arg jargs 2)
    let mut l_originX : JV := (JR.asD (JR.arg jargs 3))
    let mut l_originY : JV := (JR.asD (JR.arg jargs 4))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "pressedPoints") "containsKey_1" #[l_id])) then
        return JV.null
    let mut l_point : JV := (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_id])
    let mut l_selected : JV := (JR.asI (<- JR.call this "pickAt_3" #[l_candidates, (<- JR.add (<- JR.call l_point "getX_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[l_originX]))), (<- JR.add (<- JR.call l_point "getY_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[l_originY])))]))
    if JR.truth (<- JR.lt l_selected (JV.int 0)) then
        return JV.null
    let mut l_layer : JV := (<- JR.call l_candidates "get_1" #[l_selected])
    if JR.truth (<- JR.cor (JR.not (<- JR.call this "enabled_2" #[l_layer, l_behavior])) (do pure (JR.not (<- JR.call l_layer "isVisible_0" #[])))) then
        return JV.null
    if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "drags") "containsKey_1" #[l_id]) (do pure (<- JR.gt (<- JR.call (<- JR.getField (<- JR.call (<- JR.getField this "drags") "get_1" #[l_id]) "layer") "getZP_0" #[]) (<- JR.call l_layer "getZP_0" #[])))) then
        return JV.null
    for jeach9 in (<- JR.elements (<- JR.call (<- JR.getField this "drags") "values_0" #[])) do
        let mut l_active : JV := jeach9
        if JR.truth (<- JR.eq (<- JR.getField l_active "layer") l_layer) then
            return JV.null
        pure ()
    let _ := (<- JR.call (<- JR.getField this "dragOrigins") "put_2" #[l_layer, (<- JR.new "GDInstructionState_DragOrigin" #[l_layer, l_behavior])])
    let _ := (<- JR.call (<- JR.getField this "drags") "put_2" #[l_id, (<- JR.new "GDInstructionState_Drag" #[l_layer, l_behavior, (<- JR.call this "groupCoordinate_3" #[l_layer, (<- JR.call l_point "getX_0" #[]), (JV.bool true)]), (<- JR.call this "groupCoordinate_3" #[l_layer, (<- JR.call l_point "getY_0" #[]), (JV.bool false)])])])
    pure JV.null


def m_startTouch_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_point : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "relativePointer") "pressed_2" #[l_id, l_point])
    let _ := (<- JR.call (<- JR.getField this "drags") "remove_1" #[l_id])
    JR.setField this "pressedButton" (JR.asI (<- JR.call (<- JR.callStatic "GDPointer" "getInstance_0" #[]) "latestButton_0" #[]))
    if JR.truth (<- JR.eq (<- JR.getField this "pressedButton") (JV.int 1)) then
        let _ := (<- JR.call this "controlInput_4" #[l_id, l_point, (JV.bool true), (JV.bool false)])
        pure ()
    JR.setField this "pressNumber" (JR.inc (<- JR.getField this "pressNumber"))
    JR.setField this "touchStarted" (JV.bool true)
    if JR.truth (<- JR.eq (<- JR.getField this "pressedButton") (JV.int 1)) then
        let _ := (<- JR.call (<- JR.getField this "swipe") "begin_3" #[l_id, l_point, (<- JR.getField this "sceneMillis")])
        let _ := (<- JR.call (<- JR.getField this "objectSwipe") "begin_3" #[l_id, l_point, (<- JR.getField this "sceneMillis")])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "touchStarts") "add_1" #[l_id])
    let _ := (<- JR.call (<- JR.getField this "pressedPoints") "put_2" #[l_id, l_point])
    let _ := (<- JR.call (<- JR.getField this "touchPoints") "put_2" #[l_id, l_point])
    pure JV.null


def m_moveTouch_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_ended : JV := (JR.arg jargs 2)
    let _ := (<- JR.call this "controlInput_4" #[l_id, l_point, (JV.bool false), l_ended])
    let _ := (<- JR.call (<- JR.getField this "swipe") "move_5" #[l_id, l_point, l_ended, (<- JR.getField this "sceneMillis"), (<- JR.getField this "frameIndex")])
    let _ := (<- JR.call (<- JR.getField this "objectSwipe") "move_5" #[l_id, l_point, l_ended, (<- JR.getField this "sceneMillis"), (<- JR.getField this "frameIndex")])
    if JR.truth (<- JR.call (<- JR.getField this "drags") "containsKey_1" #[l_id]) then
        let mut l_drag : JV := (<- JR.call (<- JR.getField this "drags") "get_1" #[l_id])
        if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField l_drag "layer") "isDestroyed_0" #[])) (do pure (<- JR.call this "enabled_2" #[(<- JR.getField l_drag "layer"), (<- JR.getField l_drag "behavior")]))) then
            let mut l_previous : JV := (<- (do let jmap := (<- JR.getField this "touchPoints"); let ja : Array JV := #[l_id, l_point]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))
            if JR.truth (<- JR.cor (<- JR.cor (JR.not l_ended) (do pure (<- JR.ne (<- JR.call l_previous "getX_0" #[]) (<- JR.call l_point "getX_0" #[])))) (do pure (<- JR.ne (<- JR.call l_previous "getY_0" #[]) (<- JR.call l_point "getY_0" #[])))) then
                let _ := (<- JR.call (<- JR.getField l_drag "layer") "setPosition_3" #[(<- JR.sub (<- JR.call this "groupCoordinate_3" #[(<- JR.getField l_drag "layer"), (<- JR.call l_point "getX_0" #[]), (JV.bool true)]) (<- JR.getField l_drag "offsetX")), (<- JR.sub (<- JR.call this "groupCoordinate_3" #[(<- JR.getField l_drag "layer"), (<- JR.call l_point "getY_0" #[]), (JV.bool false)]) (<- JR.getField l_drag "offsetY")), (<- JR.call (<- JR.getField l_drag "layer") "getZP_0" #[])])
                let _ := (<- JR.call (<- JR.getField l_drag "layer") "updateGDObject_1" #[(JV.int 0)])
                pure ()
            if JR.truth l_ended then
                let _ := (<- JR.call (<- JR.getField this "dropped") "add_1" #[(<- JR.getField l_drag "layer")])
                pure ()
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "drags") "remove_1" #[l_id])
            pure ()
        if JR.truth l_ended then
            let _ := (<- JR.call (<- JR.getField this "drags") "remove_1" #[l_id])
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "relativePointer") "moved_3" #[l_id, l_point, l_ended])
    if JR.truth l_ended then
        let _ := (<- JR.call (<- JR.getField this "touchEnds") "add_1" #[l_id])
        if JR.truth (<- JR.call (<- JR.getField this "pressedPoints") "containsKey_1" #[l_id]) then
            let _ := (<- JR.call (<- JR.getField this "clickStarts") "add_1" #[(<- JR.call (<- JR.getField this "pressedPoints") "remove_1" #[l_id])])
            let _ := (<- JR.call (<- JR.getField this "clickEnds") "add_1" #[l_point])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "touchPoints") "remove_1" #[l_id])
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_id]) then
            let _ := (<- JR.call (<- JR.getField this "touchPoints") "put_2" #[l_id, l_point])
            pure ()
    pure JV.null


def m_updateButton_14 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    let mut l_asset : JV := (JR.arg jargs 2)
    let mut l_idle : JV := (JR.arg jargs 3)
    let mut l_focused : JV := (JR.arg jargs 4)
    let mut l_pressed : JV := (JR.arg jargs 5)
    let mut l_easeIn : JV := (JR.arg jargs 6)
    let mut l_easeOut : JV := (JR.arg jargs 7)
    let mut l_fadeIn : JV := (JR.asJ (JR.arg jargs 8))
    let mut l_fadeOut : JV := (JR.asJ (JR.arg jargs 9))
    let mut l_thickness : JV := (JR.asI (JR.arg jargs 10))
    let mut l_outline : JV := (JR.arg jargs 11)
    let mut l_x : JV := (JR.asI (JR.arg jargs 12))
    let mut l_y : JV := (JR.asI (JR.arg jargs 13))
    if JR.truth (<- JR.cor (JR.not (<- JR.getField l_layer "sceneLayerVisible")) (do pure (<- JR.call l_layer "isDestroyed_0" #[]))) then
        return JV.null
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.getField l_layer "bitmapText") (<- JR.getStatic "GDBitmapText" "EMPTY")) (do pure (<- JR.gt (<- JR.call (<- JR.getField l_layer "bitmapText") "width_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField l_layer "bitmapText") "height_0" #[]) (JV.int 0)))) (do pure ((<- JR.cor (<- JR.cor (<- JR.cor (<- JR.ne (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (<- JR.call (<- JR.getField l_layer "bitmapText") "width_0" #[])) (do pure (<- JR.ne (<- JR.getField (<- JR.getField l_layer "gdObject") "height") (<- JR.call (<- JR.getField l_layer "bitmapText") "height_0" #[])))) (do pure (<- JR.ne (<- JR.call l_layer "getWidth_0" #[]) (<- JR.call (<- JR.getField l_layer "bitmapText") "width_0" #[])))) (do pure (<- JR.ne (<- JR.call l_layer "getHeight_0" #[]) (<- JR.call (<- JR.getField l_layer "bitmapText") "height_0" #[]))))))) then
        let _ := (<- JR.call l_layer "setTextGeometry_2" #[(<- JR.call (<- JR.getField l_layer "bitmapText") "width_0" #[]), (<- JR.call (<- JR.getField l_layer "bitmapText") "height_0" #[])])
        pure ()
    let mut l_down : JV := (<- JR.call this "pressing_1" #[l_layer])
    let mut l_over : JV := (<- JR.cand (JR.not (<- JR.call this "pressedOutside_1" #[l_layer])) (do pure (<- JR.call this "hovered_3" #[l_layer, l_x, l_y])))
    let mut l_active : JV := (<- JR.cor l_down (do pure l_over))
    if JR.truth (<- JR.ne (<- JR.getField l_layer "bitmapText") (<- JR.getStatic "GDBitmapText" "EMPTY")) then
        let mut l_effect : JV := (<- JR.cond l_down (do pure l_pressed) (do pure (<- JR.cond l_over (do pure l_focused) (do pure l_idle))))
        if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "ButtonObjectEffects")]) then
            let _ := (<- JR.call (<- JR.getField l_layer "bitmapText") "buttonOutline_2" #[(<- JR.cond (<- JR.call l_effect "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure l_thickness)), l_outline])
            pure ()
        else
            if JR.truth (<- JR.cand (<- JR.call l_type "endsWith_1" #[(JV.str "ButtonColorTintTween")]) (do pure (JR.not (<- JR.call l_effect "isEmpty_0" #[])))) then
                let _ := (<- JR.call (<- JR.getField l_layer "bitmapText") "setTint_1" #[(<- JR.callStatic "GDRichText" "rgb_1" #[l_effect])])
                pure ()
        return JV.null
    if JR.truth (<- JR.eq (<- JR.getField l_layer "buttonEffect") (<- JR.getStatic "GDButtonEffect" "EMPTY")) then
        JR.setField l_layer "buttonEffect" (<- JR.new "GDButtonEffect" #[l_type, l_asset, l_thickness, l_outline])
        pure ()
    let _ := (<- JR.call (<- JR.getField l_layer "buttonEffect") "update_6" #[l_layer, (<- JR.cond l_down (do pure (JV.str "Pressed")) (do pure (<- JR.cond l_over (do pure (JV.str "Focused")) (do pure (JV.str "Idle"))))), (<- JR.cond l_down (do pure l_pressed) (do pure (<- JR.cond l_over (do pure l_focused) (do pure l_idle)))), (<- JR.call this "sceneTime_0" #[]), (<- JR.cond l_active (do pure l_easeIn) (do pure l_easeOut)), (<- JR.cond l_active (do pure l_fadeIn) (do pure l_fadeOut))])
    pure JV.null


def m_spawner_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "spawners") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "spawners") "put_2" #[l_layer, (<- JR.new "GDObjectSpawner" #[])])
        pure ()
    return (<- JR.call (<- JR.getField this "spawners") "get_1" #[l_layer])


def m_stepLinkedPaths_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 2))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 3))
    let mut l_maximum : JV := (JR.asD (JR.arg jargs 4))
    let mut l_rotate : JV := (JR.arg jargs 5)
    let mut l_rotationSpeed : JV := (JR.asD (JR.arg jargs 6))
    let mut l_offset : JV := (JR.asD (JR.arg jargs 7))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_actor : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.call l_actor "isDestroyed_0" #[]) then
                let _ := (<- JR.call (<- JR.getField this "linkMotion") "remove_1" #[l_actor])
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "linkMotion") "containsKey_1" #[l_actor]) (do pure (<- JR.call this "enabled_2" #[l_actor, l_behavior]))) then
                    let _ := (<- JR.call (<- JR.call (<- JR.getField this "linkMotion") "get_1" #[l_actor]) "step_7" #[l_actor, (<- JR.call this "layerDelta_2" #[(<- JR.getField (<- JR.getField l_actor "gdObject") "gdLayerName"), l_elapsed]), l_acceleration, l_maximum, l_rotate, l_rotationSpeed, l_offset])
                    pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_stepTurrets_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 2))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.cand (JR.not (<- JR.call l_layer "isDestroyed_0" #[])) (do pure (<- JR.call this "enabled_2" #[l_layer, l_name]))) then
                let _ := (<- JR.call (<- JR.call (<- JR.getField l_layer "gdObject") "turret_1" #[l_name]) "step_2" #[l_layer, (<- JR.call this "layerDelta_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName"), l_elapsed])])
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_updateAbilities_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField l_layer "abilities") "begin_1" #[(<- JR.call this "sceneTime_0" #[])])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.call l_layer "isDestroyed_0" #[]) (do pure (JR.not (<- JR.getField l_layer "sceneLayerVisible")))) (do pure (JR.not (<- JR.call l_layer "isVisible_0" #[])))) then
        return JV.null
    if JR.truth (<- JR.call (<- JR.getField l_layer "abilities") "keys_0" #[]) then
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField l_layer "abilities") "count_0" #[]))) then break
                let mut l_key : JV := (<- JR.call (<- JR.getField l_layer "abilities") "key_1" #[l_index])
                if JR.truth (JR.not (<- JR.call l_key "isEmpty_0" #[])) then
                    let _ := (<- JR.call (<- JR.getField l_layer "abilities") "input_3" #[l_index, (<- JR.call this "held_1" #[l_key]), (<- JR.call this "justPressed_1" #[l_key])])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField this "clickStarts") "size_0" #[]))) then break
            let mut l_down : JV := (<- JR.call (<- JR.getField this "clickStarts") "get_1" #[l_index])
            let mut l_up : JV := (<- JR.call (<- JR.getField this "clickEnds") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField l_layer "abilities") "click_4" #[(<- JR.sub (<- JR.call l_down "getX_0" #[]) (<- JR.call l_layer "getXP_0" #[])), (<- JR.sub (<- JR.call l_down "getY_0" #[]) (<- JR.call l_layer "getYP_0" #[])), (<- JR.sub (<- JR.call l_up "getX_0" #[]) (<- JR.call l_layer "getXP_0" #[])), (<- JR.sub (<- JR.call l_up "getY_0" #[]) (<- JR.call l_layer "getYP_0" #[]))])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_updateScroll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (JR.not (<- JR.getField l_layer "sceneLayerVisible")) (do pure (<- JR.call l_layer "isDestroyed_0" #[]))) then
        let _ := (<- JR.call (<- JR.getField l_layer "scrollView") "end_0" #[])
        return JV.null
    let mut l_x : JV := (JR.asI (<- JR.call l_layer "getXP_0" #[]))
    let mut l_y : JV := (JR.asI (<- JR.call l_layer "getYP_0" #[]))
    for jeach10 in (<- JR.elements (<- JR.call (<- JR.getField this "pressedPoints") "keySet_0" #[])) do
        let mut l_id : JV := jeach10
        let mut l_start : JV := (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_id])
        if JR.truth (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_id]) then
            let _ := (<- JR.call (<- JR.getField l_layer "scrollView") "drag_5" #[l_id, (<- JR.sub (<- JR.call l_start "getX_0" #[]) l_x), (<- JR.sub (<- JR.call l_start "getY_0" #[]) l_y), (<- JR.sub (<- JR.call (<- JR.call (<- JR.getField this "touchPoints") "get_1" #[l_id]) "getY_0" #[]) l_y), (JV.bool false)])
            pure ()
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "clickStarts") "size_0" #[]))) then break
            let mut l_start : JV := (<- JR.call (<- JR.getField this "clickStarts") "get_1" #[l_i])
            let _ := (<- JR.call (<- JR.getField l_layer "scrollView") "drag_5" #[(JV.int 0), (<- JR.sub (<- JR.call l_start "getX_0" #[]) l_x), (<- JR.sub (<- JR.call l_start "getY_0" #[]) l_y), (<- JR.sub (<- JR.call (<- JR.call (<- JR.getField this "clickEnds") "get_1" #[l_i]) "getY_0" #[]) l_y), (JV.bool true)])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "pressedPoints") "isEmpty_0" #[]) then
        let _ := (<- JR.call (<- JR.getField l_layer "scrollView") "end_0" #[])
        pure ()
    pure JV.null


def m_pinching_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.eq (<- JR.call (<- JR.getField this "touchPoints") "size_0" #[]) (JV.int 2))


def m_pinchCenter_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_horizontal : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call this "pinching_0" #[])) then
        return (JR.asD (JV.double 0.0))
    let mut l_sum : JV := (JR.asD (JV.double 0.0))
    for jeach11 in (<- JR.elements (<- JR.call (<- JR.getField this "touchPoints") "values_0" #[])) do
        let mut l_point : JV := jeach11
        l_sum := (JR.castLike l_sum (<- JR.add l_sum (<- JR.cond l_horizontal (do pure (<- JR.call l_point "getX_0" #[])) (do pure (<- JR.call l_point "getY_0" #[])))))
        pure ()
    return (JR.asD (<- JR.add (<- JR.div l_sum (JV.double 2.0)) (JR.toD ((<- JR.cond l_horizontal (do pure (<- JR.call this "cameraLeft_1" #[l_layer])) (do pure (<- JR.call this "cameraTop_1" #[l_layer])))))))


def m_startedTouches_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "touchStarts") "size_0" #[]))


def m_hasPointer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_id])


def m_startedId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.cor (<- JR.lt l_index (JV.int 0)) (do pure (<- JR.ge l_index (<- JR.call (<- JR.getField this "touchStarts") "size_0" #[])))) then
        return (JR.asI (JV.int (-1)))
    return (JR.asI (JR.toI (<- JR.call (<- JR.getField this "touchStarts") "get_1" #[l_index])))


def m_hasTouchEnded_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.not (<- JR.call (<- JR.getField this "touchEnds") "isEmpty_0" #[]))


def m_ended_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "touchEnds") "contains_1" #[l_id])


def m_touchCoordinate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_horizontal : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_id])) then
        return (JR.asI (JV.int 0))
    let mut l_point : JV := (<- JR.call (<- JR.getField this "touchPoints") "get_1" #[l_id])
    return (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.call l_point "getX_0" #[])) (do pure (<- JR.call l_point "getY_0" #[]))))


def m_draggingControl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "controlPointers") "containsValue_1" #[l_layer])


def m_hasViewControl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "viewControls") "contains_1" #[l_layer])


def m_addViewControl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "viewControls") "contains_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "viewControls") "add_1" #[l_layer])
        pure ()
    pure JV.null


def m_controlInput_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_press : JV := (JR.arg jargs 2)
    let mut l_ended : JV := (JR.arg jargs 3)
    if JR.truth l_press then
        let _ := (<- JR.call (<- JR.getField this "controlPointers") "remove_1" #[l_id])
        for jeach12 in (<- JR.elements (<- JR.getField this "viewControls")) do
            let mut l_control : JV := jeach12
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.call l_control "isVisible_0" #[]) (do pure (JR.not (<- JR.call l_control "isDestroyed_0" #[])))) (do pure (<- JR.call this "layerVisible_1" #[(<- JR.getField (<- JR.getField l_control "gdObject") "gdLayerName")]))) (do pure (<- JR.call (<- JR.getField l_control "viewControl") "contains_2" #[(<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.call l_control "getXP_0" #[])), (<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.call l_control "getYP_0" #[]))]))) then
                let _ := (<- JR.call (<- JR.getField this "controlPointers") "put_2" #[l_id, l_control])
                break
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "controlPointers") "containsKey_1" #[l_id]) then
        let mut l_control : JV := (<- JR.call (<- JR.getField this "controlPointers") "get_1" #[l_id])
        let _ := (<- JR.call (<- JR.getField l_control "viewControl") "input_2" #[(<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.call l_control "getXP_0" #[])), l_press])
        let _ := (<- JR.call (<- JR.getField this "sliderValues") "put_2" #[l_control, (<- JR.call (<- JR.getField l_control "viewControl") "value_0" #[])])
        if JR.truth l_ended then
            let _ := (<- JR.call (<- JR.getField this "controlPointers") "remove_1" #[l_id])
            pure ()
        pure ()
    pure JV.null


def m_addStrokeSurface_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_background : JV := (JR.asI (JR.arg jargs 3))
    let mut l_color : JV := (JR.asI (JR.arg jargs 4))
    if JR.truth (<- JR.cor (<- JR.le l_width (JV.int 0)) (do pure (<- JR.le l_height (JV.int 0)))) then
        return JV.null
    JR.setField l_layer "strokeSurface" (<- JR.new "GDStrokeSurface" #[l_width, l_height])
    let _ := (<- JR.call (<- JR.getField l_layer "strokeSurface") "setColor_1" #[l_color])
    JR.setField this "strokeBackground" (JR.asI (<- JR.bor (JV.int (JR.wrapI 0xff000000)) l_background))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "strokeLayers") "contains_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "strokeLayers") "add_1" #[l_layer])
        pure ()
    pure JV.null


def m_renderStroke_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField l_source "strokeSurface") "width_0" #[]) (JV.int 0)) (do pure (<- JR.eq l_source l_target))) then
        return (JV.bool false)
    let mut l_copy : JV := (<- JR.call (<- JR.getField l_source "strokeSurface") "snapshot_0" #[])
    JR.setField l_target "strokeSurface" l_copy
    let _ := (<- JR.call (<- JR.getField l_target "gdObject") "setX_1" #[(<- JR.add (<- JR.call l_source "getXP_0" #[]) (<- JR.call (<- JR.getField l_source "strokeSurface") "left_0" #[]))])
    let _ := (<- JR.call (<- JR.getField l_target "gdObject") "setY_1" #[(<- JR.add (<- JR.call l_source "getYP_0" #[]) (<- JR.call (<- JR.getField l_source "strokeSurface") "top_0" #[]))])
    let _ := (<- JR.call (<- JR.getField l_target "gdObject") "updateSize_2" #[(<- JR.call l_copy "width_0" #[]), (<- JR.call l_copy "height_0" #[])])
    let _ := (<- JR.call l_target "updateSize_0" #[])
    let _ := (<- JR.call l_target "updatePosition_0" #[])
    let _ := (<- JR.call (<- JR.getField this "strokeLayers") "remove_1" #[l_target])
    let _ := (<- JR.call (<- JR.getField this "strokeLayers") "add_1" #[l_target])
    return (JV.bool true)


def m_forgetStroke_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne (<- JR.getField l_layer "strokeSurface") (<- JR.getStatic "GDStrokeSurface" "EMPTY")) then
        let _ := (<- JR.call (<- JR.getField this "strokeLayers") "remove_1" #[l_layer])
        pure ()
    pure JV.null


def m_strokePixel_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_color : JV := (JR.asI (<- JR.getField this "strokeBackground"))
    let mut l_depth : JV := (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
    if true then
        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "strokeLayers") "size_0" #[]) (JV.int 1)))
        let mut jfor19 := true
        repeat
            if !jfor19 then
                l_i := (JR.dec l_i)
                pure ()
            jfor19 := false
            if !(JR.truth (<- JR.ge l_i (JV.int 0))) then break
            let mut l_layer : JV := (<- JR.call (<- JR.getField this "strokeLayers") "get_1" #[l_i])
            if JR.truth (<- JR.cor (<- JR.call l_layer "isDestroyed_0" #[]) (do pure (<- JR.eq (<- JR.getField l_layer "strokeSurface") (<- JR.getStatic "GDStrokeSurface" "EMPTY")))) then
                let _ := (<- JR.call (<- JR.getField this "strokeLayers") "remove_1" #[l_i])
                continue
            if JR.truth (<- JR.cor (<- JR.cor (JR.not (<- JR.call l_layer "isVisible_0" #[])) (do pure (JR.not (<- JR.call this "layerVisible_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")])))) (do pure (<- JR.le (<- JR.call l_layer "getZP_0" #[]) l_depth))) then
                continue
            let mut l_sample : JV := (JR.asI (<- JR.call (<- JR.getField l_layer "strokeSurface") "pixel_2" #[(<- JR.sub l_x (<- JR.call l_layer "getXP_0" #[])), (<- JR.sub l_y (<- JR.call l_layer "getYP_0" #[]))]))
            if JR.truth (<- JR.ne ((<- JR.ushr l_sample (JV.int 24))) (JV.int 0)) then
                l_color := (JR.asI l_sample)
                l_depth := (JR.asI (<- JR.call l_layer "getZP_0" #[]))
                pure ()
            pure ()
        pure ()
    return (JR.asI l_color)


def m_channel_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_function : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "strokeLayers") "isEmpty_0" #[])) then
        let mut l_component : JV := (JR.asI (<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str "Alpha")]) (do pure (JV.int 24)) (do pure (<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str "Red")]) (do pure (JV.int 16)) (do pure (<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str "Green")]) (do pure (JV.int 8)) (do pure (JV.int 0))))))))
        return (JR.asI (<- JR.band ((<- JR.ushr (<- JR.call this "strokePixel_2" #[l_x, l_y]) l_component)) (JV.int 255)))
    if JR.truth (<- JR.getField this "displayImageUnavailable") then
        return (JR.asI (JV.int 0))
    if JR.truth (<- JR.cor (<- JR.cor (JR.not (<- JR.getField this "sampled")) (do pure (<- JR.ne (<- JR.getField this "sampledX") l_x))) (do pure (<- JR.ne (<- JR.getField this "sampledY") l_y))) then
        let mut l_frame : JV := JV.null
        try
            let mut l_device : JV := (<- JR.call (<- JR.call (<- JR.callStatic "Class" "forName_1" #[(JV.str "org.microemu.device.DeviceFactory")]) "getMethod_1" #[(JV.str "getDevice")]) "invoke_1" #[JV.null])
            let mut l_display : JV := (<- JR.call (<- JR.call (<- JR.call l_device "getClass_0" #[]) "getMethod_1" #[(JV.str "getDeviceDisplay")]) "invoke_1" #[l_device])
            l_frame := (<- JR.call (<- JR.call (<- JR.call l_display "getClass_0" #[]) "getMethod_1" #[(JV.str "getDisplayImage")]) "invoke_1" #[l_display])
            pure ()
        catch jex0 =>
            if (<- JR.isInstanceOfAny jex0 #["ClassNotFoundException"]) then
                let mut l_unavailable : JV := jex0
                JR.setField this "displayImageUnavailable" (JV.bool true)
                return (JR.asI (JV.int 0))
            else if (<- JR.isInstanceOfAny jex0 #["NoSuchMethodException"]) then
                let mut l_unavailable : JV := jex0
                JR.setField this "displayImageUnavailable" (JV.bool true)
                return (JR.asI (JV.int 0))
            else
                throw jex0
        let mut l_image : JV := (<- JR.call (<- JR.call (<- JR.call l_frame "getClass_0" #[]) "getField_1" #[(JV.str "image")]) "get_1" #[l_frame])
        let mut l_data : JV := (<- JR.call (<- JR.call (<- JR.call l_image "getClass_0" #[]) "getMethod_1" #[(JV.str "getImageData")]) "invoke_1" #[l_image])
        let mut l_type : JV := (<- JR.call l_data "getClass_0" #[])
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_x (JV.int 0)) (do pure (<- JR.lt l_y (JV.int 0)))) (do pure (<- JR.ge l_x (<- JR.call (<- JR.call l_type "getField_1" #[(JV.str "width")]) "getInt_1" #[l_data])))) (do pure (<- JR.ge l_y (<- JR.call (<- JR.call l_type "getField_1" #[(JV.str "height")]) "getInt_1" #[l_data])))) then
            return (JR.asI (JV.int 0))
        let mut l_pixel : JV := (JR.asI (<- JR.call (<- JR.call l_type "getMethod_3" #[(JV.str "getPixel"), (<- JR.getStatic "Integer" "TYPE"), (<- JR.getStatic "Integer" "TYPE")]) "invoke_3" #[l_data, l_x, l_y]))
        let mut l_palette : JV := (<- JR.call (<- JR.call l_type "getField_1" #[(JV.str "palette")]) "get_1" #[l_data])
        let mut l_rgb : JV := (<- JR.call (<- JR.call (<- JR.call l_palette "getClass_0" #[]) "getMethod_2" #[(JV.str "getRGB"), (<- JR.getStatic "Integer" "TYPE")]) "invoke_2" #[l_palette, l_pixel])
        let mut l_alpha : JV := (JR.asI (<- JR.call (<- JR.call l_type "getMethod_3" #[(JV.str "getAlpha"), (<- JR.getStatic "Integer" "TYPE"), (<- JR.getStatic "Integer" "TYPE")]) "invoke_3" #[l_data, l_x, l_y]))
        JR.setField this "sampledColor" (JR.asI (<- JR.bor (<- JR.bor (<- JR.bor ((<- JR.shl l_alpha (JV.int 24))) ((<- JR.shl (<- JR.call (<- JR.call (<- JR.call l_rgb "getClass_0" #[]) "getField_1" #[(JV.str "red")]) "getInt_1" #[l_rgb]) (JV.int 16)))) ((<- JR.shl (<- JR.call (<- JR.call (<- JR.call l_rgb "getClass_0" #[]) "getField_1" #[(JV.str "green")]) "getInt_1" #[l_rgb]) (JV.int 8)))) (<- JR.call (<- JR.call (<- JR.call l_rgb "getClass_0" #[]) "getField_1" #[(JV.str "blue")]) "getInt_1" #[l_rgb])))
        JR.setField this "sampledX" (JR.asI l_x)
        JR.setField this "sampledY" (JR.asI l_y)
        JR.setField this "sampled" (JV.bool true)
        pure ()
    let mut l_shift : JV := (JR.asI (<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str "Alpha")]) (do pure (JV.int 24)) (do pure (<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str "Red")]) (do pure (JV.int 16)) (do pure (<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str "Green")]) (do pure (JV.int 8)) (do pure (JV.int 0))))))))
    return (JR.asI (<- JR.band ((<- JR.ushr (<- JR.getField this "sampledColor") l_shift)) (JV.int 255)))


def m_addFieldPath_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asD (JR.arg jargs 1))
    let mut l_height : JV := (JR.asD (JR.arg jargs 2))
    let mut l_minimumLength : JV := (JR.asD (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "fieldPaths") "put_2" #[l_layer, (<- JR.new "GDFieldPath" #[l_width, l_height, l_minimumLength])])
    pure JV.null


def m_noise2d_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_generator : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_frequency : JV := (JR.asD (<- (do let jmap := (<- JR.getField this "noiseFrequencies"); let ja : Array JV := #[l_generator, (JV.double 1.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
    let mut l_persistence : JV := (JR.asD (<- (do let jmap := (<- JR.getField this "noisePersistence"); let ja : Array JV := #[l_generator, (JV.double 0.5)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
    let mut l_lacunarity : JV := (JR.asD (<- (do let jmap := (<- JR.getField this "noiseLacunarity"); let ja : Array JV := #[l_generator, (JV.double 2.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
    let mut l_octaves : JV := (JR.asI (<- (do let jmap := (<- JR.getField this "noiseOctaves"); let ja : Array JV := #[l_generator, (JV.int 1)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
    let mut l_amplitude : JV := (JR.asD (JV.double 1.0))
    let mut l_weights : JV := (JR.asD (JV.double 0.0))
    let mut l_total : JV := (JR.asD (JV.double 0.0))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_octaves)) then break
            l_total := (JR.castLike l_total (<- JR.add l_total (<- JR.mul l_amplitude (<- JR.call (<- JR.getField this "noise") "value_2" #[(<- JR.mul l_x l_frequency), (<- JR.mul l_y l_frequency)]))))
            l_weights := (JR.castLike l_weights (<- JR.add l_weights (<- JR.callStatic "Math" "abs_1" #[l_amplitude])))
            l_amplitude := (JR.castLike l_amplitude (<- JR.mul l_amplitude l_persistence))
            l_frequency := (JR.castLike l_frequency (<- JR.mul l_frequency l_lacunarity))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (JR.asD (<- JR.cond (<- JR.eq l_weights (JV.double 0.0)) (do pure (JV.int 0)) (do pure (<- JR.div l_total l_weights))))


def m_setViewRay_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let mut l_z : JV := (JR.asD (JR.arg jargs 2))
    let mut l_dx : JV := (JR.asD (JR.arg jargs 3))
    let mut l_dy : JV := (JR.asD (JR.arg jargs 4))
    let mut l_dz : JV := (JR.asD (JR.arg jargs 5))
    let mut l_length : JV := (JR.asD (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.add (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)) (<- JR.mul l_dz l_dz))]))
    if JR.truth (<- JR.cor (JR.not ((<- JR.gt l_length (JV.double 0.0)))) (do pure (JR.not (<- JR.callStatic "Double" "isFinite_1" #[l_length])))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Invalid view direction")])
    JR.setField this "rayX" (JR.asD l_x)
    JR.setField this "rayY" (JR.asD l_y)
    JR.setField this "rayZ" (JR.asD l_z)
    JR.setField this "rayDX" (JR.asD (<- JR.div l_dx l_length))
    JR.setField this "rayDY" (JR.asD (<- JR.div l_dy l_length))
    JR.setField this "rayDZ" (JR.asD (<- JR.div l_dz l_length))
    JR.setField this "hasViewRay" (JV.bool true)
    pure JV.null


def m_listenForOrientation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_enabled : JV := (JR.arg jargs 0)
    JR.setField this "orientationListening" l_enabled
    if JR.truth (JR.not l_enabled) then
        JR.setField this "orientationAvailable" (JV.bool false)
        JR.setField this "orientationFromDevice" (JV.bool false)
        JR.setField this "alpha" (JR.asD (JV.double 0.0))
        JR.setField this "beta" (JR.asD (JV.double 0.0))
        JR.setField this "gamma" (JR.asD (JV.double 0.0))
        pure ()
    pure JV.null


def m_orientationActive_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cand (<- JR.getField this "orientationListening") (do pure (<- JR.getField this "orientationAvailable")))


def m_orientationSample_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_heading : JV := (JR.asD (JR.arg jargs 0))
    let mut l_pitch : JV := (JR.asD (JR.arg jargs 1))
    let mut l_roll : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.getField this "orientationListening")) (do pure (JR.not (<- JR.callStatic "Double" "isFinite_1" #[l_heading])))) (do pure (JR.not (<- JR.callStatic "Double" "isFinite_1" #[l_pitch])))) (do pure (JR.not (<- JR.callStatic "Double" "isFinite_1" #[l_roll])))) then
        return JV.null
    JR.setField this "orientationFromDevice" (JV.bool true)
    JR.setField this "alpha" (JR.asD (<- JR.rem ((<- JR.add ((<- JR.rem l_heading (JV.double 360.0))) (JV.double 360.0))) (JV.double 360.0)))
    JR.setField this "beta" (JR.asD l_pitch)
    JR.setField this "gamma" (JR.asD l_roll)
    JR.setField this "orientationAvailable" (JV.bool true)
    pure JV.null


def m_keyboardOrientation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 0))
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "orientationListening")) (do pure (<- JR.getField this "orientationFromDevice"))) then
        return JV.null
    let mut l_spin : JV := (JR.asI (<- JR.sub ((<- JR.cond (<- JR.call this "held_1" #[(JV.str "E")]) (do pure (JV.int 1)) (do pure (JV.int 0)))) ((<- JR.cond (<- JR.call this "held_1" #[(JV.str "Q")]) (do pure (JV.int 1)) (do pure (JV.int 0))))))
    let mut l_roll : JV := (JR.asI (<- JR.sub ((<- JR.cond (<- JR.call this "held_1" #[(JV.str "Right")]) (do pure (JV.int 1)) (do pure (JV.int 0)))) ((<- JR.cond (<- JR.call this "held_1" #[(JV.str "Left")]) (do pure (JV.int 1)) (do pure (JV.int 0))))))
    let mut l_pitch : JV := (JR.asI (<- JR.sub ((<- JR.cond (<- JR.call this "held_1" #[(JV.str "Down")]) (do pure (JV.int 1)) (do pure (JV.int 0)))) ((<- JR.cond (<- JR.call this "held_1" #[(JV.str "Up")]) (do pure (JV.int 1)) (do pure (JV.int 0))))))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.ne l_spin (JV.int 0)) (do pure (<- JR.ne l_roll (JV.int 0)))) (do pure (<- JR.ne l_pitch (JV.int 0)))) then
        JR.setField this "orientationAvailable" (JV.bool true)
        pure ()
    JR.setField this "alpha" (JR.asD (<- JR.rem ((<- JR.add (<- JR.add (<- JR.getField this "alpha") (JV.double 360.0)) (<- JR.mul (<- JR.mul l_spin (<- JR.callStatic "Math" "min_2" #[(JV.long 100), l_elapsed])) (JV.double 0.12)))) (JV.int 360)))
    JR.setField this "beta" (JR.asD (JR.toD (<- JR.mul (JV.int 20) l_pitch)))
    JR.setField this "gamma" (JR.asD (JR.toD (<- JR.mul (JV.int 20) l_roll)))
    pure JV.null


def m_orientationAlpha_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "alpha"))


def m_orientationBeta_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "beta"))


def m_orientationGamma_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "gamma"))


def m_objectTimer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "objectTimers") "containsKey_1" #[(<- JR.getField l_layer "gdObject")])) then
        let _ := (<- JR.call (<- JR.getField this "objectTimers") "put_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.new "HashMap" #[])])
        pure ()
    let mut l_clocks : JV := (<- JR.call (<- JR.getField this "objectTimers") "get_1" #[(<- JR.getField l_layer "gdObject")])
    if JR.truth (JR.not (<- JR.call l_clocks "containsKey_1" #[l_name])) then
        let _ := (<- JR.call l_clocks "put_2" #[l_name, (<- JR.new "GDInstructionState_ObjectTimer" #[(<- JR.getField this "sceneMillis")])])
        pure ()
    return (<- JR.call l_clocks "get_1" #[l_name])


def m_resetObjectTimer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_clock : JV := (<- JR.call this "objectTimer_2" #[l_layer, l_name])
    JR.setField l_clock "start" (<- JR.getField this "sceneMillis")
    if JR.truth (<- JR.ge (<- JR.getField l_clock "pausedAt") (JV.int 0)) then
        JR.setField l_clock "pausedAt" (<- JR.getField l_clock "start")
        pure ()
    pure JV.null


def m_pauseObjectTimer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_paused : JV := (JR.arg jargs 2)
    let mut l_clock : JV := (<- JR.call this "objectTimer_2" #[l_layer, l_name])
    if JR.truth (<- JR.cand l_paused (do pure (<- JR.lt (<- JR.getField l_clock "pausedAt") (JV.int 0)))) then
        JR.setField l_clock "pausedAt" (<- JR.getField this "sceneMillis")
        pure ()
    else
        if JR.truth (<- JR.cand (JR.not l_paused) (do pure (<- JR.ge (<- JR.getField l_clock "pausedAt") (JV.int 0)))) then
            JR.setField l_clock "start" (JR.castLike (<- JR.getField l_clock "start") (<- JR.add (<- JR.getField l_clock "start") (<- JR.sub (<- JR.getField this "sceneMillis") (<- JR.getField l_clock "pausedAt"))))
            JR.setField l_clock "pausedAt" (JV.int (-1))
            pure ()
    pure JV.null


def m_hasObjectTimer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.call (<- JR.getField this "objectTimers") "containsKey_1" #[(<- JR.getField l_layer "gdObject")]) (do pure (<- JR.call (<- JR.call (<- JR.getField this "objectTimers") "get_1" #[(<- JR.getField l_layer "gdObject")]) "containsKey_1" #[l_name])))


def m_objectTimerPaused_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.call this "hasObjectTimer_2" #[l_layer, l_name]) (do pure (<- JR.ge (<- JR.getField (<- JR.call (<- JR.call (<- JR.getField this "objectTimers") "get_1" #[(<- JR.getField l_layer "gdObject")]) "get_1" #[l_name]) "pausedAt") (JV.int 0))))


def m_objectTimerReached_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call this "hasObjectTimer_2" #[l_layer, l_name])) then
        let _ := (<- JR.call this "resetObjectTimer_2" #[l_layer, l_name])
        return (JV.bool false)
    return (<- JR.ge (<- JR.call this "objectSeconds_2" #[l_layer, l_name]) l_seconds)


def m_readObjectTimer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    return (JR.asD (<- JR.cond (<- JR.call this "hasObjectTimer_2" #[l_layer, l_name]) (do pure (<- JR.call this "objectSeconds_2" #[l_layer, l_name])) (do pure (JV.int 0))))


def m_removeObjectTimer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "objectTimers") "containsKey_1" #[(<- JR.getField l_layer "gdObject")]) then
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "objectTimers") "get_1" #[(<- JR.getField l_layer "gdObject")]) "remove_1" #[l_name])
        pure ()
    pure JV.null


def m_objectSeconds_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    return (JR.asD (<- JR.mul (<- JR.call (<- JR.call this "objectTimer_2" #[l_layer, l_name]) "elapsed_1" #[(<- JR.getField this "sceneMillis")]) (JV.double 0.001)))


def m_sceneTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.getField this "sceneMillis"))


def m_cursorMoving_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.ne (<- JR.getField this "cursorSampleFrame") (<- JR.getField this "frameIndex")) then
        JR.setField this "cursorSampleFrame" (JR.asJ (<- JR.getField this "frameIndex"))
        JR.setField this "movedCursor" (<- JR.cor (<- JR.ne (<- JR.getField this "cursorX") l_x) (do pure (<- JR.ne (<- JR.getField this "cursorY") l_y)))
        JR.setField this "cursorX" (JR.asI l_x)
        JR.setField this "cursorY" (JR.asI l_y)
        if JR.truth (<- JR.getField this "movedCursor") then
            JR.setField this "lastCursorMotion" (JR.asJ (<- JR.getField this "sceneMillis"))
            pure ()
        pure ()
    return (<- JR.getField this "movedCursor")


def m_cursorStill_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 2))
    return (<- JR.cand (JR.not (<- JR.call this "cursorMoving_2" #[l_x, l_y])) (do pure (<- JR.ge (JR.toD (<- JR.sub (<- JR.getField this "sceneMillis") (<- JR.getField this "lastCursorMotion"))) (<- JR.mul l_seconds (JV.double 1000.0)))))


def m_afterSeconds_2_double_Runnable (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 0))
    let mut l_action : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "deferred") "add_1" #[(<- JR.new "GDInstructionState_DeferredCall" #[(<- JR.add (<- JR.getField this "sceneMillis") (<- JR.callStatic "Math" "max_2" #[(JV.long 0), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_seconds (JV.double 1000.0))])])), l_action])])
    pure JV.null


def m_afterSeconds_2_double_GDNode (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 0))
    let mut l_action : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "afterSeconds_2" #[l_seconds, (<- JR.newWith "GDInstructionState_jAnon1" this #[("jc_action", l_action)] #[])])
    pure JV.null


def m_resumeDueCalls_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ready : JV := JV.null
    let jmonitor <- JR.enterMonitor this
    try
        if JR.truth (<- JR.call (<- JR.getField this "deferred") "isEmpty_0" #[]) then
            return JV.null
        l_ready := (<- JR.new "ArrayList" #[])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "deferred") "size_0" #[]))) then break
                if JR.truth (<- JR.le (<- JR.getField (<- JR.call (<- JR.getField this "deferred") "get_1" #[l_i]) "due") (<- JR.getField this "sceneMillis")) then
                    let _ := (<- JR.call l_ready "add_1" #[(<- JR.call (<- JR.getField this "deferred") "remove_1" #[l_i])])
                    pure ()
                else
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            pure ()
        pure ()
    finally
        JR.leaveMonitor jmonitor
    for jeach13 in (<- JR.elements l_ready) do
        let mut l_call : JV := jeach13
        let _ := (<- JR.call (<- JR.getField l_call "action") "run_0" #[])
        pure ()
    pure JV.null


def m_removeTimer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "timerStarts") "remove_1" #[l_timer])
    let _ := (<- JR.call (<- JR.getField this "pausedTimers") "remove_1" #[l_timer])
    pure JV.null


def m_timerPaused_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timer : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "pausedTimers") "containsKey_1" #[l_timer])


def m_pauseTimer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timer : JV := (JR.arg jargs 0)
    let mut l_paused : JV := (JR.arg jargs 1)
    if JR.truth l_paused then
        let _ := (<- (do let jmap := (<- JR.getField this "pausedTimers"); let ja : Array JV := #[l_timer, (<- JR.getField this "sceneMillis")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "putIfAbsent_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then JR.call jmap "put_2" ja else pure jv))
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getField this "pausedTimers") "containsKey_1" #[l_timer]) then
            let mut l_duration : JV := (JR.asJ (<- JR.sub (<- JR.getField this "sceneMillis") (<- JR.call (<- JR.getField this "pausedTimers") "remove_1" #[l_timer])))
            let _ := (<- JR.call (<- JR.getField this "timerStarts") "put_2" #[l_timer, (<- JR.add (<- (do let jmap := (<- JR.getField this "timerStarts"); let ja : Array JV := #[l_timer, (JV.long 0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)) l_duration)])
            pure ()
    pure JV.null


def m_resetTimer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "pausedTimers") "remove_1" #[l_timer])
    let _ := (<- JR.call (<- JR.getField this "timerStarts") "put_2" #[l_timer, (<- JR.getField this "sceneMillis")])
    pure JV.null


def m_repeatEvery_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timer : JV := (JR.arg jargs 0)
    let mut l_interval : JV := (JR.asD (JR.arg jargs 1))
    let _ := (<- (do let jmap := (<- JR.getField this "timerStarts"); let ja : Array JV := #[l_timer, (<- JR.getField this "sceneMillis")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "putIfAbsent_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then JR.call jmap "put_2" ja else pure jv))
    if JR.truth (<- JR.lt (<- JR.call this "timerSeconds_1" #[l_timer]) l_interval) then
        return (JV.bool false)
    let _ := (<- JR.call this "resetTimer_1" #[l_timer])
    return (JV.bool true)


def m_timerSeconds_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timer : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.mul ((<- JR.sub (<- (do let jmap := (<- JR.getField this "pausedTimers"); let ja : Array JV := #[l_timer, (<- JR.getField this "sceneMillis")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)) (<- (do let jmap := (<- JR.getField this "timerStarts"); let ja : Array JV := #[l_timer, (JV.long 0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))) (JV.double 0.001)))


def m_recordFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "frameTimes") "isEmpty_0" #[])) (do pure (<- JR.lt l_now (<- JR.call (<- JR.getField this "frameTimes") "getLast_0" #[])))) then
        let _ := (<- JR.call (<- JR.getField this "frameTimes") "clear_0" #[])
        pure ()
    let mut l_duration : JV := (JR.asJ (<- JR.cond (<- JR.call (<- JR.getField this "frameTimes") "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure (<- JR.sub l_now (<- JR.call (<- JR.getField this "frameTimes") "getFirst_0" #[])))))
    if JR.truth (<- JR.gt l_duration (JV.long 0)) then
        JR.setField this "framesPerSecond" (JR.asD (<- JR.div (<- JR.mul (JR.toD (<- JR.call (<- JR.getField this "frameTimes") "size_0" #[])) (JV.double 1000.0)) (JR.toD l_duration)))
        pure ()
    repeat
        if !(JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "frameTimes") "isEmpty_0" #[])) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "frameTimes") "getFirst_0" #[]) (<- JR.sub l_now (JV.long 1000)))))) then break
        let _ := (<- JR.call (<- JR.getField this "frameTimes") "removeFirst_0" #[])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "frameTimes") "addLast_1" #[l_now])
    pure JV.null


def m_frameRate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "framesPerSecond"))


def m_showFrameRate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_labels : JV := (JR.arg jargs 0)
    let mut l_prefix : JV := (JR.arg jargs 1)
    let mut l_decimals : JV := (JR.asI (JR.arg jargs 2))
    let mut l_factor : JV := (JR.asD (<- JR.callStatic "Math" "pow_2" #[(JV.int 10), (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_decimals])]))
    let mut l_rounded : JV := (JR.asD (<- JR.div (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "framesPerSecond") l_factor)]) l_factor))
    let mut l_value : JV := (<- JR.cond (<- JR.le l_decimals (JV.int 0)) (do pure (<- JR.callStatic "Long" "toString_1" #[(JR.toJ l_rounded)])) (do pure (<- JR.callStatic "Double" "toString_1" #[l_rounded])))
    if JR.truth (<- JR.cand (<- JR.gt l_decimals (JV.int 0)) (do pure (<- JR.ge (<- JR.call l_value "indexOf_1" #[(JV.char 46)]) (JV.int 0)))) then
        repeat
            if !(JR.truth (<- JR.lt (<- JR.sub (<- JR.sub (<- JR.call l_value "length_0" #[]) (<- JR.call l_value "indexOf_1" #[(JV.char 46)])) (JV.int 1)) l_decimals)) then break
            l_value := (<- JR.concat l_value (JV.str "0"))
            pure ()
        pure ()
    let mut l_text : JV := (<- JR.concat l_prefix l_value)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_labels "size_0" #[]))) then break
            let mut l_label : JV := (<- JR.call l_labels "get_1" #[l_i])
            if JR.truth (JR.not (<- JR.call l_text "equals_1" #[(<- JR.call l_label "Text_0" #[])])) then
                let _ := (<- JR.call l_label "setText_1" #[l_text])
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_frameIndex_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.getField this "frameIndex"))


def m_beginFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 0))
    return (JR.asJ (<- JR.call this "beginFrame_2" #[l_elapsed, (JV.int 0)]))


def m_beginFrame_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_minimumFPS : JV := (JR.asI (JR.arg jargs 1))
    JR.setField this "frameIndex" (JR.inc (<- JR.getField this "frameIndex"))
    JR.setField this "dialogueDelta" (JR.asD (<- JR.div (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[l_elapsed, (JV.int 100)])]) (JV.double 1000.0)))
    for jeach14 in (<- JR.elements (<- JR.getField this "viewControls")) do
        let mut l_control : JV := jeach14
        let _ := (<- JR.call (<- JR.getField l_control "viewControl") "beginFrame_0" #[])
        pure ()
    JR.setField this "sampled" (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "layerDeltas") "clear_0" #[])
    let mut l_bounded : JV := (JR.asD (<- JR.cond (<- JR.gt l_minimumFPS (JV.int 0)) (do pure (<- JR.callStatic "Math" "min_2" #[l_elapsed, (<- JR.div (JV.double 1000.0) (JR.toD l_minimumFPS))])) (do pure l_elapsed)))
    let mut l_scaled : JV := (JR.asD (<- JR.add (<- JR.mul l_bounded (<- JR.getField this "timeScale")) (<- JR.getField this "sceneRemainder")))
    let mut l_delta : JV := (JR.asJ (JR.toJ l_scaled))
    JR.setField this "sceneRemainder" (JR.asD (<- JR.sub l_scaled (JR.toD l_delta)))
    JR.setField this "sceneMillis" (JR.castLike (<- JR.getField this "sceneMillis") (<- JR.add (<- JR.getField this "sceneMillis") l_delta))
    let _ := (<- JR.call (<- JR.getField this "vibration") "advance_1" #[l_elapsed])
    let _ := (<- JR.call (<- JR.getStatic "GDInstructionState" "orientationSource") "update_2" #[this, (<- JR.getField this "orientationListening")])
    let _ := (<- JR.call this "keyboardOrientation_1" #[l_elapsed])
    return (JR.asJ l_delta)


def m_layerDelta_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 1))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "layerTimeScale") "containsKey_1" #[l_layer])) then
        return (JR.asJ l_elapsed)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "layerDeltas") "containsKey_1" #[l_layer])) then
        let mut l_scaled : JV := (JR.asD (<- JR.add (<- JR.mul (JR.toD l_elapsed) (<- JR.call (<- JR.getField this "layerTimeScale") "get_1" #[l_layer])) (<- (do let jmap := (<- JR.getField this "layerRemainders"); let ja : Array JV := #[l_layer, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))))
        let mut l_delta : JV := (JR.asJ (JR.toJ l_scaled))
        let _ := (<- JR.call (<- JR.getField this "layerRemainders") "put_2" #[l_layer, (<- JR.sub l_scaled (JR.toD l_delta))])
        let _ := (<- JR.call (<- JR.getField this "layerDeltas") "put_2" #[l_layer, l_delta])
        pure ()
    return (JR.asJ (JR.toJ (<- JR.call (<- JR.getField this "layerDeltas") "get_1" #[l_layer])))


def m_open_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callStatic "GDPointer" "getInstance_0" #[]) "watchButtons_0" #[])
    JR.setField this "sceneStarted" (JR.not (<- JR.getField this "opened"))
    JR.setField this "resumed" (<- JR.getField this "opened")
    JR.setField this "opened" (JV.bool true)
    pure JV.null


def m_flash_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_kind : JV := (JR.arg jargs 2)
    let mut l_period : JV := (JR.asD (JR.arg jargs 3))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "flashes") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "flashes") "put_2" #[l_layer, (<- JR.new "HashMap" #[])])
        pure ()
    let mut l_group : JV := (<- JR.call (<- JR.getField this "flashes") "get_1" #[l_layer])
    if JR.truth (JR.not (<- JR.call l_group "containsKey_1" #[l_behavior])) then
        let _ := (<- JR.call l_group "put_2" #[l_behavior, (<- JR.new "GDFlash" #[l_kind, l_period])])
        pure ()
    return (<- JR.call l_group "get_1" #[l_behavior])


def m_updateFlash_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_kind : JV := (JR.arg jargs 2)
    let mut l_period : JV := (JR.asD (JR.arg jargs 3))
    let mut l_delta : JV := (JR.asJ (JR.arg jargs 4))
    let _ := (<- JR.call (<- JR.call this "flash_4" #[l_layer, l_behavior, l_kind, l_period]) "step_3" #[l_layer, this, l_delta])
    pure JV.null


def m_childKeys_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.getField this "variables") "childKeys_2" #[l_scene, l_path])


def m_bindNestedChild_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_key : JV := (JR.arg jargs 2)
    let mut l_keyVariable : JV := (JR.arg jargs 3)
    let mut l_valueVariable : JV := (JR.arg jargs 4)
    return (<- JR.call this "bindChild_5" #[l_scene, (<- JR.call (<- JR.getField this "variables") "get_2" #[l_scene, l_path]), l_key, l_keyVariable, l_valueVariable])


def m_structureKeys_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_structure : JV := (JR.arg jargs 0)
    let mut l_declared : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.getField this "variables") "structureKeys_2" #[l_structure, l_declared])


def m_childCount_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    return (JR.asI (<- JR.call (<- JR.getField this "variables") "count_2" #[l_scene, l_name]))


def m_bindArrayChild_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let mut l_keyVariable : JV := (JR.arg jargs 3)
    let mut l_valueVariable : JV := (JR.arg jargs 4)
    let mut l_children : JV := (<- JR.call (<- JR.getField this "variables") "get_2" #[l_scene, l_name])
    let mut l_key : JV := (<- JR.callStatic "Integer" "toString_1" #[l_index])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "variables") "has_2" #[l_children, l_key])) then
        return (JV.bool false)
    if JR.truth (JR.not (<- JR.call l_keyVariable "isEmpty_0" #[])) then
        let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[l_scene, l_keyVariable, l_index])
        pure ()
    if JR.truth (JR.not (<- JR.call l_valueVariable "isEmpty_0" #[])) then
        let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[l_scene, l_valueVariable, (<- JR.call (<- JR.getField this "variables") "get_2" #[l_children, l_key])])
        pure ()
    return (JV.bool true)


def m_bindChild_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_structure : JV := (JR.arg jargs 1)
    let mut l_key : JV := (JR.arg jargs 2)
    let mut l_keyVariable : JV := (JR.arg jargs 3)
    let mut l_valueVariable : JV := (JR.arg jargs 4)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "variables") "has_2" #[l_structure, l_key])) then
        return (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[l_scene, l_keyVariable, l_key])
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[l_scene, l_valueVariable, (<- JR.call (<- JR.getField this "variables") "get_2" #[l_structure, l_key])])
    return (JV.bool true)


def m_hasPhysics_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.not (<- JR.call (<- JR.getField this "worlds") "isEmpty_0" #[]))


def m_jointConnector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_marker : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "jointConnectors") "containsKey_1" #[l_marker])) then
        let _ := (<- JR.call (<- JR.getField this "jointConnectors") "put_2" #[l_marker, (<- JR.new "GDJointConnector" #[])])
        pure ()
    return (<- JR.call (<- JR.getField this "jointConnectors") "get_1" #[l_marker])


def m_placeExternalLayout_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_layout : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.arg jargs 3)
    let mut l_y : JV := (JR.arg jargs 4)
    let mut l_priorX : JV := (JR.asI (<- JR.getField this "externalX"))
    let mut l_priorY : JV := (JR.asI (<- JR.getField this "externalY"))
    try
        JR.setField this "externalX" (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "readDecimal_3" #[l_scene, l_game, l_x])])))
        JR.setField this "externalY" (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "readDecimal_3" #[l_scene, l_game, l_y])])))
        let _ := (<- JR.call l_layout "process_0" #[])
        pure ()
    finally
        JR.setField this "externalX" (JR.asI l_priorX)
        JR.setField this "externalY" (JR.asI l_priorY)
        pure ()
    pure JV.null


def m_offsetExternalObject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_anyType "setX_1" #[(<- JR.add (<- JR.call l_anyType "X_0" #[]) (<- JR.getField this "externalX"))])
    let _ := (<- JR.call l_anyType "setY_1" #[(<- JR.add (<- JR.call l_anyType "Y_0" #[]) (<- JR.getField this "externalY"))])
    pure JV.null


def m_physics_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "worlds") "isEmpty_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "worlds") "add_1" #[(<- JR.new "GDPhysicsWorld" #[])])
        pure ()
    return (<- JR.call (<- JR.getField this "worlds") "get_1" #[(JV.int 0)])


def m_physicsCoordinate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_horizontal : JV := (JR.arg jargs 2)
    let mut l_pixel : JV := (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.call l_point "getX_0" #[])) (do pure (<- JR.call l_point "getY_0" #[]))))
    let mut l_origin : JV := (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.getField l_layer "viewOriginX")) (do pure (<- JR.getField l_layer "viewOriginY"))))
    if JR.truth (<- JR.eq (<- JR.getField l_layer "viewZoom") (JV.double 1.0)) then
        return (JR.asD (JR.toD (<- JR.add l_origin l_pixel)))
    let mut l_util : JV := (<- JR.callStatic "GDUtil" "getInstance_0" #[])
    let mut l_center : JV := (JR.asD (<- JR.mul (JR.toD ((<- JR.cond l_horizontal (do pure (<- JR.call l_util "SceneWindowWidth_0" #[])) (do pure (<- JR.call l_util "SceneWindowHeight_0" #[]))))) (JV.double 0.5)))
    return (JR.asD (<- JR.add (<- JR.add (JR.toD l_origin) l_center) (<- JR.div ((<- JR.sub (JR.toD l_pixel) l_center)) (<- JR.getField l_layer "viewZoom"))))


def m_physicsPress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    for jeach15 in (<- JR.elements (<- JR.getField this "touchStarts")) do
        let mut l_id : JV := jeach15
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_id])) then
            continue
        let mut l_start : JV := (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_id])
        let mut l_x : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "physicsCoordinate_3" #[l_layer, l_start, (JV.bool true)])])))
        let mut l_y : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "physicsCoordinate_3" #[l_layer, l_start, (JV.bool false)])])))
        if JR.truth (<- JR.call this "inside_3" #[l_layer, l_x, l_y]) then
            return (JR.asI l_id)
        pure ()
    return (JR.asI (<- JR.getStatic "GDInstructionState" "NO_PHYSICS_POINTER"))


def m_physicsHeld_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_id])


def m_physicsPointer_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_id : JV := (JR.asI (JR.arg jargs 1))
    let mut l_start : JV := (JR.arg jargs 2)
    let mut l_horizontal : JV := (JR.arg jargs 3)
    return (JR.asD (<- JR.call this "physicsCoordinate_3" #[l_layer, (<- JR.cond l_start (do pure (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_id])) (do pure (<- JR.call (<- JR.getField this "touchPoints") "get_1" #[l_id]))), l_horizontal]))


def m_pointerReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_button : JV := (JR.arg jargs 0)
    let mut l_code : JV := (JR.asI (<- JR.cond (<- JR.call (JV.str "Right") "equalsIgnoreCase_1" #[l_button]) (do pure (JV.int 3)) (do pure (<- JR.cond (<- JR.call (JV.str "Middle") "equalsIgnoreCase_1" #[l_button]) (do pure (JV.int 2)) (do pure (JV.int 1))))))
    return (<- JR.cand (<- JR.call this "hasTouchEnded_0" #[]) (do pure (<- JR.eq (<- JR.getField this "pressedButton") l_code)))


def m_followAxis_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_current : JV := (JR.asD (JR.arg jargs 0))
    let mut l_desired : JV := (JR.asD (JR.arg jargs 1))
    let mut l_rate : JV := (JR.asD (JR.arg jargs 2))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_speed : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), l_rate])]))
    return (JR.asD (<- JR.add l_desired (<- JR.mul ((<- JR.sub l_current l_desired)) (<- JR.callStatic "Math" "pow_2" #[(<- JR.sub (JV.double 1.0) l_speed), (<- JR.mul (JR.toD l_elapsed) (JV.double 0.001))]))))


def m_worldImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "worldImages") "containsKey_1" #[l_resource])) then
        let _ := (<- JR.call (<- JR.getField this "worldImages") "put_2" #[l_resource, (<- JR.arrayOf "L" #[(<- JR.new "GDWorldImage" #[l_resource])])])
        pure ()
    return (<- JR.call (<- JR.getField this "worldImages") "get_1" #[l_resource])


def m_spriteEffect_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_resource : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_type : JV := (JR.arg jargs 3)
    let mut l_size : JV := (JR.asD (JR.arg jargs 4))
    let mut l_color : JV := (JR.arg jargs 5)
    let mut l_base : JV := (<- JR.call this "worldImage_1" #[l_resource])
    if JR.truth (JR.not (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- (do let jmap := (<- JR.call this "effects_1" #[l_layer]); let ja : Array JV := #[l_name, (JV.str "false")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])) then
        JR.setField l_layer "worldImage" l_base
        return JV.null
    let mut l_key : JV := (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat l_resource (JV.str "/")) l_type) (JV.str "/")) l_size) (JV.str "/")) l_color)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "worldImages") "containsKey_1" #[l_key])) then
        let _ := (<- JR.call (<- JR.getField this "worldImages") "put_2" #[l_key, (<- JR.arrayOf "L" #[(<- JR.call (<- JR.aget l_base (JV.int 0)) "filter_3" #[l_type, (JR.toI (<- JR.callStatic "Math" "round_1" #[l_size])), (<- JR.callStatic "GDInstruction" "tintColor_1" #[l_color])])])])
        pure ()
    JR.setField l_layer "worldImage" (<- JR.call (<- JR.getField this "worldImages") "get_1" #[l_key])
    pure JV.null


def m_limitFollow_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_left : JV := (JR.asI (JR.arg jargs 1))
    let mut l_top : JV := (JR.asI (JR.arg jargs 2))
    let mut l_right : JV := (JR.asI (JR.arg jargs 3))
    let mut l_bottom : JV := (JR.asI (JR.arg jargs 4))
    let mut l_width : JV := (JR.asI (JR.arg jargs 5))
    let mut l_height : JV := (JR.asI (JR.arg jargs 6))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "followLimits") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "followLimits") "put_2" #[l_layer, (<- JR.newArray "I" 1 #[(JV.int 7)])])
        pure ()
    let mut l_limits : JV := (<- JR.call (<- JR.getField this "followLimits") "get_1" #[l_layer])
    JR.aset l_limits (JV.int 0) (JR.asI l_left)
    JR.aset l_limits (JV.int 1) (JR.asI l_top)
    JR.aset l_limits (JV.int 2) (JR.asI l_right)
    JR.aset l_limits (JV.int 3) (JR.asI l_bottom)
    JR.aset l_limits (JV.int 4) (JR.asI l_width)
    JR.aset l_limits (JV.int 5) (JR.asI l_height)
    JR.aset l_limits (JV.int 6) (JR.asI (JR.toI (<- JR.getField this "frameIndex")))
    pure JV.null


def m_projectedOrigin_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "followedViews") "containsKey_1" #[l_layer])) then
        return (JR.asI (JV.int 0))
    return (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.call this "cameraLeft_1" #[l_layer])) (do pure (<- JR.call this "cameraTop_1" #[l_layer]))))


def m_follow_12 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_halfWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_halfHeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_horizontal : JV := (JR.arg jargs 4)
    let mut l_vertical : JV := (JR.arg jargs 5)
    let mut l_offsetX : JV := (JR.asD (JR.arg jargs 6))
    let mut l_offsetY : JV := (JR.asD (JR.arg jargs 7))
    let mut l_left : JV := (JR.asD (JR.arg jargs 8))
    let mut l_right : JV := (JR.asD (JR.arg jargs 9))
    let mut l_up : JV := (JR.asD (JR.arg jargs 10))
    let mut l_down : JV := (JR.asD (JR.arg jargs 11))
    if JR.truth (<- JR.eq (<- JR.call l_layers "size_0" #[]) (JV.int 0)) then
        return JV.null
    let mut l_target : JV := (<- JR.call l_layers "get_1" #[(JV.int 0)])
    let mut l_name : JV := (<- JR.getField (<- JR.getField l_target "gdObject") "gdLayerName")
    let mut l_x : JV := (JR.asD (<- JR.cond l_horizontal (do pure (<- JR.sub (<- JR.add (JR.toD (<- JR.call (<- JR.getField l_target "gdObject") "CenterX_0" #[])) l_offsetX) (JR.toD l_halfWidth))) (do pure (JV.int 0))))
    let mut l_y : JV := (JR.asD (<- JR.cond l_vertical (do pure (<- JR.sub (<- JR.add (JR.toD (<- JR.call (<- JR.getField l_target "gdObject") "CenterY_0" #[])) l_offsetY) (JR.toD l_halfHeight))) (do pure (JV.int 0))))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "followedViews") "containsKey_1" #[l_name])) then
        let _ := (<- JR.call (<- JR.getField this "followedViews") "put_2" #[l_name, (<- JR.arrayOf "D" #[l_x, l_y])])
        pure ()
    let mut l_view : JV := (<- JR.call (<- JR.getField this "followedViews") "get_1" #[l_name])
    JR.aset l_view (JV.int 0) (JR.asD (<- JR.callStatic "GDInstructionState" "followAxis_4" #[(<- JR.aget l_view (JV.int 0)), l_x, (<- JR.cond (<- JR.gt (<- JR.aget l_view (JV.int 0)) l_x) (do pure l_left) (do pure l_right)), l_elapsed]))
    JR.aset l_view (JV.int 1) (JR.asD (<- JR.callStatic "GDInstructionState" "followAxis_4" #[(<- JR.aget l_view (JV.int 1)), l_y, (<- JR.cond (<- JR.gt (<- JR.aget l_view (JV.int 1)) l_y) (do pure l_up) (do pure l_down)), l_elapsed]))
    if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "followLimits") "containsKey_1" #[l_name]) (do pure (<- JR.eq (<- JR.aget (<- JR.call (<- JR.getField this "followLimits") "get_1" #[l_name]) (JV.int 6)) (JR.toI (<- JR.getField this "frameIndex"))))) then
        let mut l_limits : JV := (<- JR.call (<- JR.getField this "followLimits") "get_1" #[l_name])
        JR.aset l_view (JV.int 0) (JR.asD (JR.toD (<- JR.callStatic "GDInstruction" "clamp_4" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.aget l_view (JV.int 0))])), (<- JR.aget l_limits (JV.int 0)), (<- JR.aget l_limits (JV.int 2)), (<- JR.aget l_limits (JV.int 4))])))
        JR.aset l_view (JV.int 1) (JR.asD (JR.toD (<- JR.callStatic "GDInstruction" "clamp_4" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.aget l_view (JV.int 1))])), (<- JR.aget l_limits (JV.int 1)), (<- JR.aget l_limits (JV.int 3)), (<- JR.aget l_limits (JV.int 5))])))
        pure ()
    let _ := (<- JR.call this "projectView_3" #[l_name, (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.aget l_view (JV.int 0))])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.aget l_view (JV.int 1))]))])
    pure JV.null


def m_easeView_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_left : JV := (JR.asD (JR.arg jargs 1))
    let mut l_top : JV := (JR.asD (JR.arg jargs 2))
    let mut l_targetZoom : JV := (JR.asD (JR.arg jargs 3))
    let mut l_ratio : JV := (JR.asD (JR.arg jargs 4))
    JR.setField this "groupCamera" (JV.bool true)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "followedViews") "containsKey_1" #[l_name])) then
        let _ := (<- JR.call (<- JR.getField this "followedViews") "put_2" #[l_name, (<- JR.arrayOf "D" #[(JR.toD (<- JR.call this "cameraLeft_1" #[l_name])), (JR.toD (<- JR.call this "cameraTop_1" #[l_name]))])])
        pure ()
    let mut l_view : JV := (<- JR.call (<- JR.getField this "followedViews") "get_1" #[l_name])
    JR.aset l_view (JV.int 0) (JR.castLike (<- JR.aget l_view (JV.int 0)) (<- JR.add (<- JR.aget l_view (JV.int 0)) (<- JR.mul ((<- JR.sub l_left (<- JR.aget l_view (JV.int 0)))) l_ratio)))
    JR.aset l_view (JV.int 1) (JR.castLike (<- JR.aget l_view (JV.int 1)) (<- JR.add (<- JR.aget l_view (JV.int 1)) (<- JR.mul ((<- JR.sub l_top (<- JR.aget l_view (JV.int 1)))) l_ratio)))
    let _ := (<- JR.call this "projectView_3" #[l_name, (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.aget l_view (JV.int 0))])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.aget l_view (JV.int 1))]))])
    let mut l_zoom : JV := (JR.asD (<- JR.call this "cameraZoom_1" #[l_name]))
    let _ := (<- JR.call this "setCameraZoom_2" #[l_name, (<- JR.add l_zoom (<- JR.mul ((<- JR.sub l_targetZoom l_zoom)) l_ratio))])
    pure JV.null


def m_centerWorldView_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "followedViews") "containsKey_1" #[l_name])) then
        let _ := (<- JR.call (<- JR.getField this "followedViews") "put_2" #[l_name, (<- JR.newArray "D" 1 #[(JV.int 2)])])
        pure ()
    let mut l_view : JV := (<- JR.call (<- JR.getField this "followedViews") "get_1" #[l_name])
    JR.aset l_view (JV.int 0) (JR.asD (JR.toD l_x))
    JR.aset l_view (JV.int 1) (JR.asD (JR.toD l_y))
    let _ := (<- JR.call this "projectView_3" #[l_name, l_x, l_y])
    pure JV.null


def m_projectView_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_originX : JV := (JR.asI (JR.arg jargs 1))
    let mut l_originY : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "cameraX") "put_2" #[l_name, l_originX])
    let _ := (<- JR.call (<- JR.getField this "cameraY") "put_2" #[l_name, l_originY])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField this "layerManager") "getSize_0" #[]))) then break
            if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.getField this "layerManager") "getLayerAt_1" #[l_index]) "GDGameLayer") then
                let mut l_item : JV := (<- JR.call (<- JR.getField this "layerManager") "getLayerAt_1" #[l_index])
                if JR.truth (<- JR.call l_name "equals_1" #[(<- JR.getField (<- JR.getField l_item "gdObject") "gdLayerName")]) then
                    JR.setField l_item "viewOriginX" (JR.asI l_originX)
                    JR.setField l_item "viewOriginY" (JR.asI l_originY)
                    if JR.truth (<- JR.call (<- JR.getField this "dungeonLayers") "contains_1" #[l_name]) then
                        JR.setField l_item "viewZoom" (JR.asD (<- JR.call this "cameraZoom_1" #[l_name]))
                        pure ()
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "frameIndex" (JR.inc (<- JR.getField this "frameIndex"))
    let _ := (<- JR.call (<- JR.getField this "touchSticks") "clear_0" #[])
    JR.setField this "initialDepthChecked" (JV.bool false)
    JR.setField this "initialDepthPending" (JV.bool false)
    JR.setField this "selectorStart" (JR.asJ (JR.toJ (JV.int (-1))))
    let _ := (<- JR.call (<- JR.getField this "quests") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "orbits") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "sceneFractions") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "attachments") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "oscillations") "clear_0" #[])
    JR.setField (<- JR.getField this "objectSwipe") "enabled" (JV.bool false)
    JR.setField (<- JR.getField this "objectSwipe") "active" (JV.bool false)
    JR.setField (<- JR.getField this "objectSwipe") "endFrame" (JV.int (-1))
    let _ := (<- JR.call (<- JR.getField this "attracted") "clear_0" #[])
    JR.setField (<- JR.getField this "swipe") "enabled" (JV.bool false)
    JR.setField (<- JR.getField this "swipe") "active" (JV.bool false)
    JR.setField (<- JR.getField this "swipe") "endFrame" (JV.int (-1))
    JR.setField (<- JR.getField this "swipe") "start" (JV.int 0)
    JR.setField (<- JR.getField this "swipe") "end" (JV.int 0)
    JR.setField (<- JR.getField this "swipe") "lastX" (JV.int 0)
    JR.setField (<- JR.getField this "swipe") "x" (<- JR.getField (<- JR.getField this "swipe") "lastX")
    JR.setField (<- JR.getField this "swipe") "lastY" (JV.int 0)
    JR.setField (<- JR.getField this "swipe") "y" (<- JR.getField (<- JR.getField this "swipe") "lastY")
    JR.setField (<- JR.getField this "swipe") "layer" (JV.str "")
    JR.setField this "groupCamera" (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "followedViews") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "followLimits") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "worldImages") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "noise") "setSeed_1" #[(JV.int 0)])
    let _ := (<- JR.call (<- JR.getField this "noiseFrequencies") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "noiseOctaves") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "fieldPaths") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "strokeLayers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "noisePersistence") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "noiseLacunarity") "clear_0" #[])
    JR.setField this "cameraPitch" (JR.asD (JV.double 0.0))
    JR.setField this "cameraYaw" (JR.asD (JV.double 0.0))
    JR.setField this "hasViewRay" (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "switches") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "previousSwitches") "clear_0" #[])
    JR.setField this "selectedTool" (JV.str "None")
    let _ := (<- JR.call (<- JR.getField this "shadows") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "panelControls") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "joystickPads") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "stickAngles") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "eventForces") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "sliderValues") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "sliderMaximum") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "controlPointers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "viewControls") "clear_0" #[])
    JR.setField this "sampled" (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "disabledBehaviors") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "lights") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "topDown") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "roomCamera") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "unitSelection") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "sliderNumbers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "paths") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "navigation") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "spritePoints") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "reflections") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "releasedGroups") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "stacks") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "dialogs") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "bombCandidates") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "flipNames") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "flashes") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "platforms") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "hedgehog") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "worlds") "clear_0" #[])
    JR.setField this "generation" (JR.inc (<- JR.getField this "generation"))
    JR.setField this "opened" (JV.bool false)
    JR.setField this "resumed" (JV.bool false)
    JR.setField this "touchStarted" (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "touchStarts") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "touchEnds") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "dropped") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "eventNumbers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "clickStarts") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "clickEnds") "clear_0" #[])
    JR.setField this "clickedObject" (JV.str "")
    JR.setField this "timeScale" (JR.asD (JV.double 1.0))
    let _ := (<- JR.call (<- JR.getField this "drags") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "dragOrigins") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "dragReturns") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "cancelledDrags") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "touchPoints") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "relativePointer") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "down") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "heldEvents") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "pressed") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "released") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "releasedControllers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "controllerPresses") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "controllerReleases") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "heldButtons") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "controllerDown") "clear_0" #[])
    JR.setField this "sceneStarted" (JV.bool false)
    for jeach16 in (<- JR.elements (<- JR.call (<- JR.getField this "originalColors") "keySet_0" #[])) do
        let mut l_layer : JV := jeach16
        JR.setField (<- JR.getField l_layer "gdObject") "basicColor" (<- JR.call (<- JR.getField this "originalColors") "get_1" #[l_layer])
        let _ := (<- JR.call l_layer "setBasicColor_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "basicColor")])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "originalColors") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "effects") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "cameraZooms") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "dungeonLayers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "layersVisible") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "spawners") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "linkMotion") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "cameraAngles") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "cameraX") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "cameraY") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "tweens") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "layerTimeScale") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "layerDeltas") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "layerRemainders") "clear_0" #[])
    JR.setField this "sceneRemainder" (JR.asD (JV.double 0.0))
    let _ := (<- JR.call this "listenForOrientation_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "saves") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "flock") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "titleClicks") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "vibration") "stop_0" #[])
    JR.setField this "sceneMillis" (JR.asJ (JV.long 0))
    let _ := (<- JR.call (<- JR.getField this "jointConnectors") "clear_0" #[])
    JR.setField this "cursorSampleFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "lastCursorMotion" (JR.asJ (JV.long 0))
    JR.setField this "cursorX" (JR.asI (JV.int 0))
    JR.setField this "cursorY" (JR.asI (JV.int 0))
    let _ := (<- JR.call (<- JR.getField this "frameTimes") "clear_0" #[])
    JR.setField this "framesPerSecond" (JR.asD (JV.double 0.0))
    let jmonitor <- JR.enterMonitor this
    try
        let _ := (<- JR.call (<- JR.getField this "deferred") "clear_0" #[])
        pure ()
    finally
        JR.leaveMonitor jmonitor
    let _ := (<- JR.call (<- JR.getField this "timerStarts") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "pausedTimers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "pressedPoints") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "objectTimers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "storage") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "fades") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "responses") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "variables") "reset_0" #[])
    pure JV.null


def m_polledLetterMask_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "polledLetters"))


def m_lastPressedKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "polledLetters" (JR.asI (<- JR.sub ((<- JR.shl (JV.int 1) (JV.int 26))) (JV.int 1)))
    if JR.truth (JR.not (<- JR.getField this "keySeen")) then
        return (JV.str "")
    if JR.truth (<- JR.eq (<- JR.getField this "lastPressedCode") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "UP")) then
        return (JV.str "Up")
    if JR.truth (<- JR.eq (<- JR.getField this "lastPressedCode") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "DOWN")) then
        return (JV.str "Down")
    if JR.truth (<- JR.eq (<- JR.getField this "lastPressedCode") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT")) then
        return (JV.str "Left")
    if JR.truth (<- JR.eq (<- JR.getField this "lastPressedCode") (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT")) then
        return (JV.str "Right")
    if JR.truth (<- JR.eq (<- JR.getField this "lastPressedCode") (JV.int 32)) then
        return (JV.str "Space")
    if JR.truth (<- JR.ne (<- JR.getField (<- JR.callStatic "ABToGBUtil" "getInstance_0" #[]) "abCanvas") JV.null) then
        try
            return (<- JR.call (<- JR.getField (<- JR.callStatic "ABToGBUtil" "getInstance_0" #[]) "abCanvas") "getKeyName_1" #[(<- JR.getField this "lastPressedCode")])
        catch jex3 =>
            if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
                let mut l_unmapped : JV := jex3
                pure ()
            else
                throw jex3
        pure ()
    return (<- JR.callStatic "String" "valueOf_1" #[(JR.toC (<- JR.getField this "lastPressedCode"))])


def m_gamepadButtonState_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_controller : JV := (JR.arg jargs 1)
    let mut l_layout : JV := (JR.arg jargs 2)
    let mut l_button : JV := (JR.arg jargs 3)
    let mut l_id : JV := (JR.asI (JR.arg jargs 4))
    let mut l_held : JV := (JR.arg jargs 5)
    if JR.truth l_held then
        let _ := (<- JR.call this "gamepadButton_5" #[l_player, l_controller, l_layout, l_button, l_id])
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "controllerDown") "containsKey_1" #[l_player]) (do pure (<- JR.call (<- JR.call (<- JR.getField this "controllerDown") "get_1" #[l_player]) "remove_1" #[l_id]))) then
            let _ := (<- JR.call (<- JR.getField this "releasedControllers") "add_1" #[l_player])
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "heldButtons") "get_1" #[l_player]) "remove_1" #[l_button])
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "controllerReleases") "containsKey_1" #[l_player])) then
                let _ := (<- JR.call (<- JR.getField this "controllerReleases") "put_2" #[l_player, (<- JR.new "HashSet" #[])])
                pure ()
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "controllerReleases") "get_1" #[l_player]) "add_1" #[l_button])
            pure ()
    pure JV.null


def m_gamepadCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "controllerNames") "size_0" #[]))


def m_buttonHeld_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_button : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.call (<- JR.getField this "heldButtons") "containsKey_1" #[l_player]) (do pure ((<- JR.cond (<- JR.call l_button "isEmpty_0" #[]) (do pure (JR.not (<- JR.call (<- JR.call (<- JR.getField this "heldButtons") "get_1" #[l_player]) "isEmpty_0" #[]))) (do pure (<- JR.call (<- JR.call (<- JR.getField this "heldButtons") "get_1" #[l_player]) "contains_1" #[l_button]))))))


def m_buttonReleased_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_button : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.call (<- JR.getField this "controllerReleases") "containsKey_1" #[l_player]) (do pure (<- JR.call (<- JR.call (<- JR.getField this "controllerReleases") "get_1" #[l_player]) "contains_1" #[l_button])))


def m_stick_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_angle : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asD (JR.toD (<- JR.call this "axisValue_3" #[l_player, l_name, (JV.str "Horizontal")])))
    let mut l_y : JV := (JR.asD (JR.toD (<- JR.call this "axisValue_3" #[l_player, l_name, (JV.str "Vertical")])))
    return (JR.asD (<- JR.cond l_angle (do pure (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_y, l_x])])) (do pure (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.add (<- JR.mul l_x l_x) (<- JR.mul l_y l_y))])]))))


def m_anyGamepadButtonReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "releasedControllers") "contains_1" #[l_player])


def m_gamepadJustPressed_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_button : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.call (<- JR.getField this "controllerPresses") "containsKey_1" #[l_player]) (do pure (<- JR.call (<- JR.call (<- JR.getField this "controllerPresses") "get_1" #[l_player]) "contains_1" #[l_button])))


def m_gamepadButton_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_controller : JV := (JR.arg jargs 1)
    let mut l_layout : JV := (JR.arg jargs 2)
    let mut l_button : JV := (JR.arg jargs 3)
    let mut l_id : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.call this "gamepadButton_4" #[l_player, l_controller, l_layout, l_button])
    let _ := (<- JR.call (<- JR.getField this "lastButtonIds") "put_2" #[l_player, l_id])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "controllerDown") "containsKey_1" #[l_player])) then
        let _ := (<- JR.call (<- JR.getField this "controllerDown") "put_2" #[l_player, (<- JR.new "HashSet" #[])])
        pure ()
    if JR.truth (<- JR.call (<- JR.call (<- JR.getField this "controllerDown") "get_1" #[l_player]) "add_1" #[l_id]) then
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "heldButtons") "containsKey_1" #[l_player])) then
            let _ := (<- JR.call (<- JR.getField this "heldButtons") "put_2" #[l_player, (<- JR.new "HashSet" #[])])
            pure ()
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "heldButtons") "get_1" #[l_player]) "add_1" #[l_button])
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "controllerPresses") "containsKey_1" #[l_player])) then
            let _ := (<- JR.call (<- JR.getField this "controllerPresses") "put_2" #[l_player, (<- JR.new "HashSet" #[])])
            pure ()
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "controllerPresses") "get_1" #[l_player]) "add_1" #[l_button])
        pure ()
    pure JV.null


def m_lastButtonId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- (do let jmap := (<- JR.getField this "lastButtonIds"); let ja : Array JV := #[l_player, (JV.int (-1))]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))


def m_gamepadStick_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_controller : JV := (JR.arg jargs 1)
    let mut l_right : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asF (JR.arg jargs 3))
    let mut l_y : JV := (JR.asF (JR.arg jargs 4))
    let _ := (<- JR.call (<- JR.getField this "controllerNames") "put_2" #[l_player, l_controller])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "stickPositions") "containsKey_1" #[l_player])) then
        let _ := (<- JR.call (<- JR.getField this "stickPositions") "put_2" #[l_player, (<- JR.newArray "F" 1 #[(JV.int 4)])])
        pure ()
    let mut l_axes : JV := (<- JR.call (<- JR.getField this "stickPositions") "get_1" #[l_player])
    let mut l_index : JV := (JR.asI (<- JR.cond l_right (do pure (JV.int 2)) (do pure (JV.int 0))))
    JR.aset l_axes l_index (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.int (-1)), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), l_x])]))
    JR.aset l_axes (<- JR.add l_index (JV.int 1)) (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.int (-1)), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), l_y])]))
    pure JV.null


def m_axisValue_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_stick : JV := (JR.arg jargs 1)
    let mut l_direction : JV := (JR.arg jargs 2)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "stickPositions") "containsKey_1" #[l_player])) then
        return (JR.asF (JV.float 0.0))
    let mut l_axes : JV := (<- JR.call (<- JR.getField this "stickPositions") "get_1" #[l_player])
    let mut l_index : JV := (JR.asI (<- JR.cond (<- JR.call (JV.str "right") "equalsIgnoreCase_1" #[l_stick]) (do pure (JV.int 2)) (do pure (JV.int 0))))
    if JR.truth (<- JR.call (JV.str "horizontal") "equalsIgnoreCase_1" #[l_direction]) then
        return (JR.asF (<- JR.aget l_axes l_index))
    if JR.truth (<- JR.call (JV.str "vertical") "equalsIgnoreCase_1" #[l_direction]) then
        return (JR.asF (<- JR.aget l_axes (<- JR.add l_index (JV.int 1))))
    if JR.truth (<- JR.call (JV.str "left") "equalsIgnoreCase_1" #[l_direction]) then
        return (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.neg (<- JR.aget l_axes l_index))]))
    if JR.truth (<- JR.call (JV.str "right") "equalsIgnoreCase_1" #[l_direction]) then
        return (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.aget l_axes l_index)]))
    if JR.truth (<- JR.call (JV.str "up") "equalsIgnoreCase_1" #[l_direction]) then
        return (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.neg (<- JR.aget l_axes (<- JR.add l_index (JV.int 1))))]))
    if JR.truth (<- JR.call (JV.str "down") "equalsIgnoreCase_1" #[l_direction]) then
        return (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.aget l_axes (<- JR.add l_index (JV.int 1)))]))
    return (JR.asF (JV.float 0.0))


def m_gamepadButton_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_controller : JV := (JR.arg jargs 1)
    let mut l_layout : JV := (JR.arg jargs 2)
    let mut l_button : JV := (JR.arg jargs 3)
    let _ := (<- JR.call (<- JR.getField this "controllerNames") "put_2" #[l_player, l_controller])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "controllerButtons") "containsKey_1" #[l_player])) then
        let _ := (<- JR.call (<- JR.getField this "controllerButtons") "put_2" #[l_player, (<- JR.new "HashMap" #[])])
        pure ()
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "controllerButtons") "get_1" #[l_player]) "put_2" #[l_layout, l_button])
    pure JV.null


def m_disconnectGamepad_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "lastButtonIds") "remove_1" #[l_player])
    let _ := (<- JR.call (<- JR.getField this "controllerDown") "remove_1" #[l_player])
    let _ := (<- JR.call (<- JR.getField this "controllerPresses") "remove_1" #[l_player])
    let _ := (<- JR.call (<- JR.getField this "controllerReleases") "remove_1" #[l_player])
    let _ := (<- JR.call (<- JR.getField this "heldButtons") "remove_1" #[l_player])
    let _ := (<- JR.call (<- JR.getField this "releasedControllers") "remove_1" #[l_player])
    let _ := (<- JR.call (<- JR.getField this "stickPositions") "remove_1" #[l_player])
    let _ := (<- JR.call (<- JR.getField this "controllerNames") "remove_1" #[l_player])
    let _ := (<- JR.call (<- JR.getField this "controllerButtons") "remove_1" #[l_player])
    pure JV.null


def m_gamepadType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    return (<- (do let jmap := (<- JR.getField this "controllerNames"); let ja : Array JV := #[l_player, (JV.str "")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))


def m_lastGamepadButton_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.asI (JR.arg jargs 0))
    let mut l_layout : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "controllerButtons") "containsKey_1" #[l_player])) then
        return (JV.str "")
    return (<- (do let jmap := (<- JR.call (<- JR.getField this "controllerButtons") "get_1" #[l_player]); let ja : Array JV := #[l_layout, (JV.str "")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))


def m_updateTextEntries_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_entries : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        let mut jfor24 := true
        repeat
            if !jfor24 then
                l_index := (JR.inc l_index)
                pure ()
            jfor24 := false
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_entries "size_0" #[]))) then break
            let mut l_entry : JV := (<- JR.call l_entries "get_1" #[l_index])
            if JR.truth (JR.not (<- JR.getField l_entry "textEntryActive")) then
                JR.setField l_entry "textEntryActive" (JV.bool true)
                JR.setField l_entry "textEntryValue" (JV.str "")
                continue
            for jeach17 in (<- JR.elements (<- JR.getField this "pressed")) do
                let mut l_code : JV := jeach17
                if JR.truth (<- JR.cand (<- JR.eq l_code (JV.int 8)) (do pure (JR.not (<- JR.call (<- JR.getField l_entry "textEntryValue") "isEmpty_0" #[])))) then
                    JR.setField l_entry "textEntryValue" (<- JR.call (<- JR.getField l_entry "textEntryValue") "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call (<- JR.getField l_entry "textEntryValue") "length_0" #[]) (JV.int 1))])
                    pure ()
                else
                    if JR.truth (<- JR.cand (<- JR.ge l_code (JV.int 32)) (do pure (<- JR.le l_code (JV.int 126)))) then
                        JR.setField l_entry "textEntryValue" (<- JR.concat (<- JR.getField l_entry "textEntryValue") (JR.toC l_code))
                        pure ()
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_key_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_code : JV := (JR.asI (JR.arg jargs 0))
    let mut l_held : JV := (JR.arg jargs 1)
    if JR.truth l_held then
        if JR.truth (<- JR.call (<- JR.getField this "down") "add_1" #[l_code]) then
            let _ := (<- JR.call (<- JR.getField this "pressed") "add_1" #[l_code])
            JR.setField this "lastPressedCode" (JR.asI l_code)
            JR.setField this "keySeen" (JV.bool true)
            pure ()
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getField this "down") "remove_1" #[l_code]) then
            let _ := (<- JR.call (<- JR.getField this "released") "add_1" #[l_code])
            pure ()
        pure ()
    pure JV.null


def m_justPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (<- JR.call this "hasKey_2" #[(<- JR.getField this "pressed"), l_name])


def m_held_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (<- JR.call this "hasKey_2" #[(<- JR.getField this "down"), l_name])


def m_anyKeyPressed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.not (<- JR.call (<- JR.getField this "down") "isEmpty_0" #[]))


def m_anyKeyReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.not (<- JR.call (<- JR.getField this "released") "isEmpty_0" #[]))


def m_justReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (<- JR.call this "hasKey_2" #[(<- JR.getField this "released"), l_name])


def m_pollsPhysicalKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_code : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.cor ((<- JR.cand (<- JR.eq l_code (JV.int 32)) (do pure (<- JR.getField this "pollsSpace")))) (do pure ((<- JR.cand (<- JR.eq l_code (JV.int 17)) (do pure (<- JR.getField this "pollsControl"))))))


def m_hasKey_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keys : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.eq (<- JR.call l_name "length_0" #[]) (JV.int 1)) then
        let mut l_letter : JV := (JR.asC (<- JR.callStatic "Character" "toUpperCase_1" #[(<- JR.call l_name "charAt_1" #[(JV.int 0)])]))
        if JR.truth (<- JR.cand (<- JR.ge l_letter (JV.char 65)) (do pure (<- JR.le l_letter (JV.char 90)))) then
            JR.setField this "polledLetters" (JR.castLike (<- JR.getField this "polledLetters") (<- JR.bor (<- JR.getField this "polledLetters") (<- JR.shl (JV.int 1) ((<- JR.sub l_letter (JV.char 65))))))
            pure ()
        pure ()
    if JR.truth (<- JR.call (JV.str "Add") "equalsIgnoreCase_1" #[l_name]) then
        return (<- JR.cor (<- JR.call l_keys "contains_1" #[(JV.int 107)]) (do pure (<- JR.call l_keys "contains_1" #[(JV.int 43)])))
    if JR.truth (<- JR.call (JV.str "Subtract") "equalsIgnoreCase_1" #[l_name]) then
        return (<- JR.cor (<- JR.call l_keys "contains_1" #[(JV.int 109)]) (do pure (<- JR.call l_keys "contains_1" #[(JV.int 45)])))
    if JR.truth (<- JR.cor (<- JR.call (JV.str "LShift") "equalsIgnoreCase_1" #[l_name]) (do pure (<- JR.call (JV.str "RShift") "equalsIgnoreCase_1" #[l_name]))) then
        return (<- JR.call l_keys "contains_1" #[(JV.int 16)])
    if JR.truth (<- JR.call (JV.str "LControl") "equalsIgnoreCase_1" #[l_name]) then
        JR.setField this "pollsControl" (JV.bool true)
        return (<- JR.call l_keys "contains_1" #[(JV.int 17)])
    if JR.truth (<- JR.cor (<- JR.call (JV.str "Back") "equalsIgnoreCase_1" #[l_name]) (do pure (<- JR.call (JV.str "Backspace") "equalsIgnoreCase_1" #[l_name]))) then
        return (<- JR.call l_keys "contains_1" #[(JV.int 8)])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.call l_name "length_0" #[]) (JV.int 4)) (do pure (<- JR.call l_name "startsWith_1" #[(JV.str "Num")]))) (do pure (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_name "charAt_1" #[(JV.int 3)])]))) then
        return (<- JR.call l_keys "contains_1" #[(JR.toI (<- JR.call l_name "charAt_1" #[(JV.int 3)]))])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.call l_name "length_0" #[]) (JV.int 7)) (do pure (<- JR.call l_name "startsWith_1" #[(JV.str "Numpad")]))) (do pure (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_name "charAt_1" #[(JV.int 6)])]))) then
        return (<- JR.call l_keys "contains_1" #[(JR.toI (<- JR.call l_name "charAt_1" #[(JV.int 6)]))])
    if JR.truth (<- JR.call (JV.str "Escape") "equalsIgnoreCase_1" #[l_name]) then
        return (<- JR.call l_keys "contains_1" #[(JV.int 27)])
    if JR.truth (<- JR.call (JV.str "Delete") "equalsIgnoreCase_1" #[l_name]) then
        return (<- JR.call l_keys "contains_1" #[(JV.int 127)])
    if JR.truth (<- JR.call (JV.str "Space") "equalsIgnoreCase_1" #[l_name]) then
        JR.setField this "pollsSpace" (JV.bool true)
        return (<- JR.call l_keys "contains_1" #[(JV.int 32)])
    if JR.truth (<- JR.call (JV.str "Up") "equalsIgnoreCase_1" #[l_name]) then
        return (<- JR.call l_keys "contains_1" #[(<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "UP")])
    if JR.truth (<- JR.call (JV.str "Down") "equalsIgnoreCase_1" #[l_name]) then
        return (<- JR.call l_keys "contains_1" #[(<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "DOWN")])
    if JR.truth (<- JR.call (JV.str "Left") "equalsIgnoreCase_1" #[l_name]) then
        return (<- JR.call l_keys "contains_1" #[(<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT")])
    if JR.truth (<- JR.call (JV.str "Right") "equalsIgnoreCase_1" #[l_name]) then
        return (<- JR.call l_keys "contains_1" #[(<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT")])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.call (JV.str "Return") "equalsIgnoreCase_1" #[l_name]) (do pure (<- JR.call (JV.str "NumpadReturn") "equalsIgnoreCase_1" #[l_name]))) (do pure (<- JR.call (JV.str "Fire") "equalsIgnoreCase_1" #[l_name]))) then
        return (<- JR.call l_keys "contains_1" #[(<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM0")])
    for jeach18 in (<- JR.elements l_keys) do
        let mut l_code : JV := jeach18
        if JR.truth (<- JR.cand (<- JR.eq (<- JR.call l_name "length_0" #[]) (JV.int 1)) (do pure (<- JR.eq (<- JR.callStatic "Character" "toLowerCase_1" #[(JR.toC (<- JR.call l_code "intValue_0" #[]))]) (<- JR.callStatic "Character" "toLowerCase_1" #[(<- JR.call l_name "charAt_1" #[(JV.int 0)])])))) then
            return (JV.bool true)
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.call l_name "length_0" #[]) (JV.int 1)) (do pure (<- JR.ge l_code (JV.int 32)))) (do pure (<- JR.le l_code (JV.int 126)))) then
            continue
        try
            if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField (<- JR.callStatic "ABToGBUtil" "getInstance_0" #[]) "abCanvas") JV.null) (do pure (<- JR.call l_name "equalsIgnoreCase_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "ABToGBUtil" "getInstance_0" #[]) "abCanvas") "getKeyName_1" #[l_code])]))) then
                return (JV.bool true)
            pure ()
        catch jex4 =>
            if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
                let mut l_unmapped : JV := jex4
                pure ()
            else
                throw jex4
        pure ()
    return (JV.bool false)


def m_beginLinkedPress_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_sourceName : JV := (JR.arg jargs 1)
    let mut l_targetName : JV := (JR.arg jargs 2)
    let mut l_pointerId : JV := (JR.asI (JR.arg jargs 3))
    let mut l_slots : JV := (JR.arg jargs 4)
    let mut l_sourceSlot : JV := (JR.asI (JR.arg jargs 5))
    let mut l_targetSlot : JV := (JR.asI (JR.arg jargs 6))
    if JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField this "pressedPoints") "containsKey_1" #[l_pointerId])) (do pure (JR.not (<- JR.call (<- JR.getField this "touchPoints") "containsKey_1" #[l_pointerId])))) then
        return (JV.bool false)
    let mut l_sources : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[l_scene, l_sourceName, l_sources])
    let mut l_targets : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[l_scene, l_targetName, l_targets])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_sources "size_0" #[]) (JV.int 1)))
        let mut jfor25 := true
        repeat
            if !jfor25 then
                l_index := (JR.dec l_index)
                pure ()
            jfor25 := false
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_source : JV := (<- JR.call l_sources "get_1" #[l_index])
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_source "isDestroyed_0" #[]) (do pure (JR.not (<- JR.call l_source "isVisible_0" #[])))) (do pure (JR.not (<- JR.getField l_source "sceneLayerVisible")))) (do pure (JR.not (<- JR.call this "inside_2" #[l_source, (<- JR.call (<- JR.getField this "pressedPoints") "get_1" #[l_pointerId])])))) (do pure (JR.not (<- JR.call this "inside_2" #[l_source, (<- JR.call (<- JR.getField this "touchPoints") "get_1" #[l_pointerId])])))) then
                continue
            for jeach19 in (<- JR.elements l_targets) do
                let mut l_target : JV := jeach19
                if JR.truth (<- JR.cor (<- JR.call l_target "isDestroyed_0" #[]) (do pure (JR.not ((<- JR.cor (<- JR.call (<- JR.getField l_source "linkedGDGameLayerList") "contains_1" #[l_target]) (do pure (<- JR.call (<- JR.getField l_target "linkedGDGameLayerList") "contains_1" #[l_source]))))))) then
                    continue
                let _ := (<- JR.call (<- JR.getField this "linkedPresses") "push_1" #[(<- JR.new "GDInstructionState_LinkedPress" #[l_slots, l_sourceSlot, l_targetSlot, (<- JR.getField this "releasedGroups")])])
                let _ := (<- JR.call (<- JR.getField this "releasedGroups") "put_2" #[l_sourceName, l_source])
                let _ := (<- JR.call (<- JR.getField this "releasedGroups") "put_2" #[l_targetName, l_target])
                JR.aset l_slots l_sourceSlot l_source
                JR.aset l_slots l_targetSlot l_target
                return (JV.bool true)
            return (JV.bool false)
        pure ()
    return (JV.bool false)


def m_endLinkedPress_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_saved : JV := (<- JR.call (<- JR.getField this "linkedPresses") "pop_0" #[])
    JR.aset (<- JR.getField l_saved "slots") (<- JR.getField l_saved "sourceSlot") (<- JR.getField l_saved "previousSource")
    JR.aset (<- JR.getField l_saved "slots") (<- JR.getField l_saved "targetSlot") (<- JR.getField l_saved "previousTarget")
    let _ := (<- JR.call (<- JR.getField this "releasedGroups") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "releasedGroups") "putAll_1" #[(<- JR.getField l_saved "previousPicks")])
    pure JV.null


def m_pickPressedGroup_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_group : JV := (JR.arg jargs 2)
    let mut l_button : JV := (JR.arg jargs 3)
    if JR.truth (JR.not (<- JR.call this "pointerDown_1" #[l_button])) then
        return (JV.bool false)
    for jeach20 in (<- JR.elements (<- JR.call (<- JR.getField this "pressedPoints") "values_0" #[])) do
        let mut l_start : JV := jeach20
        if JR.truth (<- JR.call this "pickGroupAt_5" #[l_scene, l_game, l_group, (<- JR.call l_start "getX_0" #[]), (<- JR.call l_start "getY_0" #[])]) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_pickGroupAt_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_group : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_objects : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[l_scene, l_group, l_objects])
    if JR.truth (<- JR.call l_objects "isEmpty_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[l_game, l_group, l_objects])
        pure ()
    let mut l_rectangles : JV := (<- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_objects "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_anyType : JV := (<- JR.call l_objects "get_1" #[l_index])
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (JR.not (<- JR.call l_anyType "isDestroyed_0" #[])) (do pure (<- JR.call this "layerVisible_1" #[(<- JR.getField (<- JR.getField l_anyType "gdObject") "gdLayerName")]))) (do pure (<- JR.call l_rectangles "isInside_6" #[(<- JR.call l_anyType "getXP_0" #[]), (<- JR.call l_anyType "getYP_0" #[]), (<- JR.call l_anyType "getX2_0" #[]), (<- JR.call l_anyType "getY2_0" #[]), (<- JR.call this "groupCoordinate_3" #[l_anyType, l_x, (JV.bool true)]), (<- JR.call this "groupCoordinate_3" #[l_anyType, l_y, (JV.bool false)])]))) (do pure ((<- JR.cor (JR.not (<- JR.call (<- JR.getField this "releasedGroups") "containsKey_1" #[l_group])) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "releasedGroups") "get_1" #[l_group]) "getZP_0" #[]) (<- JR.call l_anyType "getZP_0" #[]))))))) then
                let _ := (<- JR.call (<- JR.getField this "releasedGroups") "put_2" #[l_group, l_anyType])
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    return (<- JR.call (<- JR.getField this "releasedGroups") "containsKey_1" #[l_group])


def m_groupPick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_group : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "releasedGroups") "get_1" #[l_group])


def m_endGroupPick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_group : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "releasedGroups") "remove_1" #[l_group])
    pure JV.null


def m_deleteGroupPick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_group : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "releasedGroups") "containsKey_1" #[l_group])) then
        return (JV.bool false)
    let mut l_picked : JV := (<- JR.call (<- JR.getField this "releasedGroups") "get_1" #[l_group])
    if JR.truth (JR.not (<- JR.call l_picked "isDestroyed_0" #[])) then
        let _ := (<- JR.call l_picked "setDestroyed_1" #[(JV.bool true)])
        pure ()
    return (JV.bool true)


def m_pickAt_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_rectangles : JV := (<- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    let mut l_selected : JV := (JR.asI (JV.int (-1)))
    let mut l_top : JV := (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
    if true then
        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call l_layers "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_i (JV.int 0))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.call this "layerVisible_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")]) (do pure ((<- JR.cor (<- JR.lt l_selected (JV.int 0)) (do pure (<- JR.gt (<- JR.call l_layer "getZP_0" #[]) l_top)))))) (do pure (JR.not (<- JR.call l_layer "isDestroyed_0" #[])))) (do pure (<- JR.call l_rectangles "isInside_6" #[(<- JR.call l_layer "getXP_0" #[]), (<- JR.call l_layer "hitTop_0" #[]), (<- JR.call l_layer "getX2_0" #[]), (<- JR.call l_layer "hitBottom_0" #[]), (<- JR.call this "groupCoordinate_3" #[l_layer, l_x, (JV.bool true)]), (<- JR.call this "groupCoordinate_3" #[l_layer, l_y, (JV.bool false)])]))) then
                l_selected := (JR.asI l_i)
                l_top := (JR.asI (<- JR.call l_layer "getZP_0" #[]))
                pure ()
            l_i := (JR.dec l_i)
            pure ()
        pure ()
    return (JR.asI l_selected)


def m_selectedLayers_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_node : JV := (JR.asI (JR.arg jargs 2))
    let mut l_layers : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[l_scene, l_name, l_layers])
    let _ := (<- JR.call (<- JR.call this "picks_1" #[l_node]) "restrict_1" #[l_layers])
    return (<- JR.call l_layers "toArray_1" #[(<- JR.newArray "L" 1 #[(JV.int 0)])])


def m_picks_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "instancePicks") "containsKey_1" #[l_node])) then
        let _ := (<- JR.call (<- JR.getField this "instancePicks") "put_2" #[l_node, (<- JR.new "GDInstanceSelection" #[])])
        pure ()
    return (<- JR.call (<- JR.getField this "instancePicks") "get_1" #[l_node])


def m_isPicked_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.asI (JR.arg jargs 0))
    let mut l_layer : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.call this "picks_1" #[l_node]) "includes_1" #[l_layer])


def m_pickedLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_node : JV := (JR.asI (JR.arg jargs 2))
    let mut l_candidates : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[l_scene, l_name, l_candidates])
    for jeach21 in (<- JR.elements l_candidates) do
        let mut l_layer : JV := jeach21
        if JR.truth (<- JR.call this "isPicked_2" #[l_node, l_layer]) then
            return l_layer
        pure ()
    throw (<- JR.new "IllegalStateException" #[(<- JR.concat (JV.str "No selected instance of ") l_name)])


def m_finishFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "cancelledDrags") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "relativePointer") "finishFrame_0" #[])
    let _ := (<- JR.call (<- JR.getField this "nearestByNode") "clear_0" #[])
    for jeach22 in (<- JR.elements (<- JR.call (<- JR.getField this "instancePicks") "values_0" #[])) do
        let mut l_selection : JV := jeach22
        let _ := (<- JR.call l_selection "reset_0" #[])
        pure ()
    JR.setField this "touchStarted" (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "touchStarts") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "touchEnds") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "dropped") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "eventNumbers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "clickStarts") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "clickEnds") "clear_0" #[])
    JR.setField this "clickedObject" (JV.str "")
    JR.setField this "resumed" (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "pressed") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "released") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "releasedControllers") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "controllerPresses") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "controllerReleases") "clear_0" #[])
    JR.setField this "sceneStarted" (JV.bool false)
    pure JV.null


def m_setLoopIndex_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "eventNumbers") "put_2" #[l_key, (JR.toD l_index)])
    pure JV.null


def m_eventNumber_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call (<- (do let jmap := (<- JR.getField this "eventNumbers"); let ja : Array JV := #[l_key, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)) "intValue_0" #[]))


def m_structureNumber_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.arg jargs 1)
    let mut l_key : JV := (JR.arg jargs 2)
    let mut l_path : JV := (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat l_array (JV.str "[")) (<- JR.call this "eventNumber_1" #[l_index])) (JV.str "].")) l_key)
    return (JR.asI (JR.toI (<- JR.callStatic "Double" "parseDouble_1" #[(<- (do let jmap := (<- JR.getField this "structureStrings"); let ja : Array JV := #[l_path, (JV.str "0")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])))


def m_readText_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_expression : JV := (JR.arg jargs 2)
    return (<- JR.call (<- JR.new "GDInstructionOperands" #[l_scene, l_game]) "text_1" #[l_expression])


def m_readColor_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_expression : JV := (JR.arg jargs 2)
    return (JR.asI (<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call this "readText_3" #[l_scene, l_game, l_expression])])))


def m_readNumber_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_expression : JV := (JR.arg jargs 2)
    return (JR.asI (JR.toI (<- JR.call this "readDecimal_3" #[l_scene, l_game, l_expression])))


def m_readDecimal_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_expression : JV := (JR.arg jargs 2)
    return (JR.asD (<- JR.call (<- JR.new "GDInstructionOperands" #[l_scene, l_game]) "number_1" #[l_expression]))


def m_repeatExtensionCount_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_expression : JV := (JR.arg jargs 2)
    let mut l_argument : JV := (JR.arg jargs 3)
    let mut l_operands : JV := (<- JR.new "GDInstructionOperands" #[l_scene, l_game])
    let mut l_args : JV := (<- JR.cond (<- JR.call l_argument "isEmpty_0" #[]) (do pure (<- JR.newArray "L" 1 #[(JV.int 1)])) (do pure (<- JR.arrayOf "L" #[(JV.str ""), (<- JR.call l_operands "number_1" #[l_argument])])))
    let _ := (<- JR.call l_expression "processExtensionParams_4" #[l_args, (<- JR.newArray "I" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "J" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "F" 1 #[(<- JR.alen l_args)])])
    return (JR.asI (<- JR.call ((<- JR.call l_expression "getReturnValue_0" #[])) "intValue_0" #[]))


def m_repeatCount_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_expression : JV := (JR.arg jargs 2)
    return (JR.asI (JR.toI (<- JR.call (<- JR.new "GDInstructionOperands" #[l_scene, l_game]) "number_1" #[l_expression])))


def m_sineMotion_11 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y : JV := (JR.asD (JR.arg jargs 3))
    let mut l_horizontal : JV := (JR.asD (JR.arg jargs 4))
    let mut l_vertical : JV := (JR.asD (JR.arg jargs 5))
    let mut l_speedX : JV := (JR.asD (JR.arg jargs 6))
    let mut l_speedY : JV := (JR.asD (JR.arg jargs 7))
    let mut l_phaseX : JV := (JR.asD (JR.arg jargs 8))
    let mut l_phaseY : JV := (JR.asD (JR.arg jargs 9))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 10))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor28 := true
        repeat
            if !jfor28 then
                l_i := (JR.inc l_i)
                pure ()
            jfor28 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.cor (<- JR.call l_layer "isDestroyed_0" #[]) (do pure (JR.not (<- JR.call this "enabled_2" #[l_layer, l_behavior])))) then
                continue
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "oscillations") "containsKey_1" #[l_layer])) then
                let mut l_initial : JV := (<- JR.cand (<- JR.eq l_x (JV.double 0.0)) (do pure (<- JR.eq l_y (JV.double 0.0))))
                let _ := (<- JR.call (<- JR.getField this "oscillations") "put_2" #[l_layer, (<- JR.arrayOf "D" #[(<- JR.cond l_initial (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])) (do pure l_x)), (<- JR.cond l_initial (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[])) (do pure l_y)), l_phaseX, l_phaseY])])
                pure ()
            let mut l_location : JV := (<- JR.call (<- JR.getField this "oscillations") "get_1" #[l_layer])
            let mut l_left : JV := (JR.asI (<- JR.cond (<- JR.eq l_horizontal (JV.double 0.0)) (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])) (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.aget l_location (JV.int 0)) (<- JR.mul (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[(<- JR.aget l_location (JV.int 2))])]) l_horizontal))])))))
            let mut l_top : JV := (JR.asI (<- JR.cond (<- JR.eq l_vertical (JV.double 0.0)) (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[])) (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.aget l_location (JV.int 1)) (<- JR.mul (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[(<- JR.aget l_location (JV.int 3))])]) l_vertical))])))))
            let _ := (<- JR.call l_layer "setPosition_3" #[l_left, l_top, (<- JR.call l_layer "getZP_0" #[])])
            let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
            JR.aset l_location (JV.int 2) (JR.asD (<- JR.rem ((<- JR.add (<- JR.aget l_location (JV.int 2)) (<- JR.mul (<- JR.mul l_speedX (JR.toD l_elapsed)) (JV.double 0.001)))) (JV.double 360.0)))
            JR.aset l_location (JV.int 3) (JR.asD (<- JR.rem ((<- JR.add (<- JR.aget l_location (JV.int 3)) (<- JR.mul (<- JR.mul l_speedY (JR.toD l_elapsed)) (JV.double 0.001)))) (JV.double 360.0)))
            pure ()
        pure ()
    pure JV.null


def m_attached_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_child : JV := (JR.arg jargs 0)
    let mut l_base : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.cand (<- JR.call (<- JR.getField this "attachments") "containsKey_1" #[l_child]) (do pure (<- JR.eq (<- JR.getField (<- JR.call (<- JR.getField this "attachments") "get_1" #[l_child]) "base") l_base))) (do pure (JR.not (<- JR.call l_base "isDestroyed_0" #[]))))


def m_stick_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_child : JV := (JR.arg jargs 0)
    let mut l_base : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.ne l_child l_base) then
        let _ := (<- JR.call (<- JR.getField this "attachments") "put_2" #[l_child, (<- JR.new "GDInstructionState_Attachment" #[l_child, l_base])])
        pure ()
    pure JV.null


def m_unstick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_child : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "attachments") "remove_1" #[l_child])
    pure JV.null


def m_updateAttachments_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "attachments") "isEmpty_0" #[])) then
        for jeach23 in (<- JR.elements (<- JR.call (<- JR.getField this "attachments") "keySet_0" #[])) do
            let mut l_child : JV := jeach23
            let mut l_attachment : JV := (<- JR.call (<- JR.getField this "attachments") "get_1" #[l_child])
            if JR.truth (<- JR.cand (JR.not (<- JR.call l_child "isDestroyed_0" #[])) (do pure (JR.not (<- JR.call (<- JR.getField l_attachment "base") "isDestroyed_0" #[])))) then
                let _ := (<- JR.call l_attachment "apply_1" #[l_child])
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_registerPlacementDepth_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_logicalDepth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_zeroDefault : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (<- JR.getField l_anyType "gdLayerName")
    let mut l_offset : JV := (JR.asI (<- JR.sub (<- JR.getField l_anyType "zOrder") l_logicalDepth))
    JR.setField l_anyType "placementDepthBase" (JR.asI l_offset)
    let _ := (<- JR.call (<- JR.getField this "depthOffsets") "put_2" #[l_layer, l_offset])
    let mut l_next : JV := (JR.asI (<- JR.cond l_zeroDefault (do pure l_offset) (do pure (<- JR.cond (<- JR.eq (<- JR.getField l_anyType "zOrder") (<- JR.getStatic "Integer" "MAX_VALUE")) (do pure (<- JR.getStatic "Integer" "MAX_VALUE")) (do pure (<- JR.add (<- JR.getField l_anyType "zOrder") (JV.int 1)))))))
    if JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField this "creationDepths") "containsKey_1" #[l_layer])) (do pure (<- JR.gt (JR.toD l_next) (<- JR.call (<- JR.getField this "creationDepths") "get_1" #[l_layer])))) then
        let _ := (<- JR.call (<- JR.getField this "creationDepths") "put_2" #[l_layer, l_next])
        pure ()
    pure JV.null


def m_layerDepthOffset_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asI (<- (do let jmap := (<- JR.getField this "depthOffsets"); let ja : Array JV := #[l_layer, (<- JR.cond (<- JR.call l_layer "isEmpty_0" #[]) (do pure (JV.int 200)) (do pure (JV.int 0)))]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))


def m_creationDepth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asI (<- (do let jmap := (<- JR.getField this "creationDepths"); let ja : Array JV := #[l_layer, (<- JR.call this "layerDepthOffset_1" #[l_layer])]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))


def m_sortByY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_depth : JV := (JR.asI (<- JR.add (<- JR.getField (<- JR.getField l_layer "gdObject") "placementDepthBase") (<- JR.call l_layer "getYP_0" #[])))
    if JR.truth (<- JR.ne l_depth (<- JR.call l_layer "getZP_0" #[])) then
        JR.setField (<- JR.getField l_layer "gdObject") "zOrder" (JR.asI l_depth)
        let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.call l_layer "getXP_0" #[]), (<- JR.call l_layer "getYP_0" #[]), l_depth])
        let _ := (<- JR.call this "updateDepth_1" #[l_layer])
        pure ()
    pure JV.null


def m_updateDepth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.getField this "initialDepthChecked")) then
        JR.setField this "initialDepthPending" (JV.bool true)
        pure ()
    let _ := (<- JR.call (<- JR.getField this "layerManager") "update_1" #[l_layer])
    pure JV.null


def m_initializeDepthOrder_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (<- JR.call (<- JR.getField this "layerManager") "getSize_0" #[]))
    if JR.truth (<- JR.eq l_count (JV.int 0)) then
        return JV.null
    let mut l_previous : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_count)) then break
            if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.getField this "layerManager") "getLayerAt_1" #[l_i]) "AllBinaryLayer") then
                let mut l_item : JV := (<- JR.call (<- JR.getField this "layerManager") "getLayerAt_1" #[l_i])
                if JR.truth (<- JR.gt (<- JR.call l_item "getZP_0" #[]) l_previous) then
                    let _ := (<- JR.call (<- JR.getField this "layerManager") "update_1" #[l_item])
                    pure ()
                else
                    l_previous := (JR.asI (<- JR.call l_item "getZP_0" #[]))
                    pure ()
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    JR.setField this "initialDepthChecked" (JV.bool true)
    JR.setField this "initialDepthPending" (JV.bool false)
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "shadows") "isEmpty_0" #[])) then
        let mut l_trails : JV := (<- JR.call (<- JR.call (<- JR.getField this "shadows") "values_0" #[]) "iterator_0" #[])
        repeat
            if !(JR.truth (<- JR.call l_trails "hasNext_0" #[])) then break
            if JR.truth (<- JR.call (<- JR.call l_trails "next_0" #[]) "expired_0" #[]) then
                let _ := (<- JR.call l_trails "remove_0" #[])
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.getField this "initialDepthPending") then
        let _ := (<- JR.call this "initializeDepthOrder_0" #[])
        pure ()
    let _ := (<- JR.call this "resumeDueCalls_0" #[])
    let _ := (<- JR.call (<- JR.getField this "tweens") "update_1" #[(<- JR.getField this "sceneMillis")])
    let _ := (<- JR.call this "finishDragReturns_0" #[])
    let mut l_now : JV := (JR.asJ (<- JR.callStatic "System" "currentTimeMillis_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "fades") "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_i (JV.int 0))) then break
            if JR.truth (<- JR.call (<- JR.call (<- JR.getField this "fades") "get_1" #[l_i]) "step_1" #[l_now]) then
                let _ := (<- JR.call (<- JR.getField this "fades") "remove_1" #[l_i])
                pure ()
            l_i := (JR.dec l_i)
            pure ()
        pure ()
    let mut l_response : JV := JV.null
    repeat
        l_response := (<- JR.call (<- JR.getField this "responses") "poll_0" #[])
        
        if !(JR.truth (<- JR.ne (l_response) JV.null)) then break
        if JR.truth (<- JR.eq (<- JR.getField l_response "generation") (<- JR.getField this "generation")) then
            let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[l_scene, (<- JR.getField l_response "destination"), (<- JR.getField l_response "body")])
            for jeach24 in (<- JR.elements (<- JR.getField l_response "continuation")) do
                let mut l_action : JV := jeach24
                let _ := (<- JR.call l_action "process_0" #[])
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_channel_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_game : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_action : JV := (JR.arg jargs 2)
    let mut l_volume : JV := (JR.asI (JR.arg jargs 3))
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 4))
    if JR.truth (<- JR.cor (<- JR.call (JV.str "FadeMusicVolume") "equals_1" #[l_action]) (do pure (<- JR.call (JV.str "FadeSoundVolume") "equals_1" #[l_action]))) then
        let mut l_channels : JV := (<- JR.cond (<- JR.call (JV.str "FadeSoundVolume") "equals_1" #[l_action]) (do pure (<- JR.getField l_game "soundChannels")) (do pure (<- JR.getField l_game "musicChannels")))
        if JR.truth (JR.not (<- JR.call l_channels "containsKey_1" #[l_index])) then
            return JV.null
        if true then
            let mut l_j : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "fades") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_j (JV.int 0))) then break
                let mut l_current : JV := (<- JR.call (<- JR.getField this "fades") "get_1" #[l_j])
                if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField l_current "channels") l_channels) (do pure (<- JR.eq (<- JR.getField l_current "index") l_index))) then
                    let _ := (<- JR.call (<- JR.getField this "fades") "remove_1" #[l_j])
                    pure ()
                l_j := (JR.dec l_j)
                pure ()
            pure ()
        let mut l_fade : JV := (<- JR.new "GDInstructionState_Fade" #[l_channels, l_index, l_volume, (JR.toJ ((<- JR.mul l_seconds (JV.double 1000.0))))])
        if JR.truth (JR.not (<- JR.call l_fade "step_1" #[(<- JR.callStatic "System" "currentTimeMillis_0" #[])])) then
            let _ := (<- JR.call (<- JR.getField this "fades") "add_1" #[l_fade])
            pure ()
        return JV.null
    let mut l_music : JV := (<- JR.cor (<- JR.call (JV.str "PauseMusicChannel") "equals_1" #[l_action]) (do pure (<- JR.call (JV.str "ResumeMusicChannel") "equals_1" #[l_action])))
    let mut l_sound : JV := (<- JR.call ((<- JR.cond l_music (do pure (<- JR.getField l_game "musicChannels")) (do pure (<- JR.getField l_game "soundChannels")))) "get_1" #[l_index])
    if JR.truth (<- JR.eq l_sound JV.null) then
        return JV.null
    if JR.truth (<- JR.cor (<- JR.call (JV.str "PauseSoundCanal") "equals_1" #[l_action]) (do pure (<- JR.call (JV.str "PauseMusicChannel") "equals_1" #[l_action]))) then
        if JR.truth (JR.not (<- JR.getField l_sound "paused")) then
            let _ := (<- JR.call (<- JR.getField l_sound "player") "stop_0" #[])
            JR.setField l_sound "paused" (JV.bool true)
            pure ()
        pure ()
    else
        if JR.truth (<- JR.getField l_sound "paused") then
            let mut l_pausedAt : JV := (JR.asJ (<- JR.call (<- JR.getField l_sound "player") "getMediaTime_0" #[]))
            if JR.truth (<- JR.gt l_pausedAt (JV.long 0)) then
                let _ := (<- JR.call (<- JR.getField l_sound "player") "setMediaTime_1" #[l_pausedAt])
                let _ := (<- JR.call (<- JR.call (<- JR.getField l_sound "player") "getPlayerP_0" #[]) "start_0" #[])
                pure ()
            else
                let _ := (<- JR.call (<- JR.getField l_sound "player") "start_0" #[])
                pure ()
            JR.setField l_sound "paused" (JV.bool false)
            pure ()
    pure JV.null


def m_effects_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "effects") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "effects") "put_2" #[l_layer, (<- JR.new "HashMap" #[])])
        pure ()
    return (<- JR.call (<- JR.getField this "effects") "get_1" #[l_layer])


def m_deleteStorage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_client : JV := (JR.arg jargs 1)
    let mut l_storageFile : JV := (<- JR.new "JSONPersistance" #[l_name])
    let _ := (<- JR.call l_storageFile "loadAll_1" #[l_client])
    let _ := (<- JR.call l_storageFile "deleteAll_1" #[l_client])
    let _ := (<- JR.call this "unloadStorage_1" #[l_name])
    pure JV.null


def m_unloadStorage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "storage") "remove_1" #[l_name])
    pure JV.null


def m_storeValue_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_record : JV := (JR.arg jargs 1)
    let mut l_path : JV := (JR.arg jargs 2)
    let mut l_value : JV := (JR.arg jargs 3)
    let mut l_client : JV := (JR.arg jargs 4)
    let mut l_parent : JV := l_record
    let mut l_begin : JV := (JR.asI (JV.int 0))
    let mut l_slash : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 47)]))
    repeat
        if !(JR.truth (<- JR.ge l_slash (JV.int 0))) then break
        let mut l_key : JV := (<- JR.call l_path "substring_2" #[l_begin, l_slash])
        if JR.truth (JR.not (<- JR.call l_parent "has_1" #[l_key])) then
            let _ := (<- JR.call l_parent "put_2" #[l_key, (<- JR.new "JSONObject" #[])])
            pure ()
        l_parent := (<- JR.call l_parent "getJSONObject_1" #[l_key])
        l_begin := (JR.asI (<- JR.add l_slash (JV.int 1)))
        l_slash := (JR.asI (<- JR.call l_path "indexOf_2" #[(JV.char 47), l_begin]))
        pure ()
    let mut l_key : JV := (<- JR.call l_path "substring_1" #[l_begin])
    if JR.truth (<- JR.cand (<- JR.call l_parent "has_1" #[l_key]) (do pure (JR.not ((<- JR.instanceOf (<- JR.call l_parent "get_1" #[l_key]) "JSONObject"))))) then
        let _ := (<- JR.call l_parent "put_2" #[l_key, l_value])
        pure ()
    else
        if JR.truth (JR.not (<- JR.call l_parent "has_1" #[l_key])) then
            let _ := (<- JR.call l_parent "put_2" #[l_key, (<- JR.new "JSONObject" #[])])
            pure ()
        let _ := (<- JR.call (<- JR.call l_parent "getJSONObject_1" #[l_key]) "put_2" #[(JV.str "value"), l_value])
        pure ()
    let _ := (<- JR.call (<- JR.new "JSONPersistance" #[l_name]) "save_2" #[l_client, (<- JR.call l_record "toString_0" #[])])
    let _ := (<- JR.call this "refreshStorage_2" #[l_name, l_record])
    pure JV.null


def m_refreshStorage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_record : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "storage") "containsKey_1" #[l_name]) then
        let _ := (<- JR.call (<- JR.getField this "storage") "put_2" #[l_name, l_record])
        pure ()
    pure JV.null


def m_load_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_client : JV := (JR.arg jargs 1)
    let mut l_cache : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.cand (JR.not l_cache) (do pure (<- JR.call (<- JR.getField this "storage") "containsKey_1" #[l_name]))) then
        return (<- JR.call (<- JR.getField this "storage") "get_1" #[l_name])
    let mut l_persistence : JV := (<- JR.new "JSONPersistance" #[l_name])
    let _ := (<- JR.call l_persistence "loadAll_1" #[l_client])
    let mut l_json : JV := (<- JR.call l_persistence "getJSONAsString_0" #[])
    let mut l_result : JV := (<- JR.cond (<- JR.call l_json "isEmpty_0" #[]) (do pure (<- JR.new "JSONObject" #[])) (do pure (<- JR.call (<- JR.new "JSONTokener" #[l_json]) "nextValue_0" #[])))
    if JR.truth l_cache then
        let _ := (<- JR.call (<- JR.getField this "storage") "put_2" #[l_name, l_result])
        pure ()
    return l_result


def m_request_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_url : JV := (JR.arg jargs 0)
    let mut l_body : JV := (JR.arg jargs 1)
    let mut l_method : JV := (JR.arg jargs 2)
    let mut l_contentType : JV := (JR.arg jargs 3)
    let mut l_result : JV := (JR.arg jargs 4)
    let mut l_error : JV := (JR.arg jargs 5)
    let mut l_continuation : JV := (JR.arg jargs 6)
    let mut l_token : JV := (JR.asI (<- JR.getField this "generation"))
    let mut l_worker : JV := (<- JR.new "Thread" #[(<- JR.newWith "GDInstructionState_jAnon2" this #[("jc_url", l_url), ("jc_method", l_method), ("jc_contentType", l_contentType), ("jc_body", l_body), ("jc_token", l_token), ("jc_result", l_result), ("jc_continuation", l_continuation), ("jc_error", l_error)] #[]), (JV.str "GD request")])
    let _ := (<- JR.call l_worker "setDaemon_1" #[(JV.bool true)])
    let _ := (<- JR.call l_worker "start_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDInstructionState",
    javaName := "org.allbinary.game.canvas.GDInstructionState",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("dialogue", JV.null), ("layerManager", JV.null), ("variables", JV.null), ("quests", JV.null), ("layerTimeScale", JV.null), ("cameraZooms", JV.null), ("dungeonLayers", JV.null), ("cameraAngles", JV.null), ("cameraX", JV.null), ("cameraY", JV.null), ("originalColors", JV.null), ("effects", JV.null), ("storage", JV.null), ("down", JV.null), ("pressed", JV.null), ("released", JV.null), ("releasedControllers", JV.null), ("voiceRecognition", JV.null), ("controllerPresses", JV.null), ("controllerReleases", JV.null), ("heldButtons", JV.null), ("controllerDown", JV.null), ("sceneStarted", (JV.bool false)), ("fades", JV.null), ("responses", JV.null), ("heldEvents", JV.null), ("opened", (JV.bool false)), ("resumed", (JV.bool false)), ("touchStarted", (JV.bool false)), ("attracted", JV.null), ("curves", JV.null), ("swipe", JV.null), ("objectSwipe", JV.null), ("touchStarts", JV.null), ("touchEnds", JV.null), ("layerListMap", JV.null), ("touchPoints", JV.null), ("structureStrings", JV.null), ("clickedObject", JV.null), ("pressedPoints", JV.null), ("clickStarts", JV.null), ("clickEnds", JV.null), ("layersVisible", JV.null), ("disabledBehaviors", JV.null), ("bombCandidates", JV.null), ("stacks", JV.null), ("flipNames", JV.null), ("spritePoints", JV.null), ("reflections", JV.null), ("pressedButton", (JV.int 0)), ("pressNumber", (JV.long 0)), ("randomIndex", (JV.int 0)), ("selectorStart", (JV.long 0)), ("switches", JV.null), ("previousSwitches", JV.null), ("selectedTool", JV.null), ("shadows", JV.null), ("panelControls", JV.null), ("eventForces", JV.null), ("joystickPads", JV.null), ("stickAngles", JV.null), ("touchSticks", JV.null), ("idlePoint", JV.null), ("dialogs", JV.null), ("titleClicks", JV.null), ("orbits", JV.null), ("sceneFractions", JV.null), ("eventNumbers", JV.null), ("groupCamera", (JV.bool false)), ("drags", JV.null), ("dropped", JV.null), ("dragOrigins", JV.null), ("dragReturns", JV.null), ("cancelledDrags", JV.null), ("spawners", JV.null), ("linkMotion", JV.null), ("sliderValues", JV.null), ("sliderMaximum", JV.null), ("viewControls", JV.null), ("controlPointers", JV.null), ("sampledX", (JV.int 0)), ("sampledY", (JV.int 0)), ("sampledColor", (JV.int 0)), ("sampled", (JV.bool false)), ("strokeLayers", JV.null), ("strokeBackground", (JV.int 0)), ("displayImageUnavailable", (JV.bool false)), ("noise", JV.null), ("fieldPaths", JV.null), ("noiseFrequencies", JV.null), ("noiseOctaves", JV.null), ("noisePersistence", JV.null), ("noiseLacunarity", JV.null), ("rayX", (JV.double 0.0)), ("rayY", (JV.double 0.0)), ("rayZ", (JV.double 0.0)), ("rayDX", (JV.double 0.0)), ("rayDY", (JV.double 0.0)), ("rayDZ", (JV.double 0.0)), ("intersectionX", (JV.double 0.0)), ("intersectionY", (JV.double 0.0)), ("hasViewRay", (JV.bool false)), ("cameraPitch", (JV.double 0.0)), ("cameraYaw", (JV.double 0.0)), ("relativePointer", JV.null), ("timeScale", (JV.double 0.0)), ("dialogueDelta", (JV.double 0.0)), ("orientationListening", (JV.bool false)), ("orientationAvailable", (JV.bool false)), ("orientationFromDevice", (JV.bool false)), ("alpha", (JV.double 0.0)), ("beta", (JV.double 0.0)), ("gamma", (JV.double 0.0)), ("saves", JV.null), ("flock", JV.null), ("vibration", JV.null), ("sceneMillis", (JV.long 0)), ("objectTimers", JV.null), ("tweens", JV.null), ("cursorSampleFrame", (JV.long 0)), ("lastCursorMotion", (JV.long 0)), ("cursorX", (JV.int 0)), ("cursorY", (JV.int 0)), ("movedCursor", (JV.bool false)), ("deferred", JV.null), ("timerStarts", JV.null), ("pausedTimers", JV.null), ("sceneRemainder", (JV.double 0.0)), ("layerRemainders", JV.null), ("layerDeltas", JV.null), ("frameTimes", JV.null), ("framesPerSecond", (JV.double 0.0)), ("frameIndex", (JV.long 0)), ("generation", (JV.int 0)), ("lights", JV.null), ("topDown", JV.null), ("roomCamera", JV.null), ("unitSelection", JV.null), ("sliderNumbers", JV.null), ("paths", JV.null), ("navigation", JV.null), ("flashes", JV.null), ("platforms", JV.null), ("hedgehog", JV.null), ("worlds", JV.null), ("jointConnectors", JV.null), ("externalX", (JV.int 0)), ("externalY", (JV.int 0)), ("worldImages", JV.null), ("followedViews", JV.null), ("followLimits", JV.null), ("lastPressedCode", (JV.int 0)), ("keySeen", (JV.bool false)), ("polledLetters", (JV.int 0)), ("controllerNames", JV.null), ("controllerButtons", JV.null), ("lastButtonIds", JV.null), ("stickPositions", JV.null), ("pollsSpace", (JV.bool false)), ("pollsControl", (JV.bool false)), ("releasedGroups", JV.null), ("linkedPresses", JV.null), ("nearestByNode", JV.null), ("instanceRandom", JV.null), ("instancePicks", JV.null), ("oscillations", JV.null), ("attachments", JV.null), ("depthOffsets", JV.null), ("creationDepths", JV.null), ("initialDepthPending", (JV.bool false)), ("initialDepthChecked", (JV.bool false))],
    statics := #[("RETURN_TWEEN", (JV.str "__CancellableDraggable")), ("orientationSource", JV.null), ("NO_PHYSICS_POINTER", (JV.int 0))],
    methods := #[
        ("cameraZoom_1", #["String"], false, m_cameraZoom_1), 
        ("setCameraZoom_2", #["String", "double"], false, m_setCameraZoom_2), 
        ("copyCameraAngle_2", #["String", "String"], false, m_copyCameraAngle_2), 
        ("cameraLeft_1", #["String"], false, m_cameraLeft_1), 
        ("cameraTop_1", #["String"], false, m_cameraTop_1), 
        ("installVoiceRecognition_1", #["GDVoiceRecognition"], false, m_installVoiceRecognition_1), 
        ("firstMatch_2", #["int", "boolean"], false, m_firstMatch_2), 
        ("booleanArgument_3", #["AnyArr", "intArr", "int"], false, m_booleanArgument_3), 
        ("swipePoint_1", #["String"], false, m_swipePoint_1), 
        ("layerVisible_1", #["String"], false, m_layerVisible_1), 
        ("setLayerVisible_2", #["String", "boolean"], false, m_setLayerVisible_2), 
        ("initiallyHidden_1", #["String"], false, m_initiallyHidden_1), 
        ("inside_2", #["GDGameLayer", "GPoint"], false, m_inside_2), 
        ("inside_3", #["GDGameLayer", "int", "int"], false, m_inside_3), 
        ("enableBehavior_3", #["GDGameLayer", "String", "boolean"], false, m_enableBehavior_3), 
        ("initializeBombPlayer_6", #["GDGameLayer", "String", "double", "double", "double", "String"], false, m_initializeBombPlayer_6), 
        ("enabled_2", #["GDGameLayer", "String"], false, m_enabled_2), 
        ("stack_1", #["GDGameLayer"], false, m_stack_1), 
        ("configureFlip_3", #["GDGameLayer", "String", "String"], false, m_configureFlip_3), 
        ("flipped_1", #["GDGameLayer"], false, m_flipped_1), 
        ("flip_2", #["GDGameLayer", "boolean"], false, m_flip_2), 
        ("needsSpritePoints_0", #[], false, m_needsSpritePoints_0), 
        ("registerPoint_5", #["String", "int", "String", "int", "int"], false, m_registerPoint_5), 
        ("registerPoint_7", #["String", "int", "String", "int", "int", "int", "int"], false, m_registerPoint_7), 
        ("hasOffsetOrigin_2", #["GDObject", "String"], false, m_hasOffsetOrigin_2), 
        ("spriteWorldPoint_3", #["GDObject", "String", "boolean"], false, m_spriteWorldPoint_3), 
        ("pointOffset_4", #["GDGameLayer", "String", "int", "int"], false, m_pointOffset_4), 
        ("pointerDown_1", #["String"], false, m_pointerDown_1), 
        ("pressNumber_0", #[], false, m_pressNumber_0), 
        ("touchBeganOnSide_2", #["boolean", "int"], false, m_touchBeganOnSide_2), 
        ("pointerDown_0", #[], false, m_pointerDown_0), 
        ("randomIndex_0", #[], false, m_randomIndex_0), 
        ("chooseRandom_2", #["BasicArrayList", "int"], false, m_chooseRandom_2), 
        ("pressedCenter_3", #["BasicArrayList", "boolean", "int"], false, m_pressedCenter_3), 
        ("startingSelectors_0", #[], false, m_startingSelectors_0), 
        ("updateSelector_1", #["GDGameLayer"], false, m_updateSelector_1), 
        ("pressingAny_1", #["BasicArrayList"], false, m_pressingAny_1), 
        ("hasPointerInput_0", #[], false, m_hasPointerInput_0), 
        ("updateSwitch_2", #["GDGameLayer", "boolean"], false, m_updateSwitch_2), 
        ("setSwitch_2", #["GDGameLayer", "boolean"], false, m_setSwitch_2), 
        ("checked_1", #["GDGameLayer"], false, m_checked_1), 
        ("justSwitched_2", #["GDGameLayer", "boolean"], false, m_justSwitched_2), 
        ("registerTouchStick_3", #["int", "String", "BasicArrayList"], false, m_registerTouchStick_3), 
        ("touchStick_3", #["int", "String", "boolean"], false, m_touchStick_3), 
        ("stickPosition_1", #["GDGameLayer"], false, m_stickPosition_1), 
        ("joystick_2", #["GDGameLayer", "boolean"], false, m_joystick_2), 
        ("activateJoystick_2", #["GDGameLayer", "GDExtensionObjectList"], false, m_activateJoystick_2), 
        ("pressingX_1", #["GDGameLayer"], false, m_pressingX_1), 
        ("pressedOutside_1", #["GDGameLayer"], false, m_pressedOutside_1), 
        ("pressing_1", #["GDGameLayer"], false, m_pressing_1), 
        ("overPointer_3", #["GDGameLayer", "int", "int"], false, m_overPointer_3), 
        ("hovered_3", #["GDGameLayer", "int", "int"], false, m_hovered_3), 
        ("clickedIndex_1", #["BasicArrayList"], false, m_clickedIndex_1), 
        ("updateInputFocus_1", #["GDGameLayer"], false, m_updateInputFocus_1), 
        ("insideChoice_4", #["GDGameLayer", "GPoint", "intArr", "int"], true, m_insideChoice_4), 
        ("dialogCoordinate_2", #["GDGameLayer", "boolean"], false, m_dialogCoordinate_2), 
        ("titleHit_2", #["GDGameLayer", "intArr"], false, m_titleHit_2), 
        ("choiceClicked_2", #["GDGameLayer", "intArr"], false, m_choiceClicked_2), 
        ("hasDialogueClick_0", #[], false, m_hasDialogueClick_0), 
        ("clicked_1", #["GDGameLayer"], false, m_clicked_1), 
        ("groupCoordinate_3", #["GDGameLayer", "int", "boolean"], false, m_groupCoordinate_3), 
        ("overNamedObjects_4", #["GDSceneGlobals", "GDGlobals", "String", "GPoint"], false, m_overNamedObjects_4), 
        ("usesGroupCamera_1", #["String"], false, m_usesGroupCamera_1), 
        ("dragCancelled_1", #["GDGameLayer"], false, m_dragCancelled_1), 
        ("cancelDrag_3", #["GDGameLayer", "long", "String"], false, m_cancelDrag_3), 
        ("finishDragReturns_0", #[], false, m_finishDragReturns_0), 
        ("dragging_2", #["GDGameLayer", "String"], false, m_dragging_2), 
        ("dropped_1", #["GDGameLayer"], false, m_dropped_1), 
        ("beginDrag_5", #["int", "BasicArrayList", "String", "double", "double"], false, m_beginDrag_5), 
        ("startTouch_2", #["int", "GPoint"], false, m_startTouch_2), 
        ("moveTouch_3", #["int", "GPoint", "boolean"], false, m_moveTouch_3), 
        ("updateButton_14", #["GDGameLayer", "String", "String", "String", "String", "String", "String", "String", "long", "long", "int", "String", "int", "int"], false, m_updateButton_14), 
        ("spawner_1", #["GDGameLayer"], false, m_spawner_1), 
        ("stepLinkedPaths_8", #["BasicArrayList", "String", "long", "double", "double", "boolean", "double", "double"], false, m_stepLinkedPaths_8), 
        ("stepTurrets_3", #["BasicArrayList", "String", "long"], false, m_stepTurrets_3), 
        ("updateAbilities_1", #["GDGameLayer"], false, m_updateAbilities_1), 
        ("updateScroll_1", #["GDGameLayer"], false, m_updateScroll_1), 
        ("pinching_0", #[], false, m_pinching_0), 
        ("pinchCenter_2", #["boolean", "String"], false, m_pinchCenter_2), 
        ("startedTouches_0", #[], false, m_startedTouches_0), 
        ("hasPointer_1", #["int"], false, m_hasPointer_1), 
        ("startedId_1", #["int"], false, m_startedId_1), 
        ("hasTouchEnded_0", #[], false, m_hasTouchEnded_0), 
        ("ended_1", #["int"], false, m_ended_1), 
        ("touchCoordinate_2", #["int", "boolean"], false, m_touchCoordinate_2), 
        ("draggingControl_1", #["GDGameLayer"], false, m_draggingControl_1), 
        ("hasViewControl_1", #["GDGameLayer"], false, m_hasViewControl_1), 
        ("addViewControl_1", #["GDGameLayer"], false, m_addViewControl_1), 
        ("controlInput_4", #["int", "GPoint", "boolean", "boolean"], false, m_controlInput_4), 
        ("addStrokeSurface_5", #["GDGameLayer", "int", "int", "int", "int"], false, m_addStrokeSurface_5), 
        ("renderStroke_2", #["GDGameLayer", "GDGameLayer"], false, m_renderStroke_2), 
        ("forgetStroke_1", #["GDGameLayer"], false, m_forgetStroke_1), 
        ("strokePixel_2", #["int", "int"], false, m_strokePixel_2), 
        ("channel_3", #["String", "int", "int"], false, m_channel_3), 
        ("addFieldPath_4", #["GDGameLayer", "double", "double", "double"], false, m_addFieldPath_4), 
        ("noise2d_3", #["String", "double", "double"], false, m_noise2d_3), 
        ("setViewRay_6", #["double", "double", "double", "double", "double", "double"], false, m_setViewRay_6), 
        ("listenForOrientation_1", #["boolean"], false, m_listenForOrientation_1), 
        ("orientationActive_0", #[], false, m_orientationActive_0), 
        ("orientationSample_3", #["double", "double", "double"], false, m_orientationSample_3), 
        ("keyboardOrientation_1", #["long"], false, m_keyboardOrientation_1), 
        ("orientationAlpha_0", #[], false, m_orientationAlpha_0), 
        ("orientationBeta_0", #[], false, m_orientationBeta_0), 
        ("orientationGamma_0", #[], false, m_orientationGamma_0), 
        ("objectTimer_2", #["GDGameLayer", "String"], false, m_objectTimer_2), 
        ("resetObjectTimer_2", #["GDGameLayer", "String"], false, m_resetObjectTimer_2), 
        ("pauseObjectTimer_3", #["GDGameLayer", "String", "boolean"], false, m_pauseObjectTimer_3), 
        ("hasObjectTimer_2", #["GDGameLayer", "String"], false, m_hasObjectTimer_2), 
        ("objectTimerPaused_2", #["GDGameLayer", "String"], false, m_objectTimerPaused_2), 
        ("objectTimerReached_3", #["GDGameLayer", "String", "double"], false, m_objectTimerReached_3), 
        ("readObjectTimer_2", #["GDGameLayer", "String"], false, m_readObjectTimer_2), 
        ("removeObjectTimer_2", #["GDGameLayer", "String"], false, m_removeObjectTimer_2), 
        ("objectSeconds_2", #["GDGameLayer", "String"], false, m_objectSeconds_2), 
        ("sceneTime_0", #[], false, m_sceneTime_0), 
        ("cursorMoving_2", #["int", "int"], false, m_cursorMoving_2), 
        ("cursorStill_3", #["int", "int", "double"], false, m_cursorStill_3), 
        ("afterSeconds_2", #["double", "Runnable"], false, m_afterSeconds_2_double_Runnable), 
        ("afterSeconds_2", #["double", "GDNode"], false, m_afterSeconds_2_double_GDNode), 
        ("resumeDueCalls_0", #[], false, m_resumeDueCalls_0), 
        ("removeTimer_1", #["String"], false, m_removeTimer_1), 
        ("timerPaused_1", #["String"], false, m_timerPaused_1), 
        ("pauseTimer_2", #["String", "boolean"], false, m_pauseTimer_2), 
        ("resetTimer_1", #["String"], false, m_resetTimer_1), 
        ("repeatEvery_2", #["String", "double"], false, m_repeatEvery_2), 
        ("timerSeconds_1", #["String"], false, m_timerSeconds_1), 
        ("recordFrame_1", #["long"], false, m_recordFrame_1), 
        ("frameRate_0", #[], false, m_frameRate_0), 
        ("showFrameRate_3", #["BasicArrayList", "String", "int"], false, m_showFrameRate_3), 
        ("frameIndex_0", #[], false, m_frameIndex_0), 
        ("beginFrame_1", #["long"], false, m_beginFrame_1), 
        ("beginFrame_2", #["long", "int"], false, m_beginFrame_2), 
        ("layerDelta_2", #["String", "long"], false, m_layerDelta_2), 
        ("open_0", #[], false, m_open_0), 
        ("flash_4", #["GDGameLayer", "String", "String", "double"], false, m_flash_4), 
        ("updateFlash_5", #["GDGameLayer", "String", "String", "double", "long"], false, m_updateFlash_5), 
        ("childKeys_2", #["GDSceneGlobals", "String"], false, m_childKeys_2), 
        ("bindNestedChild_5", #["GDSceneGlobals", "String", "String", "String", "String"], false, m_bindNestedChild_5), 
        ("structureKeys_2", #["Any", "StringArr"], false, m_structureKeys_2), 
        ("childCount_2", #["GDSceneGlobals", "String"], false, m_childCount_2), 
        ("bindArrayChild_5", #["GDSceneGlobals", "String", "int", "String", "String"], false, m_bindArrayChild_5), 
        ("bindChild_5", #["GDSceneGlobals", "Any", "String", "String", "String"], false, m_bindChild_5), 
        ("hasPhysics_0", #[], false, m_hasPhysics_0), 
        ("jointConnector_1", #["GDGameLayer"], false, m_jointConnector_1), 
        ("placeExternalLayout_5", #["GDSceneGlobals", "GDGlobals", "GDNode", "String", "String"], false, m_placeExternalLayout_5), 
        ("offsetExternalObject_1", #["GDObject"], false, m_offsetExternalObject_1), 
        ("physics_0", #[], false, m_physics_0), 
        ("physicsCoordinate_3", #["GDGameLayer", "GPoint", "boolean"], false, m_physicsCoordinate_3), 
        ("physicsPress_1", #["GDGameLayer"], false, m_physicsPress_1), 
        ("physicsHeld_1", #["int"], false, m_physicsHeld_1), 
        ("physicsPointer_4", #["GDGameLayer", "int", "boolean", "boolean"], false, m_physicsPointer_4), 
        ("pointerReleased_1", #["String"], false, m_pointerReleased_1), 
        ("followAxis_4", #["double", "double", "double", "long"], true, m_followAxis_4), 
        ("worldImage_1", #["String"], false, m_worldImage_1), 
        ("spriteEffect_6", #["GDGameLayer", "String", "String", "String", "double", "String"], false, m_spriteEffect_6), 
        ("limitFollow_7", #["String", "int", "int", "int", "int", "int", "int"], false, m_limitFollow_7), 
        ("projectedOrigin_2", #["String", "boolean"], false, m_projectedOrigin_2), 
        ("follow_12", #["BasicArrayList", "int", "int", "long", "boolean", "boolean", "double", "double", "double", "double", "double", "double"], false, m_follow_12), 
        ("easeView_5", #["String", "double", "double", "double", "double"], false, m_easeView_5), 
        ("centerWorldView_3", #["String", "int", "int"], false, m_centerWorldView_3), 
        ("projectView_3", #["String", "int", "int"], false, m_projectView_3), 
        ("reset_0", #[], false, m_reset_0), 
        ("polledLetterMask_0", #[], false, m_polledLetterMask_0), 
        ("lastPressedKey_0", #[], false, m_lastPressedKey_0), 
        ("gamepadButtonState_6", #["int", "String", "String", "String", "int", "boolean"], false, m_gamepadButtonState_6), 
        ("gamepadCount_0", #[], false, m_gamepadCount_0), 
        ("buttonHeld_2", #["int", "String"], false, m_buttonHeld_2), 
        ("buttonReleased_2", #["int", "String"], false, m_buttonReleased_2), 
        ("stick_3", #["int", "String", "boolean"], false, m_stick_3), 
        ("anyGamepadButtonReleased_1", #["int"], false, m_anyGamepadButtonReleased_1), 
        ("gamepadJustPressed_2", #["int", "String"], false, m_gamepadJustPressed_2), 
        ("gamepadButton_5", #["int", "String", "String", "String", "int"], false, m_gamepadButton_5), 
        ("lastButtonId_1", #["int"], false, m_lastButtonId_1), 
        ("gamepadStick_5", #["int", "String", "boolean", "float", "float"], false, m_gamepadStick_5), 
        ("axisValue_3", #["int", "String", "String"], false, m_axisValue_3), 
        ("gamepadButton_4", #["int", "String", "String", "String"], false, m_gamepadButton_4), 
        ("disconnectGamepad_1", #["int"], false, m_disconnectGamepad_1), 
        ("gamepadType_1", #["int"], false, m_gamepadType_1), 
        ("lastGamepadButton_2", #["int", "String"], false, m_lastGamepadButton_2), 
        ("updateTextEntries_1", #["BasicArrayList"], false, m_updateTextEntries_1), 
        ("key_2", #["int", "boolean"], false, m_key_2), 
        ("justPressed_1", #["String"], false, m_justPressed_1), 
        ("held_1", #["String"], false, m_held_1), 
        ("anyKeyPressed_0", #[], false, m_anyKeyPressed_0), 
        ("anyKeyReleased_0", #[], false, m_anyKeyReleased_0), 
        ("justReleased_1", #["String"], false, m_justReleased_1), 
        ("pollsPhysicalKey_1", #["int"], false, m_pollsPhysicalKey_1), 
        ("hasKey_2", #["HashSet", "String"], false, m_hasKey_2), 
        ("beginLinkedPress_7", #["GDSceneGlobals", "String", "String", "int", "GDGameLayerArr", "int", "int"], false, m_beginLinkedPress_7), 
        ("endLinkedPress_0", #[], false, m_endLinkedPress_0), 
        ("pickPressedGroup_4", #["GDSceneGlobals", "GDGlobals", "String", "String"], false, m_pickPressedGroup_4), 
        ("pickGroupAt_5", #["GDSceneGlobals", "GDGlobals", "String", "int", "int"], false, m_pickGroupAt_5), 
        ("groupPick_1", #["String"], false, m_groupPick_1), 
        ("endGroupPick_1", #["String"], false, m_endGroupPick_1), 
        ("deleteGroupPick_1", #["String"], false, m_deleteGroupPick_1), 
        ("pickAt_3", #["BasicArrayList", "int", "int"], false, m_pickAt_3), 
        ("selectedLayers_3", #["GDSceneGlobals", "String", "int"], false, m_selectedLayers_3), 
        ("picks_1", #["int"], false, m_picks_1), 
        ("isPicked_2", #["int", "GDGameLayer"], false, m_isPicked_2), 
        ("pickedLayer_3", #["GDSceneGlobals", "String", "int"], false, m_pickedLayer_3), 
        ("finishFrame_0", #[], false, m_finishFrame_0), 
        ("setLoopIndex_2", #["String", "int"], false, m_setLoopIndex_2), 
        ("eventNumber_1", #["String"], false, m_eventNumber_1), 
        ("structureNumber_3", #["String", "String", "String"], false, m_structureNumber_3), 
        ("readText_3", #["GDSceneGlobals", "GDGlobals", "String"], false, m_readText_3), 
        ("readColor_3", #["GDSceneGlobals", "GDGlobals", "String"], false, m_readColor_3), 
        ("readNumber_3", #["GDSceneGlobals", "GDGlobals", "String"], false, m_readNumber_3), 
        ("readDecimal_3", #["GDSceneGlobals", "GDGlobals", "String"], false, m_readDecimal_3), 
        ("repeatExtensionCount_4", #["GDSceneGlobals", "GDGlobals", "GDNode", "String"], false, m_repeatExtensionCount_4), 
        ("repeatCount_3", #["GDSceneGlobals", "GDGlobals", "String"], false, m_repeatCount_3), 
        ("sineMotion_11", #["BasicArrayList", "String", "double", "double", "double", "double", "double", "double", "double", "double", "long"], false, m_sineMotion_11), 
        ("attached_2", #["GDGameLayer", "GDGameLayer"], false, m_attached_2), 
        ("stick_2", #["GDGameLayer", "GDGameLayer"], false, m_stick_2), 
        ("unstick_1", #["GDGameLayer"], false, m_unstick_1), 
        ("updateAttachments_0", #[], false, m_updateAttachments_0), 
        ("registerPlacementDepth_3", #["GDObject", "int", "boolean"], false, m_registerPlacementDepth_3), 
        ("layerDepthOffset_1", #["String"], false, m_layerDepthOffset_1), 
        ("creationDepth_1", #["String"], false, m_creationDepth_1), 
        ("sortByY_1", #["GDGameLayer"], false, m_sortByY_1), 
        ("updateDepth_1", #["GDGameLayer"], false, m_updateDepth_1), 
        ("initializeDepthOrder_0", #[], false, m_initializeDepthOrder_0), 
        ("update_1", #["GDSceneGlobals"], false, m_update_1), 
        ("channel_5", #["GDGlobals", "int", "String", "int", "double"], false, m_channel_5), 
        ("effects_1", #["GDGameLayer"], false, m_effects_1), 
        ("deleteStorage_2", #["String", "AbeClientInformationInterface"], false, m_deleteStorage_2), 
        ("unloadStorage_1", #["String"], false, m_unloadStorage_1), 
        ("storeValue_5", #["String", "JSONObject", "String", "Any", "AbeClientInformationInterface"], false, m_storeValue_5), 
        ("refreshStorage_2", #["String", "JSONObject"], false, m_refreshStorage_2), 
        ("load_3", #["String", "AbeClientInformationInterface", "boolean"], false, m_load_3), 
        ("request_7", #["String", "String", "String", "String", "String", "String", "GDNodeArr"], false, m_request_7), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState


namespace jclass_GDInstructionState_Swipe

def jfields (this : JV) : JM JV := do
    JR.setField this "endFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "layer" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_begin_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointer : JV := (JR.asI (JR.arg jargs 0))
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 2))
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "enabled")) (do pure (<- JR.getField this "active"))) then
        return JV.null
    JR.setField this "active" (JV.bool true)
    JR.setField this "pointer" (JR.asI l_pointer)
    JR.setField this "start" l_now
    JR.setField this "x" (JR.asI (<- JR.call l_point "getX_0" #[]))
    JR.setField this "y" (JR.asI (<- JR.call l_point "getY_0" #[]))
    JR.setField this "lastX" (<- JR.getField this "x")
    JR.setField this "lastY" (<- JR.getField this "y")
    pure JV.null


def m_move_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointer : JV := (JR.asI (JR.arg jargs 0))
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_ended : JV := (JR.arg jargs 2)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 4))
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "active")) (do pure (<- JR.ne l_pointer (<- JR.getField this "pointer")))) then
        return JV.null
    JR.setField this "lastX" (<- JR.call l_point "getX_0" #[])
    JR.setField this "lastY" (<- JR.call l_point "getY_0" #[])
    if JR.truth l_ended then
        JR.setField this "active" (JV.bool false)
        JR.setField this "end" (JR.asJ l_now)
        JR.setField this "endFrame" (JR.asJ l_frame)
        pure ()
    pure JV.null


def m_measure_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expression : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (<- JR.sub (<- JR.getField this "lastX") (<- JR.getField this "x")))
    let mut l_dy : JV := (JR.asI (<- JR.sub (<- JR.getField this "lastY") (<- JR.getField this "y")))
    let mut l_length : JV := (JR.asD (<- JR.callStatic "Math" "ceil_1" #[(<- JR.callStatic "Math" "hypot_2" #[l_dx, l_dy])]))
    let jsw0 : JV := (<- JR.call (<- JR.call (<- JR.call l_expression "substring_1" #[(<- JR.add (<- JR.call l_expression "lastIndexOf_1" #[(JV.char 58)]) (JV.int 1))]) "replace_2" #[(JV.str "this.gdUtil."), (JV.str "")]) "replace_2" #[(JV.str "()"), (JV.str "")])
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "StartPointX")] then
            jfall0 := true
            return (JR.asD (JR.toD (<- JR.getField this "x")))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "StartPointY")] then
            jfall0 := true
            return (JR.asD (JR.toD (<- JR.getField this "y")))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "EndPointX")] then
            jfall0 := true
            return (JR.asD (<- JR.getField this "lastX"))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "EndPointY")] then
            jfall0 := true
            return (JR.asD (<- JR.getField this "lastY"))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "DirectionX")] then
            jfall0 := true
            return (JR.asD (JR.toD l_dx))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "DirectionY")] then
            jfall0 := true
            return (JR.asD (JR.toD l_dy))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "DirectionNormX")] then
            jfall0 := true
            return (JR.asD (<- JR.cond (<- JR.eq l_length (JV.double 0.0)) (do pure (JV.int 0)) (do pure (<- JR.div (JR.toD l_dx) l_length))))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "DirectionNormY")] then
            jfall0 := true
            return (JR.asD (<- JR.cond (<- JR.eq l_length (JV.double 0.0)) (do pure (JV.int 0)) (do pure (<- JR.div (JR.toD l_dy) l_length))))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Length")] then
            jfall0 := true
            return (JR.asD l_length)
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Angle")] then
            jfall0 := true
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_dy, l_dx])]))
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "StartPointX"), (JV.str "StartPointY"), (JV.str "EndPointX"), (JV.str "EndPointY"), (JV.str "DirectionX"), (JV.str "DirectionY"), (JV.str "DirectionNormX"), (JV.str "DirectionNormY"), (JV.str "Length"), (JV.str "Angle")]) then
            jfall0 := true
            throw (<- JR.new "IllegalArgumentException" #[l_expression])
        break
    pure JV.null


def m_average_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_diagonal : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (<- JR.callStatic "Math" "floorMod_2" #[(JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.add (<- JR.div (<- JR.call this "measure_1" #[(JV.str "Angle")]) (JR.toD ((<- JR.cond l_diagonal (do pure (JV.int 45)) (do pure (JV.int 90)))))) (JV.double 0.5))])), (<- JR.cond l_diagonal (do pure (JV.int 8)) (do pure (JV.int 4)))]))
    return (<- JR.cond l_diagonal (do pure (<- JR.aget (<- JR.arrayOf "L" #[(JV.str "RIGHT"), (JV.str "DOWN-RIGHT"), (JV.str "DOWN"), (JV.str "DOWN-LEFT"), (JV.str "LEFT"), (JV.str "UP-LEFT"), (JV.str "UP"), (JV.str "UP-RIGHT")]) l_index)) (do pure (<- JR.aget (<- JR.arrayOf "L" #[(JV.str "RIGHT"), (JV.str "DOWN"), (JV.str "LEFT"), (JV.str "UP")]) l_index)))


def m_value_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_function : JV := (JR.arg jargs 0)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_dx : JV := (JR.asI (<- JR.sub (<- JR.getField this "lastX") (<- JR.getField this "x")))
    let mut l_dy : JV := (JR.asI (<- JR.sub (<- JR.getField this "lastY") (<- JR.getField this "y")))
    let jsw1 : JV := (<- JR.call (<- JR.call l_function "substring_1" #[(<- JR.add (<- JR.call l_function "lastIndexOf_1" #[(JV.char 58)]) (JV.int 1))]) "replace_2" #[(JV.str "this.gdUtil."), (JV.str "")])
    let mut jfall1 := false
    repeat
        if jfall1 || JR.caseOf jsw1 #[(JV.str "StartX")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField this "x")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "StartY")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField this "y")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "EndX")] then
            jfall1 := true
            return (JR.asD (<- JR.cond (<- JR.getField this "active") (do pure (JV.int 0)) (do pure (<- JR.getField this "lastX"))))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "EndY")] then
            jfall1 := true
            return (JR.asD (<- JR.cond (<- JR.getField this "active") (do pure (JV.int 0)) (do pure (<- JR.getField this "lastY"))))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "DistanceX")] then
            jfall1 := true
            return (JR.asD (<- JR.callStatic "Math" "abs_1" #[l_dx]))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "DistanceY")] then
            jfall1 := true
            return (JR.asD (<- JR.callStatic "Math" "abs_1" #[l_dy]))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Distance")] then
            jfall1 := true
            return (JR.asD (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.add (<- JR.mul (JR.toD l_dx) (JR.toD l_dx)) (<- JR.mul (JR.toD l_dy) (JR.toD l_dy)))]))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Angle")] then
            jfall1 := true
            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_dy, l_dx])]))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Duration")] then
            jfall1 := true
            return (JR.asD (<- JR.mul ((<- JR.sub ((<- JR.cond (<- JR.getField this "active") (do pure l_now) (do pure (<- JR.getField this "end")))) (<- JR.getField this "start"))) (JV.double 0.001)))
        if jfall1 || !(JR.caseOf jsw1 #[(JV.str "StartX"), (JV.str "StartY"), (JV.str "EndX"), (JV.str "EndY"), (JV.str "DistanceX"), (JV.str "DistanceY"), (JV.str "Distance"), (JV.str "Angle"), (JV.str "Duration")]) then
            jfall1 := true
            throw (<- JR.new "IllegalArgumentException" #[l_function])
        break
    pure JV.null


def m_direction_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expected : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (<- JR.sub (<- JR.getField this "lastX") (<- JR.getField this "x")))
    let mut l_dy : JV := (JR.asI (<- JR.sub (<- JR.getField this "lastY") (<- JR.getField this "y")))
    return (<- JR.call l_expected "equals_1" #[(<- JR.cond (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[l_dx]) (<- JR.callStatic "Math" "abs_1" #[l_dy])) (do pure ((<- JR.cond (<- JR.lt l_dx (JV.int 0)) (do pure (JV.str "Left")) (do pure (JV.str "Right"))))) (do pure ((<- JR.cond (<- JR.lt l_dy (JV.int 0)) (do pure (JV.str "Up")) (do pure (JV.str "Down"))))))])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_Swipe",
    javaName := "org.allbinary.game.canvas.GDInstructionState$Swipe",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("enabled", (JV.bool false)), ("active", (JV.bool false)), ("pointer", (JV.int 0)), ("start", (JV.long 0)), ("end", (JV.long 0)), ("endFrame", (JV.long 0)), ("x", (JV.int 0)), ("y", (JV.int 0)), ("lastX", (JV.int 0)), ("lastY", (JV.int 0)), ("layer", JV.null)],
    statics := #[],
    methods := #[
        ("begin_3", #["int", "GPoint", "long"], false, m_begin_3), 
        ("move_5", #["int", "GPoint", "boolean", "long", "long"], false, m_move_5), 
        ("measure_1", #["String"], false, m_measure_1), 
        ("average_1", #["boolean"], false, m_average_1), 
        ("value_2", #["String", "long"], false, m_value_2), 
        ("direction_1", #["String"], false, m_direction_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_Swipe


namespace jclass_GDInstructionState_Orbit

def jfields (this : JV) : JM JV := do
    JR.setField this "offsets" (<- JR.new "WeakHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_animate_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_center : JV := (JR.arg jargs 1)
    let mut l_factory : JV := (JR.arg jargs 2)
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 3))
    let mut l_children : JV := (<- JR.new "ArrayList" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField l_factory "instances") "size_0" #[]))) then break
            let mut l_child : JV := (<- JR.call (<- JR.getField l_factory "instances") "get_1" #[l_index])
            if JR.truth (<- JR.cand (JR.not (<- JR.call l_child "isDestroyed_0" #[])) (do pure (<- JR.call (<- JR.getField l_center "linkedGDGameLayerList") "contains_1" #[l_child]))) then
                let _ := (<- JR.call l_children "add_1" #[l_child])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_count : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.getField this "quantity"))]))
    let mut l_changed : JV := (<- JR.ne l_count (<- JR.call l_children "size_0" #[]))
    repeat
        if !(JR.truth (<- JR.gt (<- JR.call l_children "size_0" #[]) l_count)) then break
        let mut l_removed : JV := (<- JR.call l_children "remove_1" #[(<- JR.sub (<- JR.call l_children "size_0" #[]) (JV.int 1))])
        let _ := (<- JR.call (<- JR.getField l_center "linkedGDGameLayerList") "remove_1" #[l_removed])
        let _ := (<- JR.call (<- JR.getField l_removed "linkedGDGameLayerList") "remove_1" #[l_center])
        let _ := (<- JR.call (<- JR.getField this "offsets") "remove_1" #[l_removed])
        let _ := (<- JR.call l_removed "setDestroyed_1" #[(JV.bool true)])
        pure ()
    repeat
        if !(JR.truth (<- JR.lt (<- JR.call l_children "size_0" #[]) l_count)) then break
        let mut l_child : JV := (<- JR.call l_factory "create_4" #[l_state, (<- JR.call l_center "getXP_0" #[]), (<- JR.call l_center "getYP_0" #[]), (<- JR.getField (<- JR.getField l_center "gdObject") "gdLayerName")])
        let _ := (<- JR.call (<- JR.getField l_center "linkedGDGameLayerList") "add_1" #[l_child])
        let _ := (<- JR.call (<- JR.getField l_child "linkedGDGameLayerList") "add_1" #[l_center])
        let _ := (<- JR.call l_children "add_1" #[l_child])
        pure ()
    JR.setField this "angle" (JR.asD (<- JR.rem ((<- JR.add (<- JR.getField this "angle") (<- JR.mul (<- JR.getField this "speed") l_seconds))) (JV.double 360.0)))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_count)) then break
            let mut l_child : JV := (<- JR.call l_children "get_1" #[l_index])
            if JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField this "offsets") "containsKey_1" #[l_child])) (do pure ((<- JR.cand l_changed (do pure (<- JR.getField this "fillGap")))))) then
                let _ := (<- JR.call (<- JR.getField this "offsets") "put_2" #[l_child, (<- JR.div (<- JR.mul (JV.double 360.0) (JR.toD ((<- JR.add l_index (JV.int 1))))) (JR.toD l_count))])
                pure ()
            let mut l_radians : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.add (<- JR.getField this "angle") (<- JR.call (<- JR.getField this "offsets") "get_1" #[l_child]))]))
            let mut l_x : JV := (JR.asI (<- JR.add (<- JR.call l_center "getXP_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.mul ((<- JR.sub (<- JR.getField (<- JR.getField l_center "gdObject") "width") (<- JR.getField (<- JR.getField l_child "gdObject") "width"))) (JV.double 0.5)) (<- JR.mul (<- JR.getField this "radiusX") (<- JR.callStatic "Math" "cos_1" #[l_radians])))]))))
            let mut l_y : JV := (JR.asI (<- JR.add (<- JR.call l_center "getYP_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.mul ((<- JR.sub (<- JR.getField (<- JR.getField l_center "gdObject") "height") (<- JR.getField (<- JR.getField l_child "gdObject") "height"))) (JV.double 0.5)) (<- JR.mul (<- JR.getField this "radiusY") (<- JR.callStatic "Math" "sin_1" #[l_radians])))]))))
            let mut l_z : JV := (JR.asI (<- JR.add (<- JR.call l_center "getZP_0" #[]) (<- JR.getField this "depth")))
            let mut l_reorder : JV := (<- JR.ne (<- JR.call l_child "getZP_0" #[]) l_z)
            let _ := (<- JR.call l_child "setPosition_3" #[l_x, l_y, l_z])
            JR.setField (<- JR.getField l_child "gdObject") "zOrder" (JR.asI l_z)
            let _ := (<- JR.call l_child "updateGDObject_1" #[(JV.int 0)])
            if JR.truth l_reorder then
                let _ := (<- JR.call l_state "updateDepth_1" #[l_child])
                pure ()
            if JR.truth (<- JR.ne (<- JR.getField this "spin") (JV.double 0.0)) then
                let _ := (<- JR.call (<- JR.getField l_state "eventForces") "rotate_2" #[l_child, (<- JR.mul (<- JR.getField this "spin") l_seconds)])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_Orbit",
    javaName := "org.allbinary.game.canvas.GDInstructionState$Orbit",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("quantity", (JV.double 0.0)), ("speed", (JV.double 0.0)), ("radiusX", (JV.double 0.0)), ("radiusY", (JV.double 0.0)), ("spin", (JV.double 0.0)), ("angle", (JV.double 0.0)), ("depth", (JV.int 0)), ("fillGap", (JV.bool false)), ("offsets", JV.null)],
    statics := #[],
    methods := #[
        ("animate_4", #["GDInstructionState", "GDGameLayer", "GDExtensionObjectList", "double"], false, m_animate_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_Orbit


namespace jclass_GDInstructionState_Drag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "layer" l_layer
    JR.setField this "behavior" l_behavior
    JR.setField this "offsetX" (JR.asI (<- JR.sub l_x (<- JR.call l_layer "getXP_0" #[])))
    JR.setField this "offsetY" (JR.asI (<- JR.sub l_y (<- JR.call l_layer "getYP_0" #[])))
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_Drag",
    javaName := "org.allbinary.game.canvas.GDInstructionState$Drag",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("layer", JV.null), ("behavior", JV.null), ("offsetX", (JV.int 0)), ("offsetY", (JV.int 0))],
    statics := #[],
    methods := #[
        ("jinit_4", #["GDGameLayer", "String", "int", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_Drag


namespace jclass_GDInstructionState_DragOrigin

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "anyType" (<- JR.getField l_layer "gdObject")
    JR.setField this "behavior" l_behavior
    JR.setField this "x" (JR.asI (<- JR.call l_layer "getXP_0" #[]))
    JR.setField this "y" (JR.asI (<- JR.call l_layer "getYP_0" #[]))
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_DragOrigin",
    javaName := "org.allbinary.game.canvas.GDInstructionState$DragOrigin",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("anyType", JV.null), ("behavior", JV.null), ("x", (JV.int 0)), ("y", (JV.int 0))],
    statics := #[],
    methods := #[
        ("jinit_2", #["GDGameLayer", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_DragOrigin


namespace jclass_GDInstructionState_OrientationSource

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_listening : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_OrientationSource",
    javaName := "org.allbinary.game.canvas.GDInstructionState$OrientationSource",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("update_2", #["GDInstructionState", "boolean"], false, m_update_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_OrientationSource


namespace jclass_GDInstructionState_ObjectTimer

def jfields (this : JV) : JM JV := do
    JR.setField this "pausedAt" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_elapsed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    return (JR.asJ (<- JR.sub ((<- JR.cond (<- JR.lt (<- JR.getField this "pausedAt") (JV.long 0)) (do pure l_now) (do pure (<- JR.getField this "pausedAt")))) (<- JR.getField this "start")))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "start" l_now
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_ObjectTimer",
    javaName := "org.allbinary.game.canvas.GDInstructionState$ObjectTimer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("start", (JV.long 0)), ("pausedAt", (JV.long 0))],
    statics := #[],
    methods := #[
        ("elapsed_1", #["long"], false, m_elapsed_1), 
        ("jinit_1", #["long"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_ObjectTimer


namespace jclass_GDInstructionState_DeferredCall

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_due : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_action : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "due" (JR.asJ l_due)
    JR.setField this "action" l_action
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_DeferredCall",
    javaName := "org.allbinary.game.canvas.GDInstructionState$DeferredCall",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("due", (JV.long 0)), ("action", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["long", "Runnable"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_DeferredCall


namespace jclass_GDInstructionState_LinkedPress

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_slots : JV := (JR.arg jargs 0)
    let mut l_sourceSlot : JV := (JR.asI (JR.arg jargs 1))
    let mut l_targetSlot : JV := (JR.asI (JR.arg jargs 2))
    let mut l_picks : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "slots" l_slots
    JR.setField this "sourceSlot" (JR.asI l_sourceSlot)
    JR.setField this "targetSlot" (JR.asI l_targetSlot)
    JR.setField this "previousSource" (<- JR.aget l_slots l_sourceSlot)
    JR.setField this "previousTarget" (<- JR.aget l_slots l_targetSlot)
    JR.setField this "previousPicks" (<- JR.new "HashMap" #[l_picks])
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_LinkedPress",
    javaName := "org.allbinary.game.canvas.GDInstructionState$LinkedPress",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("slots", JV.null), ("sourceSlot", (JV.int 0)), ("targetSlot", (JV.int 0)), ("previousSource", JV.null), ("previousTarget", JV.null), ("previousPicks", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_4", #["GDGameLayerArr", "int", "int", "HashMap"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_LinkedPress


namespace jclass_GDInstructionState_Attachment

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_apply_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_child : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asI (JR.toI (<- JR.call (<- JR.getField (<- JR.getField this "base") "gdObject") "Angle_0" #[])))
    let mut l_radians : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.sub l_angle (<- JR.getField this "start"))]))
    let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[l_radians]))
    let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[l_radians]))
    let mut l_sx : JV := (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.float 0.0001), (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField (<- JR.getField this "base") "gdObject") "scaleX")])]))
    let mut l_sy : JV := (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.float 0.0001), (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField (<- JR.getField this "base") "gdObject") "scaleY")])]))
    let mut l_dx : JV := (JR.asD (JR.toD (<- JR.div (<- JR.mul (JR.toF (<- JR.getField this "dx")) l_sx) (<- JR.getField this "baseX"))))
    let mut l_dy : JV := (JR.asD (JR.toD (<- JR.div (<- JR.mul (JR.toF (<- JR.getField this "dy")) l_sy) (<- JR.getField this "baseY"))))
    if JR.truth (<- JR.cor (<- JR.ne l_sx (<- JR.getField this "lastX")) (do pure (<- JR.ne l_sy (<- JR.getField this "lastY")))) then
        JR.setField (<- JR.getField l_child "gdObject") "scaleX" (JR.castLike (<- JR.getField (<- JR.getField l_child "gdObject") "scaleX") (<- JR.mul (<- JR.getField (<- JR.getField l_child "gdObject") "scaleX") (<- JR.div l_sx (<- JR.getField this "lastX"))))
        JR.setField (<- JR.getField l_child "gdObject") "scaleY" (JR.castLike (<- JR.getField (<- JR.getField l_child "gdObject") "scaleY") (<- JR.mul (<- JR.getField (<- JR.getField l_child "gdObject") "scaleY") (<- JR.div l_sy (<- JR.getField this "lastY"))))
        let _ := (<- JR.call l_child "updateSize_0" #[])
        JR.setField this "lastX" l_sx
        JR.setField this "lastY" l_sy
        pure ()
    let _ := (<- JR.call l_child "setPosition_3" #[(<- JR.sub (<- JR.add (<- JR.call (<- JR.getField (<- JR.getField this "base") "gdObject") "CenterX_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.sub (<- JR.mul l_dx l_cos) (<- JR.mul l_dy l_sin))]))) (<- JR.div (<- JR.getField (<- JR.getField l_child "gdObject") "width") (JV.int 2))), (<- JR.sub (<- JR.add (<- JR.call (<- JR.getField (<- JR.getField this "base") "gdObject") "CenterY_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.mul l_dx l_sin) (<- JR.mul l_dy l_cos))]))) (<- JR.div (<- JR.getField (<- JR.getField l_child "gdObject") "height") (JV.int 2))), (<- JR.call l_child "getZP_0" #[])])
    let _ := (<- JR.call (<- JR.getField l_child "gdObject") "setAngle_2" #[(JR.toS ((<- JR.add l_angle (<- JR.getField this "offset")))), l_child])
    let _ := (<- JR.call l_child "updateGDObject_1" #[(JV.int 0)])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_child : JV := (JR.arg jargs 0)
    let mut l_base : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "base" l_base
    JR.setField this "start" (<- JR.call (<- JR.getField l_base "gdObject") "Angle_0" #[])
    JR.setField this "baseX" (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.float 0.0001), (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_base "gdObject") "scaleX")])]))
    JR.setField this "baseY" (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.float 0.0001), (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_base "gdObject") "scaleY")])]))
    JR.setField this "lastX" (<- JR.getField this "baseX")
    JR.setField this "lastY" (<- JR.getField this "baseY")
    JR.setField this "offset" (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_child "gdObject") "Angle_0" #[]) (<- JR.getField this "start")))
    JR.setField this "dx" (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_child "gdObject") "CenterX_0" #[]) (<- JR.call (<- JR.getField l_base "gdObject") "CenterX_0" #[])))
    JR.setField this "dy" (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_child "gdObject") "CenterY_0" #[]) (<- JR.call (<- JR.getField l_base "gdObject") "CenterY_0" #[])))
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_Attachment",
    javaName := "org.allbinary.game.canvas.GDInstructionState$Attachment",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("base", JV.null), ("dx", (JV.int 0)), ("dy", (JV.int 0)), ("start", (JV.int 0)), ("offset", (JV.int 0)), ("baseX", (JV.float 0.0)), ("baseY", (JV.float 0.0)), ("lastX", (JV.float 0.0)), ("lastY", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("apply_1", #["GDGameLayer"], false, m_apply_1), 
        ("jinit_2", #["GDGameLayer", "GDGameLayer"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_Attachment


namespace jclass_GDInstructionState_Fade

def jfields (this : JV) : JM JV := do
    JR.setField this "start" (JR.asJ (<- JR.callStatic "System" "currentTimeMillis_0" #[]))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_step_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    if JR.truth (<- JR.ne (<- JR.call (<- JR.getField this "channels") "get_1" #[(<- JR.getField this "index")]) (<- JR.getField this "channel")) then
        return (JV.bool true)
    let mut l_ratio : JV := (JR.asD (<- JR.cond (<- JR.le (<- JR.getField this "duration") (JV.long 0)) (do pure (JV.int 1)) (do pure (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.div (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub l_now (<- JR.getField this "start"))]) (JR.toD (<- JR.getField this "duration")))]))))
    let mut l_volume : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD (<- JR.getField this "initial")) (<- JR.mul (JR.toD ((<- JR.sub (<- JR.getField this "target") (<- JR.getField this "initial")))) l_ratio))])))
    let _ := (<- JR.call (<- JR.getField this "channel") "setVolume_1" #[l_volume])
    JR.setField (<- JR.getField this "channel") "volumeFraction" (JR.asD (JV.double 0.0))
    return (<- JR.ge l_ratio (JV.double 1.0))


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_channels : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_target : JV := (JR.asI (JR.arg jargs 2))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 3))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "channels" l_channels
    JR.setField this "index" (JR.asI l_index)
    JR.setField this "channel" (<- JR.call l_channels "get_1" #[l_index])
    JR.setField this "initial" (JR.asI (<- JR.getField (<- JR.getField this "channel") "volume"))
    JR.setField this "target" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 100), l_target])]))
    JR.setField this "duration" (JR.asJ l_duration)
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_Fade",
    javaName := "org.allbinary.game.canvas.GDInstructionState$Fade",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("channels", JV.null), ("index", (JV.int 0)), ("channel", JV.null), ("initial", (JV.int 0)), ("target", (JV.int 0)), ("start", (JV.long 0)), ("duration", (JV.long 0))],
    statics := #[],
    methods := #[
        ("step_1", #["long"], false, m_step_1), 
        ("jinit_4", #["HashMap", "int", "int", "long"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_Fade


namespace jclass_GDInstructionState_Response

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_generation : JV := (JR.asI (JR.arg jargs 0))
    let mut l_destination : JV := (JR.arg jargs 1)
    let mut l_body : JV := (JR.arg jargs 2)
    let mut l_continuation : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "continuation" l_continuation
    JR.setField this "generation" (JR.asI l_generation)
    JR.setField this "destination" l_destination
    JR.setField this "body" l_body
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_Response",
    javaName := "org.allbinary.game.canvas.GDInstructionState$Response",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("generation", (JV.int 0)), ("destination", JV.null), ("body", JV.null), ("continuation", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_4", #["int", "String", "String", "GDNodeArr"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_Response


namespace jclass_GDInstructionState_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "jc_action") "process_0" #[])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_failure : JV := jex1
            throw (<- JR.new "IllegalStateException" #[l_failure])
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Runnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_jAnon1",
    javaName := "org.allbinary.game.canvas.GDInstructionState$1",
    super := "Runnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_action", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_jAnon1


namespace jclass_GDInstructionState_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_connection : JV := (<- JR.call (<- JR.new "URL" #[(<- JR.getField this "jc_url")]) "openConnection_0" #[])
        try
            let _ := (<- JR.call l_connection "setConnectTimeout_1" #[(JV.int 10000)])
            let _ := (<- JR.call l_connection "setReadTimeout_1" #[(JV.int 15000)])
            let _ := (<- JR.call l_connection "setRequestMethod_1" #[(<- JR.cond (<- JR.call (<- JR.getField this "jc_method") "isEmpty_0" #[]) (do pure (JV.str "GET")) (do pure (<- JR.getField this "jc_method")))])
            let _ := (<- JR.call l_connection "setRequestProperty_2" #[(JV.str "Content-Type"), (<- JR.cond (<- JR.call (<- JR.getField this "jc_contentType") "isEmpty_0" #[]) (do pure (JV.str "application/x-www-form-urlencoded")) (do pure (<- JR.getField this "jc_contentType")))])
            if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "jc_body") "isEmpty_0" #[])) (do pure (JR.not (<- JR.call (JV.str "GET") "equalsIgnoreCase_1" #[(<- JR.call l_connection "getRequestMethod_0" #[])])))) then
                let _ := (<- JR.call l_connection "setDoOutput_1" #[(JV.bool true)])
                if true then
                    let mut l_output : JV := (<- JR.call l_connection "getOutputStream_0" #[])
                    let mut l_jtrP2 : JV := JV.null
                    try
                        let _ := (<- JR.call l_output "write_1" #[(<- JR.call (<- JR.getField this "jc_body") "getBytes_1" #[(JV.str "UTF-8")])])
                        pure ()
                    catch jex7 =>
                        if (<- JR.isInstanceOfAny jex7 #["Throwable"]) then
                            let mut l_jtrT2 : JV := jex7
                            l_jtrP2 := l_jtrT2
                            throw l_jtrT2
                        else
                            throw jex7
                    finally
                        if JR.truth (<- JR.ne l_output JV.null) then
                            if JR.truth (<- JR.ne l_jtrP2 JV.null) then
                                try
                                    let _ := (<- JR.call l_output "close_0" #[])
                                    pure ()
                                catch jex8 =>
                                    if (<- JR.isInstanceOfAny jex8 #["Throwable"]) then
                                        let mut l_jtrX2 : JV := jex8
                                        let _ := (<- JR.call l_jtrP2 "addSuppressed_1" #[l_jtrX2])
                                        pure ()
                                    else
                                        throw jex8
                                pure ()
                            else
                                let _ := (<- JR.call l_output "close_0" #[])
                                pure ()
                            pure ()
                        pure ()
                    pure ()
                pure ()
            if true then
                let mut l_input : JV := (<- JR.call l_connection "getInputStream_0" #[])
                let mut l_jtrP1 : JV := JV.null
                try
                    let mut l_data : JV := (<- JR.new "ByteArrayOutputStream" #[])
                    let mut l_buffer : JV := (<- JR.newArray "B" 1 #[(JV.int 4096)])
                    let mut l_length : JV := (JR.asI (JV.int 0))
                    repeat
                        l_length := (JR.asI (<- JR.call l_input "read_1" #[l_buffer]))
                        
                        if !(JR.truth (<- JR.ne (l_length) (JV.int (-1)))) then break
                        let _ := (<- JR.call l_data "write_3" #[l_buffer, (JV.int 0), l_length])
                        pure ()
                    let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "responses") "add_1" #[(<- JR.new "GDInstructionState_Response" #[(<- JR.getField this "jc_token"), (<- JR.getField this "jc_result"), (<- JR.call l_data "toString_1" #[(JV.str "UTF-8")]), (<- JR.getField this "jc_continuation")])])
                    pure ()
                catch jex9 =>
                    if (<- JR.isInstanceOfAny jex9 #["Throwable"]) then
                        let mut l_jtrT1 : JV := jex9
                        l_jtrP1 := l_jtrT1
                        throw l_jtrT1
                    else
                        throw jex9
                finally
                    if JR.truth (<- JR.ne l_input JV.null) then
                        if JR.truth (<- JR.ne l_jtrP1 JV.null) then
                            try
                                let _ := (<- JR.call l_input "close_0" #[])
                                pure ()
                            catch jex10 =>
                                if (<- JR.isInstanceOfAny jex10 #["Throwable"]) then
                                    let mut l_jtrX1 : JV := jex10
                                    let _ := (<- JR.call l_jtrP1 "addSuppressed_1" #[l_jtrX1])
                                    pure ()
                                else
                                    throw jex10
                            pure ()
                        else
                            let _ := (<- JR.call l_input "close_0" #[])
                            pure ()
                        pure ()
                    pure ()
                pure ()
            pure ()
        finally
            let _ := (<- JR.call l_connection "disconnect_0" #[])
            pure ()
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_problem : JV := jex5
            let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "responses") "add_1" #[(<- JR.new "GDInstructionState_Response" #[(<- JR.getField this "jc_token"), (<- JR.getField this "jc_error"), (<- JR.call l_problem "toString_0" #[]), (<- JR.getField this "jc_continuation")])])
            pure ()
        else
            throw jex5
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Runnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDInstructionState_jAnon2",
    javaName := "org.allbinary.game.canvas.GDInstructionState$2",
    super := "Runnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_url", JV.null), ("jc_method", JV.null), ("jc_contentType", JV.null), ("jc_body", JV.null), ("jc_token", JV.null), ("jc_result", JV.null), ("jc_continuation", JV.null), ("jc_error", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionState_jAnon2


