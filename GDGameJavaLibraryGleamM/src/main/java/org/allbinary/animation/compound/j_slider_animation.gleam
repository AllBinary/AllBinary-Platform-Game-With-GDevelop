// Generated Code Do Not Modify
// package org.allbinary.animation.compound
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SliderAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__dxhack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call_static("J2MEUtil", "isHTML_0", [])) {
            True -> {
            jr.ret(jr.as_i(jr.div(jr.mul(jr.get_field(this, "height"), jr.JInt(2)), jr.JInt(3))))
            Nil
        }
            False -> {
            jr.ret(jr.as_i(jr.get_field(this, "height")))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m9__setframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame_index] = jargs
    let l_frame_index = jr.as_i(l_frame_index)
        {
            let l_index = jr.cell(jr.as_i(jr.alen(jr.get_field(this, "animationInterfaceArray"))))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.get(l_index)), "setFrame_1", [l_frame_index])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m10__getframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.JInt(0)), "getFrame_0", []))
}

fn c1_m11__getsize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.JInt(0)), "getSize_0", []))
}

fn c1_m12__previousframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            let l_index = jr.cell(jr.as_i(jr.alen(jr.get_field(this, "animationInterfaceArray"))))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.get(l_index)), "previousFrame_0", [])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m13__setsequence(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sequence] = jargs
    jr.JNull
}

fn c1_m14__getsequence(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_static("PrimitiveIntUtil", "getArrayInstance_0", [])
}

fn c1_m15__nextframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            let l_index = jr.cell(jr.as_i(jr.alen(jr.get_field(this, "animationInterfaceArray"))))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.get(l_index)), "nextFrame_0", [])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m16__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "animationInterfaceArray")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.get(l_index)), "paintXY_3", [l_graphics, l_x, l_y])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m17__paintthreedxyz(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "animationInterfaceArray")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.get(l_index)), "paintThreedXYZ_4", [l_graphics, l_x, l_y, l_z])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m18__getanimationinterfacearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "animationInterfaceArray")
}

fn c1_m19__setanimationinterfacearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_interface_array] = jargs
        jr.set_field(this, "animationInterfaceArray", l_animation_interface_array)
    jr.JNull
}

fn c1_m20__setvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        case jr.truth(case jr.truth(jr.ge(l_value, jr.JInt(0))) { True -> jr.lt(l_value, jr.JInt(101)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "value", jr.as_i(l_value))
            let l_new_dx = jr.as_i(jr.add(jr.get_field(this, "dx"), jr.div(jr.mul(l_value, jr.get_field(this, "width")), jr.JInt(100))))
            jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.JInt(3)), "setDx_1", [l_new_dx])
            let l_custom_text_animation = jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.JInt(4))
            jr.call(l_custom_text_animation, "setText_1", [jr.call_static("Integer", "toString_1", [jr.get_field(this, "value")])])
            jr.call(l_custom_text_animation, "setDx_1", [jr.sub(jr.add(l_new_dx, jr.div(jr.call(this, "getThumbWidth_0", []), jr.JInt(2))), jr.div(jr.call(l_custom_text_animation, "getWidth_0", []), jr.JInt(2)))])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m21__setvalue2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_thumb_x] = jargs
    let l_thumb_x = jr.as_i(l_thumb_x)
        let l_used_thumb_x = jr.cell(jr.as_i(l_thumb_x))
        let l_max_x = jr.as_i(jr.get_field(this, "width"))
        case jr.truth(case jr.truth(jr.ge(l_thumb_x, jr.get_field(this, "dx"))) { True -> jr.lt(l_thumb_x, jr.add(jr.get_field(this, "dx"), jr.get_field(this, "width"))) False -> jr.JBool(False) }) {
            True -> {
            Nil
        }
            False -> case jr.truth(jr.lt(l_thumb_x, jr.JInt(0))) {
            True -> {
            jr.set(l_used_thumb_x, jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> case jr.truth(jr.gt(l_thumb_x, l_max_x)) {
            True -> {
            jr.set(l_used_thumb_x, jr.as_i(l_max_x))
            Nil
        }
            False -> Nil
        }
        }
        }
        let l_value = jr.cell(jr.as_i(jr.div(jr.mul(jr.JInt(100), jr.get(l_used_thumb_x)), jr.get_field(this, "width"))))
        case jr.truth(jr.gt(jr.get(l_value), jr.JInt(100))) {
            True -> {
            jr.set(l_value, jr.as_i(jr.JInt(100)))
            Nil
        }
            False -> Nil
        }
        jr.call(this, "setValue_1", [jr.get(l_value)])
    jr.JNull
}

fn c1_m22__getthumbdx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.JInt(3)), "getDx_0", []))
}

fn c1_m23__getthumbwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.JInt(3)), "getWidth_0", []))
}

fn c1_m24__getvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "value"))
}

fn c1_m25__setfocus(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_has_focus] = jargs
        jr.set_field(this, "hasFocus", l_has_focus)
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_interface_array, l_width, l_height, l_animation_behavior] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.super_init("IndexedAnimation", this, [l_animation_behavior])
        c1_jfields(this)
        jr.set_field(this, "animationInterfaceArray", l_animation_interface_array)
        jr.set_field(this, "dx", jr.as_i(jr.call(jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.JInt(3)), "getDx_0", [])))
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        let l_animation = jr.aget(jr.get_field(this, "animationInterfaceArray"), jr.JInt(4))
        case jr.truth(jr.get_static("SWTUtil", "isSWT")) {
            True -> {
            let l_h = jr.as_i(jr.call(this, "dxhack_0", []))
            jr.call(l_animation, "setDy_1", [jr.mul(jr.div(jr.neg(l_h), jr.JInt(3)), jr.JInt(2))])
            Nil
        }
            False -> {
            let l_h = jr.as_i(jr.call(this, "dxhack_0", []))
            jr.call(l_animation, "setDy_1", [jr.add(jr.neg(l_h), jr.div(l_h, jr.JInt(10)))])
            Nil
        }
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SliderAnimation",
        "org.allbinary.animation.compound.SliderAnimation",
        "IndexedAnimation",
        [],
        False,
        [#("animationInterfaceArray", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("dx", jr.JInt(0)), #("value", jr.JInt(0)), #("hasFocus", jr.JBool(False))],
        [],
        [
            jr.Method("dxhack_0", [], False, c1_m8__dxhack), 
            jr.Method("setFrame_1", ["int"], False, c1_m9__setframe), 
            jr.Method("getFrame_0", [], False, c1_m10__getframe), 
            jr.Method("getSize_0", [], False, c1_m11__getsize), 
            jr.Method("previousFrame_0", [], False, c1_m12__previousframe), 
            jr.Method("setSequence_1", ["intArr"], False, c1_m13__setsequence), 
            jr.Method("getSequence_0", [], False, c1_m14__getsequence), 
            jr.Method("nextFrame_0", [], False, c1_m15__nextframe), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m16__paintxy), 
            jr.Method("paintThreedXYZ_4", ["Graphics", "int", "int", "int"], False, c1_m17__paintthreedxyz), 
            jr.Method("getAnimationInterfaceArray_0", [], False, c1_m18__getanimationinterfacearray), 
            jr.Method("setAnimationInterfaceArray_1", ["IndexedAnimationArr"], False, c1_m19__setanimationinterfacearray), 
            jr.Method("setValue_1", ["int"], False, c1_m20__setvalue), 
            jr.Method("setValue2_1", ["int"], False, c1_m21__setvalue2), 
            jr.Method("getThumbDx_0", [], False, c1_m22__getthumbdx), 
            jr.Method("getThumbWidth_0", [], False, c1_m23__getthumbwidth), 
            jr.Method("getValue_0", [], False, c1_m24__getvalue), 
            jr.Method("setFocus_1", ["boolean"], False, c1_m25__setfocus), 
            jr.Method("jinit_4", ["IndexedAnimationArr", "int", "int", "AnimationBehavior"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

