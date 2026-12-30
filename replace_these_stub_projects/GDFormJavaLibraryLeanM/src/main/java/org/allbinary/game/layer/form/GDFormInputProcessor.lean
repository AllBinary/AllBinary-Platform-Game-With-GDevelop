-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDFormInputProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDFormInputProcessor" "instance" (<- JR.new "GDFormInputProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDFormInputProcessor" "instance")


def m_append_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdFormInput : JV := (JR.arg jargs 0)
    pure JV.null


def m_open_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDFormInputProcessor",
    javaName := "org.allbinary.game.layer.form.GDFormInputProcessor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("append_1", #["GDFormInput"], false, m_append_1), 
        ("open_0", #[], false, m_open_0), 
        ("close_0", #[], false, m_close_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDFormInputProcessor


