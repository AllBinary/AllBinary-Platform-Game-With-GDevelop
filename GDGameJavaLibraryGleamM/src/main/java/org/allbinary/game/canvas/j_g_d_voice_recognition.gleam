// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDVoiceRecognition

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "status", jr.JStr(""))
    jr.set_field(this, "error", jr.JStr(""))
    jr.set_field(this, "result", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__listen(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_language] = jargs
        jr.call(this, "reject_1", [jr.JStr("Speech recognition unavailable")])
    jr.JNull
}

fn c1_m7__begin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_message] = jargs
        jr.set_field(this, "success", jr.JBool(False))
        jr.set_field(this, "failed", jr.JBool(False))
        jr.set_field(this, "error", jr.JStr(""))
        jr.set_field(this, "result", jr.JStr(""))
        jr.set_field(this, "status", l_message)
    jr.JNull
}

fn c1_m8__reject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_message] = jargs
        jr.call(this, "begin_1", [l_message])
        jr.set_field(this, "error", l_message)
        jr.set_field(this, "failed", jr.JBool(True))
    jr.JNull
}

fn c1_m9__recognized(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_text] = jargs
        jr.call(this, "begin_1", [jr.JStr("Recognized")])
        jr.set_field(this, "result", l_text)
        jr.set_field(this, "success", jr.JBool(True))
    jr.JNull
}

fn c1_m10__success(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "success")
}

fn c1_m11__failed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "failed")
}

fn c1_m12__status(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "status")
}

fn c1_m13__error(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "error")
}

fn c1_m14__result(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "result")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDVoiceRecognition",
        "org.allbinary.game.canvas.GDVoiceRecognition",
        "Object",
        [],
        False,
        [#("status", jr.JNull), #("error", jr.JNull), #("result", jr.JNull), #("success", jr.JBool(False)), #("failed", jr.JBool(False))],
        [],
        [
            jr.Method("listen_1", ["String"], False, c1_m6__listen), 
            jr.Method("begin_1", ["String"], False, c1_m7__begin), 
            jr.Method("reject_1", ["String"], False, c1_m8__reject), 
            jr.Method("recognized_1", ["String"], False, c1_m9__recognized), 
            jr.Method("success_0", [], False, c1_m10__success), 
            jr.Method("failed_0", [], False, c1_m11__failed), 
            jr.Method("status_0", [], False, c1_m12__status), 
            jr.Method("error_0", [], False, c1_m13__error), 
            jr.Method("result_0", [], False, c1_m14__result), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

