// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "randomFactory", jr.call_static("MyRandomFactory", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "globalsGameTickTimeDelayHelper", jr.new("GameTickTimeDelayHelper", [jr.call_static("System", "currentTimeMillis_0", [])]))
    jr.set_field(this, "resizeMode", jr.JStr(""))
    jr.set_field(this, "currentSceneName", jr.JStr(""))
    jr.set_field(this, "fStringMaker", jr.new("StringMaker", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDUtil", "instance", jr.new("GDUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDUtil", "instance")
}

fn c1_m9__timedelta(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.mul(jr.get_field(jr.get_field(this, "globalsGameTickTimeDelayHelper"), "timeDelta"), jr.JDouble(0.001)))
}

fn c1_m12__setadaptresolution(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_enabled, l_project_width, l_project_height] = jargs
    let l_project_width = jr.as_i(l_project_width)
    let l_project_height = jr.as_i(l_project_height)
        case jr.truth(case jr.truth(l_enabled) { True -> jr.eq(jr.get_field(this, "resolutionWidth"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "setResolution_2", [l_project_width, l_project_height])
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "adaptResolution", l_enabled)
    jr.JNull
}

fn c1_m13__setresizemode(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mode] = jargs
        jr.set_field(this, "resizeMode", l_mode)
    jr.JNull
}

fn c1_m14__mouseinsidecanvas(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_x = jr.as_i(jr.call(this, "MouseX_0", []))
        let l_y = jr.as_i(jr.call(this, "MouseY_0", []))
    case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.JInt(0))) { True -> jr.ge(l_y, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(l_x, jr.call(this, "ScreenWidth_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.call(jr.get_field(this, "gameTickDisplayInfoSingleton"), "getLastHeight_0", [])) False -> jr.JBool(False) }
}

fn c1_m17__setresolution(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        case jr.truth(case jr.truth(jr.gt(l_width, jr.JInt(0))) { True -> jr.gt(l_height, jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "resolutionWidth", jr.as_i(l_width))
            jr.set_field(this, "resolutionHeight", jr.as_i(l_height))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m18__resetresolution(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "adaptResolution", jr.JBool(False))
        jr.set_field(this, "resizeMode", jr.JStr(""))
        jr.set_field(this, "resolutionWidth", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "resolutionHeight", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_m19__screenwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "gameTickDisplayInfoSingleton"), "getLastWidth_0", []))
}

fn c1_m21__setcurrentscenename(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.set_field(this, "currentSceneName", l_name)
    jr.JNull
}

fn c1_m22__currentscenename(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "currentSceneName")
}

fn c1_m23__scenewindowwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_physical = jr.as_i(jr.call(jr.get_field(this, "gameTickDisplayInfoSingleton"), "getLastWidth_0", []))
            let l_other = jr.as_i(jr.call(jr.get_field(this, "gameTickDisplayInfoSingleton"), "getLastHeight_0", []))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "adaptResolution")) { True -> jr.gt(jr.get_field(this, "resolutionHeight"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(l_physical, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(l_other, jr.JInt(0)) False -> jr.JBool(False) }) { True -> case jr.truth(jr.call(jr.JStr("adaptWidth"), "equals_1", [jr.get_field(this, "resizeMode")])) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.JStr("scaleOuter"), "equals_1", [jr.get_field(this, "resizeMode")])) { True -> jr.gt(jr.mul(jr.to_j(l_physical), jr.to_j(jr.get_field(this, "resolutionHeight"))), jr.mul(jr.to_j(l_other), jr.to_j(jr.get_field(this, "resolutionWidth")))) False -> jr.JBool(False) } } False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_i(jr.to_i(jr.div(jr.mul(jr.to_j(jr.get_field(this, "resolutionHeight")), jr.to_j(l_physical)), jr.to_j(l_other)))))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(case jr.truth(jr.gt(jr.get_field(this, "resolutionWidth"), jr.JInt(0))) { True -> jr.get_field(this, "resolutionWidth") False -> l_physical }))
        jr.JNull
    })
}

fn c1_m24__getwindowheightscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_design_height] = jargs
    let l_design_height = jr.as_i(l_design_height)
        let l_height = jr.as_i(jr.call(jr.get_field(this, "gameTickDisplayInfoSingleton"), "getLastHeight_0", []))
    jr.as_f(case jr.truth(jr.gt(l_height, jr.JInt(0))) { True -> jr.div(jr.to_f(l_height), jr.to_f(l_design_height)) False -> jr.JFloat(1.0) })
}

fn c1_m25__scenewindowheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_physical = jr.as_i(jr.call(jr.get_field(this, "gameTickDisplayInfoSingleton"), "getLastHeight_0", []))
            let l_other = jr.as_i(jr.call(jr.get_field(this, "gameTickDisplayInfoSingleton"), "getLastWidth_0", []))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "adaptResolution")) { True -> jr.gt(jr.get_field(this, "resolutionWidth"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(l_physical, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(l_other, jr.JInt(0)) False -> jr.JBool(False) }) { True -> case jr.truth(jr.call(jr.JStr("adaptHeight"), "equals_1", [jr.get_field(this, "resizeMode")])) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.JStr("scaleOuter"), "equals_1", [jr.get_field(this, "resizeMode")])) { True -> jr.gt(jr.mul(jr.to_j(l_physical), jr.to_j(jr.get_field(this, "resolutionWidth"))), jr.mul(jr.to_j(l_other), jr.to_j(jr.get_field(this, "resolutionHeight")))) False -> jr.JBool(False) } } False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_i(jr.to_i(jr.div(jr.mul(jr.to_j(jr.get_field(this, "resolutionWidth")), jr.to_j(l_physical)), jr.to_j(l_other)))))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(case jr.truth(jr.gt(jr.get_field(this, "resolutionHeight"), jr.JInt(0))) { True -> jr.get_field(this, "resolutionHeight") False -> l_physical }))
        jr.JNull
    })
}

fn c1_m26__createtint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_argb] = jargs
    let l_argb = jr.as_i(l_argb)
    jr.call(jr.call_static("BasicColorFactory", "getInstance_0", []), "createInstanceA_2", [jr.band(l_argb, jr.JInt(jr.wrap_i(0xff000000))), jr.band(l_argb, jr.JInt(jr.wrap_i(0xffffff)))])
}

fn c1_m27__randominrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_a, l_b] = jargs
    let l_a = jr.as_i(l_a)
    let l_b = jr.as_i(l_b)
    jr.as_i(jr.add(jr.call_static("Math", "min_2", [l_a, l_b]), jr.call(this, "Random_1", [jr.call_static("Math", "abs_1", [jr.sub(l_b, l_a)])])))
}

fn c1_m28__cameraborderleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.call(this, "CameraX_2", [jr.JStr(""), jr.JInt(0)]), jr.div(jr.call(this, "SceneWindowWidth_0", []), jr.JInt(2))))
}

fn c1_m29__cameraborderleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_i(jr.call(this, "CameraBorderLeft_2", [l_layer, jr.JInt(0)]))
}

fn c1_m30__camerabordertop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_i(jr.call(this, "CameraBorderTop_2", [l_layer, jr.JInt(0)]))
}

fn c1_m31__cameraborderbottom(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_i(jr.call(this, "CameraBorderBottom_2", [l_layer, jr.JInt(0)]))
}

fn c1_m32__camerazoom(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_d(case jr.truth(jr.call_static("GDSceneGlobals", "hasCurrent_0", [])) { True -> jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "cameraZoom_1", [l_layer]) False -> jr.JDouble(1.0) })
}

fn c1_m33__cameraborderleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.sub(jr.call(this, "CameraX_2", [l_layer, l_camera]), jr.div(jr.call(this, "SceneWindowWidth_0", []), jr.JInt(2))))
}

fn c1_m34__camerabordertop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.sub(jr.call(this, "CameraY_2", [l_layer, l_camera]), jr.div(jr.call(this, "SceneWindowHeight_0", []), jr.JInt(2))))
}

fn c1_m35__cameraborderright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.add(jr.call(this, "CameraBorderLeft_2", [l_layer, l_camera]), jr.call(this, "SceneWindowWidth_0", [])))
}

fn c1_m36__cameraborderbottom(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.add(jr.call(this, "CameraBorderTop_2", [l_layer, l_camera]), jr.call(this, "SceneWindowHeight_0", [])))
}

fn c1_m37__camerabordertop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.call(this, "CameraY_2", [jr.JStr(""), jr.JInt(0)]), jr.div(jr.call(this, "SceneWindowHeight_0", []), jr.JInt(2))))
}

fn c1_m38__cameraborderright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.add(jr.call(this, "CameraBorderLeft_0", []), jr.call(this, "SceneWindowWidth_0", [])))
}

fn c1_m39__cameraborderright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        let l_width = jr.as_i(jr.call(this, "SceneWindowWidth_0", []))
    jr.as_i(jr.add(jr.sub(jr.call(this, "CameraX_2", [l_layer, jr.JInt(0)]), jr.div(l_width, jr.JInt(2))), l_width))
}

fn c1_m40__cameraborderbottom(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.add(jr.call(this, "CameraBorderTop_0", []), jr.call(this, "SceneWindowHeight_0", [])))
}

fn c1_m41__cursorx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.add(jr.call(this, "MouseX_0", []), jr.call(this, "CameraBorderLeft_0", [])))
}

fn c1_m42__cursory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.add(jr.call(this, "MouseY_0", []), jr.call(this, "CameraBorderTop_0", [])))
}

fn c1_m43__cursorx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.add(jr.call(this, "MouseX_0", []), jr.call(this, "CameraBorderLeft_2", [l_layer, l_camera])))
}

fn c1_m44__cursory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.add(jr.call(this, "MouseY_0", []), jr.call(this, "CameraBorderTop_2", [l_layer, l_camera])))
}

fn c1_m45__random(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_range] = jargs
    let l_range = jr.as_i(l_range)
    jr.as_i(jr.call(jr.get_field(this, "randomFactory"), "getAbsoluteNextInt_1", [jr.add(l_range, jr.JInt(1))]))
}

fn c1_m46__distancebetweenpositions(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_other_x, l_other_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_other_x = jr.as_d(l_other_x)
    let l_other_y = jr.as_d(l_other_y)
        let l_dx = jr.as_d(jr.sub(l_other_x, l_x))
        let l_dy = jr.as_d(jr.sub(l_other_y, l_y))
    jr.as_d(jr.call_static("Math", "sqrt_1", [jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy))]))
}

fn c1_m47__lerp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start, l_end, l_fraction] = jargs
    let l_start = jr.as_i(l_start)
    let l_end = jr.as_i(l_end)
    let l_fraction = jr.as_d(l_fraction)
    jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(l_start), jr.mul(jr.sub(jr.to_d(l_end), jr.to_d(l_start)), l_fraction))])))
}

fn c1_m48__randomwithstep(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_min, l_max, l_step] = jargs
    let l_min = jr.as_d(l_min)
    let l_max = jr.as_d(l_max)
    let l_step = jr.as_d(l_step)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_max, l_min)) { True -> jr.JBool(True) False -> jr.le(l_step, jr.JDouble(0.0)) }) {
            True -> {
            jr.ret(jr.as_d(l_min))
            Nil
        }
            False -> Nil
        }
            let l_intervals = jr.as_d(jr.div(jr.sub(l_max, l_min), l_step))
            let l_choices = jr.as_d(jr.add(jr.call_static("Math", "floor_1", [jr.add(l_intervals, jr.call_static("Math", "ulp_1", [l_intervals]))]), jr.JDouble(1.0)))
            jr.ret(jr.as_d(jr.call_static("Math", "min_2", [l_max, jr.add(l_min, jr.mul(jr.call_static("Math", "floor_1", [jr.mul(jr.call_static("Math", "random_0", []), l_choices)]), l_step))])))
        jr.JNull
    })
}

fn c1_m49__randomwithstep(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_min, l_max, l_step] = jargs
    let l_min = jr.as_i(l_min)
    let l_max = jr.as_i(l_max)
    let l_step = jr.as_i(l_step)
    jr.method(fn() {
            case jr.truth(jr.le(l_max, l_min)) {
            True -> {
            jr.ret(jr.as_i(l_min))
            Nil
        }
            False -> Nil
        }
            let l_stride = jr.as_j(jr.call_static("Math", "max_2", [jr.JInt(1), l_step]))
            let l_choices = jr.as_j(jr.add(jr.div(jr.sub(jr.to_j(l_max), jr.to_j(l_min)), l_stride), jr.JLong(1)))
            case jr.truth(jr.le(l_choices, jr.to_j(jr.get_static("Integer", "MAX_VALUE")))) {
            True -> {
            jr.ret(jr.as_i(jr.to_i(jr.add(l_min, jr.mul(jr.call(this, "Random_1", [jr.sub(jr.to_i(l_choices), jr.JInt(1))]), l_stride)))))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.to_i(jr.add(jr.to_j(l_min), jr.mul(jr.to_j(jr.mul(jr.call_static("Math", "random_0", []), jr.to_d(l_choices))), l_stride)))))
        jr.JNull
    })
}

fn c1_m50__randomfloat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_range] = jargs
    let l_range = jr.as_d(l_range)
    jr.method(fn() {
            case jr.truth(jr.le(l_range, jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.as_f(jr.JFloat(0.0)))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_f(jr.call(this, "Random_1", [l_range])))
        jr.JNull
    })
}

fn c1_m51__random(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_range] = jargs
    let l_range = jr.as_d(l_range)
    jr.as_f(jr.div(jr.to_f(jr.call(jr.get_field(this, "randomFactory"), "getAbsoluteNextInt_1", [jr.to_i(jr.mul(l_range, jr.JDouble(1000.0)))])), jr.JFloat(1000.0)))
}

fn c1_m52__randomfloatinrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_min, l_max] = jargs
    let l_min = jr.as_d(l_min)
    let l_max = jr.as_d(l_max)
        let l_next = jr.as_d(jr.sub(l_max, l_min))
        let l_next_f = jr.as_f(jr.mul(jr.to_f(l_next), jr.JFloat(1000.0)))
        let l_next_i = jr.as_i(jr.call_static("Math", "round_1", [l_next_f]))
        let l_random = jr.as_i(jr.call(jr.get_field(this, "randomFactory"), "getAbsoluteNextInt_1", [l_next_i]))
        let l_random_f = jr.as_f(jr.to_f(l_random))
        let l_result = jr.as_f(jr.add(jr.to_f(l_min), jr.div(l_random_f, jr.JFloat(1000.0))))
    jr.as_f(l_result)
}

fn c1_m53__randomfloatinrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_min, l_max] = jargs
    let l_min = jr.as_f(l_min)
    let l_max = jr.as_f(l_max)
        let l_next_f = jr.as_f(jr.mul(jr.sub(l_max, l_min), jr.JFloat(1000.0)))
        let l_next_i = jr.as_i(jr.call_static("Math", "round_1", [l_next_f]))
        let l_random = jr.as_i(jr.call(jr.get_field(this, "randomFactory"), "getAbsoluteNextInt_1", [l_next_i]))
        let l_random_f = jr.as_f(jr.to_f(l_random))
        let l_result = jr.as_f(jr.add(l_min, jr.div(l_random_f, jr.JFloat(1000.0))))
    jr.as_f(l_result)
}

fn c1_m54__variable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_m55__variable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
    jr.as_f(l_value)
}

fn c1_m56__variable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_d(l_value)
}

fn c1_m57__variable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    l_value
}

fn c1_m58__variablestring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string] = jargs
    l_string
}

fn c1_m59__variablestring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
    jr.call(l_any_type, "toString_0", [])
}

fn c1_m60__variablestring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_m61__variablechildcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_array] = jargs
    jr.as_i(jr.alen(l_array))
}

fn c1_m62__variablechildcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_array] = jargs
    jr.as_i(jr.alen(l_array))
}

fn c1_m63__globalvariable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    l_value
}

fn c1_m64__globalvariable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
    jr.as_f(l_value)
}

fn c1_m65__globalvariable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_j(l_value)
    jr.as_j(l_value)
}

fn c1_m66__globalvariable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_m67__globalvariablestring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.call_static("Integer", "toString_1", [l_value])
}

fn c1_m68__globalvariablestring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_j(l_value)
    jr.call_static("Long", "toString_1", [l_value])
}

fn c1_m69__globalvariablestring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    l_value
}

fn c1_m70__globalvariablechildcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_array] = jargs
    jr.as_i(jr.alen(l_array))
}

fn c1_m71__globalvariablechildcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_array] = jargs
    jr.as_i(jr.alen(l_array))
}

fn c1_m72__globalvariablechildcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_array] = jargs
    jr.as_i(jr.alen(l_array))
}

fn c1_m73__globalvartojson(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    l_value
}

fn c1_m74__globalvartojson(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.call_static("Integer", "toString_1", [l_value])
}

fn c1_m75__globalvartojson(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_j(l_value)
    jr.call_static("Long", "toString_1", [l_value])
}

fn c1_m76__tojsontype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.as_i(jr.call(l_value, "getJSONType_0", []))
}

fn c1_m77__tojson(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.call(l_value, "toJSONAsString_0", [])
}

fn c1_m78__tojson(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    l_value
}

fn c1_m79__tojson(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.call_static("Integer", "toString_1", [l_value])
}

fn c1_m80__tojson(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_j(l_value)
    jr.call_static("Long", "toString_1", [l_value])
}

fn c1_m81__sceneinstancescount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_size] = jargs
    let l_size = jr.as_i(l_size)
    jr.as_i(l_size)
}

fn c1_m82__mousex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "point"), "getX_0", []))
}

fn c1_m83__mousey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "point"), "getY_0", []))
}

fn c1_m84__mousex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
        let l_zoom = jr.as_d(case jr.truth(jr.call_static("GDSceneGlobals", "hasCurrent_0", [])) { True -> jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "cameraZoom_1", [l_layer]) False -> jr.JDouble(1.0) })
        let l_offset = jr.as_i(jr.sub(jr.call(this, "MouseX_0", []), jr.div(jr.call(this, "SceneWindowWidth_0", []), jr.JInt(2))))
    jr.as_i(jr.add(jr.call(this, "CameraX_2", [l_layer, l_camera]), jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.to_d(l_offset), l_zoom)]))))
}

fn c1_m85__mousey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
        let l_zoom = jr.as_d(case jr.truth(jr.call_static("GDSceneGlobals", "hasCurrent_0", [])) { True -> jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "cameraZoom_1", [l_layer]) False -> jr.JDouble(1.0) })
        let l_offset = jr.as_i(jr.sub(jr.call(this, "MouseY_0", []), jr.div(jr.call(this, "SceneWindowHeight_0", []), jr.JInt(2))))
    jr.as_i(jr.add(jr.call(this, "CameraY_2", [l_layer, l_camera]), jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.to_d(l_offset), l_zoom)]))))
}

fn c1_m86__cameracenterx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "CameraX_2", [jr.JStr(""), jr.JInt(0)]))
}

fn c1_m87__cameracentery(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "CameraY_2", [jr.JStr(""), jr.JInt(0)]))
}

fn c1_m88__cameracenterx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_i(jr.call(this, "CameraX_2", [l_layer, jr.JInt(0)]))
}

fn c1_m89__cameracentery(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_i(jr.call(this, "CameraY_2", [l_layer, jr.JInt(0)]))
}

fn c1_m90__cameracenterx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.call(this, "CameraX_2", [l_layer, l_camera]))
}

fn c1_m91__cameracentery(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.call(this, "CameraY_2", [l_layer, l_camera]))
}

fn c1_m92__camerax(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "CameraX_2", [jr.JStr(""), jr.JInt(0)]))
}

fn c1_m93__camerax(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.add(case jr.truth(jr.call_static("GDSceneGlobals", "hasCurrent_0", [])) { True -> jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "cameraLeft_1", [l_layer]) False -> jr.JInt(0) }, jr.div(jr.call(this, "SceneWindowWidth_0", []), jr.JInt(2))))
}

fn c1_m94__cameray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.add(case jr.truth(jr.call_static("GDSceneGlobals", "hasCurrent_0", [])) { True -> jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "cameraTop_1", [l_layer]) False -> jr.JInt(0) }, jr.div(jr.call(this, "SceneWindowHeight_0", []), jr.JInt(2))))
}

fn c1_m95__camerawidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "CameraWidth_2", [jr.JStr(""), jr.JInt(0)]))
}

fn c1_m96__cameraheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(this, "CameraHeight_2", [jr.JStr(""), jr.JInt(0)]))
}

fn c1_m97__camerawidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.call(this, "SceneWindowWidth_0", []))
}

fn c1_m98__cameraheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_camera] = jargs
    let l_camera = jr.as_i(l_camera)
    jr.as_i(jr.call(this, "SceneWindowHeight_0", []))
}

fn c1_m99__timerelapsedtime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_time_delay_helper] = jargs
    jr.as_j(jr.div(jr.call(l_time_delay_helper, "getElapsed_1", [jr.get_field(jr.get_field(this, "globalsGameTickTimeDelayHelper"), "lastStartTime")]), jr.JInt(1000)))
}

fn c1_m100__getargumentasnumber(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_m101__trunc(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_i(jr.to_i(l_value))
}

fn c1_m102__floor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_m103__floor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_j(l_value)
    jr.as_f(jr.to_f(l_value))
}

fn c1_m104__floor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
    jr.as_f(jr.to_f(jr.call_static("Math", "floor_1", [jr.to_d(l_value)])))
}

fn c1_m105__floor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [l_value])))
}

fn c1_m106__mod(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value, l_mod] = jargs
    let l_value = jr.as_d(l_value)
    let l_mod = jr.as_d(l_mod)
    jr.as_f(jr.to_f(jr.rem(l_value, l_mod)))
}

fn c1_m107__mod(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value, l_mod] = jargs
    let l_value = jr.as_i(l_value)
    let l_mod = jr.as_i(l_mod)
    jr.as_i(jr.rem(l_value, l_mod))
}

fn c1_m108__xfromangleanddistance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_degrees, l_distance] = jargs
    let l_degrees = jr.as_d(l_degrees)
    let l_distance = jr.as_d(l_distance)
    jr.as_d(jr.mul(l_distance, jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [l_degrees])])))
}

fn c1_m109__yfromangleanddistance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_degrees, l_distance] = jargs
    let l_degrees = jr.as_d(l_degrees)
    let l_distance = jr.as_d(l_distance)
    jr.as_d(jr.mul(l_distance, jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [l_degrees])])))
}

fn c1_m110__angledifference(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_first, l_second] = jargs
    let l_first = jr.as_d(l_first)
    let l_second = jr.as_d(l_second)
    jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(l_first, l_second), jr.JDouble(360.0)]))
}

fn c1_m111__anglebetweenpositions(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x1, l_y1, l_x2, l_y2] = jargs
    let l_x1 = jr.as_d(l_x1)
    let l_y1 = jr.as_d(l_y1)
    let l_x2 = jr.as_d(l_x2)
    let l_y2 = jr.as_d(l_y2)
    jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.sub(l_y2, l_y1), jr.sub(l_x2, l_x1)])]))
}

fn c1_m112__clamp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value, l_minimum, l_maximum] = jargs
    let l_value = jr.as_i(l_value)
    let l_minimum = jr.as_i(l_minimum)
    let l_maximum = jr.as_i(l_maximum)
    jr.as_i(jr.call_static("Math", "min_2", [l_maximum, jr.call_static("Math", "max_2", [l_minimum, l_value])]))
}

fn c1_m113__round(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_m114__round(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_j(l_value)
    jr.as_j(l_value)
}

fn c1_m115__round(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_j(jr.call_static("Math", "round_1", [l_value]))
}

fn c1_m116__round(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
    jr.as_f(jr.to_f(jr.call_static("Math", "round_1", [l_value])))
}

fn c1_m117__abs(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(jr.call_static("Math", "abs_1", [l_value]))
}

fn c1_m118__abs(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_d(jr.call_static("Math", "abs_1", [l_value]))
}

fn c1_m119__abs(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
    jr.as_f(jr.call_static("Math", "abs_1", [l_value]))
}

fn c1_m120__log2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_d(jr.call_static("Math", "log_1", [jr.to_d(l_value)]))
}

fn c1_m121__sqrt(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_d(jr.call_static("Math", "sqrt_1", [l_value]))
}

fn c1_m122__sin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle] = jargs
    let l_angle = jr.as_d(l_angle)
    jr.as_d(jr.call_static("Math", "sin_1", [l_angle]))
}

fn c1_m123__cos(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angle] = jargs
    let l_angle = jr.as_d(l_angle)
    jr.as_d(jr.call_static("Math", "cos_1", [l_angle]))
}

fn c1_m124__min(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_first, l_second] = jargs
    let l_first = jr.as_d(l_first)
    let l_second = jr.as_d(l_second)
    jr.as_d(jr.call_static("Math", "min_2", [l_first, l_second]))
}

fn c1_m125__max(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_first, l_second] = jargs
    let l_first = jr.as_d(l_first)
    let l_second = jr.as_d(l_second)
    jr.as_d(jr.call_static("Math", "max_2", [l_first, l_second]))
}

fn c1_m126__min(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_min, l_max] = jargs
    let l_min = jr.as_i(l_min)
    let l_max = jr.as_i(l_max)
    jr.as_i(jr.call_static("Math", "min_2", [l_min, l_max]))
}

fn c1_m127__max(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_min, l_max] = jargs
    let l_min = jr.as_i(l_min)
    let l_max = jr.as_i(l_max)
    jr.as_i(jr.call_static("Math", "max_2", [l_min, l_max]))
}

fn c1_m128__ceil(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_i(jr.to_i(jr.call_static("Math", "ceil_1", [l_value])))
}

fn c1_m129__torad(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_angdeg] = jargs
    let l_angdeg = jr.as_d(l_angdeg)
    jr.as_d(l_angdeg)
}

fn c1_m130__time(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_field] = jargs
    jr.method(fn() {
            let l_now = jr.new("Date", [])
            {
        jr.switch(l_field, [
        #(False, [jr.JStr("timestamp")], fn() {
                jr.ret(jr.as_j(jr.call(l_now, "getTime_0", [])))
            Nil
        }),
        #(False, [jr.JStr("hour")], fn() {
                jr.ret(jr.as_j(jr.call(l_now, "getHours_0", [])))
            Nil
        }),
        #(False, [jr.JStr("min")], fn() {
                jr.ret(jr.as_j(jr.call(l_now, "getMinutes_0", [])))
            Nil
        }),
        #(False, [jr.JStr("sec")], fn() {
                jr.ret(jr.as_j(jr.call(l_now, "getSeconds_0", [])))
            Nil
        }),
        #(False, [jr.JStr("mday")], fn() {
                jr.ret(jr.as_j(jr.call(l_now, "getDate_0", [])))
            Nil
        }),
        #(False, [jr.JStr("mon")], fn() {
                jr.ret(jr.as_j(jr.call(l_now, "getMonth_0", [])))
            Nil
        }),
        #(False, [jr.JStr("year")], fn() {
                jr.ret(jr.as_j(jr.call(l_now, "getYear_0", [])))
            Nil
        }),
        #(False, [jr.JStr("wday")], fn() {
                jr.ret(jr.as_j(jr.call(l_now, "getDay_0", [])))
            Nil
        }),
        #(False, [jr.JStr("yday")], fn() {
                jr.ret(jr.as_j(jr.div(jr.sub(jr.call(l_now, "getTime_0", []), jr.call(jr.new("Date", [jr.call(l_now, "getYear_0", []), jr.JInt(0), jr.JInt(0)]), "getTime_0", [])), jr.JLong(86400000))))
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.as_j(jr.JLong(0)))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m131__timefromstart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.div(jr.call(jr.get_field(this, "globalsGameTickTimeDelayHelper"), "getTimeFromStart_0", []), jr.JInt(100)))
}

fn c1_m132__newline(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(jr.get_field(this, "commonSeps"), "NEW_LINE")
}

fn c1_m133__lasttouchid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m134__lastendedtouchid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m135__startedtouchcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "startedTouches_0", []))
}

fn c1_m136__startedtouchid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "startedId_1", [l_index]))
}

fn c1_m137__touchx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_touch_id] = jargs
    let l_touch_id = jr.as_i(l_touch_id)
    jr.as_i(jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "touchCoordinate_2", [l_touch_id, jr.JBool(True)]))
}

fn c1_m138__touchy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_touch_id] = jargs
    let l_touch_id = jr.as_i(l_touch_id)
    jr.as_i(jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "touchCoordinate_2", [l_touch_id, jr.JBool(False)]))
}

fn c1_m139__touchx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_touch_id, l_name, l_unknown] = jargs
    let l_touch_id = jr.as_i(l_touch_id)
    let l_unknown = jr.as_i(l_unknown)
    jr.as_i(jr.add(jr.call(this, "TouchX_1", [l_touch_id]), jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "cameraLeft_1", [l_name])))
}

fn c1_m140__touchy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_touch_id, l_name, l_unknown] = jargs
    let l_touch_id = jr.as_i(l_touch_id)
    let l_unknown = jr.as_i(l_unknown)
    jr.as_i(jr.add(jr.call(this, "TouchY_1", [l_touch_id]), jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "cameraTop_1", [l_name])))
}

fn c1_m141__tonumber(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string] = jargs
    jr.as_f(jr.call_static("Float", "parseFloat_1", [l_string]))
}

fn c1_m142__strlength(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string] = jargs
    jr.as_i(jr.call(l_string, "length_0", []))
}

fn c1_m143__strfind(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string, l_key] = jargs
    jr.as_i(jr.call(l_string, "indexOf_1", [l_key]))
}

fn c1_m144__strreplaceall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string, l_find, l_replace] = jargs
    jr.call(l_string, "replace_2", [l_find, l_replace])
}

fn c1_m145__substr(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string, l_start_index, l_end_index] = jargs
    let l_start_index = jr.as_i(l_start_index)
    let l_end_index = jr.as_i(l_end_index)
    jr.call(l_string, "substring_2", [l_start_index, l_end_index])
}

fn c1_m146__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    l_value
}

fn c1_m147__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.method(fn() {
            case jr.truth(jr.gt(jr.call(this, "abs_1", [l_value]), jr.JInt(499))) {
            True -> {
            jr.ret(jr.call_static("Integer", "toString_1", [l_value]))
            Nil
        }
            False -> {
            jr.ret(jr.call(jr.get_field(this, "smallIntegerSingletonFactory"), "getString_1", [l_value]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m148__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_j(l_value)
    jr.call_static("Long", "toString_1", [l_value])
}

fn c1_m149__largenumbertostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_j(l_value)
    jr.call_static("Long", "toString_1", [l_value])
}

fn c1_m150__largenumbertostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
    jr.call_static("Long", "toString_1", [jr.to_j(l_value)])
}

fn c1_m152__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
        jr.call(jr.get_field(this, "fStringMaker"), "delete_2", [jr.JInt(0), jr.call(jr.get_field(this, "fStringMaker"), "length_0", [])])
    jr.call(jr.call(jr.get_field(this, "fStringMaker"), "appendfloat_1", [l_value]), "toString_0", [])
}

fn c1_m153__tonotstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_methods_1(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("TimeDelta_0", [], False, c1_m9__timedelta), 
            jr.Method("setAdaptResolution_3", ["boolean", "int", "int"], False, c1_m12__setadaptresolution), 
            jr.Method("setResizeMode_1", ["String"], False, c1_m13__setresizemode), 
            jr.Method("mouseInsideCanvas_0", [], False, c1_m14__mouseinsidecanvas), 
            jr.Method("setResolution_2", ["int", "int"], False, c1_m17__setresolution), 
            jr.Method("resetResolution_0", [], False, c1_m18__resetresolution), 
            jr.Method("ScreenWidth_0", [], False, c1_m19__screenwidth), 
            jr.Method("setCurrentSceneName_1", ["String"], False, c1_m21__setcurrentscenename), 
            jr.Method("CurrentSceneName_0", [], False, c1_m22__currentscenename), 
            jr.Method("SceneWindowWidth_0", [], False, c1_m23__scenewindowwidth), 
            jr.Method("getWindowHeightScale_1", ["int"], False, c1_m24__getwindowheightscale), 
            jr.Method("SceneWindowHeight_0", [], False, c1_m25__scenewindowheight), 
            jr.Method("createTint_1", ["int"], False, c1_m26__createtint), 
            jr.Method("RandomInRange_2", ["int", "int"], False, c1_m27__randominrange), 
            jr.Method("CameraBorderLeft_0", [], False, c1_m28__cameraborderleft), 
            jr.Method("CameraBorderLeft_1", ["String"], False, c1_m29__cameraborderleft), 
            jr.Method("CameraBorderTop_1", ["String"], False, c1_m30__camerabordertop), 
            jr.Method("CameraBorderBottom_1", ["String"], False, c1_m31__cameraborderbottom), 
            jr.Method("CameraZoom_2", ["String", "int"], False, c1_m32__camerazoom), 
            jr.Method("CameraBorderLeft_2", ["String", "int"], False, c1_m33__cameraborderleft), 
            jr.Method("CameraBorderTop_2", ["String", "int"], False, c1_m34__camerabordertop), 
            jr.Method("CameraBorderRight_2", ["String", "int"], False, c1_m35__cameraborderright), 
            jr.Method("CameraBorderBottom_2", ["String", "int"], False, c1_m36__cameraborderbottom), 
            jr.Method("CameraBorderTop_0", [], False, c1_m37__camerabordertop), 
            jr.Method("CameraBorderRight_0", [], False, c1_m38__cameraborderright), 
            jr.Method("CameraBorderRight_1", ["String"], False, c1_m39__cameraborderright), 
            jr.Method("CameraBorderBottom_0", [], False, c1_m40__cameraborderbottom), 
            jr.Method("CursorX_0", [], False, c1_m41__cursorx), 
            jr.Method("CursorY_0", [], False, c1_m42__cursory), 
            jr.Method("CursorX_2", ["String", "int"], False, c1_m43__cursorx), 
            jr.Method("CursorY_2", ["String", "int"], False, c1_m44__cursory), 
            jr.Method("Random_1", ["int"], False, c1_m45__random), 
            jr.Method("DistanceBetweenPositions_4", ["double", "double", "double", "double"], False, c1_m46__distancebetweenpositions), 
            jr.Method("lerp_3", ["int", "int", "double"], False, c1_m47__lerp), 
            jr.Method("RandomWithStep_3", ["double", "double", "double"], False, c1_m48__randomwithstep), 
            jr.Method("RandomWithStep_3", ["int", "int", "int"], False, c1_m49__randomwithstep), 
            jr.Method("RandomFloat_1", ["double"], False, c1_m50__randomfloat), 
            jr.Method("Random_1", ["double"], False, c1_m51__random), 
            jr.Method("RandomFloatInRange_2", ["double", "double"], False, c1_m52__randomfloatinrange), 
            jr.Method("RandomFloatInRange_2", ["float", "float"], False, c1_m53__randomfloatinrange), 
            jr.Method("Variable_1", ["int"], False, c1_m54__variable), 
            jr.Method("Variable_1", ["float"], False, c1_m55__variable), 
            jr.Method("Variable_1", ["double"], False, c1_m56__variable), 
            jr.Method("Variable_1", ["String"], False, c1_m57__variable), 
            jr.Method("VariableString_1", ["String"], False, c1_m58__variablestring), 
            jr.Method("VariableString_1", ["Object"], False, c1_m59__variablestring), 
            jr.Method("VariableString_1", ["int"], False, c1_m60__variablestring), 
            jr.Method("VariableChildCount_1", ["StringArr"], False, c1_m61__variablechildcount), 
            jr.Method("VariableChildCount_1", ["intArr"], False, c1_m62__variablechildcount), 
            jr.Method("GlobalVariable_1", ["String"], False, c1_m63__globalvariable), 
            jr.Method("GlobalVariable_1", ["float"], False, c1_m64__globalvariable), 
            jr.Method("GlobalVariable_1", ["long"], False, c1_m65__globalvariable), 
            jr.Method("GlobalVariable_1", ["int"], False, c1_m66__globalvariable), 
            jr.Method("GlobalVariableString_1", ["int"], False, c1_m67__globalvariablestring), 
            jr.Method("GlobalVariableString_1", ["long"], False, c1_m68__globalvariablestring), 
            jr.Method("GlobalVariableString_1", ["String"], False, c1_m69__globalvariablestring), 
            jr.Method("GlobalVariableChildCount_1", ["StringArr"], False, c1_m70__globalvariablechildcount), 
            jr.Method("GlobalVariableChildCount_1", ["intArr"], False, c1_m71__globalvariablechildcount), 
            jr.Method("GlobalVariableChildCount_1", ["longArr"], False, c1_m72__globalvariablechildcount), 
            jr.Method("GlobalVarToJSON_1", ["String"], False, c1_m73__globalvartojson), 
            jr.Method("GlobalVarToJSON_1", ["int"], False, c1_m74__globalvartojson), 
            jr.Method("GlobalVarToJSON_1", ["long"], False, c1_m75__globalvartojson), 
            jr.Method("ToJSONType_1", ["GDStructure"], False, c1_m76__tojsontype), ..c1_methods_2(tail)]
}

fn c1_methods_2(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("ToJSON_1", ["GDStructure"], False, c1_m77__tojson), 
            jr.Method("ToJSON_1", ["String"], False, c1_m78__tojson), 
            jr.Method("ToJSON_1", ["int"], False, c1_m79__tojson), 
            jr.Method("ToJSON_1", ["long"], False, c1_m80__tojson), 
            jr.Method("SceneInstancesCount_1", ["int"], False, c1_m81__sceneinstancescount), 
            jr.Method("MouseX_0", [], False, c1_m82__mousex), 
            jr.Method("MouseY_0", [], False, c1_m83__mousey), 
            jr.Method("MouseX_2", ["String", "int"], False, c1_m84__mousex), 
            jr.Method("MouseY_2", ["String", "int"], False, c1_m85__mousey), 
            jr.Method("CameraCenterX_0", [], False, c1_m86__cameracenterx), 
            jr.Method("CameraCenterY_0", [], False, c1_m87__cameracentery), 
            jr.Method("CameraCenterX_1", ["String"], False, c1_m88__cameracenterx), 
            jr.Method("CameraCenterY_1", ["String"], False, c1_m89__cameracentery), 
            jr.Method("CameraCenterX_2", ["String", "int"], False, c1_m90__cameracenterx), 
            jr.Method("CameraCenterY_2", ["String", "int"], False, c1_m91__cameracentery), 
            jr.Method("CameraX_0", [], False, c1_m92__camerax), 
            jr.Method("CameraX_2", ["String", "int"], False, c1_m93__camerax), 
            jr.Method("CameraY_2", ["String", "int"], False, c1_m94__cameray), 
            jr.Method("CameraWidth_0", [], False, c1_m95__camerawidth), 
            jr.Method("CameraHeight_0", [], False, c1_m96__cameraheight), 
            jr.Method("CameraWidth_2", ["String", "int"], False, c1_m97__camerawidth), 
            jr.Method("CameraHeight_2", ["String", "int"], False, c1_m98__cameraheight), 
            jr.Method("TimerElapsedTime_1", ["TimeDelayHelper"], False, c1_m99__timerelapsedtime), 
            jr.Method("GetArgumentAsNumber_1", ["int"], False, c1_m100__getargumentasnumber), 
            jr.Method("trunc_1", ["double"], False, c1_m101__trunc), 
            jr.Method("floor_1", ["int"], False, c1_m102__floor), 
            jr.Method("floor_1", ["long"], False, c1_m103__floor), 
            jr.Method("floor_1", ["float"], False, c1_m104__floor), 
            jr.Method("floor_1", ["double"], False, c1_m105__floor), 
            jr.Method("mod_2", ["double", "double"], False, c1_m106__mod), 
            jr.Method("mod_2", ["int", "int"], False, c1_m107__mod), 
            jr.Method("XFromAngleAndDistance_2", ["double", "double"], False, c1_m108__xfromangleanddistance), 
            jr.Method("YFromAngleAndDistance_2", ["double", "double"], False, c1_m109__yfromangleanddistance), 
            jr.Method("AngleDifference_2", ["double", "double"], False, c1_m110__angledifference), 
            jr.Method("AngleBetweenPositions_4", ["double", "double", "double", "double"], False, c1_m111__anglebetweenpositions), 
            jr.Method("clamp_3", ["int", "int", "int"], False, c1_m112__clamp), 
            jr.Method("round_1", ["int"], False, c1_m113__round), 
            jr.Method("round_1", ["long"], False, c1_m114__round), 
            jr.Method("round_1", ["double"], False, c1_m115__round), 
            jr.Method("round_1", ["float"], False, c1_m116__round), 
            jr.Method("abs_1", ["int"], False, c1_m117__abs), 
            jr.Method("abs_1", ["double"], False, c1_m118__abs), 
            jr.Method("abs_1", ["float"], False, c1_m119__abs), 
            jr.Method("log2_1", ["int"], False, c1_m120__log2), 
            jr.Method("sqrt_1", ["double"], False, c1_m121__sqrt), 
            jr.Method("sin_1", ["double"], False, c1_m122__sin), 
            jr.Method("cos_1", ["double"], False, c1_m123__cos), 
            jr.Method("min_2", ["double", "double"], False, c1_m124__min), 
            jr.Method("max_2", ["double", "double"], False, c1_m125__max), 
            jr.Method("min_2", ["int", "int"], False, c1_m126__min), 
            jr.Method("max_2", ["int", "int"], False, c1_m127__max), 
            jr.Method("ceil_1", ["double"], False, c1_m128__ceil), 
            jr.Method("ToRad_1", ["double"], False, c1_m129__torad), 
            jr.Method("Time_1", ["String"], False, c1_m130__time), 
            jr.Method("TimeFromStart_0", [], False, c1_m131__timefromstart), 
            jr.Method("NewLine_0", [], False, c1_m132__newline), 
            jr.Method("LastTouchId_0", [], False, c1_m133__lasttouchid), 
            jr.Method("LastEndedTouchId_0", [], False, c1_m134__lastendedtouchid), 
            jr.Method("StartedTouchCount_0", [], False, c1_m135__startedtouchcount), 
            jr.Method("StartedTouchId_1", ["int"], False, c1_m136__startedtouchid), 
            jr.Method("TouchX_1", ["int"], False, c1_m137__touchx), 
            jr.Method("TouchY_1", ["int"], False, c1_m138__touchy), 
            jr.Method("TouchX_3", ["int", "String", "int"], False, c1_m139__touchx), 
            jr.Method("TouchY_3", ["int", "String", "int"], False, c1_m140__touchy), ..c1_methods_3(tail)]
}

fn c1_methods_3(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("ToNumber_1", ["String"], False, c1_m141__tonumber), 
            jr.Method("StrLength_1", ["String"], False, c1_m142__strlength), 
            jr.Method("StrFind_2", ["String", "String"], False, c1_m143__strfind), 
            jr.Method("StrReplaceAll_3", ["String", "String", "String"], False, c1_m144__strreplaceall), 
            jr.Method("SubStr_3", ["String", "int", "int"], False, c1_m145__substr), 
            jr.Method("ToString_1", ["String"], False, c1_m146__tostring), 
            jr.Method("ToString_1", ["int"], False, c1_m147__tostring), 
            jr.Method("ToString_1", ["long"], False, c1_m148__tostring), 
            jr.Method("LargeNumberToString_1", ["long"], False, c1_m149__largenumbertostring), 
            jr.Method("LargeNumberToString_1", ["float"], False, c1_m150__largenumbertostring), 
            jr.Method("ToString_1", ["float"], False, c1_m152__tostring), 
            jr.Method("ToNotString_1", ["int"], False, c1_m153__tonotstring), ..tail]
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDUtil",
        "org.allbinary.game.layout.GDUtil",
        "Object",
        [],
        False,
        [#("commonSeps", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("randomFactory", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("globalsGameTickTimeDelayHelper", jr.JNull), #("adaptResolution", jr.JBool(False)), #("resizeMode", jr.JNull), #("resolutionWidth", jr.JInt(0)), #("resolutionHeight", jr.JInt(0)), #("currentSceneName", jr.JNull), #("fStringMaker", jr.JNull)],
        [#("instance", jr.JNull)],
        c1_methods_1([
            jr.Method("jinit_0", [], False, c1_jinit)]),
        c1_jfields,
        c1_jclinit,
    )
}

