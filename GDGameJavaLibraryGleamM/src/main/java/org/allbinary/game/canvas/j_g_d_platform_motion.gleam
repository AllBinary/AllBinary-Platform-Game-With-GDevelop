// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDPlatformMotion

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "bodies", jr.new("WeakHashMap", []))
    jr.set_field(this, "bounds", jr.new("IdentityHashMap", []))
    jr.set_field(this, "surfaces", jr.new("ArrayList", []))
    jr.set_field(this, "ladders", jr.new("ArrayList", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDPlatformMotion", "WHOLE_OBJECT", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m7__body(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "bodies"), "put_2", [l_layer, jr.new("GDPlatformMotion$Body", [])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer])
}

fn c1_m8__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "surfaces"), "clear_0", [])
        jr.call(jr.get_field(this, "ladders"), "clear_0", [])
        jr.call(jr.get_field(this, "bodies"), "clear_0", [])
        jr.call(jr.get_field(this, "bounds"), "clear_0", [])
    jr.JNull
}

fn c1_m9__beginframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "surfaces"), "clear_0", [])
        jr.call(jr.get_field(this, "ladders"), "clear_0", [])
    jr.JNull
}

fn c1_m10__addladders(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_platforms] = jargs
        jr.call(jr.get_field(this, "ladders"), "add_1", [l_platforms])
    jr.JNull
}

fn c1_m11__addladders(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_platforms, l_rectangles] = jargs
        jr.call(this, "addLadders_1", [l_platforms])
        jr.call(jr.get_field(this, "bounds"), "put_2", [l_platforms, l_rectangles])
    jr.JNull
}

fn c1_m12__addjumpthroughtiles(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_platforms, l_rectangles] = jargs
        jr.call(this, "addSurfaces_2", [l_platforms, l_rectangles])
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_platforms, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.call(this, "jumpThrough_2", [jr.call(l_platforms, "get_1", [jr.get(l_i)]), jr.JBool(True)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m13__onladder(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.get_field(jr.call(this, "body_1", [l_layer]), "climbing")
}

fn c1_m14__nearladder(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            let l_mid = jr.as_i(jr.add(jr.call(l_layer, "getXP_0", []), jr.div(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JInt(2))))
            jr.for_each_simple(jr.get_field(this, "ladders"), fn(l_list) { {
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_list, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_ladder = jr.call(l_list, "get_1", [jr.get(l_i)])
                case jr.truth(jr.call(l_ladder, "isDestroyed_0", [])) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(jr.get_field(this, "bounds"), "containsKey_1", [l_list])) {
                    True -> {
                    let l_rectangles = jr.call(jr.get_field(this, "bounds"), "get_1", [l_list])
                    {
                        let l_r = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_r), jr.alen(l_rectangles)) }, fn() { jr.compound(fn() { jr.get(l_r) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_r, jv) }) Nil }, fn() {
                        let l_left = jr.as_i(jr.add(jr.call(l_ladder, "getXP_0", []), jr.aget(l_rectangles, jr.get(l_r))))
                        let l_top = jr.as_i(jr.add(jr.call(l_ladder, "getYP_0", []), jr.aget(l_rectangles, jr.add(jr.get(l_r), jr.JInt(1)))))
                        case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_mid, l_left)) { True -> jr.lt(l_mid, jr.add(l_left, jr.aget(l_rectangles, jr.add(jr.get(l_r), jr.JInt(2))))) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(l_layer, "getY2_0", []), l_top) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_layer, "getYP_0", []), jr.add(l_top, jr.aget(l_rectangles, jr.add(jr.get(l_r), jr.JInt(3))))) False -> jr.JBool(False) }) {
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
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_mid, jr.call(l_ladder, "getXP_0", []))) { True -> jr.lt(l_mid, jr.call(l_ladder, "getX2_0", [])) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(l_layer, "getY2_0", []), jr.call(l_ladder, "getYP_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_layer, "getYP_0", []), jr.call(l_ladder, "getY2_0", [])) False -> jr.JBool(False) }) {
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
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m15__addsurfaces(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_platforms] = jargs
        jr.call(jr.get_field(this, "surfaces"), "add_1", [l_platforms])
    jr.JNull
}

fn c1_m16__contains(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_target, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            jr.for_each("", jr.call(jr.get_field(this, "bounds"), "keySet_0", []), fn(l_list) { {
            case jr.truth(jr.not(jr.call(l_list, "contains_1", [l_target]))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_rectangles = jr.call(jr.get_field(this, "bounds"), "get_1", [l_list])
            {
                let l_r = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_r), jr.alen(l_rectangles)) }, fn() { jr.compound(fn() { jr.get(l_r) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_r, jv) }) Nil }, fn() {
                let l_left = jr.as_i(jr.add(jr.call(l_target, "getXP_0", []), jr.aget(l_rectangles, jr.get(l_r))))
                let l_top = jr.as_i(jr.add(jr.call(l_target, "getYP_0", []), jr.aget(l_rectangles, jr.add(jr.get(l_r), jr.JInt(1)))))
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, l_left)) { True -> jr.lt(l_x, jr.add(l_left, jr.aget(l_rectangles, jr.add(jr.get(l_r), jr.JInt(2))))) False -> jr.JBool(False) }) { True -> jr.ge(l_y, l_top) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.add(l_top, jr.aget(l_rectangles, jr.add(jr.get(l_r), jr.JInt(3))))) False -> jr.JBool(False) }) {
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
        } })
            jr.ret(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.call(l_target, "getXP_0", []))) { True -> jr.lt(l_x, jr.call(l_target, "getX2_0", [])) False -> jr.JBool(False) }) { True -> jr.ge(l_y, jr.call(l_target, "getYP_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.call(l_target, "getY2_0", [])) False -> jr.JBool(False) })
        jr.JNull
    })
}

fn c1_m17__addsurfaces(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_platforms, l_rectangles] = jargs
        jr.call(this, "addSurfaces_1", [l_platforms])
        jr.call(jr.get_field(this, "bounds"), "put_2", [l_platforms, l_rectangles])
    jr.JNull
}

fn c1_m18__falling(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.gt(jr.get_field(jr.call(this, "body_1", [l_layer]), "vy"), jr.JInt(0))
}

fn c1_m19__grounded(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.get_field(jr.call(this, "body_1", [l_layer]), "grounded")
}

fn c1_m20__markfootorigin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.set_field(jr.call(this, "body_1", [l_layer]), "footOrigin", jr.JBool(True))
    jr.JNull
}

fn c1_m21__canjump(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_body = jr.call(this, "body_1", [l_layer])
    case jr.truth(jr.not(jr.get_field(l_body, "paused"))) { True -> case jr.truth(jr.get_field(l_body, "canJump")) { True -> jr.JBool(True) False -> jr.gt(jr.get_field(l_body, "remainingMillis"), jr.JInt(0)) } False -> jr.JBool(False) }
}

fn c1_m22__allowjump(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.set_field(jr.call(this, "body_1", [l_layer]), "canJump", jr.JBool(True))
    jr.JNull
}

fn c1_m23__jumpspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(jr.get_field(jr.call(this, "body_1", [l_layer]), "jumpSpeed"))
}

fn c1_m24__configureevaluator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_characters, l_gravity, l_max_fall, l_max_speed, l_sustain, l_height] = jargs
    let l_gravity = jr.as_d(l_gravity)
    let l_max_fall = jr.as_d(l_max_fall)
    let l_max_speed = jr.as_d(l_max_speed)
    let l_sustain = jr.as_d(l_sustain)
    let l_height = jr.as_d(l_height)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.call(l_characters, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_characters, "get_1", [jr.get(l_index)])
            let l_body = jr.call(this, "body_1", [l_layer])
            case jr.truth(jr.get_field(l_body, "evaluator")) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.set_field(l_body, "evaluator", jr.JBool(True))
            jr.set_field(l_body, "gravity", l_gravity)
            jr.set_field(l_body, "maxFall", l_max_fall)
            jr.set_field(l_body, "maxSpeed", l_max_speed)
            jr.call(this, "setJumpSustain_2", [l_layer, l_sustain])
            jr.call(this, "jumpHeight_2", [l_layer, l_height])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m25__gravity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(jr.get_field(jr.call(this, "body_1", [l_layer]), "gravity"))
}

fn c1_m26__maxfall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(jr.get_field(jr.call(this, "body_1", [l_layer]), "maxFall"))
}

fn c1_m27__sustain(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(jr.get_field(jr.call(this, "body_1", [l_layer]), "sustainDuration"))
}

fn c1_m28__gravity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    let l_value = jr.as_d(l_value)
        let l_body = jr.call(this, "body_1", [l_layer])
        jr.set_field(l_body, "gravity", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
        jr.set_field(l_body, "customGravity", jr.JBool(True))
    jr.JNull
}

fn c1_m29__maxfall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    let l_value = jr.as_d(l_value)
        let l_body = jr.call(this, "body_1", [l_layer])
        jr.set_field(l_body, "maxFall", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
        jr.set_field(l_body, "customMaxFall", jr.JBool(True))
    jr.JNull
}

fn c1_m30__sustain(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    let l_value = jr.as_d(l_value)
        let l_body = jr.call(this, "body_1", [l_layer])
        jr.set_field(l_body, "sustainDuration", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
        jr.set_field(l_body, "customSustain", jr.JBool(True))
    jr.JNull
}

fn c1_m31__jumpheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_height] = jargs
    let l_height = jr.as_d(l_height)
        let l_body = jr.call(this, "body_1", [l_layer])
        jr.call(this, "jumpSpeed_2", [l_layer, jr.call_static("GDPlatformerTrajectory", "speedForHeight_4", [l_height, jr.get_field(l_body, "sustainDuration"), jr.get_field(l_body, "gravity"), jr.get_field(l_body, "maxFall")])])
    jr.JNull
}

fn c1_m32__drawjump(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_painter] = jargs
        let l_body = jr.call(this, "body_1", [l_layer])
        let l_frequency = jr.as_i(jr.JInt(30))
        let l_samples = jr.as_i(jr.mul(jr.JInt(3), l_frequency))
        let l_x = jr.new_array("I", 1, [l_samples])
        let l_held = jr.new_array("I", 1, [l_samples])
        let l_released = jr.new_array("I", 1, [l_samples])
        let l_speed = jr.as_d(jr.call(this, "maximumSpeed_1", [l_layer]))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_samples) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_time = jr.as_d(jr.div(jr.to_d(jr.get(l_index)), jr.to_d(l_frequency)))
            jr.aset(l_x, jr.get(l_index), jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_speed, l_time)]))))
            jr.aset(l_held, jr.get(l_index), jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call_static("GDPlatformerTrajectory", "jumpY_5", [l_time, jr.get_field(l_body, "sustainDuration"), jr.get_field(l_body, "jumpSpeed"), jr.get_field(l_body, "gravity"), jr.get_field(l_body, "maxFall")])]))))
            jr.aset(l_released, jr.get(l_index), jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call_static("GDPlatformerTrajectory", "jumpY_5", [l_time, jr.JInt(0), jr.get_field(l_body, "jumpSpeed"), jr.get_field(l_body, "gravity"), jr.get_field(l_body, "maxFall")])]))))
            Nil
        })
            Nil
        }
        jr.call(l_painter, "drawBand_3", [l_x, l_held, l_released])
    jr.JNull
}

fn c1_m33__evaluatejump(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_property, l_value, l_sustain] = jargs
    let l_value = jr.as_d(l_value)
    let l_sustain = jr.as_d(l_sustain)
    jr.method(fn() {
            let l_body = jr.call(this, "body_1", [l_layer])
            let l_speed = jr.as_d(jr.get_field(l_body, "jumpSpeed"))
            case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("JumpY")])) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("GDPlatformerTrajectory", "jumpY_5", [l_value, l_sustain, l_speed, jr.get_field(l_body, "gravity"), jr.get_field(l_body, "maxFall")])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("JumpPeakTime")])) { True -> jr.JBool(True) False -> jr.call(l_property, "equals_1", [jr.JStr("JumpPeakY")]) }) {
            True -> {
            let l_peak = jr.as_d(jr.call_static("GDPlatformerTrajectory", "peakTime_4", [l_sustain, l_speed, jr.get_field(l_body, "gravity"), jr.get_field(l_body, "maxFall")]))
            jr.ret(jr.as_d(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("JumpPeakTime")])) { True -> l_peak False -> jr.call_static("GDPlatformerTrajectory", "jumpY_5", [l_peak, l_sustain, l_speed, jr.get_field(l_body, "gravity"), jr.get_field(l_body, "maxFall")]) }))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call_static("GDPlatformerTrajectory", "crossingTime_6", [l_value, jr.call(l_property, "equals_1", [jr.JStr("JumpDownTime")]), l_sustain, l_speed, jr.get_field(l_body, "gravity"), jr.get_field(l_body, "maxFall")])))
        jr.JNull
    })
}

fn c1_m34__jumpspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    let l_value = jr.as_d(l_value)
        let l_body = jr.call(this, "body_1", [l_layer])
        jr.set_field(l_body, "jumpSpeed", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
        jr.set_field(l_body, "customJumpSpeed", jr.JBool(True))
    jr.JNull
}

fn c1_m35__coyotetime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_seconds] = jargs
    let l_seconds = jr.as_d(l_seconds)
        let l_body = jr.call(this, "body_1", [l_layer])
        case jr.truth(jr.get_field(l_body, "initialStep")) {
            True -> {
            jr.set_field(l_body, "canJump", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
        jr.set_field(l_body, "graceMillis", jr.call_static("Math", "max_2", [jr.JLong(0), jr.call_static("Math", "round_1", [jr.mul(l_seconds, jr.JDouble(1000.0))])]))
    jr.JNull
}

fn c1_m36__cancoyotejump(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.gt(jr.get_field(jr.call(this, "body_1", [l_layer]), "remainingMillis"), jr.JInt(0))
}

fn c1_m37__jumping(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    case jr.truth(jr.not(jr.call(this, "onLadder_1", [l_layer]))) { True -> jr.lt(jr.get_field(jr.call(this, "body_1", [l_layer]), "vy"), jr.JInt(0)) False -> jr.JBool(False) }
}

fn c1_m38__hasbodies(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.not(jr.call(jr.get_field(this, "bodies"), "isEmpty_0", []))
}

fn c1_m39__useslayerbounds(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    case jr.truth(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer])) { True -> jr.gt(jr.get_field(jr.call(this, "body_1", [l_layer]), "maxSpeed"), jr.JInt(0)) False -> jr.JBool(False) }
}

fn c1_m40__horizontalspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(jr.get_field(jr.call(this, "body_1", [l_layer]), "vx"))
}

fn c1_m41__moving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_body = jr.call(this, "body_1", [l_layer])
    case jr.truth(case jr.truth(jr.ne(jr.get_field(l_body, "vx"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_body, "vy"), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_body, "move"), jr.JInt(0)) }
}

fn c1_m42__movingevenalittle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_body = jr.call(this, "body_1", [l_layer])
    case jr.truth(jr.ne(jr.get_field(l_body, "vx"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_body, "vy"), jr.JInt(0)) }
}

fn c1_m43__setmaximumspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    let l_value = jr.as_d(l_value)
        jr.set_field(jr.call(this, "body_1", [l_layer]), "speedLimit", jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))
    jr.JNull
}

fn c1_m44__maximumspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_body = jr.call(this, "body_1", [l_layer])
    jr.as_d(case jr.truth(jr.ge(jr.get_field(l_body, "speedLimit"), jr.JInt(0))) { True -> jr.get_field(l_body, "speedLimit") False -> jr.get_field(l_body, "maxSpeed") })
}

fn c1_m45__ignorecontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_ignore] = jargs
        jr.set_field(jr.call(this, "body_1", [l_layer]), "ignoreControls", l_ignore)
    jr.JNull
}

fn c1_m46__jumpthrough(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_jump_through] = jargs
        jr.set_field(jr.call(this, "body_1", [l_layer]), "jumpThrough", l_jump_through)
    jr.JNull
}

fn c1_m47__active(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_active] = jargs
        jr.set_field(jr.call(this, "body_1", [l_layer]), "paused", jr.not(l_active))
    jr.JNull
}

fn c1_m48__configuredive(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_speed, l_gravity, l_limit] = jargs
    let l_speed = jr.as_d(l_speed)
    let l_gravity = jr.as_d(l_gravity)
    let l_limit = jr.as_d(l_limit)
        let l_body = jr.call(this, "body_1", [l_layer])
        jr.set_field(l_body, "diveSpeed", l_speed)
        jr.set_field(l_body, "diveGravity", l_gravity)
        jr.set_field(l_body, "diveLimit", l_limit)
    jr.JNull
}

fn c1_m49__configuredash(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_initial, l_acceleration, l_maximum, l_gravity, l_minimum_time, l_maximum_time] = jargs
    let l_initial = jr.as_d(l_initial)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_maximum = jr.as_d(l_maximum)
    let l_gravity = jr.as_d(l_gravity)
    let l_minimum_time = jr.as_d(l_minimum_time)
    let l_maximum_time = jr.as_d(l_maximum_time)
        let l_body = jr.call(this, "body_1", [l_layer])
        jr.set_field(l_body, "dashInitial", l_initial)
        jr.set_field(l_body, "dashAcceleration", l_acceleration)
        jr.set_field(l_body, "dashMax", l_maximum)
        jr.set_field(l_body, "dashGravity", l_gravity)
        jr.set_field(l_body, "minDuration", l_minimum_time)
        jr.set_field(l_body, "maxDuration", l_maximum_time)
    jr.JNull
}

fn c1_m50__dash(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.set_field(jr.call(this, "body_1", [l_layer]), "dashHeld", jr.JBool(True))
    jr.JNull
}

fn c1_m51__dive(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_body = jr.call(this, "body_1", [l_layer])
        case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(l_body, "paused"))) { True -> jr.not(jr.get_field(l_body, "grounded")) False -> jr.JBool(False) }) { True -> jr.not(jr.get_field(l_body, "diving")) False -> jr.JBool(False) }) { True -> jr.ne(jr.get_field(l_body, "vy"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "requestDive", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m52__setjumpsustain(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_seconds] = jargs
    let l_seconds = jr.as_d(l_seconds)
        let l_body = jr.call(this, "body_1", [l_layer])
        case jr.truth(jr.not(jr.get_field(l_body, "customSustain"))) {
            True -> {
            jr.set_field(l_body, "sustainDuration", jr.call_static("Math", "max_2", [jr.JInt(0), l_seconds]))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m53__mapcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_up, l_left, l_down, l_right, l_jump] = jargs
        jr.set_field(jr.call(this, "body_1", [l_layer]), "controls", jr.array_of("L", [l_up, l_left, l_down, l_right, l_jump]))
    jr.JNull
}

fn c1_m54__remappedcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_defaults] = jargs
    jr.method(fn() {
            let l_body = jr.call(this, "body_1", [l_layer])
            case jr.truth(jr.eq(jr.alen(jr.get_field(l_body, "controls")), jr.JInt(0))) {
            True -> {
            case jr.truth(l_defaults) {
                True -> {
                jr.call(this, "defaultControls_2", [l_layer, l_state])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.get_field(l_body, "ignoreControls")) { True -> jr.JBool(True) False -> jr.get_field(l_body, "paused") }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_state, "held_1", [jr.aget(jr.get_field(l_body, "controls"), jr.JInt(0))])) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Up")])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_state, "held_1", [jr.aget(jr.get_field(l_body, "controls"), jr.JInt(1))])) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Left")])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_state, "held_1", [jr.aget(jr.get_field(l_body, "controls"), jr.JInt(2))])) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Down")])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_state, "held_1", [jr.aget(jr.get_field(l_body, "controls"), jr.JInt(3))])) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Right")])
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "jumpHeld", jr.call(l_state, "held_1", [jr.aget(jr.get_field(l_body, "controls"), jr.JInt(4))]))
            case jr.truth(jr.call(l_state, "justPressed_1", [jr.aget(jr.get_field(l_body, "controls"), jr.JInt(4))])) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Jump")])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m55__defaultcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state] = jargs
    jr.method(fn() {
            let l_body = jr.call(this, "body_1", [l_layer])
            case jr.truth(case jr.truth(jr.get_field(l_body, "ignoreControls")) { True -> jr.JBool(True) False -> jr.get_field(l_body, "paused") }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "ladders"), "isEmpty_0", []))) {
            True -> {
            case jr.truth(jr.call(l_state, "held_1", [jr.JStr("Up")])) {
                True -> {
                jr.call(this, "control_2", [l_layer, jr.JStr("Up")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(l_state, "held_1", [jr.JStr("Down")])) {
                True -> {
                jr.call(this, "control_2", [l_layer, jr.JStr("Down")])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_state, "held_1", [jr.JStr("Left")])) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Left")])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_state, "held_1", [jr.JStr("Right")])) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Right")])
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "jumpHeld", case jr.truth(case jr.truth(jr.call(l_state, "held_1", [jr.JStr("Space")])) { True -> jr.JBool(True) False -> jr.call(l_state, "held_1", [jr.JStr("Up")]) }) { True -> jr.JBool(True) False -> jr.call(l_state, "held_1", [jr.JStr("LShift")]) })
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Space")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("Up")]) }) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("LShift")]) }) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Jump")])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m56__touchcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_mapper, l_sticks, l_buttons] = jargs
    jr.method(fn() {
            let l_body = jr.call(this, "body_1", [l_layer])
            case jr.truth(case jr.truth(jr.get_field(l_body, "paused")) { True -> jr.JBool(True) False -> jr.not(jr.call(l_state, "enabled_2", [l_layer, l_mapper])) }) {
            True -> {
            jr.set_field(l_body, "touchJumpHeld", jr.JBool(False))
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_sticks, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_stick = jr.call(l_sticks, "get_1", [jr.get(l_i)])
            case jr.truth(jr.le(jr.call(l_state, "joystick_2", [l_stick, jr.JBool(False)]), jr.JDouble(0.2))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_direction = jr.as_d(jr.call(l_state, "joystick_2", [l_stick, jr.JBool(True)]))
            let l_angle = jr.as_d(jr.call_static("Math", "abs_1", [l_direction]))
            case jr.truth(jr.lt(l_angle, jr.JDouble(67.5))) {
                True -> {
                jr.call(this, "control_2", [l_layer, jr.JStr("Right")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.gt(l_angle, jr.JDouble(112.5))) {
                True -> {
                jr.call(this, "control_2", [l_layer, jr.JStr("Left")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "ladders"), "isEmpty_0", []))) { True -> jr.gt(l_angle, jr.JDouble(22.5)) False -> jr.JBool(False) }) { True -> jr.lt(l_angle, jr.JDouble(157.5)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(this, "control_2", [l_layer, case jr.truth(jr.lt(l_direction, jr.JDouble(0.0))) { True -> jr.JStr("Up") False -> jr.JStr("Down") }])
                Nil
            }
                False -> Nil
            }
            jr.brk("")
            Nil
        })
            Nil
        }
            let l_pressed = jr.call(l_state, "pressingAny_1", [l_buttons])
            case jr.truth(case jr.truth(l_pressed) { True -> jr.not(jr.get_field(l_body, "touchJumpHeld")) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "control_2", [l_layer, jr.JStr("Jump")])
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "touchJumpHeld", l_pressed)
            jr.compound(fn() { jr.get_field(l_body, "jumpHeld") }, fn(jv) { jr.bor(jv, l_pressed) }, fn(jv) { jr.set_field(l_body, "jumpHeld", jv) })
        jr.JNull
    })
}

fn c1_m57__control(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_command] = jargs
        let l_body = jr.call(this, "body_1", [l_layer])
        case jr.truth(jr.call(jr.JStr("Jump"), "equalsIgnoreCase_1", [l_command])) {
            True -> {
            jr.set_field(l_body, "jump", jr.JBool(True))
            jr.set_field(l_body, "jumpHeld", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.JStr("Ladder"), "equalsIgnoreCase_1", [l_command])) {
            True -> {
            jr.set_field(l_body, "grabLadder", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.JStr("Up"), "equalsIgnoreCase_1", [l_command])) {
            True -> {
            jr.set_field(l_body, "climb", jr.JInt(-1))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.JStr("Down"), "equalsIgnoreCase_1", [l_command])) {
            True -> {
            jr.set_field(l_body, "climb", jr.JInt(1))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.JStr("Right"), "equalsIgnoreCase_1", [l_command])) {
            True -> {
            jr.incr(fn() { jr.get_field(l_body, "move") }, fn(jv) { jr.set_field(l_body, "move", jv) }, 1, True)
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.call(jr.JStr("Left"), "equalsIgnoreCase_1", [l_command])) {
            True -> {
            jr.incr(fn() { jr.get_field(l_body, "move") }, fn(jv) { jr.set_field(l_body, "move", jv) }, -1, True)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m58__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_elapsed, l_gravity, l_max_fall, l_jump, l_max_speed, l_acceleration, l_deceleration] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    let l_gravity = jr.as_d(l_gravity)
    let l_max_fall = jr.as_d(l_max_fall)
    let l_jump = jr.as_d(l_jump)
    let l_max_speed = jr.as_d(l_max_speed)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_deceleration = jr.as_d(l_deceleration)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_elapsed, jr.JLong(0))) { True -> jr.JBool(True) False -> jr.call(l_layer, "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_body = jr.call(this, "body_1", [l_layer])
            case jr.truth(jr.not(jr.get_field(l_body, "customJumpSpeed"))) {
            True -> {
            jr.set_field(l_body, "jumpSpeed", l_jump)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.get_field(l_body, "customGravity"))) {
            True -> {
            jr.set_field(l_body, "gravity", l_gravity)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.get_field(l_body, "customMaxFall"))) {
            True -> {
            jr.set_field(l_body, "maxFall", l_max_fall)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(l_body, "paused")) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "maxSpeed", l_max_speed)
            let l_limit = jr.as_d(jr.call(this, "maximumSpeed_1", [l_layer]))
            let l_seconds = jr.as_d(jr.div(jr.call_static("Math", "min_2", [l_elapsed, jr.JLong(100)]), jr.JDouble(1000.0)))
            case jr.truth(jr.gt(jr.get_field(l_body, "remainingMillis"), jr.JInt(0))) {
            True -> {
            jr.set_field(l_body, "remainingMillis", jr.call_static("Math", "max_2", [jr.JLong(0), jr.sub(jr.get_field(l_body, "remainingMillis"), l_elapsed)]))
            Nil
        }
            False -> Nil
        }
            let l_ladder = case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "ladders"), "isEmpty_0", []))) { True -> case jr.truth(case jr.truth(jr.get_field(l_body, "climbing")) { True -> jr.JBool(True) False -> jr.get_field(l_body, "grabLadder") }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_body, "climb"), jr.JInt(0)) } False -> jr.JBool(False) }) { True -> jr.call(this, "nearLadder_1", [l_layer]) False -> jr.JBool(False) }
            jr.set_field(l_body, "climbing", case jr.truth(l_ladder) { True -> case jr.truth(jr.not(jr.get_field(l_body, "jump"))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_body, "climb"), jr.JInt(0)) } False -> jr.JBool(False) })
            jr.set_field(l_body, "grabLadder", jr.JBool(False))
            case jr.truth(jr.get_field(l_body, "climbing")) {
            True -> {
            jr.set_field(l_body, "jump", jr.JBool(False))
            jr.set_field(l_body, "canJump", jr.JBool(True))
            jr.set_field(l_body, "sustainLeft", jr.JInt(0))
            Nil
        }
            False -> Nil
        }
            let l_taking_off = case jr.truth(case jr.truth(jr.get_field(l_body, "canJump")) { True -> jr.JBool(True) False -> jr.gt(jr.get_field(l_body, "remainingMillis"), jr.JInt(0)) }) { True -> jr.get_field(l_body, "jump") False -> jr.JBool(False) }
            case jr.truth(l_taking_off) {
            True -> {
            jr.set_field(l_body, "remainingMillis", jr.JInt(0))
            jr.set_field(l_body, "vy", jr.neg(jr.get_field(l_body, "jumpSpeed")))
            case jr.truth(jr.get_field(l_body, "evaluator")) {
                True -> {
                jr.set_field(l_body, "flightTime", jr.JInt(0))
                jr.set_field(l_body, "flightSpeed", jr.get_field(l_body, "jumpSpeed"))
                jr.set_field(l_body, "flightSustain", jr.get_field(l_body, "sustainDuration"))
                Nil
            }
                False -> Nil
            }
            jr.set_field(l_body, "sustainLeft", jr.get_field(l_body, "sustainDuration"))
            jr.set_field(l_body, "canJump", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "jump", jr.JBool(False))
            case jr.truth(case jr.truth(jr.not(jr.get_field(l_body, "dashing"))) { True -> jr.ne(jr.get_field(l_body, "move"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "facing", case jr.truth(jr.lt(jr.get_field(l_body, "move"), jr.JInt(0))) { True -> jr.JInt(-1) False -> jr.JInt(1) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.get_field(l_body, "dashHeld")) { True -> jr.get_field(l_body, "dashReady") False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_body, "maxDuration"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "dashReady", jr.JBool(False))
            jr.set_field(l_body, "dashing", jr.JBool(True))
            jr.set_field(l_body, "dashTime", jr.JInt(0))
            jr.set_field(l_body, "vx", jr.mul(jr.get_field(l_body, "facing"), jr.get_field(l_body, "dashInitial")))
            jr.set_field(l_body, "vy", jr.JInt(0))
            jr.set_field(l_body, "remainderY", jr.JInt(0))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.get_field(l_body, "dashing")) { True -> case jr.truth(case jr.truth(jr.get_field(l_body, "requestDive")) { True -> jr.JBool(True) False -> jr.ge(jr.get_field(l_body, "dashTime"), jr.get_field(l_body, "maxDuration")) }) { True -> jr.JBool(True) False -> case jr.truth(jr.not(jr.get_field(l_body, "dashHeld"))) { True -> jr.ge(jr.get_field(l_body, "dashTime"), jr.get_field(l_body, "minDuration")) False -> jr.JBool(False) } } False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "dashing", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(l_body, "dashHeld"))) { True -> jr.get_field(l_body, "grounded") False -> jr.JBool(False) }) { True -> jr.not(jr.get_field(l_body, "dashing")) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "dashReady", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "dashHeld", jr.JBool(False))
            case jr.truth(jr.get_field(l_body, "dashing")) {
            True -> {
            jr.compound(fn() { jr.get_field(l_body, "dashTime") }, fn(jv) { jr.add(jv, l_seconds) }, fn(jv) { jr.set_field(l_body, "dashTime", jv) })
            jr.set_field(l_body, "vx", jr.mul(jr.get_field(l_body, "facing"), jr.call_static("Math", "min_2", [jr.get_field(l_body, "dashMax"), jr.add(jr.call_static("Math", "abs_1", [jr.get_field(l_body, "vx")]), jr.mul(jr.get_field(l_body, "dashAcceleration"), l_seconds))])))
            Nil
        }
            False -> case jr.truth(jr.ne(jr.get_field(l_body, "move"), jr.JInt(0))) {
            True -> {
            jr.set_field(l_body, "vx", jr.call_static("Math", "max_2", [jr.neg(l_limit), jr.call_static("Math", "min_2", [l_limit, jr.add(jr.get_field(l_body, "vx"), jr.mul(jr.mul(jr.call_static("Math", "signum_1", [jr.get_field(l_body, "move")]), l_acceleration), l_seconds))])]))
            Nil
        }
            False -> {
            jr.set_field(l_body, "vx", jr.mul(jr.call_static("Math", "signum_1", [jr.get_field(l_body, "vx")]), jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.call_static("Math", "abs_1", [jr.get_field(l_body, "vx")]), jr.mul(l_deceleration, l_seconds))])))
            Nil
        }
        }
        }
            jr.set_field(l_body, "move", jr.JInt(0))
            case jr.truth(case jr.truth(jr.get_field(l_body, "requestDive")) { True -> jr.gt(jr.get_field(l_body, "diveLimit"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "diving", jr.JBool(True))
            jr.set_field(l_body, "remainingMillis", jr.JInt(0))
            jr.set_field(l_body, "canJump", jr.JBool(False))
            jr.set_field(l_body, "vy", jr.get_field(l_body, "diveSpeed"))
            jr.set_field(l_body, "remainderY", jr.JInt(0))
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "requestDive", jr.JBool(False))
            case jr.truth(case jr.truth(jr.not(jr.get_field(l_body, "jumpHeld"))) { True -> jr.get_field(l_body, "evaluator") False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "flightSustain", jr.call_static("Math", "min_2", [jr.get_field(l_body, "flightTime"), jr.get_field(l_body, "flightSustain")]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(l_body, "jumpHeld"))) { True -> jr.JBool(True) False -> jr.ge(jr.get_field(l_body, "vy"), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.get_field(l_body, "dashing") }) { True -> jr.JBool(True) False -> jr.get_field(l_body, "diving") }) {
            True -> {
            jr.set_field(l_body, "sustainLeft", jr.JInt(0))
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_body, "jumpHeld", jr.JBool(False))
            let l_sustained = jr.as_d(jr.call_static("Math", "min_2", [l_seconds, jr.get_field(l_body, "sustainLeft")]))
            jr.compound(fn() { jr.get_field(l_body, "sustainLeft") }, fn(jv) { jr.sub(jv, l_sustained) }, fn(jv) { jr.set_field(l_body, "sustainLeft", jv) })
            jr.compound(fn() { jr.get_field(l_body, "remainderX") }, fn(jv) { jr.add(jv, jr.mul(jr.get_field(l_body, "vx"), l_seconds)) }, fn(jv) { jr.set_field(l_body, "remainderX", jv) })
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.get_field(l_body, "evaluator")) { True -> jr.gt(jr.get_field(l_body, "flightSpeed"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.not(jr.get_field(l_body, "diving")) False -> jr.JBool(False) }) { True -> jr.not(jr.get_field(l_body, "dashing")) False -> jr.JBool(False) }) { True -> jr.not(jr.get_field(l_body, "climbing")) False -> jr.JBool(False) }) {
            True -> {
            let l_before = jr.as_d(jr.call_static("GDPlatformerTrajectory", "jumpY_5", [jr.get_field(l_body, "flightTime"), jr.get_field(l_body, "flightSustain"), jr.get_field(l_body, "flightSpeed"), jr.get_field(l_body, "gravity"), jr.get_field(l_body, "maxFall")]))
            jr.compound(fn() { jr.get_field(l_body, "flightTime") }, fn(jv) { jr.add(jv, l_seconds) }, fn(jv) { jr.set_field(l_body, "flightTime", jv) })
            let l_after = jr.as_d(jr.call_static("GDPlatformerTrajectory", "jumpY_5", [jr.get_field(l_body, "flightTime"), jr.get_field(l_body, "flightSustain"), jr.get_field(l_body, "flightSpeed"), jr.get_field(l_body, "gravity"), jr.get_field(l_body, "maxFall")]))
            jr.set_field(l_body, "vy", jr.div(jr.sub(l_after, l_before), l_seconds))
            jr.compound(fn() { jr.get_field(l_body, "remainderY") }, fn(jv) { jr.add(jv, jr.sub(l_after, l_before)) }, fn(jv) { jr.set_field(l_body, "remainderY", jv) })
            Nil
        }
            False -> {
            jr.set_field(l_body, "flightSpeed", jr.JInt(0))
            jr.set_field(l_body, "vy", case jr.truth(jr.get_field(l_body, "diving")) { True -> jr.call_static("Math", "min_2", [jr.get_field(l_body, "diveLimit"), jr.add(jr.get_field(l_body, "vy"), jr.mul(jr.get_field(l_body, "diveGravity"), l_seconds))]) False -> jr.call_static("Math", "min_2", [jr.get_field(l_body, "maxFall"), jr.add(jr.get_field(l_body, "vy"), jr.mul(case jr.truth(jr.get_field(l_body, "dashing")) { True -> jr.get_field(l_body, "dashGravity") False -> jr.get_field(l_body, "gravity") }, jr.sub(l_seconds, l_sustained)))]) })
            case jr.truth(jr.get_field(l_body, "climbing")) {
                True -> {
                jr.set_field(l_body, "vy", jr.mul(jr.get_field(l_body, "climb"), l_limit))
                Nil
            }
                False -> Nil
            }
            jr.compound(fn() { jr.get_field(l_body, "remainderY") }, fn(jv) { jr.add(jv, jr.mul(jr.get_field(l_body, "vy"), l_seconds)) }, fn(jv) { jr.set_field(l_body, "remainderY", jv) })
            Nil
        }
        }
            jr.set_field(l_body, "climb", jr.JInt(0))
            let l_dx = jr.as_i(jr.to_i(jr.get_field(l_body, "remainderX")))
            let l_dy = jr.as_i(jr.to_i(jr.get_field(l_body, "remainderY")))
            jr.compound(fn() { jr.get_field(l_body, "remainderX") }, fn(jv) { jr.sub(jv, l_dx) }, fn(jv) { jr.set_field(l_body, "remainderX", jv) })
            jr.compound(fn() { jr.get_field(l_body, "remainderY") }, fn(jv) { jr.sub(jv, l_dy) }, fn(jv) { jr.set_field(l_body, "remainderY", jv) })
            let l_x = jr.as_i(jr.add(jr.call(l_layer, "getXP_0", []), l_dx))
            let l_y = jr.cell(jr.as_i(jr.add(jr.call(l_layer, "getYP_0", []), l_dy)))
            let l_height = jr.as_i(jr.sub(jr.call(l_layer, "getY2_0", []), jr.call(l_layer, "getYP_0", [])))
            let l_was_grounded = jr.get_field(l_body, "grounded")
            jr.set_field(l_body, "grounded", jr.JBool(False))
            jr.for_each_simple(jr.get_field(this, "surfaces"), fn(l_platforms) { {
            let l_fixed = jr.call(jr.get_field(this, "bounds"), "getOrDefault_2", [l_platforms, jr.get_static("GDPlatformMotion", "WHOLE_OBJECT")])
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_platforms, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_platform = jr.call(l_platforms, "get_1", [jr.get(l_i)])
                case jr.truth(case jr.truth(jr.eq(l_platform, l_layer)) { True -> jr.JBool(True) False -> jr.call(l_platform, "isDestroyed_0", []) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_field = jr.ne(jr.get_field(l_platform, "field"), jr.get_static("GDMarchingField", "EMPTY"))
                let l_grid = jr.ne(jr.get_field(l_platform, "grid"), jr.get_static("GDMutableGrid", "EMPTY"))
                let l_rectangles = case jr.truth(l_field) { True -> jr.call(jr.get_field(l_platform, "field"), "hitboxes_0", []) False -> case jr.truth(l_grid) { True -> jr.get_field(jr.get_field(l_platform, "grid"), "bounds") False -> l_fixed } }
                let l_whole = jr.eq(jr.alen(l_rectangles), jr.JInt(0))
                case jr.truth(case jr.truth(case jr.truth(l_field) { True -> jr.JBool(True) False -> l_grid }) { True -> l_whole False -> jr.JBool(False) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                {
                    let l_r = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_r), jr.call_static("Math", "max_2", [jr.JInt(4), jr.alen(l_rectangles)])) }, fn() { jr.compound(fn() { jr.get(l_r) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_r, jv) }) Nil }, fn() {
                    let l_left = jr.as_i(jr.add(case jr.truth(l_field) { True -> jr.JInt(0) False -> jr.call(l_platform, "getXP_0", []) }, case jr.truth(l_whole) { True -> jr.JInt(0) False -> jr.aget(l_rectangles, jr.get(l_r)) }))
                    let l_right = jr.as_i(case jr.truth(l_whole) { True -> jr.call(l_platform, "getX2_0", []) False -> jr.add(l_left, jr.aget(l_rectangles, jr.add(jr.get(l_r), jr.JInt(2)))) })
                    case jr.truth(case jr.truth(jr.ge(l_x, l_right)) { True -> jr.JBool(True) False -> jr.le(jr.add(jr.call(l_layer, "getX2_0", []), l_dx), l_left) }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_top = jr.as_i(jr.add(case jr.truth(l_field) { True -> jr.JInt(0) False -> jr.call(l_platform, "getYP_0", []) }, case jr.truth(l_whole) { True -> jr.JInt(0) False -> jr.aget(l_rectangles, jr.add(jr.get(l_r), jr.JInt(1))) }))
                    let l_bottom = jr.as_i(case jr.truth(l_whole) { True -> jr.call(l_platform, "getY2_0", []) False -> jr.add(l_top, jr.aget(l_rectangles, jr.add(jr.get(l_r), jr.JInt(3)))) })
                    let l_foot_at_top = case jr.truth(case jr.truth(jr.get_field(l_body, "initialStep")) { True -> jr.get_field(l_body, "footOrigin") False -> jr.JBool(False) }) { True -> jr.eq(jr.call(l_layer, "getYP_0", []), l_top) False -> jr.JBool(False) }
                    let l_starts_on_floor = case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.get_field(l_body, "initialStep")) { True -> jr.JBool(True) False -> l_grid }) { True -> jr.not(jr.get_field(jr.call(this, "body_1", [l_platform]), "jumpThrough")) False -> jr.JBool(False) }) { True -> case jr.truth(l_foot_at_top) { True -> jr.JBool(True) False -> jr.le(jr.add(jr.call(l_layer, "getYP_0", []), jr.div(l_height, jr.JInt(2))), l_top) } False -> jr.JBool(False) }) { True -> jr.gt(jr.call(l_layer, "getY2_0", []), l_top) False -> jr.JBool(False) }
                    case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.get_field(l_body, "vy"), jr.JInt(0))) { True -> case jr.truth(jr.le(jr.call(l_layer, "getY2_0", []), l_top)) { True -> jr.JBool(True) False -> l_starts_on_floor } False -> jr.JBool(False) }) { True -> jr.ge(jr.add(jr.get(l_y), l_height), l_top) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set(l_y, jr.as_i(jr.sub(l_top, l_height)))
                        jr.set_field(l_body, "flightSpeed", jr.JInt(0))
                        jr.set_field(l_body, "grounded", jr.JBool(True))
                        jr.set_field(l_body, "diving", jr.JBool(False))
                        jr.set_field(l_body, "canJump", jr.JBool(True))
                        jr.set_field(l_body, "vy", jr.JInt(0))
                        jr.set_field(l_body, "remainderY", jr.JInt(0))
                        Nil
                    }
                        False -> case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(jr.call(this, "body_1", [l_platform]), "jumpThrough"))) { True -> jr.lt(jr.get_field(l_body, "vy"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.ge(jr.call(l_layer, "getYP_0", []), l_bottom) False -> jr.JBool(False) }) { True -> jr.le(jr.get(l_y), l_bottom) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set(l_y, jr.as_i(l_bottom))
                        jr.set_field(l_body, "flightSpeed", jr.JInt(0))
                        jr.set_field(l_body, "vy", jr.JInt(0))
                        jr.set_field(l_body, "remainderY", jr.JInt(0))
                        Nil
                    }
                        False -> Nil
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
            Nil
        } })
            case jr.truth(jr.get_field(l_body, "grounded")) {
            True -> {
            jr.set_field(l_body, "remainingMillis", jr.JInt(0))
            Nil
        }
            False -> case jr.truth(case jr.truth(case jr.truth(l_was_grounded) { True -> jr.not(l_taking_off) False -> jr.JBool(False) }) { True -> jr.ge(jr.get_field(l_body, "graceMillis"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "canJump", jr.JBool(False))
            jr.set_field(l_body, "remainingMillis", jr.get_field(l_body, "graceMillis"))
            Nil
        }
            False -> Nil
        }
        }
            jr.set_field(l_body, "initialStep", jr.JBool(False))
            jr.call(l_layer, "setPosition_3", [l_x, jr.get(l_y), jr.call(l_layer, "getZP_0", [])])
            jr.call(l_layer, "updateGDObject_1", [l_elapsed])
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPlatformMotion",
        "org.allbinary.game.canvas.GDPlatformMotion",
        "Object",
        [],
        False,
        [#("bodies", jr.JNull), #("bounds", jr.JNull), #("surfaces", jr.JNull), #("ladders", jr.JNull)],
        [#("WHOLE_OBJECT", jr.JNull)],
        [
            jr.Method("body_1", ["GDGameLayer"], False, c1_m7__body), 
            jr.Method("reset_0", [], False, c1_m8__reset), 
            jr.Method("beginFrame_0", [], False, c1_m9__beginframe), 
            jr.Method("addLadders_1", ["BasicArrayList"], False, c1_m10__addladders), 
            jr.Method("addLadders_2", ["BasicArrayList", "intArr"], False, c1_m11__addladders), 
            jr.Method("addJumpThroughTiles_2", ["BasicArrayList", "intArr"], False, c1_m12__addjumpthroughtiles), 
            jr.Method("onLadder_1", ["GDGameLayer"], False, c1_m13__onladder), 
            jr.Method("nearLadder_1", ["GDGameLayer"], False, c1_m14__nearladder), 
            jr.Method("addSurfaces_1", ["BasicArrayList"], False, c1_m15__addsurfaces), 
            jr.Method("contains_3", ["GDGameLayer", "int", "int"], False, c1_m16__contains), 
            jr.Method("addSurfaces_2", ["BasicArrayList", "intArr"], False, c1_m17__addsurfaces), 
            jr.Method("falling_1", ["GDGameLayer"], False, c1_m18__falling), 
            jr.Method("grounded_1", ["GDGameLayer"], False, c1_m19__grounded), 
            jr.Method("markFootOrigin_1", ["GDGameLayer"], False, c1_m20__markfootorigin), 
            jr.Method("canJump_1", ["GDGameLayer"], False, c1_m21__canjump), 
            jr.Method("allowJump_1", ["GDGameLayer"], False, c1_m22__allowjump), 
            jr.Method("jumpSpeed_1", ["GDGameLayer"], False, c1_m23__jumpspeed), 
            jr.Method("configureEvaluator_6", ["BasicArrayList", "double", "double", "double", "double", "double"], False, c1_m24__configureevaluator), 
            jr.Method("gravity_1", ["GDGameLayer"], False, c1_m25__gravity), 
            jr.Method("maxFall_1", ["GDGameLayer"], False, c1_m26__maxfall), 
            jr.Method("sustain_1", ["GDGameLayer"], False, c1_m27__sustain), 
            jr.Method("gravity_2", ["GDGameLayer", "double"], False, c1_m28__gravity), 
            jr.Method("maxFall_2", ["GDGameLayer", "double"], False, c1_m29__maxfall), 
            jr.Method("sustain_2", ["GDGameLayer", "double"], False, c1_m30__sustain), 
            jr.Method("jumpHeight_2", ["GDGameLayer", "double"], False, c1_m31__jumpheight), 
            jr.Method("drawJump_2", ["GDGameLayer", "GDPrimitiveDrawing"], False, c1_m32__drawjump), 
            jr.Method("evaluateJump_4", ["GDGameLayer", "String", "double", "double"], False, c1_m33__evaluatejump), 
            jr.Method("jumpSpeed_2", ["GDGameLayer", "double"], False, c1_m34__jumpspeed), 
            jr.Method("coyoteTime_2", ["GDGameLayer", "double"], False, c1_m35__coyotetime), 
            jr.Method("canCoyoteJump_1", ["GDGameLayer"], False, c1_m36__cancoyotejump), 
            jr.Method("jumping_1", ["GDGameLayer"], False, c1_m37__jumping), 
            jr.Method("hasBodies_0", [], False, c1_m38__hasbodies), 
            jr.Method("usesLayerBounds_1", ["GDGameLayer"], False, c1_m39__useslayerbounds), 
            jr.Method("horizontalSpeed_1", ["GDGameLayer"], False, c1_m40__horizontalspeed), 
            jr.Method("moving_1", ["GDGameLayer"], False, c1_m41__moving), 
            jr.Method("movingEvenALittle_1", ["GDGameLayer"], False, c1_m42__movingevenalittle), 
            jr.Method("setMaximumSpeed_2", ["GDGameLayer", "double"], False, c1_m43__setmaximumspeed), 
            jr.Method("maximumSpeed_1", ["GDGameLayer"], False, c1_m44__maximumspeed), 
            jr.Method("ignoreControls_2", ["GDGameLayer", "boolean"], False, c1_m45__ignorecontrols), 
            jr.Method("jumpThrough_2", ["GDGameLayer", "boolean"], False, c1_m46__jumpthrough), 
            jr.Method("active_2", ["GDGameLayer", "boolean"], False, c1_m47__active), 
            jr.Method("configureDive_4", ["GDGameLayer", "double", "double", "double"], False, c1_m48__configuredive), 
            jr.Method("configureDash_7", ["GDGameLayer", "double", "double", "double", "double", "double", "double"], False, c1_m49__configuredash), 
            jr.Method("dash_1", ["GDGameLayer"], False, c1_m50__dash), 
            jr.Method("dive_1", ["GDGameLayer"], False, c1_m51__dive), 
            jr.Method("setJumpSustain_2", ["GDGameLayer", "double"], False, c1_m52__setjumpsustain), 
            jr.Method("mapControls_6", ["GDGameLayer", "String", "String", "String", "String", "String"], False, c1_m53__mapcontrols), 
            jr.Method("remappedControls_3", ["GDGameLayer", "GDInstructionState", "boolean"], False, c1_m54__remappedcontrols), 
            jr.Method("defaultControls_2", ["GDGameLayer", "GDInstructionState"], False, c1_m55__defaultcontrols), 
            jr.Method("touchControls_5", ["GDGameLayer", "GDInstructionState", "String", "BasicArrayList", "BasicArrayList"], False, c1_m56__touchcontrols), 
            jr.Method("control_2", ["GDGameLayer", "String"], False, c1_m57__control), 
            jr.Method("step_8", ["GDGameLayer", "long", "double", "double", "double", "double", "double", "double"], False, c1_m58__step), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDPlatformMotion$Body

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "controls", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "graceMillis", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "initialStep", jr.JBool(True))
    jr.set_field(this, "canJump", jr.JBool(True))
    jr.set_field(this, "gravity", jr.as_d(jr.JDouble(1000.0)))
    jr.set_field(this, "maxFall", jr.as_d(jr.JDouble(700.0)))
    jr.set_field(this, "dashReady", jr.JBool(True))
    jr.set_field(this, "facing", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "speedLimit", jr.as_d(jr.to_d(jr.JInt(-1))))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDPlatformMotion$Body",
        "org.allbinary.game.canvas.GDPlatformMotion$Body",
        "Object",
        [],
        False,
        [#("controls", jr.JNull), #("vx", jr.JDouble(0.0)), #("vy", jr.JDouble(0.0)), #("remainderX", jr.JDouble(0.0)), #("remainderY", jr.JDouble(0.0)), #("grounded", jr.JBool(False)), #("footOrigin", jr.JBool(False)), #("graceMillis", jr.JLong(0)), #("remainingMillis", jr.JLong(0)), #("initialStep", jr.JBool(False)), #("paused", jr.JBool(False)), #("canJump", jr.JBool(False)), #("jump", jr.JBool(False)), #("jumpHeld", jr.JBool(False)), #("touchJumpHeld", jr.JBool(False)), #("jumpSpeed", jr.JDouble(0.0)), #("customJumpSpeed", jr.JBool(False)), #("evaluator", jr.JBool(False)), #("customSustain", jr.JBool(False)), #("gravity", jr.JDouble(0.0)), #("maxFall", jr.JDouble(0.0)), #("customGravity", jr.JBool(False)), #("customMaxFall", jr.JBool(False)), #("flightTime", jr.JDouble(0.0)), #("flightSpeed", jr.JDouble(0.0)), #("flightSustain", jr.JDouble(0.0)), #("sustainLeft", jr.JDouble(0.0)), #("sustainDuration", jr.JDouble(0.0)), #("diving", jr.JBool(False)), #("requestDive", jr.JBool(False)), #("dashHeld", jr.JBool(False)), #("dashing", jr.JBool(False)), #("dashReady", jr.JBool(False)), #("facing", jr.JInt(0)), #("dashTime", jr.JDouble(0.0)), #("dashInitial", jr.JDouble(0.0)), #("dashAcceleration", jr.JDouble(0.0)), #("dashMax", jr.JDouble(0.0)), #("dashGravity", jr.JDouble(0.0)), #("minDuration", jr.JDouble(0.0)), #("maxDuration", jr.JDouble(0.0)), #("diveSpeed", jr.JDouble(0.0)), #("diveGravity", jr.JDouble(0.0)), #("diveLimit", jr.JDouble(0.0)), #("move", jr.JInt(0)), #("speedLimit", jr.JDouble(0.0)), #("maxSpeed", jr.JDouble(0.0)), #("ignoreControls", jr.JBool(False)), #("jumpThrough", jr.JBool(False)), #("climbing", jr.JBool(False)), #("grabLadder", jr.JBool(False)), #("climb", jr.JInt(0))],
        [],
        [
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

