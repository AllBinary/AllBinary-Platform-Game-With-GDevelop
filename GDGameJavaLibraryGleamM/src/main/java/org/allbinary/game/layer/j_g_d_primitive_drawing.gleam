// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GDPrimitiveDrawing

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "animationListArray", jr.array_of("L", [jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", [])]))
    jr.set_field(this, "circularIndexUtil", jr.call_static("CircularIndexUtil", "createInstance_1", [jr.alen(jr.get_field(this, "animationListArray"))]))
    jr.set_field(this, "colorAnimationInUseList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "colorAnimationCacheList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "aRetangleFilledAnimationInUseList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "aRetangleFilledAnimationCacheList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "animationList", jr.aget(jr.get_field(this, "animationListArray"), jr.sub(jr.alen(jr.get_field(this, "animationListArray")), jr.JInt(1))))
    jr.set_field(this, "composite", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "fill", jr.as_i(jr.JInt(jr.wrap_i(0xffffff))))
    jr.set_field(this, "clearBetweenFrames", jr.JBool(True))
    jr.set_field(this, "strokes", jr.new("ArrayList", []))
    jr.set_field(this, "filled", jr.JBool(True))
    jr.set_field(this, "fillOpacity", jr.as_i(jr.JInt(255)))
    jr.set_field(this, "outlineSize", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "outlineOpacity", jr.as_i(jr.JInt(255)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m11__over(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_foreground, l_background] = jargs
    let l_foreground = jr.as_i(l_foreground)
    let l_background = jr.as_i(l_background)
    jr.method(fn() {
            let l_front = jr.as_i(jr.ushr(l_foreground, jr.JInt(24)))
            let l_back = jr.as_i(jr.div(jr.mul(jr.ushr(l_background, jr.JInt(24)), jr.sub(jr.JInt(255), l_front)), jr.JInt(255)))
            case jr.truth(jr.eq(l_back, jr.JInt(0))) {
            True -> {
            jr.ret(jr.as_i(l_foreground))
            Nil
        }
            False -> Nil
        }
            let l_alpha = jr.as_i(jr.add(l_front, l_back))
            let l_result = jr.cell(jr.as_i(jr.shl(l_alpha, jr.JInt(24))))
            {
            let l_shift = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.le(jr.get(l_shift), jr.JInt(16)) }, fn() { jr.compound(fn() { jr.get(l_shift) }, fn(jv) { jr.add(jv, jr.JInt(8)) }, fn(jv) { jr.set(l_shift, jv) }) Nil }, fn() {
            let l_channel = jr.as_i(jr.div(jr.add(jr.mul(jr.band(jr.shr(l_foreground, jr.get(l_shift)), jr.JInt(255)), l_front), jr.mul(jr.band(jr.shr(l_background, jr.get(l_shift)), jr.JInt(255)), l_back)), l_alpha))
            jr.compound(fn() { jr.get(l_result) }, fn(jv) { jr.bor(jv, jr.shl(l_channel, jr.get(l_shift))) }, fn(jv) { jr.set(l_result, jv) })
            Nil
        })
            Nil
        }
            jr.ret(jr.as_i(jr.get(l_result)))
        jr.JNull
    })
}

fn c1_m12__paintstrokes(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_list, l_start, l_x, l_y] = jargs
    let l_start = jr.as_i(l_start)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_end = jr.cell(jr.as_i(l_start))
            let l_left = jr.cell(jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
            let l_top = jr.cell(jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
            let l_right = jr.cell(jr.as_i(jr.get_static("Integer", "MIN_VALUE")))
            let l_bottom = jr.cell(jr.as_i(jr.get_static("Integer", "MIN_VALUE")))
            jr.while_loop("", fn() { case jr.truth(jr.lt(jr.get(l_end), jr.call(l_list, "size_0", []))) { True -> jr.instance_of(jr.call(l_list, "get_1", [jr.get(l_end)]), "GDPrimitiveDrawing$Stroke") False -> jr.JBool(False) } }, fn() {
            let l_stroke = jr.call(l_list, "get_1", [jr.get(l_end)])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.get_field(l_stroke, "rectangle")) { True -> jr.JBool(True) False -> jr.lt(jr.get_field(l_stroke, "outlineAlpha"), jr.JInt(255)) }) { True -> jr.JBool(True) False -> case jr.truth(jr.eq(jr.get_field(l_stroke, "opacity"), jr.JInt(255))) { True -> jr.get_field(this, "clearBetweenFrames") False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> jr.gt(jr.get_field(l_stroke, "thickness"), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.lt(jr.get_field(l_stroke, "fill"), jr.JInt(0)) }) {
                True -> {
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            let l_radius = jr.as_i(case jr.truth(jr.get_field(l_stroke, "circle")) { True -> jr.get_field(l_stroke, "size") False -> jr.div(jr.add(jr.get_field(l_stroke, "size"), jr.JInt(1)), jr.JInt(2)) })
            let l_bx = jr.as_i(case jr.truth(jr.get_field(l_stroke, "circle")) { True -> jr.get_field(l_stroke, "x1") False -> jr.get_field(l_stroke, "x2") })
            let l_by = jr.as_i(case jr.truth(jr.get_field(l_stroke, "circle")) { True -> jr.get_field(l_stroke, "y1") False -> jr.get_field(l_stroke, "y2") })
            jr.set(l_left, jr.as_i(jr.call_static("Math", "min_2", [jr.get(l_left), jr.sub(jr.add(l_x, jr.call_static("Math", "min_2", [jr.get_field(l_stroke, "x1"), l_bx])), l_radius)])))
            jr.set(l_right, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_right), jr.add(jr.add(jr.add(l_x, jr.call_static("Math", "max_2", [jr.get_field(l_stroke, "x1"), l_bx])), l_radius), jr.JInt(1))])))
            jr.set(l_top, jr.as_i(jr.call_static("Math", "min_2", [jr.get(l_top), jr.sub(jr.add(l_y, jr.call_static("Math", "min_2", [jr.get_field(l_stroke, "y1"), l_by])), l_radius)])))
            jr.set(l_bottom, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_bottom), jr.add(jr.add(jr.add(l_y, jr.call_static("Math", "max_2", [jr.get_field(l_stroke, "y1"), l_by])), l_radius), jr.JInt(1))])))
            jr.incr(fn() { jr.get(l_end) }, fn(jv) { jr.set(l_end, jv) }, 1, True)
            Nil
        })
            case jr.truth(jr.le(jr.get(l_end), jr.add(l_start, jr.JInt(1)))) {
            True -> {
            jr.ret(jr.as_i(l_start))
            Nil
        }
            False -> Nil
        }
            jr.set(l_left, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_left), jr.call(l_graphics, "getClipX_0", [])])))
            jr.set(l_top, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_top), jr.call(l_graphics, "getClipY_0", [])])))
            jr.set(l_right, jr.as_i(jr.call_static("Math", "min_2", [jr.get(l_right), jr.add(jr.call(l_graphics, "getClipX_0", []), jr.call(l_graphics, "getClipWidth_0", []))])))
            jr.set(l_bottom, jr.as_i(jr.call_static("Math", "min_2", [jr.get(l_bottom), jr.add(jr.call(l_graphics, "getClipY_0", []), jr.call(l_graphics, "getClipHeight_0", []))])))
            let l_width = jr.as_i(jr.sub(jr.get(l_right), jr.get(l_left)))
            let l_height = jr.as_i(jr.sub(jr.get(l_bottom), jr.get(l_top)))
            case jr.truth(case jr.truth(jr.le(l_width, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.as_i(jr.get(l_end)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(jr.alen(jr.get_field(this, "composite")), jr.mul(l_width, l_height))) {
            True -> {
            jr.set_field(this, "composite", jr.new_array("I", 1, [jr.mul(l_width, l_height)]))
            Nil
        }
            False -> Nil
        }
            jr.call_static("Arrays", "fill_4", [jr.get_field(this, "composite"), jr.JInt(0), jr.mul(l_width, l_height), jr.JInt(0)])
            {
            let l_i = jr.cell(jr.as_i(l_start))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.get(l_end)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_stroke = jr.call(l_list, "get_1", [jr.get(l_i)])
            jr.call(l_stroke, "raster_7", [jr.get_field(this, "composite"), jr.get(l_left), jr.get(l_top), l_width, l_height, l_x, l_y])
            Nil
        })
            Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "composite"), jr.JInt(0), l_width, jr.get(l_left), jr.get(l_top), l_width, l_height, jr.JBool(True)])
            jr.ret(jr.as_i(jr.get(l_end)))
        jr.JNull
    })
}

fn c1_m25__drawband(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_upper, l_lower] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.lt(jr.alen(l_x), jr.JInt(2))) { True -> jr.JBool(True) False -> jr.ne(jr.alen(l_x), jr.alen(l_upper)) }) { True -> jr.JBool(True) False -> jr.ne(jr.alen(l_x), jr.alen(l_lower)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])), "add_1", [jr.new("GDPrimitiveDrawing$Band", [l_x, l_upper, l_lower, this])])
        jr.JNull
    })
}

fn c1_m26__clearshapes(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])), "clear_0", [])
        jr.set_field(this, "strokeIndex", jr.as_i(jr.get_field(this, "nextStroke")))
    jr.JNull
}

fn c1_m27__rectangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_x2, l_y2] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
        jr.call(this, "draw_6", [jr.JBool(False), l_x, l_y, l_x2, l_y2, jr.JInt(1)])
        jr.set_field(jr.call(jr.get_field(this, "strokes"), "get_1", [jr.sub(jr.get_field(this, "strokeIndex"), jr.JInt(2))]), "rectangle", jr.JBool(True))
    jr.JNull
}

fn c1_m28__color(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_change_fill, l_value] = jargs
    let l_value = jr.as_i(l_value)
        case jr.truth(l_change_fill) {
            True -> {
            jr.set_field(this, "fill", jr.as_i(l_value))
            Nil
        }
            False -> {
            jr.set_field(this, "outline", jr.as_i(l_value))
            Nil
        }
        }
    jr.JNull
}

fn c1_m29__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_circle, l_x, l_y, l_end_x, l_end_y, l_size] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_end_x = jr.as_i(l_end_x)
    let l_end_y = jr.as_i(l_end_y)
    let l_size = jr.as_i(l_size)
        jr.while_simple(fn() { jr.le(jr.call(jr.get_field(this, "strokes"), "size_0", []), jr.get_field(this, "strokeIndex")) }, fn() {
            jr.call(jr.get_field(this, "strokes"), "add_1", [jr.new("GDPrimitiveDrawing$Stroke", [])])
            Nil
        })
        let l_stroke = jr.call(jr.get_field(this, "strokes"), "get_1", [jr.get_field(this, "strokeIndex")])
        jr.compound(fn() { jr.get_field(this, "strokeIndex") }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set_field(this, "strokeIndex", jv) })
        jr.set_field(l_stroke, "circle", l_circle)
        jr.set_field(l_stroke, "rectangle", jr.JBool(False))
        jr.set_field(l_stroke, "outlineAlpha", jr.get_field(this, "outlineOpacity"))
        jr.set_field(l_stroke, "x1", l_x)
        jr.set_field(l_stroke, "y1", l_y)
        jr.set_field(l_stroke, "x2", l_end_x)
        jr.set_field(l_stroke, "y2", l_end_y)
        jr.set_field(l_stroke, "size", jr.call_static("Math", "max_2", [jr.JInt(1), l_size]))
        jr.set_field(l_stroke, "fill", case jr.truth(jr.get_field(this, "filled")) { True -> jr.get_field(this, "fill") False -> jr.JInt(-1) })
        jr.set_field(l_stroke, "opacity", jr.get_field(this, "fillOpacity"))
        jr.set_field(l_stroke, "outline", jr.get_field(this, "outline"))
        jr.set_field(l_stroke, "thickness", jr.get_field(this, "outlineSize"))
        jr.call(jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])), "add_1", [l_stroke])
    jr.JNull
}

fn c1_m30__nextframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.not(jr.get_field(this, "clearBetweenFrames"))) {
            True -> {
            jr.set_field(this, "animationList", jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])))
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.compound(fn() { jr.get_field(this, "nextStroke") }, fn(jv) { jr.bxor(jv, jr.JInt(1)) }, fn(jv) { jr.set_field(this, "nextStroke", jv) })
            jr.set_field(this, "strokeIndex", jr.as_i(jr.get_field(this, "nextStroke")))
            jr.set_field(this, "animationList", jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])))
            jr.call(jr.get_field(this, "circularIndexUtil"), "next_0", [])
            jr.call(jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])), "clear_0", [])
            jr.call(jr.get_field(this, "colorAnimationCacheList"), "addAllList_1", [jr.get_field(this, "colorAnimationInUseList")])
            jr.call(jr.get_field(this, "colorAnimationInUseList"), "clear_0", [])
            jr.call(jr.get_field(this, "aRetangleFilledAnimationCacheList"), "addAllList_1", [jr.get_field(this, "aRetangleFilledAnimationInUseList")])
            jr.call(jr.get_field(this, "aRetangleFilledAnimationInUseList"), "clear_0", [])
        jr.JNull
    })
}

fn c1_m31__addfillcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        case jr.truth(jr.eq(jr.call(jr.get_field(this, "colorAnimationCacheList"), "size_0", []), jr.JInt(0))) {
            True -> {
            let l_color_animation = jr.new("Animation", [])
            jr.call(l_color_animation, "setBasicColorP_1", [l_basic_color])
            jr.call(jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])), "add_1", [l_color_animation])
            jr.call(jr.get_field(this, "colorAnimationInUseList"), "add_1", [l_color_animation])
            Nil
        }
            False -> {
            let l_color_animation = jr.call(jr.get_field(this, "colorAnimationCacheList"), "removeAt_1", [jr.sub(jr.call(jr.get_field(this, "colorAnimationCacheList"), "size_0", []), jr.JInt(1))])
            jr.call(l_color_animation, "setBasicColorP_1", [l_basic_color])
            jr.call(jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])), "add_1", [l_color_animation])
            jr.call(jr.get_field(this, "colorAnimationInUseList"), "add_1", [l_color_animation])
            Nil
        }
        }
    jr.JNull
}

fn c1_m32__addfillrectangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_x2, l_y2] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
        case jr.truth(jr.eq(jr.call(jr.get_field(this, "aRetangleFilledAnimationCacheList"), "size_0", []), jr.JInt(0))) {
            True -> {
            let l_rectangle_filled_animation = jr.new("ARectangleFilledAnimation", [])
            jr.set_field(l_rectangle_filled_animation, "x", l_x)
            jr.set_field(l_rectangle_filled_animation, "y", l_y)
            jr.call(l_rectangle_filled_animation, "setWidth_1", [jr.sub(l_x2, l_x)])
            jr.call(l_rectangle_filled_animation, "setHeight_1", [jr.sub(l_y2, l_y)])
            jr.call(jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])), "add_1", [l_rectangle_filled_animation])
            jr.call(jr.get_field(this, "aRetangleFilledAnimationInUseList"), "add_1", [l_rectangle_filled_animation])
            Nil
        }
            False -> {
            let l_rectangle_filled_animation = jr.call(jr.get_field(this, "aRetangleFilledAnimationCacheList"), "removeAt_1", [jr.sub(jr.call(jr.get_field(this, "aRetangleFilledAnimationCacheList"), "size_0", []), jr.JInt(1))])
            jr.set_field(l_rectangle_filled_animation, "x", l_x)
            jr.set_field(l_rectangle_filled_animation, "y", l_y)
            jr.call(l_rectangle_filled_animation, "setWidth_1", [jr.sub(l_x2, l_x)])
            jr.call(l_rectangle_filled_animation, "setHeight_1", [jr.sub(l_y2, l_y)])
            jr.call(jr.aget(jr.get_field(this, "animationListArray"), jr.call(jr.get_field(this, "circularIndexUtil"), "getIndex_0", [])), "add_1", [l_rectangle_filled_animation])
            jr.call(jr.get_field(this, "aRetangleFilledAnimationInUseList"), "add_1", [l_rectangle_filled_animation])
            Nil
        }
        }
    jr.JNull
}

fn c1_m33__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_animation_list = jr.get_field(this, "animationList")
        let l_size = jr.as_i(jr.call(l_animation_list, "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.instance_of(jr.call(l_animation_list, "get_1", [jr.get(l_index)]), "GDPrimitiveDrawing$Stroke")) {
                True -> {
                let l_end = jr.as_i(jr.call(this, "paintStrokes_5", [l_graphics, l_animation_list, jr.get(l_index), l_x, l_y]))
                case jr.truth(jr.gt(l_end, jr.get(l_index))) {
                    True -> {
                    jr.set(l_index, jr.as_i(jr.sub(l_end, jr.JInt(1))))
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            jr.call(jr.call(l_animation_list, "get_1", [jr.get(l_index)]), "paintXY_3", [l_graphics, l_x, l_y])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m34__paintthreedxyz(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        let l_animation_list = jr.get_field(this, "animationList")
        let l_size = jr.as_i(jr.call(l_animation_list, "size_0", []))
        let l_animation = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_animation, jr.call(l_animation_list, "get_1", [jr.get(l_index)]))
            jr.call(jr.get(l_animation), "paintThreedXYZ_4", [l_graphics, l_x, l_y, l_z])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Animation", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPrimitiveDrawing",
        "org.allbinary.game.layer.GDPrimitiveDrawing",
        "Animation",
        [],
        False,
        [#("logUtil", jr.JNull), #("animationListArray", jr.JNull), #("circularIndexUtil", jr.JNull), #("colorAnimationInUseList", jr.JNull), #("colorAnimationCacheList", jr.JNull), #("aRetangleFilledAnimationInUseList", jr.JNull), #("aRetangleFilledAnimationCacheList", jr.JNull), #("animationList", jr.JNull), #("composite", jr.JNull), #("fill", jr.JInt(0)), #("outline", jr.JInt(0)), #("clearBetweenFrames", jr.JBool(False)), #("strokes", jr.JNull), #("strokeIndex", jr.JInt(0)), #("nextStroke", jr.JInt(0)), #("absolute", jr.JBool(False)), #("filled", jr.JBool(False)), #("fillOpacity", jr.JInt(0)), #("outlineSize", jr.JInt(0)), #("outlineOpacity", jr.JInt(0))],
        [],
        [
            jr.Method("over_2", ["int", "int"], True, c1_m11__over), 
            jr.Method("paintStrokes_5", ["Graphics", "BasicArrayList", "int", "int", "int"], False, c1_m12__paintstrokes), 
            jr.Method("drawBand_3", ["intArr", "intArr", "intArr"], False, c1_m25__drawband), 
            jr.Method("clearShapes_0", [], False, c1_m26__clearshapes), 
            jr.Method("rectangle_4", ["int", "int", "int", "int"], False, c1_m27__rectangle), 
            jr.Method("color_2", ["boolean", "int"], False, c1_m28__color), 
            jr.Method("draw_6", ["boolean", "int", "int", "int", "int", "int"], False, c1_m29__draw), 
            jr.Method("nextFrame_0", [], False, c1_m30__nextframe), 
            jr.Method("addFillColor_1", ["BasicColor"], False, c1_m31__addfillcolor), 
            jr.Method("addFillRectangle_4", ["int", "int", "int", "int"], False, c1_m32__addfillrectangle), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m33__paintxy), 
            jr.Method("paintThreedXYZ_4", ["Graphics", "int", "int", "int"], False, c1_m34__paintthreedxyz), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDPrimitiveDrawing$Stroke

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m13__paintwithoutline(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_ax, l_ay, l_bx, l_by] = jargs
    let l_ax = jr.as_i(l_ax)
    let l_ay = jr.as_i(l_ay)
    let l_bx = jr.as_i(l_bx)
    let l_by = jr.as_i(l_by)
    jr.method(fn() {
                let l_size_radius = jr.as_d(case jr.truth(jr.get_field(this, "rectangle")) { True -> jr.JInt(0) False -> case jr.truth(jr.get_field(this, "circle")) { True -> jr.get_field(this, "size") False -> jr.mul(jr.to_d(jr.get_field(this, "size")), jr.JDouble(0.5)) } })
                let l_extent = jr.as_i(jr.add(jr.to_i(jr.call_static("Math", "ceil_1", [l_size_radius])), jr.get_field(this, "thickness")))
                let l_min_x = jr.as_i(jr.call_static("Math", "min_2", [l_ax, l_bx]))
                let l_min_y = jr.as_i(jr.call_static("Math", "min_2", [l_ay, l_by]))
                let l_max_x = jr.as_i(jr.call_static("Math", "max_2", [l_ax, l_bx]))
                let l_max_y = jr.as_i(jr.call_static("Math", "max_2", [l_ay, l_by]))
                let l_left = jr.as_i(jr.call_static("Math", "max_2", [jr.call(l_graphics, "getClipX_0", []), jr.sub(l_min_x, l_extent)]))
                let l_top = jr.as_i(jr.call_static("Math", "max_2", [jr.call(l_graphics, "getClipY_0", []), jr.sub(l_min_y, l_extent)]))
                let l_right = jr.as_i(jr.call_static("Math", "min_2", [jr.add(jr.call(l_graphics, "getClipX_0", []), jr.call(l_graphics, "getClipWidth_0", [])), jr.add(jr.add(l_max_x, l_extent), jr.JInt(1))]))
                let l_bottom = jr.as_i(jr.call_static("Math", "min_2", [jr.add(jr.call(l_graphics, "getClipY_0", []), jr.call(l_graphics, "getClipHeight_0", [])), jr.add(jr.add(l_max_y, l_extent), jr.JInt(1))]))
                let l_width = jr.as_i(jr.sub(l_right, l_left))
                let l_height = jr.as_i(jr.sub(l_bottom, l_top))
                case jr.truth(case jr.truth(jr.le(l_width, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.lt(jr.alen(jr.get_field(this, "pixels")), jr.mul(l_width, l_height))) {
                True -> {
                jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(l_width, l_height)]))
                Nil
            }
                False -> Nil
            }
                let l_inside = jr.as_i(case jr.truth(jr.lt(jr.get_field(this, "fill"), jr.JInt(0))) { True -> jr.JInt(0) False -> jr.bor(jr.shl(jr.get_field(this, "opacity"), jr.JInt(24)), jr.band(jr.get_field(this, "fill"), jr.JInt(jr.wrap_i(0xffffff)))) })
                let l_outside = jr.as_i(case jr.truth(jr.lt(jr.get_field(this, "outline"), jr.JInt(0))) { True -> jr.JInt(0) False -> jr.bor(jr.shl(jr.get_field(this, "outlineAlpha"), jr.JInt(24)), jr.band(jr.get_field(this, "outline"), jr.JInt(jr.wrap_i(0xffffff)))) })
                let l_dx = jr.as_d(jr.to_d(jr.sub(l_bx, l_ax)))
                let l_dy = jr.as_d(jr.to_d(jr.sub(l_by, l_ay)))
                let l_length = jr.as_d(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)))
                let l_edge = jr.as_d(jr.add(l_size_radius, jr.to_d(jr.get_field(this, "thickness"))))
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                {
                let l_row = jr.cell(jr.as_i(l_top))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), l_bottom) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                {
                    let l_col = jr.cell(jr.as_i(l_left))
                    jr.for_simple(fn() { jr.lt(jr.get(l_col), l_right) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(jr.get_field(this, "rectangle")) {
                        True -> {
                        let l_distance = jr.as_i(jr.call_static("Math", "max_2", [jr.call_static("Math", "max_2", [jr.sub(l_min_x, jr.get(l_col)), jr.add(jr.sub(jr.get(l_col), l_max_x), jr.JInt(1))]), jr.call_static("Math", "max_2", [jr.sub(l_min_y, jr.get(l_row)), jr.add(jr.sub(jr.get(l_row), l_max_y), jr.JInt(1))])]))
                        jr.aset(jr.get_field(this, "pixels"), jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True), jr.as_i(case jr.truth(jr.le(l_distance, jr.JInt(0))) { True -> l_inside False -> case jr.truth(jr.le(l_distance, jr.get_field(this, "thickness"))) { True -> l_outside False -> jr.JInt(0) } }))
                        Nil
                    }
                        False -> {
                        let l_s = jr.as_d(case jr.truth(jr.eq(l_length, jr.JDouble(0.0))) { True -> jr.JInt(0) False -> jr.call_static("Math", "min_2", [jr.JInt(1), jr.call_static("Math", "max_2", [jr.JInt(0), jr.div(jr.add(jr.mul(jr.to_d(jr.sub(jr.get(l_col), l_ax)), l_dx), jr.mul(jr.to_d(jr.sub(jr.get(l_row), l_ay)), l_dy)), l_length)])]) })
                        let l_x = jr.as_d(jr.sub(jr.to_d(jr.sub(jr.get(l_col), l_ax)), jr.mul(l_s, l_dx)))
                        let l_y = jr.as_d(jr.sub(jr.to_d(jr.sub(jr.get(l_row), l_ay)), jr.mul(l_s, l_dy)))
                        let l_square = jr.as_d(jr.add(jr.mul(l_x, l_x), jr.mul(l_y, l_y)))
                        jr.aset(jr.get_field(this, "pixels"), jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True), jr.as_i(case jr.truth(jr.le(l_square, jr.mul(l_size_radius, l_size_radius))) { True -> l_inside False -> case jr.truth(jr.le(l_square, jr.mul(l_edge, l_edge))) { True -> l_outside False -> jr.JInt(0) } }))
                        Nil
                    }
                    }
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
                jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), l_width, l_left, l_top, l_width, l_height, jr.JBool(True)])
        jr.JNull
    })
}

fn c2_m15__paintfill(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_ax, l_ay, l_bx, l_by] = jargs
    let l_ax = jr.as_i(l_ax)
    let l_ay = jr.as_i(l_ay)
    let l_bx = jr.as_i(l_bx)
    let l_by = jr.as_i(l_by)
    jr.method(fn() {
                case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "opacity"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(jr.get_field(this, "fill"), jr.JInt(0)) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_radius = jr.as_i(case jr.truth(jr.get_field(this, "circle")) { True -> jr.get_field(this, "size") False -> jr.div(jr.add(jr.get_field(this, "size"), jr.JInt(1)), jr.JInt(2)) })
                let l_left = jr.as_i(jr.call_static("Math", "max_2", [jr.call(l_graphics, "getClipX_0", []), jr.sub(jr.call_static("Math", "min_2", [l_ax, l_bx]), l_radius)]))
                let l_top = jr.as_i(jr.call_static("Math", "max_2", [jr.call(l_graphics, "getClipY_0", []), jr.sub(jr.call_static("Math", "min_2", [l_ay, l_by]), l_radius)]))
                let l_right = jr.as_i(jr.call_static("Math", "min_2", [jr.add(jr.call(l_graphics, "getClipX_0", []), jr.call(l_graphics, "getClipWidth_0", [])), jr.add(jr.add(jr.call_static("Math", "max_2", [l_ax, l_bx]), l_radius), jr.JInt(1))]))
                let l_bottom = jr.as_i(jr.call_static("Math", "min_2", [jr.add(jr.call(l_graphics, "getClipY_0", []), jr.call(l_graphics, "getClipHeight_0", [])), jr.add(jr.add(jr.call_static("Math", "max_2", [l_ay, l_by]), l_radius), jr.JInt(1))]))
                let l_width = jr.as_i(jr.sub(l_right, l_left))
                let l_height = jr.as_i(jr.sub(l_bottom, l_top))
                case jr.truth(case jr.truth(jr.le(l_width, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.lt(jr.alen(jr.get_field(this, "pixels")), jr.mul(l_width, l_height))) {
                True -> {
                jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(l_width, l_height)]))
                Nil
            }
                False -> Nil
            }
                jr.call_static("Arrays", "fill_4", [jr.get_field(this, "pixels"), jr.JInt(0), jr.mul(l_width, l_height), jr.JInt(0)])
                jr.call(this, "raster_7", [jr.get_field(this, "pixels"), l_left, l_top, l_width, l_height, jr.sub(l_ax, jr.get_field(this, "x1")), jr.sub(l_ay, jr.get_field(this, "y1"))])
                jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), l_width, l_left, l_top, l_width, l_height, jr.JBool(True)])
        jr.JNull
    })
}

fn c2_m16__raster(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffer, l_min_x, l_min_y, l_width, l_height, l_origin_x, l_origin_y] = jargs
    let l_min_x = jr.as_i(l_min_x)
    let l_min_y = jr.as_i(l_min_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_origin_x = jr.as_i(l_origin_x)
    let l_origin_y = jr.as_i(l_origin_y)
    jr.method(fn() {
                case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "opacity"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(jr.get_field(this, "fill"), jr.JInt(0)) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_ax = jr.as_i(jr.add(l_origin_x, jr.get_field(this, "x1")))
                let l_ay = jr.as_i(jr.add(l_origin_y, jr.get_field(this, "y1")))
                let l_bx = jr.as_i(case jr.truth(jr.get_field(this, "circle")) { True -> l_ax False -> jr.add(l_origin_x, jr.get_field(this, "x2")) })
                let l_by = jr.as_i(case jr.truth(jr.get_field(this, "circle")) { True -> l_ay False -> jr.add(l_origin_y, jr.get_field(this, "y2")) })
                let l_radius = jr.as_i(case jr.truth(jr.get_field(this, "circle")) { True -> jr.get_field(this, "size") False -> jr.div(jr.add(jr.get_field(this, "size"), jr.JInt(1)), jr.JInt(2)) })
                let l_left = jr.as_i(jr.call_static("Math", "max_2", [l_min_x, jr.sub(jr.call_static("Math", "min_2", [l_ax, l_bx]), l_radius)]))
                let l_top = jr.as_i(jr.call_static("Math", "max_2", [l_min_y, jr.sub(jr.call_static("Math", "min_2", [l_ay, l_by]), l_radius)]))
                let l_right = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_min_x, l_width), jr.add(jr.add(jr.call_static("Math", "max_2", [l_ax, l_bx]), l_radius), jr.JInt(1))]))
                let l_bottom = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_min_y, l_height), jr.add(jr.add(jr.call_static("Math", "max_2", [l_ay, l_by]), l_radius), jr.JInt(1))]))
                let l_color = jr.as_i(jr.bor(jr.shl(jr.get_field(this, "opacity"), jr.JInt(24)), jr.band(jr.get_field(this, "fill"), jr.JInt(jr.wrap_i(0xffffff)))))
                let l_dx = jr.as_d(jr.to_d(jr.sub(l_bx, l_ax)))
                let l_dy = jr.as_d(jr.to_d(jr.sub(l_by, l_ay)))
                let l_length = jr.as_d(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)))
                let l_extent = jr.as_d(case jr.truth(jr.get_field(this, "circle")) { True -> jr.get_field(this, "size") False -> jr.mul(jr.to_d(jr.get_field(this, "size")), jr.JDouble(0.5)) })
                {
                let l_row = jr.cell(jr.as_i(l_top))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), l_bottom) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.add(jr.mul(jr.sub(jr.get(l_row), l_min_y), l_width), l_left), l_min_x)))
                {
                    let l_col = jr.cell(jr.as_i(l_left))
                    jr.for_simple(fn() { jr.lt(jr.get(l_col), l_right) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                    let l_t = jr.as_d(case jr.truth(jr.eq(l_length, jr.JDouble(0.0))) { True -> jr.JInt(0) False -> jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(1), jr.div(jr.add(jr.mul(jr.to_d(jr.sub(jr.get(l_col), l_ax)), l_dx), jr.mul(jr.to_d(jr.sub(jr.get(l_row), l_ay)), l_dy)), l_length)])]) })
                    let l_x = jr.as_d(jr.sub(jr.to_d(jr.sub(jr.get(l_col), l_ax)), jr.mul(l_t, l_dx)))
                    let l_y = jr.as_d(jr.sub(jr.to_d(jr.sub(jr.get(l_row), l_ay)), jr.mul(l_t, l_dy)))
                    case jr.truth(jr.le(jr.add(jr.mul(l_x, l_x), jr.mul(l_y, l_y)), jr.mul(l_extent, l_extent))) {
                        True -> {
                        jr.aset(l_buffer, jr.get(l_index), jr.as_i(jr.call_static("GDPrimitiveDrawing", "over_2", [l_color, jr.aget(l_buffer, jr.get(l_index))])))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
        jr.JNull
    })
}

fn c2_m17__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
                let l_ax = jr.as_i(jr.add(l_x, jr.get_field(this, "x1")))
                let l_ay = jr.as_i(jr.add(l_y, jr.get_field(this, "y1")))
                case jr.truth(case jr.truth(jr.get_field(this, "rectangle")) { True -> jr.JBool(True) False -> jr.lt(jr.get_field(this, "outlineAlpha"), jr.JInt(255)) }) {
                True -> {
                jr.call(this, "paintWithOutline_5", [l_graphics, l_ax, l_ay, case jr.truth(jr.get_field(this, "circle")) { True -> l_ax False -> jr.add(l_x, jr.get_field(this, "x2")) }, case jr.truth(jr.get_field(this, "circle")) { True -> l_ay False -> jr.add(l_y, jr.get_field(this, "y2")) }])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.lt(jr.get_field(this, "opacity"), jr.JInt(255))) {
                True -> {
                jr.call(this, "paintFill_5", [l_graphics, l_ax, l_ay, case jr.truth(jr.get_field(this, "circle")) { True -> l_ax False -> jr.add(l_x, jr.get_field(this, "x2")) }, case jr.truth(jr.get_field(this, "circle")) { True -> l_ay False -> jr.add(l_y, jr.get_field(this, "y2")) }])
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.get_field(this, "circle")) {
                True -> {
                case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "fill"), jr.JInt(0))) { True -> jr.eq(jr.get_field(this, "opacity"), jr.JInt(255)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_graphics, "setColor_1", [jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "fill"))])
                    jr.call(l_graphics, "fillArc_6", [jr.sub(l_ax, jr.get_field(this, "size")), jr.sub(l_ay, jr.get_field(this, "size")), jr.mul(jr.JInt(2), jr.get_field(this, "size")), jr.mul(jr.JInt(2), jr.get_field(this, "size")), jr.JInt(0), jr.JInt(360)])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ge(jr.get_field(this, "outline"), jr.JInt(0))) {
                    True -> {
                    jr.call(l_graphics, "setColor_1", [jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "outline"))])
                    {
                        let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.get_field(this, "thickness")) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                        let l_radius = jr.as_i(jr.add(jr.get_field(this, "size"), jr.get(l_i)))
                        jr.call(l_graphics, "drawArc_6", [jr.sub(l_ax, l_radius), jr.sub(l_ay, l_radius), jr.mul(jr.JInt(2), l_radius), jr.mul(jr.JInt(2), l_radius), jr.JInt(0), jr.JInt(360)])
                        Nil
                    })
                        Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_bx = jr.as_i(jr.add(l_x, jr.get_field(this, "x2")))
                let l_by = jr.as_i(jr.add(l_y, jr.get_field(this, "y2")))
                let l_horizontal = jr.ge(jr.call_static("Math", "abs_1", [jr.sub(l_bx, l_ax)]), jr.call_static("Math", "abs_1", [jr.sub(l_by, l_ay)]))
                let l_first = jr.as_i(jr.neg(jr.div(jr.get_field(this, "size"), jr.JInt(2))))
                {
                let l_index = jr.cell(jr.as_i(jr.neg(jr.get_field(this, "thickness"))))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.add(jr.get_field(this, "size"), jr.get_field(this, "thickness"))) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.get(l_index), jr.JInt(0))) { True -> jr.lt(jr.get(l_index), jr.get_field(this, "size")) False -> jr.JBool(False) }) { True -> jr.lt(jr.get_field(this, "opacity"), jr.JInt(255)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_color = jr.as_i(case jr.truth(case jr.truth(jr.lt(jr.get(l_index), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(jr.get(l_index), jr.get_field(this, "size")) }) { True -> jr.get_field(this, "outline") False -> jr.get_field(this, "fill") })
                case jr.truth(jr.lt(l_color, jr.JInt(0))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_graphics, "setColor_1", [jr.bor(jr.JInt(jr.wrap_i(0xff000000)), l_color)])
                let l_dx = jr.as_i(case jr.truth(l_horizontal) { True -> jr.JInt(0) False -> jr.add(l_first, jr.get(l_index)) })
                let l_dy = jr.as_i(case jr.truth(l_horizontal) { True -> jr.add(l_first, jr.get(l_index)) False -> jr.JInt(0) })
                jr.call(l_graphics, "drawLine_4", [jr.add(l_ax, l_dx), jr.add(l_ay, l_dy), jr.add(l_bx, l_dx), jr.add(l_by, l_dy)])
                Nil
            })
                Nil
            }
        jr.JNull
    })
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Animation", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDPrimitiveDrawing$Stroke",
        "org.allbinary.game.layer.GDPrimitiveDrawing$Stroke",
        "Animation",
        [],
        False,
        [#("x1", jr.JInt(0)), #("y1", jr.JInt(0)), #("x2", jr.JInt(0)), #("y2", jr.JInt(0)), #("size", jr.JInt(0)), #("fill", jr.JInt(0)), #("outline", jr.JInt(0)), #("thickness", jr.JInt(0)), #("opacity", jr.JInt(0)), #("circle", jr.JBool(False)), #("rectangle", jr.JBool(False)), #("outlineAlpha", jr.JInt(0)), #("pixels", jr.JNull)],
        [],
        [
            jr.Method("paintWithOutline_5", ["Graphics", "int", "int", "int", "int"], False, c2_m13__paintwithoutline), 
            jr.Method("paintFill_5", ["Graphics", "int", "int", "int", "int"], False, c2_m15__paintfill), 
            jr.Method("raster_7", ["intArr", "int", "int", "int", "int", "int", "int"], False, c2_m16__raster), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c2_m17__paintxy), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDPrimitiveDrawing$Band

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m8__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_left, l_top] = jargs
    let l_left = jr.as_i(l_left)
    let l_top = jr.as_i(l_top)
    jr.method(fn() {
                case jr.truth(jr.ge(jr.get_field(this, "fill"), jr.JInt(0))) {
                True -> {
                jr.call(l_graphics, "setColor_1", [jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "fill"))])
                let l_min = jr.as_i(jr.sub(jr.call(l_graphics, "getClipX_0", []), l_left))
                let l_max = jr.as_i(jr.add(l_min, jr.call(l_graphics, "getClipWidth_0", [])))
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(1)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "x"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    let l_start = jr.as_i(jr.aget(jr.get_field(this, "x"), jr.sub(jr.get(l_i), jr.JInt(1))))
                    let l_width = jr.as_i(jr.sub(jr.aget(jr.get_field(this, "x"), jr.get(l_i)), l_start))
                    let l_end = jr.as_i(jr.call_static("Math", "min_2", [l_max, jr.aget(jr.get_field(this, "x"), jr.get(l_i))]))
                    {
                        let l_column = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [l_min, l_start])))
                        jr.for_simple(fn() { jr.lt(jr.get(l_column), l_end) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                        let l_fraction = jr.as_d(jr.div(jr.to_d(jr.sub(jr.get(l_column), l_start)), jr.to_d(l_width)))
                        let l_a = jr.as_i(jr.add(jr.aget(jr.get_field(this, "upper"), jr.sub(jr.get(l_i), jr.JInt(1))), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_fraction, jr.to_d(jr.sub(jr.aget(jr.get_field(this, "upper"), jr.get(l_i)), jr.aget(jr.get_field(this, "upper"), jr.sub(jr.get(l_i), jr.JInt(1))))))]))))
                        let l_b = jr.as_i(jr.add(jr.aget(jr.get_field(this, "lower"), jr.sub(jr.get(l_i), jr.JInt(1))), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_fraction, jr.to_d(jr.sub(jr.aget(jr.get_field(this, "lower"), jr.get(l_i)), jr.aget(jr.get_field(this, "lower"), jr.sub(jr.get(l_i), jr.JInt(1))))))]))))
                        jr.call(l_graphics, "drawLine_4", [jr.add(l_left, jr.get(l_column)), jr.add(l_top, l_a), jr.add(l_left, jr.get(l_column)), jr.add(l_top, l_b)])
                        Nil
                    })
                        Nil
                    }
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.lt(jr.get_field(this, "outline"), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                jr.call(l_graphics, "setColor_1", [jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "outline"))])
                {
                let l_offset = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_offset), jr.get_field(this, "thickness")) }, fn() { jr.incr(fn() { jr.get(l_offset) }, fn(jv) { jr.set(l_offset, jv) }, 1, True) Nil }, fn() {
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(1)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "x"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    jr.call(l_graphics, "drawLine_4", [jr.add(l_left, jr.aget(jr.get_field(this, "x"), jr.sub(jr.get(l_i), jr.JInt(1)))), jr.sub(jr.add(l_top, jr.aget(jr.get_field(this, "upper"), jr.sub(jr.get(l_i), jr.JInt(1)))), jr.get(l_offset)), jr.add(l_left, jr.aget(jr.get_field(this, "x"), jr.get(l_i))), jr.sub(jr.add(l_top, jr.aget(jr.get_field(this, "upper"), jr.get(l_i))), jr.get(l_offset))])
                    jr.call(l_graphics, "drawLine_4", [jr.add(l_left, jr.aget(jr.get_field(this, "x"), jr.sub(jr.get(l_i), jr.JInt(1)))), jr.add(jr.add(l_top, jr.aget(jr.get_field(this, "lower"), jr.sub(jr.get(l_i), jr.JInt(1)))), jr.get(l_offset)), jr.add(l_left, jr.aget(jr.get_field(this, "x"), jr.get(l_i))), jr.add(jr.add(l_top, jr.aget(jr.get_field(this, "lower"), jr.get(l_i))), jr.get(l_offset))])
                    Nil
                })
                    Nil
                }
                let l_last = jr.as_i(jr.sub(jr.alen(jr.get_field(this, "x")), jr.JInt(1)))
                jr.call(l_graphics, "drawLine_4", [jr.add(jr.add(l_left, jr.aget(jr.get_field(this, "x"), l_last)), jr.get(l_offset)), jr.add(l_top, jr.aget(jr.get_field(this, "upper"), l_last)), jr.add(jr.add(l_left, jr.aget(jr.get_field(this, "x"), l_last)), jr.get(l_offset)), jr.add(l_top, jr.aget(jr.get_field(this, "lower"), l_last))])
                Nil
            })
                Nil
            }
        jr.JNull
    })
}

fn c3_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_upper, l_lower, l_painter] = jargs
    jr.super_init("Animation", this, [])
    c3_jfields(this)
            jr.set_field(this, "x", l_x)
            jr.set_field(this, "upper", l_upper)
            jr.set_field(this, "lower", l_lower)
            jr.set_field(this, "fill", jr.as_i(case jr.truth(case jr.truth(jr.get_field(l_painter, "filled")) { True -> jr.gt(jr.get_field(l_painter, "fillOpacity"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.get_field(l_painter, "fill") False -> jr.JInt(-1) }))
            jr.set_field(this, "outline", jr.as_i(case jr.truth(jr.gt(jr.get_field(l_painter, "outlineOpacity"), jr.JInt(0))) { True -> jr.get_field(l_painter, "outline") False -> jr.JInt(-1) }))
            jr.set_field(this, "thickness", jr.as_i(jr.get_field(l_painter, "outlineSize")))
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDPrimitiveDrawing$Band",
        "org.allbinary.game.layer.GDPrimitiveDrawing$Band",
        "Animation",
        [],
        False,
        [#("x", jr.JNull), #("upper", jr.JNull), #("lower", jr.JNull), #("fill", jr.JInt(0)), #("outline", jr.JInt(0)), #("thickness", jr.JInt(0))],
        [],
        [
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c3_m8__paintxy), 
            jr.Method("jinit_4", ["intArr", "intArr", "intArr", "GDPrimitiveDrawing"], False, c3_jinit7)],
        c3_jfields,
        c3_jclinit,
    )
}

