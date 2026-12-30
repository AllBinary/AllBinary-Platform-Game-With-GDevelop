-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRelativePointer

def jfields (this : JV) : JM JV := do
    JR.setField this "touchSpeed" (JR.asD (<- JR.getStatic "GDRelativePointer" "DEFAULT_TOUCH_SPEED"))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_active_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "active")


def m_request_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseX : JV := (JR.asI (JR.arg jargs 0))
    let mut l_mouseY : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.getField this "active") then
        return JV.null
    JR.setField this "active" (JV.bool true)
    JR.setField this "releaseWithContact" (<- JR.getField this "contact")
    if JR.truth (JR.not (<- JR.getField this "contact")) then
        JR.setField this "x" (JR.asI l_mouseX)
        JR.setField this "y" (JR.asI l_mouseY)
        pure ()
    JR.setField this "sampled" (JV.bool true)
    JR.setField this "dx" (JR.asD (JV.double 0.0))
    JR.setField this "dy" (JR.asD (JV.double 0.0))
    pure JV.null


def m_exit_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "active" (JV.bool false)
    JR.setField this "releaseWithContact" (JV.bool false)
    JR.setField this "dx" (JR.asD (JV.double 0.0))
    JR.setField this "dy" (JR.asD (JV.double 0.0))
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "exit_0" #[])
    JR.setField this "contact" (JV.bool false)
    JR.setField this "sampled" (JV.bool false)
    JR.setField this "touchSpeed" (JR.asD (<- JR.getStatic "GDRelativePointer" "DEFAULT_TOUCH_SPEED"))
    pure JV.null


def m_pressed_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_point : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cand (<- JR.getField this "contact") (do pure (<- JR.ne (<- JR.getField this "contactId") l_id))) then
        return JV.null
    JR.setField this "contact" (JV.bool true)
    JR.setField this "contactId" (JR.asI l_id)
    JR.setField this "x" (JR.asI (<- JR.call l_point "getX_0" #[]))
    JR.setField this "y" (JR.asI (<- JR.call l_point "getY_0" #[]))
    JR.setField this "sampled" (JV.bool true)
    pure JV.null


def m_moved_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_ended : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "contact")) (do pure (<- JR.ne l_id (<- JR.getField this "contactId")))) then
        return JV.null
    if JR.truth (<- JR.getField this "active") then
        JR.setField this "dx" (JR.castLike (<- JR.getField this "dx") (<- JR.add (<- JR.getField this "dx") (<- JR.mul ((<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.getField this "x"))) (<- JR.getField this "touchSpeed"))))
        JR.setField this "dy" (JR.castLike (<- JR.getField this "dy") (<- JR.add (<- JR.getField this "dy") (<- JR.mul ((<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.getField this "y"))) (<- JR.getField this "touchSpeed"))))
        pure ()
    JR.setField this "x" (JR.asI (<- JR.call l_point "getX_0" #[]))
    JR.setField this "y" (JR.asI (<- JR.call l_point "getY_0" #[]))
    JR.setField this "sampled" (JV.bool true)
    if JR.truth l_ended then
        JR.setField this "contact" (JV.bool false)
        if JR.truth (<- JR.getField this "releaseWithContact") then
            let _ := (<- JR.call this "exit_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_hover_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseX : JV := (JR.asI (JR.arg jargs 0))
    let mut l_mouseY : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.cor (<- JR.cor (JR.not (<- JR.getField this "active")) (do pure (<- JR.getField this "contact"))) (do pure (<- JR.getField this "sampled"))) then
        return JV.null
    JR.setField this "dx" (JR.castLike (<- JR.getField this "dx") (<- JR.add (<- JR.getField this "dx") (JR.toD (<- JR.sub l_mouseX (<- JR.getField this "x")))))
    JR.setField this "dy" (JR.castLike (<- JR.getField this "dy") (<- JR.add (<- JR.getField this "dy") (JR.toD (<- JR.sub l_mouseY (<- JR.getField this "y")))))
    JR.setField this "x" (JR.asI l_mouseX)
    JR.setField this "y" (JR.asI l_mouseY)
    JR.setField this "sampled" (JV.bool true)
    pure JV.null


def m_finishFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "sampled" (JV.bool false)
    JR.setField this "dx" (JR.asD (JV.double 0.0))
    JR.setField this "dy" (JR.asD (JV.double 0.0))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRelativePointer",
    javaName := "org.allbinary.game.canvas.GDRelativePointer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("active", (JV.bool false)), ("contact", (JV.bool false)), ("releaseWithContact", (JV.bool false)), ("contactId", (JV.int 0)), ("x", (JV.int 0)), ("y", (JV.int 0)), ("sampled", (JV.bool false)), ("dx", (JV.double 0.0)), ("dy", (JV.double 0.0)), ("touchSpeed", (JV.double 0.0))],
    statics := #[("DEFAULT_TOUCH_SPEED", (JR.asD (JV.int 2)))],
    methods := #[
        ("active_0", #[], false, m_active_0), 
        ("request_2", #["int", "int"], false, m_request_2), 
        ("exit_0", #[], false, m_exit_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("pressed_2", #["int", "GPoint"], false, m_pressed_2), 
        ("moved_3", #["int", "GPoint", "boolean"], false, m_moved_3), 
        ("hover_2", #["int", "int"], false, m_hover_2), 
        ("finishFrame_0", #[], false, m_finishFrame_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRelativePointer


