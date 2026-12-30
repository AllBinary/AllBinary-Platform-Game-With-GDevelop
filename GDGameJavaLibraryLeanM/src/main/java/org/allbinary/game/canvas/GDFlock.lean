-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDFlock

def jfields (this : JV) : JM JV := do
    JR.setField this "flock" (<- JR.new "WeakHashMap" #[])
    JR.setField this "stepped" (<- JR.new "IdentityHashMap" #[])
    JR.setField this "birds" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_bird_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "flock") "containsKey_1" #[l_layer])) then
        let mut l_bird : JV := (<- JR.new "GDFlock_Bird" #[])
        JR.setField l_bird "x" (<- JR.call l_layer "getXP_0" #[])
        JR.setField l_bird "y" (<- JR.call l_layer "getYP_0" #[])
        let _ := (<- JR.call (<- JR.getField this "flock") "put_2" #[l_layer, l_bird])
        pure ()
    return (<- JR.call (<- JR.getField this "flock") "get_1" #[l_layer])


def m_set_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.asD (JR.arg jargs 2))
    let mut l_bird : JV := (<- JR.call this "bird_1" #[l_layer])
    JR.setField l_bird "changed" (JR.castLike (<- JR.getField l_bird "changed") (<- JR.bor (<- JR.getField l_bird "changed") (<- JR.callStatic "GDFlock" "settingMask_1" #[l_key])))
    let _ := (<- JR.callStatic "GDFlock" "apply_3" #[l_bird, l_key, l_value])
    pure JV.null


def m_settingMask_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let jsw0 : JV := l_key
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "MaxSpeed")] then
            jfall0 := true
            return (JR.asI (JV.int 1))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "MaxAcceleration")] then
            jfall0 := true
            return (JR.asI (JV.int 2))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "AlignmentWeight")] then
            jfall0 := true
            return (JR.asI (JV.int 4))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "SeparationWeight")] then
            jfall0 := true
            return (JR.asI (JV.int 8))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "CohesionWeight")] then
            jfall0 := true
            return (JR.asI (JV.int 16))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "AlignmentRadius")] then
            jfall0 := true
            return (JR.asI (JV.int 32))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "SeparationRadius")] then
            jfall0 := true
            return (JR.asI (JV.int 64))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "CohesionRadius")] then
            jfall0 := true
            return (JR.asI (JV.int 128))
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "MaxSpeed"), (JV.str "MaxAcceleration"), (JV.str "AlignmentWeight"), (JV.str "SeparationWeight"), (JV.str "CohesionWeight"), (JV.str "AlignmentRadius"), (JV.str "SeparationRadius"), (JV.str "CohesionRadius")]) then
            jfall0 := true
            return (JR.asI (JV.int 0))
        break
    pure JV.null


def m_needsConfiguration_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.not (<- JR.getField (<- JR.call this "bird_1" #[l_layer]) "configured"))


def m_initial_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.asD (JR.arg jargs 2))
    let mut l_bird : JV := (<- JR.call this "bird_1" #[l_layer])
    if JR.truth (<- JR.eq ((<- JR.band (<- JR.getField l_bird "changed") (<- JR.callStatic "GDFlock" "settingMask_1" #[l_key]))) (JV.int 0)) then
        let _ := (<- JR.callStatic "GDFlock" "apply_3" #[l_bird, l_key, l_value])
        pure ()
    pure JV.null


def m_apply_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bird : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.asD (JR.arg jargs 2))
    let jsw1 : JV := l_key
    let mut jfall1 := false
    repeat
        if jfall1 || JR.caseOf jsw1 #[(JV.str "MaxSpeed")] then
            jfall1 := true
            JR.setField l_bird "speed" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "MaxAcceleration")] then
            jfall1 := true
            JR.setField l_bird "acceleration" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "AlignmentWeight")] then
            jfall1 := true
            JR.setField l_bird "alignment" l_value
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SeparationWeight")] then
            jfall1 := true
            JR.setField l_bird "separation" l_value
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "CohesionWeight")] then
            jfall1 := true
            JR.setField l_bird "cohesion" l_value
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "AlignmentRadius")] then
            jfall1 := true
            JR.setField l_bird "alignmentRadius" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SeparationRadius")] then
            jfall1 := true
            JR.setField l_bird "separationRadius" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
            break
        if jfall1 || JR.caseOf jsw1 #[(JV.str "CohesionRadius")] then
            jfall1 := true
            JR.setField l_bird "cohesionRadius" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
            break
        break
    pure JV.null


def m_seek_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.arg jargs 1)
    let mut l_weight : JV := (JR.asD (JR.arg jargs 2))
    let _ := (<- JR.call this "seek_4" #[l_layer, (<- JR.call (<- JR.getField l_target "gdObject") "CenterX_0" #[]), (<- JR.call (<- JR.getField l_target "gdObject") "CenterY_0" #[]), l_weight])
    pure JV.null


def m_seek_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_weight : JV := (JR.asD (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.call this "bird_1" #[l_layer]) "point_3" #[(<- JR.sub l_x (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[]))), (<- JR.sub l_y (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[]))), l_weight])
    pure JV.null


def m_avoid_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_radius : JV := (JR.asD (JR.arg jargs 3))
    let mut l_weight : JV := (JR.asD (JR.arg jargs 4))
    let mut l_bird : JV := (<- JR.call this "bird_1" #[l_layer])
    let mut l_speed : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.getField l_bird "vx"), (<- JR.getField l_bird "vy")]))
    if JR.truth (<- JR.cor (<- JR.eq l_speed (JV.double 0.0)) (do pure (<- JR.le l_radius (JV.double 0.0)))) then
        return JV.null
    let mut l_dx : JV := (JR.asD (<- JR.sub l_x (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[]))))
    let mut l_dy : JV := (JR.asD (<- JR.sub l_y (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[]))))
    let mut l_distance : JV := (JR.asD (<- JR.div ((<- JR.sub (<- JR.mul (<- JR.getField l_bird "vy") l_dx) (<- JR.mul (<- JR.getField l_bird "vx") l_dy))) l_speed))
    if JR.truth (<- JR.cand (<- JR.gt l_distance (JV.double 0.0)) (do pure (<- JR.lt l_distance l_radius))) then
        let _ := (<- JR.call l_bird "point_3" #[(JR.neg l_dy), l_dx, l_weight])
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.lt l_distance (JV.double 0.0)) (do pure (<- JR.gt l_distance (JR.neg l_radius)))) then
            let _ := (<- JR.call l_bird "point_3" #[l_dy, (JR.neg l_dx), l_weight])
            pure ()
    pure JV.null


def m_step_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 2))
    let mut l_rotate : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "stepped") "containsKey_1" #[l_layers]) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "stepped") "get_1" #[l_layers]) (JR.toD l_frame)))) then
        return JV.null
    let _ := (<- JR.call (<- JR.getField this "stepped") "put_2" #[l_layers, l_frame])
    let mut l_size : JV := (JR.asI (<- JR.call l_layers "size_0" #[]))
    if JR.truth (<- JR.lt (<- JR.alen (<- JR.getField this "birds")) l_size) then
        JR.setField this "birds" (<- JR.newArray "L" 1 #[l_size])
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            let mut l_bird : JV := (<- JR.call this "bird_1" #[l_layer])
            if JR.truth (<- JR.ne (<- JR.call l_layer "getXP_0" #[]) (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_bird "x")])) then
                JR.setField l_bird "x" (<- JR.call l_layer "getXP_0" #[])
                pure ()
            if JR.truth (<- JR.ne (<- JR.call l_layer "getYP_0" #[]) (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_bird "y")])) then
                JR.setField l_bird "y" (<- JR.call l_layer "getYP_0" #[])
                pure ()
            JR.setField l_bird "rotate" l_rotate
            JR.setField l_bird "configured" (JV.bool true)
            JR.aset (<- JR.getField this "birds") l_i l_bird
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "birds") l_i) "steer_2" #[(<- JR.getField this "birds"), l_size])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let mut l_seconds : JV := (JR.asD (<- JR.mul (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_elapsed]) (JV.double 0.001)))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "birds") l_i) "move_2" #[(<- JR.call l_layers "get_1" #[l_i]), l_seconds])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "flock") "remove_1" #[l_layer])
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "flock") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "stepped") "clear_0" #[])
    JR.setField this "birds" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDFlock",
    javaName := "org.allbinary.game.canvas.GDFlock",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("flock", JV.null), ("stepped", JV.null), ("birds", JV.null)],
    statics := #[],
    methods := #[
        ("bird_1", #["GDGameLayer"], false, m_bird_1), 
        ("set_3", #["GDGameLayer", "String", "double"], false, m_set_3), 
        ("settingMask_1", #["String"], true, m_settingMask_1), 
        ("needsConfiguration_1", #["GDGameLayer"], false, m_needsConfiguration_1), 
        ("initial_3", #["GDGameLayer", "String", "double"], false, m_initial_3), 
        ("apply_3", #["Bird", "String", "double"], true, m_apply_3), 
        ("seek_3", #["GDGameLayer", "GDGameLayer", "double"], false, m_seek_3), 
        ("seek_4", #["GDGameLayer", "double", "double", "double"], false, m_seek_4), 
        ("avoid_5", #["GDGameLayer", "double", "double", "double", "double"], false, m_avoid_5), 
        ("step_4", #["BasicArrayList", "long", "long", "boolean"], false, m_step_4), 
        ("remove_1", #["GDGameLayer"], false, m_remove_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDFlock


namespace jclass_GDFlock_Bird

def jfields (this : JV) : JM JV := do
    JR.setField this "speed" (JR.asD (JV.double 360.0))
    JR.setField this "acceleration" (JR.asD (JV.double 360.0))
    JR.setField this "cohesion" (JR.asD (JV.double 1.0))
    JR.setField this "separation" (JR.asD (JV.double 10.0))
    JR.setField this "alignment" (JR.asD (JV.double 1.0))
    JR.setField this "cohesionRadius" (JR.asD (JV.double 64.0))
    JR.setField this "separationRadius" (JR.asD (JV.double 32.0))
    JR.setField this "alignmentRadius" (JR.asD (JV.double 48.0))
    JR.setField this "rotate" (JV.bool true)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_point_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asD (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asD (JR.arg jargs 1))
    let mut l_weight : JV := (JR.asD (JR.arg jargs 2))
    let mut l_length : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[l_dx, l_dy]))
    if JR.truth (<- JR.gt l_length (JV.double 0.0)) then
        JR.setField this "requestX" (JR.castLike (<- JR.getField this "requestX") (<- JR.add (<- JR.getField this "requestX") (<- JR.div (<- JR.mul l_weight l_dx) l_length)))
        JR.setField this "requestY" (JR.castLike (<- JR.getField this "requestY") (<- JR.add (<- JR.getField this "requestY") (<- JR.div (<- JR.mul l_weight l_dy) l_length)))
        pure ()
    pure JV.null


def m_steer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_neighbors : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (JR.arg jargs 1))
    let mut l_separateX : JV := (JR.asD (JV.double 0.0))
    let mut l_separateY : JV := (JR.asD (JV.double 0.0))
    let mut l_alignX : JV := (JR.asD (JV.double 0.0))
    let mut l_alignY : JV := (JR.asD (JV.double 0.0))
    let mut l_gatherX : JV := (JR.asD (JV.double 0.0))
    let mut l_gatherY : JV := (JR.asD (JV.double 0.0))
    let mut l_close : JV := (JR.asD (<- JR.mul (<- JR.getField this "separationRadius") (<- JR.getField this "separationRadius")))
    let mut l_parallel : JV := (JR.asD (<- JR.mul (<- JR.getField this "alignmentRadius") (<- JR.getField this "alignmentRadius")))
    let mut l_gather : JV := (JR.asD (<- JR.mul (<- JR.getField this "cohesionRadius") (<- JR.getField this "cohesionRadius")))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.inc l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_other : JV := (<- JR.aget l_neighbors l_i)
            if JR.truth (<- JR.eq l_other this) then
                continue
            let mut l_dx : JV := (JR.asD (<- JR.sub (<- JR.getField l_other "x") (<- JR.getField this "x")))
            let mut l_dy : JV := (JR.asD (<- JR.sub (<- JR.getField l_other "y") (<- JR.getField this "y")))
            let mut l_distance : JV := (JR.asD (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)))
            if JR.truth (<- JR.cand (<- JR.lt l_distance l_close) (do pure (<- JR.gt l_distance (JV.double 0.0)))) then
                l_separateX := (JR.castLike l_separateX (<- JR.sub l_separateX (<- JR.div l_dx l_distance)))
                l_separateY := (JR.castLike l_separateY (<- JR.sub l_separateY (<- JR.div l_dy l_distance)))
                pure ()
            if JR.truth (<- JR.lt l_distance l_parallel) then
                l_alignX := (JR.castLike l_alignX (<- JR.add l_alignX (<- JR.getField l_other "vx")))
                l_alignY := (JR.castLike l_alignY (<- JR.add l_alignY (<- JR.getField l_other "vy")))
                pure ()
            if JR.truth (<- JR.lt l_distance l_gather) then
                l_gatherX := (JR.castLike l_gatherX (<- JR.add l_gatherX l_dx))
                l_gatherY := (JR.castLike l_gatherY (<- JR.add l_gatherY l_dy))
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call this "point_3" #[l_separateX, l_separateY, (<- JR.getField this "separation")])
    let _ := (<- JR.call this "point_3" #[l_alignX, l_alignY, (<- JR.getField this "alignment")])
    let _ := (<- JR.call this "point_3" #[l_gatherX, l_gatherY, (<- JR.getField this "cohesion")])
    let mut l_desired : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.getField this "requestX"), (<- JR.getField this "requestY")]))
    let mut l_factor : JV := (JR.asD (<- JR.cond (<- JR.gt l_desired (JV.double 0.0)) (do pure (<- JR.div (<- JR.getField this "speed") l_desired)) (do pure (JV.int 0))))
    JR.setField this "ax" (JR.asD (<- JR.sub (<- JR.mul (<- JR.getField this "requestX") l_factor) (<- JR.getField this "vx")))
    JR.setField this "ay" (JR.asD (<- JR.sub (<- JR.mul (<- JR.getField this "requestY") l_factor) (<- JR.getField this "vy")))
    let mut l_length : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.getField this "ax"), (<- JR.getField this "ay")]))
    if JR.truth (<- JR.gt l_length (<- JR.getField this "acceleration")) then
        JR.setField this "ax" (JR.castLike (<- JR.getField this "ax") (<- JR.mul (<- JR.getField this "ax") (<- JR.div (<- JR.getField this "acceleration") l_length)))
        JR.setField this "ay" (JR.castLike (<- JR.getField this "ay") (<- JR.mul (<- JR.getField this "ay") (<- JR.div (<- JR.getField this "acceleration") l_length)))
        pure ()
    JR.setField this "requestX" (JR.asD (JV.double 0.0))
    JR.setField this "requestY" (JR.asD (JV.double 0.0))
    pure JV.null


def m_move_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 1))
    let mut l_oldX : JV := (JR.asD (<- JR.getField this "vx"))
    let mut l_oldY : JV := (JR.asD (<- JR.getField this "vy"))
    JR.setField this "vx" (JR.castLike (<- JR.getField this "vx") (<- JR.add (<- JR.getField this "vx") (<- JR.mul (<- JR.getField this "ax") l_seconds)))
    JR.setField this "vy" (JR.castLike (<- JR.getField this "vy") (<- JR.add (<- JR.getField this "vy") (<- JR.mul (<- JR.getField this "ay") l_seconds)))
    let mut l_length : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.getField this "vx"), (<- JR.getField this "vy")]))
    if JR.truth (<- JR.gt l_length (<- JR.getField this "speed")) then
        JR.setField this "vx" (JR.castLike (<- JR.getField this "vx") (<- JR.mul (<- JR.getField this "vx") (<- JR.div (<- JR.getField this "speed") l_length)))
        JR.setField this "vy" (JR.castLike (<- JR.getField this "vy") (<- JR.mul (<- JR.getField this "vy") (<- JR.div (<- JR.getField this "speed") l_length)))
        pure ()
    JR.setField this "x" (JR.castLike (<- JR.getField this "x") (<- JR.add (<- JR.getField this "x") (<- JR.mul (<- JR.mul ((<- JR.add l_oldX (<- JR.getField this "vx"))) l_seconds) (JV.double 0.5))))
    JR.setField this "y" (JR.castLike (<- JR.getField this "y") (<- JR.add (<- JR.getField this "y") (<- JR.mul (<- JR.mul ((<- JR.add l_oldY (<- JR.getField this "vy"))) l_seconds) (JV.double 0.5))))
    let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
    let _ := (<- JR.call l_anyType "setX_1" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField this "x")]))])
    let _ := (<- JR.call l_anyType "setY_1" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField this "y")]))])
    if JR.truth (<- JR.cand (<- JR.getField this "rotate") (do pure (<- JR.gt l_length (JV.double 0.0)))) then
        let mut l_heading : JV := (JR.asS (JR.toS (<- JR.callStatic "Math" "floorMod_2" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.getField this "vy"), (<- JR.getField this "vx")])])])), (JV.int 360)])))
        if JR.truth (<- JR.gt (<- JR.alen (<- JR.getField l_layer "worldImage")) (JV.int 0)) then
            let _ := (<- JR.call l_anyType "setAngle_1" #[l_heading])
            pure ()
        else
            let _ := (<- JR.call l_anyType "setAngle_2" #[l_heading, l_layer])
            pure ()
        pure ()
    let _ := (<- JR.call l_layer "updatePosition_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDFlock_Bird",
    javaName := "org.allbinary.game.canvas.GDFlock$Bird",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("x", (JV.double 0.0)), ("y", (JV.double 0.0)), ("vx", (JV.double 0.0)), ("vy", (JV.double 0.0)), ("ax", (JV.double 0.0)), ("ay", (JV.double 0.0)), ("requestX", (JV.double 0.0)), ("requestY", (JV.double 0.0)), ("speed", (JV.double 0.0)), ("acceleration", (JV.double 0.0)), ("cohesion", (JV.double 0.0)), ("separation", (JV.double 0.0)), ("alignment", (JV.double 0.0)), ("cohesionRadius", (JV.double 0.0)), ("separationRadius", (JV.double 0.0)), ("alignmentRadius", (JV.double 0.0)), ("rotate", (JV.bool false)), ("configured", (JV.bool false)), ("changed", (JV.int 0))],
    statics := #[],
    methods := #[
        ("point_3", #["double", "double", "double"], false, m_point_3), 
        ("steer_2", #["BirdArr", "int"], false, m_steer_2), 
        ("move_2", #["GDGameLayer", "double"], false, m_move_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDFlock_Bird


