-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BaseGDNodeStats

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_push_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_log_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuilder : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BaseGDNodeStats",
    javaName := "org.allbinary.game.layout.BaseGDNodeStats",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("push_2", #["int", "int"], false, m_push_2), 
        ("log_2", #["StringMaker", "Any"], false, m_log_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BaseGDNodeStats


