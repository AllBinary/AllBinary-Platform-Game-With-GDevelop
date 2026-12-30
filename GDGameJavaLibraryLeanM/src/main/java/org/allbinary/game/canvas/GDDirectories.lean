-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDDirectories

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDDirectories" "service" (<- JR.new "GDDirectories" #[])
    pure JV.null


def m_install_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_service : JV := (JR.arg jargs 0)
    JR.setStatic "GDDirectories" "service" l_service
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDDirectories" "service")


def m_desktopPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "FileSystem" "DesktopPath_0" #[])


def m_documentsPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.str "")


def m_makeDirectory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDDirectories",
    javaName := "org.allbinary.game.canvas.GDDirectories",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("OK", (JV.str "ok")), ("ERROR", (JV.str "error")), ("service", JV.null)],
    methods := #[
        ("install_1", #["GDDirectories"], true, m_install_1), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("desktopPath_0", #[], false, m_desktopPath_0), 
        ("documentsPath_0", #[], false, m_documentsPath_0), 
        ("makeDirectory_1", #["String"], false, m_makeDirectory_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDDirectories


