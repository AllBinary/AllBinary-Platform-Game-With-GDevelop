-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPhysicsContacts

def jfields (this : JV) : JM JV := do
    JR.setField this "previous" (<- JR.new "IdentityHashMap" #[])
    JR.setField this "current" (<- JR.new "IdentityHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_begin_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_body : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "previous") "clear_0" #[])
    if true then
        let mut l_edge : JV := (<- JR.call l_body "getContactList_0" #[])
        repeat
            if !(JR.truth (<- JR.ne l_edge JV.null)) then break
            if JR.truth (<- JR.call (<- JR.getField l_edge "contact") "isTouching_0" #[]) then
                let _ := (<- JR.call (<- JR.getField this "previous") "put_2" #[(<- JR.getField l_edge "other"), (JV.bool true)])
                pure ()
            l_edge := (<- JR.getField l_edge "next")
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "current") "clear_0" #[])
    pure JV.null


def m_sample_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_body : JV := (JR.arg jargs 0)
    if true then
        let mut l_edge : JV := (<- JR.call l_body "getContactList_0" #[])
        repeat
            if !(JR.truth (<- JR.ne l_edge JV.null)) then break
            if JR.truth (<- JR.call (<- JR.getField l_edge "contact") "isTouching_0" #[]) then
                let _ := (<- JR.call (<- JR.getField this "current") "put_2" #[(<- JR.getField l_edge "other"), (JV.bool true)])
                pure ()
            l_edge := (<- JR.getField l_edge "next")
            pure ()
        pure ()
    pure JV.null


def m_touching_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_other : JV := (JR.arg jargs 0)
    let mut l_started : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.call (<- JR.getField this "current") "containsKey_1" #[l_other]) (do pure ((<- JR.cor (JR.not l_started) (do pure (JR.not (<- JR.call (<- JR.getField this "previous") "containsKey_1" #[l_other])))))))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPhysicsContacts",
    javaName := "org.allbinary.game.canvas.GDPhysicsContacts",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("previous", JV.null), ("current", JV.null)],
    statics := #[],
    methods := #[
        ("begin_1", #["Body"], false, m_begin_1), 
        ("sample_1", #["Body"], false, m_sample_1), 
        ("touching_2", #["Body", "boolean"], false, m_touching_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPhysicsContacts


