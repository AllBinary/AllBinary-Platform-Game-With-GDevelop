// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class()]
}

// class GDGameLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "frameUtil", jr.call_static("FrameUtil", "getInstance_0", []))
    jr.set_field(this, "scaleFactorFactory", jr.call_static("ScaleFactorFactory", "getInstance_0", []))
    jr.set_field(this, "SCALE_FACTOR", jr.as_i(jr.get_field(jr.get_field(this, "scaleFactorFactory"), "DEFAULT_SCALE_FACTOR")))
    jr.set_field(this, "SCALE_FACTOR2", jr.as_i(jr.mul(jr.get_field(this, "SCALE_FACTOR"), jr.JInt(2))))
    jr.set_field(this, "quarterWidth", jr.as_i(jr.sub(jr.shr(jr.call_inherited(this, "GDGameLayer", "getHalfWidth_0", []), jr.JInt(1)), jr.JInt(1))))
    jr.set_field(this, "quarterHeight", jr.as_i(jr.sub(jr.shr(jr.call_inherited(this, "GDGameLayer", "getHalfHeight_0", []), jr.JInt(1)), jr.JInt(1))))
    jr.set_field(this, "indexedAnimationInterfaceArrayP", jr.get_static("NullIndexedAnimationFactory", "NULL_INDEXED_ANIMATION_ARRAY"))
    jr.set_field(this, "linkedGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "tileSurfaces", jr.get_static("GDGameLayer", "NO_TILE_SURFACES"))
    jr.set_field(this, "spriteMask", this)
    jr.set_field(this, "bitmapText", jr.get_static("GDBitmapText", "EMPTY"))
    jr.set_field(this, "rectanglePath", jr.get_static("GDRectanglePath", "EMPTY"))
    jr.set_field(this, "strokeSurface", jr.get_static("GDStrokeSurface", "EMPTY"))
    jr.set_field(this, "abilities", jr.get_static("GDAbilityBar", "EMPTY"))
    jr.set_field(this, "viewControl", jr.get_static("GDViewControl", "EMPTY"))
    jr.set_field(this, "field", jr.get_static("GDMarchingField", "EMPTY"))
    jr.set_field(this, "fieldMask", jr.get_static("GDMarchingField", "EMPTY"))
    jr.set_field(this, "scrollView", jr.get_static("GDScrollView", "EMPTY"))
    jr.set_field(this, "buttonEffect", jr.get_static("GDButtonEffect", "EMPTY"))
    jr.set_field(this, "styledText", jr.get_static("GDRichText", "NONE"))
    jr.set_field(this, "pathOverlay", jr.get_static("GDPathMotion", "EMPTY"))
    jr.set_field(this, "emitters", jr.get_static("GDGameLayer", "NO_EMITTERS"))
    jr.set_field(this, "panelMargins", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "worldImage", jr.get_static("GDGameLayer", "NO_WORLD_IMAGE"))
    jr.set_field(this, "recolorizer", jr.get_static("GDRecolorizer", "EMPTY"))
    jr.set_field(this, "skeleton", jr.get_static("GDSkeletalSprite", "EMPTY"))
    jr.set_field(this, "tiledScene", jr.get_static("GDTiledScene", "EMPTY"))
    jr.set_field(this, "grid", jr.get_static("GDMutableGrid", "EMPTY"))
    jr.set_field(this, "renderView", jr.get_static("GDRenderView", "EMPTY"))
    jr.set_field(this, "lightMap", jr.get_static("GDLightMap", "NONE"))
    jr.set_field(this, "selector", jr.get_static("GDLevelSelector", "NONE"))
    jr.set_field(this, "minimap", jr.get_static("GDMinimap", "NONE"))
    jr.set_field(this, "chatBubble", jr.get_static("GDChatBubble", "NONE"))
    jr.set_field(this, "viewZoom", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "titleMenu", jr.get_static("GDTitleMenu", "EMPTY"))
    jr.set_field(this, "upgradePicker", jr.get_static("GDUpgradePicker", "EMPTY"))
    jr.set_field(this, "gamepadTester", jr.get_static("GDGamepadTester", "NONE"))
    jr.set_field(this, "weaponHud", jr.get_static("GDWeaponHud", "EMPTY"))
    jr.set_field(this, "characterSelector", jr.get_static("GDCharacterSelector", "EMPTY"))
    jr.set_field(this, "questPanel", jr.get_static("GDQuestUI$Panel", "EMPTY"))
    jr.set_field(this, "gameOverDialog", jr.get_static("GDGameOverDialog", "EMPTY"))
    jr.set_field(this, "dialogueBox", jr.get_static("GDDialogueBox", "EMPTY"))
    jr.set_field(this, "transition", jr.get_static("GDFlashTransition", "NONE"))
    jr.set_field(this, "dialog", jr.get_static("GDSettingsDialog", "EMPTY"))
    jr.set_field(this, "shop", jr.get_static("GDShopDialog", "EMPTY"))
    jr.set_field(this, "floatingLabel", jr.JStr(""))
    jr.set_field(this, "sceneLayerVisible", jr.JBool(True))
    jr.set_field(this, "scalableProcessor", jr.call_static("ScalableBaseProcessor", "getInstance_0", []))
    jr.set_field(this, "moveProcessor", jr.new_with("GDGameLayer$MoveProcessor", this, [], [this]))
    jr.set_field(this, "processor", jr.get_field(this, "moveProcessor"))
    jr.set_field(this, "velocityBehavior", jr.get_static("DragVelocityBehavior", "instance"))
    jr.set_field(this, "textChangeListener", jr.new_with("GDGameLayer$GDTextChangeListener", this, [], [this]))
    jr.set_field(this, "timedAnimation", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "textEntryValue", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameLayer", "NO_TILE_SURFACES", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_static("GDGameLayer", "NO_WORLD_IMAGE", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_static("GDGameLayer", "SHARED_FRAME_FACTORY", jr.array_of("L", [jr.call_static("NullRotationAnimationFactory", "getFactoryInstance_0", [])]))
    jr.set_static("GDGameLayer", "NO_EMITTERS", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m28__cliptosprite(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_anchor_x, l_anchor_y] = jargs
    let l_anchor_x = jr.as_d(l_anchor_x)
    let l_anchor_y = jr.as_d(l_anchor_y)
    jr.method(fn() {
            case jr.truth(jr.eq(l_source, this)) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "spriteMask", l_source)
            jr.set_field(this, "maskAssignment", jr.as_i(jr.get_field(l_source, "assignment")))
            jr.set_field(l_source, "maskSource", jr.JBool(True))
            jr.set_field(jr.get_field(l_source, "gdObject"), "maskAnchorX", jr.as_d(l_anchor_x))
            jr.set_field(jr.get_field(l_source, "gdObject"), "maskAnchorY", jr.as_d(l_anchor_y))
        jr.JNull
    })
}

fn c1_m32__initpathdrawing(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_absolute, l_fill, l_outline, l_thickness] = jargs
    let l_fill = jr.as_i(l_fill)
    let l_outline = jr.as_i(l_outline)
    let l_thickness = jr.as_i(l_thickness)
        jr.call(this, "initPathDrawing_5", [l_absolute, l_fill, l_outline, l_thickness, jr.JBool(True)])
    jr.JNull
}

fn c1_m33__initpathdrawing(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_absolute, l_fill, l_outline, l_thickness, l_clear_between_frames] = jargs
    let l_fill = jr.as_i(l_fill)
    let l_outline = jr.as_i(l_outline)
    let l_thickness = jr.as_i(l_thickness)
        let l_drawing = jr.new("GDPrimitiveDrawing", [])
        jr.set_field(l_drawing, "clearBetweenFrames", l_clear_between_frames)
        jr.set_field(l_drawing, "absolute", l_absolute)
        jr.call(l_drawing, "color_2", [jr.JBool(True), l_fill])
        jr.call(l_drawing, "color_2", [jr.JBool(False), l_outline])
        jr.set_field(l_drawing, "outlineSize", jr.as_i(l_thickness))
        jr.set_field(this, "primitiveDrawing", l_drawing)
    jr.JNull
}

fn c1_m34__initrectanglepath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_horizontal, l_vertical, l_clockwise, l_corner, l_easing] = jargs
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
    let l_horizontal = jr.as_d(l_horizontal)
    let l_vertical = jr.as_d(l_vertical)
        jr.set_field(this, "rectanglePath", jr.new("GDRectanglePath", [this, l_width, l_height, l_horizontal, l_vertical, l_clockwise, l_corner, l_easing]))
    jr.JNull
}

fn c1_m35__rectanglecoordinate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owners, l_property] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(l_owners, "size_0", []), jr.JInt(0))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            let l_owner = jr.call(l_owners, "get_1", [jr.JInt(0)])
            jr.ret(jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call(jr.get_field(l_owner, "rectanglePath"), "value_1", [l_property])]))))
        jr.JNull
    })
}

fn c1_m37__initabilitybar(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_atlas, l_names, l_width, l_height, l_x, l_y, l_size, l_spacing, l_vertical, l_keys] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_size = jr.as_i(l_size)
    let l_spacing = jr.as_i(l_spacing)
        jr.set_field(this, "abilities", jr.new("GDAbilityBar", [l_atlas, l_names, l_width, l_height, l_x, l_y, l_size, l_spacing, l_vertical, l_keys]))
        jr.call(jr.get_field(this, "gdObject"), "updateSize_2", [l_width, l_height])
        jr.call_inherited(this, "GDGameLayer", "setWidth_1", [l_width])
        jr.call_inherited(this, "GDGameLayer", "setHeight_1", [l_height])
    jr.JNull
}

fn c1_m40__control(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_field(this, "viewControl"), jr.get_static("GDViewControl", "EMPTY"))) {
            True -> {
            jr.set_field(this, "viewControl", jr.new("GDViewControl", []))
            Nil
        }
            False -> Nil
        }
    jr.get_field(this, "viewControl")
}

fn c1_m43__initfield(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_cell_width, l_cell_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_cell_width = jr.as_i(l_cell_width)
    let l_cell_height = jr.as_i(l_cell_height)
        jr.set_field(this, "field", jr.new("GDMarchingField", [l_width, l_height, l_cell_width, l_cell_height]))
    jr.JNull
}

fn c1_m46__initresourcebar(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_maximum, l_value] = jargs
    let l_maximum = jr.as_i(l_maximum)
    let l_value = jr.as_d(l_value)
        jr.set_field(this, "barMaximum", jr.as_i(l_maximum))
        jr.call(this, "setBarValue_1", [l_value])
    jr.JNull
}

fn c1_m47__barvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "barValue"))
}

fn c1_m48__setbarvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
        jr.set_field(this, "barValue", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [l_value, jr.get_field(this, "barMaximum")])])))
        let l_frame = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(this, "barValue")])))
        case jr.truth(jr.call(jr.get_field(this, "gdObject"), "setAnimationByIndex_1", [l_frame])) {
            True -> {
            jr.call(this, "resetAnimation_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m49__score(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "score"))
}

fn c1_m50__setscore(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
        jr.set_field(this, "score", jr.as_d(l_value))
        jr.call(jr.get_field(this, "bitmapText"), "setText_1", [jr.concat(jr.JStr("@"), case jr.truth(jr.eq(l_value, jr.to_d(jr.to_j(l_value)))) { True -> jr.call_static("Long", "toString_1", [jr.to_j(l_value)]) False -> jr.call_static("Double", "toString_1", [l_value]) })])
    jr.JNull
}

fn c1_m51__initscore(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_asset, l_metrics, l_width, l_height, l_rgb, l_value] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_rgb = jr.as_i(l_rgb)
    let l_value = jr.as_d(l_value)
        jr.call(this, "initBitmapText_6", [l_asset, l_metrics, jr.JDouble(1.0), jr.JInt(0), jr.JInt(jr.wrap_i(0xffffff)), jr.JStr("")])
        jr.call(jr.get_field(this, "bitmapText"), "colorGlyphs_2", [jr.JStr("0123456789-."), l_rgb])
        jr.call(jr.get_field(this, "gdObject"), "updateSize_2", [l_width, l_height])
        jr.call_inherited(this, "GDGameLayer", "setWidth_1", [l_width])
        jr.call_inherited(this, "GDGameLayer", "setHeight_1", [l_height])
        jr.call(this, "setScore_1", [l_value])
    jr.JNull
}

fn c1_m54__initscrollview(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_asset, l_width, l_height, l_track, l_thumb] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_track = jr.as_i(l_track)
    let l_thumb = jr.as_i(l_thumb)
        jr.set_field(this, "scrollView", jr.new("GDScrollView", [l_asset, l_width, l_height, l_track, l_thumb]))
        jr.call(jr.get_field(this, "gdObject"), "updateSize_2", [l_width, l_height])
        jr.call_inherited(this, "GDGameLayer", "setWidth_1", [l_width])
        jr.call_inherited(this, "GDGameLayer", "setHeight_1", [l_height])
    jr.JNull
}

fn c1_m56__textstyle(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_field(this, "styledText"), jr.get_static("GDRichText", "NONE"))) {
            True -> {
            jr.set_field(this, "styledText", jr.new("GDRichText", []))
            Nil
        }
            False -> Nil
        }
    jr.get_field(this, "styledText")
}

fn c1_m57__settextgeometry(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.call(jr.get_field(this, "gdObject"), "updateSize_2", [l_width, l_height])
        jr.call_inherited(this, "GDGameLayer", "setWidth_1", [l_width])
        jr.call_inherited(this, "GDGameLayer", "setHeight_1", [l_height])
    jr.JNull
}

fn c1_m58__initbitmaptext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_metrics, l_scale, l_wrap, l_tint, l_initial] = jargs
    let l_scale = jr.as_d(l_scale)
    let l_wrap = jr.as_i(l_wrap)
    let l_tint = jr.as_i(l_tint)
        case jr.truth(jr.eq(jr.get_field(this, "bitmapText"), jr.get_static("GDBitmapText", "EMPTY"))) {
            True -> {
            jr.set_field(this, "bitmapText", jr.new("GDBitmapText", [l_image, l_metrics, l_scale, l_wrap, l_tint, l_initial]))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m66__reflect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_x, l_y, l_opacity] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_opacity = jr.as_i(l_opacity)
        jr.set_field(this, "mirrored", jr.JBool(True))
        let l_original = jr.get_field(l_source, "gdObject")
        jr.set_field(jr.get_field(this, "gdObject"), "zOrder", jr.as_i(jr.sub(jr.get_field(l_original, "zOrder"), jr.JInt(1))))
        jr.call(this, "setPosition_3", [l_x, l_y, jr.get_field(jr.get_field(this, "gdObject"), "zOrder")])
        jr.set_field(jr.get_field(this, "gdObject"), "opacity", jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), l_opacity])]))
        jr.set_field(jr.get_field(this, "gdObject"), "scaleX", jr.get_field(l_original, "scaleX"))
        case jr.truth(jr.lt(jr.get_field(l_original, "animation"), jr.alen(jr.get_field(this, "initIndexedAnimationInterfaceArrayP")))) {
            True -> {
            jr.set_field(jr.get_field(this, "gdObject"), "animation", jr.as_i(jr.get_field(l_original, "animation")))
            jr.call(jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get_field(l_original, "animation")), "setFrame_1", [jr.call(jr.aget(jr.get_field(l_source, "initIndexedAnimationInterfaceArrayP"), jr.get_field(l_original, "animation")), "getFrame_0", [])])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "gdObject"), "setAngle_2", [jr.to_s(jr.neg(jr.call(l_original, "Angle_0", []))), this])
        jr.call(this, "updateGDObject_1", [jr.JInt(0)])
    jr.JNull
}

fn c1_m69__configureunits(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unit_width, l_width, l_height] = jargs
    let l_unit_width = jr.as_i(l_unit_width)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        case jr.truth(jr.eq(jr.get_field(this, "unitWidth"), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "unitWidth", jr.as_i(l_unit_width))
            jr.set_field(this, "fullWidth", jr.as_i(l_width))
            jr.call(jr.get_field(this, "gdObject"), "updateSize_2", [l_width, l_height])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m70__setunits(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
        case jr.truth(jr.gt(jr.get_field(this, "unitWidth"), jr.JInt(0))) {
            True -> {
            jr.call(jr.get_field(this, "gdObject"), "updateSize_2", [jr.to_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.get_field(this, "fullWidth"), jr.mul(l_value, jr.to_d(jr.get_field(this, "unitWidth")))])])), jr.get_field(jr.get_field(this, "gdObject"), "height")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m73__configurepanel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_left, l_top, l_right, l_bottom, l_tiled] = jargs
    let l_left = jr.as_i(l_left)
    let l_top = jr.as_i(l_top)
    let l_right = jr.as_i(l_right)
    let l_bottom = jr.as_i(l_bottom)
        case jr.truth(jr.eq(jr.alen(jr.get_field(this, "panelMargins")), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "panelMargins", jr.array_of("I", [l_left, l_top, l_right, l_bottom]))
            jr.set_field(this, "panelTiled", l_tiled)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m81__initgrid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_atlas, l_columns, l_rows, l_size, l_cells, l_solid] = jargs
    let l_columns = jr.as_i(l_columns)
    let l_rows = jr.as_i(l_rows)
    let l_size = jr.as_i(l_size)
        jr.set_field(this, "worldImage", jr.array_of("L", [jr.new("GDWorldImage", [l_image])]))
        jr.set_field(this, "grid", jr.new("GDMutableGrid", [this, l_atlas, l_columns, l_rows, l_size, l_cells, l_solid]))
    jr.JNull
}

fn c1_m82__inittiledscene(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_map, l_mode, l_index, l_fps, l_speed] = jargs
    let l_index = jr.as_i(l_index)
    let l_fps = jr.as_d(l_fps)
    let l_speed = jr.as_d(l_speed)
        jr.set_field(this, "worldImage", jr.array_of("L", [jr.new("GDWorldImage", [l_image])]))
        jr.set_field(this, "tiledScene", jr.new("GDTiledScene", [l_map, l_mode, l_index, l_fps, l_speed]))
    jr.JNull
}

fn c1_m91__pathbox(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x1, l_y1, l_x2, l_y2] = jargs
    let l_x1 = jr.as_i(l_x1)
    let l_y1 = jr.as_i(l_y1)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
        let l_sx = jr.as_d(jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(this, "gdObject"), "scaleX")]))
        let l_sy = jr.as_d(jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(this, "gdObject"), "scaleY")]))
        jr.set_field(this, "pathLeft", jr.as_d(jr.mul(jr.sub(jr.call_static("Math", "min_2", [l_x1, l_x2]), jr.get_field(this, "pathOriginX")), l_sx)))
        jr.set_field(this, "pathTop", jr.as_d(jr.mul(jr.sub(jr.call_static("Math", "min_2", [l_y1, l_y2]), jr.get_field(this, "pathOriginY")), l_sy)))
        jr.set_field(this, "pathRight", jr.as_d(jr.mul(jr.sub(jr.call_static("Math", "max_2", [l_x1, l_x2]), jr.get_field(this, "pathOriginX")), l_sx)))
        jr.set_field(this, "pathBottom", jr.as_d(jr.mul(jr.sub(jr.call_static("Math", "max_2", [l_y1, l_y2]), jr.get_field(this, "pathOriginY")), l_sy)))
        jr.set_field(this, "hasPathBox", jr.JBool(True))
    jr.JNull
}

fn c1_m92__haspathbox(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.get_field(this, "hasPathBox")) { True -> jr.eq(jr.to_i(jr.call(jr.get_field(this, "gdObject"), "Angle_0", [])), jr.JInt(0)) False -> jr.JBool(False) }
}

fn c1_m93__pathcontact(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_other] = jargs
    case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.add(jr.call_inherited(this, "GDGameLayer", "getXP_0", []), jr.get_field(this, "pathRight")), jr.add(jr.call(l_other, "getXP_0", []), jr.get_field(l_other, "pathLeft")))) { True -> jr.ge(jr.add(jr.call(l_other, "getXP_0", []), jr.get_field(l_other, "pathRight")), jr.add(jr.call_inherited(this, "GDGameLayer", "getXP_0", []), jr.get_field(this, "pathLeft"))) False -> jr.JBool(False) }) { True -> jr.ge(jr.add(jr.call_inherited(this, "GDGameLayer", "getYP_0", []), jr.get_field(this, "pathBottom")), jr.add(jr.call(l_other, "getYP_0", []), jr.get_field(l_other, "pathTop"))) False -> jr.JBool(False) }) { True -> jr.ge(jr.add(jr.call(l_other, "getYP_0", []), jr.get_field(l_other, "pathBottom")), jr.add(jr.call_inherited(this, "GDGameLayer", "getYP_0", []), jr.get_field(this, "pathTop"))) False -> jr.JBool(False) }
}

fn c1_m94__haspathorigin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.get_field(this, "pathFrame")) { True -> case jr.truth(jr.ne(jr.get_field(this, "pathOriginX"), jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "pathOriginY"), jr.JDouble(0.0)) } False -> jr.JBool(False) }
}

fn c1_m95__spriteoriginx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "pathOriginX"), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(this, "gdObject"), "scaleX")]))])))
}

fn c1_m96__spriteoriginy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "pathOriginY"), jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(this, "gdObject"), "scaleY")]))])))
}

fn c1_m97__pathcontains(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_sx = jr.as_d(jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(this, "gdObject"), "scaleX")]))
        let l_sy = jr.as_d(jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(this, "gdObject"), "scaleY")]))
        let l_dx = jr.as_d(jr.add(jr.sub(l_x, jr.call_inherited(this, "GDGameLayer", "getXP_0", [])), jr.mul(jr.get_field(this, "pathOriginX"), l_sx)))
        let l_dy = jr.as_d(jr.add(jr.sub(l_y, jr.call_inherited(this, "GDGameLayer", "getYP_0", [])), jr.mul(jr.get_field(this, "pathOriginY"), l_sy)))
    case jr.truth(case jr.truth(case jr.truth(jr.ge(l_dx, jr.JDouble(0.0))) { True -> jr.lt(l_dx, jr.mul(jr.get_field(jr.get_field(this, "gdObject"), "width"), l_sx)) False -> jr.JBool(False) }) { True -> jr.ge(l_dy, jr.JDouble(0.0)) False -> jr.JBool(False) }) { True -> jr.lt(l_dy, jr.mul(jr.get_field(jr.get_field(this, "gdObject"), "height"), l_sy)) False -> jr.JBool(False) }
}

fn c1_m98__pathframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame, l_origin_x, l_origin_y] = jargs
    let l_origin_x = jr.as_d(l_origin_x)
    let l_origin_y = jr.as_d(l_origin_y)
        jr.set_field(this, "hasPathBox", jr.JBool(False))
        jr.set_field(this, "worldImage", l_frame)
        jr.set_field(this, "pathFrame", jr.JBool(True))
        jr.set_field(this, "pathOriginX", jr.as_d(l_origin_x))
        jr.set_field(this, "pathOriginY", jr.as_d(l_origin_y))
    jr.JNull
}

fn c1_m100__setsliderangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle] = jargs
    let l_angle = jr.as_i(l_angle)
        jr.set_field(this, "sliderAngle", jr.as_i(case jr.truth(jr.call(jr.call_static("GDCameraProjection", "getInstance_0", []), "supportsSliderRotation_0", [])) { True -> l_angle False -> jr.JInt(0) }))
    jr.JNull
}

fn c1_m101__slidercoordinate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_horizontal] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "sliderAngle"), jr.JInt(0))) {
            True -> {
            jr.ret(jr.as_i(case jr.truth(l_horizontal) { True -> l_x False -> l_y }))
            Nil
        }
            False -> Nil
        }
            let l_center_x = jr.as_d(jr.mul(jr.add(jr.call_inherited(this, "GDGameLayer", "getXP_0", []), jr.call_inherited(this, "GDGameLayer", "getX2_0", [])), jr.JDouble(0.5)))
            let l_center_y = jr.as_d(jr.mul(jr.add(jr.call_inherited(this, "GDGameLayer", "getYP_0", []), jr.call_inherited(this, "GDGameLayer", "getY2_0", [])), jr.JDouble(0.5)))
            let l_angle = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.get_field(this, "sliderAngle")]))
            let l_dx = jr.as_d(jr.sub(jr.to_d(l_x), l_center_x))
            let l_dy = jr.as_d(jr.sub(jr.to_d(l_y), l_center_y))
            jr.ret(jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [case jr.truth(l_horizontal) { True -> jr.add(jr.add(l_center_x, jr.mul(l_dx, jr.call_static("Math", "cos_1", [l_angle]))), jr.mul(l_dy, jr.call_static("Math", "sin_1", [l_angle]))) False -> jr.add(jr.sub(l_center_y, jr.mul(l_dx, jr.call_static("Math", "sin_1", [l_angle]))), jr.mul(l_dy, jr.call_static("Math", "cos_1", [l_angle]))) }]))))
        jr.JNull
    })
}

fn c1_m106__initselector(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource, l_total, l_unlocked, l_show_stars, l_positions] = jargs
    let l_total = jr.as_i(l_total)
    let l_unlocked = jr.as_i(l_unlocked)
        case jr.truth(jr.eq(jr.get_field(this, "selector"), jr.get_static("GDLevelSelector", "NONE"))) {
            True -> {
            jr.set_field(this, "selector", jr.new("GDLevelSelector", [l_resource, l_total, l_unlocked, l_show_stars, l_positions]))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m109__beginmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_follow, l_round, l_rotate, l_padding, l_range, l_speed, l_left, l_top, l_area_width, l_area_height, l_shift_x, l_shift_y, l_elapsed] = jargs
    let l_padding = jr.as_d(l_padding)
    let l_range = jr.as_d(l_range)
    let l_speed = jr.as_d(l_speed)
    let l_left = jr.as_d(l_left)
    let l_top = jr.as_d(l_top)
    let l_area_width = jr.as_d(l_area_width)
    let l_area_height = jr.as_d(l_area_height)
    let l_shift_x = jr.as_i(l_shift_x)
    let l_shift_y = jr.as_i(l_shift_y)
    let l_elapsed = jr.as_j(l_elapsed)
        case jr.truth(jr.eq(jr.get_field(this, "minimap"), jr.get_static("GDMinimap", "NONE"))) {
            True -> {
            jr.set_field(this, "minimap", jr.new("GDMinimap", []))
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "minimap"), "begin_14", [this, l_follow, l_round, l_rotate, l_padding, l_range, l_speed, l_left, l_top, l_area_width, l_area_height, l_shift_x, l_shift_y, l_elapsed])
    jr.JNull
}

fn c1_m122__configurecharacterselector(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_labels, l_bounds, l_animations] = jargs
        jr.call(jr.get_field(this, "gdObject"), "updateSize_2", [jr.aget(l_bounds, jr.JInt(0)), jr.aget(l_bounds, jr.JInt(1))])
        jr.call(this, "updateSize_0", [])
        jr.set_field(this, "characterSelector", jr.new("GDCharacterSelector", [l_labels, l_bounds, l_animations]))
    jr.JNull
}

fn c1_m123__configureweaponhud(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_hotkeys] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.set_field(jr.get_field(this, "gdObject"), "width", l_width)
        jr.set_field(jr.get_field(this, "gdObject"), "height", l_height)
        jr.set_field(this, "weaponHud", jr.new("GDWeaponHud", [l_width, l_height, l_hotkeys]))
    jr.JNull
}

fn c1_m127__configureupgradepicker(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_title, l_subtitle, l_reroll_text, l_rerolls, l_spacing, l_pause, l_darken, l_escape] = jargs
    let l_rerolls = jr.as_i(l_rerolls)
    let l_spacing = jr.as_i(l_spacing)
        jr.set_field(this, "upgradePicker", jr.new("GDUpgradePicker", [l_title, l_subtitle, l_reroll_text, l_rerolls, l_spacing, l_pause, l_darken, l_escape]))
    jr.JNull
}

fn c1_m141__configurecenteredtext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.set_field(this, "centeredTextBox", jr.JBool(True))
        jr.set_field(jr.get_field(this, "gdObject"), "width", l_width)
        jr.set_field(jr.get_field(this, "gdObject"), "height", l_height)
        jr.call(this, "updateSize_0", [])
    jr.JNull
}

fn c1_m142__hittop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.call_inherited(this, "GDGameLayer", "getYP_0", []), case jr.truth(jr.get_field(this, "centeredTextBox")) { True -> jr.div(jr.get_field(jr.get_field(this, "gdObject"), "height"), jr.JInt(2)) False -> jr.JInt(0) }))
}

fn c1_m143__hitbottom(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.call_inherited(this, "GDGameLayer", "getY2_0", []), case jr.truth(jr.get_field(this, "centeredTextBox")) { True -> jr.div(jr.get_field(jr.get_field(this, "gdObject"), "height"), jr.JInt(2)) False -> jr.JInt(0) }))
}

fn c1_m144__configuretextbackdrop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource] = jargs
        jr.call(jr.call_static("GDCameraProjection", "getInstance_0", []), "textBackdrop_2", [this, l_resource])
    jr.JNull
}

fn c1_m148__hascollisionmask(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "rectangleArrayOfArrays"), jr.JNull)) { True -> jr.gt(jr.alen(jr.get_field(this, "rectangleArrayOfArrays")), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.alen(jr.aget(jr.get_field(this, "rectangleArrayOfArrays"), jr.JInt(0))), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m149__setgdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
        jr.incr(fn() { jr.get_field(this, "assignment") }, fn(jv) { jr.set_field(this, "assignment", jv) }, 1, True)
        jr.set_field(this, "gamepadTester", jr.get_static("GDGamepadTester", "NONE"))
        jr.set_field(this, "strokeSurface", jr.get_static("GDStrokeSurface", "EMPTY"))
        case jr.truth(jr.ne(jr.get_field(this, "skeleton"), jr.get_static("GDSkeletalSprite", "EMPTY"))) {
            True -> {
            jr.set_field(this, "skeleton", jr.get_static("GDSkeletalSprite", "EMPTY"))
            jr.set_field(this, "worldImage", jr.get_static("GDGameLayer", "NO_WORLD_IMAGE"))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "spriteMask", this)
        jr.set_field(this, "maskSource", jr.JBool(False))
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "initIndexedAnimationInterfaceArrayP")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(this, "resetFrameTime_1", [jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get(l_index))])
            jr.call(jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get(l_index)), "setFrame_1", [jr.call(jr.get_field(this, "frameUtil"), "getFrameForAngle_2", [jr.to_s(jr.JInt(0)), jr.JInt(1)])])
            Nil
        })
            Nil
        }
        jr.set_field(l_gd_object, "angleP", jr.as_s(jr.get_field(jr.get_field(this, "gdObject"), "angleP")))
        jr.call(jr.call(jr.get_field(this, "dimensionalBehavior"), "getAnimationBehavior_0", []), "setAnimationArray_1", [jr.get_field(this, "initIndexedAnimationInterfaceArrayP")])
        jr.call(this, "setIndexedAnimationInterfaceArray_1", [jr.get_field(this, "initIndexedAnimationInterfaceArrayP")])
        jr.call(jr.get_field(this, "dimensionalBehavior"), "reset_2", [this, l_gd_object])
        jr.set_field(this, "gdObject", l_gd_object)
        jr.set_field(this, "animationPaused", jr.JBool(False))
        jr.set_field(this, "projectWidth", jr.JBool(False))
        jr.set_field(this, "recolorizer", jr.get_static("GDRecolorizer", "EMPTY"))
        jr.set_field(this, "mirrored", jr.JBool(False))
        jr.set_field(this, "emitters", jr.get_static("GDGameLayer", "NO_EMITTERS"))
        jr.call_inherited(this, "GDGameLayer", "initPositionXYZ_3", [jr.get_field(jr.get_field(this, "gdObject"), "xP"), jr.get_field(jr.get_field(this, "gdObject"), "yP"), jr.get_field(jr.get_field(this, "gdObject"), "zOrder")])
        jr.call_inherited(this, "GDGameLayer", "initPosition_0", [])
        jr.call(this, "setDestroyed_1", [jr.JBool(False)])
    jr.JNull
}

fn c1_m150__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "initIndexedAnimationInterfaceArrayP")))
        let l_open_g_l_surface_changed_interface = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_open_g_l_surface_changed_interface, jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get(l_index)))
            jr.call(jr.get(l_open_g_l_surface_changed_interface), "set_1", [l_gl])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m151__getvelocityproperties(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "velocityInterface")
}

fn c1_m152__setrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle_adjustment] = jargs
    let l_angle_adjustment = jr.as_s(l_angle_adjustment)
        jr.call(jr.call(jr.get_field(this, "dimensionalBehavior"), "getAnimationBehavior_0", []), "setRotation_2", [this, l_angle_adjustment])
    jr.JNull
}

fn c1_m153__getinitindexedanimationinterfacearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "initIndexedAnimationInterfaceArrayP")
}

fn c1_m154__setindexedanimationinterfacearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_interface] = jargs
        jr.set_field(this, "indexedAnimationInterfaceArrayP", l_animation_interface)
    jr.JNull
}

fn c1_m155__getindexedanimationinterfacearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "indexedAnimationInterfaceArrayP")
}

fn c1_m156__getindexedanimationinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.aget(jr.get_field(this, "indexedAnimationInterfaceArrayP"), jr.get_field(jr.get_field(this, "gdObject"), "animation"))
}

fn c1_m157__getcombatbasebehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "combatBaseBehaviorP")
}

fn c1_m158__damage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage, l_damage_type] = jargs
    let l_damage = jr.as_i(l_damage)
    let l_damage_type = jr.as_i(l_damage_type)
        jr.call(jr.call(jr.get_field(this, "combatBaseBehaviorP"), "getDamageableBaseBehavior_0", []), "damage_2", [l_damage, l_damage_type])
    jr.JNull
}

fn c1_m159__getdamage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage_type] = jargs
    let l_damage_type = jr.as_i(l_damage_type)
    jr.as_i(jr.call(jr.call(jr.get_field(this, "combatBaseBehaviorP"), "getDamageableBaseBehavior_0", []), "getDamage_1", [l_damage_type]))
}

fn c1_m160__isdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.call(jr.get_field(this, "combatBaseBehaviorP"), "getDestroyableBaseBehavior_0", []), "isDestroyed_0", [])
}

fn c1_m161__setdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed] = jargs
        jr.call(jr.get_field(this, "gameLayerList"), "remove_1", [this])
        jr.call(jr.get_field(this, "gameLayerDestroyedList"), "add_1", [this])
        jr.call(jr.call(jr.get_field(this, "combatBaseBehaviorP"), "getDestroyableBaseBehavior_0", []), "setDestroyed_1", [l_destroyed])
    jr.JNull
}

fn c1_m162__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_velocity_x = jr.as_j(jr.call(jr.call(jr.get_field(this, "velocityInterface"), "getVelocityXBasicDecimalP_0", []), "getUnscaled_0", []))
        let l_velocity_y = jr.as_j(jr.call(jr.call(jr.get_field(this, "velocityInterface"), "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", []))
        jr.set_field(this, "realX", jr.as_j(jr.add(jr.get_field(this, "realX"), l_velocity_x)))
        jr.set_field(this, "realY", jr.as_j(jr.add(jr.get_field(this, "realY"), l_velocity_y)))
        let l_scale_factor_value = jr.as_i(jr.get_field(jr.get_field(this, "scaleFactorFactory"), "DEFAULT_SCALE_VALUE"))
        let l_x = jr.as_i(jr.to_i(jr.div(jr.get_field(this, "realX"), jr.to_j(l_scale_factor_value))))
        let l_y = jr.as_i(jr.to_i(jr.div(jr.get_field(this, "realY"), jr.to_j(l_scale_factor_value))))
        jr.call_super("MultiPlayerGameLayer", this, "setPosition_3", [l_x, l_y, jr.get_inherited(this, "GDGameLayer", "z")])
    jr.JNull
}

fn c1_m163__ismovingx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.to_i(jr.div(jr.call(jr.call(jr.get_field(this, "velocityInterface"), "getVelocityXBasicDecimalP_0", []), "getScaled_0", []), jr.get_field(this, "SCALE_FACTOR"))))
}

fn c1_m164__ismovingy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.to_i(jr.div(jr.call(jr.call(jr.get_field(this, "velocityInterface"), "getVelocityYBasicDecimalP_0", []), "getScaled_0", []), jr.get_field(this, "SCALE_FACTOR"))))
}

fn c1_m165__setposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        jr.call_super("MultiPlayerGameLayer", this, "setPosition_3", [l_x, l_y, l_z])
        let l_scale_factor_value = jr.as_i(jr.get_field(jr.call_static("ScaleFactorFactory", "getInstance_0", []), "DEFAULT_SCALE_VALUE"))
        jr.set_field(this, "realX", jr.as_j(jr.to_j(jr.mul(l_x, l_scale_factor_value))))
        jr.set_field(this, "realY", jr.as_j(jr.to_j(jr.mul(l_y, l_scale_factor_value))))
    jr.JNull
}

fn c1_m166__addforceusingpolarcoordinates(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle, l_length, l_clearing] = jargs
    let l_angle = jr.as_d(l_angle)
    let l_length = jr.as_d(l_length)
    let l_clearing = jr.as_d(l_clearing)
        jr.call(this, "AddForceUsingPolarCoordinates_3", [jr.to_f(l_angle), jr.to_f(l_length), jr.to_f(l_clearing)])
    jr.JNull
}

fn c1_m167__addforceusingpolarcoordinates(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle, l_length, l_clearing] = jargs
    let l_angle = jr.as_f(l_angle)
    let l_length = jr.as_f(l_length)
    let l_clearing = jr.as_f(l_clearing)
        let l_adjusted_angle = jr.cell(jr.as_s(jr.to_s(l_angle)))
        jr.while_simple(fn() { jr.gt(jr.to_i(jr.get(l_adjusted_angle)), jr.JInt(359)) }, fn() {
            jr.set(l_adjusted_angle, jr.as_s(jr.to_s(jr.sub(jr.get(l_adjusted_angle), jr.JInt(360)))))
            Nil
        })
        jr.while_simple(fn() { jr.lt(jr.to_i(jr.get(l_adjusted_angle)), jr.JInt(0)) }, fn() {
            jr.set(l_adjusted_angle, jr.as_s(jr.to_s(jr.add(jr.get(l_adjusted_angle), jr.JInt(360)))))
            Nil
        })
        jr.set_field(jr.get_field(this, "gdObject"), "forceAngle", jr.as_i(jr.to_i(jr.get(l_adjusted_angle))))
        jr.call(jr.get_field(this, "velocityInterface"), "setVelocityi_3", [jr.mul(jr.to_j(l_length), jr.to_j(jr.get_field(this, "SCALE_FACTOR2"))), jr.to_i(jr.get(l_adjusted_angle)), jr.JInt(0)])
        case jr.truth(jr.eq(l_clearing, jr.JFloat(1.0))) {
            True -> {
            case jr.truth(jr.eq(jr.get_field(this, "processor"), jr.get_field(this, "moveProcessor"))) {
                True -> {
                jr.set_field(this, "processor", jr.new_with("GDGameLayer$MoveAndUpdateProcessor", this, [], [this]))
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

fn c1_m168__linearvelocityangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_vx = jr.as_j(jr.call(jr.call(jr.call(this, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "getUnscaled_0", []))
        let l_vy = jr.as_j(jr.call(jr.call(jr.call(this, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", []))
    jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [l_vy, l_vx])])])))
}

fn c1_m169__stopforce(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "velocityInterface"), "setVelocityi_3", [jr.JInt(0), jr.JInt(0), jr.JInt(0)])
    jr.JNull
}

fn c1_m170__addforce(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        jr.call(this, "AddForce_2", [jr.to_i(jr.call_static("Math", "round_1", [l_x])), jr.to_i(jr.call_static("Math", "round_1", [l_y]))])
    jr.JNull
}

fn c1_m171__addforce(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(jr.call(jr.get_field(this, "velocityInterface"), "getVelocityXBasicDecimalP_0", []), "setint_1", [jr.mul(l_x, jr.get_field(this, "SCALE_FACTOR2"))])
        jr.call(jr.call(jr.get_field(this, "velocityInterface"), "getVelocityYBasicDecimalP_0", []), "setint_1", [jr.mul(l_y, jr.get_field(this, "SCALE_FACTOR2"))])
    jr.JNull
}

fn c1_m175__rememberplacement(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "placementX", jr.as_i(jr.get_field(jr.get_field(this, "gdObject"), "xP")))
        jr.set_field(this, "placementY", jr.as_i(jr.get_field(jr.get_field(this, "gdObject"), "yP")))
        jr.set_field(this, "hasPlacement", jr.JBool(True))
    jr.JNull
}

fn c1_m176__restoreplacement(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.ne(jr.get_field(this, "titleMenu"), jr.get_static("GDTitleMenu", "EMPTY"))) {
            True -> {
            jr.call(jr.get_field(this, "titleMenu"), "reset_1", [this])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ne(jr.get_field(this, "upgradePicker"), jr.get_static("GDUpgradePicker", "EMPTY"))) {
            True -> {
            jr.call(jr.get_field(this, "upgradePicker"), "reset_0", [])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ne(jr.get_field(this, "characterSelector"), jr.get_static("GDCharacterSelector", "EMPTY"))) {
            True -> {
            jr.call(jr.get_field(this, "characterSelector"), "reset_0", [])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ne(jr.get_field(this, "gameOverDialog"), jr.get_static("GDGameOverDialog", "EMPTY"))) {
            True -> {
            jr.call(jr.get_field(this, "gameOverDialog"), "reset_0", [])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ne(jr.get_field(this, "dialogueBox"), jr.get_static("GDDialogueBox", "EMPTY"))) {
            True -> {
            jr.call(jr.get_field(this, "dialogueBox"), "reset_0", [])
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "transition", jr.get_static("GDFlashTransition", "NONE"))
        jr.set_field(this, "textEntryActive", jr.JBool(False))
        jr.set_field(this, "textEntryValue", jr.JStr(""))
        case jr.truth(jr.ne(jr.get_field(this, "dialog"), jr.get_static("GDSettingsDialog", "EMPTY"))) {
            True -> {
            jr.call(jr.get_field(this, "dialog"), "reset_1", [this])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ne(jr.get_field(this, "shop"), jr.get_static("GDShopDialog", "EMPTY"))) {
            True -> {
            jr.call(jr.get_field(this, "shop"), "reset_1", [this])
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "floatingLabel", jr.JStr(""))
        case jr.truth(jr.get_field(this, "hasPlacement")) {
            True -> {
            jr.call(jr.get_field(this, "gdObject"), "setX_1", [jr.get_field(this, "placementX")])
            jr.call(jr.get_field(this, "gdObject"), "setY_1", [jr.get_field(this, "placementY")])
            jr.call(this, "updatePosition_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m177__updateposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "setPosition_3", [jr.get_field(jr.get_field(this, "gdObject"), "xP"), jr.get_field(jr.get_field(this, "gdObject"), "yP"), jr.get_field(jr.get_field(this, "gdObject"), "zOrder")])
    jr.JNull
}

fn c1_m178__updatesize(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_inherited(this, "GDGameLayer", "setWidth_1", [jr.get_field(jr.get_field(this, "gdObject"), "width")])
        jr.call_inherited(this, "GDGameLayer", "setHeight_1", [jr.get_field(jr.get_field(this, "gdObject"), "height")])
    jr.JNull
}

fn c1_m179__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
        jr.call(jr.get_field(this, "processor"), "processt_1", [l_time_delta])
    jr.JNull
}

fn c1_m180__updategdobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
        jr.call(jr.get_field(this, "gdObject"), "setX_1", [jr.get_inherited(this, "GDGameLayer", "x")])
        jr.call(jr.get_field(this, "gdObject"), "setY_1", [jr.get_inherited(this, "GDGameLayer", "y")])
        jr.call(this, "updateRotation_1", [l_time_delta])
        let l_opacity = jr.cell(jr.as_i(jr.to_i(jr.get_field(jr.get_field(this, "gdObject"), "opacity"))))
        case jr.truth(jr.lt(jr.get(l_opacity), jr.JInt(0))) {
            True -> {
            jr.set(l_opacity, jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "initIndexedAnimationInterfaceArrayP")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get(l_index)), "setAlpha_1", [jr.get(l_opacity)])
            jr.call(jr.get_field(this, "scalableProcessor"), "process_2", [this, jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get(l_index))])
            case jr.truth(jr.ne(jr.get_field(jr.get_field(this, "gdObject"), "basicColor"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "NULL_COLOR"))) {
                True -> {
                jr.call(jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get(l_index)), "changeBasicColor_1", [jr.get_field(jr.get_field(this, "gdObject"), "basicColor")])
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

fn c1_m181__hasanimationended(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_current = jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get_field(jr.get_field(this, "gdObject"), "animation"))
    jr.call_static("GDIndividualAnimationBehavior", "hasAnimationEnded_1", [l_current])
}

fn c1_m182__resetframetime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation] = jargs
        case jr.truth(jr.instance_of(jr.call(l_animation, "getAnimationBehavior_0", []), "IndexedAnimationBehavior")) {
            True -> {
            let l_behavior = jr.call(l_animation, "getAnimationBehavior_0", [])
            jr.set_field(l_behavior, "elapsedTime", jr.JInt(0))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m186__pauseanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "pausedFrame", jr.as_i(jr.call(jr.call(this, "getIndexedAnimationInterface_0", []), "getFrame_0", [])))
        jr.set_field(this, "animationPaused", jr.JBool(True))
    jr.JNull
}

fn c1_m187__changeframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_i(l_frame)
        jr.call(jr.call(this, "getIndexedAnimationInterface_0", []), "setFrame_1", [l_frame])
        jr.set_field(this, "pausedFrame", jr.as_i(l_frame))
    jr.JNull
}

fn c1_m190__advancesingleframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_delta, l_duration] = jargs
    let l_delta = jr.as_j(l_delta)
    let l_duration = jr.as_i(l_duration)
        case jr.truth(jr.ne(jr.get_field(this, "timedAnimation"), jr.get_field(jr.get_field(this, "gdObject"), "animation"))) {
            True -> {
            jr.set_field(this, "timedAnimation", jr.as_i(jr.get_field(jr.get_field(this, "gdObject"), "animation")))
            jr.set_field(this, "singleFrameElapsed", jr.as_j(jr.JLong(0)))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "singleFrameDuration", jr.as_i(l_duration))
        case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "animationPaused"))) { True -> jr.ge(l_duration, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.get_field(this, "singleFrameElapsed"), jr.to_j(l_duration)) False -> jr.JBool(False) }) {
            True -> {
            jr.compound(fn() { jr.get_field(this, "singleFrameElapsed") }, fn(jv) { jr.add(jv, jr.call_static("Math", "round_1", [jr.mul(l_delta, jr.call_static("Math", "abs_1", [jr.to_d(jr.get_field(jr.get_field(this, "gdObject"), "timeScale"))]))])) }, fn(jv) { jr.set_field(this, "singleFrameElapsed", jv) })
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m191__singleframeended(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.ne(jr.get_field(this, "timedAnimation"), jr.get_field(jr.get_field(this, "gdObject"), "animation"))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(case jr.truth(jr.ge(jr.get_field(this, "singleFrameDuration"), jr.JInt(0))) { True -> jr.ge(jr.get_field(this, "singleFrameElapsed"), jr.to_j(jr.get_field(this, "singleFrameDuration"))) False -> jr.JBool(False) })
        jr.JNull
    })
}

fn c1_m192__resetanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "pausedFrame", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "timedAnimation", jr.as_i(jr.JInt(-1)))
        jr.call(this, "resetFrameTime_1", [jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get_field(jr.get_field(this, "gdObject"), "animation"))])
        jr.call(jr.get_field(this, "resetAnimationBehavior"), "resetAnimation_2", [jr.get_field(this, "indexedAnimationInterfaceArrayP"), jr.get_field(jr.get_field(this, "gdObject"), "animation")])
    jr.JNull
}

fn c1_m193__animate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
        jr.call(jr.get_field(this, "velocityBehavior"), "reduce_3", [jr.get_field(this, "velocityInterface"), jr.JInt(30), jr.JInt(100)])
        case jr.truth(jr.ne(jr.get_field(jr.get_field(this, "gdObject"), "video"), jr.get_static("GDVideoTimeline", "EMPTY"))) {
            True -> {
            let l_clip = jr.get_field(jr.get_field(this, "gdObject"), "video")
            jr.call(l_clip, "advance_1", [l_time_delta])
            jr.set_field(jr.get_field(this, "gdObject"), "animation", jr.as_i(jr.call(l_clip, "strip_0", [])))
            jr.call(this, "changeFrame_1", [jr.call(l_clip, "offset_0", [])])
            Nil
        }
            False -> case jr.truth(jr.get_field(this, "animationPaused")) {
            True -> {
            let l_current = jr.call(this, "getIndexedAnimationInterface_0", [])
            case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.call(l_current, "getFrame_0", []), jr.get_field(this, "pausedFrame"))) { True -> jr.ge(jr.get_field(this, "pausedFrame"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.get_field(this, "pausedFrame"), jr.call(l_current, "getSize_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_current, "setFrame_1", [jr.get_field(this, "pausedFrame")])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            jr.call(jr.call(jr.get_field(this, "dimensionalBehavior"), "getAnimationBehavior_0", []), "animate_3", [jr.get_field(this, "gdObject"), jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), l_time_delta])
            Nil
        }
        }
        }
        jr.call(jr.get_field(this, "primitiveDrawing"), "nextFrame_0", [])
    jr.JNull
}

fn c1_m194__updaterotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
        jr.call(jr.get_field(this, "dimensionalBehavior"), "updateRotation_2", [this, l_time_delta])
    jr.JNull
}

fn c1_m195__setscalewidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
        jr.set_field(jr.get_field(this, "gdObject"), "scaleX", l_value)
        jr.set_field(this, "projectWidth", case jr.truth(jr.call(jr.call_static("GDCameraProjection", "getInstance_0", []), "supportsWidthScale_0", [])) { True -> jr.eq(jr.get_field(this, "scalableProcessor"), jr.call_static("ScalableBaseProcessor", "getInstance_0", [])) False -> jr.JBool(False) })
        case jr.truth(jr.not(jr.get_field(this, "projectWidth"))) {
            True -> {
            jr.call(this, "setScalable_0", [])
            jr.call(this, "updateGDObject_1", [jr.JInt(0)])
            Nil
        }
            False -> Nil
        }
        jr.call(this, "updateSize_0", [])
    jr.JNull
}

fn c1_m196__setscalable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "projectWidth", jr.JBool(False))
        case jr.truth(jr.eq(jr.get_field(this, "scalableProcessor"), jr.call_static("ScalableBaseProcessor", "getInstance_0", []))) {
            True -> {
            let l_size = jr.as_i(jr.alen(jr.get_field(this, "initIndexedAnimationInterfaceArrayP")))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.call(jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.get(l_index)), "setMaxScale_2", [jr.JFloat(5.0), jr.JFloat(5.0)])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "scalableProcessor", jr.call_static("ScalableProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_m197__isdestination(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_game_layer] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m198__animationframecount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.call(this, "getIndexedAnimationInterface_0", []), "getSize_0", []))
}

fn c1_m199__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(this, "paintView_4", [l_graphics, jr.get_field(this, "viewOriginX"), jr.get_field(this, "viewOriginY"), jr.JBool(False)])
    jr.JNull
}

fn c1_m200__paintview(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_origin_x, l_origin_y, l_captured] = jargs
    let l_origin_x = jr.as_i(l_origin_x)
    let l_origin_y = jr.as_i(l_origin_y)
    jr.method(fn() {
            case jr.truth(jr.get_field(this, "maskSource")) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_source = jr.get_field(this, "spriteMask")
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_source, this)) { True -> jr.JBool(True) False -> jr.not(jr.get_field(l_source, "maskSource")) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_source, "assignment"), jr.get_field(this, "maskAssignment")) }) {
            True -> {
            jr.call(this, "paintContents_4", [l_graphics, l_origin_x, l_origin_y, l_captured])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_mask = jr.get_field(l_source, "gdObject")
            let l_width = jr.as_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(l_mask, "width"), jr.call_static("Math", "abs_1", [jr.get_field(l_mask, "scaleX")]))]))
            let l_height = jr.as_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(l_mask, "height"), jr.call_static("Math", "abs_1", [jr.get_field(l_mask, "scaleY")]))]))
            case jr.truth(case jr.truth(jr.le(l_width, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_x = jr.as_i(jr.sub(jr.sub(jr.call(l_source, "getXP_0", []), case jr.truth(l_captured) { True -> l_origin_x False -> jr.get_field(l_source, "viewOriginX") }), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_width), jr.get_field(l_mask, "maskAnchorX"))]))))
            let l_y = jr.as_i(jr.sub(jr.sub(jr.call(l_source, "getYP_0", []), case jr.truth(l_captured) { True -> l_origin_y False -> jr.get_field(l_source, "viewOriginY") }), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_height), jr.get_field(l_mask, "maskAnchorY"))]))))
            let l_clip_x = jr.as_i(jr.call(l_graphics, "getClipX_0", []))
            let l_clip_y = jr.as_i(jr.call(l_graphics, "getClipY_0", []))
            let l_clip_width = jr.as_i(jr.call(l_graphics, "getClipWidth_0", []))
            let l_clip_height = jr.as_i(jr.call(l_graphics, "getClipHeight_0", []))
            let l_projection = jr.call_static("GDCameraProjection", "getInstance_0", [])
            let l_saved = jr.as_i(jr.call(l_projection, "clipViewport_5", [l_graphics, l_x, l_y, l_width, l_height]))
            jr.try_catch(fn() {
            jr.call(this, "paintContents_4", [l_graphics, l_origin_x, l_origin_y, l_captured])
            Nil
        }, [], fn() {
            jr.call(l_projection, "restoreViewport_6", [l_graphics, l_saved, l_clip_x, l_clip_y, l_clip_width, l_clip_height])
            Nil
        })
        jr.JNull
    })
}

fn c1_m201__paintcontents(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_origin_x, l_origin_y, l_captured] = jargs
    let l_origin_x = jr.as_i(l_origin_x)
    let l_origin_y = jr.as_i(l_origin_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.get_field(this, "sceneLayerVisible"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "transition")), jr.JInt(0))) {
            True -> {
            jr.call(jr.aget(jr.get_field(this, "transition"), jr.JInt(0)), "paint_1", [l_graphics])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(this, "lightMap"), jr.get_static("GDLightMap", "NONE"))) {
            True -> {
            jr.call(jr.get_field(this, "lightMap"), "paint_1", [l_graphics])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(this, "chatBubble"), jr.get_static("GDChatBubble", "NONE"))) {
            True -> {
            jr.call(jr.get_field(this, "chatBubble"), "paint_2", [l_graphics, this])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.try_catch(fn() {
            jr.call_super("MultiPlayerGameLayer", this, "paintFirst_1", [l_graphics])
            let l_view_position = jr.call_inherited(this, "GDGameLayer", "getViewPosition_0", [])
            let l_x = jr.as_i(jr.sub(jr.call(l_view_position, "getX_0", []), l_origin_x))
            let l_y = jr.as_i(jr.sub(jr.call(l_view_position, "getY_0", []), l_origin_y))
            case jr.truth(jr.ne(jr.get_field(this, "strokeSurface"), jr.get_static("GDStrokeSurface", "EMPTY"))) {
                True -> {
                jr.call(jr.get_field(this, "strokeSurface"), "paint_3", [l_graphics, l_x, l_y])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.not(l_captured)) { True -> jr.ne(jr.get_field(this, "renderView"), jr.get_static("GDRenderView", "EMPTY")) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(this, "renderView"), "paint_5", [l_graphics, l_x, l_y, jr.get_field(jr.get_field(this, "gdObject"), "width"), jr.get_field(jr.get_field(this, "gdObject"), "height")]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            let l_zoom = jr.as_d(case jr.truth(l_captured) { True -> jr.JDouble(1.0) False -> jr.get_field(this, "viewZoom") })
            let l_projection = jr.call_static("GDCameraProjection", "getInstance_0", [])
            let l_width_scale = jr.as_f(case jr.truth(jr.get_field(this, "projectWidth")) { True -> jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(this, "gdObject"), "scaleX")]) False -> jr.JFloat(1.0) })
            case jr.truth(jr.eq(l_width_scale, jr.JFloat(0.0))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            let l_sprite_graphics = case jr.truth(jr.eq(l_width_scale, jr.JFloat(1.0))) { True -> l_graphics False -> jr.call(l_projection, "scaleWidth_3", [l_graphics, l_width_scale, l_x]) }
            case jr.truth(jr.get_field(this, "mirrored")) {
                True -> {
                jr.call(l_projection, "reflect_4", [l_graphics, l_zoom, l_y, jr.get_field(jr.get_field(this, "gdObject"), "height")])
                Nil
            }
                False -> case jr.truth(jr.ne(l_zoom, jr.JDouble(1.0))) {
                True -> {
                jr.call(l_projection, "transform_2", [l_graphics, l_zoom])
                Nil
            }
                False -> Nil
            }
            }
            case jr.truth(jr.ne(jr.get_field(this, "sliderAngle"), jr.JInt(0))) {
                True -> {
                jr.call(l_projection, "rotateSlider_5", [l_graphics, l_zoom, jr.get_field(this, "sliderAngle"), jr.add(l_x, jr.div(jr.sub(jr.call_inherited(this, "GDGameLayer", "getX2_0", []), jr.call_inherited(this, "GDGameLayer", "getXP_0", [])), jr.JInt(2))), jr.add(l_y, jr.div(jr.sub(jr.call_inherited(this, "GDGameLayer", "getY2_0", []), jr.call_inherited(this, "GDGameLayer", "getYP_0", [])), jr.JInt(2)))])
                Nil
            }
                False -> Nil
            }
            let l_palette = jr.get_field(this, "recolorizer")
            let l_fade = case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "gdObject"), "opacity"), jr.JInt(255))) { True -> case jr.truth(jr.eq(l_palette, jr.get_static("GDRecolorizer", "EMPTY"))) { True -> jr.eq(jr.alen(jr.get_field(this, "worldImage")), jr.JInt(0)) False -> case jr.truth(jr.get_field(this, "tiledImage")) { True -> jr.JBool(True) False -> jr.gt(jr.alen(jr.get_field(this, "panelMargins")), jr.JInt(0)) } } False -> jr.JBool(False) }
            let l_previous_alpha = jr.as_f(case jr.truth(l_fade) { True -> jr.call(l_projection, "beginOpacity_2", [l_graphics, jr.call_static("Math", "max_2", [jr.JFloat(0.0), jr.div(jr.get_field(jr.get_field(this, "gdObject"), "opacity"), jr.JFloat(255.0))])]) False -> jr.JFloat(1.0) })
            jr.try_catch(fn() {
                case jr.truth(jr.ne(jr.get_field(this, "field"), jr.get_static("GDMarchingField", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "field"), "paintFill_1", [l_graphics])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "fieldMask"), jr.get_static("GDMarchingField", "EMPTY"))) { True -> jr.gt(jr.alen(jr.get_field(this, "worldImage")), jr.JInt(0)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(this, "fieldMask"), "paint_4", [l_sprite_graphics, jr.aget(jr.get_field(this, "worldImage"), jr.JInt(0)), l_x, l_y])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.alen(jr.get_field(this, "emitters")), jr.JInt(0))) {
                    True -> {
                    jr.call(jr.aget(jr.get_field(this, "emitters"), jr.JInt(0)), "paint_3", [l_graphics, l_x, l_y])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "pathOverlay"), jr.get_static("GDPathMotion", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "pathOverlay"), "paint_4", [this, l_graphics, l_x, l_y])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "viewControl"), jr.get_static("GDViewControl", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "viewControl"), "paint_3", [l_graphics, l_x, l_y])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "dialogueBox"), jr.get_static("GDDialogueBox", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "dialogueBox"), "paint_5", [l_graphics, l_x, l_y, jr.get_field(jr.get_field(this, "gdObject"), "width"), jr.get_field(jr.get_field(this, "gdObject"), "height")])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "gameOverDialog"), jr.get_static("GDGameOverDialog", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "gameOverDialog"), "paint_5", [l_graphics, l_x, l_y, jr.get_field(jr.get_field(this, "gdObject"), "width"), jr.get_field(jr.get_field(this, "gdObject"), "height")])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "questPanel"), jr.get_static("GDQuestUI$Panel", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "questPanel"), "paint_3", [l_graphics, l_x, l_y])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "characterSelector"), jr.get_static("GDCharacterSelector", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "characterSelector"), "paint_3", [l_graphics, l_x, l_y])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "weaponHud"), jr.get_static("GDWeaponHud", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "weaponHud"), "paint_4", [l_graphics, l_x, l_y, jr.call_static("System", "currentTimeMillis_0", [])])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.gt(jr.alen(jr.get_field(this, "gamepadTester")), jr.JInt(0))) {
                    True -> {
                    jr.call(jr.aget(jr.get_field(this, "gamepadTester"), jr.JInt(0)), "paint_4", [l_graphics, this, l_x, l_y])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "upgradePicker"), jr.get_static("GDUpgradePicker", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "upgradePicker"), "paint_5", [l_graphics, l_x, l_y, jr.get_field(jr.get_field(this, "gdObject"), "width"), jr.get_field(jr.get_field(this, "gdObject"), "height")])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "abilities"), jr.get_static("GDAbilityBar", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "abilities"), "paint_3", [l_graphics, l_x, l_y])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "buttonEffect"), jr.get_static("GDButtonEffect", "EMPTY"))) { True -> jr.call(jr.get_field(this, "buttonEffect"), "paint_3", [l_graphics, l_x, l_y]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(jr.get_field(this, "scrollView"), jr.get_static("GDScrollView", "EMPTY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "scrollView"), "paint_3", [l_graphics, l_x, l_y])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "styledText"), jr.get_static("GDRichText", "NONE"))) { True -> jr.call(jr.get_field(this, "styledText"), "paint_4", [l_graphics, this, l_x, l_y]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(this, "primitiveDrawing"), "paintXY_3", [l_graphics, l_x, l_y])
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.gt(jr.alen(jr.get_field(this, "worldImage")), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(l_palette, jr.get_static("GDRecolorizer", "EMPTY")) }) {
                    True -> {
                    let l_image = case jr.truth(jr.eq(l_palette, jr.get_static("GDRecolorizer", "EMPTY"))) { True -> jr.aget(jr.get_field(this, "worldImage"), jr.JInt(0)) False -> jr.call(l_palette, "frame_2", [jr.get_field(jr.get_field(this, "gdObject"), "animation"), jr.call(jr.call(this, "getIndexedAnimationInterface_0", []), "getFrame_0", [])]) }
                    case jr.truth(jr.get_field(this, "pathFrame")) {
                        True -> {
                        let l_sx = jr.as_f(jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(this, "gdObject"), "scaleX")]))
                        let l_sy = jr.as_f(jr.call_static("Math", "abs_1", [jr.get_field(jr.get_field(this, "gdObject"), "scaleY")]))
                        jr.call(l_image, "draw_6", [l_graphics, jr.sub(l_x, jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "pathOriginX"), jr.to_d(l_sx))]))), jr.sub(l_y, jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "pathOriginY"), jr.to_d(l_sy))]))), jr.call(jr.get_field(this, "gdObject"), "Angle_0", []), jr.call_static("Math", "round_1", [jr.mul(jr.get_field(jr.get_field(this, "gdObject"), "width"), l_sx)]), jr.call_static("Math", "round_1", [jr.mul(jr.get_field(jr.get_field(this, "gdObject"), "height"), l_sy)])])
                        Nil
                    }
                        False -> case jr.truth(jr.gt(jr.alen(jr.get_field(this, "panelMargins")), jr.JInt(0))) {
                        True -> {
                        jr.call(l_image, "panel_7", [l_graphics, l_x, l_y, jr.get_field(jr.get_field(this, "gdObject"), "width"), jr.get_field(jr.get_field(this, "gdObject"), "height"), jr.get_field(this, "panelMargins"), jr.get_field(this, "panelTiled")])
                        Nil
                    }
                        False -> case jr.truth(jr.get_field(this, "tiledImage")) {
                        True -> {
                        jr.call(l_image, "tile_8", [l_graphics, l_x, l_y, jr.get_field(jr.get_field(this, "gdObject"), "width"), jr.get_field(jr.get_field(this, "gdObject"), "height"), jr.to_i(jr.call_static("Math", "floor_1", [jr.get_field(this, "textureOffsetX")])), jr.to_i(jr.call_static("Math", "floor_1", [jr.get_field(this, "textureOffsetY")])), jr.to_i(jr.get_field(jr.get_field(this, "gdObject"), "opacity"))])
                        Nil
                    }
                        False -> {
                        let l_rgb = jr.as_i(case jr.truth(jr.eq(jr.get_field(jr.get_field(this, "gdObject"), "basicColor"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "NULL_COLOR"))) { True -> jr.JInt(jr.wrap_i(0xffffff)) False -> jr.band(jr.call(jr.get_field(jr.get_field(this, "gdObject"), "basicColor"), "intValue_0", []), jr.JInt(jr.wrap_i(0xffffff))) })
                        let l_opacity = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), jr.to_i(jr.get_field(jr.get_field(this, "gdObject"), "opacity"))])]))
                        case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "worldImage"), jr.get_field(jr.get_field(this, "gdObject"), "sharedFrame"))) { True -> jr.gt(jr.alen(jr.get_field(this, "worldImage")), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.eq(l_palette, jr.get_static("GDRecolorizer", "EMPTY")) False -> jr.JBool(False) }) { True -> jr.eq(l_rgb, jr.JInt(jr.wrap_i(0xffffff))) False -> jr.JBool(False) }) { True -> jr.eq(l_opacity, jr.JInt(255)) False -> jr.JBool(False) }) { True -> jr.eq(jr.to_i(jr.call(jr.get_field(this, "gdObject"), "Angle_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(jr.get_field(this, "gdObject"), "width"), jr.call(jr.call(l_image, "getSource_0", []), "getWidth_0", [])) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(jr.get_field(this, "gdObject"), "height"), jr.call(jr.call(l_image, "getSource_0", []), "getHeight_0", [])) False -> jr.JBool(False) }) {
                            True -> {
                            jr.call(l_graphics, "drawImage_4", [jr.call(l_image, "getSource_0", []), l_x, l_y, jr.bor(jr.get_static("Graphics", "LEFT"), jr.get_static("Graphics", "TOP"))])
                            Nil
                        }
                            False -> {
                            jr.call(l_image, "draw_7", [l_graphics, jr.sub(l_x, jr.call(jr.get_field(this, "skeleton"), "offsetX_1", [jr.get_field(jr.get_field(this, "gdObject"), "width")])), jr.sub(l_y, jr.call(jr.get_field(this, "skeleton"), "offsetY_1", [jr.get_field(jr.get_field(this, "gdObject"), "height")])), jr.call(jr.get_field(this, "gdObject"), "Angle_0", []), jr.get_field(jr.get_field(this, "gdObject"), "width"), jr.get_field(jr.get_field(this, "gdObject"), "height"), jr.bor(jr.shl(l_opacity, jr.JInt(24)), l_rgb)])
                            Nil
                        }
                        }
                        Nil
                    }
                    }
                    }
                    }
                    Nil
                }
                    False -> case jr.truth(jr.eq(jr.get_field(this, "bitmapText"), jr.get_static("GDBitmapText", "EMPTY"))) {
                    True -> {
                    case jr.truth(jr.get_field(this, "centeredTextBox")) {
                        True -> {
                        let l_text = jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.JInt(0))
                        let l_text_x = jr.as_i(jr.add(l_x, jr.div(jr.sub(jr.get_field(jr.get_field(this, "gdObject"), "width"), jr.call(l_text, "getWidth_0", [])), jr.JInt(2))))
                        let l_text_y = jr.as_i(jr.sub(l_y, jr.div(jr.call(l_text, "getFontHeight_0", []), jr.JInt(2))))
                        jr.call(jr.aget(jr.get_field(this, "indexedAnimationInterfaceArrayP"), jr.get_field(jr.get_field(this, "gdObject"), "animation")), "paintXY_3", [l_sprite_graphics, l_text_x, l_text_y])
                        Nil
                    }
                        False -> case jr.truth(jr.gt(jr.get_field(this, "spriteRasterWidth"), jr.JInt(0))) {
                        True -> {
                        let l_width = jr.as_i(jr.get_field(jr.get_field(this, "gdObject"), "width"))
                        let l_height = jr.as_i(jr.get_field(jr.get_field(this, "gdObject"), "height"))
                        let l_left = jr.as_i(jr.call(l_sprite_graphics, "getClipX_0", []))
                        let l_top = jr.as_i(jr.call(l_sprite_graphics, "getClipY_0", []))
                        let l_clip_width = jr.as_i(jr.call(l_sprite_graphics, "getClipWidth_0", []))
                        let l_clip_height = jr.as_i(jr.call(l_sprite_graphics, "getClipHeight_0", []))
                        let l_saved = jr.as_i(jr.call(l_projection, "clipViewport_5", [l_sprite_graphics, l_x, l_y, l_width, l_height]))
                        jr.try_catch(fn() {
                            let l_transformed = jr.call(l_projection, "viewport_5", [l_sprite_graphics, l_x, l_y, jr.div(jr.to_f(l_width), jr.to_f(jr.get_field(this, "spriteRasterWidth"))), jr.div(jr.to_f(l_height), jr.to_f(jr.get_field(this, "spriteRasterHeight")))])
                            jr.call(jr.aget(jr.get_field(this, "indexedAnimationInterfaceArrayP"), jr.get_field(jr.get_field(this, "gdObject"), "animation")), "paintXY_3", [l_sprite_graphics, case jr.truth(l_transformed) { True -> jr.JInt(0) False -> l_x }, case jr.truth(l_transformed) { True -> jr.JInt(0) False -> l_y }])
                            Nil
                        }, [], fn() {
                            jr.call(l_projection, "restoreViewport_6", [l_sprite_graphics, l_saved, l_left, l_top, l_clip_width, l_clip_height])
                            Nil
                        })
                        Nil
                    }
                        False -> {
                        jr.call(jr.aget(jr.get_field(this, "indexedAnimationInterfaceArrayP"), jr.get_field(jr.get_field(this, "gdObject"), "animation")), "paintXY_3", [l_sprite_graphics, l_x, l_y])
                        Nil
                    }
                    }
                    }
                    jr.call(jr.get_field(this, "primitiveDrawing"), "paintXY_3", [l_graphics, l_x, l_y])
                    Nil
                }
                    False -> case jr.truth(jr.gt(jr.get_field(jr.get_field(this, "gdObject"), "opacity"), jr.JInt(0))) {
                    True -> {
                    jr.call(jr.get_field(this, "bitmapText"), "paint_3", [l_graphics, l_x, l_y])
                    Nil
                }
                    False -> Nil
                }
                }
                }
                }
                Nil
            }, [], fn() {
                case jr.truth(l_fade) {
                    True -> {
                    jr.call(l_projection, "endOpacity_2", [l_graphics, l_previous_alpha])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "sliderAngle"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.get_field(this, "mirrored") }) { True -> jr.JBool(True) False -> jr.ne(l_zoom, jr.JDouble(1.0)) }) {
                    True -> {
                    jr.call(l_projection, "transform_2", [l_graphics, jr.JDouble(1.0)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
            case jr.truth(jr.ne(jr.get_field(this, "titleMenu"), jr.get_static("GDTitleMenu", "EMPTY"))) {
                True -> {
                jr.call(jr.get_field(this, "titleMenu"), "paint_3", [l_graphics, l_x, l_y])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(this, "dialog"), jr.get_static("GDSettingsDialog", "EMPTY"))) {
                True -> {
                jr.call(jr.get_field(this, "dialog"), "paint_3", [l_graphics, l_x, l_y])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(this, "shop"), jr.get_static("GDShopDialog", "EMPTY"))) {
                True -> {
                jr.call(jr.get_field(this, "shop"), "paint_3", [l_graphics, l_x, l_y])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "floatingLabel"), "isEmpty_0", []))) {
                True -> {
                jr.call_static("GDShopDialog", "paintNotice_4", [l_graphics, l_x, l_y, jr.get_field(this, "floatingLabel")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(this, "selector"), jr.get_static("GDLevelSelector", "NONE"))) {
                True -> {
                jr.call(jr.get_field(this, "selector"), "paint_3", [l_graphics, l_x, l_y])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(this, "minimap"), jr.get_static("GDMinimap", "NONE"))) {
                True -> {
                jr.call(jr.get_field(this, "minimap"), "paint_3", [l_graphics, l_x, l_y])
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(l_captured)) { True -> jr.not(jr.call_static("AndroidUtil", "isAndroid_0", [])) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(this, "bitmapText"), jr.get_static("GDBitmapText", "EMPTY")) False -> jr.JBool(False) }) { True -> jr.eq(jr.alen(jr.get_field(this, "worldImage")), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(this, "paintDebug_1", [l_graphics])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameLayer", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameLayer", "commonStrings"), "EXCEPTION"), this, jr.JStr("paint"), l_e])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m202__paintthreed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.get_field(this, "sceneLayerVisible"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.try_catch(fn() {
            let l_view_position = jr.call_inherited(this, "GDGameLayer", "getViewPosition_0", [])
            let l_x = jr.as_i(jr.sub(jr.call(l_view_position, "getX_0", []), jr.get_field(this, "viewOriginX")))
            let l_y = jr.as_i(jr.sub(jr.call(l_view_position, "getY_0", []), jr.get_field(this, "viewOriginY")))
            let l_z = jr.as_i(jr.call(l_view_position, "getZ_0", []))
            jr.call(jr.aget(jr.get_field(this, "indexedAnimationInterfaceArrayP"), jr.get_field(jr.get_field(this, "gdObject"), "animation")), "paintThreedXYZ_4", [l_graphics, l_x, l_y, l_z])
            jr.call(jr.get_field(this, "primitiveDrawing"), "paintThreedXYZ_4", [l_graphics, l_x, l_y, l_z])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameLayer", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameLayer", "commonStrings"), "EXCEPTION"), this, jr.JStr("paintThreed"), l_e])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m203__paintpoints(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    jr.JNull
}

fn c1_m204__paintangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle, l_graphics] = jargs
    let l_angle = jr.as_s(l_angle)
        let l_adjusted_angle = jr.as_i(jr.to_i(l_angle))
    jr.JNull
}

fn c1_m205__paintdebug(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.get_field(this, "sceneLayerVisible"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call_super("MultiPlayerGameLayer", this, "paintDebug_1", [l_graphics])
            jr.call(jr.call_inherited(this, "GDGameLayer", "getCollidableInferface_0", []), "paint_2", [this, l_graphics])
        jr.JNull
    })
}

fn c1_m206__setbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        jr.call(jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.JInt(0)), "setBasicColorP_1", [l_basic_color])
    jr.JNull
}

fn c1_m207__setbackgroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        jr.call(jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.JInt(0)), "setBackgroundBasicColorP_1", [l_basic_color])
    jr.JNull
}

fn c1_m208__settext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        jr.call(this, "setText_1", [jr.call_static("Integer", "toString_1", [l_value])])
    jr.JNull
}

fn c1_m209__settext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_text] = jargs
        let l_text_interface = jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.JInt(0))
        case jr.truth(jr.eq(l_text, jr.JNull)) {
            True -> {
            jr.call(l_text_interface, "setTextWithOnMeasure_2", [jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.get_field(this, "textChangeListener")])
            Nil
        }
            False -> {
            jr.call(l_text_interface, "setTextWithOnMeasure_2", [l_text, jr.get_field(this, "textChangeListener")])
            Nil
        }
        }
    jr.JNull
}

fn c1_m210__onmeasure(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m213__text(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.get_field(this, "textEntryActive")) {
            True -> {
            jr.ret(jr.get_field(this, "textEntryValue"))
            Nil
        }
            False -> Nil
        }
            let l_text_interface = jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.JInt(0))
            jr.ret(jr.call(l_text_interface, "getText_0", []))
        jr.JNull
    })
}

fn c1_m214__getdimensionalbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "dimensionalBehavior")
}

fn c1_m215__setvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m216__value(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m217__tostringappend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string_buffer] = jargs
        jr.call_super("MultiPlayerGameLayer", this, "toStringAppend_1", [l_string_buffer])
        case jr.truth(jr.ne(jr.get_field(this, "dimensionalBehavior"), jr.JNull)) {
            True -> {
            jr.call(jr.call(jr.get_field(this, "dimensionalBehavior"), "getAnimationBehavior_0", []), "toString_2", [jr.get_field(this, "gdObject"), l_string_buffer])
            Nil
        }
            False -> Nil
        }
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "gdObject"), "toString_0", [])])
    jr.JNull
}

fn c1_m218__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(this, "toStringAppend_1", [l_string_buffer])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit147(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_primitive_drawing, l_game_layer_list, l_game_layer_destroyed_list, l_behavior_list, l_velocity_interface, l_remote_info, l_group_interface, l_gd_name, l_animation_interface_factory_interface_array, l_procedural_animation_interface_factory_interface_array, l_layer_info, l_rectangle_array_of_arrays, l_view_position, l_gd_object, l_animation_behavior, l_rotation_adjustment] = jargs
        jr.super_init("MultiPlayerGameLayer", this, [l_remote_info, l_group_interface, l_gd_name, l_layer_info, l_view_position])
        c1_jfields(this)
        jr.set_field(this, "primitiveDrawing", l_primitive_drawing)
        jr.set_field(this, "gameLayerList", l_game_layer_list)
        jr.set_field(this, "gameLayerDestroyedList", l_game_layer_destroyed_list)
        jr.set_field(this, "behaviorList", l_behavior_list)
        jr.set_field(this, "gdObject", l_gd_object)
        jr.set_field(this, "animationPaused", jr.JBool(False))
        jr.set_field(this, "projectWidth", jr.JBool(False))
        jr.set_field(this, "velocityInterface", l_velocity_interface)
        jr.call_inherited(this, "GDGameLayer", "initPositionXYZ_3", [jr.get_field(jr.get_field(this, "gdObject"), "xP"), jr.get_field(jr.get_field(this, "gdObject"), "yP"), jr.get_field(jr.get_field(this, "gdObject"), "zOrder")])
        jr.call_inherited(this, "GDGameLayer", "initPosition_0", [])
        jr.set_field(this, "worldImage", jr.get_field(l_gd_object, "sharedFrame"))
        let l_factories = case jr.truth(jr.eq(jr.alen(jr.get_field(this, "worldImage")), jr.JInt(0))) { True -> l_animation_interface_factory_interface_array False -> jr.get_static("GDGameLayer", "SHARED_FRAME_FACTORY") }
        let l_size = jr.as_i(jr.alen(l_factories))
        let l_sprite_projection = jr.call_static("GDCameraProjection", "getInstance_0", [])
        let l_raster_limit = jr.as_i(case jr.truth(jr.call_static("AndroidUtil", "isAndroid_0", [])) { True -> jr.get_static("GDGameLayer", "MAX_ANDROID_SPRITE_EDGE") False -> jr.get_static("Integer", "MAX_VALUE") })
        let l_target_width = jr.as_i(jr.call(jr.get_field(this, "gdObject"), "Width_1", [jr.get_static("NullGraphics", "NULL_GRAPHICS")]))
        let l_target_height = jr.as_i(jr.call(jr.get_field(this, "gdObject"), "Height_1", [jr.get_static("NullGraphics", "NULL_GRAPHICS")]))
        let l_longest_side = jr.as_i(jr.call_static("Math", "max_2", [l_target_width, l_target_height]))
        case jr.truth(case jr.truth(case jr.truth(jr.gt(l_longest_side, l_raster_limit)) { True -> jr.gt(l_target_width, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(l_target_height, jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "spriteRasterWidth", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.div(jr.mul(jr.to_j(l_target_width), jr.to_j(l_raster_limit)), jr.to_j(l_longest_side)))])))
            jr.set_field(this, "spriteRasterHeight", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.div(jr.mul(jr.to_j(l_target_height), jr.to_j(l_raster_limit)), jr.to_j(l_longest_side)))])))
            Nil
        }
            False -> {
            jr.set_field(this, "spriteRasterWidth", jr.as_i(jr.JInt(0)))
            jr.set_field(this, "spriteRasterHeight", jr.as_i(jr.JInt(0)))
            Nil
        }
        }
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_animation_name = jr.call(jr.get_field(this, "gdObject"), "getAnimationFromIndex_1", [jr.get(l_index)])
            let l_scale_properties = jr.new("ScaleProperties", [])
            jr.set_field(l_scale_properties, "scaleX", jr.mul(jr.get_field(jr.get_field(this, "gdObject"), "initScaleX"), jr.get_field(jr.get_field(this, "gdObject"), "customScale")))
            jr.set_field(l_scale_properties, "scaleY", jr.mul(jr.get_field(jr.get_field(this, "gdObject"), "initScaleY"), jr.get_field(jr.get_field(this, "gdObject"), "customScale")))
            jr.set_field(l_scale_properties, "scaleWidth", case jr.truth(jr.gt(jr.get_field(this, "spriteRasterWidth"), jr.JInt(0))) { True -> jr.get_field(this, "spriteRasterWidth") False -> l_target_width })
            jr.set_field(l_scale_properties, "scaleHeight", case jr.truth(jr.gt(jr.get_field(this, "spriteRasterHeight"), jr.JInt(0))) { True -> jr.get_field(this, "spriteRasterHeight") False -> l_target_height })
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "spriteRasterWidth"), jr.JInt(0))) { True -> jr.ne(l_animation_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")) False -> jr.JBool(False) }) { True -> jr.ge(jr.call(l_animation_name, "indexOf_1", [jr.get_static("GDGameLayer", "HACK_ANIMATION_NAME")]), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(l_scale_properties, "shouldScale", jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.instance_of(jr.aget(l_factories, jr.get(l_index)), "CustomTextBoxIndexedAnimationFactory"))) {
                True -> {
                jr.call(jr.aget(l_factories, jr.get(l_index)), "setInitialScale_1", [l_scale_properties])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        jr.set_field(this, "initIndexedAnimationInterfaceArrayP", jr.call(l_animation_behavior, "init_2", [jr.get_field(this, "gdObject"), l_factories]))
        jr.for_each_simple(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), fn(l_animation) { {
            jr.call(l_sprite_projection, "prepareSprite_1", [l_animation])
            Nil
        } })
        jr.call(this, "setIndexedAnimationInterfaceArray_1", [jr.get_field(this, "initIndexedAnimationInterfaceArrayP")])
        case jr.truth(case jr.truth(jr.ge(jr.call(jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.JInt(0)), "getSize_0", []), jr.JInt(90))) { True -> l_rotation_adjustment False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "resetAnimationBehavior", jr.call_static("ResetRotationAnimationBehavior", "getInstance_0", []))
            Nil
        }
            False -> {
            jr.set_field(this, "resetAnimationBehavior", jr.call_static("ResetAnimationBehavior", "getInstance_0", []))
            Nil
        }
        }
        jr.call(l_animation_behavior, "add_1", [this])
        let l_dimensional_behavior = jr.cell(jr.JNull)
        case jr.truth(case jr.truth(jr.gt(jr.alen(jr.get_field(this, "initIndexedAnimationInterfaceArrayP")), jr.JInt(0))) { True -> jr.call(jr.aget(jr.get_field(this, "initIndexedAnimationInterfaceArrayP"), jr.JInt(0)), "isThreed_0", []) False -> jr.JBool(False) }) {
            True -> {
            jr.set(l_dimensional_behavior, jr.new("GDThreedBehavior", [l_animation_behavior, jr.get_field(this, "initIndexedAnimationInterfaceArrayP")]))
            Nil
        }
            False -> {
            jr.set(l_dimensional_behavior, jr.new("GDTwodBehavior", [l_animation_behavior]))
            Nil
        }
        }
        jr.set_field(this, "dimensionalBehavior", jr.get(l_dimensional_behavior))
        jr.set_field(this, "combatBaseBehaviorP", jr.new("CombatBaseBehavior", [jr.call_static("DamageableBaseBehavior", "getInstance_0", []), jr.new("GDDestroyableSimpleBehavior", [this])]))
        jr.call(jr.get_field(this, "dimensionalBehavior"), "reset_2", [this, l_gd_object])
        jr.set_field(this, "rectangleArrayOfArrays", l_rectangle_array_of_arrays)
    this
}

fn c1_methods_1(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("clipToSprite_3", ["GDGameLayer", "double", "double"], False, c1_m28__cliptosprite), 
            jr.Method("initPathDrawing_4", ["boolean", "int", "int", "int"], False, c1_m32__initpathdrawing), 
            jr.Method("initPathDrawing_5", ["boolean", "int", "int", "int", "boolean"], False, c1_m33__initpathdrawing), 
            jr.Method("initRectanglePath_7", ["double", "double", "double", "double", "boolean", "String", "String"], False, c1_m34__initrectanglepath), 
            jr.Method("rectangleCoordinate_2", ["BasicArrayList", "String"], True, c1_m35__rectanglecoordinate), 
            jr.Method("initAbilityBar_10", ["String", "String", "int", "int", "int", "int", "int", "int", "boolean", "boolean"], False, c1_m37__initabilitybar), 
            jr.Method("control_0", [], False, c1_m40__control), 
            jr.Method("initField_4", ["int", "int", "int", "int"], False, c1_m43__initfield), 
            jr.Method("initResourceBar_2", ["int", "double"], False, c1_m46__initresourcebar), 
            jr.Method("barValue_0", [], False, c1_m47__barvalue), 
            jr.Method("setBarValue_1", ["double"], False, c1_m48__setbarvalue), 
            jr.Method("score_0", [], False, c1_m49__score), 
            jr.Method("setScore_1", ["double"], False, c1_m50__setscore), 
            jr.Method("initScore_6", ["String", "String", "int", "int", "int", "double"], False, c1_m51__initscore), 
            jr.Method("initScrollView_5", ["String", "int", "int", "int", "int"], False, c1_m54__initscrollview), 
            jr.Method("textStyle_0", [], False, c1_m56__textstyle), 
            jr.Method("setTextGeometry_2", ["int", "int"], False, c1_m57__settextgeometry), 
            jr.Method("initBitmapText_6", ["String", "String", "double", "int", "int", "String"], False, c1_m58__initbitmaptext), 
            jr.Method("reflect_4", ["GDGameLayer", "int", "int", "int"], False, c1_m66__reflect), 
            jr.Method("configureUnits_3", ["int", "int", "int"], False, c1_m69__configureunits), 
            jr.Method("setUnits_1", ["double"], False, c1_m70__setunits), 
            jr.Method("configurePanel_5", ["int", "int", "int", "int", "boolean"], False, c1_m73__configurepanel), 
            jr.Method("initGrid_7", ["String", "String", "int", "int", "int", "String", "String"], False, c1_m81__initgrid), 
            jr.Method("initTiledScene_6", ["String", "String", "String", "int", "double", "double"], False, c1_m82__inittiledscene), 
            jr.Method("pathBox_4", ["int", "int", "int", "int"], False, c1_m91__pathbox), 
            jr.Method("hasPathBox_0", [], False, c1_m92__haspathbox), 
            jr.Method("pathContact_1", ["GDGameLayer"], False, c1_m93__pathcontact), 
            jr.Method("hasPathOrigin_0", [], False, c1_m94__haspathorigin), 
            jr.Method("spriteOriginX_0", [], False, c1_m95__spriteoriginx), 
            jr.Method("spriteOriginY_0", [], False, c1_m96__spriteoriginy), 
            jr.Method("pathContains_2", ["int", "int"], False, c1_m97__pathcontains), 
            jr.Method("pathFrame_3", ["GDWorldImageArr", "double", "double"], False, c1_m98__pathframe), 
            jr.Method("setSliderAngle_1", ["int"], False, c1_m100__setsliderangle), 
            jr.Method("sliderCoordinate_3", ["int", "int", "boolean"], False, c1_m101__slidercoordinate), 
            jr.Method("initSelector_5", ["String", "int", "int", "boolean", "intArr"], False, c1_m106__initselector), 
            jr.Method("beginMap_13", ["boolean", "boolean", "boolean", "double", "double", "double", "double", "double", "double", "double", "int", "int", "long"], False, c1_m109__beginmap), 
            jr.Method("configureCharacterSelector_3", ["StringArr", "intArr", "StringArrArr"], False, c1_m122__configurecharacterselector), 
            jr.Method("configureWeaponHud_3", ["int", "int", "boolean"], False, c1_m123__configureweaponhud), 
            jr.Method("configureUpgradePicker_8", ["String", "String", "String", "int", "int", "boolean", "boolean", "boolean"], False, c1_m127__configureupgradepicker), 
            jr.Method("configureCenteredText_2", ["int", "int"], False, c1_m141__configurecenteredtext), 
            jr.Method("hitTop_0", [], False, c1_m142__hittop), 
            jr.Method("hitBottom_0", [], False, c1_m143__hitbottom), 
            jr.Method("configureTextBackdrop_1", ["String"], False, c1_m144__configuretextbackdrop), 
            jr.Method("hasCollisionMask_0", [], False, c1_m148__hascollisionmask), 
            jr.Method("setGDObject_1", ["GDObject"], False, c1_m149__setgdobject), 
            jr.Method("set_1", ["GL"], False, c1_m150__set), 
            jr.Method("getVelocityProperties_0", [], False, c1_m151__getvelocityproperties), 
            jr.Method("setRotation_1", ["short"], False, c1_m152__setrotation), 
            jr.Method("getInitIndexedAnimationInterfaceArray_0", [], False, c1_m153__getinitindexedanimationinterfacearray), 
            jr.Method("setIndexedAnimationInterfaceArray_1", ["IndexedAnimationArr"], False, c1_m154__setindexedanimationinterfacearray), 
            jr.Method("getIndexedAnimationInterfaceArray_0", [], False, c1_m155__getindexedanimationinterfacearray), 
            jr.Method("getIndexedAnimationInterface_0", [], False, c1_m156__getindexedanimationinterface), 
            jr.Method("getCombatBaseBehavior_0", [], False, c1_m157__getcombatbasebehavior), 
            jr.Method("damage_2", ["int", "int"], False, c1_m158__damage), 
            jr.Method("getDamage_1", ["int"], False, c1_m159__getdamage), 
            jr.Method("isDestroyed_0", [], False, c1_m160__isdestroyed), 
            jr.Method("setDestroyed_1", ["boolean"], False, c1_m161__setdestroyed), 
            jr.Method("move_0", [], False, c1_m162__move), 
            jr.Method("isMovingX_0", [], False, c1_m163__ismovingx), 
            jr.Method("isMovingY_0", [], False, c1_m164__ismovingy), 
            jr.Method("setPosition_3", ["int", "int", "int"], False, c1_m165__setposition), 
            jr.Method("AddForceUsingPolarCoordinates_3", ["double", "double", "double"], False, c1_m166__addforceusingpolarcoordinates), 
            jr.Method("AddForceUsingPolarCoordinates_3", ["float", "float", "float"], False, c1_m167__addforceusingpolarcoordinates), 
            jr.Method("linearVelocityAngle_0", [], False, c1_m168__linearvelocityangle), ..c1_methods_2(tail)]
}

fn c1_methods_2(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("StopForce_0", [], False, c1_m169__stopforce), 
            jr.Method("AddForce_2", ["double", "double"], False, c1_m170__addforce), 
            jr.Method("AddForce_2", ["int", "int"], False, c1_m171__addforce), 
            jr.Method("rememberPlacement_0", [], False, c1_m175__rememberplacement), 
            jr.Method("restorePlacement_0", [], False, c1_m176__restoreplacement), 
            jr.Method("updatePosition_0", [], False, c1_m177__updateposition), 
            jr.Method("updateSize_0", [], False, c1_m178__updatesize), 
            jr.Method("process_1", ["long"], False, c1_m179__process), 
            jr.Method("updateGDObject_1", ["long"], False, c1_m180__updategdobject), 
            jr.Method("hasAnimationEnded_0", [], False, c1_m181__hasanimationended), 
            jr.Method("resetFrameTime_1", ["IndexedAnimation"], False, c1_m182__resetframetime), 
            jr.Method("pauseAnimation_0", [], False, c1_m186__pauseanimation), 
            jr.Method("changeFrame_1", ["int"], False, c1_m187__changeframe), 
            jr.Method("advanceSingleFrame_2", ["long", "int"], False, c1_m190__advancesingleframe), 
            jr.Method("singleFrameEnded_0", [], False, c1_m191__singleframeended), 
            jr.Method("resetAnimation_0", [], False, c1_m192__resetanimation), 
            jr.Method("animate_1", ["long"], False, c1_m193__animate), 
            jr.Method("updateRotation_1", ["long"], False, c1_m194__updaterotation), 
            jr.Method("setScaleWidth_1", ["float"], False, c1_m195__setscalewidth), 
            jr.Method("setScalable_0", [], False, c1_m196__setscalable), 
            jr.Method("isDestination_1", ["GDGameLayer"], False, c1_m197__isdestination), 
            jr.Method("AnimationFrameCount_0", [], False, c1_m198__animationframecount), 
            jr.Method("paint_1", ["Graphics"], False, c1_m199__paint), 
            jr.Method("paintView_4", ["Graphics", "int", "int", "boolean"], False, c1_m200__paintview), 
            jr.Method("paintContents_4", ["Graphics", "int", "int", "boolean"], False, c1_m201__paintcontents), 
            jr.Method("paintThreed_1", ["Graphics"], False, c1_m202__paintthreed), 
            jr.Method("paintPoints_1", ["Graphics"], False, c1_m203__paintpoints), 
            jr.Method("paintAngle_2", ["short", "Graphics"], False, c1_m204__paintangle), 
            jr.Method("paintDebug_1", ["Graphics"], False, c1_m205__paintdebug), 
            jr.Method("setBasicColor_1", ["BasicColor"], False, c1_m206__setbasiccolor), 
            jr.Method("setBackgroundBasicColor_1", ["BasicColor"], False, c1_m207__setbackgroundbasiccolor), 
            jr.Method("setText_1", ["int"], False, c1_m208__settext), 
            jr.Method("setText_1", ["String"], False, c1_m209__settext), 
            jr.Method("onMeasure_0", [], False, c1_m210__onmeasure), 
            jr.Method("Text_0", [], False, c1_m213__text), 
            jr.Method("getDimensionalBehavior_0", [], False, c1_m214__getdimensionalbehavior), 
            jr.Method("setValue_1", ["int"], False, c1_m215__setvalue), 
            jr.Method("Value_0", [], False, c1_m216__value), 
            jr.Method("toStringAppend_1", ["StringMaker"], False, c1_m217__tostringappend), 
            jr.Method("toString_0", [], False, c1_m218__tostring), ..tail]
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameLayer",
        "org.allbinary.game.layer.GDGameLayer",
        "MultiPlayerGameLayer",
        [],
        False,
        [#("stringUtil", jr.JNull), #("frameUtil", jr.JNull), #("scaleFactorFactory", jr.JNull), #("SCALE_FACTOR", jr.JInt(0)), #("SCALE_FACTOR2", jr.JInt(0)), #("quarterWidth", jr.JInt(0)), #("quarterHeight", jr.JInt(0)), #("combatBaseBehaviorP", jr.JNull), #("initIndexedAnimationInterfaceArrayP", jr.JNull), #("indexedAnimationInterfaceArrayP", jr.JNull), #("resetAnimationBehavior", jr.JNull), #("velocityInterface", jr.JNull), #("realX", jr.JLong(0)), #("realY", jr.JLong(0)), #("dimensionalBehavior", jr.JNull), #("gameLayerList", jr.JNull), #("gameLayerDestroyedList", jr.JNull), #("behaviorList", jr.JNull), #("rectangleArrayOfArrays", jr.JNull), #("linkedGDGameLayerList", jr.JNull), #("tileSurfaces", jr.JNull), #("spriteMask", jr.JNull), #("maskSource", jr.JBool(False)), #("assignment", jr.JInt(0)), #("maskAssignment", jr.JInt(0)), #("bitmapText", jr.JNull), #("rectanglePath", jr.JNull), #("strokeSurface", jr.JNull), #("abilities", jr.JNull), #("score", jr.JDouble(0.0)), #("viewControl", jr.JNull), #("field", jr.JNull), #("fieldMask", jr.JNull), #("barMaximum", jr.JInt(0)), #("barValue", jr.JDouble(0.0)), #("scrollView", jr.JNull), #("buttonEffect", jr.JNull), #("styledText", jr.JNull), #("pathOverlay", jr.JNull), #("emitters", jr.JNull), #("tiledImage", jr.JBool(False)), #("mirrored", jr.JBool(False)), #("unitWidth", jr.JInt(0)), #("fullWidth", jr.JInt(0)), #("panelMargins", jr.JNull), #("panelTiled", jr.JBool(False)), #("textureOffsetX", jr.JDouble(0.0)), #("textureOffsetY", jr.JDouble(0.0)), #("worldImage", jr.JNull), #("recolorizer", jr.JNull), #("skeleton", jr.JNull), #("tiledScene", jr.JNull), #("grid", jr.JNull), #("pathFrame", jr.JBool(False)), #("pathOriginX", jr.JDouble(0.0)), #("pathOriginY", jr.JDouble(0.0)), #("hasPathBox", jr.JBool(False)), #("pathLeft", jr.JDouble(0.0)), #("pathTop", jr.JDouble(0.0)), #("pathRight", jr.JDouble(0.0)), #("pathBottom", jr.JDouble(0.0)), #("sliderAngle", jr.JInt(0)), #("viewOriginX", jr.JInt(0)), #("renderView", jr.JNull), #("lightMap", jr.JNull), #("selector", jr.JNull), #("minimap", jr.JNull), #("chatBubble", jr.JNull), #("viewOriginY", jr.JInt(0)), #("viewZoom", jr.JDouble(0.0)), #("spriteRasterWidth", jr.JInt(0)), #("spriteRasterHeight", jr.JInt(0)), #("projectWidth", jr.JBool(False)), #("titleMenu", jr.JNull), #("upgradePicker", jr.JNull), #("gamepadTester", jr.JNull), #("weaponHud", jr.JNull), #("characterSelector", jr.JNull), #("questPanel", jr.JNull), #("gameOverDialog", jr.JNull), #("dialogueBox", jr.JNull), #("transition", jr.JNull), #("dialog", jr.JNull), #("shop", jr.JNull), #("floatingLabel", jr.JNull), #("sceneLayerVisible", jr.JBool(False)), #("gdObject", jr.JNull), #("primitiveDrawing", jr.JNull), #("scalableProcessor", jr.JNull), #("moveProcessor", jr.JNull), #("processor", jr.JNull), #("velocityBehavior", jr.JNull), #("centeredTextBox", jr.JBool(False)), #("textChangeListener", jr.JNull), #("placementX", jr.JInt(0)), #("placementY", jr.JInt(0)), #("hasPlacement", jr.JBool(False)), #("timedAnimation", jr.JInt(0)), #("animationPaused", jr.JBool(False)), #("pausedFrame", jr.JInt(0)), #("singleFrameElapsed", jr.JLong(0)), #("singleFrameDuration", jr.JInt(0)), #("textEntryActive", jr.JBool(False)), #("textEntryValue", jr.JNull)],
        [#("HACK_ANIMATION_NAME", jr.JStr("ttack")), #("NO_TILE_SURFACES", jr.JNull), #("NO_WORLD_IMAGE", jr.JNull), #("SHARED_FRAME_FACTORY", jr.JNull), #("NO_EMITTERS", jr.JNull), #("MAX_ANDROID_SPRITE_EDGE", jr.as_i(jr.JInt(2048)))],
        c1_methods_1([
            jr.Method("jinit_16", ["Animation", "BasicArrayList", "BasicArrayList", "BasicArrayList", "VelocityProperties", "RemoteInfo", "GameGroupArr", "String", "AnimationInterfaceFactoryInterfaceArr", "BasicAnimationInterfaceFactoryInterfaceArr", "GameRectangle", "GameRectangleArrArr", "ViewPosition", "GDObject", "GDAnimationBehaviorBase", "boolean"], False, c1_jinit147)]),
        c1_jfields,
        c1_jclinit,
    )
}

// class GDGameLayer$MoveProcessor

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m3__processt(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
            jr.call(jr.get_field(this, "gameLayer"), "move_0", [])
    jr.JNull
}

fn c2_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer] = jargs
    jr.super_init("Processor", this, [])
    c2_jfields(this)
            jr.set_field(this, "gameLayer", l_game_layer)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDGameLayer$MoveProcessor",
        "org.allbinary.game.layer.GDGameLayer$MoveProcessor",
        "Processor",
        [],
        False,
        [#("jouter", jr.JNull), #("gameLayer", jr.JNull)],
        [],
        [
            jr.Method("processt_1", ["long"], False, c2_m3__processt), 
            jr.Method("jinit_1", ["GDGameLayer"], False, c2_jinit2)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDGameLayer$MoveAndUpdateProcessor

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m3__processt(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
            jr.call(jr.get_field(this, "gameLayer"), "move_0", [])
            jr.call(jr.get_field(this, "gameLayer"), "updateGDObject_1", [l_time_delta])
    jr.JNull
}

fn c3_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer] = jargs
    jr.super_init("Processor", this, [])
    c3_jfields(this)
            jr.set_field(this, "gameLayer", l_game_layer)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDGameLayer$MoveAndUpdateProcessor",
        "org.allbinary.game.layer.GDGameLayer$MoveAndUpdateProcessor",
        "Processor",
        [],
        False,
        [#("jouter", jr.JNull), #("gameLayer", jr.JNull)],
        [],
        [
            jr.Method("processt_1", ["long"], False, c3_m3__processt), 
            jr.Method("jinit_1", ["GDGameLayer"], False, c3_jinit2)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDGameLayer$GDTextChangeListener

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m3__onmeasure(this: jr.V, jargs: List(jr.V)) -> jr.V {
            case jr.truth(jr.not(jr.get_field(jr.get_field(this, "gameLayer"), "centeredTextBox"))) {
                True -> {
                jr.call(jr.get_field(this, "gameLayer"), "onMeasure_0", [])
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c4_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer] = jargs
    jr.super_init("GameTextChangeListener", this, [])
    c4_jfields(this)
            jr.set_field(this, "gameLayer", l_game_layer)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDGameLayer$GDTextChangeListener",
        "org.allbinary.game.layer.GDGameLayer$GDTextChangeListener",
        "GameTextChangeListener",
        [],
        False,
        [#("jouter", jr.JNull), #("gameLayer", jr.JNull)],
        [],
        [
            jr.Method("onMeasure_0", [], False, c4_m3__onmeasure), 
            jr.Method("jinit_1", ["GDGameLayer"], False, c4_jinit2)],
        c4_jfields,
        c4_jclinit,
    )
}

