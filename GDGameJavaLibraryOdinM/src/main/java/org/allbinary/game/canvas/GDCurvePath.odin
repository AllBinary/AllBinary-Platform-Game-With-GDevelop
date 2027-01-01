// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.HashMap
// jimport java.util.WeakHashMap
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDCurvePath extends Object
// jfield GDCurvePath paths motions
// jref GDCurvePath paths motions
GDCurvePath__sinit: i64 = 0;
GDCurvePath__clinit :: proc() -> i64 {
    if GDCurvePath__sinit != 0 { return jr_classInitAgain(GDCurvePath__sinit, "org.allbinary.game.canvas.GDCurvePath"); }
    GDCurvePath__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDCurvePath__sinit = 2; }
    return 0;
}
GDCurvePath__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDCurvePath__uset_paths(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDCurvePath__uset_motions(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDCurvePath__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDCurvePath__initFields(this);
}
GDCurvePath__new_0 :: proc() -> i64 {
    if GDCurvePath__sinit != 1 { GDCurvePath__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDCurvePath, jsize_GDCurvePath);
    GDCurvePath__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDCurvePath__m_create_2 :: proc(this: i64, p_name: i64, p_svg: i64) -> i64 {
    l_name: i64 = p_name;
    l_svg: i64 = p_svg;
    jfm := jr_enter();
        l_track: i64 = jr_own(Track__new_0()); defer jr_ldrop(&l_track);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_parse_1(l_track, l_svg);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDCurvePath__uget_paths(this), l_name, l_track);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDCurvePath__m_endpoint_2 :: proc(this: i64, p_name: i64, p_horizontal: i64) -> i64 {
    l_name: i64 = p_name;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDCurvePath__uget_paths(this), l_name)) or_break jbody))), jfm) {
            { return jd(0.0); }
        }
        l_track: i64 = jr_own(jm_get_1(GDCurvePath__uget_paths(this), l_name)); defer jr_ldrop(&l_track);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((jgetf_x(l_track) if jt(l_horizontal) else jgetf_y(l_track)), jfm); }
    }
    return 0;
}
GDCurvePath__m_scale_3 :: proc(this: i64, p_name: i64, p_x: i64, p_y: i64) -> i64 {
    l_name: i64 = p_name;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_result: i64 = jr_own(Track__new_0()); defer jr_ldrop(&l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_6 := jr_own((jx(jgetf_points(jm_get_1(GDCurvePath__uget_paths(this), l_name))) or_break jbody)); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
            jiterator_6 := jr_own(jm_iterator_0(jiterable_6)); defer jr_ldrop(&jiterator_6); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_6), jfm) != 0 {
                l_point: i64 = jr_own(jm_next_0(jiterator_6)); defer jr_ldrop(&l_point); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_add_2(l_result, jd(jf(l_x) * jf(jr_aget(l_point, 0))), jd(jf(l_y) * jf((jx(jr_aget(l_point, 1)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        jm_put_2(GDCurvePath__uget_paths(this), l_name, l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDCurvePath__m_assign_3 :: proc(this: i64, p_owner: i64, p_name: i64, p_repeat: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_name: i64 = p_name;
    l_repeat: i64 = p_repeat;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDCurvePath__uget_motions(this), l_owner, (jx(Motion__new_3((jx(jm_get_1(GDCurvePath__uget_paths(this), l_name)) or_break jbody), l_owner, l_repeat)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDCurvePath__m_position_2 :: proc(this: i64, p_owner: i64, p_offset: i64) -> i64 {
    l_owner: i64 = jr_own(p_owner); defer jr_ldrop(&l_owner);
    l_offset: i64 = p_offset;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDCurvePath__uget_motions(this), l_owner)) or_break jbody)), jfm) {
            jsetf_offset((jx(jm_get_1(GDCurvePath__uget_motions(this), l_owner)) or_break jbody), l_offset);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDCurvePath__m_accelerate_3 :: proc(this: i64, p_owner: i64, p_target: i64, p_amount: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_target: i64 = p_target;
    l_amount: i64 = p_amount;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDCurvePath__uget_motions(this), l_owner)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_motion: i64 = jr_own(jm_get_1(GDCurvePath__uget_motions(this), l_owner)); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_target(l_motion, l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_acceleration(l_motion, jr_dabs(l_amount));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDCurvePath__m_speed_1 :: proc(this: i64, p_owner: i64) -> i64 {
    l_owner: i64 = p_owner;
    jfm := jr_enter();
    jbody: {
        { return jr_tv((jgetf_speed(jm_get_1(GDCurvePath__uget_motions(this), l_owner)) if jt((jx(jm_containsKey_1(GDCurvePath__uget_motions(this), l_owner)) or_break jbody)) else jd(0.0)), jfm); }
    }
    return 0;
}
GDCurvePath__m_angle_1 :: proc(this: i64, p_owner: i64) -> i64 {
    l_owner: i64 = p_owner;
    jfm := jr_enter();
    jbody: {
        { return jr_tv((jgetf_angle(jm_get_1(GDCurvePath__uget_motions(this), l_owner)) if jt((jx(jm_containsKey_1(GDCurvePath__uget_motions(this), l_owner)) or_break jbody)) else jd(0.0)), jfm); }
    }
    return 0;
}
GDCurvePath__m_step_2 :: proc(this: i64, p_layer: i64, p_delta: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_delta: i64 = p_delta;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDCurvePath__uget_motions(this), l_layer)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_motion: i64 = jr_own(jm_get_1(GDCurvePath__uget_motions(this), l_layer)); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_change: i64 = jd(jf(jd(jf(jgetf_acceleration(l_motion)) * jf(jl2d(l_delta)))) / jf(jd(1000.0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_speed(l_motion, jd(jf(jgetf_speed(l_motion)) + jf(jr_dmax(jd(-jf(l_change)), jr_dmin(l_change, jd(jf(jgetf_target(l_motion)) - jf((jx(jgetf_speed(l_motion)) or_break jbody))))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_track: i64 = jr_own(jgetf_track(l_motion)); defer jr_ldrop(&l_track);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_offset(l_motion, jd(jf(jgetf_offset(l_motion)) + jf(jd(jf(jd(jf((jx(jgetf_speed(l_motion)) or_break jbody)) * jf(jl2d(l_delta)))) / jf(jd(1000.0))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jgetf_repeat(l_motion)) or_break jbody)), jfm) {
            jsetf_offset(l_motion, jd(jf(jgetf_offset(l_motion)) - jf(jd(jf(Math__s_floor_1(jd(jf(jgetf_offset(l_motion)) / jf(jr_alen(l_track))))) * jf((jx(jr_alen(l_track)) or_break jbody))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jsetf_offset(l_motion, jr_dmax(jd(0.0), jr_dmin(jr_alen(l_track), (jx(jgetf_offset(l_motion)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_high: i64 = ji(jm_size_0((jx(jgetf_points(l_track)) or_break jbody)) - 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_low: i64 = 0;
        for jr_tv(jt(jb(ji(l_high - l_low) > 1)), jfm) {
            l_middle: i64 = jidiv((ji(l_high + l_low)), 2);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(jr_aget(jm_get_1((jx(jgetf_points(l_track)) or_break jbody), l_middle), 2)) < jf((jx(jgetf_offset(l_motion)) or_break jbody)))), jfm) {
                l_low = l_middle;
                jr_tpop(jfm);
            } else {
                l_high = l_middle;
                jr_tpop(jfm);
            }
        }
        l_a: i64 = jr_own(jm_get_1((jx(jgetf_points(l_track)) or_break jbody), l_low)); defer jr_ldrop(&l_a);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_b: i64 = jr_own(jm_get_1((jx(jgetf_points(l_track)) or_break jbody), l_high)); defer jr_ldrop(&l_b);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_t: i64 = jd(jf((jd(jf(jgetf_offset(l_motion)) - jf(jr_aget(l_a, 2))))) / jf(jr_dmax(jd(0.000001), jd(jf(jr_aget(l_b, 2)) - jf(jr_aget(l_a, 2))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_angle(l_motion, jd(jf(Math__s_toDegrees_1(Math__s_atan2_2(jd(jf(jr_aget(l_b, 1)) - jf(jr_aget(l_a, 1))), jd(jf(jr_aget(l_b, 0)) - jf(jr_aget(l_a, 0)))))) + jf(jl2d(((180 if jt(jb(jf((jx(jgetf_speed(l_motion)) or_break jbody)) < jf(jd(0.0)))) else 0))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf((jx(jgetf_angle(l_motion)) or_break jbody)) < jf(jd(0.0)))), jfm) {
            jsetf_angle(l_motion, jd(jf(jgetf_angle(l_motion)) + jf(jl2d(360))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_setX_b_1(jgetf_gdObject(l_layer), ji(Math__s_round_1(jd(jf(jd(jf(jgetf_x(l_motion)) + jf(jr_aget(l_a, 0)))) + jf(jd(jf((jd(jf(jr_aget(l_b, 0)) - jf((jx(jr_aget(l_a, 0)) or_break jbody))))) * jf(l_t)))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setY_b_1(jgetf_gdObject(l_layer), ji(Math__s_round_1(jd(jf(jd(jf(jgetf_y(l_motion)) + jf(jr_aget(l_a, 1)))) + jf(jd(jf((jd(jf(jr_aget(l_b, 1)) - jf((jx(jr_aget(l_a, 1)) or_break jbody))))) * jf(l_t)))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updatePosition_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Track extends Object
// jfield Track points length x y cx cy
// jref Track points
// jouter Track GDCurvePath
Track__sinit: i64 = 0;
Track__clinit :: proc() -> i64 {
    if Track__sinit != 0 { return jr_classInitAgain(Track__sinit, "org.allbinary.game.canvas.GDCurvePath$Track"); }
    Track__sinit = 1;
    Object__clinit();
    if jexc != 0 { Track__sinit = 2; }
    return 0;
}
Track__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Track__uset_points(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
Track__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Track__initFields(this);
}
Track__new_0 :: proc() -> i64 {
    if Track__sinit != 1 { Track__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Track, jsize_Track);
    Track__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Track__m_add_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(Track__uget_points(this))) or_break jbody))), jfm) {
                Track__uset_length(this, jd(jf(Track__uget_length(this)) + jf(Math__s_hypot_2(jd(jf(l_x) - jf(Track__uget_x(this))), jd(jf(l_y) - jf(Track__uget_y(this)))))));
                jr_tpop(jfm);
            }
            Track__uset_x(this, l_x);
            jr_tpop(jfm);
            Track__uset_y(this, l_y);
            jr_tpop(jfm);
            jm_add_1(Track__uget_points(this), jr_arrayOf([]i64{l_x, l_y, Track__uget_length(this)}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Track__m_cubic_6 :: proc(this: i64, p_a: i64, p_b: i64, p_c: i64, p_d: i64, p_e: i64, p_f: i64) -> i64 {
    l_a: i64 = p_a;
    l_b: i64 = p_b;
    l_c: i64 = p_c;
    l_d: i64 = p_d;
    l_e: i64 = p_e;
    l_f: i64 = p_f;
    jfm := jr_enter();
            l_startX: i64 = Track__uget_x(this);
            jr_tpop(jfm);
            l_startY: i64 = Track__uget_y(this);
            jr_tpop(jfm);
            if true {
                l_i: i64 = 1; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_i <= 48)), jfm) { break; }
                l_t: i64 = jd(jf(jl2d(l_i)) / jf(jd(48.0)));
                jr_tpop(jfm);
                l_u: i64 = jd(jf(jd(1.0)) - jf(l_t));
                jr_tpop(jfm);
                jm_add_2(this, jd(jf(jd(jf(jd(jf(jd(jf(jd(jf(jd(jf(l_u) * jf(l_u))) * jf(l_u))) * jf(l_startX))) + jf(jd(jf(jd(jf(jd(jf(jd(jf(jd(3.0)) * jf(l_u))) * jf(l_u))) * jf(l_t))) * jf(l_a))))) + jf(jd(jf(jd(jf(jd(jf(jd(jf(jd(3.0)) * jf(l_u))) * jf(l_t))) * jf(l_t))) * jf(l_c))))) + jf(jd(jf(jd(jf(jd(jf(l_t) * jf(l_t))) * jf(l_t))) * jf(l_e)))), jd(jf(jd(jf(jd(jf(jd(jf(jd(jf(jd(jf(l_u) * jf(l_u))) * jf(l_u))) * jf(l_startY))) + jf(jd(jf(jd(jf(jd(jf(jd(jf(jd(3.0)) * jf(l_u))) * jf(l_u))) * jf(l_t))) * jf(l_b))))) + jf(jd(jf(jd(jf(jd(jf(jd(jf(jd(3.0)) * jf(l_u))) * jf(l_t))) * jf(l_t))) * jf(l_d))))) + jf(jd(jf(jd(jf(jd(jf(l_t) * jf(l_t))) * jf(l_t))) * jf(l_f)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            Track__uset_cx(this, l_c);
            jr_tpop(jfm);
            Track__uset_cy(this, l_d);
            jr_tpop(jfm);
    return 0;
}
Track__m_parse_1 :: proc(this: i64, p_svg: i64) -> i64 {
    l_svg: i64 = p_svg;
    jfm := jr_enter();
    jbody: {
            l_index: i64 = 0;
            l_mode: i64 = 77;
            l_values: i64 = jr_own(jr_newArray(6)); defer jr_ldrop(&l_values);
            jr_tpop(jfm);
            l_count: i64 = 0;
            for jr_tv(jt(jb(l_index < (jx(jm_length_0(l_svg)) or_break jbody))), jfm) {
                l_first: i64 = jm_charAt_1(l_svg, l_index);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(Character__s_isWhitespace_1(l_first)) or_break jbody)) || jt(jb(l_first == 44)))), jfm) {
                    l_index = ji(l_index + 1);
                    { continue; }
                }
                if jr_tv(jt((jx(Character__s_isLetter_1(l_first)) or_break jbody)), jfm) {
                    l_mode = l_first;
                    jr_tpop(jfm);
                    l_index = ji(l_index + 1);
                    if jr_tv(jt(jb(jt(jb(l_mode == 122)) || jt(jb(l_mode == 90)))), jfm) {
                        jm_add_2(this, (jx(jr_aget(jm_get_1(Track__uget_points(this), 0), 0)) or_break jbody), (jx(jr_aget(jm_get_1(Track__uget_points(this), 0), 1)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { continue; }
                }
                l_start: i64 = l_index;
                if jr_tv(jt(jb(jt(jb(l_first == 45)) || jt(jb(l_first == 43)))), jfm) {
                    l_index = ji(l_index + 1);
                }
                for jr_tv(jt(jb(jt(jb(l_index < (jx(jm_length_0(l_svg)) or_break jbody))) && jt((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_svg, l_index)) or_break jbody))) or_break jbody)))), jfm) {
                    l_index = ji(l_index + 1);
                }
                if jr_tv(jt(jb(jt(jb(l_index < (jx(jm_length_0(l_svg)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_svg, l_index)) or_break jbody) == 46)))), jfm) {
                    l_index = ji(l_index + 1);
                    for jr_tv(jt(jb(jt(jb(l_index < (jx(jm_length_0(l_svg)) or_break jbody))) && jt((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_svg, l_index)) or_break jbody))) or_break jbody)))), jfm) {
                        l_index = ji(l_index + 1);
                    }
                }
                l_base: i64 = (((Track__uget_x(this) if jt(jb(jirem(l_count, 2) == 0)) else Track__uget_y(this))) if jt(Character__s_isLowerCase_1(l_mode)) else jd(0.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(l_values, jr_postinc(&l_count), jd(jf(l_base) + jf((jx(Double__s_parseDouble_1((jx(jm_substring_2(l_svg, l_start, l_index)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsw_5: {
                    jswitch_5 := jr_tv((jx(Character__s_toUpperCase_1(l_mode)) or_break jbody), jfm);
                    if jswitch_5 == 77 || jswitch_5 == 76 {
                        if jr_tv(jt(jb(l_count == 2)), jfm) {
                            jm_add_2(this, jr_aget(l_values, 0), (jx(jr_aget(l_values, 1)) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_count = 0;
                            jr_tpop(jfm);
                        }
                        { break jsw_5; }
                    } else if jswitch_5 == 67 {
                        if jr_tv(jt(jb(l_count == 6)), jfm) {
                            jm_cubic_6(this, jr_aget(l_values, 0), jr_aget(l_values, 1), jr_aget(l_values, 2), jr_aget(l_values, 3), jr_aget(l_values, 4), (jx(jr_aget(l_values, 5)) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_count = 0;
                            jr_tpop(jfm);
                        }
                        { break jsw_5; }
                    } else if jswitch_5 == 83 {
                        if jr_tv(jt(jb(l_count == 4)), jfm) {
                            jm_cubic_6(this, jd(jf(jd(jf(jd(2.0)) * jf(Track__uget_x(this)))) - jf(Track__uget_cx(this))), jd(jf(jd(jf(jd(2.0)) * jf(Track__uget_y(this)))) - jf(Track__uget_cy(this))), jr_aget(l_values, 0), jr_aget(l_values, 1), jr_aget(l_values, 2), (jx(jr_aget(l_values, 3)) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_count = 0;
                            jr_tpop(jfm);
                        }
                        { break jsw_5; }
                    } else {
                        jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unsupported SVG command "), jr_strOfChar(l_mode))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
            }
            if jr_tv(jt(jb(jt(jb(l_count != 0)) || jt(jb(jf(Track__uget_length(this)) == jf(jd(0.0)))))), jfm) {
                jthrow(IllegalArgumentException__new_1(jr_str("Incomplete SVG path")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}

// jclass Motion extends Object
// jfield Motion track x y repeat speed target acceleration offset angle
// jref Motion track
// jouter Motion GDCurvePath
Motion__sinit: i64 = 0;
Motion__clinit :: proc() -> i64 {
    if Motion__sinit != 0 { return jr_classInitAgain(Motion__sinit, "org.allbinary.game.canvas.GDCurvePath$Motion"); }
    Motion__sinit = 1;
    Object__clinit();
    if jexc != 0 { Motion__sinit = 2; }
    return 0;
}
Motion__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Motion__init_3 :: proc(this: i64, p_track: i64, p_layer: i64, p_repeat: i64) -> i64 {
    l_track: i64 = p_track;
    l_layer: i64 = p_layer;
    l_repeat: i64 = p_repeat;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Motion__initFields(this);
    jfm := jr_enter();
    jbody: {
            Motion__uset_track(this, l_track);
            jr_tpop(jfm);
            Motion__uset_x(this, jd(jf(jl2d(jm_getXP_0(l_layer))) - jf((jx(jr_aget(jm_get_1((jx(jgetf_points(l_track)) or_break jbody), 0), 0)) or_break jbody))));
            jr_tpop(jfm);
            Motion__uset_y(this, jd(jf(jl2d(jm_getYP_0(l_layer))) - jf((jx(jr_aget(jm_get_1((jx(jgetf_points(l_track)) or_break jbody), 0), 1)) or_break jbody))));
            jr_tpop(jfm);
            Motion__uset_repeat(this, l_repeat);
            jr_tpop(jfm);
    }
    return 0;
}
Motion__new_3 :: proc(p_track: i64, p_layer: i64, p_repeat: i64) -> i64 {
    if Motion__sinit != 1 { Motion__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Motion, jsize_Motion);
    Motion__init_3(this, p_track, p_layer, p_repeat);
    if jexc != 0 { return 0; }
    return this;
}

