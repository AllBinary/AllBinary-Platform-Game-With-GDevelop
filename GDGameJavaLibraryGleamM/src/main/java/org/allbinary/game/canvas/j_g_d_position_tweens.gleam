// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class()]
}

// class GDPositionTweens

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "lockObject", jr.new("Object", []))
    jr.set_field(this, "active", jr.new("ArrayList", []))
    jr.set_field(this, "sceneTransitions", jr.new("ArrayList", []))
    jr.set_field(this, "cameraTransitions", jr.new("ArrayList", []))
    jr.set_field(this, "completed", jr.new("WeakHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__eased(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_t, l_easing] = jargs
    let l_t = jr.as_d(l_t)
        let l_progress = jr.cell(jr.as_d(jr.JDouble(0.0)))
        case jr.truth(case jr.truth(jr.call(jr.JStr("swingFrom"), "equals_1", [l_easing])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("easeInBack"), "equals_1", [l_easing]) }) {
            True -> {
            jr.set(l_progress, jr.as_d(jr.mul(jr.mul(l_t, l_t), jr.sub(jr.mul(jr.JDouble(2.70158), l_t), jr.JDouble(1.70158)))))
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.call(jr.JStr("swingTo"), "equals_1", [l_easing])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("easeOutBack"), "equals_1", [l_easing]) }) {
            True -> {
            let l_u = jr.as_d(jr.sub(l_t, jr.JDouble(1.0)))
            jr.set(l_progress, jr.as_d(jr.add(jr.mul(jr.mul(l_u, l_u), jr.add(jr.mul(jr.JDouble(2.70158), l_u), jr.JDouble(1.70158))), jr.JDouble(1.0))))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("bouncePast"), "equals_1", [l_easing])) {
            True -> {
            let l_center = jr.as_d(case jr.truth(jr.lt(l_t, jr.div(jr.JDouble(1.0), jr.JDouble(2.75)))) { True -> jr.JInt(0) False -> case jr.truth(jr.lt(l_t, jr.div(jr.JDouble(2.0), jr.JDouble(2.75)))) { True -> jr.JDouble(1.5) False -> case jr.truth(jr.lt(l_t, jr.div(jr.JDouble(2.5), jr.JDouble(2.75)))) { True -> jr.JDouble(2.25) False -> jr.JDouble(2.625) } } })
            let l_distance = jr.as_d(jr.sub(jr.mul(jr.JDouble(2.75), l_t), l_center))
            jr.set(l_progress, jr.as_d(case jr.truth(jr.eq(l_center, jr.JDouble(0.0))) { True -> jr.mul(l_distance, l_distance) False -> jr.sub(case jr.truth(jr.eq(l_center, jr.JDouble(1.5))) { True -> jr.JDouble(1.25) False -> case jr.truth(jr.eq(l_center, jr.JDouble(2.25))) { True -> jr.JDouble(1.0625) False -> jr.JDouble(1.015625) } }, jr.mul(l_distance, l_distance)) }))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("easeOutQuad"), "equals_1", [l_easing])) {
            True -> {
            jr.set(l_progress, jr.as_d(jr.mul(l_t, jr.sub(jr.JDouble(2.0), l_t))))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("easeInOutQuad"), "equals_1", [l_easing])) {
            True -> {
            jr.set(l_progress, jr.as_d(case jr.truth(jr.lt(l_t, jr.JDouble(0.5))) { True -> jr.mul(jr.mul(jr.JDouble(2.0), l_t), l_t) False -> jr.sub(jr.JDouble(1.0), jr.mul(jr.mul(jr.JDouble(2.0), jr.sub(jr.JDouble(1.0), l_t)), jr.sub(jr.JDouble(1.0), l_t))) }))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("easeInOutCubic"), "equals_1", [l_easing])) {
            True -> {
            jr.set(l_progress, jr.as_d(case jr.truth(jr.lt(l_t, jr.JDouble(0.5))) { True -> jr.mul(jr.mul(jr.mul(jr.JDouble(4.0), l_t), l_t), l_t) False -> jr.sub(jr.JDouble(1.0), jr.mul(jr.mul(jr.mul(jr.JDouble(4.0), jr.sub(jr.JDouble(1.0), l_t)), jr.sub(jr.JDouble(1.0), l_t)), jr.sub(jr.JDouble(1.0), l_t))) }))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("easeInOutSine"), "equals_1", [l_easing])) {
            True -> {
            jr.set(l_progress, jr.as_d(jr.div(jr.sub(jr.JDouble(1.0), jr.call_static("Math", "cos_1", [jr.mul(l_t, jr.get_static("Math", "PI"))])), jr.JDouble(2.0))))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("easeOutSine"), "equals_1", [l_easing])) {
            True -> {
            jr.set(l_progress, jr.as_d(jr.call_static("Math", "sin_1", [jr.div(jr.mul(l_t, jr.get_static("Math", "PI")), jr.JDouble(2.0))])))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("easeOutExpo"), "equals_1", [l_easing])) {
            True -> {
            jr.set(l_progress, jr.as_d(case jr.truth(jr.ge(l_t, jr.JDouble(1.0))) { True -> jr.JInt(1) False -> jr.sub(jr.JDouble(1.0), jr.call_static("Math", "pow_2", [jr.JInt(2), jr.mul(jr.to_d(jr.JInt(-10)), l_t)])) }))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("easeOutCubic"), "equals_1", [l_easing])) {
            True -> {
            let l_inverse = jr.as_d(jr.sub(jr.JDouble(1.0), l_t))
            jr.set(l_progress, jr.as_d(jr.sub(jr.JDouble(1.0), jr.mul(jr.mul(l_inverse, l_inverse), l_inverse))))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("easeInCirc"), "equals_1", [l_easing])) {
            True -> {
            jr.set(l_progress, jr.as_d(jr.sub(jr.JDouble(1.0), jr.call_static("Math", "sqrt_1", [jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.JDouble(1.0), jr.mul(l_t, l_t))])]))))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("easeInCubic"), "equals_1", [l_easing])) {
            True -> {
            jr.set(l_progress, jr.as_d(jr.mul(jr.mul(l_t, l_t), l_t)))
            Nil
        }
            False -> {
            jr.set(l_progress, jr.as_d(l_t))
            Nil
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
    jr.as_d(jr.get(l_progress))
}

fn c1_m7__startcamera(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_name, l_layer, l_x, l_y, l_easing, l_duration] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_duration = jr.as_j(l_duration)
        {
            {
                let l_i = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "cameraTransitions"), "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
                let l_prior = jr.call(jr.get_field(this, "cameraTransitions"), "get_1", [jr.get(l_i)])
                case jr.truth(case jr.truth(jr.call(jr.get_field(l_prior, "name"), "equals_1", [l_name])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(l_prior, "layer"), "equals_1", [l_layer]) }) {
                    True -> {
                    jr.call(jr.get_field(this, "cameraTransitions"), "remove_1", [jr.get(l_i)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            let l_camera = jr.new("GDPositionTweens$CameraTransition", [l_state, l_name, l_layer, l_x, l_y, l_easing, l_duration])
            case jr.truth(jr.not(jr.call(l_camera, "update_1", [jr.get_field(l_camera, "start")]))) {
                True -> {
                jr.call(jr.get_field(this, "cameraTransitions"), "add_1", [l_camera])
                Nil
            }
                False -> Nil
            }
            Nil
        }
    jr.JNull
}

fn c1_m9__startscenevariable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_variables, l_name, l_path, l_target, l_easing, l_start, l_duration] = jargs
    let l_target = jr.as_d(l_target)
    let l_start = jr.as_j(l_start)
    let l_duration = jr.as_j(l_duration)
        {
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "sceneTransitions"), "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                case jr.truth(jr.call(jr.get_field(jr.call(jr.get_field(this, "sceneTransitions"), "get_1", [jr.get(l_index)]), "name"), "equals_1", [l_name])) {
                    True -> {
                    jr.call(jr.get_field(this, "sceneTransitions"), "remove_1", [jr.get(l_index)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            let l_transition = jr.new("GDPositionTweens$SceneTransition", [l_scene, l_variables, l_name, l_path, l_target, l_easing, l_start, l_duration])
            case jr.truth(jr.not(jr.call(l_transition, "update_1", [l_start]))) {
                True -> {
                jr.call(jr.get_field(this, "sceneTransitions"), "add_1", [l_transition])
                Nil
            }
                False -> Nil
            }
            Nil
        }
    jr.JNull
}

fn c1_m12__startvariable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_path, l_variables, l_target, l_easing, l_start, l_duration, l_destroy] = jargs
    let l_target = jr.as_d(l_target)
    let l_start = jr.as_j(l_start)
    let l_duration = jr.as_j(l_duration)
        jr.call(this, "schedule_1", [jr.new("GDPositionTweens$VariableTransition", [l_layer, l_name, l_path, l_variables, l_target, l_easing, l_start, l_duration, l_destroy])])
    jr.JNull
}

fn c1_m13__stop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_finish] = jargs
        {
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "active"), "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                let l_item = jr.call(jr.get_field(this, "active"), "get_1", [jr.get(l_index)])
                case jr.truth(case jr.truth(jr.eq(jr.get_field(l_item, "layer"), l_layer)) { True -> jr.call(jr.get_field(l_item, "name"), "equals_1", [l_name]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(this, "active"), "remove_1", [jr.get(l_index)])
                    case jr.truth(case jr.truth(l_finish) { True -> jr.call(l_item, "update_1", [jr.add(jr.get_field(l_item, "start"), jr.get_field(l_item, "duration"))]) False -> jr.JBool(False) }) {
                        True -> {
                        jr.call(this, "complete_1", [l_item])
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
    jr.JNull
}

fn c1_m15__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            jr.call(jr.get_field(this, "active"), "clear_0", [])
            jr.call(jr.get_field(this, "sceneTransitions"), "clear_0", [])
            jr.call(jr.get_field(this, "cameraTransitions"), "clear_0", [])
            jr.call(jr.get_field(this, "completed"), "clear_0", [])
            Nil
        }
    jr.JNull
}

fn c1_m16__finished(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
    jr.method(fn() {
            {
            jr.ret(case jr.truth(jr.call(jr.get_field(this, "completed"), "containsKey_1", [jr.get_field(l_layer, "gdObject")])) { True -> jr.call(jr.call(jr.get_field(this, "completed"), "get_1", [jr.get_field(l_layer, "gdObject")]), "contains_1", [l_name]) False -> jr.JBool(False) })
            Nil
        }
        jr.JNull
    })
}

fn c1_m17__complete(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_transition] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.ne(jr.get_field(jr.get_field(l_transition, "layer"), "gdObject"), jr.get_field(l_transition, "owner"))) { True -> jr.JBool(True) False -> jr.call(jr.get_field(l_transition, "layer"), "isDestroyed_0", []) }) {
            True -> {
            jr.call(jr.get_field(this, "completed"), "remove_1", [jr.get_field(l_transition, "owner")])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "completed"), "containsKey_1", [jr.get_field(jr.get_field(l_transition, "layer"), "gdObject")]))) {
            True -> {
            jr.call(jr.get_field(this, "completed"), "put_2", [jr.get_field(jr.get_field(l_transition, "layer"), "gdObject"), jr.new("HashSet", [])])
            Nil
        }
            False -> Nil
        }
            jr.call(jr.call(jr.get_field(this, "completed"), "get_1", [jr.get_field(jr.get_field(l_transition, "layer"), "gdObject")]), "add_1", [jr.get_field(l_transition, "name")])
        jr.JNull
    })
}

fn c1_m18__progress(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
            {
            jr.for_each_simple(jr.get_field(this, "active"), fn(l_item) { {
                case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(l_item, "layer"), l_layer)) { True -> jr.eq(jr.get_field(l_item, "owner"), jr.get_field(l_layer, "gdObject")) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(l_item, "name"), "equals_1", [l_name]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.as_d(jr.call(l_item, "progress_1", [l_now])))
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            jr.ret(jr.as_d(case jr.truth(jr.call(this, "finished_2", [l_layer, l_name])) { True -> jr.JDouble(1.0) False -> jr.JDouble(0.0) }))
            Nil
        }
        jr.JNull
    })
}

fn c1_m19__playing(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
    jr.method(fn() {
            {
            jr.for_each_simple(jr.get_field(this, "active"), fn(l_item) { {
                case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(l_item, "layer"), l_layer)) { True -> jr.eq(jr.get_field(l_item, "owner"), jr.get_field(l_layer, "gdObject")) False -> jr.JBool(False) }) { True -> jr.call(jr.get_field(l_item, "name"), "equals_1", [l_name]) False -> jr.JBool(False) }) {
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
        jr.JNull
    })
}

fn c1_m20__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_horizontal, l_target, l_easing, l_now, l_duration, l_destroy] = jargs
    let l_target = jr.as_d(l_target)
    let l_now = jr.as_j(l_now)
    let l_duration = jr.as_j(l_duration)
        jr.call(this, "schedule_1", [jr.new("GDPositionTweens$Transition", [l_layer, l_name, l_horizontal, l_target, l_easing, l_now, l_duration, l_destroy])])
    jr.JNull
}

fn c1_m21__startsize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_width, l_target, l_easing, l_now, l_duration, l_destroy] = jargs
    let l_target = jr.as_d(l_target)
    let l_now = jr.as_j(l_now)
    let l_duration = jr.as_j(l_duration)
        let l_item = jr.new("GDPositionTweens$Transition", [l_layer, l_name, l_width, l_target, l_easing, l_now, l_duration, l_destroy])
        jr.set_field(l_item, "resizing", jr.JBool(True))
        jr.set_field(l_item, "initialSize", case jr.truth(l_width) { True -> jr.get_field(jr.get_field(l_layer, "gdObject"), "width") False -> jr.get_field(jr.get_field(l_layer, "gdObject"), "height") })
        jr.set_field(l_item, "distance", jr.sub(l_target, jr.get_field(l_item, "initialSize")))
        jr.call(this, "schedule_1", [l_item])
    jr.JNull
}

fn c1_m22__startopacity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_target, l_easing, l_now, l_duration, l_destroy] = jargs
    let l_target = jr.as_d(l_target)
    let l_now = jr.as_j(l_now)
    let l_duration = jr.as_j(l_duration)
        let l_transition = jr.new("GDPositionTweens$Transition", [l_layer, l_name, jr.JBool(True), jr.call(l_layer, "getXP_0", []), l_easing, l_now, l_duration, l_destroy])
        jr.set_field(l_transition, "alpha", jr.JBool(True))
        jr.set_field(l_transition, "initialOpacity", jr.get_field(jr.get_field(l_layer, "gdObject"), "opacity"))
        jr.set_field(l_transition, "distance", jr.sub(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), l_target])]), jr.get_field(l_transition, "initialOpacity")))
        jr.call(this, "schedule_1", [l_transition])
    jr.JNull
}

fn c1_m23__startscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_x, l_y, l_easing, l_now, l_duration, l_destroy] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_now = jr.as_j(l_now)
    let l_duration = jr.as_j(l_duration)
        let l_transition = jr.new("GDPositionTweens$Transition", [l_layer, l_name, jr.JBool(True), jr.call(l_layer, "getXP_0", []), l_easing, l_now, l_duration, l_destroy])
        jr.set_field(l_transition, "scaling", jr.JBool(True))
        jr.set_field(l_transition, "initialScaleX", jr.get_field(jr.get_field(l_layer, "gdObject"), "scaleX"))
        jr.set_field(l_transition, "initialScaleY", jr.get_field(jr.get_field(l_layer, "gdObject"), "scaleY"))
        jr.set_field(l_transition, "distance", jr.sub(l_x, jr.get_field(l_transition, "initialScaleX")))
        jr.set_field(l_transition, "otherDistance", jr.sub(l_y, jr.get_field(l_transition, "initialScaleY")))
        jr.call(l_layer, "setScalable_0", [])
        jr.call(this, "schedule_1", [l_transition])
    jr.JNull
}

fn c1_m24__startangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_target, l_easing, l_now, l_duration, l_destroy] = jargs
    let l_target = jr.as_d(l_target)
    let l_now = jr.as_j(l_now)
    let l_duration = jr.as_j(l_duration)
        let l_transition = jr.new("GDPositionTweens$Transition", [l_layer, l_name, jr.JBool(True), jr.call(l_layer, "getXP_0", []), l_easing, l_now, l_duration, l_destroy])
        jr.set_field(l_transition, "angular", jr.JBool(True))
        jr.set_field(l_transition, "initialAngle", jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", []))
        jr.set_field(l_transition, "distance", jr.sub(l_target, jr.get_field(l_transition, "initialAngle")))
        jr.call(this, "schedule_1", [l_transition])
    jr.JNull
}

fn c1_m25__startposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_x, l_y, l_easing, l_now, l_duration, l_destroy] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_now = jr.as_j(l_now)
    let l_duration = jr.as_j(l_duration)
        let l_transition = jr.new("GDPositionTweens$Transition", [l_layer, l_name, jr.JBool(True), l_x, l_easing, l_now, l_duration, l_destroy])
        jr.set_field(l_transition, "otherDistance", jr.sub(l_y, jr.call(l_layer, "getYP_0", [])))
        jr.call(this, "schedule_1", [l_transition])
    jr.JNull
}

fn c1_m26__schedule(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_next] = jargs
        {
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "active"), "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                let l_item = jr.call(jr.get_field(this, "active"), "get_1", [jr.get(l_index)])
                case jr.truth(case jr.truth(jr.eq(jr.get_field(l_item, "layer"), jr.get_field(l_next, "layer"))) { True -> jr.call(jr.get_field(l_item, "name"), "equals_1", [jr.get_field(l_next, "name")]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(this, "active"), "remove_1", [jr.get(l_index)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            case jr.truth(jr.call(jr.get_field(this, "completed"), "containsKey_1", [jr.get_field(jr.get_field(l_next, "layer"), "gdObject")])) {
                True -> {
                jr.call(jr.call(jr.get_field(this, "completed"), "get_1", [jr.get_field(jr.get_field(l_next, "layer"), "gdObject")]), "remove_1", [jr.get_field(l_next, "name")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(l_next, "update_1", [jr.get_field(l_next, "start")])) {
                True -> {
                jr.call(this, "complete_1", [l_next])
                Nil
            }
                False -> {
                jr.call(jr.get_field(this, "active"), "add_1", [l_next])
                Nil
            }
            }
            Nil
        }
    jr.JNull
}

fn c1_m27__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
        {
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "cameraTransitions"), "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                case jr.truth(jr.call(jr.call(jr.get_field(this, "cameraTransitions"), "get_1", [jr.get(l_index)]), "update_1", [l_now])) {
                    True -> {
                    jr.call(jr.get_field(this, "cameraTransitions"), "remove_1", [jr.get(l_index)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "sceneTransitions"), "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                case jr.truth(jr.call(jr.call(jr.get_field(this, "sceneTransitions"), "get_1", [jr.get(l_index)]), "update_1", [l_now])) {
                    True -> {
                    jr.call(jr.get_field(this, "sceneTransitions"), "remove_1", [jr.get(l_index)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "active"), "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                let l_transition = jr.call(jr.get_field(this, "active"), "get_1", [jr.get(l_index)])
                case jr.truth(jr.call(l_transition, "update_1", [l_now])) {
                    True -> {
                    jr.call(jr.get_field(this, "active"), "remove_1", [jr.get(l_index)])
                    jr.call(this, "complete_1", [l_transition])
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
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPositionTweens",
        "org.allbinary.game.canvas.GDPositionTweens",
        "Object",
        [],
        False,
        [#("lockObject", jr.JNull), #("active", jr.JNull), #("sceneTransitions", jr.JNull), #("cameraTransitions", jr.JNull), #("completed", jr.JNull)],
        [],
        [
            jr.Method("eased_2", ["double", "String"], True, c1_m5__eased), 
            jr.Method("startCamera_7", ["GDInstructionState", "String", "String", "double", "double", "String", "long"], False, c1_m7__startcamera), 
            jr.Method("startSceneVariable_8", ["GDSceneGlobals", "GDInstructionVariables", "String", "String", "double", "String", "long", "long"], False, c1_m9__startscenevariable), 
            jr.Method("startVariable_9", ["GDGameLayer", "String", "String", "GDInstructionVariables", "double", "String", "long", "long", "boolean"], False, c1_m12__startvariable), 
            jr.Method("stop_3", ["GDGameLayer", "String", "boolean"], False, c1_m13__stop), 
            jr.Method("clear_0", [], False, c1_m15__clear), 
            jr.Method("finished_2", ["GDGameLayer", "String"], False, c1_m16__finished), 
            jr.Method("complete_1", ["GDPositionTweens$Transition"], False, c1_m17__complete), 
            jr.Method("progress_3", ["GDGameLayer", "String", "long"], False, c1_m18__progress), 
            jr.Method("playing_2", ["GDGameLayer", "String"], False, c1_m19__playing), 
            jr.Method("start_8", ["GDGameLayer", "String", "boolean", "double", "String", "long", "long", "boolean"], False, c1_m20__start), 
            jr.Method("startSize_8", ["GDGameLayer", "String", "boolean", "double", "String", "long", "long", "boolean"], False, c1_m21__startsize), 
            jr.Method("startOpacity_7", ["GDGameLayer", "String", "double", "String", "long", "long", "boolean"], False, c1_m22__startopacity), 
            jr.Method("startScale_8", ["GDGameLayer", "String", "double", "double", "String", "long", "long", "boolean"], False, c1_m23__startscale), 
            jr.Method("startAngle_7", ["GDGameLayer", "String", "double", "String", "long", "long", "boolean"], False, c1_m24__startangle), 
            jr.Method("startPosition_8", ["GDGameLayer", "String", "double", "double", "String", "long", "long", "boolean"], False, c1_m25__startposition), 
            jr.Method("schedule_1", ["GDPositionTweens$Transition"], False, c1_m26__schedule), 
            jr.Method("update_1", ["long"], False, c1_m27__update), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDPositionTweens$CameraTransition

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m12__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
            let l_t = jr.as_d(case jr.truth(jr.le(jr.get_field(this, "duration"), jr.JLong(0))) { True -> jr.JInt(1) False -> jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(1), jr.div(jr.to_d(jr.sub(l_now, jr.get_field(this, "start"))), jr.to_d(jr.get_field(this, "duration")))])]) })
            let l_progress = jr.as_d(case jr.truth(jr.ge(l_t, jr.JDouble(1.0))) { True -> jr.JInt(1) False -> jr.call_static("GDPositionTweens", "eased_2", [l_t, jr.get_field(this, "easing")]) })
            jr.call(jr.get_field(this, "state"), "centerWorldView_3", [jr.get_field(this, "layer"), jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(jr.get_field(this, "fromX")), jr.mul(jr.sub(jr.get_field(this, "toX"), jr.to_d(jr.get_field(this, "fromX"))), l_progress))])), jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(jr.get_field(this, "fromY")), jr.mul(jr.sub(jr.get_field(this, "toY"), jr.to_d(jr.get_field(this, "fromY"))), l_progress))]))])
    jr.ge(l_t, jr.JDouble(1.0))
}

fn c2_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_name, l_layer, l_x, l_y, l_easing, l_duration] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_duration = jr.as_j(l_duration)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "state", l_state)
            jr.set_field(this, "name", l_name)
            jr.set_field(this, "layer", l_layer)
            jr.set_field(this, "easing", l_easing)
            jr.set_field(this, "fromX", jr.as_i(jr.call(l_state, "cameraLeft_1", [l_layer])))
            jr.set_field(this, "fromY", jr.as_i(jr.call(l_state, "cameraTop_1", [l_layer])))
            jr.set_field(this, "toX", jr.as_d(l_x))
            jr.set_field(this, "toY", jr.as_d(l_y))
            jr.set_field(this, "start", jr.as_j(jr.call(l_state, "sceneTime_0", [])))
            jr.set_field(this, "duration", jr.as_j(l_duration))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDPositionTweens$CameraTransition",
        "org.allbinary.game.canvas.GDPositionTweens$CameraTransition",
        "Object",
        [],
        False,
        [#("state", jr.JNull), #("name", jr.JNull), #("layer", jr.JNull), #("easing", jr.JNull), #("fromX", jr.JInt(0)), #("fromY", jr.JInt(0)), #("toX", jr.JDouble(0.0)), #("toY", jr.JDouble(0.0)), #("start", jr.JLong(0)), #("duration", jr.JLong(0))],
        [],
        [
            jr.Method("update_1", ["long"], False, c2_m12__update), 
            jr.Method("jinit_7", ["GDInstructionState", "String", "String", "double", "double", "String", "long"], False, c2_jinit11)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDPositionTweens$SceneTransition

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m11__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
            let l_t = jr.as_d(case jr.truth(jr.le(jr.get_field(this, "duration"), jr.JLong(0))) { True -> jr.JInt(1) False -> jr.call_static("Math", "min_2", [jr.JInt(1), jr.call_static("Math", "max_2", [jr.JInt(0), jr.div(jr.to_d(jr.sub(l_now, jr.get_field(this, "start"))), jr.to_d(jr.get_field(this, "duration")))])]) })
            let l_value = jr.as_d(case jr.truth(jr.ge(l_t, jr.JDouble(1.0))) { True -> jr.get_field(this, "target") False -> jr.add(jr.get_field(this, "initial"), jr.mul(jr.sub(jr.get_field(this, "target"), jr.get_field(this, "initial")), jr.call_static("GDPositionTweens", "eased_2", [l_t, jr.get_field(this, "easing")]))) })
            jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_field(this, "scene"), jr.get_field(this, "path"), l_value])
    jr.ge(l_t, jr.JDouble(1.0))
}

fn c3_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_variables, l_name, l_path, l_target, l_easing, l_start, l_duration] = jargs
    let l_target = jr.as_d(l_target)
    let l_start = jr.as_j(l_start)
    let l_duration = jr.as_j(l_duration)
    jr.super_init("Object", this, [])
    c3_jfields(this)
            jr.set_field(this, "scene", l_scene)
            jr.set_field(this, "variables", l_variables)
            jr.set_field(this, "name", l_name)
            jr.set_field(this, "path", l_path)
            jr.set_field(this, "target", jr.as_d(l_target))
            jr.set_field(this, "easing", l_easing)
            jr.set_field(this, "start", jr.as_j(l_start))
            jr.set_field(this, "duration", jr.as_j(l_duration))
            let l_value = jr.call(l_variables, "get_2", [l_scene, l_path])
            jr.set_field(this, "initial", jr.as_d(case jr.truth(jr.instance_of(l_value, "Number")) { True -> jr.call(l_value, "doubleValue_0", []) False -> jr.JInt(0) }))
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDPositionTweens$SceneTransition",
        "org.allbinary.game.canvas.GDPositionTweens$SceneTransition",
        "Object",
        [],
        False,
        [#("scene", jr.JNull), #("variables", jr.JNull), #("name", jr.JNull), #("path", jr.JNull), #("easing", jr.JNull), #("initial", jr.JDouble(0.0)), #("target", jr.JDouble(0.0)), #("start", jr.JLong(0)), #("duration", jr.JLong(0))],
        [],
        [
            jr.Method("update_1", ["long"], False, c3_m11__update), 
            jr.Method("jinit_8", ["GDSceneGlobals", "GDInstructionVariables", "String", "String", "double", "String", "long", "long"], False, c3_jinit10)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDPositionTweens$Transition

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m23__progress(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.as_d(case jr.truth(jr.le(jr.get_field(this, "duration"), jr.JLong(0))) { True -> jr.JDouble(1.0) False -> jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(1), jr.div(jr.to_d(jr.sub(l_now, jr.get_field(this, "start"))), jr.to_d(jr.get_field(this, "duration")))])]) })
}

fn c4_m24__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
                case jr.truth(case jr.truth(jr.ne(jr.get_field(jr.get_field(this, "layer"), "gdObject"), jr.get_field(this, "owner"))) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "layer"), "isDestroyed_0", []) }) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
                let l_t = jr.as_d(jr.call(this, "progress_1", [l_now]))
                jr.call(this, "apply_1", [jr.call_static("GDPositionTweens", "eased_2", [l_t, jr.get_field(this, "easing")])])
                case jr.truth(case jr.truth(jr.ge(l_t, jr.JDouble(1.0))) { True -> jr.get_field(this, "destroy") False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "layer"), "setDestroyed_1", [jr.JBool(True)])
                Nil
            }
                False -> Nil
            }
                jr.ret(jr.ge(l_t, jr.JDouble(1.0)))
        jr.JNull
    })
}

fn c4_m25__apply(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_progress] = jargs
    let l_progress = jr.as_d(l_progress)
            let l_amount = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "distance"), l_progress)])))
            let l_delta = jr.as_i(jr.sub(l_amount, jr.get_field(this, "advanced")))
            jr.set_field(this, "advanced", jr.as_i(l_amount))
            let l_other_amount = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "otherDistance"), l_progress)])))
            let l_other_delta = jr.as_i(jr.sub(l_other_amount, jr.get_field(this, "otherAdvanced")))
            jr.set_field(this, "otherAdvanced", jr.as_i(l_other_amount))
            case jr.truth(jr.get_field(this, "scaling")) {
                True -> {
                jr.set_field(jr.get_field(this, "owner"), "scaleX", jr.to_f(jr.add(jr.to_d(jr.get_field(this, "initialScaleX")), jr.mul(jr.get_field(this, "distance"), l_progress))))
                jr.set_field(jr.get_field(this, "owner"), "scaleY", jr.to_f(jr.add(jr.to_d(jr.get_field(this, "initialScaleY")), jr.mul(jr.get_field(this, "otherDistance"), l_progress))))
                jr.call(jr.get_field(this, "layer"), "updateGDObject_1", [jr.JInt(0)])
                Nil
            }
                False -> case jr.truth(jr.get_field(this, "resizing")) {
                True -> {
                let l_dimension = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.add(jr.get_field(this, "initialSize"), l_amount)]))
                jr.call(jr.get_field(jr.get_field(this, "layer"), "gdObject"), "updateSize_2", [case jr.truth(jr.get_field(this, "horizontal")) { True -> l_dimension False -> jr.get_field(jr.get_field(jr.get_field(this, "layer"), "gdObject"), "width") }, case jr.truth(jr.get_field(this, "horizontal")) { True -> jr.get_field(jr.get_field(jr.get_field(this, "layer"), "gdObject"), "height") False -> l_dimension }])
                jr.call(jr.get_field(this, "layer"), "updateSize_0", [])
                Nil
            }
                False -> case jr.truth(jr.get_field(this, "alpha")) {
                True -> {
                jr.set_field(jr.get_field(jr.get_field(this, "layer"), "gdObject"), "opacity", jr.to_f(jr.add(jr.to_d(jr.get_field(this, "initialOpacity")), jr.mul(jr.get_field(this, "distance"), l_progress))))
                jr.call(jr.get_field(this, "layer"), "updateGDObject_1", [jr.JInt(0)])
                Nil
            }
                False -> case jr.truth(jr.get_field(this, "angular")) {
                True -> {
                case jr.truth(jr.ne(l_delta, jr.JInt(0))) {
                    True -> {
                    jr.call(jr.get_field(jr.get_field(this, "layer"), "gdObject"), "setAngle_2", [jr.to_s(jr.add(jr.get_field(this, "initialAngle"), l_amount)), jr.get_field(this, "layer")])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.ne(l_delta, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(l_other_delta, jr.JInt(0)) }) {
                True -> {
                jr.call(jr.get_field(this, "layer"), "setPosition_3", [jr.add(jr.call(jr.get_field(this, "layer"), "getXP_0", []), case jr.truth(jr.get_field(this, "horizontal")) { True -> l_delta False -> l_other_delta }), jr.add(jr.call(jr.get_field(this, "layer"), "getYP_0", []), case jr.truth(jr.get_field(this, "horizontal")) { True -> l_other_delta False -> l_delta }), jr.call(jr.get_field(this, "layer"), "getZP_0", [])])
                jr.call(jr.get_field(this, "layer"), "updateGDObject_1", [jr.JInt(0)])
                Nil
            }
                False -> Nil
            }
            }
            }
            }
            }
    jr.JNull
}

fn c4_jinit22(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_horizontal, l_target, l_easing, l_start, l_duration, l_destroy] = jargs
    let l_target = jr.as_d(l_target)
    let l_start = jr.as_j(l_start)
    let l_duration = jr.as_j(l_duration)
    jr.super_init("Object", this, [])
    c4_jfields(this)
            jr.set_field(this, "layer", l_layer)
            jr.set_field(this, "owner", jr.get_field(l_layer, "gdObject"))
            jr.set_field(this, "name", l_name)
            jr.set_field(this, "horizontal", l_horizontal)
            jr.set_field(this, "distance", jr.as_d(jr.sub(l_target, case jr.truth(l_horizontal) { True -> jr.call(l_layer, "getXP_0", []) False -> jr.call(l_layer, "getYP_0", []) })))
            jr.set_field(this, "easing", l_easing)
            jr.set_field(this, "start", jr.as_j(l_start))
            jr.set_field(this, "duration", jr.as_j(l_duration))
            jr.set_field(this, "destroy", l_destroy)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDPositionTweens$Transition",
        "org.allbinary.game.canvas.GDPositionTweens$Transition",
        "Object",
        [],
        False,
        [#("layer", jr.JNull), #("owner", jr.JNull), #("name", jr.JNull), #("horizontal", jr.JBool(False)), #("distance", jr.JDouble(0.0)), #("angular", jr.JBool(False)), #("resizing", jr.JBool(False)), #("scaling", jr.JBool(False)), #("initialScaleX", jr.JFloat(0.0)), #("initialScaleY", jr.JFloat(0.0)), #("initialSize", jr.JInt(0)), #("alpha", jr.JBool(False)), #("initialOpacity", jr.JFloat(0.0)), #("initialAngle", jr.JInt(0)), #("easing", jr.JNull), #("start", jr.JLong(0)), #("duration", jr.JLong(0)), #("destroy", jr.JBool(False)), #("advanced", jr.JInt(0)), #("otherDistance", jr.JDouble(0.0)), #("otherAdvanced", jr.JInt(0))],
        [],
        [
            jr.Method("progress_1", ["long"], False, c4_m23__progress), 
            jr.Method("update_1", ["long"], False, c4_m24__update), 
            jr.Method("apply_1", ["double"], False, c4_m25__apply), 
            jr.Method("jinit_8", ["GDGameLayer", "String", "boolean", "double", "String", "long", "long", "boolean"], False, c4_jinit22)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GDPositionTweens$VariableTransition

fn c5_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m6__apply(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_progress] = jargs
    let l_progress = jr.as_d(l_progress)
            jr.call(jr.get_field(this, "variables"), "set_3", [jr.get_inherited(this, "GDPositionTweens$VariableTransition", "owner"), jr.get_field(this, "path"), case jr.truth(jr.eq(l_progress, jr.JDouble(1.0))) { True -> jr.get_field(this, "target") False -> jr.add(jr.get_field(this, "initial"), jr.mul(jr.sub(jr.get_field(this, "target"), jr.get_field(this, "initial")), l_progress)) }])
    jr.JNull
}

fn c5_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_path, l_variables, l_target, l_easing, l_start, l_duration, l_destroy] = jargs
    let l_target = jr.as_d(l_target)
    let l_start = jr.as_j(l_start)
    let l_duration = jr.as_j(l_duration)
            jr.super_init("GDPositionTweens$Transition", this, [l_layer, l_name, jr.JBool(True), jr.call(l_layer, "getXP_0", []), l_easing, l_start, l_duration, l_destroy])
            c5_jfields(this)
            jr.set_field(this, "variables", l_variables)
            jr.set_field(this, "path", l_path)
            jr.set_field(this, "target", jr.as_d(l_target))
            let l_value = jr.call(l_variables, "get_2", [jr.get_inherited(this, "GDPositionTweens$VariableTransition", "owner"), l_path])
            jr.set_field(this, "initial", jr.as_d(case jr.truth(jr.instance_of(l_value, "Number")) { True -> jr.call(l_value, "doubleValue_0", []) False -> jr.JDouble(0.0) }))
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "GDPositionTweens$VariableTransition",
        "org.allbinary.game.canvas.GDPositionTweens$VariableTransition",
        "GDPositionTweens$Transition",
        [],
        False,
        [#("variables", jr.JNull), #("path", jr.JNull), #("initial", jr.JDouble(0.0)), #("target", jr.JDouble(0.0))],
        [],
        [
            jr.Method("apply_1", ["double"], False, c5_m6__apply), 
            jr.Method("jinit_9", ["GDGameLayer", "String", "String", "GDInstructionVariables", "double", "String", "long", "long", "boolean"], False, c5_jinit5)],
        c5_jfields,
        c5_jclinit,
    )
}

