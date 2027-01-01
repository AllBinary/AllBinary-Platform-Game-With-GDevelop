// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Graphics

// jclass GDMarchingField extends Object
// jfield GDMarchingField cellWidth cellHeight threshold outside interpolated territoryBorder values width height runs bounds dirty hitboxesDirty pixels fill firstRow lastRow floodQueue
// jref GDMarchingField values runs bounds pixels floodQueue
// jprivate GDMarchingField visit_6
// jprivate GDMarchingField spans_1
GDMarchingField__sinit: i64 = 0;
GDMarchingField__sv_EMPTY: i64 = 0;
GDMarchingField__sget_EMPTY :: proc() -> i64 { if GDMarchingField__sinit != 1 { GDMarchingField__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDMarchingField__sv_EMPTY); }
GDMarchingField__sset_EMPTY :: proc(v: i64) -> i64 { if GDMarchingField__sinit != 1 { GDMarchingField__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDMarchingField__sv_EMPTY, v); return v; }
GDMarchingField__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDMarchingField__sv_EMPTY, GDMarchingField__new_4(0, 0, 1, 1));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDMarchingField__clinit :: proc() -> i64 {
    if GDMarchingField__sinit != 0 { return jr_classInitAgain(GDMarchingField__sinit, "org.allbinary.game.layer.GDMarchingField"); }
    GDMarchingField__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDMarchingField__sinit = 2; return 0; }
    GDMarchingField__sbody();
    if jexc != 0 { GDMarchingField__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDMarchingField__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDMarchingField__uset_threshold(this, jd(1.0));
    jr_tpop(jfm);
    GDMarchingField__uset_territoryBorder(this, jd(19.0));
    jr_tpop(jfm);
    GDMarchingField__uset_runs(this, jr_newArray(0));
    jr_tpop(jfm);
    GDMarchingField__uset_bounds(this, jr_newArray(0));
    jr_tpop(jfm);
    GDMarchingField__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    GDMarchingField__uset_floodQueue(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDMarchingField__m_setFill_4 :: proc(this: i64, p_red: i64, p_green: i64, p_blue: i64, p_alpha: i64) -> i64 {
    l_red: i64 = p_red;
    l_green: i64 = p_green;
    l_blue: i64 = p_blue;
    l_alpha: i64 = p_alpha;
    jfm := jr_enter();
    jbody: {
        GDMarchingField__uset_fill(this, ((((jishl(l_alpha, 24)) | (jishl(l_red, 16))) | (jishl(l_green, 8))) | l_blue));
        jr_tpop(jfm);
        GDMarchingField__uset_pixels(this, (jx(jr_newArray(ji(GDMarchingField__uget_width(this) * GDMarchingField__uget_height(this)))) or_break jbody));
        jr_tpop(jfm);
        GDMarchingField__uset_dirty(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDMarchingField__m_fillOpacity_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jiushr(GDMarchingField__uget_fill(this), 24), jfm); }
    return 0;
}
GDMarchingField__m_setFillColor_1 :: proc(this: i64, p_color: i64) -> i64 {
    l_color: i64 = p_color;
    jfm := jr_enter();
        l_next: i64 = (((GDMarchingField__uget_fill(this) & ji(0xff000000))) | ((l_color & 0xffffff)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(GDMarchingField__uget_fill(this) != l_next)) && jt(jb(this != GDMarchingField__sget_EMPTY())))), jfm) {
            GDMarchingField__uset_fill(this, l_next);
            jr_tpop(jfm);
            GDMarchingField__uset_dirty(this, 1);
            jr_tpop(jfm);
        }
    return 0;
}
GDMarchingField__m_setFillOpacity_1 :: proc(this: i64, p_opacity: i64) -> i64 {
    l_opacity: i64 = p_opacity;
    jfm := jr_enter();
        l_next: i64 = (((GDMarchingField__uget_fill(this) & 0xffffff)) | (jishl(jr_lmax(0, jr_lmin(255, l_opacity)), 24)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(GDMarchingField__uget_fill(this) != l_next)) && jt(jb(this != GDMarchingField__sget_EMPTY())))), jfm) {
            GDMarchingField__uset_fill(this, l_next);
            jr_tpop(jfm);
            GDMarchingField__uset_dirty(this, 1);
            jr_tpop(jfm);
        }
    return 0;
}
GDMarchingField__m_threshold_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDMarchingField__uget_threshold(this), jfm); }
    return 0;
}
GDMarchingField__m_cellWidth_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDMarchingField__uget_cellWidth(this), jfm); }
    return 0;
}
GDMarchingField__m_cellHeight_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDMarchingField__uget_cellHeight(this), jfm); }
    return 0;
}
GDMarchingField__m_fillOutside_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDMarchingField__uget_outside(this), jfm); }
    return 0;
}
GDMarchingField__m_setInterpolated_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        GDMarchingField__uset_interpolated(this, l_value);
        jr_tpop(jfm);
    return 0;
}
GDMarchingField__m_setThreshold_1 :: proc(this: i64, p_threshold: i64) -> i64 {
    l_threshold: i64 = p_threshold;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(this != GDMarchingField__sget_EMPTY())) && jt(jb(jf(GDMarchingField__uget_threshold(this)) != jf(l_threshold))))), jfm) {
            GDMarchingField__uset_threshold(this, l_threshold);
            jr_tpop(jfm);
            GDMarchingField__uset_dirty(this, 1);
            jr_tpop(jfm);
            GDMarchingField__uset_hitboxesDirty(this, 1);
            jr_tpop(jfm);
        }
    return 0;
}
GDMarchingField__m_setFillOutside_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(this != GDMarchingField__sget_EMPTY())) && jt(jb(GDMarchingField__uget_outside(this) != l_value)))), jfm) {
            GDMarchingField__uset_outside(this, l_value);
            jr_tpop(jfm);
            GDMarchingField__uset_dirty(this, 1);
            jr_tpop(jfm);
        }
    return 0;
}
GDMarchingField__m_setCellSize_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(this == GDMarchingField__sget_EMPTY())) || jt(jb(jf(l_width) < jf(jd(1.0)))))) || jt(jb(jf(l_height) < jf(jd(1.0)))))) || jt((jx(Double__s_isNaN_1(l_width)) or_break jbody)))) || jt((jx(Double__s_isNaN_1(l_height)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jf(l_width) != jf(GDMarchingField__uget_cellWidth(this)))) || jt(jb(jf(l_height) != jf(GDMarchingField__uget_cellHeight(this)))))), jfm) {
            GDMarchingField__uset_cellWidth(this, l_width);
            jr_tpop(jfm);
            GDMarchingField__uset_cellHeight(this, l_height);
            jr_tpop(jfm);
            if jr_tv(jt(GDMarchingField__uget_interpolated(this)), jfm) {
                jm_clear_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            GDMarchingField__uset_dirty(this, 1);
            jr_tpop(jfm);
            GDMarchingField__uset_hitboxesDirty(this, 1);
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDMarchingField__m_valueAt_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_column: i64 = jr_d2i(Math__s_floor_1(jd(jf(l_x) / jf(GDMarchingField__uget_cellWidth(this)))));
        jr_tpop(jfm);
        l_row: i64 = jr_d2i(Math__s_floor_1(jd(jf(l_y) / jf(GDMarchingField__uget_cellHeight(this)))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_row < 0)) || jt(jb(l_column < 0)))) || jt(jb(l_row >= (jx(jr_alen(GDMarchingField__uget_values(this))) or_break jbody))))) || jt(jb(l_column >= (jx(jr_alen(jr_aget(GDMarchingField__uget_values(this), 0))) or_break jbody))))), jfm) {
            { return jd(0.0); }
        }
        if jr_tv(jt(jnot(GDMarchingField__uget_interpolated(this))), jfm) {
            { return jr_tv(jr_aget(jr_aget(GDMarchingField__uget_values(this), l_row), l_column), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(ji(l_row + 1) >= (jx(jm_rows_0(this)) or_break jbody))) || jt(jb(ji(l_column + 1) >= (jx(jm_columns_0(this)) or_break jbody))))), jfm) {
            { return jd(0.0); }
        }
        l_gridX: i64 = jd(jf(l_x) / jf(GDMarchingField__uget_cellWidth(this)));
        jr_tpop(jfm);
        l_gridY: i64 = jd(jf(l_y) / jf(GDMarchingField__uget_cellHeight(this)));
        jr_tpop(jfm);
        l_weighted: i64 = jd(0.0);
        l_total: i64 = jd(0.0);
        if true {
            l_v: i64 = l_row; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_v = ji(l_v + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_v <= ji(l_row + 1))), jfm) { break; }
            if true {
                l_u: i64 = l_column; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_u = ji(l_u + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_u <= ji(l_column + 1))), jfm) { break; }
                l_distance: i64 = Math__s_hypot_2(jd(jf(jl2d(l_u)) - jf(l_gridX)), jd(jf(jl2d(l_v)) - jf(l_gridY)));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jf(l_distance) == jf(jd(0.0)))), jfm) {
                    { return jr_tv(jr_aget(jr_aget(GDMarchingField__uget_values(this), l_v), l_u), jfm); }
                }
                l_weighted = jd(jf(l_weighted) + jf(jd(jf(jr_aget(jr_aget(GDMarchingField__uget_values(this), l_v), l_u)) / jf(l_distance))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_total = jd(jf(l_total) + jf(jd(jf(jd(1.0)) / jf(l_distance))));
                jr_tpop(jfm);
                }
            }
            }
        }
        { return jr_tv(jd(jf(l_weighted) / jf(l_total)), jfm); }
    }
    return 0;
}
GDMarchingField__m_contains_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(GDMarchingField__uget_interpolated(this)) && jt(GDMarchingField__uget_outside(this)))), jfm) {
            { return jr_tv(jb(jf(jm_valueAt_2(this, l_x, l_y)) < jf(GDMarchingField__uget_threshold(this))), jfm); }
        }
        { return jr_tv(jb(jf(jm_valueAt_2(this, l_x, l_y)) > jf(GDMarchingField__uget_threshold(this))), jfm); }
    return 0;
}
GDMarchingField__m_initializeTerritory_1 :: proc(this: i64, p_border: i64) -> i64 {
    l_border: i64 = p_border;
    jfm := jr_enter();
        if jr_tv(jt(jb(this == GDMarchingField__sget_EMPTY())), jfm) {
            { return 0; }
        }
        GDMarchingField__uset_territoryBorder(this, l_border);
        jr_tpop(jfm);
        jm_clear_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_stroke_7(this, jd(0.0), jd(0.0), jl2d(GDMarchingField__uget_width(this)), jd(0.0), l_border, jd(1.5), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_stroke_7(this, jl2d(GDMarchingField__uget_width(this)), jd(0.0), jl2d(GDMarchingField__uget_width(this)), jl2d(GDMarchingField__uget_height(this)), l_border, jd(1.5), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_stroke_7(this, jl2d(GDMarchingField__uget_width(this)), jl2d(GDMarchingField__uget_height(this)), jd(0.0), jl2d(GDMarchingField__uget_height(this)), l_border, jd(1.5), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_stroke_7(this, jd(0.0), jl2d(GDMarchingField__uget_height(this)), jd(0.0), jd(0.0), l_border, jd(1.5), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_draw_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateHitboxes_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDMarchingField__m_completion_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_start: i64 = jd(jf(GDMarchingField__uget_territoryBorder(this)) * jf(jd(1.5)));
        jr_tpop(jfm);
        l_strideX: i64 = jd(jf((jd(jf(jl2d(GDMarchingField__uget_width(this))) - jf(jd(jf(jd(2.0)) * jf(l_start)))))) / jf(jd(9.0)));
        jr_tpop(jfm);
        l_strideY: i64 = jd(jf((jd(jf(jl2d(GDMarchingField__uget_height(this))) - jf(jd(jf(jd(2.0)) * jf(l_start)))))) / jf(jd(9.0)));
        jr_tpop(jfm);
        l_count: i64 = 0;
        if true {
            l_y: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_y < 10)), jfm) { break; }
            if true {
                l_x: i64 = 0; jr_tpop(jfm);
                jfirst_4 := true;
                for {
                    if !jfirst_4 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_4 = false;
                    if !jr_tv(jt(jb(l_x < 10)), jfm) { break; }
                if jr_tv(jt(jb(jf((jx(jm_valueAt_2(this, jd(jf(l_start) + jf(jd(jf(jl2d(l_x)) * jf(l_strideX)))), jd(jf(l_start) + jf(jd(jf(jl2d(l_y)) * jf(l_strideY)))))) or_break jbody)) > jf(jd(1.0)))), jfm) {
                    l_count = ji(l_count + 1);
                }
                }
            }
            }
        }
        { return jr_tv(l_count, jfm); }
    }
    return 0;
}
GDMarchingField__m_visit_6 :: proc(this: i64, p_x: i64, p_y: i64, p_threshold: i64, p_fillValue: i64, p_erase: i64, p_count: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_threshold: i64 = p_threshold;
    l_fillValue: i64 = p_fillValue;
    l_erase: i64 = p_erase;
    l_count: i64 = p_count;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x < 0)) || jt(jb(l_x >= (jx(jm_columns_0(this)) or_break jbody))))) || jt(jb(l_y < 0)))) || jt(jb(l_y >= (jx(jm_rows_0(this)) or_break jbody))))), jfm) {
            { return jr_tv(l_count, jfm); }
        }
        l_old: i64 = jr_aget(jr_aget(GDMarchingField__uget_values(this), l_y), l_x);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jf(l_old) == jf(l_fillValue))) || jt(((jb(jf(l_old) <= jf(l_threshold)) if jt(l_erase) else jb(jf(l_old) >= jf(l_threshold))))))), jfm) {
            { return jr_tv(l_count, jfm); }
        }
        jr_aset((jx(jr_aget(GDMarchingField__uget_values(this), l_y)) or_break jbody), l_x, l_fillValue);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDMarchingField__uget_floodQueue(this), l_count, ji(ji(l_y * (jx(jm_columns_0(this)) or_break jbody)) + l_x));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(ji(l_count + 1), jfm); }
    }
    return 0;
}
GDMarchingField__m_flood_6 :: proc(this: i64, p_originX: i64, p_originY: i64, p_limit: i64, p_thickness: i64, p_cappingRatio: i64, p_erase: i64) -> i64 {
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    l_limit: i64 = p_limit;
    l_thickness: i64 = p_thickness;
    l_cappingRatio: i64 = p_cappingRatio;
    l_erase: i64 = p_erase;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(this == GDMarchingField__sget_EMPTY())), jfm) {
            { return 0; }
        }
        l_columns: i64 = jm_columns_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_rows: i64 = jm_rows_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jr_alen(GDMarchingField__uget_floodQueue(this))) or_break jbody) < ji(l_rows * l_columns))), jfm) {
            GDMarchingField__uset_floodQueue(this, (jx(jr_newArray(ji(l_rows * l_columns))) or_break jbody));
            jr_tpop(jfm);
        }
        l_radius: i64 = jd(jf(l_thickness) / jf(GDMarchingField__uget_cellWidth(this)));
        jr_tpop(jfm);
        l_fillValue: i64 = (jd(0.0) if jt(l_erase) else jr_dmax(l_limit, jd(jf(jd(jf(jd(jf(l_radius) * jf(l_radius))) * jf(jd(1024.0)))) * jf(jd(1024.0)))));
        jr_tpop(jfm);
        l_count: i64 = jm_visit_6(this, ji(Math__s_round_1(jd(jf(l_originX) / jf(GDMarchingField__uget_cellWidth(this))))), ji(Math__s_round_1(jd(jf(l_originY) / jf(GDMarchingField__uget_cellHeight(this))))), l_limit, l_fillValue, l_erase, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_count == 0)), jfm) {
            { return 0; }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_i < l_count)), jfm) { break; }
            l_x: i64 = jirem(jr_aget(GDMarchingField__uget_floodQueue(this), l_i), l_columns);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jidiv(jr_aget(GDMarchingField__uget_floodQueue(this), l_i), l_columns);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_count = jm_visit_6(this, ji(l_x - 1), l_y, l_limit, l_fillValue, l_erase, l_count);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_count = jm_visit_6(this, ji(l_x + 1), l_y, l_limit, l_fillValue, l_erase, l_count);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_count = jm_visit_6(this, l_x, ji(l_y - 1), l_limit, l_fillValue, l_erase, l_count);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_count = jm_visit_6(this, l_x, ji(l_y + 1), l_limit, l_fillValue, l_erase, l_count);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt(jb(jt(jb(jf(l_cappingRatio) > jf(jd(0.0)))) && jt(jb(jf(l_thickness) > jf(jd(0.0)))))), jfm) {
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_6 := true;
                for {
                    if !jfirst_6 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_6 = false;
                    if !jr_tv(jt(jb(l_i < l_count)), jfm) { break; }
                l_x: i64 = jirem(jr_aget(GDMarchingField__uget_floodQueue(this), l_i), l_columns);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = jidiv(jr_aget(GDMarchingField__uget_floodQueue(this), l_i), l_columns);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt((jb(jt(jb(l_x > 0)) && jt(jb(jf((jx(jr_aget(jr_aget(GDMarchingField__uget_values(this), l_y), ji(l_x - 1))) or_break jbody)) != jf(l_fillValue)))))) || jt((jb(jt(jb(ji(l_x + 1) < l_columns)) && jt(jb(jf((jx(jr_aget(jr_aget(GDMarchingField__uget_values(this), l_y), ji(l_x + 1))) or_break jbody)) != jf(l_fillValue)))))))) || jt((jb(jt(jb(l_y > 0)) && jt(jb(jf((jx(jr_aget(jr_aget(GDMarchingField__uget_values(this), ji(l_y - 1)), l_x)) or_break jbody)) != jf(l_fillValue)))))))) || jt((jb(jt(jb(ji(l_y + 1) < l_rows)) && jt(jb(jf((jx(jr_aget(jr_aget(GDMarchingField__uget_values(this), ji(l_y + 1)), l_x)) or_break jbody)) != jf(l_fillValue)))))))), jfm) {
                    jm_stroke_7(this, jd(jf(jl2d(l_x)) * jf(GDMarchingField__uget_cellWidth(this))), jd(jf(jl2d(l_y)) * jf(GDMarchingField__uget_cellHeight(this))), jd(jf(jl2d(l_x)) * jf(GDMarchingField__uget_cellWidth(this))), jd(jf(jl2d(l_y)) * jf(GDMarchingField__uget_cellHeight(this))), l_thickness, l_cappingRatio, l_erase);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_aset((jx(jr_aget(GDMarchingField__uget_values(this), l_y)) or_break jbody), l_x, l_fillValue);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
        }
        GDMarchingField__uset_dirty(this, 1);
        jr_tpop(jfm);
        GDMarchingField__uset_hitboxesDirty(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDMarchingField__m_width_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDMarchingField__uget_width(this), jfm); }
    return 0;
}
GDMarchingField__m_height_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDMarchingField__uget_height(this), jfm); }
    return 0;
}
GDMarchingField__m_columns_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jr_alen(jr_aget(GDMarchingField__uget_values(this), 0)), jfm); }
    return 0;
}
GDMarchingField__m_rows_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jr_alen(GDMarchingField__uget_values(this)), jfm); }
    return 0;
}
GDMarchingField__m_setGridValue_3 :: proc(this: i64, p_column: i64, p_row: i64, p_value: i64) -> i64 {
    l_column: i64 = p_column;
    l_row: i64 = p_row;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(this == GDMarchingField__sget_EMPTY())) || jt(jb(l_column < 0)))) || jt(jb(l_row < 0)))) || jt(jb(l_column >= (jx(jm_columns_0(this)) or_break jbody))))) || jt(jb(l_row >= (jx(jm_rows_0(this)) or_break jbody))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jf((jx(jr_aget(jr_aget(GDMarchingField__uget_values(this), l_row), l_column)) or_break jbody)) != jf(l_value))), jfm) {
            jr_aset((jx(jr_aget(GDMarchingField__uget_values(this), l_row)) or_break jbody), l_column, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDMarchingField__uset_dirty(this, 1);
            jr_tpop(jfm);
            GDMarchingField__uset_hitboxesDirty(this, 1);
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDMarchingField__m_transform_2 :: proc(this: i64, p_coefficient: i64, p_offset: i64) -> i64 {
    l_coefficient: i64 = p_coefficient;
    l_offset: i64 = p_offset;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(this == GDMarchingField__sget_EMPTY())), jfm) {
            { return 0; }
        }
        if true {
            jiterable_7 := jr_own(GDMarchingField__uget_values(this)); defer jr_ldrop(&jiterable_7); jr_tpop(jfm);
            jindex_7: i64 = 0;
            for jindex_7 < jr_alen(jiterable_7) {
                l_row: i64 = jr_own(jr_aget(jiterable_7, jindex_7)); defer jr_ldrop(&l_row); jr_tpop(jfm);
                jindex_7 += 1;
            if true {
                l_x: i64 = 0; jr_tpop(jfm);
                jfirst_8 := true;
                for {
                    if !jfirst_8 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_8 = false;
                    if !jr_tv(jt(jb(l_x < (jx(jr_alen(l_row)) or_break jbody))), jfm) { break; }
                jr_aset(l_row, l_x, (l_offset if jt(jb(jf(l_coefficient) == jf(jd(0.0)))) else jd(jf(jd(jf(l_coefficient) * jf((jx(jr_aget(l_row, l_x)) or_break jbody)))) + jf(l_offset))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
        GDMarchingField__uset_dirty(this, 1);
        jr_tpop(jfm);
        GDMarchingField__uset_hitboxesDirty(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDMarchingField__m_clamp_2 :: proc(this: i64, p_minimum: i64, p_maximum: i64) -> i64 {
    l_minimum: i64 = p_minimum;
    l_maximum: i64 = p_maximum;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(this == GDMarchingField__sget_EMPTY())), jfm) {
            { return 0; }
        }
        if true {
            jiterable_9 := jr_own(GDMarchingField__uget_values(this)); defer jr_ldrop(&jiterable_9); jr_tpop(jfm);
            jindex_9: i64 = 0;
            for jindex_9 < jr_alen(jiterable_9) {
                l_row: i64 = jr_own(jr_aget(jiterable_9, jindex_9)); defer jr_ldrop(&l_row); jr_tpop(jfm);
                jindex_9 += 1;
            if true {
                l_x: i64 = 0; jr_tpop(jfm);
                jfirst_10 := true;
                for {
                    if !jfirst_10 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_10 = false;
                    if !jr_tv(jt(jb(l_x < (jx(jr_alen(l_row)) or_break jbody))), jfm) { break; }
                jr_aset(l_row, l_x, jr_dmax(l_minimum, jr_dmin(l_maximum, (jx(jr_aget(l_row, l_x)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
        GDMarchingField__uset_dirty(this, 1);
        jr_tpop(jfm);
        GDMarchingField__uset_hitboxesDirty(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDMarchingField__s_combine_3 :: proc(p_old: i64, p_value: i64, p_operation: i64) -> i64 {
    if GDMarchingField__sinit != 1 { GDMarchingField__clinit(); if jexc != 0 { return 0; } }
    l_old: i64 = p_old;
    l_value: i64 = p_value;
    l_operation: i64 = p_operation;
    jfm := jr_enter();
        jsw_11: {
            jswitch_11 := jr_own(l_operation); defer jr_ldrop(&jswitch_11); jr_tpop(jfm);
            if jr_seq(jswitch_11, jr_str("Addition")) {
                { return jr_tv(jd(jf(l_old) + jf(l_value)), jfm); }
            } else if jr_seq(jswitch_11, jr_str("Subtraction")) {
                { return jr_tv(jd(jf(l_old) - jf(l_value)), jfm); }
            } else if jr_seq(jswitch_11, jr_str("Multiplication")) {
                { return jr_tv(jd(jf(l_old) * jf(l_value)), jfm); }
            } else if jr_seq(jswitch_11, jr_str("Minimum")) {
                { return jr_tv(jr_dmin(l_old, l_value), jfm); }
            } else {
                { return jr_tv(jr_dmax(l_old, l_value), jfm); }
            }
        }
    return 0;
}
GDMarchingField__m_hill_7 :: proc(this: i64, p_centerX: i64, p_centerY: i64, p_height: i64, p_radius: i64, p_opacity: i64, p_cappingRatio: i64, p_operation: i64) -> i64 {
    l_centerX: i64 = p_centerX;
    l_centerY: i64 = p_centerY;
    l_height: i64 = p_height;
    l_radius: i64 = p_radius;
    l_opacity: i64 = p_opacity;
    l_cappingRatio: i64 = p_cappingRatio;
    l_operation: i64 = p_operation;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(this == GDMarchingField__sget_EMPTY())) || jt(jb(jf(l_radius) <= jf(jd(0.0)))))), jfm) {
            { return 0; }
        }
        l_peak: i64 = jr_dmax(jd(1.0), l_height);
        jr_tpop(jfm);
        l_scale: i64 = jd(jf(jd(jf(jd(jf(Math__s_log_1(l_peak)) * jf(GDMarchingField__uget_cellWidth(this)))) * jf(GDMarchingField__uget_cellWidth(this)))) / jf((jd(jf(l_radius) * jf(l_radius)))));
        jr_tpop(jfm);
        l_reach: i64 = jd(jf(l_radius) * jf(l_cappingRatio));
        jr_tpop(jfm);
        l_firstX: i64 = jr_lmax(0, jr_d2i(Math__s_floor_1(jd(jf((jd(jf(l_centerX) - jf(l_reach)))) / jf(GDMarchingField__uget_cellWidth(this))))));
        jr_tpop(jfm);
        l_lastX: i64 = jr_lmin(ji(jm_columns_0(this) - 1), jr_d2i(Math__s_ceil_1(jd(jf((jd(jf(l_centerX) + jf(l_reach)))) / jf(GDMarchingField__uget_cellWidth(this))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_firstY: i64 = jr_lmax(0, jr_d2i(Math__s_floor_1(jd(jf((jd(jf(l_centerY) - jf(l_reach)))) / jf(GDMarchingField__uget_cellHeight(this))))));
        jr_tpop(jfm);
        l_lastY: i64 = jr_lmin(ji(jm_rows_0(this) - 1), jr_d2i(Math__s_ceil_1(jd(jf((jd(jf(l_centerY) + jf(l_reach)))) / jf(GDMarchingField__uget_cellHeight(this))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_y: i64 = l_firstY; jr_tpop(jfm);
            jfirst_12 := true;
            for {
                if !jfirst_12 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_12 = false;
                if !jr_tv(jt(jb(l_y <= l_lastY)), jfm) { break; }
            l_dy: i64 = jd(jf(jl2d(l_y)) - jf(jd(jf(l_centerY) / jf(GDMarchingField__uget_cellHeight(this)))));
            jr_tpop(jfm);
            if true {
                l_x: i64 = l_firstX; jr_tpop(jfm);
                jfirst_13 := true;
                for {
                    if !jfirst_13 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_13 = false;
                    if !jr_tv(jt(jb(l_x <= l_lastX)), jfm) { break; }
                l_dx: i64 = jd(jf(jl2d(l_x)) - jf(jd(jf(l_centerX) / jf(GDMarchingField__uget_cellWidth(this)))));
                jr_tpop(jfm);
                l_distanceSquared: i64 = jr_dmax(jd(jf(jd(1.0)) / jf(jl2d((ji(1024 * 1024))))), jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy)))));
                jr_tpop(jfm);
                l_strength: i64 = jd(jf(jd(jf(l_opacity) * jf(l_peak))) * jf(Math__s_exp_1(jd(jf(jd(-jf(l_distanceSquared))) * jf(l_scale)))));
                jr_tpop(jfm);
                jm_setGridValue_3(this, l_x, l_y, (jx(GDMarchingField__s_combine_3((jx(jr_aget(jr_aget(GDMarchingField__uget_values(this), l_y), l_x)) or_break jbody), l_strength, l_operation)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            }
        }
    }
    return 0;
}
GDMarchingField__m_normal_3 :: proc(this: i64, p_pointX: i64, p_pointY: i64, p_component: i64) -> i64 {
    l_pointX: i64 = p_pointX;
    l_pointY: i64 = p_pointY;
    l_component: i64 = p_component;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jf(l_pointX) < jf(jd(0.0)))) || jt(jb(jf(l_pointY) < jf(jd(0.0)))))) || jt(jb(jf(l_pointX) > jf(jl2d(GDMarchingField__uget_width(this))))))) || jt(jb(jf(l_pointY) > jf(jl2d(GDMarchingField__uget_height(this))))))), jfm) {
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jt(jb((jx(jm_rows_0(this)) or_break jbody) < 3)) || jt(jb((jx(jm_columns_0(this)) or_break jbody) < 3)))), jfm) {
            { return jr_tv(jl2d((1 if jt(jb(l_component == 2)) else 0)), jfm); }
        }
        l_gridX: i64 = jr_dmax(jd(1.0), jr_dmin(jl2d(ji(jm_columns_0(this) - 2)), jd(jf(l_pointX) / jf(GDMarchingField__uget_cellWidth(this)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gridY: i64 = jr_dmax(jd(1.0), jr_dmin(jl2d(ji(jm_rows_0(this) - 2)), jd(jf(l_pointY) / jf(GDMarchingField__uget_cellHeight(this)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_column: i64 = jr_d2i(l_gridX);
        l_row: i64 = jr_d2i(l_gridY);
        l_nx: i64 = jd(0.0);
        l_ny: i64 = jd(0.0);
        l_nz: i64 = jd(0.0);
        if true {
            l_y: i64 = l_row; jr_tpop(jfm);
            jfirst_14 := true;
            for {
                if !jfirst_14 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_14 = false;
                if !jr_tv(jt(jb(jf(jl2d(l_y)) <= jf(Math__s_ceil_1(l_gridY)))), jfm) { break; }
            if true {
                l_x: i64 = l_column; jr_tpop(jfm);
                jfirst_15 := true;
                for {
                    if !jfirst_15 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_15 = false;
                    if !jr_tv(jt(jb(jf(jl2d(l_x)) <= jf(Math__s_ceil_1(l_gridX)))), jfm) { break; }
                l_z: i64 = jr_aget(jr_aget(GDMarchingField__uget_values(this), l_y), l_x);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_left: i64 = jd(jf(jr_aget(jr_aget(GDMarchingField__uget_values(this), l_y), ji(l_x - 1))) - jf(l_z));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_right: i64 = jd(jf(jr_aget(jr_aget(GDMarchingField__uget_values(this), l_y), ji(l_x + 1))) - jf(l_z));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_top: i64 = jd(jf(jr_aget(jr_aget(GDMarchingField__uget_values(this), ji(l_y - 1)), l_x)) - jf(l_z));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_bottom: i64 = jd(jf(jr_aget(jr_aget(GDMarchingField__uget_values(this), ji(l_y + 1)), l_x)) - jf(l_z));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_l: i64 = jd(jf(jd(1.0)) / jf(Math__s_hypot_2(jd(1.0), l_left)));
                jr_tpop(jfm);
                l_r: i64 = jd(jf(jd(1.0)) / jf(Math__s_hypot_2(jd(1.0), l_right)));
                jr_tpop(jfm);
                l_t: i64 = jd(jf(jd(1.0)) / jf(Math__s_hypot_2(jd(1.0), l_top)));
                jr_tpop(jfm);
                l_b: i64 = jd(jf(jd(1.0)) / jf(Math__s_hypot_2(jd(1.0), l_bottom)));
                jr_tpop(jfm);
                l_distance: i64 = Math__s_hypot_2(jd(jf(l_gridX) - jf(jl2d(l_x))), jd(jf(l_gridY) - jf(jl2d(l_y))));
                jr_tpop(jfm);
                l_weight: i64 = (jd(1.0) if jt(jb(jf(l_distance) == jf(jd(0.0)))) else jd(jf(jd(1.0)) / jf(l_distance)));
                jr_tpop(jfm);
                l_nx = jd(jf(l_nx) + jf(jd(jf(jd(jf((jd(jf(jd(jf(l_left) * jf(l_l))) - jf(jd(jf(l_right) * jf(l_r)))))) * jf((jd(jf(l_t) + jf(l_b)))))) * jf(l_weight))));
                jr_tpop(jfm);
                l_ny = jd(jf(l_ny) + jf(jd(jf(jd(jf((jd(jf(jd(jf(l_top) * jf(l_t))) - jf(jd(jf(l_bottom) * jf(l_b)))))) * jf((jd(jf(l_l) + jf(l_r)))))) * jf(l_weight))));
                jr_tpop(jfm);
                l_nz = jd(jf(l_nz) + jf(jd(jf(jd(jf((jd(jf(l_l) + jf(l_r)))) * jf((jd(jf(l_t) + jf(l_b)))))) * jf(l_weight))));
                jr_tpop(jfm);
                }
            }
            }
        }
        l_length: i64 = Math__s_sqrt_1(jd(jf(jd(jf(jd(jf(l_nx) * jf(l_nx))) + jf(jd(jf(l_ny) * jf(l_ny))))) + jf(jd(jf(l_nz) * jf(l_nz)))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(l_length) == jf(jd(0.0)))), jfm) {
            { return jr_tv(jl2d((1 if jt(jb(l_component == 2)) else 0)), jfm); }
        }
        { return jr_tv(jd(jf(((l_nx if jt(jb(l_component == 0)) else (l_ny if jt(jb(l_component == 1)) else l_nz)))) / jf(l_length)), jfm); }
    }
    return 0;
}
GDMarchingField__m_merge_2 :: proc(this: i64, p_source: i64, p_operation: i64) -> i64 {
    l_source: i64 = p_source;
    l_operation: i64 = p_operation;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(this == GDMarchingField__sget_EMPTY())) || jt(jb(l_source == GDMarchingField__sget_EMPTY())))), jfm) {
            { return 0; }
        }
        l_rows: i64 = jr_lmin(jr_alen(GDMarchingField__uget_values(this)), jr_alen(jgetf_values(l_source)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_columns: i64 = jr_lmin(jr_alen(jr_aget(GDMarchingField__uget_values(this), 0)), jr_alen(jr_aget(jgetf_values(l_source), 0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_row: i64 = 0; jr_tpop(jfm);
            jfirst_16 := true;
            for {
                if !jfirst_16 {
                    l_row = ji(l_row + 1); jr_tpop(jfm);
                }
                jfirst_16 = false;
                if !jr_tv(jt(jb(l_row < l_rows)), jfm) { break; }
            l_output: i64 = jr_own(jr_aget(GDMarchingField__uget_values(this), l_row)); defer jr_ldrop(&l_output);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_input: i64 = jr_own(jr_aget(jgetf_values(l_source), l_row)); defer jr_ldrop(&l_input);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_column: i64 = 0; jr_tpop(jfm);
                jfirst_17 := true;
                for {
                    if !jfirst_17 {
                        l_column = ji(l_column + 1); jr_tpop(jfm);
                    }
                    jfirst_17 = false;
                    if !jr_tv(jt(jb(l_column < l_columns)), jfm) { break; }
                l_old: i64 = jr_aget(l_output, l_column);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value: i64 = jr_aget(l_input, l_column);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(l_output, l_column, (jx(GDMarchingField__s_combine_3(l_old, l_value, l_operation)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jf((jx(jr_aget(l_output, l_column)) or_break jbody)) != jf(l_old))), jfm) {
                    GDMarchingField__uset_dirty(this, 1);
                    jr_tpop(jfm);
                    GDMarchingField__uset_hitboxesDirty(this, 1);
                    jr_tpop(jfm);
                }
                }
            }
            }
        }
    }
    return 0;
}
GDMarchingField__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_columns: i64 = ji(1 + jr_d2i(Math__s_ceil_1(jd(jf(jl2d(GDMarchingField__uget_width(this))) / jf(GDMarchingField__uget_cellWidth(this))))));
        jr_tpop(jfm);
        l_rows: i64 = ji(1 + jr_d2i(Math__s_ceil_1(jd(jf(jl2d(GDMarchingField__uget_height(this))) / jf(GDMarchingField__uget_cellHeight(this))))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb((jx(jr_alen(GDMarchingField__uget_values(this))) or_break jbody) != l_rows)) || jt(jb((jx(jr_alen(jr_aget(GDMarchingField__uget_values(this), 0))) or_break jbody) != l_columns)))), jfm) {
            GDMarchingField__uset_values(this, (jx(jr_newArray2(l_rows, l_columns)) or_break jbody));
            jr_tpop(jfm);
        } else {
            if true {
                jiterable_18 := jr_own(GDMarchingField__uget_values(this)); defer jr_ldrop(&jiterable_18); jr_tpop(jfm);
                jindex_18: i64 = 0;
                for jindex_18 < jr_alen(jiterable_18) {
                    l_row: i64 = jr_own(jr_aget(jiterable_18, jindex_18)); defer jr_ldrop(&l_row); jr_tpop(jfm);
                    jindex_18 += 1;
                Arrays__s_fill_2(l_row, jd(0.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
        }
        GDMarchingField__uset_dirty(this, 1);
        jr_tpop(jfm);
        GDMarchingField__uset_hitboxesDirty(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDMarchingField__init_4 :: proc(this: i64, p_width: i64, p_height: i64, p_cellWidth: i64, p_cellHeight: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_cellWidth: i64 = p_cellWidth;
    l_cellHeight: i64 = p_cellHeight;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDMarchingField__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDMarchingField__uset_width(this, l_width);
        jr_tpop(jfm);
        GDMarchingField__uset_height(this, l_height);
        jr_tpop(jfm);
        GDMarchingField__uset_cellWidth(this, jl2d(jr_lmax(1, l_cellWidth)));
        jr_tpop(jfm);
        GDMarchingField__uset_cellHeight(this, jl2d(jr_lmax(1, l_cellHeight)));
        jr_tpop(jfm);
        GDMarchingField__uset_values(this, (jx(jr_newArray2(ji(1 + jr_d2i(Math__s_ceil_1(jd(jf(jl2d(l_height)) / jf(GDMarchingField__uget_cellHeight(this)))))), ji(1 + jr_d2i(Math__s_ceil_1(jd(jf(jl2d(l_width)) / jf(GDMarchingField__uget_cellWidth(this)))))))) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDMarchingField__new_4 :: proc(p_width: i64, p_height: i64, p_cellWidth: i64, p_cellHeight: i64) -> i64 {
    if GDMarchingField__sinit != 1 { GDMarchingField__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDMarchingField, jsize_GDMarchingField);
    GDMarchingField__init_4(this, p_width, p_height, p_cellWidth, p_cellHeight);
    if jexc != 0 { return 0; }
    return this;
}
GDMarchingField__m_stroke_7 :: proc(this: i64, p_startX: i64, p_startY: i64, p_endX: i64, p_endY: i64, p_radius: i64, p_cap: i64, p_erase: i64) -> i64 {
    l_startX: i64 = p_startX;
    l_startY: i64 = p_startY;
    l_endX: i64 = p_endX;
    l_endY: i64 = p_endY;
    l_radius: i64 = p_radius;
    l_cap: i64 = p_cap;
    l_erase: i64 = p_erase;
    jfm := jr_enter();
        jm_stroke_8(this, l_startX, l_startY, l_endX, l_endY, l_radius, l_cap, l_erase, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDMarchingField__m_stroke_8 :: proc(this: i64, p_startX: i64, p_startY: i64, p_endX: i64, p_endY: i64, p_radius: i64, p_cap: i64, p_erase: i64, p_additive: i64) -> i64 {
    l_startX: i64 = p_startX;
    l_startY: i64 = p_startY;
    l_endX: i64 = p_endX;
    l_endY: i64 = p_endY;
    l_radius: i64 = p_radius;
    l_cap: i64 = p_cap;
    l_erase: i64 = p_erase;
    l_additive: i64 = p_additive;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jf(l_radius) <= jf(jd(0.0)))) || jt(jb(this == GDMarchingField__sget_EMPTY())))), jfm) {
            { return 0; }
        }
        l_dx: i64 = jd(jf(l_endX) - jf(l_startX));
        jr_tpop(jfm);
        l_dy: i64 = jd(jf(l_endY) - jf(l_startY));
        jr_tpop(jfm);
        l_length2: i64 = jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy))));
        jr_tpop(jfm);
        l_r2: i64 = jd(jf(l_radius) * jf(l_radius));
        jr_tpop(jfm);
        l_reach: i64 = (Double__sget_POSITIVE_INFINITY() if jt(jb(jf(l_cap) <= jf(jd(0.0)))) else jd(jf(l_cap) * jf(l_radius)));
        jr_tpop(jfm);
        l_firstX: i64 = jr_lmax(0, jr_d2i(Math__s_ceil_1(jd(jf((jd(jf(jr_dmin(l_startX, l_endX)) - jf(l_reach)))) / jf(GDMarchingField__uget_cellWidth(this))))));
        jr_tpop(jfm);
        l_lastX: i64 = jr_lmin(ji(jr_alen(jr_aget(GDMarchingField__uget_values(this), 0)) - 1), jr_d2i(Math__s_floor_1(jd(jf((jd(jf(jr_dmax(l_startX, l_endX)) + jf(l_reach)))) / jf(GDMarchingField__uget_cellWidth(this))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_firstY: i64 = jr_lmax(0, jr_d2i(Math__s_ceil_1(jd(jf((jd(jf(jr_dmin(l_startY, l_endY)) - jf(l_reach)))) / jf(GDMarchingField__uget_cellHeight(this))))));
        jr_tpop(jfm);
        l_lastY: i64 = jr_lmin(ji(jr_alen(GDMarchingField__uget_values(this)) - 1), jr_d2i(Math__s_floor_1(jd(jf((jd(jf(jr_dmax(l_startY, l_endY)) + jf(l_reach)))) / jf(GDMarchingField__uget_cellHeight(this))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_row: i64 = l_firstY; jr_tpop(jfm);
            jfirst_19 := true;
            for {
                if !jfirst_19 {
                    l_row = ji(l_row + 1); jr_tpop(jfm);
                }
                jfirst_19 = false;
                if !jr_tv(jt(jb(l_row <= l_lastY)), jfm) { break; }
            l_y: i64 = jd(jf(jd(jf(jl2d(l_row)) * jf(GDMarchingField__uget_cellHeight(this)))) - jf(l_startY));
            jr_tpop(jfm);
            if true {
                l_col: i64 = l_firstX; jr_tpop(jfm);
                jfirst_20 := true;
                for {
                    if !jfirst_20 {
                        l_col = ji(l_col + 1); jr_tpop(jfm);
                    }
                    jfirst_20 = false;
                    if !jr_tv(jt(jb(l_col <= l_lastX)), jfm) { break; }
                l_x: i64 = jd(jf(jd(jf(jl2d(l_col)) * jf(GDMarchingField__uget_cellWidth(this)))) - jf(l_startX));
                jr_tpop(jfm);
                l_t: i64 = (jd(0.0) if jt(jb(jf(l_length2) == jf(jd(0.0)))) else jr_dmax(jd(0.0), jr_dmin(jd(1.0), jd(jf((jd(jf(jd(jf(l_x) * jf(l_dx))) + jf(jd(jf(l_y) * jf(l_dy)))))) / jf(l_length2)))));
                jr_tpop(jfm);
                l_a: i64 = jd(jf(l_x) - jf(jd(jf(l_t) * jf(l_dx))));
                jr_tpop(jfm);
                l_b: i64 = jd(jf(l_y) - jf(jd(jf(l_t) * jf(l_dy))));
                jr_tpop(jfm);
                l_d2: i64 = jd(jf(jd(jf(l_a) * jf(l_a))) + jf(jd(jf(l_b) * jf(l_b))));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jt(jb(jf(l_cap) > jf(jd(0.0)))) && jt(jb(jf(l_d2) > jf(jd(jf(jd(jf(l_cap) * jf(l_cap))) * jf(l_r2))))))), jfm) {
                    { continue; }
                }
                l_old: i64 = jr_aget(jr_aget(GDMarchingField__uget_values(this), l_row), l_col);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_strength: i64 = jd(jf(l_r2) / jf(jr_dmax(l_d2, jd(0.000001))));
                jr_tpop(jfm);
                l_value: i64 = (jr_dmin(l_old, jd(jf(l_d2) / jf(l_r2))) if jt(l_erase) else (jd(jf(l_old) + jf(l_strength)) if jt(l_additive) else jr_dmax(l_old, l_strength)));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jf(l_old) != jf(l_value))), jfm) {
                    jr_aset((jx(jr_aget(GDMarchingField__uget_values(this), l_row)) or_break jbody), l_col, l_value);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    GDMarchingField__uset_dirty(this, 1);
                    jr_tpop(jfm);
                    GDMarchingField__uset_hitboxesDirty(this, 1);
                    jr_tpop(jfm);
                }
                }
            }
            }
        }
    }
    return 0;
}
GDMarchingField__m_spans_1 :: proc(this: i64, p_vertical: i64) -> i64 {
    l_vertical: i64 = p_vertical;
    jfm := jr_enter();
    jbody: {
        l_across: i64 = (GDMarchingField__uget_height(this) if jt(l_vertical) else GDMarchingField__uget_width(this));
        jr_tpop(jfm);
        l_along: i64 = (GDMarchingField__uget_width(this) if jt(l_vertical) else GDMarchingField__uget_height(this));
        jr_tpop(jfm);
        l_step: i64 = (GDMarchingField__uget_cellHeight(this) if jt(l_vertical) else GDMarchingField__uget_cellWidth(this));
        jr_tpop(jfm);
        l_stride: i64 = (GDMarchingField__uget_cellWidth(this) if jt(l_vertical) else GDMarchingField__uget_cellHeight(this));
        jr_tpop(jfm);
        l_axis: i64 = (1 if jt(l_vertical) else 0);
        l_cells: i64 = ji(((jr_alen(GDMarchingField__uget_values(this)) if jt(l_vertical) else jr_alen(jr_aget(GDMarchingField__uget_values(this), 0)))) - 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_strips: i64 = ji(((jr_alen(jr_aget(GDMarchingField__uget_values(this), 0)) if jt(l_vertical) else jr_alen(GDMarchingField__uget_values(this)))) - 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_inverse: i64 = jb(jt(jnot(l_vertical)) && jt(GDMarchingField__uget_outside(this)));
        jr_tpop(jfm);
        l_result: i64 = jr_own(jr_newArray(128)); defer jr_ldrop(&l_result);
        jr_tpop(jfm);
        l_size: i64 = 0;
        if true {
            l_offset: i64 = 0; jr_tpop(jfm);
            jfirst_21 := true;
            for {
                if !jfirst_21 {
                    l_offset = ji(l_offset + 2); jr_tpop(jfm);
                }
                jfirst_21 = false;
                if !jr_tv(jt(jb(l_offset < l_along)), jfm) { break; }
            l_index: i64 = jr_d2i((jd(jf(jl2d(l_offset)) / jf(l_stride))));
            jr_tpop(jfm);
            if jr_tv(jt(jb(l_index >= l_strips)), jfm) {
                { break; }
            }
            l_fraction: i64 = jr_dmin(jd(1.0), jd(jf((jd(jf(jr_drem(jl2d(l_offset), l_stride)) + jf(jd(0.5))))) / jf(l_stride)));
            jr_tpop(jfm);
            l_start: i64 = (-1);
            l_previous: i64 = jd(0.0);
            l_wasInside: i64 = 0;
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_22 := true;
                for {
                    if !jfirst_22 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_22 = false;
                    if !jr_tv(jt(jb(l_i <= l_cells)), jfm) { break; }
                l_lo: i64 = (jr_aget(jr_aget(GDMarchingField__uget_values(this), l_i), l_index) if jt(l_vertical) else jr_aget(jr_aget(GDMarchingField__uget_values(this), l_index), l_i));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_hi: i64 = (jr_aget(jr_aget(GDMarchingField__uget_values(this), l_i), ji(l_index + 1)) if jt(l_vertical) else jr_aget(jr_aget(GDMarchingField__uget_values(this), ji(l_index + 1)), l_i));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value: i64 = jd(jf(l_lo) + jf(jd(jf((jd(jf(l_hi) - jf(l_lo)))) * jf(l_fraction))));
                jr_tpop(jfm);
                l_inside: i64 = jb(l_inverse != (jb(jf(l_value) >= jf(GDMarchingField__uget_threshold(this)))));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jt(jb(l_inside != l_wasInside)) || jt((jb(jt(l_inside) && jt(jb(l_i == l_cells))))))), jfm) {
                    l_edge: i64 = 0;
                    if jr_tv(jt(jb(jt(l_inside) && jt(l_wasInside))), jfm) {
                        l_edge = l_across;
                        jr_tpop(jfm);
                    } else if jr_tv(jt(jb(l_i == 0)), jfm) {
                        l_edge = 0;
                        jr_tpop(jfm);
                    } else {
                        l_edge = jr_lmin(l_across, ji(Math__s_round_1(jd(jf((jd(jf(jl2d(ji(l_i - 1))) + jf(jd(jf((jd(jf(GDMarchingField__uget_threshold(this)) - jf(l_previous)))) / jf((jd(jf(l_value) - jf(l_previous))))))))) * jf(l_step)))));
                        jr_tpop(jfm);
                    }
                    if jr_tv(jt(jb(jt(l_inside) && jt(jnot(l_wasInside)))), jfm) {
                        l_start = l_edge;
                        jr_tpop(jfm);
                    }
                    l_wasInside = l_inside;
                    jr_tpop(jfm);
                    if jr_tv(jt(jb(jt(jnot(l_inside)) || jt(jb(l_i == l_cells)))), jfm) {
                        if jr_tv(jt(jb(ji(l_size + 4) > (jx(jr_alen(l_result)) or_break jbody))), jfm) {
                            jr_lset(&l_result, Arrays__s_copyOf_2(l_result, ji((jx(jr_alen(l_result)) or_break jbody) * 2)));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        l_end: i64 = (l_across if jt(l_inside) else l_edge);
                        l_thickness: i64 = jr_lmin(2, ji(l_along - l_offset));
                        jr_tpop(jfm);
                        if jr_tv(jt(jb(l_end == l_start)), jfm) {
                            l_previous = l_value;
                            jr_tpop(jfm);
                            { continue; }
                        }
                        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_size >= 4)) && jt(jb((jx(jr_aget(l_result, ji(ji(l_size - 4) + l_axis))) or_break jbody) == l_start)))) && jt(jb((jx(jr_aget(l_result, ji(ji(l_size - 2) + l_axis))) or_break jbody) == ji(l_end - l_start))))) && jt(jb(ji(jr_aget(l_result, ji(ji(l_size - 3) - l_axis)) + (jx(jr_aget(l_result, ji(ji(l_size - 1) - l_axis))) or_break jbody)) == l_offset)))), jfm) {
                            jr_aset(l_result, ji(ji(l_size - 1) - l_axis), ji(jr_aget(l_result, ji(ji(l_size - 1) - l_axis)) + l_thickness));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_previous = l_value;
                            jr_tpop(jfm);
                            { continue; }
                        }
                        jr_aset(l_result, jr_postinc(&l_size), (l_offset if jt(l_vertical) else l_start));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jr_aset(l_result, jr_postinc(&l_size), (l_start if jt(l_vertical) else l_offset));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jr_aset(l_result, jr_postinc(&l_size), (l_thickness if jt(l_vertical) else ji(l_end - l_start)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jr_aset(l_result, jr_postinc(&l_size), (ji(l_end - l_start) if jt(l_vertical) else l_thickness));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                l_previous = l_value;
                jr_tpop(jfm);
                }
            }
            }
        }
        { return jr_ret(Arrays__s_copyOf_2(l_result, l_size), jfm); }
    }
    return 0;
}
GDMarchingField__m_draw_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(GDMarchingField__uget_dirty(this)), jfm) {
            GDMarchingField__uset_runs(this, (jx(jm_spans_1(this, 0)) or_break jbody));
            jr_tpop(jfm);
            if jr_tv(jt(jb((jx(jr_alen(GDMarchingField__uget_pixels(this))) or_break jbody) > 0)), jfm) {
                Arrays__s_fill_2(GDMarchingField__uget_pixels(this), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                GDMarchingField__uset_firstRow(this, GDMarchingField__uget_height(this));
                jr_tpop(jfm);
                GDMarchingField__uset_lastRow(this, 0);
                jr_tpop(jfm);
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_23 := true;
                    for {
                        if !jfirst_23 {
                            l_i = ji(l_i + 4); jr_tpop(jfm);
                        }
                        jfirst_23 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDMarchingField__uget_runs(this))) or_break jbody))), jfm) { break; }
                    l_top: i64 = jr_aget(GDMarchingField__uget_runs(this), ji(l_i + 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_bottom: i64 = ji(l_top + jr_aget(GDMarchingField__uget_runs(this), ji(l_i + 3)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    GDMarchingField__uset_firstRow(this, jr_lmin(GDMarchingField__uget_firstRow(this), l_top));
                    jr_tpop(jfm);
                    GDMarchingField__uset_lastRow(this, jr_lmax(GDMarchingField__uget_lastRow(this), l_bottom));
                    jr_tpop(jfm);
                    if true {
                        l_y: i64 = l_top; jr_tpop(jfm);
                        jfirst_24 := true;
                        for {
                            if !jfirst_24 {
                                l_y = ji(l_y + 1); jr_tpop(jfm);
                            }
                            jfirst_24 = false;
                            if !jr_tv(jt(jb(l_y < l_bottom)), jfm) { break; }
                        l_start: i64 = ji(ji(GDMarchingField__uget_width(this) * l_y) + jr_aget(GDMarchingField__uget_runs(this), l_i));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        Arrays__s_fill_4(GDMarchingField__uget_pixels(this), l_start, ji(l_start + (jx(jr_aget(GDMarchingField__uget_runs(this), ji(l_i + 2))) or_break jbody)), GDMarchingField__uget_fill(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    }
                }
            }
            GDMarchingField__uset_dirty(this, 0);
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDMarchingField__m_updateHitboxes_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(GDMarchingField__uget_hitboxesDirty(this)), jfm) {
            GDMarchingField__uset_bounds(this, (jx(jm_spans_1(this, 1)) or_break jbody));
            jr_tpop(jfm);
            GDMarchingField__uset_hitboxesDirty(this, 0);
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDMarchingField__m_hitboxes_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDMarchingField__uget_bounds(this), jfm); }
    return 0;
}
GDMarchingField__m_paintFill_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
        if jr_tv(jt(jb(GDMarchingField__uget_lastRow(this) > GDMarchingField__uget_firstRow(this))), jfm) {
            jm_drawRGB_8(l_graphics, GDMarchingField__uget_pixels(this), ji(GDMarchingField__uget_firstRow(this) * GDMarchingField__uget_width(this)), GDMarchingField__uget_width(this), 0, GDMarchingField__uget_firstRow(this), GDMarchingField__uget_width(this), ji(GDMarchingField__uget_lastRow(this) - GDMarchingField__uget_firstRow(this)), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDMarchingField__m_paint_4 :: proc(this: i64, p_graphics: i64, p_image: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_image: i64 = p_image;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_spans: i64 = jr_own(GDMarchingField__uget_runs(this)); defer jr_ldrop(&l_spans);
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_25 := true;
            for {
                if !jfirst_25 {
                    l_i = ji(l_i + 4); jr_tpop(jfm);
                }
                jfirst_25 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_spans)) or_break jbody))), jfm) { break; }
            jm_region_7(l_image, l_graphics, l_x, l_y, jr_aget(l_spans, l_i), jr_aget(l_spans, ji(l_i + 1)), jr_aget(l_spans, ji(l_i + 2)), (jx(jr_aget(l_spans, ji(l_i + 3))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}

