-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGlobals

def jfields (this : JV) : JM JV := do
    JR.setField this "extensionNodes" (<- JR.new "HashMap" #[])
    JR.setField this "implicitStructureStrings" (<- JR.new "HashMap" #[])
    JR.setField this "highScoresTitle" (JV.str "")
    JR.setField this "highScoresNameArray" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "highScoresLongArray" (<- JR.newArray "J" 1 #[(JV.int 0)])
    JR.setField this "masterVolume" (JR.asD (JV.double 100.0))
    JR.setField this "pendingSoundPositions" (<- JR.new "HashMap" #[])
    JR.setField this "songShare" (JR.asI (JV.int 100))
    JR.setField this "soundShare" (JR.asI (JV.int 100))
    JR.setField this "songVolumes" (<- JR.new "HashMap" #[])
    JR.setField this "soundChannels" (<- JR.new "HashMap" #[])
    JR.setField this "musicChannels" (<- JR.new "HashMap" #[])
    JR.setField this "loadedSounds" (<- JR.new "HashSet" #[])
    JR.setField this "extensionSounds" (<- JR.new "HashMap" #[])
    JR.setField this "extraChannels" (<- JR.new "HashMap" #[])
    JR.setField this "nullUtil" (<- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (<- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "groupFactory" (<- JR.callStatic "GroupFactory" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_registerExtensionNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.ne l_node JV.null) then
        let _ := (<- JR.call (<- JR.getField this "extensionNodes") "put_2" #[l_name, l_node])
        pure ()
    pure JV.null


def m_extensionNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_registry : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "extensionNodes") "containsKey_1" #[l_name]) then
        return (<- JR.call (<- JR.getField this "extensionNodes") "get_1" #[l_name])
    return (<- JR.call (<- JR.call (<- JR.call l_registry "getClass_0" #[]) "getField_1" #[l_name]) "get_1" #[l_registry])


def m_positionSound_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_z : JV := (JR.asD (JR.arg jargs 3))
    let mut l_sound : JV := (<- JR.call (<- JR.getField this "soundChannels") "get_1" #[l_index])
    if JR.truth (<- JR.eq l_sound JV.null) then
        let _ := (<- JR.call (<- JR.getField this "pendingSoundPositions") "put_2" #[l_index, (<- JR.arrayOf "D" #[l_x, l_y, l_z])])
        return JV.null
    JR.setField l_sound "spatial" (JV.bool true)
    JR.setField l_sound "x" l_x
    JR.setField l_sound "y" l_y
    JR.setField l_sound "z" l_z
    let _ := (<- JR.call l_sound "setVolume_1" #[(<- JR.getField l_sound "volume")])
    pure JV.null


def m_moveListener_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let mut l_z : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField this "listenerX") l_x) (do pure (<- JR.eq (<- JR.getField this "listenerY") l_y))) (do pure (<- JR.eq (<- JR.getField this "listenerZ") l_z))) then
        return JV.null
    JR.setField this "listenerX" (JR.asD l_x)
    JR.setField this "listenerY" (JR.asD l_y)
    JR.setField this "listenerZ" (JR.asD l_z)
    for jeach0 in (<- JR.elements (<- JR.call (<- JR.getField this "soundChannels") "values_0" #[])) do
        let mut l_sound : JV := jeach0
        if JR.truth (<- JR.getField l_sound "spatial") then
            let _ := (<- JR.call l_sound "setVolume_1" #[(<- JR.getField l_sound "volume")])
            pure ()
        pure ()
    pure JV.null


def m_masterVolume_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "masterVolume"))


def m_setPlaybackVolume_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.arg jargs 0)
    let mut l_requested : JV := (JR.asI (JR.arg jargs 1))
    let mut l_share : JV := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "songVolumes") "containsKey_1" #[l_player]) (do pure (<- JR.getField this "songShare")) (do pure (<- JR.getField this "soundShare"))))
    let mut l_level : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul (<- JR.div (<- JR.mul (JR.toD l_requested) (<- JR.getField this "masterVolume")) (JV.double 100.0)) (JR.toD l_share)) (JV.double 100.0))])))
    let _ := (<- JR.call l_player "setVolume_2" #[l_level, l_level])
    pure JV.null


def m_setSongVolume_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.arg jargs 0)
    let mut l_requested : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "songVolumes") "put_2" #[l_player, l_requested])
    let _ := (<- JR.call this "setPlaybackVolume_2" #[l_player, l_requested])
    pure JV.null


def m_songLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_requested : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.div (<- JR.mul l_requested (<- JR.getField this "songShare")) (JV.int 100)))


def m_setVolumeShares_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_songShare : JV := (JR.asI (JR.arg jargs 0))
    let mut l_soundShare : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField this "songShare") l_songShare) (do pure (<- JR.eq (<- JR.getField this "soundShare") l_soundShare))) then
        return JV.null
    JR.setField this "songShare" (JR.asI l_songShare)
    JR.setField this "soundShare" (JR.asI l_soundShare)
    for jeach1 in (<- JR.elements (<- JR.call (<- JR.getField this "songVolumes") "keySet_0" #[])) do
        let mut l_player : JV := jeach1
        let _ := (<- JR.call this "setPlaybackVolume_2" #[l_player, (<- JR.call (<- JR.getField this "songVolumes") "get_1" #[l_player])])
        pure ()
    for jeach2 in (<- JR.elements (<- JR.call (<- JR.getField this "soundChannels") "values_0" #[])) do
        let mut l_channel : JV := jeach2
        let _ := (<- JR.call l_channel "setVolume_1" #[(<- JR.getField l_channel "volume")])
        pure ()
    for jeach3 in (<- JR.elements (<- JR.call (<- JR.getField this "musicChannels") "values_0" #[])) do
        let mut l_channel : JV := jeach3
        let _ := (<- JR.call l_channel "setVolume_1" #[(<- JR.getField l_channel "volume")])
        pure ()
    pure JV.null


def m_setMasterVolume_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "masterVolume" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 100), l_value])]))
    for jeach4 in (<- JR.elements (<- JR.call (<- JR.getField this "soundChannels") "values_0" #[])) do
        let mut l_channel : JV := jeach4
        let _ := (<- JR.call l_channel "setVolume_1" #[(<- JR.getField l_channel "volume")])
        pure ()
    for jeach5 in (<- JR.elements (<- JR.call (<- JR.getField this "musicChannels") "values_0" #[])) do
        let mut l_channel : JV := jeach5
        let _ := (<- JR.call l_channel "setVolume_1" #[(<- JR.getField l_channel "volume")])
        pure ()
    pure JV.null


def m_playExtensionSound_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "playExtensionSound_2" #[l_name, (JV.int 100)])
    pure JV.null


def m_playExtensionSound_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_volume : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.call l_name "endsWith_1" #[(JV.str ".wav")])) (do pure (<- JR.call l_name "contains_1" #[(JV.str "/")]))) (do pure (<- JR.call l_name "contains_1" #[(JV.str "\\")]))) (do pure (<- JR.call l_name "contains_1" #[(JV.str "..")]))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Expected a packaged WAV resource")])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "extensionSounds") "containsKey_1" #[l_name])) then
        let _ := (<- JR.call (<- JR.getField this "extensionSounds") "put_2" #[l_name, (<- JR.new "GDExtensionSound" #[l_name])])
        pure ()
    let mut l_player : JV := (<- JR.call this "prepareAudio_1" #[(<- JR.call (<- JR.getField this "extensionSounds") "get_1" #[l_name])])
    let _ := (<- JR.call this "setPlaybackVolume_2" #[l_player, l_volume])
    let _ := (<- JR.call l_player "start_0" #[])
    pure JV.null


def m_prepareAudio_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sound : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "loadedSounds") "add_1" #[l_sound])
    if JR.truth (<- JR.eq (<- JR.call l_sound "getPlayerP_0" #[]) (<- JR.getStatic "NoPlayer" "NO_PLAYER")) then
        let _ := (<- JR.call l_sound "init_0" #[])
        pure ()
    return (<- JR.call l_sound "getPlayerP_0" #[])


def m_includeLoadedAudio_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sounds : JV := (JR.arg jargs 0)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_sounds "size_0" #[]))) then break
            let _ := (<- JR.call (<- JR.getField this "loadedSounds") "add_1" #[(<- JR.call l_sounds "get_1" #[l_i])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_unloadAllAudio_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_channels : JV := (JR.arg jargs 0)
    for jeach6 in (<- JR.elements (<- JR.new "HashSet" #[(<- JR.getField this "loadedSounds")])) do
        let mut l_sound : JV := jeach6
        let _ := (<- JR.call this "unloadAudio_1" #[l_sound])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "musicChannels") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "pendingSoundPositions") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "soundChannels") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "extraChannels") "clear_0" #[])
    for jeach7 in (<- JR.elements l_channels) do
        let mut l_list : JV := jeach7
        if JR.truth (<- JR.ne l_list JV.null) then
            let _ := (<- JR.call l_list "clear_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_unloadAudio_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sound : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "loadedSounds") "remove_1" #[l_sound])
    if JR.truth (<- JR.eq (<- JR.call l_sound "getPlayerP_0" #[]) (<- JR.getStatic "NoPlayer" "NO_PLAYER")) then
        return JV.null
    let mut l_player : JV := (<- JR.call l_sound "getPlayerP_0" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "soundChannels") "values_0" #[]) "removeIf_1" #[(<- JR.newWith "GDGlobals_jAnon1" this #[("jc_player", l_player)] #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "musicChannels") "values_0" #[]) "removeIf_1" #[(<- JR.newWith "GDGlobals_jAnon2" this #[("jc_player", l_player)] #[])])
    let _ := (<- JR.call (<- JR.getField this "songVolumes") "remove_1" #[l_player])
    let _ := (<- JR.call l_player "stop_0" #[])
    let _ := (<- JR.call l_player "deallocate_0" #[])
    let _ := (<- JR.call l_player "close_0" #[])
    let _ := (<- JR.call l_sound "setPlayerP_1" #[(<- JR.getStatic "NoPlayer" "NO_PLAYER")])
    pure JV.null


def m_musicPaused_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_music : JV := (<- JR.call (<- JR.getField this "musicChannels") "get_1" #[l_index])
    return (<- JR.cand (<- JR.ne l_music JV.null) (do pure (<- JR.getField l_music "paused")))


def m_musicPlaying_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_music : JV := (<- JR.call (<- JR.getField this "musicChannels") "get_1" #[l_index])
    return (<- JR.cand (<- JR.cand (<- JR.ne l_music JV.null) (do pure (JR.not (<- JR.getField l_music "paused")))) (do pure (<- JR.eq (<- JR.call (<- JR.getField l_music "player") "getState_0" #[]) (<- JR.getStatic "Player" "STARTED"))))


def m_soundPaused_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_channel : JV := (<- JR.call (<- JR.getField this "soundChannels") "get_1" #[l_index])
    return (<- JR.cand (<- JR.ne l_channel JV.null) (do pure (<- JR.getField l_channel "paused")))


def m_soundStopped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_channel : JV := (<- JR.call (<- JR.getField this "soundChannels") "get_1" #[l_index])
    if JR.truth (<- JR.eq l_channel JV.null) then
        return (JV.bool true)
    if JR.truth (<- JR.getField l_channel "paused") then
        return (JV.bool false)
    let mut l_state : JV := (JR.asI (<- JR.call (<- JR.getField l_channel "player") "getState_0" #[]))
    return (<- JR.cor (<- JR.eq l_state (<- JR.getStatic "Player" "PREFETCHED")) (do pure (<- JR.eq l_state (<- JR.getStatic "Player" "CLOSED"))))


def m_channelIndex_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expression : JV := (JR.arg jargs 0)
    let mut l_argument : JV := (JR.arg jargs 1)
    let mut l_objects : JV := (<- JR.arrayOf "L" #[(JV.str ""), l_argument])
    let _ := (<- JR.call l_expression "processExtensionParams_4" #[l_objects, (<- JR.newArray "I" 1 #[(JV.int 2)]), (<- JR.newArray "J" 1 #[(JV.int 2)]), (<- JR.newArray "F" 1 #[(JV.int 2)])])
    return (JR.asI (<- JR.call ((<- JR.call l_expression "getReturnValue_0" #[])) "intValue_0" #[]))


def m_channelList_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_channels : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.lt l_index (<- JR.alen l_channels)))) then
        return (<- JR.aget l_channels l_index)
    if JR.truth (<- JR.lt l_index (JV.int 0)) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Negative channel ") l_index)])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "extraChannels") "containsKey_1" #[l_index])) then
        let _ := (<- JR.call (<- JR.getField this "extraChannels") "put_2" #[l_index, (<- JR.new "BasicArrayListD" #[])])
        pure ()
    return (<- JR.call (<- JR.getField this "extraChannels") "get_1" #[l_index])


def m_stopSoundChannel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_channel : JV := (<- JR.call (<- JR.getField this "soundChannels") "remove_1" #[l_index])
    if JR.truth (<- JR.ne l_channel JV.null) then
        let _ := (<- JR.call (<- JR.getField l_channel "player") "stop_0" #[])
        pure ()
    pure JV.null


def m_stopMusicChannel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_channel : JV := (<- JR.call (<- JR.getField this "musicChannels") "remove_1" #[l_index])
    if JR.truth (<- JR.ne l_channel JV.null) then
        let _ := (<- JR.call (<- JR.getField l_channel "player") "stop_0" #[])
        pure ()
    pure JV.null


def m_pitch_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_channel : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_channel JV.null) then
        return (JR.asD (JV.double 1.0))
    let mut l_control : JV := (<- JR.call (<- JR.getField l_channel "player") "getControl_1" #[(JV.str "RateControl")])
    if JR.truth (<- JR.instanceOf l_control "RateControl") then
        return (JR.asD (<- JR.div (JR.toD (<- JR.call (l_control) "getRate_0" #[])) (JV.double 100000.0)))
    return (JR.asD (JV.double 1.0))


def m_applyPitch_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.arg jargs 0)
    let mut l_pitch : JV := (JR.asD (JR.arg jargs 1))
    let mut l_control : JV := (<- JR.call l_player "getControl_1" #[(JV.str "RateControl")])
    if JR.truth (<- JR.instanceOf l_control "RateControl") then
        let _ := (<- JR.call (l_control) "setRate_1" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.callStatic "Math" "max_2" #[(JV.double 0.5), (<- JR.callStatic "Math" "min_2" #[(JV.int 4), l_pitch])]) (JV.int 100000))]))])
        pure ()
    pure JV.null


def m_trackSound_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_player : JV := (JR.arg jargs 1)
    let mut l_volume : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "soundChannels") "put_2" #[l_index, (<- JR.newWith "GDGlobals_Channel" this #[] #[l_player, l_volume])])
    let mut l_pending : JV := (<- JR.call (<- JR.getField this "pendingSoundPositions") "remove_1" #[l_index])
    if JR.truth (<- JR.ne l_pending JV.null) then
        let _ := (<- JR.call this "positionSound_4" #[l_index, (<- JR.aget l_pending (JV.int 0)), (<- JR.aget l_pending (JV.int 1)), (<- JR.aget l_pending (JV.int 2))])
        pure ()
    pure JV.null


def m_trackMusic_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_player : JV := (JR.arg jargs 1)
    let mut l_volume : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "songVolumes") "put_2" #[l_player, l_volume])
    let _ := (<- JR.call (<- JR.getField this "musicChannels") "put_2" #[l_index, (<- JR.newWith "GDGlobals_Channel" this #[] #[l_player, l_volume])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGlobals",
    javaName := "org.allbinary.game.canvas.GDGlobals",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("extensionNodes", JV.null), ("implicitStructureStrings", JV.null), ("selectedLeaderboardIndex", (JV.int 0)), ("highScoresTitle", JV.null), ("highScoresNameArray", JV.null), ("highScoresLongArray", JV.null), ("masterVolume", (JV.double 0.0)), ("listenerX", (JV.double 0.0)), ("listenerY", (JV.double 0.0)), ("listenerZ", (JV.double 0.0)), ("pendingSoundPositions", JV.null), ("songShare", (JV.int 0)), ("soundShare", (JV.int 0)), ("songVolumes", JV.null), ("soundChannels", JV.null), ("musicChannels", JV.null), ("loadedSounds", JV.null), ("extensionSounds", JV.null), ("extraChannels", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("groupFactory", JV.null), ("commonStrings", JV.null)],
    statics := #[],
    methods := #[
        ("registerExtensionNode_2", #["String", "GDNode"], false, m_registerExtensionNode_2), 
        ("extensionNode_2", #["String", "Any"], false, m_extensionNode_2), 
        ("positionSound_4", #["int", "double", "double", "double"], false, m_positionSound_4), 
        ("moveListener_3", #["double", "double", "double"], false, m_moveListener_3), 
        ("masterVolume_0", #[], false, m_masterVolume_0), 
        ("setPlaybackVolume_2", #["PlayerComposite", "int"], false, m_setPlaybackVolume_2), 
        ("setSongVolume_2", #["PlayerComposite", "int"], false, m_setSongVolume_2), 
        ("songLevel_1", #["int"], false, m_songLevel_1), 
        ("setVolumeShares_2", #["int", "int"], false, m_setVolumeShares_2), 
        ("setMasterVolume_1", #["double"], false, m_setMasterVolume_1), 
        ("playExtensionSound_1", #["String"], false, m_playExtensionSound_1), 
        ("playExtensionSound_2", #["String", "int"], false, m_playExtensionSound_2), 
        ("prepareAudio_1", #["Sound"], false, m_prepareAudio_1), 
        ("includeLoadedAudio_1", #["BasicArrayList"], false, m_includeLoadedAudio_1), 
        ("unloadAllAudio_1", #["BasicArrayListArr"], false, m_unloadAllAudio_1), 
        ("unloadAudio_1", #["Sound"], false, m_unloadAudio_1), 
        ("musicPaused_1", #["int"], false, m_musicPaused_1), 
        ("musicPlaying_1", #["int"], false, m_musicPlaying_1), 
        ("soundPaused_1", #["int"], false, m_soundPaused_1), 
        ("soundStopped_1", #["int"], false, m_soundStopped_1), 
        ("channelIndex_2", #["GDNode", "String"], false, m_channelIndex_2), 
        ("channelList_2", #["BasicArrayListArr", "int"], false, m_channelList_2), 
        ("stopSoundChannel_1", #["int"], false, m_stopSoundChannel_1), 
        ("stopMusicChannel_1", #["int"], false, m_stopMusicChannel_1), 
        ("pitch_1", #["Channel"], true, m_pitch_1), 
        ("applyPitch_2", #["PlayerComposite", "double"], true, m_applyPitch_2), 
        ("trackSound_3", #["int", "PlayerComposite", "int"], false, m_trackSound_3), 
        ("trackMusic_3", #["int", "PlayerComposite", "int"], false, m_trackMusic_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGlobals


namespace jclass_GDGlobals_Channel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setVolume_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_volume : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "volume" (JR.asI l_volume)
    if JR.truth (JR.not (<- JR.getField this "spatial")) then
        let _ := (<- JR.call (<- JR.outer this 1) "setPlaybackVolume_2" #[(<- JR.getField this "player"), l_volume])
        return JV.null
    let mut l_dx : JV := (JR.asD (<- JR.sub (<- JR.getField this "x") (<- JR.getField (<- JR.outer this 1) "listenerX")))
    let mut l_dy : JV := (JR.asD (<- JR.sub (<- JR.getField this "y") (<- JR.getField (<- JR.outer this 1) "listenerY")))
    let mut l_dz : JV := (JR.asD (<- JR.sub (<- JR.getField this "z") (<- JR.getField (<- JR.outer this 1) "listenerZ")))
    let mut l_distance : JV := (JR.asD (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.add (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)) (<- JR.mul l_dz l_dz))]))
    let mut l_horizontal : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[l_dx, l_dz]))
    let mut l_pan : JV := (JR.asD (<- JR.cond (<- JR.eq l_horizontal (JV.double 0.0)) (do pure (JV.int 0)) (do pure (<- JR.div l_dx l_horizontal))))
    let mut l_level : JV := (JR.asD (<- JR.div (<- JR.mul (<- JR.mul l_volume (<- JR.getField (<- JR.outer this 1) "masterVolume")) (<- JR.getField (<- JR.outer this 1) "soundShare")) ((<- JR.mul (JV.int 10000) (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_distance])))))
    let mut l_angle : JV := (JR.asD (<- JR.div (<- JR.mul ((<- JR.add l_pan (JV.double 1.0))) (<- JR.getStatic "Math" "PI")) (JV.double 4.0)))
    let _ := (<- JR.call (<- JR.getField this "player") "setVolume_2" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_level (<- JR.callStatic "Math" "cos_1" #[l_angle]))])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_level (<- JR.callStatic "Math" "sin_1" #[l_angle]))]))])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.arg jargs 0)
    let mut l_volume : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "player" l_player
    JR.setField this "volume" (JR.asI l_volume)
    pure this

initialize JR.registerClass {
    name := "GDGlobals_Channel",
    javaName := "org.allbinary.game.canvas.GDGlobals$Channel",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("player", JV.null), ("volume", (JV.int 0)), ("volumeFraction", (JV.double 0.0)), ("paused", (JV.bool false)), ("spatial", (JV.bool false)), ("x", (JV.double 0.0)), ("y", (JV.double 0.0)), ("z", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("setVolume_1", #["int"], false, m_setVolume_1), 
        ("jinit_2", #["PlayerComposite", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGlobals_Channel


namespace jclass_GDGlobals_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_test_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_channel : JV := (JR.arg jargs 0)
    return (<- JR.eq (<- JR.getField l_channel "player") (<- JR.getField this "jc_player"))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Predicate" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGlobals_jAnon1",
    javaName := "org.allbinary.game.canvas.GDGlobals$1",
    super := "Predicate",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_player", JV.null)],
    statics := #[],
    methods := #[
        ("test_1", #["Channel"], false, m_test_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGlobals_jAnon1


namespace jclass_GDGlobals_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_test_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_channel : JV := (JR.arg jargs 0)
    return (<- JR.eq (<- JR.getField l_channel "player") (<- JR.getField this "jc_player"))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Predicate" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGlobals_jAnon2",
    javaName := "org.allbinary.game.canvas.GDGlobals$2",
    super := "Predicate",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_player", JV.null)],
    statics := #[],
    methods := #[
        ("test_1", #["Channel"], false, m_test_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGlobals_jAnon2


