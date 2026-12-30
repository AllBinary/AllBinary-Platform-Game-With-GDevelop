-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDScreenshot

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDScreenshot" "backend" (<- JR.new "GDScreenshot" #[])
    pure JV.null


def m_install_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_service : JV := (JR.arg jargs 0)
    JR.setStatic "GDScreenshot" "backend" l_service
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDScreenshot" "backend")


def m_desktopPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.new "File" #[(<- JR.callStatic "System" "getProperty_1" #[(JV.str "user.home")]), (JV.str "Desktop")]) "getPath_0" #[])


def m_save_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filename : JV := (JR.arg jargs 0)
    throw (<- JR.new "UnsupportedOperationException" #[(JV.str "No screenshot backend installed")])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDScreenshot",
    javaName := "org.allbinary.game.layout.GDScreenshot",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("backend", JV.null)],
    methods := #[
        ("install_1", #["GDScreenshot"], true, m_install_1), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("desktopPath_0", #[], false, m_desktopPath_0), 
        ("save_1", #["String"], false, m_save_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDScreenshot


