-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameHelpPaintable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameHelpPaintable" "SINGLETON" (<- JR.new "GDGameHelpPaintable" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDGameHelpPaintable" "SINGLETON")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "HelpPaintable" this #[(JV.str "Help Screen"), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "BLACK"), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED")]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "GDGameHelpPaintable" "setInputInfoP_1" #[(<- JR.arrayOf "L" #[(JV.str "Line 1"), (JV.str "Line 2")])])
    pure this

initialize JR.registerClass {
    name := "GDGameHelpPaintable",
    javaName := "org.allbinary.game.canvas.GDGameHelpPaintable",
    super := "HelpPaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameHelpPaintable


