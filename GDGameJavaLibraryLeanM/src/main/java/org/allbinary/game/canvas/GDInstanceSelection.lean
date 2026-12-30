-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDInstanceSelection

def jfields (this : JV) : JM JV := do
    JR.setField this "members" (<- JR.new "IdentityHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "members") "clear_0" #[])
    pure JV.null


def m_include_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "members") "put_2" #[l_layer, (JV.bool true)])
    pure JV.null


def m_includes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call (<- JR.getField this "members") "get_1" #[l_layer])])


def m_consider_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "members") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "members") "put_2" #[l_layer, (JV.bool false)])
        pure ()
    pure JV.null


def m_restrict_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    if true then
        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call l_layers "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_i (JV.int 0))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.call (JV.bool false) "equals_1" #[(<- JR.call (<- JR.getField this "members") "get_1" #[l_layer])]) then
                let _ := (<- JR.call l_layers "remove_1" #[l_i])
                pure ()
            l_i := (JR.dec l_i)
            pure ()
        pure ()
    pure JV.null


def m_choose_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_random : JV := (JR.arg jargs 1)
    let mut l_live : JV := (JR.asI (JV.int 0))
    for jeach0 in (<- JR.elements l_layers) do
        let mut l_layer : JV := jeach0
        let _ := (<- JR.call this "consider_1" #[l_layer])
        if JR.truth (JR.not (<- JR.call l_layer "isDestroyed_0" #[])) then
            l_live := (JR.inc l_live)
            pure ()
        pure ()
    if JR.truth (<- JR.eq l_live (JV.int 0)) then
        return (JV.bool false)
    let mut l_index : JV := (JR.asI (<- JR.call l_random "nextInt_1" #[l_live]))
    for jeach1 in (<- JR.elements l_layers) do
        let mut l_layer : JV := jeach1
        let jtemp1 : JV := l_index
        l_index := (JR.dec jtemp1)
        if JR.truth (<- JR.cand (JR.not (<- JR.call l_layer "isDestroyed_0" #[])) (do pure (<- JR.eq jtemp1 (JV.int 0)))) then
            let _ := (<- JR.call this "include_1" #[l_layer])
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_facing_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_subjects : JV := (JR.arg jargs 0)
    let mut l_targets : JV := (JR.arg jargs 1)
    let mut l_tolerance : JV := (JR.asD (JR.arg jargs 2))
    let mut l_inverted : JV := (JR.arg jargs 3)
    let mut l_matched : JV := (JV.bool false)
    if JR.truth (JR.not l_inverted) then
        for jeach2 in (<- JR.elements l_targets) do
            let mut l_layer : JV := jeach2
            let _ := (<- JR.call this "consider_1" #[l_layer])
            pure ()
        pure ()
    for jeach3 in (<- JR.elements l_subjects) do
        let mut l_first : JV := jeach3
        let _ := (<- JR.call this "consider_1" #[l_first])
        if JR.truth (<- JR.call l_first "isDestroyed_0" #[]) then
            continue
        let mut l_subject : JV := (<- JR.getField l_first "gdObject")
        let mut l_x : JV := (JR.asD (<- JR.add (JR.toD (<- JR.call l_subject "X_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_subject "width")) (JV.double 0.5))))
        let mut l_y : JV := (JR.asD (<- JR.add (JR.toD (<- JR.call l_subject "Y_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_subject "height")) (JV.double 0.5))))
        let mut l_any : JV := (JV.bool false)
        for jeach4 in (<- JR.elements l_targets) do
            let mut l_second : JV := jeach4
            if JR.truth (<- JR.cor (<- JR.eq l_first l_second) (do pure (<- JR.call l_second "isDestroyed_0" #[]))) then
                continue
            let mut l_target : JV := (<- JR.getField l_second "gdObject")
            let mut l_dx : JV := (JR.asD (<- JR.sub (<- JR.add (JR.toD (<- JR.call l_target "X_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_target "width")) (JV.double 0.5))) l_x))
            let mut l_dy : JV := (JR.asD (<- JR.sub (<- JR.add (JR.toD (<- JR.call l_target "Y_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_target "height")) (JV.double 0.5))) l_y))
            let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_dy, l_dx])]))
            let mut l_delta : JV := (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub (JR.toD (<- JR.call l_subject "Angle_0" #[])) l_angle), (JV.double 360.0)]))
            if JR.truth (<- JR.le (<- JR.callStatic "Math" "abs_1" #[l_delta]) (<- JR.mul l_tolerance (JV.double 0.5))) then
                l_any := (JV.bool true)
                if JR.truth (JR.not l_inverted) then
                    let _ := (<- JR.call this "include_1" #[l_second])
                    pure ()
                pure ()
            pure ()
        if JR.truth (<- JR.ne l_any l_inverted) then
            let _ := (<- JR.call this "include_1" #[l_first])
            l_matched := (JV.bool true)
            pure ()
        pure ()
    return l_matched


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDInstanceSelection",
    javaName := "org.allbinary.game.canvas.GDInstanceSelection",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("members", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("include_1", #["GDGameLayer"], false, m_include_1), 
        ("includes_1", #["GDGameLayer"], false, m_includes_1), 
        ("consider_1", #["GDGameLayer"], false, m_consider_1), 
        ("restrict_1", #["ArrayList"], false, m_restrict_1), 
        ("choose_2", #["ArrayList", "Random"], false, m_choose_2), 
        ("facing_4", #["ArrayList", "ArrayList", "double", "boolean"], false, m_facing_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstanceSelection


