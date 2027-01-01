/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.HashMap
// jimport java.util.HashSet
// jimport javax.microedition.media.Control
// jimport javax.microedition.media.control.RateControl
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport javax.microedition.media.Player
// jimport org.allbinary.media.audio.CompositeSound
// jimport org.allbinary.media.audio.NoPlayer
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.media.audio.PlayerComposite
// jimport org.allbinary.game.identification.GroupFactory
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.util.ArrayUtil

// jclass GDGlobals extends Object
// jfield GDGlobals extensionNodes implicitStructureStrings selectedLeaderboardIndex highScoresTitle highScoresNameArray highScoresLongArray masterVolume listenerX listenerY listenerZ pendingSoundPositions songShare soundShare songVolumes soundChannels musicChannels loadedSounds extensionSounds extraChannels nullUtil arrayUtil groupFactory commonStrings
// jref GDGlobals extensionNodes implicitStructureStrings highScoresTitle highScoresNameArray highScoresLongArray pendingSoundPositions songVolumes soundChannels musicChannels loadedSounds extensionSounds extraChannels nullUtil arrayUtil groupFactory commonStrings
GDGlobals__sinit: i64 = 0;
GDGlobals__clinit :: proc() -> i64 {
    if GDGlobals__sinit != 0 { return jr_classInitAgain(GDGlobals__sinit, "org.allbinary.game.canvas.GDGlobals"); }
    GDGlobals__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGlobals__sinit = 2; }
    return 0;
}
GDGlobals__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGlobals__uset_extensionNodes(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_implicitStructureStrings(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_highScoresTitle(this, jr_str(""));
    jr_tpop(jfm);
    GDGlobals__uset_highScoresNameArray(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDGlobals__uset_highScoresLongArray(this, jr_newArray(0));
    jr_tpop(jfm);
    GDGlobals__uset_masterVolume(this, jd(100.0));
    jr_tpop(jfm);
    GDGlobals__uset_pendingSoundPositions(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_songShare(this, 100);
    jr_tpop(jfm);
    GDGlobals__uset_soundShare(this, 100);
    jr_tpop(jfm);
    GDGlobals__uset_songVolumes(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_soundChannels(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_musicChannels(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_loadedSounds(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_extensionSounds(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_extraChannels(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_nullUtil(this, NullUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_groupFactory(this, GroupFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGlobals__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGlobals__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGlobals__initFields(this);
}
GDGlobals__new_0 :: proc() -> i64 {
    if GDGlobals__sinit != 1 { GDGlobals__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGlobals, jsize_GDGlobals);
    GDGlobals__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGlobals__m_registerExtensionNode_2 :: proc(this: i64, p_name: i64, p_node: i64) -> i64 {
    l_name: i64 = p_name;
    l_node: i64 = p_node;
    jfm := jr_enter();
        if jr_tv(jt(jb(l_node != 0)), jfm) {
            jm_put_2(GDGlobals__uget_extensionNodes(this), l_name, l_node);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGlobals__m_extensionNode_2 :: proc(this: i64, p_name: i64, p_registry: i64) -> i64 {
    l_name: i64 = p_name;
    l_registry: i64 = p_registry;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDGlobals__uget_extensionNodes(this), l_name)) or_break jbody)), jfm) {
            { return jr_ret(jm_get_1(GDGlobals__uget_extensionNodes(this), l_name), jfm); }
        }
        { return jr_ret(jm_get_1((jx(jm_getField_1((jx(Object__m_getClass_0(l_registry)) or_break jbody), l_name)) or_break jbody), l_registry), jfm); }
    }
    return 0;
}
GDGlobals__m_positionSound_4 :: proc(this: i64, p_index: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_index: i64 = p_index;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    jfm := jr_enter();
    jbody: {
        l_sound: i64 = jr_own(jm_get_1(GDGlobals__uget_soundChannels(this), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_sound);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_sound == 0)), jfm) {
            jm_put_2(GDGlobals__uget_pendingSoundPositions(this), Integer__s_valueOf_1(l_index), jr_arrayOf([]i64{l_x, l_y, l_z}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        jsetf_spatial(l_sound, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_x(l_sound, l_x);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_y(l_sound, l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_z(l_sound, l_z);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setVolume_1(l_sound, (jx(jgetf_volume(l_sound)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGlobals__m_moveListener_3 :: proc(this: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jf(GDGlobals__uget_listenerX(this)) == jf(l_x))) && jt(jb(jf(GDGlobals__uget_listenerY(this)) == jf(l_y))))) && jt(jb(jf(GDGlobals__uget_listenerZ(this)) == jf(l_z))))), jfm) {
            { return 0; }
        }
        GDGlobals__uset_listenerX(this, l_x);
        jr_tpop(jfm);
        GDGlobals__uset_listenerY(this, l_y);
        jr_tpop(jfm);
        GDGlobals__uset_listenerZ(this, l_z);
        jr_tpop(jfm);
        if true {
            jiterable_1 := jr_own((jx(jm_values_0(GDGlobals__uget_soundChannels(this))) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                l_sound: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_sound); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jgetf_spatial(l_sound)) or_break jbody)), jfm) {
                jm_setVolume_1(l_sound, (jx(jgetf_volume(l_sound)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGlobals__m_masterVolume_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDGlobals__uget_masterVolume(this), jfm); }
    return 0;
}
GDGlobals__m_setPlaybackVolume_2 :: proc(this: i64, p_player: i64, p_requested: i64) -> i64 {
    l_player: i64 = p_player;
    l_requested: i64 = p_requested;
    jfm := jr_enter();
        l_share: i64 = (GDGlobals__uget_songShare(this) if jt(jm_containsKey_1(GDGlobals__uget_songVolumes(this), l_player)) else GDGlobals__uget_soundShare(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_level: i64 = ji(Math__s_round_1(jd(jf(jd(jf(jd(jf(jd(jf(jl2d(l_requested)) * jf(GDGlobals__uget_masterVolume(this)))) / jf(jd(100.0)))) * jf(jl2d(l_share)))) / jf(jd(100.0)))));
        jr_tpop(jfm);
        jm_setVolume_2(l_player, l_level, l_level);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGlobals__m_setSongVolume_2 :: proc(this: i64, p_player: i64, p_requested: i64) -> i64 {
    l_player: i64 = p_player;
    l_requested: i64 = p_requested;
    jfm := jr_enter();
        jm_put_2(GDGlobals__uget_songVolumes(this), l_player, Integer__s_valueOf_1(l_requested));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPlaybackVolume_2(this, l_player, l_requested);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGlobals__m_songLevel_1 :: proc(this: i64, p_requested: i64) -> i64 {
    l_requested: i64 = p_requested;
    jfm := jr_enter();
        { return jr_tv(jidiv(ji(l_requested * GDGlobals__uget_songShare(this)), 100), jfm); }
    return 0;
}
GDGlobals__m_setVolumeShares_2 :: proc(this: i64, p_songShare: i64, p_soundShare: i64) -> i64 {
    l_songShare: i64 = p_songShare;
    l_soundShare: i64 = p_soundShare;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(GDGlobals__uget_songShare(this) == l_songShare)) && jt(jb(GDGlobals__uget_soundShare(this) == l_soundShare)))), jfm) {
            { return 0; }
        }
        GDGlobals__uset_songShare(this, l_songShare);
        jr_tpop(jfm);
        GDGlobals__uset_soundShare(this, l_soundShare);
        jr_tpop(jfm);
        if true {
            jiterable_2 := jr_own((jx(jm_keySet_0(GDGlobals__uget_songVolumes(this))) or_break jbody)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                l_player: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_player); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_setPlaybackVolume_2(this, l_player, (jx(jm_intValue_0(jm_get_1(GDGlobals__uget_songVolumes(this), l_player))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_3 := jr_own((jx(jm_values_0(GDGlobals__uget_soundChannels(this))) or_break jbody)); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
            jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                l_channel: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_channel); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_setVolume_1(l_channel, (jx(jgetf_volume(l_channel)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_4 := jr_own((jx(jm_values_0(GDGlobals__uget_musicChannels(this))) or_break jbody)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
            jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                l_channel: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_channel); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_setVolume_1(l_channel, (jx(jgetf_volume(l_channel)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGlobals__m_setMasterVolume_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        GDGlobals__uset_masterVolume(this, jr_dmax(jd(0.0), jr_dmin(jd(100.0), l_value)));
        jr_tpop(jfm);
        if true {
            jiterable_5 := jr_own((jx(jm_values_0(GDGlobals__uget_soundChannels(this))) or_break jbody)); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
            jiterator_5 := jr_own(jm_iterator_0(jiterable_5)); defer jr_ldrop(&jiterator_5); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_5), jfm) != 0 {
                l_channel: i64 = jr_own(jm_next_0(jiterator_5)); defer jr_ldrop(&l_channel); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_setVolume_1(l_channel, (jx(jgetf_volume(l_channel)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_6 := jr_own((jx(jm_values_0(GDGlobals__uget_musicChannels(this))) or_break jbody)); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
            jiterator_6 := jr_own(jm_iterator_0(jiterable_6)); defer jr_ldrop(&jiterator_6); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_6), jfm) != 0 {
                l_channel: i64 = jr_own(jm_next_0(jiterator_6)); defer jr_ldrop(&l_channel); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_setVolume_1(l_channel, (jx(jgetf_volume(l_channel)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGlobals__m_playExtensionSound_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
        jm_playExtensionSound_2(this, l_name, 100);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGlobals__m_playExtensionSound_2 :: proc(this: i64, p_name: i64, p_volume: i64) -> i64 {
    l_name: i64 = p_name;
    l_volume: i64 = p_volume;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot((jx(jm_endsWith_1(l_name, jr_str(".wav"))) or_break jbody))) || jt((jx(jm_contains_1(l_name, jr_str("/"))) or_break jbody)))) || jt((jx(jm_contains_1(l_name, jr_str("\\"))) or_break jbody)))) || jt((jx(jm_contains_1(l_name, jr_str(".."))) or_break jbody)))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Expected a packaged WAV resource")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDGlobals__uget_extensionSounds(this), l_name)) or_break jbody))), jfm) {
            jm_put_2(GDGlobals__uget_extensionSounds(this), l_name, (jx(GDExtensionSound__new_1(l_name)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_player: i64 = jr_own(jm_prepareAudio_1(this, (jx(jm_get_1(GDGlobals__uget_extensionSounds(this), l_name)) or_break jbody))); defer jr_ldrop(&l_player);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPlaybackVolume_2(this, l_player, l_volume);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_start_0(l_player);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGlobals__m_prepareAudio_1 :: proc(this: i64, p_sound: i64) -> i64 {
    l_sound: i64 = p_sound;
    jfm := jr_enter();
    jbody: {
        jm_add_1(GDGlobals__uget_loadedSounds(this), l_sound);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_getPlayerP_0(l_sound)) or_break jbody) == (jx(NoPlayer__sget_NO_PLAYER()) or_break jbody))), jfm) {
            jm_init_0(l_sound);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_getPlayerP_0(l_sound), jfm); }
    }
    return 0;
}
GDGlobals__m_includeLoadedAudio_1 :: proc(this: i64, p_sounds: i64) -> i64 {
    l_sounds: i64 = p_sounds;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_sounds)) or_break jbody))), jfm) { break; }
            jm_add_1(GDGlobals__uget_loadedSounds(this), (jx(jm_get_1(l_sounds, l_i)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDGlobals__m_unloadAllAudio_1 :: proc(this: i64, p_channels: i64) -> i64 {
    l_channels: i64 = p_channels;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_8 := jr_own((jx(jr_copyInto(HashSet__new_0(), GDGlobals__uget_loadedSounds(this))) or_break jbody)); defer jr_ldrop(&jiterable_8); jr_tpop(jfm);
            jiterator_8 := jr_own(jm_iterator_0(jiterable_8)); defer jr_ldrop(&jiterator_8); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_8), jfm) != 0 {
                l_sound: i64 = jr_own(jm_next_0(jiterator_8)); defer jr_ldrop(&l_sound); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_unloadAudio_1(this, l_sound);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        jm_clear_0(GDGlobals__uget_musicChannels(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDGlobals__uget_pendingSoundPositions(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDGlobals__uget_soundChannels(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDGlobals__uget_extraChannels(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_9 := jr_own(l_channels); defer jr_ldrop(&jiterable_9); jr_tpop(jfm);
            jindex_9: i64 = 0;
            for jindex_9 < jr_alen(jiterable_9) {
                l_list: i64 = jr_own(jr_aget(jiterable_9, jindex_9)); defer jr_ldrop(&l_list); jr_tpop(jfm);
                jindex_9 += 1;
            if jr_tv(jt(jb(l_list != 0)), jfm) {
                jm_clear_0(l_list);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGlobals__s_removeChannels_2 :: proc(p_channels: i64, p_player: i64) -> i64 {
    if GDGlobals__sinit != 1 { GDGlobals__clinit(); if jexc != 0 { return 0; } }
    l_channels: i64 = p_channels;
    l_player: i64 = p_player;
    jfm := jr_enter();
    jbody: {
        l_matching: i64 = jr_own(HashSet__new_0()); defer jr_ldrop(&l_matching);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_10 := jr_own((jx(jm_keySet_0(l_channels)) or_break jbody)); defer jr_ldrop(&jiterable_10); jr_tpop(jfm);
            jiterator_10 := jr_own(jm_iterator_0(jiterable_10)); defer jr_ldrop(&jiterator_10); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_10), jfm) != 0 {
                l_index: i64 = jr_own(jm_next_0(jiterator_10)); defer jr_ldrop(&l_index); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb((jx(jgetf_player(jm_get_1(l_channels, l_index))) or_break jbody) == l_player)), jfm) {
                jm_add_1(l_matching, l_index);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_11 := jr_own(l_matching); defer jr_ldrop(&jiterable_11); jr_tpop(jfm);
            jiterator_11 := jr_own(jm_iterator_0(jiterable_11)); defer jr_ldrop(&jiterator_11); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_11), jfm) != 0 {
                l_index: i64 = jr_own(jm_next_0(jiterator_11)); defer jr_ldrop(&l_index); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_remove_1(l_channels, l_index);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGlobals__m_unloadAudio_1 :: proc(this: i64, p_sound: i64) -> i64 {
    l_sound: i64 = p_sound;
    jfm := jr_enter();
    jbody: {
        jm_remove_1(GDGlobals__uget_loadedSounds(this), l_sound);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_getPlayerP_0(l_sound)) or_break jbody) == (jx(NoPlayer__sget_NO_PLAYER()) or_break jbody))), jfm) {
            { return 0; }
        }
        l_player: i64 = jr_own(jm_getPlayerP_0(l_sound)); defer jr_ldrop(&l_player);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGlobals__s_removeChannels_2(GDGlobals__uget_soundChannels(this), l_player);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGlobals__s_removeChannels_2(GDGlobals__uget_musicChannels(this), l_player);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDGlobals__uget_songVolumes(this), l_player);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_stop_0(l_player);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_deallocate_0(l_player);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_close_0(l_player);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPlayerP_1(l_sound, (jx(NoPlayer__sget_NO_PLAYER()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGlobals__m_musicPaused_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
        l_music: i64 = jr_own(jm_get_1(GDGlobals__uget_musicChannels(this), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_music);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(l_music != 0)) && jt(jgetf_paused(l_music))), jfm); }
    return 0;
}
GDGlobals__m_musicPlaying_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        l_music: i64 = jr_own(jm_get_1(GDGlobals__uget_musicChannels(this), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_music);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jt(jb(l_music != 0)) && jt(jnot(jgetf_paused(l_music))))) && jt(jb(jm_getState_0((jx(jgetf_player(l_music)) or_break jbody)) == Player__sget_STARTED()))), jfm); }
    }
    return 0;
}
GDGlobals__m_soundPaused_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
        l_channel: i64 = jr_own(jm_get_1(GDGlobals__uget_soundChannels(this), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_channel);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(l_channel != 0)) && jt(jgetf_paused(l_channel))), jfm); }
    return 0;
}
GDGlobals__m_soundStopped_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        l_channel: i64 = jr_own(jm_get_1(GDGlobals__uget_soundChannels(this), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_channel);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_channel == 0)), jfm) {
            { return 1; }
        }
        if jr_tv(jt((jx(jgetf_paused(l_channel)) or_break jbody)), jfm) {
            { return 0; }
        }
        l_state: i64 = jm_getState_0((jx(jgetf_player(l_channel)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(l_state == Player__sget_PREFETCHED())) || jt(jb(l_state == Player__sget_CLOSED()))), jfm); }
    }
    return 0;
}
GDGlobals__m_channelIndex_2 :: proc(this: i64, p_expression: i64, p_argument: i64) -> i64 {
    l_expression: i64 = p_expression;
    l_argument: i64 = p_argument;
    jfm := jr_enter();
    jbody: {
        l_objects: i64 = jr_own(jr_arrayOfR([]i64{jr_str(""), l_argument})); defer jr_ldrop(&l_objects);
        jr_tpop(jfm);
        jm_processExtensionParams_4(l_expression, l_objects, jr_newArray(2), jr_newArray(2), jr_newArray(2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_intValue_0(((jx(jm_getReturnValue_0(l_expression)) or_break jbody))), jfm); }
    }
    return 0;
}
GDGlobals__m_channelList_2 :: proc(this: i64, p_channels: i64, p_index: i64) -> i64 {
    l_channels: i64 = p_channels;
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_index < (jx(jr_alen(l_channels)) or_break jbody))))), jfm) {
            { return jr_ret(jr_aget(l_channels, l_index), jfm); }
        }
        if jr_tv(jt(jb(l_index < 0)), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Negative channel "), jr_strOfLong(l_index))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDGlobals__uget_extraChannels(this), Integer__s_valueOf_1(l_index))) or_break jbody))), jfm) {
            jm_put_2(GDGlobals__uget_extraChannels(this), Integer__s_valueOf_1(l_index), (jx(BasicArrayListD__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDGlobals__uget_extraChannels(this), Integer__s_valueOf_1(l_index)), jfm); }
    }
    return 0;
}
GDGlobals__m_stopSoundChannel_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        l_channel: i64 = jr_own(jm_remove_1(GDGlobals__uget_soundChannels(this), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_channel);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_channel != 0)), jfm) {
            jm_stop_0((jx(jgetf_player(l_channel)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGlobals__m_stopMusicChannel_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        l_channel: i64 = jr_own(jm_remove_1(GDGlobals__uget_musicChannels(this), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_channel);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_channel != 0)), jfm) {
            jm_stop_0((jx(jgetf_player(l_channel)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGlobals__s_pitch_1 :: proc(p_channel: i64) -> i64 {
    if GDGlobals__sinit != 1 { GDGlobals__clinit(); if jexc != 0 { return 0; } }
    l_channel: i64 = p_channel;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_channel == 0)), jfm) {
            { return jd(1.0); }
        }
        l_control: i64 = jr_own(jm_getControl_1((jx(jgetf_player(l_channel)) or_break jbody), jr_str("RateControl"))); defer jr_ldrop(&l_control);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jisa(jclass(l_control), jcid_RateControl))), jfm) {
            { return jr_tv(jd(jf(jl2d(jm_getRate_0((l_control)))) / jf(jd(100000.0))), jfm); }
        }
        { return jd(1.0); }
    }
    return 0;
}
GDGlobals__s_applyPitch_2 :: proc(p_player: i64, p_pitch: i64) -> i64 {
    if GDGlobals__sinit != 1 { GDGlobals__clinit(); if jexc != 0 { return 0; } }
    l_player: i64 = p_player;
    l_pitch: i64 = p_pitch;
    jfm := jr_enter();
        l_control: i64 = jr_own(jm_getControl_1(l_player, jr_str("RateControl"))); defer jr_ldrop(&l_control);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jisa(jclass(l_control), jcid_RateControl))), jfm) {
            jm_setRate_1((l_control), ji(Math__s_round_1(jd(jf(jr_dmax(jd(0.5), jr_dmin(jd(4.0), l_pitch))) * jf(jd(100000.0))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGlobals__m_trackSound_3 :: proc(this: i64, p_index: i64, p_player: i64, p_volume: i64) -> i64 {
    l_index: i64 = p_index;
    l_player: i64 = p_player;
    l_volume: i64 = p_volume;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDGlobals__uget_soundChannels(this), Integer__s_valueOf_1(l_index), (jx(Channel__new_3(this, l_player, l_volume)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_pending: i64 = jr_own(jm_remove_1(GDGlobals__uget_pendingSoundPositions(this), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_pending);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_pending != 0)), jfm) {
            jm_positionSound_4(this, l_index, jr_aget(l_pending, 0), jr_aget(l_pending, 1), (jx(jr_aget(l_pending, 2)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGlobals__m_trackMusic_3 :: proc(this: i64, p_index: i64, p_player: i64, p_volume: i64) -> i64 {
    l_index: i64 = p_index;
    l_player: i64 = p_player;
    l_volume: i64 = p_volume;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDGlobals__uget_songVolumes(this), l_player, Integer__s_valueOf_1(l_volume));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDGlobals__uget_musicChannels(this), Integer__s_valueOf_1(l_index), (jx(Channel__new_3(this, l_player, l_volume)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Channel extends Object
// jfield Channel jouter player volume volumeFraction paused spatial x y z
// jref Channel jouter player
// jouter Channel GDGlobals
Channel__sinit: i64 = 0;
Channel__clinit :: proc() -> i64 {
    if Channel__sinit != 0 { return jr_classInitAgain(Channel__sinit, "org.allbinary.game.canvas.GDGlobals$Channel"); }
    Channel__sinit = 1;
    Object__clinit();
    if jexc != 0 { Channel__sinit = 2; }
    return 0;
}
Channel__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Channel__m_setVolume_1 :: proc(this: i64, p_volume: i64) -> i64 {
    l_volume: i64 = p_volume;
    jfm := jr_enter();
            Channel__uset_volume(this, l_volume);
            jr_tpop(jfm);
            if jr_tv(jt(jnot(Channel__uget_spatial(this))), jfm) {
                jm_setPlaybackVolume_2(Channel__uget_jouter(this), Channel__uget_player(this), l_volume);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            l_dx: i64 = jd(jf(Channel__uget_x(this)) - jf(jgetf_listenerX(Channel__uget_jouter(this))));
            jr_tpop(jfm);
            l_dy: i64 = jd(jf(Channel__uget_y(this)) - jf(jgetf_listenerY(Channel__uget_jouter(this))));
            jr_tpop(jfm);
            l_dz: i64 = jd(jf(Channel__uget_z(this)) - jf(jgetf_listenerZ(Channel__uget_jouter(this))));
            jr_tpop(jfm);
            l_distance: i64 = Math__s_sqrt_1(jd(jf(jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy))))) + jf(jd(jf(l_dz) * jf(l_dz)))));
            jr_tpop(jfm);
            l_horizontal: i64 = Math__s_hypot_2(l_dx, l_dz);
            jr_tpop(jfm);
            l_pan: i64 = (jd(0.0) if jt(jb(jf(l_horizontal) == jf(jd(0.0)))) else jd(jf(l_dx) / jf(l_horizontal)));
            jr_tpop(jfm);
            l_level: i64 = jd(jf(jd(jf(jd(jf(jl2d(l_volume)) * jf(jgetf_masterVolume(Channel__uget_jouter(this))))) * jf(jl2d(jgetf_soundShare(Channel__uget_jouter(this)))))) / jf((jd(jf(jd(10000.0)) * jf(jr_dmax(jd(1.0), l_distance))))));
            jr_tpop(jfm);
            l_angle: i64 = jd(jf(jd(jf((jd(jf(l_pan) + jf(jd(1.0))))) * jf(Math__sget_PI()))) / jf(jd(4.0)));
            jr_tpop(jfm);
            jm_setVolume_2(Channel__uget_player(this), ji(Math__s_round_1(jd(jf(l_level) * jf(Math__s_cos_1(l_angle))))), ji(Math__s_round_1(jd(jf(l_level) * jf(Math__s_sin_1(l_angle))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    return 0;
}
Channel__init_3 :: proc(this: i64, p_jouter: i64, p_player: i64, p_volume: i64) -> i64 {
    Channel__uset_jouter(this, p_jouter);
    l_player: i64 = p_player;
    l_volume: i64 = p_volume;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Channel__initFields(this);
    jfm := jr_enter();
            Channel__uset_player(this, l_player);
            jr_tpop(jfm);
            Channel__uset_volume(this, l_volume);
            jr_tpop(jfm);
    return 0;
}
Channel__new_3 :: proc(p_jouter: i64, p_player: i64, p_volume: i64) -> i64 {
    if Channel__sinit != 1 { Channel__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Channel, jsize_Channel);
    Channel__init_3(this, p_jouter, p_player, p_volume);
    if jexc != 0 { return 0; }
    return this;
}

