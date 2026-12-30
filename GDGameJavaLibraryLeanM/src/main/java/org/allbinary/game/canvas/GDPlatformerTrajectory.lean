-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPlatformerTrajectory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_jumpY_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_time : JV := (JR.asD (JR.arg jargs 0))
    let mut l_sustain : JV := (JR.asD (JR.arg jargs 1))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 2))
    let mut l_gravity : JV := (JR.asD (JR.arg jargs 3))
    let mut l_maxFall : JV := (JR.asD (JR.arg jargs 4))
    if JR.truth (<- JR.le l_gravity (JV.double 0.0)) then
        return (JR.asD (<- JR.mul (JR.neg l_speed) l_time))
    let mut l_fallTime : JV := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_time, (<- JR.div l_maxFall l_gravity)]))
    let mut l_falling : JV := (JR.asD (<- JR.add (<- JR.div (<- JR.mul (<- JR.mul l_gravity l_fallTime) l_fallTime) (JV.double 2.0)) (<- JR.mul l_maxFall ((<- JR.sub l_time l_fallTime)))))
    let mut l_held : JV := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_time, l_sustain]))
    let mut l_decay : JV := (JR.asD (<- JR.callStatic "Math" "min_2" #[(<- JR.sub l_time l_held), (<- JR.div l_speed l_gravity)]))
    return (JR.asD (<- JR.add (<- JR.sub l_falling (<- JR.mul l_speed ((<- JR.add l_held l_decay)))) (<- JR.div (<- JR.mul (<- JR.mul l_gravity l_decay) l_decay) (JV.double 2.0))))


def m_peakTime_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sustain : JV := (JR.asD (JR.arg jargs 0))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 1))
    let mut l_gravity : JV := (JR.asD (JR.arg jargs 2))
    let mut l_maxFall : JV := (JR.asD (JR.arg jargs 3))
    if JR.truth (<- JR.le l_gravity (JV.double 0.0)) then
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.le l_speed (<- JR.callStatic "Math" "min_2" #[l_maxFall, (<- JR.mul l_gravity l_sustain)])) then
        return (JR.asD (<- JR.div l_speed l_gravity))
    let mut l_peak : JV := (JR.asD (<- JR.div ((<- JR.add l_sustain (<- JR.div l_speed l_gravity))) (JV.double 2.0)))
    if JR.truth (<- JR.le l_peak (<- JR.div l_maxFall l_gravity)) then
        return (JR.asD l_peak)
    return (JR.asD (<- JR.add l_sustain (<- JR.div ((<- JR.sub l_speed l_maxFall)) l_gravity)))


def m_speedForHeight_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_height : JV := (JR.asD (JR.arg jargs 0))
    let mut l_sustain : JV := (JR.asD (JR.arg jargs 1))
    let mut l_gravity : JV := (JR.asD (JR.arg jargs 2))
    let mut l_maxFall : JV := (JR.asD (JR.arg jargs 3))
    if JR.truth (<- JR.le l_gravity (JV.double 0.0)) then
        return (JR.asD (JV.double 0.0))
    let mut l_energy : JV := (JR.asD (<- JR.mul (<- JR.mul (JV.int 2) (<- JR.callStatic "Math" "abs_1" #[l_height])) l_gravity))
    let mut l_heldSpeed : JV := (JR.asD (<- JR.callStatic "Math" "sqrt_1" #[l_energy]))
    let mut l_change : JV := (JR.asD (<- JR.mul l_gravity l_sustain))
    if JR.truth (<- JR.le l_heldSpeed (<- JR.callStatic "Math" "min_2" #[l_change, l_maxFall])) then
        return (JR.asD l_heldSpeed)
    let mut l_common : JV := (JR.asD (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.mul (JV.double 2.0) ((<- JR.add (<- JR.mul l_change l_change) l_energy)))]))
    if JR.truth (<- JR.le l_common (<- JR.mul (JV.double 2.0) l_maxFall)) then
        return (JR.asD (<- JR.sub l_common l_change))
    return (JR.asD (<- JR.add (<- JR.sub l_maxFall l_change) (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.add (<- JR.mul l_change l_change) l_energy) (<- JR.mul l_maxFall l_maxFall))])])))


def m_crossingTime_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_y : JV := (JR.asD (JR.arg jargs 0))
    let mut l_descending : JV := (JR.arg jargs 1)
    let mut l_sustain : JV := (JR.asD (JR.arg jargs 2))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 3))
    let mut l_gravity : JV := (JR.asD (JR.arg jargs 4))
    let mut l_maxFall : JV := (JR.asD (JR.arg jargs 5))
    if JR.truth (<- JR.cor (<- JR.le l_gravity (JV.double 0.0)) (do pure (<- JR.le l_maxFall (JV.double 0.0)))) then
        return (JR.asD (JV.double 0.0))
    let mut l_peak : JV := (JR.asD (<- JR.callStatic "GDPlatformerTrajectory" "peakTime_4" #[l_sustain, l_speed, l_gravity, l_maxFall]))
    if JR.truth (<- JR.le l_y (<- JR.callStatic "GDPlatformerTrajectory" "jumpY_5" #[l_peak, l_sustain, l_speed, l_gravity, l_maxFall])) then
        return (JR.asD l_peak)
    if JR.truth (<- JR.cand (JR.not l_descending) (do pure (<- JR.ge l_y (JV.double 0.0)))) then
        return (JR.asD (JV.double 0.0))
    let mut l_left : JV := (JR.asD (<- JR.cond l_descending (do pure l_peak) (do pure (JV.int 0))))
    let mut l_right : JV := (JR.asD (<- JR.cond l_descending (do pure (<- JR.callStatic "Math" "max_2" #[(<- JR.add l_sustain (<- JR.div l_speed l_gravity)), (<- JR.div l_maxFall l_gravity)])) (do pure l_peak)))
    if JR.truth l_descending then
        let mut l_terminalY : JV := (JR.asD (<- JR.callStatic "GDPlatformerTrajectory" "jumpY_5" #[l_right, l_sustain, l_speed, l_gravity, l_maxFall]))
        if JR.truth (<- JR.ge l_y l_terminalY) then
            return (JR.asD (<- JR.add l_right (<- JR.div ((<- JR.sub l_y l_terminalY)) l_maxFall)))
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (JV.int 48))) then break
            let mut l_middle : JV := (JR.asD (<- JR.div ((<- JR.add l_left l_right)) (JV.double 2.0)))
            if JR.truth (<- JR.eq ((<- JR.lt (<- JR.callStatic "GDPlatformerTrajectory" "jumpY_5" #[l_middle, l_sustain, l_speed, l_gravity, l_maxFall]) l_y)) l_descending) then
                l_left := (JR.asD l_middle)
                pure ()
            else
                l_right := (JR.asD l_middle)
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (JR.asD (<- JR.div ((<- JR.add l_left l_right)) (JV.double 2.0)))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPlatformerTrajectory",
    javaName := "org.allbinary.game.canvas.GDPlatformerTrajectory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jumpY_5", #["double", "double", "double", "double", "double"], true, m_jumpY_5), 
        ("peakTime_4", #["double", "double", "double", "double"], true, m_peakTime_4), 
        ("speedForHeight_4", #["double", "double", "double", "double"], true, m_speedForHeight_4), 
        ("crossingTime_6", #["double", "boolean", "double", "double", "double", "double"], true, m_crossingTime_6), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPlatformerTrajectory


