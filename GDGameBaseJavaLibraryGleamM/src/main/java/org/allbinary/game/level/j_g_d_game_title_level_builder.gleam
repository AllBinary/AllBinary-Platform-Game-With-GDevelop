// Generated Code Do Not Modify
// package org.allbinary.game.level
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameTitleLevelBuilder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "COLORS", jr.array_of("L", [jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREEN")]))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m10__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
        let l_layer_interface_factory = jr.call_static("LayerInterfaceFactory", "getInstance_0", [])
        jr.call(l_layer_interface_factory, "init_0", [])
        jr.set_field(jr.call_static("TempMovementBehaviorFactory", "getInstance_0", []), "movementBehavior", jr.call_static("TempNoMapMovementBehavior", "getInstance_0", []))
        let l_artificial_intelligence_interface_factory_interface_factory = jr.call_static("ArtificialIntelligenceInterfaceFactoryInterfaceFactory", "getInstance_0", [])
        jr.call(l_artificial_intelligence_interface_factory_interface_factory, "clear_0", [])
    jr.JNull
}

fn c1_m11__build(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "init_0", [])
    jr.JNull
}

fn c1_m12__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
        jr.call(l_layer_interface, "setVisible_1", [jr.JBool(True)])
        jr.call(jr.get_field(this, "layerManager"), "append_1", [l_layer_interface])
    jr.JNull
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "layerManager", l_layer_manager)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameTitleLevelBuilder",
        "org.allbinary.game.level.GDGameTitleLevelBuilder",
        "Object",
        ["LayerInterfaceVisitor"],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("commonSeps", jr.JNull), #("COLORS", jr.JNull), #("gdResources", jr.JNull), #("layerManager", jr.JNull), #("generatedWidth", jr.JInt(0)), #("generatedHeight", jr.JInt(0))],
        [],
        [
            jr.Method("init_0", [], False, c1_m10__init), 
            jr.Method("build_0", [], False, c1_m11__build), 
            jr.Method("visit_1", ["AllBinaryLayer"], False, c1_m12__visit), 
            jr.Method("jinit_1", ["AllBinaryGameLayerManager"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}


