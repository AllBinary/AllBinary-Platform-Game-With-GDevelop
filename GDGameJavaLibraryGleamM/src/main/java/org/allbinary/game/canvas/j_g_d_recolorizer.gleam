// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GDRecolorizer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "rendered", jr.new("HashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDRecolorizer", "EMPTY", jr.new("GDRecolorizer", []))
    jr.JNull
}

fn c1_m9__apply(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_pixels, l_rules] = jargs
        let l_pixel = jr.new("GDRecolorizer$Hsl", [jr.JInt(0)])
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.alen(l_pixels)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_color = jr.as_i(jr.aget(l_pixels, jr.get(l_i)))
            case jr.truth(jr.eq(jr.ushr(l_color, jr.JInt(24)), jr.JInt(0))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.call(l_pixel, "set_1", [l_color])
            {
                let l_j = jr.cell(jr.as_i(jr.sub(jr.alen(l_rules), jr.JInt(1))))
                jr.for_loop("", fn() { jr.ge(jr.get(l_j), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_j) }, fn(jv) { jr.set(l_j, jv) }, -1, True) Nil }, fn() {
                case jr.truth(jr.call(jr.aget(l_rules, jr.get(l_j)), "matches_1", [l_pixel])) {
                    True -> {
                    jr.aset(l_pixels, jr.get(l_i), jr.as_i(jr.bor(jr.band(l_color, jr.JInt(jr.wrap_i(0xff000000))), jr.call(jr.aget(l_rules, jr.get(l_j)), "rgb_1", [l_pixel]))))
                    jr.brk("")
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
    jr.JNull
}

fn c1_m10__frame(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation, l_frame] = jargs
    let l_animation = jr.as_i(l_animation)
    let l_frame = jr.as_i(l_frame)
        let l_frames = jr.aget(jr.get_field(this, "sources"), jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [l_animation, jr.sub(jr.alen(jr.get_field(this, "sources")), jr.JInt(1))])]))
        let l_source = jr.aget(l_frames, jr.call_static("Math", "floorMod_2", [l_frame, jr.alen(l_frames)]))
        case jr.truth(jr.not(jr.call(jr.get_field(this, "rendered"), "containsKey_1", [l_source]))) {
            True -> {
            let l_image = jr.call(l_source, "getSource_0", [])
            let l_width = jr.as_i(jr.call(l_image, "getWidth_0", []))
            let l_height = jr.as_i(jr.call(l_image, "getHeight_0", []))
            let l_pixels = jr.new_array("I", 1, [jr.mul(l_width, l_height)])
            jr.call(l_image, "getRGB_7", [l_pixels, jr.JInt(0), l_width, jr.JInt(0), jr.JInt(0), l_width, l_height])
            jr.call_static("GDRecolorizer", "apply_2", [l_pixels, jr.get_field(this, "rules")])
            let l_mapped = jr.new("GDWorldImage", [l_image])
            jr.call(l_mapped, "setFrame_1", [l_pixels])
            jr.call(jr.get_field(this, "rendered"), "put_2", [l_source, l_mapped])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "rendered"), "get_1", [l_source])
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "rules", jr.new_array("L", 1, [jr.JInt(0)]))
        jr.set_field(this, "sources", jr.new_array("L", 2, [jr.JInt(0), jr.JInt(0)]))
    this
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_previous, l_sources, l_rule] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "sources", l_sources)
        jr.set_field(this, "rules", jr.new_array("L", 1, [jr.add(jr.alen(jr.get_field(l_previous, "rules")), jr.JInt(1))]))
        jr.call_static("System", "arraycopy_5", [jr.get_field(l_previous, "rules"), jr.JInt(0), jr.get_field(this, "rules"), jr.JInt(0), jr.alen(jr.get_field(l_previous, "rules"))])
        jr.aset(jr.get_field(this, "rules"), jr.alen(jr.get_field(l_previous, "rules")), l_rule)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDRecolorizer",
        "org.allbinary.game.canvas.GDRecolorizer",
        "Object",
        [],
        False,
        [#("rules", jr.JNull), #("sources", jr.JNull), #("rendered", jr.JNull)],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("apply_2", ["intArr", "GDRecolorizer$RuleArr"], True, c1_m9__apply), 
            jr.Method("frame_2", ["int", "int"], False, c1_m10__frame), 
            jr.Method("jinit_0", [], False, c1_jinit5), 
            jr.Method("jinit_3", ["GDRecolorizer", "GDWorldImageArrArr", "GDRecolorizer$Rule"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDRecolorizer$Hsl

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m5__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_color] = jargs
    let l_color = jr.as_i(l_color)
            let l_r = jr.as_d(jr.div(jr.to_d(jr.band(jr.shr(l_color, jr.JInt(16)), jr.JInt(255))), jr.JDouble(255.0)))
            let l_g = jr.as_d(jr.div(jr.to_d(jr.band(jr.shr(l_color, jr.JInt(8)), jr.JInt(255))), jr.JDouble(255.0)))
            let l_b = jr.as_d(jr.div(jr.to_d(jr.band(l_color, jr.JInt(255))), jr.JDouble(255.0)))
            let l_high = jr.as_d(jr.call_static("Math", "max_2", [l_r, jr.call_static("Math", "max_2", [l_g, l_b])]))
            let l_low = jr.as_d(jr.call_static("Math", "min_2", [l_r, jr.call_static("Math", "min_2", [l_g, l_b])]))
            let l_range = jr.as_d(jr.sub(l_high, l_low))
            jr.set_field(this, "lightness", jr.as_d(jr.div(jr.add(l_high, l_low), jr.JDouble(2.0))))
            case jr.truth(jr.eq(l_range, jr.JDouble(0.0))) {
                True -> {
                jr.set_field(this, "hue", jr.as_d(jr.JDouble(0.0)))
                jr.set_field(this, "saturation", jr.as_d(jr.JDouble(0.0)))
                Nil
            }
                False -> {
                jr.set_field(this, "saturation", jr.as_d(jr.div(l_range, case jr.truth(jr.gt(jr.get_field(this, "lightness"), jr.JDouble(0.5))) { True -> jr.sub(jr.sub(jr.JDouble(2.0), l_high), l_low) False -> jr.add(l_high, l_low) })))
                case jr.truth(jr.eq(l_high, l_r)) {
                    True -> {
                    jr.set_field(this, "hue", jr.as_d(jr.add(jr.div(jr.sub(l_g, l_b), l_range), jr.to_d(case jr.truth(jr.lt(l_g, l_b)) { True -> jr.JInt(6) False -> jr.JInt(0) }))))
                    Nil
                }
                    False -> case jr.truth(jr.eq(l_high, l_g)) {
                    True -> {
                    jr.set_field(this, "hue", jr.as_d(jr.add(jr.div(jr.sub(l_b, l_r), l_range), jr.JDouble(2.0))))
                    Nil
                }
                    False -> {
                    jr.set_field(this, "hue", jr.as_d(jr.add(jr.div(jr.sub(l_r, l_g), l_range), jr.JDouble(4.0))))
                    Nil
                }
                }
                }
                jr.compound(fn() { jr.get_field(this, "hue") }, fn(jv) { jr.div(jv, jr.JDouble(6.0)) }, fn(jv) { jr.set_field(this, "hue", jv) })
                Nil
            }
            }
    jr.JNull
}

fn c2_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_color] = jargs
    let l_color = jr.as_i(l_color)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.call(this, "set_1", [l_color])
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDRecolorizer$Hsl",
        "org.allbinary.game.canvas.GDRecolorizer$Hsl",
        "Object",
        [],
        False,
        [#("hue", jr.JDouble(0.0)), #("saturation", jr.JDouble(0.0)), #("lightness", jr.JDouble(0.0))],
        [],
        [
            jr.Method("set_1", ["int"], False, c2_m5__set), 
            jr.Method("jinit_1", ["int"], False, c2_jinit4)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDRecolorizer$Rule

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m7__clamp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(1), l_value])]))
}

fn c3_m8__wrap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_d(jr.sub(l_value, jr.call_static("Math", "floor_1", [l_value])))
}

fn c3_m9__matches(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_pixel] = jargs
            let l_difference = jr.as_d(jr.sub(jr.call_static("GDRecolorizer$Rule", "wrap_1", [jr.add(jr.sub(jr.get_field(l_pixel, "hue"), jr.get_field(jr.get_field(this, "from"), "hue")), jr.JDouble(0.5))]), jr.JDouble(0.5)))
    case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "hueScope"), jr.JDouble(0.5))) { True -> jr.JBool(True) False -> jr.le(jr.call_static("Math", "abs_1", [l_difference]), jr.get_field(this, "hueScope")) }) { True -> jr.le(jr.call_static("Math", "abs_1", [jr.sub(jr.get_field(l_pixel, "saturation"), jr.get_field(jr.get_field(this, "from"), "saturation"))]), jr.get_field(this, "saturationScope")) False -> jr.JBool(False) }) { True -> jr.le(jr.call_static("Math", "abs_1", [jr.sub(jr.get_field(l_pixel, "lightness"), jr.get_field(jr.get_field(this, "from"), "lightness"))]), jr.get_field(this, "lightnessScope")) False -> jr.JBool(False) }
}

fn c3_m10__rgb(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_pixel] = jargs
            let l_hue = jr.as_d(jr.mul(jr.JInt(360), case jr.truth(jr.eq(jr.get_field(l_pixel, "saturation"), jr.JInt(0))) { True -> jr.get_field(jr.get_field(this, "to"), "hue") False -> jr.call_static("GDRecolorizer$Rule", "wrap_1", [jr.add(jr.sub(jr.get_field(l_pixel, "hue"), jr.get_field(jr.get_field(this, "from"), "hue")), jr.get_field(jr.get_field(this, "to"), "hue"))]) }))
            let l_saturation = jr.as_d(case jr.truth(jr.gt(jr.get_field(l_pixel, "lightness"), jr.JDouble(0.999))) { True -> jr.get_field(jr.get_field(this, "to"), "saturation") False -> jr.call_static("GDRecolorizer$Rule", "clamp_1", [jr.sub(jr.add(jr.get_field(l_pixel, "saturation"), jr.get_field(jr.get_field(this, "to"), "saturation")), jr.get_field(jr.get_field(this, "from"), "saturation"))]) })
            let l_lightness = jr.as_d(jr.call_static("GDRecolorizer$Rule", "clamp_1", [jr.sub(jr.add(jr.get_field(l_pixel, "lightness"), jr.get_field(jr.get_field(this, "to"), "lightness")), jr.get_field(jr.get_field(this, "from"), "lightness"))]))
    jr.as_i(jr.bor(jr.bor(jr.shl(jr.call_static("GDInstructionOperands", "channel_4", [l_hue, l_saturation, l_lightness, jr.JInt(0)]), jr.JInt(16)), jr.shl(jr.call_static("GDInstructionOperands", "channel_4", [l_hue, l_saturation, l_lightness, jr.JInt(8)]), jr.JInt(8))), jr.call_static("GDInstructionOperands", "channel_4", [l_hue, l_saturation, l_lightness, jr.JInt(4)])))
}

