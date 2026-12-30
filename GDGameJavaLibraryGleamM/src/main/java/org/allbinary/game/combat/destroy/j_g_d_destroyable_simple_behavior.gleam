// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDDestroyableSimpleBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__setdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed] = jargs
        jr.call_super("DestroyableSimpleBehavior", this, "setDestroyed_1", [l_destroyed])
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer] = jargs
        jr.super_init("DestroyableSimpleBehavior", this, [l_owner_layer])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDDestroyableSimpleBehavior",
        "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior",
        "DestroyableSimpleBehavior",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [],
        [
            jr.Method("setDestroyed_1", ["boolean"], False, c1_m3__setdestroyed), 
            jr.Method("jinit_1", ["CollidableCompositeLayer"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

