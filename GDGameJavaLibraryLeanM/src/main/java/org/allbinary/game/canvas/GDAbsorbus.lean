-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDAbsorbus

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_selected_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_candidates : JV := (JR.arg jargs 0)
    let mut l_picked : JV := (JR.arg jargs 1)
    let mut l_slot : JV := (JR.asI (JR.arg jargs 2))
    let mut l_newest : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ge l_slot (JV.int 0)) (do pure (<- JR.lt l_slot (<- JR.alen l_picked)))) (do pure (<- JR.call l_candidates "contains_1" #[(<- JR.aget l_picked l_slot)]))) then
        return (<- JR.aget l_picked l_slot)
    for jeach0 in (<- JR.elements l_picked) do
        let mut l_candidate : JV := jeach0
        if JR.truth (<- JR.cand (<- JR.ne l_candidate JV.null) (do pure (<- JR.call l_candidates "contains_1" #[l_candidate]))) then
            return l_candidate
        pure ()
    return (<- JR.call l_candidates "get_1" #[(<- JR.cond l_newest (do pure (<- JR.sub (<- JR.call l_candidates "size_0" #[]) (JV.int 1))) (do pure (JV.int 0)))])


def m_execute_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_action : JV := (JR.arg jargs 1)
    let mut l_picked : JV := (JR.arg jargs 2)
    let mut l_sourceSlot : JV := (JR.asI (JR.arg jargs 3))
    let mut l_targetSlot : JV := (JR.asI (JR.arg jargs 4))
    let mut l_place : JV := (<- JR.call l_action "equals_1" #[(JV.str "Absorbus::PlaceImage")])
    let mut l_remove : JV := (<- JR.call l_action "equals_1" #[(JV.str "Absorbus::RemoveWithImage")])
    let mut l_sources : JV := (<- JR.new "ArrayList" #[])
    let mut l_targets : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 1)]), l_sources])
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(<- JR.cond (<- JR.cor l_place (do pure l_remove)) (do pure (JV.int 2)) (do pure (JV.int 3)))]), l_targets])
    if JR.truth (<- JR.cor (<- JR.call l_sources "isEmpty_0" #[]) (do pure (<- JR.call l_targets "isEmpty_0" #[]))) then
        return (JV.bool false)
    let mut l_first : JV := (<- JR.callStatic "GDAbsorbus" "selected_4" #[l_sources, l_picked, l_sourceSlot, l_place])
    if JR.truth (<- JR.call l_first "isDestroyed_0" #[]) then
        return (JV.bool false)
    if JR.truth l_remove then
        let mut l_attached : JV := (JV.bool false)
        for jeach1 in (<- JR.elements l_targets) do
            let mut l_image : JV := jeach1
            if JR.truth (<- JR.cand (JR.not (<- JR.call l_image "isDestroyed_0" #[])) (do pure (<- JR.call (<- JR.getField l_data "state") "attached_2" #[l_image, l_first]))) then
                let _ := (<- JR.call l_image "setDestroyed_1" #[(JV.bool true)])
                l_attached := (JV.bool true)
                pure ()
            pure ()
        if JR.truth l_attached then
            let _ := (<- JR.call l_first "setDestroyed_1" #[(JV.bool true)])
            pure ()
        return l_attached
    let mut l_second : JV := (<- JR.callStatic "GDAbsorbus" "selected_4" #[l_targets, l_picked, l_targetSlot, l_place])
    if JR.truth (<- JR.cor (<- JR.eq l_second l_first) (do pure (<- JR.call l_second "isDestroyed_0" #[]))) then
        return (JV.bool false)
    if JR.truth l_place then
        let mut l_scale : JV := (JR.asF (<- JR.div (<- JR.getField (<- JR.getField l_first "gdObject") "width") (<- JR.getStatic "GDAbsorbus" "REFERENCE_DIAMETER")))
        JR.setField (<- JR.getField l_second "gdObject") "scaleX" l_scale
        JR.setField (<- JR.getField l_second "gdObject") "scaleY" l_scale
        let _ := (<- JR.call l_second "setScalable_0" #[])
        let _ := (<- JR.callStatic "GDAbsorbus" "center_3" #[l_second, (<- JR.call (<- JR.getField l_first "gdObject") "CenterX_0" #[]), (<- JR.call (<- JR.getField l_first "gdObject") "CenterY_0" #[])])
        return (JV.bool true)
    let mut l_physics : JV := (<- JR.call (<- JR.getField l_data "state") "physics_0" #[])
    if JR.truth (JR.not (<- JR.call l_physics "ready_0" #[])) then
        return (JV.bool false)
    let mut l_dx : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call (<- JR.getField l_second "gdObject") "CenterX_0" #[]) (<- JR.call (<- JR.getField l_first "gdObject") "CenterX_0" #[]))))
    let mut l_dy : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call (<- JR.getField l_second "gdObject") "CenterY_0" #[]) (<- JR.call (<- JR.getField l_first "gdObject") "CenterY_0" #[]))))
    let mut l_vx : JV := (JR.asD (<- JR.call l_physics "velocity_2" #[l_first, (JV.bool true)]))
    let mut l_vy : JV := (JR.asD (<- JR.call l_physics "velocity_2" #[l_first, (JV.bool false)]))
    let mut l_otherX : JV := (JR.asD (<- JR.call l_physics "velocity_2" #[l_second, (JV.bool true)]))
    let mut l_otherY : JV := (JR.asD (<- JR.call l_physics "velocity_2" #[l_second, (JV.bool false)]))
    if JR.truth (<- JR.call l_action "equals_1" #[(JV.str "Absorbus::AreGoingNearer")]) then
        return (<- JR.gt (<- JR.add (<- JR.mul l_dx ((<- JR.sub l_vx l_otherX))) (<- JR.mul l_dy ((<- JR.sub l_vy l_otherY)))) (JV.double 0.0))
    let mut l_diameter : JV := (JR.asD (<- JR.getField (<- JR.getField l_first "gdObject") "width"))
    let mut l_other : JV := (JR.asD (<- JR.getField (<- JR.getField l_second "gdObject") "width"))
    let mut l_reduced : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.mul (JV.double 2.0) (<- JR.callStatic "Math" "hypot_2" #[l_dx, l_dy])) l_diameter)]))
    if JR.truth (<- JR.cor (<- JR.ge l_reduced l_other) (do pure (<- JR.le l_diameter (JV.double 0.0)))) then
        return (JV.bool false)
    let mut l_original : JV := (JR.asD (<- JR.mul l_diameter l_diameter))
    let mut l_transferred : JV := (JR.asD (<- JR.sub (<- JR.mul l_other l_other) (<- JR.mul l_reduced l_reduced)))
    let mut l_total : JV := (JR.asD (<- JR.add l_original l_transferred))
    let _ := (<- JR.callStatic "GDAbsorbus" "resize_3" #[l_physics, l_first, (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.callStatic "Math" "sqrt_1" #[l_total])]))])
    let _ := (<- JR.callStatic "GDAbsorbus" "resize_3" #[l_physics, l_second, (JR.toI (<- JR.callStatic "Math" "round_1" #[l_reduced]))])
    let _ := (<- JR.call l_physics "velocity_3" #[l_first, (<- JR.div ((<- JR.add (<- JR.mul l_vx l_original) (<- JR.mul l_otherX l_transferred))) l_total), (<- JR.div ((<- JR.add (<- JR.mul l_vy l_original) (<- JR.mul l_otherY l_transferred))) l_total)])
    return (JV.bool true)


def m_center_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.sub (<- JR.add (<- JR.call l_layer "getXP_0" #[]) l_x) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[])), (<- JR.sub (<- JR.add (<- JR.call l_layer "getYP_0" #[]) l_y) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[])), (<- JR.call l_layer "getZP_0" #[])])
    let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
    pure JV.null


def m_resize_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_physics : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asI (JR.arg jargs 2))
    let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
    let mut l_x : JV := (JR.asI (<- JR.call l_anyType "CenterX_0" #[]))
    let mut l_y : JV := (JR.asI (<- JR.call l_anyType "CenterY_0" #[]))
    JR.setField l_anyType "scaleX" (JR.castLike (<- JR.getField l_anyType "scaleX") (<- JR.mul (<- JR.getField l_anyType "scaleX") (<- JR.div (JR.toF l_size) (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.getField l_anyType "width")]))))
    JR.setField l_anyType "scaleY" (JR.castLike (<- JR.getField l_anyType "scaleY") (<- JR.mul (<- JR.getField l_anyType "scaleY") (<- JR.div (JR.toF l_size) (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.getField l_anyType "height")]))))
    let _ := (<- JR.call l_anyType "updateSize_2" #[l_size, l_size])
    let _ := (<- JR.call l_layer "updateSize_0" #[])
    let _ := (<- JR.call l_layer "setScalable_0" #[])
    let _ := (<- JR.callStatic "GDAbsorbus" "center_3" #[l_layer, l_x, l_y])
    let _ := (<- JR.call l_physics "resizeCircle_2" #[l_layer, l_size])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDAbsorbus",
    javaName := "org.allbinary.game.canvas.GDAbsorbus",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("REFERENCE_DIAMETER", (JR.asF (JV.float 124.0)))],
    methods := #[
        ("selected_4", #["ArrayList", "GDGameLayerArr", "int", "boolean"], true, m_selected_4), 
        ("execute_5", #["GDInstruction", "String", "GDGameLayerArr", "int", "int"], true, m_execute_5), 
        ("center_3", #["GDGameLayer", "int", "int"], true, m_center_3), 
        ("resize_3", #["GDPhysicsWorld", "GDGameLayer", "int"], true, m_resize_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDAbsorbus


