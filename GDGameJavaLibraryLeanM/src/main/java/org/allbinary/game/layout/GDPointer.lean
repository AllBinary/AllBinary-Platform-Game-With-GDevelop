-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPointer

def jfields (this : JV) : JM JV := do
    JR.setField this "visible" (JV.bool true)
    JR.setField this "latestButton" (JR.asI (JV.int 1))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDPointer" "instance" (<- JR.new "GDPointer" #[])
    pure JV.null


def m_watchButtons_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_recordButton_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_button : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "latestButton" (JR.asI l_button)
    pure JV.null


def m_latestButton_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "latestButton"))


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDPointer" "instance")


def m_install_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointer : JV := (JR.arg jargs 0)
    JR.setStatic "GDPointer" "instance" l_pointer
    pure JV.null


def m_setVisible_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_show : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne (<- JR.getField this "visible") l_show) then
        JR.setField this "visible" l_show
        let _ := (<- JR.call this "updateCursor_1" #[l_show])
        pure ()
    pure JV.null


def m_updateCursor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_show : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPointer",
    javaName := "org.allbinary.game.layout.GDPointer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("visible", (JV.bool false)), ("latestButton", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("watchButtons_0", #[], false, m_watchButtons_0), 
        ("recordButton_1", #["int"], false, m_recordButton_1), 
        ("latestButton_0", #[], false, m_latestButton_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("install_1", #["GDPointer"], true, m_install_1), 
        ("setVisible_1", #["boolean"], false, m_setVisible_1), 
        ("updateCursor_1", #["boolean"], false, m_updateCursor_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPointer


