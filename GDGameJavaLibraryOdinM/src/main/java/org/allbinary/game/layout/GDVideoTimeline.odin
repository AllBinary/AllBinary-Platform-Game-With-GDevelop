// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout

// jclass GDVideoTimeline extends Object
// jfield GDVideoTimeline frames stripSize rate time playing loop muted toggleHeld playingAtToggle volume
// jprivate GDVideoTimeline frame_0
GDVideoTimeline__sinit: i64 = 0;
GDVideoTimeline__sv_EMPTY: i64 = 0;
GDVideoTimeline__sget_EMPTY :: proc() -> i64 { if GDVideoTimeline__sinit != 1 { GDVideoTimeline__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDVideoTimeline__sv_EMPTY); }
GDVideoTimeline__sset_EMPTY :: proc(v: i64) -> i64 { if GDVideoTimeline__sinit != 1 { GDVideoTimeline__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDVideoTimeline__sv_EMPTY, v); return v; }
GDVideoTimeline__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDVideoTimeline__sv_EMPTY, GDVideoTimeline__new_5(0, 1, jd(1.0), 0, jd(0.0)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDVideoTimeline__clinit :: proc() -> i64 {
    if GDVideoTimeline__sinit != 0 { return jr_classInitAgain(GDVideoTimeline__sinit, "org.allbinary.game.layout.GDVideoTimeline"); }
    GDVideoTimeline__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDVideoTimeline__sinit = 2; return 0; }
    GDVideoTimeline__sbody();
    if jexc != 0 { GDVideoTimeline__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDVideoTimeline__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDVideoTimeline__init_5 :: proc(this: i64, p_frames: i64, p_stripSize: i64, p_rate: i64, p_loop: i64, p_volume: i64) -> i64 {
    l_frames: i64 = p_frames;
    l_stripSize: i64 = p_stripSize;
    l_rate: i64 = p_rate;
    l_loop: i64 = p_loop;
    l_volume: i64 = p_volume;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDVideoTimeline__initFields(this);
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(jt(jb(l_frames < 0)) || jt(jb(l_stripSize < 1)))) || jt(jnot((jb(jf(l_rate) > jf(jd(0.0)))))))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Invalid video dimensions")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDVideoTimeline__uset_frames(this, l_frames);
        jr_tpop(jfm);
        GDVideoTimeline__uset_stripSize(this, l_stripSize);
        jr_tpop(jfm);
        GDVideoTimeline__uset_rate(this, l_rate);
        jr_tpop(jfm);
        GDVideoTimeline__uset_loop(this, l_loop);
        jr_tpop(jfm);
        GDVideoTimeline__uset_volume(this, jr_dmax(jd(0.0), jr_dmin(jd(100.0), l_volume)));
        jr_tpop(jfm);
    return 0;
}
GDVideoTimeline__new_5 :: proc(p_frames: i64, p_stripSize: i64, p_rate: i64, p_loop: i64, p_volume: i64) -> i64 {
    if GDVideoTimeline__sinit != 1 { GDVideoTimeline__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDVideoTimeline, jsize_GDVideoTimeline);
    GDVideoTimeline__init_5(this, p_frames, p_stripSize, p_rate, p_loop, p_volume);
    if jexc != 0 { return 0; }
    return this;
}
GDVideoTimeline__m_toggleRequested_1 :: proc(this: i64, p_down: i64) -> i64 {
    l_down: i64 = p_down;
    jfm := jr_enter();
        l_edge: i64 = jb(jt(jb(jt(l_down) && jt(jnot(GDVideoTimeline__uget_toggleHeld(this))))) && jt(jb(GDVideoTimeline__uget_frames(this) > 0)));
        jr_tpop(jfm);
        if jr_tv(jt(l_edge), jfm) {
            GDVideoTimeline__uset_playingAtToggle(this, GDVideoTimeline__uget_playing(this));
            jr_tpop(jfm);
        }
        GDVideoTimeline__uset_toggleHeld(this, jb(jt(l_down) && jt(jb(GDVideoTimeline__uget_frames(this) > 0))));
        jr_tpop(jfm);
        { return jr_tv(l_edge, jfm); }
    return 0;
}
GDVideoTimeline__m_play_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDVideoTimeline__uget_frames(this) == 0)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jf(GDVideoTimeline__uget_time(this)) >= jf((jx(jm_duration_0(this)) or_break jbody)))), jfm) {
            GDVideoTimeline__uset_time(this, jd(0.0));
            jr_tpop(jfm);
        }
        GDVideoTimeline__uset_playing(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDVideoTimeline__m_pause_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDVideoTimeline__uset_playing(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDVideoTimeline__m_playing_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDVideoTimeline__uget_playing(this), jfm); }
    return 0;
}
GDVideoTimeline__m_wasPlaying_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDVideoTimeline__uget_playingAtToggle(this), jfm); }
    return 0;
}
GDVideoTimeline__m_looping_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDVideoTimeline__uget_loop(this), jfm); }
    return 0;
}
GDVideoTimeline__m_muted_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDVideoTimeline__uget_muted(this), jfm); }
    return 0;
}
GDVideoTimeline__m_loop_1 :: proc(this: i64, p_enabled: i64) -> i64 {
    l_enabled: i64 = p_enabled;
    jfm := jr_enter();
        if jr_tv(jt(jb(GDVideoTimeline__uget_frames(this) > 0)), jfm) {
            GDVideoTimeline__uset_loop(this, l_enabled);
            jr_tpop(jfm);
        }
    return 0;
}
GDVideoTimeline__m_mute_1 :: proc(this: i64, p_enabled: i64) -> i64 {
    l_enabled: i64 = p_enabled;
    jfm := jr_enter();
        if jr_tv(jt(jb(GDVideoTimeline__uget_frames(this) > 0)), jfm) {
            GDVideoTimeline__uset_muted(this, l_enabled);
            jr_tpop(jfm);
        }
    return 0;
}
GDVideoTimeline__m_volume_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        if jr_tv(jt(jb(GDVideoTimeline__uget_frames(this) > 0)), jfm) {
            GDVideoTimeline__uset_volume(this, jr_dmax(jd(0.0), jr_dmin(jd(100.0), l_value)));
            jr_tpop(jfm);
        }
    return 0;
}
GDVideoTimeline__m_volume_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDVideoTimeline__uget_volume(this), jfm); }
    return 0;
}
GDVideoTimeline__m_duration_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jd(jf(jl2d(GDVideoTimeline__uget_frames(this))) / jf(GDVideoTimeline__uget_rate(this))), jfm); }
    return 0;
}
GDVideoTimeline__m_time_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDVideoTimeline__uget_time(this), jfm); }
    return 0;
}
GDVideoTimeline__m_seek_1 :: proc(this: i64, p_seconds: i64) -> i64 {
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(GDVideoTimeline__uget_frames(this) > 0)) && jt(jnot((jx(Double__s_isNaN_1(l_seconds)) or_break jbody))))), jfm) {
            GDVideoTimeline__uset_time(this, jr_dmax(jd(0.0), jr_dmin((jx(jm_duration_0(this)) or_break jbody), l_seconds)));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDVideoTimeline__m_advance_1 :: proc(this: i64, p_milliseconds: i64) -> i64 {
    l_milliseconds: i64 = p_milliseconds;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot(GDVideoTimeline__uget_playing(this))) || jt(jb(l_milliseconds <= 0)))), jfm) {
            { return 0; }
        }
        GDVideoTimeline__uset_time(this, jd(jf(GDVideoTimeline__uget_time(this)) + jf(jd(jf(jl2d(l_milliseconds)) * jf(jd(0.001))))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(GDVideoTimeline__uget_time(this)) >= jf((jx(jm_duration_0(this)) or_break jbody)))), jfm) {
            if jr_tv(jt(GDVideoTimeline__uget_loop(this)), jfm) {
                GDVideoTimeline__uset_time(this, jr_drem(GDVideoTimeline__uget_time(this), (jx(jm_duration_0(this)) or_break jbody)));
                jr_tpop(jfm);
            } else {
                GDVideoTimeline__uset_time(this, (jx(jm_duration_0(this)) or_break jbody));
                jr_tpop(jfm);
                GDVideoTimeline__uset_playing(this, 0);
                jr_tpop(jfm);
            }
        }
    }
    return 0;
}
GDVideoTimeline__m_frame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jr_lmax(0, jr_lmin(ji(GDVideoTimeline__uget_frames(this) - 1), jr_d2i((jd(jf(GDVideoTimeline__uget_time(this)) * jf(GDVideoTimeline__uget_rate(this))))))), jfm); }
    return 0;
}
GDVideoTimeline__m_strip_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jidiv(jm_frame_0(this), GDVideoTimeline__uget_stripSize(this)), jfm); }
    return 0;
}
GDVideoTimeline__m_offset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jirem(jm_frame_0(this), GDVideoTimeline__uget_stripSize(this)), jfm); }
    return 0;
}

