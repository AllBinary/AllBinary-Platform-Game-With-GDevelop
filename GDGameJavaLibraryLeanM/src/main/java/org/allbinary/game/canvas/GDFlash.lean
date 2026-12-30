-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDFlash

def jfields (this : JV) : JM JV := do
    JR.setField this "effect" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_running_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "running")


def m_period_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "halfPeriod"))


def m_period_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "halfPeriod" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.double 0.001), l_seconds]))
    pure JV.null


def m_start_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 2))
    let mut l_tint : JV := (JR.arg jargs 3)
    let mut l_target : JV := (JR.asD (JR.arg jargs 4))
    let mut l_effect : JV := (JR.arg jargs 5)
    if JR.truth (<- JR.cand (<- JR.getField this "running") (do pure (JR.not (<- JR.call (<- JR.getField this "effect") "equals_1" #[l_effect])))) then
        let _ := (<- JR.call this "stop_2" #[l_layer, l_state])
        pure ()
    if JR.truth (JR.not (<- JR.getField this "running")) then
        JR.setField this "color" (<- JR.getField (<- JR.getField l_layer "gdObject") "basicColor")
        JR.setField this "opacity" (JR.asF (<- JR.getField (<- JR.getField l_layer "gdObject") "opacity"))
        JR.setField this "original" (<- JR.cond (<- JR.call (<- JR.getField this "kind") "equals_1" #[(JV.str "FlashEffect")]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- (do let jmap := (<- JR.call l_state "effects_1" #[l_layer]); let ja : Array JV := #[l_effect, (JV.str "false")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])) (do pure (<- JR.call l_layer "isVisible_0" #[])))
        JR.setField this "running" (JV.bool true)
        JR.setField this "elapsed" (JR.asJ (JV.long 0))
        pure ()
    JR.setField this "tint" l_tint
    JR.setField this "effect" l_effect
    JR.setField this "target" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), l_target])]))
    JR.setField this "duration" (JR.asJ (<- JR.cond (<- JR.gt l_seconds (JV.double 0.0)) (do pure (<- JR.add (<- JR.getField this "elapsed") (<- JR.callStatic "Math" "max_2" #[(JV.long 1), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_seconds (JV.double 1000.0))])]))) (do pure (JV.int 0))))
    let _ := (<- JR.call this "step_3" #[l_layer, l_state, (JV.int 0)])
    pure JV.null


def m_stop_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.getField this "running") then
        JR.setField this "running" (JV.bool false)
        let _ := (<- JR.call this "apply_4" #[l_layer, l_state, (JV.bool false), (JV.int 0)])
        pure ()
    pure JV.null


def m_step_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_delta : JV := (JR.asJ (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.getField this "running")) then
        return JV.null
    JR.setField this "elapsed" (JR.castLike (<- JR.getField this "elapsed") (<- JR.add (<- JR.getField this "elapsed") l_delta))
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "duration") (JV.long 0)) (do pure (<- JR.ge (<- JR.getField this "elapsed") (<- JR.getField this "duration")))) then
        let _ := (<- JR.call this "stop_2" #[l_layer, l_state])
        return JV.null
    let mut l_phase : JV := (JR.asD (<- JR.rem (<- JR.div (<- JR.getField this "elapsed") (<- JR.callStatic "Math" "max_2" #[(JV.double 1.0), (<- JR.mul (JV.double 1000.0) (<- JR.getField this "halfPeriod"))])) (JV.int 2)))
    let mut l_t : JV := (JR.asD (<- JR.cond (<- JR.le l_phase (JV.double 1.0)) (do pure l_phase) (do pure (<- JR.sub (JV.double 2.0) l_phase))))
    let mut l_ease : JV := (JR.asD (<- JR.cond (<- JR.lt l_t (JV.double 0.5)) (do pure (<- JR.mul (<- JR.mul (<- JR.mul (JV.double 4.0) l_t) l_t) l_t)) (do pure (<- JR.sub (JV.double 1.0) (<- JR.mul (<- JR.mul (<- JR.mul (JV.double 4.0) ((<- JR.sub (JV.double 1.0) l_t))) ((<- JR.sub (JV.double 1.0) l_t))) ((<- JR.sub (JV.double 1.0) l_t)))))))
    let _ := (<- JR.call this "apply_4" #[l_layer, l_state, (<- JR.lt l_phase (JV.double 1.0)), l_ease])
    pure JV.null


def m_apply_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_on : JV := (JR.arg jargs 2)
    let mut l_ease : JV := (JR.asD (JR.arg jargs 3))
    let jsw0 : JV := (<- JR.getField this "kind")
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Flash")] then
            jfall0 := true
            let _ := (<- JR.call l_layer "setVisible_1" #[(<- JR.ne l_on (<- JR.getField this "original"))])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "FlashColor")] then
            jfall0 := true
            JR.setField (<- JR.getField l_layer "gdObject") "basicColor" (<- JR.cond l_on (do pure (<- JR.getField this "tint")) (do pure (<- JR.getField this "color")))
            let _ := (<- JR.call l_layer "setBasicColor_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "basicColor")])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "FlashOpacity")] then
            jfall0 := true
            JR.setField (<- JR.getField l_layer "gdObject") "opacity" (JR.toF ((<- JR.add (JR.toD (<- JR.getField this "opacity")) (<- JR.mul ((<- JR.sub (<- JR.getField this "target") (JR.toD (<- JR.getField this "opacity")))) l_ease))))
            let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "FlashEffect")] then
            jfall0 := true
            let _ := (<- JR.call (<- JR.call l_state "effects_1" #[l_layer]) "put_2" #[(<- JR.getField this "effect"), (<- JR.callStatic "Boolean" "toString_1" #[(<- JR.ne l_on (<- JR.getField this "original"))])])
            break
        break
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_kind : JV := (JR.arg jargs 0)
    let mut l_period : JV := (JR.asD (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "kind" l_kind
    JR.setField this "halfPeriod" (JR.asD l_period)
    pure this

initialize JR.registerClass {
    name := "GDFlash",
    javaName := "org.allbinary.game.canvas.GDFlash",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("kind", JV.null), ("halfPeriod", (JV.double 0.0)), ("elapsed", (JV.long 0)), ("duration", (JV.long 0)), ("running", (JV.bool false)), ("original", (JV.bool false)), ("opacity", (JV.float 0.0)), ("target", (JV.double 0.0)), ("color", JV.null), ("tint", JV.null), ("effect", JV.null)],
    statics := #[],
    methods := #[
        ("running_0", #[], false, m_running_0), 
        ("period_0", #[], false, m_period_0), 
        ("period_1", #["double"], false, m_period_1), 
        ("start_6", #["GDGameLayer", "GDInstructionState", "double", "BasicColor", "double", "String"], false, m_start_6), 
        ("stop_2", #["GDGameLayer", "GDInstructionState"], false, m_stop_2), 
        ("step_3", #["GDGameLayer", "GDInstructionState", "long"], false, m_step_3), 
        ("apply_4", #["GDGameLayer", "GDInstructionState", "boolean", "double"], false, m_apply_4), 
        ("jinit_2", #["String", "double"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDFlash


