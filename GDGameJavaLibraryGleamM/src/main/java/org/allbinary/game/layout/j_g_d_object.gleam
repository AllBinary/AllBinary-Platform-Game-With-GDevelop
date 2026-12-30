// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDObject

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "noDecimalTrigTable", jr.call_static("NoDecimalTrigTable", "getInstance_0", []))
    jr.set_field(this, "initialVariables", jr.call_static("GDInitialVariables", "getInstance_0", []))
    jr.set_field(this, "behaviorArray", jr.new_array("L", 1, [jr.get_field(jr.call_static("GDBehaviorUtil", "getInstance_0", []), "MAX")]))
    jr.set_field(this, "isBehaviorEnabledArray", jr.new_array("Z", 1, [jr.JInt(10)]))
    jr.set_field(this, "hasBehaviorArray", jr.new_array("Z", 1, [jr.JInt(10)]))
    jr.set_field(this, "gdLayerName", jr.JStr(""))
    jr.set_field(this, "sharedFrame", jr.get_static("GDObject", "NO_SHARED_FRAME"))
    jr.set_field(this, "scaleX", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "scaleY", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "initScaleX", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "initScaleY", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "customScale", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "video", jr.get_static("GDVideoTimeline", "EMPTY"))
    jr.set_field(this, "turrets", jr.get_static("GDObject", "NO_TURRETS"))
    jr.set_field(this, "timeScale", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "opacity", jr.as_f(jr.JFloat(255.0)))
    jr.set_field(this, "basicColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "NULL_COLOR"))
    jr.set_field(this, "forceAngle", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "centeredParts", jr.get_static("GDObject", "NO_PARTS"))
    jr.set_field(this, "animationParts", jr.get_static("GDObject", "NO_ANIMATION_PARTS"))
    jr.set_field(this, "offsetX", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getInverseScale_0", [])))
    jr.set_field(this, "offsetY", jr.as_f(jr.JFloat(1.00)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDObject", "NO_SHARED_FRAME", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_static("GDObject", "NO_TURRETS", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_static("GDObject", "NO_PARTS", jr.new_array("D", 2, [jr.JInt(0)]))
    jr.set_static("GDObject", "NO_ANIMATION_PARTS", jr.new_array("D", 3, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m32__configureturret(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_minimum, l_maximum, l_speed_max, l_acceleration, l_deceleration, l_rotate] = jargs
    let l_minimum = jr.as_d(l_minimum)
    let l_maximum = jr.as_d(l_maximum)
    let l_speed_max = jr.as_d(l_speed_max)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_deceleration = jr.as_d(l_deceleration)
        let l_configured = jr.new_array("L", 1, [jr.add(jr.alen(jr.get_field(this, "turrets")), jr.JInt(1))])
        jr.call_static("System", "arraycopy_5", [jr.get_field(this, "turrets"), jr.JInt(0), l_configured, jr.JInt(0), jr.alen(jr.get_field(this, "turrets"))])
        jr.aset(l_configured, jr.alen(jr.get_field(this, "turrets")), jr.new("GDTurret", [l_name, l_minimum, l_maximum, l_speed_max, l_acceleration, l_deceleration, l_rotate]))
        jr.set_field(this, "turrets", l_configured)
    jr.JNull
}

fn c1_m33__turret(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.get_field(this, "turrets"), fn(l_turret) { {
            case jr.truth(jr.call(jr.get_field(l_turret, "name"), "equals_1", [l_name])) {
                True -> {
                jr.ret(l_turret)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unknown turret "), l_name)]))
        jr.JNull
    })
}

fn c1_m34__configureclip(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frames, l_strip, l_rate, l_loop, l_volume] = jargs
    let l_frames = jr.as_i(l_frames)
    let l_strip = jr.as_i(l_strip)
    let l_rate = jr.as_d(l_rate)
    let l_volume = jr.as_d(l_volume)
        jr.set_field(this, "video", jr.new("GDVideoTimeline", [l_frames, l_strip, l_rate, l_loop, l_volume]))
    jr.JNull
}

fn c1_m48__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unknown, l_x, l_y, l_z_order] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_z_order = jr.as_i(l_z_order)
        jr.call(this, "set_4", [l_unknown, jr.to_i(l_x), jr.to_i(l_y), l_z_order])
    jr.JNull
}

fn c1_m49__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unknown, l_x, l_y, l_z_order] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z_order = jr.as_i(l_z_order)
        jr.set_field(this, "xP", jr.as_i(l_x))
        jr.set_field(this, "yP", jr.as_i(l_y))
        jr.set_field(this, "remainderX", jr.as_d(jr.JDouble(0.0)))
        jr.set_field(this, "remainderY", jr.as_d(jr.JDouble(0.0)))
        jr.set_field(this, "zOrder", jr.as_i(l_z_order))
        jr.set_field(this, "placementDepthBase", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_m50__updatescale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
        jr.set_field(this, "initScaleX", jr.as_f(l_scale_x))
        jr.set_field(this, "initScaleY", jr.as_f(l_scale_y))
        jr.call(this, "updateSize_2", [jr.to_i(jr.mul(jr.to_f(jr.get_field(this, "width")), l_scale_x)), jr.to_i(jr.mul(jr.to_f(jr.get_field(this, "height")), l_scale_y))])
    jr.JNull
}

fn c1_m51__updatesize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        jr.set_field(this, "halfWidth", jr.as_i(jr.div(l_width, jr.JInt(2))))
        jr.set_field(this, "halfHeight", jr.as_i(jr.div(l_height, jr.JInt(2))))
    jr.JNull
}

fn c1_m52__haseffect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    jr.JBool(False)
}

fn c1_m53__usesmultipledirections(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m54__direction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "directionOrAngle_0", []))
}

fn c1_m55__animation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "animation"))
}

fn c1_m56__directionorangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_angle = jr.as_i(jr.to_i(jr.call(this, "Angle_0", [])))
            case jr.truth(jr.call(this, "usesMultipleDirections_0", [])) {
            True -> {
            let l_normalized = jr.as_i(jr.rem(jr.add(jr.rem(l_angle, jr.JInt(360)), jr.JInt(360)), jr.JInt(360)))
            jr.ret(jr.as_i(jr.rem(jr.div(jr.add(l_normalized, jr.JInt(22)), jr.JInt(45)), jr.JInt(8))))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(l_angle))
        jr.JNull
    })
}

fn c1_m57__forceangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "forceAngle"))
}

fn c1_m58__animationframecount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m59__setanimationbyindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.call(this, "setAnimation_1", [jr.call(this, "getAnimationFromIndex_1", [l_index])])
}

fn c1_m60__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")
}

fn c1_m61__getanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_name] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m62__setanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_name] = jargs
    jr.JBool(False)
}

fn c1_m63__width(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics_can_be_null] = jargs
    jr.as_i(jr.get_field(this, "width"))
}

fn c1_m64__height(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics_can_be_null] = jargs
    jr.as_i(jr.get_field(this, "height"))
}

fn c1_m66__addx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_change] = jargs
    let l_change = jr.as_d(l_change)
        jr.compound(fn() { jr.get_field(this, "remainderX") }, fn(jv) { jr.add(jv, l_change) }, fn(jv) { jr.set_field(this, "remainderX", jv) })
        let l_delta = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(this, "remainderX")])))
        jr.compound(fn() { jr.get_field(this, "remainderX") }, fn(jv) { jr.sub(jv, jr.to_d(l_delta)) }, fn(jv) { jr.set_field(this, "remainderX", jv) })
        jr.compound(fn() { jr.get_field(this, "xP") }, fn(jv) { jr.add(jv, l_delta) }, fn(jv) { jr.set_field(this, "xP", jv) })
    jr.JNull
}

fn c1_m67__setx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x] = jargs
    let l_x = jr.as_d(l_x)
        jr.call(this, "setX_1", [jr.to_i(l_x)])
    jr.JNull
}

fn c1_m68__setx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x] = jargs
    let l_x = jr.as_i(l_x)
        jr.set_field(this, "xP", jr.as_i(l_x))
    jr.JNull
}

fn c1_m70__addy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_change] = jargs
    let l_change = jr.as_d(l_change)
        jr.compound(fn() { jr.get_field(this, "remainderY") }, fn(jv) { jr.add(jv, l_change) }, fn(jv) { jr.set_field(this, "remainderY", jv) })
        let l_delta = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(this, "remainderY")])))
        jr.compound(fn() { jr.get_field(this, "remainderY") }, fn(jv) { jr.sub(jv, jr.to_d(l_delta)) }, fn(jv) { jr.set_field(this, "remainderY", jv) })
        jr.compound(fn() { jr.get_field(this, "yP") }, fn(jv) { jr.add(jv, l_delta) }, fn(jv) { jr.set_field(this, "yP", jv) })
    jr.JNull
}

fn c1_m71__sety(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_y] = jargs
    let l_y = jr.as_d(l_y)
        jr.call(this, "setY_1", [jr.to_i(l_y)])
    jr.JNull
}

fn c1_m72__sety(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_y] = jargs
    let l_y = jr.as_i(l_y)
        jr.set_field(this, "yP", jr.as_i(l_y))
    jr.JNull
}

fn c1_m73__x(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "xP"))
}

fn c1_m74__y(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "yP"))
}

fn c1_m75__angletoobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_other] = jargs
    jr.as_i(jr.call(this, "AngleToPosition_2", [jr.call(l_other, "CenterX_0", []), jr.call(l_other, "CenterY_0", [])]))
}

fn c1_m76__angletoposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.sub(l_y, jr.call(this, "CenterY_0", [])), jr.sub(l_x, jr.call(this, "CenterX_0", []))])])])))
}

fn c1_m77__boundingboxleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "X_0", []))
}

fn c1_m78__boundingboxbottom(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "Y2_0", []))
}

fn c1_m79__boundingboxtop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "Y_0", []))
}

fn c1_m80__xfromangleanddistance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_degrees, l_distance] = jargs
    let l_degrees = jr.as_d(l_degrees)
    let l_distance = jr.as_d(l_distance)
    jr.as_d(jr.add(jr.to_d(jr.call(this, "CenterX_0", [])), jr.mul(l_distance, jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [l_degrees])]))))
}

fn c1_m81__yfromangleanddistance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_degrees, l_distance] = jargs
    let l_degrees = jr.as_d(l_degrees)
    let l_distance = jr.as_d(l_distance)
    jr.as_d(jr.add(jr.to_d(jr.call(this, "CenterY_0", [])), jr.mul(l_distance, jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [l_degrees])]))))
}

fn c1_m82__boundingboxcenterx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "CenterX_0", []))
}

fn c1_m83__boundingboxcentery(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "CenterY_0", []))
}

fn c1_m84__boundingboxright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "X2_0", []))
}

fn c1_m85__scalex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_f(jr.get_field(this, "scaleX"))
}

fn c1_m86__scaley(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_f(jr.get_field(this, "scaleY"))
}

fn c1_m94__collisionparts(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(case jr.truth(jr.ge(jr.get_field(this, "animation"), jr.JInt(0))) { True -> jr.lt(jr.get_field(this, "animation"), jr.alen(jr.get_field(this, "animationParts"))) False -> jr.JBool(False) }) { True -> jr.aget(jr.get_field(this, "animationParts"), jr.get_field(this, "animation")) False -> jr.get_field(this, "centeredParts") }
}

fn c1_m95__intersectscenteredparts(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_box] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "scaleX"), jr.JFloat(0.0))) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "scaleY"), jr.JFloat(0.0)) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_cx = jr.as_d(jr.div(jr.sub(jr.sub(jr.add(jr.call(l_box, "X_0", []), jr.mul(jr.get_field(l_box, "width"), jr.JDouble(0.5))), jr.mul(jr.get_field(l_box, "boxOriginX"), jr.call_static("Math", "abs_1", [jr.get_field(l_box, "scaleX")]))), jr.call(this, "X_0", [])), jr.get_field(this, "scaleX")))
            let l_cy = jr.as_d(jr.div(jr.sub(jr.sub(jr.add(jr.call(l_box, "Y_0", []), jr.mul(jr.get_field(l_box, "height"), jr.JDouble(0.5))), jr.mul(jr.get_field(l_box, "boxOriginY"), jr.call_static("Math", "abs_1", [jr.get_field(l_box, "scaleY")]))), jr.call(this, "Y_0", [])), jr.get_field(this, "scaleY")))
            let l_half_width = jr.as_d(jr.call_static("Math", "abs_1", [jr.div(jr.mul(jr.get_field(l_box, "width"), jr.JDouble(0.5)), jr.get_field(this, "scaleX"))]))
            let l_half_height = jr.as_d(jr.call_static("Math", "abs_1", [jr.div(jr.mul(jr.get_field(l_box, "height"), jr.JDouble(0.5)), jr.get_field(this, "scaleY"))]))
            jr.for_each_simple(jr.call(this, "collisionParts_0", []), fn(l_vertices) { {
            let l_separated = jr.cell(jr.JBool(False))
            {
                let l_edge = jr.cell(jr.as_i(jr.JInt(-4)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_edge), jr.alen(l_vertices)) }, fn() { jr.compound(fn() { jr.get(l_edge) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_edge, jv) }) Nil }, fn() {
                let l_next = jr.as_i(case jr.truth(jr.eq(jr.add(jr.get(l_edge), jr.JInt(2)), jr.alen(l_vertices))) { True -> jr.JInt(0) False -> jr.add(jr.get(l_edge), jr.JInt(2)) })
                let l_nx = jr.as_d(case jr.truth(jr.lt(jr.get(l_edge), jr.JInt(0))) { True -> case jr.truth(jr.eq(jr.get(l_edge), jr.JInt(-4))) { True -> jr.JInt(1) False -> jr.JInt(0) } False -> jr.sub(jr.aget(l_vertices, jr.add(l_next, jr.JInt(1))), jr.aget(l_vertices, jr.add(jr.get(l_edge), jr.JInt(1)))) })
                let l_ny = jr.as_d(case jr.truth(jr.lt(jr.get(l_edge), jr.JInt(0))) { True -> case jr.truth(jr.eq(jr.get(l_edge), jr.JInt(-2))) { True -> jr.JInt(1) False -> jr.JInt(0) } False -> jr.sub(jr.aget(l_vertices, jr.get(l_edge)), jr.aget(l_vertices, l_next)) })
                case jr.truth(case jr.truth(jr.eq(l_nx, jr.JDouble(0.0))) { True -> jr.eq(l_ny, jr.JDouble(0.0)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_radius = jr.as_d(jr.add(jr.mul(l_half_width, jr.call_static("Math", "abs_1", [l_nx])), jr.mul(l_half_height, jr.call_static("Math", "abs_1", [l_ny]))))
                let l_min = jr.cell(jr.as_d(jr.get_static("Double", "POSITIVE_INFINITY")))
                let l_max = jr.cell(jr.as_d(jr.get_static("Double", "NEGATIVE_INFINITY")))
                {
                    let l_point = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_point), jr.alen(l_vertices)) }, fn() { jr.compound(fn() { jr.get(l_point) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_point, jv) }) Nil }, fn() {
                    let l_distance = jr.as_d(jr.add(jr.mul(jr.sub(jr.aget(l_vertices, jr.get(l_point)), l_cx), l_nx), jr.mul(jr.sub(jr.aget(l_vertices, jr.add(jr.get(l_point), jr.JInt(1))), l_cy), l_ny)))
                    jr.set(l_min, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_min), l_distance])))
                    jr.set(l_max, jr.as_d(jr.call_static("Math", "max_2", [jr.get(l_max), l_distance])))
                    Nil
                })
                    Nil
                }
                case jr.truth(case jr.truth(jr.gt(jr.get(l_min), l_radius)) { True -> jr.JBool(True) False -> jr.lt(jr.get(l_max), jr.neg(l_radius)) }) {
                    True -> {
                    jr.set(l_separated, jr.JBool(True))
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            case jr.truth(jr.not(jr.get(l_separated))) {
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

fn c1_m97__rotateaboutorigin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_origin_x, l_origin_y] = jargs
    let l_origin_x = jr.as_d(l_origin_x)
    let l_origin_y = jr.as_d(l_origin_y)
        jr.set_field(this, "centerAtOrigin", jr.JBool(True))
        let l_radians = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.call(this, "Angle_0", [])]))
        let l_cosine = jr.as_d(jr.call_static("Math", "cos_1", [l_radians]))
        let l_sine = jr.as_d(jr.call_static("Math", "sin_1", [l_radians]))
        let l_x = jr.as_d(jr.sub(jr.mul(jr.to_d(jr.get_field(this, "width")), jr.JDouble(0.5)), l_origin_x))
        let l_y = jr.as_d(jr.sub(jr.mul(jr.to_d(jr.get_field(this, "height")), jr.JDouble(0.5)), l_origin_y))
        jr.set_field(this, "boxOriginX", jr.as_d(jr.sub(jr.mul(jr.to_d(jr.get_field(this, "width")), jr.JDouble(0.5)), jr.sub(jr.mul(l_x, l_cosine), jr.mul(l_y, l_sine)))))
        jr.set_field(this, "boxOriginY", jr.as_d(jr.sub(jr.mul(jr.to_d(jr.get_field(this, "height")), jr.JDouble(0.5)), jr.add(jr.mul(l_x, l_sine), jr.mul(l_y, l_cosine)))))
    jr.JNull
}

fn c1_m98__centerx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(case jr.truth(jr.get_field(this, "centerAtOrigin")) { True -> jr.call(this, "X_0", []) False -> jr.sub(jr.add(jr.call(this, "X_0", []), jr.div(jr.get_field(this, "width"), jr.JInt(2))), jr.to_i(jr.mul(jr.to_d(jr.get_field(this, "width")), jr.get_field(this, "maskAnchorX")))) })
}

fn c1_m99__centery(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(case jr.truth(jr.get_field(this, "centerAtOrigin")) { True -> jr.call(this, "Y_0", []) False -> jr.sub(jr.add(jr.call(this, "Y_0", []), jr.div(jr.get_field(this, "height"), jr.JInt(2))), jr.to_i(jr.mul(jr.to_d(jr.get_field(this, "height")), jr.get_field(this, "maskAnchorY")))) })
}

