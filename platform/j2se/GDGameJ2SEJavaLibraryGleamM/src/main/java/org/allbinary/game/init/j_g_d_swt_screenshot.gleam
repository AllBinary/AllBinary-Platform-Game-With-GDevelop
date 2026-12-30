// Generated Code Do Not Modify
// package org.allbinary.game.init
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDSwtScreenshot

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__save(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_filename] = jargs
        let l_target = jr.call(jr.call(jr.call_static("Paths", "get_1", [l_filename]), "toAbsolutePath_0", []), "normalize_0", [])
        let l_display = jr.call_static("EclipseDisplay", "getDefault_0", [])
        let l_loader = jr.new("ImageLoader", [])
        jr.call(l_display, "syncExec_1", [jr.new_with("GDSwtScreenshot$1", this, [#("jc_loader", l_loader)], [])])
        jr.call_static("Files", "createDirectories_1", [jr.call(l_target, "getParent_0", [])])
        jr.call(l_loader, "save_2", [jr.call(l_target, "toString_0", []), jr.get_static("SWT", "IMAGE_PNG")])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDScreenshot", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSwtScreenshot",
        "org.allbinary.game.init.GDSwtScreenshot",
        "GDScreenshot",
        [],
        False,
        [],
        [],
        [
            jr.Method("save_1", ["String"], False, c1_m1__save), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDSwtScreenshot$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
                let l_device = jr.call(jr.call_static("DeviceFactory", "getDevice_0", []), "getDeviceDisplay_0", [])
                let l_frame = jr.call(l_device, "getDisplayImage_0", [])
                case jr.truth(case jr.truth(jr.eq(l_frame, jr.JNull)) { True -> jr.JBool(True) False -> jr.call(jr.get_field(l_frame, "image"), "isDisposed_0", []) }) {
                    True -> {
                    jr.throw(jr.new("IllegalStateException", [jr.JStr("No game frame available")]))
                    Nil
                }
                    False -> Nil
                }
                jr.set_field(jr.get_field(this, "jc_loader"), "data", jr.array_of("L", [jr.call(jr.get_field(l_frame, "image"), "getImageData_0", [])]))
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Runnable", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDSwtScreenshot$1",
        "org.allbinary.game.init.GDSwtScreenshot$1",
        "Runnable",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_loader", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c2_m1__run), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

