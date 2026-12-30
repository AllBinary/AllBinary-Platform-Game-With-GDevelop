// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDCameraProjection

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDCameraProjection", "instance", jr.new("GDCameraProjection", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDCameraProjection", "instance")
}

fn c1_m3__install(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_projection] = jargs
        jr.set_static("GDCameraProjection", "instance", l_projection)
    jr.JNull
}

fn c1_m4__preparesprite(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation] = jargs
    jr.JNull
}

fn c1_m5__beginopacity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_fraction] = jargs
    let l_fraction = jr.as_f(l_fraction)
    jr.as_f(jr.JFloat(1.0))
}

fn c1_m6__endopacity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_previous] = jargs
    let l_previous = jr.as_f(l_previous)
    jr.JNull
}

fn c1_m7__textbackdrop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_resource] = jargs
    jr.JNull
}

fn c1_m8__labelbuttons(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buttons] = jargs
    jr.JNull
}

fn c1_m9__beginlighting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    l_graphics
}

fn c1_m10__finishlighting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_screen, l_scene] = jargs
    jr.JNull
}

fn c1_m11__publishframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene] = jargs
    jr.JNull
}

fn c1_m12__readframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_pixels, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.JBool(False)
}

fn c1_m13__clipviewport(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_width, l_height] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.call(l_graphics, "clipRect_4", [l_x, l_y, l_width, l_height])
    jr.as_i(jr.JInt(0))
}

fn c1_m14__restoreviewport(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_saved, l_x, l_y, l_width, l_height] = jargs
    let l_saved = jr.as_i(l_saved)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.call(l_graphics, "setClip_4", [l_x, l_y, l_width, l_height])
    jr.JNull
}

fn c1_m15__viewport(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_scale_x, l_scale_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
    jr.JBool(False)
}

fn c1_m16__supportssliderrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m17__rotateslider(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_zoom, l_angle, l_center_x, l_center_y] = jargs
    let l_zoom = jr.as_d(l_zoom)
    let l_angle = jr.as_i(l_angle)
    let l_center_x = jr.as_i(l_center_x)
    let l_center_y = jr.as_i(l_center_y)
    jr.JNull
}

fn c1_m18__supportswidthscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m19__scalewidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_width_scale, l_origin_x] = jargs
    let l_width_scale = jr.as_f(l_width_scale)
    let l_origin_x = jr.as_i(l_origin_x)
    l_graphics
}

fn c1_m20__reflect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_zoom, l_y, l_height] = jargs
    let l_zoom = jr.as_d(l_zoom)
    let l_y = jr.as_i(l_y)
    let l_height = jr.as_i(l_height)
        jr.call(this, "transform_2", [l_graphics, l_zoom])
    jr.JNull
}

fn c1_m21__transform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_zoom] = jargs
    let l_zoom = jr.as_d(l_zoom)
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDCameraProjection",
        "org.allbinary.game.layer.GDCameraProjection",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("install_1", ["GDCameraProjection"], True, c1_m3__install), 
            jr.Method("prepareSprite_1", ["IndexedAnimation"], False, c1_m4__preparesprite), 
            jr.Method("beginOpacity_2", ["Graphics", "float"], False, c1_m5__beginopacity), 
            jr.Method("endOpacity_2", ["Graphics", "float"], False, c1_m6__endopacity), 
            jr.Method("textBackdrop_2", ["GDGameLayer", "String"], False, c1_m7__textbackdrop), 
            jr.Method("labelButtons_1", ["BasicArrayList"], False, c1_m8__labelbuttons), 
            jr.Method("beginLighting_1", ["Graphics"], False, c1_m9__beginlighting), 
            jr.Method("finishLighting_2", ["Graphics", "Graphics"], False, c1_m10__finishlighting), 
            jr.Method("publishFrame_1", ["Graphics"], False, c1_m11__publishframe), 
            jr.Method("readFrame_4", ["Graphics", "intArr", "int", "int"], False, c1_m12__readframe), 
            jr.Method("clipViewport_5", ["Graphics", "int", "int", "int", "int"], False, c1_m13__clipviewport), 
            jr.Method("restoreViewport_6", ["Graphics", "int", "int", "int", "int", "int"], False, c1_m14__restoreviewport), 
            jr.Method("viewport_5", ["Graphics", "int", "int", "float", "float"], False, c1_m15__viewport), 
            jr.Method("supportsSliderRotation_0", [], False, c1_m16__supportssliderrotation), 
            jr.Method("rotateSlider_5", ["Graphics", "double", "int", "int", "int"], False, c1_m17__rotateslider), 
            jr.Method("supportsWidthScale_0", [], False, c1_m18__supportswidthscale), 
            jr.Method("scaleWidth_3", ["Graphics", "float", "int"], False, c1_m19__scalewidth), 
            jr.Method("reflect_4", ["Graphics", "double", "int", "int"], False, c1_m20__reflect), 
            jr.Method("transform_2", ["Graphics", "double"], False, c1_m21__transform), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