fn c1_m100__x2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.add(jr.get_field(this, "xP"), jr.get_field(this, "width")))
}

fn c1_m101__y2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.add(jr.get_field(this, "yP"), jr.get_field(this, "height")))
}

fn c1_m104__pointx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point] = jargs
        let l_adjusted_angle = jr.cell(jr.as_i(jr.to_i(jr.get_field(this, "angleP"))))
        jr.while_simple(fn() { jr.gt(jr.get(l_adjusted_angle), jr.JInt(359)) }, fn() {
            jr.compound(fn() { jr.get(l_adjusted_angle) }, fn(jv) { jr.sub(jv, jr.JInt(360)) }, fn(jv) { jr.set(l_adjusted_angle, jv) })
            Nil
        })
        jr.while_simple(fn() { jr.lt(jr.get(l_adjusted_angle), jr.JInt(0)) }, fn() {
            jr.compound(fn() { jr.get(l_adjusted_angle) }, fn(jv) { jr.add(jv, jr.JInt(360)) }, fn(jv) { jr.set(l_adjusted_angle, jv) })
            Nil
        })
        let l_x = jr.as_i(jr.div(jr.to_i(jr.mul(jr.call(jr.get_field(this, "noDecimalTrigTable"), "cos_1", [jr.get(l_adjusted_angle)]), jr.sub(jr.sub(jr.call(l_point, "getX_0", []), jr.get_field(this, "halfWidth")), jr.div(jr.get_field(this, "halfWidth"), jr.JInt(2))))), jr.get_field(jr.get_field(this, "noDecimalTrigTable"), "SCALE")))
    jr.as_i(jr.to_i(jr.add(jr.add(jr.to_f(jr.get_field(this, "xP")), jr.mul(jr.to_f(l_x), jr.get_field(this, "offsetX"))), jr.call(jr.get_field(this, "offsetBehavior"), "PointX_1", [jr.get_field(this, "halfWidth")]))))
}

fn c1_m105__pointy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point] = jargs
    jr.method(fn() {
            let l_adjusted_angle = jr.cell(jr.as_i(jr.to_i(jr.get_field(this, "angleP"))))
            jr.while_simple(fn() { jr.gt(jr.get(l_adjusted_angle), jr.JInt(359)) }, fn() {
            jr.compound(fn() { jr.get(l_adjusted_angle) }, fn(jv) { jr.sub(jv, jr.JInt(360)) }, fn(jv) { jr.set(l_adjusted_angle, jv) })
            Nil
        })
            jr.while_simple(fn() { jr.lt(jr.get(l_adjusted_angle), jr.JInt(0)) }, fn() {
            jr.compound(fn() { jr.get(l_adjusted_angle) }, fn(jv) { jr.add(jv, jr.JInt(360)) }, fn(jv) { jr.set(l_adjusted_angle, jv) })
            Nil
        })
            case jr.truth(jr.gt(jr.call(l_point, "getX_0", []), jr.get_field(this, "halfWidth"))) {
            True -> {
            let l_y = jr.as_i(jr.div(jr.to_i(jr.mul(jr.call(jr.get_field(this, "noDecimalTrigTable"), "sin_1", [jr.get(l_adjusted_angle)]), jr.sub(jr.call(l_point, "getY_0", []), jr.div(jr.get_field(this, "halfHeight"), jr.JInt(2))))), jr.get_field(jr.get_field(this, "noDecimalTrigTable"), "SCALE")))
            jr.ret(jr.as_i(jr.to_i(jr.add(jr.add(jr.to_f(jr.get_field(this, "yP")), jr.mul(jr.to_f(l_y), jr.get_field(this, "offsetY"))), jr.call(jr.get_field(this, "offsetBehavior"), "PointY_1", [jr.get_field(this, "halfHeight")])))))
            Nil
        }
            False -> {
            let l_y = jr.as_i(jr.div(jr.to_i(jr.mul(jr.call(jr.get_field(this, "noDecimalTrigTable"), "sin_1", [jr.get(l_adjusted_angle)]), jr.neg(jr.sub(jr.call(l_point, "getY_0", []), jr.div(jr.get_field(this, "halfHeight"), jr.JInt(2)))))), jr.get_field(jr.get_field(this, "noDecimalTrigTable"), "SCALE")))
            jr.ret(jr.as_i(jr.to_i(jr.add(jr.add(jr.to_f(jr.get_field(this, "yP")), jr.mul(jr.to_f(l_y), jr.get_field(this, "offsetY"))), jr.call(jr.get_field(this, "offsetBehavior"), "PointY_1", [jr.get_field(this, "halfHeight")])))))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m106__setangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle] = jargs
    let l_angle = jr.as_s(l_angle)
        jr.set_field(this, "angleP", jr.as_s(l_angle))
    jr.JNull
}

fn c1_m107__setangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle, l_game_layer] = jargs
    let l_angle = jr.as_s(l_angle)
        jr.set_field(this, "updateSinceSetAngle", jr.JBool(False))
        let l_adjusted_angle = jr.cell(jr.as_s(l_angle))
        jr.while_simple(fn() { jr.gt(jr.to_i(jr.get(l_adjusted_angle)), jr.JInt(359)) }, fn() {
            jr.set(l_adjusted_angle, jr.as_s(jr.to_s(jr.sub(jr.get(l_adjusted_angle), jr.JInt(360)))))
            Nil
        })
        jr.while_simple(fn() { jr.lt(jr.to_i(jr.get(l_adjusted_angle)), jr.JInt(0)) }, fn() {
            jr.set(l_adjusted_angle, jr.as_s(jr.to_s(jr.add(jr.get(l_adjusted_angle), jr.JInt(360)))))
            Nil
        })
        let l_change = jr.as_s(jr.to_s(jr.sub(jr.get(l_adjusted_angle), jr.get_field(this, "angleP"))))
        jr.set_field(this, "angleP", jr.as_s(jr.get(l_adjusted_angle)))
        jr.call(l_game_layer, "setRotation_1", [l_change])
    jr.JNull
}

fn c1_m108__angle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer] = jargs
    jr.as_s(jr.get_field(this, "angleP"))
}

fn c1_m109__angle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_s(jr.get_field(this, "angleP"))
}

fn c1_m110__variable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_m111__variable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
    jr.as_f(l_value)
}

fn c1_m112__variablechildcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_array] = jargs
    jr.as_i(jr.alen(l_array))
}

fn c1_m113__variablechildcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_array] = jargs
    jr.as_i(jr.alen(l_array))
}

fn c1_m114__objectname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "name")
}

fn c1_m115__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m116__getbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.aget(jr.get_field(this, "behaviorArray"), l_index)
}

fn c1_m117__toshortstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
        let l_gd_object_strings = jr.call_static("GDObjectStrings", "getInstance_0", [])
        let l_position_strings = jr.call_static("PositionStrings", "getInstance_0", [])
        let l_common_labels = jr.call_static("CommonLabels", "getInstance_0", [])
        let l_string_builder = jr.new("StringMaker", [])
    jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(l_gd_object_strings, "GDOBJECT")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "COLON")]), "append_1", [jr.get_field(this, "name")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_position_strings, "X_LABEL")]), "appendint_1", [jr.get_field(this, "xP")]), "append_1", [jr.get_field(l_position_strings, "Y_LABEL")]), "appendint_1", [jr.get_field(this, "yP")]), "append_1", [jr.get_field(l_common_labels, "WIDTH_LABEL")]), "appendint_1", [jr.get_field(this, "width")]), "append_1", [jr.get_field(l_common_labels, "HEIGHT_LABEL")]), "appendint_1", [jr.get_field(this, "height")]), "toString_0", [])
}

fn c1_m118__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
        let l_graphics_strings = jr.call_static("GraphicsStrings", "getInstance_0", [])
        let l_position_strings = jr.call_static("PositionStrings", "getInstance_0", [])
        let l_common_labels = jr.call_static("CommonLabels", "getInstance_0", [])
        let l_gd_object_strings = jr.call_static("GDObjectStrings", "getInstance_0", [])
        let l_string_builder = jr.new("StringMaker", [])
    jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(l_gd_object_strings, "GDOBJECT")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "COLON")]), "append_1", [jr.get_field(this, "name")]), "appendint_1", [jr.call_inherited(this, "GDObject", "hashCode_0", [])]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_position_strings, "X_LABEL")]), "appendint_1", [jr.get_field(this, "xP")]), "append_1", [jr.get_field(l_position_strings, "Y_LABEL")]), "appendint_1", [jr.get_field(this, "yP")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_position_strings, "Z_LABEL")]), "appendint_1", [jr.get_field(this, "zOrder")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_common_labels, "WIDTH_LABEL")]), "appendint_1", [jr.get_field(this, "width")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_common_labels, "HEIGHT_LABEL")]), "appendint_1", [jr.get_field(this, "height")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_common_labels, "WIDTH_LABEL")]), "appendint_1", [jr.get_field(this, "halfWidth")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_common_labels, "HEIGHT_LABEL")]), "appendint_1", [jr.get_field(this, "halfHeight")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_graphics_strings, "ANIMATION")]), "appendint_1", [jr.get_field(this, "animation")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_graphics_strings, "ANGLE")]), "append_1", [jr.get_field(l_common_seps, "COLON")]), "appendint_1", [jr.to_i(jr.get_field(this, "angleP"))]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_graphics_strings, "MOVEMENT_ANGLE")]), "append_1", [jr.get_field(l_common_seps, "COLON")]), "appendint_1", [jr.get_field(this, "movement_angle")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_graphics_strings, "ROTATION")]), "append_1", [jr.get_field(l_common_seps, "COLON")]), "appendfloat_1", [jr.get_field(this, "rotationP")]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.get_field(l_graphics_strings, "OPACITY")]), "append_1", [jr.get_field(l_common_seps, "COLON")]), "appendfloat_1", [jr.get_field(this, "opacity")]), "toString_0", [])
}

fn c1_jinit47(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name, l_type] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "type", l_type)
        jr.call(this, "updateSize_2", [l_width, l_height])
        let l_features = jr.call_static("Features", "getInstance_0", [])
        let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
        case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")])) { True -> jr.JBool(True) False -> jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) }) {
            True -> {
            jr.set_field(this, "offsetBehavior", jr.call_static("BaseOffsetBehavior", "getInstance_0", []))
            Nil
        }
            False -> {
            jr.set_field(this, "offsetBehavior", jr.call_static("OffsetBehavior", "getInstance_0", []))
            Nil
        }
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDObject",
        "org.allbinary.game.layout.GDObject",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("noDecimalTrigTable", jr.JNull), #("initialVariables", jr.JNull), #("name", jr.JNull), #("type", jr.JNull), #("behaviorArray", jr.JNull), #("isBehaviorEnabledArray", jr.JNull), #("hasBehaviorArray", jr.JNull), #("offsetBehavior", jr.JNull), #("xP", jr.JInt(0)), #("yP", jr.JInt(0)), #("zOrder", jr.JInt(0)), #("placementDepthBase", jr.JInt(0)), #("gdLayerName", jr.JNull), #("sharedFrame", jr.JNull), #("rotationP", jr.JFloat(0.0)), #("rotationZP", jr.JFloat(0.0)), #("angleP", jr.JShort(0)), #("movement_angle", jr.JInt(0)), #("scaleX", jr.JFloat(0.0)), #("scaleY", jr.JFloat(0.0)), #("initScaleX", jr.JFloat(0.0)), #("initScaleY", jr.JFloat(0.0)), #("customScale", jr.JFloat(0.0)), #("maskAnchorX", jr.JDouble(0.0)), #("maskAnchorY", jr.JDouble(0.0)), #("animation", jr.JInt(0)), #("video", jr.JNull), #("turrets", jr.JNull), #("timeScale", jr.JFloat(0.0)), #("animationMixingDuration", jr.JFloat(0.0)), #("opacity", jr.JFloat(0.0)), #("basicColor", jr.JNull), #("widthAtInitialScale", jr.JInt(0)), #("heightAtInitialScale", jr.JInt(0)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("halfWidth", jr.JInt(0)), #("halfHeight", jr.JInt(0)), #("updateSinceSetAngle", jr.JBool(False)), #("forceAngle", jr.JInt(0)), #("remainderX", jr.JDouble(0.0)), #("remainderY", jr.JDouble(0.0)), #("centeredParts", jr.JNull), #("animationParts", jr.JNull), #("orbitSurface", jr.JBool(False)), #("boxOriginX", jr.JDouble(0.0)), #("boxOriginY", jr.JDouble(0.0)), #("centerAtOrigin", jr.JBool(False)), #("offsetX", jr.JFloat(0.0)), #("offsetY", jr.JFloat(0.0))],
        [#("NO_SHARED_FRAME", jr.JNull), #("NO_TURRETS", jr.JNull), #("NO_PARTS", jr.JNull), #("NO_ANIMATION_PARTS", jr.JNull)],
        [
            jr.Method("configureTurret_7", ["String", "double", "double", "double", "double", "double", "boolean"], False, c1_m32__configureturret), 
            jr.Method("turret_1", ["String"], False, c1_m33__turret), 
            jr.Method("configureClip_5", ["int", "int", "double", "boolean", "double"], False, c1_m34__configureclip), 
            jr.Method("set_4", ["String", "double", "double", "int"], False, c1_m48__set), 
            jr.Method("set_4", ["String", "int", "int", "int"], False, c1_m49__set), 
            jr.Method("updateScale_2", ["float", "float"], False, c1_m50__updatescale), 
            jr.Method("updateSize_2", ["int", "int"], False, c1_m51__updatesize), 
            jr.Method("hasEffect_1", ["String"], False, c1_m52__haseffect), 
            jr.Method("usesMultipleDirections_0", [], False, c1_m53__usesmultipledirections), 
            jr.Method("Direction_0", [], False, c1_m54__direction), 
            jr.Method("Animation_0", [], False, c1_m55__animation), 
            jr.Method("directionOrAngle_0", [], False, c1_m56__directionorangle), 
            jr.Method("ForceAngle_0", [], False, c1_m57__forceangle), 
            jr.Method("animationFrameCount_0", [], False, c1_m58__animationframecount), 
            jr.Method("setAnimationByIndex_1", ["int"], False, c1_m59__setanimationbyindex), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c1_m60__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c1_m61__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c1_m62__setanimation), 
            jr.Method("Width_1", ["Graphics"], False, c1_m63__width), 
            jr.Method("Height_1", ["Graphics"], False, c1_m64__height), 
            jr.Method("addX_1", ["double"], False, c1_m66__addx), 
            jr.Method("setX_1", ["double"], False, c1_m67__setx), 
            jr.Method("setX_1", ["int"], False, c1_m68__setx), 
            jr.Method("addY_1", ["double"], False, c1_m70__addy), 
            jr.Method("setY_1", ["double"], False, c1_m71__sety), 
            jr.Method("setY_1", ["int"], False, c1_m72__sety), 
            jr.Method("X_0", [], False, c1_m73__x), 
            jr.Method("Y_0", [], False, c1_m74__y), 
            jr.Method("AngleToObject_1", ["GDObject"], False, c1_m75__angletoobject), 
            jr.Method("AngleToPosition_2", ["int", "int"], False, c1_m76__angletoposition), 
            jr.Method("BoundingBoxLeft_0", [], False, c1_m77__boundingboxleft), 
            jr.Method("BoundingBoxBottom_0", [], False, c1_m78__boundingboxbottom), 
            jr.Method("BoundingBoxTop_0", [], False, c1_m79__boundingboxtop), 
            jr.Method("XFromAngleAndDistance_2", ["double", "double"], False, c1_m80__xfromangleanddistance), 
            jr.Method("YFromAngleAndDistance_2", ["double", "double"], False, c1_m81__yfromangleanddistance), 
            jr.Method("BoundingBoxCenterX_0", [], False, c1_m82__boundingboxcenterx), 
            jr.Method("BoundingBoxCenterY_0", [], False, c1_m83__boundingboxcentery), 
            jr.Method("BoundingBoxRight_0", [], False, c1_m84__boundingboxright), 
            jr.Method("ScaleX_0", [], False, c1_m85__scalex), 
            jr.Method("ScaleY_0", [], False, c1_m86__scaley), 
            jr.Method("collisionParts_0", [], False, c1_m94__collisionparts), 
            jr.Method("intersectsCenteredParts_1", ["GDObject"], False, c1_m95__intersectscenteredparts), 
            jr.Method("rotateAboutOrigin_2", ["double", "double"], False, c1_m97__rotateaboutorigin), 
            jr.Method("CenterX_0", [], False, c1_m98__centerx), 
            jr.Method("CenterY_0", [], False, c1_m99__centery), 
            jr.Method("X2_0", [], False, c1_m100__x2), 
            jr.Method("Y2_0", [], False, c1_m101__y2), 
            jr.Method("PointX_1", ["GPoint"], False, c1_m104__pointx), 
            jr.Method("PointY_1", ["GPoint"], False, c1_m105__pointy), 
            jr.Method("setAngle_1", ["short"], False, c1_m106__setangle), 
            jr.Method("setAngle_2", ["short", "GDGameLayer"], False, c1_m107__setangle), 
            jr.Method("Angle_1", ["GDGameLayer"], False, c1_m108__angle), 
            jr.Method("Angle_0", [], False, c1_m109__angle), 
            jr.Method("Variable_1", ["int"], False, c1_m110__variable), 
            jr.Method("Variable_1", ["float"], False, c1_m111__variable), 
            jr.Method("VariableChildCount_1", ["intArr"], False, c1_m112__variablechildcount), 
            jr.Method("VariableChildCount_1", ["StringArr"], False, c1_m113__variablechildcount), 
            jr.Method("ObjectName_0", [], False, c1_m114__objectname), 
            jr.Method("reset_0", [], False, c1_m115__reset), 
            jr.Method("getBehavior_1", ["int"], False, c1_m116__getbehavior), 
            jr.Method("toShortString_0", [], False, c1_m117__toshortstring), 
            jr.Method("toString_0", [], False, c1_m118__tostring), 
            jr.Method("jinit_4", ["int", "int", "String", "String"], False, c1_jinit47)],
        c1_jfields,
        c1_jclinit,
    )
}