fn c3_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_from, l_to, l_hue, l_saturation, l_lightness] = jargs
    let l_from = jr.as_i(l_from)
    let l_to = jr.as_i(l_to)
    let l_hue = jr.as_d(l_hue)
    let l_saturation = jr.as_d(l_saturation)
    let l_lightness = jr.as_d(l_lightness)
    jr.super_init("Object", this, [])
    c3_jfields(this)
            jr.set_field(this, "from", jr.new("GDRecolorizer$Hsl", [l_from]))
            jr.set_field(this, "to", jr.new("GDRecolorizer$Hsl", [l_to]))
            jr.set_field(this, "hueScope", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.div(l_hue, jr.JDouble(360.0))])))
            jr.set_field(this, "saturationScope", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.div(l_saturation, jr.JDouble(100.0))])))
            jr.set_field(this, "lightnessScope", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.div(l_lightness, jr.JDouble(100.0))])))
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDRecolorizer$Rule",
        "org.allbinary.game.canvas.GDRecolorizer$Rule",
        "Object",
        [],
        False,
        [#("from", jr.JNull), #("to", jr.JNull), #("hueScope", jr.JDouble(0.0)), #("saturationScope", jr.JDouble(0.0)), #("lightnessScope", jr.JDouble(0.0))],
        [],
        [
            jr.Method("clamp_1", ["double"], True, c3_m7__clamp), 
            jr.Method("wrap_1", ["double"], True, c3_m8__wrap), 
            jr.Method("matches_1", ["GDRecolorizer$Hsl"], False, c3_m9__matches), 
            jr.Method("rgb_1", ["GDRecolorizer$Hsl"], False, c3_m10__rgb), 
            jr.Method("jinit_5", ["int", "int", "double", "double", "double"], False, c3_jinit6)],
        c3_jfields,
        c3_jclinit,
    )
}

