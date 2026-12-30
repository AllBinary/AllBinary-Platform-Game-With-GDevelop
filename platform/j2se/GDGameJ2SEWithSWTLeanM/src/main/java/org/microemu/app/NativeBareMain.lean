-- Generated Code Do Not Modify
-- package org.microemu.app
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NativeBareMain

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "BareMain" "main2_7" #[l_args, (JV.str "GDGameDesktopMIDlet"), (JV.str "/gd_icon.ico"), (JV.int 1280), (JV.int 720), (JV.bool false), (JV.bool false)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NativeBareMain",
    javaName := "org.microemu.app.NativeBareMain",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NativeBareMain


