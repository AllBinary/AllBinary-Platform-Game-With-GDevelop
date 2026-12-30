-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDVideoTimeline

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDVideoTimeline" "EMPTY" (<- JR.new "GDVideoTimeline" #[(JV.int 0), (JV.int 1), (JV.int 1), (JV.bool false), (JV.int 0)])
    pure JV.null


def m_toggleRequested_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_down : JV := (JR.arg jargs 0)
    let mut l_edge : JV := (<- JR.cand (<- JR.cand l_down (do pure (JR.not (<- JR.getField this "toggleHeld")))) (do pure (<- JR.gt (<- JR.getField this "frames") (JV.int 0))))
    if JR.truth l_edge then
        JR.setField this "playingAtToggle" (<- JR.getField this "playing")
        pure ()
    JR.setField this "toggleHeld" (<- JR.cand l_down (do pure (<- JR.gt (<- JR.getField this "frames") (JV.int 0))))
    return l_edge


def m_play_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "frames") (JV.int 0)) then
        return JV.null
    if JR.truth (<- JR.ge (<- JR.getField this "time") (<- JR.call this "duration_0" #[])) then
        JR.setField this "time" (JR.asD (JV.double 0.0))
        pure ()
    JR.setField this "playing" (JV.bool true)
    pure JV.null


def m_pause_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "playing" (JV.bool false)
    pure JV.null


def m_playing_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "playing")


def m_wasPlaying_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "playingAtToggle")


def m_looping_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "loop")


def m_muted_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "muted")


def m_loop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_enabled : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.getField this "frames") (JV.int 0)) then
        JR.setField this "loop" l_enabled
        pure ()
    pure JV.null


def m_mute_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_enabled : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.getField this "frames") (JV.int 0)) then
        JR.setField this "muted" l_enabled
        pure ()
    pure JV.null


def m_volume_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.gt (<- JR.getField this "frames") (JV.int 0)) then
        JR.setField this "volume" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 100), l_value])]))
        pure ()
    pure JV.null


def m_volume_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "volume"))


def m_duration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.div (JR.toD (<- JR.getField this "frames")) (<- JR.getField this "rate")))


def m_time_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "time"))


def m_seek_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "frames") (JV.int 0)) (do pure (JR.not (<- JR.callStatic "Double" "isNaN_1" #[l_seconds])))) then
        JR.setField this "time" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(<- JR.call this "duration_0" #[]), l_seconds])]))
        pure ()
    pure JV.null


def m_advance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_milliseconds : JV := (JR.asJ (JR.arg jargs 0))
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "playing")) (do pure (<- JR.le l_milliseconds (JV.long 0)))) then
        return JV.null
    JR.setField this "time" (JR.castLike (<- JR.getField this "time") (<- JR.add (<- JR.getField this "time") (<- JR.mul (JR.toD l_milliseconds) (JV.double 0.001))))
    if JR.truth (<- JR.ge (<- JR.getField this "time") (<- JR.call this "duration_0" #[])) then
        if JR.truth (<- JR.getField this "loop") then
            JR.setField this "time" (JR.castLike (<- JR.getField this "time") (<- JR.rem (<- JR.getField this "time") (<- JR.call this "duration_0" #[])))
            pure ()
        else
            JR.setField this "time" (JR.asD (<- JR.call this "duration_0" #[]))
            JR.setField this "playing" (JV.bool false)
            pure ()
        pure ()
    pure JV.null


def m_frame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "frames") (JV.int 1)), (JR.toI ((<- JR.mul (<- JR.getField this "time") (<- JR.getField this "rate"))))])]))


def m_strip_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.div (<- JR.call this "frame_0" #[]) (<- JR.getField this "stripSize")))


def m_offset_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.rem (<- JR.call this "frame_0" #[]) (<- JR.getField this "stripSize")))


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frames : JV := (JR.asI (JR.arg jargs 0))
    let mut l_stripSize : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rate : JV := (JR.asD (JR.arg jargs 2))
    let mut l_loop : JV := (JR.arg jargs 3)
    let mut l_volume : JV := (JR.asD (JR.arg jargs 4))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.lt l_frames (JV.int 0)) (do pure (<- JR.lt l_stripSize (JV.int 1)))) (do pure (JR.not ((<- JR.gt l_rate (JV.double 0.0)))))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Invalid video dimensions")])
    JR.setField this "frames" (JR.asI l_frames)
    JR.setField this "stripSize" (JR.asI l_stripSize)
    JR.setField this "rate" (JR.asD l_rate)
    JR.setField this "loop" l_loop
    JR.setField this "volume" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 100), l_volume])]))
    pure this

initialize JR.registerClass {
    name := "GDVideoTimeline",
    javaName := "org.allbinary.game.layout.GDVideoTimeline",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("frames", (JV.int 0)), ("stripSize", (JV.int 0)), ("rate", (JV.double 0.0)), ("time", (JV.double 0.0)), ("playing", (JV.bool false)), ("loop", (JV.bool false)), ("muted", (JV.bool false)), ("toggleHeld", (JV.bool false)), ("playingAtToggle", (JV.bool false)), ("volume", (JV.double 0.0))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("toggleRequested_1", #["boolean"], false, m_toggleRequested_1), 
        ("play_0", #[], false, m_play_0), 
        ("pause_0", #[], false, m_pause_0), 
        ("playing_0", #[], false, m_playing_0), 
        ("wasPlaying_0", #[], false, m_wasPlaying_0), 
        ("looping_0", #[], false, m_looping_0), 
        ("muted_0", #[], false, m_muted_0), 
        ("loop_1", #["boolean"], false, m_loop_1), 
        ("mute_1", #["boolean"], false, m_mute_1), 
        ("volume_1", #["double"], false, m_volume_1), 
        ("volume_0", #[], false, m_volume_0), 
        ("duration_0", #[], false, m_duration_0), 
        ("time_0", #[], false, m_time_0), 
        ("seek_1", #["double"], false, m_seek_1), 
        ("advance_1", #["long"], false, m_advance_1), 
        ("frame_0", #[], false, m_frame_0), 
        ("strip_0", #[], false, m_strip_0), 
        ("offset_0", #[], false, m_offset_0), 
        ("jinit_5", #["int", "int", "double", "boolean", "double"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDVideoTimeline


