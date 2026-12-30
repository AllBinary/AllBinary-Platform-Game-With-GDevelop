// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class(), c9_class(), c10_class(), c11_class(), c12_class()]
}

// class GD1GDObjectsFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "BackgroundGDObjectFactory", jr.new_with("GD1GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "TitleGDObjectFactory", jr.new_with("GD1GDObjectsFactory$TitleGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "Instruction1GDObjectFactory", jr.new_with("GD1GDObjectsFactory$Instruction1GDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "Instruction2GDObjectFactory", jr.new_with("GD1GDObjectsFactory$Instruction2GDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "Instruction1bGDObjectFactory", jr.new_with("GD1GDObjectsFactory$Instruction1bGDObjectClassGDObjectFactory", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1GDObjectsFactory", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1GDObjectsFactory", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1GDObjectsFactory", "instance", jr.new("GD1GDObjectsFactory", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1GDObjectsFactory", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GD1GDObjectsFactory", "instance")
}

fn c1_jinit30(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "END"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("pointFactory", jr.JNull), #("basicColorUtil", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("BackgroundGDObjectFactory", jr.JNull), #("TitleGDObjectFactory", jr.JNull), #("Instruction1GDObjectFactory", jr.JNull), #("Instruction2GDObjectFactory", jr.JNull), #("Instruction1bGDObjectFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit30)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1GDObjectsFactory$Enemy

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Enemy", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c2_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name, l_type] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, l_type])
            c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Enemy",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Enemy",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c2_m4__reset), 
            jr.Method("jinit_4", ["int", "int", "String", "String"], False, c2_jinit3)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD1GDObjectsFactory$Background

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Background", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c3_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c3_m8__getanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -> {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c3_m9__setanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -> {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD1GDObjectsFactory$Background", "animation"), jr.get(l_index))) {
                        True -> {
                        jr.set_inherited(this, "GD1GDObjectsFactory$Background", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -> {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c3_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Background",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Background",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c3_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c3_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c3_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c3_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c3_jinit6)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD1GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m1__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Background", this, [], [l_width, l_height, l_name])
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c4_m1__get), 
            jr.Method("jinit_0", [], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD1GDObjectsFactory$Title

fn c5_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Title", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c5_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c5_jfields(this)
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Title",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Title",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c5_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c5_jinit5)],
        c5_jfields,
        c5_jclinit,
    )
}

// class GD1GDObjectsFactory$TitleGDObjectClassGDObjectFactory

fn c6_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c6_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c6_m1__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Title", this, [], [l_width, l_height, l_name])
}

fn c6_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c6_jfields(this)
    this
}

fn c6_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$TitleGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$TitleGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c6_m1__get), 
            jr.Method("jinit_0", [], False, c6_jinit)],
        c6_jfields,
        c6_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction1

fn c7_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c7_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c7_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Instruction1", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c7_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c7_jfields(this)
    this
}

fn c7_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction1",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c7_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c7_jinit5)],
        c7_jfields,
        c7_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction1GDObjectClassGDObjectFactory

fn c8_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c8_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c8_m1__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Instruction1", this, [], [l_width, l_height, l_name])
}

fn c8_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c8_jfields(this)
    this
}

fn c8_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction1GDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1GDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c8_m1__get), 
            jr.Method("jinit_0", [], False, c8_jinit)],
        c8_jfields,
        c8_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction2

fn c9_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c9_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c9_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Instruction2", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c9_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c9_jfields(this)
    this
}

fn c9_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction2",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction2",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c9_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c9_jinit5)],
        c9_jfields,
        c9_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction2GDObjectClassGDObjectFactory

fn c10_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c10_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c10_m1__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Instruction2", this, [], [l_width, l_height, l_name])
}

fn c10_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c10_jfields(this)
    this
}

fn c10_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction2GDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction2GDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c10_m1__get), 
            jr.Method("jinit_0", [], False, c10_jinit)],
        c10_jfields,
        c10_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction1b

fn c11_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c11_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c11_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Instruction1b", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c11_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c11_jfields(this)
    this
}

fn c11_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction1b",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1b",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c11_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c11_jinit5)],
        c11_jfields,
        c11_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction1bGDObjectClassGDObjectFactory

fn c12_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c12_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c12_m1__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Instruction1b", this, [], [l_width, l_height, l_name])
}

fn c12_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c12_jfields(this)
    this
}

fn c12_class() -> jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction1bGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1bGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c12_m1__get), 
            jr.Method("jinit_0", [], False, c12_jinit)],
        c12_jfields,
        c12_jclinit,
    )
}


