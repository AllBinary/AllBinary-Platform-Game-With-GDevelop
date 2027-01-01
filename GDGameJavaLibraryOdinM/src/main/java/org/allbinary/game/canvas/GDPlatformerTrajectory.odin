// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas

// jclass GDPlatformerTrajectory extends Object
GDPlatformerTrajectory__sinit: i64 = 0;
GDPlatformerTrajectory__clinit :: proc() -> i64 {
    if GDPlatformerTrajectory__sinit != 0 { return jr_classInitAgain(GDPlatformerTrajectory__sinit, "org.allbinary.game.canvas.GDPlatformerTrajectory"); }
    GDPlatformerTrajectory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPlatformerTrajectory__sinit = 2; }
    return 0;
}
GDPlatformerTrajectory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDPlatformerTrajectory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDPlatformerTrajectory__initFields(this);
    return 0;
}
GDPlatformerTrajectory__new_0 :: proc() -> i64 {
    if GDPlatformerTrajectory__sinit != 1 { GDPlatformerTrajectory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPlatformerTrajectory, jsize_GDPlatformerTrajectory);
    GDPlatformerTrajectory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPlatformerTrajectory__s_jumpY_5 :: proc(p_time: i64, p_sustain: i64, p_speed: i64, p_gravity: i64, p_maxFall: i64) -> i64 {
    if GDPlatformerTrajectory__sinit != 1 { GDPlatformerTrajectory__clinit(); if jexc != 0 { return 0; } }
    l_time: i64 = p_time;
    l_sustain: i64 = p_sustain;
    l_speed: i64 = p_speed;
    l_gravity: i64 = p_gravity;
    l_maxFall: i64 = p_maxFall;
    jfm := jr_enter();
        if jr_tv(jt(jb(jf(l_gravity) <= jf(jd(0.0)))), jfm) {
            { return jr_tv(jd(jf(jd(-jf(l_speed))) * jf(l_time)), jfm); }
        }
        l_fallTime: i64 = jr_dmin(l_time, jd(jf(l_maxFall) / jf(l_gravity)));
        jr_tpop(jfm);
        l_falling: i64 = jd(jf(jd(jf(jd(jf(jd(jf(l_gravity) * jf(l_fallTime))) * jf(l_fallTime))) / jf(jd(2.0)))) + jf(jd(jf(l_maxFall) * jf((jd(jf(l_time) - jf(l_fallTime)))))));
        jr_tpop(jfm);
        l_held: i64 = jr_dmin(l_time, l_sustain);
        jr_tpop(jfm);
        l_decay: i64 = jr_dmin(jd(jf(l_time) - jf(l_held)), jd(jf(l_speed) / jf(l_gravity)));
        jr_tpop(jfm);
        { return jr_tv(jd(jf(jd(jf(l_falling) - jf(jd(jf(l_speed) * jf((jd(jf(l_held) + jf(l_decay)))))))) + jf(jd(jf(jd(jf(jd(jf(l_gravity) * jf(l_decay))) * jf(l_decay))) / jf(jd(2.0))))), jfm); }
    return 0;
}
GDPlatformerTrajectory__s_peakTime_4 :: proc(p_sustain: i64, p_speed: i64, p_gravity: i64, p_maxFall: i64) -> i64 {
    if GDPlatformerTrajectory__sinit != 1 { GDPlatformerTrajectory__clinit(); if jexc != 0 { return 0; } }
    l_sustain: i64 = p_sustain;
    l_speed: i64 = p_speed;
    l_gravity: i64 = p_gravity;
    l_maxFall: i64 = p_maxFall;
    jfm := jr_enter();
        if jr_tv(jt(jb(jf(l_gravity) <= jf(jd(0.0)))), jfm) {
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jf(l_speed) <= jf(jr_dmin(l_maxFall, jd(jf(l_gravity) * jf(l_sustain)))))), jfm) {
            { return jr_tv(jd(jf(l_speed) / jf(l_gravity)), jfm); }
        }
        l_peak: i64 = jd(jf((jd(jf(l_sustain) + jf(jd(jf(l_speed) / jf(l_gravity)))))) / jf(jd(2.0)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(l_peak) <= jf(jd(jf(l_maxFall) / jf(l_gravity))))), jfm) {
            { return jr_tv(l_peak, jfm); }
        }
        { return jr_tv(jd(jf(l_sustain) + jf(jd(jf((jd(jf(l_speed) - jf(l_maxFall)))) / jf(l_gravity)))), jfm); }
    return 0;
}
GDPlatformerTrajectory__s_speedForHeight_4 :: proc(p_height: i64, p_sustain: i64, p_gravity: i64, p_maxFall: i64) -> i64 {
    if GDPlatformerTrajectory__sinit != 1 { GDPlatformerTrajectory__clinit(); if jexc != 0 { return 0; } }
    l_height: i64 = p_height;
    l_sustain: i64 = p_sustain;
    l_gravity: i64 = p_gravity;
    l_maxFall: i64 = p_maxFall;
    jfm := jr_enter();
        if jr_tv(jt(jb(jf(l_gravity) <= jf(jd(0.0)))), jfm) {
            { return jd(0.0); }
        }
        l_energy: i64 = jd(jf(jd(jf(jd(2.0)) * jf(jr_dabs(l_height)))) * jf(l_gravity));
        jr_tpop(jfm);
        l_heldSpeed: i64 = Math__s_sqrt_1(l_energy);
        jr_tpop(jfm);
        l_change: i64 = jd(jf(l_gravity) * jf(l_sustain));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(l_heldSpeed) <= jf(jr_dmin(l_change, l_maxFall)))), jfm) {
            { return jr_tv(l_heldSpeed, jfm); }
        }
        l_common: i64 = Math__s_sqrt_1(jd(jf(jd(2.0)) * jf((jd(jf(jd(jf(l_change) * jf(l_change))) + jf(l_energy))))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(l_common) <= jf(jd(jf(jd(2.0)) * jf(l_maxFall))))), jfm) {
            { return jr_tv(jd(jf(l_common) - jf(l_change)), jfm); }
        }
        { return jr_tv(jd(jf(jd(jf(l_maxFall) - jf(l_change))) + jf(Math__s_sqrt_1(jr_dmax(jd(0.0), jd(jf(jd(jf(jd(jf(l_change) * jf(l_change))) + jf(l_energy))) - jf(jd(jf(l_maxFall) * jf(l_maxFall)))))))), jfm); }
    return 0;
}
GDPlatformerTrajectory__s_crossingTime_6 :: proc(p_y: i64, p_descending: i64, p_sustain: i64, p_speed: i64, p_gravity: i64, p_maxFall: i64) -> i64 {
    if GDPlatformerTrajectory__sinit != 1 { GDPlatformerTrajectory__clinit(); if jexc != 0 { return 0; } }
    l_y: i64 = p_y;
    l_descending: i64 = p_descending;
    l_sustain: i64 = p_sustain;
    l_speed: i64 = p_speed;
    l_gravity: i64 = p_gravity;
    l_maxFall: i64 = p_maxFall;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jf(l_gravity) <= jf(jd(0.0)))) || jt(jb(jf(l_maxFall) <= jf(jd(0.0)))))), jfm) {
            { return jd(0.0); }
        }
        l_peak: i64 = GDPlatformerTrajectory__s_peakTime_4(l_sustain, l_speed, l_gravity, l_maxFall);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf(l_y) <= jf((jx(GDPlatformerTrajectory__s_jumpY_5(l_peak, l_sustain, l_speed, l_gravity, l_maxFall)) or_break jbody)))), jfm) {
            { return jr_tv(l_peak, jfm); }
        }
        if jr_tv(jt(jb(jt(jnot(l_descending)) && jt(jb(jf(l_y) >= jf(jd(0.0)))))), jfm) {
            { return jd(0.0); }
        }
        l_left: i64 = (l_peak if jt(l_descending) else jd(0.0));
        l_right: i64 = (jr_dmax(jd(jf(l_sustain) + jf(jd(jf(l_speed) / jf(l_gravity)))), jd(jf(l_maxFall) / jf(l_gravity))) if jt(l_descending) else l_peak);
        jr_tpop(jfm);
        if jr_tv(jt(l_descending), jfm) {
            l_terminalY: i64 = GDPlatformerTrajectory__s_jumpY_5(l_right, l_sustain, l_speed, l_gravity, l_maxFall);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf(l_y) >= jf(l_terminalY))), jfm) {
                { return jr_tv(jd(jf(l_right) + jf(jd(jf((jd(jf(l_y) - jf(l_terminalY)))) / jf(l_maxFall)))), jfm); }
            }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < 48)), jfm) { break; }
            l_middle: i64 = jd(jf((jd(jf(l_left) + jf(l_right)))) / jf(jd(2.0)));
            jr_tpop(jfm);
            if jr_tv(jt(jb((jb(jf((jx(GDPlatformerTrajectory__s_jumpY_5(l_middle, l_sustain, l_speed, l_gravity, l_maxFall)) or_break jbody)) < jf(l_y))) == l_descending)), jfm) {
                l_left = l_middle;
                jr_tpop(jfm);
            } else {
                l_right = l_middle;
                jr_tpop(jfm);
            }
            }
        }
        { return jr_tv(jd(jf((jd(jf(l_left) + jf(l_right)))) / jf(jd(2.0))), jfm); }
    }
    return 0;
}

