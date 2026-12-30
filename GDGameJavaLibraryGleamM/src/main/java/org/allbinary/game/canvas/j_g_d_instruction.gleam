// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GDInstruction

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "creationBindings", jr.new("ArrayList", []))
    jr.set_field(this, "orbitDefaults", jr.get_static("GDInstruction", "NO_ORBIT"))
    jr.set_field(this, "namedObjects", jr.new("HashMap", []))
    jr.set_field(this, "dungeonImages", jr.new("HashMap", []))
    jr.set_field(this, "sliceImages", jr.new("HashMap", []))
    jr.set_field(this, "recolorImages", jr.get_static("GDInstruction", "NO_RECOLOR_IMAGES"))
    jr.set_field(this, "recolorNames", jr.get_static("GDInstruction", "NO_RECOLOR_NAMES"))
    jr.set_field(this, "targetCollision", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "collisionContext", jr.get_static("GDInstruction", "NO_PICK"))
    jr.set_field(this, "createSource", jr.get_static("GDInstruction", "NO_PICK"))
    jr.set_field(this, "collisionActionOffset", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "choiceBounds", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "choiceName", jr.JStr(""))
    jr.set_field(this, "selectionBoxes", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "floodTiles", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "bubble", jr.get_static("GDChatBubble", "NONE"))
    jr.set_field(this, "bubbleText", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "bubbleInitial", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "resultNode", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "saveBindings", jr.get_static("GDInstruction", "NO_SAVE_BINDINGS"))
    jr.set_field(this, "sceneConditionArguments", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "directoryResult", jr.JStr(""))
    jr.set_field(this, "testerControls", jr.get_static("GDInstruction", "NO_TESTER_CONTROLS"))
    jr.set_field(this, "absorptionSource", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "absorptionTarget", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "numberFilters", jr.new("ArrayList", []))
    jr.set_field(this, "stringFilters", jr.new("ArrayList", []))
    jr.set_field(this, "captionFilters", jr.new("ArrayList", []))
    jr.set_field(this, "behaviorExpressions", jr.new("HashMap", []))
    jr.set_field(this, "behaviorDefaults", jr.get_static("GDInstruction", "NO_DEFAULTS"))
    jr.set_field(this, "healthDefaults", jr.get_static("GDInstruction", "NO_HEALTH_DEFAULTS"))
    jr.set_field(this, "buttonFilter", jr.JStr(""))
    jr.set_field(this, "objectSlot", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "collisionSlot", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "pairFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "cameraPointer", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "spawnTarget", jr.new_array("L", 1, [jr.JInt(1)]))
    jr.set_field(this, "rayMasks", jr.get_static("GDInstruction", "NO_MASKS"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDInstruction", "NO_PICK", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_static("GDInstruction", "NO_ORBIT", jr.new("GDInstructionState$Orbit", []))
    jr.set_static("GDInstruction", "NO_RECOLOR_IMAGES", jr.new_array("L", 2, [jr.JInt(0), jr.JInt(0)]))
    jr.set_static("GDInstruction", "NO_RECOLOR_NAMES", jr.new_array("L", 2, [jr.JInt(0), jr.JInt(0)]))
    jr.set_static("GDInstruction", "NO_SAVE_BINDINGS", jr.new("GDSceneSave$Definition", []))
    jr.set_static("GDInstruction", "NO_TESTER_CONTROLS", jr.new_array("L", 2, [jr.JInt(0), jr.JInt(0)]))
    jr.set_static("GDInstruction", "NO_DEFAULTS", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_static("GDInstruction", "NO_HEALTH_DEFAULTS", jr.new_array("L", 2, [jr.JInt(0), jr.JInt(0)]))
    jr.set_static("GDInstruction", "NO_CONTACT", jr.new_array("D", 1, [jr.JInt(0)]))
    jr.set_static("GDInstruction", "NO_MASKS", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m12__withdungeonobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_image, l_binding] = jargs
        jr.call(jr.get_field(this, "dungeonImages"), "put_2", [l_name, l_image])
    jr.call(this, "withNamedObject_2", [l_name, l_binding])
}

fn c1_m18__withrecolorframes(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_names] = jargs
        jr.set_field(this, "recolorNames", l_names)
    this
}

fn c1_m19__recolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.eq(jr.alen(jr.get_field(this, "recolorImages")), jr.JInt(0))) {
            True -> {
            case jr.truth(jr.eq(jr.alen(jr.get_field(this, "recolorNames")), jr.JInt(0))) {
                True -> {
                jr.throw(jr.new("IllegalStateException", [jr.concat(jr.JStr("Missing Recolorizer frames "), jr.get_field(jr.get_field(l_layer, "gdObject"), "name"))]))
                Nil
            }
                False -> Nil
            }
            let l_images = jr.new_array("L", 2, [jr.alen(jr.get_field(this, "recolorNames"))])
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "recolorNames"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_names = jr.aget(jr.get_field(this, "recolorNames"), jr.get(l_i))
                case jr.truth(jr.eq(jr.alen(l_names), jr.JInt(0))) {
                    True -> {
                    jr.throw(jr.new("IllegalStateException", [jr.concat(jr.JStr("Empty Recolorizer animation "), jr.get(l_i))]))
                    Nil
                }
                    False -> Nil
                }
                jr.aset(l_images, jr.get(l_i), jr.new_array("L", 1, [jr.alen(l_names)]))
                {
                    let l_j = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_j), jr.alen(l_names)) }, fn() { jr.incr(fn() { jr.get(l_j) }, fn(jv) { jr.set(l_j, jv) }, 1, True) Nil }, fn() {
                    jr.aset(jr.aget(l_images, jr.get(l_i)), jr.get(l_j), jr.aget(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "worldImage_1", [jr.aget(l_names, jr.get(l_j))]), jr.JInt(0)))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            jr.set_field(this, "recolorImages", l_images)
            Nil
        }
            False -> Nil
        }
        let l_from = jr.as_i(jr.call_static("GDInstruction", "tintColor_1", [jr.call(this, "s_1", [jr.JInt(2)])]))
        let l_to = jr.as_i(case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(3)]), "contains_1", [jr.JStr("RandomColor::")])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "util"), "Random_1", [jr.JInt(jr.wrap_i(0xffffff))]) False -> jr.call_static("GDInstruction", "tintColor_1", [jr.call(this, "s_1", [jr.JInt(3)])]) })
        jr.set_field(l_layer, "recolorizer", jr.new("GDRecolorizer", [jr.get_field(l_layer, "recolorizer"), jr.get_field(this, "recolorImages"), jr.new("GDRecolorizer$Rule", [l_from, l_to, jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(this, "n_1", [jr.JInt(6)])])]))
    jr.JNull
}

fn c1_m20__withslicesource(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_resource] = jargs
        jr.call(jr.get_field(this, "sliceImages"), "put_2", [l_name, l_resource])
    this
}

fn c1_m21__sliceobjects(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
    jr.method(fn() {
            let l_factory = jr.call(jr.get_field(this, "namedObjects"), "get_1", [jr.call(this, "p_1", [jr.JInt(2)])])
            case jr.truth(jr.eq(l_factory, jr.JNull)) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
            case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_source = jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get_inherited(this, "GDInstruction", "selection")])
            case jr.truth(case jr.truth(jr.eq(l_source, jr.JNull)) { True -> jr.JBool(True) False -> jr.not(jr.call(l_source, "isVisible_0", [])) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_path = jr.call(jr.get_field(this, "sliceImages"), "get_1", [jr.get_field(jr.get_field(l_source, "gdObject"), "name")])
            case jr.truth(case jr.truth(jr.eq(l_path, jr.JNull)) { True -> jr.JBool(True) False -> jr.call(l_path, "isEmpty_0", []) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_image = jr.call_static("GDWorldImage", "load_1", [l_path])
            let l_width = jr.as_i(jr.get_field(jr.get_field(l_source, "gdObject"), "width"))
            let l_height = jr.as_i(jr.get_field(jr.get_field(l_source, "gdObject"), "height"))
            let l_columns = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call(this, "n_1", [jr.JInt(3)]))]))
            let l_rows = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call(this, "n_1", [case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(6)]), "isEmpty_0", [])) { True -> jr.JInt(4) False -> jr.JInt(6) }]))]))
            let l_dx = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Math", "round_1", [jr.div(jr.to_f(l_width), jr.to_f(l_columns))])]))
            let l_dy = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Math", "round_1", [jr.div(jr.to_f(l_height), jr.to_f(l_rows))])]))
            let l_pixels = jr.new_array("I", 1, [jr.mul(jr.call(l_image, "getWidth_0", []), jr.call(l_image, "getHeight_0", []))])
            jr.call(l_image, "getRGB_7", [l_pixels, jr.JInt(0), jr.call(l_image, "getWidth_0", []), jr.JInt(0), jr.JInt(0), jr.call(l_image, "getWidth_0", []), jr.call(l_image, "getHeight_0", [])])
            let l_surface = jr.array_of("L", [jr.new("GDWorldImage", [jr.call_static("MidpImage", "createRGBImage_4", [jr.array_of("I", [jr.JInt(jr.wrap_i(0xffffffff))]), jr.JInt(1), jr.JInt(1), jr.JBool(True)])])])
            let l_created = jr.cell(jr.JBool(False))
            {
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_y), l_height) }, fn() { jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_dy) }, fn(jv) { jr.set(l_y, jv) }) Nil }, fn() {
            let l_h = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(l_height, jr.get(l_y)), l_dy]))
            let l_scan = jr.as_i(jr.mul(jr.div(jr.mul(jr.add(jr.get(l_y), jr.div(l_h, jr.JInt(2))), jr.call(l_image, "getHeight_0", [])), l_height), jr.call(l_image, "getWidth_0", [])))
            {
                let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_x), l_width) }, fn() { jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, l_dx) }, fn(jv) { jr.set(l_x, jv) }) Nil }, fn() {
                let l_w = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(l_width, jr.get(l_x)), l_dx]))
                let l_pixel = jr.as_i(jr.aget(l_pixels, jr.add(l_scan, jr.div(jr.mul(jr.add(jr.get(l_x), jr.div(l_w, jr.JInt(2))), jr.call(l_image, "getWidth_0", [])), l_width))))
                case jr.truth(jr.eq(jr.ushr(l_pixel, jr.JInt(24)), jr.JInt(0))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_part = jr.call(l_factory, "create_4", [jr.get_inherited(this, "GDInstruction", "state"), jr.add(jr.call(jr.get_field(l_source, "gdObject"), "X_0", []), jr.get(l_x)), jr.add(jr.call(jr.get_field(l_source, "gdObject"), "Y_0", []), jr.get(l_y)), jr.get_field(jr.get_field(l_source, "gdObject"), "gdLayerName")])
                jr.call(jr.get_field(l_part, "gdObject"), "updateSize_2", [l_w, l_h])
                jr.call(l_part, "updateSize_0", [])
                jr.set_field(l_part, "worldImage", l_surface)
                jr.set_field(jr.get_field(l_part, "gdObject"), "basicColor", jr.call(jr.get_inherited(this, "GDInstruction", "util"), "createTint_1", [l_pixel]))
                jr.call(l_part, "setBasicColor_1", [jr.get_field(jr.get_field(l_part, "gdObject"), "basicColor")])
                jr.call(jr.get_field(l_part, "linkedGDGameLayerList"), "add_1", [l_source])
                jr.call(jr.get_field(l_source, "linkedGDGameLayerList"), "add_1", [l_part])
                jr.call(this, "pick_2", [l_picked, l_part])
                jr.set(l_created, jr.JBool(True))
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.get(l_created))
        jr.JNull
    })
}

fn c1_m22__withnamedobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_binding] = jargs
        jr.call(jr.get_field(this, "namedObjects"), "put_2", [l_name, l_binding])
    this
}

fn c1_m26__withmaskanchor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        jr.set_field(this, "maskAnchorX", jr.as_d(l_x))
        jr.set_field(this, "maskAnchorY", jr.as_d(l_y))
    this
}

fn c1_m30__withcreatesource(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_context] = jargs
        jr.set_field(this, "createSource", l_context)
    this
}

fn c1_m31__withcollisionactioncontext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_context, l_second_offset] = jargs
    let l_second_offset = jr.as_i(l_second_offset)
        jr.set_field(this, "collisionContext", l_context)
        jr.set_field(this, "collisionActionOffset", jr.as_i(l_second_offset))
    this
}

fn c1_m32__withcollisiontargets(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_node, l_context] = jargs
    let l_node = jr.as_i(l_node)
        jr.set_field(this, "targetCollision", jr.as_i(l_node))
        jr.set_field(this, "collisionContext", l_context)
    this
}

fn c1_m35__withchoices(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_bounds] = jargs
        jr.set_field(this, "choiceName", l_name)
        jr.set_field(this, "choiceBounds", l_bounds)
    this
}

fn c1_m39__withdrawingstyle(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "drawingStyle", jr.JBool(True))
    this
}

fn c1_m40__withselectionbox(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_binding, l_color] = jargs
    let l_color = jr.as_i(l_color)
        jr.set_field(this, "selectionBoxes", jr.array_of("L", [l_binding]))
        jr.set_field(this, "boxColor", jr.as_i(l_color))
    this
}

fn c1_m41__gridcell(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_snap = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TileMapTools::SnapOnTile")])
            let l_remove = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TileMapTools::RemoveTileAtObject")])
            let l_cursor_index = jr.as_i(case jr.truth(case jr.truth(l_snap) { True -> jr.JBool(True) False -> l_remove }) { True -> jr.JInt(1) False -> jr.JInt(3) })
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [l_cursor_index]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_maps = jr.new("ArrayList", [])
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.add(l_cursor_index, jr.JInt(1))]), l_maps])
            case jr.truth(case jr.truth(jr.call(l_maps, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", []) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_map = jr.call(l_maps, "get_1", [jr.JInt(0)])
            let l_cursor = jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get_inherited(this, "GDInstruction", "selection")])
            let l_cell = jr.as_i(jr.call(jr.get_field(l_map, "grid"), "at_2", [l_map, l_cursor]))
            case jr.truth(l_snap) {
            True -> {
            jr.call(jr.get_field(l_map, "grid"), "snap_3", [l_map, l_cursor, l_cell])
            Nil
        }
            False -> case jr.truth(l_remove) {
            True -> {
            jr.call(jr.get_field(l_map, "grid"), "set_3", [l_map, l_cell, jr.JInt(-1)])
            Nil
        }
            False -> case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TileMapTools::TileIdAtObject")])) {
            True -> {
            jr.ret(jr.ne(jr.get_field(this, "inverted"), case jr.truth(jr.ge(l_cell, jr.JInt(0))) { True -> jr.call(this, "matches_2", [jr.call(jr.get_field(l_map, "grid"), "id_1", [l_cell]), jr.JInt(1)]) False -> jr.JBool(False) }))
            Nil
        }
            False -> {
            jr.call(jr.get_field(l_map, "grid"), "set_3", [l_map, l_cell, jr.to_i(jr.call(this, "adjusted_2", [jr.call(jr.get_field(l_map, "grid"), "id_1", [l_cell]), jr.JInt(1)]))])
            Nil
        }
        }
        }
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m44__withmotionsetting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_initial] = jargs
    let l_initial = jr.as_d(l_initial)
        jr.set_field(this, "initialMotionSetting", jr.as_d(l_initial))
    this
}

fn c1_m46__withroomview(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "roomView", jr.JBool(True))
    this
}

fn c1_m47__withfloodtiles(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tiles] = jargs
        jr.set_field(this, "floodTiles", jr.array_of("L", [l_tiles]))
    this
}

fn c1_m51__withbubbletext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_binding, l_initial] = jargs
        let l_count = jr.as_i(jr.alen(jr.get_field(this, "bubbleText")))
        let l_labels = jr.new_array("L", 1, [jr.add(l_count, jr.JInt(1))])
        let l_initial_values = jr.new_array("L", 1, [jr.add(l_count, jr.JInt(1))])
        jr.call_static("System", "arraycopy_5", [jr.get_field(this, "bubbleText"), jr.JInt(0), l_labels, jr.JInt(0), l_count])
        jr.call_static("System", "arraycopy_5", [jr.get_field(this, "bubbleInitial"), jr.JInt(0), l_initial_values, jr.JInt(0), l_count])
        jr.aset(l_labels, l_count, l_binding)
        jr.aset(l_initial_values, l_count, l_initial)
        jr.set_field(this, "bubbleText", l_labels)
        jr.set_field(this, "bubbleInitial", l_initial_values)
    this
}

fn c1_m52__withbubblecolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_background, l_tag] = jargs
        jr.set_field(this, "bubble", jr.new("GDChatBubble", [l_background, l_tag]))
    this
}

fn c1_m53__bubblestring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            case jr.truth(jr.ge(l_index, jr.alen(jr.get_field(this, "bubbleText")))) {
            True -> {
            jr.ret(jr.JStr(""))
            Nil
        }
            False -> Nil
        }
            let l_label = jr.aget(jr.get_field(this, "bubbleText"), l_index)
            case jr.truth(jr.eq(jr.call(jr.get_field(l_label, "instances"), "size_0", []), jr.JInt(0))) {
            True -> {
            let l_layer = jr.call(l_label, "create_4", [jr.get_inherited(this, "GDInstruction", "state"), jr.JInt(0), jr.JInt(0), jr.call(this, "s_1", [jr.JInt(5)])])
            jr.call(l_layer, "setText_1", [jr.aget(jr.get_field(this, "bubbleInitial"), l_index)])
            Nil
        }
            False -> Nil
        }
            let l_layer = jr.call(jr.get_field(l_label, "instances"), "get_1", [jr.JInt(0)])
            case jr.truth(jr.eq(l_index, jr.JInt(0))) {
            True -> {
            jr.set_field(l_layer, "chatBubble", jr.get_field(this, "bubble"))
            Nil
        }
            False -> {
            jr.call(jr.get_field(this, "bubble"), "nameLayer_1", [l_layer])
            jr.call(jr.get_field(l_layer, "gdObject"), "setX_1", [jr.sub(jr.neg(jr.get_field(jr.get_field(l_layer, "gdObject"), "width")), jr.JInt(32))])
            jr.call(l_layer, "updatePosition_0", [])
            Nil
        }
        }
            jr.ret(jr.call(l_layer, "Text_0", []))
        jr.JNull
    })
}

fn c1_m54__withsatellite(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_binding] = jargs
        jr.call(jr.get_field(this, "creationBindings"), "add_1", [l_binding])
    this
}

fn c1_m55__withorbit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_quantity, l_speed, l_radius_x, l_radius_y, l_spin, l_offset, l_depth, l_fill_gap] = jargs
    let l_quantity = jr.as_d(l_quantity)
    let l_speed = jr.as_d(l_speed)
    let l_radius_x = jr.as_d(l_radius_x)
    let l_radius_y = jr.as_d(l_radius_y)
    let l_spin = jr.as_d(l_spin)
    let l_offset = jr.as_d(l_offset)
    let l_depth = jr.as_d(l_depth)
        let l_defaults = jr.new("GDInstructionState$Orbit", [])
        jr.set_field(l_defaults, "quantity", jr.as_d(l_quantity))
        jr.set_field(l_defaults, "speed", jr.as_d(l_speed))
        jr.set_field(l_defaults, "radiusX", jr.as_d(l_radius_x))
        jr.set_field(l_defaults, "radiusY", jr.as_d(l_radius_y))
        jr.set_field(l_defaults, "spin", jr.as_d(l_spin))
        jr.set_field(l_defaults, "angle", jr.as_d(l_offset))
        jr.set_field(l_defaults, "depth", jr.as_i(jr.to_i(l_depth)))
        jr.set_field(l_defaults, "fillGap", l_fill_gap)
        jr.set_field(this, "orbitDefaults", l_defaults)
    this
}

fn c1_m56__orbit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "orbits"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "orbits"), "put_2", [l_layer, jr.new("HashMap", [])])
            Nil
        }
            False -> Nil
        }
        let l_behaviors = jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "orbits"), "get_1", [l_layer])
        let l_name = jr.call(this, "p_1", [jr.JInt(1)])
        case jr.truth(jr.not(jr.call(l_behaviors, "containsKey_1", [l_name]))) {
            True -> {
            let l_defaults = jr.get_field(this, "orbitDefaults")
            let l_initial = jr.new("GDInstructionState$Orbit", [])
            jr.set_field(l_initial, "quantity", jr.as_d(jr.get_field(l_defaults, "quantity")))
            jr.set_field(l_initial, "speed", jr.as_d(jr.get_field(l_defaults, "speed")))
            jr.set_field(l_initial, "radiusX", jr.as_d(jr.get_field(l_defaults, "radiusX")))
            jr.set_field(l_initial, "radiusY", jr.as_d(jr.get_field(l_defaults, "radiusY")))
            jr.set_field(l_initial, "spin", jr.as_d(jr.get_field(l_defaults, "spin")))
            jr.set_field(l_initial, "angle", jr.as_d(jr.get_field(l_defaults, "angle")))
            jr.set_field(l_initial, "depth", jr.as_i(jr.get_field(l_defaults, "depth")))
            jr.set_field(l_initial, "fillGap", jr.get_field(l_defaults, "fillGap"))
            jr.call(l_behaviors, "put_2", [l_name, l_initial])
            Nil
        }
            False -> Nil
        }
        let l_orbit = jr.call(l_behaviors, "get_1", [l_name])
        {
        jr.switch(jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))]), [
        #(False, [jr.JStr("SetRadiusX")], fn() {
                jr.set_field(l_orbit, "radiusX", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(l_orbit, "radiusX"), jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetRadiusY")], fn() {
                jr.set_field(l_orbit, "radiusY", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(l_orbit, "radiusY"), jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetQuantity")], fn() {
                jr.set_field(l_orbit, "quantity", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(l_orbit, "quantity"), jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetOrbitAngularSpeed")], fn() {
                jr.set_field(l_orbit, "speed", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(l_orbit, "speed"), jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetSpiningSpeed")], fn() {
                jr.set_field(l_orbit, "spin", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(l_orbit, "spin"), jr.JInt(2)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AnimateOrbitingObjects")], fn() {
                case jr.truth(jr.not(jr.call(jr.get_field(this, "creationBindings"), "isEmpty_0", []))) {
                    True -> {
                    jr.call(l_orbit, "animate_4", [jr.get_inherited(this, "GDInstruction", "state"), l_layer, jr.call(jr.get_field(this, "creationBindings"), "get_1", [jr.JInt(0)]), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "TimeDelta_0", [])])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalArgumentException", [jr.get_field(this, "type")]))
            Nil
        })])
        Nil
        }
    jr.JNull
}

fn c1_m57__withjoystick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_binding] = jargs
        jr.call(jr.get_field(this, "creationBindings"), "add_1", [l_binding])
    this
}

fn c1_m58__withpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.set_inherited(this, "GDInstruction", "pointOffsetX", l_x)
        jr.set_inherited(this, "GDInstruction", "pointOffsetY", l_y)
    this
}

fn c1_m60__withinstancefilters(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_output_node, l_inputs] = jargs
    let l_output_node = jr.as_i(l_output_node)
        case jr.truth(jr.ge(l_output_node, jr.JInt(0))) {
            True -> {
            jr.set_field(this, "resultNode", jr.as_i(l_output_node))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.eq(jr.alen(jr.get_inherited(this, "GDInstruction", "instanceFilters")), jr.JInt(0))) {
            True -> {
            jr.set_inherited(this, "GDInstruction", "instanceFilters", l_inputs)
            Nil
        }
            False -> case jr.truth(jr.gt(jr.alen(l_inputs), jr.JInt(0))) {
            True -> {
            let l_combined = jr.new_array("I", 1, [jr.add(jr.alen(jr.get_inherited(this, "GDInstruction", "instanceFilters")), jr.alen(l_inputs))])
            jr.call_static("System", "arraycopy_5", [jr.get_inherited(this, "GDInstruction", "instanceFilters"), jr.JInt(0), l_combined, jr.JInt(0), jr.alen(jr.get_inherited(this, "GDInstruction", "instanceFilters"))])
            jr.call_static("System", "arraycopy_5", [l_inputs, jr.JInt(0), l_combined, jr.alen(jr.get_inherited(this, "GDInstruction", "instanceFilters")), jr.alen(l_inputs)])
            jr.set_inherited(this, "GDInstruction", "instanceFilters", l_combined)
            Nil
        }
            False -> Nil
        }
        }
    this
}

fn c1_m61__withpositionfilter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_target, l_horizontal, l_op, l_threshold, l_inverted] = jargs
        jr.call_inherited(this, "GDInstruction", "addPositionFilter_5", [l_target, l_horizontal, l_op, l_threshold, l_inverted])
    this
}

fn c1_m62__parametercount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.alen(jr.get_field(this, "parameters")))
}

fn c1_m63__p(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_value = case jr.truth(jr.lt(l_index, jr.alen(jr.get_field(this, "parameters")))) { True -> jr.aget(jr.get_field(this, "parameters"), l_index) False -> jr.JStr("") }
            case jr.truth(case jr.truth(jr.call(l_value, "isEmpty_0", [])) { True -> jr.lt(l_index, jr.alen(jr.get_field(this, "behaviorDefaults"))) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.aget(jr.get_field(this, "behaviorDefaults"), l_index))
            Nil
        }
            False -> Nil
        }
            jr.ret(l_value)
        jr.JNull
    })
}

fn c1_m64__n(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_d(jr.call_inherited(this, "GDInstruction", "number_1", [jr.call(this, "p_1", [l_index])]))
}

fn c1_m65__s(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_expression = jr.call(this, "p_1", [l_index])
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("ObjectVarToJSON(")])) { True -> jr.JBool(True) False -> jr.call(l_expression, "startsWith_1", [jr.JStr("this.gdUtil.ObjectVarToJSON(")]) }) { True -> jr.call(l_expression, "endsWith_1", [jr.JStr(")")]) False -> jr.JBool(False) }) {
            True -> {
            let l_comma = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(44)]))
            case jr.truth(jr.gt(l_comma, jr.JInt(0))) {
                True -> {
                let l_source = jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(l_expression, "substring_2", [jr.add(jr.call(l_expression, "indexOf_1", [jr.JChar(40)]), jr.JInt(1)), l_comma])])
                let l_path = jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(l_expression, "substring_2", [jr.add(l_comma, jr.JInt(1)), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(1))])])
                let l_layers = jr.new("ArrayList", [])
                jr.call_inherited(this, "GDInstruction", "collect_2", [l_source, l_layers])
                case jr.truth(jr.call(l_layers, "isEmpty_0", [])) {
                    True -> {
                    jr.ret(jr.JStr(""))
                    Nil
                }
                    False -> Nil
                }
                let l_any_type = jr.get_field(jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [l_layers]), "gdObject")
                case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_any_type, l_path]))) {
                    True -> {
                    jr.ret(jr.JStr(""))
                    Nil
                }
                    False -> Nil
                }
                let l_wrapper = jr.new("JSONArray", [])
                jr.call(l_wrapper, "put_1", [jr.call(this, "storageJson_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_any_type, l_path])])])
                let l_encoded = jr.call(l_wrapper, "toString_0", [])
                jr.ret(jr.call(l_encoded, "substring_2", [jr.JInt(1), jr.sub(jr.call(l_encoded, "length_0", []), jr.JInt(1))]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call_inherited(this, "GDInstruction", "text_1", [l_expression]))
        jr.JNull
    })
}

fn c1_m66__executeawaited(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_continuation] = jargs
        jr.call(jr.get_inherited(this, "GDInstruction", "state"), "request_7", [jr.call(this, "s_1", [jr.JInt(0)]), jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "s_1", [jr.JInt(3)]), jr.call(this, "p_1", [jr.JInt(4)]), jr.call(this, "p_1", [jr.JInt(5)]), l_continuation])
    jr.JBool(True)
}

fn c1_m67__execute(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(this, "execute_2", [jr.JInt(-1), jr.get_static("GDInstruction", "NO_PICK")])
}

fn c1_m68__executeindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "execute_2", [l_index, jr.get_static("GDInstruction", "NO_PICK")])
}

fn c1_m69__executepicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
    jr.call(this, "execute_2", [jr.JInt(-1), l_picked])
}

fn c1_m70__executelinksource(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked, l_slot] = jargs
    let l_slot = jr.as_i(l_slot)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_slot, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(l_slot, jr.alen(l_picked)) }) { True -> jr.JBool(True) False -> jr.eq(jr.aget(l_picked, l_slot), jr.JNull) }) { True -> jr.JBool(True) False -> jr.call(jr.aget(l_picked, l_slot), "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(this, "execute_2", [jr.JInt(-1), jr.array_of("L", [jr.aget(l_picked, l_slot)])]))
        jr.JNull
    })
}

fn c1_m71__linkcreated(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_created, l_source] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_created, jr.JNull)) { True -> jr.JBool(True) False -> jr.eq(l_source, jr.JNull) }) { True -> jr.JBool(True) False -> jr.call(l_created, "isDestroyed_0", []) }) { True -> jr.JBool(True) False -> jr.call(l_source, "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call_static("GDInstruction", "link_2", [l_created, l_source])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m72__scalecreatedtext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_created] = jargs
        jr.set_inherited(this, "GDInstruction", "context", jr.get_static("GDInstruction", "NO_PICK"))
        jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "clear_0", [])
        jr.for_each_simple(l_created, fn(l_layer) { {
            case jr.truth(case jr.truth(jr.ne(l_layer, jr.JNull)) { True -> jr.not(jr.call(l_layer, "isDestroyed_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "add_1", [l_layer])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        {
            jr.set_inherited(this, "GDInstruction", "selected", jr.JInt(0))
            jr.for_simple(fn() { jr.lt(jr.get_inherited(this, "GDInstruction", "selected"), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get_inherited(this, "GDInstruction", "selected") }, fn(jv) { jr.set_inherited(this, "GDInstruction", "selected", jv) }, 1, True) Nil }, fn() {
            jr.call(this, "change_1", [jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get_inherited(this, "GDInstruction", "selected")])])
            Nil
        })
            Nil
        }
    jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", []))
}

fn c1_m73__executeextension(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_names, l_objects, l_ints, l_longs, l_floats] = jargs
    jr.method(fn() {
            jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "clear_0", [])
            let l_first = jr.as_i(case jr.truth(case jr.truth(jr.gt(jr.alen(l_names), jr.JInt(0))) { True -> jr.call(jr.aget(l_names, jr.JInt(0)), "isEmpty_0", []) False -> jr.JBool(False) }) { True -> jr.JInt(1) False -> jr.JInt(0) })
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("BuiltinAsync::ResolveAsyncEventsFunction")])) {
            True -> {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_first, jr.JInt(1))) { True -> jr.ne(l_objects, jr.JNull) False -> jr.JBool(False) }) { True -> jr.gt(jr.alen(l_objects), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.instance_of(jr.aget(l_objects, jr.JInt(0)), "Runnable") False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.aget(l_objects, jr.JInt(0)), "run_0", [])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(l_first))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_names)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_objects, jr.JNull)) { True -> jr.lt(jr.get(l_i), jr.alen(l_objects)) False -> jr.JBool(False) }) { True -> jr.ne(jr.aget(l_objects, jr.get(l_i)), jr.JNull) False -> jr.JBool(False) }) {
                True -> {
                let l_argument = jr.aget(l_objects, jr.get(l_i))
                case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CopyArgumentToVariable2")])) { True -> jr.call(jr.call(l_argument, "getClass_0", []), "isArray_0", []) False -> jr.JBool(False) }) {
                    True -> {
                    let l_length = jr.as_i(jr.call_static("Array", "getLength_1", [l_argument]))
                    let l_copy = jr.call_static("Array", "newInstance_2", [jr.call(jr.call(l_argument, "getClass_0", []), "getComponentType_0", []), l_length])
                    jr.call_static("System", "arraycopy_5", [l_argument, jr.JInt(0), l_copy, jr.JInt(0), l_length])
                    jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "put_2", [jr.aget(l_names, jr.get(l_i)), l_copy])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "put_2", [jr.aget(l_names, jr.get(l_i)), l_argument])
                    Nil
                }
                }
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.ne(l_ints, jr.JNull)) { True -> jr.lt(jr.get(l_i), jr.alen(l_ints)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "put_2", [jr.aget(l_names, jr.get(l_i)), jr.aget(l_ints, jr.get(l_i))])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.ne(l_floats, jr.JNull)) { True -> jr.lt(jr.get(l_i), jr.alen(l_floats)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "put_2", [jr.aget(l_names, jr.get(l_i)), jr.aget(l_floats, jr.get(l_i))])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.ne(l_longs, jr.JNull)) { True -> jr.lt(jr.get(l_i), jr.alen(l_longs)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "put_2", [jr.aget(l_names, jr.get(l_i)), jr.aget(l_longs, jr.get(l_i))])
                Nil
            }
                False -> Nil
            }
            }
            }
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.call(this, "execute_0", []))
        jr.JNull
    })
}

fn c1_m74__storagepicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_client, l_layers] = jargs
    jr.method(fn() {
            jr.set_inherited(this, "GDInstruction", "context", l_layers)
            jr.try_catch(fn() {
            jr.ret(jr.call(this, "storage_1", [l_client]))
            Nil
        }, [], fn() {
            jr.set_inherited(this, "GDInstruction", "context", jr.get_static("GDInstruction", "NO_PICK"))
            Nil
        })
        jr.JNull
    })
}

fn c1_m75__storageexists(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_client] = jargs
    jr.call(this, "storagePicked_2", [l_client, jr.get_static("GDInstruction", "NO_PICK")])
}

fn c1_m78__withsavedvariable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_global] = jargs
        case jr.truth(jr.eq(jr.get_field(this, "saveBindings"), jr.get_static("GDInstruction", "NO_SAVE_BINDINGS"))) {
            True -> {
            jr.set_field(this, "saveBindings", jr.new("GDSceneSave$Definition", []))
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "saveBindings"), "variable_2", [l_name, l_global])
    this
}

fn c1_m79__withsavedsprite(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_factory, l_standard, l_profiles] = jargs
        case jr.truth(jr.eq(jr.get_field(this, "saveBindings"), jr.get_static("GDInstruction", "NO_SAVE_BINDINGS"))) {
            True -> {
            jr.set_field(this, "saveBindings", jr.new("GDSceneSave$Definition", []))
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "saveBindings"), "anyType_4", [l_name, l_factory, l_standard, l_profiles])
    this
}

fn c1_m80__storage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_client] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(jr.JStr("SaveState::CreateGameSaveStateInStorage"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("SaveState::RestoreGameSaveStateFromStorage"), "equals_1", [jr.get_field(this, "type")]) }) {
            True -> {
            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "saves"), "run_8", [jr.get_inherited(this, "GDInstruction", "state"), jr.get_inherited(this, "GDInstruction", "scene"), jr.get_inherited(this, "GDInstruction", "game"), jr.get_field(this, "saveBindings"), jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), jr.call(jr.JStr("SaveState::CreateGameSaveStateInStorage"), "equals_1", [jr.get_field(this, "type")]), l_client])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("DeleteFichier"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "deleteStorage_2", [jr.call(this, "s_1", [jr.JInt(0)]), l_client])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            let l_cache = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("LoadFile")])
            let l_record = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "load_3", [jr.call(this, "s_1", [jr.JInt(0)]), l_client, l_cache])
            case jr.truth(jr.call(jr.JStr("GroupExists"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            let l_current = jr.cell(l_record)
            let l_key = jr.cell(jr.call(this, "s_1", [jr.JInt(1)]))
            jr.while_simple(fn() { jr.not(jr.call(jr.get(l_current), "has_1", [jr.get(l_key)])) }, fn() {
                let l_split = jr.as_i(jr.call(jr.get(l_key), "indexOf_1", [jr.JChar(47)]))
                case jr.truth(jr.lt(l_split, jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l_group = jr.call(jr.get(l_key), "substring_2", [jr.JInt(0), l_split])
                case jr.truth(case jr.truth(jr.not(jr.call(jr.get(l_current), "has_1", [l_group]))) { True -> jr.JBool(True) False -> jr.not(jr.instance_of(jr.call(jr.get(l_current), "get_1", [l_group]), "JSONObject")) }) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_current, jr.call(jr.get(l_current), "getJSONObject_1", [l_group]))
                jr.set(l_key, jr.call(jr.get(l_key), "substring_1", [jr.add(l_split, jr.JInt(1))]))
                Nil
            })
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("EcrireFichierExp"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "storeValue_5", [jr.call(this, "s_1", [jr.JInt(0)]), l_record, jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)]), l_client])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("EcrireFichierTxt"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            let l_text = jr.call(this, "p_1", [jr.JInt(2)])
            let l_serialized = jr.cell(jr.JNull)
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_text, "startsWith_1", [jr.JStr("ToJSON(")])) { True -> jr.JBool(True) False -> jr.call(l_text, "startsWith_1", [jr.JStr("this.gdUtil.ToJSON(")]) }) { True -> jr.call(l_text, "endsWith_1", [jr.JStr(")")]) False -> jr.JBool(False) }) {
                True -> {
                let l_path = jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(l_text, "substring_2", [jr.add(jr.call(l_text, "indexOf_1", [jr.JChar(40)]), jr.JInt(1)), jr.sub(jr.call(l_text, "length_0", []), jr.JInt(1))])])
                jr.set(l_serialized, jr.call(jr.call(this, "storageJson_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_path]), l_path])]), "toString_0", []))
                Nil
            }
                False -> {
                jr.set(l_serialized, jr.call(this, "s_1", [jr.JInt(2)]))
                Nil
            }
            }
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "storeValue_5", [jr.call(this, "s_1", [jr.JInt(0)]), l_record, jr.call(this, "s_1", [jr.JInt(1)]), jr.get(l_serialized), l_client])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(case jr.truth(l_cache) { True -> jr.JBool(True) False -> jr.call(this, "readNumber_2", [l_record, jr.call(this, "s_1", [jr.JInt(1)])]) })
        jr.JNull
    })
}

fn c1_m81__storagejson(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_value, jr.JNull)) {
            True -> {
            jr.ret(jr.JInt(0))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_value, "Map")) {
            True -> {
            let l_fields = jr.new("JSONObject", [])
            jr.for_each_simple(jr.call(l_value, "entrySet_0", []), fn(l_entry) { {
                jr.call(l_fields, "put_2", [jr.call(jr.call(l_entry, "getKey_0", []), "toString_0", []), jr.call(this, "storageJson_1", [jr.call(l_entry, "getValue_0", [])])])
                Nil
            } })
            jr.ret(l_fields)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.call(l_value, "getClass_0", []), "isArray_0", [])) {
            True -> {
            let l_items = jr.new("JSONArray", [])
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call_static("Array", "getLength_1", [l_value])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.call(l_items, "put_1", [jr.call(this, "storageJson_1", [jr.call_static("Array", "get_2", [l_value, jr.get(l_index)])])])
                Nil
            })
                Nil
            }
            jr.ret(l_items)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_value, "GDStructure")) {
            True -> {
            let l_fields = jr.new("JSONObject", [])
            jr.for_each("", jr.call(jr.call(l_value, "getClass_0", []), "getDeclaredFields_0", []), fn(l_field) { {
                let l_key = jr.call(l_field, "getName_0", [])
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call_static("Modifier", "isPublic_1", [jr.call(l_field, "getModifiers_0", [])]))) { True -> jr.JBool(True) False -> jr.call_static("Modifier", "isStatic_1", [jr.call(l_field, "getModifiers_0", [])]) }) { True -> jr.JBool(True) False -> jr.call(l_field, "isSynthetic_0", []) }) { True -> jr.JBool(True) False -> case jr.truth(jr.call(l_key, "endsWith_1", [jr.JStr("Index")])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_value, jr.call(l_key, "substring_2", [jr.JInt(0), jr.sub(jr.call(l_key, "length_0", []), jr.JInt(5))])]) False -> jr.JBool(False) } }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.not(jr.call(l_key, "endsWith_1", [jr.JStr("JSONObject")]))) { True -> jr.not(jr.call(l_key, "endsWith_1", [jr.JStr("JSONArray")])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_fields, "put_2", [l_key, jr.call(this, "storageJson_1", [jr.call(l_field, "get_1", [l_value])])])
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            jr.for_each_simple(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "structureKeys_2", [l_value, jr.new_array("L", 1, [jr.JInt(0)])]), fn(l_member) { {
                case jr.truth(jr.not(jr.call(l_fields, "has_1", [l_member]))) {
                    True -> {
                    jr.call(l_fields, "put_2", [l_member, jr.call(this, "storageJson_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_value, l_member])])])
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            jr.ret(l_fields)
            Nil
        }
            False -> Nil
        }
            jr.ret(l_value)
        jr.JNull
    })
}

fn c1_m82__readnumber(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_record, l_path] = jargs
    jr.method(fn() {
            let l_current = jr.cell(l_record)
            let l_key = jr.cell(l_path)
            jr.while_simple(fn() { jr.not(jr.call(jr.get(l_current), "has_1", [jr.get(l_key)])) }, fn() {
            let l_slash = jr.as_i(jr.call(jr.get(l_key), "indexOf_1", [jr.JChar(47)]))
            case jr.truth(jr.lt(l_slash, jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            let l_segment = jr.call(jr.get(l_key), "substring_2", [jr.JInt(0), l_slash])
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get(l_current), "has_1", [l_segment]))) { True -> jr.JBool(True) False -> jr.not(jr.instance_of(jr.call(jr.get(l_current), "get_1", [l_segment]), "JSONObject")) }) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            jr.set(l_current, jr.call(jr.get(l_current), "getJSONObject_1", [l_segment]))
            jr.set(l_key, jr.call(jr.get(l_key), "substring_1", [jr.add(l_slash, jr.JInt(1))]))
            Nil
        })
            case jr.truth(jr.instance_of(jr.call(jr.get(l_current), "get_1", [jr.get(l_key)]), "JSONObject")) {
            True -> {
            jr.set(l_current, jr.call(jr.get(l_current), "getJSONObject_1", [jr.get(l_key)]))
            jr.set(l_key, jr.JStr("value"))
            case jr.truth(jr.not(jr.call(jr.get(l_current), "has_1", [jr.get(l_key)]))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_value = jr.call(jr.get(l_current), "get_1", [jr.get(l_key)])
            case jr.truth(case jr.truth(jr.call(jr.JStr("ReadStringFromStorage"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("LireFichierTxt"), "equals_1", [jr.get_field(this, "type")]) }) {
            True -> {
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.call_inherited(this, "GDInstruction", "owner_1", [jr.call(this, "p_1", [jr.JInt(3)])]), jr.call(this, "p_1", [jr.JInt(3)]), jr.call(l_value, "toString_0", [])])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.not(jr.instance_of(l_value, "Number"))) { True -> jr.not(jr.instance_of(l_value, "String")) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_number = jr.cell(jr.as_d(jr.JDouble(0.0)))
            jr.try_catch(fn() {
            jr.set(l_number, jr.as_d(jr.call_static("Double", "parseDouble_1", [jr.call(l_value, "toString_0", [])])))
            Nil
        }, [#(["NumberFormatException"], fn(l_invalid) { {
            jr.ret(jr.JBool(False))
            Nil
        } })], fn() { Nil })
            case jr.truth(case jr.truth(jr.call_static("Double", "isNaN_1", [jr.get(l_number)])) { True -> jr.JBool(True) False -> jr.call_static("Double", "isInfinite_1", [jr.get(l_number)]) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.call(this, "p_1", [jr.JInt(3)]), jr.get(l_number)])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m83__copyvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source] = jargs
    jr.method(fn() {
            case jr.truth(jr.instance_of(l_source, "Map")) {
            True -> {
            let l_result = jr.new("HashMap", [])
            let l_values = l_source
            jr.for_each_simple(jr.call(l_values, "keySet_0", []), fn(l_key) { {
                jr.call(l_result, "put_2", [jr.call(l_key, "toString_0", []), jr.call_static("GDInstruction", "copyValue_1", [jr.call(l_values, "get_1", [l_key])])])
                Nil
            } })
            jr.ret(l_result)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_source, "ArrayList")) {
            True -> {
            let l_copy = jr.new("ArrayList", [])
            jr.for_each_simple(l_source, fn(l_child) { {
                jr.call(l_copy, "add_1", [jr.call_static("GDInstruction", "copyValue_1", [l_child])])
                Nil
            } })
            jr.ret(l_copy)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.call(l_source, "getClass_0", []), "isArray_0", [])) {
            True -> {
            let l_length = jr.as_i(jr.call_static("Array", "getLength_1", [l_source]))
            let l_component = jr.call(jr.call(l_source, "getClass_0", []), "getComponentType_0", [])
            let l_copy = jr.call_static("Array", "newInstance_2", [l_component, l_length])
            case jr.truth(jr.call(l_component, "isPrimitive_0", [])) {
                True -> {
                jr.call_static("System", "arraycopy_5", [l_source, jr.JInt(0), l_copy, jr.JInt(0), l_length])
                Nil
            }
                False -> {
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), l_length) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    let l_child = jr.call_static("Array", "get_2", [l_source, jr.get(l_i)])
                    case jr.truth(jr.ne(l_child, jr.JNull)) {
                        True -> {
                        jr.call_static("Array", "set_3", [l_copy, jr.get(l_i), jr.call_static("GDInstruction", "copyValue_1", [l_child])])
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
            }
            jr.ret(l_copy)
            Nil
        }
            False -> Nil
        }
            jr.ret(l_source)
        jr.JNull
    })
}

fn c1_m84__copytoargument(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_argument, l_source] = jargs
    jr.method(fn() {
            let l_target = jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "get_1", [jr.call_static("GDInstructionOperands", "unquote_1", [l_argument])])
            case jr.truth(jr.eq(l_target, jr.JNull)) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_owner = case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CopyVariableToArgument")])) { True -> jr.get_inherited(this, "GDInstruction", "scene") False -> jr.call_inherited(this, "GDInstruction", "owner_1", [l_source]) }
            case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_owner, l_source]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_copy = jr.call_static("GDInstruction", "copyValue_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_owner, l_source])])
            case jr.truth(jr.instance_of(l_target, "String")) {
            True -> {
            let l_path = l_target
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_path]), l_path, l_copy])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.instance_of(l_target, "Map")) { True -> jr.instance_of(l_copy, "Map") False -> jr.JBool(False) }) {
            True -> {
            let l_destination = l_target
            jr.call(l_destination, "clear_0", [])
            jr.call(l_destination, "putAll_1", [l_copy])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.instance_of(l_target, "ArrayList")) { True -> jr.instance_of(l_copy, "ArrayList") False -> jr.JBool(False) }) {
            True -> {
            let l_destination = l_target
            jr.call(l_destination, "clear_0", [])
            jr.call(l_destination, "addAll_1", [l_copy])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.call(l_target, "getClass_0", []), jr.call(l_copy, "getClass_0", []))) { True -> jr.call(jr.call(l_target, "getClass_0", []), "isArray_0", []) False -> jr.JBool(False) }) { True -> jr.eq(jr.call_static("Array", "getLength_1", [l_target]), jr.call_static("Array", "getLength_1", [l_copy])) False -> jr.JBool(False) }) {
            True -> {
            jr.call_static("System", "arraycopy_5", [l_copy, jr.JInt(0), l_target, jr.JInt(0), jr.call_static("Array", "getLength_1", [l_copy])])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m85__adjusted(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original] = jargs
    let l_original = jr.as_d(l_original)
    jr.as_d(jr.call(this, "adjusted_2", [l_original, jr.JInt(2)]))
}

fn c1_m86__adjusted(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original, l_operator] = jargs
    let l_original = jr.as_d(l_original)
    let l_operator = jr.as_i(l_operator)
    jr.method(fn() {
            let l_delta = jr.as_d(jr.call(this, "n_1", [jr.add(l_operator, jr.JInt(1))]))
            {
        jr.switch(jr.call(this, "p_1", [l_operator]), [
        #(False, [jr.JStr("+")], fn() {
                jr.ret(jr.as_d(jr.add(l_original, l_delta)))
            Nil
        }),
        #(False, [jr.JStr("-")], fn() {
                jr.ret(jr.as_d(jr.sub(l_original, l_delta)))
            Nil
        }),
        #(False, [jr.JStr("*")], fn() {
                jr.ret(jr.as_d(jr.mul(l_original, l_delta)))
            Nil
        }),
        #(False, [jr.JStr("/")], fn() {
                jr.ret(jr.as_d(case jr.truth(jr.eq(l_delta, jr.JDouble(0.0))) { True -> l_original False -> jr.div(l_original, l_delta) }))
            Nil
        }),
        #(False, [jr.JStr("=")], fn() {
                jr.ret(jr.as_d(l_delta))
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Audio operator "), jr.call(this, "p_1", [l_operator]))]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m87__adjustaudiochannel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_index = jr.as_i(jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])))
            let l_channel = jr.call(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("ModPlayingOffsetSoundChannel"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("SetSoundChannelPitch"), "equals_1", [jr.get_field(this, "type")]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("SetSoundChannelVolume"), "equals_1", [jr.get_field(this, "type")]) }) { True -> jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "soundChannels") False -> jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "musicChannels") }, "get_1", [l_index])
            case jr.truth(jr.eq(l_channel, jr.JNull)) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.JStr("ModPitchMusicChannel"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("SetSoundChannelPitch"), "equals_1", [jr.get_field(this, "type")]) }) {
            True -> {
            jr.call_static("GDGlobals", "applyPitch_2", [jr.get_field(l_channel, "player"), jr.call(this, "adjusted_1", [jr.call_static("GDGlobals", "pitch_1", [l_channel])])])
            Nil
        }
            False -> case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("ModPlayingOffset")])) {
            True -> {
            let l_position = jr.as_d(jr.call(this, "adjusted_1", [jr.div(jr.call(jr.get_field(l_channel, "player"), "getMediaTime_0", []), jr.JDouble(1000000.0))]))
            jr.call(jr.get_field(l_channel, "player"), "setMediaTime_1", [jr.to_j(jr.mul(jr.call_static("Math", "max_2", [jr.JInt(0), l_position]), jr.JInt(1000000)))])
            Nil
        }
            False -> {
            let l_music = l_channel
            let l_volume = jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(100), jr.call(this, "adjusted_1", [jr.add(jr.to_d(jr.get_field(l_music, "volume")), jr.get_field(l_music, "volumeFraction"))])])]))
            let l_rounded = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [l_volume])))
            case jr.truth(jr.ne(l_rounded, jr.get_field(l_music, "volume"))) {
                True -> {
                jr.call(l_music, "setVolume_1", [l_rounded])
                Nil
            }
                False -> Nil
            }
            jr.set_field(l_music, "volume", jr.as_i(l_rounded))
            jr.set_field(l_music, "volumeFraction", jr.as_d(jr.sub(l_volume, jr.to_d(l_rounded))))
            Nil
        }
        }
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m88__toggle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path] = jargs
        jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [l_owner, l_path, jr.not(jr.call(jr.JBool(True), "equals_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_owner, l_path])]))])
    jr.JNull
}

fn c1_m89__matches(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_left, l_op] = jargs
    let l_left = jr.as_d(l_left)
    let l_op = jr.as_i(l_op)
    jr.call_static("GDInstructionOperands", "compare_3", [l_left, jr.call(this, "p_1", [l_op]), jr.call(this, "n_1", [jr.add(l_op, jr.JInt(1))])])
}

fn c1_m90__readstructure(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destination, l_source] = jargs
        jr.for_each("", jr.call(l_source, "keysAsArray_0", []), fn(l_key) { {
            let l_child = jr.call(l_key, "toString_0", [])
            let l_value = jr.call(l_source, "get_1", [l_child])
            case jr.truth(case jr.truth(jr.instance_of(l_value, "JSONObject")) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_destination, l_child]) False -> jr.JBool(False) }) {
                True -> {
                let l_nested = jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_destination, l_child])
                case jr.truth(case jr.truth(case jr.truth(jr.not(jr.instance_of(l_nested, "String"))) { True -> jr.not(jr.instance_of(l_nested, "Number")) False -> jr.JBool(False) }) { True -> jr.not(jr.instance_of(l_nested, "Boolean")) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(this, "readStructure_2", [l_nested, l_value])
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [l_destination, l_child, jr.call(this, "jsonValue_1", [l_value])])
            Nil
        } })
    jr.JNull
}

fn c1_m91__jsonvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_item, jr.get_static("JSONObject", "NULL"))) {
            True -> {
            jr.ret(jr.JStr(""))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_item, "JSONObject")) {
            True -> {
            let l_structure = jr.new("HashMap", [])
            jr.call(this, "readStructure_2", [l_structure, l_item])
            jr.ret(l_structure)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_item, "JSONArray")) {
            True -> {
            let l_array = l_item
            let l_values = jr.new_array("L", 1, [jr.call(l_array, "length_0", [])])
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_array, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                jr.aset(l_values, jr.get(l_i), jr.call(this, "jsonValue_1", [jr.call(l_array, "get_1", [jr.get(l_i)])]))
                Nil
            })
                Nil
            }
            jr.ret(l_values)
            Nil
        }
            False -> Nil
        }
            jr.ret(l_item)
        jr.JNull
    })
}

fn c1_m92__followgroup(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
            case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_layer_name = jr.get_field(jr.get_field(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)]), "gdObject"), "gdLayerName")
            let l_left = jr.cell(jr.as_d(jr.get_static("Double", "POSITIVE_INFINITY")))
            let l_top = jr.cell(jr.as_d(jr.get_static("Double", "POSITIVE_INFINITY")))
            let l_right = jr.cell(jr.as_d(jr.get_static("Double", "NEGATIVE_INFINITY")))
            let l_bottom = jr.cell(jr.as_d(jr.get_static("Double", "NEGATIVE_INFINITY")))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_any_type = jr.get_field(l_layer, "gdObject")
            jr.set(l_left, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_left), jr.call_static("GDInstructionOperands", "property_2", [l_any_type, jr.JStr("BoundingBoxLeft")])])))
            jr.set(l_top, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_top), jr.call_static("GDInstructionOperands", "property_2", [l_any_type, jr.JStr("BoundingBoxTop")])])))
            jr.set(l_right, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_right), jr.call_static("GDInstructionOperands", "property_2", [l_any_type, jr.JStr("BoundingBoxRight")])])))
            jr.set(l_bottom, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_bottom), jr.call_static("GDInstructionOperands", "property_2", [l_any_type, jr.JStr("BoundingBoxBottom")])])))
            Nil
        } })
            case jr.truth(jr.not(jr.call_static("Double", "isFinite_1", [jr.get(l_left)]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_width = jr.as_d(jr.add(jr.sub(jr.get(l_right), jr.get(l_left)), jr.mul(jr.JDouble(2.0), jr.call(this, "n_1", [jr.JInt(2)]))))
            let l_height = jr.as_d(jr.add(jr.sub(jr.get(l_bottom), jr.get(l_top)), jr.mul(jr.JDouble(2.0), jr.call(this, "n_1", [jr.JInt(3)]))))
            let l_wrapper = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("FollowObjectsWithCamera::FollowObjectsWithCamera")])
            let l_maximum = jr.as_d(jr.call(this, "n_1", [case jr.truth(l_wrapper) { True -> jr.JInt(5) False -> jr.JInt(4) }]))
            let l_speed = jr.as_d(jr.call(this, "n_1", [case jr.truth(l_wrapper) { True -> jr.JInt(8) False -> jr.JInt(5) }]))
            let l_ratio = jr.as_d(case jr.truth(jr.gt(l_speed, jr.JDouble(0.0))) { True -> l_speed False -> jr.JDouble(0.05) })
            let l_screen_width = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", []))
            let l_screen_height = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", []))
            let l_target_zoom = jr.as_d(jr.call_static("Math", "min_2", [case jr.truth(jr.eq(l_maximum, jr.JDouble(0.0))) { True -> jr.JInt(1) False -> l_maximum }, jr.call_static("Math", "min_2", [jr.div(l_screen_width, jr.call_static("Math", "max_2", [jr.JInt(1), l_width])), jr.div(l_screen_height, jr.call_static("Math", "max_2", [jr.JInt(1), l_height]))])]))
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.JStr("__FollowObjects.CameraWidth"), l_width])
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.JStr("__FollowObjects.CameraHeight"), l_height])
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.JStr("__FollowObjects.CameraZoom"), l_target_zoom])
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "easeView_5", [l_layer_name, jr.div(jr.sub(jr.add(jr.get(l_left), jr.get(l_right)), jr.to_d(l_screen_width)), jr.JDouble(2.0)), jr.div(jr.sub(jr.add(jr.get(l_top), jr.get(l_bottom)), jr.to_d(l_screen_height)), jr.JDouble(2.0)), l_target_zoom, l_ratio])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m93__copyview(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_source = jr.call(this, "s_1", [jr.JInt(1)])
        let l_destination = jr.call(this, "s_1", [jr.JInt(3)])
        let l_left = jr.as_i(case jr.truth(jr.call(this, "copySetting_1", [jr.JInt(5)])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [l_source]) False -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [l_destination]) })
        let l_top = jr.as_i(case jr.truth(jr.call(this, "copySetting_1", [jr.JInt(6)])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [l_source]) False -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [l_destination]) })
        jr.call(jr.get_inherited(this, "GDInstruction", "state"), "centerWorldView_3", [l_destination, l_left, l_top])
        case jr.truth(jr.call(this, "copySetting_1", [jr.JInt(7)])) {
            True -> {
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "setCameraZoom_2", [l_destination, jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraZoom_1", [l_source])])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(this, "copySetting_1", [jr.JInt(8)])) {
            True -> {
            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraAngles"), "put_2", [l_destination, jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraAngles"), "getOrDefault_2", [l_source, jr.JDouble(0.0)])])
            Nil
        }
            False -> Nil
        }
    jr.JBool(True)
}

fn c1_m94__copysetting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        let l_flag = jr.call(this, "p_1", [l_index])
    case jr.truth(case jr.truth(case jr.truth(jr.call(l_flag, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [l_flag]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [l_flag]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equalsIgnoreCase_1", [l_flag]) }
}

fn c1_m95__travel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_picked] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
            case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            {
            jr.set_inherited(this, "GDInstruction", "selected", jr.JInt(0))
            jr.for_loop("", fn() { jr.lt(jr.get_inherited(this, "GDInstruction", "selected"), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get_inherited(this, "GDInstruction", "selected") }, fn(jv) { jr.set_inherited(this, "GDInstruction", "selected", jv) }, 1, True) Nil }, fn() {
            let l_actor = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get_inherited(this, "GDInstruction", "selected")])
            case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.ne(l_index, jr.get_inherited(this, "GDInstruction", "selected")) False -> jr.JBool(False) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.gt(jr.alen(l_picked), jr.JInt(0))) { True -> jr.ne(l_actor, jr.call(this, "sourceLayerForTravel_1", [l_picked])) False -> jr.JBool(False) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.gt(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"), "speed_1", [l_actor]), jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"), "found_1", [l_actor]) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_minimum = jr.as_i(jr.to_i(jr.call_static("Math", "abs_1", [jr.call(this, "n_1", [jr.JInt(3)])])))
            let l_maximum = jr.as_i(jr.to_i(jr.call_static("Math", "abs_1", [jr.call(this, "n_1", [jr.JInt(4)])])))
            let l_distance = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "RandomInRange_2", [case jr.truth(jr.eq(l_minimum, jr.JInt(0))) { True -> jr.JInt(100) False -> l_minimum }, case jr.truth(jr.eq(l_maximum, jr.JInt(0))) { True -> jr.JInt(200) False -> l_maximum }]))
            let l_spread = jr.as_i(jr.to_i(jr.mul(jr.JDouble(180.0), jr.sub(jr.JDouble(1.0), jr.call(this, "n_1", [jr.JInt(6)])))))
            let l_direction = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.add(jr.call(this, "n_1", [jr.JInt(5)]), jr.to_d(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "RandomInRange_2", [jr.neg(l_spread), l_spread])))]))
            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"), "destination_3", [l_actor, jr.add(jr.call(l_actor, "getXP_0", []), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_distance), jr.call_static("Math", "cos_1", [l_direction]))]))), jr.add(jr.call(l_actor, "getYP_0", []), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_distance), jr.call_static("Math", "sin_1", [l_direction]))])))])
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m96__sourcelayerfortravel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
    jr.method(fn() {
            jr.for_each_simple(l_picked, fn(l_layer) { {
            case jr.truth(case jr.truth(jr.ne(l_layer, jr.JNull)) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [l_layer]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(l_layer)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get_inherited(this, "GDInstruction", "selected")]))
        jr.JNull
    })
}

fn c1_m98__withscenecondition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_node, l_count] = jargs
    let l_count = jr.as_i(l_count)
        jr.call(jr.get_field(this, "behaviorExpressions"), "put_2", [jr.get_field(this, "type"), l_node])
        jr.set_field(this, "sceneConditionArguments", jr.as_i(l_count))
    this
}

fn c1_m99__evaluatescenecondition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_picked] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_node = jr.call(jr.get_field(this, "behaviorExpressions"), "get_1", [jr.get_field(this, "type")])
            case jr.truth(jr.eq(jr.get_field(this, "sceneConditionArguments"), jr.JInt(0))) {
            True -> {
            jr.call(l_node, "processExtensionParams_4", [jr.new_array("L", 1, [jr.JInt(1)]), jr.new_array("I", 1, [jr.JInt(1)]), jr.new_array("J", 1, [jr.JInt(1)]), jr.new_array("F", 1, [jr.JInt(1)])])
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.JBool(True), "equals_1", [jr.call(l_node, "getReturnValue_0", [])])))
            Nil
        }
            False -> Nil
        }
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get(l_i)])
            case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.ne(l_index, jr.get(l_i)) False -> jr.JBool(False) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.gt(jr.alen(l_picked), jr.JInt(0))) { True -> jr.ne(jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get_inherited(this, "GDInstruction", "selection")]), l_layer) False -> jr.JBool(False) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.call(l_node, "processExtensionParams_4", [jr.array_of("L", [jr.JStr(""), l_layer]), jr.new_array("I", 1, [jr.JInt(2)]), jr.new_array("J", 1, [jr.JInt(2)]), jr.new_array("F", 1, [jr.JInt(2)])])
            case jr.truth(jr.call(jr.JBool(True), "equals_1", [jr.call(l_node, "getReturnValue_0", [])])) {
                True -> {
                jr.ret(jr.not(jr.get_field(this, "inverted")))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.get_field(this, "inverted"))
        jr.JNull
    })
}

fn c1_m100__withsettingsclient(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_client] = jargs
        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "dialogs"), "bind_1", [l_client])
    this
}

fn c1_m103__withfloatinglabel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_distance, l_seconds] = jargs
    let l_distance = jr.as_d(l_distance)
    let l_seconds = jr.as_d(l_seconds)
        jr.set_field(this, "noticeDistance", jr.as_d(l_distance))
        jr.set_field(this, "noticeSeconds", jr.as_d(l_seconds))
    this
}

fn c1_m105__afterdirectorycreation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_result] = jargs
        jr.set_field(this, "directoryResult", l_result)
    this
}

fn c1_m106__transition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start] = jargs
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
        let l_matched = jr.cell(jr.JBool(False))
        jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(l_start)) {
                True -> {
                jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, case jr.truth(jr.ne(jr.alen(jr.get_field(l_layer, "transition")), jr.JInt(0))) { True -> jr.call(jr.aget(jr.get_field(l_layer, "transition"), jr.JInt(0)), "ended_0", []) False -> jr.JBool(False) }) }, fn(jv) { jr.set(l_matched, jv) })
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.eq(jr.alen(jr.get_field(l_layer, "transition")), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.call(jr.aget(jr.get_field(l_layer, "transition"), jr.JInt(0)), "ended_0", []) }) {
                True -> {
                let l_color = jr.call(this, "s_1", [jr.JInt(2)])
                jr.set_field(l_layer, "transition", jr.array_of("L", [jr.new("GDFlashTransition", [jr.get_inherited(this, "GDInstruction", "state"), case jr.truth(jr.call(l_color, "isEmpty_0", [])) { True -> jr.JInt(0) False -> jr.call_static("GDRichText", "rgb_1", [l_color]) }, jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "s_1", [jr.JInt(4)]), jr.call(this, "s_1", [jr.JInt(5)]), case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(6)]), "isEmpty_0", [])) { True -> jr.JInt(255) False -> jr.to_i(jr.call(this, "n_1", [jr.JInt(6)])) }])]))
                jr.set(l_matched, jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        } })
    jr.ne(jr.get_field(this, "inverted"), jr.get(l_matched))
}

fn c1_m107__dialoguebox(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_operation = jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])
            let l_frame = jr.as_j(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", []))
            let l_matches = jr.cell(jr.JBool(False))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            let l_box = jr.get_field(l_layer, "dialogueBox")
            case jr.truth(jr.eq(l_box, jr.get_static("GDDialogueBox", "EMPTY"))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.call(l_box, "input_2", [jr.get_inherited(this, "GDInstruction", "state"), l_layer])
            {
            jr.switch(l_operation, [
            #(False, [jr.JStr("IsOpen")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_box, "isOpen_0", [])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("IsTyping")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_box, "typing_0", [])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("IsWaitingForChoice")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_box, "waiting_0", [])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("WasFinished")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_box, "finished_1", [l_frame])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("HasJustAdvanced")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_box, "advanced_1", [l_frame])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("WasTypedCharacter")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_box, "typed_1", [l_frame])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("WasChoicePicked")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_box, "chose_1", [l_frame])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("IsChoicePicked")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, case jr.truth(jr.call(l_box, "chose_1", [l_frame])) { True -> jr.call(jr.call(l_box, "picked_1", [l_frame]), "equals_1", [jr.call(this, "s_1", [jr.JInt(1)])]) False -> jr.JBool(False) }) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("Open")], fn() {
                    jr.call(l_box, "open_1", [jr.get_inherited(this, "GDInstruction", "state")])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("Close")], fn() {
                    jr.call(l_box, "close_1", [jr.get_inherited(this, "GDInstruction", "state")])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("Clear")], fn() {
                    jr.call(l_box, "clear_0", [])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SkipTyping")], fn() {
                    jr.call(l_box, "skip_0", [])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("Advance")], fn() {
                    jr.call(l_box, "advance_1", [jr.get_inherited(this, "GDInstruction", "state")])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("AddLine")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ShowLine")], fn() {
                    jr.call(l_box, "addLine_5", [jr.get_inherited(this, "GDInstruction", "state"), jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "s_1", [jr.JInt(3)]), jr.call(l_operation, "equals_1", [jr.JStr("ShowLine")])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("AddChoice")], fn() {
                    jr.call(l_box, "addChoice_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetTypingSpeed")], fn() {
                    jr.call(l_box, "setSpeed_1", [jr.call(this, "n_1", [jr.JInt(1)])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetShouldPauseGame")], fn() {
                    jr.call(l_box, "setPause_2", [jr.get_inherited(this, "GDInstruction", "state"), case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetShouldShowPortrait")], fn() {
                    jr.call(l_box, "setPortrait_1", [case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }])
                    jr.brk("")
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.JBool(False))
                Nil
            })])
            Nil
            }
            jr.set(l_matches, jr.JBool(True))
            Nil
        } })
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get(l_matches)))
        jr.JNull
    })
}

fn c1_m114__withgamepadtester(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_controls, l_width, l_height, l_scene_width, l_scene_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_scene_width = jr.as_i(l_scene_width)
    let l_scene_height = jr.as_i(l_scene_height)
        jr.set_field(this, "testerControls", l_controls)
        jr.set_field(this, "testerWidth", jr.as_i(l_width))
        jr.set_field(this, "testerHeight", jr.as_i(l_height))
        jr.set_field(this, "testerSceneWidth", jr.as_i(l_scene_width))
        jr.set_field(this, "testerSceneHeight", jr.as_i(l_scene_height))
    this
}

fn c1_m115__weaponhud(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_operation = jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])
            let l_matched = jr.cell(jr.JBool(False))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            let l_hud = jr.get_field(l_layer, "weaponHud")
            case jr.truth(jr.eq(l_hud, jr.get_static("GDWeaponHud", "EMPTY"))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            {
            jr.switch(l_operation, [
            #(False, [jr.JStr("WasWeaponChanged")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(l_hud, "changed_2", [jr.get_inherited(this, "GDInstruction", "state"), l_layer])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("SetSlot")], fn() {
                    jr.call(l_hud, "setSlot_6", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.call(this, "s_1", [jr.JInt(3)]), jr.to_i(jr.call(this, "n_1", [jr.JInt(5)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(6)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(7)])), case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(8)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(8)])]) }])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SelectSlot")], fn() {
                    jr.call(l_hud, "select_2", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetAmmo")], fn() {
                    jr.call(l_hud, "ammo_3", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(3)]))])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetReloadTimeLeft")], fn() {
                    jr.call(l_hud, "reload_2", [jr.call(this, "n_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("TriggerFireFlash")], fn() {
                Nil
            }),
            #(False, [jr.JStr("TriggerEmptyFlash")], fn() {
                    jr.call(l_hud, "flash_2", [jr.call_static("System", "currentTimeMillis_0", []), jr.call(l_operation, "equals_1", [jr.JStr("TriggerEmptyFlash")])])
                    jr.brk("")
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.JBool(False))
                Nil
            })])
            Nil
            }
            jr.set(l_matched, jr.JBool(True))
            Nil
        } })
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get(l_matched)))
        jr.JNull
    })
}

fn c1_m116__upgradepicker(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_operation = jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])
            let l_frame = jr.as_j(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", []))
            let l_matches = jr.cell(jr.JBool(False))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            let l_picker = jr.get_field(l_layer, "upgradePicker")
            case jr.truth(jr.eq(l_picker, jr.get_static("GDUpgradePicker", "EMPTY"))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.call(l_picker, "input_2", [jr.get_inherited(this, "GDInstruction", "state"), l_layer])
            {
            jr.switch(l_operation, [
            #(False, [jr.JStr("IsOpen")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_picker, "isOpen_0", [])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("WasCardPicked")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_picker, "wasPicked_1", [l_frame])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("IsCardPicked")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_picker, "picked_2", [l_frame, jr.call(this, "s_1", [jr.JInt(1)])])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("WasRerolled")], fn() {
                    jr.compound(fn() { jr.get(l_matches) }, fn(jv) { jr.bor(jv, jr.call(l_picker, "rerolled_1", [l_frame])) }, fn(jv) { jr.set(l_matches, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("Clear")], fn() {
                    jr.call(l_picker, "clear_0", [])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("AddCard")], fn() {
                    jr.call(l_picker, "add_7", [jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "s_1", [jr.JInt(3)]), jr.call(this, "s_1", [jr.JInt(4)]), jr.call(this, "s_1", [jr.JInt(5)]), jr.call(this, "s_1", [jr.JInt(6)]), jr.call(this, "s_1", [jr.JInt(7)])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetTitle")], fn() {
                    jr.set_field(l_picker, "title", jr.call(this, "s_1", [jr.JInt(1)]))
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetSubtitle")], fn() {
                    jr.set_field(l_picker, "subtitle", jr.call(this, "s_1", [jr.JInt(1)]))
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetRerollText")], fn() {
                    jr.set_field(l_picker, "rerollText", jr.call(this, "s_1", [jr.JInt(1)]))
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetRerollCount")], fn() {
                    jr.set_field(l_picker, "rerolls", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])))
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("Open")], fn() {
                    jr.call(l_picker, "open_1", [jr.get_inherited(this, "GDInstruction", "state")])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("Close")], fn() {
                    jr.call(l_picker, "close_1", [jr.get_inherited(this, "GDInstruction", "state")])
                    jr.brk("")
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.JBool(False))
                Nil
            })])
            Nil
            }
            jr.set(l_matches, jr.JBool(True))
            Nil
        } })
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get(l_matches)))
        jr.JNull
    })
}

fn c1_m117__inventory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_op = jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])
            let l_matched = jr.cell(jr.JBool(False))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            let l_shop = jr.get_field(l_layer, "shop")
            case jr.truth(jr.eq(l_shop, jr.get_static("GDShopDialog", "EMPTY"))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.call(l_shop, "input_2", [jr.get_inherited(this, "GDInstruction", "state"), l_layer])
            {
                    let l_source = jr.cell(jr.JNull)
                    let l_values = jr.cell(jr.JNull)
                    let l_path = jr.cell(jr.JNull)
                    let l_id = jr.cell(jr.JNull)
                    let l_item = jr.cell(jr.JNull)
            jr.switch(l_op, [
            #(False, [jr.JStr("IsOpen")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(l_layer, "isVisible_0", [])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("IsItemBought")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.not(jr.call(jr.call(l_shop, "bought_0", []), "isEmpty_0", []))) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("WasItemBought")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(jr.call(l_shop, "bought_0", []), "equals_1", [jr.call(this, "s_1", [jr.JInt(1)])])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("IsPurchaseFailed")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.not(jr.call(jr.call(l_shop, "failure_0", []), "isEmpty_0", []))) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("WasClosed")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(l_shop, "closed_1", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("IsItemLocked")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, case jr.truth(jr.call(l_shop, "known_1", [jr.call(this, "s_1", [jr.JInt(1)])])) { True -> jr.get_field(jr.call(l_shop, "item_1", [jr.call(this, "s_1", [jr.JInt(1)])]), "locked") False -> jr.JBool(False) }) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("Open")], fn() {
                    jr.call(l_shop, "open_2", [l_layer, jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("Amount")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(this, "matches_2", [jr.call(l_shop, "amount_0", []), jr.JInt(1)])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("SetAmount")], fn() {
                    jr.call(l_shop, "amount_1", [jr.to_i(jr.call(this, "adjusted_2", [jr.call(l_shop, "amount_0", []), jr.JInt(1)]))])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetAmountInstantly")], fn() {
                    jr.call(l_shop, "amount_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetMoney")], fn() {
                    jr.call(l_shop, "money_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("AddItem")], fn() {
                    jr.call(l_shop, "add_6", [jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "s_1", [jr.JInt(3)]), jr.to_i(jr.call(this, "n_1", [jr.JInt(4)])), jr.call(this, "s_1", [jr.JInt(5)]), jr.call(this, "s_1", [jr.JInt(6)])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("AddItemsFromVariable")], fn() {
                    jr.set(l_source, jr.call(this, "p_1", [jr.JInt(1)]))
                    jr.set(l_values, jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [jr.get(l_source)]), jr.get(l_source)]))
                    {
                        let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get(l_values), jr.call_static("Integer", "toString_1", [jr.get(l_i)])]) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                        let l_row = jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get(l_values), jr.call_static("Integer", "toString_1", [jr.get(l_i)])])
                        jr.call(l_shop, "add_6", [jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_row, jr.JStr("Id")]), "toString_0", []), jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_row, jr.JStr("Title")]), "toString_0", []), jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_row, jr.JStr("Description")]), "toString_0", []), jr.to_i(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [l_row, jr.JStr("Price")])), jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_row, jr.JStr("Icon")]), "toString_0", []), jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_row, jr.JStr("Category")]), "toString_0", [])])
                        Nil
                    })
                        Nil
                    }
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SaveToVariable")], fn() {
                Nil
            }),
            #(False, [jr.JStr("LoadFromVariable")], fn() {
                    jr.set(l_path, jr.concat(jr.call(this, "p_1", [jr.JInt(1)]), jr.JStr(".ShopInventory")))
                    case jr.truth(jr.call(jr.JStr("SaveToVariable"), "equals_1", [l_op])) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.call_inherited(this, "GDInstruction", "owner_1", [jr.get(l_path)]), jr.get(l_path), jr.call(l_shop, "save_0", [])])
                        Nil
                    }
                        False -> case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [jr.get(l_path)]), jr.get(l_path)])) {
                        True -> {
                        jr.call(l_shop, "load_1", [jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [jr.get(l_path)]), jr.get(l_path)]), "toString_0", [])])
                        Nil
                    }
                        False -> Nil
                    }
                    }
                    jr.brk("")
                Nil
            }),
            #(True, [], fn() {
                    jr.set(l_id, jr.call(this, "s_1", [jr.JInt(1)]))
                    case jr.truth(jr.not(jr.call(l_shop, "known_1", [jr.get(l_id)]))) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_item, jr.call(l_shop, "item_1", [jr.get(l_id)]))
                    {
                    jr.switch(l_op, [
                    #(False, [jr.JStr("SetItemMaxLevel")], fn() {
                            jr.set_field(jr.get(l_item), "max", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))])))
                            jr.brk("")
                        Nil
                    }),
                    #(False, [jr.JStr("SetItemLevel")], fn() {
                            jr.set_field(jr.get(l_item), "level", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))])))
                            jr.brk("")
                        Nil
                    }),
                    #(False, [jr.JStr("SetItemPriceMultiplier")], fn() {
                            jr.set_field(jr.get(l_item), "multiplier", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(this, "n_1", [jr.JInt(2)])])))
                            jr.brk("")
                        Nil
                    }),
                    #(False, [jr.JStr("SetItemCurrency")], fn() {
                            jr.set_field(jr.get(l_item), "currency", jr.call(this, "s_1", [jr.JInt(2)]))
                            jr.brk("")
                        Nil
                    }),
                    #(False, [jr.JStr("SetItemCanBeEquipped")], fn() {
                            jr.set_field(jr.get(l_item), "equip", case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])]) })
                            jr.brk("")
                        Nil
                    }),
                    #(False, [jr.JStr("EquipItem")], fn() {
                            jr.call(l_shop, "equip_1", [jr.get(l_item)])
                            jr.brk("")
                        Nil
                    }),
                    #(False, [jr.JStr("LockItem")], fn() {
                            jr.set_field(jr.get(l_item), "locked", case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])]) })
                            jr.set_field(jr.get(l_item), "lockReason", jr.call(this, "s_1", [jr.JInt(3)]))
                            jr.brk("")
                        Nil
                    }),
                    #(True, [], fn() {
                            jr.ret(jr.JBool(False))
                        Nil
                    })])
                    Nil
                    }
                    jr.brk("")
                Nil
            })])
            Nil
            }
            jr.set(l_matched, jr.JBool(True))
            Nil
        } })
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get(l_matched)))
        jr.JNull
    })
}

fn c1_m118__dialog(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SettingsDialog::IsToggleOn")])) {
            True -> {
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.ge(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "dialogs"), "number_1", [jr.call(this, "s_1", [jr.JInt(1)])]), jr.JDouble(0.5))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SettingsDialog::ChoiceValue")])) {
            True -> {
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "dialogs"), "label_1", [jr.call(this, "s_1", [jr.JInt(3)])]), "compareTo_1", [jr.call(this, "s_1", [jr.JInt(2)])]), jr.call(this, "p_1", [jr.JInt(1)]), jr.JInt(0)])))
            Nil
        }
            False -> Nil
        }
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_operation = jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])
            let l_matched = jr.cell(jr.JBool(False))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            let l_dialog = jr.get_field(l_layer, "dialog")
            case jr.truth(jr.eq(l_dialog, jr.get_static("GDSettingsDialog", "EMPTY"))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.call(l_dialog, "input_2", [jr.get_inherited(this, "GDInstruction", "state"), l_layer])
            {
            jr.switch(l_operation, [
            #(False, [jr.JStr("AddSlider")], fn() {
                    jr.call(l_dialog, "slider_9", [jr.get_inherited(this, "GDInstruction", "state"), jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(this, "n_1", [jr.JInt(6)]), jr.call(this, "s_1", [jr.JInt(7)]), jr.call(this, "s_1", [jr.JInt(8)])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("AddChoice")], fn() {
                    jr.call(l_dialog, "choice_6", [jr.get_inherited(this, "GDInstruction", "state"), jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "s_1", [jr.JInt(3)]), jr.to_i(jr.call(this, "n_1", [jr.JInt(4)])), jr.call(this, "s_1", [jr.JInt(5)])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("AddToggle")], fn() {
                    jr.call(l_dialog, "toggle_5", [jr.get_inherited(this, "GDInstruction", "state"), jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(3)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(3)])]) }, jr.call(this, "s_1", [jr.JInt(4)])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetDescription")], fn() {
                    jr.call(l_dialog, "describe_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("Open")], fn() {
                    jr.call(l_dialog, "open_2", [jr.get_inherited(this, "GDInstruction", "state"), l_layer])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("IsOpen")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(l_layer, "isVisible_0", [])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("WasClosed")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(l_dialog, "wasClosed_1", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("WasAnySettingChanged")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(l_dialog, "changed_1", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("IsSelectionMoved")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(l_dialog, "moved_1", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(False, [jr.JStr("IsButtonClicked")], fn() {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(l_dialog, "clicked_1", [jr.call(this, "s_1", [jr.JInt(1)])])) }, fn(jv) { jr.set(l_matched, jv) })
                    jr.cont("")
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.JBool(False))
                Nil
            })])
            Nil
            }
            jr.set(l_matched, jr.JBool(True))
            Nil
        } })
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get(l_matched)))
        jr.JNull
    })
}

fn c1_m121__withabsorptionslots(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_target] = jargs
    let l_source = jr.as_i(l_source)
    let l_target = jr.as_i(l_target)
        jr.set_field(this, "absorptionSource", jr.as_i(l_source))
        jr.set_field(this, "absorptionTarget", jr.as_i(l_target))
    this
}

fn c1_m122__execute(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_picked] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            jr.set_inherited(this, "GDInstruction", "context", l_picked)
            jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "clear_0", [])
            jr.set_inherited(this, "GDInstruction", "selected", jr.JInt(0))
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "directoryResult"), "isEmpty_0", []))) { True -> jr.not(jr.call(jr.get_static("GDDirectories", "OK"), "equals_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get_field(this, "directoryResult")])])) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Absorbus::PlaceImage")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Absorbus::RemoveWithImage")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Absorbus::Absorb")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Absorbus::AreGoingNearer")]) }) {
            True -> {
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDAbsorbus", "execute_5", [this, jr.get_field(this, "type"), l_picked, jr.get_field(this, "absorptionSource"), jr.get_field(this, "absorptionTarget")])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("JointConnector::")])) {
            True -> {
            jr.ret(jr.call_static("GDJointConnector", "execute_4", [this, jr.get_field(this, "type"), l_picked, l_index]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DungeonGenerator::GenerateDungeonRooms")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DungeonGenerator::GenerateDungeonCave")]) }) {
            True -> {
            jr.ret(jr.call_static("GDDungeonGenerator", "generate_4", [this, jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Cave")]), jr.get_field(this, "namedObjects"), jr.get_field(this, "dungeonImages")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DungeonGenerator::IsRoomEntrance")])) {
            True -> {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
            jr.ret(jr.ne(jr.get_field(this, "inverted"), case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", []))) { True -> jr.ne(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get_field(jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get_inherited(this, "GDInstruction", "selection")]), "gdObject"), jr.JStr("__DungeonGenerator.IsRoomEntrance")]), jr.JDouble(0.0)) False -> jr.JBool(False) }))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("DialogueTree::")])) {
            True -> {
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "dialogue"), "execute_3", [this, jr.call(jr.get_field(this, "type"), "substring_1", [jr.call(jr.JStr("DialogueTree::"), "length_0", [])]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("BoidsMovement::BoidsMovement::")])) {
            True -> {
            let l_operation = jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])
            case jr.truth(jr.call(jr.JStr("MoveToObject"), "equals_1", [l_operation])) {
                True -> {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get_inherited(this, "GDInstruction", "selection")])
                case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                let l_target = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)])
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
                let l_weight = jr.as_d(jr.call(this, "n_1", [jr.JInt(3)]))
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_bird) { {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "flock"), "seek_3", [l_bird, l_target, l_weight])
                    Nil
                } })
                Nil
            }
                False -> case jr.truth(jr.call(jr.JStr("MoveToPosition"), "equals_1", [l_operation])) {
                True -> {
                let l_x = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
                let l_y = jr.as_d(jr.call(this, "n_1", [jr.JInt(3)]))
                let l_weight = jr.as_d(jr.call(this, "n_1", [jr.JInt(4)]))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_bird) { {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "flock"), "seek_4", [l_bird, l_x, l_y, l_weight])
                    Nil
                } })
                Nil
            }
                False -> case jr.truth(jr.call(jr.JStr("AvoidObject"), "equals_1", [l_operation])) {
                True -> {
                let l_radius = jr.as_d(jr.call(this, "n_1", [jr.JInt(3)]))
                let l_weight = jr.as_d(jr.call(this, "n_1", [jr.JInt(4)]))
                let l_obstacles = jr.new("ArrayList", [])
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_obstacles])
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_bird) { {
                    jr.for_each_simple(l_obstacles, fn(l_obstacle) { {
                        case jr.truth(jr.ne(l_bird, l_obstacle)) {
                            True -> {
                            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "flock"), "avoid_5", [l_bird, jr.call(jr.get_field(l_obstacle, "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_obstacle, "gdObject"), "CenterY_0", []), l_radius, l_weight])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    Nil
                } })
                Nil
            }
                False -> case jr.truth(jr.call(l_operation, "startsWith_1", [jr.JStr("Set")])) {
                True -> {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
                let l_key = jr.cell(jr.call(l_operation, "substring_1", [jr.JInt(3)]))
                let l_value = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_bird) { {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "flock"), "set_3", [l_bird, jr.get(l_key), l_value])
                    Nil
                } })
                Nil
            }
                False -> Nil
            }
            }
            }
            }
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("GameOverDialog::GameOverDialog::SetScore")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("GameOverDialog::GameOverDialog::IsRetryClicked")]) }) {
            True -> {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_accepted = jr.cell(jr.JBool(False))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_dialog_layer) { {
                let l_game_over = jr.get_field(l_dialog_layer, "gameOverDialog")
                case jr.truth(jr.eq(l_game_over, jr.get_static("GDGameOverDialog", "EMPTY"))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::SetScore")])) {
                    True -> {
                    jr.call(l_game_over, "setScore_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])
                    jr.set(l_accepted, jr.JBool(True))
                    Nil
                }
                    False -> {
                    jr.compound(fn() { jr.get(l_accepted) }, fn(jv) { jr.bor(jv, jr.call(l_game_over, "retryClicked_2", [jr.get_inherited(this, "GDInstruction", "state"), l_dialog_layer])) }, fn(jv) { jr.set(l_accepted, jv) })
                    Nil
                }
                }
                Nil
            } })
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get(l_accepted)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "quests"), "enabled")) { True -> case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("InventoryUI::")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Objectives::")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("ObjectiveMarker::")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("PauseMenu::PauseDialog::")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Inventories::SetItemCount")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Inventories::SetIsItemEquipped")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Inventories::RemoveItem")]) } False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "quests"), "process_2", [this, jr.get_field(this, "type")])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("CharacterSelector::CharacterSelector::")])) {
            True -> {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_operation = jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])
            let l_matched = jr.cell(jr.JBool(False))
            jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
                case jr.truth(jr.ne(jr.get_field(l_layer, "characterSelector"), jr.get_static("GDCharacterSelector", "EMPTY"))) {
                    True -> {
                    jr.compound(fn() { jr.get(l_matched) }, fn(jv) { jr.bor(jv, jr.call(jr.get_field(l_layer, "characterSelector"), "process_3", [this, l_layer, l_operation])) }, fn(jv) { jr.set(l_matched, jv) })
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get(l_matched)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("WeaponHUD::WeaponHUD::")])) {
            True -> {
            jr.ret(jr.call(this, "weaponHud_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("UpgradePicker::UpgradePicker::")])) {
            True -> {
            jr.ret(jr.call(this, "upgradePicker_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("DialogueBox::DialogueBox::")])) {
            True -> {
            jr.ret(jr.call(this, "dialogueBox_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("FlashTransitionPainter::FlashTransitionPainter::PaintEffect")])) {
            True -> {
            jr.ret(jr.call(this, "transition_1", [jr.JBool(True)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")])) {
            True -> {
            jr.ret(jr.call(this, "transition_1", [jr.JBool(False)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Shop::ShopDialog::")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Shop::CurrencyCounter::")]) }) {
            True -> {
            jr.ret(jr.call(this, "inventory_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("FloatingText::FloatingText::SetText")])) {
            True -> {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(0)]), jr.get_inherited(this, "GDInstruction", "selection")])
            case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            let l_label = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.sub(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", []), jr.JInt(1))])
            jr.set_field(l_label, "floatingLabel", jr.call(this, "s_1", [jr.JInt(2)]))
            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "start_8", [l_label, jr.JStr("Notice"), jr.JBool(False), jr.sub(jr.call(l_label, "getYP_0", []), jr.get_field(this, "noticeDistance")), jr.JStr("easeOutQuad"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.to_j(jr.mul(jr.JDouble(1000.0), jr.get_field(this, "noticeSeconds"))), jr.JBool(True)])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("SettingsDialog::")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("PauseMenu::PauseDialog::")]) }) {
            True -> {
            jr.ret(jr.call(this, "dialog_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("TitleMenu::TitleMenu::")])) {
            True -> {
            let l_name = jr.call(this, "p_1", [jr.JInt(0)])
            jr.call_inherited(this, "GDInstruction", "collect_2", [l_name, jr.get_inherited(this, "GDInstruction", "selection")])
            let l_check = jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::WasAnyButtonClicked")])
            let l_clicked = jr.cell(jr.JBool(False))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
                let l_menu = jr.get_field(l_layer, "titleMenu")
                case jr.truth(jr.eq(l_menu, jr.get_static("GDTitleMenu", "EMPTY"))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(l_check) { True -> jr.call(l_menu, "input_2", [jr.get_inherited(this, "GDInstruction", "state"), l_layer]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "titleClicks"), "put_2", [l_name, jr.call(l_menu, "clicked_0", [])])
                    jr.set(l_clicked, jr.JBool(True))
                    Nil
                }
                    False -> case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::SetButtonEnabled")])) {
                    True -> {
                    jr.call(l_menu, "enable_2", [jr.call(this, "s_1", [jr.JInt(1)]), case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }])
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::ShowMenu")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::HideMenu")]) }) {
                    True -> {
                    jr.call(l_menu, "show_2", [l_layer, jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::ShowMenu")])])
                    Nil
                }
                    False -> Nil
                }
                }
                }
                Nil
            } })
            case jr.truth(case jr.truth(l_check) { True -> jr.not(jr.get(l_clicked)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "titleClicks"), "remove_1", [l_name])
                Nil
            }
                False -> Nil
            }
            jr.ret(case jr.truth(jr.not(l_check)) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "inverted"), jr.get(l_clicked)) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.gt(jr.alen(jr.get_field(this, "choiceBounds")), jr.JInt(0))) {
            True -> {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.get_field(this, "choiceName"), jr.get_inherited(this, "GDInstruction", "selection")])
            jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_choice) { {
                case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "choiceClicked_2", [l_choice, jr.get_field(this, "choiceBounds")])) {
                    True -> {
                    jr.ret(jr.not(jr.get_field(this, "inverted")))
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            jr.ret(jr.get_field(this, "inverted"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.JStr("RTSUnitSelection::IsSelected"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("RTSUnitSelection::IsPreSelected"), "equals_1", [jr.get_field(this, "type")]) }) {
            True -> {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_pending = jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::IsPreSelected")])
            jr.for_each_simple(l_picked, fn(l_unit) { {
                case jr.truth(case jr.truth(jr.ne(l_unit, jr.JNull)) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [l_unit]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "unitSelection"), "contains_2", [l_unit, l_pending])))
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_candidate = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get(l_i)])
                case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.ne(jr.get(l_i), l_index) False -> jr.JBool(False) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "unitSelection"), "contains_2", [l_candidate, l_pending]))) {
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
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TileMapTools::TileIdAtObject")])) {
            True -> {
            jr.ret(jr.call(this, "gridCell_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ge(jr.get_field(this, "sceneConditionArguments"), jr.JInt(0))) {
            True -> {
            jr.ret(jr.call(this, "evaluateSceneCondition_2", [l_index, l_picked]))
            Nil
        }
            False -> Nil
        }
            let l_name = jr.call(this, "p_1", [jr.JInt(0)])
            {
                let l_masks = jr.cell(jr.JNull)
                let l_painters = jr.cell(jr.JNull)
                let l_scene_flag = jr.cell(jr.JBool(False))
                let l_flag_value = jr.cell(jr.JNull)
                let l_actual_flag = jr.cell(jr.JBool(False))
                let l_owner = jr.cell(jr.JNull)
                let l_children = jr.cell(jr.JNull)
                let l_key = jr.cell(jr.JNull)
                let l_destination = jr.cell(jr.JNull)
                let l_global_flag = jr.cell(jr.JNull)
                let l_active_flag = jr.cell(jr.JBool(False))
                let l_playback = jr.cell(jr.JNull)
                let l_music = jr.cell(jr.JNull)
                let l_angle_layer = jr.cell(jr.JNull)
                let l_previous_angle = jr.cell(jr.JDouble(0.0))
                let l_angle_value = jr.cell(jr.JDouble(0.0))
                let l_channel = jr.cell(jr.JInt(0))
                let l_sound_index = jr.cell(jr.JInt(0))
                let l_string_field = jr.cell(jr.JNull)
                let l_string_owner = jr.cell(jr.JNull)
                let l_current_text = jr.cell(jr.JNull)
                let l_serialized = jr.cell(jr.JNull)
                let l_parsed = jr.cell(jr.JNull)
                let l_destination_path = jr.cell(jr.JNull)
                let l_destination_owner = jr.cell(jr.JNull)
                let l_global_text_path = jr.cell(jr.JNull)
                let l_field_dot = jr.cell(jr.JInt(0))
                let l_root_field = jr.cell(jr.JNull)
                let l_text_path = jr.cell(jr.JNull)
                let l_text_prefix = jr.cell(jr.JNull)
                let l_numeric_path = jr.cell(jr.JNull)
                let l_next = jr.cell(jr.JDouble(0.0))
                let l_accumulate = jr.cell(jr.JBool(False))
                let l_stored = jr.cell(jr.JDouble(0.0))
                let l_prior = jr.cell(jr.JDouble(0.0))
                let l_result = jr.cell(jr.JDouble(0.0))
                let l_previous = jr.cell(jr.JDouble(0.0))
                let l_operand = jr.cell(jr.JDouble(0.0))
                let l_horizontal = jr.cell(jr.JBool(False))
                let l_touch_screen_factory = jr.cell(jr.JNull)
                let l_match_required = jr.cell(jr.JBool(False))
                let l_visible_only = jr.cell(jr.JBool(False))
                let l_joystick_pressed = jr.cell(jr.JBool(False))
                let l_item = jr.cell(jr.JNull)
                let l_item_count = jr.cell(jr.JNull)
                let l_destinations_for_distance = jr.cell(jr.JNull)
                let l_distance_limit = jr.cell(jr.JDouble(0.0))
                let l_sources = jr.cell(jr.JNull)
                let l_linked = jr.cell(jr.JNull)
                let l_found_link = jr.cell(jr.JBool(False))
                let l_linked_partners = jr.cell(jr.JNull)
                let l_partners = jr.cell(jr.JNull)
                let l_sign = jr.cell(jr.JInt(0))
                let l_scale = jr.cell(jr.JDouble(0.0))
                let l_layer_scale = jr.cell(jr.JDouble(0.0))
        jr.switch(jr.get_field(this, "type"), [
        #(False, [jr.JStr("ObjectSlicer::SliceObjectIntoPieces")], fn() {
                jr.ret(jr.call(this, "sliceObjects_1", [l_picked]))
            Nil
        }),
        #(False, [jr.JStr("CreateByName")], fn() {
                {
                    let l_requested = jr.call(this, "s_1", [jr.JInt(2)])
                    case jr.truth(jr.not(jr.call(jr.get_field(this, "namedObjects"), "containsKey_1", [l_requested]))) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_created = jr.call(jr.call(jr.get_field(this, "namedObjects"), "get_1", [l_requested]), "create_4", [jr.get_inherited(this, "GDInstruction", "state"), jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(4)])), jr.call(this, "s_1", [jr.JInt(5)])])
                    jr.call(this, "pick_2", [l_picked, l_created])
                    jr.ret(jr.JBool(True))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("TileMapTools::SnapOnTile")], fn() {
            Nil
        }),
        #(False, [jr.JStr("TileMapTools::SetTileIdAtObject")], fn() {
            Nil
        }),
        #(False, [jr.JStr("TileMapTools::RemoveTileAtObject")], fn() {
                jr.ret(jr.call(this, "gridCell_0", []))
            Nil
        }),
        #(False, [jr.JStr("RTSUnitSelection::RTSUnitSelection")], fn() {
                {
                    case jr.truth(jr.eq(jr.alen(jr.get_field(this, "selectionBoxes")), jr.JInt(0))) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_boxes = jr.aget(jr.get_field(this, "selectionBoxes"), jr.JInt(0))
                    case jr.truth(jr.eq(jr.call(jr.get_field(l_boxes, "instances"), "size_0", []), jr.JInt(0))) {
                        True -> {
                        jr.call(l_boxes, "create_4", [jr.get_inherited(this, "GDInstruction", "state"), jr.JInt(0), jr.JInt(0), jr.call(this, "s_1", [jr.JInt(3)])])
                        Nil
                    }
                        False -> Nil
                    }
                    let l_painter = jr.call(jr.get_field(l_boxes, "instances"), "get_1", [jr.JInt(0)])
                    jr.set_field(jr.get_field(l_painter, "gdObject"), "zOrder", jr.as_i(jr.to_i(jr.call(this, "n_1", [jr.JInt(4)]))))
                    jr.call(l_painter, "setPosition_3", [jr.call(l_painter, "getXP_0", []), jr.call(l_painter, "getYP_0", []), jr.get_field(jr.get_field(l_painter, "gdObject"), "zOrder")])
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "updateDepth_1", [l_painter])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "unitSelection"), "update_9", [jr.get_inherited(this, "GDInstruction", "state"), jr.get_inherited(this, "GDInstruction", "selection"), l_painter, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", []), jr.call(this, "p_1", [jr.JInt(7)]), jr.call(this, "p_1", [jr.JInt(5)]), jr.call(this, "p_1", [jr.JInt(6)]), jr.get_field(this, "boxColor")])
                    jr.ret(jr.JBool(True))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("RoomBasedCameraMovement::ActiveRoomChanged")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "roomCamera"), "changed")))
            Nil
        }),
        #(False, [jr.JStr("RoomBasedCameraMovement::IsCameraMoving")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "roomCamera"), "moving")))
            Nil
        }),
        #(False, [jr.JStr("RoomBasedCameraMovement::IsCameraZooming")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "roomCamera"), "zooming")))
            Nil
        }),
        #(False, [jr.JStr("RoomBasedCameraMovement::MoveCameraToActiveRoom")], fn() {
                {
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                    let l_triggers = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_triggers])
                    case jr.truth(jr.call(l_triggers, "isEmpty_0", [])) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "roomCamera"), "follow_10", [jr.get_inherited(this, "GDInstruction", "state"), jr.get_inherited(this, "GDInstruction", "selection"), jr.get_field(jr.call(l_triggers, "get_1", [jr.JInt(0)]), "gdObject"), jr.call(this, "s_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(this, "n_1", [jr.JInt(6)]), jr.call(this, "n_1", [jr.JInt(7)]), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", [])])
                    jr.ret(jr.JBool(True))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("Noise::Create")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "noiseFrequencies"), "putIfAbsent_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.JDouble(1.0)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Noise::SetSeed")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "noise"), "setSeed_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Noise::SetFrequency")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "noiseFrequencies"), "put_2", [jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Noise::SetOctaves")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "noiseOctaves"), "put_2", [jr.call(this, "s_1", [jr.JInt(2)]), jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Noise::SetPersistence")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "noisePersistence"), "put_2", [jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Noise::SetLacunarity")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "noiseLacunarity"), "put_2", [jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Checkpoints::SaveCheckpoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Checkpoints::CheckpointExist")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Checkpoints::LoadCheckpoint")], fn() {
                {
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                    let l_save = jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::SaveCheckpoint")])
                    let l_exists = jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::CheckpointExist")])
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
                        True -> {
                        jr.ret(case jr.truth(l_exists) { True -> jr.get_field(this, "inverted") False -> jr.JBool(False) })
                        Nil
                    }
                        False -> Nil
                    }
                    let l_key = jr.cell(jr.call(this, "s_1", [case jr.truth(l_save) { True -> jr.JInt(4) False -> case jr.truth(l_exists) { True -> jr.JInt(2) False -> jr.JInt(3) } }]))
                    let l_horizontal = jr.cell(jr.concat(jr.JStr("__Checkpoints.Position.X"), jr.get(l_key)))
                    let l_vertical = jr.concat(jr.JStr("__Checkpoints.Position.Y"), jr.get(l_key))
                    case jr.truth(l_save) {
                        True -> {
                        let l_x = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
                        let l_y = jr.as_d(jr.call(this, "n_1", [jr.JInt(3)]))
                        let l_selected_owner = jr.cell(jr.JBool(False))
                        jr.for_each("", jr.get_inherited(this, "GDInstruction", "context"), fn(l_candidate) { {
                            case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [l_candidate])) {
                                True -> {
                                jr.set(l_selected_owner, jr.JBool(True))
                                jr.brk("")
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        } })
                        jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_owner) { let l_owner = jr.cell(l_owner) {
                            case jr.truth(case jr.truth(jr.get(l_selected_owner)) { True -> jr.ne(jr.get(l_owner), jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get_inherited(this, "GDInstruction", "selection")])) False -> jr.JBool(False) }) {
                                True -> {
                                jr.cont("")
                                Nil
                            }
                                False -> Nil
                            }
                            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(jr.get(l_owner), "gdObject"), jr.get(l_horizontal), l_x])
                            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(jr.get(l_owner), "gdObject"), l_vertical, l_y])
                            Nil
                        } })
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_owner = jr.cell(jr.get_field(jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get_inherited(this, "GDInstruction", "selection")]), "gdObject"))
                    let l_present = case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get(l_owner), jr.get(l_horizontal)])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get(l_owner), l_vertical]) False -> jr.JBool(False) }
                    case jr.truth(l_exists) {
                        True -> {
                        jr.ret(jr.ne(jr.get_field(this, "inverted"), l_present))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(case jr.truth(jr.not(l_present)) { True -> case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(4)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(4)])]) } False -> jr.JBool(False) }) {
                        True -> {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_x = jr.as_i(case jr.truth(l_present) { True -> jr.to_i(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get(l_owner), jr.get(l_horizontal)])) False -> jr.JInt(0) })
                    let l_y = jr.as_i(case jr.truth(l_present) { True -> jr.to_i(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get(l_owner), l_vertical])) False -> jr.JInt(0) })
                    let l_targets = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_targets])
                    jr.for_each_simple(l_targets, fn(l_target) { {
                        jr.call(l_target, "setPosition_3", [l_x, l_y, jr.call(l_target, "getZP_0", [])])
                        jr.call(l_target, "updateGDObject_1", [jr.JInt(0)])
                        Nil
                    } })
                    jr.ret(jr.JBool(True))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject")], fn() {
                {
                    let l_copies = jr.call(jr.get_field(this, "namedObjects"), "get_1", [jr.call(this, "p_1", [jr.JInt(1)])])
                    case jr.truth(jr.eq(l_copies, jr.JNull)) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(l_copies, "createGrid_10", [jr.get_inherited(this, "GDInstruction", "state"), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(this, "n_1", [jr.JInt(6)]), jr.call(this, "n_1", [jr.JInt(7)]), jr.call(this, "s_1", [jr.JInt(8)]), jr.call(this, "s_1", [jr.JInt(9)]), jr.to_i(jr.call(this, "n_1", [jr.JInt(10)]))])
                    jr.ret(jr.JBool(True))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("RectangularFloodFill::RectangularFloodFill")], fn() {
                {
                    case jr.truth(jr.eq(jr.alen(jr.get_field(this, "floodTiles")), jr.JInt(0))) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                    jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_rectangle) { {
                        jr.call(jr.aget(jr.get_field(this, "floodTiles"), jr.JInt(0)), "fill_6", [jr.get_inherited(this, "GDInstruction", "state"), jr.get_field(l_rectangle, "gdObject"), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "s_1", [jr.JInt(5)]), jr.to_i(jr.call(this, "n_1", [jr.JInt(6)]))])
                        Nil
                    } })
                    jr.ret(jr.JBool(True))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("ChatBubble::ChatBubble::DrawChatBubble")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ChatBubble::ChatBubble::DrawChatBubbleWithNameTag")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [l_name, jr.get_inherited(this, "GDInstruction", "selection")])
                case jr.truth(case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "bubble"), jr.get_static("GDChatBubble", "NONE")) }) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_field(this, "bubble"), "update_4", [jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), jr.call(this, "bubbleString_1", [jr.JInt(0)]), jr.call(this, "bubbleString_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SpriteMasking::Mask")], fn() {
                jr.set(l_masks, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_masks)])
                case jr.truth(jr.call(jr.get(l_masks), "isEmpty_0", [])) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_masked) { {
                    jr.call(l_masked, "clipToSprite_3", [jr.call(jr.get(l_masks), "get_1", [jr.JInt(0)]), jr.get_field(this, "maskAnchorX"), jr.get_field(this, "maskAnchorY")])
                    Nil
                } })
                jr.ret(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])))
            Nil
        }),
        #(False, [jr.JStr("SpriteMasking::MaskWithShapePainter")], fn() {
                jr.set(l_painters, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_painters)])
                case jr.truth(jr.call(jr.get(l_painters), "isEmpty_0", [])) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_masked) { {
                    jr.set_field(l_masked, "fieldMask", jr.get_field(jr.call(jr.get(l_painters), "get_1", [jr.JInt(0)]), "field"))
                    Nil
                } })
                jr.ret(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])))
            Nil
        }),
        #(False, [jr.JStr("CurvedMovement::CreatePathFromSvg")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "curves"), "create_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("CurvedMovement::ScalePath")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "curves"), "scale_3", [jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SetSceneVariableAsBoolean")], fn() {
                jr.set(l_scene_flag, jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]))
                case jr.truth(case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get_inherited(this, "GDInstruction", "scene"), l_name])) { True -> jr.instance_of(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "scene"), l_name]), "Number") False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), l_name, case jr.truth(jr.get(l_scene_flag)) { True -> jr.JInt(1) False -> jr.JInt(0) }])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), l_name, jr.get(l_scene_flag)])
                    Nil
                }
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SceneVariableAsBoolean")], fn() {
                jr.set(l_flag_value, jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "scene"), l_name]))
                jr.set(l_actual_flag, case jr.truth(jr.instance_of(jr.get(l_flag_value), "Number")) { True -> jr.ne(jr.call(jr.get(l_flag_value), "doubleValue_0", []), jr.JInt(0)) False -> jr.call(jr.JBool(True), "equals_1", [jr.get(l_flag_value)]) })
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.eq(jr.get(l_actual_flag), jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]))))
            Nil
        }),
        #(False, [jr.JStr("ToggleSceneVariableAsBoolean")], fn() {
                jr.call(this, "toggle_2", [jr.get_inherited(this, "GDInstruction", "scene"), l_name])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ToggleGlobalVariableAsBoolean")], fn() {
                jr.call(this, "toggle_2", [jr.get_inherited(this, "GDInstruction", "game"), l_name])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("PushNumber")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SceneVariablePushNumber")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "resize_5", [case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PushNumber")])) { True -> jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]) False -> jr.get_inherited(this, "GDInstruction", "scene") }, l_name, jr.JInt(0), jr.call(this, "n_1", [jr.JInt(1)]), jr.JBool(True)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("GlobalVariablePushString")], fn() {
            Nil
        }),
        #(False, [jr.JStr("PushString")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "pushString_3", [case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("GlobalVariablePushString")])) { True -> jr.get_inherited(this, "GDInstruction", "game") False -> jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]) }, l_name, jr.call(this, "s_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ArrayTools::AppendAll")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "appendAll_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.call(this, "p_1", [jr.JInt(1)]), jr.call(this, "p_1", [jr.JInt(2)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ArrayTools::ObjectShuffle")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_target_layer) { {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "reorder_3", [jr.get_field(l_target_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(2)]), jr.JBool(True)])
                    Nil
                } })
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ArrayTools::Shuffle")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ArrayTools::Sort")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "reorder_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.call(this, "p_1", [jr.JInt(1)]), jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ArrayTools::Shuffle")])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("VariableClearChildren")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ClearVariableChildren")], fn() {
                jr.set(l_owner, jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]))
                jr.set(l_children, jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get(l_owner), l_name]))
                case jr.truth(jr.instance_of(jr.get(l_children), "StringArrArr")) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get(l_owner), l_name, jr.new_array("L", 2, [jr.JInt(0), jr.JInt(0)])])
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.ne(jr.get(l_children), jr.JNull)) { True -> jr.call(jr.call(jr.get(l_children), "getClass_0", []), "isArray_0", []) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get(l_owner), l_name, jr.call_static("Array", "newInstance_2", [jr.call(jr.call(jr.get(l_children), "getClass_0", []), "getComponentType_0", []), jr.JInt(0)])])
                    Nil
                }
                    False -> case jr.truth(jr.instance_of(jr.get(l_children), "HashMap")) {
                    True -> {
                    jr.call(jr.get(l_children), "clear_0", [])
                    Nil
                }
                    False -> Nil
                }
                }
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SceneVariableRemoveAt")], fn() {
            Nil
        }),
        #(False, [jr.JStr("GlobalVariableRemoveAt")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "removeAt_3", [case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("GlobalVariableRemoveAt")])) { True -> jr.get_inherited(this, "GDInstruction", "game") False -> jr.get_inherited(this, "GDInstruction", "scene") }, l_name, jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SceneVariableChildCount")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "count_2", [jr.get_inherited(this, "GDInstruction", "scene"), l_name]), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("RemoveVariableAt")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "resize_5", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]), l_name, jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.JInt(0), jr.JBool(False)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("VariableRemoveChild")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "removeChild_3", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]), l_name, jr.call(this, "s_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("VariableChildExists2")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]), jr.concat(jr.concat(l_name, jr.JStr(".")), jr.call(this, "s_1", [jr.JInt(1)]))])))
            Nil
        }),
        #(False, [jr.JStr("VariableChildCount")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "count_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]), l_name]), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("CompareArgumentAsNumber")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call_inherited(this, "GDInstruction", "number_1", [jr.call_static("GDInstructionOperands", "unquote_1", [l_name])]), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("CopyVariableToArgument")], fn() {
            Nil
        }),
        #(False, [jr.JStr("CopyVariableToArgument2")], fn() {
                jr.ret(jr.call(this, "copyToArgument_2", [l_name, jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(this, "p_1", [jr.JInt(1)])])]))
            Nil
        }),
        #(False, [jr.JStr("CopyArgumentToVariable2")], fn() {
                jr.set(l_key, jr.call_static("GDInstructionOperands", "unquote_1", [l_name]))
                case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "containsKey_1", [jr.get(l_key)]))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_destination, jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(this, "p_1", [jr.JInt(1)])]))
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.call_inherited(this, "GDInstruction", "owner_1", [jr.get(l_destination)]), jr.get(l_destination), jr.call_static("GDInstruction", "copyValue_1", [jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "get_1", [jr.get(l_key)])])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SendAsyncRequest")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "request_7", [jr.call(this, "s_1", [jr.JInt(0)]), jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "s_1", [jr.JInt(3)]), jr.call(this, "p_1", [jr.JInt(4)]), jr.call(this, "p_1", [jr.JInt(5)]), jr.new_array("L", 1, [jr.JInt(0)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("UnloadFile")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "unloadStorage_1", [jr.call(this, "s_1", [jr.JInt(0)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SpatialSound::SetSoundPosition")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "game"), "positionSound_4", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SpatialSound::SetListenerPosition")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "game"), "moveListener_3", [jr.call(this, "n_1", [jr.JInt(0)]), jr.call(this, "n_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("GlobalVariableAsBoolean")], fn() {
                jr.set(l_global_flag, jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "game"), l_name]))
                jr.set(l_active_flag, case jr.truth(jr.instance_of(jr.get(l_global_flag), "Number")) { True -> jr.ne(jr.call(jr.get(l_global_flag), "doubleValue_0", []), jr.JInt(0)) False -> jr.call(jr.JBool(True), "equals_1", [jr.get(l_global_flag)]) })
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.eq(jr.get(l_active_flag), jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]))))
            Nil
        }),
        #(False, [jr.JStr("SetGlobalVariableAsBoolean")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "game"), l_name, jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("GlobalVolume")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_inherited(this, "GDInstruction", "game"), "masterVolume_0", []), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("Toolbar::SelectedTool")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "selectedTool"), "compareTo_1", [jr.call(this, "s_1", [jr.JInt(2)])]), jr.call(this, "p_1", [jr.JInt(1)]), jr.JInt(0)])))
            Nil
        }),
        #(False, [jr.JStr("Toolbar::SetTool")], fn() {
                jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "selectedTool", jr.call(this, "s_1", [jr.JInt(2)]))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_button) { {
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "setSwitch_2", [l_button, jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "selectedTool"), "equals_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_field(l_button, "gdObject"), jr.JStr("BuildingName")])])])
                    Nil
                } })
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Toolbar::UpdateToolSelection")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_button) { {
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "justSwitched_2", [l_button, jr.JBool(True)])) {
                        True -> {
                        jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_other_button) { {
                            case jr.truth(jr.ne(l_other_button, l_button)) {
                                True -> {
                                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "setSwitch_2", [l_other_button, jr.JBool(False)])
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        } })
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "selectedTool", jr.JStr("None"))
                jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_button) { {
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "checked_1", [l_button])) {
                        True -> {
                        jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "selectedTool", jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_field(l_button, "gdObject"), jr.JStr("BuildingName")])]))
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SetGlobalVolume")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ModGlobalVolume")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "game"), "setMasterVolume_1", [jr.call(this, "adjusted_2", [jr.call(jr.get_inherited(this, "GDInstruction", "game"), "masterVolume_0", []), jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SetSoundChannelPitch")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetSoundChannelVolume")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetMusicChannelVolume")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ModVolumeMusicCanal")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ModPitchMusicChannel")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ModPlayingOffsetMusicChannel")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ModPlayingOffsetSoundChannel")], fn() {
                jr.ret(jr.call(this, "adjustAudioChannel_0", []))
            Nil
        }),
        #(False, [jr.JStr("SoundChannelPlayingOffset")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MusicChannelPlayingOffset")], fn() {
                jr.set(l_playback, jr.call(case jr.truth(jr.call(jr.JStr("SoundChannelPlayingOffset"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "soundChannels") False -> jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "musicChannels") }, "get_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))]))
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [case jr.truth(jr.eq(jr.get(l_playback), jr.JNull)) { True -> jr.JInt(0) False -> jr.div(jr.call(jr.get_field(jr.get(l_playback), "player"), "getMediaTime_0", []), jr.JDouble(1000000.0)) }, jr.JInt(2)])))
            Nil
        }),
        #(False, [jr.JStr("SoundChannelPitch")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call_static("GDGlobals", "pitch_1", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "soundChannels"), "get_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])]), jr.JInt(2)])))
            Nil
        }),
        #(False, [jr.JStr("StopSoundChannel")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "game"), "stopSoundChannel_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("StopMusicChannel")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "game"), "stopMusicChannel_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("UnloadAllAudio")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "game"), "unloadAllAudio_1", [jr.get_field(this, "channels")])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("MusicPlaying")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "game"), "musicPlaying_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])))
            Nil
        }),
        #(False, [jr.JStr("MusicPaused")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "game"), "musicPaused_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])))
            Nil
        }),
        #(False, [jr.JStr("SoundChannelVolume")], fn() {
                {
                    let l_channel = jr.cell(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "soundChannels"), "get_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))]))
                    jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [case jr.truth(jr.eq(jr.get(l_channel), jr.JNull)) { True -> jr.JInt(0) False -> jr.add(jr.to_d(jr.get_field(jr.get(l_channel), "volume")), jr.get_field(jr.get(l_channel), "volumeFraction")) }, jr.JInt(2)])))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("MusicChannelVolume")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MusicCanalVolume")], fn() {
                jr.set(l_music, jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "musicChannels"), "get_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))]))
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [case jr.truth(jr.eq(jr.get(l_music), jr.JNull)) { True -> jr.JInt(0) False -> jr.add(jr.to_d(jr.get_field(jr.get(l_music), "volume")), jr.get_field(jr.get(l_music), "volumeFraction")) }, jr.JInt(2)])))
            Nil
        }),
        #(False, [jr.JStr("FileSystem::MakeDirectory")], fn() {
            Nil
        }),
        #(False, [jr.JStr("FileSystem.MakeDirectory")], fn() {
                {
                    let l_created = jr.call(jr.call_static("GDDirectories", "getInstance_0", []), "makeDirectory_1", [jr.call(this, "s_1", [jr.JInt(0)])])
                    case jr.truth(jr.not(jr.call(jr.call(this, "p_1", [jr.JInt(1)]), "isEmpty_0", []))) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.call(this, "p_1", [jr.JInt(1)]), case jr.truth(l_created) { True -> jr.get_static("GDDirectories", "OK") False -> jr.get_static("GDDirectories", "ERROR") }])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(l_created)
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("Screenshot::TakeScreenshot")], fn() {
                jr.call(jr.call_static("GDScreenshot", "getInstance_0", []), "save_1", [jr.call(this, "s_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ShowLayer")], fn() {
            Nil
        }),
        #(False, [jr.JStr("HideLayer")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "setLayerVisible_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ShowLayer")])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("LayerVisible")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "layerVisible_1", [jr.call(this, "s_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("SetWindowTitle")], fn() {
                jr.call(jr.get_field(jr.call_static("ABToGBUtil", "getInstance_0", []), "abCanvas"), "setTitle_1", [jr.call(this, "s_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SetAdaptGameResolutionAtRuntime")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "util"), "setAdaptResolution_3", [case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }, case jr.truth(jr.ge(jr.alen(jr.get_field(this, "parameters")), jr.JInt(4))) { True -> jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])) False -> jr.JInt(0) }, case jr.truth(jr.ge(jr.alen(jr.get_field(this, "parameters")), jr.JInt(4))) { True -> jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])) False -> jr.JInt(0) }])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SetGameResolutionResizeMode")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "util"), "setResizeMode_1", [jr.call(this, "s_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("HideCursor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("CacheSouris")], fn() {
                jr.call(jr.call_static("GDPointer", "getInstance_0", []), "setVisible_1", [jr.JBool(False)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ShowCursor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MontreSouris")], fn() {
                jr.call(jr.call_static("GDPointer", "getInstance_0", []), "setVisible_1", [jr.JBool(True)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("IsMouseInsideCanvas")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "mouseInsideCanvas_0", [])))
            Nil
        }),
        #(False, [jr.JStr("CameraBorderLeft")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [jr.call(this, "s_1", [jr.JInt(1)])]), jr.JInt(3)])))
            Nil
        }),
        #(False, [jr.JStr("CameraBorderTop")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [jr.call(this, "s_1", [jr.JInt(1)])]), jr.JInt(3)])))
            Nil
        }),
        #(False, [jr.JStr("CameraBorderRight")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [jr.call(this, "s_1", [jr.JInt(1)])]), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", [])), jr.JInt(3)])))
            Nil
        }),
        #(False, [jr.JStr("CameraBorderBottom")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [jr.call(this, "s_1", [jr.JInt(1)])]), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", [])), jr.JInt(3)])))
            Nil
        }),
        #(False, [jr.JStr("CameraAngle")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraAngles"), "getOrDefault_2", [jr.call(this, "s_1", [jr.JInt(3)]), jr.JDouble(0.0)]), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("SetCameraAngle")], fn() {
            Nil
        }),
        #(False, [jr.JStr("RotateCamera")], fn() {
                jr.set(l_angle_layer, jr.call(this, "s_1", [jr.JInt(3)]))
                jr.set(l_previous_angle, jr.as_d(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraAngles"), "getOrDefault_2", [jr.get(l_angle_layer), jr.JDouble(0.0)])))
                jr.set(l_angle_value, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                {
                jr.switch(jr.call(this, "p_1", [jr.JInt(1)]), [
                #(False, [jr.JStr("+")], fn() {
                        jr.set(l_angle_value, jr.as_d(jr.add(jr.get(l_previous_angle), jr.get(l_angle_value))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("-")], fn() {
                        jr.set(l_angle_value, jr.as_d(jr.sub(jr.get(l_previous_angle), jr.get(l_angle_value))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("*")], fn() {
                        jr.set(l_angle_value, jr.as_d(jr.mul(jr.get(l_previous_angle), jr.get(l_angle_value))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("/")], fn() {
                        case jr.truth(jr.eq(jr.get(l_angle_value), jr.JDouble(0.0))) {
                            True -> {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.set(l_angle_value, jr.as_d(jr.div(jr.get(l_previous_angle), jr.get(l_angle_value))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("=")], fn() {
                    Nil
                }),
                #(False, [jr.JStr("")], fn() {
                        jr.brk("")
                    Nil
                }),
                #(True, [], fn() {
                        jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Camera rotation operator "), jr.call(this, "p_1", [jr.JInt(1)]))]))
                    Nil
                })])
                Nil
                }
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraAngles"), "put_2", [jr.get(l_angle_layer), jr.get(l_angle_value)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SetGameResolutionSize")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "util"), "setResolution_2", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("FollowObjectsWithCamera::FollowObjectsWithCamera")], fn() {
            Nil
        }),
        #(False, [jr.JStr("FollowObjectsWithCamera::FollowMultipleObjectsWithCamera")], fn() {
                jr.ret(jr.call(this, "followGroup_0", []))
            Nil
        }),
        #(False, [jr.JStr("CopyCameraSettings::CopyCameraSettings")], fn() {
                jr.ret(jr.call(this, "copyView_0", []))
            Nil
        }),
        #(False, [jr.JStr("TravelToRandomPositions::TravelToRandomPositions")], fn() {
                jr.ret(jr.call(this, "travel_2", [l_index, l_picked]))
            Nil
        }),
        #(False, [jr.JStr("Tween::TweenSceneVariableNumber3")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "startSceneVariable_8", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get_inherited(this, "GDInstruction", "variables"), jr.call(this, "s_1", [jr.JInt(1)]), jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(this, "p_1", [jr.JInt(2)])]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "s_1", [jr.JInt(4)]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.call_static("Math", "round_1", [jr.mul(jr.JDouble(1000.0), jr.call(this, "n_1", [jr.JInt(5)]))])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Tween::TweenCameraPosition")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "startCamera_7", [jr.get_inherited(this, "GDInstruction", "state"), jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(4)]), jr.sub(jr.call(this, "n_1", [jr.JInt(2)]), jr.div(jr.to_d(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", [])), jr.JDouble(2.0))), jr.sub(jr.call(this, "n_1", [jr.JInt(3)]), jr.div(jr.to_d(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", [])), jr.JDouble(2.0))), jr.call(this, "s_1", [jr.JInt(6)]), jr.call_static("Math", "round_1", [jr.call(this, "n_1", [jr.JInt(5)])])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ZoomCamera")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "setCameraZoom_2", [jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SetCameraCenterX")], fn() {
                jr.ret(jr.call(this, "moveCamera_1", [jr.JBool(True)]))
            Nil
        }),
        #(False, [jr.JStr("SetCameraCenterY")], fn() {
                jr.ret(jr.call(this, "moveCamera_1", [jr.JBool(False)]))
            Nil
        }),
        #(False, [jr.JStr("ClampCamera")], fn() {
                jr.call(this, "clampCamera_0", [])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("DragCameraWithPointer::DragCameraWithPointer")], fn() {
                jr.call(this, "dragCamera_0", [])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("PauseMusicChannel")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ResumeMusicChannel")], fn() {
            Nil
        }),
        #(False, [jr.JStr("RePlaySoundCanal")], fn() {
            Nil
        }),
        #(False, [jr.JStr("PauseSoundCanal")], fn() {
            Nil
        }),
        #(False, [jr.JStr("FadeMusicVolume")], fn() {
            Nil
        }),
        #(False, [jr.JStr("FadeSoundVolume")], fn() {
                jr.set(l_channel, jr.as_i(jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))))
                case jr.truth(jr.ge(jr.get(l_channel), jr.JInt(0))) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "channel_5", [jr.get_inherited(this, "GDInstruction", "game"), jr.get(l_channel), jr.get_field(this, "type"), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), jr.call(this, "n_1", [jr.JInt(3)])])
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("MouseX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("CursorX")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraX"), "getOrDefault_2", [jr.call(this, "s_1", [jr.JInt(3)]), jr.JInt(0)])), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("MouseY")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SourisY")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", []), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraY"), "getOrDefault_2", [jr.call(this, "s_1", [jr.JInt(3)]), jr.JInt(0)])), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("SoundPaused")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "game"), "soundPaused_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])))
            Nil
        }),
        #(False, [jr.JStr("SoundStopped")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "game"), "soundStopped_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])))
            Nil
        }),
        #(False, [jr.JStr("SoundPlaying")], fn() {
                jr.set(l_sound_index, jr.as_i(jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))))
                jr.ret(jr.ne(jr.get_field(this, "inverted"), case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "game"), "soundPaused_1", [jr.get(l_sound_index)]))) { True -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "game"), "soundStopped_1", [jr.get(l_sound_index)])) False -> jr.JBool(False) }))
            Nil
        }),
        #(False, [jr.JStr("VarScene")], fn() {
                case jr.truth(jr.call(l_name, "contains_1", [jr.JStr("[")])) {
                    True -> {
                    let l_reference = jr.call_inherited(this, "GDInstruction", "structurePath_1", [l_name])
                    let l_left = jr.as_d(case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get_inherited(this, "GDInstruction", "scene"), l_reference])) { True -> jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "scene"), l_reference]), "doubleValue_0", []) False -> jr.JInt(0) })
                    jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [l_left, jr.JInt(1)])))
                    Nil
                }
                    False -> Nil
                }
            Nil
        }),
        #(False, [jr.JStr("NumberVariable")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call_inherited(this, "GDInstruction", "number_1", [l_name]), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("StringVariable")], fn() {
                jr.set(l_string_field, case jr.truth(jr.call(l_name, "contains_1", [jr.JStr("].")])) { True -> jr.call_inherited(this, "GDInstruction", "structurePath_1", [l_name]) False -> l_name })
                jr.set(l_string_owner, jr.call_inherited(this, "GDInstruction", "owner_1", [jr.get(l_string_field)]))
                jr.set(l_current_text, case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get(l_string_owner), jr.get(l_string_field)])) { True -> jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get(l_string_owner), jr.get(l_string_field)]), "toString_0", []) False -> jr.JStr("") })
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get(l_current_text), "compareTo_1", [jr.call(this, "s_1", [jr.JInt(2)])]), jr.call(this, "p_1", [jr.JInt(1)]), jr.JInt(0)])))
            Nil
        }),
        #(False, [jr.JStr("SetStringVariable")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]), case jr.truth(jr.call(l_name, "contains_1", [jr.JStr("].")])) { True -> jr.call_inherited(this, "GDInstruction", "structurePath_1", [l_name]) False -> l_name }, jr.call(this, "s_1", [jr.JInt(2)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("JSONToVariableStructure2")], fn() {
            Nil
        }),
        #(False, [jr.JStr("JSONToGlobalVariableStructure")], fn() {
                jr.set(l_serialized, jr.call(this, "s_1", [jr.JInt(0)]))
                case jr.truth(jr.call(jr.get(l_serialized), "isEmpty_0", [])) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_parsed, jr.new("JSONObject", [jr.get(l_serialized)]))
                jr.set(l_destination_path, jr.call(this, "p_1", [jr.JInt(1)]))
                jr.set(l_destination_owner, case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("JSONToVariableStructure2")])) { True -> jr.get_inherited(this, "GDInstruction", "scene") False -> jr.get_inherited(this, "GDInstruction", "game") })
                case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get(l_destination_owner), jr.get(l_destination_path)])) {
                    True -> {
                    jr.call(this, "readStructure_2", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get(l_destination_owner), jr.get(l_destination_path)]), jr.get(l_parsed)])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get(l_destination_owner), jr.get(l_destination_path), jr.call(this, "jsonValue_1", [jr.get(l_parsed)])])
                    Nil
                }
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ModVarGlobalTxt")], fn() {
                jr.set(l_global_text_path, jr.call_inherited(this, "GDInstruction", "structurePath_1", [l_name]))
                jr.set(l_field_dot, jr.as_i(jr.call(jr.get(l_global_text_path), "indexOf_1", [jr.JChar(46)])))
                jr.set(l_root_field, case jr.truth(jr.gt(jr.get(l_field_dot), jr.JInt(0))) { True -> jr.call(jr.get(l_global_text_path), "substring_2", [jr.JInt(0), jr.get(l_field_dot)]) False -> jr.get(l_global_text_path) })
                case jr.truth(case jr.truth(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "implicitStructureStrings"), "containsKey_1", [jr.get(l_global_text_path)])) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get_inherited(this, "GDInstruction", "game"), jr.get(l_root_field)])) }) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "implicitStructureStrings"), "put_2", [jr.get(l_global_text_path), jr.call(this, "s_1", [jr.JInt(2)])])
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "game"), jr.get(l_global_text_path), jr.call(this, "s_1", [jr.JInt(2)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ModVarGlobal")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "game"), l_name, jr.call(this, "adjusted_2", [jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get_inherited(this, "GDInstruction", "game"), l_name]), jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ModVarSceneTxt")], fn() {
                jr.set(l_text_path, jr.call_inherited(this, "GDInstruction", "structurePath_1", [l_name]))
                jr.set(l_text_prefix, case jr.truth(case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_text_path)]) False -> jr.JBool(False) }) { True -> jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_text_path)])]) False -> jr.JStr("") })
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_text_path), jr.concat(jr.get(l_text_prefix), jr.call(this, "s_1", [jr.JInt(2)]))])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ModVarScene")], fn() {
                jr.set(l_numeric_path, jr.call_inherited(this, "GDInstruction", "structurePath_1", [l_name]))
                jr.set(l_next, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                jr.set(l_accumulate, case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(2)]), "contains_1", [jr.JStr("TimeDelta(")])) { True -> case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("-"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])]) } False -> jr.JBool(False) })
                jr.set(l_stored, jr.as_d(case jr.truth(case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_numeric_path)])) }) { True -> jr.JInt(0) False -> jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_numeric_path)]), "doubleValue_0", []) }))
                jr.set(l_prior, jr.as_d(case jr.truth(jr.get(l_accumulate)) { True -> jr.add(jr.get(l_stored), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sceneFractions"), "getOrDefault_2", [jr.get(l_numeric_path), jr.JDouble(0.0)])) False -> jr.get(l_stored) }))
                jr.set(l_result, jr.as_d(jr.JDouble(0.0)))
                {
                jr.switch(jr.call(this, "p_1", [jr.JInt(1)]), [
                #(False, [jr.JStr("+")], fn() {
                        jr.set(l_result, jr.as_d(jr.add(jr.get(l_prior), jr.get(l_next))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("-")], fn() {
                        jr.set(l_result, jr.as_d(jr.sub(jr.get(l_prior), jr.get(l_next))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("*")], fn() {
                        jr.set(l_result, jr.as_d(jr.mul(jr.get(l_prior), jr.get(l_next))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("/")], fn() {
                        jr.set(l_result, jr.as_d(jr.div(jr.get(l_prior), jr.get(l_next))))
                        jr.brk("")
                    Nil
                }),
                #(True, [], fn() {
                        jr.set(l_result, jr.as_d(jr.get(l_next)))
                    Nil
                })])
                Nil
                }
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_numeric_path), jr.get(l_result)])
                case jr.truth(case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(2)]), "contains_1", [jr.JStr(".DraggableSliderControl::")])) { True -> jr.JBool(True) False -> case jr.truth(case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(2)]), "contains_1", [jr.JStr("/")])) { True -> jr.JBool(True) False -> jr.call(jr.call(this, "p_1", [jr.JInt(2)]), "contains_1", [jr.JStr("ExtendedMath::")]) } False -> jr.JBool(False) }) { True -> jr.ne(jr.get(l_result), jr.call_static("Math", "rint_1", [jr.get(l_result)])) False -> jr.JBool(False) } }) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sliderNumbers"), "put_2", [jr.get(l_numeric_path), jr.get(l_result)])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sliderNumbers"), "remove_1", [jr.get(l_numeric_path)])
                    Nil
                }
                }
                case jr.truth(jr.get(l_accumulate)) {
                    True -> {
                    let l_written = jr.as_d(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_numeric_path)]), "doubleValue_0", []))
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sceneFractions"), "put_2", [jr.get(l_numeric_path), jr.sub(jr.get(l_result), l_written)])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sceneFractions"), "remove_1", [jr.get(l_numeric_path)])
                    Nil
                }
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SetNumberVariable")], fn() {
                case jr.truth(case jr.truth(jr.call(l_name, "contains_1", [jr.JStr("].")])) { True -> jr.gt(jr.call(l_name, "indexOf_1", [jr.JChar(91)]), jr.JInt(0)) False -> jr.JBool(False) }) {
                    True -> {
                    let l_field = jr.call_inherited(this, "GDInstruction", "structurePath_1", [l_name])
                    let l_root = jr.call_inherited(this, "GDInstruction", "owner_1", [l_field])
                    let l_prior_child_value = jr.as_d(case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JInt(0) False -> jr.call_inherited(this, "GDInstruction", "numericVariable_2", [l_root, l_field]) })
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [l_root, l_field, jr.call(this, "adjusted_2", [l_prior_child_value, jr.JInt(1)])])
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_name, "contains_1", [jr.JStr(".")])) { True -> jr.not(jr.call(l_name, "startsWith_1", [jr.JStr("this.")])) False -> jr.JBool(False) }) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]), jr.call(l_name, "substring_2", [jr.JInt(0), jr.call(l_name, "indexOf_1", [jr.JChar(46)])])]) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> case jr.truth(case jr.truth(jr.gt(jr.call(l_name, "indexOf_1", [jr.JChar(91)]), jr.JInt(0))) { True -> jr.call(l_name, "endsWith_1", [jr.JStr("]")]) False -> jr.JBool(False) }) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]), jr.call(l_name, "substring_2", [jr.JInt(0), jr.call(l_name, "indexOf_1", [jr.JChar(91)])])]) False -> jr.JBool(False) } }) {
                    True -> {
                    let l_path = jr.call_inherited(this, "GDInstruction", "structurePath_1", [l_name])
                    let l_variable_owner = jr.call_inherited(this, "GDInstruction", "owner_1", [l_path])
                    let l_old_value = jr.as_d(case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JInt(0) False -> jr.call_inherited(this, "GDInstruction", "numericVariable_2", [l_variable_owner, l_path]) })
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [l_variable_owner, l_path, jr.call(this, "adjusted_2", [l_old_value, jr.JInt(1)])])
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]), l_name]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.call_inherited(this, "GDInstruction", "owner_1", [l_name]), l_name, jr.call(this, "n_1", [jr.JInt(2)])])
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_previous, jr.as_d(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventNumbers"), "getOrDefault_2", [l_name, jr.JDouble(0.0)])))
                jr.set(l_operand, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                {
                jr.switch(jr.call(this, "p_1", [jr.JInt(1)]), [
                #(False, [jr.JStr("+")], fn() {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventNumbers"), "put_2", [l_name, jr.add(jr.get(l_previous), jr.get(l_operand))])
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("-")], fn() {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventNumbers"), "put_2", [l_name, jr.sub(jr.get(l_previous), jr.get(l_operand))])
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("*")], fn() {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventNumbers"), "put_2", [l_name, jr.mul(jr.get(l_previous), jr.get(l_operand))])
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("/")], fn() {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventNumbers"), "put_2", [l_name, jr.div(jr.get(l_previous), jr.get(l_operand))])
                        jr.brk("")
                    Nil
                }),
                #(True, [], fn() {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventNumbers"), "put_2", [l_name, jr.get(l_operand)])
                    Nil
                })])
                Nil
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("PinchGesture::IsPinching")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pinching_0", [])))
            Nil
        }),
        #(False, [jr.JStr("TouchX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("TouchY")], fn() {
                jr.set(l_horizontal, jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TouchX")]))
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "touchCoordinate_2", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.get(l_horizontal)]), case jr.truth(jr.get(l_horizontal)) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [jr.call(this, "s_1", [jr.JInt(4)])]) False -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [jr.call(this, "s_1", [jr.JInt(4)])]) }), jr.JInt(2)])))
            Nil
        }),
        #(False, [jr.JStr("HasTouchEnded")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "ended_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])))
            Nil
        }),
        #(False, [jr.JStr("SystemInfo::HasTouchScreen")], fn() {
                jr.set(l_touch_screen_factory, jr.call_static("TouchScreenFactory", "getInstance_0", []))
                jr.ret(jr.ne(jr.get_field(this, "inverted"), case jr.truth(jr.call(jr.get(l_touch_screen_factory), "isTouch_0", [])) { True -> case jr.truth(jr.not(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "isFingerControls_0", []))) { True -> jr.JBool(True) False -> jr.ne(jr.call(jr.get(l_touch_screen_factory), "getTouchScreenType_0", []), jr.get_field(jr.call_static("TouchScreenTypesFactory", "getInstance_0", []), "NOTOUCH")) } False -> jr.JBool(False) }))
            Nil
        }),
        #(False, [jr.JStr("SystemInfo::IsPreview")], fn() {
                jr.ret(jr.get_field(this, "inverted"))
            Nil
        }),
        #(False, [jr.JStr("AnyKeyReleased")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "anyKeyReleased_0", [])))
            Nil
        }),
        #(False, [jr.JStr("VoiceRecognition::StartListening")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "voiceRecognition"), "listen_1", [jr.call(this, "s_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("VoiceRecognition::OnSuccess")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "voiceRecognition"), "success_0", [])))
            Nil
        }),
        #(False, [jr.JStr("VoiceRecognition::OnError")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "voiceRecognition"), "failed_0", [])))
            Nil
        }),
        #(False, [jr.JStr("Gamepads::C_Any_Button_pressed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "buttonHeld_2", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.JStr("")])))
            Nil
        }),
        #(False, [jr.JStr("Gamepads::C_Button_released")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "buttonReleased_2", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.call(this, "s_1", [jr.JInt(2)])])))
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::StickForce")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::StickAngle")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "touchStick_3", [jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), jr.call(this, "s_1", [jr.JInt(4)]), jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("StickAngle")])]), jr.call(this, "p_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])])))
            Nil
        }),
        #(False, [jr.JStr("Gamepads::StickForce")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stick_3", [jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), jr.call(this, "s_1", [jr.JInt(4)]), jr.JBool(False)]), jr.call(this, "p_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])])))
            Nil
        }),
        #(False, [jr.JStr("Gamepads::IsButtonJustPressed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "gamepadJustPressed_2", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.call(this, "s_1", [jr.JInt(2)])])))
            Nil
        }),
        #(False, [jr.JStr("Gamepads::C_any_button_released")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "anyGamepadButtonReleased_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])))
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::HasTouchStartedOnScreenSide")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "touchBeganOnSide_2", [jr.call(jr.JStr("Left"), "equalsIgnoreCase_1", [jr.call(this, "s_1", [jr.JInt(2)])]), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", [])])))
            Nil
        }),
        #(False, [jr.JStr("Player::IsSteppingOnFloor")], fn() {
                {
                    let l_end = jr.as_i(jr.sub(jr.alen(jr.get_field(this, "parameters")), jr.JInt(1)))
                    let l_animation_index = jr.as_i(jr.call_static("Integer", "parseInt_1", [jr.call(this, "p_1", [l_end])]))
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                    jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_player) { {
                        case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "grounded_1", [l_player]))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.call(this, "p_1", [l_animation_index]), "equals_1", [jr.call(jr.get_field(l_player, "gdObject"), "getAnimationFromIndex_1", [jr.get_field(jr.get_field(l_player, "gdObject"), "animation")])])) }) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        let l_frame = jr.as_i(jr.call(jr.call(l_player, "getIndexedAnimationInterface_0", []), "getFrame_0", []))
                        {
                            let l_i = jr.cell(jr.as_i(jr.add(l_animation_index, jr.JInt(1))))
                            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_end) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                            case jr.truth(jr.eq(l_frame, jr.call_static("Integer", "parseInt_1", [jr.call(this, "p_1", [jr.get(l_i)])]))) {
                                True -> {
                                jr.ret(jr.not(jr.get_field(this, "inverted")))
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        })
                            Nil
                        }
                        Nil
                    } })
                    jr.ret(jr.get_field(this, "inverted"))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::RequestPointerLock")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "request_2", [jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::ExitPointerLock")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "exit_0", [])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::isPointerActuallyLocked")], fn() {
                jr.ret(jr.get_field(this, "inverted"))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::isPointerLockUnavailable")], fn() {
                jr.ret(jr.not(jr.get_field(this, "inverted")))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::isPointerLocked")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::isEmulatingPointerLock")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "active_0", [])))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::IsMoving")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "hover_2", [jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])])
                jr.ret(jr.ne(jr.get_field(this, "inverted"), case jr.truth(jr.ne(jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "dx"), jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "dy"), jr.JDouble(0.0)) }))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::MovementX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::MovementY")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "hover_2", [jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])])
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("MovementX")])) { True -> jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "dx") False -> jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "dy") }, jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::TouchSpeedFactor")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "touchSpeed"), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::SetMovementX")], fn() {
                jr.set_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "dx", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "dx"), jr.JInt(1)])))
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::SetMovementY")], fn() {
                jr.set_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "dy", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "dy"), jr.JInt(1)])))
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("MousePointerLock::SetTouchSpeedFactor")], fn() {
                jr.set_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "touchSpeed", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "relativePointer"), "touchSpeed"), jr.JInt(1)])))
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("CursorMovement::CursorIsMoving")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cursorMoving_2", [jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])])))
            Nil
        }),
        #(False, [jr.JStr("CursorMovement::CursorStayStill")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cursorStill_3", [jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", []), jr.call(this, "n_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("Gamepads::C_Controller_X_is_connected")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.not(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "gamepadType_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))]), "isEmpty_0", []))))
            Nil
        }),
        #(False, [jr.JStr("Gamepads::C_Controller_type")], fn() {
                {
                    let l_controller_player = jr.as_d(jr.call(this, "n_1", [jr.JInt(1)]))
                    let l_controller_type = jr.call(this, "s_1", [jr.JInt(2)])
                    case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_controller_player, jr.JDouble(1.0))) { True -> jr.JBool(True) False -> jr.gt(l_controller_player, jr.JDouble(5.0)) }) { True -> jr.JBool(True) False -> jr.ne(l_controller_player, jr.to_d(jr.to_i(l_controller_player))) }) { True -> jr.JBool(True) False -> jr.call(l_controller_type, "isEmpty_0", []) }) {
                        True -> {
                        jr.ret(jr.get_field(this, "inverted"))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_controller_name = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "gamepadType_1", [jr.to_i(l_controller_player)])
                    let l_length = jr.as_i(jr.call(l_controller_type, "length_0", []))
                    {
                        let l_offset = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.le(jr.get(l_offset), jr.sub(jr.call(l_controller_name, "length_0", []), l_length)) }, fn() { jr.incr(fn() { jr.get(l_offset) }, fn(jv) { jr.set(l_offset, jv) }, 1, True) Nil }, fn() {
                        case jr.truth(jr.call(l_controller_name, "regionMatches_5", [jr.JBool(True), jr.get(l_offset), l_controller_type, jr.JInt(0), l_length])) {
                            True -> {
                            jr.ret(jr.not(jr.get_field(this, "inverted")))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    })
                        Nil
                    }
                    jr.ret(jr.get_field(this, "inverted"))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("Gamepads::C_Axis_pushed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::IsDirectionPushed4Way")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "held_1", [jr.call(this, "s_1", [jr.JInt(3)])])))
            Nil
        }),
        #(False, [jr.JStr("Gamepads::C_Button_pressed")], fn() {
                case jr.truth(jr.gt(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "gamepadCount_0", []), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "buttonHeld_2", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.call(this, "s_1", [jr.JInt(2)])])))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "held_1", [jr.call(this, "s_1", [jr.JInt(2)])])))
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::IsButtonPressed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "held_1", [jr.call(this, "s_1", [jr.JInt(2)])])))
            Nil
        }),
        #(False, [jr.JStr("BackButton::onBackButtonPressed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "justPressed_1", [jr.JStr("Escape")])))
            Nil
        }),
        #(False, [jr.JStr("KeyFromTextPressed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("KeyPressed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "held_1", [jr.call(this, "s_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("DeviceVibration::StartVibration")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "vibration"), "start_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(0)]))])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("DeviceVibration::StartVibrationPattern")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "vibration"), "startPattern_1", [jr.call(this, "s_1", [jr.JInt(0)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SaveState::SetVariableSaveConfiguration")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "saves"), "configure_3", [jr.call(this, "p_1", [jr.JInt(1)]), case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }, jr.call(this, "s_1", [jr.JInt(3)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SaveState::SaveJustSucceeded")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SaveState::SaveJustFailed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SaveState::LoadJustSucceeded")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SaveState::LoadJustFailed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "saves"), "completed_3", [jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("SaveState::Save")]), jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Succeeded")]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])])))
            Nil
        }),
        #(False, [jr.JStr("SaveState::TimeSinceLastSave")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SaveState::TimeSinceLastLoad")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "saves"), "elapsed_2", [jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Save")]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", [])]), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("DeviceSensors::ActivateOrientationListener")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "listenForOrientation_1", [jr.JBool(True)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("DeviceSensors::DeactivateOrientationListener")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "listenForOrientation_1", [jr.JBool(False)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("DeviceSensors::OrientationSensorActive")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "orientationActive_0", [])))
            Nil
        }),
        #(False, [jr.JStr("DeviceVibration::StopVibration")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "vibration"), "stop_0", [])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ResetTimer")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "resetTimer_1", [jr.call(this, "s_1", [jr.JInt(1)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("NoCollisionPoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("AnyCollisionPoint")], fn() {
                {
                    let l_require_hit = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AnyCollisionPoint")])
                    let l_point_x = jr.as_d(jr.call(this, "n_1", [jr.JInt(1)]))
                    let l_point_y = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
                    jr.call_inherited(this, "GDInstruction", "collect_2", [l_name, jr.get_inherited(this, "GDInstruction", "selection")])
                    jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_candidate) { {
                        case jr.truth(case jr.truth(jr.not(jr.call(l_candidate, "isDestroyed_0", []))) { True -> jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "contains_3", [l_candidate, jr.to_i(jr.call_static("Math", "round_1", [jr.add(l_point_x, jr.mul(jr.get_field(this, "originX"), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_candidate, "gdObject"), "scaleX")])))])), jr.to_i(jr.call_static("Math", "round_1", [jr.add(l_point_y, jr.mul(jr.get_field(this, "originY"), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_candidate, "gdObject"), "scaleY")])))]))]) False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.ne(jr.get_field(this, "inverted"), l_require_hit))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    jr.ret(jr.eq(jr.get_field(this, "inverted"), l_require_hit))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("NoCursorOnVisibleObject")], fn() {
            Nil
        }),
        #(False, [jr.JStr("NoCursorOnObject")], fn() {
            Nil
        }),
        #(False, [jr.JStr("CursorOnAny")], fn() {
                jr.set(l_match_required, jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CursorOnAny")]))
                jr.set(l_visible_only, jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("NoCursorOnVisibleObject")]))
                jr.call_inherited(this, "GDInstruction", "collect_2", [l_name, jr.get_inherited(this, "GDInstruction", "selection")])
                jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_candidate) { {
                    case jr.truth(case jr.truth(jr.get(l_visible_only)) { True -> jr.not(jr.call(l_candidate, "isVisible_0", [])) False -> jr.JBool(False) }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(case jr.truth(jr.not(jr.call(l_candidate, "isDestroyed_0", []))) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "overPointer_3", [l_candidate, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])]) False -> jr.JBool(False) }) {
                        True -> {
                        jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get(l_match_required)))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                jr.ret(jr.eq(jr.get_field(this, "inverted"), jr.get(l_match_required)))
            Nil
        }),
        #(False, [jr.JStr("NoJoystickPressed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [l_name, jr.get_inherited(this, "GDInstruction", "selection")])
                jr.set(l_joystick_pressed, jr.JBool(False))
                jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_joystick) { {
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressing_1", [l_joystick])) {
                        True -> {
                        jr.set(l_joystick_pressed, jr.JBool(True))
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                jr.ret(jr.ne(jr.get_field(this, "inverted"), case jr.truth(jr.call(jr.JStr("NoJoystickPressed"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.not(jr.get(l_joystick_pressed)) False -> jr.get(l_joystick_pressed) }))
            Nil
        }),
        #(False, [jr.JStr("MouseButtonFromTextPressed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SourisBouton")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MouseButtonPressed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pointerDown_1", [jr.call(this, "s_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("SwipeGesture::EnableSwipeDetection")], fn() {
                jr.set_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe"), "enabled", jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]))
                case jr.truth(jr.not(jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe"), "enabled"))) {
                    True -> {
                    jr.set_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe"), "active", jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SwipeGesture::SetLayer")], fn() {
                jr.set_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe"), "layer", jr.call(this, "s_1", [jr.JInt(2)]))
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SwipeGesture::DrawSwipe")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                case jr.truth(jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe"), "active")) {
                    True -> {
                    jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_painter) { {
                        case jr.truth(jr.instance_of(jr.get_field(l_painter, "primitiveDrawing"), "GDPrimitiveDrawing")) {
                            True -> {
                            let l_swipe = jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe")
                            jr.call(jr.get_field(l_painter, "primitiveDrawing"), "draw_6", [jr.JBool(False), jr.sub(jr.get_field(l_swipe, "x"), jr.call(l_painter, "getXP_0", [])), jr.sub(jr.get_field(l_swipe, "y"), jr.call(l_painter, "getYP_0", [])), jr.sub(jr.get_field(l_swipe, "lastX"), jr.call(l_painter, "getXP_0", [])), jr.sub(jr.get_field(l_swipe, "lastY"), jr.call(l_painter, "getYP_0", [])), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))])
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
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SwipeGesture::IsSwipeInProgress")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe"), "active")))
            Nil
        }),
        #(False, [jr.JStr("SwipeGesture::HasSwipeJustEnded")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.eq(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", []), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe"), "endFrame"))))
            Nil
        }),
        #(False, [jr.JStr("SwipeGesture::SwipeDirection_4way")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe"), "direction_1", [jr.call(this, "s_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("SwipeGesture::Distance")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SwipeGesture::Duration")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "swipe"), "value_2", [jr.get_field(this, "type"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", [])]), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("AnyKeyPressed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "anyKeyPressed_0", [])))
            Nil
        }),
        #(False, [jr.JStr("NbObjet")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call_inherited(this, "GDInstruction", "countInstances_2", [l_name, jr.gt(jr.alen(jr.get_inherited(this, "GDInstruction", "instanceFilters")), jr.JInt(0))]), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("KeyReleased")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "justReleased_1", [jr.call(this, "s_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("MouseButtonReleased")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pointerReleased_1", [jr.call(this, "s_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("Physics2::GravityY")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "changeGravityY_1", [this])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Physics2::PrismaticJointLimitsEnabled")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::PrismaticJointMotorEnabled")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::RevoluteJointLimitsEnabled")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::RevoluteJointMotorEnabled")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::WheelJointMotorEnabled")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.ne(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "jointValue_2", [jr.call(jr.get_field(this, "type"), "substring_1", [jr.call(jr.JStr("Physics2::"), "length_0", [])]), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))]), jr.JDouble(0.0))))
            Nil
        }),
        #(False, [jr.JStr("Physics2::DistanceJointDampingRatio")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::DistanceJointFrequency")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::DistanceJointLength")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::EnablePrismaticJointLimits")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::EnablePrismaticJointMotor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::EnableRevoluteJointMotor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::EnableWheelJointMotor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::FrictionJointMaxForce")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::FrictionJointMaxTorque")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::GearJointRatio")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::MotorJointAngularOffset")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::MotorJointCorrectionFactor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::MotorJointMaxForce")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::MotorJointMaxTorque")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::MotorJointOffset")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::MouseJointDampingRatio")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::MouseJointFrequency")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::MouseJointMaxForce")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::PrismaticJointLimits")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::PrismaticJointMaxMotorForce")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::PrismaticJointMotorSpeed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::RevoluteJointLimits")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::RevoluteJointMaxMotorTorque")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::RopeJointMaxLength")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::WeldJointDampingRatio")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::WeldJointFrequency")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::WheelJointDampingRatio")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::WheelJointFrequency")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::RevoluteJointMotorSpeed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::EnableRevoluteJointLimits")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::WheelJointMaxMotorTorque")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::WheelJointMotorSpeed")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "adjustJoint_2", [jr.get_field(this, "type"), this])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Physics2::Gravity")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "gravity_2", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Physics2::TimeScale")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "timeScale_1", [jr.call(this, "n_1", [jr.JInt(2)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Physics2::JointReactionForce")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "reactionForce_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))]), jr.JInt(3)])))
            Nil
        }),
        #(False, [jr.JStr("Physics2::MouseJointTarget")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "target_3", [jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)])])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("Physics2::Remove joint")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "remove_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("HasAnyTouchOrMouseStarted")], fn() {
            Nil
        }),
        #(False, [jr.JStr("HasAnyTouchStarted")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "touchStarted")))
            Nil
        }),
        #(False, [jr.JStr("KeyFromTextJustPressed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "justPressed_1", [jr.call(this, "s_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("SetBooleanVariable")], fn() {
                case jr.truth(jr.call(l_name, "contains_1", [jr.JStr(".")])) {
                    True -> {
                    let l_boolean_owner = jr.call_inherited(this, "GDInstruction", "owner_1", [l_name])
                    let l_current = case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_boolean_owner, l_name])) { True -> jr.call(jr.JBool(True), "equals_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_boolean_owner, l_name])]) False -> jr.JBool(False) }
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [l_boolean_owner, l_name, case jr.truth(jr.call(jr.JStr("Toggle"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.not(l_current) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }])
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventNumbers"), "put_2", [l_name, case jr.truth(jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JDouble(1.0) False -> jr.JDouble(0.0) }])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("BooleanVariable")], fn() {
                case jr.truth(jr.call(l_name, "contains_1", [jr.JStr(".")])) {
                    True -> {
                    let l_boolean_owner = jr.call_inherited(this, "GDInstruction", "owner_1", [l_name])
                    let l_current = case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_boolean_owner, l_name])) { True -> jr.call(jr.JBool(True), "equals_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_boolean_owner, l_name])]) False -> jr.JBool(False) }
                    jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.eq(l_current, jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]))))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.eq(jr.ne(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventNumbers"), "getOrDefault_2", [l_name, jr.JDouble(0.0)]), jr.JInt(0)), jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]))))
            Nil
        }),
        #(False, [jr.JStr("VarGlobalTxt")], fn() {
                {
                    let l_variable = jr.call_inherited(this, "GDInstruction", "structurePath_1", [l_name])
                    let l_value = case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get_inherited(this, "GDInstruction", "game"), l_variable])) { True -> jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "game"), l_variable])]) False -> jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "game"), "implicitStructureStrings"), "getOrDefault_2", [l_variable, jr.JStr("")]) }
                    jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDInstructionOperands", "compare_3", [jr.call(l_value, "compareTo_1", [jr.call(this, "s_1", [jr.JInt(2)])]), jr.call(this, "p_1", [jr.JInt(1)]), jr.JInt(0)])))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("BuiltinCommonInstructions::CompareStrings")], fn() {
                case jr.truth(case jr.truth(jr.call(l_name, "endsWith_1", [jr.JStr(".ObjectName()")])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasPointerInput_0", []) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(l_name, "substring_2", [jr.JInt(0), jr.sub(jr.call(l_name, "length_0", []), jr.call(jr.JStr(".ObjectName()"), "length_0", []))]), jr.get_inherited(this, "GDInstruction", "selection")])
                    jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_candidate) { {
                        case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressing_1", [l_candidate])) { True -> jr.JBool(True) False -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "clicked_1", [l_candidate]) }) { True -> jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get_field(jr.get_field(l_candidate, "gdObject"), "name"), "compareTo_1", [jr.call(this, "s_1", [jr.JInt(2)])]), jr.call(this, "p_1", [jr.JInt(1)]), jr.JInt(0)]) False -> jr.JBool(False) }) {
                            True -> {
                            jr.ret(jr.not(jr.get_field(this, "inverted")))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    jr.ret(jr.get_field(this, "inverted"))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.call(this, "s_1", [jr.JInt(0)]), "compareTo_1", [jr.call(this, "s_1", [jr.JInt(2)])]), jr.call(this, "p_1", [jr.JInt(1)]), jr.JInt(0)])))
            Nil
        }),
        #(False, [jr.JStr("TimerPaused")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "timerPaused_1", [jr.call(this, "s_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("PauseTimer")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pauseTimer_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.JBool(True)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("UnPauseTimer")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pauseTimer_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.JBool(False)])
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("RepeatEveryXSeconds::Repeat")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "repeatEvery_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])])))
            Nil
        }),
        #(False, [jr.JStr("Timer")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.ge(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "timerSeconds_1", [jr.call(this, "s_1", [jr.JInt(2)])]), jr.call(this, "n_1", [jr.JInt(1)]))))
            Nil
        }),
        #(False, [jr.JStr("KeyFromTextReleased")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "justReleased_1", [jr.call(this, "s_1", [jr.JInt(1)])])))
            Nil
        }),
        #(False, [jr.JStr("CompareTimer")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "timerSeconds_1", [jr.call(this, "s_1", [jr.JInt(1)])]), jr.JInt(2)])))
            Nil
        }),
        #(False, [jr.JStr("Inventories::HasItem")], fn() {
                jr.set(l_item, jr.call(this, "s_1", [jr.JInt(2)]))
                jr.set(l_item_count, jr.concat(jr.concat(jr.concat(jr.concat(jr.JStr("Inventories."), jr.call(this, "s_1", [jr.JInt(1)])), jr.JStr(".")), jr.get(l_item)), jr.JStr(".Count")))
                jr.ret(jr.ne(jr.get_field(this, "inverted"), case jr.truth(case jr.truth(jr.not(jr.call(jr.get(l_item), "isEmpty_0", []))) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_item_count)]) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_item_count)]), "doubleValue_0", []), jr.JInt(0)) False -> jr.JBool(False) }))
            Nil
        }),
        #(False, [jr.JStr("Inventories::AddItem")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Inventories::RemoveItem")], fn() {
                jr.ret(jr.call(jr.call(jr.get_field(this, "behaviorExpressions"), "get_1", [jr.get_field(this, "type")]), "processExtensionParams_4", [jr.array_of("L", [jr.JStr(""), jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)])]), jr.new_array("I", 1, [jr.JInt(3)]), jr.new_array("J", 1, [jr.JInt(3)]), jr.new_array("F", 1, [jr.JInt(3)])]))
            Nil
        }),
        #(False, [jr.JStr("Sticker::IsStuck")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Sticker::Sticker::IsStuck")], fn() {
                {
                    let l_first = jr.as_i(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Sticker::IsStuck")])) { True -> jr.JInt(1) False -> jr.JInt(0) })
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [l_first]), jr.get_inherited(this, "GDInstruction", "selection")])
                    let l_parents = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.add(l_first, jr.JInt(2))]), l_parents])
                    case jr.truth(jr.ge(jr.get_field(this, "resultNode"), jr.JInt(0))) {
                        True -> {
                        let l_matches = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")])
                        jr.call(l_matches, "reset_0", [])
                        let l_found = jr.cell(jr.JBool(False))
                        jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_child) { {
                            jr.call(l_matches, "consider_1", [l_child])
                            let l_attached = jr.cell(jr.JBool(False))
                            jr.for_each("", l_parents, fn(l_parent) { {
                                case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "attached_2", [l_child, l_parent])) {
                                    True -> {
                                    jr.set(l_attached, jr.JBool(True))
                                    jr.brk("")
                                    Nil
                                }
                                    False -> Nil
                                }
                                Nil
                            } })
                            case jr.truth(jr.ne(jr.get(l_attached), jr.get_field(this, "inverted"))) {
                                True -> {
                                jr.call(l_matches, "include_1", [l_child])
                                jr.set(l_found, jr.JBool(True))
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        } })
                        jr.ret(jr.get(l_found))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_child) { {
                        jr.for_each_simple(l_parents, fn(l_parent) { {
                            case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "attached_2", [l_child, l_parent])) {
                                True -> {
                                jr.ret(jr.not(jr.get_field(this, "inverted")))
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        } })
                        Nil
                    } })
                    jr.ret(jr.get_field(this, "inverted"))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("Distance")], fn() {
                case jr.truth(jr.get_field(this, "distanceTargets")) {
                    True -> {
                    jr.ret(jr.call(this, "selectDistanceTargets_0", []))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ge(jr.get_field(this, "resultNode"), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.call(this, "objects_3", [l_name, l_index, l_picked]))
                    Nil
                }
                    False -> Nil
                }
                jr.call_inherited(this, "GDInstruction", "collect_2", [l_name, jr.get_inherited(this, "GDInstruction", "selection")])
                jr.set(l_destinations_for_distance, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get(l_destinations_for_distance)])
                jr.set(l_distance_limit, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_from) { {
                    case jr.truth(jr.call(l_from, "isDestroyed_0", [])) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    jr.for_each("", jr.get(l_destinations_for_distance), fn(l_to) { {
                        case jr.truth(case jr.truth(jr.eq(l_from, l_to)) { True -> jr.JBool(True) False -> jr.call(l_to, "isDestroyed_0", []) }) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        let l_dx = jr.as_d(jr.to_d(jr.sub(jr.call(jr.get_field(l_to, "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_from, "gdObject"), "CenterX_0", []))))
                        let l_dy = jr.as_d(jr.to_d(jr.sub(jr.call(jr.get_field(l_to, "gdObject"), "CenterY_0", []), jr.call(jr.get_field(l_from, "gdObject"), "CenterY_0", []))))
                        case jr.truth(jr.ne(jr.get_field(this, "inverted"), jr.lt(jr.call_static("Math", "sqrt_1", [jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy))]), jr.get(l_distance_limit)))) {
                            True -> {
                            jr.call(this, "pick_2", [l_picked, l_from])
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    Nil
                } })
                jr.ret(jr.JBool(False))
            Nil
        }),
        #(False, [jr.JStr("LinkTools::LinkPathFinding::MoveTo")], fn() {
            Nil
        }),
        #(False, [jr.JStr("LinkTools::LinkPathFinding::ForgetPath")], fn() {
            Nil
        }),
        #(False, [jr.JStr("LinkTools::LinkPathFinding::HasReachedNode")], fn() {
            Nil
        }),
        #(False, [jr.JStr("LinkTools::LinkPathFinding::HasReachedDestination")], fn() {
            Nil
        }),
        #(False, [jr.JStr("LinkTools::LinkPathFinding::IsMoving")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDLinkedGrid", "pathAction_2", [this, jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])])))
            Nil
        }),
        #(False, [jr.JStr("LinkTools::CanReach")], fn() {
                jr.ret(jr.call(this, "canReach_1", [l_picked]))
            Nil
        }),
        #(False, [jr.JStr("LinkTools::CanReachWithMaxWeight")], fn() {
            Nil
        }),
        #(False, [jr.JStr("LinkTools::CanReachWithMaxLength")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call_static("GDLinkedGrid", "reach_3", [this, jr.get_field(this, "resultNode"), jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("LinkTools::CanReachWithMaxWeight")])])))
            Nil
        }),
        #(False, [jr.JStr("Isometry::SnapObjectToIsometricVirtualGrid")], fn() {
                jr.ret(jr.call_static("GDLinkedGrid", "snap_1", [this]))
            Nil
        }),
        #(False, [jr.JStr("LinkTools::LinkIsometricRectangularNeighbors")], fn() {
                jr.ret(jr.call_static("GDLinkedGrid", "linkIsometric_1", [this]))
            Nil
        }),
        #(False, [jr.JStr("MinesweeperFunctions::CalculateGridNeighbors")], fn() {
                jr.ret(jr.call(this, "calculateGridNeighbors_0", []))
            Nil
        }),
        #(False, [jr.JStr("LinkTools::LinkHexagonalNeighbors")], fn() {
                jr.ret(jr.call(this, "linkHexagonalNeighbors_1", [l_picked]))
            Nil
        }),
        #(False, [jr.JStr("LinkedObjects::PickObjectsLinkedTo")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.set(l_sources, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_sources)])
                case jr.truth(case jr.truth(jr.not(jr.call(jr.get(l_sources), "isEmpty_0", []))) { True -> jr.gt(jr.alen(l_picked), jr.JInt(0)) False -> jr.JBool(False) }) {
                    True -> {
                    let l_source = jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get(l_sources)])
                    jr.call(jr.get(l_sources), "clear_0", [])
                    jr.call(jr.get(l_sources), "add_1", [l_source])
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_linked, jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")]))
                jr.call(jr.get(l_linked), "reset_0", [])
                jr.set(l_found_link, jr.JBool(False))
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_candidate) { {
                    jr.call(jr.get(l_linked), "consider_1", [l_candidate])
                    jr.for_each("", jr.get(l_sources), fn(l_source) { {
                        case jr.truth(case jr.truth(jr.call(jr.get_field(l_candidate, "linkedGDGameLayerList"), "contains_1", [l_source])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(l_source, "linkedGDGameLayerList"), "contains_1", [l_candidate]) }) {
                            True -> {
                            jr.call(jr.get(l_linked), "include_1", [l_candidate])
                            case jr.truth(jr.not(jr.get(l_found_link))) {
                                True -> {
                                jr.call(this, "pick_2", [l_picked, l_candidate])
                                Nil
                            }
                                False -> Nil
                            }
                            jr.set(l_found_link, jr.JBool(True))
                            jr.brk("")
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    Nil
                } })
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get(l_found_link)))
            Nil
        }),
        #(False, [jr.JStr("LinkedObjects::RemoveLinkBetween")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.set(l_linked_partners, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_linked_partners)])
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_source) { {
                    jr.for_each_simple(jr.get(l_linked_partners), fn(l_partner) { {
                        jr.call(jr.get_field(l_source, "linkedGDGameLayerList"), "remove_1", [l_partner])
                        jr.call(jr.get_field(l_partner, "linkedGDGameLayerList"), "remove_1", [l_source])
                        Nil
                    } })
                    Nil
                } })
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("LinkedObjects::RemoveAllLinksOf")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                jr.for_each("", l_picked, fn(l_selected_owner) { let l_selected_owner = jr.cell(l_selected_owner) {
                    case jr.truth(case jr.truth(jr.ne(jr.get(l_selected_owner), jr.JNull)) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [jr.get(l_selected_owner)]) False -> jr.JBool(False) }) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "clear_0", [])
                        jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "add_1", [jr.get(l_selected_owner)])
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_linked_owner) { {
                    jr.call_static("GDInstruction", "unlinkAll_1", [l_linked_owner])
                    Nil
                } })
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::MoveToNearestCorner")], fn() {
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::MoveAlongBorderOfObject")], fn() {
                jr.ret(jr.call(this, "followRectangleBorder_1", [l_picked]))
            Nil
        }),
        #(False, [jr.JStr("LinkedObjects::LinkObjects")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                case jr.truth(case jr.truth(jr.get_field(this, "createdOrbitTarget")) { True -> jr.gt(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", []), jr.JInt(1)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "subList_2", [jr.JInt(0), jr.sub(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", []), jr.JInt(1))]), "clear_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_partners, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_partners)])
                case jr.truth(case jr.truth(jr.gt(jr.alen(jr.get_inherited(this, "GDInstruction", "instanceFilters")), jr.JInt(0))) { True -> jr.eq(jr.alen(l_picked), jr.JInt(1)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call_static("GDInstruction", "restrictLinkSource_2", [jr.get_inherited(this, "GDInstruction", "selection"), jr.aget(l_picked, jr.JInt(0))])
                    jr.call_static("GDInstruction", "restrictLinkSource_2", [jr.get(l_partners), jr.aget(l_picked, jr.JInt(0))])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ge(jr.get_inherited(this, "GDInstruction", "nearestNode"), jr.JInt(0))) { True -> jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "nearestByNode"), "containsKey_1", [jr.get_inherited(this, "GDInstruction", "nearestNode")]) False -> jr.JBool(False) }) {
                    True -> {
                    let l_nearest = jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "nearestByNode"), "get_1", [jr.get_inherited(this, "GDInstruction", "nearestNode")])
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [l_nearest])) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "clear_0", [])
                        jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "add_1", [l_nearest])
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(jr.get(l_partners), "contains_1", [l_nearest])) {
                        True -> {
                        jr.call(jr.get(l_partners), "clear_0", [])
                        jr.call(jr.get(l_partners), "add_1", [l_nearest])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_first) { {
                    jr.for_each_simple(jr.get(l_partners), fn(l_second) { {
                        jr.call_static("GDInstruction", "link_2", [l_first, l_second])
                        Nil
                    } })
                    Nil
                } })
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("CharacterMovement::ChooseAnimationDirection")], fn() {
                jr.ret(jr.call(this, "objects_3", [jr.call(this, "p_1", [jr.JInt(1)]), l_index, l_picked]))
            Nil
        }),
        #(False, [jr.JStr("PickRandomInstance")], fn() {
            Nil
        }),
        #(False, [jr.JStr("AjoutHasard")], fn() {
                jr.ret(jr.call(this, "objects_3", [case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(1)]), "isEmpty_0", [])) { True -> l_name False -> jr.call(this, "p_1", [jr.JInt(1)]) }, l_index, l_picked]))
            Nil
        }),
        #(False, [jr.JStr("ObjectStack::Contains")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ObjectStack::ContainsAt")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ObjectStack::HasOnTop")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ObjectStack::ContainsBetween")], fn() {
                jr.ret(jr.call(this, "objects_3", [jr.call(this, "p_1", [jr.JInt(3)]), l_index, l_picked]))
            Nil
        }),
        #(False, [jr.JStr("SnapToGrid::SnapObjectToVirtualGrid")], fn() {
                jr.ret(jr.call(this, "objects_3", [jr.call(this, "p_1", [jr.JInt(1)]), l_index, l_picked]))
            Nil
        }),
        #(False, [jr.JStr("AjoutObjConcern")], fn() {
            Nil
        }),
        #(False, [jr.JStr("PickAllInstances")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(1)]), "isEmpty_0", [])) { True -> l_name False -> jr.call(this, "p_1", [jr.JInt(1)]) }, jr.get_inherited(this, "GDInstruction", "selection")])
                jr.ret(jr.not(jr.get_field(this, "inverted")))
            Nil
        }),
        #(False, [jr.JStr("Raycaster3D::RaycastFromCameraCenter")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "castViewRay_1", [l_picked])))
            Nil
        }),
        #(False, [jr.JStr("SceneInstancesCount")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call_inherited(this, "GDInstruction", "countInstances_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.JBool(False)]), jr.JInt(2)])))
            Nil
        }),
        #(False, [jr.JStr("BuiltinCommonInstructions::CompareNumbers")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Egal")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(this, "n_1", [jr.JInt(0)]), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("RenderToSprite::RenderObject")], fn() {
                {
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_sprites = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_sprites])
                    case jr.truth(jr.call(l_sprites, "isEmpty_0", [])) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_target = case jr.truth(jr.get_field(this, "createdOrbitTarget")) { True -> jr.call(l_sprites, "get_1", [jr.sub(jr.call(l_sprites, "size_0", []), jr.JInt(1))]) False -> jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [l_sprites]) }
                    jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "renderStroke_2", [jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get_inherited(this, "GDInstruction", "selection")]), l_target]))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("RenderToSprite::RenderScene")], fn() {
                {
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
                        True -> {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_target = jr.call(this, "pickedViewLayer_0", [])
                    case jr.truth(jr.eq(jr.get_field(l_target, "renderView"), jr.get_static("GDRenderView", "EMPTY"))) {
                        True -> {
                        jr.set_field(l_target, "renderView", jr.new("GDRenderView", []))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(jr.get_field(l_target, "renderView"), "capture_6", [jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "layerManager"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [jr.JStr("")]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [jr.JStr("")]), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", []), jr.call(this, "p_1", [jr.JInt(2)])])
                    jr.ret(jr.JBool(True))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("FixCamera")], fn() {
                {
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
                        True -> {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_focus = jr.get_field(jr.call(this, "pickedViewLayer_0", []), "gdObject")
                    let l_camera = jr.call(this, "s_1", [jr.JInt(6)])
                    let l_width = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", []))
                    let l_height = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", []))
                    let l_left = jr.as_i(jr.call_static("Math", "max_2", [jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), jr.call_static("Math", "min_2", [jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(4)])), l_width), jr.add(jr.call(l_focus, "X_0", []), jr.div(jr.sub(jr.get_field(l_focus, "width"), l_width), jr.JInt(2)))])]))
                    let l_top = jr.as_i(jr.call_static("Math", "max_2", [jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), jr.call_static("Math", "min_2", [jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(5)])), l_height), jr.add(jr.call(l_focus, "Y_0", []), jr.div(jr.sub(jr.get_field(l_focus, "height"), l_height), jr.JInt(2)))])]))
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "centerWorldView_3", [l_camera, l_left, l_top])
                    jr.ret(jr.JBool(True))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("CentreCamera")], fn() {
            Nil
        }),
        #(False, [jr.JStr("CenterCameraOnObject")], fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
                case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", []))) {
                    True -> {
                    let l_focus = jr.get_field(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)]), "gdObject")
                    let l_camera = jr.call(this, "s_1", [jr.JInt(3)])
                    let l_left = jr.as_i(jr.sub(jr.add(jr.call(l_focus, "X_0", []), jr.div(jr.get_field(l_focus, "width"), jr.JInt(2))), jr.div(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", []), jr.JInt(2))))
                    let l_top = jr.as_i(jr.sub(jr.add(jr.call(l_focus, "Y_0", []), jr.div(jr.get_field(l_focus, "height"), jr.JInt(2))), jr.div(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", []), jr.JInt(2))))
                    case jr.truth(jr.get_field(this, "roomView")) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GDInstruction", "state"), "centerWorldView_3", [l_camera, l_left, l_top])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_physics_target = case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasPhysics_0", [])) { True -> jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "hasAnchor_2", [jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)]), jr.JStr("Center")]) False -> jr.JBool(False) }
                    case jr.truth(case jr.truth(l_physics_target) { True -> case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(2)])]) } False -> jr.JBool(False) }) {
                        True -> {
                        jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "followCamera_2", [l_camera, jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)])])
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "usesGroupCamera_1", [l_camera])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "hasBodies_0", []) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "usesGrid_1", [jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)])]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasPhysics_0", []) }) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GDInstruction", "state"), "centerWorldView_3", [l_camera, l_left, l_top])
                        Nil
                    }
                        False -> {
                        jr.call(this, "setCameraOrigin_3", [l_camera, jr.add(jr.to_d(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [l_camera])), l_left), jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [l_camera]), l_top)])
                        Nil
                    }
                    }
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("SceneJustResumed")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "resumed")))
            Nil
        }),
        #(False, [jr.JStr("WithThreeJS::Rotate3DCameraLikeHead")], fn() {
                jr.set(l_sign, jr.as_i(case jr.truth(jr.call(jr.JStr("-"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JInt(-1) False -> jr.JInt(1) }))
                case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) {
                    True -> {
                    jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraPitch", jr.as_d(jr.JDouble(0.0)))
                    jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraYaw", jr.as_d(jr.JDouble(0.0)))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.not(jr.call(jr.call(this, "p_1", [jr.JInt(2)]), "isEmpty_0", []))) {
                    True -> {
                    jr.compound(fn() { jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraPitch") }, fn(jv) { jr.add(jv, jr.mul(jr.to_d(jr.get(l_sign)), jr.call(this, "n_1", [jr.JInt(2)]))) }, fn(jv) { jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraPitch", jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.not(jr.call(jr.call(this, "p_1", [jr.JInt(3)]), "isEmpty_0", []))) {
                    True -> {
                    jr.compound(fn() { jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraYaw") }, fn(jv) { jr.add(jv, jr.mul(jr.to_d(jr.get(l_sign)), jr.call(this, "n_1", [jr.JInt(3)]))) }, fn(jv) { jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraYaw", jv) })
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ChangeTimeScale")], fn() {
                jr.set(l_scale, jr.as_d(jr.call(this, "n_1", [jr.JInt(1)])))
                case jr.truth(case jr.truth(jr.ge(jr.get(l_scale), jr.JDouble(0.0))) { True -> jr.call_static("Double", "isFinite_1", [jr.get(l_scale)]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "timeScale", jr.get(l_scale))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("ChangeLayerTimeScale")], fn() {
                jr.set(l_layer_scale, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                case jr.truth(case jr.truth(jr.ge(jr.get(l_layer_scale), jr.JDouble(0.0))) { True -> jr.call_static("Double", "isFinite_1", [jr.get(l_layer_scale)]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "layerTimeScale"), "put_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.get(l_layer_scale)])
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JBool(True))
            Nil
        }),
        #(False, [jr.JStr("TimeScale")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "timeScale"), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("CameraCenterX")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.add(jr.to_d(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [jr.call(this, "s_1", [jr.JInt(3)])])), jr.div(jr.to_d(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", [])), jr.JDouble(2.0))), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("CameraCenterY")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.add(jr.to_d(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [jr.call(this, "s_1", [jr.JInt(3)])])), jr.div(jr.to_d(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", [])), jr.JDouble(2.0))), jr.JInt(1)])))
            Nil
        }),
        #(False, [jr.JStr("LayerTimeScale")], fn() {
                jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "layerTimeScale"), "getOrDefault_2", [jr.call(this, "s_1", [jr.JInt(1)]), jr.JDouble(1.0)]), jr.JInt(2)])))
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.call(this, "objects_3", [l_name, l_index, l_picked]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m124__withnumberfilter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_operator, l_value, l_inverted] = jargs
        jr.call(jr.get_field(this, "numberFilters"), "add_1", [jr.array_of("L", [l_name, l_operator, l_value, jr.call_static("Boolean", "toString_1", [l_inverted])])])
    this
}

fn c1_m125__matchesnumbers(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.get_field(this, "numberFilters"), fn(l_filter) { {
            let l_value = jr.as_d(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [l_any_type, jr.aget(l_filter, jr.JInt(0))]))
            case jr.truth(jr.eq(jr.call_static("Boolean", "parseBoolean_1", [jr.aget(l_filter, jr.JInt(3))]), jr.call_static("GDInstructionOperands", "compare_3", [l_value, jr.aget(l_filter, jr.JInt(1)), jr.call_inherited(this, "GDInstruction", "number_1", [jr.aget(l_filter, jr.JInt(2))])]))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m127__withstringfilter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_operator, l_text, l_inverted] = jargs
        jr.call(jr.get_field(this, "stringFilters"), "add_1", [jr.array_of("L", [l_name, l_operator, l_text, jr.call_static("Boolean", "toString_1", [l_inverted])])])
    this
}

fn c1_m129__withcaptionfilter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_operator, l_text, l_inverted] = jargs
        jr.call(jr.get_field(this, "captionFilters"), "add_1", [jr.array_of("L", [l_operator, l_text, jr.call_static("Boolean", "toString_1", [l_inverted])])])
    this
}

fn c1_m130__matchescaptions(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.get_field(this, "captionFilters"), fn(l_filter) { {
            let l_comparison = jr.as_i(jr.call(jr.call(l_layer, "Text_0", []), "compareTo_1", [jr.call_inherited(this, "GDInstruction", "text_1", [jr.aget(l_filter, jr.JInt(1))])]))
            case jr.truth(jr.eq(jr.call_static("Boolean", "parseBoolean_1", [jr.aget(l_filter, jr.JInt(2))]), jr.call_static("GDInstructionOperands", "compare_3", [l_comparison, jr.aget(l_filter, jr.JInt(0)), jr.JInt(0)]))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m131__matchesstrings(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.get_field(this, "stringFilters"), fn(l_filter) { {
            let l_stored = case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_any_type, jr.aget(l_filter, jr.JInt(0))])) { True -> jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_any_type, jr.aget(l_filter, jr.JInt(0))]), "toString_0", []) False -> jr.JStr("") }
            case jr.truth(jr.eq(jr.call_static("Boolean", "parseBoolean_1", [jr.aget(l_filter, jr.JInt(3))]), jr.call_static("GDInstructionOperands", "compare_3", [jr.call(l_stored, "compareTo_1", [jr.call_inherited(this, "GDInstruction", "text_1", [jr.aget(l_filter, jr.JInt(2))])]), jr.aget(l_filter, jr.JInt(1)), jr.JInt(0)]))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m137__withaccumulatedforce(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "accumulatedForce", jr.JBool(True))
    this
}

fn c1_m138__withbehavioraction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_node, l_defaults] = jargs
        jr.set_field(this, "behaviorAction", jr.JBool(True))
        jr.call(jr.get_field(this, "behaviorExpressions"), "put_2", [jr.get_field(this, "type"), l_node])
        jr.set_field(this, "behaviorDefaults", l_defaults)
    this
}

fn c1_m141__withhealthdefaults(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_initial, l_maximum] = jargs
        jr.set_field(this, "healthDefaults", jr.array_of("L", [jr.array_of("L", [jr.JStr("Health"), jr.JStr("Number"), l_initial]), jr.array_of("L", [jr.JStr("CurrentHealth"), jr.JStr("Number"), l_initial]), jr.array_of("L", [jr.JStr("MaxHealth"), jr.JStr("Number"), l_maximum])]))
    this
}

fn c1_m144__withswipe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_seconds, l_distance] = jargs
    let l_seconds = jr.as_d(l_seconds)
    let l_distance = jr.as_d(l_distance)
        jr.set_field(this, "swipeSeconds", jr.as_d(l_seconds))
        jr.set_field(this, "swipeDistance", jr.as_d(l_distance))
    this
}

fn c1_m145__withbehaviorexpression(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_function, l_node] = jargs
        jr.call(jr.get_field(this, "behaviorExpressions"), "put_2", [l_function, l_node])
    this
}

fn c1_m146__behaviorvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_function, l_argument] = jargs
    jr.method(fn() {
            let l_name = jr.call(l_function, "replace_2", [jr.JStr("::this.gdUtil."), jr.JStr("::")])
            case jr.truth(jr.call(l_name, "endsWith_1", [jr.JStr("::JoystickAngle")])) {
            True -> {
            jr.ret(jr.as_d(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "joystick_2", [l_layer, jr.JBool(True)])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_name, "endsWith_1", [jr.JStr("::JoystickForce")])) {
            True -> {
            jr.ret(jr.as_d(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "joystick_2", [l_layer, jr.JBool(False)])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_name, "endsWith_1", [jr.JStr(".ObjectStack::Height")])) {
            True -> {
            jr.ret(jr.as_d(jr.to_d(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer]), "size_0", []))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_name, "endsWith_1", [jr.JStr(".ObjectStack::HeightOf")])) {
            True -> {
            let l_elements = jr.new("ArrayList", [])
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(l_argument, "trim_0", []), l_elements])
            case jr.truth(jr.call(l_elements, "isEmpty_0", [])) {
                True -> {
                jr.ret(jr.as_d(jr.to_d(jr.JInt(-1))))
                Nil
            }
                False -> Nil
            }
            let l_stack = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer])
            case jr.truth(case jr.truth(jr.lt(jr.get_inherited(this, "GDInstruction", "selected"), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", []))) { True -> jr.call(l_elements, "contains_1", [jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get_inherited(this, "GDInstruction", "selected")])]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.as_d(jr.call(l_stack, "indexOf_1", [jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get_inherited(this, "GDInstruction", "selected")])])))
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.as_d(jr.call(l_stack, "indexOf_1", [jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [l_elements])])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_name, "endsWith_1", [jr.JStr(".ObjectSpawner::SpawnerCapacity")])) {
            True -> {
            jr.ret(jr.as_d(jr.to_d(jr.get_field(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "spawner_1", [l_layer]), "capacity"))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_name, "endsWith_1", [jr.JStr(".ObjectSpawner::SpawnPeriod")])) {
            True -> {
            jr.ret(jr.as_d(jr.get_field(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "spawner_1", [l_layer]), "period")))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(l_name, "endsWith_1", [jr.JStr("::AimingAngle")])) { True -> jr.JBool(True) False -> jr.call(l_name, "contains_1", [jr.JStr(".PlayingCard::")]) }) {
            True -> {
            jr.ret(jr.as_d(jr.call_super("GDInstructionOperands", this, "behaviorValue_3", [l_layer, l_function, l_argument])))
            Nil
        }
            False -> Nil
        }
            let l_expression = jr.call(jr.get_field(this, "behaviorExpressions"), "get_1", [l_name])
            case jr.truth(jr.eq(l_expression, jr.JNull)) {
            True -> {
            jr.ret(jr.as_d(jr.call_super("GDInstructionOperands", this, "behaviorValue_3", [l_layer, l_function, l_argument])))
            Nil
        }
            False -> Nil
        }
            let l_behavior = jr.call(l_name, "substring_2", [jr.add(jr.call(l_name, "indexOf_1", [jr.JChar(46)]), jr.JInt(1)), jr.call(l_name, "indexOf_1", [jr.JStr("::")])])
            let l_arguments = case jr.truth(jr.call(l_argument, "isEmpty_0", [])) { True -> jr.array_of("L", [jr.JStr(""), l_layer, l_behavior]) False -> jr.array_of("L", [jr.JStr(""), l_layer, l_behavior, jr.call_inherited(this, "GDInstruction", "number_1", [l_argument])]) }
            jr.call(l_expression, "processExtensionParams_4", [l_arguments, jr.new_array("I", 1, [jr.alen(l_arguments)]), jr.new_array("J", 1, [jr.alen(l_arguments)]), jr.new_array("F", 1, [jr.alen(l_arguments)])])
            jr.ret(jr.as_d(jr.call(jr.call(l_expression, "getReturnValue_0", []), "doubleValue_0", [])))
        jr.JNull
    })
}

fn c1_m150__withbuttonfilter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_inverted] = jargs
        jr.set_field(this, "buttonFilter", l_type)
        jr.set_field(this, "buttonInverted", l_inverted)
    this
}

fn c1_m151__buttonmatches(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "layerVisible_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::IsClicked")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "clicked_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::IsPressed")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressing_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::IsPressedOutside")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressedOutside_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            let l_over = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hovered_3", [l_layer, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])])
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::IsHovered")])) {
            True -> {
            jr.ret(case jr.truth(l_over) { True -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressing_1", [l_layer])) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            jr.ret(case jr.truth(case jr.truth(jr.not(l_over)) { True -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressing_1", [l_layer])) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressedOutside_1", [l_layer])) False -> jr.JBool(False) })
        jr.JNull
    })
}

fn c1_m152__withpointerselection(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.set_inherited(this, "GDInstruction", "pointerSelection", l_name)
    this
}

fn c1_m155__withcollisionorigin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        jr.set_field(this, "originX", jr.as_d(l_x))
        jr.set_field(this, "originY", jr.as_d(l_y))
    this
}

fn c1_m156__withpointersource(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_inherited(this, "GDInstruction", "pointerSource", jr.JBool(True))
    this
}

fn c1_m157__withpointerfilter(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "pointerFilter", jr.JBool(True))
    this
}

fn c1_m162__withcreatedmarchingfield(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.set_field(this, "fieldCellWidth", jr.as_i(l_width))
        jr.set_field(this, "fieldCellHeight", jr.as_i(l_height))
    jr.call(this, "withNewestInstance_0", [])
}

fn c1_m164__withneweststackmember(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "newestStackMember", jr.JBool(True))
    this
}

fn c1_m165__withcreatedorbittarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(this, "withNewestInstance_0", [])
}

fn c1_m166__withnewestinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "createdOrbitTarget", jr.JBool(True))
    this
}

fn c1_m168__withplatformcollisionselection(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "platformCollisionSelection", jr.JBool(True))
    this
}

fn c1_m171__withiteratedcollisiontarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "iteratedCollisionTarget", jr.JBool(True))
    this
}

fn c1_m172__withcollisionslot(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_slot] = jargs
    let l_slot = jr.as_i(l_slot)
        jr.set_field(this, "collisionSlot", jr.as_i(l_slot))
    this
}

fn c1_m173__tileoverlap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map, l_left, l_top, l_right, l_bottom] = jargs
    let l_left = jr.as_d(l_left)
    let l_top = jr.as_d(l_top)
    let l_right = jr.as_d(l_right)
    let l_bottom = jr.as_d(l_bottom)
    jr.method(fn() {
            let l_surfaces = jr.get_field(l_map, "tileSurfaces")
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_surfaces)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(l_right, jr.add(jr.call(l_map, "getXP_0", []), jr.aget(l_surfaces, jr.get(l_i))))) { True -> jr.gt(l_bottom, jr.add(jr.call(l_map, "getYP_0", []), jr.aget(l_surfaces, jr.add(jr.get(l_i), jr.JInt(1))))) False -> jr.JBool(False) }) { True -> jr.lt(l_left, jr.add(jr.call(l_map, "getXP_0", []), jr.aget(l_surfaces, jr.add(jr.get(l_i), jr.JInt(2))))) False -> jr.JBool(False) }) { True -> jr.lt(l_top, jr.add(jr.call(l_map, "getYP_0", []), jr.aget(l_surfaces, jr.add(jr.get(l_i), jr.JInt(3))))) False -> jr.JBool(False) }) {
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

fn c1_m174__intersectstiles(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map, l_other] = jargs
    jr.method(fn() {
            let l_surfaces = jr.get_field(l_other, "tileSurfaces")
            case jr.truth(jr.eq(l_surfaces, jr.get_static("GDGameLayer", "NO_TILE_SURFACES"))) {
            True -> {
            jr.ret(jr.call_static("GDInstruction", "tileOverlap_5", [l_map, jr.call_static("GDInstructionOperands", "property_2", [jr.get_field(l_other, "gdObject"), jr.JStr("BoundingBoxLeft")]), jr.call_static("GDInstructionOperands", "property_2", [jr.get_field(l_other, "gdObject"), jr.JStr("BoundingBoxTop")]), jr.call_static("GDInstructionOperands", "property_2", [jr.get_field(l_other, "gdObject"), jr.JStr("BoundingBoxRight")]), jr.call_static("GDInstructionOperands", "property_2", [jr.get_field(l_other, "gdObject"), jr.JStr("BoundingBoxBottom")])]))
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_surfaces)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
            case jr.truth(jr.call_static("GDInstruction", "tileOverlap_5", [l_map, jr.add(jr.call(l_other, "getXP_0", []), jr.aget(l_surfaces, jr.get(l_i))), jr.add(jr.call(l_other, "getYP_0", []), jr.aget(l_surfaces, jr.add(jr.get(l_i), jr.JInt(1)))), jr.add(jr.call(l_other, "getXP_0", []), jr.aget(l_surfaces, jr.add(jr.get(l_i), jr.JInt(2)))), jr.add(jr.call(l_other, "getYP_0", []), jr.aget(l_surfaces, jr.add(jr.get(l_i), jr.JInt(3))))])) {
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

fn c1_m176__orbitcontact(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_surface, l_moving, l_contact] = jargs
    jr.method(fn() {
            let l_angle = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(l_surface, "Angle_0", [])]))
            let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [l_angle]))
            let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [l_angle]))
            let l_dx = jr.as_d(jr.to_d(jr.sub(jr.call(l_moving, "CenterX_0", []), jr.call(l_surface, "CenterX_0", []))))
            let l_dy = jr.as_d(jr.to_d(jr.sub(jr.call(l_moving, "CenterY_0", []), jr.call(l_surface, "CenterY_0", []))))
            let l_c = jr.as_d(jr.call_static("Math", "abs_1", [l_cos]))
            let l_s = jr.as_d(jr.call_static("Math", "abs_1", [l_sin]))
            case jr.truth(case jr.truth(jr.gt(jr.mul(jr.JInt(2), jr.call_static("Math", "abs_1", [l_dx])), jr.add(jr.add(jr.to_d(jr.get_field(l_moving, "width")), jr.mul(l_c, jr.to_d(jr.get_field(l_surface, "width")))), jr.mul(l_s, jr.to_d(jr.get_field(l_surface, "height")))))) { True -> jr.JBool(True) False -> jr.gt(jr.mul(jr.JInt(2), jr.call_static("Math", "abs_1", [l_dy])), jr.add(jr.add(jr.to_d(jr.get_field(l_moving, "height")), jr.mul(l_s, jr.to_d(jr.get_field(l_surface, "width")))), jr.mul(l_c, jr.to_d(jr.get_field(l_surface, "height"))))) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_u = jr.as_d(jr.add(jr.mul(l_dx, l_cos), jr.mul(l_dy, l_sin)))
            let l_v = jr.as_d(jr.sub(jr.mul(l_dy, l_cos), jr.mul(l_dx, l_sin)))
            let l_along = jr.as_d(jr.sub(jr.mul(jr.add(jr.add(jr.to_d(jr.get_field(l_surface, "width")), jr.mul(l_c, jr.to_d(jr.get_field(l_moving, "width")))), jr.mul(l_s, jr.to_d(jr.get_field(l_moving, "height")))), jr.JDouble(0.5)), jr.call_static("Math", "abs_1", [l_u])))
            let l_across = jr.as_d(jr.sub(jr.mul(jr.add(jr.add(jr.to_d(jr.get_field(l_surface, "height")), jr.mul(l_s, jr.to_d(jr.get_field(l_moving, "width")))), jr.mul(l_c, jr.to_d(jr.get_field(l_moving, "height")))), jr.JDouble(0.5)), jr.call_static("Math", "abs_1", [l_v])))
            case jr.truth(case jr.truth(jr.lt(l_along, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.lt(l_across, jr.JDouble(0.0)) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.alen(l_contact), jr.JInt(3))) {
            True -> {
            let l_sign = jr.as_d(jr.call_static("Math", "copySign_2", [jr.JDouble(1.0), case jr.truth(jr.lt(l_along, l_across)) { True -> l_u False -> l_v }]))
            jr.aset(l_contact, jr.JInt(0), jr.as_d(jr.mul(l_sign, case jr.truth(jr.lt(l_along, l_across)) { True -> l_cos False -> jr.neg(l_sin) })))
            jr.aset(l_contact, jr.JInt(1), jr.as_d(jr.mul(l_sign, case jr.truth(jr.lt(l_along, l_across)) { True -> l_sin False -> l_cos })))
            jr.aset(l_contact, jr.JInt(2), jr.as_d(jr.add(jr.call_static("Math", "min_2", [l_along, l_across]), jr.JInt(1))))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m177__fieldcontact(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_field, l_body, l_displacement] = jargs
    jr.method(fn() {
            let l_left = jr.as_d(jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_body, jr.JStr("BoundingBoxLeft")]))
            let l_right = jr.as_d(jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_body, jr.JStr("BoundingBoxRight")]))
            let l_top = jr.as_d(jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_body, jr.JStr("BoundingBoxTop")]))
            let l_bottom = jr.as_d(jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_body, jr.JStr("BoundingBoxBottom")]))
            let l_west = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_east = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_north = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_south = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_bounds = jr.call(l_field, "hitboxes_0", [])
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.alen(l_bounds)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
            let l_x = jr.as_i(jr.aget(l_bounds, jr.get(l_i)))
            let l_y = jr.as_i(jr.aget(l_bounds, jr.add(jr.get(l_i), jr.JInt(1))))
            let l_end_x = jr.as_i(jr.add(l_x, jr.aget(l_bounds, jr.add(jr.get(l_i), jr.JInt(2)))))
            let l_end_y = jr.as_i(jr.add(l_y, jr.aget(l_bounds, jr.add(jr.get(l_i), jr.JInt(3)))))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.le(l_right, jr.to_d(l_x))) { True -> jr.JBool(True) False -> jr.ge(l_left, jr.to_d(l_end_x)) }) { True -> jr.JBool(True) False -> jr.ge(l_top, jr.to_d(l_end_y)) }) { True -> jr.JBool(True) False -> jr.le(l_bottom, jr.to_d(l_y)) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.alen(l_displacement), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            jr.set(l_west, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_west), jr.sub(l_right, jr.to_d(l_x))])))
            jr.set(l_east, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_east), jr.sub(jr.to_d(l_end_x), l_left)])))
            jr.set(l_north, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_north), jr.sub(l_bottom, jr.to_d(l_y))])))
            jr.set(l_south, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_south), jr.sub(jr.to_d(l_end_y), l_top)])))
            Nil
        })
            Nil
        }
            case jr.truth(jr.eq(jr.get(l_west), jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_dx = jr.as_d(case jr.truth(jr.lt(jr.get(l_west), jr.get(l_east))) { True -> jr.neg(jr.call_static("Math", "ceil_1", [jr.get(l_west)])) False -> jr.call_static("Math", "ceil_1", [jr.get(l_east)]) })
            let l_dy = jr.as_d(case jr.truth(jr.lt(jr.get(l_north), jr.get(l_south))) { True -> jr.neg(jr.call_static("Math", "ceil_1", [jr.get(l_north)])) False -> jr.call_static("Math", "ceil_1", [jr.get(l_south)]) })
            jr.aset(l_displacement, jr.JInt(0), jr.as_d(case jr.truth(jr.lt(jr.call_static("Math", "abs_1", [l_dx]), jr.call_static("Math", "abs_1", [l_dy]))) { True -> l_dx False -> jr.JInt(0) }))
            jr.aset(l_displacement, jr.JInt(1), jr.as_d(case jr.truth(jr.lt(jr.call_static("Math", "abs_1", [l_dx]), jr.call_static("Math", "abs_1", [l_dy]))) { True -> jr.JInt(0) False -> l_dy }))
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m178__intersects(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_first, l_second] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_first, l_second)) { True -> jr.JBool(True) False -> jr.call(l_first, "isDestroyed_0", []) }) { True -> jr.JBool(True) False -> jr.call(l_second, "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(l_first, "field"), jr.get_static("GDMarchingField", "EMPTY"))) {
            True -> {
            jr.ret(jr.call_static("GDInstruction", "fieldContact_3", [jr.get_field(l_first, "field"), l_second, jr.get_static("GDInstruction", "NO_CONTACT")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(l_second, "field"), jr.get_static("GDMarchingField", "EMPTY"))) {
            True -> {
            jr.ret(jr.call_static("GDInstruction", "fieldContact_3", [jr.get_field(l_second, "field"), l_first, jr.get_static("GDInstruction", "NO_CONTACT")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(l_first, "hasPathBox_0", [])) { True -> jr.call(l_second, "hasPathBox_0", []) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(l_first, "pathContact_1", [l_second]))
            Nil
        }
            False -> Nil
        }
            let l_a = jr.get_field(l_first, "gdObject")
            let l_b = jr.get_field(l_second, "gdObject")
            case jr.truth(case jr.truth(jr.get_field(l_b, "orbitSurface")) { True -> jr.eq(jr.to_i(jr.call(l_a, "Angle_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call_static("GDInstruction", "orbitContact_3", [l_b, l_a, jr.get_static("GDInstruction", "NO_CONTACT")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.get_field(l_a, "orbitSurface")) { True -> jr.eq(jr.to_i(jr.call(l_b, "Angle_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call_static("GDInstruction", "orbitContact_3", [l_a, l_b, jr.get_static("GDInstruction", "NO_CONTACT")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.to_i(jr.call(l_a, "Angle_0", [])), jr.JInt(0))) { True -> jr.eq(jr.to_i(jr.call(l_b, "Angle_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_a, "width"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_a, "height"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_b, "width"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_b, "height"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            case jr.truth(case jr.truth(jr.gt(jr.alen(jr.call(l_a, "collisionParts_0", [])), jr.JInt(0))) { True -> jr.eq(jr.alen(jr.call(l_b, "collisionParts_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call(l_a, "intersectsCenteredParts_1", [l_b]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.gt(jr.alen(jr.call(l_b, "collisionParts_0", [])), jr.JInt(0))) { True -> jr.eq(jr.alen(jr.call(l_a, "collisionParts_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call(l_b, "intersectsCenteredParts_1", [l_a]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.get_field(l_a, "width"), jr.JInt(0))) { True -> jr.gt(jr.get_field(l_b, "width"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_a, "height"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_b, "height"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> case jr.truth(case jr.truth(case jr.truth(jr.lt(jr.call_static("GDInstructionOperands", "property_2", [l_a, jr.JStr("BoundingBoxRight")]), jr.call_static("GDInstructionOperands", "property_2", [l_b, jr.JStr("BoundingBoxLeft")]))) { True -> jr.JBool(True) False -> jr.lt(jr.call_static("GDInstructionOperands", "property_2", [l_b, jr.JStr("BoundingBoxRight")]), jr.call_static("GDInstructionOperands", "property_2", [l_a, jr.JStr("BoundingBoxLeft")])) }) { True -> jr.JBool(True) False -> jr.lt(jr.call_static("GDInstructionOperands", "property_2", [l_a, jr.JStr("BoundingBoxBottom")]), jr.call_static("GDInstructionOperands", "property_2", [l_b, jr.JStr("BoundingBoxTop")])) }) { True -> jr.JBool(True) False -> jr.lt(jr.call_static("GDInstructionOperands", "property_2", [l_b, jr.JStr("BoundingBoxBottom")]), jr.call_static("GDInstructionOperands", "property_2", [l_a, jr.JStr("BoundingBoxTop")])) } False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(l_first, "tileSurfaces"), jr.get_static("GDGameLayer", "NO_TILE_SURFACES"))) {
            True -> {
            jr.ret(jr.call_static("GDInstruction", "intersectsTiles_2", [l_first, l_second]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(l_second, "tileSurfaces"), jr.get_static("GDGameLayer", "NO_TILE_SURFACES"))) {
            True -> {
            jr.ret(jr.call_static("GDInstruction", "intersectsTiles_2", [l_second, l_first]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(l_b, "width"), jr.JInt(0))) { True -> jr.eq(jr.get_field(l_b, "height"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_a, "width"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_a, "height"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(jr.call(l_second, "getCollidableInferface_0", []), "isCollision_2", [l_second, l_first]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(jr.call(l_first, "getCollidableInferface_0", []), "isCollision_2", [l_first, l_second]))
        jr.JNull
    })
}

fn c1_m184__restrictlinksource(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_source] = jargs
        case jr.truth(jr.call(l_layers, "contains_1", [l_source])) {
            True -> {
            jr.call(l_layers, "clear_0", [])
            jr.call(l_layers, "add_1", [l_source])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m185__followrectangleborder(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
        case jr.truth(jr.eq(jr.alen(l_picked), jr.JInt(1))) {
            True -> {
            jr.call_static("GDInstruction", "restrictLinkSource_2", [jr.get_inherited(this, "GDInstruction", "selection"), jr.aget(l_picked, jr.JInt(0))])
            Nil
        }
            False -> Nil
        }
        let l_centers = jr.new("ArrayList", [])
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(3)]), l_centers])
        let l_choose_corner = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("RectangleMovement::MoveToNearestCorner")])
        jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_moving) { {
            case jr.truth(case jr.truth(jr.call(l_moving, "isDestroyed_0", [])) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(l_moving, "rectanglePath"), jr.get_static("GDRectanglePath", "EMPTY")) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_selected_center = jr.cell(jr.as_i(jr.JInt(-1)))
            let l_distance = jr.cell(jr.as_d(jr.get_static("Double", "POSITIVE_INFINITY")))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_centers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_center = jr.call(l_centers, "get_1", [jr.get(l_i)])
                case jr.truth(case jr.truth(jr.eq(l_moving, l_center)) { True -> jr.JBool(True) False -> jr.call(l_center, "isDestroyed_0", []) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(jr.get_field(l_moving, "linkedGDGameLayerList"), "contains_1", [l_center])) {
                    True -> {
                    jr.set(l_selected_center, jr.as_i(jr.get(l_i)))
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                let l_next_distance = jr.as_d(jr.call_static("GDInstructionOperands", "distanceToClosestEdge_2", [l_center, l_moving]))
                case jr.truth(jr.lt(l_next_distance, jr.get(l_distance))) {
                    True -> {
                    jr.set(l_distance, jr.as_d(l_next_distance))
                    jr.set(l_selected_center, jr.as_i(jr.get(l_i)))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            case jr.truth(jr.lt(jr.get(l_selected_center), jr.JInt(0))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_center = jr.call(l_centers, "get_1", [jr.get(l_selected_center)])
            case jr.truth(jr.not(jr.call(jr.get_field(l_moving, "linkedGDGameLayerList"), "contains_1", [l_center]))) {
                True -> {
                jr.call_static("GDInstruction", "link_2", [l_moving, l_center])
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_moving, "gdObject"), jr.JStr("__RectangleMovement.Linked"), jr.JBool(True)])
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_moving, "gdObject"), jr.JStr("__RectangleMovement.DistanceToClosestEdge"), jr.get(l_distance)])
                Nil
            }
                False -> Nil
            }
            let l_path = jr.get_field(l_moving, "rectanglePath")
            jr.call(l_path, "set_2", [jr.JStr("SetLeft"), jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_center, jr.JStr("BoundingBoxLeft")])])
            jr.call(l_path, "set_2", [jr.JStr("SetRight"), jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_center, jr.JStr("BoundingBoxRight")])])
            jr.call(l_path, "set_2", [jr.JStr("SetTop"), jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_center, jr.JStr("BoundingBoxTop")])])
            jr.call(l_path, "set_2", [jr.JStr("SetBottom"), jr.call_static("GDInstructionOperands", "edgeCoordinate_2", [l_center, jr.JStr("BoundingBoxBottom")])])
            case jr.truth(l_choose_corner) {
                True -> {
                jr.call(l_path, "nearestCorner_2", [jr.call_static("GDInstructionOperands", "movingCenter_2", [l_moving, jr.JBool(True)]), jr.call_static("GDInstructionOperands", "movingCenter_2", [l_moving, jr.JBool(False)])])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
    jr.JBool(True)
}

fn c1_m187__withunlinkondelete(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "unlinkOnDelete", jr.JBool(True))
    this
}

fn c1_m188__unlinkall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner] = jargs
        let l_links = jr.get_field(l_owner, "linkedGDGameLayerList")
        {
            let l_n = jr.cell(jr.as_i(jr.sub(jr.call(l_links, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_n), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_n) }, fn(jv) { jr.set(l_n, jv) }, -1, True) Nil }, fn() {
            let l_partner = jr.call(l_links, "get_1", [jr.get(l_n)])
            jr.call(jr.get_field(l_partner, "linkedGDGameLayerList"), "remove_1", [l_owner])
            Nil
        })
            Nil
        }
        jr.call(l_links, "clear_0", [])
    jr.JNull
}

fn c1_m189__link(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_first, l_second] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_first, l_second)) { True -> jr.JBool(True) False -> jr.call(l_first, "isDestroyed_0", []) }) { True -> jr.JBool(True) False -> jr.call(l_second, "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_field(l_first, "linkedGDGameLayerList"), "contains_1", [l_second]))) {
            True -> {
            jr.call(jr.get_field(l_first, "linkedGDGameLayerList"), "add_1", [l_second])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_field(l_second, "linkedGDGameLayerList"), "contains_1", [l_first]))) {
            True -> {
            jr.call(jr.get_field(l_second, "linkedGDGameLayerList"), "add_1", [l_first])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m193__bombcoordinate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position] = jargs
    let l_position = jr.as_i(l_position)
    jr.as_i(jr.mul(jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.to_d(l_position), jr.to_d(jr.get_static("GDInstruction", "BOMB_CELL")))])), jr.get_static("GDInstruction", "BOMB_CELL")))
}

fn c1_m194__canputbomb(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player] = jargs
    jr.method(fn() {
            let l_settings = jr.concat(jr.concat(jr.JStr("__behavior."), jr.call(this, "p_1", [jr.JInt(1)])), jr.JStr("."))
            let l_capacity = jr.as_i(jr.to_i(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get_field(l_player, "gdObject"), jr.concat(l_settings, jr.JStr("BombCapacity"))])))
            let l_id = jr.as_i(jr.to_i(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get_field(l_player, "gdObject"), jr.concat(l_settings, jr.JStr("Id"))])))
            let l_x = jr.as_i(jr.call_static("GDInstruction", "bombCoordinate_1", [jr.call(jr.get_field(l_player, "gdObject"), "X_0", [])]))
            let l_y = jr.as_i(jr.call_static("GDInstruction", "bombCoordinate_1", [jr.call(jr.get_field(l_player, "gdObject"), "Y_0", [])]))
            jr.call_inherited(this, "GDInstruction", "collectScene_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "bombCandidates")])
            let l_owned = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_each("", jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "bombCandidates"), fn(l_bomb) { {
            case jr.truth(jr.call(l_bomb, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.eq(jr.call(jr.get_field(l_bomb, "gdObject"), "X_0", []), l_x)) { True -> jr.eq(jr.call(jr.get_field(l_bomb, "gdObject"), "Y_0", []), l_y) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get_field(l_bomb, "gdObject"), jr.concat(jr.concat(jr.JStr("__behavior."), jr.call(this, "p_1", [jr.JInt(3)])), jr.JStr(".PlayerId"))]), jr.to_d(l_id))) {
                True -> {
                jr.incr(fn() { jr.get(l_owned) }, fn(jv) { jr.set(l_owned, jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.lt(jr.get(l_owned), l_capacity))
        jr.JNull
    })
}

fn c1_m195__putbomb(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player] = jargs
    jr.method(fn() {
            let l_factory = jr.call(jr.get_field(this, "namedObjects"), "get_1", [jr.call(this, "p_1", [jr.JInt(2)])])
            case jr.truth(case jr.truth(jr.eq(l_factory, jr.JNull)) { True -> jr.JBool(True) False -> jr.not(jr.call(this, "canPutBomb_1", [l_player])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_settings = jr.concat(jr.concat(jr.JStr("__behavior."), jr.call(this, "p_1", [jr.JInt(1)])), jr.JStr("."))
            let l_id = jr.as_i(jr.to_i(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get_field(l_player, "gdObject"), jr.concat(l_settings, jr.JStr("Id"))])))
            let l_range = jr.as_i(jr.to_i(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get_field(l_player, "gdObject"), jr.concat(l_settings, jr.JStr("BombRange"))])))
            let l_x = jr.as_i(jr.call_static("GDInstruction", "bombCoordinate_1", [jr.call(jr.get_field(l_player, "gdObject"), "X_0", [])]))
            let l_y = jr.as_i(jr.call_static("GDInstruction", "bombCoordinate_1", [jr.call(jr.get_field(l_player, "gdObject"), "Y_0", [])]))
            let l_bomb = jr.call(l_factory, "create_4", [jr.get_inherited(this, "GDInstruction", "state"), l_x, l_y, jr.JStr("")])
            let l_behavior = jr.concat(jr.concat(jr.JStr("__behavior."), jr.call(this, "p_1", [jr.JInt(3)])), jr.JStr("."))
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_bomb, "gdObject"), jr.concat(l_behavior, jr.JStr("PlayerId")), l_id])
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_bomb, "gdObject"), jr.concat(jr.call(this, "p_1", [jr.JInt(3)]), jr.JStr("::PlayerId")), l_id])
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_bomb, "gdObject"), jr.concat(l_behavior, jr.JStr("ExplosionRange")), l_range])
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_bomb, "gdObject"), jr.concat(jr.JStr("IsOverlaping."), l_id), jr.JBool(True)])
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "resetObjectTimer_2", [l_bomb, jr.JStr("Detonator")])
            jr.set_field(jr.get_field(l_bomb, "gdObject"), "zOrder", jr.as_i(jr.add(jr.add(jr.get_field(jr.get_field(l_bomb, "gdObject"), "placementDepthBase"), l_y), jr.get_static("GDInstruction", "BOMB_DEPTH"))))
            jr.call(l_bomb, "moveDXYZ_3", [jr.JInt(0), jr.JInt(0), jr.sub(jr.get_field(jr.get_field(l_bomb, "gdObject"), "zOrder"), jr.call(l_bomb, "getZP_0", []))])
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "updateDepth_1", [l_bomb])
        jr.JNull
    })
}

fn c1_m196__bombcontact(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_allow] = jargs
        let l_key = jr.concat(jr.JStr("IsOverlaping."), jr.to_i(jr.call_inherited(this, "GDInstruction", "numericVariable_2", [jr.get_field(l_player, "gdObject"), jr.concat(jr.concat(jr.JStr("__behavior."), jr.call(this, "p_1", [jr.JInt(1)])), jr.JStr(".Id"))])))
        jr.call_inherited(this, "GDInstruction", "collectScene_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "bombCandidates")])
        jr.for_each("", jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "bombCandidates"), fn(l_bomb) { {
            case jr.truth(jr.call(l_bomb, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_touching = jr.call_static("GDInstruction", "intersects_2", [l_player, l_bomb])
            case jr.truth(l_allow) {
                True -> {
                case jr.truth(l_touching) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_bomb, "gdObject"), l_key, jr.JBool(True)])
                    Nil
                }
                    False -> Nil
                }
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.JBool(True), "equals_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_field(l_bomb, "gdObject"), l_key])])) {
                True -> {
                let l_distance = jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(jr.call(jr.get_field(l_player, "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_bomb, "gdObject"), "CenterX_0", [])), jr.sub(jr.call(jr.get_field(l_player, "gdObject"), "CenterY_0", []), jr.call(jr.get_field(l_bomb, "gdObject"), "CenterY_0", []))]))
                case jr.truth(jr.le(l_distance, jr.to_d(jr.get_static("GDInstruction", "BOMB_CLEARANCE")))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_bomb, "gdObject"), l_key, jr.JBool(False)])
                Nil
            }
                False -> Nil
            }
            case jr.truth(l_touching) {
                True -> {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "separate_2", [l_player, l_bomb])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
    jr.JNull
}

fn c1_m197__calculategridneighbors(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
        let l_neighbors = jr.new("ArrayList", [])
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_neighbors])
        jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_cell) { {
            case jr.truth(jr.call(l_cell, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_tile = jr.get_field(l_cell, "gdObject")
            let l_center_x = jr.as_i(jr.call(l_tile, "CenterX_0", []))
            let l_center_y = jr.as_i(jr.call(l_tile, "CenterY_0", []))
            let l_count = jr.cell(jr.as_i(jr.JInt(0)))
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(-1)))
                jr.for_simple(fn() { jr.le(jr.get(l_row), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                {
                    let l_column = jr.cell(jr.as_i(jr.JInt(-1)))
                    jr.for_simple(fn() { jr.le(jr.get(l_column), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                    let l_x = jr.as_i(jr.add(l_center_x, jr.mul(jr.get(l_column), jr.get_field(l_tile, "width"))))
                    let l_y = jr.as_i(jr.add(l_center_y, jr.mul(jr.get(l_row), jr.get_field(l_tile, "width"))))
                    jr.for_each("", l_neighbors, fn(l_neighbor) { {
                        case jr.truth(case jr.truth(jr.eq(l_neighbor, l_cell)) { True -> jr.JBool(True) False -> jr.call(l_neighbor, "isDestroyed_0", []) }) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.call(this, "linkPoint_3", [l_neighbor, jr.add(l_x, jr.mul(jr.get_field(this, "originX"), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_neighbor, "gdObject"), "scaleX")]))), jr.add(l_y, jr.mul(jr.get_field(this, "originY"), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_neighbor, "gdObject"), "scaleY")])))])) {
                            True -> {
                            jr.incr(fn() { jr.get(l_count) }, fn(jv) { jr.set(l_count, jv) }, 1, True)
                            jr.brk("")
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [l_tile, jr.get_static("GDInstructionOperands", "GRID_NEIGHBORS"), jr.get(l_count)])
            Nil
        } })
    jr.JBool(True)
}

fn c1_m198__linkhexagonalneighbors(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
        case jr.truth(jr.eq(jr.alen(l_picked), jr.JInt(1))) {
            True -> {
            jr.call_static("GDInstruction", "restrictLinkSource_2", [jr.get_inherited(this, "GDInstruction", "selection"), jr.aget(l_picked, jr.JInt(0))])
            Nil
        }
            False -> Nil
        }
        let l_neighbors = jr.new("ArrayList", [])
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_neighbors])
        let l_width = jr.as_d(jr.call(this, "n_1", [jr.JInt(3)]))
        let l_row = jr.as_d(jr.mul(jr.call(this, "n_1", [jr.JInt(4)]), jr.JDouble(0.75)))
        jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_source) { {
            case jr.truth(jr.call(l_source, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.for_each("", l_neighbors, fn(l_neighbor) { {
                case jr.truth(case jr.truth(jr.eq(l_neighbor, l_source)) { True -> jr.JBool(True) False -> jr.call(l_neighbor, "isDestroyed_0", []) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_x = jr.as_d(jr.add(jr.call(jr.get_field(l_source, "gdObject"), "X_0", []), jr.mul(jr.get_field(this, "originX"), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_neighbor, "gdObject"), "scaleX")]))))
                let l_y = jr.as_d(jr.add(jr.call(jr.get_field(l_source, "gdObject"), "Y_0", []), jr.mul(jr.get_field(this, "originY"), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_neighbor, "gdObject"), "scaleY")]))))
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(this, "linkPoint_3", [l_neighbor, jr.add(l_x, l_width), l_y])) { True -> jr.JBool(True) False -> jr.call(this, "linkPoint_3", [l_neighbor, jr.sub(l_x, l_width), l_y]) }) { True -> jr.JBool(True) False -> jr.call(this, "linkPoint_3", [l_neighbor, jr.add(l_x, jr.div(l_width, jr.JDouble(2.0))), jr.add(l_y, l_row)]) }) { True -> jr.JBool(True) False -> jr.call(this, "linkPoint_3", [l_neighbor, jr.sub(l_x, jr.div(l_width, jr.JDouble(2.0))), jr.add(l_y, l_row)]) }) { True -> jr.JBool(True) False -> jr.call(this, "linkPoint_3", [l_neighbor, jr.add(l_x, jr.div(l_width, jr.JDouble(2.0))), jr.sub(l_y, l_row)]) }) { True -> jr.JBool(True) False -> jr.call(this, "linkPoint_3", [l_neighbor, jr.sub(l_x, jr.div(l_width, jr.JDouble(2.0))), jr.sub(l_y, l_row)]) }) {
                    True -> {
                    jr.call_static("GDInstruction", "link_2", [l_source, l_neighbor])
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            Nil
        } })
    jr.JBool(True)
}

fn c1_m199__linkpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_neighbor, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "contains_3", [l_neighbor, jr.to_i(jr.call_static("Math", "round_1", [l_x])), jr.to_i(jr.call_static("Math", "round_1", [l_y]))])
}

fn c1_m200__canreach(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
        let l_result = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")])
        jr.call(l_result, "reset_0", [])
        jr.call_inherited(this, "GDInstruction", "collectScene_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
        jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_candidate) { {
            jr.call(l_result, "consider_1", [l_candidate])
            Nil
        } })
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
        let l_remaining = jr.new("IdentityHashMap", [])
        jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_candidate) { {
            case jr.truth(jr.not(jr.call(l_candidate, "isDestroyed_0", []))) {
                True -> {
                jr.call(l_remaining, "put_2", [l_candidate, jr.JBool(True)])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        let l_queue = jr.new("ArrayList", [])
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_queue])
        let l_head = jr.cell(jr.as_i(jr.JInt(0)))
        let l_distance = jr.cell(jr.as_i(jr.JInt(0)))
        let l_found = jr.cell(jr.JBool(False))
        jr.while_simple(fn() { jr.lt(jr.get(l_head), jr.call(l_queue, "size_0", [])) }, fn() {
            let l_end = jr.as_i(jr.call(l_queue, "size_0", []))
            jr.while_loop("", fn() { jr.lt(jr.get(l_head), l_end) }, fn() {
                let l_source = jr.call(l_queue, "get_1", [jr.incr(fn() { jr.get(l_head) }, fn(jv) { jr.set(l_head, jv) }, 1, True)])
                case jr.truth(jr.call(l_source, "isDestroyed_0", [])) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.eq(jr.get(l_distance), jr.JInt(0))) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_source, "gdObject"), jr.JStr("__linkTools.weightSum"), jr.JInt(0)])
                    Nil
                }
                    False -> Nil
                }
                let l_links = jr.get_field(l_source, "linkedGDGameLayerList")
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_links, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    let l_adjacent = jr.call(l_links, "get_1", [jr.get(l_i)])
                    case jr.truth(jr.eq(jr.call(l_remaining, "remove_1", [l_adjacent]), jr.JNull)) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(l_result, "include_1", [l_adjacent])
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_adjacent, "gdObject"), jr.JStr("__linkTools.weightSum"), jr.add(jr.get(l_distance), jr.JInt(1))])
                    jr.call(l_queue, "add_1", [l_adjacent])
                    case jr.truth(jr.not(jr.get(l_found))) {
                        True -> {
                        jr.call(this, "pick_2", [l_picked, l_adjacent])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_found, jr.JBool(True))
                    Nil
                })
                    Nil
                }
                Nil
            })
            jr.incr(fn() { jr.get(l_distance) }, fn(jv) { jr.set(l_distance, jv) }, 1, True)
            Nil
        })
    jr.ne(jr.get_field(this, "inverted"), jr.get(l_found))
}

fn c1_m201__withcollisionpair(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_output, l_moving] = jargs
    let l_output = jr.as_i(l_output)
        jr.set_field(this, "resultNode", jr.as_i(l_output))
        jr.set_field(this, "pairSelection", jr.JBool(True))
        jr.set_field(this, "movingPair", l_moving)
    this
}

fn c1_m202__selectphysicspairs(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_matches = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")])
        jr.call(l_matches, "reset_0", [])
        let l_targets = jr.new("ArrayList", [])
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_targets])
        let l_started = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::CollisionStarted")])
        jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            jr.call(l_matches, "consider_1", [l_layer])
            Nil
        } })
        case jr.truth(jr.not(jr.get_field(this, "inverted"))) {
            True -> {
            jr.for_each_simple(l_targets, fn(l_target) { {
                jr.call(l_matches, "consider_1", [l_target])
                Nil
            } })
            Nil
        }
            False -> Nil
        }
        let l_found = jr.cell(jr.JBool(False))
        jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_hit = jr.cell(jr.JBool(False))
            jr.for_each_simple(l_targets, fn(l_target) { {
                case jr.truth(case jr.truth(case jr.truth(jr.ne(l_layer, l_target)) { True -> jr.not(jr.call(l_target, "isDestroyed_0", [])) False -> jr.JBool(False) }) { True -> jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "touching_3", [l_layer, l_target, l_started]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set(l_hit, jr.JBool(True))
                    case jr.truth(jr.not(jr.get_field(this, "inverted"))) {
                        True -> {
                        jr.call(l_matches, "include_1", [l_target])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            case jr.truth(jr.ne(jr.get(l_hit), jr.get_field(this, "inverted"))) {
                True -> {
                jr.call(l_matches, "include_1", [l_layer])
                jr.set(l_found, jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
    jr.get(l_found)
}

fn c1_m203__selectpair(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_matches = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")])
            jr.call(l_matches, "reset_0", [])
            let l_targets = jr.new("ArrayList", [])
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), l_targets])
            jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_layer) { {
            jr.call(l_matches, "consider_1", [l_layer])
            Nil
        } })
            jr.for_each_simple(l_targets, fn(l_layer) { {
            jr.call(l_matches, "consider_1", [l_layer])
            Nil
        } })
            let l_found = jr.cell(jr.JBool(False))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_source) { {
            case jr.truth(jr.call(l_source, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_blocked = jr.cell(jr.JBool(False))
            jr.for_each("", l_targets, fn(l_target) { {
                case jr.truth(case jr.truth(jr.eq(l_source, l_target)) { True -> jr.JBool(True) False -> jr.call(l_target, "isDestroyed_0", []) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_a = jr.get_field(l_source, "gdObject")
                let l_b = jr.get_field(l_target, "gdObject")
                let l_x = jr.as_d(jr.sub(jr.call(l_a, "X_0", []), jr.mul(jr.get_field(l_a, "boxOriginX"), jr.call_static("Math", "abs_1", [jr.get_field(l_a, "scaleX")]))))
                let l_y = jr.as_d(jr.sub(jr.call(l_a, "Y_0", []), jr.mul(jr.get_field(l_a, "boxOriginY"), jr.call_static("Math", "abs_1", [jr.get_field(l_a, "scaleY")]))))
                let l_u = jr.as_d(jr.sub(jr.call(l_b, "X_0", []), jr.mul(jr.get_field(l_b, "boxOriginX"), jr.call_static("Math", "abs_1", [jr.get_field(l_b, "scaleX")]))))
                let l_v = jr.as_d(jr.sub(jr.call(l_b, "Y_0", []), jr.mul(jr.get_field(l_b, "boxOriginY"), jr.call_static("Math", "abs_1", [jr.get_field(l_b, "scaleY")]))))
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.le(jr.add(l_x, jr.to_d(jr.get_field(l_a, "width"))), l_u)) { True -> jr.JBool(True) False -> jr.ge(l_x, jr.add(l_u, jr.to_d(jr.get_field(l_b, "width")))) }) { True -> jr.JBool(True) False -> jr.le(jr.add(l_y, jr.to_d(jr.get_field(l_a, "height"))), l_v) }) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.add(l_v, jr.to_d(jr.get_field(l_b, "height")))) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.get_field(this, "inverted")) {
                    True -> {
                    jr.set(l_blocked, jr.JBool(True))
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.get_field(this, "movingPair")) {
                    True -> {
                    case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "pairFrame"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", []))) { True -> jr.eq(jr.get_field(this, "previousPairX"), jr.call(l_a, "X_0", [])) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(this, "previousPairY"), jr.call(l_a, "Y_0", [])) False -> jr.JBool(False) }) {
                        True -> {
                        jr.throw(jr.new("IllegalStateException", [jr.concat(jr.JStr("Collision loop did not move "), jr.get_field(l_a, "name"))]))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set_field(this, "pairFrame", jr.as_j(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])))
                    jr.set_field(this, "previousPairX", jr.as_i(jr.call(l_a, "X_0", [])))
                    jr.set_field(this, "previousPairY", jr.as_i(jr.call(l_a, "Y_0", [])))
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_matches, "include_1", [l_source])
                jr.call(l_matches, "include_1", [l_target])
                jr.ret(jr.JBool(True))
                Nil
            } })
            case jr.truth(case jr.truth(jr.get_field(this, "inverted")) { True -> jr.not(jr.get(l_blocked)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_matches, "include_1", [l_source])
                jr.set(l_found, jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.get(l_found))
        jr.JNull
    })
}

fn c1_m204__saveactionpair(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_target] = jargs
        jr.aset(jr.get_field(this, "collisionContext"), jr.JInt(0), l_source)
        jr.aset(jr.get_field(this, "collisionContext"), jr.JInt(1), l_target)
        jr.call(this, "pick_2", [jr.get_field(this, "collisionContext"), l_source])
        let l_target_index = jr.as_i(jr.add(jr.get_field(this, "collisionActionOffset"), jr.get_field(this, "collisionSlot")))
        case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "collisionSlot"), jr.JInt(0))) { True -> jr.lt(l_target_index, jr.alen(jr.get_field(this, "collisionContext"))) False -> jr.JBool(False) }) {
            True -> {
            jr.aset(jr.get_field(this, "collisionContext"), l_target_index, l_target)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m205__filteredcontact(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_target] = jargs
    jr.method(fn() {
            let l_a = jr.get_field(l_source, "gdObject")
            let l_b = jr.get_field(l_target, "gdObject")
            case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.alen(jr.get_field(this, "parameters")), jr.JInt(4))) { True -> jr.eq(jr.to_i(jr.call(l_a, "Angle_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.eq(jr.to_i(jr.call(l_b, "Angle_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            let l_tolerance = jr.as_i(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(4)])])) { True -> jr.JInt(1) False -> jr.JInt(0) })
            jr.ret(case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.add(jr.call(l_a, "X_0", []), jr.get_field(l_a, "width")), jr.add(jr.call(l_b, "X_0", []), l_tolerance))) { True -> jr.ge(jr.add(jr.call(l_b, "X_0", []), jr.get_field(l_b, "width")), jr.add(jr.call(l_a, "X_0", []), l_tolerance)) False -> jr.JBool(False) }) { True -> jr.ge(jr.add(jr.call(l_a, "Y_0", []), jr.get_field(l_a, "height")), jr.add(jr.call(l_b, "Y_0", []), l_tolerance)) False -> jr.JBool(False) }) { True -> jr.ge(jr.add(jr.call(l_b, "Y_0", []), jr.get_field(l_b, "height")), jr.add(jr.call(l_a, "Y_0", []), l_tolerance)) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call_static("GDInstruction", "intersects_2", [l_source, l_target]))
        jr.JNull
    })
}

fn c1_m206__collisionselection(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
    jr.method(fn() {
            let l_targets = jr.new("ArrayList", [])
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), l_targets])
            let l_filter = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CollisionNP")])
            let l_selection = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")])
            case jr.truth(l_filter) {
            True -> {
            jr.call(l_selection, "reset_0", [])
            Nil
        }
            False -> Nil
        }
            let l_matched = jr.cell(jr.JBool(False))
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_source) { {
            case jr.truth(jr.call(l_source, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_overlap = jr.cell(jr.JBool(False))
            jr.for_each("", l_targets, fn(l_target) { {
                case jr.truth(case jr.truth(jr.eq(l_source, l_target)) { True -> jr.JBool(True) False -> jr.call(l_target, "isDestroyed_0", []) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_overlap, case jr.truth(l_filter) { True -> jr.call(this, "filteredContact_2", [l_source, l_target]) False -> jr.call_static("GDInstruction", "intersects_2", [l_source, l_target]) })
                case jr.truth(jr.get(l_overlap)) {
                    True -> {
                    case jr.truth(case jr.truth(case jr.truth(case jr.truth(l_filter) { True -> jr.not(jr.get(l_matched)) False -> jr.JBool(False) }) { True -> jr.not(jr.get_field(this, "inverted")) False -> jr.JBool(False) }) { True -> jr.ge(jr.get_field(this, "collisionActionOffset"), jr.JInt(0)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.call(this, "saveActionPair_2", [l_source, l_target])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            case jr.truth(l_filter) {
                True -> {
                jr.call(l_selection, "consider_1", [l_source])
                case jr.truth(jr.ne(jr.get_field(this, "inverted"), jr.get(l_overlap))) {
                    True -> {
                    case jr.truth(jr.not(jr.get(l_matched))) {
                        True -> {
                        jr.call(this, "pick_2", [l_picked, l_source])
                        jr.call(this, "pick_2", [jr.get_field(this, "createSource"), l_source])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(l_selection, "include_1", [l_source])
                    jr.set(l_matched, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> case jr.truth(jr.ne(jr.get(l_overlap), jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AllCollide")]))) {
                True -> {
                jr.ret(jr.get_field(this, "inverted"))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        } })
            jr.ret(case jr.truth(l_filter) { True -> jr.get(l_matched) False -> jr.not(jr.get_field(this, "inverted")) })
        jr.JNull
    })
}

fn c1_m207__colliding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
    jr.method(fn() {
            let l_candidates = jr.new("ArrayList", [])
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), l_candidates])
            case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "iteratedCollisionTarget")) { True -> jr.ge(jr.get_field(this, "collisionSlot"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.get_field(this, "collisionSlot"), jr.alen(l_picked)) False -> jr.JBool(False) }) {
            True -> {
            let l_iteration = jr.aget(l_picked, jr.get_field(this, "collisionSlot"))
            case jr.truth(jr.not(jr.call(l_candidates, "contains_1", [l_iteration]))) {
                True -> {
                jr.ret(jr.get_field(this, "inverted"))
                Nil
            }
                False -> Nil
            }
            jr.call(l_candidates, "clear_0", [])
            jr.call(l_candidates, "add_1", [l_iteration])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ge(jr.get_field(this, "targetCollision"), jr.JInt(0))) {
            True -> {
            let l_hits = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "targetCollision")])
            jr.call(l_hits, "reset_0", [])
            let l_found = jr.cell(jr.JBool(False))
            jr.for_each("", l_candidates, fn(l_second) { {
                jr.call(l_hits, "consider_1", [l_second])
                case jr.truth(jr.call(l_second, "isDestroyed_0", [])) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_contact = jr.cell(jr.JBool(False))
                jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_first) { {
                    case jr.truth(case jr.truth(case jr.truth(jr.ne(l_first, l_second)) { True -> jr.not(jr.call(l_first, "isDestroyed_0", [])) False -> jr.JBool(False) }) { True -> jr.call(this, "filteredContact_2", [l_first, l_second]) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set(l_contact, jr.JBool(True))
                        case jr.truth(jr.ge(jr.get_field(this, "collisionActionOffset"), jr.JInt(0))) {
                            True -> {
                            jr.call(this, "saveActionPair_2", [l_first, l_second])
                            Nil
                        }
                            False -> {
                            jr.call(this, "pick_2", [jr.get_field(this, "collisionContext"), l_first])
                            Nil
                        }
                        }
                        case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "collisionSlot"), jr.JInt(0))) { True -> jr.lt(jr.get_field(this, "collisionSlot"), jr.alen(jr.get_field(this, "collisionContext"))) False -> jr.JBool(False) }) {
                            True -> {
                            jr.aset(jr.get_field(this, "collisionContext"), jr.get_field(this, "collisionSlot"), l_second)
                            Nil
                        }
                            False -> Nil
                        }
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                case jr.truth(jr.ne(jr.get(l_contact), jr.get_field(this, "inverted"))) {
                    True -> {
                    jr.call(l_hits, "include_1", [l_second])
                    jr.set(l_found, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            jr.ret(jr.get(l_found))
            Nil
        }
            False -> Nil
        }
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "selection"), fn(l_first) { {
            case jr.truth(jr.call(l_first, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.for_each("", l_candidates, fn(l_second) { {
                case jr.truth(case jr.truth(jr.eq(l_first, l_second)) { True -> jr.JBool(True) False -> jr.call(l_second, "isDestroyed_0", []) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call_static("GDInstruction", "intersects_2", [l_first, l_second])) {
                    True -> {
                    case jr.truth(jr.get_field(this, "inverted")) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.ge(jr.get_field(this, "collisionActionOffset"), jr.JInt(0))) {
                        True -> {
                        jr.call(this, "saveActionPair_2", [l_first, l_second])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(this, "pick_2", [l_picked, l_first])
                    case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "collisionSlot"), jr.JInt(0))) { True -> jr.lt(jr.get_field(this, "collisionSlot"), jr.alen(l_picked)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.aset(l_picked, jr.get_field(this, "collisionSlot"), l_second)
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            Nil
        } })
            jr.ret(jr.get_field(this, "inverted"))
        jr.JNull
    })
}

fn c1_m211__dragcamera(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.gt(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "startedTouches_0", []), jr.JInt(0))) { True -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasPointer_1", [jr.get_field(this, "cameraPointer")])) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "cameraPointer", jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "startedId_1", [jr.JInt(0)])))
            jr.set_field(this, "previousPointerX", jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "touchCoordinate_2", [jr.get_field(this, "cameraPointer"), jr.JBool(True)])))
            jr.set_field(this, "previousPointerY", jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "touchCoordinate_2", [jr.get_field(this, "cameraPointer"), jr.JBool(False)])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasPointer_1", [jr.get_field(this, "cameraPointer")]))) {
            True -> {
            jr.set_field(this, "cameraPointer", jr.as_i(jr.JInt(-1)))
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_name = jr.call(this, "s_1", [jr.JInt(2)])
            let l_direction = jr.call(this, "s_1", [jr.JInt(3)])
            let l_x = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "touchCoordinate_2", [jr.get_field(this, "cameraPointer"), jr.JBool(True)]))
            let l_y = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "touchCoordinate_2", [jr.get_field(this, "cameraPointer"), jr.JBool(False)]))
            let l_dx = jr.as_i(case jr.truth(jr.call(l_direction, "equals_1", [jr.JStr("vertical")])) { True -> jr.JInt(0) False -> jr.sub(jr.get_field(this, "previousPointerX"), l_x) })
            let l_dy = jr.as_i(case jr.truth(jr.call(l_direction, "equals_1", [jr.JStr("horizontal")])) { True -> jr.JInt(0) False -> jr.sub(jr.get_field(this, "previousPointerY"), l_y) })
            jr.set_field(this, "previousPointerX", jr.as_i(l_x))
            jr.set_field(this, "previousPointerY", jr.as_i(l_y))
            case jr.truth(jr.get_field(this, "roomView")) {
            True -> {
            let l_zoom = jr.as_d(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraZoom_1", [l_name]))
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "centerWorldView_3", [l_name, jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [l_name]), jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.to_d(l_dx), l_zoom)]))), jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [l_name]), jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.to_d(l_dy), l_zoom)])))])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(this, "setCameraOrigin_3", [l_name, jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [l_name]), l_dx), jr.add(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [l_name]), l_dy)])
        jr.JNull
    })
}

fn c1_m213__withdistancetargets(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_output] = jargs
    let l_output = jr.as_i(l_output)
        jr.set_field(this, "distanceTargets", jr.JBool(True))
        jr.set_field(this, "resultNode", jr.as_i(l_output))
    this
}

fn c1_m214__selectdistancetargets(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_result = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")])
        jr.call(l_result, "reset_0", [])
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
        let l_nearest = jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "nearestByNode"), "get_1", [jr.get_inherited(this, "GDInstruction", "nearestNode")])
        let l_matched = jr.cell(jr.JBool(False))
        {
            jr.set_inherited(this, "GDInstruction", "selected", jr.JInt(0))
            jr.for_loop("", fn() { jr.lt(jr.get_inherited(this, "GDInstruction", "selected"), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get_inherited(this, "GDInstruction", "selected") }, fn(jv) { jr.set_inherited(this, "GDInstruction", "selected", jv) }, 1, True) Nil }, fn() {
            let l_target = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get_inherited(this, "GDInstruction", "selected")])
            jr.call(l_result, "consider_1", [l_target])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_nearest, jr.JNull)) { True -> jr.JBool(True) False -> jr.eq(l_nearest, l_target) }) { True -> jr.JBool(True) False -> jr.call(l_nearest, "isDestroyed_0", []) }) { True -> jr.JBool(True) False -> jr.call(l_target, "isDestroyed_0", []) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_dx = jr.as_d(jr.to_d(jr.sub(jr.call(jr.get_field(l_target, "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_nearest, "gdObject"), "CenterX_0", []))))
            let l_dy = jr.as_d(jr.to_d(jr.sub(jr.call(jr.get_field(l_target, "gdObject"), "CenterY_0", []), jr.call(jr.get_field(l_nearest, "gdObject"), "CenterY_0", []))))
            case jr.truth(jr.ne(jr.get_field(this, "inverted"), jr.lt(jr.call_static("Math", "hypot_2", [l_dx, l_dy]), jr.call(this, "n_1", [jr.JInt(2)])))) {
                True -> {
                jr.call(l_result, "include_1", [l_target])
                jr.set(l_matched, jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.get(l_matched)
}

fn c1_m215__withnearestnode(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_node] = jargs
    let l_node = jr.as_i(l_node)
        jr.set_inherited(this, "GDInstruction", "nearestNode", l_node)
    this
}

fn c1_m216__withobjectslot(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_slot] = jargs
    let l_slot = jr.as_i(l_slot)
        jr.set_field(this, "objectSlot", jr.as_i(l_slot))
    this
}

fn c1_m217__pick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked, l_layer] = jargs
        case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "objectSlot"), jr.JInt(0))) { True -> jr.lt(jr.get_field(this, "objectSlot"), jr.alen(l_picked)) False -> jr.JBool(False) }) {
            True -> {
            jr.aset(l_picked, jr.get_field(this, "objectSlot"), l_layer)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m218__objects(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_index, l_picked] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_scene_index = case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.call(l_name, "equals_1", [jr.get_inherited(this, "GDInstruction", "pointerSelection")]) False -> jr.JBool(False) }) { True -> jr.not(jr.call(l_name, "isEmpty_0", [])) False -> jr.JBool(False) }
            case jr.truth(jr.instance_of(jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "get_1", [l_name]), "GDGameLayer")) {
            True -> {
            jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "add_1", [jr.call(jr.get_inherited(this, "GDInstruction", "arguments"), "get_1", [l_name])])
            Nil
        }
            False -> case jr.truth(l_scene_index) {
            True -> {
            jr.call_inherited(this, "GDInstruction", "collectScene_2", [l_name, jr.get_inherited(this, "GDInstruction", "selection")])
            Nil
        }
            False -> {
            jr.call_inherited(this, "GDInstruction", "collect_2", [l_name, jr.get_inherited(this, "GDInstruction", "selection")])
            Nil
        }
        }
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("VarObjet")])) { True -> jr.call(jr.call(this, "p_1", [jr.JInt(3)]), "contains_1", [jr.JStr(".Variable(")]) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.call(this, "p_1", [jr.JInt(3)]), "startsWith_1", [jr.concat(l_name, jr.JStr("."))])) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> jr.get_field(this, "platformCollisionSelection") }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Raycast")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("RaycastToPosition")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CollisionPoint")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PickRandomInstance")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AjoutHasard")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("ObjectStack::Contains")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectStack::HasOnTop")]) }) {
            True -> {
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "objectSlot"), jr.JInt(0))) { True -> jr.lt(jr.get_field(this, "objectSlot"), jr.alen(l_picked)) False -> jr.JBool(False) }) {
            True -> {
            let l_layer = jr.aget(l_picked, jr.get_field(this, "objectSlot"))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ne(l_layer, jr.JNull)) { True -> jr.gt(jr.alen(jr.get_inherited(this, "GDInstruction", "instanceFilters")), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "name")]) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [l_layer])) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.ne(l_layer, jr.JNull)) { True -> case jr.truth(jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "name")])) { True -> jr.JBool(True) False -> jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [l_layer]) } False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "clear_0", [])
                jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "add_1", [l_layer])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            jr.for_each("", l_picked, fn(l_layer) { {
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ne(l_layer, jr.JNull)) { True -> jr.gt(jr.alen(jr.get_inherited(this, "GDInstruction", "instanceFilters")), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "name")]) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [l_layer])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ne(l_layer, jr.JNull)) { True -> case jr.truth(jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "name")])) { True -> jr.JBool(True) False -> jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [l_layer]) } False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "clear_0", [])
                    jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "add_1", [l_layer])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            Nil
        }
        }
        }
            case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "createdOrbitTarget")) { True -> jr.lt(l_index, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", []), jr.JInt(1)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "subList_2", [jr.JInt(0), jr.sub(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", []), jr.JInt(1))]), "clear_0", [])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ge(l_index, jr.JInt(0))) {
            True -> {
            case jr.truth(jr.ge(l_index, jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", []))) {
                True -> {
                jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "clear_0", [])
                Nil
            }
                False -> {
                let l_layer = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [l_index])
                jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "clear_0", [])
                case jr.truth(case jr.truth(jr.not(l_scene_index)) { True -> jr.JBool(True) False -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "overPointer_3", [l_layer, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])]) }) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "add_1", [l_layer])
                    case jr.truth(l_scene_index) {
                        True -> {
                        jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "instanceFilters"), fn(l_node) { {
                            jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [l_node]), "restrict_1", [jr.get_inherited(this, "GDInstruction", "selection")])
                            Nil
                        } })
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
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(this, "behaviorAction")) {
            True -> {
            let l_action = jr.call(jr.get_field(this, "behaviorExpressions"), "get_1", [jr.get_field(this, "type")])
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                jr.set_inherited(this, "GDInstruction", "selected", jr.get(l_i))
                jr.call(l_action, "applyTo_3", [this, jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get(l_i)]), jr.get_field(this, "healthDefaults")])
                Nil
            })
                Nil
            }
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(this, "pairSelection")) {
            True -> {
            jr.ret(jr.call(this, "selectPair_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "resultNode"), jr.JInt(0))) { True -> case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::Collision")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::CollisionStarted")]) } False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(this, "selectPhysicsPairs_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("NoneCollide")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AllCollide")]) }) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CollisionNP")])) { True -> jr.ge(jr.get_field(this, "resultNode"), jr.JInt(0)) False -> jr.JBool(False) } }) {
            True -> {
            jr.ret(jr.call(this, "collisionSelection_1", [l_picked]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CollisionNP")])) {
            True -> {
            jr.ret(jr.call(this, "colliding_1", [l_picked]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("RaycastToPosition")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Raycast")]) }) {
            True -> {
            case jr.truth(jr.ge(jr.get_field(this, "resultNode"), jr.JInt(0))) {
                True -> {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")]), "reset_0", [])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.call(this, "raycast_1", [l_picked]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "resultNode"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PickRandomInstance")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AjoutHasard")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("EstTourne")]) }) {
            True -> {
            let l_matches = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")])
            jr.call(l_matches, "reset_0", [])
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PickRandomInstance")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AjoutHasard")]) }) {
                True -> {
                let l_chosen = jr.call(l_matches, "choose_2", [jr.get_inherited(this, "GDInstruction", "selection"), jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "instanceRandom")])
                case jr.truth(case jr.truth(l_chosen) { True -> jr.not(jr.get_field(this, "inverted")) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_matches, "restrict_1", [jr.get_inherited(this, "GDInstruction", "selection")])
                    jr.call(this, "pick_2", [l_picked, jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)])])
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.ne(jr.get_field(this, "inverted"), l_chosen))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("EstTourne")])) {
                True -> {
                let l_targets = jr.new("ArrayList", [])
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), l_targets])
                jr.ret(jr.call(l_matches, "facing_4", [jr.get_inherited(this, "GDInstruction", "selection"), l_targets, jr.call(this, "n_1", [jr.JInt(2)]), jr.get_field(this, "inverted")]))
                Nil
            }
                False -> Nil
            }
            let l_found = jr.cell(jr.JBool(False))
            {
                jr.set_inherited(this, "GDInstruction", "selected", jr.JInt(0))
                jr.for_simple(fn() { jr.lt(jr.get_inherited(this, "GDInstruction", "selected"), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get_inherited(this, "GDInstruction", "selected") }, fn(jv) { jr.set_inherited(this, "GDInstruction", "selected", jv) }, 1, True) Nil }, fn() {
                let l_layer = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get_inherited(this, "GDInstruction", "selected")])
                jr.call(l_matches, "consider_1", [l_layer])
                case jr.truth(case jr.truth(jr.not(jr.call(l_layer, "isDestroyed_0", []))) { True -> jr.ne(jr.get_field(this, "inverted"), jr.call(this, "test_1", [l_layer])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_matches, "include_1", [l_layer])
                    case jr.truth(jr.not(jr.get(l_found))) {
                        True -> {
                        case jr.truth(jr.call(jr.JStr("CollisionPoint"), "equals_1", [jr.get_field(this, "type")])) {
                            True -> {
                            jr.call(this, "pick_2", [l_picked, l_layer])
                            Nil
                        }
                            False -> Nil
                        }
                        jr.call(this, "pick_2", [jr.get_field(this, "createSource"), l_layer])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_found, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            jr.ret(jr.get(l_found))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PickNearest")])) {
            True -> {
            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "nearestByNode"), "remove_1", [jr.get_inherited(this, "GDInstruction", "nearestNode")])
            case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            let l_x = jr.as_d(jr.call(this, "n_1", [jr.JInt(1)]))
            let l_y = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
            let l_nearest = jr.cell(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)]))
            let l_best = jr.cell(jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(jr.to_d(jr.call(jr.get_field(jr.get(l_nearest), "gdObject"), "CenterX_0", [])), l_x), jr.sub(jr.to_d(jr.call(jr.get_field(jr.get(l_nearest), "gdObject"), "CenterY_0", [])), l_y)])))
            jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_candidate) { {
                let l_distance = jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(jr.to_d(jr.call(jr.get_field(l_candidate, "gdObject"), "CenterX_0", [])), l_x), jr.sub(jr.to_d(jr.call(jr.get_field(l_candidate, "gdObject"), "CenterY_0", [])), l_y)]))
                case jr.truth(case jr.truth(jr.get_field(this, "inverted")) { True -> jr.gt(l_distance, jr.get(l_best)) False -> jr.lt(l_distance, jr.get(l_best)) }) {
                    True -> {
                    jr.set(l_nearest, l_candidate)
                    jr.set(l_best, jr.as_d(l_distance))
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            jr.call(this, "pick_2", [l_picked, jr.get(l_nearest)])
            case jr.truth(jr.ge(jr.get_inherited(this, "GDInstruction", "nearestNode"), jr.JInt(0))) {
                True -> {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "nearestByNode"), "put_2", [jr.get_inherited(this, "GDInstruction", "nearestNode"), jr.get(l_nearest)])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.ge(jr.get_inherited(this, "GDInstruction", "nearestNode"), jr.JInt(0))) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "nearestByNode"), "get_1", [jr.get_inherited(this, "GDInstruction", "nearestNode")])]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "clear_0", [])
            jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "add_1", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "nearestByNode"), "get_1", [jr.get_inherited(this, "GDInstruction", "nearestNode")])])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PickedInstancesCount")])) {
            True -> {
            jr.ret(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "matches_2", [jr.call_inherited(this, "GDInstruction", "pickedCount_2", [l_name, jr.get_inherited(this, "GDInstruction", "selection")]), jr.JInt(1)])))
            Nil
        }
            False -> Nil
        }
            let l_action = case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("LevelSelector::LevelSelector::")])) { True -> jr.not(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::IsAnyLevelChosen")])) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "orbitDefaults"), jr.get_static("GDInstruction", "NO_ORBIT")) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectStack::ObjectStack::AddOnTop")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectStack::ObjectStack::Remove")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectStack::ObjectStack::Clear")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Recolorizer::")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlayingCard::PlayingCard::SetCardId")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("GamepadTester::GamepadTester::SetPlayerId")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CancellableDraggable::CancellableDraggable::CancelLastDragging")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CancellableDraggable::CancellableDraggable::CancelLastDraggingS")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Sticker::Sticker::Unstick")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectStack::ObjectStack::MoveInto")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectStack::ObjectStack::Shuffle")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ThreeDFlip::ThreeDFlip::Flip")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Territory::Territory::Initialize")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PathPainter::PathPainter::Abort")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PathPainter::PathPainter::Reset")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PathPainter::PathPainter::DrawPathOnField")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")]) }) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Turret::Turret::")])) { True -> jr.not(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Turret::Turret::IsMoving")])) False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ThreeDFlip::ThreeDFlip::FlipToSecond")]) }) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Flash::Flash")])) { True -> jr.not(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::IsFlashing")])) False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("VideoAction::")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectSpawner::ObjectSpawner::SetSpawnPeriod")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectSpawner::ObjectSpawner::SpawnObject")]) }) { True -> jr.JBool(True) False -> case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("MarchingSquares::MarchingSquaresBehavior::")])) { True -> jr.not(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::ContainsPoint")])) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::CheckFieldValue")])) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::CheckFillOutside")])) False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("PrimitiveDrawing::")]) }) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Physics2::Add")])) { True -> jr.call(jr.get_field(this, "type"), "contains_1", [jr.JStr("Joint")]) False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::SetFixedRotation")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::SetDynamic")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::ApplyImpulse")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::ApplyForceTowardPosition")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::SetStatic")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::LinearVelocityX")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::LinearVelocityY")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::LinearVelocityAngle")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::LinearDamping")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::ApplyForce")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::ApplyImpulseTowardPosition")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::ApplyPolarImpulse")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::ApplyPolarForce")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::ApplyTorque")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ModVarObjet")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("OpacityCapability::OpacityBehavior::SetValue")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Player::PlayerBehavior::PutBomb")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Player::PlayerBehavior::AllowToWalkOnBomb")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Player::PlayerBehavior::SeparateFromBomb")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PauseObjectTimer")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("UnPauseObjectTimer")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("RemoveObjectTimer")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Delete")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ResetObjectTimer")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetNumberObjectVariable")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::TweenBehavior::AddObjectPositionTween2")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::TweenBehavior::AddObjectOpacityTween2")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::AddObjectOpacityTween")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::AddObjectScaleTween")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::AddObjectAngleTween")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::AddObjectPositionTween")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::AddObjectPositionXTween")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::AddObjectPositionYTween")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::TweenBehavior::AddObjectPositionXTween2")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::TweenBehavior::AddObjectPositionYTween2")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::TweenBehavior::AddObjectScaleTween2")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetCenter")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetCenterX")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetCenterY")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("FlippableCapability::FlippableBehavior::FlipY")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("FlippableCapability::FlippableBehavior::FlipX")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ActivateBehavior")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("TopDownMovementBehavior::Simulate")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AdvancedJump::HorizontalDash::SimulateDashKey")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AdvancedJump::DiveDash::SimulateDiveKey")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("HedgehogPlatformer::HedgehogCharacter::Simulate")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::SimulateLeftKey")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::SimulateRightKey")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::SimulateJumpKey")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::SimulateUpKey")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::SimulateDownKey")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::SimulateLadderKey")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TextContainerCapability::TextContainerBehavior::SetValue")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TextInput::TextInputObject::SetText")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TextObject::String")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("EnableEffect")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetEffectStringParameter")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetEffectDoubleParameter")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SnapToGrid::SnapObjectToVirtualGrid")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetStringObjectVariable")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetBooleanObjectVariable")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetObjectVariableAsBoolean")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Sticker::Sticker::Stick")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ToggleObjectVariableAsBoolean")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PushStringToObjectVariable")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PushNumberToObjectVariable")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectVariableRemoveAt")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::SetCanJump")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::JumpSpeed")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::SimulateControl")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::JumpSustainTime")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::Gravity")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::MaxFallingSpeed")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformerTrajectory::PlatformerEvaluator::DrawJump")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetX")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetY")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Show")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Hide")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("BehaviorRemapper::RemapForPlatformer::SetCustom")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PauseAnimation")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlayAnimation")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AnimatableCapability::AnimatableBehavior::PauseAnimation")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AnimatableCapability::AnimatableBehavior::PlayAnimation")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("BBText::SetWrappingWidth")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("BBText::SetColor")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TextObject::Text::SetFontSize")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TextObject::Scale")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TextObject::WrappingWidth")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ResourceBar::ResourceBar::SetValue")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::StopTween")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::TweenBehavior::AddObjectVariableTween3")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Tween::TweenBehavior::AddObjectOpacityTween3")]) }) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("AbilityBar::AbilityBar::")])) { True -> jr.not(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::WasTriggered")])) False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ScoreCounter::ScoreCounter::SetScore")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PanelSpriteButton::PanelSpriteButton::SetLabelText")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PanelSpriteButton::PanelSpriteButton::SetOpacity")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PanelSpriteButton::PanelSpriteButton::Activate")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TopDownMovementBehavior::MaxSpeed")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TopDownMovementBehavior::Deceleration")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("TileMap::Set")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TopDownMovementBehavior::IgnoreDefaultControls")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeLayer")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeScaleWidth")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeScaleHeight")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetXY")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("MettreXY")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("MettreX")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("MettreY")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Health::Health::Hit")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Health::Health::SetHealth")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("MagneticEffect::MagneticEffect::Attraction")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("MagneticEffect::MagneticEffect::StopAttraction")]) }) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("RectangleMovement::RectangleMovement::")])) { True -> jr.not(jr.call(jr.get_field(this, "type"), "contains_1", [jr.JStr("::Is")])) False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CurvedMovement::SpeedPathMovement::SetPath")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CurvedMovement::SpeedPathMovement::SetPositionOnPath")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CurvedMovement::SpeedPathMovement::AccelarateAt")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AddForceVers")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AddForceTowardObject")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PutAroundPosition")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PutAroundObject")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AddForceAL")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AddForceXY")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeScale")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangePlan")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetZOrder")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AnimatableCapability::AnimatableBehavior::SetSpeedScale")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SpineObject::SpineObject::SetAnimation")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeAnimationSpeedScale")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PlatformBehavior::MaxSpeed")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("FlipX")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AnimatableCapability::AnimatableBehavior::SetName")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Bounce::Bounce::BounceOff")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DraggablePhysics::DraggablePhysics::SetMaxForce")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DraggablePhysics::DraggablePhysics::SetMouseButton")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DraggablePhysics::DraggablePhysics::SetFrequency")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DraggablePhysics::DraggablePhysics::SetDamping")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DraggablePhysics::DraggablePhysics::ReleaseDrag")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PanelSpriteSlider::PanelSpriteSlider::SetValue")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PanelSpriteSlider::PanelSpriteSlider::Activate")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ScalableCapability::ScalableBehavior::SetX")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ScalableCapability::ScalableBehavior::SetY")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ResizableCapability::ResizableBehavior::SetWidth")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ResizableCapability::ResizableBehavior::SetHeight")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("FaceForward::FaceForward::SetRotationSpeed")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Checkbox::Checkbox::SetChecked")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DraggableSliderControl::DraggableSliderControl::SetValue")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DraggableSliderControl::DraggableSliderControl::SetValueMax")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("BitmapText::SetTint")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("BitmapText::BitmapTextObject::SetText")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("BitmapText::BitmapTextObject::SetOpacity")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ScalableCapability::ScalableBehavior::SetValue")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeColor")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Opacity")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Rotate")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("RotateTowardPosition")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TourneVersPos")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TourneVers")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("MultitouchJoystick::MultitouchJoystick::ActivateJoystick")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("RotateTowardAngle")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TiledUnitsBar::TiledUnitsBar::SetValue")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TiledSpriteObject::Width")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TiledSpriteObject::SetOpacity")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TiledSpriteObject::XOffset")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("TiledSpriteObject::YOffset")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SeparateFromObjects")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AddForceTowardPosition")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PathfindingBehavior::MaxSpeed")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PathfindingBehavior::SetDestination")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("NavMeshPathfinding::MoveTo")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CharacterMovement::ChooseAnimationDirection")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("DrawPathfinding::DrawPathfinding::DrawPathfinding")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetAngle")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeDirection")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Arreter")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ClearForces")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeSprite")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeAnimation")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetAnimationName")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AnimatableCapability::AnimatableBehavior::SetIndex")]) }
            let l_end = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", []))
            {
            jr.set_inherited(this, "GDInstruction", "selected", jr.JInt(0))
            jr.for_loop("", fn() { jr.lt(jr.get_inherited(this, "GDInstruction", "selected"), l_end) }, fn() { jr.incr(fn() { jr.get_inherited(this, "GDInstruction", "selected") }, fn(jv) { jr.set_inherited(this, "GDInstruction", "selected", jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get_inherited(this, "GDInstruction", "selected")])
            case jr.truth(l_action) {
                True -> {
                case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "buttonFilter"), "isEmpty_0", []))) { True -> jr.eq(jr.get_field(this, "buttonInverted"), jr.call(this, "buttonMatches_2", [l_layer, jr.get_field(this, "buttonFilter")])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(case jr.truth(jr.call(this, "matchesNumbers_1", [jr.get_field(l_layer, "gdObject")])) { True -> jr.call(this, "matchesStrings_1", [jr.get_field(l_layer, "gdObject")]) False -> jr.JBool(False) }) { True -> jr.call(this, "matchesCaptions_1", [l_layer]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(this, "change_1", [l_layer])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.get_field(this, "pointerFilter")) { True -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "overPointer_3", [l_layer, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])])) False -> jr.JBool(False) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> case jr.truth(jr.ne(jr.get_field(this, "inverted"), jr.call(this, "test_1", [l_layer]))) {
                True -> {
                jr.call(this, "pick_2", [l_picked, l_layer])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            }
            }
            Nil
        })
            Nil
        }
            jr.ret(l_action)
        jr.JNull
    })
}

fn c1_m219__test(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.JStr("GamepadTester::GamepadTester::PlayerId"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(case jr.truth(jr.gt(jr.alen(jr.get_field(l_layer, "gamepadTester")), jr.JInt(0))) { True -> jr.call(this, "matches_2", [jr.get_field(jr.aget(jr.get_field(l_layer, "gamepadTester"), jr.JInt(0)), "player"), jr.JInt(1)]) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("ResizableCapability::ResizableBehavior::Width"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(this, "matches_2", [case jr.truth(jr.eq(jr.get_field(l_layer, "strokeSurface"), jr.get_static("GDStrokeSurface", "EMPTY"))) { True -> jr.get_field(jr.get_field(l_layer, "gdObject"), "width") False -> jr.call(jr.get_field(l_layer, "strokeSurface"), "width_0", []) }, jr.JInt(2)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("ResizableCapability::ResizableBehavior::Height"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(this, "matches_2", [case jr.truth(jr.eq(jr.get_field(l_layer, "strokeSurface"), jr.get_static("GDStrokeSurface", "EMPTY"))) { True -> jr.get_field(jr.get_field(l_layer, "gdObject"), "height") False -> jr.call(jr.get_field(l_layer, "strokeSurface"), "height_0", []) }, jr.JInt(2)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("PathPainter::PathPainter::")])) {
            True -> {
            case jr.truth(jr.not(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "fieldPaths"), "containsKey_1", [l_layer]))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            let l_path = jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "fieldPaths"), "get_1", [l_layer])
            let l_x = jr.as_d(jr.call_inherited(this, "GDInstruction", "number_1", [jr.JStr("CursorX()")]))
            let l_y = jr.as_d(jr.call_inherited(this, "GDInstruction", "number_1", [jr.JStr("CursorY()")]))
            case jr.truth(jr.call(l_path, "step_4", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pointerDown_1", [jr.JStr("Left")]), l_x, l_y])) {
                True -> {
                jr.call(l_path, "display_3", [l_layer, l_x, l_y])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::HasIntersectionWithBall")])) {
                True -> {
                let l_fields = jr.new("ArrayList", [])
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_fields])
                jr.for_each_simple(l_fields, fn(l_field) { {
                    case jr.truth(case jr.truth(jr.not(jr.call(l_field, "isDestroyed_0", []))) { True -> jr.call(l_path, "intersects_3", [jr.get_field(l_field, "field"), l_x, l_y]) False -> jr.JBool(False) }) {
                        True -> {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.call(l_path, "condition_1", [jr.get_field(this, "type")]))
            Nil
        }
            False -> Nil
        }
            let l_any_type = jr.get_field(l_layer, "gdObject")
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("PlayingCard::PlayingCard::Check")])) {
            True -> {
            jr.ret(jr.call_inherited(this, "GDInstruction", "checkCard_4", [l_layer, jr.get_field(this, "type"), jr.call(this, "p_1", [jr.JInt(1)]), jr.call(this, "p_1", [jr.JInt(2)])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("ObjectStack::ObjectStack::CheckHeight"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.eq(jr.to_d(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer]), "size_0", [])), jr.call(this, "n_1", [jr.JInt(2)])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("MarchingSquares::MarchingSquaresBehavior::ContainsPoint"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_field(l_layer, "field"), "contains_2", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.gt(jr.call(jr.get_field(l_layer, "field"), "valueAt_2", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])]), jr.call(this, "n_1", [jr.JInt(4)])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.eq(jr.call(jr.get_field(l_layer, "field"), "fillOutside_0", []), jr.call(this, "copySetting_1", [jr.JInt(2)])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("ToggleSwitch::ToggleSwitch::IsChecked"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.call(l_layer, "control_0", []), "checked_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "justSwitched_2", [l_layer, jr.call(jr.get_inherited(this, "GDInstruction", "state"), "checked_1", [l_layer])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("PanelSpriteButton::PanelSpriteButton::IsActivated"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enabled_2", [l_layer, jr.JStr("ButtonFSM")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("ButtonStates::ButtonFSM::")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("PanelSpriteButton::PanelSpriteButton::")]) }) { True -> case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::IsIdle")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::IsClicked")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::IsPressed")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::IsPressedOutside")]) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::IsHovered")]) } False -> jr.JBool(False) }) {
            True -> {
            let l_button_behavior = case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("PanelSpriteButton::")])) { True -> jr.JStr("ButtonFSM") False -> jr.call(this, "p_1", [jr.JInt(1)]) }
            jr.ret(case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enabled_2", [l_layer, l_button_behavior])) { True -> jr.call(this, "buttonMatches_2", [l_layer, jr.get_field(this, "type")]) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")])) {
            True -> {
            jr.ret(jr.get_field(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "spawner_1", [l_layer]), "spawned"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "checked_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "justSwitched_2", [l_layer, jr.JBool(True)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "justSwitched_2", [l_layer, jr.JBool(False)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(case jr.truth(jr.call(l_layer, "isVisible_0", [])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hovered_3", [l_layer, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])]) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("DraggablePhysics::DraggablePhysics::IsBeingDragged"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "dragging_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.JStr("MultitouchJoystick::MultitouchJoystick::IsPressed"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("MultitouchJoystick::MultitouchButton::IsPressed"), "equals_1", [jr.get_field(this, "type")]) }) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressing_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("MultitouchJoystick::MultitouchButton::IsReleased"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "clicked_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("ObjectStack::ObjectStack::Height"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(this, "matches_2", [jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer]), "size_0", []), jr.JInt(2)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("ObjectStack::ObjectStack::IsEmpty"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer]), "isEmpty_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("ObjectStack::Contains"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("ObjectStack::ContainsAt"), "equals_1", [jr.get_field(this, "type")]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("ObjectStack::HasOnTop"), "equals_1", [jr.get_field(this, "type")]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("ObjectStack::ContainsBetween"), "equals_1", [jr.get_field(this, "type")]) }) {
            True -> {
            let l_owners = jr.new("ArrayList", [])
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), l_owners])
            jr.for_each("", jr.get_inherited(this, "GDInstruction", "context"), fn(l_candidate) { {
                case jr.truth(case jr.truth(jr.ne(l_candidate, jr.JNull)) { True -> jr.call(l_owners, "contains_1", [l_candidate]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_owners, "clear_0", [])
                    jr.call(l_owners, "add_1", [l_candidate])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            let l_interval = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectStack::ContainsBetween")])
            let l_at = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectStack::ContainsAt")])
            let l_low = jr.as_i(case jr.truth(case jr.truth(l_interval) { True -> jr.JBool(True) False -> l_at }) { True -> jr.to_i(jr.call(this, "n_1", [jr.JInt(4)])) False -> jr.JInt(0) })
            let l_high = jr.as_i(case jr.truth(l_interval) { True -> jr.to_i(jr.call(this, "n_1", [jr.JInt(5)])) False -> case jr.truth(l_at) { True -> l_low False -> jr.get_static("Integer", "MAX_VALUE") } })
            jr.for_each("", l_owners, fn(l_owner) { {
                let l_stack = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_owner])
                let l_position = jr.as_i(jr.call(l_stack, "indexOf_1", [l_layer]))
                case jr.truth(jr.lt(l_position, jr.JInt(0))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectStack::HasOnTop")])) {
                    True -> {
                    case jr.truth(jr.eq(l_position, jr.sub(jr.call(l_stack, "size_0", []), jr.JInt(1)))) {
                        True -> {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.ge(l_position, l_low)) { True -> jr.le(l_position, l_high) False -> jr.JBool(False) }) {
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
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("ThreeDFlip::ThreeDFlip::IsFlipped"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "flipped_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("AdvancedJump::AdvancedJump::CanCoyoteJump"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "canCoyoteJump_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("AbilityBar::AbilityBar::WasTriggered"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(jr.get_field(l_layer, "abilities"), "triggered_1", [jr.call(this, "s_1", [jr.JInt(1)])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("ScoreCounter::ScoreCounter::Score"), "equals_1", [jr.get_field(this, "type")])) {
            True -> {
            jr.ret(jr.call(this, "matches_2", [jr.call(l_layer, "score_0", []), jr.JInt(1)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Swipe::Swipe::IsDone")])) {
            True -> {
            let l_gesture = jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "objectSwipe")
            jr.set_field(l_gesture, "enabled", jr.JBool(True))
            jr.ret(case jr.truth(case jr.truth(jr.eq(jr.get_field(l_gesture, "endFrame"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", []))) { True -> jr.le(jr.to_d(jr.sub(jr.get_field(l_gesture, "end"), jr.get_field(l_gesture, "start"))), jr.mul(jr.get_field(this, "swipeSeconds"), jr.JDouble(1000.0))) False -> jr.JBool(False) }) { True -> jr.ge(jr.call(l_gesture, "measure_1", [jr.JStr("Length")]), jr.get_field(this, "swipeDistance")) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.JStr("DraggableSliderControl::DraggableSliderControl::IsBeingDragged"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasViewControl_1", [l_layer]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "draggingControl_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("RectangleMovement::RectangleMovement::Is")])) {
            True -> {
            jr.ret(jr.call(jr.get_field(l_layer, "rectanglePath"), "matches_1", [jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JChar(58)]), jr.JInt(1))])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Flash::Flash")])) { True -> jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::IsFlashing")]) False -> jr.JBool(False) }) {
            True -> {
            let l_kind = jr.call(jr.get_field(this, "type"), "substring_2", [jr.JInt(7), jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")])])
            jr.ret(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "flash_4", [l_layer, jr.call(this, "p_1", [jr.JInt(1)]), l_kind, jr.JDouble(0.1)]), "running_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("CurvedMovement::SpeedPathMovement::Speed")])) {
            True -> {
            jr.ret(jr.call(this, "matches_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "curves"), "speed_1", [l_layer]), jr.JInt(2)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Player::PlayerBehavior::CanPutBomb")])) {
            True -> {
            jr.ret(jr.call(this, "canPutBomb_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "behaviorExpressions"), "containsKey_1", [jr.get_field(this, "type")])) {
            True -> {
            let l_node = jr.call(jr.get_field(this, "behaviorExpressions"), "get_1", [jr.get_field(this, "type")])
            let l_args = jr.new_array("L", 1, [jr.add(jr.alen(jr.get_field(this, "parameters")), jr.JInt(1))])
            jr.aset(l_args, jr.JInt(1), l_layer)
            jr.aset(l_args, jr.JInt(2), jr.call(this, "p_1", [jr.JInt(1)]))
            let l_others = jr.new("ArrayList", [])
            {
                let l_p = jr.cell(jr.as_i(jr.JInt(2)))
                jr.for_simple(fn() { jr.lt(jr.get(l_p), jr.alen(jr.get_field(this, "parameters"))) }, fn() { jr.incr(fn() { jr.get(l_p) }, fn(jv) { jr.set(l_p, jv) }, 1, True) Nil }, fn() {
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.get(l_p)]), l_others])
                jr.aset(l_args, jr.add(jr.get(l_p), jr.JInt(1)), case jr.truth(jr.call(l_others, "isEmpty_0", [])) { True -> jr.call(this, "s_1", [jr.get(l_p)]) False -> jr.call(l_others, "get_1", [jr.JInt(0)]) })
                Nil
            })
                Nil
            }
            jr.call(l_node, "processExtensionParams_4", [l_args, jr.new_array("I", 1, [jr.alen(l_args)]), jr.new_array("J", 1, [jr.alen(l_args)]), jr.new_array("F", 1, [jr.alen(l_args)])])
            let l_result = jr.call(l_node, "getReturnValue_0", [])
            case jr.truth(case jr.truth(jr.instance_of(l_result, "String")) { True -> jr.ge(jr.alen(jr.get_field(this, "parameters")), jr.JInt(4)) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call_static("GDInstructionOperands", "compare_3", [jr.call(l_result, "compareTo_1", [jr.call(this, "s_1", [jr.JInt(3)])]), jr.call(this, "p_1", [jr.JInt(2)]), jr.JInt(0)]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.instance_of(l_result, "Number")) { True -> jr.ge(jr.alen(jr.get_field(this, "parameters")), jr.JInt(4)) False -> jr.JBool(False) }) { True -> case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("!="), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }) { True -> jr.JBool(True) False -> jr.call(jr.call(this, "p_1", [jr.JInt(2)]), "startsWith_1", [jr.JStr("<")]) }) { True -> jr.JBool(True) False -> jr.call(jr.call(this, "p_1", [jr.JInt(2)]), "startsWith_1", [jr.JStr(">")]) } False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call(this, "matches_2", [jr.call(l_result, "doubleValue_0", []), jr.JInt(2)]))
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.call(jr.JBool(True), "equals_1", [l_result]))
            Nil
        }
            False -> Nil
        }
            {
                let l_stick = jr.cell(jr.JNull)
                let l_stick_x = jr.cell(jr.JDouble(0.0))
                let l_stick_y = jr.cell(jr.JDouble(0.0))
                let l_pushed = jr.cell(jr.JNull)
                let l_distance_targets = jr.cell(jr.JNull)
                let l_limit = jr.cell(jr.JDouble(0.0))
                let l_boolean_path = jr.cell(jr.JNull)
                let l_object_number = jr.cell(jr.JNull)
                let l_value = jr.cell(jr.JNull)
                let l_effect = jr.cell(jr.JNull)
                let l_colliders = jr.cell(jr.JNull)
                let l_vx = jr.cell(jr.JDouble(0.0))
                let l_vy = jr.cell(jr.JDouble(0.0))
                let l_angle = jr.cell(jr.JDouble(0.0))
        jr.switch(jr.get_field(this, "type"), [
        #(False, [jr.JStr("Tween::Exists")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Tween::HasFinished")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "finished_2", [l_layer, jr.call(this, "s_1", [jr.JInt(2)])]))
            Nil
        }),
        #(False, [jr.JStr("Tween::IsPlaying")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "playing_2", [l_layer, jr.call(this, "s_1", [jr.JInt(2)])]))
            Nil
        }),
        #(False, [jr.JStr("CompareObjectTimer")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "objectSeconds_2", [l_layer, jr.call(this, "s_1", [jr.JInt(1)])]), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("AnimatableCapability::AnimatableBehavior::Index")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(l_any_type, "animation"), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("OpacityCapability::OpacityBehavior::Value")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(l_any_type, "opacity"), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way")], fn() {
                case jr.truth(case jr.truth(jr.not(jr.instance_of(l_any_type, "SoftJoystickInterface"))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pointerDown_0", [])) }) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_stick, l_any_type)
                case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasPointer_1", [jr.call(jr.get(l_stick), "getId_0", [])]))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_stick_x, jr.as_d(jr.to_d(jr.call(jr.get(l_stick), "StickForceX_0", []))))
                jr.set(l_stick_y, jr.as_d(jr.to_d(jr.call(jr.get(l_stick), "StickForceY_0", []))))
                case jr.truth(jr.lt(jr.call_static("Math", "max_2", [jr.call_static("Math", "abs_1", [jr.get(l_stick_x)]), jr.call_static("Math", "abs_1", [jr.get(l_stick_y)])]), jr.JDouble(0.1))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("8Way")])) {
                    True -> {
                    let l_vertical = case jr.truth(jr.gt(jr.call_static("Math", "abs_1", [jr.get(l_stick_y)]), jr.mul(jr.JDouble(0.4142), jr.call_static("Math", "abs_1", [jr.get(l_stick_x)])))) { True -> case jr.truth(jr.lt(jr.get(l_stick_y), jr.JDouble(0.0))) { True -> jr.JStr("Down") False -> jr.JStr("Up") } False -> jr.JStr("") }
                    let l_horizontal = case jr.truth(jr.gt(jr.call_static("Math", "abs_1", [jr.get(l_stick_x)]), jr.mul(jr.JDouble(0.4142), jr.call_static("Math", "abs_1", [jr.get(l_stick_y)])))) { True -> case jr.truth(jr.lt(jr.get(l_stick_x), jr.JDouble(0.0))) { True -> jr.JStr("Left") False -> jr.JStr("Right") } False -> jr.JStr("") }
                    jr.ret(jr.call(jr.concat(l_vertical, l_horizontal), "equalsIgnoreCase_1", [jr.call(this, "s_1", [jr.JInt(1)])]))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_pushed, case jr.truth(jr.gt(jr.call_static("Math", "abs_1", [jr.get(l_stick_x)]), jr.call_static("Math", "abs_1", [jr.get(l_stick_y)]))) { True -> case jr.truth(jr.lt(jr.get(l_stick_x), jr.JDouble(0.0))) { True -> jr.JStr("Left") False -> jr.JStr("Right") } False -> case jr.truth(jr.lt(jr.get(l_stick_y), jr.JDouble(0.0))) { True -> jr.JStr("Down") False -> jr.JStr("Up") } })
                jr.ret(jr.call(jr.get(l_pushed), "equalsIgnoreCase_1", [jr.call(this, "s_1", [jr.JInt(1)])]))
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "movingAround_3", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])]))
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::IsMoving")], fn() {
                jr.ret(case jr.truth(case jr.truth(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "moving_1", [l_layer])) { True -> jr.JBool(True) False -> jr.ne(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "getUnscaled_0", []), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ne(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", []), jr.JInt(0)) })
            Nil
        }),
        #(False, [jr.JStr("Distance")], fn() {
                jr.set(l_distance_targets, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get(l_distance_targets)])
                jr.set(l_limit, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                jr.for_each_simple(jr.get(l_distance_targets), fn(l_other_layer) { {
                    case jr.truth(case jr.truth(case jr.truth(jr.ne(l_layer, l_other_layer)) { True -> jr.not(jr.call(l_other_layer, "isDestroyed_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(jr.call_static("Math", "hypot_2", [jr.sub(jr.call(jr.get_field(l_other_layer, "gdObject"), "CenterX_0", []), jr.call(l_any_type, "CenterX_0", [])), jr.sub(jr.call(jr.get_field(l_other_layer, "gdObject"), "CenterY_0", []), jr.call(l_any_type, "CenterY_0", []))]), jr.get(l_limit)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                jr.ret(jr.JBool(False))
            Nil
        }),
        #(False, [jr.JStr("ZOrder")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Plan")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.sub(jr.get_field(l_any_type, "zOrder"), jr.get_field(l_any_type, "placementDepthBase")), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("TileMap::TilemapJsonFile")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_field(l_layer, "tiledScene"), "file"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])]))
            Nil
        }),
        #(False, [jr.JStr("TileMap::DisplayMode")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_field(l_layer, "tiledScene"), "mode"), "equals_1", [jr.call(this, "s_1", [jr.JInt(1)])]))
            Nil
        }),
        #(False, [jr.JStr("TileMap::LayerIndex")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(jr.get_field(l_layer, "tiledScene"), "index"), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("Sprite")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(jr.call(l_layer, "getIndexedAnimationInterface_0", []), "getFrame_0", []), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"), "movingAround_3", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])]))
            Nil
        }),
        #(False, [jr.JStr("PathfindingBehavior::Speed")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"), "speed_1", [l_layer]), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("BehaviorActivated")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enabled_2", [l_layer, jr.call(this, "p_1", [jr.JInt(1)])]))
            Nil
        }),
        #(False, [jr.JStr("CharacterMovement::IsMoving")], fn() {
                jr.ret(case jr.truth(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "moving_1", [l_layer])) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enabled_2", [l_layer, jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.gt(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "navigation"), "distanceSquared_1", [l_layer]), jr.JInt(9)) False -> jr.JBool(False) } })
            Nil
        }),
        #(False, [jr.JStr("NavMeshPathfinding::DestinationReached")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "navigation"), "reached_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("NavMeshPathfinding::PathFound")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "navigation"), "found_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("Physics2::IsSleeping")], fn() {
                jr.ret(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "sleeping_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("Physics2::JointFirstObject")], fn() {
                jr.ret(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "firstJointBody_2", [l_layer, jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))]))
            Nil
        }),
        #(False, [jr.JStr("PathfindingBehavior::PathFound")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"), "found_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("ScalableCapability::ScalableBehavior::X")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(l_any_type, "scaleX"), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("ScalableCapability::ScalableBehavior::Y")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(l_any_type, "scaleY"), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("ResizableCapability::ResizableBehavior::Width")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(l_any_type, "width"), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("ResizableCapability::ResizableBehavior::Height")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(l_any_type, "height"), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("ScaleWidth")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(l_any_type, "scaleX"), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("BBText::IsWrappingWidth")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(jr.call(l_layer, "textStyle_0", []), "wrap"), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("Video::ToggleRequested")], fn() {
                {
                    case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "overPointer_3", [l_layer, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])]))) {
                        True -> {
                        jr.ret(jr.call(jr.get_field(l_any_type, "video"), "toggleRequested_1", [jr.JBool(False)]))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "held_1", [jr.JStr("Space")])) {
                        True -> {
                        jr.ret(jr.call(jr.get_field(l_any_type, "video"), "toggleRequested_1", [jr.JBool(True)]))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pointerReleased_1", [jr.JStr("Left")]))) {
                        True -> {
                        jr.ret(jr.call(jr.get_field(l_any_type, "video"), "toggleRequested_1", [jr.JBool(False)]))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_video_controls = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), l_video_controls])
                    jr.for_each_simple(l_video_controls, fn(l_button) { {
                        case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "clicked_1", [l_button])) {
                            True -> {
                            jr.ret(jr.call(jr.get_field(l_any_type, "video"), "toggleRequested_1", [jr.JBool(True)]))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_video_controls])
                    jr.for_each_simple(l_video_controls, fn(l_control) { {
                        case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "clicked_1", [l_control])) {
                            True -> {
                            jr.ret(jr.call(jr.get_field(l_any_type, "video"), "toggleRequested_1", [jr.JBool(False)]))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    jr.ret(jr.call(jr.get_field(l_any_type, "video"), "toggleRequested_1", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "clicked_1", [l_layer])]))
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("Video::WasPlaying")], fn() {
                jr.ret(jr.call(jr.get_field(l_any_type, "video"), "wasPlaying_0", []))
            Nil
        }),
        #(False, [jr.JStr("Video::WasPaused")], fn() {
                jr.ret(jr.not(jr.call(jr.get_field(l_any_type, "video"), "wasPlaying_0", [])))
            Nil
        }),
        #(False, [jr.JStr("Video::Play")], fn() {
                jr.ret(jr.call(jr.get_field(l_any_type, "video"), "playing_0", []))
            Nil
        }),
        #(False, [jr.JStr("Video::Pause")], fn() {
                jr.ret(jr.not(jr.call(jr.get_field(l_any_type, "video"), "playing_0", [])))
            Nil
        }),
        #(False, [jr.JStr("Video::Mute")], fn() {
                jr.ret(jr.call(jr.get_field(l_any_type, "video"), "muted_0", []))
            Nil
        }),
        #(False, [jr.JStr("Video::Loop")], fn() {
                jr.ret(jr.call(jr.get_field(l_any_type, "video"), "looping_0", []))
            Nil
        }),
        #(False, [jr.JStr("Video::Volume")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(jr.get_field(l_any_type, "video"), "volume_0", []), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("Video::CurrentTime")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(jr.get_field(l_any_type, "video"), "time_0", []), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("Opacity")], fn() {
            Nil
        }),
        #(False, [jr.JStr("CompareOpacity")], fn() {
            Nil
        }),
        #(False, [jr.JStr("TextObject::Opacity")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(l_any_type, "opacity"), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("PosX")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(l_any_type, "X_0", []), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("PosY")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(l_any_type, "Y_0", []), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("ObjectVariableChildCount")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "count_2", [l_any_type, jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(this, "p_1", [jr.JInt(1)])])]), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("BooleanObjectVariable")], fn() {
                jr.set(l_boolean_path, case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(1)]), "contains_1", [jr.JStr("[")])) { True -> jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(this, "p_1", [jr.JInt(1)])]) False -> jr.call(this, "p_1", [jr.JInt(1)]) })
                jr.ret(jr.eq(case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_any_type, jr.get(l_boolean_path)])) { True -> jr.call(jr.JBool(True), "equals_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_any_type, jr.get(l_boolean_path)])]) False -> jr.JBool(False) }, jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])])))
            Nil
        }),
        #(False, [jr.JStr("ObjectVariableAsBoolean")], fn() {
                jr.ret(jr.eq(jr.call(jr.JBool(True), "equals_1", [jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_any_type, jr.call(this, "p_1", [jr.JInt(1)])])]), jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])])))
            Nil
        }),
        #(False, [jr.JStr("TextInput::TextInputObject::Focused")], fn() {
                jr.ret(jr.call(jr.call(jr.call(l_layer, "getDimensionalBehavior_0", []), "getAnimationBehavior_0", []), "hasFocus_0", []))
            Nil
        }),
        #(False, [jr.JStr("CompareObjectText")], fn() {
            Nil
        }),
        #(False, [jr.JStr("TextInput::TextInputObject::Text")], fn() {
                jr.ret(jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.call(l_layer, "Text_0", []), "compareTo_1", [jr.call(this, "s_1", [jr.JInt(2)])]), jr.call(this, "p_1", [jr.JInt(1)]), jr.JInt(0)]))
            Nil
        }),
        #(False, [jr.JStr("TextContainerCapability::TextContainerBehavior::Value")], fn() {
                jr.ret(jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.call(l_layer, "Text_0", []), "compareTo_1", [jr.call(this, "s_1", [jr.JInt(3)])]), jr.call(this, "p_1", [jr.JInt(2)]), jr.JInt(0)]))
            Nil
        }),
        #(False, [jr.JStr("VarObjet")], fn() {
                case jr.truth(case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(3)]), "contains_1", [jr.JStr(".Variable(")])) { True -> jr.JBool(True) False -> jr.instance_of(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_any_type, jr.call(this, "p_1", [jr.JInt(1)])]), "String") }) {
                    True -> {
                    jr.ret(jr.call(this, "matches_2", [jr.call_inherited(this, "GDInstruction", "numericVariable_2", [l_any_type, jr.call(this, "p_1", [jr.JInt(1)])]), jr.JInt(2)]))
                    Nil
                }
                    False -> Nil
                }
            Nil
        }),
        #(False, [jr.JStr("NumberObjectVariable")], fn() {
                jr.set(l_object_number, jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_any_type, jr.call(this, "p_1", [jr.JInt(1)])]))
                jr.ret(jr.call(this, "matches_2", [case jr.truth(jr.instance_of(jr.get(l_object_number), "Number")) { True -> jr.call(jr.get(l_object_number), "doubleValue_0", []) False -> jr.JInt(0) }, jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("StringObjectVariable")], fn() {
                jr.set(l_value, case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_any_type, jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_any_type, jr.call(this, "p_1", [jr.JInt(1)])]), "toString_0", []) False -> jr.JStr("") })
                jr.ret(jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get(l_value), "compareTo_1", [jr.call(this, "s_1", [jr.JInt(3)])]), jr.call(this, "p_1", [jr.JInt(2)]), jr.JInt(0)]))
            Nil
        }),
        #(False, [jr.JStr("IsEffectEnabled")], fn() {
                jr.set(l_effect, jr.call(this, "s_1", [jr.JInt(1)]))
                jr.ret(case jr.truth(jr.call(l_any_type, "hasEffect_1", [jr.get(l_effect)])) { True -> jr.not(jr.call(jr.JStr("false"), "equals_1", [jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "effects_1", [l_layer]), "get_1", [jr.get(l_effect)])])) False -> jr.JBool(False) })
            Nil
        }),
        #(False, [jr.JStr("Checkbox::Checkbox::IsChecked")], fn() {
                jr.ret(jr.call(jr.call(l_layer, "control_0", []), "checked_0", []))
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged")], fn() {
                jr.ret(case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enabled_2", [l_layer, jr.JStr("PanelSpriteSlider")])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressing_1", [l_layer]) False -> jr.JBool(False) })
            Nil
        }),
        #(False, [jr.JStr("LevelSelector::LevelSelector::IsAnyLevelChosen")], fn() {
                jr.ret(jr.gt(jr.get_field(jr.get_field(l_layer, "selector"), "chosen"), jr.JInt(0)))
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::XVelocity")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "velocity_2", [l_layer, jr.JBool(True)]), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::YVelocity")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "velocity_2", [l_layer, jr.JBool(False)]), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("Visible")], fn() {
                jr.ret(jr.call(l_layer, "isVisible_0", []))
            Nil
        }),
        #(False, [jr.JStr("Invisible")], fn() {
                jr.ret(jr.not(jr.call(l_layer, "isVisible_0", [])))
            Nil
        }),
        #(False, [jr.JStr("Arret")], fn() {
                jr.ret(case jr.truth(case jr.truth(jr.eq(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "getUnscaled_0", []), jr.JInt(0))) { True -> jr.eq(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", []), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.eq(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityZBasicDecimalP_0", []), "getUnscaled_0", []), jr.JInt(0)) False -> jr.JBool(False) })
            Nil
        }),
        #(False, [jr.JStr("Animation")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.get_field(l_any_type, "animation"), jr.JInt(1)]))
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::CanJump")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "canJump_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::IsJumping")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "jumping_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("Turret::Turret::IsMoving")], fn() {
                jr.ret(jr.call(jr.call(jr.get_field(l_layer, "gdObject"), "turret_1", [jr.call(this, "p_1", [jr.JInt(1)])]), "moving_0", []))
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::IsMoving")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "moving_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "movingEvenALittle_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::IsFalling")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "falling_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::IsOnLadder")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "onLadder_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::IsOnFloor")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "grounded_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteButton::PanelSpriteButton::IsClicked")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ButtonStates::ButtonFSM::IsClicked")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "clicked_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("ObjectTimerPaused")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "objectTimerPaused_2", [l_layer, jr.call(this, "s_1", [jr.JInt(1)])]))
            Nil
        }),
        #(False, [jr.JStr("ObjectTimer")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "objectTimerReached_3", [l_layer, jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])]))
            Nil
        }),
        #(False, [jr.JStr("ButtonStates::ButtonFSM::IsHovered")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hovered_3", [l_layer, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])]))
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteButton::PanelSpriteButton::IsPressed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ButtonStates::ButtonFSM::IsPressed")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressing_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("FlippableCapability::FlippableBehavior::FlippedX")], fn() {
                jr.ret(jr.lt(jr.get_field(l_any_type, "scaleX"), jr.JFloat(0.0)))
            Nil
        }),
        #(False, [jr.JStr("FlippableCapability::FlippableBehavior::FlippedY")], fn() {
                jr.ret(jr.lt(jr.get_field(l_any_type, "scaleY"), jr.JFloat(0.0)))
            Nil
        }),
        #(False, [jr.JStr("HasNoForces")], fn() {
                jr.ret(case jr.truth(case jr.truth(jr.eq(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "speed_1", [l_layer]), jr.JDouble(0.0))) { True -> jr.eq(jr.call(l_layer, "isMovingX_0", []), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.eq(jr.call(l_layer, "isMovingY_0", []), jr.JInt(0)) False -> jr.JBool(False) })
            Nil
        }),
        #(False, [jr.JStr("DraggableBehavior::Dragged")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "dragging_2", [l_layer, jr.call(this, "p_1", [jr.JInt(1)])]))
            Nil
        }),
        #(False, [jr.JStr("CancellableDraggable::CancellableDraggable::DraggingIsCancelled")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "dragCancelled_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("DraggableBehavior::Dropped")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "dropped_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("Physics2::IsStatic")], fn() {
                jr.ret(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "stationary_1", [l_layer]))
            Nil
        }),
        #(False, [jr.JStr("Physics2::LinearVelocityLength")], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call_static("Math", "hypot_2", [jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "velocity_2", [l_layer, jr.JBool(True)]), jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "velocity_2", [l_layer, jr.JBool(False)])]), jr.JInt(2)]))
            Nil
        }),
        #(False, [jr.JStr("Physics2::CollisionStarted")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::Collision")], fn() {
                jr.set(l_colliders, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_colliders)])
                jr.ret(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "touching_3", [l_layer, jr.get(l_colliders), jr.call(jr.JStr("Physics2::CollisionStarted"), "equals_1", [jr.get_field(this, "type")])]))
            Nil
        }),
        #(False, [jr.JStr("CollisionPoint")], fn() {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "contains_3", [l_layer, jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.call(this, "n_1", [jr.JInt(1)]), jr.mul(jr.get_field(this, "originX"), jr.call_static("Math", "abs_1", [jr.get_field(l_any_type, "scaleX")])))])), jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.call(this, "n_1", [jr.JInt(2)]), jr.mul(jr.get_field(this, "originY"), jr.call_static("Math", "abs_1", [jr.get_field(l_any_type, "scaleY")])))]))]))
            Nil
        }),
        #(False, [jr.JStr("SpineObject::SpineObject::Animation")], fn() {
                jr.ret(jr.call_static("GDInstructionOperands", "compare_3", [jr.get_field(l_any_type, "animationMixingDuration"), jr.call(this, "p_1", [jr.JInt(1)]), jr.to_f(jr.call(this, "n_1", [jr.JInt(2)]))]))
            Nil
        }),
        #(False, [jr.JStr("AnimatableCapability::AnimatableBehavior::Name")], fn() {
                jr.ret(jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.call(l_any_type, "getAnimationFromIndex_1", [jr.get_field(l_any_type, "animation")]), "compareTo_1", [jr.call(this, "s_1", [jr.JInt(3)])]), jr.call(this, "p_1", [jr.JInt(2)]), jr.JInt(0)]))
            Nil
        }),
        #(False, [jr.JStr("AnimationName")], fn() {
                jr.ret(jr.call(jr.call(this, "s_1", [jr.JInt(1)]), "equals_1", [jr.call(l_any_type, "getAnimationFromIndex_1", [jr.get_field(l_any_type, "animation")])]))
            Nil
        }),
        #(False, [jr.JStr("SourisSurObjet")], fn() {
            Nil
        }),
        #(False, [jr.JStr("IsCursorOnObject")], fn() {
                jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hovered_3", [l_layer, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "MouseY_0", [])]))
            Nil
        }),
        #(False, [jr.JStr("AnimatableCapability::AnimatableBehavior::HasAnimationEnded")], fn() {
                jr.ret(case jr.truth(jr.call(l_layer, "singleFrameEnded_0", [])) { True -> jr.JBool(True) False -> jr.call(l_layer, "hasAnimationEnded_0", []) })
            Nil
        }),
        #(False, [jr.JStr("AnimationEnded")], fn() {
            Nil
        }),
        #(False, [jr.JStr("AnimationEnded2")], fn() {
                jr.ret(jr.call(l_layer, "hasAnimationEnded_0", []))
            Nil
        }),
        #(False, [jr.JStr("AngleOfDisplacement")], fn() {
            Nil
        }),
        #(False, [jr.JStr("IsTotalForceAngleAround")], fn() {
                jr.set(l_vx, jr.as_d(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "getUnscaled_0", [])))
                jr.set(l_vy, jr.as_d(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", [])))
                jr.set(l_angle, jr.as_d(case jr.truth(jr.gt(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "speed_1", [l_layer]), jr.JDouble(0.0))) { True -> jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "angle_1", [l_layer]) False -> jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get(l_vy), jr.get(l_vx)])]) }))
                case jr.truth(jr.call(jr.JStr("AngleOfDisplacement"), "equals_1", [jr.get_field(this, "type")])) {
                    True -> {
                    jr.ret(jr.lt(jr.call_static("Math", "abs_1", [jr.sub(jr.call(this, "n_1", [jr.JInt(1)]), case jr.truth(jr.lt(jr.get(l_angle), jr.JDouble(0.0))) { True -> jr.add(jr.get(l_angle), jr.JDouble(360.0)) False -> jr.get(l_angle) })]), jr.div(jr.call(this, "n_1", [jr.JInt(2)]), jr.JDouble(2.0))))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.call_static("GDInstruction", "around_3", [jr.get(l_angle), jr.call(this, "n_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])]))
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.call(this, "matches_2", [jr.call_static("GDInstructionOperands", "property_2", [l_any_type, jr.get_field(this, "type")]), jr.JInt(1)]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m220__around(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle, l_target, l_tolerance] = jargs
    let l_angle = jr.as_d(l_angle)
    let l_target = jr.as_d(l_target)
    let l_tolerance = jr.as_d(l_tolerance)
    jr.le(jr.call_static("Math", "abs_1", [jr.call_static("Math", "IEEEremainder_2", [jr.sub(l_angle, l_target), jr.JInt(360)])]), l_tolerance)
}

fn c1_m221__centerposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position, l_size, l_op] = jargs
    let l_position = jr.as_i(l_position)
    let l_size = jr.as_i(l_size)
    let l_op = jr.as_i(l_op)
    jr.method(fn() {
            let l_center = jr.as_d(jr.add(jr.to_d(l_position), jr.mul(jr.to_d(l_size), jr.JDouble(0.5))))
            let l_value = jr.as_d(jr.call(this, "n_1", [jr.add(l_op, jr.JInt(1))]))
            {
        jr.switch(jr.call(this, "p_1", [l_op]), [
        #(False, [jr.JStr("+")], fn() {
                jr.ret(jr.as_i(jr.add(l_position, jr.to_i(l_value))))
            Nil
        }),
        #(False, [jr.JStr("-")], fn() {
                jr.ret(jr.as_i(jr.sub(l_position, jr.to_i(l_value))))
            Nil
        }),
        #(False, [jr.JStr("*")], fn() {
                jr.ret(jr.as_i(jr.to_i(jr.sub(jr.mul(l_center, l_value), jr.mul(jr.to_d(l_size), jr.JDouble(0.5))))))
            Nil
        }),
        #(False, [jr.JStr("/")], fn() {
                jr.ret(jr.as_i(case jr.truth(jr.eq(l_value, jr.JDouble(0.0))) { True -> l_position False -> jr.to_i(jr.sub(jr.div(l_center, l_value), jr.mul(jr.to_d(l_size), jr.JDouble(0.5)))) }))
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.as_i(jr.to_i(jr.sub(l_value, jr.mul(jr.to_d(l_size), jr.JDouble(0.5))))))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m222__reflect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_factory] = jargs
    jr.method(fn() {
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(5)]), jr.get_inherited(this, "GDInstruction", "selection")])
            case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_surface = jr.as_i(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)]), "getYP_0", []))
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get_inherited(this, "GDInstruction", "selection")])
            {
            jr.set_inherited(this, "GDInstruction", "selected", jr.JInt(0))
            jr.for_loop("", fn() { jr.lt(jr.get_inherited(this, "GDInstruction", "selected"), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get_inherited(this, "GDInstruction", "selected") }, fn(jv) { jr.set_inherited(this, "GDInstruction", "selected", jv) }, 1, True) Nil }, fn() {
            let l_source = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get_inherited(this, "GDInstruction", "selected")])
            case jr.truth(jr.call(l_source, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "reflections"), "containsKey_1", [l_source]))) {
                True -> {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "reflections"), "put_2", [l_source, jr.new("HashMap", [])])
                Nil
            }
                False -> Nil
            }
            let l_copies = jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "reflections"), "get_1", [l_source])
            let l_target = jr.call(this, "p_1", [jr.JInt(1)])
            let l_x = jr.as_i(jr.call(l_source, "getXP_0", []))
            let l_y = jr.as_i(jr.add(jr.sub(jr.sub(jr.mul(jr.JInt(2), l_surface), jr.call(l_source, "getYP_0", [])), jr.get_field(jr.get_field(l_source, "gdObject"), "height")), jr.to_i(jr.call(this, "n_1", [jr.JInt(3)]))))
            case jr.truth(case jr.truth(jr.not(jr.call(l_copies, "containsKey_1", [l_target]))) { True -> jr.JBool(True) False -> jr.call(jr.call(l_copies, "get_1", [l_target]), "isDestroyed_0", []) }) {
                True -> {
                jr.call(l_copies, "put_2", [l_target, jr.call(l_factory, "create_4", [jr.get_inherited(this, "GDInstruction", "state"), l_x, l_y, jr.call(this, "s_1", [jr.JInt(7)])])])
                Nil
            }
                False -> Nil
            }
            let l_mirror = jr.call(l_copies, "get_1", [l_target])
            case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(8)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equals_1", [jr.call(this, "p_1", [jr.JInt(8)])]) }) {
                True -> {
                jr.call(l_mirror, "setDestroyed_1", [jr.JBool(True)])
                jr.call(l_copies, "remove_1", [l_target])
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.call(l_mirror, "setVisible_1", [case jr.truth(jr.call(l_source, "isVisible_0", [])) { True -> jr.ge(l_y, jr.add(jr.call(l_source, "getYP_0", []), jr.call(this, "n_1", [jr.JInt(9)]))) False -> jr.JBool(False) }])
            jr.call(l_mirror, "reflect_4", [l_source, l_x, l_y, jr.to_i(jr.call(this, "n_1", [jr.JInt(4)]))])
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m223__bounce(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_obstacles = jr.new("ArrayList", [])
        jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_obstacles])
        jr.for_each("", l_obstacles, fn(l_obstacle) { {
            case jr.truth(case jr.truth(jr.eq(l_obstacle, l_layer)) { True -> jr.JBool(True) False -> jr.call(l_obstacle, "isDestroyed_0", []) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(l_obstacle, "field"), jr.get_static("GDMarchingField", "EMPTY"))) {
                True -> {
                let l_shift = jr.new_array("D", 1, [jr.JInt(2)])
                case jr.truth(jr.not(jr.call_static("GDInstruction", "fieldContact_3", [jr.get_field(l_obstacle, "field"), l_layer, l_shift]))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_horizontal = jr.ne(jr.aget(l_shift, jr.JInt(0)), jr.JDouble(0.0))
                let l_sign = jr.as_i(case jr.truth(jr.lt(case jr.truth(l_horizontal) { True -> jr.aget(l_shift, jr.JInt(0)) False -> jr.aget(l_shift, jr.JInt(1)) }, jr.JDouble(0.0))) { True -> jr.JInt(-1) False -> jr.JInt(1) })
                case jr.truth(l_horizontal) {
                    True -> {
                    let l_value = jr.as_j(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "getUnscaled_0", []))
                    jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "setint_1", [jr.mul(l_sign, jr.to_i(jr.call_static("Math", "abs_1", [l_value])))])
                    Nil
                }
                    False -> {
                    let l_value = jr.as_j(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", []))
                    jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "setint_1", [jr.mul(l_sign, jr.to_i(jr.call_static("Math", "abs_1", [l_value])))])
                    Nil
                }
                }
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "reflect_3", [l_layer, l_horizontal, l_sign])
                jr.call(l_layer, "setPosition_3", [jr.add(jr.call(l_layer, "getXP_0", []), jr.to_i(jr.aget(l_shift, jr.JInt(0)))), jr.add(jr.call(l_layer, "getYP_0", []), jr.to_i(jr.aget(l_shift, jr.JInt(1)))), jr.call(l_layer, "getZP_0", [])])
                jr.set_field(jr.get_field(l_layer, "gdObject"), "forceAngle", jr.as_i(jr.call(l_layer, "linearVelocityAngle_0", [])))
                jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.get_field(jr.get_field(l_obstacle, "gdObject"), "orbitSurface")) { True -> jr.eq(jr.to_i(jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "speed_1", [l_layer]), jr.JDouble(0.0)) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Bounce::Bounce::BounceOff")]) False -> jr.JBool(False) }) {
                True -> {
                let l_contact = jr.new_array("D", 1, [jr.JInt(3)])
                case jr.truth(jr.not(jr.call_static("GDInstruction", "orbitContact_3", [jr.get_field(l_obstacle, "gdObject"), jr.get_field(l_layer, "gdObject"), l_contact]))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "reflectNormal_3", [l_layer, jr.aget(l_contact, jr.JInt(0)), jr.aget(l_contact, jr.JInt(1))])
                jr.call(l_layer, "setPosition_3", [jr.add(jr.call(l_layer, "getXP_0", []), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.aget(l_contact, jr.JInt(0)), jr.aget(l_contact, jr.JInt(2)))]))), jr.add(jr.call(l_layer, "getYP_0", []), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.aget(l_contact, jr.JInt(1)), jr.aget(l_contact, jr.JInt(2)))]))), jr.call(l_layer, "getZP_0", [])])
                jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            let l_dx = jr.as_i(jr.sub(jr.call_static("Math", "min_2", [jr.call(l_layer, "getX2_0", []), jr.call(l_obstacle, "getX2_0", [])]), jr.call_static("Math", "max_2", [jr.call(l_layer, "getXP_0", []), jr.call(l_obstacle, "getXP_0", [])])))
            let l_dy = jr.as_i(jr.sub(jr.call_static("Math", "min_2", [jr.call(l_layer, "getY2_0", []), jr.call(l_obstacle, "getY2_0", [])]), jr.call_static("Math", "max_2", [jr.call(l_layer, "getYP_0", []), jr.call(l_obstacle, "getYP_0", [])])))
            case jr.truth(case jr.truth(jr.lt(l_dx, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_dy, jr.JInt(0)) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_horizontal = case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Horizontally")])) { True -> jr.JBool(True) False -> case jr.truth(jr.not(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Vertically")]))) { True -> jr.lt(l_dx, l_dy) False -> jr.JBool(False) } }
            let l_x = jr.as_i(jr.call(l_layer, "getXP_0", []))
            let l_y = jr.as_i(jr.call(l_layer, "getYP_0", []))
            case jr.truth(l_horizontal) {
                True -> {
                let l_sign = jr.as_i(case jr.truth(jr.lt(jr.add(l_x, jr.call(l_layer, "getX2_0", [])), jr.add(jr.call(l_obstacle, "getXP_0", []), jr.call(l_obstacle, "getX2_0", [])))) { True -> jr.JInt(-1) False -> jr.JInt(1) })
                let l_value = jr.as_j(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "getUnscaled_0", []))
                jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "setint_1", [jr.mul(l_sign, jr.to_i(jr.call_static("Math", "abs_1", [l_value])))])
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "reflect_3", [l_layer, jr.JBool(True), l_sign])
                jr.call(l_layer, "setPosition_3", [jr.add(l_x, jr.mul(l_sign, jr.add(l_dx, jr.JInt(1)))), l_y, jr.call(l_layer, "getZP_0", [])])
                Nil
            }
                False -> {
                let l_sign = jr.as_i(case jr.truth(jr.lt(jr.add(l_y, jr.call(l_layer, "getY2_0", [])), jr.add(jr.call(l_obstacle, "getYP_0", []), jr.call(l_obstacle, "getY2_0", [])))) { True -> jr.JInt(-1) False -> jr.JInt(1) })
                let l_value = jr.as_j(jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", []))
                jr.call(jr.call(jr.call(l_layer, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "setint_1", [jr.mul(l_sign, jr.to_i(jr.call_static("Math", "abs_1", [l_value])))])
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "reflect_3", [l_layer, jr.JBool(False), l_sign])
                jr.call(l_layer, "setPosition_3", [l_x, jr.add(l_y, jr.mul(l_sign, jr.add(l_dy, jr.JInt(1)))), jr.call(l_layer, "getZP_0", [])])
                Nil
            }
            }
            jr.set_field(jr.get_field(l_layer, "gdObject"), "forceAngle", jr.as_i(jr.call(l_layer, "linearVelocityAngle_0", [])))
            jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
            jr.brk("")
            Nil
        } })
    jr.JNull
}

fn c1_m224__speedvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current, l_operator] = jargs
    let l_current = jr.as_d(l_current)
    let l_operator = jr.as_i(l_operator)
    jr.method(fn() {
            let l_operand = jr.as_d(jr.call(this, "n_1", [jr.add(l_operator, jr.JInt(1))]))
            {
        jr.switch(jr.call(this, "p_1", [l_operator]), [
        #(False, [jr.JStr("+")], fn() {
                jr.ret(jr.as_d(jr.add(l_current, l_operand)))
            Nil
        }),
        #(False, [jr.JStr("-")], fn() {
                jr.ret(jr.as_d(jr.sub(l_current, l_operand)))
            Nil
        }),
        #(False, [jr.JStr("*")], fn() {
                jr.ret(jr.as_d(jr.mul(l_current, l_operand)))
            Nil
        }),
        #(False, [jr.JStr("/")], fn() {
                jr.ret(jr.as_d(case jr.truth(jr.eq(l_operand, jr.JDouble(0.0))) { True -> l_current False -> jr.div(l_current, l_operand) }))
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.as_d(l_operand))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m226__spawn(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_picked, l_target] = jargs
    let l_index = jr.as_i(l_index)
        jr.aset(jr.get_field(this, "spawnTarget"), jr.JInt(0), l_target)
    jr.call(this, "execute_2", [l_index, l_picked])
}

fn c1_m227__movestackrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destination, l_height, l_source, l_lower, l_upper] = jargs
    let l_height = jr.as_i(l_height)
    let l_lower = jr.as_i(l_lower)
    let l_upper = jr.as_i(l_upper)
    jr.method(fn() {
            let l_first = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), l_lower]))
            let l_last = jr.as_i(jr.call_static("Math", "min_2", [l_upper, jr.sub(jr.call(l_source, "size_0", []), jr.JInt(1))]))
            case jr.truth(jr.gt(l_first, l_last)) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_position = jr.as_i(case jr.truth(jr.lt(l_height, jr.JInt(0))) { True -> jr.call_static("Math", "max_2", [jr.JInt(0), jr.add(jr.call(l_destination, "size_0", []), l_height)]) False -> jr.call_static("Math", "min_2", [l_height, jr.call(l_destination, "size_0", [])]) })
            let l_moved = jr.new("ArrayList", [jr.call(l_source, "subList_2", [l_first, jr.add(l_last, jr.JInt(1))])])
            jr.call(jr.call(l_source, "subList_2", [l_first, jr.add(l_last, jr.JInt(1))]), "clear_0", [])
            jr.call(l_destination, "addAll_2", [jr.call_static("Math", "min_2", [l_position, jr.call(l_destination, "size_0", [])]), l_moved])
        jr.JNull
    })
}

fn c1_m228__change(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.ne(jr.get_field(l_layer, "strokeSurface"), jr.get_static("GDStrokeSurface", "EMPTY"))) { True -> jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("PrimitiveDrawing::")]) False -> jr.JBool(False) }) {
            True -> {
            let l_surface = jr.get_field(l_layer, "strokeSurface")
            {
                    let l_center_x = jr.cell(jr.JDouble(0.0))
                    let l_center_y = jr.cell(jr.JDouble(0.0))
            jr.switch(jr.get_field(this, "type"), [
            #(False, [jr.JStr("PrimitiveDrawing::Drawer::ClearShapes")], fn() {
                    jr.call(l_surface, "clear_0", [])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("PrimitiveDrawing::OutlineColor")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PrimitiveDrawing::FillColor")], fn() {
                    jr.call(l_surface, "setColor_1", [jr.call_static("GDRichText", "rgb_1", [jr.call(this, "s_1", [jr.JInt(1)])])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("PrimitiveDrawing::LineV2")], fn() {
                    {
                        let l_x = jr.cell(jr.as_d(jr.call(this, "n_1", [jr.JInt(3)])))
                        let l_y = jr.cell(jr.as_d(jr.call(this, "n_1", [jr.JInt(4)])))
                        let l_start = case jr.truth(jr.eq(jr.call(l_surface, "width_0", []), jr.JInt(0))) { True -> jr.gt(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pressNumber_0", []), jr.JLong(0)) False -> jr.JBool(False) }
                        let l_prior_x = jr.as_d(case jr.truth(l_start) { True -> jr.get(l_x) False -> jr.call(this, "n_1", [jr.JInt(1)]) })
                        let l_prior_y = jr.as_d(case jr.truth(l_start) { True -> jr.get(l_y) False -> jr.call(this, "n_1", [jr.JInt(2)]) })
                        jr.call(l_surface, "stroke_5", [jr.sub(l_prior_x, jr.call(l_layer, "getXP_0", [])), jr.sub(l_prior_y, jr.call(l_layer, "getYP_0", [])), jr.sub(jr.get(l_x), jr.call(l_layer, "getXP_0", [])), jr.sub(jr.get(l_y), jr.call(l_layer, "getYP_0", [])), jr.call(this, "n_1", [jr.JInt(5)])])
                        jr.ret(jr.JNull)
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("PrimitiveDrawing::Circle")], fn() {
                    jr.set(l_center_x, jr.as_d(jr.sub(jr.call(this, "n_1", [jr.JInt(1)]), jr.call(l_layer, "getXP_0", []))))
                    jr.set(l_center_y, jr.as_d(jr.sub(jr.call(this, "n_1", [jr.JInt(2)]), jr.call(l_layer, "getYP_0", []))))
                    jr.call(l_surface, "stroke_5", [jr.get(l_center_x), jr.get(l_center_y), jr.get(l_center_x), jr.get(l_center_y), jr.mul(jr.JDouble(2.0), jr.call(this, "n_1", [jr.JInt(3)]))])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(True, [], fn() {
                    jr.brk("")
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "fieldCellWidth"), jr.JInt(0))) { True -> jr.eq(jr.get_field(l_layer, "field"), jr.get_static("GDMarchingField", "EMPTY")) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_layer, "initField_4", [jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", []), jr.get_field(this, "fieldCellWidth"), jr.get_field(this, "fieldCellHeight")])
            jr.call(jr.get_field(l_layer, "field"), "setInterpolated_1", [jr.JBool(True)])
            jr.call(jr.get_field(l_layer, "field"), "setFill_4", [jr.JInt(255), jr.JInt(255), jr.JInt(255), jr.JInt(255)])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Flash::Flash")])) {
            True -> {
            let l_kind = jr.call(jr.get_field(this, "type"), "substring_2", [jr.JInt(7), jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")])])
            let l_flash = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "flash_4", [l_layer, jr.call(this, "p_1", [jr.JInt(1)]), l_kind, jr.JDouble(0.1)])
            case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::Stop")])) {
                True -> {
                jr.call(l_flash, "stop_2", [l_layer, jr.get_inherited(this, "GDInstruction", "state")])
                Nil
            }
                False -> case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::SetHalfPeriodTime")])) {
                True -> {
                jr.call(l_flash, "period_1", [jr.call(this, "adjusted_2", [jr.call(l_flash, "period_0", []), jr.JInt(2)])])
                Nil
            }
                False -> case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::Flash")])) {
                True -> {
                let l_opacity = jr.cell(jr.call(l_kind, "equals_1", [jr.JStr("FlashOpacity")]))
                jr.call(l_flash, "start_6", [l_layer, jr.get_inherited(this, "GDInstruction", "state"), jr.call(this, "n_1", [case jr.truth(jr.get(l_opacity)) { True -> jr.JInt(3) False -> jr.JInt(2) }]), case jr.truth(jr.call(l_kind, "equals_1", [jr.JStr("FlashColor")])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "util"), "createTint_1", [jr.call_static("GDInstruction", "tintColor_1", [jr.call(this, "s_1", [jr.JInt(3)])])]) False -> jr.get_field(jr.get_field(l_layer, "gdObject"), "basicColor") }, case jr.truth(jr.get(l_opacity)) { True -> jr.call(this, "n_1", [jr.JInt(4)]) False -> jr.JInt(0) }, case jr.truth(jr.call(l_kind, "equals_1", [jr.JStr("FlashEffect")])) { True -> jr.call(this, "s_1", [jr.JInt(3)]) False -> jr.JStr("") }])
                Nil
            }
                False -> Nil
            }
            }
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            {
                let l_prior_id = jr.cell(jr.JInt(0))
                let l_player_id = jr.cell(jr.JInt(0))
                let l_additions = jr.cell(jr.JNull)
                let l_stack = jr.cell(jr.JNull)
                let l_removals = jr.cell(jr.JNull)
                let l_owner = jr.cell(jr.JNull)
                let l_legacy_flip = jr.cell(jr.JBool(False))
                let l_flip = jr.cell(jr.JBool(False))
                let l_disk_x = jr.cell(jr.JDouble(0.0))
                let l_disk_y = jr.cell(jr.JDouble(0.0))
                let l_absolute = jr.cell(jr.JBool(False))
                let l_shift_x = jr.cell(jr.JInt(0))
                let l_shift_y = jr.cell(jr.JInt(0))
                let l_joint_id = jr.cell(jr.JInt(0))
                let l_output = jr.cell(jr.JNull)
                let l_handle = jr.cell(jr.JInt(0))
                let l_joint = jr.cell(jr.JInt(0))
                let l_physics = jr.cell(jr.JNull)
                let l_velocity_x = jr.cell(jr.JBool(False))
                let l_v = jr.cell(jr.JDouble(0.0))
                let l_radians = jr.cell(jr.JDouble(0.0))
                let l_velocity = jr.cell(jr.JDouble(0.0))
                let l_force_angle_radians = jr.cell(jr.JDouble(0.0))
                let l_magnitude = jr.cell(jr.JDouble(0.0))
                let l_enabled = jr.cell(jr.JBool(False))
                let l_speed_setting = jr.cell(jr.JBool(False))
                let l_motion_setting = jr.cell(jr.JDouble(0.0))
                let l_x = jr.cell(jr.JInt(0))
                let l_y = jr.cell(jr.JInt(0))
                let l_duration = jr.cell(jr.JFloat(0.0))
                let l_animation_operand = jr.cell(jr.JInt(0))
                let l_old_animation = jr.cell(jr.JInt(0))
                let l_change = jr.cell(jr.JInt(0))
                let l_next_animation = jr.cell(jr.JInt(0))
                let l_name_index = jr.cell(jr.JInt(0))
                let l_next_x = jr.cell(jr.JInt(0))
                let l_next_y = jr.cell(jr.JInt(0))
                let l_horizontal = jr.cell(jr.JBool(False))
                let l_current = jr.cell(jr.JInt(0))
                let l_operand = jr.cell(jr.JDouble(0.0))
                let l_result = jr.cell(jr.JInt(0))
                let l_field = jr.cell(jr.JNull)
                let l_number = jr.cell(jr.JDouble(0.0))
                let l_prior_number = jr.cell(jr.JDouble(0.0))
                let l_updated = jr.cell(jr.JDouble(0.0))
                let l_scale_value = jr.cell(jr.JFloat(0.0))
                let l_star_path = jr.cell(jr.JNull)
                let l_stars = jr.cell(jr.JNull)
                let l_operand_z = jr.cell(jr.JDouble(0.0))
                let l_hit_args = jr.cell(jr.JNull)
                let l_health_args = jr.cell(jr.JNull)
                let l_magnets = jr.cell(jr.JNull)
                let l_magnet = jr.cell(jr.JNull)
                let l_magnetic_x = jr.cell(jr.JDouble(0.0))
                let l_magnetic_y = jr.cell(jr.JDouble(0.0))
                let l_separation = jr.cell(jr.JDouble(0.0))
                let l_destinations = jr.cell(jr.JNull)
                let l_target = jr.cell(jr.JNull)
                let l_heading = jr.cell(jr.JDouble(0.0))
                let l_force_x = jr.cell(jr.JDouble(0.0))
                let l_force_y = jr.cell(jr.JDouble(0.0))
                let l_walking = jr.cell(jr.JBool(False))
                let l_navigating = jr.cell(jr.JBool(False))
                let l_from_angle = jr.cell(jr.JDouble(0.0))
                let l_angle_distance = jr.cell(jr.JDouble(0.0))
                let l_turn_limit = jr.cell(jr.JDouble(0.0))
                let l_barriers = jr.cell(jr.JNull)
                let l_aim_x = jr.cell(jr.JDouble(0.0))
                let l_aim_y = jr.cell(jr.JDouble(0.0))
                let l_dx = jr.cell(jr.JDouble(0.0))
                let l_dy = jr.cell(jr.JDouble(0.0))
                let l_setting = jr.cell(jr.JNull)
                let l_input_value = jr.cell(jr.JDouble(0.0))
                let l_tint = jr.cell(jr.JInt(0))
                let l_change_width = jr.cell(jr.JBool(False))
                let l_dimension = jr.cell(jr.JInt(0))
                let l_operator_index = jr.cell(jr.JInt(0))
                let l_value = jr.cell(jr.JDouble(0.0))
                let l_opacity = jr.cell(jr.JDouble(0.0))
                let l_scale = jr.cell(jr.JFloat(0.0))
                let l_delta = jr.cell(jr.JDouble(0.0))
                let l_previous = jr.cell(jr.JShort(0))
                let l_prefix = jr.cell(jr.JNull)
                let l_bases = jr.cell(jr.JNull)
                let l_effect = jr.cell(jr.JNull)
                let l_effects = jr.cell(jr.JNull)
        jr.switch(jr.get_field(this, "type"), [
        #(False, [jr.JStr("PlayingCard::PlayingCard::SetCardId")], fn() {
                jr.call_inherited(this, "GDInstruction", "setCardId_3", [l_layer, jr.call(this, "p_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("GamepadTester::GamepadTester::SetPlayerId")], fn() {
                jr.set(l_prior_id, jr.as_i(case jr.truth(jr.eq(jr.alen(jr.get_field(l_layer, "gamepadTester")), jr.JInt(0))) { True -> jr.JInt(1) False -> jr.get_field(jr.aget(jr.get_field(l_layer, "gamepadTester"), jr.JInt(0)), "player") }))
                jr.set(l_player_id, jr.as_i(jr.to_i(jr.call(this, "adjusted_2", [jr.get(l_prior_id), jr.JInt(1)]))))
                jr.set_field(l_layer, "gamepadTester", jr.array_of("L", [jr.new("GDGamepadTester", [jr.get_inherited(this, "GDInstruction", "state"), jr.get(l_player_id), jr.get_field(this, "testerControls"), jr.get_field(this, "testerWidth"), jr.get_field(this, "testerHeight"), jr.get_field(this, "testerSceneWidth"), jr.get_field(this, "testerSceneHeight")])]))
                jr.call(l_layer, "setTextGeometry_2", [jr.get_field(this, "testerWidth"), jr.get_field(this, "testerHeight")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Player::PlayerBehavior::PutBomb")], fn() {
                jr.call(this, "putBomb_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Player::PlayerBehavior::AllowToWalkOnBomb")], fn() {
                jr.call(this, "bombContact_2", [l_layer, jr.JBool(True)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Player::PlayerBehavior::SeparateFromBomb")], fn() {
                jr.call(this, "bombContact_2", [l_layer, jr.JBool(False)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ObjectStack::ObjectStack::MoveInto")], fn() {
                {
                    let l_sources = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(3)]), l_sources])
                    let l_height = jr.as_i(jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])))
                    let l_lower = jr.as_i(jr.to_i(jr.call(this, "n_1", [jr.JInt(5)])))
                    let l_upper = jr.as_i(jr.to_i(jr.call(this, "n_1", [jr.JInt(6)])))
                    jr.for_each_simple(l_sources, fn(l_source) { {
                        jr.call_static("GDInstruction", "moveStackRange_5", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer]), l_height, jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_source]), l_lower, l_upper])
                        Nil
                    } })
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("ObjectStack::ObjectStack::AddOnTop")], fn() {
                jr.set(l_additions, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_additions)])
                case jr.truth(case jr.truth(jr.get_field(this, "newestStackMember")) { True -> jr.gt(jr.call(jr.get(l_additions), "size_0", []), jr.JInt(1)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.call(jr.get(l_additions), "subList_2", [jr.JInt(0), jr.sub(jr.call(jr.get(l_additions), "size_0", []), jr.JInt(1))]), "clear_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_stack, jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer]))
                jr.for_each_simple(jr.get(l_additions), fn(l_addition) { {
                    case jr.truth(jr.not(jr.call(jr.get(l_stack), "contains_1", [l_addition]))) {
                        True -> {
                        jr.call(jr.get(l_stack), "add_1", [l_addition])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ObjectStack::ObjectStack::Remove")], fn() {
                jr.set(l_removals, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_removals)])
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer]), "removeAll_1", [jr.get(l_removals)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ObjectStack::ObjectStack::Clear")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer]), "clear_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ObjectStack::ObjectStack::Shuffle")], fn() {
                {
                    let l_cards = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stack_1", [l_layer])
                    {
                        let l_i = jr.cell(jr.as_i(jr.sub(jr.call(l_cards, "size_0", []), jr.JInt(1))))
                        jr.for_simple(fn() { jr.gt(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
                        let l_other_index = jr.as_i(jr.to_i(jr.mul(jr.call_static("Math", "random_0", []), jr.to_d(jr.add(jr.get(l_i), jr.JInt(1))))))
                        let l_card = jr.call(l_cards, "get_1", [jr.get(l_i)])
                        jr.call(l_cards, "set_2", [jr.get(l_i), jr.call(l_cards, "get_1", [l_other_index])])
                        jr.call(l_cards, "set_2", [l_other_index, l_card])
                        Nil
                    })
                        Nil
                    }
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("ThreeDFlip::ThreeDFlip::Flip")], fn() {
                jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleX", jr.neg(jr.get_field(jr.get_field(l_layer, "gdObject"), "scaleX")))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ThreeDFlip::ThreeDFlip::FlipToSecond")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "flip_2", [l_layer, case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")], fn() {
                jr.set(l_owner, jr.call(jr.get_inherited(this, "GDInstruction", "state"), "spawner_1", [l_layer]))
                jr.set_field(jr.get(l_owner), "capacity", jr.as_i(jr.to_i(jr.call(this, "adjusted_2", [jr.get_field(jr.get(l_owner), "capacity"), jr.JInt(2)]))))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ObjectSpawner::ObjectSpawner::SetSpawnPeriod")], fn() {
                jr.set_field(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "spawner_1", [l_layer]), "period", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(this, "n_1", [jr.JInt(2)])])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ObjectSpawner::ObjectSpawner::SpawnObject")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "spawner_1", [l_layer]), "spawn_3", [jr.get_inherited(this, "GDInstruction", "state"), l_layer, jr.aget(jr.get_field(this, "spawnTarget"), jr.JInt(0))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("FlipX")], fn() {
                jr.set(l_legacy_flip, case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]) })
                jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleX", jr.mul(jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "scaleX")]), case jr.truth(jr.get(l_legacy_flip)) { True -> jr.JInt(-1) False -> jr.JInt(1) }))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("FlippableCapability::FlippableBehavior::FlipX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("FlippableCapability::FlippableBehavior::FlipY")], fn() {
                jr.set(l_flip, case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])]) })
                case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("FlipY")])) {
                    True -> {
                    jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleY", jr.mul(jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "scaleY")]), case jr.truth(jr.get(l_flip)) { True -> jr.JInt(-1) False -> jr.JInt(1) }))
                    Nil
                }
                    False -> {
                    jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleX", jr.mul(jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "scaleX")]), case jr.truth(jr.get(l_flip)) { True -> jr.JInt(-1) False -> jr.JInt(1) }))
                    Nil
                }
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::ClearField")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "clear_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::SetCellWidth")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "setCellSize_2", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(jr.get_field(l_layer, "field"), "cellHeight_0", [])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::SetCellHeight")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "setCellSize_2", [jr.call(jr.get_field(l_layer, "field"), "cellWidth_0", []), jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::SetFillOutside")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "setFillOutside_1", [jr.call(this, "copySetting_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::SetThreshold")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "setThreshold_1", [jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::MergeField")], fn() {
                {
                    let l_fields = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_fields])
                    let l_operation = jr.call(this, "s_1", [jr.JInt(4)])
                    jr.for_each_simple(l_fields, fn(l_field) { let l_field = jr.cell(l_field) {
                        case jr.truth(jr.not(jr.call(jr.get(l_field), "isDestroyed_0", []))) {
                            True -> {
                            jr.call(jr.get_field(l_layer, "field"), "merge_2", [jr.get_field(jr.get(l_field), "field"), l_operation])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::TransformField")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "transform_2", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::FloodFrom")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "flood_6", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(6)]), "isEmpty_0", [])) { True -> jr.JInt(0) False -> jr.call(this, "n_1", [jr.JInt(6)]) }, jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::UpsidedownFloodFrom")])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Territory::Territory::Initialize")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "initializeTerritory_1", [jr.JInt(19)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PathPainter::PathPainter::DrawPathOnField")], fn() {
                {
                    case jr.truth(jr.not(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "fieldPaths"), "containsKey_1", [l_layer]))) {
                        True -> {
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_fields = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_fields])
                    jr.for_each_simple(l_fields, fn(l_field) { let l_field = jr.cell(l_field) {
                        case jr.truth(jr.not(jr.call(jr.get(l_field), "isDestroyed_0", []))) {
                            True -> {
                            jr.call(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "fieldPaths"), "get_1", [l_layer]), "deposit_1", [jr.get_field(jr.get(l_field), "field")])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("PathPainter::PathPainter::Abort")], fn() {
            Nil
        }),
        #(False, [jr.JStr("PathPainter::PathPainter::Reset")], fn() {
                {
                    case jr.truth(jr.not(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "fieldPaths"), "containsKey_1", [l_layer]))) {
                        True -> {
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_path = jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "fieldPaths"), "get_1", [l_layer])
                    let l_cursor_x = jr.as_d(jr.call_inherited(this, "GDInstruction", "number_1", [jr.JStr("CursorX()")]))
                    let l_cursor_y = jr.as_d(jr.call_inherited(this, "GDInstruction", "number_1", [jr.JStr("CursorY()")]))
                    jr.call(l_path, "reset_3", [case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::Reset")])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pointerDown_1", [jr.JStr("Left")]) False -> jr.JBool(False) }, l_cursor_x, l_cursor_y])
                    jr.call(l_path, "display_3", [l_layer, l_cursor_x, l_cursor_y])
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "setSwitch_2", [l_layer, jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "checked_1", [l_layer]))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::ClampField")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "clamp_2", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::SetGridValue")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "setGridValue_3", [jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), jr.call(this, "n_1", [jr.JInt(4)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::AddHill")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "hill_7", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(this, "n_1", [jr.JInt(6)]), jr.call(this, "n_1", [jr.JInt(7)]), jr.call(this, "s_1", [jr.JInt(8)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::AddLine")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "stroke_7", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(this, "n_1", [jr.JInt(6)]), jr.call(this, "n_1", [jr.JInt(7)]), jr.JBool(False)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::AddDisk")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::MaskDisk")], fn() {
                jr.set(l_disk_x, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                jr.set(l_disk_y, jr.as_d(jr.call(this, "n_1", [jr.JInt(3)])))
                jr.call(jr.get_field(l_layer, "field"), "stroke_8", [jr.get(l_disk_x), jr.get(l_disk_y), jr.get(l_disk_x), jr.get(l_disk_y), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("MaskDisk")]), case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("AddDisk")])) { True -> jr.call(jr.JStr("Addition"), "equals_1", [jr.call(this, "s_1", [jr.JInt(6)])]) False -> jr.JBool(False) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::DrawField")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "draw_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes")], fn() {
                jr.call(jr.get_field(l_layer, "field"), "updateHitboxes_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SnapToGrid::SnapObjectToVirtualGrid")], fn() {
                {
                    let l_cell_width = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
                    let l_cell_height = jr.as_d(jr.call(this, "n_1", [jr.JInt(3)]))
                    case jr.truth(case jr.truth(jr.le(l_cell_width, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.le(l_cell_height, jr.JDouble(0.0)) }) {
                        True -> {
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_offset_x = jr.as_d(jr.call(this, "n_1", [jr.JInt(4)]))
                    let l_offset_y = jr.as_d(jr.call(this, "n_1", [jr.JInt(5)]))
                    let l_x = jr.cell(jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.mul(l_cell_width, jr.call_static("Math", "floor_1", [jr.add(jr.div(jr.sub(jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "X_0", [])), l_offset_x), l_cell_width), jr.JDouble(0.5))])), l_offset_x)]))))
                    let l_y = jr.cell(jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.mul(l_cell_height, jr.call_static("Math", "floor_1", [jr.add(jr.div(jr.sub(jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", [])), l_offset_y), l_cell_height), jr.JDouble(0.5))])), l_offset_y)]))))
                    jr.call(l_layer, "setPosition_3", [jr.get(l_x), jr.get(l_y), jr.call(l_layer, "getZP_0", [])])
                    jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::OutlineOpacity")], fn() {
                case jr.truth(jr.instance_of(jr.get_field(l_layer, "primitiveDrawing"), "GDPrimitiveDrawing")) {
                    True -> {
                    let l_outline = jr.get_field(l_layer, "primitiveDrawing")
                    jr.set_field(l_outline, "outlineOpacity", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), jr.to_i(jr.call(this, "adjusted_2", [jr.get_field(l_outline, "outlineOpacity"), jr.JInt(1)]))])])))
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::OutlineSize")], fn() {
                case jr.truth(case jr.truth(jr.get_field(this, "drawingStyle")) { True -> jr.instance_of(jr.get_field(l_layer, "primitiveDrawing"), "GDPrimitiveDrawing") False -> jr.JBool(False) }) {
                    True -> {
                    let l_outlines = jr.get_field(l_layer, "primitiveDrawing")
                    jr.set_field(l_outlines, "outlineSize", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call(this, "adjusted_2", [jr.get_field(l_outlines, "outlineSize"), jr.JInt(1)]))])))
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.set_field(jr.call(l_layer, "control_0", []), "thickness", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "adjusted_2", [jr.get_field(jr.call(l_layer, "control_0", []), "thickness"), jr.JInt(1)])]))])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::Rectangle")], fn() {
                case jr.truth(case jr.truth(jr.get_field(this, "drawingStyle")) { True -> jr.instance_of(jr.get_field(l_layer, "primitiveDrawing"), "GDPrimitiveDrawing") False -> jr.JBool(False) }) {
                    True -> {
                    let l_rectangles = jr.get_field(l_layer, "primitiveDrawing")
                    let l_ox = jr.as_i(case jr.truth(jr.get_field(l_rectangles, "absolute")) { True -> jr.call(l_layer, "getXP_0", []) False -> jr.JInt(0) })
                    let l_oy = jr.as_i(case jr.truth(jr.get_field(l_rectangles, "absolute")) { True -> jr.call(l_layer, "getYP_0", []) False -> jr.JInt(0) })
                    jr.call(l_rectangles, "rectangle_4", [jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), l_ox), jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), l_oy), jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), l_ox), jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(4)])), l_oy)])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "addViewControl_1", [l_layer])
                jr.set(l_absolute, case jr.truth(jr.instance_of(jr.get_field(l_layer, "primitiveDrawing"), "GDPrimitiveDrawing")) { True -> jr.get_field(jr.get_field(l_layer, "primitiveDrawing"), "absolute") False -> jr.JBool(False) })
                jr.set(l_shift_x, jr.as_i(case jr.truth(jr.get(l_absolute)) { True -> jr.call(l_layer, "getXP_0", []) False -> jr.JInt(0) }))
                jr.set(l_shift_y, jr.as_i(case jr.truth(jr.get(l_absolute)) { True -> jr.call(l_layer, "getYP_0", []) False -> jr.JInt(0) }))
                jr.call(jr.call(l_layer, "control_0", []), "rectangle_5", [jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), jr.get(l_shift_x)), jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), jr.get(l_shift_y)), jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), jr.get(l_shift_x)), jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(4)])), jr.get(l_shift_y)), jr.get_field(jr.call(l_layer, "control_0", []), "outline")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::FillOpacity")], fn() {
                case jr.truth(jr.ne(jr.get_field(l_layer, "field"), jr.get_static("GDMarchingField", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(l_layer, "field"), "setFillOpacity_1", [jr.to_i(jr.call(this, "adjusted_2", [jr.call(jr.get_field(l_layer, "field"), "fillOpacity_0", []), jr.JInt(1)]))])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.instance_of(jr.get_field(l_layer, "primitiveDrawing"), "GDPrimitiveDrawing")) {
                    True -> {
                    let l_painter = jr.get_field(l_layer, "primitiveDrawing")
                    jr.set_field(l_painter, "fillOpacity", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), jr.to_i(jr.call(this, "adjusted_2", [jr.get_field(l_painter, "fillOpacity"), jr.JInt(1)]))])])))
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::OutlineColor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::FillColor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::LineV2")], fn() {
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::Line")], fn() {
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::Circle")], fn() {
                case jr.truth(case jr.truth(jr.ne(jr.get_field(l_layer, "field"), jr.get_static("GDMarchingField", "EMPTY"))) { True -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PrimitiveDrawing::FillColor")]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(l_layer, "field"), "setFillColor_1", [jr.call_static("GDRichText", "rgb_1", [jr.call(this, "s_1", [jr.JInt(1)])])])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.instance_of(jr.get_field(l_layer, "primitiveDrawing"), "GDPrimitiveDrawing")) {
                    True -> {
                    let l_drawing = jr.get_field(l_layer, "primitiveDrawing")
                    case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Color")])) {
                        True -> {
                        let l_rgb = jr.call(this, "s_1", [jr.JInt(1)])
                        jr.call(l_drawing, "color_2", [jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("FillColor")]), case jr.truth(jr.call(jr.JStr(";;"), "equals_1", [l_rgb])) { True -> jr.JInt(0) False -> jr.call_static("GDRichText", "rgb_1", [l_rgb]) }])
                        Nil
                    }
                        False -> {
                        let l_origin_x = jr.as_i(case jr.truth(jr.get_field(l_drawing, "absolute")) { True -> jr.call(l_layer, "getXP_0", []) False -> jr.JInt(0) })
                        let l_origin_y = jr.as_i(case jr.truth(jr.get_field(l_drawing, "absolute")) { True -> jr.call(l_layer, "getYP_0", []) False -> jr.JInt(0) })
                        let l_circle = jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Circle")])
                        jr.call(l_drawing, "draw_6", [l_circle, jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "n_1", [jr.JInt(1)])])), l_origin_x), jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "n_1", [jr.JInt(2)])])), l_origin_y), case jr.truth(l_circle) { True -> jr.JInt(0) False -> jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "n_1", [jr.JInt(3)])])), l_origin_x) }, case jr.truth(l_circle) { True -> jr.JInt(0) False -> jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "n_1", [jr.JInt(4)])])), l_origin_y) }, jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "n_1", [case jr.truth(l_circle) { True -> jr.JInt(3) False -> jr.JInt(5) }])]))])
                        Nil
                    }
                    }
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddDistanceJoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddRevoluteJointBetweenTwoBodies")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddPrismaticJoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddPulleyJoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddGearJoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddWheelJoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddWeldJoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddRopeJoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddFrictionJoint")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddMotorJoint")], fn() {
                jr.set(l_joint_id, jr.as_i(jr.JInt(0)))
                case jr.truth(jr.call(jr.JStr("Physics2::AddGearJoint"), "equals_1", [jr.get_field(this, "type")])) {
                    True -> {
                    jr.set(l_joint_id, jr.as_i(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "gear_1", [this])))
                    Nil
                }
                    False -> {
                    let l_partners = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [case jr.truth(jr.call(jr.JStr("Physics2::AddMotorJoint"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JInt(2) False -> jr.JInt(4) }]), l_partners])
                    case jr.truth(jr.call(l_partners, "isEmpty_0", [])) {
                        True -> {
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_joint_id, jr.as_i(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "connect_4", [jr.get_field(this, "type"), l_layer, jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [l_partners]), this])))
                    Nil
                }
                }
                jr.set(l_output, jr.call(this, "p_1", [jr.sub(jr.alen(jr.get_field(this, "parameters")), jr.JInt(1))]))
                case jr.truth(case jr.truth(jr.gt(jr.get(l_joint_id), jr.JInt(0))) { True -> jr.not(jr.call(jr.get(l_output), "isEmpty_0", [])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.get(l_output), jr.get(l_joint_id)])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddMouseJoint")], fn() {
                jr.set(l_handle, jr.as_i(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "mouse_6", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(4)]), "isEmpty_0", [])) { True -> jr.JInt(500) False -> jr.call(this, "n_1", [jr.JInt(4)]) }, case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(5)]), "isEmpty_0", [])) { True -> jr.JInt(10) False -> jr.call(this, "n_1", [jr.JInt(5)]) }, case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(6)]), "isEmpty_0", [])) { True -> jr.JInt(1) False -> jr.call(this, "n_1", [jr.JInt(6)]) }])))
                case jr.truth(jr.not(jr.call(jr.call(this, "p_1", [jr.JInt(7)]), "isEmpty_0", []))) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.call(this, "p_1", [jr.JInt(7)]), jr.get(l_handle)])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::AddRevoluteJoint")], fn() {
                case jr.truth(jr.not(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "ready_0", []))) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "afterSeconds_2", [jr.JInt(0), jr.new_with("GDInstruction$1", this, [], [])])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_joint, jr.as_i(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "pivot_10", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(4)])]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(this, "n_1", [jr.JInt(6)]), jr.call(this, "n_1", [jr.JInt(7)]), jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(8)])]), jr.call(this, "n_1", [jr.JInt(9)]), jr.call(this, "n_1", [jr.JInt(10)])])))
                case jr.truth(jr.not(jr.call(jr.call(this, "p_1", [jr.JInt(11)]), "isEmpty_0", []))) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.call(this, "p_1", [jr.JInt(11)]), jr.get(l_joint)])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::SetFixedRotation")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "fixedRotation_2", [l_layer, case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::SetDynamic")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "dynamic_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::SetStatic")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "stationaryMode_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::LinearVelocityX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::LinearVelocityY")], fn() {
                jr.set(l_physics, jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []))
                jr.set(l_velocity_x, jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("X")]))
                jr.set(l_v, jr.as_d(jr.call(this, "speedValue_2", [jr.call(jr.get(l_physics), "velocity_2", [l_layer, jr.get(l_velocity_x)]), jr.JInt(2)])))
                jr.call(jr.get(l_physics), "velocity_3", [l_layer, case jr.truth(jr.get(l_velocity_x)) { True -> jr.get(l_v) False -> jr.call(jr.get(l_physics), "velocity_2", [l_layer, jr.JBool(True)]) }, case jr.truth(jr.get(l_velocity_x)) { True -> jr.call(jr.get(l_physics), "velocity_2", [l_layer, jr.JBool(False)]) False -> jr.get(l_v) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::LinearVelocityAngle")], fn() {
                jr.set(l_radians, jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(this, "n_1", [jr.JInt(2)])])))
                jr.set(l_velocity, jr.as_d(jr.call(this, "n_1", [jr.JInt(3)])))
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "velocity_3", [l_layer, jr.mul(jr.get(l_velocity), jr.call_static("Math", "cos_1", [jr.get(l_radians)])), jr.mul(jr.get(l_velocity), jr.call_static("Math", "sin_1", [jr.get(l_radians)]))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::LinearDamping")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "damping_2", [l_layer, jr.call(this, "speedValue_2", [jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "damping_1", [l_layer]), jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::ApplyForce")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "forceAt_5", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::ApplyPolarImpulse")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Physics2::ApplyPolarForce")], fn() {
                jr.set(l_force_angle_radians, jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(this, "n_1", [jr.JInt(2)])])))
                jr.set(l_magnitude, jr.as_d(jr.call(this, "n_1", [jr.JInt(3)])))
                case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Physics2::ApplyPolarImpulse")])) {
                    True -> {
                    jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "impulseAt_5", [l_layer, jr.mul(jr.call_static("Math", "cos_1", [jr.get(l_force_angle_radians)]), jr.get(l_magnitude)), jr.mul(jr.call_static("Math", "sin_1", [jr.get(l_force_angle_radians)]), jr.get(l_magnitude)), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)])])
                    Nil
                }
                    False -> {
                    jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "forceAt_5", [l_layer, jr.mul(jr.call_static("Math", "cos_1", [jr.get(l_force_angle_radians)]), jr.get(l_magnitude)), jr.mul(jr.call_static("Math", "sin_1", [jr.get(l_force_angle_radians)]), jr.get(l_magnitude)), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)])])
                    Nil
                }
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::ApplyTorque")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "torque_2", [l_layer, jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::ApplyImpulse")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "impulseAt_5", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::ApplyImpulseTowardPosition")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "impulseToward_6", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(this, "n_1", [jr.JInt(6)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Physics2::ApplyForceTowardPosition")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "force_6", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.call(this, "n_1", [jr.JInt(6)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ActivateBehavior")], fn() {
                jr.set(l_enabled, case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])]) })
                case jr.truth(jr.call(jr.JStr("PlatformerObject"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "active_2", [l_layer, jr.get(l_enabled)])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enableBehavior_3", [l_layer, jr.call(this, "p_1", [jr.JInt(1)]), jr.get(l_enabled)])
                    Nil
                }
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteButton::PanelSpriteButton::Activate")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enableBehavior_3", [l_layer, jr.JStr("ButtonFSM"), case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enableBehavior_3", [l_layer, jr.JStr("Joystick"), case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")], fn() {
                case jr.truth(case jr.truth(jr.instance_of(jr.get_field(l_layer, "gdObject"), "SoftJoystickInterface")) { True -> jr.gt(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "startedTouches_0", []), jr.JInt(0)) False -> jr.JBool(False) }) {
                    True -> {
                    let l_id = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "startedId_1", [jr.JInt(0)]))
                    jr.call(jr.get_field(l_layer, "gdObject"), "setId_1", [l_id])
                    jr.call(l_layer, "setPosition_3", [jr.sub(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "touchCoordinate_2", [l_id, jr.JBool(True)]), jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JInt(2))), jr.sub(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "touchCoordinate_2", [l_id, jr.JBool(False)]), jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.JInt(2))), jr.call(l_layer, "getZP_0", [])])
                    jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enableBehavior_3", [l_layer, jr.JStr("Joystick"), jr.JBool(True)])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TileMap::SetAnimationSpeedScale")], fn() {
                jr.set_field(jr.get_field(l_layer, "tiledScene"), "speed", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(l_layer, "tiledScene"), "speed"), jr.JInt(1)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TileMap::SetDisplayMode")], fn() {
                jr.set_field(jr.get_field(l_layer, "tiledScene"), "mode", jr.call(this, "s_1", [jr.JInt(1)]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TileMap::SetLayerIndex")], fn() {
                jr.set_field(jr.get_field(l_layer, "tiledScene"), "index", jr.as_i(jr.to_i(jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(l_layer, "tiledScene"), "index"), jr.JInt(1)]))))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TileMap::SetTilemapJsonFile")], fn() {
                jr.set_field(jr.get_field(l_layer, "tiledScene"), "file", jr.call(this, "p_1", [jr.JInt(1)]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::IgnoreDefaultControls")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "ignoreDefaultControls_2", [l_layer, case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::MaxSpeed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::Deceleration")], fn() {
                jr.set(l_speed_setting, jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::MaxSpeed")]))
                jr.set(l_motion_setting, jr.as_d(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "setting_3", [l_layer, jr.get(l_speed_setting), jr.get_field(this, "initialMotionSetting")])))
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "configure_3", [l_layer, jr.get(l_speed_setting), jr.call(this, "adjusted_2", [jr.get(l_motion_setting), jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::SimulateLeftKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "control_2", [l_layer, jr.JStr("Left")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::SimulateRightKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "control_2", [l_layer, jr.JStr("Right")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::SimulateUpKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "control_2", [l_layer, jr.JStr("Up")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::SimulateDownKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "control_2", [l_layer, jr.JStr("Down")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TopDownMovementBehavior::SimulateControl")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "control_2", [l_layer, jr.call(this, "s_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AdvancedJump::HorizontalDash::SimulateDashKey")], fn() {
                case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enabled_2", [l_layer, jr.call(this, "p_1", [jr.JInt(1)])])) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "dash_1", [l_layer])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AdvancedJump::DiveDash::SimulateDiveKey")], fn() {
                case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enabled_2", [l_layer, jr.call(this, "p_1", [jr.JInt(1)])])) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "dive_1", [l_layer])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "hedgehog"), "control_2", [l_layer, jr.JStr("Left")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("HedgehogPlatformer::HedgehogCharacter::SimulateRightKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "hedgehog"), "control_2", [l_layer, jr.JStr("Right")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey")], fn() {
            Nil
        }),
        #(False, [jr.JStr("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "hedgehog"), "control_2", [l_layer, jr.JStr("Jump")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::SimulateLeftKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "control_2", [l_layer, jr.JStr("Left")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::SimulateRightKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "control_2", [l_layer, jr.JStr("Right")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::SimulateUpKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "control_2", [l_layer, jr.JStr("Up")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::SimulateDownKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "control_2", [l_layer, jr.JStr("Down")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::SimulateLadderKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "control_2", [l_layer, jr.JStr("Ladder")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::SimulateJumpKey")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "control_2", [l_layer, jr.JStr("Jump")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Tween::StopTween")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "stop_3", [l_layer, jr.call(this, "s_1", [jr.JInt(2)]), case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(3)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(3)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Tween::TweenBehavior::AddObjectVariableTween3")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "startVariable_9", [l_layer, jr.call(this, "s_1", [jr.JInt(2)]), jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(this, "p_1", [jr.JInt(3)])]), jr.get_inherited(this, "GDInstruction", "variables"), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "s_1", [jr.JInt(5)]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.to_j(jr.mul(jr.JDouble(1000.0), jr.call(this, "n_1", [jr.JInt(6)]))), case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(7)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(7)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Tween::TweenBehavior::AddObjectOpacityTween3")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "startOpacity_7", [l_layer, jr.call(this, "s_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "s_1", [jr.JInt(5)]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.to_j(jr.mul(jr.JDouble(1000.0), jr.call(this, "n_1", [jr.JInt(6)]))), case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(7)])])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(7)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Tween::TweenBehavior::AddObjectOpacityTween2")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Tween::AddObjectOpacityTween")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "startOpacity_7", [l_layer, jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "s_1", [jr.JInt(4)]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.to_j(jr.mul(jr.call(this, "n_1", [jr.JInt(5)]), jr.to_d(case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Tween2")])) { True -> jr.JInt(1000) False -> jr.JInt(1) }))), case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(6)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(6)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(6)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Tween::TweenBehavior::AddObjectScaleTween2")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Tween::AddObjectScaleTween")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "startScale_8", [l_layer, jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "s_1", [jr.JInt(5)]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.call_static("Math", "round_1", [jr.mul(jr.call(this, "n_1", [jr.JInt(6)]), jr.to_d(case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Tween2")])) { True -> jr.JInt(1000) False -> jr.JInt(1) }))]), case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(7)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(7)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(7)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Tween::AddObjectAngleTween")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "startAngle_7", [l_layer, jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "s_1", [jr.JInt(4)]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.to_j(jr.call(this, "n_1", [jr.JInt(5)])), case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(6)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(6)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Tween::TweenBehavior::AddObjectPositionTween2")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Tween::AddObjectPositionTween")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "startPosition_8", [l_layer, jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.call(this, "s_1", [jr.JInt(5)]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.to_j(jr.mul(jr.call(this, "n_1", [jr.JInt(6)]), jr.to_d(case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Tween2")])) { True -> jr.JInt(1000) False -> jr.JInt(1) }))), case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(7)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(7)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Tween::TweenBehavior::AddObjectPositionXTween2")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Tween::TweenBehavior::AddObjectPositionYTween2")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "start_8", [l_layer, jr.call(this, "s_1", [jr.JInt(2)]), jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("XTween2")]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "s_1", [jr.JInt(4)]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.to_j(jr.mul(jr.call(this, "n_1", [jr.JInt(5)]), jr.JDouble(1000.0))), case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(6)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(6)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(6)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Tween::AddObjectPositionXTween")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Tween::AddObjectPositionYTween")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "tweens"), "start_8", [l_layer, jr.call(this, "s_1", [jr.JInt(2)]), jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("XTween")]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "s_1", [jr.JInt(4)]), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "sceneTime_0", []), jr.to_j(jr.call(this, "n_1", [jr.JInt(5)])), case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(6)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(6)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetCenter")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetCenterX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetCenterY")], fn() {
                jr.set(l_x, jr.as_i(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetCenterY")])) { True -> jr.call(l_layer, "getXP_0", []) False -> jr.call(this, "centerPosition_3", [jr.call(l_layer, "getXP_0", []), jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JInt(1)]) }))
                jr.set(l_y, jr.as_i(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetCenterX")])) { True -> jr.call(l_layer, "getYP_0", []) False -> jr.call(this, "centerPosition_3", [jr.call(l_layer, "getYP_0", []), jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetCenter")])) { True -> jr.JInt(3) False -> jr.JInt(1) }]) }))
                jr.call(l_layer, "setPosition_3", [jr.get(l_x), jr.get(l_y), jr.call(l_layer, "getZP_0", [])])
                jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::MaxSpeed")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "setMaximumSpeed_2", [l_layer, jr.call(this, "speedValue_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "maximumSpeed_1", [l_layer]), jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SpineObject::SpineObject::SetAnimation")], fn() {
                jr.set(l_duration, jr.as_f(jr.to_f(jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "animationMixingDuration"), jr.JInt(1)]))))
                case jr.truth(jr.call_static("Float", "isFinite_1", [jr.get(l_duration)])) {
                    True -> {
                    jr.set_field(jr.get_field(l_layer, "gdObject"), "animationMixingDuration", jr.as_f(jr.call_static("Math", "max_2", [jr.JFloat(0.0), jr.get(l_duration)])))
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ChangeAnimationSpeedScale")], fn() {
            Nil
        }),
        #(False, [jr.JStr("AnimatableCapability::AnimatableBehavior::SetSpeedScale")], fn() {
                jr.set_field(jr.get_field(l_layer, "gdObject"), "timeScale", jr.to_f(jr.call(this, "speedValue_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "timeScale"), case jr.truth(jr.call(jr.JStr("ChangeAnimationSpeedScale"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JInt(1) False -> jr.JInt(2) }])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Show")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Hide")], fn() {
                jr.call(l_layer, "setVisible_1", [jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Show")])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PauseAnimation")], fn() {
            Nil
        }),
        #(False, [jr.JStr("AnimatableCapability::AnimatableBehavior::PauseAnimation")], fn() {
                jr.call(l_layer, "pauseAnimation_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlayAnimation")], fn() {
            Nil
        }),
        #(False, [jr.JStr("AnimatableCapability::AnimatableBehavior::PlayAnimation")], fn() {
                jr.set_field(l_layer, "animationPaused", jr.JBool(False))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ChangeSprite")], fn() {
                jr.call(l_layer, "changeFrame_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(2)]))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ChangeAnimation")], fn() {
            Nil
        }),
        #(False, [jr.JStr("AnimatableCapability::AnimatableBehavior::SetIndex")], fn() {
                jr.set(l_animation_operand, jr.as_i(case jr.truth(jr.call(jr.JStr("ChangeAnimation"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JInt(2) False -> jr.JInt(3) }))
                case jr.truth(case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.sub(jr.get(l_animation_operand), jr.JInt(1))])])) { True -> jr.call(jr.call(this, "p_1", [jr.get(l_animation_operand)]), "startsWith_1", [jr.JStr("\"")]) False -> jr.JBool(False) }) {
                    True -> {
                    case jr.truth(jr.call(jr.get_field(l_layer, "gdObject"), "setAnimation_1", [jr.call(jr.get_field(l_layer, "gdObject"), "getAnimation_1", [jr.call(this, "s_1", [jr.get(l_animation_operand)])])])) {
                        True -> {
                        jr.call(l_layer, "resetAnimation_0", [])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_old_animation, jr.as_i(jr.get_field(jr.get_field(l_layer, "gdObject"), "animation")))
                jr.set(l_change, jr.as_i(jr.to_i(jr.call(this, "n_1", [jr.get(l_animation_operand)]))))
                jr.set(l_next_animation, jr.as_i(jr.JInt(0)))
                {
                jr.switch(jr.call(this, "p_1", [jr.sub(jr.get(l_animation_operand), jr.JInt(1))]), [
                #(False, [jr.JStr("+")], fn() {
                        jr.set(l_next_animation, jr.as_i(jr.add(jr.get(l_old_animation), jr.get(l_change))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("-")], fn() {
                        jr.set(l_next_animation, jr.as_i(jr.sub(jr.get(l_old_animation), jr.get(l_change))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("*")], fn() {
                        jr.set(l_next_animation, jr.as_i(jr.mul(jr.get(l_old_animation), jr.get(l_change))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("/")], fn() {
                        case jr.truth(jr.eq(jr.get(l_change), jr.JInt(0))) {
                            True -> {
                            jr.ret(jr.JNull)
                            Nil
                        }
                            False -> Nil
                        }
                        jr.set(l_next_animation, jr.as_i(jr.div(jr.get(l_old_animation), jr.get(l_change))))
                        jr.brk("")
                    Nil
                }),
                #(True, [], fn() {
                        jr.set(l_next_animation, jr.as_i(jr.get(l_change)))
                    Nil
                })])
                Nil
                }
                case jr.truth(jr.call(jr.get_field(l_layer, "gdObject"), "setAnimationByIndex_1", [jr.get(l_next_animation)])) {
                    True -> {
                    jr.call(l_layer, "resetAnimation_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AnimatableCapability::AnimatableBehavior::SetName")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetAnimationName")], fn() {
                jr.set(l_name_index, jr.as_i(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetAnimationName")])) { True -> jr.JInt(1) False -> jr.JInt(3) }))
                case jr.truth(jr.call(jr.get_field(l_layer, "gdObject"), "setAnimation_1", [jr.call(jr.get_field(l_layer, "gdObject"), "getAnimation_1", [jr.call(this, "s_1", [jr.get(l_name_index)])])])) {
                    True -> {
                    jr.call(l_layer, "resetAnimation_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TextContainerCapability::TextContainerBehavior::SetValue")], fn() {
                jr.call(l_layer, "setText_1", [jr.call(this, "s_1", [jr.JInt(3)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TextInput::TextInputObject::SetText")], fn() {
            Nil
        }),
        #(False, [jr.JStr("TextObject::String")], fn() {
                jr.call(l_layer, "setText_1", [case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.concat(jr.call(l_layer, "Text_0", []), jr.call(this, "s_1", [jr.JInt(2)])) False -> jr.call(this, "s_1", [jr.JInt(2)]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::JumpSpeed")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "jumpSpeed_2", [l_layer, jr.call(this, "adjusted_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "jumpSpeed_1", [l_layer]), jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::Gravity")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "gravity_2", [l_layer, jr.call(this, "adjusted_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "gravity_1", [l_layer]), jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::MaxFallingSpeed")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "maxFall_2", [l_layer, jr.call(this, "adjusted_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "maxFall_1", [l_layer]), jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::JumpSustainTime")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "sustain_2", [l_layer, jr.call(this, "adjusted_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "sustain_1", [l_layer]), jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "jumpHeight_2", [l_layer, jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformerTrajectory::PlatformerEvaluator::DrawJump")], fn() {
                {
                    let l_jump_painters = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), l_jump_painters])
                    jr.for_each_simple(l_jump_painters, fn(l_jump_painter) { {
                        case jr.truth(jr.instance_of(jr.get_field(l_jump_painter, "primitiveDrawing"), "GDPrimitiveDrawing")) {
                            True -> {
                            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "drawJump_2", [l_layer, jr.get_field(l_jump_painter, "primitiveDrawing")])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("PrimitiveDrawing::Drawer::ClearShapes")], fn() {
                case jr.truth(jr.instance_of(jr.get_field(l_layer, "primitiveDrawing"), "GDPrimitiveDrawing")) {
                    True -> {
                    jr.call(jr.get_field(l_layer, "primitiveDrawing"), "clearShapes_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::SetCanJump")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "allowJump_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PlatformBehavior::SimulateControl")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "control_2", [l_layer, jr.call(this, "s_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ChangeLayer")], fn() {
                {
                    let l_destination = jr.call(this, "s_1", [jr.JInt(1)])
                    let l_any_type = jr.get_field(l_layer, "gdObject")
                    case jr.truth(jr.call(l_destination, "equals_1", [jr.get_field(l_any_type, "gdLayerName")])) {
                        True -> {
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_offset = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "layerDepthOffset_1", [l_destination]))
                    jr.set_field(l_any_type, "gdLayerName", l_destination)
                    case jr.truth(case jr.truth(jr.gt(l_offset, jr.JInt(200))) { True -> jr.JBool(True) False -> jr.gt(jr.get_field(l_any_type, "placementDepthBase"), jr.JInt(200)) }) {
                        True -> {
                        let l_logical = jr.as_i(jr.sub(jr.get_field(l_any_type, "zOrder"), jr.get_field(l_any_type, "placementDepthBase")))
                        jr.set_field(l_any_type, "placementDepthBase", jr.as_i(l_offset))
                        jr.set_field(l_any_type, "zOrder", jr.as_i(jr.add(l_logical, l_offset)))
                        case jr.truth(jr.ne(jr.call(l_layer, "getZP_0", []), jr.get_field(l_any_type, "zOrder"))) {
                            True -> {
                            jr.call(l_layer, "setPosition_3", [jr.call(l_layer, "getXP_0", []), jr.call(l_layer, "getYP_0", []), jr.get_field(l_any_type, "zOrder")])
                            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "updateDepth_1", [l_layer])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("SetXY")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MettreXY")], fn() {
                case jr.truth(case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.call(jr.JStr("+"), "equals_1", [jr.call(this, "p_1", [jr.JInt(3)])]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "moveBy_4", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(4)]), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "util"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_next_x, jr.as_i(jr.to_i(jr.mul(jr.call(this, "n_1", [jr.JInt(2)]), jr.to_d(case jr.truth(jr.call(jr.JStr("*"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "X_0", []) False -> jr.JInt(1) })))))
                jr.set(l_next_y, jr.as_i(jr.to_i(jr.mul(jr.call(this, "n_1", [jr.JInt(4)]), jr.to_d(case jr.truth(jr.call(jr.JStr("*"), "equals_1", [jr.call(this, "p_1", [jr.JInt(3)])])) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", []) False -> jr.JInt(1) })))))
                jr.call(jr.get_field(l_layer, "gdObject"), "setX_1", [jr.get(l_next_x)])
                jr.call(jr.get_field(l_layer, "gdObject"), "setY_1", [jr.get(l_next_y)])
                jr.call(l_layer, "updatePosition_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetY")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MettreX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("MettreY")], fn() {
                jr.set(l_horizontal, case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("MettreX")])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetX")]) })
                jr.set(l_current, jr.as_i(case jr.truth(jr.get(l_horizontal)) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "X_0", []) False -> jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", []) }))
                jr.set(l_operand, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                jr.set(l_result, jr.as_i(jr.JInt(0)))
                {
                jr.switch(jr.call(this, "p_1", [jr.JInt(1)]), [
                #(False, [jr.JStr("=")], fn() {
                    Nil
                }),
                #(False, [jr.JStr("")], fn() {
                        jr.set(l_result, jr.as_i(jr.to_i(jr.get(l_operand))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("+")], fn() {
                        jr.set(l_result, jr.as_i(jr.to_i(jr.add(jr.to_d(jr.get(l_current)), jr.get(l_operand)))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("-")], fn() {
                        jr.set(l_result, jr.as_i(jr.to_i(jr.sub(jr.to_d(jr.get(l_current)), jr.get(l_operand)))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("*")], fn() {
                        jr.set(l_result, jr.as_i(jr.to_i(jr.mul(jr.to_d(jr.get(l_current)), jr.get(l_operand)))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("/")], fn() {
                        case jr.truth(jr.eq(jr.get(l_operand), jr.JDouble(0.0))) {
                            True -> {
                            jr.ret(jr.JNull)
                            Nil
                        }
                            False -> Nil
                        }
                        jr.set(l_result, jr.as_i(jr.to_i(jr.div(jr.to_d(jr.get(l_current)), jr.get(l_operand)))))
                        jr.brk("")
                    Nil
                }),
                #(True, [], fn() {
                        jr.throw(jr.new("IllegalArgumentException", [jr.call(this, "p_1", [jr.JInt(1)])]))
                    Nil
                })])
                Nil
                }
                case jr.truth(jr.get(l_horizontal)) {
                    True -> {
                    jr.call(jr.get_field(l_layer, "gdObject"), "setX_1", [jr.get(l_result)])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(l_layer, "gdObject"), "setY_1", [jr.get(l_result)])
                    Nil
                }
                }
                jr.call(l_layer, "updatePosition_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("VideoAction::Play")], fn() {
                jr.call(jr.get_field(jr.get_field(l_layer, "gdObject"), "video"), "play_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("VideoAction::Pause")], fn() {
                jr.call(jr.get_field(jr.get_field(l_layer, "gdObject"), "video"), "pause_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("VideoAction::Mute")], fn() {
                jr.call(jr.get_field(jr.get_field(l_layer, "gdObject"), "video"), "mute_1", [case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("VideoAction::Loop")], fn() {
                jr.call(jr.get_field(jr.get_field(l_layer, "gdObject"), "video"), "loop_1", [case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("VideoAction::SetVolume")], fn() {
                jr.call(jr.get_field(jr.get_field(l_layer, "gdObject"), "video"), "volume_1", [jr.call(this, "adjusted_2", [jr.call(jr.get_field(jr.get_field(l_layer, "gdObject"), "video"), "volume_0", []), jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("VideoAction::SetTime")], fn() {
                jr.call(jr.get_field(jr.get_field(l_layer, "gdObject"), "video"), "seek_1", [jr.call(this, "adjusted_2", [jr.call(jr.get_field(jr.get_field(l_layer, "gdObject"), "video"), "time_0", []), jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ModVarObjet")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetNumberObjectVariable")], fn() {
                jr.set(l_field, case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(1)]), "contains_1", [jr.JStr("[")])) { True -> jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(this, "p_1", [jr.JInt(1)])]) False -> jr.call(this, "p_1", [jr.JInt(1)]) })
                jr.set(l_number, jr.as_d(jr.call(this, "n_1", [jr.JInt(3)])))
                jr.set(l_prior_number, jr.as_d(case jr.truth(case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get_field(l_layer, "gdObject"), jr.get(l_field)])) }) { True -> jr.JInt(0) False -> jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_field(l_layer, "gdObject"), jr.get(l_field)]), "doubleValue_0", []) }))
                jr.set(l_updated, jr.as_d(jr.JDouble(0.0)))
                {
                jr.switch(jr.call(this, "p_1", [jr.JInt(2)]), [
                #(False, [jr.JStr("+")], fn() {
                        jr.set(l_updated, jr.as_d(jr.add(jr.get(l_prior_number), jr.get(l_number))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("-")], fn() {
                        jr.set(l_updated, jr.as_d(jr.sub(jr.get(l_prior_number), jr.get(l_number))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("*")], fn() {
                        jr.set(l_updated, jr.as_d(jr.mul(jr.get(l_prior_number), jr.get(l_number))))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("/")], fn() {
                        case jr.truth(jr.eq(jr.get(l_number), jr.JDouble(0.0))) {
                            True -> {
                            jr.ret(jr.JNull)
                            Nil
                        }
                            False -> Nil
                        }
                        jr.set(l_updated, jr.as_d(jr.div(jr.get(l_prior_number), jr.get(l_number))))
                        jr.brk("")
                    Nil
                }),
                #(True, [], fn() {
                        jr.set(l_updated, jr.as_d(jr.get(l_number)))
                    Nil
                })])
                Nil
                }
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.get(l_field), jr.get(l_updated)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Bounce::Bounce::BounceOff")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Bounce::Bounce::BounceOffHorizontally")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Bounce::Bounce::BounceOffVertically")], fn() {
                jr.call(this, "bounce_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")], fn() {
                jr.call(jr.call(l_layer, "control_0", []), "setMaximum_1", [jr.call(this, "adjusted_2", [jr.call(jr.call(l_layer, "control_0", []), "maximum_0", []), jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")], fn() {
                case jr.truth(jr.call(jr.get_field(l_layer, "viewControl"), "isMeter_0", [])) {
                    True -> {
                    jr.call(jr.call(l_layer, "control_0", []), "setValue_1", [jr.call(this, "adjusted_2", [jr.call(jr.call(l_layer, "control_0", []), "value_0", []), jr.JInt(1)])])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_layer, "setBarValue_1", [jr.call(this, "adjusted_2", [jr.call(l_layer, "barValue_0", []), jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ResourceBar::ResourceBar::SetValue")], fn() {
                jr.call(l_layer, "setBarValue_1", [jr.call(this, "adjusted_2", [jr.call(l_layer, "barValue_0", []), jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AbilityBar::AbilityBar::AddAbility")], fn() {
                jr.call(jr.get_field(l_layer, "abilities"), "add_6", [jr.call(this, "s_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)]), jr.call(this, "s_1", [jr.JInt(3)]), jr.call(this, "s_1", [jr.JInt(4)]), jr.call(this, "n_1", [jr.JInt(5)]), jr.to_i(jr.call(this, "n_1", [jr.JInt(6)]))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AbilityBar::AbilityBar::SetLocked")], fn() {
                jr.call(jr.get_field(l_layer, "abilities"), "lock_2", [jr.call(this, "s_1", [jr.JInt(1)]), case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AbilityBar::AbilityBar::SetHighlighted")], fn() {
                jr.call(jr.get_field(l_layer, "abilities"), "highlight_2", [jr.call(this, "s_1", [jr.JInt(1)]), case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AbilityBar::AbilityBar::ResetAllCooldowns")], fn() {
                jr.call(jr.get_field(l_layer, "abilities"), "reset_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ScoreCounter::ScoreCounter::SetScore")], fn() {
                jr.call(l_layer, "setScore_1", [jr.call(this, "adjusted_2", [jr.call(l_layer, "score_0", []), jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteButton::PanelSpriteButton::SetLabelText")], fn() {
                case jr.truth(jr.call(jr.get_field(l_layer, "gdObject"), "setAnimation_1", [jr.call(jr.get_field(l_layer, "gdObject"), "getAnimation_1", [jr.call(this, "s_1", [jr.JInt(1)])])])) {
                    True -> {
                    jr.call(l_layer, "resetAnimation_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TextObject::Text::SetFontSize")], fn() {
                jr.set_field(jr.call(l_layer, "textStyle_0", []), "fontPixels", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(jr.call(l_layer, "textStyle_0", []), "fontPixels"), jr.JInt(1)])))
                jr.call(jr.call(l_layer, "textStyle_0", []), "refreshDimensions_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TextObject::Scale")], fn() {
                jr.set_field(jr.call(l_layer, "textStyle_0", []), "fontScale", jr.as_d(jr.call_static("Math", "abs_1", [jr.call(this, "adjusted_2", [jr.get_field(jr.call(l_layer, "textStyle_0", []), "fontScale"), jr.JInt(1)])])))
                jr.call(jr.call(l_layer, "textStyle_0", []), "refreshDimensions_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TextObject::WrappingWidth")], fn() {
                jr.set_field(jr.call(l_layer, "textStyle_0", []), "naturalWrap", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(jr.call(l_layer, "textStyle_0", []), "naturalWrap"), jr.JInt(1)])))
                jr.call(jr.call(l_layer, "textStyle_0", []), "refreshDimensions_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("BBText::SetWrappingWidth")], fn() {
                jr.set_field(jr.call(l_layer, "textStyle_0", []), "wrap", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call(this, "adjusted_2", [jr.get_field(jr.call(l_layer, "textStyle_0", []), "wrap"), jr.JInt(1)]))])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("BBText::SetColor")], fn() {
                jr.set_field(jr.call(l_layer, "textStyle_0", []), "color", jr.call_static("GDRichText", "rgb_1", [jr.call(this, "s_1", [jr.JInt(1)])]))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("OrbitingObjects::OrbitingObjectEmitter::SetRadiusX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("OrbitingObjects::OrbitingObjectEmitter::SetRadiusY")], fn() {
            Nil
        }),
        #(False, [jr.JStr("OrbitingObjects::OrbitingObjectEmitter::SetQuantity")], fn() {
            Nil
        }),
        #(False, [jr.JStr("OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed")], fn() {
            Nil
        }),
        #(False, [jr.JStr("OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects")], fn() {
                jr.call(this, "orbit_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ScalableCapability::ScalableBehavior::SetY")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ChangeScaleHeight")], fn() {
                jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleY", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "scaleY"), case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeScaleHeight")])) { True -> jr.JInt(1) False -> jr.JInt(2) }])])))
                jr.call(l_layer, "setScalable_0", [])
                jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                jr.call(l_layer, "updateSize_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ScalableCapability::ScalableBehavior::SetX")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ChangeScaleWidth")], fn() {
                jr.call(l_layer, "setScaleWidth_1", [jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "scaleX"), case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ChangeScaleWidth")])) { True -> jr.JInt(1) False -> jr.JInt(2) }])]))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ChangeScale")], fn() {
                jr.set(l_scale_value, jr.as_f(jr.to_f(jr.call(this, "n_1", [jr.JInt(2)]))))
                jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleX", jr.get(l_scale_value))
                jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleY", jr.get(l_scale_value))
                jr.call(l_layer, "updateSize_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("LevelSelector::LevelSelector::SetUnlockedLevelCount")], fn() {
                jr.set_field(jr.get_field(l_layer, "selector"), "unlocked", jr.as_i(jr.to_i(jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(l_layer, "selector"), "unlocked"), jr.JInt(1)]))))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("LevelSelector::LevelSelector::SetStarsFromArray")], fn() {
                jr.set(l_star_path, jr.call_inherited(this, "GDInstruction", "structurePath_1", [jr.call(this, "p_1", [jr.JInt(1)])]))
                jr.set(l_stars, jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.call_inherited(this, "GDInstruction", "owner_1", [jr.get(l_star_path)]), jr.get(l_star_path)]))
                case jr.truth(jr.instance_of(jr.get(l_stars), "ObjectArr")) {
                    True -> {
                    jr.call(jr.get_field(l_layer, "selector"), "setStars_1", [jr.get(l_stars)])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("LevelSelector::LevelSelector::GoToPageOfLevel")], fn() {
                jr.call(jr.get_field(l_layer, "selector"), "goToLevel_1", [jr.to_i(jr.call(this, "n_1", [jr.JInt(1)]))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetZOrder")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ChangePlan")], fn() {
                jr.set(l_operand_z, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                jr.set_field(jr.get_field(l_layer, "gdObject"), "zOrder", jr.as_i(jr.to_i(case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.add(jr.to_d(jr.get_field(jr.get_field(l_layer, "gdObject"), "zOrder")), jr.get(l_operand_z)) False -> case jr.truth(jr.call(jr.JStr("-"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.sub(jr.to_d(jr.get_field(jr.get_field(l_layer, "gdObject"), "zOrder")), jr.get(l_operand_z)) False -> jr.get(l_operand_z) } })))
                case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) {
                    True -> {
                    jr.compound(fn() { jr.get_field(jr.get_field(l_layer, "gdObject"), "zOrder") }, fn(jv) { jr.add(jv, jr.get_field(jr.get_field(l_layer, "gdObject"), "placementDepthBase")) }, fn(jv) { jr.set_field(jr.get_field(l_layer, "gdObject"), "zOrder", jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.call(l_layer, "getZP_0", []), jr.get_field(jr.get_field(l_layer, "gdObject"), "zOrder"))) {
                    True -> {
                    jr.call(l_layer, "moveDXYZ_3", [jr.JInt(0), jr.JInt(0), jr.sub(jr.get_field(jr.get_field(l_layer, "gdObject"), "zOrder"), jr.call(l_layer, "getZP_0", []))])
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "updateDepth_1", [l_layer])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Health::Health::Hit")], fn() {
                jr.set(l_hit_args, jr.array_of("L", [jr.get_field(this, "healthDefaults"), l_layer, jr.call(this, "p_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "p_1", [jr.JInt(3)]), jr.call(this, "p_1", [jr.JInt(4)])]))
                jr.call(jr.call(jr.get_field(this, "behaviorExpressions"), "get_1", [jr.get_field(this, "type")]), "processExtensionParams_4", [jr.get(l_hit_args), jr.new_array("I", 1, [jr.JInt(6)]), jr.new_array("J", 1, [jr.JInt(6)]), jr.new_array("F", 1, [jr.JInt(6)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Health::Health::SetHealth")], fn() {
                jr.set(l_health_args, jr.array_of("L", [jr.JStr(""), l_layer, jr.call(this, "p_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])]))
                jr.call(jr.call(jr.get_field(this, "behaviorExpressions"), "get_1", [jr.get_field(this, "type")]), "processExtensionParams_4", [jr.get(l_health_args), jr.new_array("I", 1, [jr.JInt(4)]), jr.new_array("J", 1, [jr.JInt(4)]), jr.new_array("F", 1, [jr.JInt(4)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Turret::Turret::MoveClockwise")], fn() {
                jr.call(jr.call(jr.get_field(l_layer, "gdObject"), "turret_1", [jr.call(this, "p_1", [jr.JInt(1)])]), "moveClockwise_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Turret::Turret::MoveCounterClockwise")], fn() {
                jr.call(jr.call(jr.get_field(l_layer, "gdObject"), "turret_1", [jr.call(this, "p_1", [jr.JInt(1)])]), "moveCounterClockwise_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Turret::Turret::MoveToward")], fn() {
                jr.call(jr.call(jr.get_field(l_layer, "gdObject"), "turret_1", [jr.call(this, "p_1", [jr.JInt(1)])]), "moveToward_4", [jr.get_field(l_layer, "gdObject"), jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)]), jr.call(this, "n_1", [jr.JInt(4)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Turret::Turret::SetAimingAngleToward")], fn() {
                jr.call(jr.call(jr.get_field(l_layer, "gdObject"), "turret_1", [jr.call(this, "p_1", [jr.JInt(1)])]), "aimToward_3", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Turret::Turret::SetAimingAngle")], fn() {
                jr.call(jr.call(jr.get_field(l_layer, "gdObject"), "turret_1", [jr.call(this, "p_1", [jr.JInt(1)])]), "aim_2", [l_layer, jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PutAroundObject")], fn() {
                {
                    let l_centers = jr.new("ArrayList", [])
                    jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), l_centers])
                    case jr.truth(jr.call(l_centers, "isEmpty_0", [])) {
                        True -> {
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_pivot = jr.get_field(jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [l_centers]), "gdObject")
                    let l_radius = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
                    let l_bearing = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(this, "n_1", [jr.JInt(3)])]))
                    jr.call(l_layer, "setPosition_3", [jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(jr.call(l_pivot, "CenterX_0", [])), jr.mul(l_radius, jr.call_static("Math", "cos_1", [l_bearing])))])), jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JInt(2))), jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(jr.call(l_pivot, "CenterY_0", [])), jr.mul(l_radius, jr.call_static("Math", "sin_1", [l_bearing])))])), jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.JInt(2))), jr.call(l_layer, "getZP_0", [])])
                    jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("PutAroundPosition")], fn() {
                {
                    let l_radius = jr.as_d(jr.call(this, "n_1", [jr.JInt(3)]))
                    let l_bearing = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(this, "n_1", [jr.JInt(4)])]))
                    jr.call(l_layer, "setPosition_3", [jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.call(this, "n_1", [jr.JInt(1)]), jr.mul(l_radius, jr.call_static("Math", "cos_1", [l_bearing])))])), jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JInt(2))), jr.sub(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.call(this, "n_1", [jr.JInt(2)]), jr.mul(l_radius, jr.call_static("Math", "sin_1", [l_bearing])))])), jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.JInt(2))), jr.call(l_layer, "getZP_0", [])])
                    jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("MagneticEffect::MagneticEffect::StopAttraction")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "attracted"), "remove_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MagneticEffect::MagneticEffect::Attraction")], fn() {
                jr.set(l_magnets, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_magnets)])
                case jr.truth(jr.call(jr.get(l_magnets), "isEmpty_0", [])) {
                    True -> {
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_magnet, jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get(l_magnets)]))
                jr.set(l_magnetic_x, jr.as_d(jr.to_d(jr.sub(jr.call(jr.get_field(jr.get(l_magnet), "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", [])))))
                jr.set(l_magnetic_y, jr.as_d(jr.to_d(jr.sub(jr.call(jr.get_field(jr.get(l_magnet), "gdObject"), "CenterY_0", []), jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", [])))))
                jr.set(l_separation, jr.as_d(jr.call_static("Math", "hypot_2", [jr.get(l_magnetic_x), jr.get(l_magnetic_y)])))
                case jr.truth(jr.lt(jr.get(l_separation), jr.call(this, "n_1", [jr.JInt(3)]))) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "attracted"), "put_2", [l_layer, jr.JBool(True)])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "attracted"), "containsKey_1", [l_layer])) {
                    True -> {
                    case jr.truth(case jr.truth(jr.eq(jr.get(l_separation), jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.call_static("GDInstruction", "intersects_2", [l_layer, jr.get(l_magnet)]) }) {
                        True -> {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "stop_1", [l_layer])
                        Nil
                    }
                        False -> {
                        let l_speed = jr.as_d(jr.call(this, "n_1", [jr.JInt(4)]))
                        case jr.truth(jr.call_static("Double", "isFinite_1", [l_speed])) {
                            True -> {
                            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "impulse_4", [l_layer, jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get(l_magnetic_y), jr.get(l_magnetic_x)])]), l_speed, jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "util"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    }
                    }
                    case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(5)])]))) { True -> jr.not(jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(5)])])) False -> jr.JBool(False) }) { True -> jr.ge(jr.get(l_separation), jr.call(this, "n_1", [jr.JInt(3)])) False -> jr.JBool(False) }) {
                        True -> {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "attracted"), "remove_1", [l_layer])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::RectangleMovement::ToogleClockwise")], fn() {
                jr.call(jr.get_field(l_layer, "rectanglePath"), "toggle_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::RectangleMovement::TeleportToCorner")], fn() {
                jr.call(jr.get_field(l_layer, "rectanglePath"), "corner_1", [jr.call(this, "s_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::RectangleMovement::SetLeft")], fn() {
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::RectangleMovement::SetRight")], fn() {
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::RectangleMovement::SetTop")], fn() {
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::RectangleMovement::SetBottom")], fn() {
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration")], fn() {
            Nil
        }),
        #(False, [jr.JStr("RectangleMovement::RectangleMovement::SetVerticalEdgeDuration")], fn() {
                jr.call(jr.get_field(l_layer, "rectanglePath"), "set_2", [jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JChar(58)]), jr.JInt(1))]), jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CurvedMovement::SpeedPathMovement::SetPath")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "curves"), "assign_3", [l_layer, jr.call(this, "s_1", [jr.JInt(2)]), case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(4)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equals_1", [jr.call(this, "p_1", [jr.JInt(4)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CurvedMovement::SpeedPathMovement::SetPositionOnPath")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "curves"), "position_2", [l_layer, jr.call(this, "n_1", [jr.JInt(3)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CurvedMovement::SpeedPathMovement::AccelarateAt")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "curves"), "accelerate_3", [l_layer, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TourneVers")], fn() {
            Nil
        }),
        #(False, [jr.JStr("AddForceTowardObject")], fn() {
            Nil
        }),
        #(False, [jr.JStr("AddForceVers")], fn() {
                jr.set(l_destinations, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get(l_destinations)])
                case jr.truth(jr.call(jr.get(l_destinations), "isEmpty_0", [])) {
                    True -> {
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_target, jr.get_field(jr.call(jr.get(l_destinations), "get_1", [jr.JInt(0)]), "gdObject"))
                jr.set(l_heading, jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.sub(jr.call(jr.get(l_target), "CenterY_0", []), jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", [])), jr.sub(jr.call(jr.get(l_target), "CenterX_0", []), jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", []))])])))
                case jr.truth(jr.call(jr.JStr("TourneVers"), "equals_1", [jr.get_field(this, "type")])) {
                    True -> {
                    case jr.truth(case jr.truth(jr.ne(jr.call(jr.get(l_target), "CenterX_0", []), jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", []))) { True -> jr.JBool(True) False -> jr.ne(jr.call(jr.get(l_target), "CenterY_0", []), jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", [])) }) {
                        True -> {
                        jr.call(jr.get_field(l_layer, "gdObject"), "setAngle_2", [jr.to_s(jr.call_static("Math", "round_1", [jr.get(l_heading)])), l_layer])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.eq(jr.call(this, "n_1", [jr.JInt(3)]), jr.JDouble(0.0))) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "impulse_4", [l_layer, jr.get(l_heading), jr.call(this, "n_1", [jr.JInt(2)]), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "util"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("AddForceTowardObject")])) { True -> jr.call(jr.JStr("1"), "equals_1", [jr.call(this, "p_1", [jr.JInt(3)])]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "add_3", [l_layer, jr.get(l_heading), jr.call(this, "n_1", [jr.JInt(2)])])
                    Nil
                }
                    False -> {
                    jr.call(l_layer, "AddForceUsingPolarCoordinates_3", [jr.get(l_heading), jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])])
                    Nil
                }
                }
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AddForceAL")], fn() {
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "accumulatedForce")) { True -> jr.JBool(True) False -> jr.get_field(this, "createdOrbitTarget") }) { True -> jr.JBool(True) False -> jr.call(jr.call(this, "p_1", [jr.JInt(2)]), "contains_1", [jr.JStr(".Value(")]) }) { True -> jr.ne(jr.call(this, "n_1", [jr.JInt(3)]), jr.JDouble(0.0)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "add_3", [l_layer, jr.call(this, "n_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)])])
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.eq(jr.call(this, "n_1", [jr.JInt(3)]), jr.JDouble(0.0))) { True -> jr.not(jr.call(jr.call(this, "p_1", [jr.JInt(1)]), "contains_1", [jr.JStr("LinearVelocityAngle(")])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "impulse_4", [l_layer, jr.call(this, "n_1", [jr.JInt(1)]), jr.call(this, "n_1", [jr.JInt(2)]), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "util"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                    Nil
                }
                    False -> {
                    jr.call(l_layer, "AddForceUsingPolarCoordinates_3", [case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(1)]), "contains_1", [jr.JStr("LinearVelocityAngle(")])) { True -> jr.call(l_layer, "linearVelocityAngle_0", []) False -> jr.call(this, "n_1", [jr.JInt(1)]) }, jr.call(this, "n_1", [jr.JInt(2)]), jr.call(this, "n_1", [jr.JInt(3)])])
                    Nil
                }
                }
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AddForceXY")], fn() {
                jr.set(l_force_x, jr.as_d(jr.call(this, "n_1", [jr.JInt(1)])))
                jr.set(l_force_y, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                case jr.truth(jr.call(jr.JStr("1"), "equals_1", [jr.call(this, "p_1", [jr.JInt(3)])])) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "setVelocity_3", [l_layer, jr.get(l_force_x), jr.get(l_force_y)])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "impulseXY_5", [l_layer, jr.get(l_force_x), jr.get(l_force_y), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "util"), "globalsGameTickTimeDelayHelper"), "timeDelta"), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "frameIndex_0", [])])
                    Nil
                }
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Delete")], fn() {
                case jr.truth(jr.get_field(this, "unlinkOnDelete")) {
                    True -> {
                    jr.call_static("GDInstruction", "unlinkAll_1", [l_layer])
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "forgetStroke_1", [l_layer])
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "flock"), "remove_1", [l_layer])
                jr.call(l_layer, "setDestroyed_1", [jr.JBool(True)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PauseObjectTimer")], fn() {
            Nil
        }),
        #(False, [jr.JStr("UnPauseObjectTimer")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "pauseObjectTimer_3", [l_layer, jr.call(this, "s_1", [jr.JInt(1)]), jr.call(jr.JStr("PauseObjectTimer"), "equals_1", [jr.get_field(this, "type")])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("RemoveObjectTimer")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "removeObjectTimer_2", [l_layer, jr.call(this, "s_1", [jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ResetObjectTimer")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "resetObjectTimer_2", [l_layer, jr.call(this, "s_1", [jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("DrawPathfinding::DrawPathfinding::DrawPathfinding")], fn() {
                jr.set_field(l_layer, "pathOverlay", jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PathfindingBehavior::MaxSpeed")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"), "setSpeedLimit_2", [l_layer, jr.call(this, "adjusted_2", [jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"), "limit_1", [l_layer]), jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CharacterMovement::ChooseAnimationDirection")], fn() {
                jr.set(l_walking, jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "moving_1", [l_layer]))
                jr.set(l_navigating, case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enabled_2", [l_layer, jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.gt(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "navigation"), "distanceSquared_1", [l_layer]), jr.JInt(9)) False -> jr.JBool(False) })
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enableBehavior_3", [l_layer, jr.call(this, "p_1", [jr.JInt(4)]), jr.get(l_walking)])
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enableBehavior_3", [l_layer, jr.call(this, "p_1", [jr.JInt(5)]), jr.get(l_navigating)])
                case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get(l_walking))) { True -> jr.not(jr.get(l_navigating)) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "setAnimation_1", [jr.call(jr.get_field(l_layer, "gdObject"), "getAnimation_1", [jr.JStr("Idle")])]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_layer, "resetAnimation_0", [])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("NavMeshPathfinding::MoveTo")], fn() {
                case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enabled_2", [l_layer, jr.call(this, "p_1", [jr.JInt(1)])])) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "navigation"), "destination_3", [l_layer, jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "n_1", [jr.JInt(2)])])), jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "n_1", [jr.JInt(3)])]))])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PathfindingBehavior::SetDestination")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "paths"), "destination_3", [l_layer, jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), jr.to_i(jr.call(this, "n_1", [jr.JInt(4)]))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("MultitouchJoystick::MultitouchJoystick::ActivateJoystick")], fn() {
                case jr.truth(jr.not(jr.call(jr.get_field(this, "creationBindings"), "isEmpty_0", []))) {
                    True -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "activateJoystick_2", [l_layer, jr.call(jr.get_field(this, "creationBindings"), "get_1", [jr.JInt(0)])])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("RotateTowardAngle")], fn() {
                jr.set(l_from_angle, jr.as_d(jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", []))))
                jr.set(l_angle_distance, jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(jr.call(this, "n_1", [jr.JInt(1)]), jr.get(l_from_angle)), jr.JInt(360)])))
                jr.set(l_turn_limit, jr.as_d(case jr.truth(jr.eq(jr.call(this, "n_1", [jr.JInt(2)]), jr.JDouble(0.0))) { True -> jr.JInt(180) False -> jr.mul(jr.call_static("Math", "abs_1", [jr.call(this, "n_1", [jr.JInt(2)])]), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "TimeDelta_0", [])) }))
                jr.call(jr.get_field(l_layer, "gdObject"), "setAngle_2", [jr.to_s(jr.call_static("Math", "round_1", [jr.add(jr.get(l_from_angle), jr.call_static("Math", "max_2", [jr.neg(jr.get(l_turn_limit)), jr.call_static("Math", "min_2", [jr.get(l_turn_limit), jr.get(l_angle_distance)])]))])), l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TiledUnitsBar::TiledUnitsBar::SetValue")], fn() {
                jr.call(l_layer, "setUnits_1", [jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TiledSpriteObject::XOffset")], fn() {
                jr.set_field(l_layer, "textureOffsetX", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(l_layer, "textureOffsetX"), jr.JInt(1)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TiledSpriteObject::YOffset")], fn() {
                jr.set_field(l_layer, "textureOffsetY", jr.as_d(jr.call(this, "adjusted_2", [jr.get_field(l_layer, "textureOffsetY"), jr.JInt(1)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SeparateFromObjects")], fn() {
                jr.set(l_barriers, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get(l_barriers)])
                jr.for_each_simple(jr.get(l_barriers), fn(l_barrier) { {
                    case jr.truth(case jr.truth(jr.ne(l_barrier, l_layer)) { True -> jr.not(jr.call(l_barrier, "isDestroyed_0", [])) False -> jr.JBool(False) }) {
                        True -> {
                        case jr.truth(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "navigation"), "containsObstacle_1", [l_barrier])) {
                            True -> {
                            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "useNavigationCollision_1", [l_layer])
                            Nil
                        }
                            False -> {
                            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "topDown"), "separate_2", [l_layer, l_barrier])
                            Nil
                        }
                        }
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("AddForceTowardPosition")], fn() {
                jr.set(l_aim_x, jr.as_d(jr.sub(jr.call(this, "n_1", [jr.JInt(1)]), jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", [])))))
                jr.set(l_aim_y, jr.as_d(jr.sub(jr.call(this, "n_1", [jr.JInt(2)]), jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", [])))))
                case jr.truth(case jr.truth(jr.ne(jr.get(l_aim_x), jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.ne(jr.get(l_aim_y), jr.JDouble(0.0)) }) {
                    True -> {
                    let l_target_heading = jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get(l_aim_y), jr.get(l_aim_x)])]))
                    case jr.truth(jr.call(jr.JStr("1"), "equals_1", [jr.call(this, "p_1", [jr.JInt(4)])])) {
                        True -> {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "add_3", [l_layer, l_target_heading, jr.call(this, "n_1", [jr.JInt(3)])])
                        Nil
                    }
                        False -> {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "impulse_4", [l_layer, l_target_heading, jr.call(this, "n_1", [jr.JInt(3)]), jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "util"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                        Nil
                    }
                    }
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TourneVersPos")], fn() {
            Nil
        }),
        #(False, [jr.JStr("RotateTowardPosition")], fn() {
                jr.set(l_dx, jr.as_d(jr.sub(jr.sub(jr.call(this, "n_1", [jr.JInt(1)]), jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "X_0", []))), jr.mul(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JDouble(0.5)))))
                jr.set(l_dy, jr.as_d(jr.sub(jr.sub(jr.call(this, "n_1", [jr.JInt(2)]), jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", []))), jr.mul(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.JDouble(0.5)))))
                case jr.truth(case jr.truth(jr.ne(jr.get(l_dx), jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.ne(jr.get(l_dy), jr.JDouble(0.0)) }) {
                    True -> {
                    let l_destination = jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get(l_dy), jr.get(l_dx)])]))
                    let l_speed = jr.as_d(jr.call_static("Math", "abs_1", [jr.call(this, "n_1", [jr.JInt(3)])]))
                    let l_limit = jr.as_d(case jr.truth(jr.eq(l_speed, jr.JDouble(0.0))) { True -> jr.JInt(180) False -> jr.mul(l_speed, jr.call(jr.get_inherited(this, "GDInstruction", "util"), "TimeDelta_0", [])) })
                    let l_rotation = jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(l_destination, jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", [])), jr.JInt(360)]))
                    let l_angle = jr.as_d(jr.add(jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", []), jr.call_static("Math", "max_2", [jr.neg(l_limit), jr.call_static("Math", "min_2", [l_limit, l_rotation])])))
                    jr.call(jr.get_field(l_layer, "gdObject"), "setAngle_2", [jr.to_s(jr.call_static("Math", "round_1", [l_angle])), l_layer])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")], fn() {
                jr.set(l_setting, case jr.truth(case jr.truth(jr.gt(jr.alen(jr.get_field(this, "parameters")), jr.JInt(2))) { True -> jr.not(jr.call(jr.call(this, "p_1", [jr.JInt(2)]), "isEmpty_0", [])) False -> jr.JBool(False) }) { True -> jr.call(this, "p_1", [jr.JInt(2)]) False -> jr.call(this, "p_1", [jr.JInt(1)]) })
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "setSwitch_2", [l_layer, case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.get(l_setting)])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.get(l_setting)]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("DraggablePhysics::DraggablePhysics::SetMouseButton")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "dragButton_2", [l_layer, jr.call(this, "s_1", [jr.JInt(3)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("DraggablePhysics::DraggablePhysics::ReleaseDrag")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "release_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("DraggablePhysics::DraggablePhysics::SetMaxForce")], fn() {
            Nil
        }),
        #(False, [jr.JStr("DraggablePhysics::DraggablePhysics::SetFrequency")], fn() {
            Nil
        }),
        #(False, [jr.JStr("DraggablePhysics::DraggablePhysics::SetDamping")], fn() {
                jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "physics_0", []), "dragSetting_3", [l_layer, jr.call(jr.get_field(this, "type"), "substring_1", [jr.add(jr.call(jr.get_field(this, "type"), "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))]), jr.call(this, "n_1", [jr.JInt(3)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("FaceForward::FaceForward::SetRotationSpeed")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.concat(jr.concat(jr.JStr("__behavior."), jr.call(this, "p_1", [jr.JInt(1)])), jr.JStr(".RotationSpeed")), jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteSlider::PanelSpriteSlider::SetValue")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "panelControls"), "set_2", [l_layer, jr.call(this, "n_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteSlider::PanelSpriteSlider::Activate")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "enableBehavior_3", [l_layer, jr.JStr("PanelSpriteSlider"), case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(1)])]) }])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Checkbox::Checkbox::SetChecked")], fn() {
                jr.call(jr.call(l_layer, "control_0", []), "setChecked_1", [jr.call(this, "copySetting_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("DraggableSliderControl::DraggableSliderControl::SetValue")], fn() {
                jr.set(l_input_value, jr.as_d(jr.call_static("Math", "min_2", [jr.call(this, "n_1", [jr.JInt(2)]), jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sliderMaximum"), "getOrDefault_2", [l_layer, jr.get_static("Double", "MAX_VALUE")])])))
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sliderValues"), "put_2", [l_layer, jr.get(l_input_value)])
                case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasViewControl_1", [l_layer])) {
                    True -> {
                    jr.call(jr.call(l_layer, "control_0", []), "setValue_1", [jr.get(l_input_value)])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("DraggableSliderControl::DraggableSliderControl::SetValueMax")], fn() {
                {
                    let l_maximum = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sliderMaximum"), "put_2", [l_layer, l_maximum])
                    jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sliderValues"), "put_2", [l_layer, jr.call_static("Math", "min_2", [l_maximum, jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "sliderValues"), "getOrDefault_2", [l_layer, jr.JDouble(0.0)])])])
                    case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasViewControl_1", [l_layer])) {
                        True -> {
                        jr.call(jr.call(l_layer, "control_0", []), "setMaximum_1", [l_maximum])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                    Nil
                }
            Nil
        }),
        #(False, [jr.JStr("BitmapText::SetTint")], fn() {
                jr.call(jr.get_field(l_layer, "bitmapText"), "setTint_1", [jr.call_static("GDInstruction", "tintColor_1", [jr.call(this, "s_1", [jr.JInt(1)])])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("BitmapText::BitmapTextObject::SetText")], fn() {
                jr.call(jr.get_field(l_layer, "bitmapText"), "setText_1", [jr.add(case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.call(jr.get_field(l_layer, "bitmapText"), "text_0", []) False -> jr.JStr("") }, jr.call(this, "s_1", [jr.JInt(2)]))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("BehaviorRemapper::RemapForPlatformer::SetCustom")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "mapControls_6", [l_layer, jr.call(this, "p_1", [jr.JInt(2)]), jr.call(this, "p_1", [jr.JInt(3)]), jr.call(this, "p_1", [jr.JInt(4)]), jr.call(this, "p_1", [jr.JInt(5)]), jr.call(this, "p_1", [jr.JInt(6)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Recolorizer::SpriteRecolorizer::Recolorize")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Recolorizer::PanelSpriteRecolorizer::Recolorize")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Recolorizer::TiledSpriteRecolorizer::Recolorize")], fn() {
                jr.call(this, "recolor_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Recolorizer::SpriteRecolorizer::ResetColor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Recolorizer::PanelSpriteRecolorizer::ResetColor")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Recolorizer::TiledSpriteRecolorizer::ResetColor")], fn() {
                jr.set_field(l_layer, "recolorizer", jr.get_static("GDRecolorizer", "EMPTY"))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ChangeColor")], fn() {
                jr.set(l_tint, jr.as_i(case jr.truth(jr.call(jr.call(this, "p_1", [jr.JInt(1)]), "contains_1", [jr.JStr("RandomColor::")])) { True -> jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "Random_1", [jr.JInt(jr.wrap_i(0xffffff))])) False -> jr.call_static("GDInstruction", "tintColor_1", [jr.call(this, "s_1", [jr.JInt(1)])]) }))
                jr.set_field(jr.get_field(l_layer, "gdObject"), "basicColor", jr.call(jr.get_inherited(this, "GDInstruction", "util"), "createTint_1", [jr.get(l_tint)]))
                jr.call(l_layer, "setBasicColor_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "basicColor")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ResizableCapability::ResizableBehavior::SetWidth")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ResizableCapability::ResizableBehavior::SetHeight")], fn() {
                jr.set(l_change_width, jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("::SetWidth")]))
                jr.set(l_dimension, jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "adjusted_2", [case jr.truth(jr.get(l_change_width)) { True -> jr.get_field(jr.get_field(l_layer, "gdObject"), "width") False -> jr.get_field(jr.get_field(l_layer, "gdObject"), "height") }, jr.JInt(2)])]))])))
                jr.call(jr.get_field(l_layer, "gdObject"), "updateSize_2", [case jr.truth(jr.get(l_change_width)) { True -> jr.get(l_dimension) False -> jr.get_field(jr.get_field(l_layer, "gdObject"), "width") }, case jr.truth(jr.get(l_change_width)) { True -> jr.get_field(jr.get_field(l_layer, "gdObject"), "height") False -> jr.get(l_dimension) }])
                jr.call(l_layer, "updateSize_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("TiledSpriteObject::Width")], fn() {
                jr.call(jr.get_field(l_layer, "gdObject"), "updateSize_2", [jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "round_1", [jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JInt(1)])]))]), jr.get_field(jr.get_field(l_layer, "gdObject"), "height")])
                jr.call(l_layer, "updateSize_0", [])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("OpacityCapability::OpacityBehavior::SetValue")], fn() {
            Nil
        }),
        #(False, [jr.JStr("TiledSpriteObject::SetOpacity")], fn() {
            Nil
        }),
        #(False, [jr.JStr("PanelSpriteButton::PanelSpriteButton::SetOpacity")], fn() {
            Nil
        }),
        #(False, [jr.JStr("BitmapText::BitmapTextObject::SetOpacity")], fn() {
            Nil
        }),
        #(False, [jr.JStr("Opacity")], fn() {
                jr.set(l_operator_index, jr.as_i(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("OpacityCapability::OpacityBehavior::SetValue")])) { True -> jr.JInt(2) False -> jr.JInt(1) }))
                jr.set(l_value, jr.as_d(jr.call(this, "n_1", [jr.add(jr.get(l_operator_index), jr.JInt(1))])))
                jr.set(l_opacity, jr.as_d(jr.JDouble(0.0)))
                {
                jr.switch(jr.call(this, "p_1", [jr.get(l_operator_index)]), [
                #(False, [jr.JStr("+")], fn() {
                        jr.set(l_opacity, jr.add(jr.get_field(jr.get_field(l_layer, "gdObject"), "opacity"), jr.get(l_value)))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("-")], fn() {
                        jr.set(l_opacity, jr.sub(jr.get_field(jr.get_field(l_layer, "gdObject"), "opacity"), jr.get(l_value)))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("*")], fn() {
                        jr.set(l_opacity, jr.mul(jr.get_field(jr.get_field(l_layer, "gdObject"), "opacity"), jr.get(l_value)))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("/")], fn() {
                        jr.set(l_opacity, case jr.truth(jr.eq(jr.get(l_value), jr.JDouble(0.0))) { True -> jr.get_field(jr.get_field(l_layer, "gdObject"), "opacity") False -> jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "opacity"), jr.get(l_value)) })
                        jr.brk("")
                    Nil
                }),
                #(True, [], fn() {
                        jr.set(l_opacity, jr.get(l_value))
                    Nil
                })])
                Nil
                }
                jr.set_field(jr.get_field(l_layer, "gdObject"), "opacity", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), jr.get(l_opacity)])])))
                jr.call(l_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "util"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ScalableCapability::ScalableBehavior::SetValue")], fn() {
                jr.set(l_scale, jr.as_f(jr.to_f(jr.call(this, "adjusted_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "scaleX"), jr.JInt(2)]))))
                jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleX", jr.get(l_scale))
                jr.set_field(jr.get_field(l_layer, "gdObject"), "scaleY", jr.get(l_scale))
                jr.call(l_layer, "setScalable_0", [])
                jr.call(l_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "util"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Rotate")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "rotate_2", [l_layer, jr.mul(jr.call(this, "n_1", [jr.JInt(1)]), jr.call(jr.get_inherited(this, "GDInstruction", "util"), "TimeDelta_0", []))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ChangeDirection")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetAngle")], fn() {
                jr.set(l_delta, jr.as_d(jr.call(this, "n_1", [jr.JInt(2)])))
                jr.set(l_previous, jr.as_s(jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", [])))
                jr.call(jr.get_field(l_layer, "gdObject"), "setAngle_2", [jr.to_s(case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.add(jr.to_d(jr.get(l_previous)), jr.get(l_delta)) False -> case jr.truth(jr.call(jr.JStr("-"), "equals_1", [jr.call(this, "p_1", [jr.JInt(1)])])) { True -> jr.sub(jr.to_d(jr.get(l_previous)), jr.get(l_delta)) False -> jr.get(l_delta) } }), l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Arreter")], fn() {
            Nil
        }),
        #(False, [jr.JStr("ClearForces")], fn() {
                jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "eventForces"), "stop_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetStringObjectVariable")], fn() {
                jr.set(l_prefix, case jr.truth(case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [jr.get_field(l_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(1)])]) False -> jr.JBool(False) }) { True -> jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [jr.get_field(l_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(1)])]), "toString_0", []) False -> jr.JStr("") })
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(1)]), jr.concat(jr.get(l_prefix), jr.call(this, "s_1", [jr.JInt(3)]))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("CancellableDraggable::CancellableDraggable::CancelLastDragging")], fn() {
            Nil
        }),
        #(False, [jr.JStr("CancellableDraggable::CancellableDraggable::CancelLastDraggingS")], fn() {
                case jr.truth(case jr.truth(jr.eq(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", []), jr.JInt(1))) { True -> jr.JBool(True) False -> jr.call(jr.get_inherited(this, "GDInstruction", "state"), "dropped_1", [l_layer]) }) {
                    True -> {
                    let l_milliseconds = jr.as_d(jr.mul(jr.call(this, "n_1", [jr.JInt(2)]), jr.to_d(case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("DraggingS")])) { True -> jr.JInt(1000) False -> jr.JInt(1) })))
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cancelDrag_3", [l_layer, jr.call_static("Math", "round_1", [l_milliseconds]), jr.call(this, "s_1", [jr.JInt(3)])])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Sticker::Sticker::Unstick")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "state"), "unstick_1", [l_layer])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("Sticker::Sticker::Stick")], fn() {
                jr.set(l_bases, jr.new("ArrayList", []))
                jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(2)]), jr.get(l_bases)])
                case jr.truth(jr.not(jr.call(jr.get(l_bases), "isEmpty_0", []))) {
                    True -> {
                    let l_base = jr.cell(jr.call_inherited(this, "GDInstruction", "sourceLayer_1", [jr.get(l_bases)]))
                    case jr.truth(case jr.truth(jr.gt(jr.alen(jr.get_inherited(this, "GDInstruction", "instanceFilters")), jr.JInt(0))) { True -> jr.gt(jr.call(jr.get(l_bases), "size_0", []), jr.JInt(1)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.for_each("", jr.get(l_bases), fn(l_candidate) { {
                            case jr.truth(jr.call_static("GDInstruction", "intersects_2", [l_layer, l_candidate])) {
                                True -> {
                                jr.set(l_base, l_candidate)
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
                    jr.call(jr.get_inherited(this, "GDInstruction", "state"), "stick_2", [l_layer, jr.get(l_base)])
                    Nil
                }
                    False -> Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SetObjectVariableAsBoolean")], fn() {
            Nil
        }),
        #(False, [jr.JStr("SetBooleanObjectVariable")], fn() {
                case jr.truth(jr.call(jr.JStr("Toggle"), "equalsIgnoreCase_1", [jr.call(this, "p_1", [jr.JInt(2)])])) {
                    True -> {
                    jr.call(this, "toggle_2", [jr.get_field(l_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(1)])])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(1)]), case jr.truth(jr.call_static("Boolean", "parseBoolean_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }])
                    Nil
                }
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ToggleObjectVariableAsBoolean")], fn() {
                jr.call(this, "toggle_2", [jr.get_field(l_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(1)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PushStringToObjectVariable")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "pushString_3", [jr.get_field(l_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(1)]), jr.call(this, "s_1", [jr.JInt(2)])])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ObjectVariableRemoveAt")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "resize_5", [jr.get_field(l_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(1)]), jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), jr.JInt(0), jr.JBool(False)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("PushNumberToObjectVariable")], fn() {
                jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "resize_5", [jr.get_field(l_layer, "gdObject"), jr.call(this, "p_1", [jr.JInt(1)]), jr.JInt(0), jr.call(this, "n_1", [jr.JInt(2)]), jr.JBool(True)])
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.set(l_effect, jr.call(this, "s_1", [jr.JInt(1)]))
                case jr.truth(jr.not(jr.call(jr.get_field(l_layer, "gdObject"), "hasEffect_1", [jr.get(l_effect)]))) {
                    True -> {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_effects, jr.call(jr.get_inherited(this, "GDInstruction", "state"), "effects_1", [l_layer]))
                case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("EnableEffect")])) {
                    True -> {
                    jr.call(jr.get(l_effects), "put_2", [jr.get(l_effect), jr.call_static("Boolean", "toString_1", [case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("oui"), "equals_1", [jr.call(this, "p_1", [jr.JInt(2)])]) }])])
                    Nil
                }
                    False -> {
                    jr.call(jr.get(l_effects), "put_2", [jr.concat(jr.concat(jr.get(l_effect), jr.JStr("/")), jr.call(this, "s_1", [jr.JInt(2)])), case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("SetEffectDoubleParameter")])) { True -> jr.call_static("Double", "toString_1", [jr.call(this, "n_1", [jr.JInt(3)])]) False -> jr.call(this, "s_1", [jr.JInt(3)]) }])
                    Nil
                }
                }
                jr.call(this, "applyEffectColor_3", [l_layer, jr.get(l_effect), jr.get(l_effects)])
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m229__tintcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_color] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(jr.call(l_color, "length_0", []), jr.JInt(7))) { True -> jr.call(l_color, "startsWith_1", [jr.JStr("#")]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_i(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.call_static("Integer", "parseInt_2", [jr.call(l_color, "substring_1", [jr.JInt(1)]), jr.JInt(16)]))))
            Nil
        }
            False -> Nil
        }
            let l_first = jr.as_i(jr.call(l_color, "indexOf_1", [jr.JChar(59)]))
            let l_last = jr.as_i(jr.call(l_color, "lastIndexOf_1", [jr.JChar(59)]))
            case jr.truth(case jr.truth(jr.lt(l_first, jr.JInt(1))) { True -> jr.JBool(True) False -> jr.le(l_last, l_first) }) {
            True -> {
            jr.throw(jr.new("NumberFormatException", [l_color]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.call(jr.call_static("BasicColorUtil", "getInstance_0", []), "getARGB_4", [jr.JInt(255), jr.call_static("Integer", "parseInt_1", [jr.call(jr.call(l_color, "substring_2", [jr.JInt(0), l_first]), "trim_0", [])]), jr.call_static("Integer", "parseInt_1", [jr.call(jr.call(l_color, "substring_2", [jr.add(l_first, jr.JInt(1)), l_last]), "trim_0", [])]), jr.call_static("Integer", "parseInt_1", [jr.call(jr.call(l_color, "substring_1", [jr.add(l_last, jr.JInt(1))]), "trim_0", [])])])))
        jr.JNull
    })
}

fn c1_m230__applyeffectcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_effect, l_effects] = jargs
    jr.method(fn() {
            let l_color = jr.call(l_effects, "getOrDefault_2", [jr.concat(l_effect, jr.JStr("/color")), jr.JStr("")])
            case jr.truth(jr.call(jr.JStr("false"), "equals_1", [jr.call(l_effects, "get_1", [l_effect])])) {
            True -> {
            case jr.truth(case jr.truth(jr.call(l_effect, "equals_1", [jr.call(l_effects, "get_1", [jr.JStr("/activeColor")])])) { True -> jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "originalColors"), "containsKey_1", [l_layer]) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(jr.get_field(l_layer, "gdObject"), "basicColor", jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "originalColors"), "remove_1", [l_layer]))
                jr.call(l_layer, "setBasicColor_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "basicColor")])
                jr.call(l_effects, "remove_1", [jr.JStr("/activeColor")])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_color, "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_argb = jr.cell(jr.as_i(jr.JInt(0)))
            jr.try_catch(fn() {
            jr.set(l_argb, jr.as_i(jr.call_static("GDInstruction", "tintColor_1", [l_color])))
            Nil
        }, [#(["NumberFormatException"], fn(l_invalid_color) { {
            jr.ret(jr.JNull)
            Nil
        } })], fn() { Nil })
            case jr.truth(jr.not(jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "originalColors"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "originalColors"), "put_2", [l_layer, jr.get_field(jr.get_field(l_layer, "gdObject"), "basicColor")])
            Nil
        }
            False -> Nil
        }
            jr.call(l_effects, "put_2", [jr.JStr("/activeColor"), l_effect])
            jr.set_field(jr.get_field(l_layer, "gdObject"), "basicColor", jr.call(jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []), "getAndOrCreate_1", [jr.get(l_argb)]))
            jr.call(l_layer, "setBasicColor_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "basicColor")])
        jr.JNull
    })
}

fn c1_m231__clamp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_offset, l_min, l_max, l_size] = jargs
    let l_offset = jr.as_i(l_offset)
    let l_min = jr.as_i(l_min)
    let l_max = jr.as_i(l_max)
    let l_size = jr.as_i(l_size)
    jr.method(fn() {
            case jr.truth(jr.lt(jr.sub(l_max, l_min), l_size)) {
            True -> {
            jr.ret(jr.as_i(jr.add(l_min, jr.div(jr.sub(jr.sub(l_max, l_min), l_size), jr.JInt(2)))))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.call_static("Math", "max_2", [l_min, jr.call_static("Math", "min_2", [l_offset, jr.sub(l_max, l_size)])])))
        jr.JNull
    })
}

fn c1_m232__expressionproperty(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_name] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("ClampCamera"), "equals_1", [jr.get_field(this, "type")])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("SetCameraCenterX"), "equals_1", [jr.get_field(this, "type")]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("SetCameraCenterY"), "equals_1", [jr.get_field(this, "type")]) }) {
            True -> {
            case jr.truth(jr.call(jr.JStr("X"), "equals_1", [l_name])) {
                True -> {
                jr.ret(jr.as_d(jr.to_d(jr.sub(jr.add(jr.call(l_any_type, "X_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [jr.get_field(l_any_type, "gdLayerName")])), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "projectedOrigin_2", [jr.get_field(l_any_type, "gdLayerName"), jr.JBool(True)])))))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.JStr("Y"), "equals_1", [l_name])) {
                True -> {
                jr.ret(jr.as_d(jr.to_d(jr.sub(jr.add(jr.call(l_any_type, "Y_0", []), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [jr.get_field(l_any_type, "gdLayerName")])), jr.call(jr.get_inherited(this, "GDInstruction", "state"), "projectedOrigin_2", [jr.get_field(l_any_type, "gdLayerName"), jr.JBool(False)])))))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call_super("GDInstructionOperands", this, "expressionProperty_2", [l_any_type, l_name])))
        jr.JNull
    })
}

fn c1_m233__pickedviewlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "context"), fn(l_layer) { {
            case jr.truth(case jr.truth(jr.ne(l_layer, jr.JNull)) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "contains_1", [l_layer]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(l_layer)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.JInt(0)]))
        jr.JNull
    })
}

fn c1_m234__clampcamera(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_name = jr.call(this, "s_1", [jr.JInt(5)])
        let l_width = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", []))
        let l_height = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", []))
        let l_zoom = jr.as_d(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraZoom_1", [l_name]))
        let l_visible_width = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.to_d(l_width), l_zoom)]))]))
        let l_visible_height = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.to_d(l_height), l_zoom)]))]))
        let l_dx = jr.as_i(jr.div(jr.sub(l_width, l_visible_width), jr.JInt(2)))
        let l_dy = jr.as_i(jr.div(jr.sub(l_height, l_visible_height), jr.JInt(2)))
        let l_left = jr.as_i(jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(1)])), l_dx))
        let l_top = jr.as_i(jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(2)])), l_dy))
        let l_right = jr.as_i(jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(3)])), l_dx))
        let l_bottom = jr.as_i(jr.sub(jr.to_i(jr.call(this, "n_1", [jr.JInt(4)])), l_dy))
        jr.call(jr.get_inherited(this, "GDInstruction", "state"), "limitFollow_7", [l_name, l_left, l_top, l_right, l_bottom, l_visible_width, l_visible_height])
        jr.call(this, "setCameraOrigin_3", [l_name, jr.call_static("GDInstruction", "clamp_4", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [l_name]), l_left, l_right, l_visible_width]), jr.call_static("GDInstruction", "clamp_4", [jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [l_name]), l_top, l_bottom, l_visible_height])])
    jr.JNull
}

fn c1_m235__movecamera(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_horizontal] = jargs
    jr.method(fn() {
            let l_name = jr.call(this, "s_1", [jr.JInt(3)])
            let l_left = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [l_name]))
            let l_top = jr.as_i(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [l_name]))
            let l_half_size = jr.as_i(jr.div(case jr.truth(l_horizontal) { True -> jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowWidth_0", []) False -> jr.call(jr.get_inherited(this, "GDInstruction", "util"), "SceneWindowHeight_0", []) }, jr.JInt(2)))
            let l_center = jr.as_i(jr.add(case jr.truth(l_horizontal) { True -> l_left False -> l_top }, l_half_size))
            let l_operand = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
            let l_next = jr.cell(jr.as_i(jr.JInt(0)))
            {
        jr.switch(jr.call(this, "p_1", [jr.JInt(1)]), [
        #(False, [jr.JStr("+")], fn() {
                jr.set(l_next, jr.as_i(jr.to_i(jr.add(jr.to_d(l_center), l_operand))))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("-")], fn() {
                jr.set(l_next, jr.as_i(jr.to_i(jr.sub(jr.to_d(l_center), l_operand))))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("*")], fn() {
                jr.set(l_next, jr.as_i(jr.to_i(jr.mul(jr.to_d(l_center), l_operand))))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("/")], fn() {
                case jr.truth(jr.eq(l_operand, jr.JDouble(0.0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_next, jr.as_i(jr.to_i(jr.div(jr.to_d(l_center), l_operand))))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("=")], fn() {
            Nil
        }),
        #(False, [jr.JStr("")], fn() {
                jr.set(l_next, jr.as_i(jr.to_i(l_operand)))
                jr.brk("")
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Camera operator "), jr.call(this, "p_1", [jr.JInt(1)]))]))
            Nil
        })])
        Nil
        }
            case jr.truth(jr.get_field(this, "roomView")) {
            True -> {
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "centerWorldView_3", [l_name, case jr.truth(l_horizontal) { True -> jr.sub(jr.get(l_next), l_half_size) False -> l_left }, case jr.truth(l_horizontal) { True -> l_top False -> jr.sub(jr.get(l_next), l_half_size) }])
            Nil
        }
            False -> {
            jr.call(this, "setCameraOrigin_3", [l_name, case jr.truth(l_horizontal) { True -> jr.sub(jr.get(l_next), l_half_size) False -> l_left }, case jr.truth(l_horizontal) { True -> l_top False -> jr.sub(jr.get(l_next), l_half_size) }])
            Nil
        }
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m236__setcameraorigin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_next_x, l_next_y] = jargs
    let l_next_x = jr.as_i(l_next_x)
    let l_next_y = jr.as_i(l_next_y)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "hasPhysics_0", [])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "platforms"), "hasBodies_0", []) }) {
            True -> {
            jr.call(jr.get_inherited(this, "GDInstruction", "state"), "centerWorldView_3", [l_name, l_next_x, l_next_y])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_delta_x = jr.as_i(jr.sub(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraLeft_1", [l_name]), l_next_x))
            let l_delta_y = jr.as_i(jr.sub(jr.call(jr.get_inherited(this, "GDInstruction", "state"), "cameraTop_1", [l_name]), l_next_y))
            case jr.truth(case jr.truth(jr.eq(l_delta_x, jr.JInt(0))) { True -> jr.eq(l_delta_y, jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_manager = jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "layerManager")
            case jr.truth(jr.ne(l_manager, jr.JNull)) {
            True -> {
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_manager, "getSize_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.instance_of(jr.call(l_manager, "getLayerAt_1", [jr.get(l_i)]), "GDGameLayer")) {
                    True -> {
                    let l_layer = jr.call(l_manager, "getLayerAt_1", [jr.get(l_i)])
                    case jr.truth(jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")])) {
                        True -> {
                        jr.call(l_layer, "setPosition_3", [jr.add(jr.call(l_layer, "getXP_0", []), l_delta_x), jr.add(jr.call(l_layer, "getYP_0", []), l_delta_y), jr.call(l_layer, "getZP_0", [])])
                        jr.call(l_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_inherited(this, "GDInstruction", "util"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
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
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraX"), "put_2", [l_name, l_next_x])
            jr.call(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "cameraY"), "put_2", [l_name, l_next_y])
        jr.JNull
    })
}

fn c1_m237__hit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_dx, l_dy, l_left, l_top, l_right, l_bottom, l_far] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_dx = jr.as_d(l_dx)
    let l_dy = jr.as_d(l_dy)
    let l_left = jr.as_d(l_left)
    let l_top = jr.as_d(l_top)
    let l_right = jr.as_d(l_right)
    let l_bottom = jr.as_d(l_bottom)
    jr.method(fn() {
            let l_enter = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_exit = jr.cell(jr.as_d(jr.JDouble(1.0)))
            case jr.truth(jr.eq(l_dx, jr.JDouble(0.0))) {
            True -> {
            case jr.truth(case jr.truth(jr.lt(l_x, l_left)) { True -> jr.JBool(True) False -> jr.gt(l_x, l_right) }) {
                True -> {
                jr.ret(jr.as_d(jr.get_static("Double", "NaN")))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            jr.set(l_enter, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_enter), jr.div(jr.sub(case jr.truth(jr.gt(l_dx, jr.JDouble(0.0))) { True -> l_left False -> l_right }, l_x), l_dx)])))
            jr.set(l_exit, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_exit), jr.div(jr.sub(case jr.truth(jr.gt(l_dx, jr.JDouble(0.0))) { True -> l_right False -> l_left }, l_x), l_dx)])))
            Nil
        }
        }
            case jr.truth(jr.eq(l_dy, jr.JDouble(0.0))) {
            True -> {
            case jr.truth(case jr.truth(jr.lt(l_y, l_top)) { True -> jr.JBool(True) False -> jr.gt(l_y, l_bottom) }) {
                True -> {
                jr.ret(jr.as_d(jr.get_static("Double", "NaN")))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            jr.set(l_enter, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_enter), jr.div(jr.sub(case jr.truth(jr.gt(l_dy, jr.JDouble(0.0))) { True -> l_top False -> l_bottom }, l_y), l_dy)])))
            jr.set(l_exit, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_exit), jr.div(jr.sub(case jr.truth(jr.gt(l_dy, jr.JDouble(0.0))) { True -> l_bottom False -> l_top }, l_y), l_dy)])))
            Nil
        }
        }
            jr.ret(jr.as_d(case jr.truth(jr.gt(jr.get(l_enter), jr.get(l_exit))) { True -> jr.get_static("Double", "NaN") False -> case jr.truth(l_far) { True -> jr.get(l_exit) False -> jr.get(l_enter) } }))
        jr.JNull
    })
}

fn c1_m238__boxhit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_distance, l_left, l_top, l_right, l_bottom, l_z, l_depth] = jargs
    let l_distance = jr.as_d(l_distance)
    let l_left = jr.as_d(l_left)
    let l_top = jr.as_d(l_top)
    let l_right = jr.as_d(l_right)
    let l_bottom = jr.as_d(l_bottom)
    let l_z = jr.as_d(l_z)
    let l_depth = jr.as_d(l_depth)
    jr.method(fn() {
            let l_dx = jr.as_d(jr.mul(jr.get_field(l_state, "rayDX"), l_distance))
            let l_dy = jr.as_d(jr.mul(jr.get_field(l_state, "rayDY"), l_distance))
            let l_entry = jr.cell(jr.as_d(jr.call_static("GDInstruction", "hit_9", [jr.get_field(l_state, "rayX"), jr.get_field(l_state, "rayY"), l_dx, l_dy, l_left, l_top, l_right, l_bottom, jr.JBool(False)])))
            let l_exit = jr.cell(jr.as_d(jr.call_static("GDInstruction", "hit_9", [jr.get_field(l_state, "rayX"), jr.get_field(l_state, "rayY"), l_dx, l_dy, l_left, l_top, l_right, l_bottom, jr.JBool(True)])))
            let l_dz = jr.as_d(jr.mul(jr.get_field(l_state, "rayDZ"), l_distance))
            case jr.truth(jr.eq(l_dz, jr.JDouble(0.0))) {
            True -> {
            case jr.truth(case jr.truth(jr.lt(jr.get_field(l_state, "rayZ"), l_z)) { True -> jr.JBool(True) False -> jr.gt(jr.get_field(l_state, "rayZ"), jr.add(l_z, l_depth)) }) {
                True -> {
                jr.ret(jr.as_d(jr.get_static("Double", "NaN")))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            jr.set(l_entry, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_entry), jr.div(jr.sub(case jr.truth(jr.gt(l_dz, jr.JDouble(0.0))) { True -> l_z False -> jr.add(l_z, l_depth) }, jr.get_field(l_state, "rayZ")), l_dz)])))
            jr.set(l_exit, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_exit), jr.div(jr.sub(case jr.truth(jr.gt(l_dz, jr.JDouble(0.0))) { True -> jr.add(l_z, l_depth) False -> l_z }, jr.get_field(l_state, "rayZ")), l_dz)])))
            Nil
        }
        }
            jr.ret(jr.as_d(case jr.truth(jr.le(jr.get(l_entry), jr.get(l_exit))) { True -> jr.mul(jr.get(l_entry), l_distance) False -> jr.get_static("Double", "NaN") }))
        jr.JNull
    })
}

fn c1_m239__castviewray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "hasViewRay"))) {
            True -> {
            jr.throw(jr.new("IllegalStateException", [jr.JStr("Camera view ray unavailable")]))
            Nil
        }
            False -> Nil
        }
            let l_range = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
            case jr.truth(jr.not(jr.gt(l_range, jr.JDouble(0.0)))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call_inherited(this, "GDInstruction", "collect_2", [jr.call(this, "p_1", [jr.JInt(1)]), jr.get_inherited(this, "GDInstruction", "selection")])
            let l_best = jr.cell(jr.as_i(jr.JInt(-1)))
            let l_nearest = jr.cell(jr.as_d(jr.get_static("Double", "POSITIVE_INFINITY")))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get(l_index)])
            case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_any_type = jr.get_field(l_layer, "gdObject")
            case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "has_2", [l_any_type, jr.JStr("ProjectionDepth")]))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_z = jr.as_d(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_any_type, jr.JStr("ProjectionZ")]), "doubleValue_0", []))
            let l_depth = jr.as_d(jr.call(jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "get_2", [l_any_type, jr.JStr("ProjectionDepth")]), "doubleValue_0", []))
            let l_hit = jr.as_d(jr.call_static("GDInstruction", "boxHit_8", [jr.get_inherited(this, "GDInstruction", "state"), l_range, jr.call(l_any_type, "X_0", []), jr.call(l_any_type, "Y_0", []), jr.call(l_any_type, "X2_0", []), jr.call(l_any_type, "Y2_0", []), l_z, l_depth]))
            case jr.truth(jr.lt(l_hit, jr.get(l_nearest))) {
                True -> {
                jr.set(l_nearest, jr.as_d(l_hit))
                jr.set(l_best, jr.as_i(jr.get(l_index)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            case jr.truth(jr.lt(jr.get(l_best), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "intersectionX", jr.as_d(jr.add(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "rayX"), jr.mul(jr.get(l_nearest), jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "rayDX")))))
            jr.set_field(jr.get_inherited(this, "GDInstruction", "state"), "intersectionY", jr.as_d(jr.add(jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "rayY"), jr.mul(jr.get(l_nearest), jr.get_field(jr.get_inherited(this, "GDInstruction", "state"), "rayDY")))))
            jr.call(this, "pick_2", [l_picked, jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get(l_best)])])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m243__withraymask(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_animation, l_polygons] = jargs
    let l_animation = jr.as_i(l_animation)
        let l_masks = jr.new_array("L", 1, [jr.add(jr.alen(jr.get_field(this, "rayMasks")), jr.JInt(1))])
        jr.call_static("System", "arraycopy_5", [jr.get_field(this, "rayMasks"), jr.JInt(0), l_masks, jr.JInt(0), jr.alen(jr.get_field(this, "rayMasks"))])
        jr.aset(l_masks, jr.alen(jr.get_field(this, "rayMasks")), jr.new("GDInstruction$RayMask", [l_name, l_animation, l_polygons]))
        jr.set_field(this, "rayMasks", l_masks)
    this
}

fn c1_m244__hitpolygon(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_points, l_x, l_y, l_dx, l_dy, l_far] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_dx = jr.as_d(l_dx)
    let l_dy = jr.as_d(l_dy)
        let l_best = jr.cell(jr.as_d(jr.get_static("Double", "NaN")))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.alen(l_points)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
            let l_next = jr.as_i(jr.rem(jr.add(jr.get(l_i), jr.JInt(2)), jr.alen(l_points)))
            let l_edge_x = jr.as_d(jr.sub(jr.aget(l_points, l_next), jr.aget(l_points, jr.get(l_i))))
            let l_edge_y = jr.as_d(jr.sub(jr.aget(l_points, jr.add(l_next, jr.JInt(1))), jr.aget(l_points, jr.add(jr.get(l_i), jr.JInt(1)))))
            let l_cross = jr.as_d(jr.sub(jr.mul(l_dx, l_edge_y), jr.mul(l_dy, l_edge_x)))
            case jr.truth(jr.lt(jr.call_static("Math", "abs_1", [l_cross]), jr.JDouble(1.0e-10))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_px = jr.as_d(jr.sub(jr.aget(l_points, jr.get(l_i)), l_x))
            let l_py = jr.as_d(jr.sub(jr.aget(l_points, jr.add(jr.get(l_i), jr.JInt(1))), l_y))
            let l_t = jr.as_d(jr.div(jr.sub(jr.mul(l_px, l_edge_y), jr.mul(l_py, l_edge_x)), l_cross))
            let l_u = jr.as_d(jr.div(jr.sub(jr.mul(l_px, l_dy), jr.mul(l_py, l_dx)), l_cross))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_u, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.gt(l_u, jr.JDouble(1.0)) }) { True -> jr.JBool(True) False -> jr.lt(l_t, jr.JDouble(0.0)) }) { True -> jr.JBool(True) False -> jr.gt(l_t, jr.JDouble(1.0)) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.call_static("Double", "isNaN_1", [jr.get(l_best)])) { True -> jr.JBool(True) False -> case jr.truth(l_far) { True -> jr.gt(l_t, jr.get(l_best)) False -> jr.lt(l_t, jr.get(l_best)) } }) {
                True -> {
                jr.set(l_best, jr.as_d(l_t))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.as_d(jr.get(l_best))
}

fn c1_m245__spritehit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_x, l_y, l_dx, l_dy, l_far] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_dx = jr.as_d(l_dx)
    let l_dy = jr.as_d(l_dy)
    jr.method(fn() {
            jr.for_each("", jr.get_field(this, "rayMasks"), fn(l_mask) { {
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(l_mask, "name"), "equals_1", [jr.get_field(l_any_type, "name")]))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_mask, "animation"), jr.get_field(l_any_type, "animation")) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.eq(jr.get_field(l_any_type, "scaleX"), jr.JFloat(0.0))) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(l_any_type, "scaleY"), jr.JFloat(0.0)) }) {
                True -> {
                jr.ret(jr.as_d(jr.get_static("Double", "NaN")))
                Nil
            }
                False -> Nil
            }
            let l_origin_x = jr.as_d(jr.to_d(case jr.truth(jr.lt(jr.get_field(l_any_type, "scaleX"), jr.JFloat(0.0))) { True -> jr.call(l_any_type, "X2_0", []) False -> jr.call(l_any_type, "X_0", []) }))
            let l_origin_y = jr.as_d(jr.to_d(case jr.truth(jr.lt(jr.get_field(l_any_type, "scaleY"), jr.JFloat(0.0))) { True -> jr.call(l_any_type, "Y2_0", []) False -> jr.call(l_any_type, "Y_0", []) }))
            let l_best = jr.cell(jr.as_d(jr.get_static("Double", "NaN")))
            jr.for_each_simple(jr.get_field(l_mask, "polygons"), fn(l_polygon) { {
                let l_t = jr.as_d(jr.call_static("GDInstruction", "hitPolygon_6", [l_polygon, jr.div(jr.sub(l_x, l_origin_x), jr.to_d(jr.get_field(l_any_type, "scaleX"))), jr.div(jr.sub(l_y, l_origin_y), jr.to_d(jr.get_field(l_any_type, "scaleY"))), jr.div(l_dx, jr.to_d(jr.get_field(l_any_type, "scaleX"))), jr.div(l_dy, jr.to_d(jr.get_field(l_any_type, "scaleY"))), l_far]))
                case jr.truth(case jr.truth(jr.call_static("Double", "isNaN_1", [jr.get(l_best)])) { True -> jr.JBool(True) False -> case jr.truth(l_far) { True -> jr.gt(l_t, jr.get(l_best)) False -> jr.lt(l_t, jr.get(l_best)) } }) {
                    True -> {
                    jr.set(l_best, jr.as_d(l_t))
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            jr.ret(jr.as_d(jr.get(l_best)))
            Nil
        } })
            jr.ret(jr.as_d(jr.call_static("GDInstruction", "hit_9", [l_x, l_y, l_dx, l_dy, jr.call(l_any_type, "X_0", []), jr.call(l_any_type, "Y_0", []), jr.call(l_any_type, "X2_0", []), jr.call(l_any_type, "Y2_0", []), l_far])))
        jr.JNull
    })
}

fn c1_m246__raycast(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picked] = jargs
    jr.method(fn() {
            let l_x = jr.as_d(jr.call(this, "n_1", [jr.JInt(1)]))
            let l_y = jr.as_d(jr.call(this, "n_1", [jr.JInt(2)]))
            let l_polar = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Raycast")])
            let l_first = jr.as_d(jr.call(this, "n_1", [jr.JInt(3)]))
            let l_second = jr.as_d(jr.call(this, "n_1", [jr.JInt(4)]))
            let l_dx = jr.as_d(case jr.truth(l_polar) { True -> jr.mul(jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [l_first])]), l_second) False -> jr.sub(l_first, l_x) })
            let l_dy = jr.as_d(case jr.truth(l_polar) { True -> jr.mul(jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [l_first])]), l_second) False -> jr.sub(l_second, l_y) })
            let l_far = jr.get_field(this, "inverted")
            let l_best = jr.cell(jr.as_d(jr.to_d(case jr.truth(l_far) { True -> jr.JInt(-1) False -> jr.JInt(2) })))
            let l_found = jr.cell(jr.as_i(jr.JInt(-1)))
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_any_type = jr.get_field(jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get(l_i)]), "gdObject")
            let l_radians = jr.as_d(jr.call_static("Math", "toRadians_1", [case jr.truth(l_polar) { True -> jr.call(l_any_type, "Angle_0", []) False -> jr.JInt(0) }]))
            let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [l_radians]))
            let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [l_radians]))
            let l_ox = jr.as_d(jr.sub(jr.add(l_x, jr.mul(jr.get_field(this, "originX"), jr.call_static("Math", "abs_1", [jr.get_field(l_any_type, "scaleX")]))), jr.call(l_any_type, "CenterX_0", [])))
            let l_oy = jr.as_d(jr.sub(jr.add(l_y, jr.mul(jr.get_field(this, "originY"), jr.call_static("Math", "abs_1", [jr.get_field(l_any_type, "scaleY")]))), jr.call(l_any_type, "CenterY_0", [])))
            let l_fraction = jr.as_d(jr.call(this, "spriteHit_6", [l_any_type, jr.add(jr.add(jr.to_d(jr.call(l_any_type, "CenterX_0", [])), jr.mul(l_ox, l_cos)), jr.mul(l_oy, l_sin)), jr.sub(jr.add(jr.to_d(jr.call(l_any_type, "CenterY_0", [])), jr.mul(l_oy, l_cos)), jr.mul(l_ox, l_sin)), jr.add(jr.mul(l_dx, l_cos), jr.mul(l_dy, l_sin)), jr.sub(jr.mul(l_dy, l_cos), jr.mul(l_dx, l_sin)), l_far]))
            case jr.truth(case jr.truth(l_far) { True -> jr.ge(l_fraction, jr.get(l_best)) False -> jr.le(l_fraction, jr.get(l_best)) }) {
                True -> {
                jr.set(l_best, jr.as_d(l_fraction))
                jr.set(l_found, jr.as_i(jr.get(l_i)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            case jr.truth(jr.lt(jr.get(l_found), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.call(this, "p_1", [jr.JInt(5)]), jr.add(l_x, jr.mul(jr.get(l_best), l_dx))])
            jr.call(jr.get_inherited(this, "GDInstruction", "variables"), "set_3", [jr.get_inherited(this, "GDInstruction", "scene"), jr.call(this, "p_1", [jr.JInt(6)]), jr.add(l_y, jr.mul(jr.get(l_best), l_dy))])
            case jr.truth(jr.ge(jr.get_field(this, "resultNode"), jr.JInt(0))) {
            True -> {
            let l_hits = jr.call(jr.get_inherited(this, "GDInstruction", "state"), "picks_1", [jr.get_field(this, "resultNode")])
            jr.for_each_simple(jr.get_inherited(this, "GDInstruction", "selection"), fn(l_target) { {
                jr.call(l_hits, "consider_1", [l_target])
                Nil
            } })
            jr.call(l_hits, "include_1", [jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get(l_found)])])
            Nil
        }
            False -> Nil
        }
            jr.call(this, "pick_2", [l_picked, jr.call(jr.get_inherited(this, "GDInstruction", "selection"), "get_1", [jr.get(l_found)])])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_channels, l_type, l_inverted, l_parameters] = jargs
        jr.super_init("GDInstructionOperands", this, [l_scene, l_game])
        c1_jfields(this)
        jr.set_field(this, "type", l_type)
        case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("DialogueTree::KeyPressed"), "equals_1", [l_type])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("DialogueTree::KeyReleased"), "equals_1", [l_type]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("KeyFromTextPressed"), "equals_1", [l_type]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("KeyFromTextReleased"), "equals_1", [l_type]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("AnyKeyPressed"), "equals_1", [l_type]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("AnyKeyReleased"), "equals_1", [l_type]) }) {
            True -> {
            jr.call_static("GDGameInputProcessor", "registerLetterInput_1", [l_scene])
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "inverted", l_inverted)
        jr.set_field(this, "channels", l_channels)
        jr.set_field(this, "parameters", l_parameters)
    this
}

fn c1_methods_1(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("withDungeonObject_3", ["String", "String", "GDExtensionObjectList"], False, c1_m12__withdungeonobject), 
            jr.Method("withRecolorFrames_1", ["StringArrArr"], False, c1_m18__withrecolorframes), 
            jr.Method("recolor_1", ["GDGameLayer"], False, c1_m19__recolor), 
            jr.Method("withSliceSource_2", ["String", "String"], False, c1_m20__withslicesource), 
            jr.Method("sliceObjects_1", ["GDGameLayerArr"], False, c1_m21__sliceobjects), 
            jr.Method("withNamedObject_2", ["String", "GDExtensionObjectList"], False, c1_m22__withnamedobject), 
            jr.Method("withMaskAnchor_2", ["double", "double"], False, c1_m26__withmaskanchor), 
            jr.Method("withCreateSource_1", ["GDGameLayerArr"], False, c1_m30__withcreatesource), 
            jr.Method("withCollisionActionContext_2", ["GDGameLayerArr", "int"], False, c1_m31__withcollisionactioncontext), 
            jr.Method("withCollisionTargets_2", ["int", "GDGameLayerArr"], False, c1_m32__withcollisiontargets), 
            jr.Method("withChoices_2", ["String", "intArr"], False, c1_m35__withchoices), 
            jr.Method("withDrawingStyle_0", [], False, c1_m39__withdrawingstyle), 
            jr.Method("withSelectionBox_2", ["GDExtensionObjectList", "int"], False, c1_m40__withselectionbox), 
            jr.Method("gridCell_0", [], False, c1_m41__gridcell), 
            jr.Method("withMotionSetting_1", ["double"], False, c1_m44__withmotionsetting), 
            jr.Method("withRoomView_0", [], False, c1_m46__withroomview), 
            jr.Method("withFloodTiles_1", ["GDExtensionObjectList"], False, c1_m47__withfloodtiles), 
            jr.Method("withBubbleText_2", ["GDExtensionObjectList", "String"], False, c1_m51__withbubbletext), 
            jr.Method("withBubbleColor_2", ["String", "String"], False, c1_m52__withbubblecolor), 
            jr.Method("bubbleString_1", ["int"], False, c1_m53__bubblestring), 
            jr.Method("withSatellite_1", ["GDExtensionObjectList"], False, c1_m54__withsatellite), 
            jr.Method("withOrbit_8", ["double", "double", "double", "double", "double", "double", "double", "boolean"], False, c1_m55__withorbit), 
            jr.Method("orbit_1", ["GDGameLayer"], False, c1_m56__orbit), 
            jr.Method("withJoystick_1", ["GDExtensionObjectList"], False, c1_m57__withjoystick), 
            jr.Method("withPoint_2", ["int", "int"], False, c1_m58__withpoint), 
            jr.Method("withInstanceFilters_2", ["int", "intArr"], False, c1_m60__withinstancefilters), 
            jr.Method("withPositionFilter_5", ["String", "boolean", "String", "String", "boolean"], False, c1_m61__withpositionfilter), 
            jr.Method("parameterCount_0", [], False, c1_m62__parametercount), 
            jr.Method("p_1", ["int"], False, c1_m63__p), 
            jr.Method("n_1", ["int"], False, c1_m64__n), 
            jr.Method("s_1", ["int"], False, c1_m65__s), 
            jr.Method("executeAwaited_1", ["GDNodeArr"], False, c1_m66__executeawaited), 
            jr.Method("execute_0", [], False, c1_m67__execute), 
            jr.Method("executeIndex_1", ["int"], False, c1_m68__executeindex), 
            jr.Method("executePicked_1", ["GDGameLayerArr"], False, c1_m69__executepicked), 
            jr.Method("executeLinkSource_2", ["GDGameLayerArr", "int"], False, c1_m70__executelinksource), 
            jr.Method("linkCreated_2", ["GDGameLayer", "GDGameLayer"], False, c1_m71__linkcreated), 
            jr.Method("scaleCreatedText_1", ["GDGameLayerArr"], False, c1_m72__scalecreatedtext), 
            jr.Method("executeExtension_5", ["StringArr", "ObjectArr", "intArr", "longArr", "floatArr"], False, c1_m73__executeextension), 
            jr.Method("storagePicked_2", ["Object", "GDGameLayerArr"], False, c1_m74__storagepicked), 
            jr.Method("storageExists_1", ["Object"], False, c1_m75__storageexists), 
            jr.Method("withSavedVariable_2", ["String", "boolean"], False, c1_m78__withsavedvariable), 
            jr.Method("withSavedSprite_4", ["String", "GDExtensionObjectList", "boolean", "String"], False, c1_m79__withsavedsprite), 
            jr.Method("storage_1", ["AbeClientInformationInterface"], False, c1_m80__storage), 
            jr.Method("storageJson_1", ["Object"], False, c1_m81__storagejson), 
            jr.Method("readNumber_2", ["JSONObject", "String"], False, c1_m82__readnumber), 
            jr.Method("copyValue_1", ["Object"], True, c1_m83__copyvalue), 
            jr.Method("copyToArgument_2", ["String", "String"], False, c1_m84__copytoargument), 
            jr.Method("adjusted_1", ["double"], False, c1_m85__adjusted), 
            jr.Method("adjusted_2", ["double", "int"], False, c1_m86__adjusted), 
            jr.Method("adjustAudioChannel_0", [], False, c1_m87__adjustaudiochannel), 
            jr.Method("toggle_2", ["Object", "String"], False, c1_m88__toggle), 
            jr.Method("matches_2", ["double", "int"], False, c1_m89__matches), 
            jr.Method("readStructure_2", ["Object", "JSONObject"], False, c1_m90__readstructure), 
            jr.Method("jsonValue_1", ["Object"], False, c1_m91__jsonvalue), 
            jr.Method("followGroup_0", [], False, c1_m92__followgroup), 
            jr.Method("copyView_0", [], False, c1_m93__copyview), 
            jr.Method("copySetting_1", ["int"], False, c1_m94__copysetting), 
            jr.Method("travel_2", ["int", "GDGameLayerArr"], False, c1_m95__travel), 
            jr.Method("sourceLayerForTravel_1", ["GDGameLayerArr"], False, c1_m96__sourcelayerfortravel), 
            jr.Method("withSceneCondition_2", ["GDNode", "int"], False, c1_m98__withscenecondition), 
            jr.Method("evaluateSceneCondition_2", ["int", "GDGameLayerArr"], False, c1_m99__evaluatescenecondition), 
            jr.Method("withSettingsClient_1", ["AbeClientInformationInterface"], False, c1_m100__withsettingsclient), 
            jr.Method("withFloatingLabel_2", ["double", "double"], False, c1_m103__withfloatinglabel), ..c1_methods_2(tail)]
}

fn c1_methods_2(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("afterDirectoryCreation_1", ["String"], False, c1_m105__afterdirectorycreation), 
            jr.Method("transition_1", ["boolean"], False, c1_m106__transition), 
            jr.Method("dialogueBox_0", [], False, c1_m107__dialoguebox), 
            jr.Method("withGamepadTester_5", ["StringArrArr", "int", "int", "int", "int"], False, c1_m114__withgamepadtester), 
            jr.Method("weaponHud_0", [], False, c1_m115__weaponhud), 
            jr.Method("upgradePicker_0", [], False, c1_m116__upgradepicker), 
            jr.Method("inventory_0", [], False, c1_m117__inventory), 
            jr.Method("dialog_0", [], False, c1_m118__dialog), 
            jr.Method("withAbsorptionSlots_2", ["int", "int"], False, c1_m121__withabsorptionslots), 
            jr.Method("execute_2", ["int", "GDGameLayerArr"], False, c1_m122__execute), 
            jr.Method("withNumberFilter_4", ["String", "String", "String", "boolean"], False, c1_m124__withnumberfilter), 
            jr.Method("matchesNumbers_1", ["GDObject"], False, c1_m125__matchesnumbers), 
            jr.Method("withStringFilter_4", ["String", "String", "String", "boolean"], False, c1_m127__withstringfilter), 
            jr.Method("withCaptionFilter_3", ["String", "String", "boolean"], False, c1_m129__withcaptionfilter), 
            jr.Method("matchesCaptions_1", ["GDGameLayer"], False, c1_m130__matchescaptions), 
            jr.Method("matchesStrings_1", ["GDObject"], False, c1_m131__matchesstrings), 
            jr.Method("withAccumulatedForce_0", [], False, c1_m137__withaccumulatedforce), 
            jr.Method("withBehaviorAction_2", ["GDNode", "StringArr"], False, c1_m138__withbehavioraction), 
            jr.Method("withHealthDefaults_2", ["String", "String"], False, c1_m141__withhealthdefaults), 
            jr.Method("withSwipe_2", ["double", "double"], False, c1_m144__withswipe), 
            jr.Method("withBehaviorExpression_2", ["String", "GDNode"], False, c1_m145__withbehaviorexpression), 
            jr.Method("behaviorValue_3", ["GDGameLayer", "String", "String"], False, c1_m146__behaviorvalue), 
            jr.Method("withButtonFilter_2", ["String", "boolean"], False, c1_m150__withbuttonfilter), 
            jr.Method("buttonMatches_2", ["GDGameLayer", "String"], False, c1_m151__buttonmatches), 
            jr.Method("withPointerSelection_1", ["String"], False, c1_m152__withpointerselection), 
            jr.Method("withCollisionOrigin_2", ["double", "double"], False, c1_m155__withcollisionorigin), 
            jr.Method("withPointerSource_0", [], False, c1_m156__withpointersource), 
            jr.Method("withPointerFilter_0", [], False, c1_m157__withpointerfilter), 
            jr.Method("withCreatedMarchingField_2", ["int", "int"], False, c1_m162__withcreatedmarchingfield), 
            jr.Method("withNewestStackMember_0", [], False, c1_m164__withneweststackmember), 
            jr.Method("withCreatedOrbitTarget_0", [], False, c1_m165__withcreatedorbittarget), 
            jr.Method("withNewestInstance_0", [], False, c1_m166__withnewestinstance), 
            jr.Method("withPlatformCollisionSelection_0", [], False, c1_m168__withplatformcollisionselection), 
            jr.Method("withIteratedCollisionTarget_0", [], False, c1_m171__withiteratedcollisiontarget), 
            jr.Method("withCollisionSlot_1", ["int"], False, c1_m172__withcollisionslot), 
            jr.Method("tileOverlap_5", ["GDGameLayer", "double", "double", "double", "double"], True, c1_m173__tileoverlap), 
            jr.Method("intersectsTiles_2", ["GDGameLayer", "GDGameLayer"], True, c1_m174__intersectstiles), 
            jr.Method("orbitContact_3", ["GDObject", "GDObject", "doubleArr"], True, c1_m176__orbitcontact), 
            jr.Method("fieldContact_3", ["GDMarchingField", "GDGameLayer", "doubleArr"], True, c1_m177__fieldcontact), 
            jr.Method("intersects_2", ["GDGameLayer", "GDGameLayer"], True, c1_m178__intersects), 
            jr.Method("restrictLinkSource_2", ["ArrayList", "GDGameLayer"], True, c1_m184__restrictlinksource), 
            jr.Method("followRectangleBorder_1", ["GDGameLayerArr"], False, c1_m185__followrectangleborder), 
            jr.Method("withUnlinkOnDelete_0", [], False, c1_m187__withunlinkondelete), 
            jr.Method("unlinkAll_1", ["GDGameLayer"], True, c1_m188__unlinkall), 
            jr.Method("link_2", ["GDGameLayer", "GDGameLayer"], True, c1_m189__link), 
            jr.Method("bombCoordinate_1", ["int"], True, c1_m193__bombcoordinate), 
            jr.Method("canPutBomb_1", ["GDGameLayer"], False, c1_m194__canputbomb), 
            jr.Method("putBomb_1", ["GDGameLayer"], False, c1_m195__putbomb), 
            jr.Method("bombContact_2", ["GDGameLayer", "boolean"], False, c1_m196__bombcontact), 
            jr.Method("calculateGridNeighbors_0", [], False, c1_m197__calculategridneighbors), 
            jr.Method("linkHexagonalNeighbors_1", ["GDGameLayerArr"], False, c1_m198__linkhexagonalneighbors), 
            jr.Method("linkPoint_3", ["GDGameLayer", "double", "double"], False, c1_m199__linkpoint), 
            jr.Method("canReach_1", ["GDGameLayerArr"], False, c1_m200__canreach), 
            jr.Method("withCollisionPair_2", ["int", "boolean"], False, c1_m201__withcollisionpair), 
            jr.Method("selectPhysicsPairs_0", [], False, c1_m202__selectphysicspairs), 
            jr.Method("selectPair_0", [], False, c1_m203__selectpair), 
            jr.Method("saveActionPair_2", ["GDGameLayer", "GDGameLayer"], False, c1_m204__saveactionpair), 
            jr.Method("filteredContact_2", ["GDGameLayer", "GDGameLayer"], False, c1_m205__filteredcontact), 
            jr.Method("collisionSelection_1", ["GDGameLayerArr"], False, c1_m206__collisionselection), 
            jr.Method("colliding_1", ["GDGameLayerArr"], False, c1_m207__colliding), 
            jr.Method("dragCamera_0", [], False, c1_m211__dragcamera), 
            jr.Method("withDistanceTargets_1", ["int"], False, c1_m213__withdistancetargets), 
            jr.Method("selectDistanceTargets_0", [], False, c1_m214__selectdistancetargets), 
            jr.Method("withNearestNode_1", ["int"], False, c1_m215__withnearestnode), ..c1_methods_3(tail)]
}

fn c1_methods_3(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("withObjectSlot_1", ["int"], False, c1_m216__withobjectslot), 
            jr.Method("pick_2", ["GDGameLayerArr", "GDGameLayer"], False, c1_m217__pick), 
            jr.Method("objects_3", ["String", "int", "GDGameLayerArr"], False, c1_m218__objects), 
            jr.Method("test_1", ["GDGameLayer"], False, c1_m219__test), 
            jr.Method("around_3", ["double", "double", "double"], True, c1_m220__around), 
            jr.Method("centerPosition_3", ["int", "int", "int"], False, c1_m221__centerposition), 
            jr.Method("reflect_1", ["GDExtensionObjectList"], False, c1_m222__reflect), 
            jr.Method("bounce_1", ["GDGameLayer"], False, c1_m223__bounce), 
            jr.Method("speedValue_2", ["double", "int"], False, c1_m224__speedvalue), 
            jr.Method("spawn_3", ["int", "GDGameLayerArr", "GDExtensionObjectList"], False, c1_m226__spawn), 
            jr.Method("moveStackRange_5", ["ArrayList", "int", "ArrayList", "int", "int"], True, c1_m227__movestackrange), 
            jr.Method("change_1", ["GDGameLayer"], False, c1_m228__change), 
            jr.Method("tintColor_1", ["String"], True, c1_m229__tintcolor), 
            jr.Method("applyEffectColor_3", ["GDGameLayer", "String", "HashMap"], False, c1_m230__applyeffectcolor), 
            jr.Method("clamp_4", ["int", "int", "int", "int"], True, c1_m231__clamp), 
            jr.Method("expressionProperty_2", ["GDObject", "String"], False, c1_m232__expressionproperty), 
            jr.Method("pickedViewLayer_0", [], False, c1_m233__pickedviewlayer), 
            jr.Method("clampCamera_0", [], False, c1_m234__clampcamera), 
            jr.Method("moveCamera_1", ["boolean"], False, c1_m235__movecamera), 
            jr.Method("setCameraOrigin_3", ["String", "int", "int"], False, c1_m236__setcameraorigin), 
            jr.Method("hit_9", ["double", "double", "double", "double", "double", "double", "double", "double", "boolean"], True, c1_m237__hit), 
            jr.Method("boxHit_8", ["GDInstructionState", "double", "double", "double", "double", "double", "double", "double"], True, c1_m238__boxhit), 
            jr.Method("castViewRay_1", ["GDGameLayerArr"], False, c1_m239__castviewray), 
            jr.Method("withRayMask_3", ["String", "int", "doubleArrArr"], False, c1_m243__withraymask), 
            jr.Method("hitPolygon_6", ["doubleArr", "double", "double", "double", "double", "boolean"], True, c1_m244__hitpolygon), 
            jr.Method("spriteHit_6", ["GDObject", "double", "double", "double", "double", "boolean"], False, c1_m245__spritehit), 
            jr.Method("raycast_1", ["GDGameLayerArr"], False, c1_m246__raycast), ..tail]
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDInstruction",
        "org.allbinary.game.canvas.GDInstruction",
        "GDInstructionOperands",
        [],
        False,
        [#("type", jr.JNull), #("parameters", jr.JNull), #("inverted", jr.JBool(False)), #("channels", jr.JNull), #("creationBindings", jr.JNull), #("orbitDefaults", jr.JNull), #("namedObjects", jr.JNull), #("dungeonImages", jr.JNull), #("sliceImages", jr.JNull), #("recolorImages", jr.JNull), #("recolorNames", jr.JNull), #("targetCollision", jr.JInt(0)), #("maskAnchorX", jr.JDouble(0.0)), #("maskAnchorY", jr.JDouble(0.0)), #("collisionContext", jr.JNull), #("createSource", jr.JNull), #("collisionActionOffset", jr.JInt(0)), #("choiceBounds", jr.JNull), #("choiceName", jr.JNull), #("selectionBoxes", jr.JNull), #("boxColor", jr.JInt(0)), #("drawingStyle", jr.JBool(False)), #("roomView", jr.JBool(False)), #("initialMotionSetting", jr.JDouble(0.0)), #("floodTiles", jr.JNull), #("bubble", jr.JNull), #("bubbleText", jr.JNull), #("bubbleInitial", jr.JNull), #("resultNode", jr.JInt(0)), #("saveBindings", jr.JNull), #("sceneConditionArguments", jr.JInt(0)), #("noticeDistance", jr.JDouble(0.0)), #("noticeSeconds", jr.JDouble(0.0)), #("directoryResult", jr.JNull), #("testerControls", jr.JNull), #("testerWidth", jr.JInt(0)), #("testerHeight", jr.JInt(0)), #("testerSceneWidth", jr.JInt(0)), #("testerSceneHeight", jr.JInt(0)), #("absorptionSource", jr.JInt(0)), #("absorptionTarget", jr.JInt(0)), #("numberFilters", jr.JNull), #("stringFilters", jr.JNull), #("captionFilters", jr.JNull), #("behaviorExpressions", jr.JNull), #("behaviorAction", jr.JBool(False)), #("behaviorDefaults", jr.JNull), #("accumulatedForce", jr.JBool(False)), #("healthDefaults", jr.JNull), #("swipeSeconds", jr.JDouble(0.0)), #("swipeDistance", jr.JDouble(0.0)), #("pointerFilter", jr.JBool(False)), #("buttonFilter", jr.JNull), #("buttonInverted", jr.JBool(False)), #("originX", jr.JDouble(0.0)), #("originY", jr.JDouble(0.0)), #("objectSlot", jr.JInt(0)), #("createdOrbitTarget", jr.JBool(False)), #("fieldCellWidth", jr.JInt(0)), #("fieldCellHeight", jr.JInt(0)), #("newestStackMember", jr.JBool(False)), #("platformCollisionSelection", jr.JBool(False)), #("collisionSlot", jr.JInt(0)), #("iteratedCollisionTarget", jr.JBool(False)), #("pairSelection", jr.JBool(False)), #("movingPair", jr.JBool(False)), #("pairFrame", jr.JLong(0)), #("previousPairX", jr.JInt(0)), #("previousPairY", jr.JInt(0)), #("unlinkOnDelete", jr.JBool(False)), #("cameraPointer", jr.JInt(0)), #("previousPointerX", jr.JInt(0)), #("previousPointerY", jr.JInt(0)), #("distanceTargets", jr.JBool(False)), #("spawnTarget", jr.JNull), #("rayMasks", jr.JNull)],
        [#("NO_PICK", jr.JNull), #("NO_ORBIT", jr.JNull), #("NO_RECOLOR_IMAGES", jr.JNull), #("NO_RECOLOR_NAMES", jr.JNull), #("NO_SAVE_BINDINGS", jr.JNull), #("NO_TESTER_CONTROLS", jr.JNull), #("NO_DEFAULTS", jr.JNull), #("NO_HEALTH_DEFAULTS", jr.JNull), #("NO_CONTACT", jr.JNull), #("BOMB_CELL", jr.as_i(jr.JInt(48))), #("BOMB_CLEARANCE", jr.as_i(jr.JInt(59))), #("BOMB_DEPTH", jr.as_i(jr.JInt(10))), #("NO_MASKS", jr.JNull)],
        c1_methods_1([
            jr.Method("jinit_6", ["GDSceneGlobals", "GDGlobals", "BasicArrayListArr", "String", "boolean", "StringArr"], False, c1_jinit6)]),
        c1_jfields,
        c1_jclinit,
    )
}

// class GDInstruction$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
                            jr.try_catch(fn() {
                                jr.call(jr.outer(this, 1), "execute_0", [])
                                Nil
                            }, [#(["Exception"], fn(l_error) { {
                                jr.throw(jr.new("IllegalStateException", [l_error]))
                                Nil
                            } })], fn() { Nil })
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Runnable", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDInstruction$1",
        "org.allbinary.game.canvas.GDInstruction$1",
        "Runnable",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c2_m1__run), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDInstruction$RayMask

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_animation, l_polygons] = jargs
    let l_animation = jr.as_i(l_animation)
    jr.super_init("Object", this, [])
    c3_jfields(this)
            jr.set_field(this, "name", l_name)
            jr.set_field(this, "animation", jr.as_i(l_animation))
            jr.set_field(this, "polygons", l_polygons)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDInstruction$RayMask",
        "org.allbinary.game.canvas.GDInstruction$RayMask",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("animation", jr.JInt(0)), #("polygons", jr.JNull)],
        [],
        [
            jr.Method("jinit_3", ["String", "int", "doubleArrArr"], False, c3_jinit4)],
        c3_jfields,
        c3_jclinit,
    )
}

