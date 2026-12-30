// Generated Code Do Not Modify
// package org.allbinary.game.init
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameStaticInitializerFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameStaticInitializerFactory", "STATIC", jr.new("J2MEGDGameStaticInitializer", [jr.array_of("L", [jr.new("GDGameJ2MEEarlyResourceInitialization", []), jr.new("GDGameResourceInitialization", []), jr.new("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization", []), jr.new("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization", [])]), jr.JInt(15)]))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGameStaticInitializerFactory", "STATIC")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasicBuildGameInitializerFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameStaticInitializerFactory",
        "org.allbinary.game.init.GDGameStaticInitializerFactory",
        "BasicBuildGameInitializerFactory",
        [],
        False,
        [],
        [#("STATIC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], False, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

