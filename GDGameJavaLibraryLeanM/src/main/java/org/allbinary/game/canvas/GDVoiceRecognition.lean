-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDVoiceRecognition

def jfields (this : JV) : JM JV := do
    JR.setField this "status" (JV.str "")
    JR.setField this "error" (JV.str "")
    JR.setField this "result" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_listen_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_language : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "reject_1" #[(JV.str "Speech recognition unavailable")])
    pure JV.null


def m_begin_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_message : JV := (JR.arg jargs 0)
    JR.setField this "success" (JV.bool false)
    JR.setField this "failed" (JV.bool false)
    JR.setField this "error" (JV.str "")
    JR.setField this "result" (JV.str "")
    JR.setField this "status" l_message
    pure JV.null


def m_reject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_message : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "begin_1" #[l_message])
    JR.setField this "error" l_message
    JR.setField this "failed" (JV.bool true)
    pure JV.null


def m_recognized_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "begin_1" #[(JV.str "Recognized")])
    JR.setField this "result" l_text
    JR.setField this "success" (JV.bool true)
    pure JV.null


def m_success_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "success")


def m_failed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "failed")


def m_status_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "status")


def m_error_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "error")


def m_result_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "result")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDVoiceRecognition",
    javaName := "org.allbinary.game.canvas.GDVoiceRecognition",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("status", JV.null), ("error", JV.null), ("result", JV.null), ("success", (JV.bool false)), ("failed", (JV.bool false))],
    statics := #[],
    methods := #[
        ("listen_1", #["String"], false, m_listen_1), 
        ("begin_1", #["String"], false, m_begin_1), 
        ("reject_1", #["String"], false, m_reject_1), 
        ("recognized_1", #["String"], false, m_recognized_1), 
        ("success_0", #[], false, m_success_0), 
        ("failed_0", #[], false, m_failed_0), 
        ("status_0", #[], false, m_status_0), 
        ("error_0", #[], false, m_error_0), 
        ("result_0", #[], false, m_result_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDVoiceRecognition


