// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NullGDGameLayerFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY", jr.new("NullGDGameLayerFactory", []))
    jr.JNull
}

fn c1_m3__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("GDGameLayerFactory", this, [jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []), jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []), jr.get_field(jr.call_static("GroupFactory", "getInstance_0", []), "NULL_GROUP_ARRAY"), jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []), jr.array_of("L", [jr.call_static("NullRotationAnimationFactory", "getFactoryInstance_0", [])]), jr.array_of("L", [jr.call_static("NullRotationAnimationFactory", "getFactoryInstance_0", [])]), jr.get_static("RectangleFactory", "SINGLETON"), jr.get_static("RectangleFactory", "ARRAY_OF_ARRAYS"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", []), jr.JBool(False)])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NullGDGameLayerFactory",
        "org.allbinary.game.layer.NullGDGameLayerFactory",
        "GDGameLayerFactory",
        [],
        False,
        [],
        [#("NULL_GD_GAME_LAYER_FACTORY", jr.JNull)],
        [
            jr.Method("create_1", ["GDObject"], False, c1_m3__create), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

