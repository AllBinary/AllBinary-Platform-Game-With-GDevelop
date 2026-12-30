-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRoomCamera

def jfields (this : JV) : JM JV := do
    JR.setField this "active" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "active") "clear_0" #[])
    JR.setField this "changed" (JV.bool false)
    JR.setField this "moving" (JV.bool false)
    JR.setField this "zooming" (JV.bool false)
    pure JV.null


def m_target_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asD (JR.arg jargs 0))
    let mut l_start : JV := (JR.asI (JR.arg jargs 1))
    let mut l_size : JV := (JR.asI (JR.arg jargs 2))
    let mut l_view : JV := (JR.asI (JR.arg jargs 3))
    let mut l_margin : JV := (JR.asD (JR.arg jargs 4))
    if JR.truth (<- JR.le (<- JR.add (JR.toD l_size) (<- JR.mul (JV.double 2.0) l_margin)) (JR.toD l_view)) then
        return (JR.asD (<- JR.add (JR.toD l_start) (<- JR.mul (JR.toD l_size) (JV.double 0.5))))
    return (JR.asD (<- JR.callStatic "Math" "max_2" #[(<- JR.add (<- JR.sub (JR.toD l_start) l_margin) (<- JR.mul (JR.toD l_view) (JV.double 0.5))), (<- JR.callStatic "Math" "min_2" #[l_position, (<- JR.sub (<- JR.add (JR.toD (<- JR.add l_start l_size)) l_margin) (<- JR.mul (JR.toD l_view) (JV.double 0.5)))])]))


def m_follow_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_rooms : JV := (JR.arg jargs 1)
    let mut l_trigger : JV := (JR.arg jargs 2)
    let mut l_camera : JV := (JR.arg jargs 3)
    let mut l_speed : JV := (JR.asD (JR.arg jargs 4))
    let mut l_maxZoom : JV := (JR.asD (JR.arg jargs 5))
    let mut l_minZoom : JV := (JR.asD (JR.arg jargs 6))
    let mut l_margin : JV := (JR.asD (JR.arg jargs 7))
    let mut l_width : JV := (JR.asI (JR.arg jargs 8))
    let mut l_height : JV := (JR.asI (JR.arg jargs 9))
    JR.setField this "changed" (JV.bool false)
    JR.setField this "moving" (JV.bool false)
    JR.setField this "zooming" (JV.bool false)
    let mut l_x : JV := (JR.asI (<- JR.call l_trigger "CenterX_0" #[]))
    let mut l_y : JV := (JR.asI (<- JR.call l_trigger "CenterY_0" #[]))
    for jeach0 in (<- JR.elements l_rooms) do
        let mut l_layer : JV := jeach0
        let mut l_room : JV := (<- JR.getField l_layer "gdObject")
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_layer "isDestroyed_0" #[]) (do pure (<- JR.lt l_x (<- JR.call l_room "X_0" #[])))) (do pure (<- JR.ge l_x (<- JR.add (<- JR.call l_room "X_0" #[]) (<- JR.getField l_room "width"))))) (do pure (<- JR.lt l_y (<- JR.call l_room "Y_0" #[])))) (do pure (<- JR.ge l_y (<- JR.add (<- JR.call l_room "Y_0" #[]) (<- JR.getField l_room "height"))))) then
            continue
        if JR.truth (<- JR.call (<- JR.getField this "active") "isEmpty_0" #[]) then
            JR.setField this "centerX" (JR.asD (<- JR.add (JR.toD (<- JR.call l_state "cameraLeft_1" #[l_camera])) (<- JR.mul (JR.toD l_width) (JV.double 0.5))))
            JR.setField this "centerY" (JR.asD (<- JR.add (JR.toD (<- JR.call l_state "cameraTop_1" #[l_camera])) (<- JR.mul (JR.toD l_height) (JV.double 0.5))))
            pure ()
        else
            if JR.truth (<- JR.ne (<- JR.call (<- JR.getField this "active") "get_1" #[(JV.int 0)]) l_layer) then
                JR.setField this "changed" (JV.bool true)
                pure ()
        let _ := (<- JR.call (<- JR.getField this "active") "clear_0" #[])
        let _ := (<- JR.call (<- JR.getField this "active") "add_1" #[l_layer])
        let mut l_goalX : JV := (JR.asD (<- JR.callStatic "GDRoomCamera" "target_5" #[l_x, (<- JR.call l_room "X_0" #[]), (<- JR.getField l_room "width"), l_width, l_margin]))
        let mut l_goalY : JV := (JR.asD (<- JR.callStatic "GDRoomCamera" "target_5" #[l_y, (<- JR.call l_room "Y_0" #[]), (<- JR.getField l_room "height"), l_height, l_margin]))
        let mut l_fit : JV := (JR.asD (<- JR.callStatic "Math" "min_2" #[(<- JR.div (JR.toD l_width) ((<- JR.add (JR.toD (<- JR.getField l_room "width")) (<- JR.mul (JV.double 2.0) l_margin)))), (<- JR.div (JR.toD l_height) ((<- JR.add (JR.toD (<- JR.getField l_room "height")) (<- JR.mul (JV.double 2.0) l_margin))))]))
        let mut l_goalZoom : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_minZoom, (<- JR.callStatic "Math" "min_2" #[(<- JR.cond (<- JR.gt l_maxZoom (JV.double 0.0)) (do pure l_maxZoom) (do pure (JV.int 1))), l_fit])]))
        let mut l_ratio : JV := (JR.asD (<- JR.cond (<- JR.gt l_speed (JV.double 0.0)) (do pure l_speed) (do pure (JV.double 0.1))))
        let mut l_zoom : JV := (JR.asD (<- JR.call l_state "cameraZoom_1" #[l_camera]))
        let mut l_nextZoom : JV := (JR.asD (<- JR.div (<- JR.callStatic "Math" "ceil_1" #[(<- JR.mul ((<- JR.add l_zoom (<- JR.mul ((<- JR.sub l_goalZoom l_zoom)) l_ratio))) (JV.double 1000.0))]) (JV.double 1000.0)))
        let mut l_nextX : JV := (JR.asD (<- JR.div (<- JR.callStatic "Math" "ceil_1" #[(<- JR.mul ((<- JR.add (<- JR.getField this "centerX") (<- JR.mul ((<- JR.sub l_goalX (<- JR.getField this "centerX"))) l_ratio))) (JV.double 100.0))]) (JV.double 100.0)))
        let mut l_nextY : JV := (JR.asD (<- JR.div (<- JR.callStatic "Math" "ceil_1" #[(<- JR.mul ((<- JR.add (<- JR.getField this "centerY") (<- JR.mul ((<- JR.sub l_goalY (<- JR.getField this "centerY"))) l_ratio))) (JV.double 100.0))]) (JV.double 100.0)))
        JR.setField this "moving" (<- JR.cor (<- JR.ne l_nextX (<- JR.getField this "centerX")) (do pure (<- JR.ne l_nextY (<- JR.getField this "centerY"))))
        JR.setField this "zooming" (<- JR.ne l_nextZoom l_zoom)
        JR.setField this "centerX" (JR.asD l_nextX)
        JR.setField this "centerY" (JR.asD l_nextY)
        let _ := (<- JR.call l_state "easeView_5" #[l_camera, (<- JR.sub l_nextX (<- JR.mul (JR.toD l_width) (JV.double 0.5))), (<- JR.sub l_nextY (<- JR.mul (JR.toD l_height) (JV.double 0.5))), l_nextZoom, (JV.int 1)])
        return JV.null
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRoomCamera",
    javaName := "org.allbinary.game.canvas.GDRoomCamera",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("active", JV.null), ("centerX", (JV.double 0.0)), ("centerY", (JV.double 0.0)), ("changed", (JV.bool false)), ("moving", (JV.bool false)), ("zooming", (JV.bool false))],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("target_5", #["double", "int", "int", "int", "double"], true, m_target_5), 
        ("follow_10", #["GDInstructionState", "ArrayList", "GDObject", "String", "double", "double", "double", "double", "int", "int"], false, m_follow_10), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRoomCamera


