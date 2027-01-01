// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer

// jclass GDRectanglePath extends Object
// jfield GDRectanglePath left right top bottom horizontal vertical progress easing previousX previousY clockwise
// jref GDRectanglePath easing
// jprivate GDRectanglePath duration_0
// jprivate GDRectanglePath edge_0
// jprivate GDRectanglePath ease_1
GDRectanglePath__sinit: i64 = 0;
GDRectanglePath__sv_EMPTY: i64 = 0;
GDRectanglePath__sget_EMPTY :: proc() -> i64 { if GDRectanglePath__sinit != 1 { GDRectanglePath__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDRectanglePath__sv_EMPTY); }
GDRectanglePath__sset_EMPTY :: proc(v: i64) -> i64 { if GDRectanglePath__sinit != 1 { GDRectanglePath__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDRectanglePath__sv_EMPTY, v); return v; }
GDRectanglePath__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDRectanglePath__sv_EMPTY, GDRectanglePath__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRectanglePath__clinit :: proc() -> i64 {
    if GDRectanglePath__sinit != 0 { return jr_classInitAgain(GDRectanglePath__sinit, "org.allbinary.game.layer.GDRectanglePath"); }
    GDRectanglePath__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDRectanglePath__sinit = 2; return 0; }
    GDRectanglePath__sbody();
    if jexc != 0 { GDRectanglePath__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDRectanglePath__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRectanglePath__uset_easing(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDRectanglePath__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDRectanglePath__initFields(this);
    return 0;
}
GDRectanglePath__new_0 :: proc() -> i64 {
    if GDRectanglePath__sinit != 1 { GDRectanglePath__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRectanglePath, jsize_GDRectanglePath);
    GDRectanglePath__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRectanglePath__init_8 :: proc(this: i64, p_layer: i64, p_width: i64, p_height: i64, p_horizontal: i64, p_vertical: i64, p_clockwise: i64, p_corner: i64, p_easing: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_horizontal: i64 = p_horizontal;
    l_vertical: i64 = p_vertical;
    l_clockwise: i64 = p_clockwise;
    l_corner: i64 = p_corner;
    l_easing: i64 = p_easing;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDRectanglePath__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDRectanglePath__uset_previousX(this, (jx(jm_getXP_0(l_layer)) or_break jbody));
        jr_tpop(jfm);
        GDRectanglePath__uset_previousY(this, (jx(jm_getYP_0(l_layer)) or_break jbody));
        jr_tpop(jfm);
        GDRectanglePath__uset_left(this, jd(jf(jl2d(GDRectanglePath__uget_previousX(this))) - jf(((l_width if jt((jx(jm_contains_1(l_corner, jr_str("right"))) or_break jbody)) else jd(0.0))))));
        jr_tpop(jfm);
        GDRectanglePath__uset_top(this, jd(jf(jl2d(GDRectanglePath__uget_previousY(this))) - jf(((l_height if jt((jx(jm_startsWith_1(l_corner, jr_str("Bottom"))) or_break jbody)) else jd(0.0))))));
        jr_tpop(jfm);
        GDRectanglePath__uset_right(this, jd(jf(GDRectanglePath__uget_left(this)) + jf(l_width)));
        jr_tpop(jfm);
        GDRectanglePath__uset_bottom(this, jd(jf(GDRectanglePath__uget_top(this)) + jf(l_height)));
        jr_tpop(jfm);
        GDRectanglePath__uset_horizontal(this, jr_dmax(jd(0.001), l_horizontal));
        jr_tpop(jfm);
        GDRectanglePath__uset_vertical(this, jr_dmax(jd(0.001), l_vertical));
        jr_tpop(jfm);
        GDRectanglePath__uset_clockwise(this, l_clockwise);
        jr_tpop(jfm);
        GDRectanglePath__uset_easing(this, l_easing);
        jr_tpop(jfm);
        jm_corner_1(this, l_corner);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDRectanglePath__new_8 :: proc(p_layer: i64, p_width: i64, p_height: i64, p_horizontal: i64, p_vertical: i64, p_clockwise: i64, p_corner: i64, p_easing: i64) -> i64 {
    if GDRectanglePath__sinit != 1 { GDRectanglePath__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRectanglePath, jsize_GDRectanglePath);
    GDRectanglePath__init_8(this, p_layer, p_width, p_height, p_horizontal, p_vertical, p_clockwise, p_corner, p_easing);
    if jexc != 0 { return 0; }
    return this;
}
GDRectanglePath__m_duration_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jd(jf(jd(2.0)) * jf((jd(jf(GDRectanglePath__uget_horizontal(this)) + jf(GDRectanglePath__uget_vertical(this)))))), jfm); }
    return 0;
}
GDRectanglePath__m_nearestCorner_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        l_rightSide: i64 = jb(jf(jr_dabs(jd(jf(GDRectanglePath__uget_right(this)) - jf(l_x)))) < jf(jr_dabs(jd(jf(GDRectanglePath__uget_left(this)) - jf(l_x)))));
        jr_tpop(jfm);
        l_bottomSide: i64 = jb(jf(jr_dabs(jd(jf(GDRectanglePath__uget_bottom(this)) - jf(l_y)))) < jf(jr_dabs(jd(jf(GDRectanglePath__uget_top(this)) - jf(l_y)))));
        jr_tpop(jfm);
        if jr_tv(jt(l_bottomSide), jfm) {
            jm_corner_1(this, (jr_str("Bottom-right corner") if jt(l_rightSide) else jr_str("Bottom-left corner")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_corner_1(this, (jr_str("Top-right corner") if jt(l_rightSide) else jr_str("Top-left corner")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDRectanglePath__m_corner_1 :: proc(this: i64, p_corner: i64) -> i64 {
    l_corner: i64 = p_corner;
    jfm := jr_enter();
    jbody: {
        jsw_1: {
            jswitch_1 := jr_own(l_corner); defer jr_ldrop(&jswitch_1); jr_tpop(jfm);
            if jr_seq(jswitch_1, jr_str("Top-right corner")) {
                GDRectanglePath__uset_progress(this, jd(jf(GDRectanglePath__uget_horizontal(this)) / jf((jx(jm_duration_0(this)) or_break jbody))));
                jr_tpop(jfm);
                { break jsw_1; }
            } else if jr_seq(jswitch_1, jr_str("Bottom-right corner")) {
                GDRectanglePath__uset_progress(this, jd(0.5));
                jr_tpop(jfm);
                { break jsw_1; }
            } else if jr_seq(jswitch_1, jr_str("Bottom-left corner")) {
                GDRectanglePath__uset_progress(this, jd(jf(jd(0.5)) + jf(jd(jf(GDRectanglePath__uget_horizontal(this)) / jf((jx(jm_duration_0(this)) or_break jbody))))));
                jr_tpop(jfm);
                { break jsw_1; }
            } else {
                GDRectanglePath__uset_progress(this, jd(0.0));
                jr_tpop(jfm);
            }
        }
    }
    return 0;
}
GDRectanglePath__m_edge_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        l_t: i64 = jd(jf(GDRectanglePath__uget_progress(this)) * jf(jm_duration_0(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf(l_t) < jf(GDRectanglePath__uget_horizontal(this)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jf(l_t) < jf(jd(jf(GDRectanglePath__uget_horizontal(this)) + jf(GDRectanglePath__uget_vertical(this)))))), jfm) {
            { return 1; }
        }
        if jr_tv(jt(jb(jf(l_t) < jf(jd(jf(jd(jf(jd(2.0)) * jf(GDRectanglePath__uget_horizontal(this)))) + jf(GDRectanglePath__uget_vertical(this)))))), jfm) {
            { return 2; }
        }
        { return 3; }
    return 0;
}
GDRectanglePath__m_matches_1 :: proc(this: i64, p_condition: i64) -> i64 {
    l_condition: i64 = p_condition;
    jfm := jr_enter();
        l_edge: i64 = jm_edge_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_moving: i64 = jirem((ji(l_edge + ((0 if jt(GDRectanglePath__uget_clockwise(this)) else 2)))), 4);
        jr_tpop(jfm);
        jsw_2: {
            jswitch_2 := jr_own(l_condition); defer jr_ldrop(&jswitch_2); jr_tpop(jfm);
            if jr_seq(jswitch_2, jr_str("IsMovingClockwise")) {
                { return jr_tv(GDRectanglePath__uget_clockwise(this), jfm); }
            } else if jr_seq(jswitch_2, jr_str("IsMovingRight")) {
                { return jr_tv(jb(l_moving == 0), jfm); }
            } else if jr_seq(jswitch_2, jr_str("IsMovingDown")) {
                { return jr_tv(jb(l_moving == 1), jfm); }
            } else if jr_seq(jswitch_2, jr_str("IsMovingLeft")) {
                { return jr_tv(jb(l_moving == 2), jfm); }
            } else if jr_seq(jswitch_2, jr_str("IsMovingUp")) {
                { return jr_tv(jb(l_moving == 3), jfm); }
            } else if jr_seq(jswitch_2, jr_str("IsOnTop")) {
                { return jr_tv(jb(l_edge == 0), jfm); }
            } else if jr_seq(jswitch_2, jr_str("IsOnRight")) {
                { return jr_tv(jb(l_edge == 1), jfm); }
            } else if jr_seq(jswitch_2, jr_str("IsOnBottom")) {
                { return jr_tv(jb(l_edge == 2), jfm); }
            } else if jr_seq(jswitch_2, jr_str("IsOnLeft")) {
                { return jr_tv(jb(l_edge == 3), jfm); }
            } else {
                jthrow(IllegalArgumentException__new_1(l_condition));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDRectanglePath__m_value_1 :: proc(this: i64, p_property: i64) -> i64 {
    l_property: i64 = p_property;
    jfm := jr_enter();
        jsw_3: {
            jswitch_3 := jr_own(l_property); defer jr_ldrop(&jswitch_3); jr_tpop(jfm);
            if jr_seq(jswitch_3, jr_str("HorizontalEdgeDuration")) {
                { return jr_tv(GDRectanglePath__uget_horizontal(this), jfm); }
            } else if jr_seq(jswitch_3, jr_str("VerticalEdgeDuration")) {
                { return jr_tv(GDRectanglePath__uget_vertical(this), jfm); }
            } else if jr_seq(jswitch_3, jr_str("Left")) {
                { return jr_tv(GDRectanglePath__uget_left(this), jfm); }
            } else if jr_seq(jswitch_3, jr_str("Right")) {
                { return jr_tv(GDRectanglePath__uget_right(this), jfm); }
            } else if jr_seq(jswitch_3, jr_str("Top")) {
                { return jr_tv(GDRectanglePath__uget_top(this), jfm); }
            } else if jr_seq(jswitch_3, jr_str("Bottom")) {
                { return jr_tv(GDRectanglePath__uget_bottom(this), jfm); }
            } else if jr_seq(jswitch_3, jr_str("Width")) {
                { return jr_tv(jd(jf(GDRectanglePath__uget_right(this)) - jf(GDRectanglePath__uget_left(this))), jfm); }
            } else if jr_seq(jswitch_3, jr_str("Height")) {
                { return jr_tv(jd(jf(GDRectanglePath__uget_bottom(this)) - jf(GDRectanglePath__uget_top(this))), jfm); }
            } else if jr_seq(jswitch_3, jr_str("LoopDuration")) {
                { return jr_tv(jm_duration_0(this), jfm); }
            } else if jr_seq(jswitch_3, jr_str("CurrentTime")) {
                { return jr_tv(jd(jf(GDRectanglePath__uget_progress(this)) * jf(jm_duration_0(this))), jfm); }
            } else {
                jthrow(IllegalArgumentException__new_1(l_property));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDRectanglePath__m_toggle_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDRectanglePath__uset_clockwise(this, jnot(GDRectanglePath__uget_clockwise(this)));
        jr_tpop(jfm);
    return 0;
}
GDRectanglePath__m_set_2 :: proc(this: i64, p_property: i64, p_value: i64) -> i64 {
    l_property: i64 = p_property;
    l_value: i64 = p_value;
    jfm := jr_enter();
        jsw_4: {
            jswitch_4 := jr_own(l_property); defer jr_ldrop(&jswitch_4); jr_tpop(jfm);
            if jr_seq(jswitch_4, jr_str("SetLeft")) {
                GDRectanglePath__uset_left(this, l_value);
                jr_tpop(jfm);
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("SetRight")) {
                GDRectanglePath__uset_right(this, l_value);
                jr_tpop(jfm);
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("SetTop")) {
                GDRectanglePath__uset_top(this, l_value);
                jr_tpop(jfm);
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("SetBottom")) {
                GDRectanglePath__uset_bottom(this, l_value);
                jr_tpop(jfm);
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("SetHorizontalEdgeDuration")) {
                GDRectanglePath__uset_horizontal(this, jr_dmax(jd(0.001), l_value));
                jr_tpop(jfm);
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("SetVerticalEdgeDuration")) {
                GDRectanglePath__uset_vertical(this, jr_dmax(jd(0.001), l_value));
                jr_tpop(jfm);
                { break jsw_4; }
            } else {
                jthrow(IllegalArgumentException__new_1(l_property));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDRectanglePath__m_ease_1 :: proc(this: i64, p_t: i64) -> i64 {
    l_t: i64 = p_t;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_equals_1(jr_str("easeInOutSine"), GDRectanglePath__uget_easing(this))) or_break jbody)), jfm) {
            { return jr_tv(jd(jf((jd(jf(jd(1.0)) - jf(Math__s_cos_1(jd(jf(Math__sget_PI()) * jf(l_t))))))) * jf(jd(0.5))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("easeInOutBack"), GDRectanglePath__uget_easing(this))) or_break jbody)), jfm) {
            l_s: i64 = jd(jf(jd(1.70158)) * jf(jd(1.525)));
            jr_tpop(jfm);
            l_x: i64 = (jd(jf(jd(2.0)) * jf(l_t)) if jt(jb(jf(l_t) < jf(jd(0.5)))) else jd(jf(jd(jf(jd(2.0)) * jf(l_t))) - jf(jd(2.0))));
            jr_tpop(jfm);
            { return jr_tv((jd(jf(jd(jf(jd(jf(l_x) * jf(l_x))) * jf((jd(jf(jd(jf((jd(jf(l_s) + jf(jd(1.0))))) * jf(l_x))) - jf(l_s)))))) / jf(jd(2.0))) if jt(jb(jf(l_t) < jf(jd(0.5)))) else jd(jf((jd(jf(jd(jf(jd(jf(l_x) * jf(l_x))) * jf((jd(jf(jd(jf((jd(jf(l_s) + jf(jd(1.0))))) * jf(l_x))) + jf(l_s)))))) + jf(jd(2.0))))) / jf(jd(2.0)))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("easeInOutQuad"), GDRectanglePath__uget_easing(this))) or_break jbody)), jfm) {
            { return jr_tv((jd(jf(jd(jf(jd(2.0)) * jf(l_t))) * jf(l_t)) if jt(jb(jf(l_t) < jf(jd(0.5)))) else jd(jf(jd(1.0)) - jf(jd(jf(jd(jf(jd(2.0)) * jf((jd(jf(jd(1.0)) - jf(l_t)))))) * jf((jd(jf(jd(1.0)) - jf(l_t)))))))), jfm); }
        }
        { return jr_tv(l_t, jfm); }
    }
    return 0;
}
GDRectanglePath__m_step_2 :: proc(this: i64, p_layer: i64, p_millis: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_millis: i64 = p_millis;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(this == GDRectanglePath__sget_EMPTY())), jfm) {
            { return 0; }
        }
        l_dx: i64 = ji(jm_getXP_0(l_layer) - GDRectanglePath__uget_previousX(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = ji(jm_getYP_0(l_layer) - GDRectanglePath__uget_previousY(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDRectanglePath__uset_left(this, jd(jf(GDRectanglePath__uget_left(this)) + jf(jl2d(l_dx))));
        jr_tpop(jfm);
        GDRectanglePath__uset_right(this, jd(jf(GDRectanglePath__uget_right(this)) + jf(jl2d(l_dx))));
        jr_tpop(jfm);
        GDRectanglePath__uset_top(this, jd(jf(GDRectanglePath__uget_top(this)) + jf(jl2d(l_dy))));
        jr_tpop(jfm);
        GDRectanglePath__uset_bottom(this, jd(jf(GDRectanglePath__uget_bottom(this)) + jf(jl2d(l_dy))));
        jr_tpop(jfm);
        l_time: i64 = jd(jf(jm_duration_0(this)) * jf(GDRectanglePath__uget_progress(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_edge: i64 = jm_edge_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = GDRectanglePath__uget_left(this);
        jr_tpop(jfm);
        l_y: i64 = GDRectanglePath__uget_top(this);
        jr_tpop(jfm);
        l_width: i64 = jd(jf(GDRectanglePath__uget_right(this)) - jf(GDRectanglePath__uget_left(this)));
        jr_tpop(jfm);
        l_height: i64 = jd(jf(GDRectanglePath__uget_bottom(this)) - jf(GDRectanglePath__uget_top(this)));
        jr_tpop(jfm);
        jsw_5: {
            jswitch_5 := jr_tv(l_edge, jfm);
            if jswitch_5 == 0 {
                l_x = jd(jf(l_x) + jf(jd(jf(l_width) * jf(jm_ease_1(this, jd(jf(l_time) / jf(GDRectanglePath__uget_horizontal(this))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_5; }
            } else if jswitch_5 == 1 {
                l_x = GDRectanglePath__uget_right(this);
                jr_tpop(jfm);
                l_y = jd(jf(l_y) + jf(jd(jf(l_height) * jf(jm_ease_1(this, jd(jf((jd(jf(l_time) - jf(GDRectanglePath__uget_horizontal(this))))) / jf(GDRectanglePath__uget_vertical(this))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_5; }
            } else if jswitch_5 == 2 {
                l_y = GDRectanglePath__uget_bottom(this);
                jr_tpop(jfm);
                l_x = jd(jf(GDRectanglePath__uget_right(this)) - jf(jd(jf(l_width) * jf(jm_ease_1(this, jd(jf((jd(jf(jd(jf(l_time) - jf(GDRectanglePath__uget_horizontal(this)))) - jf(GDRectanglePath__uget_vertical(this))))) / jf(GDRectanglePath__uget_horizontal(this))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_5; }
            } else if jswitch_5 == 3 {
                l_y = jd(jf(GDRectanglePath__uget_bottom(this)) - jf(jd(jf(l_height) * jf(jm_ease_1(this, jd(jf((jd(jf(jd(jf(l_time) - jf(jd(jf(jd(2.0)) * jf(GDRectanglePath__uget_horizontal(this)))))) - jf(GDRectanglePath__uget_vertical(this))))) / jf(GDRectanglePath__uget_vertical(this))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_5; }
            } else {
                jthrow(IllegalStateException__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        GDRectanglePath__uset_previousX(this, ji(Math__s_round_1(l_x)));
        jr_tpop(jfm);
        GDRectanglePath__uset_previousY(this, ji(Math__s_round_1(l_y)));
        jr_tpop(jfm);
        jm_setX_b_1((jx(jgetf_gdObject(l_layer)) or_break jbody), GDRectanglePath__uget_previousX(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setY_b_1((jx(jgetf_gdObject(l_layer)) or_break jbody), GDRectanglePath__uget_previousY(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updatePosition_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDRectanglePath__uset_progress(this, jd(jf(GDRectanglePath__uget_progress(this)) + jf(jd(jf(jl2d(jlmul(((1 if jt(GDRectanglePath__uget_clockwise(this)) else (-1))), l_millis))) / jf((jd(jf(jd(1000.0)) * jf((jx(jm_duration_0(this)) or_break jbody)))))))));
        jr_tpop(jfm);
        GDRectanglePath__uset_progress(this, jd(jf(GDRectanglePath__uget_progress(this)) - jf(Math__s_floor_1(GDRectanglePath__uget_progress(this)))));
        jr_tpop(jfm);
    }
    return 0;
}

