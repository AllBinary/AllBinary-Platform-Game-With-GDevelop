// Generated Code Do Not Modify
// package org.allbinary.game.init
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class()]
}

// class GDSwtPointer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__watchbuttons(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_display = jr.call_static("EclipseDisplay", "getDefault_0", [])
            case jr.truth(jr.call(l_display, "isDisposed_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(l_display, "asyncExec_1", [jr.new_with("GDSwtPointer$1", this, [#("jc_display", l_display)], [])])
        jr.JNull
    })
}

fn c1_m3__updatecursor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_show] = jargs
    jr.method(fn() {
            let l_display = jr.call_static("EclipseDisplay", "getDefault_0", [])
            case jr.truth(jr.call(l_display, "isDisposed_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(l_display, "asyncExec_1", [jr.new_with("GDSwtPointer$3", this, [#("jc_show", l_show), #("jc_display", l_display)], [])])
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDPointer", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSwtPointer",
        "org.allbinary.game.init.GDSwtPointer",
        "GDPointer",
        [],
        False,
        [#("tracking", jr.JBool(False))],
        [],
        [
            jr.Method("watchButtons_0", [], False, c1_m2__watchbuttons), 
            jr.Method("updateCursor_1", ["boolean"], False, c1_m3__updatecursor), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDSwtPointer$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                    case jr.truth(case jr.truth(jr.get_field(jr.outer(this, 1), "tracking")) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "jc_display"), "isDisposed_0", []) }) {
                    True -> {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                    jr.set_field(jr.outer(this, 1), "tracking", jr.JBool(True))
                    jr.call(jr.get_field(this, "jc_display"), "addFilter_2", [jr.get_static("SWT", "MouseDown"), jr.new_with("GDSwtPointer$2", this, [], [])])
        jr.JNull
    })
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Runnable", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDSwtPointer$1",
        "org.allbinary.game.init.GDSwtPointer$1",
        "Runnable",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_display", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c2_m1__run), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDSwtPointer$2

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m1__handleevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
                        jr.call(jr.outer(this, 2), "recordButton_1", [jr.get_field(l_event, "button")])
    jr.JNull
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Listener", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDSwtPointer$2",
        "org.allbinary.game.init.GDSwtPointer$2",
        "Listener",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("handleEvent_1", ["Event"], False, c3_m1__handleevent), 
            jr.Method("jinit_0", [], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDSwtPointer$3

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
                jr.for_each("", jr.call(jr.get_field(this, "jc_display"), "getShells_0", []), fn(l_shell) { {
                    case jr.truth(case jr.truth(jr.call(l_shell, "isDisposed_0", [])) { True -> jr.JBool(True) False -> jr.ne(jr.call(l_shell, "getParent_0", []), jr.JNull) }) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_key = jr.call(jr.class_of("GDSwtPointer"), "getName_0", [])
                    case jr.truth(jr.get_field(this, "jc_show")) {
                        True -> {
                        case jr.truth(jr.instance_of(jr.call(l_shell, "getData_1", [l_key]), "Cursor")) {
                            True -> {
                            jr.call(l_shell, "setCursor_1", [jr.call(l_shell, "getData_1", [jr.concat(l_key, jr.JStr(".original"))])])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    }
                        False -> {
                        case jr.truth(jr.not(jr.instance_of(jr.call(l_shell, "getData_1", [l_key]), "Cursor"))) {
                            True -> {
                            let l_image = jr.new("ImageData", [jr.JInt(16), jr.JInt(16), jr.JInt(24), jr.new("PaletteData", [jr.JInt(jr.wrap_i(0xff0000)), jr.JInt(jr.wrap_i(0xff00)), jr.JInt(jr.wrap_i(0xff))])])
                            jr.set_field(l_image, "alphaData", jr.new_array("B", 1, [jr.JInt(256)]))
                            let l_hidden = jr.new("Cursor", [jr.get_field(this, "jc_display"), l_image, jr.JInt(0), jr.JInt(0)])
                            jr.call(l_shell, "setData_2", [l_key, l_hidden])
                            jr.call(l_shell, "addListener_2", [jr.get_static("SWT", "Dispose"), jr.new_with("GDSwtPointer$4", this, [#("jc_hidden", l_hidden)], [])])
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.ne(jr.call(l_shell, "getCursor_0", []), jr.call(l_shell, "getData_1", [l_key]))) {
                            True -> {
                            jr.call(l_shell, "setData_2", [jr.concat(l_key, jr.JStr(".original")), jr.call(l_shell, "getCursor_0", [])])
                            jr.call(l_shell, "setCursor_1", [jr.call(l_shell, "getData_1", [l_key])])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    }
                    }
                    Nil
                } })
    jr.JNull
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Runnable", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDSwtPointer$3",
        "org.allbinary.game.init.GDSwtPointer$3",
        "Runnable",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_show", jr.JNull), #("jc_display", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c4_m1__run), 
            jr.Method("jinit_0", [], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GDSwtPointer$4

fn c5_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m1__handleevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
                                    jr.call(jr.get_field(this, "jc_hidden"), "dispose_0", [])
    jr.JNull
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Listener", this, jargs)
    c5_jfields(this)
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "GDSwtPointer$4",
        "org.allbinary.game.init.GDSwtPointer$4",
        "Listener",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_hidden", jr.JNull)],
        [],
        [
            jr.Method("handleEvent_1", ["Event"], False, c5_m1__handleevent), 
            jr.Method("jinit_0", [], False, c5_jinit)],
        c5_jfields,
        c5_jclinit,
    )
}

