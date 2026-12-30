// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class()]
}

// class GDGlobals

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "extensionNodes", jr.new("HashMap", []))
    jr.set_field(this, "implicitStructureStrings", jr.new("HashMap", []))
    jr.set_field(this, "highScoresTitle", jr.JStr(""))
    jr.set_field(this, "highScoresNameArray", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "highScoresLongArray", jr.new_array("J", 1, [jr.JInt(0)]))
    jr.set_field(this, "masterVolume", jr.as_d(jr.JDouble(100.0)))
    jr.set_field(this, "pendingSoundPositions", jr.new("HashMap", []))
    jr.set_field(this, "songShare", jr.as_i(jr.JInt(100)))
    jr.set_field(this, "soundShare", jr.as_i(jr.JInt(100)))
    jr.set_field(this, "songVolumes", jr.new("HashMap", []))
    jr.set_field(this, "soundChannels", jr.new("HashMap", []))
    jr.set_field(this, "musicChannels", jr.new("HashMap", []))
    jr.set_field(this, "loadedSounds", jr.new("HashSet", []))
    jr.set_field(this, "extensionSounds", jr.new("HashMap", []))
    jr.set_field(this, "extraChannels", jr.new("HashMap", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "groupFactory", jr.call_static("GroupFactory", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__registerextensionnode(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_node] = jargs
        case jr.truth(jr.ne(l_node, jr.JNull)) {
            True -> {
            jr.call(jr.get_field(this, "extensionNodes"), "put_2", [l_name, l_node])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m3__extensionnode(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_registry] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "extensionNodes"), "containsKey_1", [l_name])) {
            True -> {
            jr.ret(jr.call(jr.get_field(this, "extensionNodes"), "get_1", [l_name]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(jr.call(jr.call(l_registry, "getClass_0", []), "getField_1", [l_name]), "get_1", [l_registry]))
        jr.JNull
    })
}

fn c1_m15__positionsound(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_x, l_y, l_z] = jargs
    let l_index = jr.as_i(l_index)
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_z = jr.as_d(l_z)
    jr.method(fn() {
            let l_sound = jr.call(jr.get_field(this, "soundChannels"), "get_1", [l_index])
            case jr.truth(jr.eq(l_sound, jr.JNull)) {
            True -> {
            jr.call(jr.get_field(this, "pendingSoundPositions"), "put_2", [l_index, jr.array_of("D", [l_x, l_y, l_z])])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(l_sound, "spatial", jr.JBool(True))
            jr.set_field(l_sound, "x", l_x)
            jr.set_field(l_sound, "y", l_y)
            jr.set_field(l_sound, "z", l_z)
            jr.call(l_sound, "setVolume_1", [jr.get_field(l_sound, "volume")])
        jr.JNull
    })
}

fn c1_m16__movelistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_z] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_z = jr.as_d(l_z)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "listenerX"), l_x)) { True -> jr.eq(jr.get_field(this, "listenerY"), l_y) False -> jr.JBool(False) }) { True -> jr.eq(jr.get_field(this, "listenerZ"), l_z) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "listenerX", jr.as_d(l_x))
            jr.set_field(this, "listenerY", jr.as_d(l_y))
            jr.set_field(this, "listenerZ", jr.as_d(l_z))
            jr.for_each_simple(jr.call(jr.get_field(this, "soundChannels"), "values_0", []), fn(l_sound) { {
            case jr.truth(jr.get_field(l_sound, "spatial")) {
                True -> {
                jr.call(l_sound, "setVolume_1", [jr.get_field(l_sound, "volume")])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        jr.JNull
    })
}

fn c1_m17__mastervolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "masterVolume"))
}

fn c1_m21__setplaybackvolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_requested] = jargs
    let l_requested = jr.as_i(l_requested)
        let l_share = jr.as_i(case jr.truth(jr.call(jr.get_field(this, "songVolumes"), "containsKey_1", [l_player])) { True -> jr.get_field(this, "songShare") False -> jr.get_field(this, "soundShare") })
        let l_level = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.div(jr.mul(jr.to_d(l_requested), jr.get_field(this, "masterVolume")), jr.JDouble(100.0)), jr.to_d(l_share)), jr.JDouble(100.0))])))
        jr.call(l_player, "setVolume_2", [l_level, l_level])
    jr.JNull
}

