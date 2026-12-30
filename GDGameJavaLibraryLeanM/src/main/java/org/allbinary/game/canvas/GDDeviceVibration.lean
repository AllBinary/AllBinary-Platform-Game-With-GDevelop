-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDDeviceVibration

def jfields (this : JV) : JM JV := do
    JR.setField this "pattern" (<- JR.getStatic "GDDeviceVibration" "EMPTY")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDDeviceVibration" "output" (<- JR.new "GDDeviceVibration_Output" #[])
    JR.setStatic "GDDeviceVibration" "EMPTY" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null


def m_installPlatform_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_output : JV := (JR.arg jargs 0)
    JR.setStatic "GDDeviceVibration" "output" l_output
    JR.setStatic "GDDeviceVibration" "platformInstalled" (JV.bool true)
    pure JV.null


def m_installDisplay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_output : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.getStatic "GDDeviceVibration" "platformInstalled")) then
        JR.setStatic "GDDeviceVibration" "output" l_output
        pure ()
    pure JV.null


def m_pulseCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "pulseCount"))


def m_lastPulse_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "lastPulse"))


def m_active_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.lt (<- JR.getField this "index") (<- JR.alen (<- JR.getField this "pattern")))


def m_stop_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call this "active_0" #[]) then
        let _ := (<- JR.call (<- JR.getStatic "GDDeviceVibration" "output") "vibrate_1" #[(JV.int 0)])
        pure ()
    JR.setField this "pattern" (<- JR.getStatic "GDDeviceVibration" "EMPTY")
    JR.setField this "index" (JR.asI (JV.int 0))
    JR.setField this "remaining" (JR.asI (JV.int 0))
    pure JV.null


def m_start_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_duration : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call this "stop_0" #[])
    if JR.truth (<- JR.gt l_duration (JV.int 0)) then
        let _ := (<- JR.call this "play_1" #[(<- JR.arrayOf "I" #[l_duration])])
        pure ()
    pure JV.null


def m_startPattern_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let mut l_parts : JV := (<- JR.call l_text "split_2" #[(JV.str ","), (JV.int (-1))])
    let mut l_values : JV := (<- JR.newArray "I" 1 #[(<- JR.alen l_parts)])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_parts))) then break
            try
                JR.aset l_values l_i (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call (<- JR.aget l_parts l_i) "trim_0" #[])])]))
                pure ()
            catch jex0 =>
                if (<- JR.isInstanceOfAny jex0 #["NumberFormatException"]) then
                    let mut l_invalid : JV := jex0
                    return JV.null
                else
                    throw jex0
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call this "stop_0" #[])
    let _ := (<- JR.call this "play_1" #[l_values])
    pure JV.null


def m_play_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    JR.setField this "pattern" l_values
    JR.setField this "remaining" (JR.asI (<- JR.aget l_values (JV.int 0)))
    let _ := (<- JR.call this "advance_2" #[(JV.int 0), (JV.bool true)])
    pure JV.null


def m_advance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 0))
    if JR.truth (<- JR.gt l_elapsed (JV.long 0)) then
        let _ := (<- JR.call this "advance_2" #[l_elapsed, (JV.bool false)])
        pure ()
    pure JV.null


def m_advance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_starting : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call this "active_0" #[])) then
        return JV.null
    let mut l_previous : JV := (JR.asI (<- JR.getField this "index"))
    let mut l_delta : JV := (JR.asJ (<- JR.callStatic "Math" "max_2" #[(JV.long 0), l_elapsed]))
    repeat
        if !(JR.truth (<- JR.cand (<- JR.call this "active_0" #[]) (do pure (<- JR.ge l_delta (JR.toJ (<- JR.getField this "remaining")))))) then break
        l_delta := (JR.castLike l_delta (<- JR.sub l_delta (JR.toJ (<- JR.getField this "remaining"))))
        JR.setField this "index" (JR.inc (<- JR.getField this "index"))
        if JR.truth (<- JR.call this "active_0" #[]) then
            JR.setField this "remaining" (JR.asI (<- JR.aget (<- JR.getField this "pattern") (<- JR.getField this "index")))
            pure ()
        pure ()
    if JR.truth (JR.not (<- JR.call this "active_0" #[])) then
        return JV.null
    JR.setField this "remaining" (JR.castLike (<- JR.getField this "remaining") (<- JR.sub (<- JR.getField this "remaining") (JR.toI l_delta)))
    if JR.truth (<- JR.cand (<- JR.eq ((<- JR.band (<- JR.getField this "index") (JV.int 1))) (JV.int 0)) (do pure ((<- JR.cor (<- JR.ne l_previous (<- JR.getField this "index")) (do pure l_starting))))) then
        JR.setField this "pulseCount" (JR.inc (<- JR.getField this "pulseCount"))
        JR.setField this "lastPulse" (JR.asI (<- JR.aget (<- JR.getField this "pattern") (<- JR.getField this "index")))
        let _ := (<- JR.call (<- JR.getStatic "GDDeviceVibration" "output") "vibrate_1" #[(<- JR.getField this "remaining")])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDDeviceVibration",
    javaName := "org.allbinary.game.canvas.GDDeviceVibration",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("pattern", JV.null), ("index", (JV.int 0)), ("remaining", (JV.int 0)), ("pulseCount", (JV.int 0)), ("lastPulse", (JV.int 0))],
    statics := #[("output", JV.null), ("platformInstalled", (JV.bool false)), ("EMPTY", JV.null)],
    methods := #[
        ("installPlatform_1", #["Output"], true, m_installPlatform_1), 
        ("installDisplay_1", #["Output"], true, m_installDisplay_1), 
        ("pulseCount_0", #[], false, m_pulseCount_0), 
        ("lastPulse_0", #[], false, m_lastPulse_0), 
        ("active_0", #[], false, m_active_0), 
        ("stop_0", #[], false, m_stop_0), 
        ("start_1", #["int"], false, m_start_1), 
        ("startPattern_1", #["String"], false, m_startPattern_1), 
        ("play_1", #["intArr"], false, m_play_1), 
        ("advance_1", #["long"], false, m_advance_1), 
        ("advance_2", #["long", "boolean"], false, m_advance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDDeviceVibration


namespace jclass_GDDeviceVibration_Output

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_vibrate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_milliseconds : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDDeviceVibration_Output",
    javaName := "org.allbinary.game.canvas.GDDeviceVibration$Output",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("vibrate_1", #["int"], false, m_vibrate_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDDeviceVibration_Output


