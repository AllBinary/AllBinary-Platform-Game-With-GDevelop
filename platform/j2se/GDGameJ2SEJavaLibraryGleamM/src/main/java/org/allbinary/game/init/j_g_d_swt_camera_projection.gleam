// Generated Code Do Not Modify
// package org.allbinary.game.init
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDSwtCameraProjection

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__readframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_pixels, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            case jr.truth(jr.not(jr.instance_of(l_graphics, "SwtDisplayGraphics"))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_display = l_graphics
            case jr.truth(jr.not(jr.instance_of(jr.call(l_display, "getImage_0", []), "SwtMutableImage"))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_image = jr.call(l_display, "getImage_0", [])
            case jr.truth(case jr.truth(jr.lt(jr.call(l_image, "getWidth_0", []), l_width)) { True -> jr.JBool(True) False -> jr.lt(jr.call(l_image, "getHeight_0", []), l_height) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_data = jr.call(jr.call(l_image, "getImage_0", []), "getImageData_0", [])
            case jr.truth(jr.not(jr.get_field(jr.get_field(l_data, "palette"), "isDirect"))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            {
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_y), l_height) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            jr.call(l_data, "getPixels_5", [jr.JInt(0), jr.get(l_y), l_width, l_pixels, jr.mul(jr.get(l_y), l_width)])
            Nil
        })
            Nil
        }
            let l_red = jr.as_i(jr.get_field(jr.get_field(l_data, "palette"), "redMask"))
            let l_green = jr.as_i(jr.get_field(jr.get_field(l_data, "palette"), "greenMask"))
            let l_blue = jr.as_i(jr.get_field(jr.get_field(l_data, "palette"), "blueMask"))
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_red, jr.JInt(jr.wrap_i(0xff0000)))) { True -> jr.JBool(True) False -> jr.ne(l_green, jr.JInt(jr.wrap_i(0xff00))) }) { True -> jr.JBool(True) False -> jr.ne(l_blue, jr.JInt(jr.wrap_i(0xff))) }) {
            True -> {
            let l_r = jr.as_i(jr.call_static("Integer", "numberOfTrailingZeros_1", [l_red]))
            let l_g = jr.as_i(jr.call_static("Integer", "numberOfTrailingZeros_1", [l_green]))
            let l_b = jr.as_i(jr.call_static("Integer", "numberOfTrailingZeros_1", [l_blue]))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.mul(l_width, l_height)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_pixel = jr.as_i(jr.aget(l_pixels, jr.get(l_i)))
                jr.aset(l_pixels, jr.get(l_i), jr.as_i(jr.bor(jr.bor(jr.shl(jr.ushr(jr.band(l_pixel, l_red), l_r), jr.JInt(16)), jr.shl(jr.ushr(jr.band(l_pixel, l_green), l_g), jr.JInt(8))), jr.ushr(jr.band(l_pixel, l_blue), l_b))))
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m2__viewport(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_scale_x, l_scale_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.instance_of(l_graphics, "SwtDisplayGraphics"))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_transform = jr.new("Transform", [jr.call_static("EclipseDisplay", "getDefault_0", [])])
            jr.try_catch(fn() {
            jr.call(l_transform, "setElements_6", [l_scale_x, jr.JInt(0), jr.JInt(0), l_scale_y, l_x, l_y])
            jr.call(jr.get_field(l_graphics, "g"), "setTransform_1", [l_transform])
            Nil
        }, [], fn() {
            jr.call(l_transform, "dispose_0", [])
            Nil
        })
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m3__supportssliderrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_m4__rotateslider(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_zoom, l_angle, l_center_x, l_center_y] = jargs
    let l_zoom = jr.as_d(l_zoom)
    let l_angle = jr.as_i(l_angle)
    let l_center_x = jr.as_i(l_center_x)
    let l_center_y = jr.as_i(l_center_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.instance_of(l_graphics, "SwtDisplayGraphics"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_matrix = jr.new("Transform", [jr.call_static("EclipseDisplay", "getDefault_0", [])])
            jr.try_catch(fn() {
            let l_swt = l_graphics
            let l_util = jr.call_static("GDUtil", "getInstance_0", [])
            let l_scale = jr.as_f(jr.to_f(l_zoom))
            jr.call(l_matrix, "setElements_6", [l_scale, jr.JInt(0), jr.JInt(0), l_scale, jr.div(jr.mul(jr.to_f(jr.call(l_util, "SceneWindowWidth_0", [])), jr.sub(jr.JFloat(1.0), l_scale)), jr.JFloat(2.0)), jr.div(jr.mul(jr.to_f(jr.call(l_util, "SceneWindowHeight_0", [])), jr.sub(jr.JFloat(1.0), l_scale)), jr.JFloat(2.0))])
            jr.call(l_matrix, "translate_2", [l_center_x, l_center_y])
            jr.call(l_matrix, "rotate_1", [l_angle])
            jr.call(l_matrix, "translate_2", [jr.neg(l_center_x), jr.neg(l_center_y)])
            jr.call(jr.get_field(l_swt, "g"), "setTransform_1", [l_matrix])
            Nil
        }, [], fn() {
            jr.call(l_matrix, "dispose_0", [])
            Nil
        })
        jr.JNull
    })
}

fn c1_m5__supportswidthscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_m7__scalewidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_width_scale, l_origin_x] = jargs
    let l_width_scale = jr.as_f(l_width_scale)
    let l_origin_x = jr.as_i(l_origin_x)
    jr.method(fn() {
            case jr.truth(jr.not(jr.instance_of(l_graphics, "SwtDisplayGraphics"))) {
            True -> {
            jr.ret(l_graphics)
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.new("GDSwtCameraProjection$WidthGraphics", [l_graphics, l_width_scale, l_origin_x]))
        jr.JNull
    })
}

fn c1_m8__reflect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_zoom, l_y, l_height] = jargs
    let l_zoom = jr.as_d(l_zoom)
    let l_y = jr.as_i(l_y)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            case jr.truth(jr.not(jr.instance_of(l_graphics, "SwtDisplayGraphics"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_matrix = jr.new("Transform", [jr.call_static("EclipseDisplay", "getDefault_0", [])])
            jr.try_catch(fn() {
            let l_util = jr.call_static("GDUtil", "getInstance_0", [])
            let l_scale = jr.as_f(jr.to_f(l_zoom))
            jr.call(l_matrix, "setElements_6", [l_scale, jr.JInt(0), jr.JInt(0), jr.neg(l_scale), jr.div(jr.mul(jr.to_f(jr.call(l_util, "SceneWindowWidth_0", [])), jr.sub(jr.JFloat(1.0), l_scale)), jr.JFloat(2.0)), jr.add(jr.div(jr.mul(jr.to_f(jr.call(l_util, "SceneWindowHeight_0", [])), jr.sub(jr.JFloat(1.0), l_scale)), jr.JFloat(2.0)), jr.mul(jr.to_f(jr.add(jr.mul(jr.JInt(2), l_y), l_height)), l_scale))])
            jr.call(jr.get_field(l_graphics, "g"), "setTransform_1", [l_matrix])
            Nil
        }, [], fn() {
            jr.call(l_matrix, "dispose_0", [])
            Nil
        })
        jr.JNull
    })
}

fn c1_m9__transform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_zoom] = jargs
    let l_zoom = jr.as_d(l_zoom)
    jr.method(fn() {
            case jr.truth(jr.not(jr.instance_of(l_graphics, "SwtDisplayGraphics"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_matrix = jr.new("Transform", [jr.call_static("EclipseDisplay", "getDefault_0", [])])
            jr.try_catch(fn() {
            let l_util = jr.call_static("GDUtil", "getInstance_0", [])
            let l_scale = jr.as_f(jr.to_f(l_zoom))
            jr.call(l_matrix, "setElements_6", [l_scale, jr.JInt(0), jr.JInt(0), l_scale, jr.div(jr.mul(jr.to_f(jr.call(l_util, "SceneWindowWidth_0", [])), jr.sub(jr.JFloat(1.0), l_scale)), jr.JFloat(2.0)), jr.div(jr.mul(jr.to_f(jr.call(l_util, "SceneWindowHeight_0", [])), jr.sub(jr.JFloat(1.0), l_scale)), jr.JFloat(2.0))])
            jr.call(jr.get_field(l_graphics, "g"), "setTransform_1", [l_matrix])
            Nil
        }, [], fn() {
            jr.call(l_matrix, "dispose_0", [])
            Nil
        })
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDCameraProjection", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSwtCameraProjection",
        "org.allbinary.game.init.GDSwtCameraProjection",
        "GDCameraProjection",
        [],
        False,
        [],
        [],
        [
            jr.Method("readFrame_4", ["Graphics", "intArr", "int", "int"], False, c1_m1__readframe), 
            jr.Method("viewport_5", ["Graphics", "int", "int", "float", "float"], False, c1_m2__viewport), 
            jr.Method("supportsSliderRotation_0", [], False, c1_m3__supportssliderrotation), 
            jr.Method("rotateSlider_5", ["Graphics", "double", "int", "int", "int"], False, c1_m4__rotateslider), 
            jr.Method("supportsWidthScale_0", [], False, c1_m5__supportswidthscale), 
            jr.Method("scaleWidth_3", ["Graphics", "float", "int"], False, c1_m7__scalewidth), 
            jr.Method("reflect_4", ["Graphics", "double", "int", "int"], False, c1_m8__reflect), 
            jr.Method("transform_2", ["Graphics", "double"], False, c1_m9__transform), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDSwtCameraProjection$WidthGraphics

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m4__drawimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_x, l_y, l_anchor] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_anchor = jr.as_i(l_anchor)
    jr.method(fn() {
                let l_source_width = jr.as_i(jr.call(l_image, "getWidth_0", []))
                let l_height = jr.as_i(jr.call(l_image, "getHeight_0", []))
                let l_width = jr.as_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_f(l_source_width), jr.get_field(this, "scale"))]))
                case jr.truth(jr.le(l_width, jr.JInt(0))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_left = jr.as_i(jr.add(jr.get_field(this, "origin"), jr.call_static("Math", "round_1", [jr.mul(jr.to_f(jr.sub(l_x, jr.get_field(this, "origin"))), jr.get_field(this, "scale"))])))
                let l_dx = jr.as_i(case jr.truth(jr.ne(jr.band(l_anchor, jr.get_static("Graphics", "RIGHT")), jr.JInt(0))) { True -> l_width False -> case jr.truth(jr.ne(jr.band(l_anchor, jr.get_static("Graphics", "HCENTER")), jr.JInt(0))) { True -> jr.div(l_width, jr.JInt(2)) False -> jr.JInt(0) } })
                let l_dy = jr.as_i(case jr.truth(jr.ne(jr.band(l_anchor, jr.get_static("Graphics", "BOTTOM")), jr.JInt(0))) { True -> l_height False -> case jr.truth(jr.ne(jr.band(l_anchor, jr.get_static("Graphics", "VCENTER")), jr.JInt(0))) { True -> jr.div(l_height, jr.JInt(2)) False -> jr.JInt(0) } })
                jr.call(jr.get_inherited(this, "GDSwtCameraProjection$WidthGraphics", "g"), "drawImage_9", [jr.call(l_image, "getImage_0", []), jr.JInt(0), jr.JInt(0), l_source_width, l_height, jr.sub(l_left, l_dx), jr.sub(l_y, l_dy), l_width, l_height])
        jr.JNull
    })
}

fn c2_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_scale, l_origin] = jargs
    let l_scale = jr.as_f(l_scale)
    let l_origin = jr.as_i(l_origin)
            jr.super_init("SwtDisplayGraphics", this, [jr.get_field(l_graphics, "g"), jr.call(l_graphics, "getImage_0", [])])
            c2_jfields(this)
            jr.set_field(this, "scale", jr.as_f(l_scale))
            jr.set_field(this, "origin", jr.as_i(l_origin))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDSwtCameraProjection$WidthGraphics",
        "org.allbinary.game.init.GDSwtCameraProjection$WidthGraphics",
        "SwtDisplayGraphics",
        [],
        False,
        [#("scale", jr.JFloat(0.0)), #("origin", jr.JInt(0))],
        [],
        [
            jr.Method("drawImage_4", ["MidpImage", "int", "int", "int"], False, c2_m4__drawimage), 
            jr.Method("jinit_3", ["SwtDisplayGraphics", "float", "int"], False, c2_jinit3)],
        c2_jfields,
        c2_jclinit,
    )
}

