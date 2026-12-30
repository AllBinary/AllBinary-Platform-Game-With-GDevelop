// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDIndividualAnimationBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDIndividualAnimationBehavior", "instance", jr.new("GDIndividualAnimationBehavior", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDIndividualAnimationBehavior", "instance")
}

fn c1_m3__hasanimationended(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.call(l_current, "isLastFrame_0", []))) { True -> jr.JBool(True) False -> jr.not(jr.instance_of(jr.call(l_current, "getAnimationBehavior_0", []), "IndexedAnimationBehavior")) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_behavior = jr.call(l_current, "getAnimationBehavior_0", [])
            jr.ret(case jr.truth(jr.ge(jr.get_field(l_behavior, "loopTotal"), jr.JInt(0))) { True -> jr.ge(jr.get_field(l_behavior, "elapsedTime"), jr.get_field(l_behavior, "frameDelayTime")) False -> jr.JBool(False) })
        jr.JNull
    })
}

fn c1_m4__animate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_init_indexed_animation_interface_array, l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
    jr.method(fn() {
            jr.try_catch(fn() {
            case jr.truth(case jr.truth(jr.le(l_time_delta, jr.JLong(0))) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(l_gd_object, "timeScale"), jr.JFloat(0.0)) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            let l_indexed_animation = jr.aget(l_init_indexed_animation_interface_array, jr.get_field(l_gd_object, "animation"))
            let l_expected = jr.as_i(jr.call(l_gd_object, "animationFrameCount_0", []))
            case jr.truth(case jr.truth(jr.gt(l_expected, jr.JInt(0))) { True -> jr.ne(l_expected, jr.call(l_indexed_animation, "getSize_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            let l_timing = jr.call(l_indexed_animation, "getAnimationBehavior_0", [])
            let l_forward = jr.gt(jr.get_field(l_gd_object, "timeScale"), jr.JFloat(0.0))
            let l_looping = jr.lt(jr.get_field(l_timing, "loopTotal"), jr.JInt(0))
            let l_delay = jr.as_j(jr.get_field(l_timing, "frameDelayTime"))
            let l_scaled_delta = jr.as_j(jr.call_static("Math", "round_1", [jr.mul(l_time_delta, jr.call_static("Math", "abs_1", [jr.to_d(jr.get_field(l_gd_object, "timeScale"))]))]))
            let l_elapsed = jr.as_j(jr.add(jr.call_static("Math", "min_2", [jr.get_field(l_timing, "elapsedTime"), jr.sub(jr.get_static("Long", "MAX_VALUE"), l_scaled_delta)]), l_scaled_delta))
            let l_steps = jr.cell(jr.as_j(case jr.truth(jr.gt(l_delay, jr.JLong(0))) { True -> jr.div(l_elapsed, l_delay) False -> jr.JInt(1) }))
            jr.set_field(l_timing, "elapsedTime", case jr.truth(jr.gt(l_delay, jr.JLong(0))) { True -> jr.rem(l_elapsed, l_delay) False -> jr.JInt(0) })
            let l_size = jr.as_i(jr.call(l_indexed_animation, "getSize_0", []))
            case jr.truth(case jr.truth(l_looping) { True -> jr.gt(l_size, jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.compound(fn() { jr.get(l_steps) }, fn(jv) { jr.rem(jv, jr.to_j(l_size)) }, fn(jv) { jr.set(l_steps, jv) })
                Nil
            }
                False -> {
                jr.set(l_steps, jr.as_j(jr.call_static("Math", "min_2", [jr.get(l_steps), jr.call_static("Math", "max_2", [jr.JInt(1), l_size])])))
                Nil
            }
            }
            jr.while_loop("", fn() { jr.gt(jr.get(l_steps), jr.JLong(0)) }, fn() {
                case jr.truth(case jr.truth(case jr.truth(jr.not(l_looping)) { True -> l_forward False -> jr.JBool(False) }) { True -> jr.call(l_indexed_animation, "isLastFrame_0", []) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set_field(l_timing, "elapsedTime", l_delay)
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(l_forward) {
                    True -> {
                    jr.call(l_indexed_animation, "nextFrame_0", [])
                    Nil
                }
                    False -> {
                    jr.call(l_indexed_animation, "previousFrame_0", [])
                    Nil
                }
                }
                jr.incr(fn() { jr.get(l_steps) }, fn(jv) { jr.set(l_steps, jv) }, -1, True)
                Nil
            })
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_inherited(this, "GDIndividualAnimationBehavior", "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("animate"), l_e])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDAnimationBehaviorBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDIndividualAnimationBehavior",
        "org.allbinary.game.layer.GDIndividualAnimationBehavior",
        "GDAnimationBehaviorBase",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("hasAnimationEnded_1", ["IndexedAnimation"], True, c1_m3__hasanimationended), 
            jr.Method("animate_3", ["GDObject", "IndexedAnimationArr", "long"], False, c1_m4__animate), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

