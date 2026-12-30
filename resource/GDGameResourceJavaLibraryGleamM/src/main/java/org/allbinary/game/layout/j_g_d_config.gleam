// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDConfig

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDConfig", "instance", jr.new("GDConfig", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDConfig", "instance")
}

fn c1_m3__getscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call_static("AndroidUtil", "isAndroid_0", [])) {
            True -> {
            jr.ret(jr.as_f(jr.JFloat(0.75)))
            Nil
        }
            False -> {
            jr.ret(jr.as_f(jr.JFloat(1.0)))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m4__getscale2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call_static("AndroidUtil", "isAndroid_0", [])) {
            True -> {
            jr.ret(jr.as_f(jr.JFloat(0.75)))
            Nil
        }
            False -> {
            jr.ret(jr.as_f(jr.JFloat(2.0)))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m5__getinversescale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call_static("AndroidUtil", "isAndroid_0", [])) {
            True -> {
            jr.ret(jr.as_f(jr.JFloat(1.0)))
            Nil
        }
            False -> {
            jr.ret(jr.as_f(jr.JFloat(0.75)))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m6__getscalehack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.get_static("SWTUtil", "isSWT")) { True -> jr.JBool(True) False -> jr.call_static("AndroidUtil", "isAndroid_0", []) }) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(2)))
            Nil
        }
            False -> {
            jr.ret(jr.as_i(jr.JInt(3)))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m7__getfontscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_font_size] = jargs
    let l_font_size = jr.as_f(l_font_size)
    jr.method(fn() {
            case jr.truth(jr.call_static("AndroidUtil", "isAndroid_0", [])) {
            True -> {
            jr.ret(jr.as_f(l_font_size))
            Nil
        }
            False -> {
            jr.ret(jr.as_f(jr.div(l_font_size, jr.JFloat(2.0))))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m8__getgamescale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_android_scale, l_html_scale, l_j2se_scale] = jargs
    let l_android_scale = jr.as_f(l_android_scale)
    let l_html_scale = jr.as_f(l_html_scale)
    let l_j2se_scale = jr.as_f(l_j2se_scale)
    jr.method(fn() {
            case jr.truth(jr.call_static("AndroidUtil", "isAndroid_0", [])) {
            True -> {
            jr.ret(jr.as_f(l_android_scale))
            Nil
        }
            False -> {
            case jr.truth(jr.call_static("J2MEUtil", "isHTML_0", [])) {
                True -> {
                jr.ret(jr.as_f(l_html_scale))
                Nil
            }
                False -> {
                jr.ret(jr.as_f(l_j2se_scale))
                Nil
            }
            }
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m10__setfingercontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_finger_controls] = jargs
        jr.set_field(this, "fingerControls", l_finger_controls)
    jr.JNull
}

fn c1_m11__isfingercontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "fingerControls")
}

fn c1_m13__setexacttext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_exact_text] = jargs
        jr.set_field(this, "exactText", l_exact_text)
    jr.JNull
}

fn c1_m14__gettextscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layout_scale] = jargs
    let l_layout_scale = jr.as_f(l_layout_scale)
    jr.as_f(case jr.truth(jr.get_field(this, "exactText")) { True -> jr.JFloat(1.0) False -> jr.call(this, "getScaleThreed_1", [l_layout_scale]) })
}

fn c1_m15__getscalethreed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layout_scale] = jargs
    let l_layout_scale = jr.as_f(l_layout_scale)
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
            let l_is_threed = jr.cell(jr.JBool(False))
            case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")])) { True -> jr.JBool(True) False -> jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) }) {
            True -> {
            jr.set(l_is_threed, jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call_static("AndroidUtil", "isAndroid_0", [])) { True -> jr.get(l_is_threed) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_f(l_layout_scale))
            Nil
        }
            False -> {
            jr.ret(jr.as_f(jr.JFloat(1.0)))
            Nil
        }
        }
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
        "GDConfig",
        "org.allbinary.game.layout.GDConfig",
        "Object",
        [],
        False,
        [#("fingerControls", jr.JBool(False)), #("exactText", jr.JBool(False))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getScale_0", [], False, c1_m3__getscale), 
            jr.Method("getScale2_0", [], False, c1_m4__getscale2), 
            jr.Method("getInverseScale_0", [], False, c1_m5__getinversescale), 
            jr.Method("getScaleHack_0", [], False, c1_m6__getscalehack), 
            jr.Method("getFontScale_1", ["float"], False, c1_m7__getfontscale), 
            jr.Method("getGameScale_3", ["float", "float", "float"], False, c1_m8__getgamescale), 
            jr.Method("setFingerControls_1", ["boolean"], False, c1_m10__setfingercontrols), 
            jr.Method("isFingerControls_0", [], False, c1_m11__isfingercontrols), 
            jr.Method("setExactText_1", ["boolean"], False, c1_m13__setexacttext), 
            jr.Method("getTextScale_1", ["float"], False, c1_m14__gettextscale), 
            jr.Method("getScaleThreed_1", ["float"], False, c1_m15__getscalethreed), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