fn c1_m22__setsongvolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_requested] = jargs
    let l_requested = jr.as_i(l_requested)
        jr.call(jr.get_field(this, "songVolumes"), "put_2", [l_player, l_requested])
        jr.call(this, "setPlaybackVolume_2", [l_player, l_requested])
    jr.JNull
}

fn c1_m23__songlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_requested] = jargs
    let l_requested = jr.as_i(l_requested)
    jr.as_i(jr.div(jr.mul(l_requested, jr.get_field(this, "songShare")), jr.JInt(100)))
}

fn c1_m24__setvolumeshares(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_song_share, l_sound_share] = jargs
    let l_song_share = jr.as_i(l_song_share)
    let l_sound_share = jr.as_i(l_sound_share)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "songShare"), l_song_share)) { True -> jr.eq(jr.get_field(this, "soundShare"), l_sound_share) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "songShare", jr.as_i(l_song_share))
            jr.set_field(this, "soundShare", jr.as_i(l_sound_share))
            jr.for_each_simple(jr.call(jr.get_field(this, "songVolumes"), "keySet_0", []), fn(l_player) { {
            jr.call(this, "setPlaybackVolume_2", [l_player, jr.call(jr.get_field(this, "songVolumes"), "get_1", [l_player])])
            Nil
        } })
            jr.for_each_simple(jr.call(jr.get_field(this, "soundChannels"), "values_0", []), fn(l_channel) { {
            jr.call(l_channel, "setVolume_1", [jr.get_field(l_channel, "volume")])
            Nil
        } })
            jr.for_each_simple(jr.call(jr.get_field(this, "musicChannels"), "values_0", []), fn(l_channel) { {
            jr.call(l_channel, "setVolume_1", [jr.get_field(l_channel, "volume")])
            Nil
        } })
        jr.JNull
    })
}

fn c1_m25__setmastervolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
        jr.set_field(this, "masterVolume", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(100), l_value])])))
        jr.for_each_simple(jr.call(jr.get_field(this, "soundChannels"), "values_0", []), fn(l_channel) { {
            jr.call(l_channel, "setVolume_1", [jr.get_field(l_channel, "volume")])
            Nil
        } })
        jr.for_each_simple(jr.call(jr.get_field(this, "musicChannels"), "values_0", []), fn(l_channel) { {
            jr.call(l_channel, "setVolume_1", [jr.get_field(l_channel, "volume")])
            Nil
        } })
    jr.JNull
}

fn c1_m30__playextensionsound(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.call(this, "playExtensionSound_2", [l_name, jr.JInt(100)])
    jr.JNull
}

fn c1_m31__playextensionsound(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_volume] = jargs
    let l_volume = jr.as_i(l_volume)
        case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(l_name, "endsWith_1", [jr.JStr(".wav")]))) { True -> jr.JBool(True) False -> jr.call(l_name, "contains_1", [jr.JStr("/")]) }) { True -> jr.JBool(True) False -> jr.call(l_name, "contains_1", [jr.JStr("\\")]) }) { True -> jr.JBool(True) False -> jr.call(l_name, "contains_1", [jr.JStr("..")]) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Expected a packaged WAV resource")]))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.not(jr.call(jr.get_field(this, "extensionSounds"), "containsKey_1", [l_name]))) {
            True -> {
            jr.call(jr.get_field(this, "extensionSounds"), "put_2", [l_name, jr.new("GDExtensionSound", [l_name])])
            Nil
        }
            False -> Nil
        }
        let l_player = jr.call(this, "prepareAudio_1", [jr.call(jr.get_field(this, "extensionSounds"), "get_1", [l_name])])
        jr.call(this, "setPlaybackVolume_2", [l_player, l_volume])
        jr.call(l_player, "start_0", [])
    jr.JNull
}

fn c1_m32__prepareaudio(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sound] = jargs
        jr.call(jr.get_field(this, "loadedSounds"), "add_1", [l_sound])
        case jr.truth(jr.eq(jr.call(l_sound, "getPlayerP_0", []), jr.get_static("NoPlayer", "NO_PLAYER"))) {
            True -> {
            jr.call(l_sound, "init_0", [])
            Nil
        }
            False -> Nil
        }
    jr.call(l_sound, "getPlayerP_0", [])
}

fn c1_m33__includeloadedaudio(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sounds] = jargs
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_sounds, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "loadedSounds"), "add_1", [jr.call(l_sounds, "get_1", [jr.get(l_i)])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m34__unloadallaudio(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_channels] = jargs
        jr.for_each_simple(jr.new("HashSet", [jr.get_field(this, "loadedSounds")]), fn(l_sound) { {
            jr.call(this, "unloadAudio_1", [l_sound])
            Nil
        } })
        jr.call(jr.get_field(this, "musicChannels"), "clear_0", [])
        jr.call(jr.get_field(this, "pendingSoundPositions"), "clear_0", [])
        jr.call(jr.get_field(this, "soundChannels"), "clear_0", [])
        jr.call(jr.get_field(this, "extraChannels"), "clear_0", [])
        jr.for_each_simple(l_channels, fn(l_list) { {
            case jr.truth(jr.ne(l_list, jr.JNull)) {
                True -> {
                jr.call(l_list, "clear_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
    jr.JNull
}

fn c1_m35__unloadaudio(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sound] = jargs
    jr.method(fn() {
            jr.call(jr.get_field(this, "loadedSounds"), "remove_1", [l_sound])
            case jr.truth(jr.eq(jr.call(l_sound, "getPlayerP_0", []), jr.get_static("NoPlayer", "NO_PLAYER"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_player = jr.call(l_sound, "getPlayerP_0", [])
            jr.call(jr.call(jr.get_field(this, "soundChannels"), "values_0", []), "removeIf_1", [jr.new_with("GDGlobals$1", this, [#("jc_player", l_player)], [])])
            jr.call(jr.call(jr.get_field(this, "musicChannels"), "values_0", []), "removeIf_1", [jr.new_with("GDGlobals$2", this, [#("jc_player", l_player)], [])])
            jr.call(jr.get_field(this, "songVolumes"), "remove_1", [l_player])
            jr.call(l_player, "stop_0", [])
            jr.call(l_player, "deallocate_0", [])
            jr.call(l_player, "close_0", [])
            jr.call(l_sound, "setPlayerP_1", [jr.get_static("NoPlayer", "NO_PLAYER")])
        jr.JNull
    })
}

fn c1_m36__musicpaused(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        let l_music = jr.call(jr.get_field(this, "musicChannels"), "get_1", [l_index])
    case jr.truth(jr.ne(l_music, jr.JNull)) { True -> jr.get_field(l_music, "paused") False -> jr.JBool(False) }
}

fn c1_m37__musicplaying(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        let l_music = jr.call(jr.get_field(this, "musicChannels"), "get_1", [l_index])
    case jr.truth(case jr.truth(jr.ne(l_music, jr.JNull)) { True -> jr.not(jr.get_field(l_music, "paused")) False -> jr.JBool(False) }) { True -> jr.eq(jr.call(jr.get_field(l_music, "player"), "getState_0", []), jr.get_static("Player", "STARTED")) False -> jr.JBool(False) }
}

fn c1_m38__soundpaused(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        let l_channel = jr.call(jr.get_field(this, "soundChannels"), "get_1", [l_index])
    case jr.truth(jr.ne(l_channel, jr.JNull)) { True -> jr.get_field(l_channel, "paused") False -> jr.JBool(False) }
}

fn c1_m39__soundstopped(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_channel = jr.call(jr.get_field(this, "soundChannels"), "get_1", [l_index])
            case jr.truth(jr.eq(l_channel, jr.JNull)) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(l_channel, "paused")) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_state = jr.as_i(jr.call(jr.get_field(l_channel, "player"), "getState_0", []))
            jr.ret(case jr.truth(jr.eq(l_state, jr.get_static("Player", "PREFETCHED"))) { True -> jr.JBool(True) False -> jr.eq(l_state, jr.get_static("Player", "CLOSED")) })
        jr.JNull
    })
}

fn c1_m41__channelindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expression, l_argument] = jargs
        let l_objects = jr.array_of("L", [jr.JStr(""), l_argument])
        jr.call(l_expression, "processExtensionParams_4", [l_objects, jr.new_array("I", 1, [jr.JInt(2)]), jr.new_array("J", 1, [jr.JInt(2)]), jr.new_array("F", 1, [jr.JInt(2)])])
    jr.as_i(jr.call(jr.call(l_expression, "getReturnValue_0", []), "intValue_0", []))
}

fn c1_m42__channellist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_channels, l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.lt(l_index, jr.alen(l_channels)) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.aget(l_channels, l_index))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(l_index, jr.JInt(0))) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Negative channel "), l_index)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "extraChannels"), "containsKey_1", [l_index]))) {
            True -> {
            jr.call(jr.get_field(this, "extraChannels"), "put_2", [l_index, jr.new("BasicArrayListD", [])])
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(jr.get_field(this, "extraChannels"), "get_1", [l_index]))
        jr.JNull
    })
}

fn c1_m43__stopsoundchannel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        let l_channel = jr.call(jr.get_field(this, "soundChannels"), "remove_1", [l_index])
        case jr.truth(jr.ne(l_channel, jr.JNull)) {
            True -> {
            jr.call(jr.get_field(l_channel, "player"), "stop_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m44__stopmusicchannel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        let l_channel = jr.call(jr.get_field(this, "musicChannels"), "remove_1", [l_index])
        case jr.truth(jr.ne(l_channel, jr.JNull)) {
            True -> {
            jr.call(jr.get_field(l_channel, "player"), "stop_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m45__pitch(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_channel] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_channel, jr.JNull)) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(1.0)))
            Nil
        }
            False -> Nil
        }
            let l_control = jr.call(jr.get_field(l_channel, "player"), "getControl_1", [jr.JStr("RateControl")])
            case jr.truth(jr.instance_of(l_control, "RateControl")) {
            True -> {
            jr.ret(jr.as_d(jr.div(jr.to_d(jr.call(l_control, "getRate_0", [])), jr.JDouble(100000.0))))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.JDouble(1.0)))
        jr.JNull
    })
}

fn c1_m46__applypitch(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_pitch] = jargs
    let l_pitch = jr.as_d(l_pitch)
        let l_control = jr.call(l_player, "getControl_1", [jr.JStr("RateControl")])
        case jr.truth(jr.instance_of(l_control, "RateControl")) {
            True -> {
            jr.call(l_control, "setRate_1", [jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.call_static("Math", "max_2", [jr.JDouble(0.5), jr.call_static("Math", "min_2", [jr.JInt(4), l_pitch])]), jr.JInt(100000))]))])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m47__tracksound(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_player, l_volume] = jargs
    let l_index = jr.as_i(l_index)
    let l_volume = jr.as_i(l_volume)
        jr.call(jr.get_field(this, "soundChannels"), "put_2", [l_index, jr.new_with("GDGlobals$Channel", this, [], [l_player, l_volume])])
        let l_pending = jr.call(jr.get_field(this, "pendingSoundPositions"), "remove_1", [l_index])
        case jr.truth(jr.ne(l_pending, jr.JNull)) {
            True -> {
            jr.call(this, "positionSound_4", [l_index, jr.aget(l_pending, jr.JInt(0)), jr.aget(l_pending, jr.JInt(1)), jr.aget(l_pending, jr.JInt(2))])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m48__trackmusic(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_player, l_volume] = jargs
    let l_index = jr.as_i(l_index)
    let l_volume = jr.as_i(l_volume)
        jr.call(jr.get_field(this, "songVolumes"), "put_2", [l_player, l_volume])
        jr.call(jr.get_field(this, "musicChannels"), "put_2", [l_index, jr.new_with("GDGlobals$Channel", this, [], [l_player, l_volume])])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGlobals",
        "org.allbinary.game.canvas.GDGlobals",
        "Object",
        [],
        False,
        [#("extensionNodes", jr.JNull), #("implicitStructureStrings", jr.JNull), #("selectedLeaderboardIndex", jr.JInt(0)), #("highScoresTitle", jr.JNull), #("highScoresNameArray", jr.JNull), #("highScoresLongArray", jr.JNull), #("masterVolume", jr.JDouble(0.0)), #("listenerX", jr.JDouble(0.0)), #("listenerY", jr.JDouble(0.0)), #("listenerZ", jr.JDouble(0.0)), #("pendingSoundPositions", jr.JNull), #("songShare", jr.JInt(0)), #("soundShare", jr.JInt(0)), #("songVolumes", jr.JNull), #("soundChannels", jr.JNull), #("musicChannels", jr.JNull), #("loadedSounds", jr.JNull), #("extensionSounds", jr.JNull), #("extraChannels", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("groupFactory", jr.JNull), #("commonStrings", jr.JNull)],
        [],
        [
            jr.Method("registerExtensionNode_2", ["String", "GDNode"], False, c1_m2__registerextensionnode), 
            jr.Method("extensionNode_2", ["String", "Object"], False, c1_m3__extensionnode), 
            jr.Method("positionSound_4", ["int", "double", "double", "double"], False, c1_m15__positionsound), 
            jr.Method("moveListener_3", ["double", "double", "double"], False, c1_m16__movelistener), 
            jr.Method("masterVolume_0", [], False, c1_m17__mastervolume), 
            jr.Method("setPlaybackVolume_2", ["PlayerComposite", "int"], False, c1_m21__setplaybackvolume), 
            jr.Method("setSongVolume_2", ["PlayerComposite", "int"], False, c1_m22__setsongvolume), 
            jr.Method("songLevel_1", ["int"], False, c1_m23__songlevel), 
            jr.Method("setVolumeShares_2", ["int", "int"], False, c1_m24__setvolumeshares), 
            jr.Method("setMasterVolume_1", ["double"], False, c1_m25__setmastervolume), 
            jr.Method("playExtensionSound_1", ["String"], False, c1_m30__playextensionsound), 
            jr.Method("playExtensionSound_2", ["String", "int"], False, c1_m31__playextensionsound), 
            jr.Method("prepareAudio_1", ["Sound"], False, c1_m32__prepareaudio), 
            jr.Method("includeLoadedAudio_1", ["BasicArrayList"], False, c1_m33__includeloadedaudio), 
            jr.Method("unloadAllAudio_1", ["BasicArrayListArr"], False, c1_m34__unloadallaudio), 
            jr.Method("unloadAudio_1", ["Sound"], False, c1_m35__unloadaudio), 
            jr.Method("musicPaused_1", ["int"], False, c1_m36__musicpaused), 
            jr.Method("musicPlaying_1", ["int"], False, c1_m37__musicplaying), 
            jr.Method("soundPaused_1", ["int"], False, c1_m38__soundpaused), 
            jr.Method("soundStopped_1", ["int"], False, c1_m39__soundstopped), 
            jr.Method("channelIndex_2", ["GDNode", "String"], False, c1_m41__channelindex), 
            jr.Method("channelList_2", ["BasicArrayListArr", "int"], False, c1_m42__channellist), 
            jr.Method("stopSoundChannel_1", ["int"], False, c1_m43__stopsoundchannel), 
            jr.Method("stopMusicChannel_1", ["int"], False, c1_m44__stopmusicchannel), 
            jr.Method("pitch_1", ["GDGlobals$Channel"], True, c1_m45__pitch), 
            jr.Method("applyPitch_2", ["PlayerComposite", "double"], True, c1_m46__applypitch), 
            jr.Method("trackSound_3", ["int", "PlayerComposite", "int"], False, c1_m47__tracksound), 
            jr.Method("trackMusic_3", ["int", "PlayerComposite", "int"], False, c1_m48__trackmusic), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDGlobals$Channel

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m9__setvolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_volume] = jargs
    let l_volume = jr.as_i(l_volume)
    jr.method(fn() {
                jr.set_field(this, "volume", jr.as_i(l_volume))
                case jr.truth(jr.not(jr.get_field(this, "spatial"))) {
                True -> {
                jr.call(jr.outer(this, 1), "setPlaybackVolume_2", [jr.get_field(this, "player"), l_volume])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_dx = jr.as_d(jr.sub(jr.get_field(this, "x"), jr.get_field(jr.outer(this, 1), "listenerX")))
                let l_dy = jr.as_d(jr.sub(jr.get_field(this, "y"), jr.get_field(jr.outer(this, 1), "listenerY")))
                let l_dz = jr.as_d(jr.sub(jr.get_field(this, "z"), jr.get_field(jr.outer(this, 1), "listenerZ")))
                let l_distance = jr.as_d(jr.call_static("Math", "sqrt_1", [jr.add(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)), jr.mul(l_dz, l_dz))]))
                let l_horizontal = jr.as_d(jr.call_static("Math", "hypot_2", [l_dx, l_dz]))
                let l_pan = jr.as_d(case jr.truth(jr.eq(l_horizontal, jr.JDouble(0.0))) { True -> jr.JInt(0) False -> jr.div(l_dx, l_horizontal) })
                let l_level = jr.as_d(jr.div(jr.mul(jr.mul(l_volume, jr.get_field(jr.outer(this, 1), "masterVolume")), jr.get_field(jr.outer(this, 1), "soundShare")), jr.mul(jr.JInt(10000), jr.call_static("Math", "max_2", [jr.JInt(1), l_distance]))))
                let l_angle = jr.as_d(jr.div(jr.mul(jr.add(l_pan, jr.JDouble(1.0)), jr.get_static("Math", "PI")), jr.JDouble(4.0)))
                jr.call(jr.get_field(this, "player"), "setVolume_2", [jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_level, jr.call_static("Math", "cos_1", [l_angle]))])), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_level, jr.call_static("Math", "sin_1", [l_angle]))]))])
        jr.JNull
    })
}

fn c2_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_volume] = jargs
    let l_volume = jr.as_i(l_volume)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "player", l_player)
            jr.set_field(this, "volume", jr.as_i(l_volume))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDGlobals$Channel",
        "org.allbinary.game.canvas.GDGlobals$Channel",
        "Object",
        [],
        False,
        [#("jouter", jr.JNull), #("player", jr.JNull), #("volume", jr.JInt(0)), #("volumeFraction", jr.JDouble(0.0)), #("paused", jr.JBool(False)), #("spatial", jr.JBool(False)), #("x", jr.JDouble(0.0)), #("y", jr.JDouble(0.0)), #("z", jr.JDouble(0.0))],
        [],
        [
            jr.Method("setVolume_1", ["int"], False, c2_m9__setvolume), 
            jr.Method("jinit_2", ["PlayerComposite", "int"], False, c2_jinit10)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDGlobals$1

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m1__test(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_channel] = jargs
    jr.eq(jr.get_field(l_channel, "player"), jr.get_field(this, "jc_player"))
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Predicate", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDGlobals$1",
        "org.allbinary.game.canvas.GDGlobals$1",
        "Predicate",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_player", jr.JNull)],
        [],
        [
            jr.Method("test_1", ["GDGlobals$Channel"], False, c3_m1__test), 
            jr.Method("jinit_0", [], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDGlobals$2

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m1__test(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_channel] = jargs
    jr.eq(jr.get_field(l_channel, "player"), jr.get_field(this, "jc_player"))
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Predicate", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDGlobals$2",
        "org.allbinary.game.canvas.GDGlobals$2",
        "Predicate",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_player", jr.JNull)],
        [],
        [
            jr.Method("test_1", ["GDGlobals$Channel"], False, c4_m1__test), 
            jr.Method("jinit_0", [], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

