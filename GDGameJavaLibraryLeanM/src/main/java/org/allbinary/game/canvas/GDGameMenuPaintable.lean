-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameMenuPaintable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paintable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GameScrollMenuPaintable" this #[(<- JR.new "MainGameDemoStatePaintable" #[(<- JR.callStatic "OwnershipPaintable" "getInstance_0" #[]), l_paintable]), (<- JR.callStatic "OwnershipPaintable" "getInstance_0" #[]), (<- JR.callStatic "GDGameHelpPaintable" "getInstance_0" #[]), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "YELLOW")]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameMenuPaintable",
    javaName := "org.allbinary.game.canvas.GDGameMenuPaintable",
    super := "GameScrollMenuPaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_1", #["Paintable"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameMenuPaintable


