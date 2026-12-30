-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDNodeUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "NULL_GDNODE" (<- JR.new "GDNode" #[(<- JR.getStatic "Integer" "MIN_VALUE")])
    JR.setField this "gdNodesList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDNodeUtil" "instance" (<- JR.new "GDNodeUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDNodeUtil" "instance")


def m_getOrCreateInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    repeat
        if !(JR.truth (<- JR.gt l_index (<- JR.sub (<- JR.call (<- JR.getField this "gdNodesList") "size_0" #[]) (JV.int 1)))) then break
        let _ := (<- JR.call (<- JR.getField this "gdNodesList") "add_1" #[(<- JR.new "GDNodes" #[])])
        pure ()
    return (<- JR.call (<- JR.getField this "gdNodesList") "get_1" #[l_index])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDNodeUtil",
    javaName := "org.allbinary.game.layout.GDNodeUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NULL_GDNODE", JV.null), ("gdNodesList", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getOrCreateInstance_1", #["int"], false, m_getOrCreateInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDNodeUtil


