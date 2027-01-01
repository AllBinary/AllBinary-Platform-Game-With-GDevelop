// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.ArrayList
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.util.BasicArrayList

// jclass GDMinimap extends Object
// jfield GDMinimap dots pixels used count width height shiftX shiftY follow round rotate sweep speed focusX focusY angle radiusX radiusY scaleX scaleY
// jref GDMinimap dots pixels
// jprivate GDMinimap line_5
GDMinimap__sinit: i64 = 0;
GDMinimap__sv_NONE: i64 = 0;
GDMinimap__sget_NONE :: proc() -> i64 { if GDMinimap__sinit != 1 { GDMinimap__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDMinimap__sv_NONE); }
GDMinimap__sset_NONE :: proc(v: i64) -> i64 { if GDMinimap__sinit != 1 { GDMinimap__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDMinimap__sv_NONE, v); return v; }
GDMinimap__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDMinimap__sv_NONE, GDMinimap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDMinimap__clinit :: proc() -> i64 {
    if GDMinimap__sinit != 0 { return jr_classInitAgain(GDMinimap__sinit, "org.allbinary.game.layer.GDMinimap"); }
    GDMinimap__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDMinimap__sinit = 2; return 0; }
    GDMinimap__sbody();
    if jexc != 0 { GDMinimap__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDMinimap__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDMinimap__uset_dots(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDMinimap__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDMinimap__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDMinimap__initFields(this);
}
GDMinimap__new_0 :: proc() -> i64 {
    if GDMinimap__sinit != 1 { GDMinimap__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDMinimap, jsize_GDMinimap);
    GDMinimap__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDMinimap__m_begin_14 :: proc(this: i64, p_map: i64, p_follow: i64, p_round: i64, p_rotate: i64, p_padding: i64, p_range: i64, p_speed: i64, p_left: i64, p_top: i64, p_areaWidth: i64, p_areaHeight: i64, p_shiftX: i64, p_shiftY: i64, p_elapsed: i64) -> i64 {
    l_map: i64 = p_map;
    l_follow: i64 = p_follow;
    l_round: i64 = p_round;
    l_rotate: i64 = p_rotate;
    l_padding: i64 = p_padding;
    l_range: i64 = p_range;
    l_speed: i64 = p_speed;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_areaWidth: i64 = p_areaWidth;
    l_areaHeight: i64 = p_areaHeight;
    l_shiftX: i64 = p_shiftX;
    l_shiftY: i64 = p_shiftY;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        GDMinimap__uset_used(this, 0);
        jr_tpop(jfm);
        GDMinimap__uset_width(this, (jx(jgetf_width(jgetf_gdObject(l_map))) or_break jbody));
        jr_tpop(jfm);
        GDMinimap__uset_height(this, (jx(jgetf_height(jgetf_gdObject(l_map))) or_break jbody));
        jr_tpop(jfm);
        GDMinimap__uset_shiftX(this, l_shiftX);
        jr_tpop(jfm);
        GDMinimap__uset_shiftY(this, l_shiftY);
        jr_tpop(jfm);
        GDMinimap__uset_follow(this, l_follow);
        jr_tpop(jfm);
        GDMinimap__uset_round(this, l_round);
        jr_tpop(jfm);
        GDMinimap__uset_rotate(this, l_rotate);
        jr_tpop(jfm);
        GDMinimap__uset_speed(this, l_speed);
        jr_tpop(jfm);
        GDMinimap__uset_sweep(this, jr_drem((jd(jf(GDMinimap__uget_sweep(this)) + jf(jd(jf(jd(jf(jl2d(l_elapsed)) * jf(l_speed))) * jf(jd(0.001)))))), jd(360.0)));
        jr_tpop(jfm);
        GDMinimap__uset_focusX(this, jd(jf(l_left) + jf(jd(jf(l_areaWidth) / jf(jd(2.0))))));
        jr_tpop(jfm);
        GDMinimap__uset_focusY(this, jd(jf(l_top) + jf(jd(jf(l_areaHeight) / jf(jd(2.0))))));
        jr_tpop(jfm);
        GDMinimap__uset_angle(this, jd(0.0));
        jr_tpop(jfm);
        GDMinimap__uset_radiusX(this, jr_dmax(jd(1.0), jd(jf(jd(jf(jl2d(GDMinimap__uget_width(this))) / jf(jd(2.0)))) - jf(l_padding))));
        jr_tpop(jfm);
        GDMinimap__uset_radiusY(this, jr_dmax(jd(1.0), jd(jf(jd(jf(jl2d(GDMinimap__uget_height(this))) / jf(jd(2.0)))) - jf(l_padding))));
        jr_tpop(jfm);
        GDMinimap__uset_scaleX(this, jd(jf(GDMinimap__uget_radiusX(this)) / jf(jr_dmax(jd(1.0), (l_range if jt(l_follow) else jd(jf(l_areaWidth) / jf(jd(2.0))))))));
        jr_tpop(jfm);
        GDMinimap__uset_scaleY(this, jd(jf(GDMinimap__uget_radiusY(this)) / jf(jr_dmax(jd(1.0), (l_range if jt(l_follow) else jd(jf(l_areaHeight) / jf(jd(2.0))))))));
        jr_tpop(jfm);
    }
    return 0;
}
GDMinimap__m_focus_1 :: proc(this: i64, p_candidates: i64) -> i64 {
    l_candidates: i64 = p_candidates;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot(GDMinimap__uget_follow(this))) || jt(jb((jx(jm_size_0(l_candidates)) or_break jbody) == 0)))), jfm) {
            { return 0; }
        }
        l_target: i64 = jr_own(jm_get_1(l_candidates, 0)); defer jr_ldrop(&l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDMinimap__uset_focusX(this, jl2d(ji(ji(jm_CenterX_0((jx(jgetf_gdObject(l_target)) or_break jbody)) + GDMinimap__uget_shiftX(this)) - (jx(jgetf_viewOriginX(l_target)) or_break jbody))));
        jr_tpop(jfm);
        GDMinimap__uset_focusY(this, jl2d(ji(ji(jm_CenterY_0((jx(jgetf_gdObject(l_target)) or_break jbody)) + GDMinimap__uget_shiftY(this)) - (jx(jgetf_viewOriginY(l_target)) or_break jbody))));
        jr_tpop(jfm);
        if jr_tv(jt(GDMinimap__uget_rotate(this)), jfm) {
            GDMinimap__uset_angle(this, jl2d(ji(0 - (jx(jm_Angle_0((jx(jgetf_gdObject(l_target)) or_break jbody))) or_break jbody))));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDMinimap__m_mark_6 :: proc(this: i64, p_layers: i64, p_color: i64, p_shape: i64, p_size: i64, p_edge: i64, p_rotateMarker: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_color: i64 = p_color;
    l_shape: i64 = p_shape;
    l_size: i64 = p_size;
    l_edge: i64 = p_edge;
    l_rotateMarker: i64 = p_rotateMarker;
    jfm := jr_enter();
    jbody: {
        l_rgb: i64 = GDRichText__s_rgb_1(l_color);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_cos: i64 = Math__s_cos_1(Math__s_toRadians_1(GDMinimap__uget_angle(this)));
        jr_tpop(jfm);
        l_sin: i64 = Math__s_sin_1(Math__s_toRadians_1(GDMinimap__uget_angle(this)));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)), jfm) {
                { continue; }
            }
            l_dx: i64 = jd(jf(jl2d(ji(ji(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) + GDMinimap__uget_shiftX(this)) - jgetf_viewOriginX(l_layer)))) - jf(GDMinimap__uget_focusX(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dy: i64 = jd(jf(jl2d(ji(ji(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) + GDMinimap__uget_shiftY(this)) - jgetf_viewOriginY(l_layer)))) - jf(GDMinimap__uget_focusY(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_x: i64 = jd(jf((jd(jf(jd(jf(l_dx) * jf(l_cos))) - jf(jd(jf(l_dy) * jf(l_sin)))))) * jf(GDMinimap__uget_scaleX(this)));
            jr_tpop(jfm);
            l_y: i64 = jd(jf((jd(jf(jd(jf(l_dy) * jf(l_cos))) + jf(jd(jf(l_dx) * jf(l_sin)))))) * jf(GDMinimap__uget_scaleY(this)));
            jr_tpop(jfm);
            l_distance: i64 = (Math__s_hypot_2(jd(jf(l_x) / jf(GDMinimap__uget_radiusX(this))), jd(jf(l_y) / jf(GDMinimap__uget_radiusY(this)))) if jt(GDMinimap__uget_round(this)) else jr_dmax(jr_dabs(jd(jf(l_x) / jf(GDMinimap__uget_radiusX(this)))), jr_dabs(jd(jf(l_y) / jf(GDMinimap__uget_radiusY(this))))));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(l_distance) > jf(jd(1.0)))), jfm) {
                if jr_tv(jt(jnot(l_edge)), jfm) {
                    { continue; }
                }
                l_x = jd(jf(l_x) / jf(l_distance));
                jr_tpop(jfm);
                l_y = jd(jf(l_y) / jf(l_distance));
                jr_tpop(jfm);
            }
            if jr_tv(jt(jb(GDMinimap__uget_used(this) == (jx(jm_size_0(GDMinimap__uget_dots(this))) or_break jbody))), jfm) {
                jm_add_1(GDMinimap__uget_dots(this), jr_newArray(6));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_dot: i64 = jr_own(jm_get_1(GDMinimap__uget_dots(this), ji(GDMinimap__uset_used(this, ji(GDMinimap__uget_used(this) + 1)) - 1))); defer jr_ldrop(&l_dot);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_dot, 0, ji(Math__s_round_1(l_x)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_dot, 1, ji(Math__s_round_1(l_y)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_dot, 2, l_rgb);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_dot, 3, jr_lmax(1, ji(Math__s_round_1(jd(jf(l_size) / jf(jd(2.0)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_dot, 4, (4 if jt((jx(jm_equals_1(jr_str("Square"), l_shape)) or_break jbody)) else (3 if jt((jx(jm_equals_1(jr_str("Triangle"), l_shape)) or_break jbody)) else (10 if jt((jx(jm_equals_1(jr_str("Star"), l_shape)) or_break jbody)) else (8 if jt((jx(jm_equals_1(jr_str("Diamond"), l_shape)) or_break jbody)) else 0)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_dot, 5, ji(jr_d2i(GDMinimap__uget_angle(this)) + (((jx(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody) if jt(l_rotateMarker) else 0))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDMinimap__m_finish_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDMinimap__uset_count(this, GDMinimap__uget_used(this));
        jr_tpop(jfm);
    return 0;
}
GDMinimap__m_line_5 :: proc(this: i64, p_x1: i64, p_y1: i64, p_x2: i64, p_y2: i64, p_rgb: i64) -> i64 {
    l_x1: i64 = p_x1;
    l_y1: i64 = p_y1;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    l_rgb: i64 = p_rgb;
    jfm := jr_enter();
        l_length: i64 = jr_lmax(1, jr_lmax(jr_iabs(ji(l_x2 - l_x1)), jr_iabs(ji(l_y2 - l_y1))));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_i <= l_length)), jfm) { break; }
            l_x: i64 = ji(l_x1 + Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d((ji(l_x2 - l_x1))))) * jf(jd2f(jl2d(l_i)))))) / jf(jd2f(jl2d(l_length)))))));
            jr_tpop(jfm);
            l_y: i64 = ji(l_y1 + Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d((ji(l_y2 - l_y1))))) * jf(jd2f(jl2d(l_i)))))) / jf(jd2f(jl2d(l_length)))))));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x >= 0)) && jt(jb(l_x < GDMinimap__uget_width(this))))) && jt(jb(l_y >= 0)))) && jt(jb(l_y < GDMinimap__uget_height(this))))), jfm) {
                jr_aset(GDMinimap__uget_pixels(this), ji(ji(l_y * GDMinimap__uget_width(this)) + l_x), (ji(0xff000000) | l_rgb));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    return 0;
}
GDMinimap__m_paint_3 :: proc(this: i64, p_graphics: i64, p_left: i64, p_top: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(GDMinimap__uget_width(this) <= 0)) || jt(jb(GDMinimap__uget_height(this) <= 0)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jr_alen(GDMinimap__uget_pixels(this))) or_break jbody) != ji(GDMinimap__uget_width(this) * GDMinimap__uget_height(this)))), jfm) {
            GDMinimap__uset_pixels(this, (jx(jr_newArray(ji(GDMinimap__uget_width(this) * GDMinimap__uget_height(this)))) or_break jbody));
            jr_tpop(jfm);
        } else {
            Arrays__s_fill_2(GDMinimap__uget_pixels(this), 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_cx: i64 = jidiv(GDMinimap__uget_width(this), 2);
        jr_tpop(jfm);
        l_cy: i64 = jidiv(GDMinimap__uget_height(this), 2);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(GDMinimap__uget_speed(this)) != jf(jd(0.0)))), jfm) {
            jm_line_5(this, l_cx, l_cy, ji(l_cx + jr_d2i((jd(jf(GDMinimap__uget_radiusX(this)) * jf(Math__s_cos_1(Math__s_toRadians_1(GDMinimap__uget_sweep(this)))))))), ji(l_cy + jr_d2i((jd(jf(GDMinimap__uget_radiusY(this)) * jf(Math__s_sin_1(Math__s_toRadians_1(GDMinimap__uget_sweep(this)))))))), 0x55bb99);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_i < GDMinimap__uget_count(this))), jfm) { break; }
            l_dot: i64 = jr_own(jm_get_1(GDMinimap__uget_dots(this), l_i)); defer jr_ldrop(&l_dot);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_x: i64 = ji(l_cx + jr_aget(l_dot, 0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = ji(l_cy + jr_aget(l_dot, 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_r: i64 = jr_aget(l_dot, 3);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb((jx(jr_aget(l_dot, 4)) or_break jbody) == 0)) || jt(jb((jx(jr_aget(l_dot, 4)) or_break jbody) == 4)))), jfm) {
                if true {
                    l_row: i64 = ji(0 - l_r); jr_tpop(jfm);
                    jfirst_4 := true;
                    for {
                        if !jfirst_4 {
                            l_row = ji(l_row + 1); jr_tpop(jfm);
                        }
                        jfirst_4 = false;
                        if !jr_tv(jt(jb(l_row <= l_r)), jfm) { break; }
                    l_extent: i64 = (l_r if jt(jb(jr_aget(l_dot, 4) == 4)) else jr_d2i(Math__s_sqrt_1(jl2d(ji(ji(l_r * l_r) - ji(l_row * l_row))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_line_5(this, ji(l_x - l_extent), ji(l_y + l_row), ji(l_x + l_extent), ji(l_y + l_row), (jx(jr_aget(l_dot, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
            } else {
                l_sides: i64 = (4 if jt(jb(jr_aget(l_dot, 4) == 8)) else jr_aget(l_dot, 4));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_previousX: i64 = l_x;
                l_previousY: i64 = l_y;
                if true {
                    l_point: i64 = 0; jr_tpop(jfm);
                    jfirst_5 := true;
                    for {
                        if !jfirst_5 {
                            l_point = ji(l_point + 1); jr_tpop(jfm);
                        }
                        jfirst_5 = false;
                        if !jr_tv(jt(jb(l_point <= l_sides)), jfm) { break; }
                    l_angle: i64 = Math__s_toRadians_1(jd(jf(jl2d(jr_aget(l_dot, 5))) + jf(jd(jf(jd(jf(jl2d(l_point)) * jf(jd(360.0)))) / jf(jl2d(l_sides))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_radius: i64 = (jidiv(l_r, 2) if jt(jb(jt(jb(l_sides == 10)) && jt(jb(jirem(l_point, 2) == 1)))) else l_r);
                    jr_tpop(jfm);
                    l_nextX: i64 = ji(l_x + ji(Math__s_round_1(jd(jf(jl2d(l_radius)) * jf(Math__s_cos_1(l_angle))))));
                    jr_tpop(jfm);
                    l_nextY: i64 = ji(l_y + ji(Math__s_round_1(jd(jf(jl2d(l_radius)) * jf(Math__s_sin_1(l_angle))))));
                    jr_tpop(jfm);
                    if jr_tv(jt(jb(l_point > 0)), jfm) {
                        jm_line_5(this, l_previousX, l_previousY, l_nextX, l_nextY, (jx(jr_aget(l_dot, 2)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    l_previousX = l_nextX;
                    jr_tpop(jfm);
                    l_previousY = l_nextY;
                    jr_tpop(jfm);
                    }
                }
            }
            }
        }
        jm_drawRGB_8(l_graphics, GDMinimap__uget_pixels(this), 0, GDMinimap__uget_width(this), l_left, l_top, GDMinimap__uget_width(this), GDMinimap__uget_height(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

