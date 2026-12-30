// Generated Code Do Not Modify
// package org.allbinary.game.init
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call_static("FeaturedAnimationInterfaceFactoryInterfaceFactory", "getInstance_0", []), "add_1", [jr.call_static("TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory", "createFactory_0", [])])
        jr.call(jr.call_static("FeaturedAnimationInterfaceFactoryInterfaceFactory", "getInstance_0", []), "add_1", [jr.new("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", [jr.get_static("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "DEFAULT_EARLY_IMAGE_ANIMATIONS")])])
        jr.call(jr.call_static("FeaturedAnimationInterfaceFactoryInterfaceFactory", "getInstance_0", []), "add_1", [jr.new("TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory", [])])
        jr.call(jr.call_static("FeaturedAnimationInterfaceFactoryInterfaceFactory", "getInstance_0", []), "add_1", [jr.new("GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory", [])])
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ResourceInitialization", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization",
        "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization",
        "ResourceInitialization",
        [],
        False,
        [],
        [],
        [
            jr.Method("init_0", [], False, c1_m2__init), 
            jr.Method("jinit_0", [], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

