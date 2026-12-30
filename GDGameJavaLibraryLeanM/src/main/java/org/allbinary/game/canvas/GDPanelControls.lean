-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPanelControls

def jfields (this : JV) : JM JV := do
    JR.setField this "values" (<- JR.new "WeakHashMap" #[])
    JR.setField this "pending" (<- JR.new "WeakHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_sliders : JV := (JR.arg jargs 1)
    let mut l_min : JV := (JR.asD (JR.arg jargs 2))
    let mut l_max : JV := (JR.asD (JR.arg jargs 3))
    let mut l_step : JV := (JR.asD (JR.arg jargs 4))
    let mut l_initial : JV := (JR.asD (JR.arg jargs 5))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.inc l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_sliders "size_0" #[]))) then break
            let mut l_slider : JV := (<- JR.call l_sliders "get_1" #[l_i])
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "values") "containsKey_1" #[l_slider])) then
                let mut l_range : JV := (<- JR.new "GDPanelControls_Range" #[l_min, l_max, l_step])
                let _ := (<- JR.call (<- JR.getField this "values") "put_2" #[l_slider, l_range])
                let _ := (<- JR.call l_range "assign_2" #[l_slider, (<- JR.cond (<- JR.call (<- JR.getField this "pending") "containsKey_1" #[l_slider]) (do pure (<- JR.call (<- JR.getField this "pending") "remove_1" #[l_slider])) (do pure l_initial))])
                pure ()
            let mut l_range : JV := (<- JR.call (<- JR.getField this "values") "get_1" #[l_slider])
            if JR.truth (JR.not (<- JR.call l_state "enabled_2" #[l_slider, (JV.str "PanelSpriteSlider")])) then
                if JR.truth (<- JR.ne (<- JR.call l_slider "Value_0" #[]) (<- JR.getField l_range "percent")) then
                    let _ := (<- JR.call l_slider "setValue_1" #[(<- JR.getField l_range "percent")])
                    pure ()
                continue
            if JR.truth (<- JR.call l_state "pressing_1" #[l_slider]) then
                let mut l_x : JV := (JR.asI (<- JR.call l_state "pressingX_1" #[l_slider]))
                let mut l_width : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.sub (<- JR.call l_slider "getX2_0" #[]) (<- JR.call l_slider "getXP_0" #[]))]))
                let _ := (<- JR.call l_range "assign_2" #[l_slider, (<- JR.add l_min (<- JR.div (<- JR.mul ((<- JR.sub l_max l_min)) ((<- JR.sub l_x (<- JR.call l_slider "getXP_0" #[])))) l_width))])
                pure ()
            else
                if JR.truth (<- JR.ne (<- JR.call l_slider "Value_0" #[]) (<- JR.getField l_range "percent")) then
                    let _ := (<- JR.call l_range "assign_2" #[l_slider, (<- JR.add l_min (<- JR.div (<- JR.mul ((<- JR.sub l_max l_min)) (JR.toD (<- JR.call l_slider "Value_0" #[]))) (JV.double 100.0)))])
                    pure ()
            pure ()
        pure ()
    pure JV.null


def m_set_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (<- JR.call (<- JR.getField this "values") "containsKey_1" #[l_layer]) then
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "values") "get_1" #[l_layer]) "assign_2" #[l_layer, l_value])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "pending") "put_2" #[l_layer, l_value])
        pure ()
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.cond (<- JR.call (<- JR.getField this "values") "containsKey_1" #[l_layer]) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "values") "get_1" #[l_layer]) "value")) (do pure (<- JR.call l_layer "Value_0" #[]))))


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "values") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "pending") "clear_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPanelControls",
    javaName := "org.allbinary.game.canvas.GDPanelControls",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("values", JV.null), ("pending", JV.null)],
    statics := #[],
    methods := #[
        ("update_6", #["GDInstructionState", "BasicArrayList", "double", "double", "double", "double"], false, m_update_6), 
        ("set_2", #["GDGameLayer", "double"], false, m_set_2), 
        ("get_1", #["GDGameLayer"], false, m_get_1), 
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPanelControls


namespace jclass_GDPanelControls_Range

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_assign_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_input : JV := (JR.asD (JR.arg jargs 1))
    let mut l_normalized : JV := (JR.asD (<- JR.cond (<- JR.gt (<- JR.getField this "step") (JV.double 0.0)) (do pure (<- JR.add (<- JR.getField this "min") (<- JR.mul (<- JR.callStatic "Math" "round_1" #[(<- JR.div ((<- JR.sub l_input (<- JR.getField this "min"))) (<- JR.getField this "step"))]) (<- JR.getField this "step")))) (do pure l_input)))
    JR.setField this "value" (JR.asD (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "min"), (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "max"), l_normalized])]))
    JR.setField this "percent" (JR.asI (<- JR.cond (<- JR.gt (<- JR.getField this "max") (<- JR.getField this "min")) (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul ((<- JR.sub (<- JR.getField this "value") (<- JR.getField this "min"))) (JV.double 100.0)) ((<- JR.sub (<- JR.getField this "max") (<- JR.getField this "min"))))]))) (do pure (JV.int 0))))
    let _ := (<- JR.call l_layer "setValue_1" #[(<- JR.getField this "percent")])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_min : JV := (JR.asD (JR.arg jargs 0))
    let mut l_max : JV := (JR.asD (JR.arg jargs 1))
    let mut l_step : JV := (JR.asD (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "min" (JR.asD l_min)
    JR.setField this "max" (JR.asD l_max)
    JR.setField this "step" (JR.asD l_step)
    pure this

initialize JR.registerClass {
    name := "GDPanelControls_Range",
    javaName := "org.allbinary.game.canvas.GDPanelControls$Range",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("min", (JV.double 0.0)), ("max", (JV.double 0.0)), ("step", (JV.double 0.0)), ("value", (JV.double 0.0)), ("percent", (JV.int 0))],
    statics := #[],
    methods := #[
        ("assign_2", #["GDGameLayer", "double"], false, m_assign_2), 
        ("jinit_3", #["double", "double", "double"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPanelControls_Range


