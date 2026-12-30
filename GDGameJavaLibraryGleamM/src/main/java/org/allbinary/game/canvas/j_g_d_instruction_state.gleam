// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class(), c9_class(), c10_class(), c11_class(), c12_class(), c13_class(), c14_class()]
}

// class GDInstructionState

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "dialogue", jr.new("GDDialogueTree", []))
    jr.set_field(this, "layerManager", jr.call_static("AllBinaryGameLayerManager", "getNullInstance_0", []))
    jr.set_field(this, "variables", jr.new("GDInstructionVariables", []))
    jr.set_field(this, "quests", jr.new("GDQuestUI", []))
    jr.set_field(this, "layerTimeScale", jr.new("HashMap", []))
    jr.set_field(this, "cameraZooms", jr.new("HashMap", []))
    jr.set_field(this, "dungeonLayers", jr.new("HashSet", []))
    jr.set_field(this, "cameraAngles", jr.new("HashMap", []))
    jr.set_field(this, "cameraX", jr.new("HashMap", []))
    jr.set_field(this, "cameraY", jr.new("HashMap", []))
    jr.set_field(this, "originalColors", jr.new("WeakHashMap", []))
    jr.set_field(this, "effects", jr.new("WeakHashMap", []))
    jr.set_field(this, "storage", jr.new("HashMap", []))
    jr.set_field(this, "down", jr.new("HashSet", []))
    jr.set_field(this, "pressed", jr.new("HashSet", []))
    jr.set_field(this, "released", jr.new("HashSet", []))
    jr.set_field(this, "releasedControllers", jr.new("HashSet", []))
    jr.set_field(this, "voiceRecognition", jr.new("GDVoiceRecognition", []))
    jr.set_field(this, "controllerPresses", jr.new("HashMap", []))
    jr.set_field(this, "controllerReleases", jr.new("HashMap", []))
    jr.set_field(this, "heldButtons", jr.new("HashMap", []))
    jr.set_field(this, "controllerDown", jr.new("HashMap", []))
    jr.set_field(this, "fades", jr.new("ArrayList", []))
    jr.set_field(this, "responses", jr.new("ConcurrentLinkedQueue", []))
    jr.set_field(this, "heldEvents", jr.new("HashSet", []))
    jr.set_field(this, "attracted", jr.new("WeakHashMap", []))
    jr.set_field(this, "curves", jr.new("GDCurvePath", []))
    jr.set_field(this, "swipe", jr.new("GDInstructionState$Swipe", []))
    jr.set_field(this, "objectSwipe", jr.new("GDInstructionState$Swipe", []))
    jr.set_field(this, "touchStarts", jr.new("ArrayList", []))
    jr.set_field(this, "touchEnds", jr.new("HashSet", []))
    jr.set_field(this, "layerListMap", jr.new("HashMap", []))
    jr.set_field(this, "touchPoints", jr.new("HashMap", []))
    jr.set_field(this, "structureStrings", jr.new("HashMap", []))
    jr.set_field(this, "clickedObject", jr.JStr(""))
    jr.set_field(this, "pressedPoints", jr.new("HashMap", []))
    jr.set_field(this, "clickStarts", jr.new("ArrayList", []))
    jr.set_field(this, "clickEnds", jr.new("ArrayList", []))
    jr.set_field(this, "layersVisible", jr.new("HashMap", []))
    jr.set_field(this, "disabledBehaviors", jr.new("WeakHashMap", []))
    jr.set_field(this, "bombCandidates", jr.new("ArrayList", []))
    jr.set_field(this, "stacks", jr.new("WeakHashMap", []))
    jr.set_field(this, "flipNames", jr.new("WeakHashMap", []))
    jr.set_field(this, "spritePoints", jr.new("HashMap", []))
    jr.set_field(this, "reflections", jr.new("WeakHashMap", []))
    jr.set_field(this, "pressedButton", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "selectorStart", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "switches", jr.new("WeakHashMap", []))
    jr.set_field(this, "previousSwitches", jr.new("WeakHashMap", []))
    jr.set_field(this, "selectedTool", jr.JStr("None"))
    jr.set_field(this, "shadows", jr.new("HashMap", []))
    jr.set_field(this, "panelControls", jr.new("GDPanelControls", []))
    jr.set_field(this, "eventForces", jr.new("GDEventForces", []))
    jr.set_field(this, "joystickPads", jr.new("HashMap", []))
    jr.set_field(this, "stickAngles", jr.new("HashMap", []))
    jr.set_field(this, "touchSticks", jr.new("HashMap", []))
    jr.set_field(this, "idlePoint", jr.new("GPoint", [jr.JInt(0), jr.JInt(0), jr.JInt(0)]))
    jr.set_field(this, "dialogs", jr.new("GDSettingsDialog$Values", []))
    jr.set_field(this, "titleClicks", jr.new("HashMap", []))
    jr.set_field(this, "orbits", jr.new("WeakHashMap", []))
    jr.set_field(this, "sceneFractions", jr.new("HashMap", []))
    jr.set_field(this, "eventNumbers", jr.new("HashMap", []))
    jr.set_field(this, "drags", jr.new("HashMap", []))
    jr.set_field(this, "dropped", jr.new("HashSet", []))
    jr.set_field(this, "dragOrigins", jr.new("WeakHashMap", []))
    jr.set_field(this, "dragReturns", jr.new("HashMap", []))
    jr.set_field(this, "cancelledDrags", jr.new("HashSet", []))
    jr.set_field(this, "spawners", jr.new("WeakHashMap", []))
    jr.set_field(this, "linkMotion", jr.new("WeakHashMap", []))
    jr.set_field(this, "sliderValues", jr.new("WeakHashMap", []))
    jr.set_field(this, "sliderMaximum", jr.new("WeakHashMap", []))
    jr.set_field(this, "viewControls", jr.new("ArrayList", []))
    jr.set_field(this, "controlPointers", jr.new("HashMap", []))
    jr.set_field(this, "strokeLayers", jr.new("ArrayList", []))
    jr.set_field(this, "noise", jr.new("GDNoise2D", []))
    jr.set_field(this, "fieldPaths", jr.new("WeakHashMap", []))
    jr.set_field(this, "noiseFrequencies", jr.new("HashMap", []))
    jr.set_field(this, "noiseOctaves", jr.new("HashMap", []))
    jr.set_field(this, "noisePersistence", jr.new("HashMap", []))
    jr.set_field(this, "noiseLacunarity", jr.new("HashMap", []))
    jr.set_field(this, "relativePointer", jr.new("GDRelativePointer", []))
    jr.set_field(this, "timeScale", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "saves", jr.new("GDSceneSave", []))
    jr.set_field(this, "flock", jr.new("GDFlock", []))
    jr.set_field(this, "vibration", jr.new("GDDeviceVibration", []))
    jr.set_field(this, "objectTimers", jr.new("WeakHashMap", []))
    jr.set_field(this, "tweens", jr.new("GDPositionTweens", []))
    jr.set_field(this, "cursorSampleFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "deferred", jr.new("ArrayList", []))
    jr.set_field(this, "timerStarts", jr.new("HashMap", []))
    jr.set_field(this, "pausedTimers", jr.new("HashMap", []))
    jr.set_field(this, "layerRemainders", jr.new("HashMap", []))
    jr.set_field(this, "layerDeltas", jr.new("HashMap", []))
    jr.set_field(this, "frameTimes", jr.new("ArrayDeque", []))
    jr.set_field(this, "lights", jr.new("GDLightMap", []))
    jr.set_field(this, "topDown", jr.new("GDTopDownMotion", []))
    jr.set_field(this, "roomCamera", jr.new("GDRoomCamera", []))
    jr.set_field(this, "unitSelection", jr.new("GDRtsSelection", []))
    jr.set_field(this, "sliderNumbers", jr.new("HashMap", []))
    jr.set_field(this, "paths", jr.new("GDPathMotion", []))
    jr.set_field(this, "navigation", jr.new("GDPathMotion", []))
    jr.set_field(this, "flashes", jr.new("WeakHashMap", []))
    jr.set_field(this, "platforms", jr.new("GDPlatformMotion", []))
    jr.set_field(this, "hedgehog", jr.new("GDHedgehogMotion", []))
    jr.set_field(this, "worlds", jr.new("ArrayList", [jr.JInt(1)]))
    jr.set_field(this, "jointConnectors", jr.new("WeakHashMap", []))
    jr.set_field(this, "worldImages", jr.new("HashMap", []))
    jr.set_field(this, "followedViews", jr.new("HashMap", []))
    jr.set_field(this, "followLimits", jr.new("HashMap", []))
    jr.set_field(this, "controllerNames", jr.new("HashMap", []))
    jr.set_field(this, "controllerButtons", jr.new("HashMap", []))
    jr.set_field(this, "lastButtonIds", jr.new("HashMap", []))
    jr.set_field(this, "stickPositions", jr.new("HashMap", []))
    jr.set_field(this, "releasedGroups", jr.new("HashMap", []))
    jr.set_field(this, "linkedPresses", jr.new("ArrayDeque", []))
    jr.set_field(this, "nearestByNode", jr.new("HashMap", []))
    jr.set_field(this, "instanceRandom", jr.new("Random", []))
    jr.set_field(this, "instancePicks", jr.new("HashMap", []))
    jr.set_field(this, "oscillations", jr.new("WeakHashMap", []))
    jr.set_field(this, "attachments", jr.new("WeakHashMap", []))
    jr.set_field(this, "depthOffsets", jr.new("HashMap", []))
    jr.set_field(this, "creationDepths", jr.new("HashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDInstructionState", "orientationSource", jr.new("GDInstructionState$OrientationSource", []))
    jr.set_static("GDInstructionState", "NO_PHYSICS_POINTER", jr.as_i(jr.get_static("Integer", "MIN_VALUE")))
    jr.JNull
}

fn c1_m8__camerazoom(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(jr.call(jr.get_field(this, "cameraZooms"), "getOrDefault_2", [l_layer, jr.JDouble(1.0)]))
}

fn c1_m9__setcamerazoom(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_zoom] = jargs
    let l_zoom = jr.as_d(l_zoom)
        case jr.truth(case jr.truth(jr.gt(l_zoom, jr.JDouble(0.0))) { True -> jr.call_static("Double", "isFinite_1", [l_zoom]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_field(this, "cameraZooms"), "put_2", [l_layer, l_zoom])
            case jr.truth(jr.call(jr.get_field(this, "dungeonLayers"), "contains_1", [l_layer])) {
                True -> {
                jr.call(this, "projectView_3", [l_layer, jr.call(this, "cameraLeft_1", [l_layer]), jr.call(this, "cameraTop_1", [l_layer])])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m11__copycameraangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_destination] = jargs
        jr.call(jr.get_field(this, "cameraAngles"), "put_2", [l_destination, jr.call(jr.get_field(this, "cameraAngles"), "getOrDefault_2", [l_source, jr.JDouble(0.0)])])
    jr.JNull
}

fn c1_m14__cameraleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_i(jr.call(jr.get_field(this, "cameraX"), "getOrDefault_2", [l_layer, jr.JInt(0)]))
}

fn c1_m15__cameratop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_i(jr.call(jr.get_field(this, "cameraY"), "getOrDefault_2", [l_layer, jr.JInt(0)]))
}

fn c1_m24__installvoicerecognition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_service] = jargs
        jr.set_field(this, "voiceRecognition", l_service)
    jr.JNull
}

fn c1_m33__firstmatch(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event, l_active] = jargs
    let l_event = jr.as_i(l_event)
    jr.method(fn() {
            case jr.truth(l_active) {
            True -> {
            jr.ret(jr.call(jr.get_field(this, "heldEvents"), "add_1", [l_event]))
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(this, "heldEvents"), "remove_1", [l_event])
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m36__booleanargument(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_values, l_numbers, l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_values, jr.JNull)) { True -> jr.lt(l_index, jr.alen(l_values)) False -> jr.JBool(False) }) { True -> jr.ne(jr.aget(l_values, l_index), jr.JNull) False -> jr.JBool(False) }) {
            True -> {
            let l_value = jr.call(jr.aget(l_values, l_index), "toString_0", [])
            jr.ret(case jr.truth(case jr.truth(jr.call_static("Boolean", "parseBoolean_1", [l_value])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("1"), "equals_1", [l_value]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [l_value]) })
            Nil
        }
            False -> Nil
        }
            jr.ret(case jr.truth(case jr.truth(jr.ne(l_numbers, jr.JNull)) { True -> jr.lt(l_index, jr.alen(l_numbers)) False -> jr.JBool(False) }) { True -> jr.ne(jr.aget(l_numbers, l_index), jr.JInt(0)) False -> jr.JBool(False) })
        jr.JNull
    })
}

fn c1_m42__swipepoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expression] = jargs
    jr.as_i(jr.to_i(jr.call(jr.get_field(this, "objectSwipe"), "measure_1", [l_expression])))
}

fn c1_m54__layervisible(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    jr.call(jr.get_field(this, "layersVisible"), "getOrDefault_2", [l_name, jr.JBool(True)])
}

fn c1_m55__setlayervisible(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_visible] = jargs
        jr.call(jr.get_field(this, "layersVisible"), "put_2", [l_name, l_visible])
    jr.JNull
}

fn c1_m56__initiallyhidden(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.call(jr.get_field(this, "layersVisible"), "putIfAbsent_2", [l_name, jr.JBool(False)])
    jr.JNull
}

fn c1_m57__inside(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_point] = jargs
    jr.call(this, "inside_3", [l_layer, jr.call(this, "groupCoordinate_3", [l_layer, jr.call(l_point, "getX_0", []), jr.JBool(True)]), jr.call(this, "groupCoordinate_3", [l_layer, jr.call(l_point, "getY_0", []), jr.JBool(False)])])
}

fn c1_m58__inside(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "layerVisible_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_layer, "hasPathOrigin_0", [])) {
            True -> {
            jr.ret(jr.call(l_layer, "pathContains_2", [l_x, l_y]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(jr.call_static("RectangleCollisionUtil", "getInstance_0", []), "isInside_6", [jr.call(l_layer, "getXP_0", []), jr.call(l_layer, "hitTop_0", []), jr.call(l_layer, "getX2_0", []), jr.call(l_layer, "hitBottom_0", []), jr.call(l_layer, "sliderCoordinate_3", [l_x, l_y, jr.JBool(True)]), jr.call(l_layer, "sliderCoordinate_3", [l_x, l_y, jr.JBool(False)])]))
        jr.JNull
    })
}

fn c1_m60__enablebehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior, l_enabled] = jargs
        case jr.truth(l_enabled) {
            True -> {
            case jr.truth(jr.call(jr.get_field(this, "disabledBehaviors"), "containsKey_1", [l_layer])) {
                True -> {
                jr.call(jr.call(jr.get_field(this, "disabledBehaviors"), "get_1", [l_layer]), "remove_1", [l_behavior])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "disabledBehaviors"), "containsKey_1", [l_layer]))) {
                True -> {
                jr.call(jr.get_field(this, "disabledBehaviors"), "put_2", [l_layer, jr.new("HashSet", [])])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.call(jr.get_field(this, "disabledBehaviors"), "get_1", [l_layer]), "add_1", [l_behavior])
            Nil
        }
        }
    jr.JNull
}

fn c1_m62__initializebombplayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior, l_id, l_capacity, l_range, l_bomb_key] = jargs
    let l_id = jr.as_d(l_id)
    let l_capacity = jr.as_d(l_capacity)
    let l_range = jr.as_d(l_range)
        let l_prefix = jr.concat(jr.concat(jr.JStr("__behavior."), l_behavior), jr.JStr("."))
        jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.concat(l_prefix, jr.JStr("Id")), l_id])
        jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.concat(l_prefix, jr.JStr("InitialBombCapacity")), l_capacity])
        jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.concat(l_prefix, jr.JStr("InitialBombRange")), l_range])
        jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.concat(l_prefix, jr.JStr("BombCapacity")), l_capacity])
        jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.concat(l_prefix, jr.JStr("BombRange")), l_range])
        jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.concat(l_prefix, jr.JStr("IsDead")), jr.JBool(False)])
        case jr.truth(jr.not(jr.call(l_bomb_key, "isEmpty_0", []))) {
            True -> {
            jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.JStr("Keys.Bomb"), l_bomb_key])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m63__enabled(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior] = jargs
    case jr.truth(jr.not(jr.call(jr.get_field(this, "disabledBehaviors"), "containsKey_1", [l_layer]))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.call(jr.get_field(this, "disabledBehaviors"), "get_1", [l_layer]), "contains_1", [l_behavior])) }
}

fn c1_m66__stack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "stacks"), "containsKey_1", [l_owner]))) {
            True -> {
            jr.call(jr.get_field(this, "stacks"), "put_2", [l_owner, jr.new("ArrayList", [])])
            Nil
        }
            False -> Nil
        }
        let l_stack = jr.call(jr.get_field(this, "stacks"), "get_1", [l_owner])
        {
            let l_i = jr.cell(jr.as_i(jr.sub(jr.call(l_stack, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
            case jr.truth(jr.call(jr.call(l_stack, "get_1", [jr.get(l_i)]), "isDestroyed_0", [])) {
                True -> {
                jr.call(l_stack, "remove_1", [jr.get(l_i)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    l_stack
}

fn c1_m67__configureflip(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_front, l_back] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "flipNames"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "flipNames"), "put_2", [l_layer, jr.array_of("L", [l_front, l_back])])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m68__flipped(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    case jr.truth(jr.call(jr.get_field(this, "flipNames"), "containsKey_1", [l_layer])) { True -> jr.call(jr.aget(jr.call(jr.get_field(this, "flipNames"), "get_1", [l_layer]), jr.JInt(1)), "equals_1", [jr.call(jr.get_field(l_layer, "gdObject"), "getAnimationFromIndex_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "animation")])]) False -> jr.JBool(False) }
}

fn c1_m69__flip(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_back] = jargs
        case jr.truth(jr.call(jr.get_field(this, "flipNames"), "containsKey_1", [l_layer])) {
            True -> {
            let l_name = jr.aget(jr.call(jr.get_field(this, "flipNames"), "get_1", [l_layer]), case jr.truth(l_back) { True -> jr.JInt(1) False -> jr.JInt(0) })
            case jr.truth(jr.call(jr.get_field(l_layer, "gdObject"), "setAnimation_1", [jr.call(jr.get_field(l_layer, "gdObject"), "getAnimation_1", [l_name])])) {
                True -> {
                jr.call(l_layer, "resetAnimation_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m71__needsspritepoints(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "spritePoints"), "isEmpty_0", [])
}

fn c1_m72__registerpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_animation, l_point, l_x, l_y] = jargs
    let l_animation = jr.as_i(l_animation)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(this, "registerPoint_7", [l_name, l_animation, l_point, l_x, l_y, jr.JInt(0), jr.JInt(0)])
    jr.JNull
}

fn c1_m73__registerpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_animation, l_point, l_x, l_y, l_origin_x, l_origin_y] = jargs
    let l_animation = jr.as_i(l_animation)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_origin_x = jr.as_i(l_origin_x)
    let l_origin_y = jr.as_i(l_origin_y)
        jr.call(jr.get_field(this, "spritePoints"), "put_2", [jr.concat(jr.concat(jr.concat(jr.concat(l_name, jr.JStr("/")), l_animation), jr.JStr("/")), l_point), jr.array_of("I", [l_x, l_y, l_origin_x, l_origin_y])])
    jr.JNull
}

fn c1_m74__hasoffsetorigin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_point] = jargs
        let l_xy = jr.call(jr.get_field(this, "spritePoints"), "get_1", [jr.concat(jr.concat(jr.concat(jr.concat(jr.get_field(l_any_type, "name"), jr.JStr("/")), jr.get_field(l_any_type, "animation")), jr.JStr("/")), l_point)])
    case jr.truth(jr.ne(l_xy, jr.JNull)) { True -> case jr.truth(jr.ne(jr.aget(l_xy, jr.JInt(2)), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(jr.aget(l_xy, jr.JInt(3)), jr.JInt(0)) } False -> jr.JBool(False) }
}

fn c1_m75__spriteworldpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_point, l_horizontal] = jargs
    jr.method(fn() {
            let l_xy = jr.call(jr.get_field(this, "spritePoints"), "get_1", [jr.concat(jr.concat(jr.concat(jr.concat(jr.get_field(l_any_type, "name"), jr.JStr("/")), jr.get_field(l_any_type, "animation")), jr.JStr("/")), l_point)])
            let l_base = jr.as_i(case jr.truth(l_horizontal) { True -> jr.call(l_any_type, "X_0", []) False -> jr.call(l_any_type, "Y_0", []) })
            case jr.truth(jr.eq(l_xy, jr.JNull)) {
            True -> {
            jr.ret(jr.as_i(l_base))
            Nil
        }
            False -> Nil
        }
            let l_x = jr.as_d(jr.to_d(jr.mul(jr.to_f(jr.sub(jr.aget(l_xy, jr.JInt(0)), jr.aget(l_xy, jr.JInt(2)))), jr.get_field(l_any_type, "scaleX"))))
            let l_y = jr.as_d(jr.to_d(jr.mul(jr.to_f(jr.sub(jr.aget(l_xy, jr.JInt(1)), jr.aget(l_xy, jr.JInt(3)))), jr.get_field(l_any_type, "scaleY"))))
            let l_angle = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(l_any_type, "Angle_0", [])]))
            let l_offset = jr.as_d(case jr.truth(l_horizontal) { True -> jr.sub(jr.mul(l_x, jr.call_static("Math", "cos_1", [l_angle])), jr.mul(l_y, jr.call_static("Math", "sin_1", [l_angle]))) False -> jr.add(jr.mul(l_x, jr.call_static("Math", "sin_1", [l_angle])), jr.mul(l_y, jr.call_static("Math", "cos_1", [l_angle]))) })
            jr.ret(jr.as_i(jr.add(l_base, jr.to_i(jr.call_static("Math", "round_1", [l_offset])))))
        jr.JNull
    })
}

fn c1_m76__pointoffset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_point, l_axis, l_fallback] = jargs
    let l_axis = jr.as_i(l_axis)
    let l_fallback = jr.as_i(l_fallback)
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "spritePoints"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.as_i(l_fallback))
            Nil
        }
            False -> Nil
        }
            let l_key = jr.concat(jr.concat(jr.concat(jr.concat(jr.get_field(jr.get_field(l_layer, "gdObject"), "name"), jr.JStr("/")), jr.get_field(jr.get_field(l_layer, "gdObject"), "animation")), jr.JStr("/")), l_point)
            jr.ret(jr.as_i(case jr.truth(jr.call(jr.get_field(this, "spritePoints"), "containsKey_1", [l_key])) { True -> jr.aget(jr.call(jr.get_field(this, "spritePoints"), "get_1", [l_key]), l_axis) False -> l_fallback }))
        jr.JNull
    })
}

fn c1_m79__pointerdown(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        let l_code = jr.as_i(case jr.truth(jr.call(jr.JStr("Right"), "equalsIgnoreCase_1", [l_name])) { True -> jr.JInt(3) False -> case jr.truth(jr.call(jr.JStr("Middle"), "equalsIgnoreCase_1", [l_name])) { True -> jr.JInt(2) False -> jr.JInt(1) } })
    case jr.truth(jr.call(this, "pointerDown_0", [])) { True -> jr.eq(jr.get_field(this, "pressedButton"), l_code) False -> jr.JBool(False) }
}

fn c1_m81__pressnumber(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.get_field(this, "pressNumber"))
}

fn c1_m82__touchbeganonside(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_left, l_width] = jargs
    let l_width = jr.as_i(l_width)
    jr.method(fn() {
            jr.for_each_simple(jr.get_field(this, "touchStarts"), fn(l_id) { {
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "pressedPoints"), "containsKey_1", [l_id])) { True -> jr.eq(jr.lt(jr.call(jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_id]), "getX_0", []), jr.div(l_width, jr.JInt(2))), l_left) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m83__pointerdown(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.not(jr.call(jr.get_field(this, "pressedPoints"), "isEmpty_0", []))
}

fn c1_m85__randomindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "randomIndex"))
}

fn c1_m86__chooserandom(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_visibility] = jargs
    let l_visibility = jr.as_i(l_visibility)
        let l_count = jr.cell(jr.as_i(jr.JInt(0)))
        jr.set_field(this, "randomIndex", jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_index)])
            case jr.truth(case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> case jr.truth(jr.ne(l_visibility, jr.JInt(0))) { True -> jr.ne(jr.gt(l_visibility, jr.JInt(0)), jr.call(l_layer, "isVisible_0", [])) False -> jr.JBool(False) } }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.incr(fn() { jr.get(l_count) }, fn(jv) { jr.set(l_count, jv) }, 1, True)
            case jr.truth(jr.lt(jr.mul(jr.call_static("Math", "random_0", []), jr.to_d(jr.get(l_count))), jr.JDouble(1.0))) {
                True -> {
                jr.set_field(this, "randomIndex", jr.as_i(jr.get(l_index)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.gt(jr.get(l_count), jr.JInt(0))
}

fn c1_m87__pressedcenter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_objects, l_horizontal, l_fallback] = jargs
    let l_fallback = jr.as_i(l_fallback)
    jr.method(fn() {
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_objects, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_objects, "get_1", [jr.get(l_index)])
            case jr.truth(jr.call(this, "pressing_1", [l_layer])) {
                True -> {
                jr.ret(jr.as_i(case jr.truth(l_horizontal) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", []) False -> jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", []) }))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.as_i(l_fallback))
        jr.JNull
    })
}

fn c1_m89__startingselectors(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.ge(jr.get_field(this, "selectorStart"), jr.JLong(0))) { True -> jr.eq(jr.get_field(this, "selectorStart"), jr.get_field(this, "frameIndex")) False -> jr.JBool(False) }
}

fn c1_m90__updateselector(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.lt(jr.get_field(this, "selectorStart"), jr.JLong(0))) {
            True -> {
            jr.set_field(this, "selectorStart", jr.as_j(jr.get_field(this, "frameIndex")))
            Nil
        }
            False -> Nil
        }
        jr.set_field(jr.get_field(l_layer, "selector"), "chosen", jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(this, "clickEnds"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_point = jr.call(jr.get_field(this, "clickEnds"), "get_1", [jr.get(l_index)])
            case jr.truth(case jr.truth(jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "clickStarts"), "get_1", [jr.get(l_index)])])) { True -> jr.call(this, "inside_2", [l_layer, l_point]) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(l_layer, "selector"), "click_2", [jr.sub(jr.call(l_point, "getX_0", []), jr.call(l_layer, "getXP_0", [])), jr.sub(jr.call(l_point, "getY_0", []), jr.call(l_layer, "getYP_0", []))])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m91__pressingany(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_objects] = jargs
    jr.method(fn() {
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_objects, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.call(this, "pressing_1", [jr.call(l_objects, "get_1", [jr.get(l_i)])])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m92__haspointerinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.not(jr.call(jr.get_field(this, "pressedPoints"), "isEmpty_0", []))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "clickEnds"), "isEmpty_0", [])) }
}

fn c1_m97__updateswitch(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_initial] = jargs
        let l_value = jr.call(jr.get_field(this, "switches"), "getOrDefault_2", [l_layer, l_initial])
        jr.call(jr.get_field(this, "previousSwitches"), "put_2", [l_layer, l_value])
        case jr.truth(jr.not(jr.call(jr.get_field(this, "switches"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(this, "setSwitch_2", [l_layer, l_value])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(this, "clicked_1", [l_layer])) {
            True -> {
            jr.call(this, "setSwitch_2", [l_layer, jr.not(l_value)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m98__setswitch(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_checked] = jargs
        jr.call(jr.get_field(this, "switches"), "put_2", [l_layer, l_checked])
        case jr.truth(jr.call(jr.get_field(l_layer, "gdObject"), "setAnimation_1", [jr.call(jr.get_field(l_layer, "gdObject"), "getAnimationFromIndex_1", [case jr.truth(l_checked) { True -> jr.JInt(1) False -> jr.JInt(0) }])])) {
            True -> {
            jr.call(l_layer, "resetAnimation_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m99__checked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.call(jr.get_field(this, "switches"), "getOrDefault_2", [l_layer, jr.JBool(False)])
}

fn c1_m100__justswitched(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    case jr.truth(jr.eq(jr.call(this, "checked_1", [l_layer]), l_value)) { True -> jr.ne(jr.call(jr.get_field(this, "previousSwitches"), "getOrDefault_2", [l_layer, jr.JBool(False)]), l_value) False -> jr.JBool(False) }
}

fn c1_m106__registertouchstick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_identifier, l_layers] = jargs
    let l_player = jr.as_i(l_player)
        jr.call(jr.get_field(this, "touchSticks"), "put_2", [jr.concat(jr.concat(l_player, jr.JStr(":")), l_identifier), l_layers])
    jr.JNull
}

fn c1_m107__touchstick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_identifier, l_angle] = jargs
    let l_player = jr.as_i(l_player)
    jr.method(fn() {
            let l_layers = jr.call(jr.get_field(this, "touchSticks"), "get_1", [jr.concat(jr.concat(l_player, jr.JStr(":")), l_identifier)])
            case jr.truth(case jr.truth(jr.eq(l_layers, jr.JNull)) { True -> jr.JBool(True) False -> jr.eq(jr.call(l_layers, "size_0", []), jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_index)])
            case jr.truth(jr.ne(jr.call(this, "stickPosition_1", [l_layer]), jr.get_field(this, "idlePoint"))) {
                True -> {
                jr.ret(jr.as_d(jr.call(this, "joystick_2", [l_layer, l_angle])))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.as_d(case jr.truth(l_angle) { True -> jr.call(this, "joystick_2", [jr.call(l_layers, "get_1", [jr.JInt(0)]), jr.JBool(True)]) False -> jr.JInt(0) }))
        jr.JNull
    })
}

fn c1_m108__stickposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.call(jr.get_field(this, "pressedPoints"), "keySet_0", []), fn(l_id) { {
            case jr.truth(case jr.truth(jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_id])])) { True -> jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_id]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call(jr.get_field(this, "touchPoints"), "get_1", [l_id]))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.get_field(this, "idlePoint"))
        jr.JNull
    })
}

fn c1_m110__joystick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_angle] = jargs
    jr.method(fn() {
            let l_point = jr.call(this, "stickPosition_1", [l_layer])
            case jr.truth(jr.eq(l_point, jr.get_field(this, "idlePoint"))) {
            True -> {
            jr.ret(jr.as_d(case jr.truth(l_angle) { True -> jr.call(jr.get_field(this, "stickAngles"), "getOrDefault_2", [l_layer, jr.JDouble(0.0)]) False -> jr.JInt(0) }))
            Nil
        }
            False -> Nil
        }
            let l_x = jr.as_d(jr.sub(jr.call(l_point, "getX_0", []), jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", [])))
            let l_y = jr.as_d(jr.sub(jr.call(l_point, "getY_0", []), jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", [])))
            let l_radius = jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), jr.mul(jr.call_static("Math", "min_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.get_field(jr.get_field(l_layer, "gdObject"), "height")]), jr.JDouble(0.5))]))
            case jr.truth(case jr.truth(jr.ne(l_x, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.ne(l_y, jr.JDouble(0.0)) }) {
            True -> {
            jr.call(jr.get_field(this, "stickAngles"), "put_2", [l_layer, jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [l_y, l_x])])])
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(case jr.truth(l_angle) { True -> jr.call(jr.get_field(this, "stickAngles"), "getOrDefault_2", [l_layer, jr.JDouble(0.0)]) False -> jr.call_static("Math", "min_2", [jr.JInt(1), jr.div(jr.call_static("Math", "hypot_2", [l_x, l_y]), l_radius)]) }))
        jr.JNull
    })
}

fn c1_m111__activatejoystick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_pad] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "joystickPads"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "joystickPads"), "put_2", [l_layer, jr.call(l_pad, "create_4", [this, jr.call(l_layer, "getXP_0", []), jr.call(l_layer, "getYP_0", []), jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")])])
            Nil
        }
            False -> Nil
        }
        let l_handle = jr.call(jr.get_field(this, "joystickPads"), "get_1", [l_layer])
        let l_radians = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(this, "joystick_2", [l_layer, jr.JBool(True)])]))
        let l_distance = jr.as_d(jr.mul(jr.mul(jr.call(this, "joystick_2", [l_layer, jr.JBool(False)]), jr.call_static("Math", "min_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.get_field(jr.get_field(l_layer, "gdObject"), "height")])), jr.JDouble(0.5)))
        let l_x = jr.as_i(jr.add(jr.sub(jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", []), jr.div(jr.get_field(jr.get_field(l_handle, "gdObject"), "width"), jr.JInt(2))), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_distance, jr.call_static("Math", "cos_1", [l_radians]))]))))
        let l_y = jr.as_i(jr.add(jr.sub(jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", []), jr.div(jr.get_field(jr.get_field(l_handle, "gdObject"), "height"), jr.JInt(2))), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_distance, jr.call_static("Math", "sin_1", [l_radians]))]))))
        jr.call(l_handle, "setPosition_3", [l_x, l_y, jr.add(jr.call(l_layer, "getZP_0", []), jr.JInt(1))])
        jr.call(l_handle, "updateGDObject_1", [jr.JInt(0)])
    jr.JNull
}

fn c1_m112__pressingx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.call(jr.get_field(this, "pressedPoints"), "keySet_0", []), fn(l_id) { {
            case jr.truth(case jr.truth(jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_id])])) { True -> jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_id]) False -> jr.JBool(False) }) {
                True -> {
                let l_point = jr.call(jr.get_field(this, "touchPoints"), "get_1", [l_id])
                jr.ret(jr.as_i(jr.call(l_layer, "sliderCoordinate_3", [jr.call(l_point, "getX_0", []), jr.call(l_point, "getY_0", []), jr.JBool(True)])))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.as_i(jr.call(l_layer, "getXP_0", [])))
        jr.JNull
    })
}

fn c1_m113__pressedoutside(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.call(jr.get_field(this, "pressedPoints"), "keySet_0", []), fn(l_id) { {
            case jr.truth(case jr.truth(case jr.truth(jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_id])])) { True -> jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_id]) False -> jr.JBool(False) }) { True -> jr.not(jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "touchPoints"), "get_1", [l_id])])) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m114__pressing(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.call(jr.get_field(this, "pressedPoints"), "keySet_0", []), fn(l_id) { {
            case jr.truth(case jr.truth(jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_id])])) { True -> jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "touchPoints"), "get_1", [l_id])]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m115__overpointer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            jr.for_each_simple(jr.get_field(this, "clickEnds"), fn(l_point) { {
            case jr.truth(jr.call(this, "inside_2", [l_layer, l_point])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            case jr.truth(jr.not(jr.call(jr.get_field(this, "clickEnds"), "isEmpty_0", []))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(this, "hovered_3", [l_layer, l_x, l_y]))
        jr.JNull
    })
}

fn c1_m116__hovered(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "layerVisible_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.for_each_simple(jr.call(jr.get_field(this, "touchPoints"), "values_0", []), fn(l_point) { {
            case jr.truth(jr.call(this, "inside_2", [l_layer, l_point])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            case jr.truth(jr.call(l_layer, "hasPathOrigin_0", [])) {
            True -> {
            jr.ret(jr.call(l_layer, "pathContains_2", [l_x, l_y]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(jr.call_static("RectangleCollisionUtil", "getInstance_0", []), "isInside_6", [jr.call(l_layer, "getXP_0", []), jr.call(l_layer, "hitTop_0", []), jr.call(l_layer, "getX2_0", []), jr.call(l_layer, "hitBottom_0", []), l_x, l_y]))
        jr.JNull
    })
}

fn c1_m117__clickedindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers] = jargs
    jr.method(fn() {
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(case jr.truth(jr.not(jr.call(l_layer, "isDestroyed_0", []))) { True -> jr.call(this, "clicked_1", [l_layer]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.as_i(jr.get(l_i)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.as_i(jr.JInt(-1)))
        jr.JNull
    })
}

fn c1_m118__updateinputfocus(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "clickEnds"), "isEmpty_0", []))) {
            True -> {
            let l_last = jr.as_i(jr.sub(jr.call(jr.get_field(this, "clickEnds"), "size_0", []), jr.JInt(1)))
            let l_focused = case jr.truth(case jr.truth(case jr.truth(jr.call(l_layer, "isVisible_0", [])) { True -> jr.get_field(l_layer, "sceneLayerVisible") False -> jr.JBool(False) }) { True -> jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "clickStarts"), "get_1", [l_last])]) False -> jr.JBool(False) }) { True -> jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "clickEnds"), "get_1", [l_last])]) False -> jr.JBool(False) }
            jr.call(jr.call(jr.call(l_layer, "getDimensionalBehavior_0", []), "getAnimationBehavior_0", []), "setFocus_1", [l_focused])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m119__insidechoice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_point, l_bounds, l_start] = jargs
    let l_start = jr.as_i(l_start)
        let l_x = jr.as_i(jr.mul(jr.sub(jr.call(l_point, "getX_0", []), jr.call(l_layer, "getXP_0", [])), jr.aget(l_bounds, jr.JInt(0))))
        let l_y = jr.as_i(jr.mul(jr.sub(jr.call(l_point, "getY_0", []), jr.call(l_layer, "getYP_0", [])), jr.aget(l_bounds, jr.JInt(1))))
        let l_width = jr.as_i(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"))
        let l_height = jr.as_i(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"))
    case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.mul(jr.aget(l_bounds, l_start), l_width))) { True -> jr.lt(l_x, jr.mul(jr.add(jr.aget(l_bounds, l_start), jr.aget(l_bounds, jr.add(l_start, jr.JInt(2)))), l_width)) False -> jr.JBool(False) }) { True -> jr.ge(l_y, jr.mul(jr.aget(l_bounds, jr.add(l_start, jr.JInt(1))), l_height)) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.mul(jr.add(jr.aget(l_bounds, jr.add(l_start, jr.JInt(1))), jr.aget(l_bounds, jr.add(l_start, jr.JInt(3)))), l_height)) False -> jr.JBool(False) }
}

fn c1_m121__dialogcoordinate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_horizontal] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "clickEnds"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
            let l_index = jr.as_i(jr.sub(jr.call(jr.get_field(this, "clickEnds"), "size_0", []), jr.JInt(1)))
            let l_start = jr.call(jr.get_field(this, "clickStarts"), "get_1", [l_index])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(jr.call(l_start, "getX_0", []), jr.call(l_layer, "getXP_0", []))) { True -> jr.JBool(True) False -> jr.ge(jr.call(l_start, "getX_0", []), jr.call(l_layer, "getX2_0", [])) }) { True -> jr.JBool(True) False -> jr.lt(jr.call(l_start, "getY_0", []), jr.call(l_layer, "getYP_0", [])) }) { True -> jr.JBool(True) False -> jr.ge(jr.call(l_start, "getY_0", []), jr.call(l_layer, "getY2_0", [])) }) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
            let l_end = jr.call(jr.get_field(this, "clickEnds"), "get_1", [l_index])
            jr.ret(jr.as_i(case jr.truth(l_horizontal) { True -> jr.sub(jr.call(l_end, "getX_0", []), jr.call(l_layer, "getXP_0", [])) False -> jr.sub(jr.call(l_end, "getY_0", []), jr.call(l_layer, "getYP_0", [])) }))
        jr.JNull
    })
}

fn c1_m123__titlehit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_bounds] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "layerVisible_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")]))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "clickEnds"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            {
                let l_start = jr.cell(jr.as_i(jr.JInt(2)))
                jr.for_simple(fn() { jr.lt(jr.add(jr.get(l_start), jr.JInt(3)), jr.alen(l_bounds)) }, fn() { jr.compound(fn() { jr.get(l_start) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_start, jv) }) Nil }, fn() {
                case jr.truth(case jr.truth(jr.call_static("GDInstructionState", "insideChoice_4", [l_layer, jr.call(jr.get_field(this, "clickStarts"), "get_1", [jr.get(l_i)]), l_bounds, jr.get(l_start)])) { True -> jr.call_static("GDInstructionState", "insideChoice_4", [l_layer, jr.call(jr.get_field(this, "clickEnds"), "get_1", [jr.get(l_i)]), l_bounds, jr.get(l_start)]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.as_i(jr.div(jr.sub(jr.get(l_start), jr.JInt(2)), jr.JInt(4))))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.as_i(jr.JInt(-1)))
        jr.JNull
    })
}

fn c1_m124__choiceclicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_bounds] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "layerVisible_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "clickEnds"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            {
                let l_start = jr.cell(jr.as_i(jr.JInt(2)))
                jr.for_simple(fn() { jr.lt(jr.add(jr.get(l_start), jr.JInt(3)), jr.alen(l_bounds)) }, fn() { jr.compound(fn() { jr.get(l_start) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_start, jv) }) Nil }, fn() {
                case jr.truth(case jr.truth(jr.call_static("GDInstructionState", "insideChoice_4", [l_layer, jr.call(jr.get_field(this, "clickStarts"), "get_1", [jr.get(l_i)]), l_bounds, jr.get(l_start)])) { True -> jr.call_static("GDInstructionState", "insideChoice_4", [l_layer, jr.call(jr.get_field(this, "clickEnds"), "get_1", [jr.get(l_i)]), l_bounds, jr.get(l_start)]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m125__hasdialogueclick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.not(jr.call(jr.get_field(this, "clickEnds"), "isEmpty_0", []))
}

fn c1_m126__clicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "clickEnds"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            case jr.truth(case jr.truth(jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "clickStarts"), "get_1", [jr.get(l_i)])])) { True -> jr.call(this, "inside_2", [l_layer, jr.call(jr.get_field(this, "clickEnds"), "get_1", [jr.get(l_i)])]) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(this, "clickedObject", jr.get_field(jr.get_field(l_layer, "gdObject"), "name"))
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m131__groupcoordinate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_pixel, l_horizontal] = jargs
    let l_pixel = jr.as_i(l_pixel)
    jr.method(fn() {
            let l_name = jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "groupCamera"))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "followedViews"), "containsKey_1", [l_name])) }) {
            True -> {
            jr.ret(jr.as_i(l_pixel))
            Nil
        }
            False -> Nil
        }
            let l_util = jr.call_static("GDUtil", "getInstance_0", [])
            let l_center = jr.as_i(jr.div(case jr.truth(l_horizontal) { True -> jr.call(l_util, "SceneWindowWidth_0", []) False -> jr.call(l_util, "SceneWindowHeight_0", []) }, jr.JInt(2)))
            jr.ret(jr.as_i(jr.add(jr.add(jr.call(this, "projectedOrigin_2", [l_name, l_horizontal]), l_center), jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.to_d(jr.sub(l_pixel, l_center)), jr.call(this, "cameraZoom_1", [l_name]))])))))
        jr.JNull
    })
}

fn c1_m132__overnamedobjects(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_name, l_point] = jargs
    jr.method(fn() {
            let l_members = jr.new("ArrayList", [])
            jr.call(jr.get_field(this, "variables"), "collect_3", [l_scene, l_name, l_members])
            case jr.truth(jr.call(l_members, "isEmpty_0", [])) {
            True -> {
            jr.call(jr.get_field(this, "variables"), "collect_3", [l_game, l_name, l_members])
            Nil
        }
            False -> Nil
        }
            jr.for_each("", l_members, fn(l_item) { {
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_item, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.not(jr.call(l_item, "isVisible_0", [])) }) { True -> jr.JBool(True) False -> jr.not(jr.call(this, "layerVisible_1", [jr.get_field(jr.get_field(l_item, "gdObject"), "gdLayerName")])) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_x = jr.as_i(jr.call(this, "groupCoordinate_3", [l_item, jr.call(l_point, "getX_0", []), jr.JBool(True)]))
            let l_y = jr.as_i(jr.call(this, "groupCoordinate_3", [l_item, jr.call(l_point, "getY_0", []), jr.JBool(False)]))
            case jr.truth(jr.ne(jr.get_field(l_item, "viewControl"), jr.get_static("GDViewControl", "EMPTY"))) {
                True -> {
                case jr.truth(jr.call(jr.get_field(l_item, "viewControl"), "contains_2", [jr.sub(l_x, jr.call(l_item, "getXP_0", [])), jr.sub(l_y, jr.call(l_item, "getYP_0", []))])) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.call(l_item, "getXP_0", []))) { True -> jr.lt(l_x, jr.call(l_item, "getX2_0", [])) False -> jr.JBool(False) }) { True -> jr.ge(l_y, jr.call(l_item, "getYP_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.call(l_item, "getY2_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m134__usesgroupcamera(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    case jr.truth(jr.get_field(this, "groupCamera")) { True -> jr.call(jr.get_field(this, "followedViews"), "containsKey_1", [l_layer]) False -> jr.JBool(False) }
}

fn c1_m143__dragcancelled(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.call(jr.get_field(this, "cancelledDrags"), "contains_1", [l_layer])
}

fn c1_m144__canceldrag(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_duration, l_easing] = jargs
    let l_duration = jr.as_j(l_duration)
    jr.method(fn() {
            let l_origin = jr.call(jr.get_field(this, "dragOrigins"), "get_1", [l_layer])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_origin, jr.JNull)) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_origin, "anyType"), jr.get_field(l_layer, "gdObject")) }) { True -> jr.JBool(True) False -> jr.call(l_layer, "isDestroyed_0", []) }) { True -> jr.JBool(True) False -> jr.call(this, "dragging_2", [l_layer, jr.get_field(l_origin, "behavior")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "dragReturns"), "containsKey_1", [l_layer]) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(this, "tweens"), "startPosition_8", [l_layer, jr.get_static("GDInstructionState", "RETURN_TWEEN"), jr.get_field(l_origin, "x"), jr.get_field(l_origin, "y"), l_easing, jr.call(this, "sceneTime_0", []), jr.call_static("Math", "max_2", [jr.JInt(0), l_duration]), jr.JBool(False)])
            jr.call(this, "enableBehavior_3", [l_layer, jr.get_field(l_origin, "behavior"), jr.JBool(False)])
            jr.call(jr.get_field(this, "dragReturns"), "put_2", [l_layer, l_origin])
            jr.call(jr.get_field(this, "dragOrigins"), "remove_1", [l_layer])
        jr.JNull
    })
}

fn c1_m145__finishdragreturns(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "dragReturns"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_layers = jr.call(jr.call(jr.get_field(this, "dragReturns"), "keySet_0", []), "iterator_0", [])
            jr.while_simple(fn() { jr.call(l_layers, "hasNext_0", []) }, fn() {
            let l_layer = jr.call(l_layers, "next_0", [])
            let l_origin = jr.call(jr.get_field(this, "dragReturns"), "get_1", [l_layer])
            case jr.truth(case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_layer, "gdObject"), jr.get_field(l_origin, "anyType")) }) {
                True -> {
                jr.call(l_layers, "remove_0", [])
                Nil
            }
                False -> case jr.truth(jr.call(jr.get_field(this, "tweens"), "finished_2", [l_layer, jr.get_static("GDInstructionState", "RETURN_TWEEN")])) {
                True -> {
                jr.call(this, "enableBehavior_3", [l_layer, jr.get_field(l_origin, "behavior"), jr.JBool(True)])
                jr.call(jr.get_field(this, "cancelledDrags"), "add_1", [l_layer])
                jr.call(l_layers, "remove_0", [])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        })
        jr.JNull
    })
}

fn c1_m146__dragging(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.call(jr.get_field(this, "drags"), "values_0", []), fn(l_drag) { {
            case jr.truth(case jr.truth(jr.eq(jr.get_field(l_drag, "layer"), l_layer)) { True -> jr.call(l_behavior, "equals_1", [jr.get_field(l_drag, "behavior")]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m147__dropped(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.call(jr.get_field(this, "dropped"), "contains_1", [l_layer])
}

fn c1_m148__begindrag(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_candidates, l_behavior, l_origin_x, l_origin_y] = jargs
    let l_id = jr.as_i(l_id)
    let l_origin_x = jr.as_d(l_origin_x)
    let l_origin_y = jr.as_d(l_origin_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "pressedPoints"), "containsKey_1", [l_id]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_point = jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_id])
            let l_selected = jr.as_i(jr.call(this, "pickAt_3", [l_candidates, jr.add(jr.call(l_point, "getX_0", []), jr.to_i(jr.call_static("Math", "round_1", [l_origin_x]))), jr.add(jr.call(l_point, "getY_0", []), jr.to_i(jr.call_static("Math", "round_1", [l_origin_y])))]))
            case jr.truth(jr.lt(l_selected, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_layer = jr.call(l_candidates, "get_1", [l_selected])
            case jr.truth(case jr.truth(jr.not(jr.call(this, "enabled_2", [l_layer, l_behavior]))) { True -> jr.JBool(True) False -> jr.not(jr.call(l_layer, "isVisible_0", [])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "drags"), "containsKey_1", [l_id])) { True -> jr.gt(jr.call(jr.get_field(jr.call(jr.get_field(this, "drags"), "get_1", [l_id]), "layer"), "getZP_0", []), jr.call(l_layer, "getZP_0", [])) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.for_each_simple(jr.call(jr.get_field(this, "drags"), "values_0", []), fn(l_active) { {
            case jr.truth(jr.eq(jr.get_field(l_active, "layer"), l_layer)) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.call(jr.get_field(this, "dragOrigins"), "put_2", [l_layer, jr.new("GDInstructionState$DragOrigin", [l_layer, l_behavior])])
            jr.call(jr.get_field(this, "drags"), "put_2", [l_id, jr.new("GDInstructionState$Drag", [l_layer, l_behavior, jr.call(this, "groupCoordinate_3", [l_layer, jr.call(l_point, "getX_0", []), jr.JBool(True)]), jr.call(this, "groupCoordinate_3", [l_layer, jr.call(l_point, "getY_0", []), jr.JBool(False)])])])
        jr.JNull
    })
}

fn c1_m149__starttouch(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_point] = jargs
    let l_id = jr.as_i(l_id)
        jr.call(jr.get_field(this, "relativePointer"), "pressed_2", [l_id, l_point])
        jr.call(jr.get_field(this, "drags"), "remove_1", [l_id])
        jr.set_field(this, "pressedButton", jr.as_i(jr.call(jr.call_static("GDPointer", "getInstance_0", []), "latestButton_0", [])))
        case jr.truth(jr.eq(jr.get_field(this, "pressedButton"), jr.JInt(1))) {
            True -> {
            jr.call(this, "controlInput_4", [l_id, l_point, jr.JBool(True), jr.JBool(False)])
            Nil
        }
            False -> Nil
        }
        jr.incr(fn() { jr.get_field(this, "pressNumber") }, fn(jv) { jr.set_field(this, "pressNumber", jv) }, 1, True)
        jr.set_field(this, "touchStarted", jr.JBool(True))
        case jr.truth(jr.eq(jr.get_field(this, "pressedButton"), jr.JInt(1))) {
            True -> {
            jr.call(jr.get_field(this, "swipe"), "begin_3", [l_id, l_point, jr.get_field(this, "sceneMillis")])
            jr.call(jr.get_field(this, "objectSwipe"), "begin_3", [l_id, l_point, jr.get_field(this, "sceneMillis")])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "touchStarts"), "add_1", [l_id])
        jr.call(jr.get_field(this, "pressedPoints"), "put_2", [l_id, l_point])
        jr.call(jr.get_field(this, "touchPoints"), "put_2", [l_id, l_point])
    jr.JNull
}

fn c1_m150__movetouch(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_point, l_ended] = jargs
    let l_id = jr.as_i(l_id)
        jr.call(this, "controlInput_4", [l_id, l_point, jr.JBool(False), l_ended])
        jr.call(jr.get_field(this, "swipe"), "move_5", [l_id, l_point, l_ended, jr.get_field(this, "sceneMillis"), jr.get_field(this, "frameIndex")])
        jr.call(jr.get_field(this, "objectSwipe"), "move_5", [l_id, l_point, l_ended, jr.get_field(this, "sceneMillis"), jr.get_field(this, "frameIndex")])
        case jr.truth(jr.call(jr.get_field(this, "drags"), "containsKey_1", [l_id])) {
            True -> {
            let l_drag = jr.call(jr.get_field(this, "drags"), "get_1", [l_id])
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(l_drag, "layer"), "isDestroyed_0", []))) { True -> jr.call(this, "enabled_2", [jr.get_field(l_drag, "layer"), jr.get_field(l_drag, "behavior")]) False -> jr.JBool(False) }) {
                True -> {
                let l_previous = jr.call(jr.get_field(this, "touchPoints"), "getOrDefault_2", [l_id, l_point])
                case jr.truth(case jr.truth(case jr.truth(jr.not(l_ended)) { True -> jr.JBool(True) False -> jr.ne(jr.call(l_previous, "getX_0", []), jr.call(l_point, "getX_0", [])) }) { True -> jr.JBool(True) False -> jr.ne(jr.call(l_previous, "getY_0", []), jr.call(l_point, "getY_0", [])) }) {
                    True -> {
                    jr.call(jr.get_field(l_drag, "layer"), "setPosition_3", [jr.sub(jr.call(this, "groupCoordinate_3", [jr.get_field(l_drag, "layer"), jr.call(l_point, "getX_0", []), jr.JBool(True)]), jr.get_field(l_drag, "offsetX")), jr.sub(jr.call(this, "groupCoordinate_3", [jr.get_field(l_drag, "layer"), jr.call(l_point, "getY_0", []), jr.JBool(False)]), jr.get_field(l_drag, "offsetY")), jr.call(jr.get_field(l_drag, "layer"), "getZP_0", [])])
                    jr.call(jr.get_field(l_drag, "layer"), "updateGDObject_1", [jr.JInt(0)])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(l_ended) {
                    True -> {
                    jr.call(jr.get_field(this, "dropped"), "add_1", [jr.get_field(l_drag, "layer")])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                jr.call(jr.get_field(this, "drags"), "remove_1", [l_id])
                Nil
            }
            }
            case jr.truth(l_ended) {
                True -> {
                jr.call(jr.get_field(this, "drags"), "remove_1", [l_id])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "relativePointer"), "moved_3", [l_id, l_point, l_ended])
        case jr.truth(l_ended) {
            True -> {
            jr.call(jr.get_field(this, "touchEnds"), "add_1", [l_id])
            case jr.truth(jr.call(jr.get_field(this, "pressedPoints"), "containsKey_1", [l_id])) {
                True -> {
                jr.call(jr.get_field(this, "clickStarts"), "add_1", [jr.call(jr.get_field(this, "pressedPoints"), "remove_1", [l_id])])
                jr.call(jr.get_field(this, "clickEnds"), "add_1", [l_point])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "touchPoints"), "remove_1", [l_id])
            Nil
        }
            False -> case jr.truth(jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_id])) {
            True -> {
            jr.call(jr.get_field(this, "touchPoints"), "put_2", [l_id, l_point])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m151__updatebutton(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_type, l_asset, l_idle, l_focused, l_pressed, l_ease_in, l_ease_out, l_fade_in, l_fade_out, l_thickness, l_outline, l_x, l_y] = jargs
    let l_fade_in = jr.as_j(l_fade_in)
    let l_fade_out = jr.as_j(l_fade_out)
    let l_thickness = jr.as_i(l_thickness)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.get_field(l_layer, "sceneLayerVisible"))) { True -> jr.JBool(True) False -> jr.call(l_layer, "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.get_field(l_layer, "bitmapText"), jr.get_static("GDBitmapText", "EMPTY"))) { True -> jr.gt(jr.call(jr.get_field(l_layer, "bitmapText"), "width_0", []), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(jr.get_field(l_layer, "bitmapText"), "height_0", []), jr.JInt(0)) False -> jr.JBool(False) }) { True -> case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.call(jr.get_field(l_layer, "bitmapText"), "width_0", []))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.call(jr.get_field(l_layer, "bitmapText"), "height_0", [])) }) { True -> jr.JBool(True) False -> jr.ne(jr.call(l_layer, "getWidth_0", []), jr.call(jr.get_field(l_layer, "bitmapText"), "width_0", [])) }) { True -> jr.JBool(True) False -> jr.ne(jr.call(l_layer, "getHeight_0", []), jr.call(jr.get_field(l_layer, "bitmapText"), "height_0", [])) } False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_layer, "setTextGeometry_2", [jr.call(jr.get_field(l_layer, "bitmapText"), "width_0", []), jr.call(jr.get_field(l_layer, "bitmapText"), "height_0", [])])
            Nil
        }
            False -> Nil
        }
            let l_down = jr.call(this, "pressing_1", [l_layer])
            let l_over = case jr.truth(jr.not(jr.call(this, "pressedOutside_1", [l_layer]))) { True -> jr.call(this, "hovered_3", [l_layer, l_x, l_y]) False -> jr.JBool(False) }
            let l_active = case jr.truth(l_down) { True -> jr.JBool(True) False -> l_over }
            case jr.truth(jr.ne(jr.get_field(l_layer, "bitmapText"), jr.get_static("GDBitmapText", "EMPTY"))) {
            True -> {
            let l_effect = case jr.truth(l_down) { True -> l_pressed False -> case jr.truth(l_over) { True -> l_focused False -> l_idle } }
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("ButtonObjectEffects")])) {
                True -> {
                jr.call(jr.get_field(l_layer, "bitmapText"), "buttonOutline_2", [case jr.truth(jr.call(l_effect, "isEmpty_0", [])) { True -> jr.JInt(0) False -> l_thickness }, l_outline])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("ButtonColorTintTween")])) { True -> jr.not(jr.call(l_effect, "isEmpty_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(l_layer, "bitmapText"), "setTint_1", [jr.call_static("GDRichText", "rgb_1", [l_effect])])
                Nil
            }
                False -> Nil
            }
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get_field(l_layer, "buttonEffect"), jr.get_static("GDButtonEffect", "EMPTY"))) {
            True -> {
            jr.set_field(l_layer, "buttonEffect", jr.new("GDButtonEffect", [l_type, l_asset, l_thickness, l_outline]))
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(l_layer, "buttonEffect"), "update_6", [l_layer, case jr.truth(l_down) { True -> jr.JStr("Pressed") False -> case jr.truth(l_over) { True -> jr.JStr("Focused") False -> jr.JStr("Idle") } }, case jr.truth(l_down) { True -> l_pressed False -> case jr.truth(l_over) { True -> l_focused False -> l_idle } }, jr.call(this, "sceneTime_0", []), case jr.truth(l_active) { True -> l_ease_in False -> l_ease_out }, case jr.truth(l_active) { True -> l_fade_in False -> l_fade_out }])
        jr.JNull
    })
}

fn c1_m153__spawner(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "spawners"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "spawners"), "put_2", [l_layer, jr.new("GDObjectSpawner", [])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "spawners"), "get_1", [l_layer])
}

fn c1_m155__steplinkedpaths(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_behavior, l_elapsed, l_acceleration, l_maximum, l_rotate, l_rotation_speed, l_offset] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_maximum = jr.as_d(l_maximum)
    let l_rotation_speed = jr.as_d(l_rotation_speed)
    let l_offset = jr.as_d(l_offset)
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_actor = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(jr.call(l_actor, "isDestroyed_0", [])) {
                True -> {
                jr.call(jr.get_field(this, "linkMotion"), "remove_1", [l_actor])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(jr.get_field(this, "linkMotion"), "containsKey_1", [l_actor])) { True -> jr.call(this, "enabled_2", [l_actor, l_behavior]) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.call(jr.get_field(this, "linkMotion"), "get_1", [l_actor]), "step_7", [l_actor, jr.call(this, "layerDelta_2", [jr.get_field(jr.get_field(l_actor, "gdObject"), "gdLayerName"), l_elapsed]), l_acceleration, l_maximum, l_rotate, l_rotation_speed, l_offset])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m156__stepturrets(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_name, l_elapsed] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(case jr.truth(jr.not(jr.call(l_layer, "isDestroyed_0", []))) { True -> jr.call(this, "enabled_2", [l_layer, l_name]) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.call(jr.get_field(l_layer, "gdObject"), "turret_1", [l_name]), "step_2", [l_layer, jr.call(this, "layerDelta_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName"), l_elapsed])])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m157__updateabilities(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            jr.call(jr.get_field(l_layer, "abilities"), "begin_1", [jr.call(this, "sceneTime_0", [])])
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.not(jr.get_field(l_layer, "sceneLayerVisible")) }) { True -> jr.JBool(True) False -> jr.not(jr.call(l_layer, "isVisible_0", [])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(l_layer, "abilities"), "keys_0", [])) {
            True -> {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(l_layer, "abilities"), "count_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_key = jr.call(jr.get_field(l_layer, "abilities"), "key_1", [jr.get(l_index)])
                case jr.truth(jr.not(jr.call(l_key, "isEmpty_0", []))) {
                    True -> {
                    jr.call(jr.get_field(l_layer, "abilities"), "input_3", [jr.get(l_index), jr.call(this, "held_1", [l_key]), jr.call(this, "justPressed_1", [l_key])])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(this, "clickStarts"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_down = jr.call(jr.get_field(this, "clickStarts"), "get_1", [jr.get(l_index)])
            let l_up = jr.call(jr.get_field(this, "clickEnds"), "get_1", [jr.get(l_index)])
            jr.call(jr.get_field(l_layer, "abilities"), "click_4", [jr.sub(jr.call(l_down, "getX_0", []), jr.call(l_layer, "getXP_0", [])), jr.sub(jr.call(l_down, "getY_0", []), jr.call(l_layer, "getYP_0", [])), jr.sub(jr.call(l_up, "getX_0", []), jr.call(l_layer, "getXP_0", [])), jr.sub(jr.call(l_up, "getY_0", []), jr.call(l_layer, "getYP_0", []))])
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m158__updatescroll(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.get_field(l_layer, "sceneLayerVisible"))) { True -> jr.JBool(True) False -> jr.call(l_layer, "isDestroyed_0", []) }) {
            True -> {
            jr.call(jr.get_field(l_layer, "scrollView"), "end_0", [])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_x = jr.as_i(jr.call(l_layer, "getXP_0", []))
            let l_y = jr.as_i(jr.call(l_layer, "getYP_0", []))
            jr.for_each_simple(jr.call(jr.get_field(this, "pressedPoints"), "keySet_0", []), fn(l_id) { {
            let l_start = jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_id])
            case jr.truth(jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_id])) {
                True -> {
                jr.call(jr.get_field(l_layer, "scrollView"), "drag_5", [l_id, jr.sub(jr.call(l_start, "getX_0", []), l_x), jr.sub(jr.call(l_start, "getY_0", []), l_y), jr.sub(jr.call(jr.call(jr.get_field(this, "touchPoints"), "get_1", [l_id]), "getY_0", []), l_y), jr.JBool(False)])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "clickStarts"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_start = jr.call(jr.get_field(this, "clickStarts"), "get_1", [jr.get(l_i)])
            jr.call(jr.get_field(l_layer, "scrollView"), "drag_5", [jr.JInt(0), jr.sub(jr.call(l_start, "getX_0", []), l_x), jr.sub(jr.call(l_start, "getY_0", []), l_y), jr.sub(jr.call(jr.call(jr.get_field(this, "clickEnds"), "get_1", [jr.get(l_i)]), "getY_0", []), l_y), jr.JBool(True)])
            Nil
        })
            Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "pressedPoints"), "isEmpty_0", [])) {
            True -> {
            jr.call(jr.get_field(l_layer, "scrollView"), "end_0", [])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m159__pinching(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.eq(jr.call(jr.get_field(this, "touchPoints"), "size_0", []), jr.JInt(2))
}

fn c1_m160__pinchcenter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_horizontal, l_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "pinching_0", []))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_sum = jr.cell(jr.as_d(jr.JDouble(0.0)))
            jr.for_each_simple(jr.call(jr.get_field(this, "touchPoints"), "values_0", []), fn(l_point) { {
            jr.compound(fn() { jr.get(l_sum) }, fn(jv) { jr.add(jv, case jr.truth(l_horizontal) { True -> jr.call(l_point, "getX_0", []) False -> jr.call(l_point, "getY_0", []) }) }, fn(jv) { jr.set(l_sum, jv) })
            Nil
        } })
            jr.ret(jr.as_d(jr.add(jr.div(jr.get(l_sum), jr.JDouble(2.0)), jr.to_d(case jr.truth(l_horizontal) { True -> jr.call(this, "cameraLeft_1", [l_layer]) False -> jr.call(this, "cameraTop_1", [l_layer]) }))))
        jr.JNull
    })
}

fn c1_m161__startedtouches(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "touchStarts"), "size_0", []))
}

fn c1_m162__haspointer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    let l_id = jr.as_i(l_id)
    jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_id])
}

fn c1_m163__startedid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.lt(l_index, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(l_index, jr.call(jr.get_field(this, "touchStarts"), "size_0", [])) }) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.to_i(jr.call(jr.get_field(this, "touchStarts"), "get_1", [l_index]))))
        jr.JNull
    })
}

fn c1_m164__hastouchended(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.not(jr.call(jr.get_field(this, "touchEnds"), "isEmpty_0", []))
}

fn c1_m165__ended(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    let l_id = jr.as_i(l_id)
    jr.call(jr.get_field(this, "touchEnds"), "contains_1", [l_id])
}

fn c1_m166__touchcoordinate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_horizontal] = jargs
    let l_id = jr.as_i(l_id)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_id]))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            let l_point = jr.call(jr.get_field(this, "touchPoints"), "get_1", [l_id])
            jr.ret(jr.as_i(case jr.truth(l_horizontal) { True -> jr.call(l_point, "getX_0", []) False -> jr.call(l_point, "getY_0", []) }))
        jr.JNull
    })
}

fn c1_m171__draggingcontrol(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.call(jr.get_field(this, "controlPointers"), "containsValue_1", [l_layer])
}

fn c1_m172__hasviewcontrol(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.call(jr.get_field(this, "viewControls"), "contains_1", [l_layer])
}

fn c1_m173__addviewcontrol(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "viewControls"), "contains_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "viewControls"), "add_1", [l_layer])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m174__controlinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_point, l_press, l_ended] = jargs
    let l_id = jr.as_i(l_id)
        case jr.truth(l_press) {
            True -> {
            jr.call(jr.get_field(this, "controlPointers"), "remove_1", [l_id])
            jr.for_each("", jr.get_field(this, "viewControls"), fn(l_control) { {
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_control, "isVisible_0", [])) { True -> jr.not(jr.call(l_control, "isDestroyed_0", [])) False -> jr.JBool(False) }) { True -> jr.call(this, "layerVisible_1", [jr.get_field(jr.get_field(l_control, "gdObject"), "gdLayerName")]) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(l_control, "viewControl"), "contains_2", [jr.sub(jr.call(l_point, "getX_0", []), jr.call(l_control, "getXP_0", [])), jr.sub(jr.call(l_point, "getY_0", []), jr.call(l_control, "getYP_0", []))]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(this, "controlPointers"), "put_2", [l_id, l_control])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "controlPointers"), "containsKey_1", [l_id])) {
            True -> {
            let l_control = jr.call(jr.get_field(this, "controlPointers"), "get_1", [l_id])
            jr.call(jr.get_field(l_control, "viewControl"), "input_2", [jr.sub(jr.call(l_point, "getX_0", []), jr.call(l_control, "getXP_0", [])), l_press])
            jr.call(jr.get_field(this, "sliderValues"), "put_2", [l_control, jr.call(jr.get_field(l_control, "viewControl"), "value_0", [])])
            case jr.truth(l_ended) {
                True -> {
                jr.call(jr.get_field(this, "controlPointers"), "remove_1", [l_id])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m181__addstrokesurface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_width, l_height, l_background, l_color] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_background = jr.as_i(l_background)
    let l_color = jr.as_i(l_color)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_width, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_layer, "strokeSurface", jr.new("GDStrokeSurface", [l_width, l_height]))
            jr.call(jr.get_field(l_layer, "strokeSurface"), "setColor_1", [l_color])
            jr.set_field(this, "strokeBackground", jr.as_i(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), l_background)))
            case jr.truth(jr.not(jr.call(jr.get_field(this, "strokeLayers"), "contains_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "strokeLayers"), "add_1", [l_layer])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m182__renderstroke(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_target] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(jr.call(jr.get_field(l_source, "strokeSurface"), "width_0", []), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.eq(l_source, l_target) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_copy = jr.call(jr.get_field(l_source, "strokeSurface"), "snapshot_0", [])
            jr.set_field(l_target, "strokeSurface", l_copy)
            jr.call(jr.get_field(l_target, "gdObject"), "setX_1", [jr.add(jr.call(l_source, "getXP_0", []), jr.call(jr.get_field(l_source, "strokeSurface"), "left_0", []))])
            jr.call(jr.get_field(l_target, "gdObject"), "setY_1", [jr.add(jr.call(l_source, "getYP_0", []), jr.call(jr.get_field(l_source, "strokeSurface"), "top_0", []))])
            jr.call(jr.get_field(l_target, "gdObject"), "updateSize_2", [jr.call(l_copy, "width_0", []), jr.call(l_copy, "height_0", [])])
            jr.call(l_target, "updateSize_0", [])
            jr.call(l_target, "updatePosition_0", [])
            jr.call(jr.get_field(this, "strokeLayers"), "remove_1", [l_target])
            jr.call(jr.get_field(this, "strokeLayers"), "add_1", [l_target])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m183__forgetstroke(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.ne(jr.get_field(l_layer, "strokeSurface"), jr.get_static("GDStrokeSurface", "EMPTY"))) {
            True -> {
            jr.call(jr.get_field(this, "strokeLayers"), "remove_1", [l_layer])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m184__strokepixel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_color = jr.cell(jr.as_i(jr.get_field(this, "strokeBackground")))
        let l_depth = jr.cell(jr.as_i(jr.get_static("Integer", "MIN_VALUE")))
        {
            let l_i = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "strokeLayers"), "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
            let l_layer = jr.call(jr.get_field(this, "strokeLayers"), "get_1", [jr.get(l_i)])
            case jr.truth(case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(l_layer, "strokeSurface"), jr.get_static("GDStrokeSurface", "EMPTY")) }) {
                True -> {
                jr.call(jr.get_field(this, "strokeLayers"), "remove_1", [jr.get(l_i)])
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(l_layer, "isVisible_0", []))) { True -> jr.JBool(True) False -> jr.not(jr.call(this, "layerVisible_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")])) }) { True -> jr.JBool(True) False -> jr.le(jr.call(l_layer, "getZP_0", []), jr.get(l_depth)) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_sample = jr.as_i(jr.call(jr.get_field(l_layer, "strokeSurface"), "pixel_2", [jr.sub(l_x, jr.call(l_layer, "getXP_0", [])), jr.sub(l_y, jr.call(l_layer, "getYP_0", []))]))
            case jr.truth(jr.ne(jr.ushr(l_sample, jr.JInt(24)), jr.JInt(0))) {
                True -> {
                jr.set(l_color, jr.as_i(l_sample))
                jr.set(l_depth, jr.as_i(jr.call(l_layer, "getZP_0", [])))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.as_i(jr.get(l_color))
}

fn c1_m186__channel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_function, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "strokeLayers"), "isEmpty_0", []))) {
            True -> {
            let l_component = jr.as_i(case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("Alpha")])) { True -> jr.JInt(24) False -> case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("Red")])) { True -> jr.JInt(16) False -> case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("Green")])) { True -> jr.JInt(8) False -> jr.JInt(0) } } })
            jr.ret(jr.as_i(jr.band(jr.ushr(jr.call(this, "strokePixel_2", [l_x, l_y]), l_component), jr.JInt(255))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(this, "displayImageUnavailable")) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "sampled"))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "sampledX"), l_x) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "sampledY"), l_y) }) {
            True -> {
            let l_frame = jr.cell(jr.JNull)
            jr.try_catch(fn() {
                let l_device = jr.call(jr.call(jr.call_static("Class", "forName_1", [jr.JStr("org.microemu.device.DeviceFactory")]), "getMethod_1", [jr.JStr("getDevice")]), "invoke_1", [jr.JNull])
                let l_display = jr.call(jr.call(jr.call(l_device, "getClass_0", []), "getMethod_1", [jr.JStr("getDeviceDisplay")]), "invoke_1", [l_device])
                jr.set(l_frame, jr.call(jr.call(jr.call(l_display, "getClass_0", []), "getMethod_1", [jr.JStr("getDisplayImage")]), "invoke_1", [l_display]))
                Nil
            }, [#(["ClassNotFoundException"], fn(l_unavailable) { {
                jr.set_field(this, "displayImageUnavailable", jr.JBool(True))
                jr.ret(jr.as_i(jr.JInt(0)))
                Nil
            } }), #(["NoSuchMethodException"], fn(l_unavailable) { {
                jr.set_field(this, "displayImageUnavailable", jr.JBool(True))
                jr.ret(jr.as_i(jr.JInt(0)))
                Nil
            } })], fn() { Nil })
            let l_image = jr.call(jr.call(jr.call(jr.get(l_frame), "getClass_0", []), "getField_1", [jr.JStr("image")]), "get_1", [jr.get(l_frame)])
            let l_data = jr.call(jr.call(jr.call(l_image, "getClass_0", []), "getMethod_1", [jr.JStr("getImageData")]), "invoke_1", [l_image])
            let l_type = jr.call(l_data, "getClass_0", [])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_x, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_y, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_x, jr.call(jr.call(l_type, "getField_1", [jr.JStr("width")]), "getInt_1", [l_data])) }) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.call(jr.call(l_type, "getField_1", [jr.JStr("height")]), "getInt_1", [l_data])) }) {
                True -> {
                jr.ret(jr.as_i(jr.JInt(0)))
                Nil
            }
                False -> Nil
            }
            let l_pixel = jr.as_i(jr.call(jr.call(l_type, "getMethod_3", [jr.JStr("getPixel"), jr.get_static("Integer", "TYPE"), jr.get_static("Integer", "TYPE")]), "invoke_3", [l_data, l_x, l_y]))
            let l_palette = jr.call(jr.call(l_type, "getField_1", [jr.JStr("palette")]), "get_1", [l_data])
            let l_rgb = jr.call(jr.call(jr.call(l_palette, "getClass_0", []), "getMethod_2", [jr.JStr("getRGB"), jr.get_static("Integer", "TYPE")]), "invoke_2", [l_palette, l_pixel])
            let l_alpha = jr.as_i(jr.call(jr.call(l_type, "getMethod_3", [jr.JStr("getAlpha"), jr.get_static("Integer", "TYPE"), jr.get_static("Integer", "TYPE")]), "invoke_3", [l_data, l_x, l_y]))
            jr.set_field(this, "sampledColor", jr.as_i(jr.bor(jr.bor(jr.bor(jr.shl(l_alpha, jr.JInt(24)), jr.shl(jr.call(jr.call(jr.call(l_rgb, "getClass_0", []), "getField_1", [jr.JStr("red")]), "getInt_1", [l_rgb]), jr.JInt(16))), jr.shl(jr.call(jr.call(jr.call(l_rgb, "getClass_0", []), "getField_1", [jr.JStr("green")]), "getInt_1", [l_rgb]), jr.JInt(8))), jr.call(jr.call(jr.call(l_rgb, "getClass_0", []), "getField_1", [jr.JStr("blue")]), "getInt_1", [l_rgb]))))
            jr.set_field(this, "sampledX", jr.as_i(l_x))
            jr.set_field(this, "sampledY", jr.as_i(l_y))
            jr.set_field(this, "sampled", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            let l_shift = jr.as_i(case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("Alpha")])) { True -> jr.JInt(24) False -> case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("Red")])) { True -> jr.JInt(16) False -> case jr.truth(jr.call(l_function, "endsWith_1", [jr.JStr("Green")])) { True -> jr.JInt(8) False -> jr.JInt(0) } } })
            jr.ret(jr.as_i(jr.band(jr.ushr(jr.get_field(this, "sampledColor"), l_shift), jr.JInt(255))))
        jr.JNull
    })
}

fn c1_m189__addfieldpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_width, l_height, l_minimum_length] = jargs
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
    let l_minimum_length = jr.as_d(l_minimum_length)
        jr.call(jr.get_field(this, "fieldPaths"), "put_2", [l_layer, jr.new("GDFieldPath", [l_width, l_height, l_minimum_length])])
    jr.JNull
}

fn c1_m194__noise2d(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_generator, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        let l_frequency = jr.cell(jr.as_d(jr.call(jr.get_field(this, "noiseFrequencies"), "getOrDefault_2", [l_generator, jr.JDouble(1.0)])))
        let l_persistence = jr.as_d(jr.call(jr.get_field(this, "noisePersistence"), "getOrDefault_2", [l_generator, jr.JDouble(0.5)]))
        let l_lacunarity = jr.as_d(jr.call(jr.get_field(this, "noiseLacunarity"), "getOrDefault_2", [l_generator, jr.JDouble(2.0)]))
        let l_octaves = jr.as_i(jr.call(jr.get_field(this, "noiseOctaves"), "getOrDefault_2", [l_generator, jr.JInt(1)]))
        let l_amplitude = jr.cell(jr.as_d(jr.JDouble(1.0)))
        let l_weights = jr.cell(jr.as_d(jr.JDouble(0.0)))
        let l_total = jr.cell(jr.as_d(jr.JDouble(0.0)))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_octaves) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.compound(fn() { jr.get(l_total) }, fn(jv) { jr.add(jv, jr.mul(jr.get(l_amplitude), jr.call(jr.get_field(this, "noise"), "value_2", [jr.mul(l_x, jr.get(l_frequency)), jr.mul(l_y, jr.get(l_frequency))]))) }, fn(jv) { jr.set(l_total, jv) })
            jr.compound(fn() { jr.get(l_weights) }, fn(jv) { jr.add(jv, jr.call_static("Math", "abs_1", [jr.get(l_amplitude)])) }, fn(jv) { jr.set(l_weights, jv) })
            jr.compound(fn() { jr.get(l_amplitude) }, fn(jv) { jr.mul(jv, l_persistence) }, fn(jv) { jr.set(l_amplitude, jv) })
            jr.compound(fn() { jr.get(l_frequency) }, fn(jv) { jr.mul(jv, l_lacunarity) }, fn(jv) { jr.set(l_frequency, jv) })
            Nil
        })
            Nil
        }
    jr.as_d(case jr.truth(jr.eq(jr.get(l_weights), jr.JDouble(0.0))) { True -> jr.JInt(0) False -> jr.div(jr.get(l_total), jr.get(l_weights)) })
}

fn c1_m204__setviewray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_z, l_dx, l_dy, l_dz] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_z = jr.as_d(l_z)
    let l_dx = jr.as_d(l_dx)
    let l_dy = jr.as_d(l_dy)
    let l_dz = jr.as_d(l_dz)
        let l_length = jr.as_d(jr.call_static("Math", "sqrt_1", [jr.add(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)), jr.mul(l_dz, l_dz))]))
        case jr.truth(case jr.truth(jr.not(jr.gt(l_length, jr.JDouble(0.0)))) { True -> jr.JBool(True) False -> jr.not(jr.call_static("Double", "isFinite_1", [l_length])) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Invalid view direction")]))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "rayX", jr.as_d(l_x))
        jr.set_field(this, "rayY", jr.as_d(l_y))
        jr.set_field(this, "rayZ", jr.as_d(l_z))
        jr.set_field(this, "rayDX", jr.as_d(jr.div(l_dx, l_length)))
        jr.set_field(this, "rayDY", jr.as_d(jr.div(l_dy, l_length)))
        jr.set_field(this, "rayDZ", jr.as_d(jr.div(l_dz, l_length)))
        jr.set_field(this, "hasViewRay", jr.JBool(True))
    jr.JNull
}

fn c1_m218__listenfororientation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_enabled] = jargs
        jr.set_field(this, "orientationListening", l_enabled)
        case jr.truth(jr.not(l_enabled)) {
            True -> {
            jr.set_field(this, "orientationAvailable", jr.JBool(False))
            jr.set_field(this, "orientationFromDevice", jr.JBool(False))
            jr.set_field(this, "alpha", jr.as_d(jr.JDouble(0.0)))
            jr.set_field(this, "beta", jr.as_d(jr.JDouble(0.0)))
            jr.set_field(this, "gamma", jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m219__orientationactive(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.get_field(this, "orientationListening")) { True -> jr.get_field(this, "orientationAvailable") False -> jr.JBool(False) }
}

fn c1_m220__orientationsample(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_heading, l_pitch, l_roll] = jargs
    let l_heading = jr.as_d(l_heading)
    let l_pitch = jr.as_d(l_pitch)
    let l_roll = jr.as_d(l_roll)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "orientationListening"))) { True -> jr.JBool(True) False -> jr.not(jr.call_static("Double", "isFinite_1", [l_heading])) }) { True -> jr.JBool(True) False -> jr.not(jr.call_static("Double", "isFinite_1", [l_pitch])) }) { True -> jr.JBool(True) False -> jr.not(jr.call_static("Double", "isFinite_1", [l_roll])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "orientationFromDevice", jr.JBool(True))
            jr.set_field(this, "alpha", jr.as_d(jr.rem(jr.add(jr.rem(l_heading, jr.JDouble(360.0)), jr.JDouble(360.0)), jr.JDouble(360.0))))
            jr.set_field(this, "beta", jr.as_d(l_pitch))
            jr.set_field(this, "gamma", jr.as_d(l_roll))
            jr.set_field(this, "orientationAvailable", jr.JBool(True))
        jr.JNull
    })
}

fn c1_m221__keyboardorientation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_elapsed] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "orientationListening"))) { True -> jr.JBool(True) False -> jr.get_field(this, "orientationFromDevice") }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_spin = jr.as_i(jr.sub(case jr.truth(jr.call(this, "held_1", [jr.JStr("E")])) { True -> jr.JInt(1) False -> jr.JInt(0) }, case jr.truth(jr.call(this, "held_1", [jr.JStr("Q")])) { True -> jr.JInt(1) False -> jr.JInt(0) }))
            let l_roll = jr.as_i(jr.sub(case jr.truth(jr.call(this, "held_1", [jr.JStr("Right")])) { True -> jr.JInt(1) False -> jr.JInt(0) }, case jr.truth(jr.call(this, "held_1", [jr.JStr("Left")])) { True -> jr.JInt(1) False -> jr.JInt(0) }))
            let l_pitch = jr.as_i(jr.sub(case jr.truth(jr.call(this, "held_1", [jr.JStr("Down")])) { True -> jr.JInt(1) False -> jr.JInt(0) }, case jr.truth(jr.call(this, "held_1", [jr.JStr("Up")])) { True -> jr.JInt(1) False -> jr.JInt(0) }))
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_spin, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(l_roll, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ne(l_pitch, jr.JInt(0)) }) {
            True -> {
            jr.set_field(this, "orientationAvailable", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "alpha", jr.as_d(jr.rem(jr.add(jr.add(jr.get_field(this, "alpha"), jr.JDouble(360.0)), jr.mul(jr.mul(l_spin, jr.call_static("Math", "min_2", [jr.JLong(100), l_elapsed])), jr.JDouble(0.12))), jr.JInt(360))))
            jr.set_field(this, "beta", jr.as_d(jr.to_d(jr.mul(jr.JInt(20), l_pitch))))
            jr.set_field(this, "gamma", jr.as_d(jr.to_d(jr.mul(jr.JInt(20), l_roll))))
        jr.JNull
    })
}

fn c1_m222__orientationalpha(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "alpha"))
}

fn c1_m223__orientationbeta(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "beta"))
}

fn c1_m224__orientationgamma(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "gamma"))
}

fn c1_m231__objecttimer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "objectTimers"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) {
            True -> {
            jr.call(jr.get_field(this, "objectTimers"), "put_2", [jr.get_field(l_layer, "gdObject"), jr.new("HashMap", [])])
            Nil
        }
            False -> Nil
        }
        let l_clocks = jr.call(jr.get_field(this, "objectTimers"), "get_1", [jr.get_field(l_layer, "gdObject")])
        case jr.truth(jr.not(jr.call(l_clocks, "containsKey_1", [l_name]))) {
            True -> {
            jr.call(l_clocks, "put_2", [l_name, jr.new("GDInstructionState$ObjectTimer", [jr.get_field(this, "sceneMillis")])])
            Nil
        }
            False -> Nil
        }
    jr.call(l_clocks, "get_1", [l_name])
}

fn c1_m232__resetobjecttimer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
        let l_clock = jr.call(this, "objectTimer_2", [l_layer, l_name])
        jr.set_field(l_clock, "start", jr.get_field(this, "sceneMillis"))
        case jr.truth(jr.ge(jr.get_field(l_clock, "pausedAt"), jr.JInt(0))) {
            True -> {
            jr.set_field(l_clock, "pausedAt", jr.get_field(l_clock, "start"))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m233__pauseobjecttimer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_paused] = jargs
        let l_clock = jr.call(this, "objectTimer_2", [l_layer, l_name])
        case jr.truth(case jr.truth(l_paused) { True -> jr.lt(jr.get_field(l_clock, "pausedAt"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_clock, "pausedAt", jr.get_field(this, "sceneMillis"))
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.not(l_paused)) { True -> jr.ge(jr.get_field(l_clock, "pausedAt"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.compound(fn() { jr.get_field(l_clock, "start") }, fn(jv) { jr.add(jv, jr.sub(jr.get_field(this, "sceneMillis"), jr.get_field(l_clock, "pausedAt"))) }, fn(jv) { jr.set_field(l_clock, "start", jv) })
            jr.set_field(l_clock, "pausedAt", jr.JInt(-1))
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m234__hasobjecttimer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
    case jr.truth(jr.call(jr.get_field(this, "objectTimers"), "containsKey_1", [jr.get_field(l_layer, "gdObject")])) { True -> jr.call(jr.call(jr.get_field(this, "objectTimers"), "get_1", [jr.get_field(l_layer, "gdObject")]), "containsKey_1", [l_name]) False -> jr.JBool(False) }
}

fn c1_m235__objecttimerpaused(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
    case jr.truth(jr.call(this, "hasObjectTimer_2", [l_layer, l_name])) { True -> jr.ge(jr.get_field(jr.call(jr.call(jr.get_field(this, "objectTimers"), "get_1", [jr.get_field(l_layer, "gdObject")]), "get_1", [l_name]), "pausedAt"), jr.JInt(0)) False -> jr.JBool(False) }
}

fn c1_m236__objecttimerreached(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_seconds] = jargs
    let l_seconds = jr.as_d(l_seconds)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "hasObjectTimer_2", [l_layer, l_name]))) {
            True -> {
            jr.call(this, "resetObjectTimer_2", [l_layer, l_name])
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.ge(jr.call(this, "objectSeconds_2", [l_layer, l_name]), l_seconds))
        jr.JNull
    })
}

fn c1_m237__readobjecttimer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
    jr.as_d(case jr.truth(jr.call(this, "hasObjectTimer_2", [l_layer, l_name])) { True -> jr.call(this, "objectSeconds_2", [l_layer, l_name]) False -> jr.JInt(0) })
}

fn c1_m238__removeobjecttimer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
        case jr.truth(jr.call(jr.get_field(this, "objectTimers"), "containsKey_1", [jr.get_field(l_layer, "gdObject")])) {
            True -> {
            jr.call(jr.call(jr.get_field(this, "objectTimers"), "get_1", [jr.get_field(l_layer, "gdObject")]), "remove_1", [l_name])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m239__objectseconds(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
    jr.as_d(jr.mul(jr.call(jr.call(this, "objectTimer_2", [l_layer, l_name]), "elapsed_1", [jr.get_field(this, "sceneMillis")]), jr.JDouble(0.001)))
}

fn c1_m241__scenetime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.get_field(this, "sceneMillis"))
}

fn c1_m247__cursormoving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        case jr.truth(jr.ne(jr.get_field(this, "cursorSampleFrame"), jr.get_field(this, "frameIndex"))) {
            True -> {
            jr.set_field(this, "cursorSampleFrame", jr.as_j(jr.get_field(this, "frameIndex")))
            jr.set_field(this, "movedCursor", case jr.truth(jr.ne(jr.get_field(this, "cursorX"), l_x)) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "cursorY"), l_y) })
            jr.set_field(this, "cursorX", jr.as_i(l_x))
            jr.set_field(this, "cursorY", jr.as_i(l_y))
            case jr.truth(jr.get_field(this, "movedCursor")) {
                True -> {
                jr.set_field(this, "lastCursorMotion", jr.as_j(jr.get_field(this, "sceneMillis")))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.get_field(this, "movedCursor")
}

fn c1_m248__cursorstill(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_seconds] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_seconds = jr.as_d(l_seconds)
    case jr.truth(jr.not(jr.call(this, "cursorMoving_2", [l_x, l_y]))) { True -> jr.ge(jr.to_d(jr.sub(jr.get_field(this, "sceneMillis"), jr.get_field(this, "lastCursorMotion"))), jr.mul(l_seconds, jr.JDouble(1000.0))) False -> jr.JBool(False) }
}

fn c1_m251__afterseconds(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_seconds, l_action] = jargs
    let l_seconds = jr.as_d(l_seconds)
        jr.call(jr.get_field(this, "deferred"), "add_1", [jr.new("GDInstructionState$DeferredCall", [jr.add(jr.get_field(this, "sceneMillis"), jr.call_static("Math", "max_2", [jr.JLong(0), jr.call_static("Math", "round_1", [jr.mul(l_seconds, jr.JDouble(1000.0))])])), l_action])])
    jr.JNull
}

fn c1_m252__afterseconds(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_seconds, l_action] = jargs
    let l_seconds = jr.as_d(l_seconds)
        jr.call(this, "afterSeconds_2", [l_seconds, jr.new_with("GDInstructionState$1", this, [#("jc_action", l_action)], [])])
    jr.JNull
}

fn c1_m253__resumeduecalls(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_ready = jr.cell(jr.JNull)
            {
            case jr.truth(jr.call(jr.get_field(this, "deferred"), "isEmpty_0", [])) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            jr.set(l_ready, jr.new("ArrayList", []))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "deferred"), "size_0", [])) }, fn() { Nil }, fn() {
                case jr.truth(jr.le(jr.get_field(jr.call(jr.get_field(this, "deferred"), "get_1", [jr.get(l_i)]), "due"), jr.get_field(this, "sceneMillis"))) {
                    True -> {
                    jr.call(jr.get(l_ready), "add_1", [jr.call(jr.get_field(this, "deferred"), "remove_1", [jr.get(l_i)])])
                    Nil
                }
                    False -> {
                    jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True)
                    Nil
                }
                }
                Nil
            })
                Nil
            }
            Nil
        }
            jr.for_each_simple(jr.get(l_ready), fn(l_call) { {
            jr.call(jr.get_field(l_call, "action"), "run_0", [])
            Nil
        } })
        jr.JNull
    })
}

fn c1_m256__removetimer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_timer] = jargs
        jr.call(jr.get_field(this, "timerStarts"), "remove_1", [l_timer])
        jr.call(jr.get_field(this, "pausedTimers"), "remove_1", [l_timer])
    jr.JNull
}

fn c1_m257__timerpaused(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_timer] = jargs
    jr.call(jr.get_field(this, "pausedTimers"), "containsKey_1", [l_timer])
}

fn c1_m258__pausetimer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_timer, l_paused] = jargs
        case jr.truth(l_paused) {
            True -> {
            jr.call(jr.get_field(this, "pausedTimers"), "putIfAbsent_2", [l_timer, jr.get_field(this, "sceneMillis")])
            Nil
        }
            False -> case jr.truth(jr.call(jr.get_field(this, "pausedTimers"), "containsKey_1", [l_timer])) {
            True -> {
            let l_duration = jr.as_j(jr.sub(jr.get_field(this, "sceneMillis"), jr.call(jr.get_field(this, "pausedTimers"), "remove_1", [l_timer])))
            jr.call(jr.get_field(this, "timerStarts"), "put_2", [l_timer, jr.add(jr.call(jr.get_field(this, "timerStarts"), "getOrDefault_2", [l_timer, jr.JLong(0)]), l_duration)])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m259__resettimer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_timer] = jargs
        jr.call(jr.get_field(this, "pausedTimers"), "remove_1", [l_timer])
        jr.call(jr.get_field(this, "timerStarts"), "put_2", [l_timer, jr.get_field(this, "sceneMillis")])
    jr.JNull
}

fn c1_m260__repeatevery(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_timer, l_interval] = jargs
    let l_interval = jr.as_d(l_interval)
    jr.method(fn() {
            jr.call(jr.get_field(this, "timerStarts"), "putIfAbsent_2", [l_timer, jr.get_field(this, "sceneMillis")])
            case jr.truth(jr.lt(jr.call(this, "timerSeconds_1", [l_timer]), l_interval)) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call(this, "resetTimer_1", [l_timer])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m261__timerseconds(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_timer] = jargs
    jr.as_d(jr.mul(jr.sub(jr.call(jr.get_field(this, "pausedTimers"), "getOrDefault_2", [l_timer, jr.get_field(this, "sceneMillis")]), jr.call(jr.get_field(this, "timerStarts"), "getOrDefault_2", [l_timer, jr.JLong(0)])), jr.JDouble(0.001)))
}

fn c1_m267__recordframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
        case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "frameTimes"), "isEmpty_0", []))) { True -> jr.lt(l_now, jr.call(jr.get_field(this, "frameTimes"), "getLast_0", [])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_field(this, "frameTimes"), "clear_0", [])
            Nil
        }
            False -> Nil
        }
        let l_duration = jr.as_j(case jr.truth(jr.call(jr.get_field(this, "frameTimes"), "isEmpty_0", [])) { True -> jr.JInt(0) False -> jr.sub(l_now, jr.call(jr.get_field(this, "frameTimes"), "getFirst_0", [])) })
        case jr.truth(jr.gt(l_duration, jr.JLong(0))) {
            True -> {
            jr.set_field(this, "framesPerSecond", jr.as_d(jr.div(jr.mul(jr.to_d(jr.call(jr.get_field(this, "frameTimes"), "size_0", [])), jr.JDouble(1000.0)), jr.to_d(l_duration))))
            Nil
        }
            False -> Nil
        }
        jr.while_simple(fn() { case jr.truth(jr.not(jr.call(jr.get_field(this, "frameTimes"), "isEmpty_0", []))) { True -> jr.lt(jr.call(jr.get_field(this, "frameTimes"), "getFirst_0", []), jr.sub(l_now, jr.JLong(1000))) False -> jr.JBool(False) } }, fn() {
            jr.call(jr.get_field(this, "frameTimes"), "removeFirst_0", [])
            Nil
        })
        jr.call(jr.get_field(this, "frameTimes"), "addLast_1", [l_now])
    jr.JNull
}

fn c1_m268__framerate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "framesPerSecond"))
}

fn c1_m269__showframerate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_labels, l_prefix, l_decimals] = jargs
    let l_decimals = jr.as_i(l_decimals)
        let l_factor = jr.as_d(jr.call_static("Math", "pow_2", [jr.JInt(10), jr.call_static("Math", "max_2", [jr.JInt(0), l_decimals])]))
        let l_rounded = jr.as_d(jr.div(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "framesPerSecond"), l_factor)]), l_factor))
        let l_value = jr.cell(case jr.truth(jr.le(l_decimals, jr.JInt(0))) { True -> jr.call_static("Long", "toString_1", [jr.to_j(l_rounded)]) False -> jr.call_static("Double", "toString_1", [l_rounded]) })
        case jr.truth(case jr.truth(jr.gt(l_decimals, jr.JInt(0))) { True -> jr.ge(jr.call(jr.get(l_value), "indexOf_1", [jr.JChar(46)]), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.while_simple(fn() { jr.lt(jr.sub(jr.sub(jr.call(jr.get(l_value), "length_0", []), jr.call(jr.get(l_value), "indexOf_1", [jr.JChar(46)])), jr.JInt(1)), l_decimals) }, fn() {
                jr.compound(fn() { jr.get(l_value) }, fn(jv) { jr.concat(jv, jr.JStr("0")) }, fn(jv) { jr.set(l_value, jv) })
                Nil
            })
            Nil
        }
            False -> Nil
        }
        let l_text = jr.concat(l_prefix, jr.get(l_value))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_labels, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_label = jr.call(l_labels, "get_1", [jr.get(l_i)])
            case jr.truth(jr.not(jr.call(l_text, "equals_1", [jr.call(l_label, "Text_0", [])]))) {
                True -> {
                jr.call(l_label, "setText_1", [l_text])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m271__frameindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.get_field(this, "frameIndex"))
}

fn c1_m272__beginframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_elapsed] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    jr.as_j(jr.call(this, "beginFrame_2", [l_elapsed, jr.JInt(0)]))
}

fn c1_m273__beginframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_elapsed, l_minimum_f_p_s] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    let l_minimum_f_p_s = jr.as_i(l_minimum_f_p_s)
        jr.incr(fn() { jr.get_field(this, "frameIndex") }, fn(jv) { jr.set_field(this, "frameIndex", jv) }, 1, True)
        jr.set_field(this, "dialogueDelta", jr.as_d(jr.div(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [l_elapsed, jr.JInt(100)])]), jr.JDouble(1000.0))))
        jr.for_each_simple(jr.get_field(this, "viewControls"), fn(l_control) { {
            jr.call(jr.get_field(l_control, "viewControl"), "beginFrame_0", [])
            Nil
        } })
        jr.set_field(this, "sampled", jr.JBool(False))
        jr.call(jr.get_field(this, "layerDeltas"), "clear_0", [])
        let l_bounded = jr.as_d(case jr.truth(jr.gt(l_minimum_f_p_s, jr.JInt(0))) { True -> jr.call_static("Math", "min_2", [l_elapsed, jr.div(jr.JDouble(1000.0), jr.to_d(l_minimum_f_p_s))]) False -> l_elapsed })
        let l_scaled = jr.as_d(jr.add(jr.mul(l_bounded, jr.get_field(this, "timeScale")), jr.get_field(this, "sceneRemainder")))
        let l_delta = jr.as_j(jr.to_j(l_scaled))
        jr.set_field(this, "sceneRemainder", jr.as_d(jr.sub(l_scaled, jr.to_d(l_delta))))
        jr.compound(fn() { jr.get_field(this, "sceneMillis") }, fn(jv) { jr.add(jv, l_delta) }, fn(jv) { jr.set_field(this, "sceneMillis", jv) })
        jr.call(jr.get_field(this, "vibration"), "advance_1", [l_elapsed])
        jr.call(jr.get_static("GDInstructionState", "orientationSource"), "update_2", [this, jr.get_field(this, "orientationListening")])
        jr.call(this, "keyboardOrientation_1", [l_elapsed])
    jr.as_j(l_delta)
}

fn c1_m274__layerdelta(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_elapsed] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "layerTimeScale"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.ret(jr.as_j(l_elapsed))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "layerDeltas"), "containsKey_1", [l_layer]))) {
            True -> {
            let l_scaled = jr.as_d(jr.add(jr.mul(jr.to_d(l_elapsed), jr.call(jr.get_field(this, "layerTimeScale"), "get_1", [l_layer])), jr.call(jr.get_field(this, "layerRemainders"), "getOrDefault_2", [l_layer, jr.JDouble(0.0)])))
            let l_delta = jr.as_j(jr.to_j(l_scaled))
            jr.call(jr.get_field(this, "layerRemainders"), "put_2", [l_layer, jr.sub(l_scaled, jr.to_d(l_delta))])
            jr.call(jr.get_field(this, "layerDeltas"), "put_2", [l_layer, l_delta])
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_j(jr.to_j(jr.call(jr.get_field(this, "layerDeltas"), "get_1", [l_layer]))))
        jr.JNull
    })
}

fn c1_m276__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call_static("GDPointer", "getInstance_0", []), "watchButtons_0", [])
        jr.set_field(this, "sceneStarted", jr.not(jr.get_field(this, "opened")))
        jr.set_field(this, "resumed", jr.get_field(this, "opened"))
        jr.set_field(this, "opened", jr.JBool(True))
    jr.JNull
}

fn c1_m285__flash(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior, l_kind, l_period] = jargs
    let l_period = jr.as_d(l_period)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "flashes"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "flashes"), "put_2", [l_layer, jr.new("HashMap", [])])
            Nil
        }
            False -> Nil
        }
        let l_group = jr.call(jr.get_field(this, "flashes"), "get_1", [l_layer])
        case jr.truth(jr.not(jr.call(l_group, "containsKey_1", [l_behavior]))) {
            True -> {
            jr.call(l_group, "put_2", [l_behavior, jr.new("GDFlash", [l_kind, l_period])])
            Nil
        }
            False -> Nil
        }
    jr.call(l_group, "get_1", [l_behavior])
}

fn c1_m286__updateflash(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior, l_kind, l_period, l_delta] = jargs
    let l_period = jr.as_d(l_period)
    let l_delta = jr.as_j(l_delta)
        jr.call(jr.call(this, "flash_4", [l_layer, l_behavior, l_kind, l_period]), "step_3", [l_layer, this, l_delta])
    jr.JNull
}

fn c1_m287__childkeys(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_path] = jargs
    jr.call(jr.get_field(this, "variables"), "childKeys_2", [l_scene, l_path])
}

fn c1_m288__bindnestedchild(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_path, l_key, l_key_variable, l_value_variable] = jargs
    jr.call(this, "bindChild_5", [l_scene, jr.call(jr.get_field(this, "variables"), "get_2", [l_scene, l_path]), l_key, l_key_variable, l_value_variable])
}

fn c1_m289__structurekeys(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_structure, l_declared] = jargs
    jr.call(jr.get_field(this, "variables"), "structureKeys_2", [l_structure, l_declared])
}

fn c1_m290__childcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_name] = jargs
    jr.as_i(jr.call(jr.get_field(this, "variables"), "count_2", [l_scene, l_name]))
}

fn c1_m291__bindarraychild(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_name, l_index, l_key_variable, l_value_variable] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_children = jr.call(jr.get_field(this, "variables"), "get_2", [l_scene, l_name])
            let l_key = jr.call_static("Integer", "toString_1", [l_index])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "variables"), "has_2", [l_children, l_key]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(l_key_variable, "isEmpty_0", []))) {
            True -> {
            jr.call(jr.get_field(this, "variables"), "set_3", [l_scene, l_key_variable, l_index])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(l_value_variable, "isEmpty_0", []))) {
            True -> {
            jr.call(jr.get_field(this, "variables"), "set_3", [l_scene, l_value_variable, jr.call(jr.get_field(this, "variables"), "get_2", [l_children, l_key])])
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m292__bindchild(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_structure, l_key, l_key_variable, l_value_variable] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "variables"), "has_2", [l_structure, l_key]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(this, "variables"), "set_3", [l_scene, l_key_variable, l_key])
            jr.call(jr.get_field(this, "variables"), "set_3", [l_scene, l_value_variable, jr.call(jr.get_field(this, "variables"), "get_2", [l_structure, l_key])])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m296__hasphysics(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.not(jr.call(jr.get_field(this, "worlds"), "isEmpty_0", []))
}

fn c1_m300__jointconnector(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_marker] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "jointConnectors"), "containsKey_1", [l_marker]))) {
            True -> {
            jr.call(jr.get_field(this, "jointConnectors"), "put_2", [l_marker, jr.new("GDJointConnector", [])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "jointConnectors"), "get_1", [l_marker])
}

fn c1_m301__placeexternallayout(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_layout, l_x, l_y] = jargs
        let l_prior_x = jr.as_i(jr.get_field(this, "externalX"))
        let l_prior_y = jr.as_i(jr.get_field(this, "externalY"))
        jr.try_catch(fn() {
            jr.set_field(this, "externalX", jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "readDecimal_3", [l_scene, l_game, l_x])]))))
            jr.set_field(this, "externalY", jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "readDecimal_3", [l_scene, l_game, l_y])]))))
            jr.call(l_layout, "process_0", [])
            Nil
        }, [], fn() {
            jr.set_field(this, "externalX", jr.as_i(l_prior_x))
            jr.set_field(this, "externalY", jr.as_i(l_prior_y))
            Nil
        })
    jr.JNull
}

fn c1_m302__offsetexternalobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
        jr.call(l_any_type, "setX_1", [jr.add(jr.call(l_any_type, "X_0", []), jr.get_field(this, "externalX"))])
        jr.call(l_any_type, "setY_1", [jr.add(jr.call(l_any_type, "Y_0", []), jr.get_field(this, "externalY"))])
    jr.JNull
}

fn c1_m303__physics(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.call(jr.get_field(this, "worlds"), "isEmpty_0", [])) {
            True -> {
            jr.call(jr.get_field(this, "worlds"), "add_1", [jr.new("GDPhysicsWorld", [])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "worlds"), "get_1", [jr.JInt(0)])
}

fn c1_m305__physicscoordinate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_point, l_horizontal] = jargs
    jr.method(fn() {
            let l_pixel = jr.as_i(case jr.truth(l_horizontal) { True -> jr.call(l_point, "getX_0", []) False -> jr.call(l_point, "getY_0", []) })
            let l_origin = jr.as_i(case jr.truth(l_horizontal) { True -> jr.get_field(l_layer, "viewOriginX") False -> jr.get_field(l_layer, "viewOriginY") })
            case jr.truth(jr.eq(jr.get_field(l_layer, "viewZoom"), jr.JDouble(1.0))) {
            True -> {
            jr.ret(jr.as_d(jr.to_d(jr.add(l_origin, l_pixel))))
            Nil
        }
            False -> Nil
        }
            let l_util = jr.call_static("GDUtil", "getInstance_0", [])
            let l_center = jr.as_d(jr.mul(jr.to_d(case jr.truth(l_horizontal) { True -> jr.call(l_util, "SceneWindowWidth_0", []) False -> jr.call(l_util, "SceneWindowHeight_0", []) }), jr.JDouble(0.5)))
            jr.ret(jr.as_d(jr.add(jr.add(jr.to_d(l_origin), l_center), jr.div(jr.sub(jr.to_d(l_pixel), l_center), jr.get_field(l_layer, "viewZoom")))))
        jr.JNull
    })
}

fn c1_m306__physicspress(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            jr.for_each("", jr.get_field(this, "touchStarts"), fn(l_id) { {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_id]))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_start = jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_id])
            let l_x = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "physicsCoordinate_3", [l_layer, l_start, jr.JBool(True)])])))
            let l_y = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "physicsCoordinate_3", [l_layer, l_start, jr.JBool(False)])])))
            case jr.truth(jr.call(this, "inside_3", [l_layer, l_x, l_y])) {
                True -> {
                jr.ret(jr.as_i(l_id))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.as_i(jr.get_static("GDInstructionState", "NO_PHYSICS_POINTER")))
        jr.JNull
    })
}

fn c1_m307__physicsheld(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    let l_id = jr.as_i(l_id)
    jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_id])
}

fn c1_m308__physicspointer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_id, l_start, l_horizontal] = jargs
    let l_id = jr.as_i(l_id)
    jr.as_d(jr.call(this, "physicsCoordinate_3", [l_layer, case jr.truth(l_start) { True -> jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_id]) False -> jr.call(jr.get_field(this, "touchPoints"), "get_1", [l_id]) }, l_horizontal]))
}

fn c1_m309__pointerreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_button] = jargs
        let l_code = jr.as_i(case jr.truth(jr.call(jr.JStr("Right"), "equalsIgnoreCase_1", [l_button])) { True -> jr.JInt(3) False -> case jr.truth(jr.call(jr.JStr("Middle"), "equalsIgnoreCase_1", [l_button])) { True -> jr.JInt(2) False -> jr.JInt(1) } })
    case jr.truth(jr.call(this, "hasTouchEnded_0", [])) { True -> jr.eq(jr.get_field(this, "pressedButton"), l_code) False -> jr.JBool(False) }
}

fn c1_m310__followaxis(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current, l_desired, l_rate, l_elapsed] = jargs
    let l_current = jr.as_d(l_current)
    let l_desired = jr.as_d(l_desired)
    let l_rate = jr.as_d(l_rate)
    let l_elapsed = jr.as_j(l_elapsed)
        let l_speed = jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(1), l_rate])]))
    jr.as_d(jr.add(l_desired, jr.mul(jr.sub(l_current, l_desired), jr.call_static("Math", "pow_2", [jr.sub(jr.JDouble(1.0), l_speed), jr.mul(jr.to_d(l_elapsed), jr.JDouble(0.001))]))))
}

fn c1_m312__worldimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "worldImages"), "containsKey_1", [l_resource]))) {
            True -> {
            jr.call(jr.get_field(this, "worldImages"), "put_2", [l_resource, jr.array_of("L", [jr.new("GDWorldImage", [l_resource])])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "worldImages"), "get_1", [l_resource])
}

fn c1_m313__spriteeffect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_resource, l_name, l_type, l_size, l_color] = jargs
    let l_size = jr.as_d(l_size)
    jr.method(fn() {
            let l_base = jr.call(this, "worldImage_1", [l_resource])
            case jr.truth(jr.not(jr.call_static("Boolean", "parseBoolean_1", [jr.call(jr.call(this, "effects_1", [l_layer]), "getOrDefault_2", [l_name, jr.JStr("false")])]))) {
            True -> {
            jr.set_field(l_layer, "worldImage", l_base)
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_key = jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(l_resource, jr.JStr("/")), l_type), jr.JStr("/")), l_size), jr.JStr("/")), l_color)
            case jr.truth(jr.not(jr.call(jr.get_field(this, "worldImages"), "containsKey_1", [l_key]))) {
            True -> {
            jr.call(jr.get_field(this, "worldImages"), "put_2", [l_key, jr.array_of("L", [jr.call(jr.aget(l_base, jr.JInt(0)), "filter_3", [l_type, jr.to_i(jr.call_static("Math", "round_1", [l_size])), jr.call_static("GDInstruction", "tintColor_1", [l_color])])])])
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_layer, "worldImage", jr.call(jr.get_field(this, "worldImages"), "get_1", [l_key]))
        jr.JNull
    })
}

fn c1_m316__limitfollow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_left, l_top, l_right, l_bottom, l_width, l_height] = jargs
    let l_left = jr.as_i(l_left)
    let l_top = jr.as_i(l_top)
    let l_right = jr.as_i(l_right)
    let l_bottom = jr.as_i(l_bottom)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "followLimits"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "followLimits"), "put_2", [l_layer, jr.new_array("I", 1, [jr.JInt(7)])])
            Nil
        }
            False -> Nil
        }
        let l_limits = jr.call(jr.get_field(this, "followLimits"), "get_1", [l_layer])
        jr.aset(l_limits, jr.JInt(0), jr.as_i(l_left))
        jr.aset(l_limits, jr.JInt(1), jr.as_i(l_top))
        jr.aset(l_limits, jr.JInt(2), jr.as_i(l_right))
        jr.aset(l_limits, jr.JInt(3), jr.as_i(l_bottom))
        jr.aset(l_limits, jr.JInt(4), jr.as_i(l_width))
        jr.aset(l_limits, jr.JInt(5), jr.as_i(l_height))
        jr.aset(l_limits, jr.JInt(6), jr.as_i(jr.to_i(jr.get_field(this, "frameIndex"))))
    jr.JNull
}

fn c1_m317__projectedorigin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_horizontal] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "followedViews"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(case jr.truth(l_horizontal) { True -> jr.call(this, "cameraLeft_1", [l_layer]) False -> jr.call(this, "cameraTop_1", [l_layer]) }))
        jr.JNull
    })
}

fn c1_m318__follow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_half_width, l_half_height, l_elapsed, l_horizontal, l_vertical, l_offset_x, l_offset_y, l_left, l_right, l_up, l_down] = jargs
    let l_half_width = jr.as_i(l_half_width)
    let l_half_height = jr.as_i(l_half_height)
    let l_elapsed = jr.as_j(l_elapsed)
    let l_offset_x = jr.as_d(l_offset_x)
    let l_offset_y = jr.as_d(l_offset_y)
    let l_left = jr.as_d(l_left)
    let l_right = jr.as_d(l_right)
    let l_up = jr.as_d(l_up)
    let l_down = jr.as_d(l_down)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(l_layers, "size_0", []), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_target = jr.call(l_layers, "get_1", [jr.JInt(0)])
            let l_name = jr.get_field(jr.get_field(l_target, "gdObject"), "gdLayerName")
            let l_x = jr.as_d(case jr.truth(l_horizontal) { True -> jr.sub(jr.add(jr.to_d(jr.call(jr.get_field(l_target, "gdObject"), "CenterX_0", [])), l_offset_x), jr.to_d(l_half_width)) False -> jr.JInt(0) })
            let l_y = jr.as_d(case jr.truth(l_vertical) { True -> jr.sub(jr.add(jr.to_d(jr.call(jr.get_field(l_target, "gdObject"), "CenterY_0", [])), l_offset_y), jr.to_d(l_half_height)) False -> jr.JInt(0) })
            case jr.truth(jr.not(jr.call(jr.get_field(this, "followedViews"), "containsKey_1", [l_name]))) {
            True -> {
            jr.call(jr.get_field(this, "followedViews"), "put_2", [l_name, jr.array_of("D", [l_x, l_y])])
            Nil
        }
            False -> Nil
        }
            let l_view = jr.call(jr.get_field(this, "followedViews"), "get_1", [l_name])
            jr.aset(l_view, jr.JInt(0), jr.as_d(jr.call_static("GDInstructionState", "followAxis_4", [jr.aget(l_view, jr.JInt(0)), l_x, case jr.truth(jr.gt(jr.aget(l_view, jr.JInt(0)), l_x)) { True -> l_left False -> l_right }, l_elapsed])))
            jr.aset(l_view, jr.JInt(1), jr.as_d(jr.call_static("GDInstructionState", "followAxis_4", [jr.aget(l_view, jr.JInt(1)), l_y, case jr.truth(jr.gt(jr.aget(l_view, jr.JInt(1)), l_y)) { True -> l_up False -> l_down }, l_elapsed])))
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "followLimits"), "containsKey_1", [l_name])) { True -> jr.eq(jr.aget(jr.call(jr.get_field(this, "followLimits"), "get_1", [l_name]), jr.JInt(6)), jr.to_i(jr.get_field(this, "frameIndex"))) False -> jr.JBool(False) }) {
            True -> {
            let l_limits = jr.call(jr.get_field(this, "followLimits"), "get_1", [l_name])
            jr.aset(l_view, jr.JInt(0), jr.as_d(jr.to_d(jr.call_static("GDInstruction", "clamp_4", [jr.to_i(jr.call_static("Math", "round_1", [jr.aget(l_view, jr.JInt(0))])), jr.aget(l_limits, jr.JInt(0)), jr.aget(l_limits, jr.JInt(2)), jr.aget(l_limits, jr.JInt(4))]))))
            jr.aset(l_view, jr.JInt(1), jr.as_d(jr.to_d(jr.call_static("GDInstruction", "clamp_4", [jr.to_i(jr.call_static("Math", "round_1", [jr.aget(l_view, jr.JInt(1))])), jr.aget(l_limits, jr.JInt(1)), jr.aget(l_limits, jr.JInt(3)), jr.aget(l_limits, jr.JInt(5))]))))
            Nil
        }
            False -> Nil
        }
            jr.call(this, "projectView_3", [l_name, jr.to_i(jr.call_static("Math", "round_1", [jr.aget(l_view, jr.JInt(0))])), jr.to_i(jr.call_static("Math", "round_1", [jr.aget(l_view, jr.JInt(1))]))])
        jr.JNull
    })
}

fn c1_m319__easeview(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_left, l_top, l_target_zoom, l_ratio] = jargs
    let l_left = jr.as_d(l_left)
    let l_top = jr.as_d(l_top)
    let l_target_zoom = jr.as_d(l_target_zoom)
    let l_ratio = jr.as_d(l_ratio)
        jr.set_field(this, "groupCamera", jr.JBool(True))
        case jr.truth(jr.not(jr.call(jr.get_field(this, "followedViews"), "containsKey_1", [l_name]))) {
            True -> {
            jr.call(jr.get_field(this, "followedViews"), "put_2", [l_name, jr.array_of("D", [jr.to_d(jr.call(this, "cameraLeft_1", [l_name])), jr.to_d(jr.call(this, "cameraTop_1", [l_name]))])])
            Nil
        }
            False -> Nil
        }
        let l_view = jr.call(jr.get_field(this, "followedViews"), "get_1", [l_name])
        jr.compound(fn() { jr.aget(l_view, jr.JInt(0)) }, fn(jv) { jr.add(jv, jr.mul(jr.sub(l_left, jr.aget(l_view, jr.JInt(0))), l_ratio)) }, fn(jv) { jr.aset(l_view, jr.JInt(0), jv) })
        jr.compound(fn() { jr.aget(l_view, jr.JInt(1)) }, fn(jv) { jr.add(jv, jr.mul(jr.sub(l_top, jr.aget(l_view, jr.JInt(1))), l_ratio)) }, fn(jv) { jr.aset(l_view, jr.JInt(1), jv) })
        jr.call(this, "projectView_3", [l_name, jr.to_i(jr.call_static("Math", "round_1", [jr.aget(l_view, jr.JInt(0))])), jr.to_i(jr.call_static("Math", "round_1", [jr.aget(l_view, jr.JInt(1))]))])
        let l_zoom = jr.as_d(jr.call(this, "cameraZoom_1", [l_name]))
        jr.call(this, "setCameraZoom_2", [l_name, jr.add(l_zoom, jr.mul(jr.sub(l_target_zoom, l_zoom), l_ratio))])
    jr.JNull
}

fn c1_m320__centerworldview(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "followedViews"), "containsKey_1", [l_name]))) {
            True -> {
            jr.call(jr.get_field(this, "followedViews"), "put_2", [l_name, jr.new_array("D", 1, [jr.JInt(2)])])
            Nil
        }
            False -> Nil
        }
        let l_view = jr.call(jr.get_field(this, "followedViews"), "get_1", [l_name])
        jr.aset(l_view, jr.JInt(0), jr.as_d(jr.to_d(l_x)))
        jr.aset(l_view, jr.JInt(1), jr.as_d(jr.to_d(l_y)))
        jr.call(this, "projectView_3", [l_name, l_x, l_y])
    jr.JNull
}

fn c1_m321__projectview(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_origin_x, l_origin_y] = jargs
    let l_origin_x = jr.as_i(l_origin_x)
    let l_origin_y = jr.as_i(l_origin_y)
        jr.call(jr.get_field(this, "cameraX"), "put_2", [l_name, l_origin_x])
        jr.call(jr.get_field(this, "cameraY"), "put_2", [l_name, l_origin_y])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(this, "layerManager"), "getSize_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.instance_of(jr.call(jr.get_field(this, "layerManager"), "getLayerAt_1", [jr.get(l_index)]), "GDGameLayer")) {
                True -> {
                let l_item = jr.call(jr.get_field(this, "layerManager"), "getLayerAt_1", [jr.get(l_index)])
                case jr.truth(jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(l_item, "gdObject"), "gdLayerName")])) {
                    True -> {
                    jr.set_field(l_item, "viewOriginX", jr.as_i(l_origin_x))
                    jr.set_field(l_item, "viewOriginY", jr.as_i(l_origin_y))
                    case jr.truth(jr.call(jr.get_field(this, "dungeonLayers"), "contains_1", [l_name])) {
                        True -> {
                        jr.set_field(l_item, "viewZoom", jr.as_d(jr.call(this, "cameraZoom_1", [l_name])))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m322__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.incr(fn() { jr.get_field(this, "frameIndex") }, fn(jv) { jr.set_field(this, "frameIndex", jv) }, 1, True)
        jr.call(jr.get_field(this, "touchSticks"), "clear_0", [])
        jr.set_field(this, "initialDepthChecked", jr.JBool(False))
        jr.set_field(this, "initialDepthPending", jr.JBool(False))
        jr.set_field(this, "selectorStart", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.call(jr.get_field(this, "quests"), "reset_0", [])
        jr.call(jr.get_field(this, "orbits"), "clear_0", [])
        jr.call(jr.get_field(this, "sceneFractions"), "clear_0", [])
        jr.call(jr.get_field(this, "attachments"), "clear_0", [])
        jr.call(jr.get_field(this, "oscillations"), "clear_0", [])
        jr.set_field(jr.get_field(this, "objectSwipe"), "enabled", jr.JBool(False))
        jr.set_field(jr.get_field(this, "objectSwipe"), "active", jr.JBool(False))
        jr.set_field(jr.get_field(this, "objectSwipe"), "endFrame", jr.JInt(-1))
        jr.call(jr.get_field(this, "attracted"), "clear_0", [])
        jr.set_field(jr.get_field(this, "swipe"), "enabled", jr.JBool(False))
        jr.set_field(jr.get_field(this, "swipe"), "active", jr.JBool(False))
        jr.set_field(jr.get_field(this, "swipe"), "endFrame", jr.JInt(-1))
        jr.set_field(jr.get_field(this, "swipe"), "start", jr.JInt(0))
        jr.set_field(jr.get_field(this, "swipe"), "end", jr.JInt(0))
        jr.set_field(jr.get_field(this, "swipe"), "lastX", jr.JInt(0))
        jr.set_field(jr.get_field(this, "swipe"), "x", jr.get_field(jr.get_field(this, "swipe"), "lastX"))
        jr.set_field(jr.get_field(this, "swipe"), "lastY", jr.JInt(0))
        jr.set_field(jr.get_field(this, "swipe"), "y", jr.get_field(jr.get_field(this, "swipe"), "lastY"))
        jr.set_field(jr.get_field(this, "swipe"), "layer", jr.JStr(""))
        jr.set_field(this, "groupCamera", jr.JBool(False))
        jr.call(jr.get_field(this, "followedViews"), "clear_0", [])
        jr.call(jr.get_field(this, "followLimits"), "clear_0", [])
        jr.call(jr.get_field(this, "worldImages"), "clear_0", [])
        jr.call(jr.get_field(this, "noise"), "setSeed_1", [jr.JInt(0)])
        jr.call(jr.get_field(this, "noiseFrequencies"), "clear_0", [])
        jr.call(jr.get_field(this, "noiseOctaves"), "clear_0", [])
        jr.call(jr.get_field(this, "fieldPaths"), "clear_0", [])
        jr.call(jr.get_field(this, "strokeLayers"), "clear_0", [])
        jr.call(jr.get_field(this, "noisePersistence"), "clear_0", [])
        jr.call(jr.get_field(this, "noiseLacunarity"), "clear_0", [])
        jr.set_field(this, "cameraPitch", jr.as_d(jr.JDouble(0.0)))
        jr.set_field(this, "cameraYaw", jr.as_d(jr.JDouble(0.0)))
        jr.set_field(this, "hasViewRay", jr.JBool(False))
        jr.call(jr.get_field(this, "switches"), "clear_0", [])
        jr.call(jr.get_field(this, "previousSwitches"), "clear_0", [])
        jr.set_field(this, "selectedTool", jr.JStr("None"))
        jr.call(jr.get_field(this, "shadows"), "clear_0", [])
        jr.call(jr.get_field(this, "panelControls"), "reset_0", [])
        jr.call(jr.get_field(this, "joystickPads"), "clear_0", [])
        jr.call(jr.get_field(this, "stickAngles"), "clear_0", [])
        jr.call(jr.get_field(this, "eventForces"), "reset_0", [])
        jr.call(jr.get_field(this, "sliderValues"), "clear_0", [])
        jr.call(jr.get_field(this, "sliderMaximum"), "clear_0", [])
        jr.call(jr.get_field(this, "controlPointers"), "clear_0", [])
        jr.call(jr.get_field(this, "viewControls"), "clear_0", [])
        jr.set_field(this, "sampled", jr.JBool(False))
        jr.call(jr.get_field(this, "disabledBehaviors"), "clear_0", [])
        jr.call(jr.get_field(this, "lights"), "reset_0", [])
        jr.call(jr.get_field(this, "topDown"), "reset_0", [])
        jr.call(jr.get_field(this, "roomCamera"), "reset_0", [])
        jr.call(jr.get_field(this, "unitSelection"), "reset_0", [])
        jr.call(jr.get_field(this, "sliderNumbers"), "clear_0", [])
        jr.call(jr.get_field(this, "paths"), "clear_0", [])
        jr.call(jr.get_field(this, "navigation"), "clear_0", [])
        jr.call(jr.get_field(this, "spritePoints"), "clear_0", [])
        jr.call(jr.get_field(this, "reflections"), "clear_0", [])
        jr.call(jr.get_field(this, "releasedGroups"), "clear_0", [])
        jr.call(jr.get_field(this, "stacks"), "clear_0", [])
        jr.call(jr.get_field(this, "dialogs"), "clear_0", [])
        jr.call(jr.get_field(this, "bombCandidates"), "clear_0", [])
        jr.call(jr.get_field(this, "flipNames"), "clear_0", [])
        jr.call(jr.get_field(this, "flashes"), "clear_0", [])
        jr.call(jr.get_field(this, "platforms"), "reset_0", [])
        jr.call(jr.get_field(this, "hedgehog"), "reset_0", [])
        jr.call(jr.get_field(this, "worlds"), "clear_0", [])
        jr.incr(fn() { jr.get_field(this, "generation") }, fn(jv) { jr.set_field(this, "generation", jv) }, 1, True)
        jr.set_field(this, "opened", jr.JBool(False))
        jr.set_field(this, "resumed", jr.JBool(False))
        jr.set_field(this, "touchStarted", jr.JBool(False))
        jr.call(jr.get_field(this, "touchStarts"), "clear_0", [])
        jr.call(jr.get_field(this, "touchEnds"), "clear_0", [])
        jr.call(jr.get_field(this, "dropped"), "clear_0", [])
        jr.call(jr.get_field(this, "eventNumbers"), "clear_0", [])
        jr.call(jr.get_field(this, "clickStarts"), "clear_0", [])
        jr.call(jr.get_field(this, "clickEnds"), "clear_0", [])
        jr.set_field(this, "clickedObject", jr.JStr(""))
        jr.set_field(this, "timeScale", jr.as_d(jr.JDouble(1.0)))
        jr.call(jr.get_field(this, "drags"), "clear_0", [])
        jr.call(jr.get_field(this, "dragOrigins"), "clear_0", [])
        jr.call(jr.get_field(this, "dragReturns"), "clear_0", [])
        jr.call(jr.get_field(this, "cancelledDrags"), "clear_0", [])
        jr.call(jr.get_field(this, "touchPoints"), "clear_0", [])
        jr.call(jr.get_field(this, "relativePointer"), "reset_0", [])
        jr.call(jr.get_field(this, "down"), "clear_0", [])
        jr.call(jr.get_field(this, "heldEvents"), "clear_0", [])
        jr.call(jr.get_field(this, "pressed"), "clear_0", [])
        jr.call(jr.get_field(this, "released"), "clear_0", [])
        jr.call(jr.get_field(this, "releasedControllers"), "clear_0", [])
        jr.call(jr.get_field(this, "controllerPresses"), "clear_0", [])
        jr.call(jr.get_field(this, "controllerReleases"), "clear_0", [])
        jr.call(jr.get_field(this, "heldButtons"), "clear_0", [])
        jr.call(jr.get_field(this, "controllerDown"), "clear_0", [])
        jr.set_field(this, "sceneStarted", jr.JBool(False))
        jr.for_each_simple(jr.call(jr.get_field(this, "originalColors"), "keySet_0", []), fn(l_layer) { {
            jr.set_field(jr.get_field(l_layer, "gdObject"), "basicColor", jr.call(jr.get_field(this, "originalColors"), "get_1", [l_layer]))
            jr.call(l_layer, "setBasicColor_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "basicColor")])
            Nil
        } })
        jr.call(jr.get_field(this, "originalColors"), "clear_0", [])
        jr.call(jr.get_field(this, "effects"), "clear_0", [])
        jr.call(jr.get_field(this, "cameraZooms"), "clear_0", [])
        jr.call(jr.get_field(this, "dungeonLayers"), "clear_0", [])
        jr.call(jr.get_field(this, "layersVisible"), "clear_0", [])
        jr.call(jr.get_field(this, "spawners"), "clear_0", [])
        jr.call(jr.get_field(this, "linkMotion"), "clear_0", [])
        jr.call(jr.get_field(this, "cameraAngles"), "clear_0", [])
        jr.call(jr.get_field(this, "cameraX"), "clear_0", [])
        jr.call(jr.get_field(this, "cameraY"), "clear_0", [])
        jr.call(jr.get_field(this, "tweens"), "clear_0", [])
        jr.call(jr.get_field(this, "layerTimeScale"), "clear_0", [])
        jr.call(jr.get_field(this, "layerDeltas"), "clear_0", [])
        jr.call(jr.get_field(this, "layerRemainders"), "clear_0", [])
        jr.set_field(this, "sceneRemainder", jr.as_d(jr.JDouble(0.0)))
        jr.call(this, "listenForOrientation_1", [jr.JBool(False)])
        jr.call(jr.get_field(this, "saves"), "clear_0", [])
        jr.call(jr.get_field(this, "flock"), "clear_0", [])
        jr.call(jr.get_field(this, "titleClicks"), "clear_0", [])
        jr.call(jr.get_field(this, "vibration"), "stop_0", [])
        jr.set_field(this, "sceneMillis", jr.as_j(jr.JLong(0)))
        jr.call(jr.get_field(this, "jointConnectors"), "clear_0", [])
        jr.set_field(this, "cursorSampleFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "lastCursorMotion", jr.as_j(jr.JLong(0)))
        jr.set_field(this, "cursorX", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "cursorY", jr.as_i(jr.JInt(0)))
        jr.call(jr.get_field(this, "frameTimes"), "clear_0", [])
        jr.set_field(this, "framesPerSecond", jr.as_d(jr.JDouble(0.0)))
        {
            jr.call(jr.get_field(this, "deferred"), "clear_0", [])
            Nil
        }
        jr.call(jr.get_field(this, "timerStarts"), "clear_0", [])
        jr.call(jr.get_field(this, "pausedTimers"), "clear_0", [])
        jr.call(jr.get_field(this, "pressedPoints"), "clear_0", [])
        jr.call(jr.get_field(this, "objectTimers"), "clear_0", [])
        jr.call(jr.get_field(this, "storage"), "clear_0", [])
        jr.call(jr.get_field(this, "fades"), "clear_0", [])
        jr.call(jr.get_field(this, "responses"), "clear_0", [])
        jr.call(jr.get_field(this, "variables"), "reset_0", [])
    jr.JNull
}

fn c1_m326__polledlettermask(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "polledLetters"))
}

fn c1_m327__lastpressedkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.set_field(this, "polledLetters", jr.as_i(jr.sub(jr.shl(jr.JInt(1), jr.JInt(26)), jr.JInt(1))))
            case jr.truth(jr.not(jr.get_field(this, "keySeen"))) {
            True -> {
            jr.ret(jr.JStr(""))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get_field(this, "lastPressedCode"), jr.get_static("MidpCanvas", "UP"))) {
            True -> {
            jr.ret(jr.JStr("Up"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get_field(this, "lastPressedCode"), jr.get_static("MidpCanvas", "DOWN"))) {
            True -> {
            jr.ret(jr.JStr("Down"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get_field(this, "lastPressedCode"), jr.get_static("MidpCanvas", "LEFT"))) {
            True -> {
            jr.ret(jr.JStr("Left"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get_field(this, "lastPressedCode"), jr.get_static("MidpCanvas", "RIGHT"))) {
            True -> {
            jr.ret(jr.JStr("Right"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get_field(this, "lastPressedCode"), jr.JInt(32))) {
            True -> {
            jr.ret(jr.JStr("Space"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(jr.call_static("ABToGBUtil", "getInstance_0", []), "abCanvas"), jr.JNull)) {
            True -> {
            jr.try_catch(fn() {
                jr.ret(jr.call(jr.get_field(jr.call_static("ABToGBUtil", "getInstance_0", []), "abCanvas"), "getKeyName_1", [jr.get_field(this, "lastPressedCode")]))
                Nil
            }, [#(["Exception"], fn(l_unmapped) { {
                Nil
            } })], fn() { Nil })
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call_static("String", "valueOf_1", [jr.to_c(jr.get_field(this, "lastPressedCode"))]))
        jr.JNull
    })
}

fn c1_m331__gamepadbuttonstate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_controller, l_layout, l_button, l_id, l_held] = jargs
    let l_player = jr.as_i(l_player)
    let l_id = jr.as_i(l_id)
        case jr.truth(l_held) {
            True -> {
            jr.call(this, "gamepadButton_5", [l_player, l_controller, l_layout, l_button, l_id])
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.call(jr.get_field(this, "controllerDown"), "containsKey_1", [l_player])) { True -> jr.call(jr.call(jr.get_field(this, "controllerDown"), "get_1", [l_player]), "remove_1", [l_id]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_field(this, "releasedControllers"), "add_1", [l_player])
            jr.call(jr.call(jr.get_field(this, "heldButtons"), "get_1", [l_player]), "remove_1", [l_button])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "controllerReleases"), "containsKey_1", [l_player]))) {
                True -> {
                jr.call(jr.get_field(this, "controllerReleases"), "put_2", [l_player, jr.new("HashSet", [])])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.call(jr.get_field(this, "controllerReleases"), "get_1", [l_player]), "add_1", [l_button])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m332__gamepadcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "controllerNames"), "size_0", []))
}

fn c1_m333__buttonheld(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_button] = jargs
    let l_player = jr.as_i(l_player)
    case jr.truth(jr.call(jr.get_field(this, "heldButtons"), "containsKey_1", [l_player])) { True -> case jr.truth(jr.call(l_button, "isEmpty_0", [])) { True -> jr.not(jr.call(jr.call(jr.get_field(this, "heldButtons"), "get_1", [l_player]), "isEmpty_0", [])) False -> jr.call(jr.call(jr.get_field(this, "heldButtons"), "get_1", [l_player]), "contains_1", [l_button]) } False -> jr.JBool(False) }
}

fn c1_m334__buttonreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_button] = jargs
    let l_player = jr.as_i(l_player)
    case jr.truth(jr.call(jr.get_field(this, "controllerReleases"), "containsKey_1", [l_player])) { True -> jr.call(jr.call(jr.get_field(this, "controllerReleases"), "get_1", [l_player]), "contains_1", [l_button]) False -> jr.JBool(False) }
}

fn c1_m335__stick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_name, l_angle] = jargs
    let l_player = jr.as_i(l_player)
        let l_x = jr.as_d(jr.to_d(jr.call(this, "axisValue_3", [l_player, l_name, jr.JStr("Horizontal")])))
        let l_y = jr.as_d(jr.to_d(jr.call(this, "axisValue_3", [l_player, l_name, jr.JStr("Vertical")])))
    jr.as_d(case jr.truth(l_angle) { True -> jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [l_y, l_x])]) False -> jr.call_static("Math", "min_2", [jr.JInt(1), jr.call_static("Math", "sqrt_1", [jr.add(jr.mul(l_x, l_x), jr.mul(l_y, l_y))])]) })
}

fn c1_m336__anygamepadbuttonreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player] = jargs
    let l_player = jr.as_i(l_player)
    jr.call(jr.get_field(this, "releasedControllers"), "contains_1", [l_player])
}

fn c1_m337__gamepadjustpressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_button] = jargs
    let l_player = jr.as_i(l_player)
    case jr.truth(jr.call(jr.get_field(this, "controllerPresses"), "containsKey_1", [l_player])) { True -> jr.call(jr.call(jr.get_field(this, "controllerPresses"), "get_1", [l_player]), "contains_1", [l_button]) False -> jr.JBool(False) }
}

fn c1_m339__gamepadbutton(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_controller, l_layout, l_button, l_id] = jargs
    let l_player = jr.as_i(l_player)
    let l_id = jr.as_i(l_id)
        jr.call(this, "gamepadButton_4", [l_player, l_controller, l_layout, l_button])
        jr.call(jr.get_field(this, "lastButtonIds"), "put_2", [l_player, l_id])
        case jr.truth(jr.not(jr.call(jr.get_field(this, "controllerDown"), "containsKey_1", [l_player]))) {
            True -> {
            jr.call(jr.get_field(this, "controllerDown"), "put_2", [l_player, jr.new("HashSet", [])])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.call(jr.get_field(this, "controllerDown"), "get_1", [l_player]), "add_1", [l_id])) {
            True -> {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "heldButtons"), "containsKey_1", [l_player]))) {
                True -> {
                jr.call(jr.get_field(this, "heldButtons"), "put_2", [l_player, jr.new("HashSet", [])])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.call(jr.get_field(this, "heldButtons"), "get_1", [l_player]), "add_1", [l_button])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "controllerPresses"), "containsKey_1", [l_player]))) {
                True -> {
                jr.call(jr.get_field(this, "controllerPresses"), "put_2", [l_player, jr.new("HashSet", [])])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.call(jr.get_field(this, "controllerPresses"), "get_1", [l_player]), "add_1", [l_button])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m340__lastbuttonid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player] = jargs
    let l_player = jr.as_i(l_player)
    jr.as_i(jr.call(jr.get_field(this, "lastButtonIds"), "getOrDefault_2", [l_player, jr.JInt(-1)]))
}

fn c1_m341__gamepadstick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_controller, l_right, l_x, l_y] = jargs
    let l_player = jr.as_i(l_player)
    let l_x = jr.as_f(l_x)
    let l_y = jr.as_f(l_y)
        jr.call(jr.get_field(this, "controllerNames"), "put_2", [l_player, l_controller])
        case jr.truth(jr.not(jr.call(jr.get_field(this, "stickPositions"), "containsKey_1", [l_player]))) {
            True -> {
            jr.call(jr.get_field(this, "stickPositions"), "put_2", [l_player, jr.new_array("F", 1, [jr.JInt(4)])])
            Nil
        }
            False -> Nil
        }
        let l_axes = jr.call(jr.get_field(this, "stickPositions"), "get_1", [l_player])
        let l_index = jr.as_i(case jr.truth(l_right) { True -> jr.JInt(2) False -> jr.JInt(0) })
        jr.aset(l_axes, l_index, jr.as_f(jr.call_static("Math", "max_2", [jr.JInt(-1), jr.call_static("Math", "min_2", [jr.JInt(1), l_x])])))
        jr.aset(l_axes, jr.add(l_index, jr.JInt(1)), jr.as_f(jr.call_static("Math", "max_2", [jr.JInt(-1), jr.call_static("Math", "min_2", [jr.JInt(1), l_y])])))
    jr.JNull
}

fn c1_m342__axisvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_stick, l_direction] = jargs
    let l_player = jr.as_i(l_player)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "stickPositions"), "containsKey_1", [l_player]))) {
            True -> {
            jr.ret(jr.as_f(jr.JFloat(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_axes = jr.call(jr.get_field(this, "stickPositions"), "get_1", [l_player])
            let l_index = jr.as_i(case jr.truth(jr.call(jr.JStr("right"), "equalsIgnoreCase_1", [l_stick])) { True -> jr.JInt(2) False -> jr.JInt(0) })
            case jr.truth(jr.call(jr.JStr("horizontal"), "equalsIgnoreCase_1", [l_direction])) {
            True -> {
            jr.ret(jr.as_f(jr.aget(l_axes, l_index)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("vertical"), "equalsIgnoreCase_1", [l_direction])) {
            True -> {
            jr.ret(jr.as_f(jr.aget(l_axes, jr.add(l_index, jr.JInt(1)))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("left"), "equalsIgnoreCase_1", [l_direction])) {
            True -> {
            jr.ret(jr.as_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.neg(jr.aget(l_axes, l_index))])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("right"), "equalsIgnoreCase_1", [l_direction])) {
            True -> {
            jr.ret(jr.as_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.aget(l_axes, l_index)])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("up"), "equalsIgnoreCase_1", [l_direction])) {
            True -> {
            jr.ret(jr.as_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.neg(jr.aget(l_axes, jr.add(l_index, jr.JInt(1))))])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("down"), "equalsIgnoreCase_1", [l_direction])) {
            True -> {
            jr.ret(jr.as_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.aget(l_axes, jr.add(l_index, jr.JInt(1)))])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_f(jr.JFloat(0.0)))
        jr.JNull
    })
}

fn c1_m343__gamepadbutton(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_controller, l_layout, l_button] = jargs
    let l_player = jr.as_i(l_player)
        jr.call(jr.get_field(this, "controllerNames"), "put_2", [l_player, l_controller])
        case jr.truth(jr.not(jr.call(jr.get_field(this, "controllerButtons"), "containsKey_1", [l_player]))) {
            True -> {
            jr.call(jr.get_field(this, "controllerButtons"), "put_2", [l_player, jr.new("HashMap", [])])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.call(jr.get_field(this, "controllerButtons"), "get_1", [l_player]), "put_2", [l_layout, l_button])
    jr.JNull
}

fn c1_m344__disconnectgamepad(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player] = jargs
    let l_player = jr.as_i(l_player)
        jr.call(jr.get_field(this, "lastButtonIds"), "remove_1", [l_player])
        jr.call(jr.get_field(this, "controllerDown"), "remove_1", [l_player])
        jr.call(jr.get_field(this, "controllerPresses"), "remove_1", [l_player])
        jr.call(jr.get_field(this, "controllerReleases"), "remove_1", [l_player])
        jr.call(jr.get_field(this, "heldButtons"), "remove_1", [l_player])
        jr.call(jr.get_field(this, "releasedControllers"), "remove_1", [l_player])
        jr.call(jr.get_field(this, "stickPositions"), "remove_1", [l_player])
        jr.call(jr.get_field(this, "controllerNames"), "remove_1", [l_player])
        jr.call(jr.get_field(this, "controllerButtons"), "remove_1", [l_player])
    jr.JNull
}

fn c1_m345__gamepadtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player] = jargs
    let l_player = jr.as_i(l_player)
    jr.call(jr.get_field(this, "controllerNames"), "getOrDefault_2", [l_player, jr.JStr("")])
}

fn c1_m346__lastgamepadbutton(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_layout] = jargs
    let l_player = jr.as_i(l_player)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "controllerButtons"), "containsKey_1", [l_player]))) {
            True -> {
            jr.ret(jr.JStr(""))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(jr.call(jr.get_field(this, "controllerButtons"), "get_1", [l_player]), "getOrDefault_2", [l_layout, jr.JStr("")]))
        jr.JNull
    })
}

fn c1_m347__updatetextentries(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_entries] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.call(l_entries, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_entry = jr.call(l_entries, "get_1", [jr.get(l_index)])
            case jr.truth(jr.not(jr.get_field(l_entry, "textEntryActive"))) {
                True -> {
                jr.set_field(l_entry, "textEntryActive", jr.JBool(True))
                jr.set_field(l_entry, "textEntryValue", jr.JStr(""))
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.for_each_simple(jr.get_field(this, "pressed"), fn(l_code) { {
                case jr.truth(case jr.truth(jr.eq(l_code, jr.JInt(8))) { True -> jr.not(jr.call(jr.get_field(l_entry, "textEntryValue"), "isEmpty_0", [])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set_field(l_entry, "textEntryValue", jr.call(jr.get_field(l_entry, "textEntryValue"), "substring_2", [jr.JInt(0), jr.sub(jr.call(jr.get_field(l_entry, "textEntryValue"), "length_0", []), jr.JInt(1))]))
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.ge(l_code, jr.JInt(32))) { True -> jr.le(l_code, jr.JInt(126)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.compound(fn() { jr.get_field(l_entry, "textEntryValue") }, fn(jv) { jr.concat(jv, jr.to_c(l_code)) }, fn(jv) { jr.set_field(l_entry, "textEntryValue", jv) })
                    Nil
                }
                    False -> Nil
                }
                }
                Nil
            } })
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m348__key(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_code, l_held] = jargs
    let l_code = jr.as_i(l_code)
        case jr.truth(l_held) {
            True -> {
            case jr.truth(jr.call(jr.get_field(this, "down"), "add_1", [l_code])) {
                True -> {
                jr.call(jr.get_field(this, "pressed"), "add_1", [l_code])
                jr.set_field(this, "lastPressedCode", jr.as_i(l_code))
                jr.set_field(this, "keySeen", jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            case jr.truth(jr.call(jr.get_field(this, "down"), "remove_1", [l_code])) {
                True -> {
                jr.call(jr.get_field(this, "released"), "add_1", [l_code])
                Nil
            }
                False -> Nil
            }
            Nil
        }
        }
    jr.JNull
}

fn c1_m349__justpressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    jr.call(this, "hasKey_2", [jr.get_field(this, "pressed"), l_name])
}

fn c1_m350__held(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    jr.call(this, "hasKey_2", [jr.get_field(this, "down"), l_name])
}

fn c1_m351__anykeypressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.not(jr.call(jr.get_field(this, "down"), "isEmpty_0", []))
}

fn c1_m352__anykeyreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.not(jr.call(jr.get_field(this, "released"), "isEmpty_0", []))
}

fn c1_m353__justreleased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    jr.call(this, "hasKey_2", [jr.get_field(this, "released"), l_name])
}

fn c1_m356__pollsphysicalkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_code] = jargs
    let l_code = jr.as_i(l_code)
    case jr.truth(case jr.truth(jr.eq(l_code, jr.JInt(32))) { True -> jr.get_field(this, "pollsSpace") False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> case jr.truth(jr.eq(l_code, jr.JInt(17))) { True -> jr.get_field(this, "pollsControl") False -> jr.JBool(False) } }
}

fn c1_m357__haskey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_keys, l_name] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(l_name, "length_0", []), jr.JInt(1))) {
            True -> {
            let l_letter = jr.as_c(jr.call_static("Character", "toUpperCase_1", [jr.call(l_name, "charAt_1", [jr.JInt(0)])]))
            case jr.truth(case jr.truth(jr.ge(l_letter, jr.JChar(65))) { True -> jr.le(l_letter, jr.JChar(90)) False -> jr.JBool(False) }) {
                True -> {
                jr.compound(fn() { jr.get_field(this, "polledLetters") }, fn(jv) { jr.bor(jv, jr.shl(jr.JInt(1), jr.sub(l_letter, jr.JChar(65)))) }, fn(jv) { jr.set_field(this, "polledLetters", jv) })
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Add"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.ret(case jr.truth(jr.call(l_keys, "contains_1", [jr.JInt(107)])) { True -> jr.JBool(True) False -> jr.call(l_keys, "contains_1", [jr.JInt(43)]) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Subtract"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.ret(case jr.truth(jr.call(l_keys, "contains_1", [jr.JInt(109)])) { True -> jr.JBool(True) False -> jr.call(l_keys, "contains_1", [jr.JInt(45)]) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.JStr("LShift"), "equalsIgnoreCase_1", [l_name])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("RShift"), "equalsIgnoreCase_1", [l_name]) }) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.JInt(16)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("LControl"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.set_field(this, "pollsControl", jr.JBool(True))
            jr.ret(jr.call(l_keys, "contains_1", [jr.JInt(17)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.JStr("Back"), "equalsIgnoreCase_1", [l_name])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("Backspace"), "equalsIgnoreCase_1", [l_name]) }) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.JInt(8)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.call(l_name, "length_0", []), jr.JInt(4))) { True -> jr.call(l_name, "startsWith_1", [jr.JStr("Num")]) False -> jr.JBool(False) }) { True -> jr.call_static("Character", "isDigit_1", [jr.call(l_name, "charAt_1", [jr.JInt(3)])]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.to_i(jr.call(l_name, "charAt_1", [jr.JInt(3)]))]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.call(l_name, "length_0", []), jr.JInt(7))) { True -> jr.call(l_name, "startsWith_1", [jr.JStr("Numpad")]) False -> jr.JBool(False) }) { True -> jr.call_static("Character", "isDigit_1", [jr.call(l_name, "charAt_1", [jr.JInt(6)])]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.to_i(jr.call(l_name, "charAt_1", [jr.JInt(6)]))]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Escape"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.JInt(27)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Delete"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.JInt(127)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Space"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.set_field(this, "pollsSpace", jr.JBool(True))
            jr.ret(jr.call(l_keys, "contains_1", [jr.JInt(32)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Up"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.get_static("MidpCanvas", "UP")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Down"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.get_static("MidpCanvas", "DOWN")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Left"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.get_static("MidpCanvas", "LEFT")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Right"), "equalsIgnoreCase_1", [l_name])) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.get_static("MidpCanvas", "RIGHT")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("Return"), "equalsIgnoreCase_1", [l_name])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("NumpadReturn"), "equalsIgnoreCase_1", [l_name]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("Fire"), "equalsIgnoreCase_1", [l_name]) }) {
            True -> {
            jr.ret(jr.call(l_keys, "contains_1", [jr.get_static("MidpCanvas", "KEY_NUM0")]))
            Nil
        }
            False -> Nil
        }
            jr.for_each("", l_keys, fn(l_code) { {
            case jr.truth(case jr.truth(jr.eq(jr.call(l_name, "length_0", []), jr.JInt(1))) { True -> jr.eq(jr.call_static("Character", "toLowerCase_1", [jr.to_c(jr.call(l_code, "intValue_0", []))]), jr.call_static("Character", "toLowerCase_1", [jr.call(l_name, "charAt_1", [jr.JInt(0)])])) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.call(l_name, "length_0", []), jr.JInt(1))) { True -> jr.ge(l_code, jr.JInt(32)) False -> jr.JBool(False) }) { True -> jr.le(l_code, jr.JInt(126)) False -> jr.JBool(False) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.try_catch(fn() {
                case jr.truth(case jr.truth(jr.ne(jr.get_field(jr.call_static("ABToGBUtil", "getInstance_0", []), "abCanvas"), jr.JNull)) { True -> jr.call(l_name, "equalsIgnoreCase_1", [jr.call(jr.get_field(jr.call_static("ABToGBUtil", "getInstance_0", []), "abCanvas"), "getKeyName_1", [l_code])]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }, [#(["Exception"], fn(l_unmapped) { {
                Nil
            } })], fn() { Nil })
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m361__beginlinkedpress(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_source_name, l_target_name, l_pointer_id, l_slots, l_source_slot, l_target_slot] = jargs
    let l_pointer_id = jr.as_i(l_pointer_id)
    let l_source_slot = jr.as_i(l_source_slot)
    let l_target_slot = jr.as_i(l_target_slot)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "pressedPoints"), "containsKey_1", [l_pointer_id]))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "touchPoints"), "containsKey_1", [l_pointer_id])) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_sources = jr.new("ArrayList", [])
            jr.call(jr.get_field(this, "variables"), "collect_3", [l_scene, l_source_name, l_sources])
            let l_targets = jr.new("ArrayList", [])
            jr.call(jr.get_field(this, "variables"), "collect_3", [l_scene, l_target_name, l_targets])
            {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_sources, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_source = jr.call(l_sources, "get_1", [jr.get(l_index)])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_source, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.not(jr.call(l_source, "isVisible_0", [])) }) { True -> jr.JBool(True) False -> jr.not(jr.get_field(l_source, "sceneLayerVisible")) }) { True -> jr.JBool(True) False -> jr.not(jr.call(this, "inside_2", [l_source, jr.call(jr.get_field(this, "pressedPoints"), "get_1", [l_pointer_id])])) }) { True -> jr.JBool(True) False -> jr.not(jr.call(this, "inside_2", [l_source, jr.call(jr.get_field(this, "touchPoints"), "get_1", [l_pointer_id])])) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.for_each("", l_targets, fn(l_target) { {
                case jr.truth(case jr.truth(jr.call(l_target, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.not(case jr.truth(jr.call(jr.get_field(l_source, "linkedGDGameLayerList"), "contains_1", [l_target])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(l_target, "linkedGDGameLayerList"), "contains_1", [l_source]) }) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_field(this, "linkedPresses"), "push_1", [jr.new("GDInstructionState$LinkedPress", [l_slots, l_source_slot, l_target_slot, jr.get_field(this, "releasedGroups")])])
                jr.call(jr.get_field(this, "releasedGroups"), "put_2", [l_source_name, l_source])
                jr.call(jr.get_field(this, "releasedGroups"), "put_2", [l_target_name, l_target])
                jr.aset(l_slots, l_source_slot, l_source)
                jr.aset(l_slots, l_target_slot, l_target)
                jr.ret(jr.JBool(True))
                Nil
            } })
            jr.ret(jr.JBool(False))
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m362__endlinkedpress(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_saved = jr.call(jr.get_field(this, "linkedPresses"), "pop_0", [])
        jr.aset(jr.get_field(l_saved, "slots"), jr.get_field(l_saved, "sourceSlot"), jr.get_field(l_saved, "previousSource"))
        jr.aset(jr.get_field(l_saved, "slots"), jr.get_field(l_saved, "targetSlot"), jr.get_field(l_saved, "previousTarget"))
        jr.call(jr.get_field(this, "releasedGroups"), "clear_0", [])
        jr.call(jr.get_field(this, "releasedGroups"), "putAll_1", [jr.get_field(l_saved, "previousPicks")])
    jr.JNull
}

fn c1_m363__pickpressedgroup(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_group, l_button] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "pointerDown_1", [l_button]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.for_each_simple(jr.call(jr.get_field(this, "pressedPoints"), "values_0", []), fn(l_start) { {
            case jr.truth(jr.call(this, "pickGroupAt_5", [l_scene, l_game, l_group, jr.call(l_start, "getX_0", []), jr.call(l_start, "getY_0", [])])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m364__pickgroupat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_group, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_objects = jr.new("ArrayList", [])
        jr.call(jr.get_field(this, "variables"), "collect_3", [l_scene, l_group, l_objects])
        case jr.truth(jr.call(l_objects, "isEmpty_0", [])) {
            True -> {
            jr.call(jr.get_field(this, "variables"), "collect_3", [l_game, l_group, l_objects])
            Nil
        }
            False -> Nil
        }
        let l_rectangles = jr.call_static("RectangleCollisionUtil", "getInstance_0", [])
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_objects, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_any_type = jr.call(l_objects, "get_1", [jr.get(l_index)])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(l_any_type, "isDestroyed_0", []))) { True -> jr.call(this, "layerVisible_1", [jr.get_field(jr.get_field(l_any_type, "gdObject"), "gdLayerName")]) False -> jr.JBool(False) }) { True -> jr.call(l_rectangles, "isInside_6", [jr.call(l_any_type, "getXP_0", []), jr.call(l_any_type, "getYP_0", []), jr.call(l_any_type, "getX2_0", []), jr.call(l_any_type, "getY2_0", []), jr.call(this, "groupCoordinate_3", [l_any_type, l_x, jr.JBool(True)]), jr.call(this, "groupCoordinate_3", [l_any_type, l_y, jr.JBool(False)])]) False -> jr.JBool(False) }) { True -> case jr.truth(jr.not(jr.call(jr.get_field(this, "releasedGroups"), "containsKey_1", [l_group]))) { True -> jr.JBool(True) False -> jr.lt(jr.call(jr.call(jr.get_field(this, "releasedGroups"), "get_1", [l_group]), "getZP_0", []), jr.call(l_any_type, "getZP_0", [])) } False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "releasedGroups"), "put_2", [l_group, l_any_type])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.call(jr.get_field(this, "releasedGroups"), "containsKey_1", [l_group])
}

fn c1_m365__grouppick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group] = jargs
    jr.call(jr.get_field(this, "releasedGroups"), "get_1", [l_group])
}

fn c1_m366__endgrouppick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group] = jargs
        jr.call(jr.get_field(this, "releasedGroups"), "remove_1", [l_group])
    jr.JNull
}

fn c1_m367__deletegrouppick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "releasedGroups"), "containsKey_1", [l_group]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_picked = jr.call(jr.get_field(this, "releasedGroups"), "get_1", [l_group])
            case jr.truth(jr.not(jr.call(l_picked, "isDestroyed_0", []))) {
            True -> {
            jr.call(l_picked, "setDestroyed_1", [jr.JBool(True)])
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m368__pickat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_rectangles = jr.call_static("RectangleCollisionUtil", "getInstance_0", [])
        let l_selected = jr.cell(jr.as_i(jr.JInt(-1)))
        let l_top = jr.cell(jr.as_i(jr.get_static("Integer", "MIN_VALUE")))
        {
            let l_i = jr.cell(jr.as_i(jr.sub(jr.call(l_layers, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(this, "layerVisible_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")])) { True -> case jr.truth(jr.lt(jr.get(l_selected), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.gt(jr.call(l_layer, "getZP_0", []), jr.get(l_top)) } False -> jr.JBool(False) }) { True -> jr.not(jr.call(l_layer, "isDestroyed_0", [])) False -> jr.JBool(False) }) { True -> jr.call(l_rectangles, "isInside_6", [jr.call(l_layer, "getXP_0", []), jr.call(l_layer, "hitTop_0", []), jr.call(l_layer, "getX2_0", []), jr.call(l_layer, "hitBottom_0", []), jr.call(this, "groupCoordinate_3", [l_layer, l_x, jr.JBool(True)]), jr.call(this, "groupCoordinate_3", [l_layer, l_y, jr.JBool(False)])]) False -> jr.JBool(False) }) {
                True -> {
                jr.set(l_selected, jr.as_i(jr.get(l_i)))
                jr.set(l_top, jr.as_i(jr.call(l_layer, "getZP_0", [])))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.as_i(jr.get(l_selected))
}

fn c1_m372__selectedlayers(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_name, l_node] = jargs
    let l_node = jr.as_i(l_node)
        let l_layers = jr.new("ArrayList", [])
        jr.call(jr.get_field(this, "variables"), "collect_3", [l_scene, l_name, l_layers])
        jr.call(jr.call(this, "picks_1", [l_node]), "restrict_1", [l_layers])
    jr.call(l_layers, "toArray_1", [jr.new_array("L", 1, [jr.JInt(0)])])
}

fn c1_m373__picks(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_node] = jargs
    let l_node = jr.as_i(l_node)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "instancePicks"), "containsKey_1", [l_node]))) {
            True -> {
            jr.call(jr.get_field(this, "instancePicks"), "put_2", [l_node, jr.new("GDInstanceSelection", [])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "instancePicks"), "get_1", [l_node])
}

fn c1_m374__ispicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_node, l_layer] = jargs
    let l_node = jr.as_i(l_node)
    jr.call(jr.call(this, "picks_1", [l_node]), "includes_1", [l_layer])
}

fn c1_m375__pickedlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_name, l_node] = jargs
    let l_node = jr.as_i(l_node)
    jr.method(fn() {
            let l_candidates = jr.new("ArrayList", [])
            jr.call(jr.get_field(this, "variables"), "collect_3", [l_scene, l_name, l_candidates])
            jr.for_each_simple(l_candidates, fn(l_layer) { {
            case jr.truth(jr.call(this, "isPicked_2", [l_node, l_layer])) {
                True -> {
                jr.ret(l_layer)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.throw(jr.new("IllegalStateException", [jr.concat(jr.JStr("No selected instance of "), l_name)]))
        jr.JNull
    })
}

fn c1_m376__finishframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "cancelledDrags"), "clear_0", [])
        jr.call(jr.get_field(this, "relativePointer"), "finishFrame_0", [])
        jr.call(jr.get_field(this, "nearestByNode"), "clear_0", [])
        jr.for_each_simple(jr.call(jr.get_field(this, "instancePicks"), "values_0", []), fn(l_selection) { {
            jr.call(l_selection, "reset_0", [])
            Nil
        } })
        jr.set_field(this, "touchStarted", jr.JBool(False))
        jr.call(jr.get_field(this, "touchStarts"), "clear_0", [])
        jr.call(jr.get_field(this, "touchEnds"), "clear_0", [])
        jr.call(jr.get_field(this, "dropped"), "clear_0", [])
        jr.call(jr.get_field(this, "eventNumbers"), "clear_0", [])
        jr.call(jr.get_field(this, "clickStarts"), "clear_0", [])
        jr.call(jr.get_field(this, "clickEnds"), "clear_0", [])
        jr.set_field(this, "clickedObject", jr.JStr(""))
        jr.set_field(this, "resumed", jr.JBool(False))
        jr.call(jr.get_field(this, "pressed"), "clear_0", [])
        jr.call(jr.get_field(this, "released"), "clear_0", [])
        jr.call(jr.get_field(this, "releasedControllers"), "clear_0", [])
        jr.call(jr.get_field(this, "controllerPresses"), "clear_0", [])
        jr.call(jr.get_field(this, "controllerReleases"), "clear_0", [])
        jr.set_field(this, "sceneStarted", jr.JBool(False))
    jr.JNull
}

fn c1_m377__setloopindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key, l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.call(jr.get_field(this, "eventNumbers"), "put_2", [l_key, jr.to_d(l_index)])
    jr.JNull
}

fn c1_m378__eventnumber(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
    jr.as_i(jr.call(jr.call(jr.get_field(this, "eventNumbers"), "getOrDefault_2", [l_key, jr.JDouble(0.0)]), "intValue_0", []))
}

fn c1_m379__structurenumber(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_array, l_index, l_key] = jargs
        let l_path = jr.concat(jr.concat(jr.concat(jr.concat(l_array, jr.JStr("[")), jr.call(this, "eventNumber_1", [l_index])), jr.JStr("].")), l_key)
    jr.as_i(jr.to_i(jr.call_static("Double", "parseDouble_1", [jr.call(jr.get_field(this, "structureStrings"), "getOrDefault_2", [l_path, jr.JStr("0")])])))
}

fn c1_m380__readtext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_expression] = jargs
    jr.call(jr.new("GDInstructionOperands", [l_scene, l_game]), "text_1", [l_expression])
}

fn c1_m381__readcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_expression] = jargs
    jr.as_i(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.call_static("GDRichText", "rgb_1", [jr.call(this, "readText_3", [l_scene, l_game, l_expression])])))
}

fn c1_m382__readnumber(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_expression] = jargs
    jr.as_i(jr.to_i(jr.call(this, "readDecimal_3", [l_scene, l_game, l_expression])))
}

fn c1_m383__readdecimal(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_expression] = jargs
    jr.as_d(jr.call(jr.new("GDInstructionOperands", [l_scene, l_game]), "number_1", [l_expression]))
}

fn c1_m384__repeatextensioncount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_expression, l_argument] = jargs
        let l_operands = jr.new("GDInstructionOperands", [l_scene, l_game])
        let l_args = case jr.truth(jr.call(l_argument, "isEmpty_0", [])) { True -> jr.new_array("L", 1, [jr.JInt(1)]) False -> jr.array_of("L", [jr.JStr(""), jr.call(l_operands, "number_1", [l_argument])]) }
        jr.call(l_expression, "processExtensionParams_4", [l_args, jr.new_array("I", 1, [jr.alen(l_args)]), jr.new_array("J", 1, [jr.alen(l_args)]), jr.new_array("F", 1, [jr.alen(l_args)])])
    jr.as_i(jr.call(jr.call(l_expression, "getReturnValue_0", []), "intValue_0", []))
}

fn c1_m385__repeatcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_expression] = jargs
    jr.as_i(jr.to_i(jr.call(jr.new("GDInstructionOperands", [l_scene, l_game]), "number_1", [l_expression])))
}

fn c1_m387__sinemotion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_behavior, l_x, l_y, l_horizontal, l_vertical, l_speed_x, l_speed_y, l_phase_x, l_phase_y, l_elapsed] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_horizontal = jr.as_d(l_horizontal)
    let l_vertical = jr.as_d(l_vertical)
    let l_speed_x = jr.as_d(l_speed_x)
    let l_speed_y = jr.as_d(l_speed_y)
    let l_phase_x = jr.as_d(l_phase_x)
    let l_phase_y = jr.as_d(l_phase_y)
    let l_elapsed = jr.as_j(l_elapsed)
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.not(jr.call(this, "enabled_2", [l_layer, l_behavior])) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "oscillations"), "containsKey_1", [l_layer]))) {
                True -> {
                let l_initial = case jr.truth(jr.eq(l_x, jr.JDouble(0.0))) { True -> jr.eq(l_y, jr.JDouble(0.0)) False -> jr.JBool(False) }
                jr.call(jr.get_field(this, "oscillations"), "put_2", [l_layer, jr.array_of("D", [case jr.truth(l_initial) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "X_0", []) False -> l_x }, case jr.truth(l_initial) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", []) False -> l_y }, l_phase_x, l_phase_y])])
                Nil
            }
                False -> Nil
            }
            let l_location = jr.call(jr.get_field(this, "oscillations"), "get_1", [l_layer])
            let l_left = jr.as_i(case jr.truth(jr.eq(l_horizontal, jr.JDouble(0.0))) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "X_0", []) False -> jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.aget(l_location, jr.JInt(0)), jr.mul(jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [jr.aget(l_location, jr.JInt(2))])]), l_horizontal))])) })
            let l_top = jr.as_i(case jr.truth(jr.eq(l_vertical, jr.JDouble(0.0))) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", []) False -> jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.aget(l_location, jr.JInt(1)), jr.mul(jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [jr.aget(l_location, jr.JInt(3))])]), l_vertical))])) })
            jr.call(l_layer, "setPosition_3", [l_left, l_top, jr.call(l_layer, "getZP_0", [])])
            jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
            jr.aset(l_location, jr.JInt(2), jr.as_d(jr.rem(jr.add(jr.aget(l_location, jr.JInt(2)), jr.mul(jr.mul(l_speed_x, jr.to_d(l_elapsed)), jr.JDouble(0.001))), jr.JDouble(360.0))))
            jr.aset(l_location, jr.JInt(3), jr.as_d(jr.rem(jr.add(jr.aget(l_location, jr.JInt(3)), jr.mul(jr.mul(l_speed_y, jr.to_d(l_elapsed)), jr.JDouble(0.001))), jr.JDouble(360.0))))
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m388__attached(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_child, l_base] = jargs
    case jr.truth(case jr.truth(jr.call(jr.get_field(this, "attachments"), "containsKey_1", [l_child])) { True -> jr.eq(jr.get_field(jr.call(jr.get_field(this, "attachments"), "get_1", [l_child]), "base"), l_base) False -> jr.JBool(False) }) { True -> jr.not(jr.call(l_base, "isDestroyed_0", [])) False -> jr.JBool(False) }
}

fn c1_m391__stick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_child, l_base] = jargs
        case jr.truth(jr.ne(l_child, l_base)) {
            True -> {
            jr.call(jr.get_field(this, "attachments"), "put_2", [l_child, jr.new("GDInstructionState$Attachment", [l_child, l_base])])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m392__unstick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_child] = jargs
        jr.call(jr.get_field(this, "attachments"), "remove_1", [l_child])
    jr.JNull
}

fn c1_m393__updateattachments(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.not(jr.call(jr.get_field(this, "attachments"), "isEmpty_0", []))) {
            True -> {
            jr.for_each_simple(jr.call(jr.get_field(this, "attachments"), "keySet_0", []), fn(l_child) { {
                let l_attachment = jr.call(jr.get_field(this, "attachments"), "get_1", [l_child])
                case jr.truth(case jr.truth(jr.not(jr.call(l_child, "isDestroyed_0", []))) { True -> jr.not(jr.call(jr.get_field(l_attachment, "base"), "isDestroyed_0", [])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_attachment, "apply_1", [l_child])
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m396__registerplacementdepth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_logical_depth, l_zero_default] = jargs
    let l_logical_depth = jr.as_i(l_logical_depth)
        let l_layer = jr.get_field(l_any_type, "gdLayerName")
        let l_offset = jr.as_i(jr.sub(jr.get_field(l_any_type, "zOrder"), l_logical_depth))
        jr.set_field(l_any_type, "placementDepthBase", jr.as_i(l_offset))
        jr.call(jr.get_field(this, "depthOffsets"), "put_2", [l_layer, l_offset])
        let l_next = jr.as_i(case jr.truth(l_zero_default) { True -> l_offset False -> case jr.truth(jr.eq(jr.get_field(l_any_type, "zOrder"), jr.get_static("Integer", "MAX_VALUE"))) { True -> jr.get_static("Integer", "MAX_VALUE") False -> jr.add(jr.get_field(l_any_type, "zOrder"), jr.JInt(1)) } })
        case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "creationDepths"), "containsKey_1", [l_layer]))) { True -> jr.JBool(True) False -> jr.gt(jr.to_d(l_next), jr.call(jr.get_field(this, "creationDepths"), "get_1", [l_layer])) }) {
            True -> {
            jr.call(jr.get_field(this, "creationDepths"), "put_2", [l_layer, l_next])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m397__layerdepthoffset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_i(jr.call(jr.get_field(this, "depthOffsets"), "getOrDefault_2", [l_layer, case jr.truth(jr.call(l_layer, "isEmpty_0", [])) { True -> jr.JInt(200) False -> jr.JInt(0) }]))
}

fn c1_m398__creationdepth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_i(jr.call(jr.get_field(this, "creationDepths"), "getOrDefault_2", [l_layer, jr.call(this, "layerDepthOffset_1", [l_layer])]))
}

fn c1_m401__sortbyy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_depth = jr.as_i(jr.add(jr.get_field(jr.get_field(l_layer, "gdObject"), "placementDepthBase"), jr.call(l_layer, "getYP_0", [])))
        case jr.truth(jr.ne(l_depth, jr.call(l_layer, "getZP_0", []))) {
            True -> {
            jr.set_field(jr.get_field(l_layer, "gdObject"), "zOrder", jr.as_i(l_depth))
            jr.call(l_layer, "setPosition_3", [jr.call(l_layer, "getXP_0", []), jr.call(l_layer, "getYP_0", []), l_depth])
            jr.call(this, "updateDepth_1", [l_layer])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m402__updatedepth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.get_field(this, "initialDepthChecked"))) {
            True -> {
            jr.set_field(this, "initialDepthPending", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "layerManager"), "update_1", [l_layer])
    jr.JNull
}

fn c1_m403__initializedepthorder(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_count = jr.as_i(jr.call(jr.get_field(this, "layerManager"), "getSize_0", []))
            case jr.truth(jr.eq(l_count, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_previous = jr.cell(jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_count) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.instance_of(jr.call(jr.get_field(this, "layerManager"), "getLayerAt_1", [jr.get(l_i)]), "AllBinaryLayer")) {
                True -> {
                let l_item = jr.call(jr.get_field(this, "layerManager"), "getLayerAt_1", [jr.get(l_i)])
                case jr.truth(jr.gt(jr.call(l_item, "getZP_0", []), jr.get(l_previous))) {
                    True -> {
                    jr.call(jr.get_field(this, "layerManager"), "update_1", [l_item])
                    Nil
                }
                    False -> {
                    jr.set(l_previous, jr.as_i(jr.call(l_item, "getZP_0", [])))
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.set_field(this, "initialDepthChecked", jr.JBool(True))
            jr.set_field(this, "initialDepthPending", jr.JBool(False))
        jr.JNull
    })
}

fn c1_m404__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "shadows"), "isEmpty_0", []))) {
            True -> {
            let l_trails = jr.call(jr.call(jr.get_field(this, "shadows"), "values_0", []), "iterator_0", [])
            jr.while_simple(fn() { jr.call(l_trails, "hasNext_0", []) }, fn() {
                case jr.truth(jr.call(jr.call(l_trails, "next_0", []), "expired_0", [])) {
                    True -> {
                    jr.call(l_trails, "remove_0", [])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.get_field(this, "initialDepthPending")) {
            True -> {
            jr.call(this, "initializeDepthOrder_0", [])
            Nil
        }
            False -> Nil
        }
        jr.call(this, "resumeDueCalls_0", [])
        jr.call(jr.get_field(this, "tweens"), "update_1", [jr.get_field(this, "sceneMillis")])
        jr.call(this, "finishDragReturns_0", [])
        let l_now = jr.as_j(jr.call_static("System", "currentTimeMillis_0", []))
        {
            let l_i = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "fades"), "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
            case jr.truth(jr.call(jr.call(jr.get_field(this, "fades"), "get_1", [jr.get(l_i)]), "step_1", [l_now])) {
                True -> {
                jr.call(jr.get_field(this, "fades"), "remove_1", [jr.get(l_i)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        let l_response = jr.cell(jr.JNull)
        jr.while_simple(fn() { jr.ne(jr.set(l_response, jr.call(jr.get_field(this, "responses"), "poll_0", [])), jr.JNull) }, fn() {
            case jr.truth(jr.eq(jr.get_field(jr.get(l_response), "generation"), jr.get_field(this, "generation"))) {
                True -> {
                jr.call(jr.get_field(this, "variables"), "set_3", [l_scene, jr.get_field(jr.get(l_response), "destination"), jr.get_field(jr.get(l_response), "body")])
                jr.for_each_simple(jr.get_field(jr.get(l_response), "continuation"), fn(l_action) { {
                    jr.call(l_action, "process_0", [])
                    Nil
                } })
                Nil
            }
                False -> Nil
            }
            Nil
        })
    jr.JNull
}

fn c1_m406__channel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game, l_index, l_action, l_volume, l_seconds] = jargs
    let l_index = jr.as_i(l_index)
    let l_volume = jr.as_i(l_volume)
    let l_seconds = jr.as_d(l_seconds)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(jr.JStr("FadeMusicVolume"), "equals_1", [l_action])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("FadeSoundVolume"), "equals_1", [l_action]) }) {
            True -> {
            let l_channels = case jr.truth(jr.call(jr.JStr("FadeSoundVolume"), "equals_1", [l_action])) { True -> jr.get_field(l_game, "soundChannels") False -> jr.get_field(l_game, "musicChannels") }
            case jr.truth(jr.not(jr.call(l_channels, "containsKey_1", [l_index]))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            {
                let l_j = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "fades"), "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_j), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_j) }, fn(jv) { jr.set(l_j, jv) }, -1, True) Nil }, fn() {
                let l_current = jr.call(jr.get_field(this, "fades"), "get_1", [jr.get(l_j)])
                case jr.truth(case jr.truth(jr.eq(jr.get_field(l_current, "channels"), l_channels)) { True -> jr.eq(jr.get_field(l_current, "index"), l_index) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(this, "fades"), "remove_1", [jr.get(l_j)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            let l_fade = jr.new("GDInstructionState$Fade", [l_channels, l_index, l_volume, jr.to_j(jr.mul(l_seconds, jr.JDouble(1000.0)))])
            case jr.truth(jr.not(jr.call(l_fade, "step_1", [jr.call_static("System", "currentTimeMillis_0", [])]))) {
                True -> {
                jr.call(jr.get_field(this, "fades"), "add_1", [l_fade])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_music = case jr.truth(jr.call(jr.JStr("PauseMusicChannel"), "equals_1", [l_action])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("ResumeMusicChannel"), "equals_1", [l_action]) }
            let l_sound = jr.call(case jr.truth(l_music) { True -> jr.get_field(l_game, "musicChannels") False -> jr.get_field(l_game, "soundChannels") }, "get_1", [l_index])
            case jr.truth(jr.eq(l_sound, jr.JNull)) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.JStr("PauseSoundCanal"), "equals_1", [l_action])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("PauseMusicChannel"), "equals_1", [l_action]) }) {
            True -> {
            case jr.truth(jr.not(jr.get_field(l_sound, "paused"))) {
                True -> {
                jr.call(jr.get_field(l_sound, "player"), "stop_0", [])
                jr.set_field(l_sound, "paused", jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> case jr.truth(jr.get_field(l_sound, "paused")) {
            True -> {
            let l_paused_at = jr.as_j(jr.call(jr.get_field(l_sound, "player"), "getMediaTime_0", []))
            case jr.truth(jr.gt(l_paused_at, jr.JLong(0))) {
                True -> {
                jr.call(jr.get_field(l_sound, "player"), "setMediaTime_1", [l_paused_at])
                jr.call(jr.call(jr.get_field(l_sound, "player"), "getPlayerP_0", []), "start_0", [])
                Nil
            }
                False -> {
                jr.call(jr.get_field(l_sound, "player"), "start_0", [])
                Nil
            }
            }
            jr.set_field(l_sound, "paused", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
        }
        jr.JNull
    })
}

fn c1_m407__effects(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "effects"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "effects"), "put_2", [l_layer, jr.new("HashMap", [])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "effects"), "get_1", [l_layer])
}

fn c1_m408__deletestorage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_client] = jargs
        let l_storage_file = jr.new("JSONPersistance", [l_name])
        jr.call(l_storage_file, "loadAll_1", [l_client])
        jr.call(l_storage_file, "deleteAll_1", [l_client])
        jr.call(this, "unloadStorage_1", [l_name])
    jr.JNull
}

fn c1_m409__unloadstorage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.call(jr.get_field(this, "storage"), "remove_1", [l_name])
    jr.JNull
}

fn c1_m410__storevalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_record, l_path, l_value, l_client] = jargs
        let l_parent = jr.cell(l_record)
        let l_begin = jr.cell(jr.as_i(jr.JInt(0)))
        let l_slash = jr.cell(jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(47)])))
        jr.while_simple(fn() { jr.ge(jr.get(l_slash), jr.JInt(0)) }, fn() {
            let l_key = jr.call(l_path, "substring_2", [jr.get(l_begin), jr.get(l_slash)])
            case jr.truth(jr.not(jr.call(jr.get(l_parent), "has_1", [l_key]))) {
                True -> {
                jr.call(jr.get(l_parent), "put_2", [l_key, jr.new("JSONObject", [])])
                Nil
            }
                False -> Nil
            }
            jr.set(l_parent, jr.call(jr.get(l_parent), "getJSONObject_1", [l_key]))
            jr.set(l_begin, jr.as_i(jr.add(jr.get(l_slash), jr.JInt(1))))
            jr.set(l_slash, jr.as_i(jr.call(l_path, "indexOf_2", [jr.JChar(47), jr.get(l_begin)])))
            Nil
        })
        let l_key = jr.call(l_path, "substring_1", [jr.get(l_begin)])
        case jr.truth(case jr.truth(jr.call(jr.get(l_parent), "has_1", [l_key])) { True -> jr.not(jr.instance_of(jr.call(jr.get(l_parent), "get_1", [l_key]), "JSONObject")) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get(l_parent), "put_2", [l_key, l_value])
            Nil
        }
            False -> {
            case jr.truth(jr.not(jr.call(jr.get(l_parent), "has_1", [l_key]))) {
                True -> {
                jr.call(jr.get(l_parent), "put_2", [l_key, jr.new("JSONObject", [])])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.call(jr.get(l_parent), "getJSONObject_1", [l_key]), "put_2", [jr.JStr("value"), l_value])
            Nil
        }
        }
        jr.call(jr.new("JSONPersistance", [l_name]), "save_2", [l_client, jr.call(l_record, "toString_0", [])])
        jr.call(this, "refreshStorage_2", [l_name, l_record])
    jr.JNull
}

fn c1_m411__refreshstorage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_record] = jargs
        case jr.truth(jr.call(jr.get_field(this, "storage"), "containsKey_1", [l_name])) {
            True -> {
            jr.call(jr.get_field(this, "storage"), "put_2", [l_name, l_record])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m412__load(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_client, l_cache] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(l_cache)) { True -> jr.call(jr.get_field(this, "storage"), "containsKey_1", [l_name]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(jr.get_field(this, "storage"), "get_1", [l_name]))
            Nil
        }
            False -> Nil
        }
            let l_persistence = jr.new("JSONPersistance", [l_name])
            jr.call(l_persistence, "loadAll_1", [l_client])
            let l_json = jr.call(l_persistence, "getJSONAsString_0", [])
            let l_result = case jr.truth(jr.call(l_json, "isEmpty_0", [])) { True -> jr.new("JSONObject", []) False -> jr.call(jr.new("JSONTokener", [l_json]), "nextValue_0", []) }
            case jr.truth(l_cache) {
            True -> {
            jr.call(jr.get_field(this, "storage"), "put_2", [l_name, l_result])
            Nil
        }
            False -> Nil
        }
            jr.ret(l_result)
        jr.JNull
    })
}

fn c1_m414__request(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_url, l_body, l_method, l_content_type, l_result, l_error, l_continuation] = jargs
        let l_token = jr.as_i(jr.get_field(this, "generation"))
        let l_worker = jr.new("Thread", [jr.new_with("GDInstructionState$2", this, [#("jc_url", l_url), #("jc_method", l_method), #("jc_contentType", l_content_type), #("jc_body", l_body), #("jc_token", l_token), #("jc_result", l_result), #("jc_continuation", l_continuation), #("jc_error", l_error)], []), jr.JStr("GD request")])
        jr.call(l_worker, "setDaemon_1", [jr.JBool(True)])
        jr.call(l_worker, "start_0", [])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_methods_1(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("cameraZoom_1", ["String"], False, c1_m8__camerazoom), 
            jr.Method("setCameraZoom_2", ["String", "double"], False, c1_m9__setcamerazoom), 
            jr.Method("copyCameraAngle_2", ["String", "String"], False, c1_m11__copycameraangle), 
            jr.Method("cameraLeft_1", ["String"], False, c1_m14__cameraleft), 
            jr.Method("cameraTop_1", ["String"], False, c1_m15__cameratop), 
            jr.Method("installVoiceRecognition_1", ["GDVoiceRecognition"], False, c1_m24__installvoicerecognition), 
            jr.Method("firstMatch_2", ["int", "boolean"], False, c1_m33__firstmatch), 
            jr.Method("booleanArgument_3", ["ObjectArr", "intArr", "int"], False, c1_m36__booleanargument), 
            jr.Method("swipePoint_1", ["String"], False, c1_m42__swipepoint), 
            jr.Method("layerVisible_1", ["String"], False, c1_m54__layervisible), 
            jr.Method("setLayerVisible_2", ["String", "boolean"], False, c1_m55__setlayervisible), 
            jr.Method("initiallyHidden_1", ["String"], False, c1_m56__initiallyhidden), 
            jr.Method("inside_2", ["GDGameLayer", "GPoint"], False, c1_m57__inside), 
            jr.Method("inside_3", ["GDGameLayer", "int", "int"], False, c1_m58__inside), 
            jr.Method("enableBehavior_3", ["GDGameLayer", "String", "boolean"], False, c1_m60__enablebehavior), 
            jr.Method("initializeBombPlayer_6", ["GDGameLayer", "String", "double", "double", "double", "String"], False, c1_m62__initializebombplayer), 
            jr.Method("enabled_2", ["GDGameLayer", "String"], False, c1_m63__enabled), 
            jr.Method("stack_1", ["GDGameLayer"], False, c1_m66__stack), 
            jr.Method("configureFlip_3", ["GDGameLayer", "String", "String"], False, c1_m67__configureflip), 
            jr.Method("flipped_1", ["GDGameLayer"], False, c1_m68__flipped), 
            jr.Method("flip_2", ["GDGameLayer", "boolean"], False, c1_m69__flip), 
            jr.Method("needsSpritePoints_0", [], False, c1_m71__needsspritepoints), 
            jr.Method("registerPoint_5", ["String", "int", "String", "int", "int"], False, c1_m72__registerpoint), 
            jr.Method("registerPoint_7", ["String", "int", "String", "int", "int", "int", "int"], False, c1_m73__registerpoint), 
            jr.Method("hasOffsetOrigin_2", ["GDObject", "String"], False, c1_m74__hasoffsetorigin), 
            jr.Method("spriteWorldPoint_3", ["GDObject", "String", "boolean"], False, c1_m75__spriteworldpoint), 
            jr.Method("pointOffset_4", ["GDGameLayer", "String", "int", "int"], False, c1_m76__pointoffset), 
            jr.Method("pointerDown_1", ["String"], False, c1_m79__pointerdown), 
            jr.Method("pressNumber_0", [], False, c1_m81__pressnumber), 
            jr.Method("touchBeganOnSide_2", ["boolean", "int"], False, c1_m82__touchbeganonside), 
            jr.Method("pointerDown_0", [], False, c1_m83__pointerdown), 
            jr.Method("randomIndex_0", [], False, c1_m85__randomindex), 
            jr.Method("chooseRandom_2", ["BasicArrayList", "int"], False, c1_m86__chooserandom), 
            jr.Method("pressedCenter_3", ["BasicArrayList", "boolean", "int"], False, c1_m87__pressedcenter), 
            jr.Method("startingSelectors_0", [], False, c1_m89__startingselectors), 
            jr.Method("updateSelector_1", ["GDGameLayer"], False, c1_m90__updateselector), 
            jr.Method("pressingAny_1", ["BasicArrayList"], False, c1_m91__pressingany), 
            jr.Method("hasPointerInput_0", [], False, c1_m92__haspointerinput), 
            jr.Method("updateSwitch_2", ["GDGameLayer", "boolean"], False, c1_m97__updateswitch), 
            jr.Method("setSwitch_2", ["GDGameLayer", "boolean"], False, c1_m98__setswitch), 
            jr.Method("checked_1", ["GDGameLayer"], False, c1_m99__checked), 
            jr.Method("justSwitched_2", ["GDGameLayer", "boolean"], False, c1_m100__justswitched), 
            jr.Method("registerTouchStick_3", ["int", "String", "BasicArrayList"], False, c1_m106__registertouchstick), 
            jr.Method("touchStick_3", ["int", "String", "boolean"], False, c1_m107__touchstick), 
            jr.Method("stickPosition_1", ["GDGameLayer"], False, c1_m108__stickposition), 
            jr.Method("joystick_2", ["GDGameLayer", "boolean"], False, c1_m110__joystick), 
            jr.Method("activateJoystick_2", ["GDGameLayer", "GDExtensionObjectList"], False, c1_m111__activatejoystick), 
            jr.Method("pressingX_1", ["GDGameLayer"], False, c1_m112__pressingx), 
            jr.Method("pressedOutside_1", ["GDGameLayer"], False, c1_m113__pressedoutside), 
            jr.Method("pressing_1", ["GDGameLayer"], False, c1_m114__pressing), 
            jr.Method("overPointer_3", ["GDGameLayer", "int", "int"], False, c1_m115__overpointer), 
            jr.Method("hovered_3", ["GDGameLayer", "int", "int"], False, c1_m116__hovered), 
            jr.Method("clickedIndex_1", ["BasicArrayList"], False, c1_m117__clickedindex), 
            jr.Method("updateInputFocus_1", ["GDGameLayer"], False, c1_m118__updateinputfocus), 
            jr.Method("insideChoice_4", ["GDGameLayer", "GPoint", "intArr", "int"], True, c1_m119__insidechoice), 
            jr.Method("dialogCoordinate_2", ["GDGameLayer", "boolean"], False, c1_m121__dialogcoordinate), 
            jr.Method("titleHit_2", ["GDGameLayer", "intArr"], False, c1_m123__titlehit), 
            jr.Method("choiceClicked_2", ["GDGameLayer", "intArr"], False, c1_m124__choiceclicked), 
            jr.Method("hasDialogueClick_0", [], False, c1_m125__hasdialogueclick), 
            jr.Method("clicked_1", ["GDGameLayer"], False, c1_m126__clicked), 
            jr.Method("groupCoordinate_3", ["GDGameLayer", "int", "boolean"], False, c1_m131__groupcoordinate), 
            jr.Method("overNamedObjects_4", ["GDSceneGlobals", "GDGlobals", "String", "GPoint"], False, c1_m132__overnamedobjects), 
            jr.Method("usesGroupCamera_1", ["String"], False, c1_m134__usesgroupcamera), 
            jr.Method("dragCancelled_1", ["GDGameLayer"], False, c1_m143__dragcancelled), ..c1_methods_2(tail)]
}

fn c1_methods_2(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("cancelDrag_3", ["GDGameLayer", "long", "String"], False, c1_m144__canceldrag), 
            jr.Method("finishDragReturns_0", [], False, c1_m145__finishdragreturns), 
            jr.Method("dragging_2", ["GDGameLayer", "String"], False, c1_m146__dragging), 
            jr.Method("dropped_1", ["GDGameLayer"], False, c1_m147__dropped), 
            jr.Method("beginDrag_5", ["int", "BasicArrayList", "String", "double", "double"], False, c1_m148__begindrag), 
            jr.Method("startTouch_2", ["int", "GPoint"], False, c1_m149__starttouch), 
            jr.Method("moveTouch_3", ["int", "GPoint", "boolean"], False, c1_m150__movetouch), 
            jr.Method("updateButton_14", ["GDGameLayer", "String", "String", "String", "String", "String", "String", "String", "long", "long", "int", "String", "int", "int"], False, c1_m151__updatebutton), 
            jr.Method("spawner_1", ["GDGameLayer"], False, c1_m153__spawner), 
            jr.Method("stepLinkedPaths_8", ["BasicArrayList", "String", "long", "double", "double", "boolean", "double", "double"], False, c1_m155__steplinkedpaths), 
            jr.Method("stepTurrets_3", ["BasicArrayList", "String", "long"], False, c1_m156__stepturrets), 
            jr.Method("updateAbilities_1", ["GDGameLayer"], False, c1_m157__updateabilities), 
            jr.Method("updateScroll_1", ["GDGameLayer"], False, c1_m158__updatescroll), 
            jr.Method("pinching_0", [], False, c1_m159__pinching), 
            jr.Method("pinchCenter_2", ["boolean", "String"], False, c1_m160__pinchcenter), 
            jr.Method("startedTouches_0", [], False, c1_m161__startedtouches), 
            jr.Method("hasPointer_1", ["int"], False, c1_m162__haspointer), 
            jr.Method("startedId_1", ["int"], False, c1_m163__startedid), 
            jr.Method("hasTouchEnded_0", [], False, c1_m164__hastouchended), 
            jr.Method("ended_1", ["int"], False, c1_m165__ended), 
            jr.Method("touchCoordinate_2", ["int", "boolean"], False, c1_m166__touchcoordinate), 
            jr.Method("draggingControl_1", ["GDGameLayer"], False, c1_m171__draggingcontrol), 
            jr.Method("hasViewControl_1", ["GDGameLayer"], False, c1_m172__hasviewcontrol), 
            jr.Method("addViewControl_1", ["GDGameLayer"], False, c1_m173__addviewcontrol), 
            jr.Method("controlInput_4", ["int", "GPoint", "boolean", "boolean"], False, c1_m174__controlinput), 
            jr.Method("addStrokeSurface_5", ["GDGameLayer", "int", "int", "int", "int"], False, c1_m181__addstrokesurface), 
            jr.Method("renderStroke_2", ["GDGameLayer", "GDGameLayer"], False, c1_m182__renderstroke), 
            jr.Method("forgetStroke_1", ["GDGameLayer"], False, c1_m183__forgetstroke), 
            jr.Method("strokePixel_2", ["int", "int"], False, c1_m184__strokepixel), 
            jr.Method("channel_3", ["String", "int", "int"], False, c1_m186__channel), 
            jr.Method("addFieldPath_4", ["GDGameLayer", "double", "double", "double"], False, c1_m189__addfieldpath), 
            jr.Method("noise2d_3", ["String", "double", "double"], False, c1_m194__noise2d), 
            jr.Method("setViewRay_6", ["double", "double", "double", "double", "double", "double"], False, c1_m204__setviewray), 
            jr.Method("listenForOrientation_1", ["boolean"], False, c1_m218__listenfororientation), 
            jr.Method("orientationActive_0", [], False, c1_m219__orientationactive), 
            jr.Method("orientationSample_3", ["double", "double", "double"], False, c1_m220__orientationsample), 
            jr.Method("keyboardOrientation_1", ["long"], False, c1_m221__keyboardorientation), 
            jr.Method("orientationAlpha_0", [], False, c1_m222__orientationalpha), 
            jr.Method("orientationBeta_0", [], False, c1_m223__orientationbeta), 
            jr.Method("orientationGamma_0", [], False, c1_m224__orientationgamma), 
            jr.Method("objectTimer_2", ["GDGameLayer", "String"], False, c1_m231__objecttimer), 
            jr.Method("resetObjectTimer_2", ["GDGameLayer", "String"], False, c1_m232__resetobjecttimer), 
            jr.Method("pauseObjectTimer_3", ["GDGameLayer", "String", "boolean"], False, c1_m233__pauseobjecttimer), 
            jr.Method("hasObjectTimer_2", ["GDGameLayer", "String"], False, c1_m234__hasobjecttimer), 
            jr.Method("objectTimerPaused_2", ["GDGameLayer", "String"], False, c1_m235__objecttimerpaused), 
            jr.Method("objectTimerReached_3", ["GDGameLayer", "String", "double"], False, c1_m236__objecttimerreached), 
            jr.Method("readObjectTimer_2", ["GDGameLayer", "String"], False, c1_m237__readobjecttimer), 
            jr.Method("removeObjectTimer_2", ["GDGameLayer", "String"], False, c1_m238__removeobjecttimer), 
            jr.Method("objectSeconds_2", ["GDGameLayer", "String"], False, c1_m239__objectseconds), 
            jr.Method("sceneTime_0", [], False, c1_m241__scenetime), 
            jr.Method("cursorMoving_2", ["int", "int"], False, c1_m247__cursormoving), 
            jr.Method("cursorStill_3", ["int", "int", "double"], False, c1_m248__cursorstill), 
            jr.Method("afterSeconds_2", ["double", "Runnable"], False, c1_m251__afterseconds), 
            jr.Method("afterSeconds_2", ["double", "GDNode"], False, c1_m252__afterseconds), 
            jr.Method("resumeDueCalls_0", [], False, c1_m253__resumeduecalls), 
            jr.Method("removeTimer_1", ["String"], False, c1_m256__removetimer), 
            jr.Method("timerPaused_1", ["String"], False, c1_m257__timerpaused), 
            jr.Method("pauseTimer_2", ["String", "boolean"], False, c1_m258__pausetimer), 
            jr.Method("resetTimer_1", ["String"], False, c1_m259__resettimer), 
            jr.Method("repeatEvery_2", ["String", "double"], False, c1_m260__repeatevery), 
            jr.Method("timerSeconds_1", ["String"], False, c1_m261__timerseconds), 
            jr.Method("recordFrame_1", ["long"], False, c1_m267__recordframe), 
            jr.Method("frameRate_0", [], False, c1_m268__framerate), 
            jr.Method("showFrameRate_3", ["BasicArrayList", "String", "int"], False, c1_m269__showframerate), ..c1_methods_3(tail)]
}

fn c1_methods_3(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("frameIndex_0", [], False, c1_m271__frameindex), 
            jr.Method("beginFrame_1", ["long"], False, c1_m272__beginframe), 
            jr.Method("beginFrame_2", ["long", "int"], False, c1_m273__beginframe), 
            jr.Method("layerDelta_2", ["String", "long"], False, c1_m274__layerdelta), 
            jr.Method("open_0", [], False, c1_m276__open), 
            jr.Method("flash_4", ["GDGameLayer", "String", "String", "double"], False, c1_m285__flash), 
            jr.Method("updateFlash_5", ["GDGameLayer", "String", "String", "double", "long"], False, c1_m286__updateflash), 
            jr.Method("childKeys_2", ["GDSceneGlobals", "String"], False, c1_m287__childkeys), 
            jr.Method("bindNestedChild_5", ["GDSceneGlobals", "String", "String", "String", "String"], False, c1_m288__bindnestedchild), 
            jr.Method("structureKeys_2", ["Object", "StringArr"], False, c1_m289__structurekeys), 
            jr.Method("childCount_2", ["GDSceneGlobals", "String"], False, c1_m290__childcount), 
            jr.Method("bindArrayChild_5", ["GDSceneGlobals", "String", "int", "String", "String"], False, c1_m291__bindarraychild), 
            jr.Method("bindChild_5", ["GDSceneGlobals", "Object", "String", "String", "String"], False, c1_m292__bindchild), 
            jr.Method("hasPhysics_0", [], False, c1_m296__hasphysics), 
            jr.Method("jointConnector_1", ["GDGameLayer"], False, c1_m300__jointconnector), 
            jr.Method("placeExternalLayout_5", ["GDSceneGlobals", "GDGlobals", "GDNode", "String", "String"], False, c1_m301__placeexternallayout), 
            jr.Method("offsetExternalObject_1", ["GDObject"], False, c1_m302__offsetexternalobject), 
            jr.Method("physics_0", [], False, c1_m303__physics), 
            jr.Method("physicsCoordinate_3", ["GDGameLayer", "GPoint", "boolean"], False, c1_m305__physicscoordinate), 
            jr.Method("physicsPress_1", ["GDGameLayer"], False, c1_m306__physicspress), 
            jr.Method("physicsHeld_1", ["int"], False, c1_m307__physicsheld), 
            jr.Method("physicsPointer_4", ["GDGameLayer", "int", "boolean", "boolean"], False, c1_m308__physicspointer), 
            jr.Method("pointerReleased_1", ["String"], False, c1_m309__pointerreleased), 
            jr.Method("followAxis_4", ["double", "double", "double", "long"], True, c1_m310__followaxis), 
            jr.Method("worldImage_1", ["String"], False, c1_m312__worldimage), 
            jr.Method("spriteEffect_6", ["GDGameLayer", "String", "String", "String", "double", "String"], False, c1_m313__spriteeffect), 
            jr.Method("limitFollow_7", ["String", "int", "int", "int", "int", "int", "int"], False, c1_m316__limitfollow), 
            jr.Method("projectedOrigin_2", ["String", "boolean"], False, c1_m317__projectedorigin), 
            jr.Method("follow_12", ["BasicArrayList", "int", "int", "long", "boolean", "boolean", "double", "double", "double", "double", "double", "double"], False, c1_m318__follow), 
            jr.Method("easeView_5", ["String", "double", "double", "double", "double"], False, c1_m319__easeview), 
            jr.Method("centerWorldView_3", ["String", "int", "int"], False, c1_m320__centerworldview), 
            jr.Method("projectView_3", ["String", "int", "int"], False, c1_m321__projectview), 
            jr.Method("reset_0", [], False, c1_m322__reset), 
            jr.Method("polledLetterMask_0", [], False, c1_m326__polledlettermask), 
            jr.Method("lastPressedKey_0", [], False, c1_m327__lastpressedkey), 
            jr.Method("gamepadButtonState_6", ["int", "String", "String", "String", "int", "boolean"], False, c1_m331__gamepadbuttonstate), 
            jr.Method("gamepadCount_0", [], False, c1_m332__gamepadcount), 
            jr.Method("buttonHeld_2", ["int", "String"], False, c1_m333__buttonheld), 
            jr.Method("buttonReleased_2", ["int", "String"], False, c1_m334__buttonreleased), 
            jr.Method("stick_3", ["int", "String", "boolean"], False, c1_m335__stick), 
            jr.Method("anyGamepadButtonReleased_1", ["int"], False, c1_m336__anygamepadbuttonreleased), 
            jr.Method("gamepadJustPressed_2", ["int", "String"], False, c1_m337__gamepadjustpressed), 
            jr.Method("gamepadButton_5", ["int", "String", "String", "String", "int"], False, c1_m339__gamepadbutton), 
            jr.Method("lastButtonId_1", ["int"], False, c1_m340__lastbuttonid), 
            jr.Method("gamepadStick_5", ["int", "String", "boolean", "float", "float"], False, c1_m341__gamepadstick), 
            jr.Method("axisValue_3", ["int", "String", "String"], False, c1_m342__axisvalue), 
            jr.Method("gamepadButton_4", ["int", "String", "String", "String"], False, c1_m343__gamepadbutton), 
            jr.Method("disconnectGamepad_1", ["int"], False, c1_m344__disconnectgamepad), 
            jr.Method("gamepadType_1", ["int"], False, c1_m345__gamepadtype), 
            jr.Method("lastGamepadButton_2", ["int", "String"], False, c1_m346__lastgamepadbutton), 
            jr.Method("updateTextEntries_1", ["BasicArrayList"], False, c1_m347__updatetextentries), 
            jr.Method("key_2", ["int", "boolean"], False, c1_m348__key), 
            jr.Method("justPressed_1", ["String"], False, c1_m349__justpressed), 
            jr.Method("held_1", ["String"], False, c1_m350__held), 
            jr.Method("anyKeyPressed_0", [], False, c1_m351__anykeypressed), 
            jr.Method("anyKeyReleased_0", [], False, c1_m352__anykeyreleased), 
            jr.Method("justReleased_1", ["String"], False, c1_m353__justreleased), 
            jr.Method("pollsPhysicalKey_1", ["int"], False, c1_m356__pollsphysicalkey), 
            jr.Method("hasKey_2", ["HashSet", "String"], False, c1_m357__haskey), 
            jr.Method("beginLinkedPress_7", ["GDSceneGlobals", "String", "String", "int", "GDGameLayerArr", "int", "int"], False, c1_m361__beginlinkedpress), 
            jr.Method("endLinkedPress_0", [], False, c1_m362__endlinkedpress), 
            jr.Method("pickPressedGroup_4", ["GDSceneGlobals", "GDGlobals", "String", "String"], False, c1_m363__pickpressedgroup), 
            jr.Method("pickGroupAt_5", ["GDSceneGlobals", "GDGlobals", "String", "int", "int"], False, c1_m364__pickgroupat), 
            jr.Method("groupPick_1", ["String"], False, c1_m365__grouppick), ..c1_methods_4(tail)]
}

fn c1_methods_4(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("endGroupPick_1", ["String"], False, c1_m366__endgrouppick), 
            jr.Method("deleteGroupPick_1", ["String"], False, c1_m367__deletegrouppick), 
            jr.Method("pickAt_3", ["BasicArrayList", "int", "int"], False, c1_m368__pickat), 
            jr.Method("selectedLayers_3", ["GDSceneGlobals", "String", "int"], False, c1_m372__selectedlayers), 
            jr.Method("picks_1", ["int"], False, c1_m373__picks), 
            jr.Method("isPicked_2", ["int", "GDGameLayer"], False, c1_m374__ispicked), 
            jr.Method("pickedLayer_3", ["GDSceneGlobals", "String", "int"], False, c1_m375__pickedlayer), 
            jr.Method("finishFrame_0", [], False, c1_m376__finishframe), 
            jr.Method("setLoopIndex_2", ["String", "int"], False, c1_m377__setloopindex), 
            jr.Method("eventNumber_1", ["String"], False, c1_m378__eventnumber), 
            jr.Method("structureNumber_3", ["String", "String", "String"], False, c1_m379__structurenumber), 
            jr.Method("readText_3", ["GDSceneGlobals", "GDGlobals", "String"], False, c1_m380__readtext), 
            jr.Method("readColor_3", ["GDSceneGlobals", "GDGlobals", "String"], False, c1_m381__readcolor), 
            jr.Method("readNumber_3", ["GDSceneGlobals", "GDGlobals", "String"], False, c1_m382__readnumber), 
            jr.Method("readDecimal_3", ["GDSceneGlobals", "GDGlobals", "String"], False, c1_m383__readdecimal), 
            jr.Method("repeatExtensionCount_4", ["GDSceneGlobals", "GDGlobals", "GDNode", "String"], False, c1_m384__repeatextensioncount), 
            jr.Method("repeatCount_3", ["GDSceneGlobals", "GDGlobals", "String"], False, c1_m385__repeatcount), 
            jr.Method("sineMotion_11", ["BasicArrayList", "String", "double", "double", "double", "double", "double", "double", "double", "double", "long"], False, c1_m387__sinemotion), 
            jr.Method("attached_2", ["GDGameLayer", "GDGameLayer"], False, c1_m388__attached), 
            jr.Method("stick_2", ["GDGameLayer", "GDGameLayer"], False, c1_m391__stick), 
            jr.Method("unstick_1", ["GDGameLayer"], False, c1_m392__unstick), 
            jr.Method("updateAttachments_0", [], False, c1_m393__updateattachments), 
            jr.Method("registerPlacementDepth_3", ["GDObject", "int", "boolean"], False, c1_m396__registerplacementdepth), 
            jr.Method("layerDepthOffset_1", ["String"], False, c1_m397__layerdepthoffset), 
            jr.Method("creationDepth_1", ["String"], False, c1_m398__creationdepth), 
            jr.Method("sortByY_1", ["GDGameLayer"], False, c1_m401__sortbyy), 
            jr.Method("updateDepth_1", ["GDGameLayer"], False, c1_m402__updatedepth), 
            jr.Method("initializeDepthOrder_0", [], False, c1_m403__initializedepthorder), 
            jr.Method("update_1", ["GDSceneGlobals"], False, c1_m404__update), 
            jr.Method("channel_5", ["GDGlobals", "int", "String", "int", "double"], False, c1_m406__channel), 
            jr.Method("effects_1", ["GDGameLayer"], False, c1_m407__effects), 
            jr.Method("deleteStorage_2", ["String", "AbeClientInformationInterface"], False, c1_m408__deletestorage), 
            jr.Method("unloadStorage_1", ["String"], False, c1_m409__unloadstorage), 
            jr.Method("storeValue_5", ["String", "JSONObject", "String", "Object", "AbeClientInformationInterface"], False, c1_m410__storevalue), 
            jr.Method("refreshStorage_2", ["String", "JSONObject"], False, c1_m411__refreshstorage), 
            jr.Method("load_3", ["String", "AbeClientInformationInterface", "boolean"], False, c1_m412__load), 
            jr.Method("request_7", ["String", "String", "String", "String", "String", "String", "GDNodeArr"], False, c1_m414__request), ..tail]
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDInstructionState",
        "org.allbinary.game.canvas.GDInstructionState",
        "Object",
        [],
        False,
        [#("dialogue", jr.JNull), #("layerManager", jr.JNull), #("variables", jr.JNull), #("quests", jr.JNull), #("layerTimeScale", jr.JNull), #("cameraZooms", jr.JNull), #("dungeonLayers", jr.JNull), #("cameraAngles", jr.JNull), #("cameraX", jr.JNull), #("cameraY", jr.JNull), #("originalColors", jr.JNull), #("effects", jr.JNull), #("storage", jr.JNull), #("down", jr.JNull), #("pressed", jr.JNull), #("released", jr.JNull), #("releasedControllers", jr.JNull), #("voiceRecognition", jr.JNull), #("controllerPresses", jr.JNull), #("controllerReleases", jr.JNull), #("heldButtons", jr.JNull), #("controllerDown", jr.JNull), #("sceneStarted", jr.JBool(False)), #("fades", jr.JNull), #("responses", jr.JNull), #("heldEvents", jr.JNull), #("opened", jr.JBool(False)), #("resumed", jr.JBool(False)), #("touchStarted", jr.JBool(False)), #("attracted", jr.JNull), #("curves", jr.JNull), #("swipe", jr.JNull), #("objectSwipe", jr.JNull), #("touchStarts", jr.JNull), #("touchEnds", jr.JNull), #("layerListMap", jr.JNull), #("touchPoints", jr.JNull), #("structureStrings", jr.JNull), #("clickedObject", jr.JNull), #("pressedPoints", jr.JNull), #("clickStarts", jr.JNull), #("clickEnds", jr.JNull), #("layersVisible", jr.JNull), #("disabledBehaviors", jr.JNull), #("bombCandidates", jr.JNull), #("stacks", jr.JNull), #("flipNames", jr.JNull), #("spritePoints", jr.JNull), #("reflections", jr.JNull), #("pressedButton", jr.JInt(0)), #("pressNumber", jr.JLong(0)), #("randomIndex", jr.JInt(0)), #("selectorStart", jr.JLong(0)), #("switches", jr.JNull), #("previousSwitches", jr.JNull), #("selectedTool", jr.JNull), #("shadows", jr.JNull), #("panelControls", jr.JNull), #("eventForces", jr.JNull), #("joystickPads", jr.JNull), #("stickAngles", jr.JNull), #("touchSticks", jr.JNull), #("idlePoint", jr.JNull), #("dialogs", jr.JNull), #("titleClicks", jr.JNull), #("orbits", jr.JNull), #("sceneFractions", jr.JNull), #("eventNumbers", jr.JNull), #("groupCamera", jr.JBool(False)), #("drags", jr.JNull), #("dropped", jr.JNull), #("dragOrigins", jr.JNull), #("dragReturns", jr.JNull), #("cancelledDrags", jr.JNull), #("spawners", jr.JNull), #("linkMotion", jr.JNull), #("sliderValues", jr.JNull), #("sliderMaximum", jr.JNull), #("viewControls", jr.JNull), #("controlPointers", jr.JNull), #("sampledX", jr.JInt(0)), #("sampledY", jr.JInt(0)), #("sampledColor", jr.JInt(0)), #("sampled", jr.JBool(False)), #("strokeLayers", jr.JNull), #("strokeBackground", jr.JInt(0)), #("displayImageUnavailable", jr.JBool(False)), #("noise", jr.JNull), #("fieldPaths", jr.JNull), #("noiseFrequencies", jr.JNull), #("noiseOctaves", jr.JNull), #("noisePersistence", jr.JNull), #("noiseLacunarity", jr.JNull), #("rayX", jr.JDouble(0.0)), #("rayY", jr.JDouble(0.0)), #("rayZ", jr.JDouble(0.0)), #("rayDX", jr.JDouble(0.0)), #("rayDY", jr.JDouble(0.0)), #("rayDZ", jr.JDouble(0.0)), #("intersectionX", jr.JDouble(0.0)), #("intersectionY", jr.JDouble(0.0)), #("hasViewRay", jr.JBool(False)), #("cameraPitch", jr.JDouble(0.0)), #("cameraYaw", jr.JDouble(0.0)), #("relativePointer", jr.JNull), #("timeScale", jr.JDouble(0.0)), #("dialogueDelta", jr.JDouble(0.0)), #("orientationListening", jr.JBool(False)), #("orientationAvailable", jr.JBool(False)), #("orientationFromDevice", jr.JBool(False)), #("alpha", jr.JDouble(0.0)), #("beta", jr.JDouble(0.0)), #("gamma", jr.JDouble(0.0)), #("saves", jr.JNull), #("flock", jr.JNull), #("vibration", jr.JNull), #("sceneMillis", jr.JLong(0)), #("objectTimers", jr.JNull), #("tweens", jr.JNull), #("cursorSampleFrame", jr.JLong(0)), #("lastCursorMotion", jr.JLong(0)), #("cursorX", jr.JInt(0)), #("cursorY", jr.JInt(0)), #("movedCursor", jr.JBool(False)), #("deferred", jr.JNull), #("timerStarts", jr.JNull), #("pausedTimers", jr.JNull), #("sceneRemainder", jr.JDouble(0.0)), #("layerRemainders", jr.JNull), #("layerDeltas", jr.JNull), #("frameTimes", jr.JNull), #("framesPerSecond", jr.JDouble(0.0)), #("frameIndex", jr.JLong(0)), #("generation", jr.JInt(0)), #("lights", jr.JNull), #("topDown", jr.JNull), #("roomCamera", jr.JNull), #("unitSelection", jr.JNull), #("sliderNumbers", jr.JNull), #("paths", jr.JNull), #("navigation", jr.JNull), #("flashes", jr.JNull), #("platforms", jr.JNull), #("hedgehog", jr.JNull), #("worlds", jr.JNull), #("jointConnectors", jr.JNull), #("externalX", jr.JInt(0)), #("externalY", jr.JInt(0)), #("worldImages", jr.JNull), #("followedViews", jr.JNull), #("followLimits", jr.JNull), #("lastPressedCode", jr.JInt(0)), #("keySeen", jr.JBool(False)), #("polledLetters", jr.JInt(0)), #("controllerNames", jr.JNull), #("controllerButtons", jr.JNull), #("lastButtonIds", jr.JNull), #("stickPositions", jr.JNull), #("pollsSpace", jr.JBool(False)), #("pollsControl", jr.JBool(False)), #("releasedGroups", jr.JNull), #("linkedPresses", jr.JNull), #("nearestByNode", jr.JNull), #("instanceRandom", jr.JNull), #("instancePicks", jr.JNull), #("oscillations", jr.JNull), #("attachments", jr.JNull), #("depthOffsets", jr.JNull), #("creationDepths", jr.JNull), #("initialDepthPending", jr.JBool(False)), #("initialDepthChecked", jr.JBool(False))],
        [#("RETURN_TWEEN", jr.JStr("__CancellableDraggable")), #("orientationSource", jr.JNull), #("NO_PHYSICS_POINTER", jr.JInt(0))],
        c1_methods_1([
            jr.Method("jinit_0", [], False, c1_jinit)]),
        c1_jfields,
        c1_jclinit,
    )
}

// class GDInstructionState$Swipe

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "endFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "layer", jr.JStr(""))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m12__begin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_pointer, l_point, l_now] = jargs
    let l_pointer = jr.as_i(l_pointer)
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
                case jr.truth(case jr.truth(jr.not(jr.get_field(this, "enabled"))) { True -> jr.JBool(True) False -> jr.get_field(this, "active") }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                jr.set_field(this, "active", jr.JBool(True))
                jr.set_field(this, "pointer", jr.as_i(l_pointer))
                jr.set_field(this, "start", l_now)
                jr.set_field(this, "x", jr.as_i(jr.call(l_point, "getX_0", [])))
                jr.set_field(this, "y", jr.as_i(jr.call(l_point, "getY_0", [])))
                jr.set_field(this, "lastX", jr.get_field(this, "x"))
                jr.set_field(this, "lastY", jr.get_field(this, "y"))
        jr.JNull
    })
}

fn c2_m13__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_pointer, l_point, l_ended, l_now, l_frame] = jargs
    let l_pointer = jr.as_i(l_pointer)
    let l_now = jr.as_j(l_now)
    let l_frame = jr.as_j(l_frame)
    jr.method(fn() {
                case jr.truth(case jr.truth(jr.not(jr.get_field(this, "active"))) { True -> jr.JBool(True) False -> jr.ne(l_pointer, jr.get_field(this, "pointer")) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                jr.set_field(this, "lastX", jr.call(l_point, "getX_0", []))
                jr.set_field(this, "lastY", jr.call(l_point, "getY_0", []))
                case jr.truth(l_ended) {
                True -> {
                jr.set_field(this, "active", jr.JBool(False))
                jr.set_field(this, "end", jr.as_j(l_now))
                jr.set_field(this, "endFrame", jr.as_j(l_frame))
                Nil
            }
                False -> Nil
            }
        jr.JNull
    })
}

fn c2_m14__measure(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expression] = jargs
    jr.method(fn() {
                let l_dx = jr.as_i(jr.sub(jr.get_field(this, "lastX"), jr.get_field(this, "x")))
                let l_dy = jr.as_i(jr.sub(jr.get_field(this, "lastY"), jr.get_field(this, "y")))
                let l_length = jr.as_d(jr.call_static("Math", "ceil_1", [jr.call_static("Math", "hypot_2", [l_dx, l_dy])]))
                {
            jr.switch(jr.call(jr.call(jr.call(l_expression, "substring_1", [jr.add(jr.call(l_expression, "lastIndexOf_1", [jr.JChar(58)]), jr.JInt(1))]), "replace_2", [jr.JStr("this.gdUtil."), jr.JStr("")]), "replace_2", [jr.JStr("()"), jr.JStr("")]), [
            #(False, [jr.JStr("StartPointX")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.get_field(this, "x"))))
                Nil
            }),
            #(False, [jr.JStr("StartPointY")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.get_field(this, "y"))))
                Nil
            }),
            #(False, [jr.JStr("EndPointX")], fn() {
                    jr.ret(jr.as_d(jr.get_field(this, "lastX")))
                Nil
            }),
            #(False, [jr.JStr("EndPointY")], fn() {
                    jr.ret(jr.as_d(jr.get_field(this, "lastY")))
                Nil
            }),
            #(False, [jr.JStr("DirectionX")], fn() {
                    jr.ret(jr.as_d(jr.to_d(l_dx)))
                Nil
            }),
            #(False, [jr.JStr("DirectionY")], fn() {
                    jr.ret(jr.as_d(jr.to_d(l_dy)))
                Nil
            }),
            #(False, [jr.JStr("DirectionNormX")], fn() {
                    jr.ret(jr.as_d(case jr.truth(jr.eq(l_length, jr.JDouble(0.0))) { True -> jr.JInt(0) False -> jr.div(jr.to_d(l_dx), l_length) }))
                Nil
            }),
            #(False, [jr.JStr("DirectionNormY")], fn() {
                    jr.ret(jr.as_d(case jr.truth(jr.eq(l_length, jr.JDouble(0.0))) { True -> jr.JInt(0) False -> jr.div(jr.to_d(l_dy), l_length) }))
                Nil
            }),
            #(False, [jr.JStr("Length")], fn() {
                    jr.ret(jr.as_d(l_length))
                Nil
            }),
            #(False, [jr.JStr("Angle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [l_dy, l_dx])])))
                Nil
            }),
            #(True, [], fn() {
                    jr.throw(jr.new("IllegalArgumentException", [l_expression]))
                Nil
            })])
            Nil
            }
        jr.JNull
    })
}

fn c2_m15__average(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_diagonal] = jargs
            let l_index = jr.as_i(jr.call_static("Math", "floorMod_2", [jr.to_i(jr.call_static("Math", "floor_1", [jr.add(jr.div(jr.call(this, "measure_1", [jr.JStr("Angle")]), jr.to_d(case jr.truth(l_diagonal) { True -> jr.JInt(45) False -> jr.JInt(90) })), jr.JDouble(0.5))])), case jr.truth(l_diagonal) { True -> jr.JInt(8) False -> jr.JInt(4) }]))
    case jr.truth(l_diagonal) { True -> jr.aget(jr.array_of("L", [jr.JStr("RIGHT"), jr.JStr("DOWN-RIGHT"), jr.JStr("DOWN"), jr.JStr("DOWN-LEFT"), jr.JStr("LEFT"), jr.JStr("UP-LEFT"), jr.JStr("UP"), jr.JStr("UP-RIGHT")]), l_index) False -> jr.aget(jr.array_of("L", [jr.JStr("RIGHT"), jr.JStr("DOWN"), jr.JStr("LEFT"), jr.JStr("UP")]), l_index) }
}

fn c2_m16__value(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_function, l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
                let l_dx = jr.as_i(jr.sub(jr.get_field(this, "lastX"), jr.get_field(this, "x")))
                let l_dy = jr.as_i(jr.sub(jr.get_field(this, "lastY"), jr.get_field(this, "y")))
                {
            jr.switch(jr.call(jr.call(l_function, "substring_1", [jr.add(jr.call(l_function, "lastIndexOf_1", [jr.JChar(58)]), jr.JInt(1))]), "replace_2", [jr.JStr("this.gdUtil."), jr.JStr("")]), [
            #(False, [jr.JStr("StartX")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.get_field(this, "x"))))
                Nil
            }),
            #(False, [jr.JStr("StartY")], fn() {
                    jr.ret(jr.as_d(jr.to_d(jr.get_field(this, "y"))))
                Nil
            }),
            #(False, [jr.JStr("EndX")], fn() {
                    jr.ret(jr.as_d(case jr.truth(jr.get_field(this, "active")) { True -> jr.JInt(0) False -> jr.get_field(this, "lastX") }))
                Nil
            }),
            #(False, [jr.JStr("EndY")], fn() {
                    jr.ret(jr.as_d(case jr.truth(jr.get_field(this, "active")) { True -> jr.JInt(0) False -> jr.get_field(this, "lastY") }))
                Nil
            }),
            #(False, [jr.JStr("DistanceX")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "abs_1", [l_dx])))
                Nil
            }),
            #(False, [jr.JStr("DistanceY")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "abs_1", [l_dy])))
                Nil
            }),
            #(False, [jr.JStr("Distance")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "sqrt_1", [jr.add(jr.mul(jr.to_d(l_dx), jr.to_d(l_dx)), jr.mul(jr.to_d(l_dy), jr.to_d(l_dy)))])))
                Nil
            }),
            #(False, [jr.JStr("Angle")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [l_dy, l_dx])])))
                Nil
            }),
            #(False, [jr.JStr("Duration")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.sub(case jr.truth(jr.get_field(this, "active")) { True -> l_now False -> jr.get_field(this, "end") }, jr.get_field(this, "start")), jr.JDouble(0.001))))
                Nil
            }),
            #(True, [], fn() {
                    jr.throw(jr.new("IllegalArgumentException", [l_function]))
                Nil
            })])
            Nil
            }
        jr.JNull
    })
}

fn c2_m17__direction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expected] = jargs
            let l_dx = jr.as_i(jr.sub(jr.get_field(this, "lastX"), jr.get_field(this, "x")))
            let l_dy = jr.as_i(jr.sub(jr.get_field(this, "lastY"), jr.get_field(this, "y")))
    jr.call(l_expected, "equals_1", [case jr.truth(jr.gt(jr.call_static("Math", "abs_1", [l_dx]), jr.call_static("Math", "abs_1", [l_dy]))) { True -> case jr.truth(jr.lt(l_dx, jr.JInt(0))) { True -> jr.JStr("Left") False -> jr.JStr("Right") } False -> case jr.truth(jr.lt(l_dy, jr.JInt(0))) { True -> jr.JStr("Up") False -> jr.JStr("Down") } }])
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$Swipe",
        "org.allbinary.game.canvas.GDInstructionState$Swipe",
        "Object",
        [],
        False,
        [#("enabled", jr.JBool(False)), #("active", jr.JBool(False)), #("pointer", jr.JInt(0)), #("start", jr.JLong(0)), #("end", jr.JLong(0)), #("endFrame", jr.JLong(0)), #("x", jr.JInt(0)), #("y", jr.JInt(0)), #("lastX", jr.JInt(0)), #("lastY", jr.JInt(0)), #("layer", jr.JNull)],
        [],
        [
            jr.Method("begin_3", ["int", "GPoint", "long"], False, c2_m12__begin), 
            jr.Method("move_5", ["int", "GPoint", "boolean", "long", "long"], False, c2_m13__move), 
            jr.Method("measure_1", ["String"], False, c2_m14__measure), 
            jr.Method("average_1", ["boolean"], False, c2_m15__average), 
            jr.Method("value_2", ["String", "long"], False, c2_m16__value), 
            jr.Method("direction_1", ["String"], False, c2_m17__direction), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDInstructionState$Orbit

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "offsets", jr.new("WeakHashMap", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m10__animate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_center, l_factory, l_seconds] = jargs
    let l_seconds = jr.as_d(l_seconds)
            let l_children = jr.new("ArrayList", [])
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(l_factory, "instances"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_child = jr.call(jr.get_field(l_factory, "instances"), "get_1", [jr.get(l_index)])
                case jr.truth(case jr.truth(jr.not(jr.call(l_child, "isDestroyed_0", []))) { True -> jr.call(jr.get_field(l_center, "linkedGDGameLayerList"), "contains_1", [l_child]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_children, "add_1", [l_child])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            let l_count = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.get_field(this, "quantity"))]))
            let l_changed = jr.ne(l_count, jr.call(l_children, "size_0", []))
            jr.while_simple(fn() { jr.gt(jr.call(l_children, "size_0", []), l_count) }, fn() {
                let l_removed = jr.call(l_children, "remove_1", [jr.sub(jr.call(l_children, "size_0", []), jr.JInt(1))])
                jr.call(jr.get_field(l_center, "linkedGDGameLayerList"), "remove_1", [l_removed])
                jr.call(jr.get_field(l_removed, "linkedGDGameLayerList"), "remove_1", [l_center])
                jr.call(jr.get_field(this, "offsets"), "remove_1", [l_removed])
                jr.call(l_removed, "setDestroyed_1", [jr.JBool(True)])
                Nil
            })
            jr.while_simple(fn() { jr.lt(jr.call(l_children, "size_0", []), l_count) }, fn() {
                let l_child = jr.call(l_factory, "create_4", [l_state, jr.call(l_center, "getXP_0", []), jr.call(l_center, "getYP_0", []), jr.get_field(jr.get_field(l_center, "gdObject"), "gdLayerName")])
                jr.call(jr.get_field(l_center, "linkedGDGameLayerList"), "add_1", [l_child])
                jr.call(jr.get_field(l_child, "linkedGDGameLayerList"), "add_1", [l_center])
                jr.call(l_children, "add_1", [l_child])
                Nil
            })
            jr.set_field(this, "angle", jr.as_d(jr.rem(jr.add(jr.get_field(this, "angle"), jr.mul(jr.get_field(this, "speed"), l_seconds)), jr.JDouble(360.0))))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_count) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_child = jr.call(l_children, "get_1", [jr.get(l_index)])
                case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "offsets"), "containsKey_1", [l_child]))) { True -> jr.JBool(True) False -> case jr.truth(l_changed) { True -> jr.get_field(this, "fillGap") False -> jr.JBool(False) } }) {
                    True -> {
                    jr.call(jr.get_field(this, "offsets"), "put_2", [l_child, jr.div(jr.mul(jr.JDouble(360.0), jr.to_d(jr.add(jr.get(l_index), jr.JInt(1)))), jr.to_d(l_count))])
                    Nil
                }
                    False -> Nil
                }
                let l_radians = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.add(jr.get_field(this, "angle"), jr.call(jr.get_field(this, "offsets"), "get_1", [l_child]))]))
                let l_x = jr.as_i(jr.add(jr.call(l_center, "getXP_0", []), jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.mul(jr.sub(jr.get_field(jr.get_field(l_center, "gdObject"), "width"), jr.get_field(jr.get_field(l_child, "gdObject"), "width")), jr.JDouble(0.5)), jr.mul(jr.get_field(this, "radiusX"), jr.call_static("Math", "cos_1", [l_radians])))]))))
                let l_y = jr.as_i(jr.add(jr.call(l_center, "getYP_0", []), jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.mul(jr.sub(jr.get_field(jr.get_field(l_center, "gdObject"), "height"), jr.get_field(jr.get_field(l_child, "gdObject"), "height")), jr.JDouble(0.5)), jr.mul(jr.get_field(this, "radiusY"), jr.call_static("Math", "sin_1", [l_radians])))]))))
                let l_z = jr.as_i(jr.add(jr.call(l_center, "getZP_0", []), jr.get_field(this, "depth")))
                let l_reorder = jr.ne(jr.call(l_child, "getZP_0", []), l_z)
                jr.call(l_child, "setPosition_3", [l_x, l_y, l_z])
                jr.set_field(jr.get_field(l_child, "gdObject"), "zOrder", jr.as_i(l_z))
                jr.call(l_child, "updateGDObject_1", [jr.JInt(0)])
                case jr.truth(l_reorder) {
                    True -> {
                    jr.call(l_state, "updateDepth_1", [l_child])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "spin"), jr.JDouble(0.0))) {
                    True -> {
                    jr.call(jr.get_field(l_state, "eventForces"), "rotate_2", [l_child, jr.mul(jr.get_field(this, "spin"), l_seconds)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
    jr.JNull
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$Orbit",
        "org.allbinary.game.canvas.GDInstructionState$Orbit",
        "Object",
        [],
        False,
        [#("quantity", jr.JDouble(0.0)), #("speed", jr.JDouble(0.0)), #("radiusX", jr.JDouble(0.0)), #("radiusY", jr.JDouble(0.0)), #("spin", jr.JDouble(0.0)), #("angle", jr.JDouble(0.0)), #("depth", jr.JInt(0)), #("fillGap", jr.JBool(False)), #("offsets", jr.JNull)],
        [],
        [
            jr.Method("animate_4", ["GDInstructionState", "GDGameLayer", "GDExtensionObjectList", "double"], False, c3_m10__animate), 
            jr.Method("jinit_0", [], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDInstructionState$Drag

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.super_init("Object", this, [])
    c4_jfields(this)
            jr.set_field(this, "layer", l_layer)
            jr.set_field(this, "behavior", l_behavior)
            jr.set_field(this, "offsetX", jr.as_i(jr.sub(l_x, jr.call(l_layer, "getXP_0", []))))
            jr.set_field(this, "offsetY", jr.as_i(jr.sub(l_y, jr.call(l_layer, "getYP_0", []))))
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$Drag",
        "org.allbinary.game.canvas.GDInstructionState$Drag",
        "Object",
        [],
        False,
        [#("layer", jr.JNull), #("behavior", jr.JNull), #("offsetX", jr.JInt(0)), #("offsetY", jr.JInt(0))],
        [],
        [
            jr.Method("jinit_4", ["GDGameLayer", "String", "int", "int"], False, c4_jinit5)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GDInstructionState$DragOrigin

fn c5_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_behavior] = jargs
    jr.super_init("Object", this, [])
    c5_jfields(this)
            jr.set_field(this, "anyType", jr.get_field(l_layer, "gdObject"))
            jr.set_field(this, "behavior", l_behavior)
            jr.set_field(this, "x", jr.as_i(jr.call(l_layer, "getXP_0", [])))
            jr.set_field(this, "y", jr.as_i(jr.call(l_layer, "getYP_0", [])))
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$DragOrigin",
        "org.allbinary.game.canvas.GDInstructionState$DragOrigin",
        "Object",
        [],
        False,
        [#("anyType", jr.JNull), #("behavior", jr.JNull), #("x", jr.JInt(0)), #("y", jr.JInt(0))],
        [],
        [
            jr.Method("jinit_2", ["GDGameLayer", "String"], False, c5_jinit5)],
        c5_jfields,
        c5_jclinit,
    )
}

// class GDInstructionState$OrientationSource

fn c6_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c6_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c6_m1__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_listening] = jargs
    jr.JNull
}

fn c6_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c6_jfields(this)
    this
}

fn c6_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$OrientationSource",
        "org.allbinary.game.canvas.GDInstructionState$OrientationSource",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("update_2", ["GDInstructionState", "boolean"], False, c6_m1__update), 
            jr.Method("jinit_0", [], False, c6_jinit)],
        c6_jfields,
        c6_jclinit,
    )
}

// class GDInstructionState$ObjectTimer

fn c7_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pausedAt", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c7_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c7_m4__elapsed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.as_j(jr.sub(case jr.truth(jr.lt(jr.get_field(this, "pausedAt"), jr.JLong(0))) { True -> l_now False -> jr.get_field(this, "pausedAt") }, jr.get_field(this, "start")))
}

fn c7_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.super_init("Object", this, [])
    c7_jfields(this)
            jr.set_field(this, "start", l_now)
    this
}

fn c7_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$ObjectTimer",
        "org.allbinary.game.canvas.GDInstructionState$ObjectTimer",
        "Object",
        [],
        False,
        [#("start", jr.JLong(0)), #("pausedAt", jr.JLong(0))],
        [],
        [
            jr.Method("elapsed_1", ["long"], False, c7_m4__elapsed), 
            jr.Method("jinit_1", ["long"], False, c7_jinit3)],
        c7_jfields,
        c7_jclinit,
    )
}

// class GDInstructionState$DeferredCall

fn c8_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c8_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c8_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_due, l_action] = jargs
    let l_due = jr.as_j(l_due)
    jr.super_init("Object", this, [])
    c8_jfields(this)
            jr.set_field(this, "due", jr.as_j(l_due))
            jr.set_field(this, "action", l_action)
    this
}

fn c8_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$DeferredCall",
        "org.allbinary.game.canvas.GDInstructionState$DeferredCall",
        "Object",
        [],
        False,
        [#("due", jr.JLong(0)), #("action", jr.JNull)],
        [],
        [
            jr.Method("jinit_2", ["long", "Runnable"], False, c8_jinit3)],
        c8_jfields,
        c8_jclinit,
    )
}

// class GDInstructionState$1

fn c9_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c9_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c9_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
                jr.try_catch(fn() {
                    jr.call(jr.get_field(this, "jc_action"), "process_0", [])
                    Nil
                }, [#(["Exception"], fn(l_failure) { {
                    jr.throw(jr.new("IllegalStateException", [l_failure]))
                    Nil
                } })], fn() { Nil })
    jr.JNull
}

fn c9_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Runnable", this, jargs)
    c9_jfields(this)
    this
}

fn c9_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$1",
        "org.allbinary.game.canvas.GDInstructionState$1",
        "Runnable",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_action", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c9_m1__run), 
            jr.Method("jinit_0", [], False, c9_jinit)],
        c9_jfields,
        c9_jclinit,
    )
}

// class GDInstructionState$LinkedPress

fn c10_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c10_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c10_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_slots, l_source_slot, l_target_slot, l_picks] = jargs
    let l_source_slot = jr.as_i(l_source_slot)
    let l_target_slot = jr.as_i(l_target_slot)
    jr.super_init("Object", this, [])
    c10_jfields(this)
            jr.set_field(this, "slots", l_slots)
            jr.set_field(this, "sourceSlot", jr.as_i(l_source_slot))
            jr.set_field(this, "targetSlot", jr.as_i(l_target_slot))
            jr.set_field(this, "previousSource", jr.aget(l_slots, l_source_slot))
            jr.set_field(this, "previousTarget", jr.aget(l_slots, l_target_slot))
            jr.set_field(this, "previousPicks", jr.new("HashMap", [l_picks]))
    this
}

fn c10_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$LinkedPress",
        "org.allbinary.game.canvas.GDInstructionState$LinkedPress",
        "Object",
        [],
        False,
        [#("slots", jr.JNull), #("sourceSlot", jr.JInt(0)), #("targetSlot", jr.JInt(0)), #("previousSource", jr.JNull), #("previousTarget", jr.JNull), #("previousPicks", jr.JNull)],
        [],
        [
            jr.Method("jinit_4", ["GDGameLayerArr", "int", "int", "HashMap"], False, c10_jinit7)],
        c10_jfields,
        c10_jclinit,
    )
}

// class GDInstructionState$Attachment

fn c11_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c11_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c11_m11__apply(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_child] = jargs
            let l_angle = jr.as_i(jr.to_i(jr.call(jr.get_field(jr.get_field(this, "base"), "gdObject"), "Angle_0", [])))
            let l_radians = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.sub(l_angle, jr.get_field(this, "start"))]))
            let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [l_radians]))
            let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [l_radians]))
            let l_sx = jr.as_f(jr.call_static("Math", "max_2", [jr.JFloat(0.0001), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(jr.get_field(this, "base"), "gdObject"), "scaleX")])]))
            let l_sy = jr.as_f(jr.call_static("Math", "max_2", [jr.JFloat(0.0001), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(jr.get_field(this, "base"), "gdObject"), "scaleY")])]))
            let l_dx = jr.as_d(jr.to_d(jr.div(jr.mul(jr.to_f(jr.get_field(this, "dx")), l_sx), jr.get_field(this, "baseX"))))
            let l_dy = jr.as_d(jr.to_d(jr.div(jr.mul(jr.to_f(jr.get_field(this, "dy")), l_sy), jr.get_field(this, "baseY"))))
            case jr.truth(case jr.truth(jr.ne(l_sx, jr.get_field(this, "lastX"))) { True -> jr.JBool(True) False -> jr.ne(l_sy, jr.get_field(this, "lastY")) }) {
                True -> {
                jr.compound(fn() { jr.get_field(jr.get_field(l_child, "gdObject"), "scaleX") }, fn(jv) { jr.mul(jv, jr.div(l_sx, jr.get_field(this, "lastX"))) }, fn(jv) { jr.set_field(jr.get_field(l_child, "gdObject"), "scaleX", jv) })
                jr.compound(fn() { jr.get_field(jr.get_field(l_child, "gdObject"), "scaleY") }, fn(jv) { jr.mul(jv, jr.div(l_sy, jr.get_field(this, "lastY"))) }, fn(jv) { jr.set_field(jr.get_field(l_child, "gdObject"), "scaleY", jv) })
                jr.call(l_child, "updateSize_0", [])
                jr.set_field(this, "lastX", l_sx)
                jr.set_field(this, "lastY", l_sy)
                Nil
            }
                False -> Nil
            }
            jr.call(l_child, "setPosition_3", [jr.sub(jr.add(jr.call(jr.get_field(jr.get_field(this, "base"), "gdObject"), "CenterX_0", []), jr.to_i(jr.call_static("Math", "round_1", [jr.sub(jr.mul(l_dx, l_cos), jr.mul(l_dy, l_sin))]))), jr.div(jr.get_field(jr.get_field(l_child, "gdObject"), "width"), jr.JInt(2))), jr.sub(jr.add(jr.call(jr.get_field(jr.get_field(this, "base"), "gdObject"), "CenterY_0", []), jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.mul(l_dx, l_sin), jr.mul(l_dy, l_cos))]))), jr.div(jr.get_field(jr.get_field(l_child, "gdObject"), "height"), jr.JInt(2))), jr.call(l_child, "getZP_0", [])])
            jr.call(jr.get_field(l_child, "gdObject"), "setAngle_2", [jr.to_s(jr.add(l_angle, jr.get_field(this, "offset"))), l_child])
            jr.call(l_child, "updateGDObject_1", [jr.JInt(0)])
    jr.JNull
}

fn c11_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_child, l_base] = jargs
    jr.super_init("Object", this, [])
    c11_jfields(this)
            jr.set_field(this, "base", l_base)
            jr.set_field(this, "start", jr.call(jr.get_field(l_base, "gdObject"), "Angle_0", []))
            jr.set_field(this, "baseX", jr.as_f(jr.call_static("Math", "max_2", [jr.JFloat(0.0001), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_base, "gdObject"), "scaleX")])])))
            jr.set_field(this, "baseY", jr.as_f(jr.call_static("Math", "max_2", [jr.JFloat(0.0001), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_base, "gdObject"), "scaleY")])])))
            jr.set_field(this, "lastX", jr.get_field(this, "baseX"))
            jr.set_field(this, "lastY", jr.get_field(this, "baseY"))
            jr.set_field(this, "offset", jr.as_i(jr.sub(jr.call(jr.get_field(l_child, "gdObject"), "Angle_0", []), jr.get_field(this, "start"))))
            jr.set_field(this, "dx", jr.as_i(jr.sub(jr.call(jr.get_field(l_child, "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_base, "gdObject"), "CenterX_0", []))))
            jr.set_field(this, "dy", jr.as_i(jr.sub(jr.call(jr.get_field(l_child, "gdObject"), "CenterY_0", []), jr.call(jr.get_field(l_base, "gdObject"), "CenterY_0", []))))
    this
}

fn c11_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$Attachment",
        "org.allbinary.game.canvas.GDInstructionState$Attachment",
        "Object",
        [],
        False,
        [#("base", jr.JNull), #("dx", jr.JInt(0)), #("dy", jr.JInt(0)), #("start", jr.JInt(0)), #("offset", jr.JInt(0)), #("baseX", jr.JFloat(0.0)), #("baseY", jr.JFloat(0.0)), #("lastX", jr.JFloat(0.0)), #("lastY", jr.JFloat(0.0))],
        [],
        [
            jr.Method("apply_1", ["GDGameLayer"], False, c11_m11__apply), 
            jr.Method("jinit_2", ["GDGameLayer", "GDGameLayer"], False, c11_jinit10)],
        c11_jfields,
        c11_jclinit,
    )
}

// class GDInstructionState$Fade

fn c12_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "start", jr.as_j(jr.call_static("System", "currentTimeMillis_0", [])))
    jr.JNull
}

fn c12_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c12_m9__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
                case jr.truth(jr.ne(jr.call(jr.get_field(this, "channels"), "get_1", [jr.get_field(this, "index")]), jr.get_field(this, "channel"))) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
                let l_ratio = jr.as_d(case jr.truth(jr.le(jr.get_field(this, "duration"), jr.JLong(0))) { True -> jr.JInt(1) False -> jr.call_static("Math", "min_2", [jr.JInt(1), jr.div(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(l_now, jr.get_field(this, "start"))]), jr.to_d(jr.get_field(this, "duration")))]) })
                let l_volume = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(jr.get_field(this, "initial")), jr.mul(jr.to_d(jr.sub(jr.get_field(this, "target"), jr.get_field(this, "initial"))), l_ratio))])))
                jr.call(jr.get_field(this, "channel"), "setVolume_1", [l_volume])
                jr.set_field(jr.get_field(this, "channel"), "volumeFraction", jr.as_d(jr.JDouble(0.0)))
                jr.ret(jr.ge(l_ratio, jr.JDouble(1.0)))
        jr.JNull
    })
}

fn c12_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_channels, l_index, l_target, l_duration] = jargs
    let l_index = jr.as_i(l_index)
    let l_target = jr.as_i(l_target)
    let l_duration = jr.as_j(l_duration)
    jr.super_init("Object", this, [])
    c12_jfields(this)
            jr.set_field(this, "channels", l_channels)
            jr.set_field(this, "index", jr.as_i(l_index))
            jr.set_field(this, "channel", jr.call(l_channels, "get_1", [l_index]))
            jr.set_field(this, "initial", jr.as_i(jr.get_field(jr.get_field(this, "channel"), "volume")))
            jr.set_field(this, "target", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(100), l_target])])))
            jr.set_field(this, "duration", jr.as_j(l_duration))
    this
}

fn c12_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$Fade",
        "org.allbinary.game.canvas.GDInstructionState$Fade",
        "Object",
        [],
        False,
        [#("channels", jr.JNull), #("index", jr.JInt(0)), #("channel", jr.JNull), #("initial", jr.JInt(0)), #("target", jr.JInt(0)), #("start", jr.JLong(0)), #("duration", jr.JLong(0))],
        [],
        [
            jr.Method("step_1", ["long"], False, c12_m9__step), 
            jr.Method("jinit_4", ["HashMap", "int", "int", "long"], False, c12_jinit8)],
        c12_jfields,
        c12_jclinit,
    )
}

// class GDInstructionState$Response

fn c13_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c13_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c13_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_generation, l_destination, l_body, l_continuation] = jargs
    let l_generation = jr.as_i(l_generation)
    jr.super_init("Object", this, [])
    c13_jfields(this)
            jr.set_field(this, "continuation", l_continuation)
            jr.set_field(this, "generation", jr.as_i(l_generation))
            jr.set_field(this, "destination", l_destination)
            jr.set_field(this, "body", l_body)
    this
}

fn c13_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$Response",
        "org.allbinary.game.canvas.GDInstructionState$Response",
        "Object",
        [],
        False,
        [#("generation", jr.JInt(0)), #("destination", jr.JNull), #("body", jr.JNull), #("continuation", jr.JNull)],
        [],
        [
            jr.Method("jinit_4", ["int", "String", "String", "GDNodeArr"], False, c13_jinit5)],
        c13_jfields,
        c13_jclinit,
    )
}

// class GDInstructionState$2

fn c14_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c14_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c14_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
                jr.try_catch(fn() {
                    let l_connection = jr.call(jr.new("URL", [jr.get_field(this, "jc_url")]), "openConnection_0", [])
                    jr.try_catch(fn() {
                        jr.call(l_connection, "setConnectTimeout_1", [jr.JInt(10000)])
                        jr.call(l_connection, "setReadTimeout_1", [jr.JInt(15000)])
                        jr.call(l_connection, "setRequestMethod_1", [case jr.truth(jr.call(jr.get_field(this, "jc_method"), "isEmpty_0", [])) { True -> jr.JStr("GET") False -> jr.get_field(this, "jc_method") }])
                        jr.call(l_connection, "setRequestProperty_2", [jr.JStr("Content-Type"), case jr.truth(jr.call(jr.get_field(this, "jc_contentType"), "isEmpty_0", [])) { True -> jr.JStr("application/x-www-form-urlencoded") False -> jr.get_field(this, "jc_contentType") }])
                        case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "jc_body"), "isEmpty_0", []))) { True -> jr.not(jr.call(jr.JStr("GET"), "equalsIgnoreCase_1", [jr.call(l_connection, "getRequestMethod_0", [])])) False -> jr.JBool(False) }) {
                            True -> {
                            jr.call(l_connection, "setDoOutput_1", [jr.JBool(True)])
                            jr.try_catch(fn() { let l_output = jr.call(l_connection, "getOutputStream_0", [])
                            jr.try_catch(fn() {
                                jr.call(l_output, "write_1", [jr.call(jr.get_field(this, "jc_body"), "getBytes_1", [jr.JStr("UTF-8")])])
                                Nil
                            }, [], fn() { case l_output { jr.JNull -> Nil resource -> { jr.call(resource, "close_0", [])
                            Nil } } }) }, [], fn() { Nil })
                            Nil
                        }
                            False -> Nil
                        }
                        jr.try_catch(fn() { let l_input = jr.call(l_connection, "getInputStream_0", [])
                        jr.try_catch(fn() {
                            let l_data = jr.new("ByteArrayOutputStream", [])
                            let l_buffer = jr.new_array("B", 1, [jr.JInt(4096)])
                            let l_length = jr.cell(jr.as_i(jr.JInt(0)))
                            jr.while_simple(fn() { jr.ne(jr.set(l_length, jr.as_i(jr.call(l_input, "read_1", [l_buffer]))), jr.JInt(-1)) }, fn() {
                                jr.call(l_data, "write_3", [l_buffer, jr.JInt(0), jr.get(l_length)])
                                Nil
                            })
                            jr.call(jr.get_field(jr.outer(this, 1), "responses"), "add_1", [jr.new("GDInstructionState$Response", [jr.get_field(this, "jc_token"), jr.get_field(this, "jc_result"), jr.call(l_data, "toString_1", [jr.JStr("UTF-8")]), jr.get_field(this, "jc_continuation")])])
                            Nil
                        }, [], fn() { case l_input { jr.JNull -> Nil resource -> { jr.call(resource, "close_0", [])
                        Nil } } }) }, [], fn() { Nil })
                        Nil
                    }, [], fn() {
                        jr.call(l_connection, "disconnect_0", [])
                        Nil
                    })
                    Nil
                }, [#(["Exception"], fn(l_problem) { {
                    jr.call(jr.get_field(jr.outer(this, 1), "responses"), "add_1", [jr.new("GDInstructionState$Response", [jr.get_field(this, "jc_token"), jr.get_field(this, "jc_error"), jr.call(l_problem, "toString_0", []), jr.get_field(this, "jc_continuation")])])
                    Nil
                } })], fn() { Nil })
    jr.JNull
}

fn c14_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Runnable", this, jargs)
    c14_jfields(this)
    this
}

fn c14_class() -> jr.Class {
    jr.Class(
        "GDInstructionState$2",
        "org.allbinary.game.canvas.GDInstructionState$2",
        "Runnable",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_url", jr.JNull), #("jc_method", jr.JNull), #("jc_contentType", jr.JNull), #("jc_body", jr.JNull), #("jc_token", jr.JNull), #("jc_result", jr.JNull), #("jc_continuation", jr.JNull), #("jc_error", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c14_m1__run), 
            jr.Method("jinit_0", [], False, c14_jinit)],
        c14_jfields,
        c14_jclinit,
    )
}

