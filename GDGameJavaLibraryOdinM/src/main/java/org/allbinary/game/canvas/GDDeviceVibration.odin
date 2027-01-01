// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas

// jclass GDDeviceVibration extends Object
// jfield GDDeviceVibration pattern index remaining pulseCount lastPulse
// jref GDDeviceVibration pattern
// jprivate GDDeviceVibration play_1
// jprivate GDDeviceVibration advance_2
GDDeviceVibration__sinit: i64 = 0;
GDDeviceVibration__sv_output: i64 = 0;
GDDeviceVibration__sget_output :: proc() -> i64 { if GDDeviceVibration__sinit != 1 { GDDeviceVibration__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDDeviceVibration__sv_output); }
GDDeviceVibration__sset_output :: proc(v: i64) -> i64 { if GDDeviceVibration__sinit != 1 { GDDeviceVibration__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDDeviceVibration__sv_output, v); return v; }
GDDeviceVibration__sv_platformInstalled: i64 = 0;
GDDeviceVibration__sget_platformInstalled :: proc() -> i64 { if GDDeviceVibration__sinit != 1 { GDDeviceVibration__clinit(); if jexc != 0 { return 0; } } return GDDeviceVibration__sv_platformInstalled; }
GDDeviceVibration__sset_platformInstalled :: proc(v: i64) -> i64 { if GDDeviceVibration__sinit != 1 { GDDeviceVibration__clinit(); if jexc != 0 { return 0; } } GDDeviceVibration__sv_platformInstalled = v; return v; }
GDDeviceVibration__sv_EMPTY: i64 = 0;
GDDeviceVibration__sget_EMPTY :: proc() -> i64 { if GDDeviceVibration__sinit != 1 { GDDeviceVibration__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDDeviceVibration__sv_EMPTY); }
GDDeviceVibration__sset_EMPTY :: proc(v: i64) -> i64 { if GDDeviceVibration__sinit != 1 { GDDeviceVibration__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDDeviceVibration__sv_EMPTY, v); return v; }
GDDeviceVibration__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDDeviceVibration__sv_output, Output__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDDeviceVibration__sv_EMPTY, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDDeviceVibration__clinit :: proc() -> i64 {
    if GDDeviceVibration__sinit != 0 { return jr_classInitAgain(GDDeviceVibration__sinit, "org.allbinary.game.canvas.GDDeviceVibration"); }
    GDDeviceVibration__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDDeviceVibration__sinit = 2; return 0; }
    GDDeviceVibration__sbody();
    if jexc != 0 { GDDeviceVibration__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDDeviceVibration__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDDeviceVibration__uset_pattern(this, GDDeviceVibration__sget_EMPTY());
    jr_tpop(jfm);
    return 0;
}
GDDeviceVibration__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDDeviceVibration__initFields(this);
}
GDDeviceVibration__new_0 :: proc() -> i64 {
    if GDDeviceVibration__sinit != 1 { GDDeviceVibration__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDDeviceVibration, jsize_GDDeviceVibration);
    GDDeviceVibration__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDDeviceVibration__s_installPlatform_1 :: proc(p_output: i64) -> i64 {
    if GDDeviceVibration__sinit != 1 { GDDeviceVibration__clinit(); if jexc != 0 { return 0; } }
    l_output: i64 = p_output;
    jfm := jr_enter();
        GDDeviceVibration__sset_output(l_output);
        jr_tpop(jfm);
        GDDeviceVibration__sset_platformInstalled(1);
        jr_tpop(jfm);
    return 0;
}
GDDeviceVibration__s_installDisplay_1 :: proc(p_output: i64) -> i64 {
    if GDDeviceVibration__sinit != 1 { GDDeviceVibration__clinit(); if jexc != 0 { return 0; } }
    l_output: i64 = p_output;
    jfm := jr_enter();
        if jr_tv(jt(jnot(GDDeviceVibration__sget_platformInstalled())), jfm) {
            GDDeviceVibration__sset_output(l_output);
            jr_tpop(jfm);
        }
    return 0;
}
GDDeviceVibration__m_pulseCount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDDeviceVibration__uget_pulseCount(this), jfm); }
    return 0;
}
GDDeviceVibration__m_lastPulse_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDDeviceVibration__uget_lastPulse(this), jfm); }
    return 0;
}
GDDeviceVibration__m_active_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jb(GDDeviceVibration__uget_index(this) < jr_alen(GDDeviceVibration__uget_pattern(this))), jfm); }
    return 0;
}
GDDeviceVibration__m_stop_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_active_0(this)) or_break jbody)), jfm) {
            jm_vibrate_1(GDDeviceVibration__sget_output(), 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDDeviceVibration__uset_pattern(this, GDDeviceVibration__sget_EMPTY());
        jr_tpop(jfm);
        GDDeviceVibration__uset_index(this, 0);
        jr_tpop(jfm);
        GDDeviceVibration__uset_remaining(this, 0);
        jr_tpop(jfm);
    }
    return 0;
}
GDDeviceVibration__m_start_1 :: proc(this: i64, p_duration: i64) -> i64 {
    l_duration: i64 = p_duration;
    jfm := jr_enter();
        jm_stop_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_duration > 0)), jfm) {
            jm_play_1(this, jr_arrayOf([]i64{l_duration}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDDeviceVibration__m_startPattern_1 :: proc(this: i64, p_text: i64) -> i64 {
    l_text: i64 = p_text;
    jfm := jr_enter();
    jbody: {
        l_parts: i64 = jr_own(jm_split_2(l_text, jr_str(","), (-1))); defer jr_ldrop(&l_parts);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_values: i64 = jr_own(jr_newArray(jr_alen(l_parts))); defer jr_ldrop(&l_values);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_parts)) or_break jbody))), jfm) { break; }
            jtry_2: {
                jr_aset(l_values, l_i, jr_lmax(0, (jx(Integer__s_parseInt_1((jx(jm_trim_0((jx(jr_aget(l_parts, l_i)) or_break jtry_2))) or_break jtry_2))) or_break jtry_2)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_2; }
            }
            if jexc != 0 && (jr_catch(jcid_NumberFormatException)) {
                l_invalid: i64 = jr_excTake(); defer jr_ldrop(&l_invalid); jr_tpop(jfm);
                { return 0; }
            }
            if jexc != 0 { return 0; }
            }
        }
        jm_stop_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_play_1(this, l_values);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDDeviceVibration__m_play_1 :: proc(this: i64, p_values: i64) -> i64 {
    l_values: i64 = p_values;
    jfm := jr_enter();
    jbody: {
        GDDeviceVibration__uset_pattern(this, l_values);
        jr_tpop(jfm);
        GDDeviceVibration__uset_remaining(this, (jx(jr_aget(l_values, 0)) or_break jbody));
        jr_tpop(jfm);
        jm_advance_2(this, 0, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDDeviceVibration__m_advance_1 :: proc(this: i64, p_elapsed: i64) -> i64 {
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
        if jr_tv(jt(jb(l_elapsed > 0)), jfm) {
            jm_advance_2(this, l_elapsed, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDDeviceVibration__m_advance_2 :: proc(this: i64, p_elapsed: i64, p_starting: i64) -> i64 {
    l_elapsed: i64 = p_elapsed;
    l_starting: i64 = p_starting;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_active_0(this)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_previous: i64 = GDDeviceVibration__uget_index(this);
        jr_tpop(jfm);
        l_delta: i64 = jr_lmax(0, l_elapsed);
        jr_tpop(jfm);
        for jr_tv(jt(jb(jt((jx(jm_active_0(this)) or_break jbody)) && jt(jb(l_delta >= GDDeviceVibration__uget_remaining(this))))), jfm) {
            l_delta = jlsub(l_delta, GDDeviceVibration__uget_remaining(this));
            jr_tpop(jfm);
            GDDeviceVibration__uset_index(this, ji(GDDeviceVibration__uget_index(this) + 1));
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_active_0(this)) or_break jbody)), jfm) {
                GDDeviceVibration__uset_remaining(this, (jx(jr_aget(GDDeviceVibration__uget_pattern(this), GDDeviceVibration__uget_index(this))) or_break jbody));
                jr_tpop(jfm);
            }
        }
        if jr_tv(jt(jnot((jx(jm_active_0(this)) or_break jbody))), jfm) {
            { return 0; }
        }
        GDDeviceVibration__uset_remaining(this, ji(GDDeviceVibration__uget_remaining(this) - ji(l_delta)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(((GDDeviceVibration__uget_index(this) & 1)) == 0)) && jt((jb(jt(jb(l_previous != GDDeviceVibration__uget_index(this))) || jt(l_starting)))))), jfm) {
            GDDeviceVibration__uset_pulseCount(this, ji(GDDeviceVibration__uget_pulseCount(this) + 1));
            jr_tpop(jfm);
            GDDeviceVibration__uset_lastPulse(this, (jx(jr_aget(GDDeviceVibration__uget_pattern(this), GDDeviceVibration__uget_index(this))) or_break jbody));
            jr_tpop(jfm);
            jm_vibrate_1(GDDeviceVibration__sget_output(), GDDeviceVibration__uget_remaining(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}

// jclass Output extends Object
// jouter Output GDDeviceVibration
Output__sinit: i64 = 0;
Output__clinit :: proc() -> i64 {
    if Output__sinit != 0 { return jr_classInitAgain(Output__sinit, "org.allbinary.game.canvas.GDDeviceVibration$Output"); }
    Output__sinit = 1;
    Object__clinit();
    if jexc != 0 { Output__sinit = 2; }
    return 0;
}
Output__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Output__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Output__initFields(this);
}
Output__new_0 :: proc() -> i64 {
    if Output__sinit != 1 { Output__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Output, jsize_Output);
    Output__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Output__m_vibrate_1 :: proc(this: i64, p_milliseconds: i64) -> i64 {
    l_milliseconds: i64 = p_milliseconds;
    return 0;
}

