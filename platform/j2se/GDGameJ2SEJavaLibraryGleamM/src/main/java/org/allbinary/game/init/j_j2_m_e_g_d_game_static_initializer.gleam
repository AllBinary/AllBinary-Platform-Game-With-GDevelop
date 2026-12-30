// Generated Code Do Not Modify
// package org.allbinary.game.init
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class J2MEGDGameStaticInitializer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__initfeatureresources(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call_static("FeaturedAnimationInterfaceFactoryInterfaceFactory", "getInstance_0", []), "add_1", [jr.new("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", [jr.get_static("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "DEFAULT_IMAGE_ANIMATIONS")])])
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource_initialization_array, l_portion] = jargs
    let l_portion = jr.as_i(l_portion)
        jr.super_init("GDGameStaticInitializer", this, [l_resource_initialization_array, l_portion])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "J2MEGDGameStaticInitializer",
        "org.allbinary.game.init.J2MEGDGameStaticInitializer",
        "GDGameStaticInitializer",
        [],
        False,
        [],
        [],
        [
            jr.Method("initFeatureResources_0", [], False, c1_m2__initfeatureresources), 
            jr.Method("jinit_2", ["ResourceInitializationArr", "int"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

