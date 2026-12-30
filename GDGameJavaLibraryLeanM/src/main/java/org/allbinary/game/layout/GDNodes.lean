-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "runnableList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdNode : JV := JV.null
    let mut l_size2 : JV := (JR.asI (<- JR.call (<- JR.getField this "runnableList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            l_gdNode := (<- JR.call (<- JR.getField this "runnableList") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField l_gdNode "currentRunnable") "run_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdNode : JV := JV.null
    let mut l_size2 : JV := (JR.asI (<- JR.call (<- JR.getField this "runnableList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            l_gdNode := (<- JR.call (<- JR.getField this "runnableList") "get_1" #[l_index])
            JR.setField l_gdNode "currentRunnable" (<- JR.callStatic "NullRunnable" "getInstance_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDNodes",
    javaName := "org.allbinary.game.layout.GDNodes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("runnableList", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("clear_0", #[], false, m_clear_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDNodes


